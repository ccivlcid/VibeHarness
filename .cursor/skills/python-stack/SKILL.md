---
name: python-stack
description: >-
  Python stacks for FastAPI, Streamlit, Gradio, LangChain, scraping
  (BeautifulSoup/Playwright), typed code and venv/requirements. Use for
  AI/RAG, data apps, API servers, automation — not for Node.js web MVPs.
  Trigger: .py, requirements.txt. Korean: 파이썬, FastAPI, Streamlit.
---

# Python — AI, 데이터, 자동화

> CLAUDE.md·프로젝트 룰을 먼저 확인한다. **Node.js 웹 전용 프로젝트**에는 적용하지 않는다.

## 프로젝트 유형별 스택

| 유형 | 스택 |
|------|------|
| AI/RAG/챗봇 | FastAPI + LangChain + ChromaDB |
| 데이터 분석 | Streamlit + Pandas + Plotly |
| API 서버 | FastAPI + SQLAlchemy |
| 자동화/스크래핑 | BeautifulSoup/Playwright |

## 초기 설정

```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

## 코드 컨벤션

- snake_case (함수, 변수), PascalCase (클래스)
- 타입 힌트 필수: `def get_user(user_id: str) -> User:`
- 환경 변수: `.env` + `python-dotenv`
- requirements.txt에 버전 명시
