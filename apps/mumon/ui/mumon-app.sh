#!/usr/bin/env bash

# PRELOAD & PREVALIDATION
if [[ -z "${UBUNTU_SCRIPTS:-}" ]]; then
    echo "Error: UBUNTU_SCRIPTS is not set." >&2
    exit 1
fi

if [[ ! -f "$UBUNTU_SCRIPTS/utils.sh" ]]; then
    echo "Error: utils.sh not found at $UBUNTU_SCRIPTS/utils.sh" >&2
    exit 1
fi

# Pre load system utils
source "$UBUNTU_SCRIPTS/utils.sh"

clear
# ============================================================
# 3. Define monitoring commands
# ============================================================

monitor_system() {
    printf "${CYAN}SYSTEM MEMORY${RESET}\n"
    echo "Physical RAM and swap usage:"
    free -h

    echo
    printf "${CYAN}SYSTEM LOAD${RESET}\n"
    echo "Current uptime and system load averages (1, 5, 15 minutes):"
    uptime

    echo
    printf "${CYAN}LLAMA SERVER${RESET}\n"
    echo "CPU%, RAM%, resident memory (RSS), threads and elapsed runtime:"
    ps -C llama-server -o pid,%cpu,%mem,rss,nlwp,etime
}

monitor_memory() {

    printf "${CYAN}MEMORY DETAILS${RESET}\n"
    echo "Detailed kernel memory statistics (values in kB):"
    head -15 /proc/meminfo

    echo
    printf "${CYAN}SWAP DEVICES${RESET}\n"
    echo "Configured swap devices and their usage:"
    
    printf "${CYAN}MEMORY OVERVIEW${RESET}\n"
    echo "Physical RAM and swap usage:"

    echo
    free -h
    swapon --show
}

monitor_cpu() {
    printf "${CYAN}SYSTEM LOAD${RESET}\n"
    echo "Uptime and load averages (1, 5, 15 minutes):"
    uptime

    echo
    printf "${CYAN}CPU AND PROCESS ACTIVITY${RESET}\n"
    echo "Current CPU utilization and top running processes:"
    top -b -n 1 | head -20
}

monitor_llama() {
    printf "${CYAN}LLAMA SERVER PROCESS${RESET}\n"
    echo "PID, parent PID, CPU%, RAM%, RSS, threads, runtime, state and command:"
    ps -C llama-server -o pid,ppid,%cpu,%mem,rss,nlwp,etime,stat,cmd
}

monitor_snapshot() {
    if bash -lic 'alias diagnosis-llama-ss' &>/dev/null; then
        bash -lic 'diagnosis-llama-ss'
    else
        printf "${RED}Snapshot alias diagnosis-llama-ss not found.${RESET}\n"
    fi
}
# ============================================================
# 4. Check llama-server
# ============================================================

check_server() {
    server_pid=$(pgrep -x llama-server)

    if [ -n "$server_pid" ]; then
        printf "${GREEN}llama-server detected (PID: ${server_pid//$'\n'/, })${RESET}\n"
    else
        printf "${YELLOW}${DIM}No llama-server process detected.${RESET}\n"
    fi
}


# ============================================================
# 2. Monitoring menu  > 25 lines screen - ideal.
# ============================================================

clear

while true; do
    clear
    echo
    printf "${YELLOW}${DIM}=======================================================${RESET}\n"
    printf "                ${BOLD}UBUNTU MONITOR ${RESET}\n"
    printf "${YELLOW}${DIM}=======================================================${RESET}\n"
    echo
    printf "${YELLOW} System monitoring ${RESET}\n"
    printf "${CYAN}${BOLD}  1)${RESET} System overview        ${CYAN}(free -h & llama ps)${RESET}\n"  
    printf "${CYAN}${BOLD}  2)${RESET} CPU Information        ${CYAN}(lscpu)${RESET}\n"
    printf "${CYAN}${BOLD}  3)${RESET} CPU monitor            ${CYAN}(top running)${RESET}\n" 
    printf "${CYAN}${BOLD}  4)${RESET} GPU monitor            ${CYAN}(nvidia-smi)${RESET}\n"
    printf "${CYAN}${BOLD}  5)${RESET} Memory monitor         ${CYAN}(swapon --show)${RESET}\n"
    printf "${CYAN}${BOLD}  6)${RESET} Memory and swap        ${CYAN}(free -h)${RESET}\n"
  #  printf "${YELLOW}-------------------------------------------------------${RESET}\n"
    echo
    printf "${YELLOW} Llama process monitoring ${RESET}\n     " & check_server
    echo
    printf "${CYAN}${BOLD}  7)${RESET} System snapshot\n"
    printf "${CYAN}${BOLD}  8)${RESET} Llama-server process\n"
    echo
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  9)${RESET} Go back to MULE        ${CYAN}(Exit to MULE)${RESET}\n"
    printf "${RED}${BOLD}  0)${RESET} Exit application       ${CYAN}(Go Back)${RESET}\n"
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    echo
    printf "${YELLOW}Select a command: ${RESET}"
    read -r choice

    case "$choice" in
        1) 
            clear
            printf "${YELLOW}System Info${RESET}\n"
            monitor_system ;;
        2)
            clear
            printf "${YELLOW}CPU Information:${RESET}\n"
            lscpu ;;
        3) 
            clear
            printf "${YELLOW}CPU Monitor${RESET}\n"
            monitor_cpu ;;
        4) 
            clear
            printf "${YELLOW}Watching GPU...${RESET}\n"
            watch -n 2 nvidia-smi ;;
        5) 
            clear
            printf "${YELLOW} Memory Monitor:${RESET}\n"
            monitor_memory ;;
       
        6) 
            clear
            printf "${YELLOW}Memory and swap (free -h):${RESET}\n"
            free -h ;;
        7) 
            clear
            printf "${YELLOW}Taking Snapshot...${RESET}\n"
            monitor_snapshot ;;
        8)
            clear
            printf "${YELLOW}Monitoring Llama...${RESET}\n"
            monitor_llama ;;
        9)
            clear
            printf "${GREEN}Closing Monitor...${RESET}\n"
            bash -lic mule ;;
        0)
            clear
            printf "${GREEN}Entering Ubuntu Shell...${RESET}\n"
            exec bash -li ;;    
        *)
            echo
            printf "${RED}Invalid selection.${RESET}\n" ;;
    esac

    echo
    printf "${YELLOW}Press any key to return to the menu...${RESET}\n"
    read -n 1 -s -r
done

