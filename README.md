# VibeHarness

**비개발자를 위한 바이브코딩 프레임워크** — AI가 시니어 개발자가 되어준다.

> **바이브코딩**: AI에게 "~만들어줘"라고 말하면 AI가 코드를 대신 써주는 개발 방식

아이디어만 말하면 AI가 기획, 설계, 개발, 테스트까지 전부 해주는 룰셋.

**지원 도구:**
- **[Claude Code](https://claude.ai/code)** — Anthropic의 AI 코딩 도구 (터미널/데스크톱 앱)
- **[Cursor](https://cursor.com)** — AI가 내장된 코드 편집기

둘 중 하나만 있으면 됩니다.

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

> 아래 명령어는 터미널(Mac/Linux) 또는 Git Bash(Windows)에서 실행합니다.
> 터미널 여는 법: Mac은 `Command + Space`에서 "Terminal" 검색 / Windows는 시작 메뉴에서 "Git Bash" 검색

### Claude Code 사용자

```bash
# 1. VibeHarness 다운로드
git clone https://github.com/ccivlcid/VibeHarness.git

# 2. 새 프로젝트 폴더로 필요한 파일 복사
#    "my-project" 부분을 본인의 프로젝트 폴더 이름으로 바꾸세요

# 핵심 룰 파일 (필수)
cp VibeHarness/CLAUDE.md my-project/CLAUDE.md

# 참조 문서 (필수 — AI가 이 템플릿을 보고 문서를 만듭니다)
mkdir -p my-project/docs/references
cp VibeHarness/docs/references/* my-project/docs/references/

# 슬래시 커맨드 (선택 — /frontend, /python 같은 명령어를 쓸 수 있습니다)
mkdir -p my-project/.claude/commands
cp VibeHarness/.claude/commands/* my-project/.claude/commands/
```

### Cursor 사용자

```bash
# 1. VibeHarness 다운로드
git clone https://github.com/ccivlcid/VibeHarness.git

# 2. 새 프로젝트 폴더로 필요한 파일 복사
#    "my-project" 부분을 본인의 프로젝트 폴더 이름으로 바꾸세요

# 참조 문서 (필수 — AI가 이 템플릿을 보고 문서를 만듭니다)
mkdir -p my-project/docs/references
cp VibeHarness/docs/references/* my-project/docs/references/

# Cursor 룰 (필수 — AI가 이 룰을 따릅니다)
mkdir -p my-project/.cursor/rules
cp VibeHarness/.cursor/rules/vibe-harness.mdc my-project/.cursor/rules/

# Cursor 스킬 (선택 — 프론트엔드, 파이썬 등 기술별 가이드)
mkdir -p my-project/.cursor/skills
cp -r VibeHarness/.cursor/skills/* my-project/.cursor/skills/
```

> **참고**: Cursor는 `.cursor/rules/vibe-harness.mdc` 파일을 자동으로 읽습니다. CLAUDE.md는 Claude Code 전용이므로 Cursor 사용자는 복사하지 않아도 됩니다.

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

## 8개 룰

AI가 따르는 규칙입니다. 비개발자가 신경 쓸 필요 없이 AI가 알아서 지킵니다.

| 룰 | 내용 |
|----|------|
| **기획 먼저** | 코드 치기 전에 기획 문서를 먼저 작성 |
| **비개발자에게 확인** | 기능과 화면 흐름을 쉬운 말로 설명하고 승인받기 |
| **기술 결정 룰 고정** | 기술 스택을 기록해서 다음 세션도 같은 기술 사용 |
| **진행 상황 관리** | 현재 상태와 남은 작업을 항상 추적 |
| **시니어로서 행동** | 솔직한 조언, MVP 범위 조절, 오픈소스만 사용 |
| **에러 대응** | 에러는 AI가 직접 해결, 기술 용어로 설명하지 않기 |
| **실행 방법 안내** | 매번 실행 명령어와 브라우저 주소를 쉽게 안내 |
| **Git 관리** | 기능 완성 시 자동 저장 |

## 예시 프로젝트

### 채팅앱 (웹 서비스 — Next.js)

[`examples/chat-app/`](examples/chat-app/) — "채팅앱 만들어줘"라고 했을 때 AI가 만드는 문서 예시

- [기획 문서](examples/chat-app/docs/biz/chat-app-plan.md) — 어떤 기능을 만들 건지
- [기술 결정 기록](examples/chat-app/docs/ai-dev/) — 왜 이 기술을 골랐는지
- [기술 스택 룰](examples/chat-app/PROJECT_RULES.md) — 다음 세션 AI가 따를 룰
- [작업 현황](examples/chat-app/Progress.md) — 어디까지 했는지

### AI 챗봇 (Python — LangChain + Gradio)

[`examples/ai-chatbot/`](examples/ai-chatbot/) — "AI 챗봇 만들어줘"라고 했을 때의 예시

- [기획 문서](examples/ai-chatbot/docs/biz/ai-chatbot-plan.md) — 어떤 기능을 만들 건지
- [기술 결정 기록](examples/ai-chatbot/docs/ai-dev/) — 왜 이 기술을 골랐는지
- [기술 스택 룰](examples/ai-chatbot/PROJECT_RULES.md) — 다음 세션 AI가 따를 룰
- [작업 현황](examples/ai-chatbot/Progress.md) — 어디까지 했는지

> 예시는 문서 산출물만 포함합니다. 실제 코드는 VibeHarness를 설치하고 AI에게 말하면 생성됩니다.

## 포함된 AI 스킬

AI가 상황에 맞게 자동으로 사용하는 기술별 가이드입니다.

| 스킬 | 역할 | 언제 사용되나 |
|------|------|-------------|
| **frontend** | Next.js + Tailwind + shadcn/ui | 웹 서비스를 만들 때 |
| **database** | SQLite + Prisma | 데이터 저장이 필요할 때 |
| **python** | FastAPI, Streamlit, LangChain 등 | AI/데이터/자동화 프로젝트 |
| **ui-design** | 깔끔한 UI 디자인 패턴 | 화면을 꾸밀 때 |
| **setup** | 개발 환경 설정 안내 | 처음 시작할 때 |
| **deploy** | Vercel 무료 배포 | 완성 후 인터넷에 올릴 때 |
| **web-research** | 모르면 웹 검색 | 기획·개발·에러 조사 |

## 라이선스

MIT
