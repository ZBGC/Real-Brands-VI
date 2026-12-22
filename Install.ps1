# Install.ps1 - Installs Real Brands VI v1.1.0 into a VISE 0.9.5+ runner folder (VODKA / larp / VIctory).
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

Write-Host "Installing Real Brands VI v1.1.0 (Compact HUD Mode + Iconic Car Models) into: $target"
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir | Out-Null

Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_brands_vi.luau') -Destination (Join-Path $scriptsDir 'real_brands_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_brands_vi_config.luau') -Destination (Join-Path $libDir 'real_brands_vi_config.luau') -Force

$oldMod = Join-Path $target 'mods\RealBrands_BySFXenzo.asi'
if (Test-Path -LiteralPath $oldMod) {
    Write-Host ''
    Write-Host 'NOTE: mods\RealBrands_BySFXenzo.asi was detected.' -ForegroundColor Yellow
    Write-Host 'Rename it to RealBrands_BySFXenzo.asi.disabled (or remove it) so it cannot cause 0xC0000005 crashes or conflict.' -ForegroundColor Yellow
}

Write-Host 'Done! Start GTA VI and check vise.log for "[RealBrandsVI] v1.1.0 (compact HUD mode) loaded".' -ForegroundColor Green
