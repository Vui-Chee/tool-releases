# ctl-z

ctl-z lets you switch between terminal jobs while they keep running. Press Ctrl-Z to hide the foreground job and return to a shell prompt, then press Ctrl-Z again to bring it back.

## Install with curl or wget

Run the following block in your terminal. It finds the newest stable `ctl-z-vX.Y.Z` tag in [GitHub Releases](https://github.com/Vui-Chee/tool-releases/releases), selects the archive for your operating system and CPU, and installs the executable at `~/.local/bin/ctl-z`. It requires Git, tar, and either curl or wget. Supported builds are Linux x86-64 with glibc and macOS on Apple Silicon.

```sh
sh -c '
set -eu
case "$(uname -s)/$(uname -m)" in
  Linux/x86_64) target=x86_64-unknown-linux-gnu ;;
  Darwin/arm64) target=aarch64-apple-darwin ;;
  *) echo "Unsupported platform: $(uname -s) $(uname -m)" >&2; exit 1 ;;
esac

repo=https://github.com/Vui-Chee/tool-releases
refs=$(git ls-remote --tags --refs --sort=-version:refname "$repo.git" "ctl-z-v*")
tag=$(printf "%s\n" "$refs" | awk -F/ "\$NF ~ /^ctl-z-v[0-9]+[.][0-9]+[.][0-9]+$/ { print \$NF; exit }")
[ -n "$tag" ] || { echo "No stable ctl-z release found" >&2; exit 1; }

dest="$HOME/.local/bin"
mkdir -p "$dest"
tmp=$(mktemp -d "$dest/.ctl-z-install.XXXXXX")
trap "rm -rf -- \"\$tmp\"" EXIT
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
'
```

Start a session with `~/.local/bin/ctl-z --shell fish`, substituting `bash` or `zsh` if preferred. If `~/.local/bin` is on your PATH, you can use `ctl-z` directly. For later releases, run `~/.local/bin/ctl-z --self-upgrade`.
