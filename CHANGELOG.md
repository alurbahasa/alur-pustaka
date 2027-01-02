# Changelog

Semua perubahan penting pada proyek ini dicatat di sini.

Format mengikuti [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
dan proyek ini menggunakan [Semantic Versioning](https://semver.org/lang/id/).

Isi tiap versi diringkas; heading semua versi tetap ada karena dipakai workflow rilis.
## [Unreleased]

### Added

- `tema_atur`: tema gelap untuk bilah judul, latar, kontrol dasar, editor, pohon, bilah alat, tab, papan status, menu, tombol tekan, kombo, dan pembagi.
- `bilah_tegak`, `bilah_ikon`, `bilah_lebar`: bilah tegak berikon per DPI dengan petunjuk.
- `pohon` dan `simpul`: kontrol pohon dengan muat saat dibuka.
- Pintasan menu bertahap, mis. `Ctrl+K Ctrl+O`.
- `tahan_tombol`: Enter, Esc, dan panah pada `masukan` dan `daftar` menjadi peristiwa; klik ganda `daftar` mengirim `Diaktifkan`.
- Jendela memakai ikon aplikasi (`[aplikasi] ikon`).
- Cari dan ganti `editor`: `cari`, `seleksi_ambil`, `seleksi_atur`, `seleksi_ganti`, tipe `Rentang` dan `OpsiCari`.
- Kolom kursor, `Rentang`, dan panjang `warnai` bersatuan byte UTF-8, sama dengan indeks `teks`; posisi di tengah karakter ditolak.
- Perintah sunting `editor`: `urungkan`, `ulangi`, `potong`, `salin`, `tempel`, `pilih_semua`, serta status `dapat_urungkan` dan `dapat_ulangi`.
- Dokumen centang butir menu lewat `centang_atur` dan `dicentang`.
- `editor` dan `warnai`: editor kode RichEdit bernomor baris dengan pewarnaan rentang di luar riwayat urungkan.
- `pembagi` dan `pembagi_posisi`: pembagi panel yang digeser tetikus atau panah.
- `tab_dokumen` dan `butir_hapus`: tab dokumen; `butir_hapus` berlaku juga untuk daftar dan kombo.
- `bilah`, `bilah_tombol`, `bilah_tinggi`: bilah alat terikat butir menu.
- `tata`, `judul_atur`, `font_tetap`, dan kursor `area_teks`.
- `tahan_penutupan`: aplikasi dapat menahan penutupan jendela.
- Kerangka paket `gui`.
- Modul `gui.dasar`: tabel handle, antrean peristiwa, skala DPI.
- Modul `gui.windows.lebar`: konversi UTF-8 dan UTF-16, LF dan CRLF.
- Modul `gui.windows.menu`: menu, butir, centang, dan pintasan.
- Modul `gui.windows.dialog`: dialog pesan, berkas, dan folder.
- API publik `gui.gui` dan tipe `gui.peristiwa`.
- Contoh `contoh/gui`.
- Panduan manifes aplikasi di `docs/gui.md`.


## [0.0.0] - 2026-11-09

- Bismillah.