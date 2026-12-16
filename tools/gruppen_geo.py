#!/usr/bin/env python3
"""Geodaten für die Karten der Gesetzesgruppen (`site/gesetzesgruppen.json`, Seiten unter `gesetze/gruppen/`).

Schreibt `site/gruppen-geo.json` aus zwei Datensätzen von Statistik Austria, einmal von Hand geholt und **nicht** im Repository:

* Bundesländer (NUTS 2) als Shapefile:
  https://www.statistik.gv.at/gs-open/GEODATA/ows?service=WFS&version=1.0.0&request=GetFeature&typeName=GEODATA:STATISTIK_AUSTRIA_NUTS2_20260101&outputFormat=SHAPE-ZIP
* Gemeinden (Wien in 23 Gemeindebezirken) als Shapefile:
  https://www.statistik.gv.at/gs-open/GEODATA/ows?service=WFS&version=1.0.0&request=GetFeature&typeName=GEODATA:STATISTIK_AUSTRIA_GEM_20260101&outputFormat=SHAPE-ZIP

Lizenz beider Datensätze: Creative Commons Namensnennung 4.0 International (CC BY 4.0), Namensnennung
„Datenquelle: Statistik Austria – data.statistik.gv.at“ (Metadaten: https://data.statistik.gv.at/web/meta.jsp?dataset=OGDEXT_GEM_1
und …?dataset=OGDEXT_NUTS_1). Koordinaten in MGI/Austria Lambert (EPSG:31287); die Karte zeichnet sie unverändert in Kilometern
(eine Kegelprojektion, Norden oben), es braucht also keine Umrechnung.

Die Grenzen werden stark vereinfacht (Douglas-Peucker), und zwar je gemeinsamer Grenzlinie einmal, damit zwischen zwei Ländern
keine Lücken entstehen. Von jeder Gemeinde bleiben nur Name, Gemeindekennziffer und ein Punkt (Schwerpunkt der größten Fläche):
Daraus ordnet `tools/gesetzesgruppen.py` einen Ort im Titel einer Verordnung einer Gemeinde und damit einem Bundesland zu
(die erste Ziffer der Kennziffer ist das Bundesland).

    python3 tools/gruppen_geo.py NUTS2.shp GEM.shp [--aus site/gruppen-geo.json] [--toleranz 1.2]

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
QUELLE = "Statistik Austria – data.statistik.gv.at (Bundesländer NUTS 2 und Gemeinden, Stand 1. 1. 2026)"
LIZENZ = "CC BY 4.0"
LIZENZ_URL = "https://creativecommons.org/licenses/by/4.0/deed.de"
META_URL = "https://data.statistik.gv.at/web/meta.jsp?dataset=OGDEXT_GEM_1"
LAND_NACH_ZIFFER = {"1": "Burgenland", "2": "Kärnten", "3": "Niederösterreich", "4": "Oberösterreich", "5": "Salzburg",
                    "6": "Steiermark", "7": "Tirol", "8": "Vorarlberg", "9": "Wien"}

Punkt = tuple[float, float]


def dbf_lesen(pfad: Path, kodierung: str = "latin-1") -> list[dict[str, str]]:
    b = pfad.read_bytes()
    n, kopf, laenge = struct.unpack("<IHH", b[4:12])
    felder = []
    i = 32
    while b[i] != 0x0D:
        felder.append((b[i:i + 11].split(b"\0")[0].decode(), b[i + 16]))
        i += 32
    aus = []
    for r in range(n):
        o = kopf + r * laenge + 1
        d = {}
        for name, ln in felder:
            d[name] = b[o:o + ln].decode(kodierung).strip()
            o += ln
        aus.append(d)
    return aus


def shp_lesen(pfad: Path) -> list[list[list[Punkt]]]:
    """Polygone eines Shapefiles: je Datensatz die Ringe als Punktlisten."""
    b = pfad.read_bytes()
    o = 100
    aus: list[list[list[Punkt]]] = []
    while o < len(b):
        _, ln = struct.unpack(">II", b[o:o + 8])
        o += 8
        c = b[o:o + 2 * ln]
        o += 2 * ln
        if struct.unpack("<i", c[:4])[0] == 0:
            aus.append([])
            continue
        teile_n, punkte_n = struct.unpack("<ii", c[36:44])
        teile = list(struct.unpack(f"<{teile_n}i", c[44:44 + 4 * teile_n])) + [punkte_n]
        p = struct.unpack(f"<{2 * punkte_n}d", c[44 + 4 * teile_n:44 + 4 * teile_n + 16 * punkte_n])
        aus.append([[(p[2 * k], p[2 * k + 1]) for k in range(teile[j], teile[j + 1])] for j in range(teile_n)])
    return aus


def douglas_peucker(pts: list[Punkt], tol: float) -> list[Punkt]:
    if len(pts) < 3:
        return pts
    keep = [False] * len(pts)
    keep[0] = keep[-1] = True
    stapel = [(0, len(pts) - 1)]
    while stapel:
        a, e = stapel.pop()
        (x1, y1), (x2, y2) = pts[a], pts[e]
        dx, dy = x2 - x1, y2 - y1
        nn = (dx * dx + dy * dy) ** 0.5
        best, idx = -1.0, -1
        for i in range(a + 1, e):
            x, y = pts[i]
            d = abs(dy * (x - x1) - dx * (y - y1)) / nn if nn else ((x - x1) ** 2 + (y - y1) ** 2) ** 0.5
            if d > best:
                best, idx = d, i
        if idx >= 0 and best > tol:
            keep[idx] = True
            stapel += [(a, idx), (idx, e)]
    return [p for p, k in zip(pts, keep) if k]


def vereinfachen(polygone: list[list[list[Punkt]]], tol: float) -> list[list[list[Punkt]]]:
    """Jeder Ring wird an den Punkten geteilt, an denen sich die Menge der angrenzenden Polygone ändert; jede Teillinie wird
    einmal vereinfacht (in fester Richtung), sodass Nachbarn dieselbe Grenze bekommen."""
    zu: dict[Punkt, set[int]] = {}
    for i, poly in enumerate(polygone):
        for ring in poly:
            for p in ring:
                zu.setdefault(p, set()).add(i)
    fertig: dict[tuple[Punkt, ...], list[Punkt]] = {}

    def linie(stueck: list[Punkt]) -> list[Punkt]:
        vor = tuple(stueck)
        rueck = vor[::-1]
        if vor in fertig:
            return fertig[vor]
        if rueck in fertig:
            return fertig[rueck][::-1]
        kanon = min(vor, rueck)
        e = douglas_peucker(list(kanon), tol)
        fertig[kanon] = e
        return e if kanon == vor else e[::-1]

    aus = []
    for poly in polygone:
        neu = []
        for ring in poly:
            r = ring[:-1] if ring[0] == ring[-1] else ring
            n = len(r)
            schnitt = [k for k in range(n) if zu[r[k]] != zu[r[k - 1]] or zu[r[k]] != zu[r[(k + 1) % n]]]
            if not schnitt:
                e = douglas_peucker(r + [r[0]], tol)
            else:
                start = schnitt[0]
                r = r[start:] + r[:start]
                schnitt = [k - start for k in schnitt] + [n]
                e = []
                for a, b in zip(schnitt, schnitt[1:]):
                    stueck = r[a:b + 1] if b < n else r[a:] + [r[0]]
                    e += linie(stueck)[:-1]
                e.append(e[0])
            if len(e) >= 4:
                neu.append(e)
        aus.append(neu)
    return aus


def flaeche_schwerpunkt(ring: list[Punkt]) -> tuple[float, Punkt]:
    a = cx = cy = 0.0
    for (x1, y1), (x2, y2) in zip(ring, ring[1:] + ring[:1]):
        k = x1 * y2 - x2 * y1
        a += k
        cx += (x1 + x2) * k
        cy += (y1 + y2) * k
    if a == 0:
        return 0.0, ring[0]
    return abs(a) / 2, (cx / (3 * a), cy / (3 * a))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("nuts2", type=Path)
    ap.add_argument("gemeinden", type=Path)
    ap.add_argument("--aus", type=Path, default=ROOT / "site" / "gruppen-geo.json")
    ap.add_argument("--toleranz", type=float, default=1.2, help="Toleranz der Vereinfachung in Kilometern")
    a = ap.parse_args()
    laender_attr = dbf_lesen(a.nuts2.with_suffix(".dbf"))
    laender = shp_lesen(a.nuts2)
    alle = [pt for poly in laender for r in poly for pt in r]
    x0, x1 = min(p[0] for p in alle), max(p[0] for p in alle)
    y0, y1 = min(p[1] for p in alle), max(p[1] for p in alle)
    rand = 3.0

    def km(p: Punkt) -> tuple[float, float]:  # Kilometer, y nach unten (SVG)
        return round((p[0] - x0) / 1000 + rand, 1), round((y1 - p[1]) / 1000 + rand, 1)

    einfach = vereinfachen(laender, a.toleranz * 1000)
    land_aus = []
    for attr, poly in sorted(zip(laender_attr, einfach), key=lambda t: t[0]["g_id"]):
        d = []
        for ring in poly:
            k = [km(p) for p in ring]
            teile = [f"{k[0][0]:g} {k[0][1]:g}"] + [f"{x:g} {y:g}" for x, y in k[1:-1]]
            d.append("M" + "L".join(teile) + "Z")
        groesste = max(poly, key=lambda r: flaeche_schwerpunkt(r)[0])
        land_aus.append({"name": attr["g_name"], "nuts": attr["g_id"], "d": "".join(d),
                         "mitte": list(km(flaeche_schwerpunkt(groesste)[1]))})
    gem_attr = dbf_lesen(a.gemeinden.with_suffix(".dbf"))
    gemeinden: dict[str, list] = {}
    for attr, poly in zip(gem_attr, shp_lesen(a.gemeinden)):
        if not poly:
            continue
        _, s = max((flaeche_schwerpunkt(r) for r in poly), key=lambda t: t[0])
        gemeinden.setdefault(attr["g_name"], []).append([attr["g_id"], *km(s)])
    breite = round((x1 - x0) / 1000 + 2 * rand, 1)
    hoehe = round((y1 - y0) / 1000 + 2 * rand, 1)
    aus = {"quelle": QUELLE, "lizenz": LIZENZ, "lizenz_url": LIZENZ_URL, "meta_url": META_URL,
           "hinweis": "erzeugt mit tools/gruppen_geo.py; Grenzen vereinfacht (Toleranz "
                      f"{a.toleranz:g} km), Koordinaten in km (MGI/Austria Lambert, EPSG:31287), y nach unten",
           "breite": breite, "hoehe": hoehe, "land_nach_ziffer": LAND_NACH_ZIFFER, "laender": land_aus,
           "gemeinden": dict(sorted(gemeinden.items()))}
    text = json.dumps(aus, ensure_ascii=False, separators=(",", ":"))
    a.aus.write_text(text + "\n", encoding="utf-8")
    print(f"{a.aus}: {len(text) // 1024} KiB, {len(land_aus)} Länder, {len(gemeinden)} Gemeindenamen")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
