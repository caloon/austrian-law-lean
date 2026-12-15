"""Offline-Tests für die Aufgabenliste. Keine Rechtsauskunft. Siehe README."""

import io
import json
import subprocess
import sys
import unittest
from contextlib import redirect_stderr, redirect_stdout
from datetime import datetime, timedelta, timezone
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

import aufgaben  # noqa: E402

START = datetime(2026, 12, 15, 10, tzinfo=timezone.utc)
ISSUE = dict(number=123, title="Quellen prüfen", state="open", locked=False, assignees=[], labels=[{"name": "agent-ready"}],
             body="Aufgabe: Recherche S\r\n\r\nFrage")


def kommentar(nr, konto, text, stunden=0):
    return dict(id=nr, user=dict(id=konto, login=f"konto{konto}"), body=text,
                created_at=(START + timedelta(hours=stunden)).strftime("%Y-%m-%dT%H:%M:%SZ"))


class AufgabenTest(unittest.TestCase):
    def test_vorlage_und_freigabe(self):
        vorlage = (ROOT / ".github/ISSUE_TEMPLATE/aufgabe.md").read_text(encoding="utf-8")
        _, kopf, inhalt = vorlage.split("---", 2)
        self.assertNotIn("agent-ready", kopf)
        self.assertEqual(aufgaben.auftrag(dict(ISSUE, body=inhalt)), ("Recherche", "S"))
        for aenderung in (dict(labels=[{"name": "help wanted"}]), dict(locked=True),
                          dict(state="closed"), dict(assignees=[1]), dict(pull_request={}),
                          dict(body=None), dict(body="Aufgabe: Review"), dict(body="Aufgabe: Lean XL"),
                          dict(body="Text\nAufgabe: Recherche S"), dict(body="Aufgabe: Code M")):
            with self.subTest(aenderung=aenderung):
                self.assertIsNone(aufgaben.auftrag(dict(ISSUE, **aenderung)))

    def test_gleichzeitige_uebernahme_und_fremde_kommentare(self):
        k = [kommentar(2, 2, "/claim"), kommentar(1, 1, "/claim\r\nDetails"),
             kommentar(3, 2, "/release", 1), kommentar(4, 2, "/submit", 2),
             kommentar(5, 1, "Beispiel\n/release", 3), kommentar(6, 1, "/claim", 23)]
        self.assertEqual(aufgaben.beschreibung(aufgaben.ansage(k, START + timedelta(hours=71))), "@konto1 bis 2026-12-18T10:00:00+00:00")
        self.assertEqual(aufgaben.ansage(k, START + timedelta(hours=72)), {"status": "frei"})

    def test_freigabe_ohne_warteliste(self):
        k = [kommentar(1, 1, "/claim"), kommentar(2, 2, "/claim"), kommentar(3, 1, "/release\nTeilergebnis")]
        self.assertEqual(aufgaben.ansage(k, START), {"status": "frei"})
        k.append(kommentar(4, 2, "/claim"))
        self.assertEqual(aufgaben.ansage(k, START)["konto"], "konto2")

    def test_abgabe_nur_bei_aktiver_reservierung(self):
        k = [kommentar(1, 1, "/claim"), kommentar(2, 1, "/submit", 72)]
        self.assertEqual(aufgaben.ansage(k, START + timedelta(hours=72)), {"status": "frei"})
        k.extend([kommentar(3, 2, "/claim", 72), kommentar(4, 2, "/submit\nBeleg", 73),
                  kommentar(5, 3, "/claim", 150)])
        self.assertEqual(aufgaben.ansage(k, START + timedelta(hours=151)),
                         {"status": "eingereicht", "konto": "konto2"})

    def test_auswahl_und_alle_seiten(self):
        issues = [[dict(ISSUE, number=12)], [ISSUE]]
        kommentare = [[kommentar(1, 1, "/claim")], [kommentar(2, 1, "/submit")]]
        ausgabe = io.StringIO()
        with patch.object(sys, "argv", ["aufgaben.py", "--issue", "123", "--art", "Recherche", "--groesse", "S"]), \
                patch.object(subprocess, "check_output", side_effect=[json.dumps(issues), "[[]]", json.dumps(kommentare)]) as gh, \
                redirect_stdout(ausgabe):
            aufgaben.main()
        self.assertEqual(gh.call_count, 3)
        for aufruf in gh.call_args_list:
            befehl = aufruf.args[0]
            self.assertIn("--paginate", befehl)
            self.assertIn("--slurp", befehl)
            self.assertEqual(befehl[befehl.index("--method") + 1], "GET")
        self.assertIn("/issues/123  Recherche S  eingereicht von @konto1", ausgabe.getvalue())

    def test_freie_aufgaben_nach_art_und_groesse(self):
        issues = [ISSUE, dict(ISSUE, number=124, body="Aufgabe: Lean S"),
                  dict(ISSUE, number=125, body="Aufgabe: Recherche L"), dict(ISSUE, number=126)]
        abgegeben = [kommentar(1, 1, "/claim"), kommentar(2, 1, "/submit\nBeleg")]
        ausgabe = io.StringIO()
        with patch.object(sys, "argv", ["aufgaben.py", "--frei", "--art", "Recherche", "--groesse", "S"]), \
                patch.object(aufgaben, "seiten", side_effect=[issues, [], abgegeben, []]), redirect_stdout(ausgabe):
            aufgaben.main()
        self.assertEqual(ausgabe.getvalue().splitlines()[0],
                         f"https://github.com/{aufgaben.REPO}/issues/126  Recherche S  keine strukturierte Ansage")

    def test_draft_und_review_auch_nach_ablauf_der_ansage(self):
        prs = [dict(title="Refs #123", body="Refs #123 und #124", draft=True, number=10),
               dict(title="Review", body="Fixes #123", draft=False, number=11)]
        self.assertEqual(aufgaben.verweise(prs), {123: ["Draft #10", "PR #11"], 124: ["Draft #10"]})
        ausgabe = io.StringIO()
        with patch.object(sys, "argv", ["aufgaben.py", "--frei"]), redirect_stdout(ausgabe), \
                patch.object(aufgaben, "seiten", side_effect=[[ISSUE], prs, []]):
            aufgaben.main()
        self.assertNotIn("/issues/123", ausgabe.getvalue())

    def test_gemeinsamer_stand_ohne_kommentartexte(self):
        prs = [dict(title="Refs #123", body=None, draft=True, number=10)]
        with patch.object(aufgaben, "seiten", side_effect=[[ISSUE, dict(ISSUE, number=124)], prs, [],
                                                         [kommentar(1, 1, "Freitext")]]):
            liste = aufgaben.liste()
        self.assertEqual([a["status"] for a in liste], ["pr", "frei"])
        self.assertNotIn("Freitext", json.dumps(liste))
        self.assertNotIn("body", json.dumps(liste))

    def test_fehler_zeigt_keine_teilweise_liste(self):
        ausgabe = io.StringIO()
        with patch.object(sys, "argv", ["aufgaben.py"]), redirect_stdout(ausgabe), redirect_stderr(io.StringIO()), \
                patch.object(aufgaben, "seiten", side_effect=[[ISSUE, dict(ISSUE, number=456)], [], [], OSError()]), \
                self.assertRaises(SystemExit) as fehler:
            aufgaben.main()
        self.assertEqual(fehler.exception.code, 1)
        self.assertEqual(ausgabe.getvalue(), "")


if __name__ == "__main__":
    unittest.main()
