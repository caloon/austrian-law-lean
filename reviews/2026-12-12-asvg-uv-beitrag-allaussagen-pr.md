# Review: UV-Beitrag (ASVG), Handelsspanne (TabMG), Mindestzahlen-Allaussagen (SchOG), mit Fragen

## Gegenstand

Geprüft werden die Änderungen des PR-Zweigs gegenüber `upstream/main` unter `AustrianLawLean/`:

* `AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean` (Kopf, Befunde, neue Allaussagen) und `AustrianLawLean/Fragen/Unfallversicherung.lean` (Abschnitt „Beitrag zur Unfallversicherung“)
* `AustrianLawLean/TabMG/Handelsspanne.lean` (neu) und `AustrianLawLean/Fragen/Genussmittelsteuern.lean` (neue Frage `frage_spanne_schwelle`)
* `AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean` (neu) und `AustrianLawLean/Fragen/Schulorganisation.lean` (neuer Abschnitt, geänderter Kopf)


## Vorgehen

1. Lean-Dateien vollständig gelesen; für jeden neuen Satz Richtung von Ungleichungen, Grenzen (inklusiv/exklusiv), Einheiten (Cent, `u`, Zehntausendstel), Hypothesen und Docstring/Befund gegeneinander gehalten. Zahlen von Hand nachgerechnet (Aufwertung, Dienstgeberbeitrag mit Abrundung, Mindestspanne, Schwellen, Frist-Grenzen).
2. Lean-Abhängigkeiten gelesen: `ASVG/Beitragsgrundlage.lean` (Kappung `min`, `beitrag = bgl·bp/10000`, `uv = 110`), `TabStG/Steuer.lean` (Mindeststeuer mit Grenze 180/185, `kvpAusPackung20`, `mindeststeuer_greift_bis_kvp_3010`), `SchOG/Mindestzahlen.lean` (Basismodul), `Grundlagen/Datum.lean` (`Datum.le` lexikographisch, Tag nicht validiert).
3. Gesetzestext gegen `.ris-cache` geprüft: ASVG § 51 (NOR40264337, Zitate Abs 1 Z 2 und Abs 3 wörtlich), § 51 ab 2027 (NOR40280816, nur Abs 7 geändert, Abs 1 Z 2 und Abs 3 gleich), § 74 (NOR40264339, Anm. 1 und 2 sowie Abs 1 und 3 wörtlich), § 108a (NOR40114513, Satz zur Aufwertungszahl), § 8 Abs 1 Z 3 lit a (NOR40276429, wörtlich), Verordnung BGBl. II Nr. 263/2025 Art. 1 § 2 Z 10 und 11 (NOR40272989, wörtlich); TabMG § 38 (NOR40273446, Abs 1 bis 5 und 7 Z 1 wörtlich, Abs 6 gelesen); TabStG § 4 (NOR40273490, NOR40273492, Satz zur Mindeststeuer, Stückbeträge 85,50 und 87,50) und § 5 Abs 1 (NOR40273472, wörtlich); UStG § 10 Abs 1 (NOR40278068, wörtlich); SchOG § 8d Abs 1 Satz 3 und Abs 3 (NOR40197611), § 8h Abs 2, 3, 3a, 3b (NOR40275485), § 43 Abs 3 Satz 3 (NOR40228131), § 130e (NOR40275500), jeweils wörtlich.
4. Fragen: Antwort gegen den Lean-Satz des Fragentheorems gehalten; wo die Antwort über den Lean-Satz hinausgeht, geprüft, ob sie gekennzeichnet ist.
5. Nicht im Cache, daher nicht gegen den Gesetzestext geprüft (siehe unten): VwGH 15. 2. 2006, 2004/08/0180; VwGH Ro 2019/04/0231; VfGH G 71/01; ASVG § 45 (Höchstbeitragsgrundlage 6 930 Euro im Monat 2026); ASVG § 54 (Sonderbeitrag auf Sonderzahlungen); die Kundmachung des gewichteten Durchschnittspreises 0,3126 Euro (als Eingabe ausgewiesen). Der Stand des Cache für § 8 und § 74 ab 1. Jänner 2027 ist ebenfalls nicht vorhanden.

Ausgeführt wurde nichts im Repository außer dem Schreiben dieser Datei. Kein Lake-Build.

## Funde

### Klasse 1 (falsche Rechtsaussage / falscher Satz)

Keine Funde.

### Klasse 2 (Satz beweist nicht das Behauptete)

**2.1 ASVG, `AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`, Befund „Für jede Beitragsgrundlage (Vertiefung, Allaussagen)“ (Z. 58–65), Satzteil „ein Jahr kostet mit höchstens zwölf Monaten höchstens 155,40 Euro (`selbstaendig_jahr_hoechstens`)“ (Z. 63–64).**
Der Satz steht im selben Absatz wie die Aussagen über den Betrag 2027. Er wird dort ohne Jahresangabe gelesen. Das Theorem `selbstaendig_jahr_hoechstens` (Z. 243–246) betrifft aber nur `selbstaendig2026` (Docstring: „2026“). Für 2027 ist der Satz falsch: Bei Aufwertungszahl 1,001 beträgt der Betrag 2027 1 296 Cent (1 295 · 1,001 = 1 296,295, gerundet 1 296), das Jahr mit zwölf Monaten 15 552 Cent, also 155,52 Euro > 155,40 Euro.
Vorschlag: Im Befund „2026“ ausdrücklich schreiben oder den Satz vom Betrag 2027 trennen. Ein Theorem für das Jahr 2027 („höchstens 155,40“) gibt es nicht und ist auch nicht richtig.

**2.2 TabMG, `AustrianLawLean/TabMG/Handelsspanne.lean`, Befund „Mehr Tabaksteuer, weniger Spanne“ (Z. 58–60), Satzteil „die höhere Mindestspanne ab Februar 2027 (`mindestspanne_monoton`) schützt nur dort, wo sie bindet“.**
Das zitierte Theorem `mindestspanne_monoton` (Z. 270–276) beweist nur, dass der Mindestbetrag über die Monate nicht fällt. Dass ein höherer Mindestbetrag die Spanne nur dort ändert, wo er bindet, folgt aus der Definition `spanneSechzigtausendstel` (Maximum aus Prozentsatz und Mindestbetrag, Z. 119–121). Ein Satz, der das ausspricht, fehlt. Das Beispiel (Packung 8,50 Euro, `steuererhoehung_senkt_spanne`) zeigt nur den Einzelfall.
Vorschlag: Lemma ergänzen (wenn `m · 60 000 ≤ bp · N`, dann ist die Spanne `bp · N`; für Feb 2027 und Jan 2027 gleich), oder den Satz als Beispiel kennzeichnen.

**2.3 TabMG, `AustrianLawLean/TabMG/Handelsspanne.lean`, Befund „Bei sehr niedrigem Preis ist der Nettopreis negativ (`netto_negativ_bei_billigpreis`)“ (Z. 46–48), Satz „Liegt der Kleinverkaufspreis bei höchstens 0,2181 Euro je Stück …, übersteigen Mindest-Tabaksteuer … und Umsatzsteuer den Preis“.**
Das Theorem `steuer_uebersteigt_preis` (Z. 152–156) prüft nur den Grenzwert 0,2181 Euro (negativ) und 0,2182 Euro (positiv). Für alle kleineren Preise ist die Aussage richtig (Mindeststeuer ist konstant, Umsatzsteuer fällt mit dem Preis), aber das Lean-Ergebnis deckt sie nicht ab. Der Satz beweist also nur den Einzelfall. Das Gewicht ist gering, der Befund sollte aber „bei 0,2181 Euro“ oder ein Monotonie-Satz lauten. Zusätzlich fehlt die Angabe „Dezember 2026“, auf die sich die Mindeststeuer 181,8214 Euro bezieht.

### Klasse 3 (fehlende Grenze oder Annahme ungekennzeichnet)

**3.1 ASVG, `AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`, Befund „Selbständige zahlen 12,95 Euro im Monat Unfallversicherung (`selbstaendig_2026`)“ (Z. 47–49).**
Die Überschrift nennt „Selbständige“ ohne Einschränkung. Nach § 74 Abs 1 Z 1 gilt der Betrag nur für die „nach § 8 Abs. 1 Z 3 lit. a teilversicherten selbständig Erwerbstätigen“ (RIS NOR40264339). Lit a erfasst nur Mitglieder einer Wirtschaftskammer oder in der Kranken- oder Pensionsversicherung nach GSVG Pflichtversicherte bzw. in der Krankenversicherung nach GSVG Pflichtversicherte (RIS NOR40276429). Der Dateikopf zitiert das richtig, der Befund nicht. Vorschlag: „Teilversicherte Selbständige nach § 8 Abs 1 Z 3 lit a ASVG“.

**3.2 ASVG, Befund „Teiljahr (`selbstaendig_teiljahr`)“ (Z. 54–55), Frage `frage_teiljahr` in `AustrianLawLean/Fragen/Unfallversicherung.lean` (Z. 116–124, Antwort mit „Nach VwGH 2004/08/0180 wird der Jahresbeitrag … aufgeteilt“).**
Das zitierte Urteil spricht von einem „Jahresbeitrag nach § 74 Abs. 1 Z. 1 ASVG“. Die Fassung im Cache (NOR40264339) nennt aber einen Betrag „für den Kalendermonat“ und keinen Jahresbeitrag. Das Monatsmodell folgt damit unmittelbar aus dem Gesetz. Das Urteil (2006, nicht im Cache) ist nur Auslegungshilfe und sollte als solche gekennzeichnet werden. Außerdem rechnet das Modell „je Versicherungsmonat“, der Gesetzestext „je Kalendermonat“. Teilmonate sind nicht modelliert (Nicht-modelliert-Liste erwähnt nur Beginn und Ende). Vorschlag: Antwort auf § 74 Abs 1 („für den Kalendermonat“) stützen; das Urteil als „Rechtsprechung (Auslegung, 2006)“ nennen; die Teilmonate ausdrücklich ausschließen.

**3.3 ASVG, Befunde „Sonderzahlungen (§ 54 ASVG)“ (Nicht modelliert, Z. 77–79) und Frage `frage_hoechstbeitrag` (Antwort: „auf Sonderzahlungen fällt nach § 54 ASVG ein Sonderbeitrag an“).**
Behauptet wird ein Sonderbeitrag zur Unfallversicherung auf Sonderzahlungen, „jährlich gedeckelt“. Im Dateikopf fehlt eine Fundstelle. § 54 steht nicht im Cache. Die Aussage ist also unbelegt. Vorschlag: Fundstelle (RIS NOR…) aufnehmen oder als Annahme kennzeichnen. Entsprechendes gilt für die Höchstbeitragsgrundlage 6 930 Euro (ASVG § 45, Befund, Frage `frage_hoechstbeitrag`): Der Dateikopf nennt keine Fundstelle; im Cache ist der Wert nicht enthalten. Die Quelle (§ 45 Abs 1 oder Verordnung für 2026) sollte im Kopf stehen.

**3.4 TabMG, `AustrianLawLean/TabMG/Handelsspanne.lean`, Abschnitt „Nicht modelliert“ (Z. 71–79): § 38 Abs 6 fehlt.**
Nach § 38 Abs 6 TabMG (RIS NOR40273446, Cache) gilt eine Änderung der Mindesthandelsspanne, die aus einer Änderung des gewichteten Durchschnittspreises folgt, ab dem 1. Februar des laufenden Jahres. Das Modell setzt den Durchschnittspreis 0,3126 Euro auch für Februar 2027 an (Befund Z. 59–60, „Annahme: gleicher Durchschnittspreis“). Die Annahme ist ausgewiesen, aber der Abs 6 wird weder im Zitat noch bei den nicht modellierten Teilen genannt. Vorschlag: Abs 6 in „Zitate“ oder „Nicht modelliert“ aufnehmen und den Zusammenhang zur Annahme herstellen.

**3.5 TabMG, Befund „Die Handelsspanne hängt vom Nettopreis ab … (`spanne_mindestens_abs7`)“ (Z. 42–45).**
Hier wird die Lesart „Abs 7 ersetzt Abs 5“ als Gesetzesaussage formuliert („Nach Abs 7 gilt dieser Betrag ‚abweichend von Abs. 5‘, das Modell rechnet daher nicht mit 95 %…“). Die Kennzeichnung als Lesart folgt erst in Z. 62–63. Vorschlag: am ersten Ort „nach der Lesart (siehe unten)“ ergänzen. Der Wortlaut „abweichend von Abs. 5“ (RIS) stützt die Lesart, sie ist aber nicht zwingend.

**3.6 SchOG, `AustrianLawLean/SchOG/MindestzahlenAllaussagen.lean`, `klasseNochMoeglich_gdw` (Z. 182–185) und `kursDauerZulaessig_gdw` (Z. 187–190); Basis: `AustrianLawLean/SchOG/Mindestzahlen.lean`, `klasseNochMoeglich` (Z. 162–167).**
§ 8h Abs 2 Satz 2 SchOG (RIS NOR40275485): Die Deutschförderklasse dauert ein Semester und ist „so oft, längstens jedoch vier Mal, zu besuchen, bis auf Grund der Testergebnisse … eine Sprachförderung in Deutschförderkursen erfolgen kann oder der Unterricht ohne besondere Sprachförderung besucht werden kann“. Die Kennzeichnung „darf noch einmal besucht werden genau dann, wenn bisher < 4“ gibt also nur die Obergrenze, nicht die Pflicht oder das Recht zum Besuch. Das Ende durch Testergebnis ist nicht modelliert und nicht erwähnt. Ebenso bei Abs 3 Satz 3: Ein Deutschförderkurs kann „auch nach kürzerer Dauer beendet werden“; `kursDauerZulaessig_gdw` sagt nur, welche Dauer zulässig ist. Vorschlag: „höchstens viermal“ statt „darf“ schreiben und die Beendigungsgründe in „Nicht modelliert“ aufnehmen.

**3.7 SchOG, `AustrianLawLean/Fragen/Schulorganisation.lean`, `frage_verschraenkt_zustimmung` (Frage: „Die Lehrer stimmen zu“).**
Das Fragentheorem prüft `verschraenktZulaessig true 15 22 6 9`, also 6 von 9 Lehrern. Die Frage nennt keine Lehrerzahl; „die Lehrer stimmen zu“ meint eher alle. Die Antwort sagt „Auch die Lehrer brauchen zwei Drittel“, ohne Zahl. Der Lean-Satz trägt damit eine ungenannte Zahl (9 Lehrer, 6 Zustimmungen). Vorschlag: Die Lehrerzahl in Frage und Antwort nennen oder den Lean-Satz so formulieren, dass er nur die Zweidrittelgrenze zeigt (z. B. `zweiDrittel 6 9` mit Erläuterung).

### Klasse 4 (Prosa, Kleinigkeit)

**4.1 TabMG, `spanne_nie_negativ` (Z. 235–237), Docstring „Für jede Eingabe“.** Der Satz setzt `spanneSechzigtausendstel … = some s` voraus. Für Kleinverkaufspreise vor dem 1. Februar 2026 liefert das Modell `none`. „Für jede Eingabe, für die die Spanne definiert ist (ab 1. Februar 2026)“ wäre genauer.

**4.2 TabMG, Befund „mindestens 0,0369 …“ und `mindestspanne_bindet_verkaufsstelle` (Z. 340–348).** Die Docstrings versprechen „ab 0,3021 Euro darüber“. Bewiesen ist nur ≤ 3020 (Verkaufsstelle) bzw. ≤ 3021 (Fachgeschäft) und ein Einzelbeispiel darüber (`schwelle_beispiele`). Die Aussage für alle höheren Preise ergibt sich aus `spanne_monoton_kvp`, steht aber nicht als Satz. Das ist unschädlich, sollte aber mit einem Verweis auf `spanne_monoton_kvp` ergänzt werden.

**4.3 ASVG, Frage `frage_hoechstbeitrag` (Fragetext, Z. 103–104).** Die Frage ist grammatisch schief: „Kann der Unfallversicherungsbeitrag meines Dienstgebers auf das laufende Entgelt im Monat über 76,23 Euro steigen?“ Besser: „Kann der Unfallversicherungsbeitrag meines Dienstgebers über 76,23 Euro im Monat steigen?“

**4.4 ASVG, Kopf (Z. 6–9).** Die Aussage „Die Fassungen von § 8 und § 74 ab 1. Jänner 2027 lauten im RIS gleich“ ist nicht gegen den Cache geprüft (dort nur die aktuellen Fassungen). Für § 51 ab 2027 stimmt die Angabe: Abs 1 Z 2 und Abs 3 sind gleich, geändert ist Abs 7 (NOR40280816, geprüft).

**4.5 ASVG, Befund „Teiljahr“ und Befund „Der Betrag der Selbständigen 2027 …“.** Die Sätze sind ausgewiesen; das Befund-Stichwort „ein Jahr“ sollte mit dem Jahr 2026 verbunden werden (siehe Funde 2.1).

## Ergebnis

* Keine Klasse-1-Funde: Die Richtungen der Ungleichungen (Monotonie der Aufwertung, Dienstgeberbeitrag, Mindestspanne, Steuer, Fristen) stimmen, die Grenzen sind richtig gesetzt (inklusiv bei `≤ 15 540`, `≥ 117 728`, `≤ 3 021` usw.), die Zahlen sind nachgerechnet, und die wörtlichen Zitate der geprüften Normtexte stimmen mit dem Cache überein.
* Zu korrigieren vor einem Push: Funde 2.1 (Jahresbezug von 155,40 Euro, Gegenbeispiel 2027), 2.2 (Befund zu `mindestspanne_monoton`), 2.3 (`steuer_uebersteigt_preis` nur am Grenzwert) und die Klasse-3-Punkte 3.1 bis 3.4 und 3.6 (Grenzen und Quellen in Befund und Kopf). 3.5 und 3.7 sind kleinere Kennzeichnungs- oder Zuordnungsfragen.
* Nicht geprüft und daher offen: VwGH 2004/08/0180, Ro 2019/04/0231, VfGH G 71/01, ASVG § 45 (6 930 Euro) und § 54, Kundmachungswert 0,3126 Euro.
* Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde gegen Code und RIS-Text nachgeprüft.

* **2.1 (ASVG, Jahr 2026/2027):** zutreffend. Der Befund sagt jetzt „Ein Jahr kostet 2026 (Monatsbetrag 12,95 Euro) …“ und
  ausdrücklich, dass es für 2027 nicht gilt (1,001 ergibt 155,52 Euro). Der Satz ist unverändert.
* **2.2 (TabMG, Mindestspanne „schützt nur, wo sie bindet“):** zutreffend als Zuschreibung. Die Prosa nennt jetzt
  `spanne_mindestens_abs7` (Untergrenze) und `steuererhoehung_senkt_spanne` (im Beispiel bindet sie nicht) statt allein
  `mindestspanne_monoton`.
* **2.3 (`steuer_uebersteigt_preis`):** zutreffend (Satz und Befund standen schon vor diesem Beitrag im Modul). Neu
  `steuer_uebersteigt_preis_bis`: bei der Mindeststeuer von 1 818 214 `u` je Stück ist der Nettopreis für jeden Preis bis 0,2181 Euro
  negativ und ab 0,2182 Euro positiv; der Befund nennt den Satz.
* **3.1, 3.2:** Prosa vor diesem Beitrag (Teilversicherung nach § 8 Abs 1 Z 3 lit a steht im Kopf; das VwGH-Zitat und
  `selbstaendigJahr` rechnen ganze Versicherungsmonate). Unverändert.
* **3.3 (§ 54 ASVG):** im RIS nachgelesen (`NOR40174282`) und unter „Nicht modelliert“ wörtlich zitiert („in der Kranken-, Unfall- und
  Pensionsversicherung Sonderbeiträge“, „bis zum 60fachen Betrag“); `stand.json` ergänzt. Die Höchstbeitragsgrundlage steht in
  `ASVG.Beitragsgrundlage`.
* **3.4 (§ 38 Abs 6 TabMG):** unter „Nicht modelliert“ ergänzt; die Beispiele für 2027 nehmen den Durchschnittspreis 2026 an.
* **3.5:** Der Befund „Wo der Mindestbetrag bindet“ verweist jetzt im Titel auf die Lesart zu Abs 5 und 7.
* **3.6:** Die Docstrings von `klasseNochMoeglich_gdw` und `kursDauerZulaessig_gdw` sprechen jetzt von der Höchstzahl bzw. der Dauer
  im Modell und nennen die nicht modellierte frühere Beendigung (§ 8h Abs 2 Testergebnisse, Abs 3 „auch nach kürzerer Dauer“).
* **3.7:** Die Frage nennt jetzt die Lehrerzahl des Beispiels (6 von 9).
* **Klasse 4:** belassen; die Schwellen „ab 0,3022 bzw. 0,3021 Euro darüber“ sind mit `spanne_monoton_kvp` und `schwelle_beispiele`
  für alle höheren Preise belegt.
