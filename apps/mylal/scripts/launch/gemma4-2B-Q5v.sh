#!/usr/bin/env bash
# gemma4-E2B-it-Q5-vision.sh — with F16 projector

cd "$HOME/AI/llama.cpp" || exit 1

exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Gemma4-E2B-i1-Q5/iMatrix/gemma-4-E2B-it.i1-Q5_K_M.gguf" \
    --mmproj "$HOME/AI/models/Gemma4-E2B-i1-Q5/iMatrix/gemma-4-E2B-it.mmproj-f16.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    -np 1 \
    -fa on \
    --image-min-tokens 128 \
    --image-max-tokens 4096 \
    --reasoning-budget 4096 \
    --jinja