# AI Chatbot — LangChain + RAG

Python FastAPI + LangChain RAG chatbot with Gradio UI.

## Dependencies

```bash
pip install fastapi uvicorn langchain langchain-openai chromadb gradio python-dotenv
```

## Project Structure

```
ai-chatbot/
├── app.py              # FastAPI + Gradio server
├── rag.py              # RAG chain setup
├── ingest.py           # Document ingestion
├── .env                # API keys
├── requirements.txt
└── docs/               # Documents to embed
```

## Environment

```bash
# .env
OPENAI_API_KEY=sk-your-key-here
```

## Document Ingestion

```python
# ingest.py
from langchain_community.document_loaders import DirectoryLoader, TextLoader
from langchain.text_splitter import RecursiveCharacterTextSplitter
from langchain_openai import OpenAIEmbeddings
from langchain_community.vectorstores import Chroma
from dotenv import load_dotenv

load_dotenv()


def ingest_documents(docs_dir: str = "./docs", db_dir: str = "./chroma_db"):
    loader = DirectoryLoader(docs_dir, glob="**/*.txt", loader_cls=TextLoader)
    documents = loader.load()

    splitter = RecursiveCharacterTextSplitter(
        chunk_size=1000,
        chunk_overlap=200,
    )
    chunks = splitter.split_documents(documents)

    embeddings = OpenAIEmbeddings()
    vectorstore = Chroma.from_documents(
        documents=chunks,
        embedding=embeddings,
        persist_directory=db_dir,
    )

    print(f"Ingested {len(chunks)} chunks from {len(documents)} documents")
    return vectorstore


if __name__ == "__main__":
    ingest_documents()
```

## RAG Chain

```python
# rag.py
from langchain_openai import ChatOpenAI, OpenAIEmbeddings
from langchain_community.vectorstores import Chroma
from langchain.chains import ConversationalRetrievalChain
from langchain.memory import ConversationBufferWindowMemory
from dotenv import load_dotenv

load_dotenv()


def create_chain(db_dir: str = "./chroma_db"):
    embeddings = OpenAIEmbeddings()
    vectorstore = Chroma(
        persist_directory=db_dir,
        embedding_function=embeddings,
    )

    llm = ChatOpenAI(
        model="gpt-4o-mini",
        temperature=0.7,
        max_tokens=1000,
    )

    memory = ConversationBufferWindowMemory(
        memory_key="chat_history",
        return_messages=True,
        output_key="answer",
        k=10,
    )

    chain = ConversationalRetrievalChain.from_llm(
        llm=llm,
        retriever=vectorstore.as_retriever(search_kwargs={"k": 3}),
        memory=memory,
        return_source_documents=True,
    )

    return chain


chain = create_chain()


def ask(question: str) -> str:
    result = chain.invoke({"question": question})
    answer = result["answer"]

    sources = result.get("source_documents", [])
    if sources:
        source_names = set(doc.metadata.get("source", "unknown") for doc in sources)
        answer += f"\n\nSources: {', '.join(source_names)}"

    return answer
```

## FastAPI Server

```python
# app.py
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from rag import ask
import gradio as gr
import uvicorn
from dotenv import load_dotenv

load_dotenv()

# --- FastAPI ---
api = FastAPI()

api.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],
    allow_methods=["POST"],
    allow_headers=["*"],
)


class ChatRequest(BaseModel):
    question: str


class ChatResponse(BaseModel):
    answer: str


@api.post("/api/chat", response_model=ChatResponse)
async def chat(req: ChatRequest):
    if not req.question.strip():
        return ChatResponse(answer="Please enter a question.")

    answer = ask(req.question)
    return ChatResponse(answer=answer)


# --- Gradio UI ---
def gradio_chat(message: str, history: list) -> str:
    return ask(message)


gradio_app = gr.ChatInterface(
    fn=gradio_chat,
    title="AI Chatbot",
    description="Ask questions about your documents.",
)

app = gr.mount_gradio_app(api, gradio_app, path="/")

if __name__ == "__main__":
    uvicorn.run("app:app", host="0.0.0.0", port=8000, reload=True)
```

## Running

```bash
# 1. Add documents to ./docs/ folder

# 2. Ingest documents
python ingest.py

# 3. Start server
python app.py

# 4. Open browser
#    Gradio UI: http://localhost:8000
#    API: POST http://localhost:8000/api/chat
```

## API Usage (from Next.js frontend)

```typescript
async function askAI(question: string): Promise<string> {
  const res = await fetch("http://localhost:8000/api/chat", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ question }),
  });
  const data = await res.json();
  return data.answer;
}
```

## Security Notes

- OPENAI_API_KEY in `.env`, never in code
- CORS restricted to frontend origin
- Input validated with Pydantic
- Rate limiting recommended for production (use `slowapi`)
