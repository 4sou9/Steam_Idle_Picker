# Collects the files for a GitHub release into release/ after `tauri build`:
# the installer, a zip that runs without installing, and their SHA-256 checksums.
#
#   pwsh scripts/package-release.ps1            # package the current build
#   pwsh scripts/package-release.ps1 -Tag v1.2.3  # also require the version to match
param([string]$Tag)

$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot
$config = Get-Content (Join-Path $root "src-tauri/tauri.conf.json") -Raw | ConvertFrom-Json
$package = Get-Content (Join-Path $root "package.json") -Raw | ConvertFrom-Json
$cargo = Get-Content (Join-Path $root "src-tauri/Cargo.toml") -Raw
$version = $config.version

$cargoVersion = [regex]::Match($cargo, '(?m)^version = "([^"]+)"').Groups[1].Value
if ($package.version -ne $version -or $cargoVersion -ne $version) {
    throw "Versions differ: tauri.conf.json $version, package.json $($package.version), Cargo.toml $cargoVersion"
}
if ($Tag -and $Tag -ne "v$version") { throw "Tag $Tag does not match version $version" }

$build = Join-Path $root "target/release"
$out = Join-Path $root "release"
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
$staging = Join-Path $out $config.productName
New-Item -ItemType Directory -Path (Join-Path $staging "engine") -Force | Out-Null

# GitHub replaces spaces in asset names with dots; doing it here keeps SHA256SUMS.txt right.
$base = "$($config.productName)_${version}_x64"
$assetBase = $base -replace " ", "."
Copy-Item (Join-Path $build "bundle/nsis/$base-setup.exe") (Join-Path $out "$assetBase-setup.exe")

# Same layout as the installed app: the helper files are looked up next to the exe.
Copy-Item (Join-Path $build "$($package.name).exe") $staging
Copy-Item (Join-Path $root "src-tauri/engine/*") (Join-Path $staging "engine")
Compress-Archive -Path $staging -DestinationPath (Join-Path $out "$assetBase-portable.zip")
Remove-Item $staging -Recurse -Force

$sums = Get-ChildItem $out -File | Sort-Object Name | ForEach-Object {
    "$((Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower())  $($_.Name)"
}
[IO.File]::WriteAllText((Join-Path $out "SHA256SUMS.txt"), ($sums -join "`n") + "`n")
$sums
