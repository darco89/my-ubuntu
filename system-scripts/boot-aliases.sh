#!/usr/bin/env bash
# ================================================================#
# > Aliases to run Scripts (stored in Windows)                    #
#                                                                 #
#    ~/.bash_aliases was modified to source this script.          #
# ================================================================#

# > My Ubuntu Apps 
## App: Mule
alias mule='bash "$UBUNTU_APPS/mule/mule-app.sh"'
## App: My Ubuntu Monitor
alias mumon='bash "$UBUNTU_APPS/mumon/ui/mumon-app.sh"'
## App: Dev Playground
alias devpg='bash "$DEVPG_HOME/ui/devpg-app.sh"'
## App: My Llama Agents Model Launcher
alias mylal='bash "$MYLAL_HOME/ui/mylal-app.sh"'

## -> App Mylal - My Llama Launchers
### Launch Nanbeige
alias nanbeigeQ4='bash "$MYLAL_SCRIPTS_LAUNCH/nanbeige4.3-3B-i1Q4.sh"'
alias nanbeigeQ5='bash "$MYLAL_SCRIPTS_LAUNCH/nanbeige4.3-3B-i1Q5.sh"'
### Launch Granite 4.2 3B Q5
alias granite42Q5='bash "$MYLAL_SCRIPTS_LAUNCH/granite4.2-3B-Q5.sh"'
### Launch Qwen 3.5 4B Q4 [W/ VISION]
alias qwen35v='bash "$MYLAL_SCRIPTS_LAUNCH/qwen3.5-4B-Q4-vision.sh"'
###Launch Qwen 3.5 4B Q5 [Text Only]
alias qwen35Q5='bash "$MYLAL_SCRIPTS_LAUNCH/qwen3.5-4B-Q5.sh"'
### Launch Gemma4vision
alias gemma4v='bash "$MYLAL_SCRIPTS_LAUNCH/gemma4-2B-Q5v.sh"'
### Launch Gemma4
alias gemma4s='bash "$MYLAL_SCRIPTS_LAUNCH/gemma4-2B-Q5s.sh"'
### Launch Qwen 3.5 INSTRUCT 4B Q4 [STANDARD]
alias qwen35s='bash "$MYLAL_SCRIPTS_LAUNCH/qwen3.5-4B.sh"'
### Launch Granite 4.2 3B Q4
alias granite42Q4='bash "$MYLAL_SCRIPTS_LAUNCH/granite4.2-3B-Q4.sh"'

## -> App Mumon - My Ubuntu Monitor

### Save diagnostics snapshot
alias diagnosis-llama-ss='bash "$MUMON_DIAGNOSIS_DIR/llama-snapshot.sh"'

# > Temp aliases
alias log_qwen35s='bash "$MYLAL_SCRIPTS_LAUNCH/qwen3.5-4B.sh" verb'