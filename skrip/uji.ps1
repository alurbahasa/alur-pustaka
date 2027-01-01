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
    # Sumber wajib sudah dalam gaya baku `alur format`.
    foreach ($f in Get-ChildItem gui, uji, contoh -Recurse -Filter *.alur) {
        $asli = [IO.File]::ReadAllText($f.FullName).Replace("`r`n", "`n")
        & $alur format $f.FullName
        if ($LASTEXITCODE -ne 0 -or [IO.File]::ReadAllText($f.FullName).Replace("`r`n", "`n") -cne $asli) { $gagal += "$($f.Name): format" }
    }
    foreach ($u in Get-ChildItem uji\gui\uji_*.alur) {
        "== $($u.Name)"
        & $alur uji "uji/gui/$($u.Name)" --pustaka-standar $std
        if ($LASTEXITCODE -ne 0) { $gagal += $u.Name }
    }
    foreach ($c in Get-ChildItem contoh\gui\*.alur) {
        "== $($c.Name)"
        & $alur bangun "contoh/gui/$($c.Name)" --pustaka-standar $std -o (Join-Path $salin 'contoh.exe')
        if ($LASTEXITCODE -ne 0) { $gagal += $c.Name; continue }
        # Manifes Common Controls v6 dan PerMonitorV2 wajib tertanam.
        $isi = [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes((Join-Path $salin 'contoh.exe')))
        foreach ($m in 'Microsoft.Windows.Common-Controls', 'PerMonitorV2') {
            if (-not $isi.Contains($m)) { $gagal += "$($c.Name): manifes $m" }
        }
    }
    foreach ($p in Get-ChildItem uji\gui\panik_*.alur) {
        "== $($p.Name)"
        $exe = Join-Path $salin 'panik.exe'
        & $alur bangun "uji/gui/$($p.Name)" --pustaka-standar $std -o $exe
        if ($LASTEXITCODE -ne 0) { $gagal += $p.Name; continue }
        # Pesan panik di stderr bukan galat skrip.
        $ErrorActionPreference = 'Continue'
        & $exe
        $ErrorActionPreference = 'Stop'
        if ($LASTEXITCODE -eq 0) { $gagal += "$($p.Name): tidak panik" }
    }
} finally { Pop-Location }
if ($gagal) { throw "gagal: $($gagal -join ', ')" }
# Exit panik yang diharapkan tidak menjadi exit skrip.
$global:LASTEXITCODE = 0
