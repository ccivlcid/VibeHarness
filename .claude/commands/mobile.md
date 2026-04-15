# Mobile — React Native + Expo

> This command is part of the VibeHarness framework.
> Verify stack matches `PROJECT_RULES.md`. Record architecture decisions in `docs/ai-dev/`.

Mobile stack for building non-developer MVPs as native apps. Mobile app projects only.

## Tech Stack

- **React Native**: Cross-platform native apps (iOS + Android)
- **Expo**: Managed workflow — no Xcode/Android Studio setup needed
- **Expo Router**: File-based navigation (like Next.js App Router)
- **TypeScript**: Type safety
- **NativeWind**: Tailwind CSS for React Native

## Initial Setup

```bash
npx create-expo-app@latest my-app --template blank-typescript
cd my-app
npx expo install expo-router expo-linking expo-constants
npx expo install nativewind tailwindcss
```

Configure NativeWind (`tailwind.config.js`):
```javascript
module.exports = {
  content: ['./app/**/*.{ts,tsx}', './components/**/*.{ts,tsx}'],
  presets: [require('nativewind/preset')],
  theme: { extend: {} },
  plugins: [],
};
```

Add to `babel.config.js`:
```javascript
module.exports = function (api) {
  api.cache(true);
  return {
    presets: [
      ['babel-preset-expo', { jsxImportSource: 'nativewind' }],
      'nativewind/babel',
    ],
  };
};
```

## Directory Structure

```
app/
├── _layout.tsx           # Root layout (navigation)
├── index.tsx             # Home screen
├── (tabs)/
│   ├── _layout.tsx       # Tab navigator
│   ├── home.tsx
│   └── profile.tsx
├── (auth)/
│   ├── login.tsx
│   └── signup.tsx
└── [id].tsx              # Dynamic route
components/
├── ui/                   # Reusable UI components
└── {feature}/            # Feature-specific components
lib/
├── api.ts                # API client (fetch)
└── storage.ts            # AsyncStorage helpers
types/
└── index.ts              # Shared types
```

## Component Principles

- One component = one role. Split if over 150 lines
- Use React Native core components first (`View`, `Text`, `Pressable`, `FlatList`)
- Define props with TypeScript interfaces
- State management: useState/useReducer first, Zustand if complex
- **HTTP requests: use built-in `fetch` only. Do NOT install Axios**
- Navigation: Expo Router (file-based)

## NativeWind Patterns

```tsx
// Layout
<View className="flex-1 px-4">
  <Text className="text-2xl font-bold text-gray-900 dark:text-white">
    Title
  </Text>
</View>

// Card
<View className="bg-white dark:bg-gray-800 rounded-xl p-4 shadow-sm">
  <Text className="text-lg font-semibold">{title}</Text>
  <Text className="text-gray-500 mt-1">{description}</Text>
</View>

// List
<FlatList
  data={items}
  keyExtractor={(item) => item.id}
  renderItem={({ item }) => <ItemCard item={item} />}
  contentContainerClassName="gap-3 p-4"
/>
```

## Common Dependencies

```bash
npx expo install @react-native-async-storage/async-storage
npx expo install expo-image-picker
npx expo install expo-secure-store
npx expo install react-native-safe-area-context
```

## Running the App

```bash
npx expo start
# Phone: install "Expo Go" app, scan QR code
# iOS simulator: press "i" (Mac + Xcode only)
# Android emulator: press "a" (Android Studio)
```

## Key Differences from Web

| Web (Next.js) | Mobile (React Native) |
|---------------|----------------------|
| `<div>` | `<View>` |
| `<p>`, `<span>` | `<Text>` |
| `<button>` | `<Pressable>` |
| `<img>` | `<Image>` from expo-image |
| `<input>` | `<TextInput>` |
| CSS / Tailwind | NativeWind (Tailwind subset) |
| `localStorage` | `AsyncStorage` |
| `next/link` | Expo Router `<Link>` |

## Building Screens

1. Create `app/{path}.tsx`
2. Build in order: layout -> components -> data connection
3. Test on Expo Go (scan QR with phone)
4. Handle empty, loading, error states

## Security Notes

- Store tokens with `expo-secure-store`, not `AsyncStorage`
- Validate all input server-side
- Use HTTPS for all API calls
- Never hardcode API keys — use `expo-constants` + `.env`

## Communicating with Non-Developers

- "Expo Go 앱을 폰에 설치하고 QR코드를 스캔하면 바로 확인할 수 있어요"
- Don't describe code — explain what features work on the phone

$ARGUMENTS