# ============================================================
# 1. Initialize Cmder PowerShell environment
# ============================================================

$cmderProfile = Join-Path $env:ConEmuDir '..\profile.ps1'
if (Test-Path -LiteralPath $cmderProfile) {
    Import-Module -Name $cmderProfile
}

Write-Host ''
Write-Host 'Hello! Welcome to your llama-server console.' -ForegroundColor Cyan
Write-Host ''

# ============================================================
# 2. Launch llama-server startup script
# ============================================================
# Change scripts origin in `~/.bash_aliases`
#$startupScript = '/mnt/k/Arco/Dev/Projects/ai_models/aux-scripts/llama-start.sh'
$aliasStartLlama = 'llama-launcher'
wsl.exe --distribution Ubuntu --cd /home/kaputzz/AI/llama.cpp --exec bash -lic $aliasStartLlama