# Install.ps1 - Installs Real Brands VI v1.9.0. Add -IncludeRadio for the experimental radio stations.
[CmdletBinding()]
param([string]$RunnerDir, [switch]$IncludeRadio)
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

Write-Host "Installing Real Brands VI v1.9.0 (1,123 names + 744 textures: badges, ammo, jerseys and clothes) into: $target" -ForegroundColor Cyan

# 1. Install Luau scripts
$scriptsDir = Join-Path $target 'scripts'
$libDir = Join-Path $scriptsDir 'lib'
New-Item -ItemType Directory -Force -Path $scriptsDir, $libDir | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\real_brands_vi.luau') -Destination (Join-Path $scriptsDir 'real_brands_vi.luau') -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'bin\scripts\lib\real_brands_vi_config.luau') -Destination (Join-Path $libDir 'real_brands_vi_config.luau') -Force
# Real Miami Radio is off unless asked for: on game build 1.0.2.1 it can crash the game while loading.
$radioLive = Join-Path $scriptsDir 'real_miami_radio.luau'
if ($IncludeRadio) {
    $radioSrc = Join-Path $PSScriptRoot 'optional\real-miami-radio\scripts'
    Copy-Item -LiteralPath (Join-Path $radioSrc 'real_miami_radio.luau') -Destination $radioLive -Force
    Copy-Item -LiteralPath (Join-Path $radioSrc 'lib\real_miami_radio_config.luau') -Destination $libDir -Force
    $radioDst = Join-Path $scriptsDir 'real_miami_radio'
    New-Item -ItemType Directory -Force -Path (Join-Path $radioDst 'tiles') | Out-Null
    Copy-Item -Path (Join-Path $radioSrc 'real_miami_radio\tiles\*') -Destination (Join-Path $radioDst 'tiles') -Force
    foreach ($st in (Get-ChildItem -LiteralPath (Join-Path $radioSrc 'real_miami_radio\stations') -Directory)) {
        $dstSt = Join-Path $radioDst ("stations\" + $st.Name)
        New-Item -ItemType Directory -Force -Path $dstSt | Out-Null
        Copy-Item -Path (Join-Path $st.FullName '*') -Destination $dstSt -Force
    }
    & (Join-Path $PSScriptRoot 'optional\real-miami-radio\Sync-Radio-Tracks.ps1') -RunnerDir $target
    Write-Host '  [!] Real Miami Radio installed (experimental). If the game crashes while loading, run Install.bat again to turn it off.' -ForegroundColor Yellow
} elseif (Test-Path -LiteralPath $radioLive) {
    $off = Join-Path $scriptsDir '.disabled'
    New-Item -ItemType Directory -Force -Path $off | Out-Null
    Move-Item -LiteralPath $radioLive -Destination (Join-Path $off 'real_miami_radio.luau') -Force
    Write-Host '  [OK] Turned off Real Miami Radio, which can crash the game while loading. Your music files are untouched.' -ForegroundColor Yellow
}

# 2. Install modular .dgtex overrides (badges\, ammo\, jerseys\)
$brandTexSrc = Join-Path $PSScriptRoot 'bin\mods\textures\real-brands'
$brandTexDst = Join-Path $target 'mods\textures\real-brands'
if (Test-Path -LiteralPath $brandTexDst) { Remove-Item -LiteralPath $brandTexDst -Recurse -Force }
New-Item -ItemType Directory -Force -Path $brandTexDst | Out-Null
Copy-Item -Path (Join-Path $brandTexSrc '*') -Destination $brandTexDst -Recurse -Force
$cnt = (Get-ChildItem -Path $brandTexDst -Recurse -Filter '*.dgtex').Count
Write-Host "  [OK] Installed $cnt .dgtex overrides (car badges, ammo boxes, Miami jerseys and clothes)" -ForegroundColor Green

# Car bodies with real badges (loaded by vise-vfs.asi from mods\stream)
$carDst = Join-Path $target 'mods\stream\real-brands-cars'
if (Test-Path -LiteralPath $carDst) { Remove-Item -LiteralPath $carDst -Recurse -Force }
New-Item -ItemType Directory -Force -Path $carDst | Out-Null
Copy-Item -Path (Join-Path $PSScriptRoot 'bin\mods\stream\real-brands-cars\*') -Destination $carDst -Force
Write-Host "  [OK] Installed $(@(Get-ChildItem -LiteralPath $carDst -File).Count) car body files with real badges" -ForegroundColor Green
if (-not (Test-Path -LiteralPath (Join-Path $target 'plugins\vise-vfs.asi'))) {
    Write-Host '  NOTE: plugins\vise-vfs.asi is missing, so the new car badges will not show. Everything else works.' -ForegroundColor Yellow
}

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

# Windows checks every new file the first time a program opens it. The game reads all pictures while it starts, and that
# check made the first start so slow that no picture showed up. Opening them all once here gets it done before the game runs.
$pictures = @([System.IO.Directory]::GetFiles((Join-Path $target 'mods\textures'), '*.dgtex', [System.IO.SearchOption]::AllDirectories))
Write-Host "Preparing $($pictures.Count) pictures, so the game shows them on the first start (can take a minute) ..." -ForegroundColor Cyan
$workers = [runspacefactory]::CreateRunspacePool(1, 4); $workers.Open()
$jobs = foreach ($part in 0..3) {
    $ps = [powershell]::Create(); $ps.RunspacePool = $workers
    [void]$ps.AddScript({ param($all, $part) for ($i = $part; $i -lt $all.Count; $i += 4) { try { [void][System.IO.File]::ReadAllBytes($all[$i]) } catch {} } }).AddArgument($pictures).AddArgument($part)
    [pscustomobject]@{ Shell = $ps; Handle = $ps.BeginInvoke() }
}
foreach ($job in $jobs) { [void]$job.Shell.EndInvoke($job.Handle); $job.Shell.Dispose() }
$workers.Close()
Write-Host '  [OK] Pictures ready' -ForegroundColor Green

Write-Host 'Done! Start GTA VI and check vise.log for "[RealBrandsVI] v1.9.0 (full mode) loaded: 1123 brand/model label(s) overridden".' -ForegroundColor Green
