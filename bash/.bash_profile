# bash login shell.

# Silence macOS "default shell is now zsh" notice.
export BASH_SILENCE_DEPRECATION_WARNING=1

. "$HOME/dotfiles/sh/env.sh"

# Login shells don't read .bashrc on their own.
case $- in
  *i*) [ -r "$HOME/.bashrc" ] && . "$HOME/.bashrc" ;;
esac
