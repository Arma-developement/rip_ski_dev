# Packs rip_ski into a test mod with HEMTT, models left unbinarised like the release.
# Stages a copy into .build\ (a throwaway HEMTT project) so Roul's folder stays as he ships it.
# Load @rip_skis_dev in the launcher INSTEAD of the released @rip_skis (same PBO and classes).
$ErrorActionPreference = 'Stop'
$hemtt = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\BrettMayson.HEMTT_*\hemtt.exe" | Select-Object -First 1 -ExpandProperty FullName
$stage = Join-Path $PSScriptRoot '.build'
$out = 'D:\Dev\Mods\DevLocal\@rip_skis_dev'

if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
New-Item -ItemType Directory -Force "$stage\.hemtt", "$stage\addons" | Out-Null
Copy-Item -Recurse (Join-Path $PSScriptRoot 'rip_ski') "$stage\addons\rip_ski"
# HEMTT's own prefix file and settings (Roul's $PBOPREFIX$ is in Mikero's format)
Remove-Item "$stage\addons\rip_ski\`$PBOPREFIX`$.txt"
Set-Content "$stage\addons\rip_ski\`$PBOPREFIX`$.txt" 'rip_ski'
Set-Content "$stage\addons\rip_ski\addon.toml" "[binarize]`nenabled = false"
Set-Content "$stage\.hemtt\project.toml" "name = `"RIP Ski (MP test)`"`nprefix = `"rip`"`n`n[version]`nmajor = 0`nminor = 0`npatch = 1`ngit_hash = 0`n`n[hemtt.build]`noptional_mod_folders = false"

Push-Location $stage
try {
    & $hemtt build
    if ($LASTEXITCODE -ne 0) { throw "HEMTT failed ($LASTEXITCODE)" }
} finally { Pop-Location }

New-Item -ItemType Directory -Force "$out\addons" | Out-Null
Copy-Item -Force (Get-ChildItem "$stage\.hemttout\build\addons\*.pbo").FullName "$out\addons\rip_ski.pbo"
Write-Host "Built $out\addons\rip_ski.pbo"
