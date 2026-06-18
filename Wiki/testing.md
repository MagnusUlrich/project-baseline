---
type: testing
title: Testing
description: Test strategy, offline/live split, and how to run tests
source_files:
  - tests/
updated: 2026-06-18
---

# Testing

## Strategy

- **Unit tests** (`tests/`): fully offline — no network, no external services. Always run in CI.
- **Integration tests** (`tests/integration/`): require live services. Skipped unless `LIVE_TESTS=1`.

## Running tests

```bash
# Offline (CI)
pytest

# With live services
LIVE_TESTS=1 pytest tests/integration/
```

## Test data

[TODO: Describe fixtures or test data setup]

## CI

Tests run automatically on every push and PR via `.github/workflows/ci.yml`.
