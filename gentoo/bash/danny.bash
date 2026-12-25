# Bash extras for Gentoo, loaded from ~/.bashrc.
# Each tool is skipped if it isn't installed.
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

if [[ $- == *i* ]]; then
    alias ll='ls -la'

    # Only in Kitty, so SSH sessions and other terminals stay quiet
    if [[ -n ${KITTY_WINDOW_ID-} ]] && command -v fastfetch >/dev/null; then
        fastfetch
    fi

    if command -v starship >/dev/null; then
        eval "$(starship init bash)"
    fi

    if command -v zoxide >/dev/null; then
        eval "$(zoxide init bash)"
    fi
fi
