# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains shell scripts for setting up and configuring a development environment on Linux/macOS systems. It provides automation for installing development tools, configuring tmux, and setting up Claude Code with MiniMax API.

## Scripts

| Script | Purpose |
|--------|---------|
| `install_dev_tools.sh` | Installs git, Python3, and Neovim. Supports Ubuntu/Debian, CentOS/RHEL/OpenCloudOS, Arch Linux, macOS |
| `install_tmux.sh` | Installs tmux and copies `tmux.conf` to `~/.tmux.conf` |
| `install_bash_aliases.sh` | Installs `bash_aliases` to `~/.bash_aliases` and adds source to `~/.bashrc` |
| `system_info.sh` | Displays system information (OS, CPU, memory, disk, network) |

### Claude Code Scripts (`claude/`)

| Script | Purpose |
|--------|---------|
| `claude/install_claude_code.sh` | Installs Claude Code CLI via npm |
| `claude/configure_model.sh` | Configures Claude Code to use GLM or MiniMax API with custom settings |
| `claude/install_skills.sh` | Installs Claude Code Skills from GitHub repositories |
| `claude/install_hooks.sh` | Installs Claude Code Hooks from GitHub repositories |

## Running Scripts

```bash
# Install development tools
./install_dev_tools.sh

# Install and configure tmux
./install_tmux.sh

# Install bash aliases
./install_bash_aliases.sh

# Install Claude Code
./claude/install_claude_code.sh

# Configure Claude Code model (GLM or MiniMax)
./claude/configure_model.sh

# Install Claude Code Skills
./claude/install_skills.sh

# Install Claude Code Hooks
./claude/install_hooks.sh

# View system information
./system_info.sh
```

## Key Configurations

- **tmux**: Prefix key changed to `Ctrl-a`, vi-style pane navigation (h/j/k/l), split with `|` and `-`
- **bash aliases**: Extensive aliases for git, grep, navigation, and file operations
- **Claude Code**: Configured to use MiniMax API at `https://api.minimaxi.com/anthropic`

## Claude Skills

This repository includes automated installation of Claude Code Skills and Hooks via separate scripts.

### Installed Skills

| Skill | Source | Description |
|-------|--------|-------------|
| `skill-creator` | anthropics/skills | Guide for creating new skills |
| `doc2audio` | JoeyAssistant/skill-repo | Convert web articles to podcast audio |
| `note-taking` | JoeyAssistant/skill-repo | Record notes (questions/understanding/best-practices/insights) |

### Installed Hooks

| Hook | Source | Description |
|------|--------|-------------|
| `cc-tmux-notify-hook.sh` | JoeyAssistant/cc-hook-repo | Auto-rename tmux windows on Claude events |

### Skill Sources

- Official: https://github.com/anthropics/skills
- Personal: https://github.com/JoeyAssistant/skill-repo
- Hooks: https://github.com/JoeyAssistant/cc-hook-repo

## Notes

- Scripts require root/sudo privileges for installing packages
- The `bash_aliases` file contains many productivity shortcuts that are loaded in bash sessions
- Claude Code can be configured with `GLM` or `MiniMax-M2.5` model via environment variables in `~/.claude/settings.json`
