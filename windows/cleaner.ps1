param(
    [string]$Mode = "Interactive"
)
$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition
. (Join-Path $PSScriptRoot "utils.ps1")

Show-Header "Temporary File Cleaner"

$PathsToClean = @(
    "$env:TEMP",
    "C:\Windows\Temp",
    "C:\Windows\Prefetch"
)

$Confirm = "Y"
if ($Mode -eq "Interactive" -or $Mode -eq "Deep") {
    $Confirm = Read-Host "Do you want to preview files to delete (Dry Run) or proceed? (DryRun/Y/N)"
}

if ($Confirm -eq "N") {
    Write-Log "Cleaner aborted by user."
    Write-Host "Aborted." -ForegroundColor Yellow
    exit
}

$TotalFreed = 0

foreach ($Path in $PathsToClean) {
    if (Test-Path $Path) {
        Write-Host "Checking $Path..." -ForegroundColor Cyan
        $Items = Get-ChildItem -Path $Path -Recurse -Force -ErrorAction SilentlyContinue
        
        $PathSize = ($Items | Measure-Object -Property Length -Sum -ErrorAction SilentlyContinue).Sum
        if ($null -ne $PathSize) {
            $SizeMB = [math]::Round($PathSize / 1MB, 2)
            Write-Host "Found $SizeMB MB of temporary files."
            
            if ($Confirm -eq "DryRun") {
                Write-Log "Dry Run: Found $SizeMB MB in $Path"
            } else {
                Write-Host "Cleaning $Path..."
                $Items | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                Write-Log "Cleaned $Path. Freed approx $SizeMB MB."
                $TotalFreed += $SizeMB
            }
        } else {
             Write-Host "Path $Path is empty or inaccessible." -ForegroundColor DarkGray
        }
    }
}

if ($Confirm -ne "DryRun") {
    Write-Host "Cleanup Complete! Total Space Freed: $TotalFreed MB" -ForegroundColor Green
    Write-Log "Total space freed: $TotalFreed MB"
} else {
    Write-Host "Dry Run Complete." -ForegroundColor Cyan
}
