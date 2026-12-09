# rc/prompt.zsh — Starship prompt config (loaded from starship.toml)
# Starship is initialized in .zshrc after all rc modules

# Optional: override starship config path
export STARSHIP_CONFIG=${STARSHIP_CONFIG:-$ZDOTDIR/starship.toml}
export STARSHIP_CACHE=${STARSHIP_CACHE:-$XDG_CACHE_HOME/starship}

# Starship will be initialized in .zshrc via: eval "$(starship init zsh)"
# This file exists for future hook customization if needed