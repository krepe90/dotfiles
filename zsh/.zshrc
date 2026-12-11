# Interactive zsh: options, completion, keys, aliases, prompt.
# Environment variables / PATH belong in sh/env.sh (loaded by .zprofile),
# not here: they are inherited, this file is re-read by every new zsh.

setopt INTERACTIVE_COMMENTS NO_BEEP
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT  # cd stack: cd -<Tab>

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# completion: extra defs from zsh-completions, menu, case-insensitive
# (brew shellenv already adds share/zsh/site-functions)
[[ -n "$HOMEBREW_PREFIX" ]] && fpath=("$HOMEBREW_PREFIX/share/zsh-completions" $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# keys: emacs mode (EDITOR=vim would pick vi mode), Up/Down search by prefix
bindkey -e
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
bindkey '^[[3~' delete-char           # Fn-Delete
bindkey '^[[Z' reverse-menu-complete  # Shift-Tab

. "$HOME/dotfiles/sh/aliases.sh"
. "$HOME/dotfiles/sh/functions.sh"
alias -- -='cd -'

(( $+commands[mise] )) && eval "$(mise activate zsh)"

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
  RPROMPT=''  # starship.toml has no right_format; skip the 2nd call per prompt
else
  PROMPT='%F{cyan}%n@%m %~%f'$'\n''%# '
fi
