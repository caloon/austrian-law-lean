Reviewer: Claude-Subagent (Gemini nicht verfügbar, Kontingent erschöpft)

# Review: Verbrauchsteuern und Tarife, Allaussagen (KfzStG, NoVAG, PakStG, BierStG)

Datum: 16. 12. 2026. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand und Methode

Geprüft wurden die vier neuen Module und drei Fragen-Dateien, jeweils gegen die Wortlaute im Kopf der Basismodule:

* `AustrianLawLean/KfzStG/SteuersatzAllaussagen.lean` (§ 5 KfzStG), Basis `KfzStG/Steuersatz.lean` und `VersStG/Motorbezogen.lean`
* `AustrianLawLean/NoVAG/TarifAllaussagen.lean` (§§ 2, 6 NoVAG), Basis `NoVAG/Tarif.lean`
* `AustrianLawLean/PakStG/SteuerAllaussagen.lean` (§§ 2, 3, 17 PakStG), Basis `PakStG/Steuer.lean` (dort nur ein neues Beispiel, keine Definition geändert)
* `AustrianLawLean/BierStG/SteuerAllaussagen.lean` (§ 3 BierStG 2022), Basis `BierStG/Steuer.lean`
* `AustrianLawLean/Fragen/KfzsteuernAllaussagen.lean`, `Fragen/Paketsteuer.lean`, `Fragen/Biersteuer.lean`

Es wurde nichts gebaut, kein RIS-Zugriff. Alle Schwellen, Zahlenbeispiele und Fragenantworten wurden von Hand gegen den Wortlaut im Kopf der Basismodule nachgerechnet (Richtungstest, Randwerte beidseitig, Rundung). Die Äquivalenzen der `↔`-Sätze (Stufengrenzen, Kehrwerte der kaufmännischen Rundung, Staffel, Altwerte-Monatsarithmetik, Deckelstellen 135/127 kW, Vergleich der beiden Kraftrad-Fassungen) wurden auf Papier nachvollzogen und stimmen. Die Beweise selbst sind nicht Gegenstand (der Kernel-Check liegt beim Gate).

Kein Fund der Klassen 1 oder 2: Keine verdrehte Ungleichung, keine falsche Rundungsrichtung, kein Gesetzestext falsch wiedergegeben, kein Zahlenbeispiel und keine Fragenantwort widerspricht dem Wortlaut. Kein Widerspruch zu den Basismodulen (Klasse „Widerspruch zu Basis“ leer).

## Klasse 1: verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

## Klasse 2: direkte sachliche Widersprüche

Keine.

## Klasse 3: überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 NoVAG: Kopf-Aufzählung lässt die Hypothese `0 < Steuer` des Malus-Satzes weg

* Datei/Deklaration: `NoVAG/TarifAllaussagen.lean`, Modulkopf Zeile 24 bis 26 (Aufzählung „Pkw-Steuer“) zu `steuerPkw_malus_je_gramm` (Zeile 163).
* Behauptung im Kopf: „jedes weitere g/km über der Malusgrenze kostet mindestens den Malusbetrag“, ohne Einschränkung.
* Satz: gilt nur unter `hpos : 0 < steuerPkw j c b` (bei der Ausgangsmenge `c`). Der Docstring des Satzes und der Befund (Zeile 50: „sobald überhaupt Steuer anfällt“) nennen die Voraussetzung, der Kopf nicht.
* Gegenbeispiel im Modell (2026, `c = 155`, Bemessungsgrundlage 269 230 Cent): `steuerPkw 2026 155 269230 = 0` (Satz 13 %, 34 999 − 35 000 klemmt auf 0), aber `steuerPkw 2026 156 269230 = 7 999 < 8 000`. Der Sprung beim ersten Gramm über der Grenze ist also kleiner als der Malusbetrag, wenn die Steuer davor null war.
* Der Befund „sobald überhaupt Steuer anfällt“ ist zudem mehrdeutig (gemeint: schon vor dem zusätzlichen Gramm; gelesen werden kann: danach). Vorschlag: im Kopf und im Befund „wenn schon bei `c` Steuer anfällt“ schreiben und das Gegenbeispiel als Beispielsatz ergänzen.

### 3.2 PakStG: „Erklärungszeitraum (§ 3 Abs 2 Satz 2)“ verkauft eine Definitionsfolge als Satzaussage

* Datei/Deklaration: `PakStG/SteuerAllaussagen.lean`, Modulkopf Zeile 16 bis 17, `steuer_append` (Zeile 112), `steuer_null_bestellung`.
* Behauptung: Unter der Überschrift „Erklärungszeitraum (§ 3 Abs 2 Satz 2)“ steht die Additivität der Steuer über Bestellungen.
* Satz: beweist Additivität bei gleicher Berechnung `b`. Das folgt aus der Definition (`steuer b` ist Summe bzw. Längenzählung). Die Aussage von Satz 2 („Diese Entscheidung gilt für alle Bestellungen innerhalb eines Erklärungszeitraumes“) steckt nur in der Signatur (ein einziges `b` je Aufruf); ein Wechsel der Berechnung innerhalb des Zeitraums ist im Modell nicht darstellbar, und eine Bestellung, die über zwei Zeiträume reicht, ist nicht modelliert. Der Satz sagt darüber nichts.
* Vorschlag: als Folge der Definition ausweisen („ausgewiesen“) und die Überschrift auf „Zerlegbarkeit über Bestelllisten“ ändern; die Bindung an Satz 2 nur als Modellierungsentscheidung („`b` ist je Zeitraum eine Eingabe“) benennen.

## Klasse 4: kleinere Unschärfen

### 4.1 BierStG: Folgen aus Definitionen nicht durchgehend als „ausgewiesen“ gekennzeichnet

* Datei: `BierStG/SteuerAllaussagen.lean`. Gekennzeichnet sind `staffel_gdw`, `erstattung_formel`, `nachkommastelle_ohne_wirkung`, `gesamtjahreserzeugung_monoton`. Nicht gekennzeichnet, obwohl sie aus Definition plus `erstattung_formel` bzw. `staffel_monoton` folgen: `erstattung_gdw`, `erstattung_hoechstens_40_vh`, `grosse_brauerei_keine_erstattung`, `lizenz_ab_haelfte_keine_kleine_brauerei`, `verbunden_nie_besser`. AGENTS.md verlangt, dass solche Sätze im Docstring ausgewiesen sind.
* `erstattung_gdw`: Der Befund (Zeile 40 „Wann es eine Erstattung gibt“) beschreibt das Modell als Rechtsaussage; Antrag, Fristen (Abs 7, 8) und Steuerlager sind nicht modelliert. Vorschlag „im Modell“ in die Überschrift. Außerdem fehlen in diesem Modul Beispiele für die Nein-Seiten `u = false`, `l = true`, `liter = 0`, `grad = 0` (die Basis zeigt nur `satzProzent`, nicht `erstattungHc`).
* `verbunden_nie_besser`: Die Überschrift „Verbundene Brauereien nie besser gestellt als allein“ vergleicht mit der hypothetisch unabhängigen Einzelbrauerei (steht im Text), nicht mit dem Ist-Stand ohne Abs 6 (dort 100 vH, Abs 6 stellt sie also besser). Vorschlag: „… als wären sie je unabhängig“.

### 4.2 BierStG: Rundungs-Aussage über Abrunden/Aufrunden ohne Beleg

* `BierStG/SteuerAllaussagen.lean`, Befund „Rundung“ (Zeile 45 bis 46): „Bei Abrunden oder Aufrunden gilt das nicht (nicht modelliert)“. Im Satz steht nur die kaufmännische Rundung. Die Aussage stimmt (Gegenrechnung: 1 l, 1 Grad, 70 vH: Erstattung 60 hc abgerundet 0 Cent, aber 2 − ⌊1,4⌋ = 1 Cent), ist aber nirgends als Beispiel festgehalten. Vorschlag: zwei `decide`-Beispiele neben `rundung_gegenprobe`.
* `rundung_gegenprobe` rechnet mit 200 und 150 hc (Satz 75 vH) in reiner `inCent`-Arithmetik; das passt zum Text („kein Satz des Gesetzes“). Kein Fehler.

### 4.3 KfzStG: Doppelung und Randfälle

* `KfzStG/SteuersatzAllaussagen.lean`, `pkw_wltp_jahr_monoton` und `pkw_hybrid_jahr_nicht_monoton`: dieselben Aussagen stehen bereits in `VersStG.Motorbezogen` (`verbrenner_spaeter_nie_billiger`, `hybrid_spaeter_billiger`) und übertragen sich über `pkw_wltp_wie_versst`. Der Hybrid-Docstring sagt „Folge der Reihe … kein eigener Befund zum Gesetz“, der WLTP-Docstring verweist nicht auf die Doppelung. Vorschlag: im Docstring die Herkunft nennen (Wiederholung für das KfzStG, kein neuer Befund).
* `krad_elektro_vergleich_gdw`: Das „genau dann“ hat in diesem Modul auf der Nein-Seite ein Beispiel (10 kW/400 kg), auf der Ja-Seite eines über den Gewichtszweig (60 kW/300 kg), aber keines, in dem nur der Zweig `80 ≤ kW'` trägt (etwa 100 kW, 1 000 kg: alt 475 000, neu 400 000, `2 · 775 > 5 · 95`). Vorschlag: dieses Beispiel ergänzen, damit jeder Zweig der Disjunktion einzeln belegt ist.
* `schwer_anhaenger_nie_teurer` gilt „für jedes Gewicht“ (Kopf Zeile 27). Z 4 gilt nur über 3,5 t; der Satz ist über der Modelldefinition bewiesen und für kleine Gewichte ohne Gesetzesbezug. Vorschlag: im Kopf „für jedes Gewicht der Modelldefinition (Z 4 gilt über 3,5 t)“.

### 4.4 NoVAG: Lesart im Kopf nicht bei den Schwellen genannt

* `NoVAG/TarifAllaussagen.lean`, Kopf Zeile 27 bis 30 („Krafträder … null genau bis `Abzugsbetrag + 1`, 30 % genau ab `Abzugsbetrag + 118`“, „Hubraum 124/1 575 ccm“): Diese Schwellen gelten nur in der kaufmännischen Lesart („halbe Prozent aufwärts“, Rundung nicht im Wortlaut). Der Befund (Zeile 45) sagt es richtig, der Kopf nicht; ein Leser der Aufzählung allein sieht keine Lesart. Vorschlag: „(kaufmännische Lesart, siehe Befunde)“ im Kopf.

### 4.5 PakStG: Frage zur Plattform ohne die Qualifikation des Umsatzes

* `Fragen/Paketsteuer.lean`, `frage_plattform_schwelle`: Die Frage nennt „eigene Pakete“ und „Pakete anderer Händler“, die Schwelle zählt aber nur Versandhandelsumsätze mit Paketen im Inland im Vorjahr (§ 2 Abs 4 Satz 1). Vorschlag: in der Frage „Versandhandelsumsätze mit Paketen im Inland“ nennen oder die Annahme im Antworttext ausdrücklich ergänzen.
* `PakStG/SteuerAllaussagen.lean`: die Hilfssätze `anzahl_cons`, `summe_zerlegt`, `zusatz_eq_null_gdw` haben keinen Docstring (rein technisch, kein Fund gegen den Inhalt).

## Was geprüft und in Ordnung ist (Auswahl, kein Fund)

* KfzStG: Deckelstellen 135 kW (lit c, Abzug 24) und 127 kW (lit a, Abzug 16) stimmen (793 320 gegen 800 000); `uebrige_elektro_nie_billiger_als_neu`, `wohnmobil_alt_nie_billiger` in der richtigen Richtung; Hybrid-Sprung 2026/2028 rechnet (67 gegen 78 bzw. 57 gegen 68 Einheiten); Beträge 84 000/250 000/275 000/90 000/25 000 stimmen.
* NoVAG: Null-Grenze (`Abzug + 2`), Dach (`5 · Höchstsatz − 2`, 2026: 489 g/km), 31-%-Schranke und die Aussage „2056 erreicht, 2058 ohne Abschneiden 32 %“, 13 % im Jahr 2026, Kraftrad `+ 1`/`+ 118`, Hubraum 124/125 und 1 574/1 575, Altwerte-Grenzen (Dezember, April), Abzugsbetrag 2024 bis 2056 und Zweijahresschritt (inklusive `k ≤ 25`), Schwellenbeispiel 35 000,99/35 001,00 Euro.
* PakStG: Schwelle genau bei 10 000 000 000 Cent, `versandhaendler_kipp`, `anwendbar` ab 202610 (Zahlung, nicht Zustellung), Ersparnisformel `2 · Zusatzpakete`; Fragenantworten stimmen mit § 3 Abs 2 und § 17.
* BierStG: Staffelgrenzen 1 250 000/2 500 000/3 750 000/5 000 000 l (weniger als / höchstens richtig), Erstattung 40/30/20/10 vH, 179 999,856 und 210 000 Euro, `erstattung_rundung_gleich` (Reste 0, 20, 40, 60, 80 hc, nie 50 hc; Gegenprobe stimmt), Lizenzhälfte „weniger als die Hälfte“; Fragenantworten stimmen mit Abs 3, 5, 7.
* Lesarten (Rundung, Mindestwerte als Untergrenze des verringerten Wertes, Seite des Unterstützers, Abschneiden bei null nach 2057/2058, „Bestellung = Listeneintrag“) sind im Kopf oder Befund als Lesart bzw. Modellgrenze gekennzeichnet; die Verweise der Modultabellen (`…_gdw`, `…_monoton`) führen auf vorhandene Deklarationen.

## Ergebnis

| Klasse | Anzahl |
|---|---|
| 1 (verdrehte Ungleichung/Rundung) | 0 |
| 2 (sachlicher Widerspruch) | 0 |
| 3 (überzogen/nicht mitbewiesen) | 2 (3.1 NoVAG Malus-Hypothese im Kopf, mit Gegenbeispiel; 3.2 PakStG Erklärungszeitraum) |
| 4 (Unschärfen) | 5 Gruppen (4.1 bis 4.5; vor allem fehlende „ausgewiesen“-Kennzeichnung und je ein fehlendes Beispiel) |

Wichtigste Funde: 3.1 (Gegenbeispiel `steuerPkw 2026 155 269230 = 0`, `… 156 … = 7 999 < 8 000` zur Kopfaussage „jedes weitere g/km kostet mindestens den Malusbetrag“) und 3.2 (Additivität unter dem Etikett von § 3 Abs 2 Satz 2). Kein Fund ändert ein Ergebnis oder eine Fragenantwort; die Korrekturen betreffen Wortlaut von Kopf und Befunden sowie ergänzende Beispiele.

Keine Rechtsauskunft. Siehe README.

## Erledigung

* 3.1 (NoVAG, fehlende Hypothese `0 < Steuer` in Kopf und Prosa): behoben, Kopf und Befundtext nennen die Hypothese und das Gegenbeispiel.
* 3.2 (PakStG, Additivität als „Erklärungszeitraum“ verkauft): behoben, Überschrift und Prosa nennen sie eine Folgerung aus der Definition mit Bezug auf § 3 Abs 2 Satz 2.
* 3.1 zusätzlich: das Gegenbeispiel steht als Satz `steuerPkw_malus_ohne_steuer_gegenbeispiel` im Modul, der Befund verweist darauf.
* 4.1: Befund-Überschriften „Wann es im Modell eine Erstattung gibt (ohne Antrag und Fristen des Abs 7)“ und „… als wären sie je unabhängig“; Beispiele für alle Nein-Seiten von `erstattung_gdw` ergänzt. Die übrigen Sätze bleiben ohne Kennzeichnung „ausgewiesen“: Sie gelten für alle Eingaben und verbinden mehrere Definitionen.
* 4.2: Gegenprobe für das Abrunden als Satz `rundung_abrunden_gegenprobe`; der Befund nennt nur noch das Abrunden (das Aufrunden ist nicht gerechnet).
* 4.3: Beispiel für den Zweig `80 ≤ kW'` (100 kW, 1 000 kg) ergänzt; der Docstring von `pkw_wltp_jahr_monoton` nennt die Herkunft aus `VersStG.Motorbezogen`; der Kopf sagt zu `schwer_anhaenger_nie_teurer`, dass Z 4 erst über 3,5 t gilt.
* 4.4: Kopf nennt bei den Kraftrad- und Hubraumschwellen die kaufmännische Lesart.
* 4.5: Die Plattform-Frage spricht von Versandhandelsumsätzen mit Paketen im Inland; die Hilfssätze haben Docstrings.
* Außerdem hat jede Allaussage der vier Module (außer den technischen Hilfssätzen zur Listenzählung in `PakStG.SteuerAllaussagen`) jetzt ein Beispiel, das sie auf konkrete Werte anwendet (Abschnitte „Anwendungsbeispiele der Allaussagen“).
