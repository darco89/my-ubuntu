$cmderProfile = Join-Path $env:ConEmuDir '..\profile.ps1'

if (Test-Path -LiteralPath $cmderProfile) {
    Import-Module -Name $cmderProfile
}

# Change scripts origin in `~/.bash_aliases`
#$startupScript = '/mnt/k/Arco/Dev/my-ubuntu/scripts/ubuntu-startup.sh'
$aliasUbuntu = 'ubuntu-start'
#$ubuntuCommand = "source $aliasUbuntu"

Write-Host ''
Write-Host 'Hello! Welcome to your Ubuntu console.' -ForegroundColor Cyan
Write-Host ''
Write-Host 'Installed WSL distributions:'
wsl.exe --list --verbose
Write-Host ''
Write-Host ''
Write-Host 'Launching Ubuntu...' -ForegroundColor Green
            & wsl.exe --distribution Ubuntu --cd /home/kaputzz --exec bash -lic $aliasUbuntu