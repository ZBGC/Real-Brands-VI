# Uninstall.ps1 - Removes Real Brands VI from a VISE runner folder.
[CmdletBinding()]
param([string]$RunnerDir)
$ErrorActionPreference = 'Stop'

$target = $RunnerDir
if (-not $target) {
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $target = Split-Path -Parent (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.larpExe } catch {}
    }
}
if (-not $target -or -not (Test-Path -LiteralPath $target)) {
    $target = Read-Host 'Enter your VISE / VODKA runner folder'
}

foreach ($rel in @('scripts\real_brands_vi.luau', 'scripts\lib\real_brands_vi_config.luau')) {
    $p = Join-Path $target $rel
    if (Test-Path -LiteralPath $p) {
        Remove-Item -LiteralPath $p -Force
        Write-Host "Removed $p"
    }
}
$badgesDir = Join-Path $target 'mods\textures\real-brands'
if (Test-Path -LiteralPath $badgesDir) {
    Remove-Item -LiteralPath $badgesDir -Recurse -Force
    Write-Host "Removed $badgesDir"
}
Write-Host 'Uninstall complete.' -ForegroundColor Green
