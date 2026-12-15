#!/usr/bin/env bash

# ============================================================
# 1. Define colors
# ============================================================

CYAN=$'\033[0;36m'
GREEN=$'\033[0;32m'
YELLOW=$'\033[0;33m'
RED=$'\033[0;31m'
RESET=$'\033[0m'

# ============================================================
# 3. Define monitoring commands
# ============================================================

monitor_system() {
    echo -e "${CYAN}SYSTEM MEMORY${RESET}"
    echo "Physical RAM and swap usage:"
    free -h

    echo
    echo -e "${CYAN}SYSTEM LOAD${RESET}"
    echo "Current uptime and system load averages (1, 5, 15 minutes):"
    uptime

    echo
    echo -e "${CYAN}LLAMA SERVER${RESET}"
    echo "CPU%, RAM%, resident memory (RSS), threads and elapsed runtime:"
    ps -C llama-server -o pid,%cpu,%mem,rss,nlwp,etime
}

monitor_memory() {

    
    echo -e "${CYAN}MEMORY DETAILS${RESET}"
    echo "Detailed kernel memory statistics (values in kB):"
    head -15 /proc/meminfo

    echo
    echo -e "${CYAN}SWAP DEVICES${RESET}"
    echo "Configured swap devices and their usage:"
    
    echo -e "${CYAN}MEMORY OVERVIEW${RESET}"
    echo "Physical RAM and swap usage:"

    echo
    free -h
    swapon --show
}

monitor_cpu() {
    echo -e "${CYAN}SYSTEM LOAD${RESET}"
    echo "Uptime and load averages (1, 5, 15 minutes):"
    uptime

    echo
    echo -e "${CYAN}CPU AND PROCESS ACTIVITY${RESET}"
    echo "Current CPU utilization and top running processes:"
    top -b -n 1 | head -20
}

monitor_llama() {
    echo -e "${CYAN}LLAMA SERVER PROCESS${RESET}"
    echo "PID, parent PID, CPU%, RAM%, RSS, threads, runtime, state and command:"
    ps -C llama-server -o pid,ppid,%cpu,%mem,rss,nlwp,etime,stat,cmd
}

monitor_snapshot() {
    if alias diagnosis &>/dev/null; then
        diagnosis
    else
        echo -e "${RED}Snapshot alias 'diagnosis' not found.${RESET}"
    fi
}
# ============================================================
# 4. Check llama-server
# ============================================================

check_server() {
    server_pid=$(pgrep -x llama-server)

    if [ -n "$server_pid" ]; then
        echo -e "${GREEN}llama-server detected (PID: ${server_pid//$'\n'/, })${RESET}"
    else
        echo -e "${YELLOW}No llama-server process detected.${RESET}"
    fi
}


# ============================================================
# 2. Monitoring menu
# ============================================================

while true; do
    clear

    echo
    echo -e "${CYAN}========================================"
    echo "          LLAMA.CPP MONITOR"
    echo -e "========================================${RESET}"
    echo

    check_server

    echo
    echo "  1) System overview"
    echo "  2) GPU monitor"
    echo "  3) Memory monitor"
    echo "  4) CPU monitor"
    echo "  5) Llama-server process - Screen"
    echo "  6) System snapshot"
    echo "  7) Memory and swap   (free -h)"
    echo
    echo "  0. Return to Ubuntu shell"
    echo

    read -rp "Select monitoring option: " choice

    case "$choice" in
        1) monitor_system ;;
        2) nvidia-smi ;;
        3) monitor_memory ;;
        4) monitor_cpu ;;
        5) monitor_llama ;;
        6) monitor_snapshot ;;
        7) free -h ;;
        0)
            clear
            ubuntu-startup.sh
            ;;
        *)
            echo
            echo -e "${RED}Invalid selection.${RESET}"
            ;;
    esac

    echo
    read -rp "Press Enter to return to menu..."
done

