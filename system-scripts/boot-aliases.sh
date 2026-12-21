# =======================================================#
# Aliases to run Scripts (stored in Windows)
# =======================================================#

# See variables pre-declared in boot-env.sh (.bashrc)

# Ubuntu system apps
### hugging face
alias hf="$HOME/AI/hugf-env/bin/hf"

# Ubuntu Apps 
alias mule='bash "$UBUNTU_APPS/mule/ui/mule-app.sh"'
alias mumon='bash "$UBUNTU_APPS/mumon/ui/mumon-main.sh"'
alias devpg='bash "$UBUNTU_APPS/dev-pg/ui/dev-playground.sh"'
alias myllama='bash "$LLAMA_APP_DIR/ui/llama-launcher.sh"'

# Llama launchers
### Launch GRANITE 4.2 3B Q4 [CODEKNITTLE AGENT]
alias granite42='bash "$LLAMA_SCRIPTS_DIR/granite4.2-3B.sh"'
### Launch QWEN 3.5 INSTRUCT 4B Q4 [STANDARD]
alias qwen35s='bash "$LLAMA_SCRIPTS_DIR/qwen3.5-4B.sh"'
alias log_qwen35s='bash "$LLAMA_SCRIPTS_DIR/qwen3.5-4B.sh" verb'
### Launch QWEN 3.5 INSTRUCT 4B Q4 [STANDARD W/ VISION]
alias qwen35v='bash "$LLAMA_SCRIPTS_DIR/qwen3.5-4B-vision.sh"'
### Nanbeige
alias nanbeigeQ4='bash "$LLAMA_SCRIPTS_DIR/nanbeige4.3-3B-i1Q4.sh"'
alias nanbeigeQ5='bash "$LLAMA_SCRIPTS_DIR/nanbeige4.3-3B-i1Q5.sh"'
### Gemma4
alias gemma4s='bash "$LLAMA_SCRIPTS_DIR/gemma4-2B-Q5s.sh"'
### Gemma4vision
alias gemma4v='bash "$LLAMA_SCRIPTS_DIR/gemma4-2B-Q5v.sh"'
# Other Llama Scripts 
### Save diagnostics snapshot
alias diagnosis-ss='bash "$LLAMA_SCRIPTS_DIR/llama-snapshot.sh"'