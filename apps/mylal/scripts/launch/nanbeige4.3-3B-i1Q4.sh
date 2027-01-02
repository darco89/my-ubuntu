#!/usr/bin/env bash

cd "$LLAMA_CPP_HOME" || exit 1

# nanbeige4.3-3B-i1Q4.sh @ 32k kv cache (K: q8_0, V: q4_0)
# Usage: ./nanbeige4.3-3B-i1Q4.sh [think|fast]  (default: think)

if (($# > 0)); then
    INPUT="$1"
else
    printf "Reasoning Mode [on / off / auto] (default: off): "
    IFS= read -r INPUT
fi

# Default to off if empty
INPUT="${INPUT:-off}"

case "${INPUT,,}" in
    full|on|think|high)
        REASONING_FLAGS=(--reasoning on --reasoning-preserve)
        ;;
    off|fast|none|no|n)
        REASONING_FLAGS=(--reasoning off --no-reasoning-preserve)
        ;;
    auto)
        REASONING_FLAGS=(--reasoning auto)
        ;;
    *)
        echo "Invalid option: $INPUT (use on / off / auto)" >&2
        exit 1
        ;;
esac

exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Nanbeige4.3-3B/iMatrix/Nanbeige4.3-3B.i1-Q4_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    --jinja \
    --cache-ram 4096 \
    -np 1 -ngl 99 \
    -c 24064 \
    -b 2048 -ub 256 \
    -fa on \
    -ctk q8_0 -ctv q8_0 \
    "${REASONING_FLAGS[@]}"