# Shared Skills

These files are the shared skill layer for VibeHarness.

Use them as the common source of implementation guidance across:
- Codex
- Claude Code
- Cursor

## How to Use

1. Read `PROJECT_RULES.md`
2. Pick the matching shared skill file from this folder
3. Follow that guidance while implementing
4. Record project-specific decisions in `docs/ai-dev/`
5. Keep `Progress.md` updated so the next model can continue

## Skill Map

| Skill | Shared Doc |
|------|------------|
| Frontend | `docs/skills/frontend-nextjs.md` |
| Database | `docs/skills/database-prisma-sqlite.md` |
| Python | `docs/skills/python-stack.md` |
| UI Design | `docs/skills/ui-design-mvp.md` |
| Setup | `docs/skills/dev-environment-setup.md` |
| Deploy | `docs/skills/deploy-vercel.md` |
| Web Research | `docs/skills/web-research.md` |
| Web Fetch | `docs/skills/web-fetch.md` |
| Mobile | `docs/skills/mobile-react-native.md` |
| Context Graph | `docs/skills/context-graph.md` |

## Skill Layer Hierarchy

```
docs/skills/*.md                ← Base layer (shared across all tools)
  ├── .claude/commands/*.md     ← Claude Code wrapper (extended with code examples, patterns)
  ├── .cursor/skills/*/SKILL.md ← Cursor wrapper (extended with Cursor-specific triggers)
  └── .agent/skills/*/SKILL.md  ← Agent/Antigravity wrapper (same as Cursor format)
```

- **Codex** reads `docs/skills/` directly — no wrapper needed
- **Claude Code** loads `.claude/commands/` as slash commands, which extend the shared skills
- **Cursor** loads `.cursor/skills/` via agent context, which extend the shared skills
- **Agent/Antigravity** loads `.agent/skills/` via skill auto-detection

When updating a skill, run `bash scripts/sync-skills.sh` to auto-sync all wrapper locations. The shared layer is the baseline — tool wrappers may add tool-specific details but must not contradict it.
