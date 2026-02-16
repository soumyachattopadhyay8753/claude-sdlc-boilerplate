#!/bin/bash
# Pre-edit guard: Blocks edits to protected files and directories.
# This hook runs before Edit/Write tool use.
# Exit 0 = allow, Exit 2 = block

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.fileName // empty')

# If we can't determine the file path, allow the edit
if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Protected file patterns
PROTECTED_PATTERNS=(
  ".env"
  ".env.local"
  ".env.production"
  ".env.staging"
  "package-lock.json"
  "yarn.lock"
  "pnpm-lock.yaml"
  "poetry.lock"
  ".git/"
  "node_modules/"
  ".claude/settings.json"
  "credentials"
  "secret"
)

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "BLOCKED: Cannot edit '$FILE_PATH' — matches protected pattern '$pattern'" >&2
    echo "Protected files must be edited manually for safety." >&2
    exit 2
  fi
done

# Allow the edit
exit 0
