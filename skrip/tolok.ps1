# Tolok ukur `Dasar` lawan pohon kerja dalam satu sesi; jalankan `siapkan.ps1` dulu.
param([string]$Kerja = (Join-Path $env:TEMP 'alur-pustaka'), [string]$Dasar = 'main', [string]$Rilis = '', [switch]$Tulis)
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
# Mundur: `ukuran` lawan acuan `Dasar` dan rilis; waktu dan memori lawan ukuran `Dasar` sesi ini.
$ambang = @{ ukuran = 1.0; memori = 1.05; jalan = 1.1; kompilasi = 1.1 }
function mundur($lama, $baru) {
    $u = nilai $lama
    $b = nilai $baru
    $a = nilai (Get-Content (Join-Path $utama 'uji\tolok\acuan.tsv'))
    $t = nilai $acuanRilis
    foreach ($k in $b.Keys) {
        $metrik = ($k -split ' ')[1]
        $r = if ($metrik -eq 'ukuran') { $a[$k] } else { $u[$k] }
        if ($r -and $b[$k] -gt $ambang[$metrik] * $r) { $k }
        if ($metrik -eq 'ukuran' -and $t[$k] -and $b[$k] -gt $t[$k]) { "$k (rilis $Rilis)" }
    }
}

if (-not $Rilis) { $Rilis = git -C $repo tag --merged $Dasar --list 'gui/v*' --sort=-v:refname | Select-Object -First 1 }
$acuanRilis = @()
if ($Rilis) {
    $acuanRilis = @(git -C $repo show "${Rilis}:uji/tolok/acuan.tsv")
    if ($LASTEXITCODE -ne 0) { throw "acuan rilis $Rilis gagal" }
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
$pesan = if ($turun) { "mundur melewati ambang: $($turun -join ', ')" } else { 'tidak mundur' }
$pesan
if ($env:GITHUB_STEP_SUMMARY) {
    if ($turun) { "::warning::$pesan" }
    (@("**$pesan**", '```') + $hasil + '```') | Out-File -Append -Encoding utf8 $env:GITHUB_STEP_SUMMARY
}
if ($Tulis) { [IO.File]::WriteAllText((Join-Path $repo 'uji\tolok\acuan.tsv'), ($baru -join "`n") + "`n") }
$global:LASTEXITCODE = 0
