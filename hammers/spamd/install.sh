#!/usr/bin/env sh
set -eu

platform=$(uname -s)/$(uname -m)
case "$platform" in
  Darwin/arm64) asset=spamd_darwin_arm64 ;;
  Darwin/x86_64) asset=spamd_darwin_amd64 ;;
  Linux/x86_64) asset=spamd_linux_amd64 ;;
  Linux/armv7l|Linux/armv8l) asset=spamd_linux_arm ;;
  *) echo "Unsupported platform: $platform" >&2; exit 1 ;;
esac

repo=https://github.com/Vui-Chee/tool-releases
refs=$(git ls-remote --tags --refs --sort=-version:refname "$repo.git" 'spamd-v*')
tag=$(printf '%s\n' "$refs" | awk -F/ '$NF ~ /^spamd-v[0-9]+[.][0-9]+[.][0-9]+$/ { print $NF; exit }')
[ -n "$tag" ] || { echo "No stable spamd release found" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
url="$repo/releases/download/$tag/$asset"
echo "Downloading $tag for $platform"
if command -v curl >/dev/null 2>&1; then
  curl -fL "$url" -o "$tmp/spamd"
else
  wget -O "$tmp/spamd" "$url"
fi
chmod 755 "$tmp/spamd"
version=$("$tmp/spamd" -v)
[ "spamd-v$version" = "$tag" ] || { echo "Unexpected binary version: $version" >&2; exit 1; }

dest=${BIN_DIR:-/usr/local/bin}
if mkdir -p "$dest" 2>/dev/null && [ -w "$dest" ]; then
  install -m 755 "$tmp/spamd" "$dest/spamd"
else
  sudo mkdir -p "$dest"
  sudo install -m 755 "$tmp/spamd" "$dest/spamd"
fi
echo "Installed $dest/spamd"
