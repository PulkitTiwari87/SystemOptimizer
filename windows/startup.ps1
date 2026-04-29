$PSScriptRoot = Split-Path -Parent -Path $MyInvocation.MyCommand.Definition
. (Join-Path $PSScriptRoot "utils.ps1")

Show-Header "Startup Apps Manager"

Write-Host "Listing Startup Applications from Registry..." -ForegroundColor Cyan
$Paths = @(
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run",
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run"
)

foreach ($Path in $Paths) {
    if (Test-Path $Path) {
        $Items = Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue
        $Properties = $Items.psobject.properties | Where-Object { $_.Name -notmatch "^(PSPath|PSParentPath|PSChildName|PSDrive|PSProvider|Run)$" }
        
        if ($Properties) {
            Write-Host "Path: $Path" -ForegroundColor DarkCyan
            foreach ($Prop in $Properties) {
                Write-Host "  - $($Prop.Name): $($Prop.Value)"
            }
        }
    }
}

Write-Host ""
Write-Host "[NOTE] To safely disable startup apps, please use the Windows Task Manager" -ForegroundColor Yellow
Write-Host "(Ctrl+Shift+Esc -> Startup Apps tab) to prevent breaking application behavior." -ForegroundColor Yellow
Write-Log "User viewed startup applications."
