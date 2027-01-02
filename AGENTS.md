# AGENTS.md

Panduan untuk agen AI dan kontributor otomatis di repo ini.

## Tentang repo

Arsip dataset capstone Microsoft MSIB 2021 (MariSehat): satu dataset CSV COVID-19 per provinsi Indonesia (`Dataset Raw - MariSehat.csv`, 16.283 baris data, 41 kolom), README, LICENSE GPL-3.0, dan CI Woodpecker validasi dataset. Belum ada kode analisis/notebook.

## Aturan

- Jangan mengubah data mentah CSV tanpa mencatat sumber, alasan, dan baris yang berubah di issue/PR terkait. Koreksi data adalah keputusan pemilik.
- Jangan mengarang sumber data, rumus kolom, atau status pemeliharaan; yang belum terverifikasi tulis sebagai belum terverifikasi.
- Jangan mengganti lisensi yang sudah ada (GPL-3.0) tanpa keputusan pemilik.
- Jangan memasukkan secret/token/data pribadi ke repo publik ini. Dataset saat ini agregat provinsi/negara; bila menemukan data tingkat individu, laporkan ke pemilik dan jangan menyebarkannya.
- Issue wajib berisi bukti yang bisa dicek ulang: nama file/kolom, contoh baris (tanggal + lokasi), nilai saat ini, dan output perintah bila ada. Nilai secret tidak boleh ditulis.
- Perintah yang belum terbukti jalan jangan ditulis sebagai fakta; tandai belum terverifikasi.

## Pemeriksaan yang terbukti

- Struktur CSV bisa diperiksa dengan parser CSV standar; header ber-BOM sehingga Python perlu `encoding="utf-8-sig"`.
- CI (`.woodpecker.yaml`, image Alpine ter-pin digest) menjalankan `sh scripts/check_dataset.sh`: SHA-256, 41 kolom, kunci (`Date`,`Location`) unik, identitas kasus aktif, dan New tidak negatif. Skrip mengasumsikan tidak ada koma di dalam tanda kutip (terbukti 0 karakter kutip di file saat ini); bila format berubah, perbarui skripnya.
