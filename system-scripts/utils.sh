#!/usr/bin/env bash

# Guard so it can be sourced multiple times safely
[[ -n "${COLORS_LOADED:-}" ]] && return
COLORS_LOADED=1

# Colors
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[1;33m'
export BLUE='\033[0;34m'
export PURPLE='\033[0;35m'
export CYAN='\033[0;36m'
export WHITE='\033[0;37m'
export GRAY='\033[1;30m'         # Bright Black = Dark Gray


# Text styles
export BOLD='\033[1m'
export DIM='\033[2m'
export UNDERLINE='\033[4m'
# Reset all Text attributes
export RESET='\033[0m'

# Optional helper functions
print_red()   { echo -e "${RED}$*${RESET}"; }
print_green() { echo -e "${GREEN}$*${RESET}"; }
# etc...