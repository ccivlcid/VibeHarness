---
name: ui-design-mvp
description: >-
  Clean MVP UI with shadcn/ui + Tailwind: simplicity, consistency, mobile-first,
  spacing. Use when the user asks for prettier UI, dark mode, responsive layout,
  or visual polish on TSX/CSS work. Korean: 예쁘게, 디자인, 다크모드, 모바일.
---

# UI Design — 깔끔한 MVP 디자인

> CLAUDE.md·프로젝트 룰을 먼저 확인한다.

## 원칙

1. **심플하게**: 요소가 적을수록 전문적. 꼭 필요한 것만
2. **일관되게**: 색상, 폰트, 간격 통일. shadcn/ui 기본 테마 활용
3. **모바일 먼저**: 작은 화면부터, `md:` `lg:`로 확장
4. **여백 충분히**: padding과 gap 넉넉히

## 비개발자 요청 대응

- "예쁘게 해줘" → shadcn/ui 컴포넌트 + 여백/색상 정리
- "너무 밋밋해" → 그라데이션, 호버 효과, 아이콘 추가
- "~색으로 바꿔" → --primary 색상 변경
- "글씨가 작아" → text-base → text-lg
