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

foreach ($rel in @('scripts\real_brands_vi.luau', 'scripts\lib\real_brands_vi_config.luau', 'scripts\real_miami_radio.luau', 'scripts\lib\real_miami_radio_config.luau', 'scripts\lib\real_miami_radio_tracks.luau')) {
    $p = Join-Path $target $rel
    if (Test-Path -LiteralPath $p) {
        Remove-Item -LiteralPath $p -Force
        Write-Host "Removed $p"
    }
}
foreach ($dirRel in @('mods\textures\real-brands', 'scripts\real_miami_radio')) {
    $d = Join-Path $target $dirRel
    if (Test-Path -LiteralPath $d) {
        Remove-Item -LiteralPath $d -Recurse -Force
        Write-Host "Removed $d"
    }
}
Write-Host 'Uninstall complete.' -ForegroundColor Green
