import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Ausschuesse30g
import AustrianLawLean.GmbHG.Vertretung18

/-!
# Aufsichtsrat: Sitzungen, Einberufung, Überwachung und zustimmungspflichtige Geschäfte (§§ 30h bis 30j GmbHG)

Das Modul erfasst die Teilnahme an den Sitzungen des Aufsichtsrats und seiner Ausschüsse (§ 30h), das Verlangen nach Einberufung, die Frist der Sitzung, die Selbsteinberufung und die Zahl der Sitzungen (§ 30i) sowie die Überwachung, das Berichtsverlangen, die zustimmungspflichtigen Geschäfte mit den Betragsgrenzen und das Verbot, Obliegenheiten durch andere ausüben zu lassen (§ 30j). Es nutzt die Module `GmbHG.Ausschuesse30g` (Beschlussfähigkeit, Nichtigkeit von Beschlüssen, Beiziehung des Prüfers, schriftliche Stimmabgabe), `GmbHG.Vertretung18` (Wirkung einer Beschränkung gegen Dritte), `UGB.RechnungslegungBegriffe` (Beteiligung und Tochterunternehmen nach § 189a UGB) und `UGB.AbschlusspruefungUnabhaengigkeit` (Verbot des § 271c UGB) und verändert sie nicht.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 30h (`NOR40275545`), § 30i (`NOR12039470`), § 30j (`NOR40167762`).

Zitate:
* **§ 30h GmbHG:**
  * § 30h Abs 1 Satz 1: „An den Sitzungen des Aufsichtsrats und seiner Ausschüsse dürfen Personen, die weder dem Aufsichtsrat angehören noch Geschäftsführer sind, nicht teilnehmen.“
  * § 30h Abs 1 Satz 2: „Sachverständige und Auskunftspersonen können zur Beratung über einzelne Gegenstände zugezogen werden.“
  * § 30h Abs 1 Satz 3: „Den Sitzungen, die sich mit der Prüfung des Jahresabschlusses (Konzernabschlusses), des Vorschlags für die Gewinnverteilung und des Lageberichts beschäftigen, sind jedenfalls der Abschlussprüfer (Konzernabschlussprüfer) und der Prüfer der (konsolidierten) Nachhaltigkeitsberichterstattung zuzuziehen.“
  * § 30h Abs 2: „Aufsichtsratsmitglieder, die dem Ausschuß nicht angehören, können an den Ausschußsitzungen teilnehmen, wenn der Gesellschaftsvertrag oder der Vorsitzende des Aufsichtsrats nichts anderes bestimmt.“
  * § 30h Abs 3 Satz 1: „Der Gesellschaftsvertrag kann zulassen, daß an den Sitzungen des Aufsichtsrats und seiner Ausschüsse Personen, die dem Aufsichtsrat nicht angehören, an Stelle von Aufsichtsratsmitgliedern teilnehmen können, wenn sie von diesen hiezu schriftlich ermächtigt sind.“
  * § 30h Abs 3 Satz 2: „Sie können auch schriftliche Stimmabgaben der Aufsichtsratsmitglieder überreichen.“
* **§ 30i GmbHG:**
  * § 30i Abs 1 Satz 1: „Jedes Aufsichtsratsmitglied oder die Geschäftsführer können unter Angabe des Zwecks und der Gründe verlangen, daß der Vorsitzende des Aufsichtsrats unverzüglich den Aufsichtsrat einberuft.“
  * § 30i Abs 1 Satz 2: „Die Sitzung muß binnen zwei Wochen nach der Einberufung stattfinden.“
  * § 30i Abs 2: „Wird einem von mindestens zwei Aufsichtsratsmitgliedern oder von den Geschäftsführern geäußerten Verlangen nicht entsprochen, so können die Antragsteller unter Mitteilung des Sachverhalts selbst den Aufsichtsrat einberufen.“
  * § 30i Abs 3 Satz 1: „Der Aufsichtsrat muß mindestens viermal im Geschäftsjahr eine Sitzung abhalten.“
  * § 30i Abs 3 Satz 2: „Die Sitzungen haben vierteljährlich stattzufinden.“
* **§ 30j GmbHG:**
  * § 30j Abs 1: „Der Aufsichtsrat hat die Geschäftsführung zu überwachen.“
  * § 30j Abs 2 Satz 1: „Der Aufsichtsrat kann von den Geschäftsführern jederzeit einen Bericht über die Angelegenheiten der Gesellschaft einschließlich ihrer Beziehungen zu einem Konzernunternehmen verlangen.“
  * § 30j Abs 2 Satz 2: „Auch ein einzelnes Mitglied kann einen Bericht, jedoch nur an den Aufsichtsrat als solchen, verlangen; lehnen die Geschäftsführer die Berichterstattung ab, so kann der Bericht nur dann verlangt werden, wenn ein anderes Aufsichtsratsmitglied das Verlangen unterstützt.“
  * § 30j Abs 2 Satz 3: „Der Vorsitzende des Aufsichtsrats kann einen Bericht auch ohne Unterstützung eines anderen Aufsichtsratsmitglieds verlangen.“
  * § 30j Abs 3: „Der Aufsichtsrat kann die Bücher und Schriften der Gesellschaft sowie die Vermögensgegenstände, namentlich die Gesellschaftskasse und die Bestände an Wertpapieren und Waren, einsehen und prüfen, er kann damit auch einzelne Mitglieder oder für bestimmte Aufgaben besondere Sachverständige beauftragen.“
  * § 30j Abs 4: „Der Aufsichtsrat hat eine Generalversammlung einzuberufen, wenn das Wohl der Gesellschaft es erfordert.“
  * § 30j Abs 5 Satz 1: „Folgende Geschäfte sollen jedoch nur mit Zustimmung des Aufsichtrats vorgenommen werden:“
  * § 30j Abs 5 Z 1: „der Erwerb und die Veräußerung von Beteiligungen (§ 189a Z 2 UGB) sowie der Erwerb, die Veräußerung und die Stillegung von Unternehmen und Betrieben,“
  * § 30j Abs 5 Z 2: „der Erwerb, die Veräußerung und die Belastung von Liegenschaften, soweit dies nicht zum gewöhnlichen Geschäftsbetrieb gehört;“
  * § 30j Abs 5 Z 3: „die Errichtung und die Schließung von Zweigniederlassungen;“
  * § 30j Abs 5 Z 4: „Investitionen, die bestimmte Anschaffungskosten im einzelnen und insgesamt in einem Geschäftsjahr übersteigen;“
  * § 30j Abs 5 Z 5: „die Aufnahme von Anleihen, Darlehen und Krediten, die einen bestimmten Betrag im einzelnen und insgesamt in einem Geschäftsjahr übersteigen;“
  * § 30j Abs 5 Z 6: „die Gewährung von Darlehen und Krediten, soweit sie nicht zum gewöhnlichen Geschäftsbetrieb gehört;“
  * § 30j Abs 5 Z 7: „die Aufnahme und Aufgabe von Geschäftszweigen und Produktionsarten;“
  * § 30j Abs 5 Z 8: „die Festlegung allgemeiner Grundsätze der Geschäftspolitik;“
  * § 30j Abs 5 Z 9: „die Festlegung von Grundsätzen über die Gewährung von Gewinn- oder Umsatzbeteiligungen und Pensionszusagen an Geschäftsführer und leitende Angestellte im Sinne des § 80 Abs. 1 des Aktiengesetzes 1965;“
  * § 30j Abs 5 Z 10 Satz 1: „der Abschluss von Verträgen mit Mitgliedern des Aufsichtsrats, durch die sich diese außerhalb ihrer Tätigkeit im Aufsichtsrat gegenüber der Gesellschaft oder einem Tochterunternehmen (§ 189a Z 7 UGB) zu einer Leistung gegen ein nicht bloß geringfügiges Entgelt verpflichten.“
  * § 30j Abs 5 Z 10 Satz 2: „Dies gilt auch für Verträge mit Unternehmen, an denen ein Aufsichtsratsmitglied ein erhebliches wirtschaftliches Interesse hat;“
  * § 30j Abs 5 Z 11: „die Übernahme einer leitenden Stellung (§ 80 Aktiengesetz 1965) in der Gesellschaft innerhalb von zwei Jahren nach Zeichnung des Bestätigungsvermerks durch den Abschlussprüfer, durch den Konzernabschlussprüfer, durch den Abschlussprüfer eines bedeutenden verbundenen Unternehmens oder durch den den jeweiligen Bestätigungsvermerk unterzeichnenden Wirtschaftsprüfer sowie eine für ihn tätige Person, die eine maßgeblich leitende Funktion bei der Prüfung ausgeübt hat, soweit dies nicht gemäß § 271c UGB untersagt ist.“
  * § 30j Abs 5 Schlussteil Satz 1: „Zu den in den Z 1 und 2 genannten Geschäften kann der Gesellschaftsvertrag Betragsgrenzen festsetzen, zu den in den Z 4, 5 und 6 genannten Geschäften hat er Betragsgrenzen festzusetzen.“
  * § 30j Abs 5 Schlussteil Satz 2: „Der Gesellschaftsvertrag oder der Aufsichtsrat kann auch anordnen, daß bestimmte Arten von Geschäften nur mit Zustimmung des Aufsichtsrats vorgenommen werden sollen.“
  * § 30j Abs 6 Satz 1: „Die Aufsichtsratsmitglieder können ihre Obliegenheiten nicht durch andere ausüben lassen.“
  * § 30j Abs 6 Satz 2: „Der Gesellschaftsvertrag kann aber zulassen, daß ein Aufsichtsratsmitglied ein anderes schriftlich mit seiner Vertretung bei einer einzelnen Sitzung betraut; ein so vertretenes Mitglied ist bei der Feststellung der Beschlußfähigkeit einer Sitzung nicht mitzuzählen.“
  * § 30j Abs 6 Satz 3: „Das Recht, den Vorsitz zu führen, kann nicht übertragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30h (0 Treffer), § 30i (3 Treffer), § 30j (2 Treffer); alle Treffer gelesen. Dazu aus der Abfrage zu § 30g der Rechtssatz RS0049282 (er nennt § 30i Abs 2) und aus der Abfrage zu § 33 der Rechtssatz RS0116172 (Weisungsrecht, § 30j Abs 1). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 30i, OGH **RS0116169** (`ECLI:AT:OGH0002:2002:RS0116169`, 1Ob144/01k; 2002-02-26): »Diese Vorschrift ist zwingend. Sie dient der Wahrung der Interessen der Gesellschaft und ist daher als Schutzgesetz zu werten. Bloße Information einzelner Aufsichtsratsmitglieder kann Aufsichtsratssitzungen nicht ersetzen.« Einordnung: Die Sitzungspflicht des § 30i Abs 3 ist zwingend; eine bloße Information ersetzt keine Sitzung. Bestätigt den Wortlaut (‚eine Sitzung abhalten‘) und ist Quelle für `Art30i` (bloße Information zählt in `sitzungstage30i` nicht, `sitzungen30i_beispiele`). Der Schutzgesetzcharakter und eine Haftung daraus sind nicht modelliert.
* § 30i, OGH **RS0116170** (`ECLI:AT:OGH0002:2002:RS0116170`, 1Ob144/01k; 2002-02-26): »Der fakultative und der obligatorische Aufsichtsrat ist von Gesetz wegen insoweit gleichgestellt, als die einmal bestellten Mitglieder eines fakultativen Aufsichtsrats im gleichen Umfang Pflichten und Rechte haben und von der Haftung betroffen sind wie die Mitglieder eines obligatorisch zu bestellenden Aufsichtsrats.« Einordnung: Das Modul unterscheidet den fakultativen nicht vom obligatorischen Aufsichtsrat; das deckt sich mit dem Rechtssatz (Quelle). Zur Haftung und zum Widerspruch zu RS0059863 siehe `GmbHG.Aufsichtsrat30k`.
* § 30i, OGH **RS0059833** (`ECLI:AT:OGH0002:1985:RS0059833`, 1Ob514/85; 1985-02-27): »Fehler bei der Einberufung des Aufsichtsrates heilen durch die Teilnahme aller Mitglieder.« Einordnung: Ergänzt den Wortlaut, der keine Folge eines Einberufungsfehlers nennt (siehe Spannungen); modelliert in `einberufungsmangel30i`, Satz `heilung30i_beispiele`.
* § 30i (aus der Abfrage zu § 30g), OGH **RS0049282** (`ECLI:AT:OGH0002:1985:RS0049282`, 1Ob514/85; 9ObA76/94; 5Ob554/94; 1995-08-29): »Zwischen (absolut) nichtigen und bloß anfechtbaren Beschlüssen des Aufsichtsrats einer GmbH ist nicht zu unterscheiden. Beschlüsse des Aufsichtsrates einer GmbH sind entweder wirksam oder unwirksam (nichtig). Nichtigkeit eines solchen Beschlusses ist gegeben, wenn dem Aufsichtsrat die Beschlußfähigkeit fehlt oder wenn Verfahrensvorschriften verletzt werden, bei deren Einhaltung ein anderes Abstimmungsergebnis möglich gewesen wäre. Das gilt vor allem für die Fälle fehlerhafter Einberufung der Sitzung des Aufsichtsrates. Fehlerhafte Einberufung der Sitzung liegt vor, wenn die Sitzung von einem Nichtberechtigten einberufen wurde (hier: entgegen § 30 i Abs 2 nur von einem Aufsichtsratsmitglied) oder der Gegenstand der Beschlußfassung (hier: Wahl der Funktionäre) bei der Einberufung nicht angegeben wurde.« Einordnung: Ein einzelnes Mitglied ist zur Selbsteinberufung nicht berechtigt, die fehlerhafte Einberufung macht den Beschluss nichtig, wenn ein anderes Ergebnis möglich war (siehe Spannungen); modelliert in `selbsteinberufung30i`, `einberufungsmangel30i` und `nichtigWegenEinberufung30i` über `Ausschuesse30g.nichtigkeitNachRechtsprechung30g`.
* § 30j, OGH **RS0059893** (`ECLI:AT:OGH0002:1991:RS0059893`, 8Ob595/90 (8Ob596/90); 1991-12-19): »Der OGH teilt zur Frage der Gesetzmäßigkeit der mangelnden Angabe von Betragsgrenzen im Gesellschaftsvertrag für die der Zustimmung des Aufsichtsrats bedürftigen Geschäfte der Gesellschaft in den Fällen des § 30 j Abs 5 Z 4-6 GmbHG die in Beziehung auf die Übergangsbestimmung des Art V Abs 3 GesRÄG vertretene Ansicht, daß nach dem eindeutig erkennbaren wahren Sinn der unzweifelhaft mißglückten Formulierung des maßgeblichen Gesetzeswortlautes ab 31.12.1983 alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrates zu unterwerfen sind, soweit in der Satzung keine Betragsgrenzen festgesetzt wurden, und daß auch nach dem 31.12.1983 neugefaßte Gesellschaftsverträge, keine die Gültigkeit dieser Beschlußfassung berührenden Betragsgrenzen für die Gültigkeit dieser Beschlußfassung berührenden Betragsgrenzen für die gemäß § 30 j Abs 5 Z 4-6 GmbHG aufsichtsratszustimmungspflichtigen Geschäfte angeben müssen.« Einordnung: Entscheidung von 1991 zu einer früheren Fassung des § 30j und zur Übergangsbestimmung des Art V Abs 3 GesRÄG; ohne Betragsgrenzen sind alle Geschäfte der Z 4 bis 6 zustimmungspflichtig (siehe Spannungen); modelliert in `zweiGrenzen30j` und `zustimmungspflichtig30j` mit `nachRechtsprechung`, Satz `ohne_grenzen30j_wortlaut_und_rechtsprechung`.
* § 30j, OGH **RS0059918** (`ECLI:AT:OGH0002:1991:RS0059918`, 8Ob595/90 (8Ob596/90); 1991-12-19): »Der OGH sieht in der Anordnung des § 30 j Abs 5 GmbHG in Beziehung auf die in den Z 4-6 angeführten Geschäfte, daß der Gesellschaftsvertrag Betragsgrenzen festzusetzen "hat", eine auf die Gültigkeit eines widersprechenden Satzungsbeschlusses einflußlose lex imperfekta; die wahre Sanktion auf diesen Mangel des Gesellschaftsvertrages ist in der Übergangsbestimmung des Art V Abs 3 GesRÄG zu sehen, wonach als Folge dieses Satzungsmangels jene Geschäfte ohne Rücksicht auf Betragsbegrenzungen ausnahmslos der Zustimmungspflicht unterstellt sind.« Einordnung: Entscheidung von 1991 zu einer früheren Fassung; die Pflicht, Betragsgrenzen festzusetzen, ist eine lex imperfecta (der Vertrag bleibt gültig); modelliert in `unwirksamOhneGrenze30j` (nach der Rechtsprechung `ausgeschlossen`), Satz `betragsgrenze30j_beispiele`; die Folge (alle Geschäfte zustimmungspflichtig) wie bei RS0059893.
* § 30j (aus der Abfrage zu § 33), OGH **RS0116172** (`ECLI:AT:OGH0002:2002:RS0116172`, 1Ob144/01k; 2002-02-26): »Die Geschäftsführung bleibt stets den Geschäftsführern vorbehalten, und es kommt dem Aufsichtsrat im Regelfallihnen gegenüber auch kein Weisungsrecht zu. Bei der Übertragung der Sorgfaltspflichten der Geschäftsführer auf die Mitglieder des Aufsichtsrats ist daher auf deren Aufgabenstellung Bedacht zu nehmen.« Einordnung: Ergänzt § 30j Abs 1 (siehe Spannungen); modelliert in `befugnis30j` mit `nachRechtsprechung` (Weisung nach der Wertung des Regelfalls, eigene Geschäftsführung `ausgeschlossen`), Satz `weisung30j_wortlaut_und_rechtsprechung`. Der zweite Satz betrifft § 33 (siehe `GmbHG.Aufsichtsrat30k`).

## Spannungen

### Einberufung durch ein einzelnes Mitglied ist fehlerhaft
**Art:** Ergänzung

**Wortlaut:** § 30i Abs 2 GmbHG: „Wird einem von mindestens zwei Aufsichtsratsmitgliedern oder von den Geschäftsführern geäußerten Verlangen nicht entsprochen, so können die Antragsteller unter Mitteilung des Sachverhalts selbst den Aufsichtsrat einberufen.“ (`NOR12039470`)

**Rechtsprechung:** OGH RS0049282, Entscheidungen von 1985 bis 1995: »Fehlerhafte Einberufung der Sitzung liegt vor, wenn die Sitzung von einem Nichtberechtigten einberufen wurde (hier: entgegen § 30 i Abs 2 nur von einem Aufsichtsratsmitglied) oder der Gegenstand der Beschlußfassung (hier: Wahl der Funktionäre) bei der Einberufung nicht angegeben wurde.«

**Modell:** `selbsteinberufungWortlaut30i` gibt für ein einzelnes Mitglied ‚nicht geregelt‘ (der Text gibt das Recht erst zwei Mitgliedern, verbietet es einem aber nicht ausdrücklich), `selbsteinberufung30i` nach der Rechtsprechung `ausgeschlossen`; `einzelnes_mitglied30i_wortlaut_und_rechtsprechung` zeigt den Unterschied, `heilung30i_beispiele` die Folge für die Nichtigkeit (`nichtigWegenEinberufung30i`).

### Teilnahme aller Mitglieder heilt Einberufungsfehler
**Art:** Ergänzung

**Wortlaut:** § 30i Abs 2 GmbHG: „Wird einem von mindestens zwei Aufsichtsratsmitgliedern oder von den Geschäftsführern geäußerten Verlangen nicht entsprochen, so können die Antragsteller unter Mitteilung des Sachverhalts selbst den Aufsichtsrat einberufen.“ (`NOR12039470`)

**Rechtsprechung:** OGH RS0059833, Entscheidung von 1985: »Fehler bei der Einberufung des Aufsichtsrates heilen durch die Teilnahme aller Mitglieder.«

**Modell:** `einberufungsmangel30i` gibt `nein`, wenn alle Mitglieder teilgenommen haben, gleich ob ein Nichtberechtigter einberufen hat oder der Gegenstand fehlte; `heilung30i_beispiele` zeigt, dass der Beschluss dann aus diesem Grund nicht nichtig ist.

### Ohne Betragsgrenzen alle Geschäfte der Z 4 bis 6 zustimmungspflichtig
**Art:** Ergänzung

**Wortlaut:** § 30j Abs 5 Z 4 GmbHG: „Investitionen, die bestimmte Anschaffungskosten im einzelnen und insgesamt in einem Geschäftsjahr übersteigen;“ (`NOR40167762`)

**Rechtsprechung:** OGH RS0059918, Entscheidung von 1991 (frühere Fassung): »die wahre Sanktion auf diesen Mangel des Gesellschaftsvertrages ist in der Übergangsbestimmung des Art V Abs 3 GesRÄG zu sehen, wonach als Folge dieses Satzungsmangels jene Geschäfte ohne Rücksicht auf Betragsbegrenzungen ausnahmslos der Zustimmungspflicht unterstellt sind.«

**Modell:** `zweiGrenzen30j` gibt ohne Grenze nach dem Wortlaut `offen` (eine ‚bestimmte‘ Grenze fehlt), nach der Rechtsprechung `besteht`; `ohne_grenzen30j_wortlaut_und_rechtsprechung` zeigt den Unterschied für Z 4 bis 6, `betragsgrenze30j_beispiele` die Gültigkeit des Vertrags (`unwirksamOhneGrenze30j`).

### Kein Weisungsrecht des Aufsichtsrats
**Art:** Ergänzung

**Wortlaut:** § 30j Abs 1 GmbHG: „Der Aufsichtsrat hat die Geschäftsführung zu überwachen.“ (`NOR40167762`)

**Rechtsprechung:** OGH RS0116172, Entscheidung von 2002: »Die Geschäftsführung bleibt stets den Geschäftsführern vorbehalten, und es kommt dem Aufsichtsrat im Regelfallihnen gegenüber auch kein Weisungsrecht zu.«

**Modell:** `befugnis30j` gibt für Weisungen und eigene Geschäftsführung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung für die eigene Geschäftsführung `ausgeschlossen` und für Weisungen `ausgeschlossen`, wenn der Regelfall vorliegt (Wertung); `weisung30j_wortlaut_und_rechtsprechung`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚und‘ bei den Prüfungsgegenständen (§ 30h Abs 1 Satz 3):** Ob die Prüfer nur zu Sitzungen zuzuziehen sind, die alle drei Gegenstände behandeln, oder zu jeder, die einen davon behandelt, sagt der Text nicht; `zuziehung30h` gibt bei allen drei `besteht`, bei einem oder zwei `offen` (`zuziehung30h_beispiele`).
* **‚die Geschäftsführer‘ (§ 30i Abs 1 Satz 1 und Abs 2):** Ob alle Geschäftsführer verlangen müssen oder die zur Vertretung nötige Zahl genügt, sagt der Text nicht; `einberufungspflicht30i` und `selbsteinberufung30i` geben bei allen `besteht`, bei einigen von mehreren `offen`.
* **Rahmen der zwei Wochen (§ 30i Abs 1 Satz 2):** Ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht; `sitzungsfristEnde30i` rechnet ohne Verschiebung und nach Art 5 EuFrÜb und gibt dazwischen `offen` (`sitzungsfrist30i_feiertag`).
* **‚vierteljährlich‘ (§ 30i Abs 3 Satz 2):** Eine Sitzung in jedem Vierteljahr des Geschäftsjahrs (`jedesVierteljahr30i`) oder höchstens drei Monate zwischen zwei Sitzungen (`hoechstensDreiMonateAbstand30i`); `vierteljaehrlich30i` gibt bei Abweichung `offen`, und `vierteljaehrlich30i_lesarten` zeigt, dass die Lesarten in beide Richtungen auseinandergehen.
* **‚im einzelnen und insgesamt‘ (§ 30j Abs 5 Z 4 und 5):** Ob beide Grenzen überschritten sein müssen oder eine genügt, sagt der Text nicht; `zweiGrenzen30j` gibt bei nur einer überschrittenen Grenze `offen` (`grenze30j_zwei`).
* **Rahmen der zwei Jahre (§ 30j Abs 5 Z 11):** Wie für die zwei Wochen; `zweiJahreEnde30j` gibt zwischen den Rahmen `offen` (`leitendeStellung30j_feiertag`).
* **Bericht des Vorsitzenden (§ 30j Abs 2 Satz 3):** Ob der Vorsitzende den Bericht wie ein einzelnes Mitglied nur an den Aufsichtsrat als solchen verlangen kann, sagt der Satz nicht ausdrücklich; das Modell bindet ihn daran (Annahme, `berichtsverlangen30j`).
* **Überreichen und Zählen schriftlicher Stimmen (§ 30h Abs 3 Satz 2 und § 30g Abs 5 Satz 4):** § 30h erlaubt dem Ermächtigten das Überreichen; ob die Stimme zählt, richtet sich nach § 30g (`ueberreichen30h_und_stimmabgabe`).

## Befunde

Das Modul `Aufsichtsrat30h` bildet §§ 30h bis 30j in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Teilnahme (`teilnahme30h_beispiele`, `andere_nie30h`, `zuziehung30h_beispiele`):** Personen außerhalb der genannten Gruppen sind für alle Eingaben ausgeschlossen; Mitglieder und Geschäftsführer sind nicht ausgeschlossen, ein eigenes Teilnahmerecht gibt Abs 1 ihnen nicht (‚nicht geregelt‘). Die Zuziehung der Prüfer stimmt bei allen drei Gegenständen mit `Ausschuesse30g.beizuziehen30g` überein.
* **Vertreter in der Sitzung (`ueberreichen30h_und_stimmabgabe`, `bote_kein_vertreter30h`):** Wer nach § 30h Abs 3 an Stelle eines Mitglieds teilnimmt, darf dessen schriftliche Stimme überreichen, übt aber dessen Obliegenheiten nicht aus (§ 30j Abs 6 Satz 1 bleibt `ausgeschlossen`).
* **Einberufung (`einberufung30i_beispiele`, `sitzungsfrist30i_werktag`, `sitzungsfrist30i_feiertag`, `selbsteinberufung30i_beispiele`, `einzelnes_mitglied30i_wortlaut_und_rechtsprechung`, `heilung30i_beispiele`):** Einberufung am 1. 12. 2026: Sitzung bis 15. 12. rechtzeitig, am 16. nicht. Einberufung am 11. 12. 2026: Ende am Christtag, nach Art 5 EuFrÜb am 28. 12.; dazwischen `offen`. Ein einzelnes Mitglied darf nach der Rechtsprechung nicht selbst einberufen; die Teilnahme aller heilt.
* **Sitzungen (`sitzungen30i_beispiele`, `vierteljaehrlich30i_lesarten`, `vierteljaehrlich30i_grenzen`):** Drei Sitzungen genügen nicht, vier in der Mitte jedes Quartals erfüllen beide Lesarten; eine bloße Information zählt nicht (RS0116169). Die beiden Lesarten von ‚vierteljährlich‘ gehen in beide Richtungen auseinander.
* **Überwachung und Bericht (`befugnis30j_beispiele`, `weisung30j_wortlaut_und_rechtsprechung`, `bericht30j_beispiele`, `ohne_unterstuetzung30j`):** Nach Ablehnung kann ein einzelnes Mitglied ohne Unterstützung keinen Bericht verlangen, für jede Zahl von Mitgliedern; der Vorsitzende schon.
* **Zustimmungspflichtige Geschäfte (`zustimmung30j_beispiele`, `grenze30j_einfach`, `grenze30j_zwei`, `ohne_grenzen30j_wortlaut_und_rechtsprechung`, `zustimmung30j_monoton`, `betragsgrenze30j_beispiele`, `zustimmung30j_nach_aussen`):** Ein Geschäft genau an der Grenze ist nicht erfasst, einen Cent darüber zustimmungspflichtig; die Pflicht steigt mit dem Betrag; ohne Grenzen nach der Rechtsprechung alle Geschäfte der Z 4 bis 6. Die Zustimmungspflicht wirkt nur nach innen (`Vertretung18.wirkungGegenDritteWortlaut20`).
* **Leitende Stellung des Prüfers (`leitendeStellung30j_grenzen`, `taetigePerson30j_beispiele`, `leitendeStellung30j_feiertag`):** Im ersten Jahr nach der Zeichnung untersagt § 271c UGB die Übernahme (über `UGB.AbschlusspruefungUnabhaengigkeit.verbotenImZeitraum`), danach bis zum Ende der zwei Jahre zustimmungspflichtig; Zeichnung am 8. 12. 2026: Ende am Feiertag 8. 12. 2028, nach Art 5 EuFrÜb am 11. 12.; dazwischen `offen`.
* **Ausübung durch andere (`ausuebung30j_beispiele`, `vorsitz_nie_uebertragbar30j`, `nichtmitglied_nie30j`, `vertretene_zaehlen_nicht30j`, `beschlussfaehig30j_grenze`):** Der Vorsitz ist für keine Eingabe übertragbar, ein Nichtmitglied übt nie Obliegenheiten aus; vertretene Mitglieder zählen für die Beschlussfähigkeit nie (drei Anwesende von fünf beschlussfähig, zwei Anwesende und drei Vertretene nicht).

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`).
* Die zwei Wochen des § 30i Abs 1 Satz 2 zählen ab dem Tag nach der Einberufung (Einberufungstag zählt nicht, Ende am vierzehnten Tag danach); die Einberufung ist der Tag, an dem sie erklärt wird.
* Die zwei Jahre des § 30j Abs 5 Z 11 laufen ab der Zeichnung des Bestätigungsvermerks (`Datum.plusJahre`; der 29. Februar wird zum 28. Februar); der Tag der Zeichnung gehört zum Zeitraum.
* Das Geschäftsjahr dauert zwölf Monate ab dem eingegebenen Beginn; Vierteljahre sind je drei Monate ab dem Beginn (`Datum.plusMonate`).
* Ob ein Merkmal vorliegt (Nichtentsprechen, Wohl der Gesellschaft, gewöhnlicher Geschäftsbetrieb, Tochterunternehmen, erhebliches wirtschaftliches Interesse, nicht bloß geringfügiges Entgelt, leitende Stellung nach § 80 AktG, Regelfall), ist je Merkmal eine Wertung ohne Voreinstellung.
* Beträge stehen in Cent; ‚übersteigen‘ heißt echt größer.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `tag30h`, `musterGrenzen30j`, `ohneGrenzen30j` und `musterAnteile30j`, Verzeichnis `~/scratch/mut/gmbhg/Aufsichtsrat30h`): 271 Mutanten, 218 gültig, 215 getötet, 3 überlebt, 53 ungültig (Fehler in einer Definition). Ein erster Lauf ergab 16 Überlebende; 13 davon töten die danach ergänzten Sätze `vierteljaehrlich30i_grenzen` (fehlendes zweites oder drittes Vierteljahr, Abstand von dreieinhalb Monaten, keine Sitzung, zwei Sitzungen am selben Tag), `selbsteinberufung30i_zahlen` (Zahl der Mitglieder und Geschäftsführer nicht vertauschbar, null Verlangende), `zeichnungstag30j` und die letzte Zeile von `beschlussfaehig30j_grenze` (Aufsichtsrat statt Ausschuss).

* **Überlebende (3), alle gleichwertig:** In `einberufungsmangel30i` (`Wertung.oder`), `zustimmungspflichtig30j` (Z 10, `Wertung.und`) und `leitendeStellung30j` (`Wertung.und`) sind die Argumente vertauscht; beide Verknüpfungen sind kommutativ (`Grundlagen.Wertung`).
* **Sätze ohne brechenden Mutanten (3 von 35):** `andere_nie30h`, `vorsitz_nie_uebertragbar30j` und `nichtmitglied_nie30j` sind Allsätze über je einen Zweig, dessen Mutanten schon die Beispielsätze (`teilnahme30h_beispiele`, `ausuebung30j_beispiele`) töten.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `betragsgrenzeBefugnis30j` und `betragsgrenzePflicht30j`; drei Handmutanten (Z 2 aus der Befugnis gestrichen, Z 1 zur Pflicht hinzugefügt, ‚nicht geregelt‘ der Pflicht durch `ausgeschlossen` ersetzt), alle von `betragsgrenze30j_beispiele` getötet (der erste erst, nachdem der Satz um Z 2, 4 und 5 ergänzt wurde).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Rechtsfolgen eines Verstoßes gegen § 30h (Teilnahme Unbefugter) und § 30i Abs 3 (der Schutzgesetzcharakter nach RS0116169 und eine Haftung daraus), der Begriff der leitenden Stellung nach § 80 Abs 1 AktG (das Projekt modelliert § 80 AktG nicht; die leitende Stellung ist eine Wertung, ebenso die Angestellten der Z 9), die Prüfung im Einzelnen nach § 30j Abs 3 (nur Befugnis und Beauftragung sind modelliert) und das Verfahren, in dem ein Beschluss als nichtig festgestellt wird. Die Haftung der Aufsichtsratsmitglieder (RS0116170, RS0116172 zweiter Satz) behandelt `GmbHG.Aufsichtsrat30k`.

Alle Stellen der §§ 30h bis 30j sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30h, 30i, 30j GmbHG, OGH RS0049282, RS0059833, RS0116169, RS0059893, RS0059918, RS0116172 | `sitzungsfrist30i_feiertag`, `einzelnes_mitglied30i_wortlaut_und_rechtsprechung`, `heilung30i_beispiele`, `vierteljaehrlich30i_lesarten`, `ohne_unterstuetzung30j`, `ohne_grenzen30j_wortlaut_und_rechtsprechung`, `zustimmung30j_monoton`, `leitendeStellung30j_feiertag`, `vertretene_zaehlen_nicht30j`

namespace AustrianLawLean.GmbHG.Aufsichtsrat30h

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026 argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.UGB.RechnungslegungBegriffe (Anteile beteiligung tochterunternehmen)
open AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit (verbotenImZeitraum verbotsjahre abs1aErfasst)

/-! ## Teilnahme an den Sitzungen (§ 30h) -/

/-- Welche Sitzung (§ 30h Abs 1 Satz 1: ‚Sitzungen des Aufsichtsrats und seiner Ausschüsse‘). -/
inductive Sitzung30h where
  | aufsichtsrat
  | ausschuss
  deriving DecidableEq, Repr

/-- Wer an einer Sitzung teilnehmen will. -/
inductive Person30h where
  /-- Ein Mitglied des Aufsichtsrats; bei einer Ausschusssitzung ein Mitglied des Ausschusses. -/
  | mitglied
  /-- Ein Aufsichtsratsmitglied, das dem Ausschuss nicht angehört (Abs 2). -/
  | mitgliedAusserhalbDesAusschusses
  /-- Ein Geschäftsführer. -/
  | geschaeftsfuehrer
  /-- Ein Sachverständiger oder eine Auskunftsperson (Abs 1 Satz 2). -/
  | sachverstaendigerOderAuskunftsperson
  /-- Der Abschlussprüfer (Konzernabschlussprüfer) oder der Prüfer der (konsolidierten) Nachhaltigkeitsberichterstattung (Abs 1 Satz 3). -/
  | pruefer
  /-- Eine Person, die dem Aufsichtsrat nicht angehört und an Stelle eines Aufsichtsratsmitglieds teilnehmen will (Abs 3 Satz 1). -/
  | anStelleEinesMitglieds
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Welcher Prüfer nach § 30h Abs 1 Satz 3 zuzuziehen ist. -/
inductive Pruefer30h where
  /-- Der Abschlussprüfer (Konzernabschlussprüfer). -/
  | abschlusspruefer
  /-- Der Prüfer der (konsolidierten) Nachhaltigkeitsberichterstattung. -/
  | prueferDerNachhaltigkeitsberichterstattung
  deriving DecidableEq, Repr

/-- **§ 30h Abs 1 Satz 3:** Ist der Prüfer der Sitzung zuzuziehen? Den Sitzungen, die sich mit der Prüfung des Jahresabschlusses (Konzernabschlusses), des Vorschlags für die Gewinnverteilung und des Lageberichts beschäftigen, sind ‚jedenfalls‘ der Abschlussprüfer und der Prüfer der Nachhaltigkeitsberichterstattung zuzuziehen. Befasst sich die Sitzung mit allen drei Gegenständen, `besteht` die Pflicht; mit keinem, sagt der Satz nichts (‚nicht geregelt‘). Befasst sie sich nur mit einem oder zwei, ist offen, ob das ‚und‘ die Gegenstände zusammen verlangt oder jeden für sich genügen lässt (`offen`, Lesart). Den Prüfer der Nachhaltigkeitsberichterstattung gibt es nur, wenn diese geprüft wird; sonst ‚nicht geregelt‘.
    * @key p30h/abs1/satz3 -/
def zuziehung30h (p : Pruefer30h) (jahresabschluss gewinnverteilung lagebericht nachhaltigkeitsberichterstattungGeprueft : Bool) : Ausgang :=
  let lage : Ausgang :=
    if jahresabschluss && gewinnverteilung && lagebericht then .besteht
    else if jahresabschluss || gewinnverteilung || lagebericht then .offen
    else .nichtGeregelt
  match p with
  | .abschlusspruefer => lage
  | .prueferDerNachhaltigkeitsberichterstattung => if nachhaltigkeitsberichterstattungGeprueft then lage else .nichtGeregelt

/-- **§ 30h Abs 1 bis 3:** Darf die Person an der Sitzung teilnehmen?
    * Satz 1 verbietet die Teilnahme allen, die weder dem Aufsichtsrat angehören noch Geschäftsführer sind (`ausgeschlossen`); für Mitglieder und Geschäftsführer sagt er nur, dass sie nicht ausgeschlossen sind, ein eigenes Teilnahmerecht gibt er nicht (‚nicht geregelt‘).
    * Satz 2: Sachverständige und Auskunftspersonen, die ‚zur Beratung über einzelne Gegenstände‘ zugezogen sind, `besteht`; sonst bleibt es beim Verbot des Satzes 1.
    * Satz 3: Der Prüfer, dessen Zuziehung `zuziehung30h` verlangt, `besteht`; ist die Zuziehung offen und ist er nicht nach Satz 2 zugezogen, `offen`; sonst wie Satz 2.
    * Abs 2: Ein Aufsichtsratsmitglied, das dem Ausschuss nicht angehört, kann an Ausschusssitzungen teilnehmen, ‚wenn der Gesellschaftsvertrag oder der Vorsitzende des Aufsichtsrats nichts anderes bestimmt‘: `besteht`, sonst `ausgeschlossen` (die andere Bestimmung schließt es aus). Bei einer Sitzung des Aufsichtsrats ist es Mitglied (‚nicht geregelt‘ wie oben).
    * Abs 3 Satz 1: Wer an Stelle eines Mitglieds teilnehmen will, `besteht`, wenn der Gesellschaftsvertrag es zulässt und das Mitglied ihn schriftlich ermächtigt hat; sonst bleibt es beim Verbot des Satzes 1.
    * @key p30h/abs1/satz1
    * @key p30h/abs1/satz2
    * @key p30h/abs2
    * @key p30h/abs3/satz1 -/
def teilnahme30h (s : Sitzung30h) (p : Person30h) (zurBeratungUeberEinzelneGegenstaendeZugezogen : Bool) (zuziehung : Ausgang)
    (vertragLaesstZu schriftlichErmaechtigt teilnahmeDurchVertragOderVorsitzendenAusgeschlossen : Bool) : Ausgang :=
  match p with
  | .mitglied | .geschaeftsfuehrer => .nichtGeregelt
  | .mitgliedAusserhalbDesAusschusses =>
    match s with
    | .aufsichtsrat => .nichtGeregelt
    | .ausschuss => if teilnahmeDurchVertragOderVorsitzendenAusgeschlossen then .ausgeschlossen else .besteht
  | .sachverstaendigerOderAuskunftsperson => if zurBeratungUeberEinzelneGegenstaendeZugezogen then .besteht else .ausgeschlossen
  | .pruefer =>
    if zuziehung = .besteht || zurBeratungUeberEinzelneGegenstaendeZugezogen then .besteht
    else if zuziehung = .offen then .offen
    else .ausgeschlossen
  | .anStelleEinesMitglieds => if vertragLaesstZu && schriftlichErmaechtigt then .besteht else .ausgeschlossen
  | .andere => .ausgeschlossen

/-- **§ 30h Abs 3 Satz 2:** ‚Sie können auch schriftliche Stimmabgaben der Aufsichtsratsmitglieder überreichen‘: Die nach Abs 3 Satz 1 Zugelassenen (Gesellschaftsvertrag lässt es zu, schriftliche Ermächtigung) dürfen überreichen (`besteht`); für andere sagt der Satz nichts (‚nicht geregelt‘). Ob die überreichte Stimme zählt, regelt der Satz nicht (siehe § 30g Abs 5 Satz 4, `Ausschuesse30g.stimmabgabeEinzelner30g`, und Satz `ueberreichen30h_und_stimmabgabe`).
    * @key p30h/abs3/satz2 -/
def stimmabgabenUeberreichen30h (vertragLaesstZu schriftlichErmaechtigt : Bool) : Ausgang :=
  if vertragLaesstZu && schriftlichErmaechtigt then .besteht else .nichtGeregelt

/-! ## Einberufung und Sitzungen (§ 30i) -/

/-- Wer die Einberufung verlangt (§ 30i Abs 1 Satz 1 und Abs 2), mit der Zahl der Verlangenden. -/
inductive Verlangende30i where
  /-- Aufsichtsratsmitglieder. -/
  | aufsichtsratsmitglieder (anzahl : Nat)
  /-- Geschäftsführer. -/
  | geschaeftsfuehrer (anzahl : Nat)
  deriving DecidableEq, Repr

/-- Ob die Zahl der Verlangenden möglich ist: mindestens einer und nicht mehr, als es Mitglieder beziehungsweise Geschäftsführer gibt. -/
def moeglich30i (v : Verlangende30i) (mitglieder geschaeftsfuehrer : Nat) : Bool :=
  match v with
  | .aufsichtsratsmitglieder n => decide (0 < n) && decide (n ≤ mitglieder)
  | .geschaeftsfuehrer n => decide (0 < n) && decide (n ≤ geschaeftsfuehrer)

/-- **§ 30i Abs 1 Satz 1:** Muss der Vorsitzende den Aufsichtsrat einberufen? ‚Jedes Aufsichtsratsmitglied oder die Geschäftsführer‘ können ‚unter Angabe des Zwecks und der Gründe‘ verlangen, dass er ‚unverzüglich‘ einberuft. Mit Angabe von Zweck und Gründen: bei einem oder mehreren Mitgliedern `besteht`; bei allen Geschäftsführern `besteht`; verlangen nur einige von mehreren Geschäftsführern, ist offen, ob ‚die Geschäftsführer‘ alle oder die zur Vertretung nötige Zahl meint (`offen`, Lesart). Ohne Angabe von Zweck und Gründen gibt der Satz das Recht nicht (‚nicht geregelt‘; der Text nennt keine Folge). Unmögliche Zahlen: `none`.
    * @key p30i/abs1/satz1 -/
def einberufungspflicht30i (v : Verlangende30i) (mitglieder geschaeftsfuehrer : Nat) (zweckUndGruendeAngegeben : Bool) : Option Ausgang :=
  if !moeglich30i v mitglieder geschaeftsfuehrer then none
  else if !zweckUndGruendeAngegeben then some .nichtGeregelt
  else match v with
    | .aufsichtsratsmitglieder _ => some .besteht
    | .geschaeftsfuehrer n => some (if n = geschaeftsfuehrer then .besteht else .offen)

/-- **§ 30i Abs 1 Satz 2 (Frist, ein Rahmen):** Das Ende der zwei Wochen, binnen derer die Sitzung stattfinden muss, nach dem Rahmen `r` der Verschiebung: rechnerisch der Tag der Einberufung plus 14 Tage (der Tag der Einberufung zählt nicht mit, Annahme).
    * @key p30i/abs1/satz2 -/
def sitzungsfristEndeNach30i (r : Regel) (k : Fristkalender) (einberufung : Tag) : Ende :=
  r.ende k (einberufung + 14)

/-- **§ 30i Abs 1 Satz 2 (Frist, offene Lesart des Rahmens):** Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt der Text nicht, und kein gelesener Rechtssatz entscheidet es (Art 5 EuFrÜb gilt für Fristen, vor deren Ablauf eine Handlung vorzunehmen ist; ob die Abhaltung einer Sitzung eine solche Handlung ist oder die zwei Wochen eine bloße Höchstfrist sind, ist offen). Das Modell rechnet `Regel.keine` und `Regel.art5` und gibt `Ende.aus` des frühesten und des spätesten Endes.
    * @key p30i/abs1/satz2 -/
def sitzungsfristEnde30i (k : Fristkalender) (einberufung : Tag) : Ende :=
  let a := sitzungsfristEndeNach30i .keine k einberufung
  let b := sitzungsfristEndeNach30i .art5 k einberufung
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 30i Abs 1 Satz 2:** Findet die Sitzung am Tag `sitzung` binnen zwei Wochen nach der Einberufung statt? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`. Eine Sitzung vor der Einberufung ist eine unmögliche Eingabe: `none`.
    * @key p30i/abs1/satz2 -/
def sitzungRechtzeitig30i (k : Fristkalender) (einberufung sitzung : Tag) : Option Wertung :=
  if sitzung < einberufung then none else some ((sitzungsfristEnde30i k einberufung).rechtzeitig sitzung)

/-- **§ 30i Abs 2 nach dem Wortlaut:** Dürfen die Antragsteller selbst einberufen? ‚Wird einem von mindestens zwei Aufsichtsratsmitgliedern oder von den Geschäftsführern geäußerten Verlangen nicht entsprochen, so können die Antragsteller unter Mitteilung des Sachverhalts selbst den Aufsichtsrat einberufen.‘ Mindestens zwei Mitglieder oder alle Geschäftsführer, mit Mitteilung des Sachverhalts: nach der Wertung, ob dem Verlangen nicht entsprochen wurde (`folgeWenn`). Nur einige von mehreren Geschäftsführern: `offen` (wie in `einberufungspflicht30i`), außer dem Verlangen wurde feststehend entsprochen. Ein einzelnes Mitglied und Einberufung ohne Mitteilung des Sachverhalts: Der Absatz schweigt (‚nicht geregelt‘). Unmögliche Zahlen: `none`.
    * @key p30i/abs2 -/
def selbsteinberufungWortlaut30i (v : Verlangende30i) (mitglieder geschaeftsfuehrer : Nat) (nichtEntsprochen : Wertung) (sachverhaltMitgeteilt : Bool) : Option Ausgang :=
  if !moeglich30i v mitglieder geschaeftsfuehrer then none
  else if !sachverhaltMitgeteilt then some .nichtGeregelt
  else match v with
    | .aufsichtsratsmitglieder n => some (if 2 ≤ n then folgeWenn nichtEntsprochen else .nichtGeregelt)
    | .geschaeftsfuehrer n =>
      some (if n = geschaeftsfuehrer then folgeWenn nichtEntsprochen
        else if nichtEntsprochen = .nein then .nichtGeregelt else .offen)

/-- **§ 30i Abs 2 mit der Rechtsprechung:** wie `selbsteinberufungWortlaut30i`, aber ein einzelnes Aufsichtsratsmitglied ist zur Einberufung nicht berechtigt (OGH RS0049282: »Fehlerhafte Einberufung der Sitzung liegt vor, wenn die Sitzung von einem Nichtberechtigten einberufen wurde (hier: entgegen § 30 i Abs 2 nur von einem Aufsichtsratsmitglied)«): `ausgeschlossen`.
    * @key p30i/abs2 -/
def selbsteinberufung30i (v : Verlangende30i) (mitglieder geschaeftsfuehrer : Nat) (nichtEntsprochen : Wertung) (sachverhaltMitgeteilt : Bool) : Option Ausgang :=
  if !moeglich30i v mitglieder geschaeftsfuehrer then none
  else match v with
    | .aufsichtsratsmitglieder 1 => some .ausgeschlossen
    | _ => selbsteinberufungWortlaut30i v mitglieder geschaeftsfuehrer nichtEntsprochen sachverhaltMitgeteilt

/-- Ob der Einberufende nicht berechtigt war, abgeleitet aus dem Ergebnis von `selbsteinberufung30i`: `ausgeschlossen` heißt `ja`, `besteht` heißt `nein`, sonst `offen` (‚nicht geregelt‘ sagt nicht, dass er berechtigt war). -/
def nichtberechtigt30i : Ausgang → Wertung
  | .ausgeschlossen => .ja
  | .besteht => .nein
  | .offen | .nichtGeregelt => .offen

/-- **Mangel der Einberufung nach der Rechtsprechung (§ 30i Abs 2):** Fehlerhaft ist die Einberufung durch einen Nichtberechtigten oder ohne Angabe des Gegenstands der Beschlussfassung (OGH RS0049282: »Fehlerhafte Einberufung der Sitzung liegt vor, wenn die Sitzung von einem Nichtberechtigten einberufen wurde (hier: entgegen § 30 i Abs 2 nur von einem Aufsichtsratsmitglied) oder der Gegenstand der Beschlußfassung (hier: Wahl der Funktionäre) bei der Einberufung nicht angegeben wurde.«). Nehmen alle Mitglieder teil, heilt der Fehler (OGH RS0059833: »Fehler bei der Einberufung des Aufsichtsrates heilen durch die Teilnahme aller Mitglieder.«): `nein`.
    * @key p30i/abs2 -/
def einberufungsmangel30i (nichtberechtigt : Wertung) (gegenstandAngegeben alleMitgliederTeilgenommen : Bool) : Wertung :=
  if alleMitgliederTeilgenommen then .nein
  else Wertung.oder nichtberechtigt (Wertung.ofBool !gegenstandAngegeben)

/-- **Nichtigkeit eines Beschlusses wegen eines Einberufungsmangels (§ 30i Abs 2 mit RS0049282):** Der Mangel der Einberufung ist ein Verfahrensfehler; nichtig ist der Beschluss, wenn bei Einhaltung ‚ein anderes Abstimmungsergebnis möglich gewesen wäre‘ (Wertung) oder die Beschlussfähigkeit fehlt (`Ausschuesse30g.nichtigkeitNachRechtsprechung30g`). Dass der Rechtssatz die fehlerhafte Einberufung als Hauptfall dieses Verfahrensfehlers nennt (‚Das gilt vor allem für die Fälle fehlerhafter Einberufung‘), liest das Modell so, dass die Möglichkeit eines anderen Ergebnisses daneben zu werten bleibt (Lesart).
    * @key p30i/abs2 -/
def nichtigWegenEinberufung30i (beschlussfaehigkeit : Ausgang) (mangel andererErgebnisMoeglich : Wertung) : Ausgang :=
  Ausschuesse30g.nichtigkeitNachRechtsprechung30g beschlussfaehigkeit (Wertung.und mangel andererErgebnisMoeglich)

/-- Was am Tag stattfand: eine Sitzung oder eine bloße Information einzelner Mitglieder (OGH RS0116169: »Bloße Information einzelner Aufsichtsratsmitglieder kann Aufsichtsratssitzungen nicht ersetzen.«). -/
inductive Art30i where
  | sitzung
  | blosseInformation
  deriving DecidableEq, Repr

/-- Eine Zusammenkunft mit Tag und Art. -/
structure Zusammenkunft30i where
  tag : Datum
  art : Art30i
  deriving DecidableEq, Repr

/-- Liegt der Tag `d` im Geschäftsjahr, das am Tag `beginn` beginnt (zwölf Monate, `Datum.plusMonate`)? -/
def imGeschaeftsjahr30i (beginn d : Datum) : Bool :=
  Datum.le beginn d && Datum.lt d (beginn.plusMonate 12)

/-- Die Tage der Sitzungen im Geschäftsjahr; bloße Information zählt nicht (RS0116169). -/
def sitzungstage30i (beginn : Datum) (zs : List Zusammenkunft30i) : List Datum :=
  (zs.filter (fun z => z.art == .sitzung && imGeschaeftsjahr30i beginn z.tag)).map (·.tag)

/-- Sind die Tage in zeitlicher Reihenfolge (jeder höchstens so spät wie der folgende)? -/
def geordnet30i : List Datum → Bool
  | a :: b :: rest => Datum.le a b && geordnet30i (b :: rest)
  | _ => true

/-- **§ 30i Abs 3 Satz 1:** ‚mindestens viermal im Geschäftsjahr eine Sitzung‘: mindestens vier Sitzungen im Geschäftsjahr. Was nur eine Information einzelner Mitglieder war, zählt nicht (RS0116169; das bestätigt den Wortlaut ‚Sitzung‘).
    * @key p30i/abs3/satz1 -/
def mindestensVier30i (beginn : Datum) (zs : List Zusammenkunft30i) : Bool :=
  decide (4 ≤ (sitzungstage30i beginn zs).length)

/-- Liegt `d` im `k`-ten Vierteljahr (ab 0) des Geschäftsjahrs, das am Tag `beginn` beginnt? -/
def imVierteljahr30i (beginn : Datum) (k : Nat) (d : Datum) : Bool :=
  Datum.le (beginn.plusMonate (3 * k)) d && Datum.lt d (beginn.plusMonate (3 * k + 3))

/-- **§ 30i Abs 3 Satz 2, erste Lesart:** In jedem der vier Vierteljahre des Geschäftsjahrs findet mindestens eine Sitzung statt. -/
def jedesVierteljahr30i (beginn : Datum) (ds : List Datum) : Bool :=
  [0, 1, 2, 3].all (fun k => ds.any (imVierteljahr30i beginn k))

/-- **§ 30i Abs 3 Satz 2, zweite Lesart:** Zwischen zwei Sitzungen liegen höchstens drei Monate, die erste liegt höchstens drei Monate nach dem Beginn des Geschäftsjahrs und das Ende des Geschäftsjahrs höchstens drei Monate nach der letzten. Die Tage sind in zeitlicher Reihenfolge. -/
def hoechstensDreiMonateAbstand30i (beginn : Datum) (ds : List Datum) : Bool :=
  match ds.head?, ds.getLast? with
  | some erste, some letzte =>
    Datum.le erste (beginn.plusMonate 3) &&
    (ds.zip ds.tail).all (fun p => Datum.le p.2 (p.1.plusMonate 3)) &&
    Datum.le (beginn.plusMonate 12) (letzte.plusMonate 3)
  | _, _ => false

/-- **§ 30i Abs 3 Satz 2:** ‚Die Sitzungen haben vierteljährlich stattzufinden.‘ Ob das je ein Vierteljahr des Geschäftsjahrs oder einen Abstand von höchstens drei Monaten meint, sagt der Text nicht: `ja`, wenn beide Lesarten erfüllt sind, `nein`, wenn keine, sonst `offen`. Zusammenkünfte, die nicht in zeitlicher Reihenfolge eingegeben sind: `none`.
    * @key p30i/abs3/satz2 -/
def vierteljaehrlich30i (beginn : Datum) (zs : List Zusammenkunft30i) : Option Wertung :=
  let ds := sitzungstage30i beginn zs
  if !geordnet30i (zs.map (·.tag)) then none
  else
    let a := jedesVierteljahr30i beginn ds
    let b := hoechstensDreiMonateAbstand30i beginn ds
    some (if a && b then .ja else if !a && !b then .nein else .offen)

/-- **§ 30i Abs 3:** Sind beide Sätze erfüllt (mindestens vier Sitzungen, vierteljährlich)? `nein`, wenn weniger als vier; sonst das Ergebnis der Lesarten von Satz 2.
    * @key p30i/abs3/satz1
    * @key p30i/abs3/satz2 -/
def sitzungspflichtErfuellt30i (beginn : Datum) (zs : List Zusammenkunft30i) : Option Wertung :=
  (vierteljaehrlich30i beginn zs).map (Wertung.und (Wertung.ofBool (mindestensVier30i beginn zs)))

/-! ## Überwachung, Bericht, Einsicht, Generalversammlung (§ 30j Abs 1 bis 4) -/

/-- Was der Aufsichtsrat tun will. -/
inductive Massnahme30j where
  /-- Die Geschäftsführung überwachen (Abs 1). -/
  | ueberwachen
  /-- Bücher, Schriften und Vermögensgegenstände einsehen und prüfen (Abs 3). -/
  | einsehenUndPruefen
  /-- Einzelne Mitglieder damit beauftragen (Abs 3). -/
  | mitgliederBeauftragen
  /-- Besondere Sachverständige beauftragen; `fuerBestimmteAufgaben`: der Auftrag gilt bestimmten Aufgaben (Abs 3). -/
  | sachverstaendigeBeauftragen (fuerBestimmteAufgaben : Bool)
  /-- Eine Generalversammlung einberufen (Abs 4). -/
  | generalversammlungEinberufen
  /-- Den Geschäftsführern Weisungen erteilen. -/
  | weisungErteilen
  /-- Selbst die Geschäfte führen. -/
  | geschaefteFuehren
  deriving DecidableEq, Repr

/-- **§ 30j Abs 1, 3 und 4, mit der Rechtsprechung:** Pflicht oder Befugnis des Aufsichtsrats.
    * Abs 1: Überwachen ist Pflicht (`besteht`).
    * Abs 3: Einsehen und prüfen, einzelne Mitglieder beauftragen `besteht`; besondere Sachverständige nur ‚für bestimmte Aufgaben‘ (sonst ‚nicht geregelt‘).
    * Abs 4: Die Generalversammlung ist einzuberufen, ‚wenn das Wohl der Gesellschaft es erfordert‘ (`folgeWenn` der Wertung).
    * Weisungen: Der Wortlaut schweigt (‚nicht geregelt‘); nach OGH RS0116172 kommt dem Aufsichtsrat ‚im Regelfall‘ kein Weisungsrecht zu: `ausschlussWenn` der Wertung, ob ein Regelfall vorliegt.
    * Geschäfte führen: Der Wortlaut schweigt; nach RS0116172 »bleibt« die Geschäftsführung »stets den Geschäftsführern vorbehalten«: `ausgeschlossen`.
    * @key p30j/abs1
    * @key p30j/abs3
    * @key p30j/abs4 -/
def befugnis30j (m : Massnahme30j) (nachRechtsprechung : Bool) (wohlErfordert regelfall : Wertung) : Ausgang :=
  match m with
  | .ueberwachen | .einsehenUndPruefen | .mitgliederBeauftragen => .besteht
  | .sachverstaendigeBeauftragen bestimmt => if bestimmt then .besteht else .nichtGeregelt
  | .generalversammlungEinberufen => folgeWenn wohlErfordert
  | .weisungErteilen => if nachRechtsprechung then ausschlussWenn regelfall else .nichtGeregelt
  | .geschaefteFuehren => if nachRechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- Wer den Bericht verlangt (§ 30j Abs 2). -/
inductive Verlangender30j where
  /-- Der Aufsichtsrat (Satz 1). -/
  | aufsichtsrat
  /-- Der Vorsitzende des Aufsichtsrats (Satz 3). -/
  | vorsitzender
  /-- Ein einzelnes Mitglied (Satz 2). -/
  | einzelnesMitglied
  deriving DecidableEq, Repr

/-- Worüber berichtet werden soll (§ 30j Abs 2 Satz 1). -/
inductive Gegenstand30j where
  /-- Angelegenheiten der Gesellschaft. -/
  | angelegenheitDerGesellschaft
  /-- Ihre Beziehungen zu einem Konzernunternehmen. -/
  | beziehungZuKonzernunternehmen
  /-- Etwas anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 30j Abs 2:** Kann der Bericht verlangt werden?
    * Satz 1: Der Aufsichtsrat ‚jederzeit‘ über Angelegenheiten der Gesellschaft einschließlich ihrer Beziehungen zu einem Konzernunternehmen: `besteht`; über anderes sagt der Satz nichts.
    * Satz 2: Ein einzelnes Mitglied ‚jedoch nur an den Aufsichtsrat als solchen‘ (notwendige Bedingung: sonst `ausgeschlossen`); lehnen die Geschäftsführer ab, ‚nur dann, wenn ein anderes Aufsichtsratsmitglied das Verlangen unterstützt‘ (ohne Unterstützung `ausgeschlossen`, mit ihr `besteht`).
    * Satz 3: Der Vorsitzende ‚auch ohne Unterstützung‘. Satz 3 hebt nur das Erfordernis der Unterstützung auf; der Bericht geht auch bei ihm an den Aufsichtsrat als solchen (Annahme, Lesart des Satzbaus).
    Mehr Unterstützende als andere Mitglieder: `none`.
    * @key p30j/abs2/satz1
    * @key p30j/abs2/satz2
    * @key p30j/abs2/satz3 -/
def berichtsverlangen30j (wer : Verlangender30j) (g : Gegenstand30j) (anDenAufsichtsratAlsSolchen abgelehnt : Bool) (mitglieder unterstuetzende : Nat) : Option Ausgang :=
  if mitglieder = 0 || mitglieder ≤ unterstuetzende then none
  else match g with
    | .anderer => some .nichtGeregelt
    | .angelegenheitDerGesellschaft | .beziehungZuKonzernunternehmen =>
      match wer with
      | .aufsichtsrat => some .besteht
      | .vorsitzender => some (if anDenAufsichtsratAlsSolchen then .besteht else .ausgeschlossen)
      | .einzelnesMitglied =>
        some (if !anDenAufsichtsratAlsSolchen then .ausgeschlossen
          else if abgelehnt && unterstuetzende = 0 then .ausgeschlossen
          else .besteht)

/-! ## Zustimmungspflichtige Geschäfte (§ 30j Abs 5) -/

/-- Die Betragsgrenzen des Gesellschaftsvertrags (§ 30j Abs 5 Schlussteil Satz 1), in Cent; `none`: der Vertrag setzt keine fest. -/
structure Grenzen30j where
  z1 : Option Nat
  z2 : Option Nat
  z4einzeln : Option Nat
  z4insgesamt : Option Nat
  z5einzeln : Option Nat
  z5insgesamt : Option Nat
  z6 : Option Nat
  deriving DecidableEq, Repr

/-- Ein Geschäft nach § 30j Abs 5 (Beträge in Cent). -/
inductive Geschaeft30j where
  /-- Z 1: Erwerb oder Veräußerung von Anteilen, die eine Beteiligung (§ 189a Z 2 UGB) sein können. -/
  | beteiligung (a : Anteile) (betrag : Nat)
  /-- Z 1: Erwerb, Veräußerung oder Stilllegung von Unternehmen und Betrieben. -/
  | unternehmenOderBetrieb (betrag : Nat)
  /-- Z 2: Erwerb, Veräußerung oder Belastung von Liegenschaften; `gewoehnlich`: gehört zum gewöhnlichen Geschäftsbetrieb (Wertung). -/
  | liegenschaft (gewoehnlich : Wertung) (betrag : Nat)
  /-- Z 3: Errichtung oder Schließung einer Zweigniederlassung. -/
  | zweigniederlassung
  /-- Z 4: Investition mit Anschaffungskosten `betrag`; `summeImGeschaeftsjahr`: alle Investitionen des Geschäftsjahrs einschließlich dieser. -/
  | investition (betrag summeImGeschaeftsjahr : Nat)
  /-- Z 5: Aufnahme einer Anleihe, eines Darlehens oder Kredits; Summe wie bei Z 4. -/
  | kreditaufnahme (betrag summeImGeschaeftsjahr : Nat)
  /-- Z 6: Gewährung von Darlehen und Krediten; `gewoehnlich` wie bei Z 2. -/
  | kreditgewaehrung (gewoehnlich : Wertung) (betrag : Nat)
  /-- Z 7: Aufnahme oder Aufgabe von Geschäftszweigen und Produktionsarten. -/
  | geschaeftszweig
  /-- Z 8: Festlegung allgemeiner Grundsätze der Geschäftspolitik. -/
  | grundsaetzeDerGeschaeftspolitik
  /-- Z 9: Festlegung von Grundsätzen über Gewinn- oder Umsatzbeteiligungen und Pensionszusagen; `anGeschaeftsfuehrerOderLeitende`: an Geschäftsführer oder leitende Angestellte im Sinn des § 80 Abs 1 AktG (Wertung). -/
  | grundsaetzeDerVerguetung (anGeschaeftsfuehrerOderLeitende : Wertung)
  /-- Z 10 Satz 1: Vertrag mit einem Aufsichtsratsmitglied über eine Leistung außerhalb seiner Tätigkeit im Aufsichtsrat; `gegenueberDerGesellschaft`: die Leistung ist der Gesellschaft geschuldet, sonst einem Unternehmen, das von ihr unmittelbar oder mittelbar beherrscht sein kann (Tochterunternehmen, § 189a Z 7 UGB); `entgeltNichtBlossGeringfuegig` (Wertung). -/
  | vertragMitMitglied (ausserhalbDerTaetigkeit gegenueberDerGesellschaft : Bool) (tochterUnmittelbar tochterMittelbar entgeltNichtBlossGeringfuegig : Wertung)
  /-- Z 10 Satz 2: Vertrag mit einem Unternehmen; `erheblichesInteresse`: ein Aufsichtsratsmitglied hat daran ein erhebliches wirtschaftliches Interesse (Wertung). -/
  | vertragMitUnternehmen (erheblichesInteresse : Wertung)
  /-- Schlussteil Satz 2: ein Geschäft einer Art, für die der Gesellschaftsvertrag oder der Aufsichtsrat die Zustimmung angeordnet hat; `bestimmteArt`: die Anordnung betrifft bestimmte Arten von Geschäften. -/
  | angeordnet (bestimmteArt : Bool)
  /-- Ein anderes Geschäft. -/
  | anderes
  deriving DecidableEq, Repr

/-- Eine Betragsgrenze, die der Vertrag festsetzen ‚kann‘ (Z 1 und 2) oder ‚hat‘ (Z 6): ohne Grenze `besteht` die Zustimmungspflicht, über der Grenze `besteht` sie, bis zur Grenze erfasst die Ziffer das Geschäft nicht (‚nicht geregelt‘). -/
def ueberGrenze30j (grenze : Option Nat) (betrag : Nat) : Ausgang :=
  match grenze with
  | none => .besteht
  | some g => if g < betrag then .besteht else .nichtGeregelt

/-- Die Einschränkung ‚soweit dies nicht zum gewöhnlichen Geschäftsbetrieb gehört‘ (Z 2 und 6): gehört das Geschäft dazu, erfasst die Ziffer es nicht (‚nicht geregelt‘); gehört es nicht dazu, das Ergebnis `a`; offen: `offen`, außer `a` ist schon ‚nicht geregelt‘. -/
def ausserhalbDesGewoehnlichen30j (gewoehnlich : Wertung) (a : Ausgang) : Ausgang :=
  match gewoehnlich with
  | .ja => .nichtGeregelt
  | .nein => a
  | .offen => if a = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 30j Abs 5 Z 4 und 5 mit Schlussteil Satz 1:** Zwei Betragsgrenzen ‚im einzelnen und insgesamt in einem Geschäftsjahr‘. Übersteigt das Geschäft beide, `besteht` die Pflicht; keine, erfasst die Ziffer es nicht; nur eine, ist offen, ob das ‚und‘ beide verlangt oder jede genügt (`offen`, Lesart). Fehlt eine der Grenzen im Vertrag, sagt der Wortlaut nicht, welche Geschäfte erfasst sind (`offen`); nach OGH RS0059893 sind dann alle diese Geschäfte zustimmungspflichtig (»alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrates zu unterwerfen sind, soweit in der Satzung keine Betragsgrenzen festgesetzt wurden«): `besteht`. -/
def zweiGrenzen30j (nachRechtsprechung : Bool) (einzeln insgesamt : Option Nat) (betrag summe : Nat) : Ausgang :=
  match einzeln, insgesamt with
  | some e, some i =>
    let a := decide (e < betrag)
    let b := decide (i < summe)
    if a && b then .besteht else if !a && !b then .nichtGeregelt else .offen
  | _, _ => if nachRechtsprechung then .besteht else .offen

/-- **§ 30j Abs 5 Satz 1, Z 1 bis 10 und Schlussteil:** Soll das Geschäft nur mit Zustimmung des Aufsichtsrats vorgenommen werden? `besteht` heißt: zustimmungspflichtig; ‚nicht geregelt‘: Abs 5 erfasst es nicht. Die Pflicht wirkt nur im Innenverhältnis (‚sollen‘; nach außen § 20 Abs 2, Satz `zustimmung30j_nach_aussen`). Z 11 rechnet `leitendeStellung30j`. Eine Summe des Geschäftsjahrs unter dem einzelnen Betrag ist eine unmögliche Eingabe: `none`.
    * Z 1: Beteiligung nach `UGB.RechnungslegungBegriffe.beteiligung` (Wertung) und Betragsgrenze (‚kann‘); Unternehmen und Betriebe mit derselben Grenze.
    * Z 2: außerhalb des gewöhnlichen Geschäftsbetriebs und über der Grenze (‚kann‘).
    * Z 3, 7, 8: `besteht`.
    * Z 4, 5: `zweiGrenzen30j` (Lesart und Rechtsprechung zu fehlenden Grenzen).
    * Z 6: außerhalb des gewöhnlichen Geschäftsbetriebs und über der Grenze; ohne Grenze erfasst die Ziffer nach ihrem Wortlaut jede solche Gewährung (wie RS0059893).
    * Z 9: wenn die Grundsätze Geschäftsführer oder leitende Angestellte betreffen (Wertung).
    * Z 10 Satz 1: Leistung außerhalb der Tätigkeit im Aufsichtsrat, an die Gesellschaft oder ein Tochterunternehmen (`UGB.RechnungslegungBegriffe.tochterunternehmen`), gegen ein nicht bloß geringfügiges Entgelt (Wertungen, `und`); Satz 2: erhebliches wirtschaftliches Interesse eines Mitglieds am Vertragspartner.
    * Schlussteil Satz 2: angeordnet für bestimmte Arten von Geschäften: `besteht`; eine Anordnung, die nicht bestimmte Arten betrifft, deckt der Satz nicht.
    * @key p30j/abs5/satz1
    * @key p30j/abs5/z1
    * @key p30j/abs5/z2
    * @key p30j/abs5/z3
    * @key p30j/abs5/z4
    * @key p30j/abs5/z5
    * @key p30j/abs5/z6
    * @key p30j/abs5/z7
    * @key p30j/abs5/z8
    * @key p30j/abs5/z9
    * @key p30j/abs5/z10/satz1
    * @key p30j/abs5/z10/satz2
    * @key p30j/abs5/s1/satz2 -/
def zustimmungspflichtig30j (nachRechtsprechung : Bool) (gr : Grenzen30j) : Geschaeft30j → Option Ausgang
  | .beteiligung a betrag =>
    some (match beteiligung a with
      | .ja => ueberGrenze30j gr.z1 betrag
      | .nein => .nichtGeregelt
      | .offen => if ueberGrenze30j gr.z1 betrag = .nichtGeregelt then .nichtGeregelt else .offen)
  | .unternehmenOderBetrieb betrag => some (ueberGrenze30j gr.z1 betrag)
  | .liegenschaft g betrag => some (ausserhalbDesGewoehnlichen30j g (ueberGrenze30j gr.z2 betrag))
  | .zweigniederlassung | .geschaeftszweig | .grundsaetzeDerGeschaeftspolitik => some .besteht
  | .investition betrag summe =>
    if summe < betrag then none else some (zweiGrenzen30j nachRechtsprechung gr.z4einzeln gr.z4insgesamt betrag summe)
  | .kreditaufnahme betrag summe =>
    if summe < betrag then none else some (zweiGrenzen30j nachRechtsprechung gr.z5einzeln gr.z5insgesamt betrag summe)
  | .kreditgewaehrung g betrag => some (ausserhalbDesGewoehnlichen30j g (ueberGrenze30j gr.z6 betrag))
  | .grundsaetzeDerVerguetung w => some (folgeWenn w)
  | .vertragMitMitglied ausserhalb gesellschaft tu tm entgelt =>
    some (if !ausserhalb then .nichtGeregelt
      else folgeWenn (Wertung.und (if gesellschaft then .ja else tochterunternehmen tu tm) entgelt))
  | .vertragMitUnternehmen w => some (folgeWenn w)
  | .angeordnet bestimmt => some (if bestimmt then .besteht else .nichtGeregelt)
  | .anderes => some .nichtGeregelt

/-- Die Ziffern des § 30j Abs 5. -/
inductive Ziffer30j where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11
  deriving DecidableEq, Repr

/-- **§ 30j Abs 5 Schlussteil Satz 1 (Befugnis):** ‚Zu den in den Z 1 und 2 genannten Geschäften kann der Gesellschaftsvertrag Betragsgrenzen festsetzen, zu den in den Z 4, 5 und 6 genannten Geschäften hat er Betragsgrenzen festzusetzen.‘ Befugnis zur Festsetzung bei Z 1, 2, 4, 5 und 6 (`besteht`); für die übrigen Ziffern sagt der Satz nichts.
    * @key p30j/abs5/s1/satz1 -/
def betragsgrenzeBefugnis30j : Ziffer30j → Ausgang
  | .z1 | .z2 | .z4 | .z5 | .z6 => .besteht
  | _ => .nichtGeregelt

/-- **§ 30j Abs 5 Schlussteil Satz 1 (Pflicht):** Pflicht zur Festsetzung nur bei Z 4, 5 und 6 (‚hat‘); bei Z 1 und 2 nur Befugnis (‚kann‘), sonst nichts.
    * @key p30j/abs5/s1/satz1 -/
def betragsgrenzePflicht30j : Ziffer30j → Ausgang
  | .z4 | .z5 | .z6 => .besteht
  | _ => .nichtGeregelt

/-- **Folge fehlender Betragsgrenzen für den Gesellschaftsvertrag (§ 30j Abs 5 Schlussteil Satz 1):** Ist der Satzungsbeschluss ohne die Grenzen der Z 4 bis 6 deshalb unwirksam? Der Wortlaut nennt keine Folge (‚nicht geregelt‘; eine Ordnungsvorschrift ohne Rechtsfolge). Nach OGH RS0059918 ist die Anordnung eine »auf die Gültigkeit eines widersprechenden Satzungsbeschlusses einflußlose lex imperfekta«: `ausgeschlossen`. Bei den anderen Ziffern stellt sich die Frage nicht (‚nicht geregelt‘).
    * @key p30j/abs5/s1/satz1 -/
def unwirksamOhneGrenze30j (nachRechtsprechung : Bool) (z : Ziffer30j) : Ausgang :=
  if betragsgrenzePflicht30j z = .besteht && nachRechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- Wer den Bestätigungsvermerk gezeichnet hat oder für den Prüfer tätig war (§ 30j Abs 5 Z 11). -/
inductive Pruefer30j where
  | abschlusspruefer
  | konzernabschlusspruefer
  | prueferEinesBedeutendenVerbundenenUnternehmens
  | unterzeichnenderWirtschaftspruefer
  /-- Eine für ihn tätige Person mit maßgeblich leitender Funktion bei der Prüfung; `zugelassenerAbschlusspruefer` und `beteiligung`: Tag ihrer unmittelbaren Beteiligung an der Prüfung (für § 271c Abs 1a UGB). -/
  | taetigePerson (zugelassenerAbschlusspruefer : Bool) (beteiligung : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis nach § 30j Abs 5 Z 11. -/
inductive Folge30j11 where
  /-- Die Übernahme soll nur mit Zustimmung des Aufsichtsrats erfolgen. -/
  | zustimmungspflichtig
  /-- Die Übernahme ist nach § 271c UGB untersagt; Z 11 gilt dafür nicht (‚soweit dies nicht gemäß § 271c UGB untersagt ist‘). -/
  | untersagtNach271c
  /-- Z 11 erfasst die Übernahme nicht. -/
  | nichtErfasst
  /-- Hängt an einer offenen Wertung oder einem offenen Fristende. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 30j Abs 5 Z 11 (Frist, offene Lesart des Rahmens):** Das Ende der zwei Jahre nach Zeichnung des Bestätigungsvermerks: der Tag zwei Jahre danach (`Datum.plusJahre`, ein 29. Februar wird zum 28. Februar; Annahme). Ob das Ende an einem freien Tag verschoben wird, sagt der Text nicht (es ist keine Frist für eine Handlung, sondern ein Zeitraum, in dem eine Handlung der Zustimmung bedarf): `Regel.keine` und `Regel.art5`, `offen` dazwischen.
    * @key p30j/abs5/z11 -/
def zweiJahreEnde30j (k : Fristkalender) (zeichnung : Datum) : Ende :=
  let t := (zeichnung.plusJahre 2).toTag
  let a := Regel.keine.ende k t
  let b := Regel.art5.ende k t
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 30j Abs 5 Z 11:** Liegt der Tag `beginn` ‚innerhalb von zwei Jahren nach Zeichnung des Bestätigungsvermerks‘? Vor der Zeichnung `nein`; der Tag der Zeichnung gehört dazu (wie in `UGB.AbschlusspruefungUnabhaengigkeit.verbotenImZeitraum`).
    * @key p30j/abs5/z11 -/
def innerhalbZweierJahre30j (k : Fristkalender) (zeichnung beginn : Datum) : Wertung :=
  if Datum.lt beginn zeichnung then .nein else (zweiJahreEnde30j k zeichnung).rechtzeitig beginn.toTag

/-- **§ 271c UGB, wie § 30j Abs 5 Z 11 darauf verweist:** Ist die Übernahme einer leitenden Stellung am Tag `beginn` nach § 271c untersagt? Für die Prüfer des Abs 1 der Zeitraum von einem Jahr, bei einer Gesellschaft von öffentlichem Interesse (§ 189a Z 1 lit a und d UGB) oder einer fünffach großen Gesellschaft von zwei Jahren ab der Zeichnung (`UGB.AbschlusspruefungUnabhaengigkeit.verbotsjahre`, `UGB.AbschlusspruefungUnabhaengigkeit.verbotenImZeitraum`); für die tätige Person nach Abs 1a ein Jahr ab ihrer unmittelbaren Beteiligung, nur wenn sie selbst zugelassene Abschlussprüferin ist, sonst untersagt § 271c es ihr nicht (`nein`).
    * @key p30j/abs5/z11 -/
def untersagtNach271c30j (p : Pruefer30j) (oeffentlichesInteresseLitAD fuenffachGross : Bool) (zeichnung beginn : Datum) : Wertung :=
  match p with
  | .taetigePerson zugelassen beteiligung => if abs1aErfasst zugelassen then verbotenImZeitraum beteiligung beginn 1 else .nein
  | _ => verbotenImZeitraum zeichnung beginn (verbotsjahre oeffentlichesInteresseLitAD fuenffachGross)

/-- **§ 30j Abs 5 Z 11:** Die Übernahme einer leitenden Stellung (§ 80 AktG, Wertung) in der Gesellschaft durch einen der genannten Prüfer innerhalb von zwei Jahren nach Zeichnung des Bestätigungsvermerks, ‚soweit dies nicht gemäß § 271c UGB untersagt ist‘. Ist keine leitende Stellung oder liegt der Tag nach den zwei Jahren: `nichtErfasst`. Untersagt § 271c es (und ist die Stellung eine leitende): `untersagtNach271c`. Steht beides fest und ist sie nicht untersagt: `zustimmungspflichtig`. Sonst `offen`.
    * @key p30j/abs5/z11 -/
def leitendeStellung30j (k : Fristkalender) (p : Pruefer30j) (leitendeStellung : Wertung) (oeffentlichesInteresseLitAD fuenffachGross : Bool)
    (zeichnung beginn : Datum) : Folge30j11 :=
  let erfasst := Wertung.und leitendeStellung (innerhalbZweierJahre30j k zeichnung beginn)
  let verbot := untersagtNach271c30j p oeffentlichesInteresseLitAD fuenffachGross zeichnung beginn
  match erfasst, verbot with
  | .nein, _ => .nichtErfasst
  | _, .ja => if leitendeStellung = .ja then .untersagtNach271c else .offen
  | .ja, .nein => .zustimmungspflichtig
  | _, _ => .offen

/-! ## Keine Ausübung durch andere, Vertretung bei einer Sitzung, Vorsitz (§ 30j Abs 6) -/

/-- Was ausgeübt werden soll. -/
inductive Aufgabe30j where
  /-- Die Obliegenheiten des Mitglieds in einer einzelnen Sitzung. -/
  | obliegenheitInEinerSitzung
  /-- Andere Obliegenheiten (außerhalb einer einzelnen Sitzung). -/
  | andereObliegenheit
  /-- Das Recht, den Vorsitz zu führen. -/
  | vorsitz
  deriving DecidableEq, Repr

/-- Wer an Stelle des Mitglieds handeln soll. -/
inductive Ausuebender30j where
  | anderesAufsichtsratsmitglied
  | nichtmitglied
  deriving DecidableEq, Repr

/-- **§ 30j Abs 6:** Darf ein anderer die Obliegenheit ausüben? Satz 1: grundsätzlich nicht (`ausgeschlossen`). Satz 2: Der Gesellschaftsvertrag ‚kann aber zulassen‘, dass ein Mitglied ein anderes Mitglied ‚schriftlich mit seiner Vertretung bei einer einzelnen Sitzung betraut‘: `besteht`, wenn alles zusammentrifft; sonst bleibt es bei Satz 1. Satz 3: Der Vorsitz kann nicht übertragen werden (`ausgeschlossen`).
    * @key p30j/abs6/satz1
    * @key p30j/abs6/satz2
    * @key p30j/abs6/satz3 -/
def ausuebungDurchAndere30j (a : Aufgabe30j) (wer : Ausuebender30j) (vertragLaesstZu schriftlich : Bool) : Ausgang :=
  match a, wer with
  | .obliegenheitInEinerSitzung, .anderesAufsichtsratsmitglied => if vertragLaesstZu && schriftlich then .besteht else .ausgeschlossen
  | _, _ => .ausgeschlossen

/-- **§ 30j Abs 6 Satz 2 mit § 30g Abs 5:** Beschlussfähigkeit einer Sitzung, in der `vertretene` Mitglieder durch andere Mitglieder vertreten sind: Das vertretene Mitglied ‚ist bei der Feststellung der Beschlußfähigkeit einer Sitzung nicht mitzuzählen‘, es zählen nur die `anwesende` Mitglieder (`Ausschuesse30g.beschlussfaehig30g`). Mehr Anwesende und Vertretene als Mitglieder: `none`.
    * @key p30j/abs6/satz2 -/
def beschlussfaehigMitVertretung30j (mitglieder anwesende vertretene : Nat) (vertraglicheZahl : Option Nat) : Option Ausgang :=
  if mitglieder < anwesende + vertretene then none
  else Ausschuesse30g.beschlussfaehig30g .aufsichtsrat mitglieder anwesende vertraglicheZahl

/-! ## Sätze -/

/-- Beispieldatum. -/
def tag30h (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- § 30h, Beispiele zu jedem Zweig: Mitglieder und Geschäftsführer sind nicht ausgeschlossen, ein eigenes Teilnahmerecht gibt der Text ihnen nicht; der Sachverständige nur, wenn er zur Beratung über einzelne Gegenstände zugezogen ist; das Aufsichtsratsmitglied außerhalb des Ausschusses, wenn nichts anderes bestimmt ist; der Abschlussprüfer bei der Prüfungssitzung, bei offener Zuziehung offen; wer an Stelle eines Mitglieds kommt, nur mit Vertrag und schriftlicher Ermächtigung. -/
theorem teilnahme30h_beispiele :
    teilnahme30h .aufsichtsrat .mitglied false .nichtGeregelt false false false = .nichtGeregelt ∧
    teilnahme30h .aufsichtsrat .geschaeftsfuehrer false .nichtGeregelt false false false = .nichtGeregelt ∧
    teilnahme30h .aufsichtsrat .sachverstaendigerOderAuskunftsperson true .nichtGeregelt false false false = .besteht ∧
    teilnahme30h .aufsichtsrat .sachverstaendigerOderAuskunftsperson false .nichtGeregelt false false false = .ausgeschlossen ∧
    teilnahme30h .ausschuss .mitgliedAusserhalbDesAusschusses false .nichtGeregelt false false false = .besteht ∧
    teilnahme30h .ausschuss .mitgliedAusserhalbDesAusschusses false .nichtGeregelt false false true = .ausgeschlossen ∧
    teilnahme30h .aufsichtsrat .mitgliedAusserhalbDesAusschusses false .nichtGeregelt false false true = .nichtGeregelt ∧
    teilnahme30h .aufsichtsrat .pruefer false (zuziehung30h .abschlusspruefer true true true false) false false false = .besteht ∧
    teilnahme30h .aufsichtsrat .pruefer false (zuziehung30h .abschlusspruefer true false false false) false false false = .offen ∧
    teilnahme30h .aufsichtsrat .pruefer true (zuziehung30h .abschlusspruefer true false false false) false false false = .besteht ∧
    teilnahme30h .aufsichtsrat .pruefer false (zuziehung30h .abschlusspruefer false false false false) false false false = .ausgeschlossen ∧
    teilnahme30h .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt true true false = .besteht ∧
    teilnahme30h .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt true false false = .ausgeschlossen ∧
    teilnahme30h .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt false true false = .ausgeschlossen ∧
    teilnahme30h .ausschuss .andere true .besteht true true false = .ausgeschlossen := by decide

/-- § 30h Abs 1 Satz 1: Eine Person, die keiner der genannten Gruppen angehört, ist für alle übrigen Eingaben ausgeschlossen. -/
theorem andere_nie30h (s : Sitzung30h) (z : Bool) (zu : Ausgang) (v e a : Bool) : teilnahme30h s .andere z zu v e a = .ausgeschlossen := rfl

/-- § 30h Abs 1 Satz 3: Bei allen drei Gegenständen sind beide Prüfer zuzuziehen (der der Nachhaltigkeitsberichterstattung, wenn sie geprüft wird); bei nur einem Gegenstand ist es offen (Lesart des ‚und‘); ohne einen der Gegenstände sagt der Satz nichts. Abgleich mit § 30g Abs 4a Z 2 (`Ausschuesse30g.beizuziehen30g`): Auch für den Prüfungsausschuss, der sich mit dem Jahresabschluss beschäftigt, ist der Abschlussprüfer beizuziehen. -/
theorem zuziehung30h_beispiele :
    zuziehung30h .abschlusspruefer true true true false = .besteht ∧
    zuziehung30h .prueferDerNachhaltigkeitsberichterstattung true true true true = .besteht ∧
    zuziehung30h .prueferDerNachhaltigkeitsberichterstattung true true true false = .nichtGeregelt ∧
    zuziehung30h .abschlusspruefer false true false false = .offen ∧
    zuziehung30h .abschlusspruefer false false true false = .offen ∧
    zuziehung30h .abschlusspruefer true true false false = .offen ∧
    zuziehung30h .abschlusspruefer false false false true = .nichtGeregelt ∧
    Ausschuesse30g.beizuziehen30g [.jahresabschluss] = [.abschlusspruefer] := by decide

/-- § 30h Abs 3 Satz 2 und § 30g Abs 5 Satz 4: Wer nach Abs 3 zugelassen ist, darf die schriftliche Stimme überreichen; ob sie als schriftliche Stimmabgabe zählt, regelt § 30g Abs 5 Satz 4 (ohne Vorsehen in Vertrag oder durch den Aufsichtsrat dort ‚nicht geregelt‘). Ohne Zulassung nach Abs 3 sagt Satz 2 nichts. -/
theorem ueberreichen30h_und_stimmabgabe :
    stimmabgabenUeberreichen30h true true = .besteht ∧
    stimmabgabenUeberreichen30h true false = .nichtGeregelt ∧
    stimmabgabenUeberreichen30h false true = .nichtGeregelt ∧
    Ausschuesse30g.stimmabgabeEinzelner30g .schriftlich false false = .nichtGeregelt ∧
    Ausschuesse30g.stimmabgabeEinzelner30g .schriftlich true false = .besteht := by decide

/-- § 30h Abs 3 und § 30j Abs 6: Wer nach § 30h Abs 3 an Stelle eines Mitglieds an der Sitzung teilnimmt und dessen schriftliche Stimme überreicht, übt dessen Obliegenheiten nicht aus; die Ausübung durch ein Nichtmitglied bleibt nach § 30j Abs 6 Satz 1 ausgeschlossen. -/
theorem bote_kein_vertreter30h :
    teilnahme30h .aufsichtsrat .anStelleEinesMitglieds false .nichtGeregelt true true false = .besteht ∧
    stimmabgabenUeberreichen30h true true = .besteht ∧
    ausuebungDurchAndere30j .obliegenheitInEinerSitzung .nichtmitglied true true = .ausgeschlossen := by decide

/-- § 30i Abs 1 Satz 1: Ein Mitglied mit Zweck und Gründen genügt; ohne sie gibt der Satz kein Recht; alle Geschäftsführer `besteht`, einer von zweien offen; kein oder zu viele Verlangende sind unmöglich. -/
theorem einberufung30i_beispiele :
    einberufungspflicht30i (.aufsichtsratsmitglieder 1) 3 2 true = some .besteht ∧
    einberufungspflicht30i (.aufsichtsratsmitglieder 1) 3 2 false = some .nichtGeregelt ∧
    einberufungspflicht30i (.geschaeftsfuehrer 2) 3 2 true = some .besteht ∧
    einberufungspflicht30i (.geschaeftsfuehrer 1) 3 2 true = some .offen ∧
    einberufungspflicht30i (.geschaeftsfuehrer 1) 3 1 true = some .besteht ∧
    einberufungspflicht30i (.aufsichtsratsmitglieder 4) 3 2 true = none ∧
    einberufungspflicht30i (.aufsichtsratsmitglieder 3) 3 2 true = some .besteht ∧
    einberufungspflicht30i (.geschaeftsfuehrer 0) 3 2 true = none ∧
    einberufungspflicht30i (.geschaeftsfuehrer 3) 3 2 true = none := by decide

/-- § 30i Abs 1 Satz 2, Werktag: Einberufung am Dienstag, 1. 12. 2026; die zwei Wochen enden am Dienstag, 15. 12. 2026, in beiden Rahmen. Die Sitzung am 15. ist rechtzeitig, am 16. nicht mehr; eine Sitzung vor der Einberufung ist unmöglich. -/
theorem sitzungsfrist30i_werktag :
    sitzungsfristEnde30i kalender2026 (tagNr 2026 12 1) = .am (tagNr 2026 12 15) ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 15) = some .ja ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 16) = some .nein ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 1) = some .ja ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 1) (tagNr 2026 11 30) = none := by decide

/-- § 30i Abs 1 Satz 2, Feiertag: Einberufung am Freitag, 11. 12. 2026; das rechnerische Ende ist der Christtag (Freitag, 25. 12. 2026). Ohne Verschiebung bleibt es der 25., nach Art 5 EuFrÜb rückt es über Stephanstag (Samstag) und Sonntag auf Montag, 28. 12.; dazwischen `offen`. Samstagsende: Einberufung am 14. 11. 2026, Ende Samstag, 28. 11., oder Montag, 30. 11. -/
theorem sitzungsfrist30i_feiertag :
    sitzungsfristEnde30i kalender2026 (tagNr 2026 12 11) = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 25) = some .ja ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 26) = some .offen ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) = some .offen ∧
    sitzungRechtzeitig30i kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) = some .nein ∧
    sitzungsfristEnde30i kalender2026 (tagNr 2026 11 14) = .offen (tagNr 2026 11 28) (tagNr 2026 11 30) := by decide

/-- § 30i Abs 2: Zwei Mitglieder dürfen nach Nichtentsprechen selbst einberufen, ohne Mitteilung des Sachverhalts gibt der Absatz das Recht nicht; alle Geschäftsführer ebenso, einige von mehreren offen, außer dem Verlangen wurde entsprochen. -/
theorem selbsteinberufung30i_beispiele :
    selbsteinberufung30i (.aufsichtsratsmitglieder 2) 3 2 .ja true = some .besteht ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 2) 3 2 .nein true = some .nichtGeregelt ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 2) 3 2 .offen true = some .offen ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 2) 3 2 .ja false = some .nichtGeregelt ∧
    selbsteinberufung30i (.geschaeftsfuehrer 2) 3 2 .ja true = some .besteht ∧
    selbsteinberufung30i (.geschaeftsfuehrer 1) 3 2 .ja true = some .offen ∧
    selbsteinberufung30i (.geschaeftsfuehrer 1) 3 2 .nein true = some .nichtGeregelt ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 4) 3 2 .ja true = none ∧
    selbsteinberufung30i (.geschaeftsfuehrer 3) 3 2 .ja true = none := by decide

/-- § 30i Abs 2, Spannung: Beruft ein einzelnes Mitglied ein, schweigt der Wortlaut (‚nicht geregelt‘); nach RS0049282 ist es ein Nichtberechtigter (`ausgeschlossen`). Bei zwei Mitgliedern rechnen beide gleich. -/
theorem einzelnes_mitglied30i_wortlaut_und_rechtsprechung :
    selbsteinberufungWortlaut30i (.aufsichtsratsmitglieder 1) 3 2 .ja true = some .nichtGeregelt ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 1) 3 2 .ja true = some .ausgeschlossen ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 1) 3 2 .ja false = some .ausgeschlossen ∧
    selbsteinberufungWortlaut30i (.aufsichtsratsmitglieder 2) 3 2 .ja true = selbsteinberufung30i (.aufsichtsratsmitglieder 2) 3 2 .ja true := by decide

/-- § 30i Abs 2 mit RS0049282 und RS0059833: Die Einberufung durch ein einzelnes Mitglied ist ein Mangel; bei möglichem anderem Ergebnis ist der Beschluss nichtig. Nehmen alle Mitglieder teil, ist der Mangel geheilt und der Beschluss aus diesem Grund nicht nichtig. Ohne Angabe des Gegenstands ist die Einberufung auch durch den Berechtigten mangelhaft; bei offener Berechtigung offen. -/
theorem heilung30i_beispiele :
    einberufungsmangel30i (nichtberechtigt30i .ausgeschlossen) true false = .ja ∧
    einberufungsmangel30i (nichtberechtigt30i .ausgeschlossen) true true = .nein ∧
    einberufungsmangel30i (nichtberechtigt30i .besteht) false false = .ja ∧
    einberufungsmangel30i (nichtberechtigt30i .besteht) true false = .nein ∧
    einberufungsmangel30i (nichtberechtigt30i .nichtGeregelt) true false = .offen ∧
    nichtigWegenEinberufung30i .nichtGeregelt (einberufungsmangel30i .ja true false) .ja = .besteht ∧
    nichtigWegenEinberufung30i .nichtGeregelt (einberufungsmangel30i .ja true true) .ja = .nichtGeregelt ∧
    nichtigWegenEinberufung30i .nichtGeregelt (einberufungsmangel30i .ja true false) .nein = .nichtGeregelt ∧
    nichtigWegenEinberufung30i .ausgeschlossen (einberufungsmangel30i .nein true false) .nein = .besteht := by decide

/-- § 30i Abs 3, Beispiele für das Geschäftsjahr, das am 1. 1. 2026 beginnt: vier Sitzungen in der Mitte jedes Quartals erfüllen beide Lesarten; drei Sitzungen genügen nicht (Grenze vier); eine bloße Information an Stelle der vierten Sitzung zählt nicht (so auch der Rechtssatz zu § 30i, siehe Kopf); vier Sitzungen nur im ersten Halbjahr erfüllen keine Lesart des Satzes 2; Zusammenkünfte außer der Reihe sind unmöglich (`none`). -/
theorem sitzungen30i_beispiele :
    sitzungspflichtErfuellt30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩, ⟨tag30h 2026 12 15, .sitzung⟩] = some .ja ∧
    sitzungspflichtErfuellt30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩] = some .nein ∧
    mindestensVier30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩, ⟨tag30h 2026 12 15, .blosseInformation⟩] = false ∧
    mindestensVier30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩, ⟨tag30h 2027 1 1, .sitzung⟩] = false ∧
    mindestensVier30i (tag30h 2026 1 1)
      [⟨tag30h 2026 1 1, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩, ⟨tag30h 2026 12 31, .sitzung⟩] = true ∧
    sitzungspflichtErfuellt30i (tag30h 2026 1 1)
      [⟨tag30h 2026 1 5, .sitzung⟩, ⟨tag30h 2026 2 5, .sitzung⟩, ⟨tag30h 2026 3 5, .sitzung⟩, ⟨tag30h 2026 4 5, .sitzung⟩] = some .nein ∧
    sitzungspflichtErfuellt30i (tag30h 2026 1 1)
      [⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩, ⟨tag30h 2026 12 15, .sitzung⟩] = none := by decide

/-- § 30i Abs 3 Satz 2, die zwei Lesarten gehen in beide Richtungen auseinander: Sitzungen am 1. 1., 30. 6., 1. 7. und 31. 12. liegen in jedem Vierteljahr, aber mit fast sechs Monaten Abstand (`offen`); Sitzungen am 1. 4., 1. 5., 1. 7. und 1. 10. halten die drei Monate ein (das Ende des Geschäftsjahrs, 1. 1. 2027, liegt genau drei Monate nach der letzten), lassen aber das erste Vierteljahr aus (`offen`). Am 2. 4. statt am 1. 4. hält auch die zweite Lesart nicht mehr (Grenze der drei Monate). -/
theorem vierteljaehrlich30i_lesarten :
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 1 1, .sitzung⟩, ⟨tag30h 2026 6 30, .sitzung⟩, ⟨tag30h 2026 7 1, .sitzung⟩, ⟨tag30h 2026 12 31, .sitzung⟩] = some .offen ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 4 1, .sitzung⟩, ⟨tag30h 2026 5 1, .sitzung⟩, ⟨tag30h 2026 7 1, .sitzung⟩, ⟨tag30h 2026 10 1, .sitzung⟩] = some .offen ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 4 2, .sitzung⟩, ⟨tag30h 2026 5 1, .sitzung⟩, ⟨tag30h 2026 7 1, .sitzung⟩, ⟨tag30h 2026 10 1, .sitzung⟩] = some .nein ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 31, .sitzung⟩, ⟨tag30h 2026 5 1, .sitzung⟩, ⟨tag30h 2026 7 1, .sitzung⟩, ⟨tag30h 2026 10 1, .sitzung⟩] = some .ja ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 31, .sitzung⟩, ⟨tag30h 2026 5 1, .sitzung⟩, ⟨tag30h 2026 7 1, .sitzung⟩, ⟨tag30h 2026 9 30, .sitzung⟩] = some .nein := by decide

/-- § 30i Abs 3 Satz 2, Grenzen der Lesarten: Fehlt genau das zweite oder genau das dritte Vierteljahr, ist keine Lesart erfüllt (`nein`), auch wenn eine Sitzung Anfang Juli folgt; ein Abstand von dreieinhalb Monaten zwischen Sitzungen in jedem Vierteljahr erfüllt nur die erste Lesart (`offen`). Ohne Sitzung `nein`; zwei Sitzungen am selben Tag stehen in zeitlicher Reihenfolge. -/
theorem vierteljaehrlich30i_grenzen :
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 2 15, .sitzung⟩, ⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 8 15, .sitzung⟩, ⟨tag30h 2026 11 15, .sitzung⟩] = some .nein ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 2 15, .sitzung⟩, ⟨tag30h 2026 5 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 11 15, .sitzung⟩] = some .nein ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 2 15, .sitzung⟩, ⟨tag30h 2026 7 15, .sitzung⟩, ⟨tag30h 2026 8 15, .sitzung⟩, ⟨tag30h 2026 11 15, .sitzung⟩] = some .nein ∧
    vierteljaehrlich30i (tag30h 2026 1 1)
      [⟨tag30h 2026 1 1, .sitzung⟩, ⟨tag30h 2026 4 1, .sitzung⟩, ⟨tag30h 2026 7 15, .sitzung⟩, ⟨tag30h 2026 10 1, .sitzung⟩] = some .offen ∧
    vierteljaehrlich30i (tag30h 2026 1 1) [] = some .nein ∧
    sitzungspflichtErfuellt30i (tag30h 2026 1 1)
      [⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 3 15, .sitzung⟩, ⟨tag30h 2026 6 15, .sitzung⟩, ⟨tag30h 2026 9 15, .sitzung⟩,
       ⟨tag30h 2026 12 15, .sitzung⟩] = some .ja := by decide

/-- § 30i Abs 1 und 2, Zahlen: Drei von drei Mitgliedern dürfen auch bei nur einem Geschäftsführer selbst einberufen, drei von drei Geschäftsführern auch bei zwei Mitgliedern; ein Verlangen von null Mitgliedern ist unmöglich. -/
theorem selbsteinberufung30i_zahlen :
    selbsteinberufung30i (.aufsichtsratsmitglieder 3) 3 1 .ja true = some .besteht ∧
    selbsteinberufungWortlaut30i (.aufsichtsratsmitglieder 3) 3 1 .ja true = some .besteht ∧
    selbsteinberufung30i (.geschaeftsfuehrer 3) 2 3 .ja true = some .besteht ∧
    einberufungspflicht30i (.aufsichtsratsmitglieder 0) 3 1 true = none ∧
    selbsteinberufung30i (.aufsichtsratsmitglieder 0) 3 1 .ja true = none := by decide

/-- § 30j Abs 1, 3 und 4 mit RS0116172: Überwachen, Einsehen und Beauftragen; Sachverständige nur für bestimmte Aufgaben; die Generalversammlung nach dem Wohl der Gesellschaft; Weisungen und eigene Geschäftsführung schließt erst die Rechtsprechung aus. -/
theorem befugnis30j_beispiele :
    befugnis30j .ueberwachen false .offen .offen = .besteht ∧
    befugnis30j .einsehenUndPruefen false .offen .offen = .besteht ∧
    befugnis30j .mitgliederBeauftragen false .offen .offen = .besteht ∧
    befugnis30j (.sachverstaendigeBeauftragen true) false .offen .offen = .besteht ∧
    befugnis30j (.sachverstaendigeBeauftragen false) false .offen .offen = .nichtGeregelt ∧
    befugnis30j .generalversammlungEinberufen false .ja .offen = .besteht ∧
    befugnis30j .generalversammlungEinberufen false .nein .offen = .nichtGeregelt ∧
    befugnis30j .generalversammlungEinberufen false .offen .offen = .offen ∧
    befugnis30j .weisungErteilen true .offen .nein = .nichtGeregelt ∧
    befugnis30j .weisungErteilen true .offen .offen = .offen ∧
    befugnis30j .geschaefteFuehren false .offen .offen = .nichtGeregelt ∧
    befugnis30j .geschaefteFuehren true .offen .offen = .ausgeschlossen := by decide

/-- § 30j Abs 1, Spannung: Ein Weisungsrecht regelt der Wortlaut nicht; nach RS0116172 besteht es im Regelfall nicht. -/
theorem weisung30j_wortlaut_und_rechtsprechung :
    befugnis30j .weisungErteilen false .offen .ja = .nichtGeregelt ∧
    befugnis30j .weisungErteilen true .offen .ja = .ausgeschlossen := by decide

/-- § 30j Abs 2: Der Aufsichtsrat jederzeit; ein Mitglied nur an den Aufsichtsrat und nach Ablehnung nur mit Unterstützung; der Vorsitzende auch ohne sie; über anderes als die Angelegenheiten der Gesellschaft sagt der Absatz nichts; mehr Unterstützende als andere Mitglieder sind unmöglich. -/
theorem bericht30j_beispiele :
    berichtsverlangen30j .aufsichtsrat .beziehungZuKonzernunternehmen false true 3 0 = some .besteht ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft true false 3 0 = some .besteht ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft false false 3 0 = some .ausgeschlossen ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 0 = some .ausgeschlossen ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 1 = some .besteht ∧
    berichtsverlangen30j .vorsitzender .angelegenheitDerGesellschaft true true 3 0 = some .besteht ∧
    berichtsverlangen30j .vorsitzender .angelegenheitDerGesellschaft false true 3 0 = some .ausgeschlossen ∧
    berichtsverlangen30j .aufsichtsrat .anderer true false 3 0 = some .nichtGeregelt ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 2 = some .besteht ∧
    berichtsverlangen30j .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 3 = none ∧
    berichtsverlangen30j .aufsichtsrat .angelegenheitDerGesellschaft true false 0 0 = none := by decide

/-- § 30j Abs 2 Satz 2: Lehnen die Geschäftsführer ab und unterstützt kein anderes Mitglied, kann ein einzelnes Mitglied den Bericht über keinen der genannten Gegenstände verlangen, für jede Zahl von Mitgliedern. -/
theorem ohne_unterstuetzung30j (g : Gegenstand30j) (hg : g ≠ .anderer) (a : Bool) (m : Nat) (hm : 0 < m) :
    berichtsverlangen30j .einzelnesMitglied g a true m 0 = some .ausgeschlossen := by
  have h0 : m ≠ 0 := by omega
  cases g with
  | anderer => exact absurd rfl hg
  | angelegenheitDerGesellschaft => cases a <;> simp [berichtsverlangen30j, h0]
  | beziehungZuKonzernunternehmen => cases a <;> simp [berichtsverlangen30j, h0]

/-- Vertragliche Grenzen für die Beispiele: Z 1 und 2 je 100 000 Euro, Z 4 einzeln 10 000 und insgesamt 50 000 Euro, Z 5 einzeln 20 000 und insgesamt 80 000 Euro, Z 6 5 000 Euro (in Cent). -/
def musterGrenzen30j : Grenzen30j :=
  { z1 := some 10000000, z2 := some 10000000, z4einzeln := some 1000000, z4insgesamt := some 5000000,
    z5einzeln := some 2000000, z5insgesamt := some 8000000, z6 := some 500000 }

/-- Ein Vertrag ohne jede Betragsgrenze. -/
def ohneGrenzen30j : Grenzen30j :=
  { z1 := none, z2 := none, z4einzeln := none, z4insgesamt := none, z5einzeln := none, z5insgesamt := none, z6 := none }

/-- Anteile von `p` Promille ohne dauernde Verbindung (Vermutung des § 189a Z 2 UGB ab 20 %). -/
def musterAnteile30j (p : Nat) (dauernd : Wertung) : Anteile :=
  { kapitalPromille := p, dauerndeVerbindung := dauernd, unbeschraenktHaftenderGesellschafter := false }

/-- § 30j Abs 5, je Ziffer ein Beispiel: Z 3, 7 und 8 immer; Z 9 und 10 nach den Wertungen; Liegenschaften und Kredite des gewöhnlichen Geschäftsbetriebs nicht; die Anordnung nach Schlussteil Satz 2 nur für bestimmte Arten. -/
theorem zustimmung30j_beispiele :
    zustimmungspflichtig30j false musterGrenzen30j .zweigniederlassung = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j .geschaeftszweig = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j .grundsaetzeDerGeschaeftspolitik = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.grundsaetzeDerVerguetung .ja) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.grundsaetzeDerVerguetung .nein) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied true true .nein .nein .ja) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied true false .ja .nein .ja) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied true false .nein .nein .ja) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied true false .nein .offen .ja) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied true true .nein .nein .nein) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitMitglied false true .nein .nein .ja) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitUnternehmen .ja) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.vertragMitUnternehmen .offen) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .ja 20000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .nein 20000000) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .offen 20000000) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .offen 100) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditgewaehrung .nein 500001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditgewaehrung .ja 500001) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.beteiligung (musterAnteile30j 250 .offen) 20000000) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.beteiligung (musterAnteile30j 50 .nein) 20000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.beteiligung (musterAnteile30j 50 .offen) 20000000) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.angeordnet true) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.angeordnet false) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j .anderes = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.investition 2000000 1000000) = none ∧
    zustimmungspflichtig30j true musterGrenzen30j (.kreditaufnahme 3000000 2000000) = none := by decide

/-- § 30j Abs 5 Z 1, 2 und 6, Grenzen beidseitig: Bei einer Grenze von 100 000 Euro ist ein Geschäft über genau 100 000 Euro nicht erfasst, eines über 100 000,01 Euro zustimmungspflichtig (Z 1 Unternehmen, Z 2 Liegenschaft); Z 6 bei 5 000 Euro ebenso. Ohne Grenze ist jedes Geschäft der Z 1 erfasst. -/
theorem grenze30j_einfach :
    zustimmungspflichtig30j false musterGrenzen30j (.unternehmenOderBetrieb 10000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.unternehmenOderBetrieb 10000001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .nein 10000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.liegenschaft .nein 10000001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditgewaehrung .nein 500000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditgewaehrung .nein 500001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.beteiligung (musterAnteile30j 250 .offen) 10000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false ohneGrenzen30j (.unternehmenOderBetrieb 1) = some .besteht ∧
    zustimmungspflichtig30j false ohneGrenzen30j (.kreditgewaehrung .nein 1) = some .besteht := by decide

/-- § 30j Abs 5 Z 4 und 5, Grenzen beidseitig und die Lesart des ‚im einzelnen und insgesamt‘: Übersteigt die Investition beide Grenzen (je um einen Cent), ist sie zustimmungspflichtig; genau an beiden Grenzen nicht erfasst; übersteigt sie nur eine, offen. Bei Z 5 ebenso. -/
theorem grenze30j_zwei :
    zustimmungspflichtig30j false musterGrenzen30j (.investition 1000001 5000001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.investition 1000000 5000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.investition 1000001 5000000) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.investition 1000000 5000001) = some .offen ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditaufnahme 2000001 8000001) = some .besteht ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditaufnahme 2000000 8000000) = some .nichtGeregelt ∧
    zustimmungspflichtig30j false musterGrenzen30j (.kreditaufnahme 2000001 2000001) = some .offen := by decide

/-- § 30j Abs 5 Z 4 und 5 ohne Betragsgrenzen, Spannung: Der Wortlaut (‚bestimmte Anschaffungskosten‘, ‚einen bestimmten Betrag‘) läuft ohne Grenze ins Leere (`offen`); nach RS0059893 sind alle diese Geschäfte zustimmungspflichtig. Fehlt nur eine der beiden Grenzen, gilt dasselbe. -/
theorem ohne_grenzen30j_wortlaut_und_rechtsprechung :
    zustimmungspflichtig30j false ohneGrenzen30j (.investition 1 1) = some .offen ∧
    zustimmungspflichtig30j true ohneGrenzen30j (.investition 1 1) = some .besteht ∧
    zustimmungspflichtig30j false ohneGrenzen30j (.kreditaufnahme 1 1) = some .offen ∧
    zustimmungspflichtig30j true ohneGrenzen30j (.kreditaufnahme 1 1) = some .besteht ∧
    zustimmungspflichtig30j true { musterGrenzen30j with z4insgesamt := none } (.investition 1 1) = some .besteht ∧
    zustimmungspflichtig30j false { musterGrenzen30j with z5einzeln := none } (.kreditaufnahme 1 1) = some .offen ∧
    zustimmungspflichtig30j true musterGrenzen30j (.investition 1000000 5000000) = some .nichtGeregelt := by decide

/-- § 30j Abs 5 Z 1, Monotonie: Ist ein Geschäft über Unternehmen oder Betriebe zustimmungspflichtig, dann auch jedes über einen höheren Betrag, für jede Grenze. -/
theorem zustimmung30j_monoton (nr : Bool) (gr : Grenzen30j) (b b' : Nat) (h : b ≤ b')
    (hb : zustimmungspflichtig30j nr gr (.unternehmenOderBetrieb b) = some .besteht) :
    zustimmungspflichtig30j nr gr (.unternehmenOderBetrieb b') = some .besteht := by
  simp only [zustimmungspflichtig30j, ueberGrenze30j] at *
  cases hg : gr.z1 with
  | none => rfl
  | some g =>
    rw [hg] at hb
    by_cases h1 : g < b
    · simp [show g < b' by omega]
    · simp [h1] at hb

/-- § 30j Abs 5 Schlussteil Satz 1 mit RS0059918: Befugnis bei Z 1, 2, 4, 5, 6, Pflicht nur bei Z 4, 5, 6; fehlt die Grenze, ist der Vertrag nach dem Wortlaut nicht berührt (‚nicht geregelt‘), nach der Rechtsprechung ausdrücklich nicht unwirksam. -/
theorem betragsgrenze30j_beispiele :
    betragsgrenzeBefugnis30j .z1 = .besteht ∧ betragsgrenzeBefugnis30j .z2 = .besteht ∧ betragsgrenzeBefugnis30j .z4 = .besteht ∧
    betragsgrenzeBefugnis30j .z5 = .besteht ∧ betragsgrenzeBefugnis30j .z6 = .besteht ∧ betragsgrenzeBefugnis30j .z3 = .nichtGeregelt ∧
    betragsgrenzePflicht30j .z1 = .nichtGeregelt ∧ betragsgrenzePflicht30j .z2 = .nichtGeregelt ∧
    betragsgrenzePflicht30j .z4 = .besteht ∧ betragsgrenzePflicht30j .z5 = .besteht ∧ betragsgrenzePflicht30j .z6 = .besteht ∧
    betragsgrenzePflicht30j .z11 = .nichtGeregelt ∧
    unwirksamOhneGrenze30j false .z4 = .nichtGeregelt ∧ unwirksamOhneGrenze30j true .z4 = .ausgeschlossen ∧
    unwirksamOhneGrenze30j true .z1 = .nichtGeregelt := by decide

/-- § 30j Abs 5 und § 20 Abs 2: Die Zustimmungspflicht wirkt nur nach innen. Die Forderung der Zustimmung des Aufsichtsrats für einzelne Geschäfte ist eine Beschränkung der Vertretungsbefugnis, die gegen Dritte keine Wirkung hat (`Vertretung18.wirkungGegenDritteWortlaut20`), während die Geschäftsführer sie nach § 20 Abs 1 einhalten müssen, wenn sie im Gesellschaftsvertrag steht (`Vertretung18.einhaltungspflichtWortlaut20`). -/
theorem zustimmung30j_nach_aussen :
    zustimmungspflichtig30j false musterGrenzen30j .zweigniederlassung = some .besteht ∧
    Vertretung18.wirkungGegenDritteWortlaut20 .zustimmungEinesOrgans = .ausgeschlossen ∧
    Vertretung18.einhaltungspflichtWortlaut20 .gesellschaftsvertrag .offen = .besteht ∧
    Vertretung18.einhaltungspflichtWortlaut20 .anordnungDesAufsichtsrats .ja = .besteht := by decide

/-- § 30j Abs 5 Z 11 mit § 271c UGB, Bestätigungsvermerk am Montag, 15. 3. 2027, Gesellschaft ohne öffentliches Interesse: Im ersten Jahr (bis 15. 3. 2028) untersagt § 271c die Übernahme; am 16. 3. 2028 ist sie zustimmungspflichtig; am 15. 3. 2029 (Donnerstag) noch, am 16. 3. 2029 nicht mehr erfasst. Vor der Zeichnung und ohne leitende Stellung nicht erfasst. Bei einer Gesellschaft von öffentlichem Interesse untersagt § 271c auch im zweiten Jahr. -/
theorem leitendeStellung30j_grenzen :
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2027 6 1) = .untersagtNach271c ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2028 3 15) = .untersagtNach271c ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2028 3 16) = .zustimmungspflichtig ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2029 3 15) = .zustimmungspflichtig ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2029 3 16) = .nichtErfasst ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2027 3 15) (tag30h 2027 3 14) = .nichtErfasst ∧
    leitendeStellung30j argKalender .abschlusspruefer .nein false false (tag30h 2027 3 15) (tag30h 2028 6 1) = .nichtErfasst ∧
    leitendeStellung30j argKalender .abschlusspruefer .offen false false (tag30h 2027 3 15) (tag30h 2028 6 1) = .offen ∧
    leitendeStellung30j argKalender .abschlusspruefer .offen false false (tag30h 2027 3 15) (tag30h 2027 6 1) = .offen ∧
    leitendeStellung30j argKalender .unterzeichnenderWirtschaftspruefer .ja true false (tag30h 2027 3 15) (tag30h 2028 6 1) = .untersagtNach271c ∧
    leitendeStellung30j argKalender .konzernabschlusspruefer .ja false true (tag30h 2027 3 15) (tag30h 2029 3 15) = .untersagtNach271c := by decide

/-- § 30j Abs 5 Z 11, tätige Person: Ist sie selbst zugelassene Abschlussprüferin, untersagt § 271c Abs 1a ein Jahr ab ihrer unmittelbaren Beteiligung (10. 1. 2027); danach und ohne Zulassung ist die Übernahme innerhalb der zwei Jahre zustimmungspflichtig. -/
theorem taetigePerson30j_beispiele :
    leitendeStellung30j argKalender (.taetigePerson true (tag30h 2027 1 10)) .ja false false (tag30h 2027 3 15) (tag30h 2027 6 1) = .untersagtNach271c ∧
    leitendeStellung30j argKalender (.taetigePerson true (tag30h 2027 1 10)) .ja false false (tag30h 2027 3 15) (tag30h 2028 2 1) = .zustimmungspflichtig ∧
    leitendeStellung30j argKalender (.taetigePerson false (tag30h 2027 1 10)) .ja false false (tag30h 2027 3 15) (tag30h 2027 6 1) = .zustimmungspflichtig := by decide

/-- § 30j Abs 5 Z 11, Feiertag: Zeichnung am 8. 12. 2026. Das Ende der zwei Jahre ist Freitag, 8. 12. 2028 (Mariä Empfängnis); nach Art 5 EuFrÜb rückt es auf Montag, 11. 12. 2028. Am 8. 12. 2028 zustimmungspflichtig, am 9. und 11. offen, am 12. nicht mehr erfasst. Das Verbot des § 271c endet nach einem Jahr am Mittwoch, 8. 12. 2027 (Feiertag), verschoben auf den 9. 12. 2027; am 10. 12. 2027 ist die Übernahme zustimmungspflichtig. -/
theorem leitendeStellung30j_feiertag :
    zweiJahreEnde30j argKalender (tag30h 2026 12 8) = .offen (tagNr 2028 12 8) (tagNr 2028 12 11) ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2028 12 8) = .zustimmungspflichtig ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2028 12 9) = .offen ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2028 12 11) = .offen ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2028 12 12) = .nichtErfasst ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2027 12 9) = .untersagtNach271c ∧
    leitendeStellung30j argKalender .abschlusspruefer .ja false false (tag30h 2026 12 8) (tag30h 2027 12 10) = .zustimmungspflichtig := by decide

/-- § 30j Abs 5 Z 11: Der Tag der Zeichnung gehört zu den zwei Jahren, der Vortag nicht. -/
theorem zeichnungstag30j :
    innerhalbZweierJahre30j kalender2026 (tag30h 2026 3 15) (tag30h 2026 3 15) = .ja ∧
    innerhalbZweierJahre30j kalender2026 (tag30h 2026 3 15) (tag30h 2026 3 14) = .nein := by decide

/-- § 30j Abs 6: Vertretung durch ein anderes Mitglied bei einer einzelnen Sitzung nur mit Vertrag und schriftlich; sonst und für andere Obliegenheiten ausgeschlossen. -/
theorem ausuebung30j_beispiele :
    ausuebungDurchAndere30j .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied true true = .besteht ∧
    ausuebungDurchAndere30j .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied true false = .ausgeschlossen ∧
    ausuebungDurchAndere30j .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied false true = .ausgeschlossen ∧
    ausuebungDurchAndere30j .andereObliegenheit .anderesAufsichtsratsmitglied true true = .ausgeschlossen := by decide

/-- § 30j Abs 6 Satz 3: Der Vorsitz kann für keine Eingabe übertragen werden. -/
theorem vorsitz_nie_uebertragbar30j (wer : Ausuebender30j) (v s : Bool) : ausuebungDurchAndere30j .vorsitz wer v s = .ausgeschlossen := by
  cases wer <;> rfl

/-- § 30j Abs 6 Satz 1: Ein Nichtmitglied kann keine Obliegenheit ausüben, für alle Eingaben. -/
theorem nichtmitglied_nie30j (a : Aufgabe30j) (v s : Bool) : ausuebungDurchAndere30j a .nichtmitglied v s = .ausgeschlossen := by
  cases a <;> rfl

/-- § 30j Abs 6 Satz 2: Die Zahl der vertretenen Mitglieder ist für die Beschlussfähigkeit unerheblich (für alle möglichen Eingaben). -/
theorem vertretene_zaehlen_nicht30j (m a v v' : Nat) (z : Option Nat) (h : a + v ≤ m) (h' : a + v' ≤ m) :
    beschlussfaehigMitVertretung30j m a v z = beschlussfaehigMitVertretung30j m a v' z := by
  simp [beschlussfaehigMitVertretung30j, Nat.not_lt.mpr h, Nat.not_lt.mpr h']

/-- § 30j Abs 6 Satz 2 mit § 30g Abs 5, Grenze: Von fünf Mitgliedern sind drei anwesend und zwei vertreten: beschlussfähig (soweit Abs 5 reicht: ‚nicht geregelt‘). Zwei anwesend und drei vertreten: nicht beschlussfähig, obwohl fünf Stimmen vertreten sind. Mehr Anwesende und Vertretene als Mitglieder: unmöglich. Ein Aufsichtsrat aus zwei Mitgliedern ist auch mit beiden nicht beschlussfähig (anders als ein kleiner Ausschuss nach § 30g Abs 5). -/
theorem beschlussfaehig30j_grenze :
    beschlussfaehigMitVertretung30j 5 3 2 none = some .nichtGeregelt ∧
    beschlussfaehigMitVertretung30j 5 2 3 none = some .ausgeschlossen ∧
    beschlussfaehigMitVertretung30j 5 3 3 none = none ∧
    beschlussfaehigMitVertretung30j 2 2 0 none = some .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Aufsichtsrat30h
