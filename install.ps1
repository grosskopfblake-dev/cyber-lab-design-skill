# cyber-lab-design - installer (Windows PowerShell)
# Copies the skill into your global Claude Code skills directory.
# Run from the repo root:  .\install.ps1

$ErrorActionPreference = "Stop"
$skillName = "cyber-lab-design"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$src       = Join-Path $scriptDir "SKILL.md"
$destDir   = Join-Path $env:USERPROFILE ".claude\skills\$skillName"

Write-Host "=== $skillName installer ===" -ForegroundColor Cyan

if (-not (Test-Path $src)) {
    Write-Host "[FAIL] SKILL.md not found at $src - run this from the repo root." -ForegroundColor Red
    exit 1
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host "[WARN] Claude Code not found on PATH. Install: npm install -g @anthropic-ai/claude-code" -ForegroundColor Yellow
}

New-Item -ItemType Directory -Force -Path $destDir | Out-Null
if (Test-Path (Join-Path $destDir "SKILL.md")) {
    Write-Host "[..]  Overwriting existing install at $destDir" -ForegroundColor Yellow
}
Copy-Item $src (Join-Path $destDir "SKILL.md") -Force

Write-Host "[OK]  Installed to $destDir\SKILL.md" -ForegroundColor Green
Write-Host ""
Write-Host 'Verify: start "claude" and ask -> "design a lab so I can practice kerberoasting"'
Write-Host "It should run the 5-question interview before designing."
