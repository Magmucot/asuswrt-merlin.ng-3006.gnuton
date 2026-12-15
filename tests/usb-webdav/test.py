"""Exercise the actual WebDAV server on loopback with simulated router storage."""
import base64
import hashlib
import http.client
import os
from pathlib import Path
import socket
import ssl
import subprocess
import sys
import tempfile

server = Path(sys.argv[1]).resolve()
assert hashlib.sha256(server.read_bytes()).hexdigest() == (
    "25d56e3feecf14face7b3216abcfafdf327800177a74b1e47e3e4e06df1483d7"
)
src = Path(__file__).resolve().parents[2] / "release/src/router/rom/dufs/usb-webdav"
with tempfile.TemporaryDirectory() as d:
    root = Path(d)
    volume = root / "mnt" / "USB disk"
    volume.mkdir(parents=True)
    share = volume / "My files"
    mounts = root / "mounts"
    mounts.write_text("dev " + str(volume).replace(" ", "\\040") + " ext4 rw 0 0\n")
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        port = sock.getsockname()[1]
    # Run as the calling user. Substitute only router paths, ownership and NVRAM.
    script = root / "service"
    text = src.read_text().replace("/tmp/mnt", d + "/mnt").replace("/proc/mounts", str(mounts))
    text = text.replace("/jffs/configs/usb-webdav", d + "/cfg").replace("/var/run/usb-webdav", d + "/run")
    text = text.replace("PATH=/usr/sbin:/usr/bin:/sbin:/bin", "PATH=" + os.environ["PATH"])
    text = text.replace("server=/usr/sbin/dufs", "server=" + str(server))
    text = text.replace("port=9443", "port=" + str(port)).replace("$(nvram get lan_ipaddr)", "127.0.0.1")
    text = text.replace('/bin/busybox setuidgid "$identity" ', '').replace('/bin/busybox test', 'test')
    text = text.replace("chown ", ": ")
    script.write_text(text)
    shell = [os.environ.get("TEST_SHELL", "/bin/sh")]
    if shell[0].endswith("busybox"):
        shell.append("ash")

    def service(*args, ok=True):
        result = subprocess.run([*shell, str(script), *args], text=True, capture_output=True, timeout=12)
        if ok != (result.returncode == 0):
            log = root / "run/log"
            raise AssertionError((args, result.stderr, log.read_text() if log.exists() else ""))
        return result.stdout

    def request(method, path, expected, data=None, auth=True):
        ctx = ssl.create_default_context(cafile=str(root / "cfg/cert.pem"))
        con = http.client.HTTPSConnection("127.0.0.1", port, context=ctx, timeout=4)
        headers = {"Depth": "1"}
        if auth:
            headers["Authorization"] = "Basic " + base64.b64encode(("dav:" + password).encode()).decode()
        con.request(method, path, data, headers)
        res = con.getresponse()
        body = res.read()
        con.close()
        assert res.status in expected, (method, path, res.status, body[:100])
        return body

    try:
        service("start")
        assert "disabled" in service("status")
        service("enable", volume, ok=False)
        (volume / "link").symlink_to(root)
        service("enable", volume / "link", ok=False)
        service("enable", root / "mnt/no-disk/share", ok=False)
        for mode in ("ro", "rw"):
            output = service("enable", share, *([] if mode == "ro" else ["rw"]))
            password = output.split("Password: ")[1].splitlines()[0]
            assert len(password) == 32 and not (root / "run/secret").read_bytes()
            assert password not in (root / "cfg/password").read_text()
            (share / "file").write_bytes(b"hello")
            request("GET", "/file", [401], auth=False)
            request("PROPFIND", "/", [207])
            assert request("GET", "/file", [200]) == b"hello"
            if mode == "ro":
                request("PUT", "/new", [403, 405], b"test")
                assert not (share / "new").exists()
            else:
                request("PUT", "/new", [200, 201, 204], b"test")
                assert (share / "new").read_bytes() == b"test"
                request("DELETE", "/new", [200, 204])
            service("unmount", root)
            assert "running" in service("status")
            service("unmount", volume)
            assert "stopped" in service("status")
            service("mount", volume)
            assert request("GET", "/file", [200]) == b"hello"
    finally:
        service("disable")
    service("start")
    assert "disabled" in service("status")
    print("WebDAV: TLS, auth, PROPFIND, read-only, writes, mount lifecycle OK")
