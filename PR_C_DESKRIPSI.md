Judul PR: Clarify Photos unsupported version messages

---

## What this changes

Eight Photos modules logged "Unsupported version for ... iOS x" when an extraction was outside the iOS versions they query, which reads like a parsing failure. The messages now name the artifact, the iOS versions it reads and the version found, and say the database was not queried by that artifact. Version checks, queries and output are unchanged; only the message text and `last_update_date` change.

## For a new or changed artifact

- [x] Ran the tool against a real extraction and confirmed the row counts, not just that it imports.
- [ ] Ran `python admin/scripts/check_artifact_output.py <report folder>` on that report and **fixed or documented every finding**. Ran it before and after: 783 findings both times, all on Ph095.1, which this PR does not touch. The changed artifacts return no rows on this image.
- [ ] Checked it against a second app data directory where the platform provides one. Not applicable: no rows or columns change.
- [x] `notes`, `description` and `sample_data` say only what the data shows, and the numbers were re-derived from the finished run. None of them were changed.

## Anything reviewers should know

- 33 message lines in 17 functions across Ph017, Ph032, Ph033, Ph094, Ph096, Ph097, Ph098 and Ph126. Each function's early check and its closing fallback line both carry the new text.
- The range in each message comes from the query branches the function has, not only from its early check. Ph017, for example, passes the early check on iOS 15 but has queries for iOS 18 to 27 only, so iOS 15 reached the fallback line.
- Example, old and new: `Unsupported version for PhotoData-Photos.sqlite for iOS 15.0.2` becomes `Ph096.1 reads iOS 16 only. This extraction is iOS 15.0.2, so PhotoData-Photos.sqlite was not queried by this artifact.`
- Run on `jess_ios15` (iOS 15.0.2) with a profile of the 14 changed artifacts that apply there plus Ph095.1 and Ph095.2: old message 14 before, 0 after; new message 0 before, 14 after; Ph095.1 still 33 rows.
- New `admin/test/scripts/test_photos_version_messages.py` covers all 17 functions, including the three GenerativePlayground ones the image does not reach: for versions stopped by the early check and versions that reach the fallback, the new message is logged once, nothing is returned and the database is not read.
- Ph050 is not touched because `test_ph050_syndication_diagnostics.py` pins its text. On Windows that test ends in a `PermissionError` while removing its temporary folder; the same happens on `main` without this change.
- 26 other modules still use the old wording. They are left for a separate change.
