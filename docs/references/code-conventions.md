# Code Conventions Reference

AI follows these conventions strictly. Self-review after every file change — fix violations immediately.

## Size Limits

| Rule | Limit | On Violation |
|------|-------|-------------|
| File length | **Max 200 lines** | Split immediately. No exceptions |
| Function length | **Max 30 lines** | Break into smaller functions |
| Function role | **One function = one job** | If it does two things, split it |
| Component size | **Max 150 lines** | Extract sub-components |

## Naming & Style

| Rule | Standard | On Violation |
|------|----------|-------------|
| Naming | **Name must reveal purpose** | Ban vague names: `data`, `temp`, `handle` |
| Duplicate code | **Same logic twice = not allowed** | Extract into function/component |
| Comments | **Don't comment obvious code** | Express intent through names |
| Dead code | **Delete unused code immediately** | Don't comment out and leave |
| console.log | **No debug logs in commits** | Remove after debugging |
| any type | **No `any` in TypeScript** | Define proper types |

## Anti-Patterns — Never Do These

- **God File**: Don't cram routes, components, and utils into one file
- **Copy-paste coding**: Extract shared functions instead
- **Hardcoding**: Use env vars or constants for URLs, API keys, magic numbers
- **Deep nesting**: If if/for nests 3+ levels, use early return or extract functions
- **Prop sprawl**: If a component has 5+ props, group into an object or redesign
- **Unnecessary state**: Don't useState for computable values — derive them
- **Empty catch**: At minimum log or notify the user
- **Abandoned TODOs**: Record in Progress.md and remove from code

## Post-Task Review Checklist

After completing each feature, check before moving on:

- Are error messages user-friendly enough?
- Does the layout break on mobile?
- Is there a loading state indicator?
- Is there an empty state screen for no data?
- Is input validation complete?
- Are there security vulnerabilities?

## Completion Report Format

After each task, report to the user:

1. **What was built**: In simple terms, what it does
2. **Self-review results**: Any violations found and fixed
3. **Next steps**: What's next per Progress.md + proactively found gaps

Example:
```
"I built the login feature. You can sign up with email and password and log in.

What I checked:
- Wrong password shows 'Incorrect password' message
- Duplicate email signup shows a warning

Next up:
- Chat room creation is next

Could be improved:
- No password reset yet (good for next version)
- Need to verify login persists after page refresh"
```
