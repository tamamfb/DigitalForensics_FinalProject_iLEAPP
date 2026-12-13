-- Pembanding untuk "Photos.sqlite - Change History" (kolom sesuai commit 125242b). Jangan disalin ke parser.
-- Kolom entitas: "Nama (jumlah)" per jenis perubahan, urut nama, dipisah ", ". Butuh SQLite >= 3.44.
WITH per_entitas AS (
  SELECT y.ZTRANSACTIONID AS tx, y.ZCHANGETYPE AS jenis,
         CASE WHEN y.ZENTITY IS NULL THEN 'entity not stored'
              ELSE COALESCE(e.Z_NAME, 'entity ' || y.ZENTITY) END AS nama,
         COUNT(*) AS jumlah
  FROM ACHANGE y
  LEFT JOIN Z_PRIMARYKEY e ON e.Z_ENT = y.ZENTITY
  GROUP BY y.ZTRANSACTIONID, y.ZCHANGETYPE, nama
),
daftar AS (
  SELECT tx, jenis, group_concat(nama || ' (' || jumlah || ')', ', ' ORDER BY nama) AS teks
  FROM per_entitas GROUP BY tx, jenis
)
SELECT
  datetime(t.ZTIMESTAMP + 978307200, 'unixepoch') AS "Timestamp",
  t.Z_PK AS "Transaction Row",
  CASE WHEN c.ZNAME LIKE 'PhotoKit changes: %'
       THEN substr(c.ZNAME, 19, instr(substr(c.ZNAME, 19), ' ') - 1) END AS "Client in Context Name",
  (SELECT teks FROM daftar WHERE tx = t.Z_PK AND jenis = 0) AS "Inserted Entities",
  (SELECT teks FROM daftar WHERE tx = t.Z_PK AND jenis = 2) AS "Deleted Entities",
  (SELECT teks FROM daftar WHERE tx = t.Z_PK AND jenis = 1) AS "Updated Entities",
  (SELECT COUNT(*) FROM ACHANGE x WHERE x.ZTRANSACTIONID = t.Z_PK AND x.ZCHANGETYPE = 0) AS "Inserts",
  (SELECT COUNT(*) FROM ACHANGE x WHERE x.ZTRANSACTIONID = t.Z_PK AND x.ZCHANGETYPE = 2) AS "Deletes",
  (SELECT COUNT(*) FROM ACHANGE x WHERE x.ZTRANSACTIONID = t.Z_PK AND x.ZCHANGETYPE = 1) AS "Updates",
  c.ZNAME AS "Context Name (as stored)",
  b.ZNAME AS "Bundle ID",
  p.ZNAME AS "Process (as stored)"
FROM ATRANSACTION t
LEFT JOIN ATRANSACTIONSTRING b ON b.Z_PK = t.ZBUNDLEIDTS
LEFT JOIN ATRANSACTIONSTRING c ON c.Z_PK = t.ZCONTEXTNAMETS
LEFT JOIN ATRANSACTIONSTRING p ON p.Z_PK = t.ZPROCESSIDTS
ORDER BY t.Z_PK;
