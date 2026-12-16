#!/usr/bin/env python3
"""Volle Kurztitel für die Gruppen, deren Grafik etwas aus dem Titelende braucht (`site/gruppen-titel.json`).

`site/umfang.json` kürzt jeden Titel nach 100 Zeichen (tools/ris_umfang.py). Bei den Kaufkraftausgleichszulagen steht der Monat am
Ende des Titels, bei den Straßenverläufen die Gemeinden; dort ist der Titel meist abgeschnitten. Dieses Werkzeug holt die vollen
Kurztitel der betroffenen Gruppen aus dem RIS (OGD-API, Anwendung BrKons, geltende Fassung am Stichtag von `site/umfang.json`),
und zwar eine Suche je Gruppe, Seiten zu je 100 Dokumenten, höflich (1 s Pause, tools/hoeflich.py) und mit Cache je Seite.
Das Ergebnis (`site/gruppen-titel.json`: „Rechtskreis|Gesetzesnummer“ → voller Kurztitel) liegt im Repo, der Bau braucht kein Netz.

    python3 tools/gruppen_titel.py              # holt fehlende Seiten, schreibt site/gruppen-titel.json
    python3 tools/gruppen_titel.py --cache DIR  # Cache-Verzeichnis (Standard .ris-cache/gruppen-titel)

Quelle: Rechtsinformationssystem des Bundes (RIS), https://www.ris.bka.gv.at, CC BY 4.0. Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gesetzesgruppen  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
# Gruppe → Suchwörter im Titel (eine Suche je Wort). Nur Gruppen, bei denen die Grafik etwas aus dem (oft abgeschnittenen) Titelende
# liest. BGBl. II Nr. 343/2022 (September 2022) nennt „Kaufkraftausgleichszulagen“ im Kurztitel nicht; „Hundertsätze“ findet es.
SUCHE = {"kaufkraftausgleichszulagen": ("Kaufkraftausgleichszulagen", "Hundertsätze"), "strassenverlauf": ("Straßenverlaufes",)}
DATEI = ROOT / "site" / "gruppen-titel.json"


def leerzeichen(s: str) -> str:
    """Das RIS setzt im Kurztitel teils doppelte Leerzeichen und ein Leerzeichen am Ende."""
    return re.sub(r"\s+", " ", s).strip()


def kurztitel(doc: dict) -> tuple[str, str] | None:
    """(Gesetzesnummer, Kurztitel) eines Bundesrecht-Dokuments (BrKons) oder None."""
    a = doc["Data"]["Metadaten"].get("Bundesrecht")
    if not a:
        return None
    return a["BrKons"]["Gesetzesnummer"], leerzeichen(a.get("Kurztitel") or "")


def seite(suchwort: str, stichtag: str, nr: int, cache: Path) -> tuple[int, list[tuple[str, str]]]:
    """Eine Ergebnisseite (aus dem Cache oder dem RIS): Trefferzahl und (Gesetzesnummer, Kurztitel) je Dokument."""
    f = cache / f"{suchwort}-{stichtag}-{nr:03d}.json"
    if f.exists():
        d = json.loads(f.read_text(encoding="utf-8"))
        return d["treffer"], [tuple(p) for p in d["titel"]]
    import ris

    treffer, docs = ris.abfrage("Bundesrecht", {"Applikation": "BrKons", "Titel": suchwort, "Fassung.FassungVom": stichtag,
                                                "DokumenteProSeite": "OneHundred", "Seitennummer": nr})
    titel = [p for p in (kurztitel(d) for d in docs) if p]
    cache.mkdir(parents=True, exist_ok=True)
    f.write_text(json.dumps({"treffer": treffer, "titel": titel}, ensure_ascii=False), encoding="utf-8")
    return treffer, titel


def holen(cache: Path, root: Path = ROOT) -> dict[str, str]:
    gruppen = {g["id"]: g for g in gesetzesgruppen.laden(root)}
    umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))
    zu = gesetzesgruppen.zuordnen(umfang["gesetze"], list(gruppen.values()))
    aus: dict[str, str] = {}
    for gid, wort in SUCHE.items():
        gesucht = {nr for (kreis, nr), g in zu.items() if g == gid and kreis == "Bund"}
        gefunden: dict[str, str] = {}
        for suchwort in wort:
            nr, treffer = 1, 1
            while (nr - 1) * 100 < treffer:
                treffer, titel = seite(suchwort, umfang["stand"], nr, cache)
                for gnr, t in titel:
                    if gnr in gesucht:
                        gefunden.setdefault(gnr, t)
                nr += 1
        fehlt = sorted(gesucht - set(gefunden))
        if fehlt:
            print(f"Hinweis: {gid}: kein voller Titel für {len(fehlt)} Einträge ({', '.join(fehlt[:5])}), der gekürzte bleibt", file=sys.stderr)
        aus.update({f"Bund|{k}": v for k, v in gefunden.items()})
    return dict(sorted(aus.items()))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--cache", type=Path, default=ROOT / ".ris-cache" / "gruppen-titel")
    a = ap.parse_args()
    daten = holen(a.cache)
    DATEI.write_text(json.dumps(daten, ensure_ascii=False, indent=0) + "\n", encoding="utf-8")
    print(f"{len(daten)} Titel nach {DATEI.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
