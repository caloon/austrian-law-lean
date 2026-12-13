#!/usr/bin/env python3
"""Abruf und Registerpflege für Verwaltungsrichtlinien (erste Gruppe: BMF-Findok).

Richtlinienverzeichnis anzeigen:
    python3 tools/richtlinien.py verzeichnis [--gruppe bmf-findok] [--materie Steuer]

Einzelne Randzahl abrufen (mit --speichern ins Register schreiben):
    python3 tools/richtlinien.py rz "EStR 2000" 6103e
    python3 tools/richtlinien.py rz "EStR 2000" 6103e --fassung 2025-05-08
    python3 tools/richtlinien.py rz "EStR 2000" 6103e --speichern --datei AustrianLawLean/EStG/Wertpapiere.lean

Register gegen die Quelle prüfen (nie im Gate, nie im CI; Hash wird nur mit --uebernehmen überschrieben):
    python3 tools/richtlinien.py pruefen [--gruppe bmf-findok] [--richtlinie "EStR 2000"]
    python3 tools/richtlinien.py pruefen --speichern
    python3 tools/richtlinien.py pruefen --uebernehmen bmf-findok/estr-2000/rz-6103e

Register: `quellen/richtlinien/gruppen.json` und `quellen/richtlinien/<gruppe>.json`.
Zwischenspeicher: `.richtlinien-cache/` (gitignoriert).
Nur Standardbibliothek, keine externen Abhängigkeiten. Inoffiziell, keine Rechtsauskunft.
"""

from __future__ import annotations

import argparse
import datetime
import difflib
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


def schreibe_register(pfad: Path, eintraege: list[dict]) -> None:
    """Schreibt das Register sortiert nach `id` als formatiertes JSON."""
    sortiert = sorted(eintraege, key=lambda e: e.get("id", ""))
    pfad.parent.mkdir(parents=True, exist_ok=True)
    pfad.write_text(
        json.dumps(sortiert, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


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
    schreibe_register(pfad, eintraege)
    return neu


def _text_zu_diff_zeilen(text: str) -> list[str]:
    """Zerlegt einen normalisierten Wortlaut für einen lesbaren Zeilen-Diff (nach Zeilen oder Sätzen)."""
    if not text:
        return []
    if "\n" in text:
        return text.splitlines()
    return [s for s in re.split(r"(?<=[.!?])\s+", text.strip()) if s]


def zeilen_diff(alt: str, neu: str, *, von_label: str = "register", zu_label: str = "aktuell") -> list[str]:
    """Erzeugt einen Unified-Diff zwischen altem und neuem Wortlaut."""
    return list(
        difflib.unified_diff(
            _text_zu_diff_zeilen(alt),
            _text_zu_diff_zeilen(neu),
            fromfile=von_label,
            tofile=zu_label,
            lineterm="",
        )
    )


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


def _pruefe_adapter(adapter, eintraege: list[dict], *, heute: str) -> list[dict]:
    """Ruft die kapitelgruppierte Prüfung des Adapters (oder Fallback über `hole`) auf."""
    if hasattr(adapter, "pruefe_eintraege"):
        return adapter.pruefe_eintraege(eintraege, heute=heute)
    ergebnisse = []
    for eintrag in eintraege:
        rl = eintrag.get("richtlinie", "")
        rz = (eintrag.get("stelle") or {}).get("rz", "")
        try:
            neu = adapter.hole(rl, rz, heute=heute)
            alt_ab = (eintrag.get("fassung") or {}).get("gilt_ab")
            neu_ab = (neu.get("fassung") or {}).get("gilt_ab")
            hat_neue = bool(alt_ab and neu_ab and neu_ab > alt_ab)
            if neu.get("hash") == eintrag.get("hash"):
                status = "fassung_neuer" if hat_neue else "gilt"
            else:
                status = "geaendert"
            ergebnisse.append({
                "eintrag": eintrag,
                "status": status,
                "hat_neue_fassung": hat_neue,
                "aktuelle_fassung": neu.get("fassung"),
                "neu": neu,
                "fehler": None,
            })
        except LookupError as exc:
            ergebnisse.append({
                "eintrag": eintrag,
                "status": "entfallen",
                "hat_neue_fassung": False,
                "aktuelle_fassung": None,
                "neu": None,
                "fehler": str(exc),
            })
        except Exception as exc:  # noqa: BLE001
            ergebnisse.append({
                "eintrag": eintrag,
                "status": "unlesbar",
                "hat_neue_fassung": False,
                "aktuelle_fassung": None,
                "neu": None,
                "fehler": str(exc),
            })
    return ergebnisse


def cmd_pruefen(args: argparse.Namespace) -> int:
    gruppen_pfad = Path(args.gruppen_datei) if args.gruppen_datei else None
    heute = args.heute or datetime.date.today().isoformat()
    uebernehmen_ids = set(args.uebernehmen or [])
    uebernommen_gesehen: set[str] = set()

    if args.gruppe:
        gruppen = [finde_gruppe(args.gruppe, gruppen_pfad)]
    elif args.register:
        gruppen = [finde_gruppe(STANDARD_GRUPPE, gruppen_pfad)]
    else:
        gruppen = lade_gruppen(gruppen_pfad)

    if args.register and len(gruppen) != 1:
        raise ValueError("--register darf nur mit genau einer Gruppe verwendet werden.")

    rl_filter = args.richtlinie.strip().lower() if args.richtlinie else None

    gesamt_geprueft = 0
    zaehler = {"gilt": 0, "fassung_neuer": 0, "geaendert": 0, "entfallen": 0, "unlesbar": 0}
    uebernommen_anzahl = 0
    ungeloest = 0
    fehler_flag = False

    for gruppe in gruppen:
        gid = gruppe["id"]
        reg_pfad = Path(args.register) if args.register else register_pfad(gid)
        alle_eintraege = lade_register(reg_pfad)
        if not alle_eintraege:
            if args.gruppe or args.register:
                print(f"Gruppe {gid}: keine Registereinträge in {reg_pfad}.")
            continue

        auswahl = [
            e for e in alle_eintraege
            if rl_filter is None or str(e.get("richtlinie") or "").strip().lower() == rl_filter
        ]
        if not auswahl:
            continue

        adapter = adapter_fuer_gruppe(gruppe)
        abfragen_vorher = adapter.abfragen_anzahl()
        ergebnisse = _pruefe_adapter(adapter, auswahl, heute=heute)
        abfragen_diff = adapter.abfragen_anzahl() - abfragen_vorher

        print(f"Gruppe {gid} ({len(auswahl)} Stelle(n), {abfragen_diff} HTTP-Abfrage(n)):")
        aktualisiert_nach_id: dict[str, dict] = {}

        for erg in ergebnisse:
            eintrag = erg["eintrag"]
            eid = eintrag.get("id", "?")
            rl = eintrag.get("richtlinie", "?")
            rz = (eintrag.get("stelle") or {}).get("rz", "?")
            status = erg["status"]
            neu = erg.get("neu")
            akt_fsg = erg.get("aktuelle_fassung") or {}
            akt_ab = akt_fsg.get("gilt_ab") or "?"
            hat_neue = bool(erg.get("hat_neue_fassung"))
            gesamt_geprueft += 1
            zaehler[status] = zaehler.get(status, 0) + 1

            will_uebernehmen = eid in uebernehmen_ids
            if will_uebernehmen:
                uebernommen_gesehen.add(eid)

            if status == "gilt":
                suffix = ""
                if will_uebernehmen and neu is not None:
                    aktualisiert_nach_id[eid] = baue_registereintrag(gid, neu, dateien=eintrag.get("dateien"))
                    uebernommen_anzahl += 1
                    suffix = " -> übernommen"
                elif args.speichern:
                    kopie = dict(eintrag)
                    kopie["abgerufen"] = heute
                    kopie["status"] = "gilt"
                    aktualisiert_nach_id[eid] = kopie
                print(f"  [OK]        {eid} ({rl} Rz {rz}): unverändert{suffix}")

            elif status == "fassung_neuer":
                suffix = ""
                if will_uebernehmen and neu is not None:
                    aktualisiert_nach_id[eid] = baue_registereintrag(gid, neu, dateien=eintrag.get("dateien"))
                    uebernommen_anzahl += 1
                    suffix = " -> übernommen (neue Fassung gespeichert)"
                elif args.speichern:
                    kopie = dict(eintrag)
                    kopie["abgerufen"] = heute
                    kopie["status"] = "fassung_neuer"
                    aktualisiert_nach_id[eid] = kopie
                print(f"  [HINWEIS]   {eid} ({rl} Rz {rz}): unverändert (neue Fassung ab {akt_ab}){suffix}")

            elif status == "geaendert":
                grund = (
                    f"neue Fassung ab {akt_ab}"
                    if hat_neue
                    else f"gleiche Fassung ab {akt_ab} — stille Korrektur?"
                )
                suffix = ""
                if will_uebernehmen and neu is not None:
                    aktualisiert_nach_id[eid] = baue_registereintrag(gid, neu, dateien=eintrag.get("dateien"))
                    uebernommen_anzahl += 1
                    suffix = " -> übernommen (Hash und Wortlaut aktualisiert)"
                else:
                    ungeloest += 1
                    if args.speichern:
                        kopie = dict(eintrag)
                        kopie["abgerufen"] = heute
                        kopie["status"] = "geaendert"
                        aktualisiert_nach_id[eid] = kopie
                print(f"  [GEÄNDERT]  {eid} ({rl} Rz {rz}): GEÄNDERT ({grund}){suffix}")
                alt_text = eintrag.get("wortlaut") or ""
                neu_text = (neu or {}).get("wortlaut") or ""
                diff_zeilen = zeilen_diff(alt_text, neu_text)
                for dz in diff_zeilen:
                    print(f"    {dz}")

            elif status == "entfallen":
                ungeloest += 1
                if will_uebernehmen:
                    print(
                        f"Fehler: {eid} ist ENTFALLEN und kann nicht mit --uebernehmen aktualisiert werden.",
                        file=sys.stderr,
                    )
                    fehler_flag = True
                elif args.speichern:
                    kopie = dict(eintrag)
                    kopie["abgerufen"] = heute
                    kopie["status"] = "entfallen"
                    aktualisiert_nach_id[eid] = kopie
                fsg_hinweis = f" (neue Fassung ab {akt_ab})" if hat_neue else ""
                print(f"  [ENTFALLEN] {eid} ({rl} Rz {rz}): ENTFALLEN{fsg_hinweis}")
                if erg.get("fehler"):
                    print(f"    {erg['fehler']}")
                alt_text = eintrag.get("wortlaut") or ""
                for dz in zeilen_diff(alt_text, ""):
                    print(f"    {dz}")

            else:
                ungeloest += 1
                if will_uebernehmen:
                    print(
                        f"Fehler: {eid} ist UNLESBAR und kann nicht mit --uebernehmen aktualisiert werden.",
                        file=sys.stderr,
                    )
                    fehler_flag = True
                elif args.speichern:
                    kopie = dict(eintrag)
                    kopie["status"] = "unlesbar"
                    aktualisiert_nach_id[eid] = kopie
                print(f"  [FEHLER]    {eid} ({rl} Rz {rz}): UNLESBAR ({erg.get('fehler') or 'Abruffehler'})")

        if aktualisiert_nach_id:
            neue_liste = [
                aktualisiert_nach_id.get(e.get("id", ""), e)
                for e in alle_eintraege
            ]
            schreibe_register(reg_pfad, neue_liste)
            print(f"  Register aktualisiert: {reg_pfad} ({len(aktualisiert_nach_id)} Eintrag/Einträge)")

        print(quellenzeile(gruppe, heute))

    unbekannte = sorted(uebernehmen_ids - uebernommen_gesehen)
    if unbekannte:
        print(
            f"Fehler: --uebernehmen nennt unbekannte oder nicht geprüfte Register-ID(s): {', '.join(unbekannte)}",
            file=sys.stderr,
        )
        fehler_flag = True

    print(
        f"Ergebnis: {gesamt_geprueft} geprüft, {zaehler['gilt']} unverändert, "
        f"{zaehler['fassung_neuer']} neue Fassung (Text unverändert), "
        f"{zaehler['geaendert']} GEÄNDERT, {zaehler['entfallen']} ENTFALLEN, "
        f"{zaehler['unlesbar']} unlesbar"
        + (f", {uebernommen_anzahl} übernommen" if uebernommen_anzahl else "")
        + "."
    )
    return 1 if (ungeloest > 0 or fehler_flag) else 0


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

    p_pruef = sub.add_parser(
        "pruefen",
        help="Registerstellen gegen die Quelle prüfen (Fassung, Hash, Zeilen-Diff; nie im Gate/CI).",
    )
    p_pruef.add_argument("--gruppe", help="Nur diese Gruppen-ID prüfen (Standard: alle Gruppen)")
    p_pruef.add_argument("--richtlinie", help='Optionaler Filter nach Richtlinie, z. B. "EStR 2000"')
    p_pruef.add_argument(
        "--uebernehmen",
        action="append",
        default=[],
        metavar="ID",
        help="Register-ID, deren neuer Hash/Wortlaut/Fassung bewusst übernommen wird (wiederholbar)",
    )
    p_pruef.add_argument(
        "--speichern",
        action="store_true",
        help="Abrufdatum und Status ins Register schreiben (Hash bleibt ohne --uebernehmen unverändert)",
    )
    p_pruef.add_argument("--register", help="Alternativer Pfad zur Register-JSON-Datei")
    p_pruef.add_argument("--gruppen-datei", help=argparse.SUPPRESS)
    p_pruef.add_argument("--heute", help=argparse.SUPPRESS)
    p_pruef.set_defaults(func=cmd_pruefen)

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
