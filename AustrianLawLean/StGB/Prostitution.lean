import AustrianLawLean.Grundlagen.Wertung

/-!
# Zuführen zur Prostitution, Förderung der Prostitution Minderjähriger, Zuhälterei, grenzüberschreitender Prostitutionshandel (§§ 215, 215a, 216, 217 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 215 (`NOR40050394`), § 215a (`NOR40173702`), § 216 (`NOR40152331`), § 217 (`NOR40050397`).

Zitate:
* **§ 215 StGB:** „Wer eine Person der Prostitution zuführt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 215a StGB:** „Wer eine minderjährige Person, mag sie auch bereits der Prostitution nachgehen, zur Ausübung der Prostitution oder zur Mitwirkung an einer pornographischen Darbietung anwirbt oder einem anderen zu einem solchen Zweck anbietet oder vermittelt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Ebenso ist zu bestrafen, wer eine minderjährige Person, die der Prostitution nachgeht oder an einer pornographischen Darbietung mitwirkt, ausnützt, um sich oder einem anderen einen Vermögensvorteil zuzuwenden. […] Wer die Tat gegen eine unmündige Person, im Rahmen einer kriminellen Vereinigung, unter Anwendung schwerer Gewalt oder so begeht, dass durch die Tat das Leben der Person vorsätzlich oder grob fahrlässig (§ 6 Abs. 3) gefährdet wird oder die Tat einen besonders schweren Nachteil für die Person zur Folge hat, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. […] Wer wissentlich eine pornographische Darbietung, an der eine mündige minderjährige Person mitwirkt, betrachtet, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. Mit Freiheitsstrafe bis zu zwei Jahren ist zu bestrafen, wer wissentlich eine pornographische Darbietung, an der eine unmündige Person mitwirkt, betrachtet. […] An einer pornographischen Darbietung wirkt mit, wer dabei eine auf sich selbst reduzierte, von anderen Lebensäußerungen losgelöste und der sexuellen Erregung eines Betrachters dienende geschlechtliche Handlung an sich selbst, an einer anderen Person oder mit einem Tier vornimmt, eine solche geschlechtliche Handlung an sich vornehmen lässt oder auf solche Weise seine Genitalien oder seine Schamgegend zur Schau stellt.“
* **§ 216 StGB:** „Wer mit dem Vorsatz, sich aus der Prostitution einer anderen Person eine fortlaufende Einnahme zu verschaffen, diese Person ausnützt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Wer mit dem Vorsatz, sich aus der Prostitution einer anderen Person eine fortlaufende Einnahme zu verschaffen, diese Person ausbeutet, sie einschüchtert, ihr die Bedingungen der Ausübung der Prostitution vorschreibt oder mehrere solche Personen zugleich ausnützt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Wer die Tat (Abs. 1 und 2) als Mitglied einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren ist auch zu bestrafen, wer durch Einschüchterung eine Person davon abhält, die Prostitution aufzugeben.“
* **§ 217 StGB:** „Wer eine Person, mag sie auch bereits der Prostitution nachgehen, der Prostitution in einem anderen Staat als in dem, dessen Staatsangehörigkeit sie besitzt oder in dem sie ihren gewöhnlichen Aufenthalt hat, zuführt oder sie hiefür anwirbt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wenn er die Tat jedoch gewerbsmäßig begeht, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. […] Wer eine Person (Abs. 1) mit dem Vorsatz, daß sie in einem anderen Staat als in dem, dessen Staatsangehörigkeit sie besitzt oder in dem sie ihren gewöhnlichen Aufenthalt hat, der Prostitution nachgehe, durch Täuschung über dieses Vorhaben verleitet oder mit Gewalt oder durch gefährliche Drohung nötigt, sich in einen anderen Staat zu begeben, oder sie mit Gewalt oder unter Ausnützung ihres Irrtums über dieses Vorhaben in einen anderen Staat befördert, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt je Paragraph an, ob der Tatbestand erfüllt ist und welche Strafdrohung gilt (mit den Qualifikationen). „Tatbestand nicht erfüllt“ ist ein eigener Ausgang
und nie „straflos“; fehlende Angaben (Wertungen) führen zu `offen`, eine offene Qualifikation zu „strafbar, Rahmen offen“. Das Modul legt keinen allgemeinen Baustein an;
`Rahmen` und `Ergebnis` sind lokal und schmal (später ersetzbar durch `Strafrahmen` und `qualifiziere` des Allgemeinen Teils, Paket 1). Es enthält keine Beratung zu
Straftaten, nur ein Modell der Rechtslage. Der Begriff der gewerbsmäßigen Begehung (§ 70 StGB) und der kriminellen Vereinigung (§ 278 StGB) stehen als Wertungen des Aufrufers.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 215 (25 Treffer), § 215a (0 Treffer), § 216 (41), § 217 (69). Bei § 215, § 216 und § 217 sind nur die ersten zehn gelesen,
die übrigen nicht. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 213, OGH **RS0095330** (`ECLI:AT:OGH0002:1977:RS0095330`, 9Os183/76; 10Os99/77; 13Os175/77; 12Os46/78; 12Os13/79; 9Os55/79; 11Os66/79; 9Os89/79; 11Os3/80; 12Os119/80; 12Os73/81; 13Os52/82; 10Os1717/82; 11Os128/83; 13Os24/84; 12Os180/83; 11Os120/86; 11Os102/86; 13Os144/86; 13Os72/87; 12Os81/87; 15Os131/88; 12Os156/93; 1994-03-03): »"Zuführen" bedeutet nach dem § 215 StGB ein Tätigwerden, welches darauf abzielt, das Opfer in dem Sinne durch gezielte Einflußnahme zur Ausübung der gewerbsmäßigen Unzucht zu veranlassen, daß dessen gesamte Lebensführung in jene einer Prostituierten umgewandelt wird.« Auslegung von „zuführt“ (§ 215): gezielte Einflussnahme mit dem Ziel, die gesamte Lebensführung in die einer Prostituierten umzuwandeln. Wertung `zufuehren`.
* § 215, OGH **RS0095458** (`ECLI:AT:OGH0002:1987:RS0095458`, 13Os4/87; 15Os131/88; 1988-11-08): »"Zuführen" setzt hier (anders als nach §§ 213, 214 StGB) kein unmittelbares Zustandebringen der persönlichen Annäherung zwischen den Unzuchtspartnern, dh keinen persönlichen Kontakt des Täters mit den Partnern voraus.« Ebenso: Das Zuführen setzt keinen persönlichen Kontakt des Täters mit den Partnern voraus (Wertung `zufuehren`).
* § 215, OGH **RS0095393** (`ECLI:AT:OGH0002:1988:RS0095393`, 14Os149/87; 11Os134/93; 14Os79/95; 1995-09-14): »Der Begriff des "Zuführens" ist in beiden Straftatbeständen (der §§ 217 und 215 StGB) im gleichen Sinn zu verstehen, nämlich als "gezielte (und aktive) Einflußnahme auf das Schutzobjekt in der Richtung einer Umwandlung der gesamten Lebensführung in jene einer Prostituierten", wobei dies für § 217 Abs 1 StGB (nur) dahin zu modifizieren ist, daß die Einflußnahme auf die Lebensführung einer Prostituierten in einem fremden Staat abzielt. Soweit § 217 Abs 1 StGB auch eine bereits der gewerbsmäßigen Unzucht ergebene Person schützt, kommt zwar eine "Umwandlung" der Lebensführung des Tatobjektes in jene einer Prostituierten in der Regel nicht (mehr) in Betracht; diesfalls ist die Einflußnahme des Täters vielmehr darauf gerichtet, die bereits bestehende Lebensführung als Prostituierte in einen fremden Staat zu "verlagern".« Auslegung von „zuführt“ in §§ 215 und 217: derselbe Begriff, bei § 217 bezogen auf die Prostitution in einem fremden Staat (Wertungen `zufuehren`, `zufuehrenOderAnwerben`).
* § 215, OGH **RS0121924** (`ECLI:AT:OGH0002:2007:RS0121924`, 15Os32/07f (15Os33/07b); 11Os39/08g; 15Os122/08t (15Os140/08i); 2008-11-13): »Durch Verbringung einer geschützten Person in ein für sie fremdes Land, auch wenn diese von einem EU-Mitgliedstaat in einen anderen erfolgt, ist generell die Gefahr für sie verbunden, in finanzielle Abhängigkeit von anderen zu geraten und ihre sexuelle Dispositionsfähigkeit zu verlieren. § 217 StGB erfasst daher eine […] Form der Förderung der Prostitution, sodass die in dieser Bestimmung gegenüber § 215 StGB vorgenommene Differenzierung sachlich gerechtfertigt ist.« Die Differenzierung der Strafdrohung von § 217 gegenüber § 215 ist sachlich gerechtfertigt; keine Auswirkung auf das Modell.
* § 215, OGH **RS0095382** (`ECLI:AT:OGH0002:1978:RS0095382`, 10Os28/78; 9Os89/79; 9Os74/82; 11Os120/86; 13Os101/87; 14Os149/87; 13Os17/95 (13Os21/95); 1995-05-31): »"Menschenhandel" des § 217 StGB ist ein qualifizierter Fall der Förderung gewerbsmäßiger Unzucht.« § 217 ist ein qualifizierter Fall der Förderung gewerbsmäßiger Unzucht; Konkurrenz ist nicht modelliert.
* § 215, OGH **RS0095454** (`ECLI:AT:OGH0002:1986:RS0095454`, 11Os120/86; 13Os101/87; 15Os13/94; 1994-04-07): »Keine (echte) Idealkonkurrenz zwischen den Delikten nach den §§ 217 (hier: Abs 1), 216 und 215 StGB. Die beiden letztangeführten Tatbestände gehen vielmehr in jenem des § 217 StGB auf.« Konkurrenz: Die §§ 216 und 215 gehen in § 217 auf. Nicht modelliert.
* § 215, OGH **RS0095452** (`ECLI:AT:OGH0002:1979:RS0095452`, 9Os89/79; 11Os120/86; 13Os101/87; 15Os13/94; 1994-04-07): »Ein eintätiges Zusammentreffen der Delikte nach § 215 StGB und § 217 Abs 1 StGB ist rechtlich nicht möglich. Wohl aber können nach § 215 StGB und nach § 217 Abs 1 StGB strafbare Handlungen real miteinander konkurrieren, etwa in der Form, daß der Täter eine Person zunächst der gewerbsmäßigen Unzucht im Inland zuführt (§ 215 StGB) und dann erst das Verbrechen nach § 217 Abs 1 StGB verwirklicht, indem er eine dem Begriff des Zuführens entsprechende Tätigkeit entfaltet, durch die die gesamte Lebensführung seines (nunmehr schon der Prostitution ergebenen) Opfers auf die gewerbsmäßige Ausübung der Unzucht im Ausland ausgerichtet wird.« Konkurrenz: Eintätiges Zusammentreffen von § 215 und § 217 Abs 1 ist nicht möglich. Nicht modelliert.
* § 215, OGH **RS0091339** (`ECLI:AT:OGH0002:1977:RS0091339`, 10Os99/77; 12Os46/78; 11Os155/78; 9Os76/79; 12Os146/79; 11Os32/06z; 2006-06-13): »§ 216 StGB konsumiert nicht § 215 StGB.« Konkurrenz: § 216 konsumiert § 215 nicht. Nicht modelliert; zu RS0095454 siehe Spannungen.
* § 216, OGH **RS0095366** (`ECLI:AT:OGH0002:1985:RS0095366`, 11Os109/85; 11Os44/87; 13Os72/87; 14Os12/88; 15Os131/88; 15Os7/90; 11Os121/91; 12Os19/09z; 2009-03-26): »Ziel der StGNov 1984, BGBl 1984/295, war es, mit dem Begriff des Ausnützens auch das Schmarotzertum im Vorfeld der Ausbeutung zu erfassen. Zur Herstellung dieses Tatbestandsmerkmals genügt es, dass der Täter materielle Vorteile von einer die Prostitution ausübenden Person annimmt, wenn den Vorteilen keine entsprechenden (materiellen) Gegenleistungen gegenüberstehen oder sonst Interessen der der Prostitution nachgehenden Person verletzt oder beeinträchtigt werden. Lediglich trinkgeldartige Einnahmen sind hievon nicht erfasst. Eine Einschränkung auf Zuwendungen, die von Prostituierten nicht freiwillig geleistet werden, ist dem Gesetz fremd.« Auslegung von „ausnützt“ (§ 216 Abs 1): Entgegennahme von Vorteilen ohne Gegenleistung genügt (Wertung `ausnuetzen`).
* § 216, OGH **RS0095207** (`ECLI:AT:OGH0002:1977:RS0095207`, 9Os185/76; 12Os34/77; 11Os51/77; 10Os99/77; 11Os112/77; 13Os175/77; 10Os18/78; 11Os155/78; 12Os13/79; 11Os3/80; 12Os146/79; 12Os22/81; 9Os60/81; 12Os73/81; 10Os20/82; 13Os187/82; 12Os194/82; 12Os24/83; 10Os44/83; 11Os128/83; 11Os175/83; 12Os3/84; 12Os153/83; 12Os17/85; 13Os27/87; 14Os12/88; 12Os146/88; 12Os24/07g; 11Os39/08g; 2008-04-29): »Ausbeutung verlangt eine rücksichtslose Ausnützung, die sich gegen die vitalen Interessen der Prostituierten richtet, so durch Wegnahme des ganzen oder überwiegenden Verdienstes, ferner durch Zwang zur Aufnahme oder Fortsetzung der Prostitution.« Auslegung von „ausbeutet“ (§ 216 Abs 2): rücksichtslose Ausnützung gegen die vitalen Interessen (Wertung `ausbeuten`).
* § 216, OGH **RS0131008** (`ECLI:AT:OGH0002:2016:RS0131008`, 15Os85/16p; 2016-10-12): »Da § 216 Abs 2 StGB auch den Vorsatz verlangt sich eine fortlaufende Einnahme zu verschaffen, wird die Strafbarkeit von Zuhälterei nach dieser Bestimmung nicht von 104a Abs 1 StGB konsumiert.« Auslegung (§ 216 Abs 2): Der Vorsatz, sich eine fortlaufende Einnahme zu verschaffen, ist Merkmal (Wertung `einnahmeVorsatz`).
* § 216, OGH **RS0121142** (`ECLI:AT:OGH0002:2006:RS0121142`, 13Os65/06t; 14Os151/11d; 11Os99/14i; 2014-11-25): »§ 216 Abs 2 vierter Fall StGB enthält eine Subsumtionseinheit, ähnlich derjenigen des § 84 Abs 3 StGB, für gleichzeitiges Ausnützen mehrerer Prostituierter.« Auslegung (§ 216 Abs 2, vierter Fall): Gleichzeitiges Ausnützen mehrerer Personen bildet eine Subsumtionseinheit (Wertung `mehrereZugleich`).
* § 216, OGH **RS0135513** (`ECLI:AT:OGH0002:2025:RS0135513`, 15Os99/25k; 2025-10-15): »§ 216 Abs 4 StGB erfasst auch die vorsorgliche Einschüchterung einer aktuell (noch) nicht zur Aufgabe der Prostitution entschlossenen Person.« Auslegung von § 216 Abs 4: Auch vorsorgliche Einschüchterung einer noch nicht zur Aufgabe entschlossenen Person (Wertung `abhaltenDurchEinschuechterung`).
* § 217, OGH **RS0109314** (`ECLI:AT:OGH0002:1997:RS0109314`, 11Os109/96; 15Os93/03; 14Os82/04; 11Os32/06z; 15Os40/07g; 14Os113/06h; 14Os164/07k; 15Os122/08t (15Os140/08i); 12Os19/09z; 15Os53/10y; 12Os76/11k; 13Os36/12m; 15Os129/12b; 15Os98/13w; 14Os102/16f; 2016-12-20): »Tatbestandsvoraussetzung ist im Fall des § 217 Abs 1 StGB das Anwerben oder Zuführen einer insofern geschützten Person zur Ausübung der Prostitution in einem für sie fremden Staat. Dass es in der Folge zu einem Abhängigkeitsverhältnis kommt oder auch nur kommen soll, ist demnach nicht erforderlich. Der Begriff des "Zuführens" im Kontext seiner Verwendung in § 217 Abs 1 StGB lässt sich zusammenfassend als aktive und gezielte Einflussnahme auf das Schutzobjekt zur Verlagerung der gesamten Lebensführung als Prostituierte in einem fremden Staat interpretieren.« Auslegung bei § 217 Abs 1: aktive und gezielte Einflussnahme; ein Abhängigkeitsverhältnis ist nicht erforderlich (Wertung `zufuehrenOderAnwerben`).
* § 217, OGH **RS0098995** (`ECLI:AT:OGH0002:1995:RS0098995`, 13Os22/95; 13Os17/95 (13Os21/95); 14Os79/95; 11Os31/96; 15Os98/13w; 2014-07-08): »Die Rechtsansicht, nach der bereits die Führung eines Bordellbetriebes mit ausländischen Prostituierten bzw die Aufnahme einer zur Prostitution entschlossenen Ausländerin in ein solches Etablissement den Tatbestand des Verbrechens des Menschenhandels verwirkliche, ist verfehlt. Vielmehr wird für den Begriff des "Zuführens" ein über das bloße Herbeiführen eines bestimmten Erfolges hinausgehendes, intensiveres Täterverhalten gefordert. Sinnfällige Beispiele hiefür finden sich mannigfaltig im StGB (§§ 100 f, 195 Abs 3, 213 ff).« Auslegung bei § 217: Das bloße Führen eines Bordells mit ausländischen Prostituierten ist kein Zuführen (Wertung `zufuehrenOderAnwerben`).
* § 217, OGH **RS0095539** (`ECLI:AT:OGH0002:1994:RS0095539`, 11Os172/93; 15Os129/12b; 15Os98/13w; 14Os102/16f; 2016-12-20): »Anwerben im Sinn des § 217 Abs 1 StGB erfordert ein Einwirken auf den Willen der anzuwerbenden Person mit dem Ziel, sie zur Ausübung der Prostitution in einem für sie fremden Staat zu verpflichten.« Auslegung von „anwerben“ (§ 217 Abs 1): Einwirken auf den Willen mit dem Ziel der Verpflichtung zur Prostitution in einem fremden Staat (Wertung `zufuehrenOderAnwerben`).
* § 217, OGH **RS0095548** (`ECLI:AT:OGH0002:1982:RS0095548`, 9Os74/82; 9Os189/85; 12Os42/88; 12Os165/91; 12Os156/93; 11Os109/96; 14Os82/04; 14Os113/06h; 14Os164/07k; 15Os97/11w; 2011-10-19): »Zuführen und Anwerben sind rechtlich gleichwertige Begehungsformen ein und desselben Delikts.« Zuführen und Anwerben sind gleichwertige Begehungsformen desselben Delikts (Wertung `zufuehrenOderAnwerben`).
* § 217, OGH **RS0095540** (`ECLI:AT:OGH0002:1994:RS0095540`, 15Os13/94; 13Os36/12m; 15Os129/12b; 2012-10-17): »Als "gewöhnlicher Aufenthalt" im Sinne des § 217 Abs 1 StGB ist - ungeachtet anderer Rechtsvorschriften (etwa § 66 Abs 2 JN oder § 26 Abs 2 BAO) - jener für ständig oder zumindest auf lange Dauer berechnete Aufenthalt anzusehen, der sich als bewußt und freiwillig gewählter Mittelpunkt des Lebens, der wirtschaftlichen Existenz und der sozialen (familiären oder familienähnlichen) Beziehungen einer der Unzucht in einem fremden Staat zugeführten oder hiefür angeworbenen Person darstellt. Diese Voraussetzung ist jedenfalls dann zu verneinen, wenn die Prostituierte den Aufenthaltsort in einem fremden Staat in relativ kurzen Zeitabständen bloß auf Grund wirtschaftlicher Überlegungen (etwa wegen erhoffter besserer Verdienstmöglichkeiten in einem anderen Bordell) mehrmals wechselt. (11 Os 134/93 = EvBl 1994/30).« Auslegung von „gewöhnlicher Aufenthalt“ (§ 217 Abs 1; Wertung `anderenStaat`).
* § 217, OGH **RS0109209** (`ECLI:AT:OGH0002:1996:RS0109209`, 14Os136/95; 15Os129/12b; 2012-10-17): »Schutzobjekte des § 217 StGB sind Personen, die der gewerbsmäßigen Unzucht in einem anderen Staat als dem, dessen Staatsangehörigkeit sie besitzen oder in dem sie ihren gewöhnlichen Aufenthalt haben, zugeführt werden. Diese Umschreibung des betroffenen Personenkreises wird nach einhelliger Rechtsprechung dahin ausgelegt, daß in bezug auf Ausländerinnen mit gewöhnlichem Aufenthalt im Inland das Verbrechen des Menschenhandels durch Zuführen zur gewerbsmäßigen Prostitution in Österreich nicht begangen werden kann.« Schutzobjekt: Wer im Inland gewöhnlichen Aufenthalt hat, wird bei Zuführung zur Prostitution in Österreich nicht von § 217 erfasst (Wertung `anderenStaat`).
* § 217, OGH **RS0090734** (`ECLI:AT:OGH0002:1980:RS0090734`, 10Os102/80; 12Os66/82; 13Os54/86; 12Os42/88; 12Os42/88; 13Os179/01; 14Os113/03; 14Os163/03; 13Os36/12m; 2012-07-05): »Menschenhandel nach § 217 Abs 1 StGB ist erst mit dem Beginn der gewerbsmäßigen Unzuchtshandlungen im anderen Staat vollendet.« Zeitpunkt der Vollendung (§ 217 Abs 1): mit dem Beginn der Handlungen im anderen Staat; Versuchs- und Vollendungsfragen sind nicht modelliert.
* § 217, OGH **RS0095557** (`ECLI:AT:OGH0002:1977:RS0095557`, 10Os36/77; 12Os5/106; 2010-02-11): »Abs 1 des § 217 StGB wird durch eine nach Abs 2 dieser Gesetzesstelle zu qualifizierende Tat verdrängt, in einem solchen Fall ist die Tathandlung nach Abs 1 "nachbestrafte Vortat" des Abs 2.« Konkurrenz: § 217 Abs 1 wird durch eine nach Abs 2 qualifizierte Tat verdrängt. Das Modell wendet bei erfüllten Abs 1 und Abs 2 den Rahmen des Abs 2 an (`beispiele_217`).
* Gelesen und gestrichen (Konkurrenz mit Erpressung, Nötigung und anderen Delikten, kein Merkmal des Modells): § 215, RS0093978 (Erpressung und Zuhälterei); § 216, RS0129807 (Konkurrenz mit § 104a), RS0093978,
  RS0093998 (Tateinheit mit Nötigung), RS0092821 (Idealkonkurrenz mit schwerer Nötigung), RS0092443 (Idealkonkurrenz mit § 83 und § 105); § 217, RS0133772 (Konsumtion des § 104a Abs 1), RS0095329 (§ 214, siehe dort), RS0095490 (wie RS0095393).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen und Rechtssätze zur Konkurrenz:**
* RS0095454 (die §§ 216 und 215 gehen in § 217 auf) und RS0091339 (§ 216 konsumiert § 215 nicht) betreffen verschiedene Paare (§ 217 gegen §§ 215 und 216; § 216 gegen § 215), widersprechen sich nicht; das Modell prüft keine Konkurrenz.
* § 215a Abs 1 nennt „mag sie auch bereits der Prostitution nachgehen“ (die Bereitschaft der Person ist unerheblich); § 217 Abs 1 ebenso. Das Modell hat keinen Parameter dafür, weil der Wortlaut sie als unerheblich bezeichnet; ein Satz darüber wäre ohne Parameter eine Tautologie und ist daher nicht aufgenommen.
* § 217 Abs 1 spricht vom Ausmaß der Staaten (‚anderer Staat als der der Staatsangehörigkeit oder des gewöhnlichen Aufenthalts‘); das Modell führt das als eine Wertung anderenStaat.
* § 215a Abs 3 definiert das Mitwirken an einer pornographischen Darbietung; das Modell setzt die Merkmale der Begriffsbestimmung in Mitwirkung und mitwirkt um.

## Befunde

* **Stufen des § 215a (`beispiele_215a`):** Grundrahmen sechs Monate bis fünf Jahre; Qualifikation (unmündig, kriminelle Vereinigung, schwere Gewalt, Lebensgefährdung, besonders schwerer Nachteil) ein bis zehn Jahre; das Betrachten (Abs 2a) bis zu einem Jahr oder 720 Tagessätze bei Mündigen (14 bis 17), bis zu zwei Jahren bei Unmündigen (Grenzfall 13/14).
* **Zuhälterei (`beispiele_216`):** Ausnützen zwei Jahre, Ausbeuten und Einschüchtern drei Jahre, als Mitglied einer kriminellen Vereinigung sechs Monate bis fünf Jahre; Abs 4 sechs Monate bis fünf Jahre.
* **Prostitutionshandel (`beispiele_217`):** sechs Monate bis fünf Jahre, gewerbsmäßig oder nach Abs 2 ein bis zehn Jahre.

**Annahmen:**
* Unbestimmte Begriffe (Zuführen, Anwerben, Ausnützen, Ausbeuten, gewerbsmäßig, kriminelle Vereinigung, Gefährdung des Lebens, besonders schwerer Nachteil, Vorsatz) sind Wertungen mit der Voreinstellung `offen`.
* Das Alter der Person bei § 215a ist eine Tatsache in vollendeten Lebensjahren (unmündig: unter 14, minderjährig: unter 18).

## Nicht modelliert

* Konkurrenz (siehe Spannungen), Versuch, Beteiligung, Strafzumessung, Verjährung, Tagessatzhöhe (§ 19), Übergangsrecht; Gewerbsmäßigkeit (§ 70) und kriminelle Vereinigung (§ 278) im Einzelnen.
* Die Regeln des Prostitutionsgesetzes und des Strafrechts anderer Staaten (der „andere Staat“ in § 217 ist eine Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 215, 215a, 216, 217 StGB (Förderung der Prostitution, Zuhälterei, Menschenhandel), OGH RS0095330, RS0095458, RS0095393, RS0121924, RS0095382, RS0095454, RS0095452, RS0091339 | `beispiele_215a`, `mitwirkt_alle_merkmale`, `beispiele_217`

namespace AustrianLawLean.StGB.Prostitution

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; die Qualifikation ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Tatbestand ja: die Strafe; sonst offen. -/
def entscheide (tatbestand : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand with
  | nein => .keinTatbestand
  | ja => strafe
  | offen => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit (auch mit offenem Rahmen), `nein` bei keinem Tatbestand, sonst `offen`. -/
def strafbarW : Ergebnis → Wertung
  | .strafbar _ => ja
  | .strafbarRahmenOffen _ => ja
  | .offen => offen
  | .keinTatbestand => nein

/-! ## § 215: Zuführen zur Prostitution -/

/-- Sachverhalt zu § 215. -/
structure Zufuehren where
  /-- Der Täter führt eine Person der Prostitution zu (Wertung; RS0095330). -/
  zufuehren : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Prüfung von § 215: Freiheitsstrafe bis zu zwei Jahren.
    @key p215/t1 -/
def beurteile215 (s : Zufuehren) : Ergebnis :=
  entscheide (und s.zufuehren s.vorsatz) (.strafbar ⟨0, 24, none⟩)

/-- Befund (§ 215): bis zwei Jahre; ohne Zuführen oder Vorsatz kein Tatbestand; offene Angaben ergeben `offen`. -/
theorem beispiele_215 :
    beurteile215 ⟨.ja, .ja⟩ = .strafbar ⟨0, 24, none⟩ ∧
    beurteile215 ⟨.nein, .ja⟩ = .keinTatbestand ∧
    beurteile215 ⟨.ja, .nein⟩ = .keinTatbestand ∧
    beurteile215 ⟨.offen, .ja⟩ = .offen ∧
    beurteile215 ⟨.ja, .offen⟩ = .offen := by
  decide

/-! ## § 215a: Förderung der Prostitution und pornographischer Darbietungen Minderjähriger -/

/-- Die Merkmale der Begriffsbestimmung des Abs 3 (‚wirkt an einer pornographischen Darbietung mit‘; Wertungen). -/
structure Mitwirkung where
  /-- Die Handlung ist auf sich selbst reduziert und von anderen Lebensäußerungen losgelöst. -/
  reduziertUndGeloest : Wertung := .offen
  /-- Die Handlung dient der sexuellen Erregung eines Betrachters. -/
  dientErregung : Wertung := .offen
  /-- Die Person nimmt eine geschlechtliche Handlung an sich selbst, an einer anderen Person oder mit einem Tier vor, lässt eine solche an sich vornehmen oder stellt auf solche Weise ihre Genitalien oder Schamgegend zur Schau. -/
  handlungOderZurSchau : Wertung := .offen
  deriving Repr

/-- Abs 3: Mitwirkung an einer pornographischen Darbietung.
    @key p215a/abs3 -/
def mitwirkt (m : Mitwirkung) : Wertung :=
  und (und m.reduziertUndGeloest m.dientErregung) m.handlungOderZurSchau

/-- Die Tat des § 215a. -/
inductive Tat215a where
  /-- Anwerben, Anbieten oder Vermitteln (Abs 1 Satz 1). -/
  | anwerben
  /-- Ausnützen einer Person, die der Prostitution nachgeht oder an einer Darbietung mitwirkt, zum Vermögensvorteil (Abs 1 Satz 2). -/
  | ausnuetzen
  /-- Wissentliches Betrachten einer pornographischen Darbietung (Abs 2a). -/
  | betrachten
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 215a. -/
structure Foerderung where
  /-- Alter der Person in vollendeten Lebensjahren. -/
  opferAlterJahre : Nat
  /-- Die Tat. -/
  tat : Tat215a
  /-- Die Tathandlung (Anwerben, Ausnützen oder Betrachten) ist verwirklicht (Wertung). -/
  handlung : Wertung := .offen
  /-- Die Prostitution ist der Zweck (Abs 1 Satz 1; Wertung); die Alternative ist die Mitwirkung an einer Darbietung. -/
  zweckProstitution : Wertung := .offen
  /-- Die ausgenützte Person geht der Prostitution nach oder wirkt an einer pornographischen Darbietung mit (Abs 1 Satz 2; Wertung). -/
  opferGehtNachOderWirktMit : Wertung := .offen
  /-- Das Ausnützen geschieht, um sich oder einem anderen einen Vermögensvorteil zuzuwenden (Abs 1 Satz 2; Wertung). -/
  vermoegensvorteil : Wertung := .offen
  /-- Die Darbietung, an der die Person mitwirkt (Abs 3). -/
  darbietung : Mitwirkung := {}
  /-- Vorsatz, bei Abs 2a wissentlich (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Qualifikation: Begehung im Rahmen einer kriminellen Vereinigung (Abs 2; Wertung). -/
  kriminelleVereinigung : Wertung := .offen
  /-- Qualifikation: unter Anwendung schwerer Gewalt (Abs 2; Wertung). -/
  schwereGewalt : Wertung := .offen
  /-- Qualifikation: Gefährdung des Lebens der Person vorsätzlich oder grob fahrlässig (Abs 2; Wertung). -/
  lebensgefaehrdung : Wertung := .offen
  /-- Qualifikation: besonders schwerer Nachteil für die Person (Abs 2; Wertung). -/
  besondersSchwererNachteil : Wertung := .offen
  deriving Repr

/-- Tatbestand des Abs 1 (Anwerben und Ausnützen, mit Prostitution oder Darbietung) und des Abs 2a (Betrachten): minderjährige Person (unter 18).
    @key p215a/abs1/satz1
    @key p215a/abs1/satz2
    @key p215a/abs2a/satz1
    @key p215a/abs2a/satz2 -/
def tatbestand215a (s : Foerderung) : Wertung :=
  match s.tat with
  | .betrachten => und (ofBool (decide (s.opferAlterJahre < 18))) (und (und s.handlung (mitwirkt s.darbietung)) s.vorsatz)
  | .ausnuetzen => und (ofBool (decide (s.opferAlterJahre < 18))) (und (und s.handlung (und s.opferGehtNachOderWirktMit s.vermoegensvorteil)) s.vorsatz)
  | .anwerben => und (ofBool (decide (s.opferAlterJahre < 18))) (und (und s.handlung (oder s.zweckProstitution (mitwirkt s.darbietung))) s.vorsatz)

/-- Strafrahmen: Abs 1 sechs Monate bis fünf Jahre, bei einer Qualifikation des Abs 2 (unmündig, kriminelle Vereinigung, schwere Gewalt, Lebensgefährdung, besonders schwerer Nachteil) ein bis zehn Jahre;
    Abs 2a Satz 1 (mündige Minderjährige, ab 14) bis zu einem Jahr oder 720 Tagessätze, Satz 2 (unmündig) bis zu zwei Jahren.
    @key p215a/abs1/satz1
    @key p215a/abs1/satz2
    @key p215a/abs2
    @key p215a/abs2a/satz1
    @key p215a/abs2a/satz2 -/
def strafe215a (s : Foerderung) : Ergebnis :=
  match s.tat with
  | .betrachten => if s.opferAlterJahre < 14 then .strafbar ⟨0, 24, none⟩ else .strafbar ⟨0, 12, some 720⟩
  | _ =>
    match oder (ofBool (decide (s.opferAlterJahre < 14))) (oder (oder s.kriminelleVereinigung s.schwereGewalt) (oder s.lebensgefaehrdung s.besondersSchwererNachteil)) with
    | ja => .strafbar ⟨12, 120, none⟩
    | nein => .strafbar ⟨6, 60, none⟩
    | offen => .strafbarRahmenOffen ⟨6, 60, none⟩

/-- Prüfung von § 215a.
    @key p215a/abs1/satz1 -/
def beurteile215a (s : Foerderung) : Ergebnis :=
  entscheide (tatbestand215a s) (strafe215a s)

/-- Ein Sachverhalt, in dem Abs 1 Satz 1 voll erfüllt ist: sechzehnjährig, ohne Qualifikation (Beispiel). -/
def voll215a : Foerderung :=
  { opferAlterJahre := 16, tat := .anwerben, handlung := .ja, zweckProstitution := .ja, opferGehtNachOderWirktMit := .ja, vermoegensvorteil := .ja, darbietung := ⟨.nein, .nein, .nein⟩, vorsatz := .ja,
    kriminelleVereinigung := .nein, schwereGewalt := .nein, lebensgefaehrdung := .nein, besondersSchwererNachteil := .nein }

/-- Eine Darbietung, an der die Person mitwirkt (Beispiel). -/
def darbietungJa : Mitwirkung := ⟨.ja, .ja, .ja⟩

/-- Befund (§ 215a): Grundrahmen 6 Monate bis 5 Jahre; Qualifikationen und Unmündigkeit 1 bis 10 Jahre; Anwerben zur Mitwirkung an einer Darbietung genügt; Betrachten ab 14: ein Jahr oder 720 Tagessätze, unter 14: zwei Jahre; ab 18 kein Tatbestand. -/
theorem beispiele_215a :
    beurteile215a voll215a = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile215a { voll215a with opferAlterJahre := 13 } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile215a { voll215a with opferAlterJahre := 14 } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with kriminelleVereinigung := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile215a { voll215a with schwereGewalt := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile215a { voll215a with lebensgefaehrdung := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile215a { voll215a with besondersSchwererNachteil := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile215a { voll215a with besondersSchwererNachteil := .offen } = .strafbarRahmenOffen ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with zweckProstitution := .nein } = .keinTatbestand ∧
    beurteile215a { voll215a with zweckProstitution := .nein, darbietung := darbietungJa } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with tat := .ausnuetzen } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with tat := .ausnuetzen, zweckProstitution := .nein } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with tat := .ausnuetzen, opferAlterJahre := 17 } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with tat := .ausnuetzen, opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .ausnuetzen, opferGehtNachOderWirktMit := .nein } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .ausnuetzen, vermoegensvorteil := .nein } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .ausnuetzen, vermoegensvorteil := .offen } = .offen ∧
    beurteile215a { voll215a with tat := .anwerben, opferGehtNachOderWirktMit := .nein, vermoegensvorteil := .nein } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with handlung := .nein } = .keinTatbestand ∧
    beurteile215a { voll215a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile215a { voll215a with vorsatz := .offen } = .offen ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := darbietungJa } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := darbietungJa, opferAlterJahre := 14 } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := darbietungJa, opferAlterJahre := 13 } = .strafbar ⟨0, 24, none⟩ ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := darbietungJa, kriminelleVereinigung := .ja } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := darbietungJa, opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := {} } = .offen ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := { darbietungJa with dientErregung := .nein } } = .keinTatbestand := by
  decide

/-- **Satz (Abs 3):** Die Mitwirkung verlangt alle drei Merkmale der Begriffsbestimmung. -/
theorem mitwirkt_alle_merkmale :
    mitwirkt ⟨.ja, .ja, .ja⟩ = ja ∧ mitwirkt ⟨.nein, .ja, .ja⟩ = nein ∧ mitwirkt ⟨.ja, .nein, .ja⟩ = nein ∧
    mitwirkt ⟨.ja, .ja, .nein⟩ = nein ∧ mitwirkt ⟨.ja, .offen, .ja⟩ = offen := by
  decide

/-! ## § 216: Zuhälterei -/

/-- Sachverhalt zu § 216 Abs 1 bis 3. -/
structure Zuhaelterei where
  /-- Der Täter handelt mit dem Vorsatz, sich aus der Prostitution einer anderen Person eine fortlaufende Einnahme zu verschaffen (Wertung; RS0131008). -/
  einnahmeVorsatz : Wertung := .offen
  /-- Der Täter nützt die Person aus (Abs 1; Wertung; RS0095366). -/
  ausnuetzen : Wertung := .offen
  /-- Der Täter beutet die Person aus (Abs 2; Wertung; RS0095207). -/
  ausbeuten : Wertung := .offen
  /-- Der Täter schüchtert die Person ein (Abs 2; Wertung). -/
  einschuechtern : Wertung := .offen
  /-- Der Täter schreibt der Person die Bedingungen der Ausübung der Prostitution vor (Abs 2; Wertung). -/
  bedingungenVorschreiben : Wertung := .offen
  /-- Der Täter nützt mehrere solche Personen zugleich aus (Abs 2; Wertung; RS0121142). -/
  mehrereZugleich : Wertung := .offen
  /-- Der Täter handelt als Mitglied einer kriminellen Vereinigung (Abs 3; Wertung). -/
  kriminelleVereinigung : Wertung := .offen
  deriving Repr

/-- Tatbestand des Abs 2 (schwerere Form): ausbeuten, einschüchtern, Bedingungen vorschreiben oder mehrere zugleich ausnützen, mit dem Einnahmevorsatz.
    @key p216/abs2 -/
def tatbestand216Abs2 (s : Zuhaelterei) : Wertung :=
  und s.einnahmeVorsatz (oder (oder s.ausbeuten s.einschuechtern) (oder s.bedingungenVorschreiben s.mehrereZugleich))

/-- Tatbestand des Abs 1 (Ausnützen mit Einnahmevorsatz) oder des Abs 2.
    @key p216/abs1 -/
def tatbestand216 (s : Zuhaelterei) : Wertung :=
  oder (und s.einnahmeVorsatz s.ausnuetzen) (tatbestand216Abs2 s)

/-- Strafdrohung: Abs 1 bis zu zwei Jahren; Abs 2 bis zu drei Jahren; als Mitglied einer kriminellen Vereinigung (Abs 3, für Abs 1 und 2) sechs Monate bis fünf Jahre.
    @key p216/abs1
    @key p216/abs2
    @key p216/abs3 -/
def strafe216 (s : Zuhaelterei) : Ergebnis :=
  match s.kriminelleVereinigung, tatbestand216Abs2 s with
  | ja, _ => .strafbar ⟨6, 60, none⟩
  | nein, ja => .strafbar ⟨0, 36, none⟩
  | nein, nein => .strafbar ⟨0, 24, none⟩
  | offen, ja => .strafbarRahmenOffen ⟨0, 36, none⟩
  | _, _ => .strafbarRahmenOffen ⟨0, 24, none⟩

/-- Prüfung von § 216 Abs 1 bis 3.
    @key p216/abs1 -/
def beurteile216 (s : Zuhaelterei) : Ergebnis :=
  entscheide (tatbestand216 s) (strafe216 s)

/-- Abs 4: Einschüchterung, die eine Person davon abhält, die Prostitution aufzugeben (sechs Monate bis fünf Jahre).
    @key p216/abs4 -/
def beurteile216Abs4 (abhaltenDurchEinschuechterung : Wertung) : Ergebnis :=
  entscheide abhaltenDurchEinschuechterung (.strafbar ⟨6, 60, none⟩)

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist (Beispiel). -/
def voll216 : Zuhaelterei :=
  { einnahmeVorsatz := .ja, ausnuetzen := .ja, ausbeuten := .nein, einschuechtern := .nein, bedingungenVorschreiben := .nein, mehrereZugleich := .nein,
    kriminelleVereinigung := .nein }

/-- Befund (§ 216): Ausnützen zwei Jahre, Abs 2 drei Jahre (jedes Merkmal einzeln), kriminelle Vereinigung sechs Monate bis fünf Jahre; ohne Einnahmevorsatz kein Tatbestand; Abs 4 sechs Monate bis fünf Jahre. -/
theorem beispiele_216 :
    beurteile216 voll216 = .strafbar ⟨0, 24, none⟩ ∧
    beurteile216 { voll216 with ausbeuten := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with einschuechtern := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with bedingungenVorschreiben := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with mehrereZugleich := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with ausnuetzen := .nein, ausbeuten := .ja } = .strafbar ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with kriminelleVereinigung := .ja } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile216 { voll216 with ausbeuten := .ja, kriminelleVereinigung := .ja } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile216 { voll216 with kriminelleVereinigung := .offen } = .strafbarRahmenOffen ⟨0, 24, none⟩ ∧
    beurteile216 { voll216 with ausbeuten := .ja, kriminelleVereinigung := .offen } = .strafbarRahmenOffen ⟨0, 36, none⟩ ∧
    beurteile216 { voll216 with ausbeuten := .offen } = .strafbarRahmenOffen ⟨0, 24, none⟩ ∧
    beurteile216 { voll216 with einnahmeVorsatz := .nein, ausbeuten := .ja } = .keinTatbestand ∧
    beurteile216 { voll216 with ausnuetzen := .nein } = .keinTatbestand ∧
    beurteile216 { voll216 with einnahmeVorsatz := .offen } = .offen ∧
    beurteile216Abs4 .ja = .strafbar ⟨6, 60, none⟩ ∧
    beurteile216Abs4 .nein = .keinTatbestand ∧
    beurteile216Abs4 .offen = .offen := by
  decide

/-! ## § 217: Grenzüberschreitender Prostitutionshandel -/

/-- Sachverhalt zu § 217. -/
structure Handel where
  /-- Der Täter führt eine Person der Prostitution in einem anderen Staat zu oder wirbt sie dafür an (Abs 1; Wertung; RS0109314, RS0095539, RS0095548). -/
  zufuehrenOderAnwerben : Wertung := .offen
  /-- Der Staat ist ein anderer als der der Staatsangehörigkeit und ein anderer als der des gewöhnlichen Aufenthalts der Person (Abs 1 und 2; Wertung; RS0095540). -/
  anderenStaat : Wertung := .offen
  /-- Der Täter handelt gewerbsmäßig (Abs 1; Wertung). -/
  gewerbsmaessig : Wertung := .offen
  /-- Abs 2: Der Täter verleitet durch Täuschung über das Vorhaben, nötigt mit Gewalt oder gefährlicher Drohung oder befördert mit Gewalt oder unter Ausnützung des Irrtums, in den anderen Staat (Wertung). -/
  mittelAbs2 : Wertung := .offen
  /-- Vorsatz, bei Abs 2 mit dem Vorsatz, dass die Person im anderen Staat der Prostitution nachgehe (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Tatbestand des Abs 1.
    @key p217/abs1 -/
def tatbestand217Abs1 (s : Handel) : Wertung :=
  und (und s.zufuehrenOderAnwerben s.anderenStaat) s.vorsatz

/-- Tatbestand des Abs 2.
    @key p217/abs2 -/
def tatbestand217Abs2 (s : Handel) : Wertung :=
  und (und s.mittelAbs2 s.anderenStaat) s.vorsatz

/-- Prüfung von § 217: Abs 2 oder gewerbsmäßig nach Abs 1 ein bis zehn Jahre, sonst Abs 1 sechs Monate bis fünf Jahre; ist die Gewerbsmäßigkeit offen, bleibt der Rahmen offen (Abs 2 verdrängt Abs 1, RS0095557).
    @key p217/abs1
    @key p217/abs2 -/
def beurteile217 (s : Handel) : Ergebnis :=
  match tatbestand217Abs2 s, tatbestand217Abs1 s with
  | ja, _ => .strafbar ⟨12, 120, none⟩
  | nein, ja =>
    match s.gewerbsmaessig with
    | ja => .strafbar ⟨12, 120, none⟩
    | nein => .strafbar ⟨6, 60, none⟩
    | offen => .strafbarRahmenOffen ⟨6, 60, none⟩
  | offen, ja => .strafbarRahmenOffen ⟨6, 60, none⟩
  | nein, nein => .keinTatbestand
  | _, _ => .offen

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist, nicht gewerbsmäßig (Beispiel). -/
def voll217 : Handel :=
  { zufuehrenOderAnwerben := .ja, anderenStaat := .ja, gewerbsmaessig := .nein, mittelAbs2 := .nein, vorsatz := .ja }

/-- Befund (§ 217): Abs 1 sechs Monate bis fünf Jahre; gewerbsmäßig oder Abs 2 ein bis zehn Jahre; im selben Staat kein Tatbestand; Abs 2 verdrängt Abs 1. -/
theorem beispiele_217 :
    beurteile217 voll217 = .strafbar ⟨6, 60, none⟩ ∧
    beurteile217 { voll217 with gewerbsmaessig := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile217 { voll217 with gewerbsmaessig := .offen } = .strafbarRahmenOffen ⟨6, 60, none⟩ ∧
    beurteile217 { voll217 with mittelAbs2 := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile217 { voll217 with zufuehrenOderAnwerben := .nein, mittelAbs2 := .ja } = .strafbar ⟨12, 120, none⟩ ∧
    beurteile217 { voll217 with mittelAbs2 := .offen } = .strafbarRahmenOffen ⟨6, 60, none⟩ ∧
    beurteile217 { voll217 with zufuehrenOderAnwerben := .nein } = .keinTatbestand ∧
    beurteile217 { voll217 with anderenStaat := .nein } = .keinTatbestand ∧
    beurteile217 { voll217 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile217 { voll217 with zufuehrenOderAnwerben := .nein, mittelAbs2 := .offen } = .offen ∧
    beurteile217 { voll217 with anderenStaat := .offen } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.strafbar ⟨0, 12, none⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨0, 12, none⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

/-- Befund (§ 215a, Altersgrenze 17/18): Die Förderung gilt bei Minderjährigen bis einschließlich siebzehn Jahren, bei jeder Tatform; das Betrachten (Abs 2a) mit Mitwirkung an der Darbietung. -/
theorem altersgrenze_215a :
    beurteile215a { voll215a with opferAlterJahre := 17 } = .strafbar ⟨6, 60, none⟩ ∧
    beurteile215a { voll215a with opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := ⟨.ja, .ja, .ja⟩, opferAlterJahre := 17 } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := ⟨.ja, .ja, .ja⟩, opferAlterJahre := 18 } = .keinTatbestand ∧
    beurteile215a { voll215a with tat := .betrachten, darbietung := ⟨.ja, .ja, .ja⟩, opferAlterJahre := 13 } = .strafbar ⟨0, 24, none⟩ := by
  decide

end AustrianLawLean.StGB.Prostitution
