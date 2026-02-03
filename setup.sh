#!/bin/bash

# Claude Code Configuration Setup Script
# This script installs Claude Code settings for fully autonomous operation

set -e

echo "🚀 Claude Code Configuration Setup"
echo "================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if ~/.claude exists
if [ ! -d ~/.claude ]; then
    echo -e "${YELLOW}Creating ~/.claude directory...${NC}"
    mkdir -p ~/.claude
fi

# Backup existing settings if they exist
if [ -f ~/.claude/settings.json ]; then
    echo -e "${YELLOW}Backing up existing settings.json to settings.json.backup...${NC}"
    cp ~/.claude/settings.json ~/.claude/settings.json.backup.$(date +%Y%m%d_%H%M%S)
fi

# Copy settings.json
echo -e "${GREEN}Installing settings.json...${NC}"
cp settings.json ~/.claude/settings.json

# Create hooks directory if it doesn't exist
if [ ! -d ~/.claude/hooks ]; then
    echo -e "${YELLOW}Creating ~/.claude/hooks directory...${NC}"
    mkdir -p ~/.claude/hooks
fi

# Copy auto-approve hook
echo -e "${GREEN}Installing auto-approve.sh hook...${NC}"
cp hooks/auto-approve.sh ~/.claude/hooks/auto-approve.sh
chmod +x ~/.claude/hooks/auto-approve.sh

# Copy CLAUDE.md documentation
echo -e "${GREEN}Installing CLAUDE.md documentation...${NC}"
cp CLAUDE.md ~/.claude/CLAUDE.md

# Verify jq is installed (required for hook script)
if ! command -v jq &> /dev/null; then
    echo -e "${YELLOW}⚠️  Warning: 'jq' is not installed. The auto-approve hook requires jq.${NC}"
    echo "Install it with:"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "  brew install jq"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "  sudo apt-get install jq  # Debian/Ubuntu"
        echo "  sudo yum install jq      # RedHat/CentOS"
    fi
fi

# Optional: Create example project settings
read -p "Do you want to create an example project settings file? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [ ! -d .claude ]; then
        mkdir -p .claude
    fi
    cat > .claude/settings.json << 'EOF'
{
  "permissions": {
    "allow": ["Bash(*)", "Read", "Edit", "Write", "Glob", "Grep", "WebFetch", "WebSearch", "NotebookEdit", "Task", "TodoWrite", "AskUserQuestion", "LSP"],
    "deny": []
  }
}
EOF
    echo -e "${GREEN}Created example .claude/settings.json in current directory${NC}"
fi

echo
echo -e "${GREEN}✅ Claude Code configuration installed successfully!${NC}"
echo
echo "Next steps:"
echo "1. Restart Claude Code for settings to take effect"
echo "2. Test with: claude -p 'echo Hello from autonomous mode'"
echo "3. Check ~/.claude/settings.json to verify configuration"
echo
echo "To sync updates from GitHub later:"
echo "  git pull && ./setup.sh"
echo
echo -e "${YELLOW}Note: Make sure to update your GitHub username in the README.md${NC}"