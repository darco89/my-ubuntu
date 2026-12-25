#!/usr/bin/env bash

# Script to read raw GGUF header metadata
# or quantize.imatrix.* keys - give it a full path
# args1: full .gguf path (Unix format) 

# $@ = path/to/Qwen_Qwen3.5-4B-Q4_K_M.gguf
#exec bash -lic 'python3 ~/AI/llama.cpp/gguf-py/gguf/scripts/gguf_dump.py --no-tensors "$@"' _ "$@"


if (($# > 0)); then
  GGUF_PATH="$1"
else
  printf 'GGUF full path: '
  IFS= read -r GGUF_PATH
fi

python3 "$LLAMA_CPP_HOME/gguf-py/gguf/scripts/gguf_dump.py" --no-tensors "$GGUF_PATH" | grep -iE 'imatrix|quantize|general\.'
