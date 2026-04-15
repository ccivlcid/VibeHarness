# Context Graph — Smart Document Loading

Read `graph.json` to find and load only the documents relevant to the current task.

## Usage

Use this before starting any task that requires reading reference docs or skills.

## Process

1. Read `graph.json` at the project root
2. Match the task to `queryHints` keys or node `tags`/`entities`
3. Get the relevant node IDs and follow `edges` for dependencies
4. Read only the matched documents via their `path`

See `docs/skills/context-graph.md` for the full shared skill with step-by-step instructions, queryHints mapping table, and examples.
