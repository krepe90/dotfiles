# zsh login shell: environment only (exported, so child shells inherit it).
# Load order: /etc/zprofile (path_helper) -> this -> .zshrc (interactive).
# Interactive settings (options, completion, keys, prompt) go in .zshrc.
. "$HOME/dotfiles/sh/env.sh"
