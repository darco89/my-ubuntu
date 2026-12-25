
#!/usr/bin/env bash

cd "$HOME/AI/llama.cpp" || exit 1

#Q5 iMatrix
# exec ./build/bin/llama-server \
#     -m "$HOME/AI/models/Granite-4.2-3B/Q5-iMatrix/granite-4.2-3b-Q5_K_M.gguf" \
#     --host 127.0.0.1 \
#     --port 8080 \
#     -ngl 99 -c 32768 \
#     -np 1 \
#     -fa on \
#     --jinja

# Q4
#
exec ./build/bin/llama-server \
   -m "$HOME/AI/models/Granite-4.2-3B/old/granite-4.2-3b-Q4_K_M.gguf" \
   --host 127.0.0.1 \
   --port 8080 \
   -ngl 99 -c 32768 \
   -np 1 \
   -fa on \
   --jinja
