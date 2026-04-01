---
name: frontend-nextjs
description: >-
  Next.js App Router + TypeScript + Tailwind + shadcn/ui setup, folder layout,
  and patterns (component size, mobile-first, Zustand when needed). Use for
  web app/service projects using Next.js — not for Python-only stacks.
  Trigger: .tsx/.ts, next.config, new web UI. Korean: Next.js, 프론트, shadcn.
---

# Frontend — Next.js + Tailwind + shadcn/ui

> CLAUDE.md·프로젝트 룰을 먼저 확인한다. **웹 서비스/앱** 전용. Python-only 프로젝트에는 적용하지 않는다.

## 프로젝트 초기 설정

```bash
npx create-next-app@latest my-app --typescript --tailwind --eslint --app --src-dir
cd my-app
npx shadcn@latest init
npx shadcn@latest add button card input dialog toast
```

## 디렉토리 구조

```
src/
├── app/              # 페이지 + API 라우트
├── components/
│   ├── ui/           # shadcn/ui (자동 생성)
│   └── {feature}/    # 기능별 컴포넌트
├── lib/              # 유틸리티
└── types/            # 공유 타입
```

## 핵심 패턴

- 한 컴포넌트 150줄 이하. 넘으면 분리
- shadcn/ui 컴포넌트를 먼저 찾고, 없으면 직접 만들기
- 모바일 퍼스트: 기본 스타일은 모바일, `md:` `lg:`로 확장
- 상태 관리: useState 우선, 복잡하면 Zustand
