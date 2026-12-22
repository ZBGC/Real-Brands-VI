# Install.ps1 - Installs Real Brands VI v1.5.0 (282 Full Brand/Model/Firearm Labels via 1,024-slot VISE::_SET_TEXT_LABEL + 109 .dgtex).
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

function Ensure-ViseTextStoreConfig([string]$viseDir) {
    $iniPath = Join-Path $viseDir 'vise.ini'
    $lines = New-Object System.Collections.Generic.List[string]
    if (Test-Path -LiteralPath $iniPath) { foreach ($ln in (Get-Content -LiteralPath $iniPath)) { [void]$lines.Add([string]$ln) } } else { [void]$lines.Add('[vise]') }
    $inVise = $false; $viseEnd = -1; $hasMax = $false; $hasKib = $false; $changed = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $t = $lines[$i].Trim()
        if ($t -match '^\[(.+)\]$') {
            if ($inVise) { $viseEnd = $i; break }
            if ($Matches[1].ToLower() -eq 'vise') { $inVise = $true }
        } elseif ($inVise) {
            if ($t -match '^text_label_max_overrides\s*=\s*(\d+)') {
                $hasMax = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_max_overrides = 1024'; $changed = $true }
            } elseif ($t -match '^text_label_store_kib\s*=\s*(\d+)') {
                $hasKib = $true
                if ([int]$Matches[1] -lt 1024) { $lines[$i] = 'text_label_store_kib = 1024'; $changed = $true }
            }
        }
    }
    if (-not $inVise) {
        $lines.Insert(0, '[vise]'); $viseEnd = 1; $changed = $true
    } elseif ($viseEnd -lt 0) {
        $viseEnd = $lines.Count
    }
    if (-not $hasKib) { $lines.Insert($viseEnd, 'text_label_store_kib = 1024'); $changed = $true }
    if (-not $hasMax) { $lines.Insert($viseEnd, 'text_label_max_overrides = 1024'); $changed = $true }
    if ($changed) {
        [System.IO.File]::WriteAllLines($iniPath, $lines, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host '  [OK] Configured vise.ini [vise]: text_label_max_overrides = 1024, text_label_store_kib = 1024' -ForegroundColor Cyan
    }
}

$target = Find-ViseDir $RunnerDir
if (-not $target) {
    $inputDir = Read-Host 'Enter your VISE / VODKA runner folder (the folder with vodka.exe and vise_core.dll)'
    $target = Find-ViseDir $inputDir
    if (-not $target) { throw 'Could not find vise_core.dll and plugins\vise-luau.asi in that folder. Install VISE 0.9.5+ first.' }
}

Write-Host "Installing Real Brands VI v1.5.0 (Full 237 Labels + 109 .dgtex Badges, Chevy Gauge, Ammo & Miami Jerseys) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_brands_vi.luau') -Destination (Join-Path $scriptsDir 'real_brands_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_brands_vi_config.luau') -Destination (Join-Path $libDir 'real_brands_vi_config.luau') -Force

# 2. Install modular .dgtex overrides (badges\, ammo\, jerseys\)
$brandTexSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-brands'
$brandTexDst = Join-Path $target 'mods\textures\real-brands'
if (Test-Path -LiteralPath $brandTexDst) { Remove-Item -LiteralPath $brandTexDst -Recurse -Force }
New-Item -ItemType Directory -Force -Path $brandTexDst | Out-Null
Copy-Item -Path (Join-Path $brandTexSrc '*') -Destination $brandTexDst -Recurse -Force
$cnt = (Get-ChildItem -Path $brandTexDst -Recurse -Filter '*.dgtex').Count
Write-Host "  [OK] Installed $cnt .dgtex overrides (82 car badges + Chevy gauge, 8 ammo boxes, 8 Miami jerseys/tees & Rolex)" -ForegroundColor Green

# 3. Configure vise.ini for 1,024-slot dedicated VISE::_SET_TEXT_LABEL store
Ensure-ViseTextStoreConfig $target

# 4. Ensure data\ttdb junction exists on VODKA so vise-textures.asi activates cleanly
$ttdbLink = Join-Path $target 'data\ttdb'
if (-not (Test-Path -LiteralPath $ttdbLink)) {
    $gameDir = $null
    $vodkaCfg = Join-Path $env:APPDATA 'app.skuza.vodka\launcher-config.json'
    if (Test-Path -LiteralPath $vodkaCfg) {
        try { $gameDir = (Get-Content -LiteralPath $vodkaCfg -Raw | ConvertFrom-Json).paths.gameDir } catch {}
    }
    if (-not $gameDir -and (Test-Path 'C:\Games\Grand Theft Auto VI\game\data\ttdb')) { $gameDir = 'C:\Games\Grand Theft Auto VI\game' }
    if ($gameDir -and (Test-Path -LiteralPath (Join-Path $gameDir 'data\ttdb'))) {
        New-Item -ItemType Directory -Force -Path (Join-Path $target 'data') | Out-Null
        cmd /c "mklink /J `"$ttdbLink`" `"$(Join-Path $gameDir 'data\ttdb')`"" | Out-Null
        Write-Host "  [OK] Linked data\ttdb junction for vise-textures.asi" -ForegroundColor Green
    }
}

$oldMod = Join-Path $target 'mods\RealBrands_BySFXenzo.asi'
if (Test-Path -LiteralPath $oldMod) {
    Write-Host ''
    Write-Host 'NOTE: mods\RealBrands_BySFXenzo.asi was detected. Rename it to .asi.disabled or remove it so it cannot crash.' -ForegroundColor Yellow
}

Write-Host 'Done! Start GTA VI and check vise.log for "[RealBrandsVI] v1.5.0 (full mode) loaded: 237 brand/model label(s) overridden (237 native, 0 gameui, 0 failed)".' -ForegroundColor Green
