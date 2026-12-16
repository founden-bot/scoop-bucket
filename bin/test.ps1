# Installs Yap with Scoop exactly as a person would, checks the installed version against bucket/yap.json, checks
# that nothing started (a silent install must not open Yap, so a test machine never reports as a real install),
# then uninstalls it with Scoop and checks it is gone. $Install is "founden/yap" (the published bucket) or the path
# of a manifest not yet published.
param([Parameter(Mandatory = $true)][string]$Install)
$ErrorActionPreference = 'Stop'
$version = (Get-Content (Join-Path $PSScriptRoot '..\bucket\yap.json') -Raw | ConvertFrom-Json).version
$programs = Join-Path $env:LOCALAPPDATA 'Programs'
function Find-Yap { Get-ChildItem $programs -Filter 'Yap.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 }

scoop install $Install
$exe = Find-Yap
if (-not $exe) { throw 'scoop install left no Yap.exe under LOCALAPPDATA\Programs' }
$installed = $exe.VersionInfo.ProductVersion
Write-Host "Installed $($exe.FullName) ($installed)"
if (-not "$installed".StartsWith($version)) { throw "Installed $installed, the bucket says $version" }
if (Get-Process Yap -ErrorAction SilentlyContinue) { throw 'Yap started during the silent install' }
$shortcut = Get-ChildItem (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs') -Filter 'Yap.lnk' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $shortcut) { throw 'No Yap shortcut in the Start menu' }
if (-not ((scoop list) | Out-String).Contains('yap')) { throw 'scoop list does not show yap' }

scoop uninstall yap
$deadline = (Get-Date).AddSeconds(90)
while ((Test-Path $exe.FullName) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 2 }
if (Test-Path $exe.FullName) { throw 'Yap.exe is still installed after scoop uninstall' }
Write-Host "Scoop installed and uninstalled Yap $version"
