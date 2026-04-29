# ===================================================
# Windows Utilities for System Optimizer Toolkit
# ===================================================

function Write-Log {
    param (
        [string]$Message,
        [string]$Level = "INFO"
    )
    $LogDir = Join-Path -Path $PSScriptRoot -ChildPath "..\logs"
    if (-not (Test-Path $LogDir)) {
        New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
    }
    $DateStr = Get-Date -Format "yyyy-MM-dd"
    $TimeStr = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $LogFile = Join-Path -Path $LogDir -ChildPath "optimization_$DateStr.log"
    $LogEntry = "[$TimeStr] [$Level] $Message"
    Add-Content -Path $LogFile -Value $LogEntry
}

function Show-Header {
    param ([string]$Title)
    Clear-Host
    Write-Host "===================================================" -ForegroundColor Cyan
    Write-Host "   $Title" -ForegroundColor White -BackgroundColor DarkBlue
    Write-Host "===================================================" -ForegroundColor Cyan
    Write-Host ""
}
