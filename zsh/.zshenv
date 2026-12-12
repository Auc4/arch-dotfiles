# === XDG base dirs ===
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

# === Zsh: dónde están tus dotfiles de zsh ===
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"   

# === Locale (evita LC_ALL aquí) ===
export LANG="es_EC.UTF-8"               

# === Editor & paginador (ligeros, útiles en scripts también) ===
export EDITOR="vim"
export VISUAL="$EDITOR"
export PAGER="less"
export LESS="-R"                        # respeta colores

# === PATH de usuario estándar ===
export PATH="$HOME/.local/bin:$PATH"

# === Permisos por defecto de archivos ===
umask 022

