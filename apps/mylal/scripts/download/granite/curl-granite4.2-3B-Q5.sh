#!/bin/bash

# DOWNLOAD GRANITE ONLY

# - Repository: bartowski/granite-4.2-3b-GGUF
# - File: granite-4.2-3b-Q5_K_M.gguf
# - Size: 2.67 GB
# - imatrix quantization.

# Usage: ./curl-granite4.2-3B-Q5.sh
# it will use path variable UBUNTU_AI_MODELS as root of models

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

TARGET_DIR="$UBUNTU_AI_MODELS/Granite-4.2-3B-Q5/iMatrix"
FILENAME="granite-4.2-3b-Q5_K_M.gguf"
FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"
URL="https://huggingface.co/bartowski/granite-4.2-3b-GGUF/resolve/main/granite-4.2-3b-Q5_K_M.gguf"

mkdir -p "$TARGET_DIR" && cd "$TARGET_DIR" || {
  echo "Error: Cannot access target directory: $TARGET_DIR" >&2
  exit 1
}

if [ -f "$FILEPATH" ]; then
  echo "File already exists: $FILEPATH"
  echo "Skipping download."
  exit 0
fi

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
