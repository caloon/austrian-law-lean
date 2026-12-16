#!/usr/bin/env python3
"""Offline-Tests für `tools/gruppen_formal.py` (Gruppen kleiner Vorschriften als Schema und Instanzen).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek:
    python3 verify/test_gruppen_formal.py

Die Muster werden an echten Texten aus dem RIS geprüft (Ingress, § 1 und Schlussbestimmungen der Verordnungen „Akademischer
Grad …“, Art. 1 der Genehmigungen des Bundesrechnungsabschlusses; RIS, CC BY 4.0, abgerufen am 16. 12. 2026), dazu der Fall, dass
ein Muster nicht trifft (Ergebnis `None`, nie geraten), und die Erzeugung der Lean-Daten aus einer Quelle im Speicher.
"""
from __future__ import annotations

import sys
import unittest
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

    def bestimmungen(self, gesetzesnummer: str) -> list[dict]:
        return self._docs[gesetzesnummer]

    def text(self, nor: str) -> str:
        return self._texte[nor]

    def bgbl_auth(self, nummer: str, jahr: int, teil: str = "I") -> dict | None:
        return self._bgbl.get((nummer, jahr))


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


class TestSpeicher(unittest.TestCase):
    def test_fehlendes_dokument_ohne_holen(self) -> None:
        with self.assertRaises(gf.NichtImSpeicher):
            gf.Quelle(holen=False).bestimmungen("99999999")
        with self.assertRaises(gf.NichtImSpeicher):
            gf.Quelle(holen=False).text("NOR99999999")


if __name__ == "__main__":
    unittest.main()
