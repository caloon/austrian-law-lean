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
                "  ausnahme : Option Grund := none\n"
                "  massnahmeBeginn : Option Datum := none\n",
            )
            rc, out = self._rufe_main(basis, [])
            self.assertEqual(rc, 0, out)
            self.assertIn("0 Risiko-Option-none-Felder", out)
            self.assertIn("gesamt 3 in 1 Dateien", out)

    def test_option_bool_none_und_risikofelder_none_abgelehnt(self) -> None:
        for zeile in (
            "  flag : Option Bool := none\n",
            "  genanntesZiel : Option Ziel := none\n",
            "  geburt : Option Datum := none\n",
            "  begehrt : Option Nat := none\n",
            "  beginnGegenGesellschaft : Option Datum := none\n",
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

    def test_umgehungen_werden_erkannt(self) -> None:
        """Zeilenumbruch vor `:=`, `.none`, `Option.none`, mehrzeilige Felder, Leerraum in Klammern."""
        faelle = {
            "umbruch": "  a : Option Bool\n    := none\n",
            "punkt_none": "  a : Option Bool := .none\n",
            "option_none": "  a : Option Bool := Option.none\n",
            "klammer": "  a : Option (Bool) := none\n",
            "klammer_leerraum": "  a : Option ( Bool ) :=   none\n",
            "ziel_mehrzeilig": "  zielVorgabe : Option\n    Ziel := none\n",
            "ziel_punkt_none": "  zielX : Option Nat :=\n    .none\n",
        }
        for name, zeile in faelle.items():
            with self.subTest(name), tempfile.TemporaryDirectory() as tmp:
                basis = Path(tmp)
                self._baue_repo(basis, f"structure Fall where\n{zeile}")
                rc, out = self._rufe_main(basis, [])
                self.assertEqual(rc, 1, out)
                self.assertIn("neue stille `Option … := none`-Voreinstellung", out)

    def test_anstieg_in_gelisteter_datei_ist_fehler(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._baue_repo(
                basis,
                "structure Fall where\n  a : Option Bool := none\n  b : Option Bool := none\n",
                opt_bestand={"AustrianLawLean/Test/Mod.lean": 1},
            )
            rc, out = self._rufe_main(basis, [])
            self.assertEqual(rc, 1, out)
            self.assertIn("2", out)
            # --aktualisieren verweigert bei Fehlern und lässt den Bestand unverändert
            rc2, _ = self._rufe_main(basis, ["--aktualisieren"])
            self.assertEqual(rc2, 1)
            self.assertEqual(
                json.loads((basis / "verify" / "option_defaults.json").read_text(encoding="utf-8")),
                {"AustrianLawLean/Test/Mod.lean": 1},
            )

    def test_gleicher_bestand_besteht(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._baue_repo(
                basis,
                "structure Fall where\n  a : Option Bool := none\n",
                opt_bestand={"AustrianLawLean/Test/Mod.lean": 1},
            )
            rc, out = self._rufe_main(basis, [])
            self.assertEqual(rc, 0, out)


if __name__ == "__main__":
    unittest.main()
