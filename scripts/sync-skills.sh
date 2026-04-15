#!/bin/bash
# VibeHarness Skill Sync Script
# Generates .claude/commands/, .cursor/skills/, .agent/skills/ from docs/skills/
#
# Usage: bash scripts/sync-skills.sh
#
# Source of truth: docs/skills/*.md
# Targets: .claude/commands/*.md, .cursor/skills/*/SKILL.md, .agent/skills/*/SKILL.md

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# --- Skill mapping ---
# Format: "source_filename|command_name|skill_folder|title|description"
SKILLS=(
  "frontend-nextjs.md|frontend|frontend-nextjs|Frontend — Next.js + Tailwind + shadcn/ui|Next.js App Router + TypeScript + Tailwind + shadcn/ui setup, folder layout, and patterns (component size, mobile-first, Zustand when needed). Use for web app/service projects using Next.js — not for Python-only stacks. Trigger: .tsx/.ts, next.config, new web UI."
  "database-prisma-sqlite.md|database|database-prisma-sqlite|Database — SQLite + Prisma|Sets up and maintains SQLite with Prisma in Node.js/TypeScript projects: prisma init, singleton PrismaClient pattern, schema conventions, db push, gitignore for dev.db, bcrypt for passwords. Use when working with Prisma, schema.prisma, prisma/ folder, SQLite data layer, or db.ts in TS/JS apps. For Python stacks, use SQLAlchemy + SQLite instead — do not apply this skill."
  "python-stack.md|python|python-stack|Python — AI, Data, Automation|Python project setup with FastAPI, Streamlit, Gradio, LangChain, SQLAlchemy. Use for AI/ML, data analysis, automation, or scraping projects. Trigger: .py files, requirements.txt, venv, Python frameworks. Do not apply to Node.js/TypeScript web apps."
  "ui-design-mvp.md|ui-design|ui-design-mvp|UI Design — Clean MVP Design|MVP UI design patterns: shadcn/ui defaults, mobile-first layout, consistent spacing, card grids, form patterns, empty states, loading indicators. Use when building or polishing UI. Trigger: UI work, design, layout, styling."
  "dev-environment-setup.md|setup|dev-environment-setup|Setup — Dev Environment|Dev environment installation guide: Node.js LTS, Python with PATH, Git. Step-by-step for non-developers with copy-paste commands. Trigger: first project setup, missing tools, environment errors."
  "deploy-vercel.md|deploy|deploy-vercel|Deploy — Free Vercel Deployment|Vercel deployment for Next.js apps: build check, env vars, vercel CLI, post-deploy verification. Use only after P0 features are complete. Trigger: deploy, publish, go live, vercel."
  "web-research.md|web-research|web-research|Web Research — Don't Guess, Search|Web search guidance: when to search (planning, external APIs, debugging), how to integrate results into docs/biz/ or docs/ai-dev/. Trigger: unsure about API, regulation, compatibility, or external service."
  "web-fetch.md|web-fetch|web-fetch|Web Fetch — Visit URLs Directly|URL direct visit for reference site analysis, API doc reading, competitor research. Trigger: user provides URL, need to check a known page. Different from web-research (search vs visit)."
  "context-graph.md|context-graph|context-graph|Context Graph — Smart Document Loading|Use graph.json to find and load only relevant documents instead of reading everything. Trigger: starting a task, resuming work, unsure which docs to read."
  "mobile-react-native.md|mobile|mobile-react-native|Mobile — React Native + Expo|React Native + Expo + Expo Router + NativeWind setup, folder layout, and patterns (component size, FlatList, navigation). Use for mobile app projects using React Native — not for web-only stacks. Trigger: mobile app request, .tsx with View/Text, app.json, expo config, React Native components."
)

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  VibeHarness Skill Sync${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

SYNCED=0
SKIPPED=0

for entry in "${SKILLS[@]}"; do
  IFS='|' read -r src_file cmd_name skill_folder title description <<< "$entry"

  src_path="$ROOT/docs/skills/$src_file"

  if [ ! -f "$src_path" ]; then
    echo -e "${YELLOW}건너뜀: $src_file (파일 없음)${NC}"
    SKIPPED=$((SKIPPED + 1))
    continue
  fi

  # Read source content (skip lines starting with # title — we add our own header)
  content=$(cat "$src_path")

  # --- Generate .claude/commands/{name}.md ---
  claude_dir="$ROOT/.claude/commands"
  mkdir -p "$claude_dir"
  cat > "$claude_dir/$cmd_name.md" << CLAUDE_EOF
# $title

> This command is part of the VibeHarness framework.
> Verify stack matches \`PROJECT_RULES.md\`. Record architecture decisions in \`docs/ai-dev/\`.

$content

\$ARGUMENTS
CLAUDE_EOF

  # --- Generate .cursor/skills/{folder}/SKILL.md ---
  cursor_dir="$ROOT/.cursor/skills/$skill_folder"
  mkdir -p "$cursor_dir"
  cat > "$cursor_dir/SKILL.md" << CURSOR_EOF
---
name: $skill_folder
description: >-
  $description
---

$content
CURSOR_EOF

  # --- Generate .agent/skills/{folder}/SKILL.md ---
  agent_dir="$ROOT/.agent/skills/$skill_folder"
  mkdir -p "$agent_dir"
  cp "$cursor_dir/SKILL.md" "$agent_dir/SKILL.md"

  echo -e "${GREEN}동기화됨${NC}: $src_file → $cmd_name.md, $skill_folder/SKILL.md"
  SYNCED=$((SYNCED + 1))
done

echo ""
echo -e "${GREEN}완료: ${SYNCED}개 동기화, ${SKIPPED}개 건너뜀${NC}"
echo ""
