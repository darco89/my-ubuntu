#!/usr/bin/env bash

# Script to test audio request via curl
# args1: audio path as the first launcher parameter (windows or unix format)

set -euo pipefail

SERVER_URL="${LLAMA_SERVER_URL:-http://127.0.0.1:8080}"

for command_name in curl base64; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        printf 'Error: %s is required.\n' "$command_name" >&2
        exit 1
    fi
done

# Accept the audio path as the first launcher parameter, or prompt if omitted.
if (($# > 0)); then
    AUDIO_FILE="$1"
else
    printf 'WAV file path: '
    IFS= read -r AUDIO_FILE
fi

# Convert Windows drive paths (for example K:\\folder\\audio.wav) to WSL paths.
if [[ "$AUDIO_FILE" =~ ^([A-Za-z]):\\(.*)$ ]]; then
    drive="${BASH_REMATCH[1],,}"
    remainder="${BASH_REMATCH[2]//\\//}"
    AUDIO_FILE="/mnt/$drive/$remainder"
fi

if [[ ! -f "$AUDIO_FILE" ]]; then
    printf 'Error: file not found: %s\n' "$AUDIO_FILE" >&2
    exit 1
fi

if [[ "${AUDIO_FILE,,}" != *.wav ]]; then
    echo 'Error: expected a .wav file.' >&2
    exit 1
fi

printf '\nEncoding audio...\n'
AUDIO_B64="$(base64 -w 0 -- "$AUDIO_FILE")"

printf 'Sending audio to %s...\n\n' "$SERVER_URL"
RESPONSE="$(curl --fail-with-body --silent --show-error \
    "$SERVER_URL/v1/chat/completions" \
    -H 'Content-Type: application/json' \
    --data-binary @- <<EOF_JSON
{
  "model": "gemma-4",
  "messages": [
    {
      "role": "user",
      "content": [
        {"type": "text", "text": "Describe what is happening in this audio."},
        {"type": "input_audio", "input_audio": {"data": "$AUDIO_B64", "format": "wav"}}
      ]
    }
  ],
  "max_tokens": 256,
  "stream": false
}
EOF_JSON
)"

if command -v jq >/dev/null 2>&1; then
    printf '%s\n' "$RESPONSE" | jq -r '.choices[0].message.content // .'
else
    printf '%s\n' "$RESPONSE"
fi
