#!/usr/bin/env bash

# --no-mmproj-offload is making proj run on CPU, considerably reducing image processing speed

cd "$HOME/AI/llama.cpp" || exit 1
exec ./build/bin/llama-server \
    -m ~/AI/models/Qwen3.5-4B/bartowskis/Qwen_Qwen3.5-4B-Q4_K_M.gguf \
    --mmproj ~/AI/models/Qwen3.5-4B/bartowskis/mmproj-Qwen_Qwen3.5-4B-f16.gguf \
    --host 127.0.0.1 \
    --port 8080 \
    -np 1 \
    -fa on \
    --jinja \
    --no-mmproj-offload \
    -ngl 99 -c 32768 \
    -b 2048 -ub 256 \
    -ctk q8_0 -ctv q8_0 \
    --image-min-tokens 1024 \
    --image-max-tokens 8192 