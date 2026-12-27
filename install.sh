#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
repo=$PWD
all=(nvim ghostty tmux zsh git clang-format clangd tmux-sessionizer kitty codex)
plugins=true
dry=false
while (($#)); do
    case $1 in
        --dry-run) dry=true ;;
        --no-plugins) plugins=false ;;
        -h|--help) echo "Usage: ./install.sh [--dry-run] [--no-plugins] [${all[*]}]"; exit ;;
        *) break ;;
    esac
    shift
done
(($#)) || set -- "${all[@]}"
for p in "$@"; do
    [[ " ${all[*]} " == *" $p "* && -d $p && $p != *' '* ]] || { echo "Unknown package: $p" >&2; exit 2; }
done
selected() { [[ " $packages " == *" $1 "* ]]; }
packages="$*"
need() { command -v "$1" >/dev/null || { echo "Missing dependency: $1" >&2; exit 1; }; }
need stow
if $plugins; then
    if selected tmux; then need tmux; need git; fi
    if selected zsh; then need git; fi
fi
# Keep writable app directories outside the repo, especially TPM and Codex data.
for p in "$@"; do
    case $p in
        git|zsh|clang-format) continue ;;
        codex) dir="$HOME/.codex" ;;
        *) dir="$HOME/.config/$p" ;;
    esac
    if [[ -L $dir ]]; then echo "Check existing symlink: $dir" >&2; exit 1; fi
    if ! $dry; then mkdir -p "$dir"; fi
done
stow_args=(-d "$repo" -t "$HOME" --ignore='(^|/)(\.nvimlog|.*\.bak|.*~)$')
if $dry; then
    exec stow -nv --no-folding "${stow_args[@]}" "$@"
fi
stow "${stow_args[@]}" "$@"
$plugins || exit 0

clone_once() {
    if [[ ! -d $2 ]]; then
        git clone --depth 1 "https://github.com/$1.git" "$2"
    fi
}
if selected zsh; then
    omz="$HOME/.oh-my-zsh"
    clone_once ohmyzsh/ohmyzsh "$omz"
    clone_once romkatv/powerlevel10k "$omz/custom/themes/powerlevel10k"
    clone_once zsh-users/zsh-autosuggestions "$omz/custom/plugins/zsh-autosuggestions"
    clone_once MichaelAquilina/zsh-you-should-use "$omz/custom/plugins/you-should-use"
    clone_once fdellwing/zsh-bat "$omz/custom/plugins/zsh-bat"
    clone_once zsh-users/zsh-syntax-highlighting "$omz/custom/plugins/zsh-syntax-highlighting"
fi
if selected tmux; then
    export XDG_CONFIG_HOME="$HOME/.config"
    path="$XDG_CONFIG_HOME/tmux/plugins"
    clone_once tmux-plugins/tpm "$path/tpm"
    # Run TPM in a private server, even when called from a live session.
    unset TMUX TMUX_PANE
    TMUX_TMPDIR=$(mktemp -d)
    export TMUX_TMPDIR
    trap 'tmux kill-server 2>/dev/null || true; rmdir "$TMUX_TMPDIR/tmux-$(id -u)" "$TMUX_TMPDIR" 2>/dev/null || true' EXIT
    tmux -f /dev/null new-session -d -s install 'sleep 3600'
    tmux set-environment -g TMUX_PLUGIN_MANAGER_PATH "$path/"
    "$path/tpm/bin/install_plugins"
fi
