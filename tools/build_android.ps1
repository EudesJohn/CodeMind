param(
    [string]$FlutterSdk = 'D:\tools\flutter',
    [string]$JavaDirectory = 'C:\Program Files\Android\Android Studio\jbr',
    [string]$AndroidSdk = 'D:\android\sdk',
    [string]$CourseCatalogExport,
    [switch]$Install
)
$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
if ($CourseCatalogExport) {
    $CourseCatalogExport = (Resolve-Path -LiteralPath $CourseCatalogExport).Path
}
$manifest = Get-Content -LiteralPath (Join-Path $projectRoot 'app\pubspec.yaml') -Raw
if ($manifest -notmatch '(?m)^version:\s*(\d+\.\d+\.\d+)\+(\d+)\s*$') { throw 'Version de livraison absente du pubspec.' }
$deliveryVersion = $Matches[1]
$deliveryCode = $Matches[2]
$deliveryDirectory = Join-Path $projectRoot 'dist'
$deliveryName = "code-libre-$deliveryVersion-arm64.apk"
$deliveryApk = Join-Path $deliveryDirectory $deliveryName
if (Test-Path -LiteralPath $deliveryApk) {
    throw "Un APK conserve porte deja cette version : $deliveryName. Preparer une nouvelle version avant de compiler."
}
$flutterCommand = Join-Path $FlutterSdk 'bin\flutter.bat'
$env:MANUALS_DART = Join-Path $FlutterSdk 'bin\cache\dart-sdk\bin\dart.exe'
$env:PYTHONUTF8 = '1'
$env:PYTHONDONTWRITEBYTECODE = '1'
$env:JAVA_HOME = $JavaDirectory
$env:GRADLE_USER_HOME = Join-Path $env:USERPROFILE '.gradle'
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = $FlutterSdk.Replace('\', '/')
$gradleDistribution = Join-Path $env:GRADLE_USER_HOME 'wrapper\dists\gradle-9.5.0-all'
$gradleCommand = Get-ChildItem -LiteralPath $gradleDistribution -Filter 'gradle.bat' -File -Recurse -Force |
    Where-Object { $_.Directory.Name -eq 'bin' } | Select-Object -First 1 -ExpandProperty FullName
if (-not $gradleCommand) { throw 'Gradle 9.5.0 complet est requis dans le cache local.' }

Push-Location (Join-Path $projectRoot 'app')
try {
    & python (Join-Path $projectRoot 'tools\documentary\build_library.py') --verify
    if ($LASTEXITCODE -ne 0) { throw 'Bibliotheque documentaire invalide.' }
    & python -m unittest discover -s (Join-Path $projectRoot 'tools\documentary') -v
    if ($LASTEXITCODE -ne 0) { throw 'Moteur documentaire en echec.' }
    & python (Join-Path $projectRoot 'tools\manuals\verify_manuals.py')
    if ($LASTEXITCODE -ne 0) { throw 'Integrite ou chronologie des manuels invalide.' }
    if ($CourseCatalogExport) {
        & python (Join-Path $projectRoot 'tools\manuals\course_completion_report.py') --catalog-export $CourseCatalogExport
        if ($LASTEXITCODE -ne 0) { throw 'Le bilan des cours ne correspond plus aux sources ou aux manuels.' }
    }
    & python (Join-Path $projectRoot 'tools\verify_runtime_bundle.py') --sources-only
    if ($LASTEXITCODE -ne 0) { throw 'Moteurs d’execution locaux incomplets ou modifies.' }
    & python -m unittest discover -s (Join-Path $projectRoot 'tools\manuals') -v
    if ($LASTEXITCODE -ne 0) { throw 'Tests d’import des manuels en echec.' }
    & $flutterCommand --no-version-check pub get --offline
    if ($LASTEXITCODE -ne 0) { throw 'Resolution des dependances impossible.' }
    & $flutterCommand --no-version-check analyze --no-pub
    if ($LASTEXITCODE -ne 0) { throw 'Analyse statique en echec.' }
    & $flutterCommand --no-version-check test --no-pub --concurrency=1 --reporter expanded
    if ($LASTEXITCODE -ne 0) { throw 'Tests en echec.' }
    $dartCommand = Join-Path $FlutterSdk 'bin\cache\dart-sdk\bin\dart.exe'
    $referenceDirectory = Join-Path $projectRoot 'evidence\recovery'
    $pythonReferences = Join-Path $referenceDirectory 'python-curriculum.json'
    $curriculumReferences = Join-Path $referenceDirectory 'curricula.json'
    & $dartCommand run tool/export_programs.dart (Join-Path $referenceDirectory 'programs.json') (Join-Path $projectRoot 'docs\PROGRAMMES.md')
    if ($LASTEXITCODE -ne 0) { throw 'Export des programmes et projets en echec.' }
    & $dartCommand run tool/export_python_examples.dart $pythonReferences
    if ($LASTEXITCODE -ne 0) { throw 'Export des references Python en echec.' }
    & $dartCommand run tool/export_curriculum.dart $curriculumReferences
    if ($LASTEXITCODE -ne 0) { throw 'Export des cursus en echec.' }
    $foundationReferences = Join-Path $referenceDirectory 'foundations.json'
    & $dartCommand run tool/export_foundations.dart $foundationReferences
    if ($LASTEXITCODE -ne 0) { throw 'Export des introductions et bases en echec.' }
    & python (Join-Path $projectRoot 'tools\check_foundation_examples.py') $foundationReferences
    if ($LASTEXITCODE -ne 0) { throw 'Syntaxe d’un exemple elementaire Python invalide.' }
    & node (Join-Path $projectRoot 'tools\check_foundation_examples.mjs') $foundationReferences
    if ($LASTEXITCODE -ne 0) { throw 'Syntaxe JavaScript ou types TypeScript d’un exemple elementaire invalides.' }
    & python (Join-Path $projectRoot 'tools\check_python_examples.py') $pythonReferences
    if ($LASTEXITCODE -ne 0) { throw 'Un resultat Python de reference est incorrect.' }
    & python (Join-Path $projectRoot 'tools\documentary\check_beginner_examples.py')
    if ($LASTEXITCODE -ne 0) { throw 'Un exemple Python de demarrage est incorrect.' }
    & node (Join-Path $projectRoot 'tools\check_javascript_examples.mjs') $curriculumReferences
    if ($LASTEXITCODE -ne 0) { throw 'Un resultat JavaScript de reference est incorrect.' }
    & node (Join-Path $projectRoot 'tools\check_typescript_examples.mjs') $curriculumReferences
    if ($LASTEXITCODE -ne 0) { throw 'Un contrat ou resultat TypeScript de reference est incorrect.' }
    & node (Join-Path $projectRoot 'tools\web_validation\check_browser_examples.mjs') $curriculumReferences (Join-Path $referenceDirectory 'browser-checks.json')
    if ($LASTEXITCODE -ne 0) { throw 'Une reference HTML/CSS/React est incorrecte dans Chromium.' }
    # Generate release plugin registration before invoking Gradle directly.
    & $flutterCommand --no-version-check build apk --no-pub --config-only --release --target-platform android-arm64 "--build-name=$deliveryVersion" "--build-number=$deliveryCode"
    if ($LASTEXITCODE -ne 0) { throw 'Preparation de la configuration Android release en echec.' }
    $flutterToolsPackages = Join-Path $FlutterSdk 'packages\flutter_tools\.dart_tool\package_config.json'
    & $dartCommand "--packages=$flutterToolsPackages" (Join-Path $PSScriptRoot 'prepare_android_release.dart') $FlutterSdk
    if ($LASTEXITCODE -ne 0) { throw 'Generation des plugins Android release en echec.' }
    Push-Location android
    try {
        & $gradleCommand --offline --console=plain assembleRelease -Ptarget-platform=android-arm64 "-PdeliveryVersionName=$deliveryVersion" "-PdeliveryVersionCode=$deliveryCode"
        if ($LASTEXITCODE -ne 0) { throw 'Compilation Android en echec.' }
    } finally { Pop-Location }
} finally { Pop-Location }

$sourceApk = Join-Path $projectRoot 'app\build\app\outputs\flutter-apk\app-release.apk'
$apksigner = Join-Path $AndroidSdk 'build-tools\36.0.0\apksigner.bat'
& $apksigner verify --verbose $sourceApk
if ($LASTEXITCODE -ne 0) { throw 'Signature APK invalide.' }
& python (Join-Path $projectRoot 'tools\verify_runtime_bundle.py') $sourceApk
if ($LASTEXITCODE -ne 0) { throw 'Les moteurs d’execution ne sont pas embarques dans l’APK.' }
& python (Join-Path $projectRoot 'tools\manuals\verify_manuals.py') --apk $sourceApk
if ($LASTEXITCODE -ne 0) { throw 'Le catalogue ou les passages documentaires de l’APK different des sources validees.' }
$aapt = Join-Path $AndroidSdk 'build-tools\36.0.0\aapt.exe'
$apkMetadata = & $aapt dump badging $sourceApk
if ($LASTEXITCODE -ne 0) { throw 'Lecture des metadonnees APK impossible.' }
$packageLine = $apkMetadata | Where-Object { $_ -like 'package:*' } | Select-Object -First 1
if (-not $packageLine -or
    $packageLine -notmatch "name='dev\.coderebuild\.code_libre'" -or
    $packageLine -notmatch "versionCode='$deliveryCode'" -or
    $packageLine -notmatch "versionName='$([regex]::Escape($deliveryVersion))'") {
    throw "Metadonnees APK incompatibles avec la livraison : $packageLine"
}
Write-Output $packageLine
New-Item -ItemType Directory -Path $deliveryDirectory -Force | Out-Null
# Refuse an output created since the initial check as well as an existing delivery.
[System.IO.File]::Copy($sourceApk, $deliveryApk, $false)
$hash = (Get-FileHash -LiteralPath $deliveryApk -Algorithm SHA256).Hash.ToLowerInvariant()
$checksumLines = Get-ChildItem -LiteralPath $deliveryDirectory -Filter '*.apk' -File | Sort-Object Name | ForEach-Object {
    $artifactHash = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    "$artifactHash  $($_.Name)"
}
$checksumLines | Set-Content -LiteralPath (Join-Path $deliveryDirectory 'SHA256SUMS.txt') -Encoding ascii
if ($Install) {
    & (Join-Path $AndroidSdk 'platform-tools\adb.exe') install -r $deliveryApk
    if ($LASTEXITCODE -ne 0) { throw 'Installation en echec.' }
}
Get-Item -LiteralPath $deliveryApk | Select-Object FullName,Length,LastWriteTime
