Judul PR: Add Photos.sqlite change history

Isi PR (salin mulai dari baris di bawah garis):

---

## What this changes

Adds "Photos.sqlite - Change History", one row per Core Data persistent history transaction (ATRANSACTION) in the main photo library and in Syndication.photoslibrary, with its context name and insert, update and delete counts. No Photos artifact reads these tables today.

It helps an examiner see when the photo library changed, what kinds of record changed, and which component or client the context name mentions.

## For a new or changed artifact

- [x] Ran the tool against a real extraction and confirmed the row counts, not just that it imports.
- [x] Ran `python admin/scripts/check_artifact_output.py <report folder>` on that report and **fixed or documented every finding**. Bundle ID and Process held one value each on this image; the notes say so.
- [ ] Checked it against a second app data directory where the platform provides one. Not done: the image has one main library and one Syndication library, and both are read.
- [x] `notes`, `description` and `sample_data` say only what the data shows, and the numbers were re-derived from the finished run.

## Anything reviewers should know

- Run on `jess_ios15` (iOS 15.0.2): 202 rows (155 main, 47 Syndication). Every column of every row equalled an independent SQL query on copies read with their -wal files.
- Only iOS 15.0.2 was checked against real data. The artifact looks for the tables, not the iOS version.
- The author string (ZAUTHORTS) is not reported because its meaning is not established.
- The fixture is cut from the Magnet 2022 CTF iOS image. `public_corpus_images.md` lists `jess_ios15` as not distributed, but what appears to be the same image is on Digital Corpora: https://digitalcorpora.s3.amazonaws.com/corpora/scenarios/magnet/2022%20CTF%20-%20iOS%20Full%20File%20System.zip
- A separate PR is planned for per-asset change rows. Neither depends on the other.
