-- Pembanding untuk "Photos.sqlite - Asset Changes". Jangan disalin ke parser.
-- Library dan Source File tidak ada di sini; keduanya diperiksa terpisah.
SELECT
  datetime(t.ZTIMESTAMP + 978307200, 'unixepoch') AS "Timestamp",
  CASE x.ZCHANGETYPE WHEN 0 THEN 'Insert' WHEN 1 THEN 'Update' WHEN 2 THEN 'Delete'
       ELSE x.ZCHANGETYPE END AS "Change Type",
  x.ZENTITYPK AS "Asset Row ID",
  s.ZFILENAME AS "File Name",
  s.ZDIRECTORY AS "Directory",
  a.ZORIGINALFILENAME AS "Original File Name",
  s.ZUUID AS "Asset UUID",
  CASE WHEN c.ZNAME LIKE 'PhotoKit changes: %'
       THEN substr(c.ZNAME, 19, instr(substr(c.ZNAME, 19), ' ') - 1) END AS "Client in Context Name",
  c.ZNAME AS "Context Name (as stored)",
  x.ZTRANSACTIONID AS "Transaction Row",
  x.Z_PK AS "Change Row",
  (SELECT group_concat(posisi || ': ' || CASE typeof(nilai) WHEN 'blob' THEN lower(hex(nilai)) ELSE nilai END, ', ')
   FROM (SELECT 0 AS posisi, x.ZTOMBSTONE0 AS nilai UNION ALL SELECT 1, x.ZTOMBSTONE1
         UNION ALL SELECT 2, x.ZTOMBSTONE2 UNION ALL SELECT 3, x.ZTOMBSTONE3
         UNION ALL SELECT 4, x.ZTOMBSTONE4 UNION ALL SELECT 5, x.ZTOMBSTONE5)
   WHERE nilai IS NOT NULL AND nilai <> '') AS "Tombstone Values (as stored)"
FROM ACHANGE x
JOIN ATRANSACTION t ON t.Z_PK = x.ZTRANSACTIONID
LEFT JOIN ATRANSACTIONSTRING c ON c.Z_PK = t.ZCONTEXTNAMETS
LEFT JOIN ZASSET s ON s.Z_PK = x.ZENTITYPK
LEFT JOIN ZADDITIONALASSETATTRIBUTES a ON a.ZASSET = s.Z_PK
WHERE x.ZENTITY = (SELECT Z_ENT FROM Z_PRIMARYKEY WHERE Z_NAME = 'Asset')
ORDER BY x.Z_PK;