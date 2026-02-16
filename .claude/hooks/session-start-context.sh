#!/bin/bash
# Session start context: Loads project state when a Claude session begins.
# Stdout is injected as context for the session.

echo "═══ Project Status ═══"

# Git info
if git rev-parse --is-inside-work-tree &>/dev/null; then
  BRANCH=$(git branch --show-current 2>/dev/null || echo "detached")
  LAST_COMMIT=$(git log --oneline -1 2>/dev/null || echo "no commits")
  UNCOMMITTED=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  echo "Branch: $BRANCH"
  echo "Last commit: $LAST_COMMIT"
  echo "Uncommitted changes: $UNCOMMITTED files"
else
  echo "Git: not a git repository"
fi

# Tech stack detection
if [ -f "package.json" ]; then
  echo "Runtime: Node.js (package.json found)"
  if [ -f "node_modules/.package-lock.json" ]; then
    echo "Dependencies: installed"
  else
    echo "Dependencies: NOT installed (run npm install)"
  fi
elif [ -f "pyproject.toml" ]; then
  echo "Runtime: Python (pyproject.toml found)"
elif [ -f "requirements.txt" ]; then
  echo "Runtime: Python (requirements.txt found)"
elif [ -f "go.mod" ]; then
  echo "Runtime: Go (go.mod found)"
elif [ -f "pom.xml" ]; then
  echo "Runtime: Java/Maven (pom.xml found)"
fi

# Quick test status (only if tests are fast)
if [ -f "package.json" ] && command -v npx &> /dev/null; then
  if grep -q '"test"' package.json 2>/dev/null; then
    echo "Test command: available (npm test)"
  fi
fi

echo "═══════════════════════"

exit 0
