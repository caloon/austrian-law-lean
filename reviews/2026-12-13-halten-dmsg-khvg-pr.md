# Semantische Prüfung: Allaussagen zu StVO (Halten/Parken), DMSG (Strafen) und KHVG (Laufzeit)

Geprüfte Dateien:
- **Paket 1 (StVO):** `AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, `AustrianLawLean/Fragen/HaltenParkenAllgemein.lean`, Einträge in `site/befunde.md` (Z. 331) und `site/module.md` (Z. 43); Basis `AustrianLawLean/StVO/HaltenParken.lean`.
- **Paket 2 (DMSG):** `AustrianLawLean/DMSG/Strafen.lean` (Befund-Punkt Z. 71–75, Abschnitt „Allgemeine Sätze“ Z. 260–335).
- **Paket 3 (KHVG):** `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean`, `AustrianLawLean/Fragen/Kfzversicherung.lean` (vier neue Fragen Z. 89–141), Einträge in `site/befunde.md` (Z. 332) und `site/module.md` (Z. 383); Basis `AustrianLawLean/KHVG/Laufzeit.lean`.

Prüfgrundlage (Quellen in `sources/`):
- StVO 1960: § 2 (`NOR40276985`), § 23 (`NOR40245674`), § 24 (`NOR40261448`). *(Nicht im Verzeichnis: § 8 Abs 4 StVO `NOR40245667`.)*
- DMSG: § 37 geltende Fassung (`NOR40261044`) und Vorfassung (`NOR40152005`); StGB § 7 (`NOR12029548`).
- KHVG 1994: § 14 (`NOR12154638`), § 14a (`NOR40055764`), § 14b (`NOR40088462`). *(Nicht im Verzeichnis: § 16 KHVG `NOR40256447`.)*

---

## Zusammenfassung zu den vier Schwerpunkten

1. **Docstrings, Modulkopf, `site/befunde.md` und Fragen ↔ Lean-Sätze:**
   Alle Ungleichungs-, Äquivalenz- und Monotonierichtungen in allen drei Paketen stimmen mit der Prosa überein (keine Klasse-1- oder Klasse-2-Funde). Alle „für jedes“-/„für alle“-Aussagen sind allquantifiziert; die Zahlenbeispiele, Euro-Cent-Umrechnungen (2 100 / 5 000 / 25 400 / 50 800 Euro), Tagesabstände (28, 31, 365, 366, 382, 396 Tage) und der Wochentag (28. Februar 2027 = Sonntag) sind rechnerisch richtig. In `Fragen/Kfzversicherung.lean` (`frage_kuendigung_letzter_tag`) wird jedoch „nach beiden Lesarten“ behauptet, im Theorem aber nur die strengere Lesart geprüft (Klasse 3); außerdem gibt es kleinere Verweis- und Abgrenzungsunschärfen (Klasse 4).
2. **Gesetzeszitate, Zahlen und Kennzeichnung von Lesarten:**
   Alle gegen `sources/` prüfbaren Zitate und Zahlen (§ 2 Abs 1 Z 26–28, §§ 23, 24 StVO; § 37 DMSG; §§ 14, 14a, 14b KHVG) stimmen mit dem Wortlaut überein. Die relevanten Lesarten sind jeweils ausgewiesen: Randpunkte „genau 5 m“ (Schutzweg) und „genau 15 m“ (Haltestelle) sowie 3 500 kg am Gehsteig in `StVO/HaltenParkenAllaussagen.lean`, `Fragen/HaltenParkenAllgemein.lean` und `site/befunde.md`; Vorrang von § 10 Abs 1 vor Abs 2 bei zusammentreffenden Verstößen in `DMSG/Strafen.lean` (Z. 73, 263, 273); strenge und milde Lesart zu § 14 Abs 2 KHVG sowie § 14a Abs 1 Satz 3 in `KHVG/LaufzeitAllaussagen.lean`, `Fragen/Kfzversicherung.lean` und `site/befunde.md`.
3. **Wiederholung von Definitionen & Erfüllbarkeit der Annahmen:**
   Dass die Sätze Folgerungen aus den Definitionen des jeweiligen Modells (und keine neuen Aussagen über Rechtsprechung) sind, ist in allen drei Paketen offen deklariert (`StVO/HaltenParkenAllaussagen.lean` Z. 38–39, `site/befunde.md` Z. 331; `DMSG/Strafen.lean` Z. 262–264; `KHVG/LaufzeitAllaussagen.lean` Z. 7–8). Alle Satzannahmen sind erfüllbar und in den Beispielblöcken (bzw. `allgemeine_saetze_beispiele`, `beispiele_allaussagen`, `example`-Blöcken) belegt.
4. **Einleitung der Fragen (Ja / Nein / Offen):**
   Alle fünf Fragen in `Fragen/HaltenParkenAllgemein.lean` (`Ja`, `Offen`, `Ja, im Modell`, `Ja`, `Offen bei genau 15 m`) und alle vier neuen Fragen in `Fragen/Kfzversicherung.lean` (`Ja, nach beiden Lesarten`, `Offen`, `Ja, im Modell`, `Ja, im Modell`) sind passend mit `Ja` oder `Offen` eingeleitet.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/Fragen/Kfzversicherung.lean`, Z. 91–104 (`frage_kuendigung_letzter_tag`) — Klasse 3
* **Behauptung im Docstring (Z. 92):** „**Antwort:** Ja, **nach beiden Lesarten** (Issue #77, `KHVG/Laufzeit.lean`, Annahme 2).“
* **Tatsächliche Aussage im Lean-Code (Z. 98–104):** Das Theorem prüft `ersteLaufzeitEnde ⟨2026, 3, 15⟩ = ⟨2027, 4, 1⟩` sowie vier Aufrufe von `kuendigungRechtzeitig` (strengere Lesart), aber keinen Aufruf von `kuendigungRechtzeitigMilde` (mildere Gegenlesart).
* **Begründung:** Zwar folgt `kuendigungRechtzeitigMilde (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 28⟩ true = true` im Modul `KHVG/Laufzeit.lean` über `modell_impliziert_milde` (und steht für `⟨2027, 4, 1⟩` in `milde_unterschied`), sodass die Antwort inhaltlich richtig ist. Im Theorem `frage_kuendigung_letzter_tag` selbst ist der zweite Teil der Doppelaussage („nach beiden Lesarten“) aber nicht mitbewiesen — anders als in der Folgefrage `frage_kuendigung_erster_im_vormonat` (Z. 113–116), die beide Funktionen ausdrücklich prüft.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/Fragen/Kfzversicherung.lean`, Z. 134–141 (`frage_anpassung_schaltjahr`) und `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean`, Z. 446–453 (`anpassung_abstand_scharf`) — Klasse 4
* **Behauptung im Docstring:**
  * `Fragen/Kfzversicherung.lean`, Z. 136–137: „nie weniger als 365 Tage nach Beginn oder der letzten Erhöhung (`anpassung_abstand`, `anpassung_abstand_scharf`).“
  * `KHVG/LaufzeitAllaussagen.lean`, Z. 446: „Anwendung von `anpassung_abstand` (scharf): Beginn am 29. Februar 2024; die Anpassung ist am 28. Februar 2025, 365 Tage später, zulässig…“
* **Tatsächliche Aussage im Lean-Code:** `anpassung_abstand` (`KHVG/LaufzeitAllaussagen.lean`, Z. 400–402) setzt `hz : anpassungZulaessig b (some l) e = true` voraus und deckt daher nur weitere Erhöhungen nach einer früheren Erhöhung `l` ab. Für die erste Erhöhung nach Versicherungsbeginn (`l = none`, genau der Gegenstand von `frage_anpassung_schaltjahr` und der ersten drei Konjunkte von `anpassung_abstand_scharf`) gilt erst der Satz `anpassung_abstand_beginn` (Z. 412–413), der an beiden Stellen nicht mitzitiert wird.

### 2. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean`, Z. 8–9 (Dateikopf) — Klasse 4
* **Behauptung im Dateikopf (Z. 8–9):** „Die Sätze in `KHVG/Laufzeit.lean` prüfen einzelne Daten (`decide`); hier stehen Aussagen **für alle gültigen Daten ab dem Jahr 2000**“.
* **Tatsächlicher Bestand in `KHVG/Laufzeit.lean`:** Neben `milde_unterschied` und den vier `example`-Blöcken (`decide`) enthält `KHVG/Laufzeit.lean` bereits neun allquantifizierte Sätze (`ende_ist_monatserster`, `modell_impliziert_milde`, `verlaengert_ohne_kuendigung`, `kuendigung_zu_spaet`, `kuendigung_zu_spaet_beide_lesarten`, `kurzvertrag_endet`, `praemienerhoehung_kuendigung_frist`, `erhoehung_wirkt_ab_zugang`, `anpassung_frueher_als_ein_jahr_unwirksam`). Präziser wäre „Die Beispielsätze in `KHVG/Laufzeit.lean` prüfen einzelne Daten“.

### 3. `AustrianLawLean/KHVG/LaufzeitAllaussagen.lean`, Z. 37 (Dateikopf) und `AustrianLawLean/Fragen/Kfzversicherung.lean`, Z. 96–97 (`frage_kuendigung_letzter_tag`) — Klasse 4
* **Behauptung im Text:** Beide Stellen verweisen für die fehlende Werktagsverschiebung auf „Annahme 1 in `KHVG/Laufzeit.lean`“.
* **Tatsächlicher Text in `KHVG/Laufzeit.lean` (Z. 62–66):** Annahme 1 nennt lediglich „Zeitpunkte als Datum, Fristen kalendermonatsweise wie `AVG.Fristen.plusMonate`“. Die ausdrückliche Angabe „keine Werktagsverschiebung“ steht in **Annahme 2** (Z. 66).

### 4. `AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 36–38 (Dateikopf) und Z. 290–315 (`beispiele_allaussagen`) — Klasse 4
* **Behauptung im Modulkopf (Z. 36–38):** „`beispiele_allaussagen` (unten) gibt Zahlenbeispiele zu den Sätzen mit Zahlengrenzen (auf beiden Seiten der Grenze, wo es zwei Seiten gibt) …; die reinen Monotonie- und Unabhängigkeitssätze (`kreuzung_monoton`, `fahrstreifen_monoton`, `fuss_quer_egal`) haben kein eigenes Beispiel.“
* **Tatsächlicher Lean-Code (Z. 290–315):**
  * Die beiden Monotoniesätze `schutzweg_monoton` (Z. 151) und `haltestelle_monoton` (Z. 157) haben ebenfalls kein eigenes Beispiel in `beispiele_allaussagen`, fehlen aber in der Klammeraufzählung in Z. 37–38.
  * Bei `gegenverkehr_pruefe` (Z. 311–312) und `haltestelle_pruefe` (Z. 313–314) prüft `beispiele_allaussagen` die `pruefe`-Brücke jeweils nur auf einer Seite der Zahlengrenze (Gegenverkehr `460` ohne `500` für `pruefe .parken`; Haltestelle `1499` und `1500` ohne `1501` für `pruefe .halten`), während die zugrundeliegenden Hilfsfunktionen (`zuWenigFahrstreifen`, `haltestellenBereich`) beidseitig geprüft sind.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4

## Erledigung

Geprüft wurde mit Gemini 4 Neon (medium); die Basismodule `StVO/HaltenParken.lean` und `KHVG/Laufzeit.lean` und die Gesetzestexte lagen vor.

* Klasse 3 (`frage_kuendigung_letzter_tag`): behoben. Das Theorem prüft jetzt auch `kuendigungRechtzeitigMilde` für den 28. Februar 2027, damit „nach beiden Lesarten“ mitbewiesen ist.
* Klasse 4 Nr. 1: behoben. `anpassung_abstand_beginn` wird in der Frage und im Beispielsatz mitzitiert.
* Klasse 4 Nr. 2: behoben. Der Dateikopf sagt „Beispielsätze“ statt „Sätze“.
* Klasse 4 Nr. 3: behoben. Der Verweis lautet jetzt Annahme 2 (dort steht „keine Werktagsverschiebung“).
* Klasse 4 Nr. 4: behoben. Die Aufzählung nennt auch `schutzweg_monoton` und `haltestelle_monoton`; `beispiele_allaussagen` prüft `haltestelle_pruefe` bei 1501 cm und `gegenverkehr_pruefe` bei 500 cm auf der Gegenseite.

Nachtrag zur Erledigung (Endprüfung): Die Einträge in `site/befunde.md` sind im Beitrag entfallen, weil die Seite „Befunde“ an der Größengrenze steht (`verify/check_seitengroesse.sh`); die Aussagen stehen in den Dateiköpfen von `StVO/HaltenParkenAllaussagen.lean` und `KHVG/LaufzeitAllaussagen.lean` und in `site/module.md`. In der Endprüfung außerdem: Zusammentreffen von § 10 Abs 1 und 2 DMSG in `beide_verbote_schwereres_delikt` als Vereinfachung des Modells gekennzeichnet (§ 22 VStG offen), das „Jahr“ des § 14b Abs 2 KHVG in `anpassung_abstand` und `frage_anpassung_schaltjahr` als Lesart ausgewiesen, ECLI der VwGH 93/02/0042 und 86/02/0056 im Kopf des StVO-Moduls ergänzt.
