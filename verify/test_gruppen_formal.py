#!/usr/bin/env python3
"""Offline-Tests für `tools/gruppen_formal.py` (Gruppen kleiner Vorschriften als Schema und Instanzen).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek:
    python3 verify/test_gruppen_formal.py

Die Muster werden an echten Texten aus dem RIS geprüft (Ingress, § 1 und Schlussbestimmungen der Verordnungen „Akademischer
Grad …“, Art. 1 der Genehmigungen des Bundesrechnungsabschlusses, die Verordnungen über Notarstellen; RIS, CC BY 4.0, abgerufen am 16. 12. 2026), dazu der Fall, dass
ein Muster nicht trifft (Ergebnis `None`, nie geraten), und die Erzeugung der Lean-Daten aus einer Quelle im Speicher.
"""
from __future__ import annotations

import contextlib
import io
import re
import sys
import unittest
from datetime import date, timedelta
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gruppen_formal as gf  # noqa: E402

# --- echte Texte ---------------------------------------------------------------------------------------------------------

INGRESS_DUK = ("Verordnung der Bundesministerin für Bildung, Wissenschaft und Kultur über den akademischen Grad „Master of Arts“ "
               "StF: BGBl. II Nr. 145/2005 Auf Grund des § 3 Abs. 4 des Bundesgesetzes über die Errichtung des Universitätszentrums "
               "für Weiterbildung mit der Bezeichnung Donau-Universität Krems (DUK-Gesetz), BGBl. Nr. 269/1994, in der Fassung des "
               "Bundesgesetzes BGBl. I Nr. 128/1998 in Verbindung mit § 26 Abs. 1 des Bundesgesetzes über die Studien an "
               "Universitäten (Universitäts-Studiengesetz – UniStG), BGBl. I Nr. 48/1997, zuletzt geändert durch das Bundesgesetz "
               "BGBl. I Nr. 121/2002, wird verordnet:")
INGRESS_UNISTG_UND_DUK = ("Gemäß § 26 Abs. 1 des Bundesgesetzes über die Studien an den Universitäten (Universitäts-Studiengesetz – "
                          "UniStG), BGBl. I Nr. 48/1997, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 167/1999, und § 3 Abs. 4 "
                          "des Bundesgesetzes über die Errichtung des Universitätszentrums für Weiterbildung mit der Bezeichnung "
                          "Donau-Universität Krems (DUK-Gesetz), BGBl. Nr. 269/1994, in der Fassung des Bundesgesetzes BGBl. I Nr. "
                          "128/1998 wird verordnet:")
INGRESS_ZWEI_PARAGRAPHEN = ("Gemäß § 26 Abs. 1 und § 79a Abs. 1 des Bundesgesetzes über die Studien an den Universitäten "
                            "(Universitäts-Studiengesetz – UniStG), BGBl. I Nr. 48/1997, zuletzt geändert durch das Bundesgesetz "
                            "BGBl. I Nr. 105/2001, wird verordnet:")
INGRESS_KURZ = "Gemäß § 26 Abs. 1 UniStG, BGBl. I Nr. 48/1997, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 142/2000, wird verordnet"
INGRESS_UNBEKANNT = "Gemäß § 5 des Bundesgesetzes über etwas Unbekanntes, BGBl. I Nr. 1/2001, wird verordnet:"

PARA1_DUK = ("§ 1. Die oder der Vorsitzende des Kollegiums der Donau-Universität Krems hat an Absolventinnen und Absolventen des "
             "Universitätslehrganges „Finance“ den akademischen Grad „Master of Advanced Studies (Finance)“, abgekürzt „MAS“, zu "
             "verleihen.")
PARA1_ZUSATZ = ("§ 1. Die oder der Vorsitzende des Kollegiums der Donau-Universität Krems hat den Absolventinnen und Absolventen des "
                "Universitätslehrgangs „Traditionelle Chinesische Medizin“ (MSc) der Donau-Universität Krems den akademischen Grad "
                "„Master of Science“ (Traditional Chinese Medicine), abgekürzt „MSc“, zu verleihen.")
PARA1_OHNE_LEHRGANG_NAME = ("§ 1. Die oder der Vorsitzende des Kollegiums der Donau-Universität Krems hat an die Absolventinnen und "
                            "Absolventen des Aufbaustudiums für Europarecht (EURO-JUS) der Donau-Universität Krems den akademischen "
                            "Grad „Master of Laws“, abgekürzt „LL.M.“, zu verleihen.")
PARA1_ZWEI_EINRICHTUNGEN = ("§ 1. Die oder der Vorsitzende der Interuniversitären Kommission für das Interuniversitäre Institut der "
                            "Universitäten Klagenfurt, Wien, Innsbruck und Graz hat an die Absolventinnen und Absolventen des "
                            "Universitätslehrganges „Politische Bildung (MAS)“ den akademischen Grad „Master of Advanced Studies "
                            "(Civic Education)“, abgekürzt „MAS“, zu verleihen.")
PARA4_ERSETZT = ("§ 4. Die Verordnung über den akademischen Grad „Master of Advanced Studies (Solar Architecture)“, BGBl. II Nr. "
                 "147/1999, tritt mit Ablauf des 31. März 2003 außer Kraft.")
PARA2_INKRAFT = "§ 2. Diese Verordnung tritt mit 1. Jänner 2003 in Kraft."

ART1_2025 = ("Dem vom Rechnungshof dem Nationalrat vorgelegten Bundesrechnungsabschluss für das Jahr 2025 wird die Genehmigung "
             "erteilt.")
ART1_1993 = ("Dem vom Rechnungshof dem Nationalrat vorgelegten Bundesrechnungsabschluß für das Jahr 1993 wird die Genehmigung "
             "erteilt.")


# Hundertsätze der Kaufkraftausgleichszulagen (RIS, Art. 1 und Ingress, gekürzt auf wenige Dienstorte; Wortlaut sonst unverändert)
KK_2007 = ("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - August 2007 BGBl. II Nr. 208/2007 Art. 1 "
           "23.08.2007 Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von "
           "Kaufkraftzulagen nach § 21b Abs. 1 GehG für den Monat August 2007 jeweils wie folgt festgesetzt: Abidjan "
           "........................................................ 25 Abu Dhabi ...................................................... – "
           "Yverdon-les-Bains .............................................. 12 Zürich ......................................................... 15")
KK_2026 = ("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und "
           "Vertragsbedienstete des Bundes – November 2026 BGBl. II Nr. 319/2026 V Art. 1 06.11.2026 63/02 Gehaltsgesetz 1956 Für "
           "nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen nach "
           "§ 21b Abs. 1 GehG für den Monat November 2026 wie folgt festgesetzt: Abu Dhabi 1   Damaskus –   Luxemburg 7   San Francisco 22 "
           "Abuja –   Den Haag 10   Ho Chi Minh City –   Sankt Petersburg 2 06.11.2026 20013327 NOR40281710")
KK_STRICH_ASCII_NBSP = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
                        "nach § 21b Abs. 1 GehG für den Monat Juni 2008 wie folgt festgesetzt: Ferney–Voltaire 9 Toronto 4 Warschau - \xa0 \xa0 "
                        "Tiflis - Tripolis - Washington -")
KK_OHNE_WERT = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
                "nach § 21b Abs. 1 GehG für den Monat Februar 2008 wie folgt festgesetzt: Wilna - Yverdon-les-Bains 16 Zürich")
KK_BILD = ("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - Februar 2010 BGBl. II Nr. 37/2010 Art. 1 "
           "29.01.2010 Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
           "nach §\xa021b Abs.\xa01 GehG für den Monat Februar 2010 wie folgt festgesetzt:")
# Echte Textproben (RIS), gekürzt auf wenige Dienstorte: Mai 2008 (BGBl. II Nr. 135/2008, Unterschrift „Plassnik“ vor der Tabelle, Abidjan fehlt als
# eigener Name) und Juni 2009 (BGBl. II Nr. 170/2009, bei London steht kein Wert, im authentischen BGBl 4).
KK_MAI_2008_PLASSNIK = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
                        "nach § 21b Abs. 1 GehG für den Monat Mai 2008 jeweils wie folgt festgesetzt: Plassnik Abidjan 25 Abu Dhabi - Abuja - "
                        "Addis Abeba - Agram 2 Albacete 2 Algier - Amman - Ankara - Astana - Athen 6")
KK_JUNI_2009_LONDON = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
                       "nach § 21b Abs. 1 GehG für den Monat Juni 2009 wie folgt festgesetzt: Abu Dhabi – Damaskus – Los Angeles – "
                       "Chisinau – Lima – Rabat – \xa0 \xa0 Confignon 23 Lissabon 5 Riga 12 \xa0 \xa0 Dakar 20 London \xa0 Rio de Janeiro 5")
KK_ANDERE = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
             "nach § 21b Abs. 1 GehG für den Monat Juli 2009 wie folgt festgesetzt: Abidjan 25 Abu Dhabi - Dakar 20 London 4 "
             "Rio de Janeiro 5 Riga 12")
KK_ANDERE_2 = ("Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von Kaufkraftausgleichszulagen "
               "nach § 21b Abs. 1 GehG für den Monat August 2009 wie folgt festgesetzt: Abidjan 24 Abu Dhabi - Dakar 20 London 4 "
               "Rio de Janeiro 5 Mezőberény 3")
KK_KOPF = ("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und "
           "Vertragsbedienstete des Bundes – November 2026 BGBl. II Nr. 319/2026 V § 0 06.11.2026 63/02 Gehaltsgesetz 1956 Verordnung der "
           "Bundesministerin für europäische und internationale Angelegenheiten über die Festsetzung von Hundertsätzen für die Bemessung "
           "von Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und Vertragsbedienstete des Bundes StF: BGBl. II Nr. 319/2026 "
           "Auf Grund des § 21b Abs. 2 und 3 des Gehaltsgesetzes 1956 (GehG), BGBl. Nr. 54, zuletzt geändert durch das Bundesgesetz BGBl. I "
           "Nr. 22/2026, wird im Einvernehmen mit dem Bundeskanzler verordnet:")
KK_KURZTITEL = ("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und "
                "Vertragsbedienstete des Bundes – November 2026")


def fake_doc(nor: str, bez: str, organ: str, inkraft: str, kurztitel: str, titel: str = "", gesetzesnummer: str = "1") -> dict:
    """Ein Datensatz wie ihn das RIS liefert (nur die Felder, die `doc_felder` liest)."""
    return {"Data": {"Metadaten": {"Technisch": {"ID": nor}, "Bundesrecht": {
        "Kurztitel": kurztitel, "Titel": titel,
        "BrKons": {"ArtikelParagraphAnlage": bez, "Kundmachungsorgan": organ, "Inkrafttretensdatum": inkraft,
                   "Gesetzesnummer": gesetzesnummer}}}}}


class FakeQuelle(gf.Quelle):
    """Eine Quelle im Speicher: kein Zwischenspeicher, kein Netz."""

    def __init__(self, docs: dict[str, list[dict]], texte: dict[str, str], bgbl: dict[tuple[str, int], dict] | None = None,
                 normen: dict[tuple[str, str, str], list[dict]] | None = None) -> None:
        super().__init__(holen=False)
        self._docs, self._texte, self._bgbl, self._normen = docs, texte, bgbl or {}, normen or {}

    def norm_fassung(self, gesetzesnummer: str, paragraph: str, datum: str) -> list[dict]:
        return self._normen.get((gesetzesnummer, paragraph, datum), [])

    def bestimmungen(self, gesetzesnummer: str, land: str | None = None) -> list[dict]:
        return self._docs[gesetzesnummer if land is None else f"{land}:{gesetzesnummer}"]

    def text(self, nor: str, url: str | None = None) -> str:
        return self._texte[nor]

    def bgbl_auth(self, nummer: str, jahr: int, teil: str = "I") -> dict | None:
        return self._bgbl.get((nummer, jahr))

    def bgbl_stueck_oder_nichts(self, nr: int, jahr: int, teil: str = "") -> str | None:
        return getattr(self, "_stuecke", {}).get((nr, jahr, teil))


class TestHilfen(unittest.TestCase):
    def test_kundmachung(self) -> None:
        self.assertEqual(gf.kundmachung("BGBl. II Nr. 18/2000"), ("II", 18, 2000))
        self.assertEqual(gf.kundmachung("BGBl. I Nr. 83/2026"), ("I", 83, 2026))
        self.assertEqual(gf.kundmachung("BGBl. Nr. 211/1995"), ("", 211, 1995))
        self.assertIsNone(gf.kundmachung("LGBl. Nr. 1/2000"))
        self.assertIsNone(gf.kundmachung("BGBl. II Nr. 18/2000 und 19/2000"))

    def test_lean_ausgabe(self) -> None:
        self.assertEqual(gf.lean_datum("2026-10-02"), "some ⟨2026, 10, 2⟩")
        self.assertEqual(gf.lean_datum(None), "none")
        self.assertEqual(gf.lean_string('a"b\\c'), '"a\\"b\\\\c"')
        self.assertEqual(gf.lean_option_string(None), "none")
        self.assertEqual(gf.lean_option_nat(3), "some 3")


class TestRechnungsabschluss(unittest.TestCase):
    def test_jahr_aus_art1(self) -> None:
        self.assertEqual(gf.RA_ART1.search(ART1_2025).group(1), "2025")
        self.assertEqual(gf.RA_ART1.search(ART1_1993).group(1), "1993")   # alte Schreibweise „Bundesrechnungsabschluß“
        self.assertIsNone(gf.RA_ART1.search("Dem Bundesrechnungsabschluss für das Jahr 2025 wird zugestimmt."))

    def test_titel(self) -> None:
        self.assertEqual(gf.RA_TITEL.match("Genehmigung des Bundesrechnungsabschlusses für das Jahr 2007").group(1), "2007")
        self.assertIsNone(gf.RA_TITEL.match("Genehmigung des Bundesrechnungsabschlusses für die Jahre 2007 und 2008"))

    def quelle(self, jahr_text: str, kurztitel: str) -> FakeQuelle:
        organ = "BGBl. I Nr. 83/2026"
        docs = [fake_doc("NOR2", "Art. 1", organ, "2026-10-02", kurztitel, gesetzesnummer="20013306"),
                fake_doc("NOR1", "§ 0", organ, "2026-10-02", kurztitel, gesetzesnummer="20013306")]
        return FakeQuelle({"20013306": docs}, {"NOR2": jahr_text, "NOR1": "Titel"},
                          {("83", 2026): {"Ausgabedatum": "2026-10-01", "DatumNationalrat": "2026-09-23"}})

    def test_abschluss_sicher(self) -> None:
        offen: list[str] = []
        q = self.quelle(ART1_2025, "Genehmigung des Bundesrechnungsabschlusses für das Jahr 2025")
        a = gf.abschluss(q, gf.Eintrag("20013306", "x"), offen)
        self.assertEqual((a.jahr, a.teil, a.nr, a.bgbl_jahr), (2025, "I", 83, 2026))
        self.assertEqual((a.inkraft, a.ausgabe, a.beschluss), ("2026-10-02", "2026-10-01", "2026-09-23"))
        self.assertEqual((a.nor, a.nor_titel), ("NOR2", "NOR1"))
        self.assertEqual(offen, [])

    def test_abschluss_jahr_widerspricht_sich(self) -> None:
        """Titel und Wortlaut nennen verschiedene Jahre: das Jahr wird nicht geraten."""
        offen: list[str] = []
        q = self.quelle(ART1_2025, "Genehmigung des Bundesrechnungsabschlusses für das Jahr 2024")
        a = gf.abschluss(q, gf.Eintrag("20013306", "x"), offen)
        self.assertIsNone(a.jahr)
        self.assertTrue(any("Finanzjahr nicht sicher" in o for o in offen))

    def test_abschluss_vor_2004_ohne_ausgabedatum(self) -> None:
        offen: list[str] = []
        organ = "BGBl. Nr. 211/1995"
        k = "Genehmigung des Bundesrechnungsabschlusses für das Jahr 1993"
        q = FakeQuelle({"1": [fake_doc("N2", "Art. 1", organ, "1995-03-25", k), fake_doc("N1", "§ 0", organ, "1995-03-25", k)]},
                       {"N2": ART1_1993, "N1": ""})
        a = gf.abschluss(q, gf.Eintrag("1", "x"), offen)
        self.assertEqual((a.jahr, a.teil, a.ausgabe, a.beschluss), (1993, "", None, None))
        self.assertTrue(any("vor 2004" in o for o in offen))

    def test_lean_datei(self) -> None:
        q = self.quelle(ART1_2025, "Genehmigung des Bundesrechnungsabschlusses für das Jahr 2025")
        a = gf.abschluss(q, gf.Eintrag("20013306", "x"), [])
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20013306", "x")]):
            text = gf.rechnungsabschluesse_lean(q, [])
        self.assertIn("erzeugt von tools/gruppen_formal.py, nicht von Hand ändern", text)
        self.assertIn("jahr := some 2025", text)
        self.assertIn("bgbl := ⟨BglTeil.i, 83, 2026⟩", text)
        self.assertIn("ausgabe := some ⟨2026, 10, 1⟩", text)
        self.assertEqual(a.jahr, 2025)


class TestGrundlagen(unittest.TestCase):
    def test_duk_und_unistg_hintereinander(self) -> None:
        g = gf.grundlagen_aus_ingress(INGRESS_DUK)
        self.assertEqual([(x.gesetz, x.paragraph, x.absatz) for x in g], [("DUK-G", "3", 4), ("UniStG", "26", 1)])
        self.assertEqual(g[0].fassung, ("I", 128, 1998))   # „in der Fassung des Bundesgesetzes BGBl. I Nr. 128/1998“
        self.assertEqual(g[1].fassung, ("I", 121, 2002))   # „zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 121/2002“

    def test_unistg_zuerst(self) -> None:
        g = gf.grundlagen_aus_ingress(INGRESS_UNISTG_UND_DUK)
        self.assertEqual([(x.gesetz, x.paragraph, x.absatz, x.fassung) for x in g],
                         [("UniStG", "26", 1, ("I", 167, 1999)), ("DUK-G", "3", 4, ("I", 128, 1998))])

    def test_zwei_paragraphen_ein_gesetz(self) -> None:
        g = gf.grundlagen_aus_ingress(INGRESS_ZWEI_PARAGRAPHEN)
        self.assertEqual([(x.gesetz, x.paragraph, x.absatz, x.fassung) for x in g],
                         [("UniStG", "26", 1, ("I", 105, 2001)), ("UniStG", "79a", 1, ("I", 105, 2001))])

    def test_kurzform(self) -> None:
        g = gf.grundlagen_aus_ingress(INGRESS_KURZ)
        self.assertEqual([(x.gesetz, x.paragraph, x.absatz, x.fassung) for x in g], [("UniStG", "26", 1, ("I", 142, 2000))])

    def test_unbekanntes_gesetz_wird_nicht_geraten(self) -> None:
        self.assertIsNone(gf.grundlagen_aus_ingress(INGRESS_UNBEKANNT))
        self.assertIsNone(gf.grundlagen_aus_ingress("Ohne Ingress."))


class TestFelder(unittest.TestCase):
    def test_grad(self) -> None:
        m = gf._GRAD_RE.search(PARA1_DUK)
        self.assertEqual((m.group("g"), m.group("k")), ("Master of Advanced Studies (Finance)", "MAS"))
        m = gf._GRAD_RE.search(PARA1_ZUSATZ)
        self.assertEqual((m.group("g"), m.group("z"), m.group("k")), ("Master of Science", "Traditional Chinese Medicine", "MSc"))

    def test_grad_art(self) -> None:
        self.assertEqual(gf.grad_art("Master of Advanced Studies (Finance)", "MAS"), "mas_mit_zusatz")
        self.assertEqual(gf.grad_art("Master of Advanced Studies", "MAS"), "mas_ohne_zusatz")   # BGBl. II Nr. 123/2003
        self.assertEqual(gf.grad_art("Master of Advanced Studies (Finance)", "MA"), "mas_ohne_zusatz")   # falsche Abkürzung
        # BGBl. II Nr. 186/2003: im Wortlaut von § 1 fehlt die schließende Klammer; der Zusatz ist trotzdem da
        self.assertEqual(gf.grad_art("Master of Advanced Studies (Sicherheit, Umwelt- und Arbeitsmedizin", "MAS"), "mas_mit_zusatz")
        self.assertEqual(gf.grad_art("Master of Laws", "LL.M."), "mastergrad")
        self.assertEqual(gf.grad_art("Master in European Studies", "MA"), "mastergrad")
        self.assertEqual(gf.grad_art("Akademischer Experte", None), "anderer")
        self.assertEqual(gf.grad_art(None, None), "unbekannt")

    def test_umfang(self) -> None:
        self.assertIsNone(gf._UMFANG_RE.search(PARA1_DUK))   # die Verordnungen der Gruppe nennen den Umfang meist nicht
        self.assertEqual(gf._UMFANG_RE.search("mit 120 ECTS-Anrechnungspunkten").group("n"), "120")
        self.assertEqual(gf._UMFANG_RE.search("im Ausmaß von 50 Semesterstunden").group("e"), "Semesterstunden")

    def test_lehrgang(self) -> None:
        self.assertEqual(gf._LEHRGANG_RE.search(PARA1_DUK).group("l"), "Finance")
        self.assertEqual(gf._LEHRGANG_RE.search(PARA1_ZUSATZ).group("l"), "Traditionelle Chinesische Medizin")
        self.assertIsNone(gf._LEHRGANG_RE.search(PARA1_OHNE_LEHRGANG_NAME))   # „Aufbaustudium …“ ohne Namen in Anführungszeichen

    def test_inkrafttreten_und_ausserkrafttreten(self) -> None:
        m = gf._INKRAFT_RE.search(PARA2_INKRAFT)
        self.assertEqual(gf._iso(int(m.group("t")), m.group("m"), int(m.group("j"))), "2003-01-01")
        m = gf._AUSSER_RE.search(PARA4_ERSETZT)
        self.assertEqual((m.group("n"), m.group("j")), ("147", "1999"))
        self.assertEqual(gf._iso(int(m.group("t")), m.group("m"), int(m.group("y"))), "2003-03-31")

    def test_einrichtung(self) -> None:
        self.assertEqual(gf.einrichtung_aus(PARA1_DUK, "über den akademischen Grad … der Donau-Universität Krems"), "Donau-Universität Krems")
        self.assertEqual(gf.einrichtung_aus("An Absolventinnen der Wirtschaftsuniversität Wien ist …", ""), "Wirtschaftsuniversität Wien")
        # Technische Universität Wien ist nicht zugleich Universität Wien
        self.assertEqual(gf.einrichtung_aus("… der Technischen Universität Wien …".replace("Technischen", "Technische"), ""),
                         "Technische Universität Wien")
        # mehrere Universitäten oder keine bekannte: nicht geraten
        self.assertIsNone(gf.einrichtung_aus(PARA1_ZWEI_EINRICHTUNGEN, ""))
        self.assertIsNone(gf.einrichtung_aus("Ohne Einrichtung", ""))

    def test_verordnung_aus_quelle(self) -> None:
        organ = "BGBl. II Nr. 18/2000"
        titel = "Verordnung … über den akademischen Grad „Master of Advanced Studies (Finance)“\nStF: BGBl. II Nr. 18/2000"
        docs = [fake_doc("N0", "§ 0", organ, "2000-03-01", "Akademischer Grad „Master of Advanced Studies (Finance)“", titel),
                fake_doc("N1", "§ 1", organ, "2000-03-01", "Akademischer Grad …"),
                fake_doc("N2", "§ 2", organ, "2000-03-01", "Akademischer Grad …")]
        q = FakeQuelle({"20000355": docs}, {"N0": titel + " " + INGRESS_UNISTG_UND_DUK, "N1": PARA1_DUK,
                                            "N2": "§ 2. Diese Verordnung tritt mit 1. März 2000 in Kraft.",
                                            "F26": "§ 26. (1) Die Bundesministerin … (2) Abweichend …", "F3": "§ 3. (1) Am Zentrum … (3) Positiv …"},
                       normen={("10010060", "26", "2000-03-01"): [{"nor": "F26"}], ("10009941", "3", "2000-03-01"): [{"nor": "F3"}]})
        offen: list[str] = []
        v = gf.verordnung(q, gf.Eintrag("20000355", "x"), offen)
        self.assertEqual((v.bgbl_nr, v.bgbl_jahr, v.inkraft, v.inkraft_text), (18, 2000, "2000-03-01", "2000-03-01"))
        self.assertEqual((v.einrichtung, v.lehrgang, v.grad, v.abkuerzung),
                         ("Donau-Universität Krems", "Finance", "Master of Advanced Studies (Finance)", "MAS"))
        self.assertEqual([x.gesetz for x in v.grundlagen], ["UniStG", "DUK-G"])
        # Beleg: § 26 Abs. 1 steht in der Fassung F26 („(1)“ vorhanden); § 3 Abs. 4 fehlt in der Fassung F3 (nur Abs. 1 und 3)
        self.assertEqual([x.beleg for x in v.grundlagen], [("fassung", "F26", True), ("fassung", "F3", False)])
        self.assertEqual(offen, [])

    def test_beleg_keine_fassung_und_unbekanntes_gesetz(self) -> None:
        q = FakeQuelle({}, {}, normen={})
        self.assertEqual(gf.beleg_zu(q, gf.Grundlage("UniStG", "26", 1, None), "2005-06-01"), ("keine", None, None))
        self.assertEqual(gf.beleg_zu(q, gf.Grundlage("FHStG", "10", 1, None), "2005-06-01"), ("offen", None, None))
        q = FakeQuelle({}, {"A": "(1)", "B": "(1)"}, normen={("10010060", "26", "2001-09-01"): [{"nor": "A"}, {"nor": "B"}]})
        self.assertEqual(gf.beleg_zu(q, gf.Grundlage("UniStG", "26", 1, None), "2001-09-01"), ("offen", None, None))   # mehrdeutig


class TestKaufkraft(unittest.TestCase):
    def test_monat_aus_wortlaut_und_titel(self) -> None:
        self.assertEqual(gf.kaufkraft_monat(KK_2026), (2026, 11))
        self.assertEqual(gf.kaufkraft_monat(KK_2007), (2007, 8))   # „jeweils“ im Wortlaut
        self.assertEqual(gf.kaufkraft_titel_monat(KK_KURZTITEL), (2026, 11))
        self.assertEqual(gf.kaufkraft_titel_monat("Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - Februar 2013 "),
                         (2013, 2))   # alte Schreibweise: Bindestrich statt Gedankenstrich, Leerzeichen am Ende
        self.assertEqual(gf.kaufkraft_titel_monat("Festsetzung … – Jänner 2008"), (2008, 1))
        self.assertIsNone(gf.kaufkraft_monat("Der Monat steht nicht im Text."))
        self.assertIsNone(gf.kaufkraft_titel_monat("Festsetzung von Hundertsätzen ohne Monat"))

    def test_tabelle_alt_mit_punktreihen(self) -> None:
        self.assertEqual(gf.kaufkraft_tabelle(KK_2007), [("Abidjan", 25), ("Abu Dhabi", "strich"), ("Yverdon-les-Bains", 12), ("Zürich", 15)])

    def test_tabelle_neu_in_spalten_mit_nachspann(self) -> None:
        self.assertEqual(gf.kaufkraft_tabelle(KK_2026),
                         [("Abu Dhabi", 1), ("Damaskus", "strich"), ("Luxemburg", 7), ("San Francisco", 22), ("Abuja", "strich"),
                          ("Den Haag", 10), ("Ho Chi Minh City", "strich"), ("Sankt Petersburg", 2)])

    def test_tabelle_striche_ascii_nbsp_und_name_mit_gedankenstrich(self) -> None:
        z = gf.kaufkraft_tabelle(KK_STRICH_ASCII_NBSP)
        self.assertEqual(z, [("Ferney–Voltaire", 9), ("Toronto", 4), ("Warschau", "strich"), ("Tiflis", "strich"),
                             ("Tripolis", "strich"), ("Washington", "strich")])

    def test_tabelle_dienstort_ohne_wert_wird_nicht_geraten(self) -> None:
        self.assertEqual(gf.kaufkraft_tabelle(KK_OHNE_WERT), [("Wilna", "strich"), ("Yverdon-les-Bains", 16), ("Zürich", "ohne")])

    def test_tabelle_als_bild_ist_none(self) -> None:
        self.assertIsNone(gf.kaufkraft_tabelle(KK_BILD))

    def test_tabelle_unsicher_ist_none(self) -> None:
        kopf = "für den Monat Mai 2014 wie folgt festgesetzt: "
        self.assertIsNone(gf.kaufkraft_tabelle(kopf + "25 Abu Dhabi 3"))          # Wert ohne Namen davor
        self.assertIsNone(gf.kaufkraft_tabelle(kopf + "Wien1 3 Bern 4"))           # Ziffer im Wort des Namens: nicht sicher
        self.assertIsNone(gf.kaufkraft_tabelle("Kein Satz, der die Tabelle einleitet. Abu Dhabi 3"))

    def test_name_ohne_wert_verschmilzt_still_mit_dem_naechsten(self) -> None:
        """Der Leser kann das nicht sehen: Aus „Plassnik Abidjan 25“ wird ein Name, aus „London  Rio de Janeiro 5“ auch."""
        mai = gf.kaufkraft_tabelle(KK_MAI_2008_PLASSNIK)
        self.assertEqual(mai[0], ("Plassnik Abidjan", 25))
        juni = gf.kaufkraft_tabelle(KK_JUNI_2009_LONDON)
        self.assertIn(("London Rio de Janeiro", 5), juni)
        self.assertIn(("Confignon", 23), juni)

    def test_verschmolzene_namen_werden_erkannt(self) -> None:
        mai, juni = gf.kaufkraft_tabelle(KK_MAI_2008_PLASSNIK), gf.kaufkraft_tabelle(KK_JUNI_2009_LONDON)
        a, b = gf.kaufkraft_tabelle(KK_ANDERE), gf.kaufkraft_tabelle(KK_ANDERE_2)
        self.assertEqual(gf.kaufkraft_verschmolzen([mai, juni, a, b]),
                         [["Plassnik Abidjan"], ["London Rio de Janeiro"], [], []])
        # echte Einmal-Orte bleiben (kein Teil ist ein bekannter Name), Tabellen ohne Text zählen nicht
        self.assertEqual(gf.kaufkraft_verschmolzen([b, None, a]), [[], [], []])
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Mezőberény", 3), ("Wien", 1)], [("Wien", 2)], [("Wien", 3)]]), [[], [], []])
        # ein Teil muss in mindestens zwei Tabellen als eigener Name stehen (Schwelle 2, vorn und hinten): ein einziger Beleg genügt nicht
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Rio Neu", 1)], [("Rio", 1)]]), [[], []])
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Neu Rio", 1)], [("Rio", 1)]]), [[], []])
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Rio Neu", 1)], [("Rio", 1)], [("Rio", 2)]]), [["Rio Neu"], [], []])
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Neu Rio", 1)], [("Rio", 1)], [("Rio", 2)]]), [["Neu Rio"], [], []])
        # ein Name, der in zwei Tabellen steht, wird nie beanstandet (auch wenn er aus bekannten Teilen besteht)
        self.assertEqual(gf.kaufkraft_verschmolzen([[("Rio Wien", 1)], [("Rio Wien", 2)], [("Rio", 1)], [("Rio", 3)], [("Wien", 1)],
                                                    [("Wien", 2)]]), [[], [], [], [], [], []])

    def test_verschmolzene_tabelle_wird_none_und_gemeldet(self) -> None:
        """Wie in den Daten: Die Tabelle mit dem verschmolzenen Namen wird `zeilen := none`, nie geraten; die anderen bleiben."""
        organ = "BGBl. II Nr. {n}/2008"
        eintraege = {"1": ("Mai 2008", KK_MAI_2008_PLASSNIK), "2": ("Juli 2009", KK_ANDERE), "3": ("August 2009", KK_ANDERE_2)}
        docs, texte, bgbl = {}, {}, {}
        for i, (monat, art1) in eintraege.items():
            o = organ.format(n=i)
            kt = f"Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen – {monat}"
            docs[i] = [fake_doc(f"K{i}", "§ 0", o, "2008-06-01", kt, gesetzesnummer=i), fake_doc(f"A{i}", "Art. 1", o, "2008-06-01", kt, gesetzesnummer=i)]
            texte.update({f"K{i}": KK_KOPF, f"A{i}": art1})
            bgbl[(i, 2008)] = {"Ausgabedatum": "2008-05-31"}
        q = FakeQuelle(docs, texte, bgbl)
        offen: list[str] = []
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag(i, "x") for i in eintraege]):
            text = gf.kaufkraft_lean(q, offen)
        self.assertTrue(any("1:" in o and "verschmilzt" in o and "Plassnik Abidjan" in o for o in offen), offen)
        self.assertEqual(text.count("zeilen := none,"), 1)
        self.assertNotIn("Plassnik", text)
        self.assertIn('def orteNamen : List String := ["Abidjan", "Abu Dhabi", "Dakar", "London", "Mezőberény", "Riga", "Rio de Janeiro"]', text)

    def test_grundlage(self) -> None:
        self.assertEqual(gf.kaufkraft_grundlage(KK_KOPF), ("21b", [2, 3]))
        self.assertEqual(gf.kaufkraft_grundlage("Auf Grund des § 21b Abs. 2 und 3 des Gehaltsgesetzes 1956, BGBl. Nr. 54, zuletzt geändert "
                                                 "durch das Bundesgesetz BGBl. I Nr. 53/2007, wird verordnet:"), ("21b", [2, 3]))
        self.assertIsNone(gf.kaufkraft_grundlage("Auf Grund des Kriegsmaterialgesetzes wird verordnet:"))

    def quelle(self, art1: str = KK_2026, bgbl: dict | None = None) -> FakeQuelle:
        organ = "BGBl. II Nr. 319/2026"
        docs = [fake_doc("NOR2", "Art. 1", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327"),
                fake_doc("NOR1", "§ 0", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327")]
        return FakeQuelle({"20013327": docs}, {"NOR2": art1, "NOR1": KK_KOPF},
                          {("319", 2026): bgbl if bgbl is not None else {"Ausgabedatum": "2026-11-05"}})

    def test_verordnung_sicher(self) -> None:
        offen: list[str] = []
        k = gf.kaufkraft(self.quelle(), gf.Eintrag("20013327", "x"), offen)
        self.assertEqual((k.monat, k.titel_monat, k.teil, k.nr, k.bgbl_jahr), ((2026, 11), (2026, 11), "II", 319, 2026))
        self.assertEqual(k.nachtraege, [])
        self.assertEqual((k.ausgabe, k.inkraft, k.grundlage), ("2026-11-05", "2026-11-06", ("21b", [2, 3])))
        self.assertEqual((k.nor, k.nor_kopf, len(k.zeilen)), ("NOR2", "NOR1", 8))
        self.assertEqual(offen, [])

    def test_verordnung_mit_luecken_meldet_offen(self) -> None:
        offen: list[str] = []
        k = gf.kaufkraft(self.quelle(KK_BILD, bgbl={}), gf.Eintrag("20013327", "x"), offen)
        self.assertIsNone(k.zeilen)
        self.assertIsNone(k.ausgabe)
        self.assertEqual((k.monat, k.titel_monat), ((2010, 2), (2026, 11)))   # der Wortlaut nennt Februar 2010, der Kurztitel November 2026
        self.assertTrue(any("Tabelle nicht gelesen" in o for o in offen))
        self.assertTrue(any("Ausgabedatum" in o for o in offen))
        self.assertTrue(any("Kurztitel" in o and "weicht" in o for o in offen))

    def test_nachtrag_fuer_frueheren_monat(self) -> None:
        """Wie BGBl. II Nr. 432/2020: § 1 für Oktober 2020, § 2 für Juli 2020 mit zwei Dienstorten."""
        organ = "BGBl. II Nr. 319/2026"
        docs = [fake_doc("NOR1", "§ 0", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327"),
                fake_doc("NOR2", "§ 1", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327"),
                fake_doc("NOR3", "§ 2", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327")]
        nachtrag = ("§ 2. Für nachstehend angeführte Dienstorte im Ausland wird der Hundertsatz für die Bemessung von "
                    "Kaufkraftausgleichszulagen nach § 21b Abs. 1 GehG für den Monat Juli 2026 wie folgt festgesetzt: Jeddah 5 \xa0 \xa0 Riyadh 4")
        q = FakeQuelle({"20013327": docs}, {"NOR1": KK_KOPF, "NOR2": KK_2026, "NOR3": nachtrag}, {("319", 2026): {"Ausgabedatum": "2026-11-05"}})
        offen: list[str] = []
        k = gf.kaufkraft(q, gf.Eintrag("20013327", "x"), offen)
        self.assertEqual((k.monat, k.nor, len(k.zeilen)), ((2026, 11), "NOR2", 8))
        self.assertEqual(k.nachtraege, [gf.Nachtrag((2026, 7), [("Jeddah", 5), ("Riyadh", 4)], "NOR3")])
        self.assertTrue(any("weitere Tabelle" in o for o in offen))
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20013327", "x")]):
            text = gf.kaufkraft_lean(q, [])
        self.assertIn('"Jeddah", "Luxemburg", "Riyadh"', text)   # Jeddah = 5, Riyadh = 7
        self.assertIn('nachtraege := [⟨some ⟨2026, 7⟩, some [⟨5, Satz.prozent 5⟩, ⟨7, Satz.prozent 4⟩], "NOR3"⟩]', text)

    def test_keine_tabelle_ist_ein_fehler(self) -> None:
        organ = "BGBl. II Nr. 319/2026"
        docs = [fake_doc("NOR1", "§ 0", organ, "2026-11-06", KK_KURZTITEL, gesetzesnummer="20013327")]
        with self.assertRaises(ValueError):
            gf.kaufkraft(FakeQuelle({"20013327": docs}, {"NOR1": KK_KOPF}), gf.Eintrag("20013327", "x"), [])

    def test_dienstort_ohne_wert_steht_in_der_meldung(self) -> None:
        offen: list[str] = []
        gf.kaufkraft(self.quelle(KK_OHNE_WERT.replace("Februar 2008", "November 2026")), gf.Eintrag("20013327", "x"), offen)
        self.assertTrue(any("Dienstort ohne Wert" in o and "Zürich" in o for o in offen))

    def test_lean_datei(self) -> None:
        q = self.quelle()
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20013327", "x")]):
            text = gf.kaufkraft_lean(q, [])
        self.assertIn("erzeugt von tools/gruppen_formal.py, nicht von Hand ändern", text)
        self.assertIn("monat := some ⟨2026, 11⟩, titelMonat := some ⟨2026, 11⟩, bgbl := ⟨BglTeil.ii, 319, 2026⟩", text)
        self.assertIn("nachtraege := [],", text)
        self.assertIn("ausgabe := some ⟨2026, 11, 5⟩, inkraft := ⟨2026, 11, 6⟩", text)
        self.assertIn("grundlage := some ⟨\"21b\", [2, 3]⟩", text)
        # Dienstorte stehen als Stelle in `orteNamen` (alphabetisch): Abu Dhabi = 0, Abuja = 1, Damaskus = 2
        self.assertIn('def orteNamen : List String := ["Abu Dhabi", "Abuja", "Damaskus", "Den Haag"', text)
        self.assertIn("zeilen := some [⟨0, Satz.prozent 1⟩, ⟨2, Satz.strich⟩, ", text)
        self.assertIn("norKopf := \"NOR1\"", text)

    def test_lean_ohne_tabelle_und_ohne_wert(self) -> None:
        q = self.quelle(KK_BILD.replace("Februar 2010", "November 2026"))
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20013327", "x")]):
            text = gf.kaufkraft_lean(q, [])
        self.assertIn("zeilen := none,", text)
        self.assertEqual(gf.lean_kaufkraft_satz("ohne"), "Satz.ohneWert")


# --- Gruppe Scheidemünzen: Texte aus dem RIS (Fassung vom 16. 12. 2026) und aus dem BGBl authentisch -----------------------------------

SM_TITEL_1974 = ("Verordnung des Bundesministers für Finanzen vom 9. Juli 1974 über die Ausgabe von Scheidemünzen zu 50 Schilling "
                 "„50 Jahre Österreichischer Rundfunk“<br/>StF: BGBl. Nr. 471/1974")
SM_TITEL_1948 = ("Verordnung des Bundesministeriums für Finanzen vom 11. Februar 1948 über die Ausgabe von Scheidemünzen zu 1 Groschen "
                 "StF: BGBl. Nr. 61/1948")
SM_KOPF_1974 = ("Verordnung des Bundesministers für Finanzen vom 9. Juli 1974 über die Ausgabe von Scheidemünzen zu 50 Schilling "
                "„50 Jahre Österreichischer Rundfunk“ StF: BGBl. Nr. 471/1974 BGBl. Nr. 597/1988 (BG) (NR: GP XVII IA 192/A AB 724 S. 76. "
                "BR: 3572 AB 3579 S. 507.) Auf Grund des § 1 des Scheidemünzengesetzes 1963, BGBl. Nr. 178, in der Fassung des "
                "Bundesgesetzes BGBl. Nr. 115/1973 wird verordnet: Erfassungsstichtag: 1.1.1990")
SM_PARA1_1974 = ("§ 1. Anläßlich der 50-Jahr-Feier des Österreichischen Rundfunks werden ab dem 23. September 1974 Scheidemünzen "
                 "zu 50 Schilling ausgegeben.")
SM_PARA2_1974 = ("§ 2. Die Münzen sind aus einer Legierung von 640 Tausendteilen Silber und 360 Tausendteilen Kupfer herzustellen. "
                 "Ihr Durchmesser hat 34 mm, ihr Rauhgewicht 20 g, ihr Feingewicht 12'8 g Feinsilber zu betragen. Abweichungen dürfen "
                 "im Feingehalt 5/1000 und im Rauhgewicht 10/1000 nicht übersteigen.")
SM_PARA1_1985 = ("§ 1. Ab 14. November 1985 werden Scheidemünzen zu 500 Schilling „500 Jahr-Feier der Heiligsprechung des Markgrafen "
                 "Leopold III.“ ausgegeben.")
SM_PARA2_1985 = ("§ 2. Die Münzen sind aus einer Legierung von 925 Tausendteilen Silber und 75 Tausendteilen Kupfer herzustellen. "
                 "Ihr Durchmesser hat 37 mm, ihr Rauhgewicht 24 g und ihr Feingewicht 22,2 g Feinsilber zu betragen.")
SM_PARA2_TYPO = ("§ 2. Die Münzen sind aus einer Legierung von 800 Tausendteilen Silber und 200 Tausendteilen Kupfer herzustellen. "
                 "Ihr Durchmesser hat 30 mm, ihr Rauhgewicht 13 g, ihr Feingehalt 10'4 Feinsilber zu betragen.")
SM_ART1_1951 = ("Das 10 Groschen-Stück wird aus Aluminium mit einem Magnesiumgehalt von 1‘5 v. H. geprägt. Es hat ein Stückgewicht von "
                "1‘1 g und einen Durchmesser von 20 mm. Die Münzen zu 10 Groschen werden bei allen Bundeskassen ...")
SM_PARA3_1974 = ("§ 3. Die Münzen sind bei allen Kassen des Bundes und der übrigen Gebietskörperschaften sowie ihrer Betriebe und im "
                 "Privatverkehr ohne Begrenzung zum Nennwert in Zahlung zu nehmen.")
SM_PARA1_10S = ("§ 1. Ab dem 17. April 1974 sind im Wege der Oesterreichischen Nationalbank Scheidemünzen zu 10 Schilling in folgender "
                "Ausstattung auszugeben: 1. Die Münzen sind aus einer Legierung von 750 Tausendteilen Kupfer und 250 Tausendteilen Nickel "
                "mit einem Reinnickelkern (automatensicherer Münzwerkstoff) herzustellen. 2. Der Durchmesser der Münzen hat 26 mm, ihr "
                "Stückgewicht 6‘2 g zu betragen.")
SM_BGBL_SEITE = ("P . b . b . Erscheinungsort Wien\n\n2047\n\nBUNDESGESETZBLATT\nFÜR DIE REPUBLIK ÖSTERREICH\nJahrgang 1974\n\n"
                 "Ausgegeben am 8. August 1974\n\n130. Stück\n\n4 6 9 . Bundesgesetz: Einkommensteuergesetznovelle 1974\n"
                 "4 7 1 . Verordnung: Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer\nRundfunk\"\n")
SM_BGBL_SEITE_1984 = ("BUNDESGESETZBLATT\nJahrgang 1984\n\nAusgegeben a m 29. Feber 1984\n\n42. Stück\n\n9 7 . Verordnung: Bestimmung\n"
                      "1 0 0 . Verordnung: Ausgabe von Scheidemünzen zu 20 Schilling „Schloß Grafenegg\"\n")


class TestScheidemuenzen(unittest.TestCase):
    def test_dezimal_und_einheit(self) -> None:
        self.assertEqual(gf.milli("12'8", 1000), 12800)
        self.assertEqual(gf.milli("1‘5", 1000), 1500)
        self.assertEqual(gf.milli("22,2", 1000), 22200)
        self.assertEqual(gf.milli("3", 1000), 3000)
        self.assertEqual(gf.milli("22'5", 10), 225)
        self.assertIsNone(gf.milli("1,2345", 1000))      # nicht ganz in Milligramm: nie runden
        self.assertIsNone(gf.milli("22'55", 10))         # 22,55 mm sind keine ganzen Zehntelmillimeter

    def test_nennwert_und_titel(self) -> None:
        self.assertEqual(gf.muenze_nennwert("Ausgabe von Scheidemünzen zu 1 Groschen"), (1, None, False))
        self.assertEqual(gf.muenze_nennwert("Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer Rundfunk“"),
                         (5000, "„50 Jahre Österreichischer Rundfunk“", False))
        self.assertEqual(gf.muenze_nennwert("Ausgabe von Scheidemünzen zu 5 Schilling aus Kupfer-Nickel und Einziehung von "
                                            "Scheidemünzen zu 5 Schilling aus Silber"), (500, None, True))
        self.assertIsNone(gf.muenze_nennwert("Festsetzung von Hundertsätzen"))
        self.assertEqual(gf.muenze_nennwert_im_titel(SM_TITEL_1974), 5000)
        self.assertEqual(gf.muenze_nennwert_im_titel(SM_TITEL_1948), 1)

    def test_verordnet_auch_mit_feber(self) -> None:
        self.assertEqual(gf.muenze_verordnet(SM_TITEL_1974), "1974-07-09")
        self.assertEqual(gf.muenze_verordnet(SM_TITEL_1948), "1948-02-11")
        self.assertEqual(gf.muenze_verordnet("Verordnung des Bundesministers für Finanzen vom 19. Feber 1957 über die Ausgabe"), "1957-02-19")
        self.assertIsNone(gf.muenze_verordnet("Ausgabe von Scheidemünzen zu 1 Groschen"))

    def test_ausgabe_ab(self) -> None:
        self.assertEqual(gf.muenze_ausgabe_ab(SM_PARA1_1974), "1974-09-23")
        # Punkte im Namen der Münze („III.“) stören nicht
        self.assertEqual(gf.muenze_ausgabe_ab(SM_PARA1_1985), "1985-11-14")
        self.assertEqual(gf.muenze_ausgabe_ab(SM_PARA1_10S), "1974-04-17")
        # zwei verschiedene Tage: nicht raten
        self.assertIsNone(gf.muenze_ausgabe_ab("Ab dem 1. Mai 1960 werden Scheidemünzen ausgegeben. Ab 2. Mai 1960 werden Scheidemünzen ausgegeben."))
        self.assertIsNone(gf.muenze_ausgabe_ab("Es werden Scheidemünzen ausgegeben."))

    def test_anlass(self) -> None:
        self.assertEqual(gf.muenze_anlass(SM_PARA1_1974), "der 50-Jahr-Feier des Österreichischen Rundfunks")
        self.assertIsNone(gf.muenze_anlass(SM_PARA1_1985))       # kein „Anläßlich“: der Name der Münze steht in der Bezeichnung
        self.assertIsNone(gf.muenze_anlass(SM_PARA1_10S))

    def test_legierung(self) -> None:
        self.assertEqual(gf.muenze_legierung(SM_PARA2_1974),
                         (["silber", "kupfer"], [("silber", 640), ("kupfer", 360)]))
        # „Legierung von 750 Tausendteilen Kupfer mit einem Kern aus Reinnickel“: Anteile nicht ablesbar (nicht raten)
        self.assertEqual(gf.muenze_legierung(SM_PARA1_10S), (["kupfer", "nickel"], None))
        self.assertEqual(gf.muenze_legierung("Das 5-Groschen-Stück wird aus Zink geprägt."), (["zink"], None))
        self.assertEqual(gf.muenze_legierung(SM_ART1_1951), (["aluminium", "magnesium"], None))
        self.assertEqual(gf.muenze_legierung("Legierung von 75 v. H. Kupfer und 25 v. H. Nickel"),
                         (["kupfer", "nickel"], [("kupfer", 750), ("nickel", 250)]))
        self.assertIsNone(gf.muenze_legierung("Die Münzen sind aus Gold."))

    def test_masse(self) -> None:
        self.assertEqual(gf.muenze_masse(SM_PARA2_1974), {"gewicht": 20000, "feingewicht": 12800, "durchmesser": 340})
        self.assertEqual(gf.muenze_masse(SM_PARA2_1985), {"gewicht": 24000, "feingewicht": 22200, "durchmesser": 370})
        self.assertEqual(gf.muenze_masse(SM_ART1_1951), {"gewicht": 1100, "feingewicht": None, "durchmesser": 200})
        self.assertEqual(gf.muenze_masse(SM_PARA1_10S), {"gewicht": 6200, "feingewicht": None, "durchmesser": 260})
        # „Feingehalt 10'4 Feinsilber“ ohne Einheit: kein Feingewicht (nicht raten)
        self.assertEqual(gf.muenze_masse(SM_PARA2_TYPO), {"gewicht": 13000, "feingewicht": None, "durchmesser": 300})
        # „Der Durchmesser der Münze hat 27,7 mm“, „Rauhgewicht 20g“ ohne Leerzeichen
        self.assertEqual(gf.muenze_masse("Der Durchmesser der Münze hat 27,7 mm, ihr Stückgewicht 8 g zu betragen.")["durchmesser"], 277)
        self.assertEqual(gf.muenze_masse("Ihr Durchmesser hat 34 mm, ihr Rauhgewicht 20g, ihr Feingewicht 12'8 g Feinsilber")["gewicht"], 20000)
        # zwei verschiedene Gewichte: nicht raten
        self.assertIsNone(gf.muenze_masse("Stückgewicht von 3 g. Stückgewicht von 4 g.")["gewicht"])

    def test_annahme(self) -> None:
        self.assertEqual(gf.muenze_annahme(SM_PARA3_1974), (None, None))
        self.assertEqual(gf.muenze_annahme("Die Münzen sind bei allen Kassen des Bundes und der übrigen Gebietskörperschaften bis zum Betrag von "
                                           "50 S zu ihrem Nennwert in Zahlung zu nehmen. Im Privatverkehr sind sie bis zum Gesamtbetrag von "
                                           "25 S zum Nennwert in Zahlung zu nehmen."), (50, 25))
        self.assertIsNone(gf.muenze_annahme(SM_PARA2_1974))

    def test_ermaechtigung(self) -> None:
        e = gf.muenze_ermaechtigung(SM_KOPF_1974)
        self.assertEqual((e.stamm, e.paragraphen, e.fassungen), ((178, 1963), [1], [(115, 1973)]))
        e = gf.muenze_ermaechtigung("Auf Grund des § 1 des Bundesgesetzes vom 25. Juli 1946, B. G. Bl. Nr. 146, werden ab 27. November 1951 "
                                    "im Wege der Oesterreichischen Nationalbank Scheidemünzen ausgegeben werden:")
        self.assertEqual((e.stamm, e.paragraphen, e.fassungen), ((146, 1946), [1], []))
        e = gf.muenze_ermaechtigung("Auf Grund des § 1 des Scheidemünzengesetzes 1963, BGBl. Nr. 178, in der Fassung der Bundesgesetze "
                                    "BGBl. Nr. 115/1973 und Nr. 773/1974 wird verordnet:")
        self.assertEqual(e.fassungen, [(115, 1973), (773, 1974)])
        e = gf.muenze_ermaechtigung("Auf Grund der §§ 1 und 5 des Scheidemünzengesetzes 1963, BGBl. Nr. 178, in der Fassung des "
                                    "Bundesgesetzes BGBl. Nr. 115/1973 wird verordnet:")
        self.assertEqual((e.paragraphen, e.fassungen), ([1, 5], [(115, 1973)]))
        # das Jahr der Fassung steht nur im Datum des Gesetzes: nach dem Datum lesen
        e = gf.muenze_ermaechtigung("Auf Grund des § 1 des Bundesgesetzes vom 30. März 1955, BGBl. Nr. 63, in der Fassung des Bundesgesetzes "
                                    "vom 21. Mai 1958, BGBl. Nr. 109, wird verordnet:")
        self.assertEqual((e.stamm, e.fassungen), ((63, 1955), [(109, 1958)]))
        self.assertIsNone(gf.muenze_ermaechtigung("Dieses Gesetz gilt."))
        # Fassung ohne Jahr und ohne Datum: nicht raten
        self.assertIsNone(gf.muenze_ermaechtigung("Auf Grund des § 1 des Scheidemünzengesetzes 1963, BGBl. Nr. 178, in der Fassung des "
                                                  "Bundesgesetzes BGBl. Nr. 115 wird verordnet:"))

    def test_abbildungen(self) -> None:
        d = fake_doc("NOR12046092", "§ 3", "BGBl. Nr. 471/1974", "1989-01-01", "Ausgabe von Scheidemünzen zu 50 Schilling")
        self.assertEqual(gf.muenze_abbildungen([d]), [])
        d["Data"]["Dokumentliste"] = {"ContentReference": [
            {"ContentType": "MainDocument", "Name": "Hauptdokument"},
            {"ContentType": "EmbeddedAttachment", "Name": "hauptdokument.img1is.png"}]}
        self.assertEqual(gf.muenze_abbildungen([d]), ["NOR12046092"])
        d["Data"]["Dokumentliste"] = {"ContentReference": {"ContentType": "MainDocument", "Name": "Hauptdokument"}}
        self.assertEqual(gf.muenze_abbildungen([d]), [])

    def test_ausgabe_des_bgbl_aus_der_seite(self) -> None:
        self.assertEqual(gf.bgbl_alt_ausgabe(SM_BGBL_SEITE, 471, 5000), "1974-08-08")
        # die Ziffern der Nummer stehen mit Leerzeichen; die Nummer 472 gehört nicht dazu, der Nennwert muss stimmen
        self.assertIsNone(gf.bgbl_alt_ausgabe(SM_BGBL_SEITE, 471, 2000))
        self.assertIsNone(gf.bgbl_alt_ausgabe(SM_BGBL_SEITE, 472, 5000))
        # „Ausgegeben a m“ und „Feber“
        self.assertEqual(gf.bgbl_alt_ausgabe(SM_BGBL_SEITE_1984, 100, 2000), "1984-02-29")
        # Treffer nur über den Titel (ohne Nummer): nur mit dem Datum der Verordnung im Stück (Review K3-2), sonst nicht
        titel = "Ausgegeben am 14. Juni 1948\n23. Stück\nVerordnung: Ausgabe von Scheidemünzen zu 5 Groschen.\n"
        self.assertIsNone(gf.bgbl_alt_ausgabe(titel, 104, 5))
        self.assertIsNone(gf.bgbl_alt_ausgabe(titel + "Verordnung vom 3. Mai 1948", 104, 5, "1948-05-04"))
        self.assertEqual(gf.bgbl_alt_ausgabe(titel + "Verordnung vom 3. Mai 1948", 104, 5, "1948-05-03"), "1948-06-14")
        self.assertIsNone(gf.bgbl_alt_ausgabe(titel + "Verordnung vom 3. Mai 1948", 104, 5, "1948-05-03", nur_nummer=True))
        self.assertIsNone(gf.bgbl_alt_ausgabe("Ausgegeben am 30. Mai 1973\n52. Stück\n238. Verordnung:\n", 234, 5000))

    def test_ausgabe_aus_dem_nachbarstueck(self) -> None:
        # BGBl. Nr. 234/1973: das PDF unter der Nummer trägt ein anderes Stück; das Nachbarstück führt die Verordnung mit Nummer und Titel
        nachbar = ("Ausgegeben am 22. Mai 1973\n51. Stück\n233. Verordnung: Anderes\n"
                   "2 3 4 . Verordnung: Ausgabe von Scheidemünzen zu 50 Schilling „500 Jahre Bummerlhaus in Steyr\"\n")
        fremd = "Ausgegeben am 30. Mai 1973\n52. Stück\n238. Verordnung: Anderes\n"

        class Q(gf.Quelle):
            def __init__(self, t: dict) -> None:
                super().__init__(holen=False)
                self.t = t

            def bgbl_alt(self, nr: int, jahr: int) -> str:
                if (jahr, nr) not in self.t:
                    raise gf.NichtImSpeicher(f"{nr}/{jahr}")
                return self.t[(jahr, nr)]
        self.assertEqual(gf.muenze_ausgabe_des_stuecks(Q({(1973, 234): fremd, (1973, 235): nachbar}), 234, 1973, 5000, "1973-05-01"), "1973-05-22")
        # nicht im Zwischenspeicher oder ein Nachbarstück ohne die Verordnung: keine Antwort statt Raten
        self.assertIsNone(gf.muenze_ausgabe_des_stuecks(Q({(1973, 234): fremd}), 234, 1973, 5000, "1973-05-01"))
        self.assertIsNone(gf.muenze_ausgabe_des_stuecks(Q({(1973, 234): fremd, (1973, 235): fremd}), 234, 1973, 5000, "1973-05-01"))
        # das Stück unter der eigenen Nummer hat Vorrang
        self.assertEqual(gf.muenze_ausgabe_des_stuecks(Q({(1973, 234): nachbar.replace("22. Mai", "21. Mai")}), 234, 1973, 5000, None), "1973-05-21")

    def test_belege_stimmen_gegen_den_text(self) -> None:
        # Der Test prüft die Mechanik: Text je Stück aus Ausgabetag (Monat im Wortlaut) und den Teilstücken des Auszugs
        fertig = {}
        for b in gf.MUENZ_BELEGE:
            monat = {v: k for k, v in gf.MONATE_ALT.items() if k != "Januar"}[int(b.ausgabe[5:7])]
            fertig[(b.jahr, b.nr)] = f"Ausgegeben am {int(b.ausgabe[8:]):d}. {monat} {b.jahr}\n" + "\n".join(b.teile) + "\n"

        class Q(gf.Quelle):
            def __init__(self, t: dict) -> None:
                super().__init__(holen=False)
                self.t = t

            def bgbl_alt(self, nr: int, jahr: int) -> str:
                return self.t[(jahr, nr)]
        self.assertEqual(len(gf.muenze_belege(Q(fertig))), len(gf.MUENZ_BELEGE))
        self.assertEqual(len(gf.MUENZ_BELEGE), 12)
        self.assertIn((131, 1981), [(b.nr, b.jahr) for b in gf.MUENZ_BELEGE])
        schlecht = dict(fertig)
        schlecht[(1953, 64)] = schlecht[(1953, 64)].replace("Kupfer", "Blei")
        with self.assertRaises(ValueError):
            gf.muenze_belege(Q(schlecht))
        falscher_tag = dict(fertig)
        falscher_tag[(1963, 178)] = falscher_tag[(1963, 178)].replace("26. Juli", "27. Juli")
        with self.assertRaises(ValueError):
            gf.muenze_belege(Q(falscher_tag))
        # der Auszug muss das geänderte Gesetz nennen (K3-1)
        ohne = gf.MuenzBeleg(5, 1990, "1990-01-02", (178, 1963), ["Irgendein Text"])
        with mock.patch.object(gf, "MUENZ_BELEGE", [ohne]):
            with self.assertRaises(ValueError):
                gf.muenze_belege(Q({(1990, 5): "Ausgegeben am 2. Jänner 1990\nIrgendein Text\n"}))

    def test_reihen_aus_den_auszuegen(self) -> None:
        r = {(x[0], x[1]): x for x in gf.muenz_reihen(gf.MUENZ_BELEGE)}
        self.assertEqual(len(r), 9)
        # 1963: Folgetag der Ausgabe, Reihen und Grenzen aus dem Text
        self.assertEqual(r[(178, 1963)][2:], ("1963-07-27", [1, 2, 5, 10, 20, 50, 100, 200, 500], [500, 1000, 2000, 2500, 5000],
                                              [2, 20, 50], [1, 10, 25], "Grenze.unbegrenzt"))
        # 1946/1950: die höheren Werte im Privatverkehr nur bis 100 S
        self.assertEqual(r[(146, 1946)][7], "Grenze.bis 100")
        self.assertEqual(r[(773, 1974)][4], [500, 1000, 2000, 2500, 5000, 10000])
        self.assertEqual(r[(118, 1980)][4], [2500, 5000, 10000, 50000])
        self.assertEqual(gf.muenz_nennwerte(["wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5 und 10 Schilling (S);"]),
                         [1, 2, 5, 10, 20, 50, 100, 200, 500, 1000])
        self.assertEqual(gf.muenz_annahme_stufen(["von 2 S, Münzen zu 10 g bis von", "20 S, zu 50 g von 50 S, die übrigen Werte ohne Begrenzung"], False),
                         ([2, 20, 50], "Grenze.unbegrenzt"))
        self.assertEqual(gf.muenz_annahme_stufen(["von 1 S, von 10 S, von 25 S, die höheren Werte bis zu einem Gesamtbetrag von 100 S"], True),
                         ([1, 10, 25], "Grenze.bis 100"))
        with self.assertRaises(ValueError):
            gf.muenz_annahme_stufen(["von 1 S, nichts weiter"], True)

    def test_rechtsstaende_gegen_die_lean_datei(self) -> None:
        lean = (gf.ROOT / "AustrianLawLean/Gruppen/Scheidemuenzen.lean").read_text(encoding="utf-8")
        self.assertEqual(gf.muenz_rechtsstaende_pruefen(gf.MUENZ_BELEGE, lean), [])
        # ein veränderter Wert in der Lean-Datei, ein fehlender Eintrag und eine veränderte Reihe der Belege werden gemeldet
        schlecht = lean.replace("[2, 20, 50]", "[2, 20, 60]", 1)
        self.assertNotEqual(schlecht, lean)
        self.assertTrue(gf.muenz_rechtsstaende_pruefen(gf.MUENZ_BELEGE, schlecht))
        weniger = lean.replace("Grenze.bis 100⟩", "Grenze.bis 101⟩", 1)
        self.assertTrue(gf.muenz_rechtsstaende_pruefen(gf.MUENZ_BELEGE, weniger))
        self.assertTrue(gf.muenz_rechtsstaende_pruefen(gf.MUENZ_BELEGE[:-3], lean))
        self.assertTrue(gf.muenz_rechtsstaende_pruefen(gf.MUENZ_BELEGE, "nichts"))

    def test_annahme_fassungen_im_wortlaut(self) -> None:
        # die Stufen und Grenzen der zeitabhängigen Annahmepflicht stehen im Auszug von 1946, 1953 und 1963 (Review K1-1)
        b = {(x.nr, x.jahr): x for x in gf.MUENZ_BELEGE}
        for k in ((146, 1946), (64, 1953)):
            text = re.sub(r"\s+", " ", " ".join(b[k].privat))
            self.assertIn("höheren Werte bis zu", text)
            self.assertIn("Gesamtbetrag von 100 S", text)
        self.assertIn("ohne Begrenzung", re.sub(r"\s+", " ", " ".join(b[(63, 1955)].silber_annahme)))
        self.assertIn("übrigen Werte ohne Begrenzung", re.sub(r"\s+", " ", " ".join(b[(178, 1963)].privat)))

    def test_instanz_und_lean(self) -> None:
        docs = {"10004187": [
            fake_doc("NOR11004223", "§ 0", "BGBl. Nr. 471/1974 zuletzt geändert durch BGBl. Nr. 597/1988", "1989-01-01",
                     "Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer Rundfunk“", SM_TITEL_1974, "10004187"),
            fake_doc("NOR12046090", "§ 1", "BGBl. Nr. 471/1974 zuletzt geändert durch BGBl. Nr. 597/1988", "1989-01-01",
                     "Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer Rundfunk“", "", "10004187"),
            fake_doc("NOR12046091", "§ 2", "BGBl. Nr. 471/1974 zuletzt geändert durch BGBl. Nr. 597/1988", "1989-01-01",
                     "Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer Rundfunk“", "", "10004187"),
            fake_doc("NOR12046092", "§ 3", "BGBl. Nr. 471/1974 zuletzt geändert durch BGBl. Nr. 597/1988", "1989-01-01",
                     "Ausgabe von Scheidemünzen zu 50 Schilling „50 Jahre Österreichischer Rundfunk“", "", "10004187")]}
        docs["10004187"][3]["Data"]["Dokumentliste"] = {"ContentReference": [
            {"ContentType": "MainDocument", "Name": "Hauptdokument"},
            {"ContentType": "EmbeddedAttachment", "Name": "hauptdokument.img1is.png"}]}
        texte = {"NOR11004223": "Zum Außerkrafttreten vgl. § 20 Scheidemünzengesetz 1988, BGBl. Nr. 597/1988. " + SM_KOPF_1974,
                 "NOR12046090": "Zum Außerkrafttreten vgl. § 20 Scheidemünzengesetz 1988, BGBl. Nr. 597/1988. " + SM_PARA1_1974,
                 "NOR12046091": "Zum Außerkrafttretensdatum vgl. § 20 Scheidemünzengesetz 1988, BGBl. Nr. 597/1988. " + SM_PARA2_1974,
                 "NOR12046092": "§ 3. Für die äußere Gestalt der Münze sind die Abbildung und folgende Bestimmungen maßgebend: ..."}

        class Q(FakeQuelle):
            def bgbl_alt(self, nr: int, jahr: int) -> str:
                return SM_BGBL_SEITE
        q = Q(docs, texte)
        offen: list[str] = []
        e = gf.Eintrag("10004187", "x")
        m = gf.muenze(q, e, offen)
        self.assertEqual((m.nr, m.bgbl_jahr, m.nennwert, m.nennwert_titel), (471, 1974, 5000, 5000))
        self.assertEqual((m.verordnet, m.ausgabe_bgbl, m.ausgabe_ab), ("1974-07-09", "1974-08-08", "1974-09-23"))
        self.assertEqual((m.metalle, m.gewicht, m.feingewicht, m.durchmesser), (["silber", "kupfer"], 20000, 12800, 340))
        self.assertEqual((m.bezeichnung, m.abbildung, m.annahme), ("„50 Jahre Österreichischer Rundfunk“", "NOR12046092", None))
        self.assertEqual(m.ermaechtigung.stamm, (178, 1963))
        self.assertEqual(offen, [])
        lean = gf.lean_ermaechtigung(m.ermaechtigung)
        self.assertEqual(lean, "(some { stamm := ⟨BglTeil.alt, 178, 1963⟩, paragraphen := [1], fassungen := [⟨BglTeil.alt, 115, 1973⟩] })")
        self.assertEqual(gf.lean_grenze(None), "Grenze.unbegrenzt")
        self.assertEqual(gf.lean_grenze(50), "Grenze.bis 50")
        # ein Dokument ohne Bild: offen gemeldet, nie erfunden
        docs["10004187"][3]["Data"]["Dokumentliste"] = {}
        offen = []
        m2 = gf.muenze(Q(docs, texte), e, offen)
        self.assertIsNone(m2.abbildung)
        self.assertTrue(any("eingebettete Bilder" in o for o in offen))
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("10004187", "x")]), \
                mock.patch.object(gf, "muenze_belege", lambda q: gf.MUENZ_BELEGE):
            text = gf.scheidemuenzen_lean(Q(docs, texte), [])
        self.assertIn("erzeugt von tools/gruppen_formal.py, nicht von Hand ändern", text)
        self.assertIn("nennwert := 5000, nennwertTitel := some 5000", text)
        self.assertIn("ausgabeBgbl := some ⟨1974, 8, 8⟩, verordnet := some ⟨1974, 7, 9⟩", text)
        self.assertIn("anteile := (some [⟨Metall.silber, 640⟩, ⟨Metall.kupfer, 360⟩])", text)
        self.assertIn("gewichtMg := some 20000, feingewichtMg := some 12800, durchmesserZehntelMm := some 340", text)
        self.assertIn("annahme := none,", text)
        self.assertIn("def belege : List Beleg := [", text)
        self.assertIn("def daten : List Muenze := [", text)


# --- Notarstellen (echte Wortlaute des RIS, Namen der Amtsinhaber durch „N. N.“ ersetzt; RIS, CC BY 4.0, abgerufen am 16. 12. 2026) -----

NO_BREGENZ = ("Auf Grund des § 9 der Notariatsordnung (Gesetz vom 25. Juli 1871, R. G. Bl. Nr. 75) wird im Sprengel des Landesgerichtes "
              "Feldkirch eine zweite Notarstelle in Bregenz errichtet. RGBl. Nr. 75/1871")
NO_LINZ_WELS = ("Auf Grund des § 9 der Notariatsordnung vom 25. Juli 1871, RGBl. Nr. 75, wird je eine weitere Notarstelle im Sprengel des "
                "Landesgerichtes Linz mit dem Amtssitz in der Stadt Linz und im Sprengel des Kreisgerichtes Wels mit dem Amtssitz in "
                "Vöcklabruck errichtet. RGBl. Nr. 75/1871")
NO_WIEN_81_1959 = ("Im Sprengel des Landesgerichtes für Zivilrechtssachen Wien wird a) mit Wirksamkeit vom 1. Jänner 1960 der Amtssitz der "
                   "Notarstelle Wien-Innere Stadt V (letzter Amtsinhaber Dr. N. N.) nach Wien-Donaustadt und der Amtssitz der Notarstelle "
                   "Wien-Innere Stadt VIII (letzter Amtsinhaber Dr. N. N.) nach Mödling verlegt, b) mit Ablauf des 31. Dezember 1960 die "
                   "Notarstelle Wien-Landstraße III (Amtsinhaber Dr. N. N.) aufgelassen.")
NO_DORNBIRN = ("Im Sprengel des Landesgerichtes Feldkirch wird der Amtssitz der Notarstelle Dornbirn II (derzeitiger Amtsinhaber: "
               "öffentlicher Notar Dr. N. N.) mit Wirksamkeit vom 1. Februar 2002 nach Lustenau verlegt.")
NO_GERAS = "Im Sprengel des Landesgerichtes Krems an der Donau wird die Notarstelle Geras mit Ablauf des 16. Oktober 2001 aufgelassen."
NO_KOEFLACH = ("Auf Grund des § 9 der Notariatsordnung vom 25. Juli 1871, RGBl. Nr. 75, wird mit Wirksamkeit vom 1. April 1960 eine weitere "
               "Notarstelle im Sprengel des Landesgerichtes für Zivilrechtsachen Graz mit dem Amtssitz in Köflach errichtet. RGBl. Nr. 75/1871")
NO_DONAUSTADT = ("Im Sprengel des Landesgerichtes für Zivilrechtssachen Wien wird mit Wirksamkeit vom 1. Jänner 1986 und vom 1. Feber 1989 "
                 "je eine weitere Notarstelle mit dem Amtssitz in Wien-Donaustadt errichtet.")
NO_GRAZ_2008 = ("Im Sprengel des Landesgerichtes für Zivilrechtssachen Graz werden mit Wirksamkeit vom 1. Jänner 2008 zwei Notarstellen mit dem "
                "Amtssitz in Gratkorn, eine Notarstelle mit dem Amtssitz in Kalsdorf bei Graz und eine Notarstelle mit dem Amtssitz in "
                "Unterpremstätten errichtet.")
NO_MATZEN = "§ 2. Im Sprengel des Kreisgerichtes Korneuburg wird der Amtssitz der Notarstelle Matzen nach Gänserndorf verlegt."
NO_INKRAFT_1964 = "§ 3. Diese Verordnung tritt mit 1. Juli 1964 in Kraft."
NO_UNBEKANNT = "Im Sprengel des Landesgerichtes Linz wird die Notarstelle Linz geteilt."

NO_KOPF_BREGENZ = ("Errichtung einer zweiten Notarstelle in Bregenz BGBl. Nr. 89/1947 V § 0 29.05.1947 27/02 Notare Verordnung des "
                   "Bundesministeriums für Justiz vom 8. März 1947 über die Errichtung einer zweiten Notarstelle in Bregenz. StF: BGBl. "
                   "Nr. 89/1947 e-rk3 19.11.2018 20010381 NOR40209368")
NO_ART1_BREGENZ = ("Errichtung einer zweiten Notarstelle in Bregenz BGBl. Nr. 89/1947 V Art. 1 29.05.1947 27/02 Notare " + NO_BREGENZ +
                   " 19.11.2018 20010381 NOR40209369")
NO_KOPF_GERAS = ("Auflassung der Notarstelle Geras BGBl. II Nr. 374/2001 24.10.2001 Verordnung des Bundesministers für Justiz betreffend die "
                 "Auflassung der Notarstelle Geras StF: BGBl. II Nr. 374/2001 Auf Grund des § 9 der Notariatsordnung wird verordnet:")
NO_ART1_GERAS = "Auflassung der Notarstelle Geras BGBl. II Nr. 374/2001 Art. 1 24.10.2001 " + NO_GERAS
NO_STUECK_GERAS = ("P. b. b. Verlagspostamt 1030 Wien\n\nBUNDESGESETZBLATT\nFÜR DIE REPUBLIK ÖSTERREICH\nJahrgang 2001\n\nAusgegeben am 23. Oktober "
                   "2001\n\nTeil II\n\n374. Verordnung: Auflassung der Notarstelle Geras\n\n374. Verordnung des Bundesministers für Justiz "
                   "betreffend die Auflassung der Notarstelle\nGeras\n")
NO_STUECK_1963 = ("BUNDESGESETZBLATT\nFÜR DIE REPUBLIK ÖSTERREICH\nJahrgang 1963\n\nAusgegeben am 10. Dezember 1963\n\n83. Stück\n\n"
                  "275. Verordnung:\n2 7 6 . Verordnung:\n\nAbänderung der Veterinärbehördlichen Einfuhr- und Durchfuhrverordnung.\n"
                  "Errichtung einer 6. Notarstelle in Innsbruck und einer 2. Notarstelle in\nFeldkirch.\n")


class TestNotare(unittest.TestCase):
    def test_errichten_und_zahlwoerter(self) -> None:
        m = gf.no_massnahmen(NO_BREGENZ)
        self.assertEqual(m, [gf.NoMassnahme("errichten", "Landesgericht Feldkirch", "Bregenz", None, None, 1, None, None)])
        m = gf.no_massnahmen(NO_LINZ_WELS)     # je eine weitere … in A und in B: zwei Sprengel, zwei Maßnahmen
        self.assertEqual([(x.sprengel, x.ort, x.zahl) for x in m or []],
                         [("Landesgericht Linz", "Linz", 1), ("Kreisgericht Wels", "Vöcklabruck", 1)])
        m = gf.no_massnahmen(NO_GRAZ_2008)     # „zwei Notarstellen mit dem Amtssitz in Gratkorn, eine … in Kalsdorf bei Graz“
        self.assertEqual([(x.ort, x.zahl, x.wirkung) for x in m or []],
                         [("Gratkorn", 2, ("ab", "2008-01-01")), ("Kalsdorf bei Graz", 1, ("ab", "2008-01-01")),
                          ("Unterpremstätten", 1, ("ab", "2008-01-01"))])

    def test_wirksamkeit_zwei_tage_und_ablauf(self) -> None:
        m = gf.no_massnahmen(NO_DONAUSTADT)    # „vom 1. Jänner 1986 und vom 1. Feber 1989 je eine“: zwei Maßnahmen mit je einem Tag
        self.assertEqual([x.wirkung for x in m or []], [("ab", "1986-01-01"), ("ab", "1989-02-01")])
        m = gf.no_massnahmen(NO_GERAS)         # „mit Ablauf des 16. Oktober 2001“: nicht der Tag selbst, sondern nach seinem Ende
        self.assertEqual(m, [gf.NoMassnahme("auflassen", "Landesgericht Krems an der Donau", None, "Geras", None, 1, None,
                                            ("ablauf", "2001-10-16"))])
        m = gf.no_massnahmen(NO_MATZEN)        # ohne Tag der Wirksamkeit: `None`, nie der Tag der Verordnung
        self.assertEqual([x.wirkung for x in m or []], [None])

    def test_verlegen_und_nummer_der_stelle(self) -> None:
        m = gf.no_massnahmen(NO_DORNBIRN)      # „Dornbirn II“ ist die zweite Stelle in Dornbirn
        self.assertEqual(m, [gf.NoMassnahme("verlegen", "Landesgericht Feldkirch", "Lustenau", "Dornbirn", 2, 1, None, ("ab", "2002-02-01"))])
        m = gf.no_massnahmen(NO_WIEN_81_1959)  # Aufzählung a) und b), römische Nummern, Verlegen und Auflassen in einem Satz
        self.assertEqual([(x.art, x.ort, x.von, x.von_nr, x.wirkung) for x in m or []],
                         [("verlegen", "Wien-Donaustadt", "Wien-Innere Stadt", 5, ("ab", "1960-01-01")),
                          ("verlegen", "Mödling", "Wien-Innere Stadt", 8, ("ab", "1960-01-01")),
                          ("auflassen", None, "Wien-Landstraße", 3, ("ablauf", "1960-12-31"))])

    def test_namen_der_amtsinhaber_nicht_uebernommen(self) -> None:
        for t in (NO_WIEN_81_1959, NO_DORNBIRN):
            b = gf.no_bereinigt(t)
            self.assertNotIn("Amtsinhaber", b)
            self.assertNotIn("N. N.", b)
        self.assertEqual(gf.no_bereinigt("§ 1. Im Sprengel des Landesgerichtes Linz wird eine Notarstelle in Linz errichtet. RGBl. Nr. 75/1871"),
                         "Im Sprengel des Landesgerichtes Linz wird eine Notarstelle in Linz errichtet.")

    def test_schreibweisen_werden_vereinheitlicht(self) -> None:
        m = gf.no_massnahmen(NO_KOEFLACH)      # „Zivilrechtsachen“ (Tippfehler im RIS) wird zu „Zivilrechtssachen“
        self.assertEqual(m[0].sprengel, "Landesgericht für Zivilrechtssachen Graz")
        self.assertEqual(gf.no_sprengel("Landesgerichtes Wr. Neustadt"), "Landesgericht Wiener Neustadt")
        self.assertEqual(gf.no_sprengel("Landesgerichtes Sankt Pölten"), "Landesgericht St. Pölten")
        self.assertEqual(gf.no_sprengel("Kreisgerichtes Korneuburg"), "Kreisgericht Korneuburg")   # Kreisgericht bleibt in den Daten, das Lean-Modul gleicht es an
        self.assertEqual(gf.no_stelle("Dornbirn II"), ("Dornbirn", 2))
        self.assertEqual(gf.no_stelle("Wien-Innere Stadt XXIII"), ("Wien-Innere Stadt", 23))
        self.assertEqual(gf.no_stelle("Geras"), ("Geras", None))

    def test_unbekannte_form_ist_none(self) -> None:
        self.assertIsNone(gf.no_massnahmen(NO_UNBEKANNT))     # nie geraten
        self.assertEqual(gf.no_massnahmen(NO_INKRAFT_1964), [])   # nur eine Inkrafttretensbestimmung: keine Maßnahme

    def test_ingress_alt_im_wortlaut(self) -> None:
        m = gf.no_massnahmen(NO_BREGENZ)       # der Ingress „Auf Grund des § 9 …“ steht in den ältesten Verordnungen im Wortlaut
        self.assertEqual(len(m or []), 1)
        self.assertIsNotNone(gf.NO_ALT_VOR.match(gf.no_bereinigt(NO_BREGENZ)))
        self.assertIsNotNone(gf.NO_INKRAFT.match(gf.no_bereinigt(NO_INKRAFT_1964)))
        self.assertEqual(gf.no_datum_iso(gf.NO_INKRAFT.match(gf.no_bereinigt(NO_INKRAFT_1964)), "i"), "1964-07-01")

    def test_titel_arten_orte_ordnungszahlen(self) -> None:
        t = gf.no_titel("Errichtung einer 6. Notarstelle in Innsbruck und einer 2. Notarstelle in Feldkirch")
        self.assertEqual((t.arten, t.orte, t.ordnungen), (["errichten"], ["Innsbruck", "Feldkirch"], [("Innsbruck", 6), ("Feldkirch", 2)]))
        t = gf.no_titel("Errichtung einer vierten Notarstelle in Wien-Döbling")
        self.assertEqual((t.orte, t.ordnungen), (["Wien-Döbling"], [("Wien-Döbling", 4)]))
        t = gf.no_titel("Errichtung von zwei Notarstellen in Wien-Donaustadt")     # eine Zahl, keine Ordnungszahl
        self.assertEqual(t.ordnungen, [])
        self.assertIsNone(gf.no_titel("Notarstellen im Sprengel des Landesgerichtes für Zivilrechtssachen Wien"))   # keine Art: nie geraten

    def test_titel_orte_ohne_doppelte(self) -> None:
        # derselbe Ort wird von der Errichtungs- und der Auflassungs-Form gefunden, steht aber nur einmal in der Liste (Reihenfolge des Kurztitels)
        t = gf.no_titel("Auflassung einer Notarstelle in Wien")
        self.assertEqual(t.orte, ["Wien"])
        t = gf.no_titel("Errichtung von zwei Notarstellen in Wien-Penzing und Auflassung einer Notarstelle in Wien-Hietzing")
        self.assertEqual(t.orte, ["Wien-Penzing", "Wien-Hietzing"])

    def test_mehrere_tage_und_orte_werden_nicht_geraten(self) -> None:
        # mehrere Tage mit mehreren Orten: Ob jeder Ort jeden Tag bekommt, steht nicht da
        spr = "Im Sprengel des Landesgerichtes für Zivilrechtssachen Wien wird "
        self.assertIsNone(gf.no_massnahmen(spr + "mit Wirksamkeit vom 1. Jänner 1986 und vom 1. Feber 1989 je eine weitere Notarstelle mit dem "
                                                 "Amtssitz in Wien-Donaustadt und in Wien-Floridsdorf errichtet."))
        # zwei Tage ohne „je“: unklar, ob eine Stelle oder je eine
        self.assertIsNone(gf.no_massnahmen(spr + "mit Wirksamkeit vom 1. Jänner 1986 und vom 1. Feber 1989 eine weitere Notarstelle mit dem "
                                                 "Amtssitz in Wien-Donaustadt errichtet."))
        # der erste Tag „mit Ablauf des“: das zweite „vom“ wäre geraten
        self.assertIsNone(gf.no_massnahmen(spr + "mit Ablauf des 31. Dezember 1985 und vom 1. Feber 1989 je eine weitere Notarstelle mit dem "
                                                 "Amtssitz in Wien-Donaustadt errichtet."))
        # zwei Notarstellen für zwei Orte ohne „je“: zwei zusammen oder zwei für jeden Ort?
        self.assertIsNone(gf.no_massnahmen(spr + "mit Wirksamkeit vom 1. Jänner 2008 zwei Notarstellen mit dem Amtssitz in Wien-Donaustadt und "
                                                 "Wien-Floridsdorf errichtet."))
        # mit „je“ und zwei Orten, ein Tag: eindeutig
        m = gf.no_massnahmen(spr + "mit Wirksamkeit vom 1. Jänner 2008 je zwei Notarstellen mit dem Amtssitz in Wien-Donaustadt und "
                                   "Wien-Floridsdorf errichtet.")
        self.assertEqual([(x.ort, x.zahl, x.wirkung) for x in m or []],
                         [("Wien-Donaustadt", 2, ("ab", "2008-01-01")), ("Wien-Floridsdorf", 2, ("ab", "2008-01-01"))])

    def test_wirksamkeit_ablauf_am_monatsende(self) -> None:
        # „mit Ablauf des 28. Februar 1991“ ist der Tag selbst („ablauf“); den Folgetag (1. März) rechnet erst das Lean-Modul nach dem Kalender
        m = gf.no_massnahmen("Im Sprengel des Landesgerichtes Linz wird die Notarstelle Linz mit Ablauf des 28. Februar 1991 aufgelassen.")
        self.assertEqual([x.wirkung for x in m or []], [("ablauf", "1991-02-28")])
        m = gf.no_massnahmen("Im Sprengel des Landesgerichtes Linz wird die Notarstelle Linz mit Ablauf des 31. Dezember 1977 aufgelassen.")
        self.assertEqual([x.wirkung for x in m or []], [("ablauf", "1977-12-31")])
        self.assertEqual(gf.lean_wirkung(("ablauf", "1991-02-28")), "some (.nachAblauf ⟨1991, 2, 28⟩)")

    def test_ermaechtigung_im_eingang(self) -> None:
        self.assertEqual(gf.no_grundlage("Auf Grund des § 9 Notariatsordnung, RGBl. Nr. 75/1871, zuletzt geändert durch das Bundesgesetz "
                                         "BGBl. I Nr. 92/2006, wird verordnet:"), (9, ("I", 92, 2006)))
        self.assertEqual(gf.no_grundlage("Auf Grund des § 9 der Notariatsordnung vom 25. Juli 1871, RGBl. Nr. 75, wird verordnet:"), (9, None))
        # Tippfehler im RIS-Text („Notariatsverordnung“) wird gelesen und in den Befunden genannt
        self.assertEqual(gf.no_grundlage("Auf Grund des § 9 der Notariatsverordnung vom 25. Juli 1871, RGBl. Nr. 75, wird verordnet:"), (9, None))
        self.assertIsNone(gf.no_grundlage("Auf Grund des § 5 des Gesetzes über etwas Unbekanntes wird verordnet:"))

    def test_fundstelle_und_tag_der_verordnung(self) -> None:
        self.assertEqual(gf.no_kundmachung("BGBl. Nr. 89/1947"), ("", 89, 1947))
        self.assertEqual(gf.no_kundmachung("BGBl. II Nr. 374/2001"), ("II", 374, 2001))
        self.assertEqual(gf.no_kundmachung("JMVBl. Nr. 5/1885"), ("JMVBl", 5, 1885))
        self.assertIsNone(gf.no_kundmachung("etwas anderes"))
        self.assertEqual(gf.no_verordnet("Verordnung des Bundesministers für Justiz vom 2. Dezember 1985 betreffend die Errichtung"), "1985-12-02")
        self.assertIsNone(gf.no_verordnet("Verordnung der Bundesministerin für Justiz über die Errichtung weiterer Notarstellen"))   # ab 1997 kein Datum

    def test_ausgabe_und_stueck(self) -> None:
        self.assertEqual(gf.no_ausgabe(NO_STUECK_GERAS), "2001-10-23")
        self.assertTrue(gf.no_stueck_enthaelt(NO_STUECK_GERAS, 374, "II", None, "Auflassung der Notarstelle Geras"))
        self.assertFalse(gf.no_stueck_enthaelt(NO_STUECK_GERAS, 375, "II", None, "Auflassung der Notarstelle Wien"))
        # verstümmelte Nummern der alten Stücke („2 7 6 . Verordnung:“) und der Kurztitel im Inhaltsverzeichnis
        self.assertTrue(gf.no_stueck_enthaelt(NO_STUECK_1963, 276, "", None))
        self.assertEqual(gf.no_ausgabe(NO_STUECK_1963), "1963-12-10")
        self.assertFalse(gf.no_stueck_enthaelt("Jahrgang 1963\nAusgegeben am 10. Dezember 1963\n277. Verordnung: Änderung der Postordnung.\n", 277, "", None))

    def test_instanz_geras_und_lean(self) -> None:
        docs = {"20001615": [
            fake_doc("NOR30001758", "§ 0", "BGBl. II Nr. 374/2001", "2001-10-24", "Auflassung der Notarstelle Geras",
                     "Verordnung des Bundesministers für Justiz betreffend die Auflassung der Notarstelle Geras<br/>StF: BGBl. II Nr. 374/2001",
                     "20001615"),
            fake_doc("NOR40024594", "Art. 1", "BGBl. II Nr. 374/2001", "2001-10-24", "Auflassung der Notarstelle Geras", "", "20001615")]}
        texte = {"NOR30001758": NO_KOPF_GERAS, "NOR40024594": NO_ART1_GERAS}

        class Q(FakeQuelle):
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                return NO_STUECK_GERAS
        q = Q(docs, texte)
        offen: list[str] = []
        n = gf.notar(q, gf.Eintrag("20001615", "x"), offen)
        self.assertEqual((n.teil, n.nr, n.jahr, n.ausgabe, n.inkraft), ("II", 374, 2001, "2001-10-23", "2001-10-24"))
        self.assertEqual(n.grundlage, (9, None))
        self.assertEqual(n.titel_arten, ["auflassen"])
        self.assertEqual(n.titel_orte, ["Geras"])
        self.assertEqual(n.massnahmen[0].wirkung, ("ablauf", "2001-10-16"))
        self.assertEqual(offen, [])
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20001615", "x")]):
            text = gf.notarstellen_lean(q, [])
        self.assertIn("erzeugt von tools/gruppen_formal.py, nicht von Hand ändern", text)
        self.assertIn("organ := .bgbl ⟨BglTeil.ii, 374, 2001⟩", text)
        self.assertIn("ausgabe := some ⟨2001, 10, 23⟩, inkraft := ⟨2001, 10, 24⟩, inkraftText := none", text)
        self.assertIn("massnahmen := some [⟨.auflassen, some \"Landesgericht Krems an der Donau\", none, some \"Geras\", none, some 1, none, "
                      "some (.nachAblauf ⟨2001, 10, 16⟩)⟩]", text)
        self.assertIn("def daten : List Verordnung := [", text)

    def test_instanz_ordnungszahl_und_jmvbl(self) -> None:
        docs = {"1": [fake_doc("NOR1", "§ 0", "BGBl. Nr. 89/1947", "1947-05-29", "Errichtung einer zweiten Notarstelle in Bregenz",
                               "Verordnung des Bundesministeriums für Justiz vom 8. März 1947 über die Errichtung einer zweiten Notarstelle in "
                               "Bregenz.<br/>StF: BGBl. Nr. 89/1947", "1"),
                      fake_doc("NOR2", "Art. 1", "BGBl. Nr. 89/1947", "1947-05-29", "Errichtung einer zweiten Notarstelle in Bregenz", "", "1")],
                "2": [fake_doc("NOR3", "§ 0", "JMVBl. Nr. 5/1885", "1885-02-19",
                               "Vorgang bei der Erledigung des Besetzungsaktes über eine Notarstelle", "Verordnung vom 31. Dezember 1884", "2"),
                      fake_doc("NOR4", "§ 1", "JMVBl. Nr. 5/1885", "1885-02-19", "Vorgang bei der Erledigung des Besetzungsaktes", "", "2")]}
        texte = {"NOR1": NO_KOPF_BREGENZ, "NOR2": NO_ART1_BREGENZ,
                 "NOR3": "Vorgang bei der Erledigung des Besetzungsaktes über eine Notarstelle JMVBl. Nr. 5/1885 § 0 19.02.1885",
                 "NOR4": "Vorgang bei der Erledigung des Besetzungsaktes JMVBl. Nr. 5/1885 § 1 19.02.1885 Der Gerichtshof berichtet."}

        class Q(FakeQuelle):
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                return ("Jahrgang 1947\nAusgegeben am 28. Mai 1947\n89. Verordnung: Errichtung einer zweiten Notarstelle in Bregenz.\n")
        q = Q(docs, texte)
        offen: list[str] = []
        n = gf.notar(q, gf.Eintrag("1", "x"), offen)
        self.assertEqual((n.massnahmen[0].ordnung, n.massnahmen[0].zahl, n.ausgabe, n.verordnet), (2, 1, "1947-05-28", "1947-03-08"))
        self.assertEqual(n.grundlage, (9, None))        # der Ingress steht im Wortlaut (Art. 1)
        v = gf.notar(q, gf.Eintrag("2", "x"), offen)     # Verfahrensverordnung im JMVBl: keine Maßnahme an einer Stelle, kein Tag der Ausgabe
        self.assertEqual((v.teil, v.ausgabe, v.grundlage, [m.art for m in v.massnahmen]), ("JMVBl", None, None, ["verfahren"]))
        self.assertEqual(offen, [])
        self.assertEqual(gf.lean_organ(v), ".jmvbl 5 1885")
        self.assertEqual(gf.lean_notar_grundlage((9, ("I", 92, 2006))), "some ⟨9, some ⟨BglTeil.i, 92, 2006⟩⟩")
        self.assertEqual(gf.lean_wirkung(None), "none")
        self.assertEqual(gf.lean_wirkung(("ab", "2002-02-01")), "some (.ab ⟨2002, 2, 1⟩)")


class TestNotareAusgang(unittest.TestCase):
    """Befund 3 und 16: Fehlt etwas im Zwischenspeicher, endet `--pruefen` mit Exit 2, nicht mit „weicht ab“ (Exit 1)."""

    def test_eigenes_stueck_fehlt_ist_nicht_im_speicher(self) -> None:
        class Q(FakeQuelle):
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                raise gf.NichtImSpeicher(f"BGBl. Nr. {nr}/{jahr}")
        with self.assertRaises(gf.NichtImSpeicher):
            gf.no_ausgabe_des_stuecks(Q({}, {}), "", 89, 1947, "1947-03-08", "Errichtung einer zweiten Notarstelle in Bregenz")

    def test_nachbarstueck_fehlt_ist_nicht_gefunden(self) -> None:
        stueck = "Jahrgang 1947\nAusgegeben am 28. Mai 1947\n89. Verordnung: Errichtung einer zweiten Notarstelle in Bregenz.\n"

        class Q(FakeQuelle):
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                if nr == 89:
                    return stueck
                raise gf.NichtImSpeicher(f"BGBl. Nr. {nr}/{jahr}")
        self.assertEqual(gf.no_ausgabe_des_stuecks(Q({}, {}), "", 89, 1947, None, "Errichtung einer zweiten Notarstelle in Bregenz"), "1947-05-28")

        class Q2(FakeQuelle):          # das Stück ist im Speicher, führt die Verordnung aber nicht, die Nachbarn fehlen: nicht gefunden
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                if nr == 89:
                    return "Jahrgang 1947\nAusgegeben am 28. Mai 1947\n90. Verordnung: Etwas anderes.\n"
                raise gf.NichtImSpeicher(f"BGBl. Nr. {nr}/{jahr}")
        self.assertIsNone(gf.no_ausgabe_des_stuecks(Q2({}, {}), "", 89, 1947, None, "Errichtung einer zweiten Notarstelle in Bregenz"))

    def test_pdf_nicht_abrufbar_ist_nicht_gelesen(self) -> None:
        class Q(FakeQuelle):
            def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
                raise ValueError("PDF nicht abrufbar")
        self.assertIsNone(gf.no_ausgabe_des_stuecks(Q({}, {}), "II", 374, 2001, None, "Auflassung der Notarstelle Geras"))

    def test_main_ohne_zwischenspeicher_ist_exit_2(self) -> None:
        with mock.patch.object(gf.zwischenspeicher, "finde", lambda *a, **k: None), contextlib.redirect_stderr(io.StringIO()) as err:
            self.assertEqual(gf.main(["--pruefen", "--gruppe", "notare"]), 2)
        self.assertIn("nicht im Zwischenspeicher", err.getvalue())

    def test_main_mit_teilweisem_zwischenspeicher_ist_exit_2(self) -> None:
        def erzeuge(q: gf.Quelle, offen: list[str]) -> str:       # wie `notarstellen_lean`, wenn ein Stück der alten Ausgabe fehlt
            raise gf.NichtImSpeicher("BGBl. Nr. 89/1947 (BGBl authentisch, Text des Stücks)")
        with mock.patch.dict(gf.GRUPPEN, {"notare": ("AustrianLawLean/Gruppen/NotarstellenDaten.lean", erzeuge)}), \
                contextlib.redirect_stderr(io.StringIO()):
            self.assertEqual(gf.main(["--pruefen", "--gruppe", "notare"]), 2)


# --- Gruppe 6: Kundmachungen von Entscheidungen des VfGH (RIS, CC BY 4.0, abgerufen am 16. 12. 2026) -------------------------

VF_KT_TIROL = ("VfGH-Aufhebung Tiroler Ladenschlußverordnung BGBl. Nr. 676/1989 Art. 1 30.12.1989 1. Der Verfassungsgerichtshof hat mit Erkenntnis vom 14. März 1988, "
               "V 36/86-13, V 22/87-8, V 88/87-18, V 22/88-6, in der Fassung der Berichtigung vom 27. April 1988, V 36/86-14, V 22/87-9, V 88/87-19, V 22/88-7, den § 2 Abs. 2 "
               "der Verordnung des Landeshauptmannes von Tirol vom 15. Juni 1965 über die Regelung des Ladenschlusses an Werktagen (Tiroler Ladenschlußverordnung 1965), LGBl. Nr. 19/1965, "
               "als gesetzwidrig aufgehoben. 2. Die Aufhebung tritt mit Ablauf des 30. November 1988 in Kraft.")
VF_KT_SBG = ("VfGH-Ausspruch, dass die Verordnung des Rektorats der Universität Salzburg über Zulassungsregelungen für das Bachelorstudium Psychologie gesetzwidrig war "
             "BGBl. II Nr. 256/2010 K Art. 1 14.08.2010 10/07 Verfassungs- und Verwaltungsgerichtsbarkeit Der Verfassungsgerichtshof hat mit Erkenntnis vom 17. Juni 2010, V 6/10-9, "
             "der Bundesministerin für Wissenschaft und Forschung zugestellt am 15. Juli 2008, ausgesprochen, dass die Verordnung des Rektorats (der Universität Salzburg) über "
             "Zulassungsregelungen, kundgemacht im Mitteilungsblatt der Universität Salzburg, ausgegeben am 11. April 2007, 30. Stück, Nr. 93, gesetzwidrig war. "
             "15.02.2023 20006922 NOR40121815")
VF_KT_SATZUNG = ("VfGH-Aufhebung des 4. Teils der Satzung der Pädagogischen Hochschule Salzburg BGBl. II Nr. 214/2017 K Art. 1 08.08.2017 10/07 Verfassungs- und "
                 "Verwaltungsgerichtsbarkeit Der Verfassungsgerichtshof hat mit Erkenntnis vom 28. Juni 2017, V 22/2017-13, der Bundesministerin für Bildung zugestellt am 12. Juli 2017, "
                 "zu Recht erkannt: Der 4. Teil der Satzung der Pädagogischen Hochschule Salzburg, Mitteilungsblatt der Pädagogischen Hochschule Salzburg, Nr. 2/2015, wird als "
                 "verfassungswidrig aufgehoben. 19.08.2020 20009958 NOR40196283")
VF_KT_BURGENLAND = ("Burgenland VfGH - Aufhebung der §§ 10a und 10b des Burgenländischen Mindestsicherungsgesetzes LGBl.Nr. 82/2018 K Art. 1 28.12.2018 0700 Landesgesetzblatt, "
                    "Kundmachung, Verlautbarung Der Verfassungsgerichtshof hat mit Erkenntnis vom 1. Dezember 2018, G 308/2018-8, ausgesprochen, dass §§ 10a und 10b des "
                    "Burgenländischen Mindestsicherungsgesetzes, LGBl. Nr. 76/2010, in der Fassung des Gesetzes LGBl. Nr. 20/2017, als verfassungswidrig aufgehoben werden. "
                    "09.01.2019 12.11.2025 20001193 LBG40020525")
VF_KT_BVERGG = ("VfGH-Ausspruch, dass § 6 Abs. 1 Z 1 des Bundesvergabegesetzes verfassungswidrig war und § 11 Abs. 1 Z 1 des Bundesvergabegesetzes 1997 aufgehoben wird "
                "BGBl. I Nr. 200/1999 K Art. 1 04.12.1999 10/07 Verfassungs- und Verwaltungsgerichtsbarkeit (1) Der Verfassungsgerichtshof hat mit Erkenntnis vom 30. September 1999, "
                "G 44-46/99-11, dem Bundeskanzler zugestellt am 4. November 1999, ausgesprochen, daß § 6 Abs. 1 Z 1 des Bundesvergabegesetzes, BGBl. Nr. 462/1993, verfassungswidrig war. "
                "(2) Der Verfassungsgerichtshof hat im selben Erkenntnis § 11 Abs. 1 Z 1 des Bundesvergabegesetzes 1997, BGBl. I Nr. 56, als verfassungswidrig aufgehoben. "
                "(3) Die Aufhebung tritt mit Ablauf des 31. Dezember 2000 in Kraft. (4) Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft. "
                "BGBl. I Nr. 56/1997 15.02.2023 20000094 NOR40000853")
VF_KT_WIEN = ("VfGH-Aufhebung Wiener Ladenschluß-Verordnung BGBl. Nr. 550/1989 Art. 1 25.11.1989 1. Der Verfassungsgerichtshof hat mit Erkenntnis vom 28. September 1989, V 82/87-33, "
              "dem Bundesminister für wirtschaftliche Angelegenheiten zugestellt am 13. Oktober 1989, § 1 der Verordnung des Landeshauptmannes von Wien vom 15. November 1965 über den "
              "Ladenschluß an Werktagen (Wiener Ladenschlußverordnung), LGBl. Nr. 21/1965, als gesetzwidrig aufgehoben. 2. Die Aufhebung tritt mit Ablauf des 30. November 1989 in Kraft.")
VF_INGRESS_139 = ("Kundmachung des Bundesministers für Wissenschaft und Forschung über den Ausspruch des Verfassungsgerichtshofes, dass eine Verordnung gesetzwidrig war StF: BGBl. II Nr. 256/2010 "
                  "Gemäß Art. 139 Abs. 5 B-VG und gemäß §§ 59 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85/1953, wird kundgemacht:")
VF_INGRESS_140 = ("Kundmachung des Bundeskanzlers über den Ausspruch des Verfassungsgerichtshofes, dass § 5 Abs. 5 des Kinderbetreuungsgeldgesetzes verfassungswidrig war "
                  "StF: BGBl. I Nr. 21/2007 Gemäß Art. 140 Abs. 5 B-VG und gemäß §§ 64 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, wird kundgemacht:")


class TestVfghMuster(unittest.TestCase):
    def test_koerper_ohne_kopf_und_schluss(self) -> None:
        b = gf.vf_koerper(VF_KT_SBG, "Art. 1")
        self.assertTrue(b.startswith("Der Verfassungsgerichtshof hat mit Erkenntnis vom 17. Juni 2010"))
        self.assertTrue(b.endswith("gesetzwidrig war."))
        self.assertIsNone(gf.vf_koerper("Ein ganz anderer Text", "Art. 1"))
        self.assertTrue(gf.vf_koerper(VF_KT_BURGENLAND, "Art. 1").endswith("aufgehoben werden."))        # zwei Daten vor der Dokumentnummer

    def test_erkenntnis_und_geschaeftszahlen(self) -> None:
        b = gf.vf_koerper(VF_KT_TIROL, "Art. 1")
        self.assertEqual(gf.vf_erkenntnisse(b), [gf.VfErkenntnis("1988-03-14", [("V", 36, 1986), ("V", 22, 1987), ("V", 88, 1987), ("V", 22, 1988)])])
        self.assertEqual(gf.vf_erkenntnisse(gf.vf_koerper(VF_KT_BVERGG, "Art. 1")),
                         [gf.VfErkenntnis("1999-09-30", [("G", 44, 1999), ("G", 45, 1999), ("G", 46, 1999)])])    # „G 44-46/99-11“ ist ein Bereich
        self.assertEqual(gf.vf_erkenntnisse(gf.vf_koerper(VF_KT_WIEN, "Art. 1")), [gf.VfErkenntnis("1989-09-28", [("V", 82, 1987)])])

    def test_geschaeftszahl_nicht_gelesen_ist_none(self) -> None:
        erk = gf.vf_erkenntnisse("Der Verfassungsgerichtshof hat mit Erkenntnis vom 5. Mai 2004, Aktenzeichen unbekannt, zu Recht erkannt: …")
        self.assertEqual(erk, [gf.VfErkenntnis("2004-05-05", None)])
        self.assertIsNone(gf.vf_erkenntnisse("Der Verfassungsgerichtshof hat entschieden."))

    def test_zugestellt_auch_mit_schreibfehler_im_jahr(self) -> None:
        b = gf.vf_koerper(VF_KT_SBG, "Art. 1")
        self.assertEqual(gf.vf_zugestellt(b), "2008-07-15")           # der Text sagt 2008, das Erkenntnis ist von 2010
        self.assertEqual(gf.vf_erkenntnisse(b)[0].datum, "2010-06-17")
        self.assertIsNone(gf.vf_zugestellt("ohne Zustellung"))

    def test_aussprueche(self) -> None:
        self.assertEqual(gf.vf_aussprueche(gf.vf_koerper(VF_KT_TIROL, "Art. 1"), "VfGH-Aufhebung X"), (["aufhebung"], ["gesetzwidrig"]))
        self.assertEqual(gf.vf_aussprueche(gf.vf_koerper(VF_KT_SBG, "Art. 1"), "VfGH-Ausspruch X"), (["feststellung"], ["gesetzwidrig"]))
        self.assertEqual(gf.vf_aussprueche(gf.vf_koerper(VF_KT_SATZUNG, "Art. 1"), "VfGH-Aufhebung X"), (["aufhebung"], ["verfassungswidrig"]))
        self.assertEqual(gf.vf_aussprueche(gf.vf_koerper(VF_KT_BURGENLAND, "Art. 1"), "VfGH - Aufhebung X"), (["aufhebung"], ["verfassungswidrig"]))
        self.assertEqual(gf.vf_aussprueche(gf.vf_koerper(VF_KT_BVERGG, "Art. 1"), "VfGH-Ausspruch X"), (["aufhebung", "feststellung"], ["verfassungswidrig"]))

    def test_aussprueche_zeitlich_begrenzt_und_alte_schreibweise(self) -> None:
        self.assertEqual(gf.vf_aussprueche("… ausgesprochen, dass § 16 Abs. 2 des NAG war bis zum Ablauf des 29. September 2015 verfassungswidrig.", "VfGH-Ausspruch X"),
                         (["feststellung"], ["verfassungswidrig"]))
        self.assertEqual(gf.vf_aussprueche("… hat § 2 als gesetzeswidrig aufgehoben.", "VfGH-Aufhebung X"), (["aufhebung"], ["gesetzwidrig"]))

    def test_kompetenzfeststellung_nur_ueber_den_titel(self) -> None:
        rechtssatz = "Z. 1. Die Angelegenheit … fällt in die Zuständigkeit des Bundes."
        self.assertEqual(gf.vf_aussprueche(rechtssatz, "Kompetenzfeststellung durch den VfGH"), (["kompetenz"], []))
        self.assertEqual(gf.vf_aussprueche(rechtssatz + " Die Verordnung war gesetzwidrig.", "Kompetenzfeststellung durch den VfGH"), (None, None))
        self.assertEqual(gf.vf_aussprueche("Ganz anderer Wortlaut.", "VfGH-Aufhebung X"), (None, None))          # nicht geraten

    def test_frist(self) -> None:
        self.assertEqual(gf.vf_ausser_kraft(gf.vf_koerper(VF_KT_TIROL, "Art. 1")), [("ablauf", "1988-11-30")])
        self.assertEqual(gf.vf_ausser_kraft(gf.vf_koerper(VF_KT_BVERGG, "Art. 1")), [("ablauf", "2000-12-31")])
        self.assertEqual(gf.vf_ausser_kraft(gf.vf_koerper(VF_KT_SBG, "Art. 1")), [])
        self.assertEqual(gf.vf_ausser_kraft("Die Aufhebung tritt am Tag der Kundmachung in Kraft."), [("kundmachung_am", None)])
        self.assertEqual(gf.vf_ausser_kraft("Die Aufhebung tritt mit Ablauf des Tages der Kundmachung in Kraft."), [("kundmachung_ablauf", None)])
        self.assertEqual(gf.vf_ausser_kraft("Der VfGH hat ausgesprochen, daß diese Aufhebung mit Ablauf des 31. März 1994 in Kraft tritt."), [("ablauf", "1994-03-31")])
        self.assertEqual(gf.vf_ausser_kraft("Die Aufhebungen treten mit 31. Dezember 2009 in Kraft."), [("ab", "2009-12-31")])

    def test_frist_nicht_geraten(self) -> None:
        self.assertIsNone(gf.vf_ausser_kraft("Die Aufhebung tritt nach Verlautbarung in der Zeitung in Kraft."))      # „Aufhebung“ und „in Kraft“, kein Muster
        self.assertEqual(gf.vf_ausser_kraft("Das Gesetz war verfassungswidrig."), [])

    def test_wiederinkrafttreten_und_anwendung(self) -> None:
        self.assertEqual(gf.vf_wieder(gf.vf_koerper(VF_KT_BVERGG, "Art. 1")), "nein")
        self.assertEqual(gf.vf_wieder(gf.vf_koerper(VF_KT_TIROL, "Art. 1")), "nicht genannt")
        self.assertEqual(gf.vf_wieder("Die früheren Bestimmungen treten wieder in Kraft."), "ja")
        self.assertIsNone(gf.vf_wieder("Sie treten nicht wieder in Kraft, die anderen treten wieder in Kraft."))      # beides: nicht entschieden
        self.assertEqual(gf.vf_anwendung("Die Bestimmung ist nicht mehr anzuwenden."), "nicht mehr")
        self.assertEqual(gf.vf_anwendung("Der Erlaß ist daher nicht anzuwenden."), "nicht mehr")
        self.assertEqual(gf.vf_anwendung("Sie ist weiterhin anzuwenden."), "weiterhin")
        self.assertIsNone(gf.vf_anwendung("Sie ist nicht mehr anzuwenden, aber weiterhin anzuwenden."))

    def test_ingress_absender_titel(self) -> None:
        self.assertEqual(gf.vf_ingress(VF_INGRESS_139), ["139"])
        self.assertEqual(gf.vf_ingress(VF_INGRESS_140), ["140"])
        self.assertEqual(gf.vf_ingress("Kundmachung des Bundeskanzleramtes vom 3. April 1926, betreffend die Feststellung"), [])      # kein Eingang im Wortlaut
        self.assertIsNone(gf.vf_ingress("StF: BGBl. Nr. 1/1990 Gemäß einer Verfügung wird kundgemacht:"))                         # Eingang da, kein Artikel 138 bis 140
        self.assertEqual(gf.vf_absender("Kundmachung des Bundeskanzlers über den Ausspruch"), "bundeskanzler")
        self.assertEqual(gf.vf_absender("Kundmachung des Bundeskanzleramtes vom 3. April 1926, betreffend"), "bundeskanzleramt")
        self.assertEqual(gf.vf_absender("Kundmachung des Bundesministers für Arbeit und Soziales über"), "bundesminister")
        self.assertEqual(gf.vf_absender("Kundmachung des Bundesministeriums für Bildung über"), "bundesministerium")
        self.assertEqual(gf.vf_absender("Kundmachung des Vizekanzlers über den Ausspruch"), "vizekanzler")
        self.assertEqual(gf.vf_absender("Kundmachung der Burgenländischen Landesregierung vom 1. Mai 2020"), "landesregierung")
        self.assertEqual(gf.vf_absender("Kundmachung des Landeshauptmannes von Wien"), "landeshauptmann")
        self.assertIsNone(gf.vf_absender("Ausspruch des Verfassungsgerichtshofes vom 5. Dezember 2022, dass die"))
        self.assertEqual(gf.vf_titel_art("VfGH-Aufhebung V d. Landeshauptmannes von Tirol"), "aufhebung")
        self.assertEqual(gf.vf_titel_art("VfGH - Aufhebung des § 6"), "aufhebung")
        self.assertEqual(gf.vf_titel_art("VfGH-Ausspruch, dass § 2 gesetzwidrig war"), "ausspruch")
        self.assertEqual(gf.vf_titel_art("VfGH-Feststellung einer Verfassungswidrigkeit"), "feststellung")
        self.assertEqual(gf.vf_titel_art("Kompetenzfeststellung durch den VfGH"), "kompetenz")
        self.assertEqual(gf.vf_titel_art("VfGH-elektronischer Verkehr-Geschäftsordnung"), "andere")

    def test_ingress_echte_wortlaute(self) -> None:
        """Die Eingänge, die das Muster zuerst nicht las (Review 17. 12. 2026): Wortlaute aus dem RIS."""
        for text, erwartet in (
                ("StF: BGBl. II Nr. 133/1997 Gemäß Art. 139 Abs. 5 erster Satz B-VG und § 60 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, wird kundgemacht:", ["139"]),
                ("StF: BGBl. Nr. 250/1989 Gemäß Art. 140 Abs. 4, 5 und 6 sowie gemäß § 64 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, wird kundgemacht:", ["140"]),
                ("StF: BGBl. I Nr. 162/2002 Gemäß Art. 140 Abs. 5 wird kundgemacht: 09.09.2021 20002300 NOR30002534", ["140"]),
                ("StF: BGBl. Nr. 343/1995 Gemäß Art. 139 Abs. 5 des Bundes-Verfassungsgesetzes und gemäß § 60 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, wird kundgemacht:", ["139"]),
                ("StF: BGBl. Nr. 591/1988 Gemäß § 139 Abs. 5 des Bundes-Verfassungsgesetzes und gemäß § 60 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, wird kundgemacht:", ["139"]),
                ("StF: BGBl. II Nr. 293/2006 Nach Art. 139 Abs. 5 B-VG und den §§ 60 Abs. 2 und 61 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, wird kundgemacht:", ["139"]),
                ("StF: BGBl. Nr. 676/1995 Gemäß Art. 139 Abs. 3 lit. c und Abs. 5 B-VG wird kundgemacht:", ["139"]),
                ("StF: BGBl. II Nr. 351/2020 Gemäß Art.139 Abs. 5 zweiter Satz B-VG iVm § 4 Abs. 1 Z 4 BGBlG wird kundgemacht:", ["139"]),
                ("StF: BGBl. II Nr. 214/2017 Gemäß 1. Art. 139 Abs. 5 erster Satz des Bundes-Verfassungsgesetzes, BGBl. Nr. 1/1930, sowie 2. § 59 Abs. 2 des Verfassungsgerichtshofgesetzes 1953, "
                 "BGBl. Nr. 85/1953, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 24/2017, in Verbindung mit § 4 Abs. 1 Z 4 des Bundesgesetzes über das Bundesgesetzblatt 2004, "
                 "BGBl. I Nr. 100/2003, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 33/2013, wird kundgemacht:", ["139"]),
                ("Kundmachung des Landeshauptmannes von Niederösterreich … StF: LGBl. 1/2020 Der Verfassungsgerichtshof hat entschieden; verlautbart gemäß Art. 140 Abs. 5 B-VG:", ["140"]),
                ("Kundmachung des Bundesministers für Inneres über die Aufhebung der Verordnung gemäß § 340a ASVG durch den Verfassungsgerichtshof StF: BGBl. Nr. 1/2000", [])):
            self.assertEqual(gf.vf_ingress(text), erwartet, text[:60])

    def test_geschaeftszahl_ohne_bindestriche_und_mit_bindestrich_statt_schraegstrich(self) -> None:
        erk = lambda t: gf.vf_erkenntnisse(f"mit Erkenntnis vom 21. Juni 2004, {t}, dem Bundeskanzler zugestellt am 12. Juli 2004")[0].gz
        self.assertEqual(erk("G 198 200/01 10"), [("G", 198, 2001), ("G", 199, 2001), ("G", 200, 2001)])        # BGBl. I Nr. 85/2004
        self.assertEqual(erk("G 198-200/01-10"), [("G", 198, 2001), ("G", 199, 2001), ("G", 200, 2001)])        # BGBl. I Nr. 53/2005: dieselbe Geschäftszahl
        self.assertEqual(gf.vf_erkenntnisse("mit Erkenntnis vom 10. Dezember 2020, V 535-2020-17, dem Bundesminister zugestellt")[0].gz, [("V", 535, 2020)])
        self.assertIsNone(gf.vf_erkenntnisse("mit Erkenntnis vom 15. Juni 2005, V 71, V 72/04-15, V 15/05 und V 16/05-10, dem")[0].gz)       # ‚V 71‘ ohne Jahr: nicht geraten

    def test_geschaeftszahl_jahr_unabhaengig_vom_erkenntnis(self) -> None:
        self.assertEqual([gf.vf_gz_jahr(j, 2005) for j in (7, 25, 27, 99, 0)], [2007, 2025, 1927, 1999, 2000])       # ‚/07‘ in einem Erkenntnis von 2005 bleibt 2007 (Satz `gz_jahr_passt` schlägt an)
        self.assertEqual((gf.vf_gz_jahr(26, 1927), gf.vf_gz_jahr(26, 2026)), (1926, 2026))
        self.assertEqual(gf.vf_gz_jahr(2004, 1990), 2004)
        self.assertEqual(gf.vf_erkenntnisse("mit Erkenntnis vom 5. Mai 2005, G 12/07, dem")[0].gz, [("G", 12, 2007)])

    def test_stueck_ausgabe(self) -> None:
        stueck = ("P . b . b . Erscheinungsort Wien\n\nBUNDESGESETZBLATT\nFÜR DIE REPUBLIK ÖSTERREICH\nJahrgang 1986\n\nAusgegeben am 11. Feber 1986\n\n24. Stück\n\n"
                  "6 7 . Verordnung:\nHöhe der Monatsraten\n6 8 . Kundmachung: Aufhebung des Erlasses über die Unterstützungsbeiträge der Rechtspraktikanten\n")
        self.assertEqual(gf.vf_stueck_ausgabe(stueck, 68, 1986), "1986-02-11")
        self.assertIsNone(gf.vf_stueck_ausgabe(stueck, 69, 1986))          # die Nummer steht nicht im Stück
        self.assertIsNone(gf.vf_stueck_ausgabe(stueck, 68, 1987))          # anderer Jahrgang
        self.assertIsNone(gf.vf_stueck_ausgabe("Kein Kopf", 68, 1986))
        garbled = ("Jahrgang 1996\n!% Kundmachung:\n\nAusgegeben am 11. Jänner 1996\n\n3. Stück\n\nKundmachung des Bundesministers für Land- und Forstwirtschaft über die Aufhebung diverser Bestimmungen "
                   "von Verordnungen durch den Verfassungsgerichtshof\n")
        titel = "Kundmachung des Bundesministers für Land- und Forstwirtschaft über die Aufhebung diverser Bestimmungen von Verordnungen durch den Verfassungsgerichtshof"
        self.assertEqual(gf.vf_stueck_ausgabe(garbled, 15, 1996, titel), "1996-01-11")      # Ziffern unlesbar: Zuordnung über den Titel
        self.assertIsNone(gf.vf_stueck_ausgabe(garbled, 15, 1996, "Kundmachung des Bundesministers für etwas ganz anderes als in diesem Stück steht"))
        self.assertIsNone(gf.vf_stueck_ausgabe(garbled, 15, 1996))

    def test_datum_der_kundmachung_nicht_das_des_erkenntnisses(self) -> None:
        self.assertEqual(gf.vf_titel_datum("Kundmachung des Bundeskanzlers vom 28. April 1989 über den Ausspruch des Verfassungsgerichtshofes, daß einige Worte"), "1989-04-28")
        self.assertIsNone(gf.vf_titel_datum("Kundmachung des Bundesministers für Soziales, Gesundheit, Pflege und Konsumentenschutz über den Ausspruch des Verfassungsgerichtshofes "
                                            "vom 16. Juni 2021, dass § 4 gesetzwidrig war"))
        self.assertEqual(gf.vf_titel_datum("Kundmachung des Bundeskanzleramtes vom 3.\xa0April 1926, betreffend die Feststellung"), "1926-04-03")

    def test_fundstelle_und_titel(self) -> None:
        self.assertEqual(gf.vf_organ("BGBl. II Nr. 256/2010"), (("II", 256, 2010), None))
        self.assertEqual(gf.vf_organ("BGBl. Nr. 117/1992 zuletzt geändert durch BGBl. Nr. 250/1992"), (("", 117, 1992), "BGBl. Nr. 250/1992"))
        self.assertEqual(gf.vf_organ("LGBl.Nr. 82/2018"), (("LGBl", 82, 2018), None))
        self.assertEqual(gf.vf_organ("LGBl. Nr. 30/2015"), (("LGBl", 30, 2015), None))
        self.assertEqual(gf.vf_organ("Amtsblatt Nr. 3"), (None, None))
        self.assertEqual(gf.vf_titel_norm("VfGH-Ausspruch, dass der Ausdruck „Stiefeltern'' in § 2 gesetzwidrig war"), "VfGH-Ausspruch, dass der Ausdruck ‚Stiefeltern‘ in § 2 gesetzwidrig war")
        self.assertEqual(gf.vf_titel_norm('VfGH-Ausspruch, dass die "Richtlinie für Verfahren" gesetzwidrig war'), "VfGH-Ausspruch, dass die ‚Richtlinie für Verfahren‘ gesetzwidrig war")


class TestVfghErzeugung(unittest.TestCase):
    def quelle(self) -> gf.FakeQuelle:
        docs = {"20006922": [fake_doc("NOR40121816", "§ 0", "BGBl. II Nr. 256/2010", "2010-08-14", "VfGH-Ausspruch, dass die Verordnung gesetzwidrig war",
                                      "Kundmachung des Bundesministers für Wissenschaft und Forschung über den Ausspruch des Verfassungsgerichtshofes, dass eine Verordnung gesetzwidrig war",
                                      "20006922"),
                             fake_doc("NOR40121815", "Art. 1", "BGBl. II Nr. 256/2010", "2010-08-14", "VfGH-Ausspruch, dass die Verordnung gesetzwidrig war", "", "20006922")],
                "Burgenland:20001193": [fake_doc("LBG40020526", "§ 0", "LGBl.Nr. 82/2018", "2018-12-28", "VfGH - Aufhebung der §§ 10a und 10b des Burgenländischen Mindestsicherungsgesetzes",
                                                 "Kundmachung der Burgenländischen Landesregierung vom 21. Dezember 2018 über die Aufhebung", "20001193"),
                                        fake_doc("LBG40020525", "Art. 1", "LGBl.Nr. 82/2018", "2018-12-28", "VfGH - Aufhebung der §§ 10a und 10b des Burgenländischen Mindestsicherungsgesetzes", "",
                                                 "20001193")]}
        for d in docs["Burgenland:20001193"]:          # Landesrecht: die Adresse des Dokuments steht im Datensatz
            d["Data"]["Dokumentliste"] = {"ContentReference": {"ContentType": "MainDocument", "Urls": {"ContentUrl": {"DataType": "Html", "Url": "https://ris.example/doc.html"}}}}
        texte = {"NOR40121816": VF_INGRESS_139, "NOR40121815": VF_KT_SBG, "LBG40020526": "Gemäß Art. 140 Abs. 5 B-VG wird kundgemacht:", "LBG40020525": VF_KT_BURGENLAND}
        return FakeQuelle(docs, texte, bgbl={("256", 2010): {"Ausgabedatum": "2010-08-13"}})

    def test_vfgh_bund(self) -> None:
        offen: list[str] = []
        e = gf.Eintrag("20006922", "VfGH-Ausspruch, dass die Verordnung gesetzwidrig war")
        v = gf.vfgh(self.quelle(), e, offen, {})
        self.assertEqual((v.organ, v.kundgemacht, v.ausgabe, v.absender, v.titel_art), (("II", 256, 2010), "2010-08-14", "2010-08-13", "bundesminister", "ausspruch"))
        self.assertEqual((v.ingress, v.aussprueche, v.widrigkeiten, v.zugestellt, v.ausser_kraft), (["139"], ["feststellung"], ["gesetzwidrig"], "2008-07-15", []))
        self.assertEqual(v.erkenntnisse, [gf.VfErkenntnis("2010-06-17", [("V", 6, 2010)])])
        self.assertIsNone(v.gesetz)              # Verordnung: kein Gesetz gesucht
        self.assertEqual(offen, [])

    def test_vfgh_alt_mit_frist_tag_der_ausgabe_aus_dem_stueck(self) -> None:
        """BGBl. Nr. 676/1989 (Tiroler Ladenschlußverordnung): Das RIS führt als Inkrafttreten den 1. 12. 1988 bei Frist ‚mit Ablauf des 30. November 1988‘; der Tag der Ausgabe
        (29. 12. 1989) steht nur im Stück des BGBl."""
        docs = {"10001003": [fake_doc("NOR11001006", "§ 0", "BGBl. Nr. 676/1989", "1989-12-30", "VfGH-Aufhebung Tiroler Ladenschlußverordnung",
                                      "Kundmachung des Bundesministers für wirtschaftliche Angelegenheiten vom 14. Dezember 1989 über die Aufhebung", "10001003"),
                             fake_doc("NOR11001005", "Art. 1", "BGBl. Nr. 676/1989", "1989-12-30", "VfGH-Aufhebung Tiroler Ladenschlußverordnung", "", "10001003")]}
        q = FakeQuelle(docs, {"NOR11001006": "Kundmachung … StF: BGBl. Nr. 676/1989 Gemäß Art. 139 und gemäß §§ 60 Abs. 2 und 61 des Verfassungsgerichtshofgesetzes 1953 wird kundgemacht:",
                              "NOR11001005": VF_KT_TIROL})
        q._stuecke = {(676, 1989, ""): "BUNDESGESETZBLATT\nJahrgang 1989\nAusgegeben am 29. Dezember 1989\n274. Stück\n6 7 6 . Kundmachung: Aufhebung des § 2 Abs. 2 der Tiroler Ladenschlußverordnung\n"}
        offen: list[str] = []
        v = gf.vfgh(q, gf.Eintrag("10001003", "VfGH-Aufhebung Tiroler Ladenschlußverordnung"), offen, {})
        self.assertEqual((v.kundgemacht, v.ausgabe, v.ausser_kraft, v.ingress), ("1989-12-30", "1989-12-29", [("ablauf", "1988-11-30")], ["139"]))
        q._stuecke = {}                                       # kein Stück im RIS: Ausgabe unbekannt, gemeldet
        offen = []
        v = gf.vfgh(q, gf.Eintrag("10001003", "VfGH-Aufhebung Tiroler Ladenschlußverordnung"), offen, {})
        self.assertIsNone(v.ausgabe)
        self.assertTrue(any("Ausgabedatum von BGBl. Nr. 676/1989 nicht aus dem PDF" in x for x in offen))

    def test_stueck_nicht_im_ris_wird_als_marker_gemerkt(self) -> None:
        import tempfile
        with tempfile.TemporaryDirectory() as tmp, mock.patch.object(gf.zwischenspeicher, "leseverzeichnisse", lambda *a, **k: [Path(tmp)]), \
                mock.patch.object(gf.zwischenspeicher, "schreibziel", lambda *a, **k: Path(tmp)):
            with mock.patch.object(gf.Quelle, "bgbl_stueck", side_effect=ValueError("HTTP 404 (Not Found)")):
                self.assertIsNone(gf.Quelle(holen=True).bgbl_stueck_oder_nichts(1, 1933, ""))
            self.assertTrue((Path(tmp) / "gruppen" / "bgbl-fehlt_alt_1933_1.txt").is_file())
            with mock.patch.object(gf.Quelle, "bgbl_stueck", side_effect=gf.NichtImSpeicher("x")):      # offline: der Marker genügt
                self.assertIsNone(gf.Quelle(holen=False).bgbl_stueck_oder_nichts(1, 1933, ""))
                with self.assertRaises(gf.NichtImSpeicher):
                    gf.Quelle(holen=False).bgbl_stueck_oder_nichts(2, 1933, "")

    def test_vfgh_land(self) -> None:
        offen: list[str] = []
        e = gf.Eintrag("20001193", "VfGH - Aufhebung der §§ 10a und 10b des Burgenländischen Mindestsicherungsgesetzes", "Burgenland")
        v = gf.vfgh(self.quelle(), e, offen, {"Burgenländisches Mindestsicherungsgesetz": ["20000001"]})
        self.assertEqual((v.land, v.organ, v.absender, v.ingress, v.datiert), ("Burgenland", ("LGBl", 82, 2018), "landesregierung", ["140"], "2018-12-21"))
        self.assertEqual((v.aussprueche, v.widrigkeiten, v.wieder, v.ausgabe), (["aufhebung"], ["verfassungswidrig"], "nicht genannt", None))
        self.assertIsNone(v.gesetz)              # der Kurztitel ‚Burgenländisches …‘ steht nicht im Spruch („Burgenländischen Mindestsicherungsgesetzes“ ist die gebeugte Form)

    def test_genanntes_gesetz_nur_bei_genau_einem_treffer(self) -> None:
        gesetze = {"Kinderbetreuungsgeldgesetz": ["10000000"], "Waffengesetz 1996": ["10006016"], "Waffengesetz": ["10000001"]}
        self.assertEqual(gf.vf_genanntes_gesetz("zu Recht erkannt: „§ 5 Abs. 5 des Kinderbetreuungsgeldgesetzes, BGBl. I Nr. 103/2001, war verfassungswidrig.", gesetze), "10000000")
        self.assertIsNone(gf.vf_genanntes_gesetz("zu Recht erkannt: „§ 5 des Waffengesetzes 1996 war verfassungswidrig.", gesetze))     # zwei Treffer: nicht geraten
        self.assertIsNone(gf.vf_genanntes_gesetz("zu Recht erkannt: „§ 5 des Unbekannten Gesetzes“", gesetze))
        # ein Gesetz, das nur in der Fassung genannt wird, ist nicht das geprüfte (ASVG in der Fassung der Novelle des Kinderbetreuungsgeldgesetzes)
        self.assertIsNone(gf.vf_genanntes_gesetz("zu Recht erkannt: „§ 253 des Allgemeinen Sozialversicherungsgesetzes, in der Fassung des Kinderbetreuungsgeldgesetzes, war verfassungswidrig", gesetze))

    def test_gebeugte_kurztitel(self) -> None:
        gesetze = {"Allgemeines Sozialversicherungsgesetz": ["10008147"], "Bauern-Sozialversicherungsgesetz": ["10008048"]}
        spruch = "ausgesprochen, daß die Worte „und nach dem Bauern-Sozialversicherungsgesetz pflichtversichert“ in § 253 Abs. 1 des Allgemeinen Sozialversicherungsgesetzes war verfassungswidrig"
        self.assertIsNone(gf.vf_genanntes_gesetz(spruch, gesetze))       # zwei Gesetze genannt: nicht geraten
        self.assertEqual(gf.vf_genanntes_gesetz("„§ 253 des Allgemeinen Sozialversicherungsgesetzes war verfassungswidrig", gesetze), "10008147")
        self.assertEqual(gf.vf_wortmuster("Waffengesetz"), "Waffengesetz(?:es|s)?")
        self.assertEqual(gf.vf_wortmuster("1996"), "1996")

    def test_lean_ausgabe_nennt_die_felder(self) -> None:
        q = self.quelle()
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20006922", "VfGH-Ausspruch, dass die Verordnung gesetzwidrig war")]):
            text = gf.vfgh_lean(q, [])
        self.assertIn("def daten : List Kundmachung := [", text)
        self.assertIn('organ := .bgbl ⟨BglTeil.ii, 256, 2010⟩', text)
        self.assertIn("inkraft := ⟨2010, 8, 14⟩, ausgabe := some ⟨2010, 8, 13⟩", text)
        self.assertIn("absender := some .bundesminister, titelArt := .ausspruch", text)
        self.assertIn("ingress := some [139]", text)
        self.assertIn("aussprueche := some [.feststellung], widrigkeiten := some [.gesetz]", text)
        self.assertIn('erkenntnisse := some [⟨⟨2010, 6, 17⟩, some [⟨"V", 6, 2010⟩]⟩], zugestellt := some ⟨2008, 7, 15⟩', text)
        self.assertNotIn("rechtsstand", text)            # die Daten hängen nicht von `stand/` ab (Review 17. 12. 2026)

    def test_registriert_und_ohne_speicher_exit_2(self) -> None:
        self.assertEqual(gf.GRUPPEN["vfgh-kundmachungen"][0], "AustrianLawLean/Gruppen/VfghKundmachungenDaten.lean")
        with mock.patch.object(gf.zwischenspeicher, "finde", lambda *a, **k: None), contextlib.redirect_stderr(io.StringIO()) as err:
            self.assertEqual(gf.main(["--pruefen", "--gruppe", "vfgh-kundmachungen"]), 2)
        self.assertIn("nicht im Zwischenspeicher", err.getvalue())


# --- Section Control-Messstreckenverordnungen (RIS, CC BY 4.0, abgerufen am 17. 12. 2026) -----------------------------------

SC_KT_KLAGENFURT = "Section Control-Messstreckenverordnung Nordumfahrung Klagenfurt 2018"
SC_KOPF_KLAGENFURT = (SC_KT_KLAGENFURT + " BGBl. II Nr. 28/2018 V § 0 24.02.2018 90/01 Straßenverkehrsrecht Verordnung des Bundesministers für Verkehr, Innovation und Technologie "
                      "über eine abschnittsbezogene Geschwindigkeitsüberwachung im Bereich Nordumfahrung Klagenfurt 2018 (" + SC_KT_KLAGENFURT + ") StF: BGBl. II Nr. 28/2018 "
                      "Aufgrund § 98a Abs. 1 StVO 1960 wird verordnet: 23.02.2018 20010150 NOR40200435")
SC_P1_KLAGENFURT = (SC_KT_KLAGENFURT + " BGBl. II Nr. 28/2018 V § 1 24.02.2018 90/01 Straßenverkehrsrecht § 1. Als Wegstrecken, auf denen die Einhaltung der erlaubten Höchstgeschwindigkeit "
                    "mit einer bildverarbeitenden technischen Einrichtung, mit der die durchschnittliche Fahrgeschwindigkeit eines Fahrzeugs auf dieser Wegstrecke gemessen wird, zu überwachen ist "
                    "(Messstrecken), werden folgende Abschnitte der A 2 Süd Autobahn festgelegt: 1. auf der Richtungsfahrbahn Wien in Fahrtrichtung Italien der Abschnitt von km 321,34 bis km 327,55 "
                    "und 2. auf der Richtungsfahrbahn Wien in Fahrtrichtung Wien der Abschnitt von km 327,57 bis km 321,55. 23.02.2018 20010150 NOR40200432")
SC_P2_KLAGENFURT = (SC_KT_KLAGENFURT + " BGBl. II Nr. 28/2018 V § 2 24.02.2018 90/01 Straßenverkehrsrecht § 2. Der Beginn und das Ende der überwachten Messstrecken sind anzukündigen. "
                    "23.02.2018 20010150 NOR40200433")
SC_P3_KLAGENFURT = (SC_KT_KLAGENFURT + " BGBl. II Nr. 28/2018 V § 3 24.02.2018 90/01 Straßenverkehrsrecht § 3. Die Verordnung des Bundesministers für Verkehr, Innovation und Technologie über eine "
                    "ab-schnittsbezogene Geschwindigkeitsüberwachung im Bereich Nordumfahrung Klagenfurt (Section Control-Messstreckenverordnung Nordumfahrung Klagenfurt 2017-2018) vom 22. September 2017, "
                    "BGBl. II Nr. 260/2017, wird aufgehoben. 23.02.2018 20010150 NOR40200434")
SC_KT_WECHSEL = "Section Control-Messstreckenverordnung Wechselabschnitt 2015"
SC_KOPF_WECHSEL = (SC_KT_WECHSEL + " BGBl. II Nr. 307/2015 16.10.2015 Verordnung des Bundesministers für Verkehr, Innovation und Technologie über die Verwendung eines automatischen "
                   "Geschwindigkeitsmesssystems auf einem Abschnitt der A 2 Süd Autobahn (" + SC_KT_WECHSEL + ") StF: BGBl. II Nr. 307/2015 Aufgrund § 100 Abs. 5b StVO 1960 wird verordnet:")
SC_P1_WECHSEL = (SC_KT_WECHSEL + " BGBl. II Nr. 307/2015 § 1 16.10.2015 § 1. Als Wegstrecke, auf der die Einhaltung der erlaubten Höchstgeschwindigkeit mit einem automatischen "
                 "Geschwindigkeitsmesssystem, mit dem die durchschnittliche Fahrgeschwindigkeit eines Fahrzeugs auf dieser Wegstrecke gemessen wird, zu überwachen ist (Messstrecke), wird der "
                 "Abschnitt von km 73,05 bis km 67,09 der Richtungsfahrbahn Wien der A 2 Süd Autobahn festgelegt.")
SC_P2_WECHSEL = (SC_KT_WECHSEL + " BGBl. II Nr. 307/2015 § 2 16.10.2015 § 2. Der Beginn und das Ende der Messstrecke sowie der Datenerhebung sind anzuzeigen.")
SC_P3_WECHSEL = (SC_KT_WECHSEL + " BGBl. II Nr. 307/2015 § 3 16.10.2015 § 3. (1) Diese Verordnung tritt mit 16. Oktober 2015 in Kraft. (2) Die Verordnung des Bundesministers für Verkehr, "
                 "Innovation und Technologie über die Verwendung eines automatischen Geschwindigkeitsmesssystems auf einem Abschnitt der A 2 Süd Autobahn (Section Control-Messstreckenverordnung "
                 "Wechselabschnitt), BGBl. II Nr. 169/2007, in der Fassung der Verordnung des Bundesministers für Verkehr, Innovation und Technologie, mit der die Section Control-Messstreckenverordnung "
                 "Wechselabschnitt geändert wird (Section Control-Messstreckenverordnung Wechselabschnitt 2008), BGBl. II Nr. 429/2008, tritt mit Ablauf des 15. Oktober 2015 außer Kraft.")
SC_KT_HUMMELHOF = "Section Control-Messstreckenverordnung Hummelhof 2014"
SC_P1_HUMMELHOF = (SC_KT_HUMMELHOF + " BGBl. II Nr. 287/2014 § 1 14.11.2014 § 1. Als Wegstrecken, auf denen die Einhaltung der erlaubten Höchstgeschwindigkeit mit einer bildgebenden technischen "
                   "Einrichtung, mit der die durchschnittliche Fahrgeschwindigkeit eines Fahrzeugs auf dieser Wegstrecke gemessen wird, zu überwachen ist (Messstrecken), werden folgende Abschnitte der "
                   "Richtungsfahrbahn A 1 West Autobahn der A 7 Mühlkreis Autobahn festgelegt: 1. die Strecke von a) km 7 der Richtungsfahrbahn, b) von km 0,23 der Rampe 5 der Anschlussstelle "
                   "Wienerstraße jeweils bis km 4,5 der Richtungsfahrbahn.")
SC_P1_LUDESCH = ("§ 1. Als Wegstrecken (Messstrecken) werden folgende Abschnitte der A 21 Wiener Außenring Autobahn festgelegt: 1. auf der Richtungsfahrbahn Knoten Vösendorf der Abschnitt "
                 "zwischen km 5,70 und km 14,27 und 2. auf der Richtungsfahrbahn Knoten Steinhäusl der Abschnitt zwischen km 14,17 und km 5,85.")


class TestSectionControl(unittest.TestCase):
    def quelle(self) -> FakeQuelle:
        docs = {"20010150": [fake_doc("NOR40200435", "§ 0", "BGBl. II Nr. 28/2018", "2018-02-24", SC_KT_KLAGENFURT,
                                      "Verordnung des Bundesministers für Verkehr, Innovation und Technologie über eine abschnittsbezogene Geschwindigkeitsüberwachung im Bereich Nordumfahrung Klagenfurt 2018 (" + SC_KT_KLAGENFURT + ")", "20010150"),
                             fake_doc("NOR40200432", "§ 1", "BGBl. II Nr. 28/2018", "2018-02-24", SC_KT_KLAGENFURT, "", "20010150"),
                             fake_doc("NOR40200433", "§ 2", "BGBl. II Nr. 28/2018", "2018-02-24", SC_KT_KLAGENFURT, "", "20010150"),
                             fake_doc("NOR40200434", "§ 3", "BGBl. II Nr. 28/2018", "2018-02-24", SC_KT_KLAGENFURT, "", "20010150")],
                "20009312": [fake_doc("NOR40175341", "§ 0", "BGBl. II Nr. 307/2015", "2015-10-16", SC_KT_WECHSEL,
                                      "Verordnung des Bundesministers für Verkehr, Innovation und Technologie über die Verwendung eines automatischen Geschwindigkeitsmesssystems auf einem Abschnitt der A 2 Süd Autobahn (" + SC_KT_WECHSEL + ")", "20009312"),
                             fake_doc("NOR40175338", "§ 1", "BGBl. II Nr. 307/2015", "2015-10-16", SC_KT_WECHSEL, "", "20009312"),
                             fake_doc("NOR40175339", "§ 2", "BGBl. II Nr. 307/2015", "2015-10-16", SC_KT_WECHSEL, "", "20009312"),
                             fake_doc("NOR40175340", "§ 3", "BGBl. II Nr. 307/2015", "2015-10-16", SC_KT_WECHSEL, "", "20009312")],
                "20008982": [fake_doc("NOR40165633", "§ 0", "BGBl. II Nr. 287/2014", "2014-11-14", SC_KT_HUMMELHOF,
                                      "Verordnung über eine abschnittsbezogene Geschwindigkeitsüberwachung 2014 im Bereich des Knotens Linz-Hummelhof der A 7 Mühlkreis Autobahn (" + SC_KT_HUMMELHOF + ")", "20008982"),
                             fake_doc("NOR40165630", "§ 1", "BGBl. II Nr. 287/2014", "2014-11-14", SC_KT_HUMMELHOF, "", "20008982")]}
        texte = {"NOR40200435": SC_KOPF_KLAGENFURT, "NOR40200432": SC_P1_KLAGENFURT, "NOR40200433": SC_P2_KLAGENFURT, "NOR40200434": SC_P3_KLAGENFURT,
                 "NOR40175341": SC_KOPF_WECHSEL, "NOR40175338": SC_P1_WECHSEL, "NOR40175339": SC_P2_WECHSEL, "NOR40175340": SC_P3_WECHSEL,
                 "NOR40165633": SC_KT_HUMMELHOF + " BGBl. II Nr. 287/2014 14.11.2014 Verordnung ... Aufgrund § 98a Abs. 1 StVO 1960 wird verordnet:", "NOR40165630": SC_P1_HUMMELHOF}
        return FakeQuelle(docs, texte, bgbl={("28", 2018): {"Ausgabedatum": "2018-02-23"}, ("307", 2015): {"Ausgabedatum": "2015-10-14"},
                                              ("287", 2014): {"Ausgabedatum": "2014-11-13"}})

    def test_meter_und_laenge(self) -> None:
        self.assertEqual([gf.sc_meter(x) for x in ("73,05", "7", "0,5", "0,23", "321,34")], [73050, 7000, 500, 230, 321340])
        self.assertEqual(gf.sc_laenge("auf einer Länge von 4,5 km"), 4500)
        self.assertEqual(gf.sc_laenge("mit einer Länge von 800 m"), 800)
        self.assertIsNone(gf.sc_laenge(SC_P1_KLAGENFURT))          # keine der 45 Verordnungen nennt eine Länge

    def test_titel_strasse(self) -> None:
        self.assertEqual(gf.sc_titel_strasse("Section Control-Messstreckenverordnung A 9 Schartnerkogeltunnel 2023"), ("A", 9))
        self.assertEqual(gf.sc_titel_strasse("Section Control-Messstreckenverordnung S33 Knoten St. Pölten – St. Pölten Nord"), ("S", 33))
        self.assertIsNone(gf.sc_titel_strasse(SC_KT_WECHSEL))

    def test_strassen_nur_die_der_strecke(self) -> None:
        self.assertEqual(gf.sc_strassen(SC_P1_KLAGENFURT), [("A", 2)])
        self.assertEqual(gf.sc_strassen(SC_P1_HUMMELHOF), [("A", 7)])             # „Richtungsfahrbahn A 1 West Autobahn“ ist der Name einer Richtung
        self.assertIsNone(gf.sc_strassen("§ 1. Die Strecke ist festgelegt."))

    def test_abschnitte_mit_fahrtrichtung(self) -> None:
        self.assertEqual(gf.sc_abschnitte(SC_P1_KLAGENFURT), [gf.ScAbschnitt("Wien", False, "Italien", 321340, 327550, None),
                                                             gf.ScAbschnitt("Wien", False, "Wien", 327570, 321550, None)])

    def test_abschnitte_richtungsfahrbahn_mit_knotennamen(self) -> None:
        self.assertEqual(gf.sc_abschnitte(SC_P1_LUDESCH), [gf.ScAbschnitt("Knoten Vösendorf", False, None, 5700, 14270, None),
                                                          gf.ScAbschnitt("Knoten Steinhäusl", False, None, 14170, 5850, None)])

    def test_abschnitte_ein_abschnitt_nach_der_richtungsfahrbahn(self) -> None:
        self.assertEqual(gf.sc_abschnitte(SC_P1_WECHSEL), [gf.ScAbschnitt("Wien", False, None, 73050, 67090, None)])

    def test_abschnitte_mit_rampen_nicht_geraten(self) -> None:
        self.assertIsNone(gf.sc_abschnitte(SC_P1_HUMMELHOF))
        self.assertIsNone(gf.sc_abschnitte("§ 1. ... festgelegt: 1. die Strecke von km 1,0 bzw. km 2,0 bis km 3,0."))
        self.assertIsNone(gf.sc_abschnitte("§ 1. ... 2. für die Fahrtrichtung Krems der Abschnitt der Richtungsfahrbahn Krems zwischen k 2,745 und km 6,725."))

    def test_abschnitte_knoten_allgemein_nicht_geraten(self) -> None:
        # ein Knoten als Ortsangabe (nicht als Name der Richtungsfahrbahn) gilt für jeden Knoten, nicht nur für Linz, Stockerau und Prater
        for knoten in ("Knoten Vösendorf", "Knoten Haid", "Knotens Asten"):
            self.assertIsNone(gf.sc_abschnitte(f"§ 1. Im Bereich des {knoten} wird der Abschnitt zwischen km 1,0 und km 2,0 festgelegt."), knoten)
        # als Name der Richtungsfahrbahn oder der Fahrtrichtung bleibt er lesbar
        self.assertEqual(gf.sc_abschnitte("§ 1. ... festgelegt: auf der Richtungsfahrbahn Knoten Haid der Abschnitt zwischen km 1,0 und km 2,0."),
                         [gf.ScAbschnitt("Knoten Haid", False, None, 1000, 2000, None)])

    def test_abschnitte_eine_kilometerangabe_ohne_paar_ist_nicht_gelesen(self) -> None:
        self.assertIsNone(gf.sc_abschnitte("§ 1. Messstrecke ist der Abschnitt von km 5,0 der A 2 Süd Autobahn."))

    def test_ingress(self) -> None:
        self.assertEqual(gf.sc_grundlage(SC_KOPF_KLAGENFURT), gf.ScGrundlage("98a", "1", None, None))
        self.assertEqual(gf.sc_grundlage(SC_KOPF_WECHSEL), gf.ScGrundlage("100", "5b", None, None))
        self.assertEqual(gf.sc_grundlage("Aufgrund § 98a Abs. 1 StVO 1960, BGBl. Nr. 159/1960, zuletzt geändert durch BGBl. I Nr. 52/2024, wird verordnet:"),
                         gf.ScGrundlage("98a", "1", ("", 159, 1960), ("I", 52, 2024)))
        self.assertEqual(gf.sc_grundlage("Aufgrund § 98a Abs. 1 StVO 1960, BGBl. Nr. 159/1969, zuletzt geändert durch BGBl. I Nr. 52/2024, wird verordnet:").stvo, ("", 159, 1969))
        self.assertIsNone(gf.sc_grundlage("Verordnung über etwas ganz anderes"))

    def test_einrichtung_und_ankuendigung(self) -> None:
        self.assertEqual(gf.sc_einrichtung(SC_P1_KLAGENFURT), "bildverarbeitend")
        self.assertEqual(gf.sc_einrichtung(SC_P1_HUMMELHOF), "bildgebend")
        self.assertEqual(gf.sc_einrichtung(SC_P1_WECHSEL), "messsystem")
        self.assertIsNone(gf.sc_einrichtung("§ 1. Messstrecke."))
        self.assertEqual(gf.sc_ankuendigung(["§ 1. x", "§ 2. Der Beginn und das Ende der überwachten Messstrecken sind anzukündigen."]), "ankuendigen")
        self.assertEqual(gf.sc_ankuendigung(["§ 2. Der Beginn und das Ende der Messstrecke sowie der Datenerhebung sind anzuzeigen."]), "anzeigen")
        self.assertIsNone(gf.sc_ankuendigung(["§ 2. Etwas anderes."]))

    def test_inkraft_text_und_aufhebungen(self) -> None:
        t = ("§ 3. Diese Verordnung tritt mit 24.8.2017 in Kraft; die Verordnung des Bundesministers für Verkehr, Innovation und Technologie vom 12. Dezember 2016, "
             "BGBl. II Nr. 380/2016, tritt mit Ablauf des 23.8.2017 außer Kraft.")
        self.assertEqual(gf.sc_inkraft_text([t]), "2017-08-24")
        self.assertEqual(gf.sc_aufhebungen([t]), [gf.ScAufhebung(("II", 380, 2016), "2017-08-23")])
        self.assertEqual(gf.sc_inkraft_text(["§ 3. (1) Diese Verordnung tritt mit 16. Oktober 2015 in Kraft. (2) x"]), "2015-10-16")
        self.assertIsNone(gf.sc_inkraft_text(["§ 3. Die Verordnung wird aufgehoben."]))
        self.assertEqual(gf.sc_aufhebungen(["§ 3. Die Verordnung (Section Control-Messstreckenverordnung Nordumfahrung Klagenfurt 2017-2018) vom 22. September 2017, BGBl. II Nr. 260/2017, wird aufgehoben."]),
                         [gf.ScAufhebung(("II", 260, 2017), None)])

    def test_eigenes_ausserkrafttreten(self) -> None:
        """BGBl. II Nr. 273/2021 (S 33), § 3: ein Teil der Verordnung tritt selbst außer Kraft; BGBl. II Nr. 380/2016 und 429/2008 sind Aufhebungen anderer Verordnungen, kein eigenes Ende."""
        t273 = ("§ 3. § 1 Z 1 lit. a und Z 2 sowie § 2 tritt mit Ablauf des Tages der Kundmachung in Kraft. § 1 Z 1 lit. b tritt mit 25. August 2021 in Kraft; "
                "§ 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft.")
        self.assertEqual(gf.sc_ausser_kraft_text([t273]), gf.ScAusserKraft("2021-08-22", True))
        self.assertEqual(gf.sc_aufhebungen([t273]), [])                      # keine BGBl.-Fundstelle: keine Aufhebung einer anderen Verordnung
        self.assertEqual(gf.sc_ausser_kraft_text(["§ 3. Diese Verordnung tritt mit Ablauf des 31.12.2030 außer Kraft."]), gf.ScAusserKraft("2030-12-31", False))
        self.assertEqual(gf.sc_ausser_kraft_text(["§ 3. (1) Diese Verordnung tritt mit 24.8.2017 in Kraft. (2) Diese Verordnung tritt mit Ablauf des 1. März 2031 außer Kraft."]),
                         gf.ScAusserKraft("2031-03-01", False))
        t380 = ("§ 3. Diese Verordnung tritt mit 24.8.2017 in Kraft; die Verordnung des Bundesministers für Verkehr, Innovation und Technologie vom 12. Dezember 2016, "
                "BGBl. II Nr. 380/2016, tritt mit Ablauf des 23.8.2017 außer Kraft.")
        self.assertIsNone(gf.sc_ausser_kraft_text([t380]))
        self.assertIsNone(gf.sc_ausser_kraft_text(["§ 3. Die Verordnung wird aufgehoben."]))

    def test_titel_mit_zaehlung(self) -> None:
        """„2. Section Control-Messstreckenverordnung A 4 Fischamend-Bruck 2022“ (BGBl. II Nr. 278/2022; im RIS mit geschütztem Leerzeichen): der Präfix wird auch mit der Zählung entfernt."""
        kt = "2.\xa0Section Control-Messstreckenverordnung A\xa04 Fischamend-Bruck 2022"
        self.assertEqual(gf.sc_titel_strasse(kt), ("A", 4))
        self.assertEqual([n for n, _, _ in gf.sc_orte(kt, "x", "")], ["Fischamend", "Bruck"])

    def test_aufhebung_nennt_die_fassung_nicht_als_eigene(self) -> None:
        self.assertEqual(gf.sc_aufhebungen([self.quelle().text("NOR40175340")]), [gf.ScAufhebung(("II", 169, 2007), "2015-10-15")])

    def test_orte_aus_titel_und_text(self) -> None:
        self.assertEqual(gf.sc_orte("Section Control-Messstreckenverordnung Haag – Ried", "Verordnung über eine abschnittsbezogene Geschwindigkeitsüberwachung auf dem Abschnitt Haag am Hausruck – Ried im Innkreis auf der A 8 Innkreisautobahn (Section Control-Messstreckenverordnung Haag – Ried)", ""),
                         [("Haag am Hausruck", "ort", "titel"), ("Ried im Innkreis", "ort", "titel")])
        self.assertEqual(gf.sc_orte("Section Control-Messstreckenverordnung A 9 Tunnelkette Inzersdorf – Schön 2024", "x", ""),
                         [("Tunnelkette Inzersdorf", "bauwerk", "titel"), ("Schön", "ort", "titel")])
        self.assertEqual(gf.sc_orte("Section Control-Messstreckenverordnung Hummelhof 2014", "Verordnung im Bereich des Knotens Linz-Hummelhof der A 7 Mühlkreis Autobahn (X)", "§ 1. ... der Anschlussstelle Wienerstraße, ... sowie der Anschlussstelle Linz Zentrum sowie"),
                         [("Hummelhof", "ort", "titel"), ("Linz", "knoten", "titel"), ("Wienerstraße", "anschlussstelle", "text"), ("Linz Zentrum", "anschlussstelle", "text")])
        self.assertEqual(gf.sc_orte("Section Control-Messstreckenverordnung II Generalerneuerung 2016 A 4", "x", ""), [])

    def test_richtungsnamen_sind_keine_orte(self) -> None:
        self.assertEqual(gf.sc_orte("Section Control-Messstreckenverordnung A 21 Hochstraß-Alland 2025", "x", SC_P1_LUDESCH), [("Hochstraß", "ort", "titel"), ("Alland", "ort", "titel")])

    def test_instanz_klagenfurt(self) -> None:
        offen: list[str] = []
        v = gf.sc(self.quelle(), gf.Eintrag("20010150", SC_KT_KLAGENFURT), offen)
        self.assertEqual((v.nr, v.jahr, v.ausgabe, v.inkraft, v.inkraft_text), (28, 2018, "2018-02-23", "2018-02-24", None))          # Ausgabetag aus dem BGBl, nicht das Inkrafttreten
        self.assertEqual((v.grundlage, v.einrichtung, v.ankuendigung, v.strassen, v.titel_strasse), (gf.ScGrundlage("98a", "1", None, None), "bildverarbeitend", "ankuendigen", [("A", 2)], None))
        self.assertEqual([(a.fahrbahn, a.fahrtrichtung, a.beginn, a.ende) for a in v.abschnitte], [("Wien", "Italien", 321340, 327550), ("Wien", "Wien", 327570, 321550)])
        self.assertEqual(v.ersetzt, [gf.ScAufhebung(("II", 260, 2017), None)])
        self.assertEqual(v.nors, ["NOR40200432", "NOR40200433", "NOR40200434"])
        self.assertEqual(offen, [])

    def test_instanz_wechselabschnitt_mit_anderer_ermaechtigung(self) -> None:
        offen: list[str] = []
        v = gf.sc(self.quelle(), gf.Eintrag("20009312", SC_KT_WECHSEL), offen)
        self.assertEqual((v.grundlage.paragraph, v.grundlage.absatz, v.einrichtung, v.ankuendigung), ("100", "5b", "messsystem", "anzeigen"))
        self.assertEqual((v.ausgabe, v.inkraft, v.inkraft_text), ("2015-10-14", "2015-10-16", "2015-10-16"))      # Inkrafttreten nach dem eigenen Text, nicht der Folgetag der Ausgabe
        self.assertEqual(v.ersetzt, [gf.ScAufhebung(("II", 169, 2007), "2015-10-15")])
        self.assertEqual(offen, [])

    def test_instanz_mit_rampen_ist_teilweise_erfasst(self) -> None:
        offen: list[str] = []
        v = gf.sc(self.quelle(), gf.Eintrag("20008982", SC_KT_HUMMELHOF), offen)
        self.assertIsNone(v.abschnitte)
        self.assertEqual(v.strassen, [("A", 7)])
        self.assertTrue(any("Abschnitte nicht sicher gelesen" in o for o in offen))

    def test_ausgabe_fehlt_ist_offen_nicht_geraten(self) -> None:
        q = self.quelle()
        q._bgbl = {}
        offen: list[str] = []
        v = gf.sc(q, gf.Eintrag("20010150", SC_KT_KLAGENFURT), offen)
        self.assertIsNone(v.ausgabe)
        self.assertTrue(any("Tag der Ausgabe nicht im RIS" in o for o in offen))

    def test_lean_ausgabe(self) -> None:
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20010150", SC_KT_KLAGENFURT)]):
            text = gf.section_control_lean(self.quelle(), [])
        self.assertIn("def daten : List Verordnung := [", text)
        self.assertIn('gesetzesnummer := "20010150", nor := "NOR40200435", bestimmungen := ["NOR40200432", "NOR40200433", "NOR40200434"]', text)
        self.assertIn("ausgabe := some ⟨2018, 2, 23⟩, inkraft := ⟨2018, 2, 24⟩, inkraftText := none,\n    ausserKraftText := none,", text)
        self.assertIn('grundlage := some ⟨"98a", "1", none, none⟩', text)
        self.assertIn("einrichtung := some .bildverarbeitend, ankuendigung := some .ankuendigen", text)
        self.assertIn('abschnitte := some [⟨some "Wien", false, some "Italien", 321340, 327550, none⟩, ⟨some "Wien", false, some "Wien", 327570, 321550, none⟩]', text)
        self.assertIn("ersetzt := [⟨⟨BglTeil.ii, 260, 2017⟩, none⟩]", text)
        self.assertNotIn("rechtsstand", text)            # die Daten hängen nicht von `stand/` ab

    def test_registriert(self) -> None:
        self.assertEqual(gf.GRUPPEN["section-control"][0], "AustrianLawLean/Gruppen/SectionControlDaten.lean")


class MsQuelle(FakeQuelle):
    """Wie `FakeQuelle`, mit den Blöcken (Absätze des RIS-HTML) und den Tagen der Kundmachung aus dem Speicher."""

    def __init__(self, docs, bloecke: dict[str, dict[str, list[str]]], lgbl: dict[tuple[str, int, int], list[list[str]]]) -> None:
        super().__init__(docs, {})
        self._bloecke, self._lgbl = bloecke, lgbl

    def bloecke(self, nor: str, url: str) -> dict[str, list[str]]:
        return self._bloecke[nor]

    def lgbl_kundmachung(self, land: str, nr: int, jahr: int) -> list[list[str]]:
        return self._lgbl.get((land, nr, jahr), [])


def ms_doc(nor: str, bez: str, organ: str, inkraft: str, kurztitel: str, gnr: str) -> dict:
    d = fake_doc(nor, bez, organ, inkraft, kurztitel, "", gnr)
    d["Data"]["Dokumentliste"] = {"ContentReference": {"ContentType": "MainDocument", "Urls": {"ContentUrl": {"DataType": "Html", "Url": f"https://ris.example/{nor}.html"}}}}
    return d


# Echte Texte (RIS, Landesrecht konsolidiert, CC BY 4.0, abgerufen am 16. 12. 2026)
MS_PRAEAMBEL_BGLD_1965 = "Auf Grund des § 3 Abs. 1 der Burgenländischen Gemeindeordnung, LGBL. Nr. 37/1965 in der geltenden Fassung, wird verordnet:"
MS_PRAEAMBEL_BGLD_TIPPFEHLER = "Aufgrund des § 3 Abs. 2 der Burgenländischen Gemeindeordnung, LGBl. Nr. 37/2965, wird verordnet:"
MS_PRAEAMBEL_BGLD_2003_OHNE_JAHR = "Auf Grund des § 3 Abs. 1 der Burgenländischen Gemeindeordnung 2003, LGBl. Nr. 55, wird verordnet:"
MS_PRAEAMBEL_KEMETEN = ("Auf Grund des § 3 Abs. 1 der Burgenländischen Gemeindeordnung 2003 - Bgld. GemO 2003, LGBl. Nr. 55/2003, in der Fassung des Landesverfassungsgesetzes "
                        "LGBl. Nr. 18/2022, wird verordnet:")
MS_PRAEAMBEL_EGG = "Auf Grund des § 13 Abs. 2 des Gemeindegesetzes, LGBl.Nr. 40/1985, wird verordnet:"
MS_PRAEAMBEL_MARIAPFARR = "Gemäß § 2 Abs 2 der Salzburger Gemeindeordnung 2019, LGBl Nr 9/2020, in der geltenden Fassung wird verordnet:"
MS_EUGENDORF = ("Auf Grund des § 3 Abs. 2 der Salzburger Gemeindeordnung 1976, LGBl. Nr. 56, in der geltenden Fassung wird kundgemacht:",
                "Die Salzburger Landesregierung hat mit Beschluß vom 14. Oktober 1987 die Gemeinde Eugendorf, politischer Bezirk Salzburg-Umgebung, zum Markt erklärt.")
MS_MOGERSDORF = "Auf Grund des § 1 Abs. 3 der burgenländischen Gemeindeordnung wird der Gemeinde Mogersdorf das Recht zur Führung der Bezeichnung „Marktgemeinde” verliehen"
MS_V_GROSSPETERSDORF = "Der Gemeinde Großpetersdorf wird das Recht zur Führung der Bezeichnung „Marktgemeinde“ verliehen."
MS_V_NEUFELD = "Die Marktgemeinde Neufeld an der Leitha wird das Recht zur Führung der Bezeichnung „Stadtgemeinde“ verliehen."
MS_V_NEUSTIFT = "Der Gemeinde Neustift an der Lafnitz wir das Recht zur Führung der Bezeichnung \"Marktgemeinde\" verliehen."
MS_V_REUTTE = "Der Marktgemeinde Reutte wird die Bezeichnung „Stadtgemeinde“ verliehen."
MS_V_MARIAPFARR = "Die Gemeinde Mariapfarr im politischen Bezirk Tamsweg wird zum Markt erklärt. Sie führt den Namen „Marktgemeinde Mariapfarr“."
MS_V_STADT_SBG = "Die Marktgemeinde St Johann im Pongau, politischer Bezirk St Johann im Pongau, wird mit Wirksamkeit vom 24. Juni 2000 zur Stadt erhoben."
MS_WEITER = ["§ 1", "§ 1. Nachstehenden Gemeinden wird das Recht zur Führung der Bezeichnung \"Marktgemeinde\" weiterverliehen:", "Bezirk Neusiedl am See:", "Kittsee",
             "Bezirk Oberpullendorf:", "Draßmarkt", "Markt Sankt Martin", "Bezirk Jennersdorf", "Deutsch Kaltenbrunn", "§ 2. Diese Verordnung tritt rückwirkend mit 1.1.1971 in Kraft."]
MS_WEITER_STADT = ["§ 1", "Nachstehende Gemeinden wird das Recht zur Führung der Bezeichnung “Stadtgemeinde” weiterverliehen:", "Mattersburg", "Oberwart", "Pinkafeld", "§ 2",
                   "Diese Verordnung tritt rückwirkend mit 1.1 1971 in Kraft."]


class TestMarktStadt(unittest.TestCase):
    def test_datum(self) -> None:
        self.assertEqual(gf.ms_datum("25. Jänner 2000"), "2000-01-25")
        self.assertEqual(gf.ms_datum("1. Feber 1982"), "1982-02-01")
        self.assertEqual(gf.ms_datum("01.03.2000"), "2000-03-01")
        self.assertEqual(gf.ms_datum("1.1.1971"), "1971-01-01")
        self.assertEqual(gf.ms_datum("1.1 1971"), "1971-01-01")       # der Punkt fehlt im RIS-Text von LGBl. Nr. 4/1973
        self.assertIsNone(gf.ms_datum("Jänner 2000"))
        self.assertIsNone(gf.ms_datum("31. Smarch 2000"))

    def test_eingang(self) -> None:
        o: list[str] = []
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_BGLD_1965], o, "1"), gf.MsGrundlage("bgld1965", 3, 1, (37, 1965)))
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_BGLD_TIPPFEHLER], o, "2"), gf.MsGrundlage("bgld1965", 3, 2, (37, 2965)), "der Schreibfehler bleibt, wie er im RIS steht")
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_BGLD_2003_OHNE_JAHR], o, "3"), gf.MsGrundlage("bgld2003", 3, 1, (55, None)))
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_KEMETEN], o, "4"), gf.MsGrundlage("bgld2003", 3, 1, (55, 2003)))
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_EGG], o, "5"), gf.MsGrundlage("vbg1985", 13, 2, (40, 1985)))
        self.assertEqual(gf.ms_eingang([MS_PRAEAMBEL_MARIAPFARR], o, "6"), gf.MsGrundlage("sbg2019", 2, 2, (9, 2020)))
        self.assertEqual(gf.ms_eingang(list(MS_EUGENDORF), o, "7"), gf.MsGrundlage("sbg1976", 3, 2, (56, None)))
        self.assertEqual(o, [])
        # kein Eingang im Text (Steinbrunn 2006): kein Befund, keine Meldung
        self.assertIsNone(gf.ms_eingang(["Der Gemeinde Steinbrunn wird das Recht zur Führung der Bezeichnung „Marktgemeinde“ verliehen."], o, "8"))
        self.assertEqual(o, [])
        # „burgenländische Gemeindeordnung“ ohne Fundstelle (Mogersdorf 1964): nicht die von 1965 geraten
        self.assertIsNone(gf.ms_eingang([MS_MOGERSDORF], o, "9"))
        self.assertEqual(o, ["9: Gemeindeordnung im Eingang nicht erkannt (burgenländischen Gemeindeordnung)"])
        # eine unbekannte Gemeindeordnung: nicht gelesen
        o = []
        self.assertIsNone(gf.ms_eingang(["Auf Grund des § 5 Abs. 1 der Kärntner Allgemeinen Gemeindeordnung, LGBl. Nr. 1/2000, wird verordnet:"], o, "10"))
        self.assertEqual(len(o), 1)

    def test_inkraft_text(self) -> None:
        o: list[str] = []
        f = lambda *t: gf.ms_inkraft_text(list(t), o, "1")  # noqa: E731
        self.assertEqual(f("§ 2 Diese Verordnung tritt mit 1. März 2000 in Kraft."), ("am", "2000-03-01"))
        self.assertEqual(f("Diese Verordnung tritt am 1. Oktober 1998 in Kraft."), ("am", "1998-10-01"))
        self.assertEqual(f("Diese Verordnung tritt mit 1. Feber 1982 in Kraft."), ("am", "1982-02-01"))
        self.assertEqual(f("Diese Verordnung tritt am 01.01.2020 in Kraft."), ("am", "2020-01-01"))
        self.assertEqual(f("Diese Verordnung tritt rückwirkend mit 1.1.1971 in Kraft."), ("rueckwirkend", "1971-01-01"))
        self.assertEqual(f(*MS_WEITER_STADT), ("rueckwirkend", "1971-01-01"))
        self.assertEqual(f("Diese Verordnung tritt mit dem der Kundmachung folgenden Tag in Kraft."), ("folgetag", None))
        self.assertEqual(f("Dieses Gesetz tritt mit dem Ablauf des Tages der Kundmachung in Kraft."), ("folgetag", None))
        self.assertEqual(f(MS_V_STADT_SBG), ("am", "2000-06-24"), "„mit Wirksamkeit vom“ ist ein Tag im Wortlaut")
        self.assertEqual(f(MS_V_GROSSPETERSDORF), ("keine", None), "kein Satz über das Inkrafttreten (Art.-1-Verordnungen 2002 bis 2012)")
        self.assertEqual(o, [])
        # ein Satz über Kraft, den kein Muster trifft: nicht gelesen, nie als „keine“ geraten
        self.assertIsNone(f("Diese Verordnung tritt nach Maßgabe des § 5 in Kraft."))
        self.assertEqual(len(o), 1)
        # zwei verschiedene Tage: nicht gelesen
        self.assertIsNone(f("Diese Verordnung tritt mit 1. März 2000 in Kraft.", "Sie tritt am 1. April 2000 in Kraft."))

    def test_verleihungen(self) -> None:
        o: list[str] = []
        v = lambda land, *t: gf.ms_verleihungen(land, list(t), o, "1")  # noqa: E731
        self.assertEqual(v("Burgenland", "§ 1", MS_V_GROSSPETERSDORF), [gf.MsVerleihung("Großpetersdorf", "markt", "Marktgemeinde", None, False, None)])
        self.assertEqual(v("Burgenland", MS_V_NEUFELD), [gf.MsVerleihung("Neufeld an der Leitha", "stadt", "Stadtgemeinde", "markt", False, None)], "„Die Marktgemeinde X“: schon Markt")
        self.assertEqual(v("Burgenland", MS_V_NEUSTIFT)[0].gemeinde, "Neustift an der Lafnitz", "„wir“ statt „wird“ im RIS-Text")
        self.assertEqual(v("Burgenland", MS_MOGERSDORF), [gf.MsVerleihung("Mogersdorf", "markt", "Marktgemeinde", None, False, None)])
        self.assertEqual(v("Tirol", MS_V_REUTTE), [gf.MsVerleihung("Reutte", "stadt", "Stadtgemeinde", "markt", False, None)])
        self.assertEqual(v("Salzburg", MS_V_MARIAPFARR), [gf.MsVerleihung("Mariapfarr", "markt", "Markt", None, False, "Tamsweg")])
        self.assertEqual(v("Salzburg", *MS_EUGENDORF), [gf.MsVerleihung("Eugendorf", "markt", "Markt", None, False, "Salzburg-Umgebung")])
        self.assertEqual(v("Salzburg", MS_V_STADT_SBG), [gf.MsVerleihung("St Johann im Pongau", "stadt", "Stadt", "markt", False, "St Johann im Pongau")])
        # Weiterverleihung: je Gemeinde ein Absatz, der Bezirk aus der Überschrift, die Liste endet vor dem nächsten Paragraphen
        w = v("Burgenland", *MS_WEITER)
        self.assertEqual([(x.gemeinde, x.bezirk, x.weiter, x.stufe) for x in w],
                         [("Kittsee", "Neusiedl am See", True, "markt"), ("Draßmarkt", "Oberpullendorf", True, "markt"), ("Markt Sankt Martin", "Oberpullendorf", True, "markt"),
                          ("Deutsch Kaltenbrunn", "Jennersdorf", True, "markt")])
        s = v("Burgenland", *MS_WEITER_STADT)
        self.assertEqual([(x.gemeinde, x.stufe, x.bezeichnung) for x in s], [("Mattersburg", "stadt", "Stadtgemeinde"), ("Oberwart", "stadt", "Stadtgemeinde"), ("Pinkafeld", "stadt", "Stadtgemeinde")])
        self.assertEqual(o, [])
        # kein Muster trifft: leer und eine Meldung (nicht geraten)
        self.assertEqual(v("Burgenland", "§ 1 Etwas ganz anderes."), [])
        self.assertEqual(o, ["1: Verleihung im Wortlaut nicht gelesen"])

    def test_titel(self) -> None:
        self.assertEqual(gf.ms_titel_stufe('Verordnung der Burgenländischen Landesregierung vom 25. Jänner 2000 betreffend die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf'), "markt")
        self.assertEqual(gf.ms_titel_stufe('Verordnung ... Bezeichnung "Stadtgemeinde" an die Marktgemeinde Neufeld an der Leitha'), "stadt")
        self.assertEqual(gf.ms_titel_stufe("Gesetz vom 20. März 2024, mit dem der Marktgemeinde Reutte die Bezeichnung „Stadtgemeinde“ verliehen wird"), "stadt")
        self.assertEqual(gf.ms_titel_stufe("Verordnung der Salzburger Landesregierung vom 17. Juli 2023, mit der die Gemeinde Mariapfarr zum Markt erklärt wird"), "markt")
        self.assertEqual(gf.ms_titel_stufe("Gesetz vom 29. März 2000, mit dem die Marktgemeinde Bischofshofen zur Stadt erhoben wird"), "stadt")
        self.assertIsNone(gf.ms_titel_stufe("Verordnung über etwas ganz anderes"))
        self.assertEqual(gf.ms_titel_gemeinde('Verordnung ... "Marktgemeinde" an die Gemeinde Großpetersdorf'), "Großpetersdorf")
        self.assertEqual(gf.ms_titel_gemeinde('Verordnung ... "Stadtgemeinde" an die Marktgemeinde Neufeld an der Leitha'), "Neufeld an der Leitha")
        self.assertEqual(gf.ms_titel_gemeinde("Verordnung ... „Marktgemeinde” an die Gemeinde Sankt Michael im Burgenland."), "Sankt Michael im Burgenland")
        self.assertEqual(gf.ms_titel_gemeinde("Kundmachung der Salzburger Landesregierung vom 2. November 1987 über die Erklärung der Gemeinde Eugendorf zum Markt StF: LGBl Nr 94/1987"), "Eugendorf")
        self.assertEqual(gf.ms_titel_gemeinde("Gesetz vom 29. März 2000, mit dem die Marktgemeinde St Johann im Pongau zur Stadt erhoben wird StF: LGBl Nr 83/2000"), "St Johann im Pongau")
        self.assertEqual(gf.ms_titel_gemeinde("Gesetz vom 20. März 2024, mit dem der Marktgemeinde Reutte die Bezeichnung „Stadtgemeinde“ verliehen wird"), "Reutte")
        self.assertEqual(gf.ms_titel_gemeinde("Verordnung der Salzburger Landesregierung vom 17. Juli 2023, mit der die Gemeinde Mariapfarr zum Markt erklärt wird"), "Mariapfarr")
        self.assertIsNone(gf.ms_titel_gemeinde('Verordnung ... betreffend die Weiterverleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an jene Gemeinden, deren Recht untergegangen ist'))

    def test_kundmachung(self) -> None:
        q = MsQuelle({}, {}, {("Burgenland", 18, 2000): [["Lgbl", "2000-02-11", "LGBl. Nr. 18/2000 Stück 8"]],
                              ("Burgenland", 66, 2002): [["LgblAuth", "2002-06-25", "LGBl. Nr. 66/2002"], ["Lgbl", "2002-06-25", "LGBl. Nr. 66/2002 Stück 3"]],
                              ("Burgenland", 5, 1990): [["Lgbl", "1990-01-02", "LGBl. Nr. 5/1990"], ["Lgbl", "1990-01-03", "LGBl. Nr. 5/1990"]],
                              ("Burgenland", 6, 1990): [["Lgbl", "1990-01-02", "LGBl. Nr. 16/1990"]]})
        o: list[str] = []
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (18, 2000), o, "a"), ("2000-02-11", "RIS (Lgbl)"))
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (66, 2002), o, "b"), ("2002-06-25", "RIS (Lgbl)"), "zwei Treffer mit demselben Tag")
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (19, 1964), o, "c"), ("1964-07-15", gf.MS_BGLD_TAG[(1964, 19)][1]), "das RIS führt die Nummer nicht: Kopf des gedruckten Stücks")
        self.assertEqual(o, [])
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (5, 1990), o, "d"), (None, None), "zwei verschiedene Tage: nicht geraten")
        self.assertEqual(len(o), 1)
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (6, 1990), o, "e"), (None, None), "die Fundstelle des Treffers ist eine andere Nummer")
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", None, o, "f"), (None, None))
        self.assertEqual(gf.ms_kundmachung(q, "Salzburg", (94, 1987), o, "g"), (None, None), "Salzburg: kein Tag im RIS, kein gedrucktes Stück gelesen")
        self.assertEqual(gf.ms_kundmachung(q, "Burgenland", (999, 1964), o, "h"), (None, None))

    def test_ms_ausgabetage(self) -> None:
        """Die 31 gedruckten Stücke des Burgenlands (Kopf: Ausgegeben und versendet am): Zahl, Eindeutigkeit, Beleg."""
        self.assertEqual(len(gf.MS_BGLD_AUSGABE), 31)
        nummern = [(j, n) for j, _, _, nrn in gf.MS_BGLD_AUSGABE for n in nrn]
        self.assertEqual(len(nummern), 43)
        self.assertEqual(len(set(nummern)), 43, "keine Fundstelle doppelt")
        self.assertEqual(len({(j, st) for j, st, _, _ in gf.MS_BGLD_AUSGABE}), 31, "kein Stück doppelt")
        for j, st, tag, nrn in gf.MS_BGLD_AUSGABE:
            self.assertRegex(tag, r"^\d{4}-\d{2}-\d{2}$")
            self.assertEqual(int(tag[:4]), j, "der Ausgabetag liegt im Jahr des Stücks")
            self.assertEqual(gf.MS_BGLD_TAG[(j, nrn[0])], (tag, f"LGBl. Burgenland {j}, {st}. Stück (gedruckt; Kopf: Ausgegeben und versendet am)"))
        self.assertNotIn("„", "".join(b for _, b in gf.MS_BGLD_TAG.values()), "die Zitatprüfung liest „…“ als Zitat")
        # Stücke desselben Jahres: höheres Stück, späterer (oder gleicher) Tag
        for j in {j for j, _, _, _ in gf.MS_BGLD_AUSGABE}:
            f = sorted((st, tag) for jj, st, tag, _ in gf.MS_BGLD_AUSGABE if jj == j)
            self.assertEqual(f, sorted(f, key=lambda x: x[1]), f"{j}: Stückzahl und Ausgabetag wachsen gemeinsam")

    def test_ms_lesarten(self) -> None:
        self.assertEqual(sorted(gf.MS_LESARTEN), ["20000402", "20000410", "20000412"])
        self.assertEqual(gf.lean_ms_lesarten([]), "[]")
        self.assertEqual(gf.lean_ms_lesarten(gf.MS_LESARTEN["20000402"]), '[("Sankt Martin im Burgenland", "Sankt Michael im Burgenland")]')

    def quelle(self) -> MsQuelle:
        docs = {"Burgenland:20000036": [
            ms_doc("LBG30000042", "§ 0", "LGBl.Nr. 18/2000", "2000-03-01", 'Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf', "20000036"),
            ms_doc("LBG40000435", "§ 1", "LGBl.Nr. 18/2000", "2000-03-01", "x", "20000036"), ms_doc("LBG40000436", "§ 2", "LGBl.Nr. 18/2000", "2000-03-01", "x", "20000036")]}
        bl = {"LBG30000042": {"Langtitel": ['Verordnung der Burgenländischen Landesregierung vom 25. Jänner 2000 betreffend die Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf',
                                            "StF: LGBl. Nr. 18/2000"],
                              "Präambel/Promulgationsklausel": [MS_PRAEAMBEL_BGLD_1965]},
              "LBG40000435": {"Text": ["§ 1", MS_V_GROSSPETERSDORF]}, "LBG40000436": {"Text": ["§ 2", "Diese Verordnung tritt mit 1. März 2000 in Kraft."]}}
        return MsQuelle(docs, bl, {("Burgenland", 18, 2000): [["Lgbl", "2000-02-11", "LGBl. Nr. 18/2000 Stück 8"]]})

    def test_rechtsakt(self) -> None:
        offen: list[str] = []
        a = gf.ms(self.quelle(), gf.Eintrag("20000036", "x", "Burgenland"), offen)
        self.assertEqual((a.land, a.art, a.lgbl, a.erlassen, a.kundmachung, a.inkraft), ("Burgenland", "verordnung", (18, 2000), "2000-01-25", "2000-02-11", "2000-03-01"))
        self.assertEqual((a.nor, a.nors, a.inkraft_text, a.titel_stufe, a.titel_gemeinde), ("LBG30000042", ["LBG40000435", "LBG40000436"], ("am", "2000-03-01"), "markt", "Großpetersdorf"))
        self.assertEqual(a.grundlage, gf.MsGrundlage("bgld1965", 3, 1, (37, 1965)))
        self.assertEqual([x.gemeinde for x in a.verleihungen], ["Großpetersdorf"])
        self.assertEqual(offen, [])
        self.assertEqual(a.titel, 'Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf')

    def test_ohne_kundmachung_im_ris(self) -> None:
        q = self.quelle()
        q._lgbl = {}
        a = gf.ms(q, gf.Eintrag("20000036", "x", "Burgenland"), [])
        self.assertIsNone(a.kundmachung)

    def test_lean_ausgabe(self) -> None:
        q = self.quelle()
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: [gf.Eintrag("20000036", "x", "Burgenland")]):
            text = gf.markt_stadt_lean(q, [])
        self.assertIn("import AustrianLawLean.Gruppen.MarktStadt", text)
        self.assertIn("def daten : List Rechtsakt := [", text)
        self.assertIn('gesetzesnummer := "20000036", nor := "LBG30000042", bestimmungen := ["LBG40000435", "LBG40000436"]', text)
        self.assertIn('erlassen := some ⟨2000, 1, 25⟩, kundmachung := some ⟨2000, 2, 11⟩, kundmachungBeleg := some "RIS (Lgbl)", inkraft := some ⟨2000, 3, 1⟩,', text)
        self.assertIn("lesarten := [],", text)
        self.assertIn("inkraftText := some (.am ⟨2000, 3, 1⟩),", text)
        self.assertIn("grundlage := some ⟨.bgld1965, 3, some 1, some ⟨37, some 1965⟩⟩,", text)
        self.assertIn('verleihungen := [⟨"Großpetersdorf", .markt, "Marktgemeinde", none, false, none⟩] }', text)
        self.assertIn('titel := "Verleihung des Rechtes zur Führung der Bezeichnung \\"Marktgemeinde\\" an die Gemeinde Großpetersdorf"', text)

    def test_anfuehrungszeichen_im_titel(self) -> None:
        """Die Zitatprüfung (`tools/zitate.py`) liest „…“ als Zitat; der Titel der Instanz hat deshalb gerade Anführungszeichen."""
        q = self.quelle()
        docs = q._docs["Burgenland:20000036"]
        docs[0]["Data"]["Metadaten"]["Bundesrecht"]["Kurztitel"] = "Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde” an die Gemeinde Großpetersdorf"
        a = gf.ms(q, gf.Eintrag("20000036", "x", "Burgenland"), [])
        self.assertEqual(a.titel, 'Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf')

    def test_registriert(self) -> None:
        self.assertEqual(gf.GRUPPEN["markt-stadterhebung"][0], "AustrianLawLean/Gruppen/MarktStadtDaten.lean")


# Echte Texte (RIS, Landesrecht konsolidiert, CC BY 4.0, abgerufen am 16. 12. 2026): Kurztitel, Fundstelle, Inkrafttreten, Langtitel, Präambel, Wortlaut (Absätze)
GW_EICHGRABEN = ("Eichgraben", "LGBl. 1210/1-0", "1972-09-16", "Kundmachung der NÖ Landesregierung vom 22. Februar 1972 über die Verleihung eines Wappens und die Genehmigung der Gemeindefarben für die Gemeinde Eichgraben",
                 None,
                 ["Die Niederösterreichische Landesregierung hat mit Bescheid vom 22. Februar 1972, GZ. II/1-5040-1971, gemäß § 4 Abs. 1 der NÖ Gemeindeordnung, LGBl. Nr. 369/1965, der Gemeinde Eichgraben, politischer Bezirk St. Pölten, das nachstehend beschriebene Wappen verliehen:",
                  "“Ein von Gold auf Grün schräglinks geteilter Schild, der in seinem vorderen Feld eine zweijochige naturfarbene gequaderte Brücke, in seinem rückwärtigen Feld ein goldenes Eichenblatt mit zwei Früchten zeigt.”",
                  "Gleichzeitig wurden gemäß § 4 Abs. 4 der NÖ Gemeindeordnung die vom Gemeinderat der Gemeinde Eichgraben festgesetzten Gemeindefarben “Gelb-Grün” genehmigt."])
GW_NEUMARKT = ("Neumarkt an der Ybbs", "LGBl. 1210/17-0", "1974-05-08", "Kundmachung der NÖ Landesregierung vom 26. Februar 1974 über die Bestätigung eines Wappens und die Feststellung der Gemeindefarben für die Marktgemeinde Neumarkt an der Ybbs",
               None,
               ["Die Niederösterreichische Landesregierung hat mit Bescheid vom 26. Februar 1974, GZ II/1-4548-1974, in sinngemäßer Anwendung des § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000–0, der Marktgemeinde Neumarkt an der Ybbs, politischer Bezirk Melk, das nachstehend beschriebene Wappen bestätigt.",
                "Geteilt von Rot und Silber mit einem rotbezungten, golden bekrönten Löwen in gewechselten Farben.", "Die aus dem Wappen abgeleiteten Gemeindefarben sind “Rot-Weiß”."])
GW_WULLERSDORF = ("Wullersdorf", "LGBl. 1210/19-0", "1974-08-17", "Kundmachung der NÖ Landesregierung vom 18. Juni 1974 über die Bestätigung und Besserung des Wappens und die Feststellung der Gemeindefarben für die Marktgemeinde Wullersdorf",
                  None,
                  ["Die Niederösterreichische Landesregierung hat mit Bescheid vom 18. Juni 1974, GZ II/1-3243/1-1974, in sinngemäßer Anwendung des § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000–0, das Wappenrecht der Marktgemeinde Wullersdorf, politischer Bezirk Hollabrunn, bestätigt und folgende Besserung des Wappens genehmigt:",
                   "In Gold ein schwarzer rechtsgewendeter Adler mit einem von Blau auf Gold geteilten Brustschild.", "Die aus dem Wappen abgeleiteten Gemeindefarben sind “Blau-Gelb-Schwarz”."])
GW_RABENSTEIN = ("Rabenstein an der Pielach", "LGBl. 1211/25-0", "1983-07-14", "Kundmachung der NÖ Landesregierung vom 10. Mai 1983 über die Änderung des Wappens und der Gemeindefarben für die Marktgemeinde Rabenstein an der Pielach",
                 None,
                 ["Die NÖ Landesregierung hat mit Bescheid vom 10. Mai 1983, II/1-M-419/1-83, gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000-4, der Marktgemeinde Rabenstein an der Pielach, Verwaltungsbezirk St. Pölten, das nachstehend beschriebene Gemeindewappen verliehen:",
                  "“Ein gespaltener Schild, vorne in Rot ein silberner Balken, begleitet von einem linken silbernen Obereck, hinten in Gold auf naturfarbenen Felsen ein schwarzer Rabe.”",
                  "Durch diese Verteilung wird das mit Bescheid der NÖ Landesregierung vom 14. April 1982, II/1-M-419-82, verliehene Gemeindewappen verbessert.",
                  "Gleichzeitig wurden gemäß § 4 Abs. 3 der NÖ Gemeindeordnung die vom Gemeinderat der Gemeinde Rabenstein an der Pielach neu festgesetzten Gemeindefarben “Rot-Gelb” genehmigt."])
GW_LANGAU = ("Langau", "LGBl. 1211/7-0", "1981-04-24", "Kundmachung der NÖ Landesregierung vom 24. März 1981 über die Verleihung eines Gemeindewappens an die Marktgemeinde Langau und die Genehmigung der Gemeindefarben",
             None,
             ["Die NÖ Landesregierung hat mit Bescheid vom 24. März 1981, II/1-183-81, der Marktgemeinde Langau gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000-2, das nachstehend beschriebene Wappen verliehen:",
              "“In einem durch einen silbernen Wellenbalken von Rot auf Schwarz geteilten Schild, oben zwei aus der Schildesteilung wachsende zueinander gekehrte silberne Hellebarden, unten Schlägel und Eisen in Silber.”",
              "Gleichzeitig wurden die sich daraus ergebenden Gemeindefarben “Rot-Weiß-Schwarz” gemäß § 4 Abs. 4 der NÖ Gemeindeordnung 1973 genehmigt."])
GW_RAASDORF = ("Raasdorf", "LGBl. Nr. 56/2017", "2017-08-18", "Kundmachung über die Verleihung eines Gemeindewappens und die Genehmigung der Gemeindefarben für die Gemeinde Raasdorf",
               "Die NÖ Landesregierung verlautbart gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000 in der Fassung LGBl. Nr. 96/2015:",
               ["Die NÖ Landesregierung hat mit Bescheid vom 31. Juli 2017, Zl. IVW3-M-3084901/002-2017, gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000, der Gemeinde Raasdorf das nachstehend beschriebene Gemeindewappen verliehen:",
                "„Über einem von Gold, worin ein schwarzer Steg, und Grün geteilten Schildfuß in Blau eine nach links gerichtete goldene Krümme.“",
                "Gleichzeitig wurden gemäß § 4 Abs. 2 der NÖ Gemeindeordnung 1973, LGBl. 1000, die vom Gemeinderat der Gemeinde Raasdorf festgesetzten Gemeindefarben „Blau-Gelb-Grün“ genehmigt."])
GW_MISTELBACH = ("Mistelbach", "LGBl. 1210/16-0", "1974-05-08", "Kundmachung der NÖ Landesregierung vom 26. Februar 1974 über die Verleihung eines Wappens für die Stadtgemeinde Mistelbach",
                 None,
                 ["Die Niederösterreichische Landesregierung hat mit Bescheid vom 26. Februar 1974, GZ II/1-4542-1974, gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000–0, der Stadtgemeinde Mistelbach, politischer Bezirk Mistelbach, das nachstehend beschriebene Wappen verliehen:",
                  "“In einem goldenen Schild ein grüner dreistämmiger Mistelzweig.”"])
GW_ASPANG_MARKT = ("Aspang-Markt", "LGBl. 1211/23-0", "1982-05-15", "Kundmachung der NÖ Landesregierung vom 23. März 1982 über die Genehmigung der Gemeindefarben für die Gemeinde Aspang-Markt",
                   None,
                   ["Die NÖ Landesregierung hat mit Bescheid vom 23. März 1982, II/1-M-352-82, gemäß § 4 Abs. 4 der NÖ Gemeindeordnung 1973, LGBl. 1000-4, die vom Gemeinderat der Gemeinde Aspang-Markt festgesetzten Gemeindefarben “Blau-Weiß” genehmigt."])
GW_LGBL_RAASDORF = {("Niederösterreich", 56, 2017): [["LgblAuth", "2017-08-17", "LGBl. Nr. 56/2017 Stück 28"]]}
GW_LGBLNO = [{"id": "LRNI_1972001", "titel": "Wappen Gemeindefarben Eichgraben", "gliederung": "1210/1-0", "ausgabe": "1972-09-15", "stueck": "63"},
             {"id": "LRNI_1972002", "titel": "Wappen Gemeindefarben Anderswo", "gliederung": "1210/2-0", "ausgabe": "1972-09-22", "stueck": "22b"}]


class GwQuelle(MsQuelle):
    """Wie `MsQuelle`, mit Kundmachungen des Landes Niederösterreich aus echten Texten (Kopf `§ 0` und `Art. 1`; Gesetzesnummer 20000000 + laufende Nummer)."""

    def __init__(self, *kundmachungen, lgbl=None, lgblno=None) -> None:
        self._lgblno = lgblno if lgblno is not None else []
        docs, bl = {}, {}
        for i, (ort, fundstelle, inkraft, lang, praeambel, text) in enumerate(kundmachungen):
            gnr, kopf, rumpf = str(20000000 + i), f"LNO4{i:07d}", f"LNO4{i + 5000:07d}"
            titel = "Wappen Gemeindefarben " + ort
            docs[f"Niederösterreich:{gnr}"] = [ms_doc(kopf, "§ 0", fundstelle, inkraft, titel, gnr), ms_doc(rumpf, "Art. 1", fundstelle, inkraft, titel, gnr)]
            bl[kopf] = {"Langtitel": [lang, "StF: " + fundstelle]}
            if praeambel:
                bl[kopf]["Präambel/Promulgationsklausel"] = [praeambel]
            bl[rumpf] = {"Text": text}
        super().__init__(docs, bl, lgbl or {})

    def lgblno_wappen(self) -> list[dict]:
        return self._lgblno


def gw_lesen(*kundmachungen, lgbl=None, lgblno=None, orte=None) -> tuple[list, list[str]]:
    if lgblno is None:     # Standard: zu jeder Loseblatt-Fundstelle ein Treffer in LgblNO (Ausgabetag = Tag vor dem Inkrafttreten)
        lgblno = []
        for i, (ort, fundstelle, inkraft, *_rest) in enumerate(kundmachungen):
            m = re.match(r"LGBl\. (\d+/\d+-\d+)$", fundstelle)
            if m:
                lgblno.append({"id": f"LRNI_{i:07d}", "titel": "Wappen Gemeindefarben " + ort, "gliederung": m.group(1),
                               "ausgabe": (date.fromisoformat(inkraft) - timedelta(days=1)).isoformat(), "stueck": str(i + 1)})
    q = GwQuelle(*kundmachungen, lgbl=lgbl, lgblno=lgblno)
    offen: list[str] = []
    return [gf.gw(q, gf.Eintrag(str(20000000 + i), "x", "Niederösterreich"), offen, orte) for i in range(len(kundmachungen))], offen


class TestGemeindewappen(unittest.TestCase):
    def test_verliehen_loseblatt(self) -> None:
        (a,), offen = gw_lesen(GW_EICHGRABEN, lgblno=GW_LGBLNO)
        self.assertEqual(offen, [])
        self.assertEqual((a.titel, a.fundstelle, a.titel_tag, a.bescheid, a.organ), ("Wappen Gemeindefarben Eichgraben", ("lose", 1210, 1, 0), "1972-02-22", "1972-02-22", True))
        self.assertEqual((a.gemeinde, a.bezeichnung, a.bezirk, a.wappen_akt, a.titel_akt), ("Eichgraben", "gemeinde", "St. Pölten", "verliehen", "verliehen"))
        self.assertEqual(a.wappen_eingang, ("noe1965", 1, False))
        self.assertEqual(a.farben_eingang, (None, 4, False), "ohne Jahr: nicht geraten")
        self.assertEqual((a.farben, a.farben_akt, a.farben_gemeinderat), ("Gelb-Grün", "genehmigt", True))
        self.assertTrue(a.beschreibung.startswith("Ein von Gold auf Grün") and a.beschreibung.endswith("zeigt."))
        self.assertNotIn("“", a.beschreibung, "die Anführungszeichen des RIS sind weg")
        self.assertEqual((a.kundmachung, a.kundmachung_beleg, a.stueck), ("1972-09-15", "RIS (LgblNO)", "63"), "Loseblatt: Ausgabetag und Stück aus dem Altbestand LgblNO")
        self.assertEqual(a.inkraft, "1972-09-16")
        self.assertEqual((a.ort, a.titel_vor), ("Eichgraben", "Wappen Gemeindefarben "))

    def test_loseblatt_ohne_lgblno_treffer_ist_offen(self) -> None:
        (a,), offen = gw_lesen(GW_EICHGRABEN, lgblno=[])
        self.assertEqual((a.kundmachung, a.kundmachung_beleg, a.stueck), (None, None, None), "ohne Treffer: nie das Inkrafttreten an die Stelle des Ausgabetags")
        self.assertTrue(any("kein Ausgabetag im RIS (LgblNO)" in o for o in offen), offen)
        doppelt = GW_LGBLNO + [dict(GW_LGBLNO[0], id="LRNI_1972009")]
        (a,), offen = gw_lesen(GW_EICHGRABEN, lgblno=doppelt)
        self.assertIsNone(a.kundmachung)
        self.assertTrue(any("mehrere Treffer" in o for o in offen), offen)

    def test_stueck_mit_buchstabe(self) -> None:
        anders = ("Anderswo", "LGBl. 1210/2-0", "1972-09-23", *GW_EICHGRABEN[3:])
        anders = (anders[0], anders[1], anders[2], anders[3].replace("Eichgraben", "Anderswo"), None,
                  [t.replace("Eichgraben", "Anderswo") for t in GW_EICHGRABEN[5]])
        (a,), offen = gw_lesen(anders, lgblno=GW_LGBLNO)
        self.assertEqual((a.kundmachung, a.stueck), ("1972-09-22", "22b"))
        self.assertEqual(gf.lean_option_string(a.stueck), 'some "22b"')

    def test_schliessendes_anfuehrungszeichen_vor_punkt(self) -> None:
        zeilen = ["x", "„Ein Schild in Rot“.", "y"]
        self.assertEqual(gf.gw_text(gf.gw_beschreibung(zeilen)), "Ein Schild in Rot.")
        self.assertEqual(gf.gw_text(gf.gw_beschreibung(["x", "“Ein Schild in Rot.”", "y"])), "Ein Schild in Rot.")

    def test_bestaetigt_und_gebessert(self) -> None:
        (n, w), offen = gw_lesen(GW_NEUMARKT, GW_WULLERSDORF)
        self.assertEqual(offen, [])
        self.assertEqual((n.wappen_akt, n.titel_akt, n.farben_akt, n.farben, n.bezeichnung), ("bestaetigt", "bestaetigt", "abgeleitet", "Rot-Weiß", "markt"))
        self.assertEqual(n.wappen_eingang, ("noe1973", 1, True), "in sinngemäßer Anwendung")
        self.assertFalse(n.farben_gemeinderat)
        self.assertEqual((w.wappen_akt, w.titel_akt, w.farben_akt, w.farben), ("bestaetigtGebessert", "bestaetigtGebessert", "abgeleitet", "Blau-Gelb-Schwarz"))
        self.assertEqual(w.gemeinde, "Wullersdorf")

    def test_vier_absaetze_und_titelart(self) -> None:
        (r,), offen = gw_lesen(GW_RABENSTEIN)
        self.assertEqual(offen, [])
        self.assertEqual((r.wappen_akt, r.titel_akt), ("verliehen", "geaendert"), "Titel „Änderung“, Wortlaut „verliehen“: beides bleibt")
        self.assertTrue(r.zusatz.startswith("Durch diese Verteilung"))
        self.assertTrue(r.beschreibung.startswith("Ein gespaltener Schild"))
        self.assertEqual((r.farben, r.farben_eingang), ("Rot-Gelb", (None, 3, False)))

    def test_gemeinde_ohne_bezirk_und_farbensatz_ohne_gemeinderat(self) -> None:
        (l,), offen = gw_lesen(GW_LANGAU)
        self.assertEqual(offen, [])
        self.assertEqual((l.gemeinde, l.bezeichnung, l.bezirk), ("Langau", "markt", None), "„gemäß § 4 …“ gehört nicht zum Namen der Gemeinde")
        self.assertEqual((l.farben, l.farben_akt, l.farben_gemeinderat), ("Rot-Weiß-Schwarz", "genehmigt", False), "der Wortlaut nennt den Gemeinderat nicht")
        self.assertEqual(l.farben_eingang, ("noe1973", 4, False))

    def test_kundmachung_aus_dem_ris(self) -> None:
        (r,), offen = gw_lesen(GW_RAASDORF, lgbl=GW_LGBL_RAASDORF)
        self.assertEqual(offen, [])
        self.assertEqual((r.fundstelle, r.kundmachung, r.kundmachung_beleg, r.bescheid, r.titel_tag), (("nr", 56, 2017, None), "2017-08-17", "RIS (LgblAuth)", "2017-07-31", None))
        self.assertEqual(r.kund_eingang, ("noe1973", 1, False), "der Eingang steht in der Präambel des Kopfs")
        self.assertEqual(r.inkraft, "2017-08-18")
        # kein Tag im RIS: nicht das Inkrafttreten an dessen Stelle
        (r,), _ = gw_lesen(GW_RAASDORF)
        self.assertEqual((r.kundmachung, r.kundmachung_beleg), (None, None))

    def test_nur_wappen_und_nur_farben(self) -> None:
        (m, a), offen = gw_lesen(GW_MISTELBACH, GW_ASPANG_MARKT)
        self.assertEqual(offen, [])
        self.assertEqual((m.wappen_akt, m.titel_akt, m.farben, m.farben_akt, m.bezeichnung, m.bezirk), ("verliehen", "verliehen", None, None, "stadt", "Mistelbach"))
        self.assertEqual(m.beschreibung, "In einem goldenen Schild ein grüner dreistämmiger Mistelzweig.")
        self.assertEqual((a.wappen_akt, a.wappen_eingang, a.beschreibung, a.farben, a.farben_akt, a.farben_gemeinderat), (None, None, None, "Blau-Weiß", "genehmigt", True))
        self.assertEqual(a.farben_eingang, ("noe1973", 4, False))

    def test_umbenennung_wird_erfasst(self) -> None:
        namen = ("Weißenkirchen an der Perschling", "LGBl. 1210/99-0", "1980-01-01", "Kundmachung der NÖ Landesregierung vom 22. Februar 1972 über die Verleihung eines Wappens und die Genehmigung der Gemeindefarben für die Gemeinde Weißenkirchen an der Perschling")
        namen = namen + (None, [t.replace("Eichgraben", "Weißenkirchen an der Perschling").replace("St. Pölten", "St. Pölten") for t in GW_EICHGRABEN[5]])
        with mock.patch.object(gf, "gw_gemeinde_status", lambda o, ort, g: "umbenannt"):
            (a,), offen = gw_lesen(namen, orte=object())
        self.assertEqual((a.gemeinde_status, a.umbenennung), ("umbenannt", ("Perschling", 108, 2015, "2015-12-01")))
        with mock.patch.object(gf, "gw_gemeinde_status", lambda o, ort, g: "heute"):
            (a,), offen = gw_lesen(namen, orte=object())
        self.assertIsNone(a.umbenennung)
        self.assertTrue(any("Umbenennung in der Tafel" in o for o in offen), offen)
        text = gf.lean_gw_umbenennung(("Perschling", 108, 2015, "2015-12-01"))
        self.assertEqual(text, 'some ⟨"Perschling", 108, 2015, ⟨2015, 12, 1⟩⟩')
        self.assertEqual(gf.lean_gw_umbenennung(None), "none")

    def test_nicht_geraten(self) -> None:
        kaputt = ("Nirgendwo", "LGBl. 1210/99-0", "1980-01-01", "Kundmachung etwas anderes", None, ["Ein Satz, den kein Muster trifft."])
        (k,), offen = gw_lesen(kaputt)
        self.assertEqual((k.gemeinde, k.bezeichnung, k.wappen_akt, k.bescheid, k.beschreibung, k.farben, k.wappen_eingang), ("Nirgendwo", None, None, None, None, None, None))
        self.assertTrue(any("Wortlaut hat 1 Absätze" in o for o in offen), offen)
        self.assertTrue(any("Gemeinde im Wortlaut nicht gelesen" in o for o in offen), offen)
        self.assertTrue(any("Art des Wappenakts" in o for o in offen), offen)

    def test_fundstelle_unbekannt(self) -> None:
        (k,), offen = gw_lesen(("Nirgendwo", "LGBl. Sonderform", "1980-01-01", "x", None, GW_EICHGRABEN[5]))
        self.assertIsNone(k.fundstelle)
        self.assertTrue(any("Fundstelle nicht gelesen" in o for o in offen), offen)

    def test_gemeindestatus(self) -> None:
        with mock.patch.object(gf, "gw_gemeinde_status", lambda o, ort, g: {"Eichgraben": "heute", "Neudorf": "frueher"}.get(g, "unbekannt")):
            (a,), _ = gw_lesen(GW_EICHGRABEN, orte=object())
        self.assertEqual(a.gemeinde_status, "heute")
        (a,), _ = gw_lesen(GW_EICHGRABEN)
        self.assertEqual(a.gemeinde_status, "unbekannt", "ohne Gemeindeliste nie geraten")

    def test_ort_und_zahl(self) -> None:
        self.assertEqual(gf.gw_titel_teile("Wappen Gemeindefarben Eichgraben"), ("Wappen Gemeindefarben ", "Eichgraben"))
        self.assertEqual(gf.gw_titel_teile("Wappen Mistelbach"), ("Wappen ", "Mistelbach"))
        self.assertEqual(gf.gw_titel_teile("Gemeindefarben Neustadtl an der Donau"), ("Gemeindefarben ", "Neustadtl an der Donau"))
        self.assertEqual(gf.gw_titel_teile("gebessertes Gemeindewappen Glinzendorf"), ("gebessertes Gemeindewappen ", "Glinzendorf"))
        self.assertEqual(gf.gw_titel_teile("Anderer Titel"), ("", "Anderer Titel"))
        self.assertEqual(gf.gw_zahl(""), 0)
        self.assertEqual(gf.gw_zahl("a"), ord("a") + 1)
        self.assertEqual(gf.gw_zahl("ab"), (ord("a") + 1) * 1114112 + ord("b") + 1)
        self.assertNotEqual(gf.gw_zahl("ab"), gf.gw_zahl("ba"))

    def test_lean_ausgabe(self) -> None:
        q = GwQuelle(GW_EICHGRABEN, GW_RAASDORF, lgbl=GW_LGBL_RAASDORF, lgblno=GW_LGBLNO)
        eintraege = [gf.Eintrag("20000000", "x", "Niederösterreich"), gf.Eintrag("20000001", "x", "Niederösterreich")]
        with mock.patch.object(gf, "eintraege", lambda gid, root=gf.ROOT: eintraege):
            text = gf.gemeindewappen_lean(q, [])
        self.assertIn("import AustrianLawLean.Gruppen.Gemeindewappen", text)
        self.assertIn("def daten : List Kundmachung := [", text)
        self.assertIn('titel := "Wappen Gemeindefarben Eichgraben", titelVor := "Wappen Gemeindefarben ", ort := "Eichgraben", ortNr := ', text)
        self.assertIn("fundstelle := some (.lose 1210 1 0), titelTag := some ⟨1972, 2, 22⟩, bescheid := some ⟨1972, 2, 22⟩, organ := true,", text)
        self.assertIn("fundstelle := some (.nummer 56 2017), titelTag := none, bescheid := some ⟨2017, 7, 31⟩, organ := true,", text)
        self.assertIn('kundmachung := some ⟨2017, 8, 17⟩, kundmachungBeleg := some "RIS (LgblAuth)", stueck := none, inkraft := some ⟨2017, 8, 18⟩,', text)
        self.assertIn('kundmachung := some ⟨1972, 9, 15⟩, kundmachungBeleg := some "RIS (LgblNO)", stueck := some "63", inkraft := some ⟨1972, 9, 16⟩,', text)
        self.assertIn("wappenEingang := some ⟨some .noe1965, some 1, false⟩", text)
        self.assertIn("farbenEingang := some ⟨none, some 4, false⟩", text)
        self.assertIn('farben := some "Gelb-Grün"', text)
        self.assertNotIn("“", text.split("def daten")[1])
        self.assertIn('bezirk := some "St. Pölten"', text, "der Punkt der Abkürzung beendet den Bezirk nicht")
        self.assertLess(text.index("Eichgraben"), text.index("Raasdorf"), "nach dem Tag des Bescheids geordnet")

    def test_registriert(self) -> None:
        self.assertEqual(gf.GRUPPEN["gemeindewappen-noe"][0], "AustrianLawLean/Gruppen/GemeindewappenDaten.lean")


# --- Straßenverlauf (Gruppe `strassenverlauf`): echte Texte (RIS, Bundesrecht und Landesrecht konsolidiert, BGBl-Stück; CC BY 4.0, abgerufen am 18. 12. 2026) ----

SV_B81_KOPF = ("Bestimmung des Straßenverlaufes der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz BGBl. Nr. 168/1987 V § 0 01.05.1987 96/01 "
               "Bundesstraßengesetz 1971 Verordnung des Bundesministers für wirtschaftliche Angelegenheiten vom 7. April 1987 betreffend die Bestimmung des Straßenverlaufes "
               "der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz StF: BGBl. Nr. 168/1987 Auf Grund des § 4 Abs. 1 des Bundesstraßengesetzes 1971, "
               "BGBl. Nr. 286, in der Fassung des Bundesgesetzes BGBl. Nr. 63/1983 wird verordnet: BGBl. Nr. 286/1971 15.04.2026 10011651 NOR11011916 N9198713887T")
SV_B81_ART1 = ("Bestimmung des Straßenverlaufes der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz BGBl. Nr. 168/1987 V Art. 1 01.05.1987 96/01 "
               "Bundesstraßengesetz 1971 Der Straßenverlauf eines Abschnittes der B 81 Bleiburger Straße wird im Bereich der Gemeinden Eberndorf und Globasnitz wie folgt bestimmt: "
               "Die neu herzustellende Straßentrasse beginnt bei km 5,2 (neu), verläuft sodann südlich der bestehenden Straße in gestreckterer Linienführung und bindet bei km 5,7 (neu) "
               "wieder in den Bestand ein. Im einzelnen ist der Verlauf der neu herzustellenden Straßentrasse aus den beim Bundesministerium für wirtschaftliche Angelegenheiten, "
               "beim Amt der Kärntner Landesregierung sowie bei den Gemeinden Eberndorf und Globasnitz aufliegenden Planunterlagen im Maßstab 1 : 1 000 zu ersehen. "
               "§ 15 Bundesstraßengesetz 1971 findet auf den vorangeführten Straßenabschnitt Anwendung. Die Grenzen des Bundesstraßenbaugebietes sind den aufliegenden "
               "Planunterlagen zu entnehmen. Gleichzeitig mit dieser Verordnung wird die Verordnung vom 5. Dezember 1978, BGBl. Nr. 643, von Plan-km 4,95 bis km 8,90 (alt) "
               "aufgehoben. BGBl. Nr. 643/1978 15.04.2026 10011651 NOR12150756 N9198710075X")
SV_B81_STUECK = ("P . b . b . Erscheinungsort Wien, Verlagspostamt 1030 Wien\n\n1365\n\nJahrgang 1987\n\nAusgegeben am 30. April 1987\n\n67. Stück\n\n166. Verordnung:\n\n"
                 "Ergänzung der Verordnung über die Ermächtigung von Grenzkontrollstellen\n167. Verordnung: Bestimmung des Straßenverlaufes der B 35 Kremser Straße "
                 "168. Verordnung: Bestimmung des Straßenverlaufes der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz "
                 "169. Verordnung: Änderung der Verordnung über den Befähigungsnachweis")
SV_STUECK_1996 = ("P. b. b. Erscheinungsort Wien, Verlagspostamt 1030 Wien\n4303\n\nBUNDESGESETZBLATT\nFÜR DIE REPUBLIK ÖSTERREICH\nJahrgang 1996\n\nAusgegeben am 8. November 1996\n\n"
                  "196. Stück\n\n&!$\x1e\x10\x10 Verordnung: Änderung der Schiedskommissionsverordnung\n&!%\x1e\x10\x10 Verordnung: Mautstreckenverordnung\n"
                  "&!&\x1e\x10\x10 Verordnung: Bestimmung des Straßenverlaufes der A 14 Rheintal Autobahn – Anschlußstelle „Bludenz – Montafon, Spur 100“ im Bereich der Gemeinde Bludenz")
SV_A23_KOPF = ("Bestimmung des Straßenverlaufes der A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien BGBl. II Nr. 366/2005 V § 0 08.11.2005 96/01 Bundesstraßengesetz 1971 "
               "Verordnung des Bundesministers für Verkehr, Innovation und Technologie betreffend die Bestimmung des Straßenverlaufes der A 25 Welser Autobahn – Anschlussstelle "
               "„Weißkirchen (Vollausbau)“ im Bereich der Gemeinde Weißkirchen an der Traun StF: BGBl. II Nr. 366/2005 Aufgrund des § 4 Abs. 1 des Bundesstraßengesetzes 1971 "
               "(BStG 1971), BGBl. Nr. 286/1971, in der Fassung des Bundesgesetzes BGBl. I Nr. 95/2004 und des dritten Abschnittes des Umweltverträglichkeitsprüfungsgesetzes "
               "(UVP-G 2000), BGBl. Nr. 697/1993, in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2002 und der Kundmachung BGBl. I Nr. 84/2004, wird verordnet: "
               "27.02.2026 20004415 NOR30004809")
SV_A23_LANGTITEL = ("Verordnung des Bundesministers für Verkehr, Innovation und Technologie betreffend die Bestimmung des Straßenverlaufes der A 25 Welser Autobahn – Anschlussstelle "
                    "„Weißkirchen (Vollausbau)“ im Bereich der Gemeinde Weißkirchen an der Traun<br/>StF: BGBl. II Nr. 366/2005")
SV_A23_ART1 = ("Bestimmung des Straßenverlaufes der A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien BGBl. II Nr. 366/2005 V Art. 1 08.11.2005 96/01 Bundesstraßengesetz 1971 "
               "Die Anschlussstelle „Weißkirchen (Vollausbau)“ der A 25 Welser Autobahn im Bereich der Gemeinde Weißkirchen an der Traun wird wie folgt bestimmt: Die neu herzustellenden "
               "Zu- und Abfahrtsrampen zur Erweiterung der bestehenden Halbanschlussstelle zu einer Vollanschlussstelle liegen zwischen AB-km 8,45 und AB-km 9,20 der A 25 Welser Autobahn "
               "und stellen über ihre Rampen die Verbindung zur oberösterreichischen Landesstraße L 534 (Marchtrenker Straße) her. Der vorgenannte Verordnungsplan liegt beim "
               "Bundesministerium für Verkehr, Innovation und Technologie, beim Amt der Oberösterreichischen Landesregierung sowie bei der Gemeinde Weißkirchen an der Traun "
               "zur öffentlichen Einsicht auf. Die Grenzen des Bundesstraßenbaugebietes sind dem aufliegenden Verordnungsplan zu entnehmen. Zufahrtsrampe 27.02.2026 20004415 NOR40070913")
SV_KT_A23 = "Bestimmung des Straßenverlaufes der A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien "
SV_KT_B81 = "Bestimmung des Straßenverlaufes der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz"
SV_BGLD_LANGTITEL = ["Verordnung der Burgenländischen Landesregierung vom 17. Mai 2022, mit welcher der Verlauf der L 274 Zufahrt Krankenhaus Oberwart bestimmt wird", "StF: LGBl. Nr. 37/2022"]
SV_BGLD_PRAEAMBEL = ["Auf Grund des § 4 Abs. 5 und 6 des Burgenländischen Straßengesetzes 2005, LGBl. Nr. 79/2005, in der Fassung des Gesetzes LGBl. Nr. 80/2018, wird verordnet:"]
SV_BGLD_P1 = ["§ 1", "Der Straßenverlauf der L 274 Zufahrt Krankenhaus Oberwart wird wie folgt bestimmt: Die L 274 beginnt auf der B 63a Umfahrung Oberwart bei km 2,913 beim Kreisverkehr, "
              "verläuft bis zur Feldgasse und endet nach 0,721 km bei der Inform-Straße vor dem neuen Krankenhaus Oberwart."]
SV_BGLD_P2 = ["§ 2", "(1) Im Einzelnen ist der Verlauf der neuen Straßenachse aus der Anlage 1 (Trassenverordnungsplan) zu ersehen. Die Festlegung der Straßenachse erfolgt auf Grundlage des Projektes Nr. 2334."]


class SvQuelle(FakeQuelle):
    """Wie `FakeQuelle`, mit den Blöcken (Landesrecht) und den Tagen der Kundmachung."""

    def __init__(self, docs, texte, bloecke=None, lgbl=None, bgbl=None, stuecke=None) -> None:
        super().__init__(docs, texte, bgbl)
        self._bloecke, self._lgbl, self._stuecke = bloecke or {}, lgbl or {}, stuecke or {}

    def bloecke(self, nor: str, url: str) -> dict[str, list[str]]:
        return self._bloecke[nor]

    def lgbl_kundmachung(self, land: str, nr: int, jahr: int) -> list[list[str]]:
        return self._lgbl.get((land, nr, jahr), [])


def sv_bund(gnr, organ, inkraft, kurztitel, kopf, art1, langtitel, bgbl=None, stuecke=None, nor0="NOR1", nor1="NOR2") -> SvQuelle:
    d0 = fake_doc(nor0, "§ 0", organ, inkraft, kurztitel, langtitel, gnr)
    d1 = fake_doc(nor1, "Art. 1", organ, inkraft, kurztitel, "", gnr)
    return SvQuelle({gnr: [d0, d1]}, {nor0: kopf, nor1: art1}, bgbl=bgbl, stuecke=stuecke)


# Echte Texte (RIS, Bundesrecht konsolidiert, CC BY 4.0, abgerufen am 18. 12. 2026): Anlage 1 und 2 des Bundesstraßengesetzes 1971 (Fassung `NOR40188940` und `NOR40188941`)
SV_ANL1 = 'Bundesstraßengesetz 1971 BGBl. Nr. 286/1971 zuletzt geändert durch BGBl. I Nr. 5/2017 BG Anl. 1 14.01.2017 BStG 1971 96/01 Bundesstraßengesetz 1971 Verzeichnis 1 Bundesstraßen A (Bundesautobahnen) Nr. Bezeichnung Beschreibung der Strecke A 1 West Autobahn Wien/Auhof (B 1) – Knoten Steinhäusl (A 21) – Knoten St. Pölten (S 33, S 34) – Knoten Linz (A 7) – Knoten Haid (A 25) – Knoten Voralpenkreuz (A 8/A 9) – Knoten Salzburg (A 10) – Staatsgrenze am Walserberg A 2 Süd Autobahn Knoten Wien/Inzersdorf (A 23/B 17) Knoten Wiener Neustadt (S 4) – Knoten Seebenstein (S 6) – Wechsel – Knoten bei Riegersdorf (S 7) – Knoten Graz/Ost – Knoten Graz/West (A 9) – Pack – Knoten Klagenfurt/Nord (S 37) – Knoten Villach (A 10/A 11) – Staatsgrenze bei Arnoldstein, einschließlich Knoten Graz/Ost – Graz/Liebenau (Sternäckerweg) A 3 Südost Autobahn Knoten Guntramsdorf (A 2) – Knoten Eisenstadt (S 31) – Wulkaprodersdorf – Staatsgrenze bei Klingenbach A 4 Ost Autobahn Wien/Stadionbrücke (B 221/B 227) – Knoten Prater (A 23) – Knoten Wien/Simmering (A 22) - Knoten Schwechat (S 1) – Knoten Bruckneudorf (A 6) – Staatsgrenze bei Nickelsdorf A 5 Nord/Weinviertel Autobahn Knoten Eibesbrunn (S 1) – Wolkersdorf – Staatsgrenze bei Drasenhofen A 6 Nordost Autobahn Knoten Bruckneudorf (A 4) – Staatsgrenze bei Kittsee A 7 Mühlkreis Autobahn Knoten Linz (A 1) – Knoten Linz/Hummelhof (A 26) – Unterweitersdorf (S 10) A 8 Innkreis Autobahn Knoten Voralpenkreuz (A 1/A 9) – Knoten Wels (A 25) – Staatsgrenze bei Suben A 9 Pyhrn Autobahn Knoten Voralpenkreuz (A 1/A 8) – Bosrucktunnel – Knoten St. Michael (S 6/S 36) – Knoten Graz/West (A 2) – Staatsgrenze bei Spielfeld A 10 Tauern Autobahn Knoten Salzburg (A 1) – Knoten Pongau – Katschbergtunnel – Knoten Spittal/Millstätter See – Knoten Villach (A 2/A 11), einschließlich Knoten Pongau – Bischofshofen (B 164/B 311) sowie einschließlich Lieserhofen (B 98) – Knoten Spittal/Millstätter See – Lendorf (B 100) A 11 Karawanken Autobahn Knoten Villach (A 2/A 10) – Staatsgrenze im Karawankentunnel A 12 Inntal Autobahn Staatsgrenze bei Kufstein – Knoten Innsbruck/Amras (A 13) – Knoten Innsbruck/West (A 13) – Knoten Oberinntal – Zams (S 16), einschließlich Knoten Oberinntal – Landecker Tunnel – Fließ (B 180) sowie einschließlich Knoten bei Haiming – Tschirganttunnel – Nassereith (B 179/B 189) A 13 Brenner Autobahn Knoten Innsbruck/Amras (A 12) – Knoten Innsbruck – Staatsgrenze am Brennerpaß, einschließlich Knoten Innsbruck/West (A 12) – Knoten Innsbruck A 14 Rheintal/Walgau Autobahn Staatsgrenze bei Hörbranz – Pfändertunnel – Knoten Bregenz – Knoten bei Dornbirn (S 18) – Bludenz/Ost (S 16), einschließlich Knoten Bregenz – Bregenz (L 202) A 21 Wiener Außenring Autobahn Knoten Steinhäusl (A 1) – Knoten Vösendorf (A 2/S 1) A 22 Donauufer Autobahn Knoten Wien/Simmering (A 4) –Knoten Kaisermühlen (A 23) – Knoten Nordbrücke – Knoten Korneuburg/West (S 1) – Knoten Stockerau/West (S 3, S 5), einschließlich Anschluss Nordbrücke (B 14/B 227) – Nordbrücke – Knoten Nordbrücke – Lundenburger Gasse/Ignaz-Köck-Straße A 23 Autobahn Südosttangente Wien Wien/Altmannsdorf (B 224) – Knoten Inzersdorf (A 2) – Knoten Prater (A 4) – Knoten Kaisermühlen (A 22) – Hirschstetten (S 2) A 25 Welser Autobahn Knoten Haid (A 1) – Knoten Wels (A 8) A 26 Linzer Autobahn Knoten Linz/Hummelhof (A 7) – Linz/Urfahr (B 127) 28.09.2021 10011428 NOR40188940'
SV_ANL2 = 'Bundesstraßengesetz 1971 BGBl. Nr. 286/1971 zuletzt geändert durch BGBl. I Nr. 5/2017 BG Anl. 2 14.01.2017 BStG 1971 96/01 Bundesstraßengesetz 1971 Verzeichnis 2 Bundesstraßen S (Bundesschnellstraßen) Nr. Bezeichnung Beschreibung der Strecke S 1 Wiener Außenring Schnellstraße Knoten Vösendorf (A 2, A 21) – Knoten Rustenfeld (Einschließlichstrecke) – Knoten Schwechat (A 4) – Knoten bei Raasdorf (Einschließlichstrecke) – Knoten bei Raasdorf (S 8) – Knoten Wien/Süßenbrunn (S 2) – Knoten Eibesbrunn (A 5) – Knoten Korneuburg/West (A 22), einschließlich Knoten Rustenfeld – Leopoldsdorf (B 16) sowie einschließlich Knoten bei Raasdorf – Wien/Donaustadt (Am Heidjöchl, Höhe Johann-Kutschera-Gasse) S 2 Wiener Nordrand Schnellstraße Knoten Wien/Hirschstetten (A 23) – Knoten Wien/Süßenbrunn (S 1) - Deutsch Wagram (S 1) (Anmerkung 1) S 3 Weinviertler Schnellstraße Knoten Stockerau/West (A 22, S 5) – Hollabrunn – Staatsgrenze bei Kleinhaugsdorf S 4 Mattersburger Schnellstraße Mattersburg (B 50) – Knoten Mattersburg (S 31) – Knoten Wiener Neustadt (A 2, B 17) S 5 Stockerauer Schnellstraße Knoten Stockerau/West (A 22, S 3) – Knoten Jettsdorf (S 33) – Krems (B 3/B 37) S 6 Semmering Schnellstraße Seebenstein (B 54) – Knoten Seebenstein (A 2) – Semmeringtunnel – Knoten Bruck/Mur (S 35) – Knoten St. Michael (A 9/ S 36) S 7 Fürstenfelder Schnellstraße Knoten bei Riegersdorf (A 2) – Fürstenfeld – Staatsgrenze bei Heiligenkreuz S 8 Marchfeld Schnellstraße Knoten bei Raasdorf (S 1) – Staatsgrenze bei Marchegg S 10 Mühlviertler Schnellstraße Unterweitersdorf (A 7) – Freistadt – Staatsgrenze bei Wullowitz S 16 Arlberg Schnellstraße Zams (A 12) – Arlbergtunnel – Bludenz/Ost (A 14) S 18 Bodensee Schnellstraße Knoten bei Dornbirn (A 14) – Staatsgrenze bei Höchst S 31 Burgenland Schnellstraße Eisenstadt/Ost (B 50) – Knoten Eisenstadt (A 3) – Knoten Mattersburg (S 4) – Steinberg-Dörfl (B 50) S 33 Kremser Schnellstraße Knoten St. Pölten (A 1, S 34) – Traismauer – Donaubrücke Traismauer – Knoten Jettsdorf (S 5), einschließlich Traismauer – Krems/Süd (B 33/B 37) (Anmerkung 2) S 34 Traisental Schnellstraße St. Pölten/Hafing (B 1) – Knoten St. Pölten/West (A 1) – Wilhelmsburg/Nord (B 20) S 35 Brucker Schnellstraße Knoten Bruck/Mur (S 6) – Knoten Peggau-Deutschfeistritz (A 9) S 36 Murtal Schnellstraße Knoten St. Michael (A 9/S 6) – Judenburg – Scheifling (S 37) S 37 Klagenfurter Schnellstraße Scheifling (S 36) – Friesach – Knoten Klagenfurt/Nord (A 2) Anmerkung 1: Der zur Wagramer Straße führende Straßenzug wird ab dem Absprung der Umfahrung Süßenbrunn mit Verkehrsübergabe der Umfahrung Süßenbrunn als Bundesstraße aufgelassen. Anmerkung 2: Der Straßenzug Traismauer - Krems/Süd (B 33, B 37) wird mit Verkehrsübergabe der Donaubrücke Traismauer als Bundesstraße aufgelassen. 28.09.2021 10011428 NOR40188941'


class TestStrassenverlauf(unittest.TestCase):
    def test_art_organ_strassen(self) -> None:
        self.assertEqual(gf.sv_art("Bestimmung des Straßenverlaufes der A 2 Süd Autobahn"), "bestimmung")
        self.assertEqual(gf.sv_art("Bestimmungen des Straßenverlaufes der B 67a Grazer Ring Straße"), "bestimmung")
        self.assertEqual(gf.sv_art("Änderung des Straßenverlaufes der B 50"), "aenderung")
        self.assertEqual(gf.sv_art("Teilweise Aufhebung der Verordnung betreffend die Bestimmung des Straßenverlaufes der B 144"), "teilweiseAufhebung")
        self.assertEqual(gf.sv_art("Aufhebung der Verordnungen betreffend die Bestimmung des Straßenverlaufes der A 15"), "aufhebung")
        self.assertEqual(gf.sv_art("Straßenverlauf der A 14 Rheintal Autobahn in Vorarlberg"), "verlauf")
        self.assertEqual(gf.sv_organ("Verordnung des Bundesministers für wirtschaftliche Angelegenheiten vom 7. April 1987 betreffend die Bestimmung"), ("bund", "wirtschaftliche Angelegenheiten"))
        self.assertEqual(gf.sv_organ("Verordnung der Bundesministerin für Verkehr, Innovation und Technologie betreffend die Bestimmung"), ("bund", "Verkehr, Innovation und Technologie"))
        self.assertEqual(gf.sv_organ("Verordnung des Bundesministers für Verkehr, Innovation und Technologie, mit der die Verordnung betreffend die Bestimmung"), ("bund", "Verkehr, Innovation und Technologie"))
        self.assertEqual(gf.sv_organ("Verordnung der Landesregierung vom 9. Dezember 2009 betreffend"), ("land", "Burgenland"))
        self.assertEqual(gf.sv_organ(SV_BGLD_LANGTITEL[0]), ("land", "Burgenland"))
        self.assertIsNone(gf.sv_organ("Kundmachung des Bundesministers für Verkehr"))
        self.assertEqual(gf.sv_strassen(SV_KT_A23), [("A", 23, "")])
        self.assertEqual(gf.sv_strassen("A 2 Süd Autobahn – Anschlußstelle Wolfsberg/Nord und der B 70 b Packer Straße"), [("A", 2, ""), ("B", 70, "b")])    # ‚B 70 b‘ mit Leerzeichen
        self.assertEqual(gf.sv_strassen("der B 67a Grazer Ring Straße und der S 35 Brucker Schnellstraße"), [("B", 67, "a"), ("S", 35, "")])
        self.assertEqual(gf.sv_strassen("Bundesstraßen in Wien"), [])
        self.assertEqual(gf.sv_strassen("Abs. 1 des Bundesstraßengesetzes"), [])

    def test_eingang(self) -> None:
        g = gf.sv_grundlage("Auf Grund des § 4 Abs. 1 des Bundesstraßengesetzes 1971, BGBl. Nr. 286, in der Fassung des Bundesgesetzes BGBl. Nr. 63/1983 wird verordnet")
        self.assertEqual(g, gf.SvGrundlage("bstg1971", [("4", [1])], ("", 63, 1983), False))
        g = gf.sv_grundlage(gf.SV_EINGANG.search(SV_A23_KOPF).group(0))
        self.assertEqual(g, gf.SvGrundlage("bstg1971", [("4", [1])], ("I", 95, 2004), True))
        g = gf.sv_grundlage("Auf Grund des § 1 Abs. 1 des Bundesstraßengesetzes 1971, BGBl. Nr. 286, zuletzt geändert durch BGBl. I Nr. 142/2000, wird verordnet")
        self.assertEqual(g, gf.SvGrundlage("bstg1971", [("1", [1])], ("I", 142, 2000), False))
        g = gf.sv_grundlage("Auf Grund des § 4 Abs. 8 und 2 des Bundesstraßengesetzes 1971, BGBl. Nr. 286, zuletzt geändert durch das Bundesgesetz BGBl. II Nr. 142/2000, wird verordnet")
        self.assertEqual(g.absaetze, [("4", [8, 2])])
        g = gf.sv_grundlage(gf.SV_EINGANG.search(SV_BGLD_PRAEAMBEL[0] + " ").group(0))
        self.assertEqual(g, gf.SvGrundlage("bgldStrG2005", [("4", [5, 6])], ("LGBl", 80, 2018), False))
        self.assertIsNone(gf.sv_grundlage("Auf Grund des § 4 der Straßenordnung wird verordnet"))

    def test_aufhebung(self) -> None:
        a, unklar = gf.sv_aufhebungen([gf.sv_koerper(SV_B81_ART1, "Art. 1")])
        self.assertEqual(a, [gf.SvAufhebung(("", 643, 1978), "1978-12-05", True)])      # ‚von Plan-km … bis km …‘: teilweise
        self.assertEqual(unklar, [])
        a, unklar = gf.sv_aufhebungen(["Die Verordnung vom 14. April 1975, BGBl. Nr. 227, wird aufgehoben. Die Verordnung BGBl. Nr. 227/1975 wird aufgehoben."])
        self.assertEqual(a, [gf.SvAufhebung(("", 227, 1975), "1975-04-14", False)])      # derselbe Verweis zweimal: einmal, mit dem Tag
        a, unklar = gf.sv_aufhebungen(["Die Verordnung wird aufgehoben."])
        self.assertEqual((a, len(unklar)), ([], 1))                                   # keine Fundstelle: nicht geraten

    def test_koerper_und_km(self) -> None:
        b = gf.sv_koerper(SV_B81_ART1, "Art. 1")
        self.assertTrue(b.startswith("Der Straßenverlauf eines Abschnittes der B 81"))
        self.assertTrue(b.endswith("(alt) aufgehoben."))                              # ohne Fundstellen und Nummern des RIS am Ende
        self.assertIsNone(gf.sv_abschnitt_km(b))                                     # nur Kilometer der aufgehobenen Verordnung und ‚km 5,2 (neu)‘: kein Bereich
        self.assertEqual(gf.sv_abschnitt_km("Die Anschlussstelle liegt zwischen km 14,474 und km 15,2 der A 21."), ("14,474", "15,2"))
        self.assertEqual(gf.sv_abschnitt_km("Von km 1,0 bis km 2,0 ist es so. Dort von km 1,0 bis km 2,0."), ("1,0", "2,0"))    # derselbe Bereich zweimal: einer (‚Von‘ am Satzanfang zählt nicht)
        self.assertEqual(gf.sv_abschnitt_km("Der Abschnitt von km 3,5 bis km 4,5 wird so bestimmt. Die Rampe zwischen AB-km 8,45 und AB-km 9,20."), None)   # zwei Bereiche
        a = gf.sv_koerper(SV_A23_ART1, "Art. 1")
        self.assertNotIn("27.02.2026", a)
        self.assertTrue(a.endswith("Verordnungsplan zu entnehmen."))                  # ‚Zufahrtsrampe‘ und Abrufzeile entfernt
        self.assertIn("‚Weißkirchen (Vollausbau)‘", a)                                 # „…“ im Wortlaut als ‚…‘
        self.assertEqual(gf.sv_abschnitt_km(a), ("8,45", "9,20"))
        # Schlagwörter und Fundstellen, die das RIS nach dem letzten Satz anhängt
        t = "Bestimmung des Straßenverlaufes der A 2 BGBl. Nr. 1/1980 V Art. 1 01.01.1980 96/01 Bundesstraßengesetz 1971 Die Straße wird so bestimmt. Die Grenzen sind den Planunterlagen zu entnehmen. BGBl. Nr. 583/1981, Zufahrtsstraße 15.04.2026 10011111 NOR12345678 N1"
        self.assertEqual(gf.sv_koerper(t, "Art. 1"), "Die Straße wird so bestimmt. Die Grenzen sind den Planunterlagen zu entnehmen.")

    def test_stueck(self) -> None:
        q = SvQuelle({}, {}, stuecke={(168, 1987, ""): SV_B81_STUECK, (616, 1996, ""): SV_STUECK_1996})
        self.assertEqual(gf.sv_stueck_ausgabe(q, 168, 1987, ""), "1987-04-30")
        self.assertIsNone(gf.sv_stueck_ausgabe(q, 170, 1987, ""))                      # die Nummer steht nicht im Stück
        self.assertEqual(gf.sv_inhaltsnummern(SV_STUECK_1996), {614, 615, 616})
        self.assertEqual(gf.sv_stueck_ausgabe(q, 616, 1996, ""), "1996-11-08")        # Ziffern im Inhaltsverzeichnis verschoben
        self.assertIsNone(gf.sv_stueck_ausgabe(q, 615, 1996, ""))                      # nicht ‚Straßenverlauf‘ in dem Stück? doch, aber die Zeile von 615 ist keine
        self.assertIsNone(gf.sv_stueck_ausgabe(SvQuelle({}, {}), 1, 1990, ""))

    def test_bund_alt(self) -> None:
        q = sv_bund("10011651", "BGBl. Nr. 168/1987", "1987-05-01", SV_KT_B81, SV_B81_KOPF, SV_B81_ART1,
                    "Verordnung des Bundesministers für wirtschaftliche Angelegenheiten vom 7. April 1987 betreffend die Bestimmung des Straßenverlaufes der B 81 Bleiburger Straße "
                    "im Bereich der Gemeinden Eberndorf und Globasnitz<br/>StF: BGBl. Nr. 168/1987<br/>", stuecke={(168, 1987, ""): SV_B81_STUECK})
        offen: list[str] = []
        v = gf.sv(q, gf.Eintrag("10011651", "x"), offen)
        self.assertEqual((v.fund, v.art, v.erlassen, v.ausgabe, v.ausgabe_beleg, v.inkraft), (("", 168, 1987), "bestimmung", "1987-04-07", "1987-04-30", "bgblPdf", "1987-05-01"))
        self.assertEqual((v.organ, v.strassen, v.strassen_langtitel, v.laender), (("bund", "wirtschaftliche Angelegenheiten"), [("B", 81, "")], [("B", 81, "")], ["Kärnten"]))
        self.assertEqual(v.grundlage, gf.SvGrundlage("bstg1971", [("4", [1])], ("", 63, 1983), False))
        self.assertEqual(v.ersetzt, [gf.SvAufhebung(("", 643, 1978), "1978-12-05", True)])
        self.assertEqual((v.nor, v.nors, v.abschnitt_km, v.geaendert_durch, v.aufgehoben_durch), ("NOR1", ["NOR2"], None, None, None))
        self.assertEqual(offen, [])

    def test_verzeichnis_echter_text(self) -> None:
        """Die Verzeichnisse 1 und 2 des Bundesstraßengesetzes 1971 am Stichtag: 19 Autobahnen (auch A 23 ‚Südosttangente Wien Autobahn‘, A 21 ‚Wiener Außenring Autobahn‘) und 17 Schnellstraßen; Querverweise in Klammern zählen nicht."""
        def doc(nor: str, bez: str) -> dict:
            return fake_doc(nor, bez, "BGBl. I Nr. 5/2017", "2017-01-14", "BStG 1971", "", gf.SV_BSTG)
        q = FakeQuelle({gf.SV_BSTG: [doc("NOR40188940", "Anl. 1"), doc("NOR40188941", "Anl. 2")]}, {"NOR40188940": SV_ANL1, "NOR40188941": SV_ANL2})
        offen: list[str] = []
        v = gf.sv_verzeichnis(q, offen)
        self.assertEqual(offen, [])
        self.assertEqual(len([x for x in v if x[0] == "A"]), 19)
        self.assertEqual(len([x for x in v if x[0] == "S"]), 17)
        self.assertIn(("A", 23), v)
        self.assertIn(("A", 21), v)
        self.assertNotIn(("A", 15), v)                  # die A 15 ist im Verzeichnis nicht mehr
        self.assertEqual(gf.SV_VERZEICHNIS_ROW.search("A 23 Südosttangente Wien Autobahn Knoten").group("n"), "23")     # Wortgruppe vor ‚Autobahn‘ darf fehlen
        self.assertIsNone(gf.SV_VERZEICHNIS_ROW.search("Knoten Wien/Inzersdorf (A 23/B 17) Knoten"))                  # Querverweis

    def test_widerspruch_kurztitel_langtitel(self) -> None:
        w = gf.sv_titel_widerspruch
        # BGBl. Nr. 395/1990: Kurztitel A 22 … Korneuburg West/Leobendorf, Langtitel und Wortlaut A 21 … Alland
        h = w([("A", 22, ""), ("B", 208, "")], [("A", 21, "")], ["Korneuburg", "Leobendorf"], ["Alland"], "im Bereich der Marktgemeinde Alland")
        self.assertIn("Der Kurztitel des RIS nennt A 22, B 208, der Langtitel A 21", h)
        # BGBl. II Nr. 366/2005: Kurztitel A 23 (Stadt Wien), Langtitel und Wortlaut A 25 (Weißkirchen an der Traun)
        h = w([("A", 23, "")], [("A", 25, "")], ["Wien"], ["Weißkirchen an der Traun"], "Gemeinde Weißkirchen an der Traun")
        self.assertIn("A 23, der Langtitel A 25", h)
        # BGBl. Nr. 546/1994: die Straße stimmt, aber die Gemeinden (Loosdorf, Hürm gegen Melk) nicht
        h = w([("A", 1, "")], [("A", 1, "")], ["Loosdorf", "Hürm"], ["Melk"], "im Bereich der Stadtgemeinde Melk")
        self.assertIn("Gemeinden Loosdorf, Hürm, Langtitel und Wortlaut Melk", h)
        # Schreibfehler im Kurztitel (‚Keniaten‘ statt ‚Kematen‘) ist kein Widerspruch: der Name des Kurztitels bleibt, die Seite zeigt den Fehler
        self.assertIsNone(w([("A", 12, "")], [("A", 12, "")], ["Keniaten in Tirol"], ["Kematen in Tirol"], "im Bereich der Gemeinde Kematen in Tirol"))
        self.assertIsNone(w([("A", 1, "")], [("A", 1, "")], ["Melk"], ["Melk"], "Melk"))             # nichts widerspricht
        self.assertIsNone(w([("A", 1, "")], [], ["Melk"], [], ""))                                    # kein Langtitel gelesen: nicht geraten

    def test_laender_aus_den_aemtern(self) -> None:
        """BGBl. II Nr. 446/2004 (A 6 Spange A 4 – Kittsee): ‚bei den Ämtern der Niederösterreichischen und der Burgenländischen Landesregierung‘ nennt die Länder."""
        m = gf.SV_LAND_AEMTER.search("Die Pläne liegen bei den Ämtern der Niederösterreichischen und der Burgenländischen Landesregierung und in den Gemeinden Bruckneudorf auf.")
        self.assertEqual(re.findall("|".join(gf.SV_LAENDER), m.group("l")), ["Niederösterreichischen", "Burgenländischen"])
        m = gf.SV_LAND_AEMTER.search("bei den Ämtern der Salzburger und Kärntner Landesregierung sowie bei den Gemeinden")
        self.assertEqual(re.findall("|".join(gf.SV_LAENDER), m.group("l")), ["Salzburger", "Kärntner"])

    def test_titel_aus_langtitel(self) -> None:
        """Nennt der Kurztitel im RIS keinen Straßenverlauf (BGBl. II Nr. 446/2004: ein anderes Gesetz), kommt der Titel aus dem Langtitel."""
        m = gf.SV_TITEL_AUS_LANGTITEL.search("Verordnung des Bundesministers für Verkehr, Innovation und Technologie betreffend die Bestimmung des Straßenverlaufes der A 6 Nordostautobahn – Spange A 4 – Kittsee")
        self.assertEqual(m.group("t"), "Bestimmung des Straßenverlaufes der A 6 Nordostautobahn – Spange A 4 – Kittsee")

    def test_bmg_ressort(self) -> None:
        r = gf.sv_bmg_ressort
        self.assertEqual(r("Anlage zu § 2 ------------- C. BUNDESMINISTERIUM FÜR BAUTEN UND TECHNIK 1. Verwaltung aller Bauten"), "Bauten und Technik")
        self.assertEqual(r("Anlage zu § 2 C. BUNDESMINISTERIUM FÜR WIRTSCHAFTLICHE ANGELEGENHEITEN 1. Angelegenheiten des"), "wirtschaftliche Angelegenheiten")
        self.assertEqual(r("Anl. 2K K. Bundesministerium für Verkehr, Innovation und Technologie 1. Verkehrspolitik."), "Verkehr, Innovation und Technologie")
        self.assertIsNone(r("Anlage zu § 2 Teil ohne Ministerium"))
        self.assertIsNone(r("C. BUNDESMINISTERIUM FÜR UNBEKANNTES 1. Dinge"))                       # Großbuchstaben nur für bekannte Namen

    def test_stammfassung_bei_geaenderter_fassung(self) -> None:
        """LGBl. Nr. 25/2011 (Burgenland): Das RIS führt am Stichtag die geänderte Fassung (ab 11. 11. 2011); die Stammfassung beginnt am Tag nach der Ausgabe (24. 3. 2011)."""
        class Q(FakeQuelle):
            def bestimmungen_am(self, gesetzesnummer, land, datum):
                return self._docs[f"{datum}"]
        stamm = [fake_doc("LBG1", "§ 0", "LGBl.Nr. 25/2011", "2011-03-24", "Straßenverlauf", "", "20001"), fake_doc("LBG2", "§ 1", "LGBl.Nr. 25/2011", "2011-03-24", "Straßenverlauf", "", "20001")]
        q = Q({"2011-03-24": stamm, "2011-03-25": []}, {})
        k0 = {"aenderung": "LGBl. Nr. 61/2011", "inkraft": "2011-11-11"}
        self.assertEqual(gf.sv_stammfassung(q, "20001", "Burgenland", "2011-03-23", k0), stamm)
        self.assertIsNone(gf.sv_stammfassung(q, "20001", "Burgenland", "2011-03-24", k0))              # am Folgetag keine Fassung (Datum 25. 3.): nichts
        self.assertIsNone(gf.sv_stammfassung(q, "20001", "Burgenland", "2011-03-23", {"aenderung": None, "inkraft": "2011-11-11"}))   # nicht geändert: nichts zu tun
        self.assertIsNone(gf.sv_stammfassung(q, "20001", "Burgenland", "2011-03-23", {"aenderung": "x", "inkraft": "2011-03-24"}))    # Beginn ist schon der Folgetag

    def test_bgblg_fassungen(self) -> None:
        """§ 4 BGBlG 1985, § 4 Bundesgesetzblattgesetz 1996, § 11 BGBlG 2004: drei Fassungen, die lückenlos aneinander schließen."""
        n = {("10000816", "4", "1990-01-01"): [{"nor": "NOR12011375", "inkraft": "1985-05-24", "ausser": "1996-12-31"}],
             ("10001415", "4", "2000-01-01"): [{"nor": "NOR12015591", "inkraft": "1997-01-01", "ausser": "2003-12-31"}],
             ("20002988", "11", gf.STICHTAG): [{"nor": "NOR40045914", "inkraft": "2004-01-01", "ausser": None}]}
        offen: list[str] = []
        self.assertEqual(gf.sv_bgblg_fassungen(FakeQuelle({}, {}, normen=n), offen),
                         [("NOR12011375", "1985-05-24", "1996-12-31", None, None), ("NOR12015591", "1997-01-01", "2003-12-31", None, None), ("NOR40045914", "2004-01-01", None, None, None)])
        self.assertEqual(offen, [])
        n[("10001415", "4", "2000-01-01")] = [{"nor": "NOR12015591", "inkraft": "1997-01-02", "ausser": "2003-12-31"}]       # Lücke am 1. 1. 1997
        offen = []
        gf.sv_bgblg_fassungen(FakeQuelle({}, {}, normen=n), offen)
        self.assertTrue(any("nicht lückenlos" in o for o in offen))

    def test_bmg_fassungen(self) -> None:
        """Anlage zu § 2 Bundesministeriengesetz 1986: je Tag der Teil, der den Straßenbau nennt; die Kette schließt, ein zweiter Teil mit Straßenbau bricht sie ab."""
        def teil(nor: str, bez: str, von: str, bis: str | None) -> dict:
            d = fake_doc(nor, bez, "BGBl. Nr. 76/1986", von, "Bundesministeriengesetz 1986", "", gf.SV_BMG)
            if bis:
                d["Data"]["Metadaten"]["Bundesrecht"]["BrKons"]["Ausserkrafttretensdatum"] = bis
            return d
        bauten = "Anlage zu § 2 C. BUNDESMINISTERIUM FÜR BAUTEN UND TECHNIK 1. Verwaltung aller Bauten und Liegenschaften des Bundes einschließlich der Angelegenheiten des staatlichen Hochbaues, des Straßenbaues, des Wasserbaues"
        wirtschaft = "Anlage zu § 2 C. BUNDESMINISTERIUM FÜR WIRTSCHAFTLICHE ANGELEGENHEITEN 1. Angelegenheiten des Wirtschaftsrechts 21. Verwaltung des Straßenbaues, des Wasserbaues"
        andere = "Anlage zu § 2 D. BUNDESMINISTERIUM FÜR JUSTIZ 1. Angelegenheiten der Justiz"
        class Q(FakeQuelle):
            def bestimmungen_am(self, gesetzesnummer, land, datum):
                if datum < "1987-04-01":
                    return [teil("NOR_B", "Anl. 2c", "1986-02-21", "1987-03-31"), teil("NOR_J", "Anl. 2d", "1986-02-21", "1987-03-31")]
                if datum >= "2001-01-01":
                    return [teil("NOR_J2", "Anl. 2d", "1987-04-01", None)]
                return [teil("NOR_W", "Anl. 2c", "1987-04-01", "2000-12-31"), teil("NOR_J2", "Anl. 2d", "1987-04-01", None)]
        q = Q({}, {"NOR_B": bauten, "NOR_W": wirtschaft, "NOR_J": andere, "NOR_J2": andere})
        offen: list[str] = []
        aus = gf.sv_bmg_fassungen(q, offen)
        self.assertEqual(aus[:2], [("NOR_B", "1986-02-21", "1987-03-31", "Bauten und Technik", None), ("NOR_W", "1987-04-01", "2000-12-31", "wirtschaftliche Angelegenheiten", None)])
        self.assertEqual(offen[:1], ["BMG 1986 Anlage zu § 2: am 2001-01-01 nennen 0 Teile den Straßenbau"])      # die Kette endet, wo kein Teil mehr den Straßenbau nennt: gemeldet, nicht geraten
        # liefert das RIS für einen Tag nach dem Ende denselben Teil noch einmal, bricht die Kette ab (keine Endlosschleife)
        class Q2(FakeQuelle):
            def bestimmungen_am(self, gesetzesnummer, land, datum):
                return [teil("NOR_W", "Anl. 2c", "1987-04-01", "2000-12-31")]
        offen = []
        gf.sv_bmg_fassungen(Q2({}, {"NOR_W": wirtschaft}), offen)
        self.assertEqual(offen[0], "BMG 1986 NOR_W: Ende 2000-12-31 liegt nicht nach 2001-01-01")

    def test_bund_widerspruch_titel(self) -> None:
        """BGBl. II Nr. 366/2005: Kurztitel A 23, Langtitel und Wortlaut A 25 (Kandidat für einen Fehler des RIS): beide Straßen werden gelesen, keine wird geraten."""
        q = sv_bund("20004415", "BGBl. II Nr. 366/2005", "2005-11-08", SV_KT_A23, SV_A23_KOPF, SV_A23_ART1, SV_A23_LANGTITEL,
                    bgbl={("366", 2005): {"Ausgabedatum": "2005-11-08"}})
        offen: list[str] = []
        v = gf.sv(q, gf.Eintrag("20004415", "x"), offen)
        self.assertEqual((v.fund, v.ausgabe, v.ausgabe_beleg, v.inkraft, v.erlassen), (("II", 366, 2005), "2005-11-08", "bgblAuth", "2005-11-08", None))
        self.assertEqual((v.strassen, v.strassen_langtitel), ([("A", 23, "")], [("A", 25, "")]))
        self.assertEqual(v.grundlage, gf.SvGrundlage("bstg1971", [("4", [1])], ("I", 95, 2004), True))
        self.assertEqual(v.organ, ("bund", "Verkehr, Innovation und Technologie"))
        self.assertEqual(v.abschnitt_km, ("8,45", "9,20"))
        self.assertEqual(v.laender, ["Oberösterreich"])
        self.assertIn("Der Kurztitel des RIS nennt A 23, der Langtitel A 25", v.titel_hinweis)       # der Widerspruch bleibt sichtbar
        self.assertEqual(offen, [])

    def test_ohne_ausgabetag_und_eingang_ist_offen(self) -> None:
        q = sv_bund("1", "BGBl. II Nr. 366/2005", "2005-11-08", SV_KT_A23, "Titel", "Der Text.", "Verordnung des Bundesministers für Verkehr betreffend die Bestimmung")
        offen: list[str] = []
        v = gf.sv(q, gf.Eintrag("1", "x"), offen)
        self.assertEqual((v.ausgabe, v.grundlage, v.organ), (None, None, ("bund", "Verkehr")))
        self.assertEqual(len(offen), 2)
        self.assertTrue(any("Rechtsgrundlage" in o for o in offen) and any("Kundmachung" in o for o in offen))

    def test_burgenland(self) -> None:
        d0 = ms_doc("LBG1", "§ 0", "LGBl.Nr. 37/2022", "2022-05-28", "Verlauf der L 274 Zufahrt Krankenhaus Oberwart", "20001364")
        d1 = ms_doc("LBG2", "§ 1", "LGBl.Nr. 37/2022", "2022-05-28", "Verlauf der L 274 Zufahrt Krankenhaus Oberwart", "20001364")
        d2 = ms_doc("LBG3", "§ 2", "LGBl.Nr. 37/2022", "2022-05-28", "Verlauf der L 274 Zufahrt Krankenhaus Oberwart", "20001364")
        d3 = ms_doc("LBG4", "Anl. 1", "LGBl.Nr. 37/2022", "2022-05-28", "Verlauf der L 274 Zufahrt Krankenhaus Oberwart", "20001364")
        bl = {"LBG1": {"Langtitel": SV_BGLD_LANGTITEL, "Präambel/Promulgationsklausel": SV_BGLD_PRAEAMBEL}, "LBG2": {"Text": SV_BGLD_P1}, "LBG3": {"Text": SV_BGLD_P2}, "LBG4": {}}
        q = SvQuelle({"Burgenland:20001364": [d0, d1, d2, d3]}, {}, bloecke=bl, lgbl={("Burgenland", 37, 2022): [["LgblAuth", "2022-05-27", "LGBl. Nr. 37/2022"]]})
        offen: list[str] = []
        v = gf.sv(q, gf.Eintrag("20001364", "x", "Burgenland"), offen)
        self.assertEqual((v.fund, v.erlassen, v.ausgabe, v.ausgabe_beleg, v.inkraft, v.organ), (("LGBl", 37, 2022), "2022-05-17", "2022-05-27", "lgbl", "2022-05-28", ("land", "Burgenland")))
        self.assertEqual(v.grundlage, gf.SvGrundlage("bgldStrG2005", [("4", [5, 6])], ("LGBl", 80, 2018), False))
        self.assertEqual((v.strassen, v.strassen_langtitel, v.laender), ([("L", 274, "")], [("L", 274, "")], ["Burgenland"]))
        self.assertEqual(v.nors, ["LBG2", "LBG3"])                                    # die Anlage ist kein Wortlaut
        self.assertTrue(v.verlauf.startswith("Der Straßenverlauf der L 274"))
        self.assertEqual(offen, [])

    def test_lean_ausgabe(self) -> None:
        self.assertEqual(gf.lean_sv_fund(("", 168, 1987)), "Fundstelle.bgbl ⟨BglTeil.alt, 168, 1987⟩")
        self.assertEqual(gf.lean_sv_fund(("II", 366, 2005)), "Fundstelle.bgbl ⟨BglTeil.ii, 366, 2005⟩")
        self.assertEqual(gf.lean_sv_fund(("LGBl", 37, 2022)), "Fundstelle.lgbl 37 2022")
        self.assertEqual(gf.lean_sv_organ(("bund", "Verkehr")), 'some (.bundesminister "Verkehr")')
        self.assertEqual(gf.lean_sv_organ(None), "none")
        self.assertEqual(gf.lean_sv_grundlage(gf.SvGrundlage("bstg1971", [("4", [1]), ("31", [])], ("I", 95, 2004), True)),
                         'some ⟨.bstg1971, [("4", [1]), ("31", [])], some (Fundstelle.bgbl ⟨BglTeil.i, 95, 2004⟩), true⟩')
        self.assertEqual(gf.lean_sv_grundlage(None), "none")
        self.assertEqual(gf.lean_sv_strasse(("B", 70, "b")), '⟨.bundesstrasse, 70, "b"⟩')
        self.assertEqual(gf.lean_sv_aufhebung(gf.SvAufhebung(("", 643, 1978), "1978-12-05", True)), "⟨Fundstelle.bgbl ⟨BglTeil.alt, 643, 1978⟩, some ⟨1978, 12, 5⟩, true⟩")

    def test_fassungen_lueckenlos(self) -> None:
        def f(nor: str, von: str, bis: str | None, org: str, form: str) -> list[dict]:
            return [{"nor": nor, "inkraft": von, "ausser": bis}], (f"Bundesstraßengesetz 1971 § 4 {von} § 4. (1) Vor dem Bau einer neuen Bundesstraße hat der Bundesminister für {org} "
                                                           f"unter Bedachtnahme auf die Bestimmungen der §§ 7 und 7a den Straßenverlauf durch {form} zu bestimmen.")
        folge = [("N1", "1994-01-01", "1997-03-27", "wirtschaftliche Angelegenheiten", "Verordnung"), ("N2", "1997-03-28", None, "Verkehr", "Bescheid")]
        normen, texte = {}, {}
        for tag in gf.SV_FASSUNG_BEGINN:
            gueltig = [x for x in folge if x[1] <= tag and (x[2] is None or tag <= x[2])]
            if gueltig:
                x = gueltig[0]
                doc, text = f(*x)
                normen[(gf.SV_BSTG, "4", tag)], texte[x[0]] = doc, text
        q = FakeQuelle({}, texte, normen=normen)
        offen: list[str] = []
        aus = gf.sv_bstg_fassungen(q, offen)
        self.assertEqual(aus[0], ("N1", "1994-01-01", "1997-03-27", "wirtschaftliche Angelegenheiten", "verordnung"))
        self.assertEqual(aus[1][4], "bescheid")
        self.assertTrue(any("Beginn 1997-03-28 statt 1999-08-20" in o for o in offen))   # der Fake hat nur zwei Fassungen: an den späteren Proben gilt die zweite
        # Am Probetag führt das RIS keine Fassung: wird gemeldet, nichts geraten
        del normen[(gf.SV_BSTG, "4", "1994-01-01")]
        offen = []
        gf.sv_bstg_fassungen(q, offen)
        self.assertTrue(any("am 1994-01-01 nicht genau eine Fassung" in o for o in offen))
        # Lücke zwischen den Fassungen
        normen[(gf.SV_BSTG, "4", "1994-01-01")] = [{"nor": "N1", "inkraft": "1994-01-01", "ausser": "1997-03-20"}]
        offen = []
        gf.sv_bstg_fassungen(q, offen)
        self.assertTrue(any("nicht lückenlos" in o for o in offen))

    def test_gemeinden_aus_dem_wortlaut(self) -> None:
        f = gf.sv_gemeinden_land
        # echte Beispiele: LGBl. Nr. 13/2018 (Mannersdorf an der Rabnitz, Ortsteil in Klammern), mehrere Gemeinden mit „und“ und Komma
        self.assertEqual(f("", ["Die Fortführung beginnt bei der Kreisverkehrsanlage auf der B 61 im Gemeindegebiet von Mannersdorf an der Rabnitz (Ortsteil Rattersdorf) und führt von km 9,881 in östlicher Richtung."]),
                         ["Mannersdorf an der Rabnitz"])
        self.assertEqual(f("im Bereich der Gemeinden Loosdorf, Hürm und Melk wie folgt", []), ["Loosdorf", "Hürm", "Melk"])
        # kein Satzrest im Namen („durch“, „nach“, „mit“ beenden ihn)
        self.assertEqual(f("", ["im Bereich der Gemeinden Oberwart und Oberschützen durch den geänderten Anschluss der neuen Umfahrung an den Kreisverkehr."]),
                         ["Oberwart", "Oberschützen"])
        self.assertEqual(f("", ["Der Straßenverlauf wird im Bereich der Stadtgemeinde Melk wie folgt bestimmt"]), ["Melk"])
        self.assertEqual(f("", ["Die Unterlagen liegen bei der Gemeinde Vösendorf zur Einsicht auf."]), [])


# Echte Texte (RIS, Bundesrecht konsolidiert und Stücke des Bundesgesetzblatts, CC BY 4.0, abgerufen am 18. 12. 2026): Kundmachungen zum ADR
ADR_LANG_120 = ("Kundmachung des Bundesministers für öffentliche Wirtschaft und Verkehr vom 26. Jänner 1990 betreffend den Widerruf der Vereinbarung zwischen dem Minister für Verkehr des Vereinigten Königreiches "
                "und dem Bundesminister für Verkehr der Republik Österreich gemäß Randnummer 2010 des ADR über die Verpackung von Stoffen der Ziffer 3(a) der Klasse 1a<br/>StF: BGBl. Nr. 120/1990")
ADR_KT_120 = "ADR - Verpackung von Stoffen der Z 3(a) der Kl. 1a - Widerruf"
ADR_KOPF_120 = ("ADR - Verpackung von Stoffen der Z 3(a) der Kl. 1a - Widerruf BGBl. Nr. 120/1990 07.03.1990 Kundmachung des Bundesministers für öffentliche Wirtschaft und Verkehr vom 26. Jänner 1990 betreffend "
                "den Widerruf der Vereinbarung zwischen dem Minister für Verkehr des Vereinigten Königreiches und dem Bundesminister für Verkehr der Republik Österreich gemäß Randnummer 2010 des ADR über die "
                "Verpackung von Stoffen der Ziffer 3(a) der Klasse 1a StF: BGBl. Nr. 120/1990 Gemäß § 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1985, BGBl. Nr. 200, wird kundgemacht:")
ADR_ART1_120 = ("ADR - Verpackung von Stoffen der Z 3(a) der Kl. 1a - Widerruf BGBl. Nr. 120/1990 Art. 1 07.03.1990 Die Vereinbarung zwischen dem Minister für Verkehr des Vereinigten Königreiches und dem Bundesminister "
                "für Verkehr der Republik Österreich gemäß Randnummer 2010 des ADR über die Verpackung von Stoffen der Ziffer 3(a) der Klasse 1a *1) wurde mit Schreiben vom 30. November 1989, Zl. DGB 13/3/002, "
                "DGB 13/3/066, seitens des Vereinigten Königreiches widerrufen. Das Bundesministerium für öffentliche Wirtschaft und Verkehr hat den Eingang des Widerrufes am 11. Dezember 1989 bestätigt; die "
                "Vereinbarung ist demgemäß mit diesem Datum außer Kraft getreten. _____________________________________________________________________ *1) Kundgemacht in BGBl. Nr. 489/1977")
ADR_STUECK_120 = ("P . b . b . Erscheinungsort Wien, Verlagspostamt 1030 Wien 1601 BUNDESGESETZBLATT FÜR DIE REPUBLIK ÖSTERREICH Jahrgang 1990 Ausgegeben am 6. März 1990 51. Stück 1 2 0 . Kundmachung: Widerruf der "
                  "Vereinbarung zwischen dem Minister für Verkehr des Vereinigten Königreiches und dem Bundesminister für Verkehr der Republik Österreich gemäß Randnummer 2010 des ADR über die Verpackung "
                  "120. Kundmachung des Bundesministers für öffentliche Wirtschaft und Verkehr vom 26. Jänner 1990 betreffend den Widerruf der Vereinbarung zwischen dem Minister für Verkehr des Vereinigten "
                  "Königreiches und dem Bundesminister für Verkehr der Republik Österreich gemäß Randnummer 2010 des ADR über die Verpackung von Stoffen der Ziffer 3 (a) der Klasse 1 a")
ADR_ART1_OBSOLET = ("ADR - Beförderung von Peressigsäure mit höchstens 40% - Widerruf BGBl. Nr. 262/1993 Art. 1 23.04.1993 Die Vereinbarung zwischen dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik "
                    "Österreich und dem Minister für Verkehr des Vereinigten Königreiches nach Rn. 2010 des ADR über die Beförderung von Peressigsäure mit höchstens 40% Peressigsäure in Kombinationsverpackungen "
                    "(Kunststoff) (BGBl. Nr. 542/1989) ist aufgrund der mit 1. Jänner 1993 in Kraft getretenen Änderungen der Anlage A und B des Europäischen Übereinkommens über die internationale Beförderung "
                    "gefährlicher Güter auf der Straße (ADR) *1) obsolet und nach Herstellung des beiderseitigen Einvernehmens mit diesem Tag widerrufen worden. "
                    "--------------------------------------------------------------------- *1) Kundgemacht in BGBl. Nr. 164/1993")
ADR_ART1_OBSOLET_SCHREIBEN = ("ADR - Vereinbarung gem. Rn. 2010 und 10 602 BGBl. Nr. 232/1996 Art. 1 22.05.1996 Die Vereinbarung zwischen dem Bundesminister für Verkehr der Bundesrepublik Deutschland und dem Bundesminister für Verkehr der "
                              "Republik Österreich gemäß Rn. 2010 und 10 602 des ADR (BGBl. Nr. 414/1978) wurde auf Grund der mit 1. Jänner 1995 in Kraft getretenen Änderungen der Anlage A und B zum Europäischen Übereinkommen "
                              "über die internationale Beförderung gefährlicher Güter auf der Straße (ADR) *1) seitens der Bundesrepublik Deutschland mit Schreiben A 13/27.20.71-21 (16, 133) vom 18. März 1996 für obsolet "
                              "erklärt. Das Bundesministerium für öffentliche Wirtschaft und Verkehr hat am 21. März 1996 diesem Widerruf zugestimmt; die Vereinbarung ist demgemäß mit diesem Datum außer Kraft getreten. "
                              "--------------------------------------------------------------------- *1) Kundgemacht in BGBl. Nr. 357/1995")
ADR_ART1_ZWEI = ("ADR - Widerruf von zwei Vereinbarungen BGBl. Nr. 475/1993 Art. 1 17.07.1993 Gemäß § 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1985, BGBl. Nr. 200, wird kundgemacht: Die Vereinbarungen zwischen "
                 "dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik Österreich und dem Verkehrsminister der Volksrepublik Polen nach Rn. 2010 des ADR 1. über die Beförderung von Peressigsäure in "
                 "unterschiedlichen Zusammensetzungen (BGBl. Nr. 564/1989), 2. über die Beförderung von Peressigsäure mit höchstens 40% Peressigsäure in Kombinationsverpackungen (Kunststoff) (BGBl. Nr. 565/1989) "
                 "sind auf Grund der mit 1. Jänner 1993 in Kraft getreten Änderungen der Anlage A und B des Europäischen Übereinkommens über die internationale Beförderung gefährlicher Güter auf der Straße (ADR) *) "
                 "obsolet und nach Herstellung des beiderseitigen Einvernehmens mit diesem Tag widerrufen worden. __________________ *) Kundgemacht in BGBl. Nr. 164/1993")
ADR_ART1_LISTE = ("Die Vereinbarungen nach Rn. 2010 des ADR über Verpackungen für Stoffe der Klasse 8, Ziffer 7a) zwischen dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik Österreich und "
                  "- der für das ADR zuständigen Behörde des Vereinigten Königreiches (BGBl. Nr. 17/1995) - der für das ADR zuständigen Behörde der Slowakei, Belgiens, Schwedens, Norwegens sowie der Schweiz "
                  "(BGBl. Nr. 589/1995) und - der für das ADR zuständigen Behörde der Italienischen Republik (BGBl. Nr. 650/1995), sind auf Grund der mit 1. Jänner 1997 in Kraft getretenen Änderungen der Anlage "
                  "A und B zum Europäischen Übereinkommen über die internationale Beförderung gefährlicher Güter auf der Straße (ADR) *1) obsolet und nach Herstellung des beiderseitigen Einvernehmens mit diesem "
                  "Tag widerrufen worden. --------------------------------------------------------------------- *1) Kundgemacht in BGBl. III Nr. 22/1997")
ADR_ART1_ZUSTIMMUNG = ("Die Vereinbarung zwischen, dem Bundesminister für Verkehr der Republik Österreich und dem Verkehrsminister des Königreiches Norwegen nach Rn. 2010 des ADR über die Beförderung von Barium- und "
                       "Bleiverbindungen der Klasse 6.1, Ziffern 71 und 72, in flexiblen Schüttgutbehältern *1) wurde mit Schreiben des Bundesministeriums für öffentliche Wirtschaft und Verkehr vom 10. Juli 1990, "
                       "Zl. 151.048/1- I/5-90, seitens der Republik Österreich widerrufen. Die für das ADR zuständige Behörde Norwegens hat am 17. September 1990 dem Widerruf zugestimmt; die Vereinbarung ist demgemäß mit "
                       "diesem Datum außer Kraft getreten. --------------------------------------------------------------------- *1) Kundgemacht in BGBl. Nr. 464/1981")
ADR_KOPF_M361 = ("ADR – Beförderung gefährlicher Güter in gebrauchten Gegenständen, Maschinen oder Geräten BGBl. III Nr. 41/2025 Vertrag – Multilateral § 0 26.03.2025 31.12.2026 07.03.2025 99/03 Kraftfahrrecht "
                 "(Übersetzung) Multilaterale Vereinbarung M361 nach Abschnitt 1.5.1 ADR über die Beförderung gefährlicher Güter in gebrauchten Gegenständen, Maschinen oder Geräten StF: BGBl. III Nr. 41/2025 "
                 "BGBl. III Nr. 179/2025 (K – Geltungsbereich) BGBl. III Nr. 216/2025 (K – Geltungsbereich) BGBl. III Nr. 50/2026 (K – Geltungsbereich) *Dänemark III 216/2025 *Deutschland III 41/2025 "
                 "*Italien III 50/2026 *Niederlande III 179/2025 *Polen III 179/2025 *Ungarn III 179/2025 Die Vereinbarung wurde von Österreich am 7. März 2025 und von Deutschland am 16. Dezember 2024 "
                 "unterzeichnet. 06.05.2026 20012860 NOR40269012")
ADR_ART1_M361 = ("ADR – Beförderung gefährlicher Güter in gebrauchten Gegenständen, Maschinen oder Geräten BGBl. III Nr. 41/2025 Vertrag – Multilateral Art. 1 26.03.2025 31.12.2026 99/03 Kraftfahrrecht 3) Eine Kopie "
                 "dieser Vereinbarung ist in der Beförderungseinheit mitzuführen. 4) Diese Vereinbarung gilt bis zum 31. Dezember 2026 für Beförderungen in den Hoheitsgebieten der ADR-Vertragsparteien, die diese "
                 "Vereinbarung unterzeichnet haben. 26.03.2025 20012860 NOR40269011")
ADR_KOPF_M76 = ("ADR - Multilaterale Vereinbarung M76 BGBl. III Nr. 143/1998 Vertrag – Multilateral § 0 01.10.1998 Multilaterale Vereinbarung M76 nach Rn. 10 602 des ADR betreffend die Beförderung von Stoffen *Belgien III 143/1998 "
                "*Deutschland III 54/1999 *Frankreich III 143/1998 *Tschechische R III 57/1997 Die Vereinbarung wurde von Österreich am 3. September 1998 unterzeichnet. Weiters haben die Vereinbarung "
                "unterzeichnet: ADR-Vertragsparteien: Datum der Unterzeichnung: Frankreich 15. Juli 1998 Belgien 28. August 1998 e-rk3")
ADR_M368_ART1 = "8 Geltung Diese Vereinbarung gilt für Beförderungen auf den Hoheitsgebieten der ADR-Vertragsparteien, welche die Vereinbarung unterzeichnet haben, ab ihrer Unterzeichnung, jedoch frühestens ab 21. September 2025 bis zum 20. September 2030. Wird sie vorher widerrufen"
ADR_STUECK_46 = ("P. b. b. Erscheinungsort Wien, Verlagspostamt 1030 Wien 143 BUNDESGESETZBLATT FÜR DIE REPUBLIK ÖSTERREICH Jahrgang 1996 Ausgegeben am 6. Februar 1996 15. Stück $%  Vereinbarung zwischen der für das ADR "
                 "zuständigen Behörde der Schweiz und der Slowakischen Republik und dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik Österreich gemäß Rn. 10 602 ADR betreffend die Bauweise "
                 "des zylindrischen Teils des Tanks")
ADR_STUECK_410 = ("3593 Jahrgang 1994 Ausgegeben am 27 Mai 1994 119. Stück 405. Kundmachung: Geltungsbereich des Europäischen Übereinkommens zum Schutz des archäologischen Erbes 410. Kundmachung: Widerruf der Vereinbarung "
                  "zwischen dem Bundesminister für Verkehr der Bundesrepublik Deutschland und dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik Österreich nach Rn. 2010 des ADR über die Beförderung "
                  "von festen selbstentzündungsfähigen metallhaltigen Katalysatoren 410. Kundmachung des Bundesministers für öffentliche Wirtschaft und Verkehr betreffend den Widerruf der Vereinbarung zwischen")


class AdrQuelle(FakeQuelle):
    def __init__(self, docs, texte, stuecke=None, bgbl=None, normen=None) -> None:
        super().__init__(docs, texte, bgbl, normen)
        self._stuecke = stuecke or {}


def adr_k_120() -> AdrQuelle:
    d0 = fake_doc("NOR1", "§ 0", "BGBl. Nr. 120/1990", "1990-03-07", ADR_KT_120, ADR_LANG_120, "10011935")
    d1 = fake_doc("NOR2", "Art. 1", "BGBl. Nr. 120/1990", "1990-03-07", ADR_KT_120, "", "10011935")
    return AdrQuelle({"10011935": [d0, d1]}, {"NOR1": ADR_KOPF_120, "NOR2": ADR_ART1_120}, stuecke={(120, 1990, ""): ADR_STUECK_120})


class TestAdr(unittest.TestCase):
    def test_widerruf_mit_schreiben(self) -> None:
        offen: list[str] = []
        a = gf.adr(adr_k_120(), gf.Eintrag("10011935", "x"), offen)
        self.assertEqual((a.typ, a.fund, a.art, a.inkraft, a.ausgabe, a.ausgabe_beleg), ("K", ("", 120, 1990), "widerruf", "1990-03-07", "1990-03-06", "bgblPdf"))
        self.assertEqual((a.stelle, a.datiert, a.eingang), ("öffentliche Wirtschaft und Verkehr", "1990-01-26", (2, 2, None, 1985)))
        self.assertEqual((a.seite, a.schreiben, a.ausser_kraft, a.grundlage), ("andere", "1989-11-30", "1989-12-11", ["Rn. 2010"]))
        self.assertEqual((a.staaten, a.widerrufene, a.fussnote, a.zahl_titel), (["Vereinigtes Königreich", "Österreich"], [("", 489, 1977)], ("", 489, 1977), None))
        self.assertEqual(offen, [])

    def test_ohne_stueck_ist_offen(self) -> None:
        q = adr_k_120()
        q._stuecke = {}
        offen: list[str] = []
        a = gf.adr(q, gf.Eintrag("10011935", "x"), offen)
        self.assertIsNone(a.ausgabe)
        self.assertTrue(any("Ausgabedatum" in o for o in offen))

    def test_obsolet_einzeln(self) -> None:
        b = gf.vf_koerper(ADR_ART1_OBSOLET, "Art. 1")                                                                   # der Wortlaut ohne Kopfzeile, wie `adr` ihn liest
        self.assertEqual(gf.adr_ausser_kraft(b), "1993-01-01")
        self.assertIsNone(gf.adr_schreiben(b))
        self.assertEqual(gf.adr_seite(b), "obsolet")
        self.assertEqual(gf.adr_widerrufene(b, ("", 164, 1993), "obsolet"), [("", 542, 1989)])                        # nicht die Fußnote (die Änderung des ADR)
        self.assertEqual(gf.adr_rn(b), ["Rn. 2010"])

    def test_obsolet_mit_schreiben_ist_andere_seite(self) -> None:
        # BGBl. Nr. 232/1996: ‚für obsolet erklärt‘ seitens Deutschlands mit Schreiben und Zustimmung des Ministeriums: ein Widerruf durch die andere Seite, nicht ‚obsolet‘ ohne Schreiben (Review 18. 12. 2026)
        b = gf.vf_koerper(ADR_ART1_OBSOLET_SCHREIBEN, "Art. 1")
        self.assertEqual(gf.adr_seite(b), "andere")
        self.assertEqual(gf.adr_schreiben(b), "1996-03-18")
        self.assertEqual(gf.adr_ausser_kraft(b), "1996-03-21")
        self.assertEqual(gf.adr_widerrufene(b, ("", 357, 1995), "obsolet"), [("", 414, 1978)])
        self.assertEqual(gf.adr_seite(gf.vf_koerper(ADR_ART1_OBSOLET, "Art. 1")), "obsolet")            # ohne Schreiben bleibt es ‚obsolet‘

    def test_obsolet_mehrere_und_tippfehler(self) -> None:
        # „in Kraft getreten Änderungen“ (ohne ‚n‘) im Text des RIS
        b = gf.vf_koerper(ADR_ART1_ZWEI, "Art. 1")
        self.assertEqual(gf.adr_ausser_kraft(b), "1993-01-01")
        self.assertEqual(gf.adr_widerrufene(b, None, "obsolet"), [("", 564, 1989), ("", 565, 1989)])
        self.assertEqual(gf.adr_zwischen(b.split("kundgemacht: ", 1)[1]), ["Österreich", "Polen"])
        self.assertEqual(gf.ADR_EINGANG.search(b).group("j"), "1985")                                                    # der Eingang steht hier im Art. 1

    def test_aufzaehlung_mit_strichen(self) -> None:
        self.assertEqual(gf.adr_widerrufene(ADR_ART1_LISTE, None, "obsolet"), [("", 17, 1995), ("", 589, 1995), ("", 650, 1995)])
        self.assertEqual(gf.adr_rn(ADR_ART1_LISTE), ["Rn. 2010"])
        self.assertIsNone(gf.adr_zwischen(ADR_ART1_LISTE))                                                               # keine Staaten sicher: nichts raten

    def test_zustimmung_und_komma(self) -> None:
        self.assertEqual(gf.adr_schreiben(ADR_ART1_ZUSTIMMUNG), "1990-07-10")
        self.assertEqual(gf.adr_ausser_kraft(ADR_ART1_ZUSTIMMUNG), "1990-09-17")
        self.assertEqual(gf.adr_seite(ADR_ART1_ZUSTIMMUNG), "oesterreich")
        self.assertEqual(gf.adr_zwischen(ADR_ART1_ZUSTIMMUNG), ["Österreich", "Norwegen"])                                # „zwischen, dem Bundesminister“
        self.assertEqual(gf.adr_widerrufene(ADR_ART1_ZUSTIMMUNG, ("", 464, 1981), "widerruf"), [("", 464, 1981)])        # die Fundstelle steht nur in der Fußnote

    def test_wirksamkeit_vor_bestaetigung(self) -> None:
        self.assertEqual(gf.adr_ausser_kraft("… wurde widerrufen. Das Ministerium hat diesen Widerruf mit Wirksamkeit vom 12. Februar 1992 bestätigt; die Vereinbarung ist demgemäß mit diesem Datum außer Kraft getreten."), "1992-02-12")
        self.assertIsNone(gf.adr_ausser_kraft("Die Vereinbarung wurde widerrufen."))

    def test_eingang_mit_ziffer_und_tippfehler(self) -> None:
        m = gf.ADR_EINGANG.search("Gemäß § 2 Abs. 5 Z 5 des Bundesgesetzes über das Bundesgesetzblatt 1996 (BGBlG), BGBl. Nr. 660, wird kundgemacht:")
        self.assertEqual((m.group("p"), m.group("a"), m.group("z"), m.group("j")), ("2", "5", "5", "1996"))
        m = gf.ADR_EINGANG.search("Gemäß § 2 Abs. 2 des Bundesgesetzes über das Bundesgesetzblatt 1983, BGBl. Nr. 200, wird kundgemacht:")     # BGBl. Nr. 585/1990 im RIS
        self.assertEqual((m.group("z"), m.group("j")), (None, "1983"))
        self.assertEqual(gf.ADR_DATIERT.match(ADR_LANG_120).group("t"), "26")
        self.assertIsNone(gf.ADR_DATIERT.match("Kundmachung des Bundesministers für Verkehr betreffend Widerruf der Vereinbarung zur ADR-Novelle vom 1. Jänner 1990"))   # das Datum der Novelle ist nicht das der Kundmachung

    def test_sondervereinbarung(self) -> None:
        d0 = fake_doc("NOR1", "§ 0", "BGBl. III Nr. 41/2025", "2025-03-26", "ADR – Beförderung gefährlicher Güter in gebrauchten Gegenständen, Maschinen oder Geräten",
                      "(Übersetzung)<br/>Multilaterale Vereinbarung M361 nach Abschnitt 1.5.1 ADR über die Beförderung gefährlicher Güter in gebrauchten Gegenständen, Maschinen oder Geräten<br/>StF: BGBl. III Nr. 41/2025",
                      "20012860")
        d0["Data"]["Metadaten"]["Bundesrecht"]["BrKons"]["Ausserkrafttretensdatum"] = "2026-12-31"
        d1 = fake_doc("NOR2", "Art. 1", "BGBl. III Nr. 41/2025", "2025-03-26", "ADR – x", "", "20012860")
        q = AdrQuelle({"20012860": [d0, d1]}, {"NOR1": ADR_KOPF_M361, "NOR2": ADR_ART1_M361}, bgbl={("41", 2025): {"Ausgabedatum": "2025-03-25"}})
        offen: list[str] = []
        a = gf.adr(q, gf.Eintrag("20012860", "x"), offen)
        self.assertEqual((a.typ, a.art, a.fund, a.nummer, a.grundlage), ("Vertrag", "vereinbarung", ("III", 41, 2025), "M361", ["Abschnitt 1.5.1"]))
        self.assertEqual((a.ausgabe, a.ausgabe_beleg, a.ausser_ris, a.geltung_bis), ("2025-03-25", "bgblAuth", "2026-12-31", "2026-12-31"))
        self.assertEqual((a.unterzeichnet, a.unterzeichner), ("2025-03-07", [("Deutschland", "2024-12-16")]))
        self.assertEqual(a.beitritte[1], ("Deutschland", ("III", 41, 2025)))
        self.assertEqual(len(a.beitritte), 6)
        self.assertEqual(offen, [])

    def test_kopf_beitritte_unterzeichnung(self) -> None:
        self.assertEqual(gf.adr_kopf_staaten(ADR_KOPF_M76),
                         [("Belgien", ("III", 143, 1998)), ("Deutschland", ("III", 54, 1999)), ("Frankreich", ("III", 143, 1998)), ("Tschechische Republik", ("III", 57, 1997))])   # ‚Tschechische R‘ gekürzt im RIS
        self.assertEqual(gf.adr_unterzeichnung(ADR_KOPF_M76), ("1998-09-03", [("Frankreich", "1998-07-15"), ("Belgien", "1998-08-28")]))
        self.assertEqual(gf.adr_rn("Multilaterale Vereinbarung M76 nach Rn. 10 602 des ADR betreffend die Beförderung"), ["Rn. 10602"])
        self.assertEqual(gf.adr_rn("VEREINBARUNG zwischen … nach Rn. 2010 und 10 602 des ADR betreffend"), ["Rn. 2010", "Rn. 10602"])
        self.assertEqual(gf.adr_unterzeichnung("Die Vereinbarung wurde von Österreich am 7. März 2025 und von Deutschland am 16. Dezember 2024 unterzeichnet."), ("2025-03-07", [("Deutschland", "2024-12-16")]))
        self.assertEqual(gf.adr_unterzeichnung("Die gegenständliche Vereinbarung wurde von Österreich am 10. September 2025 und von Ungarn am 25. September 2025 unterzeichnet."), ("2025-09-10", [("Ungarn", "2025-09-25")]))
        self.assertEqual(gf.adr_unterzeichnung("keine Angabe"), (None, []))

    def test_geltung_bis_nur_wenn_eindeutig(self) -> None:
        # M368: „frühestens ab 21. September 2025 bis zum 20. September 2030“: das Ende ist der 20. 9. 2030 (der Punkt im ‚21.‘ trennt keinen Satz)
        ds = {gf.adr_datum(g) for g in re.finditer(rf"\bbis (?:zum |einschließlich )?{gf.ADR_DATUM.pattern}", ADR_M368_ART1)}
        self.assertEqual(ds, {"2030-09-20"})

    def test_ausgabe_stueck(self) -> None:
        q = AdrQuelle({}, {}, stuecke={(120, 1990, ""): ADR_STUECK_120, (46, 1996, ""): ADR_STUECK_46, (410, 1994, ""): ADR_STUECK_410})
        self.assertEqual(gf.adr_stueck_ausgabe(q, 120, 1990, "", ADR_LANG_120), "1990-03-06")                       # Nummer als Überschrift, ‚ADR‘ im Text
        self.assertIsNone(gf.adr_stueck_ausgabe(q, 121, 1990, "", ""))                                              # keine Nummer, kein Titel
        self.assertIsNone(gf.adr_stueck_ausgabe(q, 405, 1994, ""))                                                  # nicht ADR: ‚405. Kundmachung: Geltungsbereich …‘
        self.assertEqual(gf.adr_stueck_ausgabe(q, 410, 1994, ""), "1994-05-27")                                     # „Ausgegeben am 27 Mai 1994“ ohne Punkt
        # Stücke 1996: die Nummern sind verstümmelt, die Kundmachung steht über den Anfang des Titels im Inhaltsverzeichnis
        lang = "(Übersetzung)<br/>VEREINBARUNG zwischen der für das ADR zuständigen Behörde der Schweiz und der Slowakischen Republik und dem Bundesminister für öffentliche Wirtschaft und Verkehr der Republik Österreich gemäß Rn. 10 602 ADR betreffend die Bauweise"
        self.assertEqual(gf.adr_stueck_ausgabe(q, 46, 1996, "", lang), "1996-02-06")
        self.assertIsNone(gf.adr_stueck_ausgabe(q, 46, 1996, "", "VEREINBARUNG zwischen einer ganz anderen Behörde und dem Bundesminister"))
        self.assertEqual(gf.adr_titel_schluessel("Kundmachung des Bundesministers betreffend den Widerruf der Vereinbarung"), "widerruf der vereinbarung")
        self.assertIsNone(gf.adr_titel_schluessel("ohne Schlüsselwort"))

    def test_staaten_mindestens_zwei(self) -> None:
        self.assertEqual(gf.adr_staaten("der Bundesrepublik Deutschland und der Republik Österreich"), ["Deutschland", "Österreich"])
        self.assertEqual(gf.adr_staaten("der Ungarischen Republik und dem Vereinigten Königreich"), ["Ungarn", "Vereinigtes Königreich"])
        self.assertIsNone(gf.adr_zwischen("Die Vereinbarung zwischen dem Bundesminister der Republik Österreich nach Rn. 2010 des ADR"))   # nur Österreich: nicht sicher
        self.assertEqual(gf.adr_zahl("elf"), 11)
        self.assertEqual(gf.adr_zahl("14"), 14)
        self.assertIsNone(gf.adr_zahl("mehrere"))

    def test_bgblg_kette(self) -> None:
        n = {("10000816", "2", "1985-05-24"): [{"nor": "A", "inkraft": "1985-05-24", "ausser": "1996-12-31"}],
             ("10000816", "4", "1985-05-24"): [{"nor": "A4", "inkraft": "1985-05-24", "ausser": "1996-12-31"}],
             ("10001415", "2", "1997-01-01"): [{"nor": "B", "inkraft": "1997-01-01", "ausser": "1998-01-30"}],
             ("10001415", "2", "1998-01-31"): [{"nor": "C", "inkraft": "1998-01-31", "ausser": "2003-12-31"}],
             ("10001415", "4", "1997-01-01"): [{"nor": "B4", "inkraft": "1997-01-01", "ausser": "2003-12-31"}],
             ("20002988", "5", "2004-01-01"): [{"nor": "D", "inkraft": "2004-01-01", "ausser": None}],
             ("20002988", "11", "2004-01-01"): [{"nor": "D11", "inkraft": "2004-01-01", "ausser": None}]}
        offen: list[str] = []
        kund, beginn = gf.adr_bgblg_fassungen(FakeQuelle({}, {}, normen=n), offen)
        self.assertEqual(kund, [("A", "1985-05-24", "1996-12-31"), ("B", "1997-01-01", "1998-01-30"), ("C", "1998-01-31", "2003-12-31"), ("D", "2004-01-01", None)])
        self.assertEqual(beginn, [("A4", "1985-05-24", "1996-12-31"), ("B4", "1997-01-01", "2003-12-31"), ("D11", "2004-01-01", None)])
        self.assertEqual(offen, [])
        n[("10001415", "2", "1998-01-31")] = [{"nor": "C", "inkraft": "1998-02-01", "ausser": "2003-12-31"}]            # Lücke am 31. 1. 1998
        offen = []
        gf.adr_bgblg_fassungen(FakeQuelle({}, {}, normen=n), offen)
        self.assertTrue(any("nicht lückenlos" in o for o in offen))
        del n[("20002988", "5", "2004-01-01")]
        offen = []
        gf.adr_bgblg_fassungen(FakeQuelle({}, {}, normen=n), offen)
        self.assertTrue(any("nicht genau eine Fassung" in o for o in offen))

    def test_lean_ausgabe(self) -> None:
        self.assertEqual(gf.lean_adr_fund(("", 120, 1990)), "⟨BglTeil.alt, 120, 1990⟩")
        self.assertEqual(gf.lean_adr_fund(("III", 41, 2025)), "⟨BglTeil.iii, 41, 2025⟩")


# --- Gruppe embleme: echte Texte des RIS (Kopf und Art. 1) --------------------------------------------------------------------------------------------------------------------------------------

EMB_EINGANG_77 = ("Auf Grund des § 4 Abs. 1 Z 1 lit. c des Markenschutzgesetzes 1970, BGBl. Nr. 260, zuletzt geändert durch das Bundesgesetz BGBl. Nr. 109/1993, wird im Einvernehmen mit dem Bundesminister für "
                  "auswärtige Angelegenheiten kundgemacht, daß der Name und die Abkürzung (in Englisch, Französisch und Spanisch) sowie das Emblem der Internationalen Organisation für Migration, welche im Markenregister "
                  "des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind.")
EMB_LANG_77 = "Kundmachung des Bundesministers für wirtschaftliche Angelegenheiten betreffend den Namen und die Abkürzung (in Englisch, Französisch und Spanisch) sowie das Emblem der Internationalen Organisation für Migration<br/>StF: BGBl. II Nr. 77/1998"
EMB_KURZ_77 = "Name, Abkürzung und Emblem - Internationale Organisation für Migration"
EMB_LANG_153 = ("Kundmachung der Bundesministerin für Verkehr, Innovation und Technologie betreffend den Namen, die Abkürzung und das Emblem des Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen "
                "(New York, 1992)<br/>StF: BGBl. II Nr. 153/2001")
EMB_EINGANG_153 = ("Auf Grund des § 4 Abs. 1 Z 1 lit. c des Markenschutzgesetzes 1970, BGBl. Nr. 260, zuletzt geändert durch die Bundesgesetze BGBl. I Nr. 111/1999 und BGBl. I Nr. 191/1999, wird im Einvernehmen mit der "
                   "Bundesministerin für auswärtige Angelegenheiten kundgemacht, dass der Name, die Abkürzung und das Emblem des Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen (New York, 1992) 1 ), welche "
                   "im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind. _______________ 1 ) Kundgemacht in BGBl. Nr. "
                   "414/1994 in der Fassung BGBl. III Nr. 12/1999")
EMB_LANG_402 = ("Kundmachung des Bundesministers für Verkehr, Innovation und Technologie betreffend den Namen, die Abkürzung und das Emblem der Organisation für Wirtschaftliche Zusammenarbeit und Entwicklung (OECD), "
                "den Namen, die Abkürzung und das Emblem der Internationalen Energie - Agentur und den Namen, die Abkürzung und das Emblem der OECD Nuklear - Energie Agentur<br/>StF: BGBl. II Nr. 402/2002")
EMB_EINGANG_402 = ("Auf Grund des § 4 Abs. 1 Z 1 lit. c des Markenschutzgesetzes 1970, BGBl. Nr. 260, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 143/2001, wird im Einvernehmen mit der Bundesministerin für "
                   "auswärtige Angelegenheiten kundgemacht, dass der Name, die Abkürzung und das Emblem der Organisation für Wirtschaftliche Zusammenarbeit und Entwicklung (OECD), der Name, die Abkürzung und das Emblem "
                   "der Internationalen Energie - Agentur und der Name, die Abkürzung und das Emblem der OECD Nuklear - Energie Agentur, welche im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht "
                   "aufliegen, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind.")
EMB_LANG_344 = "Kundmachung des Bundesministers für Verkehr, Innovation und Technologie betreffend den Namen, die Abkürzung und das Emblem des ecuadorianischen Instituts für geistiges Eigentum (IEPI)<br/>StF: BGBl. II Nr. 344/2005"
EMB_EINGANG_344 = ("Auf Grund des § 6 Abs. 2 des Markenschutzgesetzes 1970, BGBl. Nr. 260, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 149/2004, wird im Einvernehmen mit der Bundesministerin für auswärtige "
                   "Angelegenheiten kundgemacht, dass § 6 Abs. 1 des Markenschutzgesetzes 1970 auf den Namen, die Abkürzung und das Emblem des ecuadorianischen Instituts für geistiges Eigentum (IEPI) Anwendung findet, "
                   "welche im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen.")
EMB_LANG_29 = ("Kundmachung des Bundesministers für Verkehr, Innovation und Technologie betreffend den Namen, die Abkürzung, das Emblem und die Flagge der Afrikanischen Union (AU) sowie den Namen, die Abkürzung und "
               "die Embleme der Neuen Partnerschaft für Afrikas Entwicklung (NEPAD)<br/>StF: BGBl. II Nr. 29/2007")
EMB_KOPF_240 = ("Name, Abkürzung und Emblem - Nordische Investitionsbank BGBl. II Nr. 240/2000 28.07.2000 Kundmachung des Bundesministers für Verkehr, Innovation und Technologie betreffend den Namen (in Englisch, "
                "Schwedisch, Finnisch, Norwegisch, Dänisch und Isländisch), die Abkürzung und das Emblem der Nordischen Investitionsbank StF: BGBl. II Nr. 240/2000 Auf Grund des § 4 Abs. 1 Z 1 lit. c des "
                "Markenschutzgesetzes 1970, BGBl. Nr. 260, zuletzt geändert durch die Bundesgesetze BGBl. I Nr. 111/1999 und BGBl. I Nr. 191/1999, wird im Einvernehmen mit der Bundesministerin für auswärtige "
                "Angelegenheiten kundgemacht, dass der Name (in Englisch, Schwedisch, Finnisch, Norwegisch, Dänisch und Isländisch), die Abkürzung und das Emblem der Nordischen Investitionsbank, welche im Markenregister "
                "des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind.")
EMB_STUECK_77 = "BUNDESGESETZBLATT FÜR DIE REPUBLIK ÖSTERREICH Jahrgang 1998 Ausgegeben am 12. März 1998 Teil II 77. Verordnung: Name, Abkürzung und Emblem"


def emb_quelle(gn: str, nor0: str, nor1: str | None, organ: str, inkraft: str, kurz: str, lang: str, kopf: str, art1: str | None, bgbl=None, stuecke=None) -> AdrQuelle:
    docs = [fake_doc(nor0, "§ 0", organ, inkraft, kurz, lang, gn)]
    texte = {nor0: kopf}
    if nor1:
        docs.append(fake_doc(nor1, "Art. 1", organ, inkraft, kurz, "", gn))
        j, m, t = inkraft.split("-")
        texte[nor1] = f"{kurz} {organ} Art. 1 {t}.{m}.{j} " + (art1 or "")                  # wie der Text des RIS: Kurztitel, Fundstelle, ‚Art. 1‘, Datum, Wortlaut
    return AdrQuelle({gn: docs}, texte, stuecke=stuecke or {}, bgbl=bgbl or {})


class TestEmbleme(unittest.TestCase):
    def test_ausschluss_mit_art_1_vor_2004(self) -> None:
        kopf = EMB_KURZ_77 + " BGBl. II Nr. 77/1998 13.03.1998 " + EMB_LANG_77.replace("<br/>", " ")
        q = emb_quelle("10003579", "NOR1", "NOR2", "BGBl. II Nr. 77/1998", "1998-03-13", EMB_KURZ_77, EMB_LANG_77, kopf, EMB_EINGANG_77, stuecke={(77, 1998, "II"): EMB_STUECK_77})
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("10003579", "x"), offen)
        self.assertEqual(offen, [])
        self.assertEqual((x.fund, x.ausgabe, x.ausgabe_beleg, x.inkraft, x.nor1), (("II", 77, 1998), "1998-03-12", "bgblPdf", "1998-03-13", "NOR2"))
        self.assertEqual((x.stelle, x.einvernehmen, x.eingang, x.wirkung), ("wirtschaftliche Angelegenheiten", "auswärtige Angelegenheiten", (4, 1, 1, "c"), "ausschluss"))
        self.assertEqual(x.geaendert_durch, [("", 109, 1993)])
        self.assertEqual(x.einsicht, gf.EMB_ORT)
        g = x.gegenstaende[0]
        self.assertEqual((g.organisation, g.abkuerzung, g.sprachen), ("Internationalen Organisation für Migration", None, ["Englisch", "Französisch", "Spanisch"]))
        self.assertEqual([(e.gut, e.mehrere, e.neu) for e in g.gueter], [("name", False, False), ("abkuerzung", False, False), ("emblem", False, False)])
        self.assertEqual(x.langtitel, x.gegenstaende)
        self.assertEqual(x.kurztitel_gueter, ["name", "abkuerzung", "emblem"])

    def test_authentisches_bgbl_und_fussnote(self) -> None:
        kopf = "Name, Abkürzung, Emblem - Rahmenübereinkommen über Klimaänderungen BGBl. II Nr. 153/2001 14.04.2001 " + EMB_LANG_153.replace("<br/>", " ")
        q = emb_quelle("20001274", "NOR1", "NOR2", "BGBl. II Nr. 153/2001", "2001-04-14", "Name, Abkürzung, Emblem - Rahmenübereinkommen über Klimaänderungen", EMB_LANG_153, kopf, EMB_EINGANG_153,
                       stuecke={(153, 2001, "II"): "Jahrgang 2001 Ausgegeben am 13. April 2001 Teil II"})
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("20001274", "x"), offen)
        self.assertEqual(offen, [])
        self.assertEqual((x.ausgabe, x.ausgabe_beleg), ("2001-04-13", "bgblPdf"))
        self.assertEqual(x.geaendert_durch, [("I", 111, 1999), ("I", 191, 1999)])
        self.assertEqual(x.fussnote, [("", 414, 1994), ("III", 12, 1999)])
        self.assertEqual(x.gegenstaende[0].organisation, "Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen (New York, 1992)")      # ohne die Fußnotenmarke
        self.assertEqual([e.gut for e in x.gegenstaende[0].gueter], ["name", "abkuerzung", "emblem"])
        q2 = emb_quelle("20001274", "NOR1", "NOR2", "BGBl. II Nr. 153/2004", "2004-04-14", "Name, Abkürzung, Emblem - x", EMB_LANG_153.replace("2001", "2004"), kopf, EMB_EINGANG_153,
                        bgbl={("153", 2004): {"Ausgabedatum": "2004-04-13"}})
        offen = []
        y = gf.emb(q2, gf.Eintrag("20001274", "x"), offen)
        self.assertEqual((y.ausgabe, y.ausgabe_beleg), ("2004-04-13", "bgblAuth"))

    def test_mehrere_organisationen_getrennt(self) -> None:
        kopf = "x " + EMB_LANG_402.replace("<br/>", " ")
        q = emb_quelle("20002277", "NOR1", "NOR2", "BGBl. II Nr. 402/2002", "2002-11-06", "Name, Abkürzung und Emblem - OECD", EMB_LANG_402, kopf, EMB_EINGANG_402,
                       stuecke={(402, 2002, "II"): "Ausgegeben am 5. November 2002"})
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("20002277", "x"), offen)
        self.assertEqual(offen, [])
        self.assertEqual([(g.organisation, g.abkuerzung) for g in x.gegenstaende],
                         [("Organisation für Wirtschaftliche Zusammenarbeit und Entwicklung (OECD)", "OECD"), ("Internationalen Energie - Agentur", None), ("OECD Nuklear - Energie Agentur", None)])
        self.assertEqual(x.langtitel, x.gegenstaende)

    def test_verbot_nach_paragraph_6(self) -> None:
        kopf = "x " + EMB_LANG_344.replace("<br/>", " ")
        q = emb_quelle("20004358", "NOR1", "NOR2", "BGBl. II Nr. 344/2005", "2005-10-19", "Name, Abkürzung und Emblem des ecuadorianischen Instituts für geistiges Eigentum (IEPI)", EMB_LANG_344, kopf,
                       EMB_EINGANG_344, bgbl={("344", 2005): {"Ausgabedatum": "2005-10-18"}})
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("20004358", "x"), offen)
        self.assertEqual(offen, [])
        self.assertEqual((x.eingang, x.wirkung), ((6, 2, None, None), "verbot"))
        g = x.gegenstaende[0]
        self.assertEqual((g.organisation, g.abkuerzung), ("ecuadorianischen Instituts für geistiges Eigentum (IEPI)", "IEPI"))
        self.assertEqual([e.gut for e in g.gueter], ["name", "abkuerzung", "emblem"])
        self.assertFalse(any(e.mehrere for e in g.gueter))        # ‚den Namen‘ ist der Akkusativ des Singulars, kein Plural

    def test_nur_kopf_und_mehrzahl_mit_flagge(self) -> None:
        q = emb_quelle("20000808", "NOR1", None, "BGBl. II Nr. 240/2000", "2000-07-28", "Name, Abkürzung und Emblem - Nordische Investitionsbank",
                       "Kundmachung des Bundesministers für Verkehr, Innovation und Technologie betreffend den Namen (in Englisch, Schwedisch, Finnisch, Norwegisch, Dänisch und Isländisch), die Abkürzung und das Emblem "
                       "der Nordischen Investitionsbank<br/>StF: BGBl. II Nr. 240/2000", EMB_KOPF_240, None, stuecke={(240, 2000, "II"): "Ausgegeben am 27. Juli 2000"})
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("20000808", "x"), offen)
        self.assertEqual(offen, [])
        self.assertIsNone(x.nor1)
        self.assertEqual(x.gegenstaende[0].sprachen, ["Englisch", "Schwedisch", "Finnisch", "Norwegisch", "Dänisch", "Isländisch"])
        self.assertEqual(x.geaendert_durch, [("I", 111, 1999), ("I", 191, 1999)])
        gs = gf.emb_gegenstaende("der Name, die Abkürzung, das Emblem und die Flagge der Afrikanischen Union (AU) sowie der Name, die Abkürzung und die Embleme der Neuen Partnerschaft für Afrikas Entwicklung (NEPAD)")
        assert gs is not None
        self.assertEqual([(g.organisation, g.abkuerzung, [(e.gut, e.mehrere) for e in g.gueter]) for g in gs],
                         [("Afrikanischen Union (AU)", "AU", [("name", False), ("abkuerzung", False), ("emblem", False), ("flagge", False)]),
                          ("Neuen Partnerschaft für Afrikas Entwicklung (NEPAD)", "NEPAD", [("name", False), ("abkuerzung", False), ("emblem", True)])])

    def test_unbekanntes_muster_ist_offen_nie_geraten(self) -> None:
        self.assertIsNone(gf.emb_gegenstaende("die Karte des Vereins Muster"))
        self.assertIsNone(gf.emb_gegenstaende("der Name Mustervereins"))              # ohne Artikel und ‚des/der‘ vor der Organisation
        kopf = "x Auf Grund des § 99 Abs. 1 des Markenschutzgesetzes 1970 ... wird kundgemacht"
        q = emb_quelle("1", "NOR1", None, "BGBl. II Nr. 240/2000", "2000-07-28", "Name, Abkürzung - x", "Kundmachung des Bundesministers für Verkehr betreffend den Namen des Vereins X<br/>StF: BGBl. II Nr. 240/2000",
                       kopf.replace("x Auf", "StF: BGBl. II Nr. 240/2000 Auf"), None)
        offen: list[str] = []
        x = gf.emb(q, gf.Eintrag("1", "x"), offen)
        self.assertIsNone(x.eingang)
        self.assertTrue(any("Wortlaut ohne das Muster" in o for o in offen))
        self.assertTrue(any("Ausgabetag" in o for o in offen))

    def test_kurztitel_gueter_und_reihenfolge(self) -> None:
        self.assertEqual(gf.emb_kurztitel_gueter("Name, Abkürzung und Emblem - Internationale Organisation"), ["name", "abkuerzung", "emblem"])
        self.assertEqual(gf.emb_kurztitel_gueter("Name, Abkürzung, Emblem und Flagge der Afrikanischen Union (AU)"), ["name", "abkuerzung", "emblem", "flagge"])
        self.assertEqual(gf.emb_kurztitel_gueter("Emblem, Name, Abkürzung - x"), ["emblem", "name", "abkuerzung"])

    def test_lean_ausgabe(self) -> None:
        g = gf.EmbGegenstand("Internationalen Organisation für Migration", None, [gf.EmbEinzel("name", False, False), gf.EmbEinzel("emblem", True, True)], ["Englisch"])
        self.assertEqual(gf.lean_emb_gegenstand(g),
                         '⟨"Internationalen Organisation für Migration", none, [⟨.name, false, false⟩, ⟨.emblem, true, true⟩], ["Englisch"]⟩')

    def test_rechtsgrundlagen_ketten(self) -> None:
        n = {("10001415", "2", "1997-01-01"): [{"nor": "A", "inkraft": "1997-01-01", "ausser": "2003-12-31"}],
             ("10001415", "4", "1997-01-01"): [{"nor": "A4", "inkraft": "1997-01-01", "ausser": "2003-12-31"}],
             ("20002988", "4", "2004-01-01"): [{"nor": "B", "inkraft": "2004-01-01", "ausser": "2013-06-30"}, ],
             ("20002988", "11", "2004-01-01"): [{"nor": "B11", "inkraft": "2004-01-01", "ausser": None}],
             ("10002180", "4", "1997-01-01"): [{"nor": "M4a", "inkraft": "1996-01-01", "ausser": "2019-01-13"}],
             ("10002180", "4", "2019-01-14"): [{"nor": "M4b", "inkraft": "2019-01-14", "ausser": None}],
             ("10002180", "6", "1997-01-01"): [{"nor": "M6", "inkraft": "1977-08-01", "ausser": None}]}
        texte = {"M4a": "c) aus Zeichen internationaler Organisationen, denen ein Mitgliedsland ... kundgemacht worden sind.", "M4b": "c) aus Zeichen internationaler Organisationen, ... kundgemacht worden sind und ihre Eintragung als Marke geeignet ist, beim Publikum den Eindruck einer Verbindung zu der betreffenden Organisation hervorzurufen"}
        docs = {"10002180": [fake_doc("NOR0", "§ 0", "BGBl. Nr. 260/1970", "1970-07-01", "MSchG", "", "10002180")]}
        q = FakeQuelle(docs, texte, normen=n)
        offen: list[str] = []
        r = gf.emb_rechtsgrundlagen(q, offen)
        self.assertEqual(r["kund"], [("A", "1997-01-01", "2003-12-31"), ("B", "2004-01-01", "2013-06-30")])
        self.assertEqual(r["beginn"], [("A4", "1997-01-01", "2003-12-31"), ("B11", "2004-01-01", None)])
        self.assertEqual(r["m4"], [("M4a", "1996-01-01", "2019-01-13"), ("M4b", "2019-01-14", None)])
        self.assertEqual(r["verbindung_seit"], "2019-01-14")
        self.assertEqual(offen, [])

    def test_aenderungen_aus_dem_kopf(self) -> None:
        aend = ("BGBl. Nr. 350/1977 (NR: GP XIV)\r\nBGBl. Nr. 109/1993 (NR: GP XVIII)\r\nBGBl. Nr. 917/1993 (K über Idat)\r\nBGBl. I Nr. 111/1999 (NR: GP XX)\r\n[CELEX-Nr.: 389L0104]\r\n"
                "BGBl. I Nr. 149/2004 (NR: GP XXII)\r\nBGBl. I Nr. 126/2013 (NR: GP XXIV)")
        d0 = fake_doc("NOR0", "§ 0", "BGBl. Nr. 260/1970", "1970-07-01", "MSchG", "", "10002180")
        d0["Data"]["Metadaten"]["Bundesrecht"]["BrKons"]["Aenderung"] = aend
        q = AdrQuelle({"10002180": [d0]}, {}, stuecke={(109, 1993, ""): "Jahrgang 1993 Ausgegeben am 12. Februar 1993", (111, 1999, "I"): "Ausgegeben am 22. Juli 1999"},
                      bgbl={("149", 2004): {"Ausgabedatum": "2004-12-30"}})
        offen: list[str] = []
        self.assertEqual(gf.emb_aenderungen(q, offen), [(("", 109, 1993), "1993-02-12"), (("I", 111, 1999), "1999-07-22"), (("I", 149, 2004), "2004-12-30")])
        self.assertEqual(offen, [])


class TestSpeicher(unittest.TestCase):
    def test_fehlendes_dokument_ohne_holen(self) -> None:
        with self.assertRaises(gf.NichtImSpeicher):
            gf.Quelle(holen=False).bestimmungen("99999999")
        with self.assertRaises(gf.NichtImSpeicher):
            gf.Quelle(holen=False).text("NOR99999999")


if __name__ == "__main__":
    unittest.main()
