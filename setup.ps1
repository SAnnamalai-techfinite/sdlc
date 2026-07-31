# Portable Claude SDLC Kit — Windows setup (PowerShell)
# Non-destructive: adds your config on top of any existing Claude setup without overwriting it.
#
# Usage: Right-click → "Run with PowerShell", or in a terminal:
#   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
#   .\setup.ps1

$ErrorActionPreference = "Stop"
$kitDir = $PSScriptRoot
$claudeDir = Join-Path $HOME ".claude"

Write-Host "==> Installing SDLC kit from: $kitDir"

# Verify Claude Code is installed
$claudeExe = (Get-Command claude -ErrorAction SilentlyContinue).Source
if (-not $claudeExe) {
    Write-Error "claude not found in PATH. Install Claude Code first: https://claude.ai/code"
    exit 1
}
Write-Host "==> Found claude at: $claudeExe"

# 1. Install skills (additive — only copies missing ones)
$skillsDir = Join-Path $claudeDir "skills"
New-Item -ItemType Directory -Force -Path $skillsDir | Out-Null

$installed = 0
Get-ChildItem -Path (Join-Path $kitDir "skills") -Directory | ForEach-Object {
    $dest = Join-Path $skillsDir $_.Name
    if (-not (Test-Path $dest)) {
        Copy-Item -Recurse -Path $_.FullName -Destination $dest
        Write-Host "    + skill: $($_.Name)"
        $installed++
    } else {
        Write-Host "    ~ already exists, skipping: $($_.Name)"
    }
}
Write-Host "==> Skills: $installed installed"

# 2. Add PowerShell function to $PROFILE (non-destructive — checks before adding)
$startMarker = "# === claude-sdlc-kit start ==="
$endMarker   = "# === claude-sdlc-kit end ==="

$profileDir = Split-Path $PROFILE
if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Force -Path $profileDir | Out-Null
}
if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Force -Path $PROFILE | Out-Null
}

$existing = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue
if ($existing -and $existing.Contains($startMarker)) {
    Write-Host "==> Function already present in $PROFILE, skipping"
} else {
    # Paths are resolved at setup time so the function works even if PATH changes
    $functionBlock = @"

$startMarker
function claude {
    & "$claudeExe" --append-system-prompt-file "$kitDir\CLAUDE.md" --settings "$kitDir\settings.json" @args
}
$endMarker
"@
    Add-Content -Path $PROFILE -Value $functionBlock
    Write-Host "==> Function added to $PROFILE"
}

Write-Host ""
Write-Host "Done. Restart PowerShell or run: . `$PROFILE"
Write-Host "Then use 'claude' as normal — your SDLC workflow is layered on top."
Write-Host ""
Write-Host "NOTE: Do not move the sdlc folder after setup — the profile references its current path."
Write-Host "      If you move it, re-run this script to update the path."
Write-Host ""
Write-Host "To uninstall: .\uninstall.ps1"
