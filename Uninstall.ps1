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
foreach ($dirRel in @('mods\textures\real-brands', 'mods\stream\real-brands-cars')) {
    $d = Join-Path $target $dirRel
    if (Test-Path -LiteralPath $d) {
        Remove-Item -LiteralPath $d -Recurse -Force
        Write-Host "Removed $d"
    }
}
# The radio's own files go; songs you added stay
$radioDir = Join-Path $target 'scripts\real_miami_radio'
$radioSrc = Join-Path $PSScriptRoot 'optional\real-miami-radio\scripts\real_miami_radio'
if ((Test-Path -LiteralPath $radioDir) -and (Test-Path -LiteralPath $radioSrc)) {
    $radioSrc = (Resolve-Path -LiteralPath $radioSrc).Path
    foreach ($f in @(Get-ChildItem -LiteralPath $radioSrc -Recurse -File)) {
        $p = Join-Path $radioDir $f.FullName.Substring($radioSrc.Length + 1)
        if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force }
    }
    foreach ($d in @(Get-ChildItem -LiteralPath $radioDir -Recurse -Directory | Sort-Object { $_.FullName.Length } -Descending) + @(Get-Item -LiteralPath $radioDir)) {
        if (-not (Get-ChildItem -LiteralPath $d.FullName -Force)) { Remove-Item -LiteralPath $d.FullName -Force }
    }
    if (Test-Path -LiteralPath $radioDir) { Write-Host "Your own songs are still in $radioDir" -ForegroundColor Yellow }
}
Write-Host 'Uninstall complete.' -ForegroundColor Green
