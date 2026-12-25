param(
    [string]$Serial = 'ZY22JR5PLH',
    [string]$EvidenceDirectory = (Join-Path (Split-Path -Parent $PSScriptRoot) 'evidence\editor-audit\device-1'),
    [string]$FlutterSdk = 'D:\tools\flutter',
    [string]$AndroidSdk = 'D:\android\sdk',
    [switch]$Smoke,
    [switch]$Runtime,
    [switch]$OnlineDependencies
)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$adb = Join-Path $AndroidSdk 'platform-tools\adb.exe'
$flutter = Join-Path $FlutterSdk 'bin\flutter.bat'
$qaPackage = 'dev.coderebuild.code_libre.editor_audit'
$productionPackage = 'dev.coderebuild.code_libre'
$testTarget = if ($Runtime) { 'integration_test/runtime_device_test.dart' } else { 'integration_test/editors_device_test.dart' }
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
$env:GRADLE_USER_HOME = Join-Path $env:USERPROFILE '.gradle'
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = $FlutterSdk.Replace('\', '/')
$env:EDITOR_AUDIT_EVIDENCE = $EvidenceDirectory
$gradle = Get-ChildItem -LiteralPath (Join-Path $env:GRADLE_USER_HOME 'wrapper\dists\gradle-9.5.0-all') -Filter 'gradle.bat' -File -Recurse |
    Where-Object { $_.Directory.Name -eq 'bin' } | Select-Object -First 1 -ExpandProperty FullName
if (-not $gradle) { throw 'Gradle local absent.' }
New-Item -ItemType Directory -Path $EvidenceDirectory -Force | Out-Null
$resultPath = Join-Path $EvidenceDirectory 'result.json'
if (Test-Path -LiteralPath $resultPath) { throw 'Utiliser un nouveau dossier de preuves.' }

function Get-ProductionFingerprint {
    $pathLine = & $adb -s $Serial shell pm path $productionPackage
    if ($LASTEXITCODE -ne 0 -or -not $pathLine) { throw 'Application utilisateur introuvable sur le telephone.' }
    $base = ($pathLine | Where-Object { $_ -match '/base\.apk$' } | Select-Object -First 1) -replace '^package:', ''
    if (-not $base) { throw 'APK utilisateur introuvable.' }
    $hashLine = & $adb -s $Serial shell sha256sum $base.Trim()
    if ($LASTEXITCODE -ne 0 -or $hashLine -notmatch '^([0-9a-f]{64})\s') { throw 'Empreinte de l’application utilisateur indisponible.' }
    $Matches[1]
}

$status = 'failed'
$failure = $null
$before = $null
$after = $null
$started = [DateTimeOffset]::Now
Start-Transcript -LiteralPath (Join-Path $EvidenceDirectory 'verification.log') | Out-Null
try {
    $before = Get-ProductionFingerprint
    $definitions = @('EDITOR_AUDIT_ISOLATED=true')
    if ($Smoke) { $definitions += 'EDITOR_AUDIT_COURSES=html,css,python,javascript,typescript,react,java,angular' }
    $dartDefines = ($definitions | ForEach-Object { [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($_)) }) -join ','
    Push-Location (Join-Path $projectRoot 'app\android')
    try {
        $dependencyArguments = @('--offline')
        if ($OnlineDependencies) {
            $env:EDITOR_AUDIT_GRADLE_PROXY = & python -c "import urllib.request; p=urllib.request.getproxies(); print(p.get('https') or p.get('http') or p.get('all') or '')"
            if (-not $env:EDITOR_AUDIT_GRADLE_PROXY) { throw 'Aucun proxy configure pour acquerir les composants Android de test.' }
            $dependencyArguments = @('--no-daemon', '--init-script', (Join-Path $PSScriptRoot 'editor_audit_proxy.init.gradle'))
        }
        & $gradle @dependencyArguments --console=plain assembleDebug "-Ptarget=$testTarget" '-Ptarget-platform=android-arm64' '-PeditorAuditSuffix=.editor_audit' "-Pdart-defines=$dartDefines"
        if ($LASTEXITCODE -ne 0) { throw 'Compilation des essais Android en echec.' }
    } finally { Pop-Location }
    $qaApk = Join-Path $EvidenceDirectory 'editors-audit-debug.apk'
    Copy-Item -LiteralPath (Join-Path $projectRoot 'app\build\app\outputs\flutter-apk\app-debug.apk') -Destination $qaApk
    $metadata = & (Join-Path $AndroidSdk 'build-tools\36.0.0\aapt.exe') dump badging $qaApk
    if ($LASTEXITCODE -ne 0 -or -not ($metadata | Where-Object { $_ -match "^package: name='$([regex]::Escape($qaPackage))' " })) {
        throw 'Le paquet de test doit etre separe de l’application utilisateur. Installation refusee.'
    }
    & $adb -s $Serial shell input keyevent KEYCODE_WAKEUP
    Push-Location (Join-Path $projectRoot 'app')
    try {
        & $flutter --no-version-check drive --no-pub --driver=test_driver/editor_audit_driver.dart "--target=$testTarget" "--use-application-binary=$qaApk" -d $Serial --keep-app-running --timeout=1800
        if ($LASTEXITCODE -ne 0) { throw 'Essais des editeurs sur appareil en echec.' }
    } finally { Pop-Location }
    $after = Get-ProductionFingerprint
    if ($before -ne $after) { throw 'L’APK utilisateur a change pendant les essais.' }
    $status = 'passed'
} catch {
    $failure = $_.Exception.Message
    Write-Output $failure
} finally {
    Remove-Item Env:EDITOR_AUDIT_GRADLE_PROXY -ErrorAction SilentlyContinue
    Stop-Transcript | Out-Null
    [ordered]@{
        status = $status
        started = $started.ToString('o')
        finished = [DateTimeOffset]::Now.ToString('o')
        serial = $Serial
        testPackage = $qaPackage
        productionPackage = $productionPackage
        target = $testTarget
        productionSha256Before = $before
        productionSha256After = $after
        failure = $failure
    } | ConvertTo-Json | Set-Content -LiteralPath $resultPath -Encoding UTF8
}
if ($status -ne 'passed') { exit 1 }
