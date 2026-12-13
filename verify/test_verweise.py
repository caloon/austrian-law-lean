#!/usr/bin/env python3
"""Tests für tools/verweise.py (Verweise ins Leere im Text eines Bundesgesetzes). Ohne Netz, mit kleinen Fixtures.

    python3 verify/test_verweise.py

Kein Teil des Gates (lean.yml, check_sources.sh); das Werkzeug ist ein Hinweisgeber, die Tests halten nur
sein Verhalten fest. Jede RIS-Abfrage würde hier mit einem Fehler enden (`ris.get` ist gesperrt).
"""

import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))

import ris  # noqa: E402
import verweise as vw  # noqa: E402


def _kein_netz(url):
    raise AssertionError(f"Test darf nicht ins Netz: {url}")


ris.get = _kein_netz


# --- kleine Fixtures im Aufbau der „Gesamten Rechtsvorschrift“ des RIS --------------------------------------------

def par(nr: str, inhalt: str, ueberschrift: str = "", abschnitt: str = "") -> str:
    kopf = f'<h4 class="UeberschrG1 AlignCenter">{abschnitt}</h4>' if abschnitt else ""
    ueber = f'<h4 class="UeberschrPara AlignCenter">{ueberschrift}</h4>' if ueberschrift else ""
    return (f'<div class="documentContent"><h2 class="onlyScreenreader"> &#167; {nr} </h2>'
            f'<div id="M_TextContainer_{nr}" class="p embeddedContent"><h3 class="onlyScreenreader">Text</h3>'
            f'<div><div class="contentBlock">{kopf}{ueber}{inhalt}</div></div></div></div>')


def absatz(label: str, text: str) -> str:
    return ('<ol class="wai-absatz-list"><li><div class="content"><div class="Abs AlignJustify">'
            f'<span aria-hidden="true" class="Absatzzahl">({label})</span><span>{text}</span></div></div></li></ol>')


def aufzaehlung(label: str, text: str, ebene: int = 1) -> str:
    return (f'<ol class="wai-list"><li aria-level="{ebene}"><div class="SymE{ebene}"><div class="AufzaehlungE{ebene}">'
            f'<span aria-hidden="true"> {label}</span></div></div><div class="content">'
            f'<div class="AufzaehlungE{ebene} AlignJustify">{text}</div></div></li></ol>')


def ohne_absatzzahl(text: str) -> str:
    return f'<p class="Abs AlignJustify">{text}</p>'


GESETZ = "".join([
    # § 1 enthält die Verweise, die geprüft werden
    par("1", absatz("1", "Es gilt § 2 Abs. 1 Z 2 lit. b.")
        + absatz("2", "Siehe § 3, §§ 5 und 6 sowie § 9 Abs. 2.")
        + absatz("3", "Anders § 7 ABGB und § 8 dieses Bundesgesetzes.")
        + absatz("4", "Wie in den §§ 2 bis 3 und § 4a Abs. 1 Z 3a.")),
    par("2", absatz("1", "Erster Absatz mit Ziffern:") + aufzaehlung("1.", "eins") + aufzaehlung("2.", "zwei, davon")
        + aufzaehlung("a)", "erstens", 2) + aufzaehlung("b)", "zweitens", 2)
        + absatz("2", "Zweiter Absatz.")),
    par("3", ohne_absatzzahl("Ein einziger Absatz ohne Bezifferung.")),
    par("4a", absatz("1", "Eins.") + aufzaehlung("1.", "a") + aufzaehlung("3a.", "b")),
    par("5", absatz("1", "Fünf.")),
    par("6", absatz("1", "Sechs.")),
    par("8", absatz("1", "Acht. (Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 2/2000)")
        + absatz("2", "(Anm.: aufgehoben durch BGBl. I Nr. 1/2000)")),
    par("9", absatz("1", "Neun, verweist auf § 8 Abs. 2, § 8 Abs. 3 und § 3 Abs. 2.")),
])


class Zerlegen(unittest.TestCase):
    def test_gliederung(self):
        bs = {b.bezeichnung: b for b in vw.zerlegen(GESETZ)}
        self.assertEqual(set(bs), {"§ 1", "§ 2", "§ 3", "§ 4a", "§ 5", "§ 6", "§ 8", "§ 9"})
        p2 = bs["§ 2"]
        self.assertEqual([a.label for a in p2.absaetze], ["1", "2"])
        a1 = p2.abs_("1")
        self.assertEqual([z.label for z in a1.kinder if z.art == "z"], ["1", "2"])
        z2 = a1.finde("z", "2")
        self.assertEqual([x.label for x in z2.kinder if x.art == "lit"], ["a", "b"])

    def test_ohne_bezifferte_absaetze(self):
        p3 = {b.bezeichnung: b for b in vw.zerlegen(GESETZ)}["§ 3"]
        self.assertEqual(p3.absaetze, [])
        self.assertIn("einziger Absatz", p3.wurzel.text)


class Erkennen(unittest.TestCase):
    def test_normal(self):
        (v,) = vw.verweise_in("nach § 5 Abs. 2 Z 3 lit. a gilt")
        self.assertEqual(v.par, [("5", None)])
        self.assertEqual(v.abs, [("2", None)])
        self.assertEqual(v.z, [("3", None)])
        self.assertEqual(v.lit, [("a", None)])

    def test_buchstabenparagraph_und_ziffer_3a(self):
        (v,) = vw.verweise_in("§ 12a Abs. 1 Z 3a")
        self.assertEqual(v.par, [("12a", None)])
        self.assertEqual(v.z, [("3a", None)])

    def test_bereich_mit_bis(self):
        (v,) = vw.verweise_in("§§ 5 bis 7 gelten")
        self.assertEqual(v.par, [("5", "7")])
        (w,) = vw.verweise_in("nach § 4 Abs. 1 bis 3 gilt")
        self.assertEqual(w.abs, [("1", "3")])

    def test_aufzaehlung_der_paragraphen(self):
        (v,) = vw.verweise_in("die §§ 5 und 6 sowie 9")
        self.assertEqual([p for p, _ in v.par], ["5", "6", "9"])

    def test_aufzaehlung_der_absaetze(self):
        (v,) = vw.verweise_in("§ 5 Abs. 1, 2 und 4")
        self.assertEqual([a for a, _ in v.abs], ["1", "2", "4"])

    def test_artikel(self):
        (v,) = vw.verweise_in("nach Art. 44 Abs. 3")
        self.assertEqual(v.nur_artikel, [("44", None)])
        self.assertEqual(v.abs, [("3", None)])


class Gesetzesbezug(unittest.TestCase):
    def art(self, satz: str) -> str:
        v = vw.verweise_in(satz)[0]
        return vw.nach_gesetz(satz, v.gesetz_ende)[0]

    def test_dasselbe_gesetz(self):
        self.assertEqual(self.art("nach § 5 Abs. 2 gilt"), "dasselbe")
        self.assertEqual(self.art("nach § 5 dieses Bundesgesetzes gilt"), "dasselbe")
        self.assertEqual(self.art("im Sinn des § 5 Abs. 1 Z 2 lit. a ist"), "dasselbe")

    def test_andere_gesetze(self):
        self.assertEqual(self.art("nach § 5 ABGB gilt"), "anderes")
        self.assertEqual(self.art("nach § 5 des Allgemeinen bürgerlichen Gesetzbuches gilt"), "anderes")
        self.assertEqual(self.art("nach § 5 Abs. 2 EStG 1988 gilt"), "anderes")
        self.assertEqual(self.art("nach § 5 der Exekutionsordnung gilt"), "anderes")
        self.assertEqual(self.art("nach § 5 Abs. 1 Z 2 lit. a StVO 1960 gilt"), "anderes")

    def test_aufzaehlung_mit_gesetz_am_ende(self):
        self.assertEqual(self.art("die §§ 5 und 6 sowie 9 des ABGB gelten"), "anderes")


class Pruefen(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.zeilen = vw.pruefen(vw.zerlegen(GESETZ))

    def finde(self, fundstelle: str, verweis: str) -> dict:
        for z in self.zeilen:
            if z["fundstelle"] == fundstelle and z["verweis"] == verweis:
                return z
        self.fail(f"keine Zeile für {fundstelle}: {verweis}")

    def test_normal_existiert(self):
        self.assertEqual(self.finde("§ 1 Abs 2", "§ 3")["befund"], "existiert")
        self.assertEqual(self.finde("§ 1 Abs 4", "§§ 2 bis 3")["befund"], "existiert")
        self.assertEqual(self.finde("§ 1 Abs 4", "§ 4a Abs. 1 Z 3a")["befund"], "existiert")

    def test_fehlende_litera(self):
        # § 2 Abs 1 Z 2 hat nur lit a und b, hier „b“ vorhanden -> existiert
        self.assertEqual(self.finde("§ 1 Abs 1", "§ 2 Abs. 1 Z 2 lit. b")["befund"], "existiert")

    def test_fehlender_paragraph(self):
        z = self.finde("§ 1 Abs 2", "§ 9 Abs. 2")
        self.assertEqual(z["befund"], "existiert nicht")
        self.assertIn("Abs 2 fehlt", z["detail"])

    def test_aufzaehlung_mit_fehlendem_ziel(self):
        # §§ 5 und 6 gibt es; „§ 9 Abs. 2“ gibt es nicht; die Aufzählung wird je Ziel geprüft
        z = self.finde("§ 1 Abs 2", "§§ 5 und 6")
        self.assertEqual(z["befund"], "existiert")

    def test_andere_gesetze_werden_uebersprungen(self):
        z = self.finde("§ 1 Abs 3", "§ 7")
        self.assertEqual(z["befund"], "uebersprungen")
        z = self.finde("§ 1 Abs 3", "§ 8")
        self.assertEqual(z["befund"], "existiert")   # „dieses Bundesgesetzes“: dasselbe Gesetz

    def test_verweis_auf_aufgehobene_stelle(self):
        for ziel in ("§ 8 Abs. 2", "§ 8 Abs. 3"):    # Absatz entfallen / Anmerkung „Abs. 3 aufgehoben“
            z = self.finde("§ 9 Abs 1", ziel)
            self.assertEqual(z["befund"], "existiert nicht", ziel)
            self.assertTrue("aufgehoben" in z["detail"] or "entfallen" in z["detail"], z["detail"])

    def test_absatz_bei_paragraph_ohne_bezifferte_absaetze(self):
        # wie TEG § 21 Abs 2 -> „§ 13 Abs. 2“, wenn § 13 keine Absätze hat
        z = self.finde("§ 9 Abs 1", "§ 3 Abs. 2")
        self.assertEqual(z["befund"], "existiert nicht")
        self.assertIn("keine bezifferten Absätze", z["detail"])

    def test_zusammenfassung(self):
        z = vw.zusammenfassung(self.zeilen)
        self.assertEqual(z["uebersprungen"], 1)
        self.assertGreaterEqual(z["existiert nicht"], 2)
        self.assertGreaterEqual(z["existiert"], 5)


class Fehlalarme(unittest.TestCase):
    def test_uebergangsbestimmung_ist_nur_unsicher(self):
        html = (par("1", absatz("1", "Regel.") + absatz("2", "Weiter."))
                + par("2", absatz("1", "In der Fassung vor dem 1. Jänner 2020 galt § 1 Abs. 7."),
                      "Inkrafttreten und Übergangsbestimmungen"))
        zeilen = vw.pruefen(vw.zerlegen(html))
        (z,) = [x for x in zeilen if x["verweis"].startswith("§ 1 Abs. 7")]
        self.assertEqual(z["befund"], "unsicher")
        self.assertIn("Fehlalarm-Verdacht", z["einordnung"])

    def test_ohne_gesetz_keine_ausnahme(self):
        zeilen = vw.pruefen(vw.zerlegen(par("1", absatz("1", "Kein Verweis."))))
        self.assertEqual(zeilen, [])


class Kommandozeile(unittest.TestCase):
    def test_html_ohne_netz_exit_0(self):
        with tempfile.TemporaryDirectory() as d:
            datei = Path(d) / "gesetz.html"
            datei.write_text(GESETZ, encoding="utf-8")
            vor = ris._ABFRAGEN
            aus = io.StringIO()
            with contextlib.redirect_stdout(aus), contextlib.redirect_stderr(io.StringIO()):
                rc = vw.main(["--html", str(datei), "--json"])
            self.assertEqual(rc, 0)
            self.assertEqual(ris._ABFRAGEN, vor)    # keine Abfrage
            daten = json.loads(aus.getvalue())
            (eintrag,) = daten.values()
            self.assertEqual(eintrag["bestimmungen"], 8)
            self.assertGreaterEqual(eintrag["zusammenfassung"]["existiert nicht"], 2)

    def test_text_ausgabe(self):
        with tempfile.TemporaryDirectory() as d:
            datei = Path(d) / "gesetz.html"
            datei.write_text(GESETZ, encoding="utf-8")
            aus = io.StringIO()
            with contextlib.redirect_stdout(aus), contextlib.redirect_stderr(io.StringIO()):
                rc = vw.main(["--html", str(datei)])
            self.assertEqual(rc, 0)
            self.assertIn("[existiert nicht] § 1 Abs 2: »§ 9 Abs. 2«", aus.getvalue())


if __name__ == "__main__":
    unittest.main(verbosity=1)
