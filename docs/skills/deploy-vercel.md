# Deploy - Vercel

Use only when P0 development is complete and the app is ready to publish.
Vercel is made by the creators of Next.js — easiest deployment for Next.js apps. Free tier includes custom domain, HTTPS, and global CDN.

## Preconditions

- `npm run build` passes
- No `localhost` URLs left in code
- Environment variables are identified
- `PROJECT_RULES.md` and `Progress.md` will be updated after deployment

## Deploy Flow

```bash
npm i -g vercel
vercel login
vercel
```

## Environment Variables

Add `.env.local` values in the Vercel dashboard (Settings → Environment Variables).

**Important**: Variables prefixed with `NEXT_PUBLIC_` are exposed to the browser. Keep secret keys (API keys, DB URLs, auth secrets) WITHOUT the prefix.

## Post-Deploy Verification

- Visit the deploy URL (xxx.vercel.app) and verify it works
- Test on mobile (responsive check)
- Test key features (login, signup, core flow)

## Rules

- Do not push deployment during active feature work
- Remove `localhost` assumptions before deploying
- Explain the final URL clearly to the user
