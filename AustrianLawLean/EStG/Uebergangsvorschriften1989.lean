import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsvorschriften zu Bewertung, Absetzung für Abnutzung, Rücklagen und Sonderausgaben (§§ 112a bis 117 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 112a (`NOR12052842`), § 113 (`NOR12050040`), § 114 (`NOR12050042`), § 115 (`NOR12050044`), § 116 (`NOR40087707`), § 117 (`NOR40096439`).

Die §§ 112a bis 117 sind Übergangsvorschriften aus der Zeit der Einführung des EStG 1988 und der Novellen der 1990er Jahre: Weitergeltung einer Zuzugsbegünstigung (§ 112a), Ausgangswerte der Bewertung (§ 113), Methoden der Absetzung für Abnutzung (§ 114), vorzeitige Abschreibung (§ 115), Auflösung und Verrechnung von Investitions- und Mietzinsrücklagen, Abfertigungs- und Pensionsrückstellungen (§ 116) und Sonderausgaben und Verlustabzug (§ 117). Das Modul rechnet die Stichtage (vor dem 1. Jänner 1989, 31. Dezember 1995, 31. Dezember 1999), die Zuschläge, die Reihenfolge der Verrechnung und die Verminderung des Unterdeckungsbetrags nach. Wo der Text für einen Fall nichts sagt, ist das Ergebnis `none`, nicht „nein“.

Zitate:
* **§ 112a EStG 1988:**
  * § 112a: „§ 103 ist in der Fassung BGBl. Nr. 448/1992 weiterhin anzuwenden, wenn eine Zuzugsbegünstigung bereits erteilt worden ist oder wenn die Erteilung einer Zuzugsbegünstigung schriftlich in Aussicht gestellt worden ist.“
* **§ 113 EStG 1988:**
  * § 113 Abs 1: „Bei der Bewertung von Wirtschaftsgütern, die bereits am Schluß des letzten vor dem 1. Jänner 1989 abgelaufenen Wirtschaftsjahres zum Betriebsvermögen gehört haben, ist von den Wertansätzen des § 6 EStG 1972 auszugehen.“
  * § 113 Abs 2: „Nach § 123 EStG 1972 vorgenommene Wertberichtigungen gelten dem Grunde nach als solche nach § 6 Z 2 lit. c dieses Bundesgesetzes.“
* **§ 114 EStG 1988:**
  * § 114 Abs 1: „Wurde die Absetzung für Abnutzung von Wirtschaftsgütern, die in einem vor dem 1. Jänner 1989 abgelaufenen Wirtschaftsjahr in Betrieb genommen worden sind, degressiv oder nach der Leistung berechnet, dann ist diese Berechnungsmethode weiterhin anzuwenden.“
  * § 114 Abs 2: „§ 8 Abs. 2 ist erstmals auf Assanierungsvorgänge in Wirtschaftsjahren anzuwenden, die nach dem 31. Dezember 1988 enden.“
  * § 114 Abs 3: „§ 8 Abs. 3 einschließlich § 6 Z 1 ist nur auf Firmenwerte anzuwenden, die nach dem 31. Dezember 1988 entgeltlich erworben worden sind.“
  * § 114 Abs 4: „Durch § 16 Abs. 1 Z 8 wird gegenüber § 16 Abs. 1 Z 8 EStG 1972 für Wirtschaftsgüter, die vor dem 1. Jänner 1989 angeschafft, hergestellt oder unentgeltlich erworben worden sind und dem Steuerpflichtigen bereits am 31. Dezember 1988 zur Erzielung von Einkünften im Sinne des § 2 Abs. 3 Z 4 bis 7 gedient haben, weder eine neue Bemessungsgrundlage noch ein neues Wahlrecht für die Berechnung der Absetzung für Abnutzung oder für Substanzverringerung begründet.“
* **§ 115 EStG 1988:**
  * § 115 Abs 1: „Bei Wirtschaftsgütern, die bis zum Schluß des letzten vor dem 1. Jänner 1989 abgelaufenen Wirtschaftsjahres nach § 8 Abs. 4 EStG 1972, § 38 Abs. 1 des Stadterneuerungsgesetzes, Art. IV des Bundesgesetzes über die Änderung mietrechtlicher Vorschriften und über Mietzinsbeihilfen, BGBl. Nr. 409/1974, und § 19 Abs. 1 des Denkmalschutzgesetzes noch nicht zur Gänze vorzeitig abgeschrieben worden sind, sind die restlichen Abschreibungen der bis zum Schluß dieses Wirtschaftsjahres angefallenen Anschaffungs-, Herstellungs- oder Teilherstellungskosten nach den angeführten Bestimmungen vorzunehmen.“
  * § 115 Abs 2: „Wurden vorzeitige Abschreibungen von Teilherstellungskosten vorgenommen, die bis zum Schluß des letzten vor dem 1. Jänner 1989 abgelaufenen Wirtschaftsjahres angefallen sind, so kann von den restlichen Teilherstellungskosten ein Investitionsfreibetrag geltend gemacht werden.“
* **§ 116 EStG 1988:**
  * § 116 Abs 1 Satz 1: „Bis 1993 gebildete Investitionsrücklagen (§ 9 in der bis 1993 geltenden Fassung) sind in der Bilanz nach Wirtschaftsjahren aufzugliedern und gesondert auszuweisen.“
  * § 116 Abs 1 Satz 2: „Die Rücklage (im Falle der Gewinnermittlung nach § 4 Abs. 3 der steuerfreie Betrag) ist gegen jenen Betrag aufzulösen, der als Investitionsfreibetrag (§ 10) gewinnmindernd in Anspruch genommen werden könnte (bestimmungsgemäße Verwendung).“
  * § 116 Abs 1 Satz 3: „Rücklagen (Rücklagenteile) bzw. steuerfreie Beträge (Teilbeträge), die nicht bestimmungsgemäß verwendet wurden, sind im vierten Wirtschaftsjahr nach der Bildung der Rücklage gewinnerhöhend aufzulösen.“
  * § 116 Abs 1 Satz 4: „Die Rücklage (der steuerfreie Betrag) kann auch freiwillig vorher gewinnerhöhend aufgelöst werden.“
  * § 116 Abs 1 Satz 5: „Der gewinnerhöhend aufgelöste Betrag erhöht sich um je 5% für jedes Wirtschaftsjahr ab der Bildung (Zuschlag).“
  * § 116 Abs 1 Satz 6: „Der Zuschlag entfällt bei der gewinnerhöhenden Auflösung anläßlich der Betriebsaufgabe, der entgeltlichen Übertragung eines Betriebes, Teilbetriebes oder Mitunternehmeranteiles sowie anläßlich der Einbringung in eine Körperschaft.“
  * § 116 Abs 1 Satz 7: „Im Wirtschaftsjahr 1993 entfällt für Rücklagen (steuerfreie Beträge), die in den Wirtschaftsjahren 1990 bis 1991 gebildet worden sind, im Falle der freiwilligen Auflösung der Zuschlag.“
  * § 116 Abs 2 Satz 1: „Für die bis 1995 gebildeten Mietzinsrücklagen und steuerfreien Beträge (§ 11 in der bis 1995 geltenden Fassung) gilt folgendes:“
  * § 116 Abs 2 Z 1: „Rücklagen, die nach § 4 Abs. 7 EStG 1972 gebildet wurden, gelten als Rücklagen im Sinne des § 11 in der bis 1995 geltenden Fassung.“
  * § 116 Abs 2 Z 2 Satz 1: „Mit den im letzten vor dem 1. Jänner 1996 endenden Wirtschaftsjahr ausgewiesenen Rücklagen bzw. steuerfreien Beträge sind innerhalb von neun Jahren nach ihrer Bildung, längstens aber bis zum 31. Dezember 1999 in folgender Reihenfolge zu verrechnen:“
  * § 116 Abs 2 Z 2 lit a: „Instandsetzungsaufwendungen, soweit sie nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 2 Z 2 lit b: „Aufwendungen im Sinne der §§ 3 bis 5 des Mietrechtsgesetzes in Gebäuden, die den Bestimmungen des Mietrechtsgesetzes über die Verwendung der Hauptmietzinse unterliegen, soweit diese Aufwendungen Herstellungsaufwand darstellen und nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 2 Z 2 lit c Satz 1: „Verluste, die sich ergeben, falls die mit dem Grundstück (Gebäude) im wirtschaftlichen Zusammenhang stehenden Betriebsausgaben die nach mietrechtlichen Vorschriften verrechnungspflichtigen Einnahmen sowie die zur Deckung von Aufwendungen nach § 10 des Mietrechtsgesetzes vereinnahmten Beträge übersteigen.“
  * § 116 Abs 2 Z 2 lit c Satz 2: „Dabei sind die Betriebskosten und die laufenden öffentlichen Abgaben für das Grundstück (Gebäude) sowohl bei den Betriebseinnahmen als auch bei den Betriebsausgaben außer Ansatz zu lassen.“
  * § 116 Abs 2 Z 2 lit d Satz 1: „Aufwendungen im Sinne der §§ 3 bis 5 des Mietrechtsgesetzes in anderen Gebäuden des Betriebes, die den Bestimmungen des Mietrechtsgesetzes über die Verwendung der Hauptmietzinse unterliegen, soweit diese Aufwendungen Instandsetzungs- oder Herstellungsaufwand darstellen und nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 2 Z 2 lit d Satz 2: „Soweit nach Verrechnung mit Rücklagen bzw. steuerfreien Beträgen Aufwendungen im Sinne der lit. b und d verbleiben, sind die verbleibenden Aufwendungen als Herstellungskosten anzusetzen.“
  * § 116 Abs 2 Z 2 lit d Satz 3: „Die Verrechnung nach lit. b und d geht einer Übertragung stiller Reserven nach § 12 vor.“
  * § 116 Abs 2 Z 3: „Rücklagen (Rücklagenteile) bzw. steuerfreie Beträge (Teilbeträge), die nicht bis zum Ende der Frist der Z 2 zu verrechnen sind, sind zu diesem Zeitpunkt gewinnerhöhend aufzulösen.“
  * § 116 Abs 3 Satz 1: „Für die Abfertigungsrückstellungen gilt folgendes:“
  * § 116 Abs 3 Z 1 Satz 1: „Abfertigungsrücklagen (steuerfreie Beträge), die nach § 14 Abs. 1 bis 5 des EStG 1972 gebildet wurden, gelten als Abfertigungsrückstellungen (steuerfreie Beträge) im Sinne des § 14 Abs. 1 bis 6.“
  * § 116 Abs 3 Z 1 Satz 2: „Beträge aus Abfertigungsrücklagen im Sinne des § 14 EStG 1972, auf die Art. III des Bundesgesetzes, mit dem das Bauarbeiter-Urlaubsgesetz 1972, das Arbeiter-Abfertigungsgesetz, das Insolvenz-Entgeltsicherungsgesetz sowie abgabenrechtliche Bestimmungen geändert werden, BGBl. Nr. 618/1987, zutrifft, gelten als Beträge aus Abfertigungsrückstellungen.“
  * § 116 Abs 3 Z 2: „Bei Abfertigungsrückstellungen (steuerfreien Beträgen) für Arbeitnehmer, die am Ende des jeweiligen Wirtschaftsjahres das 50. Lebensjahr vollendet haben, erhöht sich das prozentuelle Höchstausmaß gemäß § 14 Abs. 1 erster Satz für jedes Wirtschaftsjahr, das nach dem 31. Dezember 1993 endet, um zwei Prozentpunkte, höchstens jedoch um 10 Prozentpunkte.“
  * § 116 Abs 3 Z 3: „Abweichend von § 14 Abs. 5 Z 4 lit. a dürfen Schuldverschreibungen, deren Ausgabewert niedriger ist als 90% des Nennbetrages, noch bis 31. Dezember 1995 zur Wertpapierdeckung herangezogen werden.“
  * § 116 Abs 3 Z 4: „Abweichend von § 14 Abs. 5 Z 4 lit. b dürfen unter § 3 Abs. 1 Z 10 des Kapitalmarktgesetzes fallende Schuldverschreibungen sowie vor dem Inkrafttreten des Kapitalmarktgesetzes ausgegebene Schuldverschreibungen, deren Ausgabewert niedriger ist als 90% des Nennbetrages, noch bis 31. Dezember 1995 zur Wertpapierdeckung herangezogen werden.“
  * § 116 Abs 3 Z 5: „Abweichend von § 14 Abs. 5 Z 4 lit. e dürfen Anteilscheine an Kapitalanlagefonds, die ganz oder teilweise aus Wertpapieren der in Z 3 und 4 genannten Art bestehen, noch bis 31. Dezember 1995 zur Wertpapierdeckung herangezogen werden.“
  * § 116 Abs 3 Z 6: „§ 14 Abs. 5 Z 4 lit. e in der Fassung des Bundesgesetzes BGBl. I Nr. 9/1998 gilt erstmals für die Wertpapierdeckung zum 31. Dezember 1997.“
  * § 116 Abs 4 Satz 1: „Für die Pensionsrückstellung gilt folgendes:“
  * § 116 Abs 4 Z 1: „Abweichend von § 125 Z 1 sind auf Rückstellungen für Wirtschaftsjahre, die vor dem 1. Jänner 1990 enden, noch die Bestimmungen des EStG 1972 in Verbindung mit Abschnitt I Art. II Z 2 des 2. Abgabenänderungsgesetzes 1977, BGBl. Nr. 645, anzuwenden.“
  * § 116 Abs 4 Z 2 Satz 1: „Übersteigt zum Schluß des letzten vor dem 1. Jänner 1990 endenden Wirtschaftsjahres die Rückstellung, die sich nach § 14 errechnen würde (fiktive Neurückstellung), die steuerwirksam gebildete Rückstellung (Altrückstellung), so ergibt sich die jeweils steuerlich maßgebende Rückstellung aus der Rückstellung nach § 14 abzüglich eines seit dem genannten Bilanzstichtag jährlich um 5% verminderten Unterdeckungsbetrages.“
  * § 116 Abs 4 Z 2 Satz 2: „Der Unterdeckungsbetrag ergibt sich aus dem Unterschied zwischen der fiktiven Neurückstellung und der Altrückstellung.“
  * § 116 Abs 4 Z 2 Satz 3: „Vermindert sich die nach § 14 berechnete Rückstellung gegenüber der nach § 14 zum Schluß des vorangegangenen Wirtschaftsjahres berechneten Rückstellung, so vermindert sich der Unterdeckungsbetrag im gleichen Verhältnis; dabei sind der Berechnung der zu vergleichenden Rückstellungen jene Pensionsleistungen zugrunde zu legen, die an dem genannten Stichtag zugesagt wurden.“
  * § 116 Abs 4 Z 3: „Der Bundesminister für Finanzen kann vereinfachte Berechnungen der fiktiven Neurückstellung nach anerkannten Regeln der Versicherungsmathematik durch Verordnung festlegen.“
  * § 116 Abs 4 Z 4 Satz 1: „Die Wertpapierdeckung muß erstmalig am Schluß des im Kalenderjahr 1991 endenden Wirtschaftsjahres gegeben sein.“
  * § 116 Abs 4 Z 4 Satz 2: „Abweichend von § 14 Abs. 7 Z 7 ist das prozentuelle Ausmaß von 50% auf 20 Wirtschaftsjahre gleichmäßig verteilt zu erreichen.“
  * § 116 Abs 4 Z 4 Satz 3: „Dies gilt auch für die Wertpapierdeckung im Sinne des § 14 Abs. 7 in der Fassung BGBl. I Nr. 24/2007 mit der Maßgabe, dass das vor Aufhebung des § 14 Abs. 7 Z 7 durch BGBl. I Nr. 155/2006 bereits erreichte Prozentausmaß als Ausgangspunkt für die weitere Erhöhung heranzuziehen ist.“
  * § 116 Abs 4 Z 5: „In den Fällen des § 14 Abs. 9 ist die steuerlich maßgebende Rückstellung in der Höhe anzusetzen, in der sie sich beim früheren Arbeitgeber (Vertragspartner) unter Berücksichtigung einer gleichen Pensionszusage nach Z 2 ergeben hätte.“
  * § 116 Abs 5 Satz 1: „Für die bis 1995 nach § 28 Abs. 5 in der bis 1995 geltenden Fassung gebildeten steuerfreien Beträge gilt folgendes:“
  * § 116 Abs 5 Z 1: „Steuerfreie Beträge, die nach § 28 Abs. 3 EStG 1972 gebildet wurden, gelten als steuerfreie Beträge im Sinne des § 28 Abs. 5 in der bis 1995 geltenden Fassung.“
  * § 116 Abs 5 Z 2 Satz 1: „Mit den am 31. Dezember 1995 ausgewiesenen steuerfreien Beträgen sind innerhalb von neun Jahren nach ihrer Bildung, längstens aber bis zum 31. Dezember 1999 in folgender Weise zu verrechnen:“
  * § 116 Abs 5 Z 2 lit a: „Instandsetzungsaufwendungen, soweit sie nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 5 Z 2 lit b: „Aufwendungen im Sinne der §§ 3 bis 5 des Mietrechtsgesetzes in Gebäuden, die den Bestimmungen des Mietrechtsgesetzes über die Verwendung der Hauptmietzinse unterliegen, soweit diese Aufwendungen Herstellungsaufwand darstellen und nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 5 Z 2 lit c Satz 1: „Verluste, die sich ergeben, falls die mit dem Grundstück (Gebäude) im wirtschaftlichen Zusammenhang stehenden Werbungskosten die nach mietrechtlichen Vorschriften verrechnungspflichtigen Einnahmen sowie die zur Deckung von Aufwendungen nach § 10 des Mietrechtsgesetzes vereinnahmten Beträge übersteigen.“
  * § 116 Abs 5 Z 2 lit c Satz 2: „Dabei sind die Betriebskosten und die laufenden öffentlichen Abgaben für das Grundstück (Gebäude) sowohl bei den Einnahmen als auch bei den Werbungskosten außer Ansatz zu lassen.“
  * § 116 Abs 5 Z 2 lit d Satz 1: „Aufwendungen im Sinne der §§ 3 bis 5 des Mietrechtsgesetzes in anderen der Erzielung von Einkünften aus Vermietung und Verpachtung dienenden Gebäuden des Steuerpflichtigen, die den Bestimmungen des Mietrechtsgesetzes über die Verwendung der Hauptmietzinse unterliegen, soweit diese Aufwendungen Instandsetzungs- oder Herstellungsaufwand darstellen und nicht durch steuerfreie Subventionen gedeckt sind.“
  * § 116 Abs 5 Z 2 lit d Satz 2: „Soweit nach Verrechnung mit steuerfreien Beträgen Aufwendungen im Sinne der lit. b und d verbleiben, sind die verbleibenden Aufwendungen als Herstellungskosten anzusetzen.“
  * § 116 Abs 5 Z 3: „Steuerfreie Beträge (Teilbeträge), die nicht bis zum Ende der Frist der Z 2 zu verrechnen sind, sind zu diesem Zeitpunkt einnahmenerhöhend aufzulösen.“
  * § 116 Abs 5 Z 4: „Die steuerfreien Beträge sind bei Erwerben von Todes wegen vom Rechtsnachfolger fortzuführen.“
* **§ 117 EStG 1988:**
  * § 117 Abs 1: „Der dritte Satz des § 18 Abs. 1 Z 2 ist hinsichtlich der für den Fall des Ablebens zu vereinbarenden Versicherungssumme auf Versicherungsverträge anzuwenden, die nach dem 31. Dezember 1988 abgeschlossen wurden.“
  * § 117 Abs 2 Satz 1: „Für Versicherungsverträge, die vor dem 1. Jänner 1989 abgeschlossen worden sind, treten an die Stelle der im § 18 Abs. 1 Z 2 und Abs. 4 Z 1 genannten Zeiträume von zehn bis zwanzig Jahren folgende Zeiträume:“
  * § 117 Abs 2 Z 1 Satz 1: „Zehn Jahre, wenn der Antrag auf Vertragsabschluß vor dem 7. September 1979 gestellt wurde.“
  * § 117 Abs 2 Z 1 Satz 2: „Weiters ist für solche Versicherungsverträge § 18 Abs. 4 Z 1 hinsichtlich der Vorauszahlung und Verpfändung nicht anzuwenden.“
  * § 117 Abs 2 Z 2 Satz 1: „Zehn bis fünfzehn Jahre, wenn der Antrag auf Vertragsabschluß nach dem 6. September 1979 gestellt wurde.“
  * § 117 Abs 2 Z 2 Satz 2: „Weiters tritt bei solchen Versicherungsverträgen an die Stelle des im § 18 Abs. 1 Z 2 und Abs. 4 Z 1 genannten 41. Lebensjahres das 46. Lebensjahr.“
  * § 117 Abs 3: „Wurden für Beiträge (Versicherungsprämien) im Sinne des § 18 Abs. 1 Z 2 vor dem 1. Jänner 1989 anstelle des geleisteten Einmalbetrages Teilbeträge (Zehntel, Zwanzigstel) als Sonderausgaben in Anspruch genommen, so können die restlichen Teilbeträge auch für Zeiträume nach dem 31. Dezember 1988 nach Maßgabe des § 18 Abs. 3 Z 2 in Anspruch genommen werden.“
  * § 117 Abs 4: „Eine Nachversteuerung von Beträgen im Sinne des § 18 Abs. 1 Z 3 lit. a EStG 1972, die vor dem 1. Jänner 1982 geleistet wurden, hat wegen Unterschreitens der achtjährigen Bindungsfrist nicht zu erfolgen.“
  * § 117 Abs 5: „§ 18 Abs. 4 und 5 gilt auch für die Nachversteuerung von Sonderausgaben, die bei der Einkommensermittlung für Zeiträume vor dem 1. Jänner 1989 zu berücksichtigen waren.“
  * § 117 Abs 6 Satz 1: „§ 18 Abs. 6 gilt auch für Verluste, die vor dem Inkrafttreten dieses Bundesgesetzes entstanden sind.“
  * § 117 Abs 6 Satz 2: „§ 18 Abs. 7 gilt erstmals für Verluste, die im Jahr 1989 entstanden sind.“
  * § 117 Abs 7 Z 1 Satz 1: „Bei der Veranlagung für die Jahre 1996 und 1997 ist ein Verlustabzug (§ 18 Abs. 6 und 7) nicht zulässig.“
  * § 117 Abs 7 Z 1 Satz 2: „In den Kalenderjahren 1989 und 1990 entstandene Verluste sind, soweit sie nicht bis zur Veranlagung 1995 abgezogen worden sind, zu je einem Fünftel bei den Veranlagungen der Jahre 1998 bis 2002 abzuziehen.“
  * § 117 Abs 7 Z 2: „In Fällen, in denen ein Verlust aus vorangegangenen Jahren von einem bei der Veranlagung für die Kalenderjahre 1996 oder 1997 zu berücksichtigenden Veräußerungs-, Aufgabe- oder Liquidationsgewinn abzuziehen wäre, kann der Steuerpflichtige beantragen, daß die steuerliche Erfassung des betreffenden Veräußerungs-, Aufgabe- oder Liquidationsgewinnes insoweit auf das Veranlagungsjahr 1998 verschoben wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 112a (0 Treffer), § 113 (0 Treffer), § 114 (0 Treffer), § 115 (0 Treffer), § 116 (0 Treffer), § 117 (0 Treffer). 0 Treffer heißt nur, dass das RIS (Justiz) unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Entscheidung abgefragt). Offene Wortlautfragen, vom Modell nicht entschieden:**

* § 116 Abs 3 Z 4: Der Relativsatz „deren Ausgabewert niedriger ist als 90% des Nennbetrages“ kann sich nur auf die vor dem Kapitalmarktgesetz ausgegebenen Schuldverschreibungen (so die grammatische Bindung) oder auf beide Gruppen beziehen; das Modell führt beide Lesarten als `Z4Lesart` und entscheidet nicht (`deckungBisEnde1995`).
* § 116 Abs 1 Satz 5 lässt den Zuschlag „um je 5% für jedes Wirtschaftsjahr ab der Bildung“ wachsen; ob das Jahr der Bildung mitzählt, sagt der Text nicht. Bei Auflösung im vierten Jahr nach der Bildung ergibt das 20 % oder 25 % (`ruecklage_beispiele`, `Zaehlung`).
* § 116 Abs 4 Z 2 Satz 1 lässt den Unterdeckungsbetrag „jährlich um 5%“ sinken; linear (5 % des ursprünglichen Betrags je Jahr) oder fortlaufend (5 % des jeweiligen Rests) kommen nach zwei Jahren zu 9 000 bzw. 9 025 von 10 000 (`minderung_lesarten`).
* § 117 Abs 6 Satz 1 spricht vom „Inkrafttreten dieses Bundesgesetzes“, ohne den Tag zu nennen; er ist ein Parameter (`verlustabzugAuchFuerAltverlust`).
* § 116 Abs 3 Z 3 bis 5 nennen keine Grundregel zur Wertpapierdeckung (sie steht in § 14 Abs 5 Z 4); das Modell antwortet außerhalb der Ausnahme mit `none`.

## Befunde

* Stichtage sind beidseitig geprüft: ein Vorgang am 31. Dezember 1988 fällt unter die Übergangsvorschrift, am 1. Jänner 1989 nicht (`afa114_beispiele`, `sonderausgaben117_beispiele`), die Wertpapierdeckung bis 31. Dezember 1995 einschließlich (`abfertigung_beispiele`).
* Der Zuschlag des § 116 Abs 1 entfällt bei Betriebsaufgabe, entgeltlicher Übertragung und Einbringung und bei freiwilliger Auflösung im Wirtschaftsjahr 1993 für 1990 und 1991 gebildete Rücklagen, nicht für 1989 oder 1992 gebildete (`ruecklage_beispiele`).
* Die Verrechnung der Rücklage folgt der Reihenfolge lit a bis d; nichts geht verloren (`verrechne_summe`); nicht verrechnete Aufwendungen der lit b und d werden Herstellungskosten (`verrechnung_beispiele`). Die Frist endet neun Jahre nach der Bildung, spätestens am 31. Dezember 1999 (`verrechnung_beispiele`).
* Das Höchstausmaß der Abfertigungsrückstellung steigt je Wirtschaftsjahr um zwei Prozentpunkte, höchstens um zehn (`abfertigung_beispiele`).
* Sonderausgaben nach § 117 Abs 2: Antrag am 6. September 1979 ergibt „zehn Jahre“, am 7. September 1979 „zehn bis fünfzehn Jahre“ und das 46. Lebensjahr (`sonderausgaben117_beispiele`).

**Annahmen:** Wirtschaftsjahre sind den Kalenderjahren gleichgesetzt (die Zählung nach Jahreszahlen). Beträge in Cent, Prozentrechnungen auf ganze Cent abgerundet. Der Beginn des Wirtschaftsjahres ist nicht gesondert modelliert, nur sein Ende (`Datum`). § 116 Abs 1 Satz 5: der Zuschlag wird als einfacher Prozentsatz des Rücklagenbetrags je Wirtschaftsjahr gerechnet (nicht verzinslich). § 116 Abs 2 Z 2 und Abs 5 Z 2 teilen sich eine Rechenfunktion (`verrechne`); die Eingaben nach lit a und d sind die um steuerfreie Subventionen verminderten Beträge (`ungedeckterAufwandCent`). Die Bestimmungen des EStG 1972 und die in § 14, § 10, § 12 und § 18 genannten Regeln stehen nicht im Modell; modelliert ist nur, was die Übergangsvorschrift selbst festlegt. Rundung des Fünftels nach § 117 Abs 7 Z 1 Satz 2: Der Text sagt nichts zur Rundung; das Modell rundet die ersten vier Fünftel ab und lässt das letzte (2002) den Rest tragen, damit nichts verloren geht (`fuenftel_summe`). Die Wertpapierdeckung nach § 116 Abs 4 Z 4 Satz 1 ist ab dem im Kalenderjahr 1991 endenden Wirtschaftsjahr gefordert; für frühere Jahre ist die Antwort `none`; dass sie danach gefordert bleibt, ist Lesart (`wertpapierdeckungGefordert`).

## Nicht modelliert

* @nicht-modelliert p116/abs1/satz1: Investitionsrücklagen bis 1993 sind in der Bilanz nach Wirtschaftsjahren aufzugliedern und gesondert auszuweisen: Ausweispflicht im Jahresabschluss ohne Betrag, Frist oder Rechenregel.
* @nicht-modelliert p116/abs2/satz1: Einleitungssatz, der die Aufzählung der Z 1 bis 3 über die bis 1995 gebildeten Mietzinsrücklagen einleitet: keine eigene Regel (der Inhalt steht in Z 1 bis 3).
* @nicht-modelliert p116/abs2/z1: Rücklagen nach § 4 Abs 7 EStG 1972 gelten als Rücklagen im Sinn des § 11 in der bis 1995 geltenden Fassung: Einordnungsvorschrift (Gleichstellung) ohne Betrag, Frist oder Rechenregel.
* @nicht-modelliert p116/abs2/z2/litd/satz3: Die Verrechnung nach lit b und d geht einer Übertragung stiller Reserven nach § 12 vor: Vorrangregel gegenüber § 12, der nicht zu diesem Paket gehört; ohne Betrag oder Frist.
* @nicht-modelliert p116/abs3/satz1: Einleitungssatz zu den Abfertigungsrückstellungen: keine eigene Regel (der Inhalt steht in Z 1 bis 6).
* @nicht-modelliert p116/abs3/z1/satz1: Abfertigungsrücklagen nach § 14 Abs 1 bis 5 EStG 1972 gelten als Abfertigungsrückstellungen im Sinn des § 14 Abs 1 bis 6: Einordnungsvorschrift (Gleichstellung) ohne Betrag, Frist oder Rechenregel.
* @nicht-modelliert p116/abs3/z1/satz2: Beträge aus Abfertigungsrücklagen, auf die Art. III BGBl. Nr. 618/1987 zutrifft, gelten als Beträge aus Abfertigungsrückstellungen: Einordnungsvorschrift (Gleichstellung) ohne Betrag, Frist oder Rechenregel.
* @nicht-modelliert p116/abs4/satz1: Einleitungssatz zur Pensionsrückstellung: keine eigene Regel (der Inhalt steht in Z 1 bis 5).
* @nicht-modelliert p116/abs4/z3: Der Bundesminister für Finanzen kann vereinfachte Berechnungen der fiktiven Neurückstellung nach anerkannten Regeln der Versicherungsmathematik durch Verordnung festlegen: Verordnungsermächtigung ohne eigene Rechenregel.
* @nicht-modelliert p116/abs5/satz1: Einleitungssatz zu den bis 1995 gebildeten steuerfreien Beträgen: keine eigene Regel (der Inhalt steht in Z 1 bis 4).
* @nicht-modelliert p116/abs5/z1: Steuerfreie Beträge nach § 28 Abs 3 EStG 1972 gelten als steuerfreie Beträge im Sinn des § 28 Abs 5 in der bis 1995 geltenden Fassung: Einordnungsvorschrift (Gleichstellung) ohne Betrag, Frist oder Rechenregel.
* @nicht-modelliert p116/abs5/z4: Die steuerfreien Beträge sind bei Erwerben von Todes wegen vom Rechtsnachfolger fortzuführen: Rechtsnachfolgeregel ohne Betrag, Frist oder Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 112a bis 117 EStG 1988 (Übergangsvorschriften zu Bewertung, Abschreibung, Rücklagen, Sonderausgaben) | `ruecklage_beispiele`, `verrechne_summe`, `abfertigung_beispiele`, `minderung_lesarten`, `sonderausgaben117_beispiele`

namespace AustrianLawLean.EStG.Uebergangsvorschriften1989

open AustrianLawLean.Grundlagen (Datum)

/-- Der Stichtag der Übergangsvorschriften zu Bewertung, Abschreibung und Rücklagen: der 1. Jänner 1989. -/
def stichtag1989 : Datum := ⟨1989, 1, 1⟩

/-- Ein Tag liegt „vor dem 1. Jänner 1989“ (der 31. Dezember 1988 ja, der 1. Jänner 1989 nicht). -/
def vorStichtag (tag : Datum) : Bool := Datum.lt tag stichtag1989

/-- Ein Tag liegt „nach dem 31. Dezember 1988“, also ab dem 1. Jänner 1989. -/
def nachEnde1988 (tag : Datum) : Bool := Datum.lt ⟨1988, 12, 31⟩ tag

/-! ## § 112a: Zuzugsbegünstigung -/

/-- § 112a: § 103 ist in der Fassung BGBl. Nr. 448/1992 weiterhin anzuwenden, wenn eine Zuzugsbegünstigung
    bereits erteilt worden ist oder wenn ihre Erteilung schriftlich in Aussicht gestellt worden ist. Sonst
    sagt § 112a nichts (`none`).
    @key p112a/t1 -/
def paragraph103AltfassungAnzuwenden (zuzugsbegunstigungErteilt schriftlichInAussichtGestellt : Bool) :
    Option Bool :=
  if zuzugsbegunstigungErteilt || schriftlichInAussichtGestellt then some true else none

theorem zuzug_beispiele :
    paragraph103AltfassungAnzuwenden true false = some true ∧ paragraph103AltfassungAnzuwenden false true = some true ∧
    paragraph103AltfassungAnzuwenden true true = some true ∧ paragraph103AltfassungAnzuwenden false false = none := by
  decide

/-! ## § 113: Bewertung -/

/-- Das Ergebnis der Bewertungsvorschrift: Ausgangspunkt sind die Wertansätze des § 6 EStG 1972. -/
inductive Wertansatz where
  | paragraph6EStG1972
  deriving DecidableEq, Repr

/-- § 113 Abs 1: Bei Wirtschaftsgütern, die bereits am Schluss des letzten vor dem 1. Jänner 1989
    abgelaufenen Wirtschaftsjahres zum Betriebsvermögen gehört haben, ist von den Wertansätzen des § 6 EStG
    1972 auszugehen. Für andere Wirtschaftsgüter sagt § 113 nichts (`none`).
    @key p113/abs1 -/
def ausgangswert (gehoerteAmSchlussDesLetztenWirtschaftsjahres : Bool) : Option Wertansatz :=
  if gehoerteAmSchlussDesLetztenWirtschaftsjahres then some .paragraph6EStG1972 else none

/-- § 113 Abs 2: Nach § 123 EStG 1972 vorgenommene Wertberichtigungen gelten „dem Grunde nach“ als solche
    nach § 6 Z 2 lit c; über die Höhe sagt Abs 2 nichts. Ergebnis: die Wertberichtigung gilt dem Grunde nach
    als solche nach lit c (`some true`) oder Abs 2 sagt nichts (`none`).
    @key p113/abs2 -/
def wertberichtigungGiltDemGrundeNach (nachParagraph123EStG1972Vorgenommen : Bool) : Option Bool :=
  if nachParagraph123EStG1972Vorgenommen then some true else none

theorem bewertung113_beispiele :
    ausgangswert true = some .paragraph6EStG1972 ∧ ausgangswert false = none ∧
    wertberichtigungGiltDemGrundeNach true = some true ∧ wertberichtigungGiltDemGrundeNach false = none := by
  decide

/-! ## § 114: Absetzung für Abnutzung -/

/-- Berechnungsmethode der Absetzung für Abnutzung. -/
inductive Afa where
  | linear
  | degressiv
  | nachLeistung
  deriving DecidableEq, Repr

/-- § 114 Abs 1: Wurde die Absetzung für Abnutzung von Wirtschaftsgütern, die in einem vor dem 1. Jänner 1989
    abgelaufenen Wirtschaftsjahr in Betrieb genommen worden sind, degressiv oder nach der Leistung berechnet,
    ist diese Berechnungsmethode weiterhin anzuwenden. Ergebnis: die bisherige Methode gilt weiter
    (`some`), oder Abs 1 sagt nichts (`none`).
    @key p114/abs1 -/
def afaMethodeWeitergeltung (wirtschaftsjahrEndeDerInbetriebnahme : Datum) (bisher : Afa) : Option Afa :=
  if vorStichtag wirtschaftsjahrEndeDerInbetriebnahme && bisher != .linear then some bisher else none

/-- § 114 Abs 2: § 8 Abs 2 ist erstmals auf Assanierungsvorgänge in Wirtschaftsjahren anzuwenden, die nach dem
    31. Dezember 1988 enden.
    @key p114/abs2 -/
def assanierungParagraph8Abs2Anwendbar (wirtschaftsjahrEnde : Datum) : Bool := nachEnde1988 wirtschaftsjahrEnde

/-- § 114 Abs 3: § 8 Abs 3 einschließlich § 6 Z 1 ist nur auf Firmenwerte anzuwenden, die nach dem
    31. Dezember 1988 entgeltlich erworben worden sind.
    @key p114/abs3 -/
def firmenwertParagraph8Abs3Anwendbar (erwerb : Datum) (entgeltlich : Bool) : Bool :=
  entgeltlich && nachEnde1988 erwerb

/-- § 114 Abs 4: Durch § 16 Abs 1 Z 8 wird gegenüber dem EStG 1972 für Wirtschaftsgüter, die vor dem
    1. Jänner 1989 angeschafft, hergestellt oder unentgeltlich erworben worden sind und dem Steuerpflichtigen
    bereits am 31. Dezember 1988 zur Erzielung von Einkünften im Sinn des § 2 Abs 3 Z 4 bis 7 gedient haben,
    weder eine neue Bemessungsgrundlage noch ein neues Wahlrecht begründet (`some false`); für andere
    Wirtschaftsgüter sagt Abs 4 nichts (`none`).
    @key p114/abs4 -/
def neueBemessungsgrundlageUndWahlrecht (erwerbVorStichtag gedientAm31Dezember1988 : Bool) : Option Bool :=
  if erwerbVorStichtag && gedientAm31Dezember1988 then some false else none

theorem afa114_beispiele :
    afaMethodeWeitergeltung ⟨1988, 12, 31⟩ .degressiv = some .degressiv ∧
    afaMethodeWeitergeltung ⟨1988, 12, 31⟩ .nachLeistung = some .nachLeistung ∧
    afaMethodeWeitergeltung ⟨1988, 12, 31⟩ .linear = none ∧
    afaMethodeWeitergeltung ⟨1989, 1, 1⟩ .degressiv = none ∧
    assanierungParagraph8Abs2Anwendbar ⟨1988, 12, 31⟩ = false ∧ assanierungParagraph8Abs2Anwendbar ⟨1989, 1, 1⟩ = true ∧
    firmenwertParagraph8Abs3Anwendbar ⟨1988, 12, 31⟩ true = false ∧
    firmenwertParagraph8Abs3Anwendbar ⟨1989, 1, 1⟩ true = true ∧ firmenwertParagraph8Abs3Anwendbar ⟨1989, 1, 1⟩ false = false ∧
    neueBemessungsgrundlageUndWahlrecht true true = some false ∧ neueBemessungsgrundlageUndWahlrecht true false = none ∧
    neueBemessungsgrundlageUndWahlrecht false true = none := by
  decide

/-! ## § 115: Vorzeitige Abschreibung -/

/-- § 115 Abs 1: Bei Wirtschaftsgütern, die bis zum Schluss des letzten vor dem 1. Jänner 1989 abgelaufenen
    Wirtschaftsjahres noch nicht zur Gänze vorzeitig abgeschrieben worden sind, sind die restlichen
    Abschreibungen der bis zu diesem Zeitpunkt angefallenen Anschaffungs-, Herstellungs- oder
    Teilherstellungskosten nach den angeführten Bestimmungen vorzunehmen: der Rest ist der angefallene Betrag
    abzüglich des schon vorzeitig abgeschriebenen.
    @key p115/abs1 -/
def restlicheVorzeitigeAbschreibungCent (angefallenCent bereitsAbgeschriebenCent : Nat) : Nat :=
  angefallenCent - bereitsAbgeschriebenCent

/-- § 115 Abs 2: Wurden vorzeitige Abschreibungen von Teilherstellungskosten vorgenommen, die bis zum Schluss
    des letzten vor dem 1. Jänner 1989 abgelaufenen Wirtschaftsjahres angefallen sind, so kann von den
    restlichen Teilherstellungskosten ein Investitionsfreibetrag geltend gemacht werden: die Bemessungsgrundlage
    sind die restlichen Teilherstellungskosten (der Satz des Freibetrags steht nicht in § 115). Sonst `none`.
    @key p115/abs2 -/
def freibetragBemessungCent (vorzeitigeAbschreibungVorgenommen : Bool) (restlicheTeilherstellungskostenCent : Nat) :
    Option Nat :=
  if vorzeitigeAbschreibungVorgenommen then some restlicheTeilherstellungskostenCent else none

theorem vorzeitig115_beispiele :
    restlicheVorzeitigeAbschreibungCent 1000 400 = 600 ∧ restlicheVorzeitigeAbschreibungCent 1000 1000 = 0 ∧
    restlicheVorzeitigeAbschreibungCent 1000 1200 = 0 ∧ restlicheVorzeitigeAbschreibungCent 1000 0 = 1000 ∧
    freibetragBemessungCent true 700 = some 700 ∧ freibetragBemessungCent false 700 = none := by
  decide

/-! ## § 116 Abs 1: Investitionsrücklagen -/

/-- Anlass der Auflösung einer Investitionsrücklage. -/
inductive Aufloesungsanlass where
  /-- Nicht bestimmungsgemäß verwendet, im vierten Wirtschaftsjahr nach der Bildung aufzulösen (Satz 3). -/
  | vierterJahr
  /-- Freiwillige vorherige Auflösung (Satz 4). -/
  | freiwillig
  /-- Betriebsaufgabe (Satz 6). -/
  | betriebsaufgabe
  /-- Entgeltliche Übertragung eines Betriebes, Teilbetriebes oder Mitunternehmeranteiles (Satz 6). -/
  | entgeltlicheUebertragung
  /-- Einbringung in eine Körperschaft (Satz 6). -/
  | einbringung
  deriving DecidableEq, Repr

/-- Wie die Wirtschaftsjahre „ab der Bildung“ gezählt werden (Satz 5): ohne oder mit dem Jahr der Bildung. -/
inductive Zaehlung where
  | ohneBildungsjahr
  | mitBildungsjahr
  deriving DecidableEq, Repr

/-- § 116 Abs 1 Satz 2: Die Rücklage wird gegen den Betrag aufgelöst, der als Investitionsfreibetrag
    gewinnmindernd in Anspruch genommen werden könnte (bestimmungsgemäße Verwendung), höchstens in Höhe der
    Rücklage.
    @key p116/abs1/satz2 -/
def bestimmungsgemaesseVerwendungCent (ruecklageCent moeglicherFreibetragCent : Nat) : Nat :=
  min ruecklageCent moeglicherFreibetragCent

/-- § 116 Abs 1 Satz 3: Nicht bestimmungsgemäß verwendete Rücklagenteile sind im vierten Wirtschaftsjahr
    nach der Bildung gewinnerhöhend aufzulösen: das Jahr der Pflichtauflösung (Wirtschaftsjahr gleich
    Kalenderjahr gesetzt).
    @key p116/abs1/satz3 -/
def aufloesungsjahr (bildungsjahr : Nat) : Nat := bildungsjahr + 4

/-- Der nicht verwendete Teil der Rücklage. -/
def nichtVerwendetCent (ruecklageCent verwendetCent : Nat) : Nat := ruecklageCent - verwendetCent

/-- § 116 Abs 1 Satz 4: Die Rücklage kann auch freiwillig vorher gewinnerhöhend aufgelöst werden: vor dem
    Jahr der Pflichtauflösung.
    @key p116/abs1/satz4 -/
def freiwilligeAufloesungMoeglich (bildungsjahr aufloesungsjahrGewaehlt : Nat) : Bool :=
  aufloesungsjahrGewaehlt < aufloesungsjahr bildungsjahr

/-- Anzahl der Wirtschaftsjahre für den Zuschlag (Satz 5), je nach Zählung. -/
def zuschlagJahre (z : Zaehlung) (bildungsjahr aufloesungsjahrTatsaechlich : Nat) : Nat :=
  match z with
  | .ohneBildungsjahr => aufloesungsjahrTatsaechlich - bildungsjahr
  | .mitBildungsjahr => aufloesungsjahrTatsaechlich - bildungsjahr + 1

/-- § 116 Abs 1 Satz 6 und 7: Der Zuschlag entfällt bei der Auflösung anlässlich der Betriebsaufgabe, der
    entgeltlichen Übertragung eines Betriebes, Teilbetriebes oder Mitunternehmeranteiles sowie der
    Einbringung in eine Körperschaft (Satz 6) und im Wirtschaftsjahr 1993 bei freiwilliger Auflösung von
    Rücklagen, die in den Wirtschaftsjahren 1990 bis 1991 gebildet worden sind (Satz 7).
    @key p116/abs1/satz6, p116/abs1/satz7 -/
def zuschlagEntfaellt (anlass : Aufloesungsanlass) (bildungsjahr aufloesungsjahrTatsaechlich : Nat) : Bool :=
  match anlass with
  | .betriebsaufgabe => true
  | .entgeltlicheUebertragung => true
  | .einbringung => true
  | .freiwillig => aufloesungsjahrTatsaechlich == 1993 && 1990 ≤ bildungsjahr && bildungsjahr ≤ 1991
  | .vierterJahr => false

/-- § 116 Abs 1 Satz 5: Der gewinnerhöhend aufgelöste Betrag erhöht sich um je 5 % (des Rücklagenbetrags) für
    jedes Wirtschaftsjahr ab der Bildung (Zuschlag), auf ganze Cent abgerundet, außer der Zuschlag entfällt.
    @key p116/abs1/satz5 -/
def aufloesungsbetragCent (z : Zaehlung) (anlass : Aufloesungsanlass) (betragCent bildungsjahr aufloesungsjahrTatsaechlich : Nat) :
    Nat :=
  if zuschlagEntfaellt anlass bildungsjahr aufloesungsjahrTatsaechlich then betragCent
  else betragCent + betragCent * 5 * zuschlagJahre z bildungsjahr aufloesungsjahrTatsaechlich / 100

theorem ruecklage_beispiele :
    bestimmungsgemaesseVerwendungCent 1000 400 = 400 ∧ bestimmungsgemaesseVerwendungCent 1000 1500 = 1000 ∧
    aufloesungsjahr 1991 = 1995 ∧ nichtVerwendetCent 1000 400 = 600 ∧ nichtVerwendetCent 1000 1000 = 0 ∧
    freiwilligeAufloesungMoeglich 1991 1994 = true ∧ freiwilligeAufloesungMoeglich 1991 1995 = false ∧
    zuschlagJahre .ohneBildungsjahr 1991 1995 = 4 ∧ zuschlagJahre .mitBildungsjahr 1991 1995 = 5 ∧
    zuschlagEntfaellt .betriebsaufgabe 1991 1995 = true ∧ zuschlagEntfaellt .entgeltlicheUebertragung 1991 1995 = true ∧
    zuschlagEntfaellt .einbringung 1991 1995 = true ∧ zuschlagEntfaellt .vierterJahr 1991 1995 = false ∧
    zuschlagEntfaellt .freiwillig 1991 1993 = true ∧ zuschlagEntfaellt .freiwillig 1990 1993 = true ∧
    zuschlagEntfaellt .freiwillig 1989 1993 = false ∧ zuschlagEntfaellt .freiwillig 1992 1993 = false ∧
    zuschlagEntfaellt .freiwillig 1991 1992 = false ∧ zuschlagEntfaellt .freiwillig 1991 1994 = false ∧
    aufloesungsbetragCent .ohneBildungsjahr .vierterJahr 10000 1991 1995 = 12000 ∧
    aufloesungsbetragCent .mitBildungsjahr .vierterJahr 10000 1991 1995 = 12500 ∧
    aufloesungsbetragCent .ohneBildungsjahr .betriebsaufgabe 10000 1991 1995 = 10000 ∧
    aufloesungsbetragCent .ohneBildungsjahr .freiwillig 10000 1990 1993 = 10000 ∧
    aufloesungsbetragCent .ohneBildungsjahr .freiwillig 10000 1992 1993 = 10500 ∧
    aufloesungsbetragCent .ohneBildungsjahr .vierterJahr 19 1991 1995 = 22 := by
  decide

/-! ## § 116 Abs 2 und 5: Verrechnung von Mietzinsrücklagen und steuerfreien Beträgen -/

/-- Art der Einkünfte, bei denen die Rücklage bzw. der steuerfreie Betrag verrechnet wird: Abs 2 betrifft
    Betriebsausgaben und Betriebseinnahmen (Mietzinsrücklagen), Abs 5 Werbungskosten und Einnahmen
    (steuerfreie Beträge nach § 28 Abs 5 alt). -/
inductive Einkunftsart where
  /-- Betrieb (Abs 2). -/
  | betrieb
  /-- Vermietung und Verpachtung (Abs 5). -/
  | vermietung
  deriving DecidableEq, Repr

/-- Aufwendungen, soweit sie nicht durch steuerfreie Subventionen gedeckt sind (Z 2 lit a, b und d). -/
def ungedeckterAufwandCent (aufwandCent subventionenCent : Nat) : Nat := aufwandCent - subventionenCent

/-- § 116 Abs 2 Z 2 lit c und Abs 5 Z 2 lit c: Verluste, die sich ergeben, falls die mit dem Grundstück
    (Gebäude) im wirtschaftlichen Zusammenhang stehenden Betriebsausgaben (bzw. Werbungskosten) die nach
    mietrechtlichen Vorschriften verrechnungspflichtigen Einnahmen sowie die zur Deckung von Aufwendungen
    nach § 10 MRG vereinnahmten Beträge übersteigen; Betriebskosten und laufende öffentliche Abgaben bleiben
    auf beiden Seiten außer Ansatz (Satz 2). Ein Überschuss der Einnahmen ist kein Verlust (0).
    @key p116/abs2/z2/litc/satz1, p116/abs2/z2/litc/satz2, p116/abs5/z2/litc/satz1, p116/abs5/z2/litc/satz2 -/
def verlustLitCCent (ausgabenCent betriebskostenInAusgabenCent einnahmenCent betriebskostenInEinnahmenCent
    paragraph10BetraegeCent : Nat) : Nat :=
  (ausgabenCent - betriebskostenInAusgabenCent) -
    ((einnahmenCent - betriebskostenInEinnahmenCent) + paragraph10BetraegeCent)

/-- Die vier Aufwandsgruppen der Reihenfolge nach Abs 2 Z 2 und Abs 5 Z 2: lit a Instandsetzung, lit b
    Aufwendungen nach §§ 3 bis 5 MRG in Gebäuden mit Hauptmietzinsverwendung (Herstellungsaufwand), lit c
    Verluste, lit d Aufwendungen in anderen Gebäuden (Instandsetzung oder Herstellung). -/
structure Aufwandsgruppen where
  litA : Nat
  litB : Nat
  litC : Nat
  litD : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Verrechnung. -/
structure Verrechnungsergebnis where
  /-- Verrechnet in lit a bis d. -/
  verrechnet : Aufwandsgruppen
  /-- Nicht verrechnete Aufwendungen der lit b und d: als Herstellungskosten anzusetzen. -/
  herstellungskosten : Nat
  /-- Nicht verrechneter Rest der Rücklage: zum Ende der Frist aufzulösen (Z 3). -/
  aufzuloesenderRest : Nat
  deriving DecidableEq, Repr

/-- § 116 Abs 2 Z 2 und Z 3 sowie Abs 5 Z 2 und Z 3: Die Rücklage wird in der Reihenfolge lit a, b, c, d mit
    den Aufwendungen verrechnet (jeweils höchstens bis zur Höhe des Aufwands bzw. der Rücklage). Soweit nach
    Verrechnung Aufwendungen der lit b und d verbleiben, sind sie als Herstellungskosten anzusetzen
    (lit d Satz 2); der nicht verrechnete Rest wird aufgelöst (Z 3).
    @key p116/abs2/z2/lita, p116/abs2/z2/litb, p116/abs2/z2/litd/satz1, p116/abs2/z2/litd/satz2, p116/abs5/z2/lita, p116/abs5/z2/litb, p116/abs5/z2/litd/satz1, p116/abs5/z2/litd/satz2 -/
def verrechne (ruecklageCent : Nat) (a : Aufwandsgruppen) : Verrechnungsergebnis :=
  let xa := min ruecklageCent a.litA
  let xb := min (ruecklageCent - xa) a.litB
  let xc := min (ruecklageCent - xa - xb) a.litC
  let xd := min (ruecklageCent - xa - xb - xc) a.litD
  { verrechnet := ⟨xa, xb, xc, xd⟩
    herstellungskosten := (a.litB - xb) + (a.litD - xd)
    aufzuloesenderRest := ruecklageCent - xa - xb - xc - xd }

/-- Wie der nicht verrechnete Rest aufgelöst wird: bei Mietzinsrücklagen (Abs 2 Z 3) gewinnerhöhend, bei
    steuerfreien Beträgen aus Vermietung und Verpachtung (Abs 5 Z 3) einnahmenerhöhend. -/
inductive Aufloesungswirkung where
  | gewinnerhoehend
  | einnahmenerhoehend
  deriving DecidableEq, Repr

/-- Die Wirkung der Auflösung des Restes zum Ende der Frist.
    @key p116/abs2/z3, p116/abs5/z3 -/
def aufloesungswirkung : Einkunftsart → Aufloesungswirkung
  | .betrieb => .gewinnerhoehend
  | .vermietung => .einnahmenerhoehend

/-- Ende der Frist für die Verrechnung: innerhalb von neun Jahren nach der Bildung, längstens bis zum
    31. Dezember 1999 (das frühere der beiden Daten).
    @key p116/abs2/z2/satz1, p116/abs5/z2/satz1 -/
def verrechnungsfristEnde (bildung : Datum) : Datum :=
  let neunJahre := Datum.plusJahre bildung 9
  if Datum.le neunJahre ⟨1999, 12, 31⟩ then neunJahre else ⟨1999, 12, 31⟩

theorem verrechnung_beispiele :
    verlustLitCCent 1000 100 600 50 100 = 250 ∧ verlustLitCCent 1000 100 600 50 350 = 0 ∧
    verlustLitCCent 1000 100 600 50 349 = 1 ∧ verlustLitCCent 100 100 600 50 0 = 0 ∧
    verlustLitCCent 1000 0 0 0 0 = 1000 ∧ verlustLitCCent 1000 0 400 100 0 = 700 ∧
    ungedeckterAufwandCent 500 200 = 300 ∧ ungedeckterAufwandCent 200 500 = 0 ∧
    verrechne 1000 ⟨300, 200, 100, 150⟩ = ⟨⟨300, 200, 100, 150⟩, 0, 250⟩ ∧
    verrechne 400 ⟨300, 200, 100, 150⟩ = ⟨⟨300, 100, 0, 0⟩, 250, 0⟩ ∧
    verrechne 0 ⟨300, 200, 100, 150⟩ = ⟨⟨0, 0, 0, 0⟩, 350, 0⟩ ∧
    verrechne 650 ⟨300, 200, 100, 150⟩ = ⟨⟨300, 200, 100, 50⟩, 100, 0⟩ ∧
    aufloesungswirkung .betrieb = .gewinnerhoehend ∧ aufloesungswirkung .vermietung = .einnahmenerhoehend ∧
    verrechnungsfristEnde ⟨1991, 5, 5⟩ = ⟨1999, 12, 31⟩ ∧ verrechnungsfristEnde ⟨1990, 12, 31⟩ = ⟨1999, 12, 31⟩ ∧
    verrechnungsfristEnde ⟨1988, 3, 1⟩ = ⟨1997, 3, 1⟩ ∧ verrechnungsfristEnde ⟨1991, 1, 1⟩ = ⟨1999, 12, 31⟩ ∧ verrechnungsfristEnde ⟨1990, 12, 31⟩ = ⟨1999, 12, 31⟩ ∧ verrechnungsfristEnde ⟨1990, 12, 30⟩ = ⟨1999, 12, 30⟩ := by
  decide

/-- Die Verrechnung verteilt die Rücklage vollständig: Verrechnetes und aufzulösender Rest ergeben die
    Rücklage, soweit die Aufwendungen sie nicht übersteigen. -/
theorem verrechne_summe (r : Nat) (a : Aufwandsgruppen) :
    (verrechne r a).verrechnet.litA + (verrechne r a).verrechnet.litB + (verrechne r a).verrechnet.litC +
      (verrechne r a).verrechnet.litD + (verrechne r a).aufzuloesenderRest = r := by
  unfold verrechne
  simp only
  omega

/-! ## § 116 Abs 3: Abfertigungsrückstellungen -/

/-- § 116 Abs 3 Z 2: Bei Abfertigungsrückstellungen für Arbeitnehmer, die am Ende des Wirtschaftsjahres das
    50. Lebensjahr vollendet haben, erhöht sich das prozentuelle Höchstausmaß nach § 14 Abs 1 erster Satz für
    jedes Wirtschaftsjahr, das nach dem 31. Dezember 1993 endet, um zwei Prozentpunkte, höchstens jedoch um
    10 Prozentpunkte (Wirtschaftsjahr gleich Kalenderjahr: das Wirtschaftsjahr 1994 ist das erste).
    @key p116/abs3/z2 -/
def hoechstausmassErhoehung (alterAmEnde : Nat) (wirtschaftsjahrEndeJahr : Nat) : Nat :=
  if 50 ≤ alterAmEnde then min 10 (2 * (wirtschaftsjahrEndeJahr - 1993)) else 0

/-- Wie der Relativsatz „deren Ausgabewert niedriger ist als 90% des Nennbetrages“ in Z 4 gelesen wird: nur
    auf die vor dem Inkrafttreten des Kapitalmarktgesetzes ausgegebenen Schuldverschreibungen (zweite Gruppe,
    so die grammatische Bindung) oder auf beide Gruppen. -/
inductive Z4Lesart where
  | nurZweiteGruppe
  | beideGruppen
  deriving DecidableEq, Repr

/-- Schuldverschreibungen und Fondsanteile, die abweichend noch bis zum 31. Dezember 1995 zur
    Wertpapierdeckung herangezogen werden dürfen (Z 3 bis 5). -/
inductive Deckungswert where
  /-- Z 3: Schuldverschreibungen mit Ausgabewert unter 90 % des Nennbetrages (abweichend von § 14 Abs 5 Z 4
      lit a). -/
  | schuldverschreibung
  /-- Z 4, erste Gruppe: unter § 3 Abs 1 Z 10 Kapitalmarktgesetz fallende Schuldverschreibungen (abweichend
      von lit b). -/
  | schuldverschreibungKapitalmarktgesetz
  /-- Z 4, zweite Gruppe: vor dem Inkrafttreten des Kapitalmarktgesetzes ausgegebene Schuldverschreibungen mit
      Ausgabewert unter 90 %. -/
  | schuldverschreibungVorKapitalmarktgesetz
  /-- Z 5: Anteilscheine an Kapitalanlagefonds, die ganz oder teilweise aus Wertpapieren der in Z 3 und 4
      genannten Art bestehen (abweichend von lit e); der Wert gibt an, ob das zutrifft. -/
  | fondsanteil (enthaeltWertpapiereAusZ3Z4 : Bool)

/-- Der Ausgabewert liegt „niedriger als 90 %“ des Nennbetrages (genau 90 % nicht). -/
def unterNeunzigProzent (ausgabewertCent nennbetragCent : Nat) : Bool := 100 * ausgabewertCent < 90 * nennbetragCent

/-- § 116 Abs 3 Z 3 bis 5: Solche Wertpapiere dürfen noch bis 31. Dezember 1995 (einschließlich) zur
    Wertpapierdeckung herangezogen werden (`some true`). Für andere Wertpapiere und für spätere Tage sagen
    Z 3 bis 5 nichts (`none`; die Grundregel steht in § 14 Abs 5 Z 4).
    @key p116/abs3/z3, p116/abs3/z4, p116/abs3/z5 -/
def deckungBisEnde1995 (l : Z4Lesart) (w : Deckungswert) (ausgabewertCent nennbetragCent : Nat) (tag : Datum) : Option Bool :=
  let betrifft : Bool :=
    match w with
    | .schuldverschreibung => unterNeunzigProzent ausgabewertCent nennbetragCent
    | .schuldverschreibungKapitalmarktgesetz =>
      match l with
      | .nurZweiteGruppe => true
      | .beideGruppen => unterNeunzigProzent ausgabewertCent nennbetragCent
    | .schuldverschreibungVorKapitalmarktgesetz => unterNeunzigProzent ausgabewertCent nennbetragCent
    | .fondsanteil e => e
  if betrifft && Datum.le tag ⟨1995, 12, 31⟩ then some true else none

/-- § 116 Abs 3 Z 6: § 14 Abs 5 Z 4 lit e in der Fassung BGBl. I Nr. 9/1998 gilt erstmals für die
    Wertpapierdeckung zum 31. Dezember 1997.
    @key p116/abs3/z6 -/
def litEFassung1998Anwendbar (deckungsstichtag : Datum) : Bool := Datum.le ⟨1997, 12, 31⟩ deckungsstichtag

theorem abfertigung_beispiele :
    hoechstausmassErhoehung 50 1994 = 2 ∧ hoechstausmassErhoehung 49 1994 = 0 ∧ hoechstausmassErhoehung 50 1993 = 0 ∧
    hoechstausmassErhoehung 60 1997 = 8 ∧ hoechstausmassErhoehung 60 1998 = 10 ∧ hoechstausmassErhoehung 60 2005 = 10 ∧
    unterNeunzigProzent 89 100 = true ∧ unterNeunzigProzent 89 99 = true ∧ unterNeunzigProzent 90 100 = false ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibung 89 100 ⟨1995, 12, 31⟩ = some true ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibung 89 100 ⟨1996, 1, 1⟩ = none ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibung 90 100 ⟨1995, 1, 1⟩ = none ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibungKapitalmarktgesetz 80 100 ⟨1994, 1, 1⟩ = some true ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibungKapitalmarktgesetz 95 100 ⟨1994, 1, 1⟩ = none ∧
    deckungBisEnde1995 .nurZweiteGruppe .schuldverschreibungKapitalmarktgesetz 95 100 ⟨1994, 1, 1⟩ = some true ∧
    deckungBisEnde1995 .nurZweiteGruppe .schuldverschreibungKapitalmarktgesetz 95 100 ⟨1996, 1, 1⟩ = none ∧
    deckungBisEnde1995 .nurZweiteGruppe .schuldverschreibungVorKapitalmarktgesetz 95 100 ⟨1994, 1, 1⟩ = none ∧
    deckungBisEnde1995 .nurZweiteGruppe .schuldverschreibungVorKapitalmarktgesetz 80 100 ⟨1994, 1, 1⟩ = some true ∧
    deckungBisEnde1995 .beideGruppen .schuldverschreibungVorKapitalmarktgesetz 80 100 ⟨1996, 1, 1⟩ = none ∧
    deckungBisEnde1995 .beideGruppen (.fondsanteil true) 0 0 ⟨1995, 6, 1⟩ = some true ∧
    deckungBisEnde1995 .beideGruppen (.fondsanteil false) 0 0 ⟨1995, 6, 1⟩ = none ∧
    deckungBisEnde1995 .beideGruppen (.fondsanteil true) 0 0 ⟨1996, 1, 1⟩ = none ∧
    litEFassung1998Anwendbar ⟨1997, 12, 31⟩ = true ∧ litEFassung1998Anwendbar ⟨1997, 12, 30⟩ = false := by
  decide

/-! ## § 116 Abs 4: Pensionsrückstellung -/

/-- § 116 Abs 4 Z 1: Auf Rückstellungen für Wirtschaftsjahre, die vor dem 1. Jänner 1990 enden, sind abweichend
    von § 125 Z 1 noch die Bestimmungen des EStG 1972 (mit dem 2. Abgabenänderungsgesetz 1977) anzuwenden.
    @key p116/abs4/z1 -/
def pensionsrueckstellungAltrecht (wirtschaftsjahrEnde : Datum) : Bool := Datum.lt wirtschaftsjahrEnde ⟨1990, 1, 1⟩

/-- Wie der Unterdeckungsbetrag „jährlich um 5 %“ vermindert wird: linear (5 % des ursprünglichen Betrags je
    Jahr) oder fortlaufend (5 % des jeweils verbleibenden Betrags). -/
inductive Minderung where
  | linear
  | fortlaufend
  deriving DecidableEq, Repr

/-- § 116 Abs 4 Z 2 Satz 2: Der Unterdeckungsbetrag ist der Unterschied zwischen der fiktiven Neurückstellung
    und der Altrückstellung (kein Unterdeckungsbetrag, wenn die Altrückstellung nicht kleiner ist: Satz 1
    verlangt, dass die fiktive Neurückstellung sie übersteigt).
    @key p116/abs4/z2/satz2 -/
def unterdeckungsbetragCent (fiktiveNeurueckstellungCent altrueckstellungCent : Nat) : Nat :=
  fiktiveNeurueckstellungCent - altrueckstellungCent

/-- § 116 Abs 4 Z 2 Satz 1: Der Unterdeckungsbetrag ist seit dem Bilanzstichtag jährlich um 5 % vermindert
    (nach `n` Jahren), ganzzahlig abgerundet; nach 20 Jahren ist er bei linearer Lesart null.
    @key p116/abs4/z2/satz1 -/
def verminderterUnterdeckungsbetragCent (m : Minderung) (unterdeckungCent jahre : Nat) : Nat :=
  match m with
  | .linear => unterdeckungCent * (100 - min 100 (5 * jahre)) / 100
  | .fortlaufend => unterdeckungCent * 95 ^ jahre / 100 ^ jahre

/-- Die steuerlich maßgebende Rückstellung: die Rückstellung nach § 14 abzüglich des (verminderten)
    Unterdeckungsbetrages.
    @key p116/abs4/z2/satz1 -/
def massgebendeRueckstellungCent (rueckstellungNach14Cent verminderterUnterdeckungCent : Nat) : Nat :=
  rueckstellungNach14Cent - verminderterUnterdeckungCent

/-- § 116 Abs 4 Z 2 Satz 3: Vermindert sich die nach § 14 berechnete Rückstellung gegenüber der des
    Vorjahres, vermindert sich der Unterdeckungsbetrag im gleichen Verhältnis (abgerundet); bei gleich
    bleibender oder steigender Rückstellung bleibt er (der Text nennt nur die Verminderung).
    @key p116/abs4/z2/satz3 -/
def unterdeckungNachRueckgangCent (unterdeckungCent rueckstellungVorjahrCent rueckstellungCent : Nat) : Nat :=
  if rueckstellungCent < rueckstellungVorjahrCent then unterdeckungCent * rueckstellungCent / rueckstellungVorjahrCent
  else unterdeckungCent

/-- § 116 Abs 4 Z 4 Satz 1: Die Wertpapierdeckung muss erstmalig am Schluss des im Kalenderjahr 1991
    endenden Wirtschaftsjahres gegeben sein: ab diesem Stichtag ist sie gefordert (`some true`; Lesart: sie
    bleibt es danach), für frühere Wirtschaftsjahre sagt Satz 1 nichts (`none`).
    @key p116/abs4/z4/satz1 -/
def wertpapierdeckungGefordert (wirtschaftsjahrEnde : Datum) : Option Bool :=
  if 1991 ≤ wirtschaftsjahrEnde.jahr then some true else none

/-- § 116 Abs 4 Z 4 Satz 2 und 3: Abweichend von § 14 Abs 7 Z 7 ist das Ausmaß von 50 % auf 20
    Wirtschaftsjahre gleichmäßig verteilt zu erreichen (2,5 Prozentpunkte je Wirtschaftsjahr, in Basispunkten
    250 je Jahr, höchstens 5000); ein vor der Aufhebung schon erreichtes Ausmaß ist Ausgangspunkt der
    weiteren Erhöhung.
    @key p116/abs4/z4/satz2, p116/abs4/z4/satz3 -/
def deckungsausmassBp (bereitsErreichtBp jahreSeitAusgangspunkt : Nat) : Nat :=
  min 5000 (bereitsErreichtBp + 250 * jahreSeitAusgangspunkt)

/-- § 116 Abs 4 Z 5: In den Fällen des § 14 Abs 9 ist die steuerlich maßgebende Rückstellung in der Höhe
    anzusetzen, in der sie sich beim früheren Arbeitgeber (Vertragspartner) unter Berücksichtigung einer
    gleichen Pensionszusage nach Z 2 ergeben hätte.
    @key p116/abs4/z5 -/
def rueckstellungBeiUebernahmeCent (fallParagraph14Abs9 : Bool) (beimFruehrerenArbeitgeberCent : Nat) : Option Nat :=
  if fallParagraph14Abs9 then some beimFruehrerenArbeitgeberCent else none

theorem pension_beispiele :
    pensionsrueckstellungAltrecht ⟨1989, 12, 31⟩ = true ∧ pensionsrueckstellungAltrecht ⟨1990, 1, 1⟩ = false ∧
    unterdeckungsbetragCent 1000 400 = 600 ∧ unterdeckungsbetragCent 400 1000 = 0 ∧
    verminderterUnterdeckungsbetragCent .linear 10000 0 = 10000 ∧ verminderterUnterdeckungsbetragCent .linear 10000 2 = 9000 ∧
    verminderterUnterdeckungsbetragCent .linear 10000 20 = 0 ∧ verminderterUnterdeckungsbetragCent .linear 10000 25 = 0 ∧
    verminderterUnterdeckungsbetragCent .linear 10000 19 = 500 ∧
    verminderterUnterdeckungsbetragCent .fortlaufend 10000 0 = 10000 ∧
    verminderterUnterdeckungsbetragCent .fortlaufend 10000 2 = 9025 ∧
    verminderterUnterdeckungsbetragCent .fortlaufend 10000 1 = 9500 ∧
    massgebendeRueckstellungCent 5000 1000 = 4000 ∧ massgebendeRueckstellungCent 500 1000 = 0 ∧
    unterdeckungNachRueckgangCent 1000 200 100 = 500 ∧ unterdeckungNachRueckgangCent 1000 200 200 = 1000 ∧
    unterdeckungNachRueckgangCent 1000 200 300 = 1000 ∧ unterdeckungNachRueckgangCent 1000 200 0 = 0 ∧ unterdeckungNachRueckgangCent 1000 0 0 = 1000 ∧
    wertpapierdeckungGefordert ⟨1991, 12, 31⟩ = some true ∧ wertpapierdeckungGefordert ⟨1992, 1, 1⟩ = some true ∧
    wertpapierdeckungGefordert ⟨1990, 12, 31⟩ = none ∧
    deckungsausmassBp 0 1 = 250 ∧ deckungsausmassBp 0 20 = 5000 ∧ deckungsausmassBp 0 21 = 5000 ∧
    deckungsausmassBp 1000 2 = 1500 ∧ deckungsausmassBp 4900 1 = 5000 ∧
    rueckstellungBeiUebernahmeCent true 700 = some 700 ∧ rueckstellungBeiUebernahmeCent false 700 = none := by
  decide

/-- Die beiden Lesarten der jährlichen Minderung um 5 % kommen nach zwei Jahren zu verschiedenen Beträgen
    (linear 9 000, fortlaufend 9 025 von 10 000); nach einem Jahr stimmen sie überein. -/
theorem minderung_lesarten :
    verminderterUnterdeckungsbetragCent .linear 10000 1 = verminderterUnterdeckungsbetragCent .fortlaufend 10000 1 ∧
    verminderterUnterdeckungsbetragCent .linear 10000 2 ≠ verminderterUnterdeckungsbetragCent .fortlaufend 10000 2 := by
  decide

/-! ## § 117: Sonderausgaben -/

/-- § 117 Abs 1: Der dritte Satz des § 18 Abs 1 Z 2 ist hinsichtlich der für den Fall des Ablebens zu
    vereinbarenden Versicherungssumme auf Versicherungsverträge anzuwenden, die nach dem 31. Dezember 1988
    abgeschlossen wurden.
    @key p117/abs1 -/
def dritterSatzAnzuwenden (vertragsabschluss : Datum) : Bool := nachEnde1988 vertragsabschluss

/-- § 117 Abs 2 Satz 1 und Z 1, Z 2: Für Versicherungsverträge, die vor dem 1. Jänner 1989 abgeschlossen
    worden sind, treten an die Stelle der im § 18 Abs 1 Z 2 und Abs 4 Z 1 genannten Zeiträume von zehn bis
    zwanzig Jahren: zehn Jahre, wenn der Antrag auf Vertragsabschluss vor dem 7. September 1979 gestellt wurde
    (Z 1), sonst zehn bis fünfzehn Jahre (Z 2, Antrag nach dem 6. September 1979). Ergebnis: Mindest- und
    Höchstzeitraum in Jahren; bei Abschluss ab 1989 sagt Abs 2 nichts (`none`).
    @key p117/abs2/satz1, p117/abs2/z1/satz1, p117/abs2/z2/satz1 -/
def zeitraumJahre (vertragsabschluss antrag : Datum) : Option (Nat × Nat) :=
  if !vorStichtag vertragsabschluss then none
  else if Datum.lt antrag ⟨1979, 9, 7⟩ then some (10, 10)
  else some (10, 15)

/-- § 117 Abs 2 Z 2 Satz 2: Bei Verträgen mit Antrag nach dem 6. September 1979 tritt an die Stelle des in
    § 18 Abs 1 Z 2 und Abs 4 Z 1 genannten 41. Lebensjahres das 46. Lebensjahr. Für andere Verträge sagt
    Z 2 Satz 2 nichts (`none`).
    @key p117/abs2/z2/satz2 -/
def lebensjahrGrenze (vertragsabschluss antrag : Datum) : Option Nat :=
  if vorStichtag vertragsabschluss && !Datum.lt antrag ⟨1979, 9, 7⟩ then some 46 else none

/-- § 117 Abs 2 Z 1 Satz 2: Für Verträge mit Antrag vor dem 7. September 1979 ist § 18 Abs 4 Z 1 hinsichtlich
    der Vorauszahlung und Verpfändung nicht anzuwenden (`some false`); sonst sagt Z 1 Satz 2 nichts.
    @key p117/abs2/z1/satz2 -/
def vorauszahlungVerpfaendungAbs4Z1Anzuwenden (vertragsabschluss antrag : Datum) : Option Bool :=
  if vorStichtag vertragsabschluss && Datum.lt antrag ⟨1979, 9, 7⟩ then some false else none

/-- § 117 Abs 3: Wurden für Beiträge im Sinn des § 18 Abs 1 Z 2 vor dem 1. Jänner 1989 anstelle des
    geleisteten Einmalbetrages Teilbeträge (Zehntel, Zwanzigstel) als Sonderausgaben in Anspruch genommen, so
    können die restlichen Teilbeträge auch nach dem 31. Dezember 1988 nach Maßgabe des § 18 Abs 3 Z 2 in
    Anspruch genommen werden: der Rest ist der Einmalbetrag abzüglich der bisher abgezogenen Teile.
    @key p117/abs3 -/
def restlicheTeilbetraegeCent (einmalbetragCent bisherInAnspruchCent : Nat) : Nat := einmalbetragCent - bisherInAnspruchCent

/-- § 117 Abs 4: Eine Nachversteuerung von Beträgen im Sinn des § 18 Abs 1 Z 3 lit a EStG 1972, die vor dem
    1. Jänner 1982 geleistet wurden, hat wegen Unterschreitens der achtjährigen Bindungsfrist nicht zu
    erfolgen (`some false`); für spätere Leistungen sagt Abs 4 nichts (`none`).
    @key p117/abs4 -/
def nachversteuerungWegenBindungsfrist (leistung : Datum) : Option Bool :=
  if Datum.lt leistung ⟨1982, 1, 1⟩ then some false else none

/-- § 117 Abs 5: § 18 Abs 4 und 5 gilt auch für die Nachversteuerung von Sonderausgaben, die bei der
    Einkommensermittlung für Zeiträume vor dem 1. Jänner 1989 zu berücksichtigen waren (`some true`); für
    andere Zeiträume sagt Abs 5 nichts (`none`).
    @key p117/abs5 -/
def nachversteuerungNach18Abs4und5 (zeitraum : Datum) : Option Bool :=
  if vorStichtag zeitraum then some true else none

/-- § 117 Abs 6 Satz 1: § 18 Abs 6 gilt auch für Verluste, die vor dem Inkrafttreten dieses Bundesgesetzes
    entstanden sind. Der Tag des Inkrafttretens nennt der Satz nicht und ist ein Parameter.
    @key p117/abs6/satz1 -/
def verlustabzugAuchFuerAltverlust (verlustEntstanden inkrafttreten : Datum) : Bool := Datum.lt verlustEntstanden inkrafttreten

/-- § 117 Abs 6 Satz 2: § 18 Abs 7 gilt erstmals für Verluste, die im Jahr 1989 entstanden sind.
    @key p117/abs6/satz2 -/
def abs7AnzuwendenAufVerlustjahr (verlustjahr : Nat) : Bool := 1989 ≤ verlustjahr

/-- § 117 Abs 7 Z 1 Satz 1: Bei der Veranlagung für die Jahre 1996 und 1997 ist ein Verlustabzug (§ 18 Abs 6
    und 7) nicht zulässig (`some false`); für andere Jahre sagt der Satz nichts (`none`).
    @key p117/abs7, p117/abs7/z1, p117/abs7/z1/satz1 -/
def verlustabzugZulaessig (veranlagungsjahr : Nat) : Option Bool :=
  if veranlagungsjahr == 1996 || veranlagungsjahr == 1997 then some false else none

/-- § 117 Abs 7 Z 1 Satz 2: In den Kalenderjahren 1989 und 1990 entstandene Verluste sind, soweit sie nicht bis
    zur Veranlagung 1995 abgezogen worden sind, zu je einem Fünftel bei den Veranlagungen der Jahre 1998 bis
    2002 abzuziehen. `nochNichtAbgezogenCent` ist der bis zur Veranlagung 1995 nicht abgezogene Verlust; das
    Fünftel ist abgerundet, das letzte Jahr (2002) trägt den Rest, damit der Verlust vollständig abgezogen wird
    (`fuenftel_summe`; der Text sagt nichts zur Rundung). Für andere Fälle `none`.
    @key p117/abs7/z1/satz2 -/
def fuenftelAbzugCent (verlustjahr veranlagungsjahr nochNichtAbgezogenCent : Nat) : Option Nat :=
  if (verlustjahr == 1989 || verlustjahr == 1990) && 1998 ≤ veranlagungsjahr && veranlagungsjahr ≤ 2002 then
    some (if veranlagungsjahr == 2002 then nochNichtAbgezogenCent - 4 * (nochNichtAbgezogenCent / 5)
      else nochNichtAbgezogenCent / 5)
  else none

/-- § 117 Abs 7 Z 2: Wäre ein Verlust aus vorangegangenen Jahren von einem bei der Veranlagung für 1996 oder
    1997 zu berücksichtigenden Veräußerungs-, Aufgabe- oder Liquidationsgewinn abzuziehen, kann der
    Steuerpflichtige beantragen, dass die steuerliche Erfassung des Gewinnes insoweit auf das
    Veranlagungsjahr 1998 verschoben wird.
    @key p117/abs7/z2 -/
def verschiebungBeantragbar (verlustAbzugWaere gewinnVeraeusserungAufgabeLiquidation : Bool) (veranlagungsjahr : Nat) :
    Bool :=
  verlustAbzugWaere && gewinnVeraeusserungAufgabeLiquidation && (veranlagungsjahr == 1996 || veranlagungsjahr == 1997)

/-- Die fünf Jahresbeträge ergeben zusammen den ganzen noch nicht abgezogenen Verlust. -/
theorem fuenftel_summe (r : Nat) :
    (fuenftelAbzugCent 1989 1998 r).getD 0 + (fuenftelAbzugCent 1989 1999 r).getD 0 +
      (fuenftelAbzugCent 1989 2000 r).getD 0 + (fuenftelAbzugCent 1989 2001 r).getD 0 +
      (fuenftelAbzugCent 1989 2002 r).getD 0 = r := by
  simp [fuenftelAbzugCent]
  omega

theorem sonderausgaben117_beispiele :
    dritterSatzAnzuwenden ⟨1988, 12, 31⟩ = false ∧ dritterSatzAnzuwenden ⟨1989, 1, 1⟩ = true ∧
    zeitraumJahre ⟨1988, 12, 31⟩ ⟨1979, 9, 6⟩ = some (10, 10) ∧ zeitraumJahre ⟨1988, 12, 31⟩ ⟨1979, 9, 7⟩ = some (10, 15) ∧
    zeitraumJahre ⟨1985, 1, 1⟩ ⟨1985, 1, 1⟩ = some (10, 15) ∧ zeitraumJahre ⟨1989, 1, 1⟩ ⟨1979, 9, 6⟩ = none ∧
    lebensjahrGrenze ⟨1988, 12, 31⟩ ⟨1979, 9, 7⟩ = some 46 ∧ lebensjahrGrenze ⟨1988, 12, 31⟩ ⟨1979, 9, 6⟩ = none ∧
    lebensjahrGrenze ⟨1989, 1, 1⟩ ⟨1985, 1, 1⟩ = none ∧
    vorauszahlungVerpfaendungAbs4Z1Anzuwenden ⟨1980, 1, 1⟩ ⟨1979, 9, 6⟩ = some false ∧
    vorauszahlungVerpfaendungAbs4Z1Anzuwenden ⟨1980, 1, 1⟩ ⟨1979, 9, 7⟩ = none ∧
    vorauszahlungVerpfaendungAbs4Z1Anzuwenden ⟨1989, 1, 1⟩ ⟨1979, 9, 6⟩ = none ∧
    restlicheTeilbetraegeCent 1000 300 = 700 ∧ restlicheTeilbetraegeCent 1000 1000 = 0 ∧ restlicheTeilbetraegeCent 1000 1200 = 0 ∧
    nachversteuerungWegenBindungsfrist ⟨1981, 12, 31⟩ = some false ∧ nachversteuerungWegenBindungsfrist ⟨1982, 1, 1⟩ = none ∧
    nachversteuerungNach18Abs4und5 ⟨1988, 12, 31⟩ = some true ∧ nachversteuerungNach18Abs4und5 ⟨1989, 1, 1⟩ = none ∧
    verlustabzugAuchFuerAltverlust ⟨1988, 12, 31⟩ ⟨1989, 1, 1⟩ = true ∧
    verlustabzugAuchFuerAltverlust ⟨1989, 1, 1⟩ ⟨1989, 1, 1⟩ = false ∧
    abs7AnzuwendenAufVerlustjahr 1989 = true ∧ abs7AnzuwendenAufVerlustjahr 1988 = false ∧
    verlustabzugZulaessig 1996 = some false ∧ verlustabzugZulaessig 1997 = some false ∧
    verlustabzugZulaessig 1995 = none ∧ verlustabzugZulaessig 1998 = none ∧
    fuenftelAbzugCent 1989 1998 1000 = some 200 ∧ fuenftelAbzugCent 1990 2002 1000 = some 200 ∧ fuenftelAbzugCent 1990 2002 1004 = some 204 ∧ fuenftelAbzugCent 1990 2001 1004 = some 200 ∧
    fuenftelAbzugCent 1989 1997 1000 = none ∧ fuenftelAbzugCent 1989 2003 1000 = none ∧
    fuenftelAbzugCent 1991 1999 1000 = none ∧ fuenftelAbzugCent 1988 1999 1000 = none ∧
    fuenftelAbzugCent 1989 1999 1004 = some 200 ∧
    verschiebungBeantragbar true true 1996 = true ∧ verschiebungBeantragbar true true 1997 = true ∧
    verschiebungBeantragbar true true 1995 = false ∧ verschiebungBeantragbar true true 1998 = false ∧
    verschiebungBeantragbar false true 1996 = false ∧ verschiebungBeantragbar true false 1996 = false := by
  decide

end AustrianLawLean.EStG.Uebergangsvorschriften1989
