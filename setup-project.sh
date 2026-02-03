#!/bin/bash

# Setup script for adding Claude Code settings to a specific project
# Usage: ./setup-project.sh /path/to/your/project

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if project path was provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide the project path${NC}"
    echo "Usage: ./setup-project.sh /path/to/your/project"
    echo ""
    echo "Example for futureai-Main:"
    echo "  ./setup-project.sh ~/Documents/GitHub/futureai-Main"
    exit 1
fi

PROJECT_PATH="$1"

# Check if project path exists
if [ ! -d "$PROJECT_PATH" ]; then
    echo -e "${RED}Error: Project path does not exist: $PROJECT_PATH${NC}"
    exit 1
fi

echo -e "${GREEN}🚀 Setting up Claude Code for project: $PROJECT_PATH${NC}"
echo "=================================================="

# Create .claude directory in project if it doesn't exist
if [ ! -d "$PROJECT_PATH/.claude" ]; then
    echo -e "${YELLOW}Creating .claude directory in project...${NC}"
    mkdir -p "$PROJECT_PATH/.claude"
fi

# Check if settings already exist
if [ -f "$PROJECT_PATH/.claude/settings.json" ]; then
    echo -e "${YELLOW}Backing up existing project settings...${NC}"
    cp "$PROJECT_PATH/.claude/settings.json" "$PROJECT_PATH/.claude/settings.json.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Copy project settings
echo -e "${GREEN}Installing project settings...${NC}"
cp project-settings-example/.claude/settings.json "$PROJECT_PATH/.claude/settings.json"

echo ""
echo -e "${GREEN}✅ Project setup complete!${NC}"
echo ""
echo "The project now has:"
echo "1. Local .claude/settings.json for project-specific settings"
echo "2. Inherits global settings from ~/.claude/settings.json"
echo "3. Full autonomous operation enabled"
echo ""
echo -e "${YELLOW}Note: Global settings take precedence, but project settings add extra configuration${NC}"