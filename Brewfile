# Brewfile — dylan-zsh-config dependencies
# Run: brew bundle --file ~/.config/zsh/Brewfile
# Formula = CLI tools, Cask = GUI apps

# ── Core shell & prompt ──────────────────────────────────────────────
brew "zsh"
brew "starship"
brew "zoxide"
brew "fzf"

# ── Modern CLI replacements (formula) ────────────────────────────────
brew "eza"          # ls replacement
brew "bat"          # cat replacement
brew "fd"           # find replacement
brew "ripgrep"      # grep replacement
brew "delta"        # diff replacement
brew "btop"         # top/htop replacement
brew "dust"         # du replacement
brew "procs"        # ps replacement
brew "hyperfine"    # benchmark
brew "tealdeer"     # man pages (tldr)
brew "thefuck"      # command correction (fuck alias)
brew "zellij"       # terminal multiplexer (alt to tmux)
brew "tmux"         # terminal multiplexer (primary, Termix tmux attach)

# ── Git ──────────────────────────────────────────────────────────────
brew "git"
brew "git-delta"
brew "gh"           # GitHub CLI
brew "lazygit"      # TUI git
brew "tig"          # TUI git log

# ── Language managers ────────────────────────────────────────────────
brew "fnm"          # Node.js (fast)
brew "pyenv"        # Python
brew "pyenv-virtualenv"
brew "go"           # Go
brew "rustup"       # Rust (via rustup-init)

# ── Dev tools ────────────────────────────────────────────────────────
brew "neovim"       # Editor
brew "mosh"         # Mobile shell for SSH
brew "direnv"       # Env per project
brew "atuin"        # History sync
brew "navi"         # Cheatsheets
brew "mise"         # Polyglot runtime manager (alt to fnm/pyenv)

# ── Container / Cloud / Infra ────────────────────────────────────────
brew "docker"              # Docker CLI (not Desktop)
brew "docker-compose"      # Compose plugin
brew "kubectl"
brew "kubectx"
brew "k9s"
brew "helm"
brew "terraform"
brew "ansible"
brew "awscli"

# ── Database ─────────────────────────────────────────────────────────
brew "postgresql@16"
brew "redis"
brew "sqlite"

# ── Utilities ────────────────────────────────────────────────────────
brew "jq"           # JSON
brew "yq"           # YAML
brew "httpie"       # HTTP client
brew "curl"         # HTTP
brew "wget"
brew "tree"
brew "watch"
brew "parallel"
brew "coreutils"    # GNU coreutils (gls, gfind, etc.)
brew "findutils"    # GNU find
brew "gnu-sed"      # GNU sed
brew "gnu-tar"      # GNU tar
brew "grep"         # GNU grep
brew "make"
brew "cmake"
brew "pkg-config"
# cask "clipy"      # Clipboard history manager (GUI, optional - we use file-based history)

# ── Security ─────────────────────────────────────────────────────────
brew "age"          # Encryption
brew "sops"         # Secrets
brew "gnupg"        # GPG
brew "pinentry-mac" # GPG pinentry

# ── Fonts (nerd fonts for starship icons) ────────────────────────────
cask "font-fira-code-nerd-font"
cask "font-jetbrains-mono-nerd-font"
cask "font-symbols-only-nerd-font"

# ── GUI Apps (cask) ──────────────────────────────────────────────────
cask "ghostty"      # Terminal (fast, GPU)
cask "docker"       # Docker Desktop (optional, for GUI)
cask "visual-studio-code"  # VS Code (optional)

# ── VS Code extensions (optional, uncomment to use) ──────────────────
# vscode "ms-python.python"
# vscode "rust-lang.rust-analyzer"
# vscode "golang.go"
# vscode "ms-azuretools.vscode-docker"
# vscode "hashicorp.terraform"
# vscode "redhat.vscode-yaml"