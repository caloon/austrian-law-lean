import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anrechnung, Vorschuss, Anzeige, Rückersatz, Ruhen und Anspruchsübergang (§§ 7, 8, 10, 11, 12, 13 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 7 (`NOR40245787`), § 8 (`NOR12107003`), § 10 (`NOR40205187`), § 11 (`NOR40019288`), § 12 (`NOR40277591`), § 13 (`NOR40130109`).

Das Modul erfasst, was nach der Zuerkennung mit dem Pflegegeld geschieht: die Anrechnung anderer pflegebezogener Geldleistungen (§ 7), Vorschüsse (§ 8), die Anzeigepflicht bei Veränderungen (§ 10), den Ersatz zu Unrecht empfangener Pflegegelder (§ 11), das Ruhen (§ 12) und den Anspruchsübergang auf den Kostenträger bei stationärer Pflege (§ 13). Stufen und Beträge liefert `AustrianLawLean.BPGG.Pflegegeld` (`Betraege`, `Stufe`); die Beträge sind Parameter und gelten für das jeweilige Jahr. Der Aufschub von Entziehung und Erhöhung (§ 9 Abs 5) steht ebenfalls dort. Die Fristen rechnen nach den Bausteinen der AVG-Fristen (`AustrianLawLean.AVG.Fristen`: Wochen und Monate nach § 32 Abs 2 AVG, Verschiebung nach § 33 Abs 2 AVG); siehe Annahmen.

Zitate:
* **§ 7 BPGG:**
  * § 7 Satz 1: „Geldleistungen, die wegen Pflegebedürftigkeit nach anderen bundesgesetzlichen oder ausländischen Vorschriften gewährt werden, sind auf das Pflegegeld nach diesem Bundesgesetz anzurechnen.“
  * § 7 Satz 2: „Ausgenommen davon ist die Erhöhung der Familienbeihilfe für erheblich behinderte Kinder gemäß § 8 Abs. 4 des Familienlastenausgleichsgesetzes 1967, BGBl. Nr. 376/1967.“
* **§ 8 BPGG:**
  * § 8 Abs 1: „Auf Antrag können vor Abschluß des Ermittlungsverfahrens Vorschüsse auf das Pflegegeld gewährt werden, wenn die Leistungspflicht dem Grunde nach feststeht.“
  * § 8 Abs 2: „Die nach Abs. 1 gewährten Vorschüsse sind auf das gebührende Pflegegeld anzurechnen.“
  * § 8 Abs 3: „Zu Unrecht empfangene Vorschüsse sind dem Entscheidungsträger nach § 11 zu ersetzen.“
* **§ 10 BPGG:**
  * § 10: „Anspruchsberechtigte, Anspruchswerber und gesetzliche Vertreter (§ 1034 ABGB, JGS Nr. 946/1811), zu deren Wirkungsbereich die Antragstellung auf Gewährung oder die Empfangnahme von Pflegegeld gehört, sind verpflichtet, jede ihnen bekannte Veränderung in den Voraussetzungen für den Pflegegeldbezug, die den Verlust, eine Minderung, das Ruhen des Anspruches oder eine Anrechnung auf das Pflegegeld begründet, binnen vier Wochen dem zuständigen Entscheidungsträger anzuzeigen.“
* **§ 11 BPGG:**
  * § 11 Abs 1: „Wurden Pflegegelder zu Unrecht empfangen, so sind sie dem Entscheidungsträger zu ersetzen, wenn der Zahlungsempfänger den Bezug durch bewußt unwahre Angaben, bewußte Verschweigung wesentlicher Tatsachen oder Verletzung der Anzeigepflicht (§ 10) herbeigeführt hat oder wenn der Zahlungsempfänger erkennen mußte, daß das Pflegegeld nicht oder nicht in dieser Höhe gebührte.“
  * § 11 Abs 2 Satz 1: „Die Ersatzpflicht (Abs. 1) ist eingeschränkt auf Pflegegelder, die für einen Zeitraum von höchstens drei Jahren vor dem Ersten des Monates, in dem der Entscheidungsträger vom Ersatzgrund Kenntnis erlangt hat, geleistet wurden, es sei denn, die Leistungen wurden durch eine Handlung im Sinne des § 69 Abs. 1 Z 1 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 (AVG), BGBl. Nr. 51, herbeigeführt.“
  * § 11 Abs 2 Satz 2: „Auf das Aufrechnungs- und Rückforderungsrecht ist § 107 Abs. 2 ASVG anzuwenden.“
  * § 11 Abs 3 Satz 1: „Sind Pflegegelder gemäß Abs. 1 und 2 zu ersetzen, so ist der Ersatz durch Aufrechnung zu bewirken.“
  * § 11 Abs 3 Satz 2: „Kann der Ersatz nicht oder nicht zur Gänze durch Aufrechnung mit dem Pflegegeld bewirkt werden, so kann der Ersatz unter Bedachtnahme auf die wirtschaftlichen Verhältnisse durch Aufrechnung mit der Grundleistung (§ 3), jedoch höchstens bis zu deren Hälfte,vorgenommen werden.“
  * § 11 Abs 4: „Kann keine Aufrechnung stattfinden, so sind zu Unrecht empfangene Pflegegelder zurückzufordern.“
  * § 11 Abs 5 Satz 1: „Ist die sofortige Hereinbringung durch Aufrechnung oder Rückzahlung auf Grund der wirtschaftlichen Verhältnisse des Ersatzpflichtigen oder nach der Lage des Falles nicht möglich oder unbillig, ist die Abstattung in Raten zu bewilligen oder kann die Forderung vom Entscheidungsträger gestundet werden.“
  * § 11 Abs 5 Satz 2: „Stundungszinsen sind nicht vorzuschreiben.“
  * § 11 Abs 6: „Wenn die Verpflichtung zum Ersatz zu Unrecht empfangener Pflegegelder eine besondere Härte bedeuten würde oder wenn das Verfahren mit Kosten oder Weiterungen verbunden wäre, die in keinem Verhältnis zum zu Unrecht empfangenen Betrag stehen würden, kann der Entscheidungsträger von der Hereinbringung absehen.“
  * § 11 Abs 7 Satz 1: „Pflegegelder, die für einen nach dem Zeitpunkt des Todes liegenden Zeitraum ausgezahlt wurden, sind zu ersetzen.“
  * § 11 Abs 7 Satz 2: „Empfang in gutem Glauben kann nicht eingewendet werden. Abs. 5 und 6 gelten sinngemäß.“
* **§ 12 BPGG:**
  * § 12 Abs 1 Satz 1: „Der Anspruch auf Pflegegeld ruht“
  * § 12 Abs 1 Z 1: „während eines stationären Aufenthaltes in einer Krankenanstalt oder einer stationären Einrichtung für medizinische Maßnahmen der Rehabilitation, Maßnahmen der Gesundheitsvorsorge, zur Festigung der Gesundheit oder der Unfallheilbehandlung im In- oder Ausland ab dem Tag, der auf die Aufnahme folgt, wenn ein in- oder ausländischer Träger der Sozialversicherung, ein Landesgesundheitsfonds im Sinne der Vereinbarung gemäß Art. 15a B-VG über die Organisation und Finanzierung des Gesundheitswesens, BGBl. I Nr. 105/2008, der Bund oder eine Krankenfürsorgeanstalt für die Kosten der Pflege der allgemeinen Gebührenklasse oder des Aufenthaltes in einer stationären Einrichtung überwiegend aufkommt,“
  * § 12 Abs 1 Z 2: „für die Dauer der Rentenumwandlung gemäß § 56 KOVG 1957, § 61 HVG oder § 2 OFG sowie einer Unterbringung gemäß § 2 Abs. 2 lit. c des Impfschadengesetzes,“
  * § 12 Abs 1 Z 3: „für die Dauer der Verbüßung einer Freiheitsstrafe; dies gilt nicht, wenn die Freiheitsstrafe durch Anhaltung im elektronisch überwachten Hausarrest nach dem Fünften Abschnitt des Strafvollzugsgesetzes vollzogen wird,“
  * § 12 Abs 1 Z 4: „für die Dauer der Unterbringung des Anspruchsberechtigten auf Kosten des Bundes in einem forensisch-therapeutischen Zentrum gemäß § 21 des Strafgesetzbuches (StGB), BGBl. Nr. 60/1974, in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher gemäß § 22 StGB oder in einer Anstalt für gefährliche Rückfallstäter gemäß § 23 StGB.“
  * § 12 Abs 2: „Die Träger der Kranken- und Unfallversicherung, die Krankenfürsorgeanstalten sowie die in Abs. 1 Z 1 genannten Landesgesundheitsfonds sind verpflichtet, dem zuständigen Entscheidungsträger einen stationären Aufenthalt gemäß Abs. 1 Z 1 eines Pflegegeldbeziehers umgehend zu melden.“
  * § 12 Abs 3 Satz 1: „Das Pflegegeld ist auf Antrag weiter zu leisten“
  * § 12 Abs 3 Z 1 Satz 1: „für die Dauer von höchstens drei Monaten des stationären Aufenthaltes gemäß Abs. 1 Z 1 in dem Umfang, in dem pflegebedingte Aufwendungen nachgewiesen werden, die sich aus“
  * § 12 Abs 3 Z 1 lit a: „einem der Pflichtversicherung nach dem ASVG unterliegenden Dienstverhältnis (Vollversicherung oder Teilversicherung in der Unfallversicherung) eines Pflegegeldbeziehers mit einer Pflegeperson oder“
  * § 12 Abs 3 Z 1 lit b: „der Erfüllung des Tatbestandes gemäß § 2 Abs. 1 Z 4 GSVG oder“
  * § 12 Abs 3 Z 1 lit c: „einem vertraglichen Betreuungsverhältnis eines Pflegegeldbeziehers oder seines Angehörigen gemäß § 1 Abs. 2 des Bundesgesetzes, mit dem Bestimmungen über die Betreuung von Personen in privaten Haushalten erlassen werden (Hausbetreuungsgesetz – HBeG), BGBl. I Nr. 33/2007, oder gemäß § 159 der Gewerbeordnung 1994 – GewO 1994, BGBl. Nr. 194, ergeben.“
  * § 12 Abs 3 Z 1 Schlussteil: „Das Pflegegeld ist jedoch über diesen Zeitraum hinaus weiter zu leisten, wenn damit für den Pflegebedürftigen eine besondere Härte vermieden wird;“
  * § 12 Abs 3 Z 2: „für die Dauer des stationären Aufenthaltes gemäß Abs. 1 Z 1 in dem Umfang der Beitragshöhe für die Weiterversicherung einer Pflegeperson gemäß § 77 Abs. 6 und 9 ASVG, § 33 Abs. 9 und 10 GSVG, § 8 FSVG oder § 28 Abs. 6 und 7 BSVG, der Beitragshöhe für die Selbstversicherung einer Pflegeperson gemäß § 77 Abs. 8 und 9 ASVG oder der Beitragshöhe für die Selbstversicherung einer Pflegeperson gemäß § 589 Abs. 5 ASVG;“
  * § 12 Abs 3 Z 3: „während des stationären Aufenthaltes gemäß Abs. 1 Z 1, wenn und solange auch die Pflegeperson als Begleitperson stationär aufgenommen wurde, weil der Aufenthalt ohne diese nicht möglich wäre oder bei Kindern, unmündigen Minderjährigen oder geistig Behinderten in deren Interesse erforderlich ist.“
  * § 12 Abs 4 Satz 1: „Wird das Pflegegeld aliquotiert, so ist der Kalendermonat einheitlich mit 30 Tagen anzunehmen.“
  * § 12 Abs 4 Satz 2: „Für die Zeit des Ruhens des Anspruches auf Pflegegeld gemäß Abs. 1 Z 2 gebührt ein Taschengeld in Höhe von 10 vH des Pflegegeldes der Stufe 3.“
  * § 12 Abs 5: „Bescheide über das Ruhen des Pflegegeldes gemäß Abs. 1 Z 1 und über die Anrechnung gemäß Abs. 6 sind nur dann zu erlassen, wenn dies der Pflegegeldbezieher innerhalb einer Frist von drei Monaten nach dem Wegfall des Ruhensgrundes beantragt.“
  * § 12 Abs 6 Satz 1: „Hat der Entscheidungsträger Pflegegelder angewiesen, die gemäß Abs. 1 nicht mehr auszuzahlen waren, so sind diese Pflegegelder auf das Taschengeld oder künftig auszuzahlendes Pflegegeld anzurechnen.“
  * § 12 Abs 6 Satz 2: „Kann keine Anrechnung stattfinden, sind diese Pflegegelder zurückzufordern.“
* **§ 13 BPGG:**
  * § 13 Abs 1 Satz 1: „Wird eine pflegebedürftige Person auf Kosten oder unter Kostenbeteiligung eines Landes, einer Gemeinde oder eines Sozialhilfeträgers“
  * § 13 Abs 1 Z 1: „in einem Pflege-, Wohn-, Alten- oder Erziehungsheim,“
  * § 13 Abs 1 Z 2: „in einer Sonderkrankenanstalt für Psychiatrie oder in einer ähnlichen Einrichtung,“
  * § 13 Abs 1 Z 3: „außerhalb einer der in Z 1 und 2 angeführten Einrichtungen im Rahmen eines Familienverbandes,“
  * § 13 Abs 1 Z 4: „auf einer von einem Träger der öffentlichen Wohlfahrtspflege, einer kirchlichen oder anderen karitativen Vereinigung geführten Pflegestelle oder“
  * § 13 Abs 1 Z 5: „in einer Krankenanstalt, sofern der Aufenthalt nicht durch die Notwendigkeit ärztlicher Behandlung bedingt ist (Asylierung),“
  * § 13 Abs 1 Schlussteil Satz 1: „stationär gepflegt, so geht für die Zeit dieser Pflege der Anspruch auf Pflegegeld bis zur Höhe der Verpflegskosten, höchstens jedoch bis zu 80 vH, auf den jeweiligen Kostenträger über.“
  * § 13 Abs 1 Schlussteil Satz 2: „Die genannten Kostenträger sind verpflichtet, den jeweiligen Entscheidungsträger (§ 22) über eine solche stationäre Pflege von Amts wegen unverzüglich zu verständigen.“
  * § 13 Abs 1 Schlussteil Satz 3: „Im Fall der Z 5 erfolgt der Anspruchsübergang höchstens für die Dauer von drei Monaten.“
  * § 13 Abs 1 Schlussteil Satz 4: „Für die Dauer des Anspruchsüberganges gebührt der pflegebedürftigen Person ein Taschengeld in Höhe von 10 vH des Pflegegeldes der Stufe 3; im Übrigen ruht der Anspruch auf Pflegegeld.“
  * § 13 Abs 1 Schlussteil Satz 5: „Übersteigt die Summe aus Taschengeld und übergehendem Anspruch die gebührende Pflegegeldleistung, so ist der übergehende Anspruch entsprechend zu kürzen.“
  * § 13 Abs 2: „Der Anspruchsübergang tritt mit dem auf das Einlangen der Verständigung beim Entscheidungsträger folgenden Monat ein.“
  * § 13 Abs 3: „Abs. 1 ist nur anzuwenden, wenn und insoweit die Verpflegskosten nicht auf Grund anderer bundes- oder landesgesetzlicher Ersatzansprüche der Kostenträger gedeckt sind.“
  * § 13 Abs 4: „Hat der Entscheidungsträger Pflegegelder angewiesen, die gemäß Abs. 1 und 2 nicht mehr auszuzahlen waren, so sind diese Pflegegelder auf das Taschengeld oder auf künftig auszuzahlendes Pflegegeld anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 7: 4, § 8: 0, § 10: 0, § 11: 2, § 12: 6, § 13: 10 Treffer). Nicht abgefragt: VwGH und VfGH. Von den Treffern zu § 11 und zu einem Teil von § 12 betreffen mehrere andere Gesetze (Betriebspensionsgesetz, Exekutionsordnung, Tiroler Pflegegeldgesetz); sie sind nicht übernommen. Rechtssätze im Wortlaut:
* Zu § 7:
* § 7, OGH **RS0129523** (`ECLI:AT:OGH0002:2014:RS0129523`, 10ObS2/14p; 10ObS86/14s; 2014-08-26): »§ 7 BPGG als Antikumulierungsnorm erfasst nur tatsächlich bezogene Leistungen; ein erst zu realisierender Anspruch rechtfertigt daher noch keine Anrechnung.« Einordnung: Das Modell rechnet nur Leistungen an, die tatsächlich bezogen werden (`Fremdleistung.tatsaechlichBezogen`).
* § 7, OGH **RS0124350** (`ECLI:AT:OGH0002:2008:RS0124350`, 10ObS121/08d; 10ObS25/21f; 2021-04-27): »Ansprüche auf deutsches Pflegegeld aus einer freiwilligen Krankenversicherung (Pflegeversicherung) sind auf den Anspruch auf österreichisches Pflegegeld ohne Abzug der für die freiwillige Krankenversicherung geleisteten Versicherungsbeiträge anzurechnen.«
* § 7, OGH **RS0111079** (`ECLI:AT:OGH0002:1998:RS0111079`, 10ObS381/98x; 10ObS331/99w; 10ObS329/01g; 10ObS95/02x; 10ObS104/09f; 2009-07-21): »Die Anrechnung nach § 7 BPGG (§ 6 WrPGG) beeinflußt weder die Einstufung des Betroffenen in eine bestimmte Pflegegeldstufe noch seinen Pflegebedarf, wohl aber die Höhe des auszuzahlenden Betrages. Eine die Höhe des Pflegegeldes wesentliche Veränderung wird auch dann angenommen, wenn sich die nach den genannten Vorschriften anrechenbaren Geldleistungen ändern.« Einordnung: Eine Änderung der anrechenbaren Leistung ändert den auszuzahlenden Betrag, nicht die Stufe (`pflegegeldNachAnrechnung` ändert die Stufe nicht).
* Zu § 12:
* § 12, OGH **RS0110815** (`ECLI:AT:OGH0002:1998:RS0110815`, 10ObS317/98k; 1998-10-13): »Grund für diese Bestimmung ist die Vermeidung einer Doppelversorgung des Pflegebedürftigen.«
* § 12, OGH **RS0085523** (`ECLI:AT:OGH0002:1992:RS0085523`, 10ObS235/92; 10ObS156/92; 10ObS87/99p; 10ObS96/00s; 10ObS65/02k; 3Ob248/05z; 2006-03-29): »§ 367 Abs 2 ASVG verpflichtet die Sozialversicherungsträger zur Bescheiderlassung über die Feststellung des Ruhens in jenem Umfang, in dem sie eine Bescheidpflicht über die Zuerkennung der Leistung trifft. Im Umfang dieser Bescheiderlassungspflicht wird das Ruhen daher nicht ex lege, sondern erst mit der Erlassung des Bescheides wirksam.« Einordnung: Das Modell sagt nur, wann das Ruhen nach dem Wortlaut eintritt (`ruht`); ob es nach dem Rechtssatz erst mit dem Bescheid wirksam wird, ist Verfahrensrecht und im Modell nicht abgebildet (siehe Nicht modelliert).
* § 12, OGH **RS0109682** (`ECLI:AT:OGH0002:1998:RS0109682`, 10ObS108/98z; 1998-03-31): »Auf behauptete Ruhenszeiten (hier: zufolge stationärer Aufenthalte im Krankenhaus) kann nicht Bedacht genommen werden, wenn es an einem hiefür erforderlichen (Ruhensbescheid)Bescheid mangelt (vergleiche 10 ObS 407/97v).«
* Zu § 13:
* § 13, OGH **RS0107497** (`ECLI:AT:OGH0002:1997:RS0107497`, 10ObS29/97f; 10ObS387/97b; 10ObS348/98v; 2Ob190/07s; 10ObS194/09s; 10Ob34/10p; 2Ob230/18i; 2020-01-30): »Der Anspruchsübergang nach § 13 Abs 1 BPGG erfolgt kraft Legalzession. Der Anspruchsübergang tritt dabei gemäß Abs 2 mit dem auf das Einlangen der Verständigung beim Entscheidungsträger folgenden Monat ein, mit welchem Zeitpunkt die Legalzession und damit auch der Verlust der Aktivlegitimation des Betroffenen hinsichtlich der vom Anspruchsübergang erfassten Teile des Pflegegeldes eintritt.«
* § 13, OGH **RS0111064** (`ECLI:AT:OGH0002:1998:RS0111064`, 10ObS348/98v; 1998-10-20): »Der Anspruchsübergang hängt nach § 13 Abs 2 BPGG vom Vorliegen einer Verständigung (sei es der pflegebedürftigen Person, sei es des Trägers der Sozialhilfe) an den Entscheidungsträger des Pflegegeldes ab.«
* § 13, OGH **RS0109345** (`ECLI:AT:OGH0002:1998:RS0109345`, 10ObS407/97v; 10ObS220/00a; 2000-11-14): »Der Übergang des Pflegegeldanspruches auf einen Sozialhilfeträger setzt voraus, daß dieser - zumindest teilweise - für die Kosten der stationären Unterbringung und Pflege in einer der in § 13 Abs 1 Z 1 bis 5 BPGG genannten Einrichtung aufkommt. Dies ist nach den Landessozialhilfegesetzen regelmäßig der Fall, wenn die pflegebedürftige Person nicht mehr in der Lage ist, den Lebensbedarf bzw Lebensunterhalt aus eigenem zu bestreiten und dieser Bedarf daher durch Unterbringung in einem Heim oder einer ähnlichen stationären Einrichtung gesichert werden soll. Die Leistung wird jedoch nur insoweit gewährt, als der Einsatz der eigenen Mittel des Hilfesuchenden, also seines Einkommens und seines (verwertbaren) Vermögens nicht ausreicht, den betreffenden Bedarf zu sichern und auch keine anderen Personen oder Einrichtungen zu einer Hilfeleistung verpflichtet sind. In jenem Maß, in dem die pflegebedürftige Person für die Unterbringung Eigenleistungen erbringt, reduziert sich der Anteil des Sozialhilfeträgers auf eine bloße Kostenbeteiligung.«
* § 13, OGH **RS0114364** (`ECLI:AT:OGH0002:2000:RS0114364`, 10ObS220/00a; 2000-11-14): »Der Begriff "stationär gepflegt" in § 13 Abs 1 BPGG impliziert, dass in der betreffenden Einrichtung grundsätzlich alle Betreuungs- und Hilfsangebote vorhanden sein müssen, die zur Abdeckung der insbesondere in § 1 Abs 2 beziehungsweise § 2 Abs 2 EinstV angeführten Bedarfsbereiche erforderlich sind.«
* § 13, OGH **RS0125538** (`ECLI:AT:OGH0002:2009:RS0125538`, 10ObS194/09s; 2009-12-15): »Von einem Ende des Anspruchsübergangs […] kann aber grundsätzlich nur dann gesprochen werden, wenn ein Pflegebedürftiger nicht mehr unter Kostenbeteiligung des Sozialhilfeträgers in einer der in § 13 Abs 1 Z 1 bis 5 BPGG genannten Einrichtung stationär gepflegt wird, sei es, dass er seinen Aufenthalt in einer solchen Anstalt beendet oder dass die Kosten der Pflege nicht mehr von einem Träger der Sozialhilfe getragen werden.«

Nicht übernommen: RW0000586 (§ 7, betrifft die Einstufung), RS0126748 und RS0115806 (§ 11, anderes Gesetz), RS0085557, RS0001517, RS0001528 (§ 12, anderes Thema), RS0086671 (§ 13, Hilfsbedarf Heizung), RS0122166 und RS0109346 (§ 13, zur Frage, wann jemand Selbstzahler ist; das Modell führt die Kostenbeteiligung als Tatsache `kostenbeteiligung`), RS0114365 und RS0111065 (§ 13, Kostenverrechnung und Bezugsberechtigung nach dem Tod; die Letztere gehört zu § 19).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt. Nach RS0085523 wirkt das Ruhen nach § 12 erst mit der Erlassung des Ruhensbescheids (in dem Umfang, in dem eine Bescheidpflicht besteht); der Wortlaut des § 12 Abs 1 („Der Anspruch auf Pflegegeld ruht“) sagt dazu nichts. Das Modell rechnet den Tatbestand des Ruhens und nimmt die Wirkung nicht vorweg (`ruht` ist das Ruhen nach dem Tatbestand, keine Aussage zur Wirksamkeit).

## Befunde

* **Anrechnung mindert, aber nie unter null (`pflegegeldNachAnrechnung_beispiele`):** Anrechenbar sind nur tatsächlich bezogene Leistungen wegen Pflegebedürftigkeit; die erhöhte Familienbeihilfe für erheblich behinderte Kinder ist ausgenommen.
* **Vorschuss und Rückersatz sind Spiegelbilder (`vorschuss_rest_und_ueberzahlung`):** Ist der Vorschuss höher als das gebührende Pflegegeld, ist die Differenz zu Unrecht empfangen; sonst bleibt ein Rest auszuzahlen.
* **Drei Jahre rückwirkend (`ersatzfaehigerMonat_grenze`):** Der früheste ersatzfähige Monat liegt 36 Monate vor dem Monat der Kenntnis; ein Monat davor ist nicht mehr ersatzfähig, außer wenn die Leistung durch eine Handlung nach § 69 Abs 1 Z 1 AVG herbeigeführt wurde.
* **Nach dem Tod ist guter Glaube ohne Bedeutung (`guter_glaube_unerheblich`).**
* **Die Hälfte der Grundleistung ist die Obergrenze der Aufrechnung (`maxAufrechnungGrundleistung_beispiele`).**
* **Ruhen kennt vier Gründe (`ruht_beispiele`):** Der elektronisch überwachte Hausarrest ist keine Verbüßung im Sinne der Z 3; der Entlassungstag eines stationären Aufenthalts ist im Wortlaut nicht geregelt (Ergebnis offen).
* **Taschengeld ist ein Zehntel der Stufe 3 (`taschengeld2026`):** 2026 sind das 59,26 Euro. Beim Anspruchsübergang wird der übergehende Anspruch gekürzt, wenn Taschengeld und übergehender Anspruch zusammen das Pflegegeld übersteigen (`uebergangsbetrag_kuerzung_stufe1`): Das tritt 2026 in Stufe 1 ein, nicht in den Stufen 2 bis 7.
* **Fristen:** Vier Wochen für die Anzeige enden am gleichen Wochentag (`anzeigeEnde_beispiele`); fällt das Ende auf einen Samstag, Sonntag oder Feiertag, verschiebt es sich auf den nächsten Werktag.

**Annahmen:**

* **Fristrechnung (§ 10, § 12 Abs 5):** Das BPGG nennt keine Berechnung. Nach § 24 BPGG gilt vor den Sozialversicherungsträgern das ASVG (§§ 354, 358 bis 361, 362a bis 367) und nur vor den übrigen Entscheidungsträgern das AVG. Alle Entscheidungsträger des § 22 Abs 1 sind Sozialversicherungsträger, das ASVG ist also der Regelfall (`Entscheidungstraeger.istSozialversicherungstraeger`). Die Fristfunktionen haben deshalb einen Parameter für das Verfahrensrecht: Im AVG-Zweig rechnen sie nach den AVG-Bausteinen (Wochen: gleicher Wochentag, Monate: gleicher Tag des Monats, danach Verschiebung nach § 33 Abs 2 AVG, Postlaufregel § 33 Abs 3 AVG); im ASVG-Zweig ist das Ergebnis `none` (offen), weil die Fristregeln der ASVG-Normen nicht gelesen sind. Dass die AVG-Rechnung am 24. Dezember (nach § 33 Abs 2 AVG frei) und beim Postlauf vom ASVG-Ergebnis abweichen kann, ist nicht geprüft; ob die Fristen verfahrensrechtlich oder materiell-rechtlich sind, ebenfalls nicht. Der Kalender ist ein Parameter.
* **Rückersatz (§ 11 Abs 2 Satz 1):** Der Wortlaut beschränkt den Ersatz auf Pflegegelder, die für einen Zeitraum von höchstens drei Jahren vor dem Ersten des Monats der Kenntnis geleistet wurden. Das Modell liest das als rückwärtige Grenze (36 Monate vor dem Monat der Kenntnis); Leistungen für den Monat der Kenntnis und die Zeit danach sind nicht ausgeschlossen.
* **Stationärer Aufenthalt (§ 12 Abs 1 Z 1 und Abs 3 Z 1):** „Ab dem Tag, der auf die Aufnahme folgt“ ist wörtlich übernommen; der Entlassungstag ist nicht geregelt. Die drei Monate der Weiterleistung zählen als volle Monate des Aufenthalts.
* **Aliquotierung (§ 12 Abs 4 Satz 1):** Der Monat hat 30 Tage; wie auf den Cent gerundet wird, steht nicht im Gesetz. Das Modell rundet ab (Ganzzahldivision), der Rest bleibt unter einem Cent (`aliquot_rest`).
* **80 vH (§ 13 Abs 1):** Der Wortlaut nennt „höchstens jedoch bis zu 80 vH“ ohne Bezugsgröße; das Modell nimmt das Pflegegeld der Stufe an.
* Beträge, Stufen und Jahr sind Parameter (`Betraege`); die Beispiele rechnen mit den Beträgen für 2026 (`betraege2026`).

## Nicht modelliert

* @nicht-modelliert p11/abs2/satz2: Verweis auf § 107 Abs 2 ASVG für das Aufrechnungs- und Rückforderungsrecht; die Vorschrift gehört dem ASVG und ist nicht Gegenstand dieses Pakets.
* @nicht-modelliert p11/abs5/satz2: Stundungszinsen sind nicht vorzuschreiben; das Modell kennt keine Zinsberechnung, das Verbot hat deshalb keine Rechenregel.
* @nicht-modelliert p11/abs6: Absehen von der Hereinbringung bei besonderer Härte oder unverhältnismäßigen Kosten (Ermessen des Entscheidungsträgers).
* @nicht-modelliert p12/abs2: Meldepflicht der Kranken- und Unfallversicherungsträger, Krankenfürsorgeanstalten und Landesgesundheitsfonds an den Entscheidungsträger; Organisationspflicht Dritter ohne Rechenregel für die Ansprüche.
* @nicht-modelliert p12/abs3/z1/lita: Art der nachgewiesenen pflegebedingten Aufwendungen (Dienstverhältnis nach ASVG); der Modellparameter `nachgewiesen` trägt den Betrag, welche Aufwendungen nachweisfähig sind, ist eine Tatsachenfrage.
* @nicht-modelliert p12/abs3/z1/litb: Art der nachgewiesenen Aufwendungen (Tatbestand nach § 2 Abs 1 Z 4 GSVG), siehe lit a.
* @nicht-modelliert p12/abs3/z1/litc: Art der nachgewiesenen Aufwendungen (vertragliches Betreuungsverhältnis nach HBeG oder § 159 GewO 1994), siehe lit a.
* @nicht-modelliert p13/abs1/s1/satz2: Pflicht der Kostenträger, den Entscheidungsträger von Amts wegen unverzüglich zu verständigen; Pflicht Dritter ohne Rechenregel. Die Verständigung ist als Tatsache der Beginn des Anspruchsübergangs (§ 13 Abs 2, `uebergangBeginnMonat`).

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 136 Mutanten, 124 gültig, 120 getötet, 4 überlebt, 12 ungültig.

* **Überlebende:** Vier Überlebende, gleichwertig: Drei Änderungen des Versatzes in `monatNr` (der Monatszähler kommt nur in Differenzen und Vergleichen mit anderen `monatNr`-Werten vor, ein Versatz verschiebt alle Werte gleich) und ein vertauschtes Argument bei `Wertung.und`/`oder` (kommutativ).
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** `ratenZuBewilligen` und `ersatzpflichtNachTod` hat das Werkzeug nicht erreicht (Negation und Vergleich ohne gültigen Mutanten); von Hand geprüft: `ratenZuBewilligen` ohne `nicht` bricht `ratenZuBewilligen_beispiele`, `ersatzpflichtNachTod` mit `le` statt `lt` bricht `ersatzpflichtNachTod_beispiele`. Dort ist `ersatzpflichtNachTod_beispiele` deshalb als Satz ohne brechenden Mutanten gemeldet, aber durch den Handmutanten gedeckt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 10, 11, 12, 13 BPGG | `pflegegeldNachAnrechnung_beispiele`, `vorschussZulaessig_beispiele`, `vorschuss_rest_und_ueberzahlung`, `ersatzpflicht_beispiele`

namespace AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung

open AustrianLawLean.AVG.Fristen (Datum Tag Kalender fristEndeWochen fristEndeMonate rechtzeitigMitPostlauf kalender2026 tagNr)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.BPGG.Pflegegeld (Betraege Stufe betrag betraege2026)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anrechnung (§ 7) -/

/-- Art einer anderen Geldleistung (§ 7). -/
inductive Leistungsart where
  /-- Geldleistung wegen Pflegebedürftigkeit nach anderen bundesgesetzlichen oder ausländischen Vorschriften. -/
  | pflegebedingt
  /-- Erhöhung der Familienbeihilfe für erheblich behinderte Kinder (§ 8 Abs 4 FLAG 1967): ausgenommen. -/
  | erhoehteFamilienbeihilfe
  /-- Jede andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine andere Geldleistung mit ihrem Monatsbetrag in Cent. -/
structure Fremdleistung where
  /-- Art der Leistung. -/
  art : Leistungsart
  /-- Monatsbetrag in Cent. -/
  betrag : Nat
  /-- Wird die Leistung tatsächlich bezogen (ein erst zu realisierender Anspruch rechtfertigt keine Anrechnung)? -/
  tatsaechlichBezogen : Bool
  deriving DecidableEq, Repr

/-- Ist die Leistung auf das Pflegegeld anzurechnen? Pflegebedingte Leistungen, die tatsächlich bezogen werden; nicht die erhöhte Familienbeihilfe.
@key p7/t1/satz1
@key p7/t1/satz2 -/
def anrechenbar (l : Fremdleistung) : Bool := l.art = .pflegebedingt && l.tatsaechlichBezogen

/-- Die Summe der anrechenbaren Leistungen in Cent. -/
def angerechnet (ls : List Fremdleistung) : Nat :=
  (ls.filter anrechenbar).foldl (fun s l => s + l.betrag) 0

/-- Das Pflegegeld nach der Anrechnung in Cent (nie unter null). Die Stufe ändert die Anrechnung nicht.
@key p7/t1/satz1 -/
def pflegegeldNachAnrechnung (pflegegeld : Nat) (ls : List Fremdleistung) : Nat := pflegegeld - angerechnet ls

/-! ## Vorschuss (§ 8) -/

/-- **§ 8 Abs 1:** Ein Vorschuss kann auf Antrag vor Abschluss des Ermittlungsverfahrens gewährt werden, wenn die Leistungspflicht dem Grunde nach
feststeht (Wertung). Ohne Antrag ist ein Vorschuss ausgeschlossen („nein“).
@key p8/abs1 -/
def vorschussZulaessig (antrag : Bool) (leistungspflichtDemGrundeNach : Wertung) : Wertung :=
  if antrag = false then .nein else leistungspflichtDemGrundeNach

/-- **§ 8 Abs 2:** Der Vorschuss wird auf das gebührende Pflegegeld angerechnet; es bleibt der Rest (nie unter null) auszuzahlen.
@key p8/abs2 -/
def restNachVorschuss (gebuehrend vorschuss : Nat) : Nat := gebuehrend - vorschuss

/-- **§ 8 Abs 3:** Zu Unrecht empfangene Vorschüsse (soweit sie das gebührende Pflegegeld übersteigen) sind dem Entscheidungsträger nach § 11 zu ersetzen.
@key p8/abs3 -/
def zuUnrechtVorschuss (gebuehrend vorschuss : Nat) : Nat := vorschuss - gebuehrend

/-! ## Anzeigepflicht (§ 10) -/

/-- **§ 10:** Die Anzeige einer bekannten Veränderung ist binnen vier Wochen fällig; die Frist beginnt mit dem Tag der Kenntnis, endet am gleichen
Wochentag vier Wochen später und verschiebt sich bei freiem Tag auf den nächsten Werktag (§ 32 Abs 2 und § 33 Abs 2 AVG) nur im AVG-Zweig des § 24; im ASVG-Zweig ist das Ergebnis offen (`none`).
@key p10/t1 -/
def anzeigeEnde (v : Verfahren) (k : Kalender) (kenntnis : Tag) : Option Tag := nachVerfahren v (fristEndeWochen k kenntnis 4)

/-- Die Anzeige ist rechtzeitig, wenn sie spätestens am Endtag zur Post gegeben wird (Annahme: Postlauf nicht eingerechnet). -/
def anzeigeRechtzeitig (v : Verfahren) (k : Kalender) (kenntnis uebergabe : Tag) : Option Bool :=
  (anzeigeEnde v k kenntnis).map fun ende => rechtzeitigMitPostlauf ende uebergabe

/-! ## Ersatz zu Unrecht empfangener Pflegegelder (§ 11) -/

/-- Die Tatsachen zur Ersatzpflicht (§ 11 Abs 1). -/
structure Ueberzahlung where
  /-- Wurden Pflegegelder zu Unrecht empfangen? -/
  zuUnrechtEmpfangen : Bool
  /-- Bezug durch bewusst unwahre Angaben oder bewusste Verschweigung wesentlicher Tatsachen herbeigeführt? -/
  unwahreAngabenOderVerschweigen : Bool
  /-- Anzeigepflicht (§ 10) verletzt? -/
  anzeigepflichtVerletzt : Bool
  /-- Musste der Zahlungsempfänger erkennen, dass das Pflegegeld nicht oder nicht in dieser Höhe gebührte? (Wertung.) -/
  erkennenMuessen : Wertung := .offen
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1:** Zu Unrecht empfangene Pflegegelder sind zu ersetzen, wenn der Bezug durch bewusst unwahre Angaben, bewusste Verschweigung
oder Verletzung der Anzeigepflicht herbeigeführt wurde oder wenn der Empfänger erkennen musste, dass das Pflegegeld nicht oder nicht in dieser Höhe
gebührte. Wurde nichts zu Unrecht empfangen, besteht keine Pflicht („nein“); ein feststehender Grund schlägt die offene Wertung.
@key p11/abs1 -/
def ersatzpflicht (u : Ueberzahlung) : Wertung :=
  if u.zuUnrechtEmpfangen = false then .nein
  else if u.unwahreAngabenOderVerschweigen = true || u.anzeigepflichtVerletzt = true then .ja
  else u.erkennenMuessen

/-- Der Monatszähler eines Datums (Jahr mal zwölf plus Monat minus eins). -/
def monatNr (d : Datum) : Nat := d.jahr * 12 + d.monat - 1

/-- **§ 11 Abs 2 Satz 1:** Ein Leistungsmonat (als Monatszähler) ist ersatzfähig, wenn er nicht mehr als 36 Monate vor dem Monat liegt, in dem der
Entscheidungsträger vom Ersatzgrund Kenntnis erlangt hat, oder wenn die Leistung durch eine Handlung nach § 69 Abs 1 Z 1 AVG herbeigeführt wurde.
@key p11/abs2/satz1 -/
def ersatzfaehigerMonat (kenntnis : Datum) (handlungNachAvg69 : Bool) (leistungsmonat : Nat) : Bool :=
  handlungNachAvg69 || decide (monatNr kenntnis ≤ leistungsmonat + 36)

/-- **§ 11 Abs 3 Satz 2:** Die Aufrechnung mit der Grundleistung ist höchstens bis zu deren Hälfte zulässig (Cent, abgerundet).
@key p11/abs3/satz2 -/
def maxAufrechnungGrundleistung (grundleistung : Nat) : Nat := grundleistung / 2

/-- **§ 11 Abs 3 Satz 1 und 2:** Der Ersatz wird zuerst durch Aufrechnung mit dem Pflegegeld bewirkt. Die Aufrechnung mit der Grundleistung kommt
nur in Betracht, wenn das nicht oder nicht zur Gänze möglich ist (`pflegegeldReicht` falsch); dann entscheidet die Berücksichtigung der
wirtschaftlichen Verhältnisse (Wertung).
@key p11/abs3/satz1 -/
def aufrechnungGrundleistungInBetracht (pflegegeldReicht : Bool) (wirtschaftlicheVerhaeltnisse : Wertung) : Wertung :=
  if pflegegeldReicht = true then .nein else wirtschaftlicheVerhaeltnisse

/-- **§ 11 Abs 4:** Kann keine Aufrechnung stattfinden, sind zu Unrecht empfangene Pflegegelder zurückzufordern. Im Modell: Rückforderung nur bei Ersatzpflicht (§ 11 Abs 1) und nur für den Rest,
der nach der Aufrechnung mit dem Pflegegeld und, soweit nach den wirtschaftlichen Verhältnissen zulässig, mit der Grundleistung (höchstens deren Hälfte) bleibt. Bleibt nach dem Pflegegeld nichts offen, gibt es
keine Rückforderung („nein“); übersteigt der Rest die halbe Grundleistung, ist der Überschuss jedenfalls zurückzufordern („ja“); sonst entscheiden die wirtschaftlichen Verhältnisse (Wertung).
@key p11/abs4 -/
def rueckforderung (ersatzpflicht : Wertung) (ersatz pflegegeld grundleistung : Nat) (wirtschaftlicheVerhaeltnisse : Wertung) : Wertung :=
  Wertung.und ersatzpflicht
    (if ersatz ≤ pflegegeld then .nein
     else if maxAufrechnungGrundleistung grundleistung < ersatz - pflegegeld then .ja
     else Wertung.nicht (aufrechnungGrundleistungInBetracht false wirtschaftlicheVerhaeltnisse))

/-- Der Betrag in Cent, der nach der Aufrechnung mit dem Pflegegeld und (wenn `mitGrundleistung`) mit der halben Grundleistung zurückzufordern bleibt.
@key p11/abs4 -/
def rueckforderungsbetrag (ersatz pflegegeld grundleistung : Nat) (mitGrundleistung : Bool) : Nat :=
  ersatz - pflegegeld - (if mitGrundleistung then maxAufrechnungGrundleistung grundleistung else 0)

/-- **§ 11 Abs 5 Satz 1:** Ist die sofortige Hereinbringung nach den wirtschaftlichen Verhältnissen oder nach der Lage des Falles nicht möglich oder unbillig, ist die Abstattung in Raten zu bewilligen
(Rechtsanspruch; Wertung der Möglichkeit und Billigkeit). Dass die Forderung auch gestundet werden kann, ist Ermessen und nicht modelliert.
@key p11/abs5/satz1 -/
def ratenZuBewilligen (sofortigeHereinbringungMoeglichUndBillig : Wertung) : Wertung := Wertung.nicht sofortigeHereinbringungMoeglichUndBillig

/-- **§ 11 Abs 7:** Pflegegelder für einen Zeitraum, der nach dem Zeitpunkt des Todes liegt (Beginn des Zeitraums nach dem Todestag; Annahme: der Todestag selbst gehört noch nicht dazu), sind zu ersetzen.
Der Empfang in gutem Glauben kann nicht eingewendet werden: Die Funktion hat deshalb keinen Parameter dafür (kein Einwand, keine Wirkung auf das Ergebnis).
@key p11/abs7/satz1
@key p11/abs7/satz2 -/
def ersatzpflichtNachTod (tod zeitraumBeginn : Datum) : Bool := tod.lt zeitraumBeginn

/-! ## Ruhen (§ 12) -/

/-- Ein stationärer Aufenthalt nach § 12 Abs 1 Z 1. -/
structure Aufenthalt where
  /-- Tag der Aufnahme. -/
  aufnahme : Tag
  /-- Tag der Entlassung (`none`: noch nicht entlassen). -/
  entlassung : Option Tag
  /-- Kommt ein in- oder ausländischer Sozialversicherungsträger, ein Landesgesundheitsfonds, der Bund oder eine Krankenfürsorgeanstalt für die Kosten
  überwiegend auf? -/
  traegerKommtUeberwiegendAuf : Bool
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1 Z 1:** Ruhen ab dem Tag, der auf die Aufnahme folgt. Der Entlassungstag ist nicht geregelt (offen); danach ruht der Anspruch nicht mehr. Ohne
überwiegende Kostentragung durch einen der genannten Träger ruht er nicht („nein“).
@key p12/abs1/z1 -/
def ruhtStationaer (a : Aufenthalt) (tag : Tag) : Wertung :=
  if a.traegerKommtUeberwiegendAuf = false then .nein
  else if tag ≤ a.aufnahme then .nein
  else
    match a.entlassung with
    | none => .ja
    | some e => if tag < e then .ja else if tag = e then .offen else .nein

/-- Die Ruhensgründe der Z 2 bis 4 als Tatsachen. -/
structure Ruhensgruende where
  /-- Z 2: Dauer der Rentenumwandlung (§ 56 KOVG 1957, § 61 HVG, § 2 OFG) oder Unterbringung nach § 2 Abs 2 lit c Impfschadengesetz. -/
  rentenumwandlung : Bool
  /-- Z 3: Verbüßung einer Freiheitsstrafe. -/
  freiheitsstrafe : Bool
  /-- Z 3 Ausnahme: Die Freiheitsstrafe wird im elektronisch überwachten Hausarrest vollzogen. -/
  elektronischUeberwachterHausarrest : Bool
  /-- Z 4: Unterbringung auf Kosten des Bundes nach §§ 21 bis 23 StGB. -/
  untergebrachtNachStgb : Bool
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1:** Der Anspruch ruht in den Fällen der Z 1 bis 4. Kleene-„oder“: ein feststehender Grund genügt, sonst bleibt das Ergebnis offen,
solange der Entlassungstag offen ist.
@key p12/abs1/satz1
@key p12/abs1/z2
@key p12/abs1/z3
@key p12/abs1/z4 -/
def ruht (a : Aufenthalt) (g : Ruhensgruende) (tag : Tag) : Wertung :=
  Wertung.oder (ruhtStationaer a tag)
    (Wertung.ofBool (g.rentenumwandlung || (g.freiheitsstrafe && !g.elektronischUeberwachterHausarrest) || g.untergebrachtNachStgb))

/-- **§ 12 Abs 3 Z 1 Satz 1 und Schlussteil:** Auf Antrag wird das Pflegegeld bei stationärem Aufenthalt höchstens drei Monate in dem Umfang weitergeleistet,
in dem pflegebedingte Aufwendungen nachgewiesen werden (nie mehr als das Pflegegeld); darüber hinaus nur, wenn damit eine besondere Härte vermieden wird
(Wertung). Ohne Antrag keine Weiterleistung.
@key p12/abs3/satz1
@key p12/abs3/z1/satz1
@key p12/abs3/z1/s1 -/
def weiterleistungStationaer (antrag : Bool) (monateAufenthalt : Nat) (besondereHaerte : Wertung) : Wertung :=
  if antrag = false then .nein
  else if monateAufenthalt ≤ 3 then .ja
  else besondereHaerte

/-- Der weiterzuleistende Betrag in Cent: nachgewiesene pflegebedingte Aufwendungen, höchstens das Pflegegeld. -/
def weiterleistungsbetrag (pflegegeld nachgewiesen : Nat) : Nat := min pflegegeld nachgewiesen

/-- **§ 12 Abs 3 Z 2:** Auf Antrag wird das Pflegegeld für die Dauer des stationären Aufenthalts im Umfang der Beitragshöhe für die Weiter- oder Selbstversicherung der Pflegeperson weitergeleistet
(Cent; Lesart: höchstens das Pflegegeld; die Beitragshöhe richtet sich nach ASVG, GSVG, FSVG und BSVG und ist Eingabe).
@key p12/abs3/z2 -/
def weiterleistungBeitraege (antrag : Bool) (pflegegeld beitragshoehe : Nat) : Nat :=
  if antrag then weiterleistungsbetrag pflegegeld beitragshoehe else 0

/-- **§ 12 Abs 3 Z 3:** Während des stationären Aufenthalts wird das Pflegegeld weitergeleistet, wenn und solange auch die Pflegeperson als Begleitperson
aufgenommen wurde und der Aufenthalt ohne sie nicht möglich oder bei Kindern, unmündigen Minderjährigen oder geistig Behinderten in deren Interesse
erforderlich ist (Wertung), auf Antrag.
@key p12/abs3/z3 -/
def weiterleistungBegleitperson (antrag begleitpersonAufgenommen : Bool) (erforderlich : Wertung) : Wertung :=
  if antrag = false || begleitpersonAufgenommen = false then .nein else erforderlich

/-- **§ 12 Abs 4 Satz 2 und § 13 Abs 1 Satz 4:** Das Taschengeld beträgt 10 vH des Pflegegeldes der Stufe 3 (Cent; die Beträge sind auf volle 10 Cent
gerundet, die Division geht auf).
@key p12/abs4/satz2 -/
def taschengeld (b : Betraege) : Nat := b.s3 / 10

/-- Das Taschengeld für die Zeit des Ruhens nach Abs 1 Z 2 (nur dort, Abs 4 Satz 2). -/
def taschengeldBeiRentenumwandlung (b : Betraege) (ruhtNachZ2 : Bool) : Nat := if ruhtNachZ2 then taschengeld b else 0

/-- **§ 12 Abs 4 Satz 1:** Wird das Pflegegeld aliquotiert, ist der Monat mit 30 Tagen anzunehmen (Cent, abgerundet).
@key p12/abs4/satz1 -/
def aliquot (monatsbetrag tage : Nat) : Nat := monatsbetrag * tage / 30

/-- **§ 12 Abs 5:** Ein Bescheid über das Ruhen oder die Anrechnung ist nur zu erlassen, wenn der Pflegegeldbezieher innerhalb von drei Monaten nach dem
Wegfall des Ruhensgrundes den Antrag stellt; die Frist endet am gleichen Tag des dritten Folgemonats (§ 32 Abs 2 AVG) und verschiebt sich bei freiem Tag
(§ 33 Abs 2 AVG) nur im AVG-Zweig; im ASVG-Zweig offen (`none`).
@key p12/abs5 -/
def bescheidAntragEnde (v : Verfahren) (k : Kalender) (wegfall : Datum) : Option Tag := nachVerfahren v (fristEndeMonate k wegfall 3)

/-- **§ 12 Abs 6:** Pflegegelder, die nicht mehr auszuzahlen waren, werden auf das Taschengeld oder künftiges Pflegegeld angerechnet; der nicht anrechenbare
Rest wird zurückgefordert (Cent).
@key p12/abs6/satz1
@key p12/abs6/satz2 -/
def rueckforderungRest (angewiesen anrechenbar : Nat) : Nat := angewiesen - anrechenbar

/-! ## Anspruchsübergang (§ 13) -/

/-- Die Tatsachen zum Anspruchsübergang. -/
structure Heimpflege where
  /-- Stationäre Pflege in einer Einrichtung der Z 1 bis 5 (Heim, Sonderkrankenanstalt für Psychiatrie, Familienverband, Pflegestelle, Krankenanstalt ohne
  ärztliche Notwendigkeit)? -/
  stationaer : Bool
  /-- Auf Kosten oder unter Kostenbeteiligung eines Landes, einer Gemeinde oder eines Sozialhilfeträgers? -/
  kostenbeteiligung : Bool
  /-- Es ist die Krankenanstalt nach Z 5 (Asylierung). -/
  asylierung : Bool
  deriving DecidableEq, Repr

/-- **§ 13 Abs 1 Satz 1:** Der Anspruch geht über, wenn die Person stationär gepflegt wird und ein Land, eine Gemeinde oder ein Sozialhilfeträger die Kosten
trägt oder sich beteiligt.
@key p13/abs1/satz1
@key p13/abs1/z1-5 -/
def uebergangVoraussetzung (h : Heimpflege) : Bool := h.stationaer && h.kostenbeteiligung

/-- **§ 13 Abs 1 Satz 1, 4, 5 und Abs 3:** Der übergehende Anspruch beträgt höchstens die Verpflegskosten, soweit sie nicht durch andere Ersatzansprüche
gedeckt sind (Abs 3), höchstens 80 vH des Pflegegeldes (Annahme), und wird gekürzt, wenn Taschengeld und übergehender Anspruch zusammen das gebührende
Pflegegeld übersteigen. Ohne Voraussetzung geht nichts über.
@key p13/abs1/s1/satz1
@key p13/abs1/s1/satz5
@key p13/abs3 -/
def uebergangsbetrag (h : Heimpflege) (b : Betraege) (stufe : Stufe) (verpflegskostenUngedeckt : Nat) : Nat :=
  if uebergangVoraussetzung h = false then 0
  else min (min verpflegskostenUngedeckt (betrag b stufe * 80 / 100)) (betrag b stufe - taschengeld b)

/-- **§ 13 Abs 1 Satz 3:** Bei Asylierung (Z 5) geht der Anspruch höchstens für drei Monate über.
@key p13/abs1/s1/satz3 -/
def uebergangsMonate (h : Heimpflege) (monate : Nat) : Nat := if h.asylierung then min monate 3 else monate

/-- **§ 13 Abs 1 Satz 4:** Für die Dauer des Anspruchsübergangs gebührt Taschengeld; im Übrigen ruht der Anspruch. Der ruhende Rest in Cent.
@key p13/abs1/s1/satz4 -/
def ruhenderRest (h : Heimpflege) (b : Betraege) (stufe : Stufe) (verpflegskostenUngedeckt : Nat) : Nat :=
  betrag b stufe - taschengeld b - uebergangsbetrag h b stufe verpflegskostenUngedeckt

/-- **§ 13 Abs 2:** Der Anspruchsübergang tritt mit dem auf das Einlangen der Verständigung folgenden Monat ein (Monatszähler).
@key p13/abs2 -/
def uebergangBeginnMonat (einlangenMonat : Nat) : Nat := einlangenMonat + 1

/-- **§ 13 Abs 4:** Pflegegelder, die nach Abs 1 und 2 nicht mehr auszuzahlen waren, werden auf das Taschengeld oder künftiges Pflegegeld angerechnet; der Rest
wird (wie nach § 12 Abs 6) zurückgefordert.
@key p13/abs4 -/
def rueckforderungRestUebergang (angewiesen anrechenbar : Nat) : Nat := rueckforderungRest angewiesen anrechenbar

/-! ## Sätze -/

/-- Anrechnung: nur tatsächlich bezogene pflegebedingte Leistungen mindern; die erhöhte Familienbeihilfe und nicht bezogene Ansprüche nicht;
das Pflegegeld sinkt nie unter null. -/
theorem pflegegeldNachAnrechnung_beispiele :
    pflegegeldNachAnrechnung 59260 [{ art := .pflegebedingt, betrag := 10000, tatsaechlichBezogen := true }] = 49260 ∧
    pflegegeldNachAnrechnung 59260 [{ art := .erhoehteFamilienbeihilfe, betrag := 10000, tatsaechlichBezogen := true }] = 59260 ∧
    pflegegeldNachAnrechnung 59260 [{ art := .pflegebedingt, betrag := 10000, tatsaechlichBezogen := false }] = 59260 ∧
    pflegegeldNachAnrechnung 59260 [{ art := .sonstige, betrag := 10000, tatsaechlichBezogen := true }] = 59260 ∧
    pflegegeldNachAnrechnung 59260 [{ art := .pflegebedingt, betrag := 70000, tatsaechlichBezogen := true }] = 0 ∧
    pflegegeldNachAnrechnung 59260 [{ art := .pflegebedingt, betrag := 10000, tatsaechlichBezogen := true },
      { art := .pflegebedingt, betrag := 5000, tatsaechlichBezogen := true }] = 44260 := by
  decide

/-- Ein Vorschuss braucht den Antrag; dann entscheidet die Leistungspflicht dem Grunde nach. -/
theorem vorschussZulaessig_beispiele :
    vorschussZulaessig false .ja = .nein ∧ vorschussZulaessig true .ja = .ja ∧ vorschussZulaessig true .nein = .nein ∧
    vorschussZulaessig true .offen = .offen := by
  decide

/-- Vorschuss und Rest: Ist der Vorschuss höchstens so hoch wie das gebührende Pflegegeld, bleibt der Rest auszuzahlen und nichts ist zu Unrecht
empfangen; sonst ist der Rest null und der Überschuss zu Unrecht empfangen. -/
theorem vorschuss_rest_und_ueberzahlung (g v : Nat) :
    (v ≤ g → restNachVorschuss g v + v = g ∧ zuUnrechtVorschuss g v = 0) ∧
    (g < v → restNachVorschuss g v = 0 ∧ zuUnrechtVorschuss g v + g = v) := by
  unfold restNachVorschuss zuUnrechtVorschuss
  constructor <;> intro h <;> omega

/-- Ersatzpflicht: nichts zu Unrecht empfangen, keine Pflicht; ein feststehender Grund schlägt die offene Wertung; sonst entscheidet das Erkennenmüssen. -/
theorem ersatzpflicht_beispiele :
    ersatzpflicht { zuUnrechtEmpfangen := false, unwahreAngabenOderVerschweigen := true, anzeigepflichtVerletzt := true, erkennenMuessen := .ja } = .nein ∧
    ersatzpflicht { zuUnrechtEmpfangen := true, unwahreAngabenOderVerschweigen := true, anzeigepflichtVerletzt := false } = .ja ∧
    ersatzpflicht { zuUnrechtEmpfangen := true, unwahreAngabenOderVerschweigen := false, anzeigepflichtVerletzt := true } = .ja ∧
    ersatzpflicht { zuUnrechtEmpfangen := true, unwahreAngabenOderVerschweigen := false, anzeigepflichtVerletzt := false } = .offen ∧
    ersatzpflicht { zuUnrechtEmpfangen := true, unwahreAngabenOderVerschweigen := false, anzeigepflichtVerletzt := false, erkennenMuessen := .ja } = .ja ∧
    ersatzpflicht { zuUnrechtEmpfangen := true, unwahreAngabenOderVerschweigen := false, anzeigepflichtVerletzt := false, erkennenMuessen := .nein } = .nein := by
  decide

/-- Drei Jahre rückwirkend, beidseitig: Kenntnis im Dezember 2026; der Dezember 2023 (36 Monate vorher) ist noch ersatzfähig, der November 2023
nicht mehr, außer die Leistung wurde durch eine Handlung nach § 69 Abs 1 Z 1 AVG herbeigeführt. Leistungen im Monat der Kenntnis und danach bleiben ersatzfähig. -/
theorem ersatzfaehigerMonat_grenze :
    ersatzfaehigerMonat ⟨2026, 12, 15⟩ false (monatNr ⟨2023, 12, 1⟩) = true ∧
    ersatzfaehigerMonat ⟨2026, 12, 15⟩ false (monatNr ⟨2023, 11, 30⟩) = false ∧
    ersatzfaehigerMonat ⟨2026, 12, 15⟩ true (monatNr ⟨2023, 11, 30⟩) = true ∧
    ersatzfaehigerMonat ⟨2026, 12, 15⟩ false (monatNr ⟨2026, 12, 1⟩) = true ∧
    ersatzfaehigerMonat ⟨2026, 1, 1⟩ false (monatNr ⟨2023, 1, 1⟩) = true ∧
    ersatzfaehigerMonat ⟨2026, 1, 1⟩ false (monatNr ⟨2022, 12, 1⟩) = false := by
  decide

/-- Aufrechnung mit der Grundleistung höchstens bis zur Hälfte (abgerundet): 1000 Euro Grundleistung ergeben 500, 1001 Cent ergeben 500. -/
theorem maxAufrechnungGrundleistung_beispiele :
    maxAufrechnungGrundleistung 100000 = 50000 ∧ maxAufrechnungGrundleistung 1001 = 500 ∧ maxAufrechnungGrundleistung 0 = 0 := by
  decide

/-- Aufrechnung mit der Grundleistung: Reicht das Pflegegeld, gibt es sie nicht; sonst entscheiden die wirtschaftlichen Verhältnisse. -/
theorem aufrechnungGrundleistung_beispiele :
    aufrechnungGrundleistungInBetracht true .ja = .nein ∧ aufrechnungGrundleistungInBetracht false .ja = .ja ∧
    aufrechnungGrundleistungInBetracht false .nein = .nein ∧ aufrechnungGrundleistungInBetracht false .offen = .offen := by
  decide

/-- Rückforderung mit Beträgen (Cent): Ersatz 10 000, Pflegegeld 4 000, Rest 6 000. Reicht die halbe Grundleistung (Grundleistung 20 000, Hälfte 10 000), entscheiden die wirtschaftlichen
Verhältnisse zwischen Aufrechnung und Rückforderung; reicht sie nicht (Grundleistung 8 000, Hälfte 4 000), bleibt jedenfalls ein Rest zurückzufordern. Reicht das Pflegegeld, gibt es keine
Rückforderung. Ohne Ersatzpflicht gibt es keine, bei offener Ersatzpflicht bleibt das Ergebnis offen. -/
theorem rueckforderung_beispiele :
    rueckforderung .ja 10000 4000 20000 .ja = .nein ∧ rueckforderung .ja 10000 4000 20000 .nein = .ja ∧
    rueckforderung .ja 10000 4000 20000 .offen = .offen ∧
    rueckforderung .ja 10000 4000 8000 .ja = .ja ∧ rueckforderung .ja 10000 4000 8000 .nein = .ja ∧
    rueckforderung .ja 10000 4000 12000 .ja = .nein ∧ rueckforderung .ja 10000 4000 11999 .ja = .ja ∧
    rueckforderung .ja 4000 4000 20000 .nein = .nein ∧ rueckforderung .ja 3000 4000 0 .nein = .nein ∧
    rueckforderung .nein 10000 4000 8000 .nein = .nein ∧ rueckforderung .offen 10000 4000 8000 .nein = .offen := by
  decide

/-- Der Rückforderungsbetrag: Ersatz 10 000, Pflegegeld 4 000, Grundleistung 8 000: mit Aufrechnung der halben Grundleistung bleiben 2 000, ohne 6 000; nie unter null. -/
theorem rueckforderungsbetrag_beispiele :
    rueckforderungsbetrag 10000 4000 8000 true = 2000 ∧ rueckforderungsbetrag 10000 4000 8000 false = 6000 ∧
    rueckforderungsbetrag 10000 4000 20000 true = 0 ∧ rueckforderungsbetrag 3000 4000 0 false = 0 := by
  decide

/-- Raten sind zu bewilligen, wenn die sofortige Hereinbringung nicht möglich oder unbillig ist; offen bleibt offen. -/
theorem ratenZuBewilligen_beispiele :
    ratenZuBewilligen .ja = .nein ∧ ratenZuBewilligen .nein = .ja ∧ ratenZuBewilligen .offen = .offen := by
  decide

/-- Nur Zeiträume nach dem Tod sind zu ersetzen: Beginn am Tag nach dem Todestag ja, am Todestag oder davor nein. Guter Glaube spielt keine Rolle (kein Parameter). -/
theorem ersatzpflichtNachTod_beispiele :
    ersatzpflichtNachTod ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = true ∧ ersatzpflichtNachTod ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = false ∧
    ersatzpflichtNachTod ⟨2026, 3, 10⟩ ⟨2026, 2, 28⟩ = false ∧ ersatzpflichtNachTod ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = true := by
  decide

/-- Weiterleistung nach Z 2: auf Antrag im Umfang der Beitragshöhe, höchstens das Pflegegeld; ohne Antrag nichts. -/
theorem weiterleistungBeitraege_beispiele :
    weiterleistungBeitraege true 59260 20000 = 20000 ∧ weiterleistungBeitraege true 59260 70000 = 59260 ∧
    weiterleistungBeitraege false 59260 20000 = 0 ∧ weiterleistungBeitraege true 59260 0 = 0 := by
  decide

/-- Beispielaufenthalt: aufgenommen am Tag 10, entlassen am Tag 20, ein Sozialversicherungsträger zahlt überwiegend. -/
def beispielAufenthalt : Aufenthalt :=
  { aufnahme := 10, entlassung := some 20, traegerKommtUeberwiegendAuf := true }

/-- Keine weiteren Ruhensgründe (Hilfsdefinition für Beispiele). -/
def keineGruende : Ruhensgruende :=
  { rentenumwandlung := false, freiheitsstrafe := false, elektronischUeberwachterHausarrest := false, untergebrachtNachStgb := false }

/-- Stationäres Ruhen, beidseitig: am Aufnahmetag noch nicht, am Tag danach ja, am Entlassungstag offen, danach nicht mehr; ohne überwiegende
Kostentragung nie. -/
theorem ruhtStationaer_grenzen :
    ruhtStationaer beispielAufenthalt 10 = .nein ∧ ruhtStationaer beispielAufenthalt 11 = .ja ∧
    ruhtStationaer beispielAufenthalt 19 = .ja ∧ ruhtStationaer beispielAufenthalt 20 = .offen ∧
    ruhtStationaer beispielAufenthalt 21 = .nein ∧
    ruhtStationaer { beispielAufenthalt with traegerKommtUeberwiegendAuf := false } 15 = .nein ∧
    ruhtStationaer { beispielAufenthalt with entlassung := none } 1000 = .ja := by
  decide

/-- Die übrigen Ruhensgründe: Rentenumwandlung und Unterbringung ruhen; die Freiheitsstrafe ruht, außer im elektronisch überwachten Hausarrest; ein
feststehender Grund schlägt den offenen Entlassungstag. -/
theorem ruht_beispiele :
    ruht beispielAufenthalt keineGruende 15 = .ja ∧
    ruht beispielAufenthalt keineGruende 5 = .nein ∧
    ruht beispielAufenthalt keineGruende 20 = .offen ∧
    ruht beispielAufenthalt { keineGruende with rentenumwandlung := true } 5 = .ja ∧
    ruht beispielAufenthalt { keineGruende with freiheitsstrafe := true } 5 = .ja ∧
    ruht beispielAufenthalt { keineGruende with freiheitsstrafe := true, elektronischUeberwachterHausarrest := true } 5 = .nein ∧
    ruht beispielAufenthalt { keineGruende with untergebrachtNachStgb := true } 5 = .ja ∧
    ruht beispielAufenthalt { keineGruende with untergebrachtNachStgb := true } 20 = .ja ∧
    ruht beispielAufenthalt { keineGruende with elektronischUeberwachterHausarrest := true } 5 = .nein := by
  decide

/-- Weiterleistung bei stationärem Aufenthalt: drei Monate auf Antrag, danach nur bei besonderer Härte; Betrag höchstens das Pflegegeld. -/
theorem weiterleistungStationaer_beispiele :
    weiterleistungStationaer false 1 .ja = .nein ∧ weiterleistungStationaer true 3 .nein = .ja ∧
    weiterleistungStationaer true 4 .nein = .nein ∧ weiterleistungStationaer true 4 .ja = .ja ∧
    weiterleistungStationaer true 4 .offen = .offen ∧
    weiterleistungsbetrag 59260 30000 = 30000 ∧ weiterleistungsbetrag 59260 90000 = 59260 := by
  decide

/-- Begleitperson: ohne Antrag oder ohne aufgenommene Begleitperson keine Weiterleistung; sonst die Wertung. -/
theorem weiterleistungBegleitperson_beispiele :
    weiterleistungBegleitperson false true .ja = .nein ∧ weiterleistungBegleitperson true false .ja = .nein ∧
    weiterleistungBegleitperson true true .ja = .ja ∧ weiterleistungBegleitperson true true .offen = .offen := by
  decide

/-- Das Taschengeld ist 2026 ein Zehntel der Stufe 3: 592,60 Euro ergeben 59,26 Euro; nur beim Ruhen nach Z 2. -/
theorem taschengeld2026 :
    taschengeld betraege2026 = 5926 ∧ taschengeldBeiRentenumwandlung betraege2026 true = 5926 ∧
    taschengeldBeiRentenumwandlung betraege2026 false = 0 := by
  decide

/-- Aliquotierung mit 30 Tagen: 15 Tage von 59260 Cent sind 29630 Cent; der Rest der Division bleibt unter 30 (unter einem Cent). -/
theorem aliquot_rest (m t : Nat) : aliquot m t * 30 ≤ m * t ∧ m * t < aliquot m t * 30 + 30 := by
  unfold aliquot
  constructor <;> omega

/-- Aliquotierung, Beispiele. -/
theorem aliquot_beispiele : aliquot 59260 15 = 29630 ∧ aliquot 59260 30 = 59260 ∧ aliquot 59260 0 = 0 ∧ aliquot 100 1 = 3 := by
  decide

/-- Der Antrag auf Bescheid: Drei Monate nach dem Wegfall am 3. 3. 2026 enden am 3. 6. 2026 (Mittwoch); fällt das Ende auf Christi Himmelfahrt
(14. 5. 2026) bei Wegfall am 14. 2. 2026, verschiebt es sich auf Freitag, den 15. 5. 2026. -/
theorem bescheidAntragEnde_beispiele :
    bescheidAntragEnde .avg kalender2026 ⟨2026, 3, 3⟩ = some (tagNr 2026 6 3) ∧
    bescheidAntragEnde .avg kalender2026 ⟨2026, 2, 14⟩ = some (tagNr 2026 5 15) ∧
    bescheidAntragEnde .asvg kalender2026 ⟨2026, 3, 3⟩ = none := by
  decide +kernel

/-- Die Anzeige binnen vier Wochen: Kenntnis Mittwoch, 2. 12. 2026, Ende Mittwoch, 30. 12. 2026; Kenntnis Samstag, 2. 5. 2026, rechnerisches Ende Samstag,
30. 5. 2026, verschoben auf Montag, 1. 6. 2026. Rechtzeitig am Endtag, nicht am Tag danach. -/
theorem anzeigeEnde_beispiele :
    anzeigeEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30) ∧
    anzeigeEnde .avg kalender2026 (tagNr 2026 5 2) = some (tagNr 2026 6 1) ∧
    anzeigeRechtzeitig .avg kalender2026 (tagNr 2026 5 2) (tagNr 2026 6 1) = some true ∧
    anzeigeRechtzeitig .avg kalender2026 (tagNr 2026 5 2) (tagNr 2026 6 2) = some false ∧
    anzeigeEnde .asvg kalender2026 (tagNr 2026 12 2) = none ∧ anzeigeRechtzeitig .asvg kalender2026 (tagNr 2026 5 2) (tagNr 2026 6 1) = none := by
  decide +kernel

/-- Anspruchsübergang: Ohne stationäre Pflege oder ohne Kostenbeteiligung geht nichts über. -/
theorem uebergangVoraussetzung_beispiele :
    uebergangVoraussetzung { stationaer := true, kostenbeteiligung := true, asylierung := false } = true ∧
    uebergangVoraussetzung { stationaer := false, kostenbeteiligung := true, asylierung := false } = false ∧
    uebergangVoraussetzung { stationaer := true, kostenbeteiligung := false, asylierung := false } = false := by
  decide

/-- Beispiel für den Anspruchsübergang. -/
def beispielHeim : Heimpflege := { stationaer := true, kostenbeteiligung := true, asylierung := false }

/-- Stufe 1 (206,20 Euro): 80 vH sind 164,96 Euro, mit Taschengeld 59,26 Euro zusammen 224,22 Euro, mehr als das Pflegegeld; der übergehende Anspruch wird auf
146,94 Euro gekürzt (Pflegegeld minus Taschengeld), auch bei Verpflegskosten von 1000 Euro. Nichts bleibt ruhend übrig. -/
theorem uebergangsbetrag_kuerzung_stufe1 :
    uebergangsbetrag beispielHeim betraege2026 .s1 100000 = 14694 ∧ ruhenderRest beispielHeim betraege2026 .s1 100000 = 0 ∧
    uebergangsbetrag beispielHeim betraege2026 .s1 5000 = 5000 ∧ ruhenderRest beispielHeim betraege2026 .s1 5000 = 9694 := by
  decide

/-- Stufe 4 (888,50 Euro): 80 vH sind 710,80 Euro, mit Taschengeld 770,06 Euro; keine Kürzung. Bei geringeren Verpflegskosten geht nur dieser Betrag über;
bei Verpflegskosten null (ganz durch andere Ersatzansprüche gedeckt) nichts. -/
theorem uebergangsbetrag_stufe4 :
    uebergangsbetrag beispielHeim betraege2026 .s4 1000000 = 71080 ∧
    uebergangsbetrag beispielHeim betraege2026 .s4 50000 = 50000 ∧
    uebergangsbetrag beispielHeim betraege2026 .s4 0 = 0 ∧
    ruhenderRest beispielHeim betraege2026 .s4 1000000 = 88850 - 5926 - 71080 ∧
    uebergangsbetrag { beispielHeim with kostenbeteiligung := false } betraege2026 .s4 1000000 = 0 := by
  decide

/-- Hilfssatz: Der übergehende Anspruch ist nie höher als das Pflegegeld abzüglich Taschengeld. -/
theorem uebergangsbetrag_le (h : Heimpflege) (b : Betraege) (s : Stufe) (v : Nat) :
    uebergangsbetrag h b s v ≤ betrag b s - taschengeld b := by
  unfold uebergangsbetrag
  split <;> omega

/-- Anspruchsübergang 2026: In jeder Stufe mit Anspruch ergeben Taschengeld, übergehender Anspruch und ruhender Rest zusammen genau das Pflegegeld. -/
theorem uebergang_alle_stufen_2026 (verpflegskosten : Nat) :
    ∀ s : Stufe, s ≠ .keine → taschengeld betraege2026 + uebergangsbetrag beispielHeim betraege2026 s verpflegskosten +
        ruhenderRest beispielHeim betraege2026 s verpflegskosten = betrag betraege2026 s := by
  intro s hs
  have hle := uebergangsbetrag_le beispielHeim betraege2026 s verpflegskosten
  unfold ruhenderRest
  cases s <;> first | exact absurd rfl hs | (simp [taschengeld, betraege2026, betrag] at hle ⊢ <;> omega)

/-- Bei Asylierung (Z 5) geht der Anspruch höchstens drei Monate über, sonst unbegrenzt (nach dem Wortlaut). -/
theorem uebergangsMonate_beispiele :
    uebergangsMonate { beispielHeim with asylierung := true } 5 = 3 ∧ uebergangsMonate { beispielHeim with asylierung := true } 2 = 2 ∧
    uebergangsMonate beispielHeim 5 = 5 := by
  decide

/-- Der Anspruchsübergang beginnt im Monat nach dem Einlangen der Verständigung. -/
theorem uebergangBeginnMonat_beispiel :
    uebergangBeginnMonat (monatNr ⟨2026, 3, 31⟩) = monatNr ⟨2026, 4, 1⟩ ∧
    uebergangBeginnMonat (monatNr ⟨2026, 12, 31⟩) = monatNr ⟨2027, 1, 1⟩ := by
  decide

/-- Die Rückforderung nach § 12 Abs 6 und § 13 Abs 4: angewiesen minus anrechenbar, nie negativ. -/
theorem rueckforderungRest_beispiele :
    rueckforderungRest 10000 4000 = 6000 ∧ rueckforderungRest 4000 10000 = 0 ∧
    rueckforderungRestUebergang 10000 4000 = 6000 := by
  decide

end AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung
