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
## Proxy
##

export SOCKS_VERSION="5"

export HTTP_PROXY="http://127.0.0.1:8118"
export SOCKS_PROXY="socks$SOCKS_VERSION://10.64.0.1:1080"
export http_proxy="$HTTP_PROXY"
export HTTPS_PROXY="$HTTP_PROXY"
export https_proxy="$HTTPS_PROXY"
export FTP_PROXY="$HTTP_PROXY"
export ftp_proxy="$FTP_PROXY"
export RSYNC_PROXY="$HTTP_PROXY"
export rsync_proxy="$rsync_proxy"

export NO_PROXY="localhost,127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,169.254.0.0/16,fc00::/7,fe80::/10,*.local,*.localhost,*.home.arpa,*.lan,*.internal"
export no_proxy="$NO_PROXY"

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
