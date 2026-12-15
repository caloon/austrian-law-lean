# Semantische Prüfung: Vier Landes-Grundverkehrsgesetze und drei Landes-Wohnbauförderungsgesetze

Geprüft wurden die sieben neuen Landesgesetz-Module (`OoeGVG/Genehmigung.lean`, `BglGVG/Genehmigung.lean`, `NoeGVG/Genehmigung.lean`, `KGVG/Genehmigung.lean`, `StmkWFG/Foerderungswerber.lean`, `OoeWBFG/Foerderungswerber.lean`, `BgldWFG/Grundsaetze.lean`), die beiden Fragen-Dateien (`Fragen/Grundverkehr4.lean`, `Fragen/WohnbaufoerderungLaender.lean`) sowie die zugehörigen Einträge in `site/befunde.md`, `site/module.md` und `stand.json` gegen die zitierten RIS-Normtexte (Prüfachse 1: Rechtstext ↔ Lean-Modell; Prüfachse 2: Prosa/Befunde/Fragen ↔ Lean-Satz).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle modellierten Flächengrenzen (`≤ 1000`, `> 50000`, `≤ 3000`, `≤ 1000`, `≤ 20000`, `≤ 500`), Wohnungsanzahl- (`3 ≤ n`), Darlehens- (`bestehend + 1 ≤ 2`) und Eigenmittelgrenzen (`gesamtbaukostenCent ≤ 10 * eigenmittelCent`, exakt ohne Division/Rundung) sowie die Monotonieaussage (`eigenmittel_monoton`) stimmen in der Richtung mit den zitierten Normtexten und Docstrings überein.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `ergebnis` (Z. 173–188): Subsidiarität von § 6 Abs 2 Satz 2 NÖ GVG 2007 fehlt
* **Behauptung / Normtext:** § 6 Abs 2 Satz 1 und 2 NÖ GVG 2007 (`LNO40041030`, vgl. auch § 1 Z 1 „primär“ vs. Z 2 „sekundär“) ordnet an, dass die Genehmigung zu erteilen ist, wenn das Rechtsgeschäft dem Interesse am leistungsfähigen Bauernstand nicht widerspricht. **„Soweit ein solches Interesse im Einzelfall nicht besteht“**, ist die Genehmigung auch dann zu erteilen, wenn es dem Interesse am wirtschaftlich gesunden land- und forstwirtschaftlichen Grundbesitz nicht widerspricht.
* **Tatsächliche Aussage im Lean-Code:** `ergebnis` verknüpft `w.bauernstandNichtWidersprochen` und `w.grundbesitzNichtWidersprochen` in Z. 179–181 mit einem bloßen `Wertung.oder`. Dadurch genügt `grundbesitzNichtWidersprochen := .ja` auch dann für `.genehmigen`, wenn das primäre Interesse am leistungsfähigen Bauernstand besteht und verletzt ist (`bauernstandNichtWidersprochen := .nein`).
* **Gegenbeispiel:** Bei einem genehmigungspflichtigen Eigentumserwerb (5.000 m² Acker) mit `w := { bauernstandNichtWidersprochen := .nein, grundbesitzNichtWidersprochen := .ja, keinLandwirtMitInteressent := .nein, baeuerlicheBetriebeUeberwiegen := .nein, bewirtschaftungUnsicher := .nein, preisUeberhoeht := .nein }` ergibt `ergebnis r w = .genehmigen`, obwohl Satz 2 nach dem Gesetzeswortlaut nur greift, soweit das Interesse nach Satz 1 im Einzelfall nicht besteht.

### 2.2 `AustrianLawLean/BglGVG/Genehmigung.lean` — Beispiele unter `## Satz 3: Grenzen` (Z. 229–240): Falsches Grenzbeispiel (`0` statt `50000`) und Umrechnungsfehler (`5,01 ha` statt `5,0001 ha`)
* **Behauptung im Docstring (Z. 229):** „Bestandnahme: genau fünf ha überschreiten die Grenze nicht (kein Erwerb nach Z 4), 5,01 ha schon.“
* **Tatsächliche Aussage im Lean-Code:** Das erste Beispiel unmittelbar darunter (Z. 230–234) setzt `ueberlassungM2 := 0` statt `50000` und prüft damit nicht die 5-ha-Grenze, sondern 0 m². Das zweite Beispiel (Z. 236–240) setzt `ueberlassungM2 := 50001`; das sind **5,0001 ha** (5 ha + 1 m²), nicht **5,01 ha** (50.100 m²). (Derselbe Abschnitt `## Satz 3` erscheint am Dateiende in Z. 284–296 ein zweites Mal, dort mit `50000` und `50001`.)

### 2.3 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Nicht modelliert` (Z. 86–87): Nicht existierende Absätze (`§ 6 Abs 3 und 4`) und falsche Beschreibung von § 2 und § 3
* **Behauptung im Dateikopf:** Z. 86 nennt `§ 6 Abs 3 und 4` als nicht modelliert; Z. 87 nennt `§ 2 (Begriffe, Hauptwohnsitz, ausländische Personen), § 3 (Begriff des land- und forstwirtschaftlichen Grundstücks)`.
* **Tatsächliche Rechtslage (RIS):** § 6 NÖ GVG 2007 (`LNO40041030`) hat nur **Abs 1 und Abs 2** (Abs 3 und Abs 4 existieren nicht). § 2 (`LNO40012332`) regelt den **Geltungsbereich** (nicht „Begriffe“), § 3 (`LNO40041027`) enthält die **Begriffsbestimmungen** (darunter ausländische Personen in Z 6), und der Begriff „Hauptwohnsitz“ kommt weder in § 2 noch in § 3 vor.

### 2.4 `site/befunde.md` — Eintrag „Wohnbauförderung in drei Ländern“ (Z. 336): Falsche Verallgemeinerung der steirischen Eigentumsausnahme
* **Behauptung in `site/befunde.md` (Z. 336):** „In der Steiermark sind Eigentum oder eine nahestehende Person Voraussetzung, und für Eigenheime natürlicher Personen zusätzlich Staatsbürgerschaft (oder Gleichstellung), Begünstigung und eigene Wohnversorgung (§ 7 Abs 2 und 3).“
* **Tatsächliche Rechtslage und Lean-Code:** Nach § 7 Abs 2 Satz 1 Stmk. WFG 1993 (`LST40020308`) ist Eigentum **oder Baurecht** Voraussetzung. Die Ausnahme über eine nahestehende Person (§ 7 Abs 2 Satz 2) gilt **nicht allgemein** für alle Förderungswerber und Vorhaben, sondern **ausschließlich** für natürliche Personen bei Eigenheimen (und steht dort zudem im Ermessen, „kann“ → `.offen`). Die Formulierung in `site/befunde.md` widerspricht damit direkt dem im Modul bewiesenen Satz `StmkWFG.Foerderungswerber.keine_ausnahme_ausser_eigenheim`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / übersehene Ausnahmen

### 3.1 `AustrianLawLean/Fragen/Grundverkehr4.lean` — `frage_noe_ueberhoehter_preis` (Z. 80–92): Umstrittene zweite Lesart als eindeutiges „Nein“ dargestellt
* **Behauptung in Frage und Antwort (Z. 81–85):** Ein Gewerbebetrieb in Niederösterreich kauft 5.000 m² Acker für eine Halle (§ 6 Abs 1 Z 2) und zahlt einen überhöhten Preis (§ 6 Abs 2 Z 4). Die Antwort lautet apodiktisch: „Nein, nach § 6 Abs 2 Z 4 NÖ GVG 2007 ist die Genehmigung nicht zu erteilen […] (Annahme: der Preis ist als Versagungsgrund eingegeben).“
* **Tatsächliche Lage im Modell (`NoeGVG/Genehmigung.lean`, Z. 70–73):** Das zugrunde liegende Modul deklariert genau diese Konstellation ausdrücklich als unbelegte **„Zweite Lesart“**, wonach die Versagungsgründe des § 6 Abs 2 Z 1–4 auch auf Erteilungen nach § 6 Abs 1 durchschlagen („der Wortlaut sagt nicht ausdrücklich, dass sie dort durchschlagen. Das ändert das Ergebnis, etwa bei einem Gewerbebetrieb mit überhöhtem Preis“). Die Antwort in `Fragen/Grundverkehr4.lean` verschweigt diese Lesart und präsentiert das Ergebnis als zwingende Folge des Gesetzestextes.

### 3.2 `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` — `ergebnis` / `ueberlassungOk` (Z. 126–136): Nicht modellierte gesetzliche Ausnahmen (§ 7 Abs 1b und 1c) führen zu `.nein` statt `.offen`
* **Behauptung / Normtext:** § 7 Abs 1b und Abs 1c Oö. WFG 1993 (`LOO40022900`) erlauben ausdrücklich **„Abweichend von Abs. 1 Z 2“** die Überlassung geförderter Wohnungen oder Wohnhäuser an Träger von Einrichtungen nach dem Oö. Chancengleichheitsgesetz (Abs 1b) bzw. dem Oö. Sozialhilfegesetz 1998 (Abs 1c).
* **Tatsächliche Aussage im Lean-Code:** Für Gemeinden, gemeinnützige Bauvereinigungen und private Bauträger liefert `ergebnis` bei `vorhaben := .wohnungen` oder `.wohnhaeuser` und `ueberlassungAnFoerderbare := false` ein hartes `.nein` (Z. 136). Obwohl Abs 1b und 1c in `## Nicht modelliert` (Z. 53) erwähnt sind, widerspricht ein hartes `.nein` für nicht modellierte gesetzliche Ausnahmen dem Prinzip ehrlicher Ergebnistypen (ein nicht geprüfter Ausnahmefall darf nicht als `nein` ausgegeben werden).
* **Gegenbeispiel:** Eine gemeinnützige Bauvereinigung errichtet Wohnungen (`vorhaben := .wohnungen`) zur Überlassung an einen Träger nach dem Oö. ChG gemäß § 7 Abs 1b (`ueberlassungAnFoerderbare := false`) → `ergebnis` liefert `.nein`, obwohl § 7 Abs 1b dies zulässt.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Befunde` (Z. 59–61): Off-by-one im Befundtext („von 3.000 m² bis 2 ha“)
* **Behauptung:** „Dieselbe Fläche von 3.000 m² bis 2 ha ist also als Überlassung zur Nutzung genehmigungsfrei, als Eigentumsübertragung dagegen nicht (Z 7 gilt nur bei Eigentum).“
* **Tatsächlicher Code:** Bei **genau 3.000 m²** (ohne Weinbauflur) ist auch die Eigentumsübertragung genehmigungsfrei (`3000 ≤ 3000`, wie Z. 62 und `eigentum_grenze_3000` selbst beweisen). Der Unterschied besteht erst **über 3.000 m²** (ab 3.001 m²) bis 2 ha (20.000 m²).

### 4.2 `AustrianLawLean/NoeGVG/Genehmigung.lean` — Lesart-Hinweis (Z. 72–73): Nicht existierender Beispielname `versagen` und abweichendes Beispiel
* **Behauptung:** „Das ändert das Ergebnis, etwa bei einem Gewerbebetrieb mit überhöhtem Preis (Beispiel `versagen`).“
* **Tatsächlicher Code:** In `NoeGVG/Genehmigung.lean` existiert keine Deklaration namens `versagen`. Das einzige anonyme `.versagen`-Beispiel (Z. 268–273) verwendet zudem `wohnbauOderOeffentlich := .ja` (§ 6 Abs 1 Z 1) und nicht `gewerblich := .ja` (§ 6 Abs 1 Z 2).

### 4.3 `AustrianLawLean/BglGVG/Genehmigung.lean` — `## Befunde` (Z. 60–61): Falscher Funktionsname im Verweis und duplizierter Abschnitt
* **Behauptung:** „Die Grenze von fünf ha ist beidseitig gesichert (`ergebnis`-Beispiele)“.
* **Tatsächlicher Code:** Die Grenzbeispiele (Z. 230–240 und dupliziert in Z. 286–296) rufen `genehmigungspflichtFestgestellt` auf, nicht `ergebnis`.

### 4.4 `AustrianLawLean/Fragen/Grundverkehr4.lean` — `frage_ooe_freizeit_ortslage` (Z. 31–40): Unpräziser Fachbegriff „laut Verordnung“ in der Frage
* **Behauptung in der Frage (Z. 33):** „die Ortslage hat laut Verordnung die Voraussetzungen des § 6 Abs 1 Z 2 und 3 nicht.“
* **Tatsächliche Rechtslage:** § 7 Abs 3 Oö. GVG 1994 (`LOO40003919`) meint keine Festlegung in der Vorbehaltsverordnung (diese umfasst nach § 6 Abs 1 mindestens ein Gemeindegebiet), sondern eine Einzelfallbeurteilung für den unmittelbaren örtlichen Bereich des Erwerbsgegenstands (wie die Antwort in Z. 34 selbst klarstellt).

### 4.5 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — Dateikopf (Z. 7): Falsche Geltungsangabe „geltend ab der Abfrage“
* **Behauptung (Z. 7):** `§ 7 in der Fassung mit LGBl. Nr. 106/2016 (Dokumentnummer LST40020308, geltend ab der Abfrage).`
* **Tatsächliche Rechtslage (RIS):** Laut `LST40020308` gilt diese Fassung seit dem **1. September 2016** (`01.09.2016`), nicht erst ab dem Abfragetag (14. Dezember 2026).

### 4.6 `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `ergebnis_nahestehend_offen` (Z. 254–261): Unnötige, im Docstring nicht genannte Zusatzhypothese
* **Behauptung im Docstring (Z. 254–255):** „Eine natürliche Person, Eigenheim, ohne eigenes Eigentum, aber mit nahestehendem Eigentümer, mit Staatsbürgerschaft, Begünstigung und Wohnversorgung ergibt `offen` (Ermessen), nie `ja` und nie `nein`.“
* **Tatsächlicher Code (Z. 257):** Der Satz fordert zusätzlich `(h3 : f.wohnungenImBauvorhaben = 1)`, obwohl `inAbs1 .natuerlichePerson .eigenheim _` das Feld `wohnungenImBauvorhaben` ignoriert und der Satz ohne `h3` für jedes `wohnungenImBauvorhaben : Nat` gilt.

### 4.7 `AustrianLawLean/BgldWFG/Grundsaetze.lean` — Dateikopf (Z. 21) und `## Nicht modelliert` (Z. 44–52): § 4 Abs 1 Z 9 nicht aufgeführt
* **Behauptung (Z. 21):** „Nicht zitiert: § 4 Abs 1 Z 2 bis 4 und 7 bis 8“.
* **Tatsächliche Rechtslage (RIS):** § 4 Abs 1 Bgld. WFG 2018 (`LBG40020306`) enthält auch **Z 9** (Erfüllungsgarantie für Bauträgerinnen und Bauträger zugunsten des Landes). Z 9 fehlt sowohl in Z. 21 als auch in `## Nicht modelliert` (Z. 44–52).

---

Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 2, Klasse 4: 7

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 NÖ § 6 Abs 2 Satz 2 | Richtig: Satz 2 trägt nur, wenn das Interesse nach Satz 1 im Einzelfall nicht besteht. Neues Feld `bauernstandInteresseBesteht` (Wertung); `ergebnis` verknüpft Satz 2 mit `nicht bauernstandInteresseBesteht`. |
| 2.2 Bgld Grenzbeispiel | Richtig: erstes Beispiel auf 50.000 m² gesetzt, Docstring auf 50.001 m² korrigiert, das doppelte Schlussstück entfernt. |
| 2.3 NÖ „Nicht modelliert“ | Richtig: § 6 hat nur Abs 1 und 2; § 2 ist Geltungsbereich, § 3 Begriffsbestimmungen. Text korrigiert. |
| 2.4 Befund Stmk | Richtig: Eigentum oder Baurecht; die nahestehende Person nur bei Eigenheimen natürlicher Personen und im Ermessen. Befund korrigiert. |
| 3.1 Frage NÖ überhöhter Preis | Zuerst trug die Antwort den Zusatz „Lesart“. Bei der Schlussprüfung weiter geändert: Das Modell folgt jetzt der Lesart, nach der § 6 Abs 1 die Genehmigung allein trägt und die Versagungsgründe des Abs 2 Z 1 bis 4 nur das Interesse nach Abs 2 Satz 1 und 2 konkretisieren (Abs 1 Z 1 und 2 haben eigene Schranken; Abs 2 Z 1 schlösse sonst fast jeden Erwerb zum Wohnbau aus; auch die blinde Nachrechnung las den Text so). Neue Sätze `abs1_traegt` und `versagen_ohne_abs1` statt `versagen_geht_vor`; die Frage antwortet mit Ja und nennt die Lesart. Ohne jeden Erteilungsgrund ist das Ergebnis jetzt `versagen` statt `offen` (ebenfalls als Lesart markiert). |
| 3.2 Oö. WBFG Abs 1b, 1c | Neues Pflichtfeld `ueberlassungAbweichend1bc` (Tatsache); `ueberlassungOk` lässt die Überlassung nach Abs 1b und 1c zu. |
| 4.1 bis 4.2 | Befundtext (über 3.000 m²) und Beispielverweis korrigiert. |
| 4.3 Frage Oö. „laut Verordnung“ | Bewusst nicht geändert: Die Antwort nennt die Annahme (Einzelfallbeurteilung als Eingabe) ausdrücklich. |
| 4.4 Stmk Fassungsdatum | Auf „seit 1. September 2016“ geändert. |
| 4.5 Stmk Zusatzhypothese | Hypothese `wohnungenImBauvorhaben = 1` entfernt. |
| 4.6 Bgld § 4 Abs 1 Z 9 | In „Nicht zitiert“ und „Nicht modelliert“ ergänzt. |
