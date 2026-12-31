# Plugins

The plugins enabled in [`.zshrc`](../.zshrc).

## Included with Oh My Zsh

| Plugin | What it does |
| :--- | :--- |
| `git` | Git aliases |
| `sudo` | Press `Esc` twice to add `sudo` to a command |
| `extract` | `x <archive>` unpacks most archive formats |
| `command-not-found` | Suggests the package for a missing command |
| `history-substring-search` | Search history by any part of a command |
| `fzf` | Fuzzy history (`Ctrl+R`) and file search (`Ctrl+T`) |
| `eza` | `ls` aliases that use `eza` |
| `nvm` | Loads the Node version manager |
| `golang` | Go aliases and completion |
| `flutter` | Flutter aliases and completion |
| `python` | Python aliases |
| `pip` | pip completion |
| `uv` | uv completion and aliases |
| `uv-env` | Activates `.venv` in uv projects |
| `ruff` | Ruff completion |
| `docker` | Docker completion and aliases |
| `gh` | GitHub CLI completion |
| `dotenv` | Loads `.env` files after asking |
| `zsh-autosuggestions` | Suggests commands as you type |
| `zsh-syntax-highlighting` | Highlights the command line; must stay last in the list |

## Installed separately

[zsh-bat](https://github.com/fdellwing/zsh-bat) makes `cat` use [bat](https://github.com/sharkdp/bat). The original stays available as `rcat`.

```bash
git clone https://github.com/fdellwing/zsh-bat.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-bat
```

`zsh-autosuggestions` and `zsh-syntax-highlighting` needed a separate clone before. Current Oh My Zsh includes them, so update Oh My Zsh with `omz update` if they are missing.
