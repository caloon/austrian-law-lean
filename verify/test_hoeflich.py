#!/usr/bin/env python3
"""Offline-Tests für die gemeinsame höfliche HTTP-Schicht (tools/hoeflich.py) und ihre Einbindung.

Läuft ohne Internetzugriff (lokaler Testserver auf 127.0.0.1 sowie eingespielte Antworten):
    python3 verify/test_hoeflich.py
"""

from __future__ import annotations

import datetime
import email.utils
import http.server
import io
import os
import sys
import tempfile
import threading
import time
import unittest
import urllib.error
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesamtfassung as gf  # noqa: E402
import hoeflich  # noqa: E402
import richtlinien_findok as findok  # noqa: E402
import ris  # noqa: E402


class _LokalerServer:
    """Hilfskontext für einen lokalen HTTP-Testserver auf 127.0.0.1 (nur Loopback, kein Netz)."""

    def __init__(self, handler_fn) -> None:
        self._handler_fn = handler_fn
        self.server: http.server.ThreadingHTTPServer | None = None
        self.thread: threading.Thread | None = None
        self.basis_url = ""

    def __enter__(self) -> "_LokalerServer":
        handler_fn = self._handler_fn

        class _Handler(http.server.BaseHTTPRequestHandler):
            def do_GET(self) -> None:  # noqa: N802
                handler_fn(self)

            def log_message(self, format: str, *args) -> None:  # noqa: A002
                return

        self.server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), _Handler)
        port = self.server.server_address[1]
        self.basis_url = f"http://127.0.0.1:{port}"
        self.thread = threading.Thread(
            target=self.server.serve_forever,
            kwargs={"poll_interval": 0.02},
            daemon=True,
        )
        self.thread.start()
        return self

    def __exit__(self, *args) -> None:
        if self.server is not None:
            self.server.shutdown()
            self.server.server_close()
        if self.thread is not None:
            self.thread.join(timeout=2.0)


def _sende(handler: http.server.BaseHTTPRequestHandler, status: int, body: bytes = b"ok", headers: dict[str, str] | None = None) -> None:
    handler.send_response(status)
    for k, v in (headers or {}).items():
        handler.send_header(k, v)
    handler.send_header("Content-Length", str(len(body)))
    handler.end_headers()
    handler.wfile.write(body)


class _FakeResponse:
    def __init__(self, body: bytes) -> None:
        self._body = body

    def __enter__(self):
        return self

    def __exit__(self, *args):
        return False

    def read(self) -> bytes:
        return self._body


class TestHoeflichMitLokalemServer(unittest.TestCase):
    """End-to-End-Tests gegen einen echten lokalen HTTP-Server auf 127.0.0.1."""

    def test_user_agent_und_pause_werden_eingehalten(self) -> None:
        gesehen_ua: list[str | None] = []
        zeitpunkte: list[float] = []

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            gesehen_ua.append(h.headers.get("User-Agent"))
            zeitpunkte.append(time.monotonic())
            _sende(h, 200, b"hallo")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(pause=0.06, max_abfragen=10)
            a = client.get(f"{srv.basis_url}/eins")
            b = client.get(f"{srv.basis_url}/zwei")
            c = client.get(f"{srv.basis_url}/drei")

        self.assertEqual((a, b, c), (b"hallo", b"hallo", b"hallo"))
        self.assertEqual(client.abfragen, 3)
        self.assertEqual(gesehen_ua, [hoeflich.USER_AGENT] * 3)
        self.assertGreaterEqual(zeitpunkte[1] - zeitpunkte[0], 0.05)
        self.assertGreaterEqual(zeitpunkte[2] - zeitpunkte[1], 0.05)

    def test_503_dann_200_fuehrt_zu_erfolg_und_erhoeht_pause(self) -> None:
        aufrufe = [0]
        zeitpunkte: list[float] = []

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe[0] += 1
            zeitpunkte.append(time.monotonic())
            if aufrufe[0] == 1:
                _sende(h, 503, b"ueberlastet")
            else:
                _sende(h, 200, b"erfolg")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(
                pause=0.02,
                backoff_basis=0.04,
                backoff_mindestpause=0.08,
                jitter_anteil=0.0,
            )
            daten = client.get(f"{srv.basis_url}/test")
            self.assertEqual(daten, b"erfolg")
            self.assertEqual(aufrufe[0], 2)
            self.assertEqual(client.abfragen, 2)
            self.assertTrue(client.ist_im_backoff(srv.basis_url))
            self.assertAlmostEqual(client.aktuelle_pause(srv.basis_url), 0.08, places=4)

            # Nachfolgende Anfrage muss die erhöhte Pause nach Backoff einhalten
            t_vor = time.monotonic()
            daten2 = client.get(f"{srv.basis_url}/nachher")
            t_nach = time.monotonic()
            self.assertEqual(daten2, b"erfolg")
            self.assertGreaterEqual(t_nach - t_vor, 0.07)

    def test_429_mit_retry_after_sekunden_wird_beachtet(self) -> None:
        aufrufe = [0]
        zeitpunkte: list[float] = []

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe[0] += 1
            zeitpunkte.append(time.monotonic())
            if aufrufe[0] == 1:
                _sende(h, 429, b"zu schnell", headers={"Retry-After": "0.12"})
            else:
                _sende(h, 200, b"ok")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(
                pause=0.01,
                backoff_basis=0.02,
                backoff_mindestpause=0.05,
                jitter_anteil=0.0,
            )
            daten = client.get(f"{srv.basis_url}/limit")

        self.assertEqual(daten, b"ok")
        self.assertEqual(aufrufe[0], 2)
        self.assertGreaterEqual(zeitpunkte[1] - zeitpunkte[0], 0.11)

    def test_dauerhafter_503_endet_nach_4_wiederholungen_mit_fehler(self) -> None:
        aufrufe = [0]

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe[0] += 1
            _sende(h, 503, b"dauerhaft weg")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(
                pause=0.01,
                backoff_basis=0.01,
                backoff_max=0.04,
                backoff_mindestpause=0.03,
                jitter_anteil=0.0,
            )
            with self.assertRaises(hoeflich.AbrufFehler) as cm:
                client.get(f"{srv.basis_url}/kaputt")

        self.assertEqual(aufrufe[0], 5)  # 1 Erstversuch + 4 Wiederholungen
        self.assertEqual(client.abfragen, 5)
        self.assertEqual(cm.exception.status, 503)
        self.assertEqual(cm.exception.versuche, 5)
        self.assertIn("503", str(cm.exception))

    def test_404_wird_nicht_wiederholt(self) -> None:
        aufrufe = [0]

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe[0] += 1
            _sende(h, 404, b"nicht da")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(pause=0.01, backoff_basis=0.01)
            with self.assertRaises(hoeflich.AbrufFehler) as cm:
                client.get(f"{srv.basis_url}/fehlt")

        self.assertEqual(aufrufe[0], 1)
        self.assertEqual(client.abfragen, 1)
        self.assertEqual(cm.exception.status, 404)
        self.assertIn("404", str(cm.exception))
        self.assertFalse(client.ist_im_backoff(srv.basis_url))

    def test_nie_parallel(self) -> None:
        sperre = threading.Lock()
        aktiv = [0]
        max_aktiv = [0]

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            with sperre:
                aktiv[0] += 1
                max_aktiv[0] = max(max_aktiv[0], aktiv[0])
            time.sleep(0.04)
            with sperre:
                aktiv[0] -= 1
            _sende(h, 200, b"ok")

        with _LokalerServer(handle) as srv:
            client = hoeflich.HoeflicherClient(pause=0.01)
            fehler: list[Exception] = []

            def arbeiter(pfad: str) -> None:
                try:
                    client.get(f"{srv.basis_url}/{pfad}")
                except Exception as exc:  # noqa: BLE001
                    fehler.append(exc)

            t1 = threading.Thread(target=arbeiter, args=("a",))
            t2 = threading.Thread(target=arbeiter, args=("b",))
            t1.start()
            t2.start()
            t1.join(timeout=5.0)
            t2.join(timeout=5.0)

        self.assertEqual(fehler, [])
        self.assertEqual(max_aktiv[0], 1)
        self.assertEqual(client.abfragen, 2)


class TestBackoffUndRegelnDeterministisch(unittest.TestCase):
    """Deterministische Tests für Backoff-Kurve, Retry-After, Obergrenze und Erholung nach 20 Anfragen."""

    def test_backoff_verdopplung_obergrenze_jitter_und_retry_after(self) -> None:
        schlaefe: list[float] = []
        zeit = [1000.0]

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        def fake_urlopen(req, timeout=30):
            raise urllib.error.HTTPError(req.full_url, 503, "Service Unavailable", {}, io.BytesIO(b""))

        # Standard: Beginn 3 s, Verdopplung (3, 6, 12, 24), kleiner Zufallsanteil (hier deterministisch 10 %)
        client = hoeflich.HoeflicherClient(
            zufall_fn=lambda lo, hi: hi * 0.5,  # Hälfte von 20 % = +10 %
        )
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            with self.assertRaises(hoeflich.AbrufFehler) as cm:
                client.get("https://data.bka.gv.at/ris/api/v2.6/Bundesrecht")

        self.assertEqual(cm.exception.status, 503)
        self.assertEqual(client.abfragen, 5)
        self.assertEqual(len(schlaefe), 4)
        for ist, erwartet in zip(schlaefe, [3.3, 6.6, 13.2, 26.4]):
            self.assertAlmostEqual(ist, erwartet, places=6)

        # Obergrenze 60 s greift auch bei vielen Wiederholungen (ohne Retry-After)
        schlaefe.clear()
        client_lang = hoeflich.HoeflicherClient(
            max_wiederholungen=6,
            zufall_fn=lambda lo, hi: hi,  # maximaler Jitter
        )
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            with self.assertRaises(hoeflich.AbrufFehler):
                client_lang.get("https://data.bka.gv.at/ris/api/v2.6/Bundesrecht")

        self.assertEqual(len(schlaefe), 6)
        self.assertTrue(all(s <= 60.0 for s in schlaefe), schlaefe)
        self.assertAlmostEqual(schlaefe[-1], 60.0, places=6)

    def test_retry_after_sekunden_und_datum_haben_vorrang(self) -> None:
        basis_zeit = datetime.datetime(2026, 12, 14, 12, 0, 0, tzinfo=datetime.timezone.utc)
        datum_header = email.utils.format_datetime(
            basis_zeit + datetime.timedelta(seconds=95),
            usegmt=True,
        )
        self.assertAlmostEqual(hoeflich.parse_retry_after("15", jetzt=basis_zeit), 15.0, places=3)
        self.assertAlmostEqual(hoeflich.parse_retry_after(datum_header, jetzt=basis_zeit), 95.0, places=3)
        self.assertIsNone(hoeflich.parse_retry_after("kein-datum", jetzt=basis_zeit))

        schlaefe: list[float] = []
        zeit = [500.0]
        antworten = [
            urllib.error.HTTPError("u", 429, "Too Many Requests", {"Retry-After": "12"}, io.BytesIO(b"")),
            urllib.error.HTTPError("u", 429, "Too Many Requests", {"Retry-After": datum_header}, io.BytesIO(b"")),
            _FakeResponse(b"fertig"),
        ]

        def fake_urlopen(req, timeout=30):
            a = antworten.pop(0)
            if isinstance(a, Exception):
                raise a
            return a

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        client = hoeflich.HoeflicherClient(
            zufall_fn=lambda lo, hi: 0.0,
            jetzt_fn=lambda: basis_zeit,
        )
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            daten = client.get("https://findok.bmf.gv.at/findok/api/richtlinien/materieGruppe")

        self.assertEqual(daten, b"fertig")
        # 12 s (> 3 s Backoff) und 95 s (> 60 s Backoff-Obergrenze, nie unterschritten!)
        self.assertEqual(len(schlaefe), 2)
        self.assertAlmostEqual(schlaefe[0], 12.0, places=3)
        self.assertAlmostEqual(schlaefe[1], 95.0, places=3)

    def test_pause_bleibt_nach_backoff_erhoeht_und_faellt_erst_nach_20_fehlerfreien_zurueck(self) -> None:
        schlaefe: list[float] = []
        zeit = [100.0]
        erster_fehler = [True]

        def fake_urlopen(req, timeout=30):
            if erster_fehler[0]:
                erster_fehler[0] = False
                raise urllib.error.HTTPError(req.full_url, 502, "Bad Gateway", {}, io.BytesIO(b""))
            return _FakeResponse(b"ok")

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        client = hoeflich.HoeflicherClient(zufall_fn=lambda lo, hi: 0.0)
        url = "https://data.bka.gv.at/ris/api/v2.6/Bundesrecht"
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            # Anfrage 0: 502 -> 3 s Backoff -> 200
            client.get(url)
            self.assertTrue(client.ist_im_backoff(url))
            self.assertEqual(client.aktuelle_pause(url), 3.0)
            schlaefe.clear()

            # 20 fehlerfreie Anfragen: jede einzelne wartet noch mindestens 3 s
            for i in range(20):
                client.get(url)
                self.assertAlmostEqual(schlaefe[-1], 3.0, places=4, msg=f"Fehlerfreie Anfrage {i + 1}")
                if i < 19:
                    self.assertTrue(client.ist_im_backoff(url), f"Nach {i + 1} Anfragen noch im Backoff")
                else:
                    self.assertFalse(client.ist_im_backoff(url), "Nach 20 fehlerfreien Anfragen wieder normal")

            # Die 21. fehlerfreie Anfrage fällt auf die 1-Sekunden-Standardpause zurück
            self.assertEqual(client.aktuelle_pause(url), 1.0)
            client.get(url)
            self.assertAlmostEqual(schlaefe[-1], 1.0, places=4)

    def test_erneuter_backoff_setzt_erholungszaehler_zurueck(self) -> None:
        schlaefe: list[float] = []
        zeit = [200.0]
        fehler_bei = {1, 10}
        aufruf = [0]

        def fake_urlopen(req, timeout=30):
            aufruf[0] += 1
            if aufruf[0] in fehler_bei:
                raise urllib.error.HTTPError(req.full_url, 503, "Busy", {}, io.BytesIO(b""))
            return _FakeResponse(b"ok")

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        client = hoeflich.HoeflicherClient(zufall_fn=lambda lo, hi: 0.0)
        url = "https://data.bka.gv.at/ris/api/v2.6/Bundesrecht"
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            client.get(url)  # Aufruf 1 (503) + 2 (200) -> Backoff aktiv
            for _ in range(7):
                client.get(url)  # Aufrufe 3..9: 7 fehlerfrei
            self.assertTrue(client.ist_im_backoff(url))
            client.get(url)  # Aufruf 10 (503) + 11 (200) -> Zähler zurück auf 0!
            for _ in range(19):
                client.get(url)
            # Nach 19 fehlerfreien seit dem zweiten Backoff noch immer erhöht
            self.assertTrue(client.ist_im_backoff(url))
            self.assertEqual(client.aktuelle_pause(url), 3.0)
            client.get(url)  # 20. fehlerfreie Anfrage
            self.assertFalse(client.ist_im_backoff(url))
            self.assertEqual(client.aktuelle_pause(url), 1.0)

    def test_wiederholung_bei_500_504_und_netzfehler_aber_nicht_bei_400_403(self) -> None:
        zeit = [10.0]

        def fake_sleep(sec: float) -> None:
            zeit[0] += sec

        antworten = [
            urllib.error.HTTPError("u", 500, "ISE", {}, io.BytesIO(b"")),
            urllib.error.HTTPError("u", 504, "GW Timeout", {}, io.BytesIO(b"")),
            TimeoutError("Zeitüberschreitung"),
            ConnectionResetError("Verbindung getrennt"),
            _FakeResponse(b"gerettet"),
        ]

        def fake_urlopen(req, timeout=30):
            a = antworten.pop(0)
            if isinstance(a, Exception):
                raise a
            return a

        client = hoeflich.HoeflicherClient(zufall_fn=lambda lo, hi: 0.0)
        with (
            mock.patch.object(hoeflich.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            self.assertEqual(client.get("https://data.bka.gv.at/test"), b"gerettet")
            self.assertEqual(client.abfragen, 5)

        for code in (400, 403, 404):
            client4 = hoeflich.HoeflicherClient()
            with mock.patch.object(
                hoeflich.urllib.request,
                "urlopen",
                side_effect=urllib.error.HTTPError("u", code, "Client Error", {}, io.BytesIO(b"")),
            ):
                with self.assertRaises(hoeflich.AbrufFehler) as cm:
                    client4.get("https://data.bka.gv.at/test")
            self.assertEqual(client4.abfragen, 1)
            self.assertEqual(cm.exception.status, code)
            self.assertIn(str(code), str(cm.exception))

    def test_obergrenze_wirkt_auch_bei_wiederholungen(self) -> None:
        zeit = [0.0]
        client = hoeflich.HoeflicherClient(max_abfragen=2, pause=0.0, zufall_fn=lambda lo, hi: 0.0)

        with (
            mock.patch.object(
                hoeflich.urllib.request,
                "urlopen",
                side_effect=lambda req, timeout=30: _FakeResponse(b"ok"),
            ),
            mock.patch.object(hoeflich.time, "sleep", side_effect=lambda s: None),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            client.get("https://example.invalid/1")
            client.get("https://example.invalid/2")
            with self.assertRaises(hoeflich.AbfragelimitFehler):
                client.get("https://example.invalid/3")
        self.assertEqual(client.abfragen, 2)

        # Auch bei 503-Wiederholungen wird max_abfragen nicht überschritten
        client_retry = hoeflich.HoeflicherClient(max_abfragen=2, pause=0.0, zufall_fn=lambda lo, hi: 0.0)
        with (
            mock.patch.object(
                hoeflich.urllib.request,
                "urlopen",
                side_effect=urllib.error.HTTPError("u", 503, "Busy", {}, io.BytesIO(b"")),
            ),
            mock.patch.object(hoeflich.time, "sleep", side_effect=lambda s: None),
        ):
            with self.assertRaises(hoeflich.AbfragelimitFehler):
                client_retry.get("https://example.invalid/busy")
        self.assertEqual(client_retry.abfragen, 2)

    def test_pausen_sind_je_host_getrennt(self) -> None:
        schlaefe: list[float] = []
        zeit = [50.0]

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        client = hoeflich.HoeflicherClient(pause=1.0)
        with (
            mock.patch.object(
                hoeflich.urllib.request,
                "urlopen",
                side_effect=lambda req, timeout=30: _FakeResponse(b"ok"),
            ),
            mock.patch.object(hoeflich.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(hoeflich.time, "monotonic", side_effect=lambda: zeit[0]),
        ):
            client.get("https://data.bka.gv.at/a")
            client.get("https://findok.bmf.gv.at/b")  # anderer Host -> keine Wartezeit
            self.assertEqual(schlaefe, [])
            client.get("https://data.bka.gv.at/c")  # gleicher Host -> 1,0 s Pause
            self.assertEqual(schlaefe, [1.0])


class TestEinbindungWerkzeuge(unittest.TestCase):
    """Prüft, dass ris.py, richtlinien_findok.py und gesamtfassung.py die gemeinsame Schicht nutzen."""

    def setUp(self) -> None:
        ris.reset_status()
        findok.reset_status()

    def tearDown(self) -> None:
        ris.reset_status()
        findok.reset_status()

    def test_ris_und_findok_nutzen_hoeflich_gegen_lokalen_server(self) -> None:
        aufrufe: list[tuple[str, str | None, str | None]] = []

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe.append((h.path, h.headers.get("User-Agent"), h.headers.get("Accept")))
            if h.path == "/ris-flaky" and len([x for x in aufrufe if x[0] == "/ris-flaky"]) == 1:
                _sende(h, 503, b"kurz weg")
            elif h.path == "/findok-flaky" and len([x for x in aufrufe if x[0] == "/findok-flaky"]) == 1:
                _sende(h, 503, b"kurz weg")
            else:
                _sende(h, 200, b'{"ok": true}')

        with _LokalerServer(handle) as srv:
            with (
                mock.patch.object(ris, "PAUSE_SEKUNDEN", 0.01),
                mock.patch.object(ris._CLIENT, "backoff_basis", 0.02),
                mock.patch.object(ris._CLIENT, "backoff_mindestpause", 0.03),
                mock.patch.object(ris._CLIENT, "jitter_anteil", 0.0),
                mock.patch.object(findok, "PAUSE_SEKUNDEN", 0.01),
                mock.patch.object(findok._CLIENT, "backoff_basis", 0.02),
                mock.patch.object(findok._CLIENT, "backoff_mindestpause", 0.03),
                mock.patch.object(findok._CLIENT, "jitter_anteil", 0.0),
            ):
                r_daten = ris.get(f"{srv.basis_url}/ris-flaky")
                f_daten = findok._http_get(f"{srv.basis_url}/findok-flaky")

        self.assertEqual(r_daten, b'{"ok": true}')
        self.assertEqual(f_daten, b'{"ok": true}')
        self.assertEqual(ris._ABFRAGEN, 2)
        self.assertEqual(findok.abfragen_anzahl(), 2)
        self.assertTrue(all(ua == hoeflich.USER_AGENT for _, ua, _ in aufrufe))
        findok_accept = [acc for pfad, _, acc in aufrufe if pfad == "/findok-flaky"]
        self.assertEqual(findok_accept, ["application/json", "application/json"])

    def test_gesamtfassung_keine_doppelten_wiederholungen_mit_ris_get(self) -> None:
        aufrufe = [0]

        def handle(h: http.server.BaseHTTPRequestHandler) -> None:
            aufrufe[0] += 1
            if h.path == "/503":
                _sende(h, 503, b"weg")
            elif h.path == "/404":
                _sende(h, 404, b"fehlt")

        with _LokalerServer(handle) as srv, tempfile.TemporaryDirectory() as tmp:
            with (
                mock.patch.object(gf, "CACHE", Path(tmp)),
                mock.patch.object(ris._CLIENT, "backoff_basis", 0.01),
                mock.patch.object(ris._CLIENT, "backoff_max", 0.02),
                mock.patch.object(ris._CLIENT, "backoff_mindestpause", 0.01),
                mock.patch.object(ris._CLIENT, "jitter_anteil", 0.0),
            ):
                with mock.patch.object(gf, "gesamt_url", return_value=f"{srv.basis_url}/503"):
                    with self.assertRaises(gf.LadeFehler) as cm503:
                        gf.laden("999", "2026-12-14", 20, 0.0)
                self.assertEqual(cm503.exception.code, 503)
                # Genau 5 Versuche aus hoeflich.py (1 + 4 Wiederholungen), keine zweite Schleife
                self.assertEqual(aufrufe[0], 5)

                aufrufe[0] = 0
                ris.reset_status()
                with mock.patch.object(gf, "gesamt_url", return_value=f"{srv.basis_url}/404"):
                    with self.assertRaises(gf.LadeFehler) as cm404:
                        gf.laden("111", "2026-12-14", 20, 0.0)
                self.assertEqual(cm404.exception.code, 404)
                self.assertEqual(aufrufe[0], 1)


if __name__ == "__main__":
    unittest.main()
