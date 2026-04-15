# VibeHarness

**비개발자를 위한 바이브코딩 프레임워크** — AI가 시니어 개발자가 되어준다.

> **바이브코딩**: AI에게 "~만들어줘"라고 말하면 AI가 코드를 대신 써주는 개발 방식

아이디어만 말하면 AI가 기획, 설계, 개발, 테스트까지 전부 해주는 룰셋.

**지원 도구:**

- **[Claude Code](https://claude.ai/code)** — Anthropic의 AI 코딩 도구 (터미널/데스크톱 앱)
- **[Cursor](https://cursor.com)** — AI가 내장된 코드 편집기
- **[Gemini CLI](https://github.com/google-gemini/gemini-cli)** — Google의 터미널 기반 AI 코딩 도구
- **[Google Antigravity](https://antigravity.google/)** — Google의 에이전트 기반 AI IDE (`GEMINI.md` + `AGENTS.md` 지원)
- **Codex** — 터미널 기반 AI 코딩 에이전트

하나만 있으면 됩니다.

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

### URL을 참고할 때

```
비개발자: "이 사이트 참고해서 만들어줘 https://example.com"
                    ↓
AI(시니어 개발자):
  1. WebFetch로 해당 사이트 직접 방문
                    ↓
  2. 레이아웃, 기능, 화면 흐름 분석
     "이 사이트는 이런 구조예요: 메인 → 목록 → 상세"
                    ↓
  3. 분석 결과를 기획 문서(docs/biz/)에 반영
     "참고 사이트의 핵심 기능 3가지를 우리 앱에 적용할게요"
                    ↓
  4. 일반 개발 흐름으로 진행
```

## 사용법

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

## 설치

VibeHarness를 다운로드한 뒤, **내 프로젝트 폴더에 필요한 파일을 복사**하면 끝입니다.

### 1단계: VibeHarness 다운로드

[GitHub에서 ZIP 다운로드](https://github.com/ccivlcid/VibeHarness/archive/refs/heads/main.zip) 후 압축을 풀거나, 터미널에서:

```bash
git clone https://github.com/ccivlcid/VibeHarness.git
```

### 2단계: 자동 설치 (추천)

설치 스크립트를 실행하면 사용하는 도구에 맞는 파일만 자동으로 복사됩니다.

**Mac/Linux:**
```bash
bash install.sh /path/to/my-project
```

**Windows (PowerShell):**
```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 C:\path\to\my-project
```

스크립트가 도구 선택(Claude Code, Cursor, Gemini, Codex)을 물어보고, 필요한 파일만 복사합니다.

> 환경이 준비되었는지 확인하려면: `bash scripts/check-env.sh` (Mac/Linux) 또는 `powershell -File scripts/check-env.ps1` (Windows)

### 2단계 (수동): 직접 복사

아래 표에서 본인이 사용하는 도구에 맞는 파일을 **내 프로젝트 폴더에 복사**하세요.

> 파일 탐색기(윈도우)나 Finder(맥)에서 끌어다 놓기로 복사하면 됩니다.

#### Claude Code 사용자


| 복사할 파일/폴더                 | 붙여넣을 위치                     | 필수 여부                                  |
| ------------------------- | --------------------------- | -------------------------------------- |
| `CLAUDE.md`               | 내 프로젝트 최상위                  | **필수** — AI가 이 파일을 읽고 룰을 따릅니다          |
| `eslint.config.mjs`       | 내 프로젝트 최상위                  | **필수** — 코드 품질 검사 설정 (ESLint)          |
| `graph.json`              | 내 프로젝트 최상위                  | **필수** — 문서 색인 (AI가 필요한 문서만 찾음)        |
| `code-patterns.json`      | 내 프로젝트 최상위                  | **필수** — 코드 레시피 색인 (AI가 패턴을 찾음)        |
| `docs/references/` 폴더 전체  | 내 프로젝트의 `docs/references/`  | **필수** — 기획서, 프로젝트 룰 등의 템플릿            |
| `docs/skills/` 폴더 전체      | 내 프로젝트의 `docs/skills/`      | **필수** — 기술별 구현 가이드                    |
| `docs/recipes/` 폴더 전체     | 내 프로젝트의 `docs/recipes/`     | **필수** — 실전 코드 패턴 (복사해서 바로 사용)         |
| `scripts/` 폴더 전체          | 내 프로젝트의 `scripts/`          | **필수** — 품질/보안 체크, 환경 확인 스크립트          |
| `.claude/commands/` 폴더 전체 | 내 프로젝트의 `.claude/commands/` | **필수** — `/frontend`, `/python` 같은 명령어 |


복사 후 내 프로젝트 구조:

```
내 프로젝트/
├── CLAUDE.md
├── eslint.config.mjs
├── graph.json
├── code-patterns.json
├── docs/
│   ├── references/    (7개 파일)
│   ├── skills/        (10개 파일)
│   └── recipes/       (11개 파일)
├── scripts/           (5개 파일)
└── .claude/
    └── commands/      (10개 파일)
```

#### Cursor 사용자


| 복사할 파일/폴더                | 붙여넣을 위치                    | 필수 여부                       |
| ------------------------ | -------------------------- | --------------------------- |
| `.cursor/rules/` 폴더 전체   | 내 프로젝트의 `.cursor/rules/`   | **필수** — AI가 이 룰을 자동으로 읽습니다 |
| `eslint.config.mjs`       | 내 프로젝트 최상위                 | **필수** — 코드 품질 검사 설정 (ESLint) |
| `docs/references/` 폴더 전체 | 내 프로젝트의 `docs/references/` | **필수** — 기획서, 프로젝트 룰 등의 템플릿 |
| `docs/skills/` 폴더 전체     | 내 프로젝트의 `docs/skills/`     | **필수** — 기술별 구현 가이드         |
| `.cursor/skills/` 폴더 전체  | 내 프로젝트의 `.cursor/skills/`  | **필수** — 기술별 상세 가이드         |


복사 후 내 프로젝트 구조:

```
내 프로젝트/
├── eslint.config.mjs
├── docs/
│   ├── references/    (7개 파일)
│   └── skills/        (9개 파일)
└── .cursor/
    ├── rules/         (1개 파일)
    └── skills/        (8개 폴더, 선택)
```

> **참고**: CLAUDE.md는 Claude Code 전용이므로 Cursor 사용자는 복사하지 않아도 됩니다.

#### Codex 사용자


| 복사할 파일/폴더                | 붙여넣을 위치                    | 필수 여부                            |
| ------------------------ | -------------------------- | -------------------------------- |
| `AGENTS.md`              | 내 프로젝트 최상위                 | **필수** — Codex가 이 파일을 읽고 룰을 따릅니다 |
| `eslint.config.mjs`      | 내 프로젝트 최상위                 | **필수** — 코드 품질 검사 설정 (ESLint)     |
| `graph.json`             | 내 프로젝트 최상위                 | **필수** — 문서 색인 (AI가 필요한 문서만 찾음)  |
| `code-patterns.json`     | 내 프로젝트 최상위                 | **필수** — 코드 레시피 색인 (AI가 패턴을 찾음)  |
| `docs/references/` 폴더 전체 | 내 프로젝트의 `docs/references/` | **필수** — 기획서, 프로젝트 룰 등의 템플릿      |
| `docs/skills/` 폴더 전체     | 내 프로젝트의 `docs/skills/`     | **필수** — 기술별 구현 가이드              |
| `docs/recipes/` 폴더 전체    | 내 프로젝트의 `docs/recipes/`    | **필수** — 실전 코드 패턴 (복사해서 바로 사용)   |
| `scripts/` 폴더 전체         | 내 프로젝트의 `scripts/`         | **필수** — 품질/보안 체크, 환경 확인 스크립트    |


복사 후 내 프로젝트 구조:

```
내 프로젝트/
├── AGENTS.md
├── eslint.config.mjs
├── graph.json
├── code-patterns.json
├── docs/
│   ├── references/    (7개 파일)
│   ├── skills/        (8개 파일)
│   └── recipes/       (11개 파일)
└── scripts/           (7개 파일)
```


#### Gemini CLI 사용자


| 복사할 파일/폴더                | 붙여넣을 위치                    | 필수 여부                              |
| ------------------------ | -------------------------- | ---------------------------------- |
| `GEMINI.md`              | 내 프로젝트 최상위                 | **필수** — Gemini가 이 파일을 읽고 룰을 따릅니다 |
| `eslint.config.mjs`      | 내 프로젝트 최상위                 | **필수** — 코드 품질 검사 설정 (ESLint)     |
| `docs/references/` 폴더 전체 | 내 프로젝트의 `docs/references/` | **필수** — 기획서, 프로젝트 룰 등의 템플릿      |
| `docs/skills/` 폴더 전체     | 내 프로젝트의 `docs/skills/`     | **필수** — 기술별 구현 가이드              |


복사 후 내 프로젝트 구조:

```
내 프로젝트/
├── GEMINI.md
├── eslint.config.mjs
└── docs/
    ├── references/    (7개 파일)
    └── skills/        (8개 파일)
```

#### Google Antigravity 사용자

Antigravity는 `GEMINI.md`(최우선)와 `AGENTS.md`를 모두 읽고, `.agent/skills/`에서 스킬을 자동 감지합니다.


| 복사할 파일/폴더                | 붙여넣을 위치                    | 필수 여부                                    |
| ------------------------ | -------------------------- | ---------------------------------------- |
| `GEMINI.md`              | 내 프로젝트 최상위                 | **필수** — Antigravity가 최우선으로 읽는 룰 파일     |
| `eslint.config.mjs`      | 내 프로젝트 최상위                 | **필수** — 코드 품질 검사 설정 (ESLint)           |
| `.agent/skills/` 폴더 전체   | 내 프로젝트의 `.agent/skills/`   | **필수** — 기술별 상세 가이드 (에이전트 자동 감지)       |
| `docs/references/` 폴더 전체 | 내 프로젝트의 `docs/references/` | **필수** — 기획서, 프로젝트 룰 등의 템플릿             |
| `docs/skills/` 폴더 전체     | 내 프로젝트의 `docs/skills/`     | **필수** — 기술별 구현 가이드                     |


복사 후 내 프로젝트 구조:

```
내 프로젝트/
├── GEMINI.md
├── eslint.config.mjs
├── .agent/
│   └── skills/        (8개 폴더)
└── docs/
    ├── references/    (7개 파일)
    └── skills/        (8개 파일)
```

#### 전부 다 쓰고 싶다면 (Claude Code + Cursor + Gemini/Antigravity + Codex)

VibeHarness 폴더에서 아래 파일/폴더를 **전부** 내 프로젝트에 복사하세요:

```
CLAUDE.md, AGENTS.md, GEMINI.md, eslint.config.mjs, docs/, .claude/, .cursor/, .agent/
```

> `examples/`, `README.md`, `LICENSE`, `.git/` 폴더는 복사하지 않아도 됩니다.

## AI가 만들어주는 문서들

VibeHarness를 설치하고 프로젝트를 시작하면, AI가 이런 문서들을 자동으로 만들어줍니다:

```
내 프로젝트/
├── docs/
│   ├── biz/              # 기획 문서 — 어떤 기능을 만드는지, 화면은 어떻게 되는지
│   └── ai-dev/           # 기술 기록 — 다음 세션 AI가 읽고 이해하는 용도
├── PROJECT_RULES.md      # 기술 스택 룰 — 다음 세션 AI가 같은 기술로 개발하게
├── Progress.md           # 작업 현황 — 어디까지 했고 뭐가 남았는지
└── src/                  # 실제 코드
```

이 문서들 덕분에 **세션이 바뀌어도 AI가 이어서 개발**할 수 있습니다.

## 9개 룰

AI가 따르는 규칙입니다. 비개발자가 신경 쓸 필요 없이 AI가 알아서 지킵니다.


| 룰              | 내용                            |
| -------------- | ----------------------------- |
| **기획 먼저**      | 코드 치기 전에 기획 문서를 먼저 작성         |
| **비개발자에게 확인**  | 기능과 화면 흐름을 쉬운 말로 설명하고 승인받기    |
| **기술 결정 룰 고정** | 기술 스택을 기록해서 다음 세션도 같은 기술 사용   |
| **진행 상황 관리**   | 현재 상태와 남은 작업을 항상 추적           |
| **시니어로서 행동**   | 솔직한 조언, MVP 범위 조절, 오픈소스만 사용   |
| **에러 대응**      | 에러는 AI가 직접 해결, 기술 용어로 설명하지 않기 |
| **실행 방법 안내**   | 매번 실행 명령어와 브라우저 주소를 쉽게 안내     |
| **Git 관리**     | 기능 완성 시 자동 저장                 |
| **시큐어 코딩**    | 입력 검증, XSS/SQL Injection 방지, 시크릿 관리 자동 적용 |


## 예시 프로젝트

### 채팅앱 (웹 서비스 — Next.js)

`[examples/chat-app/](examples/chat-app/)` — "채팅앱 만들어줘"라고 했을 때 AI가 만드는 문서 예시

- [기획 문서](examples/chat-app/docs/biz/chat-app-plan.md) — 어떤 기능을 만들 건지
- [기술 결정 기록](examples/chat-app/docs/ai-dev/) — 왜 이 기술을 골랐는지
- [기술 스택 룰](examples/chat-app/PROJECT_RULES.md) — 다음 세션 AI가 따를 룰
- [작업 현황](examples/chat-app/Progress.md) — 어디까지 했는지

### AI 챗봇 (Python — LangChain + Gradio)

`[examples/ai-chatbot/](examples/ai-chatbot/)` — "AI 챗봇 만들어줘"라고 했을 때의 예시

- [기획 문서](examples/ai-chatbot/docs/biz/ai-chatbot-plan.md) — 어떤 기능을 만들 건지
- [기술 결정 기록](examples/ai-chatbot/docs/ai-dev/) — 왜 이 기술을 골랐는지
- [기술 스택 룰](examples/ai-chatbot/PROJECT_RULES.md) — 다음 세션 AI가 따를 룰
- [작업 현황](examples/ai-chatbot/Progress.md) — 어디까지 했는지

> 예시는 문서 산출물만 포함합니다. 실제 코드는 VibeHarness를 설치하고 AI에게 말하면 생성됩니다.

## ESLint — 코드 품질 자동 검사

VibeHarness는 `eslint.config.mjs`를 포함합니다. JavaScript/TypeScript 프로젝트에서 코드 품질을 자동으로 검사합니다.

비개발자가 신경 쓸 건 없습니다 — AI가 알아서 설정하고, 기능을 만들 때마다 검사하고, 문제가 있으면 자동으로 고칩니다.

**포함된 검사 항목:**
- 사용하지 않는 코드 감지
- 보안 위험 코드 차단 (`eval` 등)
- 일관된 코딩 스타일 강제

> TypeScript 프로젝트의 경우, AI가 `typescript-eslint`를 자동으로 추가 설치합니다.

## 포함된 AI 스킬

AI가 상황에 맞게 자동으로 사용하는 기술별 가이드입니다.


| 스킬               | 역할                              | 언제 사용되나         |
| ---------------- | ------------------------------- | --------------- |
| **frontend**     | Next.js + Tailwind + shadcn/ui  | 웹 서비스를 만들 때     |
| **database**     | SQLite + Prisma                 | 데이터 저장이 필요할 때   |
| **python**       | FastAPI, Streamlit, LangChain 등 | AI/데이터/자동화 프로젝트 |
| **ui-design**    | 깔끔한 UI 디자인 패턴                   | 화면을 꾸밀 때        |
| **setup**        | 개발 환경 설정 안내                     | 처음 시작할 때        |
| **deploy**       | Vercel 무료 배포                    | 완성 후 인터넷에 올릴 때  |
| **web-research** | 모르면 웹 검색                        | 기획·개발·에러 조사     |
| **mobile**       | React Native + Expo               | 모바일 앱을 만들 때      |
| **web-fetch**    | URL 직접 방문해서 내용 확인                | 참고 사이트·API 문서 분석 |


## 라이선스

MIT
