#!/usr/bin/env python3
"""Tests für tools/stand_daten.py (Rechtsstand je Gesetz in `stand/`), offline.

* Laden und Speichern des echten Stands ändert keine Datei (Byte-Gleichheit, Rundweg).
* `speichern` schreibt nur die Datei des geänderten Gesetzes; eine neue Norm eines neuen Gesetzes bekommt eine eigene Datei,
  eine Datei ohne Einträge verschwindet.
* Ein anderer Kurzname behält den Dateinamen (Zuordnung über Land und Gesetzesnummer im Kopf der Datei).
* Gleiche Gesetzesnummer in zwei Ländern: zwei Dateien.
* `pruefen` meldet ein altes stand.json und eine Norm in der Datei eines anderen Gesetzes.
* `laden_rev` liest den Stand aus git, auch aus einer Revision mit dem alten stand.json.
"""
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402


def norm(kurz, gnr, nummer, nor, land=None):
    n = {"kurz": kurz, "gesetzesnummer": gnr, "art": "§", "nummer": nummer, "dokumentnummer": nor, "dateien": []}
    if land:
        n = {"land": land, **n}
    return n


class SpeichernTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp())

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def kopie(self) -> Path:
        """Kopie des echten Stands, geordnet (ein falsch abgelegter Eintrag meldet `pruefen` in check_sources.sh)."""
        shutil.copytree(ROOT / "stand", self.tmp / "stand")
        stand_daten.speichern(stand_daten.laden(self.tmp), self.tmp)
        return self.tmp

    def test_rundweg_echter_stand(self):
        if stand_daten.pruefen(ROOT):
            self.skipTest("stand/ nicht in Ordnung; das meldet stand_daten.py pruefen")
        w = self.kopie()
        vorher = {f.name: f.read_bytes() for f in (w / "stand").glob("*.json")}
        self.assertEqual(stand_daten.speichern(stand_daten.laden(w), w), [])
        self.assertEqual({f.name: f.read_bytes() for f in (w / "stand").glob("*.json")}, vorher)
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_nur_geaenderte_datei(self):
        w = self.kopie()
        d = stand_daten.laden(w)
        abgb = next(n for n in d["normen"] if n.get("kurz") == "ABGB")
        abgb["dateien"] = sorted(set(abgb.get("dateien", [])) | {"AustrianLawLean/X.lean"})
        self.assertEqual(stand_daten.speichern(d, w), ["ABGB-10001622.json"])
        d["normen"].append(norm("NeuG", "29999999", "1", "NOR99999991"))
        self.assertEqual(stand_daten.speichern(d, w), ["NeuG-29999999.json"])
        d["normen"] = [n for n in d["normen"] if n.get("gesetzesnummer") != "29999999"]
        self.assertEqual(stand_daten.speichern(d, w), ["NeuG-29999999.json"])
        self.assertFalse((w / "stand" / "NeuG-29999999.json").exists())

    def test_kurzname_geaendert_behaelt_datei(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("AltG", "20000001", "1", "NOR1")]}
        stand_daten.speichern(d, w / "stand")
        d["normen"][0]["kurz"] = "NeuG"
        self.assertEqual(stand_daten.speichern(d, w / "stand"), ["AltG-20000001.json"])
        self.assertEqual(sorted(f.name for f in (w / "stand").glob("*.json")), ["AltG-20000001.json", "kopf.json"])
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_gleiche_nummer_zwei_laender(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("JSchG", "20000130", "1", "LOO1", "Oberösterreich"),
                                                norm("JSchG", "20000130", "2", "LWI1", "Wien")]}
        stand_daten.speichern(d, w / "stand")
        namen = sorted(f.name for f in (w / "stand").glob("*.json"))
        self.assertEqual(len(namen), 3, namen)
        geladen = stand_daten.laden(w)
        self.assertEqual(sorted(n["dokumentnummer"] for n in geladen["normen"]), ["LOO1", "LWI1"])
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_pruefen_findet_fehler(self):
        w = self.kopie()
        (w / "stand.json").write_text("{}\n", encoding="utf-8")
        self.assertTrue(any("stand.json gibt es nicht mehr" in f for f in stand_daten.pruefen(w)))
        (w / "stand.json").unlink()
        abgb = json.loads((w / "stand" / "ABGB-10001622.json").read_text(encoding="utf-8"))
        stgb_pfad = w / "stand" / "StGB-10002296.json"
        stgb = json.loads(stgb_pfad.read_text(encoding="utf-8"))
        stgb["normen"].append(abgb["normen"][0])
        stgb_pfad.write_text(stand_daten.formatieren(stgb), encoding="utf-8")
        self.assertTrue(any("Einträge gehören in andere Dateien" in f for f in stand_daten.pruefen(w)))


class LadenRevTest(unittest.TestCase):
    def test_alt_und_neu(self):
        with tempfile.TemporaryDirectory() as t:
            w = Path(t)

            def git(*a):
                subprocess.run(["git", "-C", str(w), *a], check=True, capture_output=True)
            git("init", "-q")
            git("config", "user.email", "t@example.invalid")
            git("config", "user.name", "Test")
            alt = {"stand": "2026-01-01", "normen": [norm("AltG", "20000001", "1", "NOR1")]}
            (w / "stand.json").write_text(stand_daten.formatieren(alt), encoding="utf-8")
            git("add", "-A")
            git("commit", "-qm", "alt")
            (w / "stand.json").unlink()
            neu = {"stand": "2026-02-01", "normen": [norm("AltG", "20000001", "2", "NOR2")]}
            stand_daten.speichern(neu, w / "stand")
            git("add", "-A")
            git("commit", "-qm", "neu")
            self.assertEqual(stand_daten.laden_rev("HEAD~1", w)["normen"], alt["normen"])
            self.assertEqual(stand_daten.laden_rev("HEAD", w)["normen"], neu["normen"])
            self.assertEqual(stand_daten.laden_rev("HEAD", w)["stand"], "2026-02-01")


if __name__ == "__main__":
    unittest.main()
