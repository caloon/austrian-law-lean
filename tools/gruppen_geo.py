#!/usr/bin/env python3
"""Geodaten für die Karten der Gesetzesgruppen (`site/gesetzesgruppen.json`, Seiten unter `gesetze/gruppen/`).

Schreibt `site/gruppen-geo.json` aus Datensätzen von Statistik Austria (Geodaten-Dienst, WFS), einmal von Hand am 17. 12. 2026 geholt
(je Datensatz eine Anfrage, mit Pause dazwischen) und **nicht** im Repository. Die Adresse ist immer
`https://www.statistik.gv.at/gs-open/GEODATA/ows?service=WFS&version=1.0.0&request=GetFeature&outputFormat=SHAPE-ZIP&typeName=` plus:

* `GEODATA:STATISTIK_AUSTRIA_NUTS2_20260101`: Bundesländer (NUTS 2), Polygone
* `GEODATA:STATISTIK_AUSTRIA_GEM_20260101`: Gemeinden (Wien in 23 Gemeindebezirken), Polygone
* `GEODATA:STATISTIK_AUSTRIA_ORT_MP_20260101`: Ortschaften (Mittelpunkte, 16 979 Punkte; nur Name und Ortschaftskennziffer)
* `GEODATA:STATISTIK_AUSTRIA_GEM_20140101` und `…_20110101`: die Gemeinden früherer Jahre, damit sich Orte, die heute keine eigene
  Gemeinde mehr sind (Zusammenlegungen, etwa Steiermark 2015, Umbenennungen), der heutigen Gemeinde zuordnen lassen

Lizenz aller Datensätze: Creative Commons Namensnennung 4.0 International (CC BY 4.0), Namensnennung
„Datenquelle: Statistik Austria – data.statistik.gv.at“ (Metadaten: https://data.statistik.gv.at/web/meta.jsp?dataset=OGDEXT_GEM_1
und …?dataset=OGDEXT_NUTS_1). Koordinaten in MGI/Austria Lambert (EPSG:31287); die Karte zeichnet sie unverändert in Kilometern
(eine Kegelprojektion, Norden oben), es braucht also keine Umrechnung. Die Datei hält den Ursprung (`ursprung`: Rechtswert und
Hochwert in Metern der oberen linken Ecke ohne Rand), damit sich ein Punkt in Kilometern auf der Karte nachrechnen lässt
(`verify/test_gesetzesgruppen.py` prüft Graz, Innsbruck und Salzburg gegen bekannte Längen und Breiten).

Die Grenzen werden stark vereinfacht (Douglas-Peucker), und zwar je gemeinsamer Grenzlinie einmal, damit zwischen zwei Ländern
keine Lücken entstehen. Von jeder Gemeinde bleiben nur Name, Gemeindekennziffer und ein Punkt (Schwerpunkt der größten Fläche):
Daraus ordnet `tools/gesetzesgruppen.py` einen Ort im Titel einer Verordnung einer Gemeinde und damit einem Bundesland zu
(die erste Ziffer der Kennziffer ist das Bundesland).

Orte, die keine heutige Gemeinde sind: Mit `--namen` (eine Datei mit den Ortsnamen aus den Titeln, `python3 tools/gesetzesgruppen.py
--ortsnamen > NAMEN.txt`) bleiben zusätzlich für genau diese Namen, soweit sie keine heutige Gemeinde bezeichnen,

* `frueher`: Gemeinden aus den älteren Datensätzen (Stand 1. 1. 2011 und 1. 1. 2014) mit ihrem Schwerpunkt und der heutigen
  Gemeinde, in der dieser Punkt liegt (Punkt in Polygon), und
* `ortschaften`: Ortschaften dieses Namens mit Punkt und der heutigen Gemeinde, in der er liegt.

Nichts davon wird geraten: Die Datei sagt nur, was die Datensätze hergeben; ob ein Name eindeutig ist, entscheidet
`tools/gesetzesgruppen.py` mit den anderen Orten im selben Titel.

    python3 tools/gruppen_geo.py NUTS2.shp GEM.shp [--aus site/gruppen-geo.json] [--toleranz 1.2]
        [--namen NAMEN.txt --ortschaften ORT_MP.shp --frueher GEM_20110101.shp GEM_20140101.shp]

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
QUELLE = "Statistik Austria – data.statistik.gv.at (Bundesländer NUTS 2 und Gemeinden, Stand 1. 1. 2026)"
QUELLE_ORTE = ("Statistik Austria – data.statistik.gv.at (Bundesländer NUTS 2, Gemeinden und Ortschaften, Stand 1. 1. 2026; "
               "frühere Gemeinden Stand 1. 1. 2011 und 1. 1. 2014)")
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


def punkte_lesen(pfad: Path) -> list[Punkt]:
    """Die Punkte eines Punkt-Shapefiles (Form 1), in der Reihenfolge der Datensätze."""
    b = pfad.read_bytes()
    if struct.unpack("<i", b[32:36])[0] != 1:
        raise ValueError(f"{pfad}: kein Punkt-Shapefile")
    o = 100
    aus: list[Punkt] = []
    while o < len(b):
        _, ln = struct.unpack(">II", b[o:o + 8])
        o += 8
        _, x, y = struct.unpack("<idd", b[o:o + 20])
        o += 2 * ln
        aus.append((x, y))
    return aus


def im_polygon(p: Punkt, ringe: list[list[Punkt]]) -> bool:
    """Liegt der Punkt im Polygon (gerade-ungerade Regel über alle Ringe, Löcher eingeschlossen)?"""
    x, y = p
    innen = False
    for ring in ringe:
        for (x1, y1), (x2, y2) in zip(ring, ring[1:]):
            if (y1 > y) != (y2 > y) and x < (x2 - x1) * (y - y1) / (y2 - y1) + x1:
                innen = not innen
    return innen


def namensvarianten(name: str) -> list[str]:
    """Schreibweisen, unter denen derselbe Ortsname vorkommen kann (Sankt/St., Bindestrich/Leerzeichen); der Name selbst zuerst."""
    return list(dict.fromkeys([name, name.replace("Sankt ", "St. "), name.replace("St. ", "Sankt "), name.replace("-", " "),
                               name.replace(" ", "-")]))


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
    ap.add_argument("--namen", type=Path, default=None, help="Ortsnamen aus den Titeln, einer je Zeile (gesetzesgruppen.py --ortsnamen)")
    ap.add_argument("--ortschaften", type=Path, default=None, help="ORT_MP-Shapefile (Ortschaften, Punkte)")
    ap.add_argument("--frueher", type=Path, nargs="*", default=[], help="Gemeinde-Shapefiles früherer Jahre (…_JJJJMMTT.shp)")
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
    gem_poly = shp_lesen(a.gemeinden)
    gemeinden: dict[str, list] = {}
    for attr, poly in zip(gem_attr, gem_poly):
        if not poly:
            continue
        _, s = max((flaeche_schwerpunkt(r) for r in poly), key=lambda t: t[0])
        gemeinden.setdefault(attr["g_name"], []).append([attr["g_id"], *km(s)])
    breite = round((x1 - x0) / 1000 + 2 * rand, 1)
    hoehe = round((y1 - y0) / 1000 + 2 * rand, 1)
    aus = {"quelle": QUELLE, "lizenz": LIZENZ, "lizenz_url": LIZENZ_URL, "meta_url": META_URL,
           "hinweis": "erzeugt mit tools/gruppen_geo.py; Grenzen vereinfacht (Toleranz "
                      f"{a.toleranz:g} km), Koordinaten in km (MGI/Austria Lambert, EPSG:31287), y nach unten",
           "ursprung": [x0, y1, rand],
           "breite": breite, "hoehe": hoehe, "land_nach_ziffer": LAND_NACH_ZIFFER, "laender": land_aus,
           "gemeinden": dict(sorted(gemeinden.items()))}
    if a.namen and (a.ortschaften or a.frueher):
        aus["quelle"] = QUELLE_ORTE
        aus.update(orte_ergaenzen(a, gem_attr, gem_poly, km))
    text = json.dumps(aus, ensure_ascii=False, separators=(",", ":"))
    a.aus.write_text(text + "\n", encoding="utf-8")
    extra = "".join(f", {len(aus[k])} {k}" for k in ("frueher", "ortschaften") if k in aus)
    print(f"{a.aus}: {len(text) // 1024} KiB, {len(land_aus)} Länder, {len(gemeinden)} Gemeindenamen{extra}")
    return 0


def orte_ergaenzen(a: argparse.Namespace, gem_attr: list[dict], gem_poly: list, km) -> dict:
    """`frueher` und `ortschaften` für die Namen aus `--namen`, die keine heutige Gemeinde bezeichnen (siehe Kopf der Datei)."""
    gewollt = {n.strip() for n in a.namen.read_text(encoding="utf-8").splitlines() if n.strip()}
    heutige = {d["g_name"] for d in gem_attr}
    # Name in der Schreibweise der Titel → gesuchte Schreibweisen; gesucht wird nur, was keine heutige Gemeinde ist
    suche = {n: namensvarianten(n) for n in sorted(gewollt) if not any(v in heutige for v in namensvarianten(n))}
    gesucht = {v: n for n, vs in suche.items() for v in vs}
    huellen = [(min(p[0] for r in poly for p in r), min(p[1] for r in poly for p in r),
                max(p[0] for r in poly for p in r), max(p[1] for r in poly for p in r)) if poly else None for poly in gem_poly]

    def heute_in(pt: Punkt) -> dict | None:
        for attr, poly, h in zip(gem_attr, gem_poly, huellen):
            if h and h[0] <= pt[0] <= h[2] and h[1] <= pt[1] <= h[3] and im_polygon(pt, poly):
                return {"gkz": attr["g_id"], "gem": attr["g_name"]}
        return None

    frueher: dict[str, list[dict]] = {}
    for pfad in sorted(a.frueher, key=lambda q: q.name, reverse=True):  # neuester Datensatz zuerst; jede Kennziffer einmal
        jahr = pfad.stem.rsplit("_", 1)[-1][:4]
        gesehen = {(e["name"], e["gkz"]) for es in frueher.values() for e in es}  # dieselbe frühere Gemeinde (Kennziffern wechseln)
        for attr, poly in zip(dbf_lesen(pfad.with_suffix(".dbf")), shp_lesen(pfad)):
            n = gesucht.get(attr["g_name"])
            if not n or not poly:
                continue
            _, s = max((flaeche_schwerpunkt(r) for r in poly), key=lambda t: t[0])
            h = heute_in(s)
            if h and (attr["g_name"], h["gkz"]) not in gesehen:
                frueher.setdefault(n, []).append({"kz": attr["g_id"], "name": attr["g_name"], "stand": jahr, **h, "x": km(s)[0], "y": km(s)[1]})
    ortschaften: dict[str, list[dict]] = {}
    if a.ortschaften:
        for attr, pt in zip(dbf_lesen(a.ortschaften.with_suffix(".dbf")), punkte_lesen(a.ortschaften)):
            n = gesucht.get(attr["g_name"])
            if n:
                h = heute_in(pt)
                if h:
                    ortschaften.setdefault(n, []).append({"kz": attr["g_id"], "name": attr["g_name"], **h, "x": km(pt)[0], "y": km(pt)[1]})
    return {"frueher": dict(sorted(frueher.items())), "ortschaften": dict(sorted(ortschaften.items()))}


if __name__ == "__main__":
    raise SystemExit(main())
