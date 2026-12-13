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
