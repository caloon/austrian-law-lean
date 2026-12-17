#!/usr/bin/env python3
"""Verweise zwischen den Modulen der ZPO: erzeugt `AustrianLawLean/ZPO/DiagrammVerweiseDaten.lean` für das Diagramm ‚Verweise‘ der Seite ‚Zivilprozess (ZPO)‘.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/zpo_verweise.py             # schreibt die Datei neu (liest den Zwischenspeicher, keine RIS-Abfrage)
    python3 tools/zpo_verweise.py --pruefen   # vergleicht die Datei mit dem, was der Erzeuger heute daraus macht (Ausgang 1 bei Abweichung)
    python3 tools/zpo_verweise.py --text      # nur anzeigen

Zwei Quellen, nichts von Hand:

* **Welche Paragraphen ein Modul modelliert:** die erste Spalte der Zeile `-- Modultabelle:` in `AustrianLawLean/ZPO/*.lean` (‚§§ 239, 240 ZPO, OGH …‘,
  Bereiche ‚§§ 87 bis 93‘ in der Reihenfolge des Gesetzes, die Buchstabenparagraphen dazwischen eingeschlossen; die Reihenfolge und die Dokumentnummern
  (`NOR…`) stehen in `site/gesetze/ZPO.json`). Module ohne solche Zeile (die Diagramm-Module selbst) kommen nicht vor.
* **Welcher Paragraph welchen zitiert:** die Kanten `intern` (und `sicher`) aus `tools/verweisgraph.py` für die ZPO, offline aus der Gesamtfassung im Zwischenspeicher.
  Eine Kante zwischen zwei Modulen entsteht, wenn ein Paragraph des ersten einen des zweiten zitiert (verschiedene Module, mehrfach zitierte Paare zählen einmal).

`--pruefen` vergleicht mit dem **lokalen Zwischenspeicher** (wie `verify/check_sources.sh` Schritt 17): Liegt dort eine neuere Gesamtfassung der ZPO als bei der letzten Erzeugung,
meldet es VERALTET, ohne dass der Branch etwas dafür kann; dann neu erzeugen. Fehlt die Gesamtfassung (die CI hat keinen Zwischenspeicher), endet es mit Ausgang 2 und überspringt den Vergleich.
Ein neues ZPO-Modul mit Modultabelle verlangt einen Lauf (`verify/test_zpo_verweise.py` meldet es ohne Zwischenspeicher).

Das Ergebnis ist eine Darstellung von Textverweisen, keine Rechtsaussage. Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))

ZIEL = ROOT / "AustrianLawLean" / "ZPO" / "DiagrammVerweiseDaten.lean"
MODULTABELLE = re.compile(r"^-- Modultabelle: (.*)$", re.M)
KOPF = "-- Fassung des Gesetzestextes: "


def paragraphen_universum() -> tuple[list[str], dict[str, str]]:
    """Paragraphen der ZPO in der Reihenfolge des Gesetzes (ohne ‚§ ‘) und ihre Dokumentnummern aus `site/gesetze/ZPO.json`."""
    daten = json.loads((ROOT / "site" / "gesetze" / "ZPO.json").read_text(encoding="utf-8"))
    folge, nor = [], {}
    for e in daten["eintraege"]:
        m = re.fullmatch(r"§ (\d+[a-z]*)", e[0])
        if m:
            folge.append(m.group(1))
            nor[m.group(1)] = e[1]
    return folge, nor


def paragraphen_der_zeile(zeile: str, folge: list[str]) -> tuple[str, list[str]]:
    """Der Text der Bestimmungen (‚§§ 87 bis 93‘) und ihre Paragraphen aus der ersten Spalte einer Modultabellen-Zeile (‚§§ 87 bis 93 ZPO, OGH …‘).
    Leer, wenn die Zeile keine ZPO-Paragraphen nennt."""
    erste = zeile.split(" | ", 1)[0]
    m = re.match(r"(§§?\s+(.*?))\s+ZPO\b", erste)
    if not m:
        return "", []
    aus: list[str] = []
    for teil in re.split(r",\s*|\s+und\s+", m.group(2)):
        r = re.fullmatch(r"(\d+[a-z]*)\s+bis\s+(\d+[a-z]*)", teil.strip())
        if r:
            von, bis = r.groups()
            if von in folge and bis in folge and folge.index(von) <= folge.index(bis):
                aus += folge[folge.index(von):folge.index(bis) + 1]
            else:
                raise ValueError(f"Bereich ‚{teil}‘: Anfang oder Ende kein Paragraph der ZPO")
        elif re.fullmatch(r"\d+[a-z]*", teil.strip()):
            aus.append(teil.strip())
        else:
            raise ValueError(f"nicht lesbarer Paragraph ‚{teil}‘ in ‚{erste}‘")
    return m.group(1), aus


def module_und_paragraphen(folge: list[str]) -> dict[str, tuple[str, list[str]]]:
    """Modulname (ohne Endung) → (Text der Bestimmungen, Paragraphen), aus `-- Modultabelle:` in AustrianLawLean/ZPO/*.lean."""
    aus: dict[str, tuple[str, list[str]]] = {}
    for f in sorted((ROOT / "AustrianLawLean" / "ZPO").glob("*.lean")):
        if f.stem.startswith("Diagramm"):   # die Module dieser Seite selbst stellen nur dar, sie modellieren nichts
            continue
        m = MODULTABELLE.search(f.read_text(encoding="utf-8"))
        if not m:
            continue
        text, ps = paragraphen_der_zeile(m.group(1), folge)
        if ps:
            aus[f.stem] = (text, ps)
    return aus


def schluessel(stelle: str) -> str | None:
    """`p6/abs3` → `6`; `p49/abs2/z2a` → `49`; Schlüssel ohne `p…` (Artikel, Anlagen) → None."""
    m = re.match(r"p(\d+[a-z]*)(?:$|[/~@])", stelle)
    return m.group(1) if m else None


def kanten_der_module(vg_kanten: list[dict], modul_von: dict[str, list[str]]) -> dict[tuple[str, str], list[tuple[str, str]]]:
    """(Modul, Modul) → Liste der zitierenden Paare (von-Paragraph, nach-Paragraph), nur sichere interne Kanten zwischen verschiedenen Modulen. Ein Paragraph, den zwei Module
    beanspruchen (etwa § 248 in `Mahnverfahren245` und `Verfahrensgang`), zählt für beide."""
    aus: dict[tuple[str, str], set[tuple[str, str]]] = collections.defaultdict(set)
    for k in vg_kanten:
        if k["art"] != "intern" or not k["sicher"]:
            continue
        v, z = schluessel(k["von"]), schluessel(k["ziel"])
        for a in modul_von.get(v or "", []):
            for b in modul_von.get(z or "", []):
                if a != b:
                    aus[(a, b)].add((v, z))
    return {p: sorted(s, key=lambda t: (int(re.match(r"\d+", t[0]).group()), t[0], int(re.match(r"\d+", t[1]).group()), t[1])) for p, s in aus.items()}


def kurz(text: str, ps: list[str]) -> str:
    """Kurzform der Bestimmungen: der Text, wenn er höchstens 24 Zeichen hat, sonst ‚§§ a, b, …‘ mit den ersten zwei Paragraphen."""
    return text if len(text) <= 24 else f"§§ {ps[0]}, {ps[1]}, …"


def lean_text(module: dict[str, tuple[str, list[str]]], nor: dict[str, str], paare: dict, fassung: str) -> str:
    zeilen = [
        "/-!",
        "# Verweise zwischen den Modulen der ZPO (erzeugt)",
        "",
        "**Diese Datei ist erzeugt** von `tools/zpo_verweise.py`; nicht von Hand ändern (`python3 tools/zpo_verweise.py --pruefen` vergleicht sie mit dem Erzeuger).",
        "Quellen: die Zeilen `-- Modultabelle:` der Module unter `AustrianLawLean/ZPO/` (welche Paragraphen ein Modul modelliert) und die Verweise zwischen den Paragraphen im",
        "Text der ZPO (`tools/verweisgraph.py`, offline aus der Gesamtfassung im Zwischenspeicher, nur sichere Verweise). Eine Kante von `a` nach `b` heißt: Ein Paragraph",
        "von `a` zitiert einen Paragraphen von `b`; `anzahl` zählt die verschiedenen Paare (zitierender Paragraph, zitierter Paragraph). Das ist eine Darstellung von Textverweisen,",
        "keine Rechtsaussage.",
        "",
        "Keine Rechtsauskunft. Siehe README.",
        "-/",
        "",
        f"{KOPF}{fassung}",
        "",
        "namespace AustrianLawLean.ZPO.DiagrammVerweiseDaten",
        "",
        "/-- Ein Modul der ZPO: Dateiname (ohne Endung), die Bestimmungen aus der Modultabelle (Kurzform für die Beschriftung), die Dokumentnummer der ersten Bestimmung. -/",
        "structure Modul where",
        "  /-- Dateiname ohne Endung (auch die Kennung im Diagramm). -/",
        "  name : String",
        "  /-- Die Bestimmungen aus der Modultabelle, als Text. -/",
        "  bestimmungen : String",
        "  /-- Kurzform für die Beschriftung im Diagramm: bis zu drei Paragraphen, sonst die ersten zwei und ‚…‘. -/",
        "  kurz : String",
        "  /-- Dokumentnummer (`NOR…`) der ersten Bestimmung im RIS. -/",
        "  nor : String",
        "  deriving DecidableEq, Repr",
        "",
        "/-- Ein Verweis: Ein Paragraph des Moduls `von` zitiert einen des Moduls `nach`; `anzahl` zählt die verschiedenen Paare, `beispiel` nennt das erste (zitierend → zitiert). -/",
        "structure Verweis where",
        "  /-- Modul des zitierenden Paragraphen. -/",
        "  von : String",
        "  /-- Modul des zitierten Paragraphen. -/",
        "  nach : String",
        "  /-- Zahl der verschiedenen Paare (zitierender, zitierter Paragraph). -/",
        "  anzahl : Nat",
        "  /-- Das erste Paar, als Text (‚§ 194 → § 180‘). -/",
        "  beispiel : String",
        "  deriving DecidableEq, Repr",
        "",
        f"/-- Die {len(module)} Module der ZPO mit Modultabelle. -/",
        "def module : List Modul :=",
    ]
    for i, (n, (text, ps)) in enumerate(sorted(module.items())):
        zeilen.append(("  [ " if i == 0 else "    ") + f'{{ name := "{n}", bestimmungen := "{text}", kurz := "{kurz(text, ps)}", nor := "{nor[ps[0]]}" }}' + (" ]" if i == len(module) - 1 else ","))
    zeilen += ["", f"/-- Die {len(paare)} Verweise zwischen verschiedenen Modulen. -/", "def verweise : List Verweis :="]
    items = sorted(paare.items())
    for i, ((a, b), ps) in enumerate(items):
        v, z = ps[0]
        zeilen.append(("  [ " if i == 0 else "    ") + f'{{ von := "{a}", nach := "{b}", anzahl := {len(ps)}, beispiel := "§ {v} → § {z}" }}' + (" ]" if i == len(items) - 1 else ","))
    zeilen += ["", "end AustrianLawLean.ZPO.DiagrammVerweiseDaten", ""]
    return "\n".join(zeilen)


def erzeugen() -> tuple[str, str]:
    """Der Text der Datei und die Fassung des Zwischenspeichers. Wirft FileNotFoundError, wenn die Gesamtfassung der ZPO nicht im Zwischenspeicher liegt."""
    import verweisgraph as vg
    folge, nor = paragraphen_universum()
    module = module_und_paragraphen(folge)
    modul_von: dict[str, list[str]] = {}
    for n, (_, ps) in module.items():
        for p in ps:
            modul_von.setdefault(p, []).append(n)
    bst = vg.Bestand()
    gid = bst.finde("ZPO")
    # Das Namensverzeichnis kommt aus eingecheckten Dateien: `finde` kennt die ZPO auch dann, wenn ihre Gesamtfassung fehlt (CI ohne Zwischenspeicher).
    if gid is None or gid not in bst.dateien:
        raise FileNotFoundError("keine Gesamtfassung der ZPO im Zwischenspeicher (python3 tools/verweise.py ZPO holt sie)")
    erg = bst.gesetz(gid)
    paare = kanten_der_module(erg["kanten"], modul_von)
    return lean_text(module, nor, paare, erg["fassung"]), erg["fassung"]


def ohne_fassung(text: str) -> str:
    return "\n".join(z for z in text.splitlines() if not z.startswith(KOPF))


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--pruefen", action="store_true", help="Datei mit dem Ergebnis des Erzeugers vergleichen")
    ap.add_argument("--text", action="store_true", help="nur auf die Standardausgabe schreiben")
    a = ap.parse_args(argv)
    try:
        text, fassung = erzeugen()
    except FileNotFoundError as e:
        if a.pruefen:
            print(f"übersprungen: {e}")
            return 2
        print(e, file=sys.stderr)
        return 2
    if a.text:
        print(text)
        return 0
    if a.pruefen:
        alt = ZIEL.read_text(encoding="utf-8") if ZIEL.exists() else ""
        if ohne_fassung(alt) != ohne_fassung(text):
            print(f"VERALTET: {ZIEL.relative_to(ROOT)} stimmt nicht mit dem Erzeuger überein (python3 tools/zpo_verweise.py)")
            return 1
        print(f"OK: {ZIEL.relative_to(ROOT)} stimmt mit dem Erzeuger überein (Fassung {fassung})")
        return 0
    ZIEL.write_text(text, encoding="utf-8")
    print(f"{ZIEL.relative_to(ROOT)} geschrieben (Fassung {fassung})")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
