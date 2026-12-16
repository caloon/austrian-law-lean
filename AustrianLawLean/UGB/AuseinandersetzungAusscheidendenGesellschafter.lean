import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Auseinandersetzung mit dem ausscheidenden Gesellschafter (§§ 137 bis 142 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 137 (`NOR40069853`), § 138 (`NOR40069854`), § 139 (`NOR40069855`), § 140 (`NOR40165290`), § 141 (`NOR40233272`), § 142 (`NOR40069858`).

Zitate:
* **§ 137 UGB:**
  * § 137 Abs 1 Satz 1: „Dem ausscheidenden Gesellschafter sind die Gegenstände, die er der Gesellschaft zur Benutzung überlassen hat, zurückzugeben.“
  * § 137 Abs 1 Satz 2: „Für einen durch Zufall abhanden gekommenen oder verschlechterten Gegenstand kann er keinen Ersatz verlangen.“
  * § 137 Abs 2 Satz 1: „Dem ausscheidenden Gesellschafter ist in Geld auszuzahlen, was er bei der Auseinandersetzung erhielte, wenn die Gesellschaft zur Zeit seines Ausscheidens aufgelöst worden wäre.“
  * § 137 Abs 2 Satz 2: „Der Wert des Gesellschaftsvermögens ist, soweit erforderlich, durch Schätzung zu ermitteln.“
  * § 137 Abs 3 Satz 1: „Der ausscheidende Gesellschafter ist von den Gesellschaftsschulden zu befreien, für die er den Gläubigern haftet.“
  * § 137 Abs 3 Satz 2: „Ist eine Schuld noch nicht fällig, so kann ihm die Gesellschaft Sicherheit leisten statt ihn zu befreien.“
  * § 137 Abs 4: „Verbleibt dem ausscheidenden Gesellschafter eine Verbindlichkeit aus dem Gesellschaftsverhältnis, so ist er verpflichtet, einen Ausgleich in entsprechender Höhe an die Gesellschaft zu zahlen.“
* **§ 138 UGB:**
  * § 138 Abs 1 Satz 1: „Der ausgeschiedene Gesellschafter nimmt am Gewinn und am Verlust teil, der sich aus den zur Zeit seines Ausscheidens schwebenden Geschäften ergibt.“
  * § 138 Abs 1 Satz 2: „Die Gesellschaft ist berechtigt, diese Geschäfte so zu beenden, wie es ihr am vorteilhaftesten erscheint.“
  * § 138 Abs 2: „Der ausgeschiedene Gesellschafter kann am Schluss jedes Geschäftsjahrs Rechenschaft über die inzwischen beendeten Geschäfte, Auszahlung des ihm gebührenden Betrages und Auskunft über den Stand der noch schwebenden Geschäfte verlangen.“
* **§ 139 UGB:**
  * § 139 Abs 1 Satz 1: „Ist im Gesellschaftsvertrag bestimmt, dass im Fall des Todes eines Gesellschafters die Gesellschaft mit seinen Erben fortgesetzt werden soll, so besteht sie nach dem Tod dieses Gesellschafters mit seiner Verlassenschaft und nach deren Einantwortung mit den Erben fort.“
  * § 139 Abs 1 Satz 2: „Jeder Erbe kann sein Verbleiben in der Gesellschaft davon abhängig machen, dass ihm unter Belassung des bisherigen Gewinnanteils die Stellung eines Kommanditisten eingeräumt und der auf ihn fallende Teil der Einlage des Erblassers als seine Kommanditeinlage anerkannt wird.“
  * § 139 Abs 2: „Nehmen die übrigen Gesellschafter einen dahingehenden Antrag des Erben nicht an, so ist dieser befugt, ohne Einhaltung einer Kündigungsfrist sein Ausscheiden aus der Gesellschaft zu erklären.“
  * § 139 Abs 3 Satz 1: „Die in Abs. 1 und 2 bezeichneten Rechte können von den Erben nur innerhalb einer Frist von drei Monaten nach der Einantwortung der Verlassenschaft geltend gemacht werden.“
  * § 139 Abs 3 Satz 2: „Ist ein Erbe nicht geschäftsfähig und ist für ihn kein gesetzlicher Vertreter bestellt, so läuft diese Frist erst ab der Bestellung eines solchen oder ab dem Eintritt der Geschäftsfähigkeit des Erben.“
  * § 139 Abs 4: „Scheidet innerhalb der Frist des Abs. 3 der Erbe aus der Gesellschaft aus oder wird innerhalb der Frist die Gesellschaft aufgelöst oder dem Erben die Stellung eines Kommanditisten eingeräumt, so haftet er für die bis dahin entstandenen Gesellschaftsschulden nur nach Maßgabe der die Haftung des Erben für die Nachlaßverbindlichkeiten betreffenden Vorschriften des bürgerlichen Rechtes.“
  * § 139 Abs 5: „Der Gesellschaftsvertrag kann die Anwendung der Vorschriften der Abs. 1 bis 4 nicht ausschließen; es kann jedoch für den Fall, daß der Erbe sein Verbleiben in der Gesellschaft von der Einräumung der Stellung eines Kommanditisten abhängig macht, sein Gewinnanteil anders als der des Erblassers bestimmt werden.“
* **§ 140 UGB:**
  * § 140 Abs 1 Satz 1: „Tritt in der Person eines Gesellschafters ein Umstand ein, der nach § 133 für jeden der übrigen Gesellschafter das Recht begründet, die Auflösung der Gesellschaft zu verlangen, so kann vom Gericht aufgrund einer Klage aller übrigen Gesellschafter anstatt der Auflösung der Gesellschaft der Ausschluss dieses Gesellschafters aus der Gesellschaft ausgesprochen werden.“
  * § 140 Abs 1 Satz 2: „Der Ausschließungsklage steht nicht entgegen, dass nach der Ausschließung nur ein Gesellschafter verbleibt.“
  * § 140 Abs 2: „Für die Auseinandersetzung zwischen der Gesellschaft oder dem allein verbleibenden Gesellschafter (Abs. 1 letzter Satz) und dem ausgeschlossenen Gesellschafter ist die Vermögenslage der Gesellschaft in dem Zeitpunkt maßgebend, in dem die Klage auf Ausschließung erhoben wird.“
* **§ 141 UGB:**
  * § 141 Abs 1 Satz 1: „Die Gesellschafter können bei Auflösung der Gesellschaft, wenn sie nicht in Folge der Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft eintritt (§ 144), deren Fortbestand beschließen.“
  * § 141 Abs 1 Satz 2: „In den Fällen des § 131 Z 4, 5 oder 6 erster Fall steht dieses Recht den verbleibenden Gesellschaftern zu.“
  * § 141 Abs 1 Satz 3: „In diesen Fällen scheidet der Gesellschafter, in dessen Person der Auflösungsgrund eingetreten ist, infolge des Fortsetzungsbeschlusses aus der Gesellschaft aus.“
  * § 141 Abs 2: „Im Fall der Kündigung nach § 339 Abs. 1 EO scheidet der betreffende Gesellschafter mit dem Ende des Geschäftsjahrs aus der Gesellschaft aus, in den übrigen Fällen mit dem Wirksamwerden des Beschlusses.“
  * § 141 Abs 3: „Im Fall der Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters ist Abs. 1 mit der Maßgabe anzuwenden, dass eine Erklärung gegenüber dem Masseverwalter zu erfolgen hat und der Schuldner mit dem Zeitpunkt der Konkurseröffnung als aus der Gesellschaft ausgeschieden gilt.“
* **§ 142 UGB:**
  * § 142 Abs 1 Satz 1: „Verbleibt nur noch ein Gesellschafter, so erlischt die Gesellschaft ohne Liquidation.“
  * § 142 Abs 1 Satz 2: „Das Gesellschaftsvermögen geht im Weg der Gesamtrechtsnachfolge auf diesen über.“
  * § 142 Abs 2: „Der ausscheidende Gesellschafter ist in sinngemäßer Anwendung der §§ 137 und 138 abzufinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 137 (5 Treffer), § 138 (0), § 139 (3), § 140 (4), § 141 (2), § 142 (8). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet (der Wortlaut steht im Zwischenspeicher von `tools/rechtsprechung.py`):
* § 137, OGH **RS0061746** (`ECLI:AT:OGH0002:1995:RS0061746`, 8Ob16/94; 6Ob39/10v; 6Ob144/14s; 6Ob161/17w; 6Ob96/20s; 2020-11-25): »Der ausscheidende Gesellschafter und damit auch der ausscheidende Kommanditist (§ 161 Abs 2 HGB) hat einen Abfindungsanspruch; ihm ist in Geld auszuzahlen, was er bei der Auseinandersetzung erhalten würde, falls die Gesellschaft zur Zeit des Ausscheidens aufgelöst worden wäre. Dazu ist eine Abschichtungsbilanz zu erstellen.« Das Modell setzt es um (`abrechnung`); die Abschichtungsbilanz ist die Rechengrundlage des Eingabewerts `erhielteBeiAuseinandersetzung`.
* § 137, OGH **RS0061822** (`ECLI:AT:OGH0002:1970:RS0061822`, 4Ob582/70; 7Ob682/80; 2Ob544/82; 3Ob504/86; 6Ob585/88; 6Ob585/91; 5Ob553/93; 3Ob276/01m; 6Ob113/02i; 1Ob110/08w; 6Ob49/15x; 6Ob161/17w; 2017-11-21): »Der Anspruch des ausscheidenden Gesellschafters auf Zahlung des Abfindungsguthabens ist eine rein schuldrechtliche Verbindlichkeit gegen die Gesellschaft. Gemäß § 128 HGB haften für diese Verbindlichkeit primär und solidarisch auch die Gesellschafter.« Das Modell setzt es um (`haftetFuerAbfindung`); der Rechtssatz nennt § 128 HGB (die Vorgängernorm), das Modell überträgt auf die unbeschränkt haftenden Gesellschafter nach § 128 UGB (siehe `Personengesellschaften`) und lässt den Kommanditisten offen.
* § 137, OGH **RS0061779** (`ECLI:AT:OGH0002:1989:RS0061779`, 6Ob585/88; 6Ob161/17w; 2017-11-21): »Die Einigung auf eine Abschichtungsbilanz im Sinne einer Feststellung mit Anerkennungswirkung ist kein Erfordernis für die Geltendmachung eines (in einem bestimmten Ausmaß nicht mehr strittigen) Auseinandersetzungsguthabens durch den ausgeschiedenen Gesellschafter.« Das Modell setzt es um (`guthabenGeltendmachbar`, `einigung_unerheblich`).
* § 137, OGH **RS0061758** (`ECLI:AT:OGH0002:1964:RS0061758`, 5Ob108/64; 7Ob56/71; 1Ob110/08w; 6Ob161/17w; 6Ob96/20s; 2020-11-25): »Zulässigkeit einer von dieser Bestimmung abweichenden Regelung im Gesellschaftsvertrag.« Der Rechtssatz nennt nur das Thema (Stichwort), keine Regel; nicht modelliert.
* § 137, OGH **RS0074939** (`ECLI:AT:OGH0002:1995:RS0074939`, 2Ob594/95; 2Ob184/97s; 8ObA2344/96f; 6Ob161/17w; 2017-11-21): betrifft das Befriedigungs- und Zurückbehaltungsgebot der §§ 149, 155 HGB bei der GmbH & Co KG; Einordnung beim Modul `LiquidationGesellschaft` (§ 149) und `UnbeschraenkbarkeitBefugnisse` (§ 155), nicht hier.
* § 139, OGH **RS0061855** (`ECLI:AT:OGH0002:1991:RS0061855`, 8Ob534/91; 6Ob258/08x; 6Ob143/22f; 2023-01-25): »Ist die Fortsetzung mit dem Erben im Gesellschaftsvertrag vorgesehen, wird zunächst der ruhende Nachlass Gesellschafter. Mit der Einantwortung wird der nach dem Gesellschaftsvertrag zugelassene Erbe Gesellschafter mit allen Rechten und Pflichten des Erblassers.« Das Modell setzt es um (`nachTodDesGesellschafters`).
* § 139, OGH **RS0061859** (`ECLI:AT:OGH0002:1991:RS0061859`, 8Ob534/91; 6Ob258/08x; 2009-03-26): »Der Legatar wird nicht automatisch Gesellschafter; ihm steht nur ein schuldrechtlicher Anspruch auf den Gesellschaftsanteil gegen den Erben zu.« Das Modell setzt es um (`Nachfolger.legatar`).
* § 139, OGH **RS0124996** (`ECLI:AT:OGH0002:2009:RS0124996`, 6Ob258/08x; 2009-03-26): betrifft die Auslegung einer Klausel eines bestimmten Gesellschaftsvertrags (gemeinsamer Bevollmächtigter der Rechtsnachfolger); nicht modelliert, weil sie vom Vertragsinhalt abhängt.
* § 140, OGH **RS0061919** (`ECLI:AT:OGH0002:1982:RS0061919`, 2Ob537/81 (2Ob538/81); 8Ob618/91; 6Ob104/16m; 2016-10-24): »Demgemäß ist eine umfassende Würdigung aller Umstände im Rahmen einer Interessenabwägung erforderlich.« Das Modell setzt die Würdigung nicht um; es führt die in dem Rechtssatz genannten Regelfälle als Indiz (`billigkeitsindiz`), nicht als Entscheidung.
* § 140, OGH **RS0062037** (`ECLI:AT:OGH0002:1956:RS0062037`, 3Ob553/55; 5Ob1574/92 (5Ob1575/92); 6Ob104/16m; 2016-10-24): »Übertretung des Konkurrenzverbotes und mangelnde Mitarbeit im Unternehmen stellt einen Ausschließungsgrund dar.«
* § 140, OGH **RS0014235** (`ECLI:AT:OGH0002:1973:RS0014235`, 4Ob515/73; 4Ob503/76; 1Ob13/93; 6Ob104/16m; 2016-10-24): »Um auf einen Verzicht auf die Geltendmachung eines wichtigen Grundes als Ausschließungsgrund zu schließen, ist der Zeitverlauf allein nicht ausreichend.« Das Modell setzt es um (`verzichtAufGrund`).
* § 140, OGH **RS0107982** (`ECLI:AT:OGH0002:1997:RS0107982`, 5Ob91/97m; 6Ob104/16m; 2016-10-24): »Die Berechtigung eines Ausschlußbegehrens gemäß § 140 HGB kann immer nur an den Umständen des Einzelfalles gemessen werden (RZ 1994, 88/28).« Einzelfallregel; keine Rechenregel, nicht modelliert.
* § 141, OGH **RS0123944** (`ECLI:AT:OGH0002:2008:RS0123944`, 6Ob152/08h; 2008-08-07): »Die Besonderheit des § 141 Abs 1 UGB liegt vielmehr in dessen zweitem Satz, der vorsieht, dass über die Fortsetzung der Gesellschaft - anders als nach der Rechtslage vor dem HaRÄG - nur die verbleibenden Gesellschafter entscheiden.« Das Modell setzt es um (`fortsetzungsberechtigte`).
* § 141 und § 142, OGH **RS0123943** (`ECLI:AT:OGH0002:2008:RS0123943`, 6Ob152/08h; 6Ob78/17i; 2017-07-07) und **RS0123945** (`ECLI:AT:OGH0002:2008:RS0123945`, 6Ob152/08h; 2008-08-07): betreffen die Anwendbarkeit auf Altgesellschaften nach § 907 Abs 9 UGB (Übergangsrecht, nicht Teil dieses Pakets); nicht modelliert.
* § 142, OGH **RS0133206** (`ECLI:AT:OGH0002:2020:RS0133206`, 5Ob74/20y; 5Ob215/21k; 6Ob123/24t; 2025-07-03): »Ein Vorkaufsrecht der Kommanditgesellschaft geht durch Übergang des Gesellschaftsvermögens auf den verbleibenden Gesellschafter nach § 142 UGB nicht unter, sondern im Weg der Gesamtrechtsnachfolge auf diesen über.« Folge der Gesamtrechtsnachfolge (§ 142 Abs 1 Satz 2); das Modell führt sie als Rechtsfolge (`Rechtsfolge142`), nicht für einzelne Rechte.
* § 142, OGH **RS0134015** (`ECLI:AT:OGH0002:2022:RS0134015`, 9Ob74/21d; 10Ob41/21h; 6Ob123/23s; 2023-08-30): Analogie auf eine britische Ltd. nach dem Brexit (»§ 142 UGB analog«); nicht modelliert.
* § 142, OGH **RS0131365** (`ECLI:AT:OGH0002:2017:RS0131365`, 6Ob25/17w; 6Ob166/16d; 2017-07-07): Anmeldung und Eintragung der Vermögensübernahme im Firmenbuch; Verfahrensfrage, nicht modelliert.
* § 142, OGH **RS0062054** (`ECLI:AT:OGH0002:1977:RS0062054`, 7Ob836/76; 6Ob812/82; 6Ob1549/90 (6Ob1550/90); 5Ob179/07w; 5Ob47/15w; 2015-04-28) und **RS0061940** (`ECLI:AT:OGH0002:1964:RS0061940`, 8Ob277/64; 2Ob241/65; 1Ob708/84; 5Ob179/07w; 2Ob284/05m; 5Ob47/15w; 2015-04-28): vertragliche Erweiterung und Abdingbarkeit der §§ 140 und 142 HGB; nicht modelliert (Vertragsgestaltung).
* § 142, OGH **RS0129331** (`ECLI:AT:OGH0002:2013:RS0129331`, 6Ob160/13t; 6Ob161/13i; 2014-01-23): Genossenschaftsrecht; nicht einschlägig, gestrichen.
* § 138 und § 143: keine Treffer unter der Norm „UGB §138“; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 137 Abs 3 Satz 2 sagt, bei einer noch nicht fälligen Schuld „kann“ die Gesellschaft Sicherheit leisten statt zu befreien. Ob das bei einer fälligen Schuld ausgeschlossen ist, sagt der Satz nicht; das Modell gibt dort `none` (`sicherheitStattBefreiung`), nicht `some false`.
* § 137 Abs 4 spricht von einer „Verbindlichkeit aus dem Gesellschaftsverhältnis“, die „verbleibt“. Wie sie sich aus der Auseinandersetzung ergibt (Gesamtabrechnung), regelt die Vorschrift nicht; das Modell nimmt den Saldo der fiktiven Auseinandersetzung als Eingabe.
* § 139 Abs 3 Satz 2 nennt zwei Anknüpfungen („Bestellung eines solchen oder ... Eintritt der Geschäftsfähigkeit“) und sagt nicht, welche gilt, wenn beide eintreten (die frühere oder die spätere). Das Modell rechnet beide Lesarten (`Fristbeginn.offenZwischen`) und gibt dazwischen `offen`.
* § 139 Abs 3: Ob die Geltendmachung vor der Einantwortung schon möglich ist, sagt „nur innerhalb einer Frist von drei Monaten nach der Einantwortung“ nicht ausdrücklich; das Modell gibt dort `offen`.
* § 139 Abs 4: Haftet der Erbe, der nicht innerhalb der Frist ausscheidet usw., nach den allgemeinen Regeln? Der Absatz sagt es nicht; das Modell gibt `nichtGeregelt` (`ErbenHaftung`).
* § 140 Abs 1 Satz 1 sagt „kann“ der Ausschluss ausgesprochen werden; ob auch ohne Klage aller übrigen Gesellschafter ein Ausschluss nach dieser Vorschrift denkbar ist, sagt sie nicht. Das Modell gibt dann `nichtVonSatz1Gedeckt`, nicht „unzulässig“.
* § 141 Abs 1 Satz 1 sagt nicht, mit welcher Mehrheit die Gesellschafter den Fortbestand beschließen; nicht modelliert.
* § 141 Abs 1 Satz 2 verweist auf § 131 Z 4, 5 und 6 erster Fall; diese Ziffern sind nicht Teil dieses Pakets, das Modell führt sie nur unter ihrer Nummer (`Aufloesungsgrund`). Wie Abs 3 (Konkurs eines Gesellschafters) zu den Ziffern steht, ist aus dem hier gelesenen Text nicht ersichtlich.
* § 142 Abs 1 Satz 1: „Verbleibt nur noch ein Gesellschafter“: Für null oder mehr als einen verbleibenden Gesellschafter sagt die Vorschrift nichts; das Modell gibt `nichtGeregelt`.

## Befunde

* **Abfindung (`abrechnung`, `ausscheiden_abrechnung_beispiele`):** Ausgangspunkt ist, was der Ausscheidende bei fiktiver Auflösung zum Zeitpunkt des Ausscheidens erhielte; ein positiver Saldo ist in Geld auszuzahlen, bei einer verbleibenden Verbindlichkeit schuldet er den Ausgleich in entsprechender Höhe.
* **Zufall (`ueberlassenerGegenstand`):** Bei zufälligem Abhandenkommen oder zufälliger Verschlechterung kein Ersatz; für andere Schäden sagt § 137 nichts (`nichtGeregelt`).
* **Befreiung (`sicherheitStattBefreiung`):** Bei fälliger Schuld bleibt es bei der Befreiung; ob dort Sicherheit genügt, sagt § 137 nicht.
* **Stichtag (`bewertungsstichtag`, `stichtag_beispiele`):** Beim Ausscheiden zählt der Zeitpunkt des Ausscheidens, beim Ausschluss nach § 140 die Klageerhebung; Klageerhebung und Ausscheiden fallen auseinander.
* **Erben (`fristbeginn`, `geltendmachungRechtzeitig`):** Die Frist von drei Monaten beginnt mit der Einantwortung, bei einem nicht geschäftsfähigen Erben ohne Vertreter erst mit Bestellung oder Geschäftsfähigkeit; treten beide ein, sind zwei Lesarten möglich, und dazwischen ist das Ergebnis `offen`.
* **Fortsetzung (`fortsetzungsberechtigte`):** Wer beschließt, hängt vom Auflösungsgrund ab: in den Fällen des § 131 Z 4, 5, 6 erster Fall nur die verbleibenden Gesellschafter (RS0123944), bei Konkurs der Gesellschaft gilt § 144 (`nichtNachParagraph141`).
* **Übergang (`nachVerbleibenEinesGesellschafters`):** Bleibt genau ein Gesellschafter, erlischt die Gesellschaft ohne Liquidation und das Vermögen geht im Weg der Gesamtrechtsnachfolge über.

**Annahmen:**
* Beträge in ganzen Cent; Beteiligungen als Bruch mit ganzzahliger Kreuzmultiplikation (der Anteil ist mit dem Nenner multipliziert angegeben, keine Rundung).
* Der Eingabewert `erhielteBeiAuseinandersetzung` ist das Ergebnis der Abschichtungsbilanz (Gesamtabrechnung, RS0061746); ein negativer Wert ist eine verbleibende Verbindlichkeit des Ausscheidenden.
* Fristen: Dreimonatsfrist nach `Datum.plusMonate` (Monatsfrist endet am gleichen Tag des Monats, § 902 Abs 2 ABGB), das Fristende rückt nach `Regel.zivilrecht` (Art 5 EuFrÜb) auf den nächsten Werktag; ob der Karfreitag dabei mitzählt, ist die offene Wertung `karfreitag`.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 133 Mutanten, 116 gültig, 115 getötet, 1 überlebt, 17 ungültig (Fehler in einer Definition). Nach Ergänzung der Sätze `beteiligung_grenzfaelle`, `frist_karfreitag` und `erbenhaftung_offen_je_umstand` fielen die zuerst überlebenden Mutanten zu `Beteiligung.gueltig`, `anteilMalNenner`, den Karfreitag-Voreinstellungen von `fristende`, `rechtzeitigBeiBeginn` und `geltendmachungRechtzeitig` sowie den drei Mutanten zu `haftungDesErben`.
* Überlebender: `fristbeginn`, `Datum.le` zu `Datum.lt`: gleichwertig, weil der Fall `a = b` vorher abgefangen wird und für `a ≠ b` beide Vergleiche dasselbe ergeben.
* Sätze ohne brechenden Mutanten: `abfindung_oder_ausgleich`, `einigung_unerheblich`, `verbleibende_unerheblich`, `abfindung_wie_137` (Strukturbeweise: Der Parameter geht in die Definition nicht ein bzw. die Definition ist ein Alias; das ist die Aussage des jeweiligen Satzes) und `stichtag_beispiele` (`bewertungsstichtag` hat keinen Werkzeug-Mutanten; der Handmutant unten wird von diesem Satz getötet).
* Von Hand geschriebene Mutanten für Definitionen ohne gültigen Werkzeug-Mutanten (je eine Abwandlung der Definition, alle von einem Beispielsatz getötet, einzeln übersetzt und geprüft): `anteilSchwebendeGeschaefte` (Ergebnis negiert), `bewertungsstichtag` (Stichtage vertauscht), `ausscheidenszeitpunkt` (Konkursfall mit dem Beschlusszeitpunkt), `abfindungBeiUebergang` (Saldo negiert).

## Nicht modelliert

* @nicht-modelliert p138/abs1/satz2: Befugnis nach dem subjektiven Urteil der Gesellschaft („wie es ihr am vorteilhaftesten erscheint“); keine prüfbare Voraussetzung, nur Ermessen der Gesellschaft.
* @nicht-modelliert p141/abs1/satz1: Beschlussmehrheit und Form des Fortsetzungsbeschlusses nennt die Vorschrift nicht; das Modell führt nur, wer beschlussberechtigt ist (siehe `fortsetzungsberechtigte`, Satz 2).
* Die Zuordnung zu den Ziffern des § 131 UGB (nicht Teil dieses Pakets), die Übergangsregelung für Altgesellschaften (§ 907 Abs 9 UGB), die vertragliche Abweichung von den §§ 137 bis 142 und die Abschichtungsbilanz selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beteiligung (gemeinsamer Baustein für die Verteilung unter den Gesellschaftern) -/

/-- Beteiligung eines Gesellschafters als Bruch (Zähler durch Nenner). Beträge werden mit dem Nenner multipliziert angegeben (ganzzahlige Kreuzmultiplikation, ohne Rundung). -/
structure Beteiligung where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Eine Beteiligung ist gültig, wenn der Nenner nicht null ist und der Zähler den Nenner nicht übersteigt. -/
def Beteiligung.gueltig (b : Beteiligung) : Bool := 0 < b.nenner && b.zaehler ≤ b.nenner

/-- Der auf die Beteiligung entfallende Anteil an `betrag`, mit dem Nenner multipliziert (Anteil mal Nenner = `betrag * zaehler`); `none` bei ungültiger Beteiligung. -/
def anteilMalNenner (betrag : Int) (b : Beteiligung) : Option Int :=
  if b.gueltig then some (betrag * b.zaehler) else none

/-! ## § 137: Auseinandersetzung -/

/-- Zustand eines Gegenstands, den der Gesellschafter der Gesellschaft zur Benutzung überlassen hat. -/
inductive GegenstandZustand where
  /-- Der Gegenstand ist unversehrt vorhanden. -/
  | vorhanden
  /-- Der Gegenstand ist durch Zufall verschlechtert. -/
  | zufaelligVerschlechtert
  /-- Der Gegenstand ist durch Zufall abhanden gekommen. -/
  | zufaelligAbhanden
  /-- Der Gegenstand ist aus einem anderen Grund beschädigt oder abhanden gekommen (etwa durch Verschulden). -/
  | andererSchaden
  deriving DecidableEq, Repr

/-- Folge für einen überlassenen Gegenstand. -/
inductive GegenstandFolge where
  /-- Der Gegenstand ist zurückzugeben. -/
  | rueckgabe
  /-- Rückgabe im vorhandenen Zustand; für die zufällige Verschlechterung kein Ersatz. -/
  | rueckgabeOhneErsatz
  /-- Kein Ersatz für den zufällig abhanden gekommenen Gegenstand. -/
  | keinErsatz
  /-- Die Vorschrift sagt nichts (anderer Schaden). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 137 Abs 1 Satz 1 und 2 (und, für die Gesellschafter in der Liquidation, § 149 Abs 2): Überlassene Gegenstände sind zurückzugeben; für einen durch Zufall abhanden gekommenen oder verschlechterten Gegenstand
    kann kein Ersatz verlangt werden. Andere Schäden regelt die Vorschrift nicht (`nichtGeregelt`, nicht „Ersatz geschuldet“ und nicht „kein Ersatz“).
    @key p137/abs1/satz1
    @key p137/abs1/satz2 -/
def ueberlassenerGegenstand (z : GegenstandZustand) : GegenstandFolge :=
  match z with
  | .vorhanden => .rueckgabe
  | .zufaelligVerschlechtert => .rueckgabeOhneErsatz
  | .zufaelligAbhanden => .keinErsatz
  | .andererSchaden => .nichtGeregelt

/-- Abrechnung zwischen der Gesellschaft und dem ausscheidenden Gesellschafter. -/
inductive Abrechnung where
  /-- Die Gesellschaft hat dem Ausscheidenden diesen Betrag (Cent) in Geld auszuzahlen (§ 137 Abs 2 Satz 1). -/
  | abfindung (betrag : Nat)
  /-- Der Ausscheidende hat der Gesellschaft diesen Betrag (Cent) als Ausgleich zu zahlen (§ 137 Abs 4). -/
  | ausgleich (betrag : Nat)
  /-- Nichts ist zu zahlen. -/
  | ausgeglichen
  deriving DecidableEq, Repr

/-- § 137 Abs 2 Satz 1 und Abs 4: `erhielteBeiAuseinandersetzung` ist der Saldo, den der Gesellschafter bei einer Auflösung zur Zeit seines Ausscheidens erhielte (Cent; negativ: ihm verbleibt eine Verbindlichkeit aus dem Gesellschaftsverhältnis).
    Ein positiver Saldo ist in Geld auszuzahlen, bei einer verbleibenden Verbindlichkeit besteht der Ausgleich in entsprechender Höhe.
    @key p137/abs2/satz1
    @key p137/abs4 -/
def abrechnung (erhielteBeiAuseinandersetzung : Int) : Abrechnung :=
  if 0 < erhielteBeiAuseinandersetzung then .abfindung erhielteBeiAuseinandersetzung.toNat
  else if erhielteBeiAuseinandersetzung < 0 then .ausgleich (-erhielteBeiAuseinandersetzung).toNat
  else .ausgeglichen

/-- Wie der Wert des Gesellschaftsvermögens zu ermitteln ist. -/
inductive Wertermittlung where
  /-- Durch Schätzung. -/
  | schaetzung
  /-- Die Vorschrift schreibt keine Schätzung vor (die Ermittlung richtet sich nach anderen Regeln). -/
  | keineSchaetzungVorgeschrieben
  deriving DecidableEq, Repr

/-- § 137 Abs 2 Satz 2: Der Wert des Gesellschaftsvermögens ist, soweit erforderlich, durch Schätzung zu ermitteln.
    @key p137/abs2/satz2 -/
def wertErmittlung (schaetzungErforderlich : Bool) : Wertermittlung :=
  if schaetzungErforderlich then .schaetzung else .keineSchaetzungVorgeschrieben

/-- § 137 Abs 3 Satz 1: Der Ausscheidende ist von den Gesellschaftsschulden zu befreien, für die er den Gläubigern haftet (`ja`); für Schulden, für die er nicht haftet, sagt die Vorschrift nichts (`offen`, nicht `nein`).
    @key p137/abs3/satz1 -/
def befreiungsanspruch (haftetGlaeubigern : Bool) : Wertung := if haftetGlaeubigern then .ja else .offen

/-- § 137 Abs 3 Satz 2: Ist die Schuld noch nicht fällig, so kann die Gesellschaft Sicherheit leisten statt zu befreien (`some true`); bei einer fälligen Schuld sagt der Satz nichts (`none`, kein Umkehrschluss).
    @key p137/abs3/satz2 -/
def sicherheitStattBefreiung (schuldFaellig : Bool) : Option Bool := if schuldFaellig then none else some true

/-- Wer für den Abfindungsanspruch haftet. -/
inductive Haftender where
  /-- Die Gesellschaft (schuldrechtliche Verbindlichkeit). -/
  | gesellschaft
  /-- Ein unbeschränkt haftender Gesellschafter (§ 128 UGB). -/
  | unbeschraenktHaftenderGesellschafter
  /-- Ein Kommanditist. -/
  | kommanditist
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0061822): Der Abfindungsanspruch ist eine schuldrechtliche Verbindlichkeit gegen die Gesellschaft; für sie haften primär und solidarisch auch die Gesellschafter (der Rechtssatz nennt § 128 HGB). Gesellschaft und unbeschränkt Haftende `ja`;
    für den Kommanditisten sagt der Rechtssatz nichts (`offen`). -/
def haftetFuerAbfindung (h : Haftender) : Wertung :=
  match h with
  | .gesellschaft => .ja
  | .unbeschraenktHaftenderGesellschafter => .ja
  | .kommanditist => .offen

/-- Rechtsprechung (RS0061779): Ein nicht mehr strittiges Auseinandersetzungsguthaben kann der Ausgeschiedene geltend machen, auch ohne dass über die Abschichtungsbilanz Einigung erzielt wurde (`ja`); für ein strittiges Guthaben sagt der Rechtssatz nichts (`offen`). -/
def guthabenGeltendmachbar (nichtMehrStrittig : Bool) (_einigungAufAbschichtungsbilanz : Bool) : Wertung :=
  if nichtMehrStrittig then .ja else .offen

/-! ## § 138: Schwebende Geschäfte -/

/-- § 138 Abs 1 Satz 1: Der ausgeschiedene Gesellschafter nimmt am Gewinn und Verlust der schwebenden Geschäfte teil (nach seiner Beteiligung; die Wortlaut nennt den Maßstab nicht, das Modell nimmt die Beteiligung nach § 109 UGB an, Annahme).
    Ergebnis mit dem Nenner multipliziert; `ergebnisSchwebend` negativ: Verlust.
    @key p138/abs1/satz1 -/
def anteilSchwebendeGeschaefte (ergebnisSchwebend : Int) (b : Beteiligung) : Option Int := anteilMalNenner ergebnisSchwebend b

/-- Zeitpunkt, zu dem der ausgeschiedene Gesellschafter Rechenschaft verlangt. -/
inductive Verlangenszeitpunkt where
  /-- Am Schluss eines Geschäftsjahrs. -/
  | schlussGeschaeftsjahr
  /-- Zwischen zwei Geschäftsjahresschlüssen. -/
  | zwischendurch
  deriving DecidableEq, Repr

/-- § 138 Abs 2: Am Schluss jedes Geschäftsjahrs kann der Ausgeschiedene Rechenschaft über die beendeten Geschäfte, Auszahlung des ihm gebührenden Betrags und Auskunft über die schwebenden Geschäfte verlangen (`some true`);
    für andere Zeitpunkte sagt der Absatz nichts (`none`).
    @key p138/abs2 -/
def rechenschaftVerlangbar (z : Verlangenszeitpunkt) : Option Bool :=
  match z with
  | .schlussGeschaeftsjahr => some true
  | .zwischendurch => none

/-! ## § 139: Fortsetzung mit den Erben -/

/-- Wer nach dem Tod eines Gesellschafters an seine Stelle treten soll. -/
inductive Nachfolger where
  /-- Ein nach dem Gesellschaftsvertrag zugelassener Erbe. -/
  | zugelassenerErbe
  /-- Ein Legatar (Vermächtnisnehmer). -/
  | legatar
  /-- Eine andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Stellung nach dem Tod eines Gesellschafters. -/
inductive Gesellschafterstellung where
  /-- Gesellschafter ist die Verlassenschaft (bis zur Einantwortung). -/
  | verlassenschaft
  /-- Gesellschafter ist der Erbe (nach der Einantwortung). -/
  | erbe
  /-- Der Legatar hat nur einen schuldrechtlichen Anspruch gegen den Erben (RS0061859). -/
  | nurSchuldrechtlicherAnspruch
  /-- Die Vorschrift sagt nichts (keine Fortsetzungsklausel oder anderer Nachfolger). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 139 Abs 1 Satz 1 mit RS0061855 und RS0061859: Ist im Gesellschaftsvertrag die Fortsetzung mit den Erben bestimmt, besteht die Gesellschaft nach dem Tod mit der Verlassenschaft und nach deren Einantwortung mit den Erben fort;
    der Legatar wird nicht automatisch Gesellschafter. Ohne Fortsetzungsklausel (und für sonstige Nachfolger) sagt die Vorschrift nichts.
    @key p139/abs1/satz1 -/
def nachTodDesGesellschafters (fortsetzungMitErbenVereinbart : Bool) (n : Nachfolger) (einantwortungErfolgt : Bool) : Gesellschafterstellung :=
  if fortsetzungMitErbenVereinbart then
    if einantwortungErfolgt then
      match n with
      | .zugelassenerErbe => .erbe
      | .legatar => .nurSchuldrechtlicherAnspruch
      | .sonstiger => .nichtGeregelt
    else .verlassenschaft
  else .nichtGeregelt

/-- § 139 Abs 1 Satz 2: Der Antrag des Erben, sein Verbleiben von der Kommanditistenstellung abhängig zu machen, verlangt drei Dinge: Einräumung der Stellung eines Kommanditisten, Belassung des bisherigen Gewinnanteils und
    Anerkennung des auf ihn fallenden Teils der Einlage des Erblassers als Kommanditeinlage.
    @key p139/abs1/satz2 -/
def antragNachSatz2 (kommanditistenstellung gewinnanteilBelassen einlageAlsKommanditeinlage : Bool) : Bool :=
  kommanditistenstellung && gewinnanteilBelassen && einlageAlsKommanditeinlage

/-- § 139 Abs 2: Nehmen die übrigen Gesellschafter den Antrag nach Abs 1 Satz 2 nicht an, ist der Erbe befugt, ohne Einhaltung einer Kündigungsfrist sein Ausscheiden zu erklären (`ja`). Ohne einen solchen Antrag oder bei Annahme sagt der Absatz
    nichts (`offen`).
    @key p139/abs2 -/
def ausscheidenOhneKuendigungsfrist (antragGestellt antragAngenommen : Bool) : Wertung :=
  if antragGestellt && !antragAngenommen then .ja else .offen

/-- Ein Erbe, auf den die Frist des § 139 Abs 3 anzuwenden ist. -/
structure Erbe where
  /-- Tag der Einantwortung der Verlassenschaft. -/
  einantwortung : Datum
  /-- Der Erbe war bei der Einantwortung geschäftsfähig. -/
  geschaeftsfaehigBeiEinantwortung : Bool
  /-- Für den nicht geschäftsfähigen Erben war bei der Einantwortung bereits ein gesetzlicher Vertreter bestellt. -/
  vertreterBeiEinantwortungBestellt : Bool
  /-- Tag der späteren Bestellung eines gesetzlichen Vertreters, falls erfolgt. -/
  vertreterBestelltAm : Option Datum := none
  /-- Tag, an dem der Erbe geschäftsfähig wurde, falls eingetreten. -/
  geschaeftsfaehigGewordenAm : Option Datum := none

/-- Beginn der Dreimonatsfrist. -/
inductive Fristbeginn where
  /-- Die Frist beginnt an diesem Tag (der Tag zählt als Ereignistag, nicht mit). -/
  | am (tag : Datum)
  /-- Beginn zwischen zwei Lesarten (der früheren und der späteren der beiden Anknüpfungen des Satzes 2). -/
  | offenZwischen (frueh spaet : Datum)
  /-- Die Frist hat noch nicht begonnen (Satz 2: weder Vertreter bestellt noch Geschäftsfähigkeit eingetreten). -/
  | nochNichtBegonnen
  deriving DecidableEq, Repr

/-- § 139 Abs 3: Die Frist von drei Monaten läuft ab der Einantwortung (Satz 1). Ist der Erbe nicht geschäftsfähig und ist für ihn kein gesetzlicher Vertreter bestellt, läuft sie erst ab der Bestellung eines solchen oder ab dem Eintritt der
    Geschäftsfähigkeit (Satz 2); treten beide ein, sagt der Satz nicht, welche Anknüpfung gilt: zwei Lesarten (`offenZwischen`).
    @key p139/abs3/satz1
    @key p139/abs3/satz2 -/
def fristbeginn (e : Erbe) : Fristbeginn :=
  if e.geschaeftsfaehigBeiEinantwortung || e.vertreterBeiEinantwortungBestellt then .am e.einantwortung
  else match e.vertreterBestelltAm, e.geschaeftsfaehigGewordenAm with
    | none, none => .nochNichtBegonnen
    | some a, none => .am a
    | none, some b => .am b
    | some a, some b =>
      if a = b then .am a else if Datum.le a b then .offenZwischen a b else .offenZwischen b a

open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende) in
/-- Das Fristende bei Beginn am Tag `beginn`: drei Monate (Monatsfrist, Klemmregel von `Datum.plusMonate`), verschoben nach `Regel.zivilrecht`; `karfreitag` ist die offene Wertung, ob der Karfreitag wie ein Feiertag zählt (Issue #832). -/
def fristende (beginn : Datum) (karfreitag : Wertung := .offen) : Ende :=
  Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag (Datum.plusMonate beginn 3))

/-- Rechtzeitigkeit bei einem bestimmten Beginn: Vor dem Beginn `offen` (der Wortlaut nennt die Zeit vor der Einantwortung nicht), ab dem Beginn bis einschließlich zum Fristende `ja`, danach `nein`. -/
def rechtzeitigBeiBeginn (beginn tag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  if Datum.lt tag beginn then .offen else (fristende beginn karfreitag).rechtzeitig (Datum.toTag tag)

/-- § 139 Abs 3: Können die Erben ihre Rechte nach Abs 1 und 2 am Tag `tag` noch geltend machen? `nein` nach dem Fristende („nur innerhalb“); `offen`, wenn die Frist nicht oder bei einer Lesart noch nicht begonnen hat, oder wenn die Lesarten verschieden ausgehen.
    @key p139/abs3/satz1 -/
def geltendmachungRechtzeitig (b : Fristbeginn) (tag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  match b with
  | .nochNichtBegonnen => .offen
  | .am d => rechtzeitigBeiBeginn d tag karfreitag
  | .offenZwischen f s =>
    let w1 := rechtzeitigBeiBeginn f tag karfreitag
    let w2 := rechtzeitigBeiBeginn s tag karfreitag
    if w1 = w2 then w1 else .offen

/-- Haftung des Erben für die bis dahin entstandenen Gesellschaftsschulden (§ 139 Abs 4). -/
inductive ErbenHaftung where
  /-- Nur nach den Vorschriften des bürgerlichen Rechts über die Haftung des Erben für Nachlassverbindlichkeiten. -/
  | nurNachErbrecht
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  /-- Die Vorschrift sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 139 Abs 4: Scheidet der Erbe innerhalb der Frist des Abs 3 aus, wird innerhalb der Frist die Gesellschaft aufgelöst oder wird ihm die Stellung eines Kommanditisten eingeräumt, haftet er für die bis dahin entstandenen Gesellschaftsschulden nur nach Erbrecht.
    Jeder der drei Umstände wird als Wertung „innerhalb der Frist“ übergeben (etwa aus `geltendmachungRechtzeitig`); trifft keiner zu, sagt der Absatz nichts.
    @key p139/abs4 -/
def haftungDesErben (ausgeschiedenInFrist aufgeloestInFrist kommanditistInFrist : Wertung) : ErbenHaftung :=
  if ausgeschiedenInFrist = .ja || aufgeloestInFrist = .ja || kommanditistInFrist = .ja then .nurNachErbrecht
  else if ausgeschiedenInFrist = .offen || aufgeloestInFrist = .offen || kommanditistInFrist = .offen then .offen
  else .nichtGeregelt

/-- Gegenstand einer vertraglichen Abweichung von § 139. -/
inductive Abweichung where
  /-- Ausschluss der Anwendung der Abs 1 bis 4. -/
  | ausschlussAbs1bis4
  /-- Andere Bestimmung des Gewinnanteils des Erben für den Fall, dass er sein Verbleiben von der Stellung eines Kommanditisten abhängig macht. -/
  | gewinnanteilBeiKommanditistenstellung
  /-- Eine sonstige Abweichung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 139 Abs 5: Der Gesellschaftsvertrag kann die Anwendung der Abs 1 bis 4 nicht ausschließen (`nein`); der Gewinnanteil des Erben darf bei Kommanditistenstellung anders bestimmt sein als der des Erblassers (`ja`); für sonstige Abweichungen sagt der Absatz nichts (`offen`).
    @key p139/abs5 -/
def abweichungZulaessig (a : Abweichung) : Wertung :=
  match a with
  | .ausschlussAbs1bis4 => .nein
  | .gewinnanteilBeiKommanditistenstellung => .ja
  | .sonstige => .offen

/-! ## § 140: Ausschluss statt Auflösung -/

/-- Ergebnis zu § 140 Abs 1 Satz 1. -/
inductive Ausschluss where
  /-- Die Voraussetzungen des Satzes 1 liegen vor; ob das Gericht ausschließt, hängt von der Würdigung im Einzelfall ab (RS0061919). -/
  | voraussetzungenErfuellt
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  /-- Der Satz trägt den Ausschluss nicht (etwa weil die Klage nicht von allen übrigen Gesellschaftern erhoben wird). -/
  | nichtVonSatz1Gedeckt
  deriving DecidableEq, Repr

/-- § 140 Abs 1 Satz 1 und 2: Tritt in der Person eines Gesellschafters ein Umstand ein, der nach § 133 für jeden der übrigen das Recht begründet, die Auflösung zu verlangen, kann das Gericht auf Klage aller übrigen Gesellschafter
    den Ausschluss anstelle der Auflösung aussprechen. Der Klage steht nicht entgegen, dass nur ein Gesellschafter verbleibt (die Zahl der Verbleibenden ist unerheblich, `verbleibende_unerheblich`).
    Steht fest, dass die Klage nicht von allen übrigen erhoben wird, ist der Ausschluss nicht gedeckt (feststehend schlägt offen).
    @key p140/abs1/satz1
    @key p140/abs1/satz2 -/
def ausschlussMoeglich (umstandNach133 : Wertung) (klageAllerUebrigen : Bool) (_verbleibende : Nat) : Ausschluss :=
  if !klageAllerUebrigen then .nichtVonSatz1Gedeckt
  else match umstandNach133 with
    | .ja => .voraussetzungenErfuellt
    | .nein => .nichtVonSatz1Gedeckt
    | .offen => .offen

/-- Rechtsprechung (RS0062037): Übertretung des Konkurrenzverbots und mangelnde Mitarbeit sind ein Ausschließungsgrund; für andere Umstände sagt der Rechtssatz nichts (`offen`). -/
def ausschliessungsgrund (konkurrenzverbotUebertreten mangelndeMitarbeit : Bool) : Wertung :=
  if konkurrenzverbotUebertreten || mangelndeMitarbeit then .ja else .offen

/-- Wo die Verfehlungen liegen (RS0061919). -/
inductive Verfehlungen where
  /-- Der Grund liegt ausschließlich oder ganz überwiegend beim Beklagten. -/
  | beimBeklagtenUeberwiegend
  /-- Durch das Verhalten beider Teile ist die weitere Zusammenarbeit unmöglich geworden. -/
  | beiderseitig
  /-- Anders. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Indiz für die Billigkeitsprüfung. -/
inductive Indiz where
  /-- Regelfall: spricht für die Berechtigung der Klage. -/
  | spricht_fuer_Berechtigung
  /-- Regelfall: spricht gegen die Berechtigung. -/
  | spricht_gegen_Berechtigung
  /-- Umfassende Würdigung aller Umstände. -/
  | umfassendeWuerdigung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0061919): „im allgemeinen“ spricht es für die Klage, wenn der Grund ausschließlich oder ganz überwiegend beim Beklagten liegt, nicht aber, wenn das Verhalten beider Teile die Zusammenarbeit unmöglich gemacht hat; in jedem Fall ist eine umfassende
    Würdigung erforderlich. Das ist ein Indiz, keine Entscheidung. -/
def billigkeitsindiz (v : Verfehlungen) : Indiz :=
  match v with
  | .beimBeklagtenUeberwiegend => .spricht_fuer_Berechtigung
  | .beiderseitig => .spricht_gegen_Berechtigung
  | .sonstige => .umfassendeWuerdigung

/-- Rechtsprechung (RS0014235): Zeitverlauf allein reicht nicht, um auf einen Verzicht auf die Geltendmachung des wichtigen Grundes zu schließen; das Schweigen muss außerdem nach Treu und Glauben den Eindruck erwecken, das Recht nicht mehr ausüben zu wollen.
    Nur Zeitverlauf und kein erweckter Eindruck: `nein`; sonst sagt der Rechtssatz nichts (`offen`). -/
def verzichtAufGrund (nurZeitverlauf : Bool) (eindruckErweckt : Wertung) : Wertung :=
  if nurZeitverlauf && eindruckErweckt = .nein then .nein else .offen

/-- Anlass der Auseinandersetzung, der den Stichtag bestimmt. -/
inductive Anlass where
  /-- Sonstiges Ausscheiden (§ 137). -/
  | ausscheiden
  /-- Ausschluss aufgrund Klage nach § 140. -/
  | ausschluss
  deriving DecidableEq, Repr

/-- § 140 Abs 2 (und § 137 Abs 2 Satz 1): Beim Ausschluss ist für die Auseinandersetzung die Vermögenslage zur Zeit der Klageerhebung maßgebend, sonst die zur Zeit des Ausscheidens.
    @key p140/abs2 -/
def bewertungsstichtag (a : Anlass) (ausscheiden klageerhebung : Datum) : Datum :=
  match a with
  | .ausscheiden => ausscheiden
  | .ausschluss => klageerhebung

/-! ## § 141: Fortsetzungsbeschluss -/

/-- Auflösungsgrund, soweit § 141 an ihn anknüpft. Die Ziffern des § 131 UGB sind nicht Teil dieses Pakets; sie werden nur unter ihrer Nummer geführt. -/
inductive Aufloesungsgrund where
  /-- § 131 Z 4. -/
  | fall131Z4
  /-- § 131 Z 5. -/
  | fall131Z5
  /-- § 131 Z 6 erster Fall. -/
  | fall131Z6Erster
  /-- Auflösung infolge Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft (§ 144). -/
  | konkursGesellschaft
  /-- Jeder andere Auflösungsgrund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer den Fortbestand beschließen kann. -/
inductive Beschlusskreis where
  /-- Die Gesellschafter. -/
  | alleGesellschafter
  /-- Nur die verbleibenden Gesellschafter. -/
  | verbleibendeGesellschafter
  /-- Nicht nach § 141 (Konkurs der Gesellschaft: § 144). -/
  | nichtNachParagraph141
  deriving DecidableEq, Repr

/-- § 141 Abs 1 Satz 1 und 2: Die Gesellschafter können bei Auflösung den Fortbestand beschließen, ausgenommen die Auflösung infolge Konkurses der Gesellschaft (§ 144); in den Fällen des § 131 Z 4, 5 oder 6 erster Fall steht das Recht den verbleibenden Gesellschaftern zu
    (RS0123944: nur diese entscheiden).
    @key p141/abs1/satz1
    @key p141/abs1/satz2 -/
def fortsetzungsberechtigte (g : Aufloesungsgrund) : Beschlusskreis :=
  match g with
  | .konkursGesellschaft => .nichtNachParagraph141
  | .fall131Z4 | .fall131Z5 | .fall131Z6Erster => .verbleibendeGesellschafter
  | .sonstiger => .alleGesellschafter

/-- § 141 Abs 1 Satz 3: In den Fällen des Satzes 2 scheidet der Gesellschafter, in dessen Person der Auflösungsgrund eingetreten ist, infolge des Fortsetzungsbeschlusses aus (`ja`); für andere Auflösungsgründe sagt der Satz nichts (`offen`).
    @key p141/abs1/satz3 -/
def scheidetInfolgeBeschlussAus (g : Aufloesungsgrund) : Wertung :=
  match g with
  | .fall131Z4 | .fall131Z5 | .fall131Z6Erster => .ja
  | .konkursGesellschaft | .sonstiger => .offen

/-- Anlass für den Zeitpunkt des Ausscheidens nach § 141. -/
inductive Ausscheidensanlass where
  /-- Kündigung nach § 339 Abs 1 EO. -/
  | kuendigungNach339EO
  /-- Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters (Abs 3). -/
  | konkursUeberGesellschafter
  /-- Die übrigen Fälle. -/
  | sonstigerFall
  deriving DecidableEq, Repr

/-- § 141 Abs 2 und 3: Bei Kündigung nach § 339 Abs 1 EO scheidet der Gesellschafter mit dem Ende des Geschäftsjahrs aus, bei Konkurseröffnung über sein Vermögen gilt er mit dem Zeitpunkt der Konkurseröffnung als ausgeschieden,
    in den übrigen Fällen mit dem Wirksamwerden des Beschlusses.
    @key p141/abs2
    @key p141/abs3 -/
def ausscheidenszeitpunkt (a : Ausscheidensanlass) (geschaeftsjahrsende beschlussWirksam konkurseroeffnung : Datum) : Datum :=
  match a with
  | .kuendigungNach339EO => geschaeftsjahrsende
  | .konkursUeberGesellschafter => konkurseroeffnung
  | .sonstigerFall => beschlussWirksam

/-- Empfänger der Erklärung nach § 141 Abs 3. -/
inductive Erklaerungsempfaenger where
  /-- Der Masseverwalter. -/
  | masseverwalter
  /-- Die Vorschrift sagt nichts (kein Konkurs über das Vermögen eines Gesellschafters). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 141 Abs 3: Im Fall der Konkurseröffnung über das Vermögen eines Gesellschafters hat die Erklärung gegenüber dem Masseverwalter zu erfolgen.
    @key p141/abs3 -/
def erklaerungsempfaenger (a : Ausscheidensanlass) : Erklaerungsempfaenger :=
  match a with
  | .konkursUeberGesellschafter => .masseverwalter
  | _ => .nichtGeregelt

/-! ## § 142: Übergang des Gesellschaftsvermögens -/

/-- Rechtsfolge, wenn nur ein Gesellschafter verbleibt. -/
inductive Rechtsfolge142 where
  /-- Die Gesellschaft erlischt ohne Liquidation; das Vermögen geht im Weg der Gesamtrechtsnachfolge auf den verbleibenden Gesellschafter über. -/
  | erloschenMitGesamtrechtsnachfolge
  /-- Die Vorschrift sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 142 Abs 1: Verbleibt nur noch ein Gesellschafter, erlischt die Gesellschaft ohne Liquidation und das Vermögen geht im Weg der Gesamtrechtsnachfolge auf ihn über. Für null oder mehrere Verbleibende sagt die Vorschrift nichts.
    @key p142/abs1/satz1
    @key p142/abs1/satz2 -/
def nachVerbleibenEinesGesellschafters (verbleibende : Nat) : Rechtsfolge142 :=
  if verbleibende = 1 then .erloschenMitGesamtrechtsnachfolge else .nichtGeregelt

/-- § 142 Abs 2: Der ausscheidende Gesellschafter ist in sinngemäßer Anwendung der §§ 137 und 138 abzufinden: Die Abrechnung ist die des § 137.
    @key p142/abs2 -/
def abfindungBeiUebergang (erhielteBeiAuseinandersetzung : Int) : Abrechnung := abrechnung erhielteBeiAuseinandersetzung

/-! ## Sätze -/

/-- Abrechnung: positiver Saldo `abfindung`, negativer `ausgleich`, null `ausgeglichen` (Grenzfälle beidseitig). -/
theorem ausscheiden_abrechnung_beispiele :
    abrechnung 100 = .abfindung 100 ∧ abrechnung 1 = .abfindung 1 ∧ abrechnung 0 = .ausgeglichen ∧
    abrechnung (-1) = .ausgleich 1 ∧ abrechnung (-250) = .ausgleich 250 := by decide

/-- Abfindung und Ausgleich schließen einander aus: Aus einem Saldo folgt höchstens eines von beiden. -/
theorem abfindung_oder_ausgleich (s : Int) :
    (∃ n, abrechnung s = .abfindung n) → ¬ ∃ m, abrechnung s = .ausgleich m := by
  intro ⟨n, h⟩ ⟨m, h'⟩
  rw [h] at h'
  cases h'

/-- Der Zahlbetrag einer Abfindung ist der Saldo selbst (keine Rundung, keine Abzüge). -/
theorem abfindung_ist_saldo (s : Int) (h : 0 < s) : abrechnung s = .abfindung s.toNat := by
  simp [abrechnung, h]

/-- Überlassene Gegenstände: Rückgabe, kein Ersatz bei Zufall, anderer Schaden nicht geregelt. -/
theorem ausscheiden_gegenstand_beispiele :
    ueberlassenerGegenstand .vorhanden = .rueckgabe ∧ ueberlassenerGegenstand .zufaelligVerschlechtert = .rueckgabeOhneErsatz ∧
    ueberlassenerGegenstand .zufaelligAbhanden = .keinErsatz ∧ ueberlassenerGegenstand .andererSchaden = .nichtGeregelt := by decide

/-- Wertermittlung: Schätzung nur, soweit erforderlich. -/
theorem wertermittlung_beispiele :
    wertErmittlung true = .schaetzung ∧ wertErmittlung false = .keineSchaetzungVorgeschrieben := by decide

/-- Befreiung: Bei Haftung `ja`, sonst `offen`; Sicherheit statt Befreiung bei nicht fälliger Schuld, bei fälliger `none` (kein Umkehrschluss). -/
theorem ausscheiden_befreiung_beispiele :
    befreiungsanspruch true = .ja ∧ befreiungsanspruch false = .offen ∧
    sicherheitStattBefreiung false = some true ∧ sicherheitStattBefreiung true = none := by decide

/-- Rechtsprechung RS0061822: Gesellschaft und unbeschränkt haftende Gesellschafter haften für die Abfindung, für den Kommanditisten ist es offen. -/
theorem haftung_abfindung_beispiele :
    haftetFuerAbfindung .gesellschaft = .ja ∧ haftetFuerAbfindung .unbeschraenktHaftenderGesellschafter = .ja ∧
    haftetFuerAbfindung .kommanditist = .offen := by decide

/-- Rechtsprechung RS0061779: Eine Einigung auf die Abschichtungsbilanz ist für ein nicht mehr strittiges Guthaben nicht erforderlich. -/
theorem einigung_unerheblich (e e' : Bool) : guthabenGeltendmachbar true e = guthabenGeltendmachbar true e' := rfl

/-- Rechtsprechung RS0061779: Ein nicht mehr strittiges Guthaben ist geltend zu machen (`ja`), ein strittiges `offen`. -/
theorem guthaben_beispiele : guthabenGeltendmachbar true false = .ja ∧ guthabenGeltendmachbar false true = .offen := by decide

/-- § 138 Abs 1 Satz 1: Ein Drittel (Zähler 1, Nenner 3) von 900 Cent Gewinn ist 900 (mal Nenner), von 300 Cent Verlust −300; eine ungültige Beteiligung liefert `none`. -/
theorem anteil_schwebend_beispiele :
    anteilSchwebendeGeschaefte 900 ⟨1, 3⟩ = some 900 ∧ anteilSchwebendeGeschaefte (-300) ⟨1, 3⟩ = some (-300) ∧
    anteilSchwebendeGeschaefte 900 ⟨4, 3⟩ = none ∧ anteilSchwebendeGeschaefte 900 ⟨1, 0⟩ = none := by decide

/-- § 138 Abs 2: Am Schluss des Geschäftsjahrs kann verlangt werden, zwischendurch sagt der Absatz nichts. -/
theorem rechenschaft_beispiele :
    rechenschaftVerlangbar .schlussGeschaeftsjahr = some true ∧ rechenschaftVerlangbar .zwischendurch = none := by decide

/-- § 139 Abs 1 Satz 1 (RS0061855, RS0061859): vor der Einantwortung die Verlassenschaft, danach der zugelassene Erbe; der Legatar nur schuldrechtlich; ohne Klausel nichts geregelt. -/
theorem nach_tod_beispiele :
    nachTodDesGesellschafters true .zugelassenerErbe false = .verlassenschaft ∧ nachTodDesGesellschafters true .zugelassenerErbe true = .erbe ∧
    nachTodDesGesellschafters true .legatar true = .nurSchuldrechtlicherAnspruch ∧ nachTodDesGesellschafters true .sonstiger true = .nichtGeregelt ∧
    nachTodDesGesellschafters false .zugelassenerErbe true = .nichtGeregelt := by decide

/-- § 139 Abs 1 Satz 2 und Abs 2: Der Antrag braucht alle drei Elemente; ohne Antrag oder bei Annahme sagt Abs 2 nichts. -/
theorem erbenantrag_beispiele :
    antragNachSatz2 true true true = true ∧ antragNachSatz2 false true true = false ∧ antragNachSatz2 true false true = false ∧ antragNachSatz2 true true false = false ∧
    ausscheidenOhneKuendigungsfrist true false = .ja ∧ ausscheidenOhneKuendigungsfrist true true = .offen ∧ ausscheidenOhneKuendigungsfrist false false = .offen := by decide

/-- Beispiel: geschäftsfähiger Erbe, Einantwortung am 10. 1. 2027. -/
def beispielErbeGeschaeftsfaehig : Erbe := { einantwortung := ⟨2027, 1, 10⟩, geschaeftsfaehigBeiEinantwortung := true, vertreterBeiEinantwortungBestellt := false }

/-- Beispiel: nicht geschäftsfähiger Erbe ohne Vertreter; Vertreter am 1. 3. 2027 bestellt, Geschäftsfähigkeit am 1. 4. 2027 eingetreten. -/
def beispielErbeOhneVertreter : Erbe :=
  { einantwortung := ⟨2027, 1, 10⟩, geschaeftsfaehigBeiEinantwortung := false, vertreterBeiEinantwortungBestellt := false,
    vertreterBestelltAm := some ⟨2027, 3, 1⟩, geschaeftsfaehigGewordenAm := some ⟨2027, 4, 1⟩ }

/-- Fristbeginn (Satz 1 und 2): Beim geschäftsfähigen Erben die Einantwortung; beim nicht geschäftsfähigen ohne Vertreter bei nur einem Ereignis dieses, bei beiden zwischen den Lesarten, ohne Ereignis noch nicht begonnen. -/
theorem ausscheiden_fristbeginn_beispiele :
    fristbeginn beispielErbeGeschaeftsfaehig = .am ⟨2027, 1, 10⟩ ∧
    fristbeginn beispielErbeOhneVertreter = .offenZwischen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ ∧
    fristbeginn { beispielErbeOhneVertreter with geschaeftsfaehigGewordenAm := none } = .am ⟨2027, 3, 1⟩ ∧
    fristbeginn { beispielErbeOhneVertreter with vertreterBestelltAm := none } = .am ⟨2027, 4, 1⟩ ∧
    fristbeginn { beispielErbeOhneVertreter with vertreterBestelltAm := none, geschaeftsfaehigGewordenAm := none } = .nochNichtBegonnen ∧
    fristbeginn { beispielErbeOhneVertreter with vertreterBeiEinantwortungBestellt := true } = .am ⟨2027, 1, 10⟩ := by decide

/-- Grenzfall (§ 139 Abs 3 Satz 1, beidseitig): Einantwortung am 10. 1. 2027 (Sonntag): Das rechnerische Fristende 10. 4. 2027 ist ein Samstag, die Frist reicht bis Montag, 12. 4. 2027.
    Am 12. 4. rechtzeitig, am 13. 4. nicht; vor der Einantwortung (9. 1.) `offen`. -/
theorem frist_grenzfall :
    geltendmachungRechtzeitig (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 12⟩ = .ja ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 13⟩ = .nein ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 1, 10⟩ = .ja ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 1, 9⟩ = .offen := by decide +kernel

/-- Lesarten (§ 139 Abs 3 Satz 2): Mit Beginn am 1. 3. 2027 endet die Frist am 1. 6. 2027, mit Beginn am 1. 4. 2027 am 1. 7. 2027. Am 1. 6. rechtzeitig nach beiden Lesarten, am 2. 6. `offen`, am 2. 7. nach beiden nicht. -/
theorem frist_lesarten :
    geltendmachungRechtzeitig (fristbeginn beispielErbeOhneVertreter) ⟨2027, 6, 1⟩ = .ja ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeOhneVertreter) ⟨2027, 6, 2⟩ = .offen ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeOhneVertreter) ⟨2027, 7, 1⟩ = .offen ∧
    geltendmachungRechtzeitig (fristbeginn beispielErbeOhneVertreter) ⟨2027, 7, 2⟩ = .nein := by decide +kernel

/-- Noch nicht begonnene Frist: `offen`. -/
theorem frist_nicht_begonnen :
    geltendmachungRechtzeitig .nochNichtBegonnen ⟨2027, 6, 1⟩ = .offen := rfl

/-- § 139 Abs 4: Trifft einer der Umstände zu, haftet der Erbe nur nach Erbrecht; sonst offen oder nichts geregelt. -/
theorem ausscheiden_erbenhaftung_beispiele :
    haftungDesErben .ja .nein .nein = .nurNachErbrecht ∧ haftungDesErben .nein .nein .ja = .nurNachErbrecht ∧ haftungDesErben .offen .nein .ja = .nurNachErbrecht ∧
    haftungDesErben .offen .nein .nein = .offen ∧ haftungDesErben .nein .nein .nein = .nichtGeregelt := by decide

/-- § 139 Abs 5: Ausschluss `nein`, Gewinnanteil bei Kommanditistenstellung `ja`, sonst `offen`. -/
theorem ausscheiden_abweichung_beispiele :
    abweichungZulaessig .ausschlussAbs1bis4 = .nein ∧ abweichungZulaessig .gewinnanteilBeiKommanditistenstellung = .ja ∧ abweichungZulaessig .sonstige = .offen := by decide

/-- § 140 Abs 1 Satz 1: Alle Voraussetzungen `voraussetzungenErfuellt`; fehlt die Klage aller übrigen, nicht gedeckt, auch bei offenem Umstand (feststehend schlägt offen); bei offenem Umstand und Klage aller `offen`. -/
theorem ausscheiden_ausschluss_beispiele :
    ausschlussMoeglich .ja true 2 = .voraussetzungenErfuellt ∧ ausschlussMoeglich .ja false 2 = .nichtVonSatz1Gedeckt ∧
    ausschlussMoeglich .offen false 2 = .nichtVonSatz1Gedeckt ∧ ausschlussMoeglich .offen true 2 = .offen ∧ ausschlussMoeglich .nein true 2 = .nichtVonSatz1Gedeckt := by decide

/-- § 140 Abs 1 Satz 2: Die Zahl der nach dem Ausschluss Verbleibenden (auch nur einer) ändert das Ergebnis nicht. -/
theorem verbleibende_unerheblich (u : Wertung) (k : Bool) (n m : Nat) : ausschlussMoeglich u k n = ausschlussMoeglich u k m := rfl

/-- Rechtsprechung RS0062037 und RS0061919 und RS0014235 an Beispielen. -/
theorem rechtsprechung_140_beispiele :
    ausschliessungsgrund true false = .ja ∧ ausschliessungsgrund false true = .ja ∧ ausschliessungsgrund false false = .offen ∧
    billigkeitsindiz .beimBeklagtenUeberwiegend = .spricht_fuer_Berechtigung ∧ billigkeitsindiz .beiderseitig = .spricht_gegen_Berechtigung ∧ billigkeitsindiz .sonstige = .umfassendeWuerdigung ∧
    verzichtAufGrund true .nein = .nein ∧ verzichtAufGrund true .ja = .offen ∧ verzichtAufGrund true .offen = .offen ∧ verzichtAufGrund false .nein = .offen := by decide

/-- § 140 Abs 2 und § 137: Beim Ausscheiden der Tag des Ausscheidens, beim Ausschluss der Tag der Klageerhebung. -/
theorem stichtag_beispiele :
    bewertungsstichtag .ausscheiden ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ = ⟨2027, 3, 31⟩ ∧ bewertungsstichtag .ausschluss ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ = ⟨2027, 1, 15⟩ := by decide

/-- § 141 Abs 1: Wer beschließt (RS0123944), und Satz 3. -/
theorem fortsetzung_nach_beschluss_beispiele :
    fortsetzungsberechtigte .fall131Z4 = .verbleibendeGesellschafter ∧ fortsetzungsberechtigte .fall131Z5 = .verbleibendeGesellschafter ∧
    fortsetzungsberechtigte .fall131Z6Erster = .verbleibendeGesellschafter ∧ fortsetzungsberechtigte .konkursGesellschaft = .nichtNachParagraph141 ∧
    fortsetzungsberechtigte .sonstiger = .alleGesellschafter ∧
    scheidetInfolgeBeschlussAus .fall131Z4 = .ja ∧ scheidetInfolgeBeschlussAus .fall131Z6Erster = .ja ∧ scheidetInfolgeBeschlussAus .sonstiger = .offen ∧
    scheidetInfolgeBeschlussAus .konkursGesellschaft = .offen := by decide

/-- § 141 Abs 2 und 3: Zeitpunkt des Ausscheidens je Anlass. -/
theorem ausscheidenszeitpunkt_beispiele :
    ausscheidenszeitpunkt .kuendigungNach339EO ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ ⟨2027, 2, 1⟩ = ⟨2027, 12, 31⟩ ∧
    ausscheidenszeitpunkt .sonstigerFall ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ ⟨2027, 2, 1⟩ = ⟨2027, 5, 1⟩ ∧
    ausscheidenszeitpunkt .konkursUeberGesellschafter ⟨2027, 12, 31⟩ ⟨2027, 5, 1⟩ ⟨2027, 2, 1⟩ = ⟨2027, 2, 1⟩ ∧
    erklaerungsempfaenger .konkursUeberGesellschafter = .masseverwalter ∧ erklaerungsempfaenger .sonstigerFall = .nichtGeregelt := by decide

/-- § 142 Abs 1: Genau ein Verbleibender: erloschen mit Gesamtrechtsnachfolge; null oder mehrere: nicht geregelt. -/
theorem ausscheiden_uebergang_beispiele :
    nachVerbleibenEinesGesellschafters 1 = .erloschenMitGesamtrechtsnachfolge ∧ nachVerbleibenEinesGesellschafters 0 = .nichtGeregelt ∧
    nachVerbleibenEinesGesellschafters 2 = .nichtGeregelt := by decide

/-- § 142 Abs 2: Die Abfindung des Ausscheidenden ist die des § 137. -/
theorem abfindung_wie_137 (s : Int) : abfindungBeiUebergang s = abrechnung s := rfl

/-- Grenzfälle der Beteiligung (beidseitig): Nenner 1 und Zähler gleich Nenner sind gültig, Nenner 0 (auch mit Zähler 0) und Zähler über dem Nenner nicht; der Anteil ist Betrag mal Zähler. -/
theorem beteiligung_grenzfaelle :
    (Beteiligung.mk 1 1).gueltig = true ∧ (Beteiligung.mk 0 1).gueltig = true ∧ (Beteiligung.mk 2 1).gueltig = false ∧
    (Beteiligung.mk 0 0).gueltig = false ∧ (Beteiligung.mk 1 0).gueltig = false ∧
    anteilMalNenner 100 ⟨3, 4⟩ = some 300 ∧ anteilMalNenner 100 ⟨5, 4⟩ = none := by decide

/-- Grenzfall zum Karfreitag (§ 139 Abs 3): Beginn am 26. 12. 2026, rechnerisches Fristende Karfreitag, 26. 3. 2027. Am Samstag, 27. 3., ist die Rechtzeitigkeit nach der Voreinstellung `offen` (ohne Feiertag wäre die Frist am Freitag abgelaufen, mit Feiertag läuft sie bis Montag, 29. 3.); mit `ja` bzw. `nein` zum Karfreitag steht sie fest. -/
theorem frist_karfreitag :
    (fristende ⟨2026, 12, 26⟩).rechtzeitig (Datum.toTag ⟨2027, 3, 27⟩) = .offen ∧
    rechtzeitigBeiBeginn ⟨2026, 12, 26⟩ ⟨2027, 3, 27⟩ = .offen ∧
    geltendmachungRechtzeitig (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 27⟩ = .offen ∧
    geltendmachungRechtzeitig (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 27⟩ .ja = .ja ∧
    geltendmachungRechtzeitig (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 27⟩ .nein = .nein := by decide +kernel

/-- Erbenhaftung: Jeder der drei Umstände allein macht die Wertung `offen`, wenn er `offen` und keiner `ja` ist. -/
theorem erbenhaftung_offen_je_umstand :
    haftungDesErben .nein .offen .nein = .offen ∧ haftungDesErben .nein .nein .offen = .offen ∧
    haftungDesErben .nein .offen .offen = .offen ∧ haftungDesErben .nein .ja .offen = .nurNachErbrecht := by decide

end AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
