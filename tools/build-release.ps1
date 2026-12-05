# build-release.ps1 -- pack the repo into the release zip(s) under build\
#
# Reads the zip name from build\patch.json, e.g. {"name":"...v1.8.zip"}.
# Everything in the repo is packed EXCEPT repo-only material (README, LICENSE,
# CHANGELOG, DISCLAIMER, docs\, tools\, build\, .git*) -- that exclusion list is
# ASCII, so this script stays ASCII-only on purpose: Windows PowerShell 5.1
# mis-decodes UTF-8-without-BOM scripts.
#
# Usage:
#   pwsh -NoProfile -File tools\build-release.ps1
#   pwsh -NoProfile -File tools\build-release.ps1 -KeepStage

[CmdletBinding()]
param(
    [switch]$KeepStage,
    [string]$StageRoot = $env:TEMP
)

$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $toolsDir
$buildDir = Join-Path $repo 'build'
$patchPath = Join-Path $buildDir 'patch.json'
if (-not (Test-Path -LiteralPath $patchPath)) { throw "missing $patchPath" }
if (-not (Test-Path -LiteralPath $buildDir)) { New-Item -ItemType Directory -Force -Path $buildDir | Out-Null }

$patch = [IO.File]::ReadAllText($patchPath, [Text.Encoding]::UTF8) | ConvertFrom-Json
$zipName = [string]$patch.name
if (-not $zipName) { throw 'build\patch.json has no "name"' }
$folder = [IO.Path]::GetFileNameWithoutExtension($zipName)
$verMatch = [regex]::Match($folder, 'v(\d[\d.]*)$')
$version = if ($verMatch.Success) { $verMatch.Groups[1].Value } else { 'dev' }

$excludeTop = @('.git', '.github', '.gitignore', '.gitattributes', 'build',
    'docs', 'tools', 'README.md', 'README.en.md', 'LICENSE', 'CHANGELOG.md',
    'DISCLAIMER.md', 'unpacked', 'node_modules')

# ---- stage ----
$stage = Join-Path $StageRoot ("zd-build-" + [guid]::NewGuid().ToString('N'))
$dest = Join-Path $stage $folder
New-Item -ItemType Directory -Force -Path $dest | Out-Null

$copied = 0
foreach ($item in Get-ChildItem -LiteralPath $repo -Force) {
    if ($excludeTop -contains $item.Name) { continue }
    if ($item.Name -like '*.tmp') { continue }
    Copy-Item -LiteralPath $item.FullName -Destination $dest -Recurse -Force
    if ($item.PSIsContainer) {
        $copied += @(Get-ChildItem -LiteralPath (Join-Path $dest $item.Name) -Recurse -File -Force).Count
    } else {
        $copied++
    }
}

# ---- sanity: the payload must ship, plaintext must not ----
$binaries = @(Get-ChildItem -LiteralPath $dest -Recurse -File -Force -Filter 'payload.bin')
if ($binaries.Count -lt 2) { throw ("staged package is incomplete: expected 2 payload.bin (win + mac), got " + $binaries.Count) }
$bats = @(Get-ChildItem -LiteralPath $dest -Recurse -File -Force -Filter '*.bat')
if ($bats.Count -lt 3) { throw ("staged package is incomplete: expected >=3 .bat launchers, got " + $bats.Count) }
$leak = Get-ChildItem -LiteralPath $dest -Recurse -File -Force |
    Where-Object { $_.Name -match '^(SOUL|IDENTITY|USER|MEMORY|kernel|reminder)\.md$' }
if ($leak) { throw ("plaintext persona file(s) would ship: " + (($leak | ForEach-Object Name) -join ', ')) }

# ---- zip ----
Add-Type -AssemblyName System.IO.Compression.FileSystem
$outZip = Join-Path $buildDir $zipName
if (Test-Path -LiteralPath $outZip) { Remove-Item -LiteralPath $outZip -Force }
[IO.Compression.ZipFile]::CreateFromDirectory($dest, $outZip, [IO.Compression.CompressionLevel]::Optimal, $true)

$aliasZip = Join-Path $buildDir ("zhudong-workbuddy-v{0}.zip" -f $version)
Copy-Item -LiteralPath $outZip -Destination $aliasZip -Force

# ---- drop stale releases of other versions ----
Get-ChildItem -LiteralPath $buildDir -File -Filter '*.zip' |
    Where-Object { $_.Name -ne $zipName -and $_.Name -ne (Split-Path -Leaf $aliasZip) } |
    ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force; Write-Output ("removed stale " + $_.Name) }

if (-not $KeepStage) { Remove-Item -LiteralPath $stage -Recurse -Force }

$fi = Get-Item -LiteralPath $outZip
Write-Output ''
Write-Output ("package = {0}" -f $folder)
Write-Output ("files   = {0}" -f $copied)
Write-Output ("zip     = {0}  ({1:N0} bytes)" -f $fi.FullName, $fi.Length)
Write-Output ("alias   = {0}" -f $aliasZip)
Write-Output 'RESULT: OK'
