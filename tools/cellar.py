#!/usr/bin/env python3
"""Abruf von EU-Rechtstexten über CELLAR (publications.europa.eu) mit Cache und SHA-256 (Issue #505).

Nur Standardbibliothek (+ `tools/hoeflich.py`, `tools/zwischenspeicher.py`), keine externen
Abhängigkeiten. Inoffiziell, keine Rechtsauskunft.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/cellar.py 32021R0782 --art 19       # Artikel 19 der VO (EU) 2021/782 + SHA-256
    python3 tools/cellar.py 32016R0679 --art 6        # Artikel 6 DSGVO
    python3 tools/cellar.py 32021R0782 --volltext     # gesamter normalisierter Text
    python3 tools/cellar.py 32021R0782 --art 19 --json

Abruf über `https://publications.europa.eu/resource/celex/<CELEX>` mit `Accept: application/xhtml+xml`
(Fallback `text/html` bei HTTP 406) und `Accept-Language` (Standard Deutsch). Roh-HTML wird im
lokalen Zwischenspeicher `.ris-cache/cellar/` abgelegt (nicht im Repo; im Worktree im Haupt-Checkout).
"""

from __future__ import annotations

import argparse
import contextlib
import datetime
import hashlib
import html
import json
import os
import re
import sys
import tempfile
import unicodedata
from html.parser import HTMLParser
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hoeflich  # noqa: E402
import zwischenspeicher  # noqa: E402

CELLAR_BASIS = "https://publications.europa.eu/resource/celex/"
HASH_ART = "eu-text-v1"
# CELEX: Sektor und Jahr (5 Ziffern), Art (1-2 Großbuchstaben), laufende Nummer (4 Ziffern),
# optional Berichtigung `R(01)` bzw. Fassung `(01)`; z. B. 32021R0782, 32003L0088, 62019CJ0311.
CELEX_RE = re.compile(r"^[0-9]{5}[A-Z]{1,2}[0-9]{4}(?:R?\([0-9]{2}\))?$")
SPRACHE_RE = re.compile(r"^[a-z]{2,3}$")
# Ein abgerufener Rechtstext muss ein typisches Strukturwort enthalten, sonst wird er nicht zwischengespeichert:
# Rechtsakte (CELEX-Sektor 1–5, 7–9) ein Artikelwort, Rechtsprechung (Sektor 6, z. B. 62019CJ0311) ein Wort aus dem
# Entscheidungskopf. Getrennt, damit etwa „in order to“ auf einer Fehlerseite nie als Rechtsakt durchgeht.
PLAUSIBEL_RE = re.compile(r"\b(?:Artikel|Article)\b", re.I)
PLAUSIBEL_RECHTSPRECHUNG_RE = re.compile(r"\b(?:Urteil|Beschluss|Gerichtshof|Judgment|Order|Court)\b", re.I)


def plausibel(celex: str, text: str) -> bool:
    """True, wenn `text` nach seinem CELEX-Sektor wie ein Rechtstext aussieht."""
    muster = PLAUSIBEL_RECHTSPRECHUNG_RE if celex.startswith("6") else PLAUSIBEL_RE
    return bool(muster.search(text))
SPRACHE_HEADER = {
    "deu": "de,deu;q=0.9",
    "de": "de,deu;q=0.9",
    "eng": "en,eng;q=0.9",
    "en": "en,eng;q=0.9",
    "fra": "fr,fra;q=0.9",
    "fr": "fr,fra;q=0.9",
}

CACHE_DIR = zwischenspeicher.schreibziel() / "cellar"
_CLIENT = hoeflich.HoeflicherClient(quelle="CELLAR", pause=1.0, max_abfragen=20)

_BLOCK_TAGS = frozenset({
    "p", "div", "tr", "li", "h1", "h2", "h3", "h4", "h5", "h6",
    "br", "hr", "section", "article", "header", "footer", "blockquote", "dt", "dd",
})
_IGNORIERE_TAGS = frozenset({"script", "style", "head", "noscript"})


class _TextExtraktor(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._teile: list[str] = []
        self._ignoriere = 0

    def handle_starttag(self, tag: str, attrs) -> None:
        t = tag.lower()
        if t in _IGNORIERE_TAGS:
            self._ignoriere += 1
        elif self._ignoriere == 0 and t in _BLOCK_TAGS:
            self._teile.append("\n")

    def handle_endtag(self, tag: str) -> None:
        t = tag.lower()
        if t in _IGNORIERE_TAGS:
            self._ignoriere = max(self._ignoriere - 1, 0)
        elif self._ignoriere == 0 and t in _BLOCK_TAGS:
            self._teile.append("\n")

    def handle_data(self, data: str) -> None:
        if self._ignoriere == 0:
            self._teile.append(data)

    def ergebnis(self) -> str:
        return "".join(self._teile)


def validiere_celex(celex: str) -> str:
    wert = celex.strip()
    if not CELEX_RE.match(wert):
        raise ValueError(f"Ungültige CELEX-Nummer: {celex!r}")
    return wert


def validiere_sprache(sprache: str) -> str:
    """Gibt den Sprachcode (klein, 2-3 Buchstaben) zurück; alles andere (auch Pfadzeichen) ist ein ValueError."""
    wert = sprache.strip().lower() or "deu"
    if wert not in SPRACHE_HEADER and not SPRACHE_RE.match(wert):
        raise ValueError(f"Ungültige Sprache: {sprache!r} (erwartet z. B. deu, eng, fra)")
    return wert


def cellar_url(celex: str) -> str:
    return f"{CELLAR_BASIS}{validiere_celex(celex)}"


def normalisiere(roh: str) -> str:
    """Extrahiert aus XHTML/HTML (oder Klartext) einen stabil normalisierten Text (`eu-text-v1`)."""
    if "<" in roh and ">" in roh:
        parser = _TextExtraktor()
        parser.feed(roh)
        parser.close()
        text = parser.ergebnis()
    else:
        text = html.unescape(roh)
    text = unicodedata.normalize("NFC", text)
    text = text.replace("\u00ad", "").replace("\u00a0", " ").replace("\r\n", "\n").replace("\r", "\n")
    zeilen = [re.sub(r"[ \t]+", " ", z).strip() for z in text.split("\n")]
    bereinigt: list[str] = []
    vorher_leer = True
    for z in zeilen:
        if not z:
            if not vorher_leer:
                bereinigt.append("")
                vorher_leer = True
        else:
            bereinigt.append(z)
            vorher_leer = False
    while bereinigt and not bereinigt[-1]:
        bereinigt.pop()
    return "\n".join(bereinigt)


def berechne_hash(text: str) -> str:
    return "sha256:" + hashlib.sha256(text.encode("utf-8")).hexdigest()


def _http_get(url: str, headers: dict[str, str]) -> bytes:
    return _CLIENT.get(url, headers=headers)


def hole_html(
    celex: str,
    *,
    sprache: str = "deu",
    cache_dir: Path | None = None,
    ohne_cache: bool = False,
) -> tuple[str, str, bool]:
    """Lädt XHTML/HTML zu einer CELEX-Nummer (mit lokalem Zwischenspeicher).

    Gibt `(roh_html, url, aus_cache)` zurück. Versucht zuerst `Accept: application/xhtml+xml`
    und fällt bei HTTP 404 oder 406 auf `Accept: text/html` zurück (ältere Rechtsakte liefern kein XHTML).
    """
    norm_celex = validiere_celex(celex)
    url = cellar_url(norm_celex)
    spr = validiere_sprache(sprache)
    lang_header = SPRACHE_HEADER.get(spr, spr)
    basis = cache_dir if cache_dir is not None else CACHE_DIR
    dateiname = f"{re.sub(r'[^A-Za-z0-9._-]', '_', norm_celex)}_{spr}.html"
    ziel = basis / dateiname

    if not ohne_cache:
        if ziel.is_file():
            return ziel.read_text(encoding="utf-8"), url, True
        if cache_dir is None:
            gefunden = zwischenspeicher.finde(f"cellar/{dateiname}")
            if gefunden is not None and gefunden.is_file():
                return gefunden.read_text(encoding="utf-8"), url, True

    try:
        daten = _http_get(
            url,
            {"Accept": "application/xhtml+xml", "Accept-Language": lang_header},
        )
    except hoeflich.AbrufFehler as exc:
        if exc.status not in (404, 406):
            raise
        daten = _http_get(
            url,
            {"Accept": "text/html", "Accept-Language": lang_header},
        )

    try:
        inhalt = daten.decode("utf-8")
    except UnicodeDecodeError as exc:
        raise ValueError(f"Antwort von {url} ist kein gültiges UTF-8 ({exc}); nicht zwischengespeichert") from exc
    if not plausibel(norm_celex, normalisiere(inhalt)):
        raise ValueError(
            f"Antwort von {url} enthält keinen Rechtstext (leer oder ohne typisches Strukturwort); nicht zwischengespeichert"
        )
    _schreibe_atomar(ziel, inhalt)
    return inhalt, url, False


def _schreibe_atomar(ziel: Path, inhalt: str) -> None:
    """Schreibt über eine temporäre Datei im selben Ordner und `os.replace` (nie eine halbe Datei im Cache)."""
    ziel.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp = tempfile.mkstemp(dir=ziel.parent, prefix=ziel.name + ".", suffix=".tmp")
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as f:
            f.write(inhalt)
        os.replace(tmp, ziel)
    except BaseException:
        with contextlib.suppress(OSError):
            os.unlink(tmp)
        raise


_ARTIKEL_KOPF_RE = re.compile(r"^(?:Artikel|Article)\s+([0-9]+[a-zA-Z]*)\b", re.I)
_ENDE_KOPF_RE = re.compile(
    r"^(?:KAPITEL|TITEL|ABSCHNITT|ANHANG|CHAPTER|TITLE|SECTION|ANNEX)\b|"
    r"^(?:Geschehen zu|Done at)\b",
    re.I,
)


def schneide_artikel(text: str, artikel: str) -> str:
    """Extrahiert einen einzelnen Artikel (`Artikel <Nr>` / `Article <Nr>`) aus normalisiertem EU-Text."""
    ziel = artikel.strip().lower()
    zeilen = text.split("\n")
    start: int | None = None
    for i, z in enumerate(zeilen):
        m = _ARTIKEL_KOPF_RE.match(z)
        if m and m.group(1).lower() == ziel:
            start = i
            break
    if start is None:
        raise LookupError(f"Artikel {artikel!r} im Text nicht gefunden.")

    ende = len(zeilen)
    for j in range(start + 1, len(zeilen)):
        z = zeilen[j]
        m = _ARTIKEL_KOPF_RE.match(z)
        if m and m.group(1).lower() != ziel:
            ende = j
            break
        if _ENDE_KOPF_RE.match(z):
            ende = j
            break

    aus = "\n".join(zeilen[start:ende]).strip()
    if not aus:
        raise LookupError(f"Artikel {artikel!r} ist leer.")
    return aus


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="cellar.py",
        description="EU-Rechtstext über CELLAR (publications.europa.eu) abrufen, normalisieren und hashen.",
    )
    parser.add_argument("celex", help="CELEX-Nummer (z. B. 32021R0782, 32016R0679, 32003L0088)")
    parser.add_argument("--art", help="Nur diesen Artikel extrahieren (z. B. 19 oder 19a)")
    parser.add_argument("--sprache", default="deu", help="Sprache für Accept-Language (Standard: deu)")
    parser.add_argument("--volltext", action="store_true", help="Gesamten normalisierten Text ausgeben")
    parser.add_argument("--json", action="store_true", dest="als_json", help="Strukturierte JSON-Ausgabe")
    parser.add_argument("--ohne-cache", action="store_true", help="Zwischenspeicher umgehen und neu abrufen")
    parser.add_argument("--heute", help=argparse.SUPPRESS)
    args = parser.parse_args(argv)

    try:
        roh, url, aus_cache = hole_html(
            args.celex,
            sprache=args.sprache,
            ohne_cache=args.ohne_cache,
        )
    except (ValueError, OSError, hoeflich.AbrufFehler, hoeflich.AbfragelimitFehler) as exc:
        print(f"Fehler: {exc}", file=sys.stderr)
        return 1

    gesamt_text = normalisiere(roh)
    gesamt_hash = berechne_hash(gesamt_text)
    abgerufen = args.heute or datetime.date.today().isoformat()

    artikel_text: str | None = None
    artikel_hash: str | None = None
    if args.art:
        try:
            artikel_text = schneide_artikel(gesamt_text, args.art)
        except LookupError as exc:
            print(f"Fehler: {exc}", file=sys.stderr)
            return 1
        artikel_hash = berechne_hash(artikel_text)

    if args.als_json:
        ausgabe = {
            "celex": validiere_celex(args.celex),
            "sprache": args.sprache,
            "url": url,
            "abgerufen": abgerufen,
            "aus_cache": aus_cache,
            "hash_art": HASH_ART,
            "hash": gesamt_hash,
            "quelle": "Amt für Veröffentlichungen der Europäischen Union, EUR-Lex / CELLAR",
        }
        if args.art:
            ausgabe["artikel"] = args.art
            ausgabe["artikel_hash"] = artikel_hash
            ausgabe["text"] = artikel_text
        elif args.volltext:
            ausgabe["text"] = gesamt_text
        print(json.dumps(ausgabe, ensure_ascii=False, indent=2))
        return 0

    print(f"CELEX:        {validiere_celex(args.celex)} ({args.sprache})")
    print(f"URL:          {url}")
    print(f"Abgerufen:    {abgerufen} ({'Zwischenspeicher' if aus_cache else 'CELLAR'})")
    print(f"Hash ({HASH_ART}): {gesamt_hash}")
    if args.art and artikel_hash and artikel_text is not None:
        print(f"Artikel {args.art}:   {artikel_hash}")
    print("Quelle:       Amt für Veröffentlichungen der Europäischen Union, EUR-Lex / CELLAR")
    print()
    if artikel_text is not None:
        print(artikel_text)
    elif args.volltext:
        print(gesamt_text)
    else:
        vorschau = gesamt_text.split("\n")[:30]
        print("\n".join(vorschau))
        if len(gesamt_text.split("\n")) > 30:
            print("\n… (gekürzt; --volltext oder --art <Nr> für vollständige Ausgabe)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
