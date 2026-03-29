#!/bin/bash
# Claude Code Configuration Installer
# Installs skills, agents, commands, and rules to ~/.claude/

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "=== Claude Code Configuration Installer ==="
echo ""

# Parse arguments
INSTALL_ALL=false
INSTALL_SKILLS=false
INSTALL_AGENTS=false
INSTALL_COMMANDS=false
INSTALL_RULES=false

if [ $# -eq 0 ] || [ "$1" = "all" ]; then
  INSTALL_ALL=true
fi

for arg in "$@"; do
  case "$arg" in
    all)      INSTALL_ALL=true ;;
    skills)   INSTALL_SKILLS=true ;;
    agents)   INSTALL_AGENTS=true ;;
    commands) INSTALL_COMMANDS=true ;;
    rules)    INSTALL_RULES=true ;;
    *)        echo "Unknown component: $arg"; echo "Usage: ./install.sh [all|skills|agents|commands|rules]"; exit 1 ;;
  esac
done

if [ "$INSTALL_ALL" = true ]; then
  INSTALL_SKILLS=true
  INSTALL_AGENTS=true
  INSTALL_COMMANDS=true
  INSTALL_RULES=true
fi

# Install skills
if [ "$INSTALL_SKILLS" = true ] && [ -d "$SCRIPT_DIR/skills" ]; then
  echo "Installing skills..."
  mkdir -p "$CLAUDE_DIR/skills"
  for skill_dir in "$SCRIPT_DIR"/skills/*/; do
    skill_name=$(basename "$skill_dir")
    cp -r "$skill_dir" "$CLAUDE_DIR/skills/$skill_name"
    echo "  + $skill_name"
  done
  echo "  Done: $(ls "$SCRIPT_DIR/skills" | wc -l | tr -d ' ') skills installed"
  echo ""
fi

# Install agents
if [ "$INSTALL_AGENTS" = true ] && [ -d "$SCRIPT_DIR/agents" ]; then
  echo "Installing agents..."
  mkdir -p "$CLAUDE_DIR/agents"
  cp "$SCRIPT_DIR"/agents/*.md "$CLAUDE_DIR/agents/"
  echo "  Done: $(ls "$SCRIPT_DIR/agents"/*.md | wc -l | tr -d ' ') agents installed"
  echo ""
fi

# Install commands
if [ "$INSTALL_COMMANDS" = true ] && [ -d "$SCRIPT_DIR/commands" ]; then
  echo "Installing commands..."
  mkdir -p "$CLAUDE_DIR/commands"
  cp "$SCRIPT_DIR"/commands/*.md "$CLAUDE_DIR/commands/"
  echo "  Done: $(ls "$SCRIPT_DIR/commands"/*.md | wc -l | tr -d ' ') commands installed"
  echo ""
fi

# Install rules
if [ "$INSTALL_RULES" = true ] && [ -d "$SCRIPT_DIR/rules" ]; then
  echo "Installing rules..."
  mkdir -p "$CLAUDE_DIR/rules"
  # Copy rules directory structure (preserving subdirectories)
  cp -r "$SCRIPT_DIR"/rules/* "$CLAUDE_DIR/rules/"
  echo "  Done: rules installed"
  echo ""
fi

echo "=== Installation complete ==="
echo "Restart Claude Code to pick up the changes."
