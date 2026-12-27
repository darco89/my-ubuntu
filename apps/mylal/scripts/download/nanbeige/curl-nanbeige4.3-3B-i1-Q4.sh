#!/bin/bash

# DOWNLOAD NANBEIGE 4.3 3B (i1-Q4_K_M) ONLY

# - Repository: mradermacher/Nanbeige4.3-3B-i1-GGUF
# - File: Nanbeige4.3-3B.i1-Q4_K_M.gguf (Size: 2.57 GB)
# - imatrix quantization (imatrix-training-full-3)
# - Source: https://huggingface.co/Nanbeige/Nanbeige4.3-3B

# Usage: ./curl-nanbeige4.3-3B-i1-Q4.sh
# it will use path variable UBUNTU_AI_MODELS as root of models

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

TARGET_DIR="$UBUNTU_AI_MODELS/Nanbeige4.3-3B/iMatrix"
FILENAME="Nanbeige4.3-3B.i1-Q4_K_M.gguf"
FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"
URL="https://huggingface.co/mradermacher/Nanbeige4.3-3B-i1-GGUF/resolve/main/Nanbeige4.3-3B.i1-Q4_K_M.gguf"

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
