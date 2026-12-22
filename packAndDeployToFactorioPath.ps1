#Requires -Version 5.1
<#
.SYNOPSIS
    Packages src as a Factorio Mod Portal ZIP and installs it locally.
.PARAMETER ModPath
    Override the Factorio mods folder, for example for a portable installation.
.EXAMPLE
    .\packAndDeployToFactorioPath.ps1
#>
param(
    [string]$ModPath = (Join-Path $env:APPDATA 'Factorio\mods')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$source = Join-Path $PSScriptRoot 'src'
$info = Get-Content -LiteralPath (Join-Path $source 'info.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($info.name -notmatch '^[a-zA-Z0-9_-]{4,49}$' -or $info.version -notmatch '^[0-9]{1,5}\.[0-9]{1,5}\.[0-9]{1,5}$' -or
    ($info.version.Split('.') | Where-Object { [int]$_ -gt 65535 })) {
    throw 'Invalid Factorio mod name or version in src\info.json.'
}

$package = "$($info.name)_$($info.version)"
$ModPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ModPath)
$destination = Join-Path $ModPath "$package.zip"
if ($destination.StartsWith("$source\", [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Choose a mods folder outside src so the archive cannot include itself.'
}
$temporary = Join-Path $ModPath ([IO.Path]::GetRandomFileName())

# An unpacked development copy can take precedence over the release ZIP.
foreach ($folder in $package, $info.name) {
    $unpacked = Join-Path $ModPath $folder
    if (Test-Path -LiteralPath $unpacked -PathType Container) {
        throw "Move the unpacked mod out of the mods folder before deploying: $unpacked"
    }
}

[IO.Directory]::CreateDirectory($ModPath) | Out-Null
try {
    $archive = [IO.Compression.ZipFile]::Open($temporary, 'Create')
    try {
        foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse) {
            $relative = $file.FullName.Substring($source.Length + 1).Replace('\', '/')
            if ($relative -match '(^|/)\.' -or $file.Name -in 'Thumbs.db', 'desktop.ini') { continue }

            [IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $file.FullName, "$package/$relative", [IO.Compression.CompressionLevel]::Optimal
            ) | Out-Null
        }
    }
    finally {
        $archive.Dispose()
    }

    # Replace only this version, after the complete ZIP has been closed.
    if ([IO.File]::Exists($destination)) {
        [IO.File]::Replace($temporary, $destination, [System.Management.Automation.Language.NullString]::Value)
    }
    else {
        [IO.File]::Move($temporary, $destination)
    }
}
finally {
    if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
}

Get-Item -LiteralPath $destination
