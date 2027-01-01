# Tolok ukur `Dasar` lawan pohon kerja dalam satu sesi; jalankan `siapkan.ps1` dulu.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-pustaka'), [string]$Dasar = 'main', [switch]$Tulis)
$ErrorActionPreference = 'Stop'
$Kerja = (Resolve-Path $Kerja).Path
$repo = Split-Path $PSScriptRoot -Parent
$alur = Join-Path $Kerja 'alur\bangun\alur.exe'
$std = Join-Path $Kerja 'alur\pustaka'
$utama = Join-Path $Kerja 'utama'
$salin = Join-Path $Kerja 'salin'
function ukur($d) {
    Push-Location $d
    try { & "$repo\uji\tolok\jalan.ps1" $alur $std (Join-Path $d 'keluar') } finally { Pop-Location }
}
function nilai($baris) {
    $h = @{}
    foreach ($l in $baris) {
        $k = $l -split "`t"
        if ($k.Count -eq 3 -and $k[2] -match '^\d+$') { $h["$($k[0]) $($k[1])"] = [double]$k[2] }
    }
    $h
}
# Mundur > 10%: `ukuran` lawan acuan `Dasar`; waktu dan memori lawan ukuran `Dasar` sesi ini.
function mundur($lama, $baru) {
    $u = nilai $lama
    $b = nilai $baru
    $a = nilai (Get-Content (Join-Path $utama 'uji\tolok\acuan.tsv'))
    foreach ($k in $b.Keys) {
        $r = if ($k -like '* ukuran') { $a[$k] } else { $u[$k] }
        if ($r -and $b[$k] -gt 1.1 * $r) { $k }
    }
}

if (Test-Path $utama) { Remove-Item -Recurse -Force $utama }
git -C $repo archive --format=zip -o "$utama.zip" $Dasar gui uji
if ($LASTEXITCODE -ne 0) { throw "arsip $Dasar gagal" }
Expand-Archive "$utama.zip" $utama
Remove-Item "$utama.zip"
& "$PSScriptRoot\salin.ps1" $salin

$lama = @(ukur $utama)
$baru = @(ukur $salin)
$turun = @(mundur $lama $baru)
if ($turun) {
    "ukur ulang: $($turun -join ', ')"
    $lama = @(ukur $utama)
    $baru = @(ukur $salin)
    $ulang = @(mundur $lama $baru)
    $turun = @($turun | Where-Object { $ulang -contains $_ })
}
$hasil = @("== $Dasar") + $lama + @('== cabang') + $baru
$hasil
$pesan = if ($turun) { "mundur lebih dari 10%: $($turun -join ', ')" } else { 'tidak mundur' }
$pesan
if ($env:GITHUB_STEP_SUMMARY) {
    if ($turun) { "::warning::$pesan" }
    (@("**$pesan**", '```') + $hasil + '```') | Out-File -Append -Encoding utf8 $env:GITHUB_STEP_SUMMARY
}
if ($Tulis) { [IO.File]::WriteAllText((Join-Path $repo 'uji\tolok\acuan.tsv'), ($baru -join "`n") + "`n") }
$global:LASTEXITCODE = 0
