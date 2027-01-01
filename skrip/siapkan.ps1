# Membangun `alur` dari `main` terbaru di <Kerja>\alur; rilis hanya sebagai seed.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-pustaka'))
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
function jalankan { param($p) & $p @args; if ($LASTEXITCODE -ne 0) { throw "gagal ($LASTEXITCODE): $p $args" } }

New-Item -ItemType Directory -Force $Kerja | Out-Null
$Kerja = (Resolve-Path $Kerja).Path
$klon = Join-Path $Kerja 'alur'
if (-not (Test-Path (Join-Path $klon '.git'))) { jalankan git clone -q https://github.com/alurbahasa/alur $klon }
jalankan git -C $klon fetch -q origin main
jalankan git -C $klon checkout -q --detach origin/main

# Versi dan sha seed milik Makefile repo `alur`.
$mk = Get-Content (Join-Path $klon 'Makefile') -Raw
$versi = [regex]::Match($mk, '(?m)^VERSI_SEED := (\S+)').Groups[1].Value
$sha = [regex]::Match($mk, '(?m)^SHA_SEED_WINDOWS := (\S+)').Groups[1].Value
$nama = "alur-windows-x86_64-$versi"
$zip = Join-Path $Kerja "$nama.zip"
if (-not (Test-Path $zip)) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -UseBasicParsing "https://github.com/alurbahasa/alur/releases/download/v$versi/$nama.zip" -OutFile $zip
}
if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $sha) { throw "sha seed tidak cocok: $zip" }
$seed = Join-Path $Kerja "$nama\alur.exe"
if (-not (Test-Path $seed)) { Expand-Archive -Force $zip $Kerja }

Push-Location $klon
try {
    New-Item -ItemType Directory -Force bangun | Out-Null
    if (Test-Path bangun\pustaka) { Remove-Item -Recurse -Force bangun\pustaka }
    Copy-Item -Recurse pustaka bangun\pustaka
    jalankan $seed bangun sumber/driver/utama.alur -o bangun/alur0.exe
    jalankan .\bangun\alur0.exe bangun sumber/driver/utama.alur --profil rilis --pustaka-standar pustaka -o bangun/alur.exe
    jalankan .\bangun\alur.exe --versi
} finally { Pop-Location }
