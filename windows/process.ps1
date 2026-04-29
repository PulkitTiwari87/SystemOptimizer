param(
    [string]$Mode = "Interactive"
)
$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition
. (Join-Path $PSScriptRoot "utils.ps1")

Show-Header "Background Process Optimizer"

$TargetApps = @("chrome", "msedge", "firefox", "Teams", "Zoom", "Discord", "Skype", "Spotify", "steam", "EpicGamesLauncher", "OneDrive")

if ($Mode -eq "Quick") {
    Write-Host "Running in Quick Mode - Will prompt for closure of heavy apps..." -ForegroundColor Cyan
}

foreach ($App in $TargetApps) {
    $Processes = Get-Process -Name $App -ErrorAction SilentlyContinue
    if ($Processes) {
        $TotalMem = ($Processes | Measure-Object -Property WorkingSet -Sum).Sum
        $MemMB = [math]::Round($TotalMem / 1MB, 2)
        Write-Host "Found '$App' using $MemMB MB of Memory." -ForegroundColor Yellow
        
        $Action = "Y"
        if ($Mode -ne "Auto") {
            $Action = Read-Host "Do you want to safely close $App? (Y/N)"
        }
        
        if ($Action -eq "Y") {
            Write-Host "Closing $App..."
            Stop-Process -Name $App -Force -ErrorAction SilentlyContinue
            Write-Log "Terminated process: $App ($MemMB MB freed)"
            Write-Host "Closed $App." -ForegroundColor Green
        } else {
            Write-Log "Skipped process: $App"
            Write-Host "Skipped $App." -ForegroundColor DarkGray
        }
    }
}
Write-Host "Process Optimization Complete." -ForegroundColor Green
