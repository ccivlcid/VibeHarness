# Web Fetch — Visit URLs Directly

Use when a specific URL is given and you need to see the page content.

## When to Fetch

- Non-developer says "make it like this site" or shares a reference URL
- API documentation pages need to be read directly
- Planning phase needs competitor/reference site analysis
- Content from a specific page needs to be extracted or summarized

## How to Fetch

Use the `WebFetch` MCP tool to retrieve page content from a URL.

1. Receive URL from non-developer
2. Fetch the page content using `WebFetch`
3. Analyze the result (structure, layout, features, content)
4. Summarize findings in simple terms for non-developers

## What to Look For

| Scenario | Extract |
|----------|---------|
| "Make it like this site" | Layout structure, key features, navigation flow, color scheme |
| "Read this API doc" | Endpoints, auth methods, request/response formats |
| "Summarize this page" | Main content, key points, actionable information |
| Reference during planning | Features, pricing, user flow patterns |

## Output Rules

- Reflect findings in `docs/biz/` (planning) or `docs/ai-dev/` (technical)
- Summarize for non-developers without technical jargon
- When referencing a site's design, describe it in terms of user experience, not code

## Limitations

- Login-required pages: Cannot access content behind authentication
- JavaScript-heavy SPAs: May only get initial HTML, not dynamically loaded content
- Rate-limited sites: Some sites may block automated access
- Large pages: Content may be truncated

If a page cannot be fetched, explain the limitation simply and suggest alternatives (e.g., ask the non-developer to screenshot the page instead).

## Difference from Web Research

- **Web Research** (`web-research`): Search for unknown information using `WebSearch`
- **Web Fetch** (`web-fetch`): Visit a known URL using `WebFetch`

Use Web Research when you don't know where to look. Use Web Fetch when you have a specific URL.
