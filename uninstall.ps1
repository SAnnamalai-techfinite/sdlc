# Remove only what setup.ps1 added — never touches existing host config

$startMarker = "# === claude-sdlc-kit start ==="
$endMarker   = "# === claude-sdlc-kit end ==="

if (-not (Test-Path $PROFILE)) {
    Write-Host "==> No PowerShell profile found, nothing to remove"
    exit 0
}

$lines = Get-Content $PROFILE
$inside = $false
$newLines = [System.Collections.Generic.List[string]]::new()

foreach ($line in $lines) {
    if ($line.Trim() -eq $startMarker) {
        $inside = $true
        continue
    }
    if ($line.Trim() -eq $endMarker) {
        $inside = $false
        continue
    }
    if (-not $inside) {
        $newLines.Add($line)
    }
}

Set-Content -Path $PROFILE -Value $newLines
Write-Host "==> Function removed from $PROFILE"
Write-Host ""
Write-Host "Done. Restart PowerShell or run: . `$PROFILE"
Write-Host "Note: Installed skills are left in place."
Write-Host "      Remove manually from ~/.claude/skills/ if needed."
