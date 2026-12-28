param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot
try {
    $seedArgs = @("run", "--project", "Techora.Api", "--launch-profile", "http", "--", "--seed-demo")
    if ($Force) {
        $seedArgs += "--force"
    }
    & dotnet @seedArgs
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
}
finally {
    Pop-Location
}
