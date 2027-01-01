#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# granite-4.2-3B-i1Q5.sh @ 48k kv cache (K: q8_0, V: q8_0)
# Usage: ./granite-4.2-3B-i1Q5.sh [full|low|off|auto]  (default: full)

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
        REASONING_FLAGS=(--reasoning on)
        ;;
    low|short)
        REASONING_FLAGS=(--reasoning on --reasoning-effort low)
        ;;
    off|fast|none|no|n)
        REASONING_FLAGS=(--reasoning off)
        ;;
    auto)
        REASONING_FLAGS=(--reasoning auto)
        ;;
    *)
        echo "Invalid option: $INPUT (use full, low, off, or auto)" >&2
        exit 1
        ;;
esac

echo "Launching Granite 4.2 3B with: ${REASONING_FLAGS[*]}"

#llama-server's default --cache-ram is set to 8 GiB (8192 MiB). we change with: 
# --cache-ram 4096 (4 GB) is capped inside "memory=8GB" (.wslconfig)

# For Granite 4.2 3B with kv q8_0: --cache-ram 4GB holds 
# roughly ~95,000–100,000 tokens total across all saved cache entries

# Q5 iMatrix
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Granite-4.2-3B-Q5/iMatrix/granite-4.2-3b-Q5_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    --jinja \
    -ngl 99 \
    -np 2 \
    -kvu \
    -c 54016 \
    -fa on \
    -ctk q8_0 -ctv q8_0 \
    -t 8 -tb 8 \
    -b 2048 -ub 128 \
    --cache-ram 4096 \
    --no-reasoning-preserve \
    "${REASONING_FLAGS[@]}"
