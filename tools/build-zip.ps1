# Runs the checks, then builds dist\SMPShop.zip and compares it with the folder.
#   powershell -ExecutionPolicy Bypass -File tools\build-zip.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$pack = Join-Path $root 'SMPShop'
$dist = Join-Path $root 'dist'
$zipPath = Join-Path $dist 'SMPShop.zip'

& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'check.ps1')
if ($LASTEXITCODE -ne 0) { Write-Output 'Zip not built: fix the problems above first.'; exit 1 }

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
if (-not (Test-Path -LiteralPath $dist)) { [void](New-Item -ItemType Directory -Path $dist) }
if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force -Confirm:$false }

$packFull = (Resolve-Path -LiteralPath $pack).Path
$files = @(Get-ChildItem -LiteralPath $packFull -Recurse -File | Sort-Object FullName)
# Compress-Archive is avoided: in PowerShell 5.1 it can write backslash paths.
$zip = [IO.Compression.ZipFile]::Open($zipPath, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($f in $files) {
        $name = $f.FullName.Substring($packFull.Length + 1).Replace('\', '/')
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $name)
    }
} finally { $zip.Dispose() }

# Re-open and compare every byte.
$bad = @()
$zip = [IO.Compression.ZipFile]::OpenRead($zipPath)
try {
    if ($zip.Entries.Count -ne $files.Count) { $bad += "zip has $($zip.Entries.Count) entries, folder has $($files.Count) files" }
    if (-not $zip.GetEntry('pack.mcmeta')) { $bad += 'pack.mcmeta is not at the top level' }
    foreach ($e in $zip.Entries) {
        if ($e.FullName.Contains('\')) { $bad += "backslash in $($e.FullName)" }
        $ms = New-Object IO.MemoryStream
        $s = $e.Open(); try { $s.CopyTo($ms) } finally { $s.Dispose() }
        $src = Join-Path $packFull $e.FullName
        if (-not (Test-Path -LiteralPath $src)) { $bad += "$($e.FullName) is not in the folder"; continue }
        if ([Convert]::ToBase64String($ms.ToArray()) -cne [Convert]::ToBase64String([IO.File]::ReadAllBytes($src))) { $bad += "$($e.FullName) differs from the folder" }
    }
} finally { $zip.Dispose() }
if ($bad.Count) { $bad | ForEach-Object { Write-Output "  FAIL  $_" }; exit 1 }
Write-Output "Built $zipPath ($($files.Count) files, identical to the folder)"
exit 0
