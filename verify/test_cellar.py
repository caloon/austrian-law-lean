#!/usr/bin/env python3
"""Offline-Tests für tools/cellar.py (Issue #505)."""

from __future__ import annotations

import contextlib
import io
import json
import sys
import tempfile
import unicodedata
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import cellar  # noqa: E402
import hoeflich  # noqa: E402


BEISPIEL_XHTML = """<?xml version="1.0" encoding="UTF-8"?>
<html xmlns="http://www.w3.org/1999/xhtml">
<head><title>VO (EU) 2021/782</title><style>.x{color:red}</style></head>
<body>
<script>ignoreMe();</script>
<p class="ti-art">Artikel 18</p>
<p>Erstattung und Weiterreise bei Verspätung.</p>
<p class="ti-art">Artikel 19</p>
<p class="sti-art">Fahrpreisentschädigung</p>
<p>(1) Ein Fahrgast hat Anspruch auf Entschädigung bei Verspätung.</p>
<p>(10) Das Eisenbahnunternehmen ist nicht zur Zahlung einer Entschädigung verpflichtet, wenn außergewöhn\u00adliche Umstände vorliegen.</p>
<p class="ti-art">Artikel 20</p>
<p>Hilfeleistung.</p>
<p>Geschehen zu Brüssel am 29. April 2021.</p>
</body>
</html>
"""


class TestCellarOffline(unittest.TestCase):
    def setUp(self) -> None:
        # Hermetisch: weder `.ris-cache` im Haupt-Checkout noch RIS_CACHE_DIRS dürfen den Test beeinflussen.
        p = mock.patch.object(cellar.zwischenspeicher, "finde", return_value=None)
        p.start()
        self.addCleanup(p.stop)

    def test_normalisiere_und_hash_stabilitaet(self) -> None:
        t1 = cellar.normalisiere(BEISPIEL_XHTML)
        self.assertNotIn("ignoreMe", t1)
        self.assertNotIn("color:red", t1)
        self.assertNotIn("\u00ad", t1)
        self.assertIn("außergewöhnliche Umstände", t1)
        self.assertEqual(t1, unicodedata.normalize("NFC", t1))

        # Andere Einrückung/Wrapper und NFD ergeben denselben Hash
        variante = unicodedata.normalize("NFD", BEISPIEL_XHTML.replace("<p>", "<p>   ").replace("</p>", "  </p>\n\n"))
        t2 = cellar.normalisiere(variante)
        self.assertEqual(t1, t2)
        self.assertEqual(cellar.berechne_hash(t1), cellar.berechne_hash(t2))

        # Ein geändertes Zeichen ändert den Hash
        geaendert = cellar.normalisiere(BEISPIEL_XHTML.replace("Hilfeleistung.", "Hilfeleistung!"))
        self.assertNotEqual(cellar.berechne_hash(t1), cellar.berechne_hash(geaendert))

    def test_schneide_artikel_und_ende(self) -> None:
        text = cellar.normalisiere(BEISPIEL_XHTML)
        art19 = cellar.schneide_artikel(text, "19")
        self.assertIn("Artikel 19", art19)
        self.assertIn("Fahrpreisentschädigung", art19)
        self.assertIn("außergewöhnliche Umstände", art19)
        self.assertNotIn("Artikel 18", art19)
        self.assertNotIn("Artikel 20", art19)

        art20 = cellar.schneide_artikel(text, "20")
        self.assertIn("Hilfeleistung.", art20)
        self.assertNotIn("Geschehen zu Brüssel", art20)

        with self.assertRaises(LookupError):
            cellar.schneide_artikel(text, "99")

    def test_hole_html_406_fallback_und_cache(self) -> None:
        aufrufe: list[tuple[str, dict[str, str]]] = []

        def fake_http_get(url: str, headers: dict[str, str]) -> bytes:
            aufrufe.append((url, dict(headers)))
            if headers.get("Accept") == "application/xhtml+xml":
                raise hoeflich.AbrufFehler("HTTP 406", url=url, status=406)
            return BEISPIEL_XHTML.encode("utf-8")

        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp)
            with mock.patch.object(cellar, "_http_get", side_effect=fake_http_get):
                roh1, url1, aus_cache1 = cellar.hole_html("32021R0782", cache_dir=cache)
                self.assertFalse(aus_cache1)
                self.assertEqual(url1, "https://publications.europa.eu/resource/celex/32021R0782")
                self.assertIn("Artikel 19", roh1)
                self.assertEqual(len(aufrufe), 2)
                self.assertEqual(aufrufe[0][1]["Accept"], "application/xhtml+xml")
                self.assertEqual(aufrufe[1][1]["Accept"], "text/html")

                # Zweiter Aufruf bedient sich aus dem Cache
                roh2, _url2, aus_cache2 = cellar.hole_html("32021R0782", cache_dir=cache)
                self.assertTrue(aus_cache2)
                self.assertEqual(roh1, roh2)
                self.assertEqual(len(aufrufe), 2)

    def test_cli_art_und_json_offline(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp)
            out = io.StringIO()
            with (
                mock.patch.object(cellar, "CACHE_DIR", cache),
                mock.patch.object(cellar, "_http_get", return_value=BEISPIEL_XHTML.encode("utf-8")),
                contextlib.redirect_stdout(out),
            ):
                rc = cellar.main(["32021R0782", "--art", "19", "--json", "--heute", "2026-12-16"])
            self.assertEqual(rc, 0)
            daten = json.loads(out.getvalue())
            self.assertEqual(daten["celex"], "32021R0782")
            self.assertEqual(daten["artikel"], "19")
            self.assertEqual(daten["hash_art"], "eu-text-v1")
            self.assertTrue(daten["hash"].startswith("sha256:"))
            self.assertTrue(daten["artikel_hash"].startswith("sha256:"))
            self.assertIn("Fahrpreisentschädigung", daten["text"])

    def test_ungueltige_celex_abgelehnt(self) -> None:
        for falsch in ("../etc/passwd", "x..y.z", "3202R0782", "32021r0782", "32021R0782/x"):
            with self.assertRaises(ValueError, msg=falsch):
                cellar.validiere_celex(falsch)
        for richtig in ("32021R0782", "32016R0679", "32003L0088", "62019CJ0311", "32016R0679R(01)"):
            self.assertEqual(cellar.validiere_celex(richtig), richtig)

    def test_sprache_validiert_kein_pfad_ausserhalb(self) -> None:
        self.assertEqual(cellar.validiere_sprache(" ENG "), "eng")
        self.assertEqual(cellar.validiere_sprache(""), "deu")
        for falsch in ("/../../../escaped", "../x", "de/en", "deutsch", "d", "d e"):
            with self.assertRaises(ValueError, msg=falsch):
                cellar.validiere_sprache(falsch)
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp) / "cache"
            with mock.patch.object(cellar, "_http_get", return_value=BEISPIEL_XHTML.encode("utf-8")) as http:
                with self.assertRaises(ValueError):
                    cellar.hole_html("32021R0782", sprache="/../../../escaped", cache_dir=basis)
                http.assert_not_called()
            self.assertEqual(list(Path(tmp).rglob("*.html")), [])
            err = io.StringIO()
            with contextlib.redirect_stderr(err):
                rc = cellar.main(["32021R0782", "--sprache", "../x"])
            self.assertEqual(rc, 1)
            self.assertIn("Ungültige Sprache", err.getvalue())

    def test_unplausible_antwort_nicht_gecacht(self) -> None:
        for body in (b"", b"<html><body><p>Fehler 500</p></body></html>", b"\xff\xfe Artikel"):
            with tempfile.TemporaryDirectory() as tmp:
                cache = Path(tmp)
                with mock.patch.object(cellar, "_http_get", return_value=body):
                    with self.assertRaises(ValueError, msg=body):
                        cellar.hole_html("32021R0782", cache_dir=cache)
                self.assertEqual(list(cache.iterdir()), [])

    def test_schreiben_atomar_ohne_tmp_reste(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp) / "neu"
            with mock.patch.object(cellar, "_http_get", return_value=BEISPIEL_XHTML.encode("utf-8")):
                cellar.hole_html("32021R0782", cache_dir=cache)
            self.assertEqual([p.name for p in cache.iterdir()], ["32021R0782_deu.html"])
            with mock.patch.object(cellar.os, "replace", side_effect=OSError("kaputt")):
                with self.assertRaises(OSError):
                    cellar._schreibe_atomar(cache / "x.html", "inhalt")
            self.assertEqual([p.name for p in cache.iterdir()], ["32021R0782_deu.html"])

    def test_cli_oserror_ohne_traceback(self) -> None:
        err = io.StringIO()
        with (
            mock.patch.object(cellar, "hole_html", side_effect=PermissionError("kein Zugriff")),
            contextlib.redirect_stderr(err),
        ):
            rc = cellar.main(["32021R0782"])
        self.assertEqual(rc, 1)
        self.assertIn("kein Zugriff", err.getvalue())

    def test_404_fallback_und_eugh_plausibilitaet(self) -> None:
        """Ältere EU-Akte (z. B. 32003L0088) liefern bei application/xhtml+xml HTTP 404 und erst bei text/html 200;
        EuGH-Urteile (6…CJ…) enthalten „Urteil“/„Gerichtshof“ statt „Artikel“."""
        eugh_html = "<html><body><h1>URTEIL DES GERICHTSHOFS</h1><p>Rn 51: Verbraucher nach Art. 2 Buchst. b.</p></body></html>"
        aufrufe: list[str] = []

        def fake_get(url: str, headers: dict[str, str]) -> bytes:
            aufrufe.append(headers["Accept"])
            if headers["Accept"] == "application/xhtml+xml":
                raise hoeflich.AbrufFehler("HTTP 404", url=url, status=404)
            return eugh_html.encode("utf-8")

        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp)
            with mock.patch.object(cellar, "_http_get", side_effect=fake_get):
                roh, _url, aus_cache = cellar.hole_html("62021CJ0570", cache_dir=cache)
        self.assertFalse(aus_cache)
        self.assertEqual(aufrufe, ["application/xhtml+xml", "text/html"])
        self.assertIn("GERICHTSHOFS", roh)

    def test_plausibel_nach_sektor(self) -> None:
        """Wörter aus dem Entscheidungskopf zählen nur bei Rechtsprechung (Sektor 6), nicht bei Rechtsakten."""
        fehlerseite = "We are sorry. In order to continue, please enable cookies."
        self.assertFalse(cellar.plausibel("32003L0088", fehlerseite))
        self.assertTrue(cellar.plausibel("32003L0088", "Artikel 1 Gegenstand"))
        self.assertTrue(cellar.plausibel("62021CJ0570", "URTEIL DES GERICHTSHOFS"))
        self.assertFalse(cellar.plausibel("62021CJ0570", "Seite nicht gefunden"))


if __name__ == "__main__":
    unittest.main()
