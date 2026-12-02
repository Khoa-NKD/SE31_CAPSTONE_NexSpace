# Format check + static analysis + every test suite. Stops at the first failure.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Invoke-Step([string]$Title, [scriptblock]$Command) {
    Write-Host "`n=== $Title" -ForegroundColor Cyan
    & $Command
    if ($LASTEXITCODE -ne 0) { throw "$Title failed (exit $LASTEXITCODE)" }
}

Invoke-Step 'pub get'        { flutter pub get }
Invoke-Step 'format'         { dart format --output=none --set-exit-if-changed api_sdk shared app/lib app/test }
Invoke-Step 'analyze'        { dart analyze --fatal-infos api_sdk shared app }
Invoke-Step 'test api_sdk'   { Push-Location api_sdk; dart test; Pop-Location }
Invoke-Step 'test shared'    { Push-Location shared;  dart test; Pop-Location }
Invoke-Step 'test app'       { Push-Location app;     flutter test; Pop-Location }

Write-Host "`nAll checks passed." -ForegroundColor Green
