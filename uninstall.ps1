# Skill Angular - Uninstaller
# Run: powershell -ExecutionPolicy Bypass -File uninstall.ps1

$ErrorActionPreference = "Stop"

$targets = @(
    "$env:USERPROFILE\.claude\skills",
    "$env:USERPROFILE\.agents\skills"
)

$skillNames = @(
    "ofc-angular-developer",
    "ofc-angular-new-app",
    "ag-angular",
    "ag-angular-best-practices",
    "ag-angular-state-management",
    "ag-angular-ui-patterns",
    "md-angular-coding-standards",
    "md-angular-development"
)

Write-Host ""
Write-Host "Removing Angular skill links..." -ForegroundColor Yellow
Write-Host ""

foreach ($target in $targets) {
    if (Test-Path $target) {
        foreach ($name in $skillNames) {
            $link = Join-Path $target $name
            if (Test-Path $link) {
                Write-Host "  [-] $link" -ForegroundColor Red
                Remove-Item $link -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

Write-Host ""
Write-Host "Done." -ForegroundColor Green
Write-Host ""
