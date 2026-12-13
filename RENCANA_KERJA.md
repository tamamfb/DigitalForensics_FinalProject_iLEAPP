# Rencana Kerja Final Project Kelompok 3

Parser riwayat perubahan `Photos.sqlite` dan `Syndication.photoslibrary` untuk iLEAPP

| | |
|---|---|
| Anggota | Tamam Fajar Briliansyah (5025231142), Dapunta Adyapaksi Ratyanasja (5025231187) |
| Disusun | 12 Desember 2026 |
| Versi iLEAPP yang dicek | `main` commit `2645969b4beec8e995984cd1ec3e767df4847a01` (12 Desember 2026) |
| Tenggat | Belum diketahui, tanyakan ke dosen (bagian 13) |

## Daftar isi

1. [Ringkasan](#1-ringkasan)
2. [Tugas dan hasil akhir](#2-tugas-dan-hasil-akhir)
3. [Analisis masalah](#3-analisis-masalah)
4. [Data yang akan diparse](#4-data-yang-akan-diparse)
5. [Spesifikasi PR A dan PR B: parser](#5-spesifikasi-pr-a-dan-pr-b-parser)
6. [Spesifikasi PR C: pesan log (opsional)](#6-spesifikasi-pr-c-pesan-log-opsional)
7. [Pembagian kerja](#7-pembagian-kerja)
8. [Persiapan](#8-persiapan-masing-masing)
9. [Langkah kerja](#9-langkah-kerja-masing-masing)
10. [Rincian khusus tiap modul](#10-rincian-khusus-tiap-modul)
11. [Pencocokan hasil](#11-pencocokan-hasil-masing-masing)
12. [Mengirim PR dan menyusun laporan](#12-mengirim-pr-dan-menyusun-laporan)
13. [Jadwal, pertanyaan ke dosen, dan risiko](#13-jadwal-pertanyaan-ke-dosen-dan-risiko)
14. [Daftar selesai](#14-daftar-selesai)
15. [Lampiran: skrip dan query](#15-lampiran-skrip-dan-query)

---

## 1. Ringkasan

Setiap orang membuat satu parser dan satu pull request ke `abrignoni/iLEAPP`, dari kode sampai pengujian:

| PR | Isi | Pemilik | Target baris |
|---|---|---|---|
| PR A | Parser ringkasan transaksi (Change History) | Tamam | 202 |
| PR B | Parser perubahan foto dan video (Asset Changes) | Dapunta | 154 |
| PR C (opsional) | Pesan log "Unsupported version" yang lebih jelas | Siapa pun yang selesai duluan | |

PR A dan PR B tidak saling bergantung. File, branch, data uji, dan query pembandingnya terpisah. Nama kolom serta target angkanya sudah ditetapkan di dokumen ini. Kalian baru bekerja bersama saat menyusun laporan akhir.

Aturan terpenting: **PR dikirim setelah hasil parser cocok dengan query SQL pembanding.** Setiap orang mencocokkan hasil parsernya sendiri.

## 2. Tugas dan hasil akhir

Instruksi dosen:

- Membuat atau memperbaiki parser di ALEAPP/iLEAPP
- Membuat pull request ke repository GitHub resmi
- Mengunggah laporan ke myITS Classroom

Baris kelompok 3 di spreadsheet:

| Kolom | Isi |
|---|---|
| Dataset | `2022 CTF - iOS Full File System.zip` (Digital Corpora) |
| Tools | iLEAPP |
| Failed Artifact | `Photos.sqlite` dan `Syndication.photoslibrary` |
| Problem | "Unsupported version ... iOS 15.0.2" |
| Note | Improve / add parser to iLEAPP repo |

Yang harus ada di akhir:

1. PR A dan PR B terkirim dan bisa dibuka lewat link.
2. PR C terkirim (kalau dikerjakan).
3. Laporan PDF terunggah di myITS Classroom, memuat link semua PR.
4. Bukti pengujian: log, screenshot, dan hasil pencocokan SQL.

## 3. Analisis masalah

### 3.1 Asal pesan "Unsupported version"

Pesan ini muncul 14 kali di log Tugas 2. iLEAPP memiliki modul Photos yang dibuat khusus untuk versi iOS tertentu. Setiap modul memeriksa versi iOS, lalu berhenti kalau versinya di luar jangkauan.

| Modul | Membaca iOS | Jumlah pesan |
|---|---|---|
| Ph017 (Gen AI Detected) | 18 sampai 27 | 2 |
| Ph032 (iCloud SPL Assets with Contributor) | 16 sampai 27 | 1 |
| Ph033 (Shared Photo Library Asset Records) | 16 sampai 27 | 1 |
| Ph094 (iOS 14 Ref) | 14 | 2 |
| Ph096 (iOS 16 Ref) | 16 | 2 |
| Ph097 (iOS 17 Ref) | 17 | 2 |
| Ph098 (iOS 18 Ref) | 18 | 2 |
| Ph126 (iOS 26 Ref) | 26 sampai 27 | 2 |
| **Total** | | **14** |

iPhone di dataset memakai iOS 15.0.2. Modul untuk iOS 15 (Ph095) berjalan dan menghasilkan 33 baris dari `Photos.sqlite`. README Tugas 2 (temuan N-02) juga mencatat pesan ini sebagai "Normal, bukan kegagalan".

### 3.2 Kenapa tidak mengubah batas versinya saja

Query di modul iOS 16, 17, 18, dan 26 ditulis untuk struktur database versi tersebut. Data iOS 15 sudah dibaca oleh Ph095. Memaksa modul lain membaca iOS 15 berisiko memberi label yang salah pada data dan tidak menambah bukti baru.

### 3.3 Kekurangan yang benar-benar ada

Database foto menyimpan riwayat perubahan di tabel `ATRANSACTION`, `ACHANGE`, dan `ATRANSACTIONSTRING`. Pada commit yang dicek, tidak ada modul Photos di iLEAPP yang membaca ketiganya. Tabel ini terisi di kedua database pada dataset kita.

iLEAPP sudah punya modul yang membaca jenis tabel yang sama untuk database Screen Time: `scripts/artifacts/screenTimeStore.py`. Artinya pendekatan ini sudah pernah diterima maintainer, dan modul itu bisa jadi acuan gaya kode.

### 3.4 Pertanyaan yang dijawab parser kita

- Kapan sebuah foto pertama kali masuk ke database, dan lewat komponen apa?
- Komponen atau aplikasi apa yang tercatat saat data foto diubah?
- Apakah riwayat masih menyimpan catatan penghapusan foto?

## 4. Data yang akan diparse

### 4.1 Lokasi di dalam image

| Nama di dokumen ini | Path |
|---|---|
| Main | `/private/var/mobile/Media/PhotoData/Photos.sqlite` |
| Syndication | `/private/var/mobile/Library/Photos/Libraries/Syndication.photoslibrary/database/Photos.sqlite` |

Setiap database punya file pendamping `-wal` dan `-shm`. **File `-wal` wajib ikut disalin.** Tanpa `-wal`, database Main hanya menampilkan 153 transaksi dan 632 perubahan, padahal yang benar 155 dan 638.

### 4.2 Tabel dan hubungannya

| Tabel | Satu baris berarti | Kolom yang dipakai |
|---|---|---|
| `ATRANSACTION` | Satu kali penyimpanan perubahan | `Z_PK`, `ZTIMESTAMP`, `ZBUNDLEIDTS`, `ZCONTEXTNAMETS`, `ZPROCESSIDTS` |
| `ACHANGE` | Satu objek yang berubah dalam transaksi itu | `Z_PK`, `ZTRANSACTIONID`, `ZCHANGETYPE`, `ZENTITY`, `ZENTITYPK`, `ZTOMBSTONE0` sampai `ZTOMBSTONE5` |
| `ATRANSACTIONSTRING` | Teks yang dirujuk transaksi | `Z_PK`, `ZNAME` |
| `Z_PRIMARYKEY` | Daftar jenis objek | `Z_ENT`, `Z_NAME` |
| `ZASSET` | Satu foto atau video | `Z_PK`, `ZFILENAME`, `ZDIRECTORY`, `ZUUID`, `ZADDEDDATE` |
| `ZADDITIONALASSETATTRIBUTES` | Data tambahan foto | `ZASSET`, `ZORIGINALFILENAME` |

```text
ACHANGE.ZTRANSACTIONID  -> ATRANSACTION.Z_PK
ACHANGE.ZENTITY         -> Z_PRIMARYKEY.Z_ENT
ACHANGE.ZENTITYPK       -> ZASSET.Z_PK   (hanya kalau Z_NAME = 'Asset')
ATRANSACTION.ZBUNDLEIDTS, ZCONTEXTNAMETS, ZPROCESSIDTS -> ATRANSACTIONSTRING.Z_PK
ZADDITIONALASSETATTRIBUTES.ZASSET -> ZASSET.Z_PK
```

### 4.3 Arti nilai

| Nilai | Arti | Sumber |
|---|---|---|
| `ZTIMESTAMP` | Detik sejak 1 Januari 2001 UTC. Tambahkan 978307200 untuk mendapat waktu Unix | Format tanggal Core Data |
| `ZCHANGETYPE` 0, 1, 2 | Insert, Update, Delete | `NSPersistentHistoryChangeType` dari Apple, juga dipakai `screenTimeStore.py` |
| `ZCOLUMNS` | Penanda kolom yang berubah | Formatnya belum kita pastikan, jadi **tidak ditampilkan** |
| `ZAUTHORTS` | Teks seperti `[0,0]` dan `[1,0]` | Artinya belum diketahui, jadi **tidak ditampilkan** |

### 4.4 Isi dataset kita

Angka berikut sudah dicek langsung di database pada 12 Desember 2026, dengan `-wal` ikut dibaca.

| Pemeriksaan | Main | Syndication |
|---|---|---|
| Transaksi (`ATRANSACTION`) | 155 | 47 |
| Perubahan (`ACHANGE`) | 638 | 124 |
| Insert | 168 | 68 |
| Update | 470 | 55 |
| Delete | 0 | 1 |
| Perubahan pada `Asset` | 154 (13 insert, 141 update) | 0 |
| Foto/video di `ZASSET` | 13 | 0 |
| Transaksi pertama (UTC) | 2022-01-06 22:41:36 | 2022-01-06 22:41:36 |
| Transaksi terakhir (UTC) | 2022-02-14 18:16:47 | 2022-02-14 16:49:47 |

Satu-satunya catatan Delete ada di Syndication dan mengenai `GlobalKeyValue` (pengaturan internal), bukan foto. **Dataset ini tidak punya catatan penghapusan foto.**

### 4.5 Isi kolom konteks

Semua transaksi dicatat oleh proses `assetsd`, layanan foto iOS. Kolom konteks (`ZCONTEXTNAMETS`) lebih informatif karena menyebut komponen yang terkait. Contoh dari database Main:

| Isi konteks (dipendekkan) | Jumlah transaksi |
|---|---|
| `PhotoKit changes: com.apple.mediaanalysisd-service` | 20 |
| `PhotoKit changes: com.apple.photoanalysisd` | 17 |
| `PhotoKit changes: com.apple.springboard (SpringBoard)` | 1 |
| `PhotoKit changes: com.apple.mediaanalysisd` | 1 |
| `-[PLImageWriter _processJob:] (Image)` | 11 |

Dari 155 transaksi Main, 39 berawalan `PhotoKit changes:` dan menyebut nama bundle.

Ke-13 foto dan video di dataset punya catatan Insert:

| Konteks saat Insert | Jumlah | Jenis file |
|---|---|---|
| `com.apple.springboard` | 1 | PNG |
| `PLImageWriter _processJob` | 11 | HEIC |
| `PLImageWriter _processVideoJob` | 1 | MOV |

Waktu Insert ke-13 file itu selisihnya paling banyak 0,24 detik dari `ZASSET.ZADDEDDATE`. Ini pemeriksaan silang yang kuat untuk laporan, karena `ZADDEDDATE` disimpan di tabel lain.

### 4.6 Batas kesimpulan

Hal ini harus ditulis di `notes` modul dan di laporan:

- Baris riwayat menunjukkan bahwa database menyimpan perubahan. Baris itu tidak membuktikan tindakan pengguna.
- Banyak Update berasal dari proses latar belakang, misalnya `photoanalysisd`.
- iOS dapat memangkas riwayat lama, jadi tidak adanya catatan Delete tidak membuktikan foto tidak pernah dihapus.
- Arti nama konteks tidak didokumentasikan Apple. Tampilkan apa adanya dan jangan menulis "foto ini screenshot" hanya karena konteksnya SpringBoard.
- Hasil diuji pada satu image, iOS 15.0.2. Versi lain belum terbukti.

## 5. Spesifikasi PR A dan PR B: parser

### 5.1 Perubahan dari rencana awal

Sebelumnya disepakati satu baris per perubahan, dengan target 638 dan 124 baris. **Rencana itu diganti.** Aturan iLEAPP (`.claude/rules/leapp-artifact-value.md`) menolak data yang tidak membantu pemeriksa, dan sebagian besar dari 638 baris adalah catatan internal seperti `PhotosHighlight` dan `GlobalKeyValue`.

Gantinya dua tabel: ringkasan semua transaksi, dan rincian khusus foto. Angka 638 dan 124 tetap dipakai untuk memeriksa total Insert + Update + Delete.

Kedua tabel dibuat sebagai dua modul terpisah supaya bisa dikerjakan dan dikirim sendiri-sendiri.

### 5.2 Identitas modul

| Hal | PR A (Tamam) | PR B (Dapunta) |
|---|---|---|
| File | `scripts/artifacts/photosChangeHistory.py` | `scripts/artifacts/photosAssetChanges.py` |
| Fungsi | `photosChangeHistory` | `photosAssetChanges` |
| Nama artefak | "Photos.sqlite - Change History" | "Photos.sqlite - Asset Changes" |
| Branch | `feat/photos-change-history` | `feat/photos-asset-changes` |
| Tes | `test_photos_change_history.py` | `test_photos_asset_changes.py` |
| Spesifikasi kolom | Bagian 5.3 | Bagian 5.4 |

Sama untuk keduanya:

- Kategori: `Photos.sqlite`
- `output_types`: `"standard"` (HTML, TSV, LAVA, timeline)
- Pola path:

```python
"paths": (
    '*/PhotoData/Photos.sqlite*',
    '*/mobile/Library/Photos/Libraries/Syndication.photoslibrary/database/Photos.sqlite*',
),
```

Kedua modul butuh fungsi kecil yang mirip, misalnya pencari database dan penentu `Library`. Tulis sendiri di modul masing-masing. **Jangan mengimpor dari modul anggota lain**, karena PR kalian bisa diterima di waktu yang berbeda.

### 5.3 Kolom PR A: Change History

Satu baris per transaksi.

| No | Kolom | Sumber |
|---|---|---|
| 1 | `Timestamp` (datetime) | `ATRANSACTION.ZTIMESTAMP` |
| 2 | `Library` | `Main` atau `Syndication`, dari path |
| 3 | `Transaction Row` | `ATRANSACTION.Z_PK` |
| 4 | `Client in Context Name` | Nama bundle setelah `PhotoKit changes:`, kosong kalau tidak ada |
| 5 | `Context Name (as stored)` | `ATRANSACTIONSTRING` lewat `ZCONTEXTNAMETS` |
| 6 | `Bundle ID` | lewat `ZBUNDLEIDTS` |
| 7 | `Process (as stored)` | lewat `ZPROCESSIDTS` |
| 8 | `Inserts` | Jumlah `ZCHANGETYPE = 0` |
| 9 | `Updates` | Jumlah `ZCHANGETYPE = 1` |
| 10 | `Deletes` | Jumlah `ZCHANGETYPE = 2` |
| 11 | `Entities` | Nama jenis objek, diurutkan, dipisah koma |

Target: **202 baris** (155 Main + 47 Syndication).

### 5.4 Kolom PR B: Asset Changes

Satu baris per perubahan yang jenis objeknya `Asset`.

| No | Kolom | Sumber |
|---|---|---|
| 1 | `Timestamp` (datetime) | Waktu transaksinya |
| 2 | `Library` | `Main` atau `Syndication` |
| 3 | `Change Type` | `Insert`, `Update`, `Delete`. Nilai lain ditampilkan apa adanya |
| 4 | `Asset Row ID` | `ACHANGE.ZENTITYPK` |
| 5 | `File Name` | `ZASSET.ZFILENAME` |
| 6 | `Directory` | `ZASSET.ZDIRECTORY` |
| 7 | `Original File Name` | `ZADDITIONALASSETATTRIBUTES.ZORIGINALFILENAME` |
| 8 | `Asset UUID` | `ZASSET.ZUUID` |
| 9 | `Client in Context Name` | Sama dengan kolom di 5.3 |
| 10 | `Context Name (as stored)` | Sama dengan kolom di 5.3 |
| 11 | `Transaction Row` | `ACHANGE.ZTRANSACTIONID` |
| 12 | `Change Row` | `ACHANGE.Z_PK` |
| 13 | `Tombstone Values (as stored)` | Gabungan `ZTOMBSTONE0` sampai `ZTOMBSTONE5` yang terisi |

Target: **154 baris** (154 Main + 0 Syndication).

Kalau foto sudah dihapus, barisnya tidak ada lagi di `ZASSET`. Kolom nama file akan kosong, dan nilai tombstone bisa jadi satu-satunya keterangan yang tersisa. Kolom tombstone akan kosong di dataset kita, jadi fitur ini hanya bisa diuji dengan database buatan. Tulis batas itu di `notes`.

### 5.5 Aturan perilaku

| Keadaan | Yang harus dilakukan |
|---|---|
| Tabel riwayat tidak ada | Lewati database itu, tidak error |
| Tabel ada tetapi kosong | Tidak menghasilkan baris, tidak error |
| Hanya salah satu database ditemukan | Proses yang ada |
| Kolom tidak ada di versi iOS lain | Kosongkan lewat `null_absent_columns` |
| Jenis objek tidak dikenal | Tampilkan `entity <nomor>` |
| Nilai tombstone berupa biner | Tampilkan sebagai heksadesimal |
| Teks rujukan kosong | Tampilkan kosong |

Keputusan teknis:

- **Cek keberadaan tabel, bukan versi iOS.** Dengan begitu modul tidak membuat masalah "Unsupported version" yang baru.
- Tentukan `Library` dari `context.get_relative_path(path)`, bukan dari path lengkap. Path lengkap memuat nama folder di komputer pemeriksa.
- Proses hanya file bernama persis `Photos.sqlite`, karena pola path juga menangkap `-wal` dan `-shm`.
- Urutkan hasil berdasarkan waktu, library, lalu nomor baris.
- Elemen ketiga yang dikembalikan fungsi adalah path database, dipisah baris baru.

### 5.6 Fungsi bantu yang sudah tersedia

Semuanya ada di `scripts/ilapfuncs.py`. Jangan menulis ulang.

| Fungsi | Kegunaan |
|---|---|
| `artifact_processor` | Dekorator wajib untuk setiap artefak |
| `does_table_exist_in_db(path, tabel)` | Mengecek tabel |
| `null_absent_columns(path, query)` | Mengganti kolom yang tidak ada dengan NULL |
| `get_sqlite_db_records(path, query)` | Menjalankan query secara read-only |
| `convert_cocoa_core_data_ts_to_utc(nilai)` | Mengubah waktu Core Data ke UTC |

Contoh pola yang perlu dibaca di `screenTimeStore.py`: `_rows`, `_history`, `screenTimeStoreChanges`, dan `screenTimeStoreDeletedRows`.

### 5.7 Di luar cakupan

- `ZSCENECLASSIFICATION` (hasil pengenalan isi foto): labelnya berupa kode angka tanpa sumber arti.
- `ZCOLUMNS` dan `ZAUTHORTS`: artinya belum terbukti.
- `ZCREATORBUNDLEID`: bagian kelompok 2.
- File inti iLEAPP seperti `ilapfuncs.py`: aturan repo meminta perubahan ini lewat issue dan dipisah dari PR artefak.

## 6. Spesifikasi PR C: pesan log (opsional)

Dikerjakan oleh siapa pun yang selesai duluan, setelah PR utamanya terkirim. PR A, PR B, dan laporan tetap lengkap tanpa PR ini.

### 6.1 Tujuan

Pesan lama terbaca seperti kegagalan:

```text
Unsupported version for PhotoData-Photos.sqlite for iOS 15.0.2
```

Pesan baru menjelaskan modul apa, jangkauannya, dan apa yang terjadi:

```text
Ph096.1 reads iOS 16 only. This extraction is iOS 15.0.2, so PhotoData-Photos.sqlite was not queried by this artifact.
```

### 6.2 File yang diubah

Branch: `fix/photos-version-message`, dibuat dari `upstream/main` supaya tidak tercampur dengan PR utama:

```powershell
git -C $REPO switch -c fix/photos-version-message upstream/main
```

```powershell
$CABANG = "fix/photos-version-message"
```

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

Kebanyakan fungsi menulis pesan di dua tempat: pemeriksaan di awal dan baris cadangan di akhir. Ubah keduanya supaya konsisten. Tiga fungsi untuk library GenerativePlayground tidak muncul di log kita karena filenya tidak ada, tetapi pesannya tetap diubah.

### 6.3 Batas perubahan

- Ubah hanya teks pesan dan `last_update_date` artefak terkait.
- **Jangan mengubah syarat versi, query, atau kolom.**
- Jangan menyentuh `Ph050AssetIntResouData.py`. Teks pesannya dikunci oleh `test_ph050_syndication_diagnostics.py`.
- Jangan mengubah modul Photos lain yang tidak ada di tabel 6.2.

PR sejenis pernah diterima: [abrignoni/iLEAPP#2371](https://github.com/abrignoni/iLEAPP/pull/2371). Pelajari ukuran dan gaya deskripsinya.

### 6.4 Tes dan bukti

Buat `admin/test/scripts/test_photos_version_messages.py`, meniru `test_ph050_syndication_diagnostics.py`. Tes minimal untuk setiap fungsi: versi di luar jangkauan menghasilkan pesan baru, hasilnya kosong, dan database tidak dibaca.

Simpan sebagai `$FP\pesan.ilprofile`:

```json
{"leapp": "ileapp", "format_version": 1, "plugins": ["Ph017_1GenAIDetectedPhDaPsql", "Ph017_2GenAIDetectedSyndPL", "Ph032iCloudSPLAssetswithContributorPhDaPsql", "Ph033iCldSPLAssetsfromothercontribPhDaPsql", "Ph094_1iOS14RefforAssetAnalysisPhDaPsql", "Ph094_2iOS14RefforAssetAnalysisSyndPL", "Ph095_1iOS15RefforAssetAnalysisPhDaPsql", "Ph095_2iOS15RefforAssetAnalysisSyndPL", "Ph096_1iOS16RefforAssetAnalysisPhDaPsql", "Ph096_2iOS16RefforAssetAnalysisSyndPL", "Ph097_1iOS17RefforAssetAnalysisPhDaPsql", "Ph097_2iOS17RefforAssetAnalysisSyndPL", "Ph098_1iOS18RefforAssetAnalysisPhDaPsql", "Ph098_2iOS18RefforAssetAnalysisSyndPL", "Ph126_1iOS26RefforAssetAnalysisPhDaPsql", "Ph126_2iOS26RefforAssetAnalysisSyndPL"]}
```

Jalankan sebelum mengubah kode:

```powershell
New-Item -ItemType Directory -Force "$FP\output"
```

```powershell
& $PY ileapp.py -t zip -i $ZIP -o "$FP\output" -m "$FP\pesan.ilprofile" --custom_output_folder pesan_sebelum | Tee-Object "$FP\output\pesan_sebelum.log"
```

Jalankan lagi setelah kode diubah:

```powershell
& $PY ileapp.py -t zip -i $ZIP -o "$FP\output" -m "$FP\pesan.ilprofile" --custom_output_folder pesan_sesudah | Tee-Object "$FP\output\pesan_sesudah.log"
```

Hitung pesan lama:

```powershell
(Select-String -Path "$FP\output\pesan_sebelum.log" -Pattern "Unsupported version").Count
```

| Pemeriksaan | Sebelum | Sesudah |
|---|---|---|
| Pesan "Unsupported version" | 14 | 0 |
| Pesan baru | 0 | 14 |
| Baris Ph095.1 | 33 | 33 |

## 7. Pembagian kerja

### 7.1 Siapa mengerjakan apa

| Pekerjaan | Tamam (PR A) | Dapunta (PR B) |
|---|---|---|
| Persiapan laptop dan cek hash | Sendiri | Sendiri |
| Kode parser | Change History | Asset Changes |
| Tes otomatis dan data uji | Modul sendiri | Modul sendiri |
| Salin database dan query pembanding | `transaksi.sql` | `aset.sql` |
| Pencocokan hasil | Modul sendiri | Modul sendiri |
| Kirim PR dan menanggapi reviewer | PR A | PR B |
| Screenshot dan catatan untuk laporan | Modul sendiri | Modul sendiri |
| Laporan akhir | Bersama | Bersama |

Pembagian modulnya bisa ditukar. Tentukan sebelum mulai.

### 7.2 Kenapa tidak saling menunggu

| Hal yang biasanya membuat menunggu | Cara menghindarinya |
|---|---|
| Nama kolom belum disepakati | Sudah ditetapkan di 5.3 dan 5.4 |
| Mengubah file yang sama | Modul, tes, dan data uji berbeda file |
| Butuh fungsi dari modul lain | Setiap modul berdiri sendiri |
| Menunggu hasil untuk dicocokkan | Query pembanding sudah tersedia di lampiran 15.5 |
| Menunggu angka yang benar | Target sudah dicatat di 4.4 dan 10 |
| Menunggu PR lain diterima | Tidak ada PR yang memakai kode PR lain |

Satu-satunya hal yang dilakukan bersama sebelum laporan adalah menanyakan topik ke dosen (bagian 13.2).

### 7.3 Menjaga pencocokan tetap independen

Query di lampiran 15.5 dibuat sebelum parser ada. Supaya bisa menangkap kesalahan, jangan menyalinnya ke dalam parser. Tulis query parser dari spesifikasi kolom, lalu bandingkan hasilnya. Kalau parser dan pembandingnya memakai query yang sama, kesalahan yang sama tidak akan terlihat.

## 8. Persiapan (masing-masing)

Semua perintah ditulis untuk PowerShell. Ganti path `$FP` sesuai laptop masing-masing. Variabel hilang kalau jendela PowerShell ditutup, jadi jalankan lagi blok ini setiap membuka jendela baru.

```powershell
$FP = "D:\ITS\S1\Semester 7\Foren\Final Project"
$ZIP = "$FP\2022 CTF - iOS Full File System\Jess_CTF_iPhone8\fb028ddefa8af7df5b12d3e729f075d150637a31_files_full.zip"
$REPO = "$FP\iLEAPP-dev"
$PY = "$REPO\.venv\Scripts\python.exe"
$env:PYTHONUTF8 = "1"
```

### 8.1 Cek dataset

```powershell
Get-FileHash -Algorithm SHA256 -Path $ZIP
```

Hasilnya harus sama dengan nilai yang tercatat di Tugas 2 dan laporan GrayKey:

```text
a6d180aff36c9b37ec9a3819f3d98af46efc9c47b36a8a7b58cde791049b38c2
```

Simpan screenshot. Kalau nilainya berbeda, berhenti dan unduh ulang dataset.

### 8.2 Fork dan clone

```powershell
gh auth login
```

```powershell
gh repo fork abrignoni/iLEAPP --clone=false
```

Ganti `USERNAME` dengan akun GitHub masing-masing:

```powershell
git clone --filter=blob:none https://github.com/USERNAME/iLEAPP.git $REPO
```

```powershell
git -C $REPO remote add upstream https://github.com/abrignoni/iLEAPP.git
```

```powershell
git -C $REPO fetch upstream
```

Clone baru ini terpisah dari `Tugas 2\iLEAPP`. Jangan mengubah clone Tugas 2 karena laporannya mengacu pada versi tersebut.

### 8.3 Environment Python

Environment Tugas 2 tidak bisa dipakai. iLEAPP terbaru membutuhkan paket tambahan (`heicreader`) dan akan berhenti dengan `ModuleNotFoundError`.

```powershell
uv venv --python 3.12 "$REPO\.venv"
```

Lanjutkan dari dalam folder repo, karena `requirements.txt` merujuk file di folder `whl_files`:

```powershell
Set-Location $REPO
```

```powershell
uv pip install --python $PY -r requirements.txt pylint
```

```powershell
& $PY ileapp.py --version
```

### 8.4 Variabel dan branch masing-masing

Jalankan blok milik sendiri. Semua perintah di bagian 9 sampai 12 memakai variabel ini, jadi jalankan lagi bersama blok di awal bagian 8 setiap membuka jendela PowerShell baru.

Tamam:

```powershell
$MODUL = "photosChangeHistory"
$CABANG = "feat/photos-change-history"
$TES = "test_photos_change_history.py"
$ARTEFAK = "Photos.sqlite - Change History"
$SQL = "transaksi"
```

Dapunta:

```powershell
$MODUL = "photosAssetChanges"
$CABANG = "feat/photos-asset-changes"
$TES = "test_photos_asset_changes.py"
$ARTEFAK = "Photos.sqlite - Asset Changes"
$SQL = "aset"
```

Lalu buat branch (cukup sekali):

```powershell
git -C $REPO switch -c $CABANG upstream/main
```

### 8.5 Pastikan topik masih kosong

Repo ini menerima perubahan hampir setiap hari. Cek lagi di hari pertama dan sebelum mengirim PR.

```powershell
git -C $REPO grep -l "ATRANSACTION" upstream/main -- scripts/artifacts
```

Hasil pada 12 Desember 2026 hanya `screenTimeStore.py`. Kalau ada modul Photos baru di daftar itu, baca dulu isinya sebelum melanjutkan.

```powershell
gh pr list --repo abrignoni/iLEAPP --state open --search "Photos"
```

### 8.6 Aturan menangani barang bukti

- ZIP dataset hanya dibaca. Jangan diubah, dipindah isinya, atau dibuka dengan aplikasi yang menulis.
- Buka database dari salinan, jangan dari sumber.
- Folder `db` dan `output` berisi data bukti. Jangan di-commit ke repo.
- Deskripsi PR, komentar kode, dan commit hanya memuat jumlah dan bentuk data. Jangan menulis nama file foto, nama orang, atau isi pesan.

### 8.7 Aturan perubahan spesifikasi

Nama kolom di 5.3 dan 5.4 sudah final, jadi kalian tidak perlu rapat untuk mulai. Kalau pemilik modul perlu mengubah kolomnya, cukup ubah dokumen ini dan query pembandingnya. Modul anggota lain tidak terpengaruh.

## 9. Langkah kerja (masing-masing)

Tamam dan Dapunta menjalankan langkah yang sama untuk modul masing-masing, kapan saja. Hal yang berbeda ada di bagian 10.

### 9.1 Pelajari acuan

- [ ] Baca `admin/docs/artifact_info_block.md`
- [ ] Baca `.claude/rules/leapp-standing-rules.md`, `leapp-claims.md`, dan `leapp-artifact-value.md`
- [ ] Baca `scripts/artifacts/screenTimeStore.py`
- [ ] Buka report Tugas 2 dan lihat bagian Screen Time Store sebagai contoh tampilan

### 9.2 Siapkan data pembanding

Simpan lampiran 15.1, 15.2, dan 15.3 di folder `$FP\alat`. Simpan juga query milik sendiri dari lampiran 15.5: `transaksi.sql` untuk Tamam, `aset.sql` untuk Dapunta.

```powershell
New-Item -ItemType Directory -Force "$FP\alat", "$FP\output"
```

```powershell
& $PY -I "$FP\alat\ambil_db.py" $ZIP "$FP\db"
```

Ukuran yang benar:

| File | Main | Syndication |
|---|---|---|
| `Photos.sqlite` | 1.970.176 byte | 1.773.568 byte |
| `Photos.sqlite-wal` | 94.792 byte | 0 byte |
| `Photos.sqlite-shm` | 32.768 byte | 32.768 byte |

```powershell
& $PY -I "$FP\alat\ekspor_sql.py" "$FP\db\main\Photos.sqlite" "$FP\alat\$SQL.sql" "$FP\db\main_$SQL.tsv"
```

```powershell
& $PY -I "$FP\alat\ekspor_sql.py" "$FP\db\syndication\Photos.sqlite" "$FP\alat\$SQL.sql" "$FP\db\syndication_$SQL.tsv"
```

Buka salinan database dengan DB Browser for SQLite untuk melihat strukturnya. Jangan menekan **Write Changes**.

### 9.3 Tulis modul

- [ ] Buat blok `__artifacts_v2__`
- [ ] Tulis pencari database dan penentu `Library`
- [ ] Tulis pembaca teks rujukan dan jenis objek
- [ ] Tulis fungsi artefak sesuai spesifikasi kolom
- [ ] Tulis `description` satu baris dan `notes` yang memuat batas di bagian 4.6

### 9.4 Jalankan pada dataset

Buat profil yang hanya memuat modul sendiri, supaya prosesnya singkat:

```powershell
"{`"leapp`": `"ileapp`", `"format_version`": 1, `"plugins`": [`"$MODUL`"]}" | Set-Content -Encoding ascii "$FP\$MODUL.ilprofile"
```

```powershell
$RUN = "$($MODUL)_01"
```

```powershell
& $PY ileapp.py -t zip -i $ZIP -o "$FP\output" -m "$FP\$MODUL.ilprofile" --custom_output_folder $RUN
```

Ganti angka di `$RUN` setiap kali menjalankan ulang (`_02`, `_03`). Periksa:

- [ ] Log tidak memuat `Traceback` atau `Error`
- [ ] Jumlah baris sesuai target di bagian 10
- [ ] Waktu pertama dan terakhir masuk akal dan dalam UTC

### 9.5 Periksa kualitas kolom

```powershell
& $PY admin/scripts/check_artifact_output.py "$FP\output\$RUN"
```

Alat ini melaporkan kolom kosong atau kolom yang nilainya sama di semua baris. Temuan yang bisa diperkirakan ada di bagian 10. Perbaiki atau jelaskan setiap temuan di `notes`.

### 9.6 Tulis tes otomatis

Simpan sebagai `admin/test/scripts/` ditambah nama di `$TES`. Pakai database SQLite kecil buatan sendiri. Daftar kasusnya ada di bagian 10.

```powershell
& $PY -m unittest discover -s admin/test/scripts -p $TES
```

### 9.7 Buat data uji untuk PR

Dataset kita gambar riset publik, jadi potongan databasenya boleh disertakan. Batas ukuran per ZIP untuk langsung di-commit adalah 10 MB.

```powershell
& $PY admin/test/scripts/make_test_data.py $MODUL --case jess_ios15 --input $ZIP
```

Buka `testdata.<nama modul>.json` di `admin/test/cases`, lalu isi `description`, `maker`, `os_name` (`iOS`), dan `os_version` (`15.0.2`).

```powershell
$env:TZ = "UTC"
```

```powershell
& $PY admin/test/scripts/test_module.py $MODUL -a all -c all
```

```powershell
& $PY admin/test/scripts/run_test_cases.py --module $MODUL
```

Periksa isi ZIP uji. Isinya seharusnya hanya dua `Photos.sqlite` beserta file pendampingnya.

### 9.8 Isi `sample_data`

iLEAPP sudah memakai nama `jess_ios15` untuk image iPhone 8, iOS 15.0.2, yang diambil 14 Februari 2022. Ciri-cirinya sama dengan dataset kita.

```python
"sample_data": {
    "jess_ios15": "iOS 15.0.2 | 202 rows",
}
```

Contoh itu untuk Change History. Asset Changes memakai `154 rows`. Tulis angka dari hasil run akhir, bukan dari dokumen ini.

### 9.9 Lanjut ke pencocokan dan PR

Cocokkan hasil (bagian 11), jalankan pemeriksaan (12.1), lalu kirim PR (12.3). Semuanya bisa dilakukan tanpa menunggu anggota lain.

## 10. Rincian khusus tiap modul

### 10.1 Tamam: Change History

Acuan paling dekat di `screenTimeStore.py`: `_history` dan `screenTimeStoreChanges`.

Target:

| Pemeriksaan | Main | Syndication | Total |
|---|---|---|---|
| Baris | 155 | 47 | 202 |
| Total `Inserts` | 168 | 68 | 236 |
| Total `Updates` | 470 | 55 | 525 |
| Total `Deletes` | 0 | 1 | 1 |
| Baris dengan `Client in Context Name` | 39 | 0 | 39 |

Query pemeriksaan di lampiran 15.4: C1, C2, C3, C4, C6, C8.

Temuan `check_artifact_output.py` yang bisa diperkirakan: `Bundle ID` selalu `com.apple.assetsd` dan `Process` selalu `assetsd`.

Kasus tes minimal:

- [ ] Insert, Update, dan Delete dihitung benar
- [ ] Transaksi tanpa perubahan tampil dengan jumlah 0
- [ ] Jenis objek tidak dikenal tampil sebagai `entity <nomor>`
- [ ] Konteks dengan dan tanpa `PhotoKit changes:`
- [ ] Teks rujukan kosong tampil kosong
- [ ] Tabel riwayat tidak ada atau kosong: hasil kosong tanpa error
- [ ] Main dan Syndication diberi label benar

### 10.2 Dapunta: Asset Changes

Acuan paling dekat di `screenTimeStore.py`: `screenTimeStoreDeletedRows` dan `_stored`.

Target:

| Pemeriksaan | Main | Syndication | Total |
|---|---|---|---|
| Baris | 154 | 0 | 154 |
| `Insert` | 13 | 0 | 13 |
| `Update` | 141 | 0 | 141 |
| `Delete` | 0 | 0 | 0 |
| Foto/video berbeda | 13 | 0 | 13 |

Query pemeriksaan di lampiran 15.4: C3, C5, C6, C7. Hasil C7 (13 baris, selisih maksimal 0,24 detik dari `ZADDEDDATE`) adalah bukti silang terkuat untuk laporan.

Temuan `check_artifact_output.py` yang bisa diperkirakan: `Library` selalu `Main`, dan `Tombstone Values` selalu kosong karena tidak ada foto terhapus di riwayat.

Kasus tes minimal:

- [ ] Insert, Update, dan Delete diberi label benar
- [ ] Hanya objek `Asset` yang muncul
- [ ] Delete dengan foto yang sudah tidak ada di `ZASSET` tetap muncul
- [ ] Tombstone teks, angka, dan biner tampil benar
- [ ] Satu foto dengan banyak perubahan tidak menggandakan baris lain
- [ ] Tabel riwayat tidak ada atau kosong: hasil kosong tanpa error
- [ ] Main dan Syndication diberi label benar

## 11. Pencocokan hasil (masing-masing)

Setiap orang menjalankan ini untuk modulnya sendiri, memakai data pembanding dari langkah 9.2.

```powershell
$TSV = "$FP\output\$RUN\_TSV Exports\$ARTEFAK.tsv"
```

```powershell
& $PY -I "$FP\alat\bandingkan.py" $TSV "$FP\db\main_$SQL.tsv" Main
```

```powershell
& $PY -I "$FP\alat\bandingkan.py" $TSV "$FP\db\syndication_$SQL.tsv" Syndication
```

Hasil yang diterima: `Hanya di iLEAPP: 0 | Hanya di SQL: 0` untuk keduanya.

Kolom yang belum ada di query lampiran, misalnya `Entities` atau `Asset UUID`, tambahkan sendiri dengan nama kolom persis sama. Kolom yang tidak ikut dibandingkan harus diperiksa manual.

Kalau ada selisih:

| Gejala | Kemungkinan sebab |
|---|---|
| Change History Main hanya 153 baris | File `-wal` tidak ikut. Asset Changes tetap 154 baris tanpa `-wal`, jadi Dapunta harus memastikan `-wal` ikut lewat tabel ukuran di 9.2 |
| Waktu selisih tepat 1 detik | Perbedaan pembulatan. Bandingkan nilai `ZTIMESTAMP` aslinya |
| Waktu selisih 7 jam | Salah satu sisi memakai WIB |
| Waktu selisih 31 tahun | Selisih epoch 978307200 belum ditambahkan |
| Jumlah baris lebih banyak | JOIN menggandakan baris |
| Kolom tidak ditemukan | Nama kolom berbeda dari spesifikasi |

Cari penyebabnya di database, lalu perbaiki pihak yang salah. Jangan menyamakan angka tanpa tahu sebabnya. Catat setiap selisih dan perbaikannya untuk bab validasi di laporan.

Selain skrip, periksa manual 5 baris yang dipilih acak. Tamam menyertakan minimal satu transaksi Syndication. Dapunta menyertakan satu Insert foto dan satu Insert video.

## 12. Mengirim PR dan menyusun laporan

### 12.1 Pemeriksaan sebelum commit

Jalankan dari folder repo:

```powershell
& $PY admin/scripts/check_claim_language.py
```

```powershell
& $PY admin/scripts/check_artifact_descriptions.py
```

```powershell
& $PY admin/scripts/check_artifact_paths.py
```

```powershell
& $PY admin/scripts/check_source_path.py
```

```powershell
& $PY admin/scripts/check_source_file_column.py
```

```powershell
& $PY admin/scripts/check_report_local_paths.py
```

```powershell
& $PY admin/scripts/check_new_categories.py
```

Lint untuk PR A dan PR B:

```powershell
& $PY -m pylint --disable=C,R "scripts/artifacts/$MODUL.py" "admin/test/scripts/$TES"
```

Untuk PR C pakai `lint_changed.py`, supaya peringatan lama di file besar tidak ikut dihitung. Commit dulu perubahannya, lalu:

```powershell
$BASE = git merge-base upstream/main HEAD
```

```powershell
$FILES = git diff --name-only $BASE HEAD -- "*.py"
```

```powershell
& $PY admin/scripts/lint_changed.py --base-ref $BASE $FILES
```

Seluruh tes repo:

```powershell
& $PY -m unittest discover -s admin/test/scripts -p "test_*.py"
```

Kalau ada tes yang gagal, cek apakah tes itu juga gagal di `upstream/main` tanpa perubahan kita. Catat hasilnya.

Di laptop Windows Tamam (12 Desember 2026), kode asli tanpa perubahan kita sudah menghasilkan 151 failures dan 262 errors, kebanyakan karena file yang masih terkunci. `check_vendored.py` juga gagal karena Git mengubah akhir baris file. Yang penting, jangan ada kegagalan baru dari modul sendiri.

Terakhir, jalankan iLEAPP satu kali tanpa `-m`. Nama artefak yang bentrok hanya ketahuan saat semua modul dimuat.

### 12.2 Commit

Commit hanya file yang disebut, jangan memakai `git add -A`.

| PR | File |
|---|---|
| PR A dan PR B | Modul sendiri, tesnya, `testdata.<nama modul>.json`, ZIP uji, snapshot hasil |
| PR C | 8 modul Photos dan 1 tes |

Contoh pesan commit:

```text
Add Photos.sqlite change history
```

```text
Add Photos.sqlite asset changes
```

```text
Photos version messages: name the artifact and the iOS versions it reads
```

Jangan menambahkan Claude sebagai kontributor: tidak di kolom `author`, `maker`, baris `Co-Authored-By` di commit, maupun deskripsi PR. Bantuan AI dicatat di `README.md` folder Final Project dan di laporan. Cek juga aturan dosen tentang hal ini.

### 12.3 Kirim PR

Perbarui dari `upstream` terlebih dahulu:

```powershell
git fetch upstream
```

```powershell
git rebase upstream/main
```

Jalankan ulang tes, lalu kirim:

```powershell
git push -u origin $CABANG
```

```powershell
gh pr create --repo abrignoni/iLEAPP --base main --web
```

Isi deskripsi mengikuti template PR repo. Ini draf bagian yang berbeda untuk tiap PR, dalam bahasa Inggris. Sesuaikan angkanya dengan run akhir.

PR A:

```markdown
## What this changes

Adds Photos.sqlite - Change History, one row per Core Data persistent history transaction
(ATRANSACTION) in the main photo library and Syndication.photoslibrary, with insert, update
and delete counts. No Photos artifact reads these tables today.

## Anything reviewers should know

- Run on jess_ios15 (iOS 15.0.2): 202 rows, equal to an independent SQL query on copies
  read with their -wal files.
- The author string is not reported because its meaning is not established.
- A separate PR adds the per-asset change rows. Neither PR depends on the other.
```

PR B:

```markdown
## What this changes

Adds Photos.sqlite - Asset Changes, one row per Core Data persistent history change (ACHANGE)
of the Asset entity in the main photo library and Syndication.photoslibrary, joined to ZASSET.
No Photos artifact reads these tables today.

## Anything reviewers should know

- Run on jess_ios15 (iOS 15.0.2): 154 rows, equal to an independent SQL query on copies
  read with their -wal files.
- The image holds no Asset deletes, so delete rows and tombstone values are covered by a
  synthetic test only.
- ZCOLUMNS is not decoded because its format is not established.
- A separate PR adds the transaction summary. Neither PR depends on the other.
```

Kalau PR anggota lain sudah diterima lebih dulu, hapus kalimat "No Photos artifact reads these tables today" karena sudah tidak benar.

Template PR juga punya empat butir centang untuk artefak baru. Centang hanya yang benar-benar sudah dilakukan. Template asli punya penjelasan lebih panjang di tiap butir, jadi pakai template yang muncul di GitHub.

PR C:

```markdown
## What this changes

Eight Photos modules log "Unsupported version" when an extraction runs an iOS version they
were not written for. The messages now name the artifact, the iOS versions it reads and the
version found. Version checks, queries and output are unchanged.
```

### 12.4 Setelah PR terkirim

- [ ] Simpan screenshot halaman PR dan hasil pemeriksaan otomatis
- [ ] Balas komentar reviewer dengan sopan, dalam bahasa Inggris
- [ ] Kalau ada permintaan perubahan, perbaiki di branch yang sama lalu push
- [ ] Kalau output parser berubah, ulangi pencocokan di bagian 11
- [ ] Jangan menutup atau membuat ulang PR hanya karena belum dibalas

### 12.5 Kontribusi tambahan yang mungkin

Dokumen `admin/docs/testing/public_corpus_images.md` mencatat `jess_ios15` sebagai image yang tidak tersedia untuk umum. Dataset kita dari Digital Corpora cocok dengan ciri-cirinya. Dokumen itu menyebut informasi semacam ini berguna, jadi sampaikan link unduhannya di deskripsi PR A. Tulis sebagai "appears to be the same image", karena kita tidak bisa mencocokkan hash dengan salinan milik mereka.

### 12.6 Susunan laporan (bersama)

Laporan Tugas 1 ditulis dalam bahasa Inggris, jadi pakai bahasa yang sama kecuali dosen meminta lain. Bagian ini dimulai setelah kedua PR terkirim.

| Bab | Isi | Bahan dari |
|---|---|---|
| 1. Introduction | Tugas, dataset, artefak yang dipilih | Bagian 2 |
| 2. Evidence and Environment | Hash, perangkat, versi iLEAPP, commit, Python | Berdua |
| 3. Problem Analysis | Asal 14 pesan, kenapa batas versi tidak diubah, data yang belum dibaca | Bagian 3 |
| 4. Parser 1: Change History | Desain, implementasi, hasil, validasi | Tamam |
| 5. Parser 2: Asset Changes | Desain, implementasi, hasil, validasi | Dapunta |
| 6. Combined Findings | Alur satu foto dari kedua tabel lewat `Transaction Row` | Berdua |
| 7. Limitations | Bagian 4.6 | Berdua |
| 8. Pull Requests | Link, status, tanggapan reviewer | Berdua |
| 9. Contribution and Conclusion | Peran masing-masing dan kesimpulan | Berdua |

Bab 4 dan 5 memakai susunan yang sama supaya mudah digabung. Kalau PR C dikerjakan, tambahkan satu bab pendek setelah bab 5.

Screenshot yang dikumpulkan masing-masing selama pengerjaan:

| Kode | Isi |
|---|---|
| A-01, B-01 | Hash dataset |
| A-02, B-02 | Versi dan commit iLEAPP |
| A-03, B-03 | Tabel sumber di DB Browser |
| A-04, B-04 | Halaman artefak di report |
| A-05, B-05 | Hasil query pemeriksaan |
| A-06, B-06 | Hasil `bandingkan.py` |
| A-07, B-07 | Tes otomatis lulus |
| A-08, B-08 | Halaman PR |

Awalan A milik Tamam, B milik Dapunta. Bukti log "sebelum" untuk bab 3 sudah ada di Tugas 2, yaitu `SS/SS_16.png`.

## 13. Jadwal, pertanyaan ke dosen, dan risiko

### 13.1 Jadwal

Ini perkiraan untuk 8 hari kerja. Geser setelah tenggat diketahui. Di hari 1 sampai 6, setiap orang boleh lebih cepat atau lebih lambat tanpa menghambat yang lain.

| Hari | Tamam | Dapunta |
|---|---|---|
| 1 | Persiapan, data pembanding | Persiapan, data pembanding |
| 2 sampai 3 | Parser Change History | Parser Asset Changes |
| 4 | Tes otomatis dan data uji | Tes otomatis dan data uji |
| 5 | Pencocokan dan perbaikan | Pencocokan dan perbaikan |
| 6 | Kirim PR A | Kirim PR B |
| 7 sampai 8 | Laporan bersama | Laporan bersama |

Kirim PR minimal beberapa hari sebelum tenggat supaya ada waktu menanggapi reviewer.

### 13.2 Pertanyaan ke dosen

1. Kapan tenggat PR dan laporan?
2. Apakah PR harus sudah di-merge, atau cukup terkirim?
3. Apakah dua PR (satu per orang) sesuai, atau harus satu per kelompok?
4. Pesan "Unsupported version" ternyata berasal dari modul untuk versi iOS lain. Apakah boleh mengusulkan parser riwayat perubahan untuk artefak yang sama?
5. Apakah ada format atau bahasa laporan yang diwajibkan?
6. Bagaimana aturan penggunaan bantuan AI?

Pertanyaan 3 dan 4 sebaiknya dijawab sebelum mulai menulis kode. Kalau topiknya ditolak, PR C menjadi hasil utama dan pembagian kerja perlu disusun ulang.

### 13.3 Risiko

| Risiko | Tindakan |
|---|---|
| Orang lain lebih dulu membuat parser yang sama | Cek 8.5. Bandingkan dengan spesifikasi kita, lalu ajukan kekurangannya sebagai perbaikan |
| PR belum di-review sampai tenggat | Laporan memuat link, status, dan bukti tes |
| Reviewer meminta kedua modul digabung | Pindahkan fungsi salah satu ke modul yang lain lewat satu PR. Dilakukan hanya kalau diminta |
| Salah satu PR ditolak | Catat alasannya di laporan. PR yang lain tidak terpengaruh |
| Tidak ada foto terhapus untuk diuji | Pakai database buatan dan tulis batasnya |
| Tes gagal di Windows tetapi bukan karena kita | Bandingkan dengan `upstream/main` dan hasil pemeriksaan otomatis di GitHub |
| Salah satu berhalangan | Pekerjaan di-push ke fork setiap hari, dan modul yang lain tetap bisa selesai |

### 13.4 Cara berkomunikasi

- Kirim kabar singkat saat PR terkirim atau saat ada hambatan.
- Push branch ke fork masing-masing setiap selesai bekerja.
- Saling membaca PR boleh dan berguna, tetapi tidak wajib sebelum mengirim.
- Simpan screenshot dan catatan selisih sejak awal, supaya laporan tinggal disusun.

## 14. Daftar selesai

### PR A dan PR B (dicentang pemilik masing-masing)

| Syarat | PR A | PR B |
|---|---|---|
| Jumlah baris sesuai target | 202 | 154 |
| Pencocokan Main dan Syndication selisih 0 | [x] | [ ] |
| Temuan `check_artifact_output.py` diperbaiki atau dijelaskan | [x] | [ ] |
| Tes otomatis lulus | [x] | [ ] |
| Data uji dan snapshot disertakan | [x] | [ ] |
| Run lengkap tanpa profil berhasil | [x] | [ ] |
| `notes` memuat batas kesimpulan | [x] | [ ] |
| PR terkirim | [x] [#3111](https://github.com/abrignoni/iLEAPP/pull/3111) | [ ] |

### PR C (kalau dikerjakan)

- [ ] 33 pesan di 8 file diubah
- [ ] Syarat versi dan query tidak berubah
- [ ] 14 pesan lama menjadi 0, dan 14 pesan baru muncul
- [ ] Ph095.1 tetap 33 baris
- [ ] Tes otomatis lulus
- [ ] PR terkirim

### Laporan

- [ ] Semua angka sama dengan hasil run akhir
- [ ] Semua screenshot terbaca dan diberi keterangan
- [ ] Link PR bisa dibuka tanpa login
- [ ] Batasan dan kontribusi anggota ditulis
- [ ] Hash dataset setelah pengerjaan sama dengan sebelum
- [ ] Dibaca berdua, lalu diunggah ke myITS Classroom

## 15. Lampiran: skrip dan query

Skrip dan query di bagian ini sudah dicoba pada dataset kita. `bandingkan.py` dicoba dengan data tiruan, karena parsernya belum ada. Perintah pembuatan environment, data uji, lint, dan PR disusun dari dokumentasi iLEAPP dan belum dijalankan.

### 15.1 `ambil_db.py`

```python
import sys
import zipfile
from pathlib import Path

SUMBER = {
    "main": "/private/var/mobile/Media/PhotoData/Photos.sqlite",
    "syndication": "/private/var/mobile/Library/Photos/Libraries/"
                   "Syndication.photoslibrary/database/Photos.sqlite",
}

tujuan = Path(sys.argv[2])
with zipfile.ZipFile(sys.argv[1]) as arsip:
    for nama, path in SUMBER.items():
        folder = tujuan / nama
        folder.mkdir(parents=True, exist_ok=True)
        for akhiran in ("", "-wal", "-shm"):
            isi = arsip.read(path + akhiran)
            (folder / ("Photos.sqlite" + akhiran)).write_bytes(isi)
            print(nama, "Photos.sqlite" + akhiran, len(isi), "byte")
```

### 15.2 `ekspor_sql.py`

```python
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
```

### 15.3 `bandingkan.py`

Skrip ini membandingkan semua kolom yang ada di file SQL. Urutan baris tidak berpengaruh.

```python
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
```

### 15.4 Query pemeriksaan C1 sampai C8

```sql
-- C1: jumlah transaksi
SELECT COUNT(*) FROM ATRANSACTION;

-- C2: jumlah perubahan per jenis
SELECT ZCHANGETYPE, COUNT(*) FROM ACHANGE GROUP BY ZCHANGETYPE;

-- C3: perubahan yang transaksinya tidak ada
SELECT COUNT(*) FROM ACHANGE
WHERE ZTRANSACTIONID NOT IN (SELECT Z_PK FROM ATRANSACTION);

-- C4: transaksi tanpa perubahan
SELECT COUNT(*) FROM ATRANSACTION
WHERE Z_PK NOT IN (SELECT ZTRANSACTIONID FROM ACHANGE);

-- C5: perubahan pada foto dan video
SELECT ZCHANGETYPE, COUNT(*) FROM ACHANGE
WHERE ZENTITY = (SELECT Z_ENT FROM Z_PRIMARYKEY WHERE Z_NAME = 'Asset')
GROUP BY ZCHANGETYPE;

-- C6: rentang waktu (UTC)
SELECT datetime(MIN(ZTIMESTAMP) + 978307200, 'unixepoch'),
       datetime(MAX(ZTIMESTAMP) + 978307200, 'unixepoch')
FROM ATRANSACTION;

-- C7: waktu Insert foto dibanding ZADDEDDATE (selisih terbesar, detik)
SELECT COUNT(*), ROUND(MAX(ABS(s.ZADDEDDATE - t.ZTIMESTAMP)), 2)
FROM ACHANGE x
JOIN ATRANSACTION t ON t.Z_PK = x.ZTRANSACTIONID
JOIN ZASSET s ON s.Z_PK = x.ZENTITYPK
WHERE x.ZCHANGETYPE = 0
  AND x.ZENTITY = (SELECT Z_ENT FROM Z_PRIMARYKEY WHERE Z_NAME = 'Asset');

-- C8: transaksi dengan konteks PhotoKit
SELECT COUNT(*) FROM ATRANSACTION t
JOIN ATRANSACTIONSTRING c ON c.Z_PK = t.ZCONTEXTNAMETS
WHERE c.ZNAME LIKE 'PhotoKit changes:%';
```

### 15.5 Query ekspor

`transaksi.sql`:

```sql
SELECT
  datetime(t.ZTIMESTAMP + 978307200, 'unixepoch') AS "Timestamp",
  t.Z_PK AS "Transaction Row",
  c.ZNAME AS "Context Name (as stored)",
  SUM(x.ZCHANGETYPE = 0) AS "Inserts",
  SUM(x.ZCHANGETYPE = 1) AS "Updates",
  SUM(x.ZCHANGETYPE = 2) AS "Deletes"
FROM ATRANSACTION t
LEFT JOIN ATRANSACTIONSTRING c ON c.Z_PK = t.ZCONTEXTNAMETS
LEFT JOIN ACHANGE x ON x.ZTRANSACTIONID = t.Z_PK
GROUP BY t.Z_PK
ORDER BY t.Z_PK;
```

`aset.sql`:

```sql
SELECT
  datetime(t.ZTIMESTAMP + 978307200, 'unixepoch') AS "Timestamp",
  CASE x.ZCHANGETYPE WHEN 0 THEN 'Insert' WHEN 1 THEN 'Update' WHEN 2 THEN 'Delete' END AS "Change Type",
  x.ZENTITYPK AS "Asset Row ID",
  s.ZFILENAME AS "File Name",
  x.ZTRANSACTIONID AS "Transaction Row",
  x.Z_PK AS "Change Row"
FROM ACHANGE x
JOIN ATRANSACTION t ON t.Z_PK = x.ZTRANSACTIONID
LEFT JOIN ZASSET s ON s.Z_PK = x.ZENTITYPK
WHERE x.ZENTITY = (SELECT Z_ENT FROM Z_PRIMARYKEY WHERE Z_NAME = 'Asset')
ORDER BY x.Z_PK;
```

### 15.6 Referensi

| Referensi | Isi |
|---|---|
| [Repository iLEAPP](https://github.com/abrignoni/iLEAPP) | Kode sumber dan panduan kontribusi |
| [How to Write an iLEAPP Module](https://leapps.org/blog-post?post=2026-06-14-how-to-write-an-ileapp-module) | Panduan resmi menulis modul |
| [NSPersistentHistoryChangeType](https://developer.apple.com/documentation/coredata/nspersistenthistorychangetype) | Arti Insert, Update, Delete |
| [Dataset Digital Corpora](https://digitalcorpora.s3.amazonaws.com/corpora/scenarios/magnet/2022%20CTF%20-%20iOS%20Full%20File%20System.zip) | Sumber image |
| `Tugas 2/README.md` | Hash, log, dan temuan N-02 |
