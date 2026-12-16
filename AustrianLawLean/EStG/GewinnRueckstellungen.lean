import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewinn rechnungslegungspflichtiger Gewerbetreibender und Rückstellungen (§§ 5, 9, 14 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 5 (`NOR40254890`), § 9 (`NOR40230858`), § 14 (`NOR40205179`).

Das Modul rechnet die Maßgeblichkeit der Rechnungslegung (§ 5), die Rückstellungen und die Abzinsung (§ 9) und die Rückstellung für Abfertigungen, Pensionen und Jubiläumsgelder (§ 14) samt Deckungserfordernis und Gewinnerhöhung.

Zitate:
* **§ 5 EStG 1988:**
  * § 5 Abs 1 Satz 1: „Für die Gewinnermittlung jener Steuerpflichtigen, die nach § 189 UGB oder anderen bundesgesetzlichen Vorschriften der Pflicht zur Rechnungslegung unterliegen und die Einkünfte aus Gewerbebetrieb (§ 23) beziehen, sind die unternehmensrechtlichen Grundsätze ordnungsmäßiger Buchführung maßgebend, außer zwingende steuerrechtliche Vorschriften treffen abweichende Regelungen.“
  * § 5 Abs 1 Satz 2: „Die Widmung von Wirtschaftsgütern als gewillkürtes Betriebsvermögen ist zulässig.“
  * § 5 Abs 1 Satz 3: „Beteiligt sich ein Gesellschafter als Mitunternehmer am Betrieb eines nach § 189 UGB rechnungslegungspflichtigen Gewerbetreibenden, gilt auch diese Gesellschaft als rechnungslegungspflichtiger Gewerbetreibender.“
  * § 5 Abs 2 Satz 1: „Als rechnungslegungspflichtiger Gewerbetreibender im Sinne des Abs. 1 gilt auf Antrag ein Steuerpflichtiger, der Einkünfte aus Gewerbebetrieb (§ 23) bezieht und nicht mehr der Pflicht zur Gewinnermittlung nach Abs. 1 unterliegt.“
  * § 5 Abs 2 Satz 2: „Der Antrag ist für das Jahr zu stellen, in dem das Wirtschaftsjahr endet, für das erstmalig keine Pflicht zur Gewinnermittlung nach Abs. 1 besteht.“
  * § 5 Abs 2 Satz 3: „Der Antrag bindet den Steuerpflichtigen so lange, als er nicht für das jeweils zu veranlagende Wirtschaftsjahr mit Wirkung für dieses und die folgenden Wirtschaftsjahre widerrufen wird.“
* **§ 9 EStG 1988:**
  * § 9 Abs 1 Satz 1: „Rückstellungen können nur gebildet werden für“
  * § 9 Abs 1 Z 1: „Anwartschaften auf Abfertigungen,“
  * § 9 Abs 1 Z 2: „laufende Pensionen und Anwartschaften auf Pensionen,“
  * § 9 Abs 1 Z 3: „sonstige ungewisse Verbindlichkeiten, wenn die Rückstellungen nicht Abfertigungen, Pensionen oder Jubiläumsgelder betreffen.“
  * § 9 Abs 1 Z 4: „drohende Verluste aus schwebenden Geschäften.“
  * § 9 Abs 2: „Rückstellungen im Sinne des Abs. 1 Z 1 und 2 sowie Rückstellungen für Jubiläumsgelder sind nach § 14 zu bilden.“
  * § 9 Abs 3 Satz 1: „Die Bildung von Rückstellungen ist nur dann zulässig, wenn konkrete Umstände nachgewiesen werden können, nach denen im jeweiligen Einzelfall mit dem Vorliegen oder dem Entstehen einer Verbindlichkeit (eines Verlustes) ernsthaft zu rechnen ist.“
  * § 9 Abs 3 Satz 2: „Rückstellungen im Sinne des Abs. 1 Z 3 dürfen jedoch unter den Voraussetzungen des § 201 Abs. 2 Z 7 des Unternehmensgesetzbuches in der Fassung BGBl. I Nr. 22/2015 pauschal gebildet werden.“
  * § 9 Abs 4: „Rückstellungen für die Verpflichtung zu einer Zuwendung anläßlich eines Firmenjubiläums dürfen nicht gebildet werden.“
  * § 9 Abs 5 Satz 1: „Rückstellungen im Sinne des Abs. 1 Z 3 und 4 sind mit dem Teilwert anzusetzen.“
  * § 9 Abs 5 Satz 2: „Der Teilwert ist mit einem Zinssatz von 3,5% abzuzinsen, sofern die Laufzeit der Rückstellung am Bilanzstichtag mehr als zwölf Monate beträgt.“
* **§ 14 EStG 1988:**
  * § 14 Abs 1 Satz 1: „Für Wirtschaftsjahre, die nach dem 31. Dezember 2001 enden, kann eine Abfertigungsrückstellung im Ausmaß bis zu 47,5%, für die folgenden Wirtschaftsjahre eine solche bis zu 45% der am Bilanzstichtag bestehenden fiktiven Abfertigungsansprüche gebildet werden.“
  * § 14 Abs 1 Satz 2: „Fiktive Abfertigungsansprüche sind jene, die bei Auflösung des Dienst- bzw. Anstellungsverhältnisses bezahlt werden müßten“
  * § 14 Abs 1 Z 1 Satz 1: „an Arbeitnehmer als Abfertigung auf Grund“
  * § 14 Abs 1 Z 1 Strich 1: „gesetzlicher Anordnung oder“
  * § 14 Abs 1 Z 1 Strich 2: „eines Kollektivvertrages,“
  * § 14 Abs 1 Z 1 Schlussteil: „wobei in beiden Fällen Beschäftigungszeiten (Vordienstzeiten) angerechnet werden können,“
  * § 14 Abs 1 Z 2: „an andere Personen auf Grund gesetzlicher Anordnung,“
  * § 14 Abs 1 Z 3: „an Arbeitnehmer oder andere Personen auf Grund schriftlicher und rechtsverbindlicher Zusagen, wenn der Gesamtbetrag der zugesagten Abfertigung einer gesetzlichen oder dem Dienst- bzw. Anstellungsverhältnis entsprechenden kollektivvertraglichen Abfertigung nachgebildet ist, wobei in beiden Fällen Beschäftigungszeiten (Vordienstzeiten) angerechnet werden können.“
  * § 14 Abs 1 Schlussteil: „Die Abfertigungsrückstellung kann insoweit bis zu 60% der am Bilanzstichtag bestehenden fiktiven Abfertigungsansprüche gebildet werden, als die Arbeitnehmer oder anderen Personen, an die die Abfertigungen bei Auflösung des Dienstverhältnisses bezahlt werden müßten, am Bilanzstichtag das 50. Lebensjahr vollendet haben.“
  * § 14 Abs 2: „Die Rückstellung ist in der Bilanz gesondert auszuweisen.“
  * § 14 Abs 3 Satz 1: „Bei erstmaliger Bildung der Rückstellung hat der Steuerpflichtige das prozentuelle Ausmaß der Rückstellung festzulegen.“
  * § 14 Abs 3 Satz 2: „Dieses Ausmaß ist gleichmäßig auf fünf aufeinanderfolgende Wirtschaftsjahre verteilt zu erreichen.“
  * § 14 Abs 3 Satz 3: „Eine Änderung des Ausmaßes ist unzulässig.“
  * § 14 Abs 4: „Gehen im Falle des Unternehmerwechsels Abfertigungsverpflichtungen auf den Rechtsnachfolger über, so ist die Rückstellung beim Rechtsvorgänger insoweit nicht gewinnerhöhend aufzulösen, sondern vom Rechtsnachfolger weiterzuführen.“
  * § 14 Abs 5 Satz 1: „Steuerpflichtige, die ihren Gewinn gemäß § 4 Abs. 3 ermitteln, können für die am Schluss des Wirtschaftsjahres bestehenden fiktiven Abfertigungsansprüche einen Betrag steuerfrei belassen.“
  * § 14 Abs 5 Satz 2: „Die Bestimmungen der Abs. 1, 3 und 4 sind anzuwenden.“
  * § 14 Abs 5 Satz 3: „Die Begünstigung darf nur in Anspruch genommen werden, wenn die steuerfrei belassenen Beträge in einer laufend geführten Aufzeichnung ausgewiesen sind.“
  * § 14 Abs 5 Satz 4: „Aus dieser Aufzeichnung muss die Berechnung der steuerfrei belassenen Beträge klar ersichtlich sein.“
  * § 14 Abs 6 Satz 1: „Steuerpflichtige, die ihren Gewinn gemäß § 4 Abs. 1 oder § 5 ermitteln, können Pensionsrückstellungen bilden für:“
  * § 14 Abs 6 Strich 1: „Direkte Leistungszusagen in Rentenform im Sinne des Betriebspensionsgesetzes.“
  * § 14 Abs 6 Strich 2: „Schriftliche und rechtsverbindliche Pensionszusagen in Rentenform, die keine über § 8 und § 9 des Betriebspensionsgesetzes hinausgehende Widerrufs-, Aussetzungs- und Einschränkungsklauseln enthalten.“
  * § 14 Abs 6 Schlussteil: „Für die Bildung gilt folgendes:“
  * § 14 Abs 6 Z 1: „Die Pensionsrückstellung ist nach den anerkannten Regeln der Versicherungsmathematik zu bilden.“
  * § 14 Abs 6 Z 2 Satz 1: „Die Pensionsrückstellung ist erstmals im Wirtschaftsjahr der Pensionszusage zu bilden, wobei Veränderungen der Pensionszusage wie neue Zusagen zu behandeln sind.“
  * § 14 Abs 6 Z 2 Satz 2: „Als neue Zusagen gelten auch Änderungen der Pensionsbemessungsgrundlage und Indexanpassungen von Pensionszusagen.“
  * § 14 Abs 6 Z 3: „Der Rückstellung ist im jeweiligen Wirtschaftsjahr soviel zuzuführen, als bei Verteilung des Gesamtaufwandes auf die Zeit zwischen Pensionszusage und dem vorgesehenen Zeitpunkt der Beendigung der aktiven Arbeits- oder Werkleistung auf das einzelne Wirtschaftsjahr entfällt.“
  * § 14 Abs 6 Z 4: „Soweit durch ordnungsmäßige Zuweisungen an die Pensionsrückstellung das zulässige Ausmaß der Rückstellung nicht erreicht wird, ist in dem Wirtschaftsjahr, in dem der Pensionsfall eintritt, eine erhöhte Zuweisung vorzunehmen.“
  * § 14 Abs 6 Z 5 Satz 1: „Die zugesagte Pension darf 80% des letzten laufenden Aktivbezugs nicht übersteigen.“
  * § 14 Abs 6 Z 5 Satz 2: „Auf diese Obergrenze sind zugesagte Leistungen aus Pensionskassen anzurechnen, soweit die Leistungen nicht vom Leistungsberechtigten getragen werden.“
  * § 14 Abs 6 Z 6: „Der Bildung der Pensionsrückstellung ist ein Rechnungszinsfuß von 6 % zugrunde zu legen.“
  * § 14 Abs 7 Satz 1: „Für die Pensionsrückstellung besteht folgendes Deckungserfordernis:“
  * § 14 Abs 7 Z 1 Satz 1: „Am Schluss jedes Wirtschaftsjahres müssen Wertpapiere (Z 4) im Nennbetrag von mindestens 50% des am Schluss des vorangegangenen Wirtschaftsjahres in der Bilanz ausgewiesenen Rückstellungsbetrages im Betriebsvermögen vorhanden sein.“
  * § 14 Abs 7 Z 1 Satz 2: „Auf das Deckungserfordernis können Ansprüche aus Rückdeckungsversicherungen, die in der gesonderten Abteilung des Deckungsstocks für die Lebensversicherung im Sinne des § 300 Abs. 1 Z 1 oder für die kapitalanlageorientierte Lebensversicherung im Sinne des § 300 Abs. 1 Z 5 des VAG 2016 geführt werden, in Höhe des versicherungsmathematischen Deckungskapitals angerechnet werden.“
  * § 14 Abs 7 Z 1 Satz 3: „Dies gilt auch für vergleichbare Ansprüche aus Rückdeckungsversicherungen gegenüber Versicherern, die in einem Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes ansässig sind.“
  * § 14 Abs 7 Z 1 Satz 4: „Ist der Rückkaufswert höher als das versicherungsmathematische Deckungskapital, kann der Rückkaufswert angerechnet werden.“
  * § 14 Abs 7 Z 1 Satz 5: „Soweit Wertpapiere oder Ansprüche aus Rückdeckungsversicherungen nicht ausschließlich der Besicherung von Pensionsanwartschaften oder Pensionsansprüchen dienen, erfüllen sie nicht das Deckungserfordernis.“
  * § 14 Abs 7 Z 2 Satz 1: „Beträgt die Wertpapierdeckung nach Z 1 im Wirtschaftsjahr auch nur vorübergehend weniger als 50% der maßgebenden Rückstellung, ist der Gewinn um 30% der Wertpapierunterdeckung zu erhöhen.“
  * § 14 Abs 7 Z 2 Satz 2: „Die Fortführung der Rückstellung wird durch die Gewinnerhöhung nicht berührt.“
  * § 14 Abs 7 Z 3 Satz 1: „Z 2 gilt nicht“
  * § 14 Abs 7 Z 3 Strich 1: „für jenen Teil des Rückstellungsbetrages, der infolge des Absinkens der Pensionsansprüche am Schluss des Wirtschaftsjahres nicht mehr ausgewiesen ist, und“
  * § 14 Abs 7 Z 3 Strich 2: „für die Tilgung von Wertpapieren, wenn die getilgten Wertpapiere innerhalb von zwei Monaten nach Einlösung ersetzt werden.“
  * § 14 Abs 7 Z 4 Satz 1: „Als Wertpapiere gelten:“
  * § 14 Abs 7 Z 4 lit a: „Auf Inhaber lautende und in Euro begebene Schuldverschreibungen inländischer Schuldner, für die die Prospektpflicht gemäß § 2 des Kapitalmarktgesetzes, BGBl. Nr. 625/1991, gilt, oder vergleichbare auf Inhaber lautende und in Euro begebene Schuldverschreibungen von Schuldnern, die in einem anderen Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes ansässig sind, ausgenommen Schuldverschreibungen, deren Ausgabewert niedriger ist als 90% des Nennbetrages.“
  * § 14 Abs 7 Z 4 lit b: „Auf Inhaber lautende und in Euro begebene Schuldverschreibungen inländischer Schuldner, für die die Prospektpflicht nur wegen § 3 des Kapitalmarktgesetzes, BGBl. Nr. 625/1991, nicht gilt, oder vergleichbare auf Inhaber lautende und in Euro begebene Schuldverschreibungen von Schuldnern, die in einem anderen Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes ansässig sind, ausgenommen Schuldverschreibungen, deren Ausgabewert niedriger ist als 90% des Nennbetrages.“
  * § 14 Abs 7 Z 4 lit c: „Auf Inhaber lautende Schuldverschreibungen inländischer Schuldner oder von Schuldnern, die in einem anderen Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes ansässig sind, die vor In-Kraft-Treten des Kapitalmarktgesetzes ausgegeben worden sind, ausgenommen Schuldverschreibungen, bei denen der Nominalwert der Gesamtemission 600 000 S nicht überschritten hat und Schuldverschreibungen, deren Ausgabewert niedriger war als 90% des Nennbetrages.“
  * § 14 Abs 7 Z 4 lit d: „Forderungen aus Schuldscheindarlehen an die Republik Österreich und an jeden anderen Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes.“
  * § 14 Abs 7 Z 4 lit e Satz 1: „Anteilscheine an Investmentfonds im Sinne des § 3 Abs. 2 Z 30 des Investmentfondsgesetzes 2011. Diese Investmentfonds“
  * § 14 Abs 7 Z 4 lit e Strich 1: „dürfen nach den Fondsbestimmungen ausschließlich in Wertpapiere der in lit. a bis d genannten Art veranlagen, wobei Derivate im Sinne des § 73 des Investmentfondsgesetzes 2011 nur zur Absicherung erworben werden dürfen, oder“
  * § 14 Abs 7 Z 4 lit e Strich 2: „müssen über Fondsbestimmungen verfügen, welche § 25 Abs. 1 Z 5 bis 8, § 25 Abs. 2 bis 4 und § 25 Abs. 6 bis 8 des Pensionskassengesetzes in der Fassung BGBl. I Nr. 68/2015 entsprechen.“
  * § 14 Abs 7 Z 4 lit e Schlussteil Satz 1: „Wertpapierleihgeschäfte gemäß § 84 des Investmentfondsgesetzes 2011 sind zulässig.“
  * § 14 Abs 7 Z 4 lit e Schlussteil Satz 2: „An die Stelle des Nennwertes tritt der Erstausgabepreis.“
  * § 14 Abs 7 Z 4 lit f Satz 1: „Anteilscheine an inländischen Immobilienfonds im Sinne des Immobilien-Investmentfondsgesetzes sowie von ausländischen offenen Immobilienfonds im Sinne des § 42 des Immobilien-Investmentfondsgesetzes mit Sitz in einem Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes, welche nach Satzung und tatsächlicher Geschäftsführung eine Veranlagung nach den Vorschriften der §§ 21 bis 33 des Immobilien-Investmentfondsgesetzes vornehmen.“
  * § 14 Abs 7 Z 4 lit f Satz 2: „An die Stelle des Nennwertes tritt der Erstausgabepreis.“
  * § 14 Abs 8: „Abs. 6 und Abs. 7 gilt auch für Rückstellungen, die für Zusagen von Kostenersätzen für Pensionsverpflichtungen eines Dritten gebildet werden.“
  * § 14 Abs 9: „Wird eine Pension zugesagt, für die von einem früheren Arbeitgeber (Vertragspartner) des Leistungsberechtigten Vergütungen gewährt werden, ist bei der Bildung der Pensionsrückstellung von der Höhe dieser Vergütungen, höchstens jedoch von dem nach Abs. 6 ermittelten Ausmaß auszugehen.“
  * § 14 Abs 10: „Abs. 6 Z 5 und 6 gilt insoweit nicht, als dem Arbeitgeber die Aufgaben der gesetzlichen Pensionsversicherung übertragen sind.“
  * § 14 Abs 11: „Abs. 7 sind auf Betriebe gewerblicher Art von Körperschaften öffentlichen Rechts (§ 2 des Körperschaftsteuergesetzes 1988) nicht anzuwenden.“
  * § 14 Abs 12 Satz 1: „Für die Bildung von Rückstellungen für die Verpflichtung zu einer Zuwendung anläßlich eines Dienstjubiläums gilt folgendes: Die Bildung einer Rückstellung ist nur bei kollektivvertraglicher Vereinbarung, bei Betriebsvereinbarung oder bei anderen schriftlichen, rechtsverbindlichen und unwiderruflichen Zusagen zulässig.“
  * § 14 Abs 12 Satz 2: „Die Rückstellung ist unter sinngemäßer Anwendung des Abs. 6 Z 1 bis 3, des Abs. 6 Z 6 sowie der Abs. 8 und 9 zu bilden; eine Bildung nach den Regeln der Finanzmathematik ist zulässig.“
  * § 14 Abs 13 Satz 1: „Werden bei Pensionsrückstellungen oder bei Rückstellungen für die Verpflichtung zu einer Zuwendung anläßlich eines Dienstjubiläums die den anerkannten Regeln der Versicherungsmathematik entsprechenden biometrischen Rechnungsgrundlagen geändert, ist der dadurch bedingte Unterschiedsbetrag beginnend mit dem Wirtschaftsjahr der Änderung gleichmäßig auf drei Jahre zu verteilen.“
  * § 14 Abs 13 Satz 2: „Der Unterschiedsbetrag errechnet sich aus der Differenz zwischen dem nach den bisherigen Rechnungsgrundlagen errechneten Rückstellungsbetrag und dem Rückstellungsbetrag auf der Grundlage der geänderten Rechnungsgrundlagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt. Zu §§ 5, 9, 14: Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen. Die Wortlautfrage zu § 14 Abs 1 steht unter den Befunden.

## Befunde

* **Rückstellungssatz nach Jahr (`abfertigung_beispiele`):** Der Wortlaut „für die folgenden Wirtschaftsjahre“ ist so gelesen, dass 47,5 Prozent nur für 2002 gelten und ab 2003 45 Prozent; für frühere Jahre ist das Ergebnis `none`.
* **Fünftel (`ausmass_beispiel`, `ausmass_monoton`):** Das Ausmaß wächst in fünf Schritten bis zum festgelegten Satz.
* **Deckung (`deckung_grenzfaelle`, `unterdeckung_null_gdw`):** Bei Unterdeckung erhöht sich der Gewinn um 30 Prozent der Unterdeckung.

**Annahmen:** Beträge in Cent, Sätze in Promille; abgerundet, wo das Gesetz schweigt. Abs 7: Die Gewinnerhöhung ist ohne die Ausnahmen des Z 3 und des Abs 11 nur der Regelfall; beide sind Eingaben der Funktion. Die Abzinsung nach § 9 Abs 5 rechnet mit ganzen Jahren und jährlicher Verzinsung. Der Rechnungszinsfuß des Abs 6 Z 6 ist nicht modelliert (versicherungsmathematische Rechnung fehlt). Die 60 Prozent des Abs 1 Schlussteil gelten ohne Jahresbezug auch für Wirtschaftsjahre vor 2002. Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Kein Mutant überlebt. `ausmassAenderungZulaessig` hat keinen gültigen Mutanten (die Definition besteht nur aus einem Gleichheitstest).

## Nicht modelliert

* @nicht-modelliert p5/abs1/satz2: Zulässigkeitsvermerk: Die Widmung als gewillkürtes Betriebsvermögen ist zulässig; eine Erlaubnis ohne Voraussetzung, nichts zu rechnen.
* @nicht-modelliert p9/abs2: Verweis: Rückstellungen für Abfertigungen, Pensionen und Jubiläumsgelder sind nach § 14 zu bilden; die Rechnung steht in den Regeln zu § 14 dieses Moduls.
* @nicht-modelliert p14/abs1/satz2: Begriff der fiktiven Abfertigungsansprüche (Einleitungssatz zu Z 1 bis 3): Der Betrag ist die Eingabe `fiktiveAnspruecheCent`; die Ermittlung nach Gesetz, Kollektivvertrag und Zusage ist arbeitsrechtlich.
* @nicht-modelliert p14/abs1/z1: Fiktive Ansprüche von Arbeitnehmern aus gesetzlicher Anordnung oder Kollektivvertrag mit Anrechnung von Vordienstzeiten: arbeitsrechtliche Berechnung des Abfertigungsanspruchs, nicht Teil dieses Moduls.
* @nicht-modelliert p14/abs1/z2: Fiktive Ansprüche anderer Personen aus gesetzlicher Anordnung: arbeitsrechtliche Berechnung, nicht Teil dieses Moduls.
* @nicht-modelliert p14/abs1/z3: Fiktive Ansprüche aus schriftlichen und rechtsverbindlichen Zusagen, die einer gesetzlichen oder kollektivvertraglichen Abfertigung nachgebildet sind: Vergleich mit arbeitsrechtlichen Ansprüchen, nicht Teil dieses Moduls.
* @nicht-modelliert p14/abs2: Gesonderter Ausweis der Rückstellung in der Bilanz: Ausweisvorschrift ohne Rechenregel.
* @nicht-modelliert p14/abs4: Fortführung der Rückstellung durch den Rechtsnachfolger bei Unternehmerwechsel: Rechtsfolge ohne Zahl; sie hängt am Übergang der Abfertigungsverpflichtungen, der nicht Eingabe ist.
* @nicht-modelliert p14/abs5: Steuerfreier Betrag für Einnahmen-Ausgaben-Rechner (Satz 1) mit sinngemäßer Geltung von Abs 1, 3 und 4 (Satz 2) sowie laufend geführter Aufzeichnung (Satz 3 und 4): Die Rechnung ist die der Abfertigungsrückstellung (`AustrianLawLean.EStG.GewinnRueckstellungen.hoechstbetragCent`); die Aufzeichnungspflicht hat keine Rechenfolge.
* @nicht-modelliert p14/abs6/satz1: Einleitungssatz: Pensionsrückstellungen können für Steuerpflichtige mit Gewinnermittlung nach § 4 Abs 1 oder § 5 gebildet werden.
* @nicht-modelliert p14/abs6/strich1: Gegenstand der Pensionsrückstellung: direkte Leistungszusagen in Rentenform nach dem Betriebspensionsgesetz; Qualifikation einer Zusage ist keine Rechnung.
* @nicht-modelliert p14/abs6/strich2: Gegenstand der Pensionsrückstellung: schriftliche, rechtsverbindliche Pensionszusagen ohne weitergehende Widerrufsklauseln als nach dem Betriebspensionsgesetz; Qualifikation einer Zusage ist keine Rechnung.
* @nicht-modelliert p14/abs6/s1: Einleitungssatz zu den Bildungsregeln Z 1 bis 6.
* @nicht-modelliert p14/abs6/z1: Bildung nach den anerkannten Regeln der Versicherungsmathematik: Verweis auf ein außerhalb des Gesetzes liegendes mathematisches Verfahren, ohne Zahlenangabe.
* @nicht-modelliert p14/abs6/z2: Erstmalige Bildung im Wirtschaftsjahr der Pensionszusage; Veränderungen, Änderungen der Bemessungsgrundlage und Indexanpassungen gelten als neue Zusagen: zeitliche Zuordnung ohne Rechenregel.
* @nicht-modelliert p14/abs6/z3: Jährliche Zuführung als Verteilung des Gesamtaufwandes auf die Zeit zwischen Zusage und Ende der aktiven Tätigkeit: versicherungsmathematisches Verfahren, dessen Eingaben (Gesamtaufwand) nicht im Modell stehen.
* @nicht-modelliert p14/abs6/z4: Erhöhte Zuweisung im Jahr des Pensionsfalls, soweit das zulässige Ausmaß nicht erreicht wird: Differenzbetrag aus dem versicherungsmathematisch ermittelten Ausmaß, das nicht im Modell steht.
* @nicht-modelliert p14/abs6/z6: Rechnungszinsfuß von 6 Prozent: Parameter der versicherungsmathematischen Rechnung (Barwert der Pensionsansprüche), die das Modell nicht enthält; eine Konstante ohne Rechenschritt wäre kein prüfbarer Satz.
* @nicht-modelliert p14/abs6/z7: Anmerkung des RIS zur Aufhebung durch den VfGH (BGBl. I Nr. 155/2006): aufgehobene Bestimmung, kein geltender Text.
* @nicht-modelliert p14/abs7/z1/satz2: Anrechnung von Ansprüchen aus Rückdeckungsversicherungen im Deckungsstock der Lebensversicherung in Höhe des versicherungsmathematischen Deckungskapitals: Bewertung der Versicherungsansprüche, nicht Teil dieses Moduls.
* @nicht-modelliert p14/abs7/z1/satz3: Gleiches für vergleichbare Ansprüche gegen Versicherer im EU/EWR-Raum: Zugehörigkeit des Versicherers ist Tatsache.
* @nicht-modelliert p14/abs7/z1/satz4: Anrechnung des Rückkaufswertes, wenn er höher als das Deckungskapital ist: Bewertungsregel für Versicherungen, deren Beträge nicht im Modell stehen.
* @nicht-modelliert p14/abs7/z2/satz2: Die Fortführung der Rückstellung wird durch die Gewinnerhöhung nicht berührt: Klarstellung ohne Rechenschritt.
* @nicht-modelliert p14/abs7/z4: Die Begriffsbestimmung der Wertpapiere nennt Schuldverschreibungen, Schuldscheindarlehen und Investmentfondsanteile nach Kapitalmarkt-, Investmentfonds- und Immobilien-Investmentfondsgesetz; ob ein Papier dazu gehört, ist eine Eigenschaft des Papiers (Rechtsform, Währung, Schuldnersitz, Fondsbestimmungen), die das Modell nicht abbildet. Die Zahlenvoraussetzungen (90 Prozent Ausgabewert, 600 000 S Gesamtemission) sind in `ausgabewertZulaessig` und `altemissionZulaessig` gerechnet.
* @nicht-modelliert p14/abs8: Sinngemäße Geltung von Abs 6 und 7 für Rückstellungen für Kostenersätze von Pensionsverpflichtungen eines Dritten: Verweisnorm ohne eigene Rechenregel.
* @nicht-modelliert p14/abs10: Abs 6 Z 5 und 6 gelten nicht, soweit dem Arbeitgeber die Aufgaben der gesetzlichen Pensionsversicherung übertragen sind: Ausnahme, deren Voraussetzung (Übertragung von Aufgaben) Tatsache ist.
* @nicht-modelliert p14/abs12/satz2: Sinngemäße Anwendung von Abs 6 Z 1 bis 3, Z 6, Abs 8 und 9 und Zulässigkeit der Finanzmathematik: Verweisnorm ohne eigene Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 9, 14 EStG 1988 (Maßgeblichkeit, Rückstellungen, Abfertigung und Pension) | `massgeblich_beispiele`, `antrag_grenzfaelle`, `rueckstellung_beispiele`

namespace AustrianLawLean.EStG.GewinnRueckstellungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Gewinn rechnungslegungspflichtiger Gewerbetreibender (§ 5) -/

/-- Welche Regeln für den Gewinn maßgebend sind (§ 5 Abs 1 Satz 1). -/
inductive Massgeblich where
  | unternehmensrechtlicheGoB
  | zwingendesSteuerrecht
  deriving DecidableEq, Repr

/-- Für den Gewinn Steuerpflichtiger, die nach § 189 UGB oder anderen bundesgesetzlichen Vorschriften zur Rechnungslegung
    verpflichtet sind und Einkünfte aus Gewerbebetrieb (§ 23) beziehen, sind die unternehmensrechtlichen Grundsätze
    ordnungsmäßiger Buchführung maßgebend, außer zwingende steuerrechtliche Vorschriften treffen abweichende Regelungen.
    `none`: Die Bestimmung ist nicht anwendbar.
    @key p5/abs1/satz1 -/
def massgeblichFuerGewinn (rechnungslegungspflichtig einkuenfteAusGewerbebetrieb zwingendeSteuervorschriftWeichtAb : Bool) :
    Option Massgeblich :=
  if rechnungslegungspflichtig && einkuenfteAusGewerbebetrieb then
    some (if zwingendeSteuervorschriftWeichtAb then .zwingendesSteuerrecht else .unternehmensrechtlicheGoB)
  else none

/-- Eine Gesellschaft, an deren Betrieb sich ein Mitunternehmer beteiligt, der nach § 189 UGB rechnungslegungspflichtig ist,
    gilt auch selbst als rechnungslegungspflichtiger Gewerbetreibender.
    @key p5/abs1/satz3 -/
def gesellschaftGiltAlsRechnungslegungspflichtig (gesellschafterMitunternehmerBeiPflichtigemBetrieb : Bool) : Bool :=
  gesellschafterMitunternehmerBeiPflichtigemBetrieb

/-- Die Fälle der Anwendung: nur rechnungslegungspflichtig und Gewerbebetrieb. -/
theorem massgeblich_beispiele :
    massgeblichFuerGewinn true true false = some .unternehmensrechtlicheGoB ∧
      massgeblichFuerGewinn true true true = some .zwingendesSteuerrecht ∧
      massgeblichFuerGewinn false true false = none ∧ massgeblichFuerGewinn true false false = none := by decide

/-- Der Antrag nach Abs 2 Satz 1: Er wirkt für das Jahr, in dem das Wirtschaftsjahr endet, für das erstmals keine Pflicht nach
    Abs 1 besteht, und bindet, bis er mit Wirkung für das jeweils zu veranlagende Wirtschaftsjahr und die folgenden
    widerrufen wird. Das Widerrufsjahr selbst ist daher nicht mehr gebunden.
    @key p5/abs2/satz1
    @key p5/abs2/satz2
    @key p5/abs2/satz3 -/
def antragWirkt (antragsjahr : Nat) (widerrufsjahr : Option Nat) (veranlagungsjahr : Nat) : Bool :=
  decide (antragsjahr ≤ veranlagungsjahr) &&
    (match widerrufsjahr with
      | none => true
      | some w => decide (veranlagungsjahr < w))

/-- Grenzfälle beidseitig: Im Antragsjahr gilt der Antrag, im Jahr davor nicht; im Widerrufsjahr nicht mehr, im Jahr davor
    noch. -/
theorem antrag_grenzfaelle :
    antragWirkt 2026 none 2026 = true ∧ antragWirkt 2026 none 2025 = false ∧ antragWirkt 2026 (some 2029) 2028 = true ∧
      antragWirkt 2026 (some 2029) 2029 = false ∧ antragWirkt 2026 none 2040 = true := by decide

/-! ## Rückstellungen (§ 9) -/

/-- Arten von Rückstellungen nach § 9 Abs 1 und 4, § 14 Abs 12. -/
inductive Rueckstellungsart where
  | abfertigungsanwartschaft
  | pension
  | sonstigeUngewisseVerbindlichkeit
  | drohenderVerlustSchwebendesGeschaeft
  | jubilaeumsgeld
  | firmenjubilaeum
  | andere
  deriving DecidableEq, Repr

/-- Rückstellungen können nur für Anwartschaften auf Abfertigungen, laufende Pensionen und Anwartschaften auf Pensionen,
    sonstige ungewisse Verbindlichkeiten (die nicht Abfertigungen, Pensionen oder Jubiläumsgelder betreffen) und drohende
    Verluste aus schwebenden Geschäften gebildet werden. Rückstellungen für Jubiläumsgelder sind nach § 14 zu bilden (§ 9
    Abs 2, § 14 Abs 12); die für die Verpflichtung zu einer Zuwendung anlässlich eines Firmenjubiläums dürfen nicht gebildet
    werden (Abs 4). Das Wort „nur“ in Abs 1 schließt alle anderen Arten aus.
    @key p9/abs1/satz1
    @key p9/abs1/z1
    @key p9/abs1/z2
    @key p9/abs1/z3
    @key p9/abs1/z4
    @key p9/abs4 -/
def artGrundsaetzlichZulaessig : Rueckstellungsart → Bool
  | .abfertigungsanwartschaft => true
  | .pension => true
  | .sonstigeUngewisseVerbindlichkeit => true
  | .drohenderVerlustSchwebendesGeschaeft => true
  | .jubilaeumsgeld => true
  | .firmenjubilaeum => false
  | .andere => false

/-- Die Bildung ist nur zulässig, wenn konkrete Umstände nachgewiesen werden können, nach denen im Einzelfall mit dem
    Vorliegen oder Entstehen einer Verbindlichkeit (eines Verlustes) ernsthaft zu rechnen ist; für sonstige ungewisse
    Verbindlichkeiten darf unter den Voraussetzungen des § 201 Abs 2 Z 7 UGB pauschal gebildet werden.
    @key p9/abs3/satz1
    @key p9/abs3/satz2 -/
def rueckstellungZulaessig (art : Rueckstellungsart) (konkreteUmstaendeNachgewiesen pauschalNachUgb201Abs2Z7 : Bool) : Bool :=
  artGrundsaetzlichZulaessig art &&
    (konkreteUmstaendeNachgewiesen || (decide (art = .sonstigeUngewisseVerbindlichkeit) && pauschalNachUgb201Abs2Z7))

/-- Beispiele: Ohne Nachweis keine Rückstellung, außer pauschal bei sonstigen ungewissen Verbindlichkeiten; eine
    Firmenjubiläumsrückstellung nie. -/
theorem rueckstellung_beispiele :
    rueckstellungZulaessig .sonstigeUngewisseVerbindlichkeit false false = false ∧
      rueckstellungZulaessig .sonstigeUngewisseVerbindlichkeit false true = true ∧
      rueckstellungZulaessig .drohenderVerlustSchwebendesGeschaeft false true = false ∧
      rueckstellungZulaessig .pension true false = true ∧ rueckstellungZulaessig .firmenjubilaeum true true = false ∧
      rueckstellungZulaessig .andere true true = false := by decide

/-- Rückstellungen für sonstige ungewisse Verbindlichkeiten und drohende Verluste sind mit dem Teilwert anzusetzen und mit
    3,5 Prozent abzuzinsen, wenn die Laufzeit am Bilanzstichtag mehr als zwölf Monate beträgt (Promille: 35).
    @key p9/abs5/satz1
    @key p9/abs5/satz2 -/
def abzinsungErforderlich (laufzeitMonateAmBilanzstichtag : Nat) : Bool := decide (12 < laufzeitMonateAmBilanzstichtag)

/-- Der mit 3,5 Prozent jährlich abgezinste Teilwert (Cent, abgerundet) bei einer Laufzeit in ganzen Jahren (Annahme: ganze
    Jahre, jährliche Verzinsung; der Wortlaut sagt nichts zur Art der Abzinsung).
    @key p9/abs5/satz2 -/
def abgezinsterTeilwertCent (teilwertCent laufzeitJahre : Nat) : Nat := teilwertCent * 1000 ^ laufzeitJahre / 1035 ^ laufzeitJahre

/-- Beispiele: 1 035 Euro in einem Jahr sind heute 1 000 Euro; in zwei Jahren 1 071,23 Euro gleich 1 000 Euro abzüglich des
    abgerundeten Rests; die Abrundung unterscheidet sich von der Aufrundung (101 Cent nach einem Jahr ergeben 97, nicht 98). -/
theorem abzinsung_beispiele :
    abgezinsterTeilwertCent 103500 1 = 100000 ∧ abgezinsterTeilwertCent 107122 2 = 99999 ∧ abgezinsterTeilwertCent 101 1 = 97 ∧
      abgezinsterTeilwertCent 5000 0 = 5000 := by decide

/-- Grenzfall: Bei zwölf Monaten Laufzeit wird nicht abgezinst, bei dreizehn schon. -/
theorem abzinsung_grenze :
    abzinsungErforderlich 12 = false ∧ abzinsungErforderlich 13 = true := by decide

/-! ## Abfertigungsrückstellung (§ 14 Abs 1 bis 5) -/

/-- Höchstsatz der Abfertigungsrückstellung in Promille der fiktiven Abfertigungsansprüche. Lesart des Wortlauts „Für
    Wirtschaftsjahre, die nach dem 31. Dezember 2001 enden, … bis zu 47,5%, für die folgenden Wirtschaftsjahre … bis zu
    45%“: 47,5 Prozent für das erste Wirtschaftsjahr, das nach dem 31. Dezember 2001 endet (Ende 2002), 45 Prozent für die
    folgenden; für Wirtschaftsjahre, die bis dahin enden, trifft die Bestimmung keine Aussage (`none`). Das Ende des
    Wirtschaftsjahres als Kalenderjahr.
    @key p14/abs1/satz1 -/
def hoechstsatzPromille (wirtschaftsjahrEndeJahr : Nat) : Option Nat :=
  if wirtschaftsjahrEndeJahr ≤ 2001 then none
  else if wirtschaftsjahrEndeJahr = 2002 then some 475
  else some 450

/-- Ein Höchstsatz von 60 Prozent gilt insoweit, als die Arbeitnehmer oder anderen Personen am Bilanzstichtag das 50.
    Lebensjahr vollendet haben. Der Schlussteil hat keinen Jahresbezug: Die 60 Prozent gelten daher auch für Wirtschaftsjahre,
    die vor 2002 enden, für die `hoechstsatzPromille` keine Aussage trifft (Lesart).
    @key p14/abs1/s1 -/
def hoechstsatzFuerAeltere (vollendeteLebensjahre : Nat) (wirtschaftsjahrEndeJahr : Nat) : Option Nat :=
  if 50 ≤ vollendeteLebensjahre then some 600 else hoechstsatzPromille wirtschaftsjahrEndeJahr

/-- Höchstbetrag der Rückstellung (Cent): Die fiktiven Abfertigungsansprüche mal Höchstsatz (abgerundet). -/
def hoechstbetragCent (fiktiveAnspruecheCent : Nat) (satzPromille : Nat) : Nat := fiktiveAnspruecheCent * satzPromille / 1000

/-- Grenzfälle: Mit 50 vollendeten Jahren 60 Prozent, mit 49 der allgemeine Satz; 2001 trifft die Regel nicht, 2002 gilt
    47,5, 2003 gilt 45 Prozent; Beispiel 100 000 Euro Ansprüche. -/
theorem abfertigung_beispiele :
    hoechstsatzFuerAeltere 50 2026 = some 600 ∧ hoechstsatzFuerAeltere 49 2026 = some 450 ∧ hoechstsatzPromille 2001 = none ∧
      hoechstsatzPromille 2002 = some 475 ∧ hoechstsatzPromille 2003 = some 450 ∧ hoechstbetragCent 10000000 450 = 4500000 := by decide

/-- Das Ausmaß (in Promille) ist bei erstmaliger Bildung festzulegen und gleichmäßig auf fünf aufeinanderfolgende
    Wirtschaftsjahre verteilt zu erreichen; eine Änderung des Ausmaßes ist unzulässig. Erreichtes Ausmaß im `n`-ten
    Wirtschaftsjahr der Bildung (n ab 1), abgerundet.
    @key p14/abs3/satz1
    @key p14/abs3/satz2 -/
def erreichtesAusmassPromille (festgelegtPromille wirtschaftsjahrNr : Nat) : Nat :=
  if 5 ≤ wirtschaftsjahrNr then festgelegtPromille else festgelegtPromille * wirtschaftsjahrNr / 5

/-- Eine Änderung des festgelegten Ausmaßes ist unzulässig: Zulässig ist nur dasselbe Ausmaß (Promille).
    @key p14/abs3/satz3 -/
def ausmassAenderungZulaessig (altPromille neuPromille : Nat) : Bool := decide (altPromille = neuPromille)

/-- Das festgelegte Ausmaß darf den Höchstsatz nach Abs 1 nicht überschreiten („bis zu“); beides in Promille. -/
def ausmassInnerhalbHoechstsatz (festgelegtPromille hoechstsatzPromille : Nat) : Bool := decide (festgelegtPromille ≤ hoechstsatzPromille)

/-- Grenzfälle: Dasselbe Ausmaß bleibt zulässig, jede Änderung nicht; genau der Höchstsatz ist erlaubt, ein Promille mehr nicht. -/
theorem ausmass_aenderung_grenzfaelle :
    ausmassAenderungZulaessig 450 450 = true ∧ ausmassAenderungZulaessig 450 451 = false ∧ ausmassAenderungZulaessig 450 449 = false ∧
      ausmassInnerhalbHoechstsatz 450 450 = true ∧ ausmassInnerhalbHoechstsatz 451 450 = false := by decide

/-- Im fünften Wirtschaftsjahr ist das festgelegte Ausmaß erreicht, nie darüber hinaus. -/
theorem ausmass_hoechstens_festgelegt (f n : Nat) : erreichtesAusmassPromille f n ≤ f := by
  unfold erreichtesAusmassPromille
  split
  · omega
  · rename_i h
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 5 f]; exact Nat.mul_le_mul_left f (by omega))

/-- Das erreichte Ausmaß wächst mit den Wirtschaftsjahren. -/
theorem ausmass_monoton (f : Nat) {n m : Nat} (h : n ≤ m) : erreichtesAusmassPromille f n ≤ erreichtesAusmassPromille f m := by
  unfold erreichtesAusmassPromille
  by_cases h1 : 5 ≤ n
  · have h2 : 5 ≤ m := by omega
    simp [h1, h2]
  · by_cases h2 : 5 ≤ m
    · simp only [h1, h2, ite_true, ite_false]
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 5 f]; exact Nat.mul_le_mul_left f (by omega))
    · simp only [h1, h2, ite_false]
      exact Nat.div_le_div_right (Nat.mul_le_mul_left f h)

/-- Beispiel: Festgelegt 450 Promille: 90, 180, 270, 360, 450 im ersten bis fünften Wirtschaftsjahr, danach 450. -/
theorem ausmass_beispiel :
    (List.range 6).map (fun n => erreichtesAusmassPromille 450 (n + 1)) = [90, 180, 270, 360, 450, 450] := by decide

/-! ## Pensionsrückstellung (§ 14 Abs 6 und 7) -/

/-- Die zugesagte Pension darf 80 Prozent des letzten laufenden Aktivbezugs nicht übersteigen; auf diese Obergrenze sind
    zugesagte Leistungen aus Pensionskassen anzurechnen, soweit sie nicht vom Leistungsberechtigten getragen werden (Cent).
    @key p14/abs6/z5/satz1
    @key p14/abs6/z5/satz2 -/
def zusageInnerhalbObergrenze (zugesagtePensionCent pensionskassenleistungNichtVomBerechtigtenCent letzterAktivbezugCent : Nat) : Bool :=
  decide (100 * (zugesagtePensionCent + pensionskassenleistungNichtVomBerechtigtenCent) ≤ 80 * letzterAktivbezugCent)

/-- Grenzfälle: Genau 80 Prozent sind zulässig, ein Cent mehr nicht; Pensionskassenleistungen zählen mit. -/
theorem obergrenze_grenzfaelle :
    zusageInnerhalbObergrenze 800000 0 1000000 = true ∧ zusageInnerhalbObergrenze 800001 0 1000000 = false ∧
      zusageInnerhalbObergrenze 500000 300000 1000000 = true ∧ zusageInnerhalbObergrenze 500000 300001 1000000 = false := by decide

/-- Die Wertpapierdeckung ist erfüllt, wenn der Nennbetrag der Wertpapiere mindestens 50 Prozent des am Schluss des
    vorangegangenen Wirtschaftsjahres in der Bilanz ausgewiesenen Rückstellungsbetrages beträgt (Cent).
    @key p14/abs7/satz1
    @key p14/abs7/z1/satz1 -/
def deckungErfuellt (nennbetragWertpapiereCent rueckstellungVorjahrCent : Nat) : Bool :=
  decide (rueckstellungVorjahrCent ≤ 2 * nennbetragWertpapiereCent)

/-- Die Wertpapierunterdeckung: der fehlende Nennbetrag bis zu 50 Prozent der maßgebenden Rückstellung (Cent, nach oben auf
    die nächste ganze Zahl gerundet, damit sie genau dann null ist, wenn die Deckung erfüllt ist). -/
def unterdeckungCent (nennbetragWertpapiereCent rueckstellungVorjahrCent : Nat) : Nat :=
  (rueckstellungVorjahrCent + 1) / 2 - nennbetragWertpapiereCent

/-- Schuldverschreibungen nach Z 4 lit a und b gelten nur dann als Wertpapiere, wenn ihr Ausgabewert nicht niedriger ist als
    90 Prozent des Nennbetrages (Cent).
    @key p14/abs7/z4/lita
    @key p14/abs7/z4/litb -/
def ausgabewertZulaessig (ausgabewertCent nennbetragCent : Nat) : Bool := decide (90 * nennbetragCent ≤ 100 * ausgabewertCent)

/-- Vor In-Kraft-Treten des Kapitalmarktgesetzes ausgegebene Schuldverschreibungen (lit c): ausgenommen sind solche, bei denen
    der Nominalwert der Gesamtemission 600 000 S nicht überschritten hat, und solche mit einem Ausgabewert unter 90 Prozent
    des Nennbetrages.
    @key p14/abs7/z4/litc -/
def altemissionZulaessig (gesamtemissionNominalSchilling ausgabewertCent nennbetragCent : Nat) : Bool :=
  decide (600000 < gesamtemissionNominalSchilling) && ausgabewertZulaessig ausgabewertCent nennbetragCent

/-- Grenzfälle: Genau 90 Prozent Ausgabewert genügen, ein Cent weniger nicht; eine Gesamtemission von genau 600 000 S ist
    ausgenommen, 600 001 S nicht. -/
theorem ausgabewert_grenzfaelle :
    ausgabewertZulaessig 90000 100000 = true ∧ ausgabewertZulaessig 89999 100000 = false ∧
      altemissionZulaessig 600001 100000 100000 = true ∧ altemissionZulaessig 600000 100000 100000 = false ∧
      altemissionZulaessig 600001 89999 100000 = false ∧ altemissionZulaessig 600001 95000 100000 = true := by decide

/-- Gilt das Absinken der Pensionsansprüche oder die Ersetzung getilgter Wertpapiere, ist Z 2 nicht anzuwenden: Der Ersatz
    muss innerhalb von zwei Monaten nach der Einlösung erfolgen (Einlösungstag und Ersatztag).
    @key p14/abs7/z3/strich2 -/
def ersatzRechtzeitig (einloesung ersatz : Datum) : Bool :=
  !Datum.lt ersatz einloesung && !Datum.lt (Datum.plusMonate einloesung 2) ersatz

/-- Grenzfälle: Am Tag der Einlösung und am letzten Tag der Frist rechtzeitig, einen Tag später und einen Tag davor nicht. -/
theorem ersatz_fristen :
    ersatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = true ∧ ersatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧
      ersatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false ∧ ersatzRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 3, 14⟩ = false := by decide

/-- Beträgt die Wertpapierdeckung auch nur vorübergehend weniger als 50 Prozent der maßgebenden Rückstellung, ist der Gewinn
    um 30 Prozent der Wertpapierunterdeckung zu erhöhen (Cent, abgerundet). Eingaben: der Nennbetrag der Wertpapiere, davon
    der Teil, der nicht ausschließlich der Besicherung der Pensionen dient (zählt nicht, Z 1 Satz 5), der Nennbetrag
    getilgter, innerhalb von zwei Monaten ersetzter Wertpapiere (zählt als gedeckt, Z 3 zweiter Strich), die Rückstellung des
    Vorjahres und davon der Teil, der infolge des Absinkens der Pensionsansprüche nicht mehr ausgewiesen ist (Z 3 erster
    Strich, zählt nicht). Bei Betrieben gewerblicher Art von Körperschaften öffentlichen Rechts gilt Abs 7 nicht (Abs 11):
    Gewinnerhöhung null.
    @key p14/abs7/z1/satz5
    @key p14/abs7/z2/satz1
    @key p14/abs7/z3/satz1
    @key p14/abs7/z3/strich1
    @key p14/abs11 -/
def gewinnerhoehungUnterdeckungCent (nennbetragWertpapiereCent nichtAusschliesslichBesicherndCent ersetztInnerhalbZweiMonatenCent
    rueckstellungVorjahrCent nichtMehrAusgewiesenCent : Nat) (betriebGewerblicherArt : Bool) : Nat :=
  if betriebGewerblicherArt then 0
  else
    unterdeckungCent (nennbetragWertpapiereCent - nichtAusschliesslichBesicherndCent + ersetztInnerhalbZweiMonatenCent)
      (rueckstellungVorjahrCent - nichtMehrAusgewiesenCent) * 30 / 100

/-- Keine Gewinnerhöhung, wenn die Deckung erfüllt ist. -/
theorem keine_erhoehung_bei_deckung (n r : Nat) (h : deckungErfuellt n r = true) :
    gewinnerhoehungUnterdeckungCent n 0 0 r 0 false = 0 := by
  unfold gewinnerhoehungUnterdeckungCent unterdeckungCent deckungErfuellt at *
  simp at h ⊢
  omega

/-- Genau dann null Unterdeckung, wenn die Deckung erfüllt ist. -/
theorem unterdeckung_null_gdw (n r : Nat) : unterdeckungCent n r = 0 ↔ deckungErfuellt n r = true := by
  unfold unterdeckungCent deckungErfuellt
  simp
  omega

/-- Grenzfälle: Bei 100 000 Euro Rückstellung genügen 50 000 Euro Nennbetrag, bei 49 999,99 Euro fehlen 0,01 Euro; die
    Gewinnerhöhung 30 Prozent der Unterdeckung. -/
theorem deckung_grenzfaelle :
    deckungErfuellt 5000000 10000000 = true ∧ deckungErfuellt 4999999 10000000 = false ∧
      unterdeckungCent 4999999 10000000 = 1 ∧ unterdeckungCent 0 10000000 = 5000000 ∧
      gewinnerhoehungUnterdeckungCent 0 0 0 10000000 0 false = 1500000 ∧ unterdeckungCent 5000000 10000001 = 1 := by decide

/-- Die Ausnahmen: Ein Betrieb gewerblicher Art hat keine Gewinnerhöhung; Wertpapiere, die nicht ausschließlich besichern,
    zählen nicht; ersetzte Wertpapiere zählen als gedeckt; ein nicht mehr ausgewiesener Teil der Rückstellung zählt nicht. -/
theorem erhoehung_ausnahmen :
    gewinnerhoehungUnterdeckungCent 0 0 0 10000000 0 true = 0 ∧
      gewinnerhoehungUnterdeckungCent 5000000 5000000 0 10000000 0 false = 1500000 ∧
      gewinnerhoehungUnterdeckungCent 0 0 5000000 10000000 0 false = 0 ∧
      gewinnerhoehungUnterdeckungCent 0 0 0 10000000 10000000 false = 0 ∧
      gewinnerhoehungUnterdeckungCent 0 0 0 10000000 4000000 false = 900000 := by decide

/-- Die Gewinnerhöhung ist auf Cent abgerundet: bei einer Unterdeckung von 5 Cent (Rückstellung 10 Cent) sind es 1 Cent
    (nicht 2, wie bei Aufrundung). -/
theorem erhoehung_abgerundet : gewinnerhoehungUnterdeckungCent 0 0 0 10 0 false = 1 := by decide

/-- Bei Pensionen mit Vergütungen eines früheren Arbeitgebers ist von diesen Vergütungen auszugehen, höchstens jedoch vom
    nach Abs 6 ermittelten Ausmaß (Cent).
    @key p14/abs9 -/
def ausmassBeiVerguetungCent (verguetungenCent ausmassNachAbs6Cent : Nat) : Nat := min verguetungenCent ausmassNachAbs6Cent

/-- Grenzfälle: Vergütungen unter, gleich und über dem Ausmaß nach Abs 6. -/
theorem verguetung_grenzfaelle :
    ausmassBeiVerguetungCent 99 100 = 99 ∧ ausmassBeiVerguetungCent 100 100 = 100 ∧ ausmassBeiVerguetungCent 101 100 = 100 := by decide

/-- Änderung der biometrischen Rechnungsgrundlagen: Der Unterschiedsbetrag (neuer minus alter Rückstellungsbetrag) ist
    beginnend mit dem Wirtschaftsjahr der Änderung gleichmäßig auf drei Jahre zu verteilen (Cent; abgerundet, ein Rest
    bleibt bei der Rate ausgewiesen).
    @key p14/abs13/satz1
    @key p14/abs13/satz2 -/
def unterschiedsbetragCent (alterBetragCent neuerBetragCent : Nat) : Int := (neuerBetragCent : Int) - alterBetragCent

/-- Jahresrate des Unterschiedsbetrags. -/
def unterschiedsrateCent (alterBetragCent neuerBetragCent : Nat) : Int := unterschiedsbetragCent alterBetragCent neuerBetragCent / 3

/-- Drei Raten und der Rest ergeben den Unterschiedsbetrag. -/
theorem raten_ergeben_unterschied (a n : Nat) :
    3 * unterschiedsrateCent a n + unterschiedsbetragCent a n % 3 = unterschiedsbetragCent a n := by
  unfold unterschiedsrateCent unterschiedsbetragCent; omega

/-- Beispiel: Steigt die Rückstellung von 90 000 auf 120 000 Euro, sind 30 000 Euro auf drei Jahre zu je 10 000 Euro zu
    verteilen; sinkt sie, ist der Unterschied negativ. -/
theorem unterschied_beispiele :
    unterschiedsrateCent 9000000 12000000 = 1000000 ∧ unterschiedsrateCent 12000000 9000000 = -1000000 := by decide

/-! ## Jubiläumsgeld (§ 14 Abs 12) -/

/-- Eine Rückstellung für die Verpflichtung zu einer Zuwendung anlässlich eines Dienstjubiläums ist nur bei kollektivvertraglicher
    Vereinbarung, bei Betriebsvereinbarung oder bei anderen schriftlichen, rechtsverbindlichen und unwiderruflichen Zusagen
    zulässig.
    @key p14/abs12/satz1 -/
def jubilaeumsrueckstellungZulaessig (kollektivvertrag betriebsvereinbarung schriftlichRechtsverbindlichUnwiderruflich : Bool) : Bool :=
  kollektivvertrag || betriebsvereinbarung || schriftlichRechtsverbindlichUnwiderruflich

/-- Ohne jede der drei Grundlagen keine Rückstellung. -/
theorem jubilaeum_grundlage :
    jubilaeumsrueckstellungZulaessig false false false = false ∧ jubilaeumsrueckstellungZulaessig false true false = true ∧
      jubilaeumsrueckstellungZulaessig false false true = true ∧ jubilaeumsrueckstellungZulaessig true false false = true := by decide

/-- Eine Gesellschaft gilt genau dann als rechnungslegungspflichtig, wenn der Mitunternehmer es beim pflichtigen Betrieb ist. -/
theorem gesellschaft_rechnungslegung_faelle :
    gesellschaftGiltAlsRechnungslegungspflichtig true = true ∧ gesellschaftGiltAlsRechnungslegungspflichtig false = false := by decide

/-- Für jede Art der Rückstellung ist angegeben, ob sie grundsätzlich zulässig ist. -/
theorem art_grundsaetzlich_zulaessig_alle :
    [Rueckstellungsart.abfertigungsanwartschaft, .pension, .sonstigeUngewisseVerbindlichkeit,
      .drohenderVerlustSchwebendesGeschaeft, .jubilaeumsgeld, .firmenjubilaeum, .andere].map artGrundsaetzlichZulaessig =
      [true, true, true, true, true, false, false] := by decide


end AustrianLawLean.EStG.GewinnRueckstellungen
