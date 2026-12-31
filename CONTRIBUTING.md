# Berkontribusi

Repo ini arsip dataset capstone MSIB 2021 MariSehat (COVID-19 Indonesia). Kontribusi yang paling berguna: koreksi data dengan sumber pembanding, dokumentasi provenance/kamus data, dan validasi dataset.

## Melaporkan kesalahan data

Pakai template issue yang tersedia dan sertakan bukti:

- Nama kolom dan contoh baris (tanggal + lokasi persis seperti di CSV).
- Nilai saat ini di file dan nilai yang diharapkan.
- Sumber pembanding (tautan/nama publikasi) — tanpa sumber, laporan ditandai belum terverifikasi.

## Mengubah file

- Jangan mengubah `Dataset Raw - MariSehat.csv` diam-diam: setiap perubahan data harus dijelaskan per baris/kolom di PR dan disetujui pemilik.
- Dokumentasi (`README.md`, `DATA_DICTIONARY.md`) boleh diperbaiki lewat PR; jangan mengarang sumber/rumus yang belum terverifikasi.
- Jangan memasukkan secret, token, atau data pribadi. Repo ini publik.
- Lisensi repo GPL-3.0 (lihat `LICENSE`); jangan mengganti lisensi tanpa keputusan pemilik.

## Pemeriksaan sebelum PR

Jalankan `sh scripts/check_dataset.sh` dan tempel outputnya di PR.
Bila dataset berubah dengan persetujuan pemilik, perbarui SHA-256 di
`README.md` dan `scripts/check_dataset.sh` dalam PR yang sama.
