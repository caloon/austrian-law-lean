#!/usr/bin/env python3
"""Offline-Tests für das Schreibziel des RIS-Zwischenspeichers (tools/zwischenspeicher.py).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek und git (im Gate über verify/check_sources.sh):
    python3 verify/test_zwischenspeicher.py

Geprüft wird an einem frisch angelegten Repo mit einem Worktree: Im Haupt-Checkout ist das Ziel der eigene
`.ris-cache`, im Worktree der des Haupt-Checkouts; `RIS_CACHE_SCHREIBEN` hat Vorrang; ohne git bleibt es beim eigenen.
Gelesen wird aus allen Zwischenspeichern, auch aus dem eigenen des Worktrees. Dazu, dass die Werkzeuge, die
schreiben, das Ziel aus diesem Modul nehmen (mit `RIS_CACHE_SCHREIBEN` auf ein Testverzeichnis und neu geladenen
Modulen, damit der Test auch im Haupt-Checkout und in der CI etwas unterscheidet).
"""
from __future__ import annotations

import importlib
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import zwischenspeicher as zs  # noqa: E402


def _git(cwd: Path, *args: str) -> None:
    subprocess.run(["git", "-c", "commit.gpgsign=false", *args], cwd=cwd, check=True, capture_output=True,
                   env={**os.environ, "GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@t", "GIT_COMMITTER_NAME": "t",
                        "GIT_COMMITTER_EMAIL": "t@t"})


class Schreibziel(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.basis = Path(self.tmp.name).resolve()
        self.haupt = self.basis / "haupt"
        self.haupt.mkdir()
        _git(self.haupt, "init", "-q")
        _git(self.haupt, "commit", "-q", "--allow-empty", "-m", "leer")
        self.wt = self.basis / "wt"
        _git(self.haupt, "worktree", "add", "-q", "-b", "nebenast", str(self.wt))
        self.alt = os.environ.pop("RIS_CACHE_SCHREIBEN", None)
        zs.haupt_checkout.cache_clear()

    def tearDown(self):
        if self.alt is not None:
            os.environ["RIS_CACHE_SCHREIBEN"] = self.alt
        else:
            os.environ.pop("RIS_CACHE_SCHREIBEN", None)
        zs.haupt_checkout.cache_clear()
        self.tmp.cleanup()

    def test_haupt_checkout_schreibt_in_eigenen(self):
        self.assertIsNone(zs.haupt_checkout(self.haupt))
        self.assertEqual(zs.schreibziel(self.haupt), self.haupt / ".ris-cache")

    def test_worktree_schreibt_in_den_des_haupt_checkouts(self):
        self.assertEqual(zs.haupt_checkout(self.wt).resolve(), self.haupt)
        self.assertEqual(zs.schreibziel(self.wt).resolve(), self.haupt / ".ris-cache")

    def test_umgebungsvariable_hat_vorrang(self):
        os.environ["RIS_CACHE_SCHREIBEN"] = str(self.basis / "anders")
        self.assertEqual(zs.schreibziel(self.wt), self.basis / "anders")

    def test_lesen_findet_auch_den_eigenen_des_worktrees(self):
        (self.wt / ".ris-cache").mkdir()
        (self.wt / ".ris-cache" / "NOR1.html").write_text("alt", encoding="utf-8")
        (self.haupt / ".ris-cache" / "gesetze").mkdir(parents=True)
        (self.haupt / ".ris-cache" / "gesetze" / "NOR2.json").write_text("{}", encoding="utf-8")
        self.assertEqual(zs.finde("NOR1.html", self.wt), self.wt / ".ris-cache" / "NOR1.html")
        self.assertEqual(zs.finde("gesetze/NOR2.json", self.wt).resolve(), self.haupt / ".ris-cache" / "gesetze" / "NOR2.json")
        self.assertIsNone(zs.finde("NOR3.html", self.wt))
        namen = [d.resolve() for d in zs.leseverzeichnisse(self.wt)]
        self.assertEqual(namen[:2], [(self.wt / ".ris-cache").resolve(), self.haupt / ".ris-cache"])

    def test_ohne_git_eigener(self):
        ohne = self.basis / "ohne"
        ohne.mkdir()
        self.assertIsNone(zs.haupt_checkout(ohne))
        self.assertEqual(zs.schreibziel(ohne), ohne / ".ris-cache")


class Werkzeuge(unittest.TestCase):
    def test_werkzeuge_nehmen_das_schreibziel(self):
        """Rückfallschutz: Kein Werkzeug darf das Ziel wieder selbst aus ROOT bilden."""
        import gesamtfassung
        import gesetze_gliederung
        import rechtsprechung
        import saetze
        import zitate
        alt = os.environ.get("RIS_CACHE_SCHREIBEN")
        with tempfile.TemporaryDirectory() as t:
            ziel = Path(t).resolve() / "ziel"
            os.environ["RIS_CACHE_SCHREIBEN"] = str(ziel)
            try:
                for m in (gesamtfassung, gesetze_gliederung, rechtsprechung, zitate):
                    importlib.reload(m)
                self.assertEqual(gesamtfassung.CACHE, ziel)
                self.assertEqual(zitate.CACHE, ziel)
                self.assertEqual(gesetze_gliederung.CACHE, ziel / "gesetze")
                self.assertEqual(rechtsprechung.EIGEN, ziel / "judikatur")
                self.assertIn(ziel, zs.leseverzeichnisse())
            finally:
                if alt is None:
                    os.environ.pop("RIS_CACHE_SCHREIBEN", None)
                else:
                    os.environ["RIS_CACHE_SCHREIBEN"] = alt
                for m in (gesamtfassung, gesetze_gliederung, rechtsprechung, zitate):
                    importlib.reload(m)
        quelle = (ROOT / "tools" / "saetze.py").read_text(encoding="utf-8")
        holen = quelle[quelle.index("def holen("):]
        holen = holen[:holen.index("\ndef ", 1)]
        self.assertIn("zwischenspeicher.schreibziel()", holen)
        self.assertNotIn(".ris-cache", holen.split('"""')[2])


if __name__ == "__main__":
    unittest.main()
