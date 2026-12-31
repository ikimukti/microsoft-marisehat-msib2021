#!/bin/sh
# Validasi invariant dataset MariSehat (stdlib shell+awk, tanpa dependensi).
# Gagal bila: jumlah kolom != 41, kunci (Date,Location) duplikat,
# Total Active != Total Cases-Total Deaths-Total Recovered,
# New Cases/Deaths/Recovered negatif, atau SHA-256 berubah tanpa
# memperbarui checksum yang tercatat di README.md dan skrip ini.
set -eu
FILE="${1:-Dataset Raw - MariSehat.csv}"
EXPECTED_SHA256="faa9ffebcd81ce7486e8cec070628acad3b191d74629de6efb783dd70ab36cdd"
[ -f "$FILE" ] || { echo "FAIL: file tidak ditemukan: $FILE" >&2; exit 1; }
if [ "$#" -eq 0 ] && command -v sha256sum >/dev/null 2>&1; then
  ACTUAL=$(sha256sum "$FILE" | awk '{print $1}')
  if [ "$ACTUAL" != "$EXPECTED_SHA256" ]; then
    echo "FAIL: SHA-256 berubah: $ACTUAL (tercatat $EXPECTED_SHA256)." >&2
    echo "Bila perubahan data disengaja & disetujui pemilik, perbarui checksum di README.md dan scripts/check_dataset.sh dalam PR yang sama." >&2
    exit 1
  fi
  echo "ok: SHA-256 cocok"
fi
awk -F, '
  NR==1 { if (NF != 41) { print "FAIL: header " NF " kolom, diharapkan 41" > "/dev/stderr"; bad=1 } next }
  {
    rows++
    if (NF != 41) { badnf++; next }
    key = $1 SUBSEP $3
    if (key in seen) dup++
    seen[key] = 1
    loc[$3] = 1
    if ($11 != $8 - $9 - $10) idbad++
    if ($4 < 0 || $5 < 0 || $6 < 0) negnew++
  }
  END {
    nloc = 0; for (l in loc) nloc++
    printf "baris data=%d lokasi=%d kolom-salah=%d duplikat-kunci=%d identitas-aktif-gagal=%d new-negatif=%d\n", rows, nloc, badnf, dup, idbad, negnew
    if (bad || badnf || dup || idbad || negnew || rows == 0) exit 1
    print "ok: invariant dataset lolos"
  }' "$FILE"
