#!/usr/bin/env bash
# =============================================================#
# > Environment Variables (target Windows)                     #
#                                                              #
#    ~/.bashrc was modified to be extended by this script.     #
# =============================================================#

# Windows workspaces for the AI Models

## Windows AI Hub Direcotry
export AI_HOME_DIRECTORY="/mnt/k/Arco/Dev/AI-Hub"
export AI_BIN_DIRECTORY="${AI_HOME_DIRECTORY}/AI-bin"
export AI_MODELS_LOGS_DIR="${AI_HOME_DIRECTORY}/server-logs"

# my-ubuntu's windows workspace

## This project root
export UBUNTU_HUB_HOME="/mnt/k/Arco/Dev/my-ubuntu"
## Apps root (this project apps)
export UBUNTU_APPS="${UBUNTU_HUB_HOME}/apps"
## Common scripts used by this proejct apps
export UBUNTU_SCRIPTS="${UBUNTU_HUB_HOME}/system-scripts"

# Apps specific
## MULE - My Ubuntu Launchers Express
export MULE_HOME="${UBUNTU_APPS}/mule"
## mylal - my llama agents launcher
export MYLAL_HOME="${UBUNTU_APPS}/mylal"
export MYLAL_SCRIPTS_DIR="${MYLAL_HOME}/scripts"
## mumon - my ubuntu monitor
export MUMON_DIAGNOSIS_DIR="${AI_BIN_DIRECTORY}/snapshots"
## development-playground
export DEVPG_HOME="${UBUNTU_APPS}/devpg"
export DEVPG_SCRIPTS_DIR="${DEVPG_HOME}/scripts"