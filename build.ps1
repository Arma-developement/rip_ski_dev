# Packs rip_ski into a test mod with HEMTT, models left unbinarised like the release.
# Stages a copy into .build\ (a throwaway HEMTT project) so Roul's folder stays as he ships it.
#   .\build.ps1            dev build: @rip_skis_dev, PBO only (local testing)
#   .\build.ps1 -Release   release build: @rip_skis_mpfix, signed PBO + key + mod.cpp (for a server)
# Load either INSTEAD of the released @rip_skis (same PBO and classes).
param([switch]$Release)
$ErrorActionPreference = 'Stop'
$hemtt = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\BrettMayson.HEMTT_*\hemtt.exe" | Select-Object -First 1 -ExpandProperty FullName
$stage = Join-Path $PSScriptRoot '.build'
$out = if ($Release) { 'D:\Dev\Mods\DevLocal\@rip_skis_mpfix' } else { 'D:\Dev\Mods\DevLocal\@rip_skis_dev' }

if (Test-Path $stage) { Remove-Item -Recurse -Force $stage }
New-Item -ItemType Directory -Force "$stage\.hemtt", "$stage\addons" | Out-Null
# staged as "ski": HEMTT names the PBO <prefix>_<folder> = rip_ski.pbo, as Roul ships it
Copy-Item -Recurse (Join-Path $PSScriptRoot 'rip_ski') "$stage\addons\ski"
# HEMTT's own prefix file and settings (Roul's $PBOPREFIX$ is in Mikero's format)
Remove-Item "$stage\addons\ski\`$PBOPREFIX`$.txt"
Set-Content "$stage\addons\ski\`$PBOPREFIX`$.txt" 'rip_ski'
# build products left by unpacking Roul's PBO: HEMTT makes fresh texture headers, and the game reads stringtable.xml
Remove-Item -ErrorAction SilentlyContinue "$stage\addons\ski\texHeaders.bin", "$stage\addons\ski\stringtable.bin"
# Roul's models come binarised (ODOL) and his own way: pack them as they are
Set-Content "$stage\addons\ski\addon.toml" "[binarize]`nenabled = false"
Set-Content "$stage\.hemtt\project.toml" "name = `"RIP Ski (dev)`"`nprefix = `"rip`"`n`n[version]`nmajor = 0`nminor = 0`npatch = 2`ngit_hash = 0`n`n[hemtt.build]`noptional_mod_folders = false`n`n[hemtt.release]`narchive = false"

Push-Location $stage
try {
    if ($Release) { & $hemtt release } else { & $hemtt build }
    if ($LASTEXITCODE -ne 0) { throw "HEMTT failed ($LASTEXITCODE)" }
} finally { Pop-Location }

if ($Release) {
    $rel = "$stage\.hemttout\release"
    if (Test-Path $out) { Remove-Item -Recurse -Force $out }
    New-Item -ItemType Directory -Force "$out\addons", "$out\keys" | Out-Null
    Copy-Item (Get-ChildItem -Recurse "$rel\*.pbo", "$rel\*.bisign").FullName "$out\addons"
    Copy-Item (Get-ChildItem -Recurse "$rel\*.bikey").FullName "$out\keys"
    Set-Content "$out\mod.cpp" "name = `"RIP - Esquies (MP fix test)`";`nauthor = `"Roul`";`ntooltip = `"RIP - Esquies y bastones, MP fix test build`";"
    Get-ChildItem -Recurse $out | ForEach-Object { $_.FullName }
} else {
    New-Item -ItemType Directory -Force "$out\addons" | Out-Null
    Copy-Item -Force (Get-ChildItem "$stage\.hemttout\build\addons\*.pbo").FullName "$out\addons\rip_ski.pbo"
    Write-Host "Built $out\addons\rip_ski.pbo"
}
