# Personal Dotfiles

This repository contains my personal configuration files for various development tools.

## Structure

```
.
├── config/
│   ├── fish/       # Fish shell configuration
│   ├── k9s/        # K9s Kubernetes CLI configuration
│   └── tmux/       # Tmux multiplexer configuration
```

## Configurations

### 🐟 Fish Shell

My shell of choice is [Fish](https://fishshell.com/).

- **Theme**: [Tide](https://github.com/IlanCosman/tide) (v6)
- **Plugins**: Managed via `fish_plugins`.

#### Custom Functions
I have defined specific aliases/functions for managing AWS profiles with SSO login:
- `aws-platform`: Switches to the platform profile.
- `aws-prod`: Switches to the production profile.
- `aws-stage`: Switches to the staging profile.

### 💻 Tmux

Configuration for [Tmux](https://github.com/tmux/tmux/wiki) terminal multiplexer.

- **Plugin Manager**: [TPM](https://github.com/tmux-plugins/tpm)
- **Theme**: [Catppuccin](https://github.com/catppuccin/tmux) (Flavor: `latte`)
- **Key Plugins**:
  - `tmux-resurrect`: Persists tmux sessions across restarts.
- **Settings**:
  - Enabled `xterm-256color` with RGB support.

### ☸️ K9s

Configuration for [K9s](https://k9scli.io/), the Kubernetes CLI UI.

- Increased logger tail and buffer limits to `5000` lines for better debugging visibility.

## Usage

To apply these configurations, you typically symlink the folders into your `~/.config/` directory.

Example:
```bash
ln -s ~/path/to/dotfiles/config/fish ~/.config/fish
ln -s ~/path/to/dotfiles/config/tmux ~/.config/tmux
ln -s ~/path/to/dotfiles/config/k9s ~/.config/k9s
```

*Note: Ensure you have the necessary tools (Fish, Tmux, K9s, TPM) installed on your system.*
