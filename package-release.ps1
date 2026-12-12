param(
    [string]$SourcePak = 'build\VisibleInker-v1.0.1-Test_P.pak'
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Push-Location $root
try {
    $source = Get-Item -LiteralPath $SourcePak
    $expectedHash = '3D95E81C51F8BD07D4488696AEEFBE512565337B7053A6A5F7693214ECE81697'
    if ($source.Length -ne 61086) {
        throw 'Unexpected PAK size. Use the tested 1.0.1 build (61086 bytes).'
    }
    $hash = (Get-FileHash -LiteralPath $source.FullName -Algorithm SHA256).Hash
    if ($hash -ne $expectedHash) {
        throw 'Source PAK does not match the tested 1.0.1 build.'
    }
    $releaseDir = Join-Path $root 'release'
    New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null
    $versionDir = Join-Path $releaseDir 'v1.0.1'
    New-Item -ItemType Directory -Force -Path $versionDir | Out-Null
    $pak = Join-Path $versionDir 'VisibleInker_P.pak'
    $zip = Join-Path $releaseDir 'VisibleInker-v1.0.1.zip'
    Copy-Item -LiteralPath $source.FullName -Destination $pak -Force
    if ((Get-FileHash -LiteralPath $pak -Algorithm SHA256).Hash -ne $hash) {
        throw 'PAK copy hash mismatch.'
    }
    Compress-Archive -LiteralPath $pak -DestinationPath $zip -Force
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($zip)
    try {
        if ($archive.Entries.Count -ne 1 -or $archive.Entries[0].FullName -ne 'VisibleInker_P.pak') {
            throw 'Unexpected ZIP contents.'
        }
        $stream = $archive.Entries[0].Open()
        try {
            $zipHash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash
            if ($zipHash -ne $hash) { throw 'Archived PAK hash mismatch.' }
        } finally { $stream.Dispose() }
    } finally { $archive.Dispose() }
    Write-Host "PAK SHA256: $hash"
    Get-Item -LiteralPath $zip | Select-Object FullName, Length
} finally { Pop-Location }
