# Web Fetch — Visit URLs Directly

> This command is part of the VibeHarness framework.

**Core principle: When a URL is given, visit it directly. Don't guess what's on the page.**

Non-developers often share reference sites, competitor pages, or documentation links. This skill lets you fetch and analyze those pages directly.

## When to Fetch

### During Planning
- Non-developer shares a reference site ("make it like this")
- Competitor or similar service analysis
- Checking a specific API documentation page

### During Development
- Reading API docs at a specific URL
- Checking a library's official page for usage examples
- Verifying deployment or service status pages

### During Communication
- Non-developer asks "what does this site do?"
- Summarizing a page's content for planning discussions

## How to Fetch

Use the `WebFetch` MCP tool:
1. Extract the URL from the non-developer's message
2. Call `WebFetch` with the URL
3. Analyze the returned content
4. Present findings appropriate to the context

## What to Extract

| Scenario | Focus On |
|----------|----------|
| Reference site ("like this") | Layout, features, navigation, visual style, UX patterns |
| API documentation | Endpoints, auth, request/response format, rate limits |
| Content page | Key information, summaries, actionable items |
| Competitor analysis | Feature set, pricing model, user flow |

## Presenting Results

**For planning docs (`docs/biz/`):**
- "The reference site has these main features: ..."
- "Their user flow goes: landing → signup → dashboard → ..."
- "Key design patterns: sidebar navigation, card-based layout"

**For technical docs (`docs/ai-dev/`):**
- API endpoint details, auth methods
- Technology stack observations (if detectable)

**For non-developers (direct response):**
- Simple language, no technical jargon
- Focus on what the site does, not how it's built
- "This site lets users do X, Y, Z. The main screen shows..."

## Limitations

- **Login-required pages**: Can't access content behind authentication
- **JavaScript-heavy SPAs**: May get only initial HTML, not dynamic content
- **Blocked access**: Some sites block automated requests

When a page can't be fetched, tell the non-developer simply:
"I couldn't access that page directly. Could you take a screenshot and share it with me instead?"

## vs Web Research

| | Web Research | Web Fetch |
|---|---|---|
| Input | Question or topic | Specific URL |
| Tool | `WebSearch` | `WebFetch` |
| Purpose | Find information | Read a known page |

$ARGUMENTS
