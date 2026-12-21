
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$SourceFolder,

    [Parameter(Mandatory = $true, Position = 1)]
    [string[]]$ExclusionList
)

$rootDir = (Resolve-Path -LiteralPath $SourceFolder).Path

function Get-FolderTree {
    param([string]$FolderPath)

    $subfolders = @()
    $sizeInBytes = 0

    foreach ($file in Get-ChildItem -LiteralPath $FolderPath -File -Force) {
        $sizeInBytes += $file.Length
    }

    foreach ($folder in Get-ChildItem -LiteralPath $FolderPath -Directory -Force) {
        if ($ExclusionList -contains $folder.Name) {
            continue
        }

        $child = Get-FolderTree -FolderPath $folder.FullName
        $subfolders += $child
        $sizeInBytes += $child.SizeBytes
    }

    [PSCustomObject]@{
        FolderName = Split-Path -Leaf $FolderPath
        FullPath   = $FolderPath
        SizeMB     = [math]::Round($sizeInBytes / 1MB, 2)
        SizeBytes  = $sizeInBytes
        Subfolders = $subfolders
    }
}

Write-Host "Starting recursive scan of: $rootDir"
$result = Get-FolderTree -FolderPath $rootDir
$options = [System.Text.Json.JsonSerializerOptions]::new()
$options.WriteIndented = $true
$options.IndentSize = 2
$jsonInput = $result | ConvertTo-Json -Depth 100

$document = [System.Text.Json.JsonDocument]::Parse($jsonInput)
$options = [System.Text.Json.JsonSerializerOptions]::new()
$options.WriteIndented = $true
$options.IndentSize = 2
$json = [System.Text.Json.JsonSerializer]::Serialize($document.RootElement, $options)
$document.Dispose()
$json | Tee-Object -FilePath (Join-Path $rootDir "folder-tree.json")