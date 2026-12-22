# Install.ps1 - Installs Real Brands VI v1.2.0 (Luau HUD Brands + 82 Real 3D Car Grill/Trunk Badges .dgtex)
[CmdletBinding()]
param([string]$RunnerDir)
$ErrorActionPreference = 'Stop'

function Find-ViseDir([string]$hint) {
    $candidates = @()
    if ($hint) { $candidates += $hint }
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try {
            $exe = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.larpExe
            if ($exe) { $candidates += (Split-Path -Parent $exe) }
        } catch {}
    }
    $candidates += (Join-Path $env:LOCALAPPDATA 'VODKA')
    foreach ($c in $candidates) {
        if (-not $c) { continue }
        foreach ($d in @($c, (Join-Path $c 'bin'))) {
            if ((Test-Path -LiteralPath (Join-Path $d 'vise_core.dll')) -and (Test-Path -LiteralPath (Join-Path $d 'plugins\vise-luau.asi'))) {
                return (Resolve-Path -LiteralPath $d).Path
            }
        }
    }
    return $null
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) {
        throw 'Could not find vise_core.dll and plugins\vise-luau.asi in that folder. Install VISE 0.9.5+ first.'
    }
}

Write-Host "Installing Real Brands VI v1.2.0 (Compact HUD + 46 Car Models + 82 3D Car Badges) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_brands_vi.luau') -Destination (Join-Path $scriptsDir 'real_brands_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_brands_vi_config.luau') -Destination (Join-Path $libDir 'real_brands_vi_config.luau') -Force

# 2. Install 82 modular 3D Car Grill/Trunk Badge .dgtex overrides
$badgeSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-brands\badges'
$badgeDst = Join-Path $target 'mods\textures\real-brands\badges'
if (Test-Path -LiteralPath $badgeDst) { Remove-Item -LiteralPath $badgeDst -Recurse -Force }
New-Item -ItemType Directory -Force -Path $badgeDst | Out-Null
Copy-Item -Path (Join-Path $badgeSrc '*') -Destination $badgeDst -Recurse -Force
$cnt = (Get-ChildItem -Path $badgeDst -Recurse -Filter '*.dgtex').Count
Write-Host "  [OK] Installed $cnt 3D Car Grill/Trunk Badge .dgtex overrides across 16 brands" -ForegroundColor Green

# 3. Ensure data\ttdb junction exists on VODKA so vise-textures.asi activates cleanly
$ttdbLink = Join-Path $target 'data\ttdb'
if (-not (Test-Path -LiteralPath $ttdbLink)) {
    $gameDir = $null
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $gameDir = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.gameDir } catch {}
    }
    if (-not $gameDir -and (Test-Path 'C:\Games\Grand Theft Auto VI\game\data\ttdb')) {
        $gameDir = 'C:\Games\Grand Theft Auto VI\game'
    }
    if ($gameDir -and (Test-Path -LiteralPath (Join-Path $gameDir 'data\ttdb'))) {
        New-Item -ItemType Directory -Force -Path (Join-Path $target 'data') | Out-Null
        cmd /c "mklink /J `"$ttdbLink`" `"$(Join-Path $gameDir 'data\ttdb')`"" | Out-Null
        Write-Host "  [OK] Linked data\ttdb junction for vise-textures.asi" -ForegroundColor Green
    }
}

$oldMod = Join-Path $target 'mods\RealBrands_BySFXenzo.asi'
if (Test-Path -LiteralPath $oldMod) {
    Write-Host ''
    Write-Host 'NOTE: mods\RealBrands_BySFXenzo.asi was detected.' -ForegroundColor Yellow
    Write-Host 'Rename it to RealBrands_BySFXenzo.asi.disabled (or remove it) so it cannot cause 0xC0000005 crashes or conflict.' -ForegroundColor Yellow
}

Write-Host 'Done! Start GTA VI and check vise.log for "[RealBrandsVI] v1.2.0" and "vise-textures".' -ForegroundColor Green
