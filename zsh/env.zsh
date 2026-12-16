# All the environment variables for zsh

# SCRIPTS AND PATH

setopt extended_glob null_glob # Required for removing non-existent directories below

export DOTFILES="$HOME/dotfiles"
export SCRIPTS="$DOTFILES/scripts"

path=(
    $path
    $HOME/.local/bin # For user-level applications
    $SCRIPTS
)

typeset -U path # Clean duplicates
path=($^path(N-/)) # Remove non-existent directories

export PATH


# APPS

export VISUAL=nvim
export EDITOR=nvim

if command -v kitty >/dev/null 2>&1; then
    export TERMINAL=kitty
elif command -v konsole >/dev/null 2>&1; then
    export TERMINAL=konsole
fi

export BROWSER=firefox


# USER DIRS

if [[ -f "$XDG_CONFIE_HOME/user-dirs.dirs" ]]; then
    source "$XDG_CONFIG_HOME/user-dirs.dirs"
fi

export SCREENSHOTS_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
export RECORDINGS_DIR="${XDG_VIDEOS_DIR:-$HOME/Videos}/Recordings"


# SSH

export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
# export SSH_ASKPASS=/usr/bin/ksshaskpass
# export SSH_ASKPASS_REQUIRE=prefer


# XDG COMPLIANCE

# Some of these need to be added with systemctl set-environment to work
export PYTHON_HISTORY="$XDG_STATE_HOME/python_history" # python
export CARGO_HOME="$XDG_DATA_HOME/cargo" # cargo
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot="$XDG_CONFIG_HOME/java"
export GNUPGHOME="$XDG_DATA_HOME/gnupg" # gnupg
export DOTNET_CLI_HOME="$XDG_DATA_HOME/dotnet" # donet-sdk
export CUDA_CACHE_PATH="$XDG_CACHE_HOME/nv" # CUDA
# "$XDG_CONFIG_HOME/gtk-2.0/gtkrc.mine" for manual
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc" # GTK 2 (may not work)
export PULSE_COOKIE="$XDG_CONFIG_HOME/pulse/cookie" # pipewire-pulse
export OLLAMA_MODELS="$XDG_DATA_HOME/ollama/models" # ollama models
