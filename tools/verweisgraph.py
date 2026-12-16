#!/usr/bin/env python3
"""Verweise eines Gesetzes als Kanten eines Graphen, offline aus der Gesamtfassung im Zwischenspeicher (konzepte/verweisgraph.md, V1a).

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/verweisgraph.py ABGB                    # Kanten des ABGB, eine Zeile je Kante
    python3 tools/verweisgraph.py 10008147 --json         # dasselbe maschinenlesbar (Gesetzesnummer statt Kurzname)
    python3 tools/verweisgraph.py LrT_20000123            # Landesgesetz: Code des Landes und Gesetzesnummer wie im Zwischenspeicher
    python3 tools/verweisgraph.py --alle --bericht        # Zählung über alle Gesamtfassungen im Zwischenspeicher
    python3 tools/verweisgraph.py --alle --aus VERZ       # je Gesetz eine Datei VERZ/<Gesetz>.json

**Keine RIS-Abfrage.** Gelesen wird nur, was schon im Zwischenspeicher liegt (`.ris-cache/GF_<Gesetzesnummer>_<Datum>.html`, für
Landesrecht `GF_<Code>_<Gesetzesnummer>_<Datum>.html`; die neueste Datei, gesucht wie in `tools/saetze.py`: eigener Checkout, Haupt-Checkout,
`RIS_CACHE_DIRS`). Fehlt ein Gesetz dort, holt es `tools/verweise.py` (eine Abfrage) oder der Gesamtlauf aus `tools/verweise.py --stand-alle`.

Erkennen und Zerlegen kommen aus `tools/verweise.py` (`verweise_in`, `nach_gesetz`, Index der Bestimmungen); dieses Werkzeug fügt hinzu:

* **Ziele als Stellenschlüssel** (AGENTS.md 3d): Quelle `p12/abs1/z2`, Ziel `10001622/p1295` mit der genaueren Stelle (`abs2/z1`), Bereiche
  („§§ 14 bis 16“) in der Reihenfolge des Zielgesetzes aufgelöst.
* **Andere Gesetze aufgelöst:** Der Name hinter dem Verweis („ABGB“, „des Allgemeinen Sozialversicherungsgesetzes“, „EStG 1988“,
  „der Tiroler Bauordnung 2022“) wird im Namensverzeichnis gesucht (längster Treffer). Quellen des Verzeichnisses: Kurznamen in
  `stand.json`, die Abkürzung im Kopf jeder Gesamtfassung im Zwischenspeicher und die Titel aller geltenden Gesetze in `site/umfang.json`.
  Gibt es einen Namen mehrmals, gilt zuerst das Gesetz desselben Landes (bei Bundesrecht: des Bundes); bleibt es mehrdeutig, ist die
  Kante `unbekannt`. Unionsrecht („der Verordnung (EU) 2016/679“, „DSGVO“) wird als eigene Art `eu` gezählt, nicht weiter aufgelöst.

Kantenarten: `selbst` (Ziel in derselben Bestimmung, etwa „Abs. 2“), `intern` (dasselbe Gesetz, andere Bestimmung), `extern` (anderes
Gesetz, aufgelöst), `eu`, `unbekannt` (anderes Gesetz, Name nicht aufgelöst). Jede Kante trägt `sicher` (ja/nein) mit Grund und den
Wortlaut des Verweises als Beleg. Unsicher ist eine Kante, wenn das Ziel in der geltenden Fassung fehlt, der Verweis mehrdeutig ist
(„Abs. 1 und 2 Z 3“), ein anderes Gesetz in der Nähe steht oder der Name nur ohne Jahreszahl passt.

Der Graph ist eine Darstellung von Textverweisen, keine Rechtsaussage. Nur Standardbibliothek.
"""

from __future__ import annotations

import argparse
import collections
import copy
import glob
import html as htmllib
import json
import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import saetze  # noqa: E402
import verweise as vw  # noqa: E402
from gesamtfassung import LAND_CODES, Bestimmung, Knoten, maskieren, zerlegen  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
FORMAT = 1
ARTEN = ("selbst", "intern", "extern", "eu", "unbekannt")
CODE_LAND = {v: k for k, v in LAND_CODES.items()}
BEREICH_HOECHSTENS = 200       # „§§ 1 bis 999“: längere Bereiche werden nicht aufgelöst (unsicher)

# --- Gesamtfassungen im Zwischenspeicher ------------------------------------------------------------------------------

GF_RE = re.compile(r"GF_(?:(Lr[A-Za-z]+)_)?(\d{8})_(\d{4}-\d{2}-\d{2})\.html$")


def gesetz_id(nr: str, code: str | None) -> str:
    """Kennung eines Gesetzes im Graphen: Bundesrecht die Gesetzesnummer, Landesrecht `<Code>_<Gesetzesnummer>` (die Nummern der
    Länder überschneiden sich, im Bestand von `site/umfang.json` über 2 000-mal)."""
    return f"{code}_{nr}" if code else nr


def gf_dateien(verzeichnisse: list[Path] | None = None) -> dict[str, tuple[Path, str]]:
    """Gesetz-Kennung → (neueste Gesamtfassung, Datum). Das erste Verzeichnis mit einer Datei gewinnt (wie `saetze._gf`)."""
    out: dict[str, tuple[Path, str]] = {}
    for d in (verzeichnisse if verzeichnisse is not None else saetze.cache_verzeichnisse()):
        je: dict[str, list[tuple[str, Path]]] = {}
        for f in glob.glob(str(Path(d) / "GF_*.html")):
            m = GF_RE.search(f)
            if m:
                je.setdefault(gesetz_id(m.group(2), m.group(1)), []).append((m.group(3), Path(f)))
        for gid, liste in je.items():
            if gid not in out:
                datum, pfad = max(liste)
                out[gid] = (pfad, datum)
    return out


TITEL_RE = re.compile(r'title="PDF-Dokument: ([^"]+?), Fassung vom')
KOPF_RE = re.compile(r'<div class="documentContent">\s*<h2 class="onlyScreenreader">\s*(.*?)\s*</h2>', re.S)


def abkuerzung(roh: str) -> str | None:
    """Kurzname des Gesetzes aus dem Kopf der Gesamtfassung („ABGB“, „EStG 1988“, „K-BO 1996“)."""
    m = TITEL_RE.search(roh)
    return htmllib.unescape(m.group(1)).strip() if m else None


def reihenfolge(roh: str) -> list[str]:
    """Kennungen (pid) aller Bestimmungen in der Reihenfolge des RIS, ohne sie zu zerlegen (schnell, für Ziele in anderen Gesetzen)."""
    return [saetze.bez_pid(m.group(1)) for m in KOPF_RE.finditer(roh)]


# --- Namensverzeichnis ---------------------------------------------------------------------------------------------------

ARTIKEL = {"des", "der", "dem", "den", "die", "das"}


def normwort(w: str) -> str:
    """Wort für den Vergleich von Namen: klein, ohne Satzzeichen, lange Wörter ohne Beugungsendung („Allgemeinen“ und „Allgemeines“
    → „allgemein“, „Gesetzbuches“ → „gesetzbuch“, „Tiroler“ → „tirol“). Abkürzungen (bis 4 Zeichen, „ASVG“, „B-VG“) bleiben."""
    w = w.strip(".,;:()[]„“\"'»«").lower().replace("–", "-")
    if len(w) > 4 and not re.search(r"\d", w):
        for e in ("es", "en", "er", "em", "s", "n", "e"):
            if w.endswith(e) and len(w) - len(e) >= 4:
                return w[: -len(e)]
    return w


def normname(name: str) -> tuple[str, ...]:
    toks = [normwort(t) for t in re.findall(r"[^\s/]+", htmllib.unescape(name).replace("\xa0", " "))]
    toks = [t for t in toks if t]
    while toks and toks[0] in ARTIKEL:
        toks = toks[1:]
    return tuple(toks)


class Namen:
    """Namen und Kurznamen von Gesetzen → Kandidaten (Gesetz-Kennung, Kreis). Kreis ist „Bund“ oder der Name des Landes."""

    DOMINANZ = 5      # bei gleichem Namen gewinnt ein Gesetz mit mindestens fünfmal so vielen Dokumenten wie jedes andere (EMRK vor ihren Protokollen)

    def __init__(self):
        self.eintraege: dict[tuple[str, ...], set[tuple[str, str]]] = collections.defaultdict(set)
        self.ohne_jahr: dict[tuple[str, ...], set[tuple[str, str]]] = collections.defaultdict(set)
        self.laengste = 1
        self.titel: dict[str, str] = {}      # Gesetz-Kennung → Name zum Anzeigen
        self.dokumente: dict[str, int] = {}  # Gesetz-Kennung → Zahl der geltenden Dokumente (site/umfang.json)

    def neu(self, name: str, gid: str, kreis: str, anzeige: bool = False):
        for variante in namensformen(name):
            k = normname(variante)
            if not k:
                continue
            self.eintraege[k].add((gid, kreis))
            self.laengste = max(self.laengste, len(k))
            if len(k) > 1 and re.fullmatch(r"\d{4}", k[-1]):      # „EStG 1988“ wird auch als „EStG“ gefunden (dann unsicher)
                self.ohne_jahr[k[:-1]].add((gid, kreis))
        if anzeige or gid not in self.titel:
            self.titel[gid] = name

    def _waehle(self, c: set[tuple[str, str]], kreis: str) -> tuple[str | None, str]:
        gids = {g for g, _ in c}
        if len(gids) > 1:
            eigen = {g for g, kr in c if kr == kreis}
            gids = eigen if eigen else gids
        if len(gids) == 1:
            return next(iter(gids)), ""
        nach_groesse = sorted(gids, key=lambda g: -self.dokumente.get(g, 0))
        erster, zweiter = (self.dokumente.get(g, 0) for g in nach_groesse[:2])
        if erster >= self.DOMINANZ * max(zweiter, 1):
            return nach_groesse[0], "Name mehrdeutig, größtes Gesetz gewählt"
        return None, "mehrdeutig: " + ", ".join(sorted(gids)[:4])

    def suche(self, toks: list[str], kreis: str) -> tuple[str | None, int, str]:
        """Längster Treffer am Anfang von `toks` (schon mit `normwort`). Ergebnis (Gesetz-Kennung oder None, Zahl der Wörter, Grund).
        Grund ist "" (eindeutig), sonst der Grund der Unsicherheit („mehrdeutig: …“, „größtes Gesetz gewählt“)."""
        for n in range(min(self.laengste, len(toks)), 0, -1):
            k = tuple(toks[:n])
            jahr_folgt = n < len(toks) and re.fullmatch(r"\d{4}", toks[n])
            # „EStG“ findet „EStG 1988“, „Aktiengesetz 1965“ findet „Aktiengesetz“ (beides nur, wenn eindeutig); „EStG 1972“ ist nicht „EStG 1988“
            for tabelle in (self.eintraege, self.ohne_jahr):
                c = tabelle.get(k)
                if not c or (jahr_folgt and tabelle is self.ohne_jahr):
                    continue
                gid, warum = self._waehle(c, kreis)
                return gid, n, warum
        return None, 0, ""


ABK_RE = re.compile(r"[A-ZÄÖÜ][\wÄÖÜäöüß.\-]*[A-ZÄÖÜ][\wÄÖÜäöüß.\-]*(?:\s\d{4})?")


def namensformen(titel: str) -> list[str]:
    """Formen eines Titels aus dem RIS: „Raumordnungsgesetz 2022, Tiroler“ → „Tiroler Raumordnungsgesetz 2022“;
    „Tiroler Raumordnungsgesetz 2022 – TROG 2022“ → dazu „Tiroler Raumordnungsgesetz 2022“ und „TROG 2022“ (nur wenn der Teil nach dem
    Strich eine Abkürzung ist; „Umsatzsteuergesetz 1994 – Anhang (Binnenmarkt)“ bleibt ganz)."""
    t = htmllib.unescape(titel).replace("\xa0", " ").strip()
    if m := re.fullmatch(r"(.+?),\s*((?:Tiroler|Wiener|Kärntner|Salzburger|Steiermärkische[rs]?|Steirische[rs]?|Vorarlberger|Burgenländische[rs]?|"
                         r"Niederösterreichische[rs]?|Oberösterreichische[rs]?|NÖ|Oö\.|Stmk\.|Bgld\.|Sbg\.|Ktn\.|Vlbg\.|Wr\.)(?:\s\S+)?)", t):
        t = f"{m.group(2)} {m.group(1)}"
    formen = [t]
    teile = re.split(r"\s+[–-]\s+", t)
    if len(teile) == 2 and ABK_RE.fullmatch(teile[1].strip()):
        formen += [teile[0], teile[1]]
    return formen


def namensverzeichnis(dateien: dict[str, tuple[Path, str]] | None = None, umfang: Path | None = None,
                      stand: Path | None = None) -> Namen:
    """Verzeichnis aus stand.json (Kurznamen), den Köpfen der Gesamtfassungen im Zwischenspeicher und site/umfang.json (Titel)."""
    nm = Namen()
    up = umfang if umfang is not None else ROOT / "site" / "umfang.json"
    if up.exists():
        for g in json.loads(up.read_text(encoding="utf-8")).get("gesetze", []):
            kreis = g.get("kreis", "Bund")
            gid = gesetz_id(g["gesetzesnummer"], LAND_CODES.get(kreis) if kreis != "Bund" else None)
            nm.neu(g["titel"], gid, kreis)
            nm.dokumente[gid] = g.get("dokumente", 0)
    sp = stand if stand is not None else ROOT
    import stand_daten
    try:
        stand_normen = stand_daten.laden(sp).get("normen", [])
    except FileNotFoundError:
        stand_normen = []
    if stand_normen:
        for n in stand_normen:
            if not n.get("gesetzesnummer") or not n.get("kurz"):
                continue
            land = n.get("land")
            nm.neu(n["kurz"], gesetz_id(n["gesetzesnummer"], LAND_CODES.get(land) if land else None), land or "Bund", anzeige=True)
    for gid, (pfad, _) in (dateien or {}).items():
        with pfad.open(encoding="utf-8", errors="replace") as f:
            a = abkuerzung(f.read(200_000))
        if a:
            code = gid.split("_")[0] if "_" in gid else None
            nm.neu(a, gid, CODE_LAND.get(code, "Bund") if code else "Bund", anzeige=True)
    return nm


# --- Unionsrecht ---------------------------------------------------------------------------------------------------------

EU_RE = re.compile(r"^\W{0,3}(?:(?:des|der|dem|den)\s+)?(?:(?:Durchführungs|[Dd]elegierten\s+)?[Vv]erordnung|Richtlinie|Beschlusses?|Beschluss)"
                   r"\s*\((?:EU|EG|EWG|Euratom|EGKS)\)\s*(?:Nr\.\s*)?(\d+/\d+)")
EU_NAMEN = {"dsgvo": "Verordnung (EU) 2016/679", "datenschutz-grundverordnung": "Verordnung (EU) 2016/679",
            "zollkodex": "Zollkodex der Union", "aeuv": "AEUV", "euv": "EUV", "grc": "Charta der Grundrechte"}


def eu_ziel(rest: str) -> str | None:
    m = EU_RE.match(rest)
    if m:
        return ("Richtlinie " if "Richtlinie" in m.group(0) else "Verordnung ") + m.group(1)
    w = normname(rest[:60])
    return EU_NAMEN.get(w[0]) if w else None


# --- Kanten eines Gesetzes ----------------------------------------------------------------------------------------------


def _stelle(pfad: list[Knoten]) -> str:
    return "/".join(f"{k.art}{k.label.lower()}" for k in pfad if k.art in ("abs", "z", "lit") and k.label)


def _feiner(v: vw.Verweis) -> str:
    """Genauere Stelle im Ziel („abs2/z1“), nur wenn sie eindeutig ist (je Ebene genau ein Element, kein Bereich)."""
    teile = []
    for name in ("abs", "z", "lit"):
        liste = getattr(v, name)
        if not liste:
            continue                  # „§ 2 Z 3“: Ziffer ohne Absatz
        if len(liste) != 1 or liste[0][1]:
            break
        teile.append(f"{name}{liste[0][0]}")
    return "/".join(teile)


def _bereich(von: str, bis: str, folge: list[str]) -> list[str] | None:
    """Kennungen von `von` bis `bis` in der Reihenfolge des Gesetzes; None, wenn ein Ende fehlt oder der Bereich zu lang ist."""
    try:
        i, j = folge.index(von), folge.index(bis)
    except ValueError:
        return None
    if j < i or j - i >= BEREICH_HOECHSTENS:
        return None
    return folge[i:j + 1]


def _pids(v: vw.Verweis) -> list[tuple[str, str | None]]:
    """(von, bis) als Kennungen: „§§ 14 bis 16“ → [("p14", "p16")], „Art. 1 § 5“ → [("art1p5", None)], „Art. 7“ → [("art7", None)]."""
    if v.par:
        vor = f"art{v.artikel}" if v.artikel else ""
        return [(f"{vor}p{a}", f"{vor}p{b}" if b else None) for a, b in v.par]
    return [(f"art{a}", f"art{b}" if b else None) for a, b in v.nur_artikel]


def _treffen(pid: str, vorhanden: set[str], folge: list[str]) -> str | None:
    """Die Kennung im Zielgesetz: genau, sonst „§ 5“ als „Art. 1 § 5“, wenn es genau einen solchen gibt."""
    if pid in vorhanden:
        return pid
    if pid.startswith("p"):
        c = [p for p in folge if re.fullmatch(r"art\d+[a-oq-z]*" + re.escape(pid), p)]
        if len(set(c)) == 1:
            return c[0]
    return None


class Ziel:
    """Ein Zielgesetz: Reihenfolge und Menge seiner Kennungen (oder None, wenn es nicht im Zwischenspeicher liegt)."""

    def __init__(self, folge: list[str] | None):
        self.folge = folge or []
        self.vorhanden = set(self.folge)
        self.bekannt = folge is not None


def kanten(roh: str, gid: str, namen: Namen, ziele: "callable | None" = None, kreis: str = "Bund",
           bestimmungen: list[Bestimmung] | None = None) -> tuple[list[dict], collections.Counter]:
    """Alle Verweise eines Gesetzes als Kanten. `ziele(gid)` liefert ein `Ziel` für andere Gesetze (für Bereiche und die Prüfung, ob
    das Ziel existiert); ohne `ziele` bleiben Ziele in anderen Gesetzen ungeprüft. Ergebnis: Kanten und die Zählung nicht
    aufgelöster Namen anderer Gesetze."""
    bs = bestimmungen if bestimmungen is not None else zerlegen(roh)
    pids = [saetze.bez_pid(b.bezeichnung) for b in bs]
    zaehler = collections.Counter(pids)
    eigen = Ziel(pids)
    offen: collections.Counter = collections.Counter()
    out: list[dict] = []
    gesehen: collections.Counter = collections.Counter()
    for b, pid in zip(bs, pids):
        gesehen[pid] += 1
        if pid == "p0" or b.anlage or not b.gesamttext().strip() or vw.entfallen(b.gesamttext()):
            continue
        host = pid if zaehler[pid] == 1 else f"{pid}~{gesehen[pid]}"    # gleich bezeichnet (Übergangsrecht): n-tes Vorkommen
        for knoten, pfad in vw._knoten_mit_pfad(b.wurzel):
            text = maskieren(knoten.text)
            if not text.strip():
                continue
            von = "/".join(x for x in (host, _stelle(pfad)) if x)
            for v in vw.verweise_in(text):
                out += _kanten_eines(v, text, b, host, von, eigen, namen, ziele, kreis, offen, gid)
    return out, offen


def _kanten_eines(v, text, b, host, von, eigen, namen, ziele, kreis, offen, gid) -> list[dict]:
    art, g = vw.nach_gesetz(text, v.gesetz_ende)
    if art == "dasselbe" and re.search(r"Art(?:\.|ikel)?\s+[IVXL]+\s*,?\s*$", text[max(0, v.start - 20):v.start]):
        return []                                                     # „BGBl. Nr. 135/1983, Art. XVII § 3“: Änderungsgesetz, kein Ziel
    beleg = v.text or re.sub(r"\s+", " ", text[v.start:v.ende]).strip()
    feiner = _feiner(v)
    gruende: list[str] = []
    if v.mehrdeutig:
        gruende.append("Verweis mehrdeutig")
    # relativ: „Abs. 2“, „Z 3“ meinen dieselbe Bestimmung, außer sie hängen in einer Aufzählung an einem Paragraphen („§ 268 Abs. 3 und Abs. 4“)
    if v.relativ:
        ref = v.bezug if (v.bezug is not None and vw.luecke_in_aufzaehlung(text[v.bezug.ende:v.start])) else None
        if ref is None:
            return [_kante(von, gid, host, feiner, "selbst", gruende, beleg)]
        quelle = ref
    else:
        quelle = v
    if art == "anderes":
        rest = _ueberspringen(text[v.gesetz_ende:v.gesetz_ende + 240])
        eu = eu_ziel(rest)
        if eu:
            return [{"von": von, "nach": None, "ziel": "/".join([eu] + [p for p, bis in _pids(quelle) if not bis][:1]), "art": "eu",
                     "sicher": True, "grund": "", "beleg": beleg}]
        if _fremde_luecke(text[v.ende:v.gesetz_ende]):
            gruende.append("Gesetz aus der Aufzählung dahinter übernommen")
        toks = [normwort(t) for t in re.findall(r"[^\s/]+", rest)[:16]]
        while toks and toks[0] in ARTIKEL:
            toks = toks[1:]
        ziel_gid, n, grund = namen.suche(toks, kreis)
        if ziel_gid is None:
            offen[g or "?"] += 1
            return [{"von": von, "nach": None, "ziel": g or "?", "art": "unbekannt", "sicher": False,
                     "grund": grund or "Name nicht im Verzeichnis", "beleg": beleg}]
        if grund:
            gruende.append(grund)
        if ziel_gid == gid:          # „§ 5 ABGB“ im ABGB selbst
            return _intern(quelle, b, host, von, gid, feiner, eigen, gruende, beleg)
        return _extern(quelle, von, ziel_gid, feiner, ziele(ziel_gid) if ziele else Ziel(None), gruende, beleg)
    # dasselbe Gesetz; nennt die Umgebung ein anderes Gesetz („folgender Bestimmungen des AVG: § 18 …“), ist es unsicher
    if art == "unklar":
        gruende.append(f"Gesetz unklar ({g})")
    elif g != "dieses Gesetz" and not v.relativ:
        einl = vw.gesetz_in_einleitung(text, quelle.start, [])
        nah = "" if einl else vw.gesetz_unmittelbar_davor(text, quelle.start)
        if einl or nah:
            gruende.append(f"anderes Gesetz in der Nähe ({einl or nah})")
    return _intern(quelle, b, host, von, gid, feiner, eigen, gruende, beleg)


LUECKE_ERLAUBT = {"und", "oder", "sowie", "bzw", "des", "der", "dem", "den", "die", "das", "bis", "Abs", "Absatz", "Absätze", "Ziffer", "Satz",
                  "Sätze", "Halbsatz", "jeweils", "iVm", "Verbindung", "mit"}


def _fremde_luecke(luecke: str) -> bool:
    """Übernimmt ein Verweis das Gesetz eines späteren Verweises über Wörter hinweg, die keine Aufzählung sind? „§ 1208 Z 3, 4 oder 5,
    der Kündigung der Gesellschaft nach § 339 Abs. 1 EO“: ja (§ 1208 ist ABGB); „§ 1 Abs. 1 Z 2 und Abs. 3 KSchG“: nein."""
    ohne = re.sub(r"(?:§§?|Art\.?)\s*\d+[a-z]*", " ", luecke)
    for w in re.findall(r"[A-Za-zÄÖÜäöüß]{3,}", ohne):
        if w not in LUECKE_ERLAUBT and not re.fullmatch(vw._ORD, w.lower()):
            return True
    return False


def _ueberspringen(rest: str) -> str:
    """Füllwörter zwischen Verweis und Gesetzesname weglassen („Abs. 2 Satz 1 Z 3 lit. a der …“, Klammern mit Verweisen)."""
    rest = re.sub(r"^\s*\((?:[^()]*§[^()]*)\)", "", rest)
    rest = re.sub(r"\bsublit\.?\s*[a-z]{1,2}\b", " ", rest)
    toks = re.findall(r"\S+", rest)
    i = 0
    while i < len(toks):
        t = toks[i].strip(",;:()[]„“\"'.").rstrip(".")
        if t == "" or vw.FUELL_RE.match(t):
            i += 1
            continue
        break
    return " ".join(toks[i:])


def _kante(von, nach_gid, pid, feiner, art, gruende, beleg) -> dict:
    ziel = "/".join(x for x in (pid, feiner) if x)
    return {"von": von, "nach": nach_gid, "ziel": ziel, "art": art, "sicher": not gruende, "grund": "; ".join(gruende),
            "beleg": beleg}


def _aufloesen(v: vw.Verweis, z: Ziel) -> list[tuple[str, list[str]]]:
    """(Kennung, eigene Gründe) je Ziel des Verweises; Bereiche in der Reihenfolge des Zielgesetzes."""
    erg = []
    for a, bis in _pids(v):
        if bis:
            if not z.bekannt:
                erg.append((f"{a}-{bis}", ["Bereich in einem Gesetz außerhalb des Zwischenspeichers"]))
                continue
            ta, tb = _treffen(a, z.vorhanden, z.folge), _treffen(bis, z.vorhanden, z.folge)
            liste = _bereich(ta, tb, z.folge) if ta and tb else None
            if liste is None:
                erg.append((f"{a}-{bis}", ["Bereich nicht auflösbar"]))
            else:
                erg += [(p, []) for p in dict.fromkeys(liste)]
            continue
        if not z.bekannt:
            erg.append((a, ["Zielgesetz nicht im Zwischenspeicher"]))
            continue
        t = _treffen(a, z.vorhanden, z.folge)
        erg.append((t, []) if t else (a, ["Ziel fehlt in der geltenden Fassung"]))
    return erg


def _intern(v, b, host, von, gid, feiner, eigen, gruende, beleg) -> list[dict]:
    out = []
    ziele = None
    if b.artikel and v.par and not v.artikel:      # Artikelgesetz: „§ 5“ meint zuerst den Paragraphen desselben Artikels
        im_artikel = copy.copy(v)
        im_artikel.artikel = b.artikel
        ziele = _aufloesen(im_artikel, eigen)
        if any(g2 for _, g2 in ziele):
            ziele = None
    if ziele is None:
        ziele = _aufloesen(v, eigen)
    einzeln = len(ziele) == 1
    for p, eigene in ziele:
        art = "selbst" if p == host.split("~")[0] else "intern"
        out.append(_kante(von, gid, p, feiner if einzeln else "", art, gruende + eigene, beleg))
    return out


def _extern(v, von, ziel_gid, feiner, z: Ziel, gruende, beleg) -> list[dict]:
    if v.relativ:
        return [_kante(von, ziel_gid, "", "", "extern", gruende + ["Absatz ohne Paragraph"], beleg)]
    ziele = _aufloesen(v, z)
    einzeln = len(ziele) == 1
    return [_kante(von, ziel_gid, p, feiner if einzeln else "", "extern", gruende + eigene, beleg) for p, eigene in ziele]


# --- Lauf über den Zwischenspeicher -------------------------------------------------------------------------------------


class Bestand:
    """Gesamtfassungen im Zwischenspeicher mit Namensverzeichnis; Ziele anderer Gesetze werden einmal gelesen und gemerkt."""

    def __init__(self, verzeichnisse: list[Path] | None = None, umfang: Path | None = None, stand: Path | None = None):
        self.dateien = gf_dateien(verzeichnisse)
        self.namen = namensverzeichnis(self.dateien, umfang, stand)
        self._ziele: dict[str, Ziel] = {}

    def ziel(self, gid: str) -> Ziel:
        if gid not in self._ziele:
            d = self.dateien.get(gid)
            self._ziele[gid] = Ziel(reihenfolge(d[0].read_text(encoding="utf-8", errors="replace")) if d else None)
        return self._ziele[gid]

    def finde(self, name: str) -> str | None:
        """Gesetz-Kennung zu Kurzname, Gesetzesnummer oder `<Code>_<Nr>`."""
        if name in self.dateien:
            return name
        gid, n, grund = self.namen.suche(list(normname(name)), "Bund")
        return gid if gid and n == len(normname(name)) and not grund.startswith("mehrdeutig") else None

    def gesetz(self, gid: str) -> dict:
        pfad, datum = self.dateien[gid]
        roh = pfad.read_text(encoding="utf-8", errors="replace")
        code = gid.split("_")[0] if "_" in gid else None
        ks, offen = kanten(roh, gid, self.namen, self.ziel, CODE_LAND.get(code, "Bund") if code else "Bund")
        return {"format": FORMAT, "gesetz": gid, "name": self.namen.titel.get(gid, gid), "fassung": datum,
                "quelle": "RIS, https://www.ris.bka.gv.at, CC BY 4.0 (Gesamtfassung im Zwischenspeicher)",
                "kanten": ks, "unaufgeloest": dict(offen.most_common())}


def zaehlung(ergebnisse: list[dict]) -> dict:
    """Kennzahlen über mehrere Gesetze (für `--bericht` und das Konzept)."""
    arten = collections.Counter()
    sicher = collections.Counter()
    paare: set[tuple[str, str, str]] = set()
    ein: collections.Counter = collections.Counter()
    offen: collections.Counter = collections.Counter()
    for e in ergebnisse:
        for k in e["kanten"]:
            arten[k["art"]] += 1
            sicher[k["art"]] += k["sicher"]
            if k["art"] in ("intern", "extern") and k["sicher"]:
                vp = e["gesetz"] + "/" + k["von"].split("/")[0]
                zp = k["nach"] + "/" + k["ziel"].split("/")[0]
                if vp != zp:
                    paare.add((vp, zp, k["art"]))
        offen.update(e["unaufgeloest"])
    for _, zp, _ in paare:
        ein[zp] += 1
    return {"gesetze": len(ergebnisse), "kanten": dict(arten), "davon_sicher": dict(sicher),
            "paragraphenpaare": len(paare), "paare_extern": sum(1 for p in paare if p[2] == "extern"),
            "meist_zitiert": ein.most_common(25), "unaufgeloest": offen.most_common(40)}


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0], formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("gesetz", nargs="*", help="Kurzname, Gesetzesnummer oder <Code>_<Nr> (Landesrecht)")
    ap.add_argument("--alle", action="store_true", help="alle Gesamtfassungen im Zwischenspeicher")
    ap.add_argument("--json", action="store_true", help="Ergebnis als JSON auf die Standardausgabe")
    ap.add_argument("--bericht", action="store_true", help="nur Kennzahlen (Kantenarten, Anteil sicher, meistzitierte Paragraphen)")
    ap.add_argument("--aus", metavar="VERZ", help="je Gesetz eine Datei VERZ/<Gesetz>.json")
    a = ap.parse_args(argv)
    t0 = time.time()
    bst = Bestand()
    if a.alle:
        gids = sorted(bst.dateien)
    else:
        gids = []
        for name in a.gesetz:
            gid = bst.finde(name)
            if gid is None:
                print(f"„{name}“: keine Gesamtfassung im Zwischenspeicher (holen mit tools/verweise.py)", file=sys.stderr)
                return 2
            gids.append(gid)
    if not gids:
        ap.print_usage(sys.stderr)
        return 2
    ergebnisse = []
    for gid in gids:
        e = bst.gesetz(gid)
        ergebnisse.append(e)
        if a.aus:
            Path(a.aus).mkdir(parents=True, exist_ok=True)
            (Path(a.aus) / f"{gid}.json").write_text(json.dumps(e, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    if a.bericht:
        z = zaehlung(ergebnisse)
        z["sekunden"] = round(time.time() - t0, 1)
        print(json.dumps(z, ensure_ascii=False, indent=1))
    elif a.json:
        print(json.dumps(ergebnisse if len(ergebnisse) > 1 else ergebnisse[0], ensure_ascii=False, indent=1))
    elif not a.aus:
        for e in ergebnisse:
            print(f"# {e['name']} ({e['gesetz']}), Fassung vom {e['fassung']}: {len(e['kanten'])} Kanten")
            for k in e["kanten"]:
                nach = f"{k['nach']}/{k['ziel']}" if k["nach"] else k["ziel"]
                print(f"{k['von']}\t{k['art']}\t{nach}\t{'sicher' if k['sicher'] else 'unsicher: ' + k['grund']}\t{k['beleg']}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
