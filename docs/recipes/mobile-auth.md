# Mobile Auth — Expo SecureStore + Token

Complete mobile auth flow: signup, login, token storage, auth context, protected screens.

## Dependencies

```bash
npx expo install expo-secure-store
```

## Auth Context

```tsx
// contexts/auth-context.tsx
import { createContext, useContext, useEffect, useState } from "react";
import * as SecureStore from "expo-secure-store";
import { useRouter, useSegments } from "expo-router";

interface User {
  id: string;
  email: string;
  name: string | null;
}

interface AuthContextType {
  user: User | null;
  loading: boolean;
  login: (email: string, password: string) => Promise<string | null>;
  signup: (email: string, password: string, name: string) => Promise<string | null>;
  logout: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | null>(null);

const API_URL = process.env.EXPO_PUBLIC_API_URL || "http://localhost:3000";

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);
  const router = useRouter();
  const segments = useSegments();

  // Check stored token on mount
  useEffect(() => {
    async function checkAuth() {
      const token = await SecureStore.getItemAsync("auth-token");
      if (token) {
        const res = await fetch(`${API_URL}/api/auth/me`, {
          headers: { Authorization: `Bearer ${token}` },
        });
        if (res.ok) {
          const data = await res.json();
          setUser(data.user);
        } else {
          await SecureStore.deleteItemAsync("auth-token");
        }
      }
      setLoading(false);
    }
    checkAuth();
  }, []);

  // Redirect based on auth state
  useEffect(() => {
    if (loading) return;
    const inAuthGroup = segments[0] === "(auth)";

    if (!user && !inAuthGroup) {
      router.replace("/(auth)/login");
    } else if (user && inAuthGroup) {
      router.replace("/(tabs)/home");
    }
  }, [user, segments, loading]);

  async function login(email: string, password: string): Promise<string | null> {
    const res = await fetch(`${API_URL}/api/auth/login`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ email, password }),
    });

    const data = await res.json();
    if (!res.ok) return data.error;

    await SecureStore.setItemAsync("auth-token", data.token);
    setUser(data.user);
    return null;
  }

  async function signup(email: string, password: string, name: string): Promise<string | null> {
    const res = await fetch(`${API_URL}/api/auth/signup`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ email, password, name }),
    });

    const data = await res.json();
    if (!res.ok) return data.error;

    await SecureStore.setItemAsync("auth-token", data.token);
    setUser(data.user);
    return null;
  }

  async function logout() {
    await SecureStore.deleteItemAsync("auth-token");
    setUser(null);
  }

  return (
    <AuthContext.Provider value={{ user, loading, login, signup, logout }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error("useAuth must be inside AuthProvider");
  return ctx;
}
```

## Root Layout with AuthProvider

```tsx
// app/_layout.tsx
import { Slot } from "expo-router";
import { AuthProvider } from "@/contexts/auth-context";

export default function RootLayout() {
  return (
    <AuthProvider>
      <Slot />
    </AuthProvider>
  );
}
```

## Login Screen

```tsx
// app/(auth)/login.tsx
import { useState } from "react";
import { View, Text, TextInput, Pressable, ActivityIndicator } from "react-native";
import { Link } from "expo-router";
import { useAuth } from "@/contexts/auth-context";

export default function LoginScreen() {
  const { login } = useAuth();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleLogin() {
    setError("");
    setLoading(true);
    const err = await login(email, password);
    if (err) setError(err);
    setLoading(false);
  }

  return (
    <View className="flex-1 justify-center px-6 bg-white">
      <Text className="text-2xl font-bold text-center mb-8">Log in</Text>

      <TextInput
        className="border border-gray-300 rounded-lg px-4 py-3 mb-3"
        placeholder="Email"
        value={email}
        onChangeText={setEmail}
        keyboardType="email-address"
        autoCapitalize="none"
      />

      <TextInput
        className="border border-gray-300 rounded-lg px-4 py-3 mb-3"
        placeholder="Password"
        value={password}
        onChangeText={setPassword}
        secureTextEntry
      />

      {error ? <Text className="text-red-500 text-sm mb-3">{error}</Text> : null}

      <Pressable
        className="bg-blue-500 rounded-lg py-3 items-center"
        onPress={handleLogin}
        disabled={loading}
      >
        {loading ? (
          <ActivityIndicator color="white" />
        ) : (
          <Text className="text-white font-semibold text-base">Log in</Text>
        )}
      </Pressable>

      <Link href="/(auth)/signup" className="text-center mt-4">
        <Text className="text-blue-500">Don't have an account? Sign up</Text>
      </Link>
    </View>
  );
}
```

## Signup Screen

```tsx
// app/(auth)/signup.tsx
import { useState } from "react";
import { View, Text, TextInput, Pressable, ActivityIndicator } from "react-native";
import { Link } from "expo-router";
import { useAuth } from "@/contexts/auth-context";

export default function SignupScreen() {
  const { signup } = useAuth();
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSignup() {
    setError("");
    setLoading(true);
    const err = await signup(email, password, name);
    if (err) setError(err);
    setLoading(false);
  }

  return (
    <View className="flex-1 justify-center px-6 bg-white">
      <Text className="text-2xl font-bold text-center mb-8">Sign up</Text>

      <TextInput
        className="border border-gray-300 rounded-lg px-4 py-3 mb-3"
        placeholder="Name"
        value={name}
        onChangeText={setName}
      />

      <TextInput
        className="border border-gray-300 rounded-lg px-4 py-3 mb-3"
        placeholder="Email"
        value={email}
        onChangeText={setEmail}
        keyboardType="email-address"
        autoCapitalize="none"
      />

      <TextInput
        className="border border-gray-300 rounded-lg px-4 py-3 mb-3"
        placeholder="Password (8+ characters)"
        value={password}
        onChangeText={setPassword}
        secureTextEntry
      />

      {error ? <Text className="text-red-500 text-sm mb-3">{error}</Text> : null}

      <Pressable
        className="bg-blue-500 rounded-lg py-3 items-center"
        onPress={handleSignup}
        disabled={loading}
      >
        {loading ? (
          <ActivityIndicator color="white" />
        ) : (
          <Text className="text-white font-semibold text-base">Sign up</Text>
        )}
      </Pressable>

      <Link href="/(auth)/login" className="text-center mt-4">
        <Text className="text-blue-500">Already have an account? Log in</Text>
      </Link>
    </View>
  );
}
```

## Authenticated API Helper

```typescript
// lib/api.ts
import * as SecureStore from "expo-secure-store";

const API_URL = process.env.EXPO_PUBLIC_API_URL || "http://localhost:3000";

export async function authFetch<T>(
  path: string,
  options?: RequestInit
): Promise<{ data?: T; error?: string }> {
  const token = await SecureStore.getItemAsync("auth-token");

  const res = await fetch(`${API_URL}${path}`, {
    headers: {
      "Content-Type": "application/json",
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
    },
    ...options,
  });

  const json = await res.json();
  if (!res.ok) return { error: json.error || "Something went wrong" };
  return { data: json.data };
}
```

## Security

- Tokens stored in `expo-secure-store` (encrypted keychain/keystore)
- Never use `AsyncStorage` for tokens
- API_URL in env, not hardcoded
- Auto-redirect on 401 via auth context
