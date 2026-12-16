#!/usr/bin/env python3
"""Kleine Vorschriften formal erfassen: Gruppen als Schema, Vorschriften als Instanzen (Pilot, 16. 12. 2026).

Die „Kleinen Vorschriften“ (`site/gesetzesgruppen.json`, `tools/gesetzesgruppen.py`) sind sonst nur Navigation. Hier hat eine
Gruppe ein starres Schema (ein `structure` in `AustrianLawLean/Gruppen/<Name>.lean`), und jede Verordnung oder jedes Gesetz der
Gruppe ist eine Instanz. Dieses Werkzeug holt die Einträge der Gruppe (dieselben Daten wie `gesetzesgruppen.py`: `site/umfang.json`
und die Regel der Gruppe), holt je Eintrag die Dokumente aus dem RIS, zieht die Felder mit klaren Mustern heraus und schreibt
`AustrianLawLean/Gruppen/<Name>Daten.lean`. Was ein Muster nicht sicher trifft, wird `none` (offen) und steht in der Meldung am
Ende; es wird nie geraten.

    python3 tools/gruppen_formal.py                      # beide Gruppen offline aus dem Zwischenspeicher erzeugen und schreiben
    python3 tools/gruppen_formal.py --gruppe akademische-grade
    python3 tools/gruppen_formal.py --holen              # fehlende Texte aus dem RIS holen (höchstens 1 Abruf pro Sekunde)
    python3 tools/gruppen_formal.py --pruefen            # erzeugt im Speicher, vergleicht mit der Datei, Exit 1 bei Abweichung

`--pruefen` arbeitet offline aus dem Zwischenspeicher (`.ris-cache/`, nicht im Repo; `tools/zwischenspeicher.py`). Fehlt dort ein
Dokument, ist die Prüfung nicht möglich (Exit 2) und sagt, welches fehlt.

Quelle der Daten: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0; Bundesrecht konsolidiert, Fassung vom `STICHTAG`
(die Gruppen enthalten nur Vorschriften, die an diesem Tag im RIS stehen), und für die Rechnungsabschlüsse das BGBl authentisch
(Ausgabedatum, Beschlussdatum im Nationalrat). Keine Rechtsauskunft.

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import html
import json
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gesetzesgruppen  # noqa: E402
import ris  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
STICHTAG = "2026-12-16"      # Fassung vom: damit sind die erzeugten Dateien unabhängig vom Tag des Aufrufs
UNTER = "gruppen"            # Unterverzeichnis des Zwischenspeichers für die Abfragen dieses Werkzeugs
KOPF = ("/- erzeugt von tools/gruppen_formal.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes), "
        "CC BY 4.0, Fassung vom 16. 12. 2026. Keine Rechtsauskunft. Siehe README. -/\n")


class NichtImSpeicher(Exception):
    """Ein Dokument fehlt im Zwischenspeicher und `--holen` ist nicht gesetzt."""


# --- Zugriff auf RIS und Zwischenspeicher ---------------------------------------------------------------------------------


class Quelle:
    """Holt Dokumente aus dem Zwischenspeicher, mit `holen=True` bei Bedarf aus dem RIS (die HTTP-Schicht in `tools/hoeflich.py`
    wartet höchstens eine Abfrage pro Sekunde ab). Jedes Dokument wird einmal geholt und bleibt im Zwischenspeicher."""

    def __init__(self, holen: bool) -> None:
        self.holen = holen
        self.fehlt: list[str] = []

    def _datei(self, name: str) -> Path | None:
        return zwischenspeicher.finde(f"{UNTER}/{name}") or None

    def _schreibziel(self, name: str) -> Path:
        p = zwischenspeicher.schreibziel() / UNTER / name
        p.parent.mkdir(parents=True, exist_ok=True)
        return p

    def bestimmungen(self, gesetzesnummer: str) -> list[dict]:
        """Alle Dokumente (Titel `§ 0`, Paragraphen, Artikel) des Gesetzes in der Fassung vom `STICHTAG` (RIS, Bundesrecht
        konsolidiert), als die JSON-Datensätze des RIS."""
        name = f"{gesetzesnummer}_{STICHTAG}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Bestimmungen zu Gesetzesnummer {gesetzesnummer}")
            docs = ris.geltende_bestimmungen(gesetzesnummer, STICHTAG, None)
            self._schreibziel(name).write_text(json.dumps(docs, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def text(self, nor: str) -> str:
        """Der Text eines Dokuments wie bei `tools/zitate.py` (Abschnitte des RIS-HTML, durch Leerzeichen verbunden)."""
        p = zwischenspeicher.finde(f"{nor}.txt")
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Text {nor}")
            teile = ris.abschnitte(f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nor}/{nor}.html")
            p = zwischenspeicher.schreibziel() / f"{nor}.txt"
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(" ".join(teile.values()) or "", encoding="utf-8")
        return p.read_text(encoding="utf-8")

    def norm_fassung(self, gesetzesnummer: str, paragraph: str, datum: str) -> list[dict]:
        """Die Fassungen des Paragraphen `paragraph` des Gesetzes, die am `datum` gelten (RIS, Bundesrecht konsolidiert, `Fassung.FassungVom`;
        auch für Gesetze, die heute nicht mehr gelten). Leer, wenn das RIS am Tag keine Fassung dieses Paragraphen führt."""
        name = f"norm_{gesetzesnummer}_{paragraph}_{datum}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"§ {paragraph} des Gesetzes {gesetzesnummer} am {datum}")
            endpunkt, params = ris.konsolidiert(None)
            _, docs = ris.abfrage(endpunkt, {**params, "Gesetzesnummer": gesetzesnummer, "Abschnitt.Von": paragraph,
                                             "Abschnitt.Bis": paragraph, "Abschnitt.Typ": "Paragraph", "Fassung.FassungVom": datum})
            treffer = [doc_felder(d) for d in docs if doc_felder(d)["gesetzesnummer"] == gesetzesnummer
                       and doc_felder(d)["bezeichnung"] == f"§ {paragraph}"]
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def bgbl_auth(self, nummer: str, jahr: int) -> dict | None:
        """BGBl authentisch, Teil I, Nummer `nummer`/`jahr` (Ausgabedatum, Datum des Nationalratsbeschlusses); nur ab 2004 im RIS."""
        name = f"bgbl-auth_I_{nummer}_{jahr}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. I Nr. {nummer}/{jahr} (BGBl authentisch)")
            _, docs = ris.abfrage("Bundesrecht", {"Applikation": "BgblAuth", "Bgblnummer": f"{nummer}/{jahr}"})
            treffer = [d["Data"]["Metadaten"]["Bundesrecht"] for d in docs
                       if d["Data"]["Metadaten"]["Bundesrecht"].get("BgblAuth", {}).get("Teil") == "Teil1"]
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        treffer = json.loads(p.read_text(encoding="utf-8"))
        return treffer[0]["BgblAuth"] if len(treffer) == 1 else None


# --- Einträge der Gruppe ---------------------------------------------------------------------------------------------------


@dataclass
class Eintrag:
    gesetzesnummer: str
    titel: str          # Kurztitel aus `site/umfang.json` (höchstens 100 Zeichen), nur für Meldungen


def eintraege(gruppe_id: str, root: Path = ROOT) -> list[Eintrag]:
    """Die Einträge der Gruppe, genau wie `tools/gesetzesgruppen.py` sie zuordnet (Regel der Gruppe auf `site/umfang.json`),
    sortiert nach Gesetzesnummer."""
    gruppen = gesetzesgruppen.laden(root)
    g = next(x for x in gruppen if x["id"] == gruppe_id)
    umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    aus = [Eintrag(e["gesetzesnummer"], e["titel"]) for e in umfang if gesetzesgruppen.passt(g["regel"], e)]
    return sorted(aus, key=lambda e: e.gesetzesnummer)


# --- Hilfen für Felder und Lean-Ausgabe --------------------------------------------------------------------------------


def lean_string(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_datum(iso: str | None) -> str:
    """`some ⟨2026, 10, 2⟩` bzw. `none`."""
    if not iso:
        return "none"
    j, m, t = (int(x) for x in iso.split("-"))
    return f"some ⟨{j}, {m}, {t}⟩"


def lean_datum_pflicht(iso: str) -> str:
    j, m, t = (int(x) for x in iso.split("-"))
    return f"⟨{j}, {m}, {t}⟩"


def lean_option_string(s: str | None) -> str:
    return "none" if s is None else f"some {lean_string(s)}"


def lean_option_bool(b: bool | None) -> str:
    return "none" if b is None else f"(some {'true' if b else 'false'})"


def lean_option_nat(n: int | None) -> str:
    return "none" if n is None else f"some {n}"


def kundmachung(organ: str) -> tuple[str, int, int] | None:
    """`BGBl. II Nr. 18/2000` → ('II', 18, 2000); `BGBl. Nr. 211/1995` → ('', 211, 1995); sonst None."""
    m = re.fullmatch(r"BGBl\. (I{1,3} )?Nr\. (\d+)/(\d{4})", organ.strip())
    if not m:
        return None
    return ((m.group(1) or "").strip(), int(m.group(2)), int(m.group(3)))


def doc_felder(d: dict) -> dict:
    """Die für uns wichtigen Metadaten eines RIS-Dokuments (Bundesrecht konsolidiert)."""
    a, k = ris.meta(d)
    return {
        "nor": d["Data"]["Metadaten"]["Technisch"]["ID"],
        "bezeichnung": k.get("ArtikelParagraphAnlage", ""),
        "organ": k.get("Kundmachungsorgan", ""),
        "inkraft": k.get("Inkrafttretensdatum") or None,
        "ausser": k.get("Ausserkrafttretensdatum") or None,
        "kurztitel": a.get("Kurztitel", ""),
        "titel": a.get("Titel", ""),
        "gesetzesnummer": k.get("Gesetzesnummer", ""),
    }


# --- Gruppe 1: Genehmigung des Bundesrechnungsabschlusses -----------------------------------------------------------------

RA_TITEL = re.compile(r"^Genehmigung des Bundesrechnungsabschlusses für das Jahr ((?:19|20)\d{2})$")
RA_ART1 = re.compile(r"Dem vom Rechnungshof dem Nationalrat vorgelegten Bundesrechnungsabschlu(?:ß|ss) für das Jahr "
                     r"((?:19|20)\d{2}) wird die Genehmigung erteilt\.")


@dataclass
class Abschluss:
    jahr: int | None                 # Finanzjahr aus dem Wortlaut von Art. 1 (muss mit dem Kurztitel übereinstimmen)
    teil: str                        # "I" oder "" (BGBl. Nr. vor 1997)
    nr: int
    bgbl_jahr: int
    inkraft: str
    ausgabe: str | None              # Ausgabedatum des BGBl (BGBl authentisch, ab 2004)
    beschluss: str | None            # Beschluss des Nationalrats (BGBl authentisch, ab 2004)
    gesetzesnummer: str
    nor: str                         # Dokument Art. 1 (der Wortlaut der Genehmigung)
    nor_titel: str                   # Dokument § 0 (Titel mit Fundstelle)
    luecken: list[str] = field(default_factory=list)


def abschluss(q: Quelle, e: Eintrag, offen: list[str]) -> Abschluss:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    art1 = [d for d in docs if d["bezeichnung"] == "Art. 1"]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    if len(art1) != 1 or len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein Art. 1 und ein § 0, gefunden {len(art1)} und {len(kopf)}")
    a1, k0 = art1[0], kopf[0]
    jahr_titel = RA_TITEL.match(k0["kurztitel"])
    jahr_text = RA_ART1.search(q.text(a1["nor"]))
    jahr: int | None = None
    if jahr_titel and jahr_text and jahr_titel.group(1) == jahr_text.group(1):
        jahr = int(jahr_text.group(1))
    else:
        offen.append(f"{e.gesetzesnummer}: Finanzjahr nicht sicher (Kurztitel {k0['kurztitel']!r}, Art. 1 trifft "
                     f"{'nicht' if not jahr_text else 'anders'})")
    kd = kundmachung(a1["organ"])
    if kd is None or a1["inkraft"] is None or a1["organ"] != k0["organ"]:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {a1['organ']!r}")
    teil, nr, bjahr = kd
    ausgabe = beschluss = None
    if teil == "I" and bjahr >= 2004:
        b = q.bgbl_auth(str(nr), bjahr)
        if b is None:
            offen.append(f"{e.gesetzesnummer}: BGBl. I Nr. {nr}/{bjahr} nicht eindeutig im BGBl authentisch")
        else:
            ausgabe = b.get("Ausgabedatum") or None
            beschluss = b.get("DatumNationalrat") or None
            if ausgabe is None:
                offen.append(f"{e.gesetzesnummer}: kein Ausgabedatum")
            if beschluss is None:
                offen.append(f"{e.gesetzesnummer}: kein Datum des Nationalratsbeschlusses")
    else:
        offen.append(f"{e.gesetzesnummer}: Ausgabedatum und Beschlussdatum vor 2004 nicht im RIS-Datensatz (BGBl authentisch)")
    return Abschluss(jahr, teil, nr, bjahr, a1["inkraft"], ausgabe, beschluss, e.gesetzesnummer, a1["nor"], k0["nor"])


def rechnungsabschluesse_lean(q: Quelle, offen: list[str]) -> str:
    liste = [abschluss(q, e, offen) for e in eintraege("bundesrechnungsabschluesse")]
    liste.sort(key=lambda a: (a.jahr is None, a.jahr or 0, a.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Rechnungsabschluesse\n\nnamespace AustrianLawLean.Gruppen.Rechnungsabschluesse\n\n",
         f"/-- Alle {len(liste)} Genehmigungen des Bundesrechnungsabschlusses im RIS-Bestand der Gruppe `bundesrechnungsabschluesse`, "
         "nach Finanzjahr geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Abschluss := [\n"]
    for i, a in enumerate(liste):
        teil = {"I": "BglTeil.i", "": "BglTeil.alt"}[a.teil]
        z.append(f"  {{ jahr := {lean_option_nat(a.jahr)}, bgbl := ⟨{teil}, {a.nr}, {a.bgbl_jahr}⟩, "
                 f"inkraft := {lean_datum_pflicht(a.inkraft)},\n"
                 f"    ausgabe := {lean_datum(a.ausgabe)}, beschluss := {lean_datum(a.beschluss)},\n"
                 f"    gesetzesnummer := {lean_string(a.gesetzesnummer)}, nor := {lean_string(a.nor)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Rechnungsabschluesse\n")
    return "".join(z)


# --- Gruppe 2: Akademische Grade -------------------------------------------------------------------------------------

MONATE = {"Jänner": 1, "Januar": 1, "Februar": 2, "März": 3, "April": 4, "Mai": 5, "Juni": 6, "Juli": 7, "August": 8,
          "September": 9, "Oktober": 10, "November": 11, "Dezember": 12}
_MONATE_RE = "|".join(MONATE)

# Gesetze, die der Ingress einer Verordnung als Grundlage nennt: Schreibweise im Text → Kürzel. Was hier fehlt, trifft keine
# Grundlage; steht ein „§“ im Ingress, dem kein Gesetz hier zugeordnet werden kann, ist die Grundlage nicht gelesen (`none`).
GESETZ_NAMEN = [
    (r"Universitäts-Studiengesetz\s*[–-]\s*UniStG|UniStG", "UniStG"),
    (r"DUK-Gesetz", "DUK-G"),
    (r"Universitätsgesetz 2002(?:\s*[–-]\s*UG)?|\bUG\b", "UG"),
    (r"Fachhochschul-Studiengesetz(?:\s*[–-]\s*FHStG)?|FHStG", "FHStG"),
    (r"Hochschul-Qualitätssicherungsgesetz(?:\s*[–-]\s*HS-QSG)?|HS-QSG", "HS-QSG"),
    (r"Privathochschulgesetz|PrivHG", "PrivHG"),
]
_GESETZ_RE = re.compile("|".join(f"(?P<g{i}>{p})" for i, (p, _) in enumerate(GESETZ_NAMEN)))
_PARA_RE = re.compile(r"§§?\s*(?P<p>\d+[a-z]?)(?:\s*Abs\.?\s*(?P<a>\d+))?")
_BGBL_RE = re.compile(r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})")
_INGRESS_RE = re.compile(r"\b(?:Gemäß|Auf Grund|Aufgrund|Auf Grundlage|Nach)\b(?P<t>.*?)\bverordnet\b", re.S)
_FASSUNG_RE = re.compile(r"(?:zuletzt geändert durch das Bundesgesetz|in der Fassung des Bundesgesetzes|idF(?: des Bundesgesetzes)?)\s*"
                         r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})")


@dataclass
class Grundlage:
    gesetz: str                       # Kürzel (UniStG, DUK-G, UG, …)
    paragraph: str                    # „26“, „79a“
    absatz: int | None
    fassung: tuple[str, int, int] | None   # „zuletzt geändert durch BGBl. I Nr. 142/2000“ → ('I', 142, 2000)
    beleg: tuple[str, str | None, bool | None] = ("offen", None, None)
    # Beleg im RIS am Inkrafttretensdatum der Verordnung: ("fassung", NOR des Paragraphen, Absatz im Wortlaut vorhanden), ("keine", None, None)
    # (das RIS führt am Tag keine Fassung dieses Paragraphen) oder ("offen", None, None) (nicht abgefragt: Gesetz nicht in STAMMGESETZE)


def grundlagen_aus_ingress(text: str) -> list[Grundlage] | None:
    """Die Ermächtigungsnormen aus dem Ingress einer Verordnung („Gemäß § 26 Abs. 1 … UniStG, … und § 3 Abs. 4 … DUK-Gesetz …
    wird verordnet“). Die Paragraphen vor einem Gesetzesnamen gehören zu diesem Gesetz; die Fassung („zuletzt geändert durch
    BGBl. …“) steht hinter dem Namen. `None`, wenn kein Ingress gefunden wird oder ein „§“ keinem bekannten Gesetz
    zugeordnet werden kann."""
    m = _INGRESS_RE.search(text)
    if not m:
        return None
    ing = m.group("t")
    zeichen = [(x.start(), "§", (x.group("p"), int(x.group("a")) if x.group("a") else None)) for x in _PARA_RE.finditer(ing)]
    zeichen += [(x.start(), "G", (x.end(), GESETZ_NAMEN[int(x.lastgroup[1:])][1])) for x in _GESETZ_RE.finditer(ing)]
    zeichen.sort(key=lambda z: z[0])
    if not any(z[1] == "§" for z in zeichen):
        return None
    gruppen: list[tuple[int, str, list[tuple[str, int | None]]]] = []   # (Ende des Namens, Kürzel, Stellen)
    offen: list[tuple[str, int | None]] = []
    for _, art, wert in zeichen:
        if art == "§":
            offen.append(wert)
        elif offen:
            gruppen.append((wert[0], wert[1], offen))
            offen = []
    if offen:
        return None
    aus: list[Grundlage] = []
    for i, (ende, kuerzel, stellen) in enumerate(gruppen):
        bis = next((z[0] for z in zeichen if z[1] == "§" and z[0] > ende), len(ing))
        f = _FASSUNG_RE.search(ing, ende, bis)
        fas = (f.group(1) or "", int(f.group(2)), int(f.group(3))) if f else None
        aus += [Grundlage(kuerzel, p_, a_, fas) for p_, a_ in stellen]
    return aus


STAMMGESETZE = {"UniStG": "10010060", "DUK-G": "10009941"}   # Gesetzesnummern im RIS (Universitäts-Studiengesetz, DUK-Gesetz)


def beleg_zu(q: Quelle, g: Grundlage, datum: str) -> tuple[str, str | None, bool | None]:
    """Der Paragraph, den die Verordnung als Grundlage nennt, in der am `datum` (Inkrafttreten) geltenden Fassung des Stammgesetzes."""
    nr = STAMMGESETZE.get(g.gesetz)
    if nr is None:
        return ("offen", None, None)
    treffer = q.norm_fassung(nr, g.paragraph, datum)
    if not treffer:
        return ("keine", None, None)
    if len(treffer) > 1:
        return ("offen", None, None)
    absatz_da = None if g.absatz is None else bool(re.search(rf"\({g.absatz}\)", q.text(treffer[0]["nor"])))
    return ("fassung", treffer[0]["nor"], absatz_da)


_GRAD_RE = re.compile(r"akademische[rn]?\s+Grad\s*„(?P<g>[^“]+)“(?:\s*\((?P<z>[^)]+)\))?(?:,\s*abgekürzt\s*„(?P<k>[^“]+)“)?")
_LEHRGANG_RE = re.compile(r"Universitätslehrgang(?:es|s)?\s*„(?P<l>[^“]+)“")
_INKRAFT_RE = re.compile(r"tritt\s+mit\s+(?P<t>\d{1,2})\.\s*(?P<m>" + _MONATE_RE + r")\s+(?P<j>(?:19|20)\d{2})\s+in\s+Kraft")
_AUSSER_RE = re.compile(r"Verordnung[^.]*?BGBl\. II Nr\. (?P<n>\d+)/(?P<j>\d{4})[^.]*?tritt mit Ablauf des (?P<t>\d{1,2})\.\s*"
                        r"(?P<m>" + _MONATE_RE + r")\s+(?P<y>(?:19|20)\d{2})\s+außer Kraft")


def einrichtung_aus(text_para1: str, titel: str) -> str | None:
    """Die Einrichtung, die den Grad verleiht: aus dem Titel („… der Donau-Universität Krems“) oder dem § 1 („Die oder der
    Vorsitzende des Kollegiums der Donau-Universität Krems hat …“). Nur wenn beide Quellen, soweit sie eine Einrichtung nennen,
    dieselbe nennen."""
    kandidaten = set()
    for t in (text_para1, titel):
        for m in re.finditer(r"(Donau-Universität Krems|Universität für Weiterbildung Krems|Wirtschaftsuniversität Wien|"
                             r"Technische Universität (?:Wien|Graz)|Universität (?:Wien|Graz|Innsbruck|Salzburg|Linz|Klagenfurt)|"
                             r"Medizinische Universität (?:Wien|Graz|Innsbruck)|Montanuniversität Leoben|"
                             r"Universität für Bodenkultur Wien|Veterinärmedizinische Universität Wien|"
                             r"Universität für angewandte Kunst Wien|Universität für Musik und darstellende Kunst (?:Wien|Graz)|"
                             r"Akademie der bildenden Künste Wien|Universität Mozarteum Salzburg|Kunstuniversität Linz|"
                             r"Universität für künstlerische und industrielle Gestaltung Linz)", t):
            kandidaten.add(m.group(1))
    return next(iter(kandidaten)) if len(kandidaten) == 1 else None


@dataclass
class Verordnung:
    bgbl_nr: int
    bgbl_jahr: int
    inkraft: str                       # Inkrafttretensdatum laut RIS (Metadaten von § 0)
    inkraft_text: str | None           # Datum aus dem Wortlaut „tritt mit … in Kraft“
    ausser: str | None                 # Außerkrafttretensdatum laut RIS (keines: am Stichtag in Kraft)
    einrichtung: str | None
    lehrgang: str | None
    grad: str | None
    abkuerzung: str | None
    grundlagen: list[Grundlage] | None
    umfang: tuple[int, str] | None     # Umfang laut § 1 (Zahl, Einheit), falls der Wortlaut ihn nennt
    ersetzt: list[tuple[int, int, str]]  # BGBl. II Nr/Jahr der außer Kraft gesetzten Verordnung und letzter Tag ihrer Geltung (ISO)
    gesetzesnummer: str
    nor: str                           # § 0 (Titel und Ingress)
    nor_grad: str | None               # § 1 (Verleihung)


_UMFANG_RE = re.compile(r"(?P<n>\d+)\s*(?P<e>Semesterstunden|ECTS(?:-Anrechnungspunkte)?|Semester)\b")


def grad_art(grad: str | None, abk: str | None) -> str:
    """Die Art des Grads für die Prüfung (Lean: `GradArt`): `mas_mit_zusatz` („Master of Advanced Studies (Zusatz)“, abgekürzt „MAS“),
    `mas_ohne_zusatz` (der Wortlaut ohne Klammerzusatz oder ohne die Abkürzung „MAS“), `mastergrad` (sonst ein Grad „Master of …“ /
    „Master in …“), `anderer`, `unbekannt` (Grad nicht gelesen)."""
    if grad is None:
        return "unbekannt"
    if re.fullmatch(r"Master of Advanced Studies \([^()]+\)?", grad):   # die schließende Klammer fehlt im Wortlaut von BGBl. II Nr. 186/2003
        return "mas_mit_zusatz" if abk == "MAS" else "mas_ohne_zusatz"
    if grad.startswith("Master of Advanced Studies"):
        return "mas_ohne_zusatz"
    if re.match(r"Master (?:of|in) ", grad):
        return "mastergrad"
    return "anderer"


def _iso(t: int, m: str, j: int) -> str:
    return f"{j:04d}-{MONATE[m]:02d}-{t:02d}"


def verordnung(q: Quelle, e: Eintrag, offen: list[str]) -> Verordnung:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    p1 = [d for d in docs if d["bezeichnung"] == "§ 1"]
    if len(kopf) != 1 or len(p1) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0 und ein § 1")
    k0, a1 = kopf[0], p1[0]
    kd = kundmachung(k0["organ"])
    if kd is None or kd[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
    t0, t1 = q.text(k0["nor"]), q.text(a1["nor"])
    absatz1 = t1[t1.find("§ 1.") + 4:] if "§ 1." in t1 else t1
    nr = e.gesetzesnummer

    grundlagen = grundlagen_aus_ingress(t0)
    if grundlagen is None:
        offen.append(f"{nr}: Rechtsgrundlage nicht gelesen (Ingress)")
    for gl in grundlagen or []:
        gl.beleg = beleg_zu(q, gl, k0["inkraft"])
        if gl.beleg[0] == "offen":
            offen.append(f"{nr}: {gl.gesetz} § {gl.paragraph} am {k0['inkraft']} nicht im RIS belegt")
    g = _GRAD_RE.search(absatz1)
    grad = abk = None
    if g:
        grad = g.group("g") + (f" ({g.group('z')})" if g.group("z") else "")   # „Master of Science“ (Traditional Chinese Medicine)
        abk = g.group("k")
    if grad is None:
        offen.append(f"{nr}: akademischer Grad nicht gelesen (§ 1)")
    elif abk is None:
        offen.append(f"{nr}: Abkürzung des Grads nicht gelesen")
    lg = _LEHRGANG_RE.search(absatz1)
    lehrgang = lg.group("l") if lg else None
    if lehrgang is None:
        offen.append(f"{nr}: Lehrgang nicht gelesen (§ 1)")
    einr = einrichtung_aus(absatz1, k0["titel"] or k0["kurztitel"])
    if einr is None:
        offen.append(f"{nr}: Einrichtung nicht eindeutig gelesen")

    inkraft_text: str | None = None
    ersetzt: list[tuple[int, int, str]] = []
    mehrdeutig = False
    for d in docs:
        if d["bezeichnung"] in ("§ 0", "§ 1"):
            continue
        t = q.text(d["nor"])
        for m in _INKRAFT_RE.finditer(t):
            iso = _iso(int(m.group("t")), m.group("m"), int(m.group("j")))
            mehrdeutig = mehrdeutig or (inkraft_text not in (None, iso))
            inkraft_text = iso
        for m in _AUSSER_RE.finditer(t):
            ersetzt.append((int(m.group("n")), int(m.group("j")), _iso(int(m.group("t")), m.group("m"), int(m.group("y")))))
    if mehrdeutig:
        inkraft_text = None
    if inkraft_text is None:
        offen.append(f"{nr}: Inkrafttreten im Wortlaut nicht (eindeutig) gelesen")
    um = _UMFANG_RE.search(absatz1)
    umfang = (int(um.group("n")), um.group("e")) if um else None
    return Verordnung(kd[1], kd[2], k0["inkraft"], inkraft_text, k0["ausser"], einr, lehrgang, grad, abk, grundlagen, umfang,
                      sorted(set(ersetzt)), nr, k0["nor"], a1["nor"])


def lean_gradart(a: str) -> str:
    return {"mas_mit_zusatz": "masMitZusatz", "mas_ohne_zusatz": "masOhneZusatz", "mastergrad": "mastergrad",
            "anderer": "anderer", "unbekannt": "unbekannt"}[a]


def lean_umfang(u: tuple[int, str] | None) -> str:
    return "none" if u is None else f"some ⟨{u[0]}, Einheit.{ {'Semesterstunden': 'semesterstunden', 'Semester': 'semester'}.get(u[1], 'ects') }⟩"


def lean_grundlage(g: Grundlage) -> str:
    fas = "none" if g.fassung is None else f"some ⟨{ {'I': 'BglTeil.i', 'II': 'BglTeil.ii', '': 'BglTeil.alt'}[g.fassung[0]] }, {g.fassung[1]}, {g.fassung[2]}⟩"
    art, nor, absatz_da = g.beleg
    beleg = {"fassung": f"Beleg.fassung {lean_string(nor or '')} {lean_option_bool(absatz_da)}", "keine": "Beleg.keine",
             "offen": "Beleg.offen"}[art]
    return f"⟨{lean_string(g.gesetz)}, {lean_string(g.paragraph)}, {lean_option_nat(g.absatz)}, {fas}, {beleg}⟩"


def grade_lean(q: Quelle, offen: list[str]) -> str:
    liste = [verordnung(q, e, offen) for e in eintraege("akademische-grade")]
    liste.sort(key=lambda v: (v.bgbl_jahr, v.bgbl_nr))
    z = [KOPF, "import AustrianLawLean.Gruppen.AkademischeGrade\n\nnamespace AustrianLawLean.Gruppen.AkademischeGrade\n\n",
         f"/-- Alle {len(liste)} Verordnungen „Akademischer Grad …“ der Gruppe `akademische-grade` im RIS-Bestand (Bundesrecht konsolidiert, "
         "Fassung vom 16. 12. 2026), nach Fundstelle geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, v in enumerate(liste):
        gl = "none" if v.grundlagen is None else "some [" + ", ".join(lean_grundlage(x) for x in v.grundlagen) + "]"
        er = "[" + ", ".join(f"⟨⟨BglTeil.ii, {n}, {j}⟩, {lean_datum_pflicht(d)}⟩" for n, j, d in v.ersetzt) + "]"
        z.append(f"  {{ bgbl := ⟨BglTeil.ii, {v.bgbl_nr}, {v.bgbl_jahr}⟩, inkraft := {lean_datum_pflicht(v.inkraft)},\n"
                 f"    inkraftText := {lean_datum(v.inkraft_text)}, ausser := {lean_datum(v.ausser)},\n"
                 f"    einrichtung := {lean_option_string(v.einrichtung)}, lehrgang := {lean_option_string(v.lehrgang)},\n"
                 f"    grad := {lean_option_string(v.grad)}, abkuerzung := {lean_option_string(v.abkuerzung)}, "
                 f"gradArt := GradArt.{lean_gradart(grad_art(v.grad, v.abkuerzung))},\n"
                 f"    umfang := {lean_umfang(v.umfang)},\n"
                 f"    grundlagen := {gl},\n"
                 f"    ersetzt := {er},\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"norGrad := {lean_option_string(v.nor_grad)} }}{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.AkademischeGrade\n")
    return "".join(z)


GRUPPEN = {
    "bundesrechnungsabschluesse": ("AustrianLawLean/Gruppen/RechnungsabschluesseDaten.lean", rechnungsabschluesse_lean),
    "akademische-grade": ("AustrianLawLean/Gruppen/AkademischeGradeDaten.lean", grade_lean),
}


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--gruppe", choices=sorted(GRUPPEN), action="append", help="nur diese Gruppe (wiederholbar); sonst alle")
    ap.add_argument("--holen", action="store_true", help="Fehlendes aus dem RIS holen (höchstens 1 Abruf pro Sekunde)")
    ap.add_argument("--pruefen", action="store_true", help="im Speicher erzeugen, mit der Datei vergleichen (Exit 1 bei Abweichung)")
    ap.add_argument("--wurzel", default=str(ROOT), help="Wurzel des Repos (für Tests)")
    a = ap.parse_args(argv)
    wurzel = Path(a.wurzel)
    ausgang = 0
    for gid in a.gruppe or sorted(GRUPPEN):
        datei, erzeuge = GRUPPEN[gid]
        offen: list[str] = []
        q = Quelle(holen=a.holen and not a.pruefen)
        try:
            text = erzeuge(q, offen)
        except NichtImSpeicher as ex:
            print(f"{gid}: nicht im Zwischenspeicher: {ex} (mit --holen abrufen)", file=sys.stderr)
            return 2
        pfad = wurzel / datei
        if a.pruefen:
            if not pfad.exists() or pfad.read_text(encoding="utf-8") != text:
                print(f"{gid}: {datei} weicht von der erzeugten Fassung ab (python3 tools/gruppen_formal.py aufrufen)", file=sys.stderr)
                ausgang = 1
            else:
                print(f"{gid}: {datei} stimmt mit der erzeugten Fassung überein")
        else:
            pfad.parent.mkdir(parents=True, exist_ok=True)
            pfad.write_text(text, encoding="utf-8")
            print(f"{gid}: {datei} geschrieben")
        for o in offen:
            print(f"  offen: {o}")
    return ausgang


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
