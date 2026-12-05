# Install ctl-z

With curl:

```sh
curl -fsSL https://raw.githubusercontent.com/Vui-Chee/tool-releases/master/hammers/ctl-z/install.sh -o install-ctl-z.sh && bash install-ctl-z.sh && rm -f install-ctl-z.sh
```

Or with wget:

```sh
wget -O install-ctl-z.sh https://raw.githubusercontent.com/Vui-Chee/tool-releases/master/hammers/ctl-z/install.sh && bash install-ctl-z.sh && rm -f install-ctl-z.sh
```

## Fish

Add to `~/.config/fish/config.fish`:

```fish
if status is-interactive; and not set -q CTL_Z_ACTIVE; and test -t 0; and test -t 1
    exec ~/.local/bin/ctl-z shell fish
end
```

Reload:

```fish
source ~/.config/fish/config.fish
```

## Bash

Add to `~/.bashrc`:

```bash
if [[ $- == *i* && -z ${CTL_Z_ACTIVE+x} && -t 0 && -t 1 ]]; then
    exec ~/.local/bin/ctl-z shell bash
fi
```

Reload:

```bash
source ~/.bashrc
```

## Zsh

Add to `~/.zshrc`:

```zsh
if [[ -o interactive && -z ${CTL_Z_ACTIVE+x} && -t 0 && -t 1 ]]; then
    exec ~/.local/bin/ctl-z shell zsh
fi
```

Reload:

```zsh
source ~/.zshrc
```
