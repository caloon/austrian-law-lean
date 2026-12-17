#!/usr/bin/env python3
"""Kleine Vorschriften formal erfassen: Gruppen als Schema, Vorschriften als Instanzen (Pilot, 16. 12. 2026).

Die „Kleinen Vorschriften“ (`site/gesetzesgruppen.json`, `tools/gesetzesgruppen.py`) sind sonst nur Navigation. Hier hat eine
Gruppe ein starres Schema (ein `structure` in `AustrianLawLean/Gruppen/<Name>.lean`), und jede Verordnung oder jedes Gesetz der
Gruppe ist eine Instanz. Dieses Werkzeug holt die Einträge der Gruppe (dieselben Daten wie `gesetzesgruppen.py`: `site/umfang.json`
und die Regel der Gruppe), holt je Eintrag die Dokumente aus dem RIS, zieht die Felder mit klaren Mustern heraus und schreibt
`AustrianLawLean/Gruppen/<Name>Daten.lean`. Was ein Muster nicht sicher trifft, wird `none` (offen) und steht in der Meldung am
Ende; es wird nie geraten.

    python3 tools/gruppen_formal.py                      # alle Gruppen offline aus dem Zwischenspeicher erzeugen und schreiben
    python3 tools/gruppen_formal.py --gruppe akademische-grade
    python3 tools/gruppen_formal.py --holen              # fehlende Texte aus dem RIS holen (höchstens 1 Abruf pro Sekunde)
    python3 tools/gruppen_formal.py --pruefen            # erzeugt im Speicher, vergleicht mit der Datei, Exit 1 bei Abweichung

`--pruefen` arbeitet offline aus dem Zwischenspeicher (`.ris-cache/`, nicht im Repo; `tools/zwischenspeicher.py`). Fehlt dort ein
Dokument, ist die Prüfung nicht möglich (Exit 2) und sagt, welches fehlt.

Quelle der Daten: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0; Bundesrecht konsolidiert, Fassung vom `STICHTAG`
(die Gruppen enthalten nur Vorschriften, die an diesem Tag im RIS stehen), und für die Rechnungsabschlüsse und die Kaufkraftzulagen das
BGBl authentisch (Ausgabedatum, bei Gesetzen das Beschlussdatum im Nationalrat). Für die Scheidemünzen (Verordnungen 1948 bis 1988) sind
es die Stücke des alten BGBl (RIS `BgblPdf`: das PDF mit Textebene, Text von `pdftotext`, im Zwischenspeicher als `bgbl-alt_<jahr>_<nr>.txt`):
der Tag der Ausgabe und die Rechtsgrundlagen der Zeit, die das konsolidierte RIS nicht führt (`MUENZ_BELEGE`, vom Erzeuger gegen den Text
geprüft). Keine Rechtsauskunft.

Nur Standardbibliothek (zum Holen alter Stücke außerdem `pdftotext` von Poppler).
"""
from __future__ import annotations

import argparse
import datetime
import html
import json
import re
import subprocess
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

    def bgbl_auth(self, nummer: str, jahr: int, teil: str = "I") -> dict | None:
        """BGBl authentisch, Teil `teil` ("I" oder "II"), Nummer `nummer`/`jahr` (Ausgabedatum, Datum des Nationalratsbeschlusses bei
        Gesetzen); Teil I nur ab 2004, Teil II (Verordnungen) ab 2004 und, soweit geprüft, auch 2007."""
        rom = {"I": "Teil1", "II": "Teil2"}[teil]
        name = f"bgbl-auth_{teil}_{nummer}_{jahr}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. {teil} Nr. {nummer}/{jahr} (BGBl authentisch)")
            _, docs = ris.abfrage("Bundesrecht", {"Applikation": "BgblAuth", "Bgblnummer": f"{nummer}/{jahr}"})
            treffer = [d["Data"]["Metadaten"]["Bundesrecht"] for d in docs
                       if d["Data"]["Metadaten"]["Bundesrecht"].get("BgblAuth", {}).get("Teil") == rom]
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        treffer = json.loads(p.read_text(encoding="utf-8"))
        return treffer[0]["BgblAuth"] if len(treffer) == 1 else None

    def bgbl_alt(self, nr: int, jahr: int) -> str:
        """Der Text des Stücks des alten Bundesgesetzblatts (BGBl. Nr. `nr`/`jahr`, vor der Teilung 1997), authentisch (RIS, `BgblPdf`:
        das PDF mit Textebene) in der Lesereihenfolge von `pdftotext`. Das PDF umfasst das ganze Stück; im Zwischenspeicher liegt nur der
        Text. Nur das Holen braucht `pdftotext` (Poppler)."""
        name = f"bgbl-alt_{jahr}_{nr}.txt"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. Nr. {nr}/{jahr} (BGBl authentisch, Text des Stücks)")
            pdf = ris.get(f"https://www.ris.bka.gv.at/Dokumente/BgblPdf/{jahr}_{nr}_0/{jahr}_{nr}_0.pdf")
            lauf = subprocess.run(["pdftotext", "-", "-"], input=pdf, capture_output=True, timeout=120)
            if lauf.returncode != 0 or not lauf.stdout.strip():
                raise ValueError(f"BGBl. Nr. {nr}/{jahr}: pdftotext ohne Text (Ausgang {lauf.returncode})")
            p = self._schreibziel(name)
            p.write_text(lauf.stdout.decode("utf-8", "replace"), encoding="utf-8")
        return p.read_text(encoding="utf-8")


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


# --- Gruppe 3: Hundertsätze der Kaufkraftausgleichszulagen ----------------------------------------------------------------

KK_ART1 = re.compile(r"für den Monat (?P<m>" + _MONATE_RE + r") (?P<j>(?:19|20)\d{2})\s+(?:jeweils\s+)?wie folgt festgesetzt\s*:")
KK_TITEL = re.compile(r"[–-]\s*(?P<m>" + _MONATE_RE + r") (?P<j>(?:19|20)\d{2})$")
KK_NACHSPANN = re.compile(r"\s+\d{2}\.\d{2}\.\d{4}\s+\d{8}\s+NOR\d+\s*$")   # „06.11.2026 20013327 NOR40281710“ hinter der Tabelle
KK_GRUNDLAGE = re.compile(r"(?:Auf Grund|Aufgrund|Gemäß)\s+des\s+§\s*(?P<p>\d+[a-z]?)\s+Abs\.\s*(?P<a>\d+(?:\s*(?:,|und)\s*\d+)*)"
                          r"\s+des\s+Gehaltsgesetzes\s+1956")
KK_STRICHE = "–-—"


def kaufkraft_monat(text: str) -> tuple[int, int] | None:
    """Der Monat, für den eine Tabelle die Hundertsätze festsetzt, aus dem Wortlaut („für den Monat November 2026 wie folgt
    festgesetzt“)."""
    a = KK_ART1.search(text)
    return (int(a.group("j")), MONATE[a.group("m")]) if a else None


def kaufkraft_titel_monat(kurztitel: str) -> tuple[int, int] | None:
    """Der Monat am Ende des Kurztitels („… des Bundes – November 2026“)."""
    t = KK_TITEL.search(kurztitel.strip())
    return (int(t.group("j")), MONATE[t.group("m")]) if t else None


def kaufkraft_tabelle(art1: str) -> list[tuple[str, int | str]] | None:
    """Die Tabelle „Dienstort, Hundertsatz“ aus Art. 1: je Dienstort eine Zahl (der Hundertsatz), `"strich"` (im Wortlaut steht ein
    Strich) oder `"ohne"` (im Wortlaut steht gar kein Wert). Gelesen wird Wort für Wort: Namen sind alle Wörter ohne Ziffer, ein
    Wert ist eine Zahl oder ein Strich allein; Punktreihen („……“) trennen nur. `None`, wenn es keine Tabelle gibt (das RIS führt
    sie bei manchen Verordnungen als Bild), ein Wert ohne Namen vor ihm steht oder ein Name eine Ziffer enthält (dann ist die
    Tabelle nicht sicher gelesen)."""
    m = KK_ART1.search(art1)
    if not m:
        return None
    teile = re.sub(r"\.{2,}", " ", KK_NACHSPANN.sub("", art1[m.end():])).split()
    zeilen: list[tuple[str, int | str]] = []
    name: list[str] = []
    for t in teile:
        if t.isdigit() or t in KK_STRICHE:
            if not name:
                return None
            zeilen.append((" ".join(name), int(t) if t.isdigit() else "strich"))
            name = []
        else:
            if any(c.isdigit() for c in t):
                return None
            name.append(t)
    if name:
        zeilen.append((" ".join(name), "ohne"))
    return zeilen or None


def kaufkraft_verschmolzen(tabellen: list[list[tuple[str, int | str]] | None]) -> list[list[str]]:
    """Je Tabelle die Namen, die wohl zwei Dienstorte verschmelzen (nie raten: solche Tabellen gelten als nicht sicher gelesen).

    `kaufkraft_tabelle` liest Wort für Wort: ein Name ohne Wert (oder eine Unterschrift vor der Tabelle) hängt am nächsten Namen
    („Plassnik Abidjan 25“, „London Rio de Janeiro 5“). Das sieht man erst im Vergleich aller Tabellen: Ein Name, der in genau einer Tabelle
    steht und sich an einer Wortgrenze so teilen lässt, dass ein Teil als eigener Name in mindestens zwei Tabellen vorkommt, gilt als
    verschmolzen. Echte Einmal-Orte („Confingnon“, „Mezőberény“) haben keinen solchen Teil und bleiben. Ein Name, der in zwei oder mehr
    Tabellen steht (auch ein Tippfehler wie „Ammam“), wird nie beanstandet. `None`-Tabellen zählen nicht."""
    je_name: dict[str, int] = {}
    for t in tabellen:
        for n in {o for o, _ in (t or [])}:
            je_name[n] = je_name.get(n, 0) + 1
    aus: list[list[str]] = []
    for t in tabellen:
        verdaechtig = []
        for n in dict.fromkeys(o for o, _ in (t or [])):
            w = n.split(" ")
            if je_name[n] == 1 and any(je_name.get(" ".join(w[:i]), 0) >= 2 or je_name.get(" ".join(w[i:]), 0) >= 2
                                       for i in range(1, len(w))):
                verdaechtig.append(n)
        aus.append(verdaechtig)
    return aus


def kaufkraft_namen_pruefen(liste: list["Kaufkraft"], offen: list[str]) -> None:
    """Setzt jede Tabelle (auch Nachträge), die einen verschmolzenen Namen hat (`kaufkraft_verschmolzen`), auf `None` und meldet sie."""
    tabs = [(k, None) for k in liste] + [(k, n) for k in liste for n in k.nachtraege]
    for (k, n), namen in zip(tabs, kaufkraft_verschmolzen([(k if n is None else n).zeilen for k, n in tabs])):
        if not namen:
            continue
        if n is None:
            k.zeilen = None
        else:
            n.zeilen = None
        was = "Tabelle" if n is None else f"Nachtrag für {n.monat}"
        offen.append(f"{k.gesetzesnummer}: {was} nicht sicher gelesen, Name verschmilzt wohl zwei Dienstorte: " + ", ".join(namen))


def kaufkraft_grundlage(kopf: str) -> tuple[str, list[int]] | None:
    """Die Ermächtigung aus dem Ingress („Auf Grund des § 21b Abs. 2 und 3 des Gehaltsgesetzes 1956 …“)."""
    m = KK_GRUNDLAGE.search(kopf)
    if not m:
        return None
    return (m.group("p"), [int(x) for x in re.findall(r"\d+", m.group("a"))])


@dataclass
class Nachtrag:
    """Eine weitere Tabelle derselben Verordnung (ein zweiter Paragraph „… für den Monat Juli 2020 …“, meist für einen früheren Monat)."""
    monat: tuple[int, int] | None
    zeilen: list[tuple[str, int | str]] | None
    nor: str


@dataclass
class Kaufkraft:
    monat: tuple[int, int] | None       # Geltungsmonat (Jahr, Monat) der ersten Tabelle, aus dem Wortlaut
    titel_monat: tuple[int, int] | None  # Monat am Ende des Kurztitels
    teil: str                           # BGBl. II
    nr: int
    bgbl_jahr: int
    ausgabe: str | None                 # Ausgabedatum des BGBl (BGBl authentisch)
    inkraft: str
    zeilen: list[tuple[str, int | str]] | None
    grundlage: tuple[str, list[int]] | None
    nachtraege: list[Nachtrag]
    gesetzesnummer: str
    nor: str                            # erste Tabelle (Art. 1, § 1 oder Anl. 1)
    nor_kopf: str                       # § 0 (Titel und Ingress)


def kaufkraft(q: Quelle, e: Eintrag, offen: list[str]) -> Kaufkraft:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    nr = e.gesetzesnummer
    kd = kundmachung(k0["organ"])
    if kd is None or kd[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{nr}: Fundstelle oder Inkrafttreten nicht lesbar: {k0['organ']!r}")
    # Tabellen: jedes Dokument außer § 0, dessen Text „für den Monat … wie folgt festgesetzt:“ enthält (Art. 1, § 1 und § 2 oder Anl. 1)
    teile = [(d, q.text(d["nor"])) for d in docs if d["bezeichnung"] != "§ 0"]
    teile = [(d, t) for d, t in teile if KK_ART1.search(t)]
    if not teile:
        raise ValueError(f"{nr}: keine Tabelle mit „für den Monat … festgesetzt“ gefunden")
    if any(d["organ"] != k0["organ"] or d["inkraft"] != k0["inkraft"] for d, _ in teile):
        raise ValueError(f"{nr}: Fundstelle oder Inkrafttreten der Teile weicht von § 0 ab")
    (a1, t1), weitere = teile[0], teile[1:]
    t0 = q.text(k0["nor"])
    monat, titel_monat = kaufkraft_monat(t1), kaufkraft_titel_monat(k0["kurztitel"])
    if monat is None:
        offen.append(f"{nr}: Geltungsmonat nicht gelesen")
    if titel_monat is None or titel_monat != monat:
        offen.append(f"{nr}: Monat im Kurztitel ({titel_monat}) weicht vom Wortlaut ({monat}) ab")
    zeilen = kaufkraft_tabelle(t1)
    if zeilen is None:
        offen.append(f"{nr}: Tabelle nicht gelesen (im RIS-Text nicht oder nicht sicher lesbar, etwa als Bild)")
    elif any(w == "ohne" for _, w in zeilen):
        offen.append(f"{nr}: Dienstort ohne Wert im Text: " + ", ".join(o for o, w in zeilen if w == "ohne"))
    nachtraege = [Nachtrag(kaufkraft_monat(t), kaufkraft_tabelle(t), d["nor"]) for d, t in weitere]
    if nachtraege:
        offen.append(f"{nr}: {len(nachtraege)} weitere Tabelle(n) für " + ", ".join(str(n.monat) for n in nachtraege))
    grundlage = kaufkraft_grundlage(t0)
    if grundlage is None:
        offen.append(f"{nr}: Rechtsgrundlage im Ingress nicht gelesen")
    b = q.bgbl_auth(str(kd[1]), kd[2], "II")
    ausgabe = (b.get("Ausgabedatum") or None) if b else None
    if ausgabe is None:
        offen.append(f"{nr}: Ausgabedatum des BGBl. II Nr. {kd[1]}/{kd[2]} nicht im BGBl authentisch")
    return Kaufkraft(monat, titel_monat, kd[0], kd[1], kd[2], ausgabe, k0["inkraft"], zeilen, grundlage, nachtraege, nr, a1["nor"], k0["nor"])


def lean_kaufkraft_satz(w: int | str) -> str:
    return f"Satz.prozent {w}" if isinstance(w, int) else {"strich": "Satz.strich", "ohne": "Satz.ohneWert"}[w]


def lean_monat(m: tuple[int, int] | None) -> str:
    return "none" if m is None else f"some ⟨{m[0]}, {m[1]}⟩"


def lean_zeilen(z: list[tuple[str, int | str]] | None, nummern: dict[str, int]) -> str:
    """Die Tabelle als Lean-Liste; der Dienstort steht als Nummer in `orteNamen` (so vergleicht der Kernel Dienstorte als Zahlen)."""
    return "none" if z is None else "some [" + ", ".join(f"⟨{nummern[o]}, {lean_kaufkraft_satz(w)}⟩" for o, w in z) + "]"


def kaufkraft_lean(q: Quelle, offen: list[str]) -> str:
    liste = [kaufkraft(q, e, offen) for e in eintraege("kaufkraftausgleichszulagen")]
    kaufkraft_namen_pruefen(liste, offen)
    liste.sort(key=lambda k: (k.monat is None, k.monat or (0, 0), k.bgbl_jahr, k.nr))
    namen = sorted({o for k in liste for o, _ in (k.zeilen or []) + [x for n in k.nachtraege for x in (n.zeilen or [])]})
    nummern = {o: i for i, o in enumerate(namen)}
    z = [KOPF, "import AustrianLawLean.Gruppen.Kaufkraftzulagen\n\nnamespace AustrianLawLean.Gruppen.Kaufkraftzulagen\n\n",
         f"/-- Die {len(namen)} Dienstorte, die in den Tabellen vorkommen, wie im RIS-Text geschrieben, alphabetisch (nach Unicode-Wert). "
         "`Zeile.ort` ist die Stelle in dieser Liste. -/\n"
         "def orteNamen : List String := [" + ", ".join(lean_string(o) for o in namen) + "]\n\n",
         "set_option maxRecDepth 100000 in\n",
         f"/-- Alle {len(liste)} Verordnungen „Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen“ der Gruppe "
         "`kaufkraftausgleichszulagen` im RIS-Bestand (Bundesrecht konsolidiert, Fassung vom 16. 12. 2026), nach Geltungsmonat und "
         "Fundstelle geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, k in enumerate(liste):
        gl = "none" if k.grundlage is None else f"some ⟨{lean_string(k.grundlage[0])}, {k.grundlage[1]}⟩"
        nt = "[" + ", ".join(f"⟨{lean_monat(n.monat)}, {lean_zeilen(n.zeilen, nummern)}, {lean_string(n.nor)}⟩" for n in k.nachtraege) + "]"
        z.append(f"  {{ monat := {lean_monat(k.monat)}, titelMonat := {lean_monat(k.titel_monat)}, bgbl := ⟨BglTeil.ii, {k.nr}, {k.bgbl_jahr}⟩,\n"
                 f"    ausgabe := {lean_datum(k.ausgabe)}, inkraft := {lean_datum_pflicht(k.inkraft)},\n"
                 f"    grundlage := {gl},\n"
                 f"    zeilen := {lean_zeilen(k.zeilen, nummern)},\n"
                 f"    nachtraege := {nt},\n"
                 f"    gesetzesnummer := {lean_string(k.gesetzesnummer)}, nor := {lean_string(k.nor)}, norKopf := {lean_string(k.nor_kopf)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Kaufkraftzulagen\n")
    return "".join(z)


# --- Gruppe 4: Ausgabe von Scheidemünzen (Schilling) ----------------------------------------------------------------------

MONATE_ALT = {**MONATE, "Feber": 2}          # die Texte vor 1990 schreiben „Feber“
_MONATE_ALT_RE = "|".join(MONATE_ALT)
_DATUM_ALT = rf"(?P<t>\d{{1,2}})\.\s*(?P<m>{_MONATE_ALT_RE})\s+(?P<j>(?:19|20)\d{{2}})"
MUENZ_TITEL = re.compile(r"^Ausgabe von Scheidemünzen zu (?P<n>\d+)\s+(?P<e>Groschen|Schilling)\s*(?P<r>.*)$", re.S)
MUENZ_TITEL_NENNWERT = re.compile(r"Ausgabe von Scheidemünzen zu (?P<n>\d+)\s+(?P<e>Groschen|Schilling)")
MUENZ_VERORDNET = re.compile(rf"Verordnung des [A-Za-zäöü ]+? vom {_DATUM_ALT} über die Ausgabe")
MUENZ_AUSGABE_AB = re.compile(rf"(?:\b[Aa]b(?: dem)?|\bvom) {_DATUM_ALT}(?: an)?(?P<s>(?:„[^“]*“|[^.„]){{0,250}}?)(?:ausgegeben|auszugeben)")
MUENZ_ANLASS = re.compile(r"(?:Anläßlich|Aus Anlaß|Anlässlich|Aus Anlass)\s+(?P<a>.+?)\s+(?:werden|wird|sind)\b")
MUENZ_ANLASS_NACH = re.compile(r"(?:werden|wird)[^.]*?\bausgegeben\s+anläßlich\s+(?P<a>.+?)\.\s*$")
_DEZ = r"\d+(?:[’'‘,]\d+)?"                  # „1'8“, „1‘5“, „15,36“, „8“
MUENZ_ZAHL = r"(?P<z>\d+(?:[’'‘´`,.]\d+)?)"
MUENZ_BILD_VERWEIS = re.compile(r"sind die Abbildung[^.]{0,60}maßgebend|ergibt sich aus der Anlage")
_METALLE = {"Silber": "silber", "Kupfer": "kupfer", "Nickel": "nickel", "Aluminium": "aluminium", "Zink": "zink",
            "Magnesium": "magnesium"}


def dezimal(z: str) -> tuple[int, int]:
    """„15,36“, „1'8“, „8“ → (Ganzzahl, Nachkomma-Stellen) als Bruch: Zähler und 10-er-Potenz: ('15,36') → (1536, 2)."""
    teile = re.split(r"[’'‘´`,.]", z)
    if len(teile) == 1:
        return (int(teile[0]), 0)
    return (int(teile[0] + teile[1]), len(teile[1]))


def milli(z: str, einheit_faktor: int) -> int | None:
    """Eine Dezimalzahl mal `einheit_faktor` als ganze Zahl; `None`, wenn das Ergebnis nicht ganz ist (nie runden)."""
    zaehler, stellen = dezimal(z)
    prod = zaehler * einheit_faktor
    return prod // 10 ** stellen if prod % 10 ** stellen == 0 else None


def muenze_nennwert(kurztitel: str) -> tuple[int, str | None, bool] | None:
    """(Nennwert in Groschen, Bezeichnung im Kurztitel, mit Einziehung) aus „Ausgabe von Scheidemünzen zu 25 Schilling …“."""
    m = MUENZ_TITEL.match(kurztitel.strip())
    if not m:
        return None
    n = int(m.group("n")) * (100 if m.group("e") == "Schilling" else 1)
    rest = re.sub(r"\s+", " ", m.group("r")).strip()
    bez = rest if rest and not rest.startswith("aus ") else None
    return (n, bez, "Einziehung" in rest)


def muenze_nennwert_im_titel(titel: str) -> int | None:
    m = MUENZ_TITEL_NENNWERT.search(titel)
    return int(m.group("n")) * (100 if m.group("e") == "Schilling" else 1) if m else None


def _iso_alt(m: re.Match) -> str:
    return f"{int(m.group('j')):04d}-{MONATE_ALT[m.group('m')]:02d}-{int(m.group('t')):02d}"


def muenze_verordnet(titel: str) -> str | None:
    """Das Datum der Verordnung aus dem Titel („Verordnung des Bundesministers für Finanzen vom 8. Juni 1971 über die Ausgabe …“)."""
    m = MUENZ_VERORDNET.search(titel)
    return _iso_alt(m) if m else None


def muenze_ausgabe_ab(text: str) -> str | None:
    """Der Tag, ab dem die Münzen ausgegeben werden („werden ab dem 30. Juni 1971 Scheidemünzen … ausgegeben“, „vom 5. April 1948 an …
    ausgegeben“). `None`, wenn kein oder mehr als ein verschiedener Tag so steht."""
    tage = {_iso_alt(m) for m in MUENZ_AUSGABE_AB.finditer(text)}
    return next(iter(tage)) if len(tage) == 1 else None


def muenze_anlass(para1: str) -> str | None:
    """Der Anlass aus § 1 („Anläßlich des 80. Geburtstages … werden ab dem … ausgegeben“), wörtlich; `None`, wo § 1 keinen Anlass so nennt."""
    t = re.sub(r"\s+", " ", para1)
    m = MUENZ_ANLASS.search(t)
    if m:
        return m.group("a").strip(" ,")
    m = MUENZ_ANLASS_NACH.search(t)
    return m.group("a").strip(" ,") if m else None


def muenze_legierung(text: str) -> tuple[list[str], list[tuple[str, int]] | None] | None:
    """(Metalle, Anteile) des Münzwerkstoffs. Die Anteile stehen in Tausendteilen und nur, wo der Wortlaut alle Bestandteile mit Zahlen
    nennt („Legierung von 640 Tausendteilen Silber und 360 Tausendteilen Kupfer“, „75 v. H. Kupfer und 25 v. H. Nickel“) und keinen Kern
    aus einem anderen Werkstoff („mit einem Reinnickelkern“, dann `None`: die Anteile ergäben zwar 1000, der Kern fehlt in ihnen); „aus Zink
    geprägt“ nennt nur das Metall. `None`, wenn nichts davon sicher gelesen ist oder ein Metall nicht bekannt ist."""
    t = re.sub(r"\s+", " ", text)
    namen = "|".join(_METALLE)
    m = re.search(rf"Legierung von (?P<l>(?:\d+ Tausendteilen (?:{namen})(?:,| und)? ?)+)", t)
    if m:
        teile = re.findall(rf"(\d+) Tausendteilen ({namen})", m.group("l"))
        if re.match(r"\s*mit einem [\wäöüß-]*kern\b", t[m.end():], re.I):    # „… mit einem Reinnickelkern“: der Kern ist nicht modelliert
            return ([_METALLE[n] for _, n in teile], None)
        return ([_METALLE[n] for _, n in teile], [(_METALLE[n], int(z)) for z, n in teile])
    m = re.search(rf"Legierung von (?P<l>(?:\d+ v\. ?H\. (?:{namen})(?:,| und)? ?)+)", t)
    if m:
        teile = re.findall(rf"(\d+) v\. ?H\. ({namen})", m.group("l"))
        return ([_METALLE[n] for _, n in teile], [(_METALLE[n], 10 * int(z)) for z, n in teile])
    m = re.search(rf"\baus (?P<n>{namen})(?: mit einem (?P<b>{namen})gehalt von \d+(?:[’'‘´`,.]\d+)? v\. ?H\.)? geprägt", t)
    if m:
        return ([_METALLE[m.group("n")]] + ([_METALLE[m.group("b")]] if m.group("b") else []), None)
    return None


def muenze_masse(text: str) -> dict[str, int | None]:
    """Gewicht (Rauh- oder Stückgewicht) und Feingewicht in Milligramm, Durchmesser in Zehntelmillimetern; `None`, wo kein Wert oder
    mehr als ein verschiedener Wert steht oder die Dezimalzahl nicht in der Einheit ganz ist."""
    t = re.sub(r"\s+", " ", text)

    def einer(muster: str, faktor: int) -> int | None:
        werte = {milli(m.group("z"), faktor) for m in re.finditer(muster, t)}
        return next(iter(werte)) if len(werte) == 1 else None
    z = r"(?P<z>\d+(?:[’'‘´`,.]\d+)?)"
    return {
        "gewicht": einer(rf"(?:Stückgewicht|Rauh(?:g)?ewicht)(?: von)? {z} ?g\b", 1000),
        "feingewicht": einer(rf"(?:Feingewicht|Feingehalt|enthalten somit) {z} ?g Feinsilber", 1000),
        "durchmesser": einer(rf"Durchmesser(?: der Münzen?)?(?: von| vom| hat)? {z} mm", 10),
    }


def muenze_annahme(text: str) -> tuple[int | None, int | None] | None:
    """Die Annahmegrenzen („zum Nennwert in Zahlung zu nehmen“): (bei den Kassen der Gebietskörperschaften, im Privatverkehr), je als
    Gesamtbetrag in Schilling oder `None` für „ohne Begrenzung“. `None` im Ganzen, wo der Wortlaut so nicht liest."""
    t = re.sub(r"\s+", " ", text)
    if re.search(r"Kassen[^.]*? und im Privatverkehr ohne Begrenzung zum Nennwert in Zahlung", t):
        return (None, None)
    m = re.search(r"Kassen[^.]*? bis zu einem Gesamtbetrag von (\d+) S, im Privatverkehr bis zu einem Gesamtbetrag von (\d+) S,? zum Nennwert in Zahlung", t)
    if m:
        return (int(m.group(1)), int(m.group(2)))
    k = re.search(r"Kassen[^.]*? bis zum Betrag von (\d+) S zu ihrem Nennwert in Zahlung", t)
    p = re.search(r"Im Privatverkehr[^.]*? bis zum Gesamtbetrag von (\d+) S zum Nennwert in Zahlung", t)
    if k and p:
        return (int(k.group(1)), int(p.group(1)))
    return None


# Ermächtigung im Ingress („Auf Grund des § 1 des Bundesgesetzes vom 25. Juli 1946, BGBl. Nr. 146, … verordnet“)
MUENZ_ERM = re.compile(r"(?:Auf Grund|Aufgrund)\s+(?:des|der)\s+(?P<s>.{0,500}?)\b(?:verordnet|werden|wird)\b", re.S)
_MUENZ_BGBL = re.compile(r"(?:vom \d{1,2}\. [A-Za-zäÄ]+ (?P<d>\d{4}),?\s*)?(?:B\. ?G\. ?Bl\.|BGBl\.|und)\s*Nr\.\s*(?P<n>\d+)(?:/(?P<j>\d{4}))?")


@dataclass
class Ermaechtigung:
    stamm: tuple[int, int]                  # Nummer und Jahr des BGBl des Stammgesetzes
    paragraphen: list[int]
    fassungen: list[tuple[int, int]]        # „in der Fassung …“ (Nummer, Jahr)


def muenze_ermaechtigung(text: str) -> Ermaechtigung | None:
    """Das Stammgesetz, die Paragraphen und die Fassungen der Ermächtigung aus dem Ingress; `None`, wo er so nicht liest."""
    t = re.sub(r"\s+", " ", text)
    m = MUENZ_ERM.search(t)
    if not m:
        return None
    s = m.group("s")
    kopf, _, schwanz = re.split(r"(in der Fassung|zuletzt geändert)", s, maxsplit=1) if re.search(r"in der Fassung|zuletzt geändert", s) else (s, "", "")
    pm = re.match(r"§§? ?(\d+)(?: und (\d+))?", kopf)
    bm = _MUENZ_BGBL.search(kopf)
    if not pm or not bm:
        return None
    jahr = bm.group("j") or bm.group("d") or (re.findall(r"\b(19\d\d)\b", kopf[:bm.start()]) or [None])[-1]
    if jahr is None:
        return None
    fass = []
    for fm in _MUENZ_BGBL.finditer(schwanz):
        j = fm.group("j") or fm.group("d")
        if j is None:
            return None
        fass.append((int(fm.group("n")), int(j)))
    return Ermaechtigung((int(bm.group("n")), int(jahr)), [int(x) for x in pm.groups() if x], fass)


def muenze_abbildungen(docs: list[dict]) -> list[str]:
    """Die Dokumentnummern der Dokumente des Gesetzes, die ein eingebettetes Bild tragen (`EmbeddedAttachment` mit Endung `.png`)."""
    aus = []
    for d in docs:
        cr = (d["Data"].get("Dokumentliste") or {}).get("ContentReference") or []
        for c in (cr if isinstance(cr, list) else [cr]):
            if c.get("ContentType") == "EmbeddedAttachment" and re.search(r"\.(?:png|jpe?g|gif)$", c.get("Name", ""), re.I):
                aus.append(doc_felder(d)["nor"])
    return aus


MUENZ_AUSGEGEBEN = re.compile(r"Ausgegeben\s*a\s*m\s+(\d{1,2})\.\s*([A-Za-zäÄ]+)\s+(\d{4})")


def _verordnung_im_stueck(text: str, verordnet: str) -> bool:
    """Das Datum der Verordnung („vom 8. Juni 1971“, die Texte vor 1990 schreiben „Feber“) steht im Text des Stücks."""
    j, m, t = (int(x) for x in verordnet.split("-"))
    namen = "|".join(re.escape(n) for n, nr in MONATE_ALT.items() if nr == m)
    return re.search(rf"vom\s+{t}\.\s*(?:{namen})\s+{j}\b", re.sub(r"\s+", " ", text)) is not None


def bgbl_alt_ausgabe(text: str, nr: int, nennwert: int, verordnet: str | None = None, nur_nummer: bool = False) -> str | None:
    """Der Tag der Ausgabe des Stücks (Seite 1: „Ausgegeben am 8. August 1974“), nur wenn das Inhaltsverzeichnis der Seite die Verordnung
    über die Ausgabe von Scheidemünzen mit diesem Nennwert führt, entweder mit der Nummer („4 7 1 . Verordnung: Ausgabe von
    Scheidemünzen zu …“, die Ziffern stehen in der Textebene oft mit Leerzeichen) oder (die zweispaltigen Verzeichnisse mischen Nummer und
    Titel) ohne sie, dann, wenn der Titel mit dem Nennwert in dem Verzeichnis steht und das Datum der Verordnung (`verordnet`) im Text des
    Stücks vorkommt (sonst könnte es eine andere Verordnung gleichen Nennwerts sein; Review K3-2). `nur_nummer`: nur der Treffer mit Nummer
    zählt (für ein Nachbarstück)."""
    kopf = text[:3000]
    m = MUENZ_AUSGEGEBEN.search(kopf)
    if not m or m.group(2) not in MONATE_ALT:
        return None
    zahl, einheit = (nennwert // 100, "Schilling") if nennwert % 100 == 0 else (nennwert, "Groschen")
    titel = rf"Ausgabe von Scheidemünzen zu {zahl} {einheit}\b"
    ziffern = r" ?".join(str(nr))
    mit_nummer = re.search(rf"(?<!\d) ?{ziffern} ?\.\s*Verordnung:\s*{titel}", kopf) is not None
    if not mit_nummer:
        if nur_nummer or not re.search(titel, kopf) or verordnet is None or not _verordnung_im_stueck(text, verordnet):
            return None
    return f"{int(m.group(3)):04d}-{MONATE_ALT[m.group(2)]:02d}-{int(m.group(1)):02d}"


def muenze_ausgabe_des_stuecks(q: Quelle, nr: int, jahr: int, nennwert: int, verordnet: str | None) -> str | None:
    """Der Tag der Ausgabe des Stücks der Verordnung: aus dem Stück unter der Nummer; trägt das PDF unter der Nummer ein anderes Stück (BGBl.
    Nr. 234/1973), aus einem der Nachbarstücke (Nummer ±3 im selben Jahr), dessen Verzeichnis die Verordnung mit Nummer und Titel führt. Ein
    Nachbarstück, das nicht im Zwischenspeicher liegt, gilt als nicht gefunden (ohne `--holen` wird nichts abgerufen)."""
    tag = bgbl_alt_ausgabe(q.bgbl_alt(nr, jahr), nr, nennwert, verordnet)
    if tag is not None:
        return tag
    for abstand in (1, -1, 2, -2, 3, -3):
        n = nr + abstand
        if n < 1:
            continue
        try:
            text = q.bgbl_alt(n, jahr)
        except (NichtImSpeicher, ValueError):
            continue
        tag = bgbl_alt_ausgabe(text, nr, nennwert, nur_nummer=True)
        if tag is not None:
            return tag
    return None


@dataclass
class Muenze:
    gesetzesnummer: str
    nor: str                                  # § 0 (Titel mit Fundstelle)
    nr: int
    bgbl_jahr: int
    ausgabe_bgbl: str | None                  # Ausgabe des Stücks (BGBl authentisch, Seite 1)
    verordnet: str | None                     # „Verordnung … vom 8. Juni 1971“
    nennwert: int                             # in Groschen (Kurztitel)
    nennwert_titel: int | None                # in Groschen (Titel der Verordnung)
    bezeichnung: str | None
    anlass: str | None
    ausgabe_ab: str | None
    metalle: list[str] | None
    anteile: list[tuple[str, int]] | None
    gewicht: int | None                       # mg
    feingewicht: int | None                   # mg
    durchmesser: int | None                   # 0,1 mm
    annahme: tuple[int | None, int | None] | None
    ermaechtigung: Ermaechtigung | None
    inkraft: str
    abbildung: str | None


def muenze(q: Quelle, e: Eintrag, offen: list[str]) -> Muenze:
    docs = q.bestimmungen(e.gesetzesnummer)
    felder = [doc_felder(d) for d in docs]
    kopf = [f for f in felder if f["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    kd = kundmachung(k0["organ"].split(" zuletzt geändert")[0])
    if kd is None or kd[0] != "" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
    _, nr, jahr = kd
    kurz = lambda b: re.sub(r"^Zum Außerkrafttret\w+ vgl\. § 20 Scheidemünzengesetz 1988, BGBL?\. Nr\. \d+/1988\.? ?", "", b, flags=re.I)
    texte = [(f, kurz(q.text(f["nor"]))) for f in felder]
    alles = " ".join(t for _, t in texte)
    rest = " ".join(t for f, t in texte if f["nor"] != k0["nor"])
    para1 = next((t for f, t in texte if f["bezeichnung"] == "§ 1"), None)
    nw = muenze_nennwert(k0["kurztitel"])
    if nw is None:
        raise ValueError(f"{e.gesetzesnummer}: Kurztitel {k0['kurztitel']!r} nicht lesbar")
    leg = muenze_legierung(rest)
    masse = muenze_masse(rest)
    bilder = muenze_abbildungen(docs)
    erm = muenze_ermaechtigung(alles)
    ausgabe_bgbl = muenze_ausgabe_des_stuecks(q, nr, jahr, nw[0], muenze_verordnet(k0["titel"]))
    m = Muenze(
        e.gesetzesnummer, k0["nor"], nr, jahr, ausgabe_bgbl, muenze_verordnet(k0["titel"]), nw[0], muenze_nennwert_im_titel(k0["titel"]),
        nw[1], muenze_anlass(para1.split("§ 1.", 1)[-1]) if para1 else None, muenze_ausgabe_ab(alles),
        leg[0] if leg else None, leg[1] if leg else None, masse["gewicht"], masse["feingewicht"], masse["durchmesser"],
        muenze_annahme(rest), erm, k0["inkraft"], bilder[0] if len(bilder) == 1 else None)
    for feld, wert in (("Ausgabe des BGBl", m.ausgabe_bgbl), ("Verordnungsdatum", m.verordnet), ("Ausgabe ab", m.ausgabe_ab),
                       ("Münzwerkstoff", m.metalle), ("Gewicht", m.gewicht), ("Durchmesser", m.durchmesser), ("Ermächtigung", m.ermaechtigung)):
        if wert is None:
            offen.append(f"{e.gesetzesnummer} (BGBl. Nr. {nr}/{jahr}): {feld} nicht sicher gelesen")
    if len(bilder) != 1:
        offen.append(f"{e.gesetzesnummer} (BGBl. Nr. {nr}/{jahr}): {len(bilder)} eingebettete Bilder")
    return m


# Die Rechtsgrundlagen (Stücke des alten BGBl, authentisch im RIS): Ausgabetag und wörtliche Auszüge, einzeln in der Textebene gefunden
# (die zweispaltigen Seiten mischen die Spalten, darum stehen die Auszüge in Teilstücken; Leerraum zählt beim Vergleich nicht).
# Aus den Teilstücken der benannten Gruppen (`unedel`, `silber`, ...) leitet `muenz_reihen` die Nennwertreihen und Annahmegrenzen ab; die Reihen
# in `Scheidemuenzen.lean` (`rechtsstaende`) müssen damit übereinstimmen (`muenz_rechtsstaende_pruefen`, Review K3-3).


@dataclass
class MuenzBeleg:
    nr: int
    jahr: int
    ausgabe: str                              # Tag der Ausgabe des Stücks (JJJJ-MM-TT)
    aendert: tuple[int, int]                  # das Gesetz (Nummer, Jahr), das das Stück begründet oder ändert
    teile: list[str]                          # alle wörtlichen Teilstücke (so steht der Auszug in `belege`)
    unedel: list[str] | None = None           # Teilstücke mit der vollständigen Nennwertliste für unedle Metalle
    unedel_plus: list[str] | None = None      # Teilstücke, die einen Nennwert in Groschen zur Reihe hinzufügen
    silber: list[str] | None = None           # Teilstücke mit der vollständigen Nennwertliste für Silbermünzen
    kassen: list[str] | None = None           # Teilstücke: Annahme bei den Kassen (Gesamtbeträge je Stufe, „übrigen Werte ohne Begrenzung“)
    privat: list[str] | None = None           # Teilstücke: Annahme im Privatverkehr (Stufen und „höheren/übrigen Werte“)
    silber_annahme: list[str] | None = None   # Teilstücke: Silbermünzen „im Privatverkehr ohne Begrenzung“ zu nehmen


MUENZ_BELEGE: list[MuenzBeleg] = [
    MuenzBeleg(146, 1946, "1946-09-10", (146, 1946), [
        "Metallen (Nickel, Kupfer, Aluminium, Zink", "Legierungen solcher Metalle)",
        "Die Münzen können auf 1, 2, 5, 10,", "50 Groschen, 1, 2 und 5 Schilling lauten.",
        "Bei allen Kassen des Bundes und der", "1 bis 5 g bis zum Gesamtbetrag von 2 S,", "Scheidemünzen zu 10 g bis zum Gesamtbetrag",
        "von 20 S, Scheidemünzen zu 50 g und 1 S bis", "zum Gesamtbetrag von 50 S, die übrigen Werte", "ohne Begrenzung zum Nennwert in Zahlung zu",
        "Im Privatverkehr sind Scheidemünzen im", "Nennwert von 1 bis 5 g bis zum Gesamtbetrag",
        "von 1 S, Scheidemünzen zu 10 g bis zum Gesamtbetrag von 10 S, Scheidemünzen zu 50 g und 1 S",
        "bis zum Gesamtbetrag von 25 S, die höheren", "Werte bis zum Gesamtbetrag von 100 S zum"],
        unedel=["Die Münzen können auf 1, 2, 5, 10,", "50 Groschen, 1, 2 und 5 Schilling lauten."],
        kassen=["1 bis 5 g bis zum Gesamtbetrag von 2 S,", "Scheidemünzen zu 10 g bis zum Gesamtbetrag",
                "von 20 S, Scheidemünzen zu 50 g und 1 S bis", "zum Gesamtbetrag von 50 S, die übrigen Werte",
                "ohne Begrenzung zum Nennwert in Zahlung zu"],
        privat=["Nennwert von 1 bis 5 g bis zum Gesamtbetrag",
                "von 1 S, Scheidemünzen zu 10 g bis zum Gesamtbetrag von 10 S, Scheidemünzen zu 50 g und 1 S",
                "bis zum Gesamtbetrag von 25 S, die höheren", "Werte bis zum Gesamtbetrag von 100 S zum"]),
    MuenzBeleg(115, 1950, "1950-06-24", (146, 1946), [
        "des Scheidemünzengesetzes vom 25. Juli 1946, BGBl. Nr. 146, Münzen zu 20 Groschen auszuprägen und in den Verkehr zu setzen"],
        unedel_plus=["des Scheidemünzengesetzes vom 25. Juli 1946, BGBl. Nr. 146, Münzen zu 20 Groschen auszuprägen und in den Verkehr zu setzen"]),
    MuenzBeleg(64, 1953, "1953-06-26", (64, 1953), [
        "Metallen (Nickel, Kupfer, Aluminium, Zink", "Die Münzen können auf 1, 2, 5, 10, 20,", "50 Groschen, 1, 2 und 5 Schilling lauten",
        "1 bis 5 g bis zu einem Gesamtbetrag von 2 S,",
        "Scheidemünzen zu 10 und 20 g bis zu einem Gesamtbetrag von 20 S, Scheidemünzen zu 50 g",
        "und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung",
        "Privatverkehr sind Scheidemünzen im", "Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag von 1 S, Scheidemünzen zu 10 und 20 g",
        "bis zu einem Gesamtbetrag von 10 S, Scheide", "münzen zu 50 g und 1 S bis zu einem Gesamt",
        "betrag von 25 S, die höheren Werte bis zu einem", "Gesamtbetrag von 100 S zum Nennwert in"],
        unedel=["Die Münzen können auf 1, 2, 5, 10, 20,", "50 Groschen, 1, 2 und 5 Schilling lauten"],
        kassen=["1 bis 5 g bis zu einem Gesamtbetrag von 2 S,",
                "Scheidemünzen zu 10 und 20 g bis zu einem Gesamtbetrag von 20 S, Scheidemünzen zu 50 g",
                "und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung"],
        privat=["Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag von 1 S, Scheidemünzen zu 10 und 20 g",
                "bis zu einem Gesamtbetrag von 10 S, Scheide", "münzen zu 50 g und 1 S bis zu einem Gesamt",
                "betrag von 25 S, die höheren Werte bis zu einem", "Gesamtbetrag von 100 S zum Nennwert in"]),
    MuenzBeleg(63, 1955, "1955-04-29", (63, 1955), [
        "Scheidemünzen aus Silber auszuprägen und in den Verkehr zu setzen", "Die Münzen können auf 10, 20, 25 und 50 Schilling lauten.",
        "Die Münzen sind bei allen Kassen des", "Bundes und der übrigen Gebietskörperschaften",
        "sowie ihrer Betriebe und im Privatverkehr ohne", "Begrenzung zum Nennwert in Zahlung zu"],
        silber=["Die Münzen können auf 10, 20, 25 und 50 Schilling lauten."],
        silber_annahme=["Die Münzen sind bei allen Kassen des", "Bundes und der übrigen Gebietskörperschaften",
                        "sowie ihrer Betriebe und im Privatverkehr ohne", "Begrenzung zum Nennwert in Zahlung zu"]),
    MuenzBeleg(109, 1958, "1958-06-06", (63, 1955), [
        "Das Silbermünzengesetz, BGBl. Nr. 63/1955, wird abgeändert wie folgt", "darf höchstens 150 S je Kopf der Bevölkerung betragen."]),
    MuenzBeleg(132, 1960, "1960-07-12", (63, 1955), [
        "Das Silbermünzengesetz, BGBl. Nr. 63/1955,", "Die Münzen können auf 5, 10, 20, 25 und", "50 Schilling lauten."],
        silber=["Die Münzen können auf 5, 10, 20, 25 und", "50 Schilling lauten."]),
    MuenzBeleg(178, 1963, "1963-07-26", (178, 1963), [
        "a) Münzen aus unedlen Metallen im Nennwert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2 und 5 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20, 25 und 50 S.",
        "Bei allen Kassen des Bundes und der", "bis zu einem Gesamtbetrag von 2 S, Münzen zu",
        "10 g und 20 g bis zu einem Gesamtbetrag von", "20 S, Münzen zu 50 g und 1 S bis zu einem Gesamtbetrag von 50 S,",
        "die übrigen Werte ohne Begrenzung in Zahlung zu nehmen.",
        "Im Privatverkehr sind Münzen im Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag",
        "von 1 S, Münzen zu 10 g und 20 g bis zu einem", "Gesamtbetrag von 10 S, Münzen zu 50 g und 1 S",
        "bis zu einem Gesamtbetrag von 25 S, die übrigen", "Werte ohne Begrenzung zum Nennwert in"],
        unedel=["a) Münzen aus unedlen Metallen im Nennwert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2 und 5 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20, 25 und 50 S."],
        kassen=["bis zu einem Gesamtbetrag von 2 S, Münzen zu", "10 g und 20 g bis zu einem Gesamtbetrag von",
                "20 S, Münzen zu 50 g und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung in Zahlung zu nehmen."],
        privat=["von 1 S, Münzen zu 10 g und 20 g bis zu einem", "Gesamtbetrag von 10 S, Münzen zu 50 g und 1 S",
                "bis zu einem Gesamtbetrag von 25 S, die übrigen", "Werte ohne Begrenzung zum Nennwert in"]),
    MuenzBeleg(115, 1973, "1973-03-06", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5 und 10 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20,", "25 und 50 S."],
        unedel=["wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5 und 10 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20,", "25 und 50 S."]),
    MuenzBeleg(773, 1974, "1974-12-20", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20, 25, 50 und 100 S."],
        unedel=["wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20, 25, 50 und 100 S."]),
    MuenzBeleg(118, 1980, "1980-03-25", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);",
        "b) Silbermünzen im Nennwert von 25, 50,", "100 und 500 S.",
        "Mit der Vollziehung dieses Bundesgesetzes ist", "der Bundesminister für Finanzen betraut."],
        unedel=["1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 25, 50,", "100 und 500 S."]),
    MuenzBeleg(131, 1981, "1981-03-17", (178, 1963), [
        "Das Bundesgesetz vom 5. März 1980, BGBl.", "Nr. 118, mit dem das Scheidemünzengesetz 1963",
        "geändert wird, wird wie folgt", "Im Art. I erster Satz hat es statt „73/1974\" richtig „773/1974\" zu lauten."]),
    MuenzBeleg(264, 1988, "1988-06-07", (178, 1963), [
        "Änderung des Scheidemünzengesetzes 1963", "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,",
        "in der Fassung der Bundesgesetze BGBl. Nr. 154/", "1967, 276/1969, 331/1970, 115/1973, 773/1974",
        "und 118/1980 sowie der Kundmachung BGBl.", "Nr. 131/1981 wird wie folgt geändert:"]),
]

MUENZ_GESETZ_NAMEN = {(146, 1946): "Scheidemünzengesetz", (64, 1953): "Scheidemünzengesetz 1953", (63, 1955): "Silbermünzengesetz",
                     (178, 1963): "Scheidemünzengesetz 1963"}
_ZAHLEN_LISTE = re.compile(r"(\d+(?:\s*,\s*\d+)*(?:\s+und\s+\d+)?)\s*(Groschen|Schilling|S)\b")


def muenz_nennwerte(teile: list[str]) -> list[int]:
    """Die Nennwerte in Groschen aus Teilstücken wie „wert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2, 5 und 10 Schilling (S);“ (Zahlenliste
    mit der Einheit dahinter), in der Reihenfolge des Textes."""
    text = re.sub(r"\s+", " ", " ".join(teile))
    aus: list[int] = []
    for m in _ZAHLEN_LISTE.finditer(text):
        faktor = 1 if m.group(2) == "Groschen" else 100
        aus += [int(z) * faktor for z in re.findall(r"\d+", m.group(1))]
    return aus


def muenz_annahme_stufen(teile: list[str], hoeher: bool) -> tuple[list[int], str]:
    """Die Gesamtbeträge in Schilling je Stufe (1 bis 5 g, 10 und 20 g, 50 g und 1 S) und die Grenze für die übrigen Werte aus Teilstücken
    („von 2 S“, „von 20 S“, „von 50 S“, „die übrigen Werte ohne Begrenzung“ bzw. im Privatverkehr „die höheren Werte bis zum Gesamtbetrag von
    100 S“ oder „die übrigen Werte ohne Begrenzung“). Ergebnis: (Beträge der drei Stufen, Lean-Ausdruck der Grenze für die übrigen Werte)."""
    text = re.sub(r"\s+", " ", " ".join(teile))
    zahlen = [int(z) for z in re.findall(r"\bvon (\d+) S\b", text)]
    if hoeher and re.search(r"höheren Werte bis zu(?:m| einem) Gesamtbetrag von \d+ S", text):
        if len(zahlen) != 4:
            raise ValueError(f"Annahmegrenzen: vier Beträge erwartet, gefunden {zahlen}")
        return zahlen[:3], f"Grenze.bis {zahlen[3]}"
    if re.search(r"übrigen Werte ohne Begrenzung", text):
        if len(zahlen) != 3:
            raise ValueError(f"Annahmegrenzen: drei Beträge erwartet, gefunden {zahlen}")
        return zahlen, "Grenze.unbegrenzt"
    raise ValueError(f"Annahmegrenzen nicht lesbar: {text!r}")


def muenz_reihen(belege: list[MuenzBeleg]) -> list[tuple]:
    """Die Rechtsstände der Nennwertreihen und Annahmegrenzen, abgeleitet aus den Teilstücken der Belege: je Beleg mit einer eigenen Reihe oder Grenze
    ein Eintrag (Nummer, Jahr, erster Tag der Geltung = Folgetag der Ausgabe, unedle Nennwerte, Silber-Nennwerte, Kassen, Privatverkehr, Grenze für die
    höheren Werte im Privatverkehr als Lean-Ausdruck). Nicht Genanntes bleibt wie im vorigen Stand."""
    unedel: list[int] = []
    silber: list[int] = []
    kassen: list[int] = []
    privat: list[int] = []
    hoeher = ""
    aus: list[tuple] = []
    for b in belege:
        if not any((b.unedel, b.unedel_plus, b.silber, b.kassen, b.privat)):
            continue
        if b.unedel:
            unedel = muenz_nennwerte(b.unedel)
        if b.unedel_plus:
            unedel = sorted(set(unedel) | set(_plus_groschen(b.unedel_plus)))
        if b.silber:
            silber = muenz_nennwerte(b.silber)
        if b.kassen:
            kassen, ende = muenz_annahme_stufen(b.kassen, hoeher=False)
            if ende != "Grenze.unbegrenzt":
                raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Kassen: übrige Werte nicht ohne Begrenzung")
        if b.privat:
            privat, hoeher = muenz_annahme_stufen(b.privat, hoeher=True)
        aus.append((b.nr, b.jahr, (datetime.date.fromisoformat(b.ausgabe) + datetime.timedelta(days=1)).isoformat(), list(unedel), list(silber),
                    list(kassen), list(privat), hoeher))
    return aus


def _plus_groschen(teile: list[str]) -> list[int]:
    text = re.sub(r"\s+", " ", " ".join(teile))
    return [int(z) for z in re.findall(r"Münzen zu (\d+) Groschen", text)]


_RS_ZEILE = re.compile(
    r"⟨⟨BglTeil\.alt, (?P<nr>\d+), (?P<jahr>\d+)⟩, ⟨(?P<j>\d+), (?P<m>\d+), (?P<t>\d+)⟩, \[(?P<unedel>[\d, ]*)\], \[(?P<silber>[\d, ]*)\], "
    r"\w+, (?:none|some \w+), \[(?P<kassen>[\d, ]*)\], \[(?P<privat>[\d, ]*)\], (?P<hoeher>Grenze\.unbegrenzt|Grenze\.bis \d+)⟩")


def muenz_rechtsstaende_pruefen(belege: list[MuenzBeleg], lean_text: str) -> list[str]:
    """Vergleicht `rechtsstaende` in `Scheidemuenzen.lean` mit den aus den Auszügen abgeleiteten Reihen; die Meldungen (leer: stimmt überein)."""
    a = lean_text.find("def rechtsstaende")
    e = lean_text.find("def ende", a)
    if a < 0 or e < 0:
        return ["`rechtsstaende` in Scheidemuenzen.lean nicht gefunden"]
    ist = []
    for m in _RS_ZEILE.finditer(lean_text[a:e]):
        zahlen = lambda k: [int(x) for x in re.findall(r"\d+", m.group(k))]
        ist.append((int(m.group("nr")), int(m.group("jahr")), f"{int(m.group('j')):04d}-{int(m.group('m')):02d}-{int(m.group('t')):02d}",
                    zahlen("unedel"), zahlen("silber"), zahlen("kassen"), zahlen("privat"), m.group("hoeher")))
    soll = muenz_reihen(belege)
    meldungen = []
    if len(ist) != len(soll):
        meldungen.append(f"`rechtsstaende`: {len(ist)} Einträge gelesen, aus den Auszügen {len(soll)} abgeleitet")
    for i, s in zip(ist, soll):
        if i != s:
            meldungen.append(f"`rechtsstaende` BGBl. Nr. {s[0]}/{s[1]}: in der Lean-Datei {i}, aus den Auszügen abgeleitet {s}")
    return meldungen


def muenze_belege(q: Quelle) -> list[MuenzBeleg]:
    """Prüft `MUENZ_BELEGE` gegen die Texte der Stücke (Ausgabetag aus Seite 1, jedes Teilstück des Auszugs in der Textebene; die benannten
    Gruppen müssen Teilstücke des Auszugs sein); ein Fehler ist ein Fehler der Tabelle, kein Befund."""
    for b in MUENZ_BELEGE:
        text = q.bgbl_alt(b.nr, b.jahr)
        m = MUENZ_AUSGEGEBEN.search(text[:3000])
        iso = f"{int(m.group(3)):04d}-{MONATE_ALT[m.group(2)]:02d}-{int(m.group(1)):02d}" if m and m.group(2) in MONATE_ALT else None
        if iso != b.ausgabe:
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Ausgabetag {iso} statt {b.ausgabe}")
        glatt = re.sub(r"\s+", "", text)
        for t in b.teile:
            if re.sub(r"\s+", "", t) not in glatt:
                raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Auszug nicht im Text: {t!r}")
        for name in ("unedel", "unedel_plus", "silber", "kassen", "privat", "silber_annahme"):
            for t in getattr(b, name) or []:
                if t not in b.teile:
                    raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Teilstück in `{name}` steht nicht im Auszug: {t!r}")
        if b.aendert != (b.nr, b.jahr) and not (re.search(rf"Nr\.\s*{b.aendert[0]}\b", " ".join(b.teile))
                                               or MUENZ_GESETZ_NAMEN[b.aendert] in " ".join(b.teile)):
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: der Auszug nennt das geänderte Gesetz BGBl. Nr. {b.aendert[0]}/{b.aendert[1]} nicht")
        if b.silber_annahme and not re.search(r"Kassen .*und im Privatverkehr ohne Begrenzung", re.sub(r"\s+", " ", " ".join(b.silber_annahme))):
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Silbermünzen nicht „im Privatverkehr ohne Begrenzung“ zu nehmen")
    return MUENZ_BELEGE


def lean_metall(m: str) -> str:
    return f"Metall.{m}"


def lean_grenze(g: int | None) -> str:
    return "Grenze.unbegrenzt" if g is None else f"Grenze.bis {g}"


def lean_ermaechtigung(e: Ermaechtigung | None) -> str:
    if e is None:
        return "none"
    f = ", ".join(f"⟨BglTeil.alt, {n}, {j}⟩" for n, j in e.fassungen)
    return (f"(some {{ stamm := ⟨BglTeil.alt, {e.stamm[0]}, {e.stamm[1]}⟩, paragraphen := {e.paragraphen}, fassungen := [{f}] }})")


def lean_zahl_option_liste(x: list | None, fn) -> str:
    return "none" if x is None else "(some [" + ", ".join(fn(i) for i in x) + "])"


def scheidemuenzen_lean(q: Quelle, offen: list[str]) -> str:
    belege = muenze_belege(q)
    liste = [muenze(q, e, offen) for e in eintraege("scheidemuenzen")]
    liste.sort(key=lambda m: (m.bgbl_jahr, m.nr, m.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Scheidemuenzen\n\nnamespace AustrianLawLean.Gruppen.Scheidemuenzen\n\n",
         "/-- Die Rechtsgrundlagen der Münzverordnungen: Stücke des alten BGBl (RIS, BGBl authentisch) mit Ausgabetag und wörtlichen\n"
         "Auszügen (Teilstücke der Textebene; der Erzeuger prüft jedes Teilstück gegen den Text des Stücks und `aendert`, das Gesetz, das das Stück\n"
         "begründet oder ändert, gegen den Auszug; Anführungszeichen im Auszug sind als ‚…‘ wiedergegeben). -/\n"
         "def belege : List Beleg := [\n"]
    for i, b in enumerate(belege):
        # „…“ ist in den Lean-Dateien dem Normwortlaut vorbehalten (`zitate.py`): Anführungszeichen im Auszug (die Textebene setzt „…\") als ‚…‘
        auszug = lean_string(" […] ".join(b.teile).replace("„", "‚").replace('"', "‘"))
        z.append(f"  {{ bgbl := ⟨BglTeil.alt, {b.nr}, {b.jahr}⟩, ausgabe := {lean_datum_pflicht(b.ausgabe)},\n"
                 f"    aendert := ⟨BglTeil.alt, {b.aendert[0]}, {b.aendert[1]}⟩, auszug := {auszug} }}"
                 f"{',' if i + 1 < len(belege) else ''}\n")
    z.append("]\n\n")
    z.append(f"/-- Alle {len(liste)} Verordnungen über die Ausgabe von Scheidemünzen im RIS-Bestand der Gruppe `scheidemuenzen`, nach Fundstelle "
             "(Jahr, Nummer) geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\ndef daten : List Muenze := [\n")
    for i, m in enumerate(liste):
        an = "none" if m.annahme is None else f"(some ({lean_grenze(m.annahme[0])}, {lean_grenze(m.annahme[1])}))"
        z.append(
            f"  {{ gesetzesnummer := {lean_string(m.gesetzesnummer)}, nor := {lean_string(m.nor)}, bgbl := ⟨BglTeil.alt, {m.nr}, {m.bgbl_jahr}⟩,\n"
            f"    ausgabeBgbl := {lean_datum(m.ausgabe_bgbl)}, verordnet := {lean_datum(m.verordnet)}, nennwert := {m.nennwert}, "
            f"nennwertTitel := {lean_option_nat(m.nennwert_titel)},\n"
            f"    bezeichnung := {lean_option_string(m.bezeichnung)}, anlass := {lean_option_string(m.anlass)}, ausgabeAb := {lean_datum(m.ausgabe_ab)},\n"
            f"    metalle := {lean_zahl_option_liste(m.metalle, lean_metall)},\n"
            f"    anteile := {lean_zahl_option_liste(m.anteile, lambda a: f'⟨{lean_metall(a[0])}, {a[1]}⟩')},\n"
            f"    gewichtMg := {lean_option_nat(m.gewicht)}, feingewichtMg := {lean_option_nat(m.feingewicht)}, "
            f"durchmesserZehntelMm := {lean_option_nat(m.durchmesser)},\n"
            f"    annahme := {an},\n"
            f"    ermaechtigung := {lean_ermaechtigung(m.ermaechtigung)},\n"
            f"    inkraftRis := {lean_datum_pflicht(m.inkraft)}, abbildung := {lean_option_string(m.abbildung)} }}"
            f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Scheidemuenzen\n")
    return "".join(z)


GRUPPEN = {
    "bundesrechnungsabschluesse": ("AustrianLawLean/Gruppen/RechnungsabschluesseDaten.lean", rechnungsabschluesse_lean),
    "akademische-grade": ("AustrianLawLean/Gruppen/AkademischeGradeDaten.lean", grade_lean),
    "kaufkraftausgleichszulagen": ("AustrianLawLean/Gruppen/KaufkraftzulagenDaten.lean", kaufkraft_lean),
    "scheidemuenzen": ("AustrianLawLean/Gruppen/ScheidemuenzenDaten.lean", scheidemuenzen_lean),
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
        if gid == "scheidemuenzen":      # die Reihen von Hand in `Scheidemuenzen.lean` gegen die Auszüge (Review K3-3)
            lean = wurzel / "AustrianLawLean/Gruppen/Scheidemuenzen.lean"
            meldungen = muenz_rechtsstaende_pruefen(MUENZ_BELEGE, lean.read_text(encoding="utf-8")) if lean.exists() else \
                [f"{lean.relative_to(wurzel)} fehlt"]
            for mel in meldungen:
                print(f"{gid}: {mel}", file=sys.stderr)
            if meldungen:
                ausgang = 1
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
