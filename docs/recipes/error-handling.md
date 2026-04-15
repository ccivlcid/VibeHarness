# Error Handling — Middleware & UI

Consistent error handling across API routes and UI components.

## API Error Helper

```typescript
// src/lib/api-error.ts
import { NextResponse } from "next/server";

export function apiError(message: string, status: number = 500) {
  return NextResponse.json({ error: message }, { status });
}

export function badRequest(message: string) {
  return apiError(message, 400);
}

export function unauthorized() {
  return apiError("Unauthorized", 401);
}

export function forbidden() {
  return apiError("Forbidden", 403);
}

export function notFound(resource: string = "Resource") {
  return apiError(`${resource} not found`, 404);
}
```

Usage in API routes:
```typescript
import { notFound, badRequest, forbidden } from "@/lib/api-error";

export async function GET(_req: NextRequest, { params }: Params) {
  const { id } = await params;
  const post = await prisma.post.findUnique({ where: { id } });

  if (!post) return notFound("Post");
  if (post.authorId !== session.userId) return forbidden();

  return NextResponse.json({ data: post });
}
```

## API Route Wrapper (Try-Catch)

```typescript
// src/lib/api-handler.ts
import { NextRequest, NextResponse } from "next/server";

type Handler = (req: NextRequest, context?: unknown) => Promise<NextResponse>;

export function withErrorHandler(handler: Handler): Handler {
  return async (req, context) => {
    try {
      return await handler(req, context);
    } catch (error) {
      console.error("[API Error]", error);
      return NextResponse.json(
        { error: "Something went wrong" },
        { status: 500 }
      );
    }
  };
}
```

Usage:
```typescript
export const GET = withErrorHandler(async (req) => {
  const posts = await prisma.post.findMany();
  return NextResponse.json({ data: posts });
});
```

## Global Error Page

```tsx
// src/app/error.tsx
"use client";

import { Button } from "@/components/ui/button";

export default function ErrorPage({
  error,
  reset,
}: {
  error: Error;
  reset: () => void;
}) {
  return (
    <div className="flex min-h-screen items-center justify-center p-4">
      <div className="text-center space-y-4">
        <h2 className="text-xl font-semibold">Something went wrong</h2>
        <p className="text-gray-500">Please try again.</p>
        <Button onClick={reset}>Try again</Button>
      </div>
    </div>
  );
}
```

## 404 Page

```tsx
// src/app/not-found.tsx
import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function NotFoundPage() {
  return (
    <div className="flex min-h-screen items-center justify-center p-4">
      <div className="text-center space-y-4">
        <h2 className="text-4xl font-bold">404</h2>
        <p className="text-gray-500">Page not found.</p>
        <Button asChild>
          <Link href="/">Go home</Link>
        </Button>
      </div>
    </div>
  );
}
```

## Loading State

```tsx
// src/app/loading.tsx
export default function Loading() {
  return (
    <div className="flex items-center justify-center p-8">
      <div className="h-8 w-8 animate-spin rounded-full border-4 border-gray-200 border-t-gray-900" />
    </div>
  );
}
```

## Empty State Component

```tsx
// src/components/ui/empty-state.tsx
interface EmptyStateProps {
  title: string;
  description?: string;
  action?: React.ReactNode;
}

export function EmptyState({ title, description, action }: EmptyStateProps) {
  return (
    <div className="flex flex-col items-center justify-center py-12 text-center">
      <h3 className="text-lg font-medium text-gray-900">{title}</h3>
      {description && (
        <p className="mt-1 text-sm text-gray-500">{description}</p>
      )}
      {action && <div className="mt-4">{action}</div>}
    </div>
  );
}
```

Usage:
```tsx
{posts.length === 0 ? (
  <EmptyState
    title="No posts yet"
    description="Create your first post to get started."
    action={<Button asChild><Link href="/posts/new">Create Post</Link></Button>}
  />
) : (
  <PostList posts={posts} />
)}
```

## Rules

- API errors: always return `{ error: string }`, never stack traces
- Console.error on server for debugging, generic message to client
- Every page needs: loading state, error state, empty state
- Use `withErrorHandler` wrapper to catch unexpected errors
