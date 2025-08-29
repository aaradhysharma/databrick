$ErrorActionPreference = "Stop"
$versionFile = Join-Path $PSScriptRoot "..\VERSION"
$ver = Get-Content $versionFile -Raw
$parts = $ver.Trim().Split('.')
if ($parts.Length -ne 3) { throw "Invalid VERSION format: $ver" }
$major=[int]$parts[0]; $minor=[int]$parts[1]; $patch=[int]$parts[2]
$patch++
$new = "$major.$minor.$patch"
Set-Content -Path $versionFile -Value $new -Encoding UTF8
Write-Host "Bumped version to $new"
