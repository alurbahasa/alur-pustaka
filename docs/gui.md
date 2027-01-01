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
