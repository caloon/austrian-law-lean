#!/usr/bin/env python3
"""Offline-Tests für tools/richtlinien.py, tools/richtlinien_findok.py und quellen/richtlinien/.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_richtlinien.py
"""

from __future__ import annotations

import contextlib
import io
import json
import os
import re
import sys
import tempfile
import unicodedata
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
FIXTURES = ROOT / "verify" / "fixtures" / "richtlinien"
sys.path.insert(0, str(ROOT / "tools"))

import richtlinien  # noqa: E402
import richtlinien_findok as findok  # noqa: E402


class TestNormalisierungUndSchnitt(unittest.TestCase):
    def setUp(self) -> None:
        self.html_alt = (FIXTURES / "kapitel_beispiel.html").read_text(encoding="utf-8")
        self.html_neu = (FIXTURES / "kapitel_beispiel_neue_fassung.html").read_text(encoding="utf-8")

    def test_schneide_randzahl_ignoriert_rz_anker_in_href(self) -> None:
        """Ein Verweis `href="...#RZ_6642"` darf die Randzahl 100 nicht vorzeitig abschneiden."""
        roh = findok.schneide_randzahl(self.html_alt, "100")
        self.assertIn("§&nbsp;30 EStG 1988", roh.replace("&sect;", "§"))
        self.assertIn("Zweiter Punkt", roh)
        self.assertNotIn("Kurzer Satz", roh)
        self.assertNotIn("RZ_100a", roh)

    def test_schneide_randzahl_endet_an_ueberschrift_und_dateiende(self) -> None:
        roh_100a = findok.schneide_randzahl(self.html_alt, "100a")
        self.assertIn("Kurzer Satz", roh_100a)
        self.assertNotIn("N&auml;chster Abschnitt", roh_100a)
        self.assertNotIn("Randzahl 101", roh_100a)

        roh_101 = findok.schneide_randzahl(self.html_alt, "101")
        self.assertIn("Randzahl 101", roh_101)

    def test_schneide_randzahl_unbekannt_meldet_fehler(self) -> None:
        with self.assertRaises(LookupError):
            findok.schneide_randzahl(self.html_alt, "9999z")

    def test_normalisiere_entfernt_deleted_spans_entities_und_linkparameter(self) -> None:
        roh = findok.schneide_randzahl(self.html_alt, "100")
        text = findok.normalisiere(roh)
        self.assertNotIn("Berufungsverfahren", text)
        self.assertNotIn("(alt)", text)
        self.assertNotIn("gueltig=", text)
        self.assertNotIn("20230331", text)
        self.assertIn("Im Beschwerdeverfahren gilt für Veräußerungen (siehe Rz 6642) § 30 EStG 1988.", text)
        self.assertIn("Erster Punkt - Alt- und Neuvermögen", text)
        self.assertIn("Zweiter Punkt mit § 27 EStG 1988", text)
        # Keine doppelten Leerzeichen, kein weiches Trennzeichen, NFC
        self.assertNotIn("  ", text)
        self.assertNotIn("\u00ad", text)
        self.assertEqual(text, unicodedata.normalize("NFC", text))

    def test_normalisiere_unicode_nfc_und_bare_gueltig_parameter(self) -> None:
        nfd = unicodedata.normalize("NFD", "<p>Veräußerung mit <script>bad()</script>Hinweis</p>")
        nfc = unicodedata.normalize("NFC", "<p>Veräußerung mit Hinweis</p>")
        self.assertEqual(findok.normalisiere(nfd), findok.normalisiere(nfc))
        self.assertEqual(
            findok.berechne_hash(findok.normalisiere(nfd)),
            findok.berechne_hash(findok.normalisiere(nfc)),
        )
        # Auch bare URL-Parameter mit gueltig=... im Text bleiben neutral
        u1 = findok.normalisiere("Verweis https://findok.bmf.gv.at/findok/ilink?bereich=RL&gueltig=20230331&id=1")
        u2 = findok.normalisiere("Verweis https://findok.bmf.gv.at/findok/ilink?bereich=RL&gueltig=20260421&id=1")
        self.assertEqual(u1, u2)
        self.assertNotIn("gueltig=", u1)

    def test_hash_stabilitaet_ueber_fassungen_und_nachbaraenderung(self) -> None:
        """Geänderte `gueltig=`-Parameter, andere `deleted`-Spans, Leerraum und eine geänderte
        Nachbar-Rz dürfen den Hash unveränderter Randzahlen nicht verändern; eine inhaltliche
        Änderung (Rz 101) muss den Hash ändern."""
        for rz in ("100", "100a"):
            t_alt = findok.normalisiere(findok.schneide_randzahl(self.html_alt, rz))
            t_neu = findok.normalisiere(findok.schneide_randzahl(self.html_neu, rz))
            self.assertEqual(t_alt, t_neu, f"Textabweichung in unveränderter Rz {rz}")
            h_alt = findok.berechne_hash(t_alt)
            h_neu = findok.berechne_hash(t_neu)
            self.assertEqual(h_alt, h_neu, f"Hash-Instabilität in unveränderter Rz {rz}")
            self.assertRegex(h_alt, r"^sha256:[0-9a-f]{64}$")

        h_101_alt = findok.berechne_hash(findok.normalisiere(findok.schneide_randzahl(self.html_alt, "101")))
        h_101_neu = findok.berechne_hash(findok.normalisiere(findok.schneide_randzahl(self.html_neu, "101")))
        self.assertNotEqual(h_101_alt, h_101_neu)


class TestTocUndRandzahlBereiche(unittest.TestCase):
    def test_rz_schluessel_und_bereiche(self) -> None:
        self.assertLess(findok.rz_schluessel("6103"), findok.rz_schluessel("6103a"))
        self.assertLess(findok.rz_schluessel("6103a"), findok.rz_schluessel("6103e"))
        self.assertLess(findok.rz_schluessel("6103f"), findok.rz_schluessel("6104"))
        # In den EStR 2000 liegt (Rz 6178aa - 6178z): lexikografische Suffixordnung
        self.assertLess(findok.rz_schluessel("6178aa"), findok.rz_schluessel("6178z"))

        self.assertTrue(findok.rz_im_bereich("6103e", "(Rz 6103 - 6103f)")[0])
        self.assertFalse(findok.rz_im_bereich("6103g", "(Rz 6103 - 6103f)")[0])
        self.assertTrue(findok.rz_im_bereich("6644", "(Rz 6644)")[0])
        self.assertFalse(findok.rz_im_bereich("6643", "(Rz 6644)")[0])
        self.assertTrue(findok.rz_im_bereich("6178m", "(Rz 6178aa - 6178z)")[0])

        with self.assertRaises(ValueError):
            findok.rz_schluessel("abc")

    def test_suche_kapitel_bevorzugt_tiefsten_nicht_geloeschten_knoten(self) -> None:
        toc = json.loads((FIXTURES / "toc_estr2000.json").read_text(encoding="utf-8"))
        ueb = toc["inhaltsdokumentData"]["ueberschriften"]
        treffer = findok.suche_kapitel_fuer_rz(ueb, "100a")
        self.assertIsNotNone(treffer)
        self.assertEqual(treffer["segmentId"], "seg-100")
        self.assertEqual(treffer["linkText"], "1.1 Beispielabschnitt")

        krypto = findok.suche_kapitel_fuer_rz(ueb, "6178b")
        self.assertIsNotNone(krypto)
        self.assertEqual(krypto["segmentId"], "seg-krypto")


class TestHoeflichkeitUndCache(unittest.TestCase):
    def setUp(self) -> None:
        findok.reset_status()

    def tearDown(self) -> None:
        findok.reset_status()

    def test_http_get_user_agent_pause_und_limit(self) -> None:
        """Prüft festen User-Agent, 3-Sekunden-Pause zwischen Abrufen und Obergrenze."""
        gesehen_ua: list[str] = []
        schlaefe: list[float] = []
        zeit = [100.0]

        class _FakeResp:
            def __init__(self, body: bytes) -> None:
                self._body = body

            def __enter__(self):
                return self

            def __exit__(self, *args):
                return False

            def read(self) -> bytes:
                return self._body

        def fake_urlopen(req, timeout=30):
            gesehen_ua.append(req.get_header("User-agent"))
            return _FakeResp(b'{"ok": true}')

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        with (
            mock.patch.object(findok.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(findok.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(findok.time, "monotonic", side_effect=lambda: zeit[0]),
            mock.patch.object(findok, "MAX_ABFRAGEN", 2),
        ):
            findok._http_get("https://findok.bmf.gv.at/findok/api/test1")
            zeit[0] += 0.5
            findok._http_get("https://findok.bmf.gv.at/findok/api/test2")
            with self.assertRaises(RuntimeError):
                findok._http_get("https://findok.bmf.gv.at/findok/api/test3")

        self.assertEqual(gesehen_ua, [findok.USER_AGENT, findok.USER_AGENT])
        self.assertEqual(len(schlaefe), 1)
        self.assertAlmostEqual(schlaefe[0], 2.5, places=3)
        self.assertEqual(findok.abfragen_anzahl(), 2)

    def test_tagescache_verhindert_doppelabruf(self) -> None:
        abrufe: list[str] = []

        def fake_http_get(url: str) -> bytes:
            abrufe.append(url)
            return b'{"wert": 42}'

        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp)
            with mock.patch.object(findok, "_http_get", side_effect=fake_http_get):
                a = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-13")
                b = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-13")
                c = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-14")
        self.assertEqual(a, {"wert": 42})
        self.assertEqual(b, {"wert": 42})
        self.assertEqual(c, {"wert": 42})
        self.assertEqual(len(abrufe), 2)


class TestCliOffline(unittest.TestCase):
    def setUp(self) -> None:
        findok.reset_status()
        self.mg_bytes = (FIXTURES / "materie_gruppe.json").read_bytes()
        self.toc_bytes = (FIXTURES / "toc_estr2000.json").read_bytes()
        self.html_alt = (FIXTURES / "kapitel_beispiel.html").read_text(encoding="utf-8")
        self.seg_json = json.dumps({
            "konsehId": "84151ffc-ddf3-43d5-8f8a-85a18102226f",
            "dokumentId": "dok-23",
            "segmentId": "seg-100",
            "titel": "EStR 2000, Einkommensteuerrichtlinien\u00a02000",
            "inkraftString": "gültig ab 08.05.2025",
            "dokumentTitel": {"titel": "Richtlinie des BMF vom 08.05.2025, 2025-0.171.410"},
            "content": self.html_alt,
        }).encode("utf-8")

    def tearDown(self) -> None:
        findok.reset_status()

    def _fake_http(self, url: str) -> bytes:
        if url.endswith("/richtlinien/materieGruppe"):
            return self.mg_bytes
        if "/volltext/abkz?" in url:
            return self.toc_bytes
        if "segmentId=seg-100" in url:
            return self.seg_json
        if "dokumentId=dok-23" in url:
            dok23 = json.loads(self.toc_bytes.decode("utf-8"))
            dok23["dokumentId"] = "dok-23"
            dok23["inkraftString"] = "gültig von 08.05.2025 bis 20.04.2026"
            dok23["dokumentTitel"]["titel"] = "Richtlinie des BMF vom 08.05.2025, 2025-0.171.410"
            dok23["zusatzinformationen"]["inFindokVeroeffentlichtAm"] = "16.05.2025"
            dok23["zusatzinformationen"]["systemdaten"] = ["Findok-Nr: 19973.23"]
            return json.dumps(dok23).encode("utf-8")
        raise AssertionError(f"Unerwartete URL im Offline-Test: {url}")

    def test_cli_verzeichnis_offline(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", Path(tmp)),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main(["verzeichnis", "--materie", "Steuer", "--heute", "2026-12-13"])
            self.assertEqual(rc, 0)
            text = out.getvalue()
            self.assertIn("EStR 2000", text)
            self.assertIn("InvFR 2018", text)
            self.assertNotIn("AD-7001", text)
            self.assertIn("Quelle: Bundesministerium für Finanzen, Findok", text)
            self.assertIn("CC0 1.0", text)

    def test_cli_rz_und_speichern_erhaelt_dateien(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            cache = tmp_path / "cache"
            reg = tmp_path / "bmf-findok.json"

            out1 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", cache),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out1),
            ):
                rc1 = richtlinien.main([
                    "rz", "EStR 2000", "100",
                    "--speichern",
                    "--datei", "AustrianLawLean/EStG/Wertpapiere.lean",
                    "--register", str(reg),
                    "--heute", "2026-12-13",
                ])
            self.assertEqual(rc1, 0)
            text1 = out1.getvalue()
            self.assertIn("EStR 2000 Rz 100 — 1.1 Beispielabschnitt", text1)
            self.assertIn("Fassung:        Nr. 24, gültig ab 2026-04-21, GZ 2026-0.265.879", text1)
            self.assertIn("Kapitelfassung: gültig ab 2025-05-08", text1)
            self.assertIn("Hash (rz-text-v1): sha256:", text1)
            self.assertIn("Quelle: Bundesministerium für Finanzen, Findok", text1)
            self.assertIn("Beschwerdeverfahren", text1)
            self.assertNotIn("Berufungsverfahren", text1)

            # Zweites --speichern mit weiterer Datei führt `dateien` zusammen
            out2 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", cache),
                mock.patch.object(findok, "_http_get", side_effect=AssertionError("Cache hätte greifen müssen")),
                contextlib.redirect_stdout(out2),
            ):
                rc2 = richtlinien.main([
                    "rz", "EStR 2000", "100",
                    "--speichern",
                    "--datei", "AustrianLawLean/EStG/WegzugBetrieb.lean",
                    "--register", str(reg),
                    "--heute", "2026-12-13",
                ])
            self.assertEqual(rc2, 0)

            gespeichert = json.loads(reg.read_text(encoding="utf-8"))
            self.assertEqual(len(gespeichert), 1)
            e = gespeichert[0]
            self.assertEqual(e["id"], "bmf-findok/estr-2000/rz-100")
            self.assertEqual(e["abgerufen"], "2026-12-13")
            self.assertEqual(e["hash_art"], "rz-text-v1")
            self.assertEqual(e["hash"], findok.berechne_hash(e["wortlaut"]))
            self.assertEqual(
                e["dateien"],
                [
                    "AustrianLawLean/EStG/WegzugBetrieb.lean",
                    "AustrianLawLean/EStG/Wertpapiere.lean",
                ],
            )

    def test_cli_rz_mit_historischer_fassung(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", Path(tmp)),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main(["rz", "EStR 2000", "100", "--fassung", "2025-05-08", "--heute", "2026-12-13"])
            self.assertEqual(rc, 0)
            self.assertIn("Nr. 23, gültig ab 2025-05-08, GZ 2025-0.171.410", out.getvalue())


class TestRegisterKonsistenz(unittest.TestCase):
    def test_gruppen_und_bmf_findok_register_konsistent(self) -> None:
        gruppen = richtlinien.lade_gruppen()
        gruppen_ids = {g["id"] for g in gruppen}
        self.assertIn("bmf-findok", gruppen_ids)

        bmf = next(g for g in gruppen if g["id"] == "bmf-findok")
        self.assertEqual(bmf["adapter"], "findok")
        self.assertEqual(bmf["lizenz"], "CC0 1.0")
        self.assertEqual(bmf["namensnennung"], "Quelle: Bundesministerium für Finanzen, Findok")

        reg_pfad = richtlinien.register_pfad("bmf-findok")
        self.assertTrue(reg_pfad.is_file(), f"Register fehlt: {reg_pfad}")
        eintraege = richtlinien.lade_register(reg_pfad)
        self.assertEqual(
            [e["id"] for e in eintraege],
            [
                "bmf-findok/estr-2000/rz-2518b",
                "bmf-findok/estr-2000/rz-6103e",
                "bmf-findok/estr-2000/rz-6639",
                "bmf-findok/estr-2000/rz-6644",
            ],
        )

        iso_re = re.compile(r"^\d{4}-\d{2}-\d{2}$")
        hash_re = re.compile(r"^sha256:[0-9a-f]{64}$")
        for e in eintraege:
            self.assertEqual(e["gruppe"], "bmf-findok")
            self.assertEqual(e["art"], "richtlinie")
            self.assertEqual(e["richtlinie"], "EStR 2000")
            self.assertRegex(e["abgerufen"], iso_re)
            self.assertRegex(e["fassung"]["gilt_ab"], iso_re)
            self.assertRegex(e["kapitelfassung"]["gilt_ab"], iso_re)
            self.assertTrue(e["url"].startswith("https://findok.bmf.gv.at/findok?segmentId="))
            self.assertEqual(e["hash_art"], "rz-text-v1")
            self.assertRegex(e["hash"], hash_re)
            self.assertEqual(e["hash"], findok.berechne_hash(e["wortlaut"]))
            self.assertTrue(e["wortlaut"])
            self.assertTrue(e["dateien"])
            for df in e["dateien"]:
                self.assertTrue((ROOT / df).is_file(), f"Datei aus Register fehlt: {df}")


if __name__ == "__main__":
    unittest.main()
