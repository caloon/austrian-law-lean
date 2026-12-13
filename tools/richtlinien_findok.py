#!/usr/bin/env python3
"""Findok-Adapter (BMF) für tools/richtlinien.py.

Nutzt die JSON-Schnittstelle der BMF-Findok (https://findok.bmf.gv.at/) sparsam,
sequenziell, mit festem User-Agent, 3 Sekunden Pause je Anfrage, Obergrenze je Lauf
(Standard: 40) und Tagescache in `.richtlinien-cache/findok/`.

Quelle: Bundesministerium für Finanzen, Findok (Datensatz auf data.gv.at: CC0 1.0).
Nur Standardbibliothek, keine externen Abhängigkeiten. Keine Rechtsauskunft.
"""

from __future__ import annotations

import datetime
import hashlib
import json
import re
import time
import unicodedata
import urllib.error
import urllib.parse
import urllib.request
from html.parser import HTMLParser
from pathlib import Path

BASE_URL = "https://findok.bmf.gv.at/findok"
API_URL = f"{BASE_URL}/api"
USER_AGENT = "austrian-law-lean/0.1 (+https://github.com/haraldschilly/austrian-law-lean)"

PAUSE_SEKUNDEN = 3.0
MAX_ABFRAGEN = 40
HASH_ART = "rz-text-v1"

ROOT = Path(__file__).resolve().parent.parent
CACHE_DIR = ROOT / ".richtlinien-cache" / "findok"

_ABFRAGEN = 0
_LETZTE_ABFRAGE: float | None = None

_BLOCK_TAGS = frozenset({
    "p", "div", "li", "ul", "ol", "br", "tr", "td", "th", "table",
    "blockquote", "h1", "h2", "h3", "h4", "h5", "h6", "dt", "dd",
    "section", "article", "hr", "pre",
})
_SKIP_TAGS = frozenset({"script", "style", "head"})
_VOID_TAGS = frozenset({
    "area", "base", "br", "col", "embed", "hr", "img", "input",
    "link", "meta", "param", "source", "track", "wbr",
})


def abfragen_anzahl() -> int:
    """Anzahl der tatsächlichen HTTP-Anfragen an die Findok in diesem Lauf."""
    return _ABFRAGEN


def reset_status() -> None:
    """Setzt Abfragezähler und Zeitstempel zurück (für Tests)."""
    global _ABFRAGEN, _LETZTE_ABFRAGE
    _ABFRAGEN = 0
    _LETZTE_ABFRAGE = None


def _http_get(url: str) -> bytes:
    """Einzelner höflicher HTTP-Abruf mit Pause, User-Agent und Obergrenze."""
    global _ABFRAGEN, _LETZTE_ABFRAGE
    if _ABFRAGEN >= MAX_ABFRAGEN:
        raise RuntimeError(
            f"Abfragelimit für Findok erreicht ({MAX_ABFRAGEN} Anfragen je Lauf)."
        )
    if _LETZTE_ABFRAGE is not None and PAUSE_SEKUNDEN > 0:
        warte = PAUSE_SEKUNDEN - (time.monotonic() - _LETZTE_ABFRAGE)
        if warte > 0:
            time.sleep(warte)
    _ABFRAGEN += 1
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": USER_AGENT,
            "Accept": "application/json",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            daten = resp.read()
    finally:
        _LETZTE_ABFRAGE = time.monotonic()
    return daten


def _cache_schluessel_sicher(s: str) -> str:
    return re.sub(r"[^a-zA-Z0-9._-]+", "_", s).strip("_") or "cache"


def _get_json(
    url: str,
    schluessel: str,
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> dict | list:
    """Lädt JSON aus dem Tagescache oder einmalig von der Findok."""
    tag = heute or datetime.date.today().isoformat()
    ziel_dir = cache_dir if cache_dir is not None else CACHE_DIR
    pfad = ziel_dir / f"{_cache_schluessel_sicher(schluessel)}_{tag}.json"
    if pfad.is_file():
        return json.loads(pfad.read_text(encoding="utf-8"))
    roh = _http_get(url)
    daten = json.loads(roh.decode("utf-8"))
    ziel_dir.mkdir(parents=True, exist_ok=True)
    pfad.write_bytes(roh)
    return daten


# --- Hilfsfunktionen für Metadaten und Randzahlen --------------------------------------------


def _datum_zu_iso(text: str | None) -> str | None:
    """Wandelt '21.04.2026', '20260421' oder '2026-04-21' in ISO-Datum um (7999 -> None)."""
    if not text:
        return None
    s = text.strip()
    m = re.match(r"^(\d{2})\.(\d{2})\.(\d{4})$", s)
    if m:
        d, mo, y = m.groups()
        if y == "7999":
            return None
        return f"{y}-{mo}-{d}"
    m = re.match(r"^(\d{4})-(\d{2})-(\d{2})$", s)
    if m:
        return None if m.group(1) == "7999" else s
    m = re.match(r"^(\d{4})(\d{2})(\d{2})$", s)
    if m:
        y, mo, d = m.groups()
        return None if y == "7999" else f"{y}-{mo}-{d}"
    return None


def _inkraft_zu_iso(inkraft_string: str | None) -> str | None:
    """Liest das Startdatum aus 'gültig ab 08.05.2025' oder 'gültig von 08.05.2025 bis …'."""
    if not inkraft_string:
        return None
    m = re.search(r"(\d{2}\.\d{2}\.\d{4})", inkraft_string)
    return _datum_zu_iso(m.group(1)) if m else None


def _findok_nr_fassung(systemdaten: list[str] | None) -> int | None:
    """Liest die Fassungsnummer aus 'Findok-Nr: 19973.24'."""
    for zeile in systemdaten or []:
        m = re.search(r"Findok-Nr:\s*\d+\.(\d+)", str(zeile))
        if m:
            return int(m.group(1))
    return None


def _gz_aus_dokumenttitel(dokument_titel: dict | str | None) -> str | None:
    """Liest die Geschäftszahl aus 'Richtlinie des BMF vom 21.04.2026, 2026-0.265.879'."""
    if isinstance(dokument_titel, dict):
        text = dokument_titel.get("titel") or ""
    else:
        text = str(dokument_titel or "")
    text = re.sub(r"<[^>]+>", "", text)
    text = re.sub(r"\s+", " ", text.replace("\u00a0", " ")).strip()
    m = re.search(r",\s*(?:GZ\s+)?(.+)$", text)
    return m.group(1).strip() if m else None


def _teile_titel(titel: str | None) -> tuple[str, str]:
    """Zerlegt 'EStR 2000, Einkommensteuerrichtlinien 2000 - Inhaltsverzeichnis' in (Kürzel, Titel)."""
    s = re.sub(r"\s+", " ", (titel or "").replace("\u00a0", " ")).strip()
    s = re.sub(r"\s*-\s*Inhaltsverzeichnis$", "", s)
    if ", " in s:
        kurz, lang = s.split(", ", 1)
        return kurz.strip(), lang.strip()
    return s, s


def rz_schluessel(rz: str) -> tuple[int, str]:
    """Sortierschlüssel für Randzahlen (z. B. '6103e' -> (6103, 'e'), '6178aa' < '6178z')."""
    s = rz.strip().lower()
    m = re.match(r"^(\d+)([a-z]*)$", s)
    if not m:
        raise ValueError(f"Ungültige Randzahl: {rz!r}")
    return int(m.group(1)), m.group(2)


def rz_im_bereich(rz: str, randzahlen_text: str) -> tuple[bool, int]:
    """Prüft, ob `rz` im Bereich z. B. '(Rz 6103 - 6103f)' oder '(Rz 6644)' liegt.

    Gibt `(treffer, spanne)` zurück; kleinere `spanne` bedeutet engeren Bereich.
    """
    if not randzahlen_text:
        return False, 10**9
    ziel = rz_schluessel(rz)
    kern = randzahlen_text.strip()
    if kern.startswith("(") and kern.endswith(")"):
        kern = kern[1:-1].strip()
    kern = re.sub(r"^Rz\.?\s*", "", kern, flags=re.I)
    for teil in re.split(r"[,;]", kern):
        teil = teil.strip()
        if not teil:
            continue
        m_span = re.match(r"^(\d+[a-z]*)\s*[-–]\s*(\d+[a-z]*)$", teil, re.I)
        if m_span:
            von = rz_schluessel(m_span.group(1))
            bis = rz_schluessel(m_span.group(2))
            if von <= ziel <= bis:
                return True, max(0, bis[0] - von[0])
            continue
        m_einzel = re.match(r"^(\d+[a-z]*)$", teil, re.I)
        if m_einzel:
            wert = rz_schluessel(m_einzel.group(1))
            if wert == ziel:
                return True, 0
    return False, 10**9


def suche_kapitel_fuer_rz(ueberschriften: list[dict], rz: str) -> dict | None:
    """Sucht im Inhaltsverzeichnis-Baum den spezifischsten Eintrag für `rz`."""
    kandidaten: list[tuple[int, int, int, dict]] = []

    def walk(knoten: list[dict], tiefe: int) -> None:
        for k in knoten:
            treffer, spanne = rz_im_bereich(rz, k.get("randzahlen") or "")
            if treffer and k.get("segmentId"):
                geloescht = 1 if k.get("deleted") else 0
                kandidaten.append((geloescht, -tiefe, spanne, k))
            kinder = k.get("childrenUeberschrifte") or []
            if kinder:
                walk(kinder, tiefe + 1)

    walk(ueberschriften, 0)
    if not kandidaten:
        return None
    kandidaten.sort(key=lambda x: (x[0], x[1], x[2]))
    return kandidaten[0][3]


# --- HTML-Schnitt und Normalisierung (rz-text-v1) ---------------------------------------------


class _FindokTextExtractor(HTMLParser):
    """Entfernt HTML-Tags samt Attributen (auch Linkparameter) und gelöschte Spans."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.teile: list[str] = []
        self._skip_depth = 0

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        t = tag.lower()
        if self._skip_depth > 0:
            if t not in _VOID_TAGS:
                self._skip_depth += 1
            return
        attr_map = {k.lower(): (v or "") for k, v in attrs}
        klassen = set(attr_map.get("class", "").lower().split())
        if t in _SKIP_TAGS or "deleted" in klassen or "randzahl" in klassen:
            if t not in _VOID_TAGS:
                self._skip_depth = 1
            return
        if t in _BLOCK_TAGS:
            self.teile.append(" ")

    def handle_endtag(self, tag: str) -> None:
        t = tag.lower()
        if self._skip_depth > 0:
            if t not in _VOID_TAGS:
                self._skip_depth -= 1
            return
        if t in _BLOCK_TAGS:
            self.teile.append(" ")

    def handle_data(self, data: str) -> None:
        if self._skip_depth == 0:
            self.teile.append(data)


def schneide_randzahl(html_text: str, rz: str) -> str:
    """Schneidet eine einzelne Randzahl ab dem Anker `RZ_<nr>` bis zur nächsten Rz/Überschrift."""
    rz_norm = rz.strip()
    rz_esc = re.escape(rz_norm)
    start_pat = re.compile(
        rf'<a\b[^>]*\b(?:name|id)\s*=\s*["\']RZ_{rz_esc}["\'][^>]*>(?:\s*</a>)?'
        rf'(?:\s*<div\b[^>]*\bclass\s*=\s*["\'][^"\']*\bRandzahl\b[^"\']*["\'][^>]*>.*?</div>)?',
        re.S | re.I,
    )
    m = start_pat.search(html_text)
    if not m:
        fallback_pat = re.compile(
            rf'<div\b[^>]*\brandzahl\s*=\s*["\']{rz_esc}["\'][^>]*>.*?</div>',
            re.S | re.I,
        )
        m = fallback_pat.search(html_text)
    if not m:
        raise LookupError(f"Randzahl RZ_{rz_norm} im Kapitel-HTML nicht gefunden.")
    rest = html_text[m.end():]
    stop = re.search(
        r'<a\b[^>]*\b(?:name|id)\s*=\s*["\']RZ_[^"\']+["\']'
        r'|<div\b[^>]*\bclass\s*=\s*["\'][^"\']*\bRandzahl\b'
        r'|<h[1-6]\b',
        rest,
        re.I,
    )
    return rest[:stop.start()] if stop else rest


def normalisiere(roh: str) -> str:
    """Normalisiert HTML/Roh-Text einer Randzahl nach Schema `rz-text-v1`.

    Schritte:
    1. `<span class="deleted">…</span>` (und alle Elemente mit Klasse `deleted`),
       `<script>`/`<style>`/`<head>`, `<div class="Randzahl">` sowie alle HTML-Tags
       samt Attributen (damit auch Linkparameter wie `gueltig=20230331`) entfernen;
       Entities werden aufgelöst.
    2. Falls bare Linkparameter (`?gueltig=…` / `&gueltig=…`) im Text vorkommen, entfernen.
    3. Unicode NFC; weiches Trennzeichen (`\\u00ad`) entfernen; geschützte Leerzeichen
       (`\\u00a0`) als Leerzeichen; geschützten Bindestrich (`‑`) und Halbgeviertstrich (`–`)
       als `-` vereinheitlichen (wie in `zitate.py`).
    4. Leerraum zu einem einzelnen Leerzeichen zusammenfassen und trimmen.
    """
    parser = _FindokTextExtractor()
    parser.feed(roh)
    parser.close()
    text = "".join(parser.teile)
    text = unicodedata.normalize("NFC", text)
    text = re.sub(r"(?<=[?&])gueltig=\d+&?", "", text)
    text = re.sub(r"[?&]gueltig=\d+", "", text)
    text = (
        text.replace("\u00ad", "")
        .replace("\u00a0", " ")
        .replace("\u2011", "-")
        .replace("\u2013", "-")
    )
    text = re.sub(r"\s+", " ", text).strip()
    return text


def berechne_hash(normalisierter_text: str) -> str:
    """SHA-256 des bereits normalisierten Randzahl-Textes."""
    digest = hashlib.sha256(normalisierter_text.encode("utf-8")).hexdigest()
    return f"sha256:{digest}"


# --- Die vier Adapter-Funktionen nach Konzept Abschnitt 5b -----------------------------------


def verzeichnis(
    materie: str | None = None,
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> list[dict]:
    """Liefert Richtlinien und Fassungsübersicht aus `api/richtlinien/materieGruppe`."""
    url = f"{API_URL}/richtlinien/materieGruppe"
    gruppen = _get_json(url, "materieGruppe", cache_dir=cache_dir, heute=heute)
    ergebnis: list[dict] = []
    filter_norm = materie.strip().lower() if materie else None
    for g in gruppen:
        gid = g.get("id") or ""
        gname = g.get("anzeigeText") or gid
        if filter_norm and filter_norm not in gid.lower() and filter_norm not in gname.lower():
            continue
        for k in g.get("konsehs") or []:
            kurz, lang = _teile_titel(k.get("titel"))
            af = k.get("aktuelleFassung") or {}
            fassungen_liste = [
                {
                    "nr": f.get("fassungsnr"),
                    "gilt_ab": _datum_zu_iso(f.get("inkraftVon")),
                    "gilt_bis": _datum_zu_iso(f.get("inkraftBis")),
                    "dokument_id": f.get("dokumentId"),
                    "aktuell": f.get("dokumentId") == af.get("dokumentId"),
                }
                for f in (k.get("fassungen") or [])
            ]
            ergebnis.append({
                "materie_id": gid,
                "materie": gname,
                "konseh_id": k.get("id"),
                "richtlinie": kurz,
                "titel": lang,
                "gueltig": bool(k.get("gueltig")),
                "aktuelle_fassung": {
                    "nr": af.get("fassungsnr"),
                    "gilt_ab": _datum_zu_iso(af.get("inkraftVon")),
                    "gilt_bis": _datum_zu_iso(af.get("inkraftBis")),
                    "dokument_id": af.get("dokumentId"),
                    "pdf_link": af.get("pdfLink"),
                    "verweis_art": af.get("verweisArtBezeichnung"),
                },
                "anzahl_fassungen": len(fassungen_liste),
                "fassungen": fassungen_liste,
            })
    return ergebnis


def _lade_inhaltsverzeichnis(
    richtlinie: str,
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> dict:
    """Lädt das aktuelle Inhaltsverzeichnis über `abkz` (oder Fallback über `verzeichnis`)."""
    abkz_q = urllib.parse.quote(richtlinie.strip().lower())
    url = f"{API_URL}/volltext/abkz?abkz={abkz_q}"
    schluessel = f"abkz_{richtlinie.strip().lower()}"
    try:
        daten = _get_json(url, schluessel, cache_dir=cache_dir, heute=heute)
        if isinstance(daten, dict) and daten.get("inhaltsdokumentData"):
            return daten
    except urllib.error.HTTPError:
        pass
    # Fallback über Richtlinienverzeichnis -> dokumentId
    gesucht = richtlinie.strip().lower()
    for eintrag in verzeichnis(cache_dir=cache_dir, heute=heute):
        if eintrag["richtlinie"].lower() == gesucht or eintrag["titel"].lower() == gesucht:
            dok_id = eintrag["aktuelle_fassung"].get("dokument_id")
            if dok_id:
                dok_url = f"{API_URL}/volltext?dokumentId={urllib.parse.quote(dok_id)}"
                return _get_json(dok_url, f"dokument_{dok_id}", cache_dir=cache_dir, heute=heute)
    raise LookupError(f"Richtlinie nicht in der Findok gefunden: {richtlinie!r}")


def _fassungen_aus_toc(toc: dict) -> list[dict]:
    uebersicht = (toc.get("fassungenUebersicht") or {}).get("fassungen") or []
    ergebnis = []
    for f in uebersicht:
        idx = f.get("index")
        ergebnis.append({
            "nr": (idx + 1) if isinstance(idx, int) else None,
            "gilt_ab": _datum_zu_iso(f.get("appdatVon") or f.get("datum")),
            "gilt_bis": _datum_zu_iso(f.get("appdatBis")),
            "dokument_id": f.get("dokumentId") or (f.get("link") or {}).get("id"),
            "aktuell": bool(f.get("current")),
        })
    return ergebnis


def fassungen(
    richtlinie: str,
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> list[dict]:
    """Liefert die Fassungen einer Richtlinie mit Gültigkeitszeitraum."""
    toc = _lade_inhaltsverzeichnis(richtlinie, cache_dir=cache_dir, heute=heute)
    return _fassungen_aus_toc(toc)


def _waehle_fassung(fassungen_liste: list[dict], fassung: str) -> dict | None:
    """Wählt eine Fassung nach ISO-Datum ('2025-05-08'), Datum ('08.05.2025') oder Nummer ('23')."""
    s = fassung.strip()
    if s.isdigit() and len(s) <= 4:
        nr = int(s)
        for f in fassungen_liste:
            if f.get("nr") == nr:
                return f
        return None
    ziel = _datum_zu_iso(s)
    if not ziel:
        return None
    for f in fassungen_liste:
        if f.get("gilt_ab") == ziel:
            return f
    # Falls Stichtag zwischen gilt_ab und gilt_bis liegt
    for f in fassungen_liste:
        von = f.get("gilt_ab")
        bis = f.get("gilt_bis")
        if von and von <= ziel and (bis is None or ziel <= bis):
            return f
    return None


def _toc_metadaten(toc: dict, richtlinie_fallback: str) -> tuple[str, str, dict, str | None]:
    """Liest Kürzel, Titel, Fassungs-Metadaten und `konsehId` aus einem Inhaltsverzeichnis."""
    kurz, volltitel = _teile_titel(toc.get("titel"))
    if not kurz:
        kurz = richtlinie_fallback.strip()
    toc_zi = toc.get("zusatzinformationen") or {}
    fassung_nr = _findok_nr_fassung(toc_zi.get("systemdaten"))
    if fassung_nr is None:
        for f in _fassungen_aus_toc(toc):
            if f.get("dokument_id") == toc.get("dokumentId"):
                fassung_nr = f.get("nr")
                break
    fassung = {
        "nr": fassung_nr,
        "gilt_ab": _inkraft_zu_iso(toc.get("inkraftString")),
        "gz": _gz_aus_dokumenttitel(toc.get("dokumentTitel")),
        "in_findok_seit": _datum_zu_iso(toc_zi.get("inFindokVeroeffentlichtAm")),
    }
    return kurz, volltitel, fassung, toc.get("konsehId")


def _baue_ergebnis(
    *,
    kurz: str,
    volltitel: str,
    rz_norm: str,
    kapitel_titel: str,
    fassung: dict,
    kap_gilt_ab: str | None,
    konseh_id: str | None,
    segment_id: str,
    tag: str,
    wortlaut: str,
    hash_wert: str,
) -> dict:
    url_segment = f"{BASE_URL}?segmentId={segment_id}#RZ_{rz_norm}"
    fassung_gilt_ab = fassung.get("gilt_ab")
    fassung_kompakt = fassung_gilt_ab.replace("-", "") if fassung_gilt_ab else None
    url_abkz = (
        f"{BASE_URL}?abkz={urllib.parse.quote(kurz.lower())}"
        + (f"&fassung={fassung_kompakt}" if fassung_kompakt else "")
    )
    return {
        "art": "richtlinie",
        "richtlinie": kurz,
        "titel": volltitel,
        "stelle": {
            "rz": rz_norm,
            "kapitel": kapitel_titel,
        },
        "fassung": dict(fassung),
        "kapitelfassung": {
            "gilt_ab": kap_gilt_ab,
            "korrektur": None,
        },
        "kennung": {
            "konseh": konseh_id,
            "segment": segment_id,
        },
        "url": url_segment,
        "url_fassung": url_abkz,
        "abgerufen": tag,
        "abgerufen_ueber": "json",
        "hash": hash_wert,
        "hash_art": HASH_ART,
        "wortlaut": wortlaut,
        "wortlaut_vollstaendig": True,
        "status": "gilt",
    }


def _ist_fassung_neuer(alt: dict | None, neu: dict | None) -> bool:
    """Prüft, ob `neu` eine neuere Richtlinienfassung ist als `alt`."""
    alt = alt or {}
    neu = neu or {}
    alt_ab = alt.get("gilt_ab")
    neu_ab = neu.get("gilt_ab")
    if isinstance(alt_ab, str) and isinstance(neu_ab, str) and neu_ab > alt_ab:
        return True
    alt_nr = alt.get("nr")
    neu_nr = neu.get("nr")
    if isinstance(alt_nr, int) and isinstance(neu_nr, int) and neu_nr > alt_nr:
        return True
    return False


def hole(
    richtlinie: str,
    rz: str,
    fassung: str | None = None,
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> dict:
    """Holt Wortlaut, Hash und Metadaten einer Randzahl aus der BMF-Findok."""
    rz_norm = rz.strip()
    # Validiert das Randzahl-Format früh, vor jeglichem Netzabruf
    rz_schluessel(rz_norm)
    tag = heute or datetime.date.today().isoformat()

    toc = _lade_inhaltsverzeichnis(richtlinie, cache_dir=cache_dir, heute=tag)
    if fassung:
        fliste = _fassungen_aus_toc(toc)
        treffer = _waehle_fassung(fliste, fassung)
        if not treffer or not treffer.get("dokument_id"):
            raise LookupError(
                f"Fassung {fassung!r} für {richtlinie!r} nicht gefunden."
            )
        if treffer["dokument_id"] != toc.get("dokumentId"):
            dok_id = treffer["dokument_id"]
            dok_url = f"{API_URL}/volltext?dokumentId={urllib.parse.quote(dok_id)}"
            toc = _get_json(dok_url, f"dokument_{dok_id}", cache_dir=cache_dir, heute=tag)

    ueberschriften = (toc.get("inhaltsdokumentData") or {}).get("ueberschriften") or []
    kapitel = suche_kapitel_fuer_rz(ueberschriften, rz_norm)
    if not kapitel:
        raise LookupError(
            f"Randzahl {rz_norm!r} im Inhaltsverzeichnis von {richtlinie!r} nicht gefunden."
        )

    segment_id = kapitel["segmentId"]
    kapitel_titel = re.sub(
        r"\s+", " ", (kapitel.get("linkText") or "").replace("\u00a0", " ")
    ).strip()

    seg_url = f"{API_URL}/volltext?segmentId={urllib.parse.quote(segment_id)}"
    seg = _get_json(seg_url, f"segment_{segment_id}", cache_dir=cache_dir, heute=tag)

    html_inhalt = seg.get("content") or ""
    if not html_inhalt:
        raise RuntimeError(f"Kapitelsegment {segment_id} enthält keinen HTML-Inhalt.")

    roh_rz = schneide_randzahl(html_inhalt, rz_norm)
    wortlaut = normalisiere(roh_rz)
    hash_wert = berechne_hash(wortlaut)

    kurz, volltitel, fassung_meta, toc_konseh = _toc_metadaten(toc, richtlinie)
    kap_gilt_ab = _inkraft_zu_iso(seg.get("inkraftString"))
    konseh_id = toc_konseh or seg.get("konsehId")

    return _baue_ergebnis(
        kurz=kurz,
        volltitel=volltitel,
        rz_norm=rz_norm,
        kapitel_titel=kapitel_titel,
        fassung=fassung_meta,
        kap_gilt_ab=kap_gilt_ab,
        konseh_id=konseh_id,
        segment_id=segment_id,
        tag=tag,
        wortlaut=wortlaut,
        hash_wert=hash_wert,
    )


def pruefe_eintraege(
    eintraege: list[dict],
    *,
    cache_dir: Path | None = None,
    heute: str | None = None,
) -> list[dict]:
    """Prüft Registereinträge gegen die aktuelle Findok-Fassung, gruppiert je Richtlinie und Kapitel.

    Je Richtlinie wird das Inhaltsverzeichnis höchstens einmal abgerufen, je Kapitel-Segment
    (`segmentId`) genau einmal. Gibt Ergebnisse in der Reihenfolge von `eintraege` zurück.
    """
    tag = heute or datetime.date.today().isoformat()
    ergebnisse: list[dict | None] = [None] * len(eintraege)

    nach_rl: dict[str, list[tuple[int, dict]]] = {}
    for idx, eintrag in enumerate(eintraege):
        rl = str(eintrag.get("richtlinie") or "").strip()
        nach_rl.setdefault(rl, []).append((idx, eintrag))

    for rl, gruppe in nach_rl.items():
        if not rl:
            for idx, eintrag in gruppe:
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "unlesbar",
                    "hat_neue_fassung": False,
                    "aktuelle_fassung": None,
                    "neu": None,
                    "fehler": "Feld `richtlinie` fehlt im Registereintrag.",
                }
            continue
        try:
            toc = _lade_inhaltsverzeichnis(rl, cache_dir=cache_dir, heute=tag)
        except RuntimeError as exc:
            if "Abfragelimit" in str(exc):
                raise
            for idx, eintrag in gruppe:
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "unlesbar",
                    "hat_neue_fassung": False,
                    "aktuelle_fassung": None,
                    "neu": None,
                    "fehler": str(exc),
                }
            continue
        except (urllib.error.URLError, LookupError, ValueError, OSError) as exc:
            for idx, eintrag in gruppe:
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "unlesbar",
                    "hat_neue_fassung": False,
                    "aktuelle_fassung": None,
                    "neu": None,
                    "fehler": str(exc),
                }
            continue

        kurz, volltitel, aktuelle_fassung, toc_konseh = _toc_metadaten(toc, rl)
        ueberschriften = (toc.get("inhaltsdokumentData") or {}).get("ueberschriften") or []

        nach_segment: dict[str, list[tuple[int, dict, str, dict, bool]]] = {}
        for idx, eintrag in gruppe:
            rz_raw = (eintrag.get("stelle") or {}).get("rz")
            hat_neue_fassung = _ist_fassung_neuer(eintrag.get("fassung"), aktuelle_fassung)
            if not isinstance(rz_raw, str) or not rz_raw.strip():
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "unlesbar",
                    "hat_neue_fassung": hat_neue_fassung,
                    "aktuelle_fassung": aktuelle_fassung,
                    "neu": None,
                    "fehler": "Randzahl (`stelle.rz`) fehlt im Registereintrag.",
                }
                continue
            rz_norm = rz_raw.strip()
            try:
                rz_schluessel(rz_norm)
            except ValueError as exc:
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "unlesbar",
                    "hat_neue_fassung": hat_neue_fassung,
                    "aktuelle_fassung": aktuelle_fassung,
                    "neu": None,
                    "fehler": str(exc),
                }
                continue

            kapitel = suche_kapitel_fuer_rz(ueberschriften, rz_norm)
            if not kapitel:
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": "entfallen",
                    "hat_neue_fassung": hat_neue_fassung,
                    "aktuelle_fassung": aktuelle_fassung,
                    "neu": None,
                    "fehler": f"Randzahl {rz_norm} im Inhaltsverzeichnis nicht mehr vorhanden.",
                }
                continue

            seg_id = kapitel["segmentId"]
            nach_segment.setdefault(seg_id, []).append((idx, eintrag, rz_norm, kapitel, hat_neue_fassung))

        for seg_id, seg_items in nach_segment.items():
            seg_url = f"{API_URL}/volltext?segmentId={urllib.parse.quote(seg_id)}"
            try:
                seg = _get_json(seg_url, f"segment_{seg_id}", cache_dir=cache_dir, heute=tag)
                html_inhalt = seg.get("content") or ""
                if not html_inhalt:
                    raise RuntimeError(f"Kapitelsegment {seg_id} enthält keinen HTML-Inhalt.")
            except RuntimeError as exc:
                if "Abfragelimit" in str(exc):
                    raise
                for idx, eintrag, _rz, _kap, hat_neue_fassung in seg_items:
                    ergebnisse[idx] = {
                        "eintrag": eintrag,
                        "status": "unlesbar",
                        "hat_neue_fassung": hat_neue_fassung,
                        "aktuelle_fassung": aktuelle_fassung,
                        "neu": None,
                        "fehler": str(exc),
                    }
                continue
            except (urllib.error.URLError, ValueError, OSError) as exc:
                for idx, eintrag, _rz, _kap, hat_neue_fassung in seg_items:
                    ergebnisse[idx] = {
                        "eintrag": eintrag,
                        "status": "unlesbar",
                        "hat_neue_fassung": hat_neue_fassung,
                        "aktuelle_fassung": aktuelle_fassung,
                        "neu": None,
                        "fehler": str(exc),
                    }
                continue

            kap_gilt_ab = _inkraft_zu_iso(seg.get("inkraftString"))
            konseh_id = toc_konseh or seg.get("konsehId")

            for idx, eintrag, rz_norm, kapitel, hat_neue_fassung in seg_items:
                kapitel_titel = re.sub(
                    r"\s+", " ", (kapitel.get("linkText") or "").replace("\u00a0", " ")
                ).strip()
                try:
                    roh_rz = schneide_randzahl(html_inhalt, rz_norm)
                except LookupError:
                    ergebnisse[idx] = {
                        "eintrag": eintrag,
                        "status": "entfallen",
                        "hat_neue_fassung": hat_neue_fassung,
                        "aktuelle_fassung": aktuelle_fassung,
                        "neu": None,
                        "fehler": f"Randzahl RZ_{rz_norm} im Kapitel {seg_id} nicht mehr vorhanden.",
                    }
                    continue

                wortlaut_neu = normalisiere(roh_rz)
                hash_neu = berechne_hash(wortlaut_neu)
                neu_daten = _baue_ergebnis(
                    kurz=kurz,
                    volltitel=volltitel,
                    rz_norm=rz_norm,
                    kapitel_titel=kapitel_titel,
                    fassung=aktuelle_fassung,
                    kap_gilt_ab=kap_gilt_ab,
                    konseh_id=konseh_id,
                    segment_id=seg_id,
                    tag=tag,
                    wortlaut=wortlaut_neu,
                    hash_wert=hash_neu,
                )
                if hash_neu == eintrag.get("hash"):
                    status = "fassung_neuer" if hat_neue_fassung else "gilt"
                else:
                    status = "geaendert"
                ergebnisse[idx] = {
                    "eintrag": eintrag,
                    "status": status,
                    "hat_neue_fassung": hat_neue_fassung,
                    "aktuelle_fassung": aktuelle_fassung,
                    "neu": neu_daten,
                    "fehler": None,
                }

    return [e for e in ergebnisse if e is not None]
