# Mobile List-Detail — FlatList + Detail Screen

Complete list→detail pattern for React Native with pull-to-refresh, loading, empty state.

## API Hook

```typescript
// hooks/use-api.ts
import { useState, useEffect, useCallback } from "react";
import { authFetch } from "@/lib/api";

export function useApiList<T>(path: string) {
  const [data, setData] = useState<T[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async () => {
    const { data: result, error: err } = await authFetch<T[]>(path);
    if (err) {
      setError(err);
    } else {
      setData(result || []);
      setError(null);
    }
    setLoading(false);
    setRefreshing(false);
  }, [path]);

  useEffect(() => {
    load();
  }, [load]);

  function refresh() {
    setRefreshing(true);
    load();
  }

  return { data, loading, refreshing, error, refresh };
}

export function useApiItem<T>(path: string) {
  const [data, setData] = useState<T | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    async function load() {
      const { data: result, error: err } = await authFetch<T>(path);
      if (err) {
        setError(err);
      } else {
        setData(result || null);
      }
      setLoading(false);
    }
    load();
  }, [path]);

  return { data, loading, error };
}
```

## List Screen

```tsx
// app/(tabs)/home/index.tsx
import { View, Text, FlatList, Pressable, ActivityIndicator } from "react-native";
import { useRouter } from "expo-router";
import { useApiList } from "@/hooks/use-api";

interface Post {
  id: string;
  title: string;
  content: string;
  createdAt: string;
  author: { name: string };
}

export default function HomeScreen() {
  const { data: posts, loading, refreshing, error, refresh } = useApiList<Post>("/api/posts");
  const router = useRouter();

  if (loading) {
    return (
      <View className="flex-1 items-center justify-center">
        <ActivityIndicator size="large" />
      </View>
    );
  }

  if (error) {
    return (
      <View className="flex-1 items-center justify-center p-4">
        <Text className="text-red-500 text-center">{error}</Text>
        <Pressable onPress={refresh} className="mt-4 bg-blue-500 px-4 py-2 rounded-lg">
          <Text className="text-white">Try again</Text>
        </Pressable>
      </View>
    );
  }

  return (
    <FlatList
      data={posts}
      keyExtractor={(item) => item.id}
      refreshing={refreshing}
      onRefresh={refresh}
      contentContainerClassName="p-4"
      ItemSeparatorComponent={() => <View className="h-3" />}
      ListEmptyComponent={
        <View className="items-center justify-center py-16">
          <Text className="text-lg font-medium text-gray-500">No posts yet</Text>
          <Text className="text-sm text-gray-400 mt-1">Pull down to refresh</Text>
        </View>
      }
      renderItem={({ item }) => (
        <Pressable
          className="bg-white rounded-xl p-4 shadow-sm active:bg-gray-50"
          onPress={() => router.push(`/home/${item.id}`)}
        >
          <Text className="text-base font-semibold text-gray-900">{item.title}</Text>
          <Text className="text-sm text-gray-500 mt-1" numberOfLines={2}>
            {item.content}
          </Text>
          <View className="flex-row justify-between mt-3">
            <Text className="text-xs text-gray-400">{item.author.name}</Text>
            <Text className="text-xs text-gray-400">
              {new Date(item.createdAt).toLocaleDateString()}
            </Text>
          </View>
        </Pressable>
      )}
    />
  );
}
```

## Detail Screen

```tsx
// app/(tabs)/home/[id].tsx
import { View, Text, ScrollView, ActivityIndicator, Pressable, Alert } from "react-native";
import { useLocalSearchParams, useRouter, Stack } from "expo-router";
import { useApiItem } from "@/hooks/use-api";
import { useAuth } from "@/contexts/auth-context";
import { authFetch } from "@/lib/api";

interface Post {
  id: string;
  title: string;
  content: string;
  createdAt: string;
  authorId: string;
  author: { id: string; name: string };
}

export default function DetailScreen() {
  const { id } = useLocalSearchParams<{ id: string }>();
  const { data: post, loading, error } = useApiItem<Post>(`/api/posts/${id}`);
  const { user } = useAuth();
  const router = useRouter();

  const isAuthor = user?.id === post?.authorId;

  async function handleDelete() {
    Alert.alert("Delete", "Are you sure?", [
      { text: "Cancel", style: "cancel" },
      {
        text: "Delete",
        style: "destructive",
        onPress: async () => {
          await authFetch(`/api/posts/${id}`, { method: "DELETE" });
          router.back();
        },
      },
    ]);
  }

  if (loading) {
    return (
      <View className="flex-1 items-center justify-center">
        <ActivityIndicator size="large" />
      </View>
    );
  }

  if (error || !post) {
    return (
      <View className="flex-1 items-center justify-center p-4">
        <Text className="text-red-500">{error || "Post not found"}</Text>
      </View>
    );
  }

  return (
    <>
      <Stack.Screen
        options={{
          title: post.title,
          headerRight: isAuthor
            ? () => (
                <Pressable onPress={handleDelete}>
                  <Text className="text-red-500">Delete</Text>
                </Pressable>
              )
            : undefined,
        }}
      />
      <ScrollView className="flex-1 bg-white" contentContainerClassName="p-4">
        <Text className="text-2xl font-bold text-gray-900">{post.title}</Text>
        <View className="flex-row items-center mt-2 mb-4">
          <Text className="text-sm text-gray-500">{post.author.name}</Text>
          <Text className="text-sm text-gray-300 mx-2">|</Text>
          <Text className="text-sm text-gray-500">
            {new Date(post.createdAt).toLocaleDateString()}
          </Text>
        </View>
        <Text className="text-base text-gray-700 leading-6">{post.content}</Text>
      </ScrollView>
    </>
  );
}
```

## Create Screen (FAB → Form)

```tsx
// components/fab.tsx
import { Pressable, Text } from "react-native";
import { useRouter } from "expo-router";

export function FAB() {
  const router = useRouter();

  return (
    <Pressable
      className="absolute bottom-6 right-6 w-14 h-14 bg-blue-500 rounded-full items-center justify-center shadow-lg"
      onPress={() => router.push("/modal")}
    >
      <Text className="text-white text-2xl font-light">+</Text>
    </Pressable>
  );
}
```

## Pattern Summary

- `useApiList` hook: loading, error, empty, pull-to-refresh built in
- `useApiItem` hook: single item fetch with loading/error
- FlatList with `ListEmptyComponent` for empty state
- `ActivityIndicator` for loading state
- `Alert.alert` for delete confirmation (native dialog)
- `Stack.Screen options` for dynamic header with actions
- `active:bg-gray-50` on Pressable for touch feedback
- `numberOfLines` for text truncation in list cards
