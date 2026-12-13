# Semantische Gegenprüfung: Allaussagen (GOG-NR Fristen, LAG §§ 161–163, PKG § 16a) samt Fragen und Übersichtsseiten

Unabhängige Gegenprüfung nach `SKILL.md` (Prüfachsen 1 und 2) ohne Shell-Ausführung und ohne Netz.

## Gegenstand und Quellen

Geprüft wurden die geänderten und neuen Dateien im vollständigen Quelltext gegen die beiliegenden Normtexte (`sources/`):

* `AustrianLawLean/GOGNR/FristenAllaussagen.lean` (neu, nur Sätze; §§ 24, 26, 33, 46, 107 GOG-NR)
* `AustrianLawLean/LAG/Ruhezeit.lean` (neue Sätze und Kopfzeilen; §§ 161–163 LAG 2021, abgeglichen mit `sources/NOR40232780.txt`, `sources/NOR40232781.txt`, `sources/NOR40232782.txt` und `sources/NOR40277967.txt`)
* `AustrianLawLean/PKG/Kosten.lean` (neuer Abschnitt „Für alle Beträge (Tiefe)“; § 16a PKG, abgeglichen mit `sources/NOR40209131.txt`)
* `AustrianLawLean/Fragen/Nationalrat.lean` (vier neue Fragen im Abschnitt „Fristen im Nationalrat: Aussagen für alle Daten“)
* `AustrianLawLean/Fragen/LandarbeitsG.lean` (drei neue Fragen im Abschnitt „Ruhezeiten“)
* `site/befunde.md` (neue Zeile zu den GOG-NR-Fristen) und `site/module.md` (Zeilen zu `LAG/Ruhezeit.lean`, `PKG/Kosten.lean`, `GOGNR/FristenAllaussagen.lean`)

## Ergebnis in Kürze

* **Klasse 1 (Verdrehte Ungleichungen / falsche Rundungsrichtung):** Keine Funde. Alle Ungleichungen, Implikationen und Rundungsrichtungen wurden Wort für Wort aus dem Lean-Typ übersetzt und mit Zahlenbeispielen in beide Richtungen gegengeprüft.
* **Klasse 2 (Direkte sachliche Widersprüche):** Keine Funde. Alle nachgerechneten Daten, Wochentage, Summen, Prozentsätze und Cent-Beträge in Prosa und Beispielen stimmen.
* **Klasse 3 (Überzogene Behauptungen / nicht mitbewiesene Teile):** 2 Funde.
* **Klasse 4 (Kleinere Unschärfen):** 7 Funde.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `istFeiertagImLand_ohne_zusatz`: Docstring verschweigt offene Karfreitagsregelung und nicht modellierten KV-Ersatz

* **Datei und Deklaration:** `AustrianLawLean/LAG/Ruhezeit.lean`, `istFeiertagImLand_ohne_zusatz` (Z. 385–390).
* **Behauptung im Docstring:** „In Wien, Salzburg und Tirol enthalten die Landarbeitsordnungen keinen Feiertag über Abs 7 hinaus (Quellen im Dateikopf); dort ist ein Tag für jedes Datum und jeden Kollektivvertrag genau dann Feiertag, wenn er nach Abs 7 einer ist.“
* **Tatsächliche Aussage im Lean-Code und im Dateikopf:** Der Satz beweist `istFeiertagImLand l k d = some (istFeiertag d)` im Modell. Der eigene Dateikopf hält jedoch in Z. 105–106 fest, dass die Karfreitagsregelung für Angehörige bestimmter Kirchen (darunter § 61 Abs 1 Wr. LAO) **offen und nicht modelliert** ist, und in Z. 116, dass ein Ersatztag durch Kollektivvertrag (§ 163 Abs 8 Satz 4 LAG, `sources/NOR40232782.txt`) nicht modelliert ist (das Modell liefert `some false`). Während der Befund im Dateikopf (Z. 72–74) diese Einschränkung nennt, liest sich der Docstring von `istFeiertagImLand_ohne_zusatz` weiterhin als uneingeschränkte Aussage über die Rechtslage („für jedes Datum und jeden Kollektivvertrag“).
* **Gegenbeispiel:** Wien am Karfreitag (Fortgeltung von § 61 Abs 1 Wr. LAO nach Dateikopf offen) bzw. ein durch Kollektivvertrag nach § 163 Abs 8 Satz 4 festgelegter Ersatztag: `istFeiertagImLand .wien true d` liefert `some false`.
* **Vorschlag:** Im Docstring wie im Dateikopf (Z. 72–74) ergänzen, dass es sich um eine Aussage über das Modell handelt und Karfreitagsregelung sowie KV-Ersatztag nicht modelliert sind.

### 3.2 `frage_ruhepause_zwei_mal_15`: „gehen nur“ übersieht § 162 Satz 3 LAG (KV/BV-Teilung)

* **Datei und Deklaration:** `AustrianLawLean/Fragen/LandarbeitsG.lean`, `frage_ruhepause_zwei_mal_15` (Z. 73–78).
* **Behauptung in der Antwort:** „Zwei Pausen von je einer Viertelstunde gehen **nur**, wenn es im Interesse der Arbeitnehmerinnen und Arbeitnehmer liegt oder aus betrieblichen Gründen notwendig ist (Satz 2, als gegeben angenommen); dann genügen sie.“ Zudem: „zwei Pausen zu je 15 Minuten zählen nicht zusammen (Lesart des Modells).“
* **Tatsächlicher Gesetzeswortlaut (`sources/NOR40232781.txt`):** § 162 Satz 3 LAG lautet: „Durch Kollektivvertrag, soweit dieser keine Regelung trifft durch Betriebsvereinbarung, kann eine andere Teilung der Ruhepause zugelassen werden.“ Das „nur“ in der Antwort blendet diese gesetzliche Ausnahme aus, ohne darauf hinzuweisen, dass Satz 3 im Modell nicht abgebildet ist (vgl. Annahme 3 in `LAG/Ruhezeit.lean`, Z. 83–84). Nebenbei ergibt sich bei genau zwei Pausen zu je 15 Minuten das „Nein“ ohne Teilungsgrund bereits aus dem Zusammenspiel von Satz 1 und Satz 2, nicht erst aus einer bloßen Lesart des Modells (Lesart ist das Nicht-Zusammenzählen anderer kurzer Pausen).
* **Gegenbeispiel:** Neun Stunden Tagesarbeitszeit, zwei Pausen zu je 15 Minuten, kein Grund nach Satz 2, aber ausdrückliche Zulassung durch Kollektivvertrag oder Betriebsvereinbarung nach § 162 Satz 3 LAG.
* **Vorschlag:** In der Antwort § 162 Satz 3 (Kollektivvertrag / Betriebsvereinbarung, nicht modelliert) als weitere Ausnahme nennen und „Lesart“ auf andere Pausenlängen eingrenzen.

---

## Klasse 4: Kleinere Unschärfen

### 4.1 `vorberatung_erster_tag`: „der erste Tag“ ist nur an zwei Tagen bewiesen; `beginn = none` fehlt im Kopf

* **Datei und Deklaration:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, Dateikopf (Z. 23–25) und `vorberatung_erster_tag` (Z. 295–301).
* **Befund:** Kopf und Docstring-Überschrift behaupten, „der erste Tag, an dem nach § 26 Abs 7 verlangt werden kann“, sei der Tag nach dem Ende der (gehemmten) Sechsmonatsfrist. Der Satz beweist jedoch nur `true` am Folgetag und `false` am Fristende selbst (und nur für `beginn = none`), nicht `false` für alle früheren Tage (`toTag heute ≤ toTag ende`). Im Dateikopf fehlt zudem die Voraussetzung `beginn = none`.
* **Vorschlag:** Einen Satz `vorberatungVerlangbar frei zuweisung heute none = true ↔ Datum.toTag (endeMitHemmung frei zuweisung 6) < Datum.toTag heute` ergänzen oder den Kopf auf die beiden tatsächlich geprüften Tage und `beginn = none` einschränken.

### 4.2 Reine Definitionsauflösungen nicht im Docstring ausgewiesen

* **Dateien und Deklarationen:**
  * `AustrianLawLean/GOGNR/FristenAllaussagen.lean`: `berichtsverlangen_gdw` (Z. 339–344).
  * `AustrianLawLean/LAG/Ruhezeit.lean`: `nachtruhe_ausreichend_gdw` (Z. 154–159), `nachtruhe_verletzt_gdw` (Z. 167–171), `ruhepause_ohne_teilung_gdw` (Z. 193–198), `ruhepause_ohne_pause_gdw` (Z. 227–230), `wochenendruhe_gdw` (Z. 248–253), `schicht_ok_gdw` (Z. 286–291), `schicht_laenge` (Z. 293–296), `istFeiertagImLand_abs7` (Z. 375–378), `sonstigerFeiertag_kvErsatz` (Z. 380–383); zudem `## Befunde` (Z. 64–75).
* **Befund:** Nach `SKILL.md` (Abschnitt 2, Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring als solche ausgewiesen sein. Bei `berichtsverlangen_gdw` steht dieser Hinweis zwar im Dateikopf (Z. 27), fehlt aber im Docstring selbst (wo zudem „innerhalb der sechs Monate“ steht, obwohl `Datum.le` keine untere Grenze hat und auch Daten vor der Zuweisung zulässt). In `LAG/Ruhezeit.lean` sind die genannten `simp`-Sätze weder im Docstring noch unter `## Befunde` als Definitionsauflösung kenntlich gemacht (anders als `feiertage_wie_arg` in Z. 330).
* **Vorschlag:** In den jeweiligen Docstrings (und bei `LAG/Ruhezeit.lean` in `## Befunde`) kurz „entfaltet die Definition“ ergänzen.

### 4.3 `endeTageMitHemmung_nicht_frueher`: Voraussetzung `tage ≤ 800` fehlt im Docstring

* **Datei und Deklaration:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, `endeTageMitHemmung_nicht_frueher` (Z. 242–248).
* **Befund:** Der Docstring sagt ohne Einschränkung „nie vor dem Ende ohne Hemmung“, der Lean-Satz setzt aber `ht : tage ≤ 800` voraus.
* **Gegenbeispiel:** Für `tage = 801` bricht `zaehleBis` nach 800 Schritten ab, sodass `endeTageMitHemmung` einen Tag vor `start + 801` endet.
* **Vorschlag:** „für Fristen bis zu 800 Tagen“ im Docstring ergänzen.

### 4.4 `berichtsverlangen_frueher`: Verweis auf ein Beispiel, das den Satz nicht vorführt

* **Datei und Deklaration:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, `berichtsverlangen_frueher` (Z. 364–370).
* **Befund:** Der Docstring verweist als Beispiel auf `frage_berichtsverlangen_schalttag`. Dieses prüft aber nur den letzten rechtzeitigen Tag (`⟨2028, 2, 29⟩`, `true`) und den Folgetag (`⟨2028, 3, 1⟩`, `false`), kein echtes Paar `u' < u`, für das beide Tage zulässig sind.
* **Vorschlag:** Ein kurzes `example` mit einem früheren Tag (z. B. `⟨2028, 2, 1⟩` neben `⟨2028, 2, 29⟩`) ergänzen oder den Verweis anpassen.

### 4.5 `frage_volksbegehren_zwei_tage`: Teilfrage „mehr als zwei Tage“ für den Regelfall mit Hemmung offen

* **Datei und Deklaration:** `AustrianLawLean/Fragen/Nationalrat.lean`, `frage_volksbegehren_zwei_tage` (Z. 102–113).
* **Befund:** Die Frage lautet, ob das Ergebnis je um mehr als zwei Tage davon abhängen kann, ob man zweistufig oder fünf Monate auf einmal rechnet. Die Antwort „Nein“ gilt ausdrücklich nur ohne die Hemmung nach § 107; für den gesetzlichen Fall mit Hemmung (§ 107 nennt § 24 Abs 2) sagt die Antwort nur, dass die zweistufige Rechnung später enden kann (`zweistufig_gehemmt_spaeter`), nicht aber, ob der Unterschied mit Hemmung zwei Tage übersteigen kann (dafür existiert kein Allaussage-Satz).
* **Vorschlag:** Ergänzen, dass die Zwei-Tage-Schranke mit Hemmung im Modell nicht allgemein bewiesen ist.

### 4.6 `wochenendruhe_36h_deckt_sonntag`: Tippfehler im `example` (`720 ≤ 720` statt `720 ≤ 1440`)

* **Datei und Deklaration:** `AustrianLawLean/LAG/Ruhezeit.lean`, `example` nach `wochenendruhe_36h_deckt_sonntag` (Z. 263–265).
* **Befund:** Im ersten Konjunkt steht `720 ≤ 720 ∧ 2880 ≤ 720 + 36 * 60` statt `720 ≤ 1440 ∧ 2880 ≤ 720 + 36 * 60` (Bedingung `b ≤ 1440` aus `wochenendruhe_36h_deckt_sonntag`). Die Aussage ist trivialerweise wahr, prüft aber nicht die linke Ungleichung der Formel.
* **Vorschlag:** `720 ≤ 720` zu `720 ≤ 1440` korrigieren.

### 4.7 `PKG/Kosten.lean`: Defekter Satz im Abschnittskopf und zu scharfe Monotonie-Formulierung

* **Datei und Deklarationen:** `AustrianLawLean/PKG/Kosten.lean`, Abschnittskopf „Für alle Beträge (Tiefe)“ (Z. 133–137) und `kostenbeitrag_ub_monoton_hoechstbetrag` (Z. 148–154).
* **Befund:**
  1. Im Abschnittskopf (Z. 136) ist „Gesetzessatz bleibt es bei ‚höchstens‘“ sprachlich unvollständig; außerdem wenden die nachfolgenden Beispiele die Sätze nicht durchgängig „auf den Grundbetrag“ an (das zweite Beispiel verwendet den Abs-3-Grundbetrag von 100 Euro auch für Abs 2; das dritte Beispiel zu Abs 4a hat keinen Grundbetrag).
  2. Im Docstring von `kostenbeitrag_ub_monoton_hoechstbetrag` (Z. 148) suggeriert „Ist der Betrag höher, ist es auch das Ergebnis“ strenge Monotonie; bewiesen ist schwache Monotonie (`k1 ≤ k2`).
* **Gegenbeispiel:** `ub = 100000` (1 000,00 Euro), `h1 = 20000` (200,00 Euro) und `h2 = 30000` (300,00 Euro): `h1 < h2`, dennoch liefern beide `k1 = k2 = 1000` (10,00 Euro).
* **Vorschlag:** Abschnittskopf sprachlich glätten („auf Beispielzahlen“ statt „auf den Grundbetrag“) und im Docstring von `kostenbeitrag_ub_monoton_hoechstbetrag` „ist das Ergebnis nicht niedriger“ schreiben (wie in `kostenbeitrag_ub_monoton`).

---

## Geprüft und in Ordnung

* **Ungleichungen und Rundungsrichtungen:**
  * `GOGNR/FristenAllaussagen.lean`: `zaehleBis_mindestens`, `endeMitHemmung_nicht_frueher`, `endeTageMitHemmung_nicht_frueher`, `verlangbar_mit_hemmung_ohne_hemmung`, `berichtsverlangen_frueher`, `zweistufig_hoechstens_zwei_tage`, `tage_vier_monate_spaeter`, `monate_tage_bis_25`.
  * `LAG/Ruhezeit.lean`: `nachtruhe_ausgleich_summe`, `wochenendruhe_36h_deckt_sonntag`, `schicht_ok_monoton`, `schicht_36_genuegt`, `schicht_kuerzung_braucht_ausgleich`, `ruhepause_teilung_schadet_nicht`, `ruhepause_halbe_stunde_genuegt`, `ruhepause_weitere_pause_schadet_nicht`.
  * `PKG/Kosten.lean`: `kostenbeitrag_ub_monoton`, `kostenbeitrag_ub_scharf` (inkl. Kante `100 * h` vs. echte Kürzung ab `100 * (h + 1)`), `kostenbeitrag_ub_groesster`, `beitragsfrei_halber_satz`, `kostenbeitrag_beitragsfrei_scharf`, `verguetung_sicherheits_vrg_monoton`, `verguetung_sicherheits_vrg_groesster`.
* **Nachgerechnete Daten, Wochentage und Beträge:**
  * GOG-NR: 31. 8. 2027 + 6 Monate = 29. 2. 2028 (Schaltjahr); 12. 6. 2027 + 6 Monate = 12. 12. 2027, mit 61 Tagen Sommerpause (16. 7.–14. 9.) = 11. 2. 2028; 12. 6. 2027 + 800 Tage = 20. 8. 2029 (mitten in der Sommerpause); 31. 1. 2027 zweistufig = 28. 6. 2027 vs. 5 Monate = 30. 6. 2027; 7. 10. 2027 = Donnerstag (Wochentag 3), +28 Tage = 4. 11. 2027, +56 Tage = 2. 12. 2027; 20. 7. 2027 + 56 Tage = 14. 9. 2027, mit Sommerpause = 9. 11. 2027; 10. 7. 2027 = Samstag (Wochentag 5), +56 Tage gehemmt = 4. 11. 2027 (Donnerstag, Wochentag 3); 10. 7. 2027 Volksbegehren gehemmt zweistufig = 10. 2. 2028 vs. 5 Monate gehemmt = 9. 2. 2028.
  * LAG: 7 + 4 = 11; 9 Stunden = 540 Minuten, 6 Stunden = 360 Minuten; Samstag 6 Uhr (360) + 36 h (2160) = 2520 (Sonntag 18 Uhr, 18 h des Sonntags gedeckt, 6 h fehlen), Samstag 12 Uhr (720) + 2160 = 2880 (Sonntag 24 Uhr); 24 + 24 + 48 + 48 = 144 (Durchschnitt 36, Fehlstunden 24 = Überschreitungen 24), 24 + 24 + 48 + 47 = 143; `List.range 30` ab 2027 deckt genau 2027–2056 ab.
  * PKG: 45 000,00 € (4 500 000 Cent) → 300,00 € (30 000 Cent); 12 345,67 € (1 234 567 Cent) → 123,45 € (12 345 Cent); 10 000,00 € (0,5 %) = 5 000,00 € (1,0 %) = 50,00 €; 30 000,00 € vs. 15 000,00 € bei 100 € Deckel → je 100,00 €; 250 000,00 € (25 000 000 Cent) × 0,55 % = 1 375,00 € (137 500 Cent), 137 501 × 10 000 > 25 000 000 × 55, 25 000 001 Cent → 137 500 Cent.
* **Normtext-Abgleich:** Alle Zitate in `LAG/Ruhezeit.lean` (§§ 161–163 LAG, Art 151 Abs 63 Z 4 B-VG) und `PKG/Kosten.lean` (§ 16a PKG) stimmen wörtlich mit den Dateien in `sources/` überein.
* **Übersichtsseiten:** Alle in `site/befunde.md` und `site/module.md` neu oder geändert genannten Deklarationsnamen existieren exakt unter diesen Namen.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 7

## Erledigung

Jeder Fund wurde gegen Code und Normtext (§ 162 LAG `NOR40232781`, Kopf von `LAG/Ruhezeit.lean`) nachgeprüft; alle neun treffen zu.

| Fund | Erledigung |
|------|------------|
| 3.1 | Docstring von `istFeiertagImLand_ohne_zusatz`: „im Modell“, Karfreitagsregelung als nicht modelliert genannt (Antwort `some false`). |
| 3.2 | Antwort von `frage_ruhepause_zwei_mal_15`: Satz 2 als Ausnahme mit seinem Wortlaut, § 162 Satz 3 (Kollektivvertrag, Betriebsvereinbarung) als nicht modelliert genannt; „Lesart“ dort gestrichen, das Nein folgt für genau zwei Viertelstunden aus Satz 1 und 2. |
| 4.1 | Neuer Satz `vorberatung_verlangbar_gdw` (für jeden Tag: verlangbar genau dann, wenn nach dem Fristende); Kopf nennt `beginn = none`. |
| 4.2 | `berichtsverlangen_gdw` als ausgewiesen gekennzeichnet, „spätestens am Ende der sechs Monate“ mit Hinweis auf die fehlende untere Grenze; in `LAG/Ruhezeit.lean` ein Satz im Befund-Abschnitt, der die `…_gdw`-Sätze, `schicht_laenge`, `istFeiertagImLand_abs7` und `sonstigerFeiertag_kvErsatz` als ausgewiesen kennzeichnet. |
| 4.3 | Docstring von `endeTageMitHemmung_nicht_frueher`: „bis zu 800 Tagen“. |
| 4.4 | Beispiel nach `berichtsverlangen_frueher` um den 1. Februar 2028 ergänzt, Verweis im Docstring angepasst. |
| 4.5 | Antwort von `frage_volksbegehren_zwei_tage`: mit Hemmung ist die Zwei-Tage-Schranke nicht allgemein bewiesen. |
| 4.6 | Beispiel nach `wochenendruhe_36h_deckt_sonntag`: `720 ≤ 1440`. |
| 4.7 | Abschnittskopf in `PKG/Kosten.lean` neu gefasst („Beispielzahlen“, „Das Gesetz sagt höchstens“); `kostenbeitrag_ub_monoton_hoechstbetrag`: „nicht niedriger“. |

Außerdem ist die Zeile in `site/befunde.md` entfallen (Seitengröße nach AGENTS.md 3b); der Befund steht im Kopf von `GOGNR/FristenAllaussagen.lean`.
