# Paket `gui`

## Manifes aplikasi

Aplikasi Windows wajib menyatakan manifes di `alur.paket`:

```toml
[aplikasi]
manifes_windows = "aplikasi.manifest"
```

Manifes memuat Common Controls v6 dan kesadaran DPI `PerMonitorV2`. Contoh: [aplikasi.manifest](../contoh/gui/aplikasi.manifest).

## Ikon

Jendela dan taskbar memakai ikon aplikasi dari `alur.paket`; tanpa baris ini dipakai ikon bawaan:

```toml
[aplikasi]
ikon = "ikon.ico"
```

## Menahan penutupan

Setelah `gui.tahan_penutupan(a, j, benar)`, tombol tutup hanya mengirim `Ditutup` bersumber `j`. Tutup jendela dengan `gui.hancurkan(a, j)`.

## Tombol dan klik ganda

Setelah `gui.tahan_tombol(a, o, benar)` pada `masukan` atau `daftar`, tombol dikirim sebagai peristiwa bersumber `o`:

| Tombol | Peristiwa |
| --- | --- |
| Enter | `Diaktifkan` |
| Esc | `Dibatalkan` |
| Panah atas, bawah (hanya `masukan`) | `PanahAtas`, `PanahBawah` |

Tombol tersebut tidak lagi menekan tombol bawaan atau menutup jendela. Panah pada `daftar` tetap memindah pilihan dan mengirim `ButirBerubah`. Klik ganda pada `daftar` selalu mengirim `Diaktifkan`.

## Pintasan bertahap

`gui.butir_menu(a, m, "&Buka\tCtrl+K Ctrl+O")` mengirim `MenuDipilih` sesudah kedua ketukan. Ketukan kedua boleh tanpa Ctrl atau Alt (`Ctrl+K O`). Sesudah ketukan pertama, Esc, tombol lain, atau klik tetikus membatalkan. Butir nonaktif tidak mengirim apa pun. Bila ketukan pertama juga pintasan tunggal, pintasan bertahap yang berlaku.

## Kontrol pohon

`gui.pohon(a, j, x, y, l, t)` membuat pohon. `gui.simpul(a, induk, isi)` menambah anak terakhir pada pohon atau simpul.

| Keperluan | Fungsi |
| --- | --- |
| Buka, tutup, status | `simpul_buka`, `simpul_terbuka` |
| Pilihan | `simpul_pilih`, `pohon_terpilih` |
| Teks | `teks_atur`, `teks_ambil` |
| Hapus | `hancurkan` (simpul dan turunannya), `butir_kosongkan` (pohon atau anak simpul) |

Pilihan oleh pemakai mengirim `ButirBerubah`; Enter dan klik ganda mengirim `Diaktifkan`; keduanya bersumber pohon.

Muat saat dibuka: panggil `simpul_beranak(a, s, benar)`. Saat dibuka dan belum beranak, `s` mengirim `Dibuka`; tambahkan anaknya lalu panggil `simpul_buka(a, s, benar)`.

## Bilah tegak

`gui.bilah_tegak(a, j)` membuat bilah di sisi kiri jendela. `gui.bilah_ikon(a, b, butir, "ikon/cari.ico", "Cari")` menambah tombol berikon yang terikat butir menu; teks terakhir menjadi tooltip dan nama aksesibel. Sertakan beberapa ukuran (24, 30, 36, 48) dalam `.ico` agar tajam di tiap DPI. Tata kontrol di kanan `gui.bilah_lebar(a, b)`.

## Tema

`gui.tema_atur(a, j, pr.Tema.Gelap)` menggelapkan bilah judul, latar, kontrol dasar, editor, pohon, bilah alat, tab, papan status, menu, tombol tekan, kombo, dan pembagi; `pr.Tema.Terang` mengembalikannya. Hasil `salah` bila Windows tidak mendukung atau kontras tinggi aktif. Bilah gulir, panah gulir tab, garis bawah bilah menu, tepi menu turun, dan tepi kontrol bawaan masih terang. Tombol tekan gelap memerlukan manifes Common Controls v6. Ganti tema mereset warna editor: panggil `warnai` lagi.

## Tata, judul, font, kursor

- `gui.tata(a, o, x, y, l, t)` mengatur posisi kontrol; panggil saat `UkuranBerubah`.
- `gui.judul_atur(a, j, isi)` mengganti judul jendela.
- Khusus `area_teks`: `gui.font_tetap`, `gui.kursor_baris`, `gui.kursor_kolom`, `gui.kursor_pindah(a, o, baris, kolom)`. Baris dihitung menurut LF; kolom dalam byte UTF-8 (sama dengan indeks `teks`), dan posisi di tengah karakter ditolak.

## Tab dokumen

`gui.tab_dokumen(a, j, x, y, l, t)` membuat deretan tab. Isi diatur dengan `butir_*` dan `butir_hapus`; ganti tab mengirim `ButirBerubah`. Menghapus tab terpilih mengosongkan pilihan. Taruh isi tiap tab di bawah deretan, jangan menimpanya.

## Pembagi panel

`gui.pembagi(a, j, tegak, x, y, l, t)` membuat garis yang digeser tetikus atau tombol panah. Geser mengirim `NilaiBerubah`; baca `gui.pembagi_posisi(a, p)` lalu tata panel dengan `gui.tata`.

## Editor kode

`gui.editor(a, j, x, y, l, t)` membuat editor bernomor baris tanpa bungkus baris. Isi, kursor, dan font memakai `teks_atur`, `teks_ambil`, `kursor_*`, dan `font_tetap`. Perubahan isi mengirim `NilaiBerubah`. Tempel selalu teks polos; seret-lepas tidak didukung. Tab masuk ke isi; `Ctrl+Tab` pindah ke kontrol berikutnya.

`gui.warnai(a, e, baris, kolom, n, 0xRRGGBB)` mewarnai `n` byte UTF-8 dalam satu baris; hasil `salah` bila di luar isi atau di tengah karakter. Pewarnaan tidak masuk riwayat urungkan dan tidak mengirim `NilaiBerubah`.

## Perintah sunting

Untuk `editor`: `gui.urungkan`, `gui.ulangi`, `gui.potong`, `gui.salin`, `gui.tempel`, `gui.pilih_semua`. `gui.dapat_urungkan` dan `gui.dapat_ulangi` membaca status untuk `izin_atur`; baca ulang saat `NilaiBerubah`. `teks_atur` mengosongkan riwayat.

## Cari dan ganti

Untuk `editor`: `gui.seleksi_ambil` dan `gui.seleksi_atur` memakai `pr.Rentang` (baris dan kolom mulai 1, kolom dalam byte UTF-8). `gui.cari(a, e, pola, pr.OpsiCari(mundur: salah, peka: salah, melingkar: benar))` mencari dari seleksi, lalu memilih dan menggulir hasilnya; pola tidak boleh melewati baris. `gui.seleksi_ganti` mengganti seleksi sebagai satu langkah urungkan.

## Butir menu bercentang

`gui.centang_atur(a, butir, benar)` memberi tanda centang pada butir menu; `gui.dicentang(a, butir)` membacanya. Klik hanya mengirim `MenuDipilih`; aplikasi yang mengubah centang.

## Bilah alat

`gui.bilah(a, j)` membuat bilah di atas area klien. `gui.bilah_tombol(a, b, butir, isi)` mengikat tombol ke butir menu: klik mengirim `MenuDipilih`, izin mengikuti `izin_atur`. Tata kontrol di bawah `gui.bilah_tinggi(a, b)`.
