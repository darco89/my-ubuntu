
#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# nanbeige4.3-3B-i1Q4.sh @ 32k kv cache (q8)
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Nanbeige4.3-3B/iMatrix/Nanbeige4.3-3B.i1-Q4_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    -ctk q8_0 -ctv q8_0 \
    -b 2048 -ub 256 \
    -np 1 \
    -fa on \
    --jinja \
    --no-reasoning-preserve