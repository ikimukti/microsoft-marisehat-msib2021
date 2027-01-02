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
| `Dataset Raw - MariSehat.csv` | Dataset mentah COVID-19: 16.283 baris data + 1 baris header, 41 kolom, 3.764.997 byte. SHA-256: `faa9ffebcd81ce7486e8cec070628acad3b191d74629de6efb783dd70ab36cdd` (dicatat 2026-12-31; bila dataset dikoreksi, checksum ini dan di `scripts/check_dataset.sh` wajib diperbarui dalam PR yang sama). Lokasi: 34 lokasi (level Country dan Province). Baris pertama `1/8/2020`, baris terakhir `7/9/2021` (format tanggal apa adanya di file, bulan/tanggal/tahun, terbukti dari rentang komponen tanggal di file — lihat `DATA_QUALITY.md`). |
| `data/marisehat-clean.csv` | Versi bersih turunan (36 kolom): tanpa BOM, tanggal ISO, persen numerik, 5 kolom kosong dibuang. Dibuat `scripts/make_clean_dataset.py`; nilai/anomali sama dengan mentah. Lihat `DATA_QUALITY.md`. |
| `DATA_QUALITY.md` | Anomali terhitung, bukti format tanggal, aturan agregasi, transformasi versi bersih. |
| `DATA_DICTIONARY.md` | Kamus data 41 kolom berdasarkan nama kolom; sumber dan rumus belum terverifikasi. |
| `LICENSE` | GPL-3.0. |
| `.woodpecker.yaml` | CI Woodpecker: menjalankan `scripts/check_dataset.sh`. |
| `scripts/check_dataset.sh` | Validasi invariant dataset (kolom, kunci unik, identitas kasus aktif, SHA-256). |
| `AGENTS.md` / `CONTRIBUTING.md` / `SECURITY.md` | Panduan agen, kontribusi, dan laporan temuan sensitif. |
| `.github/` | Template issue/PR dan CODEOWNERS. |

## Cara membuka dataset

Dataset adalah CSV biasa; buka dengan spreadsheet atau pustaka CSV. Perhatian yang terbukti dari file:

- Header diawali BOM UTF-8 — parser Python sebaiknya memakai `encoding="utf-8-sig"`.
- Kolom persen (mis. `Case Fatality Rate`) tersimpan sebagai teks seperti `55.56%`, bukan angka.
- Ada nilai anomali yang belum dijelaskan (mis. `Total Active Cases` negatif); lihat issue audit kualitas data sebelum memakai untuk keputusan.
- **Jangan menjumlahkan baris `Country` (Indonesia) dengan baris `Province`** — itu hitung dobel. Nilai negara juga tidak sama persis dengan jumlah 33 provinsi (mis. 7/9/2021 Total Cases negara 2.455.912 vs jumlah provinsi 2.449.735); lihat issue audit agregasi.
- Deret tiap lokasi mulai pada tanggal berbeda (panel tidak seimbang) dan semua berakhir 7/9/2021; rincian per lokasi ada di `DATA_DICTIONARY.md`.

## Memeriksa dataset

```sh
sh scripts/check_dataset.sh
```

Memeriksa SHA-256, jumlah kolom (41), keunikan kunci (`Date`, `Location`),
identitas `Total Active Cases = Total Cases - Total Deaths - Total Recovered`,
dan `New Cases/Deaths/Recovered` tidak negatif.

## Berkontribusi / melaporkan kesalahan data

Lihat `CONTRIBUTING.md` dan template issue di `.github/ISSUE_TEMPLATE/`. Laporan kesalahan data wajib menyertakan nama kolom, contoh baris (tanggal + lokasi), nilai saat ini, dan sumber pembanding.
