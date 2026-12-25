#!/usr/bin/env bash
# Copies the Gentoo configs into your home folder.
# Any file it replaces is backed up first. Safe to run more than once.
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
    echo "Run this as your normal user, not with sudo." >&2
    exit 1
fi

src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
conf=${XDG_CONFIG_HOME:-$HOME/.config}
backup=$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)

save() { # save <file>: copy an existing file into the backup folder
    mkdir -p "$backup$(dirname "$1")"
    cp -a "$1" "$backup$1"
}

put() { # put <file in repo> <destination>
    if [[ -e $2 || -L $2 ]]; then
        if cmp -s "$src/$1" "$2"; then
            echo "same     $2"
            return
        fi
        save "$2"
        rm -f "$2"
    fi
    mkdir -p "$(dirname "$2")"
    cp "$src/$1" "$2"
    echo "written  $2"
}

put kitty/kitty.conf         "$conf/kitty/kitty.conf"
put kitty/current-theme.conf "$conf/kitty/current-theme.conf"
put starship.toml            "$conf/starship.toml"
put fish/config.fish         "$conf/fish/config.fish"
put bash/danny.bash          "$conf/bash/danny.bash"

# Fastfetch Studio writes this file too, so keep it unless asked.
if [[ -s $conf/fastfetch/config.jsonc && ${1-} != --fastfetch ]]; then
    echo "kept     $conf/fastfetch/config.jsonc (use --fastfetch to replace it)"
else
    put fastfetch/config.jsonc "$conf/fastfetch/config.jsonc"
fi

# Add one line to ~/.bashrc instead of replacing the file.
if ! grep -qsF 'bash/danny.bash' "$HOME/.bashrc"; then
    if [[ -e $HOME/.bashrc ]]; then save "$HOME/.bashrc"; fi
    printf '\n[ -r "%s" ] && . "%s"\n' "$conf/bash/danny.bash" "$conf/bash/danny.bash" >> "$HOME/.bashrc"
    echo "updated  $HOME/.bashrc"
fi

if [[ -d $backup ]]; then echo "Old files saved in $backup"; fi

for tool in kitty fastfetch starship fish; do
    command -v "$tool" >/dev/null || echo "not installed yet: $tool"
done
