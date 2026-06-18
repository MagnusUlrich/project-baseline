---
type: index
title: Wiki Schema
description: Conventions, page types, and source file map for this wiki
updated: 2026-06-18
---

# Wiki Schema

## Page types

| Type | When to use |
|------|-------------|
| `architecture` | System design, component relationships, data flow |
| `concept` | Domain terms, business rules, important patterns |
| `configuration` | Environment variables, runtime settings |
| `deployment` | Docker/host setup, health checks, runbooks |
| `testing` | Test strategy, offline/live split, test data |
| `api` | REST endpoints, MCP tools, request/response shapes |
| `index` | Navigation pages (`index.md`, `concepts/`) |

## Source file map

| Wiki page | Source files |
|-----------|-------------|
| `architecture.md` | `src/app/main.py` |
| `api.md` | `src/app/main.py` |
| `configuration.md` | `.env.example` |
| `deployment.md` | `Dockerfile`, `docker-compose.yml`, `scripts/` |
| `testing.md` | `tests/` |

## Conventions

- Frontmatter is required on every page (see format below).
- Never delete pages — set `deprecated: true` instead.
- Only update a page when its listed `source_files` actually changed.
- Write prose explaining WHY, not WHAT (code already shows what).
- After every wiki operation, append an entry to `log.md`.

## OKF page frontmatter

```yaml
---
type: <architecture|concept|configuration|deployment|testing|api|index>
title: <human title>
description: <one-line summary — used verbatim in index.md>
source_files:
  - relative/path/to/source.py
updated: YYYY-MM-DD
---
```
