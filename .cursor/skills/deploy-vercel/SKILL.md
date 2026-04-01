---
name: deploy-vercel
description: >-
  Deploys Next.js/web MVPs to Vercel (build check, env vars, vercel CLI).
  Use only after P0 features are done and tests pass — never during active
  development. Trigger when the user wants to go live, asks to put the app
  online, or confirms after "ready to publish?" Korean: 배포, Vercel, 인터넷에 올리기.
---

# Deploy — Vercel 무료 배포

> CLAUDE.md·프로젝트 룰을 먼저 확인한다.
> **개발 완료 후에만 사용.** 개발 중 배포 언급은 하지 않는다.

## 배포 전 체크리스트

1. `npm run build` 에러 없이 통과
2. 환경 변수에 `localhost` URL 없는지 확인
3. `.env.local` 값들을 Vercel 대시보드에 설정

## 배포 방법

```bash
npm i -g vercel
vercel login
vercel
```

## 비개발자 안내

배포 완료 시:

- "여기 주소로 들어가면 볼 수 있어요: https://xxx.vercel.app"
- "휴대폰에서도 같은 주소로 볼 수 있어요"
