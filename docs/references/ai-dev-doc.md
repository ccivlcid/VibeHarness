# Technical Decision Document Template

AI follows this format when writing `docs/ai-dev/` documents.
These documents are not for non-developers — they're technical records for the next AI session to understand context.

---

```markdown
# {Topic}

> This document is a technical record for the next AI session to understand context.

## Decision

{One-line summary of what was chosen}

## Reasoning

{Why this was chosen, advantages over alternatives}

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| {Alt 1} | {pros} | {cons} | {reason} |
| **{Chosen}** | **{pros}** | **{cons}** | **Selected** |

## Details

{API specs, DB schema, architecture diagrams, configuration info, etc.}
```

## When to Record

- Tech stack selection
- Architecture pattern decisions
- DB schema design
- API endpoint design
- External service/API integration
- Performance/security decisions

## When NOT to Record

- Obvious choices
- Simple implementation details
- One-line changes
