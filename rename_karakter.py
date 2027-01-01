import json, os, re

CHART = os.path.join("mods", "spiritofhellv2", "songs")
SOH = os.path.join("source", "soh_chars")
FOLDER = ["mods", SOH]   # tempat file karakter dicari


def folder_karakter(root):
    return root.startswith(SOH) or "characters" in root.lower().split(os.sep)


def jalan_semua():
    for akar in FOLDER:
        yield from os.walk(akar, topdown=False)


def baca_chart():
    nama = {}
    for root, _, files in os.walk(CHART):
        for f in files:
            if not f.lower().endswith(".json"):
                continue
            path = os.path.join(root, f)
            try:
                with open(path, encoding="utf-8-sig") as fh:
                    data = json.loads(fh.read().rstrip("\x00 \r\n\t"))
                for line in data.get("strumLines", []):
                    for c in line.get("characters", []):
                        nama.setdefault(c.lower(), set()).add(c)
            except (ValueError, AttributeError, TypeError) as e:
                print("DILEWATI (bukan chart / rusak):", path, e)
    return nama


def cek_chart():
    lagu = {}
    for root, _, files in os.walk(CHART):
        if os.path.basename(root).lower() == "charts":
            lagu[os.path.dirname(root)] = {f.lower() for f in files}
    for path, files in sorted(lagu.items()):
        ada = [m for m in ("normal", "hard") if m + ".json" in files]
        kurang = [m for m in ("normal", "hard") if m not in ada]
        print("LAGU", path, "| ada:", ada or "-", "| tidak ada:", kurang or "-")


def perbaiki_chart(salah, benar):
    def ubah(blok):
        teks = blok.group(0)
        for s in salah:
            teks = teks.replace(json.dumps(s), json.dumps(benar))
        return teks

    for root, _, files in os.walk(CHART):
        for f in files:
            if not f.lower().endswith(".json"):
                continue
            path = os.path.join(root, f)
            with open(path, "rb") as fh:
                isi = fh.read().decode("utf-8", errors="surrogateescape")
            baru = re.sub(r'"characters"\s*:\s*\[[^\]]*\]', ubah, isi)
            if baru != isi:
                with open(path, "wb") as fh:
                    fh.write(baru.encode("utf-8", errors="surrogateescape"))
                print("CHART DIPERBAIKI:", path, "->", benar)


def ganti(root, lama, baru):
    asal, tujuan = os.path.join(root, lama), os.path.join(root, baru)
    if lama == baru:
        return
    if os.path.exists(tujuan):
        print("BENTROK, sudah ada:", tujuan)
        return
    os.rename(asal, tujuan)
    print(asal, "->", tujuan)


def samakan(nama, hanya_gambar=False):
    for root, dirs, files in jalan_semua():
        if not folder_karakter(root):
            continue
        if hanya_gambar and "images" not in root.split(os.sep):
            continue
        for item in files + dirs:
            stem, ext = os.path.splitext(item) if item in files else (item, "")
            if stem.lower() in nama:
                ganti(root, item, nama[stem.lower()] + ext.lower())


def baca_sprite(chart):
    sprite = {}
    for root, _, files in jalan_semua():
        for f in files:
            stem, ext = os.path.splitext(f)
            if ext.lower() != ".xml" or stem.lower() not in chart:
                continue
            with open(os.path.join(root, f), encoding="utf-8-sig", errors="ignore") as fh:
                isi = fh.read()
            if "<character" in isi:
                m = re.search(r'<character[^>]*\ssprite="([^"]+)"', isi)
                if m:
                    s = m.group(1).split("/")[-1]
                    sprite[s.lower()] = s
    return sprite


print("Folder", SOH, "ada?", os.path.isdir(SOH))
for root, _, files in os.walk(SOH):
    for f in files:
        print("  ISI:", os.path.join(root, f))

cek_chart()
chart = {}
for kunci, ejaan in baca_chart().items():
    if len(ejaan) > 1:
        ada = {f[:-4] for _, _, files in os.walk(SOH) for f in files
               if f.endswith(".xml")}
        cocok = ejaan & ada
        if len(cocok) == 1:
            benar = cocok.pop()
            perbaiki_chart(ejaan - {benar}, benar)
            chart[kunci] = benar
        else:
            print("CHART TIDAK KONSISTEN, perbaiki manual:", sorted(ejaan))
    else:
        chart[kunci] = ejaan.pop()

print("Karakter di chart:", sorted(chart.values()))
samakan(chart)            # nama file mengikuti chart
samakan(baca_sprite(chart), hanya_gambar=True)  # gambar mengikuti sprite="..."

# laporan: karakter di chart yang file XML-nya tidak ditemukan
ketemu = {f for root, _, files in jalan_semua()
          if folder_karakter(root) for f in files}
for c in sorted(chart.values()):
    if c + ".xml" not in ketemu:
        print("TIDAK DITEMUKAN:", c + ".xml (abaikan jika karakter bawaan)")
