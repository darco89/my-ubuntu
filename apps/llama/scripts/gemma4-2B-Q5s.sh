#!/usr/bin/env bash
# gemma4-E2B-it-Q5.sh — text only

cd "$HOME/AI/llama.cpp" || exit 1

VERBOSE=()

if [[ "${1:-}" == "verb" ]]; then
    VERBOSE=(--verbose)
fi
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Gemma4-E2B-i1-Q5/gemma-4-E2B-it.i1-Q5_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    -np 1 \
    -fa on \
    --jinja \
    "${VERBOSE[@]}"