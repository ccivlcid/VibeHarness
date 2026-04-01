# VibeHarness

**비개발자를 위한 바이브코딩 프레임워크** — AI가 시니어 개발자가 되어준다.

> **바이브코딩**: AI에게 "~만들어줘"라고 말하면 AI가 코드를 대신 써주는 개발 방식

아이디어만 말하면 AI가 기획, 설계, 개발, 테스트까지 전부 해주는 룰셋. Claude Code와 Cursor에서 사용 가능.

## 왜 필요한가

바이브코딩의 현실:
- AI가 생각 없이 바로 코드부터 친다
- 세션이 끝나면 다음 AI는 맥락을 모른다
- 세션마다 코드 스타일이 달라지고, 구조가 꼬이고, 쓰레기 코드가 쌓인다
- 비개발자는 이걸 판단하거나 고칠 수 없다

VibeHarness가 하는 일:
- AI를 **시니어 개발자**로 만든다
- 기획 문서를 먼저 쓰게 하고, 비개발자가 이해할 수 있는 말로 확인받는다
- 기술 결정을 **프로젝트 룰로 고정**해서 다음 세션도 같은 스택으로 개발한다
- 모든 진행 상황을 문서로 남겨 **다음 세션이 이어서 개발**할 수 있게 한다
- 말도 안 되는 아이디어에는 솔직하게 조언하고, 좋은 아이디어는 더 좋게 만들어준다

## 동작 방식

```
비개발자: "당근마켓 같은 중고거래 앱 만들어줘"
                    ↓
AI(시니어 개발자):
  1. docs/biz/ 에 기획 문서 작성
     "이런 기능들로 만들 건데 맞나요?"
                    ↓
  2. 비개발자 확인 → "ㅇㅇ 진행해"
                    ↓
  3. 기술 스택 결정 → PROJECT_RULES.md에 룰로 고정
                    ↓
  4. 설계 → 백엔드 → 프론트엔드 → 디자인 → 테스트
     ├── Progress.md        (작업 현황)
     └── docs/ai-dev/       (기술 결정 기록)
                    ↓
  (세션 종료)
                    ↓
  다음 세션 AI가 PROJECT_RULES.md + Progress.md 읽고
  → 같은 스택, 같은 구조로 이어서 개발
```

## 설치

### Claude Code

```bash
# 1. CLAUDE.md를 프로젝트 루트에 복사
cp CLAUDE.md ~/your-project/CLAUDE.md

# 2. 스킬 디렉토리 복사
cp -r claude-code/skills/* ~/.claude/skills/
```

### Cursor

```bash
# 1. CLAUDE.md를 프로젝트 루트에 복사
cp CLAUDE.md ~/your-project/CLAUDE.md

# 2. Cursor 룰 + 스킬 복사 (vibe-harness 레포 루트에서 실행)
mkdir -p ~/your-project/.cursor/rules
cp .cursor/rules/vibe-harness.mdc ~/your-project/.cursor/rules/
mkdir -p ~/your-project/.cursor/skills
cp -r .cursor/skills/* ~/your-project/.cursor/skills/
```

## 구조

```
vibe-harness/
├── CLAUDE.md                            # 단일 룰 소스 (모든 AI가 이 파일을 따름)
├── claude-code/
│   └── skills/
│       ├── vibe-harness/                # 핵심 스킬 (CLAUDE.md 참조 + 템플릿)
│       │   ├── skill.md
│       │   └── references/
│       │       ├── biz-doc.md           # 기획 문서 템플릿
│       │       └── ai-dev-doc.md        # 기술 결정 문서 템플릿
│       ├── frontend/                    # Next.js + Tailwind (웹 프로젝트용)
│       ├── database/                    # SQLite + Prisma (Node.js 프로젝트용)
│       ├── ui-design/                   # UI 디자인 패턴
│       └── deploy/                      # Vercel 배포 (개발 완료 후)
├── .cursor/
│   ├── rules/
│   │   └── vibe-harness.mdc            # Cursor 핵심 룰 (alwaysApply)
│   └── skills/                         # Cursor 에이전트 스킬 (맥락에 따라 로드)
│       ├── database-prisma-sqlite/
│       ├── deploy-vercel/
│       ├── dev-environment-setup/
│       ├── frontend-nextjs/
│       ├── python-stack/
│       ├── ui-design-mvp/
│       └── web-research/
└── examples/
    └── chat-app/                        # 전체 예시
        ├── docs/biz/                    # 기획 문서
        ├── docs/ai-dev/                 # 기술 결정 기록
        ├── PROJECT_RULES.md             # 기술 스택 룰
        └── Progress.md                  # 작업 현황
```

## AI가 생성하는 산출물

```
프로젝트/
├── docs/
│   ├── biz/              # 기획 문서 (비개발자가 읽고 판단)
│   └── ai-dev/           # 기술 기록 (다음 세션 AI가 읽고 이해)
├── PROJECT_RULES.md      # 기술 스택 룰 (다음 세션 AI가 반드시 따름)
├── Progress.md           # 작업 현황 (어디까지 했고 뭐가 남았는지)
└── src/                  # 실제 코드
```

## 8개 룰

| 룰 | 내용 |
|----|------|
| **기획 먼저** | 코드 치기 전에 `docs/biz/`에 기획 문서 작성 |
| **비개발자에게 확인** | 기능과 화면 흐름을 쉬운 말로 설명하고 승인받기 |
| **기술 결정 룰 고정** | 기술 스택을 `PROJECT_RULES.md`에 기록, 다음 세션도 같은 스택 사용 |
| **진행 상황 관리** | `Progress.md`로 현재 상태와 남은 작업 추적 |
| **시니어로서 행동** | 엄격한 코드 컨벤션, 솔직한 조언, MVP 범위 조절, 오픈소스만 사용 |
| **에러 대응** | 에러는 AI가 직접 해결, 비개발자에게 기술 용어로 설명하지 않기 |
| **실행 방법 안내** | 매번 실행 명령어와 브라우저 주소를 쉽게 안내 |
| **Git 관리** | 기능 완성 시 자동 커밋, 비개발자에게 Git 설명하지 않기 |

## 포함 스킬

### Claude Code (`claude-code/skills/` → `~/.claude/skills/`)

| 스킬 | 역할 | 적용 조건 |
|------|------|----------|
| **vibe-harness** | 핵심 프레임워크 | 항상 |
| **frontend** | Next.js + Tailwind + shadcn/ui | 웹 서비스 프로젝트 |
| **database** | SQLite + Prisma | Node.js 프로젝트 |
| **python** | FastAPI, Streamlit, LangChain 등 | AI/데이터/자동화 프로젝트 |
| **ui-design** | 깔끔한 UI 디자인 패턴 | 웹 서비스 프로젝트 |
| **setup** | 개발 환경 설정 안내 | 처음 시작할 때 |
| **deploy** | Vercel 무료 배포 | MVP 개발 완료 후 |
| **web-research** | 모르면 웹 검색 | 기획·개발·에러 조사 |

### Cursor (`.cursor/skills/`, 각 폴더의 `SKILL.md`)

| 폴더 | 내용 |
|------|------|
| **database-prisma-sqlite** | SQLite + Prisma, `db.ts` 패턴 |
| **deploy-vercel** | Vercel 배포 (완료 후에만) |
| **dev-environment-setup** | Node / Python / Git 설치 안내 |
| **frontend-nextjs** | Next.js + Tailwind + shadcn/ui |
| **python-stack** | FastAPI·Streamlit·LangChain 등 |
| **ui-design-mvp** | MVP UI·반응형·비개발자 요청 대응 |
| **web-research** | 불확실할 때 검색, 추측 금지 |

핵심 동작 룰은 **`.cursor/rules/vibe-harness.mdc`** (항상 적용)만 유지한다.

## 사용 예시

그냥 원하는 걸 말하면 된다:

```
당근마켓 같은 중고거래 앱 만들어줘
```
```
우리 카페 예약 시스템 만들어줘
```
```
포트폴리오 웹사이트 만들어줘
```
```
AI 챗봇 만들어줘
```
```
매출 데이터 분석해주는 대시보드 만들어줘
```

AI가 시니어 개발자로서 기획부터 개발까지 전부 해준다.

## 예시

### 채팅앱 (웹 서비스 — Next.js)

[`examples/chat-app/`](examples/chat-app/) — "채팅앱 만들어줘"

- [`docs/biz/chat-app-plan.md`](examples/chat-app/docs/biz/chat-app-plan.md) — 기획 문서
- [`docs/ai-dev/`](examples/chat-app/docs/ai-dev/) — 기술 결정 기록
- [`PROJECT_RULES.md`](examples/chat-app/PROJECT_RULES.md) — 기술 스택 룰
- [`Progress.md`](examples/chat-app/Progress.md) — 작업 현황

### AI 챗봇 (Python — LangChain + Gradio)

[`examples/ai-chatbot/`](examples/ai-chatbot/) — "AI 챗봇 만들어줘"

- [`docs/biz/ai-chatbot-plan.md`](examples/ai-chatbot/docs/biz/ai-chatbot-plan.md) — 기획 문서
- [`docs/ai-dev/`](examples/ai-chatbot/docs/ai-dev/) — 기술 결정 기록
- [`PROJECT_RULES.md`](examples/ai-chatbot/PROJECT_RULES.md) — 기술 스택 룰
- [`Progress.md`](examples/ai-chatbot/Progress.md) — 작업 현황

> 예시는 문서 산출물만 포함한다. 실제 코드는 VibeHarness를 설치하고 프롬프트를 입력하면 AI가 생성한다.

## 라이선스

MIT
