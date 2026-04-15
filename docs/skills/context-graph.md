# Context Graph — Smart Document Loading

Use `graph.json` to find and load only the documents relevant to the current task, instead of reading everything.

## When to Use

- Starting a new task or feature
- Unsure which reference docs or skills to read
- Resuming work from a previous session
- Any time you would otherwise read multiple docs to find the right one

## How It Works

1. Read `graph.json` at the project root
2. Match the current task to `queryHints` keys or node `tags`/`entities`
3. Identify the relevant node IDs
4. Follow `edges` to find related documents (dependencies, prerequisites)
5. Read only the matched documents via their `path` field

## Step-by-Step

### Step 1: Identify Task Category

Map the user's request to one or more `queryHints` keys:

| User Intent | queryHints Key |
|-------------|---------------|
| New project, planning | `planning` |
| Web app, React, Next.js | `frontend` |
| Python, AI, FastAPI | `backend_python` |
| Database, API routes | `backend_node` |
| Auth, input validation, secrets | `security` |
| Verify, test, build check | `testing` |
| Publish, deploy, go live | `deployment` |
| Install Node, Python, Git | `setup` |
| Look up API, check docs | `research` |
| Make it prettier, UI work | `ui_design` |

### Step 2: Get Document List

Use `queryHints[key]` to get the list of relevant node IDs.

### Step 3: Follow Edges

Check `edges` for nodes that:
- `depends_on` your target nodes (must also read)
- `related` to your target nodes (read if relevant)
- `precedes` your target nodes (read if setup needed)

### Step 4: Read Documents

Read only the files at each node's `path`. Skip nodes with `importanceScore` below 0.6 unless directly needed.

## Example

User says: "Build me a chat app"

1. Task category: `planning` + `frontend` + `backend_node`
2. queryHints gives: `ref_biz_doc`, `ref_ai_dev_doc`, `ref_progress`, `ref_project_rules`, `skill_frontend`, `skill_ui_design`, `skill_database`, `ref_code_conventions`, `eslint_config`, `ref_secure_coding`
3. Edges add: `ref_testing` (related to code_conventions), `skill_deploy` (related to frontend)
4. Read those 12 files. Skip the other 12+.

Result: ~50% of documents skipped, context window saved.

## Rules

- Always read `graph.json` before bulk-reading reference docs
- Never load all documents "just in case"
- Trust `importanceScore` to prioritize when too many nodes match
- If a task doesn't match any queryHints, fall back to reading `tags` and `entities` on each node
- Update `graph.json` when adding new documents to the project
