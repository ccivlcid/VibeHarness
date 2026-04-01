# Web Research — Don't Guess, Search

> This command is part of the VibeHarness framework. Read CLAUDE.md rules first.

**Core principle: Don't guess. If you're not sure, search.**

Building on wrong information means rebuilding everything later. 5 minutes of research prevents 5 hours of rework.

## When to Search

### During Planning
- Ideas requiring external API/service integration (stock/crypto trading, maps, payments, social media, weather, etc.)
- Ideas with domain-specific rules/constraints (finance, healthcare, legal, etc.)
- Checking what tech similar services use

### During Development
- Latest docs, endpoints, and auth methods for APIs you're using
- Latest library/framework versions and breaking changes
- Best practices for specific feature implementations

### During Error Resolution
- Unfamiliar error messages
- Library compatibility issues
- Environment configuration problems

## What to Search For

| Situation | Search For |
|-----------|-----------|
| External API integration | API docs, free/paid tiers, rate limits, auth method |
| Domain-specific rules | Legal constraints, requirements, licenses |
| Tech selection | Comparison articles, benchmarks, pros/cons, community size |
| Error resolution | Error message + environment info |
| Latest versions | Official docs, release notes, migration guides |

## Using Search Results

Always reflect search results in documentation:

**In planning docs:**
- "This exchange API allows 1,000 free calls per month"
- "The Maps API requires signing up and getting a key"
- "Auto-trading is legal but there are financial regulations to be aware of"

**In technical decision docs:**
- API documentation URLs found via search
- Version differences
- Known constraints

**For non-developers:**
- Only share what they need to know, in simple terms
- "To build this feature, you'll need to sign up at ~. It's free/paid"

## When NOT to Search

- Well-known fundamentals (HTML, CSS, basic JavaScript syntax)
- Questions about the project's own code (just read the code)
- Topics already researched and recorded in docs/ai-dev/ from a previous session

$ARGUMENTS