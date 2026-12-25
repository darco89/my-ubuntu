#!/usr/bin/env bash

################################################################
#   MY-UBUNTU Environment Variables                            #
# > ~/.bashrc was modified to source this script.              #
#   Keeps custom vars out of system files like ~/.bashrc       #
#   (Save with LF line endings, not CRLF, if edited on Win)    #
#==============================================================#

# Ubuntu system - apps installed
# > Hugging Face
alias hf="$HOME/AI/hugf-env/bin/hf"

# > My AI Hub @ Ubuntu [WSL2] ("/home/kaputzz" paths in UNIX)

## My AI Hub - Root
export UBUNTU_AI="/home/kaputzz/AI"
## AI Models - Storing AI GGUFs here
export UBUNTU_AI_MODELS="${UBUNTU_AI}/models"
## LLAMA.CPP - Official llama.cpp install
export LLAMA_CPP_HOME="${UBUNTU_AI}/llama.cpp"

# =============================================================#
# > Development System - Windows ~ "/mnt/k/Arco/"              #
# =============================================================#
# > [development/calling environment]                          #
#                                                              #
# > Instead of moving or releasing anything to Ubuntu, let     #
#   Ubuntu know about Windows working folders with variables.  #
#--------------------------------------------------------------#

# > Shared "AI HUB" (Windows directories)

## AI shared directory among agents
export AI_HOME_DIRECTORY="/mnt/k/Arco/Dev/AI-Hub"
## AI "dump" directory
export AI_BIN_DIRECTORY="${AI_HOME_DIRECTORY}/AI-bin"
## AI llama logs directory
export AI_MODELS_LOGS_DIR="${AI_HOME_DIRECTORY}/server-logs"

# > My Ubuntu Hub @ Windows directories ("/mnt" paths via WSL2)

## > This project root
export UBUNTU_HUB_HOME="/mnt/k/Arco/Dev/my-ubuntu"
## > Common scripts used by Ubuntu system
export UBUNTU_SCRIPTS="${UBUNTU_HUB_HOME}/system-scripts"
## > Apps root (this project apps / custom apps) for Ubuntu
export UBUNTU_APPS="${UBUNTU_HUB_HOME}/apps"

### - App: MULE - My Ubuntu Launchers Express
export MULE_HOME="${UBUNTU_APPS}/mule"

### - App: mylal - My Llama Agents Launcher
export MYLAL_HOME="${UBUNTU_APPS}/mylal"
### mylal: scripts to launch agents
export MYLAL_SCRIPTS_LAUNCH="${MYLAL_HOME}/scripts/launch"

### - App: mumon - My Ubuntu Monitor
export MUMON_HOME="${UBUNTU_APPS}/mumon"
### mumon: directory to store system snapshots
export MUMON_DIAGNOSIS_DIR="${AI_BIN_DIRECTORY}/snapshots"

### - App: devpg - Development Playground
export DEVPG_HOME="${UBUNTU_APPS}/devpg"
### devpg: directory where to browse scripts to execute
export DEVPG_SCRIPTS_DIR="${DEVPG_HOME}/scripts"