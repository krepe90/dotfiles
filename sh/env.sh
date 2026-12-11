# Shared login environment for bash and zsh. Keep this file POSIX sh.
# Sourced once per login shell; child shells inherit the exported values.

# vim in plain terminals, VS Code inside its integrated terminal.
# git follows this too (no core.editor in git/.gitconfig).
if [ "${TERM_PROGRAM:-}" = "vscode" ]; then
  export EDITOR="code --wait"
else
  export EDITOR="vim"
fi
export VISUAL="$EDITOR"

if [ -z "${LANG:-}" ] || [ "$LANG" = "C" ]; then
  export LANG="en_US.UTF-8"
fi

export MAX_MCP_OUTPUT_TOKENS=50000
export HOMEBREW_BUNDLE_DUMP_NO_VSCODE=1
export HOMEBREW_NO_ENV_HINTS=1

# Homebrew (Apple Silicon, Intel, Linuxbrew)
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  if [ -x "$_brew" ]; then
    eval "$("$_brew" shellenv)"
    break
  fi
done
unset _brew

_path_prepend() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) if [ -d "$1" ]; then PATH="$1:$PATH"; fi ;;
  esac
}

case "$(uname -s)" in
  Darwin) export PNPM_HOME="$HOME/Library/pnpm" ;;
  *) export PNPM_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/pnpm" ;;
esac

_path_prepend "$HOME/.cargo/bin"
_path_prepend "$PNPM_HOME"
_path_prepend "$HOME/.local/bin"   # mise, uv tool
export PATH

unset -f _path_prepend
