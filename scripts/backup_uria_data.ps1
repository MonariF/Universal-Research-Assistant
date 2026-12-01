# URIA local-data backup (Windows PowerShell)
# Run this script from the URIA project folder or pass -ProjectPath.
param(
    [string]$ProjectPath = (Split-Path -Parent $PSScriptRoot),
    [string]$BackupFolder = (Join-Path $env:USERPROFILE "Documents\URIA_Backups")
)

$ErrorActionPreference = "Stop"
$ProjectPath = (Resolve-Path $ProjectPath).Path
$DataPath = Join-Path $ProjectPath "data"

if (-not (Test-Path $DataPath -PathType Container)) {
    throw "URIA data folder not found: $DataPath. Run URIA at least once, then try again."
}

New-Item -ItemType Directory -Force -Path $BackupFolder | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$archive = Join-Path $BackupFolder "URIA_data_backup_$stamp.zip"
$tempRoot = Join-Path $env:TEMP ("URIA_backup_" + [guid]::NewGuid().ToString("N"))
$tempData = Join-Path $tempRoot "data"

try {
    New-Item -ItemType Directory -Force -Path $tempRoot | Out-Null
    Copy-Item -Path $DataPath -Destination $tempRoot -Recurse
    Compress-Archive -Path $tempData -DestinationPath $archive -CompressionLevel Optimal
    Write-Host ""
    Write-Host "URIA data backup created:" -ForegroundColor Green
    Write-Host $archive
    Write-Host "Keep this ZIP in a secure location. It may contain personal profiles, research records and archived application documents."
}
finally {
    if (Test-Path $tempRoot) {
        Remove-Item $tempRoot -Recurse -Force
    }
}
