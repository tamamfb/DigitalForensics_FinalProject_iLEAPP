import sqlite3
import sys
from pathlib import Path

ASET = "(SELECT Z_ENT FROM Z_PRIMARYKEY WHERE Z_NAME = 'Asset')"

QUERY = {
    "C5 jenis perubahan pada Asset": f"""
        SELECT ZCHANGETYPE, COUNT(*) FROM ACHANGE
        WHERE ZENTITY = {ASET}
        GROUP BY ZCHANGETYPE""",
    "C7 jumlah Insert dan selisih terbesar dengan ZADDEDDATE (detik)": f"""
        SELECT COUNT(*), ROUND(MAX(ABS(s.ZADDEDDATE - t.ZTIMESTAMP)), 2)
        FROM ACHANGE x
        JOIN ATRANSACTION t ON t.Z_PK = x.ZTRANSACTIONID
        JOIN ZASSET s ON s.Z_PK = x.ZENTITYPK
        WHERE x.ZCHANGETYPE = 0 AND x.ZENTITY = {ASET}""",
}

koneksi = sqlite3.connect(Path(sys.argv[1]).resolve().as_uri() + "?mode=ro", uri=True)
for judul, query in QUERY.items():
    print(judul, koneksi.execute(query).fetchall())
