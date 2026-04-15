# REST API — CRUD Pattern

Complete CRUD API routes for Next.js App Router + Prisma.

## Type Definition

```typescript
// src/types/index.ts
export interface CreatePostInput {
  title: string;
  content: string;
}

export interface UpdatePostInput {
  title?: string;
  content?: string;
}

export interface ApiResponse<T = unknown> {
  data?: T;
  error?: string;
}
```

## List + Create (Collection Route)

```typescript
// src/app/api/posts/route.ts
import { NextRequest, NextResponse } from "next/server";
import { prisma } from "@/lib/db";
import { requireAuth } from "@/lib/auth";

// GET /api/posts — list all posts
export async function GET(req: NextRequest) {
  const { searchParams } = new URL(req.url);
  const page = Number(searchParams.get("page") || "1");
  const limit = Number(searchParams.get("limit") || "20");
  const skip = (page - 1) * limit;

  const [posts, total] = await Promise.all([
    prisma.post.findMany({
      skip,
      take: limit,
      orderBy: { createdAt: "desc" },
      include: { author: { select: { id: true, name: true, email: true } } },
    }),
    prisma.post.count(),
  ]);

  return NextResponse.json({
    data: posts,
    pagination: { page, limit, total, pages: Math.ceil(total / limit) },
  });
}

// POST /api/posts — create a post
export async function POST(req: NextRequest) {
  const { session, error } = await requireAuth();
  if (error) return error;

  const { title, content } = await req.json();

  if (!title || !content) {
    return NextResponse.json(
      { error: "Title and content are required" },
      { status: 400 }
    );
  }

  if (title.length > 200) {
    return NextResponse.json(
      { error: "Title must be under 200 characters" },
      { status: 400 }
    );
  }

  const post = await prisma.post.create({
    data: {
      title,
      content,
      authorId: session.userId,
    },
  });

  return NextResponse.json({ data: post }, { status: 201 });
}
```

## Read + Update + Delete (Item Route)

```typescript
// src/app/api/posts/[id]/route.ts
import { NextRequest, NextResponse } from "next/server";
import { prisma } from "@/lib/db";
import { requireAuth } from "@/lib/auth";

interface Params {
  params: Promise<{ id: string }>;
}

// GET /api/posts/:id — get single post
export async function GET(_req: NextRequest, { params }: Params) {
  const { id } = await params;
  const post = await prisma.post.findUnique({
    where: { id },
    include: { author: { select: { id: true, name: true, email: true } } },
  });

  if (!post) {
    return NextResponse.json({ error: "Post not found" }, { status: 404 });
  }

  return NextResponse.json({ data: post });
}

// PATCH /api/posts/:id — update post
export async function PATCH(req: NextRequest, { params }: Params) {
  const { session, error } = await requireAuth();
  if (error) return error;

  const { id } = await params;
  const post = await prisma.post.findUnique({ where: { id } });

  if (!post) {
    return NextResponse.json({ error: "Post not found" }, { status: 404 });
  }

  if (post.authorId !== session.userId) {
    return NextResponse.json({ error: "Forbidden" }, { status: 403 });
  }

  const { title, content } = await req.json();
  const updated = await prisma.post.update({
    where: { id },
    data: {
      ...(title !== undefined && { title }),
      ...(content !== undefined && { content }),
    },
  });

  return NextResponse.json({ data: updated });
}

// DELETE /api/posts/:id — delete post
export async function DELETE(_req: NextRequest, { params }: Params) {
  const { session, error } = await requireAuth();
  if (error) return error;

  const { id } = await params;
  const post = await prisma.post.findUnique({ where: { id } });

  if (!post) {
    return NextResponse.json({ error: "Post not found" }, { status: 404 });
  }

  if (post.authorId !== session.userId) {
    return NextResponse.json({ error: "Forbidden" }, { status: 403 });
  }

  await prisma.post.delete({ where: { id } });

  return NextResponse.json({ data: { deleted: true } });
}
```

## Client-Side Fetch Helper

```typescript
// src/lib/api-client.ts
export async function api<T>(
  path: string,
  options?: RequestInit
): Promise<{ data?: T; error?: string }> {
  const res = await fetch(path, {
    headers: { "Content-Type": "application/json" },
    ...options,
  });

  const json = await res.json();

  if (!res.ok) {
    return { error: json.error || "Something went wrong" };
  }

  return { data: json.data };
}

// Usage:
// const { data, error } = await api<Post[]>("/api/posts");
// const { data, error } = await api<Post>("/api/posts", {
//   method: "POST",
//   body: JSON.stringify({ title, content }),
// });
```

## Patterns Applied

- Pagination with page/limit query params
- Auth check before write operations (POST/PATCH/DELETE)
- Ownership check before update/delete (authorId === userId)
- Input validation with length limits
- Consistent response shape: `{ data }` or `{ error }`
- 404 for missing resources, 403 for unauthorized access
- Include related data (author) in read queries
