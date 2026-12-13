import csv
import sys
from collections import Counter

def baca(path):
    with open(path, encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))

def rapikan(nilai):
    return (nilai or "").replace("+00:00", "").strip()

hasil, pembanding = baca(sys.argv[1]), baca(sys.argv[2])
library = sys.argv[3]
hasil = [b for b in hasil if b["Library"] == library]
kolom = list(pembanding[0]) if pembanding else []
hilang = [k for k in kolom if hasil and k not in hasil[0]]
if hilang:
    sys.exit(f"Kolom tidak ada di hasil iLEAPP: {hilang}")
a = Counter(tuple(rapikan(b[k]) for k in kolom) for b in hasil)
b = Counter(tuple(rapikan(b[k]) for k in kolom) for b in pembanding)
print("iLEAPP:", len(hasil), "| SQL:", len(pembanding))
print("Hanya di iLEAPP:", sum((a - b).values()), "| Hanya di SQL:", sum((b - a).values()))
for judul, selisih in (("iLEAPP", a - b), ("SQL", b - a)):
    for baris in list(selisih)[:5]:
        print(judul, dict(zip(kolom, baris)))
