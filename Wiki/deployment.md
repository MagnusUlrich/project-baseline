---
type: deployment
title: Deployment
description: Docker setup, health checks, and operational runbooks
source_files:
  - Dockerfile
  - docker-compose.yml
  - scripts/start.ps1
  - scripts/start.sh
updated: 2026-06-18
---

# Deployment

## Quick start

**Windows**
```powershell
cp .env.example .env
# Fill in .env
.\scripts\start.ps1
```

**Linux / Mac**
```bash
cp .env.example .env
# Fill in .env
bash scripts/start.sh
```

## Docker services

| Service | Port | Description |
|---------|------|-------------|
| `api` | 8000 | FastAPI application |

## Health check

The `/health` endpoint returns `{"status": "ok"}` when the service is ready. Docker Compose uses this for readiness gating before the start scripts open the browser.

## Volumes

| Volume | Purpose |
|--------|---------|
| `app-data` | [TODO: describe persistent data] |

## Troubleshooting

**Service won't start**
1. Check `.env` exists and is filled in correctly
2. `docker compose logs api`
3. Verify port 8000 is free (`netstat -ano | findstr :8000` on Windows)
