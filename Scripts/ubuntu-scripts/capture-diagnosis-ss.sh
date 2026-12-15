#!/usr/bin/env bash

timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
output="/mnt/k/Arco/Dev/Projects/ai_models/diagnosis/llama-snapshot-${timestamp}.txt"

{
    echo "=================================================="
    echo "LLAMA.CPP SYSTEM SNAPSHOT"
    echo "Captured: $(date '+%Y-%m-%d %H:%M:%S %Z')"
    echo "=================================================="

    echo
    echo "=== GPU: nvidia-smi ==="
    nvidia-smi

    echo
    echo "=== GPU PERFORMANCE METRICS ==="
    nvidia-smi --query-gpu=utilization.gpu,utilization.memory,clocks.sm,clocks.mem,power.draw,power.limit,memory.used,memory.free --format=csv

    echo
    echo "=== MEMORY: free -h ==="
    free -h

    echo
    echo "=== SYSTEM: uptime ==="
    uptime

    echo
    echo "=== LLAMA SERVER PROCESS ==="
    ps -C llama-server -o pid,%cpu,%mem,rss,nlwp,etime

    echo
    echo "=================================================="
    echo "END OF SNAPSHOT"
    echo "=================================================="
} > "$output" 2>&1

echo "Snapshot saved to: $(realpath "$output")"