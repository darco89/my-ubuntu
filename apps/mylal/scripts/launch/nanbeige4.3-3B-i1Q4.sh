#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# nanbeige4.3-3B-i1Q4.sh @ 32k kv cache (K: q8_0, V: q4_0)
# Usage: ./nanbeige4.3-3B-i1Q4.sh [think|fast]  (default: think)

if (($# > 0)); then
    INPUT="$1"
else
    printf "Enable Thinking (Y/N) [N]: "
    IFS= read -r INPUT
fi

# Default to N if empty
INPUT="${INPUT:-N}"

case "${INPUT,,}" in
    y|yes|true|think)
        THINK_FLAG='{"enable_thinking":true}'
        ;;
    n|no|false|fast)
        THINK_FLAG='{"enable_thinking":false}'
        ;;
    *)
        echo "Invalid option: $INPUT (use Y or N)" >&2
        exit 1
        ;;
esac

exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Nanbeige4.3-3B/iMatrix/Nanbeige4.3-3B.i1-Q4_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    --jinja \
    --chat-template-kwargs "$THINK_FLAG" \
    -np 1 -ngl 99 \
    -c 32768 \
    -b 2048 -ub 256 \
    -fa on \
    -ctk q8_0 -ctv q4_0 \
    --no-reasoning-preserve