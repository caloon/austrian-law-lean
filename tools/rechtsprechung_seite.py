#!/usr/bin/env python3
"""Rechtsprechung der Module als Tabelle und Detailseiten (Webseite und API-Dokumentation).

Fast jedes Lean-Modul trägt im Kopf einen Abschnitt `## Rechtsprechung` mit je einem Listenpunkt je Rechtssatz (Paragraph, Gericht,
Nummer, ECLI, Geschäftszahlen, Wortlaut in »…«, Einordnung). In der API-Dokumentation (doc-gen4) ergab das eine sehr lange Liste.
Dieses Werkzeug liest die Abschnitte aus den Lean-Dateien (nicht aus der HTML-Ausgabe) und erzeugt daraus

* je Modul eine **kompakte Tabelle** (§ | Rechtssatz | Gericht | Zeitraum | Einordnung kurz), die `site/build.py` (`docs_rechtsprechung`)
  anstelle der Liste in die kopierte doc-gen4-Seite setzt (die Lean-Dateien bleiben unverändert),
* je Gesetz (Verzeichnis unter `AustrianLawLean/`) eine **Detailseite** `rechtsprechung/<kürzel>.html` mit je Rechtssatz einem Eintrag
  (Anker = Nummer, z. B. `#RS0133230`): Gericht, ECLI, Geschäftszahlen, Wortlaut in »…« und je zitierendem Modul dessen Einordnung samt
  Link zurück auf die Zeile des Moduls; ein Rechtssatz, der in mehreren Modulen steht, hat einen Eintrag und mehrere Einordnungen,
* die Übersicht `rechtsprechung.html` mit den Gesetzen und Zahlen.

Die Formate der Listenpunkte sind über die Zeit gewachsen. Der Parser (`parse_eintrag`) erkennt die Nummer eines Rechtssatzes
(`RS0133230`, `RW0001020`, `RI0100227` …) und liest Paragraph, Gericht, ECLI, Geschäftszahlen, Datum, Wortlaut und Einordnung.
**Was nicht eindeutig passt, bleibt, wie es ist** (Listenpunkt in der Liste unter der Tabelle): Hinweise ohne Nummer („gelesen, nicht verwertet“),
Listenpunkte mit mehreren Rechtssätzen, Wortlaut in „…“ statt in »…« und Verwaltungsgerichtshof-Zitate ohne Rechtssatznummer. Die Zählung
(`zaehlung`) nennt umgestellte und unveränderte Listenpunkte und Module.

Rechtsprechungszitate stehen nur auf der Detailseite im Wortlaut (in »…«); die Tabelle zeigt nur die eigene Kurz-Einordnung
(AGENTS.md, Zitatformen). Farben: auf der Webseite nur über Variablen mit `light-dark()` (`site/style.css`), in der API-Dokumentation
über die Variablen von doc-gen4 (`--text-color`, `--code-bg` …), die dort selbst hell und dunkel unterscheiden.

    python3 tools/rechtsprechung_seite.py --statistik        # Zählung, Beispiele, Aufteilung der Formate
    python3 tools/rechtsprechung_seite.py --zeige DATEI      # Tabelle eines Moduls als Text
"""
from __future__ import annotations

import argparse
import html
import json
import re
import sys
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "AustrianLawLean"

KURZ_MAX = 120   # Zeichen der Kurz-Einordnung in der Tabelle (danach „…“)

# --- Abschnitt aus der Lean-Datei lesen --------------------------------------------------------------

UEBERSCHRIFT = re.compile(r"^## Rechtsprechung[ \t]*$", re.M)
LISTENPUNKT = re.compile(r"^[*-] ")
UNTERPUNKT = re.compile(r"^[ \t]+(?:[*+-]|\d+[.)]) ")
NUMMERNLISTE = re.compile(r"^\d+[.)] ")


@dataclass
class Punkt:
    """Ein Listenpunkt der obersten Ebene des Abschnitts: der Text in einer Zeile (Folgezeilen mit Leerzeichen verbunden)."""
    text: str
    unterpunkte: bool = False   # mit verschachtelter Liste oder zweitem Absatz (dann nie umgestellt)


def abschnitt_lesen(quelle: str) -> list[Punkt] | None:
    """Die Listenpunkte des Abschnitts `## Rechtsprechung` im ersten Modulkopf (bis zur nächsten `## `-Überschrift oder zum Ende des
    Kommentars). `None`, wenn es den Abschnitt nicht gibt."""
    m = UEBERSCHRIFT.search(quelle)
    if not m:
        return None
    rest = quelle[m.end():]
    ende = re.search(r"^## |-/", rest, re.M)
    zeilen = (rest[:ende.start()] if ende else rest).split("\n")
    punkte: list[Punkt] = []
    aktuell: Punkt | None = None
    leer_davor = False
    for z in zeilen:
        if not z.strip():
            leer_davor = aktuell is not None
            continue
        if LISTENPUNKT.match(z):
            aktuell = Punkt(z[2:].strip())
            punkte.append(aktuell)
            leer_davor = False
        elif aktuell is not None and (z.startswith(" ") or z.startswith("\t")):
            if UNTERPUNKT.match(z) or leer_davor:
                aktuell.unterpunkte = True
            aktuell.text += " " + z.strip()
            leer_davor = False
        elif aktuell is not None and not leer_davor:   # „träge Fortsetzung“ des Absatzes (CommonMark)
            aktuell.text += " " + z.strip()
        else:   # Absatz außerhalb der Liste: beendet sie
            aktuell = None
            leer_davor = False
    return punkte


# --- Ein Listenpunkt als Rechtssatz ------------------------------------------------------------------

NUMMER = re.compile(r"\b(R[A-Z]{1,3}\d{7})\b")
ECLI = re.compile(r"ECLI:[A-Za-z0-9]+:[A-Za-z0-9]+:\d{4}:[A-Za-z0-9._-]+")
ISO_DATUM = re.compile(r"\b(\d{4})-(\d{2})-(\d{2})\b")
DE_DATUM = re.compile(r"\b(\d{1,2})\. ?(\d{1,2})\. ?(\d{4})\b")
GERICHT_KOPF = re.compile(r"((?:OGH|OLG|LG|Landesgericht|Handelsgericht|BVwG|LVwG|VwGH|VfGH|Bezirksgericht|BG|EGMR|Reichsgericht)(?: für [A-Za-zÄÖÜäöüß]+)?"
                          r"(?: [A-ZÄÖÜ][A-Za-zäöüß]+)*|Gericht zweiter Instanz)")
STELLE = re.compile(r"(?:§§?|Art\.?|Artikel|Abs|Anl\.?|Anlage)\s*\d")
ECLI_GERICHT = (("OGH", "OGH"), ("OLG", "OLG"), ("LG", "LG"), ("VWGH", "VwGH"), ("VFGH", "VfGH"), ("BVWG", "BVwG"), ("LVWG", "LVwG"))


@dataclass
class Rechtssatz:
    """Ein geparster Listenpunkt (ein Rechtssatz in einem Modul)."""
    nr: str
    gericht: str
    stelle: str                 # Anzeige: „§ 594“, „§§ 417, 418“, „Art 65“; leer, wenn der Punkt keine Stelle nennt
    ecli: str
    gz: str                     # Geschäftszahlen wie im Modul (ohne Datum)
    datum: str                  # ISO-Datum der letzten Entscheidung oder leer
    jahre: tuple[int, int] | None
    wortlaut: str | None        # Text zwischen » und «
    einordnung: str             # Text nach dem Wortlaut (ohne „Einordnung:“) oder nach dem Doppelpunkt
    kurz: str = ""              # Kurz-Einordnung für die Tabelle
    modell: str = ""            # "ja", "nein" oder "" (nur, wenn aus der Einordnung sicher ablesbar)


def klammer_ende(s: str, anfang: int) -> int:
    """Index der schließenden Klammer zur öffnenden bei `anfang` (Klammern in Backticks zählen nicht); -1, wenn keine."""
    tiefe, in_code = 0, False
    for i in range(anfang, len(s)):
        c = s[i]
        if c == "`":
            in_code = not in_code
        elif in_code:
            continue
        elif c == "(":
            tiefe += 1
        elif c == ")":
            tiefe -= 1
            if tiefe == 0:
                return i
    return -1


def tiefe_bei(s: str, pos: int) -> int:
    """Klammertiefe vor `pos` (Backticks zählen nicht)."""
    tiefe, in_code = 0, False
    for c in s[:pos]:
        if c == "`":
            in_code = not in_code
        elif not in_code:
            tiefe += c == "("
            tiefe -= c == ")"
    return tiefe


def erste_nummer(s: str) -> re.Match | None:
    """Die erste Nummer eines Rechtssatzes außerhalb von Klammern, Backticks und ECLI."""
    for m in NUMMER.finditer(s):
        if tiefe_bei(s, m.start()) != 0:
            continue
        if s[:m.start()].count("`") % 2:
            continue
        if s[max(0, m.start() - 1)] == ":":
            continue
        return m
    return None


def jahr_von(ecli: str) -> int | None:
    m = re.search(r":(\d{4}):", ecli)
    return int(m.group(1)) if m else None


def datum_iso(text: str) -> str:
    """Das letzte Datum im Text (ISO oder deutsch) als ISO-Datum; leer, wenn keins."""
    iso = list(ISO_DATUM.finditer(text))
    de = list(DE_DATUM.finditer(text))
    kandidaten = [(m.start(), f"{m.group(1)}-{m.group(2)}-{m.group(3)}") for m in iso]
    kandidaten += [(m.start(), f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}") for m in de]
    return max(kandidaten)[1] if kandidaten else ""


def stelle_anzeige(text: str) -> str:
    """„§ 1346 Abs 2“, „§§ 417, 418“, „§ 250, § 251“, „Art. 65“ → Anzeige; leer, wenn `text` keine Stelle ist."""
    t = re.sub(r"\*+", "", text).strip().rstrip(",").strip()
    t = re.sub(r"^zu\s+", "", t)
    if not STELLE.match(t):
        return ""
    t = re.sub(r"\bArt\.", "Art", t)
    return t


def gericht_anzeige(text: str, ecli: str) -> str:
    t = re.sub(r"\*+", "", text).strip()
    t = re.sub(r"\s*\(.*$", "", t).strip()   # „LG (zweite Instanz, …)“ → „LG“
    t = re.sub(r"^Landesgericht\b", "LG", t)
    t = re.sub(r"^Handelsgericht\b", "HG", t)
    t = re.sub(r"^LG für (?:ZRS|Zivilrechtssachen) ", "LG ", t)
    m = GERICHT_KOPF.fullmatch(t)
    if m:
        return m.group(1)
    if not t and ecli:
        teil = ecli.split(":")[2] if ecli.count(":") >= 3 else ""
        for pre, name in ECLI_GERICHT:
            if teil.upper().startswith(pre):
                return name
    return ""


def modell_aus(einordnung: str) -> str:
    """„nein“, wenn die Einordnung sagt, der Rechtssatz sei nicht modelliert; „ja“, wenn sie sagt, wo er modelliert ist; sonst leer
    (auch wenn beides vorkommt oder die Einordnung nur vom „Modell“ spricht)."""
    e = einordnung
    nein = re.search(r"\bnicht (?:eigens |weiter |hier )?modelliert\b|\bnicht ins Modell\b|\bnicht abgebildet\b|\bohne Modell\b", e, re.I)
    ja = re.search(r"(?<!nicht )(?<!nicht eigens )\bmodelliert (?:in|im|durch|als|über|von)\b|\bUmgesetzt (?:in|im)\b", e, re.I)
    if nein and not ja:
        return "nein"
    if ja and not nein:
        return "ja"
    return ""


def ohne_markup(t: str) -> str:
    t = re.sub(r"`([^`]*)`", r"\1", t)
    t = re.sub(r"\*\*([^*]+)\*\*", r"\1", t)
    t = re.sub(r"(?<![\w*])\*([^*\s][^*]*)\*(?![\w*])", r"\1", t)
    return re.sub(r"\s+", " ", t).strip()


ENTSCHEIDUNGEN = re.compile(r"\s*\((?:eine Entscheidung(?: von \d{4})?|\d+ Entscheidungen[^)]*|Entscheidungen von \d{4}[^)]*)\)")


def satz_ende(t: str) -> int:
    """Ende des ersten Teilsatzes: das erste `;` oder der erste Satzpunkt außerhalb von Klammern und Anführungszeichen."""
    tiefe, zitat = 0, 0
    for i, c in enumerate(t):
        if c in "([":
            tiefe += 1
        elif c in ")]":
            tiefe = max(0, tiefe - 1)
        elif c in "„»":
            zitat += 1
        elif c in "“«":
            zitat = max(0, zitat - 1)
        elif tiefe == 0 and zitat == 0:
            if c == ";":
                return i
            if c == "." and i + 2 < len(t) and t[i + 1] == " " and t[i + 2].isupper() and i > 2 and t[i - 1].islower() \
                    and not re.search(r"\b(?:Abs|Art|Nr|Z|lit|vgl|bzw|ca|etc|ff|Rz)$", t[:i]):
                return i
    return len(t)


def kurz_einordnung(einordnung: str, grenze: int = KURZ_MAX) -> str:
    """Der erste Teilsatz der Einordnung als reiner Text, ohne die Angabe der Entscheidungen, auf `grenze` Zeichen gekürzt."""
    t = ohne_markup(einordnung)
    t = ENTSCHEIDUNGEN.sub("", t)
    t = t[:satz_ende(t)].strip().rstrip(",:").strip()
    if "»" in t or "«" in t:   # Wortlaut von Rechtsprechung steht nur auf der Detailseite
        t = t.split("»")[0].replace("«", "").rstrip(" ,:;(„") + "…" if t.split("»")[0].strip(" ,:;(„") else ""
    if len(t) > grenze:
        schnitt = t.rfind(" ", 0, grenze - 1)
        t = t[:schnitt if schnitt > grenze // 2 else grenze - 1].rstrip(" ,;:(") + "…"
    return t


def parse_eintrag(text: str) -> Rechtssatz | None:
    """Ein Listenpunkt als Rechtssatz oder `None`, wenn er nicht eindeutig passt (dann bleibt er in der Liste)."""
    s = text.strip()
    m = erste_nummer(s)
    if not m:
        return None
    nr = m.group(1)
    kopf = s[:m.start()]
    # mehrere Rechtssätze in einem Punkt: eine zweite Nummer mit eigener ECLI oder Fettdruck
    rest0 = s[m.end():]
    if re.search(r"\*\*R[A-Z]{1,3}\d{7}\*\*|R[A-Z]{1,3}\d{7}\*{0,2} \(`?ECLI", rest0) or len(set(ECLI.findall(s))) > 1:
        return None
    if re.search(r"gelesen|nicht verwertet|gestrichen|ohne Umsetzung|weitere gelesene|übrige", kopf, re.I):
        return None
    # Kopf: „§ 594, OGH **“, „**§ 139, OGH “, „**OGH “, „** “, „“
    kopf_roh = re.sub(r"\*+", "", re.sub(r"\([^)]*\)", "", kopf)).strip().rstrip(",").strip()
    stelle, gericht_text = "", kopf_roh
    if kopf_roh:
        if "," in kopf_roh:
            stelle_roh, _, gericht_text = kopf_roh.rpartition(",")
            stelle, gericht_text = stelle_anzeige(stelle_roh), gericht_text.strip()
            if not stelle and STELLE.match(kopf_roh):
                stelle = ""
        elif STELLE.match(kopf_roh):
            if not kopf_roh.endswith(":"):
                return None
            stelle, gericht_text = stelle_anzeige(kopf_roh.rstrip(":")), ""   # „§ 30: **RS…**“
    nach = rest0
    # Klammer hinter der Nummer: ECLI, Geschäftszahlen, Datum
    klammer = ""
    r = nach.lstrip("* ")
    if r.startswith("("):
        ende = klammer_ende(r, 0)
        if ende < 0:
            return None
        klammer, r = r[1:ende], r[ende + 1:]
    r = r.lstrip("*")
    ecli_m = ECLI.search(klammer) or ECLI.search(s)
    ecli = ecli_m.group(0) if ecli_m else ""
    gericht = gericht_anzeige(gericht_text, ecli)
    if not gericht and gericht_text:
        return None   # Kopf unbekannter Form
    if not stelle:   # „…), zu § 31:“, „(…, § 153 Abs 1)“
        m2 = re.match(r"\s*,?\s*(zu\s+(?:§§?|Art\.?)[^:»„]*?)\s*:", r)
        if m2:
            stelle = stelle_anzeige(m2.group(1))
        else:
            for teil in re.split(r"\s*[,;]\s*", klammer):
                if STELLE.match(teil.strip().removeprefix("zu ")):
                    stelle = stelle_anzeige(teil)
                    break
    # Wortlaut (nur »…«; „…“ gilt als anderes Zitat und bleibt in der Liste)
    r2 = r.lstrip(" ,")
    wortlaut, einordnung = None, ""
    if not r2.startswith(":"):
        # ohne Doppelpunkt: z. B. „, zu § 31: »…“ oder „, Rechtssatz): …“; dann bis zum ersten Doppelpunkt außerhalb von Klammern lesen
        i = 0
        tiefe = 0
        while i < len(r2):
            c = r2[i]
            tiefe += c == "("
            tiefe -= c == ")"
            if c == ":" and tiefe <= 0:
                break
            if c in "»„":
                i = -1
                break
            i += 1
        if i < 0 or i >= len(r2):
            return None
        r2 = r2[i:]
    r2 = r2[1:].strip().lstrip("*").strip()
    if r2.startswith("„") or (r2.startswith("»") is False and r2.startswith("“")):
        return None
    if r2.startswith("»"):
        e = r2.find("«")
        if e < 0:
            return None
        wortlaut = re.sub(r"\s+", " ", r2[1:e]).strip()
        if "»" in wortlaut:
            return None
        einordnung = r2[e + 1:].strip()
    else:
        einordnung = r2
    if wortlaut is None:   # „…: Wortlaut hier nicht zitiert. Einordnung: …“
        einordnung = re.sub(r"^.*?\bEinordnung:\s*", "", einordnung)
    einordnung = re.sub(r"^Einordnung:\s*", "", einordnung).strip()
    einordnung = einordnung.lstrip(".,;: ").strip()
    if not wortlaut and not einordnung and not klammer:
        return None
    gz_text = ECLI.sub("", klammer)
    gz_text = re.sub(r"`", "", gz_text)
    iso = datum_iso(klammer)
    gz = DE_DATUM.sub("", ISO_DATUM.sub("", gz_text))
    gz = re.sub(r"\bzuletzt\b|\bDatum\b", "", gz)
    gz = re.sub(r"\s*[;,]\s*(?=[;,]|$)", "", gz)
    gz = re.sub(r"(?:^|\s)[;,]\s*", " ", gz).strip(" ;,")
    gz = re.sub(r"\s+", " ", gz)
    if STELLE.match(gz.removeprefix("zu ")):
        gz = ""
    anfang = jahr_von(ecli)
    ende = int(iso[:4]) if iso else None
    if anfang is None:
        jahre = (ende, ende) if ende else None
    else:
        jahre = (anfang, max(anfang, ende) if ende else anfang)
    return Rechtssatz(nr=nr, gericht=gericht, stelle=stelle, ecli=ecli, gz=gz, datum=iso, jahre=jahre, wortlaut=wortlaut,
                      einordnung=einordnung, kurz=kurz_einordnung(einordnung), modell=modell_aus(einordnung))


FETT_NUMMER = re.compile(r"\*\*[^*]{0,90}?R[A-Z]{1,3}\d{7}\*\*")
KOPF_REST = re.compile(r"(?:§§?|Art\.?)\s*[\w ,§.]+,\s*(?:OGH|OLG(?: \w+)?|LG(?: \w+)?|Landesgericht(?: \w+)?|Gericht zweiter Instanz)?\s*$")


def parse_punkt(text: str) -> list[Rechtssatz] | None:
    """Ein Listenpunkt als Rechtssätze (meist einer; manche Punkte führen mehrere hintereinander, jeder mit fett gesetzter Nummer).
    `None`, wenn auch nur ein Teil nicht eindeutig passt: Der Punkt bleibt dann ganz in der Liste."""
    s = text.strip()
    starts = [m.start() for m in FETT_NUMMER.finditer(s) if tiefe_bei(s, m.start()) == 0 and s[:m.start()].count("`") % 2 == 0]
    if len(starts) <= 1:
        r = parse_eintrag(s)
        return [r] if r else None
    teile = [s[:starts[1]]] + [s[a:b] for a, b in zip(starts[1:], starts[2:] + [len(s)])]
    ergebnis: list[Rechtssatz] = []
    for i, t in enumerate(teile):
        r = parse_eintrag(t)
        if r is None or KOPF_REST.search(r.einordnung):
            return None
        if ergebnis:   # Stelle und Gericht gelten weiter, solange der Punkt nichts Neues nennt
            if not r.stelle:
                r.stelle = ergebnis[-1].stelle
            if not r.gericht and not r.ecli:
                r.gericht = ergebnis[-1].gericht
        ergebnis.append(r)
    return ergebnis


def jahre_anzeige(j: tuple[int, int] | None) -> str:
    if not j:
        return "—"
    return str(j[0]) if j[0] == j[1] else f"{j[0]}–{j[1]}"


# --- Module und Gesetze ------------------------------------------------------------------------------

@dataclass
class Modul:
    datei: str                    # AustrianLawLean/ZPO/X.lean
    name: str                     # AustrianLawLean.ZPO.X
    gesetz: str                   # Verzeichnis unter AustrianLawLean/
    punkte: list[Punkt]
    saetze: list[list[Rechtssatz] | None]   # je Punkt: seine Rechtssätze oder None (Punkt bleibt in der Liste)
    ids: list[list[str]] = field(default_factory=list)   # je Punkt und Rechtssatz: Zeilen-Anker in der Modulseite


def module_lesen(wurzel: Path = ROOT) -> list[Modul]:
    """Alle Module mit Abschnitt `## Rechtsprechung`, nach Pfad geordnet."""
    out: list[Modul] = []
    for f in sorted((wurzel / "AustrianLawLean").rglob("*.lean")):
        quelle = f.read_text(encoding="utf-8")
        punkte = abschnitt_lesen(quelle)
        if punkte is None:
            continue
        rel = f.relative_to(wurzel).as_posix()
        teile = rel.removesuffix(".lean").split("/")
        saetze = [None if p.unterpunkte else parse_punkt(p.text) for p in punkte]
        m = Modul(datei=rel, name=".".join(teile), gesetz=teile[1] if len(teile) > 2 else "(Wurzel)", punkte=punkte, saetze=saetze)
        gesehen: Counter[str] = Counter()
        for gruppe in saetze:
            ids = []
            for s in gruppe or []:
                gesehen[s.nr] += 1
                ids.append(f"rs-{s.nr}" if gesehen[s.nr] == 1 else f"rs-{s.nr}-{gesehen[s.nr]}")
            m.ids.append(ids)
        out.append(m)
    return out


def zaehlung(module: list[Modul]) -> dict:
    punkte = sum(len(m.punkte) for m in module)
    umgestellt = sum(1 for m in module for g in m.saetze if g)
    saetze = sum(len(g) for m in module for g in m.saetze if g)
    mit = sum(1 for m in module if any(m.saetze))
    return {"module": len(module), "module_umgestellt": mit, "module_unveraendert": len(module) - mit,
            "eintraege": punkte, "eintraege_umgestellt": umgestellt, "eintraege_unveraendert": punkte - umgestellt,
            "rechtssaetze": saetze}


# --- Stellen sortieren -------------------------------------------------------------------------------

def stelle_schluessel(stelle: str) -> tuple:
    """Sortierschlüssel einer Stelle: Paragraphen und Artikel nach Zahl und Buchstabe, Stellen ohne Zahl zuletzt."""
    m = re.search(r"(\d+)\s*([a-z]{0,2})\b", stelle)
    if not m:
        return (1, 0, "", stelle)
    art = 0 if stelle.lstrip().startswith("§") else 1
    return (0, art, int(m.group(1)), m.group(2), stelle)


def hauptstelle(stelle: str) -> str:
    """Die Stelle für Gruppierung und Übersicht: „§ 594“, „§ 1346 Abs 2“ → „§ 1346“, „§§ 417, 418“ → „§ 417“, „Art. 65“ → „Art 65“."""
    t = stelle.strip()
    m = re.match(r"(§§?|Art\.?)\s*(\d+[a-z]{0,2})", t)
    if not m:
        return "ohne Angabe"
    return ("§ " if m.group(1).startswith("§") else "Art ") + m.group(2)


# --- Gesetze, Rechtssätze und Seiten ---------------------------------------------------------------------

GROSS_AB = 500      # ein Gesetz mit mehr Rechtssätzen wird nach der Nummer der Paragraphen auf mehrere Seiten geteilt
BLOCKGROESSEN = (100, 50, 25, 10)   # Paragraphen je Seite (§§ 1 bis 99, 100 bis 199 …): die größte, bei der keine Seite über SEITE_MAX liegt
SEITE_MAX = 300_000  # geschätzte Byte je Seite (Richtwert 100 KB nach AGENTS.md 3b; lange Texte gehen nicht verloren)


def slug(text: str) -> str:
    t = text.strip().lower()
    for alt, neu in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(alt, neu)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def schluessel_kurz(text: str) -> str:
    """Kürzel zum Vergleich: ohne Bindestrich, Leerzeichen und Jahreszahl am Ende, klein (`B-VG` = `BVG`, `EStG 1988` = `EStG`)."""
    return re.sub(r"[^a-z0-9]", "", re.sub(r"\s+\d{4}$", "", text.strip()).lower())


def gesetze_kennen(wurzel: Path = ROOT) -> dict[str, dict]:
    """Verzeichnisname unter `AustrianLawLean/` → {kurz, titel, seite}: aus `site/gesetze/liste.json` (Kürzel, Titel; `seite` ist die
    Seite `gesetze/<kürzel>.html`, wenn es sie gibt)."""
    liste = json.loads((wurzel / "site" / "gesetze" / "liste.json").read_text(encoding="utf-8"))["gesetze"]
    nach = {schluessel_kurz(g["kurz"]): g for g in liste}
    out = {}
    for d in sorted(p.name for p in (wurzel / "AustrianLawLean").iterdir() if p.is_dir()):
        g = nach.get(schluessel_kurz(d))
        if g:
            out[d] = {"kurz": g["kurz"], "titel": g["titel"], "seite": "gesetze/" + "-".join(g["kurz"].lower().split()) + ".html"}
    return out


@dataclass
class Vorkommen:
    modul: Modul
    punkt: int            # Index des Listenpunkts im Modul
    satz: Rechtssatz
    anker: str            # Zeile in der Tabelle der Modulseite


@dataclass
class Eintrag:
    """Ein Rechtssatz eines Gesetzes (alle Module des Verzeichnisses zusammen)."""
    nr: str
    gericht: str = ""
    ecli: str = ""
    gz: str = ""
    datum: str = ""
    jahre: tuple[int, int] | None = None
    wortlaut: str | None = None
    vorkommen: list[Vorkommen] = field(default_factory=list)

    def stellen(self) -> list[str]:
        """Die Hauptstellen, unter denen er zitiert wird, in Reihenfolge (ohne Doppel)."""
        out: list[str] = []
        for v in self.vorkommen:
            h = hauptstelle(v.satz.stelle)
            if h not in out:
                out.append(h)
        return sorted(out, key=stelle_schluessel_haupt)


def stelle_schluessel_haupt(h: str) -> tuple:
    if h == "ohne Angabe":
        return (2, 0, 0, "", h)
    m = re.match(r"(§|Art) (\d+)([a-z]*)$", h)
    if not m:
        return (1, 0, 0, "", h)
    return (0, 0 if m.group(1) == "§" else 1, int(m.group(2)), m.group(3), h)


@dataclass
class Seite:
    """Eine Detailseite: ein ganzes Gesetz oder, bei großen Gesetzen, ein Block von Paragraphen."""
    pfad: str                    # `rechtsprechung/zpo.html` oder `rechtsprechung/zpo/1-99.html`
    titel: str
    eintraege: list[Eintrag]
    bez: str = ""                # „§§ 1 bis 99“


@dataclass
class Gesetz:
    ordner: str
    kurz: str
    titel: str
    slug: str
    seite: str | None            # `gesetze/<kürzel>.html`, wenn es sie gibt
    eintraege: dict[str, Eintrag]
    module: list[Modul]
    seiten: list[Seite] = field(default_factory=list)
    uebersicht: bool = False     # geteilt: `rechtsprechung/<slug>.html` ist nur die Übersicht der Blöcke
    blockgroesse: int = 0        # Paragraphen je Seite, wenn geteilt


def zusammenfuehren(e: Eintrag, v: Vorkommen) -> None:
    s = v.satz
    e.vorkommen.append(v)
    e.gericht = e.gericht or s.gericht
    e.ecli = e.ecli or s.ecli
    if len(s.gz) > len(e.gz):
        e.gz = s.gz
    e.datum = max(e.datum, s.datum)
    if s.wortlaut and len(s.wortlaut) > len(e.wortlaut or ""):
        e.wortlaut = s.wortlaut
    if s.jahre:
        e.jahre = s.jahre if not e.jahre else (min(e.jahre[0], s.jahre[0]), max(e.jahre[1], s.jahre[1]))


def block_von(h: str, groesse: int) -> tuple[str, int]:
    m = re.match(r"(§|Art) (\d+)", h)
    if not m:
        return ("ohne", 0)
    return ("p" if m.group(1) == "§" else "art", int(m.group(2)) // groesse)


def geschaetzte_groesse(en: Eintrag) -> int:
    return 900 + len(en.wortlaut or "") + sum(len(v.satz.einordnung) + 220 for v in en.vorkommen)


def seiten_bilden(g: Gesetz) -> None:
    """Teilt die Rechtssätze eines Gesetzes auf Seiten: eine Seite, bei mehr als `GROSS_AB` Rechtssätzen je Block von Paragraphen
    eine (Artikel und Rechtssätze ohne Angabe der Bestimmung auf eigenen Seiten)."""
    alle = sorted(g.eintraege.values(), key=lambda e: (stelle_schluessel_haupt(e.stellen()[0]), e.nr))
    titel = f"Rechtsprechung: {g.kurz}"
    if len(alle) <= GROSS_AB:
        g.seiten = [Seite(f"rechtsprechung/{g.slug}.html", titel, alle)]
        return
    for groesse in BLOCKGROESSEN:
        gruppen: dict[tuple[str, int], list[Eintrag]] = defaultdict(list)
        for en in alle:
            gruppen[block_von(en.stellen()[0], groesse)].append(en)
        if all(sum(geschaetzte_groesse(en) for en in gr) <= SEITE_MAX for gr in gruppen.values()):
            break
    g.blockgroesse = groesse
    reihenfolge = sorted(gruppen, key=lambda k: ({"p": 0, "art": 1, "ohne": 2}[k[0]], k[1]))
    for art, n in reihenfolge:
        von, bis = max(n * groesse, 1), n * groesse + groesse - 1
        if art == "p":
            pfad, bez = f"{von}-{bis}", f"§§ {von} bis {bis}"
        elif art == "art":
            pfad, bez = f"art-{von}-{bis}", f"Artikel {von} bis {bis}"
        else:
            pfad, bez = "ohne-angabe", "ohne Angabe der Bestimmung"
        g.seiten.append(Seite(f"rechtsprechung/{g.slug}/{pfad}.html", f"{titel}, {bez}", gruppen[(art, n)], bez))
    g.uebersicht = True


def gesetze_bilden(module: list[Modul], kennen: dict[str, dict]) -> list[Gesetz]:
    """Die Gesetze mit mindestens einem umgestellten Rechtssatz, nach Kürzel geordnet."""
    nach: dict[str, list[Modul]] = defaultdict(list)
    for m in module:
        nach[m.gesetz].append(m)
    out: list[Gesetz] = []
    slugs: Counter[str] = Counter()
    for ordner, ms in sorted(nach.items(), key=lambda kv: kv[0].lower()):
        eintraege: dict[str, Eintrag] = {}
        for m in ms:
            for pi, (gruppe, ids) in enumerate(zip(m.saetze, m.ids)):
                for satz, zid in zip(gruppe or [], ids):
                    zusammenfuehren(eintraege.setdefault(satz.nr, Eintrag(satz.nr)), Vorkommen(m, pi, satz, zid))
        if not eintraege:
            continue
        info = kennen.get(ordner, {})
        g = Gesetz(ordner=ordner, kurz=info.get("kurz", ordner), titel=info.get("titel", ""), slug=slug(info.get("kurz", ordner)),
                   seite=info.get("seite"), eintraege=eintraege, module=ms)
        slugs[g.slug] += 1
        out.append(g)
    doppelt = [s for s, n in slugs.items() if n > 1]
    if doppelt:
        raise ValueError(f"Seitenname für mehrere Gesetze gleich: {doppelt}")
    for g in out:
        seiten_bilden(g)
    return out


@dataclass
class Daten:
    module: list[Modul]
    gesetze: list[Gesetz]

    def seite_von(self, ordner: str, nr: str) -> str:
        """Pfad der Detailseite, auf der der Rechtssatz `nr` des Gesetzes (Verzeichnis `ordner`) steht."""
        return self._seiten[(ordner, nr)]

    def __post_init__(self) -> None:
        self._seiten = {(g.ordner, e.nr): s.pfad for g in self.gesetze for s in g.seiten for e in s.eintraege}
        self.nach_ordner = {g.ordner: g for g in self.gesetze}


def lade(wurzel: Path = ROOT) -> Daten:
    module = module_lesen(wurzel)
    return Daten(module, gesetze_bilden(module, gesetze_kennen(wurzel)))


def modul_anker(daten: Daten) -> dict[str, set[str]]:
    """Modulname → Anker, die die Modulseite durch die Tabelle bekommt (für die Linkprüfung ohne gebaute API-Dokumentation)."""
    return {m.name: {"Rechtsprechung", *(z for ids in m.ids for z in ids)} for m in daten.module if any(m.saetze)}


# --- HTML --------------------------------------------------------------------------------------------

def e(t: str) -> str:
    return html.escape(t, quote=True)


def inline_html(t: str) -> str:
    """Markdown der Einordnung (Code, Fettdruck) als HTML; Namen in Code-Schrift bleiben ohne Link."""
    out = html.escape(t, quote=False)
    out = re.sub(r"`([^`]+)`", r"<code>\1</code>", out)
    out = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", out)
    return out


def modul_kurz(name: str) -> str:
    return name.rsplit(".", 1)[-1]


def docs_url(modul: str, anker: str, ups: str) -> str:
    return f"{ups}docs/{modul.replace('.', '/')}.html#{anker}"


def stellen_zeile(e_: Eintrag) -> str:
    """Die Bestimmungen, unter denen die Module den Rechtssatz anführen, so wie sie dort stehen (ohne Doppel)."""
    voll: list[str] = []
    for v in e_.vorkommen:
        if v.satz.stelle and v.satz.stelle not in voll:
            voll.append(v.satz.stelle)
    return ", ".join(voll) or "ohne Angabe"


def eintrag_html(en: Eintrag, ups: str, anker_modul) -> str:
    e_ = e
    """Der Eintrag eines Rechtssatzes: Angaben, Wortlaut in »…« und die Einordnung je zitierendem Modul mit Link zurück.
    `anker_modul(vorkommen)` gibt den Anker in der Modulseite (die Zeile der Tabelle oder, ohne Tabelle, den Abschnitt)."""
    meta = [("Gericht", e_(en.gericht or "—")), ("Zeitraum", e_(jahre_anzeige(en.jahre))), ("Bestimmung", e_(stellen_zeile(en)))]
    if en.ecli:
        meta.append(("ECLI", f"<code>{e_(en.ecli)}</code>"))
    if en.gz:
        meta.append(("Geschäftszahlen", e_(en.gz)))
    if en.datum:
        meta.append(("Letzte Entscheidung", e_(en.datum)))
    dl = "".join(f"<dt>{k}</dt><dd>{v}</dd>" for k, v in meta)
    wl = (f'<p class="rs-wortlaut">»{e_(en.wortlaut)}«</p>' if en.wortlaut
          else '<p class="rs-wortlaut rs-ohne">Das Modul gibt den Wortlaut nicht wieder; er steht im RIS.</p>')
    zeilen = []
    for v in en.vorkommen:
        stelle = f" ({e_(v.satz.stelle)})" if v.satz.stelle else ""
        link = f'<a href="{e_(docs_url(v.modul.name, anker_modul(v), ups))}" title="{e_(v.modul.name)}">{e_(modul_kurz(v.modul.name))}</a>'
        text = inline_html(v.satz.einordnung) if v.satz.einordnung else "<em>ohne Einordnung im Modul</em>"
        zeilen.append(f"<li>{link}{stelle}: {text}</li>")
    return (f'<section class="rs" id="{e_(en.nr)}"><h3><a class="rs-nr" href="#{e_(en.nr)}">{e_(en.nr)}</a></h3>'
            f'<dl class="rs-meta">{dl}</dl>{wl}<h4>Einordnung in den Modulen</h4><ul class="rs-einordnung">{"".join(zeilen)}</ul></section>')


def stelle_id(h: str) -> str:
    return "ohne-angabe" if h == "ohne Angabe" else re.sub(r"[^a-z0-9]+", "-", h.lower().replace("§", "p")).strip("-")


def seite_html(g: Gesetz, s: Seite, anker_modul) -> str:
    """Der Text einer Detailseite (HTML-Fragment mit Überschrift): Einleitung, Übersicht nach Bestimmung, die Einträge."""
    ups = "../" * (s.pfad.count("/"))
    titel = f"Rechtsprechung: {g.kurz}" + (f", {s.bez}" if s.bez else "")
    kopf = [f'<p class="quelle"><a href="{ups}rechtsprechung.html">← Rechtsprechung</a>']
    if g.uebersicht:
        kopf.append(f'<a href="{ups}rechtsprechung/{g.slug}.html">← {e(g.kurz)}: alle Bereiche</a>')
    if g.seite:
        kopf.append(f'<a href="{ups}{g.seite}">{e(g.kurz)}: Gliederung und Stand</a>')
    teile = [" · ".join(kopf) + "</p>", f"<h1>{e(titel)}</h1>"]
    namen = f"{e(g.kurz)}" + (f" ({e(g.titel)})" if g.titel else "")
    teile.append(f"<p>Rechtssätze der Gerichte, die die Module zu {namen} zitieren, mit Gericht, ECLI, Geschäftszahlen, "
                 "dem Wortlaut in »…« und der Einordnung je Modul. Die Einordnung ist unsere eigene Wiedergabe, kein Wortlaut des Gerichts; "
                 'sie verweist auf die Zeile im Modul, wo der Rechtssatz angeführt wird.</p>')
    teile.append('<p>Quelle der Rechtssätze: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Rechtsprechung allein ist keine '
                 'Rechtsauskunft; sie ist hier nur zur Orientierung dem Gesetz zugeordnet.</p>')
    # Übersicht nach Bestimmung
    nach: dict[str, list[Eintrag]] = defaultdict(list)
    for en in s.eintraege:
        for h in en.stellen():
            nach[h].append(en)
    # Einträge je Bestimmung (unter der kleinsten Bestimmung, die der Rechtssatz nennt)
    erste: dict[str, list[Eintrag]] = defaultdict(list)
    for en in s.eintraege:
        erste[en.stellen()[0]].append(en)
    stellen = sorted(nach, key=stelle_schluessel_haupt)

    def stelle_zelle(h: str) -> str:
        # Nur Bestimmungen mit Überschrift auf dieser Seite sind Linkziele; die übrigen (nur mitgenannt) stehen als Text.
        return f'<a href="#{stelle_id(h)}">{e(h)}</a>' if h in erste else e(h)

    zeilen = "".join(
        f'<tr><td>{stelle_zelle(h)}</td><td data-wert="{len(nach[h])}">{len(nach[h])}</td><td>'
        + ", ".join(f'<a href="#{e(x.nr)}">{e(x.nr)}</a>' for x in sorted(nach[h], key=lambda x: x.nr)) + "</td></tr>"
        for h in stellen)
    teile.append('<h2 id="uebersicht">Übersicht nach Bestimmung</h2>')
    teile.append('<div class="table-wrap"><table class="sortierbar rs-uebersicht"><thead><tr><th data-filter="text">Bestimmung</th>'
                 '<th data-art="zahl" data-filter="zahl">Rechtssätze</th><th data-filter="text">Nummern</th></tr></thead>'
                 f"<tbody>{zeilen}</tbody></table></div>")
    for h in sorted(erste, key=stelle_schluessel_haupt):
        teile.append(f'<h2 id="{stelle_id(h)}">{e(h)}</h2>')
        teile += [eintrag_html(en, ups, anker_modul) for en in sorted(erste[h], key=lambda x: x.nr)]
    return "\n".join(teile)


def block_uebersicht_html(g: Gesetz) -> str:
    """Die Seite `rechtsprechung/<slug>.html` eines geteilten Gesetzes: die Blöcke mit Zahlen."""
    zeilen = "".join(
        f'<tr><td><a href="{e(s.pfad.removeprefix("rechtsprechung/"))}">{e(s.bez)}</a></td>'
        f'<td data-wert="{len(s.eintraege)}">{len(s.eintraege)}</td></tr>' for s in g.seiten)
    namen = f"{e(g.kurz)}" + (f" ({e(g.titel)})" if g.titel else "")
    kopf = ['<p class="quelle"><a href="../rechtsprechung.html">← Rechtsprechung</a>' + (f' · <a href="../{g.seite}">{e(g.kurz)}: Gliederung und Stand</a>' if g.seite else "") + "</p>"]
    return "\n".join(kopf + [
        f"<h1>Rechtsprechung: {e(g.kurz)}</h1>",
        f"<p>Zu {namen} gibt es {len(g.eintraege)} Rechtssätze in den Modulen. Weil die Seite sonst sehr lang würde, sind sie nach "
        f"Blöcken zu je {g.blockgroesse} Paragraphen auf {len(g.seiten)} Seiten verteilt.</p>",
        '<div class="table-wrap"><table class="sortierbar"><thead><tr><th data-filter="text">Bestimmungen</th>'
        '<th data-art="zahl" data-filter="zahl">Rechtssätze</th></tr></thead>'
        f"<tbody>{zeilen}</tbody></table></div>"])


def seiten_html(daten: Daten, anker_modul) -> list[dict]:
    """Alle Detailseiten als {rel_url, titel, body}."""
    out = []
    for g in daten.gesetze:
        if g.uebersicht:
            out.append({"rel_url": f"rechtsprechung/{g.slug}.html", "titel": f"Rechtsprechung: {g.kurz}", "body": block_uebersicht_html(g)})
        for s in g.seiten:
            out.append({"rel_url": s.pfad, "titel": s.titel, "body": seite_html(g, s, anker_modul)})
    return out


def uebersicht_html(daten: Daten, z: dict | None = None) -> str:
    """Der Text von `rechtsprechung.html`: Einleitung, Tabelle der Gesetze mit Zahlen, darunter wie gezählt wird."""
    q = zaehlung(daten.module)
    anzahl = sum(len(g.eintraege) for g in daten.gesetze)
    zeilen = []
    for g in sorted(daten.gesetze, key=lambda g: (-len(g.eintraege), g.kurz.lower())):
        gerichte = Counter(en.gericht or "ohne Angabe" for en in g.eintraege.values())
        gz = ", ".join(f"{k} {v}" for k, v in gerichte.most_common(4)) + (", …" if len(gerichte) > 4 else "")
        ziel = f"rechtsprechung/{g.slug}.html" if g.uebersicht else g.seiten[0].pfad
        module = len({v.modul.name for en in g.eintraege.values() for v in en.vorkommen})
        titel = f"{e(g.titel)}" if g.titel else "—"
        zeilen.append(f'<tr><td><a href="{e(ziel)}">{e(g.kurz)}</a></td><td>{titel}</td>'
                      f'<td data-wert="{len(g.eintraege)}">{len(g.eintraege)}</td><td data-wert="{module}">{module}</td><td>{e(gz)}</td></tr>')
    kopf = ('<tr><th data-filter="text">Gesetz</th><th data-filter="text">Titel</th><th data-art="zahl" data-filter="zahl">Rechtssätze</th>'
            '<th data-art="zahl" data-filter="zahl">Module</th><th data-filter="text">Gerichte</th></tr>')
    return "\n".join([
        "<h1>Rechtsprechung</h1>",
        f"<p>Die Lean-Module zitieren {anzahl} Rechtssätze von Gerichten, jeweils mit ihrer Einordnung: was der Rechtssatz zum Gesetz sagt und "
        "ob und wo das Modell ihn umsetzt. Hier stehen sie je Gesetz auf einer Seite, mit Gericht, ECLI, Geschäftszahlen und dem Wortlaut in »…«.</p>",
        '<p>In der <a href="docs/AustrianLawLean.html">API-Dokumentation</a> zeigt jedes Modul nur eine kurze Tabelle; die Nummer führt hierher. '
        '<a href="#wie-gezaehlt-wird">Wie gezählt wird</a>.</p>',
        f'<div class="table-wrap"><table class="sortierbar"><thead>{kopf}</thead><tbody>{"".join(zeilen)}</tbody></table></div>',
        '<h2 id="wie-gezaehlt-wird">Wie gezählt wird</h2>',
        f"<p>Die Seiten entstehen aus dem Abschnitt „Rechtsprechung“ im Kopf der Lean-Module ({q['module']} Module). Ein Rechtssatz steht je Gesetz "
        f"einmal da, auch wenn mehrere Module ihn anführen: Er hat dann mehrere Einordnungen, jede mit Link auf die Zeile ihres Moduls. "
        f"Hier sind {anzahl} verschiedene Rechtssätze in {len(daten.gesetze)} Gesetzen erfasst ({q['rechtssaetze']} Zeilen in den Modulen).</p>",
        "<p>Nicht umgestellt sind Listenpunkte ohne Nummer eines Rechtssatzes (etwa „gelesen, nicht verwertet“), Verwaltungsgerichtshof-Zitate "
        "ohne Rechtssatznummer und Listenpunkte, deren Wortlaut nicht in »…« steht; sie bleiben in der Liste des Moduls. Gerichte nach der "
        "Angabe im Modul (OGH, OLG, LG als zweite Instanz); die Einordnung ist eigener Text, kein Zitat. Gesetze mit mehr als "
        f"{GROSS_AB} Rechtssätzen sind nach der Nummer der Paragraphen auf mehrere Seiten verteilt (Blöcke zu 100, bei dichter Rechtsprechung zu 50, 25 oder 10 Paragraphen).</p>",
        '<p>Quelle der Rechtssätze ist das Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft.</p>'])


# --- Modulseite der API-Dokumentation ------------------------------------------------------------------

DOCS_CSS = """
/* Rechtsprechung als Tabelle (site/build.py, tools/rechtsprechung_seite.py); Farben von doc-gen4, die dort hell und dunkel unterscheiden */
.rs-tabelle { overflow-x: auto; margin: 1em 0; }
.rs-tabelle table { border-collapse: collapse; width: 100%; font-size: .92em; }
.rs-tabelle th, .rs-tabelle td { padding: .3em .6em; border-bottom: 1px solid var(--tags-border-color); text-align: left; vertical-align: top; }
.rs-tabelle thead th { background: var(--header-bg); border-bottom-width: 2px; white-space: nowrap; }
.rs-tabelle td.rs-stelle, .rs-tabelle td.rs-nr, .rs-tabelle td.rs-zeit, .rs-tabelle td.rs-modell { white-space: nowrap; }
.rs-tabelle tr:target td { background: var(--code-bg); }
.rs-rest-kopf { margin-top: 1.2em; font-weight: bold; }
"""

TAG = re.compile(r"<(/?)(ul|ol|li|h[1-6]|div|table)\b[^>]*>")
H2_RS = re.compile(r'<h2 id="Rechtsprechung"[^>]*>.*?</h2>', re.S)
KEINE_TAGS = re.compile(r"<[^>]+>")


def listen_im_abschnitt(t: str, ab: int) -> tuple[list[tuple[int, int]], list[tuple[int, int]]] | None:
    """Ab Position `ab` (hinter der Überschrift): die obersten Listen `[(Anfang, Ende)]` und alle Listenpunkte der obersten Ebene
    `[(Anfang, Ende)]`, bis zur nächsten Überschrift (Ebene 1 oder 2) oder bis zum Ende des Blocks. `None` bei geordneter Liste."""
    tiefe = 0
    listen, punkte = [], []
    ul_anfang = li_anfang = 0
    for m in TAG.finditer(t, ab):
        zu, name = bool(m.group(1)), m.group(2)
        if tiefe == 0 and (name in ("h1", "h2") or name in ("div", "table")):
            break
        if name == "ol":
            return None
        if name == "ul":
            if not zu:
                if tiefe == 0:
                    ul_anfang = m.start()
                tiefe += 1
            else:
                tiefe -= 1
                if tiefe == 0:
                    listen.append((ul_anfang, m.end()))
        elif name == "li" and tiefe == 1:
            if not zu:
                li_anfang = m.start()
            else:
                punkte.append((li_anfang, m.end()))
    return listen, punkte


def modul_tabelle(m: Modul, seite_von, ups: str) -> str:
    """Die Tabelle der umgestellten Rechtssätze eines Moduls (HTML). `seite_von(ordner, nr)` gibt den Pfad der Detailseite."""
    saetze = [(s, zid) for gruppe, ids in zip(m.saetze, m.ids) for s, zid in zip(gruppe or [], ids)]
    modell = any(s.modell for s, _ in saetze)
    zeilen = []
    for s, zid in saetze:
        href = f"{ups}{seite_von(m.gesetz, s.nr)}#{s.nr}"
        zellen = [f'<td class="rs-stelle">{e(s.stelle or "—")}</td>',
                  f'<td class="rs-nr"><a href="{e(href)}">{e(s.nr)}</a></td>',
                  f"<td>{e(s.gericht or '—')}</td>",
                  f'<td class="rs-zeit">{e(jahre_anzeige(s.jahre))}</td>']
        if modell:
            zellen.append(f'<td class="rs-modell">{ {"ja": "modelliert", "nein": "nicht modelliert", "": "—"}[s.modell] }</td>')
        zellen.append(f"<td>{e(s.kurz or '—')}</td>")
        zeilen.append(f'<tr id="{e(zid)}">' + "".join(zellen) + "</tr>")
    kopf = ["§", "Rechtssatz", "Gericht", "Zeitraum"] + (["Modell"] if modell else []) + ["Einordnung"]
    return ('<div class="rs-tabelle"><table><thead><tr>' + "".join(f"<th>{k}</th>" for k in kopf) + "</tr></thead><tbody>"
            + "".join(zeilen) + "</tbody></table></div>")


def seite_ersetzen(text: str, m: Modul, seite_von) -> tuple[str, str]:
    """Ersetzt in der HTML-Seite eines Moduls die Liste hinter `<h2 id="Rechtsprechung">` durch die Tabelle; nicht umgestellte
    Listenpunkte bleiben als Liste darunter. Gibt (neuer Text, Ausgang): `umgestellt`, `teilweise` oder der Grund, warum die Seite
    unverändert blieb (`keine Überschrift`, `Zählung`, `keine Liste`, `Prüfung`)."""
    ups = "../" * (m.name.count(".") + 1)   # von der Seite des Moduls zur Wurzel der Webseite (docs/AustrianLawLean/ZPO/X.html: dreimal)
    if not any(m.saetze):
        return text, "keine Rechtssätze"
    h = H2_RS.search(text)
    if not h:
        return text, "keine Überschrift"
    gefunden = listen_im_abschnitt(text, h.end())
    if gefunden is None:
        return text, "geordnete Liste"
    listen, punkte = gefunden
    if not listen:
        return text, "keine Liste"
    if len(punkte) != len(m.punkte):
        return text, "Zählung"
    for (a, b), p, gruppe in zip(punkte, m.punkte, m.saetze):
        if gruppe and not all(s.nr in KEINE_TAGS.sub("", text[a:b]) for s in gruppe):
            return text, "Prüfung"
    rest = [text[a:b] for (a, b), gruppe in zip(punkte, m.saetze) if not gruppe]
    neu = modul_tabelle(m, seite_von, ups)
    if rest:
        neu += '<p class="rs-rest-kopf">Weitere Angaben zur Rechtsprechung (nicht in der Tabelle):</p><ul>' + "".join(rest) + "</ul>"
    # Die erste Liste wird zur Tabelle (mit den übrigen Punkten darunter); weitere Listen im Abschnitt entfallen, Absätze dazwischen bleiben
    aus, pos = [], 0
    for i, (a, b) in enumerate(listen):
        aus += [text[pos:a], neu if i == 0 else ""]
        pos = b
    aus.append(text[pos:])
    return "".join(aus), "teilweise" if rest else "umgestellt"


def docs_umstellen(docs: Path, daten: Daten) -> dict:
    """Stellt die Seiten der API-Dokumentation (kopierte Ausgabe von doc-gen4) um und hängt die Formatierung an `style.css`.
    Gibt die Zählung zurück (`module`, je Ausgang, `eintraege …`); `unveraendert_module` nennt die Module, die nicht umgestellt werden
    konnten, mit Grund."""
    z: Counter[str] = Counter({k: 0 for k in ("module_umgestellt", "module_unveraendert", "punkte_umgestellt", "punkte_unveraendert",
                                                "rechtssaetze_in_tabellen")})
    nicht: dict[str, str] = {}
    umgestellt: set[str] = set()
    for m in daten.module:
        datei = docs / (m.name.replace(".", "/") + ".html")
        if not any(m.saetze):
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = "keine umstellbaren Rechtssätze"
            continue
        if not datei.is_file():
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = "Seite fehlt in der API-Dokumentation"
            continue
        text = datei.read_text(encoding="utf-8")
        neu, ausgang = seite_ersetzen(text, m, daten.seite_von)
        if ausgang in ("umgestellt", "teilweise"):
            datei.write_text(neu, encoding="utf-8")
            umgestellt.add(m.name)
            z["module_umgestellt"] += 1
            z["punkte_umgestellt"] += sum(1 for g in m.saetze if g)
            z["punkte_unveraendert"] += sum(1 for g in m.saetze if not g)
            z["rechtssaetze_in_tabellen"] += sum(len(g) for g in m.saetze if g)
        else:
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = ausgang
    css = docs / "style.css"
    if css.is_file() and umgestellt and "rs-tabelle" not in css.read_text(encoding="utf-8"):
        css.write_text(css.read_text(encoding="utf-8") + DOCS_CSS, encoding="utf-8")
    return {**z, "umgestellt": umgestellt, "nicht": nicht}


def zaehlung_text(daten: Daten, z: dict | None = None) -> str:
    q = zaehlung(daten.module)
    zeilen = [f"Rechtsprechung (Quelle: Lean-Dateien): {q['module']} Module mit Abschnitt, {q['eintraege']} Listenpunkte; "
              f"umstellbar: {q['eintraege_umgestellt']} Listenpunkte in {q['module_umgestellt']} Modulen "
              f"({q['rechtssaetze']} Rechtssätze, {sum(len(g.eintraege) for g in daten.gesetze)} verschiedene in {len(daten.gesetze)} Gesetzen), "
              f"bleiben Liste: {q['eintraege_unveraendert']} Listenpunkte."]
    if z is not None:
        zeilen.append(f"API-Dokumentation: {z.get('module_umgestellt', 0)} Module mit Tabelle ({z.get('punkte_umgestellt', 0)} Listenpunkte umgestellt, "
                      f"{z.get('rechtssaetze_in_tabellen', 0)} Rechtssätze in Tabellen), {z.get('module_unveraendert', 0)} Module unverändert "
                      f"({z.get('punkte_unveraendert', 0)} Listenpunkte bleiben Liste).")
        gruende = Counter(g for n, g in z["nicht"].items() if g != "keine umstellbaren Rechtssätze")
        if gruende:
            zeilen.append("Nicht umgestellt trotz Rechtssätzen: " + ", ".join(f"{k}: {v}" for k, v in gruende.most_common()))
    return "\n".join(zeilen)


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--statistik", action="store_true")
    p.add_argument("--zeige", type=Path, help="Tabelle der Datei als Text")
    a = p.parse_args(argv)
    daten = lade()
    if a.zeige:
        for m in daten.module:
            if m.datei == a.zeige.as_posix() or m.name.endswith(a.zeige.stem):
                for gruppe in m.saetze:
                    for s in gruppe or []:
                        print(f"{hauptstelle(s.stelle) if s.stelle else '—':10} {s.nr:12} {s.gericht or '—':10} {jahre_anzeige(s.jahre):10} {s.modell or '-':5} {s.kurz}")
        return 0
    print(zaehlung_text(daten))
    for g in sorted(daten.gesetze, key=lambda g: -len(g.eintraege))[:12]:
        print(f"  {g.kurz:10} {len(g.eintraege):5} Rechtssätze, {len(g.seiten)} Seite(n)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
