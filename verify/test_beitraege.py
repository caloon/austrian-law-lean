"""Offline-Tests zu Aufgabenliste und Hall of Fame. Keine Rechtsauskunft. Siehe README."""

import io
import json
import sys
import unittest
import urllib.error
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

import beitraege  # noqa: E402


STAND = "2026-12-15T12:15:00+00:00"


class BeitraegeTest(unittest.TestCase):
    def test_alle_seiten_nur_angenommene_prs_von_konten(self):
        def pr(nr, konto, art="User", angenommen=True):
            return {"number": nr, "user": {"login": konto, "type": art} if konto else None,
                    "merged_at": "2026-12-01" if angenommen else None}

        erste = [pr(nr, "eins") for nr in range(100, 0, -1)]
        zweite = [pr(101, "zwei"), pr(102, "bot", "Bot"), pr(103, None), pr(104, "drei", angenommen=False),
                  pr(105, "ghost")]
        seiten = json.dumps([erste, zweite])
        with patch("subprocess.check_output", side_effect=[seiten, "[[]]"]) as abruf:
            daten = beitraege.abholen()
        self.assertEqual(daten["beitraege"], {"eins": list(range(1, 101)), "zwei": [101]})
        self.assertEqual(daten["aufgaben"], [])
        self.assertIn("--paginate", abruf.call_args_list[0].args[0])
        self.assertIn("keine Aufgaben freigegeben", beitraege.aufgabenliste(daten))

    def test_vergleich_ohne_reinen_zeitwechsel(self):
        alt = dict(stand=STAND, revision="a", aufgaben=[], beitraege={"a": [1]})
        for delta, erwartet in [({"stand": "2026-12-16T00:00+00:00"}, False), ({"revision": "b"}, True),
                                ({"aufgaben": [{"nr": 1}]}, True), ({"beitraege": {"a": [1, 2]}}, True)]:
            with self.subTest(delta=delta), patch("urllib.request.urlopen", return_value=io.BytesIO(json.dumps(alt).encode())):
                self.assertEqual(beitraege.geaendert({**alt, **delta}), erwartet)

    def test_erstveroeffentlichung_und_netzfehler(self):
        for code in (404, 503):
            with patch("urllib.request.urlopen", side_effect=urllib.error.HTTPError("url", code, "", {}, None)):
                if code == 404:
                    self.assertTrue(beitraege.geaendert({}))
                else:
                    with self.assertRaises(urllib.error.HTTPError):
                        beitraege.geaendert({})

    def test_aufgaben_auswahl_und_sichere_titel(self):
        aufgabe = dict(art="Lean", groesse="M", titel='Prüfe <script> & "Text"', prs=[])
        liste = [dict(aufgabe, nr=1, status="reserviert", konto="eins", bis=STAND),
                 dict(aufgabe, nr=2, status="eingereicht", konto="zwei"),
                 dict(aufgabe, nr=3, status="pr", prs=["Draft #5", "PR #6"]),
                 dict(aufgabe, nr=4, status="frei")]
        html = beitraege.aufgabenliste({"stand": STAND, "aufgaben": liste})
        self.assertIn("1 von 4 frei", html)
        self.assertLess(html.index("/issues/4"), html.index("/issues/1"))
        self.assertIn("Reserviert von @eins bis 15.12.2026, 12:15 UTC", html)
        self.assertIn("Eingereicht von @zwei", html)
        self.assertIn('/pull/5">Draft #5', html)
        self.assertIn('/pull/6">PR #6', html)
        self.assertEqual(html.count("data-issue="), 1)
        self.assertIn('data-issue="4" data-art="Lean" data-groesse="M"', html)
        self.assertNotIn("<script>", html)
        self.assertIn("&lt;script&gt; &amp;", html)
        # Art und Größe je Eintrag für den Filter auf der Seite; die Trefferzeile ist ohne JavaScript leer
        self.assertEqual(html.count('data-art="Lean" data-groesse="M"><div>'), 4)
        self.assertIn('<p class="aufgaben-treffer" role="status"></p>', html)
        for delta in [dict(prs=["PR #2"]), dict(status="unbekannt"), dict(nr=-1), dict(art="Test")]:
            with self.subTest(delta=delta), self.assertRaises(ValueError):
                beitraege.aufgabenliste({"stand": STAND, "aufgaben": [{**liste[-1], **delta}]})

    def test_anzahl_reihenfolge_und_beispiel(self):
        daten = {"stand": STAND, "beitraege": {"b": [8], "a": [9], "c": [3, 5]}}
        html = beitraege.uebersicht(daten)
        self.assertIn("4 angenommene Pull Requests", html)
        self.assertLess(html.index("@c"), html.index("@a"))
        self.assertLess(html.index("@a"), html.index("@b"))
        self.assertIn("/pull/5", html)
        self.assertIn("author%3Ac", html)
        self.assertIn("<b>1</b> PR</a>", html)

    def test_fehlerhafte_daten(self):
        for konten in ({}, {"a": [1], "b": [1]}, {"a": [-1]}, {'"': [1]}, {"a": [1], "b": []}):
            with self.subTest(konten=konten), self.assertRaises(ValueError):
                beitraege.uebersicht({"stand": STAND, "beitraege": konten})

    def test_zuordnung_der_beispiele(self):
        with patch.dict(beitraege.BEISPIELE, {"konto": (10, "Beispiel")}):
            with self.assertRaises(ValueError):
                beitraege.uebersicht({"stand": STAND, "beitraege": {"konto": [11]}})

    def test_stand_offline(self):
        with patch("subprocess.check_output", side_effect=AssertionError):
            daten = beitraege.stand_lesen()
            self.assertEqual(beitraege.uebersicht(daten).count('<li>'), len(daten["beitraege"]))


if __name__ == "__main__":
    unittest.main()
