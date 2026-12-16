#!/usr/bin/env python3
"""Laden und Speichern des Rechtsstands (`stand/`, früher eine Datei `stand.json`).

Der Stand liegt je Gesetz in einer eigenen Datei, damit parallele Arbeit an verschiedenen Gesetzen beim Merge nicht in
derselben Datei landet (Merge-Treiber `tools/merge_stand.py` je Datei, `.gitattributes`: `stand/*.json merge=stand`):

    stand/kopf.json                      hinweis, stand, geprueft, offen
    stand/<Kurz-ASCII>-<Gesetzesnummer>.json
                                         {"land"?, "gesetzesnummer", "normen", "judikatur", "abdeckung"} eines Gesetzes
    stand/judikatur-allgemein.json       Judikatur, deren `norm` keinem Gesetz eindeutig zuzuordnen ist

Ein Gesetz ist (land, gesetzesnummer): Landesgesetze verschiedener Länder können dieselbe Gesetzesnummer haben. Diese
beiden Felder stehen im Kopf der Datei, der Dateiname ist nur zum Lesen da und bleibt beim Speichern erhalten. Eine neue
Datei bekommt den häufigsten `kurz` ihrer Normen (Umlaute umschrieben, alles außer Buchstaben und Ziffern wird `-`).
`judikatur` kommt zum Gesetz, dessen `kurz` am Anfang von `norm` steht (der längste passende; auch ohne Jahreszahl am
Ende, etwa „VerG“ für „VerG 2002“), wenn dieser `kurz` genau ein Gesetz bezeichnet, sonst nach `judikatur-allgemein.json`.

Für die Werkzeuge sieht der Stand aus wie früher die eine Datei (`laden()` gibt das Gesamtobjekt mit `normen`,
`judikatur`, `abdeckung` und den Kopffeldern), und `speichern()` verteilt ein so geändertes Objekt wieder auf die
Dateien (nur geänderte werden geschrieben, leere entfernt). Reihenfolge: Dateien nach Namen, darin die Reihenfolge der
Datei. Ein Pfad, der auf eine einzelne JSON-Datei zeigt (Tests, `ris.py stand --datei`), wird wie früher gelesen und
geschrieben.

    python3 tools/stand_daten.py teilen [--aus stand.json]   # einmalig: stand.json → stand/ (stand.json wird gelöscht)
    python3 tools/stand_daten.py pruefen                     # Gate: Zuordnung und Format stimmen, kein stand.json mehr
    python3 tools/stand_daten.py zusammen [--aus DATEI]      # Gesamtobjekt als eine Datei ausgeben (Webseite, Vergleich)
"""

from __future__ import annotations

import collections
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VERZEICHNIS = "stand"
KOPF = "kopf.json"
ALLGEMEIN = "judikatur-allgemein.json"
LISTEN = ("normen", "judikatur", "abdeckung")
KOPFFELDER_DATEI = ("land", "gesetzesnummer")   # Kopf einer Gesetzesdatei


def formatieren(daten) -> str:
    """Format aller Stand-Dateien (wie früher stand.json); der Merge-Treiber schreibt genauso."""
    return json.dumps(daten, indent=2, ensure_ascii=False) + "\n"


def _ascii(text: str) -> str:
    for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("Ä", "Ae"), ("Ö", "Oe"), ("Ü", "Ue"), ("ß", "ss")):
        text = text.replace(a, b)
    return re.sub(r"[^A-Za-z0-9]+", "-", text).strip("-") or "Gesetz"


def _gesetz(x: dict) -> tuple:
    return (x.get("land"), str(x.get("gesetzesnummer") or ""))


# --- Lesen ---------------------------------------------------------------------------------------------------------------

def _zusammensetzen(dateien: list[tuple[str, dict]]) -> dict:
    """Gesamtobjekt aus (Name, Inhalt) der Dateien von stand/ (Reihenfolge nach Namen)."""
    erg: dict = {}
    kopf = next((d for n, d in dateien if n == KOPF), {})
    erg.update(kopf)
    for f in LISTEN:
        erg[f] = []
    for name, d in sorted(dateien):
        if name == KOPF:
            continue
        for f in LISTEN:
            erg[f].extend(d.get(f, []))
    return erg


def _verzeichnis(pfad: Path | str | None) -> tuple[Path, bool]:
    """(Pfad, ist_einzeldatei): ein Repo-Wurzelverzeichnis (stand/ darin), ein stand/-Verzeichnis oder eine Einzeldatei."""
    p = Path(pfad) if pfad is not None else ROOT
    if p.is_file() or p.suffix == ".json":
        return p, True
    if (p / VERZEICHNIS).is_dir() or not (p / "stand.json").exists():
        return (p / VERZEICHNIS if p.name != VERZEICHNIS else p), False
    return p / "stand.json", True   # Wurzel ohne stand/, aber mit altem stand.json (Tests, alte Kopien)


def dateien(pfad: Path | str | None = None) -> list[Path]:
    """Die JSON-Dateien des Stands (für Werkzeuge, die den Text durchsuchen)."""
    p, einzeln = _verzeichnis(pfad)
    return [p] if einzeln else sorted(p.glob("*.json"))


def laden(pfad: Path | str | None = None) -> dict:
    """Der ganze Stand als ein Objekt (wie früher stand.json)."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln:
        return json.loads(p.read_text(encoding="utf-8"))
    if not p.is_dir():
        raise FileNotFoundError(f"kein Stand in {p}")
    return _zusammensetzen([(f.name, json.loads(f.read_text(encoding="utf-8"))) for f in p.glob("*.json")])


def text(pfad: Path | str | None = None) -> str:
    """Rohtext aller Stand-Dateien hintereinander (für Suchen nach Dokumentnummern)."""
    return "".join(f.read_text(encoding="utf-8") for f in dateien(pfad))


def laden_rev(rev: str, wurzel: Path | str | None = None) -> dict:
    """Der Stand einer git-Revision; liest auch das alte stand.json (Revisionen vor der Aufteilung)."""
    cwd = Path(wurzel) if wurzel is not None else ROOT

    def git(*a: str, eingabe: str | None = None) -> str:
        return subprocess.run(["git", *a], cwd=cwd, capture_output=True, text=True, check=True, input=eingabe).stdout

    namen = [z for z in git("ls-tree", "--name-only", f"{rev}:{VERZEICHNIS}").splitlines() if z.endswith(".json")] \
        if subprocess.run(["git", "cat-file", "-e", f"{rev}:{VERZEICHNIS}"], cwd=cwd, capture_output=True).returncode == 0 else []
    if not namen:
        return json.loads(git("show", f"{rev}:stand.json"))
    # alle Dateien in einem Aufruf (git cat-file --batch); Inhalte als Bytes, weil die Größenangabe Bytes zählt
    r = subprocess.run(["git", "cat-file", "--batch"], cwd=cwd, capture_output=True, check=True,
                       input="".join(f"{rev}:{VERZEICHNIS}/{n}\n" for n in namen).encode())
    roh, pos, teile = r.stdout, 0, []
    for n in namen:
        kopf_ende = roh.index(b"\n", pos)
        groesse = int(roh[pos:kopf_ende].split()[2])
        teile.append((n, json.loads(roh[kopf_ende + 1:kopf_ende + 1 + groesse].decode("utf-8"))))
        pos = kopf_ende + 1 + groesse + 1
    return _zusammensetzen(teile)


# --- Verteilen und Speichern ---------------------------------------------------------------------------------------------

def _judikatur_ziele(normen: list[dict]) -> dict[str, tuple | None]:
    """Kurzname (und Kurzname ohne Jahreszahl am Ende) → Gesetz, None bei Mehrdeutigkeit."""
    ziele: dict[str, set] = collections.defaultdict(set)
    for n in normen:
        k = n.get("kurz")
        if not k:
            continue
        ziele[k].add(_gesetz(n))
    ohne_jahr: dict[str, set] = collections.defaultdict(set)
    for k, g in ziele.items():
        kurz = re.sub(r"\s+\d{4}$", "", k)
        if kurz != k:
            ohne_jahr[kurz] |= g
    for k, g in ohne_jahr.items():
        if k not in ziele:
            ziele[k] = g
    return {k: (next(iter(g)) if len(g) == 1 else None) for k, g in ziele.items()}


def judikatur_gesetz(norm: str, ziele: dict[str, tuple | None]) -> tuple | None:
    """Gesetz eines judikatur-Eintrags über den längsten Kurznamen am Anfang von `norm`; None, wenn keiner oder mehrdeutig."""
    for k in sorted(ziele, key=len, reverse=True):
        if norm.startswith(k) and (len(norm) == len(k) or not norm[len(k)].isalnum()):
            return ziele[k]
    return None


def verteilen(daten: dict, vorhandene_namen: dict[tuple, str] | None = None) -> dict[str, dict]:
    """Gesamtobjekt → {Dateiname: Inhalt}. `vorhandene_namen` (Gesetz → Dateiname) hält bestehende Namen fest."""
    namen = dict(vorhandene_namen or {})
    gesetze: dict[tuple, dict] = {}
    kurz_zaehler: dict[tuple, collections.Counter] = collections.defaultdict(collections.Counter)

    def fach(g: tuple) -> dict:
        if g not in gesetze:
            kopf = {"land": g[0]} if g[0] else {}
            gesetze[g] = {**kopf, "gesetzesnummer": g[1], "normen": [], "judikatur": [], "abdeckung": []}
        return gesetze[g]

    for n in daten.get("normen", []):
        g = _gesetz(n)
        fach(g)["normen"].append(n)
        if n.get("kurz"):
            kurz_zaehler[g][n["kurz"]] += 1
    for a in daten.get("abdeckung", []):
        g = _gesetz(a)
        fach(g)["abdeckung"].append(a)
        if a.get("kurz") and not kurz_zaehler[g]:
            kurz_zaehler[g][a["kurz"]] += 1
    ziele = _judikatur_ziele(daten.get("normen", []))
    allgemein = []
    for j in daten.get("judikatur", []):
        g = judikatur_gesetz(j.get("norm", ""), ziele)
        if g is None or g not in gesetze:
            allgemein.append(j)
        else:
            gesetze[g]["judikatur"].append(j)

    erg: dict[str, dict] = {KOPF: {k: v for k, v in daten.items() if k not in LISTEN}}
    vergeben = set()
    for g in sorted(gesetze, key=lambda g: (g[0] or "", g[1])):
        name = namen.get(g)
        if name is None:
            kurz = max(sorted(kurz_zaehler[g]), key=lambda k: kurz_zaehler[g][k]) if kurz_zaehler[g] else "Gesetz"
            name = f"{_ascii(kurz)}-{g[1]}.json"
            if name in vergeben or name in (KOPF, ALLGEMEIN):
                name = f"{_ascii(kurz)}-{_ascii(g[0] or 'Bund')}-{g[1]}.json"
        if name in vergeben:
            raise ValueError(f"Dateiname {name} doppelt vergeben ({g})")
        vergeben.add(name)
        inhalt = gesetze[g]
        erg[name] = {k: v for k, v in inhalt.items() if k in KOPFFELDER_DATEI or v}
    if allgemein:
        erg[ALLGEMEIN] = {"judikatur": allgemein}
    return erg


def _vorhandene_namen(verz: Path) -> dict[tuple, str]:
    namen = {}
    for f in verz.glob("*.json"):
        if f.name in (KOPF, ALLGEMEIN):
            continue
        try:
            d = json.loads(f.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(d, dict) and d.get("gesetzesnummer"):
            namen[_gesetz(d)] = f.name
    return namen


def speichern(daten: dict, pfad: Path | str | None = None) -> list[str]:
    """Verteilt das Gesamtobjekt auf die Dateien; schreibt nur geänderte, entfernt Dateien ohne Inhalt.
    Gibt die geschriebenen und entfernten Dateinamen zurück."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln:
        neu = formatieren(daten)
        if not p.exists() or p.read_text(encoding="utf-8") != neu:
            p.write_text(neu, encoding="utf-8")
            return [p.name]
        return []
    p.mkdir(parents=True, exist_ok=True)
    soll = verteilen(daten, _vorhandene_namen(p))
    geaendert = []
    for name, inhalt in soll.items():
        f = p / name
        neu = formatieren(inhalt)
        if not f.exists() or f.read_text(encoding="utf-8") != neu:
            f.write_text(neu, encoding="utf-8")
            geaendert.append(name)
    for f in p.glob("*.json"):
        if f.name not in soll:
            f.unlink()
            geaendert.append(f.name)
    return geaendert


# --- Prüfung (Gate) ------------------------------------------------------------------------------------------------------

def pruefen(wurzel: Path | str | None = None) -> list[str]:
    """Fehler: altes stand.json noch da, Datei nicht im Format, Eintrag in der falschen Datei, Kopf fehlt."""
    w = Path(wurzel) if wurzel is not None else ROOT
    fehler = []
    if (w / "stand.json").exists():
        fehler.append("stand.json gibt es nicht mehr (Stand liegt in stand/); Datei entfernen oder "
                      "`python3 tools/stand_daten.py teilen` (alter Branch)")
    verz = w / VERZEICHNIS
    if not verz.is_dir():
        return fehler + [f"{VERZEICHNIS}/ fehlt"]
    if not (verz / KOPF).exists():
        fehler.append(f"{VERZEICHNIS}/{KOPF} fehlt")
    roh = {}
    for f in sorted(verz.iterdir()):
        if f.suffix != ".json" or not f.is_file():
            fehler.append(f"{VERZEICHNIS}/{f.name}: nur .json-Dateien gehören hierher")
            continue
        t = f.read_text(encoding="utf-8")
        try:
            d = json.loads(t)
        except ValueError as e:
            fehler.append(f"{VERZEICHNIS}/{f.name}: kein gültiges JSON ({e})")
            continue
        if formatieren(d) != t:
            fehler.append(f"{VERZEICHNIS}/{f.name}: nicht im Format (json.dumps indent=2, ensure_ascii=False, Zeilenende)")
        if f.name not in (KOPF, ALLGEMEIN) and not (isinstance(d, dict) and d.get("gesetzesnummer")):
            fehler.append(f"{VERZEICHNIS}/{f.name}: Kopf mit gesetzesnummer fehlt")
        if not re.fullmatch(r"[A-Za-z0-9-]+\.json", f.name):
            fehler.append(f"{VERZEICHNIS}/{f.name}: Dateiname nur aus Buchstaben, Ziffern und - (keine Umlaute)")
        roh[f.name] = d
    if fehler:
        return fehler
    daten = _zusammensetzen(list(roh.items()))
    soll = verteilen(daten, _vorhandene_namen(verz))
    for name in sorted(set(soll) | set(roh)):
        if name not in roh:
            fehler.append(f"{VERZEICHNIS}/{name} fehlt (Einträge stehen in einer anderen Datei); "
                          "`python3 tools/stand_daten.py ordnen` verteilt sie richtig")
        elif name not in soll:
            fehler.append(f"{VERZEICHNIS}/{name}: kein Eintrag gehört hierher; `python3 tools/stand_daten.py ordnen`")
        elif soll[name] != roh[name]:
            fehler.append(f"{VERZEICHNIS}/{name}: Einträge gehören in andere Dateien oder Kopf passt nicht; "
                          "`python3 tools/stand_daten.py ordnen`")
    return fehler


def main(argv: list[str]) -> int:
    import argparse
    ap = argparse.ArgumentParser(prog="stand_daten.py", description=__doc__.split("\n\n")[0])
    ap.add_argument("befehl", choices=["teilen", "pruefen", "ordnen", "zusammen"])
    ap.add_argument("--aus", help="teilen/zusammen: Quelle (Datei stand.json oder Verzeichnis); Standard: Repo")
    ap.add_argument("--wurzel", default=str(ROOT), help="Repo-Wurzel (Standard: dieses Repo)")
    a = ap.parse_args(argv)
    w = Path(a.wurzel)
    if a.befehl == "teilen":
        quelle = Path(a.aus) if a.aus else w / "stand.json"
        daten = json.loads(quelle.read_text(encoding="utf-8"))
        geschrieben = speichern(daten, w / VERZEICHNIS)
        if (w / "stand.json").exists() and (not a.aus or quelle.resolve() == (w / "stand.json").resolve()):
            (w / "stand.json").unlink()
        zurueck = laden(w)
        for f in LISTEN:   # nichts verloren, nichts doppelt
            alt = sorted(json.dumps(x, sort_keys=True, ensure_ascii=False) for x in daten.get(f, []))
            neu = sorted(json.dumps(x, sort_keys=True, ensure_ascii=False) for x in zurueck.get(f, []))
            if alt != neu:
                print(f"FEHLER: {f} nach dem Teilen nicht gleich ({len(alt)} gegen {len(neu)})", file=sys.stderr)
                return 1
        print(f"{len(geschrieben)} Dateien in {VERZEICHNIS}/ geschrieben; {len(daten.get('normen', []))} Normen, "
              f"{len(daten.get('judikatur', []))} Judikatur, {len(daten.get('abdeckung', []))} Abdeckung")
        return 0
    if a.befehl == "ordnen":
        geschrieben = speichern(laden(w), w)
        print(f"{len(geschrieben)} Dateien geändert" + (": " + ", ".join(geschrieben[:10]) if geschrieben else ""))
        return 0
    if a.befehl == "zusammen":
        sys.stdout.write(formatieren(laden(Path(a.aus) if a.aus else w)))
        return 0
    fehler = pruefen(w)
    for f in fehler:
        print("FEHLER:", f)
    if not fehler:
        print(f"OK: {VERZEICHNIS}/ ({len(dateien(w))} Dateien)")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
