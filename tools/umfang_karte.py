#!/usr/bin/env python3
"""Zeichnet die Karte „Wie weit ist das Projekt“: eine Treemap aller geltenden RIS-Dokumente je Gesetz, darin die
Gesetze, zu denen das Projekt Bestimmungen formalisiert hat.

    python3 tools/umfang_karte.py [--umfang site/umfang.json] [--stand stand/] [--aus site/umfang.svg]

Fläche je Kasten = Zahl der geltenden Dokumente des Gesetzes (meist Paragraphen, Artikel, Anlagen; `tools/ris_umfang.py`).
Farbe = Anteil der Dokumente, die `stand.json` für dieses Gesetz als formalisiert führt (grau: keine). Die Karte zeigt
Umfang, nicht Qualität: Ein Paragraph im Modell ist kein vollständig geprüftes Recht (siehe Haftungsausschluss).
"""
from __future__ import annotations

import argparse
import json
import math
import sys
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402
B, H = 1200, 760  # Zeichenfläche
KOPF = 54         # Platz für die Überschrift im Bild
FUSS = 40


def squarify(werte: list[float], x: float, y: float, w: float, h: float) -> list[tuple[float, float, float, float]]:
    """Squarified Treemap (Bruls, Huizing, van Wijk 2000); Werte absteigend sortiert, Ergebnis in gleicher Reihenfolge."""
    gesamt = sum(werte)
    if gesamt <= 0 or w <= 0 or h <= 0:
        return [(x, y, 0.0, 0.0)] * len(werte)
    flaechen = [v / gesamt * w * h for v in werte]
    out: list[tuple[float, float, float, float]] = []
    i = 0
    while i < len(flaechen):
        kurz = min(w, h)
        zeile = [flaechen[i]]
        j = i + 1

        def schlecht(z: list[float]) -> float:
            s = sum(z)
            return max(max(kurz * kurz * a / (s * s), s * s / (kurz * kurz * a)) for a in z)

        while j < len(flaechen) and schlecht(zeile + [flaechen[j]]) <= schlecht(zeile):
            zeile.append(flaechen[j]); j += 1
        s = sum(zeile)
        if w >= h:  # Spalte links
            bw = s / h
            yy = y
            for a in zeile:
                bh = a / bw
                out.append((x, yy, bw, bh)); yy += bh
            x += bw; w -= bw
        else:       # Zeile oben
            bh = s / w
            xx = x
            for a in zeile:
                bw = a / bh
                out.append((xx, y, bw, bh)); xx += bw
            y += bh; h -= bh
        i = j
    return out


def abgedeckt(stand: dict, vorhanden: set[tuple[str, str]]) -> tuple[dict[tuple[str, str], int], dict[tuple[str, str], str], int]:
    docs: dict[tuple[str, str], set[str]] = {}
    namen: dict[tuple[str, str], str] = {}
    ausserhalb = 0
    for n in stand["normen"]:
        k = (n.get("land") or "Bund", n["gesetzesnummer"])
        if k not in vorhanden:
            ausserhalb += 1  # Vorschrift nicht (mehr) in der geltenden Fassung des RIS (z. B. aufgehoben)
            continue
        docs.setdefault(k, set()).add(n["dokumentnummer"])
        namen.setdefault(k, n["kurz"])
    return {k: len(v) for k, v in docs.items()}, namen, ausserhalb


def farbe(anteil: float) -> str:
    """Anteil 0..1 → Grün; sichtbar schon bei kleinen Anteilen (Wurzelskala)."""
    t = min(1.0, math.sqrt(anteil))
    # von hellgrün (t=0) nach dunkelgrün (t=1)
    r = round(165 - 125 * t); g = round(214 - 94 * t); b = round(167 - 110 * t)
    return f"#{r:02x}{g:02x}{b:02x}"


def kurztext(s: str, breite: float, schrift: float) -> str:
    n = int(breite / (schrift * 0.56))
    if n < 4:
        return ""
    return s if len(s) <= n else s[: n - 1].rstrip() + "…"


def zeichnen(umfang: dict, stand: dict) -> str:
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    deckung, namen, ausserhalb = abgedeckt(stand, vorhanden)
    kreise: dict[str, list[dict]] = {}
    for g in gesetze:
        kreise.setdefault(g["kreis"], []).append(g)
    reihe = sorted(kreise, key=lambda k: -sum(g["dokumente"] for g in kreise[k]))
    summen = [sum(g["dokumente"] for g in kreise[k]) for k in reihe]
    alle = sum(summen)
    erfasst = sum(min(deckung.get((g["kreis"], g["gesetzesnummer"]), 0), g["dokumente"]) for g in gesetze)
    mit_modell = len(deckung)
    teile: list[str] = []
    teile.append(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {B} {H}" width="{B}" height="{H}" '
        f'font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" '
        f'aria-label="Treemap der geltenden RIS-Dokumente je Gesetz, grün die Gesetze mit Modell">')
    teile.append("""<style>
:root{--bg:#ffffff;--zelle:#e4e6ea;--rand:#ffffff;--text:#1c1f24;--sub:#555b66;--kreis:#2a2f38}
@media (prefers-color-scheme: dark){:root{--bg:#14171c;--zelle:#2b3038;--rand:#14171c;--text:#e8eaee;--sub:#a4abb8;--kreis:#d6dae2}}
.k{stroke:var(--rand);stroke-width:.6}.m{stroke:var(--kreis);stroke-width:1.1}
text{fill:var(--text)}.s{fill:var(--sub)}.g{fill:none;stroke:var(--kreis);stroke-width:2}
</style>""")
    teile.append(f'<rect width="{B}" height="{H}" fill="var(--bg)"/>')
    teile.append(f'<text x="12" y="24" font-size="18" font-weight="700">Wie weit ist das Projekt? Geltende RIS-Dokumente je Gesetz</text>')
    teile.append(f'<text x="12" y="44" font-size="12.5" class="s">Fläche = Zahl der Dokumente (meist Paragraphen) des Gesetzes im RIS, Stand {escape(str(umfang.get("stand")))}; '
                 f'grün = Gesetze, aus denen das Projekt Bestimmungen formalisiert hat (dunkler = größerer Anteil)</text>')
    zonen = squarify(summen, 6, KOPF, B - 12, H - KOPF - FUSS)
    for kreis, (zx, zy, zw, zh), summe in zip(reihe, zonen, summen):
        liste = sorted(kreise[kreis], key=lambda g: -g["dokumente"])
        innen_y = zy + (15 if zh > 40 and zw > 90 else 0)
        zellen = squarify([g["dokumente"] for g in liste], zx, innen_y, zw, zh - (innen_y - zy))
        teile.append(f'<rect x="{zx:.1f}" y="{innen_y:.1f}" width="{zw:.1f}" height="{zh - (innen_y - zy):.1f}" fill="var(--zelle)"/>')  # Grund für die weggelassenen kleinen Kästen
        gruen = sorted(((g, z) for g, z in zip(liste, zellen) if (kreis, g["gesetzesnummer"]) in deckung),
                       key=lambda p: p[1][2] * p[1][3])
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if k in deckung or w * h < 80.0:  # kleine Kästen weglassen (der Grund zeigt sie als graue Fläche), hält das Bild klein (unter 0,5 MB)
                continue
            teile.append(f'<rect class="k" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="var(--zelle)">'
                         f'<title>{escape((g["titel"] or g["gesetzesnummer"])[:70])} ({g["dokumente"]} Dokumente)</title></rect>')
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if k not in deckung:
                continue
            d = min(deckung[k], g["dokumente"])
            teile.append(f'<rect class="m" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="{farbe(d / g["dokumente"])}">'
                         f'<title>{escape(namen[k])}: {d} von {g["dokumente"]} Dokumenten im Modell ({d / g["dokumente"]:.0%}); {escape(g["titel"])}</title></rect>')
        for g, (x, y, w, h) in zip(liste, zellen):
            k = (kreis, g["gesetzesnummer"])
            if w > 46 and h > 13 and (k in deckung or w * h > 5200):
                t = kurztext(namen[k] if k in namen else (g["titel"] or ""), w - 4, 10)
                if t:
                    attr = 'font-weight="700"' if k in deckung else 'class="s"'
                    teile.append(f'<text x="{x + 3:.1f}" y="{y + 10:.1f}" font-size="10" '
                                 f'{attr} pointer-events="none">{escape(t)}</text>')
        teile.append(f'<rect class="g" x="{zx:.1f}" y="{zy:.1f}" width="{zw:.1f}" height="{zh:.1f}"/>')
        if zh > 40 and zw > 90:
            gr = sum(deckung.get((kreis, g["gesetzesnummer"]), 0) for g in liste)
            teile.append(f'<text x="{zx + 4:.1f}" y="{zy + 11.5:.1f}" font-size="12" font-weight="700" pointer-events="none">'
                         f'{escape(kreis)} · {summe:,} Dokumente</text>'.replace(",", " "))
    anteil = erfasst / alle if alle else 0
    teile.append(f'<text x="12" y="{H - 14}" font-size="13" font-weight="600">Im Modell: {erfasst:,} von {alle:,} Dokumenten '
                 f'({anteil:.2%}) in {mit_modell} von {len(gesetze):,} Gesetzen.</text>'.replace(",", " "))
    teile.append(f'<text x="{B - 12}" y="{H - 14}" font-size="11" text-anchor="end" class="s">Umfang, nicht Qualität. Quelle: RIS (CC BY 4.0), '
                 f'stand.json. Zahlen ohne {ausserhalb} Normen aufgehobener oder nicht mehr geltender Vorschriften.</text>')
    teile.append("</svg>")
    return "\n".join(teile) + "\n"


def kurztitel(titel: str, laenge: int = 90) -> str:
    """Titel für Tooltip und Suche, auf `laenge` Zeichen gekürzt (hält die Seite klein)."""
    return titel if len(titel) <= laenge else titel[: laenge - 1].rstrip() + "…"


def rangliste_html(umfang: dict, stand: dict, n: int = 20, mindest: int = 30) -> str:
    """Tabelle der am weitesten abgedeckten Gesetze (mindestens `mindest` Dokumente im RIS), nach Anteil sortiert."""
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    deckung, namen, _ = abgedeckt(stand, vorhanden)
    zeilen = []
    for g in gesetze:
        k = (g["kreis"], g["gesetzesnummer"])
        if k in deckung and g["dokumente"] >= mindest:
            d = min(deckung[k], g["dokumente"])
            zeilen.append((d / g["dokumente"], d, g, namen[k]))
    zeilen.sort(key=lambda z: (-z[0], -z[2]["dokumente"]))
    reihen = "".join(
        f'<tr><td>{escape(name)}</td><td>{escape((g["titel"] or "")[:70])}</td>'
        f'<td style="text-align:right">{d} von {g["dokumente"]}</td>'
        f'<td style="background:{farbe(anteil)};text-align:right">{anteil:.0%}</td></tr>'
        for anteil, d, g, name in zeilen[:n]
    )
    return (
        f'<h2>Am weitesten abgedeckt</h2><p>Gesetze mit mindestens {mindest} Dokumenten im RIS, nach Anteil der Dokumente im '
        'Modell. Gezählt wird wie oben; ein Anteil sagt nichts über die Qualität (siehe Hinweis oben).</p>'
        '<div class="table-wrap"><table><thead><tr><th>Kürzel</th><th>Gesetz</th><th>Dokumente im Modell</th><th>Anteil</th></tr></thead>'
        f'<tbody>{reihen}</tbody></table></div>'
    )


def karte_daten(umfang: dict, stand: dict, seiten: dict[str, str] | None = None) -> dict:
    """Die Daten der Treemap: Stand und je Gesetz `[Kreis, Gesetzesnummer, Titel, Dokumente, im Modell, Kürzel]`, dazu `d`
    (Gesetzesnummer → Detailseite). Sie stehen als eigene Datei `umfang-karte.json` neben der Seite; `web/src/scripts/umfangkarte.ts`
    lädt sie erst, wenn die Karte sichtbar wird (Zeichnung, Legende und Suche dort und in `web/src/components/Umfangskarte.astro`)."""
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    deckung, namen, _ = abgedeckt(stand, vorhanden)
    zeilen = [[g["kreis"], g["gesetzesnummer"], kurztitel(g["titel"] or ""), g["dokumente"],
               deckung.get((g["kreis"], g["gesetzesnummer"]), 0), namen.get((g["kreis"], g["gesetzesnummer"]), "")]
              for g in gesetze]
    kopf = {"stand": umfang.get("stand"), "gesetze": zeilen}
    if seiten:  # Gesetze mit Detailseite (Bund): Gesetzesnummer -> Seite, für den Link „Paragraph für Paragraph“
        kopf["d"] = seiten
    return kopf


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--umfang", default=str(ROOT / "site" / "umfang.json"))
    ap.add_argument("--stand", default=str(ROOT), help="Stand: Repo-Wurzel, stand/ oder eine JSON-Datei (Standard: dieses Repo)")
    ap.add_argument("--aus", default=str(ROOT / "site" / "umfang.svg"))
    a = ap.parse_args()
    svg = zeichnen(json.loads(Path(a.umfang).read_text(encoding="utf-8")), stand_daten.laden(a.stand))
    Path(a.aus).write_text(svg, encoding="utf-8")
    print(f"{a.aus}: {len(svg) // 1024} KiB")
    return 0


if __name__ == "__main__":
    sys.exit(main())
