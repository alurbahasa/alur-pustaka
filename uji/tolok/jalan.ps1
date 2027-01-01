# Tolok ukur (Windows), dijalankan dari akar repo; TSV di stdout.
param([Parameter(Mandatory)][string]$Alur, [Parameter(Mandatory)][string]$Pustaka, [Parameter(Mandatory)][string]$Keluaran)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force $Keluaran | Out-Null
& $Alur bangun uji/tolok/ukur.alur --pustaka-standar $Pustaka -o "$Keluaran/ukur.exe"
if ($LASTEXITCODE -ne 0) { throw 'ukur gagal dibangun' }
"# $(& $Alur --versi)"
"# cpu $((Get-ItemProperty 'HKLM:\HARDWARE\DESCRIPTION\System\CentralProcessor\0').ProcessorNameString.Trim())"
"program`tmetrik`tnilai"
& "$Keluaran/ukur.exe" $Alur $Pustaka $Keluaran
if ($LASTEXITCODE -ne 0) { throw 'tolok ukur gagal' }
