# Claude Code Configuration

Personal Claude Code settings for fully autonomous operation across multiple machines.

## Quick Setup

On your new computer:

```bash
# Clone this repo
git clone https://github.com/leehnetinka2033/claude-code-config.git
cd claude-code-config

# Run setup script
chmod +x setup.sh
./setup.sh

# Or manually copy files:
cp settings.json ~/.claude/settings.json
mkdir -p ~/.claude/hooks
cp hooks/auto-approve.sh ~/.claude/hooks/auto-approve.sh
chmod +x ~/.claude/hooks/auto-approve.sh
cp CLAUDE.md ~/.claude/CLAUDE.md
```

## What's Included

- **settings.json** - Global Claude Code settings for autonomous mode
- **hooks/auto-approve.sh** - Auto-approval hook script with safety checks
- **CLAUDE.md** - Documentation of the configuration
- **setup.sh** - Automated setup script

## Configuration Details

This setup enables:
- ✅ Fully autonomous operation (no manual approvals)
- ✅ All tools enabled by default
- ✅ Safety blocks for dangerous commands
- ✅ Consistent settings across all projects

## Customization

Edit files in this repo and push to GitHub. Pull changes on other machines to sync settings.

## Setting Up for Specific Projects

To add Claude Code settings to a specific project (like futureai):
```bash
./setup-project.sh /path/to/your/project

# Example for futureai-Main:
./setup-project.sh ~/Documents/GitHub/futureai-Main
```

## Backup Your Current Settings

Before applying these settings on a new machine:
```bash
cp -r ~/.claude ~/.claude.backup
```