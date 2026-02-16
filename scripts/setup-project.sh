#!/bin/bash
# ════════════════════════════════════════════════════════════
# Claude SDLC Boilerplate — Project Setup Script
# Run this after cloning to customize for your project.
# ════════════════════════════════════════════════════════════

set -e

echo "═══════════════════════════════════════════════════"
echo "  Claude SDLC Boilerplate — Project Setup"
echo "═══════════════════════════════════════════════════"
echo ""

# ─── Gather Project Info ───
read -p "Project name: " PROJECT_NAME
if [ -z "$PROJECT_NAME" ]; then
  echo "Error: Project name is required."
  exit 1
fi

echo ""
echo "Select tech stack:"
echo "  1) TypeScript (Node.js)"
echo "  2) Python"
echo "  3) Java (Spring Boot)"
echo "  4) Go"
echo "  5) Other (manual configuration)"
read -p "Choice [1-5]: " STACK_CHOICE

case $STACK_CHOICE in
  1)
    TECH_STACK="TypeScript"
    FRAMEWORK="Express/Next.js"
    TEST_FRAMEWORK="Jest"
    PACKAGE_MANAGER="npm"
    BUILD_COMMAND="npm run build"
    DEV_COMMAND="npm run dev"
    TEST_COMMAND="npm test"
    TEST_COV_COMMAND="npm test -- --coverage"
    LINT_COMMAND="npx eslint src/"
    FORMAT_COMMAND="npx prettier --write src/"
    ;;
  2)
    TECH_STACK="Python"
    FRAMEWORK="FastAPI/Django"
    TEST_FRAMEWORK="Pytest"
    PACKAGE_MANAGER="pip"
    BUILD_COMMAND="python -m build"
    DEV_COMMAND="uvicorn src.main:app --reload"
    TEST_COMMAND="pytest"
    TEST_COV_COMMAND="pytest --cov --cov-report=term-missing"
    LINT_COMMAND="ruff check src/"
    FORMAT_COMMAND="black src/"
    ;;
  3)
    TECH_STACK="Java"
    FRAMEWORK="Spring Boot"
    TEST_FRAMEWORK="JUnit"
    PACKAGE_MANAGER="Maven"
    BUILD_COMMAND="mvn clean package"
    DEV_COMMAND="mvn spring-boot:run"
    TEST_COMMAND="mvn test"
    TEST_COV_COMMAND="mvn test jacoco:report"
    LINT_COMMAND="mvn checkstyle:check"
    FORMAT_COMMAND="mvn spotless:apply"
    ;;
  4)
    TECH_STACK="Go"
    FRAMEWORK="Gin/Echo"
    TEST_FRAMEWORK="testing"
    PACKAGE_MANAGER="go mod"
    BUILD_COMMAND="go build ./..."
    DEV_COMMAND="go run main.go"
    TEST_COMMAND="go test ./..."
    TEST_COV_COMMAND="go test -cover ./..."
    LINT_COMMAND="golangci-lint run"
    FORMAT_COMMAND="gofmt -w ."
    ;;
  *)
    TECH_STACK="[YOUR_TECH_STACK]"
    FRAMEWORK="[YOUR_FRAMEWORK]"
    TEST_FRAMEWORK="[YOUR_TEST_FRAMEWORK]"
    PACKAGE_MANAGER="[YOUR_PACKAGE_MANAGER]"
    BUILD_COMMAND="[YOUR_BUILD_COMMAND]"
    DEV_COMMAND="[YOUR_DEV_COMMAND]"
    TEST_COMMAND="[YOUR_TEST_COMMAND]"
    TEST_COV_COMMAND="[YOUR_TEST_COV_COMMAND]"
    LINT_COMMAND="[YOUR_LINT_COMMAND]"
    FORMAT_COMMAND="[YOUR_FORMAT_COMMAND]"
    echo ""
    echo "You selected manual configuration. Update CLAUDE.md after setup."
    ;;
esac

echo ""
echo "Select database:"
echo "  1) PostgreSQL"
echo "  2) MongoDB"
echo "  3) MySQL"
echo "  4) SQLite"
echo "  5) None / Other"
read -p "Choice [1-5]: " DB_CHOICE

case $DB_CHOICE in
  1) DATABASE="PostgreSQL" ;;
  2) DATABASE="MongoDB" ;;
  3) DATABASE="MySQL" ;;
  4) DATABASE="SQLite" ;;
  *) DATABASE="[YOUR_DATABASE]" ;;
esac

echo ""
read -p "Git remote URL (optional, press Enter to skip): " GIT_REMOTE

# ─── Apply Configuration ───
echo ""
echo "Configuring project: $PROJECT_NAME"
echo "  Stack: $TECH_STACK / $FRAMEWORK"
echo "  Database: $DATABASE"
echo "  Tests: $TEST_FRAMEWORK"
echo ""

# Update CLAUDE.md with project-specific values
sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" CLAUDE.md
sed -i "s/\[TECH_STACK\]/$TECH_STACK/g" CLAUDE.md
sed -i "s/\[FRAMEWORK\]/$FRAMEWORK/g" CLAUDE.md
sed -i "s/\[DATABASE\]/$DATABASE/g" CLAUDE.md
sed -i "s/\[TEST_FRAMEWORK\]/$TEST_FRAMEWORK/g" CLAUDE.md
sed -i "s/\[PACKAGE_MANAGER\]/$PACKAGE_MANAGER/g" CLAUDE.md
sed -i "s|\[BUILD_COMMAND\]|$BUILD_COMMAND|g" CLAUDE.md
sed -i "s|\[DEV_COMMAND\]|$DEV_COMMAND|g" CLAUDE.md
sed -i "s|\[TEST_COMMAND\]|$TEST_COMMAND|g" CLAUDE.md
sed -i "s|\[TEST_COV_COMMAND\]|$TEST_COV_COMMAND|g" CLAUDE.md
sed -i "s|\[LINT_COMMAND\]|$LINT_COMMAND|g" CLAUDE.md
sed -i "s|\[FORMAT_COMMAND\]|$FORMAT_COMMAND|g" CLAUDE.md

# Set up git remote if provided
if [ -n "$GIT_REMOTE" ]; then
  git remote remove origin 2>/dev/null || true
  git remote add origin "$GIT_REMOTE"
  echo "Git remote set to: $GIT_REMOTE"
fi

# Create initial placeholder files
echo "# $PROJECT_NAME — Architecture" > docs/architecture/README.md
echo "Architecture Decision Records will be stored here." >> docs/architecture/README.md

echo "# $PROJECT_NAME" > src/README.md
echo "Application source code goes here." >> src/README.md

echo "# $PROJECT_NAME Tests" > tests/README.md
echo "Test suites organized by type: unit, integration, e2e." >> tests/README.md

# ─── Done ───
echo ""
echo "═══════════════════════════════════════════════════"
echo "  Setup complete!"
echo ""
echo "  Project: $PROJECT_NAME"
echo "  Stack:   $TECH_STACK / $FRAMEWORK / $DATABASE"
echo "  Tests:   $TEST_FRAMEWORK"
echo ""
echo "  Next steps:"
echo "    1. Review and customize CLAUDE.md"
echo "    2. Review rules in .claude/rules/"
echo "    3. Configure MCP servers in .mcp.json"
echo "    4. Start Claude Code and run:"
echo "       /full-pipeline \"<your first feature>\""
echo "═══════════════════════════════════════════════════"
