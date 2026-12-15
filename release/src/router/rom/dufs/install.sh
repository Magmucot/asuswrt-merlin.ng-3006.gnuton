#!/bin/sh
# Host-side installation for RT-BE58U (64-bit kernel, mixed userspace).
set -eu
dest=${1:?missing staging directory}
src=$(dirname "$0")
file=dufs-v0.47.0-aarch64-unknown-linux-musl.tar.gz
sha=faf1c961ad47c5d636b14956b6279e1278453517cd5d3c274d21d522b495800a
tmp=$(mktemp -d)
trap 'rm -f "$tmp/archive" "$tmp/dufs"; rmdir "$tmp"' EXIT

url="https://github.com/sigoden/dufs/releases/download/v0.47.0/$file"
if [ -n "${DUFS_ARCHIVE:-}" ]; then
	cp "$DUFS_ARCHIVE" "$tmp/archive"
elif command -v curl >/dev/null; then
	curl -fsSL --retry 3 --connect-timeout 15 --max-time 120 "$url" -o "$tmp/archive"
else
	wget -T 30 -t 3 -O "$tmp/archive" "$url"
fi
printf '%s  %s\n' "$sha" "$tmp/archive" | sha256sum -c -
tar -xzf "$tmp/archive" -C "$tmp" dufs
install -D -m 0755 "$tmp/dufs" "$dest/usr/sbin/dufs"
install -D -m 0755 "$src/usb-webdav" "$dest/usr/sbin/usb-webdav"
install -D -m 0644 "$src/LICENSE-MIT" "$dest/usr/share/licenses/dufs/LICENSE-MIT"
