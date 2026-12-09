# ===============================
# XDG Base Directories
# ===============================
set -x XDG_DATA_HOME $HOME/.local/share
set -x XDG_CONFIG_HOME $HOME/.config
set -x XDG_STATE_HOME $HOME/.local/state
set -x XDG_CACHE_HOME $HOME/.cache

set -x XDG_DOWNLOAD_DIR $HOME/box/in
set -x XDG_DOCUMENTS_DIR $HOME/ref/doc
set -x XDG_MUSIC_DIR $HOME/ref/lib/music
set -x XDG_PICTURES_DIR $HOME/ref/img/pic
set -x XDG_VIDEOS_DIR $HOME/ref/img/vid
set -x XDG_DESKTOP_DIR $HOME/.arc/desktop
set -x XDG_PUBLICSHARE_DIR $HOME/.arc/public
set -x XDG_TEMPLATES_DIR $HOME/ref/tmpl
set -x XDG_PROJECTS_DIR $HOME/src/projects

# Custom directories
set -x WALLPAPER_DIR $HOME/ref/img/wall
set -x SCREENSHOT_DIR $HOME/ref/img/shot

# ===============================
# Editor
# ===============================
set -x EDITOR nvim
set -x VISUAL nvim

# ===============================
# Tool-specific paths
# ===============================
set -x GIT_CONFIG_GLOBAL $XDG_CONFIG_HOME/git/config
set -x GNUPGHOME $XDG_DATA_HOME/gnupg
set -x CARGO_HOME $XDG_DATA_HOME/cargo
set -x RUSTUP_HOME $XDG_DATA_HOME/rustup
set -x GOPATH $XDG_DATA_HOME/go
set -x GOBIN $GOPATH/bin
set -x GOMODCACHE $XDG_CACHE_HOME/go/mod
set -x NPM_CONFIG_USERCONFIG $XDG_CONFIG_HOME/npm/npmrc
set -x NPM_CONFIG_CACHE $XDG_CACHE_HOME/npm
set -x FFMPEG_DATADIR $XDG_CONFIG_HOME/ffmpeg
set -x RUFF_CACHE_DIR $XDG_CACHE_HOME/ruff
set -x OPENAUDIBLE_HOME $XDG_CONFIG_HOME/openaudible
set -x GHCUP_INSTALL_BASE_PREFIX $XDG_DATA_HOME
set -x GHCUP_USE_XDG_DIRS 1
set -x ANDROID_HOME $XDG_DATA_HOME/android
set -x ANDROID_USER_HOME $XDG_CONFIG_HOME/android
set -x PYTHON_HISTORY $XDG_STATE_HOME/python/history
set -x SOAR_CONFIG $XDG_CONFIG_HOME/soar/config.toml
set -x SOAR_BIN $XDG_DATA_HOME/soar/bin
set -x SOAR_DB $XDG_DATA_HOME/soar/db
set -x SOAR_CACHE $XDG_CACHE_HOME/soar/cache
set -x SOAR_PACKAGES $XDG_DATA_HOME/soar/packages
set -x SOAR_REPOSITORIES $XDG_DATA_HOME/soar/repos
set -x CABAL_CONFIG $XDG_CONFIG_HOME/cabal
set -x STACK_XDG $XDG_CONFIG_HOME/stack
set -x ARDUINO_CONFIG_FILE $XDG_CONFIG_HOME/arduino
set -x ARDUINO_DIRECTORIES_DATA $XDG_DATA_HOME/arduino

# ===============================
# AUR / build tools
# ===============================
set -x AURDEST $HOME/.cache/aurutils

# ===============================
# PATHs (persistent)
# ===============================
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.local/scripts
fish_add_path $HOME/.local/share/cargo/bin
fish_add_path /var/lib/flatpak/exports/bin
fish_add_path $HOME/.local/share/flatpak/exports/bin
fish_add_path $HOME/.local/share/cargo/bin

# ===============================
# Color settings
# ===============================
set -x CLICOLOR 1
set -x LS_COLORS '...' # keep your definition
# (LESS_TERMCAP handling goes here)

set -gx MANPAGER "less -R --use-color -Dd+r -Du+b"

# ===============================
# Rust / Cargo init (Fish version)
# ===============================
if test -f "$CARGO_HOME/env.fish"
    source "$CARGO_HOME/env.fish"
end
