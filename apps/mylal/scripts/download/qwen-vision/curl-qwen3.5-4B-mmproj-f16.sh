#!/bin/bash

# DOWNLOAD QWEN 3.5 4B (mmproj-f16) ONLY

# - Repository: bartowski/Qwen_Qwen3.5-4B-GGUF
# - File: mmproj-Qwen_Qwen3.5-4B-f16.gguf
# - File Size: ~671 MB
# - Type: Vision projector (clip / mmproj), F16
# - Base model: https://huggingface.co/Qwen/Qwen3.5-4B-Base

# Usage: ./curl-qwen3.5-4B-mmproj-f16.sh
# it will use path variable UBUNTU_AI_MODELS as root of models

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

TARGET_DIR="$UBUNTU_AI_MODELS/Qwen3.5-4B/iMatrix"
FILENAME="mmproj-Qwen_Qwen3.5-4B-f16.gguf"
FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"
URL="https://huggingface.co/bartowski/Qwen_Qwen3.5-4B-GGUF/resolve/main/mmproj-Qwen_Qwen3.5-4B-f16.gguf"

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
