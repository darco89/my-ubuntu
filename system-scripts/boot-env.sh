#!/usr/bin/env bash

# ========================================================= #
#  Environment Variables for My Ubuntu (stored in Windows)  #
# ========================================================= #
#
# Windows Directories For Ubuntu & AI Models Workspaces
export AI_HOME_DIRECTORY="/mnt/k/Arco/Dev/AI-Hub"
export AI_BIN_DIRECTORY="${AI_HOME_DIRECTORY}/AI-bin"
export AI_MODELS_LOGS_DIR="${AI_HOME_DIRECTORY}/server-logs"
export LLAMA_DIAGNOSIS_DIR="${AI_BIN_DIRECTORY}/snapshots"
# Ubuntu Hub - apps, configs, etc
export UBUNTU_HUB_HOME="/mnt/k/Arco/Dev/my-ubuntu"
export UBUNTU_APPS="${UBUNTU_HUB_HOME}/apps"
export UBUNTU_SCRIPTS="${UBUNTU_HUB_HOME}/system-scripts"

# Apps specific
#
##llama.cpp
export LLAMA_APP_DIR="${UBUNTU_APPS}/llama"
export LLAMA_SCRIPTS_DIR="${LLAMA_APP_DIR}/scripts"
##development-playground
export DEVPG_APP_DIR="${UBUNTU_APPS}/dev-pg"
export DEVPG_SCRIPTS_DIR="${DEVPG_APP_DIR}/scripts"