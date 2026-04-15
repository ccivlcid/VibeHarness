# UI Design - Clean MVP Design

Use when the user asks for a cleaner, prettier, or more polished interface.

## Preconditions

- Check `docs/biz/` for screen flow first
- Update `Progress.md` after UI work is complete

## Principles

1. Keep it simple — fewer elements = more professional
2. Stay consistent — unify colors, fonts, spacing
3. Build mobile first — base styles for small screens, expand with `md:` `lg:`
4. Use generous spacing — tight spacing looks cramped

## Color System

Use shadcn/ui default theme. Customize only the brand color:

```css
:root {
  --primary: 222.2 47.4% 11.2%;
  --primary-foreground: 210 40% 98%;
  --secondary: 210 40% 96.1%;
  --destructive: 0 84.2% 60.2%;
}
```

When non-developer says "change the color" → adjust `--primary`.

## Responsive Breakpoints

| Prefix | Width | Target |
|--------|-------|--------|
| (none) | 0px+ | Mobile |
| `sm:` | 640px+ | Small tablet |
| `md:` | 768px+ | Tablet |
| `lg:` | 1024px+ | Desktop |
| `xl:` | 1280px+ | Large screen |

## Common UI Patterns

**Card grid:**
```tsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
  {items.map(item => <Card key={item.id}>...</Card>)}
</div>
```

**Form:**
```tsx
<form className="space-y-4 max-w-md">
  <div className="space-y-2">
    <Label htmlFor="email">Email</Label>
    <Input id="email" type="email" />
  </div>
  <Button type="submit" className="w-full">Submit</Button>
</form>
```

**Empty state:**
```tsx
<div className="flex flex-col items-center justify-center py-16 text-center">
  <p className="text-muted-foreground text-lg">No items yet</p>
  <Button className="mt-4">Add your first item</Button>
</div>
```

**Loading:**
```tsx
<div className="flex items-center justify-center py-8">
  <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary" />
</div>
```

## Defaults

- Prefer shadcn/ui for common patterns
- Always include empty, loading, and error states
- Check mobile layout before calling UI work done

## Common Requests

- "Make it prettier" → improve spacing, hierarchy, components, and colors
- "It looks too plain" → add gradients, hover states, icons
- "Change the color" → adjust the primary color variable
- "Text is too small" → increase type scale and contrast
