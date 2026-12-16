#!/usr/bin/env python3
"""Offline-Tests für tools/zitate.py (insbesondere Rechtssatz- und Entscheidungszitate, Issue #670)."""

from __future__ import annotations

import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import zitate  # noqa: E402


class TestZitateJudikaturOffline(unittest.TestCase):
    def _schreibe_dok(self, jud_dir: Path, eintrag: dict) -> None:
        dok_dir = jud_dir / "dok"
        dok_dir.mkdir(parents=True, exist_ok=True)
        (dok_dir / f"{eintrag['id']}.json").write_text(
            json.dumps(eintrag, ensure_ascii=False, indent=1) + "\n",
            encoding="utf-8",
        )

    def test_rechtssatz_ecli_und_dokumentnummer_werden_gefunden(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            jud_dir = basis / "judikatur"
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJR_19990101_OGH0002_0010OB00001_99A0000_001",
                    "dokumenttyp": "Rechtssatz",
                    "rs": ["RS0011273"],
                    "ecli": "ECLI:AT:OGH0002:1999:RS0011273",
                    "text": {
                        "Rechtssatz": 'Eine »sittenwidrige« Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist von Anfang an nichtig.'
                    },
                },
            )
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JWR_2020150005_20210101L01",
                    "dokumenttyp": "Rechtssatz",
                    "rs": [],
                    "ecli": "ECLI:AT:VWGH:2021:RA2020150005.L01",
                    "text": {
                        "Rechtssatz": "Die Ausnahmen des § 19 Abs. 2 UmgrStG sind im Gesetz taxativ aufgezählt und eng auszulegen."
                    },
                },
            )
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJT_20220510_OGH0002_0040OB00012_22X0000_000",
                    "dokumenttyp": "Entscheidungstext",
                    "rs": [],
                    "ecli": "",
                    "text": {
                        "Entscheidungstext": 'Der Oberste Gerichtshof hält an der "ständigen Rechtsprechung" zur Beweislastverteilung fest.'
                    },
                },
            )

            lean = basis / "Probe.lean"
            lean.write_text(
                "/-!\n"
                "* OGH RS0011273: „Eine ‚sittenwidrige‘ Vereinbarung im Sinne des § 879 Abs 1 ABGB ist von Anfang an nichtig.“\n"
                "* VwGH (`ECLI:AT:VWGH:2021:RA2020150005.L01`): „Die Ausnahmen des § 19 Abs. 2 UmgrStG […] eng auszulegen.“\n"
                "* OGH (`JJT_20220510_OGH0002_0040OB00012_22X0000_000`): „Der Oberste Gerichtshof hält an der ständigen Rechtsprechung zur Beweislastverteilung fest.“\n"
                "-/\n",
                encoding="utf-8",
            )
            puffer = io.StringIO()
            with contextlib.redirect_stdout(puffer):
                fehler = zitate.pruefen(lean, quellen_dir=basis / "leer", judikatur_dir=jud_dir)
            self.assertEqual(fehler, 0, puffer.getvalue())

    def test_verfaelschtes_rechtssatzzitat_wird_gemeldet(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            jud_dir = basis / "judikatur"
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJR_19990101_OGH0002_0010OB00001_99A0000_001",
                    "dokumenttyp": "Rechtssatz",
                    "rs": ["RS0011273"],
                    "ecli": "ECLI:AT:OGH0002:1999:RS0011273",
                    "text": {
                        "Rechtssatz": "Eine sittenwidrige Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist von Anfang an nichtig."
                    },
                },
            )
            lean = basis / "Falsch.lean"
            lean.write_text(
                "/-!\n"
                "* OGH RS0011273: „Eine sittenwidrige Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist stets voll wirksam.“\n"
                "-/\n",
                encoding="utf-8",
            )
            puffer = io.StringIO()
            with contextlib.redirect_stdout(puffer):
                fehler = zitate.pruefen(lean, quellen_dir=basis / "leer", judikatur_dir=jud_dir)
            self.assertEqual(fehler, 1)
            self.assertIn("nicht im RIS-Text gefunden (auch nicht in gespeicherter Rechtsprechung)", puffer.getvalue())


if __name__ == "__main__":
    unittest.main()
