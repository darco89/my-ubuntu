#!/bin/bash

# DOWNLOAD NEMOTRON DORY 2.0 4B (Q6_K iMatrix) ONLY

# - Repository: netprojects/Nemotron-Labs-Dory2.0-4B-GGUF
# - File: Nemotron-Labs-Dory2.0-4B-Q6_K.gguf
# - Q6_K importance-matrix quantization
# - Base model: NVIDIA Nemotron Labs Dory2.0-4B

# Usage: ./curl-dory2.0-4B-Q6.sh
# Uses UBUNTU_AI_MODELS as root of models

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

TARGET_DIR="$UBUNTU_AI_MODELS/Dory2.0-4B/iMatrix"
FILENAME="Nemotron-Labs-Dory2.0-4B-Q6_K.gguf"
FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"
URL="https://huggingface.co/netprojects/Nemotron-Labs-Dory2.0-4B-GGUF/resolve/main/Nemotron-Labs-Dory2.0-4B-Q6_K.gguf"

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