# Pub get + codegen + format check + static analysis + every test suite. Stops at the first failure.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Invoke-Step([string]$Title, [scriptblock]$Command) {
    Write-Host "`n=== $Title" -ForegroundColor Cyan
    & $Command
    if ($LASTEXITCODE -ne 0) { throw "$Title failed (exit $LASTEXITCODE)" }
}

Invoke-Step 'pub get'  { flutter pub get }
Invoke-Step 'codegen'  { & "$PSScriptRoot\tool\gen.ps1" }
Invoke-Step 'format'   { dart format --output=none --set-exit-if-changed apps packages }
Invoke-Step 'analyze'  { flutter analyze --no-pub }
Invoke-Step 'test all' { & "$PSScriptRoot\tool\test.ps1" }

Write-Host "`nAll checks passed." -ForegroundColor Green
