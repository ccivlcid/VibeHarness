#!/bin/bash
# VibeHarness Quality Gate — Mac/Linux
# Run after each feature to verify code quality.
# Usage: bash scripts/quality-check.sh [src-directory]
#
# Checks: ESLint, file length (200 lines), function length (30 lines),
#          build, console.log in commits, dead code indicators.

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SRC_DIR="${1:-.}"
PASS=0
FAIL=0
WARN=0

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  VibeHarness Quality Gate${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# --- 1. ESLint ---
echo -e "${BLUE}[1/5] ESLint${NC}"
if [ -f "package.json" ] && command -v npx &> /dev/null; then
  if npx eslint "$SRC_DIR" --max-warnings 0 2>/dev/null; then
    echo -e "  ${GREEN}[PASS]${NC} ESLint — zero errors"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}[FAIL]${NC} ESLint — errors found. Run: npx eslint . --fix"
    FAIL=$((FAIL + 1))
  fi
else
  echo -e "  ${YELLOW}[SKIP]${NC} No package.json or npx not available"
fi
echo ""

# --- 2. File length (max 200 lines) ---
echo -e "${BLUE}[2/5] File length (max 200 lines)${NC}"
LONG_FILES=0
if [ -d "$SRC_DIR" ]; then
  while IFS= read -r file; do
    lines=$(wc -l < "$file")
    if [ "$lines" -gt 200 ]; then
      echo -e "  ${RED}[FAIL]${NC} $file — $lines lines (max 200)"
      LONG_FILES=$((LONG_FILES + 1))
    fi
  done < <(find "$SRC_DIR" -type f \( -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.jsx" -o -name "*.py" \) \
    ! -path "*/node_modules/*" ! -path "*/.next/*" ! -path "*/dist/*" ! -path "*/__pycache__/*" ! -path "*/venv/*" 2>/dev/null)
fi
if [ "$LONG_FILES" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} All files under 200 lines"
  PASS=$((PASS + 1))
else
  echo -e "  ${RED}[FAIL]${NC} $LONG_FILES file(s) exceed 200 lines"
  FAIL=$((FAIL + 1))
fi
echo ""

# --- 3. Function length (max 30 lines) ---
echo -e "${BLUE}[3/5] Function length (max 30 lines)${NC}"
LONG_FUNCS=0
if [ -d "$SRC_DIR" ]; then
  while IFS= read -r file; do
    # Simple heuristic: count lines between function/def declarations
    # This catches most cases without a full parser
    awk '
    /^[[:space:]]*(export )?(async )?(function |const [a-zA-Z]+ = |def )/ { start=NR; name=$0 }
    start && /^[[:space:]]*\}/ {
      len = NR - start
      if (len > 30) {
        printf "  \033[0;31m[FAIL]\033[0m %s:%d — %d lines (max 30)\n", FILENAME, start, len
        count++
      }
      start=0
    }
    END { exit count > 0 ? 1 : 0 }
    ' "$file" 2>/dev/null && true || LONG_FUNCS=$((LONG_FUNCS + 1))
  done < <(find "$SRC_DIR" -type f \( -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.jsx" \) \
    ! -path "*/node_modules/*" ! -path "*/.next/*" ! -path "*/dist/*" 2>/dev/null)
fi
if [ "$LONG_FUNCS" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No oversized functions detected"
  PASS=$((PASS + 1))
else
  echo -e "  ${YELLOW}[WARN]${NC} $LONG_FUNCS file(s) may have long functions — review manually"
  WARN=$((WARN + 1))
fi
echo ""

# --- 4. Build check ---
echo -e "${BLUE}[4/5] Build check${NC}"
if [ -f "package.json" ]; then
  if grep -q '"build"' package.json 2>/dev/null; then
    if npm run build --silent 2>/dev/null; then
      echo -e "  ${GREEN}[PASS]${NC} npm run build — success"
      PASS=$((PASS + 1))
    else
      echo -e "  ${RED}[FAIL]${NC} npm run build — failed"
      FAIL=$((FAIL + 1))
    fi
  else
    echo -e "  ${YELLOW}[SKIP]${NC} No build script in package.json"
  fi
elif [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
  # Python syntax check
  PY_ERRORS=0
  while IFS= read -r pyfile; do
    if ! python3 -c "import py_compile; py_compile.compile('$pyfile', doraise=True)" 2>/dev/null; then
      echo -e "  ${RED}[FAIL]${NC} Syntax error: $pyfile"
      PY_ERRORS=$((PY_ERRORS + 1))
    fi
  done < <(find "$SRC_DIR" -name "*.py" ! -path "*/venv/*" ! -path "*/__pycache__/*" 2>/dev/null)
  if [ "$PY_ERRORS" -eq 0 ]; then
    echo -e "  ${GREEN}[PASS]${NC} Python syntax check — no errors"
    PASS=$((PASS + 1))
  else
    FAIL=$((FAIL + 1))
  fi
else
  echo -e "  ${YELLOW}[SKIP]${NC} No package.json or requirements.txt"
fi
echo ""

# --- 5. console.log / debug remnants ---
echo -e "${BLUE}[5/5] Debug remnants${NC}"
DEBUG_COUNT=0
if [ -d "$SRC_DIR" ]; then
  DEBUG_COUNT=$(grep -rn "console\.log\|console\.debug\|debugger" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist 2>/dev/null | wc -l)
fi
if [ "$DEBUG_COUNT" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No console.log/debugger found"
  PASS=$((PASS + 1))
else
  echo -e "  ${YELLOW}[WARN]${NC} $DEBUG_COUNT debug statement(s) found — remove before commit"
  WARN=$((WARN + 1))
fi
echo ""

# --- Summary ---
echo -e "${BLUE}========================================${NC}"
if [ "$FAIL" -eq 0 ]; then
  echo -e "${GREEN}  PASS: $PASS | WARN: $WARN | FAIL: $FAIL${NC}"
  echo -e "${GREEN}  Quality gate passed!${NC}"
else
  echo -e "${RED}  PASS: $PASS | WARN: $WARN | FAIL: $FAIL${NC}"
  echo -e "${RED}  Quality gate FAILED — fix issues above${NC}"
fi
echo -e "${BLUE}========================================${NC}"
echo ""

exit $FAIL
