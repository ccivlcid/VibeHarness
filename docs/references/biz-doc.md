# Planning Document Template

AI follows this format when writing `docs/biz/` documents.
Core features and screen flow must be written in simple language non-developers can understand. Tech stack and project structure are recorded for the next AI session.

---

```markdown
# {Project/Feature Name}

## Overview

{One paragraph summary of what we're building and who it's for}

## Core Features

What users can do:

| Feature | Description | MVP |
|---------|-------------|-----|
| {Feature 1} | {User-perspective description, no technical jargon} | O |
| {Feature 2} | {User-perspective description} | O |
| {Feature 3} | {User-perspective description} | X (next version) |

> MVP: Mark O only for features in the first version. As a senior developer, keep scope minimal.

## Screen Flow

{First Screen} → {Next Screen} → {Next Screen} → ...

1. **{Screen 1}**: {What the user does on this screen}
2. **{Screen 2}**: {What the user does on this screen}
3. ...

## Tech Stack (for next AI session)

| Area | Choice | Reason |
|------|--------|--------|
| Frontend | {tech} | {reason} |
| Backend | {tech} | {reason} |
| DB | {tech} | {reason} |
| Deployment | {tech} | {reason} |

## Project Structure (for next AI session)

project/
├── {directory}/
│   ├── {file/module}    # {description}
│   └── ...
└── ...

## Constraints

- {Caveats, external dependencies, known limitations}
```
