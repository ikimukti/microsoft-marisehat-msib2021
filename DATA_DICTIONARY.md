# Kamus Data — Dataset Raw - MariSehat.csv

Berdasarkan pemeriksaan file pada audit 2026-12-28: 16.283 baris data, 41 kolom, 34 lokasi (level `Country` dan `Province`), baris pertama `1/8/2020`, baris terakhir `7/9/2021`. Definisi di bawah diturunkan dari nama kolom; **sumber data, rumus turunan, dan tanggal pengambilan belum terverifikasi** dan perlu dilengkapi pemilik (lihat issue audit provenance).

| # | Kolom | Arti (dari nama kolom) | Catatan terbukti |
|---|---|---|---|
| 1 | Date | Tanggal observasi | Format `1/8/2020`; diduga bulan/tanggal/tahun, belum terverifikasi. Header file diawali BOM UTF-8. |
| 2 | Location ISO Code | Kode ISO lokasi, mis. `ID-JI` | |
| 3 | Location | Nama lokasi, mis. `Jawa Timur` | 34 lokasi unik. |
| 4 | New Cases | Kasus baru pada tanggal itu | |
| 5 | New Deaths | Kematian baru | |
| 6 | New Recovered | Sembuh baru | |
| 7 | New Active Cases | Perubahan kasus aktif | 5.670 baris bernilai negatif (min -8.381); wajar sebagai selisih, definisi perlu ditegaskan. |
| 8 | Total Cases | Total kasus kumulatif | |
| 9 | Total Deaths | Total kematian kumulatif | |
| 10 | Total Recovered | Total sembuh kumulatif | |
| 11 | Total Active Cases | Total kasus aktif | 925 baris negatif (min -2.395) — anomali, lihat issue audit. |
| 12 | Location Level | Level lokasi | Nilai teramati: `Country`, `Province`. |
| 13 | City or Regency | Kota/kabupaten | Kosong di semua 16.283 baris. |
| 14 | Province | Provinsi | |
| 15 | Country | Negara | |
| 16 | Continent | Benua | |
| 17 | Island | Pulau | |
| 18 | Time Zone | Zona waktu, mis. `UTC+07:00` | |
| 19 | Special Status | Status khusus lokasi | Terisi di 2.393 baris. |
| 20 | Total Regencies | Jumlah kabupaten | |
| 21 | Total Cities | Jumlah kota | |
| 22 | Total Districts | Jumlah kecamatan | |
| 23 | Total Urban Villages | Jumlah kelurahan | |
| 24 | Total Rural Villages | Jumlah desa | |
| 25 | Area (km2) | Luas wilayah km2 | |
| 26 | Population | Populasi | |
| 27 | Population Density | Kepadatan penduduk | |
| 28 | Longitude | Bujur | |
| 29 | Latitude | Lintang | |
| 30 | New Cases per Million | Kasus baru per sejuta penduduk | |
| 31 | Total Cases per Million | Total kasus per sejuta penduduk | |
| 32 | New Deaths per Million | Kematian baru per sejuta penduduk | |
| 33 | Total Deaths per Million | Total kematian per sejuta penduduk | |
| 34 | Case Fatality Rate | Rasio kematian | Teks persen, mis. `55.56%`; 139 baris >100% (maks 2.800%) — anomali. |
| 35 | Case Recovered Rate | Rasio sembuh | Teks persen; 797 baris >100% (maks 16.300%) — anomali. |
| 36 | Growth Factor of New Cases | Faktor pertumbuhan kasus baru | |
| 37 | Growth Factor of New Deaths | Faktor pertumbuhan kematian baru | |
| 38 | Name | Belum diketahui | Kosong di semua baris. |
| 39 | Item | Belum diketahui | Kosong di semua baris. |
| 40 | Kind | Belum diketahui | Kosong di semua baris. |
| 41 | Hidden | Belum diketahui | Kosong di semua baris. |

Kunci alami teramati: pasangan (`Date`, `Location`) unik di 16.283 baris (0 duplikat).

## Rumus kolom turunan (terrekonstruksi dari data, 2026-12-31)

Rumus di bawah **direkonstruksi dengan menghitung ulang seluruh 16.283 baris**
dan cocok persis (selisih maksimum 0,005 karena pembulatan 2 desimal); ini
bukan definisi resmi dari sumber data, yang tetap belum terverifikasi
(lihat issue provenance).

| Kolom | Rumus terrekonstruksi | Bukti |
|---|---|---|
| Total Active Cases | `Total Cases - Total Deaths - Total Recovered` | cocok 16.283/16.283 baris |
| Case Fatality Rate | `100 * Total Deaths / Total Cases` (teks persen) | selisih maks 0,005 |
| Case Recovered Rate | `100 * Total Recovered / Total Cases` (teks persen) | selisih maks 0,005 |
| New/Total Cases per Million, New/Total Deaths per Million | `nilai / Population * 1.000.000` | selisih maks 0,005 (New Cases) |
| Population Density | `Population / Area (km2)` | cocok untuk 34 lokasi |
| Growth Factor of New Cases/Deaths | `New hari ini / New hari sebelumnya` untuk lokasi yang sama | cocok di semua baris terisi yang hari sebelumnya > 0 |
| New Cases/Deaths/Recovered/Active Cases | selisih kolom Total hari ini dikurangi hari sebelumnya | cocok semua baris sesudah baris pertama tiap lokasi |

Semantik kosong `Growth Factor`: kosong pada baris pertama tiap lokasi
(34 baris) dan bila hari sebelumnya 0 sedangkan hari ini > 0 (pembagian nol;
951 baris untuk kasus, 1.905 untuk kematian). Bila hari sebelumnya dan hari
ini sama-sama 0, nilainya `1.00` (984 baris kasus, 5.690 baris kematian).
Total kosong: Growth Factor kasus 985 baris, kematian 1.939 baris.

Kolom kumulatif (`Total *`) tidak pernah menurun di lokasi mana pun, dan
`New Cases/Deaths/Recovered` tidak pernah negatif.

## Kelengkapan deret per lokasi (panel tidak seimbang)

Tanggal ditafsirkan bulan/tanggal/tahun. Semua lokasi berakhir 7/9/2021 dan
tidak ada tanggal hilang di dalam rentang masing-masing, tetapi tanggal
mulainya berbeda-beda. Baris `Country` adalah Indonesia (495 baris);
33 lokasi lain adalah `Province` (15.788 baris).

| Lokasi | Baris | Mulai | Akhir |
|---|---:|---|---|
| Jawa Timur | 549 | 1/8/2020 | 7/9/2021 |
| DKI Jakarta | 496 | 3/1/2020 | 7/9/2021 |
| Indonesia (Country), Jawa Barat, Riau | 495 | 3/2/2020 | 7/9/2021 |
| Banten | 491 | 3/6/2020 | 7/9/2021 |
| Jawa Tengah | 489 | 3/8/2020 | 7/9/2021 |
| Sulawesi Tenggara | 487 | 3/10/2020 | 7/9/2021 |
| Bali | 486 | 3/11/2020 | 7/9/2021 |
| Kalimantan Timur | 483 | 3/14/2020 | 7/9/2021 |
| Daerah Istimewa Yogyakarta | 481 | 3/16/2020 | 7/9/2021 |
| Sumatera Utara | 480 | 3/17/2020 | 7/9/2021 |
| Kepulauan Riau, Sulawesi Selatan | 478 | 3/19/2020 | 7/9/2021 |
| Jambi | 477 | 3/20/2020 | 7/9/2021 |
| Maluku, Papua | 475 | 3/22/2020 | 7/9/2021 |
| Maluku Utara, Sumatera Selatan | 474 | 3/23/2020 | 7/9/2021 |
| Aceh, Kalimantan Tengah, Lampung, Sulawesi Tengah, Sulawesi Utara, Sumatera Barat | 471 | 3/26/2020 | 7/9/2021 |
| Papua Barat | 470 | 3/27/2020 | 7/9/2021 |
| Kalimantan Utara, Sulawesi Barat | 469 | 3/28/2020 | 7/9/2021 |
| Kalimantan Barat | 468 | 3/29/2020 | 7/9/2021 |
| Kalimantan Selatan, Kepulauan Bangka Belitung | 467 | 3/30/2020 | 7/9/2021 |
| Bengkulu, Nusa Tenggara Barat | 466 | 3/31/2020 | 7/9/2021 |
| Nusa Tenggara Timur | 457 | 4/9/2020 | 7/9/2021 |

## Aturan agregasi

Jangan menjumlahkan baris `Country` dengan baris `Province` (hitung dobel),
dan jangan menjumlahkan kolom kumulatif `Total *` antar-tanggal. Nilai
`Country` tidak sama persis dengan jumlah 33 provinsi pada tanggal yang sama
(mis. 7/9/2021: Total Cases 2.455.912 vs 2.449.735; Population 265.185.520 vs
264.004.869) — penyebab selisihnya belum terverifikasi, lihat issue audit.

Atribut lokasi (Population, Area, koordinat, ISO, zona waktu, jumlah wilayah
administratif) konstan untuk lokasi yang sama di semua baris; tahun acuan
(vintage) nilai-nilai itu belum diketahui. Baris Indonesia mengosongkan
Province, Island, dan Time Zone (495 baris). Kolom administratif lain kosong
penuh untuk satu lokasi: Total Cities untuk Sulawesi Barat (469 baris),
Total Urban Villages untuk Aceh (471 baris), dan Total Rural Villages untuk
DKI Jakarta (496 baris) — apakah kosong berarti nol atau tidak diketahui
belum terverifikasi.

SHA-256 file dataset saat kamus ini diperbarui (2026-12-31):
`faa9ffebcd81ce7486e8cec070628acad3b191d74629de6efb783dd70ab36cdd`
