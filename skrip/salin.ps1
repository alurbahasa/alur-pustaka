# Menyalin berkas terlacak git (gui, uji, contoh) ke folder kosong; berkas baru wajib `git add` dulu.
param([Parameter(Mandatory)][string]$Tujuan)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
if (Test-Path $Tujuan) { Remove-Item -Recurse -Force $Tujuan }
foreach ($f in git -C $repo ls-files gui uji contoh) {
    $t = Join-Path $Tujuan $f
    New-Item -ItemType Directory -Force (Split-Path $t -Parent) | Out-Null
    Copy-Item (Join-Path $repo $f) $t
}
