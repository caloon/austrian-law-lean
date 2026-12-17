#!/usr/bin/env python3
"""Gemeinsames Laden und Zerlegen der „Gesamten Rechtsvorschrift“ des RIS (eine Abfrage je Gesetz).

Genutzt von `tools/verweise.py` (Verweise ins Leere, Issue #911) und `tools/ris.py stand --hash-nachtragen`
(Hash des Normtextes je Norm in `stand.json`, Issue #912). Beide arbeiten auf derselben Gesamtfassung je Gesetz.

* `laden(nr, datum, …)`     holt die Gesamte Rechtsvorschrift (Bund oder Land) und legt sie in `.ris-cache/` ab
* `zerlegen(roh)`           zerlegt den Text in Bestimmungen mit Absätzen, Ziffern und Litera
* `norm_text(bestimmung)`   der normalisierte Normtext einer Bestimmung (Schema `norm-text-v1`)
* `norm_hash(bestimmung)`   `sha256:…` über diesen Text

Nur Standardbibliothek.
"""

from __future__ import annotations

import datetime
import difflib
import hashlib
import json
import re
import sys
import time
import unicodedata
import urllib.error
from html.parser import HTMLParser
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hoeflich  # noqa: E402
import ris  # noqa: E402
import stand_daten  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
CACHE = zwischenspeicher.schreibziel()  # im Worktree der des Haupt-Checkouts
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
        self.roh: list[str] = []                  # aller Text im Textteil, unabhängig von der Gliederung (Grundlage des Hashes)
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


_ROH_BLOCK_TAGS = frozenset({"p", "div", "br", "li", "ol", "ul", "tr", "td", "th", "table"})
_ROH_SKIP_TAGS = frozenset({"h1", "h2", "h3", "h4", "h5", "h6", "script", "style"})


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
        self.roh_skip = 0                   # > 0 in Überschriften, Skripten und Formatvorlagen (nicht im Rohtext)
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
            if not self._para_aufzaehlung(s):
                self._anhaengen(self.para_puffer)
        self.para_puffer = ""

    def _para_aufzaehlung(self, s: str) -> bool:
        """„1. Die Betriebe …“ oder „a) die Grundstücke …“ als Textanfang eines p.Abs (GrStG § 1 Abs. 2, VoGrG § 4 Abs. 2, EStG § 10
        Abs. 7): eine Ziffer oder Litera ohne Listenzeichen. Nur, wenn die Zählung passt (erste Ziffer „1.“, erste Litera „a)“ oder
        die nächste nach der vorigen), damit „2. Mai“ am Satzanfang keine Ziffer wird."""
        if self.cur is None:
            return False
        m = re.match(r"(?:(\d+)([a-z]{0,2})\.|([a-z])\))(?:\s|$)", s)
        if not m:
            return False
        abs_ = self.cur.absaetze[-1] if self.cur.absaetze else self.cur.wurzel
        zs = [k for k in abs_.kinder if k.art == "z"]
        if m.group(1):
            nummer = int(m.group(1))
            letzte = int(re.match(r"\d+", zs[-1].label).group()) if zs else 0
            if not (nummer == letzte + 1 or (zs and nummer == letzte and m.group(2))):
                return False
            self._neue_aufzaehlung(1, label_norm(m.group(1) + m.group(2)))
            self._anhaengen(s[m.end():])
            return True
        lits = [k for z in zs[-1:] for k in z.kinder if k.art == "lit"] if zs else [k for k in abs_.kinder if k.art == "lit"]
        if not (m.group(3) == "a" and not lits or lits and len(lits[-1].label) == 1 and ord(m.group(3)) == ord(lits[-1].label) + 1):
            return False
        self._neue_aufzaehlung(2 if zs else 1, m.group(3))
        self._anhaengen(s[m.end():])
        return True

    # HTMLParser ---------------------------------------------------------------------------------------------
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        cls = a.get("class", "") or ""
        if tag in _ROH_SKIP_TAGS:
            self.roh_skip += 1
        if tag in _ROH_BLOCK_TAGS and self.cur is not None and self.text_tiefe:
            self.cur.roh.append(" ")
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
        if tag in _ROH_SKIP_TAGS:
            self.roh_skip = max(0, self.roh_skip - 1)
        if (tag in _ROH_BLOCK_TAGS or (tag == "span" and self.sammle == "absatzzahl")) and self.cur is not None and self.text_tiefe:
            self.cur.roh.append(" ")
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
        if self.cur is not None and self.text_tiefe and not self.roh_skip:
            self.cur.roh.append(data)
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



LAND_CODES = {"Wien": "LrW", "Burgenland": "LrBgld", "Kärnten": "LrK", "Niederösterreich": "LrNO", "Oberösterreich": "LrOO",
              "Salzburg": "LrSbg", "Steiermark": "LrStmk", "Tirol": "LrT", "Vorarlberg": "LrVbg"}
LAND_URL = "https://ogd.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage={code}&Gesetzesnummer={nr}&FassungVom={datum}"


class LadeFehler(Exception):
    """Die Gesamte Rechtsvorschrift konnte nicht geholt werden (Netz, Sperre, falsche Nummer). `code` ist der HTTP-Status
    (404: es gibt zu diesem Gesetz keine Gesamtfassung, z. B. weil es außer Kraft ist), sonst None."""

    def __init__(self, text: str, code: int | None = None):
        super().__init__(text)
        self.code = code


DAUERN: list[float] = []   # Antwortzeiten der echten Abfragen in Sekunden (für die Langsamkeits-Prüfung des Gesamtlaufs)


def gesamt_url(nr: str, datum: str, land: str | None = None) -> str:
    if not land:
        return GESAMT_URL.format(nr=nr, datum=datum)
    if land not in LAND_CODES:
        raise LadeFehler(f"unbekanntes Bundesland {land!r}")
    return LAND_URL.format(code=LAND_CODES[land], nr=nr, datum=datum)


def cache_pfad(nr: str, datum: str, land: str | None = None) -> Path:
    """Bundesrecht: `GF_<nr>_<datum>.html` (wie bisher); Landesrecht: `GF_<Code>_<nr>_<datum>.html`."""
    return CACHE / (f"GF_{nr}_{datum}.html" if not land else f"GF_{LAND_CODES[land]}_{nr}_{datum}.html")


def laden(nr: str, datum: str, max_abfragen: int, pause: float, cache: bool = True, land: str | None = None,
          wiederholungen: int = 3, wartezeiten: tuple[float, ...] = (20.0, 60.0, 180.0)) -> tuple[str, bool]:
    """Der bereinigte HTML-Text der Gesamten Rechtsvorschrift; (Text, aus_dem_Zwischenspeicher).

    Bei Zeitüberschreitung, Netzfehler oder HTTP 429/5xx wird nach `wartezeiten` erneut versucht (nie schneller);
    sonst oder danach `LadeFehler`. Die Abfragegrenze bricht mit `SystemExit` ab."""
    pfad = cache_pfad(nr, datum, land)
    vorhanden = (pfad if pfad.exists() else zwischenspeicher.finde(pfad.name)) if cache else None  # auch der des Worktrees
    if vorhanden is not None:
        return vorhanden.read_text(encoding="utf-8"), True
    url = gesamt_url(nr, datum, land)
    letzter = ""
    for versuch in range(wiederholungen + 1):
        if ris._ABFRAGEN >= max_abfragen:
            raise SystemExit(f"Abfragegrenze erreicht ({ris._ABFRAGEN} von {max_abfragen}); --max-abfragen erhöhen oder später weitermachen")
        if versuch:
            time.sleep(wartezeiten[min(versuch - 1, len(wartezeiten) - 1)])
        elif ris._ABFRAGEN > 0 or pause > 0:
            time.sleep(pause)
        t0 = time.monotonic()
        vorher_pause, vorher_max = ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN
        ris.PAUSE_SEKUNDEN = pause
        ris.MAX_ABFRAGEN = max_abfragen
        try:
            roh = ris.get(url).decode("utf-8", "replace")
        except hoeflich.AbfragelimitFehler as e:
            raise SystemExit(
                f"Abfragegrenze erreicht ({ris._ABFRAGEN} von {max_abfragen}); --max-abfragen erhöhen oder später weitermachen"
            ) from e
        except hoeflich.AbrufFehler as e:
            raise LadeFehler(f"Gesetzesnummer {nr}: {e}", e.status) from e
        except urllib.error.HTTPError as e:
            letzter = f"HTTP {e.code}"
            if e.code == 429 or e.code >= 500:
                continue
            raise LadeFehler(f"Gesetzesnummer {nr}: {letzter}", e.code) from e
        except (urllib.error.URLError, TimeoutError, OSError) as e:
            letzter = f"{type(e).__name__}: {e}"
            continue
        finally:
            ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN = vorher_pause, vorher_max
            DAUERN.append(time.monotonic() - t0)
        if "documentContent" not in roh:
            raise LadeFehler(f"Gesetzesnummer {nr}: keine Gesamte Rechtsvorschrift im Ergebnis (Sperre oder falsche Nummer?)")
        text = bereinigen(roh)
        if cache:
            CACHE.mkdir(parents=True, exist_ok=True)
            pfad.write_text(text, encoding="utf-8")
        return text, False
    raise LadeFehler(f"Gesetzesnummer {nr}: nach {wiederholungen + 1} Versuchen nicht erreichbar ({letzter})")


# --- Hash des Normtextes (Schema norm-text-v1, Issue #912) ---------------------------------------------------

HASH_ART = "norm-text-v1"
HASH_RE = re.compile(r"^sha256:[0-9a-f]{64}$")
BEKANNTE_HASH_ARTEN = frozenset({HASH_ART})


def maskieren(text: str) -> str:
    """Anmerkungen des RIS „(Anm.: Abs. 4 aufgehoben durch …)“ sind kein Normtext; sie werden durch Leerzeichen ersetzt
    (die Stellen im Text bleiben gleich)."""
    text = re.sub(r"\(Anm\.\s*\d*\s*:(?:[^()]|\([^()]*\))*\)", lambda m: " " * len(m.group()), text)
    text = re.sub(r"\(Anm\.\s*\d+\)", lambda m: " " * len(m.group()), text)          # Verweiszeichen auf eine Anmerkung
    text = re.sub(r"\(_{3,}\s*Anm\..*", lambda m: " " * len(m.group()), text)           # Fußnotentext am Ende
    # „(Abs. 6 aufgehoben durch VfGH, BGBl. I Nr. 1/2023)“ ohne „Anm.“
    return re.sub(r"\((?:Abs\.|Z|lit\.|§§?)[^()]{0,160}?\s(?:aufgehoben|außer Kraft|entfallen)[^()]*\)", lambda m: " " * len(m.group()), text)


def normalisiere_text(text: str) -> str:
    """`norm-text-v1`: wie `rz-text-v1` der Richtlinien (NFC, weiche Trennstriche weg, geschützte Leerzeichen und
    Bindestrich-Varianten vereinheitlicht, Leerraum zusammengezogen), dazu ohne RIS-Anmerkungen und Fußnotenzeichen."""
    text = unicodedata.normalize("NFC", maskieren(text))
    text = text.replace("\u00ad", "").replace("\xa0", " ").replace("\u2011", "-").replace("\u2013", "-")
    return re.sub(r"\s+", " ", text).strip()


def norm_text(b: Bestimmung) -> str:
    """Der normalisierte Normtext einer Bestimmung (ohne Überschriften; unabhängig von der Gliederung in Absätze)."""
    return normalisiere_text("".join(b.roh))


def berechne_hash(text: str) -> str:
    return "sha256:" + hashlib.sha256(text.encode("utf-8")).hexdigest()


def norm_hash(b: Bestimmung) -> str:
    return berechne_hash(norm_text(b))


def bestimmung_zu_norm(art: str, nummer: str, bestimmungen: list[Bestimmung]) -> Bestimmung | None:
    """Die Bestimmung der Gesamtfassung zu einem Eintrag von stand.json (`art` „§“, „Art“ oder „Art. n §“); sonst None
    (Anlagen, „§ 0“ und nicht eindeutige Treffer werden nicht gehasht). Ein „§ n“, den es nur als „Art. m § n“ gibt, wird
    zugeordnet, wenn er in der ganzen Gesamtfassung genau einmal vorkommt. Mehrere Treffer (gleiche Bezeichnung aus
    verschiedenen Änderungsgesetzen): `bestimmungen_zu_norm` und Hash über die Dokumentnummer (`nor_bestimmung`)."""
    ziel = bestimmungen_zu_norm(art, nummer, bestimmungen)
    return ziel[0] if len(ziel) == 1 else None


def bestimmungen_zu_norm(art: str, nummer: str, bestimmungen: list[Bestimmung]) -> list[Bestimmung]:
    """Alle Bestimmungen der Gesamtfassung mit der Bezeichnung des Eintrags (meist eine; mehrere etwa bei „Art. 10“ des
    ABGB, den es als Übergangsbestimmung zweier Änderungsgesetze gibt)."""
    nummer = label_norm(nummer)
    if art == "§":
        ziel = [b for b in bestimmungen if b.par and not b.artikel and label_norm(b.par) == nummer]
        if not ziel:   # Gesetze mit „Art. 1 § 37“ im RIS (AngG, FinStrG, DHG, …), in stand.json als „§ 37“: nur wenn eindeutig
            ziel = [b for b in bestimmungen if b.par and b.artikel and label_norm(b.par) == nummer]
    elif art in ("Art", "Art."):
        ziel = [b for b in bestimmungen if b.artikel and not b.par and label_norm(b.artikel) == nummer]
    else:
        m = re.fullmatch(r"Art\.?\s*(\d+[a-z]*)\s*§", art)
        if not m:
            return []
        ziel = [b for b in bestimmungen if b.artikel and b.par and label_norm(b.artikel) == label_norm(m.group(1))
                and label_norm(b.par) == nummer]
    if art == "§" and ziel and all(b.artikel for b in ziel) and len(ziel) > 1:
        return []   # „§ 7“ in zwei Artikeln: nicht zuzuordnen (kein mehrdeutiger Treffer derselben Bezeichnung)
    return ziel


NOR_URL = "https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nor}/{nor}.html"


def nor_dokument(nor: str, max_abfragen: int, pause: float, cache: bool = True) -> str:
    """Das Dokument einer Dokumentnummer (HTML; `.ris-cache/<NOR>.html`, sonst eine Abfrage mit Pause). LadeFehler, wenn
    das RIS kein Dokument mit Text liefert."""
    sys.path.insert(0, str(ROOT / "tools"))
    import saetze  # noqa: E402
    p = saetze._suche(f"{nor}.html") if cache else None
    if p is not None:
        return p.read_text(encoding="utf-8", errors="replace")
    if ris._ABFRAGEN >= max_abfragen:
        raise SystemExit(f"Abfragegrenze erreicht ({ris._ABFRAGEN} von {max_abfragen}); --max-abfragen erhöhen oder später weitermachen")
    if pause > 0:
        time.sleep(pause)
    try:
        roh = ris.get(NOR_URL.format(nor=nor)).decode("utf-8", "replace")
    except (hoeflich.AbrufFehler, urllib.error.URLError, TimeoutError, OSError) as e:
        raise LadeFehler(f"{nor}: {e}") from e
    if ">Text</h1>" not in roh:
        raise LadeFehler(f"{nor}: kein Dokument mit Abschnitt „Text“")
    if cache:
        CACHE.mkdir(parents=True, exist_ok=True)
        (CACHE / f"{nor}.html").write_text(roh, encoding="utf-8")
    return roh


def nor_bestimmung(roh: str, bezeichnung: str) -> Bestimmung:
    """Die Bestimmung aus dem Dokument einer Dokumentnummer, zerlegt wie ein Block der Gesamtfassung (gleicher Normtext,
    gleicher Hash; geprüft an ABGB Paket 28)."""
    i = roh.find(">Text</h1>")
    j = roh.find("<h1", i + 10)
    frag = roh[i + len(">Text</h1>"): j if j > 0 else len(roh)]
    doc = (f'<div class="documentContent"><h2 class="onlyScreenreader">{bezeichnung}</h2>'
           f'<div id="NOR_TextContainer_0">{frag}</div></div>')
    return zerlegen(doc)[0]


def _bezeichnung(n: dict) -> str:
    art = n["art"]
    return f"Art. {n['nummer']}" if art in ("Art", "Art.") else f"{art} {n['nummer']}"


# --- stand.json: Hash nachtragen und prüfen (ris.py stand --hash-nachtragen / --hash-pruefen) -----------------

def _gruppen(cfg: dict, kurz: str | None) -> dict[tuple[str | None, str], list[dict]]:
    gruppen: dict[tuple[str | None, str], list[dict]] = {}
    for n in cfg.get("normen", []):
        if kurz and n["kurz"].lower() != kurz.lower():
            continue
        gruppen.setdefault((n.get("land"), n["gesetzesnummer"]), []).append(n)
    return dict(sorted(gruppen.items(), key=lambda x: (x[0][0] or "", x[0][1])))


def hash_ausschluss_art(n: dict, datum: str) -> tuple[str, str] | None:
    """Warum eine Norm (noch) keinen Hash bekommt, als (Code, Text); None, wenn sie gehasht werden kann. Codes: `anlage`,
    `kuenftig`, `ausser_kraft`, `bekannt`, `ohne_normtext` (in dieser Reihenfolge; der erste zutreffende Grund zählt)."""
    if n["art"] in ("Anl.", "Anlage"):
        return "anlage", "Anlage (keine Zuordnung zu einer Bestimmung)"
    if n.get("gilt_ab", "") > datum:
        return "kuenftig", "gilt erst ab " + n["gilt_ab"]
    if n.get("ausser_kraft") and n["ausser_kraft"] <= datum:
        return "ausser_kraft", "außer Kraft seit " + n["ausser_kraft"]
    if n.get("bekannt"):
        return "bekannt", "bekannte neuere Fassung (gespeicherte NOR nicht sicher die geltende)"
    if n.get("ohne_normtext"):
        return "ohne_normtext", f"in der Gesamtfassung ohne Normtext (festgestellt am {n['ohne_normtext']})"
    return None


def hash_ausschluss(n: dict, datum: str) -> str | None:
    """Warum eine Norm (noch) keinen Hash bekommt; None, wenn sie gehasht werden kann."""
    a = hash_ausschluss_art(n, datum)
    return a[1] if a else None


def _mit_feld(n: dict, feld: str, wert) -> dict:
    """Neues Feld unmittelbar nach `dokumentnummer` (nur eine Zeile kommt hinzu)."""
    neu: dict = {}
    for k, v in n.items():
        neu[k] = v
        if k == "dokumentnummer":
            neu[feld] = wert
    return neu


def _mit_hash(n: dict, h: str, datum: str) -> dict:
    """Neue Einträge `hash`, `hash_art`, `hash_stand` unmittelbar nach `dokumentnummer` (nur Zeilen kommen hinzu)."""
    neu: dict = {}
    for k, v in n.items():
        neu[k] = v
        if k == "dokumentnummer":
            neu["hash"], neu["hash_art"], neu["hash_stand"] = h, HASH_ART, datum
    return neu


def hash_nachtragen(pfad: str | None, kurz: str | None = None, datum: str | None = None, max_abfragen: int = 100,
                    pause: float = 3.0, schreiben: bool = True, ausgabe=print) -> dict:
    """Trägt den Hash je Norm nach; vorhandene Hashes werden nie überschrieben (andere Werte werden nur gemeldet).
    Eine Abfrage je Gesetz (Zwischenspeicher `.ris-cache/`). Gibt die Zähler zurück."""
    datum = datum or datetime.date.today().isoformat()
    ris._ABFRAGEN = 0
    ris._CLIENT.abfragen = 0
    cfg = stand_daten.laden(pfad)
    zaehler = {"neu": 0, "gleich": 0, "abweichend": 0, "ausgeschlossen": 0, "ohne_normtext": 0, "nicht_gefunden": 0, "gesetze": 0,
               "fehler": 0}
    ersetzt: dict[int, dict] = {}
    for (land, nr), eintraege in _gruppen(cfg, kurz).items():
        offen = [n for n in eintraege if hash_ausschluss(n, datum) is None]
        for n in eintraege:
            grund = hash_ausschluss(n, datum)
            if grund and "hash" not in n:
                zaehler["ausgeschlossen"] += 1
        if not offen:
            continue
        try:
            roh, _ = laden(nr, datum, max_abfragen, pause, land=land)
        except LadeFehler as e:
            zaehler["fehler"] += 1
            ausgabe(f"FEHLER {eintraege[0]['kurz']} ({nr}): {e}")
            continue
        zaehler["gesetze"] += 1
        bestimmungen = zerlegen(roh)
        for n in offen:
            kand = bestimmungen_zu_norm(n["art"], n["nummer"], bestimmungen)
            b = kand[0] if len(kand) == 1 else None
            if len(kand) > 1 and land is None:
                # gleiche Bezeichnung mehrmals (Änderungsgesetze): Text über die Dokumentnummer; zählt nur, wenn er einer
                # der gleich bezeichneten Bestimmungen der Gesamtfassung gleicht (dann ist er die geltende Fassung)
                try:
                    b = nor_bestimmung(nor_dokument(n["dokumentnummer"], max_abfragen, pause), _bezeichnung(n))
                except LadeFehler as e:
                    zaehler["fehler"] += 1
                    ausgabe(f"FEHLER {n['kurz']} {n['art']} {n['nummer']} ({n['dokumentnummer']}): {e}")
                    continue
                if norm_hash(b) not in {norm_hash(x) for x in kand}:
                    zaehler["nicht_gefunden"] += 1
                    ausgabe(f"nicht gefunden: {n['kurz']} {n['art']} {n['nummer']} ({n['dokumentnummer']}): der Text des "
                            f"Dokuments gleicht keiner der {len(kand)} so bezeichneten Bestimmungen der Gesamtfassung vom "
                            f"{datum} (ältere Fassung?)")
                    continue
            if len(kand) == 1 and not norm_text(kand[0]) and "hash" not in n:   # ein vorhandener (etwa von Hand gesetzter) Hash bleibt
                # die Bestimmung steht in der Gesamtfassung, aber ohne Normtext (Gesetzeskopf § 0, „Aufgehoben“): kein Hash möglich;
                # das Datum der Feststellung kommt in stand.json, `--hash-pruefen` meldet, wenn später Text da ist
                ersetzt[id(n)] = _mit_feld(n, "ohne_normtext", datum)
                zaehler["ohne_normtext"] += 1
                ausgabe(f"ohne Normtext: {n['kurz']} {n['art']} {n['nummer']} (Gesamtfassung vom {datum})")
                continue
            if b is None or not norm_text(b):
                zaehler["nicht_gefunden"] += 1
                ausgabe(f"nicht gefunden: {n['kurz']} {n['art']} {n['nummer']} (Gesamtfassung vom {datum})")
                continue
            h = norm_hash(b)
            if "hash" in n:
                if n["hash"] == h and n.get("hash_art") == HASH_ART:
                    zaehler["gleich"] += 1
                else:
                    zaehler["abweichend"] += 1
                    ausgabe(f"ABWEICHEND (nicht überschrieben): {n['kurz']} {n['art']} {n['nummer']}: "
                            f"gespeichert {n['hash']}, jetzt {h}; mit --hash-pruefen ansehen")
                continue
            ersetzt[id(n)] = _mit_hash(n, h, datum)
            zaehler["neu"] += 1
    if schreiben and ersetzt:
        cfg["normen"] = [ersetzt.get(id(n), n) for n in cfg["normen"]]
        stand_daten.speichern(cfg, pfad)
    ausgabe(f"Hash nachgetragen: {zaehler['neu']} neu, {zaehler['gleich']} unverändert, {zaehler['abweichend']} abweichend, "
            f"{zaehler['ohne_normtext']} ohne Normtext, {zaehler['nicht_gefunden']} nicht gefunden, "
            f"{zaehler['ausgeschlossen']} ausgeschlossen; "
            f"{zaehler['gesetze']} Gesetze geladen, {zaehler['fehler']} Fehler, {ris._ABFRAGEN} Abfragen")
    return zaehler


def hash_pruefen(pfad: str | None, kurz: str | None = None, datum: str | None = None, max_abfragen: int = 100,
                 pause: float = 3.0, ausgabe=print) -> int:
    """Holt die Gesamtfassung neu (kein Zwischenspeicher) und meldet jede Norm, deren Text nicht mehr zum gespeicherten Hash
    passt (GEÄNDERT), mit einem Wortvergleich, wenn der alte Text noch im Zwischenspeicher liegt. Exit 1 bei Änderungen
    (nur von Hand, nie im Gate). Ein „§ 0“ (Gesetzeskopf), den die Gesamtfassung nur ohne Normtext führt, wird
    übersprungen (ÜBERSPRUNGEN); er wird nur über `ris.py stand` (Wechsel der NOR-Dokumentnummer) überwacht. Fehlt er in
    der Gesamtfassung ganz, gilt er als GEÄNDERT. Eine Norm mit `ohne_normtext` gilt als GEÄNDERT, wenn die Gesamtfassung sie
    nicht mehr genau einmal ohne Normtext führt (dann das Feld entfernen und `--hash-nachtragen` laufen lassen). Ein Ladefehler
    gibt FEHLER aus und Exit 1."""
    datum = datum or datetime.date.today().isoformat()
    ris._ABFRAGEN = 0
    ris._CLIENT.abfragen = 0
    cfg = stand_daten.laden(pfad)
    geaendert = geprueft = uebersprungen = ladefehler = 0
    for (land, nr), eintraege in _gruppen(cfg, kurz).items():
        mit = [n for n in eintraege if n.get("hash")]
        leer = [n for n in eintraege if n.get("ohne_normtext") and not n.get("hash")]
        if not mit and not leer:
            continue
        try:
            roh, _ = laden(nr, datum, max_abfragen, pause, cache=False, land=land)
        except LadeFehler as e:
            ladefehler += 1
            ausgabe(f"FEHLER {eintraege[0]['kurz']} ({nr}): {e}")
            continue
        bestimmungen = zerlegen(roh)
        for n in leer:   # „ohne Normtext“ gilt nur, solange die Gesamtfassung die Bestimmung wirklich ohne Text führt
            geprueft += 1
            kand = bestimmungen_zu_norm(n["art"], n["nummer"], bestimmungen)
            if len(kand) != 1 or norm_text(kand[0]):
                geaendert += 1
                ausgabe(f"GEÄNDERT: {n['kurz']} {n['art']} {n['nummer']} ({n['dokumentnummer']}): als ohne Normtext vermerkt "
                        f"(am {n['ohne_normtext']}), die Gesamtfassung vom {datum} hat "
                        + ("jetzt Text" if len(kand) == 1 else "sie nicht mehr" if not kand
                           else f"{len(kand)} so bezeichnete Bestimmungen"))
        for n in mit:
            name = f"{n['kurz']} {n['art']} {n['nummer']}"
            if n.get("hash_art") != HASH_ART:
                geprueft += 1
                ausgabe(f"UNBEKANNTE HASH-ART {n.get('hash_art')!r}: {name}")
                continue
            kand = bestimmungen_zu_norm(n["art"], n["nummer"], bestimmungen)
            if n["nummer"] == "0" and kand and all(not norm_text(x) for x in kand):
                uebersprungen += 1
                ausgabe(f"ÜBERSPRUNGEN (Gesetzeskopf § 0 ohne Normtext in Gesamtfassung): {name} ({n['dokumentnummer']})")
                continue
            geprueft += 1
            if len(kand) > 1:   # gleiche Bezeichnung mehrmals: der gespeicherte Hash muss zu einer von ihnen passen
                if n["hash"] not in {norm_hash(x) for x in kand}:
                    geaendert += 1
                    ausgabe(f"GEÄNDERT: {name} ({n['dokumentnummer']}, Hash vom {n.get('hash_stand', '?')}): keine der "
                            f"{len(kand)} so bezeichneten Bestimmungen der Gesamtfassung vom {datum} hat den gespeicherten Text")
                continue
            b = kand[0] if kand else None
            if b is None:
                geaendert += 1
                ausgabe(f"GEÄNDERT: {name}: in der Gesamtfassung vom {datum} nicht mehr zu finden")
                continue
            if norm_hash(b) == n["hash"]:
                continue
            geaendert += 1
            ausgabe(f"GEÄNDERT: {name} ({n['dokumentnummer']}, Hash vom {n.get('hash_stand', '?')}): {n['hash']} -> {norm_hash(b)}")
            alt = zwischenspeicher.finde(cache_pfad(nr, n.get("hash_stand", ""), land).name)
            if alt is not None:
                ab = bestimmung_zu_norm(n["art"], n["nummer"], zerlegen(alt.read_text(encoding="utf-8")))
                if ab is not None:
                    for z in difflib.unified_diff(norm_text(ab).split(" "), norm_text(b).split(" "), "alt", "neu", lineterm="", n=3):
                        ausgabe("    " + z)
                    continue
            ausgabe("    (alter Text nicht im Zwischenspeicher; neuer Text beginnt: " + norm_text(b)[:300] + ")")
    zusatz = f", {uebersprungen} übersprungen (Gesetzeskopf)" if uebersprungen else ""
    zusatz += f", {ladefehler} Ladefehler" if ladefehler else ""
    ausgabe(f"Hash geprüft: {geprueft} Normen, {geaendert} geändert{zusatz}, {ris._ABFRAGEN} Abfragen")
    return 1 if geaendert or ladefehler else 0
