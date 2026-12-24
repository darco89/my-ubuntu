#!/usr/bin/env bash
# ================================================================#
# > Aliases to run Scripts (stored in Windows)                    #
#                                                                 #
#    ~/.bash_aliases was modified to be extended by this script.  #
# ================================================================#

# Ubuntu system - apps installed
### hugging face
alias hf="$HOME/AI/hugf-env/bin/hf"

# My Ubuntu Apps 
alias mule='bash "$UBUNTU_APPS/mule/ui/mule-app.sh"'
alias mumon='bash "$UBUNTU_APPS/mumon/ui/mumon-app.sh"'
alias devpg='bash "$DEVPG_HOME/ui/devpg-app.sh"'
alias mylal='bash "$MYLAL_HOME/ui/mylal-app.sh"'

## My Llama
### Launch Granite 4.2 3B Q4
alias granite42Q4='bash "$MYLAL_SCRIPTS_DIR/granite4.2-3B.sh"'
### Launch Granite 4.2 3B Q5
alias granite42Q5='bash "$MYLAL_SCRIPTS_DIR/granite4.2-3B-Q5.sh"'
### Launch Qwen 3.5 INSTRUCT 4B Q4 [STANDARD]
alias qwen35s='bash "$MYLAL_SCRIPTS_DIR/qwen3.5-4B.sh"'
alias log_qwen35s='bash "$MYLAL_SCRIPTS_DIR/qwen3.5-4B.sh" verb'
### Launch Qwen 3.5 INSTRUCT 4B Q4 [W/ VISION]
alias qwen35v='bash "$MYLAL_SCRIPTS_DIR/qwen3.5-4B-vision.sh"'
### Nanbeige
alias nanbeigeQ4='bash "$MYLAL_SCRIPTS_DIR/nanbeige4.3-3B-i1Q4.sh"'
alias nanbeigeQ5='bash "$MYLAL_SCRIPTS_DIR/nanbeige4.3-3B-i1Q5.sh"'
### Gemma4
alias gemma4s='bash "$MYLAL_SCRIPTS_DIR/gemma4-2B-Q5s.sh"'
### Gemma4vision
alias gemma4v='bash "$MYLAL_SCRIPTS_DIR/gemma4-2B-Q5v.sh"'

## Mumon 
### Save diagnostics snapshot
alias diagnosis-llama-ss='bash "$MUMON_DIAGNOSIS_DIR/llama-snapshot.sh"'