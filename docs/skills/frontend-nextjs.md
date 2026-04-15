# Frontend - Next.js + Tailwind + shadcn/ui

Use for web app and service projects built with Next.js.

## When to Use

- New web MVP
- `.tsx` or `.ts` UI work
- `next.config.*`
- page, layout, and component work

## Preconditions

- Verify the stack matches `PROJECT_RULES.md`
- Check `docs/biz/` for screen flow before building
- Record architecture decisions in `docs/ai-dev/`

## Setup

```bash
npx create-next-app@latest my-app --typescript --tailwind --eslint --app --src-dir
cd my-app
npx shadcn@latest init
npx shadcn@latest add button card input dialog toast
```

## Structure

```text
src/
├── app/
│   ├── layout.tsx
│   ├── page.tsx
│   ├── globals.css
│   └── {feature}/page.tsx
├── components/
│   ├── ui/
│   └── {feature}/
├── lib/
│   └── utils.ts
└── types/
    └── index.ts
```

## Patterns

- One component = one role
- Split components over 150 lines
- Use shadcn/ui first
- Define explicit TypeScript props
- Start with `useState`; move to Zustand only if complexity requires it
- Use built-in `fetch`, never Axios
- Build mobile first, then expand with `md:` and `lg:`

## Tailwind Patterns

```tsx
// Responsive
<div className="px-4 md:px-8 lg:px-16">
  <h1 className="text-2xl md:text-4xl font-bold">Title</h1>
</div>

// Dark mode
<div className="bg-white dark:bg-gray-900">

// Card grid
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
  {items.map(item => <Card key={item.id}>...</Card>)}
</div>
```

## ESLint

Next.js includes ESLint by default. After each feature:

```bash
npx eslint .
```

Fix all errors before committing. Never use `// eslint-disable` without a documented reason.

## Build Order

1. Layout
2. Feature components
3. Data connection
4. Empty, loading, and error states
5. Mobile and desktop validation
6. ESLint pass (`npx eslint .` — zero errors)
