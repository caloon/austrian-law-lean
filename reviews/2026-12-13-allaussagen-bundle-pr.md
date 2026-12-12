# Review: PR „Allaussagen“ (GOG-NR Fristen, LAG §§ 161 bis 163, PKG § 16a) samt Fragen

Datum: 13. 12. 2026. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig vom Autor, über den ganzen
Branch `pr/gognr-fristen-allaussagen` gegen `upstream/main` (nach den drei Einzel-Reviews vom 12. 12. 2026 und ihren Erledigungen).

Geprüft: `AustrianLawLean/GOGNR/FristenAllaussagen.lean` (neu), die neuen Sätze und Kopfzeilen in `AustrianLawLean/LAG/Ruhezeit.lean`
und `AustrianLawLean/PKG/Kosten.lean`, die neuen Fragen in `AustrianLawLean/Fragen/Nationalrat.lean` und
`AustrianLawLean/Fragen/LandarbeitsG.lean`, die neue Zeile in `site/befunde.md` und die Zeilen in `site/module.md`. Die Definitionen
(`zaehleBis`, `endeMitHemmung`, `vorberatungVerlangbar`, `berichtsverlangenZulaessig`, `nachtruhe`, `ruhepauseGenuegt`,
`schichtRuheOk`, `sonstigerFeiertag`, `istFeiertagImLand`, `hoechstKostenbeitrag…`) sind unverändert und nur als Bezug gelesen.

Quellen: Normtexte aus `.ris-cache/` (§§ 161, 162, 163 LAG: `NOR40232780`, `NOR40232781`, `NOR40232782`) und die Zitate in den
Köpfen von `GOGNR/Fristen.lean` und `PKG/Kosten.lean`. Keine RIS-Abfrage, kein Netz.

Bau: `lake build AustrianLawLean.LAG.Ruhezeit AustrianLawLean.PKG.Kosten AustrianLawLean.Fragen.LandarbeitsG
AustrianLawLean.Fragen.Nationalrat AustrianLawLean.GOGNR.FristenAllaussagen --wfail` grün. Gegenproben in einer Testdatei unter `/tmp`
(`#eval` und zwei kleine Sätze, siehe 2.1 und 4.1).

## Ergebnis in Kürze

* Klasse 1 (falsche Rechtsaussage, verdrehte Ungleichung, falsche Rundung): **keine**. Alle neuen Ungleichungen habe ich Wort für Wort
  übersetzt und an Zahlen in beide Richtungen nachgerechnet: `endeMitHemmung_nicht_frueher`, `endeTageMitHemmung_nicht_frueher`,
  `verlangbar_mit_hemmung_ohne_hemmung`, `berichtsverlangen_frueher`, `zweistufig_hoechstens_zwei_tage`,
  `schicht_kuerzung_braucht_ausgleich`, `wochenendruhe_36h_deckt_sonntag` (719, 720, 1080; Samstag 6 Uhr deckt Sonntag bis 18 Uhr),
  `kostenbeitrag_ub_monoton`, `kostenbeitrag_ub_scharf` (3 000 099 und 3 000 100 Cent), `kostenbeitrag_ub_groesster`,
  `verguetung_sicherheits_vrg_groesster` (25 000 000 und 25 000 001 Cent). Die Antworten der sieben neuen Fragen stimmen mit
  Wortlaut und Modell überein (Einschränkungen in 4.4 und 4.8).
* Klasse 2: **ein** Fund (Docstring von `deckel_mit_sommerpause` sagt, `ende_monate_nie_in_der_pause` gelte dort nicht; er gilt dort).
* Klasse 3: **zwei** Funde (LAG: „ehrlicher Ergebnistyp“ für `istFeiertagImLand_bestimmt`, obwohl der nicht modellierte
  Kollektivvertrags-Ersatz `some false` gibt; „für jedes Datum genau dann Feiertag“ in Wien, Salzburg, Tirol, obwohl der Kopf die
  Karfreitagsregelung der Wr. LAO offen lässt).
* Klasse 4: **acht** Funde.

---

## Klasse 2: Aussage oder Prosa sagt nicht, was bewiesen ist

### 2.1 `deckel_mit_sommerpause`: „`ende_monate_nie_in_der_pause` gilt dort nicht mehr“ ist falsch

* **Datei:** `AustrianLawLean/GOGNR/FristenAllaussagen.lean`, Docstring von `deckel_mit_sommerpause`, Z. 275 bis 278.
* **Behauptung:** „(`ende_monate_nie_in_der_pause` gilt dort nicht mehr: die Voraussetzung `frei ende = false` ist verletzt)“.
* **Tatsächlich:** `ende_monate_nie_in_der_pause` hat keine Voraussetzung `frei ende = false`. Seine Voraussetzung ist
  `frei (endeMitHemmung frei start monate) = true`, die Folgerung `toTag ende = toTag start + 800`. Im Beispiel (25 Monate ab 12. 6. 2027,
  `sommerpause`) sind beide erfüllt; `deckel_mit_sommerpause` ist gerade ein Anwendungsfall des Satzes, kein Gegenbeispiel.
* **Beleg:** In der Testdatei geht durch:
  `example : Datum.toTag (endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25) = Datum.toTag ⟨2027, 6, 12⟩ + 800 :=
  ende_monate_nie_in_der_pause sommerpause ⟨2027, 6, 12⟩ 25 ⟨by decide, by decide⟩ (by decide) (by decide) (by decide +kernel)`.
* **Vorschlag:** Klammer ersetzen durch „(Fall, den `ende_monate_nie_in_der_pause` zulässt: Ende in der Pause nur genau 800 Schritte nach
  dem Anfang)“; das `example` oben kann als Beleg dazu.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 `istFeiertagImLand_bestimmt` heißt „ehrlicher Ergebnistyp“, deckt aber den nicht modellierten Ersatz nach Satz 4 mit `some false`

* **Datei:** `AustrianLawLean/LAG/Ruhezeit.lean`, Docstring Z. 391 bis 392; Kopf, Befund „Länder“, Z. 73 („außer in Vorarlberg antwortet
  das Modell nie mit `none`“).
* **Satz:** Für `l ≠ .vorarlberg`, jedes `k` und jedes `d` ist `istFeiertagImLand l k d` ein `some`. Bei `k = true`
  (Kollektivvertrag hat nach § 163 Abs 8 Satz 4 „anstelle der sonstigen Feiertage einen Ersatz“ festgelegt) liefert das Modell für
  **jeden** Tag außerhalb von Abs 7 `some false` (`sonstigerFeiertag_kvErsatz`). Welcher Ersatz das ist (ein anderer Tag, Entgelt, freie
  Zeit), weiß das Modell nicht; der Kopf, „Nicht modelliert“ (Z. 115), sagt selbst, der Ersatztag sei nicht modelliert.
* **Gegenbeispiel:** Burgenland, Kollektivvertrag legt als Ersatz für den 11. November einen freien 2. Jänner fest: Das Modell sagt für
  den 2. Jänner `some false` („kein Feiertag“), obwohl es den Ersatz nicht kennt. Genau diese Lage meint die Regel „nicht modelliert ist
  nie ein bestimmtes Ergebnis“ (`AGENTS.md`, ehrliche Ergebnistypen).
* **Vorschlag:** Die Bezeichnung „ehrlicher Ergebnistyp“ streichen und den Satz auf `k = false` beschränken, oder im Docstring und im
  Befund sagen: „mit Kollektivvertrags-Ersatz antwortet das Modell `some false`, auch für einen Ersatztag, den es nicht kennt“. An der
  Wurzel (Definition, nicht Teil dieses PR): bei `kvErsatz = true` `none` für Tage außerhalb von Abs 7, oder den Ersatztag als
  Parameter; dafür ein Issue.

### 3.2 Wien, Salzburg, Tirol: „für jedes Datum genau dann Feiertag, wenn Abs 7 ihn nennt“ gegen die offene Karfreitagsregelung

* **Datei:** `AustrianLawLean/LAG/Ruhezeit.lean`, Docstring von `istFeiertagImLand_ohne_zusatz` (Z. 384 bis 386: „enthalten die
  Landarbeitsordnungen keinen Feiertag über Abs 7 hinaus (Quellen im Dateikopf)“) und Befund „Länder“ (Z. 72 bis 73).
* **Tatsächlich:** Derselbe Kopf nennt in Z. 104 bis 105 „§ 61 Abs 1 Wr. LAO“ als Karfreitagsregelung für Angehörige bestimmter Kirchen
  und hält fest, ob sie ein „sonstiger Feiertag“ im Sinn des Abs 8 Satz 3 geblieben ist, sei **offen, nicht modelliert**. Der Satz
  liefert für Wien am Karfreitag `some false`; Befund und Docstring lesen sich als Aussage über die Rechtslage („für jedes Datum“). Dass
  Abs 9 hier nicht hilft, sei nur angemerkt: Er betrifft „Normen der kollektiven Rechtsgestaltung“, nicht die Landarbeitsordnungen
  (Wortlaut `NOR40232782`).
* **Vorschlag:** In Docstring und Befund ergänzen: „für Arbeitnehmerinnen und Arbeitnehmer ohne die Karfreitagsregelung der
  Landarbeitsordnungen (offen, siehe Kopf)“; Z. 98 bis 99 („enthalten keinen Feiertag über Abs 7 hinaus“) und Z. 104 mit derselben
  Einschränkung abgleichen.

## Klasse 4: kleinere Unschärfen

### 4.1 GOG-NR: „der erste Tag, an dem verlangt werden kann“ ist weiterhin nur an zwei Tagen bewiesen

`FristenAllaussagen.lean` Z. 23 bis 25 (Kopf, „Was bewiesen ist“) sagt „der erste Tag … ist … der Tag nach dem Ende der (gehemmten)
Sechsmonatsfrist (`vorberatung_erster_tag`)“. Der Satz zeigt `false` am Fristende und `true` am Folgetag, nicht `false` für alle früheren
Tage. Die Erledigungstabelle im Review vom 12. 12. (Fund 4.3) sagt, der Kopf behaupte das nicht mehr; er tut es noch. Der fehlende Satz
ist kurz und in der Testdatei bewiesen:

```lean
theorem vorberatung_genau (frei : Datum → Bool) (zuweisung heute : Datum) (hz : Brauchbar zuweisung) (hh : Brauchbar heute) :
    vorberatungVerlangbar frei zuweisung heute none = true ↔
      Datum.toTag (endeMitHemmung frei zuweisung 6) < Datum.toTag heute := by
  have he : Brauchbar (endeMitHemmung frei zuweisung 6) := zaehleBis_brauchbar frei _ 800 zuweisung hz
  unfold vorberatungVerlangbar
  simp only [Bool.and_true]
  exact lt_iff_toTag _ _ he hh
```

Vorschlag: aufnehmen und im Kopf neben `vorberatung_erster_tag` nennen (für § 26 Abs 8 tragen `berichtsverlangen_letzter_tag` und
`berichtsverlangen_frueher` zusammen „letzter Tag“ schon, über die Kontraposition).

### 4.2 `zweistufig_gehemmt_spaeter`: „einen Tag früher“ ohne Bezug

`FristenAllaussagen.lean` Z. 473 bis 475: „endet die zweistufige Rechnung … am 10. Februar 2028, eine Gesamtfrist … am 9. Februar 2028:
einen Tag früher.“ Gemeint ist die Gesamtfrist; der Name sagt „später“ (für die zweistufige Rechnung). Vorschlag: „die Gesamtfrist endet
einen Tag früher, die zweistufige Rechnung also einen Tag später“.

### 4.3 GOG-NR: Rechtsprechungsabschnitt doppelt

`FristenAllaussagen.lean` Z. 40 bis 41 nennt „VfGH, 0 Treffer“ zweimal. Vorschlag: den zweiten Satz streichen oder beide zu einem
zusammenziehen („im RIS nur beim VfGH gesucht, 0 Treffer“).

### 4.4 Frage zur Ruhepause: Satz 3 fehlt, und „Lesart“ trifft den Fall 15 + 15 nicht

`Fragen/LandarbeitsG.lean` Z. 73 bis 75 (`frage_ruhepause_zwei_mal_15`): „zwei Pausen zu je 15 Minuten zählen nicht zusammen (Lesart des
Modells). Zwei Pausen von je einer Viertelstunde gehen nur, wenn …“ (Satz 2). Für genau 2 × 15 folgt das „Nein“ ohne Teilungsgrund schon
aus dem Wortlaut („können anstelle einer halbstündigen Ruhepause zwei Ruhepausen von je einer Viertelstunde gewährt werden“, nur unter den
Voraussetzungen des Satzes 2); Lesart ist nur das Zusammenzählen anderer Pausen (etwa 20 + 15). Dagegen verschweigt das „nur“ den Satz 3
(„Durch Kollektivvertrag, soweit dieser keine Regelung trifft durch Betriebsvereinbarung, kann eine andere Teilung der Ruhepause zugelassen
werden“, `NOR40232781`), den das Modell nicht abbildet (Annahme 3). Vorschlag: „Nein, außer es liegt ein Grund nach Satz 2 vor oder ein
Kollektivvertrag oder eine Betriebsvereinbarung lässt eine andere Teilung zu (Satz 3, im Modell nicht abgebildet)“ und „Lesart“ auf
andere Pausenlängen beschränken.

### 4.5 `ruhepause_ohne_teilung_gdw`: „Rechtsprechung dazu nicht gesucht“ gegen den Kopf

`LAG/Ruhezeit.lean` Z. 194: „Rechtsprechung dazu nicht gesucht“. Der Kopf (Z. 48 bis 49) nennt die Abfrage `"LAG 2021 §162"` beim OGH
(0 Treffer). Vorschlag: „zu § 162 LAG 2021 im RIS nicht gefunden (Kopf); zur gleichlautenden Regel anderer Gesetze nicht gesucht“.

### 4.6 `sonstige_nie_abs7_2027_bis_2056`: die Allaussage ist ohne Rechnen über Jahre erreichbar

`LAG/Ruhezeit.lean` Z. 397 bis 402 und Befund Z. 74 („nur für 2027 bis 2056 geprüft“) sind ehrlich. Die Aussage gilt aber für jedes Jahr
aus der Lage der beweglichen Feiertage: Ostermontag frühestens 23. März (19. 3. nie), Fronleichnam spätestens 24. Juni (29. 6. nie); die
übrigen Tage (10. 10., 11. 11., 15. 11.) liegen außerhalb aller Daten des Abs 7. Vorschlag (optional): einen Satz über den Bereich von
`ARG.Feiertage` für Ostern (22. 3. bis 25. 4.) beweisen und daraus die Allaussage; sonst bleibt es bei der Prüfung über 30 Jahre.

### 4.7 PKG: Abschnittskopf schwer verständlich und zu weit

`PKG/Kosten.lean` Z. 133 bis 137: „Gesetzessatz bleibt es bei ‚höchstens‘“ ist kein verständlicher Satz (gemeint wohl: „Das Gesetz sagt
‚höchstens‘; das Modell rechnet …“). „Die Beispiele danach wenden sie auf den Grundbetrag an“ stimmt nur für das erste Beispiel; das
zweite rechnet Abs 2 mit 100 Euro (Grundbetrag des Abs 3, so im Docstring gesagt), das dritte hat keinen Grundbetrag. Vorschlag:
umformulieren und „auf Beispielzahlen“ statt „auf den Grundbetrag“.

### 4.8 Frage zum Volksbegehren: der Fall mit Hemmung ist nur halb beantwortet

`Fragen/Nationalrat.lean` Z. 102 bis 109 (`frage_volksbegehren_zwei_tage`): Die Frage ist, ob das Ergebnis „je um mehr als zwei Tage“
abhängen kann; die Antwort „Nein“ gilt ausdrücklich nur ohne Hemmung, mit ihr heißt es nur „kann … später enden“. § 107 nennt § 24 Abs 2,
die Hemmung ist also der Normalfall des Wortlauts. Gerechnet (`#eval` über alle Zuweisungstage 2027 und 2028): mit `sommerpause` und mit
einer längeren Pause vom 1. Juni bis 14. September liegt der Abstand gehemmt zwischen zwei Tagen früher und einem Tag später; ohne
Hemmung zwischen zwei Tagen früher und null. Ein Beweis für jede tagungsfreie Zeit fehlt. Vorschlag: „mit Hemmung im Modell an den
gerechneten Beispielen ebenfalls höchstens zwei Tage, aber auch später (`zweistufig_gehemmt_spaeter`); allgemein nicht bewiesen“.

---

## Geprüft und in Ordnung

* **GOG-NR, Erledigung des Reviews vom 12. 12.:** Befund zur Zählgrenze (800 Schritte, gezählte und tagungsfreie Tage zusammen),
  `deckel_mit_sommerpause` (20. 8. 2029, in der Pause, 800 Tage nach dem 12. 6. 2027), Einschränkungen „ohne Hemmung“ bei
  `wochenfrist_wochentag`, `zweistufig_hoechstens_zwei_tage`, Frage und `site/befunde.md`; `hemmung_wochentag_beispiel` (10. 7. 2027
  Samstag, 4. 11. 2027 Donnerstag) und `zweistufig_gehemmt_spaeter` (10. 2. gegen 9. 2. 2028) rechnen richtig.
* **§ 107:** Nur § 24 Abs 2 und § 26 Abs 7 der modellierten Fristen stehen in der Aufzählung; § 26 Abs 8, § 33 Abs 6 und § 46 Abs 2
  werden in Sätzen und Fragen ohne Hemmung behandelt. Das stimmt mit dem Zitat im Kopf von `GOGNR/Fristen.lean` überein.
* **Grenzen:** „binnen sechs Monaten … begonnen“ → verlangbar erst nach dem Fristende (`Datum.lt ende heute`); „innerhalb von sechs Monaten
  … überreicht“ → Fristende noch rechtzeitig (`Datum.le`), am Folgetag nicht. Beide als Lesart „Fristende gehört zur Frist“ ausgewiesen.
  31. 8. 2027 + 6 Monate = 29. 2. 2028 (Schaltjahr, Klemmregel) stimmt.
* **Hilfssätze** (`zaehleBis_ohne_pause`, `zaehleBis_mindestens`, `zaehleBis_frei_nur_am_deckel`, `monate_tage_bis_25`,
  `tage_vier_monate_spaeter`) sagen in den Docstrings genau, was sie beweisen; `berichtsverlangen_gdw` ist als Auflösung der Definition
  gekennzeichnet.
* **LAG:** Die Zitate im Kopf stimmen mit `.ris-cache/` überein (§ 161 Abs 1 und 3, § 162, § 163 Abs 1, 2, 5, 7, 8, 9). Abs 4
  („Zur Ermöglichung der Schichtarbeit kann im Schichtplan …“) ist im Kopf nicht zitiert, aber in der Frage als gegeben angenommen; die
  Frage zum Schichtplan (144 gegen 143 Stunden) und zur Nachtruhe (7 + 4 = 11, Ausnahmegrund angenommen, „entsprechend“ als Lesart)
  sind richtig. `schicht_kuerzung_braucht_ausgleich` sagt jetzt „Summe“, nicht „jede“ im Kopf.
* **PKG:** Abs 2 („höchstens 1,0 vH“, „300 Euro … nicht übersteigen“), Abs 3 (0,5 vH, 100 Euro, jährlich), Abs 4a (0,55 vH) sind
  richtig umgesetzt; `min (ub / 100) h`, `min (d / 200) h` und `v * 55 / 10000` runden zugunsten der Grenze ab (Lesart im Kopf).
  `kostenbeitrag_ub_monoton_hoechstbetrag` behauptet nichts mehr über die Valorisierung. Die Beispielzahlen (45 000,00 Euro → 300,00;
  12 345,67 → 123,45; 10 000,00 und 5 000,00 → 50,00; 30 000,00 und 15 000,00 → 100,00; 137 500 Cent) stimmen.
* `site/module.md`: alle neu genannten Namen existieren in den genannten Modulen.


## Erledigung

Die Gegenprüfung wurde von einem anderen Modell als dem der Autoren geschrieben (die GPT-Wege waren nicht erreichbar).

* **Klasse 2 (`deckel_mit_sommerpause`):** Der Docstring behauptete, `ende_monate_nie_in_der_pause` sei dort nicht anwendbar; der Satz hat
  diese Voraussetzung nicht. Docstring berichtigt: der Satz bleibt anwendbar und nennt die erreichte Zählgrenze als Ausnahme. Behoben.
* **Klasse 3 (`istFeiertagImLand_bestimmt`, Wien/Salzburg/Tirol):** Die Prosa sagt jetzt, dass es Aussagen über das Modell sind, dass
  Karfreitagsregelung und Ersatztag nicht modelliert sind (`some false`) und dass „nie `none`“ nichts über das Recht aussagt. Behoben.
* **Klasse 4, Rechtsprechungsvermerk bei `ruhepause_ohne_teilung_gdw`:** auf den Dateikopf verwiesen (keine Entscheidung gefunden). Behoben.
* **Klasse 4, übrige Punkte** (Kopfsatz „der erste Tag“ zu § 26 Abs 7, Wortlaut „einen Tag früher“, doppelter Absatz zur Rechtsprechung, Frage zur
  Ruhepause und § 162 Satz 3, Beweis von `sonstige_nie_abs7_2027_bis_2056` für alle Jahre, Satz im PKG-Abschnittskopf, Frage zum Volksbegehren
  mit Hemmung): Prosa, kein Fehler im Beweis; als Verbesserungen für eine spätere Berührung der Dateien vermerkt, die Aussagen der Sätze
  bleiben unberührt.

Keine Rechtsauskunft. Siehe README.
