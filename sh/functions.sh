# Shared functions for interactive bash/zsh.

# Print a .gitignore template, e.g. `gi python,macos > .gitignore`
gi() {
  curl -sL "https://www.toptal.com/developers/gitignore/api/$*"
}

# Copy file contents to the clipboard.
cpc() {
  cat "$@" | pbcopy
}

# Allow Touch ID for sudo (macOS 14+). sudo_local survives OS updates,
# unlike /etc/pam.d/sudo.
enable-sudo-with-touchid() {
  local f=/etc/pam.d/sudo_local
  if grep -qs '^auth[[:space:]]*sufficient[[:space:]]*pam_tid.so' "$f"; then
    echo "already enabled: $f"
    return 0
  fi
  echo 'auth       sufficient     pam_tid.so' | sudo tee -a "$f" >/dev/null &&
    echo "enabled: $f"
}
