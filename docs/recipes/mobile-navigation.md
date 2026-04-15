# Mobile Navigation — Expo Router Tab + Stack

Complete navigation setup with Expo Router: tabs, stacks, auth groups, modals.

## Route Structure

```
app/
├── _layout.tsx              # Root layout (AuthProvider + font loading)
├── (auth)/
│   ├── _layout.tsx          # Stack for auth screens
│   ├── login.tsx
│   └── signup.tsx
├── (tabs)/
│   ├── _layout.tsx          # Tab navigator
│   ├── home/
│   │   ├── _layout.tsx      # Stack inside Home tab
│   │   ├── index.tsx        # Home list
│   │   └── [id].tsx         # Detail screen
│   ├── search.tsx
│   └── profile.tsx
└── modal.tsx                # Modal screen
```

## Root Layout

```tsx
// app/_layout.tsx
import { Stack } from "expo-router";
import { AuthProvider } from "@/contexts/auth-context";
import { SafeAreaProvider } from "react-native-safe-area-context";

export default function RootLayout() {
  return (
    <SafeAreaProvider>
      <AuthProvider>
        <Stack screenOptions={{ headerShown: false }}>
          <Stack.Screen name="(auth)" />
          <Stack.Screen name="(tabs)" />
          <Stack.Screen
            name="modal"
            options={{ presentation: "modal", headerShown: true }}
          />
        </Stack>
      </AuthProvider>
    </SafeAreaProvider>
  );
}
```

## Auth Stack

```tsx
// app/(auth)/_layout.tsx
import { Stack } from "expo-router";

export default function AuthLayout() {
  return (
    <Stack screenOptions={{ headerShown: false }}>
      <Stack.Screen name="login" />
      <Stack.Screen name="signup" />
    </Stack>
  );
}
```

## Tab Navigator

```tsx
// app/(tabs)/_layout.tsx
import { Tabs } from "expo-router";
import { View, Text } from "react-native";

function TabIcon({ name, focused }: { name: string; focused: boolean }) {
  return (
    <View className="items-center">
      <Text className={focused ? "text-blue-500 text-xs font-semibold" : "text-gray-400 text-xs"}>
        {name}
      </Text>
    </View>
  );
}

export default function TabLayout() {
  return (
    <Tabs
      screenOptions={{
        headerShown: true,
        tabBarStyle: { paddingBottom: 8, paddingTop: 8, height: 60 },
      }}
    >
      <Tabs.Screen
        name="home"
        options={{
          title: "Home",
          headerShown: false,
          tabBarIcon: ({ focused }) => <TabIcon name="Home" focused={focused} />,
        }}
      />
      <Tabs.Screen
        name="search"
        options={{
          title: "Search",
          tabBarIcon: ({ focused }) => <TabIcon name="Search" focused={focused} />,
        }}
      />
      <Tabs.Screen
        name="profile"
        options={{
          title: "Profile",
          tabBarIcon: ({ focused }) => <TabIcon name="Profile" focused={focused} />,
        }}
      />
    </Tabs>
  );
}
```

## Stack Inside Tab (Nested Navigation)

```tsx
// app/(tabs)/home/_layout.tsx
import { Stack } from "expo-router";

export default function HomeLayout() {
  return (
    <Stack>
      <Stack.Screen name="index" options={{ title: "Home" }} />
      <Stack.Screen name="[id]" options={{ title: "Detail" }} />
    </Stack>
  );
}
```

## Navigation Patterns

```tsx
// Programmatic navigation
import { useRouter } from "expo-router";

function MyComponent() {
  const router = useRouter();

  return (
    <>
      {/* Push to detail */}
      <Pressable onPress={() => router.push(`/home/${item.id}`)}>
        <Text>View detail</Text>
      </Pressable>

      {/* Go back */}
      <Pressable onPress={() => router.back()}>
        <Text>Go back</Text>
      </Pressable>

      {/* Replace (no back button) */}
      <Pressable onPress={() => router.replace("/(tabs)/home")}>
        <Text>Go home</Text>
      </Pressable>

      {/* Open modal */}
      <Pressable onPress={() => router.push("/modal")}>
        <Text>Open modal</Text>
      </Pressable>
    </>
  );
}
```

```tsx
// Link component
import { Link } from "expo-router";

<Link href="/home/123">
  <Text>View item</Text>
</Link>
```

## Dynamic Route Params

```tsx
// app/(tabs)/home/[id].tsx
import { useLocalSearchParams } from "expo-router";
import { View, Text } from "react-native";

export default function DetailScreen() {
  const { id } = useLocalSearchParams<{ id: string }>();

  return (
    <View className="flex-1 p-4">
      <Text className="text-xl font-bold">Item {id}</Text>
    </View>
  );
}
```

## Header Customization

```tsx
// In any screen
import { Stack } from "expo-router";

export default function Screen() {
  return (
    <>
      <Stack.Screen
        options={{
          title: "Custom Title",
          headerRight: () => (
            <Pressable onPress={handleAction}>
              <Text className="text-blue-500">Edit</Text>
            </Pressable>
          ),
        }}
      />
      {/* screen content */}
    </>
  );
}
```

## Pattern Summary

- `(auth)` group: unauthenticated screens, no tabs
- `(tabs)` group: main app with bottom tab bar
- Nested stacks inside tabs for list→detail flows
- `modal.tsx` at root for full-screen modals
- Auth context redirects between groups automatically
