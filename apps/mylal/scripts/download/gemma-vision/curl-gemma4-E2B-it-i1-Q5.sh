#!/bin/bash

# DOWNLOAD GEMMA 4 E2B IT (i1-Q5_K_M) ONLY

# - Repository: mradermacher/gemma-4-E2B-it-i1-GGUF
# - File: gemma-4-E2B-it.i1-Q5_K_M.gguf (Size: 3.7 GB)
# - imatrix quantization (imatrix-training-full-3)
# - Source: https://huggingface.co/google/gemma-4-E2B-it

# Usage: ./curl-gemma4-E2B-it-i1-Q5.sh
# it will use path variable UBUNTU_AI_MODELS as root of models

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

TARGET_DIR="$UBUNTU_AI_MODELS/Gemma4-E2B-i1-Q5/iMatrix"
FILENAME="gemma-4-E2B-it.i1-Q5_K_M.gguf"
FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"
URL="https://huggingface.co/mradermacher/gemma-4-E2B-it-i1-GGUF/resolve/main/gemma-4-E2B-it.i1-Q5_K_M.gguf"

if [ -f "$FILEPATH" ]; then
  echo "File already exists: $FILEPATH"
  echo "Skipping download."
  exit 0
fi

if ! curl -fsSIL --max-time 15 "$URL" >/dev/null 2>&1; then
  echo "Error: URL is not reachable or returned an error: $URL" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR" && cd "$TARGET_DIR" || {
  echo "Error: Cannot access target directory: $TARGET_DIR" >&2
  exit 1
}

echo "Downloading $FILENAME ..."
curl -L --fail --progress-bar -C - -o "$PARTFILE" "$URL"
rc=$?

if [ "$rc" -eq 33 ]; then
  curl -L --fail --progress-bar -o "$PARTFILE" "$URL"
  rc=$?
fi

if [ "$rc" -eq 0 ]; then
  mv -f "$PARTFILE" "$FILEPATH"
  echo "Download completed successfully."
else
  echo "Download failed. Partial file kept at: $PARTFILE" >&2
  exit 1
fi
