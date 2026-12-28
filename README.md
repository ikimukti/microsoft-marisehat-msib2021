# Microsoft MariSehat MSIB 2021

Repository for the Microsoft MSIB 2021 Capstone project. MariSehat aims to support the community by conveying information about COVID-19, so that various factors can be considered in making related decisions in each province in Indonesia.

Repo ini adalah arsip dataset capstone MSIB 2021 tentang COVID-19 di Indonesia. Isi utamanya satu file dataset mentah; belum ada kode analisis/notebook di repo ini.

## Status

- Status pemeliharaan: belum dinyatakan aktif/arsip oleh pemilik (konten dataset terakhir dari 2021; lihat issue audit).
- Branch default: `main`.
- Lisensi: lihat `LICENSE` (GPL-3.0 yang sudah ada; cakupan lisensi untuk dataset perlu penjelasan pemilik — lihat issue audit).

## Isi repo

| File | Keterangan |
|---|---|
| `Dataset Raw - MariSehat.csv` | Dataset mentah COVID-19: 16.283 baris data + 1 baris header, 41 kolom, 3.764.997 byte. Lokasi: 34 lokasi (level Country dan Province). Baris pertama `1/8/2020`, baris terakhir `7/9/2021` (format tanggal apa adanya di file, diduga bulan/tanggal/tahun — belum terverifikasi dari sumber). |
| `DATA_DICTIONARY.md` | Kamus data 41 kolom berdasarkan nama kolom; sumber dan rumus belum terverifikasi. |
| `LICENSE` | GPL-3.0. |
| `.woodpecker.yaml` | CI Woodpecker lokal (smoke test saja saat ini). |

## Cara membuka dataset

Dataset adalah CSV biasa; buka dengan spreadsheet atau pustaka CSV. Perhatian yang terbukti dari file:

- Header diawali BOM UTF-8 — parser Python sebaiknya memakai `encoding="utf-8-sig"`.
- Kolom persen (mis. `Case Fatality Rate`) tersimpan sebagai teks seperti `55.56%`, bukan angka.
- Ada nilai anomali yang belum dijelaskan (mis. `Total Active Cases` negatif); lihat issue audit kualitas data sebelum memakai untuk keputusan.

## Berkontribusi / melaporkan kesalahan data

Lihat `CONTRIBUTING.md` dan template issue di `.github/ISSUE_TEMPLATE/`. Laporan kesalahan data wajib menyertakan nama kolom, contoh baris (tanggal + lokasi), nilai saat ini, dan sumber pembanding.
