# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

For additional agent guidance and coding conventions, see [AGENTS.md](AGENTS.md).

## Overview

This is a personal dotfiles repository that manages shell configurations, development tools, and system settings using GNU Stow for symlink management. The repository is organized into modular directories, each containing configurations for specific tools or shells.

## Architecture

- **Stow-based Organization**: Each top-level directory (bash, fish, git, helix, etc.) contains dotfiles that get symlinked to the home directory using GNU Stow
- **Configuration Structure**: Most directories follow the pattern `<tool>/.config/<tool>/` or `<tool>/.<tool>` 
- **Multi-Shell Support**: Configurations for bash, fish, and zsh shells
- **Development Tools**: Configurations for editors (vim, helix, neovim), version control (git, jujutsu), terminals, and development environments
- **Platform Support**: Separate configurations for Linux and macOS in the `linux/` and `macos/` directories

## Common Commands

### Task Management
```bash
# List all available tasks
task

# Re-stow all configurations (useful after updates)
task restow:all

# Re-stow specific tool configurations
task restow:bash
task restow:fish
task restow:git
task restow:helix
task restow:jujutsu
task restow:k9s
task restow:linux
task restow:llm
task restow:logs
task restow:macos
task restow:mise
task restow:neovim
task restow:nix
task restow:os
task restow:python
task restow:scripts
task restow:starship
task restow:tasks
task restow:terminals
task restow:tmux
task restow:tridactyl
task restow:utils
task restow:vim
task restow:zellij
task restow:zsh

# Remove all configurations
task delete:all

# Remove specific configurations
task delete:bash
task delete:fish
task delete:git
task delete:helix
task delete:jujutsu
task delete:k9s
task delete:linux
task delete:llm
task delete:logs
task delete:macos
task delete:mise
task delete:neovim
task delete:nix
task delete:os
task delete:python
task delete:scripts
task delete:starship
task delete:tasks
task delete:terminals
task delete:tmux
task delete:tridactyl
task delete:utils
task delete:vim
task delete:zellij
task delete:zsh
```

### Docker Development
```bash
# Build Docker image
task docker:bake

# Run container
task docker:run

# Run container as root
task docker:root
```

### Manual Stow Operations
```bash
# Stow a specific configuration directory
stow --target=$HOME --restow <directory>

# Remove a configuration
stow --target=$HOME --delete <directory>
```

## Key Directories

- **bash/**: Bash shell configuration
- **fish/**: Fish shell configuration and functions
- **git/**: Git configuration and aliases
- **helix/**: Helix editor configuration
- **jujutsu/**: Jujutsu VCS configuration
- **mise/**: Mise (runtime version manager) configuration
- **starship/**: Starship prompt configuration
- **tmux/**: Terminal multiplexer configuration
- **vim/**: Vim editor configuration
- **zsh/**: Zsh shell configuration with completions

## Development Environment

The repository includes:
- **Runtime Management**: Mise for managing tool versions (Node.js, Python, Jujutsu)
- **Version Control**: Both Git and Jujutsu configurations
- **Editors**: Vim, Helix, and Neovim configurations
- **Shell Enhancements**: Starship prompt, various shell completions
- **Terminal Tools**: tmux, zellij configurations

## Docker Environment

The Dockerfile creates a development container with:
- Base Debian Trixie image
- Common development tools (git, vim, fish, zsh, etc.)
- Mise runtime manager with pre-configured tools
- User setup matching host environment