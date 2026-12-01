# Restore URIA local data from a backup ZIP (Windows PowerShell)
# Run this script from the URIA project folder or pass -ProjectPath.
param(
    [Parameter(Mandatory = $true)]
    [string]$BackupZip,
    [string]$ProjectPath = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$ProjectPath = (Resolve-Path $ProjectPath).Path
$BackupZip = (Resolve-Path $BackupZip).Path

if (-not (Test-Path $BackupZip -PathType Leaf)) {
    throw "Backup ZIP not found: $BackupZip"
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead($BackupZip)
try {
    $hasData = $zip.Entries | Where-Object { $_.FullName -match '^data/' } | Select-Object -First 1
    if (-not $hasData) {
        throw "This archive does not contain the expected data/ folder. Nothing was restored."
    }
}
finally {
    $zip.Dispose()
}

$targetData = Join-Path $ProjectPath "data"
if (Test-Path $targetData) {
    $answer = Read-Host "The current data folder will be moved to data_before_restore_$(Get-Date -Format yyyyMMdd_HHmmss). Continue? (Y/N)"
    if ($answer -notin @("Y", "y", "YES", "yes")) {
        Write-Host "Restore cancelled. No files changed."
        exit 0
    }
    $safetyCopy = Join-Path $ProjectPath ("data_before_restore_" + (Get-Date -Format "yyyyMMdd_HHmmss"))
    Move-Item -Path $targetData -Destination $safetyCopy
    Write-Host "Previous data preserved at: $safetyCopy"
}

try {
    Expand-Archive -LiteralPath $BackupZip -DestinationPath $ProjectPath -Force
    if (-not (Test-Path $targetData -PathType Container)) {
        throw "Extraction finished but the data folder was not found at the expected location."
    }
    Write-Host "URIA data restored successfully to: $targetData" -ForegroundColor Green
    Write-Host "Start URIA and check your projects, profile and archived documents."
}
catch {
    Write-Error "Restore failed: $_"
    Write-Host "If a previous data folder was moved, it remains in the project folder as data_before_restore_*."
    throw
}
