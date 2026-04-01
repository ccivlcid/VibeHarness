# Project Rules

이 파일은 AI가 자동 생성/관리한다. 다음 세션의 AI는 이 룰을 반드시 따라야 한다.

## 기술 스택
- 프론트엔드: Next.js 14 + TypeScript — 페이지 라우팅과 서버 기능을 한 프로젝트에서 처리
- 실시간 통신: Socket.io — 메시지 즉시 전달, 자동 재연결 내장
- DB: SQLite + Prisma — 파일 기반, 별도 설치/가입 불필요
- 인증: iron-session + bcrypt — 외부 서비스 없이 자체 구현
- 스타일링: Tailwind CSS + shadcn/ui — 깔끔한 UI 빠르게 구성
- 배포: 미정 (MVP 완성 후 Vercel 예정)

## 코딩 컨벤션
- 컴포넌트: PascalCase (ChatRoom.tsx)
- 함수/변수: camelCase
- API 라우트: src/app/api/ 하위에 REST 패턴
- 타입: src/types/에 공유 타입 정의
- DB 클라이언트: src/lib/db.ts에서 싱글톤으로 관리

## 프로젝트 구조
```
src/
├── app/          # 페이지 + API
├── components/   # UI 컴포넌트
├── lib/          # DB, Socket 등 유틸리티
└── types/        # 타입 정의
```

## 주요 결정 이력
- 2026-04-01: DB를 SQLite + Prisma로 결정 — 비개발자가 외부 서비스 가입 없이 바로 사용 가능
- 2026-04-01: 실시간 통신을 Socket.io로 결정 — 방(room) 개념 내장, 자동 재연결
- 2026-04-01: 인증을 iron-session + bcrypt로 결정 — 외부 인증 서비스 의존 제거
