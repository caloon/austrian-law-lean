#!/usr/bin/env python3
"""Zerlegt den Text eines Paragraphen (oder Artikels) in Absätze, Ziffern, Litera und Sätze und vergibt Stellenschlüssel.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/saetze.py NOR40070099              # Stellen eines Dokuments (Dokumentnummer)
    python3 tools/saetze.py ABGB 466b                # Kurzname (oder Gesetzesnummer) und Paragraph
    python3 tools/saetze.py ABGB 466a-466c --json    # Bereich, maschinenlesbar
    python3 tools/saetze.py NOR40070099 --holen      # fehlendes Dokument einmal vom RIS holen (1 s Pause)

Stellenschlüssel: `§ 466b Abs 1 Satz 2`, `§ 138 Z 3`, `§ 154 Abs 1 Z 1 lit a`, `§ 178 Abs 1 Einleitung`,
`§ 178 Abs 1 Schlussteil Satz 2`. Text auf Absatzebene trägt immer eine Satznummer (`§ 466 Satz 1`, auch wenn der
Paragraph nur einen Satz hat); Ziffern, Litera, Einleitung und Schlussteil tragen sie nur, wenn sie mehr als einen
Satz haben. Ein Schlüssel deckt alle Schlüssel ab, die mit ihm beginnen (`§ 466b Abs 1` deckt `§ 466b Abs 1 Satz 3`).

Quelle (offline, in dieser Reihenfolge): das Dokument als HTML im Zwischenspeicher (`.ris-cache/NOR….html`), sonst die
Gesamtfassung des Gesetzes (`.ris-cache/GF_<Gesetzesnummer>_<Datum>.html`, die neueste). Gesucht wird im
Zwischenspeicher dieses Checkouts, danach in dem des Haupt-Checkouts (bei `git worktree`) und in den Verzeichnissen aus
der Umgebungsvariablen `RIS_CACHE_DIRS` (durch `:` getrennt). Mit `--holen` wird ein fehlendes Dokument einmal
abgerufen und gespeichert. Die Zerlegung folgt der Auszeichnung im RIS (Absatzzahl, Aufzählungsebenen, Schlussteil);
Satzgrenzen sind Punkt, Frage- und Ausrufezeichen vor einem neuen Wort, nicht aber nach Abkürzungen („Abs.“, „Z“,
„lit.“, „bzw.“, „z. B.“, „Nr.“ …) und Ordnungszahlen („1. Jänner“).
"""

from __future__ import annotations

import argparse
import glob
import html
import json
import os
import re
import subprocess
import sys
import time
from dataclasses import dataclass, field
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# --- Zwischenspeicher -------------------------------------------------------------------------------------------------


_CACHE_DIRS: list[Path] | None = None


def cache_verzeichnisse() -> list[Path]:
    global _CACHE_DIRS
    if _CACHE_DIRS is None:
        _CACHE_DIRS = _cache_verzeichnisse()
    return _CACHE_DIRS


def _cache_verzeichnisse() -> list[Path]:
    """Eigener Zwischenspeicher, der des Haupt-Checkouts (bei git worktree) und `RIS_CACHE_DIRS`."""
    dirs = [ROOT / ".ris-cache"]
    try:
        common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"], cwd=ROOT,
                                capture_output=True, text=True, timeout=10).stdout.strip()
        if common:
            haupt = Path(common).parent / ".ris-cache"
            if haupt.resolve() != dirs[0].resolve():
                dirs.append(haupt)
    except (OSError, subprocess.SubprocessError):
        pass
    for d in os.environ.get("RIS_CACHE_DIRS", "").split(":"):
        if d:
            dirs.append(Path(d))
    return [d for d in dirs if d.is_dir()]


def _stand() -> dict:
    try:
        return json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return {"normen": []}


_STAND: dict | None = None


def stand() -> dict:
    global _STAND
    if _STAND is None:
        _STAND = _stand()
    return _STAND


def norm_zu_nor(nor: str) -> dict | None:
    return next((n for n in stand()["normen"] if n.get("dokumentnummer") == nor), None)


def nor_zu_norm(kurz_oder_nr: str, nummer: str, art: str = "§") -> dict | None:
    for n in stand()["normen"]:
        if (n.get("kurz") == kurz_oder_nr or n.get("gesetzesnummer") == kurz_oder_nr) and \
                n.get("art") == art and str(n.get("nummer")) == nummer and not n.get("land"):
            return n
    return None


def gesetzesnummer_zu(kurz_oder_nr: str) -> str | None:
    if re.fullmatch(r"\d{8}", kurz_oder_nr):
        return kurz_oder_nr
    return next((n.get("gesetzesnummer") for n in stand()["normen"] if n.get("kurz") == kurz_oder_nr), None)


# --- HTML-Zerlegung ---------------------------------------------------------------------------------------------------


@dataclass
class Einheit:
    """Ein Textstück auf einer Gliederungsebene: Pfad wie [("Abs", "1"), ("Z", "2")] oder mit Teil "Einleitung"."""
    pfad: list[tuple[str, str]]
    text: str = ""


def _label_art(label: str) -> tuple[str, str] | None:
    label = label.strip().replace("\xa0", " ")
    if m := re.fullmatch(r"(\d+[a-z]*)\.", label):
        return ("Z", m.group(1))
    if m := re.fullmatch(r"([a-z])[).]", label):
        return ("lit", m.group(1))
    if m := re.fullmatch(r"([a-z]{2,3})\)", label):
        return ("sublit", m.group(1))
    if label in ("-", "–", "—", "•"):
        return ("Strich", "")
    return None


class _Zerleger(HTMLParser):
    """Liest den Textblock eines Paragraphen und sammelt Einheiten nach der RIS-Auszeichnung."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.einheiten: list[Einheit] = []
        self.abs: str | None = None
        self.ebenen: dict[int, tuple[str, str]] = {}   # Aufzählungsebene -> (Art, Nummer)
        self.stapel: list[tuple[str, str]] = []        # (Tag, Rolle)
        self.ueberspringen = 0
        self.rolle_daten: str | None = None
        self.label = ""
        self.schluss_ebene: int | None = None
        self.aktuell: Einheit | None = None
        self.strich_zaehler: dict[int, int] = {}

    # Pfad der aktuellen Einheit
    def _pfad(self, tiefe: int) -> list[tuple[str, str]]:
        p: list[tuple[str, str]] = []
        if self.abs is not None:
            p.append(("Abs", self.abs))
        for e in range(1, tiefe + 1):
            if e in self.ebenen:
                p.append(self.ebenen[e])
        return p

    def _neu(self, pfad: list[tuple[str, str]]) -> None:
        self.aktuell = Einheit(pfad)
        self.einheiten.append(self.aktuell)

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        cls = a.get("class") or ""
        rolle = ""
        if self.ueberspringen:
            if tag not in ("br", "img", "hr"):
                self.stapel.append((tag, "skip"))
                self.ueberspringen += 1
            return
        if tag in ("h1", "h2", "h3", "h4", "h5", "h6") or "sr-only" in cls or "onlyScreenreader" in cls \
                or (tag == "a" and "Anm" in cls):
            self.stapel.append((tag, "skip"))
            self.ueberspringen += 1
            return
        if tag == "span" and "Absatzzahl" in cls:
            rolle = "absatzzahl"
            self.label = ""
        elif tag == "div" and re.search(r"\bSymE(\d)\b", cls):
            rolle = "sym" + re.search(r"\bSymE(\d)\b", cls).group(1)
            self.label = ""
        elif tag == "div" and re.search(r"\bSchlussteilE(\d)\b", cls):
            e = int(re.search(r"\bSchlussteilE(\d)\b", cls).group(1))
            self._neu(self._pfad(e) + [("Schlussteil", "")])
        elif tag == "div" and re.search(r"\bAufzaehlungE(\d)\b", cls) and "AlignJustify" in cls:
            # Text eines Aufzählungspunkts (nicht das Symbol): Einheit beginnt mit dem Pfad bis zu dieser Ebene
            e = int(re.search(r"\bAufzaehlungE(\d)\b", cls).group(1))
            self._neu(self._pfad(e))
        elif tag == "p" and "SatznachNovao" in cls:
            self._neu(self._pfad(0))
        elif tag in ("p", "div") and re.search(r"\bAbs(_small_indent)?\b", cls):
            if self.aktuell is None or self.aktuell.pfad != self._pfad(0) or self.ebenen:
                self.ebenen = {}
                self._neu(self._pfad(0))
        if tag in ("br", "img", "hr"):
            return
        self.stapel.append((tag, rolle))

    def handle_startendtag(self, tag, attrs):
        if tag == "br" and self.aktuell is not None and not self.ueberspringen:
            self.aktuell.text += " "

    def handle_endtag(self, tag):
        while self.stapel:
            t, rolle = self.stapel.pop()
            if rolle == "skip":
                self.ueberspringen -= 1
            elif rolle == "absatzzahl":
                m = re.search(r"\((\d+[a-z]*)\)", self.label)
                if m:
                    self.abs = m.group(1)
                    self.ebenen = {}
                    self._neu(self._pfad(0))
            elif rolle.startswith("sym"):
                e = int(rolle[3:])
                art = _label_art(self.label)
                if art:
                    if art[0] == "Strich":
                        self.strich_zaehler[e] = self.strich_zaehler.get(e, 0) + 1 if e in self.ebenen else 1
                        art = ("Strich", str(self.strich_zaehler[e]))
                    self.ebenen = {k: v for k, v in self.ebenen.items() if k < e}
                    self.ebenen[e] = art
            if t == tag:
                break

    def handle_data(self, data):
        if self.ueberspringen:
            return
        if any(r == "absatzzahl" or r.startswith("sym") for _, r in self.stapel):
            self.label += data
            return
        if self.aktuell is None:
            if not data.strip():
                return
            self._neu(self._pfad(0))
        self.aktuell.text += data


def _rein(s: str) -> str:
    return re.sub(r"\s+", " ", html.unescape(s).replace("\xa0", " ")).strip()


def einheiten_aus_html(fragment: str) -> list[Einheit]:
    """Zerlegt den Textblock eines Paragraphen (RIS-HTML) in Einheiten mit Pfad."""
    fragment = re.sub(r"(?s)<span class=\"sr-only\">.*?</span>", "", fragment)
    z = _Zerleger()
    z.feed(fragment)
    z.close()
    roh = [Einheit(e.pfad, _rein(e.text)) for e in z.einheiten]
    roh = [e for e in roh if e.text]
    # Absatz ohne Absatzzahl-Auszeichnung (SatznachNovao: „(2) …“ im Fließtext)
    aus: list[Einheit] = []
    abs_akt: str | None = None
    for e in roh:
        m = re.match(r"\((\d+[a-z]*)\)\s+(.*)", e.text)
        if m and not any(k == "Abs" for k, _ in e.pfad) and not any(k in ("Z", "lit") for k, _ in e.pfad):
            abs_akt = m.group(1)
            e = Einheit([("Abs", abs_akt)], m.group(2))
        elif m and e.pfad and e.pfad[0][0] == "Abs" and len(e.pfad) == 1 and m.group(1) != e.pfad[0][1] \
                and re.fullmatch(r"\d+[a-z]*", m.group(1)):
            e = Einheit([("Abs", m.group(1))], m.group(2))
        aus.append(e)
    # gleiche Pfade hintereinander zusammenführen
    zus: list[Einheit] = []
    for e in aus:
        if zus and zus[-1].pfad == e.pfad:
            zus[-1].text = (zus[-1].text + " " + e.text).strip()
        else:
            zus.append(e)
    # Text einer Ebene, auf den Unterpunkte folgen: Einleitung
    for i, e in enumerate(zus):
        if i + 1 < len(zus) and len(zus[i + 1].pfad) > len(e.pfad) and zus[i + 1].pfad[:len(e.pfad)] == e.pfad \
                and all(k == "Abs" for k, _ in e.pfad):
            e.pfad = e.pfad + [("Einleitung", "")]
    return zus


# --- Satzgrenzen ------------------------------------------------------------------------------------------------------

ABKUERZUNGEN = {
    "abs", "z", "lit", "bzw", "nr", "art", "zb", "dh", "ua", "uä", "usw", "vgl", "etc", "ziff", "ff", "f", "dr", "st",
    "insb", "gem", "bgbl", "rgbl", "jgs", "s", "u", "d", "h", "b", "a", "o", "v", "sog", "idf", "idgf", "iVm", "ivm",
    "lfd", "mwst", "ust", "abschn", "hptst", "anm", "zl", "gz", "hlbs", "mio", "mrd", "rz", "tz", "pkt", "ca", "bspw",
    "evtl", "ggf", "inkl", "max", "min", "zzgl", "abzgl", "ehem", "geb", "gest", "jun", "sen", "verh", "verw", "zt",
    "zT", "lt", "it", "ia", "iSd", "isd", "iSv", "isv", "allf", "allg", "betr", "bes", "dgl", "einschl", "entspr",
    "erf", "hins", "hinsichtl", "jew", "mtl", "sinngem", "sonst", "tw", "uU", "uu", "vH", "vh", "vs", "zust",
}
MONATE = ("Jänner", "Januar", "Februar", "Feber", "März", "April", "Mai", "Juni", "Juli", "August", "September",
          "Oktober", "November", "Dezember")


def saetze(text: str) -> list[str]:
    """Teilt einen Text in Sätze (Satzende: . ? ! vor Leerzeichen und Großbuchstaben, Ziffer, „(“ oder Anführungszeichen)."""
    text = text.strip()
    if not text:
        return []
    teile: list[str] = []
    start = 0
    for m in re.finditer(r"([.?!])(\s+)(?=[A-ZÄÖÜ„\"(\d§])", text):
        vor = text[start:m.start()]
        if m.group(1) == ".":
            wort = re.search(r"(\S+)$", vor)
            w = wort.group(1) if wort else ""
            nach = text[m.end():m.end() + 12]
            basis = w.strip("(„\"").rstrip(".")
            # Abkürzungen (auch „z. B“, „d. h“ als letzter Teil): kein Satzende
            if basis.lower().replace(".", "") in {x.lower() for x in ABKUERZUNGEN} or re.fullmatch(r"[A-Za-zäöü]", basis):
                continue
            # Ordnungszahl („1. Jänner“, „im 2. Rang“): kein Satzende, außer nach einem Verweis („§ 5.“, „Abs. 2.“, „/2005.“)
            if re.fullmatch(r"\d+[a-z]?", basis):
                davor = vor[:-len(w)].rstrip()
                verweis = re.search(r"(§|§§|Abs\.?|Z|lit\.?|Art\.?|Nr\.?|und|bis|oder|,)$", davor)
                if nach.startswith(MONATE) or not verweis:
                    continue
            if re.search(r"/\d+$", basis) is None and re.fullmatch(r"[IVXLC]+", basis):  # römische Ziffer „Teil I.“
                pass
        teile.append(text[start:m.end()].strip())
        start = m.end()
    rest = text[start:].strip()
    if rest:
        teile.append(rest)
    return teile


# --- Stellen ----------------------------------------------------------------------------------------------------------


@dataclass
class Stelle:
    schluessel: str      # „10001622/p466b/abs1/satz2“ (Schema von offenesrecht.at, Satz als Zusatz „satz<M>“)
    bezeichnung: str     # „§ 466b Abs 1 Satz 2“
    text: str
    absatz: str          # Schlüssel der Absatzebene („10001622/p466b/abs1“ oder „10001622/p443/t1“)
    aliase: list[str] = field(default_factory=list)


_KOMP = {"Abs": "abs", "Z": "z", "lit": "lit", "sublit": "lit", "Strich": "strich"}


def _schluessel_teile(pfad: list[tuple[str, str]], schluss_nr: int) -> tuple[list[str], list[str], bool]:
    """(Schlüsselteile, Bezeichnungsteile, ist_einleitung) für einen Pfad."""
    k: list[str] = []
    b: list[str] = []
    einl = False
    for art, nr in pfad:
        if art == "Einleitung":
            einl = True
        elif art == "Schlussteil":
            k.append(f"s{schluss_nr}")
            b.append("Schlussteil")
        else:
            k.append(f"{_KOMP[art]}{nr}")
            b.append(f"{art if art != 'sublit' else 'lit'} {nr}")
    if not k:
        k, einl = ["t1"], einl
    return k, b, einl


def stellen_aus_einheiten(praefix: str, einheiten: list[Einheit], gesnr: str = "", pid: str = "") -> list[Stelle]:
    """Stellen mit Schlüsseln `<Gesetzesnummer>/<pid>/abs1/z2/lita` (+ `/satz<M>`) und lesbarer Bezeichnung."""
    basis_k = "/".join(x for x in (gesnr, pid) if x)
    roh = []
    schluss: dict[tuple, int] = {}
    for e in einheiten:
        eltern = tuple(x for x in e.pfad if x[0] != "Schlussteil")
        n = 0
        if any(a == "Schlussteil" for a, _ in e.pfad):
            schluss[eltern] = schluss.get(eltern, 0) + 1
            n = schluss[eltern]
        k, b, einl = _schluessel_teile(e.pfad, n)
        if k == ["t1"] and any(a in ("Z", "lit") for a, _ in e.pfad):
            k = k[1:]
        roh.append((k, b, einl, e))
    alle_k = ["/".join(k) for k, *_ in roh]
    aus: list[Stelle] = []
    for (k, b, einl, e) in roh:
        key = "/".join([basis_k] + k) if basis_k else "/".join(k)
        bez = " ".join([praefix] + b)
        hat_kinder = einl or any(x.startswith("/".join(k) + "/") for x in alle_k)
        absatz_k = "/".join([basis_k] + k[:1]) if basis_k else k[0]
        s = saetze(e.text)
        if len(s) == 1 and not hat_kinder:
            aus.append(Stelle(key, bez, s[0], absatz_k, [key + "/satz1"]))
        else:
            for i, x in enumerate(s, 1):
                aus.append(Stelle(f"{key}/satz{i}", f"{bez} Satz {i}" + (" (Einleitung)" if hat_kinder and i == 1 and False else ""),
                                  x, absatz_k))
    return aus


def fragment_aus_nor_html(t: str) -> str:
    i = t.find(">Text</h1>")
    if i < 0:
        return ""
    j = t.find("<h1", i + 10)
    return t[i + len(">Text</h1>"): j if j > 0 else len(t)]


def fragment_aus_gf(t: str, bezeichnung: str) -> str | None:
    """Textblock eines Paragraphen aus der Gesamtfassung (`bezeichnung` wie „§ 466b“ oder „Art. 7“)."""
    nummer = bezeichnung.split()[-1]
    art = "&#167;" if bezeichnung.startswith("§") else "Art"
    m = re.search(r'<div class="documentContent">\s*<h2 class="onlyScreenreader">\s*' + re.escape(art) + r"\.?\s*"
                  + re.escape(nummer) + r"\s*</h2>", t)
    if not m:
        return None
    j = t.find('<div class="documentContent">', m.end())
    block = t[m.end(): j if j > 0 else len(t)]
    k = block.find('class="onlyScreenreader">Text</h3>')
    return block[k + len('class="onlyScreenreader">Text</h3>'):] if k >= 0 else block


def _suche(name: str) -> Path | None:
    for d in cache_verzeichnisse():
        p = d / name
        if p.exists():
            return p
    return None


def _gf(gesnr: str) -> Path | None:
    for d in cache_verzeichnisse():
        f = sorted(glob.glob(str(d / f"GF_{gesnr}_*.html")))
        if f:
            return Path(f[-1])
    return None


_GF_CACHE: dict[str, str] = {}


def holen(nor: str) -> Path:
    """Holt das Dokument einmal vom RIS (höflich, 1 s Pause) und legt es als HTML im eigenen Zwischenspeicher ab."""
    sys.path.insert(0, str(ROOT / "tools"))
    import ris  # noqa: E402
    (ROOT / ".ris-cache").mkdir(exist_ok=True)
    p = ROOT / ".ris-cache" / f"{nor}.html"
    url = f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nor}/{nor}.html"
    p.write_bytes(ris.get(url))
    time.sleep(1.0)
    return p


class TextFehlt(Exception):
    pass


def paragraph_stellen(nor: str | None = None, kurz: str | None = None, nummer: str | None = None,
                      art: str = "§", holen_erlaubt: bool = False) -> tuple[list[Stelle], str]:
    """Stellen eines Paragraphen. Gibt (Stellen, Quelle) zurück; wirft TextFehlt, wenn kein Text offline vorliegt."""
    eintrag = norm_zu_nor(nor) if nor else nor_zu_norm(kurz or "", nummer or "", art)
    if eintrag:
        nor = nor or eintrag.get("dokumentnummer")
        art = eintrag.get("art", art)
        nummer = nummer or str(eintrag.get("nummer"))
        gesnr = eintrag.get("gesetzesnummer")
    else:
        gesnr = gesetzesnummer_zu(kurz) if kurz else None
    praefix = f"{'§' if art == '§' else 'Art'} {nummer}" if nummer else ""
    pid = (("p" if art == "§" else "art") + str(nummer)) if nummer else ""
    if nor:
        p = _suche(f"{nor}.html")
        if p is None and holen_erlaubt:
            p = holen(nor)
        if p is not None:
            t = p.read_text(encoding="utf-8", errors="replace")
            if not praefix:
                m = re.search(r'class="GldSymbol[^"]*"><span aria-hidden="true">(§|Art\.?)\s*([0-9]+[a-z]*)\.?<', t)
                praefix = f"{'§' if m and m.group(1) == '§' else 'Art'} {m.group(2)}" if m else nor
                pid = (("p" if praefix.startswith("§") else "art") + praefix.split()[-1]) if m else ""
            return stellen_aus_einheiten(praefix, einheiten_aus_html(fragment_aus_nor_html(t)), gesnr or "", pid), str(p)
    if gesnr and nummer:
        g = _gf(gesnr)
        if g is not None:
            if str(g) not in _GF_CACHE:
                _GF_CACHE[str(g)] = g.read_text(encoding="utf-8", errors="replace")
            frag = fragment_aus_gf(_GF_CACHE[str(g)], praefix)
            if frag is not None:
                return stellen_aus_einheiten(praefix, einheiten_aus_html(frag), gesnr, pid), str(g)
    raise TextFehlt(f"kein Text für {praefix or nor} im Zwischenspeicher"
                    + (f" (python3 tools/saetze.py {nor} --holen)" if nor else ""))


def rohtext(nor: str, ueberschriften: bool = True) -> str | None:
    """Text eines Dokuments mit Absatz- und Ziffernzahlen, wie er im RIS steht (für Zitatprüfungen), offline aus dem
    Zwischenspeicher (Dokument-HTML oder Gesamtfassung); None, wenn nichts vorliegt."""
    p = _suche(f"{nor}.html")
    frag = None
    if p is not None:
        frag = fragment_aus_nor_html(p.read_text(encoding="utf-8", errors="replace"))
    else:
        e = norm_zu_nor(nor)
        if e and e.get("gesetzesnummer") and (g := _gf(e["gesetzesnummer"])):
            if str(g) not in _GF_CACHE:
                _GF_CACHE[str(g)] = g.read_text(encoding="utf-8", errors="replace")
            pre = f"{'§' if e.get('art') == '§' else 'Art'} {e.get('nummer')}"
            frag = fragment_aus_gf(_GF_CACHE[str(g)], pre)
    if frag is None:
        return None
    frag = re.sub(r"(?s)<span class=\"sr-only\">.*?</span>", "", frag)
    frag = re.sub(r"(?s)<(h[1-6])[^>]*onlyScreenreader[^>]*>.*?</\1>", " ", frag)
    if not ueberschriften:  # nur der Normtext: ohne Überschriften und ohne „§ 466b.“
        frag = re.sub(r"(?s)<(h[1-6])[^>]*>.*?</\1>", " ", frag)
    return _rein(re.sub(r"<[^>]+>", " ", frag))


# --- Abgleich mit der Gliederung von offenesrecht.at (optional, nie im Gate) ------------------------------------------

OR_API = "https://offenesrecht.at/api/v1/laws/{gnr}/norms/{nr}"


def offenes_recht_einheiten(gnr: str, nr: str, cache: Path, netz: bool = True) -> list[dict] | None:
    """Gliederung eines Paragraphen bei offenesrecht.at (Feld `units`: key, number, level, text); zwischengespeichert
    als `<cache>/<gnr>_<nr>.json`. Ohne Cache-Datei und ohne `netz` None. Höchstens eine Abfrage, danach 2 s Pause."""
    p = cache / f"{gnr}_{nr}.json"
    if not p.exists():
        if not netz:
            return None
        import urllib.request
        cache.mkdir(parents=True, exist_ok=True)
        req = urllib.request.Request(OR_API.format(gnr=gnr, nr=nr), headers={"User-Agent": "austrian-law-lean-werkzeug"})
        with urllib.request.urlopen(req, timeout=30) as r:
            p.write_bytes(r.read())
        time.sleep(2.0)
    try:
        return json.loads(p.read_text(encoding="utf-8")).get("units", [])
    except (OSError, json.JSONDecodeError):
        return None


def abgleich(st: list[Stelle], units: list[dict]) -> list[str]:
    """Abweichungen der Gliederung (Absatz, Ziffer, litera, Schlussteil; ohne unsere Satz-Ebene)."""
    unsere = {re.sub(r"/satz\d+$", "", s.schluessel) for s in st}
    ihre = {u.get("key", "") for u in units}
    aus = [f"nur bei uns: {k}" for k in sorted(unsere - ihre)]
    aus += [f"nur bei offenesrecht.at: {k} ({next((u.get('label', '') for u in units if u.get('key') == k), '')})"
            for k in sorted(ihre - unsere)]
    return aus


# --- Kommandozeile ----------------------------------------------------------------------------------------------------


def _bereich(von: str, bis: str, kurz: str) -> list[str]:
    """Paragraphennummern von..bis nach der Reihenfolge in stand.json/Gesamtfassung (einschließlich Buchstaben-§§)."""
    def k(n: str) -> tuple[int, str]:
        m = re.fullmatch(r"(\d+)([a-z]*)", n)
        return (int(m.group(1)), m.group(2)) if m else (10 ** 9, n)
    gesnr = gesetzesnummer_zu(kurz)
    nummern: set[str] = set()
    if gesnr and (g := _gf(gesnr)):
        nummern |= set(re.findall(r'<h2 class="onlyScreenreader">\s*&#167;\s*([0-9]+[a-z]*)\s*</h2>',
                                  g.read_text(encoding="utf-8", errors="replace")))
    nummern |= {str(n.get("nummer")) for n in stand()["normen"] if n.get("kurz") == kurz and n.get("art") == "§"}
    return sorted((n for n in nummern if k(von) <= k(n) <= k(bis)), key=k)


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("was", nargs="+", help="NOR-Nummer(n) oder Kurzname und Paragraph(en), z. B. ABGB 466b oder ABGB 466a-466c")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--holen", action="store_true", help="fehlende Dokumente vom RIS holen (1 s Pause)")
    ap.add_argument("--offenes-recht", metavar="CACHE", help="Gliederung mit offenesrecht.at abgleichen (Antworten in CACHE)")
    ap.add_argument("--offline", action="store_true", help="mit --offenes-recht: nur den Cache lesen")
    a = ap.parse_args(argv)
    ziele: list[dict] = []
    if all(re.fullmatch(r"(NOR|L[A-Z]{2})\d+", x) for x in a.was):
        ziele = [{"nor": x} for x in a.was]
    else:
        kurz, *nrn = a.was
        for n in nrn:
            if "-" in n:
                von, bis = n.split("-", 1)
                ziele += [{"kurz": kurz, "nummer": x} for x in _bereich(von, bis, kurz)]
            else:
                ziele.append({"kurz": kurz, "nummer": n})
    aus = []
    fehler = 0
    for z in ziele:
        try:
            st, quelle = paragraph_stellen(holen_erlaubt=a.holen, **z)
        except TextFehlt as e:
            print("FEHLT:", e, file=sys.stderr)
            fehler += 1
            continue
        if a.offenes_recht:
            gnr = st[0].schluessel.split("/")[0] if st else ""
            nr = re.sub(r"^(p|art)", "", st[0].schluessel.split("/")[1]) if st else ""
            units = offenes_recht_einheiten(gnr, nr, Path(a.offenes_recht), netz=not a.offline)
            if units is None:
                print(f"offenesrecht.at: {gnr}/{nr} nicht im Cache")
            else:
                ab = abgleich(st, units)
                print(f"offenesrecht.at {gnr}/p{nr}: " + ("Gliederung gleich" if not ab else "; ".join(ab)))
            continue
        if a.json:
            aus.append({**z, "quelle": Path(quelle).name, "stellen": [s.__dict__ for s in st]})
        else:
            for s in st:
                print(f"{s.schluessel}  [{s.bezeichnung}]: {s.text}")
            print()
    if a.json:
        print(json.dumps(aus, ensure_ascii=False, indent=1))
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
