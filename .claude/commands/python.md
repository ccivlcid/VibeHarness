# Python — AI, Data, Automation

> This command is part of the VibeHarness framework.
> Do NOT use for Node.js web projects. Use the frontend command for web apps.
> Verify stack matches `PROJECT_RULES.md`. Record architecture decisions in `docs/ai-dev/`.

## Stack by Project Type

### AI/RAG/Chatbot
```bash
pip install fastapi uvicorn langchain openai chromadb
```

```
project/
├── app.py              # FastAPI main
├── chains/             # LangChain chain definitions
├── models/             # Data models
├── static/             # Frontend (simple HTML)
├── requirements.txt
└── .env                # API keys
```

### Data Analysis/Visualization
```bash
pip install streamlit pandas plotly
```

```
project/
├── app.py              # Streamlit main
├── data/               # Data files
├── utils/              # Analysis utilities
└── requirements.txt
```

### API Server
```bash
pip install fastapi uvicorn sqlalchemy
```

```
project/
├── app.py              # FastAPI main
├── models.py           # DB models
├── routes/             # API routes
├── database.py         # DB connection
└── requirements.txt
```

### Automation/Scraping
```bash
pip install beautifulsoup4 requests playwright
```

```
project/
├── main.py             # Main script
├── scrapers/           # Scraper modules
├── output/             # Result storage
└── requirements.txt
```

## Initial Setup

```bash
# Create virtual environment (explain to non-dev: "creating a dedicated space for this project")
python -m venv venv

# Activate virtual environment
# Mac/Linux:
source venv/bin/activate
# Windows:
venv\Scripts\activate

# Install packages
pip install -r requirements.txt
```

Always provide full copy-paste commands when guiding non-developers through virtual environment setup.

## FastAPI Basic Pattern

```python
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

## Streamlit Basic Pattern

```python
import streamlit as st
import pandas as pd

st.title("Data Dashboard")

uploaded_file = st.file_uploader("Upload a CSV file", type="csv")

if uploaded_file:
    df = pd.read_csv(uploaded_file)
    st.dataframe(df)
    st.bar_chart(df)
```

## SQLite + SQLAlchemy (Python DB)

```python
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
    name = Column(String)
    created_at = Column(DateTime, default=datetime.utcnow)

Base.metadata.create_all(engine)

def create_user(email: str, name: str):
    db = SessionLocal()
    user = User(id=str(uuid4()), email=email, name=name)
    db.add(user)
    db.commit()
    db.close()
    return user
```

## LangChain RAG Basic Pattern

```python
from langchain.document_loaders import TextLoader
from langchain.text_splitter import CharacterTextSplitter
from langchain.embeddings import OpenAIEmbeddings
from langchain.vectorstores import Chroma
from langchain.chains import RetrievalQA
from langchain.chat_models import ChatOpenAI

loader = TextLoader("data/docs.txt")
docs = loader.load()
splitter = CharacterTextSplitter(chunk_size=1000, chunk_overlap=200)
chunks = splitter.split_documents(docs)

vectorstore = Chroma.from_documents(chunks, OpenAIEmbeddings())

qa = RetrievalQA.from_chain_type(
    llm=ChatOpenAI(model="gpt-4o-mini"),
    retriever=vectorstore.as_retriever()
)

answer = qa.run("What's the key point in this document?")
```

## Environment Variables

```python
# .env file
OPENAI_API_KEY=sk-...

# Load in Python
from dotenv import load_dotenv
import os

load_dotenv()
api_key = os.getenv("OPENAI_API_KEY")
```

```bash
pip install python-dotenv
```

## Code Conventions (Python)

- Max 200 lines per file, 30 lines per function (CLAUDE.md shared rules)
- Naming: snake_case (functions, variables), PascalCase (classes)
- Type hints required: `def get_user(user_id: str) -> User:`
- Use f-strings: `f"Hello {name}"`
- Pin versions in requirements.txt: `fastapi==0.104.1`

$ARGUMENTS