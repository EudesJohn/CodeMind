param(
    [string]$FlutterSdk = 'D:\tools\flutter',
    [string]$EvidenceDirectory = (Join-Path (Split-Path -Parent $PSScriptRoot) 'evidence\delivery-0.8\web')
)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = $FlutterSdk.Replace('\', '/')
New-Item -ItemType Directory -Path $EvidenceDirectory -Force | Out-Null
$result = Join-Path $EvidenceDirectory 'build-result.json'
if (Test-Path -LiteralPath $result) { throw 'Utiliser un nouveau dossier de preuves.' }
$status = 'failed'
$failure = $null
Start-Transcript -LiteralPath (Join-Path $EvidenceDirectory 'build.log') | Out-Null
Push-Location (Join-Path $projectRoot 'app')
try {
    & (Join-Path $FlutterSdk 'bin\flutter.bat') --no-version-check build web --release --no-pub --no-web-resources-cdn
    if ($LASTEXITCODE -ne 0) { throw 'Compilation web en echec.' }
    $previousLoopbackSetting = $env:PLAYWRIGHT_DISABLE_FORCED_CHROMIUM_PROXIED_LOOPBACK
    try {
        # The test server is deliberately local; external originals still use the configured proxy.
        $env:PLAYWRIGHT_DISABLE_FORCED_CHROMIUM_PROXIED_LOOPBACK = '1'
        & node (Join-Path $projectRoot 'tools\web_validation\smoke_app.mjs') $EvidenceDirectory
        if ($LASTEXITCODE -ne 0) { throw 'Parcours navigateur en echec ; voir report.json et les captures.' }
    } finally {
        if ($null -eq $previousLoopbackSetting) {
            Remove-Item Env:PLAYWRIGHT_DISABLE_FORCED_CHROMIUM_PROXIED_LOOPBACK -ErrorAction SilentlyContinue
        } else {
            $env:PLAYWRIGHT_DISABLE_FORCED_CHROMIUM_PROXIED_LOOPBACK = $previousLoopbackSetting
        }
    }
    $status = 'passed'
} catch {
    $failure = $_.Exception.Message
    Write-Output $failure
} finally {
    Pop-Location
    Stop-Transcript | Out-Null
    [ordered]@{status=$status;finished=[DateTimeOffset]::Now.ToString('o');failure=$failure} |
        ConvertTo-Json | Set-Content -LiteralPath $result -Encoding UTF8
}
if ($status -ne 'passed') { exit 1 }
