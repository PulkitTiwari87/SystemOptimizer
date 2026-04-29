# ===================================================
# Main Windows Menu for System Optimizer Toolkit
# ===================================================

$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition
. (Join-Path $PSScriptRoot "utils.ps1")

# Load other modules
$CleanerScript = Join-Path $PSScriptRoot "cleaner.ps1"
$ProcessScript = Join-Path $PSScriptRoot "process.ps1"
$StartupScript = Join-Path $PSScriptRoot "startup.ps1"

Write-Log "System Optimizer Menu Launched"

while ($true) {
    Show-Header "System Optimizer Toolkit (Windows)"
    Write-Host "1. Quick Optimize (Clean temp files, stop basic heavy apps)" -ForegroundColor Yellow
    Write-Host "2. Deep Clean (Clear all caches, temp files, prefetch)" -ForegroundColor Yellow
    Write-Host "3. Manage Background Processes (Gaming Mode)" -ForegroundColor Yellow
    Write-Host "4. Manage Startup Apps" -ForegroundColor Yellow
    Write-Host "5. View System Usage" -ForegroundColor Yellow
    Write-Host "6. Exit" -ForegroundColor Red
    Write-Host ""
    $Choice = Read-Host "Select an option (1-6)"

    switch ($Choice) {
        "1" { 
            Write-Log "User selected Quick Optimize"
            & $CleanerScript -Mode "Quick"
            & $ProcessScript -Mode "Quick"
            Pause
        }
        "2" { 
            Write-Log "User selected Deep Clean"
            & $CleanerScript -Mode "Deep"
            Pause
        }
        "3" { 
            Write-Log "User selected Manage Background Processes"
            & $ProcessScript -Mode "Interactive"
            Pause
        }
        "4" { 
            Write-Log "User selected Manage Startup Apps"
            & $StartupScript
            Pause
        }
        "5" { 
            Write-Log "User selected View System Usage"
            Show-Header "Current System Usage"
            Get-Process | Sort-Object -Property WorkingSet -Descending | Select-Object -First 10 Name, @{Name="Memory(MB)";Expression={[math]::Round($_.WorkingSet / 1MB, 2)}} | Format-Table -AutoSize
            Write-Host "CPU Usage:"
            Get-WmiObject Win32_Processor | Select-Object LoadPercentage | Format-Table -AutoSize
            Pause
        }
        "6" { 
            Write-Log "User exited the application"
            Write-Host "Exiting..." -ForegroundColor Green
            exit 
        }
        default { Write-Host "Invalid option. Please try again." -ForegroundColor Red; Start-Sleep -Seconds 2 }
    }
}
