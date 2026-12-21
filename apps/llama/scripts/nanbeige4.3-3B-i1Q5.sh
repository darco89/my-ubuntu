
#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

# nanbeige4.3-3B-i1Q5.sh @ 32k kv cache (F16)
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Nanbeige4.3-3B-i1/Nanbeige4.3-3B.i1-Q5_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    -ctk q5_1 -ctv q5_1 \
    -b 512 -ub 128 \
    -np 1 \
    -fa on \
    --jinja
