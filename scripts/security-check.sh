#!/bin/bash
# VibeHarness Security Check — Mac/Linux
# Run before deployment or after adding auth/API features.
# Usage: bash scripts/security-check.sh [src-directory]
#
# Checks: hardcoded secrets, .env in .gitignore, npm/pip audit,
#          eval/innerHTML usage, CORS wildcards, exposed error details.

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
echo -e "${BLUE}  VibeHarness Security Check${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# --- 1. Hardcoded secrets ---
echo -e "${BLUE}[1/6] Hardcoded secrets scan${NC}"
SECRET_PATTERNS='(api[_-]?key|api[_-]?secret|password|secret[_-]?key|access[_-]?token|private[_-]?key)\s*[:=]\s*["\x27][^"\x27]{8,}'
SECRET_COUNT=0
if [ -d "$SRC_DIR" ]; then
  SECRET_COUNT=$(grep -rniE "$SECRET_PATTERNS" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv \
    --exclude="*.env*" --exclude="*.example" 2>/dev/null | \
    grep -viE '(process\.env|os\.environ|env\(|getenv|\.env|example|placeholder|change.me|your-)' | wc -l)
fi
if [ "$SECRET_COUNT" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No hardcoded secrets detected"
  PASS=$((PASS + 1))
else
  echo -e "  ${RED}[FAIL]${NC} $SECRET_COUNT potential hardcoded secret(s) — move to .env"
  grep -rniE "$SECRET_PATTERNS" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv \
    --exclude="*.env*" --exclude="*.example" 2>/dev/null | \
    grep -viE '(process\.env|os\.environ|env\(|getenv|\.env|example|placeholder|change.me|your-)' | head -5
  FAIL=$((FAIL + 1))
fi
echo ""

# --- 2. .env in .gitignore ---
echo -e "${BLUE}[2/6] .env protection${NC}"
if [ -f ".gitignore" ]; then
  if grep -q "\.env" .gitignore 2>/dev/null; then
    echo -e "  ${GREEN}[PASS]${NC} .env is in .gitignore"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}[FAIL]${NC} .env is NOT in .gitignore — add it now"
    FAIL=$((FAIL + 1))
  fi
else
  echo -e "  ${YELLOW}[WARN]${NC} No .gitignore found"
  WARN=$((WARN + 1))
fi
echo ""

# --- 3. Dependency audit ---
echo -e "${BLUE}[3/6] Dependency audit${NC}"
if [ -f "package-lock.json" ] || [ -f "package.json" ]; then
  AUDIT_OUTPUT=$(npm audit --json 2>/dev/null || true)
  CRITICAL=$(echo "$AUDIT_OUTPUT" | grep -c '"severity":"critical"' 2>/dev/null || echo "0")
  HIGH=$(echo "$AUDIT_OUTPUT" | grep -c '"severity":"high"' 2>/dev/null || echo "0")
  if [ "$CRITICAL" -eq 0 ] && [ "$HIGH" -eq 0 ]; then
    echo -e "  ${GREEN}[PASS]${NC} npm audit — no critical/high issues"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}[FAIL]${NC} npm audit — critical: $CRITICAL, high: $HIGH"
    echo -e "         Run: npm audit fix"
    FAIL=$((FAIL + 1))
  fi
elif [ -f "requirements.txt" ]; then
  if command -v pip-audit &> /dev/null; then
    if pip-audit -r requirements.txt 2>/dev/null; then
      echo -e "  ${GREEN}[PASS]${NC} pip-audit — no issues"
      PASS=$((PASS + 1))
    else
      echo -e "  ${RED}[FAIL]${NC} pip-audit found vulnerabilities"
      FAIL=$((FAIL + 1))
    fi
  else
    echo -e "  ${YELLOW}[SKIP]${NC} pip-audit not installed (pip install pip-audit)"
    WARN=$((WARN + 1))
  fi
else
  echo -e "  ${YELLOW}[SKIP]${NC} No package.json or requirements.txt"
fi
echo ""

# --- 4. Dangerous patterns (eval, innerHTML, dangerouslySetInnerHTML) ---
echo -e "${BLUE}[4/6] Dangerous code patterns${NC}"
DANGER_COUNT=0
if [ -d "$SRC_DIR" ]; then
  DANGER_COUNT=$(grep -rn "eval(\|innerHTML\s*=\|dangerouslySetInnerHTML\|exec(\|__import__" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv 2>/dev/null | wc -l)
fi
if [ "$DANGER_COUNT" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No eval/innerHTML/dangerouslySetInnerHTML"
  PASS=$((PASS + 1))
else
  echo -e "  ${RED}[FAIL]${NC} $DANGER_COUNT dangerous pattern(s) found"
  grep -rn "eval(\|innerHTML\s*=\|dangerouslySetInnerHTML\|exec(" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv 2>/dev/null | head -5
  FAIL=$((FAIL + 1))
fi
echo ""

# --- 5. CORS wildcard ---
echo -e "${BLUE}[5/6] CORS configuration${NC}"
CORS_WILD=0
if [ -d "$SRC_DIR" ]; then
  CORS_WILD=$(grep -rn "origin:\s*['\"]\\*['\"]" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv 2>/dev/null | wc -l)
fi
if [ "$CORS_WILD" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No CORS wildcard (*) found"
  PASS=$((PASS + 1))
else
  echo -e "  ${YELLOW}[WARN]${NC} CORS origin: '*' found — restrict in production"
  WARN=$((WARN + 1))
fi
echo ""

# --- 6. Error details exposure ---
echo -e "${BLUE}[6/6] Error detail exposure${NC}"
ERR_EXPOSE=0
if [ -d "$SRC_DIR" ]; then
  ERR_EXPOSE=$(grep -rn "err\.stack\|err\.message\|traceback\|stack_trace" "$SRC_DIR" \
    --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" \
    --exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=venv 2>/dev/null | \
    grep -i "res\.\|response\.\|json(" 2>/dev/null | wc -l)
fi
if [ "$ERR_EXPOSE" -eq 0 ]; then
  echo -e "  ${GREEN}[PASS]${NC} No error details in responses"
  PASS=$((PASS + 1))
else
  echo -e "  ${YELLOW}[WARN]${NC} $ERR_EXPOSE possible error detail exposure(s)"
  WARN=$((WARN + 1))
fi
echo ""

# --- Summary ---
echo -e "${BLUE}========================================${NC}"
if [ "$FAIL" -eq 0 ]; then
  echo -e "${GREEN}  PASS: $PASS | WARN: $WARN | FAIL: $FAIL${NC}"
  echo -e "${GREEN}  Security check passed!${NC}"
else
  echo -e "${RED}  PASS: $PASS | WARN: $WARN | FAIL: $FAIL${NC}"
  echo -e "${RED}  Security check FAILED — fix issues above${NC}"
fi
echo -e "${BLUE}========================================${NC}"
echo ""

exit $FAIL
