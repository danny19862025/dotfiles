# Fish config for Gentoo. Each tool is skipped if it isn't installed.
set -g fish_greeting
fish_add_path -g ~/.local/bin

if status is-interactive
    alias ll 'ls -la'

    # Only in Kitty, so SSH sessions and other terminals stay quiet
    if set -q KITTY_WINDOW_ID; and type -q fastfetch
        fastfetch
    end

    if type -q starship
        starship init fish | source
    end

    if type -q zoxide
        zoxide init fish | source
    end
end
