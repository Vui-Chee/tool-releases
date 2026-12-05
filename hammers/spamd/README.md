# Install spamd

Install the latest stable spamd release on macOS or Linux. The installer uses Git to find the latest `spamd-vX.Y.Z` tag and downloads the binary for your machine.

```sh
curl -fsSL https://raw.githubusercontent.com/Vui-Chee/tool-releases/master/hammers/spamd/install.sh -o install-spamd.sh && sh install-spamd.sh && rm -f install-spamd.sh
```

With wget, run

```sh
wget -O install-spamd.sh https://raw.githubusercontent.com/Vui-Chee/tool-releases/master/hammers/spamd/install.sh && sh install-spamd.sh && rm -f install-spamd.sh
```

The installer writes to `/usr/local/bin` and uses sudo if needed. To install in your home directory, replace `sh install-spamd.sh` in either command above with `BIN_DIR="$HOME/.local/bin" sh install-spamd.sh` and include that directory on your `PATH`.

## Manual download

Open the newest stable release tagged `spamd-vX.Y.Z` and download the file for your platform. [spamd releases](https://github.com/Vui-Chee/tool-releases/releases?q=spamd-v)

| Platform | Binary |
| --- | --- |
| macOS Apple Silicon | `spamd_darwin_arm64` |
| macOS Intel | `spamd_darwin_amd64` |
| Linux x86-64 | `spamd_linux_amd64` |
| Linux 32-bit ARMv7 | `spamd_linux_arm` |

From the download directory, install the file under the name `spamd` in a directory on your `PATH`. For example, on Apple Silicon:

```sh
mkdir -p "$HOME/.local/bin"
install -m 755 spamd_darwin_arm64 "$HOME/.local/bin/spamd"
"$HOME/.local/bin/spamd" -v
```

Run `spamd README.md` to open a preview in your browser. [Source and usage](https://github.com/Vui-Chee/spamd)
