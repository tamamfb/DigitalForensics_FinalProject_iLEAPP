import csv
import sqlite3
import sys
from pathlib import Path

db, berkas_sql, keluaran = sys.argv[1:4]
koneksi = sqlite3.connect(db)
kursor = koneksi.execute(Path(berkas_sql).read_text(encoding="utf-8"))
with open(keluaran, "w", encoding="utf-8", newline="") as f:
    penulis = csv.writer(f, delimiter="\t")
    penulis.writerow([kolom[0] for kolom in kursor.description])
    baris = kursor.fetchall()
    penulis.writerows(baris)
print(len(baris), "baris ditulis ke", keluaran)
