#!/usr/bin/env bash
# install.sh — dylan-zsh-config bootstrap
# Usage: bash ~/.config/zsh/install.sh
# Idempotent: safe to re-run

set -euo pipefail

ZDOTDIR="${ZDOTDIR:-$HOME/.config/zsh}"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log()  { printf "\033[1;34m[INFO]\033[0m %s\n" "$*"; }
ok()   { printf "\033[1;32m[OK]\033[0m  %s\n" "$*"; }
warn() { printf "\033[1;33m[WARN]\033[0m %s\n" "$*"; }
err()  { printf "\033[1;31m[ERR]\033[0m  %s\n" "$*"; }

main() {
  log "Bootstrapping dylan-zsh-config from $REPO_DIR"

  # 1. Homebrew bundle
  if command -v brew >/dev/null; then
    log "Installing Homebrew packages..."
    brew bundle --file="$REPO_DIR/Brewfile" --quiet
    ok "Homebrew bundle complete"
  else
    err "Homebrew not found. Install from https://brew.sh first."
    exit 1
  fi

  # 2. Clone zsh plugins (shallow, no framework)
  PLUGIN_DIR="$REPO_DIR/plugins"
  mkdir -p "$PLUGIN_DIR"

  # zsh-autosuggestions
  if [[ ! -d "$PLUGIN_DIR/zsh-autosuggestions" ]]; then
    log "Cloning zsh-autosuggestions..."
    git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$PLUGIN_DIR/zsh-autosuggestions"
  fi

  # zsh-syntax-highlighting
  if [[ ! -d "$PLUGIN_DIR/zsh-syntax-highlighting" ]]; then
    log "Cloning zsh-syntax-highlighting..."
    git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting "$PLUGIN_DIR/zsh-syntax-highlighting"
  fi

  # zsh-history-substring-search (for Up/Down bindings)
  if [[ ! -d "$PLUGIN_DIR/zsh-history-substring-search" ]]; then
    log "Cloning zsh-history-substring-search..."
    git clone --depth=1 https://github.com/zsh-users/zsh-history-substring-search "$PLUGIN_DIR/zsh-history-substring-search"
  fi

  ok "Plugins ready at $PLUGIN_DIR"

  # 3. Source plugins in .zshrc (already done via rc/modules)
  # Add plugin source lines if not present
  ZSHRC="$REPO_DIR/.zshrc"
  if ! grep -q "zsh-autosuggestions" "$ZSHRC"; then
    log "Adding plugin sources to .zshrc..."
    cat >> "$ZSHRC" <<'EOF'

# Plugins (source after compinit)
source $ZDOTDIR/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source $ZDOTDIR/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $ZDOTDIR/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

# Autosuggest config
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
ZSH_AUTOSUGGEST_USE_ASYNC=1
EOF
    ok "Plugin sources added"
  fi

  # 4. Create local.zsh from example if missing
  if [[ ! -f "$REPO_DIR/rc/local.zsh" ]]; then
    log "Creating local.zsh from example..."
    cp "$REPO_DIR/rc/local.zsh.example" "$REPO_DIR/rc/local.zsh"
    warn "Edit $REPO_DIR/rc/local.zsh for secrets and machine-specific config"
  fi

  # 5. Set zsh as login shell
  ZSH_PATH="$(command -v zsh)"
  if [[ "$SHELL" != "$ZSH_PATH" ]]; then
    log "Setting login shell to $ZSH_PATH..."
    if ! grep -q "$ZSH_PATH" /etc/shells; then
      echo "$ZSH_PATH" | sudo tee -a /etc/shells
    fi
    chsh -s "$ZSH_PATH"
    ok "Login shell changed (restart terminal)"
  else
    ok "Login shell already zsh"
  fi

  # 6. Verify startup time
  log "Measuring startup time..."
  STARTUP_MS=$(/usr/bin/time -p zsh -i -c exit 2>&1 | awk '/real/ {print int($2*1000)}')
  if [[ $STARTUP_MS -lt 150 ]]; then
    ok "Startup: ${STARTUP_MS}ms (target <150ms)"
  else
    warn "Startup: ${STARTUP_MS}ms (target <150ms) — consider profiling with 'zsh -x -i -c exit'"
  fi

  # 7. Starship check
  if command -v starship >/dev/null; then
    ok "Starship: $(starship --version)"
  else
    warn "Starship not in PATH"
  fi

  # 8. Final message
  echo
  log "Install complete. Next steps:"
  echo "  1. Restart terminal or run: exec zsh"
  echo "  2. Edit $REPO_DIR/rc/local.zsh for secrets (INVENTUM_AI_TOKEN, etc.)"
  echo "  3. Run 'szsh' to reload config after edits"
  echo "  4. Verify: starship prompt shows git/venv/node, 'z <dir>' jumps, 'proj' finds projects"
}

main "$@"