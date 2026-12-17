#!/usr/bin/env python3
"""Host-side test suite for Magmucot Service Center scripts and magmucot_cgi.c.

Uses Python standard library only; no router hardware required.
Router paths and executables live in isolated temporary directories. The scripts'
fixed PATH and upload root are mapped to these fixtures. No sockets or real
package managers, router services or firewall commands are needed.
"""
from __future__ import annotations

import fcntl
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import shutil
import signal
import stat
import subprocess
import sys
import tarfile
import tempfile
import threading
import time
import traceback
import zipfile

REPO_ROOT = Path(__file__).resolve().parents[2]
MAGMUCOT_DIR = REPO_ROOT / "release/src/router/rom/magmucot"
CATALOG_SRC = MAGMUCOT_DIR / "catalog.json"
WEBDAV_SRC = MAGMUCOT_DIR.parent / "dufs/usb-webdav"
CGI_SRC = REPO_ROOT / "release/src/router/httpd/magmucot_cgi.c"
FIXTURE_ORIGIN = "http://127.0.0.1:8080/"


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

def write_exec(path: Path, content: str) -> Path:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")
    path.chmod(0o755)
    return path


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def kill_pid_file(pid_file: Path) -> None:
    if not pid_file.is_file():
        return
    try:
        raw = pid_file.read_text(encoding="utf-8").strip()
        if not raw.isdigit():
            return
        pid = int(raw)
        cmdline = Path(f"/proc/{pid}/cmdline")
        workdir = os.fsencode(pid_file.parent.parent) + b"/"
        if pid <= 1 or workdir not in cmdline.read_bytes():
            return
        os.kill(pid, signal.SIGTERM)
        for _ in range(20):
            try:
                os.kill(pid, 0)
            except ProcessLookupError:
                return
            time.sleep(0.05)
        if workdir in cmdline.read_bytes():
            os.kill(pid, signal.SIGKILL)
    except (OSError, ValueError):
        pass


def make_tar_gz(path: Path, entries: list[tuple[str, bytes | str, int, str]]) -> str:
    """Create a tar.gz archive.

    Each entry is (arcname, data_or_target, mode, kind) where kind is 'file',
    'symlink', or 'hardlink'.
    """
    path.parent.mkdir(parents=True, exist_ok=True)
    with tarfile.open(path, "w:gz") as tf:
        for name, payload, mode, kind in entries:
            ti = tarfile.TarInfo(name=name)
            ti.mode = mode
            if kind == "file":
                data = payload.encode("utf-8") if isinstance(payload, str) else payload
                ti.size = len(data)
                ti.type = tarfile.REGTYPE
                tf.addfile(ti, io.BytesIO(data))
            elif kind == "symlink":
                ti.type = tarfile.SYMTYPE
                ti.linkname = payload if isinstance(payload, str) else payload.decode("utf-8")
                tf.addfile(ti)
            elif kind == "hardlink":
                ti.type = tarfile.LNKTYPE
                ti.linkname = payload if isinstance(payload, str) else payload.decode("utf-8")
                tf.addfile(ti)
            else:
                raise ValueError(f"unsupported kind: {kind}")
    return sha256_file(path)


def make_zip(path: Path, entries: list[tuple[str, bytes | str, int]], symlinks: list[tuple[str, str]] | None = None) -> str:
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for name, payload, mode in entries:
            data = payload.encode("utf-8") if isinstance(payload, str) else payload
            zi = zipfile.ZipInfo(name)
            zi.external_attr = (stat.S_IFREG | mode) << 16
            zf.writestr(zi, data)
        for name, target in (symlinks or []):
            zi = zipfile.ZipInfo(name)
            zi.create_system = 3  # Unix
            zi.external_attr = (stat.S_IFLNK | 0o777) << 16
            zf.writestr(zi, target.encode("utf-8"))
    return sha256_file(path)


def make_shell_binary(marker: str, *, exit_code: int | None = None, sleep_sec: int = 30) -> bytes:
    if exit_code is not None:
        body = f"#!/bin/sh\n# MARKER={marker}\nexit {exit_code}\n"
    else:
        body = (
            f"#!/bin/sh\n"
            f"# MARKER={marker}\n"
            f"sleep {sleep_sec} & child=$!\n"
            "trap 'kill $child 2>/dev/null || :; exit 0' TERM INT\n"
            'wait "$child"\n'
        )
    return body.encode("utf-8")


def load_catalog() -> dict:
    return json.loads(CATALOG_SRC.read_text(encoding="utf-8"))


def patch_catalog(base: dict, updates: dict[str, dict]) -> dict:
    doc = json.loads(json.dumps(base))
    for pkg in doc["packages"]:
        if pkg["id"] in updates:
            pkg.update(updates[pkg["id"]])
    return doc


def fixture_url(name: str) -> str:
    return FIXTURE_ORIGIN + name


def run_cmd(
    argv: list[str],
    *,
    env: dict[str, str],
    stdin: str | None = None,
    timeout: int = 20,
) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        argv,
        input=stdin,
        text=True,
        capture_output=True,
        env=env,
        timeout=timeout,
    )


def assert_ok(proc: subprocess.CompletedProcess[str], ctx: str = "") -> str:
    if proc.returncode != 0:
        raise AssertionError(
            f"{ctx} failed (rc={proc.returncode})\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}"
        )
    return proc.stdout


def assert_fail(proc: subprocess.CompletedProcess[str], needle: str = "", ctx: str = "") -> str:
    if proc.returncode == 0:
        raise AssertionError(
            f"{ctx} unexpectedly succeeded\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}"
        )
    combined = proc.stdout + "\n" + proc.stderr
    if needle and needle.lower() not in combined.lower():
        raise AssertionError(
            f"{ctx} failed without expected text {needle!r}\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}"
        )
    return combined


def parse_json(text: str, ctx: str = ""):
    try:
        return json.loads(text)
    except json.JSONDecodeError as exc:
        raise AssertionError(f"{ctx} invalid JSON: {exc}\nRAW:\n{text}") from exc


def pkg_by_id(status: dict, pkg_id: str) -> dict:
    for p in status["packages"]:
        if p["id"] == pkg_id:
            return p
    raise AssertionError(f"package {pkg_id!r} missing from status-json")


class Sandbox:
    """Isolated environment for Magmucot shell script tests."""

    def __init__(self, tmp: Path) -> None:
        self.root = tmp
        self.cfg = tmp / "cfg"
        self.run = tmp / "run"
        self.usb = tmp / "usb"
        self.opt = tmp / "opt"
        self.bin = tmp / "bin"
        self.mock_bin = tmp / "mock_bin"
        self.webdav_cfg = tmp / "webdav_cfg"
        self.webdav_run = tmp / "webdav_run"
        self.www = tmp / "www"
        self.scripts = tmp / "scripts"
        self.mounts = tmp / "mounts"
        self.meminfo = tmp / "meminfo"
        self.postconf = tmp / "dnsmasq.postconf"
        self.catalog = tmp / "catalog.json"
        self.nvram_file = tmp / "nvram.json"
        self.svc_log = tmp / "service_calls.log"
        self.awg_addon = tmp / "awg" / "amneziawg.sh"
        self.awg_builtin = tmp / "nonexistent_awg"

        for d in (
            self.cfg, self.run, self.usb, self.opt, self.bin,
            self.mock_bin, self.webdav_cfg, self.webdav_run,
            self.www, self.scripts,
        ):
            d.mkdir(parents=True, exist_ok=True)

        self.meminfo.write_text(
            "MemTotal:         524288 kB\n"
            "MemFree:          262144 kB\n"
            "MemAvailable:     327680 kB\n"
            "Buffers:           16384 kB\n"
            "Cached:            65536 kB\n"
            "SwapTotal:             0 kB\n"
            "SwapFree:              0 kB\n",
            encoding="utf-8",
        )
        self.mounts.write_text("", encoding="utf-8")
        self.set_nvram({
            "productid": "RT-BE58U",
            "jffs2_scripts": "1",
            "lan_ipaddr": "127.0.0.1",
            "wan0_ipaddr": "198.51.100.77",
            "wan0_dns": "192.0.2.53",
            "wan0_ifname": "eth0",
            "fc_disable": "0",
            "runner_disable": "0",
        })
        self.set_catalog(load_catalog())

        self.nvram_bin = write_exec(
            self.mock_bin / "nvram",
            f"""#!/usr/bin/env python3
import json, sys
data = json.loads(open({str(self.nvram_file)!r}).read())
if len(sys.argv) >= 3 and sys.argv[1] == "get":
    v = data.get(sys.argv[2], "")
    if v != "":
        print(v)
""",
        )
        self.service_bin = write_exec(
            self.mock_bin / "service",
            f"""#!/bin/sh
printf '%s\\n' "$*" >> {str(self.svc_log)!r}
exit 0
""",
        )
        # Override the scripts' fixed firmware PATH, including in child processes.
        self.search_path = f"{self.mock_bin}:{Path(sys.executable).parent}:/usr/bin:/bin"
        for name in ("pidof", "logger", "cru", "opkg", "ipset", "iptables", "ip6tables",
                     "tc", "vnstat", "iperf3", "librespeed-cli", "syncthing", "rclone",
                     "openssl", "wget"):
            write_exec(self.mock_bin / name, "#!/bin/sh\nexit 1\n")
        self.curl_bin = write_exec(self.mock_bin / "curl", f"""#!/usr/bin/env python3
from pathlib import Path
import shutil, sys
args = sys.argv[1:]
origin = {FIXTURE_ORIGIN!r}
if "-o" not in args or not args[-1].startswith(origin):
    sys.exit(7)
name = args[-1][len(origin):]
src = Path({str(self.www)!r}) / name
dst = Path(args[args.index("-o") + 1])
if not name or Path(name).name != name or not src.is_file() or src.is_symlink():
    sys.exit(22)
if Path({str(self.root)!r}) not in dst.resolve().parents:
    sys.exit(23)
shutil.copyfile(src, dst)
""")
        # A standalone BusyBox shell may prefer its own applets over PATH,
        # silently bypassing mocks. Check lookup only, before running a helper.
        # Include commands that individual tests replace later.
        with tempfile.TemporaryDirectory(dir=tmp) as probe_dir:
            probe = Path(probe_dir)
            names = sorted({p.name for p in self.mock_bin.iterdir()} | {"awk", "df", "tar", "unzip"})
            for name in names:
                write_exec(probe / name, "#!/bin/sh\nexit 1\n")
            resolved = assert_ok(run_cmd(
                ["/bin/sh", "-c", 'for tool do command -v "$tool" || exit 1; done', "mock-check", *names],
                env={"PATH": f"{probe}:{self.search_path}", "LC_ALL": "C"},
            ), "mock lookup").splitlines()
            if resolved != [str(probe / name) for name in names]:
                raise RuntimeError("/bin/sh bypasses PATH mocks; use a non-standalone host shell")

        self.upload = tmp / "magmucot-upload"
        self.upload.mkdir(mode=0o700)
        self.svc_script = self.install_patched_script("magmucot-svc", [
            ("/tmp/magmucot-upload", str(self.upload)),
            ("/proc/[0-9]*", str(tmp / "proc/[0-9]*")),
        ])
        self.adguard_script = self.install_patched_script("magmucot-adguard")
        self.threat_script = self.install_patched_script("magmucot-threat")

        # Default opkg is absent unless enabled by a test.
        self.opkg_bin = self.opt / "bin" / "opkg"

    def set_nvram(self, values: dict[str, str]) -> None:
        self.nvram_file.write_text(json.dumps(values), encoding="utf-8")

    def update_nvram(self, updates: dict[str, str]) -> None:
        data = json.loads(self.nvram_file.read_text(encoding="utf-8"))
        data.update(updates)
        self.set_nvram(data)

    def set_catalog(self, doc: dict) -> None:
        self.catalog.write_text(json.dumps(doc, indent=2), encoding="utf-8")

    def set_mock_df(self, free_kb: int) -> Path:
        return write_exec(
            self.mock_bin / "df",
            f"""#!/bin/sh
echo "Filesystem 1024-blocks Used Available Capacity Mounted on"
echo "mockdev 1048576 {max(0, 1048576 - free_kb)} {free_kb} 10% /mock"
""",
        )

    def clear_mock_df(self) -> None:
        df_path = self.mock_bin / "df"
        if df_path.exists():
            df_path.unlink()

    def enable_mock_opkg(self, installed: dict[str, str] | None = None) -> Path:
        state_file = self.opt / "opkg_state.json"
        state_file.write_text(json.dumps(installed or {}), encoding="utf-8")
        return write_exec(
            self.opkg_bin,
            f"""#!/usr/bin/env python3
import json, sys
sf = {str(state_file)!r}
data = json.loads(open(sf).read())
args = sys.argv[1:]
if not args:
    sys.exit(1)
cmd = args[0]
if cmd == "update":
    sys.exit(0)
if cmd == "status" and len(args) >= 2:
    pkg = args[1]
    if pkg in data:
        print(f"Package: {{pkg}}")
        print(f"Version: {{data[pkg]}}")
        print("Status: install user installed")
        sys.exit(0)
    sys.exit(1)
if cmd == "install" and len(args) >= 2:
    data[args[1]] = "1.0.0-1"
    open(sf, "w").write(json.dumps(data))
    sys.exit(0)
if cmd == "remove" and len(args) >= 2:
    data.pop(args[1], None)
    open(sf, "w").write(json.dumps(data))
    sys.exit(0)
sys.exit(0)
""",
        )

    def env(self, extra: dict[str, str] | None = None) -> dict[str, str]:
        e = {
            "PATH": self.search_path,
            "HOME": str(self.root),
            "TMPDIR": str(self.root),
            "LC_ALL": "C",
            "MAGMUCOT_CFG_DIR": str(self.cfg),
            "MAGMUCOT_RUN_DIR": str(self.run),
            "MAGMUCOT_CATALOG": str(self.catalog),
            "MAGMUCOT_MOUNTS": str(self.mounts),
            "MAGMUCOT_MEMINFO": str(self.meminfo),
            "MAGMUCOT_USB_ROOT": str(self.usb),
            "MAGMUCOT_BIN_DIR": str(self.bin),
            "MAGMUCOT_OPT_DIR": str(self.opt),
            "MAGMUCOT_OPKG": str(self.opkg_bin),
            "MAGMUCOT_NVRAM": str(self.nvram_bin),
            "MAGMUCOT_CURL": str(self.curl_bin),
            "MAGMUCOT_SERVICE": str(self.service_bin),
            "MAGMUCOT_POSTCONF": str(self.postconf),
            "MAGMUCOT_ARCH": "aarch64",
            "MAGMUCOT_AWG_ADDON": str(self.awg_addon),
            "MAGMUCOT_AWG_BUILTIN": str(self.awg_builtin),
            "MAGMUCOT_WEBDAV_CFG": str(self.webdav_cfg),
            "MAGMUCOT_WEBDAV_RUN": str(self.webdav_run),
            "MAGMUCOT_TEST_HTTP": "1",
        }
        if extra:
            e.update(extra)
        return e

    def svc(self, *args: str, extra_env: dict[str, str] | None = None, timeout: int = 25):
        return run_cmd(
            ["/bin/sh", str(self.svc_script), *args],
            env=self.env(extra_env),
            timeout=timeout,
        )

    def adguard(self, *args: str, stdin: str | None = None, extra_env: dict[str, str] | None = None, timeout: int = 25):
        return run_cmd(
            ["/bin/sh", str(self.adguard_script), *args],
            env=self.env(extra_env),
            stdin=stdin,
            timeout=timeout,
        )

    def threat(self, *args: str, stdin: str | None = None, extra_env: dict[str, str] | None = None, timeout: int = 25):
        return run_cmd(
            ["/bin/sh", str(self.threat_script), *args],
            env=self.env(extra_env),
            stdin=stdin,
            timeout=timeout,
        )

    def install_patched_script(self, name: str, replacements: list[tuple[str, str]] | None = None) -> Path:
        """Copy scripts that hardcode router PATH without _ORIG_PATH fallback.

        Replaces only the hardcoded PATH line and explicitly requested router paths
        (same pattern as tests/usb-webdav/test.py).
        """
        src = MAGMUCOT_DIR / name
        text = src.read_text(encoding="utf-8")
        old_path = "PATH=/opt/bin:/opt/sbin:/usr/sbin:/usr/bin:/sbin:/bin"
        assert old_path in text, f"{name}: expected hardcoded PATH line"
        text = text.replace(old_path, f'PATH="{self.search_path}"', 1)
        for old, new in (replacements or []):
            assert old in text, f"{name}: expected pattern {old!r}"
            text = text.replace(old, new)
        dst = self.scripts / name
        return write_exec(dst, text)


def install_mock_builtins(sb: Sandbox) -> None:
    for name in ("usb-webdav", "magmucot-threat", "magmucot-notify"):
        write_exec(sb.bin / name, "#!/bin/sh\necho '{\"ok\":true}'\n")


# ---------------------------------------------------------------------------
# Test 1: Clean install (tar.gz & zip via file-backed curl, MAGMUCOT_TEST_HTTP)
# ---------------------------------------------------------------------------

def test_01_clean_install_tar_and_zip() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        agh_tgz = sb.www / "AdGuardHome.tar.gz"
        agh_sha = make_tar_gz(agh_tgz, [
            ("AdGuardHome/AdGuardHome", make_shell_binary("agh-v1"), 0o755, "file"),
            ("AdGuardHome/README.txt", b"readme", 0o644, "file"),
        ])
        rc_zip = sb.www / "rclone.zip"
        rc_sha = make_zip(rc_zip, [
            ("rclone-v1/rclone", make_shell_binary("rclone-v1"), 0o755),
            ("rclone-v1/README.txt", b"readme", 0o644),
        ])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {
                "version": "v1.0.2",
                "download_url": fixture_url("AdGuardHome.tar.gz"),
                "sha256": agh_sha,
                "installed_size": 1024,
            },
            "rclone": {
                "version": "v1.76.1",
                "download_url": fixture_url("rclone.zip"),
                "sha256": rc_sha,
                "installed_size": 1024,
            },
        }))
        # Verify MAGMUCOT_TEST_HTTP=0 refuses plain loopback HTTP.
        assert_fail(
            sb.svc("install", "adguardhome", extra_env={"MAGMUCOT_TEST_HTTP": "0"}),
            "non-https",
            "MAGMUCOT_TEST_HTTP=0 should reject HTTP",
        )
        # Clean tar.gz install (flattened single top-level dir).
        res = parse_json(assert_ok(sb.svc("install", "adguardhome"), "install adguardhome"), "install agh")
        assert res["ok"] is True and res["id"] == "adguardhome"
        agh_bin = sb.usb / "magmucot/pkg/adguardhome/AdGuardHome"
        assert agh_bin.is_file() and not agh_bin.is_symlink()
        assert os.access(agh_bin, os.X_OK)
        assert b"MARKER=agh-v1" in agh_bin.read_bytes()
        assert (sb.usb / "magmucot/pkg/adguardhome/.version").read_text().strip() == "v1.0.2"

        # Clean zip install (flattened single top-level dir).
        res = parse_json(assert_ok(sb.svc("install", "rclone"), "install rclone"), "install rclone")
        assert res["ok"] is True and res["id"] == "rclone"
        rc_bin = sb.usb / "magmucot/pkg/rclone/rclone"
        assert rc_bin.is_file() and not rc_bin.is_symlink()
        assert os.access(rc_bin, os.X_OK)
        assert b"MARKER=rclone-v1" in rc_bin.read_bytes()
        assert (sb.usb / "magmucot/pkg/rclone/.version").read_text().strip() == "v1.76.1"

        st = parse_json(assert_ok(sb.svc("status-json"), "status-json"), "status-json")
        assert pkg_by_id(st, "adguardhome")["state"] == "stopped"
        assert pkg_by_id(st, "adguardhome")["installed"] is True
        assert pkg_by_id(st, "rclone")["state"] == "installed"
        assert pkg_by_id(st, "rclone")["installed"] is True


# ---------------------------------------------------------------------------
# Tests 2, 3, 4: Upgrade (.prev saved), remove (config preserved), reinstall
# ---------------------------------------------------------------------------

def test_02_03_04_upgrade_remove_reinstall() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        v1 = sb.www / "agh-v1.tar.gz"
        v1_sha = make_tar_gz(v1, [("AdGuardHome/AdGuardHome", make_shell_binary("agh-v1"), 0o755, "file")])
        v2 = sb.www / "agh-v2.tar.gz"
        v2_sha = make_tar_gz(v2, [("AdGuardHome/AdGuardHome", make_shell_binary("agh-v2"), 0o755, "file")])
        # Install v1
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {
                "version": "v1.0.0",
                "download_url": fixture_url("agh-v1.tar.gz"),
                "sha256": v1_sha,
                "installed_size": 1024,
            },
        }))
        assert_ok(sb.svc("install", "adguardhome"), "install v1")
        user_cfg = sb.cfg / "adguard" / "AdGuardHome.yaml"
        user_cfg.parent.mkdir(parents=True, exist_ok=True)
        user_cfg.write_text("# USER_KEEP=yes\n", encoding="utf-8")
        assert_ok(sb.svc("autostart", "adguardhome", "1"), "enable autostart")

        # Upgrade to v2
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {
                "version": "v1.0.2",
                "download_url": fixture_url("agh-v2.tar.gz"),
                "sha256": v2_sha,
                "installed_size": 1024,
            },
        }))
        st_before = parse_json(assert_ok(sb.svc("status-json"), "status before upgrade"), "status")
        assert pkg_by_id(st_before, "adguardhome")["update_available"] is True
        assert pkg_by_id(st_before, "adguardhome")["state"] == "update_available"

        assert_ok(sb.svc("update", "adguardhome"), "upgrade to v2")
        cur_bin = sb.usb / "magmucot/pkg/adguardhome/AdGuardHome"
        prev_bin = sb.usb / "magmucot/pkg/adguardhome.prev/AdGuardHome"
        assert b"MARKER=agh-v2" in cur_bin.read_bytes()
        assert (sb.usb / "magmucot/pkg/adguardhome/.version").read_text().strip() == "v1.0.2"
        assert b"MARKER=agh-v1" in prev_bin.read_bytes(), ".prev must save previous binary"
        assert (sb.usb / "magmucot/pkg/adguardhome.prev/.version").read_text().strip() == "v1.0.0"
        assert user_cfg.read_text() == "# USER_KEEP=yes\n"

        # Remove (user config preserved, autostart cleared, builtin removal blocked)
        rem = parse_json(assert_ok(sb.svc("remove", "adguardhome"), "remove agh"), "remove")
        assert rem["ok"] is True and rem["config_preserved"] is True
        assert not (sb.usb / "magmucot/pkg/adguardhome").exists()
        assert not (sb.usb / "magmucot/pkg/adguardhome.prev").exists()
        assert user_cfg.read_text() == "# USER_KEEP=yes\n"
        st_after_rm = parse_json(assert_ok(sb.svc("status-json"), "status after rm"), "status")
        assert pkg_by_id(st_after_rm, "adguardhome")["autostart"] is False
        assert pkg_by_id(st_after_rm, "adguardhome")["installed"] is False
        assert_fail(sb.svc("remove", "threat-guard"), "built-in", "builtin remove should fail")

        # Reinstall
        assert_ok(sb.svc("install", "adguardhome"), "reinstall agh")
        assert b"MARKER=agh-v2" in cur_bin.read_bytes()
        assert user_cfg.read_text() == "# USER_KEEP=yes\n"


# ---------------------------------------------------------------------------
# Test 5: Offline local-file install & /tmp/magmucot-upload cleanup
# ---------------------------------------------------------------------------

def test_05_offline_install_local_cleanup() -> None:
    tag = "magtest"
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        ok_file = sb.upload / f"{tag}-ok.tar.gz"
        bad_file = sb.upload / f"{tag}-bad.tar.gz"
        nousb_file = sb.upload / f"{tag}-nousb.tar.gz"
        sym_target = Path(td) / "outside_target.tar.gz"
        sym_file = sb.upload / f"{tag}-sym.tar.gz"
        outside_keep = Path(td) / "non_upload.tar.gz"

        ok_sha = make_tar_gz(ok_file, [("AdGuardHome", make_shell_binary("local-ok"), 0o755, "file")])
        shutil.copyfile(ok_file, outside_keep)
        shutil.copyfile(ok_file, sym_target)
        bad_file.write_bytes(b"not-matching-sha256")
        shutil.copyfile(ok_file, nousb_file)
        sym_file.symlink_to(sym_target)

        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.2", "sha256": ok_sha, "installed_size": 1024},
        }))

        # Success deletes uploaded temp file.
        assert_ok(sb.svc("install-local", "adguardhome", str(ok_file)), "install-local ok")
        assert not ok_file.exists(), "upload temp file must be deleted on success"
        assert b"MARKER=local-ok" in (sb.usb / "magmucot/pkg/adguardhome/AdGuardHome").read_bytes()

        # SHA-256 failure deletes uploaded temp file.
        assert_fail(sb.svc("install-local", "adguardhome", str(bad_file)), "sha-256", "bad local sha")
        assert not bad_file.exists(), "upload temp file must be deleted on sha failure"

        # Early prereq failure (no USB) deletes uploaded temp file.
        assert_fail(
            sb.svc("install-local", "adguardhome", str(nousb_file), extra_env={"MAGMUCOT_USB_ROOT": ""}),
            "usb",
            "no-usb local install",
        )
        assert not nousb_file.exists(), "upload temp file must be deleted on prereq failure"

        # Symlink upload file rejected and deleted without deleting target.
        assert_fail(sb.svc("install-local", "adguardhome", str(sym_file)), "invalid", "symlink local install")
        assert not sym_file.is_symlink() and not sym_file.exists()
        assert sym_target.exists(), "symlink target outside upload dir must not be deleted"

        # Non-upload-dir file is NOT deleted.
        assert_ok(sb.svc("install-local", "adguardhome", str(outside_keep)), "install-local outside")
        assert outside_keep.exists(), "non-upload file should not be deleted"


# ---------------------------------------------------------------------------
# Test 6: Corrupted archive rejection
# ---------------------------------------------------------------------------

def test_06_corrupted_archive_rejection() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        # Seed existing install to confirm corruption leaves it untouched.
        good = Path(td) / "good.tar.gz"
        good_sha = make_tar_gz(good, [("AdGuardHome", make_shell_binary("good-v1"), 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.0", "sha256": good_sha, "installed_size": 1024},
        }))
        assert_ok(sb.svc("install-local", "adguardhome", str(good)), "seed good install")

        corrupt_tgz = Path(td) / "corrupt.tar.gz"
        corrupt_tgz.write_bytes(b"definitely not a gzip tarball")
        corrupt_tgz_sha = sha256_file(corrupt_tgz)
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.2", "sha256": corrupt_tgz_sha, "installed_size": 1024},
        }))
        assert_fail(sb.svc("install-local", "adguardhome", str(corrupt_tgz)), "corrupt", "corrupt tar.gz")
        assert b"MARKER=good-v1" in (sb.usb / "magmucot/pkg/adguardhome/AdGuardHome").read_bytes()

        # Corrupt zip
        corrupt_zip = Path(td) / "corrupt.zip"
        corrupt_zip.write_bytes(b"PK\x03\x04brokenzipdata")
        sb.set_catalog(patch_catalog(load_catalog(), {
            "rclone": {"version": "v1.76.1", "sha256": sha256_file(corrupt_zip), "installed_size": 1024},
        }))
        assert_fail(sb.svc("install-local", "rclone", str(corrupt_zip)), "corrupt", "corrupt zip")
        pkg_root = sb.usb / "magmucot/pkg"
        assert not list(pkg_root.glob("*.new")) and not list(pkg_root.glob("*.extract.*"))
        assert not list((sb.run / "updating").glob("*"))

        # Valid tar.gz missing expected main binary
        nobin = Path(td) / "nobin.tar.gz"
        nobin_sha = make_tar_gz(nobin, [("wrongname", b"x", 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.3", "sha256": nobin_sha, "installed_size": 1024},
        }))
        assert_fail(sb.svc("install-local", "adguardhome", str(nobin)), "missing", "missing main bin")


# ---------------------------------------------------------------------------
# Test 7: SHA-256 mismatch & path traversal rejection in tar/zip
# ---------------------------------------------------------------------------

def test_07_sha256_and_path_traversal() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        # Seed existing install.
        seed = Path(td) / "seed.tar.gz"
        seed_sha = make_tar_gz(seed, [("AdGuardHome", make_shell_binary("seed"), 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.0", "sha256": seed_sha, "installed_size": 1024},
        }))
        assert_ok(sb.svc("install-local", "adguardhome", str(seed)), "seed")

        # SHA-256 mismatch
        other = Path(td) / "other.tar.gz"
        make_tar_gz(other, [("AdGuardHome", make_shell_binary("other"), 0o755, "file")])
        assert_fail(sb.svc("install-local", "adguardhome", str(other)), "sha-256 mismatch", "sha mismatch")

        # Invalid digest syntax
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.0", "sha256": "deadbeef", "installed_size": 1024},
        }))
        assert_fail(sb.svc("install-local", "adguardhome", str(other)), "64 hex", "short sha256")

        # These fixtures are for metadata inspection only. Block extraction
        # even if validation regresses, and verify that no attempt was made.
        for tool, allowed in (("tar", "-tzf|-tvzf"), ("unzip", "-l|-Z|-Z1")):
            binary = shutil.which(tool)
            assert binary
            write_exec(sb.mock_bin / tool, f"""#!/bin/sh
case "$1" in
    {allowed}) exec {binary!r} "$@" ;;
    *) touch {str(sb.root / "unexpected-extract")!r}; exit 1 ;;
esac
""")
        # Tar path traversal variants
        bad_tars = {
            "dotdot": [("../evil", b"x", 0o644, "file"), ("AdGuardHome", b"x", 0o755, "file")],
            "nested_dotdot": [("a/../../evil", b"x", 0o644, "file")],
            "abs": [(str(sb.root / "unexpected-file"), b"x", 0o644, "file")],
            "backslash": [("foo\\bar", b"x", 0o644, "file")],
            "abs_symlink": [("AdGuardHome", str(sb.meminfo), 0o777, "symlink")],
            "rel_symlink": [("evil_link", "../outside", 0o777, "symlink"), ("AdGuardHome", b"x", 0o755, "file")],
            "hardlink": [("evil_hl", str(sb.meminfo), 0o644, "hardlink"), ("AdGuardHome", b"x", 0o755, "file")],
        }
        for label, entries in bad_tars.items():
            arc = Path(td) / f"bad_{label}.tar.gz"
            sha = make_tar_gz(arc, entries)
            sb.set_catalog(patch_catalog(load_catalog(), {
                "adguardhome": {"version": "v1.0.9", "sha256": sha, "installed_size": 1024},
            }))
            assert_fail(sb.svc("install-local", "adguardhome", str(arc)), "unsafe", f"tar {label}")

        # Zip path traversal variants (including Unix symlink with ../)
        bad_zips = {
            "dotdot": ([("../evil", b"x", 0o644), ("rclone", b"x", 0o755)], None),
            "nested_dotdot": ([("a/../../evil", b"x", 0o644)], None),
            "abs": ([(str(sb.root / "unexpected-file"), b"x", 0o644)], None),
            "backslash": ([("a\\b", b"x", 0o644)], None),
            "symlink": ([("rclone", b"x", 0o755)], [("badlink", "../outside")]),
        }
        for label, (entries, syms) in bad_zips.items():
            arc = Path(td) / f"bad_{label}.zip"
            sha = make_zip(arc, entries, symlinks=syms)
            sb.set_catalog(patch_catalog(load_catalog(), {
                "rclone": {"version": "v1.9.9", "sha256": sha, "installed_size": 1024},
            }))
            assert_fail(sb.svc("install-local", "rclone", str(arc)), "unsafe", f"zip {label}")

        assert b"MARKER=seed" in (sb.usb / "magmucot/pkg/adguardhome/AdGuardHome").read_bytes()
        assert not (sb.usb / "magmucot/pkg/evil").exists()
        assert not (sb.usb / "magmucot/evil").exists()
        assert not (sb.root / "unexpected-extract").exists()


# ---------------------------------------------------------------------------
# Test 8: Unsupported architecture rejection (mips) & model check
# ---------------------------------------------------------------------------

def test_08_unsupported_arch_and_model() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        st = parse_json(assert_ok(sb.svc("status-json", extra_env={"MAGMUCOT_ARCH": "mips"}), "mips status"), "mips")
        assert pkg_by_id(st, "adguardhome")["state"] == "unsupported_arch"
        assert pkg_by_id(st, "rclone")["state"] == "unsupported_arch"
        assert pkg_by_id(st, "usb-webdav")["state"] == "unsupported_arch"
        # Architecture "all" packages remain supported.
        assert pkg_by_id(st, "threat-guard")["state"] != "unsupported_arch"
        assert pkg_by_id(st, "notify-hub")["state"] != "unsupported_arch"
        assert_fail(
            sb.svc("install", "adguardhome", extra_env={"MAGMUCOT_ARCH": "mips"}),
            "unsupported architecture",
            "mips install",
        )
        # Unsupported model check.
        sb.update_nvram({"productid": "RT-AX88U"})
        st_mod = parse_json(assert_ok(sb.svc("status-json"), "bad model status"), "bad model")
        assert pkg_by_id(st_mod, "adguardhome")["state"] == "unsupported_arch"
        assert_fail(sb.svc("install", "adguardhome"), "unsupported model", "bad model install")


# ---------------------------------------------------------------------------
# Test 9: Missing USB (missing_usb state)
# ---------------------------------------------------------------------------

def test_09_missing_usb() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        st = parse_json(
            assert_ok(sb.svc("status-json", extra_env={"MAGMUCOT_USB_ROOT": ""}), "no-usb status"),
            "no-usb",
        )
        assert st["system"]["usb_mounted"] is False
        for pid in ("adguardhome", "librespeed", "syncthing", "rclone", "netbird", "usb-webdav"):
            assert pkg_by_id(st, pid)["state"] == "missing_usb", f"{pid} expected missing_usb"
        assert pkg_by_id(st, "usb-webdav")["installed"] is True, "built-in WebDAV must stay installed"
        assert pkg_by_id(st, "threat-guard")["state"] != "missing_usb"
        assert pkg_by_id(st, "notify-hub")["state"] != "missing_usb"
        assert_fail(
            sb.svc("install", "adguardhome", extra_env={"MAGMUCOT_USB_ROOT": ""}),
            "usb storage volume not mounted",
            "no-usb install",
        )


# ---------------------------------------------------------------------------
# Test 10: Missing Entware (missing_dependency for amneziawg/vnstat/zerotier)
#          and ZeroTier direct start/stop fallback without init.d script
# ---------------------------------------------------------------------------

def test_10_missing_entware() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        st = parse_json(assert_ok(sb.svc("status-json"), "no-entware status"), "no-entware")
        assert st["system"]["entware_ready"] is False
        for pid in ("amneziawg", "vnstat", "zerotier"):
            assert pkg_by_id(st, pid)["state"] == "missing_dependency", f"{pid} expected missing_dependency"
            assert_fail(sb.svc("install", pid), "entware", f"{pid} install without entware")

        # With Entware present but jffs2_scripts=0, amneziawg still reports missing_dependency.
        sb.enable_mock_opkg()
        sb.update_nvram({"jffs2_scripts": "0"})
        st2 = parse_json(assert_ok(sb.svc("status-json"), "no-jffs status"), "no-jffs")
        assert st2["system"]["entware_ready"] is True
        assert pkg_by_id(st2, "amneziawg")["state"] == "missing_dependency"
        assert pkg_by_id(st2, "vnstat")["state"] == "not_installed"
        assert pkg_by_id(st2, "zerotier")["state"] == "not_installed"
        assert_fail(sb.svc("install", "amneziawg"), "jffs", "amneziawg without jffs2_scripts")

        # ZeroTier installs via opkg and starts/stops via zerotier_direct when no init script exists.
        write_exec(sb.mock_bin / "modprobe", "#!/bin/sh\nexit 0\n")
        zt_bin = sb.opt / "bin" / "zerotier-one"
        zt_bin.parent.mkdir(parents=True, exist_ok=True)
        zt_bin.write_bytes(make_shell_binary("zerotier-one"))
        zt_bin.chmod(0o755)
        try:
            res = parse_json(assert_ok(sb.svc("install", "zerotier"), "install zerotier"), "install zerotier")
            assert res["ok"] is True and res["id"] == "zerotier"
            assert_ok(sb.svc("start", "zerotier"), "start zerotier")
            st3 = parse_json(assert_ok(sb.svc("status-json"), "running zerotier status"), "running zerotier")
            assert pkg_by_id(st3, "zerotier")["state"] == "running"
            assert_ok(sb.svc("stop", "zerotier"), "stop zerotier")
            st4 = parse_json(assert_ok(sb.svc("status-json"), "stopped zerotier status"), "stopped zerotier")
            zt4 = pkg_by_id(st4, "zerotier")
            assert zt4["state"] in ("stopped", "update_available") and zt4["pid"] == 0
        finally:
            kill_pid_file(sb.run / "zerotier.pid")


# ---------------------------------------------------------------------------
# Test 11: Insufficient disk space rejection
# ---------------------------------------------------------------------------

def test_11_insufficient_disk_space() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        arc = Path(td) / "agh.tar.gz"
        sha = make_tar_gz(arc, [("AdGuardHome", make_shell_binary("v1"), 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.2", "sha256": sha, "installed_size": 36_000_000},
        }))
        sb.set_mock_df(1024)  # 1 MiB free << ~80 MiB required
        assert_fail(sb.svc("install-local", "adguardhome", str(arc)), "insufficient usb space", "low disk")
        assert not (sb.usb / "magmucot/pkg/adguardhome").exists()


# ---------------------------------------------------------------------------
# Test 12: Unreachable repo handling (curl exit error leaves previous install intact)
# ---------------------------------------------------------------------------

def test_12_unreachable_repo() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        v1 = Path(td) / "v1.tar.gz"
        v1_sha = make_tar_gz(v1, [("AdGuardHome", make_shell_binary("v1-keep"), 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.0", "sha256": v1_sha, "installed_size": 1024},
        }))
        assert_ok(sb.svc("install-local", "adguardhome", str(v1)), "install v1")

        # Point download_url at a closed loopback port (real curl exits 7) and also test mock curl exit 22.
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {
                "version": "v1.0.2",
                "download_url": "http://127.0.0.1:8081/missing.tar.gz",
                "sha256": "a" * 64,
                "installed_size": 1024,
            },
        }))
        assert_fail(sb.svc("update", "adguardhome"), "download failed", "closed port")
        assert b"MARKER=v1-keep" in (sb.usb / "magmucot/pkg/adguardhome/AdGuardHome").read_bytes()
        assert (sb.usb / "magmucot/pkg/adguardhome/.version").read_text().strip() == "v1.0.0"

        fail_curl = write_exec(sb.mock_bin / "curl_fail", "#!/bin/sh\nexit 22\n")
        assert_fail(
            sb.svc("update", "adguardhome", extra_env={"MAGMUCOT_CURL": str(fail_curl)}),
            "download failed",
            "curl exit 22",
        )
        assert b"MARKER=v1-keep" in (sb.usb / "magmucot/pkg/adguardhome/AdGuardHome").read_bytes()


# ---------------------------------------------------------------------------
# Test 13: Service start failure handling
# ---------------------------------------------------------------------------

def test_13_service_start_failure() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        bad_arc = Path(td) / "bad-agh.tar.gz"
        sha = make_tar_gz(bad_arc, [("AdGuardHome", make_shell_binary("crash", exit_code=1), 0o755, "file")])
        sb.set_catalog(patch_catalog(load_catalog(), {
            "adguardhome": {"version": "v1.0.2", "sha256": sha, "installed_size": 1024},
        }))
        assert_ok(sb.svc("install-local", "adguardhome", str(bad_arc)), "install crashing agh")
        assert_fail(sb.svc("start", "adguardhome"), "exited immediately", "start crashing agh")
        pid_file = sb.run / "adguard.pid"
        assert not pid_file.exists() or pid_file.read_text().strip() == ""

        # Missing binary start failure for netbird
        assert_fail(sb.svc("start", "netbird"), "not installed", "start missing netbird")


# ---------------------------------------------------------------------------
# Test 14: Failed upgrade + automatic rollback to .prev
# ---------------------------------------------------------------------------

def test_14_failed_upgrade_auto_rollback() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        v1 = Path(td) / "v1.tar.gz"
        v1_sha = make_tar_gz(v1, [("AdGuardHome", make_shell_binary("agh-good-v1"), 0o755, "file")])
        v2 = Path(td) / "v2.tar.gz"
        v2_sha = make_tar_gz(v2, [("AdGuardHome", make_shell_binary("agh-bad-v2", exit_code=1), 0o755, "file")])
        try:
            sb.set_catalog(patch_catalog(load_catalog(), {
                "adguardhome": {"version": "v1.0.0", "sha256": v1_sha, "installed_size": 1024},
            }))
            assert_ok(sb.svc("install-local", "adguardhome", str(v1)), "install v1")
            assert_ok(sb.svc("start", "adguardhome"), "start v1")
            st1 = parse_json(assert_ok(sb.svc("status-json"), "status v1"), "status v1")
            assert pkg_by_id(st1, "adguardhome")["state"] == "running"

            sb.set_catalog(patch_catalog(load_catalog(), {
                "adguardhome": {"version": "v2.0.0", "sha256": v2_sha, "installed_size": 1024},
            }))
            assert_fail(sb.svc("install-local", "adguardhome", str(v2)), "rolled back", "upgrade to bad v2")

            # Verify rollback restored v1 binary, version, error state, and running service.
            cur_bin = sb.usb / "magmucot/pkg/adguardhome/AdGuardHome"
            assert b"MARKER=agh-good-v1" in cur_bin.read_bytes(), "v1 binary must be restored"
            assert (sb.usb / "magmucot/pkg/adguardhome/.version").read_text().strip() == "v1.0.0"
            err_file = sb.run / "state" / "adguardhome.error"
            assert err_file.is_file() and "rolled back" in err_file.read_text()
            st2 = parse_json(assert_ok(sb.svc("status-json"), "status after rollback"), "status after rollback")
            assert pkg_by_id(st2, "adguardhome")["state"] == "running", "v1 should be running after rollback"
        finally:
            kill_pid_file(sb.run / "adguard.pid")


# ---------------------------------------------------------------------------
# Test 15: Reboot lifecycle (boot + shutdown + mount + unmount)
# ---------------------------------------------------------------------------

def test_15_reboot_lifecycle() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        events_log = sb.root / "lifecycle.log"

        def make_helper(helper_name: str, active_flag: Path | None = None) -> None:
            if active_flag is not None:
                body = f"""#!/bin/sh
cmd="${{1:-}}"
printf '%s %s\\n' {helper_name!r} "$cmd" >> {str(events_log)!r}
case "$cmd" in
    start) : > {str(active_flag)!r} ;;
    stop) rm -f {str(active_flag)!r} ;;
    status-json)
        if [ -f {str(active_flag)!r} ]; then echo '{{"active":true}}'; else echo '{{"active":false}}'; fi ;;
esac
exit 0
"""
            else:
                body = f"""#!/bin/sh
printf '%s %s\\n' {helper_name!r} "$*" >> {str(events_log)!r}
exit 0
"""
            write_exec(sb.bin / helper_name, body)

        # Use real PID of a sleeper for running checks so kill -0 succeeds reliably.
        sleeper = subprocess.Popen(["sleep", "30"])
        try:
            write_exec(
                sb.bin / "magmucot-adguard",
                f"""#!/bin/sh
printf 'adguard %s\\n' "$1" >> {str(events_log)!r}
case "$1" in
    start) echo {sleeper.pid} > {str(sb.run / 'adguard.pid')!r} ;;
    stop) : > {str(sb.run / 'adguard.pid')!r} ;;
esac
""",
            )
            write_exec(
                sb.bin / "usb-webdav",
                f"""#!/bin/sh
printf 'webdav %s\\n' "$1" >> {str(events_log)!r}
case "$1" in
    start) echo {sleeper.pid} > {str(sb.webdav_run / 'pid')!r} ;;
    stop) : > {str(sb.webdav_run / 'pid')!r} ;;
esac
""",
            )
            make_helper("magmucot-threat", active_flag=sb.run / "threat.active")
            make_helper("magmucot-notify")
            write_exec(
                sb.bin / "magmucot-sync",
                f"""#!/bin/sh
printf 'sync %s\\n' "$*" >> {str(events_log)!r}
case "$1" in
    syncthing-start) echo {sleeper.pid} > {str(sb.run / 'syncthing.pid')!r} ;;
    syncthing-stop) : > {str(sb.run / 'syncthing.pid')!r} ;;
    *) exit 1 ;;
esac
""",
            )
            # Mark adguardhome binary present on USB; syncthing present too (but autostart=0).
            write_exec(sb.usb / "magmucot/pkg/adguardhome/AdGuardHome", "#!/bin/sh\nexit 0\n")
            write_exec(sb.usb / "magmucot/pkg/syncthing/syncthing", "#!/bin/sh\nexit 0\n")
            (sb.cfg / "notify.conf").write_text("enabled=1\n", encoding="utf-8")

            assert_ok(sb.svc("autostart", "adguardhome", "1"), "autostart agh")
            assert_ok(sb.svc("autostart", "usb-webdav", "1"), "autostart webdav")
            assert_ok(sb.svc("autostart", "threat-guard", "1"), "autostart threat")
            assert_ok(sb.svc("autostart", "notify-hub", "1"), "autostart notify")
            assert_ok(sb.svc("autostart", "syncthing", "0"), "autostart syncthing off")

            # boot
            assert_ok(sb.svc("boot"), "boot")
            lines = events_log.read_text().splitlines()
            assert "magmucot-threat start" in lines
            assert "magmucot-notify start" in lines
            assert lines.index("adguard start") < lines.index("webdav start"), "USB_START_ORDER violated"
            assert "sync syncthing-start" not in lines and "sync start syncthing" not in lines
            assert_ok(sb.svc("autostart", "syncthing", "1"), "autostart syncthing on")

            # The Threat helper exposes stop/start, not a restart command.
            events_log.write_text("")
            assert_ok(sb.svc("restart", "threat-guard"), "threat restart")
            assert events_log.read_text().splitlines() == ["magmucot-threat stop", "magmucot-threat start"]

            # unmount wrong path -> no stop
            events_log.write_text("", encoding="utf-8")
            assert_ok(sb.svc("unmount", str(sb.root / "other_mnt")), "unmount unrelated")
            assert events_log.read_text().strip() == ""

            # unmount matching USB -> stops USB services in reverse order, leaves threat/notify up
            assert_ok(sb.svc("unmount", str(sb.usb)), "unmount usb")
            ulines = events_log.read_text().splitlines()
            assert ulines.index("webdav stop") < ulines.index("adguard stop"), "USB_STOP_ORDER violated"
            assert not any("magmucot-threat stop" in ln for ln in ulines)
            assert not any("magmucot-notify stop" in ln for ln in ulines)

            # mount wrong path -> no start
            events_log.write_text("", encoding="utf-8")
            assert_ok(sb.svc("mount", str(sb.root / "other_mnt")), "mount unrelated")
            assert events_log.read_text().strip() == ""

            # mount matching USB -> starts autostarted USB services again
            assert_ok(sb.svc("mount", str(sb.usb)), "mount usb")
            mlines = events_log.read_text().splitlines()
            assert mlines.index("adguard start") < mlines.index("webdav start")

            # shutdown -> stops USB AND threat-guard AND notify-hub
            events_log.write_text("", encoding="utf-8")
            assert_ok(sb.svc("shutdown"), "shutdown")
            slines = events_log.read_text().splitlines()
            assert "webdav stop" in slines and "adguard stop" in slines
            assert "magmucot-notify stop" in slines
            assert "magmucot-threat stop" in slines
            assert "sync syncthing-start" in mlines
            assert "sync syncthing-stop" in slines
        finally:
            sleeper.terminate()
            sleeper.wait(timeout=3)


# ---------------------------------------------------------------------------
# Test 16: magmucot-notify (WAN events, cooldown dedup, secret redaction, enabled=0)
# ---------------------------------------------------------------------------

def test_16_notifications() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        curl_log = sb.root / "curl_notify.jsonl"
        curl_fail_flag = sb.root / "curl_fail"
        logger_log = sb.root / "logger.log"
        write_exec(
            sb.mock_bin / "curl",
            f"""#!/usr/bin/env python3
import json, os, sys
stdin_data = sys.stdin.read()
rec = {{"argv": sys.argv[1:], "stdin": stdin_data}}
with open({str(curl_log)!r}, "a") as fh:
    fh.write(json.dumps(rec) + "\\n")
if os.path.exists({str(curl_fail_flag)!r}):
    sys.exit(22)
sys.exit(0)
""",
        )
        write_exec(
            sb.mock_bin / "logger",
            f"#!/bin/sh\nprintf '%s\\n' \"$*\" >> {str(logger_log)!r}\n",
        )
        notify = sb.install_patched_script("magmucot-notify")

        def run_notify(*args: str, stdin: str | None = None):
            return run_cmd(["/bin/sh", str(notify), *args], env=sb.env(), stdin=stdin)

        # Default enabled=0: zero outbound traffic.
        r0 = parse_json(assert_ok(run_notify("event", "wan_up", "WAN back"), "disabled wan_up"), "r0")
        assert r0 == {"sent": 0, "suppressed": True, "reason": "disabled", "errors": []}
        assert not curl_log.exists() and not logger_log.exists()
        for channel in ("all", "webhook"):
            legacy = parse_json(assert_ok(run_notify("test", channel), f"disabled legacy {channel}"))
            strict = run_notify("test-job", channel)
            assert_fail(strict, "disabled", f"disabled job {channel}")
            assert parse_json(strict.stdout) == legacy
            assert legacy["sent"] == 0 and legacy["channel"] == channel and "disabled" in legacy["errors"]
        assert not curl_log.exists() and not logger_log.exists()
        for verb in ("start", "restart", "stop"):
            assert_ok(run_notify(verb), f"notify lifecycle {verb}")
        assert not curl_log.exists()
        assert parse_json(assert_ok(run_notify("get-config")))["enabled"] is False

        # Reject public plaintext HTTP and shell metacharacters.
        assert_fail(
            run_notify("set-config", stdin="webhook_url=http://example.com/hook\n"),
            "invalid webhook_url",
            "reject non-RFC1918 http",
        )
        assert_fail(
            run_notify("set-config", stdin="ntfy_url=https://ntfy.example.test;id\n"),
            "invalid ntfy_url",
            "reject shell metachar url",
        )

        # Configure all 5 channels (Gotify uses RFC1918 HTTP which is allowed).
        secrets = {
            "ntfy_token": "NTFY_SUPER_SECRET_111",
            "gotify_token": "GOTIFY_SECRET_222",
            "webhook_secret": "WH_HDR_SECRET_333",
            "wh_query": "WH_QUERY_SECRET_444",
            "smtp_pass": "SMTP_PASS_555",
        }
        cfg_text = (
            "enabled=1\n"
            "syslog_enabled=1\n"
            "ntfy_enabled=1\n"
            "ntfy_url=https://ntfy.example.test\n"
            "ntfy_topic=router-alerts\n"
            f"ntfy_token={secrets['ntfy_token']}\n"
            "gotify_enabled=1\n"
            "gotify_url=http://192.168.1.50:8080\n"
            f"gotify_token={secrets['gotify_token']}\n"
            "webhook_enabled=1\n"
            f"webhook_url=https://hooks.example.test/cb?key={secrets['wh_query']}\n"
            f"webhook_secret={secrets['webhook_secret']}\n"
            "smtp_enabled=1\n"
            "smtp_server=mail.example.test\n"
            "smtp_port=465\n"
            "smtp_user=alice\n"
            f"smtp_pass={secrets['smtp_pass']}\n"
            "smtp_from=alice@example.test\n"
            "smtp_to=bob@example.test\n"
            "cooldown_sec=300\n"
        )
        cfg_resp = parse_json(assert_ok(run_notify("set-config", stdin=cfg_text), "set-config"), "cfg")
        cfg_raw = json.dumps(cfg_resp)
        for val in secrets.values():
            assert val not in cfg_raw, f"secret leaked in get-config: {val}"
        assert cfg_resp["webhook"]["url"] == "https://hooks.example.test/cb?***"
        assert (sb.cfg / "notify.conf").stat().st_mode & 0o777 == 0o600

        # __KEEP__ preserves existing secrets.
        keep_resp = parse_json(
            assert_ok(run_notify("set-config", stdin="ntfy_token=__KEEP__\nwebhook_url=__KEEP__\n"), "keep"),
            "keep",
        )
        assert keep_resp["ntfy"]["token_configured"] is True
        assert keep_resp["webhook"]["url_configured"] is True

        # WAN up event sends to all 5 channels; credentials only via stdin, never argv.
        ev_up = parse_json(
            assert_ok(
                run_notify(
                    "event",
                    "wan_up",
                    f"reconnected Bearer TOK_INLINE {secrets['ntfy_token']}",
                ),
                "event wan_up",
            ),
            "wan_up",
        )
        assert ev_up["sent"] == 5 and ev_up["suppressed"] is False and ev_up["errors"] == []
        curl_recs = [json.loads(line) for line in curl_log.read_text().splitlines()]
        assert len(curl_recs) == 4  # ntfy, gotify, webhook, smtp
        for rec in curl_recs:
            assert "--config" in rec["argv"] and "-" in rec["argv"]
            argv_joined = " ".join(rec["argv"])
            for val in secrets.values():
                assert val not in argv_joined, f"secret leaked in curl argv: {val}"
        assert "wan_up" in logger_log.read_text()

        # Immediate duplicate wan_up is deduplicated by cooldown.
        ev_dup = parse_json(assert_ok(run_notify("event", "wan_up", "dup"), "dup wan_up"), "dup")
        assert ev_dup == {"sent": 0, "suppressed": True, "reason": "cooldown", "errors": []}
        assert len(curl_log.read_text().splitlines()) == 4

        # Distinct event wan_down is NOT suppressed by wan_up cooldown.
        ev_dn = parse_json(assert_ok(run_notify("event", "wan_down", "link lost"), "wan_down"), "wan_down")
        assert ev_dn["sent"] == 5 and ev_dn["suppressed"] is False
        assert len(curl_log.read_text().splitlines()) == 8

        # Legacy synchronous callers receive delivery errors as JSON, but
        # detached jobs must additionally signal zero/partial delivery via rc.
        success = parse_json(assert_ok(run_notify("test-job", "webhook")))
        assert success == {"sent": 1, "errors": [], "channel": "webhook"}
        curl_fail_flag.write_text("1", encoding="utf-8")
        for channel, expected_sent in (("webhook", 0), ("all", 1)):
            legacy = parse_json(assert_ok(run_notify("test", channel), "legacy JSON response"))
            strict = run_notify("test-job", channel)
            assert_fail(strict, ctx=f"failed {channel} test job")
            assert parse_json(strict.stdout) == legacy
            assert legacy["sent"] == expected_sent and legacy["errors"] and legacy["channel"] == channel
        logs_out = assert_ok(run_notify("logs"), "notify logs")
        for val in (*secrets.values(), "TOK_INLINE"):
            assert val not in logs_out, f"secret leaked in notify logs: {val}"


# ---------------------------------------------------------------------------
# Test 17: Concurrent status-json + async max-5 job pruning + log 200-line cap
# ---------------------------------------------------------------------------

def wait_job(sb: Sandbox, job_id: str) -> dict:
    deadline = time.monotonic() + 8
    while True:
        job = parse_json(assert_ok(sb.svc("job-status", job_id), f"poll {job_id}"))
        assert job["ok"] and job["job_id"] == job_id
        if job["state"] in ("ok", "error"):
            assert job["finished"] >= job["started"] > 0, job
            assert (job["state"] == "ok") == (job["exit_code"] == 0), job
            return job
        assert job["state"] == "running" and time.monotonic() < deadline, job
        time.sleep(0.05)


def test_17_concurrency_job_pruning_log_cap() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        # Slow helper so status-json runs concurrently while async holds the lock.
        write_exec(sb.bin / "magmucot-notify", "#!/bin/sh\nsleep 0.4\necho '{\"ok\":true}'\n")
        (sb.cfg / "notify.conf").write_text("enabled=1\n", encoding="utf-8")

        # Launch an async job and concurrently hit status-json from threads.
        a0 = parse_json(assert_ok(sb.svc("async", "restart", "notify-hub"), "async 0"), "a0")
        errors: list[Exception] = []

        def poll_status() -> None:
            for _ in range(5):
                try:
                    st = parse_json(assert_ok(sb.svc("status-json"), "concurrent status"), "concurrent status")
                    assert st["ok"] is True
                except Exception as exc:
                    errors.append(exc)

        threads = [threading.Thread(target=poll_status) for _ in range(3)]
        for t in threads:
            t.start()
        for t in threads:
            t.join(timeout=15)
        assert not errors, f"concurrent status-json errors: {errors}"

        assert all(not thread.is_alive() for thread in threads)
        assert wait_job(sb, a0["job_id"])["state"] == "ok"

        # Launch 7 sequential async jobs -> verify max 5 jobs retained.
        write_exec(sb.bin / "magmucot-notify", "#!/bin/sh\necho '{\"ok\":true}'\n")
        jids = [a0["job_id"]]
        for i in range(6):
            aj = parse_json(assert_ok(sb.svc("async", "start", "notify-hub"), f"async {i + 1}"), "aj")
            jids.append(aj["job_id"])
            assert wait_job(sb, aj["job_id"])["state"] == "ok"
        assert len(set(jids)) == 7
        status_ids = {f.stem for f in (sb.run / "jobs").glob("*.status")}
        log_ids = {f.stem for f in (sb.run / "jobs").glob("*.log")}
        assert status_ids == log_ids == set(jids[-5:]), (status_ids, log_ids, jids)

        # Log 200-line cap & secret redaction in magmucot-svc logs.
        agh_log = sb.run / "adguard.log"
        lines = [f"line-{i:03d}" for i in range(1, 351)]
        lines[-1] = "line-350 password=MYPASS bot123456:ABcDeF_99 Bearer MYBEARER https://alice:hunter2@example.com/x"
        agh_log.write_text("\n".join(lines) + "\n", encoding="utf-8")
        # Trigger cap_all_run_logs via boot (no autostart enabled).
        assert_ok(sb.svc("boot"), "boot to cap logs")
        capped = agh_log.read_text().splitlines()
        assert len(capped) == 200, f"expected 200 lines after cap, got {len(capped)}"
        redacted = assert_ok(sb.svc("logs", "adguardhome", "500"), "logs adguardhome")
        assert len(redacted.splitlines()) == 200
        for secret in ("MYPASS", "ABcDeF_99", "MYBEARER", "hunter2"):
            assert secret not in redacted, f"secret leaked by magmucot-svc logs: {secret}"


# ---------------------------------------------------------------------------
# Test 18: Config backup & restore (USB + JFFS 4 MiB / max-2 / 256 KiB cap)
# ---------------------------------------------------------------------------

def test_18_backup_restore_and_jffs_caps() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        cfg_dir = sb.cfg / "adguard"
        cfg_dir.mkdir(parents=True, exist_ok=True)
        cfg_file = cfg_dir / "AdGuardHome.yaml"
        cfg_file.write_text("schema_version: 29\nmarker: original\n", encoding="utf-8")

        # USB backup & restore.
        b_usb = parse_json(assert_ok(sb.svc("backup", "adguardhome"), "usb backup"), "b_usb")
        assert b_usb["storage"] == "usb"
        b_file = Path(b_usb["file"])
        assert b_file.is_file() and str(sb.usb) in str(b_file)

        cfg_file.write_text("schema_version: 29\nmarker: modified\n", encoding="utf-8")
        assert_ok(sb.svc("restore", "adguardhome", str(b_file)), "usb restore")
        assert "marker: original" in cfg_file.read_text()

        # Malicious restore archive rejected.
        evil_bak = sb.cfg / "backups" / "evil.tar.gz"
        make_tar_gz(evil_bak, [("../escape", b"pwn", 0o644, "file")])
        assert_fail(sb.svc("restore", "adguardhome", str(evil_bak)), "unsafe", "malicious restore")
        evil_bak.unlink()

        # JFFS backup denied when free space < 4 MiB (4096 KB).
        sb.set_mock_df(2048)
        assert_fail(
            sb.svc("backup", "adguardhome", extra_env={"MAGMUCOT_USB_ROOT": ""}),
            "4096kb",
            "jffs low space backup",
        )

        # JFFS backup max-2 cap when free space >= 4 MiB.
        sb.set_mock_df(32768)
        for i in range(4):
            cfg_file.write_text(f"schema_version: 29\nmarker: gen-{i}\n", encoding="utf-8")
            bj = parse_json(
                assert_ok(sb.svc("backup", "adguardhome", extra_env={"MAGMUCOT_USB_ROOT": ""}), f"jffs bak {i}"),
                f"bj{i}",
            )
            assert bj["storage"] == "jffs"
            if i < 3:
                time.sleep(1.1)  # distinct YYYYmmddHHMMSS filenames
        jffs_baks = list((sb.cfg / "backups").glob("*.tar.gz"))
        assert len(jffs_baks) <= 2, f"expected <= 2 JFFS backups, got {len(jffs_baks)}"
        total_bytes = sum(p.stat().st_size for p in jffs_baks)
        assert total_bytes <= 262144, f"JFFS backups exceed 256 KiB: {total_bytes}"

        # Single JFFS backup > 256 KiB rejected.
        (cfg_dir / "big.bin").write_bytes(os.urandom(300 * 1024))
        assert_fail(
            sb.svc("backup", "adguardhome", extra_env={"MAGMUCOT_USB_ROOT": ""}),
            "too large for jffs",
            "oversized jffs backup",
        )


# ---------------------------------------------------------------------------
# Test 19: AdGuard Home dnsmasq.postconf, low-mem YAML, 3-restart failover
# ---------------------------------------------------------------------------

def test_19_adguard_postconf_yaml_failover() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        notify_log = sb.root / "notify_events.log"
        write_exec(
            sb.bin / "magmucot-notify",
            f"#!/bin/sh\nprintf '%s\\n' \"$*\" >> {str(notify_log)!r}\n",
        )
        # Mock curl: controllable HTTP code via file.
        curl_code = sb.root / "agh_curl_code"
        curl_code.write_text("200", encoding="utf-8")
        write_exec(
            sb.mock_bin / "curl",
            f"#!/bin/sh\ncat {str(curl_code)!r}\n",
        )
        sb.env_extra = {"MAGMUCOT_CURL": str(sb.mock_bin / "curl")}

        # Install mock AdGuardHome binary.
        agh_bin = sb.usb / "magmucot/pkg/adguardhome/AdGuardHome"
        agh_bin.parent.mkdir(parents=True, exist_ok=True)
        agh_bin.write_bytes(make_shell_binary("agh-live"))
        agh_bin.chmod(0o755)

        # Existing user lines in dnsmasq.postconf must be preserved.
        sb.postconf.write_text(
            "#!/bin/sh\n"
            "# USER CUSTOM LINE\n"
            'CONFIG="$1"\n'
            'echo "address=/myhost.lan/192.168.50.10" >> "$CONFIG"\n',
            encoding="utf-8",
        )
        sb.postconf.chmod(0o755)

        try:
            # Start in default upstream mode.
            st = parse_json(
                assert_ok(sb.adguard("start", extra_env=sb.env_extra), "adguard start"),
                "agh start",
            )
            assert st["running"] is True and st["dns_mode"] == "upstream" and st["postconf_active"] is True

            yaml_text = (sb.cfg / "adguard/AdGuardHome.yaml").read_text()
            assert "cache_size: 4194304" in yaml_text
            assert "port: 5353" in yaml_text
            assert "size_memory: 500" in yaml_text
            assert "'192.0.2.53'" in yaml_text, "default upstream should prefer WAN DNS"

            # Verify dnsmasq.postconf syntax & user line preservation.
            pc_text = sb.postconf.read_text()
            assert "# USER CUSTOM LINE" in pc_text
            assert 'address=/myhost.lan/192.168.50.10' in pc_text
            assert "server=127.0.0.1#5353" in pc_text
            assert_ok(run_cmd(["/bin/sh", "-n", str(sb.postconf)], env=sb.env()), "postconf sh -n upstream")

            # Run generated postconf against sample dnsmasq.conf while AdGuardHome is running.
            dconf = sb.root / "dnsmasq.conf"
            dconf.write_text(
                "port=53\n"
                "servers-file=/tmp/resolv.dnsmasq\n"
                "dhcp-range=192.168.50.2,192.168.50.254,86400\n",
                encoding="utf-8",
            )
            assert_ok(run_cmd(["/bin/sh", str(sb.postconf), str(dconf)], env=sb.env()), "run postconf upstream")
            d_after = dconf.read_text()
            assert "# servers-file=/tmp/resolv.dnsmasq" in d_after
            assert "no-resolv" in d_after and "server=127.0.0.1#5353" in d_after
            assert "dhcp-range=" in d_after
            assert "address=/myhost.lan/192.168.50.10" in d_after

            # Switch to direct mode (port 53 non-conflict moves dnsmasq to 5354).
            assert_ok(
                sb.adguard("set-config", stdin="dns_mode=direct\nuser_rules=@@||safe.example's.com^\n", extra_env=sb.env_extra),
                "adguard set direct",
            )
            yaml_dir = (sb.cfg / "adguard/AdGuardHome.yaml").read_text()
            assert "port: 53\n" in yaml_dir
            assert "127.0.0.1:5354" in yaml_dir
            assert "safe.example''s.com" in yaml_dir, "single quote must be YAML-escaped"
            assert_ok(run_cmd(["/bin/sh", "-n", str(sb.postconf)], env=sb.env()), "postconf sh -n direct")

            dconf2 = sb.root / "dnsmasq2.conf"
            dconf2.write_text("port=53\ndhcp-range=192.168.50.2,192.168.50.254,86400\n", encoding="utf-8")
            assert_ok(run_cmd(["/bin/sh", str(sb.postconf), str(dconf2)], env=sb.env()), "run postconf direct")
            assert "port=5354" in dconf2.read_text()
            assert "\nport=53\n" not in "\n" + dconf2.read_text()

            # Invalid config rejected.
            assert_fail(sb.adguard("set-config", stdin="ui_port=80\n", extra_env=sb.env_extra), "range", "low port")
            assert_fail(sb.adguard("set-config", stdin="dns_mode=bogus\n", extra_env=sb.env_extra), "invalid", "bad mode")

            # Simulate 3 failed health-check restarts -> 4th watchdog triggers failover.
            curl_code.write_text("000", encoding="utf-8")
            for attempt in range(1, 4):
                p = sb.adguard("watchdog", extra_env=sb.env_extra)
                assert_fail(p, f'"attempt":{attempt}', f"watchdog attempt {attempt}")
            p_fail = sb.adguard("watchdog", extra_env=sb.env_extra)
            out_fail = assert_fail(p_fail, '"failover":true', "watchdog failover")
            fo = parse_json(out_fail.splitlines()[0], "failover json")
            assert fo["ok"] is False and fo["failover"] is True

            # Verify postconf block removed, user lines intact, NO public DNS injected, notify fired.
            pc_final = sb.postconf.read_text()
            assert "# MAGMUCOT-AGH-BEGIN" not in pc_final
            assert "# USER CUSTOM LINE" in pc_final
            assert 'address=/myhost.lan/192.168.50.10' in pc_final
            for pub_dns in ("1.1.1.1", "8.8.8.8", "9.9.9.9", "quad9", "cloudflare"):
                assert pub_dns not in pc_final, f"public DNS bypass injected into postconf: {pub_dns}"
            assert "dns_error" in notify_log.read_text()
            assert "restart_dnsmasq" in sb.svc_log.read_text()
            st_fo = parse_json(assert_ok(sb.adguard("status-json", extra_env=sb.env_extra), "status fo"), "status fo")
            assert st_fo["running"] is False and st_fo["failover_active"] is True
            assert st_fo["postconf_active"] is False

            # cleanup-logs removes USB querylog files.
            qdir = sb.usb / "magmucot/data/adguard/data"
            qdir.mkdir(parents=True, exist_ok=True)
            (qdir / "querylog.json").write_text("{}\n", encoding="utf-8")
            cl = parse_json(assert_ok(sb.adguard("cleanup-logs", extra_env=sb.env_extra), "cleanup-logs"), "cl")
            assert cl["removed"] == 1 and not (qdir / "querylog.json").exists()
        finally:
            kill_pid_file(sb.run / "adguard.pid")


# ---------------------------------------------------------------------------
# Test 20: Threat Guard (atomic ipset swap, anti-lockout, maxelem, .txt.gz, rollback)
# ---------------------------------------------------------------------------

def test_20_threat_guard() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        sb.update_nvram({
            "lan_ipaddr": "192.168.50.1",
            "wan0_ipaddr": "198.51.100.77",
            "wan0_ipv6_ipaddr": "2001:db8:abcd::1",
        })
        ipset_log = sb.root / "ipset.jsonl"
        ipt4_state = sb.root / "ipt4.state"
        ipt6_state = sb.root / "ipt6.state"
        ipt4_log = sb.root / "ipt4.log"
        ipt6_log = sb.root / "ipt6.log"

        mock_ipset = write_exec(
            sb.mock_bin / "ipset",
            f"""#!/usr/bin/env python3
import json, sys
args = sys.argv[1:]
stdin_data = sys.stdin.read() if args and args[0] == "restore" else ""
with open({str(ipset_log)!r}, "a") as fh:
    fh.write(json.dumps({{"argv": args, "stdin": stdin_data}}) + "\\n")
""",
        )

        def make_ipt_mock(name: str, state_file: Path, log_file: Path) -> Path:
            return write_exec(
                sb.mock_bin / name,
                f"""#!/usr/bin/env python3
import json, os, sys
args = sys.argv[1:]
with open({str(log_file)!r}, "a") as fh:
    fh.write(" ".join(args) + "\\n")
sf = {str(state_file)!r}
rules = json.loads(open(sf).read()) if os.path.exists(sf) else []
if not args:
    sys.exit(0)
if args[0] in ("-I", "-A"):
    chain = args[1]
    rule = " ".join(args[2:]) if args[0] == "-A" else " ".join(args[3:])
    rules.append([chain, rule])
    open(sf, "w").write(json.dumps(rules))
    sys.exit(0)
if args[0] == "-D":
    chain = args[1]
    rule = " ".join(args[2:])
    pair = [chain, rule]
    if pair in rules:
        rules.remove(pair)
        open(sf, "w").write(json.dumps(rules))
        sys.exit(0)
    sys.exit(1)
sys.exit(0)
""",
            )

        mock_ipt4 = make_ipt_mock("iptables", ipt4_state, ipt4_log)
        mock_ipt6 = make_ipt_mock("ip6tables", ipt6_state, ipt6_log)

        v4_feed = sb.www / "drop.txt"
        v4_feed.write_text(
            "; Spamhaus DROP test\n"
            "203.0.113.0/24 ; SBL101\n"
            "192.0.2.0/24 ; SBL102\n"
            "45.83.220.0/24 ; SBL103\n"
            "91.240.118.0/24 ; SBL104\n"
            "185.220.101.0/24 ; SBL105\n"
            "198.51.100.0/24 ; overlaps wan0_ipaddr 198.51.100.77\n"
            "10.0.0.0/8 ; RFC1918\n"
            "172.16.0.0/12 ; RFC1918\n"
            "172.20.1.0/24 ; RFC1918 sub\n"
            "192.168.0.0/16 ; RFC1918\n"
            "192.168.50.1/32 ; LAN IP\n"
            "100.64.0.0/10 ; CGNAT\n"
            "127.0.0.0/8 ; loopback\n"
            "127.0.0.1 ; loopback host\n"
            "169.254.0.0/16 ; link-local\n"
            "0.0.0.0/8 ; zero\n"
            "224.0.0.0/4 ; multicast\n"
            "240.0.0.0/4 ; reserved\n"
            "1.0.0.0/7 ; too broad\n"
            "999.1.1.1 ; invalid\n"
            "1.2.3.4; a benign comment\n",  # ';' comment stripped -> wait: 1.2.3.4 IS valid IP after stripping ; comment!
            encoding="utf-8",
        )
        v6_feed = sb.www / "dropv6.txt"
        v6_feed.write_text(
            "; DROPv6\n"
            "2606:4700::/32\n"
            "2001:4860::/32\n"
            "2001:db8::/32 ; overlaps wan0_ipv6_ipaddr\n"
            "::/128\n"
            "::1/128\n"
            "fe80::/10\n"
            "fc00::/7\n"
            "fd00::1/128\n"
            "ff00::/8\n"
            "2000::/8 ; too broad\n",
            encoding="utf-8",
        )

        t_env = {
            "MAGMUCOT_IPSET": str(mock_ipset),
            "MAGMUCOT_IPTABLES": str(mock_ipt4),
            "MAGMUCOT_IP6TABLES": str(mock_ipt6),
            "MAGMUCOT_SPAMHAUS_V4_URL": fixture_url("drop.txt"),
            "MAGMUCOT_SPAMHAUS_V6_URL": fixture_url("dropv6.txt"),
        }
        # Defaults check: maxelem 16384 / 4096.
        gcfg = parse_json(assert_ok(sb.threat("get-config", extra_env=t_env), "threat get-config"), "gcfg")
        assert gcfg["maxelem4"] == 16384 and gcfg["maxelem6"] == 4096
        assert gcfg["enabled"] is False and gcfg["spamhaus_drop"] is True

        # Reject non-HTTPS when MAGMUCOT_TEST_HTTP=0.
        assert_fail(
            sb.threat("update", extra_env={**t_env, "MAGMUCOT_TEST_HTTP": "0"}),
            "validation failed",
            "threat non-https reject",
        )

        # Valid update with atomic swap & .txt.gz persistence.
        upd = parse_json(assert_ok(sb.threat("update", extra_env=t_env), "threat update"), "upd")
        assert upd["ok"] is True and upd["entries_v4"] == 6 and upd["entries_v6"] == 2, upd

        recs = [json.loads(line) for line in ipset_log.read_text().splitlines()]
        argvs = [r["argv"] for r in recs]
        assert ["create", "magmucot_threat4", "hash:net", "family", "inet", "maxelem", "16384", "-exist"] in argvs
        assert ["create", "magmucot_threat6", "hash:net", "family", "inet6", "maxelem", "4096", "-exist"] in argvs
        assert ["swap", "magmucot_threat4_tmp", "magmucot_threat4"] in argvs
        assert ["destroy", "magmucot_threat4_tmp"] in argvs
        assert ["swap", "magmucot_threat6_tmp", "magmucot_threat6"] in argvs

        good4_gz = sb.cfg / "threat/last_good_v4.txt.gz"
        good6_gz = sb.cfg / "threat/last_good_v6.txt.gz"
        assert good4_gz.is_file() and good6_gz.is_file()
        saved4 = set(gzip.decompress(good4_gz.read_bytes()).decode().splitlines())
        assert saved4 == {
            "1.2.3.4/32",
            "45.83.220.0/24",
            "91.240.118.0/24",
            "185.220.101.0/24",
            "192.0.2.0/24",
            "203.0.113.0/24",
        }, f"unexpected v4 filtered set: {saved4}"
        saved6 = set(gzip.decompress(good6_gz.read_bytes()).decode().splitlines())
        assert saved6 == {"2001:4860::/32", "2606:4700::/32"}, f"unexpected v6 filtered set: {saved6}"

        # Enable installs chain & jumps in both iptables and ip6tables.
        st_en = parse_json(assert_ok(sb.threat("enable", extra_env=t_env), "threat enable"), "st_en")
        assert st_en["enabled"] is True and st_en["active"] is True
        i4 = ipt4_log.read_text()
        i6 = ipt6_log.read_text()
        assert "-I INPUT 1 -j MAGMUCOT_THREAT" in i4
        assert "-I FORWARD 1 -j MAGMUCOT_THREAT" in i4
        assert "-A MAGMUCOT_THREAT -i lo -j RETURN" in i4
        assert "-I INPUT 1 -j MAGMUCOT_THREAT" in i6

        # Corrupt feed (< 5 valid v4 entries for Spamhaus) triggers rollback to last_good_v4.txt.gz.
        ipset_log.write_text("", encoding="utf-8")
        v4_feed.write_text("garbage\n203.0.113.0/24\n", encoding="utf-8")
        bad_out = assert_fail(sb.threat("update", extra_env=t_env), "validation failed", "corrupt feed")
        bad_j = parse_json(bad_out.splitlines()[0], "corrupt json")
        assert bad_j["ok"] is False and bad_j["entries_v4"] == 6
        assert set(gzip.decompress(good4_gz.read_bytes()).decode().splitlines()) == saved4
        rb_recs = [json.loads(line) for line in ipset_log.read_text().splitlines()]
        assert any(r["argv"] == ["swap", "magmucot_threat4_tmp", "magmucot_threat4"] for r in rb_recs)
        restore_in = "".join(r["stdin"] for r in rb_recs if r["argv"][:1] == ["restore"])
        assert "203.0.113.0/24" in restore_in and "45.83.220.0/24" in restore_in

        # Disable removes chain.
        st_dis = parse_json(assert_ok(sb.threat("disable", extra_env=t_env), "threat disable"), "st_dis")
        assert st_dis["enabled"] is False and st_dis["active"] is False
        assert "-X MAGMUCOT_THREAT" in ipt4_log.read_text()


# ---------------------------------------------------------------------------
# Test 21: magmucot-speedtest, magmucot-sync, magmucot-stats
# ---------------------------------------------------------------------------

def test_21_speedtest_sync_stats() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        sb.update_nvram({"lan_ipaddr": "192.168.50.1", "wan0_ifname": "eth0", "fc_disable": "0", "runner_disable": "0"})
        proc = sb.root / "proc"
        (proc / "net").mkdir(parents=True)
        (proc / "net/dev").write_text("Inter-| Receive | Transmit\n face | bytes | bytes\n"
                                     " eth0: 1234 8 0 0 0 0 0 0 5678 9 0 0 0 0 0 0\n")
        (proc / "net/arp").write_text("IP address HW type Flags HW address Mask Device\n"
                                     "192.168.50.10 0x1 0x2 02:00:00:00:00:01 * br0\n")
        (proc / "stat").write_text("cpu 10 5 10 100 0 0 0 0 0 0\ncpu0 10 5 10 100 0 0 0 0 0 0\n")
        (proc / "uptime").write_text("1000.20 422.05\n")
        (proc / "loadavg").write_text("0.12 0.13 0.15 1/100 100\n")
        shutil.copyfile(sb.meminfo, proc / "meminfo")
        mnt_root = sb.root / "mnt"
        usb_vol = mnt_root / "USB"
        (usb_vol / "docs").mkdir(parents=True, exist_ok=True)
        (usb_vol / "magmucot").mkdir(parents=True, exist_ok=True)
        sb.mounts.write_text(f"/dev/sda1 {usb_vol} ext4 rw 0 0\n", encoding="utf-8")

        # --- magmucot-speedtest ---
        mock_iperf = write_exec(
            sb.mock_bin / "iperf3",
            """#!/bin/sh
if [ "$1" = "-s" ]; then
    sleep 30 & child=$!
    trap 'kill "$child" 2>/dev/null || :; exit 0' TERM INT
    wait "$child"
    exit 0
fi
cat <<'EOF'
{"end":{"sum_sent":{"bits_per_second":500000000,"bytes":62500000},"sum_received":{"bits_per_second":600000000,"bytes":75000000}}}
EOF
""",
        )
        ls_bin = write_exec(
            usb_vol / "magmucot/pkg/librespeed/librespeed-cli",
            """#!/bin/sh
if [ "$1" = "--list" ]; then
    echo "1: Local Test Server"
    echo "2: Second Server"
    exit 0
fi
cat <<'EOF'
{"download":250.5,"upload":120.25,"ping":12.3,"jitter":1.4,"bytes_received":50000000,"bytes_sent":25000000,"server":{"name":"Local Test Server"}}
EOF
""",
        )
        speedtest = sb.install_patched_script("magmucot-speedtest", [
            ("/proc/net/dev", str(proc / "net/dev")),
            ("/proc/mounts", str(sb.mounts)),
            (r"\/tmp\/mnt", str(mnt_root).replace("/", r"\/")),
            ("/opt/bin/librespeed-cli", str(sb.root / "no-ls")),
            ("/usr/sbin/iperf3", str(mock_iperf)),
            ("/usr/bin/iperf3", str(sb.root / "no-ipf1")),
            ("/opt/bin/iperf3", str(sb.root / "no-ipf2")),
        ])
        st_env = sb.env({"MAGMUCOT_USB_ROOT": str(usb_vol)})
        try:
            sp_st = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "status-json"], env=st_env), "speed status"), "sp_st")
            assert sp_st["librespeed_installed"] is True and sp_st["iperf_installed"] is True
            assert sp_st["lan_ip"] == "192.168.50.1"

            srvs = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "servers"], env=st_env), "speed servers"), "srvs")
            assert len(srvs) == 2 and srvs[0]["id"] == "1"

            # Validation rejections & iperf client RFC1918 guard.
            assert_fail(run_cmd(["/bin/sh", str(speedtest), "run-internet", "", "http://x;id", "10", "0"], env=st_env), "invalid custom_url")
            assert_fail(run_cmd(["/bin/sh", str(speedtest), "iperf-client", "8.8.8.8", "5201", "5"], env=st_env), "rfc1918")
            assert_fail(run_cmd(["/bin/sh", str(speedtest), "record-lan", "1", "1", "1", "1"], env=st_env), "usage:")

            # Record 21 iperf-client entries -> verify MAX_HISTORY=20 cap & USB storage path.
            for i in range(21):
                ipc = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "iperf-client", "192.168.50.10", "5201", "5"], env=st_env), f"iperf-client {i}"), "ipc")
                assert ipc["mode"] == "iperf-client" and ipc["download_mbps"] == 600.0 and ipc["upload_mbps"] == 500.0
            hist_path = usb_vol / "magmucot/data/speedtest-history.json"
            assert hist_path.is_file()
            assert len(parse_json(hist_path.read_text(), "hist")) == 20

            # run-internet completes with mock librespeed-cli.
            ri = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "run-internet", "1", "", "5", "0"], env=st_env), "run-internet"), "ri")
            assert ri["started"] is True
            for _ in range(40):
                sp_now = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "status-json"], env=st_env), "poll"), "sp_now")
                if not sp_now["running"]:
                    break
                time.sleep(0.1)
            assert not sp_now["running"] and sp_now["history"][-1]["mode"] == "internet"
            assert_ok(run_cmd(["/bin/sh", str(speedtest), "cancel"], env=st_env), "cancel idle")

            # iperf-start / iperf-stop
            ip_s = parse_json(assert_ok(run_cmd(["/bin/sh", str(speedtest), "iperf-start", "5201", "30"], env=st_env), "iperf-start"), "ip_s")
            assert ip_s["running"] is True
            assert_ok(run_cmd(["/bin/sh", str(speedtest), "iperf-stop"], env=st_env), "iperf-stop")
        finally:
            kill_pid_file(sb.run / "iperf3-server.pid")
            kill_pid_file(sb.run / "iperf3-timer.pid")
            kill_pid_file(sb.run / "speedtest.pid")

        # --- magmucot-sync ---
        cru_log = sb.root / "cru.log"
        write_exec(sb.mock_bin / "cru", f"#!/bin/sh\nprintf '%s\\n' \"$*\" >> {str(cru_log)!r}\n")
        st_args_log = sb.root / "syncthing.args"
        write_exec(
            usb_vol / "magmucot/pkg/syncthing/syncthing",
            f"""#!/bin/sh
printf '%s\\n' "$*" > {str(st_args_log)!r}
sleep 30 & child=$!
trap 'kill "$child" 2>/dev/null || :; exit 0' TERM INT
wait "$child"
""",
        )
        rc_args_log = sb.root / "rclone.args"
        write_exec(
            usb_vol / "magmucot/pkg/rclone/rclone",
            f"""#!/bin/sh
if [ "$1" = "listremotes" ]; then
    echo "gdrive:"
    exit 0
fi
printf '%s\\n' "$*" >> {str(rc_args_log)!r}
exit 0
""",
        )
        sync = sb.install_patched_script("magmucot-sync", [
            ("/tmp/mnt", str(mnt_root)),
            ("/proc/mounts", str(sb.mounts)),
            (r"\/tmp\/mnt", str(mnt_root).replace("/", r"\/")),
            ("/opt/bin/syncthing", str(sb.root / "no-st")),
            ("/opt/bin/rclone", str(sb.root / "no-rc")),
        ])
        try:
            # USB discovery also checks the mount table when the override is empty.
            mounted = sb.mounts.read_text()
            sb.mounts.write_text("")
            assert_fail(
                run_cmd(["/bin/sh", str(sync), "syncthing-start"], env=sb.env({"MAGMUCOT_USB_ROOT": ""})),
                "usb storage must be mounted",
                "syncthing without usb",
            )
            sb.mounts.write_text(mounted)
            ss = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "syncthing-start"], env=st_env), "syncthing-start"), "ss")
            assert ss["running"] is True and ss["home"] == f"{usb_vol}/magmucot/data/syncthing"
            st_args = st_args_log.read_text()
            assert f"--home={usb_vol}/magmucot/data/syncthing" in st_args
            assert "--gui-address=192.168.50.1:8384" in st_args

            sp2 = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "syncthing-set-port", "8385"], env=st_env), "set-port"), "sp2")
            assert sp2["port"] == 8385 and sp2["running"] is True

            # rclone path guards.
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", "/etc/passwd", "gdrive:b", "0 3 * * *"], env=st_env), "forbidden")
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", "/jffs/configs", "gdrive:b", "0 3 * * *"], env=st_env), "forbidden")
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", f"{usb_vol}/../etc", "gdrive:b", "0 3 * * *"], env=st_env), "traversal")
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", str(usb_vol), "gdrive:b", "0 3 * * *"], env=st_env), "volume/folder")
            sym_dir = usb_vol / "symdocs"
            sym_dir.symlink_to(sb.root)
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", str(sym_dir), "gdrive:b", "0 3 * * *"], env=st_env), "symlink")
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", f"{usb_vol}/docs", "nocolon", "0 3 * * *"], env=st_env), "remote_dest")
            assert_fail(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "j1", f"{usb_vol}/docs", "gdrive:b", "* * * * * *"], env=st_env), "cron")

            # Valid rclone job, listremotes, run, logs redaction, del, unmount.
            assert_ok(run_cmd(["/bin/sh", str(sync), "rclone-add-job", "job1", f"{usb_vol}/docs", "gdrive:backup", "0 3 * * *", "512", "1"], env=st_env), "add job")
            assert "a magmucot_rclone_job1" in cru_log.read_text()
            rclone_conf = sb.cfg / "rclone/rclone.conf"
            rclone_conf.write_text("[gdrive]\ntype = drive\n", encoding="utf-8")
            rems = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "rclone-list-remotes"], env=st_env), "list-remotes"), "rems")
            assert rems["remotes"] == ["gdrive:"]
            rr = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "rclone-run", "job1"], env=st_env), "rclone-run"), "rr")
            assert rr["ok"] is True
            sync_st = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "status-json"], env=st_env)))
            jobs = sync_st["rclone"]["jobs"]
            assert len(jobs) == 1 and jobs[0]["id"] == "job1" and jobs[0]["enabled"] is True
            assert jobs[0]["bwlimit_kbps"] == 512 and jobs[0]["schedule_cron"] == "0 3 * * *"
            last = sync_st["rclone"]["last_status"]
            assert last["job_id"] == "job1" and last["status"] == "ok" and last["exit_code"] == 0
            r_args = rc_args_log.read_text()
            assert "--bwlimit 512k" in r_args and f"-- {usb_vol}/docs gdrive:backup" in r_args

            (sb.run / "rclone.log").write_text("ERROR Bearer SUPER_SECRET_TOK password=MYPW\n", encoding="utf-8")
            rlogs = assert_ok(run_cmd(["/bin/sh", str(sync), "logs", "rclone"], env=st_env), "rclone logs")
            assert "SUPER_SECRET_TOK" not in rlogs and "MYPW" not in rlogs

            assert_ok(run_cmd(["/bin/sh", str(sync), "rclone-del-job", "job1"], env=st_env), "del job")
            assert "d magmucot_rclone_job1" in cru_log.read_text()
            assert_ok(run_cmd(["/bin/sh", str(sync), "unmount", str(usb_vol)], env=st_env), "sync unmount")
            st_after = parse_json(assert_ok(run_cmd(["/bin/sh", str(sync), "status-json"], env=st_env), "sync status"), "sync status")
            assert st_after["syncthing"]["running"] is False
        finally:
            kill_pid_file(sb.run / "syncthing.pid")

        # --- magmucot-stats ---
        write_exec(
            sb.mock_bin / "vnstat",
            """#!/bin/sh
cat <<'EOF'
{"vnstatversion":"2.13","interfaces":[{"name":"eth0","traffic":{"hour":[{"date":{"year":2026,"month":12,"day":15},"time":{"hour":14},"rx":1000,"tx":2000}],"day":[{"date":{"year":2026,"month":12,"day":15},"rx":5000,"tx":6000}],"month":[{"date":{"year":2026,"month":12},"rx":7000,"tx":8000}],"top":[]}}]}
EOF
""",
        )
        write_exec(
            sb.mock_bin / "tc",
            """#!/bin/sh
if [ "$2" = "-j" ]; then
    exit 1
fi
cat <<'EOF'
qdisc cake 8001: root refcnt 2 bandwidth 500Mbit diffserv3
 Sent 123456 bytes 789 pkt (dropped 3, overlimits 10 requeues 0)
 backlog 0b 0p requeues 0
                   Bulk  Best Effort        Voice
  Tin 0           Tin 1           Tin 2
  pk_delay        100us           200us            50us
  av_delay         20us            40us            10us
  sp_delay          5us            10us             2us
  bytes          100000          200000           30000
  drops               1               2               0
  marks               4               5               0
EOF
""",
        )
        cake_st = sb.run / "cake-qos.status"
        cake_st.write_text("active", encoding="utf-8")
        stats = sb.install_patched_script("magmucot-stats", [
            ("/proc/mounts", str(sb.mounts)),
            (r"\/tmp\/mnt", str(mnt_root).replace("/", r"\/")),
            ("/sys/", f"{sb.root}/sys/"),
            ("/proc/", f"{proc}/"),
            ("/var/run/cake-qos.status", str(cake_st)),
            ("/bin/fc", str(sb.root / "no-fc")),
        ])
        si1 = parse_json(assert_ok(run_cmd(["/bin/sh", str(stats), "sysinfo-json"], env=st_env), "sysinfo 1"), "si1")
        assert si1["cpu"]["sampled"] is False and si1["memory"]["total_kb"] > 0
        (proc / "stat").write_text("cpu 20 5 10 130 0 0 0 0 0 0\ncpu0 20 5 10 130 0 0 0 0 0 0\n")
        si2 = parse_json(assert_ok(run_cmd(["/bin/sh", str(stats), "sysinfo-json"], env=st_env), "sysinfo 2"), "si2")
        assert si2["cpu"]["sampled"] is True

        tr = parse_json(assert_ok(run_cmd(["/bin/sh", str(stats), "traffic-json"], env=st_env), "traffic-json"), "tr")
        assert tr["hw_accel_caveat"] is True and tr["vnstat_installed"] is True
        assert tr["vnstat"]["vnstatversion"] == "2.13"
        assert tr["arp"]["count"] == 1 and tr["arp"]["devices"][0]["ip"] == "192.168.50.10"
        wan = next(iface for iface in tr["interfaces"] if iface["role"] == "wan")
        assert wan["name"] == "eth0" and (wan["rx_bytes"], wan["tx_bytes"]) == (1234, 5678)

        qos = parse_json(assert_ok(run_cmd(["/bin/sh", str(stats), "qos-json"], env=st_env), "qos-json"), "qos")
        assert qos["wan_if"] == "eth0" and qos["cake_status"] == "active"
        assert qos["wan_qdiscs"][0]["qdisc"] == "cake"
        assert qos["wan_qdiscs"][0]["ecn_marks"] == 9
        assert len(qos["wan_qdiscs"][0]["tins"]) == 3

        exp_json = parse_json(assert_ok(run_cmd(["/bin/sh", str(stats), "export", "json"], env=st_env), "export json"), "exp_json")
        assert "interfaces" in exp_json
        exp_csv = assert_ok(run_cmd(["/bin/sh", str(stats), "export", "csv"], env=st_env), "export csv")
        csv_lines = exp_csv.splitlines()
        assert csv_lines[0] == "timestamp,scope,interface,role_or_period,rx_bytes,tx_bytes,rx_packets,tx_packets"
        assert any(",vnstat_hour,eth0,2026-12-15T14,1000,2000,0,0" in ln for ln in csv_lines)
        assert any(",vnstat_day,eth0,2026-12-15,5000,6000,0,0" in ln for ln in csv_lines)
        assert any(",vnstat_month,eth0,2026-12,7000,8000,0,0" in ln for ln in csv_lines)


# ---------------------------------------------------------------------------
# Test 22: C unit test harness compiled from release/src/router/httpd/magmucot_cgi.c
# ---------------------------------------------------------------------------

C_HARNESS = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <unistd.h>

/* Exercise the complete CGI validation / pipe path without executing a helper. */
static int test_access(const char *file, int mode)
{
    return mode == X_OK && strncmp(file, "/usr/sbin/", 10) == 0 ? 0 : -1;
}

static int test_execve(const char *path, char *const argv[], char *const envp[])
{
    int i;
    (void)envp;
    if (strcmp(path, argv[0]) != 0)
        _exit(126);
    for (i = 0; argv[i]; ++i)
        dprintf(STDOUT_FILENO, "%s%s", i ? " " : "", argv[i]);
    _exit(0);
}

/* Some host libcs lack the firmware's strlcpy. */
static size_t test_strlcpy(char *dst, const char *src, size_t size)
{
    size_t len = strlen(src);
    if (size) {
        size_t copied = len < size - 1 ? len : size - 1;
        memcpy(dst, src, copied);
        dst[copied] = '\0';
    }
    return len;
}

#define strlcpy test_strlcpy
#define access test_access
#define execve test_execve
#include "magmucot_cgi.c"
#undef execve
#undef access
#undef strlcpy

static int checks = 0;

#define CHECK(expr) do { \
    checks++; \
    if (!(expr)) { \
        fprintf(stderr, "FAIL line %d: %s\n", __LINE__, #expr); \
        return 1; \
    } \
} while (0)

static void call_api(const char *url, const char *post_body, char *out, size_t out_sz)
{
    FILE *in = NULL;
    FILE *resp = NULL;
    size_t n;

    out[0] = '\0';
    if (post_body) {
        size_t len = strlen(post_body);
        in = tmpfile();
        assert(in != NULL);
        if (len > 0)
            assert(fwrite(post_body, 1, len, in) == len);
        rewind(in);
        do_magmucot_api_post((char *)url, in, (int)len, NULL);
        fclose(in);
    } else {
        do_magmucot_api_post((char *)url, NULL, 0, NULL);
    }

    resp = tmpfile();
    assert(resp != NULL);
    do_magmucot_api_cgi((char *)url, resp);
    rewind(resp);
    n = fread(out, 1, out_sz - 1, resp);
    out[n] = '\0';
    fclose(resp);
}

int main(void)
{
    char buf[4096];
    char ext[16];
    unsigned long num = 0;
    size_t i;
    const char *mutating[] = {
        "pkg_install", "pkg_install_local", "pkg_update", "pkg_rollback",
        "pkg_remove", "pkg_start", "pkg_stop", "pkg_restart", "pkg_backup",
        "pkg_autostart", "pkg_restore", "adguard_start", "adguard_stop",
        "adguard_restart", "adguard_cleanup_logs", "adguard_set_config",
        "threat_enable", "threat_disable", "threat_update",
        "threat_set_config", "threat_set_lists", "speed_run_internet",
        "speed_cancel", "speed_iperf_start", "speed_iperf_stop",
        "speed_iperf_client", "sync_start", "sync_stop",
        "sync_set_port", "sync_add_job", "sync_del_job", "sync_run_job",
        "notify_set_config", "notify_test", "webdav_enable", "webdav_disable",
        "webdav_start", "webdav_stop", "webdav_regen_cert",
        "webdav_set_config", "webdav_add_user", "webdav_del_user",
        "threat_update_start", "notify_test_start", "sync_run_job_start",
        "speed_iperf_client_start", NULL
    };

    /* 1. mag_valid_pkg_id */
    for (i = 0; mag_allowed_pkgs[i] != NULL; i++) {
        CHECK(mag_valid_pkg_id(mag_allowed_pkgs[i]) == 1);
    }
    CHECK(mag_valid_pkg_id(NULL) == 0);
    CHECK(mag_valid_pkg_id("") == 0);
    CHECK(mag_valid_pkg_id("busybox") == 0);
    CHECK(mag_valid_pkg_id("adguardhome;id") == 0);
    CHECK(mag_valid_pkg_id("../adguardhome") == 0);
    CHECK(mag_valid_pkg_id("adguardhome ") == 0);
    CHECK(mag_valid_pkg_id("adguardhome\n") == 0);

    /* 2. mag_valid_digits */
    CHECK(mag_valid_digits("0", 0, 100, &num) == 1 && num == 0);
    CHECK(mag_valid_digits("65535", 1024, 65535, &num) == 1 && num == 65535);
    CHECK(mag_valid_digits("1023", 1024, 65535, &num) == 0);
    CHECK(mag_valid_digits("65536", 1024, 65535, &num) == 0);
    CHECK(mag_valid_digits("12345678901", 0, 999999999UL, &num) == 0);
    CHECK(mag_valid_digits("-1", 0, 100, &num) == 0);
    CHECK(mag_valid_digits("+1", 0, 100, &num) == 0);
    CHECK(mag_valid_digits("12;id", 0, 100, &num) == 0);
    CHECK(mag_valid_digits("", 0, 100, &num) == 0);
    CHECK(mag_valid_digits(NULL, 0, 100, &num) == 0);

    /* 3. mag_valid_token */
    CHECK(mag_valid_token("job_1-ok.2", 32) == 1);
    CHECK(mag_valid_token("abcd", 4) == 1);
    CHECK(mag_valid_token("abcde", 4) == 0);
    CHECK(mag_valid_token("", 16) == 0);
    CHECK(mag_valid_token(NULL, 16) == 0);
    CHECK(mag_valid_token("a/b", 16) == 0);
    CHECK(mag_valid_token("a;id", 16) == 0);
    CHECK(mag_valid_token("$(id)", 16) == 0);
    CHECK(mag_valid_token("a b", 16) == 0);
    CHECK(mag_valid_token("a|b", 16) == 0);

    /* 4. mag_valid_safe_path */
    CHECK(mag_valid_safe_path("/tmp/magmucot-upload/pkg.tar.gz", "/tmp/magmucot-upload/") == 1);
    CHECK(mag_valid_safe_path("/tmp/mnt/USB/docs", "/tmp/mnt/") == 1);
    CHECK(mag_valid_safe_path("/tmp/mnt/../etc/passwd", "/tmp/mnt/") == 0);
    CHECK(mag_valid_safe_path("/tmp/magmucot-upload/a/..", "/tmp/magmucot-upload/") == 0);
    CHECK(mag_valid_safe_path("/etc/passwd", "/tmp/mnt/") == 0);
    CHECK(mag_valid_safe_path("/tmp/mnt/a\\b", "/tmp/mnt/") == 0);
    CHECK(mag_valid_safe_path("/tmp/mnt/a\nb", "/tmp/mnt/") == 0);
    CHECK(mag_valid_safe_path("/tmp/mnt/a\x7f", "/tmp/mnt/") == 0);
    CHECK(mag_valid_safe_path(NULL, "/tmp/mnt/") == 0);
    memset(buf, 'a', 260);
    memcpy(buf, "/tmp/mnt/", 9);
    buf[260] = '\0';
    CHECK(mag_valid_safe_path(buf, "/tmp/mnt/") == 0);

    /* 5. mag_valid_url_opt */
    CHECK(mag_valid_url_opt(NULL) == 1);
    CHECK(mag_valid_url_opt("") == 1);
    CHECK(mag_valid_url_opt("https://example.com/speed") == 1);
    CHECK(mag_valid_url_opt("http://192.168.1.1:8080/a") == 1);
    CHECK(mag_valid_url_opt("ftp://example.com/a") == 0);
    CHECK(mag_valid_url_opt("javascript:alert(1)") == 0);
    CHECK(mag_valid_url_opt("https://example.com/;id") == 0);
    CHECK(mag_valid_url_opt("https://example.com/$(id)") == 0);
    CHECK(mag_valid_url_opt("https://example.com/`id`") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a|b") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a&b") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a'b") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a\"b") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a b") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a<b>c") == 0);
    CHECK(mag_valid_url_opt("https://example.com/a\\b") == 0);
    memset(buf, 'x', 520);
    memcpy(buf, "https://", 8);
    buf[520] = '\0';
    CHECK(mag_valid_url_opt(buf) == 0);

    /* 6. mag_valid_ipv4 */
    CHECK(mag_valid_ipv4("192.168.50.1") == 1);
    CHECK(mag_valid_ipv4("0.0.0.0") == 1);
    CHECK(mag_valid_ipv4("255.255.255.255") == 1);
    CHECK(mag_valid_ipv4("256.0.0.1") == 0);
    CHECK(mag_valid_ipv4("1.2.3") == 0);
    CHECK(mag_valid_ipv4("1.2.3.4.5") == 0);
    CHECK(mag_valid_ipv4("1..3.4") == 0);
    CHECK(mag_valid_ipv4("0001.2.3.4") == 0);
    CHECK(mag_valid_ipv4("1.2.3.4;id") == 0);
    CHECK(mag_valid_ipv4("") == 0);
    CHECK(mag_valid_ipv4(NULL) == 0);

    /* 7. mag_valid_cron_field */
    CHECK(mag_valid_cron_field("0 3 * * *") == 1);
    CHECK(mag_valid_cron_field("*/15 1,2 1-5 * *") == 1);
    CHECK(mag_valid_cron_field("0 3 * * *;id") == 0);
    CHECK(mag_valid_cron_field("$(id)") == 0);
    CHECK(mag_valid_cron_field("0 3 * * *\n") == 0);
    CHECK(mag_valid_cron_field("") == 0);
    CHECK(mag_valid_cron_field(NULL) == 0);
    memset(buf, '1', 65);
    buf[65] = '\0';
    CHECK(mag_valid_cron_field(buf) == 0);

    /* 9. mag_valid_config_text */
    CHECK(mag_valid_config_text("a=1\nb=2\r\nc=\t3", 64) == 1);
    CHECK(mag_valid_config_text("", 64) == 1);
    CHECK(mag_valid_config_text("bad\x01text", 64) == 0);
    CHECK(mag_valid_config_text("bad\x7ftext", 64) == 0);
    /* maxlen excludes the trailing NUL (the payload buffer reserves +1). */
    CHECK(mag_valid_config_text("12345", 5) == 1);
    CHECK(mag_valid_config_text("123456", 5) == 0);
    CHECK(mag_valid_config_text(NULL, 64) == 0);

    /* 10. mag_valid_upload_ext */
    CHECK(mag_valid_upload_ext("AdGuardHome.tar.gz", ext, sizeof(ext)) == 1 && strcmp(ext, "tar.gz") == 0);
    CHECK(mag_valid_upload_ext("pkg.tgz", ext, sizeof(ext)) == 1 && strcmp(ext, "tgz") == 0);
    CHECK(mag_valid_upload_ext("rclone.zip", ext, sizeof(ext)) == 1 && strcmp(ext, "zip") == 0);
    CHECK(mag_valid_upload_ext("amneziawg.ipk", ext, sizeof(ext)) == 1 && strcmp(ext, "ipk") == 0);
    CHECK(mag_valid_upload_ext("backup.gz", ext, sizeof(ext)) == 1 && strcmp(ext, "gz") == 0);
    CHECK(mag_valid_upload_ext("evil.sh", ext, sizeof(ext)) == 0);
    CHECK(mag_valid_upload_ext("a.tar.gz.sh", ext, sizeof(ext)) == 0);
    CHECK(mag_valid_upload_ext("noext", ext, sizeof(ext)) == 0);
    CHECK(mag_valid_upload_ext("dot.", ext, sizeof(ext)) == 0);
    CHECK(mag_valid_upload_ext("a.zip", ext, 4) == 0);
    CHECK(mag_valid_upload_ext("", ext, sizeof(ext)) == 0);
    CHECK(mag_valid_upload_ext(NULL, ext, sizeof(ext)) == 0);

    /* 11. mag_urldecode */
    mag_urldecode(buf, sizeof(buf), "a+b%20c%2Fd%2fe%3Af%ZZ%2", strlen("a+b%20c%2Fd%2fe%3Af%ZZ%2"));
    CHECK(strcmp(buf, "a b c/d/e:f%ZZ%2") == 0);
    mag_urldecode(buf, 4, "abcdef", 6);
    CHECK(strcmp(buf, "abc") == 0);
    buf[0] = 'X';
    mag_urldecode(buf, 0, "abc", 3);
    CHECK(buf[0] == 'X');

    /* 12. mag_get_param_from */
    CHECK(mag_get_param_from("idx=9&id=adguardhome&x=a+b%21", "id", buf, sizeof(buf)) == 1 && strcmp(buf, "adguardhome") == 0);
    CHECK(mag_get_param_from("idx=9&id=adguardhome&x=a+b%21", "x", buf, sizeof(buf)) == 1 && strcmp(buf, "a b!") == 0);
    CHECK(mag_get_param_from("idx=9&id=", "id", buf, sizeof(buf)) == 1 && strcmp(buf, "") == 0);
    CHECK(mag_get_param_from("idx=9", "id", buf, sizeof(buf)) == 0);
    CHECK(mag_get_param_from(NULL, "id", buf, sizeof(buf)) == 0);
    CHECK(mag_get_param_from("id=1", NULL, buf, sizeof(buf)) == 0);
    CHECK(mag_get_param_from("id=1", "id", buf, 0) == 0);

    /* 13. API handler: GET rejected on ALL mutating actions */
    for (i = 0; mutating[i] != NULL; i++) {
        char qurl[128];
        snprintf(qurl, sizeof(qurl), "/magmucot_api.cgi?action=%s&id=adguardhome", mutating[i]);
        call_api(qurl, NULL, buf, sizeof(buf));
        CHECK(strstr(buf, "POST required for mutating actions") != NULL);
    }
    /* Query-string action with non-empty POST body lacking action is still rejected. */
    call_api("/magmucot_api.cgi?action=pkg_remove&id=adguardhome", "id=adguardhome", buf, sizeof(buf));
    CHECK(strstr(buf, "POST required for mutating actions") != NULL);

    /* POST action with param only in query string is rejected (post_only=1). */
    call_api("/magmucot_api.cgi?id=adguardhome", "action=pkg_remove", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid package id") != NULL);

    /* POST unknown package ID & shell injection rejected. */
    call_api("/magmucot_api.cgi", "action=pkg_install&id=unknownpkg", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid package id") != NULL);
    call_api("/magmucot_api.cgi", "action=pkg_install&id=adguardhome%3Bid", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid package id") != NULL);

    /* POST path traversal rejected. */
    call_api("/magmucot_api.cgi", "action=pkg_install_local&id=adguardhome&path=%2Ftmp%2Fmagmucot-upload%2F..%2Fetc%2Fpasswd", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid upload path") != NULL);
    call_api("/magmucot_api.cgi", "action=pkg_restore&id=adguardhome&path=%2Fjffs%2Fconfigs%2Fmagmucot%2Fbackups%2F..%2F..%2Fevil", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid backup path") != NULL);
    call_api("/magmucot_api.cgi", "action=webdav_enable&share=%2Ftmp%2Fmnt%2F..%2Fetc", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid share path") != NULL);
    call_api("/magmucot_api.cgi", "action=sync_add_job&id=bad%3Bid&source=%2Ftmp%2Fmnt%2FUSB%2Fd&remote=g%3Ab&cron=0+3+*+*+*", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid sync job parameters") != NULL);
    call_api("/magmucot_api.cgi", "action=sync_add_job&id=ok1&source=%2Ftmp%2Fmnt%2FUSB%2Fd&remote=g%3Ab&cron=0+3+*+*+*%3Bid", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid sync job parameters") != NULL);
    call_api("/magmucot_api.cgi", "action=speed_iperf_client&target=1.2.3.4%3Bid", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid target IPv4") != NULL);
    call_api("/magmucot_api.cgi", "action=speed_run_internet&custom_url=https%3A%2F%2Fx%2F%24%28id%29", buf, sizeof(buf));
    CHECK(strstr(buf, "invalid custom_url") != NULL);
    call_api("/magmucot_api.cgi", "action=no_such_action", buf, sizeof(buf));
    CHECK(strstr(buf, "unknown action") != NULL);
    call_api("/magmucot_api.cgi", "", buf, sizeof(buf));
    CHECK(strstr(buf, "missing action") != NULL);

    /* Read-only GET validation. */
    call_api("/magmucot_api.cgi?action=pkg_logs&id=badid", NULL, buf, sizeof(buf));
    CHECK(strstr(buf, "invalid package id") != NULL);
    call_api("/magmucot_api.cgi?action=job_status&job_id=..%2Fx", NULL, buf, sizeof(buf));
    CHECK(strstr(buf, "invalid job_id") != NULL);

    /* The helper stub returns the exact argv it received from the real dispatcher. */
    call_api("/magmucot_api.cgi", "action=threat_update_start", buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc async threat-update"));
    call_api("/magmucot_api.cgi", "action=notify_test_start&channel=all", buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc async notify-test all"));
    call_api("/magmucot_api.cgi", "action=sync_run_job_start&id=Job_1", buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc async rclone-run Job_1"));
    call_api("/magmucot_api.cgi", "action=speed_iperf_client_start&target=192.168.50.10&port=5201&duration=5", buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc async iperf-client 192.168.50.10 5201 5"));
    call_api("/magmucot_api.cgi?action=job_status&job_id=threat-update-threat-guard-1700000000-1222", NULL, buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc job-status threat-update-threat-guard-1700000000-1222"));
    call_api("/magmucot_api.cgi?action=sync_logs&target=errors", NULL, buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-sync logs errors"));
    call_api("/magmucot_api.cgi?action=stats_export&format=csv", NULL, buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-stats export csv"));
    CHECK(!strncmp(magmucot_api_mime_type(), "text/csv", 8));
    call_api("/magmucot_api.cgi?action=status", NULL, buf, sizeof(buf));
    CHECK(!strcmp(buf, "/usr/sbin/magmucot-svc status-json"));
    CHECK(!strncmp(magmucot_api_mime_type(), "application/json", 16));

    printf("C_HARNESS_OK checks=%d\n", checks);
    return 0;
}
"""


def test_22_c_cgi_validators() -> None:
    cc = shutil.which("cc")
    if not cc:
        raise RuntimeError("cc is required for C unit test harness")
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        inc = d / "stub_inc"
        inc.mkdir()
        (inc / "httpd.h").write_text("#ifndef STUB_HTTPD_H\n#define STUB_HTTPD_H\n#endif\n", encoding="utf-8")
        (inc / "shared.h").write_text(
            "#ifndef STUB_SHARED_H\n#define STUB_SHARED_H\n#endif\n",
            encoding="utf-8",
        )
        # Quoted firmware includes must not resolve against the source tree.
        shutil.copyfile(CGI_SRC, d / CGI_SRC.name)
        (inc / "json.h").write_text("/* no JSON library required */\n")
        harness = d / "harness.c"
        harness.write_text(C_HARNESS, encoding="utf-8")
        out_bin = d / "harness"
        compile_cmd = [
            cc,
            "-DRTBE58U",
            "-D_GNU_SOURCE",
            "-std=gnu89",
            "-Wall",
            "-Wextra",
            "-Werror",
            f"-I{inc}",
            str(harness),
            "-o",
            str(out_bin),
        ]
        assert_ok(run_cmd(compile_cmd, env=os.environ.copy()), "compile C harness")
        out = assert_ok(run_cmd([str(out_bin)], env=os.environ.copy()), "run C harness")
        assert "C_HARNESS_OK" in out, out
        print(out.strip())


# ---------------------------------------------------------------------------
# Test 23: asynchronous helper jobs and bounded lifecycle locks
# ---------------------------------------------------------------------------

def test_23_helper_routing_and_results() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        calls = sb.root / "calls"
        cases = [
            (("threat-update",), "magmucot-threat", ("update",)),
            (("notify-test", "all"), "magmucot-notify", ("test-job", "all")),
            (("rclone-run", "Job_1"), "magmucot-sync", ("rclone-run", "Job_1")),
            (("iperf-client", "192.168.50.10", "5201", "5"), "magmucot-speedtest",
             ("iperf-client", "192.168.50.10", "5201", "5")),
        ]
        for request, helper, expected in cases:
            write_exec(sb.bin / helper, f"""#!/bin/sh
printf '%s\\n' "$@" > {str(calls)!r}
echo '{{"ok":true,"sent":1,"errors":[]}}'
exit 0
""")
            reply = parse_json(assert_ok(sb.svc("async", *request), request[0]))
            assert reply["ok"] is True
            result = wait_job(sb, reply["job_id"])
            assert result["action"] == request[0] and result["state"] == "ok", result
            assert calls.read_text().splitlines() == list(expected)
            calls.unlink()
            assert parse_json(result["log"])["ok"] is True

        # Return a failure from the real notification entrypoint's disabled state.
        notify = sb.install_patched_script("magmucot-notify")
        shutil.copy2(notify, sb.bin / "magmucot-notify")
        reply = parse_json(assert_ok(sb.svc("async", "notify-test", "webhook")))
        result = wait_job(sb, reply["job_id"])
        assert result["state"] == "error" and "disabled" in result["log"].lower(), result
        assert not calls.exists()

        # Keep five helpers live without timing sleeps in the test. The next
        # request must not discard a running job to make room.
        release = sb.root / "release-jobs"
        write_exec(sb.bin / "magmucot-sync", f"""#!/bin/sh
[ ! -e /proc/$$/fd/8 ] && [ ! -e /proc/$$/fd/9 ] || exit 2
i=0
while [ ! -e {str(release)!r} ]; do
    i=$((i + 1))
    [ "$i" -lt 200 ] || exit 3
    sleep 0.05
done
awk 'BEGIN {{for (i=1; i<=220; i++) print "row-" i}}'
""")
        active = []
        try:
            for i in range(5):
                reply = parse_json(assert_ok(sb.svc("async", "rclone-run", f"job{i}", timeout=3)))
                active.append(reply["job_id"])
            assert_fail(sb.svc("async", "rclone-run", "overflow", timeout=3), "busy")
            for jid in active:
                assert parse_json(assert_ok(sb.svc("job-status", jid, timeout=3)))["state"] == "running"
        finally:
            release.touch()
        for jid in active:
            job = wait_job(sb, jid)
            assert job["state"] == "ok" and job["log"].splitlines()[-1] == "row-220"
            saved = (sb.run / "jobs" / f"{jid}.log").read_text().splitlines()
            assert len(saved) == 200 and saved[0] == "row-21"


def test_24_lifecycle_lock_timeout() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        with (sb.run / "lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            denied = sb.svc("boot", timeout=7)
            assert_fail(denied, "package lock timeout", "boot with busy package lock")
            assert "package lock timeout" in (sb.run / "svc.log").read_text()
        assert_ok(sb.svc("boot", timeout=7), "boot after package lock release")


def test_25_secondary_transfer_unmount() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        install_mock_builtins(sb)
        # Drive svc -> sync unmount, not just the sync command in isolation.
        # Only a child sleeper owned by this test can appear in the PID fixture.
        root = sb.root / "mnt"
        volume = root / "SECOND"
        src = volume / "photos"
        src.mkdir(parents=True)
        other = root / "OTHER"
        other.mkdir()
        sb.mounts.write_text(f"/dev/sdb1 {volume} ext4 rw 0 0\n")
        sb.svc_script.write_text(sb.svc_script.read_text().replace("/tmp/mnt", str(root)))
        sync = sb.install_patched_script("magmucot-sync", [
            ("/proc/mounts", str(sb.mounts)),
            ("/tmp/mnt", str(root)),
            (r"\/tmp\/mnt", str(root).replace("/", r"\/")),
        ])
        shutil.copy2(sync, sb.bin / "magmucot-sync")
        transfer = sb.root / "rclone-sleeper"
        transfer.symlink_to(shutil.which("sleep"))
        pid_marker = sb.run / "rclone-active.pid"
        src_marker = sb.run / "rclone-active.src"
        child = subprocess.Popen([str(transfer), "30"], env=sb.env())
        try:
            src_marker.write_text(f"{src}\n")
            pid_marker.write_text(f"{child.pid}\n")
            assert_ok(sb.svc("unmount", str(other)), "other secondary volume")
            assert child.poll() is None and src_marker.exists()
            assert_ok(sb.svc("unmount", str(volume)), "unmount secondary transfer volume")
            assert child.wait(timeout=3) == -signal.SIGTERM
            assert not pid_marker.exists() and not src_marker.exists()
        finally:
            if child.poll() is None:
                child.terminate()
                child.wait(timeout=3)

        # Missing PID, then no markers: both shutdown paths should be harmless.
        src_marker.write_text(f"{src}\n")
        assert_ok(sb.svc("shutdown"), "stale transfer source")
        src_marker.unlink(missing_ok=True)
        assert_ok(sb.svc("shutdown"), "no transfer")
        assert src.is_dir()


def test_26_portable_json() -> None:
    """Only select the BusyBox awk applet, never bypass PATH mocks via ash."""
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        mount = sb.root / "mnt"
        volume = mount / 'USB "Music"'
        share = volume / 'Музыка "2026"'
        share.mkdir(parents=True)
        sb.mounts.write_text("/dev/sdb1 " + str(volume).replace(" ", r"\040") + " ext4 rw 0 0\n")
        (sb.webdav_cfg / "share").write_text(f"{share}\n")
        (sb.webdav_cfg / "mode").write_text("ro\n")
        # Only read-only WebDAV verbs. The TLS lifecycle has its own suite.
        service = WEBDAV_SRC.read_text().replace("PATH=/usr/sbin:/usr/bin:/sbin:/bin", 'PATH="$PATH"')
        for path, replacement in (("/tmp/mnt", mount), ("/proc/mounts", sb.mounts),
                                  ("/jffs/configs/usb-webdav", sb.webdav_cfg),
                                  ("/var/run/usb-webdav", sb.webdav_run),
                                  ("/usr/sbin/dufs", sb.root / "no-server")):
            assert path in service
            service = service.replace(path, str(replacement))
        webdav = write_exec(sb.scripts / "usb-webdav", service)
        busybox = shutil.which("busybox")
        for implementation in (["host", "busybox"] if busybox else ["host"]):
            if implementation == "busybox":
                (sb.mock_bin / "awk").symlink_to(Path(busybox).resolve())
            for helper in ("svc", "notify", "sync", "stats", "speedtest", "threat", "adguard", "webdav"):
                script = WEBDAV_SRC if helper == "webdav" else MAGMUCOT_DIR / f"magmucot-{helper}"
                # Invoke the actual encoder function in isolation, not the CLI
                # dispatch. A shell argument cannot carry NUL.
                source = script.read_text()
                start = source.index("json_encode() {" if helper == "svc" else "json_esc() {")
                end = source.index("\n}", source.index("json_esc() {", start)) + 2
                encoder = source[start:end] + '\njson_esc "$1"\n'
                label = f"{helper} ({implementation} awk)"
                for value in ("", "-v", "key=value", 'Отчёт "A" \\ 2026\tdata\r\n', "".join(map(chr, range(1, 32)))):
                    reply = run_cmd(["/bin/sh", "-c", encoder, helper, value], env=sb.env())
                    escaped = assert_ok(reply, label)
                    assert parse_json('"' + escaped + '"', label) == value, label

            volumes = parse_json(assert_ok(run_cmd(["/bin/sh", str(webdav), "list-volumes"], env=sb.env())))
            assert volumes == [{"volume": str(volume), "name": volume.name, "folders": [str(share)]}]
            status = parse_json(assert_ok(run_cmd(["/bin/sh", str(webdav), "status-json"], env=sb.env())))
            assert status["share"] == str(share) and not status["running"]
            print(f"JSON roundtrips: {implementation} awk, 8 helpers + WebDAV list/status")


def test_27_status_snapshot() -> None:
    with tempfile.TemporaryDirectory() as td:
        sb = Sandbox(Path(td))
        catalog = load_catalog()
        ids = [pkg["id"] for pkg in catalog["packages"]]
        catalog["packages"].reverse()
        package = next(pkg for pkg in catalog["packages"] if pkg["id"] == "adguardhome")
        package["description_ru"] = 'Музыка "2026" \\ каталог\tтест'
        sb.catalog.write_text(json.dumps(catalog, ensure_ascii=False), encoding="utf-8")
        with (sb.run / "lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            result = parse_json(assert_ok(sb.svc("status-json", timeout=3)))
            assert [pkg["id"] for pkg in result["packages"]] == ids
            adguard = pkg_by_id(result, "adguardhome")
            assert adguard["description_ru"] == package["description_ru"]
            assert adguard["dependencies"] == package["dependencies"]
            assert adguard["supported_models"] == package["supported_models"]
            (sb.cfg / "autostart.conf").write_text("adguardhome=1\n")
            package["name"] = "AdGuard Home updated"
            sb.catalog.write_text(json.dumps(catalog, ensure_ascii=False), encoding="utf-8")
            result = parse_json(assert_ok(sb.svc("status-json", timeout=3)))
            adguard = pkg_by_id(result, "adguardhome")
            assert adguard["autostart"] and adguard["name"] == package["name"]


# ---------------------------------------------------------------------------
# Runner
# ---------------------------------------------------------------------------

TESTS = [
    ("01 clean install (tar.gz + zip + TEST_HTTP gate)", test_01_clean_install_tar_and_zip),
    ("02-04 upgrade (.prev), remove (keep config), reinstall", test_02_03_04_upgrade_remove_reinstall),
    ("05 offline install-local + upload dir cleanup", test_05_offline_install_local_cleanup),
    ("06 corrupted archive rejection", test_06_corrupted_archive_rejection),
    ("07 sha256 mismatch + tar/zip path traversal rejection", test_07_sha256_and_path_traversal),
    ("08 unsupported arch (mips) + model rejection", test_08_unsupported_arch_and_model),
    ("09 missing USB (missing_usb state)", test_09_missing_usb),
    ("10 missing Entware (missing_dependency state)", test_10_missing_entware),
    ("11 insufficient disk space rejection", test_11_insufficient_disk_space),
    ("12 unreachable repo leaves previous install intact", test_12_unreachable_repo),
    ("13 service start failure handling", test_13_service_start_failure),
    ("14 failed upgrade + automatic rollback to .prev", test_14_failed_upgrade_auto_rollback),
    ("15 reboot lifecycle (boot/shutdown/mount/unmount)", test_15_reboot_lifecycle),
    ("16 notify WAN events, cooldown, redaction, enabled=0", test_16_notifications),
    ("17 concurrency, async max-5 pruning, 200-line log cap", test_17_concurrency_job_pruning_log_cap),
    ("18 backup/restore + JFFS 4 MiB / max-2 / 256 KiB cap", test_18_backup_restore_and_jffs_caps),
    ("19 AdGuard postconf, low-mem YAML, 3-restart failover", test_19_adguard_postconf_yaml_failover),
    ("20 Threat Guard ipset swap, anti-lockout, .txt.gz, rollback", test_20_threat_guard),
    ("21 speedtest, sync (USB DB + rclone guard), stats", test_21_speedtest_sync_stats),
    ("22 C harness (CGI validators, POST gate, helper argv, MIME)", test_22_c_cgi_validators),
    ("23 async helpers, polling and error propagation", test_23_helper_routing_and_results),
    ("24 bounded lifecycle lock and recovery", test_24_lifecycle_lock_timeout),
    ("25 unmount active secondary transfer, stale-marker shutdown", test_25_secondary_transfer_unmount),
    ("26 JSON label roundtrips (host + optional BusyBox awk)", test_26_portable_json),
    ("27 fresh status with reordered catalog and busy package lock", test_27_status_snapshot),
]


def main() -> int:
    if not __debug__:
        raise RuntimeError("Run without -O: assertions must be enabled")
    passed = 0
    failed: list[tuple[str, str]] = []
    for name, fn in TESTS:
        t0 = time.monotonic()
        try:
            fn()
        except Exception as exc:
            dt = time.monotonic() - t0
            traceback.print_exc()
            print(f"FAIL [{dt:.2f}s] {name}: {exc}")
            failed.append((name, str(exc)))
        else:
            dt = time.monotonic() - t0
            print(f"PASS [{dt:.2f}s] {name}")
            passed += 1

    print(f"\nSummary: {passed} passed, {len(failed)} failed (total {len(TESTS)})")
    if failed:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
