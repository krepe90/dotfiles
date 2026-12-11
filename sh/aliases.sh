# Shared aliases for interactive bash/zsh.

if command ls --color=auto / >/dev/null 2>&1; then
  alias ls='ls --color=auto'
else
  alias ls='ls -G'
fi
alias ll='ls -alHF'
alias la='ls -A'
alias l='ls -CF'

alias grep='grep --color=auto'

alias ccc='claude --allow-dangerously-skip-permissions'
alias cccc='claude --allow-dangerously-skip-permissions -c'
