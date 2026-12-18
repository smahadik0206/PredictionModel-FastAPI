#!/usr/bin/env bash
set -e
 
echo "Starting Streamlit Frontend..."
 
python -m streamlit run frontend.py \
    --server.address 0.0.0.0 \
    --server.port "${PORT:-8000}" \
    --server.headless true
