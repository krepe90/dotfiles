# Interactive bash. Environment lives in sh/env.sh (.bash_profile).

case $- in
  *i*) ;;
  *) return ;;
esac

# --- history ---------------------------------------------------------------
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth
shopt -s histappend checkwinsize

# --- completion ------------------------------------------------------------
if [ "${BASH_VERSINFO[0]}" -ge 4 ]; then
  for _f in \
    "${HOMEBREW_PREFIX:-/nonexistent}/etc/profile.d/bash_completion.sh" \
    /usr/share/bash-completion/bash_completion; do
    if [ -r "$_f" ]; then . "$_f"; break; fi
  done
  unset _f
fi

# --- aliases & functions ---------------------------------------------------
. "$HOME/dotfiles/sh/aliases.sh"
. "$HOME/dotfiles/sh/functions.sh"

# --- terminal title: "user: dir" -------------------------------------------
__set_title() {
  case "$TERM" in linux|dumb|'') return ;; esac
  local base
  case "$PWD" in
    "$HOME") base="~" ;;
    /) base="/" ;;
    *) base="${PWD##*/}" ;;
  esac
  printf '\033]2;%s\007' "${USER}: ${base}"
}
case "$PROMPT_COMMAND" in
  *__set_title*) ;;
  '') PROMPT_COMMAND="__set_title" ;;
  *) PROMPT_COMMAND="__set_title; ${PROMPT_COMMAND}" ;;
esac

# --- tools -----------------------------------------------------------------
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate bash)"
fi

# --- prompt ----------------------------------------------------------------
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
else
  PS1='\[\e[36m\]\u@\h \w\[\e[0m\]\n\$ '  # same as zsh fallback
fi
