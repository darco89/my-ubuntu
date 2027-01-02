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
# > 25 lines screen - ideal.
show_main_menu(){
echo
    printf "${YELLOW}=======================================================${RESET}\n"
    echo
    printf "${CYAN}${BOLD}   MULE${RESET} - ${BOLD} MY UBUNTU'S LAUNCHERS EXPRESS ${RESET} \n"
    echo
    printf "${YELLOW}=======================================================${RESET}\n"
    echo
    printf "${YELLOW}${BOLD} Ubuntu system information ${RESET}\n"
    printf "${CYAN}${BOLD}  1)${RESET} Edit aliases     ${CYAN}(code ~/.bash_aliases)${RESET}\n"
    printf "${CYAN}${BOLD}  2)${RESET} WSL information  ${CYAN}(uname -a, nproc)${RESET}\n"
    printf "${CYAN}${BOLD}  3)${RESET} CPU Processes    ${CYAN}(htop)${RESET}\n"
    echo
    printf "${YELLOW}${BOLD} Apps on Ubuntu ${RESET}\n"
    printf "${CYAN}${BOLD}  4)${RESET} System Monitor   ${CYAN}(App My-Monitor - custom Screen)${RESET}\n"
    printf "${CYAN}${BOLD}  5)${RESET} Llama Launcher   ${CYAN}(App llama.cpp - custom Screen)${RESET}\n"
    echo
    printf "${YELLOW}${BOLD} Developers playground ${RESET}\n"
    printf "${YELLOW}  8)${RESET} Unix Playground ${YELLOW}[WIP] ${CYAN}(Developers playground)${RESET}\n"
    echo
    echo
    printf "${YELLOW}-------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  0)${RESET} Enter Ubuntu shell ${CYAN}(Exit MULE)${RESET}\n"
    printf "${YELLOW}-------------------------------------------------------${RESET}\n"
    echo
}

while true; do
    clear
    show_main_menu

    printf "${YELLOW}${BOLD}Select a command: ${RESET}"
    read -r choice

    case "$choice" in
        1) 
            printf "${GREEN}Opening Visual Studio Code...${RESET}\n"
            code ~/.bash_aliases
            ;;

        2)
            printf "${CYAN}WSL Information:${RESET}\n"
            uname -a
            echo "Available processors: $(nproc)"
            ;;
    
        3) 
            printf "${RED}CPU Processes Information:${RESET}\n"
            htop
            ;;
        4) 
            printf "${YELLOW}Starting System Monitor...${RESET}\n"
            exec bash -lic mumon
            ;;
    
        5)
            printf "${YELLOW}Starting Llama Launcher...${RESET}\n"
            exec bash -lic mylal
            ;;
        8)
            printf "${YELLOW}Starting Developer Playground...${RESET}\n"
            exec bash -lic devpg
            ;;
        0) 
            clear
            printf "${GREEN}Entering Ubuntu Shell...${RESET}\n"
            exec bash -l
            ;;
        *) 
            printf "${RED}Invalid selection. Please try again.${RESET}\n"
            ;;
    esac

    echo
    printf "${YELLOW}Press any key to return to the menu...${RESET}\n"
    read -n 1 -s -r
done
