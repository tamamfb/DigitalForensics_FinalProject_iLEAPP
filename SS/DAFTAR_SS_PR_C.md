# Daftar screenshot PR C

Simpan setiap screenshot di folder `SS` dengan nama sesuai kode. Jalankan perintah di PowerShell, lalu ambil screenshot jendela PowerShell setelah hasilnya muncul.

Variabel yang dipakai di semua perintah (jalankan sekali di awal):

```powershell
$FP = "C:\Users\ASUS ZENBOOK\Documents\DapuntaXD\All About ITS\Semester 7\Forensik Digital\Tugas\DigitalForensics_FinalProject_iLEAPP"
```

```powershell
$PY = "$FP\iLEAPP-dev\.venv\Scripts\python.exe"
```

```powershell
Set-Location "$FP\iLEAPP-dev"
```

## C-01: branch dan file yang diubah

```powershell
git branch --show-current; git log --oneline -1; git diff --stat upstream/main...HEAD
```

Yang harus terlihat: branch `fix/photos-version-message`, commit `49781e7`, dan 9 file (8 file `Ph*.py` dan file tes baru).

## C-02: log sebelum perubahan

```powershell
(Select-String -Path "$FP\dokumentasi\log\pesan_sebelum.log" -Pattern "Unsupported version").Count; Select-String -Path "$FP\dokumentasi\log\pesan_sebelum.log" -Pattern "Unsupported version" | Select-Object -First 3 | % Line
```

Yang harus terlihat: angka `14` dan tiga contoh pesan lama.

## C-03: log sesudah perubahan

```powershell
(Select-String -Path "$FP\dokumentasi\log\pesan_sesudah.log" -Pattern "Unsupported version").Count; (Select-String -Path "$FP\dokumentasi\log\pesan_sesudah.log" -Pattern "was not queried by this artifact").Count; Select-String -Path "$FP\dokumentasi\log\pesan_sesudah.log" -Pattern "was not queried by this artifact" | Select-Object -First 3 | % Line
```

Yang harus terlihat: angka `0`, angka `14`, dan tiga contoh pesan baru.

## C-04: Ph095.1 tetap 33 baris

Buka laporan HTML hasil run sesudah perubahan:

```powershell
Start-Process "$FP\output\pesan_sesudah\_HTML\Ph095.1-iOS15_Ref_for_Asset_Analysis-PhDaPsql.html"
```

Yang harus terlihat: judul artefak Ph095.1 dan jumlah entri 33. Cukup ambil bagian atas halaman, tidak perlu memperlihatkan isi tabel.

## C-05: tes unit dan pylint

```powershell
$env:PYTHONPATH = "."; $env:TZ = "UTC"
```

```powershell
& $PY -m unittest discover -s admin/test/scripts -p test_photos_version_messages.py -v; & $PY -m pylint --disable=C,R admin/test/scripts/test_photos_version_messages.py scripts/artifacts/Ph017GenAIDetected.py scripts/artifacts/Ph032AssetsIniCldSPLwContrib.py scripts/artifacts/Ph033AssetsIniCldSPLfromOtherContrib.py scripts/artifacts/Ph094Ios14REFforAssetAnalysis.py scripts/artifacts/Ph096iOS16REFforAssetAnalysis.py scripts/artifacts/Ph097iOS17REFforAssetAnalysis.py scripts/artifacts/Ph098iOS18REFforAssetAnalysis.py scripts/artifacts/Ph126iOS26REFforAssetAnalysis.py
```

Yang harus terlihat: `Ran 2 tests ... OK` dan `Your code has been rated at 10.00/10`.

## C-06: halaman PR

Diambil setelah PR di-merge. Buka halaman PR di browser dan ambil screenshot yang memperlihatkan judul, status Merged, jumlah commit dan file, serta deskripsi.
