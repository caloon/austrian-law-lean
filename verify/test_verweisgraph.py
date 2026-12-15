#!/usr/bin/env python3
"""Tests für tools/verweisgraph.py (Verweise als Kanten, Auflösung der Gesetzesnamen). Ohne Netz, mit kleinen Fixtures.

    python3 verify/test_verweisgraph.py

Die Fixtures haben den Aufbau der „Gesamten Rechtsvorschrift“ des RIS (wie in verify/test_verweise.py). Jede RIS-Abfrage würde hier
mit einem Fehler enden (`ris.get` ist gesperrt); das Werkzeug liest nur den Zwischenspeicher.
"""

import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

import ris  # noqa: E402
import verweisgraph as vg  # noqa: E402


def _kein_netz(url):
    raise AssertionError(f"Test darf nicht ins Netz: {url}")


ris.get = _kein_netz


def par(bez: str, inhalt: str) -> str:
    nr = bez.replace("&#167;", "").replace(" ", "").replace(".", "")
    return (f'<div class="documentContent"><h2 class="onlyScreenreader"> {bez} </h2>'
            f'<div id="M_TextContainer_{nr}" class="p embeddedContent"><h3 class="onlyScreenreader">Text</h3>'
            f'<div><div class="contentBlock">{inhalt}</div></div></div></div>')


def absatz(label: str, text: str) -> str:
    return ('<ol class="wai-absatz-list"><li><div class="content"><div class="Abs AlignJustify">'
            f'<span aria-hidden="true" class="Absatzzahl">({label})</span><span>{text}</span></div></div></li></ol>')


def gesamtfassung(kurz: str, *bestimmungen: str) -> str:
    return (f'<html><a title="PDF-Dokument: {kurz}, Fassung vom 13.12.2026" href="x.pdf">PDF</a>'
            + "".join(bestimmungen) + "</html>")


# Gesetz A (10000001, Kurzname „TestG“): enthält die Verweise
GESETZ_A = gesamtfassung("TestG",
    par("&#167; 0", "Titel"),
    par("&#167; 1", absatz("1", "Es gilt § 2 Abs. 1 Z 2.")
        + absatz("2", "Nach Abs. 1 und nach den §§ 2 bis 5 dieses Bundesgesetzes.")
        + absatz("3", "Anders § 7 ABGB und § 1295 des Allgemeinen bürgerlichen Gesetzbuches.")
        + absatz("4", "Siehe § 9. Dann gilt § 3 FremdG. Art. 6 der Verordnung (EU) 2016/679 gilt.")
        + absatz("5", "In den Fällen des § 2 Z 3, der Kündigung nach § 7 ABGB gilt das.")),
    par("&#167; 2", absatz("1", "Zwei.")),
    par("&#167; 3", absatz("1", "Drei.")),
    par("&#167; 5", absatz("1", "Fünf, siehe § 2 und § 1 Abs. 1 dieses Bundesgesetzes.")),
)

# Gesetz B (10001622, „ABGB“): Ziel der Verweise auf ein anderes Gesetz
GESETZ_B = gesamtfassung("ABGB",
    par("&#167; 0", "Titel"),
    par("&#167; 7", absatz("1", "Sieben.")),
    par("&#167; 1295", absatz("1", "Schaden.")),
)

UMFANG = {"gesetze": [
    {"kreis": "Bund", "gesetzesnummer": "10000001", "titel": "Testgesetz", "dokumente": 5},
    {"kreis": "Bund", "gesetzesnummer": "10001622", "titel": "Allgemeines bürgerliches Gesetzbuch", "dokumente": 1380},
    {"kreis": "Bund", "gesetzesnummer": "10004570", "titel": "Einkommensteuergesetz 1988", "dokumente": 900},
    {"kreis": "Bund", "gesetzesnummer": "10002070", "titel": "Aktiengesetz", "dokumente": 300},
    {"kreis": "Tirol", "gesetzesnummer": "20000910", "titel": "Raumordnungsgesetz 2022, Tiroler", "dokumente": 145},
    {"kreis": "Tirol", "gesetzesnummer": "20000999", "titel": "Jagdgesetz 2004", "dokumente": 80},
    {"kreis": "Salzburg", "gesetzesnummer": "20000999", "titel": "Jagdgesetz 2004", "dokumente": 90},
    {"kreis": "Bund", "gesetzesnummer": "10000308", "titel": "Konvention zum Schutze der Menschenrechte", "dokumente": 60},
    {"kreis": "Bund", "gesetzesnummer": "10000309", "titel": "Zusatzprotokoll zur Konvention", "dokumente": 3},
    {"kreis": "Bund", "gesetzesnummer": "10002180", "titel": "Markenschutzgesetz 1970 – MSchG", "dokumente": 127},
    {"kreis": "Bund", "gesetzesnummer": "10008464", "titel": "Mutterschutzgesetz 1979 – MSchG", "dokumente": 60},
    {"kreis": "Bund", "gesetzesnummer": "10004929", "titel": "Umsatzsteuergesetz 1994 – Anhang (Binnenmarkt)", "dokumente": 23},
]}
STAND = {"normen": [
    {"kurz": "EStG 1988", "gesetzesnummer": "10004570", "art": "§", "nummer": "1"},
    {"kurz": "EMRK", "gesetzesnummer": "10000308", "art": "Art.", "nummer": "8"},
    {"kurz": "EMRK", "gesetzesnummer": "10000309", "art": "Art.", "nummer": "1"},
]}


class Umgebung(unittest.TestCase):
    """Ein Zwischenspeicher mit zwei Gesamtfassungen (A älter und neuer), umfang.json und stand.json in einem Temp-Verzeichnis."""

    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        d = Path(cls.tmp.name)
        cache = d / "cache"
        cache.mkdir()
        (cache / "GF_10000001_2026-01-01.html").write_text("<html>alt</html>", encoding="utf-8")
        (cache / "GF_10000001_2026-12-13.html").write_text(GESETZ_A, encoding="utf-8")
        (cache / "GF_10001622_2026-12-13.html").write_text(GESETZ_B, encoding="utf-8")
        (cache / "GF_LrT_20000910_2026-12-13.html").write_text(gesamtfassung("TROG 2022", par("&#167; 1", "Eins.")), encoding="utf-8")
        (d / "umfang.json").write_text(json.dumps(UMFANG), encoding="utf-8")
        (d / "stand.json").write_text(json.dumps(STAND), encoding="utf-8")
        cls.bst = vg.Bestand([cache], d / "umfang.json", d / "stand.json")
        cls.a = cls.bst.gesetz("10000001")

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def kanten(self, von: str) -> list[tuple[str, str | None, str, bool]]:
        return [(k["art"], k["nach"], k["ziel"], k["sicher"]) for k in self.a["kanten"] if k["von"] == von]


class Zwischenspeicher(Umgebung):
    def test_neueste_fassung_und_landesrecht(self):
        self.assertEqual(self.bst.dateien["10000001"][1], "2026-12-13")
        self.assertIn("LrT_20000910", self.bst.dateien)
        self.assertEqual(self.a["fassung"], "2026-12-13")

    def test_abkuerzung_und_reihenfolge(self):
        self.assertEqual(vg.abkuerzung(GESETZ_B), "ABGB")
        self.assertEqual(vg.reihenfolge(GESETZ_B), ["p0", "p7", "p1295"])

    def test_finde(self):
        self.assertEqual(self.bst.finde("ABGB"), "10001622")
        self.assertEqual(self.bst.finde("10000001"), "10000001")
        self.assertEqual(self.bst.finde("TestG"), "10000001")
        self.assertIsNone(self.bst.finde("Gibtsnicht"))


class Namen(Umgebung):
    def suche(self, name: str, kreis: str = "Bund"):
        return self.bst.namen.suche(list(vg.normname(name)), kreis)

    def test_beugung(self):
        self.assertEqual(vg.normname("des Allgemeinen bürgerlichen Gesetzbuches"), vg.normname("Allgemeines bürgerliches Gesetzbuch"))
        self.assertEqual(vg.normwort("ASVG"), "asvg")       # Abkürzungen bleiben

    def test_namensformen(self):
        self.assertEqual(vg.namensformen("Raumordnungsgesetz 2022, Tiroler"), ["Tiroler Raumordnungsgesetz 2022"])
        self.assertEqual(vg.namensformen("Markenschutzgesetz 1970 – MSchG"), ["Markenschutzgesetz 1970 – MSchG", "Markenschutzgesetz 1970", "MSchG"])
        self.assertEqual(vg.namensformen("Umsatzsteuergesetz 1994 – Anhang (Binnenmarkt)"), ["Umsatzsteuergesetz 1994 – Anhang (Binnenmarkt)"])

    def test_laengster_treffer(self):
        self.assertEqual(self.suche("des Allgemeinen bürgerlichen Gesetzbuches gilt"), ("10001622", 3, ""))
        self.assertEqual(self.suche("ABGB")[0], "10001622")       # Kurzname aus dem Kopf der Gesamtfassung

    def test_jahreszahl(self):
        self.assertEqual(self.suche("EStG 1988")[:2], ("10004570", 2))
        self.assertEqual(self.suche("des Einkommensteuergesetzes")[0], "10004570")      # ohne Jahreszahl, eindeutig
        self.assertEqual(self.suche("des Aktiengesetzes 1965")[0], "10002070")          # Jahreszahl nur im Text
        self.assertIsNone(self.suche("EStG 1972")[0])                                   # andere Jahreszahl: nicht EStG 1988

    def test_land_vor_anderen(self):
        self.assertEqual(self.suche("des Tiroler Raumordnungsgesetzes")[0], "LrT_20000910")
        self.assertEqual(self.suche("TROG 2022", "Tirol")[0], "LrT_20000910")
        self.assertEqual(self.suche("Jagdgesetz 2004", "Tirol")[0], "LrT_20000999")
        self.assertEqual(self.suche("Jagdgesetz 2004", "Salzburg")[0], "LrSbg_20000999")
        gid, _, grund = self.suche("Jagdgesetz 2004", "Bund")
        self.assertIsNone(gid)
        self.assertTrue(grund.startswith("mehrdeutig"))

    def test_mehrdeutig_und_dominanz(self):
        gid, _, grund = self.suche("EMRK")
        self.assertEqual(gid, "10000308")                 # 60 gegen 3 Dokumente
        self.assertIn("größtes Gesetz", grund)
        gid, _, grund = self.suche("MSchG")
        self.assertIsNone(gid)                            # Markenschutz 127, Mutterschutz 60: kein klarer Vorrang
        self.assertTrue(grund.startswith("mehrdeutig"))

    def test_eu(self):
        self.assertEqual(vg.eu_ziel("der Verordnung (EU) 2016/679"), "Verordnung 2016/679")
        self.assertEqual(vg.eu_ziel("der delegierten Verordnung (EU) Nr. 2017/565"), "Verordnung 2017/565")
        self.assertEqual(vg.eu_ziel("der Richtlinie (EU) 2019/770"), "Richtlinie 2019/770")
        self.assertEqual(vg.eu_ziel("DSGVO"), "Verordnung (EU) 2016/679")
        self.assertIsNone(vg.eu_ziel("des ABGB"))


class Kanten(Umgebung):
    def test_intern_mit_genauer_stelle(self):
        self.assertEqual(self.kanten("p1/abs1"), [("intern", "10000001", "p2/abs1/z2", True)])

    def test_relativ_und_bereich(self):
        k = self.kanten("p1/abs2")
        self.assertIn(("selbst", "10000001", "p1/abs1", True), k)
        # „§§ 2 bis 5“ in der Reihenfolge des Gesetzes: § 4 gibt es nicht
        self.assertEqual([z for a, _, z, _ in k if a == "intern"], ["p2", "p3", "p5"])

    def test_anderes_gesetz(self):
        k = self.kanten("p1/abs3")
        self.assertEqual(k, [("extern", "10001622", "p7", True), ("extern", "10001622", "p1295", True)])

    def test_ziel_fehlt_name_unbekannt_eu(self):
        k = self.kanten("p1/abs4")
        self.assertIn(("intern", "10000001", "p9", False), k)        # § 9 gibt es nicht: unsicher
        self.assertIn(("unbekannt", None, "FremdG", False), k)
        self.assertIn(("eu", None, "Verordnung 2016/679/art6", True), k)
        self.assertEqual(self.a["unaufgeloest"], {"FremdG": 1})

    def test_gesetz_ueber_fremde_luecke(self):
        """„§ 2 Z 3, der Kündigung nach § 7 ABGB“: § 2 bekommt das ABGB nur unsicher (dort fehlt er auch)."""
        k = {(z, s) for a, n, z, s in self.kanten("p1/abs5")}
        self.assertIn(("p7", True), k)
        (k2,) = [x for x in self.a["kanten"] if x["von"] == "p1/abs5" and x["ziel"] == "p2/z3"]
        self.assertFalse(k2["sicher"])
        self.assertIn("Aufzählung", k2["grund"])

    def test_dieses_bundesgesetz_und_beleg(self):
        k = [x for x in self.a["kanten"] if x["von"] == "p5/abs1"]
        self.assertEqual([(x["art"], x["ziel"]) for x in k], [("intern", "p2"), ("intern", "p1/abs1")])
        self.assertEqual(k[1]["beleg"], "§ 1 Abs. 1")

    def test_kopf_ohne_kanten(self):
        self.assertFalse([x for x in self.a["kanten"] if x["von"].startswith("p0")])

    def test_ohne_zwischenspeicher_des_ziels(self):
        """Ein Zielgesetz, das nicht im Zwischenspeicher liegt: Kante bleibt, aber unsicher; ein Bereich bleibt ungeteilt."""
        roh = gesamtfassung("X", par("&#167; 1", absatz("1", "Nach §§ 3 bis 5 EStG 1988 und § 2 EStG 1988.")))
        ks, _ = vg.kanten(roh, "10000002", self.bst.namen, self.bst.ziel)
        self.assertEqual([(k["ziel"], k["sicher"]) for k in ks], [("p3-p5", False), ("p2", False)])
        self.assertTrue(all(k["nach"] == "10004570" for k in ks))

    def test_artikelgesetz(self):
        roh = gesamtfassung("Y", par("Art. 1 &#167; 1", absatz("1", "Siehe § 2.")), par("Art. 1 &#167; 2", absatz("1", "Zwei.")),
                            par("Art. 2", absatz("1", "Siehe Art. 1 § 1.")))
        ks, _ = vg.kanten(roh, "10000003", self.bst.namen, self.bst.ziel)
        self.assertEqual([(k["von"], k["ziel"], k["sicher"]) for k in ks],
                         [("art1p1/abs1", "art1p2", True), ("art2/abs1", "art1p1", True)])
        # § 2 gibt es in zwei Artikeln: „§ 2“ in Art. 2 meint den des eigenen Artikels
        roh = gesamtfassung("Z", par("Art. 1 &#167; 2", absatz("1", "Eins.")), par("Art. 2 &#167; 1", absatz("1", "Siehe § 2.")),
                            par("Art. 2 &#167; 2", absatz("1", "Zwei.")))
        ks, _ = vg.kanten(roh, "10000004", self.bst.namen, self.bst.ziel)
        self.assertEqual([(k["von"], k["ziel"], k["sicher"]) for k in ks], [("art2p1/abs1", "art2p2", True)])

    def test_zaehlung(self):
        z = vg.zaehlung([self.a])
        self.assertEqual(z["gesetze"], 1)
        self.assertEqual(z["kanten"]["unbekannt"], 1)
        self.assertIn(["10001622/p1295", 1], [list(x) for x in z["meist_zitiert"]])


if __name__ == "__main__":
    unittest.main()
