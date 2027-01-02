#!/usr/bin/env bash

# --no-mmproj-offload is making proj run on CPU, considerably reducing image processing speed

cd "$HOME/AI/llama.cpp" || exit 1

# Usage: ./qwen3.5-4B.sh [full|low|off|auto]  (default: full)

if (($# > 0)); then
    INPUT="$1"
else
    printf "Reasoning Mode [full / low / off / auto] (default: full): "
    IFS= read -r INPUT
fi

# Default to full if empty
INPUT="${INPUT:-full}"

case "${INPUT,,}" in
    full|on|think|high)
        REASONING_FLAGS=(--reasoning on --reasoning-format deepseek --no-reasoning-preserve)
        ;;
    low|short)
        REASONING_FLAGS=(--reasoning on --reasoning-format deepseek --reasoning-budget 512 --no-reasoning-preserve)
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

echo "Launching Qwen3.5-4B with: ${REASONING_FLAGS[*]}"

exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Qwen3.5-4B/iMatrix/Qwen_Qwen3.5-4B-Q4_K_M.gguf" \
    --mmproj "$HOME/AI/models/Qwen3.5-4B/iMatrix/mmproj-Qwen_Qwen3.5-4B-f16.gguf" \
    --no-mmproj-offload \
    --host 127.0.0.1 \
    --port 8080 \
    -np 1 \
    -fa on \
    --jinja \
    -ngl 99 -c 54016 \
    -b 2048 -ub 256 \
    -ctk q8_0 -ctv q8_0 \
    --image-min-tokens 1024 \
    --image-max-tokens 8192 \
    --cache-ram 4096 \
    "${REASONING_FLAGS[@]}"

# OLD SCRIPT

# --no-mmproj-offload is making proj run on CPU, considerably reducing image processing speed

# cd "$HOME/AI/llama.cpp" || exit 1
# exec ./build/bin/llama-server \
#     -m ~/AI/models/Qwen3.5-4B/iMatrix/Qwen_Qwen3.5-4B-Q4_K_M.gguf \
#     --mmproj ~/AI/models/Qwen3.5-4B/iMatrix/mmproj-Qwen_Qwen3.5-4B-f16.gguf \
#     --no-mmproj-offload \
#     --host 127.0.0.1 \
#     --port 8080 \
#     -np 1 \
#     -fa on \
#     --jinja \
#     -ngl 99 -c 32768 \
#     -b 2048 -ub 256 \
#     -ctk q8_0 -ctv q8_0 \
#     --image-min-tokens 1024 \
#     --image-max-tokens 8192 