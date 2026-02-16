#!/bin/bash
# ════════════════════════════════════════════════════════════
# Clone the Claude SDLC Boilerplate for a new project.
# Usage: ./clone-boilerplate.sh <project-name> [git-remote-url]
# ════════════════════════════════════════════════════════════

set -e

PROJECT_NAME=${1:?"Usage: $0 <project-name> [git-remote-url]"}
GIT_REMOTE=${2:-""}
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BOILERPLATE_DIR="$(dirname "$SCRIPT_DIR")"
TARGET_DIR="$(pwd)/$PROJECT_NAME"

if [ -d "$TARGET_DIR" ]; then
  echo "Error: Directory '$TARGET_NAME' already exists."
  exit 1
fi

echo "Cloning boilerplate to: $TARGET_DIR"

# Copy the boilerplate (excluding .git)
mkdir -p "$TARGET_DIR"
rsync -a --exclude='.git' --exclude='node_modules' --exclude='venv' \
  "$BOILERPLATE_DIR/" "$TARGET_DIR/"

# Initialize fresh git repo
cd "$TARGET_DIR"
git init
git add -A
git commit -m "feat: initialize project from Claude SDLC boilerplate

Includes:
- 10 agent definitions for full SDLC automation
- 10 skill definitions with templates
- Rules for security, testing, and code quality
- Hooks for auto-formatting and file protection
- MCP server configuration for GitHub, Jira, SonarQube, Sentry

Co-Authored-By: Claude <noreply@anthropic.com>"

# Set remote if provided
if [ -n "$GIT_REMOTE" ]; then
  git remote add origin "$GIT_REMOTE"
  echo "Remote set to: $GIT_REMOTE"
fi

echo ""
echo "Project '$PROJECT_NAME' created successfully!"
echo ""
echo "Next steps:"
echo "  cd $PROJECT_NAME"
echo "  ./scripts/setup-project.sh    # Configure for your tech stack"
echo "  claude                         # Open Claude Code"
echo "  /full-pipeline \"<feature>\"     # Start building!"
