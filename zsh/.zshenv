# === XDG base dirs ===
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

# === ZSH Dotfiles ===
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"   

# === Locale ===
export LANG="es_EC.UTF-8"               

export EDITOR="vim"
export VISUAL="$EDITOR"
export PAGER="less"
export LESS="-R"                        

# === User PATH ===
export PATH="$HOME/.local/bin:$PATH"

# === Default Permissions ===
umask 022

