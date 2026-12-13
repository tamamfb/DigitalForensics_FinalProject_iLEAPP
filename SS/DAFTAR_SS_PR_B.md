# Daftar screenshot PR B (Asset Changes)

Kode mengikuti RENCANA_KERJA bagian 12.6. Simpan setiap gambar di folder `SS` dengan nama kodenya, misalnya `B-01.png`. Jangan memotret nama file foto atau UUID dalam ukuran yang terbaca jelas kalau gambar akan dipakai di luar laporan kelas.

Buka PowerShell, lalu jalankan blok ini sekali sebelum mengambil screenshot:

```powershell
$FP = "C:\Users\ASUS ZENBOOK\Documents\DapuntaXD\All About ITS\Semester 7\Forensik Digital\Tugas\DigitalForensics_FinalProject_iLEAPP"
$ZIP = "$FP\2022 CTF - iOS Full File System\Jess_CTF_iPhone8\fb028ddefa8af7df5b12d3e729f075d150637a31_files_full.zip"
$REPO = "$FP\iLEAPP-dev"
$PY = "$REPO\.venv\Scripts\python.exe"
$env:PYTHONUTF8 = "1"
Set-Location $REPO
```

## B-01 Hash dataset

Hasilnya harus `a6d180aff36c9b37ec9a3819f3d98af46efc9c47b36a8a7b58cde791049b38c2`.

```powershell
Get-FileHash -Algorithm SHA256 -Path $ZIP
```

## B-02 Versi dan commit iLEAPP

Perlihatkan versi iLEAPP, branch, dan commit PR B.

```powershell
& $PY ileapp.py --version
```

```powershell
git -C $REPO log -1 --format="%h %ci %s"
```

```powershell
git -C $REPO branch --show-current
```

## B-03 Tabel sumber di DB Browser

DB Browser for SQLite belum terpasang di laptop ini. Untuk memasangnya (opsional), id winget-nya `DBBrowserForSQLite.DBBrowserForSQLite`:

```powershell
winget install --id DBBrowserForSQLite.DBBrowserForSQLite -e
```

1. Buka DB Browser, pilih **Open Database Read Only**, lalu buka `db\main\Photos.sqlite` di folder repo kelompok (salinan, bukan file asli).
2. Tab **Browse Data**, pilih tabel `ACHANGE`. Perlihatkan kolom `ZCHANGETYPE`, `ZENTITY`, `ZENTITYPK`, dan `ZTRANSACTIONID`.
3. Ambil juga tabel `Z_PRIMARYKEY` yang memperlihatkan baris `Asset`.

Jangan menekan **Write Changes**.

## B-04 Halaman artefak di report

Buka laporan, lalu pilih kategori **Photos.sqlite** > **Asset Changes** di menu kiri. Perlihatkan jumlah baris (154) dan beberapa baris pertama.

```powershell
Start-Process "$FP\output\photosAssetChanges_02\_HTML\Photos.sqlite_-_Asset_Changes.html"
```

## B-05 Hasil query pemeriksaan

Query C5 (jenis perubahan) dan C7 (selisih waktu Insert dengan `ZADDEDDATE`) dari RENCANA_KERJA bagian 15.4. Bisa dijalankan di tab **Execute SQL** DB Browser, atau dengan skrip `alat\cek_aset.py` yang membuka salinan database secara read-only:

```powershell
& $PY -I "$FP\alat\cek_aset.py" "$FP\db\main\Photos.sqlite"
```

Hasil yang diharapkan: C5 `[(0, 13), (1, 141)]`, C7 `[(13, 0.24)]`.

## B-06 Hasil `bandingkan.py`

Kedua perintah harus menampilkan `Hanya di iLEAPP: 0 | Hanya di SQL: 0`.

```powershell
$TSV = "$FP\output\photosAssetChanges_02\_TSV Exports\Photos.sqlite - Asset Changes.tsv"
```

```powershell
& $PY -I "$FP\alat\bandingkan.py" $TSV "$FP\db\main_aset.tsv" Main
```

```powershell
& $PY -I "$FP\alat\bandingkan.py" $TSV "$FP\db\syndication_aset.tsv" Syndication
```

## B-07 Tes otomatis lulus

```powershell
$env:PYTHONPATH = "."; $env:TZ = "UTC"
```

```powershell
& $PY -m unittest discover -s admin/test/scripts -p test_photos_asset_changes.py -v
```

```powershell
& $PY admin/test/scripts/run_test_cases.py --module photosAssetChanges
```

Yang diharapkan: `Ran 12 tests ... OK` dan `PASS=1`.

## B-08 Halaman PR berstatus Merged

Perlihatkan judul, status Merged, jumlah commit, jumlah pemeriksaan, dan awal deskripsi.

```powershell
Start-Process "https://github.com/abrignoni/iLEAPP/pull/3112"
```

## B-09 Komentar maintainer dan review otomatis

Di halaman PR yang sama, gulir ke komentar abrignoni tentang perubahan sebelum merge. Perlihatkan komentar itu, review otomatis dengan tiga catatan berstatus Resolved, dan komentar "Mac review completed".
