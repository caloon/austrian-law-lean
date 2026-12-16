import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

/-!
# Maßgebliche Einkünfte, Einschleifregelung und individueller Grenzbetrag (§§ 8, 8a, 8b KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 8 (`NOR40182283`), § 8a (`NOR40111561`), § 8b (`NOR40247572`).

Zitate:
* **§ 8 KBGG:**
  * § 8 Abs 1 Satz 1: „Maßgebliche Einkünfte sind die Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 des Einkommensteuergesetzes 1988 (EStG 1988), BGBl. Nr. 400.“
  * § 8 Abs 1 Satz 2: „Der Gesamtbetrag der maßgeblichen Einkünfte ist wie folgt zu ermitteln:“
  * § 8 Abs 1 Z 1 Satz 1: „Soweit im Gesamtbetrag der maßgeblichen Einkünfte solche aus nichtselbständiger Arbeit (§ 25 EStG 1988) enthalten sind, ist von jenen Einkünften auszugehen, die während der Kalendermonate mit Anspruch auf Auszahlung des Kinderbetreuungsgeldes (Anspruchszeitraum) erzielt werden und gemäß § 19 EStG 1988 diesem Anspruchszeitraum zuzuordnen sind.“
  * § 8 Abs 1 Z 1 Satz 2: „Sonstige Bezüge im Sinne des § 67 EStG 1988 bleiben außer Ansatz.“
  * § 8 Abs 1 Z 1 Satz 3: „Der danach ermittelte Betrag ist um 30 % zu erhöhen und sodann auf einen Jahresbetrag umzurechnen.“
  * § 8 Abs 1 Z 1 Satz 4: „Besteht der Anspruch auf Auszahlung des Kinderbetreuungsgeldes für den ganzen Kalendermonat, so zählt dieser Kalendermonat zum Anspruchszeitraum, andernfalls ist dieser Kalendermonat nicht in den Anspruchszeitraum einzubeziehen.“
  * § 8 Abs 1 Z 1 Satz 5: „Leistungen aus der Arbeitslosenversicherung gelten als Einkünfte aus nichtselbständiger Arbeit, abweichend vom vorletzten Satz ist der ermittelte Betrag um 15 % zu erhöhen.“
  * § 8 Abs 1 Z 1 Satz 6: „Dem Wochengeld gleichartige Leistungen bleiben außer Ansatz.“
  * § 8 Abs 1 Z 1 Satz 7: „Die auf Grund von völkerrechtlichen Verträgen steuerbefreiten Einkünfte sowie die einem Abgeordneten zum Europäischen Parlament oder seinem Hinterbliebenen nach Artikel 9 des Abgeordnetenstatuts des Europäischen Parlaments gebührenden Bezüge sind bei der Ermittlung des Gesamtbetrages der maßgeblichen Einkünfte wie steuerpflichtige Einkünfte zu behandeln.“
  * § 8 Abs 1 Z 2 Satz 1: „Andere maßgebliche Einkünfte (§§ 21 bis 23 EStG 1988) sind mit jenem Betrag zu berücksichtigen, der in die Ermittlung des Einkommens für das betreffende Kalenderjahr eingeht.“
  * § 8 Abs 1 Z 2 Satz 2: „Einkünfte aus Betätigungen, die die Grundlage für Pflichtbeiträge in der gesetzlichen Sozialversicherung darstellen, sind um 30 % zu erhöhen.“
  * § 8 Abs 1 Z 2 Satz 3: „Wird bis zum Ablauf des zweiten auf das betreffende Kalenderjahr folgenden Kalenderjahres dem Krankenversicherungsträger nachgewiesen, in welchem Ausmaß Einkünfte vor Beginn oder nach Ende des Anspruchszeitraumes (Z 1) angefallen sind, sind nur jene Einkünfte zu berücksichtigen, die während des Anspruchszeitraumes angefallen sind.“
  * § 8 Abs 1 Z 2 Satz 4: „Im Falle eines derartigen Nachweises, der den steuerrechtlichen Bestimmungen zu entsprechen hat, sind die während des Anspruchszeitraumes angefallenen Einkünfte auf einen Jahresbetrag umzurechnen. Z 1 vierter Satz ist anzuwenden.“
  * § 8 Abs 2: „Wird auf den Anspruch auf Kinderbetreuungsgeld oder auf den Anspruch auf Beihilfe zum pauschalen Kinderbetreuungsgeld verzichtet (§ 2 Abs. 5 und § 9 Abs. 4), so bleiben die während der Dauer des Verzichtes erzielten Einkünfte bei der Ermittlung des Gesamtbetrages der maßgeblichen Einkünfte gemäß Abs. 1 außer Ansatz.“
* **§ 8a KBGG:**
  * § 8a Abs 1: „Übersteigt der Gesamtbetrag der maßgeblichen Einkünfte gemäß § 8 den Grenzbetrag nach § 2 Abs. 1 Z 3 bzw. § 24 Abs. 1 Z 3, so verringert sich das für das betreffende Kalenderjahr gebührende Kinderbetreuungsgeld um den übersteigenden Betrag.“
  * § 8a Abs 2 Satz 1: „Übersteigt der Gesamtbetrag der maßgeblichen Einkünfte gemäß § 8 den Grenzbetrag nach § 9 Abs. 3 oder § 12, so verringert sich die für das betreffende Kalenderjahr gebührende Beihilfe zum pauschalen Kinderbetreuungsgeld um die Summe der übersteigenden Beträge, sofern beide Grenzbeträge jeweils um nicht mehr als 15 % überstiegen werden.“
  * § 8a Abs 2 Satz 2: „Bei einer Überschreitung auch nur eines Grenzbetrages von mehr als 15 %, ist die gesamte in dem Kalenderjahr bezogene Beihilfe zurückzuzahlen.“
* **§ 8b KBGG:**
  * § 8b Abs 1 Satz 1: „Der individuelle Grenzbetrag beträgt 60 % des Gesamtbetrages der maßgeblichen Einkünfte.“
  * § 8b Abs 1 Satz 2: „Maßgebliche Einkünfte sind die Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 des EStG 1988. Der Gesamtbetrag der maßgeblichen Einkünfte nach dieser Bestimmung ist wie folgt zu ermitteln:“
  * § 8b Abs 1 Z 1 Satz 1: „Soweit im Gesamtbetrag der maßgeblichen Einkünfte solche aus nichtselbständiger Arbeit (§ 25 EStG 1988) enthalten sind, ist von jenen Einkünften auszugehen, die für das letzte Kalenderjahr vor der Geburt des Kindes, in dem kein Kinderbetreuungsgeld bezogen wurde, maximal jedoch in dem für das der Geburt drittvorangegangenen Kalenderjahr (relevanter Zeitraum), in dem zum Zeitpunkt der Antragstellung geltenden Einkommensteuerbescheid für das betreffende Kalenderjahr ausgewiesen sind.“
  * § 8b Abs 1 Z 1 Satz 2: „Liegt zum Zeitpunkt der Antragstellung noch kein Einkommensteuerbescheid für das betreffende Kalenderjahr vor, so ist der erste erlassene Einkommensteuerbescheid für das betreffende Kalenderjahr heranzuziehen.“
  * § 8b Abs 1 Z 1 Satz 3: „Sonstige Bezüge im Sinne des § 67 EStG 1988 bleiben außer Ansatz.“
  * § 8b Abs 1 Z 1 Satz 4: „Der danach ermittelte Betrag ist um 30 % zu erhöhen.“
  * § 8b Abs 1 Z 1 Satz 5: „Leistungen aus der Arbeitslosenversicherung gelten als Einkünfte aus nichtselbständiger Arbeit, abweichend vom letzten Satz ist der ermittelte Betrag um 15% zu erhöhen.“
  * § 8b Abs 1 Z 1 Satz 6: „Dem Wochengeld gleichartige Leistungen bleiben außer Ansatz.“
  * § 8b Abs 1 Z 1 Satz 7: „Die auf Grund von völkerrechtlichen Verträgen steuerbefreiten Einkünfte sowie die einem Abgeordneten zum Europäischen Parlament oder seinem Hinterbliebenen nach Artikel 9 des Abgeordnetenstatuts des Europäischen Parlaments gebührenden Bezüge sind bei der Ermittlung des individuellen Grenzbetrages wie steuerpflichtige Einkünfte zu behandeln.“
  * § 8b Abs 1 Z 2 Satz 1: „Andere maßgebliche Einkünfte (§§ 21 bis 23 EStG 1988) sind mit jenem Betrag zu berücksichtigen, der in die Ermittlung des Einkommens für den relevanten Zeitraum (Z 1) eingeht und der im zum Zeitpunkt der Antragstellung geltenden Einkommensteuerbescheid für das betreffende Kalenderjahr ausgewiesen ist. Z 1 zweiter Satz ist anzuwenden.“
  * § 8b Abs 1 Z 2 Satz 2: „Einkünfte aus Betätigungen, die Grundlage für Pflichtbeiträge in der gesetzlichen Sozialversicherung darstellen, sind um 30 % zu erhöhen.“
  * § 8b Abs 2 Satz 1: „Spätere Abänderungen und Aufhebungen des nach Z 1 und 2 relevanten Einkommensteuerbescheides (insbesondere nach den §§ 276 Absatz 1, 293 bis 303 Bundesabgabenordnung (BAO), BGBl. Nr. 194/1961) wirken sich bei der Überprüfung der Einhaltung des Grenzbetrages nur dann aus, sofern dies bis spätestens zum Ende des Leistungsbezuges ausdrücklich verlangt wird oder eine von Amts wegen eingeleitete Überprüfung ergibt, dass die Abänderung und Aufhebung des Bescheides nicht auf ein überwiegendes Verschulden der Abgabenbehörde zurückzuführen ist.“
  * § 8b Abs 2 Satz 2: „Liegt binnen drei Jahren ab Bezugsbeginn kein Einkommensteuerbescheid vor, ist der Grenzbetrag von 18 000 € maßgeblich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Der Grenzbetrag selbst (18 000 Euro) und seine Prüfung stehen in
`AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.grenzbetragEingehalten`; die Zuverdienstgrenze beim einkommensabhängigen
Modell (8 600 Euro, § 24 Abs 1 Z 3) im älteren Modul `AustrianLawLean.KBGG.Kinderbetreuungsgeld`. Dieses Modul rechnet den
Gesamtbetrag der maßgeblichen Einkünfte aus (Beträge in Cent), die Einschleifung bei Überschreiten und den individuellen Grenzbetrag.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 8 (18 Treffer), § 8a (1 Treffer), § 8b (0 Treffer). Bei § 8 sind acht
Treffer nicht gelesen (mehr als zehn Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 8 Abs 1 Z 1 Satz 1, OGH **RS0125539** (`ECLI:AT:OGH0002:2009:RS0125539`, 10ObS136/09m, 2009-11-10): »Das bezüglich der zeitlichen Zuordnung des Einkommens anzuwendende, im Einkommensteuerrecht geltende Zuflussprinzip in § 19 Abs 1 Satz 2 EStG 1988 enthält eine Aufweichung.« Gelesen: Das Zuflussprinzip des Einkommensteuerrechts gilt auch bei der Umrechnung auf den Jahresbetrag. Im Modell ist die Zuordnung der Einkünfte zum Anspruchszeitraum nach § 19 EStG 1988 Eingabe (`Posten`).
* § 8 Abs 1 Z 1, OGH **RS0124063** (`ECLI:AT:OGH0002:2008:RS0124063`, 10ObS52/08g, 2025-11-18): »Der auch für die Freigrenze nach § 12 Abs 1 KBGG (idF BGBl I 2001/103) maßgebliche Gesamtbetrag der Einkünfte aus nichtselbständiger Arbeit (§ 8 Abs 1 Z 1 KBGG idF BGBl I 2001/103) ist im Wesentlichen wie folgt zu ermitteln: Auszugehen ist von jenen Einkünften, die während der Kalendermonate mit Anspruch auf Auszahlung des Kinderbetreuungsgelds und des Zuschusses zum Kinderbetreuungsgeld zugeflossen sind.« Gelesen: beschreibt die Fassung BGBl. I Nr. 103/2001 (Anspruchsmonat, wenn mehr als die Hälfte des Monats Anspruch bestand). Die geltende Fassung verlangt den ganzen Kalendermonat (Z 1 Satz 4, `anspruchsmonate`); der Rechtssatz ist daher für die Zählung der Monate nicht übernommen, wohl aber für Zuschlag und Umrechnung (Summe, erhöht um 30 Prozent bzw 15 Prozent, geteilt durch die Zahl der Monate, mal zwölf: `jahresbetrag`).
* § 8 Abs 1 Z 2, OGH **RS0132947** (`ECLI:AT:OGH0002:2019:RS0132947`, 10ObS144/19b, 2022-12-13): »Für die Ermittlung der Zuverdienstgrenze (§ 24 Abs 1 Z 3 KBGG) sind nur jene Einkünfte im Sinn des § 8 Abs 1 Z 2 KBGG maßgeblich, die aus einer während des Anspruchszeitraums (§ 8 Abs 1 Z 1 vierter Satz KBGG idF BGBl I 2013/117 iVm § 8 Abs 1 Z 2 letzter Satz KBGG) ausgeübten Tätigkeit stammen.« Gelesen: bestätigt den Zeitraumbezug des Z 2 Satz 3 und 4 (`andereEinkuenfteMassgeblich`).
* § 8 Abs 1 Z 2 Satz 3, OGH **RS0132593** (`ECLI:AT:OGH0002:2018:RS0132593`, 10ObS146/17v, 2022-12-13): »Die in den Gesetzesmaterialien vertretene Ansicht, dass eine Versäumung der in § 8 Abs 1 Z 2 Satz 3 KBGG genannten Frist dazu führen solle, dass in einem zur Bekämpfung eines Rückforderungsverfahrens gemäß § 31 Abs 2 Satz 2 KBGG eingeleiteten Sozialgerichtsverfahren kein Zuordnungsnachweis erbracht werden könne, findet im Wortlaut des § 24 KBGG keine Deckung.« Gelesen: siehe Spannungen (`zuordnungNachweisBeachtlich`).
* § 8 Abs 1 Z 2, OGH **RS0134060** (`ECLI:AT:OGH0002:2022:RS0134060`, 10ObS75/22k, 2022-06-21): »Die Rücknahme der im Verwaltungsverfahren vor dem Krankenversicherungsträger abgegebenen und im Gerichtsverfahren wiederholten Zuordnungserklärung nach § 8 Abs 1 Z 2 KBGG ist nach den allgemeinen Regeln über die Rücknahme von Prozesshandlungen auch im Verfahren über die Rückersatzpflicht des Kinderbetreuungsgeldbeziehers wegen Überschreitens der Zuverdienstgrenze möglich.« Gelesen: Prozessrecht (Rücknahme einer Prozesshandlung im Verfahren über die Rückersatzpflicht); im Modell nicht abgebildet.
* § 8, OGH **RS0129025** (`ECLI:AT:OGH0002:2013:RS0129025`, 10ObS97/13g, 2020-07-28): »Gegen die Regelung des Gesamtbetrags der maßgeblichen Einkünfte in § 8 KBGG bestehen keine verfassungsrechtlichen Bedenken.« Gelesen: keine verfassungsrechtlichen Bedenken; keine Rechenregel.
* § 8 Abs 1 Z 2 Satz 2, OGH **RS0132709** (`ECLI:AT:OGH0002:2019:RS0132709`, 10ObS11/19v, 2019-07-30): »Wenn der selbständig erwerbstätige Elternteil im (nicht ganzjährigen) Anspruchszeitraum Einkünfte (ohne Abzug der Sozialversicherungsbeiträge) erzielt, die umgerechnet auf das Kalenderjahr die Geringfügigkeitsgrenze nicht übersteigen, sind die im betreffenden Kalenderjahr insgesamt vorgeschriebenen Beiträge zur gesetzlichen Sozialversicherung nicht den Einkünften hinzuzuschlagen.« Gelesen: betrifft die Hinzurechnung vorgeschriebener Sozialversicherungsbeiträge bei Einkünften unter der Geringfügigkeitsgrenze; im Modell nicht abgebildet (die Geringfügigkeitsgrenze wäre ein jährlich wechselnder Parameter).
* § 8 Abs 1 Z 2, OGH **RS0127796** (`ECLI:AT:OGH0002:2012:RS0127796`, 10ObS51/12s, 2018-09-13): »Auch wenn der Veräußerungsgewinn im Beitragsrecht gemäß § 25 GSVG grundsätzlich als relevantes Einkommen gewertet wird, ist im Leistungsrecht davon auszugehen, dass es sich beim hier zu beurteilenden rein „fiktiven“, eine Konstruktion des Steuerrechts« Gelesen: Ein fiktiver Veräußerungsgewinn zählt nicht als Einkommen im Sinn des Z 2 für den maßgebenden Zeitraum; im Modell sind die Einkünfte Eingabe und ihre Zuordnung nicht berechnet.
* § 8a, OGH **RS0133757** (`ECLI:AT:OGH0002:2021:RS0133757`, 10ObS72/21t, 2021-07-29): »Bezieht ein Pflegeelternteil in einem Kalenderjahr für mehr als ein Kind pauschales Kinderbetreuungsgeld, kann bei Überschreiten der Zuverdienstgrenze der Überschreitungsbetrag nur einmal für das Kalenderjahr zurückgefordert werden. Die Zuverdienstgrenze ist nicht für jedes Kind gesondert zu ermitteln.« Gelesen: bei mehreren Pflegekindern wird der Überschreitungsbetrag nur einmal je Kalenderjahr zurückgefordert (`einschleifungMehrereKinder`).
Nicht übernommen, weil sie keine hier modellierte Regel betreffen: RS0036948 und RS0037051 (Bindungswirkung von Bescheiden),
RS0128672 (§ 31 Abs 2 KBGG, Rückforderung).

## Spannungen

### Eine versäumte Frist für den Zuordnungsnachweis schließt den Beweis im Rückforderungsverfahren nicht aus, obwohl die Materialien das annehmen
**Art:** Materialien

**Wortlaut:** § 8 Abs 1 Z 2 Satz 3 KBGG (NOR40182283): „Wird bis zum Ablauf des zweiten auf das betreffende Kalenderjahr folgenden Kalenderjahres dem Krankenversicherungsträger nachgewiesen, in welchem Ausmaß Einkünfte vor Beginn oder nach Ende des Anspruchszeitraumes (Z 1) angefallen sind, sind nur jene Einkünfte zu berücksichtigen, die während des Anspruchszeitraumes angefallen sind.“

**Materialien und Rechtsprechung:** OGH 10ObS146/17v (RS0132593, ECLI:AT:OGH0002:2018:RS0132593; zuletzt 13. 12. 2022): »Die in den Gesetzesmaterialien vertretene Ansicht, dass eine Versäumung der in § 8 Abs 1 Z 2 Satz 3 KBGG genannten Frist dazu führen solle, dass in einem zur Bekämpfung eines Rückforderungsverfahrens gemäß § 31 Abs 2 Satz 2 KBGG eingeleiteten Sozialgerichtsverfahren kein Zuordnungsnachweis erbracht werden könne, findet im Wortlaut des § 24 KBGG keine Deckung.«

**Modell:** `zuordnungNachweisBeachtlich` kennt beide Lesarten (`Auslegung.wortlaut`: nur der fristgerechte Nachweis zählt, `Auslegung.rechtsprechung`: im gerichtlichen Rückforderungsverfahren zählt auch der verspätete); `lesarten_zuordnungsnachweis` zeigt den Unterschied. Die Rückforderung (§ 31) selbst ist nicht Teil dieses Moduls.

## Befunde

* **Zuschläge je Art der Einkünfte (`faktorProzent`, `faktoren_je_art`):** nichtselbständige Einkünfte und völkerrechtlich
  steuerbefreite Bezüge 130 %, Leistungen aus der Arbeitslosenversicherung 115 %, sonstige Bezüge und dem Wochengeld gleichartige
  Leistungen 0 % (außer Ansatz).
* **Jahresbetrag (`jahresbetrag_beispiele`):** Die Summe wird durch die Zahl der Anspruchsmonate geteilt und mit zwölf vervielfacht;
  ohne Anspruchsmonat gibt es keinen Jahresbetrag (`none`, nicht 0). Ein Kalendermonat zählt nur, wenn der Anspruch den ganzen Monat
  bestand (`anspruchsmonate_beispiele`).
* **Verzicht (`verzicht_ohne_ansatz`):** Einkünfte, die während eines Verzichts erzielt werden, bleiben außer Ansatz.
* **Andere Einkünfte (`andere_einkuenfte_beispiele`, `nachweis_frist_grenzfaelle`):** Einkünfte aus Betätigungen mit Pflichtbeiträgen
  in der Sozialversicherung werden um 30 % erhöht; wird bis zum Ablauf des zweiten Folgejahres nachgewiesen, zählen nur die
  Einkünfte im Anspruchszeitraum, umgerechnet auf ein Jahr. Das Ende des zweiten Folgejahres ist noch fristgerecht, das dritte Folgejahr nicht.
* **Einschleifung (`einschleifung_beispiele`, `einschleifung_nie_mehr_als_gebuehrt`):** Das gebührende Kinderbetreuungsgeld
  verringert sich um den übersteigenden Betrag, nie unter 0.
* **Beihilfe (`beihilfe_einschleifung_beispiele`):** Bei Überschreiten beider Grenzen um höchstens 15 % verringert sich die Beihilfe
  um die Summe der übersteigenden Beträge; genau 15 % über der Grenze ist noch Kürzung, mehr als 15 % bei auch nur einer Grenze
  verlangt die ganze Beihilfe zurück.
* **Individueller Grenzbetrag (`individueller_grenzbetrag_beispiele`):** 60 % des Gesamtbetrags aus dem Einkommensteuerbescheid des
  letzten Kalenderjahres ohne Kinderbetreuungsgeld (höchstens das dritte Kalenderjahr vor der Geburt); ohne Bescheid nach drei
  Jahren ab Bezugsbeginn gilt 18 000 Euro, vorher ist der Wert noch nicht bestimmbar (`none`).
* **Änderung des Bescheids (`bescheid_aenderung_beachtlich`):** wirkt nur, wenn sie ausdrücklich bis zum Ende des Bezugs verlangt wird
  oder eine Prüfung von Amts wegen ergibt, dass kein überwiegendes Verschulden der Behörde vorliegt.
* **Zum Mutationstest:** (a) Das Vertauschen der Argumente von `Wertung.und` in `bescheidAenderungBeachtlich` ändert nichts, weil die
  Kleene-Verknüpfung kommutativ ist (`AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.wertung_und_kommutativ`); der
  Mutant ist äquivalent. (b) `anspruchsmonate_beispiele` hat keinen brechenden Mutanten, weil für `anspruchsmonate` und
  `summeAngesetztCent` das Werkzeug keine typgültige Änderung erzeugt; von Hand geprüft: Zählen aller Monate, Verneinen des Filters
  und `max` statt Summe brechen die Sätze `anspruchsmonate_beispiele`, `gesamtbetrag_beispiele` und `summe_angesetzt_beispiel`.

**Annahmen:** (1) Beträge in Cent; Zuschläge und Anteile werden ganzzahlig (abgerundet) gerechnet, die Reihenfolge Zuschlag,
dann Umrechnung auf das Jahr; das Gesetz gibt die Rundung nicht vor. (2) Die Zuordnung der Einkünfte zum Anspruchszeitraum nach § 19
EStG 1988 (Zufluss) ist Eingabe. (3) Die Kalenderjahre in `relevantesJahr` sind Zahlen; „maximal“ das drittvorangegangene Kalenderjahr
ist so gelesen, dass nicht weiter zurückgegangen wird. (4) Die Grenzbeträge der Beihilfe (8 600 Euro, 18 000 Euro) sind die Zahlen
des Gesetzestextes (§ 9 Abs 3, § 12).

## Nicht modelliert

* § 8 Abs 1 Satz 1 verweist für die Arten der Einkünfte auf § 2 Abs 3 Z 1 bis 4 EStG 1988; die Einkunftsarten selbst sind in
  `Art` und `AndereEinkuenfte` nur nach ihrer Behandlung im KBGG unterschieden, die steuerliche Ermittlung steht im EStG.
* Die Zahlung und Verrechnung der Rückforderung (§ 31 KBGG, anderes Paket) und die Bescheidwirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 8a, 8b KBGG, OGH RS0125539, RS0124063, RS0132947, RS0132593, RS0134060, RS0129025, RS0132709, RS0127796, RS0133757 | `lesarten_zuordnungsnachweis`, `beihilfe_einschleifung_beispiele`, `einschleifung_nie_mehr_als_gebuehrt`, `individueller_grenzbetrag_beispiele`, `bescheid_aenderung_beachtlich`

namespace AustrianLawLean.KBGG.MassgeblicheEinkuenfte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (Auslegung)

/-! ## Gesamtbetrag der maßgeblichen Einkünfte (§ 8) -/

/-- Art eines Postens bei den Einkünften aus nichtselbständiger Arbeit (§ 8 Abs 1 Z 1).
    @key p8/abs1/satz1 -/
inductive Art where
  /-- Einkünfte aus nichtselbständiger Arbeit (§ 25 EStG 1988): Zuschlag 30 % (Z 1 Satz 3). @key p8/abs1/z1/satz1
      @key p8/abs1/z1/satz3 -/
  | nichtselbstaendig
  /-- Sonstige Bezüge im Sinn des § 67 EStG 1988: außer Ansatz (Z 1 Satz 2). -/
  | sonstigerBezug
  /-- Leistungen aus der Arbeitslosenversicherung: gelten als Einkünfte aus nichtselbständiger Arbeit, Zuschlag 15 % (Z 1 Satz 5). -/
  | arbeitslosenversicherung
  /-- Dem Wochengeld gleichartige Leistungen: außer Ansatz (Z 1 Satz 6). -/
  | wochengeldGleichartig
  /-- Auf Grund völkerrechtlicher Verträge steuerbefreite Einkünfte und Bezüge nach Art 9 des Abgeordnetenstatuts des
      Europäischen Parlaments: wie steuerpflichtige Einkünfte (Z 1 Satz 7). -/
  | voelkerrechtlichSteuerbefreit
  deriving DecidableEq, Repr

/-- Faktor in Prozent, mit dem ein Posten angesetzt wird: 130, 115 oder 0 (außer Ansatz).
    @key p8/abs1/z1/satz2
    @key p8/abs1/z1/satz5
    @key p8/abs1/z1/satz6
    @key p8/abs1/z1/satz7 -/
def faktorProzent : Art → Nat
  | .nichtselbstaendig => 130
  | .sonstigerBezug => 0
  | .arbeitslosenversicherung => 115
  | .wochengeldGleichartig => 0
  | .voelkerrechtlichSteuerbefreit => 130

/-- Befund: Die Faktoren je Art. -/
theorem faktoren_je_art :
    faktorProzent .nichtselbstaendig = 130 ∧ faktorProzent .sonstigerBezug = 0 ∧
    faktorProzent .arbeitslosenversicherung = 115 ∧ faktorProzent .wochengeldGleichartig = 0 ∧
    faktorProzent .voelkerrechtlichSteuerbefreit = 130 := by decide

/-- Ein Posten: Art, Betrag in Cent (dem Anspruchszeitraum nach § 19 EStG 1988 zugeordnet) und ob er während eines Verzichts
    erzielt wurde. -/
structure Posten where
  /-- Art des Postens. -/
  art : Art
  /-- Betrag in Cent. -/
  betragCent : Nat
  /-- Der Betrag wurde während der Dauer eines Verzichts erzielt (§ 8 Abs 2). -/
  waehrendVerzicht : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 1 Satz 2, 3, 5 bis 7 und Abs 2: Betrag eines Postens nach Zuschlag, abgerundet; während eines Verzichts erzielte
    Einkünfte bleiben außer Ansatz.
    @key p8/abs2 -/
def Posten.angesetztCent (p : Posten) : Nat :=
  if p.waehrendVerzicht then 0 else p.betragCent * faktorProzent p.art / 100

/-- Summe der angesetzten Posten in Cent (vor der Umrechnung auf das Jahr). -/
def summeAngesetztCent (ps : List Posten) : Nat := (ps.map Posten.angesetztCent).sum

/-- Ein Kalendermonat zählt nur, wenn der Anspruch auf Auszahlung für den ganzen Monat besteht; Zahl der Anspruchsmonate.
    @key p8/abs1/z1/satz4 -/
def anspruchsmonate (ganzerMonatMitAnspruch : List Bool) : Nat := (ganzerMonatMitAnspruch.filter id).length

/-- § 8 Abs 1 Z 1 Satz 3: Umrechnung auf einen Jahresbetrag: durch die Zahl der Anspruchsmonate teilen, mit zwölf vervielfachen;
    ohne Anspruchsmonat gibt es keinen Jahresbetrag. -/
def jahresbetrag (betragCent monate : Nat) : Option Nat :=
  if monate = 0 then none else some (betragCent * 12 / monate)

/-- Befund: Zahl der Monate und Umrechnung (6 Monate: Verdopplung; 12 Monate: unverändert; kein Monat: kein Betrag); nur ganze
    Monate zählen. -/
theorem anspruchsmonate_beispiele :
    anspruchsmonate [true, true, false, true] = 3 ∧ anspruchsmonate [] = 0 ∧ anspruchsmonate [false, false] = 0 := by decide

/-- Befund: Beispiele zur Umrechnung. -/
theorem jahresbetrag_beispiele :
    jahresbetrag 100000 6 = some 200000 ∧ jahresbetrag 100000 12 = some 100000 ∧ jahresbetrag 100000 0 = none ∧
    jahresbetrag 100000 1 = some 1200000 ∧ jahresbetrag 0 5 = some 0 := by decide

/-- Befund (§ 8 Abs 2): Posten während eines Verzichts bleiben außer Ansatz; sonstige Bezüge, Wochengeld und sonst nichts; die
    übrigen Arten werden mit ihrem Faktor angesetzt (130 Prozent von 1 000 Euro sind 1 300 Euro). -/
theorem verzicht_ohne_ansatz :
    Posten.angesetztCent ⟨.nichtselbstaendig, 100000, true⟩ = 0 ∧
    Posten.angesetztCent ⟨.nichtselbstaendig, 100000, false⟩ = 130000 ∧
    Posten.angesetztCent ⟨.arbeitslosenversicherung, 100000, false⟩ = 115000 ∧
    Posten.angesetztCent ⟨.sonstigerBezug, 100000, false⟩ = 0 ∧
    Posten.angesetztCent ⟨.wochengeldGleichartig, 100000, false⟩ = 0 ∧
    Posten.angesetztCent ⟨.voelkerrechtlichSteuerbefreit, 100000, false⟩ = 130000 ∧
    Posten.angesetztCent ⟨.nichtselbstaendig, 1, false⟩ = 1 := by decide

/-- Befund: Die Summe zählt jeden Posten mit seinem Faktor. -/
theorem summe_angesetzt_beispiel :
    summeAngesetztCent [⟨.nichtselbstaendig, 100000, false⟩, ⟨.arbeitslosenversicherung, 100000, false⟩,
      ⟨.sonstigerBezug, 5000000, false⟩, ⟨.nichtselbstaendig, 100000, true⟩] = 245000 ∧
    summeAngesetztCent [] = 0 := by decide

/-- Andere maßgebliche Einkünfte (§§ 21 bis 23 EStG 1988). -/
structure AndereEinkuenfte where
  /-- Betrag, der in die Ermittlung des Einkommens des Kalenderjahres eingeht, in Cent. -/
  betragKalenderjahrCent : Nat
  /-- Davon während des Anspruchszeitraums angefallen (nur mit rechtzeitigem Nachweis maßgeblich), in Cent. -/
  betragImAnspruchszeitraumCent : Nat
  /-- Die Einkünfte stammen aus Betätigungen, die Grundlage für Pflichtbeiträge in der gesetzlichen Sozialversicherung sind. -/
  sozialversicherungspflichtig : Bool
  /-- Davon während der Dauer eines Verzichts erzielt, in Cent (§ 8 Abs 2); wird von beiden Beträgen abgezogen. -/
  waehrendVerzichtCent : Nat
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Z 2 Satz 3: Der Nachweis ist fristgerecht, wenn er bis zum Ablauf des zweiten auf das Kalenderjahr folgenden
    Kalenderjahres erbracht wird.
    @key p8/abs1/z2/satz3 -/
def nachweisFristgerecht (kalenderjahr nachweisJahr : Nat) : Bool := decide (nachweisJahr ≤ kalenderjahr + 2)

/-- Befund: Das zweite Folgejahr ist noch fristgerecht, das dritte nicht. -/
theorem nachweis_frist_grenzfaelle :
    nachweisFristgerecht 2025 2027 = true ∧ nachweisFristgerecht 2025 2028 = false ∧ nachweisFristgerecht 2025 2025 = true := by
  decide

/-- Beachtlichkeit des Zuordnungsnachweises: Nach dem Wortlaut (und den Materialien) zählt nur der fristgerechte; nach OGH
    RS0132593 zählt im gerichtlichen Verfahren über die Rückforderung (§ 31 Abs 2 Satz 2) auch der verspätete. -/
def zuordnungNachweisBeachtlich (a : Auslegung) (fristgerecht imGerichtlichenRueckforderungsverfahren : Bool) : Bool :=
  match a with
  | .wortlaut => fristgerecht
  | .rechtsprechung => fristgerecht || imGerichtlichenRueckforderungsverfahren

/-- Befund (Spannung): Ein verspäteter Nachweis zählt im Rückforderungsverfahren nach der Rechtsprechung, nach dem Wortlaut nicht;
    außerhalb des gerichtlichen Verfahrens bleibt es bei der Frist. -/
theorem lesarten_zuordnungsnachweis :
    zuordnungNachweisBeachtlich .wortlaut false true = false ∧ zuordnungNachweisBeachtlich .rechtsprechung false true = true ∧
    zuordnungNachweisBeachtlich .rechtsprechung false false = false ∧ zuordnungNachweisBeachtlich .wortlaut true false = true ∧
    zuordnungNachweisBeachtlich .rechtsprechung true false = true := by decide

/-- § 8 Abs 1 Z 2 Satz 1 bis 4: Maßgeblicher Betrag der anderen Einkünfte in Cent: um 30 % erhöht, wenn sozialversicherungspflichtig
    (Satz 2); mit beachtlichem Nachweis (Satz 3) nur der Betrag im Anspruchszeitraum, auf ein Jahr umgerechnet (Satz 4), sonst der
    Betrag des Kalenderjahres (Satz 1). `none`: Der Nachweis verlangt Anspruchsmonate, es gibt keine.
    @key p8/abs1/z2/satz1
    @key p8/abs1/z2/satz2
    Einkünfte während eines Verzichts bleiben auch hier außer Ansatz (§ 8 Abs 2, `waehrendVerzichtCent`).
    @key p8/abs1/z2/satz4 -/
def andereEinkuenfteMassgeblich (e : AndereEinkuenfte) (nachweisBeachtlich : Bool) (monate : Nat) : Option Nat :=
  let zuschlag : Nat → Nat := fun x => if e.sozialversicherungspflichtig then x * 130 / 100 else x
  if nachweisBeachtlich then jahresbetrag (zuschlag (e.betragImAnspruchszeitraumCent - e.waehrendVerzichtCent)) monate
  else some (zuschlag (e.betragKalenderjahrCent - e.waehrendVerzichtCent))

/-- Befund: Mit Zuschlag, mit und ohne Nachweis. -/
theorem andere_einkuenfte_beispiele :
    andereEinkuenfteMassgeblich ⟨1200000, 300000, true, 0⟩ false 3 = some 1560000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, false, 0⟩ false 3 = some 1200000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, false, 0⟩ true 3 = some 1200000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, true, 0⟩ true 3 = some 1560000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, true, 0⟩ true 0 = none ∧
    andereEinkuenfteMassgeblich ⟨1200000, 100000, false, 0⟩ true 6 = some 200000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, false, 200000⟩ false 3 = some 1000000 ∧
    andereEinkuenfteMassgeblich ⟨1200000, 300000, true, 100000⟩ true 3 = some 1040000 ∧
    andereEinkuenfteMassgeblich ⟨100000, 0, false, 300000⟩ false 3 = some 0 := by decide

/-- § 8 Abs 1 Satz 2: Gesamtbetrag der maßgeblichen Einkünfte in Cent: nichtselbständige Posten, umgerechnet auf das Jahr
    (Z 1), plus andere Einkünfte (Z 2). `none`, wenn ein Jahresbetrag verlangt wird, aber kein Anspruchsmonat besteht.
    @key p8/abs1/satz2 -/
def gesamtbetragCent (ps : List Posten) (ganzerMonatMitAnspruch : List Bool) (andere : AndereEinkuenfte)
    (nachweisBeachtlich : Bool) : Option Nat :=
  let monate := anspruchsmonate ganzerMonatMitAnspruch
  match jahresbetrag (summeAngesetztCent ps) monate, andereEinkuenfteMassgeblich andere nachweisBeachtlich monate with
  | some a, some b => some (a + b)
  | _, _ => none

/-- Befund: Zwei Anspruchsmonate mit 1 000 Euro nichtselbständig ergeben 1 300 Euro mal sechs; ohne Anspruchsmonat kein Gesamtbetrag. -/
theorem gesamtbetrag_beispiele :
    gesamtbetragCent [⟨.nichtselbstaendig, 100000, false⟩] [true, true] ⟨0, 0, false, 0⟩ false = some 780000 ∧
    gesamtbetragCent [⟨.nichtselbstaendig, 100000, false⟩] [true, true] ⟨200000, 0, false, 0⟩ false = some 980000 ∧
    gesamtbetragCent [⟨.nichtselbstaendig, 100000, false⟩] [] ⟨0, 0, false, 0⟩ false = none := by decide

/-! ## Einschleifregelung (§ 8a) -/

/-- § 8a Abs 1: Übersteigt der Gesamtbetrag den Grenzbetrag, verringert sich das für das Kalenderjahr gebührende Kinderbetreuungsgeld
    um den übersteigenden Betrag (alles in Cent), nicht unter 0.
    @key p8a/abs1 -/
def einschleifung (gebuehrtCent gesamtbetragCent grenzbetragCent : Nat) : Nat :=
  gebuehrtCent - (gesamtbetragCent - grenzbetragCent)

/-- Befund: Beispiele und Grenzfälle. -/
theorem einschleifung_beispiele :
    einschleifung 1000000 1800000 1800000 = 1000000 ∧ einschleifung 1000000 1800001 1800000 = 999999 ∧
    einschleifung 1000000 1900000 1800000 = 900000 ∧ einschleifung 1000000 3000000 1800000 = 0 ∧
    einschleifung 1000000 100 1800000 = 1000000 := by decide

/-- Befund: Die Einschleifung erhöht nie. -/
theorem einschleifung_nie_mehr_als_gebuehrt (g e b : Nat) : einschleifung g e b ≤ g := by
  unfold einschleifung; omega

/-- Befund (OGH RS0133757): Bei mehreren Kindern im selben Kalenderjahr wird der Überschreitungsbetrag nur einmal abgezogen, von
    der Summe der gebührenden Beträge; der Abzug wird nicht je Kind wiederholt. -/
def einschleifungMehrereKinder (gebuehrtJeKind : List Nat) (gesamtbetragCent grenzbetragCent : Nat) : Nat :=
  einschleifung gebuehrtJeKind.sum gesamtbetragCent grenzbetragCent

/-- Befund: Zwei Kinder mit je 500 000 Cent und 100 000 Cent Überschreitung: 900 000 Cent, nicht 800 000. -/
theorem einschleifung_mehrere_kinder_einmal :
    einschleifungMehrereKinder [500000, 500000] 1900000 1800000 = 900000 ∧
    einschleifungMehrereKinder [500000, 500000] 1800000 1800000 = 1000000 ∧ einschleifungMehrereKinder [] 1900000 1800000 = 0 := by
  decide

/-- Grenzbetrag der Beihilfe nach § 9 Abs 3: 8 600 Euro in Cent (eigene Einkünfte). -/
def beihilfeGrenzeEigenCent : Nat := 860000

/-- Freigrenze nach § 12: 18 000 Euro in Cent (Einkünfte des Ehegatten oder Partners). -/
def beihilfeGrenzePartnerCent : Nat := 1800000

/-- Ist ein Betrag höchstens 15 % über der Grenze? -/
def hoechstens15ProzentUeber (betragCent grenzeCent : Nat) : Bool := decide (betragCent * 100 ≤ grenzeCent * 115)

/-- § 8a Abs 2: Beihilfe nach Einschleifung in Cent (was behalten werden darf). Das ist die nachträgliche Kürzung nach der
    Jahresberechnung der Einkünfte; die Prüfung der Voraussetzungen beim Antrag, die bei mehr als 8 600 Euro eigenen Einkünften
    den Anspruch verneint (§ 9 Abs 3), ist `Beihilfe.beihilfe`. Beide beantworten verschiedene Fragen und sind nicht verbunden:
    der Text sagt nicht, auf welche Einkünfte § 9 Abs 3 beim Antrag abstellt, bevor das Jahr abgerechnet ist. Werden beide Grenzbeträge jeweils um nicht mehr als
    15 % überstiegen, verringert sich die Beihilfe um die Summe der übersteigenden Beträge (nicht unter 0), bei mehr als 15 % bei
    auch nur einer Grenze ist die gesamte Beihilfe zurückzuzahlen (also 0 behalten).
    @key p8a/abs2/satz1
    @key p8a/abs2/satz2 -/
def beihilfeNachEinschleifung (beihilfeJahrCent eigeneEinkuenfteCent partnerEinkuenfteCent : Nat) : Nat :=
  if hoechstens15ProzentUeber eigeneEinkuenfteCent beihilfeGrenzeEigenCent &&
      hoechstens15ProzentUeber partnerEinkuenfteCent beihilfeGrenzePartnerCent then
    beihilfeJahrCent - ((eigeneEinkuenfteCent - beihilfeGrenzeEigenCent) + (partnerEinkuenfteCent - beihilfeGrenzePartnerCent))
  else 0

/-- Befund: Unter den Grenzen unverändert; genau 15 % über der eigenen Grenze (989 000 Cent) ist noch Kürzung, ein Cent mehr
    verlangt die ganze Beihilfe zurück; die Kürzungen beider Grenzen werden addiert. -/
theorem beihilfe_einschleifung_beispiele :
    beihilfeNachEinschleifung 221190 860000 1800000 = 221190 ∧
    beihilfeNachEinschleifung 221190 860001 1800000 = 221189 ∧
    beihilfeNachEinschleifung 221190 860000 1800002 = 221188 ∧
    beihilfeNachEinschleifung 221190 860100 1800100 = 220990 ∧
    beihilfeNachEinschleifung 221190 989000 1800000 = 92190 ∧
    beihilfeNachEinschleifung 221190 989001 1800000 = 0 ∧
    beihilfeNachEinschleifung 221190 860000 2070000 = 0 ∧
    beihilfeNachEinschleifung 221190 860000 2069999 = 0 ∧
    beihilfeNachEinschleifung 100 989000 1800000 = 0 ∧
    beihilfeNachEinschleifung 1000000 860000 2070000 = 730000 ∧ beihilfeNachEinschleifung 1000000 860000 2070001 = 0 ∧
    beihilfeNachEinschleifung 1000000 989000 1800000 = 871000 ∧ beihilfeNachEinschleifung 1000000 989001 1800000 = 0 := by decide

/-- Befund: Die Beihilfe nach Einschleifung ist nie höher als die bezogene. -/
theorem beihilfe_einschleifung_nie_mehr (b e p : Nat) : beihilfeNachEinschleifung b e p ≤ b := by
  unfold beihilfeNachEinschleifung
  split <;> omega

/-! ## Individueller Grenzbetrag (§ 8b) -/

/-- § 8b Abs 1 Z 1 Satz 1: Relevantes Kalenderjahr: das letzte Kalenderjahr vor der Geburt, in dem kein Kinderbetreuungsgeld bezogen
    wurde, höchstens (also frühestens) das drittvorangegangene Kalenderjahr.
    @key p8b/abs1/z1/satz1 -/
def relevantesJahr (geburtsjahr : Nat) (kinderbetreuungsgeldImJahr : Nat → Bool) : Nat :=
  if !kinderbetreuungsgeldImJahr (geburtsjahr - 1) then geburtsjahr - 1
  else if !kinderbetreuungsgeldImJahr (geburtsjahr - 2) then geburtsjahr - 2
  else geburtsjahr - 3

/-- Befund: Das erste Vorjahr ohne Bezug; sonst das zweite; sonst (auch wenn alle Bezug hatten) das dritte. -/
theorem relevantes_jahr_beispiele :
    relevantesJahr 2026 (fun _ => false) = 2025 ∧ relevantesJahr 2026 (fun j => decide (j = 2025)) = 2024 ∧
    relevantesJahr 2026 (fun j => decide (j = 2025 ∨ j = 2024)) = 2023 ∧ relevantesJahr 2026 (fun _ => true) = 2023 := by decide

/-- § 8b Abs 1 Satz 1 bis 2: Individueller Grenzbetrag in Cent: 60 % des Gesamtbetrags der maßgeblichen Einkünfte, der aus dem
    Einkommensteuerbescheid hervorgeht (`bescheidGesamtbetragCent`: der zur Antragstellung geltende, ersatzweise der erste erlassene).
    Ohne Bescheid: nach Ablauf von drei Jahren ab Bezugsbeginn gilt der absolute Grenzbetrag von 18 000 Euro (Abs 2 Satz 2), vorher
    ist der Wert noch nicht bestimmbar (`none`).
    @key p8b/abs1/satz1
    @key p8b/abs1/z1/satz2
    @key p8b/abs2/satz2 -/
def individuellerGrenzbetragCent (bescheidGesamtbetragCent : Option Nat) (jahreSeitBezugsbeginn : Nat) : Option Nat :=
  match bescheidGesamtbetragCent with
  | some g => some (g * 60 / 100)
  | none => if 3 ≤ jahreSeitBezugsbeginn then some 1800000 else none

/-- Befund: 60 Prozent; kein Bescheid: vor drei Jahren offen (`none`), ab drei Jahren 18 000 Euro. -/
theorem individueller_grenzbetrag_beispiele :
    individuellerGrenzbetragCent (some 3000000) 0 = some 1800000 ∧ individuellerGrenzbetragCent (some 4000000) 0 = some 2400000 ∧
    individuellerGrenzbetragCent none 2 = none ∧ individuellerGrenzbetragCent none 3 = some 1800000 ∧
    individuellerGrenzbetragCent (some 0) 5 = some 0 := by decide

/-- § 8b Abs 1 Z 1 Satz 3 bis 7 und Z 2 Satz 2: Gesamtbetrag aus dem Bescheid wird wie nach § 8 mit denselben Faktoren angesetzt
    (sonstige Bezüge und Wochengeld außer Ansatz, 130 Prozent, 115 Prozent bei Arbeitslosenversicherung), ohne Umrechnung auf ein
    Jahr, andere Einkünfte mit 30 Prozent bei Pflichtbeiträgen.
    @key p8b/abs1/satz2
    @key p8b/abs1/z1/satz3
    @key p8b/abs1/z1/satz4
    @key p8b/abs1/z1/satz5
    @key p8b/abs1/z1/satz6
    @key p8b/abs1/z1/satz7
    @key p8b/abs1/z2/satz1
    @key p8b/abs1/z2/satz2 -/
def bescheidGesamtbetragCent (ps : List Posten) (andere : AndereEinkuenfte) : Nat :=
  summeAngesetztCent ps +
    (if andere.sozialversicherungspflichtig then andere.betragKalenderjahrCent * 130 / 100 else andere.betragKalenderjahrCent)

/-- Befund: 2 000 Euro nichtselbständig mit sonstigem Bezug von 500 Euro und andere Einkünfte 1 000 Euro (Pflichtbeiträge):
    2 600 Euro plus 1 300 Euro; daraus 60 Prozent. -/
theorem bescheid_gesamtbetrag_beispiel :
    bescheidGesamtbetragCent [⟨.nichtselbstaendig, 200000, false⟩, ⟨.sonstigerBezug, 50000, false⟩] ⟨100000, 0, true, 0⟩ = 390000 ∧
    individuellerGrenzbetragCent (some (bescheidGesamtbetragCent [⟨.nichtselbstaendig, 200000, false⟩] ⟨100000, 0, false, 0⟩)) 0 =
      some 216000 := by decide

/-- § 8b Abs 2 Satz 1: Spätere Abänderungen und Aufhebungen des Einkommensteuerbescheids wirken sich nur aus, wenn dies bis zum Ende
    des Leistungsbezugs ausdrücklich verlangt wird oder eine von Amts wegen eingeleitete Überprüfung ergibt, dass die Änderung
    nicht auf ein überwiegendes Verschulden der Abgabenbehörde zurückzuführen ist (`ueberwiegendesVerschuldenBehoerde`: Wertung).
    @key p8b/abs2/satz1 -/
def bescheidAenderungBeachtlich (verlangtBisEndeBezug amtswegigeUeberpruefung : Bool)
    (ueberwiegendesVerschuldenBehoerde : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool verlangtBisEndeBezug)
    (Wertung.und (Wertung.ofBool amtswegigeUeberpruefung) (Wertung.nicht ueberwiegendesVerschuldenBehoerde))

/-- Befund: Ausdrückliches Verlangen genügt für sich; ohne Verlangen kommt es auf die Prüfung von Amts wegen und das Verschulden an. -/
theorem bescheid_aenderung_beachtlich :
    bescheidAenderungBeachtlich true false .ja = .ja ∧ bescheidAenderungBeachtlich true false .offen = .ja ∧
    bescheidAenderungBeachtlich false true .nein = .ja ∧ bescheidAenderungBeachtlich false true .ja = .nein ∧
    bescheidAenderungBeachtlich false true .offen = .offen ∧ bescheidAenderungBeachtlich false false .nein = .nein := by decide

end AustrianLawLean.KBGG.MassgeblicheEinkuenfte
