#!/usr/bin/env python3
"""Abruf und Registerpflege für Verwaltungsrichtlinien (erste Gruppe: BMF-Findok).

Richtlinienverzeichnis anzeigen:
    python3 tools/richtlinien.py verzeichnis [--gruppe bmf-findok] [--materie Steuer]

Einzelne Randzahl abrufen (mit --speichern ins Register schreiben):
    python3 tools/richtlinien.py rz "EStR 2000" 6103e
    python3 tools/richtlinien.py rz "EStR 2000" 6103e --fassung 2025-05-08
    python3 tools/richtlinien.py rz "EStR 2000" 6103e --speichern --datei AustrianLawLean/EStG/Wertpapiere.lean

Register: `quellen/richtlinien/gruppen.json` und `quellen/richtlinien/<gruppe>.json`.
Zwischenspeicher: `.richtlinien-cache/` (gitignoriert).
Nur Standardbibliothek, keine externen Abhängigkeiten. Inoffiziell, keine Rechtsauskunft.
"""

from __future__ import annotations

import argparse
import datetime
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import richtlinien_findok  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
QUELLEN_DIR = ROOT / "quellen" / "richtlinien"
GRUPPEN_DATEI = QUELLEN_DIR / "gruppen.json"
STANDARD_GRUPPE = "bmf-findok"

ADAPTER = {
    "findok": richtlinien_findok,
}


def slug(text: str) -> str:
    """Bildet einen stabilen ASCII-Slug (z. B. 'EStR 2000' -> 'estr-2000')."""
    s = text.strip().lower()
    for alt, neu in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        s = s.replace(alt, neu)
    s = re.sub(r"[^a-z0-9]+", "-", s).strip("-")
    return s


def eintrag_id(gruppe: str, richtlinie: str, rz: str) -> str:
    """Register-ID nach Konzept Abschnitt 5a, z. B. 'bmf-findok/estr-2000/rz-6103e'."""
    return f"{gruppe}/{slug(richtlinie)}/rz-{rz.strip().lower()}"


def lade_gruppen(pfad: Path | None = None) -> list[dict]:
    datei = pfad if pfad is not None else GRUPPEN_DATEI
    if not datei.is_file():
        raise FileNotFoundError(f"Gruppendatei fehlt: {datei}")
    return json.loads(datei.read_text(encoding="utf-8"))


def finde_gruppe(gruppe_id: str, pfad: Path | None = None) -> dict:
    for g in lade_gruppen(pfad):
        if g.get("id") == gruppe_id:
            return g
    raise SystemExit(f"Unbekannte Richtliniengruppe: {gruppe_id!r}")


def adapter_fuer_gruppe(gruppe: dict):
    name = gruppe.get("adapter")
    if name not in ADAPTER:
        raise SystemExit(f"Kein Adapter für {name!r} (Gruppe {gruppe.get('id')!r}).")
    return ADAPTER[name]


def register_pfad(gruppe_id: str, quellen_dir: Path | None = None) -> Path:
    basis = quellen_dir if quellen_dir is not None else QUELLEN_DIR
    return basis / f"{gruppe_id}.json"


def lade_register(pfad: Path) -> list[dict]:
    if not pfad.is_file():
        return []
    daten = json.loads(pfad.read_text(encoding="utf-8"))
    if not isinstance(daten, list):
        raise ValueError(f"Register {pfad} muss eine JSON-Liste sein.")
    return daten


def baue_registereintrag(
    gruppe_id: str,
    daten: dict,
    dateien: list[str] | None = None,
) -> dict:
    """Formt das Adapter-Ergebnis in das Registerschema nach Abschnitt 5a."""
    rz = daten["stelle"]["rz"]
    eid = eintrag_id(gruppe_id, daten["richtlinie"], rz)
    return {
        "id": eid,
        "gruppe": gruppe_id,
        "art": daten.get("art", "richtlinie"),
        "richtlinie": daten["richtlinie"],
        "titel": daten["titel"],
        "stelle": dict(daten["stelle"]),
        "fassung": dict(daten["fassung"]),
        "kapitelfassung": dict(daten["kapitelfassung"]),
        "kennung": dict(daten["kennung"]),
        "url": daten["url"],
        "abgerufen": daten["abgerufen"],
        "abgerufen_ueber": daten.get("abgerufen_ueber", "json"),
        "hash": daten["hash"],
        "hash_art": daten["hash_art"],
        "wortlaut": daten["wortlaut"],
        "wortlaut_vollstaendig": bool(daten.get("wortlaut_vollstaendig", True)),
        "status": daten.get("status", "gilt"),
        "dateien": sorted(set(dateien or [])),
    }


def speichere_eintrag(pfad: Path, eintrag: dict) -> dict:
    """Fügt einen Eintrag ins Register ein oder aktualisiert ihn unter Erhalt von `dateien`."""
    eintraege = lade_register(pfad)
    neu = dict(eintrag)
    gefunden = False
    for i, alt in enumerate(eintraege):
        if alt.get("id") == neu["id"]:
            zusammen = sorted(set(alt.get("dateien") or []) | set(neu.get("dateien") or []))
            neu["dateien"] = zusammen
            eintraege[i] = neu
            gefunden = True
            break
    if not gefunden:
        eintraege.append(neu)
    eintraege.sort(key=lambda e: e.get("id", ""))
    pfad.parent.mkdir(parents=True, exist_ok=True)
    pfad.write_text(
        json.dumps(eintraege, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    return neu


def quellenzeile(gruppe: dict, abgerufen: str, fassung_ab: str | None = None) -> str:
    """Einheitliche Quellenzeile für die Ausgabe (wie in tools/ris.py)."""
    name = gruppe.get("namensnennung") or gruppe.get("name") or gruppe.get("id")
    lizenz = gruppe.get("lizenz")
    teile = [name]
    if lizenz:
        teile.append(f"Lizenz: {lizenz} (data.gv.at)")
    teile.append(f"abgerufen am {abgerufen}")
    if fassung_ab:
        teile.append(f"Fassung ab {fassung_ab}")
    return ", ".join(teile) + "."


# --- Unterbefehle -----------------------------------------------------------------------------


def cmd_verzeichnis(args: argparse.Namespace) -> int:
    gruppe = finde_gruppe(args.gruppe, Path(args.gruppen_datei) if args.gruppen_datei else None)
    adapter = adapter_fuer_gruppe(gruppe)
    heute = args.heute or datetime.date.today().isoformat()
    liste = adapter.verzeichnis(materie=args.materie, heute=heute)

    nach_materie: dict[str, list[dict]] = {}
    for item in liste:
        nach_materie.setdefault(item["materie"], []).append(item)

    gesamt = 0
    for materie_name, eintraege in nach_materie.items():
        print(f"{materie_name} ({len(eintraege)}):")
        for e in eintraege:
            af = e.get("aktuelle_fassung") or {}
            nr = af.get("nr")
            ab = af.get("gilt_ab") or "?"
            n_fsg = e.get("anzahl_fassungen", 0)
            print(
                f"  {e['richtlinie']:<14}  Fsg {nr if nr is not None else '?':>3} "
                f"(ab {ab}, {n_fsg} Fassungen)  {e['titel']}"
            )
            gesamt += 1
        print()

    print(f"Gesamt: {gesamt} Einträge ({adapter.abfragen_anzahl()} HTTP-Abfrage(n)).")
    print(quellenzeile(gruppe, heute))
    return 0


def cmd_rz(args: argparse.Namespace) -> int:
    gruppe = finde_gruppe(args.gruppe, Path(args.gruppen_datei) if args.gruppen_datei else None)
    adapter = adapter_fuer_gruppe(gruppe)
    heute = args.heute or datetime.date.today().isoformat()

    daten = adapter.hole(args.richtlinie, args.rz, fassung=args.fassung, heute=heute)
    eintrag = baue_registereintrag(gruppe["id"], daten, dateien=args.datei)

    fsg = eintrag["fassung"]
    kap = eintrag["kapitelfassung"]
    print(f"{eintrag['richtlinie']} Rz {eintrag['stelle']['rz']} — {eintrag['stelle']['kapitel']}")
    print(f"Titel:          {eintrag['titel']}")
    fsg_nr = fsg.get("nr")
    fsg_ab = fsg.get("gilt_ab") or "?"
    fsg_gz = fsg.get("gz") or "?"
    fsg_seit = fsg.get("in_findok_seit") or "?"
    print(f"Fassung:        Nr. {fsg_nr if fsg_nr is not None else '?'}, gültig ab {fsg_ab}, GZ {fsg_gz} (in Findok seit {fsg_seit})")
    print(f"Kapitelfassung: gültig ab {kap.get('gilt_ab') or '?'}")
    print(f"Abgerufen:      {eintrag['abgerufen']} ({eintrag['abgerufen_ueber']}, {adapter.abfragen_anzahl()} HTTP-Abfrage(n))")
    print(f"Hash ({eintrag['hash_art']}): {eintrag['hash']}")
    print(f"Link (Segment): {eintrag['url']}")
    if daten.get("url_fassung"):
        print(f"Link (Fassung): {daten['url_fassung']}")
    print()
    print(eintrag["wortlaut"])
    print()
    print(quellenzeile(gruppe, eintrag["abgerufen"], fsg.get("gilt_ab")))

    if args.speichern:
        reg_pfad = Path(args.register) if args.register else register_pfad(gruppe["id"])
        gespeichert = speichere_eintrag(reg_pfad, eintrag)
        print(f"Gespeichert: {gespeichert['id']} -> {reg_pfad}")
    return 0


def baue_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="richtlinien.py",
        description="Abruf und Registerpflege für Verwaltungsrichtlinien (BMF-Findok).",
    )
    sub = parser.add_subparsers(dest="befehl", required=True)

    p_verz = sub.add_parser("verzeichnis", help="Richtlinienverzeichnis einer Gruppe anzeigen.")
    p_verz.add_argument("--gruppe", default=STANDARD_GRUPPE, help=f"Gruppen-ID (Standard: {STANDARD_GRUPPE})")
    p_verz.add_argument("--materie", help="Optionaler Filter nach Materie (z. B. Steuer, Zoll)")
    p_verz.add_argument("--gruppen-datei", help=argparse.SUPPRESS)
    p_verz.add_argument("--heute", help=argparse.SUPPRESS)
    p_verz.set_defaults(func=cmd_verzeichnis)

    p_rz = sub.add_parser("rz", help="Einzelne Randzahl abrufen und optional im Register speichern.")
    p_rz.add_argument("richtlinie", help='Kürzel der Richtlinie, z. B. "EStR 2000"')
    p_rz.add_argument("rz", help='Randzahl, z. B. 6103e oder 6639')
    p_rz.add_argument("--gruppe", default=STANDARD_GRUPPE, help=f"Gruppen-ID (Standard: {STANDARD_GRUPPE})")
    p_rz.add_argument("--fassung", help="Fassungsdatum (YYYY-MM-DD / DD.MM.YYYY) oder Fassungsnummer")
    p_rz.add_argument("--speichern", action="store_true", help="Eintrag ins Register schreiben")
    p_rz.add_argument("--datei", action="append", default=[], help="Lean-Datei für das Feld `dateien` (wiederholbar)")
    p_rz.add_argument("--register", help="Alternativer Pfad zur Register-JSON-Datei")
    p_rz.add_argument("--gruppen-datei", help=argparse.SUPPRESS)
    p_rz.add_argument("--heute", help=argparse.SUPPRESS)
    p_rz.set_defaults(func=cmd_rz)

    return parser


def main(argv: list[str] | None = None) -> int:
    parser = baue_parser()
    args = parser.parse_args(argv)
    try:
        return args.func(args)
    except (LookupError, ValueError, FileNotFoundError, RuntimeError) as exc:
        print(f"Fehler: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
