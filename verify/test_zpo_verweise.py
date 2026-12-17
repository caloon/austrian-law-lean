#!/usr/bin/env python3
"""Offline-Tests für `tools/zpo_verweise.py` (Verweise zwischen den Modulen der ZPO, Diagramm der Seite ‚Zivilprozess (ZPO)‘).

Läuft ohne Netzwerkzugriff und ohne Zwischenspeicher, nur mit der Standardbibliothek:
    python3 verify/test_zpo_verweise.py

Geprüft werden das Lesen der Modultabellen-Zeilen (einzelne Paragraphen, Bereiche mit Buchstabenparagraphen, nicht lesbare Angaben), die Bildung der Modulkanten
aus Paragraphenkanten (nur sichere interne Kanten, verschiedene Module, ein Paragraph in zwei Modulen), die Kurzform der Beschriftung und die erzeugte Lean-Datei
aus Beispieldaten; dazu, dass die eingecheckte Datei zu den Modulen der ZPO passt (jedes Modul der Daten gibt es als Datei, jede Datei mit Modultabelle steht
in den Daten). Dass die Daten dem Text der ZPO im Zwischenspeicher entsprechen, prüft `python3 tools/zpo_verweise.py --pruefen` (in `verify/check_sources.sh`).
"""
from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import saetze  # noqa: E402
import zpo_verweise as zv  # noqa: E402

FOLGE = ["6", "7", "8", "9", "10", "11", "11a", "12", "13"]


class Modultabelle(unittest.TestCase):
    def test_einzelne_und_liste(self):
        text, ps = zv.paragraphen_der_zeile("§§ 6, 8 ZPO, OGH RS0001 | `x`", FOLGE)
        self.assertEqual(text, "§§ 6, 8")
        self.assertEqual(ps, ["6", "8"])

    def test_bereich_schliesst_buchstabenparagraphen_ein(self):
        _, ps = zv.paragraphen_der_zeile("§§ 10 bis 12 ZPO | `x`", FOLGE)
        self.assertEqual(ps, ["10", "11", "11a", "12"])

    def test_bereich_und_einzelner_mit_und(self):
        _, ps = zv.paragraphen_der_zeile("§§ 6 bis 7 und 13 ZPO | `x`", FOLGE)
        self.assertEqual(ps, ["6", "7", "13"])

    def test_keine_zpo_paragraphen(self):
        self.assertEqual(zv.paragraphen_der_zeile("Pflichten-Schablone | `x`", FOLGE), ("", []))

    def test_unbekannter_bereich_ist_fehler(self):
        with self.assertRaises(ValueError):
            zv.paragraphen_der_zeile("§§ 10 bis 99 ZPO | `x`", FOLGE)

    def test_umgekehrter_bereich_ist_fehler(self):
        with self.assertRaises(ValueError):
            zv.paragraphen_der_zeile("§§ 12 bis 10 ZPO | `x`", FOLGE)

    def test_nicht_lesbarer_paragraph_ist_fehler(self):
        with self.assertRaises(ValueError):
            zv.paragraphen_der_zeile("§§ 6, abc ZPO | `x`", FOLGE)


class Kanten(unittest.TestCase):
    def kante(self, von, ziel, art="intern", sicher=True):
        return {"von": von, "ziel": ziel, "art": art, "sicher": sicher}

    def test_schluessel(self):
        self.assertEqual(zv.schluessel("p6/abs3"), "6")
        self.assertEqual(zv.schluessel("p49a/abs2/z2a"), "49a")
        self.assertIsNone(zv.schluessel("art1"))

    def test_nur_sichere_interne_kanten_zwischen_verschiedenen_modulen(self):
        modul_von = {"6": ["A"], "7": ["A"], "8": ["B"]}
        ks = [self.kante("p6/abs1", "p8/abs2"),            # zählt
              self.kante("p7/abs1", "p8"),                  # zählt, zweites Paar
              self.kante("p6", "p7"),                       # gleiches Modul: nein
              self.kante("p6", "p8", art="extern"),         # nicht intern: nein
              self.kante("p6", "p8", sicher=False),         # unsicher: nein
              self.kante("p6/abs1", "p8/abs2")]             # doppelt: zählt einmal
        erg = zv.kanten_der_module(ks, modul_von)
        self.assertEqual(erg, {("A", "B"): [("6", "8"), ("7", "8")]})

    def test_paragraph_in_zwei_modulen_zaehlt_fuer_beide(self):
        erg = zv.kanten_der_module([self.kante("p6", "p8")], {"6": ["A", "C"], "8": ["B"]})
        self.assertEqual(set(erg), {("A", "B"), ("C", "B")})

    def test_paarreihenfolge_numerisch(self):
        erg = zv.kanten_der_module([self.kante("p10", "p8"), self.kante("p6", "p9"), self.kante("p6", "p8")],
                                   {"6": ["A"], "10": ["A"], "8": ["B"], "9": ["B"]})
        self.assertEqual(erg[("A", "B")], [("6", "8"), ("6", "9"), ("10", "8")])


class Erzeugung(unittest.TestCase):
    def test_kurzform(self):
        self.assertEqual(zv.kurz("§§ 22 bis 25", ["22", "23", "24", "25"]), "§§ 22 bis 25")
        self.assertEqual(zv.kurz("§§ 27, 125, 126, 127, 128", ["27", "125"]), "§§ 27, 125, …")

    def test_lean_text_aus_beispiel(self):
        module = {"A": ("§ 6", ["6"]), "B": ("§§ 8, 9", ["8", "9"])}
        text = zv.lean_text(module, {"6": "NOR1", "8": "NOR2"}, {("A", "B"): [("6", "8")]}, "2026-01-01")
        self.assertIn('{ name := "A", bestimmungen := "§ 6", kurz := "§ 6", nor := "NOR1" }', text)
        self.assertIn('{ von := "A", nach := "B", anzahl := 1, beispiel := "§ 6 → § 8" }', text)
        self.assertIn("-- Fassung des Gesetzestextes: 2026-01-01", text)
        self.assertNotIn("Fassung des Gesetzestextes: 2026-01-01", zv.ohne_fassung(text))


class OhneZwischenspeicher(unittest.TestCase):
    """Der Pfad der CI: kein Zwischenspeicher, also keine Gesamtfassung der ZPO. Das Namensverzeichnis aus eingecheckten Dateien kennt die ZPO trotzdem."""

    def test_erzeugen_meldet_fehlende_gesamtfassung(self):
        with mock.patch.object(saetze, "cache_verzeichnisse", return_value=[]):
            with self.assertRaises(FileNotFoundError):
                zv.erzeugen()

    def test_pruefen_ueberspringt_mit_ausgang_2(self):
        with mock.patch.object(saetze, "cache_verzeichnisse", return_value=[]):
            self.assertEqual(zv.main(["--pruefen"]), 2)
            self.assertEqual(zv.main([]), 2)


class EingechecktDatei(unittest.TestCase):
    """Die erzeugte Datei passt zu den Modulen im Repository (ohne Zwischenspeicher prüfbar)."""

    def setUp(self):
        self.daten = zv.ZIEL.read_text(encoding="utf-8")
        self.namen = re.findall(r'\{ name := "([A-Za-z0-9]+)", bestimmungen', self.daten)

    def test_jedes_modul_der_daten_ist_eine_datei(self):
        for n in self.namen:
            self.assertTrue((ROOT / "AustrianLawLean" / "ZPO" / f"{n}.lean").exists(), n)

    def test_jedes_modul_mit_tabelle_steht_in_den_daten(self):
        folge, _ = zv.paragraphen_universum()
        erwartet = set(zv.module_und_paragraphen(folge))
        self.assertEqual(erwartet, set(self.namen),
                         "Neues oder entferntes ZPO-Modul mit Modultabelle: python3 tools/zpo_verweise.py ausführen (braucht die Gesamtfassung der ZPO im Zwischenspeicher)")

    def test_verweise_nennen_nur_module_der_daten(self):
        for a, b in re.findall(r'\{ von := "([A-Za-z0-9]+)", nach := "([A-Za-z0-9]+)"', self.daten):
            self.assertIn(a, self.namen)
            self.assertIn(b, self.namen)
            self.assertNotEqual(a, b)

    def test_diagramm_module_modellieren_nichts(self):
        self.assertFalse([n for n in self.namen if n.startswith("Diagramm")])


class Farben(unittest.TestCase):
    """Die Farben der Legende auf der Seite (`.farbe` in `site/style.css`) sind die Füllfarben der Knotenarten (`Knotenart.farbe` in `Grundlagen/Diagramm.lean`)."""

    def test_legende_gleich_knotenart(self):
        lean = (ROOT / "AustrianLawLean" / "Grundlagen" / "Diagramm.lean").read_text(encoding="utf-8")
        art = dict(re.findall(r'\| \.(\w+) => "(#[0-9a-f]{6})"', lean[lean.index("def Knotenart.farbe"):]))
        css = (ROOT / "site" / "style.css").read_text(encoding="utf-8")
        hell = dict(re.findall(r"--farbe-(\w+): light-dark\((#[0-9a-f]{6}),", css))
        erwartet = {"besteht": "erfuellt", "ausgeschlossen": "verletzt", "offen": "offen", "ungeregelt": "ende", "start": "anfang"}
        for name, knotenart in erwartet.items():
            self.assertEqual(hell[name], art[knotenart], name)


if __name__ == "__main__":
    unittest.main()
