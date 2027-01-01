#!/usr/bin/env bash
# Tolok ukur (Windows): jalan.sh <alur> <pustaka> <folder_keluaran>; TSV di stdout.
set -euo pipefail
mkdir -p "$3"
"$1" bangun uji/tolok/ukur.alur --pustaka-standar "$2" -o "$3/ukur.exe"
echo "# $("$1" --versi)"
echo "# cpu$(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2)"
printf 'program\tmetrik\tnilai\n'
"$3/ukur.exe" "$1" "$2" "$3"
