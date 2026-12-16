#!/usr/bin/env python3
"""Offline-Tests für verify/pruefungen_formular_gate.py (Issue #903)."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "verify"))
import pruefungen_formular_gate as gate  # noqa: E402


class TestPruefungenFormularGate(unittest.TestCase):
    def _baue_repo(self, tmp: Path, dateien: dict[str, str]) -> None:
        (tmp / "site").mkdir(parents=True, exist_ok=True)
        seiten = []
        for idx, (rel, inhalt) in enumerate(dateien.items(), 1):
            p = tmp / rel
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(inhalt, encoding="utf-8")
            seiten.append({"name": f"p{idx}", "datei": rel})
        (tmp / "site" / "pruefungen.json").write_text(json.dumps({"seiten": seiten}), encoding="utf-8")

    def test_echtes_repo_gruen(self) -> None:
        fehler, hinweise = gate.pruefen(ROOT)
        self.assertEqual(fehler, [], fehler)
        self.assertEqual(hinweise, [], hinweise)

    def test_neue_seite_mit_param_ok_ohne_param_fehler(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            self._baue_repo(tmp, {
                "AustrianLawLean/Pruefungen/NeuGut.lean": "def formularText (e : Entwurf) : String := \"ok\"\n",
                "AustrianLawLean/Pruefungen/NeuSchlecht.lean": "def formularText : String := \"hand\"\n",
                "AustrianLawLean/Pruefungen/Alt.lean": "def formularText : String := \"alt\"\n",
            })
            fehler, hinweise = gate.pruefen(tmp, alt_bestand=frozenset({"AustrianLawLean/Pruefungen/Alt.lean"}))
            self.assertEqual(len(fehler), 1)
            self.assertIn("NeuSchlecht.lean", fehler[0])
            self.assertEqual(hinweise, [])

    def test_umgestellter_altfall_meldet_hinweis(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            self._baue_repo(tmp, {
                "AustrianLawLean/Pruefungen/Alt.lean": "def formularText (x : X) : String := \"ok\"\n",
            })
            fehler, hinweise = gate.pruefen(tmp, alt_bestand=frozenset({"AustrianLawLean/Pruefungen/Alt.lean"}))
            self.assertEqual(fehler, [])
            self.assertEqual(len(hinweise), 1)
            self.assertIn("ALT_BESTAND", hinweise[0])


if __name__ == "__main__":
    unittest.main()
