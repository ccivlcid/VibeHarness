# Python - AI, Data, Automation

Use for AI apps, RAG systems, data tools, API servers, and automation work.

## When to Use

- `.py` files
- `requirements.txt`
- FastAPI, Streamlit, Gradio, LangChain, scraping, or automation work

## Preconditions

- Verify the stack matches `PROJECT_RULES.md`
- Record architecture decisions in `docs/ai-dev/`
- Do not apply to Node.js web-only projects

## Setup

```bash
python -m venv venv

# Mac/Linux:
source venv/bin/activate
# Windows:
venv\Scripts\activate

pip install -r requirements.txt
```

Always provide the correct activation command for the user's OS.

## Recommended Stacks

| Type | Stack |
|------|-------|
| AI/RAG/Chatbot | FastAPI + LangChain + ChromaDB |
| Data analysis | Streamlit + Pandas + Plotly |
| API server | FastAPI + SQLAlchemy |
| Automation | BeautifulSoup or Playwright |

## FastAPI Baseline

```py
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles

app = FastAPI()
app.mount("/static", StaticFiles(directory="static"), name="static")

@app.get("/api/hello")
async def hello():
    return {"message": "Hello!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
```

## SQLAlchemy Baseline

```py
from sqlalchemy import create_engine, Column, String, DateTime
from sqlalchemy.orm import declarative_base, sessionmaker
from datetime import datetime

engine = create_engine("sqlite:///dev.db")
Base = declarative_base()
SessionLocal = sessionmaker(bind=engine)

class User(Base):
    __tablename__ = "users"
    id = Column(String, primary_key=True)
    email = Column(String, unique=True, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow)

Base.metadata.create_all(engine)
```

## Environment Variables

```py
# .env
OPENAI_API_KEY=sk-...

# Load in code
from dotenv import load_dotenv
import os
load_dotenv()
api_key = os.getenv("OPENAI_API_KEY")
```

Install: `pip install python-dotenv`

## RAG Baseline

1. Load documents (PDF, text)
2. Split into chunks (~1000 chars)
3. Create embeddings (OpenAI Embeddings)
4. Store in vector DB (ChromaDB)
5. On question: retrieve relevant chunks by similarity
6. Pass question + chunks to LLM → answer

## Patterns

- `snake_case` for functions and variables
- `PascalCase` for classes
- Type hints required: `def get_user(user_id: str) -> User:`
- Use `.env` plus `python-dotenv`
- Pin versions in `requirements.txt`
- Keep files under 200 lines and functions under 30 lines

## Non-Developer Guidance

- Give copy-paste commands
- Explain what success looks like
- Avoid exposing raw errors
