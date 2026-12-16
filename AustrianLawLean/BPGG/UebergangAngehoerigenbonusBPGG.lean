import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.InkrafttretenBPGG
import AustrianLawLean.BPGG.Uebergang1993BPGG
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen 2023: Erschwerniszuschlag, Angehörigenbonus und Datenübermittlung (§§ 48g, 48h BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 48g (`NOR40257212`), § 48h (`NOR40257213`).

Das Modul erfasst die Übergangsbestimmungen zu den Novellen BGBl. I Nr. 129/2022 (Erhöhung des Zeitwerts für den Erschwerniszuschlag zum 1. Jänner 2023, Abs 1 bis 6) und BGBl. I Nr. 213/2022 (Angehörigenbonus nach §§ 21g und 21h ab 1. Juli 2023: frühester Anspruchsbeginn, Auszahlung, Verordnung, Vorrang, Abs 7 bis 9) sowie die Datenübermittlungen für den Angehörigenbonus (§ 48g Abs 10 bis 13, § 48h): die Statistikdaten des Dachverbands, die Daten der Auszahlungsstellen und der Abgabenbehörden, deren Zweckbindung und die Verordnung über Verfahren und Zeitpunkt der Übermittlung. Die Voraussetzungen und Beträge des Angehörigenbonus selbst (§§ 21g und 21h) stehen in einem Modul eines anderen Pakets und werden hier nicht wiederholt. Die Bausteine kommen aus `AustrianLawLean.BPGG.Uebergang1993BPGG`.

Stichtage: 31. Dezember 2022 und 1. Jänner 2023 (Abs 1 bis 6), 30. Juni und 1. Juli 2023 (Abs 7), 31. Dezember 2023 (Frist für Anträge nach Abs 2 und für die Verordnungen nach Abs 7, Abs 13 und § 48h Abs 5); jeweils mit dem Tag davor, dem Tag selbst und dem Tag danach. Die Datenarten sind als Listen mit Kurzbezeichnungen abgebildet, nicht als Wortlaut; der Wortlaut steht in den Zitaten. Verfahrensfristen nach § 24 BPGG kommen nicht vor.

Zitate:
* **§ 48g BPGG:**
  * § 48g Abs 1: „Personen, bei denen zum 31. Dezember 2022 bei der Beurteilung des Pflegebedarfes ein Erschwerniszuschlag nach § 4 Abs. 5 dieses Bundesgesetzes rechtskräftig berücksichtigt wurde und die durch die Erhöhung des Zeitwertes für den Erschwerniszuschlag in § 1 Abs. 6 der Einstufungsverordnung, BGBl. II Nr. 469/2008, in der jeweils geltenden Fassung, die Anspruchsvoraussetzungen für ein Pflegegeld einer höheren Stufe erfüllen, gebührt ab 1. Jänner 2023 das Pflegegeld der höheren Stufe.“
  * § 48g Abs 2 Satz 1: „Die Neubemessung des Pflegegeldes ist grundsätzlich ohne neuerliche ärztliche oder pflegerische Begutachtung, ausgenommen der Fälle, in denen ein qualitatives Zusatzerfordernis der Pflegegeldstufen 5 bis 7 (§ 4 Abs. 2 dieses Bundesgesetzes) zu beurteilen ist, von Amts wegen oder auf Antrag vorzunehmen.“
  * § 48g Abs 2 Satz 2: „Erfolgt die Antragstellung bis zum 31. Dezember 2023 und liegen die Voraussetzungen für ein Pflegegeld einer höheren Stufe durch die Erhöhung des Zeitwertes für den Erschwerniszuschlag vor, gebührt das höhere Pflegegeld ab 1. Jänner 2023. Über die Neubemessung des Pflegegeldes sind Bescheide zu erlassen; § 25 Abs. 4 und § 27 Abs. 3 sind nicht anzuwenden.“
  * § 48g Abs 3: „Allen am 1. Jänner 2023 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung des Pflegegeldes sind für die Zeit bis zum 31. Dezember 2022 die bis zu diesem Zeitpunkt jeweils für die Beurteilung des Anspruches geltenden Bestimmungen dieses Bundesgesetzes und der Einstufungsverordnung zugrunde zu legen.“
  * § 48g Abs 4: „Die Neubemessung des Pflegegeldes aufgrund der nunmehrigen Änderung des § 7 ist von Amts wegen vorzunehmen; § 9 Abs. 5 Z 3 ist sinngemäß anzuwenden.“
  * § 48g Abs 5: „§ 21d Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 129/2022 ist auf alle am 1. Jänner 2023 noch nicht abgeschlossenen Verfahren anzuwenden.“
  * § 48g Abs 6: „Die Bestimmungen der Abs. 1 und 3 bis 5 gelten auch für gerichtliche Verfahren“
  * § 48g Abs 7 Satz 1: „Der Anspruch gemäß § 21g und § 21h dieses Bundesgesetzes besteht frühestens ab dem 1. Juli 2023. Auszahlungen durch den zuständigen Entscheidungsträger sind rückwirkend bis zum 1. Juli 2023 erst möglich, wenn die notwendigen technischen Voraussetzungen vorliegen.“
  * § 48g Abs 7 Satz 2: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz hat das Vorliegen dieser Voraussetzungen mit Verordnung festzustellen … .“
  * § 48g Abs 7 Satz 3: „Die entsprechende Verordnung kann vor dem Inkrafttreten dieses Bundesgesetzes erlassen werden, darf jedoch nicht vor diesem in Kraft treten und ist bis spätestens 31. Dezember 2023 zu erlassen.“
  * § 48g Abs 8: „Organisatorische und personelle Maßnahmen sowie Durchführungsmaßnahmen, die für die Vollziehung dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 213/2022 erforderlich sind, können von dem der Kundmachung des Bundesgesetzes BGBl. I Nr. 213/2022 folgenden Tag an gesetzt werden“
  * § 48g Abs 9: „Liegen die Voraussetzungen für einen Anspruch sowohl nach § 21g als auch nach § 21h für dieselbe pflegebedürftige Person vor, so geht der Anspruch nach § 21g vor.“
  * § 48g Abs 10 Satz 1: „Die zuständigen Entscheidungsträger nach § 21g und § 21h sind verpflichtet, dem Dachverband der Sozialversicherungsträger auf Verlangen folgende personenbezogene Daten zur automationsunterstützten Besorgung der Statistik des Angehörigenbonus im Einzelfall zu übermitteln:“
  * § 48g Abs 10 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 48g Abs 10 Z 1 lit a: „Name,“
  * § 48g Abs 10 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 48g Abs 10 Z 1 lit c: „Geburtsdatum,“
  * § 48g Abs 10 Z 1 lit d: „Geschlecht,“
  * § 48g Abs 10 Z 1 lit e: „Pflegegeldstufe,“
  * § 48g Abs 10 Z 1 lit f: „Adresse;“
  * § 48g Abs 10 Z 2 Satz 1: „personenbezogene Daten des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen:“
  * § 48g Abs 10 Z 2 lit a: „Name,“
  * § 48g Abs 10 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 48g Abs 10 Z 2 lit c: „Geburtsdatum,“
  * § 48g Abs 10 Z 2 lit d: „Geschlecht,“
  * § 48g Abs 10 Z 2 lit e: „Adresse,“
  * § 48g Abs 10 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 48g Abs 10 Z 2 lit g: „Vorliegen eines Angehörigenbonus nach § 21g BPGG;“
  * § 48g Abs 10 Z 3 Satz 1: „Verfahrensdaten:“
  * § 48g Abs 10 Z 3 lit a: „Entscheidungsträger,“
  * § 48g Abs 10 Z 3 lit b: „Anlassdatum bzw. altes Anlassdatum bei Antragverschiebung,“
  * § 48g Abs 10 Z 3 lit c: „Einlangsdatum,“
  * § 48g Abs 10 Z 3 lit d: „Anlassart,“
  * § 48g Abs 10 Z 3 lit e: „Erledigungsart,“
  * § 48g Abs 10 Z 3 lit f: „Erledigungsdatum,“
  * § 48g Abs 10 Z 3 lit g: „Ablehnungsgrund,“
  * § 48g Abs 10 Z 3 lit h: „Leistungsbeginn,“
  * § 48g Abs 10 Z 3 lit i: „Bescheiddatum der Erledigung bzw. Wegfall,“
  * § 48g Abs 10 Z 3 lit j: „Leistungsart,“
  * § 48g Abs 10 Z 3 lit k: „Wegfallgrund,“
  * § 48g Abs 10 Z 3 lit l: „Leistungsende,“
  * § 48g Abs 10 Z 3 lit m: „Anweisungsbeginn,“
  * § 48g Abs 10 Z 3 lit n: „Anweisungsende,“
  * § 48g Abs 10 Z 3 lit o: „Anweisungsbetrag.“
  * § 48g Abs 11 Satz 1: „Die für die Auszahlung der nach § 264 Abs. 5 ASVG anrechenbaren Leistungen zuständigen Stellen haben nach Maßgabe des Abs. 13 den Entscheidungsträgern nach § 21h Abs. 4 auf Anfrage folgende Daten des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen über das Kalenderjahr, welches der Antragstellung auf den Angehörigenbonus vorangeht, und für die folgenden Kalenderjahre, in denen Anspruch auf den Angehörigenbonus besteht, zu übermitteln:“
  * § 48g Abs 11 lit a: „die Bruttopension, den Ruhegenuss, den Versorgungsgenuss bzw. gleichwertige Leistungen;“
  * § 48g Abs 11 lit b: „den darin enthaltenen besonderen Steigerungsbetrag (§ 248 ASVG, § 141 GSVG bzw. § 132 BSVG) bzw. gleichwertige Leistungsbestandteile;“
  * § 48g Abs 11 lit c: „den Kinderzuschuss bzw. gleichwertige Leistungen;“
  * § 48g Abs 11 lit d: „die Ausgleichszulage, die Ergänzungszulage bzw. gleichwertige Leistungen;“
  * § 48g Abs 11 lit e: „den Ausgleichszulagenbonus / Pensionsbonus bzw. gleichwertige Leistungen;“
  * § 48g Abs 11 lit f: „die Abfertigung der Witwen(Witwer)pension und Abfindung bzw. gleichwertige Leistungen;“
  * § 48g Abs 11 lit g: „die wiederkehrenden Geldleistungen aus der Arbeitslosenversicherung sowie nach den Bestimmungen über die Arbeitsmarktförderung und die Sonderunterstützung;“
  * § 48g Abs 11 lit h: „die für die gemeinsame Versteuerung gemäß § 47 Abs. 3 bis 5 EStG zuständige Stelle;“
  * § 48g Abs 11 lit i: „die auszahlende Stelle einer Leistung, die vom Träger der Sozialversicherung oder der für die Auszahlung gleichwertiger Leistungen nach landesgesetzlichen oder bundesgesetzlichen Regelungen zuständigen Stelle gemäß § 47 Abs. 3 bis 5 EStG gemeinsam versteuert wird.“
  * § 48g Abs 12: „Die nach Abs. 11 übermittelten Daten dürfen nur zur Feststellung des Bestandes eines Angehörigenbonus nach § 21h dieses Bundesgesetzes verwendet werden.“
  * § 48g Abs 13 Satz 1: „Das Verfahren der Übermittlung und der Zeitpunkt der erstmaligen Übermittlung sind vom Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz nach Maßgabe der technischen und organisatorischen Möglichkeiten durch Verordnung zu bestimmen.“
  * § 48g Abs 13 Satz 2: „Die entsprechende Verordnung ist bis spätestens 31. Dezember 2023 zu erlassen.“
  * § 48g Abs 13 Satz 3: „(___________ Anm. 1: vgl. BGBl. II Nr. 335/2023)“
* **§ 48h BPGG:**
  * § 48h Abs 1 Satz 1: „Die Abgabenbehörden des Bundes haben nach Maßgabe des Abs. 5 den Entscheidungsträgern nach § 21h Abs. 4 auf Anfrage folgende Daten getrennt nach Dienstgebern zu übermitteln:“
  * § 48h Abs 1 Z 1 Satz 1: „folgende Lohnzetteldaten des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen über das Kalenderjahr, welches der Antragstellung auf den Angehörigenbonus vorangeht, und für die folgenden Kalenderjahre, in denen Anspruch auf den Angehörigenbonus besteht:“
  * § 48h Abs 1 Z 1 lit a: „die Art des Lohnzettels;“
  * § 48h Abs 1 Z 1 lit b: „die soziale Stellung;“
  * § 48h Abs 1 Z 1 lit c: „die Bruttobezüge (gemäß § 25 EStG 1988);“
  * § 48h Abs 1 Z 1 lit d: „die insgesamt für lohnsteuerpflichtige Einkommen einbehaltenen SV-Beiträge, die einbehaltene Kammerumlage, die einbehaltene Wohnbauförderung;“
  * § 48h Abs 1 Z 1 lit e Satz 1: „die einbehaltenen SV-Beiträge für Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen.“
  * § 48h Abs 1 Z 1 lit e Satz 2: „§ 67 Abs. 5 zweiter Teilstrich) sowie § 3 Abs. 1 Z 35, soweit steuerfrei bzw. mit festem Steuersatz versteuert;“
  * § 48h Abs 1 Z 1 lit f Satz 1: „die steuerfreien bzw. mit festen Sätzen versteuerten Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen.“
  * § 48h Abs 1 Z 1 lit f Satz 2: „§ 67 Abs. 5 zweiter Teilstrich), vor Abzug der SV-Beiträge;“
  * § 48h Abs 1 Z 1 lit g Satz 1: „die Lohnsteuer mit festen Sätzen gemäß § 67 Abs. 3 bis 8 (ausgen.“
  * § 48h Abs 1 Z 1 lit g Satz 2: „§ 67 Abs. 5 zweiter Teilstrich);“
  * § 48h Abs 1 Z 1 lit h: „die insgesamt einbehaltene Lohnsteuer.“
  * § 48h Abs 1 Z 2: „die Einkünfte aus Land- und Forstwirtschaft, selbständiger Arbeit und aus Gewerbebetrieb (§§ 21, 22 und 23 EStG 1988) sowie die Einkommensteuer, die anrechenbare Lohnsteuer, die Rundung gem. § 39 Abs. 3 EStG 1988 und die festgesetzte Einkommensteuer des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen für das letzte Kalenderjahr, für das ein rechtskräftiger Einkommensteuerbescheid vorliegt und für die folgenden Kalenderjahre, in denen Anspruch auf den Angehörigenbonus besteht.“
  * § 48h Abs 2: „Die nach Abs. 1 übermittelten Daten dürfen nur zur Feststellung des Bestandes eines Angehörigenbonus nach § 21h dieses Bundesgesetzes verwendet werden.“
  * § 48h Abs 3: „Die Abgabenbehörden des Bundes haben nach Maßgabe des Abs. 5 den Entscheidungsträgern nach § 21g Abs. 2 und § 21h Abs. 4 auf Anfrage die letztgültigen Kontodaten des pflegenden Angehörigen, soweit diese vorliegen, zu übermitteln.“
  * § 48h Abs 4: „Die nach Abs. 3 übermittelten Daten dürfen nur zum Zweck der Abwicklung und Auszahlung des Angehörigenbonus nach § 21g und § 21h dieses Bundesgesetzes verwendet werden.“
  * § 48h Abs 5 Satz 1: „Das Verfahren der Übermittlung und der Zeitpunkt der erstmaligen Übermittlung sind vom Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz nach Maßgabe der technischen und organisatorischen Möglichkeiten durch Verordnung zu bestimmen.“
  * § 48h Abs 5 Satz 2: „Die entsprechende Verordnung ist bis spätestens 31. Dezember 2023 zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 48g (0 Treffer), § 48h (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter ‚BPGG §48g‘ und ‚BPGG §48h‘ im RIS (Justiz) nichts verzeichnet ist; ob Rechtsprechung besteht, die anders zitiert, ist damit nicht geprüft. Es gibt keine Rechtssätze, die hier einzuordnen wären.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (keine Rechtsprechung abgerufen). Drei Wortlautfragen sind offen und stehen unter den Annahmen.

## Befunde

* **Rückwirkung nur bei Antrag bis Jahresende 2023 (`abs2_beispiele`):** Das höhere Pflegegeld wegen des höheren Zeitwerts gebührt ab 1. Jänner 2023, wenn der Antrag bis 31. Dezember 2023 gestellt wird; ein Antrag am 1. oder 2. Jänner 2024 ist im AVG-Zweig wegen der Fristverschiebung (31. Dezember 2023 Sonntag, 1. Jänner Feiertag) noch rechtzeitig, am 3. Jänner 2024 nicht mehr (kein Beginn bestimmt, nicht ‚kein Anspruch‘); im ASVG-Zweig ist er offen.
* **Angehörigenbonus frühestens ab 1. Juli 2023 (`abs7_beispiele`):** Was davor ‚beginnen‘ würde, wird auf den 1. Juli 2023 gehoben; die Auszahlung rückwirkend hängt von einer Verordnung ab. Der Wortlaut sagt nicht, was ohne Verordnung gilt: Das Modell liefert dann `offen` und nie `nein`.
* **Vorrang des § 21g (`vorrang_21g`):** Liegen die Voraussetzungen des § 21g vor, ist das Ergebnis § 21g, was auch § 21h sagt; ohne beide gibt die Norm nichts an.
* **Zweckbindung beidseitig (`zweckbindung_beispiele`):** Die Daten der Auszahlungsstellen und der Steuerdaten nur für den Bestand nach § 21h, die Kontodaten nur für Abwicklung und Auszahlung; jede andere Verwendung ist verboten (ausdrückliches ‚nur‘).
* **Übermittlungsjahre (`uebermittlungsjahre_beispiele`):** Immer das Vorjahr der Antragstellung, danach die Jahre mit Anspruch.
* **Fristen der Verordnungen (`abs7_beispiele`, `uebermittlungspflicht_beispiele`):** Die Verordnungen sind bis spätestens 31. Dezember 2023 zu erlassen; der 31. Dezember ist noch rechtzeitig. Welche Folge eine Verspätung hat, regelt keine der Normen.

## Annahmen

**Annahmen:**

* **Inkrafttreten des Bundesgesetzes (Abs 7 Satz 3):** ‚Dieses Bundesgesetz‘ meint hier das Gesetz BGBl. I Nr. 213/2022; seine hier genannten Bestimmungen treten nach § 49 Abs 34 mit 1. Juli 2023 in Kraft. Das Modell nimmt den 1. Juli 2023 als Tag, vor dem die Verordnung nicht in Kraft treten darf (`verordnungInKraftZulaessig`).
* **Auszahlung ohne Verordnung (Abs 7 Satz 1 und 2):** ‚Erst möglich, wenn die notwendigen technischen Voraussetzungen vorliegen‘ und ‚der Bundesminister hat das Vorliegen mit Verordnung festzustellen‘ lassen offen, ob die Auszahlung ohne Verordnung ausgeschlossen ist. Das Modell sagt nur `ja` mit Verordnung und sonst `offen` (`auszahlungMoeglich`).
* **Abschluss am 1. Jänner 2023 (Abs 3 und 5):** ‚Am 1. Jänner 2023 noch nicht rechtskräftig (Abs 3) bzw. abgeschlossen (Abs 5)‘ lässt die Rechtskraft an diesem Tag offen; das Modell liefert `offen`. Abs 5 sagt ‚abgeschlossen‘, Abs 3 ‚rechtskräftig abgeschlossen‘; beide verwenden denselben Abschlusstag.
* **Zeitwert (Abs 1):** Die Voraussetzungen der höheren Stufe nach der Erhöhung des Zeitwerts sind eine Wertung des Aufrufers; die Berechnung steht in anderen Modulen (Einstufung).
* **Datenarten:** Die Listen geben die Datenarten im Wortlaut der Litera wieder (ohne Satzzeichen am Ende); jedes Element steht im Doku-Kommentar in ‚…‘ und wird dort von `tools/zitate.py` gegen den RIS-Text geprüft; die Sätze prüfen Längen, Anfang, Ende und einzelne Stellen. Die Z 2 des § 48h Abs 1 (Einkünfte, Einkommensteuer usw.) ist nur als Regel für das Jahr des Bescheids abgebildet (`letztesJahrMitBescheid`); die Übermittlung ‚getrennt nach Dienstgebern‘ (Satz 1) und für ‚die folgenden Kalenderjahre, in denen Anspruch besteht‘ (Z 1; Abbildung nur über `uebermittlungsjahre`) ist nicht je Dienstgeber oder je Anspruchsjahr aufgelöst.
* **Antragsfrist (Abs 2 Satz 2):** ‚Bis zum 31. Dezember 2023‘ wird als Frist behandelt, wenn die Verfahrensordnung Fristen verschiebt (`Verfahren`, Kalender als Parameter); der 31. Dezember 2023 war ein Sonntag. Ob die Norm einen Stichtag ohne Verschiebung meint, sagt der Wortlaut nicht. Die Verordnungsfristen (Abs 7 Satz 3, Abs 13 Satz 2, § 48h Abs 5 Satz 2: ‚bis spätestens 31. Dezember 2023 zu erlassen‘) sind keine Verfahrensfristen an Parteien und werden nicht verschoben.
* **Abs 4 (Wirksamkeit):** ‚Sinngemäß‘ nach § 9 Abs 5 Z 3 wird als Wirksamkeit mit Beginn des Monats gelesen, in dem die Änderung des § 7 eingetreten ist (1. Jänner 2023, § 49 Abs 33).
* **Gerichtliche Verfahren (Abs 6):** Die Funktionen unterscheiden nicht nach der Verfahrensart; `gerichtlich48g` zählt nur auf, welche Absätze das Gesetz auch für gerichtliche Verfahren erstreckt.
* **Tatsachen:** Stichtage, Anträge, Zahlungstage, Verordnungsdaten und Wertungen bringt der Aufrufer mit.

## Nicht modelliert

* @nicht-modelliert p48g/abs13/satz3: Redaktionelle Anmerkung (Verweis auf BGBl. II Nr. 335/2023, die Verordnung nach Abs 13); keine Norm.
* @nicht-modelliert p48h/abs1/z1/lita: Einzelne Datenarten stehen als Liste `datenLohnzettel` (Kurzbezeichnungen); keine eigene Rechenregel je Datenart.
* @nicht-modelliert p48h/abs1/z1/litb: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/litc: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/litd: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/lite: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/litf: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/litg: wie lit a, Teil der Liste `datenLohnzettel`.
* @nicht-modelliert p48h/abs1/z1/lith: wie lit a, Teil der Liste `datenLohnzettel`.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 119 Mutanten, 101 gültig, 100 getötet, 1 überlebt, 18 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `kontodaten_beispiele` (`kontodatenUebermitteln` ist die Identität, jeder Mutant ist ein Typfehler). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `bisherigesRecht2022`, `abs21dAbs3Anzuwenden`, `kontodatenUebermitteln` (Aliase auf Bausteine). Die Datenlisten selbst sind Zeichenketten und werden vom Mutator nicht verändert; ihr Wortlaut wird von `tools/zitate.py` gegen den RIS-Text geprüft (jedes Element steht in der Doku in ‚…‘).
* Überlebender (gleichwertig): Die Vertauschung der Argumente von `spaeter` in `fruehesterBeginnAngehoerigenbonus`; `spaeter` ist symmetrisch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48g, 48h BPGG | `abs1_beispiele`, `abs2_beispiele`, `stichtag_2023_grenzen`, `gerichtlich_beispiele`, `abs7_beispiele`, `massnahmen_grenzen`

namespace AustrianLawLean.BPGG.UebergangAngehoerigenbonusBPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Uebergang1993BPGG (Anordnung Beginn Verfahrensstand verfahrensstand bisherigeBestimmungen gerichtlicheVerfahren spaeter antragRechtzeitig beispielKalender)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren)

/-! ## § 48g Abs 1 bis 9: Erschwerniszuschlag, Verfahren, Angehörigenbonus -/

/-- Der 1. Jänner 2023 (Inkrafttreten der Novelle BGBl. I Nr. 129/2022). -/
def jaenner2023 : Datum := ⟨2023, 1, 1⟩

/-- **§ 48g Abs 1:** Personen, bei denen zum 31. Dezember 2022 ein Erschwerniszuschlag nach § 4 Abs 5 rechtskräftig berücksichtigt wurde und die durch die Erhöhung des Zeitwerts in § 1 Abs 6 der
Einstufungsverordnung die Voraussetzungen einer höheren Stufe erfüllen (Wertung), bekommt ab 1. Jänner 2023 das Pflegegeld der höheren Stufe.
@key p48g/abs1 -/
def hoehereStufeAb2023 (erschwernisRechtskraeftigBeruecksichtigt : Bool) (voraussetzungenHoehereStufe : Wertung) : Beginn :=
  if erschwernisRechtskraeftigBeruecksichtigt = true then
    match voraussetzungenHoehereStufe with
    | .ja => .ab jaenner2023
    | .nein => .nichtAngeordnet
    | .offen => .offen
  else .nichtAngeordnet

/-- **§ 48g Abs 2 Satz 1:** Die Neubemessung erfolgt grundsätzlich ohne neuerliche ärztliche oder pflegerische Begutachtung, ausgenommen die Fälle, in denen ein qualitatives Zusatzerfordernis der
Stufen 5 bis 7 (§ 4 Abs 2) zu beurteilen ist.
@key p48g/abs2/satz1 -/
def ohneNeueBegutachtung (zusatzerfordernisZuBeurteilen : Bool) : Anordnung := if zusatzerfordernisZuBeurteilen = true then .nichtAngeordnet else .angeordnet

/-- **§ 48g Abs 2 Satz 2 erster Teil:** Erfolgt die Antragstellung bis 31. Dezember 2023 und liegen die Voraussetzungen für eine höhere Stufe durch die Erhöhung des Zeitwerts vor (Wertung), gebührt
das höhere Pflegegeld ab 1. Jänner 2023. Spätere Anträge: die Norm bestimmt keinen Beginn. Der 31. Dezember 2023 war ein Sonntag, der 1. Jänner 2024 ein Feiertag: Ist die Antragstellung eine Frist, endet sie im AVG-Zweig mit der
Verschiebung nach § 33 Abs 2 AVG am Dienstag, dem 2. Jänner 2024; im ASVG-Zweig (§ 24 BPGG) ist ein Antrag nach dem 31. Dezember 2023 `offen` (`antragRechtzeitig`).
@key p48g/abs2/satz2 -/
def hoeheresPflegegeldRueckwirkend (v : Verfahren) (k : AustrianLawLean.AVG.Fristen.Kalender) (antrag : Datum) (voraussetzungen : Wertung) : Beginn :=
  match antragRechtzeitig v k ⟨2023, 12, 31⟩ antrag with
  | some true =>
    match voraussetzungen with
    | .ja => .ab jaenner2023
    | .nein => .nichtAngeordnet
    | .offen => .offen
  | some false => .nichtAngeordnet
  | none => .offen

/-- **§ 48g Abs 2 Satz 2 zweiter Teil:** Über die Neubemessung sind Bescheide zu erlassen; § 25 Abs 4 und § 27 Abs 3 sind nicht anzuwenden.
@key p48g/abs2/satz2 -/
def abs25Abs4Abs27Abs3Ausgeschlossen (neubemessungNachParagraph48g : Bool) : Anordnung := if neubemessungNachParagraph48g = true then .angeordnet else .nichtAngeordnet

/-- **§ 48g Abs 3:** Allen am 1. Jänner 2023 noch nicht rechtskräftig abgeschlossenen Verfahren auf Zuerkennung oder Erhöhung sind für die Zeit bis 31. Dezember 2022 die bis dahin geltenden
Bestimmungen des Gesetzes und der Einstufungsverordnung zugrunde zu legen.
@key p48g/abs3 -/
def bisherigesRecht2022 (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung := bisherigeBestimmungen jaenner2023 abschluss zeitpunkt

/-- **§ 48g Abs 4 Satz 1:** Die Neubemessung des Pflegegeldes auf Grund der Änderung des § 7 ist von Amts wegen vorzunehmen (`true`: die Neubemessung beruht auf dieser Änderung); sonst ordnet die Norm nichts an.
@key p48g/abs4 -/
def neubemessungVonAmtsWegen (beruhtAufAenderungParagraph7 : Bool) : Anordnung := if beruhtAufAenderungParagraph7 = true then .angeordnet else .nichtAngeordnet

/-- **§ 48g Abs 4 Satz 1 zweiter Teil:** § 9 Abs 5 Z 3 ist sinngemäß anzuwenden: Die Neubemessung auf Grund gesetzlicher Änderungen wird mit Beginn des Monats wirksam, in dem die Änderung eingetreten ist. Die Änderung des § 7
trat am 1. Jänner 2023 in Kraft (§ 49 Abs 33), die Neubemessung wirkt damit ab dem Ersten des Monats der Änderung; `aenderung` ist der Tag, an dem die Änderung eingetreten ist.
@key p48g/abs4 -/
def wirksamkeitNeubemessung (aenderung : Datum) : Datum := ⟨aenderung.jahr, aenderung.monat, 1⟩

/-- **§ 48g Abs 5:** § 21d Abs 3 in der Fassung BGBl. I Nr. 129/2022 ist auf alle am 1. Jänner 2023 noch nicht abgeschlossenen Verfahren anzuwenden. Fällt der Abschluss auf den 1. Jänner 2023, ist es offen.
@key p48g/abs5 -/
def abs21dAbs3Anzuwenden (abschluss : Option Datum) : Anordnung :=
  match verfahrensstand jaenner2023 abschluss with
  | .nichtAbgeschlossen => .angeordnet
  | .abgeschlossenVorStichtag => .nichtAngeordnet
  | .amStichtagOffen => .offen

/-- **§ 48g Abs 6:** Die Bestimmungen der Abs 1 und 3 bis 5 gelten auch für gerichtliche Verfahren (Abs 2 und 7 ff.: nicht geregelt).
@key p48g/abs6 -/
def gerichtlich48g (absatz : Nat) : Option Bool := gerichtlicheVerfahren [1, 3, 4, 5] absatz

/-- Der 1. Juli 2023: frühester Beginn des Anspruchs auf den Angehörigenbonus (§ 48g Abs 7 Satz 1) und Inkrafttreten der §§ 21g, 21h und 48h nach § 49 Abs 34. -/
def juli2023 : Datum := ⟨2023, 7, 1⟩

/-- **§ 48g Abs 7 Satz 1 erster Teil:** Der Anspruch nach § 21g und § 21h besteht frühestens ab dem 1. Juli 2023.
@key p48g/abs7/satz1 -/
def fruehesterBeginnAngehoerigenbonus (beginnNachBedingungen : Datum) : Datum := spaeter beginnNachBedingungen juli2023

/-- **§ 48g Abs 7 Satz 1 zweiter Teil und Satz 2:** Auszahlungen sind rückwirkend bis zum 1. Juli 2023 erst möglich, wenn die technischen Voraussetzungen vorliegen; der Bundesminister stellt das mit Verordnung fest.
`ja`: die Verordnung ist am Zahlungstag schon in Kraft; sonst offen (die Voraussetzungen können vorliegen, auch wenn die Verordnung fehlt; die Norm sagt nur, dass die Verordnung sie feststellt). Das Modell
kennt kein ‚nein‘, weil kein Satz sagt, die Auszahlung sei in Ermangelung einer Verordnung ausgeschlossen.
@key p48g/abs7/satz1
@key p48g/abs7/satz2 -/
def auszahlungMoeglich (verordnungInKraftSeit : Option Datum) (zahlungstag : Datum) : Wertung :=
  match verordnungInKraftSeit with
  | some v => if Datum.le v zahlungstag then .ja else .offen
  | none => .offen

/-- **§ 48g Abs 7 Satz 3, erster Teil:** Die Verordnung darf nicht vor dem Inkrafttreten (1. Juli 2023, § 49 Abs 34) in Kraft treten.
@key p48g/abs7/satz3 -/
def verordnungInKraftZulaessig (inKraftAm : Datum) : Bool := Datum.le juli2023 inKraftAm

/-- **§ 48g Abs 7 Satz 3, zweiter Teil:** Die Verordnung ist bis spätestens 31. Dezember 2023 zu erlassen (`true`: Frist eingehalten; `false`: Frist versäumt; welche Folge das hat, regelt die Norm nicht).
@key p48g/abs7/satz3 -/
def verordnungRechtzeitig (erlassenAm : Datum) : Bool := Datum.le erlassenAm ⟨2023, 12, 31⟩

/-- **§ 48g Abs 8:** Organisatorische und personelle Maßnahmen sowie Durchführungsmaßnahmen können von dem der Kundmachung folgenden Tag an gesetzt werden (`kundmachung`: der Tag der Kundmachung von BGBl. I Nr. 213/2022).
@key p48g/abs8 -/
def massnahmenZulaessig (kundmachung tag : Datum) : Anordnung := if Datum.le (Datum.folgetag kundmachung) tag then .angeordnet else .nichtAngeordnet

/-- Die beiden Formen des Angehörigenbonus. -/
inductive Bonus where
  /-- Der Anspruch nach § 21g. -/
  | paragraph21g
  /-- Der Anspruch nach § 21h. -/
  | paragraph21h
  deriving DecidableEq, Repr

/-- **§ 48g Abs 9:** Liegen die Voraussetzungen sowohl nach § 21g als auch nach § 21h für dieselbe pflegebedürftige Person vor, geht der Anspruch nach § 21g vor. Liegt nur eine vor, besteht diese; liegt keine vor, gibt
die Norm nichts an (`none`).
@key p48g/abs9 -/
def vorrangigerBonus (voraussetzungen21g voraussetzungen21h : Bool) : Option Bonus :=
  if voraussetzungen21g = true then some .paragraph21g
  else if voraussetzungen21h = true then some .paragraph21h
  else none

/-! ## § 48g Abs 10 bis 13 und § 48h: Daten -/

/-- **§ 48g Abs 10 Satz 1:** Die zuständigen Entscheidungsträger nach § 21g und § 21h sind verpflichtet, dem Dachverband auf Verlangen die folgenden Daten zur Statistik des Angehörigenbonus zu übermitteln
(nur auf Verlangen; ohne Verlangen ordnet die Norm nichts an).
@key p48g/abs10/satz1 -/
def statistikUebermittlung (verlangt : Bool) : Anordnung := if verlangt = true then .angeordnet else .nichtAngeordnet

/-- **§ 48g Abs 10 Z 1:** Datenarten der pflegebedürftigen Person im Wortlaut der lit a bis f: „Name“; „Sozialversicherungsnummer“; „Geburtsdatum“; „Geschlecht“; „Pflegegeldstufe“; „Adresse“.
@key p48g/abs10/z1 -/
def datenPflegebeduerftige : List String := ["Name", "Sozialversicherungsnummer", "Geburtsdatum", "Geschlecht", "Pflegegeldstufe", "Adresse"]

/-- **§ 48g Abs 10 Z 2:** Datenarten des pflegenden nahen Angehörigen im Wortlaut der lit a bis g: „Name“; „Sozialversicherungsnummer“; „Geburtsdatum“; „Geschlecht“; „Adresse“; „Verwandtschaftsverhältnis zur pflegebedürftigen Person“; „Vorliegen eines Angehörigenbonus nach § 21g BPGG“.
@key p48g/abs10/z2 -/
def datenAngehoerige : List String := ["Name", "Sozialversicherungsnummer", "Geburtsdatum", "Geschlecht", "Adresse", "Verwandtschaftsverhältnis zur pflegebedürftigen Person", "Vorliegen eines Angehörigenbonus nach § 21g BPGG"]

/-- **§ 48g Abs 10 Z 3:** Verfahrensdaten im Wortlaut der lit a bis o: „Entscheidungsträger“; „Anlassdatum bzw. altes Anlassdatum bei Antragverschiebung“; „Einlangsdatum“; „Anlassart“; „Erledigungsart“; „Erledigungsdatum“; „Ablehnungsgrund“; „Leistungsbeginn“; „Bescheiddatum der Erledigung bzw. Wegfall“; „Leistungsart“; „Wegfallgrund“; „Leistungsende“; „Anweisungsbeginn“; „Anweisungsende“; „Anweisungsbetrag“.
@key p48g/abs10/z3 -/
def datenVerfahren : List String :=
  ["Entscheidungsträger", "Anlassdatum bzw. altes Anlassdatum bei Antragverschiebung", "Einlangsdatum", "Anlassart", "Erledigungsart", "Erledigungsdatum", "Ablehnungsgrund", "Leistungsbeginn", "Bescheiddatum der Erledigung bzw. Wegfall", "Leistungsart", "Wegfallgrund", "Leistungsende", "Anweisungsbeginn", "Anweisungsende", "Anweisungsbetrag"]

/-- **§ 48g Abs 11 lit a bis i:** Daten der Auszahlungsstellen im Wortlaut: „die Bruttopension, den Ruhegenuss, den Versorgungsgenuss bzw. gleichwertige Leistungen“; „den darin enthaltenen besonderen Steigerungsbetrag (§ 248 ASVG, § 141 GSVG bzw. § 132 BSVG) bzw. gleichwertige Leistungsbestandteile“; „den Kinderzuschuss bzw. gleichwertige Leistungen“; „die Ausgleichszulage, die Ergänzungszulage bzw. gleichwertige Leistungen“; „den Ausgleichszulagenbonus / Pensionsbonus bzw. gleichwertige Leistungen“; „die Abfertigung der Witwen(Witwer)pension und Abfindung bzw. gleichwertige Leistungen“; „die wiederkehrenden Geldleistungen aus der Arbeitslosenversicherung sowie nach den Bestimmungen über die Arbeitsmarktförderung und die Sonderunterstützung“; „die für die gemeinsame Versteuerung gemäß § 47 Abs. 3 bis 5 EStG zuständige Stelle“; „die auszahlende Stelle einer Leistung, die vom Träger der Sozialversicherung oder der für die Auszahlung gleichwertiger Leistungen nach landesgesetzlichen oder bundesgesetzlichen Regelungen zuständigen Stelle gemäß § 47 Abs. 3 bis 5 EStG gemeinsam versteuert wird“.
@key p48g/abs11/satz1
@key p48g/abs11/lita
@key p48g/abs11/litb
@key p48g/abs11/litc
@key p48g/abs11/litd
@key p48g/abs11/lite
@key p48g/abs11/litf
@key p48g/abs11/litg
@key p48g/abs11/lith
@key p48g/abs11/liti -/
def datenAuszahlungsstellen : List String :=
  ["die Bruttopension, den Ruhegenuss, den Versorgungsgenuss bzw. gleichwertige Leistungen", "den darin enthaltenen besonderen Steigerungsbetrag (§ 248 ASVG, § 141 GSVG bzw. § 132 BSVG) bzw. gleichwertige Leistungsbestandteile", "den Kinderzuschuss bzw. gleichwertige Leistungen", "die Ausgleichszulage, die Ergänzungszulage bzw. gleichwertige Leistungen", "den Ausgleichszulagenbonus / Pensionsbonus bzw. gleichwertige Leistungen", "die Abfertigung der Witwen(Witwer)pension und Abfindung bzw. gleichwertige Leistungen", "die wiederkehrenden Geldleistungen aus der Arbeitslosenversicherung sowie nach den Bestimmungen über die Arbeitsmarktförderung und die Sonderunterstützung", "die für die gemeinsame Versteuerung gemäß § 47 Abs. 3 bis 5 EStG zuständige Stelle", "die auszahlende Stelle einer Leistung, die vom Träger der Sozialversicherung oder der für die Auszahlung gleichwertiger Leistungen nach landesgesetzlichen oder bundesgesetzlichen Regelungen zuständigen Stelle gemäß § 47 Abs. 3 bis 5 EStG gemeinsam versteuert wird"]

/-- Die Kalenderjahre, über die die Daten zu übermitteln sind (§ 48g Abs 11 Satz 1, § 48h Abs 1 Z 1): das Kalenderjahr vor der Antragstellung und die folgenden Kalenderjahre, in denen Anspruch besteht
(bis zum `letztenJahr`; liegt dieses vor der Antragstellung, bleibt das Vorjahr).
@key p48g/abs11/satz1
@key p48h/abs1/z1/satz1 -/
def uebermittlungsjahre (antragsjahr letztesAnspruchsjahr : Nat) : List Nat := List.range' (antragsjahr - 1) (letztesAnspruchsjahr + 2 - antragsjahr)

/-- Wofür übermittelte Daten verwendet werden. -/
inductive Verwendung where
  /-- Feststellung des Bestandes eines Angehörigenbonus nach § 21h. -/
  | bestand21h
  /-- Abwicklung und Auszahlung des Angehörigenbonus nach §§ 21g und 21h. -/
  | auszahlung
  /-- Jeder andere Zweck. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Welche Daten übermittelt wurden. -/
inductive Datenart where
  /-- Daten der Auszahlungsstellen nach § 48g Abs 11. -/
  | auszahlungsstellen
  /-- Lohnzettel- und Einkommensteuerdaten nach § 48h Abs 1. -/
  | steuerdaten
  /-- Kontodaten nach § 48h Abs 3. -/
  | kontodaten
  deriving DecidableEq, Repr

/-- **§ 48g Abs 12, § 48h Abs 2 und 4:** Die nach § 48g Abs 11 und § 48h Abs 1 übermittelten Daten dürfen nur zur Feststellung des Bestandes eines Angehörigenbonus nach § 21h verwendet werden, die Kontodaten
nach § 48h Abs 3 nur zum Zweck der Abwicklung und Auszahlung nach §§ 21g und 21h. `false` heißt: Die Verwendung ist verboten (ausdrückliches ‚nur‘).
@key p48g/abs12
@key p48h/abs2
@key p48h/abs4 -/
def verwendungErlaubt (art : Datenart) (zweck : Verwendung) : Bool :=
  match art, zweck with
  | .auszahlungsstellen, .bestand21h => true
  | .steuerdaten, .bestand21h => true
  | .kontodaten, .auszahlung => true
  | _, _ => false

/-- **§ 48g Abs 13 Satz 1 und § 48h Abs 5 Satz 1:** Verfahren und Zeitpunkt der erstmaligen Übermittlung bestimmt der Bundesminister für Finanzen im Einvernehmen mit dem Sozialminister durch Verordnung
nach Maßgabe der technischen und organisatorischen Möglichkeiten. Ohne bestimmten Zeitpunkt ist offen, ob die Pflicht schon besteht; vor dem Zeitpunkt ordnet die Norm sie nicht an.
@key p48g/abs13/satz1
@key p48h/abs5/satz1
@key p48h/abs1/satz1 -/
def uebermittlungspflicht (erstmals : Option Datum) (tag : Datum) : Anordnung :=
  match erstmals with
  | none => .offen
  | some z => if Datum.le z tag then .angeordnet else .nichtAngeordnet

/-- **§ 48g Abs 13 Satz 2 und § 48h Abs 5 Satz 2:** Die Verordnung ist bis spätestens 31. Dezember 2023 zu erlassen (`false`: Frist versäumt; die Folge regelt die Norm nicht).
@key p48g/abs13/satz2
@key p48h/abs5/satz2 -/
def verordnungErlassenRechtzeitig (erlassenAm : Datum) : Bool := Datum.le erlassenAm ⟨2023, 12, 31⟩

/-- **§ 48h Abs 1 Z 1 lit a bis h:** Lohnzetteldaten im Wortlaut: „die Art des Lohnzettels“; „die soziale Stellung“; „die Bruttobezüge (gemäß § 25 EStG 1988)“; „die insgesamt für lohnsteuerpflichtige Einkommen einbehaltenen SV-Beiträge, die einbehaltene Kammerumlage, die einbehaltene Wohnbauförderung“; „die einbehaltenen SV-Beiträge für Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich) sowie § 3 Abs. 1 Z 35, soweit steuerfrei bzw. mit festem Steuersatz versteuert“; „die steuerfreien bzw. mit festen Sätzen versteuerten Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich), vor Abzug der SV-Beiträge“; „die Lohnsteuer mit festen Sätzen gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich)“; „die insgesamt einbehaltene Lohnsteuer“. Die Daten sind „getrennt nach Dienstgebern“ zu übermitteln (Satz 1) und betreffen das Kalenderjahr vor der Antragstellung und die folgenden Kalenderjahre mit Anspruch (`uebermittlungsjahre`).
@key p48h/abs1/z1 -/
def datenLohnzettel : List String :=
  ["die Art des Lohnzettels", "die soziale Stellung", "die Bruttobezüge (gemäß § 25 EStG 1988)", "die insgesamt für lohnsteuerpflichtige Einkommen einbehaltenen SV-Beiträge, die einbehaltene Kammerumlage, die einbehaltene Wohnbauförderung", "die einbehaltenen SV-Beiträge für Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich) sowie § 3 Abs. 1 Z 35, soweit steuerfrei bzw. mit festem Steuersatz versteuert", "die steuerfreien bzw. mit festen Sätzen versteuerten Bezüge gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich), vor Abzug der SV-Beiträge", "die Lohnsteuer mit festen Sätzen gemäß § 67 Abs. 3 bis 8 (ausgen. § 67 Abs. 5 zweiter Teilstrich)", "die insgesamt einbehaltene Lohnsteuer"]

/-- **§ 48h Abs 1 Z 2:** Das letzte Kalenderjahr, für das ein rechtskräftiger Einkommensteuerbescheid vorliegt; `none`, wenn keiner vorliegt.
@key p48h/abs1/z2 -/
def letztesJahrMitBescheid (jahre : List Nat) : Option Nat :=
  jahre.foldl (fun acc j => match acc with | none => some j | some a => some (max a j)) none

/-- **§ 48h Abs 3:** Die Abgabenbehörden übermitteln den Entscheidungsträgern nach § 21g Abs 2 und § 21h Abs 4 auf Anfrage die letztgültigen Kontodaten, soweit sie vorliegen (`none`: keine Kontodaten).
@key p48h/abs3 -/
def kontodatenUebermitteln (vorhanden : Option String) : Option String := vorhanden

/-! ## Sätze und Beispiele -/

/-- § 48g Abs 1: Nur bei rechtskräftig berücksichtigtem Erschwerniszuschlag und erfüllten Voraussetzungen ab 1. Jänner 2023; sonst nichts bestimmt; offene Wertung offen. -/
theorem abs1_beispiele :
    hoehereStufeAb2023 true .ja = .ab ⟨2023, 1, 1⟩ ∧ hoehereStufeAb2023 true .nein = .nichtAngeordnet ∧ hoehereStufeAb2023 true .offen = .offen ∧
    hoehereStufeAb2023 false .ja = .nichtAngeordnet := by decide

set_option maxRecDepth 100000 in
/-- § 48g Abs 2: Zusatzerfordernis (Stufen 5 bis 7) zu beurteilen: nicht ohne Begutachtung; sonst ohne. Antrag am 31. Dezember 2023 sowie am 1. und 2. Jänner 2024 (AVG-Zweig, Verschiebung nach § 33 Abs 2 AVG) rechtzeitig, am 3. Jänner 2024 nicht; im ASVG-Zweig nach dem 31. Dezember 2023 offen. -/
theorem abs2_beispiele :
    ohneNeueBegutachtung true = .nichtAngeordnet ∧ ohneNeueBegutachtung false = .angeordnet ∧
    hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2023, 12, 31⟩ .ja = .ab ⟨2023, 1, 1⟩ ∧ hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2024, 1, 1⟩ .ja = .ab ⟨2023, 1, 1⟩ ∧
    hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2024, 1, 2⟩ .ja = .ab ⟨2023, 1, 1⟩ ∧ hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2024, 1, 3⟩ .ja = .nichtAngeordnet ∧
    hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2023, 12, 31⟩ .nein = .nichtAngeordnet ∧ hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2023, 12, 31⟩ .offen = .offen ∧
    hoeheresPflegegeldRueckwirkend .avg beispielKalender ⟨2023, 1, 1⟩ .ja = .ab ⟨2023, 1, 1⟩ ∧
    hoeheresPflegegeldRueckwirkend .asvg beispielKalender ⟨2023, 12, 31⟩ .ja = .ab ⟨2023, 1, 1⟩ ∧ hoeheresPflegegeldRueckwirkend .asvg beispielKalender ⟨2024, 1, 1⟩ .ja = .offen ∧
    abs25Abs4Abs27Abs3Ausgeschlossen true = .angeordnet ∧ abs25Abs4Abs27Abs3Ausgeschlossen false = .nichtAngeordnet := by decide

/-- § 48g Abs 3 und 5: Tag davor, am Tag und danach beim Stichtag 1. Jänner 2023. -/
theorem stichtag_2023_grenzen :
    bisherigesRecht2022 none ⟨2022, 12, 31⟩ = .angeordnet ∧ bisherigesRecht2022 none ⟨2023, 1, 1⟩ = .nichtAngeordnet ∧
    bisherigesRecht2022 (some ⟨2022, 12, 31⟩) ⟨2022, 12, 31⟩ = .nichtAngeordnet ∧ bisherigesRecht2022 (some ⟨2023, 1, 1⟩) ⟨2022, 12, 31⟩ = .offen ∧
    abs21dAbs3Anzuwenden none = .angeordnet ∧ abs21dAbs3Anzuwenden (some ⟨2022, 12, 31⟩) = .nichtAngeordnet ∧
    abs21dAbs3Anzuwenden (some ⟨2023, 1, 1⟩) = .offen ∧ abs21dAbs3Anzuwenden (some ⟨2023, 1, 2⟩) = .angeordnet := by decide

/-- § 48g Abs 4: von Amts wegen bei Beruhen auf der Änderung des § 7; die Wirksamkeit am Monatsersten (die Änderung des § 7 am 1. Jänner 2023 wie am 15. Jänner 2023 gleich ab 1. Jänner); der 1. Juli 2023 des Abs 7 ist der Wirkungstag nach § 49 Abs 34. -/
theorem abs4_beispiele :
    neubemessungVonAmtsWegen true = .angeordnet ∧ neubemessungVonAmtsWegen false = .nichtAngeordnet ∧
    wirksamkeitNeubemessung ⟨2023, 1, 1⟩ = ⟨2023, 1, 1⟩ ∧ wirksamkeitNeubemessung ⟨2023, 1, 15⟩ = ⟨2023, 1, 1⟩ ∧ wirksamkeitNeubemessung ⟨2023, 2, 28⟩ = ⟨2023, 2, 1⟩ ∧
    AustrianLawLean.BPGG.InkrafttretenBPGG.geltungsbeginn AustrianLawLean.BPGG.InkrafttretenBPGG.paragraph49 34 0 AustrianLawLean.BPGG.InkrafttretenBPGG.keineKundmachung
      AustrianLawLean.BPGG.InkrafttretenBPGG.keinEreignis = some juli2023 ∧
    AustrianLawLean.BPGG.InkrafttretenBPGG.geltungsbeginn AustrianLawLean.BPGG.InkrafttretenBPGG.paragraph49 33 0 AustrianLawLean.BPGG.InkrafttretenBPGG.keineKundmachung
      AustrianLawLean.BPGG.InkrafttretenBPGG.keinEreignis = some jaenner2023 := by decide

/-- § 48g Abs 6: Abs 1, 3, 4 und 5 gelten auch für gerichtliche Verfahren; Abs 2 und 7 sind nicht geregelt. -/
theorem gerichtlich_beispiele :
    gerichtlich48g 1 = some true ∧ gerichtlich48g 3 = some true ∧ gerichtlich48g 4 = some true ∧ gerichtlich48g 5 = some true ∧
    gerichtlich48g 2 = none ∧ gerichtlich48g 7 = none := by decide

/-- § 48g Abs 7: Beginn frühestens am 1. Juli 2023 (am Tag davor wird er auf den 1. Juli gehoben, am Tag und danach bleibt er); die Auszahlung ist erst mit der Verordnung sicher möglich; die Verordnung darf
nicht vor dem 1. Juli 2023 in Kraft treten (30. Juni nein, 1. Juli ja) und ist bis 31. Dezember 2023 zu erlassen (31. Dezember noch rechtzeitig, 1. Jänner 2024 nicht). Der Satz zeigt auch, dass nie `nein` herauskommt. -/
theorem abs7_beispiele :
    fruehesterBeginnAngehoerigenbonus ⟨2023, 6, 30⟩ = ⟨2023, 7, 1⟩ ∧ fruehesterBeginnAngehoerigenbonus ⟨2023, 7, 1⟩ = ⟨2023, 7, 1⟩ ∧
    fruehesterBeginnAngehoerigenbonus ⟨2023, 7, 2⟩ = ⟨2023, 7, 2⟩ ∧
    auszahlungMoeglich (some ⟨2023, 9, 1⟩) ⟨2023, 9, 1⟩ = .ja ∧ auszahlungMoeglich (some ⟨2023, 9, 1⟩) ⟨2023, 8, 31⟩ = .offen ∧
    auszahlungMoeglich (some ⟨2023, 9, 1⟩) ⟨2023, 9, 2⟩ = .ja ∧ auszahlungMoeglich none ⟨2023, 9, 1⟩ = .offen ∧
    verordnungInKraftZulaessig ⟨2023, 6, 30⟩ = false ∧ verordnungInKraftZulaessig ⟨2023, 7, 1⟩ = true ∧ verordnungInKraftZulaessig ⟨2023, 7, 2⟩ = true ∧
    verordnungRechtzeitig ⟨2023, 12, 31⟩ = true ∧ verordnungRechtzeitig ⟨2024, 1, 1⟩ = false ∧ verordnungRechtzeitig ⟨2023, 12, 30⟩ = true := by decide

/-- § 48g Abs 8: Maßnahmen ab dem Tag nach der Kundmachung (nicht am Kundmachungstag). -/
theorem massnahmen_grenzen :
    massnahmenZulaessig ⟨2022, 12, 30⟩ ⟨2022, 12, 30⟩ = .nichtAngeordnet ∧ massnahmenZulaessig ⟨2022, 12, 30⟩ ⟨2022, 12, 31⟩ = .angeordnet ∧
    massnahmenZulaessig ⟨2022, 12, 31⟩ ⟨2023, 1, 1⟩ = .angeordnet ∧ massnahmenZulaessig ⟨2022, 12, 30⟩ ⟨2022, 12, 29⟩ = .nichtAngeordnet := by decide

/-- § 48g Abs 9: Der Anspruch nach § 21g geht vor; nur einer: dieser; keiner: nichts. -/
theorem vorrang_beispiele :
    vorrangigerBonus true true = some .paragraph21g ∧ vorrangigerBonus true false = some .paragraph21g ∧ vorrangigerBonus false true = some .paragraph21h ∧
    vorrangigerBonus false false = none := by decide

/-- Der Anspruch nach § 21g geht nie unter: Liegen seine Voraussetzungen vor, ist das Ergebnis § 21g, was auch immer § 21h sagt. -/
theorem vorrang_21g (b : Bool) : vorrangigerBonus true b = some .paragraph21g := by
  simp [vorrangigerBonus]

/-- § 48g Abs 10: Zahl der Datenarten (6, 7 und 15), Übermittlung nur auf Verlangen. -/
theorem statistik_daten :
    datenPflegebeduerftige.length = 6 ∧ datenAngehoerige.length = 7 ∧ datenVerfahren.length = 15 ∧
    datenPflegebeduerftige.head? = some "Name" ∧ datenAngehoerige.getLast? = some "Vorliegen eines Angehörigenbonus nach § 21g BPGG" ∧
    datenVerfahren.getLast? = some "Anweisungsbetrag" ∧
    statistikUebermittlung true = .angeordnet ∧ statistikUebermittlung false = .nichtAngeordnet := by decide

/-- § 48g Abs 11 und § 48h Abs 1 Z 1: Zahl der Datenarten (9 und 8). -/
theorem weitere_daten :
    datenAuszahlungsstellen.length = 9 ∧ datenLohnzettel.length = 8 ∧ datenAuszahlungsstellen.head? = some "die Bruttopension, den Ruhegenuss, den Versorgungsgenuss bzw. gleichwertige Leistungen" ∧
    datenLohnzettel.getLast? = some "die insgesamt einbehaltene Lohnsteuer" ∧ datenVerfahren[1]? = some "Anlassdatum bzw. altes Anlassdatum bei Antragverschiebung" := by decide

/-- Die Übermittlungsjahre: bei Antrag 2024 und Anspruch bis 2026 die Jahre 2023 bis 2026; bei Anspruchsende 2023 nur das Vorjahr 2023; bei Anspruch bis zum Antragsjahr 2024 die Jahre 2023 und 2024. -/
theorem uebermittlungsjahre_beispiele :
    uebermittlungsjahre 2024 2026 = [2023, 2024, 2025, 2026] ∧ uebermittlungsjahre 2024 2023 = [2023] ∧ uebermittlungsjahre 2024 2024 = [2023, 2024] := by decide

/-- § 48g Abs 12, § 48h Abs 2 und 4: Zweckbindung der Daten, in beide Richtungen. -/
theorem zweckbindung_beispiele :
    verwendungErlaubt .auszahlungsstellen .bestand21h = true ∧ verwendungErlaubt .auszahlungsstellen .auszahlung = false ∧ verwendungErlaubt .auszahlungsstellen .sonstige = false ∧
    verwendungErlaubt .steuerdaten .bestand21h = true ∧ verwendungErlaubt .steuerdaten .auszahlung = false ∧ verwendungErlaubt .steuerdaten .sonstige = false ∧
    verwendungErlaubt .kontodaten .auszahlung = true ∧ verwendungErlaubt .kontodaten .bestand21h = false ∧ verwendungErlaubt .kontodaten .sonstige = false := by decide

/-- § 48g Abs 13 und § 48h Abs 5: Die Übermittlung gilt nach Maßgabe der Verordnung: ohne Zeitpunkt offen, vor dem Zeitpunkt nicht, am Zeitpunkt und danach ja; die Frist zur Erlassung. -/
theorem uebermittlungspflicht_beispiele :
    uebermittlungspflicht none ⟨2024, 1, 1⟩ = .offen ∧ uebermittlungspflicht (some ⟨2024, 3, 1⟩) ⟨2024, 2, 29⟩ = .nichtAngeordnet ∧
    uebermittlungspflicht (some ⟨2024, 3, 1⟩) ⟨2024, 3, 1⟩ = .angeordnet ∧ uebermittlungspflicht (some ⟨2024, 3, 1⟩) ⟨2024, 3, 2⟩ = .angeordnet ∧
    verordnungErlassenRechtzeitig ⟨2023, 12, 31⟩ = true ∧ verordnungErlassenRechtzeitig ⟨2024, 1, 1⟩ = false := by decide

/-- § 48h Abs 1 Z 2: das letzte Jahr mit Bescheid ist das größte der Liste; ohne Bescheid keines. -/
theorem letztes_jahr_beispiele :
    letztesJahrMitBescheid [2021, 2023, 2022] = some 2023 ∧ letztesJahrMitBescheid [2022] = some 2022 ∧ letztesJahrMitBescheid [] = none ∧
    letztesJahrMitBescheid [2023, 2021, 2022] = some 2023 := by decide

/-- § 48h Abs 3: Kontodaten, soweit sie vorliegen. -/
theorem kontodaten_beispiele : kontodatenUebermitteln (some "AT00") = some "AT00" ∧ kontodatenUebermitteln none = none := by decide

end AustrianLawLean.BPGG.UebergangAngehoerigenbonusBPGG
