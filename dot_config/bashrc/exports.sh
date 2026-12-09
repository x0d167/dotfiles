#!/usr/bin/env bash

# History behavior
export HISTFILESIZE=1000000
export HISTSIZE=1000000
export HISTTIMEFORMAT="%F %T"
export HISTCONTROL=erasedups:ignoredups:ignorespace
shopt -s checkwinsize
shopt -s histappend
PROMPT_COMMAND='history -a'

# XDG Base Directory Specification
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

# XDG User Directories
export XDG_DOWNLOAD_DIR="$HOME/box/in"
export XDG_DOCUMENTS_DIR="$HOME/ref/doc"
export XDG_MUSIC_DIR="$HOME/ref/lib/music"
export XDG_PICTURES_DIR="$HOME/ref/img/pic"
export XDG_VIDEOS_DIR="$HOME/ref/img/vid"
export XDG_DESKTOP_DIR="$HOME/.arc/desktop"
export XDG_TEMPLATES_DIR="$HOME/ref/templates"
export XDG_PUBLICSHARE_DIR="$HOME/.arc/public"
export XDG_PROJECTS_DIR="$HOME/src/projects"

# Custom directories
export WALLPAPER_DIR="$HOME/ref/img/wall"
export SCREENSHOT_DIR="$HOME/ref/img/shot"

# Tool-specific XDG compliance
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/config"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export GOPATH="$XDG_DATA_HOME/go"
export GOBIN="$GOPATH/bin"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export FFMPEG_DATADIR="$XDG_CONFIG_HOME/ffmpeg"
export RUFF_CACHE_DIR="$XDG_CACHE_HOME/ruff"
export OPENAUDIBLE_HOME="$XDG_CONFIG_HOME/openaudible"
export GHCUP_INSTALL_BASE_PREFIX="$XDG_DATA_HOME"
export GHCUP_USE_XDG_DIRS=1
export ANDROID_HOME="$XDG_DATA_HOME/android"
export ANDROID_USER_HOME="$XDG_CONFIG_HOME/android"
export PYTHON_HISTORY="$XDG_STATE_HOME/python/history"
export SOAR_CONFIG="$XDG_CONFIG_HOME/soar/config.toml"
export SOAR_BIN="$XDG_DATA_HOME/soar/bin"
export SOAR_DB="$XDG_DATA_HOME/soar/db"
export SOAR_CACHE="$XDG_CACHE_HOME/soar/cache"
export SOAR_PACKAGES="$XDG_DATA_HOME/soar/packages"
export SOAR_REPOSITORIES="$XDG_DATA_HOME/soar/repos"
export CABAL_CONFIG="$XDG_CONFIG_HOME/cabal"
export STACK_XDG="$XDG_CONFIG_HOME/stack"

# CLI behavior
[[ $- == *i* ]] && stty -ixon
if [[ -n "$iatest" && $iatest -gt 0 ]]; then
  bind "set completion-ignore-case on"
  bind "set show-all-if-ambiguous On"
  bind "set bell-style visible"
fi

# Editor settings
if command -v nvim &>/dev/null; then
  export EDITOR=nvim
  export VISUAL=nvim
  alias nv='nvim'
  alias svi='sudo nvim'
  alias vis='nvim "+set si"'
else
  export EDITOR=vi
  export VISUAL=vi
fi

alias snano='sudo nano'

# Colors
export CLICOLOR=1
export LS_COLORS='no=00:fi=00:di=00;34:ln=01;36:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arj=01;31:*.taz=01;31:*.lzh=01;31:*.zip=01;31:*.z=01;31:*.Z=01;31:*.gz=01;31:*.bz2=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.jpg=01;35:*.jpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.avi=01;35:*.fli=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.ogg=01;35:*.mp3=01;35:*.wav=01;35:*.xml=00;31:'

export LESS_TERMCAP_mb=$'\E[01;31m'
export LESS_TERMCAP_md=$'\E[01;31m'
export LESS_TERMCAP_me=$'\E[0m'
export LESS_TERMCAP_se=$'\E[0m'
export LESS_TERMCAP_so=$'\E[01;44;33m'
export LESS_TERMCAP_ue=$'\E[0m'
export LESS_TERMCAP_us=$'\E[01;32m'

# PATH additions
export PATH=$PATH:"$HOME/.local/bin:/var/lib/flatpak/exports/bin:$HOME/.local/share/flatpak/exports/bin:$CARGO_HOME/bin:$GOBIN:$PATH"
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
export LIBVIRT_DEFAULT_URI='qemu:///system'
export AURDEST="$HOME/.cache/aurutils"
. "$CARGO_HOME/env"
