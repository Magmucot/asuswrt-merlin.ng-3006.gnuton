# USB WebDAV on RT-BE58U

The RT-BE58U build includes [Dufs 0.47.0](https://github.com/sigoden/dufs/releases/tag/v0.47.0).
It serves a single directory over HTTPS using WebDAV and a browser UI. It is
off by default. It runs separately from the administration UI, AiCloud and
Samba. It does not import their accounts or permissions.

## Set up over SSH

Check the router clock and mount a trusted USB disk. Pick a unique volume label
and a dedicated folder directly under it. A Linux filesystem such as ext4
supports the ownership and permissions used here. Replace USB_DISK below.

```sh
ls /tmp/mnt
usb-webdav enable "/tmp/mnt/USB_DISK/WebDAV"
usb-webdav status
```

Save the generated password for user `dav` and the certificate fingerprint.
Open the displayed URL, for example `https://192.168.50.1:9443/`. Verify the
self-signed certificate against the fingerprint over SSH before trusting it.
For clients that require a trusted certificate, import the public certificate
from `/jffs/configs/usb-webdav/cert.pem`. Keep the private key on the router.

The first command creates a missing folder for UID/GID 65532. Existing folders
keep their ownership. That account needs directory traversal and read access,
plus write access for uploads. Do not select system, Entware or backup folders.
The server binds to the LAN IPv4 address. It makes no firewall changes.
Do not forward port 9443 from the Internet. For remote use, connect over the
router VPN and reach its LAN address.

## Access and lifecycle

```sh
# Allow uploads, overwrites and deletions. This rotates the password and key.
usb-webdav enable "/tmp/mnt/USB_DISK/WebDAV" rw

# Temporarily stop, then resume with the existing credentials.
usb-webdav stop
usb-webdav start

# Disable automatic startup and stop serving. Files on the disk remain intact.
usb-webdav disable
```

Every successful enable generates a new password and a one-year certificate.
Run enable again after a LAN IP change or before expiration. The default mode
is `ro`. Startup and mount events resume the saved share. Unmounting its volume
stops the service. The selection is by mount path, so avoid reusing the same
label and folder on other drives. Stop is temporary. Disable persists.
If startup fails, check `/var/run/usb-webdav/log` and permissions.

## Build and test

The ROM installer checks the SHA-256 of the upstream static ARM64 archive before
extracting it. For offline builds set `DUFS_ARCHIVE` to the absolute path of
`dufs-v0.47.0-aarch64-unknown-linux-musl.tar.gz`. The MIT license ships under
`/usr/share/licenses/dufs/`.

On Linux x86-64, extract the matching upstream x86_64 musl archive and run
`python3 tests/usb-webdav/test.py /path/to/dufs` with OpenSSL in PATH.
The test checks the binary digest, then uses a temporary folder and loopback
HTTPS. It simulates NVRAM, mount events and the identity change. On hardware
verify the UID, access permissions and unplug/replug behavior separately.
