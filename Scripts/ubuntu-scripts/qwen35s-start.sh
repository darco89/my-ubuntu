
#!/usr/bin/env bash
#
# This script launches 
#   (*) Qwen3.5 4B (Q4 Standard)
#   ( ) Qwen3.5 4B (Q4 Standard + Vision - F16)
#   ( NOT IMPLEMENTED ) Qwen3.5 4B (Q4 Vision - Q8_0)
# ============================================================
# 1. Initialize llama.cpp environment
# ============================================================

cd "$HOME/AI/llama.cpp" || {
    echo "ERROR: Could not access llama.cpp directory."
    exec bash -l
}

# ============================================================
# 2. Define llama-server base command
# ============================================================

llama_server_command=(
    ./build/bin/llama-server
    -m "$HOME/AI/models/Qwen3.5-4B/twoodys/Qwen3.5-4B-Q4_K_M.gguf"
    --host 127.0.0.1
    --port 8080
    -ngl 99 -c 8192
    -np 1
    -fa on
    --jinja
)

# ============================================================
# 3. Check server status
# ============================================================

server_is_running() {
    timeout 1 bash -c 'echo > /dev/tcp/127.0.0.1/8080' 2>/dev/null
}

# ============================================================
# 4. Display server menu
# ============================================================

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
RESET='\033[0m'

while true; do

    echo
    echo -e "${BLUE}========================================${RESET}"
    echo -e "          ${GREEN}Qwen3.5 4B - Server${RESET}"
    echo -e "${BLUE}========================================${RESET}"

    if server_is_running; then
        echo -e "  Server status: ${GREEN}RUNNING${RESET}"
    else
        echo -e "  Server status: ${YELLOW}STOPPED${RESET}"
    fi

    echo -e "${CYAN}----------------------------------------${RESET}"
    echo -e "  ${GREEN}1)${RESET} Start Qwen3.5 4B (Text only)"
    echo
    echo -e "  ${CYAN}2)${RESET} Start Qwen3.5 4B (Vision - F16)"
    echo -e "  ${YELLOW}3)${RESET} Start Qwen3.5 4B (Vision - Q8_0)"
    echo "  8) WSL information"
    echo "  0) Enter Ubuntu shell"
    echo -e "${BLUE}========================================${RESET}"

    echo -n "Select a command: "
    read -r choice

    case "$choice" in

        1|2|3)
            if server_is_running; then
                echo -e "\n${YELLOW}A server is already accepting connections on port 8080.${RESET}"
                echo "No second instance will be started."
            else
                command_to_run=("${llama_server_command[@]}")

                case "$choice" in
                    1)  
                    # STANDARD WITH VISION
                        echo -e "\n${GREEN}Starting Qwen3.5 4B (Text only)...${RESET}\n"
                        ;;
                    2)  
                    # STANDARD WITH VISION
                        echo -e "\n${GREEN}Starting Qwen3.5 4B (Vision - F16)...${RESET}\n"
                        command_to_run+=(
                            --mmproj "$HOME/AI/models/Qwen3.5-4B/mmproj-F16.gguf"
                            --image-min-tokens 2048
                        )
                        ;;
                    3)
                    # Q8 WITH VISION [TO DO]
                        echo -e "\n${RED}Can not start Qwen3.5 4B (TO DO)...${RESET}\n"
                        # command_to_run+=(
                        #     --mmproj "$HOME/AI/models/Qwen3.5-4B/mmproj-Q8_0.gguf"
                        #     --image-min-tokens 1024 
                        # )
                        echo
                        echo -e "\n${RED}Invalid selection.${RESET}"
                        ;;
                esac

                "${command_to_run[@]}"
                server_exit_code=$?

                echo
                echo -e "${YELLOW}llama-server exited with code: ${server_exit_code}${RESET}"
            fi
            ;;

        8)
            echo -e "\n${CYAN}WSL System Information${RESET}"
            uname -a
            echo "Available processors: $(nproc)"
            ;;

        0)
            echo -e "\n${GREEN}Entering Ubuntu shell...${RESET}"
            bash -l
            ;;

        *)
            echo -e "\n${RED}Invalid selection.${RESET}"
            ;;

    esac

    echo
    read -n 1 -s -r -p "Press any key to return to the menu..."
    echo

done
