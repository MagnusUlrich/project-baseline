# [PROJECT_NAME]

## Overview
[TODO: One sentence describing what this service does]

## Quick commands

```bash
# Start (Docker)
docker compose up --build

# Start (dev)
pip install -r requirements-dev.txt
uvicorn src.app.main:app --reload

# Test
pytest

# Lint
ruff check src/ tests/
```

## Architecture
[TODO: Describe components and data flow — or link to Wiki/architecture.md]

## Key files

- `src/app/main.py` — FastAPI application entry point
- `docker-compose.yml` — Container orchestration
- `.env.example` — All configuration variables (single source of truth)
- `Wiki/` — Obsidian knowledge wiki, maintained by the wiki-maintainer agent

## Conventions

- All config via environment variables (never hardcoded). See `.env.example`.
- Tests in `tests/` are fully offline — no live network or external services.
- Integration tests (if any) live in `tests/integration/` and require `LIVE_TESTS=1`.
- Wiki pages use OKF frontmatter — see `Wiki/CLAUDE.md` for the schema.

## Agent workflows

- **Wiki sync**: Ask the wiki-maintainer agent to update the wiki after code changes.
- **Backlog**: Track work items in `BACKLOG.md` (P0/P1/P2 severity).
