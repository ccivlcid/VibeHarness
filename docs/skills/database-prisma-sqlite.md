# Database - SQLite + Prisma

Use for Node.js and TypeScript projects that need a simple local database.
SQLite is file-based (a single `dev.db` file) — no installation, server, or signup needed.

## When to Use

- `prisma/schema.prisma`
- `src/lib/db.ts`
- user, post, message, booking, and similar app data

## Preconditions

- Use only for Node/TypeScript projects
- For Python stacks, use SQLAlchemy instead
- Record schema design decisions in `docs/ai-dev/`
- Verify the choice matches `PROJECT_RULES.md`

## Setup

```bash
npm install prisma @prisma/client
npx prisma init --datasource-provider sqlite
```

## Prisma Client Pattern

```ts
import { PrismaClient } from '@prisma/client'

const globalForPrisma = globalThis as unknown as { prisma: PrismaClient }

export const db = globalForPrisma.prisma || new PrismaClient()

if (process.env.NODE_ENV !== 'production') globalForPrisma.prisma = db
```

## Core Rules

- Every model needs `id` (cuid) and `createdAt`
- Add `updatedAt` to editable models
- Define relations explicitly with `@relation`
- Run `npx prisma db push` after schema changes
- Keep `dev.db` out of git
- Hash passwords with bcrypt — never store plaintext

## CRUD Patterns

```ts
import { db } from '@/lib/db'

const user = await db.user.create({ data: { email, name, password: hashed } })
const posts = await db.post.findMany({ include: { author: true }, orderBy: { createdAt: 'desc' } })
const post = await db.post.findUnique({ where: { id } })
await db.post.update({ where: { id }, data: { title } })
await db.post.delete({ where: { id } })
const results = await db.post.findMany({ where: { title: { contains: 'keyword' } } })
const page = await db.post.findMany({ skip: 0, take: 10, orderBy: { createdAt: 'desc' } })
```

## Authentication Pattern

```ts
import bcrypt from 'bcryptjs'

// Signup: hash then store
const hashed = await bcrypt.hash(password, 10)
await db.user.create({ data: { email, password: hashed } })

// Login: find then compare
const user = await db.user.findUnique({ where: { email } })
if (!user) throw new Error('User not found')
const valid = await bcrypt.compare(password, user.password)
if (!valid) throw new Error('Invalid password')
```

Session management: `iron-session` or JWT (`jose`).

## Scaling Note

SQLite handles MVP traffic well but is weak on concurrent writes. When the app grows, migrate to PostgreSQL — AI will guide the transition.
