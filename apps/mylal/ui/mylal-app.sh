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

# get proper launchers Scripts directory
# START_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# SCRIPT_DIR="$START_DIR/scripts"

# check llama.cpp is where predicted - launch from here.
cd "$HOME/AI/llama.cpp" || {
    echo "ERROR: Could not access llama.cpp directory."
    exec bash -l
}

# MAP between 
    # ALIASES (key, ~/.bash_aliases alias) and
    # MODEL (value, any string) 
declare -A MODEL_NAME=(
    [granite42Q4]="Granite 4.2 3B Q4"
    [granite42Q5]="Granite 4.2 3B Q5"
    [qwen35v]="Qwen3.5 4B (Vision - F16)"
    [gemma4v]="Gemma4 2B Q5 (Vision - F16"
    [nanbeigeQ4]="Nanbeige4.3 3B Q4"
    [nanbeigeQ5]="Nanbeige4.3 3B Q5"
  # Demoted models - not in use
    [gemma4s]="Gemma4 2B Q5 (Text only)"
    [qwen35s]="Qwen3.5 4B (Text only - Twoodys)"
)

# ============================================================
# Server status
# ============================================================

server_is_running() {
    timeout 1 bash -c 'echo > /dev/tcp/127.0.0.1/8080' 2>/dev/null
}

active_model=""

# ============================================================
# Launch server in a new Cmder tab
# ============================================================

launch_server() {
    local key="$1"
    local model_name="${MODEL_NAME[$key]}"
    local command_name="$key"

    if server_is_running; then
        printf "\n${YELLOW}A server is already accepting connections on port 8080.${RESET}\n"
        echo "Stop the existing server before starting another model."
        return
    fi

    active_model="$model_name"
    printf "\n${GREEN}Starting ${model_name} in a new Cmder tab...${RESET}\n"
    # launch server in new tab 
    ConEmu.exe -cmd -new_console:t:"$model_name" "bash -lic '$command_name'"

}

# ============================================================
# Main menu
# ============================================================

while true; do
    clear
    echo
    printf "${BLUE}==========================================================${RESET}\n"
    echo
    printf "        ${BOLD}MYLAL - MY LLAMA AGENT-MODELS LAUNCHER${RESET}\n"
    echo
    printf "${BLUE}==========================================================${RESET}\n"
    if server_is_running; then
        if [[ -n "$active_model" ]]; then
            printf "  Server status: ${GREEN}RUNNING - %s${RESET}\n" "$active_model"
        else
            printf "  Server status: ${GREEN}RUNNING${RESET}\n"
        fi
    else
        active_model=""
        printf "  ${YELLOW}${BOLD}Server status:${RESET} ${YELLOW}STOPPED${RESET}\n"
    fi
    printf "${CYAN}----------------------------------------------------------${RESET}\n"
    echo
    printf "  ${CYAN}1)${RESET} Start ${BOLD}Nanbeige4.3 3B i1Q5 ${RESET}           ${YELLOW}${BOLD}(Good but slow)${RESET}\n"
    printf "  ${CYAN}2)${RESET} Start ${BOLD}Nanbeige4.3 3B i1Q4 ${RESET}           ${YELLOW}${BOLD}(slow++)${RESET}\n"
    printf "  ${CYAN}3)${RESET} Start ${GRAY}Granite 4.2 3B Q4_K_M ${RESET}         ${GREEN}(testing - coder)${RESET}\n"
    printf "  ${CYAN}4)${RESET} Start ${GRAY}Granite 4.2 3B Q5 iMatrix ${RESET}     ${GREEN}(daily driver - coder)${RESET}\n"
  #  printf "  ${CYAN}4)${RESET} Start ${GREEN}Twoodys' Qwen3.5 4B Q4_K_M ${RESET}             ${GREEN}(standard)${RESET}\n"
    printf "  ${CYAN}5)${RESET} Start ${GREEN}${BOLD}Qwen3.5 4B Q4 | mmproj F16 ${RESET}    ${CYAN}${BOLD}(for vision)${RESET}\n"
  #  printf "  ${CYAN}6)${RESET} Start ${BLUE}${BOLD}Gemma4-E2B i1 Q5 ${RESET}             ${GREEN}(standard)${RESET}\n"
    printf "  ${CYAN}7)${RESET} Start ${BLUE}${BOLD}Gemma4-E2B i1 Q5 | mmproj F16${RESET}  ${CYAN}${BOLD}(vision+audio)${RESET}\n"
    echo
    printf "${YELLOW}----------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  9)${RESET} Go back to MULE            ${CYAN}(Exit to MULE)${RESET}\n"
    printf "${RED}${BOLD}  0)${RESET} Exit application           ${CYAN}(Go Back)${RESET}\n"
    printf "${YELLOW}----------------------------------------------------------${RESET}\n"
    echo
    printf "${YELLOW}${BOLD}Select a command: ${RESET}"
    read -r choice

    case "$choice" in
        1)
            # alias: nanbeigeQ5
            launch_server nanbeigeQ5
            ;;
        2)
            # alias: nanbeigeQ4
            launch_server nanbeigeQ4
            ;;
        3)
            # alias: granite42
            launch_server granite42Q4
            ;;
        4)
            # alias: graniteQ5
            launch_server granite42Q5
            ;;
        5)
            # alias: qwen35v
            launch_server qwen35v
            ;;

        6)
            # alias: nanbeige
            launch_server gemma4s
            ;;

        7)
            # alias: nanbeige
            launch_server gemma4v
            ;;
            
        # 8)
        #     # alias: qwen35s
        #     launch_server qwen35s
        #     ;;
        
        9)
            clear
            bash -lic mule
            ;;
        0)
            clear
            exec bash -li
            ;;
        *)
            printf "\n${RED}Invalid selection.${RESET}"
            ;;
    esac

    echo
    printf "${YELLOW}Press any key to return to the menu...${RESET}\n"
    read -n 1 -s -r
done
