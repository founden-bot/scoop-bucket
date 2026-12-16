# Moves bucket/yap.json to the Windows release yapapp.cc serves now, read from Yap's own update feed (the same answer
# every installed copy of Yap reads to update itself). Writes "changed=true|false" to $env:GITHUB_OUTPUT when set.
$ErrorActionPreference = 'Stop'
$path = Join-Path $PSScriptRoot '..\bucket\yap.json'
$manifest = Get-Content $path -Raw | ConvertFrom-Json
$feed = @{}
foreach ($arch in 'x64', 'arm64') {
  $feed[$arch] = Invoke-RestMethod "https://yapapp.cc/api/desktop/update?platform=win32&arch=$arch&version=0.0.1"
  if (-not $feed[$arch].name -or -not $feed[$arch].url -or $feed[$arch].sha256 -notmatch '^[0-9a-f]{64}$') { throw "The feed gave no complete $arch release" }
}
if ($feed.x64.name -ne $feed.arm64.name) { throw "The feed serves $($feed.x64.name) for x64 and $($feed.arm64.name) for arm64" }
$changed = $feed.x64.name -ne $manifest.version
if ($changed) {
  $manifest.version = $feed.x64.name
  $manifest.architecture.'64bit'.url = "$($feed.x64.url)#/yap-setup.exe"
  $manifest.architecture.'64bit'.hash = $feed.x64.sha256
  $manifest.architecture.arm64.url = "$($feed.arm64.url)#/yap-setup.exe"
  $manifest.architecture.arm64.hash = $feed.arm64.sha256
  [IO.File]::WriteAllText((Resolve-Path $path), ($manifest | ConvertTo-Json -Depth 10) + "`n")
}
Write-Host "served $($feed.x64.name), bucket had $(if ($changed) { 'an older version' } else { 'it already' })"
if ($env:GITHUB_OUTPUT) { "changed=$($changed.ToString().ToLower())" | Out-File -Append -Encoding utf8 $env:GITHUB_OUTPUT }
