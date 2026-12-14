# Final Project Forensik Digital: Parser Riwayat Perubahan Photos.sqlite untuk iLEAPP

Kelompok 3: Tamam Fajar Briliansyah (5025231142) dan Dapunta Adyapaksi Ratyanasja (5025231187)

Repo ini dipakai bersama untuk progress, environment, skrip pengujian, dan laporan akhir. Kode parsernya sendiri dikirim lewat pull request ke [abrignoni/iLEAPP](https://github.com/abrignoni/iLEAPP).

## Status

| Bagian | Pemilik | Status |
|---|---|---|
| PR A: Photos.sqlite - Change History | Tamam | [abrignoni/iLEAPP#3111](https://github.com/abrignoni/iLEAPP/pull/3111): **Di-merge ke `main` iLEAPP pada 13 Desember 2026, 21.44 WIB** (merge commit `e8ca28e`). Diuji maintainer di 10 image, 30 pemeriksaan CI lulus |
| PR B: Photos.sqlite - Asset Changes | Dapunta | [abrignoni/iLEAPP#3112](https://github.com/abrignoni/iLEAPP/pull/3112): **Di-merge ke `main` iLEAPP pada 13 Desember 2026, 21.59 WIB** (merge commit `3626b6a`), dengan perubahan dari maintainer. 30 pemeriksaan CI lulus |
| PR C: pesan log versi | Dapunta | [abrignoni/iLEAPP#3123](https://github.com/abrignoni/iLEAPP/pull/3123): **Di-merge ke `main` iLEAPP pada 14 Desember 2026, 21.57 WIB** (merge commit `dfaeca6`), dengan tambahan dari maintainer. 30 pemeriksaan CI lulus |
| Laporan (README ini) | Berdua | Bagian Tamam dan bagian Dapunta (bagian 7 dan 8) terisi |

Rencana kerja lengkap, termasuk spesifikasi kolom dan semua perintah, ada di [RENCANA_KERJA.md](RENCANA_KERJA.md).

## Daftar isi

1. [Tugas dan hasil](#1-tugas-dan-hasil)
2. [Dataset dan integritas](#2-dataset-dan-integritas)
3. [Lingkungan kerja](#3-lingkungan-kerja)
4. [Struktur repo](#4-struktur-repo)
5. [Analisis masalah](#5-analisis-masalah)
6. [PR A: Change History (Tamam)](#6-pr-a-change-history-tamam)
7. [PR B: Asset Changes (Dapunta)](#7-pr-b-asset-changes-dapunta)
8. [PR C: pesan log versi](#8-pr-c-pesan-log-versi)
9. [Kenapa ketiga PR tidak bentrok](#9-kenapa-ketiga-pr-tidak-bentrok)
10. [Batasan](#10-batasan)
11. [Kontribusi anggota](#11-kontribusi-anggota)
12. [Referensi](#12-referensi)

## 1. Tugas dan hasil

Instruksi dosen: membuat atau memperbaiki parser di ALEAPP/iLEAPP, mengirim pull request ke repository resminya, lalu mengunggah laporan ke myITS Classroom.

Kelompok 3 mendapat artefak `Photos.sqlite` dan `Syndication.photoslibrary`, dengan masalah "Unsupported version ... iOS 15.0.2" di log iLEAPP.

Hasil analisis: pesan itu bukan kegagalan parse, tetapi kedua database menyimpan riwayat perubahan yang belum dibaca iLEAPP. Kami membuat dua parser untuk riwayat itu, masing-masing dikirim sebagai pull request terpisah, dan keduanya sudah di-merge ke iLEAPP: PR A (Change History, #3111) dan PR B (Asset Changes, #3112). PR ketiga (#3123) memperjelas pesan "Unsupported version" itu sendiri, supaya pesannya menyebut versi iOS yang dibaca setiap modul dan tidak terbaca seperti kegagalan. PR ini juga sudah di-merge, dan maintainer menerapkan format pesan yang sama ke semua modul Photos.

| PR | Pemilik | Isi | Di-merge ke `main` iLEAPP |
|---|---|---|---|
| [#3111](https://github.com/abrignoni/iLEAPP/pull/3111) Change History | Tamam | Modul baru `photosChangeHistory.py`: satu baris per transaksi riwayat perubahan (bagian 6) | 13 Desember 2026, 21.44 WIB (`e8ca28e`) |
| [#3112](https://github.com/abrignoni/iLEAPP/pull/3112) Asset Changes | Dapunta | Modul baru `photosAssetChanges.py`: satu baris per foto atau video yang ditambahkan atau dihapus (bagian 7) | 13 Desember 2026, 21.59 WIB (`3626b6a`) |
| [#3123](https://github.com/abrignoni/iLEAPP/pull/3123) Pesan versi | Dapunta | Teks pesan "Unsupported version" di 8 modul Photos diganti dengan pesan yang menyebut rentang iOS modul. Maintainer memperluasnya ke 34 modul (bagian 8) | 14 Desember 2026, 21.57 WIB (`dfaeca6`) |

## 2. Dataset dan integritas

| | |
|---|---|
| Sumber | [Digital Corpora, 2022 CTF - iOS Full File System.zip](https://digitalcorpora.s3.amazonaws.com/corpora/scenarios/magnet/2022%20CTF%20-%20iOS%20Full%20File%20System.zip) |
| File yang diproses | `Jess_CTF_iPhone8/fb028ddefa8af7df5b12d3e729f075d150637a31_files_full.zip` |
| Perangkat | iPhone 8, iOS 15.0.2 (19A404) |
| SHA-256 | `a6d180aff36c9b37ec9a3819f3d98af46efc9c47b36a8a7b58cde791049b38c2` |
| MD5 | `448db62270f86a773788f5d07b899f6f` |

Hash sama dengan nilai di laporan GrayKey dan di Tugas 2, dan tetap sama setelah pengerjaan PR A, PR B, dan PR C ([01_hash_dataset.txt](dokumentasi/01_hash_dataset.txt)). Hitungan terakhir dilakukan 14 Desember 2026 pukul 16.02 UTC di laptop Dapunta. Dataset hanya dibaca. Database dibuka dari salinan di folder `db/`.

## 3. Lingkungan kerja

Environment laptop Tamam saat PR A dibuat ([00_environment.txt](dokumentasi/00_environment.txt)):

| Komponen | Versi |
|---|---|
| OS | Windows 11 (build 26300) |
| Python di `.venv` | 3.12.10, dibuat dengan `uv venv --python 3.12` |
| uv | 0.11.23 |
| Git | 2.55.0.windows.2 |
| GitHub CLI | 2.96.0 |
| iLEAPP | 2026.5.1-dev, basis commit `7f43f59ff52cb3e3897be4d7dac0067fb7766aff` (13 Desember 2026) |
| Paket tambahan | `pylint` 4.2.0, selain isi `requirements.txt` iLEAPP |

Environment laptop Dapunta saat PR B dan PR C dibuat:

| Komponen | Versi |
|---|---|
| OS | Windows 11 (build 26300) |
| Python di `.venv` | 3.12.1, dibuat dengan `uv venv --python 3.12` |
| uv | 0.13.14 |
| Git | 2.43.0.windows.1 |
| GitHub CLI | 2.93.0 |
| iLEAPP | 2026.5.1-dev. PR B berbasis commit `7f43f59` (sama dengan PR A), PR C berbasis commit `52531fa` (13 Desember 2026, setelah PR A dan PR B di-merge) |
| Paket tambahan | `pylint` 4.2.0, selain isi `requirements.txt` iLEAPP |

Environment Tugas 2 tidak bisa dipakai karena iLEAPP terbaru butuh paket `heicreader`.

### Menyiapkan di laptop sendiri

Clone repo ini, lalu buka PowerShell di folder hasil clone.

1. Taruh dataset di dalamnya dengan nama folder yang sama: `2022 CTF - iOS Full File System\Jess_CTF_iPhone8\...`. Folder ini diabaikan Git.
2. Cek hash dataset (harus sama dengan bagian 2):

```powershell
Get-FileHash -Algorithm SHA256 ".\2022 CTF - iOS Full File System\Jess_CTF_iPhone8\fb028ddefa8af7df5b12d3e729f075d150637a31_files_full.zip"
```

3. Fork iLEAPP ke akun GitHub sendiri dan clone ke folder `iLEAPP-dev`, juga diabaikan Git. Ganti `USERNAME`:

```powershell
gh repo fork abrignoni/iLEAPP --clone=false --default-branch-only
```

```powershell
git clone --filter=blob:none -o upstream https://github.com/abrignoni/iLEAPP.git iLEAPP-dev
```

```powershell
git -C iLEAPP-dev remote add origin https://github.com/USERNAME/iLEAPP.git
```

4. Buat environment dari dalam `iLEAPP-dev`:

```powershell
Set-Location iLEAPP-dev
```

```powershell
uv venv --python 3.12 .venv
```

```powershell
uv pip install --python .venv\Scripts\python.exe -r requirements.txt pylint
```

```powershell
.venv\Scripts\python.exe ileapp.py --version
```

Langkah berikutnya (branch, data pembanding, parser, tes) ada di bagian 8 sampai 12 [RENCANA_KERJA.md](RENCANA_KERJA.md).

### Catatan dari pengerjaan PR A

- Jalankan pylint dan tes dengan `$env:PYTHONPATH = "."` dari dalam `iLEAPP-dev`. Tanpa itu pylint tidak menemukan modul iLEAPP dan nilainya turun.
- `make_test_data.py` pakai `--case jess_ios15`. iLEAPP sudah memakai nama itu untuk image yang sama.
- Set `$env:TZ = "UTC"` sebelum `test_module.py` dan `run_test_cases.py`.
- Tes bawaan iLEAPP di Windows banyak yang gagal walaupun kodenya tidak diubah (151 failures dan 262 errors di laptop Tamam), kebanyakan karena file terkunci. `check_vendored.py` juga gagal karena Git mengubah akhir baris. Yang perlu dipastikan hanya bahwa tes modul sendiri lulus. Hasil resmi terlihat dari pemeriksaan otomatis di GitHub.
- Satu tes, `test_raw_image_seeker`, gagal kalau repo ada di drive D sementara folder sementara Windows ada di drive C. Penyebabnya lokasi folder, bukan kode kita.

### Catatan dari pengerjaan PR B dan PR C

- Di Windows, file database sementara dalam tes tidak bisa dihapus selama koneksi SQLite masih terbuka. Blok `with sqlite3.connect(...)` tidak menutup koneksi, jadi koneksi perlu ditutup dengan `close()`. Tes bawaan `test_ph050_syndication_diagnostics.py` gagal dengan `PermissionError` karena hal ini, juga di `upstream/main` tanpa perubahan kita.
- Sebelum membuat branch PR baru, ambil `upstream/main` terbaru (`git fetch upstream`). PR C dibuat setelah PR A dan PR B di-merge, jadi basisnya harus sudah memuat kedua PR itu.
- Email di `git config` menentukan akun GitHub yang dikreditkan untuk commit, bukan akun yang melakukan push. Pakai email yang terdaftar di akun GitHub sendiri, atau alamat `ID+USERNAME@users.noreply.github.com` dari akun itu.

## 4. Struktur repo

```text
Final Project/
├── README.md                  laporan dan panduan bersama (file ini)
├── RENCANA_KERJA.md           rencana kerja lengkap
├── PR_A_DESKRIPSI.md          isi deskripsi PR A yang dikirim
├── PR_B_DESKRIPSI.md          isi deskripsi PR B yang dikirim
├── PR_C_DESKRIPSI.md          isi deskripsi PR C yang dikirim
├── photosChangeHistory.ilprofile   profil iLEAPP berisi modul PR A saja
├── photosAssetChanges.ilprofile    profil iLEAPP berisi modul PR B saja
├── pesan.ilprofile            profil iLEAPP untuk PR C (16 artefak, bagian 8.2)
├── alat/
│   ├── ambil_db.py            salin Photos.sqlite (+ -wal, -shm) dari ZIP dataset
│   ├── ekspor_sql.py          jalankan query SQL dan simpan hasilnya sebagai TSV
│   ├── bandingkan.py          bandingkan TSV iLEAPP dengan TSV query SQL
│   ├── transaksi.sql          query pembanding PR A
│   ├── aset.sql               query pembanding PR B
│   └── cek_aset.py            cek jenis perubahan Asset dan selisih waktu Insert (PR B)
├── dokumentasi/
│   ├── 00_environment.txt     versi alat dan commit
│   ├── 01_hash_dataset.txt    hash dataset setelah pengerjaan
│   └── log/
│       ├── photosChangeHistory_run.log, pencocokan_PR_A.txt, tes_PR_A.txt     PR A
│       ├── photosAssetChanges_run.log, pencocokan_PR_B.txt, tes_PR_B.txt      PR B
│       └── pesan_sebelum.log, pesan_sesudah.log, tes_PR_C.txt                 PR C
└── SS/                        screenshot untuk laporan (A-xx, B-xx, C-xx)
    ├── DAFTAR_SS_PR_B.md      cara mengambil screenshot PR B
    └── DAFTAR_SS_PR_C.md      cara mengambil screenshot PR C

Tidak di-upload (lihat .gitignore):
├── 2022 CTF - iOS Full File System/   dataset
├── iLEAPP-dev/                clone iLEAPP, punya git sendiri (fork masing-masing)
├── db/                        salinan database dan hasil query
└── output/                    report iLEAPP
```

`db/` dan `output/` berisi data dari barang bukti, jadi tetap di laptop masing-masing.

Supaya tidak bentrok saat `git pull`, setiap orang mengubah bagian README miliknya sendiri: Tamam bagian 6, Dapunta bagian 7 dan 8. Bagian lain diubah setelah dibicarakan.

## 5. Analisis masalah

### 5.1 Asal pesan "Unsupported version"

Log Tugas 2 memuat 14 pesan "Unsupported version ... iOS 15.0.2". Semuanya berasal dari modul Photos yang dibuat untuk versi iOS lain dan sengaja berhenti di iOS 15:

| Modul | Membaca iOS | Pesan |
|---|---|---|
| Ph017 (Gen AI Detected) | 18 sampai 27 | 2 |
| Ph032, Ph033 (Shared Photo Library) | 16 sampai 27 | 2 |
| Ph094 | 14 | 2 |
| Ph096, Ph097, Ph098 | 16, 17, 18 | 6 |
| Ph126 | 26 sampai 27 | 2 |

Modul untuk iOS 15 (Ph095) tetap berjalan dan menghasilkan 33 baris. Mengubah batas versi modul lain tidak menambah bukti dan berisiko memberi label yang salah. Yang bisa diperbaiki adalah teks pesannya, supaya tidak terbaca seperti kegagalan. Perbaikan ini dikerjakan di PR C (bagian 8).

### 5.2 Data yang belum dibaca

Kedua database foto menyimpan riwayat perubahan Core Data di tabel `ATRANSACTION`, `ACHANGE`, dan `ATRANSACTIONSTRING`. Pada 13 Desember 2026, tidak ada modul Photos di iLEAPP yang membacanya. Modul serupa sudah ada untuk database Screen Time (`screenTimeStore.py`), dan modul itu jadi acuan gaya kode kami. Riwayat ini sekarang dibaca oleh dua modul hasil kelompok kami: PR A per transaksi (bagian 6) dan PR B per foto atau video (bagian 7).

| | Main (`PhotoData/Photos.sqlite`) | Syndication |
|---|---|---|
| Transaksi | 155 | 47 |
| Perubahan | 638 | 124 |
| Insert / Update / Delete | 168 / 470 / 0 | 68 / 55 / 1 |
| Perubahan pada foto dan video | 154 | 0 |
| Rentang waktu (UTC) | 2022-01-06 22:41:36 sampai 2022-02-14 18:16:47 | 2022-01-06 22:41:36 sampai 2022-02-14 16:49:47 |

File `-wal` harus ikut dibaca. Tanpa file itu, database Main hanya menampilkan 153 transaksi dan 632 perubahan.

## 6. PR A: Change History (Tamam)

| | |
|---|---|
| Pull request | [abrignoni/iLEAPP#3111](https://github.com/abrignoni/iLEAPP/pull/3111) |
| Branch | `tamamfb:feat/photos-change-history` |
| Commit kami | `45474d7` (kiriman pertama), `2e7a2a5` (perbaikan review 1), `f914fb0` (perbaikan review 2), `125242b` (perbaikan review 3) |
| Commit maintainer | `9734ebc` (kolom entitas dipecah per jenis perubahan, Source File dihapus), `f8bdca2` (`notes` dirapikan, 9 image ditambahkan ke `sample_data`) |
| File baru | `scripts/artifacts/photosChangeHistory.py` (188 baris), `admin/test/scripts/test_photos_change_history.py` (238 baris), data uji, dan snapshot hasil |

### 6.1 Desain

Satu baris per transaksi riwayat, dari kedua database. Tabel ini menggambarkan kolom setelah commit `125242b`, termasuk perubahan dari maintainer (lihat 6.5):

| Kolom | Sumber |
|---|---|
| Timestamp | `ATRANSACTION.ZTIMESTAMP`, waktu Core Data diubah ke UTC, dibulatkan ke detik |
| Library | `Syndication` kalau path database di dalam image diakhiri `Syndication.photoslibrary/database/Photos.sqlite`, selain itu `Main` |
| Transaction Row | `ATRANSACTION.Z_PK` |
| Client in Context Name | Nama setelah `PhotoKit changes: ` di nama konteks, kosong untuk konteks lain atau nama konteks yang tidak tersimpan sebagai teks |
| Inserted, Deleted, Updated Entities | Nama jenis objek yang dimasukkan, dihapus, dan diubah (dari `Z_PRIMARYKEY`), masing-masing dengan jumlah barisnya, misalnya `Asset (1), InternalResource (3)` |
| Inserts, Deletes, Updates | Jumlah baris `ACHANGE` per `ZCHANGETYPE` 0, 2, 1 (`NSPersistentHistoryChangeType`). Kosong kalau tabel atau kolom yang dibutuhkan tidak ada |
| Context Name (as stored) | Teks yang dirujuk `ZCONTEXTNAMETS` |
| Bundle ID | Teks yang dirujuk `ZBUNDLEIDTS` |
| Process (as stored) | Teks yang dirujuk `ZPROCESSIDTS` |

Pada kiriman kami, jenis objek digabung dalam satu kolom Entities, dan ada kolom Source File yang ditambahkan setelah review pertama. Maintainer memecah Entities, karena record yang dihapus di samping Asset yang diubah bisa terbaca seolah-olah foto yang dihapus. Source File dia hapus, karena di image yang dia pindai kolom itu hanya mengulang Library.

Keputusan teknis:

- Modul memeriksa keberadaan tabel, bukan versi iOS, jadi tidak menambah pesan "Unsupported version" baru.
- Kolom yang tidak ada di versi database lain diisi kosong lewat `null_absent_columns`.
- Label `Library` ditentukan dari path di dalam image. Path lengkap di laptop pemeriksa tidak dipakai, karena nama folder di laptop bisa saja memuat kata "Syndication". Yang dicocokkan adalah akhiran path secara utuh, jadi folder induk yang namanya kebetulan memuat kata itu tidak mengubah label.
- Teks konteks, Bundle ID, Process, dan nama entitas dicari lewat tabel rujukan. Baris rujukan yang tidak punya kunci dilewati, supaya rujukan yang kosong tetap kosong dan tidak mendapat teks yang salah.
- `ZAUTHORTS` dan `ZCOLUMNS` tidak ditampilkan karena artinya belum terbukti.
- Angka 0 berarti tabel perubahan terbaca dan memang tidak ada perubahan. Kalau tabelnya tidak bisa dibaca, atau transaksi tidak punya kunci `Z_PK`, kolom hitungan dikosongkan supaya tidak terbaca sebagai "tidak ada perubahan".
- Nilai yang tipenya tidak lazim (`ZCHANGETYPE` bertipe REAL, nama konteks berupa BLOB) dibaca tanpa membuat artefak berhenti.

### 6.2 Hasil

| Pemeriksaan | Main | Syndication | Total |
|---|---|---|---|
| Baris | 155 | 47 | **202** |
| Jumlah Inserts | 168 | 68 | 236 |
| Jumlah Updates | 470 | 55 | 525 |
| Jumlah Deletes | 0 | 1 | 1 |
| Baris dengan Client in Context Name | 39 | 0 | 39 |
| Baris dengan Inserted Entities | 33 | 19 | 52 |
| Baris dengan Deleted Entities | 0 | 1 | 1 |
| `Asset` yang dimasukkan | 13 | 0 | 13 |
| `Asset` yang diubah | 141 | 0 | 141 |

Angka `Asset` yang dimasukkan dan diubah sama dengan hasil PR B (13 Insert, 141 Update), padahal keduanya dihitung dengan kode terpisah. Satu-satunya penghapusan di dataset ini adalah satu `GlobalKeyValue` di Syndication, bukan foto.

Isi kolom Client in Context Name di database Main:

| Client | Transaksi |
|---|---|
| `com.apple.mediaanalysisd-service` | 20 |
| `com.apple.photoanalysisd` | 17 |
| `com.apple.springboard` | 1 |
| `com.apple.mediaanalysisd` | 1 |

Semua transaksi dicatat proses `assetsd` dengan Bundle ID `com.apple.assetsd`. Nama konteks lebih informatif, misalnya `-[PLImageWriter _processJob:]` muncul pada transaksi yang memasukkan foto HEIC.

### 6.3 Validasi

| Cara | Hasil | Bukti |
|---|---|---|
| Hasil iLEAPP dibandingkan dengan query SQL terpisah (`alat/transaksi.sql`, diperbarui untuk kolom baru), 12 kolom per Library | Main 155 = 155, Syndication 47 = 47, selisih 0 (run `photosChangeHistory_06`, commit `125242b`) | [pencocokan_PR_A.txt](dokumentasi/log/pencocokan_PR_A.txt) |
| Total Inserts + Updates + Deletes dibandingkan dengan isi `ACHANGE` | 638 dan 124, sama | Bagian 5.2 |
| `check_artifact_output.py` | Tidak ada temuan | |
| Uji maintainer di 10 image (iOS 14.3 sampai 26.5.2) | Semua baris cocok dengan query SQL terpisah, menurut komentar maintainer di PR | [komentar PR](https://github.com/abrignoni/iLEAPP/pull/3111) |
| Dijalankan bersama semua modul iLEAPP | Tidak ada nama artefak yang bentrok | |
| Hash dataset sebelum dan sesudah | Sama | [01_hash_dataset.txt](dokumentasi/01_hash_dataset.txt) |

Query SQL pembanding ditulis terpisah dari kode parser. Parser menghitung lewat `GROUP BY` di Python, sedangkan query memakai `SUM` dan subquery, jadi kesalahan di salah satunya akan terlihat.

### 6.4 Pengujian

| Tes | Hasil |
|---|---|
| 17 unit test dengan database buatan: hitungan, teks kosong, waktu kosong, konteks PhotoKit, jenis objek tidak dikenal, urutan dua library, database tanpa tabel, kolom yang hilang, hitungan kosong tanpa `ACHANGE` atau tanpa kolom `ZCHANGETYPE`, folder induk bernama mirip Syndication, tabel teks tanpa kolom `Z_PK` (2 tes), record terhapus di samping Asset yang diubah (dari maintainer), transaksi tanpa `Z_PK`, `ZCHANGETYPE` bertipe REAL, dan nama konteks berupa BLOB | Lulus |
| Test case `casejess_ios15` dari dataset (data uji 3,9 MB) | Lulus, 202 baris |
| pylint `--disable=C,R` | 10.00/10 |
| Pemeriksaan CI repo (bahasa klaim, deskripsi, path, source path, path lokal, kategori, keamanan HTML, waktu file) | Lulus |

Log lengkap: [tes_PR_A.txt](dokumentasi/log/tes_PR_A.txt) dan [photosChangeHistory_run.log](dokumentasi/log/photosChangeHistory_run.log).

### 6.5 Proses pull request

Waktu dalam WIB, 13 Desember 2026.

| Waktu | Kejadian |
|---|---|
| 13.41 | Commit pertama `45474d7` dibuat di branch `feat/photos-change-history`, setelah branch diperbarui dengan 136 commit baru dari iLEAPP dan semua tes diulang |
| 13.42 | Fork `tamamfb/iLEAPP` dibuat, branch di-push, PR [#3111](https://github.com/abrignoni/iLEAPP/pull/3111) dibuka ke `abrignoni/iLEAPP`. 30 pemeriksaan otomatis lulus |
| 14.12 | Review otomatis iLEAPP (lewat akun maintainer, ditandai *Automated review by OpenAI Codex*) memberi 2 catatan di `photosChangeHistory.py` |
| 14.18 | Commit perbaikan `2e7a2a5` di-push ke branch yang sama, sehingga PR #3111 otomatis memuat perbaikannya |
| 19.48 | Review otomatis kedua dijalankan pada commit `2e7a2a5` dan memberi 2 catatan baru |
| 20.00 | Commit perbaikan `f914fb0` di-push ke branch yang sama |
| 20.13 dan 20.23 | Maintainer (Alexis Brignoni) push dua commit langsung ke branch kami: `9734ebc` dan `f8bdca2` |
| 20.47 | Maintainer menulis di PR bahwa parser sudah ia uji di 10 image (iOS 14.3 sampai 26.5.2) dan semua barisnya cocok. Ia juga menjawab keempat catatan review sebelumnya. Semua 30 pemeriksaan CI lulus |
| 20.56 | Review otomatis ketiga dijalankan pada commit maintainer `f8bdca2` dan memberi 3 catatan |
| 21.01 | Commit perbaikan `125242b` di-push ke branch yang sama |
| 21.09 | Maintainer membalas catatan no. 5, 6, dan 7 dengan "Not changing this one", karena kasusnya tidak muncul di 11 image yang ia jalankan. Saat itu ia belum melihat commit `125242b` |
| 21.37 | Maintainer meralat: ia menyatakan perbaikan di `125242b` benar dan akan dipertahankan, dan hasil di image yang ia jalankan ulang tidak berubah. Semua 30 pemeriksaan CI lulus untuk `125242b` |
| 21.42 | Review otomatis keempat dijalankan pada `125242b` dan memberi 3 catatan. Maintainer menolak ketiganya pada 21.44 |
| **21.44** | **PR #3111 di-merge ke `main` iLEAPP oleh abrignoni**, dengan merge commit [`e8ca28e`](https://github.com/abrignoni/iLEAPP/commit/e8ca28ebd1c7dd4e661ba545fcdbf41e93dd8f57). Keenam commit (4 dari kami, 2 dari maintainer) masuk ke `main` |

Catatan review pertama dan tindak lanjutnya:

| No | Catatan reviewer (diringkas) | Penilaian kami | Perbaikan |
|---|---|---|---|
| 1 | Kalau ada `ATRANSACTION` tetapi tidak ada `ACHANGE`, semua transaksi tampil dengan 0 insert, update, dan delete. Data yang tidak tersedia jadi tidak bisa dibedakan dari transaksi yang memang tidak mengubah apa-apa | Benar. Kasus ini tidak muncul di dataset kita, tetapi bisa muncul di database lain | Hitungan dan Entities dikosongkan kalau `ACHANGE`, `ZTRANSACTIONID`, atau `ZCHANGETYPE` tidak ada. Angka 0 tetap dipakai kalau tabel terbaca dan tidak ada perubahan. Ditambah 2 tes |
| 2 | Pola path bisa menemukan lebih dari satu database dengan label Library yang sama. Nomor transaksinya bisa sama, jadi asal setiap baris tidak bisa ditentukan | Benar, misalnya kalau satu input berisi dua ekstraksi | Kolom Source File berisi path database di dalam image. Ditambah 1 tes dengan dua database Main |

Ketiga tes baru gagal pada kode kiriman pertama dan lulus setelah perbaikan, jadi tes itu benar-benar menguji kedua catatan. Hasil pada dataset tidak berubah: tetap 202 baris dan semua kolom cocok dengan query SQL.

Snapshot data uji direkam ulang. Di Windows, Source File tertulis dengan `\`, sedangkan pemeriksaan otomatis GitHub berjalan di Linux dan membandingkan garis miring apa adanya. Karena itu path di snapshot ditulis dengan `/`, bentuk yang dihasilkan Linux. Di Windows bentuk ini tetap dianggap sama.

Catatan review kedua dan tindak lanjutnya:

| No | Catatan reviewer (diringkas) | Penilaian kami | Perbaikan |
|---|---|---|---|
| 3 | Label Syndication diberikan kalau path mengandung teks `Syndication.photoslibrary/`. Database Main di folder seperti `copy/OldSyndication.photoslibrary/PhotoData/Photos.sqlite` cocok dengan pola Main, tetapi ikut berlabel Syndication | Benar. Pengecekan substring tidak memperhatikan batas nama folder | Label Syndication hanya dipakai kalau path diakhiri `/Syndication.photoslibrary/database/Photos.sqlite`. Ditambah 1 tes |
| 4 | Kalau `ATRANSACTIONSTRING` tidak punya kolom `Z_PK`, kolom itu dibaca sebagai NULL, sehingga semua teks menumpuk di kunci `None`. Transaksi dengan rujukan kosong lalu mendapat teks terakhir yang tidak berhubungan | Benar. Hal yang sama juga berlaku untuk pembacaan nama entitas dari `Z_PRIMARYKEY` | Baris rujukan tanpa kunci dilewati, untuk kedua tabel. Ditambah 1 tes |

Kedua tes baru gagal pada commit `2e7a2a5` dan lulus setelah perbaikan. Di dataset Jess kedua kasus ini tidak muncul, karena path-nya normal dan kolom `Z_PK` ada. Hasil run ulang (`output/photosChangeHistory_05`) tetap 202 baris, cocok dengan query SQL (Main 155, Syndication 47, selisih 0), dan isi TSV sama dengan run sebelumnya. Snapshot data uji tidak perlu direkam ulang karena isinya tidak berubah. Hash dataset setelah run tetap sama.

Tanggapan maintainer:

| Hal | Isi |
|---|---|
| Pengujian | Parser diuji di 10 image, dari iOS 14.3 sampai 26.5.2, dan semua barisnya cocok. `sample_data` sekarang berisi 10 image, dari sebelumnya hanya `jess_ios15` |
| Kolom Entities | Dipecah menjadi Inserted, Deleted, dan Updated Entities dengan jumlah per jenis objek, karena satu kolom gabungan bisa membuat record yang dihapus terbaca sebagai foto yang dihapus |
| Kolom Source File | Dihapus. Di 47 image iOS yang ia pindai, tidak ada library dengan dua `Photos.sqlite` di path berbeda, jadi kolom itu hanya mengulang Library. Daftar database sumber tetap ada di laporan. Jadi catatan review no. 2 akhirnya diselesaikan dengan cara lain dari usulan reviewer |
| Catatan review 1, 3, 4 | Dijawab "Fixed". Untuk catatan no. 4, maintainer menambah baris log yang menghitung baris rujukan tanpa kunci |
| `notes` | Ditulis ulang dengan angka dari beberapa image, misalnya jumlah transaksi tanpa client di `dexter_ios18` |

Catatan review ketiga (pada commit maintainer `f8bdca2`) dan tindak lanjutnya:

| No | Catatan reviewer (diringkas) | Penilaian kami | Perbaikan |
|---|---|---|---|
| 5 | Kalau `ATRANSACTION` tidak punya `Z_PK`, semua transaksi mendapat nol perubahan, atau semuanya mendapat kelompok perubahan yang `ZTRANSACTIONID`-nya NULL | Benar. Tes kami menunjukkan setiap transaksi ikut menghitung 1 insert yang bukan miliknya | Hitungan dan kolom entitas dikosongkan kalau kunci transaksi tidak ada. Ditambah 1 tes |
| 6 | `ZCHANGETYPE` bertipe REAL (`1.0`) lolos pengecekan `in (0, 1, 2)`, tetapi gagal saat dipakai sebagai indeks tuple, sehingga artefak berhenti | Benar. Tes awal kami sempat lolos di kode lama karena kolom `INTEGER` di SQLite mengubah `1.0` menjadi `1`, jadi tesnya dibuat ulang dengan kolom REAL | Dipakai `int(change_type)`. Ditambah 1 tes |
| 7 | Nama konteks yang tersimpan sebagai BLOB membuat regex berhenti dengan `TypeError`, sehingga tidak ada transaksi yang tampil | Benar | Client hanya dibaca dari teks. Nilai BLOB tetap ditampilkan apa adanya di Context Name. Ditambah 1 tes |

Ketiga tes baru gagal pada `f8bdca2` (2 error, 1 hasil salah) dan lulus setelah perbaikan. `notes` juga ditambah satu kalimat untuk kedua kasus kosong itu. Di dataset Jess ketiga kasus ini tidak muncul. Hasil run ulang (`output/photosChangeHistory_06`) tetap 202 baris dan cocok dengan query SQL. Hash dataset setelah run tetap sama.

Awalnya maintainer menolak ketiga catatan itu karena kasusnya tidak ada di image yang ia uji. Pesan itu bersilangan dengan commit kami. Setelah melihat `125242b`, ia menerima perbaikannya. Tidak ada perubahan kode yang diminta lagi.

Catatan review keempat (pada commit `125242b`, dua menit sebelum merge):

| No | Catatan reviewer (diringkas) | Tanggapan maintainer |
|---|---|---|
| 8 | Nama file dibandingkan dengan huruf besar-kecil persis, jadi database bernama `photos.sqlite` di seeker yang tidak membedakan huruf akan dilewati | Tidak diubah. iOS selalu menamai filenya `Photos.sqlite`, dan begitu juga di semua image yang ia jalankan |
| 9 | Nama entitas yang tersimpan sebagai BLOB dan teks dalam satu transaksi membuat pengurutan gagal dengan `TypeError` | Tidak diubah. Kasus ini hanya terjadi kalau tabel nama rusak, dan tidak muncul di 10 image yang ia jalankan |
| 10 | Timestamp yang tersimpan sebagai TEXT di samping angka membuat pengurutan akhir gagal | Tidak diubah. Kasus ini hanya terjadi kalau nilai waktu rusak, dan tidak muncul di 10 image yang ia jalankan |

Tidak ada tindakan dari kami untuk ronde ini. Maintainer memutuskan sendiri dan langsung melakukan merge.

### 6.6 Hasil akhir

**PR A sudah di-merge** ke `main` repository resmi iLEAPP pada 13 Desember 2026 pukul 21.44 WIB (14.44 UTC). Mulai saat itu `scripts/artifacts/photosChangeHistory.py` menjadi bagian dari iLEAPP.

| | |
|---|---|
| Pull request | [abrignoni/iLEAPP#3111](https://github.com/abrignoni/iLEAPP/pull/3111), status Merged |
| Merge commit | [`e8ca28e`](https://github.com/abrignoni/iLEAPP/commit/e8ca28ebd1c7dd4e661ba545fcdbf41e93dd8f57), di-merge oleh `abrignoni` |
| Commit kami di `main` | `45474d7`, `2e7a2a5`, `f914fb0`, `125242b` |
| Commit maintainer di `main` | `9734ebc`, `f8bdca2` |
| Pemeriksaan CI | 30 dari 30 lulus |
| Pengujian maintainer | 10 image, iOS 14.3 sampai 26.5.2, semua baris cocok |
| Review | 4 ronde review otomatis, 10 catatan. 7 kami perbaiki (no. 2 akhirnya diselesaikan maintainer dengan menghapus Source File), 3 ditolak maintainer |

Bukti: daftar commit di branch `main` iLEAPP. Merge commit `e8ca28e` ada di atas, disusul commit kami dan commit maintainer.

![Daftar commit di main iLEAPP setelah PR #3111 di-merge](SS/A-01.png)

Commit bertanda "abrignoni and ..." adalah commit milik maintainer. Keempat commit kami atas nama `tamamfb`.

Screenshot lain yang masih bisa diambil untuk bagian ini: halaman PR berstatus Merged, catatan review, dan komentar maintainer (termasuk ralat pukul 21.37).

## 7. PR B: Asset Changes (Dapunta)

| | |
|---|---|
| Pull request | [abrignoni/iLEAPP#3112](https://github.com/abrignoni/iLEAPP/pull/3112), status Merged |
| Branch | `DapuntaRatya:feat/photos-asset-changes` |
| Commit | `2840009` (kiriman pertama), lalu `1b77638` dan `88c40bd` dari maintainer |
| File baru | `scripts/artifacts/photosAssetChanges.py` (168 baris), `admin/test/scripts/test_photos_asset_changes.py` (173 baris), data uji, dan snapshot hasil |

### 7.1 Desain (versi yang dikirim)

Satu baris per perubahan (`ACHANGE`) yang jenis objeknya `Asset`, dari kedua database:

| Kolom | Sumber |
|---|---|
| Timestamp | `ATRANSACTION.ZTIMESTAMP` dari transaksi perubahan itu, waktu Core Data diubah ke UTC |
| Library | `Main`, atau `Syndication` kalau path database ada di dalam `Syndication.photoslibrary` |
| Change Type | `ACHANGE.ZCHANGETYPE`: 0 Insert, 1 Update, 2 Delete (`NSPersistentHistoryChangeType`). Nilai lain ditampilkan apa adanya |
| Asset Row ID | `ACHANGE.ZENTITYPK`, nomor baris foto atau video di `ZASSET` |
| File Name | `ZASSET.ZFILENAME` |
| Directory | `ZASSET.ZDIRECTORY` |
| Original File Name | `ZADDITIONALASSETATTRIBUTES.ZORIGINALFILENAME` |
| Asset UUID | `ZASSET.ZUUID` |
| Client in Context Name | Nama setelah `PhotoKit changes: ` di nama konteks, kosong untuk konteks lain. Aturannya sama dengan PR A |
| Context Name (as stored) | Teks yang dirujuk `ATRANSACTION.ZCONTEXTNAMETS` |
| Transaction Row | `ACHANGE.ZTRANSACTIONID`, penghubung ke baris PR A |
| Change Row | `ACHANGE.Z_PK` |
| Tombstone Values (as stored) | `ZTOMBSTONE0` sampai `ZTOMBSTONE5` yang terisi, ditulis `posisi: nilai`. Nilai biner ditampilkan sebagai heksadesimal |
| Source File | Path database di dalam image. Ditambahkan mengikuti catatan review PR A, supaya dua database dengan label Library yang sama tetap bisa dibedakan |

Keputusan teknis:

- Modul memeriksa keberadaan tabel `ACHANGE`, `ATRANSACTION`, `Z_PRIMARYKEY`, dan entitas `Asset`, bukan versi iOS. Database yang tidak memilikinya dilewati tanpa error.
- Nomor entitas `Asset` dibaca dari `Z_PRIMARYKEY`, tidak ditulis tetap di kode, karena nomornya bisa berbeda antarversi.
- Data foto diambil dengan pencarian per `Z_PK` yang setara dengan LEFT JOIN. Perubahan pada foto yang sudah dihapus tetap tampil, dengan kolom nama file, folder, dan UUID kosong.
- Nama file, folder, dan UUID menunjukkan keadaan foto saat image diambil, bukan saat perubahan terjadi. Hal ini ditulis di `notes`.
- Kolom yang tidak ada di versi database lain, misalnya `ZTOMBSTONE4` dan `ZTOMBSTONE5`, diisi kosong lewat `null_absent_columns`.
- `ZCOLUMNS` dan `ZAUTHORTS` tidak ditampilkan karena format dan artinya belum terbukti.
- Fungsi bantu ditulis sendiri di modul ini dan tidak mengimpor dari modul PR A, supaya kedua PR bisa diterima secara terpisah.

### 7.2 Hasil (versi yang dikirim)

| Pemeriksaan | Main | Syndication | Total |
|---|---|---|---|
| Baris | 154 | 0 | **154** |
| Insert | 13 | 0 | 13 |
| Update | 141 | 0 | 141 |
| Delete | 0 | 0 | 0 |
| Foto/video berbeda | 13 | 0 | 13 |
| Baris dengan Client in Context Name | 91 | 0 | 91 |

Rentang waktu perubahan adalah 2022-01-15 00:14:22 sampai 2022-02-14 16:52:25 UTC. Setiap foto atau video memiliki 10 sampai 17 perubahan.

Konteks pada 13 baris Insert:

| Konteks | Jumlah | Jenis file |
|---|---|---|
| `-[PLImageWriter _processJob:]` | 11 | HEIC |
| `-[PLImageWriter _processVideoJob:completion:]` | 1 | MOV |
| `PhotoKit changes: com.apple.springboard` | 1 | PNG |

Client pada baris Update:

| Client | Baris |
|---|---|
| `com.apple.photoanalysisd` | 50 |
| `com.apple.mediaanalysisd-service` | 39 |
| `com.apple.mediaanalysisd` | 1 |
| Tanpa client (konteks lain, misalnya `moment library` dan `CPL library`) | 51 |

Sebagian besar Update berasal dari proses analisis di latar belakang. Baris riwayat menunjukkan bahwa database menyimpan perubahan, bukan bukti tindakan pengguna. Dataset ini tidak memiliki catatan penghapusan foto, sehingga kolom Tombstone kosong di semua baris.

### 7.3 Validasi (versi yang dikirim)

| Cara | Hasil | Bukti |
|---|---|---|
| Hasil iLEAPP dibandingkan dengan query SQL terpisah (`alat/aset.sql`), 12 kolom | Main 154 = 154, Syndication 0 = 0, selisih 0 | [pencocokan_PR_B.txt](dokumentasi/log/pencocokan_PR_B.txt) |
| Library dan Source File diperiksa terpisah, karena keduanya berasal dari path dan tidak bisa dibuat dengan SQL | Library `Main` dan satu nilai Source File pada 154 baris | [pencocokan_PR_B.txt](dokumentasi/log/pencocokan_PR_B.txt) |
| Pemeriksaan manual 5 baris (Insert foto HEIC, Insert video MOV, dan 3 Update acak) terhadap salinan database | Kelimanya cocok | [pencocokan_PR_B.txt](dokumentasi/log/pencocokan_PR_B.txt) |
| Waktu 13 Insert dibandingkan dengan `ZASSET.ZADDEDDATE` (query C7) | Selisih terbesar 0,24 detik | Bagian 10.2 RENCANA_KERJA |
| `check_artifact_output.py` | Run pertama memberi 2 temuan: Directory bernilai sama di semua baris, serta File Name dan Original File Name selalu sama. Keduanya dijelaskan di `notes`, dan run kedua tidak memberi temuan | |
| Dijalankan bersama semua modul iLEAPP (1.520 modul) | Tidak ada nama artefak yang bentrok, tetap 154 baris | |
| Hash dataset sebelum dan sesudah | Sama (`a6d180af...b38c2`, dihitung ulang 13 Desember 2026 08.55 UTC) | [01_hash_dataset.txt](dokumentasi/01_hash_dataset.txt) |

Query pembanding ditulis dari spesifikasi kolom, terpisah dari kode parser. Parser membaca tabel satu per satu lalu menggabungkannya di Python, sedangkan query memakai JOIN dan subquery di SQL, jadi kesalahan di salah satunya akan terlihat.

### 7.4 Pengujian (versi yang dikirim)

| Tes | Hasil |
|---|---|
| 12 unit test dengan database buatan: Insert lengkap dengan data foto, label Insert/Update/Delete dan nilai tidak dikenal, hanya entitas Asset, Delete untuk foto yang sudah tidak ada, tombstone teks/angka/biner, satu foto dengan banyak perubahan, urutan dua library, waktu kosong, perubahan tanpa transaksi, database tanpa tabel riwayat atau tanpa entitas Asset, database tanpa `ZASSET` atau `ZADDITIONALASSETATTRIBUTES`, dan kolom tombstone yang hilang | Lulus |
| Test case `casejess_ios15` dari dataset (data uji 3,9 MB, berisi dua `Photos.sqlite` beserta `-wal` dan `-shm`) | Lulus, 154 baris |
| pylint `--disable=C,R` | 10.00/10 |
| Pemeriksaan repo (bahasa klaim, deskripsi, path, source path, kolom Source File, path lokal, kategori) | Lulus |
| Seluruh tes repo di Windows (3.103 tes) | 150 failures dan 272 errors, tidak ada yang berasal dari modul ini. Sebagian besar `PermissionError` karena file terkunci, serupa dengan hasil kode asli di laptop Tamam (151 failures, 262 errors) |

Log lengkap: [tes_PR_B.txt](dokumentasi/log/tes_PR_B.txt) dan [photosAssetChanges_run.log](dokumentasi/log/photosAssetChanges_run.log).

### 7.5 Proses pull request

Waktu dalam WIB, 13 Desember 2026.

| Waktu | Kejadian |
|---|---|
| 15.46 | Commit `2840009` dibuat di branch `feat/photos-asset-changes`, berbasis `upstream/main` terbaru (`7f43f59`), lalu di-push ke fork `DapuntaRatya/iLEAPP` |
| 15.51 | PR [#3112](https://github.com/abrignoni/iLEAPP/pull/3112) dibuka ke `abrignoni/iLEAPP` |
| 15.54 | Satu kalimat deskripsi PR diperjelas: Library dan Source File diperiksa terpisah dari query SQL |
| 20.02 | Maintainer push commit `1b77638` langsung ke branch kami: melaporkan hanya Insert dan Delete, serta memberi kolom sendiri untuk nilai yang disimpan saat Delete |
| 20.23 | Maintainer push commit `88c40bd`: merapikan `notes` setelah audit |
| 21.47 | Maintainer menulis di PR bahwa baris hasil modul sudah ia cocokkan dengan query SQL terpisah di tujuh image dan semuanya cocok. Ia juga menjelaskan perubahan yang ia buat sebelum merge (bagian 7.6) |
| 21.53 | Review otomatis dijalankan pada commit maintainer `88c40bd` dan memberi 3 catatan. Pemeriksaan Mac oleh maintainer selesai |
| 21.59 | Maintainer menjawab ketiga catatan dengan "Not changing this one" |
| **21.59** | **PR #3112 di-merge ke `main` iLEAPP oleh abrignoni**, dengan merge commit [`3626b6a`](https://github.com/abrignoni/iLEAPP/commit/3626b6a5). Ketiga commit (1 dari kami, 2 dari maintainer) masuk ke `main`. Semua 30 pemeriksaan CI lulus |

Saat PR dibuka, tiga pemeriksaan otomatis (Flag PR for Mac review, New Category Alert, Request Test Data) langsung lulus. Pemeriksaan lainnya berstatus *action required*, yaitu menunggu maintainer menyetujui run untuk kontributor baru.

### 7.6 Perubahan oleh maintainer sebelum merge

Bagian 7.1 sampai 7.4 adalah catatan versi yang kami kirim (`2840009`). Versi yang di-merge berbeda dalam hal berikut:

| Hal | Versi yang dikirim | Versi yang di-merge | Alasan menurut maintainer |
|---|---|---|---|
| Jenis perubahan | Insert, Update, dan Delete | Hanya Insert dan Delete. Baris Update dibuang di query (`ZCHANGETYPE IS NOT 1`) | Update hampir mencakup semua baris (56.014 dari 57.307 baris Asset di satu image) dan belum bisa dipastikan apa yang berubah. `ZCOLUMNS` terisi di setiap Update, tetapi formatnya belum terbukti |
| Data Delete | Satu kolom Tombstone Values | Kolom baru Asset UUID, Deletion Reason (as stored), dan Trashed Date, dibaca dari `ZTOMBSTONE0` dan seterusnya. Tombstone Values tetap ada | Nilai yang disimpan Core Data saat Delete berisi UUID aset, alasan penghapusan, dan tanggal masuk sampah. Urutannya mengikuti atribut yang ditandai di model data Photos |
| iOS 27 | Tidak diuji | Satu posisi tombstone tambahan ikut dibaca | iOS 27 menyimpan satu nilai lebih banyak |
| Source File | Ada | Dihapus | Kolom Library sudah cukup untuk membedakan database. Sama seperti di PR A |
| Pengujian | `jess_ios15` saja | `sample_data` berisi 10 image, iOS 15.0.2 sampai 27.2 | Baris pada 10 image itu cocok dengan query SQL terpisah |
| Ukuran modul | 168 baris | 210 baris | |

Hasil versi yang di-merge pada dataset kami (`jess_ios15`), dijalankan ulang dari merge commit `3626b6a`: **13 baris**, semuanya Insert di library Main, tanpa Delete, sehingga Trashed Date, Deletion Reason, dan Tombstone Values kosong. Angka ini sama dengan jumlah Insert di versi yang kami kirim. Kolomnya sekarang: Timestamp, Trashed Date, Library, Change Type, File Name, Original File Name, Directory, Asset UUID, Deletion Reason (as stored), Client in Context Name, Context Name (as stored), Asset Row ID, Transaction Row, Change Row, dan Tombstone Values (as stored).

Catatan review otomatis pada commit maintainer `88c40bd`:

| No | Catatan reviewer (diringkas) | Tanggapan maintainer |
|---|---|---|
| 1 | Deletion Reason bernilai angka 0 berubah menjadi kosong, sehingga tidak bisa dibedakan dari alasan yang tidak ada | Tidak diubah. Di 10 image, alasan penghapusan pada 91 Delete selalu berupa teks atau kosong, tidak pernah angka |
| 2 | Penafsiran posisi tombstone diterapkan ke semua jenis perubahan, padahal hanya berlaku untuk Delete | Tidak diubah. Tidak ada satu pun dari 2.510 Insert di 10 image yang menyimpan nilai tombstone, dan tidak ada jenis perubahan lain selain Insert, Update, dan Delete |
| 3 | Kalau UUID yang disimpan saat Delete berbeda dengan UUID aset yang sekarang ada di baris yang sama, data dua aset berbeda bisa tergabung dalam satu baris | Tidak diubah. Tidak ada satu pun dari 91 Delete di 10 image yang masih memiliki aset di baris yang sama |

Pelajaran dari perubahan ini: kami menampilkan semua perubahan, termasuk Update, karena datanya ada dan bisa dicocokkan dengan SQL. Maintainer menilai baris yang tidak bisa dijelaskan isinya tidak membantu pemeriksa, sehingga Update dibuang meskipun jumlahnya paling banyak. Sebaliknya, Delete yang di dataset kami tidak muncul sama sekali justru diberi kolom tambahan, karena di image lain Delete menyimpan UUID, alasan, dan tanggal penghapusan. Pengujian di satu image tidak cukup untuk menilai kolom mana yang berguna.

### 7.7 Hasil akhir

**PR B sudah di-merge** ke `main` repository resmi iLEAPP pada 13 Desember 2026 pukul 21.59 WIB (14.59 UTC). Mulai saat itu `scripts/artifacts/photosAssetChanges.py` menjadi bagian dari iLEAPP.

| | |
|---|---|
| Pull request | [abrignoni/iLEAPP#3112](https://github.com/abrignoni/iLEAPP/pull/3112), status Merged |
| Merge commit | [`3626b6a`](https://github.com/abrignoni/iLEAPP/commit/3626b6a5), di-merge oleh `abrignoni` |
| Commit kami di `main` | `2840009` |
| Commit maintainer di `main` | `1b77638`, `88c40bd` |
| Pemeriksaan CI | 30 dari 30 lulus |
| Pengujian maintainer | 7 image dicocokkan dengan SQL terpisah menurut komentarnya; `sample_data` berisi 10 image, iOS 15.0.2 sampai 27.2 |
| Review | 1 ronde review otomatis pada commit maintainer, 3 catatan, ketiganya tidak diubah oleh maintainer |

Bukti: halaman PR #3112 berstatus Merged, dengan 3 commit dan 30 pemeriksaan CI.

![Halaman PR #3112 berstatus Merged](SS/B-08.png)

Komentar maintainer tentang perubahan sebelum merge, review otomatis dengan tiga catatan yang sudah diselesaikan, dan hasil pemeriksaan Mac:

![Komentar maintainer dan review otomatis pada PR #3112](SS/B-09.png)

Screenshot lain untuk bagian ini (hash dataset, tabel sumber, report, pencocokan SQL, dan tes) beserta cara mengambilnya tercantum di [SS/DAFTAR_SS_PR_B.md](SS/DAFTAR_SS_PR_B.md).

## 8. PR C: pesan log versi

| | |
|---|---|
| Pull request | [abrignoni/iLEAPP#3123](https://github.com/abrignoni/iLEAPP/pull/3123) |
| Branch | `DapuntaRatya:fix/photos-version-message`, dibuat dari `upstream/main` (`52531fa`) |
| Status | **Di-merge** 14 Desember 2026, 21.57 WIB, merge commit `dfaeca6` |
| Commit kami | `49781e7` (isi sama dengan `9f378b4`, hanya identitas author yang diganti, lihat 8.4) |
| File diubah | 8 modul `scripts/artifacts/Ph*.py` (50 baris diganti) |
| File baru | `admin/test/scripts/test_photos_version_messages.py` (95 baris) |
| Deskripsi PR | [PR_C_DESKRIPSI.md](PR_C_DESKRIPSI.md) |

### 8.1 Latar belakang dan desain

Pesan "Unsupported version ... iOS 15.0.2" (bagian 5.1) terbaca seperti kegagalan parser. Sebenarnya modul tersebut memang dibuat untuk versi iOS lain dan sengaja tidak membaca database. PR C mengganti teks pesannya supaya menyebut nama artefak, versi iOS yang dibaca modul, versi iOS pada image, dan bahwa database tidak di-query oleh artefak itu.

Aturan perubahan:

- Hanya teks pesan dan `last_update_date` artefak terkait yang diubah. Syarat versi, query, dan kolom tetap.
- Setiap fungsi menulis pesan di dua tempat, yaitu pemeriksaan di awal dan baris cadangan di akhir. Keduanya diubah.
- Jangkauan versi diambil dari cabang query yang ada di fungsi, bukan hanya dari pemeriksaan awal. Contohnya Ph017: pemeriksaan awal meloloskan iOS 15, tetapi query hanya ada untuk iOS 18 sampai 27, sehingga iOS 15 sampai ke baris cadangan.
- Ph050 tidak diubah karena teks pesannya dikunci oleh `test_ph050_syndication_diagnostics.py`.

| File | Baris pesan | Fungsi | Jangkauan yang ditulis |
|---|---|---|---|
| `Ph017GenAIDetected.py` | 6 | 3 | iOS 18 to 27 |
| `Ph032AssetsIniCldSPLwContrib.py` | 1 | 1 | iOS 16 to 27 |
| `Ph033AssetsIniCldSPLfromOtherContrib.py` | 2 | 1 | iOS 16 to 27 |
| `Ph094Ios14REFforAssetAnalysis.py` | 4 | 2 | iOS 14 only |
| `Ph096iOS16REFforAssetAnalysis.py` | 4 | 2 | iOS 16 only |
| `Ph097iOS17REFforAssetAnalysis.py` | 4 | 2 | iOS 17 only |
| `Ph098iOS18REFforAssetAnalysis.py` | 6 | 3 | iOS 18 only |
| `Ph126iOS26REFforAssetAnalysis.py` | 6 | 3 | iOS 26 to 27 |
| **Total** | **33** | **17** | |

Branch PR C berisi satu commit (`49781e7`) dengan 9 file: 8 modul yang diubah dan satu file tes baru.

![Branch, commit, dan daftar file yang diubah di PR C](SS/C-01.png)

### 8.2 Hasil

iLEAPP dijalankan dua kali pada image yang sama dengan profil `pesan.ilprofile` (16 artefak: 14 artefak yang diubah dan berlaku untuk image ini, ditambah Ph095.1 dan Ph095.2 sebagai pembanding).

| Pemeriksaan | Sebelum | Sesudah |
|---|---|---|
| Pesan "Unsupported version" | 14 | 0 |
| Pesan baru | 0 | 14 |
| Baris Ph095.1 | 33 | 33 |

Log: [pesan_sebelum.log](dokumentasi/log/pesan_sebelum.log) dan [pesan_sesudah.log](dokumentasi/log/pesan_sesudah.log).

Sebelum perubahan, log memuat 14 pesan "Unsupported version":

![Jumlah dan contoh pesan lama di log sebelum perubahan](SS/C-02.png)

Sesudah perubahan, pesan lama tidak muncul lagi dan digantikan 14 pesan baru:

![Jumlah pesan lama dan baru serta contoh pesan baru di log sesudah perubahan](SS/C-03.png)

Modul untuk iOS 15 tetap menghasilkan 33 baris, sama seperti sebelum perubahan:

![Laporan Ph095.1 dengan 33 entri setelah perubahan](SS/C-04.png)

Contoh pesan untuk Ph096.1:

```text
Sebelum: Unsupported version for PhotoData-Photos.sqlite for iOS 15.0.2
Sesudah: Ph096.1 reads iOS 16 only. This extraction is iOS 15.0.2, so PhotoData-Photos.sqlite was not queried by this artifact.
```

`check_artifact_output.py` memberi 783 temuan baik sebelum maupun sesudah perubahan, semuanya pada Ph095.1 yang tidak diubah PR ini.

### 8.3 Pengujian

| Tes | Hasil |
|---|---|
| `test_photos_version_messages.py`: ke-17 fungsi diuji dengan versi yang ditolak pemeriksaan awal dan versi yang sampai ke baris cadangan. Diperiksa bahwa pesan baru dicetak sekali, hasilnya kosong, dan database tidak dibaca | Lulus (2 tes) |
| pylint `--disable=C,R` pada 8 modul dan file tes | 10.00/10 |
| Parse dengan Python 3.10 | Lulus |
| Pemeriksaan repo (bahasa klaim, deskripsi, path, source path, kolom Source File, path lokal, kategori) | Lulus |
| `test_ph050_syndication_diagnostics.py` | 1 lulus, 1 error `PermissionError` di Windows saat menghapus folder sementara. Error yang sama muncul di `upstream/main` tanpa perubahan PR C |

Log lengkap: [tes_PR_C.txt](dokumentasi/log/tes_PR_C.txt).

![Hasil tes unit dan pylint untuk PR C](SS/C-05.png)

Saat PR dikirim, masih ada 26 modul Photos lain yang memakai pesan "Unsupported version". Kami membiarkannya di luar lingkup PR C. Maintainer kemudian mengubah ke-26 modul itu di PR yang sama sebelum merge (bagian 8.5).

### 8.4 Status PR

Waktu dalam WIB, 14 Desember 2026.

| Waktu | Kejadian |
|---|---|
| 01.57 | Commit `9f378b4` dibuat di branch `fix/photos-version-message`, berbasis `upstream/main` terbaru (`52531fa`), lalu di-push ke fork `DapuntaRatya/iLEAPP` |
| 01.58 | PR [#3123](https://github.com/abrignoni/iLEAPP/pull/3123) dibuka ke `abrignoni/iLEAPP` |
| 02.04 | Pemeriksaan Mac oleh maintainer selesai tanpa temuan. Bot memberi label `mac-review`, `fixture-needed`, dan `needs-test-data` |
| 02.49 | Commit di-amend menjadi `49781e7` supaya tercatat atas akun `DapuntaRatya` (isi tidak berubah), lalu di-push ulang. Pemeriksaan otomatis berjalan ulang dan 30 dari 30 lulus |
| 21.45 | Maintainer menambahkan commit `f7eaf29` ke branch PR (bagian 8.5) |
| 21.57 | PR di-merge oleh `abrignoni` ke `main` iLEAPP (merge commit `dfaeca6`) |

Saat PR dibuka, pemeriksaan otomatis langsung berjalan dan GitHub menyatakan PR bisa di-merge tanpa konflik.

Bot iLEAPP meminta data uji untuk modul yang diubah. Menurut bot itu sendiri, permintaan ini tidak menghalangi review: untuk tujuh modul, maintainer dapat membuat data uji dari image miliknya, sedangkan image kami (iOS 15) tidak memiliki data untuk Ph126. PR di-merge tanpa data uji tambahan, dan label `fixture-needed` serta `needs-test-data` tetap terpasang.

**PR C sudah di-merge** ke `main` repository resmi iLEAPP pada 14 Desember 2026 pukul 21.57 WIB (14.57 UTC). Tidak ada review tertulis atau komentar baris dari maintainer.

![Halaman PR #3123 berstatus Merged](SS/C-06.png)

Cara mengambil semua screenshot bagian ini tercantum di [SS/DAFTAR_SS_PR_C.md](SS/DAFTAR_SS_PR_C.md).

### 8.5 Perubahan oleh maintainer sebelum merge

Sebelum merge, maintainer menambahkan satu commit, `f7eaf29` "Use the clear version message in the other Photos modules", yang mengubah 28 file:

| | Versi yang kami kirim | Versi yang di-merge |
|---|---|---|
| Modul dengan pesan baru | 8 | 34 (8 dari kami dan 26 dari maintainer, termasuk Ph050 dan Ph095) |
| Baris pesan yang diubah | 33 | 92 (menurut deskripsi PR yang diedit maintainer) |
| Tes `test_photos_version_messages.py` | Memeriksa bahwa 8 modul dan 17 fungsi tercakup | Tes per fungsi tetap; tes kedua diganti menjadi pemeriksaan bahwa tidak ada modul Photos yang masih memakai pesan lama |
| Tes lain | Tidak diubah | `test_ph050_syndication_diagnostics.py` disesuaikan dengan pesan baru Ph050.2 |
| Total PR | 9 file, +145 -50 | 36 file, +255 -160 |

Deskripsi PR juga diedit maintainer supaya sesuai dengan cakupan baru. Format pesan yang kami usulkan dipakai apa adanya untuk semua modul tambahan.

## 9. Kenapa ketiga PR tidak bentrok

Bagian ini menjawab kekhawatiran bahwa PR yang dikerjakan paralel akan bentrok.

PR A hanya **menambah** lima file baru dan tidak mengubah satu pun file yang sudah ada di iLEAPP:

```text
A  scripts/artifacts/photosChangeHistory.py
A  admin/test/scripts/test_photos_change_history.py
A  admin/test/cases/testdata.photosChangeHistory.json
A  admin/test/cases/data/photosChangeHistory/testdata.photosChangeHistory.photosChangeHistory.casejess_ios15.zip
A  admin/test/results/photosChangeHistory/photosChangeHistory.photosChangeHistory.casejess_ios15.20261213071719.json
```

PR B juga cukup menambah file dengan nama lain: `photosAssetChanges.py`, `test_photos_asset_changes.py`, dan data uji di folder `photosAssetChanges`. Git hanya bentrok kalau dua PR mengubah file yang sama, jadi keduanya bisa diterima dalam urutan apa pun.

Supaya tetap begitu, PR B harus:

1. Dibuat dari `upstream/main` (repo resmi), bukan dari branch PR A.
2. Tidak mengimpor fungsi dari `photosChangeHistory.py`. Fungsi kecil seperti pencari database cukup ditulis ulang di modul sendiri.
3. Memakai nama artefak yang berbeda ("Photos.sqlite - Asset Changes"). Nama yang sama akan ditolak iLEAPP saat dimuat.
4. Tidak mengubah file bersama seperti `scripts/ilapfuncs.py` atau `admin/data/artifact_categories.json`. Kategori `Photos.sqlite` sudah ada.

Risiko yang tersisa bukan soal Git: reviewer bisa saja meminta kedua modul digabung karena membaca tabel yang sama. Hal itu tidak terjadi. Kedua PR di-merge terpisah pada 13 Desember 2026 (PR A pukul 21.44 WIB, PR B pukul 21.59 WIB), dan maintainer menyebut keduanya saling melengkapi: PR A menunjukkan aktivitas per transaksi, PR B menunjukkan aset mana yang berubah.

PR C dibuat setelah PR A dan PR B di-merge, dari `upstream/main` commit `52531fa` yang sudah memuat keduanya. PR C hanya mengubah 8 modul `Ph*.py` yang sudah ada dan menambah satu file tes baru (`test_photos_version_messages.py`). Tidak ada satu pun file yang juga diubah PR A atau PR B, sehingga PR C bisa di-merge tanpa konflik.

## 10. Batasan

- Pengujian kami hanya memakai satu image dengan iOS 15.0.2. Versi lain diuji oleh maintainer sebelum merge (bagian 6.6, 7.6, dan 8.5), bukan oleh kami.
- Baris riwayat menunjukkan proses yang menyimpan perubahan ke database. Baris itu tidak membuktikan tindakan pengguna.
- Arti nama konteks tidak didokumentasikan Apple, jadi ditampilkan apa adanya.
- iOS dapat memangkas riwayat lama. Tidak adanya catatan Delete tidak membuktikan foto tidak pernah dihapus.
- Dataset ini tidak punya catatan penghapusan foto, sehingga kami hanya bisa menguji perilaku untuk foto terhapus dengan database buatan. Kolom khusus Delete di versi yang di-merge ditambahkan dan diuji maintainer pada image lain.
- Versi PR B yang di-merge hanya melaporkan Insert dan Delete. Baris Update ada di database tetapi tidak ditampilkan, karena isi perubahannya belum bisa dijelaskan.
- Untuk PR C, kami hanya menjalankan 8 modul kami pada image iOS 15.0.2. Pesan pada 26 modul tambahan dari maintainer tidak kami jalankan sendiri.

## 11. Kontribusi anggota

| Anggota | Kontribusi |
|---|---|
| Tamam | PR A (desain, implementasi, pengujian, pengiriman), repo bersama, bagian 1 sampai 6 laporan |
| Dapunta | PR B dan PR C (desain, implementasi, pengujian, pengiriman), bagian 7 dan 8 laporan, serta pelengkap PR B dan PR C di bagian 1 sampai 5, 9, dan 10 |

## 12. Referensi

| Referensi | Isi |
|---|---|
| [Repository iLEAPP](https://github.com/abrignoni/iLEAPP) | Kode sumber dan panduan kontribusi |
| [abrignoni/iLEAPP#3111](https://github.com/abrignoni/iLEAPP/pull/3111) | PR A |
| [abrignoni/iLEAPP#3112](https://github.com/abrignoni/iLEAPP/pull/3112) | PR B |
| [abrignoni/iLEAPP#3123](https://github.com/abrignoni/iLEAPP/pull/3123) | PR C |
| [Scott Koenig, iLEAPP parsers: Photos.sqlite queries](https://theforensicscooter.com/2024/05/18/ileapp-parsers-photos-sqlite-queries/) | Riset asal modul `Ph*.py` yang pesannya diubah di PR C |
| [NSPersistentHistoryChangeType](https://developer.apple.com/documentation/coredata/nspersistenthistorychangetype) | Arti nilai Insert, Update, Delete |
| [Dataset Digital Corpora](https://digitalcorpora.s3.amazonaws.com/corpora/scenarios/magnet/2022%20CTF%20-%20iOS%20Full%20File%20System.zip) | Sumber image |
| [Repo Tugas 2](https://github.com/tamamfb/DigitalForensics_Assignment2_iLEAPP) | Log iLEAPP awal dan temuan N-02 |
