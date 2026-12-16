#!/usr/bin/env python3
"""Offline-Tests für die Seiten „Gesetze“ (tools/gesetze_gliederung.py, tools/gesetze_seite.py, site/gesetze/).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetze.py

Geprüft wird: Aufbau der abgelegten Dateien; dass die Zahlen der Karten und Seiten mit `stand.json` übereinstimmen
(unabhängig nachgezählt); dass jeder Paragraph der Datei und jede Norm aus `stand.json` unter dem Gesetz auf genau
einer Seite vorkommt; die Größe jeder erzeugten Seite; und, dass sich eine absichtlich verfälschte Eingabe bemerkbar
macht (Mutationstests der Tests selbst).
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
            self.assertIsInstance(g.get("hervorgehoben", False), bool)
        self.assertTrue(any(g.get("hervorgehoben") for g in liste), "keine hervorgehobenen Gesetze")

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
        cls.karten, cls.tabelle, cls.seiten, cls.zahlen = gs.baue(ROOT)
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
        """Die Zeilen „erfasst“ der Tabellen sind so viele wie die Zahl der Karte, alle Zeilen so viele wie im RIS."""
        for z in self.zahlen["detail"]:
            md = "".join(s["md"] for s in self.seiten_von(z["kurz"]))
            self.assertEqual(md.count('<td class="ja">erfasst</td>'), z["erfasst"], z["kurz"])
            self.assertEqual(md.count('<td class="ja">erfasst</td>') + md.count('<td class="nein">nicht erfasst</td>'),
                             z["gesamt"], z["kurz"])

    def test_karten_zeigen_die_zahlen(self) -> None:
        hervor = {g["kurz"] for g in gg.gesetze_liste() if g.get("hervorgehoben")}
        for z in self.zahlen["detail"]:
            text = f'{gs.zahl(z["erfasst"])} von {gs.zahl(z["gesamt"])} Paragraphen erfasst'
            self.assertEqual(text in self.karten, z["kurz"] in hervor, z["kurz"])
            self.assertEqual(f'href="{z["rel_url"]}"' in self.karten, z["kurz"] in hervor, z["kurz"])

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
        self.assertNotIn("Offenes Recht", self.karten + self.tabelle + alle_seite + sg_md)

    def test_seitengroesse(self) -> None:
        for s in self.seiten:
            if not s["rel_url"].startswith("gesetze/sachgebiet/"):
                self.assertLess(len(s["md"].encode("utf-8")), MD_MAX, s["rel_url"])
        urls = [s["rel_url"] for s in self.seiten]
        self.assertEqual(len(set(urls)), len(urls), "Seitenname doppelt")

    def test_sachgebiet_zuordnen(self) -> None:
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]),
            ("justiz", "20", "Privatrecht", "20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"),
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


class TestMutation(unittest.TestCase):
    """Die Tests schlagen an, wenn die Eingaben verfälscht werden (Mutationstests der Tests)."""

    def test_stand_veraendert(self) -> None:
        z0 = gs.baue(ROOT)[3]["detail"]

        def hash_entfernen(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            ziel = next(n for n in d["normen"] if n["gesetzesnummer"] == z0[0]["gesetzesnummer"] and n.get("hash"))
            del ziel["hash"]
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(hash_entfernen)
        try:
            z1 = gs.baue(w)[3]["detail"]
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1[0]["erfasst"], z0[0]["erfasst"] - 1)

    def test_neue_norm_ohne_seite_faellt_auf(self) -> None:
        """Eine Norm in stand.json mit unbekannter Dokumentnummer erscheint unter „nicht in der geltenden Fassung“."""
        z0 = gs.baue(ROOT)[3]["detail"][0]

        def norm_dazu(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["normen"].append({"kurz": z0["kurz"], "gesetzesnummer": z0["gesetzesnummer"], "art": "§", "nummer": "99999",
                                "dokumentnummer": "NOR99999999", "hash": "sha256:00", "dateien": ["AustrianLawLean/X.lean"]})
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(norm_dazu)
        try:
            _, _, seiten, z1 = gs.baue(w)
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1["detail"][0]["ausserhalb"], z0["ausserhalb"] + 1)
        haupt = next(s for s in seiten if s["rel_url"] == z0["rel_url"])
        self.assertIn("NOR99999999", haupt["md"])


if __name__ == "__main__":
    unittest.main(verbosity=1)
