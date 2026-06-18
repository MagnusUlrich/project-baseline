# [PROJECT_NAME]

[TODO: One paragraph description of what this service does and why it exists]

## Quick start

```bash
# 1. Fill in credentials
cp .env.example .env
# edit .env

# 2. Start (Windows)
.\scripts\start.ps1

# 2. Start (Linux / Mac)
bash scripts/start.sh
```

Service runs at `http://localhost:8000`. Interactive API docs at `http://localhost:8000/docs`.

## Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `PORT` | No | `8000` | HTTP port |
| `LOG_LEVEL` | No | `info` | Logging level |

See `.env.example` for the full list.

## Development

```bash
pip install -r requirements-dev.txt
uvicorn src.app.main:app --reload

# Run tests
pytest

# Lint
ruff check src/ tests/
```

## Architecture

[TODO: Brief description — see Wiki/architecture.md for details]

## Documentation

Full docs live in `Wiki/`. Open with Obsidian or browse the markdown files directly.
