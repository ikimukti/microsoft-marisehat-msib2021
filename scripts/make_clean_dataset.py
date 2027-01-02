#!/usr/bin/env python3
"""Buat versi bersih dataset MariSehat dari file mentah (tanpa mengubah mentah).

Transformasi (tercatat di DATA_QUALITY.md):
- baca UTF-8 BOM (utf-8-sig), tulis UTF-8 tanpa BOM;
- Date M/D/YYYY -> ISO YYYY-MM-DD (format terbukti: komponen pertama maks 12,
  komponen kedua maks 31 di 16.283 baris);
- kolom persen teks "55.56%" -> angka 55.56 (satuan persen, lihat kamus data);
- buang 5 kolom yang kosong di semua baris.
Nilai lain tidak diubah.
"""
import csv, pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "Dataset Raw - MariSehat.csv"
DST = ROOT / "data" / "marisehat-clean.csv"
DROP = {"City or Regency", "Name", "Item", "Kind", "Hidden"}
PCT = {"Case Fatality Rate", "Case Recovered Rate"}

def main() -> int:
    with SRC.open(encoding="utf-8-sig", newline="") as f:
        rows = list(csv.DictReader(f))
    fields = [c for c in rows[0] if c not in DROP]
    DST.parent.mkdir(exist_ok=True)
    with DST.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields, lineterminator="\n")
        w.writeheader()
        for r in rows:
            out = {}
            for c in fields:
                v = r[c]
                if c == "Date":
                    m, d, y = v.split("/")
                    v = f"{int(y):04d}-{int(m):02d}-{int(d):02d}"
                elif c in PCT and v.endswith("%"):
                    v = v[:-1]
                out[c] = v
            w.writerow(out)
    print(f"wrote {DST} rows={len(rows)} cols={len(fields)}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
