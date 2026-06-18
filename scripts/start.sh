#!/usr/bin/env bash
set -e

PORT=${PORT:-8000}

if [ ! -f .env ]; then
  echo "ERROR: .env not found. Copy .env.example to .env and fill in your values." >&2
  exit 1
fi

docker compose up --build -d

echo "Waiting for service to be healthy..."
for i in $(seq 1 30); do
  if curl -sf "http://localhost:$PORT/health" > /dev/null 2>&1; then
    echo "Service is healthy."
    open "http://localhost:$PORT" 2>/dev/null || xdg-open "http://localhost:$PORT" 2>/dev/null || true
    exit 0
  fi
  sleep 2
done

echo "ERROR: Service did not become healthy after 60 seconds. Check: docker compose logs api" >&2
exit 1
