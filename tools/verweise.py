#!/usr/bin/env python3
"""Findet Verweise ins Leere im geltenden Text eines Bundesgesetzes (RIS), Issue #911.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/verweise.py TEG
    python3 tools/verweise.py "EStG 1988" --alle
    python3 tools/verweise.py --gesetzesnummer 10001905 --json
    python3 tools/verweise.py --html gesetz.html          # lokale Datei statt RIS (Tests)

Das Gesetz wird mit einer einzigen Abfrage als „Gesamte Rechtsvorschrift“ geholt (die Adresse nennt das RIS selbst
in `GesamteRechtsvorschriftUrl`; Abruf über `ris.get`, also mit User-Agent und Zähler) und in `.ris-cache/`
(nicht im Repo) abgelegt. Der Name ist der Kurzname aus `stand.json` (ohne Netz aufgelöst), eine Gesetzesnummer
oder, sonst, ein Titel (eine zusätzliche Suche über `ris.py`).

Der Text wird nach der RIS-Gliederung zerlegt (Bestimmung, Absatz „(1)“, Ziffer „1.“, Litera „a)“). Dann werden alle
Verweise der Form „§ n Abs m Z k lit a“ und „Art n“ gesucht, auch Aufzählungen („§§ 5 und 6“, „Abs. 1 und 2“),
Bereiche („§§ 14 bis 16“), Buchstabenparagraphen („§ 12a“), Ziffern mit Buchstaben („Z 3a“) und Verweise innerhalb
derselben Bestimmung („Abs. 2“, „Z 3“). Verweise auf andere Gesetze („des ABGB“, „der Strafprozessordnung“,
„Art. 8 EMRK“) werden erkannt und übersprungen; „dieses Bundesgesetz“ zählt als dasselbe Gesetz.

Befund je Verweis:
    existiert        die Stelle gibt es in der geltenden Fassung
    existiert nicht  die Bestimmung, der Absatz, die Ziffer oder die Litera fehlt, oder die Stelle ist „entfallen“
    unsicher         das Werkzeug kann es nicht entscheiden (Bereichsende fehlt, Absatz nicht beziffert, unklares Gesetz)
Dazu eine Einordnung, die die häufigsten Fehlalarmursachen nennt (Inkrafttretens- und Übergangsbestimmung,
anderes Gesetz im Satz davor, Verweis auf eine Stelle der Stammfassung, Bereichsende, nicht bezifferte Absätze).

Der Befund ist ein Hinweis, keine Rechtsaussage. Jeder Fund muss am RIS-Text selbst gelesen und gegen das
Übergangsrecht geprüft werden (AGENTS.md, Abschnitt 3.4; `Grundlagen.Verweispruefung`). Das Werkzeug erkennt nicht, ob
eine vorhandene Stelle inhaltlich das richtige Ziel ist (z. B. EPG § 5 Abs 2: „Z 2“ gibt es, ist seit 2025 aber ein
anderes Verbot).

Abfragen: höchstens `--max-abfragen` (Standard 5) je Lauf, `--pause` Sekunden vor jeder Abfrage (Standard 2),
nichts parallel. Nur Standardbibliothek.
Exit-Code 0, wenn der Lauf gelungen ist (auch mit Funden), 2 bei Fehlern (Gesetz nicht gefunden, Abfragegrenze).
"""

from __future__ import annotations

import argparse
import datetime
import html as htmllib
import json
import re
import sys
import time
from html.parser import HTMLParser
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ris  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / ".ris-cache"
GESAMT_URL = "https://ogd.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer={nr}&FassungVom={datum}"


# --- Zerlegung des RIS-Textes -----------------------------------------------------------------------------------


class Knoten:
    """Ein Absatz, eine Ziffer oder eine Litera mit ihrem eigenen Text."""

    def __init__(self, art: str, label: str, ebene: int = 0):
        self.art = art          # "abs", "z", "lit", "wurzel"
        self.label = label      # "1", "3a", "a", "" (Wurzel)
        self.ebene = ebene
        self.text = ""
        self.kinder: list[Knoten] = []
        self.als_ueberschrift = False   # Ziffer als Überschrift „17a. „GEH- UND RADWEG““ gesetzt (Bildzeichen der StVO)
        self.bild = False       # enthält ein Bild oder eine Tabelle (die Gliederung ist dann im Text nicht sichtbar)

    def finde(self, art: str, label: str) -> "Knoten | None":
        """Erster Nachkomme der Art mit dem Label (in beliebiger Tiefe)."""
        for k in self.kinder:
            if k.art == art and k.label == label:
                return k
            gefunden = k.finde(art, label)
            if gefunden:
                return gefunden
        return None

    def alle(self):
        for k in self.kinder:
            yield k
            yield from k.alle()


class Bestimmung:
    """Ein Paragraph, ein Artikel oder eine Anlage."""

    def __init__(self, bezeichnung: str):
        self.bezeichnung = bezeichnung            # „§ 21“, „Art. 31“, „Art. 1 § 5“
        self.artikel, self.par, self.anlage = parse_bezeichnung(bezeichnung)
        self.wurzel = Knoten("wurzel", "")
        self.absaetze: list[Knoten] = []
        self.geerbte_ueberschrift = ""         # letzte Paragraphenüberschrift davor (für Bestimmungen ohne eigene)
        self.ueberschriften: list[str] = []   # Überschriften unmittelbar vor und über der Bestimmung
        self.abschnitt = ""                   # zuletzt gesehene Abschnittsüberschrift (gilt, bis eine neue kommt)

    def abs_(self, label: str) -> "Knoten | None":
        return next((a for a in self.absaetze if a.label == label), None)

    def gesamttext(self) -> str:
        return " ".join([self.wurzel.text] + [k.text for k in self.wurzel.alle()])


def label_norm(s: str) -> str:
    return re.sub(r"[\s().]", "", s).lower()


def parse_bezeichnung(b: str) -> tuple[str | None, str | None, bool]:
    b = b.replace("\xa0", " ").strip()
    if re.match(r"(?i)anl", b):
        return None, None, True
    art = re.search(r"(?i)\bArt(?:ikel|\.)?\s*(\d+[a-z]*)", b)
    par = re.search(r"§\s*(\d+[a-z]*\d{0,2})", b)    # „§ 365m1“ (GewO)
    return (art.group(1).lower() if art else None, par.group(1).lower() if par else None, False)


def bereinigen(roh: str) -> str:
    """Wirft Vorlesefassung (sr-only), Skripte und Kopf weg; das spart Platz im Zwischenspeicher."""
    roh = re.sub(r'(?s)<span class="sr-only">.*?</span>', "", roh)
    roh = re.sub(r"(?s)<(style|script|head)[^>]*>.*?</\1>", " ", roh)
    return roh


INLINE_ABS_RE = re.compile(r"(?:§\s*\d+[a-z]*\.?\s*)?\(\s*(\d+[a-z]*)\s*\)\s*")
INLINE_ABS_ANFANG_RE = re.compile(r"(?:§\s*\d*[a-z]*\.?\s*)?(?:\(\s*\d*[a-z]*\s*)?")


class _RisParser(HTMLParser):
    """Liest die Gesamte Rechtsvorschrift des RIS: je Bestimmung ein `documentContent`-Block mit einer
    Überschrift `h2.onlyScreenreader` und dem Normtext in `…_TextContainer_…`. Absätze stehen als `span.Absatzzahl`,
    als Listenelement „(3)“ oder als Textanfang „(1)“ eines Absatzes `p.Abs`; Ziffern und Litera als `div.SymE<n>`
    oder (StVO § 53 usw.) als Überschrift `h4.ErlUeberschrL` mit „1a.“."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.bestimmungen: list[Bestimmung] = []
        self.cur: Bestimmung | None = None
        self.knoten: Knoten | None = None
        self.sammle: str | None = None      # "h2", "h4", "absatzzahl", "sym"
        self.puffer = ""
        self.sym_ebene = 0
        self.skip_tief = 0                  # Überschriften (h3, h5, h6) und Skripte überspringen
        self.sym_div_tiefe = 0
        self.span_tiefe = 0
        self.h4_klasse = ""
        self.abschnitt = ""
        self.letzte_ueb = ""
        self.text_tiefe = 0                 # > 0 innerhalb des Normtexts; „Beachte“-Hinweise u. a. bleiben draußen
        self.para_offen = False             # Textanfang eines p.Abs: beginnt er mit „(1)“?
        self.para_puffer = ""
        self.abs_wartet = False             # Absatzzahl war nur „(“, die Ziffer kommt im nächsten Text

    # Hilfsmittel -------------------------------------------------------------------------------------------
    def _neuer_absatz(self, label: str):
        if self.cur is None:
            return
        k = Knoten("abs", label)
        self.cur.absaetze.append(k)
        self.cur.wurzel.kinder.append(k)
        self.knoten = k

    def _neue_aufzaehlung(self, ebene: int, label: str):
        if self.cur is None:
            return
        art = "lit" if re.fullmatch(r"[a-z]+", label) else "z" if label[:1].isdigit() else "strich"
        k = Knoten(art, label, ebene)
        # Elternteil: der letzte Knoten mit kleinerer Ebene innerhalb des aktuellen Absatzes
        letzter = self.cur.absaetze[-1] if self.cur.absaetze else self.cur.wurzel
        while True:
            kandidat = next((x for x in reversed(letzter.kinder) if x.art != "abs"), None)
            if kandidat is not None and kandidat.ebene < ebene:
                letzter = kandidat
                continue
            break
        if art == "lit" and letzter.art != "z":   # „17a. „GEH- UND RADWEG“ a) b)“: die Litera stehen auf derselben Ebene wie die Ziffer
            z_davor = next((x for x in reversed(letzter.kinder) if x.art != "abs"), None)
            if z_davor is not None and z_davor.art == "z" and z_davor.ebene == ebene and z_davor.als_ueberschrift:
                letzter = z_davor
            elif (z_davor is not None and z_davor.art == "z" and z_davor.ebene >= ebene and z_davor.kinder
                  and z_davor.kinder[-1].art == "lit" and len(z_davor.kinder[-1].label) == 1 and len(label) == 1
                  and ord(label) == ord(z_davor.kinder[-1].label) + 1):
                letzter = z_davor   # UmgrStG § 4: „1. a)“ steht eingerückt, „b)“ bis „d)“ in der Ebene der Ziffer
        letzter.kinder.append(k)
        self.knoten = k

    def _anhaengen(self, data: str):
        if self.knoten is not None:
            self.knoten.text += data

    def _para_entscheiden(self, ende: bool = False):
        """Textanfang eines p.Abs: „(1) Text“ beginnt einen Absatz, sonst läuft der Text im bisherigen Knoten weiter."""
        s = self.para_puffer.lstrip()
        m = INLINE_ABS_RE.match(s)
        if m:
            self.para_offen = False
            self._neuer_absatz(label_norm(m.group(1)))
            self._anhaengen(s[m.end():])
        elif not ende and len(s) < 24 and INLINE_ABS_ANFANG_RE.fullmatch(s):
            return   # noch unentschieden („§ 30b“ vor „(1)“)
        else:
            self.para_offen = False
            self._anhaengen(self.para_puffer)
        self.para_puffer = ""

    # HTMLParser ---------------------------------------------------------------------------------------------
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        cls = a.get("class", "") or ""
        if self.para_offen and tag in ("p", "div", "ol", "ul", "li", "h4", "br"):
            self._para_entscheiden(ende=True)
        if tag == "div":
            if "TextContainer" in (a.get("id") or ""):
                self.text_tiefe = 1
            elif self.text_tiefe:
                self.text_tiefe += 1
        if tag == "h2" and "onlyScreenreader" in cls:
            self.sammle, self.puffer = "h2", ""
            return
        if tag == "h4" and self.cur is not None and self.text_tiefe:
            self.sammle, self.puffer, self.h4_klasse = "h4", "", cls
            return
        if tag in ("h1", "h3", "h4", "h5", "h6", "script", "style"):
            self.skip_tief += 1
            return
        if self.cur is None or not self.text_tiefe:
            return
        if tag in ("img", "table") and self.knoten is not None:
            self.knoten.bild = True
        if self.sammle == "absatzzahl" and tag == "span":
            self.span_tiefe += 1
        elif tag == "span" and "Absatzzahl" in cls:
            self.sammle, self.puffer, self.span_tiefe = "absatzzahl", "", 1
        elif tag == "div" and re.search(r"\bSymE(\d)\b", cls):
            self.sammle, self.puffer = "sym", ""
            self.sym_ebene = int(re.search(r"\bSymE(\d)\b", cls).group(1))
            self.sym_div_tiefe = 1
        elif tag == "div" and self.sammle == "sym":
            self.sym_div_tiefe += 1
        elif tag == "p" and cls.startswith(("Abs", "Satznach")):
            self.para_offen, self.para_puffer = True, ""
        if tag in ("p", "br", "div", "li", "tr") and self.sammle is None and not self.para_offen:
            self._anhaengen(" ")

    def handle_endtag(self, tag):
        if self.para_offen and tag in ("p", "div", "li", "ol"):
            self._para_entscheiden(ende=True)
        if tag == "div" and self.text_tiefe:
            self.text_tiefe -= 1
        if tag == "h4" and self.sammle == "h4":
            ueb = re.sub(r"\s+", " ", self.puffer.replace("\xa0", " ")).strip()
            self.sammle = None
            z = re.match(r"(\d+[a-z]*)\.\s*(.*)", ueb) if self.h4_klasse.startswith("ErlUeberschrL") else None
            if z:   # „1a. „PARKEN““: Ziffer als Überschrift (Bildzeichen der StVO)
                self._neue_aufzaehlung(1, label_norm(z.group(1)))
                self.knoten.als_ueberschrift = True
                self._anhaengen(z.group(2))
                return
            self.cur.ueberschriften.append(ueb)
            if self.h4_klasse.startswith("UeberschrPara"):
                self.letzte_ueb = ueb
            if self.h4_klasse.startswith("UeberschrG1"):
                self.abschnitt = ueb
            elif self.h4_klasse.startswith("UeberschrG2"):
                self.abschnitt = (self.abschnitt + " " + ueb).strip()
            self.cur.abschnitt = self.abschnitt
            return
        if tag in ("h1", "h3", "h4", "h5", "h6", "script", "style"):
            self.skip_tief = max(0, self.skip_tief - 1)
            return
        if tag == "h2" and self.sammle == "h2":
            bez = re.sub(r"\s+", " ", self.puffer.replace("\xa0", " ")).strip()
            self.sammle = None
            if re.match(r"(?i)^(§|art|anl)", bez):
                self.cur = Bestimmung(bez)
                self.cur.abschnitt = self.abschnitt
                self.cur.geerbte_ueberschrift = self.letzte_ueb
                self.bestimmungen.append(self.cur)
                self.knoten = self.cur.wurzel
            else:
                self.cur, self.knoten = None, None
            return
        if tag == "span" and self.sammle == "absatzzahl":
            self.span_tiefe -= 1
            if self.span_tiefe > 0:
                return
            self.sammle = None
            m = re.search(r"\(\s*(\d+\s*[a-z]*)\s*\)", self.puffer)
            if m:
                self._neuer_absatz(label_norm(m.group(1)))
            elif self.puffer.strip() == "(":
                self.abs_wartet = True       # „(“ und „1)“ stehen in getrennten spans
            return
        if tag == "div" and self.sammle == "sym":
            self.sym_div_tiefe -= 1
            if self.sym_div_tiefe <= 0:
                self.sammle = None
                label = label_norm(self.puffer)
                m = re.fullmatch(r"\(\s*(\d+\s*[a-z]*)\s*\)\s*(\d+[a-z]*\.|[a-z]{1,2}\))?", self.puffer.replace("\xa0", " ").strip())
                if m:   # „(3)“ oder „(2) 1.“ als Listenelement gesetzt (kommt im RIS vor): ein Absatz, ggf. mit seiner ersten Ziffer
                    self._neuer_absatz(label_norm(m.group(1)))
                    if m.group(2):
                        self._neue_aufzaehlung(self.sym_ebene, label_norm(m.group(2)))
                elif label:
                    mz = re.fullmatch(r"(\d+[a-z]*\.)\s*([a-z]{1,2}\))", self.puffer.replace("\xa0", " ").strip())
                    if mz:   # „2. a)“ in einer Marke: Ziffer mit erster Litera
                        self._neue_aufzaehlung(self.sym_ebene, label_norm(mz.group(1)))
                        self._neue_aufzaehlung(self.sym_ebene + 1, label_norm(mz.group(2)))
                    else:
                        self._neue_aufzaehlung(self.sym_ebene, label)

    def handle_data(self, data):
        if self.sammle is not None:
            self.puffer += data
            return
        if self.skip_tief or self.knoten is None or not self.text_tiefe:
            return
        data = data.replace("\xa0", " ")
        if self.abs_wartet:
            self.abs_wartet = False
            m = re.match(r"\s*(\d+[a-z]*)\)\s*", data)
            if m:
                self._neuer_absatz(label_norm(m.group(1)))
                data = data[m.end():]
        if self.para_offen:
            self.para_puffer += data
            self._para_entscheiden()
            return
        self._anhaengen(data)


def zerlegen(roh: str) -> list[Bestimmung]:
    p = _RisParser()
    p.feed(bereinigen(roh))
    p.close()
    for b in p.bestimmungen:
        for k in [b.wurzel, *b.wurzel.alle()]:
            k.text = re.sub(r"\s+", " ", k.text).strip()
    return p.bestimmungen


# --- Verweise erkennen --------------------------------------------------------------------------------------------

ZAHL = r"\d+(?:[a-z]{1,2})?(?![a-zäöüß0-9])"
ZAHL_PAR = r"\d+(?:\s[a-eg-tv-z](?![A-Za-zÄÖÜäöüß0-9])(?!\.\s*(?:ff?\b|b\.\s?G))|[a-z]{1,2}\d{0,2}(?![a-zäöüß0-9]))?"   # „§ 212 a“ kommt vor (BAO), „§ 365m1“ (GewO)
BUCHST = r"(?:" + "|".join(c + c for c in "abcdefghijklmnopqrstuvwxyz") + r"|[a-z])(?![a-zäöüß0-9])"   # Litera: a bis z, aa, bb, …
_ORD = r"(?:erste[rn]?|zweite[rn]?|dritte[rn]?|vierte[rn]?|fünfte[rn]?|sechste[rn]?|letzte[rn]?|vorletzte[rn]?)"
VERB = (r"(?:\s*,\s*(?:und\s+|oder\s+|sowie\s+)?|\s+und\s+|\s+oder\s+|\s+sowie\s+|\s+bzw\.\s+|"
        r"\s+in\s+Verbindung\s+mit\s+|\s+iVm\s+)")
BIS = r"(?:\s+bis\s+(?:(?:Z|Abs\.?|lit\.?|§§?)\s*)?|\s*[–—]\s*|-(?=\d))"
SATZ = (r"(?:\s+" + _ORD + r"(?:\s*(?:,|und|oder|bis)\s*" + _ORD + r")*\s+(?:Satz|Sätze|Halbsatz|Halbsätze|Teilstrich|Teilstriche|Gedankenstrich|Gedankenstriche|Spiegelstrich|Spiegelstriche|Fall|Fälle|Tatbestand|Tatbestände|Alternative)"
        r"|\s+Satz\s+\d+|\s+\d+\.\s+(?:Satz|Halbsatz|Teilstrich))")
EBENEN = (("abs", 1), ("z", 2), ("lit", 3))

KOPF_RE = re.compile(r"(?P<par>§§?\.?)\s*(?P<pn>" + ZAHL_PAR + r")|(?P<art>\bArt(?:ikel|\.)?)\s*(?P<an>" + ZAHL_PAR + r")")
TOKEN_RE = {
    "abs": re.compile(r"\bAbs(?:\.|atz|ätze)?\s*(?P<n>" + ZAHL + r")"),
    "z": re.compile(r"\bZ(?:iffern?)?\.?\s*(?P<n>" + ZAHL + r")"),
    "lit": re.compile(r"\b(?:lit(?:\.|era)?|Buchstaben?)\s*(?P<n>" + BUCHST + r")"),
}


ABS_DAHINTER_RE = re.compile(r"\s+Abs(?:\.|atz|ätze)?(?![a-zäöüß])")


def beginnt_paragraph(text: str, ende: int, zahl: str, ebene: str | None) -> bool:
    """Ist die Zahl, die bei `ende` endet, eher ein neuer Paragraph als ein weiteres Element der Liste?
    „… Abs. 1, 2 und 4, 68 Abs. 1“ und „Z 2 oder 47 Abs. 1“: eine Zahl, hinter der „Abs.“ steht, ist ein Paragraph;
    ein Absatz mit einer Zahl ab 30 kommt kaum vor („Abs. 3, 70 erster Satz“, „Abs. 1, 341 bis 343a“)."""
    if ebene is None:
        return False
    if ABS_DAHINTER_RE.match(text, ende):
        return True
    m = re.match(r"\d+", zahl)
    return ebene == "abs" and bool(m) and int(m.group()) >= 30


def liste_lesen(text: str, pos: int, zahl: str, einzeln: bool = False, ebene: str | None = None) -> tuple[list[tuple[str, str | None]], int]:
    """Liest „1“, „1 und 2“, „1, 2 und 4“, „1 bis 3“ ab `pos`; gibt Elemente (von, bis) und das Ende zurück.
    `einzeln`: nur ein Element (bei „§§ 5 Abs. 1 und 6“ gehört die 6 zu einem neuen Paragraphen).
    `ebene` ("abs", "z", "lit"): dann endet die Liste vor einer Zahl, die eher ein neuer Paragraph ist."""
    elemente: list[tuple[str, str | None]] = []
    zahl_re = re.compile(zahl)
    m = zahl_re.match(text, pos)
    if not m:
        return elemente, pos
    ende = m.end()
    while True:
        von = re.sub(r"\s", "", m.group(0)).lower()
        b = re.compile(BIS + "(" + zahl + ")").match(text, ende)
        if b:
            elemente.append((von, re.sub(r"\s", "", b.group(b.lastindex or 1)).lower()))
            ende = b.end()
        else:
            elemente.append((von, None))
        v = re.compile(VERB + "(" + zahl + ")").match(text, ende)
        if einzeln or not v or beginnt_paragraph(text, v.end(v.lastindex or 1), v.group(v.lastindex or 1), ebene):
            break
        m = zahl_re.match(text, v.start(v.lastindex or 1))
        ende = v.end()
    return elemente, ende


class Verweis:
    """Ein Verweis in einem Text: Ziel-Gerüst (Artikel, Paragraphen, Absätze, Ziffern, Litera), noch ohne Gesetzesbezug."""

    def __init__(self, start: int = 0, ende: int = 0):
        self.start, self.ende = start, ende
        self.gesetz_ende = ende     # Ende der ganzen Aufzählung; dahinter steht ein etwaiges Gesetz
        self.text = ""
        self.artikel: str | None = None
        self.par: list[tuple[str, str | None]] = []
        self.nur_artikel: list[tuple[str, str | None]] = []
        self.abs: list[tuple[str, str | None]] = []
        self.z: list[tuple[str, str | None]] = []
        self.lit: list[tuple[str, str | None]] = []
        self.relativ = False
        self.mehrdeutig = False
        self.alt_von: "Verweis | None" = None   # „§§ 54b Abs. 1, 1a“: die 1a kann ein Absatz des vorigen Paragraphen sein
        self.bezug2: "Verweis | None" = None    # zweite Lesart: Paragraph am Satzanfang bei „mit der Maßgabe, dass in Abs. 2 …“
        self.bezug: "Verweis | None" = None     # „§ 227 mit Ausnahme des Abs. 4“: relativer Absatz, der zum vorher genannten Paragraphen gehören kann

    def kopie_bis(self, ebene: int) -> "Verweis":
        v = Verweis()
        v.artikel, v.par, v.nur_artikel, v.relativ = self.artikel, self.par, self.nur_artikel, self.relativ
        if ebene > 1:
            v.abs = self.abs
        if ebene > 2:
            v.z = self.z
        return v


def _lies_unter(text: str, pos: int, v: Verweis, einzeln: bool, komma_alt: bool = True) -> int:
    """Liest „Abs. n“, „Z n“, „lit. x“ (und Satzangaben) ab `pos`; gibt das Ende zurück."""
    stufe = 0
    while True:
        p2 = pos + len(text[pos:]) - len(text[pos:].lstrip())
        if stufe == 0 and komma_alt:   # alte Schreibweise „§ 366, Abs. 3“ (nicht bei „Z 7 und 11, Abs. 5“)
            kk = re.compile(r"\s*,\s*(?:(Nr\.\s*\d+)\s*,\s*)?(?=Abs(?:\.|atz)\s*\d)").match(text, pos)
            if kk:
                p2 = kk.end()
                if kk.group(1):
                    v.mehrdeutig = True   # „§ 706, Nr. 4, Abs. 2“: die Nummern stehen im RIS-Text meist ohne Bezifferung
        for name, ebene in EBENEN:
            if ebene <= stufe:
                continue
            mm = TOKEN_RE[name].match(text, p2)
            if mm:
                liste, ende = liste_lesen(text, mm.start("n"), BUCHST if name == "lit" else ZAHL, einzeln and name != "lit", name)
                setattr(v, name, liste)
                pos, stufe = ende, ebene
                break
        else:
            s = re.compile(SATZ).match(text, pos)
            if not s:
                break
            pos = s.end()
    if len(v.abs) > 1 and (v.z or v.lit):
        v.mehrdeutig = True  # „Abs. 1 und 2 Z 3“: Z 3 gehört zu welchem Absatz?
    return pos


def _fortsetzung(text: str, pos: int, v: Verweis, einzeln: bool) -> tuple[list[Verweis], int]:
    """„… Abs. 1 und Abs. 2“, „… Z 1 und Z 3“, „… und lit. b“: weitere Verweise in derselben Bestimmung."""
    erg: list[Verweis] = []
    while True:
        c = re.compile(VERB).match(text, pos)
        if not c:
            return erg, pos
        for name, ebene in EBENEN:
            if TOKEN_RE[name].match(text, c.end()):
                break
        else:
            return erg, pos
        v2 = v.kopie_bis(ebene)
        v2.start = c.end()
        v2.ende = _lies_unter(text, c.end(), v2, einzeln)
        erg.append(v2)
        v, pos = v2, v2.ende


def _text(text: str, v: Verweis) -> str:
    return re.sub(r"(?:\s*,|\s+und|\s+oder|\s+sowie)\s*$", "", re.sub(r"\s+", " ", text[v.start:v.ende])).strip()


def _par_gruppe(text: str, beginn: int, start: int, plural: bool, komma_alt: bool = True) -> tuple[list[Verweis], int]:
    """Paragraphen-Aufzählung ab `beginn` samt Angaben dahinter (Abs, Z, lit); die Angabe gehört nur zum letzten Paragraphen."""
    v = Verweis(start, beginn)
    v.par, ende_liste = liste_lesen(text, beginn, ZAHL_PAR, einzeln=not plural)
    pos = _lies_unter(text, ende_liste, v, plural, komma_alt)
    v.ende = pos
    out = [v]
    if pos > ende_liste and (len(v.par) > 1 or v.par[-1][1]):
        ml = re.search(r"(\d+(?:\s?[a-z]{1,2})?(?:" + BIS + r"\d+(?:\s?[a-z]{1,2})?)?)$", text[:ende_liste])
        if ml and ml.start() >= start:   # „§§ 13 bis 17, 19 Abs. 2“, „§§ 201 bis 207a Abs. 1 Z 1“: die Angabe gehört zum letzten Paragraphen
            vorher = v.par[:-1]
            letzter = v.par[-1]
            if letzter[1]:                # Bereich: die Angabe gehört zum Ende des Bereichs
                vorher, v.par = vorher + [(letzter[0], None)], [(letzter[1], None)]
            else:
                v.par = [letzter]
            if vorher:
                erster = Verweis(start, ende_liste if letzter[1] else ml.start())
                erster.par = vorher
                v.start = ml.start()
                out = [erster, v]
    fort, pos = _fortsetzung(text, pos, v, plural)
    return out + fort, pos


def _lies_kopf(text: str, m: re.Match) -> list[Verweis]:
    plural = (m.group("par") or "").startswith("§§")
    if m.group("par"):
        out, pos = _par_gruppe(text, m.start("pn"), m.start(), plural)
    else:
        v = Verweis(m.start(), m.end())
        liste, pos = liste_lesen(text, m.start("an"), ZAHL_PAR)
        mp = re.compile(r"\s*,?\s*§\s*(" + ZAHL_PAR + ")").match(text, pos)
        if mp and len(liste) == 1 and liste[0][1] is None:   # „Art. 1 § 5“
            v.artikel, v.par, pos = liste[0][0], [(re.sub(r"\s", "", mp.group(1)).lower(), None)], mp.end()
        else:
            v.nur_artikel = liste
        pos = _lies_unter(text, pos, v, False)
        v.ende = pos
        fort, pos = _fortsetzung(text, pos, v, False)
        out = [v] + fort
    return _nachlauf(text, out, pos, plural)


def _lies_kopf_nackt(text: str, start: int) -> list[Verweis]:
    """Paragraph ohne „§“ mitten in einer Aufzählung: „…, 18 Abs. 3 (Betriebe) und 19a Abs. 2 und 6 (Apotheken)“."""
    out, pos = _par_gruppe(text, start, start, True, False)
    return _nachlauf(text, out, pos, True)


def _nachlauf(text: str, out: list[Verweis], pos: int, plural: bool) -> list[Verweis]:
    # „§§ 148 Abs. 3 und 152“, „§§ 21, 24, 147 Abs. 1 bis 3, 153“: nach einer Angabe geht die Aufzählung der Paragraphen weiter;
    # auch bei „§ 46 Abs. 1 Z 2 oder 47 Abs. 1 Z 2“ und „§ 340 Abs. 1, 341 bis 343a“ (ausgelassenes „§“)
    basis: Verweis | None = None    # letzter Verweis mit eigener Angabe: die folgenden bloßen Zahlen können dessen Absätze oder Ziffern sein
    while True:
        letzter = out[-1]
        if letzter.abs or letzter.z or letzter.lit:
            basis = letzter
        elif not plural:
            break
        c = re.compile(r"(?:\s*\([^()§]{0,80}\))?" + VERB + "(" + ZAHL_PAR + ")").match(text, pos)   # „18 Abs. 3 (Betriebe) und 19a Abs. 2“
        if not c:
            break
        if not plural and not beginnt_paragraph(text, c.end(1), c.group(1), "abs" if letzter.abs and not letzter.z and not letzter.lit else "z"):
            break
        mehr, pos = _par_gruppe(text, c.start(1), c.start(1), True, False)
        if (basis is not None and not (mehr[0].abs or mehr[0].z or mehr[0].lit or mehr[0].alt_von)
                and ((basis.abs and not basis.z and not basis.lit) or (basis.z and not basis.lit))):
            for f in mehr:
                if not (f.abs or f.z or f.lit) or f.par == mehr[0].par:   # auch die Fortsetzungen („2 erster Satz und Abs. 3“)
                    f.alt_von = basis
        out += mehr
    for x in out:
        x.text = _text(text, x)
    return out


def _lies_relativ(text: str, m: re.Match) -> list[Verweis]:
    vorn = text[max(0, m.start() - 30):m.start()]
    # „Anlage 1 Abs. 2“, „Teil 2 Abs. 1“: der Absatz gehört zu etwas anderem
    if re.search(r"(?i)(anlage|teil|abschnitt|tabelle|kapitel|hauptstück|spalte|zeile|art\.?|artikel|§§?)\s*[\dIVX]+[a-z]?\s*,?\s*$", vorn):
        return []
    v = Verweis(m.start(), m.end())
    v.relativ = True
    v.ende = _lies_unter(text, m.start(), v, False)
    out = [v]
    fort, _ = _fortsetzung(text, v.ende, v, False)
    out += fort
    for x in out:
        x.text = _text(text, x)
    return out


def verweise_in(text: str) -> list[Verweis]:
    """Alle Verweise in einem Text, von links nach rechts (Aufzählungen sind je ein Verweis mit Listen)."""
    out: list[Verweis] = []
    pos = 0
    while pos < len(text):
        m = KOPF_RE.search(text, pos)
        mabs = TOKEN_RE["abs"].search(text, pos)
        mnum = None
        if mabs and (m is None or mabs.start() < m.start()) and out and (out[-1].par or out[-1].nur_artikel) and not out[-1].relativ:
            mnum = re.search(r"(?<![\w§.])(" + ZAHL_PAR + r")\s+$", text[pos:mabs.start()])   # „…, 19d Abs. 3“: die Zahl vor „Abs.“ ist ein Paragraph
            if mnum and not luecke_in_aufzaehlung(text[out[-1].ende:pos + mnum.start(1)]):
                mnum = None
        if mnum:
            neu, kandidat = _lies_kopf_nackt(text, pos + mnum.start(1)), mabs
        elif mabs and (m is None or mabs.start() < m.start()):
            neu, kandidat = _lies_relativ(text, mabs), mabs
        elif m:
            neu, kandidat = _lies_kopf(text, m), m
        else:
            break
        out += neu
        pos = max([x.ende for x in neu] + [kandidat.end()])
    for x in out:
        x.gesetz_ende = x.ende
    # Aufzählung über Köpfe hinweg („§ 5 Abs. 1 und § 7 EStG“, „§§ 5 und 7 sowie des § 9 ABGB“): Das Gesetz dahinter gilt für alle
    for i in range(len(out) - 2, -1, -1):
        luecke = text[out[i].ende:out[i + 1].start]
        if luecke_in_aufzaehlung(luecke):
            out[i].gesetz_ende = out[i + 1].gesetz_ende
    # „§ 227 mit Ausnahme des Abs. 4“, „Z 2 und 3, Abs. 2, 3“: ein Absatz ohne Paragraph kann zum vorher genannten Paragraphen gehören
    for i in range(1, len(out)):
        x, vor = out[i], out[i - 1]
        if not x.relativ:
            continue
        if vor.relativ:
            x.bezug = vor.bezug
            continue
        luecke = text[vor.ende:x.start]
        if (vor.par or vor.nur_artikel) and len(luecke.split()) <= 16 and not re.search(r"[;:§]|\.\s+[A-ZÄÖÜ]", luecke):
            x.bezug = vor
        # „§ 117 ist mit den Maßgaben anzuwenden, dass in Abs. 2 Z 1 ...“: der Absatz gehört zum Paragraphen am Satzanfang
        for j in range(i - 1, -1, -1):
            w = out[j]
            if w.relativ or not (w.par or w.nur_artikel):
                continue
            luecke = text[w.ende:x.start]
            if len(luecke.split()) > 70 or re.search(r"[;:]|\.\s+[A-ZÄÖÜ]", luecke):
                break
            if re.search(r"\b(?:Maßgaben?|Abweichung(?:en)?)\b", luecke, re.I):
                if x.bezug is None:
                    x.bezug = w
                elif x.bezug is not w:
                    x.bezug2 = w
                break
    return out


# Wörter in einer Lücke zwischen zwei Verweisen, die die Aufzählung nicht unterbrechen (keine Verben)
LUECKE_VERBEN = {"ist", "sind", "gilt", "gelten", "hat", "haben", "wird", "werden", "kann", "können", "darf", "dürfen", "muss", "müssen",
                 "soll", "sollen", "dass", "daß", "wenn", "so", "sind", "bleibt", "bleiben", "entfällt", "entfallen", "ergibt", "gebührt"}


def luecke_in_aufzaehlung(luecke: str) -> bool:
    """Gehören zwei Verweise zur selben Aufzählung („§ 5 und § 7“, „§ 119 (in Schulen), § 120 oder § 122a KFG“,
    „§ 5 Z 1 oder ein Unternehmen im Sinne des § 5 Z 2 des VAG“)? Dann gilt das Gesetz dahinter für beide."""
    if luecke.strip() == "":
        return True
    l2 = re.sub(r"\s*\([^()§]{0,80}\)", "", luecke)       # Erläuterungen in Klammern: „§ 119 (in Landwirtschaftsschulen), § 120“
    if re.fullmatch(VERB + r"(?:des\s+|der\s+)?", l2) or re.fullmatch(r"\s*\(\s*", luecke):   # „§ 243b Abs. 10 (§ 267a Abs. 11) UGB“
        return True
    if not re.match(VERB, l2) or re.search(r"[;:]|\.\s+[A-ZÄÖÜ]", l2):
        return False
    wörter = re.findall(r"[\wäöüß]+", l2)
    return len(wörter) <= 9 and not any(w.lower() in LUECKE_VERBEN for w in wörter)


# --- Gesetzesbezug --------------------------------------------------------------------------------------------

_GESETZ_ENDUNG_RE = re.compile(r"[\wäöüß\-]*?(?:gesetz(?:es|buch|buchs|buches)?|ordnung|verordnung|richtlinie|übereinkommens?|"
                               r"konvention|charta|vertrags?|vertrages|abkommens?|statuts?|protokolls?|patentes?|verfassung|novelle|kodex|übereinkunft|norm|kundmachung)")


def ist_gesetzwort(w: str) -> bool:
    """„Gesetzbuchs“, „Zahlungsverzugsgesetzes“, „Exekutionsordnung“: ein großgeschriebenes Wort, das ein Gesetz benennt."""
    if not w:
        return False
    if w[0].isupper() and _GESETZ_ENDUNG_RE.fullmatch(w.lower()):
        return True
    return bool(re.fullmatch(r"[A-ZÄÖÜ][\wäöüß\-–]*(?i:vorschrift|gesetz)(?:en|es)?", w))     # „Reisegebührenvorschrift“, „E-Commerce–Gesetz“


ABKUERZUNG_RE = re.compile(r"^(?:[A-ZÄÖÜ][A-Za-zÄÖÜäöüß]*[A-ZÄÖÜ][A-Za-zÄÖÜäöüß]*|[A-ZÄÖÜ]{1,3}-[A-ZÄÖÜ][A-Za-zÄÖÜäöüß]*"
                           r"|[A-ZÄÖÜ][A-Za-zÄÖÜäöüß]*(?:-[A-ZÄÖÜ][A-Za-zÄÖÜäöüß]*)*-[A-ZÄÖÜ]{1,5})$")   # auch „Unv-Transparenz-G“, „SchUG-BKV“
KEIN_GESETZ = {"BGBl", "ABl", "RGBl", "JGS", "StGBl", "dRGBl", "LGBl", "EU", "EG", "EWG", "NR", "BR", "GP", "AB", "RV", "ÖNORM",
               "NOR", "SR", "OGH", "VfGH", "VwGH", "VfSlg", "SZ", "EvBl", "RZ", "ZVR", "JBl", "EUR", "USD", "GmbH", "AG", "ASt",
               "UVS", "UFS", "BFG", "IV", "VI", "VII", "VIII", "IX", "XI", "XII", "XIII", "XIV", "XV", "XVI", "XVII", "XVIII", "XIX",
               "XX", "II", "III", "XXI", "XXII", "XXIII", "XXIV", "XXV", "XXVI", "XXVII", "XXVIII", "XXIX", "XXX", "TEIL", "ZP"}
# Wörter zwischen Verweis und Gesetz, die den Verweis nur näher bestimmen: „§ 5 Abs. 2 Satz 1 Z 3 lit. a der Richtlinie …“
FUELL_RE = re.compile(r"^(?:\d+[a-z]{0,2}|[a-z]|[ivx]+|[IVX]+|[A-Z]|ff|f|Spalte|Anhang|Anlage|Teil|Buchstabe|Buchstaben|Unterabsatz|Absatz|Abs|Satz|Sätze|Halbsatz|Z|Ziffer|"
                      r"lit|Teilstrich|Spiegelstrich|Tarifpost|Nr|Punkt|und|oder|sowie|bis|bzw|iVm|jeweils|sinngemäß|sublit|sub|gemäß)$")
STOPP = {"ist", "sind", "gilt", "gelten", "hat", "haben", "wird", "werden", "kann", "können", "darf", "dürfen", "muss", "müssen",
         "soll", "sollen", "nicht", "nur", "wenn", "so", "dass", "daß", "die", "das", "dieser", "dieses"}
QUAL_RE = re.compile(r"^(?:vom|über|gegen|betreffend|zur|zum|zu|für|mit|BGBl|Nr|\d)")


def nach_gesetz(text: str, ende: int) -> tuple[str, str]:
    """Wohin zeigt der Verweis? Gibt (art, hinweis) zurück: art in {"dasselbe", "anderes", "unklar"}."""
    if re.match(r"\W{0,3}(?:des\s+)?a\.\s?b\.\s?G\.\s?B\.", text[ende:ende + 30]):
        return "anderes", "a. b. G. B."
    rest = text[ende:ende + 260]
    if re.match(r"\W{0,3}(?:Z\.?\s+)?(?:[A-ZÄÖÜ]\.\s?){2,4}", rest):   # „Z P. O.“, „E. O.“, „G. B.“
        return "anderes", "Abkürzung mit Punkten"
    # „§ 243b Abs. 10 (§ 267a Abs. 11) UGB“, „§ 293 Abs. 1 lit. a sublit. bb ASVG“: Verweise und Untergliederungen in Klammern überspringen
    rest = re.sub(r"^\s*\((?:[^()]*§[^()]*)\)", "", rest)
    rest = re.sub(r"\bsublit\.?\s*[a-z]{1,2}\b", " ", rest)
    toks = re.findall(r"\S+", rest)

    def rein(t: str) -> str:
        return t.strip(",;:()[]„“\"'.").rstrip(".")

    i = 0
    while i < len(toks) and (rein(toks[i]) == "" or FUELL_RE.match(rein(toks[i]))):
        i += 1
    if i >= len(toks):
        return "dasselbe", ""
    w = rein(toks[i])
    if w in ("des", "der", "dem", "den"):
        for j in range(i + 1, min(i + 9, len(toks))):
            x = rein(toks[j])
            if x in ("dieses", "dieser", "diesem", "vorliegenden", "gegenständlichen"):
                return "dasselbe", "dieses Gesetz"
            nach = rein(toks[j + 1]) if j + 1 < len(toks) else ""
            nach2 = " ".join(rein(t) for t in toks[j + 1:j + 3])
            if re.fullmatch(r"(?:Bundes)?[Gg]esetz(?:es)?|Bundesverfassungsgesetz(?:es)?|Verordnung|Richtlinie|Entscheidung", x):
                if QUAL_RE.match(nach) or re.match(r"(?:EU|EG|EWG)\b", nach2):
                    return "anderes", f"{w} {' '.join(rein(t) for t in toks[i + 1:j + 3])}"
                return "unklar", f"{w} {x}"
            if re.match(r"vom\b", nach) and x in ("Patentes", "Erlasses", "Dekretes", "Staatsvertrages"):
                return "anderes", f"{w} {x} {nach2}"
            if ist_gesetzwort(x) or (ABKUERZUNG_RE.match(x) and x not in KEIN_GESETZ):
                return "anderes", f"{w} {' '.join(rein(t) for t in toks[i + 1:j + 1])}"
            if toks[j][-1] in ",;:" or x.lower() in STOPP:
                break
        return "dasselbe", ""
    if w[:1].isupper() and not ABKUERZUNG_RE.match(w):   # „§ 4 Abs. 4 Allgemeines Sozialversicherungsgesetz“
        for t in toks[i + 1:i + 4]:
            x = rein(t)
            if x in ("und", "oder") or x.startswith("-"):
                x = x.lstrip("-").capitalize() if x.startswith("-") else x
                if x in ("und", "oder"):
                    continue
            if not x[:1].isupper():
                break
            if ist_gesetzwort(x):
                return "anderes", " ".join(rein(u) for u in toks[i:i + 4] if u)[:60]
    if ist_gesetzwort(w) or (ABKUERZUNG_RE.match(w) and w not in KEIN_GESETZ):
        folge = rein(toks[i + 1]) if i + 1 < len(toks) and re.fullmatch(r"\d{4}", rein(toks[i + 1])) else ""
        return "anderes", f"{w} {folge}".strip()
    return "dasselbe", ""


GENERISCH = {"verordnung", "verordnungen", "anordnung", "anordnungen", "sondervorschriften", "vorschriften", "vorschrift", "richtlinie",
             "richtlinien", "bundesgesetz", "landesgesetz", "rechtsvorschriften", "verwaltungsvorschriften", "bundesgesetze", "gesetze",
             "übereinkommen", "vertrag", "verträge", "konvention", "ordnung", "geschäftsordnung", "strafprozessordnung_"}


def gesetz_im_satz_davor(text: str, start: int) -> str:
    """Nennt der Satz vor dem Verweis ein Gesetz? (Fehlalarm-Verdacht: „… des EStG … gemäß § 5“)"""
    satz = re.split(r"(?<![A-Za-z0-9])(?<!Abs)(?<!Nr)(?<!lit)(?<!Z)(?<!bzw)(?<!vgl)(?<!idF)(?<!iVm)(?<!lt)(?<!zB)(?<!ff)(?<!f)\.\s+(?=[A-ZÄÖÜ])", text[:start])[-1]
    for w in re.findall(r"[^\s,;:()]+", satz)[-30:]:
        w2 = w.strip(".")
        if w2.lower() in GENERISCH:
            continue
        if ist_gesetzwort(w2) and not re.fullmatch(r"(?:Bundes)?[Gg]esetz(?:es)?", w2):
            return w2
        if ABKUERZUNG_RE.match(w2) and w2 not in KEIN_GESETZ and len(w2) >= 3:
            return w2
    return ""


def gesetz_in_einleitung(text: str, start: int, ahnen: list[str]) -> str:
    """Steht das Gesetz in der Einleitung einer Aufzählung („… folgender Bestimmungen des AVG nicht anzuwenden: § 18 …“,
    „Übertretungen folgender Bestimmungen der StVO 1960: a) § 4 Abs. 1 …“)? Die Verweise dahinter meinen dann dieses Gesetz."""
    for t in reversed(ahnen):
        t = t.strip()
        if t.endswith(":"):
            g = gesetz_im_satz_davor(t, len(t))
            if g:
                return g
    k = text.rfind(":", 0, start)
    if k > 0 and not re.search(r"[;]|\.\s+[A-ZÄÖÜ]", text[k:start]):
        return gesetz_im_satz_davor(text, k)
    return ""


def ist_gesetzname(w: str) -> bool:
    """Kurzform eines Gesetzes („UGB“, „StVO“, „Unv-Transparenz-G“) oder ein Gesetzesname („Straßenverkehrsordnung“, „Gesetzbuches“)."""
    if w in KEIN_GESETZ or w.lower() in GENERISCH or len(w) < 3:
        return False
    if ABKUERZUNG_RE.match(w) and len(w) <= 9 and not re.search(r"[a-zäöüß]{5}", w):
        return True
    return w[0].isupper() and bool(re.search(r"(?i)(?:gesetz|gesetzbuch|gesetzbuchs|gesetzes|ordnung|verordnung)$", w)) and not re.fullmatch(r"(?:Bundes)?[Gg]esetz(?:es)?", w)


def gesetz_unmittelbar_davor(text: str, start: int) -> str:
    """Nennt der Text dicht vor dem Verweis ein Gesetz („das AVG mit Ausnahme der §§ 2 bis 4“, „UGB, wobei § 267a“, „gilt dessen § 231“)?"""
    vor = re.split(r"[;:]|(?<![A-Za-z0-9])(?<!Abs)(?<!Nr)(?<!lit)(?<!Z)(?<!bzw)(?<!vgl)(?<!idF)(?<!iVm)(?<!zB)(?<!ff)(?<!f)\.\s+(?=[A-ZÄÖÜ])", text[max(0, start - 400):start])[-1]
    toks = re.findall(r"[^\s,;:()]+", vor)[-40:]
    if toks and toks[-1].lower() in ("dessen", "deren"):
        return toks[-1]
    for w in reversed(toks):          # rückwärts bis zum nächsten Verb: „das AVG mit Ausnahme der §§ 2 bis 4, 12, 39 Abs. 2a, §§ 41“
        w2 = w.strip(".")
        if w2.lower() in LUECKE_VERBEN:
            break
        if ist_gesetzname(w2):
            return w2
    return ""


def gesetz_im_satz_danach(text: str, ende: int) -> str:
    """Nennt derselbe Satz hinter dem Verweis ein Gesetz mit Kurznamen („… Z 5 lit. a, b, d und g FSG der Antragsteller“)?"""
    satz = re.split(r"[;:]|(?<![A-Za-z0-9])(?<!Abs)(?<!Nr)(?<!lit)(?<!Z)(?<!bzw)(?<!vgl)(?<!idF)(?<!iVm)(?<!zB)(?<!ff)(?<!f)\.\s+(?=[A-ZÄÖÜ])", text[ende:ende + 400])[0]
    for w in re.findall(r"[^\s,;:()]+", satz)[:30]:
        w2 = w.strip(".")
        if ist_gesetzname(w2) and not w2.isdigit():
            return w2
    return ""


# --- Prüfung gegen die Gliederung ----------------------------------------------------------------------------------

ENTFALLEN_RE = re.compile(r"^\W*(?:entfällt|entfallen|aufgehoben|gegenstandslos|nicht mehr belegt)\b", re.I)
# Absatz mit Inkrafttretens-, Außerkrafttretens- oder Übergangsrecht: Verweise zeigen dort oft auf frühere Fassungen
INKRAFT_RE = re.compile(r"(?i)(in kraft|außer kraft|inkrafttreten|ausserkrafttreten|übergangs|in der fassung des bundesgesetzes|"
                        r"in der fassung des bundesgesetzblattes|in der fassung bgbl|\bidf\b)")
# Datumsangabe wie in Übergangsregeln: „auf Umsätze, die nach dem 8. Mai 2001 …“, „bis zum Ablauf des 31. Dezember 2004“
UEBERGANG_DATUM_RE = re.compile(r"(?i)\b(?:vor|nach|ab|bis|seit|zum|mit)\s+(?:dem\s+|Ablauf\s+des\s+|Beginn\s+des\s+)?\d{1,2}\.\s*(?:Jänner|Februar|März|April|Mai|Juni|Juli|August|"
                                r"September|Oktober|November|Dezember)\s+\d{4}")
# Verweis auf eine frühere Fassung: „§ 4 Abs. 10 Z 3 lit. a in der Fassung vor dem 1. Stabilitätsgesetz“
FRUEHERE_FASSUNG_RE = re.compile(r"(?i)^[^.;]{0,40}?(?:in\s+der\s+(?:\w+\s+){0,3}?Fassung|idF|i\.\s?d\.\s?F\.)\s+(?:vor\b|bis\b|des\s+Bundesgesetzes|BGBl|der\s+\d+\.|der\s+Novelle|vom\b"
                                 r"|(?:der|des)\s+[^.;,]{0,50}?(?:novelle|gesetz|gesetzes|verordnung)\b)"
                                 r"|^[^.;]{0,20}?in\s+der\s+(?:bis|vor)\s+(?:zum|zur|dem|der)\b"
                                 r"|^[^.;]{0,40}?in\s+der\s+(?:am|zum|mit)\s+\d{1,2}\.\s*\w+\s+\d{4}\s+(?:geltenden|in\s+Kraft)")
INKRAFT_UEBERSCHRIFT_RE = re.compile(r"(?i)(inkraft|schlu(?:ss|ß)bestimmung|übergangs|außerkraft|vollziehung|vollzug|anwendungsbestimmung|schlu(?:ss|ß)- und)")


ENTFALLEN_HINWEIS = "Ziel ist als entfallen gekennzeichnet"


class Befund:
    def __init__(self, status: str, detail: str = "", hinweise: list[str] | None = None):
        self.status, self.detail, self.hinweise = status, detail, hinweise or []


def entfallen(knoten_text: str) -> bool:
    t = knoten_text.strip()
    t = re.sub(r"^\(Anm\.\s*\d*\s*:\s*", "", t)
    t = re.sub(r"^(?:§|Art\.?)\s*\S+\.?\s*", "", t)
    t = re.sub(r"^\(\s*\d+[a-z]*\s*\)\s*", "", t)
    t = re.sub(r"^\(?\s*\d+[a-z]*[.)]\s*", "", t)
    return bool(ENTFALLEN_RE.match(t)) and len(t) < 80


class Index:
    def __init__(self, bestimmungen: list[Bestimmung]):
        self.alle = bestimmungen
        self.nach_par: dict[str, list[Bestimmung]] = {}
        self.artikel: set[str] = set()
        for b in bestimmungen:
            if b.par:
                self.nach_par.setdefault(b.par, []).append(b)
            if b.artikel:
                self.artikel.add(b.artikel)

    def kandidaten(self, par: str, artikel: str | None, host: Bestimmung | None) -> list[Bestimmung]:
        c = self.nach_par.get(par, [])
        if artikel:
            return [b for b in c if b.artikel == artikel]
        if host is not None and host.artikel:   # in einem Artikelgesetz meint „§ 5“ zuerst den Paragraphen desselben Artikels
            im_artikel = [b for b in c if b.artikel == host.artikel]
            if im_artikel:
                return im_artikel
        if host is not None and not host.artikel:
            ohne = [b for b in c if not b.artikel]
            if ohne:
                return ohne
        return c

    def artikel_bestimmungen(self, a: str) -> list[Bestimmung]:
        return [b for b in self.alle if b.artikel == a and b.par is None and not b.anlage]


def _sortschluessel(s: str):
    m = re.match(r"(\d+)(.*)", s)
    return (int(m.group(1)), m.group(2)) if m else (10 ** 6, s)


def _wo(b: Bestimmung, abs_: str | None, z: str | None = None) -> str:
    return b.bezeichnung + (f" Abs {abs_}" if abs_ else "") + (f" Z {z}" if z else "")


def _anm_aufgehoben(b: Bestimmung, art: str, label: str) -> bool:
    """Steht in der Bestimmung eine Anmerkung „(Anm.: Abs. 4 aufgehoben durch …)“ / „lit. b aufgehoben“ für diese Stelle?"""
    wort = {"abs": r"Abs\.?", "z": r"Z\.?", "lit": r"lit\.?"}[art]
    muster = r"\((?:Anm\.\s*\d*\s*:)?[^()]*?(?:\b|^)" + wort + r"\s*(?:[0-9a-z]+(?:\s*(?:,|und|bis)\s*)?)*?\b" + re.escape(label) + r"\b[^()]*?(?:aufgehoben|außer Kraft)"
    return bool(re.search(muster, b.gesamttext()))


def _hat_bild(k: Knoten) -> bool:
    return k.bild or any(x.bild for x in k.alle())


def _abs_im_fliesstext(b: Bestimmung, label: str) -> bool:
    """Manche Absätze stehen im RIS ohne Bezifferung „(2b)“ als Fließtext: „….Abs. 2b In börsenotierten Unternehmen …“."""
    t = b.gesamttext()
    return bool(re.search(r"[.)\]]\s*Abs\.\s*" + re.escape(label) + r"\s+(?=[A-ZÄÖÜ])", t)
                or re.search(r"(?:^|[.;:)\]]\s*)\(\s*" + re.escape(label) + r"\s*\)\s+(?=[A-ZÄÖÜ„])", t))   # „(2) Einer …“ mitten im Text


def _stelle_pruefen(b: Bestimmung, abs_: str | None, z: str | None, lit: str | None) -> tuple[str, str]:
    """(status, detail) für eine Stelle in einer Bestimmung: ok / fehlt / unsicher / entfallen."""
    if not (abs_ or z or lit) and entfallen(b.gesamttext()):
        return "entfallen", f"{b.bezeichnung} ist als entfallen gekennzeichnet"
    knoten = b.wurzel
    if abs_ is not None:
        if not b.absaetze:
            if abs_ != "1":
                if _abs_im_fliesstext(b, abs_):
                    return ("ok", "") if z is None and lit is None else ("unsicher", f"{_wo(b, abs_)} steht ohne Bezifferung im Fließtext")
                return "fehlt", f"{b.bezeichnung} hat keine bezifferten Absätze; Abs {abs_} fehlt"
            if z is None and lit is None:
                return "unsicher", f"{b.bezeichnung} hat keine bezifferten Absätze"
        else:
            knoten = b.abs_(abs_)
            if knoten is None and abs_ == "1" and b.wurzel.text.strip():
                knoten = b.wurzel        # erster Absatz ohne Bezifferung „(1)“ im RIS-Text
            if knoten is None and _anm_aufgehoben(b, "abs", abs_):
                return "entfallen", f"{_wo(b, abs_)} ist laut Anmerkung aufgehoben"
            if knoten is None and _abs_im_fliesstext(b, abs_):
                return ("ok", "") if z is None and lit is None else ("unsicher", f"{_wo(b, abs_)} steht ohne Bezifferung im Fließtext")
            if knoten is None:
                return "fehlt", f"{b.bezeichnung} hat nur Abs {', '.join(dict.fromkeys(a.label for a in b.absaetze))}; Abs {abs_} fehlt"
            if entfallen(knoten.text):
                return "entfallen", f"{_wo(b, abs_)} ist als entfallen gekennzeichnet"
    if z is not None:
        z_knoten = knoten.finde("z", z)
        if z_knoten is None and knoten.art in ("abs", "wurzel") and re.match(rf"\s*{re.escape(z)}\.\s", knoten.text):
            z_knoten = knoten   # GrEStG § 7 Abs. 1: die Ziffer 1 steht als „1. a)“ am Anfang des Absatzes, ohne eigenen Knoten
        if z_knoten is None and _anm_aufgehoben(b, "z", z):
            return "entfallen", f"{_wo(b, abs_)} Z {z} ist laut Anmerkung aufgehoben"
        if z_knoten is None and _hat_bild(knoten):
            return "unsicher", f"{_wo(b, abs_)}: Z {z} kann in einem Bild oder einer Tabelle stehen"
        if z_knoten is None:
            vorhanden = sorted({x.label for x in knoten.alle() if x.art == "z"}, key=_sortschluessel)
            return "fehlt", f"{_wo(b, abs_)} hat " + (f"Z {', '.join(vorhanden)}" if vorhanden else "keine Ziffern") + f"; Z {z} fehlt"
        if entfallen(z_knoten.text):
            return "entfallen", f"{_wo(b, abs_, z)} ist als entfallen gekennzeichnet"
        knoten = z_knoten
    if lit is not None:
        l_knoten = knoten.finde("lit", lit)
        if l_knoten is None and _anm_aufgehoben(b, "lit", lit):
            return "entfallen", f"{_wo(b, abs_, z)} lit {lit} ist laut Anmerkung aufgehoben"
        if l_knoten is None and _hat_bild(knoten):
            return "unsicher", f"{_wo(b, abs_, z)}: lit {lit} kann in einem Bild oder einer Tabelle stehen"
        if l_knoten is None:
            vorhanden = sorted({x.label for x in knoten.alle() if x.art == "lit"})
            return "fehlt", f"{_wo(b, abs_, z)} hat " + (f"lit {', '.join(vorhanden)}" if vorhanden else "keine Litera") + f"; lit {lit} fehlt"
        if entfallen(l_knoten.text):
            return "entfallen", f"{_wo(b, abs_, z)} lit {lit} ist als entfallen gekennzeichnet"
    return "ok", ""


def _flach(liste: list[tuple[str, str | None]]) -> list[tuple[str, bool]]:
    """Elemente einer Liste; das zweite ist wahr für das Ende eines „bis“-Bereichs."""
    out: list[tuple[str, bool]] = []
    for von, bis in liste:
        out.append((von, False))
        if bis:
            out.append((bis, True))
    return out


def verweis_pruefen(v: Verweis, host: Bestimmung | None, idx: Index) -> Befund:
    """Prüft ein Verweisgerüst gegen die Gliederung und fasst die Einzelziele zusammen."""
    bf = _verweis_pruefen(v, host, idx)
    if bf.status != "existiert" and v.alt_von is not None:
        # „§§ 286 Abs. 1 und 1a, 287“: jede Zahl ist ein Paragraph oder (dann zum vorigen Paragraphen gehörig) ein Absatz bzw. eine Ziffer
        schlecht: Befund | None = None
        for p in dict.fromkeys(x for x, _ in _flach(v.par)):
            einzel = Verweis()
            einzel.par, einzel.artikel, einzel.abs, einzel.z, einzel.lit = [(p, None)], v.artikel, v.abs, v.z, v.lit
            b0 = _verweis_pruefen(einzel, host, idx)
            if b0.status == "existiert":
                continue
            alt = v.alt_von.kopie_bis(0)
            alt.par, alt.artikel = v.alt_von.par, v.alt_von.artikel
            if v.abs or v.z or v.lit:               # „Abs. 2 Z 7 und 11, Abs. 5“: die Fortsetzung gehört zum Paragraphen des Ausgangsverweises
                alt.abs, alt.z, alt.lit = v.abs, v.z, v.lit
            elif v.alt_von.z and not v.alt_von.lit:   # „57 Abs. 3a Z 1, 3a und 4“: 3a und 4 als weitere Ziffern lesen
                alt.abs, alt.z = v.alt_von.abs, v.alt_von.z + [(p, None)]
            else:                                   # „54b Abs. 1, 1a“: 1a als Absatz lesen
                alt.abs = v.alt_von.abs + [(p, None)]
            b1 = _verweis_pruefen(alt, host, idx)
            if b1.status == "existiert":
                continue
            erster = b1 if (b1.status == "existiert nicht" and ENTFALLEN_HINWEIS in b1.hinweise) else b0
            schlecht = schlecht or erster
        if schlecht is None:
            return Befund("existiert", "", ["als Angabe des vorigen Paragraphen gelesen"])
        return schlecht
    if bf.status != "existiert" and v.relativ and (v.bezug is not None or v.bezug2 is not None):
        b2 = None
        if v.bezug is not None:
            alt = v.bezug.kopie_bis(0)   # „§ 227 mit Ausnahme des Abs. 4“: der Absatz gehört zum vorher genannten Paragraphen
            alt.par, alt.artikel, alt.nur_artikel, alt.relativ = v.bezug.par[-1:], v.bezug.artikel, v.bezug.nur_artikel[-1:], False
            alt.abs, alt.z, alt.lit = v.abs, v.z, v.lit
            b2 = _verweis_pruefen(alt, host, idx)
            if b2.status == "existiert":
                return Befund("existiert", "", ["Absatz des vorher genannten Paragraphen"])
        if v.bezug2 is not None:
            alt2 = v.bezug2.kopie_bis(0)
            alt2.par, alt2.artikel, alt2.nur_artikel, alt2.relativ = v.bezug2.par[-1:], v.bezug2.artikel, v.bezug2.nur_artikel[-1:], False
            alt2.abs, alt2.z, alt2.lit = v.abs, v.z, v.lit
            if _verweis_pruefen(alt2, host, idx).status == "existiert":
                return Befund("existiert", "", ["Absatz des Paragraphen am Satzanfang (mit der Maßgabe)"])
        if b2 is not None and b2.status == "existiert nicht" and ENTFALLEN_HINWEIS in b2.hinweise:
            return b2        # die Angabe gehört zum vorher genannten Paragraphen, dort ist die Stelle aufgehoben
    return bf


def _verweis_pruefen(v: Verweis, host: Bestimmung | None, idx: Index) -> Befund:
    teile: list[tuple[str, str, bool]] = []     # (status, detail, Bereichsende)
    hinweise: list[str] = []
    abss = _flach(v.abs) or [(None, False)]
    zs = _flach(v.z) or [(None, False)]
    lits = _flach(v.lit) or [(None, False)]

    def kombinationen(cands: list[Bestimmung], ende: bool):
        for i_ab, (ab, e1) in enumerate(abss):
            for li, e3 in lits:
                # „Z 1 und 2 lit. a“, „Z 1 bis 5 lit. a“: die Litera gehört meist nur zu einer der Ziffern; es genügt eine
                res_z = []
                for i_z, (z, e2) in enumerate(zs):
                    res = [_stelle_pruefen(c, ab, z, li) for c in cands]
                    best = next((r for r in res if r[0] == "ok"), res[0])
                    if best[0] == "fehlt" and not v.relativ:
                        # „Abs. 2 und 22“, „Z 2 bis 4 und 3b“: die spätere Zahl kann ein Paragraph bzw. ein Absatz sein
                        if (ab and i_ab > 0 and not z and not li and re.match(r"\d{2}", ab)     # Absätze ab 10 sind selten
                                and idx.kandidaten(ab, v.artikel, host)):
                            best = ("unsicher", f"Abs {ab} fehlt, § {ab} gibt es: wohl ein Paragraph", False)
                        elif (z and i_z > 0 and ab and not li and _sortschluessel(z) < _sortschluessel(zs[i_z - 1][0])   # Ziffern steigen: ein Rückschritt ist wohl ein Absatz
                              and any(_stelle_pruefen(c, z, None, None)[0] == "ok" for c in cands)):
                            best = ("unsicher", f"Z {z} fehlt, Abs {z} gibt es: wohl ein Absatz", False)
                    res_z.append((best[0], best[1], ende or e1 or e2 or e3))
                if li and len(zs) > 1 and any(t[0] == "ok" for t in res_z):
                    res_z = [next(t for t in res_z if t[0] == "ok")]
                teile.extend(res_z)

    if v.relativ:
        if host is not None:
            kombinationen([host], False)
    elif v.nur_artikel:
        for a, ende in _flach(v.nur_artikel):
            cands = idx.artikel_bestimmungen(a)
            if a in idx.artikel or cands:
                if v.abs or v.z or v.lit:
                    if cands:
                        kombinationen(cands, ende)
                    else:
                        teile.append(("unsicher", f"Art {a} ist in Paragraphen gegliedert; Absatz nicht prüfbar", ende))
                else:
                    teile.append(("ok", "", ende))
            else:
                teile.append(("fehlt", f"Art {a} gibt es nicht", ende))
    else:
        for p, ende in _flach(v.par):
            cands = idx.kandidaten(p, v.artikel, host)
            if not cands:
                mf = re.fullmatch(r"(\d+)ff?", p)
                if mf and idx.kandidaten(mf.group(1), v.artikel, host):   # „(§§ 81f)“: „81 f.“ = folgende
                    teile.append(("ok", "", ende))
                    continue
                teile.append(("fehlt", f"§ {p} gibt es nicht" + (f" in Art. {v.artikel}" if v.artikel else ""), ende))
                continue
            if len({c.artikel for c in cands}) > 1:
                hinweise.append("§ kommt in mehreren Artikeln vor")
            kombinationen(cands, ende)
    if v.mehrdeutig:
        hinweise.append("Zuordnung von Z/lit zu mehreren Absätzen unklar")
    fehlt = [t for t in teile if t[0] in ("fehlt", "entfallen")]
    detail = "; ".join(dict.fromkeys(t[1] for t in (fehlt or [t for t in teile if t[0] == "unsicher"])))
    if len(detail) > 200:
        detail = detail[:197] + "..."
    if fehlt:
        if any(not t[2] for t in fehlt) and not v.mehrdeutig:
            ernst = [t for t in fehlt if not t[2]]
            if all(t[0] == "entfallen" for t in ernst):
                hinweise.append(ENTFALLEN_HINWEIS)
            return Befund("existiert nicht", detail, hinweise)
        if any(t[2] for t in fehlt):
            hinweise.append("Bereichsende fehlt")
        return Befund("unsicher", detail, hinweise)
    if any(t[0] == "unsicher" for t in teile):
        hinweise.append("Bild oder Tabelle im Ziel" if "Bild" in detail else "Absatz im Fließtext" if "Fließtext" in detail else "Absatz nicht beziffert")
        return Befund("unsicher", detail, hinweise)
    return Befund("existiert", "", hinweise)


# --- Lauf über ein Gesetz ---------------------------------------------------------------------------------------------


def _fundstelle(b: Bestimmung, pfad: list[Knoten]) -> str:
    s = b.bezeichnung
    for k in pfad:
        s += {"abs": f" Abs {k.label}", "z": f" Z {k.label}", "lit": f" lit {k.label}"}.get(k.art, "")  # Striche: nicht genannt
    return s


def _knoten_mit_pfad(k: Knoten, pfad: list[Knoten] | None = None):
    pfad = pfad or []
    yield k, pfad
    for kind in k.kinder:
        yield from _knoten_mit_pfad(kind, pfad + [kind])


def _volltext(k: Knoten) -> str:
    return " ".join([k.text] + [x.text for x in k.alle()])


def maskieren(text: str) -> str:
    """Anmerkungen des RIS „(Anm.: Abs. 4 aufgehoben durch …)“ sind kein Normtext; sie werden durch Leerzeichen ersetzt
    (die Stellen im Text bleiben gleich)."""
    text = re.sub(r"\(Anm\.\s*\d*\s*:(?:[^()]|\([^()]*\))*\)", lambda m: " " * len(m.group()), text)
    text = re.sub(r"\(Anm\.\s*\d+\)", lambda m: " " * len(m.group()), text)          # Verweiszeichen auf eine Anmerkung
    text = re.sub(r"\(_{3,}\s*Anm\..*", lambda m: " " * len(m.group()), text)           # Fußnotentext am Ende
    # „(Abs. 6 aufgehoben durch VfGH, BGBl. I Nr. 1/2023)“ ohne „Anm.“
    return re.sub(r"\((?:Abs\.|Z|lit\.|§§?)[^()]{0,160}?\s(?:aufgehoben|außer Kraft|entfallen)[^()]*\)", lambda m: " " * len(m.group()), text)


def pruefen(bestimmungen: list[Bestimmung]) -> list[dict]:
    """Alle Verweise des Gesetzes auf dasselbe Gesetz mit Befund (eine Zeile je Verweis) und die übersprungenen."""
    idx = Index(bestimmungen)
    hat_hauptteil = any(b.par and not b.artikel for b in bestimmungen)
    hat_anlagen = any(b.anlage for b in bestimmungen)
    hat_artikel = any(b.artikel and not b.anlage for b in bestimmungen)
    zeilen: list[dict] = []
    for b in bestimmungen:
        if b.bezeichnung.replace(" ", "") == "§0":   # Titel, Promulgationsklausel, Änderungsnachweis: kein Normtext
            continue
        if b.anlage or not b.gesamttext().strip() or entfallen(b.gesamttext()):
            continue
        inkraft_ueb = any(INKRAFT_UEBERSCHRIFT_RE.search(u) for u in (b.ueberschriften or [b.geerbte_ueberschrift]) + [b.abschnitt])
        mantel = bool(b.artikel) and hat_hauptteil     # Artikel eines Änderungsgesetzes: „Artikel 2“ meint dessen Artikel
        for knoten, pfad in _knoten_mit_pfad(b.wurzel):
            text = maskieren(knoten.text)
            if not text.strip():
                continue
            oberster = pfad[0] if pfad else knoten
            absatztext = maskieren(_volltext(oberster))
            inkraft = inkraft_ueb or bool(INKRAFT_RE.search(absatztext) or UEBERGANG_DATUM_RE.search(absatztext))
            for v in verweise_in(text):
                art, g = nach_gesetz(text, v.gesetz_ende)
                if art == "dasselbe" and re.search(r"Art(?:\.|ikel)?\s+[IVXL]+\s*,?\s*$", text[max(0, v.start - 20):v.start]):
                    art, g = "anderes", "Artikel eines Änderungsgesetzes"     # „BGBl. Nr. 135/1983, Art. XVII § 3 Z 3“
                fund = _fundstelle(b, pfad)
                if art == "anderes":
                    zeilen.append({"fundstelle": fund, "verweis": v.text, "befund": "uebersprungen",
                                   "detail": f"anderes Gesetz: {g}", "einordnung": "", "kontext": ""})
                    continue
                if v.relativ and v.bezug2 is None:     # „§ 100 ist mit der Abweichung anzuwenden, dass 1. …; 2. im Abs. 5 Z 1 …“ (GehG § 132)
                    ahnen = ([maskieren(b.wurzel.text)] if knoten is not b.wurzel else []) + [maskieren(k.text) for k in pfad[:-1]]
                    for t_ahn in reversed(ahnen):
                        vs = [w for w in verweise_in(t_ahn) if not w.relativ and (w.par or w.nur_artikel)]
                        if vs:
                            if re.search(r"\b(?:Maßgaben?|Abweichung(?:en)?)\b", t_ahn[vs[-1].ende:], re.I):
                                v.bezug2 = vs[-1]
                            break
                bf = verweis_pruefen(v, b, idx)
                hinweise = list(bf.hinweise)
                status = bf.status
                anlagen_artikel = False
                if art == "unklar":
                    hinweise.append(f"Gesetz unklar ({g})")
                # ein bloßer „Abs. 9“ meint nie das Gesetz davor, außer er hängt in einer Aufzählung an einem Paragraphen („§ 268 Abs. 3 und Abs. 4“)
                ref = v.bezug if (v.relativ and v.bezug is not None and luecke_in_aufzaehlung(text[v.bezug.ende:v.start])) else v
                if (art == "dasselbe" and not g and (not v.relativ or ref is not v) and bf.status != "existiert"
                        and ENTFALLEN_HINWEIS not in bf.hinweise):
                    einl = gesetz_in_einleitung(text, ref.start, [maskieren(k.text) for k in pfad[:-1]] if pfad else [])
                    davor_nah = "" if einl else gesetz_unmittelbar_davor(text, ref.start)
                    danach = "" if (einl or davor_nah) else gesetz_im_satz_danach(text, ref.gesetz_ende)
                    if einl:
                        art, g = "unklar", f"Gesetz in der Einleitung: {einl}"
                        hinweise.append(f"Gesetz unklar ({g})")
                    elif davor_nah:
                        art, g = "unklar", f"Gesetz unmittelbar davor: {davor_nah}"
                        hinweise.append(f"Gesetz unklar ({g})")
                    elif danach:
                        art, g = "unklar", f"Gesetz im Satz danach: {danach}"
                        hinweise.append(f"Gesetz unklar ({g})")
                frueher = bool(FRUEHERE_FASSUNG_RE.match(text[v.gesetz_ende:v.gesetz_ende + 80]))
                if status != "existiert":
                    if frueher:
                        hinweise.append("Verweis auf eine frühere Fassung")
                    davor = gesetz_im_satz_davor(text, v.start)
                    if davor:
                        hinweise.append(f"Gesetz im Satz davor ({davor})")
                    if inkraft:
                        hinweise.append("Inkrafttretens-/Übergangsbestimmung")
                    if mantel:
                        hinweise.append("Artikel eines Änderungsgesetzes")
                    anlagen_artikel = bool((hat_anlagen or hat_hauptteil or not hat_artikel) and (v.nur_artikel or v.artikel))
                    if anlagen_artikel:
                        hinweise.append("Artikel kann in einer Anlage stehen" if hat_anlagen else "Artikel, aber das Gesetz ist in Paragraphen gegliedert (meist Unionsrecht)")
                if status == "existiert nicht" and (art == "unklar" or inkraft or mantel or frueher or anlagen_artikel):
                    status = "unsicher"   # das Ziel kann in einer früheren Fassung oder in einem anderen Gesetz liegen
                zeilen.append({"fundstelle": fund, "verweis": v.text, "befund": status, "detail": bf.detail,
                               "einordnung": einordnung(status, hinweise),
                               "kontext": text[max(0, v.start - 80):v.ende + 80]})
    return zeilen


def einordnung(status: str, hinweise: list[str]) -> str:
    if status == "existiert":
        return ""
    if hinweise == [ENTFALLEN_HINWEIS]:
        return "kein Fehlalarm-Verdacht: Verweis auf aufgehobene Stelle (von Hand lesen, Übergangsrecht prüfen)"
    if not hinweise:
        return "kein Fehlalarm-Verdacht (von Hand lesen, Übergangsrecht prüfen)"
    return "Fehlalarm-Verdacht: " + "; ".join(dict.fromkeys(hinweise))


# --- Laden ---------------------------------------------------------------------------------------------------------


def stand_namen() -> dict[str, tuple[str, str]]:
    """Kurzname (klein) → (Kurzname, Gesetzesnummer) aus stand.json (Bundesrecht, ohne Netz)."""
    d = json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))
    out: dict[str, tuple[str, str]] = {}
    for n in d.get("normen", []) + d.get("abdeckung", []):
        if n.get("land") or not n.get("gesetzesnummer"):
            continue
        out.setdefault(n["kurz"].lower(), (n["kurz"], n["gesetzesnummer"]))
    return out


def aufloesen(name: str, gesetzesnummer: str | None) -> tuple[str, str]:
    if gesetzesnummer:
        return name or gesetzesnummer, gesetzesnummer
    if re.fullmatch(r"\d{8}", name):
        return name, name
    namen = stand_namen()
    k = name.lower()
    if k in namen:
        return namen[k]
    treffer = [v for key, v in namen.items() if key.startswith(k + " ")]
    if len({t[1] for t in treffer}) == 1:
        return treffer[0]
    if treffer:
        raise SystemExit(f"„{name}“ ist mehrdeutig: " + ", ".join(sorted({t[0] for t in treffer})))
    # Titelsuche über ris.py (eine Abfrage)
    docs = ris.abfrage("Bundesrecht", {"Applikation": "BrKons", "Titel": name, "DokumenteProSeite": "OneHundred"})[1]
    gesetze = {ris.meta(d)[1].get("Gesetzesnummer"): ris.meta(d)[0].get("Kurztitel") for d in docs}
    if len(gesetze) != 1:
        raise SystemExit(f"„{name}“ nicht eindeutig; bitte --gesetzesnummer angeben: {gesetze}")
    nr, kt = next(iter(gesetze.items()))
    return kt or name, nr


def laden(nr: str, datum: str, max_abfragen: int, pause: float, cache: bool = True) -> tuple[str, bool]:
    """Der bereinigte HTML-Text der Gesamten Rechtsvorschrift; (Text, aus_dem_Zwischenspeicher)."""
    pfad = CACHE / f"GF_{nr}_{datum}.html"
    if cache and pfad.exists():
        return pfad.read_text(encoding="utf-8"), True
    if ris._ABFRAGEN >= max_abfragen:
        raise SystemExit(f"Abfragegrenze erreicht ({ris._ABFRAGEN} von {max_abfragen}); --max-abfragen erhöhen oder später weitermachen")
    if ris._ABFRAGEN > 0 or pause > 0:
        time.sleep(pause)
    roh = ris.get(GESAMT_URL.format(nr=nr, datum=datum)).decode("utf-8", "replace")
    if "documentContent" not in roh:
        raise SystemExit(f"Gesetzesnummer {nr}: keine Gesamte Rechtsvorschrift im Ergebnis (Sperre oder falsche Nummer?)")
    text = bereinigen(roh)
    if cache:
        CACHE.mkdir(exist_ok=True)
        pfad.write_text(text, encoding="utf-8")
    return text, False


def lauf(roh: str) -> tuple[list[Bestimmung], list[dict]]:
    b = zerlegen(roh)
    return b, pruefen(b)


def zusammenfassung(zeilen: list[dict]) -> dict:
    z = {"verweise": 0, "existiert": 0, "existiert nicht": 0, "unsicher": 0, "uebersprungen": 0}
    for r in zeilen:
        z["verweise"] += 1 if r["befund"] != "uebersprungen" else 0
        z[r["befund"]] += 1
    return z


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0],
                                formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("gesetz", nargs="*", help="Kurzname (aus stand.json), Gesetzesnummer oder Titel")
    p.add_argument("--gesetzesnummer", help="Gesetzesnummer statt Namen")
    p.add_argument("--datum", default=datetime.date.today().isoformat(), help="Fassung vom (JJJJ-MM-TT)")
    p.add_argument("--html", help="lokale Datei mit der Gesamten Rechtsvorschrift statt RIS (für Tests)")
    p.add_argument("--alle", action="store_true", help="auch die Verweise zeigen, die es gibt (Befund „existiert“)")
    p.add_argument("--json", dest="als_json", action="store_true", help="als JSON ausgeben")
    p.add_argument("--max-abfragen", type=int, default=5, help="höchstens so viele RIS-Abfragen in diesem Lauf (Standard 5)")
    p.add_argument("--pause", type=float, default=2.0, help="Sekunden Pause vor jeder Abfrage (Standard 2)")
    p.add_argument("--ohne-cache", action="store_true", help="Zwischenspeicher nicht lesen und nicht schreiben")
    a = p.parse_args(argv)
    if not a.gesetz and not a.gesetzesnummer and not a.html:
        p.error("Gesetz angeben (Kurzname, Gesetzesnummer oder Titel)")
    ziele: list[tuple[str, str | None]] = [(g, None) for g in a.gesetz] or [("", a.gesetzesnummer)]
    alle: dict[str, dict] = {}
    for name, nr in ziele:
        if a.html:
            roh, kurz = bereinigen(Path(a.html).read_text(encoding="utf-8")), a.html
            nr = nr or "lokal"
        else:
            kurz, nr = aufloesen(name, a.gesetzesnummer if not a.gesetz else None)
            roh, _ = laden(nr, a.datum, a.max_abfragen, a.pause, cache=not a.ohne_cache)
        bestimmungen, zeilen = lauf(roh)
        if not bestimmungen:
            print(f"{kurz}: keine Bestimmungen erkannt", file=sys.stderr)
            return 2
        alle[kurz] = {"gesetzesnummer": nr, "bestimmungen": len(bestimmungen), "zusammenfassung": zusammenfassung(zeilen),
                      "zeilen": zeilen}
    if a.als_json:
        print(json.dumps(alle, ensure_ascii=False, indent=1))
        return 0
    for kurz, d in alle.items():
        z = d["zusammenfassung"]
        print(f"== {kurz} (Gesetzesnummer {d['gesetzesnummer']}, Fassung vom {a.datum}): {d['bestimmungen']} Bestimmungen, "
              f"{z['verweise']} Verweise auf dasselbe Gesetz: {z['existiert']} existiert, {z['existiert nicht']} existiert nicht, "
              f"{z['unsicher']} unsicher; {z['uebersprungen']} auf andere Gesetze übersprungen")
        for r in d["zeilen"]:
            if r["befund"] in ("existiert", "uebersprungen") and not a.alle:
                continue
            if r["befund"] == "uebersprungen":
                continue
            print(f"  [{r['befund']}] {r['fundstelle']}: »{r['verweis']}«" + (f" – {r['detail']}" if r["detail"] else ""))
            if r["einordnung"]:
                print(f"      {r['einordnung']}")
    print(f"\n({ris._ABFRAGEN} RIS-Abfragen) Befunde sind Hinweise, keine Rechtsaussage; jeden Fund am RIS-Text lesen.", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
