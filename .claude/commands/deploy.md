# Deploy — Free Vercel Deployment

> This command is part of the VibeHarness framework.
> **Use this command only after development is complete.** Never mention deployment during development.
> Update `PROJECT_RULES.md` deployment field after deploying. Update `Progress.md` status.
> When all P0 features are done and tested, guide the user:
> "Everything is ready! Want to put it on the internet so others can see it?"

Deploy non-developer MVPs to the internet for free.

## Why Vercel

- Made by the creators of Next.js — easiest Next.js deployment
- Connect GitHub for automatic deploys on every push
- Free tier: custom domain, HTTPS, global CDN included
- Almost zero configuration — non-developers can handle it

## Pre-Deploy Checklist

1. **Environment variables**: Values in `.env.local` need to be added to Vercel dashboard
2. **Build test**: `npm run build` must pass without errors
3. **Remove hardcoded URLs**: No `localhost:3000` left in code

## Deployment Methods

### Method 1: Vercel CLI (recommended)

```bash
npm i -g vercel
vercel login
vercel
```

Answer the prompts on first deploy — auto-configured.

### Method 2: GitHub Integration

1. Push code to GitHub
2. Connect GitHub on vercel.com
3. Select repository — auto-deploy

## Environment Variables

Vercel Dashboard → Settings → Environment Variables:

```
DATABASE_URL=file:./dev.db
NEXTAUTH_SECRET=your-secret-key
```

**Note**: Variables with `NEXT_PUBLIC_` prefix are exposed to the browser. Keep secret keys without the prefix.

## Post-Deploy Verification

- Visit the deploy URL (xxx.vercel.app) and verify it works
- Test on mobile too (responsive check)
- Test key features (login, signup, etc.)

## Guiding Non-Developers

After deployment is complete:
- "You can see your app here: https://xxx.vercel.app"
- "It works on your phone too — same address"
- "When I update the code, it automatically updates"

## Custom Domain

If the non-developer wants to connect their own domain:
1. Vercel Dashboard → Settings → Domains
2. Add domain
3. Guide DNS setup step by step

$ARGUMENTS