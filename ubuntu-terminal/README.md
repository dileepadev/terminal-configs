# Ubuntu Terminal Configs

My Ubuntu terminal setup: **Zsh**, **Oh My Zsh** and an **Oh My Posh** prompt.

## Table of Contents

- [Ubuntu Terminal Configs](#ubuntu-terminal-configs)
  - [Table of Contents](#table-of-contents)
  - [What goes where](#what-goes-where)
  - [Installation](#installation)
  - [What you get](#what-you-get)
  - [Before you use it](#before-you-use-it)
  - [Earlier themes](#earlier-themes)

## What goes where

| File | Purpose | Destination |
| :--- | :--- | :--- |
| `.zshrc` | Zsh and Oh My Zsh configuration | `~/.zshrc` |
| `themes/dileepadev.omp.json` | Oh My Posh prompt theme | `~/.poshthemes/dileepadev.omp.json` |

## Installation

Run these from the root of this repository.

1. **Install the packages.**

    ```bash
    sudo apt update
    sudo apt install zsh git curl unzip fzf eza bat zoxide fastfetch command-not-found
    ```

2. **Install Oh My Zsh.** See the [official instructions](https://ohmyz.sh/#install).

    ```bash
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    ```

3. **Install Oh My Posh.**

    ```bash
    curl -s https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
    ```

4. **Install the one plugin that Oh My Zsh does not include.** See [`plugins/`](plugins/README.md).

    ```bash
    git clone https://github.com/fdellwing/zsh-bat.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-bat
    ```

5. **Copy the configuration.** The first line keeps a copy of your current `.zshrc`.

    ```bash
    cp ~/.zshrc ~/.zshrc.backup
    cp ubuntu-terminal/.zshrc ~/.zshrc
    mkdir -p ~/.poshthemes
    cp ubuntu-terminal/themes/dileepadev.omp.json ~/.poshthemes/
    ```

6. **Install a Nerd Font** and select it in your terminal. I use CaskaydiaCove Nerd Font, size 11.

    ```bash
    ~/.local/bin/oh-my-posh font install CascadiaCode
    ```

7. **Start Zsh.** To make it your default shell, run `chsh -s $(which zsh)`, then log out and in.

    ```bash
    exec zsh
    ```

## What you get

- A multi-line prompt with the path, run time, exit status, tool versions and Git status.
- Completion with a selection menu, and history shared between sessions.
- Autosuggestions, syntax highlighting, fuzzy history search (`Ctrl+R`) and `eza` listings.
- `sysup` (or `update`): updates APT, Snap and Flatpak, then checks for firmware updates and a pending reboot.
- Aliases: `cat` for `bat`, `cls` for `clear`, `fetch` for `fastfetch`.

## Before you use it

- `sysup` upgrades and removes packages without asking for confirmation. Read the function first.
- Entering a directory with a `.env` file prompts you before it is loaded. Only accept in projects you trust.
- The paths for Go, Flutter, LM Studio, Android and Kiro match my machine. Remove the ones you do not use.
- Node, Go, Python, uv, Ruff, Docker, Flutter and the GitHub CLI are optional. Install the ones you work with.

## Earlier themes

The Zsh and Starship themes from v1.1.0 are still in [`themes/`](themes/). The current `.zshrc` does not use them. For the `.zshrc` that did, check out the `v1.1.0` tag.

- [Custom Oh My Zsh theme guide](custom-oh-my-zsh-theme-guide.md)
- [Install and set up Starship](install-and-setup-starship-guide.md)
- [Custom Starship theme guide](custom-starship-theme-guide.md)
- [Install Nerd Fonts on Ubuntu](install-nerd-fonts-on-ubuntu-guide.md)
