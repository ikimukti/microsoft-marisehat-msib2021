# Kualitas & Transformasi Data — MariSehat

Dokumen ini mencatat anomali yang **terbukti dari file** dan transformasi
versi bersih. Data mentah tidak diubah; koreksi nilai adalah keputusan
pemilik dengan sumber pembanding.

## Format tanggal terbukti bulan/tanggal/tahun

Di 16.283 baris, komponen pertama `Date` maksimum 12 dan komponen kedua
maksimum 31, jadi formatnya `M/D/YYYY` (bukan `D/M/YYYY`). Rentang:
2020-01-08 (Jawa Timur) sampai 2021-07-09 (semua lokasi). Baris Indonesia
(Country) mulai 2020-03-02; deret Jawa Timur mulai lebih awal dengan nilai
kumulatif kecil yang tidak konsisten sebagai awal deret (lihat issue audit
awal deret) — penyebabnya belum diketahui dan tidak dikoreksi di sini.

## Versi bersih `data/marisehat-clean.csv`

Dibuat dengan `python3 scripts/make_clean_dataset.py` dari file mentah:
UTF-8 tanpa BOM, tanggal ISO `YYYY-MM-DD`, kolom persen menjadi angka
(satuan persen), dan 5 kolom kosong total dibuang (`City or Regency`,
`Name`, `Item`, `Kind`, `Hidden`) sehingga 36 kolom. Nilai lain persis sama
dengan mentah, termasuk anomalinya. File mentah dipertahankan apa adanya
(SHA-256 di README).

## Anomali terhitung (2027-01-02, dari file mentah)

| Anomali | Jumlah | Rentang |
|---|---:|---|
| `Total Active Cases` negatif (= Total − Deaths − Recovered, jadi Recovered+Deaths melebihi Total) | 925 baris | min -2.395 |
| `Case Fatality Rate` > 100% | 139 baris | maks 2.800% |
| `Case Recovered Rate` > 100% | 797 baris | maks 16.300% |
| `New Active Cases` negatif | 5.670 baris | min -8.381 |

Definisi: `New Active Cases` adalah selisih `Total Active Cases` hari ini
dikurangi hari sebelumnya (terrekonstruksi cocok di semua baris sesudah
baris pertama tiap lokasi, lihat `DATA_DICTIONARY.md`), jadi nilai negatif
sah sebagai penurunan kasus aktif. Rate >100% dan Total Active negatif
adalah konsekuensi aritmetika dari Total Recovered/Deaths yang pada baris
awal beberapa lokasi melebihi Total Cases (deret terpotong di tengah
riwayat); apakah itu kesalahan sumber atau beda cutoff belum terverifikasi.

## Agregasi Country vs Province

Jangan menjumlahkan baris `Country` dengan `Province` (hitung dobel).
Nilai Country juga tidak rekonsiliasi persis dengan jumlah 33 provinsi
(mis. 2021-07-09 Total Cases 2.455.912 vs 2.449.735, selisih +6.177;
2021-01-01 Total Deaths 22.329 vs 22.865, selisih -536). Penyebab selisih
belum terverifikasi; pakai salah satu level secara konsisten dan catat
pilihannya.
