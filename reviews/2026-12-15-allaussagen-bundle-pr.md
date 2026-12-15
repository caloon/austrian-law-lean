# Semantische Prüfung: Allaussagen-Module (`FSG`, `GOGNR`, `WMG`, `Bauordnung`) und zugehörige Fragen

Geprüfte Dateien:
* `AustrianLawLean/FSG/KlassenAllaussagen.lean` und `AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`
* `AustrianLawLean/GOGNR/SitzungAllaussagen.lean`, `AustrianLawLean/GOGNR/FristenAllaussagen.lean` (Abschnitt `## Nicht modelliert`) und `AustrianLawLean/Fragen/Nationalrat.lean` (`frage_sitzung_acht_tage`, `frage_sitzung_mit_feiertagen`)
* `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean` und `AustrianLawLean/Fragen/WMGMindeststandards.lean`
* `AustrianLawLean/Bauordnung/EinfriedungPhotovoltaikMonoton.lean` und `AustrianLawLean/Fragen/BauenZaunPv.lean`
* Geprüfte RIS-Quellen in `sources/`: `NOR12015924.txt` (§ 46 GOG-NR), `LWI40012397.txt` (§ 4 WMG), `LWI40017903.txt` (§ 8 WMG), `LWI40017914.txt` (WMG-VO 2026 Art. 1 § 1)

Hinweis zur Prüfgrundlage: Die bestehenden Basismodule (`FSG/Klassen.lean`, `GOGNR/Fristen.lean`, `WMG/Mindeststandards.lean`, `Bauordnung/GartenhausMonoton.lean` sowie die Länderquerschnitte) liegen in diesem Prüfpaket nicht als Quelltext vor; geprüft wurden die neuen Module und Fragen gegen ihren eigenen Lean-Code, ihre Docstrings und Befunde sowie gegen die verfügbaren RIS-Quellen.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

Alle Ungleichungen und Implikationen in den vier neuen Modulen zeigen in die im Docstring behauptete Richtung:
* `FSG/KlassenAllaussagen.lean`: `11000 < f.leistungWatt` („mehr als 11 kW“), `35000 < f.leistungWatt` („mehr als 35 kW“), `7500 < f.gesamtmasseKg` („über 7500 kg“), `3500 < f.gesamtmasseKg` („über 3500 kg“), Implikationskette `kette_a1_a2_a`.
* `GOGNR/SitzungAllaussagen.lean`: `wachstum` (`toTag ab + n ≤ toTag … ≤ toTag ab + 10 * n`), `sitzung_ohne_feiertage` (`10 ≤ … ≤ 12` und `wochentag < 5`), `lauf_tabelle` (Handrechnung für alle sieben Wochentage stimmt exakt mit `[(10, 3), (10, 4), (12, 0), (12, 1), (12, 2), (11, 2), (10, 2)]` überein).
* `WMG/MindeststandardsAllaussagen.lean`: `rund_scharf` (`1000 * rund ≤ basis * promille + 500` nach oben, `basis * promille < 1000 * rund + 500` nach unten), `rund_monoton`, `monatsleistung_pos_gdw` (`e + 500 ≤ ms` für „ab fünf Euro“ nach § 4 Abs 2 WMG), `gesamteinkommen_hoechstens_499_darunter` (`ms ≤ e + monatsleistung + 499 ∧ e + monatsleistung ≤ ms`), `vo2026_monoton_im_promillesatz`.
* `Bauordnung/EinfriedungPhotovoltaikMonoton.lean`: `einfriedung_niedriger_nie_strenger` und `photovoltaik_kleiner_nie_strenger` (`rang(kleiner) ≤ rang(groesser)` bei kleinerem Rang = milderem Verfahren).

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `zweimal_siebzig_prozent`: Docstring behauptet streng „weniger als einen Cent“, Satz beweist nach oben inklusiv `≤ 1 Cent`
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 159–164 (`zweimal_siebzig_prozent`)
* **Klasse:** 2
* **Behauptung im Docstring:** „Für jede Basis liegt das Doppelte des gerundeten 70-vH-Betrags (§ 8 Abs 2 Z 2 lit a) um **weniger als einen Cent** neben 140 vH der Basis.“
* **Tatsächliche Aussage im Lean-Code:**
  `1000 * (2 * rund basis 700) ≤ 1400 * basis + 1000 ∧ 1400 * basis < 1000 * (2 * rund basis 700) + 1000`
  Das linke Konjunkt ist **inklusiv** (`≤`): Nach oben darf das Doppelte des gerundeten Betrags um **höchstens einen Cent (einschließlich genau 1 Cent)** über 140 vH der Basis liegen; nur nach unten gilt strikt `<` (weniger als ein Cent).
* **Gegenbeispiel:** `basis = 5` (5 Cent): `rund 5 700 = (5 * 700 + 500) / 1000 = 4` Cent, das Doppelte ist `8` Cent; `140 %` von `5` Cent sind exakt `7,0` Cent (`1400 * 5 = 7000` Tausendstel Cent). Die Abweichung beträgt **genau 1 Cent**, nicht „weniger als einen Cent“ (ebenso für jede Basis mit Endziffer 5, z. B. `basis = 122985` Cent = 1 229,85 Euro: `2 * rund 122985 700 = 2 * 86090 = 172180` Cent gegenüber `140 % = 172179,0` Cent, Abweichung exakt `1` Cent). Während `rund_scharf` (Zeilen 59–60) die Asymmetrie korrekt angibt („nach oben um höchstens einen halben (inklusive), nach unten um weniger als einen halben Cent“), widerspricht der Docstring von `zweimal_siebzig_prozent` dem eigenen Satz und der Mathematik.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Negativfall für abgeleitete Motorräder außerhalb von A1 nicht bewiesen
* **Datei / Stelle:** `AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeile 22 (`## Befunde`, 2. Punkt) sowie `AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`, Zeilen 15–21 (`frage_a2_abgeleitetes_motorrad`)
* **Klasse:** 3
* **Behauptung im Text:**
  * `FSG/KlassenAllaussagen.lean`, Z. 22: „Ein abgeleitetes Motorrad, das auch A1 nicht einhält, ist durch A2 nicht gedeckt.“
  * `Fragen/FuehrerscheinKlassen.lean`, Z. 17: „Hält es die Grenzen der Klasse A1 nicht ein (etwa 250 ccm), ist es durch A2 nicht gedeckt.“
* **Tatsächliche Aussage im Lean-Code:** Weder `a2_abgeleitet_nur_ueber_a1` (Z. 154–157) noch das anschließende `example` (Z. 160–163) noch `frage_a2_abgeleitetes_motorrad` (Z. 18–21) beweisen diesen Negativfall oder das 250-ccm-Beispiel (`deckt [.A2] { m with hubraumCcm := 250 } = false`). Die Aussage folgt im Modell zwar aus `deckt_a2_gdw`, `motorrad_nicht_am` und `inA2`, ist aber weder als Satz noch als Beispiel im Lean-Code tatsächlich belegt.

### 3.2 Omnibus-Nachsatz in `frage_c1_7501_kg` nicht bewiesen; Zusatz „außer dem Lenkerplatz“ fehlt
* **Datei / Stelle:** `AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`, Zeilen 31–37 (`frage_c1_7501_kg`) sowie `AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeile 26 (`## Befunde`, 4. Punkt)
* **Klasse:** 3
* **Behauptung im Text:**
  * `Fragen/FuehrerscheinKlassen.lean`, Z. 33: „Ein Omnibus mit mehr als acht Plätzen fällt dagegen in D oder D1, nicht in C.“
  * `FSG/KlassenAllaussagen.lean`, Z. 26: „`inB`, höchstens 3500 kg und acht Plätze“
* **Tatsächliche Aussage im Lean-Code / Gesetzestext:** `frage_c1_7501_kg` prüft ausschließlich einen Lkw mit `plaetze := 2` (`7501` und `7500` kg); weder die Frage noch ein Satz in `FSG/KlassenAllaussagen.lean` beweist die Aussage für einen Omnibus mit mehr als acht Plätzen. Zudem lassen beide Textstellen den gesetzlichen Zusatz **„außer dem Lenkerplatz“** (§ 2 Abs 1 Z 5 lit a, Z 7, Z 9, Z 11, Z 13 FSG) weg, der die Grenze (acht Fahrgastplätze = neun Plätze insgesamt) festlegt.

### 3.3 `SitzungAllaussagen.lean`: „Ohne diese Voraussetzung stimmt die Zählung nicht“ überzogen und mehrdeutig
* **Datei / Stelle:** `AustrianLawLean/GOGNR/SitzungAllaussagen.lean`, Zeilen 29–31 (`## Was bewiesen ist`, Punkt `Voraussetzung`)
* **Klasse:** 3
* **Behauptung im Text:** „`Begrenzt` folgt daraus, dass nie drei Feiertage an drei aufeinanderfolgenden Tagen liegen (`KeineDrei`), also auch ohne Feiertage. **Ohne diese Voraussetzung stimmt die Zählung nicht (`rueckfall_beispiel`).**“
* **Tatsächliche Aussage im Lean-Code:**
  1. Grammatisch bezieht sich „diese Voraussetzung“ auf das unmittelbar davor genannte `KeineDrei`. `KeineDrei` ist aber für `Begrenzt` und `zaehlung` **nicht notwendig**: Ein Kalender mit genau drei aufeinanderfolgenden Feiertagen (z. B. Montag bis Mittwoch, sonst keine Feiertage) verletzt `KeineDrei`, erfüllt aber weiterhin `Begrenzt` (Donnerstag ist Werktag, Abstand höchstens 4 Tage) und damit auch `zaehlung`.
  2. Selbst bei Bezug auf `Begrenzt` belegt `rueckfall_beispiel` (Z. 318–325) mit `f = fun _ => true` nur ein einzelnes Gegenbeispiel („ohne `Begrenzt` muss die Zählung im Allgemeinen nicht stimmen“), nicht dass sie bei jeder Verletzung von `Begrenzt` für alle Daten falsch wird (hat ein Kalender etwa nur im Dezember zehn freie Tage in Folge, stimmt die Zählung im Juni dennoch).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `WMG/MindeststandardsAllaussagen.lean`: Befund zu `paar_zusammen_140_prozent` lässt Rundungsvorbehalt weg
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeile 44 (`## Befunde`, 4. Punkt)
* **Klasse:** 4
* **Behauptung im Text:** „**Ein Paar bekommt zusammen 140 % des Werts nach Z 1** (`paar_zusammen_140_prozent`): zwei Beträge zu je 70 % (860,92 Euro, zusammen 1 721,84 Euro) gegenüber 1 229,89 Euro für eine alleinstehende Person.“
* **Tatsächliche Aussage im Lean-Code:** `140 %` von `1 229,89 Euro` sind `1 721,846 Euro`, nicht `1 721,84 Euro` (Abweichung `0,6 Cent`). `paar_zusammen_140_prozent` beweist das Ein-Cent-Band, nicht exakte Gleichheit. Während Zeilen 24, 167 und `Fragen/WMGMindeststandards.lean` Zeile 27 den Zusatz „bis auf einen Cent Rundung“ nennen, fehlt er im Befund-Punkt in Zeile 44.

### 4.2 `Fragen/WMGMindeststandards.lean`: Hypothese `500 ≤ ms` von `gesamteinkommen_sprung_an_der_klippe` nicht erwähnt
* **Datei / Stelle:** `AustrianLawLean/Fragen/WMGMindeststandards.lean`, Zeilen 16–17 (`frage_klippe_weniger_geld`)
* **Klasse:** 4
* **Behauptung im Text:** „Die Rechnung gilt für jeden Mindeststandard (`gesamteinkommen_sprung_an_der_klippe`), nicht nur für diesen.“
* **Tatsächliche Aussage im Lean-Code:** `gesamteinkommen_sprung_an_der_klippe (ms : Nat) (h : 500 ≤ ms)` (Z. 133) setzt `500 ≤ ms` voraus (für alle neun Mindeststandards der WMG-VO 2026 erfüllt, da der kleinste `33 207 Cent` beträgt, für allgemeines `ms : Nat < 500` jedoch nicht).

### 4.3 `FSG/KlassenAllaussagen.lean`: Reine Entfaltungen von `deckt` und `umfasst` als `Befund` bezeichnet
* **Datei / Stelle:** `AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeilen 101–147 (`deckt_a1_gdw`, `deckt_a2_gdw`, `deckt_a_gdw`)
* **Klasse:** 4
* **Befund:** Während `mem_alleKlassen`, `deckt_einzel`, `umfasst_a1` bis `umfasst_d`, `motorrad_nicht_am` und `kraftwagen_nicht_am_f` im Docstring ausdrücklich als Entfaltung („Ausgewiesen“) markiert sind, tragen `deckt_a1_gdw`, `deckt_a2_gdw` und `deckt_a_gdw` die Auszeichnung `**Befund (für jedes Fahrzeug):**`, obwohl sie unmittelbar `deckt_einzel` mit der jeweiligen Tabellenentfaltung (`umfasst_a1`, `umfasst_a2`, `umfasst_a`) zusammensetzen. Nach `SKILL.md` (Prüfachse 1, Punkt 6) sollten Sätze, die nur Definitionen entfalten, im Docstring als solche ausgewiesen sein.

### 4.4 `Fragen/Nationalrat.lean`: `frage_sitzung_mit_feiertagen` prüft `werktag` für den Endtag nicht selbst
* **Datei / Stelle:** `AustrianLawLean/Fragen/Nationalrat.lean`, Zeilen 142–149 (`frage_sitzung_mit_feiertagen`)
* **Klasse:** 4
* **Befund:** Die Antwort schließt „der 5. November ist der achte (`zaehlung_beispiel`; …)“. `frage_sitzung_mit_feiertagen` selbst beweist nur `sitzungSpaetestens feiertageBeispiel ⟨2027, 10, 22⟩ = ⟨2027, 11, 5⟩ ∧ anzahl feiertageBeispiel ⟨2027, 10, 22⟩ 14 = 8`, nicht `werktag feiertageBeispiel ⟨2027, 11, 5⟩ = true`. Da das zitierte `zaehlung_beispiel` (`GOGNR/SitzungAllaussagen.lean`, Z. 310–314) das fehlende Konjunkt enthält, liegt nur eine kleine Unschärfe vor.

---

## Geprüft ohne Beanstandung

* **`Bauordnung/EinfriedungPhotovoltaikMonoton.lean` und `Fragen/BauenZaunPv.lean`:** Beide Allaussagen (`einfriedung_niedriger_nie_strenger`, `photovoltaik_kleiner_nie_strenger`), die Qualifikation für Tirol, Burgenland und Kärnten (`pv_ohne_groessenabhaengigkeit`, `pv_schutzzone_none`), die Notwendigkeit von `abstandsflaechenEingehalten = true` in der Steiermark (`abstandsflaechen_voraussetzung_zaun_pv`), die beidseitigen Grenzbeispiele (`strenger_beispiel_zaun_pv`) sowie alle drei Fragen in `Fragen/BauenZaunPv.lean` sind konsistent; die Strenge-Ordnung ist sauber als Lesart ausgewiesen.
* **Gesetzestexte und Lesarten in `GOGNR/SitzungAllaussagen.lean` und `WMG/MindeststandardsAllaussagen.lean`:** Die Zitate aus § 46 Abs 6 und 7 GOG-NR (`NOR12015924`), § 4 Abs 2 WMG (`LWI40012397`) und § 8 Abs 2 WMG (`LWI40017903`) sowie die Beträge der WMG-VO 2026 (`LWI40017914`) stimmen mit den Quellen überein. Die Lesarten (Tag des Verlangens zählt nicht mit; kaufmännische Rundung; errechneter Mindestbetrag = Mindeststandard minus Einkommen; einstufige Tabelle `umfasst`) sind durchgehend als Lesarten gekennzeichnet. Die Beispiele zu den Leistungsgrenzen (11 000 / 11 001 W und 35 000 / 35 001 W in `FSG/KlassenAllaussagen.lean`), den beiden Enden von `gesamteinkommen_hoechstens_499_darunter` (`WMG/MindeststandardsAllaussagen.lean`) und den Kalenderdaten in `Fragen/Nationalrat.lean` sind rechnerisch richtig.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 `zweimal_siebzig_prozent` „weniger als einen Cent“ | Docstring berichtigt: nach oben höchstens einen Cent (einschließlich, Beispiel Basis 5 Cent), nach unten weniger als einen Cent; der Satz selbst war richtig. |
| 3.1 Negativfall abgeleitetes Motorrad nicht bewiesen | Beide Stellen (Kopf `FSG/KlassenAllaussagen`, Frage) sagen jetzt „im Modell“ und nennen `deckt_a2_gdw`; „nicht eigens nachgerechnet“. |
| 3.2 Omnibus-Nachsatz, „außer dem Lenkerplatz“ | Zusatz „außer dem Lenkerplatz“ ergänzt; der Omnibus-Satz verweist auf `deckt_d_kraftwagen` und ist als nicht eigens nachgerechnet gekennzeichnet. |
| 3.3 „Ohne diese Voraussetzung“ in `SitzungAllaussagen` | Umformuliert: `KeineDrei` ist hinreichend, nicht notwendig; ohne `Begrenzt` stimmt die Zählung im Allgemeinen nicht (Gegenbeispiel: alle Tage frei). |
| 4.1 Rundungsvorbehalt im Befund | „bis auf einen Cent Rundung“ ergänzt. |
| 4.2 Hypothese `500 ≤ ms` in der Frage | Frage nennt die Voraussetzung und dass sie für alle Beträge der WMG-VO 2026 gilt. |
| 4.3 `deckt_*_gdw` als „Befund“ | Docstrings sagen, dass es Zusammensetzungen von `deckt_einzel` und `umfasst_*` sind. |
| 4.4 `werktag` des Endtags in der Frage | Antwort verweist auf `zaehlung_beispiel`, das `werktag` mitbeweist. |
