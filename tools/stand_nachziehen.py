#!/usr/bin/env python3
"""Angekündigte Fassungen (`bekannt`) zum geltenden Eintrag machen (`ris.py stand --nachziehen`, Issue #1160).

Im Rechtsstand (`stand/`) steht bei einer Norm mit angekündigter Fassung die geltende Dokumentnummer unter `dokumentnummer`
und die künftige unter `bekannt`. Ab dem Tag des Inkrafttretens ist die angekündigte Fassung die geltende. Dieses Modul stellt
das für einen Stichtag fest und zieht den Eintrag nach:

* `dokumentnummer` wird die Nummer der am Stichtag geltenden Fassung (laut RIS; dieselbe Abfrage wie bei `ris.py stand`:
  `ris.fassung` mit Fassung vom Stichtag), sofern sie unter `bekannt` steht;
* die bisherige `dokumentnummer` kommt unter `historisch`, die neue verschwindet aus `bekannt`;
* andere `bekannt`-Nummern, die laut Metadaten (Inkrafttretens- und Außerkrafttretensdatum des Dokuments im Zwischenspeicher
  `.ris-cache/NOR….html`) vor dem Stichtag ausgelaufen sind, kommen ebenfalls unter `historisch`; künftige und solche ohne
  Metadaten bleiben unter `bekannt` (mit Hinweis);
* `hash`, `hash_art`, `hash_stand` (gehören zur alten Fassung) werden entfernt, außer `hash_stand` liegt schon am oder nach dem
  Inkrafttreten der neuen Fassung (dann ist es der Hash der neuen Fassung; er wird nie überschrieben);
* `befristet`, das vor dem Inkrafttreten der neuen Fassung endete, gehört zur alten Fassung und wird entfernt.

Gilt die `dokumentnummer` schon („aktuell“, etwa ASGG § 7 und BAO § 86, die bewusst vorgezogen eingetragen wurden), räumt das Werkzeug
die vor dem Stichtag abgelaufenen `bekannt`-Nummern ebenfalls nach `historisch` (sonst bliebe der Eintrag dauerhaft unter `bekannt`
und bekäme nie einen Hash).

Ohne Metadaten (RIS nicht erreichbar, Bestimmung am Stichtag nicht gefunden) ändert das Werkzeug nichts und meldet den Fall
als „unentschieden“. Ohne RIS-Antwort entscheidet es nur mit ausdrücklichem `--offline` (dann nach dem Zwischenspeicher: die alte
Fassung ist abgelaufen, genau eine angekündigte gilt), und solche Einträge sind in der Liste gekennzeichnet. `--speichern` gilt nur
für den Stichtag heute (`ris.py stand --hash-nachtragen` hasht den Text von heute), `--datum` muss JJJJ-MM-TT sein.

Die Abfragen eines Tages merkt sich ein Tageszwischenspeicher (`.ris-cache/nachziehen/<Stichtag>.json`, gilt nur am Tag des Abrufs,
wird nach jeder Antwort geschrieben; ältere Dateien räumt das Werkzeug nach 14 Tagen weg). Fallen 3 Abfragen in Folge aus, bricht der
Lauf mit einer klaren Meldung ab (nichts geändert).

Nur Standardbibliothek.
"""

from __future__ import annotations

import datetime
import json
import os
import re
import sys
import time
import urllib.error
from pathlib import Path

_TOOLS = Path(__file__).resolve().parent
if str(_TOOLS) not in sys.path:
    sys.path.insert(0, str(_TOOLS))
import hoeflich  # noqa: E402
import ris  # noqa: E402
import stand_daten  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = _TOOLS.parent
PLATZHALTER = "9000-01-01"   # das RIS meldet unbefristete Normen mit 9000-01-01 oder 9999-12-31 als Außerkrafttreten
HASH_FELDER = ("hash", "hash_art", "hash_stand")
_DATUM_DE = re.compile(r"(\d{1,2})\.(\d{1,2})\.(\d{4})")
FEHLER_ABRUF = (hoeflich.AbrufFehler, urllib.error.URLError, TimeoutError, OSError)
FEHLER_IN_FOLGE = 3          # so viele ausgefallene Abfragen hintereinander beenden den Lauf
ZWISCHENSPEICHER_TAGE = 14   # Tageszwischenspeicher-Dateien, die älter sind, werden weggeräumt
_ISO_DATUM = re.compile(r"\d{4}-\d{2}-\d{2}")
_NOR = re.compile(r"NOR\d+$")
OHNE_ANTWORT = "ohne RIS-Antwort, nur Zwischenspeicher"


class Abbruch(SystemExit):
    """Der Lauf wird beendet (RIS nicht erreichbar, Abfragegrenze); es wird nichts gespeichert."""


class Fehlerzaehler:
    """Zählt ausgefallene Abfragen in Folge; `FEHLER_IN_FOLGE` hintereinander beenden den Lauf."""

    def __init__(self, grenze: int = FEHLER_IN_FOLGE):
        self.grenze, self.folge = grenze, 0

    def ok(self) -> None:
        self.folge = 0

    def fehler(self) -> None:
        self.folge += 1
        if self.folge >= self.grenze:
            raise Abbruch(f"RIS nicht erreichbar: {self.folge} Abfragen in Folge fehlgeschlagen. Abgebrochen, nichts geändert "
                          "(die bisherigen Antworten sind im Tageszwischenspeicher; später noch einmal aufrufen).")


def pruefe_datum(text: str) -> str:
    """Der Stichtag als streng geprüftes JJJJ-MM-TT; sonst SystemExit."""
    if not _ISO_DATUM.fullmatch(text or ""):
        raise SystemExit(f"--datum muss JJJJ-MM-TT sein (z. B. 2027-01-01), nicht „{text}“")
    try:
        datetime.date.fromisoformat(text)
    except ValueError:
        raise SystemExit(f"--datum {text} ist kein gültiges Datum (JJJJ-MM-TT)") from None
    return text


def _nor_html(nor: str) -> str | None:
    p = zwischenspeicher.finde(f"{nor}.html")
    return p.read_text(encoding="utf-8", errors="replace") if p else None


def _abschnitt_datum(roh: str, titel: str) -> str | None:
    m = re.search(rf"<h1[^>]*>{titel}</h1>\s*<p[^>]*>(.*?)</p>", roh, re.S)
    d = _DATUM_DE.search(m.group(1)) if m else None
    return f"{d.group(3)}-{int(d.group(2)):02d}-{int(d.group(1)):02d}" if d else None


def nor_daten(nor: str) -> tuple[str, str | None] | None:
    """(Inkrafttreten, letzter Tag der Geltung oder None bei unbefristet) laut Dokument im Zwischenspeicher; None ohne
    Metadaten (Dokument nicht im Zwischenspeicher oder ohne Inkrafttretensdatum). Es wird nichts abgefragt."""
    roh = _nor_html(nor)
    if roh is None:
        return None
    ab = _abschnitt_datum(roh, "Inkrafttretensdatum")
    if ab is None:
        return None
    bis = _abschnitt_datum(roh, "Außerkrafttretensdatum")
    return ab, (None if bis is None or bis >= PLATZHALTER else bis)


class Metadaten:
    """`nor_daten`, aber mit Nachholen: Fehlt das Dokument im Zwischenspeicher, holt es `gesamtfassung.nor_dokument` einmal
    (höflich, mit Pause; legt es in `.ris-cache/` ab). Offline wird nichts geholt. Ein Dokument, das sich nicht holen lässt,
    zählt als „keine Metadaten“."""

    def __init__(self, offline: bool = False, max_abfragen: int = 400, pause: float = 1.0, zaehler: Fehlerzaehler | None = None):
        self.offline, self.max_abfragen, self.pause = offline, max_abfragen, pause
        self.zaehler = zaehler or Fehlerzaehler()
        self.gemerkt: dict[str, tuple[str, str | None] | None] = {}

    def __call__(self, nor: str) -> tuple[str, str | None] | None:
        if nor in self.gemerkt:
            return self.gemerkt[nor]
        d = nor_daten(nor)
        if d is None and not self.offline and _NOR.match(nor):   # Landesdokumente gibt es unter der Bundesnormen-URL nicht
            import gesamtfassung  # noqa: E402  (lädt ris; erst hier, um die Importe klein zu halten)
            try:
                gesamtfassung.nor_dokument(nor, self.max_abfragen, self.pause)
                self.zaehler.ok()
            except gesamtfassung.LadeFehler as e:
                print(f"  Dokument {nor} nicht zu holen: {e}", file=sys.stderr)
                ursache = e.__cause__   # kein Dokument gefunden (404, kein Text) ist kein Netzfehler
                if ursache is not None and getattr(ursache, "status", None) != 404:
                    self.zaehler.fehler()
            except hoeflich.AbfragelimitFehler as e:
                raise Abbruch(f"{e} Abgebrochen, nichts geändert (--max-abfragen erhöhen oder später weitermachen).") from e
            except SystemExit as e:   # „Abfragegrenze erreicht“ aus nor_dokument
                raise Abbruch(f"{e} Abgebrochen, nichts geändert.") from e
            d = nor_daten(nor)
        self.gemerkt[nor] = d
        return d


# --- Abfragen (mit Tageszwischenspeicher) ----------------------------------------------------------------------------

class Quelle:
    """Die Fassung einer Norm am Stichtag aus dem RIS (`ris.fassung`), höchstens einmal je Norm und Tag. Der Tageszwischenspeicher
    (`.ris-cache/nachziehen/<Stichtag>.json`) gilt nur am Tag des Abrufs und wird nach jeder Antwort geschrieben."""

    def __init__(self, stichtag: str, offline: bool = False, frisch: bool = False, cache: bool = True,
                 heute: str | None = None, zaehler: Fehlerzaehler | None = None):
        self.stichtag = stichtag
        self.offline = offline
        self.heute = heute or datetime.date.today().isoformat()
        self.name = f"nachziehen/{stichtag}.json"
        self.pfad = zwischenspeicher.schreibziel() / self.name
        self.cache = cache
        self.zaehler = zaehler or Fehlerzaehler()
        self.gemerkt: dict[str, dict | None] = {}
        self.geaendert = False
        if cache and not frisch:
            p = self.pfad if self.pfad.is_file() else (zwischenspeicher.finde(self.name)
                                                       or zwischenspeicher.finde(f"NACHZIEHEN_{stichtag}.json"))   # ältere Lage
            if p is not None:
                try:
                    d = json.loads(p.read_text(encoding="utf-8"))
                    if d.get("abgerufen") == self.heute:
                        self.gemerkt = d.get("fassungen", {})
                except (OSError, json.JSONDecodeError):
                    pass

    @staticmethod
    def schluessel(n: dict) -> str:
        return f"{n.get('land') or ''}|{n['gesetzesnummer']}|{n['art']}|{n['nummer']}"

    def fassung(self, n: dict, datum: str | None = None) -> tuple[bool, dict | None]:
        """(Antwort liegt vor, Fassung oder None) am Stichtag oder an `datum`. Ohne Antwort (offline, Netzfehler) gibt es keine
        Metadaten."""
        k = self.schluessel(n) + (f"|{datum}" if datum else "")
        if k in self.gemerkt:
            return True, self.gemerkt[k]
        if self.offline:
            return False, None
        try:
            f = ris.fassung(n["gesetzesnummer"], n["art"], n["nummer"], datum or self.stichtag, n.get("land"),
                            {n["dokumentnummer"], *n.get("bekannt", [])})
        except hoeflich.AbfragelimitFehler as e:
            raise Abbruch(f"{e} Abgebrochen, nichts geändert (--max-abfragen erhöhen oder später weitermachen).") from e
        except (*FEHLER_ABRUF, SystemExit) as e:   # SystemExit: „RIS-Fehler“ aus ris.abfrage
            print(f"  Abfrage fehlgeschlagen ({n['kurz']} {n['art']} {n['nummer']}): {e}", file=sys.stderr)
            self.zaehler.fehler()
            return False, None
        self.zaehler.ok()
        self.gemerkt[k] = f
        self.geaendert = True
        self.speichern()
        return True, f

    def speichern(self) -> None:
        """Schreibt den Tageszwischenspeicher (über eine Zwischendatei, damit ein Abbruch ihn nie halb zurücklässt)."""
        if not (self.cache and self.geaendert):
            return
        try:
            self.pfad.parent.mkdir(parents=True, exist_ok=True)
            tmp = self.pfad.with_name(self.pfad.name + ".tmp")
            tmp.write_text(json.dumps({"abgerufen": self.heute, "fassungen": self.gemerkt}, ensure_ascii=False) + "\n",
                           encoding="utf-8")
            os.replace(tmp, self.pfad)
            self.geaendert = False
        except OSError:
            pass

    def alte_wegraeumen(self, tage: int = ZWISCHENSPEICHER_TAGE) -> int:
        """Löscht Tageszwischenspeicher-Dateien (dieses Werkzeugs: `nachziehen/*.json`, ältere Fassung: `NACHZIEHEN_*.json` im
        Wurzelverzeichnis), die älter als `tage` Tage sind. Gibt die Zahl gelöschter Dateien zurück."""
        if not self.cache:
            return 0
        grenze = time.time() - tage * 86400
        weg = 0
        wurzel = self.pfad.parent.parent
        for p in [*self.pfad.parent.glob("*.json"), *wurzel.glob("NACHZIEHEN_*.json")]:
            try:
                if p.stat().st_mtime < grenze:
                    p.unlink()
                    weg += 1
            except OSError:
                pass
        return weg


# --- Entscheiden und Anwenden -----------------------------------------------------------------------------------------

def _rueckfall(n: dict, stichtag: str, daten=nor_daten) -> dict | None:
    """Ohne RIS-Antwort: Die angekündigte Fassung, die laut Zwischenspeicher am Stichtag gilt, wenn die bisherige davor
    ausgelaufen ist und genau eine angekündigte gilt; sonst None."""
    alt = daten(n["dokumentnummer"])
    if alt is None or alt[1] is None or alt[1] >= stichtag:
        return None
    gilt = []
    for b in n.get("bekannt", []):
        d = daten(b)
        if d and d[0] <= stichtag and (d[1] is None or d[1] >= stichtag):
            gilt.append({"nor": b, "ab": d[0], "bis": d[1], "kundmachung": ""})
    return gilt[0] if len(gilt) == 1 else None


def _vortag(n: dict, f: dict, quelle: Quelle) -> str | None:
    """Die Dokumentnummer der Fassung am Tag vor dem Inkrafttreten von `f` (eine Abfrage mehr, im Tageszwischenspeicher);
    None, wenn sie sich nicht feststellen lässt."""
    try:
        tag = (datetime.date.fromisoformat(f["ab"]) - datetime.timedelta(days=1)).isoformat()
    except (KeyError, TypeError, ValueError):
        return None
    da, davor = quelle.fassung(n, tag)
    return davor["nor"] if da and davor is not None else None


def entscheide(n: dict, stichtag: str, quelle: Quelle, daten=nor_daten) -> tuple[str, dict | None, str]:
    """(Art, Fassung, Grund). Art: `nachziehen`, `aktuell` (dokumentnummer gilt), `vorgezogen` (dokumentnummer ist jünger als
    die geltende), `ohne` (nicht betroffen), `unentschieden` (keine Metadaten oder andere Fassung als bekannt).
    Ohne RIS-Antwort (Netzfehler, `--offline`) entscheidet nur ein ausdrücklich gewähltes `--offline`, und der Grund
    nennt es (`OHNE_ANTWORT`)."""
    if not n.get("bekannt"):
        return "ohne", None, ""
    if n.get("gilt_ab", "") > stichtag:
        return "ohne", None, f"gilt erst ab {n['gilt_ab']}"
    if n.get("ausser_kraft") and n["ausser_kraft"] <= stichtag:
        return "ohne", None, f"außer Kraft seit {n['ausser_kraft']}"
    da, f = quelle.fassung(n)
    if not da:
        r = _rueckfall(n, stichtag, daten)
        if r is None:
            return "unentschieden", None, "keine Metadaten (RIS nicht abgefragt, Zwischenspeicher ohne Daten)"
        if not quelle.offline:
            return "unentschieden", None, (f"RIS nicht erreichbar; nach dem Zwischenspeicher gälte {r['nor']}, das wird nur mit "
                                           "ausdrücklichem --offline übernommen")
        return "nachziehen", r, OHNE_ANTWORT
    if f is None:
        return "unentschieden", None, "am Stichtag keine Fassung dieser Bestimmung im RIS (aufgehoben oder umnummeriert?)"
    if f["nor"] == n["dokumentnummer"]:
        return "aktuell", f, ""
    if f["nor"] in n["bekannt"]:
        alt_daten = daten(n["dokumentnummer"])
        if alt_daten is None and f.get("ab"):
            # Dokument nicht zu haben (etwa Landesrecht): die Fassung am Tag vor dem Inkrafttreten der geltenden muss die
            # dokumentnummer sein; dann ist sie die ältere (eine Abfrage mehr)
            if _vortag(n, f, quelle) == n["dokumentnummer"]:
                return "nachziehen", f, ""
        if alt_daten is None or not f.get("ab"):
            return "unentschieden", f, (f"am Stichtag gilt {f['nor']} (bekannt), aber die Daten der dokumentnummer fehlen: "
                                       "nicht zu sehen, ob sie die ältere Fassung ist")
        if alt_daten[0] >= f["ab"]:   # die dokumentnummer ist jünger als die geltende (bewusst vorgezogen), nicht zurückziehen
            return "vorgezogen", f, f"dokumentnummer gilt erst ab {alt_daten[0]}, die geltende {f['nor']} ab {f['ab']}"
        return "nachziehen", f, ""
    return "unentschieden", f, f"am Stichtag gilt {f['nor']}, das weder dokumentnummer noch bekannt ist (ris.py stand meldet es)"


def _bekannt_aufteilen(rest: list[str], stichtag: str, daten, vortag) -> tuple[list[str], list[str], list[str]]:
    """(vergangen, bleibt, Hinweise): welche `bekannt`-Nummern vor dem Stichtag abgelaufen sind (laut Metadaten; ohne Metadaten,
    etwa bei Landesrecht, laut Fassung am Tag vor dem Inkrafttreten: `vortag()` ist dann die Nummer der Vorgängerin)."""
    vergangen, bleibt, hinweise = [], [], []
    for b in rest:
        d = daten(b)
        if d is None and vortag() == b:
            vergangen.append(b)
        elif d is not None and d[1] is not None and d[1] < stichtag:
            vergangen.append(b)
        else:
            bleibt.append(b)
            wo = ("Datum unbekannt, ohne Metadaten: von Hand prüfen" if d is None
                  else f"künftig, ab {d[0]}" if d[0] > stichtag else f"gilt laut Metadaten am Stichtag (ab {d[0]}): von Hand prüfen")
            hinweise.append(f"{b} bleibt unter bekannt ({wo})")
    return vergangen, bleibt, hinweise


def anwenden(n: dict, f: dict, stichtag: str, daten=nor_daten, vortag=lambda: None) -> tuple[dict, list[str]]:
    """Der nachgezogene Eintrag (Felder an ihrer Stelle, nichts außer den genannten ändert sich) und Hinweise."""
    alt, neu = n["dokumentnummer"], f["nor"]
    ab = f.get("ab") or stichtag
    rest = [b for b in n.get("bekannt", []) if b != neu]
    vergangen, bleibt, hinweise = _bekannt_aufteilen(rest, stichtag, daten, vortag)
    historisch = [h for h in n.get("historisch", []) if h != neu]
    for h in [alt, *vergangen]:
        if h not in historisch:
            historisch.append(h)
    behalten_hash = "hash" in n and n.get("hash_stand", "") >= ab
    if "hash" in n and not behalten_hash and "hash_stand" not in n:
        behalten_hash = True
        hinweise.append("hash ohne hash_stand: nicht angefasst, von Hand prüfen")
    if "hash" in n and behalten_hash and "hash_stand" in n:
        hinweise.append(f"hash vom {n['hash_stand']} (nach dem Inkrafttreten {ab}) bleibt")
    if n.get("befristet") and n["befristet"] < ab:
        hinweise.append(f"befristet {n['befristet']} gehörte zur alten Fassung und entfällt")
    # Endet die neue Fassung an einem Datum, das schon als `befristet`/`ausser_kraft` des Eintrags steht, ist das bekannt
    if f.get("bis") and f["bis"] < PLATZHALTER and not bleibt \
            and f["bis"] not in (n.get("befristet"), n.get("ausser_kraft")):
        hinweise.append(f"neue Fassung gilt nur bis {f['bis']}, keine Folgefassung bekannt")
    ergebnis: dict = {}
    for k, v in n.items():
        if k == "dokumentnummer":
            ergebnis[k] = neu
        elif k in HASH_FELDER:
            if behalten_hash:
                ergebnis[k] = v
        elif k == "bekannt":
            if bleibt:
                ergebnis[k] = bleibt
        elif k == "historisch":
            ergebnis[k] = historisch
        elif k == "befristet":
            if v >= ab:
                ergebnis[k] = v
        else:
            ergebnis[k] = v
    if "historisch" not in ergebnis:
        ergebnis["historisch"] = historisch
    return ergebnis, hinweise


def aufraeumen(n: dict, stichtag: str, daten=nor_daten, vortag=lambda: None) -> tuple[dict, list[str]] | None:
    """Gilt die `dokumentnummer` schon (`aktuell`), räumt das die `bekannt`-Nummern weg, die vor dem Stichtag abgelaufen sind
    (nach `historisch`) und die eigene Nummer unter `bekannt` (etwa nach dem Integrieren eines alten Paketzweigs). Sonst
    ändert es nichts (auch den Hash nicht). Gibt (Eintrag, Hinweise) zurück oder None, wenn es nichts aufzuräumen gibt."""
    eigene = n["dokumentnummer"] in n.get("bekannt", [])
    rest = [b for b in n.get("bekannt", []) if b != n["dokumentnummer"]]
    vergangen, bleibt, hinweise = _bekannt_aufteilen(rest, stichtag, daten, vortag)
    if not vergangen and not eigene:
        return None
    historisch = list(n.get("historisch", []))
    for h in vergangen:
        if h not in historisch and h != n["dokumentnummer"]:
            historisch.append(h)
    ergebnis: dict = {}
    for k, v in n.items():
        if k == "bekannt":
            if bleibt:
                ergebnis[k] = bleibt
        elif k == "historisch":
            ergebnis[k] = historisch
        else:
            ergebnis[k] = v
    if "historisch" not in ergebnis and historisch:
        ergebnis["historisch"] = historisch
    if eigene:
        hinweise.append(f"die dokumentnummer {n['dokumentnummer']} stand auch unter bekannt und entfällt dort")
    return ergebnis, hinweise


def bestand(normen: list[dict], heute: str) -> dict[str, int]:
    """Die Zähler `bekannt` und `ohne_grund` des Hash-Gates (`verify/hash_gate.py`) für diese Normen."""
    sys.path.insert(0, str(ROOT / "verify"))
    import hash_gate  # noqa: E402
    return hash_gate.pruefe(normen, heute)[1]


def nachziehen(pfad: str | None, speichern: bool, kurz: str | None, stichtag: str | None, offline: bool = False,
               frisch: bool = False, pause: float = 1.0, max_abfragen: int = 400, ausgabe=print,
               quelle: Quelle | None = None, daten=None, heute: str | None = None) -> dict:
    """Probelauf oder Lauf. Gibt {`nachgezogen`: [...], `aufgeraeumt`: [...], `unentschieden`: [...], `aktuell`: n, ...} zurück.
    `--speichern` gilt nur für den Stichtag heute; eine ungültige Eingabe oder ein Abbruch (RIS nicht erreichbar) ändert nichts."""
    heute = heute or datetime.date.today().isoformat()
    stichtag = pruefe_datum(stichtag) if stichtag else heute
    if speichern and stichtag != heute:
        raise SystemExit(f"--speichern nur mit dem Stichtag heute ({heute}), nicht {stichtag}: `ris.py stand --hash-nachtragen` "
                         "hasht den Text von heute, der zu einer anderen Fassung gehören könnte. Ohne --datum aufrufen "
                         "(andere Stichtage sind nur Probelauf).")
    cfg = stand_daten.laden(pfad)
    if kurz and not any(n["kurz"].lower() == kurz.lower() for n in cfg.get("normen", [])):
        raise SystemExit(f"Kein Gesetz mit dem Kurznamen „{kurz}“ in stand/")
    alt_globals = (ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN, ris._ABFRAGEN, ris._CLIENT.abfragen)
    ris.PAUSE_SEKUNDEN = max(pause, 1.0)   # RIS: höchstens 1 Abfrage pro Sekunde
    ris.MAX_ABFRAGEN = max_abfragen
    ris._ABFRAGEN = 0
    ris._CLIENT.abfragen = 0
    zaehler = Fehlerzaehler()
    quelle = quelle or Quelle(stichtag, offline=offline, frisch=frisch, heute=heute, zaehler=zaehler)
    daten = daten or Metadaten(offline, max_abfragen, ris.PAUSE_SEKUNDEN, zaehler)
    ersetzt: dict[int, dict] = {}
    gezogen: list[dict] = []
    aufgeraeumt: list[dict] = []
    unentschieden: list[str] = []
    aktuell = 0
    vorgezogen: list[str] = []
    try:
        for n in cfg.get("normen", []):
            if kurz and n["kurz"].lower() != kurz.lower():
                continue
            if not n.get("bekannt"):
                continue
            art, f, grund = entscheide(n, stichtag, quelle, daten)
            name = f"{n['kurz']} {n['art']} {n['nummer']}"
            if art == "aktuell":
                aktuell += 1
                r = aufraeumen(n, stichtag, daten, lambda n=n, f=f: _vortag(n, f, quelle))
                if r is not None:
                    ersetzt[id(n)] = r[0]
                    aufgeraeumt.append({"gesetz": n["kurz"], "norm": f"{n['art']} {n['nummer']}", "dokumentnummer": n["dokumentnummer"],
                                        "historisch": [b for b in n["bekannt"] if b not in r[0].get("bekannt", [])],
                                        "hinweise": r[1]})
            elif art == "vorgezogen":
                vorgezogen.append(f"{name}: {grund}")
            elif art == "unentschieden":
                unentschieden.append(f"{name} ({n['dokumentnummer']}): {grund}")
            elif art == "nachziehen":
                for x in cfg["normen"]:   # die neue Nummer darf nicht schon ein anderer Eintrag besitzen
                    if x is not n and x["gesetzesnummer"] == n["gesetzesnummer"] and x.get("land") == n.get("land") \
                            and x["dokumentnummer"] == f["nor"]:
                        unentschieden.append(f"{name}: {f['nor']} ist schon die dokumentnummer von {x['kurz']} {x['art']} {x['nummer']}")
                        break
                else:
                    eintrag, hinweise = anwenden(n, f, stichtag, daten, lambda n=n, f=f: _vortag(n, f, quelle))
                    ersetzt[id(n)] = eintrag
                    gezogen.append({"gesetz": n["kurz"], "norm": f"{n['art']} {n['nummer']}", "alt": n["dokumentnummer"],
                                    "neu": f["nor"], "ab": f.get("ab") or stichtag, "bis": f.get("bis"),
                                    "hinweise": hinweise, "quelle": grund,
                                    "notiz": int(f["nor"] in n.get("notiz", "") or n["dokumentnummer"] in n.get("notiz", ""))})
        abfragen = ris._ABFRAGEN
    finally:
        quelle.speichern()
        quelle.alte_wegraeumen()
        ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN, ris._ABFRAGEN, ris._CLIENT.abfragen = alt_globals
    alle = cfg.get("normen", [])
    nachher = [ersetzt.get(id(n), n) for n in alle]
    ohne_antwort = sum(1 for g in gezogen if g["quelle"] == OHNE_ANTWORT)
    ausgabe(f"Stichtag {stichtag}: {len(gezogen)} Fassung(en) nachzuziehen, {aktuell} schon aktuell"
            f"{f' (bei {len(aufgeraeumt)} davon abgelaufene bekannt-Nummern aufzuräumen)' if aufgeraeumt else ''}, "
            f"{len(vorgezogen)} bewusst vorgezogen, {len(unentschieden)} unentschieden ({abfragen} RIS-Abfragen)")
    if ohne_antwort:
        ausgabe(f"ACHTUNG: {ohne_antwort} Entscheidung(en) ohne RIS-Antwort, nur nach dem Zwischenspeicher (mit „ohne RIS-Antwort“ gekennzeichnet).")
    je_gesetz: dict[str, int] = {}
    notiz_nennt = 0
    for g in gezogen:
        je_gesetz[g["gesetz"]] = je_gesetz.get(g["gesetz"], 0) + 1
        notiz_nennt += g["notiz"]
        ausgabe(f"  {g['gesetz']} {g['norm']}: {g['alt']} → {g['neu']} (ab {g['ab']}"
                f"{', bis ' + g['bis'] if g['bis'] and g['bis'] < PLATZHALTER else ''})"
                f"{' [ohne RIS-Antwort, nur Zwischenspeicher]' if g['quelle'] == OHNE_ANTWORT else ''}")
        for h in g["hinweise"]:
            ausgabe(f"      {h}")
    if je_gesetz:
        ausgabe("Je Gesetz: " + ", ".join(f"{k} {v}" for k, v in sorted(je_gesetz.items())))
    if notiz_nennt:
        ausgabe(f"{notiz_nennt} dieser Einträge haben eine `notiz`, die die Nummern nennt: nach dem Nachziehen von Hand lesen und anpassen.")
    for a in aufgeraeumt:
        ausgabe(f"  aufgeräumt {a['gesetz']} {a['norm']} (dokumentnummer {a['dokumentnummer']} gilt schon): "
                f"bekannt {', '.join(a['historisch']) or '(eigene Nummer)'} → historisch")
        for h in a["hinweise"]:
            ausgabe(f"      {h}")
    for v in vorgezogen:
        ausgabe(f"  vorgezogen {v}")
    for u in unentschieden:
        ausgabe(f"  UNENTSCHIEDEN {u}")
    if ersetzt:
        try:
            vor, nach = bestand(alle, heute), bestand(nachher, heute)
            ausgabe(f"Hash-Bestand (hash_gate): bekannt {vor['bekannt']} → {nach['bekannt']}, "
                    f"ohne_grund {vor['ohne_grund']} → {nach['ohne_grund']}; "
                    "ohne_grund sinkt wieder mit `ris.py stand --hash-nachtragen`, danach `verify/hash_gate.py --aktualisieren`")
        except (ImportError, OSError, KeyError):
            pass
    if speichern and ersetzt:
        cfg["normen"] = nachher
        stand_daten.speichern(cfg, pfad)
        ausgabe(f"Gespeichert in {pfad or 'stand/'}: {len(ersetzt)} Einträge geändert ({len(gezogen)} nachgezogen, "
                f"{len(aufgeraeumt)} aufgeräumt). Weiter, im selben Arbeitsgang (das Gate ist dazwischen rot): "
                "`python3 tools/ris.py stand --hash-nachtragen` (je Gesetz mit --gesetz KURZ), dann "
                "`python3 verify/hash_gate.py --aktualisieren`.")
    elif ersetzt:
        ausgabe("Probelauf: nichts geändert (mit --speichern übernehmen, nur für den Stichtag heute).")
    return {"nachgezogen": gezogen, "aufgeraeumt": aufgeraeumt, "unentschieden": unentschieden, "aktuell": aktuell,
            "vorgezogen": vorgezogen, "abfragen": abfragen}
