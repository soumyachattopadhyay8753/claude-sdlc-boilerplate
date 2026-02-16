#!/bin/bash
# Post-edit formatter: Auto-formats files after edits.
# Runs after Edit/Write tool use.
# Exit 0 = success (stdout becomes context injection)

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.fileName // empty')

# If we can't determine the file path, skip
if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Get file extension
EXT="${FILE_PATH##*.}"

# Format based on file type
case "$EXT" in
  ts|tsx|js|jsx|json|css|scss|md|html|yaml|yml)
    # Try Prettier first
    if command -v npx &> /dev/null && [ -f "node_modules/.bin/prettier" ]; then
      npx prettier --write "$FILE_PATH" 2>/dev/null
      if [ $? -eq 0 ]; then
        echo "Formatted: $FILE_PATH (prettier)"
      fi
    fi

    # Run ESLint fix for JS/TS files
    if [[ "$EXT" =~ ^(ts|tsx|js|jsx)$ ]]; then
      if command -v npx &> /dev/null && [ -f "node_modules/.bin/eslint" ]; then
        npx eslint --fix "$FILE_PATH" 2>/dev/null
        if [ $? -eq 0 ]; then
          echo "Linted: $FILE_PATH (eslint)"
        fi
      fi
    fi
    ;;

  py)
    # Try Black formatter
    if command -v black &> /dev/null; then
      black --quiet "$FILE_PATH" 2>/dev/null
      echo "Formatted: $FILE_PATH (black)"
    fi

    # Try isort for import sorting
    if command -v isort &> /dev/null; then
      isort --quiet "$FILE_PATH" 2>/dev/null
    fi

    # Try Ruff for linting
    if command -v ruff &> /dev/null; then
      ruff check --fix "$FILE_PATH" 2>/dev/null
    fi
    ;;
esac

exit 0
