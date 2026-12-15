##
## ZSH environment
##

export ZSH_COMPDUMP="${HOME}/.cache/zsh/compdump"
export STARSHIP_CACHE="${HOME}/.cache/starship"
export STARSHIP_CONFIG="${HOME}/.config/starship.toml"

##
## Common variables
##

export EDITOR="vim"
export VISUAL="$EDITOR"
export PAGER="less"

##
## XDG variables
##

export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_SCRIPTS_HOME="${HOME}/.scripts"
export XDG_STATE_HOME="${HOME}/.local/state"

export XDG_DESKTOP_DIR="${HOME}/Desktop"
export XDG_DOCUMENTS_DIR="${HOME}/Documents"
export XDG_DOWNLOAD_DIR="${HOME}/Downloads"
export XDG_MUSIC_DIR="${HOME}/Music"
export XDG_PICTURES_DIR="${HOME}/Pictures"
export XDG_PUBLICSHARE_DIR="${HOME}/Public"
export XDG_TEMPLATES_DIR="${HOME}/Templates"
export XDG_VIDEOS_DIR="${HOME}/Videos"

export XDG_CONFIG_DIRS="/etc/xdg"
export XDG_DATA_DIRS="${XDG_DATA_HOME}:${XDG_DATA_HOME}/flatpak/exports/share:/var/lib/flatpak/exports/share:/usr/local/share:/usr/share"

##
## SSH variables
##

export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/ssh-agent.socket"
