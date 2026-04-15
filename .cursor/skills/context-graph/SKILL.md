# Context Graph — Smart Document Loading

Read `graph.json` to find and load only the documents relevant to the current task.

## When to Use

- Starting a new task or feature
- Unsure which reference docs or skills to read
- Resuming work from a previous session

## Process

1. Read `graph.json` at the project root
2. Match the task to `queryHints` keys or node `tags`/`entities`
3. Get the relevant node IDs and follow `edges` for dependencies
4. Read only the matched documents via their `path`

See `docs/skills/context-graph.md` for the full shared skill with step-by-step instructions, queryHints mapping table, and examples.
