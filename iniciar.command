#!/bin/bash
# Sobe o site em http://localhost:8080 e abre no navegador. Feche esta janela para parar.
cd "$(dirname "$0")"
PORT=8080
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done
echo "Site rodando em http://localhost:$PORT  (Ctrl+C para parar)"
(sleep 1 && open "http://localhost:$PORT") &
python3 -m http.server $PORT
