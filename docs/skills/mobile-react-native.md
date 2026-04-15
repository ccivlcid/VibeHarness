# Mobile — React Native + Expo

Use for mobile app projects built with React Native and Expo.

## When to Use

- New mobile MVP
- `.tsx` or `.ts` mobile UI work
- `app.json` or `expo` config
- Screen, navigation, and native component work

## Preconditions

- Verify the stack matches `PROJECT_RULES.md`
- Check `docs/biz/` for screen flow before building
- Record architecture decisions in `docs/ai-dev/`

## Setup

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

## Structure

```text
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

## Patterns

- One component = one role. Split if over 150 lines
- Use React Native core components first (`View`, `Text`, `Pressable`, `FlatList`)
- Define props with TypeScript interfaces
- State management: useState first, Zustand if complex
- **HTTP requests: use built-in `fetch` only. Do NOT install Axios**
- Navigation: use Expo Router (file-based routing)
- Storage: use `@react-native-async-storage/async-storage` for local data

## NativeWind Patterns

```tsx
// Responsive layout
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

## Common Components

```bash
# Install common dependencies
npx expo install @react-native-async-storage/async-storage
npx expo install expo-image-picker    # Camera/gallery
npx expo install expo-secure-store    # Secure token storage
npx expo install react-native-safe-area-context
```

## Running the App

```bash
# Start dev server
npx expo start

# Test on phone: install "Expo Go" app, scan QR code
# Test on simulator:
#   iOS:  press "i" (requires Xcode on Mac)
#   Android: press "a" (requires Android Studio)
```

## Build Order

1. Root layout + navigation structure
2. Feature screens (one at a time)
3. Data connection (API calls)
4. Empty, loading, and error states
5. Test on Expo Go (phone) and simulator
6. ESLint pass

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
| `window.alert()` | `Alert.alert()` |

## Security Notes

- Store tokens with `expo-secure-store`, not `AsyncStorage`
- Validate all input server-side (same as web)
- Use HTTPS for all API calls
- Never hardcode API keys — use `expo-constants` + `.env`
