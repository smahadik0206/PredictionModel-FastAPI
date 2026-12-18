#!/usr/bin/env bash
set -e
 
echo "Starting FastAPI Backend..."
 
# Start FastAPI in the background
python -m uvicorn app:app \
    --host 127.0.0.1 \
    --port 8001 &
 
API_PID=$!
 
# Stop the backend if the startup script exits
trap 'kill "$API_PID" 2>/dev/null || true' EXIT
 
echo "Waiting for FastAPI to start..."
 
# Wait until FastAPI is ready
python - <<'PY'
import time
import urllib.request
 
for attempt in range(30):
    try:
        urllib.request.urlopen(
            "http://127.0.0.1:8001/openapi.json",
            timeout=2
        )
        print("FastAPI is ready!")
        break
    except Exception:
        time.sleep(2)
else:
    raise RuntimeError("FastAPI failed to start")
PY
 
echo "Starting Streamlit Frontend..."
 
# Start Streamlit in the foreground
python -m streamlit run frontend.py \
    --server.address 0.0.0.0 \
    --server.port "${PORT:-8000}" \
    --server.headless true
