# Database — SQLite + Prisma

> This command is part of the VibeHarness framework.
> Node.js/TypeScript projects only. For Python projects, use SQLite + SQLAlchemy.
> Record schema design decisions in `docs/ai-dev/`. Verify stack matches `PROJECT_RULES.md`.

File-based DB that works without any installation, signup, or server setup.

## Why SQLite + Prisma

- **SQLite**: A single file (`dev.db`) is the entire database. Nothing to install
- **Prisma**: Write schemas like markdown, auto-generate type-safe queries
- No external service signup or server needed
- `npm install` once and done

## Initial Setup

```bash
npm install prisma @prisma/client
npx prisma init --datasource-provider sqlite
```

This creates `prisma/schema.prisma`.

## Schema Example

`prisma/schema.prisma`:
```prisma
generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "sqlite"
  url      = "file:./dev.db"
}

model User {
  id        String   @id @default(cuid())
  email     String   @unique
  name      String?
  password  String
  posts     Post[]
  createdAt DateTime @default(now())
}

model Post {
  id        String   @id @default(cuid())
  title     String
  content   String?
  author    User     @relation(fields: [authorId], references: [id])
  authorId  String
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

After schema changes:
```bash
npx prisma db push
```

## Prisma Client

```typescript
// src/lib/db.ts
import { PrismaClient } from '@prisma/client'

const globalForPrisma = globalThis as unknown as { prisma: PrismaClient }

export const db = globalForPrisma.prisma || new PrismaClient()

if (process.env.NODE_ENV !== 'production') globalForPrisma.prisma = db
```

## CRUD Patterns

```typescript
import { db } from '@/lib/db'

// Create
const user = await db.user.create({
  data: { email: 'user@test.com', name: 'John', password: hashedPassword }
})

// Read (all)
const posts = await db.post.findMany({
  include: { author: true },
  orderBy: { createdAt: 'desc' }
})

// Read (single)
const post = await db.post.findUnique({
  where: { id: postId },
  include: { author: true }
})

// Update
const updated = await db.post.update({
  where: { id: postId },
  data: { title: 'Updated title' }
})

// Delete
await db.post.delete({ where: { id: postId } })

// Search
const results = await db.post.findMany({
  where: { title: { contains: 'keyword' } }
})

// Pagination
const posts = await db.post.findMany({
  skip: 0,
  take: 10,
  orderBy: { createdAt: 'desc' }
})
```

## Authentication (Simple)

Without external auth services, using SQLite directly:

```typescript
import bcrypt from 'bcryptjs'

// Signup
const hashedPassword = await bcrypt.hash(password, 10)
const user = await db.user.create({
  data: { email, name, password: hashedPassword }
})

// Login
const user = await db.user.findUnique({ where: { email } })
if (!user) throw new Error('User not found')
const valid = await bcrypt.compare(password, user.password)
if (!valid) throw new Error('Invalid password')
```

Session management with iron-session or jose (JWT):
```bash
npm install iron-session
```

## Schema Design Principles

- Every model must have `id` (cuid) and `createdAt`
- Add `updatedAt` for editable models
- Define relationships explicitly with `@relation`
- Record schema changes in `docs/ai-dev/` with reasoning

## Important Notes

- SQLite is file-based and weak on concurrent writes — fine for MVP, migrate to PostgreSQL when scaling
- Add `dev.db` to `.gitignore`
- Always hash passwords with bcrypt. Never store plaintext

$ARGUMENTS