"""Run the firmware profile parser with NVRAM stubs and no router hardware."""
from pathlib import Path
import subprocess
import tempfile

base = Path(__file__).resolve().parents[2] / "release/src/router/shared"
src = (base / "vpn_utils.c").read_text()
hdr = (base / "vpn_utils.h").read_text()
definitions = "\n".join(line for line in hdr.splitlines() if line.startswith(
    ("#define WGC_IMPORT_", "#define WG_CLIENT_MAX ", "#define WG_CLIENT_NVRAM_PREFIX ")))
parser = src[src.index("static int wg_add_value"):src.index("#define WG_DIR_CONF")]

harness = r"""
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

static int writes;
static size_t testcopy(char *dst, const char *src, size_t size)
{
    size_t n = strlen(src);
    if (size) {
        size_t used = n < size ? n : size - 1;
        memcpy(dst, src, used);
        dst[used] = 0;
    }
    return n;
}
#define strlcpy testcopy
static size_t testcat(char *dst, const char *s, size_t n)
{
    size_t off = strlen(dst);
    return off + testcopy(dst + off, s, n - off);
}
#define strlcat testcat
static void nvram_pf_restore_default(char *src, char *dst)
{
    assert(!strcmp(src, "wgc_") && !strcmp(dst, "wgc2_"));
    assert(writes++ == 0);
}
static void nvram_pf_set(char *p, char *key, char *value)
{
    assert(!strcmp(p, "wgc2_") && writes > 0);
    printf("%s=%s\n", key, value);
    writes++;
}
"""
main = """
int main(int argc, char **argv)
{
    int ret;
    assert(argc == 3);
    ret = read_wgc_config_file(argv[1], atoi(argv[2]));
    assert(ret ? !writes : writes > 1);
    return ret < 0 ? 99 : ret;
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp)
    (path / "test.c").write_text(harness + definitions + "\n" + parser + main)
    subprocess.run(["cc", "-std=gnu89", "-Wall", "-Werror", "test.c", "-o", "test"],
                   cwd=path, check=True)

    def check(profile, code, slot=2):
        (path / "client.conf").write_bytes(profile.encode())
        res = subprocess.run(["./test", "client.conf", str(slot)], cwd=path,
                             capture_output=True, text=True)
        assert res.returncode == code, (res.returncode, res.stderr)
        assert not res.stderr and (not code or not res.stdout)
        return res.stdout

    key = "A" * 43 + "="
    profile = (f"\ufeff [INTERFACE] \r\n privateKEY = {key}\nAddress=10.6.1.2/32\n"
               "DNS=1.1.1.1\nDNS = 8.8.8.8 # secondary\n"
               f"[Peer]\nPUBLICKEY={key}\nAllowedIPs=0.0.0.0/0, ::/0\n"
               "endpoint = [fd00::1]:51820\n")
    result = check(profile, 0)
    for value in ["ep_addr=fd00::1", "ep_port=51820", "aips=0.0.0.0/0,::/0",
                  "dns=1.1.1.1,8.8.8.8", "priv=" + key]:
        assert value in result
    for field in ["Jc", "H4", "I1", "s3", "HeaderProtectionKey", "rAnDomTrailers",
                  "DisableCookies", "ContentPaddingAddition", "RekeyTimeout"]:
        check(profile + f"  {field} = sensitive\n", 1)
    assert "alive=0" in check(profile + "PersistentKeepalive = off\n", 0)
    check(profile + "PersistentKeepalive = 20-30\n", 1)
    check(profile + "[peer]\n", 2)
    check(profile + "AllowedIPs=" + "a" * 5000, 3)
    check(profile.replace(key, "bad"), 99)
    check(profile, 99, 0)
    check(profile, 99, 6)
    check("", 99)
    print("WireGuard import and rejection before NVRAM writes OK")
