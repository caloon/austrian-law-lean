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


def gesetz(*teile: str) -> list[dict]:
    """Prüft ein Gesetz aus Paragraphen (`par(...)`) und gibt die Zeilen zurück."""
    return vw.pruefen(vw.zerlegen("".join(teile)))


def nicht_gefunden(zeilen: list[dict]) -> list[str]:
    return [f'{z["fundstelle"]}: {z["verweis"]}' for z in zeilen if z["befund"] == "existiert nicht"]


FUELL = [par(n, ohne_absatzzahl("Text.")) for n in ("3", "4", "5", "6", "16a", "103", "119", "120", "122a", "227", "243b", "267a", "340", "341")]


class FehlalarmQuellen(unittest.TestCase):
    """Jeder Test ist ein verkleinerter echter Fehlalarm aus der ersten Stichprobe (reviews/2026-12-13-verweise-stichprobe.md).
    Der Verweis ist in Ordnung, das Werkzeug soll ihn nicht als „existiert nicht“ melden."""

    # --- anderes Gesetz nicht erkannt ---------------------------------------------------------------------------
    def test_gesetz_am_ende_einer_aufzaehlung(self):   # UGB § 28
        t = ("Der Unternehmer hat in der Anmeldung die in § 3 Z 2 bis 4, 5, 8 und 16, gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 "
             "und § 4 Z 2 und 3 FBG genannten Tatsachen anzugeben.")
        self.assertEqual(nicht_gefunden(gesetz(par("28", ohne_absatzzahl(t)), par("3", ohne_absatzzahl("Eins.")))), [])

    def test_verweis_in_klammer_vor_dem_gesetz(self):   # GmbHG § 30g
        t = "einschließlich des Prozesses nach § 243b Abs. 10 (§ 267a Abs. 11) UGB und des Verfahrens"
        self.assertEqual(nicht_gefunden(gesetz(par("30g", ohne_absatzzahl(t)), par("243b", ohne_absatzzahl("Text.")))), [])

    def test_erlaeuterung_in_klammer_zwischen_verweisen(self):   # FSG § 10
        t = "die gemäß § 119 (in Landwirtschaftsschulen), § 120 (bei öffentlichen Dienststellen) oder § 122a KFG 1967 (als Lehrling) erteilt wurden"
        self.assertEqual(nicht_gefunden(gesetz(par("10", ohne_absatzzahl(t)), par("3", ohne_absatzzahl("Text.")))), [])

    def test_gesetz_mit_zwischentext(self):   # BAO § 153b
        t = "Versicherungsunternehmen im Sinne des § 5 Z 1 oder ein Rückversicherungsunternehmen im Sinne des § 5 Z 2 des Versicherungsaufsichtsgesetzes 2016"
        self.assertEqual(nicht_gefunden(gesetz(par("153b", ohne_absatzzahl(t)), par("5", ohne_absatzzahl("Text.")))), [])

    def test_gesetz_mit_gedankenstrich(self):   # StPO § 134: „E-Commerce–Gesetz – ECG“
        t = "eines Nutzers (§ 4 Z 13 TKG 2021 oder § 3 Z 4 E-Commerce–Gesetz – ECG, BGBl. I Nr. 152/2001)"
        self.assertEqual(nicht_gefunden(gesetz(par("134", ohne_absatzzahl(t)), par("3", ohne_absatzzahl("Text.")))), [])

    def test_sublit_und_klammer(self):   # EO § 291a: „(§ 293 Abs. 1 lit. a sublit. bb ASVG)“
        t = "den Ausgleichszulagenrichtsatz (§ 293 Abs. 1 lit. a sublit. bb ASVG) nicht übersteigt"
        self.assertEqual(nicht_gefunden(gesetz(par("291a", ohne_absatzzahl(t)))), [])

    def test_alte_schreibweise_mit_komma(self):   # UGB § 553: „§ 184, Abs. 3, der Reichsversicherungsordnung“
        t = "nur unter den Voraussetzungen des § 184, Abs. 3, der Reichsversicherungsordnung erfolgen"
        self.assertEqual(nicht_gefunden(gesetz(par("553", ohne_absatzzahl(t)))), [])

    def test_gesetz_in_der_einleitung_im_selben_text(self):   # ASVG § 360b
        t = ("Auf das Verfahren sind folgende Bestimmungen des AVG nicht anzuwenden: die §§ 1 bis 5 über die Zuständigkeit, § 18 Abs. 5 "
             "über Bescheiderledigungen, § 36a über Angehörige, die §§ 56 und 57 über Bescheide.")
        self.assertEqual(nicht_gefunden(gesetz(par("360b", ohne_absatzzahl(t)), par("3", ohne_absatzzahl("Text.")))), [])

    def test_gesetz_in_der_einleitung_der_ziffer(self):   # FSG § 4 Abs 6
        h = par("4", absatz("6", "Als schwerer Verstoß gelten")
                + aufzaehlung("1.", "Übertretungen folgender Bestimmungen der Straßenverkehrsordnung 1960 – StVO 1960, BGBl. Nr. 159:")
                + aufzaehlung("a)", "§ 4 Abs. 1 lit. a (Fahrerflucht),", 2) + aufzaehlung("b)", "§ 19 Abs. 7 (Vorrangverletzung);", 2))
        z = gesetz(h)
        self.assertEqual(nicht_gefunden(z), [])
        self.assertTrue(any(x["befund"] == "unsicher" and "Einleitung" in x["einordnung"] for x in z))

    def test_gesetz_am_satzende_hinter_vielen_angaben(self):   # KFG § 116 Abs 8a
        t = ("berechtigt, auf die Daten gemäß § 16a Abs. 1 Z 1 lit. a bis j, Z 3 lit. a bis c, Z 4 lit b und c, jedoch nur hinsichtlich "
             "Entziehung einer Lenkberechtigung, und Z 5 lit. a, b, d, e, f und g FSG der Antragsteller zuzugreifen")
        self.assertEqual(nicht_gefunden(gesetz(par("116", ohne_absatzzahl(t)))), [])

    # --- Gliederung falsch zerlegt ------------------------------------------------------------------------------
    def test_absatz_gehoert_zum_vorher_genannten_paragraphen(self):   # BAO § 228, ZPO § 507, AußStrG § 120
        for t in ("ist § 227 mit Ausnahme des Abs. 4 anzuwenden", "finden die Bestimmungen des §. 506 mit Ausnahme der unter Abs. 1 Z 1 und 2 angegebenen "
                  "Erfordernisse Anwendung", "§ 227 – ausgenommen Abs. 1 Z 4 und 5 – ist anzuwenden"):
            fuell = par("227", absatz("1", "Eins.") + "".join(aufzaehlung(f"{i}.", "x") for i in (1, 2, 3, 4, 5)) + absatz("2", "Zwei.") + absatz("4", "Vier."))
            z = gesetz(par("228", ohne_absatzzahl(t)), fuell, par("506", absatz("1", "x" ) + aufzaehlung("1.", "a") + aufzaehlung("2.", "b")))
            self.assertEqual(nicht_gefunden(z), [], t)

    def test_absatz_ohne_paragraph_bleibt_beim_eigenen_paragraphen(self):
        # kein Freibrief: „Abs. 4“ gibt es weder hier noch im vorher genannten Paragraphen
        z = gesetz(par("1", absatz("1", "Siehe § 2 und den Abs. 4.")), par("2", absatz("1", "Zwei.")))
        self.assertEqual(nicht_gefunden(z), ["§ 1 Abs 1: Abs. 4"])

    def test_absaetze_des_vorigen_paragraphen_in_langer_aufzaehlung(self):   # ArbVG § 128
        t = "sind die §§ 66 Abs. 1, 2, 3 erster und dritter Satz, 4 bis 6 und 8, 67 Abs. 1, 2 und 4, 68 Abs. 1, 2 erster Satz und Abs. 3, 70 erster Satz sowie 72 sinngemäß anzuwenden"
        pars = [par("66", "".join(absatz(str(i), "x") for i in (1, 2, 3, 4, 5, 6, 8))),
                par("67", "".join(absatz(str(i), "x") for i in (1, 2, 4))),
                par("68", "".join(absatz(str(i), "x") for i in (1, 2, 3))), par("70", ohne_absatzzahl("x")), par("72", ohne_absatzzahl("x"))]
        self.assertEqual(nicht_gefunden(gesetz(par("128", ohne_absatzzahl(t)), *pars)), [])

    def test_ausgelassenes_paragraphenzeichen(self):   # GlBG § 51, ASVG § 349
        pars = [par("46", absatz("1", "x") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b")), par("47", absatz("1", "x") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b")),
                par("340", absatz("1", "x")), par("341", ohne_absatzzahl("x")), par("343a", ohne_absatzzahl("x")), par("343c", ohne_absatzzahl("x"))]
        t1 = "im Fall des § 46 Abs. 1 Z 2 oder 47 Abs. 1 Z 2 auch gegenüber dem Arbeitgeber"
        t2 = "Hiebei finden die Bestimmungen der § 340 Abs. 1, 341 bis 343a und 343c sinngemäß Anwendung"
        self.assertEqual(nicht_gefunden(gesetz(par("51", ohne_absatzzahl(t1)), par("52", ohne_absatzzahl(t2)), *pars)), [])

    def test_ziffern_und_litera_in_aufzaehlung(self):   # UrhG § 76, UGB § 198, KFG § 122
        p57 = par("57", absatz("3a", "x") + aufzaehlung("1.", "a") + aufzaehlung("3a.", "b") + aufzaehlung("4.", "c"))
        p189 = par("189", absatz("1", "x") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b") + aufzaehlung("a)", "c", 2))
        t1 = "gelten die §§ 56, 57 Abs. 3a Z 1, 3a und 4, § 71 Abs. 3 entsprechend"
        t2 = "Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2 lit. a diese ansetzen"
        z = gesetz(par("76", ohne_absatzzahl(t1)), par("198", ohne_absatzzahl(t2)), par("56", ohne_absatzzahl("x")), par("71", absatz("3", "x")), p57, p189)
        self.assertEqual(nicht_gefunden(z), [])

    def test_anmerkungszeichen_unterbricht_aufzaehlung_nicht(self):   # StPO § 471
        t = "gelten §§ 233 bis 237, 286 Abs. 1 und 1a (Anm. 1), 287, 288 Abs. 2 Z 3 erster Satz, 289 sinngemäß (___________ Anm. 1: Art. 1 Z 75 lautet: „In § 471 wird …“)"
        pars = [par("233", ohne_absatzzahl("x")), par("237", ohne_absatzzahl("x")), par("287", ohne_absatzzahl("x")), par("289", ohne_absatzzahl("x")),
                par("286", absatz("1", "x") + absatz("1a", "x")), par("288", absatz("2", "x") + aufzaehlung("3.", "x"))]
        self.assertEqual(nicht_gefunden(gesetz(par("471", ohne_absatzzahl(t)), *pars)), [])

    def test_absatz_im_fliesstext(self):   # ArbVG § 110: „….Abs. 2b In börsenotierten Unternehmen …“; UrhG § 17: „(2) Einer …“ mitten im Text
        p110 = par("110", absatz("2a", "Eins.Abs. 2b In börsenotierten Unternehmen gilt. (Anm. 1)Abs. 2c In Unternehmen gemäß Abs. 2a und 2b gilt"))
        p17 = par("17", ohne_absatzzahl("Der Urheber hat das Recht. (2) Einer Rundfunksendung steht es gleich."))
        t = "nach § 110 Abs. 2b und Abs. 2c sowie § 17 Abs. 2 gilt"
        self.assertEqual(nicht_gefunden(gesetz(par("200", ohne_absatzzahl(t)), p110, p17)), [])

    def test_tabelle_und_bild_im_ziel(self):   # StVO § 52 Z 17a lit. a, KFG § 49 Abs 4 Z 5
        bild = ('<h4 class="ErlUeberschrL AlignJustify">17a. „GEH- UND RADWEG“</h4>'
                '<ol class="wai-list"><li aria-level="1"><div class="SymE1"><div class="AufzaehlungE1"><span aria-hidden="true"> a)</span></div></div>'
                '<div class="content"><div class="AufzaehlungE1">&nbsp;</div></div></li></ol>'
                '<p class="AbbildungoderObjekt"><img src="x.png" alt=""></p>')
        tab = par("49", absatz("4", "Kennzeichentafeln: <table><tr><td>Tabelle</td></tr></table>"))
        z = gesetz(par("52", bild), tab,
                   par("2", ohne_absatzzahl("gemäß § 52 Z 17a lit. a oder § 52 Z 17a lit. b und nach § 49 Abs. 4 Z 5")))
        self.assertEqual(nicht_gefunden(z), [])
        self.assertTrue(any("Bild oder Tabelle" in x["einordnung"] for x in z))


class FehlalarmQuellen2(unittest.TestCase):
    """Verkleinerte Fehlalarme aus der zweiten Stichprobe (30 andere Gesetze, vor den Änderungen des Schritts 2)."""

    def _ok(self, text: str, *pars: str, host: str = "200"):
        self.assertEqual(nicht_gefunden(gesetz(par(host, ohne_absatzzahl(text)), *pars)), [], text)

    def test_paragraph_mit_ziffer_im_namen(self):   # GewO § 365p: „§ 365m1 Abs. 2 Z 4“
        self._ok("haben Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) neben den Sorgfaltspflichten",
                 par("365m1", absatz("1", "x") + absatz("2", "y") + aufzaehlung("4.", "z")))

    def test_paragraphen_mit_f(self):   # GewO § 366: „(§§ 81f)“ meint § 81 und die folgenden
        self._ok("oder nach der Änderung betreibt (§§ 81f);", par("81", ohne_absatzzahl("x")))

    def test_gesetz_mit_bindestrich_im_kurznamen(self):   # BDG § 17, § 207p
        self._ok("gemäß § 6a Abs. 1 des Unv-Transparenz-G, im Fall der Z 1 innerhalb von zwei Monaten")
        self._ok("bei den Aufgaben gemäß § 55d Z 3 SchUG und § 52a Z 3 SchUG-BKV kommt ihr Vorgesetztenfunktion zu")

    def test_gesetz_vor_dem_paragraphen_mit_ausnahme(self):   # BDG § 105: „das AVG mit Ausnahme der §§ 2 bis 4, 12, 39 Abs. 2a, §§ 41, 42“
        self._ok("Auf das Verfahren ist das AVG mit Ausnahme der §§ 2 bis 4, 12, 39 Abs. 2a, §§ 41, 42, 44a bis 44g, 51, 57 anzuwenden")

    def test_fruehere_fassung(self):   # BDG § 248, GehG § 169g, ZustG § 28b
        self._ok("§ 213b Abs. 2 in der bis zum Tag der Kundmachung des Bundesgesetzes BGBl. I Nr. 87/2002 geltenden Fassung")
        self._ok("§ 113 in der Fassung der Dienstrechts-Novelle 2004, BGBl. I Nr. 176/2004, ist anzuwenden")
        self._ok("Die gemäß § 29 Abs. 2 Z 1 in der Fassung des Deregulierungsgesetzes 2017, BGBl. I Nr. 40/2017, gespeicherten Daten")

    def test_anlage_zur_kundmachung(self):   # BewG § 11
        self._ok("im Sinne des § 1 Abs. 1 Z 1 der Anlage 3 zur Kundmachung der Bundesregierung vom 13. Februar 1951, BGBl. Nr. 12")

    def test_absatz_einer_tarifpost(self):   # GebG § 3, § 6, § 11 (Gesamtlauf: 70 Fehlalarme in einem Gesetz)
        self._ok("abzüglich der im § 14 Tarifpost 6 Abs. 3 lit. d, Tarifpost 8 Abs. 10 und 11 angeführten Gebühren", par("14", ohne_absatzzahl("x")))
        self._ok("Gebühren (§ 14 Tarifpost 2 und Tarifpost 7 Abs. 1 Z 4 und Z 5) unterliegen", par("14", ohne_absatzzahl("x")))
        self._ok("der Tarifposten 5 Abs. 1 und Abs. 1a sowie 6 Abs. 1 und Abs. 2 des § 14 angeführten", par("14", ohne_absatzzahl("x")))
        vs = vw.verweise_in("§ 33 TP 17 Abs. 1 Z 1, eine Erhöhung")
        self.assertFalse(any(x.relativ for x in vs))
        # ein Absatz im folgenden Satz gehört wieder zum Paragraphen
        vs = vw.verweise_in("Gebühren nach Tarifpost 7 Abs. 1. Nach Abs. 2 gilt")
        self.assertEqual([x.text for x in vs if x.relativ], ["Abs. 2"])

    def test_tarif_paragraph_hat_absaetze_je_tarifpost(self):   # GebG § 14: „Abs. 1 Z 4“ meint den Absatz der Tarifpost
        tarif = par("14", ohne_absatzzahl("Tarifpost 1 Schriften. Tarifpost 2 Zeugnisse. Tarifpost 3 Anträge nach Abs. 1 Z 4 und Abs. 2 Z 1."))
        z = gesetz(tarif)
        self.assertEqual(nicht_gefunden(z), [])
        self.assertTrue(any(x["befund"] == "unsicher" and "Tarifpost" in x["detail"] for x in z))
        # ein gewöhnlicher Paragraph bleibt streng
        self.assertEqual(nicht_gefunden(gesetz(par("14", ohne_absatzzahl("Anträge nach Abs. 1 Z 4 sind frei.")))), ["§ 14: Abs. 1 Z 4"])

    def test_ziffern_ohne_listenzeichen(self):   # GrStG § 1 Abs. 2, VoGrG § 4 Abs. 2: „1.“ und „a)“ als Textanfang eines p.Abs
        html = par("1", absatz("2", "Steuergegenstände sind:")
                   + '<p class="Abs AlignJustify"><span aria-hidden="true">1.</span> <span aria-hidden="true">die Betriebe;</span></p>'
                   + '<p class="Abs AlignJustify"><span aria-hidden="true">2.</span> <span aria-hidden="true">die Grundstücke:</span></p>'
                   + '<p class="Abs AlignJustify"><span aria-hidden="true">a)</span> <span aria-hidden="true">Wohnungen,</span></p>'
                   + '<p class="Abs AlignJustify"><span aria-hidden="true">b)</span> <span aria-hidden="true">Gebäude.</span></p>')
        (b,) = vw.zerlegen(html)
        (a2,) = b.absaetze
        self.assertEqual([(k.label, k.art) for k in a2.kinder], [("1", "z"), ("2", "z")])
        self.assertEqual([(k.label, k.art) for k in a2.kinder[1].kinder], [("a", "lit"), ("b", "lit")])
        self.assertEqual(nicht_gefunden(gesetz(html, par("2", ohne_absatzzahl("nach § 1 Abs. 2 Z 2 lit. b")))), [])
        # „2. Mai“ am Anfang eines Absatzes ist keine Ziffer, wenn die Zählung nicht passt
        (c,) = vw.zerlegen(par("1", absatz("1", "Text:") + '<p class="Abs AlignJustify">2. Mai ist ein Feiertag.</p>'))
        self.assertEqual(c.absaetze[0].kinder, [])

    def test_ziffern_im_fliesstext(self):   # ORF-G § 3 Abs. 5, KAKuG § 57 Abs. 4: „1. …, 2. …, 3. …“ im laufenden Absatz
        ziel = par("3", absatz("5", "Zum Versorgungsauftrag zählt auch 1. die Veranstaltung von Teletext sowie 2. die Bereitstellung von "
                               "Angeboten und 3. die Zugänglichmachung der Programme."))
        z = gesetz(ziel, par("9", ohne_absatzzahl("nach § 3 Abs. 5 Z 2 und § 3 Abs. 5 Z 3 sowie § 3 Abs. 5 Z 4 und § 3 Abs. 5 Z 2 lit. b")))
        self.assertEqual(nicht_gefunden(z), ["§ 9: § 3 Abs. 5 Z 4"])   # Z 4 steht nicht im Text: bleibt ein Fund
        # eine Ziffer ohne die vorigen („2.“ ohne „1.“) ist keine Aufzählung im Fließtext
        z = gesetz(par("3", absatz("5", "Text mit 2. Punkt und mehr.")), par("9", ohne_absatzzahl("nach § 3 Abs. 5 Z 2")))
        self.assertEqual(nicht_gefunden(z), ["§ 9: § 3 Abs. 5 Z 2"])

    def test_gesetz_eines_landes_mit_kuerzel(self):   # Oö. LVBG: „§ 55 Z 8 Oö. LBG“, „§ 46a Oö. GG 2001“ (Gesamtlauf: über 20 Fehlalarme)
        self._ok("im Sinn des § 55 Z 8 Oö. LBG zur Kenntnis und der Pflicht des § 93 Oö. LBG und nach Maßgabe des § 46a Oö. GG 2001")
        self._ok("auf der Plattform (§ 39a Abs. 2 Oö. NSchG 2001) bereitzustellen")
        self.assertEqual(nicht_gefunden(gesetz(par("200", ohne_absatzzahl("nach § 55 Z 8 und § 93")))), ["§ 200: § 55 Z 8", "§ 200: § 93"])

    def test_dessen_paragraph(self):   # GSVG § 12
        self._ok("gilt dessen § 231, soweit dabei Versicherungszeiten nach dem Bauern-Sozialversicherungsgesetz zu berücksichtigen sind")

    def test_abkuerzung_mit_punkten(self):   # JN § 8: „§§ 480 bis 500 Z P. O.“
        self._ok("nach den Vorschriften der §§ 480 bis 500 Z P. O. entscheiden, wird die Stelle durch")

    def test_gesetz_im_vorigen_satzteil(self):   # GenG § 22, BWG § 63
        self._ok("so gelten die § 244 bis § 267c UGB, wobei § 267a nur auf Kreditgenossenschaften anzuwenden ist",
                 par("244", ohne_absatzzahl("x")), par("267c", ohne_absatzzahl("x")))
        self._ok("Die Bestimmungen des Dritten Buches des UGB über die Prüfung, mit Ausnahme des § 268 Abs. 3 zweiter Satz und dritter Satz und Abs. 4, sind anzuwenden")

    def test_artikel_mit_buchstabe(self):   # BWG § 21b: „Art. 129 Abs. 1 Buchstabe c, Abs. 1a und 3“
        vs = vw.verweise_in("gemäß Art. 124 Abs. 9, Art. 129 Abs. 1 Buchstabe c, Abs. 1a und 3, Art. 147 Abs. 5 der Verordnung (EU) Nr. 575/2013")
        self.assertEqual([x.text for x in vs], ["Art. 124 Abs. 9", "Art. 129 Abs. 1 Buchstabe c", "Abs. 1a und 3", "Art. 147 Abs. 5"])
        self.assertFalse(any(x.relativ for x in vs))   # „Abs. 1a und 3“ gehört zu Art. 129, nicht zum eigenen Paragraphen

    def test_artikel_eines_aenderungsgesetzes(self):   # UWG § 24: „(BGBl. Nr. 135/1983, Art. XVII § 3 Z 3)“
        self._ok("Voraussetzungen nicht zutreffen. (BGBl. Nr. 135/1983, Art. XVII § 3 Z 3)")

    def test_zweiter_tatbestand(self):   # SPG § 42a: „(§ 395 zweiter Tatbestand des Allgemeinen bürgerlichen Gesetzbuches)“
        self._ok("Eigentum an dem Fund (§ 395 zweiter Tatbestand des Allgemeinen bürgerlichen Gesetzbuches), ist ihm dieser")

    def test_ziffern_bis_und_3b(self):   # SPG § 91c: „§ 53 Abs. 3a Z 2 bis 4 und 3b“
        self._ok("über Auskunftsverlangen (§ 53 Abs. 3a Z 2 bis 4 und 3b), die Information Betroffener (§ 53 Abs. 3c)",
                 par("53", absatz("3a", "x") + aufzaehlung("2.", "a") + aufzaehlung("3.", "b") + aufzaehlung("4.", "c") + absatz("3b", "y") + absatz("3c", "z")))

    def test_tippfehler_abs_22_fuer_paragraph_22(self):   # AktG § 29: „§ 16 Abs. 2 und 22“ (gemeint § 16 Abs. 2 und § 22)
        self._ok("die Satzung und die Urkunden gemäß § 16 Abs. 2 und 22;", par("16", absatz("1", "x") + absatz("2", "y")), par("22", ohne_absatzzahl("x")))

    def test_absaetze_mit_ziffer_in_langer_aufzaehlung(self):   # BWG § 99c: „§§ 98 Abs. 1, Abs. 1b, …, Abs. 2 Z 7 und 11, Abs. 5, Abs. 5a oder § 99“
        p98 = par("98", "".join(absatz(a, "x") for a in ("1", "1b", "1c", "1d")) + absatz("2", "y") + aufzaehlung("7.", "a") + aufzaehlung("11.", "b")
                  + absatz("5", "x") + absatz("5a", "x"))
        self._ok("ein Verstoß gemäß §§ 98 Abs. 1, Abs. 1b, Abs. 1c, Abs. 1d, Abs. 2 Z 7 und 11, Abs. 5, Abs. 5a oder § 99 Abs. 1 Z 3 oder 4 begeht",
                 p98, par("99", absatz("1", "x") + aufzaehlung("3.", "a") + aufzaehlung("4.", "b")))

    def test_bis_bereich_mit_tippfehler_20(self):   # UWG § 34: „mit Ausnahme des § 16 Abs. 1 und 20 bis 26“
        self._ok("Die §§ 14 bis 18 mit Ausnahme des § 16 Abs. 1 und 20 bis 26 sind entsprechend anzuwenden",
                 par("14", ohne_absatzzahl("x")), par("18", ohne_absatzzahl("x")), par("16", absatz("1", "x")),
                 *[par(str(n), ohne_absatzzahl("x")) for n in range(20, 27)])

    def test_absatz_nach_massgabe_gehoert_zum_paragraphen_am_satzanfang(self):   # BDG § 134a, GehG § 132
        p117 = par("117", absatz("1", "x") + absatz("2", "y") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b") + aufzaehlung("3.", "c"))
        p92 = par("92", absatz("1", "x") + absatz("2", "Monatsbezug"))
        self._ok("§ 117 ist mit den Maßgaben anzuwenden, dass in Abs. 2 Z 1 und 2 an die Stelle des Monatsbezugs gemäß § 92 Abs. 2 jeweils der Ruhebezug "
                 "und in Abs. 2 Z 3 an die Stelle der Entlassung der Verlust tritt.", p117, p92)
        p100 = par("100", absatz("5", "x") + aufzaehlung("1.", "a") + absatz("6", "y"))
        self._ok("§ 100 ist auf Beamte mit der Abweichung anzuwenden, daß an die Stelle der Bezugnahmen auf Militärpersonen Bezugnahmen auf Beamte treten, "
                 "im Abs. 5 Z 1 an die Stelle der Funktionszulage die Heeresdienstzulage tritt und bei der Anwendung des Abs. 6 die Vergütung nach § 112 gebührt",
                 p100, par("112", ohne_absatzzahl("x")))

    def test_absatz_in_ziffer_unter_einleitung_mit_abweichung(self):   # GehG § 132 Z 2 und Z 3
        host = par("132", ohne_absatzzahl("§ 100 ist auf Beamte mit der Abweichung anzuwenden, daß") + aufzaehlung("1.", "Bezugnahmen treten,")
                   + aufzaehlung("2.", "im Abs. 5 Z 1 tritt die Heeresdienstzulage an die Stelle und") + aufzaehlung("3.", "bei der Anwendung des Abs. 6 gebührt die Vergütung"))
        p100 = par("100", absatz("5", "Zu berücksichtigen:") + aufzaehlung("1.", "a") + absatz("6", "y"))
        self.assertEqual(nicht_gefunden(gesetz(host, p100)), [])

    def test_litera_in_ebene_der_ziffer(self):   # UmgrStG § 4 Z 1: „a)“ eingerückt, „b)“ bis „d)“ in der Ebene der Ziffer
        p4 = par("4", aufzaehlung("1.", "") + aufzaehlung("a)", "x", 2) + aufzaehlung("b)", "y", 1) + aufzaehlung("c)", "z", 1)
                 + aufzaehlung("d)", "w", 1) + aufzaehlung("2.", "v"))
        self._ok("Für Verluste ist § 4 Z 1 lit. a, c und d anzuwenden.", p4)

    def test_ziffer_1_am_anfang_des_absatzes(self):   # GrEStG § 7 Abs 1: „1. a) Ein Erwerb gilt als …“ steht ohne eigenen Ziffernknoten im Absatz
        p7 = par("7", absatz("1", "1. a) Ein Erwerb gilt als unentgeltlich.") + aufzaehlung("b)", "x", 2) + aufzaehlung("c)", "y", 2)
                 + aufzaehlung("2.", "z") + aufzaehlung("3.", "w"))
        self._ok("bei unentgeltlichen Erwerbsvorgängen gemäß § 7 Abs. 1 Z 1 lit. b und c;", p7)


class BekannteFunde(unittest.TestCase):
    """Regression: diese echten Funde müssen weiter als „existiert nicht“ gemeldet werden."""

    def test_teg_paragraph_ohne_absaetze(self):   # TEG § 21 Abs 2 und § 23 Abs 2 -> „§ 13 Abs. 2“ (Issue #909)
        z = gesetz(par("13", ohne_absatzzahl("Der Text ohne bezifferte Absätze.")),
                   par("21", absatz("1", "Eins.") + absatz("2", "Zwei nach § 13 Abs. 2 gilt.")))
        self.assertEqual(nicht_gefunden(z), ["§ 21 Abs 2: § 13 Abs. 2"])

    def test_arbvg_237_abs_4_ohne_ziffern(self):   # Ziffern stehen in Abs 5
        z = gesetz(par("237", absatz("4", "Die Mitgliedschaft beginnt mit der Bekanntgabe.") + absatz("5", "Die Mitgliedschaft endet, wenn")
                       + aufzaehlung("1.", "die Tätigkeitsdauer endet;") + aufzaehlung("2.", "das Mitglied zurücktritt;")
                       + absatz("6", "In den Fällen des Abs. 4 Z 2 bis 5 ist § 223 Abs. 3 anzuwenden.")),
                   par("223", absatz("3", "x")))
        self.assertEqual(nicht_gefunden(z), ["§ 237 Abs 6: Abs. 4 Z 2 bis 5"])

    def test_aussstrg_131a_ohne_absaetze(self):   # § 131a hat nur Z 1 und Z 2
        z = gesetz(par("131a", ohne_absatzzahl("Dieser Abschnitt regelt") + aufzaehlung("1.", "das Verfahren") + aufzaehlung("2.", "die Durchsetzung")),
                   par("131c", absatz("1", "Anerkennung einer Maßnahme zum Schutz eines Erwachsenen (§ 131a Abs. 2) und mehr.")))
        self.assertEqual(nicht_gefunden(z), ["§ 131c Abs 1: § 131a Abs. 2"])

    def test_stvo_95_verweist_auf_94_abs_3(self):
        z = gesetz(par("94", ohne_absatzzahl("Behörde im Sinne dieses Bundesgesetzes ist") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b") + aufzaehlung("3.", "c")),
                   par("95", absatz("2", "Die Aufgaben dürfen nicht auf die Gemeinde (§ 94 Abs. 3) übertragen werden.")))
        self.assertEqual(nicht_gefunden(z), ["§ 95 Abs 2: § 94 Abs. 3"])

    def test_epg_19_verweist_auf_5_abs_1_z_3(self):
        z = gesetz(par("5", absatz("1", "Verbote:") + aufzaehlung("1.", "a") + aufzaehlung("2.", "b")),
                   par("19", absatz("2", "Nichtig, wenn sie den Verboten des § 5 Abs. 1 Z 3 zuwider begründet worden ist.")))
        self.assertEqual(nicht_gefunden(z), ["§ 19 Abs 2: § 5 Abs. 1 Z 3"])

    def test_ein_wirklich_fehlender_absatz_trotz_aufzaehlung(self):
        z = gesetz(par("1", ohne_absatzzahl("gelten § 340 Abs. 1, 341 bis 343a und § 9 Abs. 5")), par("340", absatz("1", "x")),
                   par("341", ohne_absatzzahl("x")), par("343a", ohne_absatzzahl("x")), par("9", absatz("1", "x")))
        self.assertEqual(nicht_gefunden(z), ["§ 1: § 9 Abs. 5"])

    def test_bdg_152c_abs_9_hat_keine_ziffer_trotz_gesetz_davor(self):   # Abs. 9 Z 1 nach „§ 91 des Gehaltsgesetzes 1956“ (Schritt 2, neuer Fund)
        host = par("152c", absatz("9", "Einer Militärperson gebührt.") + absatz("11", "Eine Militärperson bleibt, wenn sie") + aufzaehlung("1.", "betraut ist")
                   + absatz("14", "Eine Einstufung in eine der im § 91 des Gehaltsgesetzes 1956 angeführten Funktionsgruppen, der sie vor der Betrauung "
                            "mit einem im Abs. 9 Z 1 angeführten Arbeitsplatz angehört hat, darf dabei nur mit Zustimmung unterschritten werden."))
        self.assertEqual(nicht_gefunden(gesetz(host)), ["§ 152c Abs 14: Abs. 9 Z 1"])

    def test_ziffer_fehlt_trotz_fehlender_ziffernvorgaenger(self):   # „Z 2 bis 4 und 3b“ soll nicht mehr jede fehlende Ziffer verdecken
        z = gesetz(par("1", ohne_absatzzahl("siehe § 2 Abs. 1 Z 2 bis 4 und 7.")), par("2", absatz("1", "x") + aufzaehlung("2.", "a") + aufzaehlung("3.", "b") + aufzaehlung("4.", "c")))
        self.assertEqual(nicht_gefunden(z), ["§ 1: § 2 Abs. 1 Z 2 bis 4 und 7"])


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
