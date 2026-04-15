#!/bin/bash
# VibeHarness Installer — Mac/Linux
# Usage: bash install.sh /path/to/my-project

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  VibeHarness Installer${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# --- Get target directory ---
TARGET="$1"
if [ -z "$TARGET" ]; then
  echo -e "${YELLOW}사용법: bash install.sh /path/to/my-project${NC}"
  echo ""
  read -rp "프로젝트 폴더 경로를 입력하세요: " TARGET
fi

if [ -z "$TARGET" ]; then
  echo -e "${RED}프로젝트 경로가 필요합니다.${NC}"
  exit 1
fi

# Create target if it doesn't exist
if [ ! -d "$TARGET" ]; then
  echo -e "${YELLOW}폴더가 없어서 새로 만듭니다: $TARGET${NC}"
  mkdir -p "$TARGET"
fi

TARGET="$(cd "$TARGET" && pwd)"
echo -e "설치 대상: ${GREEN}$TARGET${NC}"
echo ""

# --- Select tools ---
echo "어떤 AI 도구를 사용하나요? (번호 입력, 여러 개는 쉼표로 구분)"
echo ""
echo "  1) Claude Code"
echo "  2) Cursor"
echo "  3) Gemini CLI / Google Antigravity"
echo "  4) Codex"
echo "  5) 전부 다"
echo ""
read -rp "선택 (예: 1 또는 1,2 또는 5): " CHOICE

# Parse choice
CLAUDE=false
CURSOR=false
GEMINI=false
CODEX=false

if [[ "$CHOICE" == *"5"* ]]; then
  CLAUDE=true; CURSOR=true; GEMINI=true; CODEX=true
else
  [[ "$CHOICE" == *"1"* ]] && CLAUDE=true
  [[ "$CHOICE" == *"2"* ]] && CURSOR=true
  [[ "$CHOICE" == *"3"* ]] && GEMINI=true
  [[ "$CHOICE" == *"4"* ]] && CODEX=true
fi

if ! $CLAUDE && ! $CURSOR && ! $GEMINI && ! $CODEX; then
  echo -e "${RED}도구를 하나 이상 선택해야 합니다.${NC}"
  exit 1
fi

echo ""

# --- Copy helper ---
copy_safe() {
  local src="$1"
  local dst="$2"

  if [ -e "$dst" ]; then
    read -rp "  $(basename "$dst") 이미 존재합니다. 덮어쓸까요? (y/N): " overwrite
    if [[ "$overwrite" != "y" && "$overwrite" != "Y" ]]; then
      echo "  건너뜀: $(basename "$dst")"
      return
    fi
  fi

  if [ -d "$src" ]; then
    mkdir -p "$dst"
    cp -r "$src"/* "$dst"/ 2>/dev/null || true
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
  fi
  echo -e "  ${GREEN}복사됨${NC}: $(basename "$dst")"
}

# --- Always copy: shared files ---
echo -e "${BLUE}[공통 파일 복사]${NC}"
copy_safe "$SCRIPT_DIR/eslint.config.mjs" "$TARGET/eslint.config.mjs"
copy_safe "$SCRIPT_DIR/graph.json" "$TARGET/graph.json"
copy_safe "$SCRIPT_DIR/code-patterns.json" "$TARGET/code-patterns.json"
copy_safe "$SCRIPT_DIR/docs/references" "$TARGET/docs/references"
copy_safe "$SCRIPT_DIR/docs/skills" "$TARGET/docs/skills"
copy_safe "$SCRIPT_DIR/docs/recipes" "$TARGET/docs/recipes"
copy_safe "$SCRIPT_DIR/scripts" "$TARGET/scripts"
echo ""

# --- Tool-specific files ---
if $CLAUDE; then
  echo -e "${BLUE}[Claude Code 파일 복사]${NC}"
  copy_safe "$SCRIPT_DIR/CLAUDE.md" "$TARGET/CLAUDE.md"
  copy_safe "$SCRIPT_DIR/.claude/commands" "$TARGET/.claude/commands"
  echo ""
fi

if $CURSOR; then
  echo -e "${BLUE}[Cursor 파일 복사]${NC}"
  copy_safe "$SCRIPT_DIR/.cursor/rules" "$TARGET/.cursor/rules"
  copy_safe "$SCRIPT_DIR/.cursor/skills" "$TARGET/.cursor/skills"
  echo ""
fi

if $GEMINI; then
  echo -e "${BLUE}[Gemini / Antigravity 파일 복사]${NC}"
  copy_safe "$SCRIPT_DIR/GEMINI.md" "$TARGET/GEMINI.md"
  copy_safe "$SCRIPT_DIR/.agent/skills" "$TARGET/.agent/skills"
  echo ""
fi

if $CODEX; then
  echo -e "${BLUE}[Codex 파일 복사]${NC}"
  copy_safe "$SCRIPT_DIR/AGENTS.md" "$TARGET/AGENTS.md"
  echo ""
fi

# --- Post-install verification ---
echo -e "${BLUE}[설치 검증]${NC}"
MISSING=0

check_exists() {
  if [ ! -e "$TARGET/$1" ]; then
    echo -e "  ${RED}[누락]${NC} $1"
    MISSING=$((MISSING + 1))
  fi
}

# Common files
check_exists "eslint.config.mjs"
check_exists "graph.json"
check_exists "code-patterns.json"
check_exists "docs/references"
check_exists "docs/skills"
check_exists "docs/recipes"
check_exists "scripts"

# Tool-specific
$CLAUDE && check_exists "CLAUDE.md"
$CLAUDE && check_exists ".claude/commands"
$CURSOR && check_exists ".cursor/rules"
$CURSOR && check_exists ".cursor/skills"
$GEMINI && check_exists "GEMINI.md"
$GEMINI && check_exists ".agent/skills"
$CODEX && check_exists "AGENTS.md"

if [ "$MISSING" -eq 0 ]; then
  echo -e "  ${GREEN}[OK]${NC} 모든 파일 정상 설치됨"
else
  echo -e "  ${RED}$MISSING 개 파일 누락 — 위 목록 확인${NC}"
fi
echo ""

# --- Done ---
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  설치 완료!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "설치된 위치: $TARGET"
echo ""
echo "다음 단계:"
echo "  1. 프로젝트 폴더에서 AI 도구를 실행하세요"
echo "  2. 만들고 싶은 걸 말하면 됩니다 (예: \"채팅앱 만들어줘\")"
echo ""
