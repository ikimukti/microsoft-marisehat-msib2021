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
