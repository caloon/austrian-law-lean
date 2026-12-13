#!/usr/bin/env python3
"""Gemeinsame, höfliche HTTP-Schicht für RIS- und Findok-Abfragen.

Stellt für alle Abfragewerkzeuge ein einheitliches, rücksichtsvolles Zugriffsverhalten sicher:
* fester User-Agent mit Projektkennung und Repository-Verweis,
* sequenzielle Ausführung (nie parallel, gesichert durch Sperre),
* einstellbare Mindestpause je Host (Standard: 1,0 s),
* optionale Obergrenze je Lauf samt Zähler aller tatsächlichen HTTP-Versuche,
* festes Timeout (Standard: 30 s),
* exponentieller Backoff bei HTTP 429, 500, 502, 503, 504 und Netzfehlern
  (bis zu 4 Wiederholungen, Verdopplung ab 3 s bis höchstens 60 s, kleiner Zufallsanteil),
* Vorrang für `Retry-After` (Sekunden oder HTTP-Datum), nie unterschritten,
* dauerhaft erhöhte Mindestpause von mindestens 3 s nach einem Backoff
  (Rückfall auf die Grundpause erst nach 20 fehlerfreien Anfragen in Folge),
* keine Wiederholung bei 4xx-Antworten außer 429.

Nur Standardbibliothek, keine externen Abhängigkeiten. Inoffiziell, keine Rechtsauskunft.
"""

from __future__ import annotations

import datetime
import email.utils
import http.client
import math
import random
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from dataclasses import dataclass
from typing import Callable, Mapping

USER_AGENT = "austrian-law-lean/0.1 (+https://github.com/haraldschilly/austrian-law-lean)"

STANDARD_PAUSE = 1.0
STANDARD_TIMEOUT = 30.0
STANDARD_WIEDERHOLUNGEN = 4
BACKOFF_BASIS = 3.0
BACKOFF_MAX = 60.0
BACKOFF_MINDESTPAUSE = 3.0
BACKOFF_JITTER_ANTEIL = 0.2
ERHOLUNG_ANFRAGEN = 20

WIEDERHOLBARE_STATUS = frozenset({429, 500, 502, 503, 504})


class AbfragelimitFehler(RuntimeError):
    """Die konfigurierte Obergrenze an HTTP-Abfragen je Lauf wurde erreicht."""

    def __init__(self, abfragen: int, max_abfragen: int, quelle: str | None = None) -> None:
        self.abfragen = abfragen
        self.max_abfragen = max_abfragen
        self.quelle = quelle
        if quelle:
            text = f"Abfragelimit für {quelle} erreicht ({max_abfragen} Anfragen je Lauf)."
        else:
            text = f"Abfragelimit erreicht ({max_abfragen} Anfragen je Lauf)."
        super().__init__(text)


class AbrufFehler(RuntimeError):
    """Ein HTTP-Abruf ist endgültig fehlgeschlagen (nicht wiederholbarer Status oder alle Versuche erschöpft)."""

    def __init__(
        self,
        text: str,
        *,
        url: str,
        status: int | None = None,
        versuche: int = 1,
        ursache: BaseException | None = None,
    ) -> None:
        super().__init__(text)
        self.url = url
        self.status = status
        self.code = status
        self.versuche = versuche
        self.ursache = ursache


@dataclass
class _HostZustand:
    letzte_abfrage: float | None = None
    erhoehte_pause: bool = False
    fehlerfrei_seit_backoff: int = 0


def _host_schluessel(url: str) -> str:
    """Normalisierter Host-Schlüssel (netloc in Kleinbuchstaben) für die hostbezogene Pause."""
    teile = urllib.parse.urlsplit(url)
    return (teile.netloc or teile.hostname or "").lower()


def _header_wert(headers: Mapping[str, str] | None, name: str) -> str | None:
    """Liest einen HTTP-Header unabhängig von Groß-/Kleinschreibung (auch bei einfachen dicts)."""
    if headers is None:
        return None
    if hasattr(headers, "get"):
        wert = headers.get(name)
        if wert is not None:
            return str(wert)
    ziel = name.lower()
    if hasattr(headers, "items"):
        for k, v in headers.items():
            if str(k).lower() == ziel and v is not None:
                return str(v)
    return None


def parse_retry_after(
    wert: str | None,
    *,
    jetzt: datetime.datetime | None = None,
) -> float | None:
    """Parst einen `Retry-After`-Header (Sekunden oder HTTP-Datum) in eine Wartezeit >= 0 Sekunden.

    Gibt `None` zurück, wenn der Header fehlt oder nicht interpretierbar ist.
    """
    if wert is None:
        return None
    s = str(wert).strip()
    if not s:
        return None
    try:
        sekunden = float(s)
    except ValueError:
        sekunden = math.nan
    if math.isfinite(sekunden):
        return max(0.0, sekunden)
    try:
        dt = email.utils.parsedate_to_datetime(s)
    except (TypeError, ValueError, IndexError, OverflowError):
        return None
    if dt is None:
        return None
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=datetime.timezone.utc)
    referenz = jetzt if jetzt is not None else datetime.datetime.now(datetime.timezone.utc)
    if referenz.tzinfo is None:
        referenz = referenz.replace(tzinfo=datetime.timezone.utc)
    return max(0.0, (dt - referenz).total_seconds())


class HoeflicherClient:
    """Sequenzieller HTTP-Client mit Host-Pause, Obergrenze, Zähler, Timeout und Backoff."""

    def __init__(
        self,
        *,
        pause: float = STANDARD_PAUSE,
        max_abfragen: int | None = None,
        timeout: float = STANDARD_TIMEOUT,
        user_agent: str = USER_AGENT,
        max_wiederholungen: int = STANDARD_WIEDERHOLUNGEN,
        backoff_basis: float = BACKOFF_BASIS,
        backoff_max: float = BACKOFF_MAX,
        backoff_mindestpause: float = BACKOFF_MINDESTPAUSE,
        jitter_anteil: float = BACKOFF_JITTER_ANTEIL,
        erholung_anfragen: int = ERHOLUNG_ANFRAGEN,
        quelle: str | None = None,
        zufall_fn: Callable[[float, float], float] | None = None,
        jetzt_fn: Callable[[], datetime.datetime] | None = None,
    ) -> None:
        self.pause = pause
        self.max_abfragen = max_abfragen
        self.timeout = timeout
        self.user_agent = user_agent
        self.max_wiederholungen = max_wiederholungen
        self.backoff_basis = backoff_basis
        self.backoff_max = backoff_max
        self.backoff_mindestpause = backoff_mindestpause
        self.jitter_anteil = jitter_anteil
        self.erholung_anfragen = erholung_anfragen
        self.quelle = quelle
        self._zufall_fn = zufall_fn
        self._jetzt_fn = jetzt_fn

        self.abfragen = 0
        self._hosts: dict[str, _HostZustand] = {}
        self._sperre = threading.Lock()

    def zuruecksetzen(self) -> None:
        """Setzt Zähler sowie alle Host-Zeitstempel und Backoff-Zustände zurück (z. B. für Tests)."""
        with self._sperre:
            self.abfragen = 0
            self._hosts.clear()

    def _host_zustand(self, host: str) -> _HostZustand:
        zustand = self._hosts.get(host)
        if zustand is None:
            zustand = _HostZustand()
            self._hosts[host] = zustand
        return zustand

    def aktuelle_pause(self, url_oder_host: str) -> float:
        """Aktuell wirksame Mindestpause für den Host (erhöht nach einem Backoff)."""
        host = _host_schluessel(url_oder_host) if "://" in url_oder_host else url_oder_host.lower()
        zustand = self._hosts.get(host)
        if zustand is not None and zustand.erhoehte_pause:
            return max(self.pause, self.backoff_mindestpause)
        return self.pause

    def ist_im_backoff(self, url_oder_host: str) -> bool:
        """Gibt an, ob für den Host derzeit die nach Backoff erhöhte Mindestpause gilt."""
        host = _host_schluessel(url_oder_host) if "://" in url_oder_host else url_oder_host.lower()
        zustand = self._hosts.get(host)
        return bool(zustand and zustand.erhoehte_pause)

    def _pruefe_limit(self) -> None:
        if self.max_abfragen is not None and self.abfragen >= self.max_abfragen:
            raise AbfragelimitFehler(self.abfragen, self.max_abfragen, self.quelle)

    def _berechne_backoff(self, wiederholung_index: int, retry_after: float | None) -> float:
        """Exponentielle Wartezeit (Verdopplung ab `backoff_basis`, Grenze `backoff_max`, kleiner Zufallsanteil).

        Ein gültiger `Retry-After`-Wert hat Vorrang und wird nie unterschritten.
        """
        basis = min(self.backoff_max, self.backoff_basis * (2 ** wiederholung_index))
        zufall_fn = self._zufall_fn if self._zufall_fn is not None else random.uniform
        obergrenze_zufall = max(0.0, basis * self.jitter_anteil)
        zufall = zufall_fn(0.0, obergrenze_zufall) if obergrenze_zufall > 0 else 0.0
        warte = min(self.backoff_max, basis + max(0.0, zufall))
        if retry_after is not None:
            # Retry-After hat Vorrang (gilt auch über backoff_max hinaus) und wird nie unterschritten.
            return max(warte, retry_after)
        return warte

    def _baue_request(self, url: str, headers: Mapping[str, str] | None) -> urllib.request.Request:
        kopf: dict[str, str] = {}
        if headers:
            for k, v in headers.items():
                if k.lower() != "user-agent":
                    kopf[k] = v
        kopf["User-Agent"] = self.user_agent
        return urllib.request.Request(url, headers=kopf)

    def get(
        self,
        url: str,
        *,
        headers: Mapping[str, str] | None = None,
        timeout: float | None = None,
    ) -> bytes:
        """Ruft `url` sequenziell, mit Host-Pause, Timeout, Obergrenze und Backoff ab."""
        eff_timeout = self.timeout if timeout is None else timeout
        host = _host_schluessel(url)
        with self._sperre:
            zustand = self._host_zustand(host)
            hatte_backoff = False
            max_versuche = self.max_wiederholungen + 1

            for versuch in range(max_versuche):
                self._pruefe_limit()

                if versuch == 0 and zustand.letzte_abfrage is not None:
                    eff_pause = max(self.pause, self.backoff_mindestpause) if zustand.erhoehte_pause else self.pause
                    if eff_pause > 0:
                        warte = eff_pause - (time.monotonic() - zustand.letzte_abfrage)
                        if warte > 0:
                            time.sleep(warte)

                self.abfragen += 1
                req = self._baue_request(url, headers)
                letzter_status: int | None = None
                letzter_grund = ""
                letzte_ursache: BaseException | None = None
                retry_after: float | None = None

                try:
                    with urllib.request.urlopen(req, timeout=eff_timeout) as resp:
                        daten = resp.read()
                except urllib.error.HTTPError as exc:
                    letzter_status = exc.code
                    letzter_grund = str(exc.reason or "").strip()
                    letzte_ursache = exc
                    ra_header = _header_wert(exc.headers, "Retry-After")
                    jetzt = self._jetzt_fn() if self._jetzt_fn is not None else None
                    retry_after = parse_retry_after(ra_header, jetzt=jetzt)
                    try:
                        exc.close()
                    except Exception:  # noqa: BLE001
                        pass
                    if exc.code not in WIEDERHOLBARE_STATUS:
                        detail = f"HTTP {exc.code} ({letzter_grund})" if letzter_grund else f"HTTP {exc.code}"
                        raise AbrufFehler(
                            f"{detail} bei {url}",
                            url=url,
                            status=exc.code,
                            versuche=versuch + 1,
                            ursache=exc,
                        ) from exc
                except (
                    urllib.error.URLError,
                    TimeoutError,
                    OSError,
                    http.client.HTTPException,
                ) as exc:
                    letzte_ursache = exc
                    letzter_grund = f"{type(exc).__name__}: {exc}"
                else:
                    if not hatte_backoff and zustand.erhoehte_pause:
                        zustand.fehlerfrei_seit_backoff += 1
                        if zustand.fehlerfrei_seit_backoff >= self.erholung_anfragen:
                            zustand.erhoehte_pause = False
                            zustand.fehlerfrei_seit_backoff = 0
                    return daten
                finally:
                    zustand.letzte_abfrage = time.monotonic()

                # Wiederholbarer Fehler (HTTP 429/500/502/503/504 oder Netzfehler): Backoff aktivieren.
                hatte_backoff = True
                zustand.erhoehte_pause = True
                zustand.fehlerfrei_seit_backoff = 0

                if versuch >= self.max_wiederholungen:
                    if letzter_status is not None:
                        detail = f"HTTP {letzter_status} ({letzter_grund})" if letzter_grund else f"HTTP {letzter_status}"
                    else:
                        detail = f"Netzfehler ({letzter_grund})"
                    raise AbrufFehler(
                        f"{detail} bei {url} nach {versuch + 1} Versuchen ({self.max_wiederholungen} Wiederholungen).",
                        url=url,
                        status=letzter_status,
                        versuche=versuch + 1,
                        ursache=letzte_ursache,
                    ) from letzte_ursache

                self._pruefe_limit()
                warte = self._berechne_backoff(versuch, retry_after)
                if warte > 0:
                    time.sleep(warte)

            raise AssertionError("Unerreichbar")
