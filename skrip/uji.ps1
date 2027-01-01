# Uji paket `gui` dan bangun contoh; jalankan `siapkan.ps1` dulu.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-pustaka'))
$ErrorActionPreference = 'Stop'
$Kerja = (Resolve-Path $Kerja).Path
$alur = Join-Path $Kerja 'alur\bangun\alur.exe'
$std = Join-Path $Kerja 'alur\pustaka'
$salin = Join-Path $Kerja 'salin'
& "$PSScriptRoot\salin.ps1" $salin
$gagal = @()
Push-Location $salin
try {
    foreach ($u in Get-ChildItem uji\gui\uji_*.alur) {
        "== $($u.Name)"
        & $alur uji "uji/gui/$($u.Name)" --pustaka-standar $std
        if ($LASTEXITCODE -ne 0) { $gagal += $u.Name }
    }
    foreach ($c in Get-ChildItem contoh\gui\*.alur) {
        "== $($c.Name)"
        & $alur bangun "contoh/gui/$($c.Name)" --pustaka-standar $std -o (Join-Path $salin 'contoh.exe')
        if ($LASTEXITCODE -ne 0) { $gagal += $c.Name }
    }
} finally { Pop-Location }
if ($gagal) { throw "gagal: $($gagal -join ', ')" }
