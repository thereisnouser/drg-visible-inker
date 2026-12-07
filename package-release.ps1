param(
    [string]$SourcePak = 'build\VisibleInker-Rainbow-PoC.pak'
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
Push-Location $root
try {
    $source = Get-Item -LiteralPath $SourcePak
    if ($source.Length -ne 57611) {
        throw 'Unexpected PAK size. Use the tested 1.0.0 build (57611 bytes).'
    }
    $releaseDir = Join-Path $root 'release'
    New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null
    $pak = Join-Path $releaseDir 'VisibleInker_P.pak'
    $zip = Join-Path $releaseDir 'VisibleInker-v1.0.0.zip'
    Copy-Item -LiteralPath $source.FullName -Destination $pak -Force
    $hash = (Get-FileHash -LiteralPath $source.FullName -Algorithm SHA256).Hash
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
