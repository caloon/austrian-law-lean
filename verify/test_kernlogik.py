#!/usr/bin/env python3
"""Offline-Tests für verify/kernlogik.py (insbesondere Option-:=none-Ratchet, Issue #951)."""

from __future__ import annotations

import contextlib
import io
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "verify"))
import kernlogik  # noqa: E402


class TestKernlogikOptionNone(unittest.TestCase):
    def _baue_repo(self, basis: Path, lean_text: str, *, bool_bestand: dict | None = None, opt_bestand: dict | None = None) -> None:
        (basis / "AustrianLawLean" / "Test").mkdir(parents=True, exist_ok=True)
        (basis / "verify").mkdir(parents=True, exist_ok=True)
        (basis / "AustrianLawLean" / "Test" / "Mod.lean").write_text(lean_text, encoding="utf-8")
        (basis / "verify" / "bool_defaults.json").write_text(
            json.dumps(bool_bestand or {}, ensure_ascii=False, indent=1) + "\n", encoding="utf-8"
        )
        (basis / "verify" / "option_defaults.json").write_text(
            json.dumps(opt_bestand or {}, ensure_ascii=False, indent=1) + "\n", encoding="utf-8"
        )

    def _rufe_main(self, basis: Path, argv: list[str]) -> tuple[int, str]:
        alt = Path.cwd()
        out = io.StringIO()
        try:
            os.chdir(basis)
            with contextlib.redirect_stdout(out):
                rc = kernlogik.main(argv)
        finally:
            os.chdir(alt)
        return rc, out.getvalue()

    def test_harmlose_option_none_erlaubt(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._baue_repo(
                basis,
                "structure Fall where\n"
                "  -- Kommentar: flag : Option Bool := none\n"
                "  zustellung : Option Datum := none\n"
                "  ausnahme : Option Grund := none\n",
            )
            rc, out = self._rufe_main(basis, [])
            self.assertEqual(rc, 0, out)
            self.assertIn("0 Risiko-Option-none-Felder", out)
            self.assertIn("gesamt 2 in 1 Dateien", out)

    def test_option_bool_none_und_ziel_none_abgelehnt(self) -> None:
        for zeile in (
            "  flag : Option Bool := none\n",
            "  genanntesZiel : Option Ziel := none\n",
        ):
            with tempfile.TemporaryDirectory() as tmp:
                basis = Path(tmp)
                self._baue_repo(basis, f"structure Fall where\n{zeile}")
                rc, out = self._rufe_main(basis, [])
                self.assertEqual(rc, 1, out)
                self.assertIn("neue stille `Option … := none`-Voreinstellung", out)

    def test_option_ratchet_senken(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._baue_repo(
                basis,
                "structure Fall where\n  ziel : Option Ziel\n",
                opt_bestand={"AustrianLawLean/Test/Mod.lean": 1},
            )
            rc, out = self._rufe_main(basis, [])
            self.assertEqual(rc, 0, out)
            self.assertIn("Bestand kann gesenkt werden (verify/option_defaults.json)", out)

            rc2, out2 = self._rufe_main(basis, ["--aktualisieren"])
            self.assertEqual(rc2, 0, out2)
            self.assertEqual(json.loads((basis / "verify" / "option_defaults.json").read_text(encoding="utf-8")), {})


if __name__ == "__main__":
    unittest.main()
