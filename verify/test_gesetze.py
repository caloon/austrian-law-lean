#!/usr/bin/env python3
"""Offline-Tests für die Seiten „Gesetze“ (tools/gesetze_gliederung.py, tools/gesetze_seite.py, site/gesetze/).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetze.py

Geprüft wird: Aufbau der abgelegten Dateien; dass die Zahlen der Seiten mit `stand.json` übereinstimmen
(unabhängig nachgezählt); dass jeder Paragraph der Datei und jede Norm aus `stand.json` unter dem Gesetz auf genau
einer Seite vorkommt; die Punkte der Spalte „Status“ (gegen die Tags der Module und gegen die Zahl „erfasst“); die Links
der Tabelle der Gesetze und der Zelle „Lean-Module“; die Größe jeder erzeugten Seite; und, dass sich eine absichtlich
verfälschte Eingabe bemerkbar macht (Mutationstests der Tests selbst).
"""
from __future__ import annotations

import json
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesetze_gliederung as gg  # noqa: E402
import gesetze_seite as gs  # noqa: E402

# Die Gesetzesseiten bleiben unter 60 KB (Grenze nach AGENTS.md 3b: 100 KB); das HTML-Gerüst um den Text braucht rund 2 KB.
MD_MAX = 58000
NOR_LINK = re.compile(r'href="https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d{8})/')


def stand_laden() -> dict:
    import stand_daten
    return stand_daten.laden(ROOT)


def kopie_mit(aenderung) -> Path:
    """Eine Arbeitskopie der Eingaben in einem Wegwerfverzeichnis (für die Mutationstests); `aenderung(wurzel)`."""
    wurzel = Path(tempfile.mkdtemp(prefix="gesetze-test-"))
    (wurzel / "site").mkdir()
    shutil.copytree(ROOT / "site" / "gesetze", wurzel / "site" / "gesetze")
    import stand_daten   # der ganze Stand als eine Datei: so lässt er sich im Test leicht verfälschen
    (wurzel / "stand.json").write_text(stand_daten.formatieren(stand_daten.laden(ROOT)), encoding="utf-8")
    shutil.copy(ROOT / "site" / "umfang.json", wurzel / "site" / "umfang.json")
    shutil.copy(ROOT / "site" / "gesetzesgruppen.json", wurzel / "site" / "gesetzesgruppen.json")  # Gruppen für gesetze/alle.html
    aenderung(wurzel)
    return wurzel


class TestDaten(unittest.TestCase):
    def test_liste(self) -> None:
        liste = gg.gesetze_liste()
        self.assertTrue(liste)
        kurz = [g["kurz"] for g in liste]
        self.assertEqual(len(set(kurz)), len(kurz), "Kürzel doppelt")
        nummern = [g["gesetzesnummer"] for g in liste]
        self.assertEqual(len(set(nummern)), len(nummern), "Gesetzesnummer doppelt")
        for g in liste:
            self.assertRegex(g["gesetzesnummer"], r"^\d{8}$")
            self.assertTrue(g["titel"])
            self.assertNotIn("hervorgehoben", g, "die Karten oben auf gesetze.html gibt es nicht mehr")

    def test_dateien_pruefen(self) -> None:
        for g in gg.gesetze_liste():
            self.assertEqual(gg.pruefe(g["kurz"]), [], g["kurz"])

    def test_pruefen_erkennt_fehler(self) -> None:
        """Mutationstest: eine falsche Zahl, eine doppelte Dokumentnummer und ein fehlender Eintrag fallen auf."""
        kurz = gg.gesetze_liste()[0]["kurz"]

        def zahl_falsch(w: Path) -> None:
            f = w / "site" / "gesetze" / f"{kurz}.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["anzahl"] += 1
            f.write_text(json.dumps(d), encoding="utf-8")

        def doppelt(w: Path) -> None:
            f = w / "site" / "gesetze" / f"{kurz}.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["eintraege"][1][1] = d["eintraege"][2][1]
            f.write_text(json.dumps(d), encoding="utf-8")

        def fehlt(w: Path) -> None:
            (w / "site" / "gesetze" / f"{kurz}.json").unlink()

        for mut in (zahl_falsch, doppelt, fehlt):
            w = kopie_mit(mut)
            try:
                self.assertTrue(gg.pruefe(kurz, w / "site" / "gesetze", w / "site" / "umfang.json"), mut.__name__)
            finally:
                shutil.rmtree(w)


class TestXml(unittest.TestCase):
    XML = (b'<?xml version="1.0" encoding="utf-8"?><risdok xmlns="http://www.bka.gv.at"><nutzdaten><abschnitt>'
           b'<ueberschrift typ="titel">Kurztitel</ueberschrift><absatz>Testgesetz</absatz>'
           b'<ueberschrift typ="titel">Text</ueberschrift><ueberschrift typ="g1">1. Abschnitt</ueberschrift>'
           b'<ueberschrift typ="g2">Allgemeines</ueberschrift><ueberschrift typ="para">Anwendungs&#160;bereich</ueberschrift>'
           b'<absatz><gldsym>\xc2\xa7 1.</gldsym> Text.</absatz>'
           b'<ueberschrift typ="titel">Anmerkung</ueberschrift><ueberschrift typ="para">nicht dazu</ueberschrift>'
           b'</abschnitt></nutzdaten></risdok>')

    def test_ueberschrift_und_gliederung(self) -> None:
        u, g = gg.text_aus_xml(self.XML)
        self.assertEqual(u, "Anwendungs bereich")
        self.assertEqual(g, [["g1", "1. Abschnitt"], ["g2", "Allgemeines"]])


class TestGliederung(unittest.TestCase):
    @staticmethod
    def eintrag(nr: str, g: list[list[str]]) -> dict:
        return {"nr": nr, "nor": "NOR" + nr.zfill(8), "typ": "Paragraph", "u": "", "g": g}

    def test_baum(self) -> None:
        es = [self.eintrag("1", [["g1", "I. Teil: Allgemeines"], ["g2", "1. Abschnitt: Anfang"]]),
              self.eintrag("2", []),
              self.eintrag("3", [["g1", "2. Abschnitt"], ["g2", "Mitte"]]),
              self.eintrag("4", [["g1", "II. Teil"], ["g2", "Ende"]]),
              self.eintrag("5", [["g1", "Artikel 1"], ["art", "(Anm.: aus BGBl. 1/2000)"]]),
              self.eintrag("6", [["g1", "Artikel 2"]])]
        w = gs.gliederung_bauen(es)
        namen = [k.name for k in w.kinder]
        self.assertEqual(namen, ["I. Teil · Allgemeines", "II. Teil · Ende", "Anhänge und Artikel"])
        self.assertEqual([k.name for k in w.kinder[0].kinder], ["1. Abschnitt · Anfang", "2. Abschnitt · Mitte"])
        self.assertEqual(len(w.kinder[2].alle()), 2)
        self.assertEqual(sorted(d["nr"] for d in w.alle()), ["1", "2", "3", "4", "5", "6"])

    def test_alte_schreibweise_und_punkte(self) -> None:
        """ABGB: „Theil“, „Ein u. zwanzigstes Hauptstück“, Gliederungspunkte „I. …“ und eine wiederholte Überschrift."""
        es = [self.eintrag("1", [["g1", "Zweyter Theil"], ["g1", "des"], ["g1", "Von dem Sachenrechte."]]),
              self.eintrag("2", [["g1", "Ein u. zwanzigstes Hauptstück."], ["g2", "Von dem Darleihensvertrage."],
                                 ["g1min", "I. Begriffe"]]),
              self.eintrag("3", [["g1", "II. Entstehung"]]),
              self.eintrag("4", [["g1", "Zweyter Theil."], ["g1", "Zweyte Abtheilung."]]),
              self.eintrag("5", [])]
        w = gs.gliederung_bauen(es)
        self.assertEqual([k.name for k in w.kinder], ["Zweyter Theil · Von dem Sachenrechte"])
        theil = w.kinder[0]
        self.assertEqual([k.name for k in theil.kinder], ["Ein u. zwanzigstes Hauptstück · Von dem Darleihensvertrage", "Zweyte Abtheilung"])
        self.assertEqual([k.name for k in theil.kinder[0].kinder], ["I. Begriffe", "II. Entstehung"])


class TestSeiten(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.tabelle, cls.seiten, cls.zahlen = gs.baue(ROOT)
        cls.stand = stand_laden()

    def seiten_von(self, kurz: str) -> list[dict]:
        return [s for s in self.seiten if s["rel_url"].startswith(f"gesetze/{gs.gesetz_seitenname(kurz)}/")]

    def test_zahlen_wie_stand_json(self) -> None:
        """Unabhängig nachgezählt: erfasst = Norm in stand.json mit Hash und Modulen, deren Dokumentnummer in der Liste steht."""
        for z in self.zahlen["detail"]:
            daten = gg.laden(z["kurz"])
            nors = {e["nor"] for e in daten["eintraege"]}
            erfasst = {n["dokumentnummer"] for n in self.stand["normen"]
                       if n["gesetzesnummer"] == z["gesetzesnummer"] and not n.get("land")
                       and n.get("hash") and n.get("dateien") and n["dokumentnummer"] in nors}
            self.assertEqual(z["erfasst"], len(erfasst), z["kurz"])
            self.assertEqual(z["gesamt"], len(daten["eintraege"]), z["kurz"])
            self.assertLessEqual(z["erfasst"], z["gesamt"])

    def test_jede_norm_auf_einer_seite(self) -> None:
        """Jeder Paragraph der Datei steht auf genau einer Seite des Gesetzes, jede Norm aus stand.json auf mindestens einer."""
        for z in self.zahlen["detail"]:
            daten = gg.laden(z["kurz"])
            auf_seiten: list[str] = []
            for s in self.seiten_von(z["kurz"]):
                auf_seiten += NOR_LINK.findall(s["md"])
            self.assertEqual(sorted(auf_seiten), sorted(e["nor"] for e in daten["eintraege"]),
                             f"{z['kurz']}: Tabellen und Datei stimmen nicht überein")
            haupt = next(s for s in self.seiten if s["rel_url"] == f"gesetze/{gs.gesetz_seitenname(z['kurz'])}.html")
            gezeigt = set(auf_seiten) | set(NOR_LINK.findall(haupt["md"]))
            nors = {e["nor"] for e in daten["eintraege"]}
            for n in self.stand["normen"]:
                if n["gesetzesnummer"] == z["gesetzesnummer"] and not n.get("land"):
                    self.assertIn(n["dokumentnummer"], gezeigt, f"{z['kurz']} {n['nummer']} fehlt auf den Seiten")
                    if n["dokumentnummer"] not in nors:  # nur aufgehobene Normen dürfen in der geltenden Fassung fehlen
                        self.assertTrue(n.get("ausser_kraft"), f"{z['kurz']} {n['nummer']}: Dokumentnummer {n['dokumentnummer']} "
                                        "steht nicht in site/gesetze/*.json (Liste veraltet? `tools/gesetze_gliederung.py abholen`)")

    def test_status_in_den_tabellen(self) -> None:
        """Grüne und grün umrandete Punkte zusammen sind so viele wie „erfasst“ (plus die Zeilen ohne Hash, die außer Kraft oder ohne
        Normtext sind und trotzdem den umrandeten Punkt tragen), alle Zeilen (mit „nicht erfasst“ ohne Punkt) so viele wie im RIS."""
        for z in self.zahlen["detail"]:
            md = "".join(s["md"] for s in self.seiten_von(z["kurz"]))
            ja, nf = md.count('<td class="st ja"'), md.count('<td class="st nf"')
            unklar = md.count('<td class="st unklar"')
            nein = md.count('<td class="st"><span class="sr">nicht erfasst</span></td>')
            ohne_hash = sum(1 for d in gg.laden(z["kurz"])["eintraege"]
                            if z["stand_map"].get(d["nor"], {}).get("status") == "nf" and not z["stand_map"][d["nor"]].get("hash"))
            self.assertEqual(ja + nf - ohne_hash, z["erfasst"], z["kurz"])
            self.assertEqual(ja + nf + unklar + nein, z["gesamt"], z["kurz"])
            self.assertNotIn('<td class="ja">', md)
            for seite in self.seiten_von(z["kurz"]):   # Legende über jeder Tabelle, alle Zustände erklärt
                self.assertEqual(seite["md"].count('<p class="legende">'), 1, seite["rel_url"])
                for text in ("erfasst (", "erfasst, nicht formalisiert (", "unklar (", "kein Punkt: nicht erfasst"):
                    self.assertIn(text, seite["md"], seite["rel_url"])

    def test_formalisiert_wie_in_den_modulen(self) -> None:
        """Unabhängig aus dem Quelltext: Jeder Paragraph, den ein Modul mit `@key <Gesetzesnummer>/p…` nennt und der erfasst ist, trägt
        den „formalisiert“-Zustand; ein erfasster Paragraph ohne irgendein Tag ist trotzdem grün (erfasst), nie grau."""
        schluessel = re.compile(r"@key[ \t]+(?:[^\n]*?[ ,\t])?(\d{8})/(p\d+[a-z]*)\b")
        mit_key: set[tuple[str, str]] = set()
        irgendwo: set[tuple[str, str]] = set()
        tag = re.compile(r"@(?:key|nicht-modelliert)[ \t]+(?:[^\n]*?[ ,\t])?(\d{8})/(p\d+[a-z]*)\b")
        for datei in (ROOT / "AustrianLawLean").rglob("*.lean"):
            text = datei.read_text(encoding="utf-8")
            mit_key |= {m.groups() for m in schluessel.finditer(text)}
            irgendwo |= {m.groups() for m in tag.finditer(text)}
        gesehen = 0
        for z in self.zahlen["detail"]:
            daten = gg.laden(z["kurz"])
            for d in daten["eintraege"]:
                norm = z["stand_map"].get(d["nor"])
                if norm is None or not gs.erfasst_ist(norm) or not d["nr"].startswith("§ "):
                    continue
                pid = "p" + d["nr"][2:].replace(" ", "").lower()
                if (z["gesetzesnummer"], pid) in mit_key:
                    self.assertEqual(norm["status"], "formal", f'{z["kurz"]} {d["nr"]}')
                    gesehen += 1
                elif (z["gesetzesnummer"], pid) not in irgendwo and not norm.get("ausser_kraft"):
                    self.assertIn(norm["status"], ("ja", "formal", "nf"), f'{z["kurz"]} {d["nr"]}')
        self.assertGreater(gesehen, 100, "kaum formalisierte Paragraphen gefunden: Muster der Tags prüfen")

    def test_status_von(self) -> None:
        """Die Entscheidung des Punkts, Fall für Fall (Index: (Gesetzesnummer, Kennung, Dokumentnummer) -> [@key, @nicht-modelliert])."""
        d = {"nr": "§ 12", "nor": "NOR1"}
        voll = {"hash": "sha256:00", "dateien": ["AustrianLawLean/X.lean"]}
        idx = {("1", "p12", None): [0, 1], ("1", "p13", None): [2, 1], ("1", "p14", "NOR9"): [1, 0]}
        status = lambda eintrag, norm: gs.status_von(eintrag, norm, "1", idx)   # noqa: E731
        zitiert = {"dateien": ["AustrianLawLean/X.lean"]}
        self.assertEqual(status(d, None), "nein")
        self.assertEqual(status(d, {"dateien": []}), "nein")
        self.assertEqual(status(d, zitiert), "unklar")                                        # kein Hash, nichts bekannt
        self.assertEqual(status(d, {**zitiert, "bekannt": ["NOR7"]}), "kuenftig")             # kein Hash, künftige Fassung angekündigt
        self.assertEqual(status(d, {**zitiert, "ohne_normtext": True}), "nf")                 # kein Hash, aber bewusst ohne Normtext
        self.assertEqual(status(d, {**zitiert, "ausser_kraft": "2020-01-01"}), "nf")
        self.assertEqual(status(d, voll), "nf")                                               # alle Stellen @nicht-modelliert
        self.assertEqual(status({"nr": "§ 13", "nor": "NOR2"}, voll), "formal")              # @key schlägt @nicht-modelliert
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, voll), "ja")                  # kein Tag: erfasst, nicht „unklar“
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, {**voll, "ausser_kraft": "2020-01-01"}), "nf")
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, {**voll, "ohne_normtext": True}), "nf")
        self.assertEqual(status({"nr": "§ 14", "nor": "NOR9"}, voll), "formal")              # Schlüssel mit Dokumentnummer
        self.assertEqual(status({"nr": "§ 14", "nor": "NOR8"}, voll), "ja")                  # eine andere Bestimmung gleicher Nummer
        self.assertEqual(gs.status_von({"nr": "§ 12", "nor": "NOR1"}, voll, "2", idx), "ja")   # anderes Gesetz: keine Tags
        # nur_nor: Tags ohne eigene Dokumentnummer zählen nicht
        self.assertEqual(gs.status_von({"nr": "§ 12", "nor": "NOR1"}, voll, "1", idx, nur_nor=True), "ja")
        self.assertEqual(gs.status_von({"nr": "§ 14", "nor": "NOR9"}, voll, "1", idx, nur_nor=True), "formal")

    def test_status_punkt_hat_textalternative(self) -> None:
        for status in ("formal", "ja", "nf", "unklar", "kuenftig"):
            html = gs.punkt_html(status)
            self.assertIn(f'<span class="sr">{gs.STATUS_KURZ[status]}</span>', html)         # versteckter Text für Screenreader und Filter
            self.assertRegex(html, r'^<td class="st (ja|nf|unklar)"')                         # der Punkt kommt aus der Klasse
            self.assertEqual(" title=" in html, bool(gs.STATUS_TITEL[status]), status)        # Tooltip nur, wo er etwas erklärt
        self.assertIn("künftige Fassung angekündigt", gs.STATUS_TITEL["kuenftig"])
        self.assertEqual(gs.punkt_html("nein"), '<td class="st"><span class="sr">nicht erfasst</span></td>')   # kein Punkt, Text bleibt

    def test_nachfolger_nur_aus_sicheren_daten(self) -> None:
        """Link auf den Nachfolger nur, wo `stand/` es sagt: überholte Dokumentnummer unter `historisch` eines Eintrags, oder
        `ausser_kraft` mit genau einem `bekannt`, das eine Zeile der geltenden Fassung ist."""
        zeilen = {"NOR2": {}, "NOR3": {}, "NOR5": {}}
        normen = [{"dokumentnummer": "NOR1", "ausser_kraft": "2013-01-31", "bekannt": ["NOR2"]},    # Fall § 184
                  {"dokumentnummer": "NOR4"},
                  {"dokumentnummer": "NOR3", "historisch": ["NOR4", "NOR0"]},                      # NOR4 ist die ältere Fassung von NOR3; NOR0 hat keinen Eintrag
                  {"dokumentnummer": "NOR6", "ausser_kraft": "2000-01-01", "bekannt": ["NOR7"]},   # NOR7 ist keine Zeile: nichts raten
                  {"dokumentnummer": "NOR8", "bekannt": ["NOR5"]},                                  # ohne ausser_kraft: Richtung unklar
                  {"dokumentnummer": "NOR9", "ausser_kraft": "2000-01-01", "bekannt": ["NOR2", "NOR5"]}]   # zwei Kandidaten
        self.assertEqual(gs.nachfolger_zuordnen(normen, zeilen), {"NOR1": "NOR2", "NOR4": "NOR3"})

    def test_hinweis_text(self) -> None:
        self.assertEqual(gs.hinweis_text({"notiz": "aufgehoben; RIS-Vermerk „Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940“, ohne Normtext"}),
                         "RIS-Vermerk: Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940")
        self.assertEqual(gs.hinweis_text({"ausser_kraft": "2013-01-31", "notiz": "Normgeschichte"}), "Fassung gilt bis 31. 1. 2013")
        self.assertIsNone(gs.hinweis_text({"notiz": "Abs 1 zitiert"}))

    def test_aufgehobene_mit_hinweis_und_link(self) -> None:
        """ABGB § 184 (Widerrufsregel bis 2013) verlinkt auf die Zeile der geltenden Fassung (Pflegeeltern), die ihren Anker trägt;
        UGB § 474 zeigt den Vermerk des RIS."""
        haupt = next(s["md"] for s in self.seiten if s["rel_url"] == "gesetze/abgb.html")
        m = re.search(r'heute: <a href="(gesetze/abgb/[a-z0-9-]+\.html)#(NOR\d{8})">§ 184', haupt)
        self.assertIsNotNone(m, "kein Link vom aufgehobenen § 184 auf die geltende Fassung")
        seite = next(s["md"] for s in self.seiten if s["rel_url"] == m.group(1))
        self.assertIn(f'<tr id="{m.group(2)}">', seite)
        self.assertIn("Fassung gilt bis 31. 1. 2013", haupt)
        ugb = "".join(s["md"] for s in self.seiten_von("UGB"))
        self.assertIn("RIS-Vermerk: Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940", ugb)
        self.assertEqual(sum(s["md"].count(' id="NOR') for s in self.seiten if s["rel_url"].startswith("gesetze/abgb/")), 1)

    def test_module_zelle_mit_links(self) -> None:
        """„Fälle: 1, 2 · Frage: 1“: jede Zahl verlinkt die Seite (Titel als `title`), ohne bekanntes Ziel die Übersicht."""
        ziele = {"AustrianLawLean/Faelle/A.lean": {"href": "faelle/a.html", "titel": "Fall 1.1: A"},
                 "AustrianLawLean/Faelle/B.lean": {"href": "faelle/b.html", "titel": "Fall 1.2: B"},
                 "AustrianLawLean/Fragen/F.lean": {"href": "fragen/f.html", "titel": "Fragen: F"}}
        daten = gs.module_daten(["AustrianLawLean/ABGB/X.lean", "AustrianLawLean/Faelle/A.lean", "AustrianLawLean/Faelle/B.lean",
                                 "AustrianLawLean/Fragen/F.lean", "AustrianLawLean/Pruefungen/P.lean"], ziele)
        self.assertEqual([w["bez"] for w in daten["weitere"]], ["Fälle", "Frage", "Prüfung"])
        html = gs.modul_zelle(daten)
        self.assertIn('Fälle: <a href="faelle/a.html" title="Fall 1.1: A">1</a>, <a href="faelle/b.html" title="Fall 1.2: B">2</a>', html)
        self.assertIn('Frage: <a href="fragen/f.html" title="Fragen: F"', html)
        self.assertIn('Prüfung: <a href="pruefungen.html" title="P"', html)   # ohne Ziel: die Übersicht
        self.assertNotIn("dazu 2", html)
        self.assertEqual(gs.modul_zelle(gs.module_daten(["AustrianLawLean/ABGB/X.lean"])), '<a href="docs/AustrianLawLean/ABGB/X.html">ABGB/X</a>')

    def test_module_zellen_der_seiten_haben_links(self) -> None:
        """Beim Bau mit Zielen: Kein „dazu 2 Fälle“ als bloßer Text mehr; jede Zahl ist ein Link."""
        ziele = {f"AustrianLawLean/Faelle/{n}.lean": {"href": f"faelle/{n.lower()}.html", "titel": n} for n in
                 ("Geldboerse", "Lehrling", "Wanderblog", "Wochenbett", "Bahnverspaetung")}
        _, seiten, _ = gs.baue(ROOT, ziele)
        md = "".join(s["md"] for s in seiten)
        self.assertNotIn("<small>dazu ", md)
        self.assertIn('<small class="dazu">', md)
        self.assertIn('href="faelle/geldboerse.html" title="Geldboerse"', md)

    def test_tabelle_aller_gesetze(self) -> None:
        stand = self.stand
        im_modell = {n["gesetzesnummer"] for n in stand["normen"] if not n.get("land")}
        liste = {z["nr"] for z in self.zahlen["alle"] if z["kreis"] == "Bund"}
        self.assertTrue(liste <= im_modell)
        for z in self.zahlen["detail"]:  # Gesetze mit Detailseite stehen mit denselben Zahlen und verlinkt in der Tabelle
            zeile = next(a for a in self.zahlen["alle"] if a["nr"] == z["gesetzesnummer"] and a["kreis"] == "Bund")
            self.assertEqual((zeile["x"], zeile["gesamt"], zeile["detail"]), (z["erfasst"], z["gesamt"], z["rel_url"]))
        alle_seite = next(s["md"] for s in self.seiten if s["rel_url"] == "gesetze/alle.html")
        sg_seiten = [s for s in self.seiten if s["rel_url"].startswith("gesetze/sachgebiet/")]
        self.assertGreaterEqual(len(sg_seiten), 9)
        for sg in self.zahlen["sachgebiete_daten"]:
            self.assertIn(f'href="{sg["pfad"]}"', alle_seite)
        sg_md = "".join(s["md"] for s in sg_seiten)
        self.assertEqual(sg_md.count("<tr><td>"), len(self.zahlen["alle"]))
        self.assertNotIn("Offenes Recht", self.tabelle + alle_seite + sg_md)
        self.assertNotIn("entry-card", self.tabelle)   # die Karten der hervorgehobenen Gesetze gibt es nicht mehr

    def test_kuerzel_fuehrt_auf_die_seite_des_gesetzes(self) -> None:
        """In der Tabelle führt das Kürzel auf `gesetze/<kürzel>.html`, wo es eine gibt (das RIS bleibt als kleiner Zusatzlink);
        sonst wie bisher auf das RIS."""
        for z in self.zahlen["alle"][:gs.TOP]:
            zeile = next(r for r in self.tabelle.split("<tr>") if f">{gs.e(z['kurz'])}</a></td>" in r)
            if z["detail"]:
                self.assertIn(f'<td><a href="{z["detail"]}">{gs.e(z["kurz"])}</a></td>', zeile, z["kurz"])
                self.assertIn('<small><a class="ris" href="https://www.ris.bka.gv.at/', zeile, z["kurz"])
            else:
                self.assertIn(f'<td><a class="ris" href="https://www.ris.bka.gv.at/', zeile, z["kurz"])
                self.assertNotIn("<small>", zeile, z["kurz"])
        self.assertTrue(any(z["detail"] for z in self.zahlen["alle"][:gs.TOP]))

    def test_gliederung_mit_schmalem_balken(self) -> None:
        """Jede Zeile der Gliederung: Name links, Zahl und schmaler Fortschrittsbalken rechts, eingerückt über `--t`; keine dicken Balken."""
        for z in self.zahlen["detail"]:
            haupt = next(s["md"] for s in self.seiten if s["rel_url"] == z["rel_url"])
            zeilen = re.findall(r'<div class="gl" style="--t:(\d+)">', haupt)
            self.assertTrue(zeilen, z["kurz"])
            self.assertEqual(len(zeilen), haupt.count('<progress class="fb"'), z["kurz"])
            self.assertEqual(len(zeilen), haupt.count('<span class="gw">'), z["kurz"])
            self.assertEqual(haupt.count('class="balken"'), 1, "nur der Balken im Kopf der Seite")

    def test_seitengroesse(self) -> None:
        for s in self.seiten:
            self.assertLess(len(s["md"].encode("utf-8")), MD_MAX, s["rel_url"])   # auch die Seiten der Sachgebiete (#1122)
        urls = [s["rel_url"] for s in self.seiten]
        self.assertEqual(len(set(urls)), len(urls), "Seitenname doppelt")

    def test_sachgebiet_zuordnen(self) -> None:
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]),
            ("justiz", "20", "Privatrecht allgemein", "20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"),
        )
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", ["83 Natur-, Umwelt- und Klimaschutz"]),
            ("gesundheit-umwelt", "83", "Natur-, Umwelt- und Klimaschutz", "83 Natur-, Umwelt- und Klimaschutz"),
        )
        # Landesrecht hat eigene Systematiken und wird nicht geraten
        self.assertEqual(
            gs.sachgebiet_zuordnen("Wien", ["10/10 Baurecht sowie Straßen- und Wegerecht"]),
            ("ohne-zuordnung", "Wien", "Wien", "10/10 Baurecht sowie Straßen- und Wegerecht"),
        )
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", []),
            ("ohne-zuordnung", "Bund", "Bund", "ohne Index"),
        )

    def test_landesrecht_eine_seite_je_bundesland(self) -> None:
        sg = {s["id"]: s for s in self.zahlen["sachgebiete_daten"]}
        laender = {z["kreis"] for z in self.zahlen["alle"] if z["kreis"] != "Bund"}
        self.assertGreaterEqual(len(laender), 9)
        for land in laender:
            s = sg[gs.landesrecht_id(land)]
            self.assertEqual(s["name"], f"Landesrecht {land}")
            self.assertEqual(s["pfad"], f"gesetze/sachgebiet/{gs.landesrecht_id(land)}.html")
            self.assertEqual({z["kreis"] for g in s["gruppen"] for z in g["zeilen"]}, {land})
        self.assertEqual(gs.landesrecht_id("Oberösterreich"), "landesrecht-oberoesterreich")
        # in `ohne-zuordnung` bleiben nur Bundesnormen ohne Index (auch neue Gesetze, deren `indizes` noch fehlt)
        self.assertEqual({z["kreis"] for g in sg.get("ohne-zuordnung", {"gruppen": []})["gruppen"] for z in g["zeilen"]} - {"Bund"}, set())

    def test_namen_amtlich_und_ohne_raten(self) -> None:
        """Namen der Sachgebiete und Gruppen stammen aus dem Index des Bundesrechts (tools/ris_systematik.json), nichts ist geraten."""
        syst = gs.SYSTEMATIK
        self.assertTrue(syst["quelle"].startswith("https://www.ris.bka.gv.at/") and re.fullmatch(r"\d{4}-\d\d-\d\d", syst["abgerufen"]))
        self.assertEqual(sorted(syst["sachgebiete"]), [str(i) for i in range(1, 10)])
        # die Anzeige setzt nur die Schreibung um und ändert kein Wort
        for code, amtlich in {**syst["sachgebiete"], **syst["gruppen"]}.items():
            name = gs.anzeige_name(code, amtlich)
            self.assertEqual(name.upper(), amtlich.upper(), code)
            self.assertTrue(name[0].isupper() or not name[0].isalpha(), name)
        self.assertEqual([n for _, _, n in gs.SACHGEBIETE][1], "Zivil- und Strafrecht")
        self.assertEqual(gs.GRUPPEN_NAMEN["12"], "Internationale Angelegenheiten")
        self.assertEqual(gs.GRUPPEN_NAMEN["81"], "Wasserrecht, Wasserbauten")           # nicht das geratene „Wasserrecht“
        self.assertEqual(gs.GRUPPEN_NAMEN["64"], "Besonderes Dienst- und Besoldungsrecht")
        self.assertEqual(gs.GRUPPEN_NAMEN["22"], "Zivilprozess, außerstreitiges Verfahren")
        self.assertEqual(gs.GRUPPEN_NAMEN["71"], "Land- und forstwirtschaftliche Schulen")
        self.assertEqual(gs.GRUPPEN_NAMEN["90"], "Straßenverkehrsrecht, Kraftfahrrecht")
        self.assertEqual(gs.SACHGEBIET_BY_ZIFFER["9"][1], "Verkehr, Technik, Straßenbau, Wohnbau, Vergabewesen")
        self.assertEqual(gs.GRUPPEN_NAMEN["65"], "Pensionsrecht für Bundesbedienstete")
        self.assertEqual(gs.GRUPPEN_NAMEN["17"], "Vereinbarungen gemäß Art. 15a B-VG")
        # Gruppen, die im RIS nicht vorkommen, heißen „Gruppe XX“, nie etwas Geratenes
        self.assertEqual(gs.gruppe_name("28"), "Gruppe 28")   # im RIS „FREI“ (nicht vergeben)
        self.assertEqual(gs.gruppe_name("00"), "Gruppe 00")
        self.assertEqual(gs.sachgebiet_zuordnen("Bund", ["20/99 Neue Untergruppe"])[2], "Privatrecht allgemein")
        self.assertEqual(gs.sachgebiet_zuordnen("Bund", ["19/01 Staatsverträge"])[1:3], ("19", "Völkerrechtliche Verträge"))

    def test_jeder_code_im_stand_hat_einen_namen(self) -> None:
        """Jeder in stand/ vorkommende Bundes-Code hat einen amtlichen Namen oder fällt sauber auf „Gruppe XX“ zurück."""
        import stand_daten
        gesehen = 0
        for (land, nr), idx in stand_daten.indizes(ROOT).items():
            for i in idx or []:
                sid, gcode, gname, _ = gs.sachgebiet_zuordnen("Bund" if land is None else land, [i])
                if land is not None or not re.match(r"^[1-9]\d(?:/\d{2})?\s", i):
                    self.assertEqual(sid, "ohne-zuordnung", i)
                    continue
                gesehen += 1
                self.assertNotEqual(sid, "ohne-zuordnung", i)
                self.assertTrue(gname == gs.GRUPPEN_NAMEN.get(gcode) or gname == f"Gruppe {gcode}", (i, gname))
                self.assertFalse(gname.isupper(), (i, gname))
        self.assertGreater(gesehen, 100)


class TestMutation(unittest.TestCase):
    """Die Tests schlagen an, wenn die Eingaben verfälscht werden (Mutationstests der Tests)."""

    def test_stand_veraendert(self) -> None:
        z0 = gs.baue(ROOT)[2]["detail"]

        def hash_entfernen(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            ziel = next(n for n in d["normen"] if n["gesetzesnummer"] == z0[0]["gesetzesnummer"] and n.get("hash"))
            del ziel["hash"]
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(hash_entfernen)
        try:
            z1 = gs.baue(w)[2]["detail"]
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1[0]["erfasst"], z0[0]["erfasst"] - 1)

    def test_neue_norm_ohne_seite_faellt_auf(self) -> None:
        """Eine Norm in stand.json mit unbekannter Dokumentnummer erscheint unter „nicht in der geltenden Fassung“."""
        z0 = gs.baue(ROOT)[2]["detail"][0]

        def norm_dazu(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["normen"].append({"kurz": z0["kurz"], "gesetzesnummer": z0["gesetzesnummer"], "art": "§", "nummer": "99999",
                                "dokumentnummer": "NOR99999999", "hash": "sha256:00", "dateien": ["AustrianLawLean/X.lean"]})
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(norm_dazu)
        try:
            _, seiten, z1 = gs.baue(w)
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1["detail"][0]["ausserhalb"], z0["ausserhalb"] + 1)
        haupt = next(s for s in seiten if s["rel_url"] == z0["rel_url"])
        self.assertIn("NOR99999999", haupt["md"])


if __name__ == "__main__":
    unittest.main(verbosity=1)
