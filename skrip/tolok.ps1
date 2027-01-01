# Tolok ukur `main` lawan pohon kerja dalam satu sesi; jalankan `siapkan.ps1` dulu.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-pustaka'))
$ErrorActionPreference = 'Stop'
$Kerja = (Resolve-Path $Kerja).Path
$repo = Split-Path $PSScriptRoot -Parent
$alur = Join-Path $Kerja 'alur\bangun\alur.exe'
$std = Join-Path $Kerja 'alur\pustaka'
$utama = Join-Path $Kerja 'utama'
$salin = Join-Path $Kerja 'salin'
if (Test-Path $utama) { Remove-Item -Recurse -Force $utama }
git -C $repo archive --format=zip -o "$utama.zip" main gui uji
if ($LASTEXITCODE -ne 0) { throw 'arsip main gagal' }
Expand-Archive "$utama.zip" $utama
Remove-Item "$utama.zip"
& "$PSScriptRoot\salin.ps1" $salin
foreach ($d in $utama, $salin) {
    "== $(Split-Path $d -Leaf)"
    Push-Location $d
    # Skrip ukur selalu dari pohon kerja, agar cara ukur kedua sisi sama.
    try { & "$repo\uji\tolok\jalan.ps1" $alur $std (Join-Path $d 'keluar') } finally { Pop-Location }
}
