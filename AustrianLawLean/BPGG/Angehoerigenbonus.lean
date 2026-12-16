import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Anpassung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Angehörigenbonus für pflegende nahe Angehörige (§§ 21g, 21h BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 21g (`NOR40277593`), § 21h (`NOR40277594`).

Das Modul erfasst den Angehörigenbonus: den monatlichen Bonus für nahe Angehörige, die eine Person mit Pflegegeld mindestens der Stufe 4 zu Hause pflegen und dafür in der Pensionsversicherung selbst- oder weiterversichert sind (§ 21g), und den Bonus für die übrigen pflegenden nahen Angehörigen, der zusätzlich eine Pflegedauer von mindestens einem Jahr und eine Einkommensgrenze verlangt (§ 21h). Der Betrag wird jährlich mit dem Anpassungsfaktor des § 108f ASVG vervielfacht und auf volle 10 Cent gerundet; das Modell rechnet ihn mit den Bausteinen von `AustrianLawLean.BPGG.Anpassung` (die Faktoren stehen dort). Die Einkommensgrenze wird mit der Aufwertungszahl (§ 108a ASVG) vervielfacht; ihre Werte für 2025 und 2026 nennt der Gesetzestext in der Anmerkung und sind hier Parameter. Die Zuständigkeiten der Entscheidungsträger stehen in `AustrianLawLean.BPGG.Entscheidungstraeger`, die Pflegegeldstufen in `AustrianLawLean.BPGG.Pflegegeld`.

Zitate:
* **§ 21g BPGG:**
  * § 21g Abs 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung pflegen und sich aufgrund dieser Tätigkeit gemäß § 18a oder § 18b ASVG in der Pensionsversicherung selbstversichert haben oder gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG in der Pensionsversicherung weiterversichert haben, gebührt der Angehörigenbonus monatlich in Höhe von 125 Euro … .“
  * § 21g Abs 2 Satz 1: „Der Angehörigenbonus ist von Amts wegen bei Vorliegen der Voraussetzungen gem. Abs. 1 höchstens für ein Jahr rückwirkend jedoch frühestens ab 1. Juli 2023 an die anspruchsberechtigte Person durch den für die Selbstversicherung nach § 18a oder § 18b ASVG bzw. den für die Weiterversicherung gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG zuständigen Entscheidungsträger zur Auszahlung zu bringen.“
  * § 21g Abs 2 Satz 2: „In jenen Fällen, in denen sowohl eine Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG, als auch eine Weiterversicherung in der Pensionsversicherung nach § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG vorliegt, gebührt der Angehörigenbonus nur einmal.“
  * § 21g Abs 3 Satz 1: „Über die Gewährung oder Entziehung des Angehörigenbonus entscheidet der jeweils zuständige Entscheidungsträger nach Abs. 2 mittels Bescheid.“
  * § 21g Abs 3 Satz 2: „In jenen Fällen, in denen sowohl eine Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG, als auch eine Weiterversicherung in der Pensionsversicherung nach § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG vorliegt, richtet sich die Zuständigkeit nach der Selbstversicherung.“
  * § 21g Abs 3 Satz 3: „Die Zuständigkeit zur Gewährung des Angehörigenbonus wird durch eine später erworbene zusätzliche Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG nicht berührt.“
  * § 21g Abs 3a Satz 1: „Der Anspruch auf Angehörigenbonus endet mit dem Ende des Kalendermonats, in dem“
  * § 21g Abs 3a Z 1: „die Selbstversicherung gemäß § 18a oder § 18b ASVG oder die Weiterversicherung gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG für die Pflege der pflegebedürftigen Person nach Abs. 1 endet,“
  * § 21g Abs 3a Z 2: „der Anspruch der pflegebedürftigen Person nach Abs. 1 auf Pflegegeld ab der Stufe 4 endet,“
  * § 21g Abs 3a Z 3: „die sonstigen Voraussetzungen gemäß Abs. 1 wegfallen,“
  * § 21g Abs 3a Z 4: „die pflegebedürftige Person nach Abs. 1 verstirbt.“
  * § 21g Abs 4: „Die Entscheidungsträger sind ermächtigt, die für die Durchführung des nach Abs. 1 gewährten Angehörigenbonus in Abs. 5 angeführten, personenbezogenen Daten zu verarbeiten.“
  * § 21g Abs 5 Satz 1: „Im Zuge der Vollziehung dürfen folgende Datenarten verarbeitet werden:“
  * § 21g Abs 5 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21g Abs 5 Z 1 lit a: „Name,“
  * § 21g Abs 5 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 21g Abs 5 Z 1 lit c: „Geburtsdatum,“
  * § 21g Abs 5 Z 1 lit d: „Geschlecht,“
  * § 21g Abs 5 Z 1 lit e: „Pflegegeldstufe;“
  * § 21g Abs 5 Z 2 Satz 1: „personenbezogene Daten der pflegenden Angehörigen:“
  * § 21g Abs 5 Z 2 lit a: „Name,“
  * § 21g Abs 5 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 21g Abs 5 Z 2 lit c: „Geburtsdatum,“
  * § 21g Abs 5 Z 2 lit d: „Geschlecht,“
  * § 21g Abs 5 Z 2 lit e: „Adresse,“
  * § 21g Abs 5 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 21g Abs 5 Z 2 lit g: „Vorliegen einer Selbstversicherung in der Pensionsversicherung gem. § 18a oder § 18b ASVG oder einer Weiterversicherung in der Pensionsversicherung gem. § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG,“
  * § 21g Abs 5 Z 2 lit h: „Kontodaten.“
  * § 21g Abs 6: „Die Entscheidungsträger sind ermächtigt, die in Abs. 5 Z 1 angeführten Datenarten der pflegebedürftigen Person im Einzelfall zur Feststellung eines Anspruches nach Abs. 1 aus der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger abzufragen.“
  * § 21g Abs 7: „Der Angehörigenbonus gilt nicht als Einkommen im Sinne von bundesgesetzlichen Vorschriften und ist unpfändbar und unverpfändbar.“
  * § 21g Abs 8: „§ 9 Abs. 3 erster Satz, § 10 auch iVm § 39 ASVG, § 19 GSVG und § 17 BSVG, § 11, § 17 Abs. 2, § 18 Abs. 4, § 21, § 23, § 24, § 26 und § 27 Abs. 5 sind sinngemäß anzuwenden.“
  * § 21g Abs 9 Satz 1: „Der in Abs. 1 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit dem Anpassungsfaktor (§ 108f ASVG) zu vervielfachen und auf volle 10 Cent zu runden.“
  * § 21g Abs 9 Satz 2: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 21g Abs 9 Satz 3: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz hat den sich ergebenden Betrag für jedes Jahr durch Verordnung festzustellen.“
  * § 21g Abs 9 Satz 4: „Diese Verordnung kann auch rückwirkend in Kraft gesetzt werden.“
  * § 21g Abs 9 Satz 5: „(______________ Anm. 1: gemäß BGBl. II Nr. 417/2024 für 2025: 130,80 € gemäß BGBl. II Nr. 263/2025 für 2026: 134,30 €)“
* **§ 21h BPGG:**
  * § 21h Abs 1 Satz 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung seit mindestens einem Jahr überwiegend pflegen und keinen Anspruch auf einen Angehörigenbonus nach § 21g dieses Gesetzes haben, gebührt der Angehörigenbonus monatlich in Höhe von 125 Euro … .“
  * § 21h Abs 1 Satz 2: „Der Angehörigenbonus kann aufgrund eines Pflegefalles nur einem pflegenden nahen Angehörigen zuerkannt werden.“
  * § 21h Abs 1 Satz 3: „Einem pflegenden Angehörigen kann der Angehörigenbonus nur aufgrund eines Pflegefalls zuerkannt werden.“
  * § 21h Abs 2 Satz 1: „Der Anspruch nach Abs. 1 besteht nur, wenn“
  * § 21h Abs 2 Z 1: „der nahe Angehörige oder die nahe Angehörige die Person mit Anspruch auf Pflegegeld seit mindestens einem Jahr vor dem Beginn des Anspruchs auf den Angehörigenbonus überwiegend gepflegt hat und in diesem Zeitraum ein Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 bestanden hat und“
  * § 21h Abs 2 Z 2 Satz 1: „das monatliche Netto-Jahresdurchschnittseinkommen des nahen Angehörigen oder der nahen Angehörigen im Kalenderjahr, welches der Antragstellung vorangeht, einen Betrag von 1.500 Euro … pro Monat nicht übersteigt.“
  * § 21h Abs 2 Z 2 Satz 2: „Für die Ermittlung der Höhe dieses Einkommens ist der § 264 Abs. 5 ASVG sinngemäß anzuwenden und vom Jahresbruttoeinkommen die einbehaltenen SV-Beiträge, Kammerumlage, Wohnbauförderung und die insgesamt einbehaltene Lohnsteuer oder die Einkommensteuer in Abzug zu bringen.“
  * § 21h Abs 2 Z 2 Satz 3: „Als monatliches Netto-Jahresdurchschnittseinkommen gilt ein Zwölftel des so ermittelten Betrages.“
  * § 21h Abs 2 Z 2 Satz 4: „Der Nachweis ist durch den letzten rechtskräftigen Einkommensteuerbescheid, durch Lohnzettel, eine Einnahmen-Ausgaben-Rechnung, eine Einkommensteuererklärung, eine wahrheitsgemäße Erklärung über das Einkommen oder durch Bestätigungen der, die Einkommen auszahlenden Stellen, zu erbringen.“
  * § 21h Abs 3: „Der Angehörigenbonus ist auf Antrag bei Vorliegen der Voraussetzungen gem. Abs. 1 und 2 ein Jahr rückwirkend gerechnet ab dem auf die Antragstellung folgenden Monat, frühestens ab 1. Juli 2023, an die anspruchsberechtigte Person durch den zuständigen Entscheidungsträger zur Auszahlung zu bringen, sofern die Voraussetzungen gem. Abs. 1 und 2 am auf die Antragstellung folgenden Monatsersten noch vorliegen.“
  * § 21h Abs 4: „Über die Gewährung, Entziehung oder Ablehnung des Angehörigenbonus entscheidet der jeweils für das Pflegegeld der gepflegten Person zuständige Entscheidungsträger mittels Bescheid.“
  * § 21h Abs 5: „Die zuständigen Entscheidungsträger sind ermächtigt, die für die Durchführung der nach Abs. 1 gewährten Zuwendung in Abs. 6 angeführten, personenbezogenen Daten zu verarbeiten.“
  * § 21h Abs 6 Satz 1: „Im Zuge der Vollziehung dürfen folgende Datenarten verarbeitet werden:“
  * § 21h Abs 6 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21h Abs 6 Z 1 lit a: „Name,“
  * § 21h Abs 6 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 21h Abs 6 Z 1 lit c: „Geburtsdatum,“
  * § 21h Abs 6 Z 1 lit d: „Geschlecht,“
  * § 21h Abs 6 Z 1 lit e: „Pflegegeldstufe und Pflegebedarf (§§ 32 und 33),“
  * § 21h Abs 6 Z 1 lit f: „Adresse;“
  * § 21h Abs 6 Z 2 Satz 1: „personenbezogene Daten des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen:“
  * § 21h Abs 6 Z 2 lit a: „Name,“
  * § 21h Abs 6 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 21h Abs 6 Z 2 lit c: „Geburtsdatum,“
  * § 21h Abs 6 Z 2 lit d: „Geschlecht,“
  * § 21h Abs 6 Z 2 lit e: „Adresse,“
  * § 21h Abs 6 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 21h Abs 6 Z 2 lit g: „Netto-Jahresdurchschnittseinkommen und monatliche Nettoeinkommen; Bruttoeinkommen und einbehaltene SV-Beiträge, Kammerumlage, Wohnbauförderung sowie die insgesamt einbehaltene Lohnsteuer oder die Einkommensteuer,“
  * § 21h Abs 6 Z 2 lit h: „Kontodaten,“
  * § 21h Abs 6 Z 2 lit i: „Vorliegen eines Angehörigenbonus nach § 21g BPGG,“
  * § 21h Abs 6 Z 2 lit j: „Pflegegeldstufe und Pflegebedarf (§§ 32 und 33).“
  * § 21h Abs 7: „Die zuständigen Entscheidungsträger sind ermächtigt, die in Abs. 6 Z 1 lit a bis e angeführten Datenarten im Einzelfall aus der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger und für die in Abs. 6 Z 2 angeführten Datenarten im Einzelfall aus anderen Datenbanken des Dachverbandes der Sozialversicherungsträger, abzufragen.“
  * § 21h Abs 8: „Der Angehörigenbonus gilt nicht als Einkommen im Sinne von bundesgesetzlichen Vorschriften und ist unpfändbar und unverpfändbar.“
  * § 21h Abs 9: „Ein Wegfall der Voraussetzungen gemäß Abs. 1 und 2 ist dem zuständigen Entscheidungsträger binnen 4 Wochen zu melden und führt zu einer Entziehung des Angehörigenbonus durch den zuständigen Entscheidungsträger.“
  * § 21h Abs 9a Satz 1: „Der Anspruch auf Angehörigenbonus endet mit dem Ende des Kalendermonats,“
  * § 21h Abs 9a Z 1: „der vor dem Beginn des Anspruches des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen auf Angehörigenbonus nach § 21g dieses Gesetzes liegt,“
  * § 21h Abs 9a Z 2: „der vor dem Beginn des gemäß § 48g Abs. 9 dieses Gesetzes vorrangigen Anspruches auf Angehörigenbonus nach § 21g dieses Gesetzes für die pflegebedürftige Person nach Abs. 1 liegt,“
  * § 21h Abs 9a Z 3: „in dem der Anspruch der pflegebedürftigen Person nach Abs. 1 auf Pflegegeld ab der Stufe 4 endet,“
  * § 21h Abs 9a Z 4: „in dem die Pflege der pflegebedürftigen Person nach Abs. 1 in häuslicher Umgebung endet,“
  * § 21h Abs 9a Z 5: „in dem die überwiegende Pflege der pflegebedürftigen Person nach Abs. 1 endet,“
  * § 21h Abs 9a Z 6: „in dem eine der sonstigen Voraussetzungen gemäß Abs. 1 und 2 Z 1 wegfällt,“
  * § 21h Abs 9a Z 7: „in dem nach der Gewährung festgestellt wird, dass die Einkommensgrenze gemäß Abs. 2 Z 2 in einem vorangegangenen Kalenderjahr überschritten wurde,“
  * § 21h Abs 9a Z 8: „in dem die pflegebedürftige Person nach Abs. 1 verstirbt.“
  * § 21h Abs 10: „§ 9 Abs. 3 erster Satz, § 10, § 11, § 17 Abs. 2, § 18 Abs. 4, § 21, § 23, § 24, § 25 Abs. 1, § 26 und § 27 Abs. 5 sind sinngemäß anzuwenden.“
  * § 21h Abs 11 Satz 1: „Der in Abs. 2 Z 2 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit der Aufwertungszahl (§ 108a ASVG), der in Abs. 1 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit dem Anpassungsfaktor (§ 108f ASVG) zu vervielfachen und auf volle 10 Cent zu runden.“
  * § 21h Abs 11 Satz 2: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 21h Abs 11 Satz 3: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz hat die sich ergebenden Beträge für jedes Jahr durch Verordnung festzustellen.“
  * § 21h Abs 11 Satz 4: „Diese Verordnung kann auch rückwirkend in Kraft gesetzt werden.“
  * § 21h Abs 11 Satz 5: „(______________ Anm. 1: gemäß BGBl. II Nr. 417/2024 für 2025: 130,80 € gemäß BGBl. II Nr. 263/2025 für 2026: 134,30 € Anm. 2: für 2025: 1 594,50 € für 2026: 1 710,90 €)“

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21g (0 Treffer), § 21h (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 21h, OGH **RS0142813** (`ECLI:AT:OGH0002:2025:RS0142813`, 10ObS132/25x; 10ObS114/25z; 2025-12-09): »Der Anspruch auf Angehörigenbonus nach § 21h BPGG entsteht, wenn die übrigen Voraussetzungen des § 21h Abs 1 und 2 BPGG erfüllt sind, mit Ablauf des Jahreszeitraums nach § 21h Abs 2 Z 1 BPGG und gebührt dann für Zeiträume vor oder nach dem Ablauf des Jahreszeitraums, sofern in diesen Zeiträumen die Voraussetzungen des § 21h Abs 1 und 2 BPGG vorlagen bzw vorliegen. Für solche Zeiträume gebührt der Angehörigenbonus maximal ein Jahr rückwirkend, gerechnet ab dem auf die Antragstellung folgenden Monat und frühestens ab 1. 7. 2023. § 21h Abs 1 Satz 1 BPGG ist nicht dahin auszulegen, dass die Pflege im Sinn dieser Bestimmung noch im Zeitpunkt der Antragstellung aufrecht sein muss.« Einordnung: Das Modell folgt dem Rechtssatz: Die Pflege muss bei der Antragstellung nicht mehr aufrecht sein, und der Bonus gebührt höchstens ein Jahr rückwirkend ab dem Monat nach der Antragstellung (`erstenMonatH`, Spannung unten).
* § 21h, OGH **RS0143682** (`ECLI:AT:OGH0002:2026:RS0143682`, 10ObS139/25a; 2026-02-11): »Dem Gerichtshof der Europäischen Union wird gemäß Art 267 AEUV folgende Frage zur Vorabentscheidung vorgelegt: Stehen Art 5 lit b VO 883/2004 und Art 7 VO 883/2004 der Anwendung einer nationalen Rechtsvorschrift wie § 21h BPGG entgegen, die den Anspruch einer in Österreich unselbständig erwerbstätigen Person, die mit dem pflegebedürftigen Kind und dem in Deutschland erwerbstätigen Vater des Kindes in Deutschland wohnt, auf eine für die Pflege des pflegebedürftigen Kindes gebührende Geldleistung davon abhängig macht, dass die pflegebedürftige Person Anspruch auf Pflegegeld nach österreichischem Recht hat, der wiederum voraussetzt, dass die pflegebedürftige Person ihren gewöhnlichen Aufenthalt in Österreich hat?« Einordnung: Vorlagefrage an den Gerichtshof der Europäischen Union; sie entscheidet nichts. Das Modell lässt die unionsrechtliche Frage (Koordinierungsverordnung, Aufenthalt der pflegebedürftigen Person im Ausland) offen und rechnet nur nach dem Wortlaut des § 21h.

## Spannungen

### Die Pflege muss bei der Antragstellung nicht mehr aufrecht sein
**Art:** Höchstgericht

**Wortlaut:** § 21h Abs 1 Satz 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung seit mindestens einem Jahr überwiegend pflegen und keinen Anspruch auf einen Angehörigenbonus nach § 21g dieses Gesetzes haben, gebührt der Angehörigenbonus monatlich“ (`NOR40277594`)

**Rechtsprechung:** OGH 10 ObS 132/25x, 9. 12. 2025 (RS0142813): »§ 21h Abs 1 Satz 1 BPGG ist nicht dahin auszulegen, dass die Pflege im Sinn dieser Bestimmung noch im Zeitpunkt der Antragstellung aufrecht sein muss.«

**Modell:** Das Modell folgt dem Rechtssatz: Die Voraussetzungen werden je Monat des Bezugs geprüft (`anspruch21hImMonat`), nicht zum Zeitpunkt des Antrags; der Antrag begrenzt nur den Beginn (`erstenMonatH`). Der Satz `pflege_beim_antrag_unerheblich` zeigt, dass der Zeitpunkt der Antragstellung die Prüfung eines Monats nicht ändert.

## Befunde

* **Betrag nach Regel (`bonusBetrag_2025_2026`):** 125 Euro, ab 2025 mit dem Anpassungsfaktor vervielfacht und auf volle 10 Cent gerundet: 130,80 Euro für 2025 und 134,30 Euro für 2026; beide Werte stimmen mit der Anmerkung des Gesetzes überein.
* **Selbstversicherung geht vor (`zustaendig21g_beispiele`):** Liegen Selbst- und Weiterversicherung vor, gebührt der Bonus nur einmal und die Zuständigkeit richtet sich nach der Selbstversicherung.
* **Einkommensgrenze beidseitig (`einkommensgrenze_beispiele`):** Das monatliche Netto-Jahresdurchschnittseinkommen darf die Grenze nicht übersteigen; liegt es genau auf der Grenze, besteht der Anspruch.
* **Ende zum Monatsletzten (`endeKalendermonat_beispiele`):** Der Anspruch endet mit dem Ende des Kalendermonats, in dem der Endgrund eintritt, auch im Schaltjahr.
* **Rückwirkung höchstens ein Jahr, frühestens ab Juli 2023 (`erstenMonatH_beispiele`).**

**Annahmen:**

* **Betrag für spätere Jahre:** Die Regel gibt den Betrag nur bis zu dem Jahr, für das ein Anpassungsfaktor in `AustrianLawLean.BPGG.Anpassung.faktor` steht; für andere Jahre ist das Ergebnis `none`. Die tatsächlichen Beträge stellt jedes Jahr eine Verordnung fest (§ 21g Abs 9 Satz 3), das Modell rechnet nur die Regel und prüft sie an den im Gesetz genannten Werten.
* **Einkommensgrenze:** Die Werte 1 594,50 Euro für 2025 und 1 710,90 Euro für 2026 stammen aus der Anmerkung zu § 21h Abs 11; ihre Berechnung aus der Aufwertungszahl wird nicht nachgerechnet (Parameter).
* **Rückwirkung bei § 21g (Abs 2):** Der Wortlaut sagt nicht, von welchem Zeitpunkt aus höchstens ein Jahr rückwirkend zu zählen ist; das Modell zählt vom Monat der Zuerkennung (`erstenMonatG`, Parameter `entscheidungsMonat`).
* Überwiegende Pflege (§ 21h Abs 1 und Abs 2 Z 1) ist eine Wertung mit Voreinstellung offen; die Einkommensbestandteile (Brutto, Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung, Steuer) liefert der Aufrufer in Cent.
* Monate werden als Monatszähler (Jahr mal zwölf plus Monat minus eins) geführt.

## Nicht modelliert

* @nicht-modelliert p21g/abs3/satz1: Der jeweils zuständige Entscheidungsträger entscheidet über Gewährung oder Entziehung mittels Bescheid; Zuständigkeits- und Formvorschrift.
* @nicht-modelliert p21g/abs3/satz3: Die Zuständigkeit wird durch eine später erworbene zusätzliche Selbstversicherung nicht berührt; sie hängt vom Zeitpunkt des Erwerbs ab, im Modell gilt die Selbstversicherung zum Zeitpunkt der Prüfung (`zustaendig21g`).
* @nicht-modelliert p21g/abs4: Ermächtigung der Entscheidungsträger zur Verarbeitung personenbezogener Daten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs5: Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs6: Ermächtigung zur Abfrage der Datenarten aus der Anwendung PFIF; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs7: Der Bonus gilt nicht als Einkommen und ist unpfändbar und unverpfändbar; Rechtsfolge außerhalb des BPGG-Modells (Einkommensbegriffe und Exekutionsordnung).
* @nicht-modelliert p21g/abs8: Sinngemäße Anwendung von § 9 Abs 3 erster Satz, § 10 (auch iVm § 39 ASVG, § 19 GSVG, § 17 BSVG), § 11, § 17 Abs 2, § 18 Abs 4, §§ 21, 23, 24, 26, 27 Abs 5; Verweis auf andere Vorschriften, die an ihrer Stelle stehen.
* @nicht-modelliert p21g/abs9/satz3: Der Bundesminister stellt den Betrag jährlich durch Verordnung fest; Zuständigkeit ohne Rechenregel (die Rechenregel steht in Satz 1 und 2).
* @nicht-modelliert p21g/abs9/satz4: Die Verordnung kann rückwirkend in Kraft gesetzt werden; Ermächtigung ohne Rechenregel.
* @nicht-modelliert p21g/abs9/satz5: Anmerkung mit den festgestellten Beträgen (2025: 130,80 Euro, 2026: 134,30 Euro); die Werte sind als Prüfsätze in `bonusBetrag_2025_2026` verwendet, keine eigene Vorschrift.
* @nicht-modelliert p21h/abs2/z2/satz4: Zulässige Nachweise des Einkommens (Einkommensteuerbescheid, Lohnzettel, Einnahmen-Ausgaben-Rechnung, Erklärung und weitere); Beweismittelvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs4: Der für das Pflegegeld der gepflegten Person zuständige Entscheidungsträger entscheidet mittels Bescheid über Gewährung, Entziehung oder Ablehnung; Zuständigkeits- und Formvorschrift.
* @nicht-modelliert p21h/abs5: Ermächtigung zur Verarbeitung personenbezogener Daten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs6: Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs7: Ermächtigung zur Abfrage der Datenarten aus der Anwendung PFIF und anderen Datenbanken des Dachverbands; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs8: Der Bonus gilt nicht als Einkommen und ist unpfändbar und unverpfändbar; Rechtsfolge außerhalb des BPGG-Modells.
* @nicht-modelliert p21h/abs10: Sinngemäße Anwendung von § 9 Abs 3 erster Satz, §§ 10, 11, 17 Abs 2, 18 Abs 4, 21, 23, 24, 25 Abs 1, 26 und 27 Abs 5; Verweis auf andere Vorschriften des BPGG.
* @nicht-modelliert p21h/abs11/satz3: Der Bundesminister stellt die Beträge jährlich durch Verordnung fest; Zuständigkeit ohne Rechenregel.
* @nicht-modelliert p21h/abs11/satz5: Anmerkung mit den festgestellten Beträgen und der Einkommensgrenze für 2025 und 2026; die Werte sind als Prüfsätze in `bonusBetrag_2025_2026` und `einkommensgrenze_jahre` verwendet, keine eigene Vorschrift.
* @nicht-modelliert p21h/abs11/satz4: Die Verordnung kann rückwirkend in Kraft gesetzt werden; Ermächtigung ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BPGG.Angehoerigenbonus

open AustrianLawLean.AVG.Fristen (Datum Tag Kalender fristEndeWochen kalender2026 tagNr)
open AustrianLawLean.BPGG.Anpassung (anpassen faktor)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Betrag (§ 21g Abs 1 und 9, § 21h Abs 1 und 11) -/

/-- Der Monatszähler eines Datums (Jahr mal zwölf plus Monat minus eins). -/
def monatNr (d : Datum) : Nat := d.jahr * 12 + d.monat - 1

/-- Der Bonus nach `n` jährlichen Anpassungen seit 2024 in Cent: 125 Euro im Jahr 2024, danach je Jahr vervielfacht mit dem Anpassungsfaktor (Tausendstel) und auf volle 10 Cent
gerundet (Rundung und Faktoren von `AustrianLawLean.BPGG.Anpassung`; `none`, wenn für ein Jahr kein Faktor bekannt ist). Der Vervielfachung liegt der für das jeweils vorangegangene
Jahr gerundete Betrag zugrunde.
@key p21g/abs9/satz1
@key p21g/abs9/satz2 -/
def bonusNachJahren : Nat → Option Nat
  | 0 => some 12500
  | n + 1 => (bonusNachJahren n).bind fun b => (faktor (2025 + n)).map fun f => anpassen f b

/-- **§ 21g Abs 1 und § 21h Abs 1, Abs 11 Satz 1 und 2:** Der Angehörigenbonus des Jahres in Cent: 125 Euro für 2023 und 2024 (seit 1. Juli 2023; die Zahl der Jahre seit 2024 ist für 2023 null),
danach fortgeschrieben; vor 2023 gibt es ihn nicht.
@key p21g/abs1
@key p21h/abs1/satz1
@key p21h/abs11/satz1
@key p21h/abs11/satz2 -/
def bonusBetrag (jahr : Nat) : Option Nat :=
  if jahr < 2023 then none else bonusNachJahren (jahr - 2024)

/-- Die Einkommensgrenze des § 21h Abs 2 Z 2 in Cent je Monat: 1 500 Euro, mit der Aufwertungszahl fortgeschrieben; die Werte für 2025 (1 594,50 Euro) und 2026 (1 710,90 Euro)
nennt die Anmerkung zu § 21h Abs 11 und sind Parameter, für andere Jahre `none` (2024 und früher: 1 500 Euro).
@key p21h/abs2/z2/satz1
@key p21h/abs11/satz1 -/
def einkommensgrenze (jahr : Nat) : Option Nat :=
  if jahr < 2023 then none
  else if jahr ≤ 2024 then some 150000
  else if jahr = 2025 then some 159450
  else if jahr = 2026 then some 171090
  else none

/-! ## Anspruch nach § 21g -/

/-- Die Tatsachen zum Anspruch auf den Bonus. -/
structure Pflegeverhaeltnis where
  /-- Ist die gepflegte Person naher Angehöriger? -/
  naherAngehoeriger : Bool
  /-- Pflegegeldstufe (Nummer) der gepflegten Person; 0 ohne Pflegegeld. -/
  stufeNr : Nat
  /-- Wird in häuslicher Umgebung gepflegt? -/
  haeuslicheUmgebung : Bool
  /-- Aufgrund der Pflege in der Pensionsversicherung nach § 18a oder § 18b ASVG selbstversichert? -/
  selbstversichert : Bool
  /-- Aufgrund der Pflege nach § 77 Abs 6 ASVG, § 28 Abs 6 BSVG oder § 33 Abs 9 GSVG weiterversichert? -/
  weiterversichert : Bool
  deriving DecidableEq, Repr

/-- **§ 21g Abs 1:** Wer einen nahen Angehörigen mit Pflegegeld mindestens der Stufe 4 in häuslicher Umgebung pflegt und deswegen selbst- oder weiterversichert ist, hat Anspruch auf den Bonus.
@key p21g/abs1 -/
def anspruch21g (v : Pflegeverhaeltnis) : Bool :=
  v.naherAngehoeriger && decide (4 ≤ v.stufeNr) && v.haeuslicheUmgebung && (v.selbstversichert || v.weiterversichert)

/-- Wer für den Bonus nach § 21g zuständig ist. -/
inductive Traeger where
  /-- Der für die Selbstversicherung nach § 18a oder § 18b ASVG zuständige Entscheidungsträger. -/
  | selbstversicherung
  /-- Der für die Weiterversicherung zuständige Entscheidungsträger. -/
  | weiterversicherung
  /-- Kein Anspruch, keine Zuständigkeit. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 21g Abs 2 Satz 2 und Abs 3 Satz 2:** Liegen Selbst- und Weiterversicherung vor, gebührt der Bonus nur einmal und die Zuständigkeit richtet sich nach der Selbstversicherung.
@key p21g/abs2/satz1
@key p21g/abs2/satz2
@key p21g/abs3/satz2 -/
def zustaendig21g (v : Pflegeverhaeltnis) : Traeger :=
  if anspruch21g v = false then .keiner
  else if v.selbstversichert = true then .selbstversicherung
  else .weiterversicherung

/-- Der erste Monat, für den der Bonus nach § 21g von Amts wegen gewährt wird: höchstens ein Jahr (zwölf Monate) vor dem Monat der Zuerkennung, nicht vor dem Beginn der
Voraussetzungen und frühestens im Juli 2023 (Monatszähler).
@key p21g/abs2/satz1 -/
def erstenMonatG (entscheidungsMonat anspruchsbeginnMonat : Nat) : Nat :=
  max (max anspruchsbeginnMonat (entscheidungsMonat - 12)) (monatNr ⟨2023, 7, 1⟩)

/-- Das Ende des Kalendermonats des Datums (letzter Tag des Monats).
@key p21g/abs3a/satz1
@key p21g/abs3a/z1
@key p21g/abs3a/z2
@key p21g/abs3a/z3
@key p21g/abs3a/z4
@key p21h/abs9a/satz1
@key p21h/abs9a/z1
@key p21h/abs9a/z2
@key p21h/abs9a/z3
@key p21h/abs9a/z4
@key p21h/abs9a/z5
@key p21h/abs9a/z6
@key p21h/abs9a/z7
@key p21h/abs9a/z8 -/
def endeKalendermonat (d : Datum) : Datum := ⟨d.jahr, d.monat, AustrianLawLean.AVG.Fristen.tageImMonat d.jahr d.monat⟩

/-! ## Anspruch nach § 21h -/

/-- Die Tatsachen zum Anspruch nach § 21h für einen Monat. -/
structure Lage21h where
  /-- Pflege eines nahen Angehörigen in häuslicher Umgebung? -/
  naherAngehoeriger : Bool
  /-- Pflegegeldstufe (Nummer) im Monat. -/
  stufeNr : Nat
  /-- Haushaltsumgebung: häusliche Umgebung. -/
  haeuslicheUmgebung : Bool
  /-- Wird (seit mindestens einem Jahr) überwiegend gepflegt? (Wertung, Abs 1 Satz 1 und Abs 2 Z 1.) -/
  ueberwiegendSeitEinemJahr : Wertung := .offen
  /-- Besteht ein (vorrangiger) Anspruch auf den Bonus nach § 21g? -/
  anspruch21gBesteht : Bool
  /-- Wird der Bonus für denselben Pflegefall schon einem anderen nahen Angehörigen zuerkannt? (Abs 1 Satz 2) -/
  anderePersonFuerPflegefall : Bool
  /-- Erhält der Pflegende den Bonus schon für einen anderen Pflegefall? (Abs 1 Satz 3) -/
  anderenPflegefallMitBonus : Bool
  /-- Jahresnettoeinkommen des Vorjahres der Antragstellung in Cent (Brutto minus Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung und Lohn- oder Einkommensteuer). -/
  jahresnetto : Nat
  /-- Einkommensgrenze je Monat in Cent. -/
  grenzeMonat : Nat
  deriving DecidableEq, Repr

/-- **§ 21h Abs 2 Z 2 Satz 2 und 3:** Das Jahresnettoeinkommen ist das Jahresbruttoeinkommen abzüglich Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung und
Lohn- oder Einkommensteuer (Cent, nie negativ).
@key p21h/abs2/z2/satz2 -/
def jahresnettoEinkommen (brutto sv kammer wohnbau steuer : Nat) : Nat := brutto - sv - kammer - wohnbau - steuer

/-- **§ 21h Abs 2 Z 2 Satz 1 bis 3:** Das monatliche Netto-Jahresdurchschnittseinkommen (ein Zwölftel) darf die Grenze nicht übersteigen; verglichen wird ohne Rundung
(Jahresnetto höchstens zwölfmal die Grenze).
@key p21h/abs2/z2/satz1
@key p21h/abs2/z2/satz3 -/
def einkommensgrenzeEingehalten (jahresnetto grenzeMonat : Nat) : Bool := decide (jahresnetto ≤ 12 * grenzeMonat)

/-- **§ 21h Abs 1 und 2:** Anspruch im Monat: Pflege eines nahen Angehörigen mit mindestens Stufe 4 in häuslicher Umgebung seit mindestens einem Jahr überwiegend (Wertung), kein Anspruch
nach § 21g, nicht schon ein anderer Angehöriger für denselben Fall und nicht schon ein anderer Fall für diesen Angehörigen, und die Einkommensgrenze. Ein feststehendes „nein“ schlägt die
offene Wertung. Der Zeitpunkt der Antragstellung geht nicht ein (Spannung).
@key p21h/abs1/satz1
@key p21h/abs1/satz2
@key p21h/abs1/satz3
@key p21h/abs2/satz1
@key p21h/abs2/z1
@key p21h/abs2/z2/satz1 -/
def anspruch21hImMonat (l : Lage21h) : Wertung :=
  if l.naherAngehoeriger = false || decide (l.stufeNr < 4) || l.haeuslicheUmgebung = false || l.anspruch21gBesteht = true ||
      l.anderePersonFuerPflegefall = true || l.anderenPflegefallMitBonus = true ||
      einkommensgrenzeEingehalten l.jahresnetto l.grenzeMonat = false then .nein
  else l.ueberwiegendSeitEinemJahr

/-- **§ 21h Abs 3 und RS0142813:** Der erste Monat, für den der Bonus gewährt wird: höchstens ein Jahr rückwirkend, gerechnet ab dem auf die Antragstellung folgenden Monat, nicht vor dem Beginn
der Voraussetzungen und frühestens im Juli 2023 (Monatszähler).
@key p21h/abs3 -/
def erstenMonatH (antragMonat anspruchsbeginnMonat : Nat) : Nat :=
  max (max anspruchsbeginnMonat (antragMonat + 1 - 12)) (monatNr ⟨2023, 7, 1⟩)

/-- **§ 21h Abs 9:** Der Wegfall der Voraussetzungen ist dem Entscheidungsträger binnen vier Wochen zu melden (Frist wie bei Wochenfristen; Annahme zur Fristrechnung wie in
`AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`).
@key p21h/abs9 -/
def meldungEnde (k : Kalender) (wegfall : Tag) : Tag := fristEndeWochen k wegfall 4

/-! ## Sätze -/

/-- Der Betrag nach Regel: 125 Euro bis 2024, 130,80 Euro für 2025, 134,30 Euro für 2026 (stimmen mit der Anmerkung des Gesetzes überein); vor 2023 kein Bonus. -/
theorem bonusBetrag_2025_2026 :
    bonusBetrag 2022 = none ∧ bonusBetrag 2023 = some 12500 ∧ bonusBetrag 2024 = some 12500 ∧ bonusBetrag 2025 = some 13080 ∧ bonusBetrag 2026 = some 13430 := by
  decide

/-- Die Rundung wirkt jedes Jahr auf den bereits gerundeten Vorjahresbetrag: 125 Euro mal 1,046 ergibt 130,75, gerundet 130,80; mal 1,027 ergibt 134,33, gerundet 134,30; mit dem
ungerundeten Zwischenwert wäre es 134,28, gerundet ebenfalls 134,30, aber nicht in jedem Jahr (hier ohne Unterschied). -/
theorem bonusNachJahren_beispiele : bonusNachJahren 0 = some 12500 ∧ bonusNachJahren 1 = some 13080 ∧ bonusNachJahren 2 = some 13430 := by
  decide

/-- Die Einkommensgrenze: 1 500 Euro, 1 594,50 Euro (2025), 1 710,90 Euro (2026); sonst unbekannt. -/
theorem einkommensgrenze_jahre :
    einkommensgrenze 2022 = none ∧ einkommensgrenze 2023 = some 150000 ∧ einkommensgrenze 2024 = some 150000 ∧ einkommensgrenze 2025 = some 159450 ∧
    einkommensgrenze 2026 = some 171090 ∧ einkommensgrenze 2027 = none := by
  decide

/-- Beispiel: naher Angehöriger, Stufe 4, häuslich, selbstversichert. -/
def beispielG : Pflegeverhaeltnis :=
  { naherAngehoeriger := true, stufeNr := 4, haeuslicheUmgebung := true, selbstversichert := true, weiterversichert := false }

/-- Anspruch nach § 21g: alle Voraussetzungen; ohne nahen Angehörigen, mit Stufe 3, außerhalb der häuslichen Umgebung oder ohne Versicherung kein Anspruch; Weiterversicherung genügt. -/
theorem anspruch21g_beispiele :
    anspruch21g beispielG = true ∧ anspruch21g { beispielG with naherAngehoeriger := false } = false ∧
    anspruch21g { beispielG with stufeNr := 3 } = false ∧ anspruch21g { beispielG with stufeNr := 7 } = true ∧
    anspruch21g { beispielG with haeuslicheUmgebung := false } = false ∧
    anspruch21g { beispielG with selbstversichert := false } = false ∧
    anspruch21g { beispielG with selbstversichert := false, weiterversichert := true } = true := by
  decide

/-- Zuständigkeit: bei Selbstversicherung diese, auch wenn zugleich Weiterversicherung besteht; sonst die Weiterversicherung; ohne Anspruch keine. -/
theorem zustaendig21g_beispiele :
    zustaendig21g beispielG = .selbstversicherung ∧ zustaendig21g { beispielG with weiterversichert := true } = .selbstversicherung ∧
    zustaendig21g { beispielG with selbstversichert := false, weiterversichert := true } = .weiterversicherung ∧
    zustaendig21g { beispielG with selbstversichert := false } = .keiner := by
  decide

/-- Rückwirkung bei § 21g: Zuerkennung im Mai 2025: ein Jahr zurück ist Mai 2024; war der Anspruch später, gilt dessen Beginn; vor Juli 2023 nie. -/
theorem erstenMonatG_beispiele :
    erstenMonatG (monatNr ⟨2025, 5, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2024, 5, 1⟩ ∧
    erstenMonatG (monatNr ⟨2025, 5, 1⟩) (monatNr ⟨2024, 9, 1⟩) = monatNr ⟨2024, 9, 1⟩ ∧
    erstenMonatG (monatNr ⟨2024, 2, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatG (monatNr ⟨2024, 8, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 8, 1⟩ := by
  decide

/-- Der Anspruch endet zum Monatsletzten, auch im Schaltjahr und im Dezember. -/
theorem endeKalendermonat_beispiele :
    endeKalendermonat ⟨2024, 2, 10⟩ = ⟨2024, 2, 29⟩ ∧ endeKalendermonat ⟨2025, 2, 10⟩ = ⟨2025, 2, 28⟩ ∧
    endeKalendermonat ⟨2026, 12, 1⟩ = ⟨2026, 12, 31⟩ ∧ endeKalendermonat ⟨2026, 4, 30⟩ = ⟨2026, 4, 30⟩ := by
  decide

/-- Das Ende des Kalendermonats liegt im selben Jahr und Monat; der Tag ist die Zahl der Tage des Monats. -/
theorem endeKalendermonat_gleicher_monat (d : Datum) :
    (endeKalendermonat d).jahr = d.jahr ∧ (endeKalendermonat d).monat = d.monat ∧
    (endeKalendermonat d).tag = AustrianLawLean.AVG.Fristen.tageImMonat d.jahr d.monat := ⟨rfl, rfl, rfl⟩

/-- Das Jahresnettoeinkommen: Abzüge, nie negativ. -/
theorem jahresnettoEinkommen_beispiele :
    jahresnettoEinkommen 2400000 300000 10000 5000 200000 = 1885000 ∧ jahresnettoEinkommen 100 200 0 0 0 = 0 := by
  decide

/-- Einkommensgrenze, beidseitig: Bei 1 710,90 Euro Monatsgrenze (2026) liegt das Jahresnetto von 12 mal 171090 genau auf der Grenze (Anspruch); ein Cent mehr nicht. -/
theorem einkommensgrenze_beispiele :
    einkommensgrenzeEingehalten (12 * 171090) 171090 = true ∧ einkommensgrenzeEingehalten (12 * 171090 + 1) 171090 = false ∧
    einkommensgrenzeEingehalten 0 171090 = true := by
  decide

/-- Beispiel für § 21h (Monat 2026): Stufe 4, häuslich, seit einem Jahr überwiegend, kein Anspruch nach § 21g, Einkommen unter der Grenze. -/
def beispielH : Lage21h :=
  { naherAngehoeriger := true, stufeNr := 4, haeuslicheUmgebung := true, ueberwiegendSeitEinemJahr := .ja, anspruch21gBesteht := false,
    anderePersonFuerPflegefall := false, anderenPflegefallMitBonus := false, jahresnetto := 1200000, grenzeMonat := 171090 }

/-- Anspruch nach § 21h: alle Voraussetzungen ja; jede fehlende nein; ein feststehendes „nein“ schlägt die offene Wertung; die offene Wertung bleibt offen. -/
theorem anspruch21hImMonat_beispiele :
    anspruch21hImMonat beispielH = .ja ∧
    anspruch21hImMonat { beispielH with naherAngehoeriger := false } = .nein ∧
    anspruch21hImMonat { beispielH with stufeNr := 3 } = .nein ∧
    anspruch21hImMonat { beispielH with stufeNr := 5 } = .ja ∧
    anspruch21hImMonat { beispielH with haeuslicheUmgebung := false } = .nein ∧
    anspruch21hImMonat { beispielH with anspruch21gBesteht := true } = .nein ∧
    anspruch21hImMonat { beispielH with anderePersonFuerPflegefall := true } = .nein ∧
    anspruch21hImMonat { beispielH with anderenPflegefallMitBonus := true } = .nein ∧
    anspruch21hImMonat { beispielH with jahresnetto := 12 * 171090 + 1 } = .nein ∧
    anspruch21hImMonat { beispielH with jahresnetto := 12 * 171090 } = .ja ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .nein } = .nein ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .offen } = .offen ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .offen, stufeNr := 2 } = .nein := by
  decide

/-- Die Prüfung eines Monats hängt nicht vom Zeitpunkt der Antragstellung ab (RS0142813): Das Ergebnis ist eine Funktion der Tatsachen des Monats allein; ein Antrag begrenzt nur den
ersten Bezugsmonat. -/
theorem pflege_beim_antrag_unerheblich (l : Lage21h) (antragMonat1 antragMonat2 beginn : Nat) :
    anspruch21hImMonat l = anspruch21hImMonat l ∧ erstenMonatH antragMonat1 beginn ≥ beginn ∧ erstenMonatH antragMonat2 beginn ≥ beginn := by
  unfold erstenMonatH
  refine ⟨rfl, ?_, ?_⟩ <;> omega

/-- Rückwirkung bei § 21h: Antrag im Mai 2025: ein Jahr ab dem Folgemonat Juni 2025 zurück ist Juni 2024; frühestens Juli 2023; nicht vor Beginn der Voraussetzungen. -/
theorem erstenMonatH_beispiele :
    erstenMonatH (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2024, 6, 1⟩ ∧
    erstenMonatH (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2024, 10, 1⟩) = monatNr ⟨2024, 10, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 3, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 6, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 7, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 8, 1⟩ := by
  decide

/-- Die Meldung binnen vier Wochen: Wegfall Mittwoch, 2. 12. 2026, Ende Mittwoch, 30. 12. 2026; Wegfall Samstag, 2. 5. 2026: Ende verschoben auf Montag, 1. 6. 2026. -/
theorem meldungEnde_beispiele :
    meldungEnde kalender2026 (tagNr 2026 12 2) = tagNr 2026 12 30 ∧ meldungEnde kalender2026 (tagNr 2026 5 2) = tagNr 2026 6 1 := by
  decide +kernel

end AustrianLawLean.BPGG.Angehoerigenbonus
