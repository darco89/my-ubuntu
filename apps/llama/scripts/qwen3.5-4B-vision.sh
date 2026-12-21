#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

exec ./build/bin/llama-server \
    -m ~/AI/models/Qwen3.5-4B/bartowskis/Qwen_Qwen3.5-4B-Q4_K_M.gguf \
    --mmproj ~/AI/models/Qwen3.5-4B/bartowskis/mmproj-Qwen_Qwen3.5-4B-f16.gguf \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    --image-min-tokens 128 \
    --image-max-tokens 4096 \
    -np 1 \
    -fa on \
    --jinja 