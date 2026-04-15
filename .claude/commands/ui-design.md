# UI Design — Clean MVP Design

> This command is part of the VibeHarness framework.
> Check `docs/biz/` for screen flow before designing. Update `Progress.md` after UI completion.

Design guide for making non-developer MVPs look professional.

## Design Principles

1. **Keep it simple**: Fewer elements = more professional. Only show what's necessary
2. **Be consistent**: Unify colors, fonts, spacing. Using shadcn/ui default theme handles this
3. **Mobile first**: Build for small screens first, expand to larger with breakpoints
4. **Generous whitespace**: Tight spacing looks cramped. Use padding and gap generously

## Color System

Use shadcn/ui default theme, customize only the brand color:

```css
/* globals.css */
@layer base {
  :root {
    --primary: 222.2 47.4% 11.2%;      /* Main color */
    --primary-foreground: 210 40% 98%;
    --secondary: 210 40% 96.1%;
    --accent: 210 40% 96.1%;
    --destructive: 0 84.2% 60.2%;       /* Error/delete */
  }
  .dark {
    --primary: 210 40% 98%;
    --primary-foreground: 222.2 47.4% 11.2%;
  }
}
```

When non-developer says "make it blue" — just change --primary.

## Common Layout

Nav + Content + Footer:
```tsx
<div className="min-h-screen flex flex-col">
  <nav className="border-b px-4 py-3 flex items-center justify-between">
    <h1 className="text-lg font-bold">{App Name}</h1>
    <div className="flex gap-2">{Nav buttons}</div>
  </nav>
  <main className="flex-1 container mx-auto px-4 py-8">
    {Content}
  </main>
  <footer className="border-t px-4 py-4 text-center text-sm text-muted-foreground">
    {Footer}
  </footer>
</div>
```

## Common UI Patterns

### Card List
```tsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
  {items.map(item => (
    <Card key={item.id} className="hover:shadow-lg transition-shadow">
      <CardHeader>
        <CardTitle>{item.title}</CardTitle>
        <CardDescription>{item.description}</CardDescription>
      </CardHeader>
      <CardContent>{item.content}</CardContent>
      <CardFooter>
        <Button>View Details</Button>
      </CardFooter>
    </Card>
  ))}
</div>
```

### Form
```tsx
<form className="space-y-4 max-w-md">
  <div className="space-y-2">
    <Label htmlFor="email">Email</Label>
    <Input id="email" type="email" placeholder="Enter your email" />
  </div>
  <div className="space-y-2">
    <Label htmlFor="password">Password</Label>
    <Input id="password" type="password" />
  </div>
  <Button type="submit" className="w-full">Log In</Button>
</form>
```

### Empty State
```tsx
<div className="flex flex-col items-center justify-center py-16 text-center">
  <p className="text-muted-foreground text-lg">No items yet</p>
  <Button className="mt-4">Add your first item</Button>
</div>
```

### Loading
```tsx
<div className="flex items-center justify-center py-8">
  <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary" />
</div>
```

## Dark Mode

Add ThemeProvider in layout.tsx:
```bash
npx shadcn@latest add theme
```

Single toggle button for dark mode switch. Add immediately when non-developer requests it.

## Responsive Breakpoints

| Prefix | Width | Target |
|--------|-------|--------|
| (none) | 0px+ | Mobile |
| `sm:` | 640px+ | Small tablet |
| `md:` | 768px+ | Tablet |
| `lg:` | 1024px+ | Desktop |
| `xl:` | 1280px+ | Large screen |

**Mobile first**: Default styles for mobile, `md:` `lg:` for larger screens.

## Responding to Non-Developer Requests

- "Make it pretty" — Replace with shadcn/ui components + clean up spacing/colors
- "It's too plain" — Add gradients, hover effects, icons
- "Change to ~ color" — Modify --primary color
- "Text is too small" — text-base → text-lg, font-medium → font-bold

$ARGUMENTS