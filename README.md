# Terminal Configs

Welcome to my personal terminal configuration repository! This collection contains configuration files, scripts, and themes designed to create a productive, beautiful, and efficient terminal experience.

## Table of Contents

- [Terminal Configs](#terminal-configs)
  - [Table of Contents](#table-of-contents)
  - [Screenshots](#screenshots)
    - [Terminal Configs v1.0.0](#terminal-configs-v100)
      - [PowerShell with Oh My Posh Theme](#powershell-with-oh-my-posh-theme)
    - [Terminal Configs v1.1.0](#terminal-configs-v110)
      - [Ubuntu Terminal with Oh My Zsh Theme](#ubuntu-terminal-with-oh-my-zsh-theme)
      - [Ubuntu Terminal with Starship Theme](#ubuntu-terminal-with-starship-theme)
    - [Terminal Configs v1.2.0](#terminal-configs-v120)
      - [Ubuntu Terminal with Oh My Posh Theme](#ubuntu-terminal-with-oh-my-posh-theme)
  - [Features](#features)
  - [Prerequisites](#prerequisites)
  - [Versions](#versions)
    - [v1.0.0](#v100)
    - [v1.1.0](#v110)
    - [v1.2.0](#v120)
  - [Installation](#installation)
  - [Font Details](#font-details)
  - [Repository Structure](#repository-structure)

## Screenshots

### Terminal Configs v1.0.0

#### PowerShell with Oh My Posh Theme

![PowerShell Screenshot](https://dileepadev.github.io/images/terminal-configs/powershell-oh-my-posh.png)

### Terminal Configs v1.1.0

#### Ubuntu Terminal with Oh My Zsh Theme

![Ubuntu Terminal with Oh My Zsh v1.0](https://dileepadev.github.io/images/terminal-configs/oh-my-zsh-theme-v1.0.png)

#### Ubuntu Terminal with Starship Theme

![Ubuntu Terminal with Starship v1.0](https://dileepadev.github.io/images/terminal-configs/starship-theme-v1.0.png)

### Terminal Configs v1.2.0

#### Ubuntu Terminal with Oh My Posh Theme

![Ubuntu terminal with the Oh My Posh prompt](ubuntu-terminal/screenshots/oh-my-posh-v1.2.0.png)

The prompt changes with the folder you are in. The screenshot shows:

- The user, the full path and the exit status.
- How long a slow command took.
- Node.js, Python and project versions, only in projects that use them.
- The Git repository, branch, sync state, commit and uncommitted changes.
- Syntax highlighting as you type, and `eza` file listings with icons.

## Features

- **Shell Configuration**: Optimized setups for PowerShell and Zsh.
- **Prompt Customization**: Custom themes using [Oh My Posh](https://ohmyposh.dev/).
- **Visuals**: Color schemes, font configurations, and layout settings.

## Prerequisites

Before using these configurations, ensure you have the following installed:

- A terminal emulator (e.g., Windows Terminal, GNOME Terminal).
- A [Nerd Font](https://www.nerdfonts.com/) (recommended for icons).
- [Git](https://git-scm.com/).
- [Oh My Posh](https://ohmyposh.dev/).
- [Zsh](https://www.zsh.org/) (for Ubuntu terminal).
- [Oh My Zsh](https://ohmyz.sh/) (for Ubuntu terminal).
- [Starship](https://starship.rs/) (only for the earlier Ubuntu themes).

## Versions

### v1.0.0

| Component | Version | Command |
| :--- | :--- | :--- |
| **Git** | `2.52.0.windows.1` | `git --version` |
| **PowerShell** | `7.5.4` | `pwsh --version` |
| **Windows Terminal** | `123.13503.0` | `wt --version` |
| **Oh My Posh** | `26.14.3` | `oh-my-posh --version` |
| **Nerd Fonts** | `v3.4.0` | N/A |

### v1.1.0

| Component | Version | Command |
| :--- | :--- | :--- |
| **Git** | `2.43.0` | `git --version` |
| **Ubuntu** | `24.04` | `lsb_release -a` |
| **GNOME Terminal** | `3.52.0` | `gnome-terminal --version` |
| **Zsh** | `5.9` | `zsh --version` |
| **Oh My Zsh** | `master (ec14da7)` | `omz version` |
| **Starship** | `1.24.2` | `starship --version` |
| **Nerd Fonts** | `v3.4.0` | N/A |

### v1.2.0

Ubuntu only. The PowerShell and Windows PowerShell configurations have not changed since v1.0.0.

| Component | Version | Command |
| :--- | :--- | :--- |
| **Ubuntu** | `26.10` | `lsb_release -a` |
| **Ptyxis (terminal)** | `50.1` | `ptyxis --version` |
| **Zsh** | `5.9` | `zsh --version` |
| **Oh My Zsh** | `master (3655f00)` | `omz version` |
| **Oh My Posh** | `32.0.0` | `oh-my-posh --version` |
| **Git** | `2.55.0` | `git --version` |
| **GitHub CLI** | `2.108.0` | `gh --version` |
| **eza** | `0.23.5` | `eza --version` |
| **fzf** | `0.74.1` | `fzf --version` |
| **bat** | `0.26.1` | `batcat --version` |
| **zoxide** | `0.10.0` | `zoxide --version` |
| **fastfetch** | `2.66.0` | `fastfetch --version` |
| **Nerd Fonts** | `v3.5.1` | N/A |

Language tools the plugins work with:

| Component | Version | Command |
| :--- | :--- | :--- |
| **nvm** | `0.41.0` | `nvm --version` |
| **Node.js** | `26.13.1` | `node --version` |
| **Go** | `1.27.4` | `go version` |
| **Python** | `3.14.8` | `python3 --version` |
| **uv** | `0.13.7` | `uv --version` |
| **Ruff** | `0.17.4` | `ruff --version` |
| **Flutter** | `3.50.0` | `flutter --version` |
| **Docker** | `29.10.2` | `docker --version` |

## Installation

1. **Clone the repository:**

    ```bash
    git clone https://github.com/dileepadev/terminal-configs.git
    cd terminal-configs
    ```

2. **Install Fonts:**
    - Download and install your preferred Nerd Font (e.g., Cascadia Code NF, Meslo LGM NF).
    - Configure your terminal to use this font.

3. **Apply Configurations:**

   - For PowerShell:
     - Copy the contents of `PowerShell/` to your PowerShell profile directory (usually `Documents/PowerShell`).
     - Copy the contents of `WindowsPowerShell/` to your Windows PowerShell profile directory (usually `Documents/WindowsPowerShell`).
     - Ensure the paths in `Microsoft.PowerShell_profile.ps1` point to the correct location of `dileepadev.omp.json`.
   - For Ubuntu Terminal:
     - Follow the instructions in the [`ubuntu-terminal/README.md`](ubuntu-terminal/README.md) to set up Zsh, Oh My Zsh, Oh My Posh, and apply the configurations.

## Font Details

I use the fonts below for its clean look and excellent readability. You can download it from the [Nerd Fonts website](https://www.nerdfonts.com/font-downloads).  

- `Caskaydia Cove Nerd Font`
- `'CaskaydiaCove Nerd Font Mono', monospace`

## Repository Structure

Below are the main directories and their purposes:

```text
terminal-configs/
├── PowerShell/         # PowerShell Core (pwsh) configuration
│   ├── dileepadev.omp.json
│   ├── dileepadev_icon.png
│   ├── Microsoft.PowerShell_profile.ps1
│   └── settings.json
├── WindowsPowerShell/  # Windows PowerShell configuration
│   ├── dileepadev.omp.json
│   ├── dileepadev_icon.png
│   └── Microsoft.PowerShell_profile.ps1
├── ubuntu-terminal/    # Ubuntu terminal (Zsh) configuration
│   ├── plugins/
│   ├── themes/
│   ├── .zshrc
│   ├── custom-oh-my-zsh-theme-guide.md
│   ├── custom-starship-theme-guide.md
│   ├── install-and-setup-starship-guide.md
│   ├── install-nerd-fonts-on-ubuntu-guide.md
│   └── README.md
├── BRANCH_NAMING_GUIDELINES.md
├── CHANGELOG.md
├── CODE_OF_CONDUCT.md
├── COMMIT_MESSAGE_GUIDELINES.md
├── CONTRIBUTING.md
├── LICENSE
├── PULL_REQUEST_GUIDELINES.md
├── README.md
├── SECURITY.md
└── VERSIONING.md
```
