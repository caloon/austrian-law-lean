import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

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
* § 137, OGH **RS0061779** (`ECLI:AT:OGH0002:1989:RS0061779`, 6Ob585/88; 6Ob161/17w; 2017-11-21): »Die Einigung auf eine Abschichtungsbilanz im Sinne einer Feststellung mit Anerkennungswirkung ist kein Erfordernis für die Geltendmachung eines (in einem bestimmten Ausmaß nicht mehr strittigen) Auseinandersetzungsguthabens durch den ausgeschiedenen Gesellschafter.« Das Modell setzt es um (`einigungAufAbschichtungsbilanzErforderlich`, `einigung_unerheblich`).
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
* § 141 und § 142, OGH **RS0123943** (`ECLI:AT:OGH0002:2008:RS0123943`, 6Ob152/08h; 6Ob78/17i; 2017-07-07) und **RS0123945** (`ECLI:AT:OGH0002:2008:RS0123945`, 6Ob152/08h; 2008-08-07): betreffen die Anwendbarkeit auf Altgesellschaften nach § 907 Abs 9 UGB (Übergangsrecht); nicht modelliert.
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
* § 139 Abs 4: Haftet der Erbe, der nicht innerhalb der Frist ausscheidet usw., nach den allgemeinen Regeln? Der Absatz sagt es nicht; das Modell gibt `ErbenHaftung.nichtGeregelt`.
* § 140 Abs 1 Satz 1 sagt „kann“ der Ausschluss ausgesprochen werden; ob auch ohne Klage aller übrigen Gesellschafter ein Ausschluss nach dieser Vorschrift denkbar ist, sagt sie nicht. Das Modell gibt dann `Ausschluss.nichtVonSatz1Gedeckt`, nicht „unzulässig“.
* § 141 Abs 1 Satz 1 sagt nicht, mit welcher Mehrheit die Gesellschafter den Fortbestand beschließen; nicht modelliert.
* § 141 Abs 1 Satz 2 verweist auf § 131 Z 4, 5 und 6 erster Fall; das Modell liest die Ereignisse aus `OGAufloesung.Ereignis` (§ 131). Abs 3 (Konkurs eines Gesellschafters) ist ein Fall der Z 5.
* § 141 Abs 1 Satz 1 und § 144 Abs 1 sprechen von der Eröffnung des „Konkursverfahrens“ und vom „Insolvenzverfahren“ (§ 144 Abs 1: aufgehoben), § 131 Z 3 löst außer durch die Eröffnung auch durch die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren und durch die Nichteröffnung und Aufhebung mangels kostendeckenden Vermögens auf. Der Wortlaut des § 141 nimmt nur die Auflösung „in Folge der Eröffnung des Konkursverfahrens“ aus; die anderen Formen der Z 3 bleiben danach bei „die Gesellschafter“ (`Beschlusskreis.alleGesellschafter`, Satz `fortsetzung_andere_insolvenzformen`). Ob das gewollt ist, sagt der Wortlaut nicht (Wortlautfrage).
* § 139 Abs 3 sagt „nur innerhalb“: `Wertung.ja` aus `geltendmachungRechtzeitig` heißt nur „rechtzeitig“, nicht „die Rechte bestehen“.
* § 142 Abs 1 Satz 1: „Verbleibt nur noch ein Gesellschafter“: Für null oder mehr als einen verbleibenden Gesellschafter sagt die Vorschrift nichts; das Modell gibt `Rechtsfolge142.nichtGeregelt`.

## Befunde

* **Abfindung (`abrechnung`, `ausscheiden_abrechnung_beispiele`):** Ausgangspunkt ist, was der Ausscheidende bei fiktiver Auflösung zum Zeitpunkt des Ausscheidens erhielte; ein positiver Saldo ist in Geld auszuzahlen, bei einer verbleibenden Verbindlichkeit schuldet er den Ausgleich in entsprechender Höhe.
* **Zufall (`ueberlassenerGegenstand`):** Bei zufälligem Abhandenkommen oder zufälliger Verschlechterung kein Ersatz; für andere Schäden sagt § 137 nichts (`nichtGeregelt`).
* **Befreiung (`sicherheitStattBefreiung`):** Bei fälliger Schuld bleibt es bei der Befreiung; ob dort Sicherheit genügt, sagt § 137 nicht.
* **Stichtag (`bewertungsstichtag`, `stichtag_beispiele`):** Beim Ausscheiden zählt der Zeitpunkt des Ausscheidens, beim Ausschluss nach § 140 die Klageerhebung; Klageerhebung und Ausscheiden fallen auseinander.
* **Erben (`fristbeginn`, `geltendmachungRechtzeitig`):** Die Frist von drei Monaten beginnt mit der Einantwortung, bei einem nicht geschäftsfähigen Erben ohne Vertreter erst mit Bestellung oder Geschäftsfähigkeit; treten beide ein, sind zwei Lesarten möglich, und dazwischen ist das Ergebnis `offen`.
* **Fortsetzung (`fortsetzungsberechtigte`):** Wer beschließt, hängt vom Ereignis nach § 131 ab: in den Fällen der Z 4, 5, 6 erster Fall nur die verbleibenden Gesellschafter (RS0123944), bei Konkurs der Gesellschaft gilt § 144 (`Beschlusskreis.nichtNachParagraph141`); ohne Auflösung sagt § 141 nichts (`Beschlusskreis.keineAufloesung`).
* **Übergang (`nachVerbleibenEinesGesellschafters`):** Bleibt genau ein Gesellschafter, erlischt die Gesellschaft ohne Liquidation und das Vermögen geht im Weg der Gesamtrechtsnachfolge über.

**Annahmen:**
* § 142 Abs 2 sagt „in sinngemäßer Anwendung“ der §§ 137 und 138; das Modell wendet die Abrechnung des § 137 unverändert an (`abfindungBeiUebergang`); worin die Abweichung bei sinngemäßer Anwendung bestünde, sagt der Wortlaut nicht.
* Jede Fortsetzungsklausel zugunsten der Erben gilt als „anderes“ im Sinn des § 131 Z 4 (`todAlsEreignis`).
* Die Quote eines Gesellschafters leitet `quoteVon` aus der Beteiligung des § 109 Abs 1 ab (`OGAnmeldungBeteiligung.beteiligung`); ist sie offen, ist es auch die Quote.
* Beträge in ganzen Cent; Beteiligungen als Bruch mit ganzzahliger Kreuzmultiplikation (der Anteil ist mit dem Nenner multipliziert angegeben, keine Rundung).
* Der Eingabewert des Saldos (`abrechnung`) ist das Ergebnis der Abschichtungsbilanz (Gesamtabrechnung, RS0061746); ein negativer Wert ist eine verbleibende Verbindlichkeit des Ausscheidenden.
* Fristen: Dreimonatsfrist nach `Datum.plusMonate` (Monatsfrist endet am gleichen Tag des Monats, § 902 Abs 2 ABGB), das Fristende rückt nach `Regel.zivilrecht` (Art 5 EuFrÜb) auf den nächsten Werktag; ob der Karfreitag dabei mitzählt, ist eine offene Wertung (Issue #832).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 165 Mutanten, 139 gültig, 137 getötet, 2 überlebt, 26 ungültig (Fehler in einer Definition).
* Überlebende, beide gleichwertig: `fristbeginn`, `Datum.le` zu `Datum.lt` (bei gleichem Tag dasselbe Ergebnis); `ausscheidenInFrist`, vertauschte Operanden von `Wertung.und` (kommutativ).
* Sätze ohne brechenden Mutanten: `abfindung_oder_ausgleich`, `verbleibende_unerheblich`, `stichtag_beispiele`, `abfindung_wie_137` (einfache Gleichheiten über Definitionen, für die kein gültiger automatischer Mutant erzeugt wurde; nicht weiter untersucht).
* Definitionen ohne gültigen Mutanten: `anteilSchwebendeGeschaefte`, `bewertungsstichtag`, `ausscheidenszeitpunkt`, `abfindungBeiUebergang`; Handmutanten (je ein Eingriff in die Definition, alle durch Sätze dieses Moduls getötet): alle vier.

## Nicht modelliert

* @nicht-modelliert p138/abs1/satz2: Befugnis nach dem subjektiven Urteil der Gesellschaft („wie es ihr am vorteilhaftesten erscheint“); keine prüfbare Voraussetzung, nur Ermessen der Gesellschaft.
* Beschlussmehrheit und Form des Fortsetzungsbeschlusses (§ 141 Abs 1 Satz 1) nennt die Vorschrift nicht; das Modell führt nur, wer beschlussberechtigt ist (`fortsetzungsberechtigte`).
* Die Übergangsregelung für Altgesellschaften (§ 907 Abs 9 UGB), die vertragliche Abweichung von den §§ 137 bis 142 und die Abschichtungsbilanz selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 137 bis 142 UGB (Auseinandersetzung mit dem ausscheidenden Gesellschafter, Erben, Ausschluss, Fortsetzungsbeschluss), OGH RS0014235, RS0061746, RS0061758, RS0061779, RS0061822, RS0061855, RS0061859, RS0061919, RS0061940, RS0062037, RS0062054, RS0074939, RS0107982, RS0123943, RS0123944, RS0123945, RS0124996, RS0129331, RS0131365, RS0133206, RS0134015 | `ausscheiden_abrechnung_beispiele`, `abfindung_oder_ausgleich`, `abfindung_ist_saldo`, `ausscheiden_gegenstand_beispiele`, `wertermittlung_beispiele`, `ausscheiden_befreiung_beispiele`

namespace AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beteiligung (gemeinsamer Baustein für die Verteilung unter den Gesellschaftern) -/

/-- Die Quote eines einzelnen Gesellschafters als Bruch (Zähler durch Nenner). Die Beteiligung aller Gesellschafter nach § 109 Abs 1 UGB ist `OGAnmeldungBeteiligung.Beteiligung`; `quoteVon` leitet daraus die Quote eines Gesellschafters ab.
    Beträge werden mit dem Nenner multipliziert angegeben (ganzzahlige Kreuzmultiplikation, ohne Rundung). -/
structure Quote where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Eine Quote ist gültig, wenn der Nenner nicht null ist und der Zähler den Nenner nicht übersteigt. -/
def Quote.gueltig (b : Quote) : Bool := 0 < b.nenner && b.zaehler ≤ b.nenner

/-- Der auf die Quote entfallende Anteil an `betrag`, mit dem Nenner multipliziert (Anteil mal Nenner = `betrag * zaehler`); `none` bei ungültiger Quote. -/
def anteilMalNenner (betrag : Int) (b : Quote) : Option Int :=
  if b.gueltig then some (betrag * b.zaehler) else none

/-- Die Quote des Gesellschafters an der Stelle `i` (von null gezählt) nach der Beteiligung des § 109 Abs 1 (`OGAnmeldungBeteiligung.beteiligung`): bei Kapitalanteilen sein Zähler zum gemeinsamen Nenner, bei gleichen Teilen eins zur Zahl der Gesellschafter;
    `none`, wenn die Beteiligung offen ist oder der Gesellschafter nicht vorkommt (kein Raten). -/
def quoteVon (b : AustrianLawLean.UGB.OGAnmeldungBeteiligung.Beteiligung) (i : Nat) : Option Quote :=
  match b with
  | .nachKapitalanteilen zaehler nenner => (zaehler[i]?).map (fun z => ⟨z, nenner⟩)
  | .gleicheTeile anzahl => if i < anzahl then some ⟨1, anzahl⟩ else none
  | .offen => none

/-- Ob eine „kann“-Vorschrift eine Maßnahme trägt (§ 140, § 146 Abs 2, § 147, § 166 Abs 3): `gedeckt`, wenn alle genannten Voraussetzungen feststehen; `nichtGedeckt`, wenn feststeht, dass eine fehlt (die Vorschrift trägt die Maßnahme dann nicht, sagt aber nicht, dass sie unzulässig ist);
    sonst `offen`. Kein Umkehrschluss auf „verboten“. -/
inductive Deckung where
  /-- Die Vorschrift trägt die Maßnahme. -/
  | gedeckt
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  /-- Die Vorschrift trägt die Maßnahme nicht. -/
  | nichtGedeckt
  deriving DecidableEq, Repr

/-- Die Deckung aus der Kleene-Verknüpfung der Voraussetzungen: `ja` gedeckt, `nein` nicht gedeckt, `offen` offen. -/
def Deckung.ofWertung : Wertung → Deckung
  | .ja => .gedeckt
  | .nein => .nichtGedeckt
  | .offen => .offen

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

/-- Rechtsprechung (RS0061779): Für ein nicht mehr strittiges Auseinandersetzungsguthaben ist eine Einigung auf die Abschichtungsbilanz kein Erfordernis der Geltendmachung (`nein`); für ein strittiges Guthaben sagt der Rechtssatz nichts (`offen`).
    Ob das Guthaben im Übrigen geltend gemacht werden kann, sagt der Rechtssatz nicht. -/
def einigungAufAbschichtungsbilanzErforderlich (nichtMehrStrittig : Bool) : Wertung :=
  if nichtMehrStrittig then .nein else .offen

/-! ## § 138: Schwebende Geschäfte -/

/-- § 138 Abs 1 Satz 1: Der ausgeschiedene Gesellschafter nimmt am Gewinn und Verlust der schwebenden Geschäfte teil (nach seiner Beteiligung; der Wortlaut nennt den Maßstab nicht, das Modell nimmt die Beteiligung nach § 109 UGB an, Annahme; die Quote leitet `quoteVon` aus `OGAnmeldungBeteiligung.beteiligung` ab).
    Ergebnis mit dem Nenner multipliziert; `ergebnisSchwebend` negativ: Verlust.
    @key p138/abs1/satz1 -/
def anteilSchwebendeGeschaefte (ergebnisSchwebend : Int) (b : Quote) : Option Int := anteilMalNenner ergebnisSchwebend b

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

/-- Das Ereignis „Tod eines Gesellschafters“ des § 131 Z 4 (`OGAufloesung.Ereignis.todEinesGesellschafters`): Die Fortsetzung mit den Erben im Gesellschaftsvertrag ist ein „anderes“ im Sinn der Z 4 (Annahme: jede solche Klausel ist es).
    Der Tod löst also nur ohne Erbenklausel auf; mit ihr besteht die Gesellschaft nach § 139 Abs 1 mit der Verlassenschaft und den Erben fort. -/
def todAlsEreignis (fortsetzungMitErbenVereinbart : Bool) : AustrianLawLean.UGB.OGAufloesung.Ereignis :=
  .todEinesGesellschafters fortsetzungMitErbenVereinbart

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

/-- § 139 Abs 3: Ist der Tag `tag` noch innerhalb der Frist von drei Monaten? „nur innerhalb“ ist eine notwendige Bedingung: `nein` nach dem Fristende; `ja` heißt nur „rechtzeitig“, die übrigen Voraussetzungen der Rechte aus Abs 1 und 2 sagt die Vorschrift hier nicht;
    `offen`, wenn die Frist nicht oder bei einer Lesart noch nicht begonnen hat, oder wenn die Lesarten verschieden ausgehen.
    @key p139/abs3/satz1 -/
def geltendmachungRechtzeitig (b : Fristbeginn) (tag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  match b with
  | .nochNichtBegonnen => .offen
  | .am d => rechtzeitigBeiBeginn d tag karfreitag
  | .offenZwischen f s =>
    let w1 := rechtzeitigBeiBeginn f tag karfreitag
    let w2 := rechtzeitigBeiBeginn s tag karfreitag
    if w1 = w2 then w1 else .offen

/-- § 139 Abs 2 und 3: Die Befugnis zum Ausscheiden ohne Kündigungsfrist besteht „nur innerhalb“ der Frist des Abs 3, die für die Rechte „nach Abs 1 und 2“ gilt: Das Ergebnis verbindet Abs 2 mit der Rechtzeitigkeit (Kleene-Und);
    `nein` nach dem Fristende (feststehend schlägt offen), `ja` nur, wenn Abs 2 `ja` ergibt und die Frist feststeht eingehalten ist. -/
def ausscheidenInFrist (antragGestellt antragAngenommen : Bool) (b : Fristbeginn) (tag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  Wertung.und (ausscheidenOhneKuendigungsfrist antragGestellt antragAngenommen) (geltendmachungRechtzeitig b tag karfreitag)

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

open AustrianLawLean.UGB.OGAufloesung in
/-- § 140 Abs 1 Satz 1 mit § 133 Abs 2: Der Umstand „nach § 133“ ist der wichtige Grund des `OGAufloesung.wichtigerGrund` (Pflichtverstoß des anderen Gesellschafters, sonst die Wertung des Aufrufers). -/
def ausschlussBeiPflichtverstoss (p : Pflichtverstoss) (sonstigerGrund : Wertung) (klageAllerUebrigen : Bool) (verbleibende : Nat) : Ausschluss :=
  ausschlussMoeglich (wichtigerGrund p sonstigerGrund) klageAllerUebrigen verbleibende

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
  /-- Das Regelbeispiel (Grund überwiegend beim Beklagten) trifft nicht zu (mehr sagt der Rechtssatz nicht). -/
  | regelbeispielTrifftNichtZu
  /-- Umfassende Würdigung aller Umstände. -/
  | umfassendeWuerdigung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0061919): „im allgemeinen“ spricht es für die Klage, wenn der Grund ausschließlich oder ganz überwiegend beim Beklagten liegt, nicht aber, wenn das Verhalten beider Teile die Zusammenarbeit unmöglich gemacht hat; in jedem Fall ist eine umfassende
    Würdigung erforderlich. Das ist ein Indiz, keine Entscheidung. -/
def billigkeitsindiz (v : Verfehlungen) : Indiz :=
  match v with
  | .beimBeklagtenUeberwiegend => .spricht_fuer_Berechtigung
  | .beiderseitig => .regelbeispielTrifftNichtZu
  | .sonstige => .umfassendeWuerdigung

/-- Rechtsprechung (RS0014235): Zeitverlauf allein reicht nicht, um auf einen Verzicht auf die Geltendmachung des wichtigen Grundes zu schließen; das Schweigen muss außerdem nach Treu und Glauben den Eindruck erwecken, das Recht nicht mehr ausüben zu wollen.
    Der erweckte Eindruck ist eine notwendige Bedingung: Steht fest, dass er nicht erweckt wurde, kein Verzicht (`nein`); sonst sagt der Rechtssatz nichts (`offen`, auch bei erwecktem Eindruck). -/
def verzichtAufGrund (eindruckErweckt : Wertung) : Wertung :=
  if eindruckErweckt = .nein then .nein else .offen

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

open AustrianLawLean.UGB.OGAufloesung (Ereignis Insolvenzereignis Ausgang aufloesung)

/-- Die Auflösung in Folge der Eröffnung des Konkursverfahrens über das Vermögen der Gesellschaft (§§ 141 Abs 1 Satz 1, 143 Abs 1, 144 Abs 1): die rechtskräftige Konkurseröffnung nach § 131 Z 3 (`OGAufloesung.Ereignis.insolvenzGesellschaft`).
    Wortlautlesart: Die Abänderung der Bezeichnung des Sanierungsverfahrens, die Nichteröffnung und die Aufhebung mangels Vermögens (ebenfalls Z 3) sind keine „Eröffnung des Konkursverfahrens“ und gehören nicht dazu (siehe Spannungen). -/
def konkursDerGesellschaft : Ereignis → Bool
  | .insolvenzGesellschaft (.konkurseroeffnung r) => r
  | _ => false

/-- Die anderen Gründe der Z 3 (Abänderung, Nichteröffnung und Aufhebung mangels Vermögens), die der Wortlaut der §§ 141, 143 und 144 nicht nennt. -/
def andereInsolvenzformDerGesellschaft : Ereignis → Bool
  | .insolvenzGesellschaft e => e.istGrund && !(konkursDerGesellschaft (.insolvenzGesellschaft e))
  | _ => false

/-- Die Fälle des § 131 Z 4, 5 und 6 erster Fall (Tod, Insolvenz eines Gesellschafters, Kündigung), in denen das Recht den verbleibenden Gesellschaftern zusteht. -/
def fallDesSatz2 : Ereignis → Bool
  | .todEinesGesellschafters _ | .insolvenzGesellschafter _ _ | .kuendigung _ => true
  | _ => false

/-- Wer den Fortbestand beschließen kann. -/
inductive Beschlusskreis where
  /-- Die Gesellschafter. -/
  | alleGesellschafter
  /-- Nur die verbleibenden Gesellschafter. -/
  | verbleibendeGesellschafter
  /-- Nicht nach § 141 (Konkurs der Gesellschaft: § 144). -/
  | nichtNachParagraph141
  /-- Es liegt keine Auflösung nach § 131 vor; § 141 sagt dazu nichts. -/
  | keineAufloesung
  /-- Ob eine Auflösung vorliegt, hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 141 Abs 1 Satz 1 und 2: Die Gesellschafter können bei Auflösung den Fortbestand beschließen, ausgenommen die Auflösung infolge Konkurses der Gesellschaft (§ 144); in den Fällen des § 131 Z 4, 5 oder 6 erster Fall steht das Recht den verbleibenden Gesellschaftern zu
    (RS0123944: nur diese entscheiden). Das Ereignis ist das des § 131 (`OGAufloesung.aufloesung`); ohne Auflösung sagt § 141 nichts. Die anderen Formen der Z 3 nimmt der Wortlaut nicht aus: Sie fallen unter „die Gesellschafter“ (Wortlautlesart, Spannungen).
    @key p141/abs1/satz1
    @key p141/abs1/satz2 -/
def fortsetzungsberechtigte (e : Ereignis) : Beschlusskreis :=
  match aufloesung e with
  | .keinGrundNachP131 => .keineAufloesung
  | .offen => .offen
  | .aufgeloest =>
    if konkursDerGesellschaft e then .nichtNachParagraph141
    else if fallDesSatz2 e then .verbleibendeGesellschafter
    else .alleGesellschafter

/-- § 141 Abs 1 Satz 3: In den Fällen des Satzes 2 scheidet der Gesellschafter, in dessen Person der Auflösungsgrund eingetreten ist, infolge des Fortsetzungsbeschlusses aus (`ja`); für andere Auflösungsgründe und ohne Auflösung sagt der Satz nichts (`offen`).
    @key p141/abs1/satz3 -/
def scheidetInfolgeBeschlussAus (e : Ereignis) : Wertung :=
  match aufloesung e with
  | .aufgeloest => if fallDesSatz2 e then .ja else .offen
  | _ => .offen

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

/-- § 142 Abs 2: Der ausscheidende Gesellschafter ist in sinngemäßer Anwendung der §§ 137 und 138 abzufinden. Das Modell wendet die Abrechnung des § 137 unverändert an (Annahme: „sinngemäß“ ändert die Rechenart nicht).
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

/-- Rechtsprechung RS0061779: Für ein nicht mehr strittiges Guthaben ist die Einigung nicht erforderlich (`nein`), für ein strittiges sagt der Rechtssatz nichts (`offen`, nicht „erforderlich“). -/
theorem einigung_guthaben_beispiele :
    einigungAufAbschichtungsbilanzErforderlich true = .nein ∧ einigungAufAbschichtungsbilanzErforderlich false = .offen := by decide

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
    billigkeitsindiz .beimBeklagtenUeberwiegend = .spricht_fuer_Berechtigung ∧ billigkeitsindiz .beiderseitig = .regelbeispielTrifftNichtZu ∧ billigkeitsindiz .sonstige = .umfassendeWuerdigung ∧
    verzichtAufGrund .nein = .nein ∧ verzichtAufGrund .ja = .offen ∧ verzichtAufGrund .offen = .offen := by decide

/-- § 140 Abs 2 und § 137: Beim Ausscheiden der Tag des Ausscheidens, beim Ausschluss der Tag der Klageerhebung. -/
theorem stichtag_beispiele :
    bewertungsstichtag .ausscheiden ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ = ⟨2027, 3, 31⟩ ∧ bewertungsstichtag .ausschluss ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ = ⟨2027, 1, 15⟩ := by decide

/-- § 141 Abs 1: Wer beschließt (RS0123944), und Satz 3, an den Ereignissen des § 131 (`OGAufloesung.Ereignis`). -/
theorem fortsetzung_nach_beschluss_beispiele :
    fortsetzungsberechtigte (.todEinesGesellschafters false) = .verbleibendeGesellschafter ∧
    fortsetzungsberechtigte (.insolvenzGesellschafter (.konkurseroeffnung true) false) = .verbleibendeGesellschafter ∧
    fortsetzungsberechtigte (.kuendigung .ja) = .verbleibendeGesellschafter ∧
    fortsetzungsberechtigte (.insolvenzGesellschaft (.konkurseroeffnung true)) = .nichtNachParagraph141 ∧
    fortsetzungsberechtigte (.gesellschafterbeschluss .ja) = .alleGesellschafter ∧ fortsetzungsberechtigte (.gerichtlicheEntscheidung true) = .alleGesellschafter ∧
    fortsetzungsberechtigte (.todEinesGesellschafters true) = .keineAufloesung ∧ fortsetzungsberechtigte (.kuendigung .offen) = .offen ∧
    scheidetInfolgeBeschlussAus (.todEinesGesellschafters false) = .ja ∧ scheidetInfolgeBeschlussAus (.kuendigung .ja) = .ja ∧
    scheidetInfolgeBeschlussAus (.gesellschafterbeschluss .ja) = .offen ∧ scheidetInfolgeBeschlussAus (.todEinesGesellschafters true) = .offen ∧
    scheidetInfolgeBeschlussAus (.insolvenzGesellschaft (.konkurseroeffnung true)) = .offen := by decide

/-- Die anderen Formen der Z 3 (Wortlautfrage zu § 141 Abs 1 Satz 1): Nach dem Wortlaut nimmt der Satz nur die „Eröffnung des Konkursverfahrens“ aus; Abänderung, Nichteröffnung und Aufhebung mangels Vermögens (alle rechtskräftig) fallen unter „die Gesellschafter“.
    Eine nicht rechtskräftige Eröffnung löst nicht auf (`keineAufloesung`). -/
theorem fortsetzung_andere_insolvenzformen :
    fortsetzungsberechtigte (.insolvenzGesellschaft .abaenderungSanierungInKonkurs) = .alleGesellschafter ∧
    fortsetzungsberechtigte (.insolvenzGesellschaft (.nichteroeffnungMangelsVermoegen true)) = .alleGesellschafter ∧
    fortsetzungsberechtigte (.insolvenzGesellschaft (.aufhebungMangelsVermoegen true)) = .alleGesellschafter ∧
    fortsetzungsberechtigte (.insolvenzGesellschaft (.konkurseroeffnung false)) = .keineAufloesung ∧
    andereInsolvenzformDerGesellschaft (.insolvenzGesellschaft .abaenderungSanierungInKonkurs) = true ∧
    andereInsolvenzformDerGesellschaft (.insolvenzGesellschaft (.konkurseroeffnung true)) = false := by decide

/-- § 139 Abs 1 und § 131 Z 4: Mit Fortsetzungsklausel zugunsten der Erben löst der Tod nicht auf; ohne sie löst er auf und § 139 Abs 1 sagt nichts. -/
theorem tod_und_p131_z4_beispiele :
    aufloesung (todAlsEreignis true) = .keinGrundNachP131 ∧ nachTodDesGesellschafters true .zugelassenerErbe true = .erbe ∧
    aufloesung (todAlsEreignis false) = .aufgeloest ∧ nachTodDesGesellschafters false .zugelassenerErbe true = .nichtGeregelt := by decide

/-- § 139 Abs 1 und § 131 Z 4: Löst der Tod auf, besteht keine Fortsetzung mit den Erben nach § 139 Abs 1 (beide Aussagen zugleich sind ausgeschlossen). -/
theorem tod_aufgeloest_keine_erbenfortsetzung (k : Bool) (n : Nachfolger) (e : Bool) :
    aufloesung (todAlsEreignis k) = .aufgeloest → nachTodDesGesellschafters k n e = .nichtGeregelt := by
  cases k <;> simp [todAlsEreignis, aufloesung, Ausgang.ofBool, nachTodDesGesellschafters]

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

/-- § 142 Abs 2 (Annahme „sinngemäß = unverändert“): Das Modell rechnet die Abfindung wie § 137; der Satz hält die Annahme fest, er ist keine Aussage des Wortlauts. -/
theorem abfindung_wie_137 (s : Int) : abfindungBeiUebergang s = abrechnung s := rfl

/-- Grenzfälle der Beteiligung (beidseitig): Nenner 1 und Zähler gleich Nenner sind gültig, Nenner 0 (auch mit Zähler 0) und Zähler über dem Nenner nicht; der Anteil ist Betrag mal Zähler. -/
theorem beteiligung_grenzfaelle :
    (Quote.mk 1 1).gueltig = true ∧ (Quote.mk 0 1).gueltig = true ∧ (Quote.mk 2 1).gueltig = false ∧
    (Quote.mk 0 0).gueltig = false ∧ (Quote.mk 1 0).gueltig = false ∧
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

/-- § 139 Abs 2 mit der Frist des Abs 3 (beidseitig): Innerhalb der Frist `ja` bei nicht angenommenem Antrag; am Tag nach dem Fristende `nein`, auch wenn der Antrag nicht angenommen wurde; vor dem Beginn und bei angenommenem Antrag `offen`. -/
theorem ausscheiden_in_frist_beispiele :
    ausscheidenInFrist true false (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 12⟩ = .ja ∧
    ausscheidenInFrist true false (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 13⟩ = .nein ∧
    ausscheidenInFrist true false (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 1, 9⟩ = .offen ∧
    ausscheidenInFrist true true (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 12⟩ = .offen ∧
    ausscheidenInFrist true true (fristbeginn beispielErbeGeschaeftsfaehig) ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- § 140 Abs 1 mit § 133 Abs 2: Eine vorsätzliche Verletzung einer wesentlichen Verpflichtung ist der Umstand; einfache Fahrlässigkeit genügt nicht (dann bestimmt allein der sonstige Grund). -/
theorem ausschluss_pflichtverstoss_beispiele :
    ausschlussBeiPflichtverstoss ⟨.ja, true, false, false⟩ .nein true 2 = .voraussetzungenErfuellt ∧
    ausschlussBeiPflichtverstoss ⟨.ja, false, false, false⟩ .nein true 2 = .nichtVonSatz1Gedeckt ∧
    ausschlussBeiPflichtverstoss ⟨.ja, false, false, false⟩ .offen true 2 = .offen ∧
    ausschlussBeiPflichtverstoss ⟨.ja, true, false, false⟩ .nein false 2 = .nichtVonSatz1Gedeckt := by decide

/-- Quote aus der Beteiligung des § 109 Abs 1: Kapitalanteile 300 und 100 (gemeinsamer Nenner 400) ergeben 300 zu 400 und 100 zu 400; gleiche Teile unter drei Gesellschaftern ein Drittel; eine offene Beteiligung oder ein nicht vorhandener Gesellschafter `none`. -/
theorem quote_von_beispiele :
    quoteVon (.nachKapitalanteilen [300, 100] 400) 0 = some ⟨300, 400⟩ ∧ quoteVon (.nachKapitalanteilen [300, 100] 400) 1 = some ⟨100, 400⟩ ∧
    quoteVon (.nachKapitalanteilen [300, 100] 400) 2 = none ∧ quoteVon (.gleicheTeile 3) 2 = some ⟨1, 3⟩ ∧ quoteVon (.gleicheTeile 3) 3 = none ∧
    quoteVon .offen 0 = none := by decide

/-- Die Deckung folgt der Wertung: `ja` gedeckt, `nein` nicht gedeckt, `offen` offen. -/
theorem deckung_von_wertung_beispiele :
    Deckung.ofWertung .ja = .gedeckt ∧ Deckung.ofWertung .nein = .nichtGedeckt ∧ Deckung.ofWertung .offen = .offen := by decide

/-- § 139 Abs 2 und 3 am Karfreitag: Beginn am 26. 12. 2026, rechnerisches Fristende Karfreitag, 26. 3. 2027; am Samstag, 27. 3., ist die Befugnis zum Ausscheiden `offen`; zählt der Karfreitag nicht, ist die Frist abgelaufen (`nein`). -/
theorem ausscheiden_in_frist_karfreitag :
    ausscheidenInFrist true false (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 27⟩ = .offen ∧
    ausscheidenInFrist true false (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 27⟩ .nein = .nein ∧
    ausscheidenInFrist true false (.am ⟨2026, 12, 26⟩) ⟨2027, 3, 26⟩ = .ja := by decide +kernel

/-- Die anderen Formen der Z 3 sind nur die Insolvenzereignisse über die Gesellschaft, die nicht die Konkurseröffnung sind; andere Ereignisse nicht. -/
theorem andere_insolvenzform_nur_z3 :
    andereInsolvenzformDerGesellschaft (.kuendigung .ja) = false ∧ andereInsolvenzformDerGesellschaft .sonstiges = false ∧
    andereInsolvenzformDerGesellschaft (.insolvenzGesellschafter .abaenderungSanierungInKonkurs false) = false ∧
    andereInsolvenzformDerGesellschaft (.insolvenzGesellschaft (.nichteroeffnungMangelsVermoegen false)) = false := by decide

end AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
