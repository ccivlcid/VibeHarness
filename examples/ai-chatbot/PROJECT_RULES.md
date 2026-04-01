# Project Rules

이 파일은 AI가 자동 생성/관리한다. 다음 세션의 AI는 이 룰을 반드시 따라야 한다.

## 기술 스택
- 백엔드: Python + FastAPI — AI 라이브러리 생태계 활용
- AI/RAG: LangChain + ChromaDB — 문서 검색 + 답변 생성
- LLM: OpenAI GPT-4o-mini — 비용 대비 성능 최적
- 프론트엔드: Gradio — Python만으로 채팅 UI, 별도 프론트 불필요
- 벡터 DB: ChromaDB (파일 기반) — pip install로 사용, 별도 설정 없음

## 코딩 컨벤션
- 네이밍: snake_case (함수, 변수), PascalCase (클래스)
- 타입 힌트 필수: `def get_answer(question: str) -> str:`
- 환경 변수: .env 파일 + python-dotenv
- 패키지: requirements.txt에 버전 명시

## 프로젝트 구조
```
ai-chatbot/
├── app.py          # Gradio UI + 메인
├── rag.py          # RAG 파이프라인
├── data/           # 업로드 문서
├── chroma_db/      # 벡터 DB (자동 생성)
└── .env            # API 키
```

## 주요 결정 이력
- 2026-04-01: RAG 프레임워크를 LangChain으로 결정 — AI가 코드를 가장 잘 생성하는 라이브러리
- 2026-04-01: 프론트엔드를 Gradio로 결정 — Python만으로 UI 생성, 비개발자가 별도 프론트 관리 불필요
- 2026-04-01: 벡터 DB를 ChromaDB로 결정 — 파일 기반, 외부 서비스 가입 불필요
