#!/bin/bash
# VibeHarness Environment Check — Mac/Linux
# Usage: bash scripts/check-env.sh

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  VibeHarness 환경 체크${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

PASS=0
FAIL=0

check_command() {
  local name="$1"
  local cmd="$2"
  local min_version="$3"
  local install_hint="$4"

  if command -v "$cmd" &> /dev/null; then
    version=$("$cmd" --version 2>&1 | head -1)
    echo -e "  ${GREEN}[OK]${NC} $name — $version"
    PASS=$((PASS + 1))
  else
    echo -e "  ${RED}[없음]${NC} $name — 설치 필요"
    echo -e "         ${YELLOW}$install_hint${NC}"
    FAIL=$((FAIL + 1))
  fi
}

echo -e "${BLUE}[필수 도구]${NC}"
echo ""
check_command "Node.js (18+)" "node" "18" "https://nodejs.org 에서 LTS 버전을 다운로드하세요"
check_command "npm" "npm" "" "Node.js를 설치하면 자동으로 포함됩니다"
check_command "Git" "git" "" "https://git-scm.com 에서 다운로드하세요"
echo ""

echo -e "${BLUE}[선택 도구 — Python 프로젝트용]${NC}"
echo ""
if command -v python3 &> /dev/null; then
  version=$(python3 --version 2>&1)
  echo -e "  ${GREEN}[OK]${NC} Python3 — $version"
  PASS=$((PASS + 1))
elif command -v python &> /dev/null; then
  version=$(python --version 2>&1)
  echo -e "  ${GREEN}[OK]${NC} Python — $version"
  PASS=$((PASS + 1))
else
  echo -e "  ${YELLOW}[없음]${NC} Python — AI/데이터 프로젝트에만 필요"
  echo -e "         ${YELLOW}https://python.org 에서 다운로드 (PATH 체크박스 꼭 체크!)${NC}"
fi
echo ""

# Node.js version check
if command -v node &> /dev/null; then
  NODE_MAJOR=$(node -v | sed 's/v//' | cut -d. -f1)
  if [ "$NODE_MAJOR" -lt 18 ]; then
    echo -e "  ${RED}[경고]${NC} Node.js $NODE_MAJOR 버전은 너무 오래됐습니다. 18 이상이 필요합니다."
    echo -e "         ${YELLOW}https://nodejs.org 에서 LTS 버전으로 업데이트하세요${NC}"
    FAIL=$((FAIL + 1))
  fi
fi

echo -e "${BLUE}========================================${NC}"
if [ $FAIL -eq 0 ]; then
  echo -e "${GREEN}  모든 필수 도구가 설치되어 있습니다!${NC}"
else
  echo -e "${YELLOW}  $FAIL 개 항목을 확인해주세요.${NC}"
fi
echo -e "${BLUE}========================================${NC}"
echo ""
