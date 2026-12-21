#!/usr/bin/env bash
cd "$HOME/AI/llama.cpp" || exit 1

# EXECUTION WITH LOG FILES ("verb")
VERBOSE=()
if [[ "${1:-}" == "verb" ]]; then
    mkdir -p "$AI_MODELS_LOGS_DIR" || exit 1

    LOG_FILE="$AI_MODELS_LOGS_DIR/qwen35s_$(date +%Y%m%d_%H%M%S).log"
    VERBOSE=(--verbose)

    exec ./build/bin/llama-server \
        -m "$HOME/AI/models/Qwen3.5-4B/twoodys/Qwen3.5-4B-Q4_K_M.gguf" \
        --host 127.0.0.1 \
        --port 8080 \
        -ngl 99 -c 32768 \
        -np 1 \
        -fa on \
        "${VERBOSE[@]}" 2>&1 | tee "$LOG_FILE"
fi

# NORMAL EXECUTION (normal log)
exec ./build/bin/llama-server \
    -m "$HOME/AI/models/Qwen3.5-4B/twoodys/Qwen3.5-4B-Q4_K_M.gguf" \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl 99 -c 32768 \
    -np 1 \
    -fa on