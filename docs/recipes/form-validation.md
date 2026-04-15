# Form — Input Validation Pattern

Client + server validation using React Hook Form + Zod + shadcn/ui.

## Dependencies

```bash
npm install react-hook-form @hookform/resolvers zod
npx shadcn@latest add form input label toast
```

## Zod Schema (Shared)

```typescript
// src/lib/validations/post.ts
import { z } from "zod";

export const createPostSchema = z.object({
  title: z
    .string()
    .min(1, "Title is required")
    .max(200, "Title must be under 200 characters"),
  content: z
    .string()
    .min(1, "Content is required")
    .max(10000, "Content is too long"),
});

export const updatePostSchema = createPostSchema.partial();

export type CreatePostInput = z.infer<typeof createPostSchema>;
export type UpdatePostInput = z.infer<typeof updatePostSchema>;
```

## Server-Side Validation

```typescript
// In API route
import { createPostSchema } from "@/lib/validations/post";

export async function POST(req: NextRequest) {
  const body = await req.json();
  const parsed = createPostSchema.safeParse(body);

  if (!parsed.success) {
    return NextResponse.json(
      { error: parsed.error.issues[0].message },
      { status: 400 }
    );
  }

  const { title, content } = parsed.data;
  // ... create post with validated data
}
```

## Form Component

```tsx
// src/components/posts/post-form.tsx
"use client";

import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useRouter } from "next/navigation";
import { createPostSchema, type CreatePostInput } from "@/lib/validations/post";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { useToast } from "@/hooks/use-toast";

export function PostForm() {
  const router = useRouter();
  const { toast } = useToast();

  const {
    register,
    handleSubmit,
    formState: { errors, isSubmitting },
  } = useForm<CreatePostInput>({
    resolver: zodResolver(createPostSchema),
  });

  async function onSubmit(data: CreatePostInput) {
    const res = await fetch("/api/posts", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });

    if (!res.ok) {
      const { error } = await res.json();
      toast({ title: "Error", description: error, variant: "destructive" });
      return;
    }

    toast({ title: "Post created" });
    router.push("/posts");
    router.refresh();
  }

  return (
    <form onSubmit={handleSubmit(onSubmit)} className="space-y-4 max-w-lg">
      <div className="space-y-2">
        <Label htmlFor="title">Title</Label>
        <Input id="title" {...register("title")} placeholder="Post title" />
        {errors.title && (
          <p className="text-sm text-red-500">{errors.title.message}</p>
        )}
      </div>

      <div className="space-y-2">
        <Label htmlFor="content">Content</Label>
        <textarea
          id="content"
          {...register("content")}
          placeholder="Write your post..."
          className="w-full min-h-32 rounded-md border px-3 py-2 text-sm"
        />
        {errors.content && (
          <p className="text-sm text-red-500">{errors.content.message}</p>
        )}
      </div>

      <Button type="submit" disabled={isSubmitting}>
        {isSubmitting ? "Creating..." : "Create Post"}
      </Button>
    </form>
  );
}
```

## Edit Form (Pre-filled)

```tsx
// src/components/posts/post-edit-form.tsx
"use client";

import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { updatePostSchema, type UpdatePostInput } from "@/lib/validations/post";

interface PostEditFormProps {
  post: { id: string; title: string; content: string };
}

export function PostEditForm({ post }: PostEditFormProps) {
  const {
    register,
    handleSubmit,
    formState: { errors, isSubmitting },
  } = useForm<UpdatePostInput>({
    resolver: zodResolver(updatePostSchema),
    defaultValues: { title: post.title, content: post.content },
  });

  async function onSubmit(data: UpdatePostInput) {
    await fetch(`/api/posts/${post.id}`, {
      method: "PATCH",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    // handle success/error...
  }

  return (
    <form onSubmit={handleSubmit(onSubmit)} className="space-y-4 max-w-lg">
      {/* Same fields as PostForm with register + errors */}
    </form>
  );
}
```

## Pattern Summary

- Zod schema = single source of truth (shared by client + server)
- Client: React Hook Form + zodResolver for instant feedback
- Server: `safeParse()` in API route for security
- Error display: per-field messages from Zod
- Loading state: `isSubmitting` disables button
- Success: toast + redirect + refresh
