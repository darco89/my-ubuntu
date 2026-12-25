#!/usr/bin/env bash

# Script to read raw GGUF header metadata
# or quantize.imatrix.* keys - give it a full path
# args1: full .gguf path (Unix format)

if (($# > 0)); then
  GGUF_PATH="$1"
else
  printf 'GGUF full path: '
  IFS= read -r GGUF_PATH
fi

if [ ! -f "$GGUF_PATH" ]; then
  echo "Error: File not found: $GGUF_PATH" >&2
  exit 1
fi

TMP_OUT="$(mktemp)"
trap 'rm -f "$TMP_OUT"' EXIT

# Run gguf_dump in the background
python3 "$LLAMA_CPP_HOME/gguf-py/gguf/scripts/gguf_dump.py" --no-tensors "$GGUF_PATH" > "$TMP_OUT" 2>&1 &
PID=$!

# Spinner while reading header
SPINNER='|/-\'
i=0
while kill -0 "$PID" 2>/dev/null; do
  printf '\rReading GGUF metadata... %c' "${SPINNER:i++%${#SPINNER}:1}"
  sleep 0.1
done

wait "$PID"
RC=$?

# Clear the spinner line
printf '\r\033[K'

if [ "$RC" -ne 0 ]; then
  cat "$TMP_OUT" >&2
  exit "$RC"
fi

grep -iE 'imatrix|quantize|general\.' "$TMP_OUT"
