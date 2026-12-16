# Disable greeting
set -g fish_greeting ""

# Start Sway automatically on TTY1 login
if status is-login
    if test -z "$DISPLAY"; and test "$XDG_VTNR" = "1"
        exec sway
    end
end

# Only for interactive shells
if status is-interactive

    # -------- Environment --------
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    set -gx BROWSER librewolf
    set -gx PAGER less
    set -gx MANPAGER 'less -R'

    # -------- Better defaults --------
    alias ls 'eza --icons'
    alias ll 'eza -lh --icons --group-directories-first'
    alias la 'eza -lah --icons --group-directories-first'
    alias lt 'eza --tree --level=2 --icons'
    alias cat 'bat --style=plain'
    alias grep 'grep --color=auto'
    alias df 'duf'

    # -------- Navigation --------
    zoxide init fish | source
    alias cd 'z'

    # -------- Pacman --------
    alias update 'sudo pacman -Syu'
    alias install 'sudo pacman -S'
    alias remove 'sudo pacman -Rs'
    alias search 'pacman -Ss'
    alias info 'pacman -Si'
    alias clean 'sudo pacman -Scc'
    alias op 'pacman -Qdt'
    alias rmop 'sudo pacman -Rns (pacman -Qdtq)'

    # -------- Files / tools --------
    alias y 'yazi'
    alias v 'nvim'
    alias c 'clear'
    alias ff 'fastfetch'
    alias bt 'btop'

    # -------- Syncthing --------
    alias startsync 'systemctl --user start syncthing'
    alias stopsync 'systemctl --user stop syncthing'
    alias syncstatus 'systemctl --user status syncthing'

    # -------- Safer commands --------
    alias cp 'cp -i'
    alias mv 'mv -i'
    alias rm 'rm -i'

    # -------- System --------
    alias off 'systemctl poweroff'
    alias reboot 'systemctl reboot'

    # -------- Fastfetch --------
    fastfetch

    # -------- Prompt --------
    starship init fish | source
end
