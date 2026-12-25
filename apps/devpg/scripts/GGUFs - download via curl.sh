#!/bin/bash

# Dynamic GGUF downloader
# Usage:
#   ./download_gguf.sh "Model-Name" "URL" [Y/N]
#
# Examples:
#   ./download_gguf.sh "Granite-4.2-3B" \
#     "https://huggingface.co/bartowski/granite-4.2-3b-GGUF/resolve/main/granite-4.2-3b-Q5_K_M.gguf"
#
#   ./download_gguf.sh "Granite-4.2-3B" \
#     "https://huggingface.co/bartowski/granite-4.2-3b-GGUF/resolve/main/granite-4.2-3b-Q5_K_M.gguf" \
#     Y

if [ -z "${UBUNTU_AI_MODELS:-}" ]; then
  echo "Error: UBUNTU_AI_MODELS is not set or is empty." >&2
  exit 1
fi

if (($# > 0)); then
  MODEL_NAME="$1"
else
  printf 'Model name: '
  IFS= read -r MODEL_NAME
fi

if (($# > 1)); then
  URL="$2"
else
  printf 'URL: '
  IFS= read -r URL
fi

if (($# > 2)); then
  IS_IMATRIX="$3"
else
  printf 'iMatrix (Y/N, default N): '
  IFS= read -r IS_IMATRIX
  IS_IMATRIX="${IS_IMATRIX:-N}"
fi

if [ -z "$MODEL_NAME" ] || [ -z "$URL" ]; then
  echo "Error: Missing required arguments." >&2
  echo "Usage: $0 \"Model-Name\" \"URL\" [Y/N]" >&2
  exit 1
fi

FILENAME=$(basename "$URL")

if [[ "${IS_IMATRIX^^}" == "Y" ]]; then
  TARGET_DIR="$UBUNTU_AI_MODELS/$MODEL_NAME/iMatrix"
else
  TARGET_DIR="$UBUNTU_AI_MODELS/$MODEL_NAME"
fi

FILEPATH="$TARGET_DIR/$FILENAME"
PARTFILE="$FILEPATH.part"

if [ -f "$FILEPATH" ]; then
  echo "File already exists: $FILEPATH"
  echo "Skipping download."
  exit 0
fi

mkdir -p "$TARGET_DIR" && cd "$TARGET_DIR" || {
  echo "Error: Cannot access target directory: $TARGET_DIR" >&2
  exit 1
}

echo "Downloading: $FILENAME"
echo "Into:       $TARGET_DIR"
echo

COLOR=$'\033[1;32m'
RESET=$'\033[0m'

download_bar() {
  local resume="$1"
  if command -v wget >/dev/null 2>&1; then
    local -a args=(-q --show-progress -O "$PARTFILE")
    [ "$resume" = "yes" ] && args+=(-c)
    printf '%s' "$COLOR"
    wget "${args[@]}" "$URL"
    local status=$?
    printf '%s' "$RESET"
    return "$status"
  fi

  local -a curl_args=(-L --fail --progress-bar -o "$PARTFILE")
  [ "$resume" = "yes" ] && curl_args+=(-C -)
  printf '%s' "$COLOR"
  curl "${curl_args[@]}" "$URL"
  local status=$?
  printf '%s' "$RESET"
  return "$status"
}

download_bar yes
rc=$?

if [ "$rc" -eq 33 ] || ([ "$rc" -ne 0 ] && [ -f "$PARTFILE" ] && ! command -v wget >/dev/null 2>&1); then
  download_bar no
  rc=$?
fi

if [ "$rc" -eq 0 ]; then
  mv -f "$PARTFILE" "$FILEPATH"
  echo
  echo "Download completed successfully -> $FILEPATH"
else
  [ -s "$PARTFILE" ] || rm -f "$PARTFILE"
  rmdir "$TARGET_DIR" 2>/dev/null || true
  echo
  echo "Download failed." >&2
  [ -f "$PARTFILE" ] && echo "Partial file kept at: $PARTFILE" >&2
  exit 1
fi