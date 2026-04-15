# Testing Guide

AI follows this guide to verify code works before reporting completion to the non-developer.

## Testing Strategy by Stack

### Next.js / TypeScript

```bash
# 1. Build check — catches type errors and import issues
npm run build

# 2. Dev server — verify pages render
npm run dev
# Open http://localhost:3000 and check each page

# 3. API route check (if applicable)
curl http://localhost:3000/api/{endpoint}
```

### Python / FastAPI

```bash
# 1. Syntax check
python -c "import app"

# 2. Run server
python app.py
# or: uvicorn app:app --reload

# 3. API check
curl http://localhost:8000/docs  # FastAPI auto-docs
```

### Python / Streamlit

```bash
# 1. Syntax check
python -c "import app"

# 2. Run app
streamlit run app.py
# Open http://localhost:8501
```

## What to Test After Each Feature

| Feature Type | Test |
|-------------|------|
| Form/input | Submit with valid data, empty data, and edge cases |
| Auth | Sign up, log in, wrong password, duplicate email |
| List/display | Empty state, single item, multiple items |
| API endpoint | Success response, error response, missing params |
| File upload | Valid file, wrong format, large file |
| Real-time | Message sent appears on receiver side |

## Automated Testing (When Appropriate)

For Node.js projects, add basic tests when the project grows beyond MVP:

```bash
npm install -D vitest @testing-library/react
```

For Python projects:

```bash
pip install pytest
python -m pytest
```

## When NOT to Write Tests

- Initial MVP — manual testing is sufficient
- Simple CRUD with no business logic
- UI-only changes (verify visually instead)

## When to Write Tests

- Complex business logic (calculations, state machines)
- API endpoints handling money or sensitive data
- Functions with many edge cases
- After fixing a bug (prevent regression)

## Quality & Security Gates

Before marking a feature as done, run the automated checks:

```bash
# Code quality (ESLint, file size, build, debug remnants)
bash scripts/quality-check.sh

# Security (secrets, audit, dangerous patterns, CORS)
bash scripts/security-check.sh
```

Both scripts exit with code 0 on pass. Fix all FAIL items before committing.

## Error Verification

After fixing an error, always:
1. Reproduce the original error condition
2. Confirm it no longer occurs
3. Check that the fix didn't break adjacent features
