$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$pubspecs = @()
$pubspecs += Get-ChildItem -Path "$root\apps\*\pubspec.yaml" -ErrorAction SilentlyContinue
$pubspecs += Get-ChildItem -Path "$root\packages\*\pubspec.yaml" -ErrorAction SilentlyContinue
$pubspecs += Get-ChildItem -Path "$root\packages\features\*\pubspec.yaml" -ErrorAction SilentlyContinue

foreach ($pubspec in $pubspecs) {
    $dir = $pubspec.DirectoryName
    if (-not (Test-Path (Join-Path $dir 'test'))) { continue }
    Write-Host "▶ flutter test: $dir" -ForegroundColor Cyan
    Push-Location $dir
    try {
        flutter test --no-pub
        if ($LASTEXITCODE -ne 0) { throw "flutter test failed in $dir (exit $LASTEXITCODE)" }
    } finally {
        Pop-Location
    }
}
