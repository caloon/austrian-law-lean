import AustrianLawLean.GmbHG.Kapitalerhaltung82
import AustrianLawLean.GmbHG.Kaduzierung66
import AustrianLawLean.GmbHG.Stammeinlagen61
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.GmbHG.Kapitalerhoehung52
import AustrianLawLean.GmbHG.Haftung25

/-!
# Nachschüsse (§§ 72 bis 74 GmbHG)

Das Modul erfasst die Nachschüsse der GmbH: die Bestimmung im Gesellschaftsvertrag, dass die Gesellschafter über die Stammeinlagen hinaus weitere Einzahlungen einfordern können (§ 72 Abs 1), die Pflicht zur Beschränkung auf einen nach dem Verhältnis der Stammeinlagen bestimmten Betrag bei sonstiger Wirkungslosigkeit (Abs 2) und die Einzahlung durch sämtliche Gesellschafter nach diesem Verhältnis (Abs 3); die Säumnis mit dem Verweis auf die Vorschriften über die Kaduzierung (§ 73 Abs 1, §§ 66 bis 69) und die Grenze der Haftung des Rechtsvorgängers (Abs 2); die Rückzahlung eingezahlter Nachschüsse, soweit sie nicht zur Deckung eines Verlustes am Stammkapital erforderlich sind (§ 74 Abs 1), nur an sämtliche Gesellschafter nach Verhältnis und nicht vor Ablauf von drei Monaten nach der Veröffentlichung in der Art des § 55 (Abs 2), die Sperre vor Volleinzahlung (Abs 3), die Haftung nach §§ 25 und 83 (Abs 4), die Grenze der Nachschusspflicht (Abs 5) und den Passivposten (Abs 6). Der Verweis des § 73 rechnet über `GmbHG.Kaduzierung66` (der ganze Zielsatz, mit dem Vorbehalt einer anderen Bestimmung), die Haftung nach § 74 Abs 4 über `GmbHG.Kapitalerhaltung82` und `GmbHG.Haftung25`, die Einführung der Nachschusspflicht über `GmbHG.Vertragsaenderung49`, die Frist über `Kapitalherabsetzung54.rahmenOffen54`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 72 (`NOR12023071`), § 73 (`NOR12023072`), § 74 (`NOR12023073`).

Zitate:
* **§ 72 GmbHG:**
  * § 72 Abs 1: „Im Gesellschaftsvertrage kann bestimmt werden, daß die Gesellschafter über den Betrag der Stammeinlagen hinaus die Einforderung von weiteren Einzahlungen (Nachschüssen) beschließen können.“
  * § 72 Abs 2: „Die Nachschußpflicht muß auf einen nach Verhältnis der Stammeinlagen bestimmten Betrag beschränkt werden; ohne diese Beschränkung ist eine die Nachschußpflicht festsetzende Bestimmung des Gesellschaftsvertrages wirkungslos.“
  * § 72 Abs 3: „Die Einzahlung der Nachschüsse ist von sämtlichen Gesellschaftern nach Verhältnis ihrer Stammeinlagen zu leisten.“
* **§ 73 GmbHG:**
  * § 73 Abs 1: „Ist ein Gesellschafter mit der Einzahlung eines eingeforderten Nachschusses säumig, so finden, wenn nicht gleichzeitig mit der Festsetzung der Nachschußpflicht im Gesellschaftsvertrage eine andere Bestimmung getroffen worden ist, die für die Einzahlung von Stammeinlagen geltenden Vorschriften (§ 66 bis 69) Anwendung.“
  * § 73 Abs 2: „Ein Rechtsvorgänger haftet nur bis zu dem Betrage, auf den die Nachschußpflicht zur Zeit der Anmeldung seines Austrittes im Gesellschaftsvertrage beschränkt war.“
* **§ 74 GmbHG:**
  * § 74 Abs 1: „Eingezahlte Nachschüsse können, soweit sie nicht zur Deckung eines bilanzmäßigen Verlustes am Stammkapital erforderlich sind, an die Gesellschafter zurückgezahlt werden.“
  * § 74 Abs 2: „Die Rückzahlung kann nur an sämtliche Gesellschafter nach Verhältnis ihrer Stammeinlagen und nicht vor Ablauf von drei Monaten erfolgen, nachdem der Rückzahlungsbeschluß in der im § 55 bestimmten Art veröffentlicht worden ist.“
  * § 74 Abs 3: „Ist im Gesellschaftsvertrage bestimmt, daß die Einforderung von Nachschüssen schon vor vollständiger Einzahlung der Stammeinlagen zulässig ist, so kann die Zurückzahlung solcher Nachschüsse vor der Volleinzahlung des Stammkapitals nicht erfolgen.“
  * § 74 Abs 4: „Rückzahlungen, die ohne Beobachtung dieser Vorschriften erfolgt sind, machen den Empfänger, die mit der Geschäftsführung betrauten Organe und die übrigen Gesellschafter nach Maßgabe der Bestimmungen der § 25 und 83 haftbar.“
  * § 74 Abs 5: „Zurückgezahlte Nachschüsse kommen bei der Bestimmung der im Gesellschaftsvertrage festgesetzten Grenze der Nachschußpflicht nicht in Anrechnung.“
  * § 74 Abs 6: „In der Bilanz muß den in die Aktiven aufgenommenen Nachschußansprüchen ein gleicher Kapitalsbetrag in den Passiven gegenübergestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text: § 72 (9 Treffer, alle gelesen), § 73 (1 Treffer, gelesen), § 74 (24 Treffer). Zu § 74 sind nur die ersten zehn Treffer gelesen, die übrigen 14 nicht. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 72, OGH **RS0060059** (`ECLI:AT:OGH0002:1979:RS0060059`, 5Ob764/78; 1Ob2085/96s; 6Ob143/16x; 6Ob55/18h; 2019-01-24): »Der Grundsatz der Gleichbehandlung der Gesellschafter ist zwar im Gesetz nicht ausdrücklich ausgesprochen, verlangt aber, dasss in gleicher Rechtsposition befindliche Gesellschafter gleich behandelt werden, dh Anspruch auf gleiche Rechte und Pflichten haben, doch ist darin keineswegs das Gebot einer schematischen Gleichbehandlung aller Gesellschafter, sondern das Verbot ihrer willkürlichen Ungleichbehandlung zu sehen, die bei einer redlichen und vernünftigen Beurteilung nicht gerechtfertigt erscheint.« Einordnung: Allgemeiner Gleichbehandlungsgrundsatz; im Modell nur über das Verhältnis der Stammeinlagen (§ 72 Abs 3, § 74 Abs 2), sonst nicht modelliert.
* § 72, OGH **RS0042087** (`ECLI:AT:OGH0002:1958:RS0042087`, 2Ob265/58; 6Ob194/17y; 2017-11-21): »Zur Rechtsnatur der Nachschüsse. Die Einbeziehung eingezahlter Nachschüsse in das Stammkapital ist eine Kapitalerhöhung.« Einordnung: Die Umwandlung in Stammkapital folgt den Regeln der Kapitalerhöhung (`GmbHG.Kapitalerhoehung52`); der übrige Rechtssatz betrifft das Schillingeröffnungsbilanzgesetz. Nicht modelliert.
* § 72, OGH **RS0131800** (`ECLI:AT:OGH0002:2017:RS0131800`, 6Ob194/17y; 2017-11-21): »Vor der Einforderung von Nachschüssen sind zunächst die offenen Stammeinlagen einzufordern.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen, `einforderung72`); dass nur einforderbare Stammeinlagen zählen (Gründungsprivilegierung nach § 10b), ist in der Wertung der Eingabe enthalten.
* § 72, OGH **RS0131801** (`ECLI:AT:OGH0002:2017:RS0131801`, 6Ob194/17y; 2017-11-21): »Dass die Nachschusspflicht „auf einen nach dem Verhältnis der Stammeinlagen bestimmten Betrag“ beschränkt sein muss, bedeutet, dass die Satzung zum Schutz der Gesellschafter eine Limitierung der Nachschusspflicht vorsehen muss, wobei in der Regel ein Vielfaches der Stammeinlage vorgesehen wird.« Einordnung: Bestätigt den Wortlaut (`bestimmungWirksam72`, `grenzenVielfaches72`); maßgeblich ist die übernommene, nicht die gründungsprivilegierte Stammeinlage.
* § 72, OGH **RS0128294** (`ECLI:AT:OGH0002:2012:RS0128294`, 6Ob47/11x; 6Ob35/14m; 6Ob194/17y; 2017-11-21): »Die Nachschusspflicht oder ihre Erhöhung kann nicht durch nachträglichen Mehrheitsbeschluss der Gesellschafter eingeführt werden. Ihre Einführung oder Erhöhung setzt vielmehr einen einstimmigen Beschluss der Gesellschafter voraus« Einordnung: Gerechnet in `Vertragsaenderung49.zustimmungNach50` (`Eingriff50.nachschusspflicht`); hier `einfuehrung72` mit `einfuehrung72_nie_offen`.
* § 72, OGH **RS0129664** (`ECLI:AT:OGH0002:2014:RS0129664`, 6Ob35/14m; 2014-09-17): »Zuschüsse unterscheiden sich von Nachschüssen dadurch, dass deren Erbringung regelmäßig nicht gesellschaftsvertraglich geregelt ist.« Einordnung: Abgrenzung nach dem Rechtsgrund (`unterliegt72`).
* § 72, OGH **RS0129666** (`ECLI:AT:OGH0002:2014:RS0129666`, 6Ob35/14m; 2014-09-17): »Eine syndikatsvertragliche Finanzierungspflicht unterliegt nicht den §§ 72 bis 74 GmbHG, die auch nicht analog anzuwenden sind« Einordnung: `unterliegt72` (`ausgeschlossen` für den Syndikatsvertrag).
* § 72, OGH **RS0107862** (`ECLI:AT:OGH0002:1997:RS0107862`, 1Ob2402/96h; 1997-03-18): »Verbindlichkeiten, die sich aus dem Gesellschafterverhältnis ergeben, wären beispielsweise die Pflichten des bisherigen Gesellschafters zur Leistung rückständiger Beträge auf die Stammeinlage und zur Leistung von Nachschüssen.« Einordnung: Haftung für Verbindlichkeiten aus dem Gesellschafterverhältnis bei der Übertragung (§ 78, `GmbHG.Geschaeftsanteile75`); hier nicht modelliert.
* § 72, OGH **RS0060062** (`ECLI:AT:OGH0002:1954:RS0060062`, 1Ob548/54; 3Ob805/54; 1955-02-16): »Die bloße Tatsache, daß die anderen Gesellschafter ihre Nachschüsse noch nicht geleistet haben, bildet an sich keinen Grund zur Annahme einer Benachteiligung und rechtfertigt daher auch nicht eine Weigerung zur Bezahlung des Nachschusses.« Einordnung: Die Zahlung der anderen ist deshalb keine Eingabe von `nachschusspflicht72`.
* § 73, OGH **RS0059920** (`ECLI:AT:OGH0002:1925:RS0059920`, 1Ob406/25; 6Ob503/77; 1977-01-20): »Zur Berechnung der einmonatigen Frist der §§ 73 und 66 GmbHG.« Einordnung: Die Monatsfrist ist für Nachschüsse dieselbe wie bei § 66 (`ausschluss73_wie_66`); den Inhalt der Berechnung gibt der Rechtssatz nicht wieder.
* § 74, OGH **RS0060065** (`ECLI:AT:OGH0002:1991:RS0060065`, 1Ob617/91; 8Ob28/93; 1Ob568/95; 7Ob633/95 (7Ob634/95); 8Ob2148/96g; 6Ob237/24g; 2026-02-24): »Ein Eigenkapital ersetzendes Gesellschafterdarlehen liegt dann vor, wenn die Gesellschaft im Zeitpunkt der Darlehensgewährung kreditunfähig war« Einordnung: Eigenkapitalersatz (heute EKEG); nicht modelliert.
* § 74, OGH **RS0060076** (`ECLI:AT:OGH0002:1991:RS0060076`, 8Ob9/91; 1Ob568/95; 6Ob237/24g; 2026-02-24): »Die Rückforderung eines Eigenkapital ersetzenden Darlehens kann im Konkurs der Gesellschaft nicht geltend gemacht werden.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0120933** (`ECLI:AT:OGH0002:2006:RS0120933`, 8ObA38/06f; 6Ob237/24g; 2026-02-24): »Welche Maßnahme aber als aktives Betreiben gleich einem Fremdgläubiger anzusehen ist, kann nur unter Berücksichtigung der Umstände des jeweiligen Einzelfalls beurteilt werden.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0105983** (`ECLI:AT:OGH0002:1996:RS0105983`, 8ObS2107/96b; 8Ob254/97d; 6Ob237/24g; 2026-02-24): »Zur Beurteilung eines Gesellschafterdarlehens als eigenkapitalsersetzend genügt es, wenn dem Gesellschafter im Zeitpunkt der Kreditgewährung die Kreditunwürdigkeit der Gesellschaft bekannt sein musste; positive Kenntnis ist nicht erforderlich.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0109457** (`ECLI:AT:OGH0002:1998:RS0109457`, 8Ob336/97p; 8Ob101/00m; 8Ob77/07t; 1Ob176/13h; 2013-10-17): »§ 32a Abs 2 dGmbHG richtet sich nur gegen den Gesellschafter als Sicherungsgeber.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0107332** (`ECLI:AT:OGH0002:1997:RS0107332`, 1Ob2044/96m; 8Ob136/99d; 8Ob125/07a; 2008-02-28): »Ein Eigenkapital ersetzendes Gesellschafterdarlehen darf bis zur nachhaltigen Sanierung der Gesellschaft weder unmittelbar noch mittelbar zurückgezahlt werden.« Einordnung: Eigenkapitalersatz (Rückzahlungssperre, nicht die des § 74); nicht modelliert.
* § 74, OGH **RS0113528** (`ECLI:AT:OGH0002:2000:RS0113528`, 9ObA53/00k; 8ObA14/04y; 9Ob44/07x; 2007-06-25): »Eine Mindestbeteiligung des Gesellschafters ist für die Qualifikation einer Leistung des Gesellschafters als Eigenkapitalersatz nicht erforderlich.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0054372** (`ECLI:AT:OGH0002:1993:RS0054372`, 9ObS15/92; 1Ob568/95; 9Ob44/07x; 2007-06-25): »Die im deutschen Recht zu § 32 a dGmbHG entwickelten Grundsätze über Eigenkapital ersetzende Gesellschafterdarlehen sind auch im österreichischen Recht anwendbar.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0109456** (`ECLI:AT:OGH0002:1998:RS0109456`, 8Ob336/97p; 8Ob193/00s; 6Ob117/07k; 2007-06-21): »Mangels gesetzlicher Regelung läßt sich § 32a Abs 2 dGmbHG nicht auf den österreichischen Rechtsbereich übertragen.« Einordnung: Eigenkapitalersatz; nicht modelliert.
* § 74, OGH **RS0115455** (`ECLI:AT:OGH0002:2001:RS0115455`, 8ObS112/01f; 8ObS200/02y; 8ObS202/02t; 8ObS18/06i; 2006-11-23): »Werden zur Stärkung des Eigenkapitals der Gesellschaft vom Gesellschafter-Arbeitnehmer Gehaltsansprüche teilweise nicht geltend gemacht und zur Finanzierung des Lebensunterhalts lediglich eine angemeldete und bezahlte Teilzeitbeschäftigung vereinbart, sind letztere Ansprüche gesichert.« Einordnung: Insolvenz-Entgeltsicherung bei Eigenkapitalersatz; nicht modelliert.

## Spannungen

### Vor den Nachschüssen sind die offenen Stammeinlagen einzufordern
**Art:** Ergänzung

**Wortlaut:** § 72 Abs 1 GmbHG: „Im Gesellschaftsvertrage kann bestimmt werden, daß die Gesellschafter über den Betrag der Stammeinlagen hinaus die Einforderung von weiteren Einzahlungen (Nachschüssen) beschließen können.“ (`NOR12023071`)

**Rechtsprechung:** OGH RS0131800, Entscheidung von 2017: »Vor der Einforderung von Nachschüssen sind zunächst die offenen Stammeinlagen einzufordern.«

**Modell:** `einforderung72` rechnet beide Sichten: Nach dem Wortlaut genügen die wirksame Bestimmung im Vertrag und der Beschluss; nach der Rechtsprechung ist zusätzlich notwendig, dass die einforderbaren offenen Stammeinlagen eingefordert sind (sonst `ausgeschlossen`). `einforderung72_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beschränkung nicht nach dem Verhältnis (§ 72 Abs 2):** Wirkungslos ist die Bestimmung ‚ohne diese Beschränkung‘. Ob eine Beschränkung, die nicht nach dem Verhältnis der Stammeinlagen bemessen ist, die ganze Bestimmung wirkungslos macht oder nur nach Abs 3 im Verhältnis zu leisten ist, sagt der Text nicht: `offen` (`bestimmungWirksam72`).
* **Spätere andere Bestimmung (§ 73 Abs 1):** Die Kaduzierung gilt, ‚wenn nicht gleichzeitig mit der Festsetzung der Nachschußpflicht‘ etwas anderes bestimmt ist. Der Wortlaut nimmt nur die gleichzeitig getroffene andere Bestimmung aus; eine später durch Vertragsänderung getroffene lässt den Verweis nach dem Wortlaut anwendbar (`anwendbar73`: `besteht`, Hauptlesart). Die Gegenlesart, nach der die spätere Vertragsänderung vorgeht (§ 49 erlaubt die Änderung des Vertrags), rechnet `anwendbarNach73` mit `Lesart73.vertragsaenderungGehtVor`; die beiden Lesarten weichen nur bei der späteren Bestimmung ab (`lesarten73_abweichung`).
* **Verweis nur auf §§ 66 bis 69 (§ 73 Abs 1):** Die Ausfallhaftung der übrigen Gesellschafter (§ 70) und das Erlassverbot (§ 71) sind nicht genannt: § 73 macht sie nicht anwendbar (‚nicht geregelt‘, `verweisung73`). Eine Preisgabe des Geschäftsanteils kennt der österreichische Text nicht.
* **‚in der im § 55 bestimmten Art veröffentlicht‘ (§ 74 Abs 2):** Ob nur die Veröffentlichung in den Bekanntmachungsblättern gemeint ist oder auch die Verständigung bekannter Gläubiger und der Inhalt nach § 55 Abs 2 Satz 2, sagt der Text nicht (`veroeffentlichtWie55_74`).
* **Ende der drei Monate (§ 74 Abs 2):** ‚nicht vor Ablauf‘ ist eine Wartefrist für die Gesellschaft; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen keiner Verschiebung und Art 5 EuFrÜb (`sperrfristEnde74`). Weiter offen als die Meldefrist des § 55 Abs 2, die § 56 Abs 1 abwartet (`sperrfrist74_und_55`).
* **‚solcher Nachschüsse‘ (§ 74 Abs 3):** Entweder alle Nachschüsse einer Gesellschaft mit einer solchen Bestimmung oder nur die vor der Volleinzahlung eingeforderten (`Lesart74`, `sperre74`).
* **Grenze bei Anmeldung des Austritts (§ 73 Abs 2):** Der Betrag, auf den die Nachschusspflicht ‚zur Zeit der Anmeldung seines Austrittes‘ beschränkt war, ist Eingabe; ob schon gezahlte Nachschüsse abzuziehen sind, sagt der Text nicht (Annahme: die Eingabe ist der noch offene Teil).

## Befunde

Das Modul `Nachschuesse72` bildet §§ 72 bis 74 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `GmbHG.Vertragsaenderung49` (`einfuehrung72_nie_offen`, `einfuehrung72_beispiele`):** Weil nach § 72 Abs 3 sämtliche Gesellschafter nachschusspflichtig sind, sind alle Gesellschafter von der Einführung betroffen; dann stimmen Wortlaut (alle Betroffenen) und Rechtsprechung (RS0128294: alle Gesellschafter) in `Vertragsaenderung49.zustimmung50` für alle Zahlen überein, das Ergebnis ist nie `offen`. Nur wenn weniger Gesellschafter betroffen wären als es gibt, weichen die Sichten ab.
* **Abgleich mit `GmbHG.Stammeinlagen61` (`nachschusspflicht72_wie_63`, `nachschusspflicht72_und_63`):** Für alle Beträge rechnet die Pflicht nach § 72 Abs 3 wie die Einforderung nach § 63 Abs 2 ohne andere Bestimmung, wenn die Stammeinlagen den Bareinlagen gleichen. Abweichung bei Sacheinlagen: § 63 verteilt nach den Bareinlagen, § 72 nach den Stammeinlagen.
* **Abgleich mit `GmbHG.Kaduzierung66` (`ausschluss73_wie_66`, `androhung73_wie_66`, `verweisung73_beispiele`):** Ohne andere Bestimmung im Vertrag rechnet der Ausschluss wegen eines säumigen Nachschusses für alle Verfahren und Tage wie § 66 (auch die Monatsfrist, RS0059920). Mit gleichzeitig getroffener anderer Bestimmung ‚nicht geregelt‘, mit späterer nach dem Wortlaut wie ohne (die Gegenlesart in `lesarten73_abweichung`). §§ 70 und 71 sind nicht verwiesen (`verweisung73_umfang`).
* **Abgleich mit `GmbHG.Kapitalherabsetzung54` (`sperrfrist74_und_55`, `passivposten74_wie_58`):** Veröffentlichung am 8. 9. 2026: Die Meldefrist des § 55 endet am 9. 12. 2026 (Feiertag am 8. 12. verschoben), die Sperrfrist des § 74 im offenen Rahmen am 8. oder 9. 12.; Rückzahlung am 9. 12. `offen`, am 10. 12. zulässig, wo § 56 die Anmeldung ab dem 10. 12. zulässt. Der Passivposten des § 74 Abs 6 entspricht dem des § 58 Satz 2 für einen einzigen Betrag.
* **Abgleich mit `GmbHG.Kapitalerhaltung82` und `GmbHG.Haftung25` (`haftung74_beispiele`, `empfaenger74_wie_83`):** Eine Rückzahlung ohne Beobachtung der Abs 1 bis 3 verpflichtet den Empfänger zum Rückersatz wie § 83 Abs 1 (ein Nachschuss ist kein Gewinnanteil, der Schutz des guten Glaubens greift nicht), die Geschäftsführer nach § 25 Abs 3 Z 1 (Rückgabe von Nachschüssen), die übrigen Gesellschafter nach § 83 Abs 2. Eine zulässige Rückzahlung löst keine Haftung aus.
* **Rückzahlung (`rueckzahlung74_feiertag`, `rueckzahlung74_samstag`, `rueckzahlung74_beispiele`):** Eingezahlt 20 000 Euro, zur Deckung erforderlich 5 000 Euro: bis 15 000 Euro rückzahlbar. Veröffentlichung am 8. 9. 2026: Rückzahlung am 8. 12. zu früh, am 9. 12. `offen`, am 10. 12. zulässig. Veröffentlichung am 5. 9. 2026 (Ende am Samstag, 5. 12.): am 6. und 7. 12. `offen`, am 8. 12. zulässig.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`, ausdrücklich ausgeschlossen (‚wirkungslos‘, ‚kann nur‘, ‚nicht vor‘, ‚kann … nicht erfolgen‘, ‚nur bis zu dem Betrage‘) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. § 74 Abs 1 gibt die Befugnis zur Rückzahlung ausdrücklich (‚können … zurückgezahlt werden‘); Abs 2 und 3 sind notwendige Bedingungen dieser Befugnis.
* Beträge in Cent, Tage als `KalenderTag`. Die drei Monate rechnen mit `Datum.plusMonate` (Klemmregel am Monatsende). Eine Rückzahlung vor der Veröffentlichung ist zu früh (kein `none`).
* Ohne Bestimmung im Vertrag gibt es keine Nachschusspflicht nach § 72; die Eingabe der Bestimmung ist dann ‚nicht geregelt‘ (Abs 1 schweigt dazu, ob die Gesellschafter ohne sie Nachschüsse beschließen können; einstimmig bliebe die Vertragsänderung, `einfuehrung72`).

## Mutationstest

`tools/mutiere.py` mit `-j 2` (voller Lauf): 101 Mutanten, 82 gültig, 64 getötet, 18 überlebt, 19 ungültig. Vier Überlebende ersetzten in `androhung73`, `ausschluss73`, `haftungDesVormanns73` und `verkauf73` den Paragraphen des Verweises: `verweisung73` unterscheidet zwischen §§ 66 bis 69 nicht, der Paragraph war ohne Wirkung. Die Bausteine rechneten danach unmittelbar mit `anwendbar73`. Nach dem Review rechnen sie wieder über `verweisung73` mit ihrem Paragraphen, damit der Umfang des Verweises Teil der Rechnung ist (`verweisung73_umfang`); ein Tausch zwischen §§ 66 bis 69 ist dabei gleichwertig, ein Tausch auf § 70 oder § 71 nicht. Mit neuen Teilsätzen getötet: vertauschte Wertungen in `einforderungBeide72` (2, `einforderung72_wortlaut_und_rechtsprechung`), vertauschte Argumente von `anwenden73` in `verlust73` (`verweisung73_beispiele`), vertauschte Zinsen und Erlangtes in `haftungsbetrag73` (`vormann73_grenze`), `≤` statt `<` in `innerhalbDerGrenze74` und `1` statt `0` in `pflichtZumPassivposten74` (`grenze74_passivposten74_beispiele`). Nachlauf mit `-j 2` über die geänderten oder neu gebundenen Definitionen: 21 Mutanten, 17 gültig, 16 getötet, 1 überlebt, 4 ungültig.

Gleichwertig und deshalb überlebend:
* `verkauf73` mit vertauschten Argumenten von `anwenden73`: Ohne `ausgeschlossen` ist `anwenden73` symmetrisch, und `Kaduzierung66.verkaufMoeglich68` gibt nie `ausgeschlossen`.
* `veroeffentlichtWie55_74` mit vertauschten Argumenten von `Kapitalherabsetzung54.bekanntmachungVollstaendig55` (ein kommutatives ‚und‘); `rueckzahlung74` mit umgestellten Gliedern des Kleene-‚und‘.
* `sperre74` mit verneintem `vorVolleinzahlungEingefordert` in der Lesart `Lesart74.alleNachschuesse`: Diese Lesart liest das Argument nicht, die andere schon (der Parameter wirkt über `Lesart74.nurVorVolleinzahlungEingeforderte`).
* `haftungDesEmpfaengers74` mit `true` für den Gewinnanteil oder `offen` für den guten Glauben: Ohne guten Glauben schützt Satz 2 nicht, ohne Gewinnanteil wird der gute Glaube nicht gelesen (feste Argumente, keine Parameter).
* `haftungDerGeschaeftsfuehrer74` mit `nein` für die Wertung ‚andere Leistung ist Verteilung‘: `Haftung25.ersatzpflichtZ1_25` liest sie nur für `Verteilung25.andere`.
* `haftungDerUebrigen74` mit der Haftung der Geschäftsführer statt des Empfängers: beide sind für alle Eingaben gleich (`empfaenger74_wie_83`).

Handmutanten für `ausschluss73`, das nach der Änderung keinen gültigen Werkzeug-Mutanten hat (Kopien unter `~/scratch/gmbhg/tmp-Nachschuesse72/`), beide getötet: `anwendbar73 .keine` statt `anwendbar73 b` (`verweisung73_beispiele`) und ein fester Verweis ‚nicht geregelt‘ (`ausschluss73_wie_66`, `verweisung73_beispiele`).

Nachlauf nach dem Review mit `-j 2` über die Definitionen zu § 73 (`anwendbarNach73`, `anwendbar73`, `verweisung73` und die Bausteine): 14 Mutanten, 11 gültig, 6 getötet, 5 überlebt, 3 ungültig. Vier Überlebende tauschen in `androhung73`, `ausschluss73`, `haftungDesVormanns73` und `verkauf73` den Paragraphen innerhalb der §§ 66 bis 69 (gleichwertig, siehe oben); der fünfte vertauscht in `verkauf73` die Argumente von `anwenden73` (gleichwertig, siehe oben). Handmutanten dazu (Kopien unter `~/scratch/gmbhg/tmp-review4/`), alle getötet: `ausschluss73` mit Verweis auf § 70 (`ausschluss73_wie_66`) und `verkauf73` mit Verweis auf § 71 (`verweisung73_beispiele`), `anwendbarNach73 .wortlaut .spaeter` mit `offen` statt `besteht` (`verweisung73_beispiele`).

## Nicht modelliert

Nicht abgebildet sind der Gleichbehandlungsgrundsatz über das Verhältnis der Stammeinlagen hinaus (RS0060059), die Umwandlung von Nachschüssen in Stammkapital (RS0042087), die Haftung für Verbindlichkeiten aus dem Gesellschafterverhältnis (RS0107862) und das Recht der Eigenkapital ersetzenden Leistungen (die gelesenen Rechtssätze zu § 74).

Alle Stellen der §§ 72 bis 74 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 73, 74 GmbHG, OGH RS0131800, RS0131801, RS0128294, RS0129666, RS0059920 | `einforderung72_wortlaut_und_rechtsprechung`, `einfuehrung72_nie_offen`, `nachschusspflicht72_wie_63`, `ausschluss73_wie_66`, `sperrfrist74_und_55`, `empfaenger74_wie_83`

namespace AustrianLawLean.GmbHG.Nachschuesse72

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Stammeinlagen61 (ausWertung61)
open AustrianLawLean.GmbHG.Kaduzierung66 (alsWertung66)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht72 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## Grundlage und Bestimmung im Vertrag (§ 72 Abs 1 und 2) -/

/-- Worauf die Pflicht zu einer weiteren Leistung beruht. -/
inductive Grundlage72 where
  /-- Bestimmung im Gesellschaftsvertrag (§ 72 Abs 1). -/
  | gesellschaftsvertrag
  /-- Freiwilliger Zuschuss auf schuldrechtlichem Grund (OGH RS0129664). -/
  | zuschuss
  /-- Finanzierungspflicht aus einem Syndikatsvertrag (OGH RS0129666). -/
  | syndikatsvertrag
  deriving DecidableEq, Repr

/-- **§ 72 Abs 1 (Anwendungsbereich):** Unterliegt die Leistungspflicht den §§ 72 bis 74? Bei einer Bestimmung im Gesellschaftsvertrag `besteht`. Der Zuschuss beruht nicht auf dem Gesellschaftsvertrag (OGH RS0129664): ‚nicht geregelt‘. Die syndikatsvertragliche Finanzierungspflicht unterliegt den §§ 72 bis 74 nicht, auch nicht analog (OGH RS0129666): `ausgeschlossen`.
    * @key p72/abs1 -/
def unterliegt72 : Grundlage72 → Ausgang
  | .gesellschaftsvertrag => .besteht
  | .zuschuss => .nichtGeregelt
  | .syndikatsvertrag => .ausgeschlossen

/-- **Gleiches Verhältnis:** Stehen die zweiten Werte der Paare (Stammeinlage, Betrag) im Verhältnis der ersten? Kreuzmultiplikation mit dem ersten Paar, ohne Rundung. Keine Paare oder eine Stammeinlage null: `none`.
    * Keine Stelle des Gesetzes; Baustein für § 72 Abs 2 und § 74 Abs 2. -/
def verhaeltnisGleich72 (l : List (Nat × Nat)) : Option Bool :=
  match l with
  | [] => none
  | (s0, b0) :: _ => if l.any (fun p => p.1 = 0) then none else some (l.all fun p => p.2 * s0 = b0 * p.1)

/-- **§ 72 Abs 1 und 2:** Ist die Bestimmung des Vertrags über die Nachschusspflicht wirksam? `grenzen`: je Gesellschafter das Paar (Stammeinlage, Höchstbetrag der Nachschusspflicht); `none`: keine Beschränkung, dann ist die Bestimmung ‚wirkungslos‘ (`ausgeschlossen`). Ist der Höchstbetrag nach dem Verhältnis der Stammeinlagen bestimmt (`verhaeltnisGleich72`), gilt die Befugnis des Abs 1 (`besteht`). Eine Beschränkung, die nicht im Verhältnis steht: `offen` (Wortlautfrage). Keine Gesellschafter oder eine Stammeinlage null: `none`.
    * @key p72/abs1
    * @key p72/abs2 -/
def bestimmungWirksam72 (grenzen : Option (List (Nat × Nat))) : Option Ausgang :=
  match grenzen with
  | none => some .ausgeschlossen
  | some l => (verhaeltnisGleich72 l).map fun v => if v then .besteht else .offen

/-- **§ 72 Abs 2 und OGH RS0131801:** Die Höchstbeträge bei einem Vielfachen der übernommenen Stammeinlage (auch bei Gründungsprivilegierung die volle übernommene Stammeinlage). -/
def grenzenVielfaches72 (vielfaches : Nat) (uebernommeneStammeinlagen : List Nat) : List (Nat × Nat) :=
  uebernommeneStammeinlagen.map fun s => (s, s * vielfaches)

/-! ## Einforderung und Einzahlung (§ 72 Abs 1 und 3) -/

/-- **§ 72 Abs 1 (Einforderung, eine Sicht):** Ist der Nachschuss wirksam eingefordert? Die Bestimmung des Vertrags (`bestimmungWirksam72`; ohne Bestimmung ‚nicht geregelt‘) und der Beschluss der Gesellschafter (Wertung): wirkungslose Bestimmung `ausgeschlossen`, sonst `besteht` mit Beschluss. Nach der **Rechtsprechung** sind zuvor die offenen, einforderbaren Stammeinlagen einzufordern (OGH RS0131800, notwendige Bedingung: fehlt das, `ausgeschlossen`). Siehe Spannungen.
    * @key p72/abs1 -/
def einforderung72 (s : Sicht72) (bestimmung : Ausgang) (beschluss offeneStammeinlagenEingefordert : Wertung) : Ausgang :=
  let basis : Ausgang := match bestimmung with
    | .ausgeschlossen => .ausgeschlossen
    | .nichtGeregelt => .nichtGeregelt
    | .besteht => folgeWenn beschluss
    | .offen => if beschluss = .nein then .nichtGeregelt else .offen
  match s with
  | .wortlaut => basis
  | .rechtsprechung =>
    if offeneStammeinlagenEingefordert = .nein then .ausgeschlossen
    else if offeneStammeinlagenEingefordert = .offen ∧ basis = .besteht then .offen
    else basis

/-- **§ 72 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p72/abs1 -/
def einforderungBeide72 (bestimmung : Ausgang) (beschluss offeneStammeinlagenEingefordert : Wertung) : Ausgang :=
  Vertragsaenderung49.beide49 (einforderung72 .wortlaut bestimmung beschluss offeneStammeinlagenEingefordert)
    (einforderung72 .rechtsprechung bestimmung beschluss offeneStammeinlagenEingefordert)

/-- **§ 72 Abs 3:** Ist der Gesellschafter zur Einzahlung des begehrten Betrags verpflichtet? Die Einzahlung ist ‚von sämtlichen Gesellschaftern nach Verhältnis ihrer Stammeinlagen zu leisten‘: innerhalb seines Anteils am eingeforderten Gesamtbetrag (Kreuzmultiplikation, `Kapitalerhoehung52.imVerhaeltnis52`) so, wie die Einforderung ausgeht (`einforderung72`); für einen Betrag darüber ‚nicht geregelt‘ (eine unwirksame Einforderung bleibt `ausgeschlossen`). Dass die anderen noch nicht gezahlt haben, rechtfertigt keine Weigerung (OGH RS0060062) und ist keine Eingabe. Keine Stammeinlagen, eine eigene über der Summe oder keine Einforderung: `none`.
    * @key p72/abs3 -/
def nachschusspflicht72 (einforderung : Ausgang) (eigeneStammeinlage summeStammeinlagen eingefordertInsgesamt begehrt : Nat) : Option Ausgang :=
  (Kapitalerhoehung52.imVerhaeltnis52 eigeneStammeinlage summeStammeinlagen eingefordertInsgesamt begehrt).map fun v =>
    if v then einforderung else if einforderung = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt

/-- **§ 72 Abs 1 mit § 50 Abs 4 (`GmbHG.Vertragsaenderung49`):** Kann die Nachschusspflicht durch Vertragsänderung eingeführt oder erhöht werden? Weil nach § 72 Abs 3 sämtliche Gesellschafter zahlen, sind alle betroffen: `Vertragsaenderung49.zustimmung50` mit `Eingriff50.nachschusspflicht`, allen Gesellschaftern als Betroffenen. Ohne Zustimmung aller `ausgeschlossen`, mit ‚nicht geregelt‘ (die übrigen Erfordernisse der Vertragsänderung bleiben). Mehr Zustimmende als Gesellschafter oder kein Gesellschafter: `none`.
    * @key p72/abs1 -/
def einfuehrung72 (gesellschafter zustimmende : Nat) : Option Ausgang :=
  Vertragsaenderung49.zustimmung50 .nachschusspflicht gesellschafter zustimmende gesellschafter zustimmende

/-! ## Säumnis (§ 73) -/

/-- Ob und wann der Vertrag für die Säumnis eine andere Bestimmung trifft (§ 73 Abs 1). -/
inductive AndereBestimmung73 where
  /-- Keine andere Bestimmung. -/
  | keine
  /-- Gleichzeitig mit der Festsetzung der Nachschusspflicht im Vertrag. -/
  | gleichzeitig
  /-- Später, durch Vertragsänderung. -/
  | spaeter
  deriving DecidableEq, Repr

/-- Lesart des Vorbehalts in § 73 Abs 1 für eine später getroffene andere Bestimmung. -/
inductive Lesart73 where
  /-- Wortlaut: nur die gleichzeitig getroffene andere Bestimmung schließt den Verweis aus. -/
  | wortlaut
  /-- Gegenlesart: auch eine später durch Vertragsänderung getroffene andere Bestimmung geht vor. -/
  | vertragsaenderungGehtVor
  deriving DecidableEq, Repr

/-- **§ 73 Abs 1 (Vorbehalt, je Lesart):** Finden die Vorschriften der §§ 66 bis 69 Anwendung? Ohne andere Bestimmung `besteht`; mit gleichzeitig getroffener anderer Bestimmung sagt § 73 nichts (‚nicht geregelt‘: es gilt die Bestimmung des Vertrags). Mit später getroffener: nach dem Wortlaut `besteht` (der Vorbehalt nennt nur die gleichzeitige), nach der Gegenlesart ‚nicht geregelt‘ wie die gleichzeitige.
    * @key p73/abs1 -/
def anwendbarNach73 (l : Lesart73) : AndereBestimmung73 → Ausgang
  | .keine => .besteht
  | .gleichzeitig => .nichtGeregelt
  | .spaeter => match l with
    | .wortlaut => .besteht
    | .vertragsaenderungGehtVor => .nichtGeregelt

/-- **§ 73 Abs 1 (Vorbehalt, Hauptlesart):** nach dem Wortlaut (`anwendbarNach73 .wortlaut`).
    * @key p73/abs1 -/
def anwendbar73 (b : AndereBestimmung73) : Ausgang :=
  anwendbarNach73 .wortlaut b

/-- **Verweis anwenden:** Ist der Verweis anwendbar (`besteht`), gilt der ganze Zielsatz mit seinem Ergebnis; sagt § 73 nichts, ‚nicht geregelt‘; ist er `offen`, bleibt ein Zielergebnis ‚nicht geregelt‘, sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein für § 73 Abs 1. -/
def anwenden73 (anwendbar ziel : Ausgang) : Ausgang :=
  match anwendbar with
  | .besteht => ziel
  | .offen => if ziel = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- Die Vorschriften über die Einzahlung von Stammeinlagen, auf die verwiesen sein könnte. -/
inductive Ziel73 where
  | p66
  | p67
  | p68
  | p69
  | p70
  | p71
  deriving DecidableEq, Repr

/-- **§ 73 Abs 1 (Umfang des Verweises):** Verwiesen ist auf ‚§ 66 bis 69‘: für diese wie `anwendbar73` (die Bausteine `androhung73` bis `verkauf73` rechnen über `verweisung73` mit ihrem Paragraphen); § 70 (Ausfallhaftung) und § 71 (Erlassverbot) macht § 73 nicht anwendbar (‚nicht geregelt‘).
    * @key p73/abs1 -/
def verweisung73 (b : AndereBestimmung73) : Ziel73 → Ausgang
  | .p70 | .p71 => .nichtGeregelt
  | _ => anwendbar73 b

/-- **§ 73 Abs 1 mit § 66 Abs 1:** Androhung des Ausschlusses wegen eines säumigen Nachschusses: `Kaduzierung66.androhung66`, durch den Verweis (`anwenden73`).
    * @key p73/abs1 -/
def androhung73 (b : AndereBestimmung73) (einzahlungRechtzeitig : Wertung) (saeumige angedroht : Nat) (rekommandiert : Bool) : Option Ausgang :=
  (Kaduzierung66.androhung66 einzahlungRechtzeitig saeumige angedroht rekommandiert).map (anwenden73 (verweisung73 b .p66))

/-- **§ 73 Abs 1 mit § 66 Abs 2:** Ausschluss wegen eines säumigen Nachschusses: `Kaduzierung66.ausschluss66` (auch die Monatsfrist, OGH RS0059920), durch den Verweis.
    * @key p73/abs1 -/
def ausschluss73 (b : AndereBestimmung73) (k : Fristkalender) (v : Kaduzierung66.Verfahren66) : Option Ausgang :=
  (Kaduzierung66.ausschluss66 k v).map (anwenden73 (verweisung73 b .p66))

/-- **§ 73 Abs 1 mit § 66 Abs 2 Satz 2 und § 69:** Verlust der Position: `Kaduzierung66.verlust66`, durch den Verweis.
    * @key p73/abs1 -/
def verlust73 (b : AndereBestimmung73) (ausschluss : Ausgang) (p : Kaduzierung66.Position66) : Ausgang :=
  anwenden73 (verweisung73 b .p69) (Kaduzierung66.verlust66 ausschluss p)

/-- **§ 73 Abs 1 und 2 mit § 67:** Haftet der Rechtsvorgänger für den begehrten Betrag? Nach Abs 1 wie `Kaduzierung66.haftungDesVormanns67`, durch den Verweis. Abs 2: ‚nur bis zu dem Betrage, auf den die Nachschußpflicht zur Zeit der Anmeldung seines Austrittes … beschränkt war‘ (notwendige Bedingung): über dieser Grenze `ausgeschlossen`.
    * @key p73/abs1
    * @key p73/abs2 -/
def haftungDesVormanns73 (b : AndereBestimmung73) (kaduzierung : Ausgang) (imZeitraum : Wertung) (stufe : Nat)
    (beimNachfolgerNichtZuErlangen : Wertung) (grenzeBeiAnmeldungDesAustritts begehrt : Nat) : Ausgang :=
  if grenzeBeiAnmeldungDesAustritts < begehrt then .ausgeschlossen
  else anwenden73 (verweisung73 b .p67) (Kaduzierung66.haftungDesVormanns67 kaduzierung imZeitraum stufe beimNachfolgerNichtZuErlangen)

/-- **§ 73 Abs 2 mit § 67 Abs 1 (Betrag):** Wofür der Rechtsvorgänger höchstens haftet: der Haftungsbetrag nach `Kaduzierung66.haftungsbetrag67`, höchstens die Grenze bei Anmeldung seines Austritts. `none` wie `Kaduzierung66.haftungsbetrag67`.
    * @key p73/abs2 -/
def haftungsbetrag73 (rueckstand spaeterFaellig verzugszinsen erlangt grenzeBeiAnmeldungDesAustritts : Nat) : Option Nat :=
  (Kaduzierung66.haftungsbetrag67 rueckstand spaeterFaellig verzugszinsen erlangt).map (min grenzeBeiAnmeldungDesAustritts)

/-- **§ 73 Abs 1 mit § 68 Abs 1:** Verkauf des Geschäftsanteils: `Kaduzierung66.verkaufMoeglich68`, durch den Verweis.
    * @key p73/abs1 -/
def verkauf73 (b : AndereBestimmung73) (kaduzierung : Ausgang) (rechtsvorgaengerVorhanden : Bool) (vonRechtsvorgaengernNichtZuErlangen : Wertung) : Ausgang :=
  anwenden73 (verweisung73 b .p68) (Kaduzierung66.verkaufMoeglich68 kaduzierung rechtsvorgaengerVorhanden vonRechtsvorgaengernNichtZuErlangen)

/-! ## Rückzahlung (§ 74 Abs 1 bis 3) -/

/-- **§ 74 Abs 1:** Ist die Rückzahlung des Gesamtbetrags durch Abs 1 gedeckt? ‚soweit sie nicht zur Deckung eines bilanzmäßigen Verlustes am Stammkapital erforderlich sind‘: `ja`, wenn der Gesamtbetrag den eingezahlten Nachschüssen abzüglich des zur Deckung erforderlichen Betrags (Eingabe) nicht übersteigt, sonst `nein`. Mehr zurückgezahlt als eingezahlt: `none`.
    * @key p74/abs1 -/
def rueckzahlbar74 (eingezahlt zurDeckungErforderlich gesamtbetrag : Nat) : Option Wertung :=
  if eingezahlt < gesamtbetrag then none
  else some (Wertung.ofBool (decide (gesamtbetrag ≤ eingezahlt - zurDeckungErforderlich)))

/-- **§ 74 Abs 2 (Ende der drei Monate, offener Rahmen):** Drei Monate nach der Veröffentlichung des Rückzahlungsbeschlusses (`Datum.plusMonate`). ‚nicht vor Ablauf‘ ist eine Wartefrist für die Gesellschaft; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen `Regel.keine` und `Regel.art5` (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key p74/abs2 -/
def sperrfristEnde74 (k : Fristkalender) (veroeffentlichung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusMonate veroeffentlichung.val 3).toTag

/-- **§ 74 Abs 2 (Art der Veröffentlichung):** Ist der Beschluss ‚in der im § 55 bestimmten Art veröffentlicht‘? Ohne Veröffentlichung in den Bekanntmachungsblättern `nein`. Sind auch die bekannten Gläubiger verständigt und hat die Bekanntmachung den Inhalt nach § 55 Abs 2 Satz 2 (`Kapitalherabsetzung54.bekanntmachungVollstaendig55`), `ja`; sonst `offen` (Wortlautfrage: nur die Art des Mediums oder alles nach § 55).
    * @key p74/abs2 -/
def veroeffentlichtWie55_74 (inDenBekanntmachungsblaettern bekannteGlaeubigerVerstaendigt bereitschaftErklaert hinweisAufZustimmung : Bool) : Wertung :=
  if !inDenBekanntmachungsblaettern then .nein
  else if bekannteGlaeubigerVerstaendigt && Kapitalherabsetzung54.bekanntmachungVollstaendig55 bereitschaftErklaert hinweisAufZustimmung then .ja
  else .offen

/-- Was ‚solcher Nachschüsse‘ in § 74 Abs 3 meint (Lesart, keine Voreinstellung). -/
inductive Lesart74 where
  /-- Alle Nachschüsse einer Gesellschaft mit der Bestimmung, dass vor Volleinzahlung eingefordert werden kann. -/
  | alleNachschuesse
  /-- Nur die vor der Volleinzahlung eingeforderten Nachschüsse. -/
  | nurVorVolleinzahlungEingeforderte
  deriving DecidableEq, Repr

/-- **§ 74 Abs 3 (eine Lesart):** Erlaubt der Vertrag die Einforderung von Nachschüssen schon vor vollständiger Einzahlung der Stammeinlagen, kann ‚die Zurückzahlung solcher Nachschüsse vor der Volleinzahlung des Stammkapitals nicht erfolgen‘: `ausgeschlossen`, solange das Stammkapital nicht voll eingezahlt ist und der Nachschuss nach der Lesart erfasst ist; sonst ‚nicht geregelt‘.
    * @key p74/abs3 -/
def sperreNach74 (l : Lesart74) (bestimmungImVertrag stammkapitalVollEingezahlt vorVolleinzahlungEingefordert : Bool) : Ausgang :=
  let erfasst := match l with
    | .alleNachschuesse => true
    | .nurVorVolleinzahlungEingeforderte => vorVolleinzahlungEingefordert
  if bestimmungImVertrag && !stammkapitalVollEingezahlt && erfasst then .ausgeschlossen else .nichtGeregelt

/-- **§ 74 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p74/abs3 -/
def sperre74 (bestimmungImVertrag stammkapitalVollEingezahlt vorVolleinzahlungEingefordert : Bool) : Ausgang :=
  Vertragsaenderung49.beide49 (sperreNach74 .alleNachschuesse bestimmungImVertrag stammkapitalVollEingezahlt vorVolleinzahlungEingefordert)
    (sperreNach74 .nurVorVolleinzahlungEingeforderte bestimmungImVertrag stammkapitalVollEingezahlt vorVolleinzahlungEingefordert)

/-- **§ 74 Abs 1 bis 3 (Rückzahlung):** Darf die Gesellschaft am Tag `zahlung` an die Gesellschafter zurückzahlen? Befugnis nach Abs 1 (`rueckzahlbar74` für den Gesamtbetrag), notwendige Bedingungen nach Abs 2 (‚kann nur‘): an sämtliche Gesellschafter nach Verhältnis ihrer Stammeinlagen (`verteilung`: je Gesellschafter das Paar Stammeinlage, Rückzahlung; `verhaeltnisGleich72`), veröffentlicht in der Art des § 55 (Wertung, `veroeffentlichtWie55_74`) und nicht vor Ablauf der drei Monate (`sperrfristEnde74`); und die Sperre des Abs 3 (`sperre74`). Kleene-‚und‘: `besteht`, `ausgeschlossen` oder `offen`. Unmögliche Eingaben (keine Gesellschafter, eine Stammeinlage null, mehr zurück als eingezahlt): `none`.
    * @key p74/abs1
    * @key p74/abs2
    * @key p74/abs3 -/
def rueckzahlung74 (k : Fristkalender) (eingezahlt zurDeckungErforderlich : Nat) (verteilung : List (Nat × Nat))
    (veroeffentlicht : Wertung) (veroeffentlichung zahlung : KalenderTag) (sperre : Ausgang) : Option Ausgang :=
  match rueckzahlbar74 eingezahlt zurDeckungErforderlich (Gesellschaftsvertrag4.summe6 (verteilung.map (·.2))),
      verhaeltnisGleich72 verteilung with
  | some abs1, some imVerhaeltnis =>
    let abgelaufen := Wertung.nicht ((sperrfristEnde74 k veroeffentlichung).rechtzeitig zahlung.val.toTag)
    let w := Wertung.und abs1 (Wertung.und (Wertung.ofBool imVerhaeltnis) (Wertung.und veroeffentlicht abgelaufen))
    some (if sperre = .ausgeschlossen ∨ w = .nein then .ausgeschlossen
      else if sperre = .offen then .offen
      else ausWertung61 w)
  | _, _ => none

/-! ## Haftung, Grenze und Bilanz (§ 74 Abs 4 bis 6) -/

/-- **§ 74 Abs 4 mit § 83 Abs 1 (Empfänger):** Eine Rückzahlung ohne Beobachtung der Vorschriften (`rueckzahlung74` nicht `besteht`) macht den Empfänger ‚nach Maßgabe‘ des § 83 haftbar: `Kapitalerhaltung82.rueckersatz83` mit der Zahlung zu seinen Gunsten und dem Verstoß gegen das Gesetz als Wertung (zulässig: kein Verstoß); ein Nachschuss ist kein Gewinnanteil, der Schutz des Abs 1 Satz 2 greift nicht.
    * @key p74/abs4 -/
def haftungDesEmpfaengers74 (rueckzahlung : Ausgang) : Ausgang :=
  Kapitalerhaltung82.rueckersatz83 .ja (Wertung.nicht (alsWertung66 rueckzahlung)) .nein .nein false .nein

/-- **§ 74 Abs 4 mit § 25 Abs 3 Z 1 (Geschäftsführer):** Die mit der Geschäftsführung betrauten Organe haften ‚nach Maßgabe‘ des § 25: `Haftung25.ersatzpflichtZ1_25` mit der Rückgabe von Nachschüssen gegen das Gesetz.
    * @key p74/abs4 -/
def haftungDerGeschaeftsfuehrer74 (rueckzahlung : Ausgang) : Ausgang :=
  Haftung25.ersatzpflichtZ1_25 .rueckgabeVonNachschuessen .ja (Wertung.nicht (alsWertung66 rueckzahlung))

/-- **§ 74 Abs 4 mit § 83 Abs 2 (übrige Gesellschafter):** Die übrigen Gesellschafter haften ‚nach Maßgabe‘ des § 83: `Kapitalerhaltung82.ausfallhaftung83` mit dem Rückersatz des Empfängers (`haftungDesEmpfaengers74`) und dem Abgang am Stammkapital.
    * @key p74/abs4 -/
def haftungDerUebrigen74 (rueckzahlung : Ausgang) (vomEmpfaengerNichtZuErlangen vonDenGeschaeftsfuehrernNichtZuErlangen : Wertung) (abgang : Nat) : Ausgang :=
  Kapitalerhaltung82.ausfallhaftung83 (haftungDesEmpfaengers74 rueckzahlung) vomEmpfaengerNichtZuErlangen vonDenGeschaeftsfuehrernNichtZuErlangen abgang

/-- **§ 72 Abs 2 und § 74 Abs 5 (Grenze):** Ist ein weiterer eingeforderter Betrag innerhalb der Grenze der Nachschusspflicht? ‚Zurückgezahlte Nachschüsse kommen … nicht in Anrechnung‘: Sie bleiben im bisher eingeforderten Betrag (Eingabe) und werden nicht abgezogen. Innerhalb ‚nicht geregelt‘ (die Pflicht folgt aus `nachschusspflicht72`), darüber `ausgeschlossen` (Abs 2: ‚muß … beschränkt werden‘). Bisher mehr eingefordert als die Grenze: `none`.
    * @key p72/abs2
    * @key p74/abs5 -/
def innerhalbDerGrenze74 (grenze bisherEingefordert begehrt : Nat) : Option Ausgang :=
  if grenze < bisherEingefordert then none
  else some (notwendigeBedingung (Wertung.ofBool (decide (bisherEingefordert + begehrt ≤ grenze))))

/-- **§ 74 Abs 6:** Den in die Aktiven aufgenommenen Nachschussansprüchen ‚muß … ein gleicher Kapitalsbetrag in den Passiven gegenübergestellt werden‘: Pflicht `besteht`, wenn Ansprüche aktiviert sind, sonst ‚nicht geregelt‘.
    * @key p74/abs6 -/
def pflichtZumPassivposten74 (aktivierteNachschussansprueche : Nat) : Ausgang :=
  folgeWenn (Wertung.ofBool (decide (0 < aktivierteNachschussansprueche)))

/-- **§ 74 Abs 6:** Ist der Passivposten gleich hoch wie die aktivierten Ansprüche? Tatfrage.
    * @key p74/abs6 -/
def passivpostenEntspricht74 (aktivierteNachschussansprueche passivposten : Nat) : Bool :=
  decide (aktivierteNachschussansprueche = passivposten)

/-! ## Sätze -/

/-- § 72 Abs 1 und RS0129664, RS0129666: Vertrag `besteht`, Zuschuss ‚nicht geregelt‘, Syndikatsvertrag `ausgeschlossen`. -/
theorem unterliegt72_beispiele :
    unterliegt72 .gesellschaftsvertrag = .besteht ∧ unterliegt72 .zuschuss = .nichtGeregelt ∧
    unterliegt72 .syndikatsvertrag = .ausgeschlossen := by decide

/-- **§ 72 Abs 2:** Ohne Beschränkung wirkungslos; das Doppelte der Stammeinlagen (4 000 und 6 000 Euro) wirksam; nicht im Verhältnis `offen`; keine Gesellschafter oder Stammeinlage null `none`. -/
theorem bestimmung72_beispiele :
    bestimmungWirksam72 none = some .ausgeschlossen ∧
    bestimmungWirksam72 (some (grenzenVielfaches72 2 [400000, 600000])) = some .besteht ∧
    bestimmungWirksam72 (some [(400000, 800000), (600000, 1000000)]) = some .offen ∧
    bestimmungWirksam72 (some [(400000, 800000), (600000, 1200001)]) = some .offen ∧
    bestimmungWirksam72 (some []) = none ∧
    bestimmungWirksam72 (some [(400000, 800000), (0, 0)]) = none := by decide

/-- **Satz (§ 72 Abs 2 und RS0131801, für alle Stammeinlagen):** Ein Vielfaches der übernommenen Stammeinlagen ist stets nach dem Verhältnis bestimmt; die Bestimmung ist wirksam, wenn es Gesellschafter gibt und keine Stammeinlage null ist. -/
theorem vielfaches72_wirksam (v s : Nat) (l : List Nat) (hs : 0 < s) (hl : ∀ x ∈ l, 0 < x) :
    bestimmungWirksam72 (some (grenzenVielfaches72 v (s :: l))) = some .besteht := by
  have h0 : ¬ (s = 0) := by omega
  have h1 : ∀ x ∈ l, ¬ (x = 0) := fun x hx => by have := hl x hx; omega
  simp only [bestimmungWirksam72, grenzenVielfaches72, verhaeltnisGleich72, List.map_cons, List.any_cons, List.all_cons,
    List.any_map, List.all_map]
  have ha : l.any (fun x => decide (x = 0)) = false := by
    rw [List.any_eq_false]; intro x hx; simpa using h1 x hx
  have hb : l.all (fun x => decide (x * v * s = s * v * x)) = true := by
    rw [List.all_eq_true]; intro x _; simp only [decide_eq_true_eq]
    rw [Nat.mul_comm x v, Nat.mul_comm s v, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm x s]
  simp [Function.comp_def, h0, ha, hb]

/-- **Spannung (RS0131800):** Wirksame Bestimmung und Beschluss: nach dem Wortlaut eingefordert, nach der Rechtsprechung ausgeschlossen, solange die offenen Stammeinlagen nicht eingefordert sind; beide Sichten zusammen `offen`. Wirkungslose Bestimmung: in beiden ausgeschlossen. Ohne Bestimmung ‚nicht geregelt‘. -/
theorem einforderung72_wortlaut_und_rechtsprechung :
    einforderung72 .wortlaut .besteht .ja .nein = .besteht ∧ einforderung72 .rechtsprechung .besteht .ja .nein = .ausgeschlossen ∧
    einforderung72 .rechtsprechung .besteht .ja .ja = .besteht ∧ einforderung72 .rechtsprechung .besteht .ja .offen = .offen ∧
    einforderungBeide72 .besteht .ja .nein = .offen ∧ einforderungBeide72 .besteht .ja .ja = .besteht ∧
    einforderung72 .wortlaut .ausgeschlossen .ja .ja = .ausgeschlossen ∧ einforderungBeide72 .ausgeschlossen .ja .ja = .ausgeschlossen ∧
    einforderung72 .wortlaut .nichtGeregelt .ja .ja = .nichtGeregelt ∧ einforderung72 .wortlaut .besteht .nein .ja = .nichtGeregelt ∧
    einforderung72 .wortlaut .offen .ja .ja = .offen ∧ einforderung72 .wortlaut .offen .nein .ja = .nichtGeregelt ∧
    einforderungBeide72 .besteht .nein .ja = .nichtGeregelt := by decide

/-- **Grenze (§ 72 Abs 3):** Eingefordert 10 000 Euro, Stammeinlagen 4 000 von 10 000 Euro: 4 000 Euro geschuldet, 4 000,01 Euro ‚nicht geregelt‘; unwirksame Einforderung ausgeschlossen; unmögliche Zahlen `none`. -/
theorem nachschusspflicht72_grenze :
    nachschusspflicht72 .besteht 400000 1000000 1000000 400000 = some .besteht ∧
    nachschusspflicht72 .besteht 400000 1000000 1000000 400001 = some .nichtGeregelt ∧
    nachschusspflicht72 .ausgeschlossen 400000 1000000 1000000 400001 = some .ausgeschlossen ∧
    nachschusspflicht72 .offen 400000 1000000 1000000 400000 = some .offen ∧
    nachschusspflicht72 .besteht 400000 0 1000000 0 = none ∧
    nachschusspflicht72 .besteht 400000 1000000 0 0 = none := by decide

/-- **Abgleich mit `GmbHG.Stammeinlagen61` (§ 72 Abs 3 und § 63 Abs 2, für alle Beträge):** Bei wirksamer Einforderung rechnet die Pflicht wie die Einforderung nach § 63 Abs 2 ohne andere Bestimmung, wenn die Stammeinlagen als Bareinlagen eingesetzt werden. -/
theorem nachschusspflicht72_wie_63 (e s g b : Nat) :
    nachschusspflicht72 .besteht e s g b = Stammeinlagen61.einforderungImVerhaeltnis63 false e s g b := by
  unfold nachschusspflicht72 Stammeinlagen61.einforderungImVerhaeltnis63
  cases Kapitalerhoehung52.imVerhaeltnis52 e s g b with
  | none => rfl
  | some v => cases v <;> rfl

/-- **Abweichung von § 63 Abs 2:** Stammeinlagen 4 000 und 6 000 Euro, davon 3 000 Euro des zweiten als Sacheinlage: § 63 verteilt eine Einforderung von 7 000 Euro nach den Bareinlagen (4 000 zu 3 000 Euro, auf den ersten 4 000 Euro), § 72 einen Nachschuss nach den Stammeinlagen (auf den ersten 2 800 Euro). -/
theorem nachschusspflicht72_und_63 :
    Stammeinlagen61.einforderungImVerhaeltnis63 false 400000 700000 700000 400000 = some .besteht ∧
    nachschusspflicht72 .besteht 400000 1000000 700000 400000 = some .nichtGeregelt ∧
    nachschusspflicht72 .besteht 400000 1000000 700000 280000 = some .besteht := by decide

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 72 mit § 50 Abs 4, für alle Zahlen):** Sind alle Gesellschafter betroffen, ist die Einführung der Nachschusspflicht nach beiden Sichten gleich zu beurteilen, nie `offen`. -/
theorem einfuehrung72_nie_offen (g z : Nat) : einfuehrung72 g z ≠ some .offen := by
  unfold einfuehrung72 Vertragsaenderung49.zustimmung50 Vertragsaenderung49.zustimmungNach50
  by_cases h : g < g ∨ g < z ∨ g < z ∨ z < z ∨ (Vertragsaenderung49.Eingriff50.nachschusspflicht ≠ .keiner ∧ g = 0)
  · simp only [h, ite_true]; simp
  · simp only [h, ite_false]
    by_cases hz : z = g <;> simp [hz, Vertragsaenderung49.beide49, notwendigeBedingung, Wertung.ofBool]

/-- **§ 72 mit § 50 Abs 4:** Alle drei stimmen zu: ‚nicht geregelt‘ (die Bedingung ist erfüllt); zwei von drei: `ausgeschlossen`. Wären nur zwei von drei betroffen und stimmten diese zu, wichen die Sichten ab (`offen`). -/
theorem einfuehrung72_beispiele :
    einfuehrung72 3 3 = some .nichtGeregelt ∧ einfuehrung72 3 2 = some .ausgeschlossen ∧ einfuehrung72 3 4 = none ∧
    Vertragsaenderung49.zustimmung50 .nachschusspflicht 3 2 2 2 = some .offen := by decide

/-- **Abgleich mit `GmbHG.Kaduzierung66` (§ 73 Abs 1 mit § 66, für alle Verfahren):** Ohne andere Bestimmung rechnet der Ausschluss wegen eines säumigen Nachschusses wie § 66, auch die Monatsfrist (RS0059920). -/
theorem ausschluss73_wie_66 (k : Fristkalender) (v : Kaduzierung66.Verfahren66) :
    ausschluss73 .keine k v = Kaduzierung66.ausschluss66 k v := by
  unfold ausschluss73
  cases Kaduzierung66.ausschluss66 k v <;> rfl

/-- **Abgleich mit `GmbHG.Kaduzierung66` (§ 73 Abs 1 mit § 66 Abs 1, für alle Eingaben):** Die Androhung rechnet ohne andere Bestimmung wie § 66. -/
theorem androhung73_wie_66 (w : Wertung) (s a : Nat) (r : Bool) :
    androhung73 .keine w s a r = Kaduzierung66.androhung66 w s a r := by
  unfold androhung73
  cases Kaduzierung66.androhung66 w s a r <;> rfl

/-- **§ 73 Abs 1, Nachfrist bis zum Feiertag:** Ausschluss am 10. 12. 2026 nach dem Muster-Verfahren: ohne andere Bestimmung wirksam, mit gleichzeitiger anderer Bestimmung ‚nicht geregelt‘, mit späterer nach dem Wortlaut wirksam wie ohne; Erklärung am 9. 12. zu früh, auch mit späterer anderer Bestimmung ausgeschlossen. Verwiesen sind §§ 66 bis 69, nicht §§ 70 und 71. -/
theorem verweisung73_beispiele :
    ausschluss73 .keine (argKalender .offen) (Kaduzierung66.musterVerfahren66 (kt 2026 12 10)) = some .besteht ∧
    ausschluss73 .gleichzeitig (argKalender .offen) (Kaduzierung66.musterVerfahren66 (kt 2026 12 10)) = some .nichtGeregelt ∧
    ausschluss73 .spaeter (argKalender .offen) (Kaduzierung66.musterVerfahren66 (kt 2026 12 10)) = some .besteht ∧
    ausschluss73 .keine (argKalender .offen) (Kaduzierung66.musterVerfahren66 (kt 2026 12 9)) = some .ausgeschlossen ∧
    ausschluss73 .spaeter (argKalender .offen) (Kaduzierung66.musterVerfahren66 (kt 2026 12 9)) = some .ausgeschlossen ∧
    verweisung73 .keine .p66 = .besteht ∧ verweisung73 .keine .p69 = .besteht ∧
    verweisung73 .keine .p70 = .nichtGeregelt ∧ verweisung73 .keine .p71 = .nichtGeregelt ∧
    verlust73 .keine .besteht .geleisteteEinzahlungen = .besteht ∧ verlust73 .keine .ausgeschlossen .geleisteteEinzahlungen = .ausgeschlossen ∧ verlust73 .gleichzeitig .besteht .geleisteteEinzahlungen = .nichtGeregelt ∧
    verkauf73 .keine .besteht false .nein = .besteht ∧ verkauf73 .spaeter .besteht false .nein = .besteht ∧
    verkauf73 .spaeter .besteht true .nein = .nichtGeregelt := by decide +kernel

/-- **Grenze (§ 73 Abs 2):** Grenze bei Anmeldung des Austritts 5 000 Euro: Haftung für 5 000 Euro wie § 67, für 5 000,01 Euro ausgeschlossen; der Haftungsbetrag von 6 000 Euro wird auf 5 000 Euro begrenzt. -/
theorem vormann73_grenze :
    haftungDesVormanns73 .keine .besteht .ja 0 .ja 500000 500000 = .besteht ∧
    haftungDesVormanns73 .keine .besteht .ja 0 .ja 500000 500001 = .ausgeschlossen ∧
    haftungDesVormanns73 .gleichzeitig .besteht .ja 0 .ja 500000 500000 = .nichtGeregelt ∧
    haftungDesVormanns73 .keine .ausgeschlossen .ja 0 .ja 500000 500000 = .ausgeschlossen ∧
    haftungsbetrag73 550000 0 50000 0 500000 = some 500000 ∧ haftungsbetrag73 300000 0 0 0 500000 = some 300000 ∧
    haftungsbetrag73 0 0 0 0 500000 = none ∧ haftungsbetrag73 300000 0 50000 10000 500000 = some 340000 := by decide

/-- **§ 74 Abs 2, Fristende auf einem Feiertag:** Veröffentlichung am Dienstag, 8. 9. 2026; die drei Monate enden rechnerisch am Feiertag 8. 12. 2026: ohne Verschiebung dort, nach Art 5 EuFrÜb am 9. 12. Rückzahlung (sonst zulässig) am 8. 12. zu früh, am 9. 12. `offen`, am 10. 12. zulässig; vor der Veröffentlichung zu früh. -/
theorem rueckzahlung74_feiertag :
    sperrfristEnde74 (argKalender .offen) (kt 2026 9 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 12 8) .nichtGeregelt
      = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 12 9) .nichtGeregelt
      = some .offen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = some .besteht ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 9 7) .nichtGeregelt
      = some .ausgeschlossen := by decide +kernel

/-- **§ 74 Abs 2, Samstag:** Veröffentlichung am 5. 9. 2026; Ende rechnerisch am Samstag, 5. 12. 2026, nach Art 5 EuFrÜb am Montag, 7. 12.: Rückzahlung am 5. 12. zu früh, am 6. und 7. 12. `offen`, am 8. 12. zulässig. -/
theorem rueckzahlung74_samstag :
    sperrfristEnde74 (argKalender .offen) (kt 2026 9 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    rueckzahlung74 (argKalender .offen) 1000000 0 [(1, 1000000)] .ja (kt 2026 9 5) (kt 2026 12 5) .nichtGeregelt = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 1000000 0 [(1, 1000000)] .ja (kt 2026 9 5) (kt 2026 12 6) .nichtGeregelt = some .offen ∧
    rueckzahlung74 (argKalender .offen) 1000000 0 [(1, 1000000)] .ja (kt 2026 9 5) (kt 2026 12 7) .nichtGeregelt = some .offen ∧
    rueckzahlung74 (argKalender .offen) 1000000 0 [(1, 1000000)] .ja (kt 2026 9 5) (kt 2026 12 8) .nichtGeregelt = some .besteht := by
  decide +kernel

/-- **§ 74 Abs 1 bis 3:** Eingezahlt 20 000 Euro, zur Deckung erforderlich 5 000 Euro: 15 000 Euro rückzahlbar, 15 000,01 Euro nicht; nicht im Verhältnis: ausgeschlossen; nicht veröffentlicht: ausgeschlossen, offene Art `offen`; Sperre nach Abs 3 ausgeschlossen, offene Lesart `offen`; mehr zurück als eingezahlt, keine Gesellschafter oder Stammeinlage null `none`. -/
theorem rueckzahlung74_beispiele :
    rueckzahlbar74 2000000 500000 1500000 = some .ja ∧ rueckzahlbar74 2000000 500000 1500001 = some .nein ∧
    rueckzahlbar74 2000000 500000 2000001 = none ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900001)] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 800000)] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .nein (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .offen (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = some .offen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 12 10) .ausgeschlossen
      = some .ausgeschlossen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 600000), (600000, 900000)] .ja (kt 2026 9 8) (kt 2026 12 10) .offen
      = some .offen ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(400000, 1100000), (600000, 1650000)] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt
      = none ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt = none ∧
    rueckzahlung74 (argKalender .offen) 2000000 500000 [(0, 0)] .ja (kt 2026 9 8) (kt 2026 12 10) .nichtGeregelt = none := by
  decide +kernel

/-- **§ 74 Abs 2 und 3:** Veröffentlicht mit allem nach § 55 `ja`, nur in den Blättern `offen`, gar nicht `nein`. Sperre: Bestimmung im Vertrag und nicht voll eingezahlt: vor Volleinzahlung eingeforderte gesperrt (beide Lesarten), andere `offen`; voll eingezahlt oder ohne Bestimmung ‚nicht geregelt‘. -/
theorem veroeffentlichung74_sperre74_beispiele :
    veroeffentlichtWie55_74 true true true true = .ja ∧ veroeffentlichtWie55_74 true false true true = .offen ∧
    veroeffentlichtWie55_74 true true true false = .offen ∧ veroeffentlichtWie55_74 false true true true = .nein ∧
    sperre74 true false true = .ausgeschlossen ∧ sperre74 true false false = .offen ∧
    sperreNach74 .alleNachschuesse true false false = .ausgeschlossen ∧
    sperreNach74 .nurVorVolleinzahlungEingeforderte true false false = .nichtGeregelt ∧
    sperre74 true true true = .nichtGeregelt ∧ sperre74 false false true = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Kapitalherabsetzung54` (§ 74 Abs 2 und § 55 Abs 2, § 56 Abs 1):** Veröffentlichung am 8. 9. 2026: Die Meldefrist des § 55 endet in beiden ihrer Rahmen am 9. 12. 2026, § 56 lässt die Anmeldung am 10. 12. zu und am 9. 12. nicht; die Sperrfrist des § 74 hat den weiteren Rahmen (8. oder 9. 12.). -/
theorem sperrfrist74_und_55 :
    Kapitalherabsetzung54.meldefristEnde55 (argKalender .offen) ⟨2026, 9, 8⟩ = .am (tagNr 2026 12 9) ∧
    sperrfristEnde74 (argKalender .offen) (kt 2026 9 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    Kapitalherabsetzung54.anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ = .ausgeschlossen ∧
    Kapitalherabsetzung54.anmeldungDerAbaenderung56 (argKalender .offen) ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ = .nichtGeregelt := by
  decide +kernel

/-- **§ 74 Abs 4:** Unzulässige Rückzahlung: Empfänger zum Rückersatz, Geschäftsführer zum Ersatz verpflichtet, die übrigen haften, wenn weder vom Empfänger noch von den Geschäftsführern zu erlangen und das Stammkapital vermindert ist. Zulässige Rückzahlung: keine Haftung; offene: `offen`. -/
theorem haftung74_beispiele :
    haftungDesEmpfaengers74 .ausgeschlossen = .besteht ∧ haftungDerGeschaeftsfuehrer74 .ausgeschlossen = .besteht ∧
    haftungDerUebrigen74 .ausgeschlossen .ja .ja 300000 = .besteht ∧ haftungDerUebrigen74 .ausgeschlossen .ja .nein 300000 = .nichtGeregelt ∧
    haftungDerUebrigen74 .ausgeschlossen .ja .ja 0 = .nichtGeregelt ∧
    haftungDesEmpfaengers74 .besteht = .nichtGeregelt ∧ haftungDerGeschaeftsfuehrer74 .besteht = .nichtGeregelt ∧
    haftungDerUebrigen74 .besteht .ja .ja 300000 = .nichtGeregelt ∧
    haftungDesEmpfaengers74 .offen = .offen ∧ haftungDerGeschaeftsfuehrer74 .offen = .offen := by decide

/-- **Abgleich mit `GmbHG.Kapitalerhaltung82` und `GmbHG.Haftung25` (§ 74 Abs 4, für alle Ergebnisse der Rückzahlung):** Der Empfänger haftet genau so wie die Geschäftsführer. -/
theorem empfaenger74_wie_83 (r : Ausgang) : haftungDesEmpfaengers74 r = haftungDerGeschaeftsfuehrer74 r := by
  cases r <;> decide

/-- **§ 72 Abs 2 und § 74 Abs 5:** Grenze 20 000 Euro, bisher 10 000 Euro eingefordert und zurückgezahlt (zählt weiter): weitere 10 000 Euro innerhalb, 10 000,01 Euro ausgeschlossen; bisher mehr als die Grenze `none`. Passivposten: Pflicht bei aktivierten Ansprüchen; gleicher Betrag wie § 58 Satz 2 für einen einzigen Betrag. -/
theorem grenze74_passivposten74_beispiele :
    innerhalbDerGrenze74 2000000 1000000 1000000 = some .nichtGeregelt ∧
    innerhalbDerGrenze74 2000000 1000000 1000001 = some .ausgeschlossen ∧
    innerhalbDerGrenze74 2000000 2000001 0 = none ∧ innerhalbDerGrenze74 2000000 2000000 0 = some .nichtGeregelt ∧
    pflichtZumPassivposten74 500000 = .besteht ∧ pflichtZumPassivposten74 1 = .besteht ∧ pflichtZumPassivposten74 0 = .nichtGeregelt ∧
    passivpostenEntspricht74 500000 500000 = true ∧ passivpostenEntspricht74 500000 499999 = false := by decide

/-- **Abgleich mit `GmbHG.Kapitalherabsetzung54` (§ 74 Abs 6 und § 58 Satz 2, für alle Beträge):** Der Passivposten für einen Betrag entspricht nach beiden Bestimmungen demselben Betrag. -/
theorem passivposten74_wie_58 (a p : Nat) :
    passivpostenEntspricht74 a p = Kapitalherabsetzung54.passivpostEntspricht58 p [a] := by
  simp [passivpostenEntspricht74, Kapitalherabsetzung54.passivpostEntspricht58, Kapitalherabsetzung54.passivpost58,
    Gesellschaftsvertrag4.summe6, eq_comm]

/-- **§ 73 Abs 1, Lesarten (für alle Eingaben):** Die Lesarten weichen genau bei der später getroffenen anderen Bestimmung ab; dort gilt nach dem Wortlaut der Verweis (`besteht`), nach der Gegenlesart nicht (‚nicht geregelt‘). -/
theorem lesarten73_abweichung (b : AndereBestimmung73) :
    (anwendbarNach73 .wortlaut b ≠ anwendbarNach73 .vertragsaenderungGehtVor b ↔ b = .spaeter) ∧
    anwendbarNach73 .wortlaut .spaeter = .besteht ∧
    anwendbarNach73 .vertragsaenderungGehtVor .spaeter = .nichtGeregelt := by
  cases b <;> decide

/-- **§ 73 Abs 1, Umfang des Verweises (für alle Eingaben):** Für §§ 66 bis 69 gilt der Vorbehalt (`anwendbar73`), §§ 70 und 71 macht § 73 nie anwendbar. -/
theorem verweisung73_umfang (b : AndereBestimmung73) :
    verweisung73 b .p66 = anwendbar73 b ∧ verweisung73 b .p69 = anwendbar73 b ∧
    verweisung73 b .p70 = .nichtGeregelt ∧ verweisung73 b .p71 = .nichtGeregelt := by
  cases b <;> decide

end AustrianLawLean.GmbHG.Nachschuesse72
