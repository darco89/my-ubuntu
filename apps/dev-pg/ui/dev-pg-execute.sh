
#!/usr/bin/env bash

# PRELOAD
source "$UBUNTU_SCRIPTS/utils.sh"

# PATHS
START_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_DIR="$DEVPG_SCRIPTS_DIR"
DISPLAY_DIR="${SCRIPT_DIR#"$UBUNTU_APPS"}"

# SUPPORTED SCRIPT TYPES
declare -A INTERPRETERS=(
    [sh]="bash"
    [bash]="bash"
    [py]="python3"
    [pl]="perl"
    [rb]="ruby"
    [js]="node"
    [mjs]="node"
    [cjs]="node"
    [php]="php"
    [lua]="lua"
    [ps1]="pwsh"
    [r]="Rscript"
    [awk]="awk"
)

SCRIPT_FILES=()
SCRIPT_NAMES=()

# ============================================================
# Script discovery
# ============================================================

discover_scripts() {
    SCRIPT_FILES=()
    SCRIPT_NAMES=()

    [[ -d "$SCRIPT_DIR" ]] || return

    while IFS= read -r -d '' file; do
        filename="$(basename "$file")"
        extension="${filename##*.}"
        extension="${extension,,}"

        interpreter="${INTERPRETERS[$extension]:-}"

        [[ -n "$interpreter" ]] || continue
        command -v "$interpreter" >/dev/null 2>&1 || continue

        SCRIPT_FILES+=("$file")
        SCRIPT_NAMES+=("$filename")

    done < <(find "$SCRIPT_DIR" -maxdepth 1 -type f -print0 | sort -z)
}

# ============================================================
# Execute selected script
# ============================================================

execute_script() {
    local file="$1"
    local extension="${file##*.}"
    extension="${extension,,}"

    local -a params=()

    echo
    printf "${CYAN}Selected: ${BOLD}%s${RESET}\n" "$(basename "$file")"
    echo
    printf "${YELLOW}Enter parameters, one per line.${RESET}\n"
    printf "${YELLOW}Press ENTER on an empty line to finish.${RESET}\n"

    while true; do
        local parameter

        printf "${CYAN}> ${RESET}"
        IFS= read -r parameter || break

        [[ -z "$parameter" ]] && break
        params+=("$parameter")
    done

    echo
    printf "${GREEN}Executing script...${RESET}\n"
    echo "-------------------------------------------------------"

    case "$extension" in
        sh|bash) bash -lic '"$@"' _ "$file" "${params[@]}" ;;
        py)      python3 "$file" "${params[@]}" ;;
        pl)      perl "$file" "${params[@]}" ;;
        rb)      ruby "$file" "${params[@]}" ;;
        js|mjs|cjs) node "$file" "${params[@]}" ;;
        php)     php "$file" "${params[@]}" ;;
        lua)     lua "$file" "${params[@]}" ;;
        ps1)     pwsh -File "$file" "${params[@]}" ;;
        r)       Rscript "$file" "${params[@]}" ;;
        awk)     awk -f "$file" "${params[@]}" ;;
    esac

    local exit_code=$?

    echo "-------------------------------------------------------"
    printf "Exit code: %s\n" "$exit_code"
}

# ============================================================
# Main menu
# ============================================================

while true; do
    clear
    echo
    printf "${BLUE}=======================================================${RESET}\n"
    echo
    printf "                 ${BOLD}SCRIPT EXECUTOR${RESET}\n"
    echo
    printf "${BLUE}=======================================================${RESET}\n"
    echo

    printf "${YELLOW} Script directory: ${RESET}%s\n" "$DISPLAY_DIR"
    echo

    discover_scripts

    printf "${CYAN} Available scripts ${RESET}\n"
    echo

    if [[ ${#SCRIPT_FILES[@]} -eq 0 ]]; then
        printf "${YELLOW}No supported scripts found.${RESET}\n"
    else
        for i in "${!SCRIPT_FILES[@]}"; do
            printf "  ${CYAN}%2d)${RESET} %s\n" "$((i + 1))" "${SCRIPT_NAMES[$i]}"
        done
    fi

    echo
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    printf "${RED}${BOLD}  9)${RESET} Go back to Developer Playground\n"
    printf "${RED}${BOLD}  0)${RESET} Exit application\n"
    printf "${YELLOW}${DIM}-------------------------------------------------------${RESET}\n"
    echo

    printf "${YELLOW}Select a command: ${RESET}"
    read -r choice

    case "$choice" in
        9)
            exec bash "$START_DIR/dev-playground.sh"
            ;;
        0)
            clear
            exec bash -li
            ;;
        *)
            if [[ "$choice" =~ ^[0-9]+$ ]] &&
               (( choice >= 1 && choice <= ${#SCRIPT_FILES[@]} )); then

                execute_script "${SCRIPT_FILES[$((choice - 1))]}"

            else
                printf "\n${RED}Invalid selection.${RESET}\n"
            fi
            ;;
    esac

    echo
    printf "${YELLOW}Press any key to return to the menu...${RESET}\n"
    read -n 1 -s -r
done
