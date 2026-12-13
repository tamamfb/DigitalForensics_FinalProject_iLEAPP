Judul PR: Add Photos.sqlite asset changes

---

## What this changes

Adds "Photos.sqlite - Asset Changes", one row per Core Data persistent history change (ACHANGE) of the Asset entity in the main photo library and in Syndication.photoslibrary, with the change type, the transaction time and context name, and the asset's ZASSET and ZADDITIONALASSETATTRIBUTES details where the asset row still exists.

It helps an examiner see when each photo or video row was inserted, updated or deleted according to the history the database still holds.

## For a new or changed artifact

- [x] Ran the tool against a real extraction and confirmed the row counts, not just that it imports.
- [x] Ran `python admin/scripts/check_artifact_output.py <report folder>` on that report and **fixed or documented every finding**. Directory held one value, and File Name and Original File Name were identical, on every row of this image; the notes say so.
- [ ] Checked it against a second app data directory where the platform provides one. Not done: the image has one main library and one Syndication library, and both are read.
- [x] `notes`, `description` and `sample_data` say only what the data shows, and the numbers were re-derived from the finished run.

## Anything reviewers should know

- Run on `jess_ios15` (iOS 15.0.2): 154 rows (13 inserts and 141 updates of 13 distinct assets), all from the main library; Syndication holds no Asset changes. Every row equalled an independent SQL query on all other columns, read from copies with their -wal files; Library and Source File were checked separately.
- The image holds no Asset deletes, so delete rows (asset columns blank) and tombstone values are covered only by the synthetic unit tests.
- File Name, Directory, Asset UUID and Original File Name show the asset as the database holds it at extraction, not as it was at the time of the change.
- ZCOLUMNS and the author string (ZAUTHORTS) are not reported because their formats or meanings are not established.
- Only iOS 15.0.2 was checked against real data. The artifact looks for the tables and the Asset entity, not the iOS version.
- The fixture is cut from the Magnet 2022 CTF iOS image. `public_corpus_images.md` lists `jess_ios15` as not distributed, but what appears to be the same image is on Digital Corpora: https://digitalcorpora.s3.amazonaws.com/corpora/scenarios/magnet/2022%20CTF%20-%20iOS%20Full%20File%20System.zip
- Companion to #3111, which summarises each transaction. Neither depends on the other.