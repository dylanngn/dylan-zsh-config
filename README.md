# dylan-zsh-config

Clean, fast, reusable zsh configuration with Starship prompt. Mirrors the philosophy of [dylan-nvim-config](https://github.com/dylanngn/dylan-nvim-config): minimal, agent-friendly, SSH-safe, <150ms startup.

## Features

| Category | Tools |
|----------|-------|
| **Prompt** | Starship (compact: dir, git, venv, node, exit code, duration) |
| **Navigation** | zoxide (smart cd), fzf (fuzzy find), eza (ls), bat (cat) |
| **History** | atuin (sync), history-substring-search (Up/Down) |
| **Completion** | zsh-autosuggestions, zsh-syntax-highlighting |
| **Language** | fnm (Node), pyenv (Python), rustup (Rust), go |
| **Dev** | git, gh, lazygit, delta, docker, kubectl, terraform, direnv |
| **Terminal** | ghostty, tmux/zellij |
| **Shell** | Hand-rolled, no oh-my-zsh/zinit — just 3 plugins cloned |

## Install

```bash
# Clone to XDG config dir (mirrors ~/.config/nvim)
git clone https://github.com/dylanngn/dylan-zsh-config ~/.config/zsh

# Bootstrap (installs brew packages, clones plugins, sets login shell)
bash ~/.config/zsh/install.sh

# Restart terminal
exec zsh
```

## Requirements

| Tool | Version |
|------|---------|
| macOS | 14+ (Sonoma+) |
| Homebrew | latest |
| Git | 2.40+ |
| Nerd Font | FiraCode Nerd Font (installed by Brewfile) |

## Structure

```
~/.config/zsh/              → Git repo root (ZDOTDIR)
├── .zshenv                 # Env for ALL zsh (fast, non-interactive)
├── .zshrc                  # Interactive entry, sources rc/
├── starship.toml           # Prompt config
├── Brewfile                # Dependencies
├── install.sh              # Bootstrap script
├── .gitignore
├── README.md
├── LICENSE
├── rc/
│   ├── core.zsh            # Options, keybindings, aliases, colors
│   ├── prompt.zsh          # Starship hook (placeholder)
│   ├── tools.zsh           # Lazy: zoxide, fzf, fnm, pyenv, direnv, atuin, navi
│   ├── aliases.zsh         # Command shortcuts
│   ├── functions.zsh       # Custom functions (mkcd, extract, fzf-*, proj, ts, etc.)
│   └── local.zsh.example   # Template for secrets (copy to local.zsh)
└── plugins/                # Cloned by install.sh (gitignored)
    ├── zsh-autosuggestions
    ├── zsh-syntax-highlighting
    └── zsh-history-substring-search
```

## Key Bindings

| Key | Action |
|-----|--------|
| `Ctrl+R` | fzf/atuin history search |
| `Up/Down` | History substring search |
| `Ctrl+Left/Right` | Word jump |
| `Ctrl+Backspace` | Kill word backward |
| `Alt+C` | fzf cd (zoxide) |
| `Ctrl+T` | fzf file find |
| `Ctrl+/` | Toggle fzf preview |

## Custom Functions

| Function | Description |
|----------|-------------|
| `mkcd <dir>` | Create and cd |
| `extract <file>` | Universal extract |
| `compress <archive> <files>` | Create archive |
| `proj` | Fuzzy find Projects |
| `fgb` | Fuzzy git branch checkout |
| `fgl` | Fuzzy git log with preview |
| `fk` | Fuzzy kill process |
| `fdps` | Fuzzy docker exec |
| `ts <name>` | Tmux sessionizer |
| `gho [user/repo]` | Open GitHub in browser |
| `cdf` | Cd to git root |
| `cheat <cmd>` | cheat.sh |
| `json / y2j` | JSON pretty / YAML→JSON |
| `bak <file>` | Timestamped backup |
| `gi <lang>` | gitignore.io template |

## Aliases Highlights

```bash
# Navigation
ls/ll/la/lt/llt   # eza with icons, git status
.. / ... / ....   # Up directories
cdd               # cd ~/Volumes/Workspace/Projects

# Git
g, gs, ga, gc, gp, gl, gco, gb, gst, gf

# Editor
v, vi, vim → nvim

# Docker
dps, dlog, dex, dcu, dcd, dcl

# K8s
k, kgp, kgs, kgd, kl, ke

# System
ports, myip, localip, flushdns
```

## Starship Prompt

Compact single-line (wraps when narrow):
```
~/Projects/dylan-nvim-config 󰊢 main +1 ? ✘ 2.3s ❯
  │              │    │    │   │   │
  │              │    │    │   │   └─ Prompt char (green/red)
  │              │    │    │   └─ Cmd duration (>2s)
  │              │    │    └─ Exit code (only on fail)
  │              │    └─ Git status (staged/unstaged/untracked)
  │              └─ Git branch
  └─ Truncated path (3 segments)
```

Context shown when relevant:
- Python venv: `🐍 venv`
- Node: `⬢ v20.10.0`
- Rust: `🦀 1.75.0`
- Odoo: `🅾 ` (when `__manifest__.py` present)
- Inventum: `🏗 ` (when `.inventum/` present)

## Maintenance

```bash
# Update packages
brew bundle --file ~/.config/zsh/Brewfile

# Update plugins
cd ~/.config/zsh/plugins && for d in */; do git -C "$d" pull; done

# Reload config
szsh   # or: exec zsh

# Profile startup
zsh -x -i -c exit 2>&1 | grep -E '^\+' | head -50
```

## SSH Safe

- No animations, images, or heavy UI
- Starship disables k8s/docker/aws by default (enable in `starship.toml`)
- Works over `TERM=xterm-256color` (Ghostty, iTerm2, VS Code)

## License

MIT © Dylan Nguyen