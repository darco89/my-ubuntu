
#!/usr/bin/env bash

# PRELOAD

# load system utils (colors)
source "$UBUNTU_SCRIPTS/utils.sh"

# PREVALIDATIONS

# get proper launchers Scripts directory
START_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_DIR="$START_DIR/scripts"

# check llama.cpp is where predicted - launch from here.
cd "$HOME/AI/llama.cpp" || {
    echo "ERROR: Could not access llama.cpp directory."
    exec bash -l
}

# CONSTANTS

# MAP between 
    # ALIASES (key, ~/.bash_aliases alias) and
    # MODEL (value, any string) 
declare -A MODEL_NAME=(
    [granite42]="Granite 4.2 3B"
    [qwen35s]="Qwen3.5 4B (Text only)"
    [qwen35v]="Qwen3.5 4B (Vision - F16)"
    [gemma4s]="Gemma4 2B Q5 (Text only)"
    [gemma4v]="Gemma4 2B Q5 (Vision - F16"
    [nanbeigeQ4]="Nanbeige4.3 3B Q4"
    [nanbeigeQ5]="Nanbeige4.3 3B Q5"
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
    printf "${BLUE}=======================================================${RESET}\n"
    echo
    printf "          ${BOLD}LLAMA MODEL LAUNCHER${RESET}\n"
    echo
    printf "${BLUE}=======================================================${RESET}\n"
    if server_is_running; then
        if [[ -n "$active_model" ]]; then
            printf "  Server status: ${GREEN}RUNNING - %s${RESET}\n" "$active_model"
        else
            printf "  Server status: ${GREEN}RUNNING${RESET}\n"
        fi
    else
        active_model=""
        printf "  Server status: ${YELLOW}STOPPED${RESET}\n"
    fi
    printf "${CYAN}-------------------------------------------------------${RESET}\n"
    echo
    printf "  ${CYAN}1)${RESET} Start ${BOLD}Nanbeige4.3-3B-i1Q5 ${RESET}      ${YELLOW}(slow)${RESET}\n"
    printf "  ${CYAN}2)${RESET} Start ${BOLD}Nanbeige4.3-3B-i1Q4 ${RESET}      ${YELLOW}(slow++)${RESET}\n"
    printf "  ${CYAN}3)${RESET} Start ${GRAY}Granite 4.2 3B Q4_K_M ${RESET}    ${GREEN}(OK, fastest)${RESET}\n"
    printf "  ${CYAN}4)${RESET} Start ${GREEN}${DIM}Qwen3.5 4B S Q4_K_M ${RESET}      ${GREEN}(OK, fast)${RESET}\n"
    printf "  ${CYAN}5)${RESET} Start ${GREEN}${BOLD}Qwen3.5 4B V Q4/F16 ${RESET}      ${CYAN}${BOLD}(OK, Testing vision)${RESET}\n"
    printf "  ${CYAN}6)${RESET} Start ${BLUE}${BOLD}Gemma4-E2B-i1-Q5 ${RESET}         ${GREEN}(OK, fast)${RESET}\n"
    printf "  ${CYAN}7)${RESET} Start ${BLUE}${BOLD}Gemma4-E2B-i1-Q5 mmproj ${RESET}  ${CYAN}${BOLD}(OK, Testing vision)${RESET}\n"
    echo
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  9)${RESET} Go back to MULE            ${CYAN}(Exit to MULE)${RESET}\n"
    printf "${RED}${BOLD}  0)${RESET} Exit application           ${CYAN}(Go Back)${RESET}\n"
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    echo
    printf "${YELLOW}Select a command: ${RESET}"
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
            launch_server granite42
            ;;
        4)
            # alias: qwen35s
            launch_server qwen35s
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
