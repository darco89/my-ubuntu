
#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# consider reducing kv combo quantizations for VRAM savings
# -ctk q8_0 -ctv q8_0 \
# -ctk q5_1 -ctv q5_1 \ 
# consider removing this flag
# --no-reasoning-preserve

# nanbeige4.3-3B-i1Q4.sh @ 32k kv cache (K: q8_0, V: q4_0)
# Usage: ./nanbeige4.3-3B-i1Q4.sh [think|fast]  (default: think)
MODE="${1:-think}"

if [[ "$MODE" == "fast" ]]; then
    THINK_FLAG='{"enable_thinking":false}'
else
    THINK_FLAG='{"enable_thinking":true}'
fi


# nanbeige4.3-3B-i1Q5.sh @ -c 32k  -kv q5_1 = starts at 20t/s, keeps 500MB VRAM clear
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Nanbeige4.3-3B/iMatrix/Nanbeige4.3-3B.i1-Q5_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    --jinja \
    --chat-template-kwargs "$THINK_FLAG" \
    -np 1 -ngl 99 \
    -c 32768 \
    -b 2048 -ub 256 \
    -fa on \
    -ctk q5_1 -ctv q5_1 \
    --no-reasoning-preserve