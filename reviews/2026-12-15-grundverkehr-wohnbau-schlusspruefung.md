# Semantische Prüfung: Landes-Grundverkehrsgesetze (vier Länder) und Wohnbauförderung (drei Länder)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die RIS-Normtexte (`LNO40041030`, `LNO40012332`, `LKT40007466`, `LKT40004061`, `LOO40018975`, `LBG40008787`, `LST40020308`, `LBG40020306`, `LOO40022900`).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/OoeWBFG/Foerderungswerber.lean` — `ueberlassungOk` und `ergebnis` (Zeilen 129–134, 141–146)

- **Datei:** `AustrianLawLean/OoeWBFG/Foerderungswerber.lean`, Zeilen 129–134 und 141–146
- **Deklaration:** `ueberlassungOk`, `ergebnis`
- **Normtext:** § 7 Abs 1b und 1c Oö. WFG 1993 (`LOO40022900`):
  „Abweichend von Abs. 1 Z 2 kann die Überlassung von **geförderten Wohnungen oder Wohnhäusern** auch an Träger einer Einrichtung im Sinn des Oö. Chancengleichheitsgesetzes (Oö. ChG) … erfolgen.“ (Abs 1c wortgleich für das Oö. Sozialhilfegesetz 1998: „von **geförderten Wohnungen oder Wohnhäusern**“).
  Eigenheime und Reihenhäuser sind von den Ausnahmen der Abs 1b und 1c nicht erfasst (anders als in Abs 1 Z 2, der „Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser“ aufzählt).
- **Was der Code / Docstring tut:** Der Docstring von `ueberlassungOk` (Zeilen 129–130) behauptet, dass „Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser“ entweder an förderbare Personen oder abweichend nach Abs 1b oder 1c an einen Träger überlassen werden dürfen. Entsprechend prüft `ueberlassungOk` im Zweig `_ => f.ueberlassungAnFoerderbare || f.ueberlassungAbweichend1bc` nicht, ob `f.vorhaben` tatsächlich `.wohnungen` oder `.wohnhaeuser` ist, und lässt `ueberlassungAbweichend1bc` auch für `.eigenheime` und `.reihenhaeuser` gelten. Zwar nennt `## Nicht modelliert` (Zeile 54), dass die Voraussetzungen der Abs 1b und 1c „im Einzelnen“ nicht geprüft werden, doch ist `vorhaben` bereits Teil des Modells und der Docstring von `ueberlassungOk` stellt den Anwendungsbereich der Abs 1b und 1c sachlich unzutreffend dar.
- **Gegenbeispiel:** Für `f := { werber := .gemeinde, vorhaben := .eigenheime, foerderbar := false, ueberlassungAnFoerderbare := false, ueberlassungAbweichend1bc := true, erwerbsart := .miete, verwandterInGeraderLinie := false }` (ebenso mit `vorhaben := .reihenhaeuser`) liefert `ueberlassungOk f = true` und `ergebnis f = .offen`, obwohl § 7 Abs 1b und 1c für Eigenheime und Reihenhäuser nicht greifen (nach der Lesart des Modells zu Abs 1 Z 2 wäre `.nein` auszugeben).
- **Klasse:** 2

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 2. `AustrianLawLean/NoeGVG/Genehmigung.lean` — `## Befunde` und `abs1_traegt` (Zeilen 64–66, 275–279)

- **Datei:** `AustrianLawLean/NoeGVG/Genehmigung.lean`, Zeilen 64–66 und 275–279
- **Deklaration:** `abs1_traegt` (und `## Befunde` im Modulkopf)
- **Normtext:** § 6 Abs 1 Z 1 (Wohnbau, öffentliche, gemeinnützige oder kulturelle Aufgaben) und Z 2 (gewerbliche, industrielle oder bergbauliche Anlage) NÖ GVG 2007 (`LNO40041030`).
- **Was der Code / die Prosa tut:** `## Befunde` (Zeilen 64–66) behauptet unter Berufung auf `abs1_traegt`: „Ist der Zweck nach § 6 Abs 1 Z 1 **oder 2** bejaht (Wohnbau, öffentliche Aufgaben, **gewerbliche Anlage**, jeweils ohne die ‚es sei denn‘-Fälle), ist zu genehmigen, auch wenn ein Grund nach § 6 Abs 2 Z 1 bis 4 vorliegt“. Tatsächlich trägt `theorem abs1_traegt` (Zeilen 275–279) ausschließlich die Hypothese `h : w.wohnbauOderOeffentlich = .ja` (Z 1). Für Z 2 (`w.gewerblich = .ja`) enthält das Modul weder einen Satz noch ein Beispiel (ein einzelnes konkretes Beispiel steht nur in `AustrianLawLean/Fragen/Grundverkehr4.lean`, `frage_noe_ueberhoehter_preis`).
- **Gegenbeispiel:** Für `w := { wohnbauOderOeffentlich := .nein, gewerblich := .ja, preisUeberhoeht := .ja }` ist die Hypothese `h : w.wohnbauOderOeffentlich = .ja` von `abs1_traegt` nicht erfüllt; der Satz beweist den in `## Befunde` mitgenannten Fall der gewerblichen Anlage (Z 2) nicht (obwohl `ergebnis r w` im Modell tatsächlich `.genehmigen` ausgibt).
- **Klasse:** 3

### 3. `site/befunde.md` — Eintrag „Grundverkehr in vier Ländern“ (Zeile 342)

- **Datei:** `site/befunde.md`, Zeile 342
- **Deklaration:** Verweis auf `NoeGVG.Genehmigung.abs1_traegt`
- **Normtext:** § 6 Abs 1 Z 1 und Z 2 NÖ GVG 2007 (`LNO40041030`).
- **Was die Prosa behauptet vs. was der Code beweist:** Der Eintrag schreibt: „In Niederösterreich trägt nach der Lesart des Modells schon der Zweck nach § 6 Abs 1 (Wohnbau, **gewerbliche Anlage**) die Genehmigung; die Versagungsgründe des Abs 2 wirken nur im Weg des Abs 2 (`NoeGVG.Genehmigung.abs1_traegt`).“ Wie im Fund zu `NoeGVG/Genehmigung.lean` beweist `NoeGVG.Genehmigung.abs1_traegt` nur Z 1 (`wohnbauOderOeffentlich = .ja`), nicht die mitgenannte gewerbliche Anlage (Z 2, `gewerblich = .ja`).
- **Gegenbeispiel:** Bei `w := { wohnbauOderOeffentlich := .nein, gewerblich := .ja, preisUeberhoeht := .ja }` greift `NoeGVG.Genehmigung.abs1_traegt` nicht.
- **Klasse:** 3

### 4. `AustrianLawLean/NoeGVG/Genehmigung.lean` und `AustrianLawLean/Fragen/Grundverkehr4.lean` — Fehlende Bescheinigung der Wirtschaftskammer nach § 6 Abs 1 Z 2 Satz 2 NÖ GVG

- **Dateien:** `AustrianLawLean/NoeGVG/Genehmigung.lean` (Zeilen 34–36, 87–95, 140) und `AustrianLawLean/Fragen/Grundverkehr4.lean` (Zeilen 81–94)
- **Deklarationen:** `Wertungen.gewerblich` (`NoeGVG/Genehmigung.lean`), `frage_noe_ueberhoehter_preis` (`Fragen/Grundverkehr4.lean`)
- **Normtext:** § 6 Abs 1 Z 2 Satz 2 NÖ GVG 2007 (`LNO40041030`):
  „Die Zweckbestimmung ist durch eine Bescheinigung der Wirtschaftskammer für Niederösterreich glaubhaft zu machen.“
- **Was der Code / die Prosa tut:** Das Zitat von § 6 Abs 1 Z 2 im Modulkopf von `NoeGVG/Genehmigung.lean` (Zeilen 34–36) bricht vor Satz 2 ab; die gesetzlich verlangte Bescheinigung der Wirtschaftskammer für Niederösterreich wird weder im Docstring von `Wertungen.gewerblich` (Zeile 140) noch unter `## Nicht modelliert` (Zeilen 87–95) genannt. In `Fragen/Grundverkehr4.lean`, `frage_noe_ueberhoehter_preis` (Zeilen 81–87), wird die Genehmigungspflicht-Antwort „Ja“ allein unter der Annahme erteilt, dass „der gewerbliche Zweck … ohne die Ausnahme bejaht“ ist, ohne die nach Z 2 Satz 2 erforderliche Bescheinigung der Wirtschaftskammer zu erwähnen.
- **Gegenbeispiel:** Ein Gewerbebetrieb kauft 5.000 m² Acker zum Hallenbau (nicht mehr Grundfläche als nötig), verfügt aber über keine Bescheinigung der Wirtschaftskammer für NÖ; nach § 6 Abs 1 Z 2 Satz 2 fehlt die vorgeschriebene Glaubhaftmachung, was weder in `## Nicht modelliert` noch in den Annahmen von `frage_noe_ueberhoehter_preis` ausgewiesen ist.
- **Klasse:** 3

---

## Klasse 4 — Kleinere Unschärfen

### 5. `AustrianLawLean/NoeGVG/Genehmigung.lean` — `abs2` und `ergebnis` (Zeilen 144–148, 195–198)

- **Datei:** `AustrianLawLean/NoeGVG/Genehmigung.lean`, Zeilen 144–148 und 195–198
- **Deklaration:** `abs2`, `ergebnis`
- **Normtext:** § 6 Abs 2 Satz 1 und 2 NÖ GVG 2007 (`LNO40041030`):
  „Die Grundverkehrsbehörde hat einem Rechtsgeschäft die Genehmigung zu erteilen, wenn es dem allgemeinen Interesse an der Erhaltung, Stärkung oder Schaffung eines leistungsfähigen Bauernstandes nicht widerspricht. Soweit ein solches Interesse im Einzelfall nicht besteht, ist die Genehmigung auch dann zu erteilen, wenn das Rechtsgeschäft dem Interesse an der Erhaltung, Stärkung oder Schaffung eines wirtschaftlich gesunden land- und forstwirtschaftlichen Grundbesitzes nicht widerspricht.“
- **Was der Code tut:** In `abs2` steht `Wertung.oder w.bauernstandNichtWidersprochen (Wertung.und (Wertung.nicht w.bauernstandInteresseBesteht) w.grundbesitzNichtWidersprochen)`. Satz 1 (`bauernstandNichtWidersprochen`) ist nicht an `bauernstandInteresseBesteht` gekoppelt. Selbst wenn im Einzelfall ausdrücklich kein Interesse am Bauernstand besteht (`bauernstandInteresseBesteht = .nein`) und das Geschäft dem wirtschaftlich gesunden Grundbesitz widerspricht (`grundbesitzNichtWidersprochen = .nein`), kann ein gesetztes `bauernstandNichtWidersprochen = .ja` dennoch `.genehmigen` erzwingen.
- **Gegenbeispiel:** Für ein genehmigungspflichtiges `r` und `w := { wohnbauOderOeffentlich := .nein, gewerblich := .nein, bauernstandInteresseBesteht := .nein, bauernstandNichtWidersprochen := .ja, grundbesitzNichtWidersprochen := .nein, keinLandwirtMitInteressent := .nein, baeuerlicheBetriebeUeberwiegen := .nein, bewirtschaftungUnsicher := .nein, preisUeberhoeht := .nein }` ergibt `ergebnis r w = .genehmigen`, obwohl das Bauernstand-Interesse verneint ist und der Auffangtatbestand des Satzes 2 (`grundbesitzNichtWidersprochen`) ebenfalls verneint ist.
- **Klasse:** 4

### 6. `AustrianLawLean/Fragen/Grundverkehr4.lean` — `frage_noe_ueberhoehter_preis` (Zeilen 87–94)

- **Datei:** `AustrianLawLean/Fragen/Grundverkehr4.lean`, Zeilen 87–94
- **Deklaration:** `frage_noe_ueberhoehter_preis`
- **Normtext / Modul:** § 6 Abs 1 und 2 NÖ GVG 2007 (`LNO40041030`); `NoeGVG.Genehmigung.versagen_ohne_abs1` und `ergebnis`.
- **Was die Prosa behauptet vs. was der Code tut:** Der letzte Satz der Antwort (Zeile 87) lautet: „Ohne den gewerblichen Zweck wäre die Antwort Nein (`versagen_ohne_abs1`).“ Im Modell verlangt `versagen_ohne_abs1` jedoch, dass **beide** Zwecke des Abs 1 ausdrücklich verneint sind (`wohnbauOderOeffentlich = .nein` und `gewerblich = .nein`).
- **Gegenbeispiel:** Setzt man im Term von `frage_noe_ueberhoehter_preis` lediglich `gewerblich := .nein` (und belässt `wohnbauOderOeffentlich` auf seiner Voreinstellung `.offen`), ergibt `ergebnis r { gewerblich := .nein, preisUeberhoeht := .ja } = .offen`, nicht `.versagen`. Erst mit zusätzlichem `wohnbauOderOeffentlich := .nein` greift `versagen_ohne_abs1`.
- **Klasse:** 4

### 7. `AustrianLawLean/KGVG/Genehmigung.lean` — `ergebnis` Docstring zu § 10 Abs 1 Satz 2 (Zeilen 167–186)

- **Datei:** `AustrianLawLean/KGVG/Genehmigung.lean`, Zeilen 167–186
- **Deklaration:** `ergebnis`
- **Normtext:** § 10 Abs 1 Satz 2 K-GVG (`LKT40007466`):
  „Ein Widerspruch liegt jedenfalls nicht vor, wenn das Grundstück, auf das sich das Rechtsgeschäft bezieht, nur vorübergehend bergbaulichen Zwecken oder dem Abbau von Sand oder Schotter dienen soll oder für diese Zwecke erforderlich ist.“
- **Was der Code / Docstring tut:** § 10 Abs 1 Satz 2 ist in `## Nicht modelliert` (Zeile 82) korrekt ausgeklammert. Der Docstring von `ergebnis` (Zeilen 168–170) gibt dennoch die Handlungsanweisung: „Ein Widerspruch, der nach Abs 1 Satz 2 (vorübergehender Bergbau, Sand oder Schotter) jedenfalls nicht vorliegt, ist als `interesseNichtWidersprochen := .ja` einzugeben.“ Da `ergebnis` jedoch zuerst `widerspruch` (die Gründe des Abs 2, darunter `keinLandwirt`) auswertet, führt die bloße Eingabe `interesseNichtWidersprochen := .ja` nicht zu `.genehmigen`, sondern bei offenen Abs-2-Gründen zu `.offen` und bei einem bejahten Abs-2-Grund (z. B. `keinLandwirt := .ja`, typisch für Bergbau- oder Schotterbetriebe) zu `.versagen`.
- **Gegenbeispiel:** Für ein genehmigungspflichtiges `r` liefert `ergebnis r { interesseNichtWidersprochen := .ja } = .offen` und `ergebnis r { interesseNichtWidersprochen := .ja, keinLandwirt := .ja } = .versagen`, obwohl Abs 1 Satz 2 einen Widerspruch „jedenfalls“ ausschließt.
- **Klasse:** 4

### 8. `AustrianLawLean/StmkWFG/Foerderungswerber.lean` — `## Befunde` zur Bedeutung von `ja` (Zeilen 50–51)

- **Datei:** `AustrianLawLean/StmkWFG/Foerderungswerber.lean`, Zeilen 50–51
- **Deklaration:** `## Befunde` (im Vergleich zu `ergebnis`, Zeilen 169–178)
- **Normtext:** § 7 Abs 6 Stmk WFG 1993 (`LST40020308`): Ausschluss gemeinnütziger Bauvereinigungen bei nicht behobenen Anerkennungsmängeln sowie Ausschluss gemeinnütziger Verwaltungsvereinigungen und von Förderungswerbern nach Entzug der Gemeinnützigkeit.
- **Was die Prosa behauptet vs. was der Code tut:** `## Befunde` (Zeile 51) formuliert allgemein: „`ergebnis = .ja` heißt nur, dass **§ 7** der Förderung nicht entgegensteht.“ Der Docstring von `ergebnis` (Zeilen 169–171) schränkt das korrekt auf „**§ 7 Abs 1 bis 3**“ ein und verweist darauf, dass Abs 6 nicht geprüft ist (ebenso `## Nicht modelliert`, Zeile 67). In `## Befunde` fehlt diese Einschränkung auf Abs 1 bis 3.
- **Gegenbeispiel:** Eine gemeinnützige Bauvereinigung mit unbehobenen Anerkennungsmängeln nach § 7 Abs 6 baut Mietwohnungen auf eigenem Grund: `ergebnis f = .ja`, obwohl § 7 (Abs 6) der Förderung entgegensteht.
- **Klasse:** 4

---

## Geprüft ohne Befund (Auswahl zu den Prüfpunkten)

- **`AustrianLawLean/NoeGVG/Genehmigung.lean` (Verhältnis Abs 1 zu Abs 2 Z 1–4; Versagung ohne Erteilungsgrund):** Die Einordnung von § 6 Abs 2 Z 1 bis 4 als Konkretisierung allein des Abs 2 sowie die Rechtsfolge `versagen` bei Verneinung aller Erteilungsgründe sind systematisch vertretbar und im Modulkopf ausdrücklich als Lesarten gekennzeichnet.
- **`AustrianLawLean/KGVG/Genehmigung.lean` (verneintes Interesse nach § 10 Abs 1; Beispiele):** Dass `interesseNichtWidersprochen = .nein` auch bei offenen Abs-2-Gründen zu `.versagen` führt, entspricht § 10 Abs 1 Satz 1 und ist unter Annahme (4) ehrlich ausgewiesen; alle Beispiele (inkl. 500/501 m² Arrondierung und 20.000/20.001 m² Überlassung) stimmen mit dem Code überein.
- **Docstrings von `Ergebnis.frei` und Ausländer-Annahmen in allen vier Grundverkehrsmodulen:** Gegen § 2 Z 2 NÖ GVG (`LNO40012332`), § 1 Abs 1 Z 7 Oö. GVG (`LOO40018975`), § 1 Abs 2 Z 2 und 3 Bgld. GVG (`LBG40008787`) und § 2 lit b K-GVG (`LKT40004061`) grenzen alle vier Module `frei` sauber auf land- und forstwirtschaftliche Grundstücke ein und weisen den nicht modellierten Ausländererwerb (sowie in OÖ Freizeitwohnsitze und im Burgenland Baugrundstücke) klar aus.
- **`AustrianLawLean/BgldWFG/Grundsaetze.lean` (`ergebnis`, Vorbehalt § 4 Abs 1 Z 7):** Die Exaktheit der 10-%-Grenze (`10 * eigenmittel ≥ gesamtbaukosten`), die Lesart zu Z 6 sowie der Vorbehalt für Einzelfallausnahmen der Landesregierung bei natürlichen Personen nach § 4 Abs 1 Z 7 („um sonstige Fördervoraussetzungen“, `LBG40020306`) sind korrekt abgebildet und in `## Nicht modelliert` und im Docstring von `ergebnis` klar ausgewiesen.
- **`AustrianLawLean/OoeWBFG/Foerderungswerber.lean` (`ergebnis`, Nicht modelliert § 7 Abs 2 bis 5):** Dass `ergebnis` nie `.ja`, sondern bei erfüllten Werbervoraussetzungen nur `.offen` liefert (`ergebnis_nie_ja`), trägt dem Wortlaut „kann“ in § 7 Abs 1 und den nicht modellierten Ausschlussgründen der Abs 2 bis 5 (`LOO40022900`) ehrlich Rechnung.
- **`site/befunde.md` (übrige Aussagen im Eintrag Grundverkehr in vier Ländern):** Vorrang der Untersagungsgründe (mit dem Ausweis der NÖ-Lesart), Vorrang feststehender Ausnahmen vor offenen Wertungen, beidseitige Sicherung aller modellierten numerischen Schwellen und die Abgrenzung von `frei` (Ausländer nicht geprüft) decken sich mit den vier Modulen.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 4

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Oö. WFG Abs 1b und 1c | Richtig: beide Absätze nennen nur „geförderte Wohnungen oder Wohnhäuser“. `ueberlassungOk` lässt die Überlassung an einen Träger jetzt nur bei Wohnungen und Wohnhäusern gelten; Beispiel Wohnung gegen Reihenhaus ergänzt. |
| 2, 3 `abs1_traegt` nur Z 1 | Richtig. Neuer Satz `abs1_traegt_gewerblich` für Z 2; Befunde, `site/befunde.md` und `site/module.md` nennen beide Sätze. |
| 4 Bescheinigung der Wirtschaftskammer | Richtig. Z 2 Satz 2 ins Zitat, in den Docstring von `gewerblich` (steckt im Parameter), unter „Nicht modelliert“ und in die Annahme der Frage aufgenommen. |
| 5 Satz 1 bei verneintem Interesse | Nicht im Code geändert: Ob das Interesse besteht und ob ihm widersprochen wird, sind Wertungen des Aufrufers. Der Docstring von `bauernstandNichtWidersprochen` sagt jetzt, dass es bei `bauernstandInteresseBesteht := .nein` nicht auf `ja` zu setzen ist. |
| 6 Frage NÖ, letzter Satz | Richtig: „Wären beide Zwecke des Abs 1 verneint“. |
| 7 K-GVG Abs 1 Satz 2 | Richtig: Die Anweisung im Docstring von `ergebnis` ist gestrichen; Satz 2 bleibt unter „Nicht modelliert“, der Docstring sagt, dass `ergebnis` für diese Fälle kein verlässliches Ergebnis gibt. |
| 8 Stmk. Befund | Richtig: „§ 7 Abs 1 bis 3 … (Abs 6 ist nicht geprüft)“. |
