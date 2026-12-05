#!/usr/bin/env bash
set -euo pipefail

case "$(uname -s)/$(uname -m)" in
  Linux/x86_64) target=x86_64-unknown-linux-gnu ;;
  Linux/aarch64|Linux/arm64) target=aarch64-unknown-linux-gnu ;;
  Darwin/arm64) target=aarch64-apple-darwin ;;
  *) echo "Unsupported platform: $(uname -s) $(uname -m)" >&2; exit 1 ;;
esac

repo=https://github.com/Vui-Chee/tool-releases
refs=$(git ls-remote --tags --refs --sort=-version:refname "$repo.git" "ctl-z-v*")
tag=$(awk -F/ '$NF ~ /^ctl-z-v[0-9]+[.][0-9]+[.][0-9]+$/ { print $NF; exit }' <<< "$refs")
[ -n "$tag" ] || { echo "No stable ctl-z release found" >&2; exit 1; }

dest="$HOME/.local/bin"
mkdir -p "$dest"
tmp=$(mktemp -d "$dest/.ctl-z-install.XXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
url="$repo/releases/download/$tag/$tag-$target.tar.gz"
echo "Downloading $tag for $target"
if command -v curl >/dev/null 2>&1; then
  curl -fL "$url" -o "$tmp/archive.tar.gz"
else
  wget -O "$tmp/archive.tar.gz" "$url"
fi
tar -xzOf "$tmp/archive.tar.gz" ctl-z > "$tmp/ctl-z"
chmod 755 "$tmp/ctl-z"
"$tmp/ctl-z" --version
mv -f "$tmp/ctl-z" "$dest/ctl-z"
echo "Installed $dest/ctl-z"
