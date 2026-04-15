# Secure Coding Guide

AI follows these security rules strictly. Non-developers can't audit code — you must prevent vulnerabilities proactively.

## 1. Input Validation

All user input is untrusted. Validate on the server, even if the client validates too.

| Rule | How |
|------|-----|
| Validate type & format | Check string/number/email/URL format before processing |
| Limit length | Set max length on all text inputs (prevent memory abuse) |
| Whitelist over blacklist | Allow known-good patterns, don't try to block bad ones |
| Sanitize for output context | HTML-encode for web display, parameterize for SQL |

```javascript
// GOOD — parameterized query
const user = await db.query('SELECT * FROM users WHERE id = ?', [userId]);

// BAD — SQL injection risk
const user = await db.query(`SELECT * FROM users WHERE id = ${userId}`);
```

```python
# GOOD — parameterized query
cursor.execute("SELECT * FROM users WHERE id = ?", (user_id,))

# BAD — SQL injection risk
cursor.execute(f"SELECT * FROM users WHERE id = {user_id}")
```

## 2. Authentication & Authorization

| Rule | How |
|------|-----|
| Hash passwords | Use bcrypt (Node.js) or bcrypt/argon2 (Python). Never store plain text |
| Token expiry | JWT or session tokens must expire (e.g., 24h for web, 7d for mobile) |
| Cookie flags | Set `httpOnly`, `secure`, `sameSite` on auth cookies |
| Route protection | Check auth on every protected API route — middleware, not per-handler |
| Permission checks | Verify the user owns the resource, not just that they're logged in |

```javascript
// GOOD — middleware checks auth for all /api/ routes
app.use('/api/', authMiddleware);

// BAD — forgetting to check auth on one route
app.get('/api/admin/users', (req, res) => { /* no auth check */ });
```

## 3. Secrets & Environment Variables

| Rule | How |
|------|-----|
| Store in `.env` | API keys, DB passwords, JWT secrets — always in `.env` |
| `.gitignore` `.env` | Never commit secrets. Check `.gitignore` before first commit |
| Provide `.env.example` | List required vars with placeholder values, no real secrets |
| No hardcoded secrets | Never put keys/passwords directly in source code |

```bash
# .env.example — commit this (safe)
DATABASE_URL=sqlite:./dev.db
JWT_SECRET=change-me-in-production
API_KEY=your-api-key-here

# .env — never commit this (has real values)
DATABASE_URL=sqlite:./prod.db
JWT_SECRET=a8f2e...real-secret
API_KEY=sk-live-...real-key
```

## 4. XSS Prevention (Cross-Site Scripting)

| Rule | How |
|------|-----|
| Escape output | React auto-escapes JSX — this is safe by default |
| No `dangerouslySetInnerHTML` | Never use with user-supplied data |
| No `eval()` or `innerHTML` | Never execute or render user-supplied strings |
| Sanitize markdown/HTML | If rendering user HTML, use DOMPurify or similar |

```javascript
// GOOD — React auto-escapes
return <p>{userComment}</p>;

// BAD — XSS risk
return <div dangerouslySetInnerHTML={{ __html: userComment }} />;
```

## 5. CORS & HTTP Headers

| Rule | How |
|------|-----|
| Restrict CORS origins | Allow only your frontend domain, never `*` in production |
| Security headers | Set Content-Security-Policy, X-Content-Type-Options, X-Frame-Options |
| HTTPS only | Serve over HTTPS in production. Redirect HTTP to HTTPS |

```javascript
// GOOD — specific origin
app.use(cors({ origin: 'https://myapp.com' }));

// BAD — wide open
app.use(cors({ origin: '*' }));
```

## 6. Error Handling

| Rule | How |
|------|-----|
| Generic error messages | Return "Something went wrong" to users, not stack traces |
| Log details internally | Log full errors server-side for debugging |
| No sensitive info in errors | Never expose DB queries, file paths, or config in responses |

```javascript
// GOOD — safe error response
app.use((err, req, res, next) => {
  console.error(err);  // log full error server-side
  res.status(500).json({ error: 'Something went wrong' });
});

// BAD — leaks internals
app.use((err, req, res, next) => {
  res.status(500).json({ error: err.message, stack: err.stack });
});
```

## 7. Dependency Security

| Rule | How |
|------|-----|
| Audit after install | Run `npm audit` or `pip audit` after adding packages |
| Fix critical/high | Resolve critical and high severity issues before shipping |
| Minimize dependencies | Fewer packages = smaller attack surface |
| Pin versions | Use lockfiles (`package-lock.json`, `requirements.txt` with versions) |

## 8. File Upload (if applicable)

| Rule | How |
|------|-----|
| Validate file type | Check MIME type and extension server-side |
| Limit file size | Set max upload size (e.g., 5MB for images) |
| Rename uploaded files | Never use the original filename — generate a random name |
| Store outside webroot | Don't serve uploads from the same directory as your app |

## Stack-Specific Cheatsheet

### Next.js / React

- React JSX auto-escapes — keep using `{}` not `dangerouslySetInnerHTML`
- Use Next.js API routes with middleware for auth
- Set security headers in `next.config.js` via `headers()`
- Use `next-auth` or `lucia` for auth — don't roll your own JWT from scratch
- Environment variables: `NEXT_PUBLIC_*` is exposed to the client — never put secrets there

### Python / FastAPI

- Use Pydantic models for input validation (automatic with FastAPI)
- Use `python-dotenv` for `.env` loading
- Use `passlib[bcrypt]` for password hashing
- Use SQLAlchemy or Prisma with parameterized queries
- Set CORS middleware with explicit `allow_origins`

### SQLite (common in MVPs)

- Always use parameterized queries — SQLite is just as vulnerable to injection
- Set WAL mode for concurrent reads: `PRAGMA journal_mode=WAL`
- Don't expose the `.db` file via static file serving

## Automated Security Check

Run before deployment or after adding auth/API features:

```bash
bash scripts/security-check.sh
```

Checks: hardcoded secrets, .env in .gitignore, npm/pip audit, eval/innerHTML, CORS wildcards, error detail exposure.

The script returns exit code 0 on pass, non-zero on failure. AI should run this before marking security-sensitive features as done.

## Pre-Completion Security Checklist

Run through this before marking any feature as done:

- [ ] No secrets in source code (search for `key`, `secret`, `password`, `token`)
- [ ] `.env` is in `.gitignore`
- [ ] All user inputs validated server-side
- [ ] SQL queries use parameterized statements
- [ ] Auth checked on every protected route
- [ ] Error responses don't expose internals
- [ ] `npm audit` / `pip audit` shows no critical issues
- [ ] No `eval()`, `innerHTML`, or `dangerouslySetInnerHTML` with user data
- [ ] CORS restricted to known origins
- [ ] Passwords hashed, not stored in plain text
