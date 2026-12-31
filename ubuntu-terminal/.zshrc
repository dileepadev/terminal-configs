# ============================================================
# Oh My Zsh Configuration
# ============================================================

# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Keep PATH entries unique (zsh removes duplicates automatically)
typeset -U path PATH

# Add local user binaries to PATH (appended so they can't shadow system binaries)
export PATH="$PATH:$HOME/.local/bin"


# ============================================================
# History Configuration
# ============================================================

# Increase shell history size
HISTSIZE=100000
SAVEHIST=100000
HISTFILE=~/.zsh_history

# Ignore duplicate commands
setopt HIST_IGNORE_DUPS

# Don't save commands that start with a space (use for anything with secrets)
setopt HIST_IGNORE_SPACE

# Share history between multiple shell sessions
setopt SHARE_HISTORY

# Allow changing directories by typing the directory name
setopt AUTO_CD


# ============================================================
# Completion Configuration
# ============================================================

# Oh My Zsh initializes completion automatically.
# The following options customize completion behavior.

# Show descriptions for completion suggestions
zstyle ':completion:*' auto-description 'specify: %d'

# Completion methods:
# - expand aliases
# - complete normally
# - correct spelling mistakes
# - approximate matches
zstyle ':completion:*' completer _expand _complete _correct _approximate

# Completion display format
zstyle ':completion:*' format 'Completing %d'

# Group completion results
zstyle ':completion:*' group-name ''

# Use interactive selection menu
zstyle ':completion:*' menu select=2

# Show verbose completion information
zstyle ':completion:*' verbose true

# Smarter matching:
# - ignore case
# - match variations in separators like _, -, .
zstyle ':completion:*' matcher-list \
  '' \
  'm:{a-z}={A-Z}' \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=* l:|=*'

# Better process completion for kill command
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# Enable colored completion lists
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}


# ============================================================
# Oh My Zsh Plugin Settings
# (must be set BEFORE Oh My Zsh is sourced)
# ============================================================

# NVM: loaded at startup (not lazy) so node is on PATH for `#!/usr/bin/env node` scripts like codex
export NVM_DIR="$HOME/.nvm"

# eza: the plugin provides ls/ll/la/... aliases
zstyle ':omz:plugins:eza' icons yes
zstyle ':omz:plugins:eza' dirs-first yes

# dotenv: ALWAYS ask before sourcing a .env file when entering a directory.
# Never answer "Always" for repos you cloned or don't fully trust.
ZSH_DOTENV_PROMPT=true


# ============================================================
# Oh My Zsh Plugins
# ============================================================

# Requires (install once):
#   sudo apt install fzf eza command-not-found
#
# Third-party (cloned into $ZSH_CUSTOM/plugins):
#   zsh-autosuggestions, zsh-syntax-highlighting, zsh-bat
plugins=(
    # Core / shell productivity
    git
    sudo                        # press Esc twice to prepend sudo
    extract                     # x <archive> unpacks anything
    command-not-found           # suggests the apt package for missing commands
    history-substring-search    # type part of a command, use Up/Down
    fzf                         # fuzzy Ctrl+R history, Ctrl+T files
    eza                         # ls/ll/la aliases via eza

    # Languages and tooling
    nvm                         # Node version manager
    golang
    flutter
    python
    pip
    uv
    uv-env                      # auto-activate .venv in uv projects
    ruff
    docker
    gh

    # Project environment (prompts before loading .env files)
    dotenv

    # Third-party
    zsh-autosuggestions
    zsh-bat
    zsh-syntax-highlighting     # keep last
)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh


# ============================================================
# Oh My Posh Prompt
# ============================================================

# Load custom Oh My Posh theme if installed
if command -v oh-my-posh >/dev/null 2>&1; then
    eval "$(oh-my-posh init zsh --config ~/.poshthemes/dileepadev.omp.json)"
fi


# ============================================================
# Prompt Spacing
# ============================================================

# Add a blank line only after the first prompt
first_prompt=true

add_prompt_spacing() {
    if [[ "$first_prompt" == true ]]; then
        first_prompt=false
    else
        print ""
    fi
}

precmd_functions+=(add_prompt_spacing)


# ============================================================
# Directory Navigation
# ============================================================

# Initialize zoxide (smart cd replacement) if installed
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi


# ============================================================
# Local Environment
# ============================================================

# Load local environment variables if available
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"


# ============================================================
# Go Environment
# ============================================================

# Add Go binaries to PATH
export PATH="$PATH:/usr/local/go/bin:$HOME/go/bin"


# ============================================================
# Kiro Shell Integration
# ============================================================

# Enable Kiro terminal integration when running inside Kiro
if [[ "$TERM_PROGRAM" == "kiro" ]] && command -v kiro >/dev/null 2>&1; then
    . "$(kiro --locate-shell-integration-path zsh)"
fi


# ============================================================
# Aliases
# ============================================================

# Use bat as a modern cat replacement
if command -v bat >/dev/null 2>&1; then
    alias cat="bat"
elif command -v batcat >/dev/null 2>&1; then
    alias cat="batcat"
fi

# Convenience aliases
alias cls="clear"
alias update="sysup"            # full system update (see System Update below)
alias fetch="fastfetch"


# ============================================================
# System Update
# ============================================================

# Full system update: APT, Snap, Flatpak, firmware check
# Usage: sysup  (or: update)

# Helper: run one step with an icon, report success or failure
_sysup_run() {
    local icon=$1 label=$2; shift 2
    print -P "\n%F{cyan}%B${icon} ${label}%b%f"
    "$@" && { print -P "%F{green}✔ Done%f"; return 0 }
    print -P "%F{red}❌ ${label} failed%f"
    return 1
}

sysup() {
    local -a failed=()

    print -P "%F{magenta}%B🖥  Starting full system update…%b%f"

    # Ask for the sudo password once, up front
    sudo -v || return 1

    # APT
    if _sysup_run "🔄" "Refreshing APT package lists" sudo apt update; then
        _sysup_run "🚀" "Upgrading APT packages" sudo apt full-upgrade -y || failed+=("apt full-upgrade")
    else
        failed+=("apt update")
    fi
    _sysup_run "🧹" "Removing unused APT packages" sudo apt autoremove --purge -y || failed+=("apt autoremove")
    _sysup_run "🧽" "Cleaning APT cache" sudo apt autoclean || failed+=("apt autoclean")

    # Snap (only if installed)
    if (( $+commands[snap] )); then
        _sysup_run "📦" "Refreshing Snap packages" sudo snap refresh || failed+=("snap refresh")
    fi

    # Flatpak (only if installed)
    if (( $+commands[flatpak] )); then
        _sysup_run "🧩" "Updating Flatpak apps" flatpak update -y --noninteractive || failed+=("flatpak update")
        _sysup_run "🧺" "Removing unused Flatpak runtimes" flatpak uninstall --unused -y --noninteractive || failed+=("flatpak cleanup")
    fi

    # Firmware (check only; apply manually with: fwupdmgr update)
    if (( $+commands[fwupdmgr] )); then
        print -P "\n%F{cyan}%B💾 Checking firmware updates%b%f"
        fwupdmgr refresh >/dev/null 2>&1
        fwupdmgr get-updates 2>/dev/null
        (( $? == 2 )) && print -P "%F{green}✔ No firmware updates available%f"
    fi

    # Reboot needed?
    if [[ -f /var/run/reboot-required ]]; then
        print -P "\n%F{yellow}%B🔁 Reboot required%b%f"
        [[ -f /var/run/reboot-required.pkgs ]] && sort -u /var/run/reboot-required.pkgs | sed 's/^/   • /'
    fi

    # Summary
    if (( ${#failed} )); then
        print -P "\n%F{red}%B❌ Finished with errors in: ${(j:, :)failed}%b%f"
        return 1
    fi
    print -P "\n%F{green}%B✅ All updates completed successfully%b%f"
}


# ============================================================
# Extra Tool Paths
# ============================================================

# LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"

# Flutter: add whichever install directories exist (appended, not prepended).
# If both exist the first one wins, so delete the stale one.
for flutter_dir in \
    "$HOME/Applications/flutter/bin" \
    "$HOME/Applications/flutter_linux_3.47.6-stable/flutter/bin"; do
    [[ -d "$flutter_dir" ]] && PATH="$PATH:$flutter_dir"
done
unset flutter_dir
export PATH


# ============================================================
# PATH Order (keep last)
# ============================================================

# Move ~/.local/bin to the end so system commands always win over it
path=(${path:#$HOME/.local/bin} $HOME/.local/bin)


# ============================================================
# Android SDK paths
# ============================================================

export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$ANDROID_HOME/platform-tools:$PATH"   # for adb
