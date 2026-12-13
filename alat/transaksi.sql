-- Pembanding untuk "Photos.sqlite - Change History". Jangan disalin ke parser.
SELECT
  datetime(t.ZTIMESTAMP + 978307200, 'unixepoch') AS "Timestamp",
  t.Z_PK AS "Transaction Row",
  CASE WHEN c.ZNAME LIKE 'PhotoKit changes: %'
       THEN substr(c.ZNAME, 19, instr(substr(c.ZNAME, 19), ' ') - 1) END AS "Client in Context Name",
  c.ZNAME AS "Context Name (as stored)",
  b.ZNAME AS "Bundle ID",
  p.ZNAME AS "Process (as stored)",
  SUM(x.ZCHANGETYPE = 0) AS "Inserts",
  SUM(x.ZCHANGETYPE = 1) AS "Updates",
  SUM(x.ZCHANGETYPE = 2) AS "Deletes",
  (SELECT group_concat(nama, ', ') FROM
     (SELECT DISTINCT e.Z_NAME AS nama FROM ACHANGE y
      JOIN Z_PRIMARYKEY e ON e.Z_ENT = y.ZENTITY
      WHERE y.ZTRANSACTIONID = t.Z_PK ORDER BY nama)) AS "Entities"
FROM ATRANSACTION t
LEFT JOIN ATRANSACTIONSTRING b ON b.Z_PK = t.ZBUNDLEIDTS
LEFT JOIN ATRANSACTIONSTRING c ON c.Z_PK = t.ZCONTEXTNAMETS
LEFT JOIN ATRANSACTIONSTRING p ON p.Z_PK = t.ZPROCESSIDTS
LEFT JOIN ACHANGE x ON x.ZTRANSACTIONID = t.Z_PK
GROUP BY t.Z_PK
ORDER BY t.Z_PK;
