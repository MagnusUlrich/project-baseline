---
type: configuration
title: Configuration
description: All environment variables and runtime settings
source_files:
  - .env.example
updated: 2026-06-18
---

# Configuration

All configuration is via environment variables. Copy `.env.example` to `.env` and fill in values.

## Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `PORT` | No | `8000` | HTTP port |
| `LOG_LEVEL` | No | `info` | Logging level (`debug`, `info`, `warning`, `error`) |

[TODO: Add project-specific variables]

## Credential strategy

- **Docker**: values from `.env` file (never committed — `.env` is in `.gitignore`)
- **Dev**: user-scope environment variables or `.env` file
- `.env.example` is the single source of truth for all required variables
