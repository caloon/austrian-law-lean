#!/usr/bin/env python3
"""Offline-Tests für verify/pruefungen_formular_gate.py (Issue #903)."""

from __future__ import annotations

import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "verify"))
import pruefungen_formular_gate as gate  # noqa: E402

GUT = ('def formularText (titel : String) (e : Entwurf) : String :=\n'
       '  s!"{titel}: {e.ja} Ja"\n\n#eval IO.println (formularText "Titel" beispiel)\n')
ALT = 'def formularText : String := "alt"\n\n#eval IO.println formularText\n'
PFAD = "AustrianLawLean/Pruefungen/"


class TestPruefeText(unittest.TestCase):
    def art(self, text: str) -> str:
        return gate.pruefe_text(text)[0]

    def test_gut(self) -> None:
        self.assertEqual(self.art(GUT), "ok")

    def test_ein_parameter_ohne_titel(self) -> None:
        self.assertEqual(self.art('def formularText (e : Entwurf) : String := s!"{e.ja}"\n#eval formularText beispiel\n'), "ok")

    def test_parameterlos(self) -> None:
        self.assertEqual(self.art(ALT), "parameterlos")

    def test_ohne_typ_parameterlos(self) -> None:
        self.assertEqual(self.art('def formularText := "h"\n#eval IO.println formularText\n'), "parameterlos")

    def test_nur_scheinparameter_fehler(self) -> None:
        text = 'def formularText (_x : Unit) : String := "hand"\n#eval IO.println (formularText ())\n'
        self.assertEqual(self.art(text), "unbenutzt")

    def test_nur_titel_verwendet_fehler(self) -> None:
        text = 'def formularText (titel : String) (e : Entwurf) : String := titel ++ "hand"\n#eval formularText "t" beispiel\n'
        self.assertEqual(self.art(text), "unbenutzt")

    def test_parameter_nur_im_string_oder_kommentar_fehler(self) -> None:
        text = ('def formularText (e : Entwurf) : String :=\n  -- hier steht e\n  /- und e -/ "e hand {e}"\n'
                '#eval formularText beispiel\n')
        self.assertEqual(self.art(text), "unbenutzt")

    def test_parameter_in_interpolation_zaehlt(self) -> None:
        text = 'def formularText (e : Entwurf) : String := s!"a {if e.ok then "x" else "y"} b"\n#eval formularText beispiel\n'
        self.assertEqual(self.art(text), "ok")

    def test_def_im_kommentar_zaehlt_nicht(self) -> None:
        text = '-- def formularText (e : Entwurf) : String := e.text\n/- def formularText (e : Entwurf) : String := e.text -/\n'
        self.assertEqual(self.art(text), "fehlt")

    def test_def_im_string_zaehlt_nicht(self) -> None:
        self.assertEqual(self.art('def x : String := "\\ndef formularText (e : E) : String := e.t"\n'), "fehlt")

    def test_kommentar_mit_alter_definition_vor_parameterloser(self) -> None:
        text = '/-- def formularText (e : E) : String := e.t -/\ndef formularText : String := "h"\n'
        self.assertEqual(self.art(text), "parameterlos")

    def test_falscher_ergebnistyp(self) -> None:
        self.assertEqual(self.art('def formularText (e : E) : Nat := e.n\n#eval formularText x\n'), "parameterlos")

    def test_ohne_eval(self) -> None:
        self.assertEqual(self.art('def formularText (e : E) : String := e.t\n'), "ohne_eval")

    def test_eval_nur_mit_literal_oder_im_kommentar(self) -> None:
        kopf = 'def formularText (e : E) : String := e.t\n'
        self.assertEqual(self.art(kopf + '#eval IO.println (formularText ("hand"))\n'), "ohne_eval")
        self.assertEqual(self.art(kopf + '#eval IO.println "formularText beispiel"\n'), "ohne_eval")
        self.assertEqual(self.art(kopf + '-- #eval formularText beispiel\n'), "ohne_eval")
        self.assertEqual(self.art(kopf + '#eval IO.println (formularText x)\n'), "ok")

    def test_eval_ueber_mehrere_zeilen(self) -> None:
        text = 'def formularText (e : E) : String := e.t\n#eval IO.println\n  (formularText\n    { muster with ja := 1 })\n'
        self.assertEqual(self.art(text), "ok")

    def test_verschachtelter_kommentar(self) -> None:
        text = '/- aussen /- innen -/ noch aussen\ndef formularText : String := "h" -/\n' + GUT
        self.assertEqual(self.art(text), "ok")

    def test_zeichenliteral_mit_anfuehrungszeichen(self) -> None:
        text = "def formularText (e : E) : String := s!\"{e.t}\"\n#eval formularText x\ndef y := '\"'\n"
        self.assertEqual(self.art(text), "ok")


class TestPruefungenFormularGate(unittest.TestCase):
    def _baue_repo(self, tmp: Path, dateien: dict[str, str], json_dateien: list[str] | None = None) -> None:
        (tmp / "site").mkdir(parents=True, exist_ok=True)
        for rel, inhalt in dateien.items():
            p = tmp / rel
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(inhalt, encoding="utf-8")
        namen = list(dateien) if json_dateien is None else json_dateien
        seiten = [{"name": f"p{i}", "datei": rel} for i, rel in enumerate(namen, 1)]
        (tmp / "site" / "pruefungen.json").write_text(json.dumps({"seiten": seiten}), encoding="utf-8")

    def lauf(self, dateien: dict[str, str], alt: set[str] | None = None, json_dateien: list[str] | None = None):
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            self._baue_repo(tmp, dateien, json_dateien)
            return gate.pruefen(tmp, alt_bestand=frozenset(alt or ()))

    def test_echtes_repo_gruen(self) -> None:
        fehler, senkbar = gate.pruefen(ROOT)
        self.assertEqual((fehler, senkbar), ([], []))

    def test_neue_seite_mit_param_ok_ohne_param_fehler(self) -> None:
        fehler, senkbar = self.lauf(
            {PFAD + "NeuGut.lean": GUT, PFAD + "NeuSchlecht.lean": ALT, PFAD + "Alt.lean": ALT}, alt={PFAD + "Alt.lean"})
        self.assertEqual(len(fehler), 1)
        self.assertIn("NeuSchlecht.lean", fehler[0])
        self.assertEqual(senkbar, [])

    def test_umgehungen_sind_fehler(self) -> None:
        fehler, _ = self.lauf({
            PFAD + "A.lean": 'def formularText (_x : Unit) : String := "hand"\n#eval IO.println (formularText ())\n',
            PFAD + "B.lean": 'def formularText := "h"\n#eval IO.println formularText\n',
            PFAD + "C.lean": 'def formularText (e : E) : String := e.t\n',
        })
        self.assertEqual(len(fehler), 3, fehler)
        self.assertTrue(any("A.lean" in f and "Parameter" in f for f in fehler))
        self.assertTrue(any("B.lean" in f for f in fehler))
        self.assertTrue(any("C.lean" in f and "#eval" in f for f in fehler))

    def test_datei_fehlt(self) -> None:
        fehler, _ = self.lauf({PFAD + "Da.lean": GUT}, json_dateien=[PFAD + "Da.lean", PFAD + "Weg.lean"])
        self.assertEqual(len(fehler), 1)
        self.assertIn("Weg.lean", fehler[0])
        self.assertIn("fehlt", fehler[0])

    def test_formulartext_fehlt(self) -> None:
        fehler, _ = self.lauf({PFAD + "Leer.lean": "def x := 1\n"})
        self.assertEqual(len(fehler), 1)
        self.assertIn("`def formularText` fehlt", fehler[0])

    def test_umgestellter_altfall_ist_senkbar(self) -> None:
        fehler, senkbar = self.lauf({PFAD + "Alt.lean": GUT}, alt={PFAD + "Alt.lean"})
        self.assertEqual(fehler, [])
        self.assertEqual(len(senkbar), 1)
        self.assertIn("Alt.lean", senkbar[0])

    def test_alt_bestand_eintrag_ohne_json_ist_senkbar(self) -> None:
        fehler, senkbar = self.lauf({PFAD + "Da.lean": GUT}, alt={PFAD + "Gone.lean"})
        self.assertEqual(fehler, [])
        self.assertEqual(len(senkbar), 1)
        self.assertIn("Gone.lean", senkbar[0])
        self.assertIn("ALT_BESTAND", senkbar[0])

    def test_altfall_mit_schwachem_umbau_ist_fehler(self) -> None:
        schwach = 'def formularText (_x : Unit) : String := "hand"\n#eval IO.println (formularText ())\n'
        fehler, senkbar = self.lauf({PFAD + "Alt.lean": schwach}, alt={PFAD + "Alt.lean"})
        self.assertEqual(len(fehler), 1)
        self.assertEqual(senkbar, [])

    def test_ausgang_main(self) -> None:
        """Ausgang 1 bei Fehlern und bei „Bestand kann gesenkt werden“, Ausgang 0 sonst; Wurzel als Argument."""
        def haupt(dateien: dict[str, str], alt: set[str]) -> tuple[int, str]:
            with tempfile.TemporaryDirectory() as td:
                self._baue_repo(Path(td), dateien)
                err, out = io.StringIO(), io.StringIO()
                with contextlib.redirect_stderr(err), contextlib.redirect_stdout(out):
                    rc = gate.main([td], frozenset(alt))
                return rc, err.getvalue() + out.getvalue()

        rc, text = haupt({PFAD + "Alt.lean": GUT}, {PFAD + "Alt.lean"})
        self.assertEqual(rc, 1)
        self.assertIn("Bestand kann gesenkt werden", text)
        rc, _ = haupt({PFAD + "Alt.lean": ALT}, {PFAD + "Alt.lean"})
        self.assertEqual(rc, 0)
        rc, _ = haupt({PFAD + "Neu.lean": ALT}, set())
        self.assertEqual(rc, 1)


if __name__ == "__main__":
    unittest.main()
