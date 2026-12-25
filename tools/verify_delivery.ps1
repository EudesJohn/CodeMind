param(
    [string]$EvidenceDirectory = (Join-Path (Split-Path -Parent $PSScriptRoot) 'evidence\delivery-0.10\android-final'),
    [string]$CourseCatalogExport
)

# A separate PowerShell process can keep this verification running when the
# interactive client reconnects. The result file is written only at completion.
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$sourceSnapshotExclusions = @('tools/team_chat/')
$teamChatRoot = (Join-Path $projectRoot 'tools\team_chat') + [System.IO.Path]::DirectorySeparatorChar

function Get-SourceSnapshot {
    $directories = @('app\lib', 'app\test', 'app\tool', 'app\assets', 'app\web', 'app\android\app\src', 'tools')
    $files = @('app\pubspec.yaml', 'app\pubspec.lock', 'app\analysis_options.yaml',
        'app\android\app\build.gradle.kts', 'app\android\build.gradle.kts',
        'app\android\settings.gradle.kts', 'app\android\gradle.properties',
        'app\android\gradle\wrapper\gradle-wrapper.properties',
        'docs\manuals\sources.json') | ForEach-Object {
        Get-Item -LiteralPath (Join-Path $projectRoot $_)
    }
    $files += $directories | ForEach-Object {
        Get-ChildItem -LiteralPath (Join-Path $projectRoot $_) -File -Recurse -Force |
            Where-Object {
                $_.FullName -notmatch '\\(node_modules|__pycache__)\\' -and
                -not $_.FullName.StartsWith($teamChatRoot, [System.StringComparison]::OrdinalIgnoreCase)
            }
    }
    @($files | Sort-Object FullName -Unique | ForEach-Object {
        [ordered]@{
            path = $_.FullName.Substring($projectRoot.Length + 1).Replace('\', '/')
            sha256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
        }
    }) | ConvertTo-Json -Depth 4 -Compress
}

if (Test-Path -LiteralPath $EvidenceDirectory) {
    throw 'Utiliser un nouveau dossier de preuves pour ne pas confondre deux executions.'
}
New-Item -ItemType Directory -Path $EvidenceDirectory | Out-Null
$resultPath = Join-Path $EvidenceDirectory 'result.json'
$started = [DateTimeOffset]::Now
$status = 'failed'
$failure = $null
$stableSources = $false
$artifact = $null
$deliveryLock = [System.IO.File]::Open(
    (Join-Path $projectRoot 'evidence\delivery-android.lock'),
    [System.IO.FileMode]::OpenOrCreate,
    [System.IO.FileAccess]::ReadWrite,
    [System.IO.FileShare]::None)
Start-Transcript -LiteralPath (Join-Path $EvidenceDirectory 'verification.log') | Out-Null
try {
    $snapshot = Get-SourceSnapshot
    $snapshot | Set-Content -LiteralPath (Join-Path $EvidenceDirectory 'source-hashes.json') -Encoding UTF8
    $buildArguments = @{}
    if ($CourseCatalogExport) {
        $buildArguments.CourseCatalogExport = (Resolve-Path -LiteralPath $CourseCatalogExport).Path
    }
    & (Join-Path $PSScriptRoot 'build_android.ps1') @buildArguments | Out-Default
    if ($snapshot -ne (Get-SourceSnapshot)) { throw 'Les sources ont change pendant la verification ; relancer dans un nouveau dossier.' }
    $stableSources = $true
    $manifest = Get-Content -LiteralPath (Join-Path $projectRoot 'app\pubspec.yaml') -Raw
    if ($manifest -notmatch '(?m)^version:\s*(\d+\.\d+\.\d+)\+(\d+)\s*$') { throw 'Version de livraison absente.' }
    $apk = Get-Item -LiteralPath (Join-Path $projectRoot "dist\code-libre-$($Matches[1])-arm64.apk")
    $artifact = [ordered]@{
        path = $apk.FullName.Substring($projectRoot.Length + 1).Replace('\', '/')
        bytes = $apk.Length
        sha256 = (Get-FileHash -LiteralPath $apk.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    }
    $status = 'passed'
} catch {
    $failure = $_.Exception.Message
    Write-Output "Verification interrompue en echec : $failure"
} finally {
    $deliveryLock.Dispose()
    Stop-Transcript | Out-Null
    [ordered]@{
        status = $status
        started = $started.ToString('o')
        finished = [DateTimeOffset]::Now.ToString('o')
        failure = $failure
        stableSources = $stableSources
        sourceSnapshotExclusions = $sourceSnapshotExclusions
        artifact = $artifact
    } | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $resultPath -Encoding UTF8
}
if ($status -ne 'passed') { exit 1 }
