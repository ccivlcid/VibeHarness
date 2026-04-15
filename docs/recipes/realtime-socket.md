# Realtime — Socket.io Integration

Socket.io integration with Next.js for chat and live features.

## Dependencies

```bash
npm install socket.io socket.io-client
```

## Server Setup

```typescript
// src/lib/socket-server.ts
import { Server as SocketServer } from "socket.io";
import type { Server as HTTPServer } from "http";

let io: SocketServer | null = null;

export function getSocketServer(httpServer: HTTPServer): SocketServer {
  if (!io) {
    io = new SocketServer(httpServer, {
      cors: {
        origin: process.env.NEXT_PUBLIC_APP_URL || "http://localhost:3000",
        methods: ["GET", "POST"],
      },
    });

    io.on("connection", (socket) => {
      console.log("Client connected:", socket.id);

      // Join a room
      socket.on("join-room", (roomId: string) => {
        socket.join(roomId);
        console.log(`${socket.id} joined room ${roomId}`);
      });

      // Leave a room
      socket.on("leave-room", (roomId: string) => {
        socket.leave(roomId);
      });

      // Send message to room
      socket.on("send-message", (data: {
        roomId: string;
        content: string;
        senderId: string;
        senderName: string;
      }) => {
        io?.to(data.roomId).emit("new-message", {
          id: crypto.randomUUID(),
          content: data.content,
          senderId: data.senderId,
          senderName: data.senderName,
          createdAt: new Date().toISOString(),
        });
      });

      // Typing indicator
      socket.on("typing", (data: { roomId: string; userName: string }) => {
        socket.to(data.roomId).emit("user-typing", data.userName);
      });

      socket.on("disconnect", () => {
        console.log("Client disconnected:", socket.id);
      });
    });
  }

  return io;
}
```

## Custom Server (server.ts)

```typescript
// server.ts
import { createServer } from "http";
import next from "next";
import { getSocketServer } from "./src/lib/socket-server";

const dev = process.env.NODE_ENV !== "production";
const app = next({ dev });
const handle = app.getRequestHandler();

app.prepare().then(() => {
  const httpServer = createServer((req, res) => {
    handle(req, res);
  });

  getSocketServer(httpServer);

  const port = process.env.PORT || 3000;
  httpServer.listen(port, () => {
    console.log(`Server running on http://localhost:${port}`);
  });
});
```

Update `package.json`:
```json
{
  "scripts": {
    "dev": "tsx server.ts",
    "build": "next build",
    "start": "NODE_ENV=production tsx server.ts"
  }
}
```

Install tsx: `npm install -D tsx`

## Client Hook

```typescript
// src/hooks/use-socket.ts
"use client";

import { useEffect, useRef, useState } from "react";
import { io, Socket } from "socket.io-client";

export function useSocket() {
  const socketRef = useRef<Socket | null>(null);
  const [connected, setConnected] = useState(false);

  useEffect(() => {
    const socket = io({
      path: "/socket.io",
    });

    socket.on("connect", () => setConnected(true));
    socket.on("disconnect", () => setConnected(false));

    socketRef.current = socket;

    return () => {
      socket.disconnect();
    };
  }, []);

  return { socket: socketRef.current, connected };
}
```

## Chat Room Hook

```typescript
// src/hooks/use-chat.ts
"use client";

import { useEffect, useState, useCallback } from "react";
import { useSocket } from "./use-socket";

interface Message {
  id: string;
  content: string;
  senderId: string;
  senderName: string;
  createdAt: string;
}

export function useChat(roomId: string) {
  const { socket, connected } = useSocket();
  const [messages, setMessages] = useState<Message[]>([]);
  const [typingUser, setTypingUser] = useState<string | null>(null);

  useEffect(() => {
    if (!socket || !connected) return;

    socket.emit("join-room", roomId);

    socket.on("new-message", (message: Message) => {
      setMessages((prev) => [...prev, message]);
    });

    socket.on("user-typing", (userName: string) => {
      setTypingUser(userName);
      setTimeout(() => setTypingUser(null), 2000);
    });

    return () => {
      socket.emit("leave-room", roomId);
      socket.off("new-message");
      socket.off("user-typing");
    };
  }, [socket, connected, roomId]);

  const sendMessage = useCallback(
    (content: string, senderId: string, senderName: string) => {
      socket?.emit("send-message", { roomId, content, senderId, senderName });
    },
    [socket, roomId]
  );

  const sendTyping = useCallback(
    (userName: string) => {
      socket?.emit("typing", { roomId, userName });
    },
    [socket, roomId]
  );

  return { messages, sendMessage, sendTyping, typingUser, connected };
}
```

## Chat UI Component

```tsx
// src/components/chat/chat-room.tsx
"use client";

import { useState, useRef, useEffect } from "react";
import { useChat } from "@/hooks/use-chat";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";

interface ChatRoomProps {
  roomId: string;
  userId: string;
  userName: string;
}

export function ChatRoom({ roomId, userId, userName }: ChatRoomProps) {
  const { messages, sendMessage, sendTyping, typingUser, connected } =
    useChat(roomId);
  const [input, setInput] = useState("");
  const bottomRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    bottomRef.current?.scrollIntoView({ behavior: "smooth" });
  }, [messages]);

  function handleSend() {
    if (!input.trim()) return;
    sendMessage(input.trim(), userId, userName);
    setInput("");
  }

  return (
    <div className="flex h-full flex-col">
      {/* Connection status */}
      {!connected && (
        <div className="bg-yellow-50 px-3 py-1 text-sm text-yellow-700">
          Reconnecting...
        </div>
      )}

      {/* Messages */}
      <div className="flex-1 overflow-y-auto p-4 space-y-3">
        {messages.map((msg) => (
          <div
            key={msg.id}
            className={
              msg.senderId === userId ? "text-right" : "text-left"
            }
          >
            <span className="text-xs text-gray-400">{msg.senderName}</span>
            <div
              className={`inline-block rounded-lg px-3 py-2 text-sm ${
                msg.senderId === userId
                  ? "bg-blue-500 text-white"
                  : "bg-gray-100"
              }`}
            >
              {msg.content}
            </div>
          </div>
        ))}
        {typingUser && (
          <p className="text-sm text-gray-400">{typingUser} is typing...</p>
        )}
        <div ref={bottomRef} />
      </div>

      {/* Input */}
      <div className="border-t p-3 flex gap-2">
        <Input
          value={input}
          onChange={(e) => {
            setInput(e.target.value);
            sendTyping(userName);
          }}
          onKeyDown={(e) => e.key === "Enter" && handleSend()}
          placeholder="Type a message..."
        />
        <Button onClick={handleSend} disabled={!connected}>
          Send
        </Button>
      </div>
    </div>
  );
}
```

## Save Messages to DB

```typescript
// In socket server, after receiving send-message:
socket.on("send-message", async (data) => {
  // Save to DB
  const message = await prisma.message.create({
    data: {
      content: data.content,
      senderId: data.senderId,
      roomId: data.roomId,
    },
  });

  // Broadcast to room
  io?.to(data.roomId).emit("new-message", {
    ...message,
    senderName: data.senderName,
  });
});
```

## Load History on Join

```typescript
// API route to get room messages
// GET /api/rooms/[roomId]/messages
export async function GET(_req: NextRequest, { params }: Params) {
  const { roomId } = await params;
  const messages = await prisma.message.findMany({
    where: { roomId },
    orderBy: { createdAt: "asc" },
    take: 100,
    include: { sender: { select: { id: true, name: true } } },
  });

  return NextResponse.json({ data: messages });
}
```
