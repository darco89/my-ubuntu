#!/usr/bin/env bash

# ============================================================
# 1. Colors
# ============================================================

CYAN=$'\033[0;36m'
GREEN=$'\033[0;32m'
YELLOW=$'\033[0;33m'
RED=$'\033[0;31m'
RESET=$'\033[0m'

while true; do
    echo
    echo "========================================"
    echo "          Ubuntu Environment"
    echo "========================================"
    echo "  1) Edit aliases      (code ~/.bash_aliases)"
    echo "  2) CPU information   (lscpu)"

    echo "  4) WSL information   (uname -a, nproc)"
    echo "  5) GPU snapshot      (nvidia-smi - Screen)"
    echo "  7) Monitor           (Llama Monitor - Screen)"
    
    echo "  0) Enter Ubuntu shell"
    echo "========================================"

    read -rp "Select a command: " choice

    case "$choice" in
        1) code ~/.bash_aliases ;;
        2) lscpu ;;

        4)
            uname -a
            echo "Available processors: $(nproc)"
            ;;
        5) nvidia-smi ;;
        7) llama-monitor ;;
        0) exec bash -l ;;
        *) echo "Invalid selection." ;;
    esac

    echo
    read -n 1 -s -r -p "Press any key to return to the menu..."
    echo
done