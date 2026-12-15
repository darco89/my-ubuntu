
# ============================================================
# 1. Initialize Cmder PowerShell environment
# ============================================================

$cmderProfile = Join-Path $env:ConEmuDir '..\profile.ps1'
if (Test-Path -LiteralPath $cmderProfile) {
    Import-Module -Name $cmderProfile
}


# ============================================================
# 2. Check whether a TCP port is accepting connections
# ============================================================

function Test-TcpPort {
    param([int]$Port)

    $client = New-Object System.Net.Sockets.TcpClient
    $async = $null

    try {
        $async = $client.BeginConnect('127.0.0.1', $Port, $null, $null)

        if (-not $async.AsyncWaitHandle.WaitOne(750)) {
            return $false
        }

        $client.EndConnect($async)
        return $true
    }
    catch {
        return $false
    }
    finally {
        if ($async) {
            $async.AsyncWaitHandle.Close()
        }

        $client.Close()
    }
}


# ============================================================
# 3. Display welcome message
# ============================================================

Write-Host ''
Write-Host 'Hello! Welcome to the Granite 4.2 8B CLI console.' -ForegroundColor Cyan
Write-Host ''
Write-Host 'Model: Granite-4.2-8B-Q4_K_M'
Write-Host 'Execution environment: Ubuntu WSL2'
Write-Host ''


# ============================================================
# 4. Check whether llama-server is already running
# ============================================================

$serverRunning = Test-TcpPort -Port 8080

if ($serverRunning) {
    Write-Warning 'A service is already listening on port 8080.'
    Write-Warning 'Launching another model instance may exhaust available GPU memory.'
    Write-Host ''
}


# ============================================================
# 5. Ask whether to launch llama-cli
# ============================================================

$answer = Read-Host 'Would you like to launch llama-cli in this console? [y/N]'

if ($answer -match '^(y|yes)$') {

    Write-Host ''
    Write-Host 'Starting interactive Granite session...' -ForegroundColor Green

    # Execute llama-cli in WSL.
    # After it exits, display its exit code and open an
    # interactive Ubuntu shell in this same console.

    #$llamaCliSessionCommand = './build/bin/llama-cli -m /home/kaputzz/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf --n-gpu-layers 20 --ctx-size 8192 --threads 6 --batch-size 128 --ubatch-size 128; cliExitCode=$?; printf "\nllama-cli exited with code: %s\n" "$cliExitCode"; echo; exec bash -l'
    $llamaCliSessionCommand = './build/bin/llama-cli -m /home/kaputzz/AI/models/Granite-4.2-8B/granite-4.2-8b-Q4_K_M.gguf -ngl 32 -c 8192 -ctk q8_0 -ctv q8_0 -fa on --jinja --no-reasoning-preserve; cliExitCode=$?; printf "\nllama-cli exited with code: %s\n" "$cliExitCode"; echo; exec bash -l'
    & wsl.exe --distribution Ubuntu --cd /home/kaputzz/AI/llama.cpp --exec bash -lc $llamaCliSessionCommand

}
else {

    Write-Host 'llama-cli was not started.'

    # ========================================================
    # 6. Open an interactive Ubuntu shell
    # ========================================================

    Write-Host ''
    Write-Host 'Opening Ubuntu...' -ForegroundColor Green

    & wsl.exe --distribution Ubuntu --cd /mnt/k/Arco/Dev --exec bash -l
}
