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

## ESLint — Mandatory for JS/TS Projects

ESLint must be configured and passing at all times. Zero tolerance for lint errors in committed code.

**Setup by project type:**

| Project Type | Setup |
|-------------|-------|
| Next.js | Included by default (`--eslint` flag). No extra setup needed |
| Node.js / Express | `npm install -D eslint @eslint/js && npx eslint --init` |
| React (non-Next) | `npm install -D eslint eslint-plugin-react-hooks eslint-plugin-react-refresh` |
| TypeScript (any) | Add `typescript-eslint` — `npm install -D typescript-eslint` |

**Recommended config (`eslint.config.mjs` for non-Next.js projects):**

```javascript
import js from '@eslint/js';
import tseslint from 'typescript-eslint';

export default [
  js.configs.recommended,
  ...tseslint.configs.recommended,
  {
    rules: {
      'no-unused-vars': 'error',
      'no-console': 'warn',
      'eqeqeq': 'error',
      'no-eval': 'error',
      'no-implied-eval': 'error',
    },
  },
];
```

**Rules:**

| Rule | Standard | On Violation |
|------|----------|-------------|
| Run ESLint | After every feature, before commit | `npx eslint .` — fix all errors |
| Zero errors | No ESLint errors in committed code | Fix immediately. Warnings are acceptable temporarily |
| No inline disable | Never use `// eslint-disable` | Only allowed with a comment explaining why it's unavoidable |
| Config in repo | ESLint config must be committed | So the next AI session and all tools use the same rules |

**Add to `package.json` scripts:**

```json
{
  "scripts": {
    "lint": "eslint .",
    "lint:fix": "eslint . --fix"
  }
}
```

## Anti-Patterns — Never Do These

- **God File**: Don't cram routes, components, and utils into one file
- **Copy-paste coding**: Extract shared functions instead
- **Hardcoding**: Use env vars or constants for URLs, API keys, magic numbers
- **Deep nesting**: If if/for nests 3+ levels, use early return or extract functions
- **Prop sprawl**: If a component has 5+ props, group into an object or redesign
- **Unnecessary state**: Don't useState for computable values — derive them
- **Empty catch**: At minimum log or notify the user
- **Abandoned TODOs**: Record in Progress.md and remove from code
- **Axios**: Do NOT use Axios. Use the built-in `fetch` API (available in Node.js 18+, all modern browsers, and Next.js). No extra dependency needed

## Automated Quality Gate

Run after each feature to catch violations automatically:

```bash
bash scripts/quality-check.sh
```

Checks: ESLint, file length (200 lines), function length (30 lines), build, debug remnants (console.log).

The script returns exit code 0 on pass, non-zero on failure. AI should run this before marking a feature as done.

## Post-Task Review Checklist

After completing each feature, check before moving on:

- Are error messages user-friendly enough?
- Does the layout break on mobile?
- Is there a loading state indicator?
- Is there an empty state screen for no data?
- Is input validation complete?
- Are there security vulnerabilities? (See `docs/references/secure-coding-guide.md`)
- Are secrets hardcoded or committed? (.env in .gitignore?)
- Is all user input validated server-side?
- Are auth checks on every protected route?
- Does `npx eslint .` pass with zero errors?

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
