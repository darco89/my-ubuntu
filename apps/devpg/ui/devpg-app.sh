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

# PRELOAD
source "$UBUNTU_SCRIPTS/utils.sh"

# PATHS
START_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# ============================================================
# Main menu
# ============================================================

while true; do
    clear
    echo
    printf "${BLUE}=======================================================${RESET}\n"
    echo
    printf "              ${BOLD}DEVELOPER PLAYGROUND${RESET}\n"
    echo
    printf "${BLUE}=======================================================${RESET}\n"
    echo

    printf "${YELLOW} Developer tools ${RESET}\n"
    printf "${CYAN}${BOLD}  1)${RESET} Execute script       ${CYAN}(Run scripts from Windows)${RESET}\n"

    echo
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  9)${RESET} Go back to MULE       ${CYAN}(Exit to MULE)${RESET}\n"
    printf "${RED}${BOLD}  0)${RESET} Exit application      ${CYAN}(Enter Ubuntu shell)${RESET}\n"
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    echo

    printf "${YELLOW}Select a command: ${RESET}"
    read -r choice

    case "$choice" in
        1)
            exec bash "$START_DIR/devpg-execute.sh"
            ;;
        9)
            clear
            exec bash -lic mule
            ;;
        0)
            clear
            exec bash -li
            ;;
        *)
            printf "\n${RED}Invalid selection.${RESET}\n"
            ;;
    esac

    echo
    printf "${YELLOW}Press any key to return to the menu...${RESET}\n"
    read -n 1 -s -r
done
