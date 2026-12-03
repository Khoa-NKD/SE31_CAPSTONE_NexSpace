$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$pubspecs = @()
$pubspecs += Get-ChildItem -Path "$root\apps\*\pubspec.yaml" -ErrorAction SilentlyContinue
$pubspecs += Get-ChildItem -Path "$root\packages\*\pubspec.yaml" -ErrorAction SilentlyContinue
$pubspecs += Get-ChildItem -Path "$root\packages\features\*\pubspec.yaml" -ErrorAction SilentlyContinue

foreach ($pubspec in $pubspecs) {
    $hasCodegen = Select-String -Path $pubspec.FullName -Pattern 'build_runner' -Quiet
    if (-not $hasCodegen) { continue }
    $dir = $pubspec.DirectoryName
    Write-Host "▶ build_runner: $dir" -ForegroundColor Cyan
    Push-Location $dir
    try {
        dart run build_runner build --delete-conflicting-outputs
        if ($LASTEXITCODE -ne 0) { throw "build_runner failed in $dir (exit $LASTEXITCODE)" }
    } finally {
        Pop-Location
    }
}
