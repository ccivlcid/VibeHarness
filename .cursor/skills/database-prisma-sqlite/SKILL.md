---
name: database-prisma-sqlite
description: >-
  Sets up and maintains SQLite with Prisma in Node.js/TypeScript projects:
  prisma init, singleton PrismaClient pattern, schema conventions, db push,
  gitignore for dev.db, bcrypt for passwords. Use when working with Prisma,
  schema.prisma, prisma/ folder, SQLite data layer, or db.ts in TS/JS apps.
  For Python stacks, use SQLAlchemy + SQLite instead — do not apply this skill.
---

# Database — SQLite + Prisma (Node.js / TypeScript)

VibeHarness·프로젝트 룰과 맞출 때: **Node/TypeScript 웹 앱**에서만 이 스킬을 따른다. **Python** 프로젝트는 **SQLAlchemy + SQLite**를 사용한다.

## 초기 설정

```bash
npm install prisma @prisma/client
npx prisma init --datasource-provider sqlite
```

## Prisma 클라이언트 (`src/lib/db.ts`)

```typescript
import { PrismaClient } from '@prisma/client'
const globalForPrisma = globalThis as unknown as { prisma: PrismaClient }
export const db = globalForPrisma.prisma || new PrismaClient()
if (process.env.NODE_ENV !== 'production') globalForPrisma.prisma = db
```

개발 중 핫 리로드로 인한 클라이언트 중복 생성을 막기 위한 패턴이다. 프로젝트가 `lib/`만 쓰면 경로만 맞춘다.

## 스키마 원칙

- 모든 모델에 `id` (cuid), `createdAt` 필수
- 수정 가능한 모델에 `updatedAt` 추가
- 관계는 `@relation`으로 명시
- 스키마 변경 후: `npx prisma db push`
- `dev.db`(또는 로컬 SQLite 파일)는 `.gitignore`에 추가
- 비밀번호는 반드시 **bcrypt** 해싱 후 저장

## 적용 시점

- `schema.prisma` 추가·수정, 마이그레이션·`db push`가 필요할 때
- 앱 코드에서 `PrismaClient` / 공용 `db` 모듈을 만들거나 고칠 때
- SQLite + Prisma 스택이 `PROJECT_RULES.md`에 맞는지 확인할 때
