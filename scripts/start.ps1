param([int]$Port = 8000)

if (-not (Test-Path .env)) {
    Write-Error ".env not found. Copy .env.example to .env and fill in your values."
    exit 1
}

docker compose up --build -d

Write-Host "Waiting for service to be healthy..."
for ($i = 0; $i -lt 30; $i++) {
    try {
        $r = Invoke-WebRequest -Uri "http://localhost:$Port/health" -UseBasicParsing -ErrorAction Stop
        if ($r.StatusCode -eq 200) {
            Write-Host "Service is healthy."
            Start-Process "http://localhost:$Port"
            exit 0
        }
    } catch {}
    Start-Sleep -Seconds 2
}

Write-Error "Service did not become healthy after 60 seconds. Check: docker compose logs api"
exit 1
