# Skill Angular - Installer for Claude Code + Opencode
# Run: powershell -ExecutionPolicy Bypass -File install.ps1

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$skills = @(
    @{ Name = "ofc-angular-developer";        Path = "$scriptDir\skin-angular-official\angular-developer" },
    @{ Name = "ofc-angular-new-app";          Path = "$scriptDir\skin-angular-official\angular-new-app" },
    @{ Name = "ag-angular";                   Path = "$scriptDir\skin-antigravity\angular" },
    @{ Name = "ag-angular-best-practices";    Path = "$scriptDir\skin-antigravity\angular-best-practices" },
    @{ Name = "ag-angular-state-management";  Path = "$scriptDir\skin-antigravity\angular-state-management" },
    @{ Name = "ag-angular-ui-patterns";       Path = "$scriptDir\skin-antigravity\angular-ui-patterns" },
    @{ Name = "md-angular-coding-standards";  Path = "$scriptDir\skin-mindrally\angular" },
    @{ Name = "md-angular-development";       Path = "$scriptDir\skin-mindrally\angular-development" }
)

$targets = @(
    "$env:USERPROFILE\.claude\skills",
    "$env:USERPROFILE\.agents\skills"
)

function Install-SkillLink {
    param($Name, $Source, $TargetDir)

    $link = Join-Path $TargetDir $Name
    if (Test-Path $link) {
        Remove-Item $link -Recurse -Force -ErrorAction SilentlyContinue
    }
    New-Item -ItemType Junction -Path $link -Target $Source -Force | Out-Null
    Write-Host "  [+] $TargetDir\$Name" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Angular Skills Installer" -ForegroundColor Cyan
Write-Host "  Targets: Claude Code (.claude/skills)  +  Opencode (.agents/skills)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

foreach ($target in $targets) {
    Write-Host "[$(Split-Path $target -Leaf)] Creating $target..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Force -Path $target | Out-Null

    foreach ($skill in $skills) {
        if (Test-Path $skill.Path) {
            Install-SkillLink -Name $skill.Name -Source $skill.Path -TargetDir $target
        } else {
            Write-Host "  [!] Missing: $($skill.Path)" -ForegroundColor Red
        }
    }
}

Write-Host ""
Write-Host "Done! Skills installed for Claude Code and Opencode." -ForegroundColor Green
Write-Host ""
Write-Host "Usage examples:" -ForegroundColor White
Write-Host "  @ofc-angular-developer         - Angular official (components, signals, forms, DI, routing, testing, SSR, etc.)" -ForegroundColor Gray
Write-Host "  @ofc-angular-new-app           - Scaffold new Angular project" -ForegroundColor Gray
Write-Host "  @ag-angular                    - Angular v20+ modern (Signals, Standalone, Zoneless, SSR)" -ForegroundColor Gray
Write-Host "  @ag-angular-best-practices     - Angular coding best practices" -ForegroundColor Gray
Write-Host "  @ag-angular-state-management   - NgRx, Signals state patterns" -ForegroundColor Gray
Write-Host "  @ag-angular-ui-patterns        - Angular UI component patterns" -ForegroundColor Gray
Write-Host "  @md-angular-coding-standards   - Angular + TypeScript + SASS standards" -ForegroundColor Gray
Write-Host "  @md-angular-development        - Angular development workflow" -ForegroundColor Gray
Write-Host ""
