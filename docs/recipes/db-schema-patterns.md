# Database Schema — Prisma Patterns

Prisma + SQLite schema design patterns for MVPs.

## Setup

```bash
npm install prisma @prisma/client
npx prisma init --datasource-provider sqlite
```

This creates `prisma/schema.prisma` and `.env` with `DATABASE_URL`.

## DB Client Singleton

```typescript
// src/lib/db.ts
import { PrismaClient } from "@prisma/client";

const globalForPrisma = globalThis as unknown as { prisma: PrismaClient };

export const prisma = globalForPrisma.prisma || new PrismaClient();

if (process.env.NODE_ENV !== "production") {
  globalForPrisma.prisma = prisma;
}
```

Always import from `@/lib/db`, never create new `PrismaClient()` elsewhere.

## Base Schema Conventions

Every model must have:

```prisma
model Example {
  id        String   @id @default(cuid())
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  // ... fields
}
```

- `id`: cuid for URL-safe unique IDs
- `createdAt`: auto-set on creation
- `updatedAt`: auto-set on every update

## Common Model Patterns

### User (Auth)

```prisma
model User {
  id        String   @id @default(cuid())
  email     String   @unique
  password  String
  name      String?
  role      String   @default("user")
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  posts     Post[]
  comments  Comment[]
}
```

### Post / Article / Item (Main Content)

```prisma
model Post {
  id        String   @id @default(cuid())
  title     String
  content   String
  published Boolean  @default(false)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  authorId  String
  author    User     @relation(fields: [authorId], references: [id])
  comments  Comment[]

  @@index([authorId])
  @@index([createdAt])
}
```

### Comment (Child of Content)

```prisma
model Comment {
  id        String   @id @default(cuid())
  content   String
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  authorId  String
  author    User     @relation(fields: [authorId], references: [id])
  postId    String
  post      Post     @relation(fields: [postId], references: [id], onDelete: Cascade)

  @@index([postId])
  @@index([authorId])
}
```

### Category / Tag (Many-to-Many)

```prisma
model Category {
  id    String @id @default(cuid())
  name  String @unique
  posts Post[] @relation("PostCategories")
}

model Post {
  // ... other fields
  categories Category[] @relation("PostCategories")
}
```

### Chat Message (Realtime)

```prisma
model Room {
  id        String    @id @default(cuid())
  name      String?
  createdAt DateTime  @default(now())
  messages  Message[]
  members   RoomMember[]
}

model RoomMember {
  id     String @id @default(cuid())
  roomId String
  room   Room   @relation(fields: [roomId], references: [id], onDelete: Cascade)
  userId String
  user   User   @relation(fields: [userId], references: [id])

  @@unique([roomId, userId])
}

model Message {
  id        String   @id @default(cuid())
  content   String
  createdAt DateTime @default(now())

  roomId    String
  room      Room     @relation(fields: [roomId], references: [id], onDelete: Cascade)
  senderId  String
  sender    User     @relation(fields: [senderId], references: [id])

  @@index([roomId, createdAt])
}
```

### Booking / Reservation

```prisma
model Booking {
  id        String   @id @default(cuid())
  date      DateTime
  startTime String
  endTime   String
  status    String   @default("pending")
  note      String?
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  userId    String
  user      User     @relation(fields: [userId], references: [id])

  @@index([userId])
  @@index([date])
}
```

### Product + Order (Marketplace)

```prisma
model Product {
  id          String   @id @default(cuid())
  title       String
  description String
  price       Int
  imageUrl    String?
  status      String   @default("available")
  createdAt   DateTime @default(now())
  updatedAt   DateTime @updatedAt

  sellerId    String
  seller      User     @relation(fields: [sellerId], references: [id])
  orders      Order[]

  @@index([sellerId])
  @@index([status])
}

model Order {
  id        String   @id @default(cuid())
  status    String   @default("pending")
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  buyerId   String
  buyer     User      @relation(fields: [buyerId], references: [id])
  productId String
  product   Product   @relation(fields: [productId], references: [id])

  @@index([buyerId])
  @@index([productId])
}
```

## Migration Commands

```bash
# Apply schema changes to DB
npx prisma db push

# View data in browser
npx prisma studio

# Reset DB (deletes all data)
npx prisma db push --force-reset
```

## Rules

- Always use `@@index` on foreign key fields
- Use `onDelete: Cascade` for child records that shouldn't exist without parent
- Store prices as integers (cents), not floats
- Use `String` for status fields with known values, not enums (SQLite doesn't support enums)
- Add `.gitignore`: `*.db` and `*.db-journal`
