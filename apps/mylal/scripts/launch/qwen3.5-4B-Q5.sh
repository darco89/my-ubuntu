#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# Usage: ./qwen3.5-4B-Q5.sh [full|low|off|auto]  (default: off)

if (($# > 0)); then
    INPUT="$1"
else
    printf "Reasoning Mode [full / low / off / auto] (default: off): "
    IFS= read -r INPUT
fi

# Default to off if empty
INPUT="${INPUT:-off}"

case "${INPUT,,}" in
    full|on|think|high)
        REASONING_FLAGS=(--reasoning on --reasoning-format deepseek --no-reasoning-preserve)
        ;;
    low|short)
        REASONING_FLAGS=(--reasoning on --reasoning-format deepseek --reasoning-budget 1024 --no-reasoning-preserve)
        ;;
    off|fast|none|no|n)
        REASONING_FLAGS=(
            --reasoning off
            --temp 0.7
            --top-p 0.8
            --top-k 20
            --min-p 0.00
            --presence-penalty 1.5)
        ;;
    auto)
        REASONING_FLAGS=(--reasoning auto --reasoning-format deepseek --no-reasoning-preserve)
        ;;
    *)
        echo "Invalid option: $INPUT (use full, low, off, or auto)" >&2
        exit 1
        ;;
esac

echo "Launching Qwen3.5-4B (UD-Q5_K_XL) with: ${REASONING_FLAGS[*]}"

exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Qwen3.5-4B/iMatrix/Qwen3.5-4B-UD-Q5_K_XL.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -np 1 \
    -fa on \
    --jinja \
    -ngl 99 -c 54016 \
    -b 2048 -ub 256 \
    -ctk q8_0 -ctv q8_0 \
    --cache-ram 4096 \
    "${REASONING_FLAGS[@]}"
