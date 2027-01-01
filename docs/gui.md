# Paket `gui`

## Manifes aplikasi

Aplikasi Windows wajib menyatakan manifes di `alur.paket`:

```toml
[aplikasi]
manifes_windows = "aplikasi.manifest"
```

Manifes memuat Common Controls v6 dan kesadaran DPI `PerMonitorV2`. Contoh: [aplikasi.manifest](../contoh/gui/aplikasi.manifest).

## Menahan penutupan

Setelah `gui.tahan_penutupan(a, j, benar)`, tombol tutup hanya mengirim `Ditutup` bersumber `j`. Tutup jendela dengan `gui.hancurkan(a, j)`.

## Tata, judul, font, kursor

- `gui.tata(a, o, x, y, l, t)` mengatur posisi kontrol; panggil saat `UkuranBerubah`.
- `gui.judul_atur(a, j, isi)` mengganti judul jendela.
- Khusus `area_teks`: `gui.font_tetap`, `gui.kursor_baris`, `gui.kursor_kolom`, `gui.kursor_pindah(a, o, baris, kolom)`. Baris dihitung menurut LF; kolom dalam satuan UTF-16.

## Bilah alat

`gui.bilah(a, j)` membuat bilah di atas area klien. `gui.bilah_tombol(a, b, butir, isi)` mengikat tombol ke butir menu: klik mengirim `MenuDipilih`, izin mengikuti `izin_atur`. Tata kontrol di bawah `gui.bilah_tinggi(a, b)`.
