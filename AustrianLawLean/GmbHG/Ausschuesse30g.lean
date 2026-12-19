import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit
import AustrianLawLean.UGB.RechnungslegungBegriffe

/-!
# Vorsitz, Beschlussfassung, Ausschüsse und Prüfungsausschuss des Aufsichtsrats (§ 30g GmbHG)

Das Modul erfasst die innere Ordnung des Aufsichtsrats der GmbH: Vorsitz und Anmeldung (§ 30g Abs 1), Niederschrift (Abs 2), Beschlussfassung ohne Sitzung (Abs 3), Ausschüsse und den Anspruch der Arbeitnehmervertreter (Abs 4), den Prüfungsausschuss mit Anwendungsbereich, Ausnahmen, Zusammensetzung, dreijähriger Abkühlungsfrist, Sitzungen, Abschlussprüfer und Aufgaben (Abs 4a) und die Beschlussfähigkeit (Abs 5). Die Größenmerkmale rechnet es über `UGB.AbschlusspruefungUnabhaengigkeit.fuenffachGross` (§ 221 UGB), die Gruppen nach § 189a Z 1 UGB über `UGB.RechnungslegungBegriffe.OeffentlichesInteresse` und den Verweis auf § 271a Abs 6 UGB über `UGB.AbschlusspruefungUnabhaengigkeit.leistungenErlaubt`. Die nötige Zahl nach Abs 5 (`noetigeZahl30g`) nutzt auch `GmbHG.Aufsichtsrat30a` für § 30d.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 30g (`NOR40275544`).

Zitate:
* **§ 30g GmbHG:**
  * § 30g Abs 1 Satz 1: „Aus der Mitte des Aufsichtsrats sind ein Vorsitzender und mindestens ein Stellvertreter zu bestellen.“
  * § 30g Abs 1 Satz 2: „Die Geschäftsführer haben zum Firmenbuch anzumelden, wer gewählt ist.“
  * § 30g Abs 2: „Über die Verhandlungen und Beschlüsse des Aufsichtsrats ist eine Niederschrift anzufertigen, die der Vorsitzende oder sein Stellvertreter zu unterzeichnen hat.“
  * § 30g Abs 3 Satz 1: „Beschlußfassungen durch schriftliche Stimmabgabe sind nur zulässig, wenn kein Mitglied diesem Verfahren widerspricht.“
  * § 30g Abs 3 Satz 2: „Dasselbe gilt für fernmündliche oder andere vergleichbare Formen der Beschlussfassung des Aufsichtsrats und seiner Ausschüsse.“
  * § 30g Abs 4 Satz 1: „Der Aufsichtsrat kann aus seiner Mitte einen oder mehrere Ausschüsse bestellen, namentlich zu dem Zweck, seine Verhandlungen und Beschlüsse vorzubereiten oder die Ausführung seiner Beschlüsse zu überwachen.“
  * § 30g Abs 4 Satz 2: „Die gemäß § 110 Abs. 4 des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974, in den Aufsichtsrat entsandten Mitglieder des Betriebsrats haben Anspruch darauf, daß in jedem Ausschuß des Aufsichtsrats mindestens ein von ihnen namhaft gemachtes Mitglied Sitz und Stimme hat; dies gilt nicht für Sitzungen und Abstimmungen, die die Beziehungen zwischen der Gesellschaft und den Geschäftsführern betreffen.“
  * § 30g Abs 4a Satz 1: „In Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB sowie in aufsichtsratspflichtigen (§ 29) großen Gesellschaften, bei denen das Fünffache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft (§ 221 Abs. 3 erster Satz in Verbindung mit Abs. 4 bis 6 UGB) überschritten wird (fünffach große Gesellschaften), ist ein Prüfungsausschuss nach folgenden Bestimmungen zu bestellen:“
  * § 30g Abs 4a Z 1 Satz 1: „Dem Prüfungsausschuss muss eine Person angehören, die über den Anforderungen des Unternehmens entsprechende Kenntnisse und praktische Erfahrung im Finanz- und Rechnungswesen und in der Berichterstattung verfügt (Finanzexperte).“
  * § 30g Abs 4a Z 1 Satz 2: „Vorsitzender des Prüfungsausschusses oder Finanzexperte darf nicht sein, wer in den letzten drei Jahren Vorstandsmitglied, leitender Angestellter (§ 80 AktG) oder Abschlussprüfer der Gesellschaft war, den Bestätigungsvermerk oder Zusicherungsvermerk unterfertigt hat oder aus anderen Gründen nicht unabhängig oder unbefangen ist.“
  * § 30g Abs 4a Z 1 Satz 3: „Die Ausschussmitglieder müssen in ihrer Gesamtheit mit dem Sektor, in dem das geprüfte Unternehmen tätig ist, vertraut sein.“
  * § 30g Abs 4a Z 1 Satz 4: „Der Prüfungsausschuss hat zumindest zwei Sitzungen im Geschäftsjahr abzuhalten.“
  * § 30g Abs 4a Z 2 Satz 1: „Der Abschlussprüfer hat spätestens mit dem Bestätigungsvermerk einen zusätzlichen Bericht an den Prüfungsausschuss nach Art. 11 der Verordnung (EU) Nr. 537/2014 über spezifische Anforderungen an die Abschlussprüfung bei Unternehmen von öffentlichem Interesse und zur Aufhebung des Beschlusses 2005/909/EG, ABl. Nr. L 158 vom 27.5.2014, S. 77, in der Fassung der Berichtigung ABl. Nr. L 170 vom 11.6.2014, S. 66 zu erstatten.“
  * § 30g Abs 4a Z 2 Satz 2: „Der Abschlussprüfer ist den Sitzungen des Prüfungsausschusses, die sich mit der Vorbereitung der Feststellung des Jahresabschlusses (Konzernabschlusses) und dessen Prüfung beschäftigen, beizuziehen und hat über die Abschlussprüfung zu berichten.“
  * § 30g Abs 4a Z 2 Satz 3: „Der Prüfer der Nachhaltigkeitsberichterstattung ist den Sitzungen des Prüfungsausschusses, die sich mit der Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung beschäftigen, beizuziehen und hat darüber zu berichten.“
  * § 30g Abs 4a Z 3 Satz 1: „In Gesellschaften, an denen ein Mutterunternehmen unmittelbar oder mittelbar mehr als 75 Prozent der Anteile hält, muss kein Prüfungsausschuss bestellt werden, sofern im Mutterunternehmen ein solcher oder ein gleichwertiges Gremium dessen Aufgaben und sonstige Pflichten auf Konzernebene erfüllt.“
  * § 30g Abs 4a Z 3 Satz 2: „In diesem Fall ist der zusätzliche Bericht (Z 2 erster Satz) dem Prüfungsausschuss oder dem sonstigen Gremium des Mutterunternehmens sowie zugleich dem Aufsichtsrat des Tochterunternehmens zu erstatten.“
  * § 30g Abs 4a Z 3 Satz 3: „Die Bestellung eines Prüfungsausschusses kann bei fünffach großen Gesellschaften auch unterbleiben, wenn der Aufsichtsrat aus nicht mehr als vier Mitgliedern besteht, wie ein Prüfungsausschuss zusammengesetzt ist und dessen Aufgaben und sonstige Pflichten wahrnimmt; der zusätzliche Bericht ist diesfalls dem Aufsichtsrat zu erstatten.“
  * § 30g Abs 4a Z 4 Satz 1: „Zu den Aufgaben des Prüfungsausschusses gehören:“
  * § 30g Abs 4a Z 4 lit a: „die Überwachung des Rechnungslegungsprozesses und gegebenenfalls des Prozesses zur Nachhaltigkeitsberichterstattung, einschließlich des Prozesses zur elektronischen Berichterstattung nach § 243b Abs. 10 (§ 267a Abs. 11) UGB und des Verfahrens zur Ermittlung der Angaben nach § 243b Abs. 2 zweiter Satz (§ 267a Abs. 2 zweiter Satz) UGB sowie die Erteilung von Empfehlungen oder Vorschlägen zur Gewährleistung ihrer Zuverlässigkeit;“
  * § 30g Abs 4a Z 4 lit b: „die Überwachung der Wirksamkeit des internen Kontrollsystems, gegebenenfalls des internen Revisionssystems, und des Risikomanagementsystems der Gesellschaft, auch soweit die Nachhaltigkeitsberichterstattung betroffen ist;“
  * § 30g Abs 4a Z 4 lit c: „die Überwachung der Abschlussprüfung, der Konzernabschlussprüfung und der Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung unter Einbeziehung von Erkenntnissen und Schlussfolgerungen in Berichten, die von der Abschlussprüferaufsichtsbehörde nach § 4 Abs. 2 Z 12 APAG veröffentlicht werden, sowie einer allfälligen Stellungnahme der Belegschaftsvertretung gemäß § 108 Abs. 5 ArbVG;“
  * § 30g Abs 4a Z 4 lit d: „die Prüfung und Überwachung der Unabhängigkeit des Abschlussprüfers (Konzernabschlussprüfers) und des Prüfers der (konsolidierten) Nachhaltigkeitsberichterstattung, insbesondere im Hinblick auf die für die geprüfte Gesellschaft erbrachten zusätzlichen Leistungen; bei Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB gelten in Bezug auf (Konzern-)Abschlussprüfungen Art. 5 der Verordnung (EU) Nr. 537/2014 und § 271a Abs. 6 UGB;“
  * § 30g Abs 4a Z 4 lit e: „die Erstattung des Berichts über das Ergebnis der Abschlussprüfung und der Prüfung der Nachhaltigkeitsberichterstattung an den Aufsichtsrat und die Darlegung, wie die Abschlussprüfung und die Prüfung der Nachhaltigkeitsberichterstattung zur Zuverlässigkeit der Finanzberichterstattung und der Nachhaltigkeitsberichterstattung beigetragen haben, sowie die Rolle des Prüfungsausschusses dabei;“
  * § 30g Abs 4a Z 4 lit f: „die Prüfung des Jahresabschlusses und die Vorbereitung seiner Feststellung, die Prüfung des Vorschlags für die Gewinnverteilung, des Lageberichts sowie die Erstattung des Berichts über die Prüfungsergebnisse an den Aufsichtsrat;“
  * § 30g Abs 4a Z 4 lit g: „gegebenenfalls die Prüfung des Konzernabschlusses und des Konzernlageberichts sowie die Erstattung des Berichts über die Prüfungsergebnisse an den Aufsichtsrat;“
  * § 30g Abs 4a Z 4 lit h Satz 1: „die Durchführung des Verfahrens zur Auswahl des Abschlussprüfers (Konzernabschlussprüfers) und des Prüfers der (konsolidierten) Nachhaltigkeitsberichterstattung unter Bedachtnahme auf die Angemessenheit des Honorars sowie die Empfehlung für seine Bestellung an den Aufsichtsrat.“
  * § 30g Abs 4a Z 4 lit h Satz 2: „Bei Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB gilt in Bezug auf (Konzern-)Abschlussprüfungen Art. 16 der Verordnung (EU) Nr. 537/2014.“
  * § 30g Abs 5 Satz 1: „Der Aufsichtsrat oder sein Ausschuß ist nur dann beschlußfähig, wenn an der Sitzung mindestens drei Mitglieder teilnehmen.“
  * § 30g Abs 5 Satz 2: „Der Gesellschaftsvertrag kann eine höhere Zahl festsetzen.“
  * § 30g Abs 5 Satz 3: „Die Beschlußfähigkeit eines Ausschusses, dem weniger als drei Aufsichtsratsmitglieder angehören, ist bei Anwesenheit seiner sämtlichen Mitglieder gegeben.“
  * § 30g Abs 5 Satz 4: „Die schriftliche, fernmündliche oder eine andere vergleichbare Form der Stimmabgabe einzelner Aufsichtsratsmitglieder ist zulässig, wenn der Gesellschaftsvertrag oder der Aufsichtsrat dies vorsieht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30g (2 Treffer), beide gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 30g, OGH **RS0059886** (`ECLI:AT:OGH0002:1985:RS0059886`, 1Ob514/85; 5Ob554/94; 1995-08-29): »Keine analoge Anwendung der §§ 41 ff GmbHG auf die Anfechtung von Aufsichtsratbeschlüssen.« Einordnung: Betrifft den Rechtsweg gegen Beschlüsse des Aufsichtsrats, den § 30g nicht regelt (Entscheidungen von 1985 und 1995); nicht modelliert (siehe Nicht modelliert).
* § 30g, OGH **RS0049282** (`ECLI:AT:OGH0002:1985:RS0049282`, 1Ob514/85; 9ObA76/94; 5Ob554/94; 1995-08-29): »Zwischen (absolut) nichtigen und bloß anfechtbaren Beschlüssen des Aufsichtsrats einer GmbH ist nicht zu unterscheiden. Beschlüsse des Aufsichtsrates einer GmbH sind entweder wirksam oder unwirksam (nichtig). Nichtigkeit eines solchen Beschlusses ist gegeben, wenn dem Aufsichtsrat die Beschlußfähigkeit fehlt oder wenn Verfahrensvorschriften verletzt werden, bei deren Einhaltung ein anderes Abstimmungsergebnis möglich gewesen wäre. Das gilt vor allem für die Fälle fehlerhafter Einberufung der Sitzung des Aufsichtsrates. Fehlerhafte Einberufung der Sitzung liegt vor, wenn die Sitzung von einem Nichtberechtigten einberufen wurde (hier: entgegen § 30 i Abs 2 nur von einem Aufsichtsratsmitglied) oder der Gegenstand der Beschlußfassung (hier: Wahl der Funktionäre) bei der Einberufung nicht angegeben wurde.« Einordnung: Gibt die Folge der fehlenden Beschlussfähigkeit nach § 30g Abs 5 an, die der Wortlaut nicht nennt (Entscheidungen von 1985 bis 1995); modelliert in `nichtigkeitNachRechtsprechung30g`, Unterschied zum Wortlaut in `nichtigkeit30g_rechtsprechung` (siehe Spannungen). Die Einberufung (§ 30i) ist nicht Teil dieses Moduls; sie steckt in der Wertung zum Verfahrensfehler.

## Spannungen

### Fehlende Beschlussfähigkeit macht den Beschluss nichtig
**Art:** Ergänzung

**Wortlaut:** § 30g Abs 5 Satz 1 GmbHG: „Der Aufsichtsrat oder sein Ausschuß ist nur dann beschlußfähig, wenn an der Sitzung mindestens drei Mitglieder teilnehmen.“ (`NOR40275544`)

**Rechtsprechung:** OGH RS0049282, Entscheidungen von 1985 bis 1995: »Nichtigkeit eines solchen Beschlusses ist gegeben, wenn dem Aufsichtsrat die Beschlußfähigkeit fehlt oder wenn Verfahrensvorschriften verletzt werden, bei deren Einhaltung ein anderes Abstimmungsergebnis möglich gewesen wäre.«

**Modell:** `beschlussfaehig30g` folgt dem Wortlaut (zu wenige Teilnehmende: nicht beschlussfähig, eine Folge für den Beschluss nennt der Satz nicht); `nichtigkeitNachRechtsprechung30g` ordnet nach dem Rechtssatz die Nichtigkeit zu, auch bei einem Verfahrensfehler, bei dessen Einhaltung ein anderes Ergebnis möglich gewesen wäre (Wertung). `nichtigkeit30g_rechtsprechung` zeigt beide Sichten am Fall mit zwei Teilnehmenden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Vorstandsmitglied‘ bei der GmbH (Abs 4a Z 1 Satz 2):** Die GmbH hat Geschäftsführer, keinen Vorstand. Ob der Satz den früheren Geschäftsführer der Gesellschaft meint, ist eine Wertung ohne Voreinstellung (`schliesstAus30g`, `abkuehlung30g_lesarten`).
* **Bezug der drei Jahre auf den Vermerk (Abs 4a Z 1 Satz 2):** Ob ‚in den letzten drei Jahren‘ auch für die Unterfertigung des Bestätigungs- oder Zusicherungsvermerks gilt, sagt der Satzbau nicht eindeutig; eine frühere Unterfertigung schließt `offen` aus.
* **Grenztag der drei Jahre (Abs 4a Z 1 Satz 2):** Ob der Tag genau drei Jahre nach dem Ende der Funktion noch zu den ‚letzten drei Jahren‘ zählt, sagt der Text nicht; `lage30g` gibt `amGrenztag`, das Ergebnis ist `offen` (`abkuehlung30g_grenze`, `abkuehlung30g_schaltjahr`).
* **Bericht ‚spätestens mit dem Bestätigungsvermerk‘ (Abs 4a Z 2 Satz 1):** Ein Bericht am Tag des Vermerks gilt als rechtzeitig (`berichtRechtzeitig30g`); die Reihenfolge innerhalb des Tages rechnet das Modell nicht.
* **Vertragliche Zahl unter drei (Abs 5 Satz 2):** Der Gesellschaftsvertrag kann ‚eine höhere Zahl‘ festsetzen; eine niedrigere wirkt im Modell nicht (`vertragliche_zahl_unter_drei30g`).
* **Aufgaben ‚gehören‘ (Abs 4a Z 4):** Ob die Liste abschließend ist, sagt der Satz nicht; `aufgaben30g` zählt sie auf, ohne Abschließendes zu behaupten.
* **Ausnahme kleiner Aufsichtsrat bei Gesellschaften nach lit a und d (Abs 4a Z 3 Satz 3):** Der Satz nennt nur ‚fünffach große Gesellschaften‘; eine börsennotierte Gesellschaft, die nicht fünffach groß ist, bekommt die Ausnahme im Modell nicht (`ausnahmen30g_grenzen`).
* **Beschlussfassung ohne Sitzung ohne Widerspruch (Abs 3):** ‚nur zulässig, wenn kein Mitglied … widerspricht‘ ist eine notwendige Bedingung; ohne Widerspruch folgt daraus allein nicht die Zulässigkeit (‚nicht geregelt‘, `verfahren30g_beispiele`).

## Befunde

Das Modul `Ausschuesse30g` bildet § 30g in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Vorsitz, Anmeldung, Niederschrift (`vorsitz30g_beispiele`, `vorsitz30g_grenze`, `vorsitz30g_unmoeglich`):** Ohne Vorsitzenden aus der Mitte oder ohne Stellvertreter fehlt etwas; null Stellvertreter sind ein Mangel, einer nicht; anzumelden sind die Gewählten; die Niederschrift unterzeichnet der Vorsitzende.
* **Beschluss ohne Sitzung (`verfahren30g_beispiele`, `ein_widerspruch_genuegt30g`):** Schon ein Widerspruch schließt schriftliche, fernmündliche und vergleichbare Beschlussfassung aus, für jede Größe des Gremiums.
* **Ausschüsse (`ausschuss30g_beispiele`):** Bestellung nur aus der Mitte; der Anspruch der Arbeitnehmervertreter besteht außer in Sitzungen über die Beziehungen zu den Geschäftsführern.
* **Anwendungsbereich des Prüfungsausschusses (`fuenffach30g_grenze`, `fuenffach30g_zwei_stichtage`, `fuenffach30g_bisher_unerheblich`, `litAD30g_beispiele`, `ausserhalb30g_nicht_geregelt`):** Bilanzsumme 125 000 000 Euro löst die Pflicht nicht aus, 125 000 001 Euro schon (Umsatz 250 000 000 und 250 000 001 Euro ebenso); nach § 221 Abs 4 Satz 1 UGB ändern erst zwei Stichtage die Einordnung; börsennotierte Gesellschaften brauchen den Ausschuss unabhängig von der Größe; außerhalb des Anwendungsbereichs regelt Abs 4a nichts.
* **Ausnahmen (`ausnahmen30g_grenzen`, `anteile30g_unmoeglich`):** Genau 75 Prozent der Mutter genügen nicht, mehr schon (mit erfüllendem Gremium der Mutter); ein Aufsichtsrat mit vier Mitgliedern kann die Aufgaben übernehmen, einer mit fünf nicht.
* **Abkühlungsfrist (`abkuehlung30g_grenze`, `abkuehlung30g_schaltjahr`, `abkuehlung30g_lesarten`, `abkuehlung30g_schliesst_aus`):** Abschlussprüfer bis 30. Juni 2023: am 29. Juni 2026 ausgeschlossen, am 30. Juni 2026 offen, ab 1. Juli 2026 kein Hindernis; Ende am 29. Februar 2024: Grenztag 28. Februar 2027. Eine feststehende Funktion in den drei Jahren schließt immer aus.
* **Zusammensetzung, Sitzungen, Bericht, Aufgaben (`zusammensetzung30g_beispiele`, `bericht30g_beispiele`, `aufgaben30g_beispiele`, `lit_d_genehmigung30g`):** Zwei Sitzungen genügen, eine nicht; der Bericht am Tag des Vermerks ist rechtzeitig, einen Tag später nicht; der Verweis auf § 271a Abs 6 UGB ist über `UGB.AbschlusspruefungUnabhaengigkeit.leistungenErlaubt` gerechnet.
* **Beschlussfähigkeit (`beschlussfaehig30g_grenzen`, `vertragliche_zahl_unter_drei30g`, `unter_drei_nie_beschlussfaehig30g`, `nichtigkeit30g_rechtsprechung`):** Zwei Teilnehmende sind zu wenig, drei genügen der notwendigen Bedingung; ein Ausschuss mit zwei Mitgliedern ist bei Anwesenheit beider beschlussfähig; im Aufsichtsrat sind weniger als drei Teilnehmende nie beschlussfähig.
* **Vergleich mit älteren Modulen:** Kein Modul des Projekts bildet § 30g ab (Suche nach `30g` in `AustrianLawLean`); es gibt keinen Abgleich.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur … wenn‘ ist notwendige Bedingung (`notwendigeBedingung`).
* Die drei Jahre der Abkühlungsfrist rechnen ab dem Ende der Funktion mit `Datum.plusJahre` (29. Februar wird zum 28. Februar); Stichtag ist der Tag der Bestellung zum Vorsitzenden oder Finanzexperten; bloßer Zeitablauf, keine Verschiebung auf einen Werktag.
* ‚fünffach groß‘ rechnet `UGB.AbschlusspruefungUnabhaengigkeit.fuenffachGross` (große Gesellschaft nach § 221 UGB und Bilanzsumme über 125 Millionen Euro oder Umsatzerlöse über 250 Millionen Euro). Die Zwei-Stichtage-Regel des § 221 Abs 4 Satz 1 UGB gilt für das Fünffache als Ganzes (Annahme zum Verweis auf ‚Abs. 4 bis 6‘).
* ‚mehr als 75 Prozent der Anteile‘ wird über Anteile gerechnet (`3 · gesamt < 4 · gehalten`), unmittelbar und mittelbar zusammen als eine Eingabe.
* Ob ein Merkmal vorliegt (Finanzexperte, Sektorkenntnis, Unabhängigkeit aus anderen Gründen, gleichwertiges Gremium der Mutter, Zusammensetzung und Aufgaben des kleinen Aufsichtsrats, Verfahrensfehler), ist je Merkmal eine Wertung ohne Voreinstellung.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `tag30g`, `merkmale30g`, `keinOeffentlichesInteresse30g` und die Musterfälle, Verzeichnis `~/scratch/mut/gmbhg/Ausschuesse30g`). Erster Lauf: 196 Mutanten, 171 gültig, 161 getötet, 10 überlebt, 25 ungültig. Drei Überlebende waren nicht gleichwertig und sind mit Sätzen gebunden: In `lage30g` stand zweimal `≤` statt `<` beim Beginn der Funktion (`abkuehlung30g_beginn_am_stichtag`: eine am Stichtag beginnende Funktion liegt in den drei Jahren); in `aufgaben30g` war die Prüfung der Nachhaltigkeitsberichterstattung durch eine andere Aufgabe ersetzt (`aufgaben30g_alle`). Zweiter Lauf: 196 Mutanten, 171 gültig, 164 getötet, 7 überlebt, 25 ungültig (Fehler in einer Definition).

* **Überlebende (7), alle gleichwertig:** In `ausnahmeKleinerAufsichtsrat30g`, `pruefungsausschussPflicht30g` (zweimal), `schliesstAus30g` und `nichtigkeitNachRechtsprechung30g` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht; beide sind kommutativ (`Grundlagen.Wertung`). In `zusammensetzung30g` sind die Argumente von `kombiniere` vertauscht; auf den Werten von `notwendigeBedingung` (nie `besteht`) ist `kombiniere` kommutativ. In `fuenffachGrosseGesellschaft30g` sind Vorjahr und laufendes Jahr vertauscht; `fuenffachGrossWirksam30g` ist in diesen beiden Argumenten symmetrisch (beide über, beide unter, sonst bisher).
* **Sätze ohne brechenden Mutanten:** keine (0 von 27).
* **Definition ohne Killer:** `zusammensetzung30g` (einziger gültiger Werkzeug-Mutant ist die gleichwertige Vertauschung); zwei Handmutanten (erste `notwendigeBedingung` durch `ausschlussWenn` ersetzt; nur die erste Bedingung), beide von `zusammensetzung30g_beispiele` getötet.

## Nicht modelliert

Nicht abgebildet sind: die Entsendung nach § 110 Abs 4 ArbVG (Eingabe in `anspruchArbeitnehmervertreter30g`; das ArbVG-Modul des Projekts hat § 110 nicht); der leitende Angestellte nach § 80 AktG (Eingabe in `FunktionArt30g`; § 80 AktG ist nicht modelliert); der Inhalt von Art 5, 11 und 16 der Verordnung (EU) Nr. 537/2014 (das Modul nennt nur, welche Regel gilt: `massstabUnabhaengigkeit30g`, `auswahlverfahren30g`); die Berichte nach § 4 Abs 2 Z 12 APAG, die Stellungnahme nach § 108 Abs 5 ArbVG und die Verfahren nach §§ 243b und 267a UGB in lit a und c (Inhalt der Aufgaben, nicht ihr Bestand); die Aufsichtsratspflicht nach § 29 (Eingabe in `Gesellschaft30g`); Neugründung und Umgründung nach § 221 Abs 4 Satz 2 UGB; der Rechtsweg gegen Aufsichtsratsbeschlüsse (RS0059886); die Einberufung nach § 30i (RS0049282, Teil der Wertung zum Verfahrensfehler).

Alle 32 Stellen des § 30g sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30g GmbHG, OGH RS0049282 | `ein_widerspruch_genuegt30g`, `fuenffach30g_grenze`, `fuenffach30g_zwei_stichtage`, `ausnahmen30g_grenzen`, `abkuehlung30g_grenze`, `abkuehlung30g_schliesst_aus`, `lit_d_genehmigung30g`, `beschlussfaehig30g_grenzen`, `unter_drei_nie_beschlussfaehig30g`, `nichtigkeit30g_rechtsprechung`

namespace AustrianLawLean.GmbHG.Ausschuesse30g

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.UGB.Rechnungslegung (Merkmale)
open AustrianLawLean.UGB.RechnungslegungBegriffe (OeffentlichesInteresse)
open AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit (fuenffachGross leistungenErlaubt)

/-! ## Vorsitz, Anmeldung und Niederschrift (§ 30g Abs 1 und 2) -/

/-- Wer zum Vorsitzenden bestellt ist. -/
inductive Vorsitzender30g where
  /-- Kein Vorsitzender bestellt. -/
  | keiner
  /-- Ein Mitglied des Aufsichtsrats (‚aus der Mitte‘). -/
  | ausDerMitte
  /-- Eine Person, die dem Aufsichtsrat nicht angehört. -/
  | nichtAusDerMitte
  deriving DecidableEq, Repr

/-- Der Vorsitz nach der Bestellung (Tatsachen ohne Voreinstellung): der Vorsitzende, die Zahl der bestellten Stellvertreter und wie viele davon dem Aufsichtsrat angehören. -/
structure Vorsitz30g where
  vorsitzender : Vorsitzender30g
  stellvertreter : Nat
  stellvertreterAusDerMitte : Nat
  deriving DecidableEq, Repr

/-- Was am Vorsitz nach § 30g Abs 1 Satz 1 fehlt. -/
inductive MangelVorsitz30g where
  | keinVorsitzender
  | vorsitzenderNichtAusDerMitte
  | keinStellvertreter
  | stellvertreterNichtAusDerMitte
  deriving DecidableEq, Repr

/-- **§ 30g Abs 1 Satz 1:** Aus der Mitte des Aufsichtsrats sind ein Vorsitzender und mindestens ein Stellvertreter zu bestellen. Die Mängel in der Reihenfolge des Satzes: kein Vorsitzender, ein Vorsitzender, der dem Aufsichtsrat nicht angehört, kein Stellvertreter (‚mindestens ein‘), ein Stellvertreter, der dem Aufsichtsrat nicht angehört (‚aus der Mitte‘ gilt für beide). Mehr Stellvertreter aus der Mitte als Stellvertreter überhaupt ist eine unmögliche Eingabe: `none`. Der Satz nennt keine Folge eines Mangels; die Liste sagt nur, was die Pflicht verlangt.
    * @key p30g/abs1/satz1 -/
def maengelVorsitz30g (v : Vorsitz30g) : Option (List MangelVorsitz30g) :=
  if v.stellvertreter < v.stellvertreterAusDerMitte then none
  else
    let vors : List MangelVorsitz30g :=
      match v.vorsitzender with
      | .keiner => [.keinVorsitzender]
      | .nichtAusDerMitte => [.vorsitzenderNichtAusDerMitte]
      | .ausDerMitte => []
    let stv : List MangelVorsitz30g :=
      if v.stellvertreter = 0 then [.keinStellvertreter]
      else if v.stellvertreterAusDerMitte < v.stellvertreter then [.stellvertreterNichtAusDerMitte]
      else []
    some (vors ++ stv)

/-- Eine Funktion, deren Inhaber zum Firmenbuch anzumelden ist (§ 30g Abs 1 Satz 2). -/
inductive Gewaehlter30g where
  | vorsitzender
  | stellvertreter
  deriving DecidableEq, Repr

/-- **§ 30g Abs 1 Satz 2:** Die Geschäftsführer haben zum Firmenbuch anzumelden, wer gewählt ist: der Vorsitzende, wenn einer bestellt ist, und jeder Stellvertreter. Eine Ordnungsvorschrift: Der Satz knüpft an die Anmeldung keine Folge für die Wirksamkeit der Wahl.
    * @key p30g/abs1/satz2 -/
def zuAnmelden30g (v : Vorsitz30g) : List Gewaehlter30g :=
  (if v.vorsitzender = .keiner then [] else [.vorsitzender]) ++ List.replicate v.stellvertreter .stellvertreter

/-- Wer die Niederschrift unterzeichnet hat. -/
inductive Unterzeichner30g where
  | vorsitzender
  | stellvertreter
  | anderesMitglied
  | niemand
  deriving DecidableEq, Repr

/-- Was an der Niederschrift fehlt. -/
inductive MangelNiederschrift30g where
  | keineNiederschrift
  | nichtVomVorsitzOderStellvertreterUnterzeichnet
  deriving DecidableEq, Repr

/-- **§ 30g Abs 2:** Über die Verhandlungen und Beschlüsse ist eine Niederschrift anzufertigen, die der Vorsitzende oder sein Stellvertreter zu unterzeichnen hat. Die Mängel: keine Niederschrift; eine Niederschrift, die weder der Vorsitzende noch ein Stellvertreter unterzeichnet hat. Eine Ordnungsvorschrift ohne genannte Folge: Die Wirksamkeit eines Beschlusses hängt im Modell nicht davon ab (`nichtigkeitNachRechtsprechung30g` liest die Niederschrift nicht).
    * @key p30g/abs2 -/
def maengelNiederschrift30g (angefertigt : Bool) (u : Unterzeichner30g) : List MangelNiederschrift30g :=
  if !angefertigt then [.keineNiederschrift]
  else match u with
    | .vorsitzender | .stellvertreter => []
    | .anderesMitglied | .niemand => [.nichtVomVorsitzOderStellvertreterUnterzeichnet]

/-! ## Beschlussfassung ohne Sitzung und Stimmabgabe einzelner Mitglieder (§ 30g Abs 3, Abs 5 Satz 4) -/

/-- Wie der Aufsichtsrat (oder ein Ausschuss) beschließt. -/
inductive Beschlussform30g where
  /-- In einer Sitzung. -/
  | inSitzung
  /-- Durch schriftliche Stimmabgabe (Abs 3 Satz 1). -/
  | schriftlich
  /-- Fernmündlich (Abs 3 Satz 2). -/
  | fernmuendlich
  /-- In einer anderen vergleichbaren Form (Abs 3 Satz 2). -/
  | vergleichbar
  deriving DecidableEq, Repr

/-- **§ 30g Abs 3 Satz 1 und 2:** Beschlussfassungen durch schriftliche Stimmabgabe sind ‚nur zulässig, wenn kein Mitglied diesem Verfahren widerspricht‘; dasselbe gilt für fernmündliche oder vergleichbare Formen, beim Aufsichtsrat und seinen Ausschüssen. ‚nur … wenn‘ ist eine notwendige Bedingung: Widerspricht ein Mitglied, ist das Verfahren `ausgeschlossen`; widerspricht keines, folgt daraus allein nichts weiter (‚nicht geregelt‘). Eine Beschlussfassung in einer Sitzung regelt Abs 3 nicht. Mehr Widersprechende als Mitglieder ist eine unmögliche Eingabe: `none`.
    * @key p30g/abs3/satz1
    * @key p30g/abs3/satz2 -/
def verfahrenOhneSitzung30g (form : Beschlussform30g) (mitglieder widersprechende : Nat) : Option Ausgang :=
  if mitglieder < widersprechende then none
  else match form with
    | .inSitzung => some .nichtGeregelt
    | .schriftlich | .fernmuendlich | .vergleichbar => some (notwendigeBedingung (Wertung.ofBool (widersprechende = 0)))

/-- Wie ein einzelnes Mitglied seine Stimme abgibt. -/
inductive Stimmabgabe30g where
  | anwesend
  | schriftlich
  | fernmuendlich
  | vergleichbar
  deriving DecidableEq, Repr

/-- **§ 30g Abs 5 Satz 4:** Die schriftliche, fernmündliche oder eine andere vergleichbare Form der Stimmabgabe einzelner Aufsichtsratsmitglieder ist zulässig, ‚wenn der Gesellschaftsvertrag oder der Aufsichtsrat dies vorsieht‘: hinreichende Bedingung (`besteht`); sieht keiner es vor, schweigt der Satz (‚nicht geregelt‘). Die Stimmabgabe des Anwesenden regelt der Satz nicht.
    * @key p30g/abs5/satz4 -/
def stimmabgabeEinzelner30g (form : Stimmabgabe30g) (imVertragVorgesehen vomAufsichtsratVorgesehen : Bool) : Ausgang :=
  match form with
  | .anwesend => .nichtGeregelt
  | .schriftlich | .fernmuendlich | .vergleichbar =>
    if imVertragVorgesehen || vomAufsichtsratVorgesehen then .besteht else .nichtGeregelt

/-! ## Ausschüsse (§ 30g Abs 4) -/

/-- **§ 30g Abs 4 Satz 1:** Der Aufsichtsrat ‚kann aus seiner Mitte‘ einen oder mehrere Ausschüsse bestellen (Befugnis). Gehören alle Mitglieder des Ausschusses dem Aufsichtsrat an, `besteht` die Befugnis; sonst deckt der Satz die Bestellung nicht (‚nicht geregelt‘). Die Zwecke (‚namentlich‘: Verhandlungen und Beschlüsse vorbereiten, Ausführung überwachen) sind Beispiele, keine Voraussetzung; sie sind deshalb keine Eingabe. Ein Ausschuss ohne Mitglieder oder mit mehr Mitgliedern aus der Mitte als Mitgliedern ist eine unmögliche Eingabe: `none`.
    * @key p30g/abs4/satz1 -/
def ausschussBestellbar30g (mitglieder mitgliederAusDerMitte : Nat) : Option Ausgang :=
  if mitglieder = 0 || mitglieder < mitgliederAusDerMitte then none
  else if mitgliederAusDerMitte = mitglieder then some .besteht else some .nichtGeregelt

/-- **§ 30g Abs 4 Satz 2:** Die nach § 110 Abs 4 ArbVG in den Aufsichtsrat entsandten Mitglieder des Betriebsrats haben Anspruch darauf, dass in jedem Ausschuss mindestens ein von ihnen namhaft gemachtes Mitglied Sitz und Stimme hat; ‚dies gilt nicht‘ für Sitzungen und Abstimmungen über die Beziehungen zwischen der Gesellschaft und den Geschäftsführern. Ohne entsandte Mitglieder regelt der Satz nichts (‚nicht geregelt‘); in den ausgenommenen Sitzungen ist der Anspruch `ausgeschlossen`; sonst `besteht` er. Ob Mitglieder nach § 110 Abs 4 ArbVG entsandt sind, ist eine Eingabe (das ArbVG ist dazu nicht modelliert).
    * @key p30g/abs4/satz2 -/
def anspruchArbeitnehmervertreter30g (entsandt betrifftBeziehungZuGeschaeftsfuehrern : Bool) : Ausgang :=
  if !entsandt then .nichtGeregelt
  else if betrifftBeziehungZuGeschaeftsfuehrern then .ausgeschlossen
  else .besteht

/-- **§ 30g Abs 4 Satz 2 (Erfüllung):** Der Anspruch ist verletzt, wenn er besteht und im Ausschuss kein von den Arbeitnehmervertretern namhaft gemachtes Mitglied Sitz und Stimme hat (‚mindestens ein‘).
    * @key p30g/abs4/satz2 -/
def anspruchVerletzt30g (entsandt betrifftBeziehungZuGeschaeftsfuehrern : Bool) (namhaftGemachteMitSitzUndStimme : Nat) : Bool :=
  anspruchArbeitnehmervertreter30g entsandt betrifftBeziehungZuGeschaeftsfuehrern = .besteht && namhaftGemachteMitSitzUndStimme < 1

/-! ## Prüfungsausschuss: Pflicht und Ausnahmen (§ 30g Abs 4a Satz 1, Z 3) -/

/-- **§ 30g Abs 4a Satz 1, erste Gruppe:** ‚Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d UGB‘: Wertpapiere zum Handel an einem geregelten Markt zugelassen (lit a) oder in einem Bundesgesetz unter Verweis auf § 189a Z 1 als solches bezeichnet (lit d); Kreditinstitute und Versicherungen (lit b und c) gehören nicht dazu. Gerechnet über die Felder von `UGB.RechnungslegungBegriffe.OeffentlichesInteresse`.
    * @key p30g/abs4a/satz1 -/
def litAoderD30g (u : OeffentlichesInteresse) : Bool :=
  u.geregelterMarkt || u.gesetzlichBezeichnet

/-- **§ 30g Abs 4a Satz 1 iVm § 221 Abs 4 Satz 1 UGB:** ‚fünffach groß‘ an einem Abschlussstichtag rechnet `UGB.AbschlusspruefungUnabhaengigkeit.fuenffachGross` (große Gesellschaft nach § 221 UGB und Bilanzsumme über 125 Millionen Euro oder Umsatzerlöse über 250 Millionen Euro, das Fünffache von 25 und 50 Millionen Euro). Der Verweis auf ‚Abs. 4 bis 6‘ bringt die Regel des § 221 Abs 4 Satz 1 UGB: Die Einordnung wechselt erst, wenn das Merkmal an zwei aufeinanderfolgenden Abschlussstichtagen vorliegt bzw. nicht mehr vorliegt; sonst bleibt die bisherige (`bisher`). Neugründung und Umgründung (§ 221 Abs 4 Satz 2 UGB) sind nicht modelliert.
    * @key p30g/abs4a/satz1 -/
def fuenffachGrossWirksam30g (bisher : Bool) (vorjahr laufend : Merkmale) : Bool :=
  let a := fuenffachGross vorjahr
  let b := fuenffachGross laufend
  if a && b then true else if !a && !b then false else bisher

/-- Die Tatsachen zur Pflicht des § 30g Abs 4a (keine Voreinstellungen in dieser Struktur; die Felder von `Merkmale` mit Voreinstellung stammen aus dem UGB-Modul und werden in den Beispielen ausdrücklich gesetzt).
    * `aufsichtsratspflichtig`: nach § 29 (Eingabe; § 29 ist nicht Teil dieses Moduls);
    * `bisherFuenffachGross`, `merkmaleVorjahr`, `merkmaleLaufend`: für § 221 Abs 4 Satz 1 UGB. -/
structure Gesellschaft30g where
  oeffentlichesInteresse : OeffentlichesInteresse
  aufsichtsratspflichtig : Bool
  bisherFuenffachGross : Bool
  merkmaleVorjahr : Merkmale
  merkmaleLaufend : Merkmale
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Satz 1, zweite Gruppe:** ‚aufsichtsratspflichtige (§ 29) große Gesellschaften, bei denen das Fünffache eines der in Euro ausgedrückten Größenmerkmale … überschritten wird (fünffach große Gesellschaften)‘.
    * @key p30g/abs4a/satz1 -/
def fuenffachGrosseGesellschaft30g (g : Gesellschaft30g) : Bool :=
  g.aufsichtsratspflichtig && fuenffachGrossWirksam30g g.bisherFuenffachGross g.merkmaleVorjahr g.merkmaleLaufend

/-- **§ 30g Abs 4a Satz 1:** Fällt die Gesellschaft unter Abs 4a (erste oder zweite Gruppe)?
    * @key p30g/abs4a/satz1 -/
def imAnwendungsbereich30g (g : Gesellschaft30g) : Bool :=
  litAoderD30g g.oeffentlichesInteresse || fuenffachGrosseGesellschaft30g g

/-- **§ 30g Abs 4a Z 3 Satz 1 (Schwelle):** Hält das Mutterunternehmen unmittelbar oder mittelbar ‚mehr als 75 Prozent der Anteile‘? Gerechnet über Kreuzmultiplikation (`3 · gesamt < 4 · gehalten`); genau 75 Prozent genügen nicht. Ohne Mutterunternehmen ist `gehalten` null. Kein Anteil insgesamt oder mehr gehaltene als vorhandene Anteile ist eine unmögliche Eingabe: `none`.
    * @key p30g/abs4a/z3/satz1 -/
def mehrAlsDreiViertel30g (gehalten gesamt : Nat) : Option Bool :=
  if gesamt = 0 || gesamt < gehalten then none else some (decide (3 * gesamt < 4 * gehalten))

/-- Die Tatsachen und Wertungen zu den Ausnahmen des § 30g Abs 4a Z 3 (ohne Voreinstellung).
    * `mutterGremiumErfuellt`: Im Mutterunternehmen erfüllt ein Prüfungsausschuss oder ein gleichwertiges Gremium die Aufgaben und sonstigen Pflichten auf Konzernebene (Z 3 Satz 1; Wertung);
    * `zusammengesetztWiePruefungsausschuss`, `nimmtAufgabenWahr`: der Aufsichtsrat (Z 3 Satz 3; je eine Wertung). -/
structure Ausnahmen30g where
  anteileDerMutter : Nat
  anteileGesamt : Nat
  mutterGremiumErfuellt : Wertung
  aufsichtsratsmitglieder : Nat
  zusammengesetztWiePruefungsausschuss : Wertung
  nimmtAufgabenWahr : Wertung
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 3 Satz 3 (Ausnahme kleiner Aufsichtsrat):** Bei fünffach großen Gesellschaften kann die Bestellung unterbleiben, wenn der Aufsichtsrat aus nicht mehr als vier Mitgliedern besteht, wie ein Prüfungsausschuss zusammengesetzt ist und dessen Aufgaben und Pflichten wahrnimmt (drei Merkmale, alle notwendig).
    * @key p30g/abs4a/z3/satz3 -/
def ausnahmeKleinerAufsichtsrat30g (fuenffachGrosseGesellschaft : Bool) (a : Ausnahmen30g) : Wertung :=
  Wertung.und (Wertung.ofBool (fuenffachGrosseGesellschaft && decide (a.aufsichtsratsmitglieder ≤ 4)))
    (Wertung.und a.zusammengesetztWiePruefungsausschuss a.nimmtAufgabenWahr)

/-- **§ 30g Abs 4a Satz 1 und Z 3 Satz 1 und 3:** Besteht die Pflicht, einen Prüfungsausschuss zu bestellen? Außerhalb des Anwendungsbereichs regelt Abs 4a nichts (‚nicht geregelt‘; ein freiwilliger Ausschuss bleibt nach Abs 4 möglich). Im Anwendungsbereich `besteht` die Pflicht, außer eine Ausnahme greift: Z 3 Satz 1 (Mutterunternehmen hält mehr als 75 Prozent, und ein Gremium der Mutter erfüllt die Aufgaben) oder Z 3 Satz 3 (`ausnahmeKleinerAufsichtsrat30g`); dann ist die Pflicht `ausgeschlossen` (‚muss kein … bestellt werden‘, ‚kann … unterbleiben‘); `offen` bei offener Wertung. Unmögliche Anteile: `none`.
    * @key p30g/abs4a/satz1
    * @key p30g/abs4a/z3/satz1
    * @key p30g/abs4a/z3/satz3 -/
def pruefungsausschussPflicht30g (g : Gesellschaft30g) (a : Ausnahmen30g) : Option Ausgang :=
  match mehrAlsDreiViertel30g a.anteileDerMutter a.anteileGesamt with
  | none => none
  | some mehr =>
    if !imAnwendungsbereich30g g then some .nichtGeregelt
    else
      let z3s1 := Wertung.und (Wertung.ofBool mehr) a.mutterGremiumErfuellt
      let z3s3 := ausnahmeKleinerAufsichtsrat30g (fuenffachGrosseGesellschaft30g g) a
      match Wertung.oder z3s1 z3s3 with
      | .ja => some .ausgeschlossen
      | .nein => some .besteht
      | .offen => some .offen

/-! ## Prüfungsausschuss: Zusammensetzung, Sitzungen, Abkühlungsfrist (§ 30g Abs 4a Z 1) -/

/-- **§ 30g Abs 4a Z 1 Satz 1 und 3:** Dem Prüfungsausschuss ‚muss‘ ein Finanzexperte angehören (Satz 1), und die Mitglieder ‚müssen‘ in ihrer Gesamtheit mit dem Sektor vertraut sein (Satz 3): zwei notwendige Bedingungen (je eine Wertung). Fehlt eine feststehend, ist die Zusammensetzung `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts weiter (‚nicht geregelt‘; Satz 2 prüft `vorsitzOderFinanzexperte30g`).
    * @key p30g/abs4a/z1/satz1
    * @key p30g/abs4a/z1/satz3 -/
def zusammensetzung30g (finanzexperteGehoertAn mitSektorVertraut : Wertung) : Ausgang :=
  kombiniere (notwendigeBedingung finanzexperteGehoertAn) (notwendigeBedingung mitSektorVertraut)

/-- Eine Funktion, die nach § 30g Abs 4a Z 1 Satz 2 vom Vorsitz des Prüfungsausschusses und von der Rolle des Finanzexperten ausschließt. -/
inductive FunktionArt30g where
  | vorstandsmitglied
  /-- Geschäftsführer der Gesellschaft (der Satz sagt ‚Vorstandsmitglied‘; ob das den Geschäftsführer einer GmbH meint, ist eine Lesart). -/
  | geschaeftsfuehrer
  /-- Leitender Angestellter (§ 80 AktG; die Einordnung ist Eingabe). -/
  | leitenderAngestellter
  | abschlusspruefer
  /-- Hat den Bestätigungsvermerk oder Zusicherungsvermerk unterfertigt (Beginn und Ende: der Tag der Unterfertigung). -/
  | vermerkUnterfertigt
  deriving DecidableEq, Repr

/-- Wie lange die Funktion gedauert hat. -/
inductive Ende30g where
  | dauertAn
  | endeteAm (d : Datum)
  deriving DecidableEq, Repr

/-- Eine Funktion mit Beginn und Ende (Tatsachen ohne Voreinstellung). -/
structure Funktion30g where
  art : FunktionArt30g
  beginn : Datum
  ende : Ende30g
  deriving DecidableEq, Repr

/-- Wo eine Funktion im Verhältnis zu den drei Jahren vor dem Stichtag liegt. -/
inductive Lage30g where
  /-- Die Funktion beginnt erst nach dem Stichtag. -/
  | nachDemStichtag
  /-- Sie liegt (zumindest teilweise) in den letzten drei Jahren. -/
  | innerhalb
  /-- Sie endete genau drei Jahre vor dem Stichtag (Grenztag). -/
  | amGrenztag
  /-- Sie endete früher. -/
  | frueher
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 1 Satz 2 (‚in den letzten drei Jahren‘):** Lage der Funktion zum Stichtag (dem Tag der Bestellung zum Vorsitzenden oder Finanzexperten). Eine andauernde Funktion, die schon begonnen hat, liegt `innerhalb`. Endete sie am Tag `e`: `innerhalb`, solange der Stichtag vor dem Tag drei Jahre nach `e` liegt (`Datum.plusJahre`, Klemmregel am 29. Februar; Annahme); an diesem Tag selbst `amGrenztag` (der Text sagt nicht, ob dieser Tag noch zu den letzten drei Jahren zählt); danach `frueher`. Ein Ende vor dem Beginn ist eine unmögliche Eingabe: `none`.
    * @key p30g/abs4a/z1/satz2 -/
def lage30g (f : Funktion30g) (stichtag : Datum) : Option Lage30g :=
  match f.ende with
  | .dauertAn => some (if stichtag.toTag < f.beginn.toTag then .nachDemStichtag else .innerhalb)
  | .endeteAm e =>
    if e.toTag < f.beginn.toTag then none
    else if stichtag.toTag < f.beginn.toTag then some .nachDemStichtag
    else
      let grenze := (Datum.plusJahre e 3).toTag
      if stichtag.toTag < grenze then some .innerhalb
      else if stichtag.toTag = grenze then some .amGrenztag
      else some .frueher

/-- **§ 30g Abs 4a Z 1 Satz 2 (eine Funktion):** Schließt diese Funktion aus? Nach der Lage: `innerhalb` `ja`, `amGrenztag` `offen`, `nachDemStichtag` und `frueher` `nein`; zwei Lesarten sind Eingaben bzw. offen:
    * Geschäftsführer: `ja` nur, soweit ‚Vorstandsmitglied‘ den Geschäftsführer der GmbH erfasst (`geschaeftsfuehrerIstVorstand`, Wertung ohne Voreinstellung);
    * Unterfertigung des Vermerks: Ob ‚in den letzten drei Jahren‘ auch für ‚den Bestätigungsvermerk … unterfertigt hat‘ gilt, sagt der Satzbau nicht eindeutig; liegt die Unterfertigung früher, ist der Ausschluss `offen` (ohne Frist: `ja`; mit Frist: `nein`).
    * @key p30g/abs4a/z1/satz2 -/
def schliesstAus30g (geschaeftsfuehrerIstVorstand : Wertung) (f : Funktion30g) (stichtag : Datum) : Option Wertung :=
  (lage30g f stichtag).map fun l =>
    let w : Wertung := match l with
      | .innerhalb => .ja
      | .amGrenztag => .offen
      | .nachDemStichtag | .frueher => .nein
    match f.art with
    | .vorstandsmitglied | .leitenderAngestellter | .abschlusspruefer => w
    | .geschaeftsfuehrer => Wertung.und geschaeftsfuehrerIstVorstand w
    | .vermerkUnterfertigt => if l = .frueher then .offen else w

/-- **§ 30g Abs 4a Z 1 Satz 2:** ‚Vorsitzender des Prüfungsausschusses oder Finanzexperte darf nicht sein, wer‘ eine der Funktionen in den letzten drei Jahren innehatte, den Vermerk unterfertigt hat ‚oder aus anderen Gründen nicht unabhängig oder unbefangen ist‘ (Wertung). Jeder Grund schließt aus (`ausschlussWenn` über das Kleene-‚oder‘); ohne Grund ‚nicht geregelt‘ (der Satz nennt nur Hindernisse). Eine unmögliche Funktion in der Liste: `none`. Das ist die Abkühlungsfrist von drei Jahren.
    * @key p30g/abs4a/z1/satz2 -/
def vorsitzOderFinanzexperte30g (geschaeftsfuehrerIstVorstand : Wertung) (fs : List Funktion30g) (stichtag : Datum)
    (ausAnderenGruendenNichtUnabhaengig : Wertung) : Option Ausgang :=
  match fs.mapM (fun f => schliesstAus30g geschaeftsfuehrerIstVorstand f stichtag) with
  | none => none
  | some ws => some (ausschlussWenn (ws.foldr Wertung.oder ausAnderenGruendenNichtUnabhaengig))

/-- **§ 30g Abs 4a Z 1 Satz 4:** Der Prüfungsausschuss hat ‚zumindest zwei Sitzungen im Geschäftsjahr‘ abzuhalten: Genügt die Zahl der Sitzungen eines Geschäftsjahres? (Mindestzahl, keine feste Zahl.)
    * @key p30g/abs4a/z1/satz4 -/
def sitzungenGenuegen30g (sitzungenImGeschaeftsjahr : Nat) : Bool :=
  decide (2 ≤ sitzungenImGeschaeftsjahr)

/-! ## Prüfungsausschuss: Abschlussprüfer und Bericht (§ 30g Abs 4a Z 2 und Z 3 Satz 2 und 3) -/

/-- **§ 30g Abs 4a Z 2 Satz 1:** Der Abschlussprüfer hat den zusätzlichen Bericht nach Art 11 der Verordnung (EU) Nr. 537/2014 ‚spätestens mit dem Bestätigungsvermerk‘ zu erstatten: rechtzeitig, wenn der Bericht nicht nach dem Tag des Vermerks erstattet ist (am selben Tag: rechtzeitig, Annahme). Den Inhalt des Berichts (Art 11) rechnet das Modell nicht.
    * @key p30g/abs4a/z2/satz1 -/
def berichtRechtzeitig30g (bericht vermerk : Datum) : Bool :=
  decide (bericht.toTag ≤ vermerk.toTag)

/-- Womit sich eine Sitzung des Prüfungsausschusses beschäftigt. -/
inductive Gegenstand30g where
  /-- Vorbereitung der Feststellung des Jahresabschlusses (Konzernabschlusses) und dessen Prüfung (Z 2 Satz 2). -/
  | jahresabschluss
  /-- Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung (Z 2 Satz 3). -/
  | nachhaltigkeitsberichterstattung
  | anderer
  deriving DecidableEq, Repr

/-- Wer einer Sitzung des Prüfungsausschusses beizuziehen ist und dort zu berichten hat. -/
inductive Beizuziehender30g where
  | abschlusspruefer
  | prueferDerNachhaltigkeitsberichterstattung
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 2 Satz 2 und 3:** Wer der Sitzung beizuziehen ist (und zu berichten hat), je nach den Gegenständen der Sitzung: der Abschlussprüfer bei der Vorbereitung der Feststellung und der Prüfung des Jahresabschlusses, der Prüfer der Nachhaltigkeitsberichterstattung bei deren Prüfung; bei anderen Gegenständen niemand nach Z 2.
    * @key p30g/abs4a/z2/satz2
    * @key p30g/abs4a/z2/satz3 -/
def beizuziehen30g (gegenstaende : List Gegenstand30g) : List Beizuziehender30g :=
  (if gegenstaende.contains .jahresabschluss then [.abschlusspruefer] else []) ++
  (if gegenstaende.contains .nachhaltigkeitsberichterstattung then [.prueferDerNachhaltigkeitsberichterstattung] else [])

/-- Welche Lage für den zusätzlichen Bericht gilt. -/
inductive Fall30g where
  /-- Ein Prüfungsausschuss ist bestellt (Z 2 Satz 1). -/
  | pruefungsausschuss
  /-- Ausnahme für Konzerntöchter (Z 3 Satz 1). -/
  | gremiumDerMutter
  /-- Ausnahme kleiner Aufsichtsrat (Z 3 Satz 3). -/
  | kleinerAufsichtsrat
  deriving DecidableEq, Repr

/-- An wen der zusätzliche Bericht geht. -/
inductive Empfaenger30g where
  | pruefungsausschuss
  | pruefungsausschussOderGremiumDerMutter
  | aufsichtsratDerTochter
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 2 Satz 1, Z 3 Satz 2 und Satz 3 zweiter Halbsatz:** Empfänger des zusätzlichen Berichts: der Prüfungsausschuss (Z 2 Satz 1); bei der Ausnahme für Konzerntöchter der Prüfungsausschuss oder das sonstige Gremium des Mutterunternehmens ‚sowie zugleich‘ der Aufsichtsrat des Tochterunternehmens (Z 3 Satz 2); bei der Ausnahme kleiner Aufsichtsrat der Aufsichtsrat (Z 3 Satz 3).
    * @key p30g/abs4a/z2/satz1
    * @key p30g/abs4a/z3/satz2
    * @key p30g/abs4a/z3/satz3 -/
def empfaenger30g : Fall30g → List Empfaenger30g
  | .pruefungsausschuss => [.pruefungsausschuss]
  | .gremiumDerMutter => [.pruefungsausschussOderGremiumDerMutter, .aufsichtsratDerTochter]
  | .kleinerAufsichtsrat => [.aufsichtsrat]

/-! ## Prüfungsausschuss: Aufgaben (§ 30g Abs 4a Z 4) -/

/-- Die Aufgaben des Prüfungsausschusses nach Z 4 lit a bis h. -/
inductive Aufgabe30g where
  /-- lit a: Überwachung des Rechnungslegungsprozesses, Empfehlungen. -/
  | rechnungslegungsprozess
  /-- lit a: ‚gegebenenfalls‘ des Prozesses zur Nachhaltigkeitsberichterstattung. -/
  | nachhaltigkeitsprozess
  /-- lit b: Wirksamkeit des internen Kontrollsystems und des Risikomanagementsystems. -/
  | kontrollUndRisikosystem
  /-- lit b: ‚gegebenenfalls‘ des internen Revisionssystems. -/
  | revisionssystem
  /-- lit c: Überwachung der Abschlussprüfung und der Konzernabschlussprüfung. -/
  | ueberwachungDerPruefung
  /-- lit c, d, e, h: Teile, die die Prüfung der Nachhaltigkeitsberichterstattung betreffen. -/
  | pruefungDerNachhaltigkeitsberichterstattung
  /-- lit d: Unabhängigkeit des Abschlussprüfers (und des Prüfers der Nachhaltigkeitsberichterstattung). -/
  | unabhaengigkeit
  /-- lit e: Bericht über das Ergebnis der Abschlussprüfung an den Aufsichtsrat. -/
  | berichtUeberAbschlusspruefung
  /-- lit f: Prüfung des Jahresabschlusses, des Gewinnverteilungsvorschlags und des Lageberichts. -/
  | jahresabschluss
  /-- lit g: ‚gegebenenfalls‘ Prüfung des Konzernabschlusses und des Konzernlageberichts. -/
  | konzernabschluss
  /-- lit h Satz 1: Verfahren zur Auswahl des Abschlussprüfers, Empfehlung an den Aufsichtsrat. -/
  | auswahlDesPruefers
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 4 Satz 1 und lit a bis h Satz 1:** Die Aufgaben des Prüfungsausschusses, mit den drei ‚gegebenenfalls‘ als Eingaben: Nachhaltigkeitsberichterstattung (lit a, und die betreffenden Teile von lit b bis e und h), internes Revisionssystem (lit b), Konzernabschluss (lit g). Die übrigen Aufgaben gelten immer. ‚Gehören‘ zählt auf; ob die Liste abschließend ist, sagt der Satz nicht, das Modell behauptet es nicht.
    * @key p30g/abs4a/z4/satz1
    * @key p30g/abs4a/z4/lita
    * @key p30g/abs4a/z4/litb
    * @key p30g/abs4a/z4/litc
    * @key p30g/abs4a/z4/lite
    * @key p30g/abs4a/z4/litf
    * @key p30g/abs4a/z4/litg
    * @key p30g/abs4a/z4/lith/satz1 -/
def aufgaben30g (nachhaltigkeitsberichterstattung revisionssystemVorhanden konzernabschluss : Bool) : List Aufgabe30g :=
  [.rechnungslegungsprozess] ++
  (if nachhaltigkeitsberichterstattung then [.nachhaltigkeitsprozess] else []) ++
  [.kontrollUndRisikosystem] ++
  (if revisionssystemVorhanden then [.revisionssystem] else []) ++
  [.ueberwachungDerPruefung] ++
  (if nachhaltigkeitsberichterstattung then [.pruefungDerNachhaltigkeitsberichterstattung] else []) ++
  [.unabhaengigkeit, .berichtUeberAbschlusspruefung, .jahresabschluss] ++
  (if konzernabschluss then [.konzernabschluss] else []) ++
  [.auswahlDesPruefers]

/-- Welche Prüfung eine Aufgabe nach lit d oder lit h betrifft. -/
inductive Pruefung30g where
  /-- (Konzern-)Abschlussprüfung. -/
  | abschlusspruefung
  /-- Prüfung der (konsolidierten) Nachhaltigkeitsberichterstattung. -/
  | nachhaltigkeit
  deriving DecidableEq, Repr

/-- Nach welchen Regeln der Prüfungsausschuss bei lit d und lit h vorgeht. -/
inductive Massstab30g where
  /-- Die Regel von lit d bzw. lit h Satz 1 selbst. -/
  | gmbhg
  /-- Art 5 der Verordnung (EU) Nr. 537/2014 (lit d). -/
  | art5Verordnung
  /-- § 271a Abs 6 UGB (lit d). -/
  | p271aAbs6UGB
  /-- Art 16 der Verordnung (EU) Nr. 537/2014 (lit h Satz 2). -/
  | art16Verordnung
  deriving DecidableEq, Repr

/-- **§ 30g Abs 4a Z 4 lit d zweiter Halbsatz:** Bei Gesellschaften im Sinn des § 189a Z 1 lit a und d gelten ‚in Bezug auf (Konzern-)Abschlussprüfungen‘ Art 5 der Verordnung und § 271a Abs 6 UGB (neben der Überwachung nach lit d); für die Prüfung der Nachhaltigkeitsberichterstattung und für andere Gesellschaften bleibt es bei lit d.
    * @key p30g/abs4a/z4/litd -/
def massstabUnabhaengigkeit30g (litAoderD : Bool) (p : Pruefung30g) : List Massstab30g :=
  if litAoderD && p = .abschlusspruefung then [.gmbhg, .art5Verordnung, .p271aAbs6UGB] else [.gmbhg]

/-- **§ 30g Abs 4a Z 4 lit h Satz 2:** Bei Gesellschaften im Sinn des § 189a Z 1 lit a und d gilt für das Verfahren zur Auswahl ‚in Bezug auf (Konzern-)Abschlussprüfungen‘ Art 16 der Verordnung; sonst (und für den Prüfer der Nachhaltigkeitsberichterstattung) das Verfahren nach lit h Satz 1. Art 16 selbst ist nicht modelliert.
    * @key p30g/abs4a/z4/lith/satz2 -/
def auswahlverfahren30g (litAoderD : Bool) (p : Pruefung30g) : Massstab30g :=
  if litAoderD && p = .abschlusspruefung then .art16Verordnung else .gmbhg

/-! ## Beschlussfähigkeit (§ 30g Abs 5 Satz 1 bis 3) und Nichtigkeit nach der Rechtsprechung -/

/-- Welches Gremium beschließt. -/
inductive Gremium30g where
  | aufsichtsrat
  | ausschuss
  deriving DecidableEq, Repr

/-- **§ 30g Abs 5 Satz 1 und 2:** Die zur Beschlussfähigkeit nötige Zahl teilnehmender Mitglieder: drei (Satz 1); der Gesellschaftsvertrag kann ‚eine höhere Zahl‘ festsetzen (Satz 2). Eine Festsetzung unter drei wirkt nicht (Satz 2 erlaubt nur eine höhere); `none` heißt: der Vertrag setzt nichts fest.
    * @key p30g/abs5/satz1
    * @key p30g/abs5/satz2 -/
def noetigeZahl30g (vertraglicheZahl : Option Nat) : Nat :=
  match vertraglicheZahl with
  | none => 3
  | some n => max 3 n

/-- **§ 30g Abs 5 Satz 1 bis 3:** Ist das Gremium beschlussfähig? ‚nur dann …, wenn an der Sitzung mindestens drei Mitglieder teilnehmen‘ (bzw. die höhere Zahl des Vertrags) ist eine notwendige Bedingung: weniger Teilnehmende `ausgeschlossen`, genug Teilnehmende ‚nicht geregelt‘ (der Satz sagt nicht mehr). Satz 3: Ein Ausschuss mit weniger als drei Mitgliedern ist bei Anwesenheit sämtlicher Mitglieder beschlussfähig (`besteht`); fehlt eines, gilt Satz 1. Mehr Teilnehmende als Mitglieder oder ein Ausschuss ohne Mitglieder ist eine unmögliche Eingabe: `none`.
    * @key p30g/abs5/satz1
    * @key p30g/abs5/satz2
    * @key p30g/abs5/satz3 -/
def beschlussfaehig30g (gremium : Gremium30g) (mitglieder teilnehmende : Nat) (vertraglicheZahl : Option Nat) : Option Ausgang :=
  if mitglieder < teilnehmende then none
  else
    let satz1 := notwendigeBedingung (Wertung.ofBool (decide (noetigeZahl30g vertraglicheZahl ≤ teilnehmende)))
    match gremium with
    | .aufsichtsrat => some satz1
    | .ausschuss =>
      if mitglieder = 0 then none
      else if mitglieder < 3 && teilnehmende = mitglieder then some .besteht
      else some satz1

/-- **Nichtigkeit nach OGH RS0049282:** »Nichtigkeit eines solchen Beschlusses ist gegeben, wenn dem Aufsichtsrat die Beschlußfähigkeit fehlt oder wenn Verfahrensvorschriften verletzt werden, bei deren Einhaltung ein anderes Abstimmungsergebnis möglich gewesen wäre.« `besteht` heißt: der Beschluss ist nichtig. Fehlt die Beschlussfähigkeit feststehend (`ausgeschlossen` in `beschlussfaehig30g`) oder ist ein Verfahrensfehler mit möglichem anderen Ergebnis feststehend (Wertung), `besteht` die Nichtigkeit; offen bei offener Lage; sonst ‚nicht geregelt‘ (der Rechtssatz nennt hinreichende Gründe der Nichtigkeit; daraus folgt nicht, dass jeder andere Beschluss wirksam ist). Der Wortlaut des Abs 5 sagt nur, wann das Gremium beschlussfähig ist, nicht, was aus einem Beschluss ohne Beschlussfähigkeit folgt (siehe Spannungen). Die Niederschrift (Abs 2) liest die Funktion nicht.
    * @key p30g/abs5/satz1 -/
def nichtigkeitNachRechtsprechung30g (beschlussfaehigkeit : Ausgang) (verfahrensfehlerMitAnderemErgebnis : Wertung) : Ausgang :=
  let fehlt : Wertung :=
    match beschlussfaehigkeit with
    | .ausgeschlossen => .ja
    | .offen => .offen
    | .besteht | .nichtGeregelt => .nein
  folgeWenn (Wertung.oder fehlt verfahrensfehlerMitAnderemErgebnis)

/-! ## Sätze -/

/-- Beispieldatum. -/
def tag30g (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- § 30g Abs 1 und 2: Vorsitz, Anmeldung, Niederschrift. -/
theorem vorsitz30g_beispiele :
    maengelVorsitz30g ⟨.ausDerMitte, 1, 1⟩ = some [] ∧
    maengelVorsitz30g ⟨.ausDerMitte, 0, 0⟩ = some [.keinStellvertreter] ∧
    maengelVorsitz30g ⟨.keiner, 2, 2⟩ = some [.keinVorsitzender] ∧
    maengelVorsitz30g ⟨.nichtAusDerMitte, 2, 1⟩ = some [.vorsitzenderNichtAusDerMitte, .stellvertreterNichtAusDerMitte] ∧
    maengelVorsitz30g ⟨.ausDerMitte, 2, 2⟩ = some [] ∧
    zuAnmelden30g ⟨.ausDerMitte, 2, 2⟩ = [.vorsitzender, .stellvertreter, .stellvertreter] ∧
    zuAnmelden30g ⟨.keiner, 1, 1⟩ = [.stellvertreter] ∧
    maengelNiederschrift30g false .vorsitzender = [.keineNiederschrift] ∧
    maengelNiederschrift30g true .stellvertreter = [] ∧
    maengelNiederschrift30g true .vorsitzender = [] ∧
    maengelNiederschrift30g true .anderesMitglied = [.nichtVomVorsitzOderStellvertreterUnterzeichnet] ∧
    maengelNiederschrift30g true .niemand = [.nichtVomVorsitzOderStellvertreterUnterzeichnet] := by decide

/-- **Grenze ‚mindestens ein Stellvertreter‘ (§ 30g Abs 1 Satz 1):** null Stellvertreter sind ein Mangel, einer nicht. Unmögliche Eingabe: mehr Stellvertreter aus der Mitte als Stellvertreter (`none`). -/
theorem vorsitz30g_grenze :
    maengelVorsitz30g ⟨.ausDerMitte, 0, 0⟩ = some [.keinStellvertreter] ∧
    maengelVorsitz30g ⟨.ausDerMitte, 1, 1⟩ = some [] ∧
    maengelVorsitz30g ⟨.ausDerMitte, 1, 2⟩ = none ∧
    maengelVorsitz30g ⟨.keiner, 0, 1⟩ = none := by decide

/-- **Satz (unmögliche Eingabe beim Vorsitz, für alle Eingaben):** Mehr Stellvertreter aus der Mitte als bestellte Stellvertreter ergibt `none`. -/
theorem vorsitz30g_unmoeglich (v : Vorsitzender30g) (s a : Nat) (h : s < a) : maengelVorsitz30g ⟨v, s, a⟩ = none := by
  simp [maengelVorsitz30g, h]

/-- § 30g Abs 3: Ein Widerspruch schließt das Verfahren ohne Sitzung aus, kein Widerspruch lässt es ‚nicht geregelt‘ (notwendige Bedingung); in der Sitzung gilt Abs 3 nicht; mehr Widersprechende als Mitglieder: `none`. § 30g Abs 5 Satz 4: Stimmabgabe einzelner Mitglieder. -/
theorem verfahren30g_beispiele :
    verfahrenOhneSitzung30g .schriftlich 3 1 = some .ausgeschlossen ∧
    verfahrenOhneSitzung30g .schriftlich 3 0 = some .nichtGeregelt ∧
    verfahrenOhneSitzung30g .fernmuendlich 5 2 = some .ausgeschlossen ∧
    verfahrenOhneSitzung30g .vergleichbar 5 0 = some .nichtGeregelt ∧
    verfahrenOhneSitzung30g .inSitzung 3 3 = some .nichtGeregelt ∧
    verfahrenOhneSitzung30g .schriftlich 3 4 = none ∧
    verfahrenOhneSitzung30g .schriftlich 3 3 = some .ausgeschlossen ∧
    stimmabgabeEinzelner30g .schriftlich true false = .besteht ∧
    stimmabgabeEinzelner30g .fernmuendlich false true = .besteht ∧
    stimmabgabeEinzelner30g .vergleichbar false false = .nichtGeregelt ∧
    stimmabgabeEinzelner30g .anwesend true true = .nichtGeregelt := by decide

/-- **Satz (ein einziger Widerspruch genügt, für alle Größen):** In jedem Gremium mit mindestens einem Mitglied schließt schon ein widersprechendes Mitglied die schriftliche Beschlussfassung aus. -/
theorem ein_widerspruch_genuegt30g (n : Nat) (h : 1 ≤ n) : verfahrenOhneSitzung30g .schriftlich n 1 = some .ausgeschlossen := by
  have : ¬ n < 1 := by omega
  simp [verfahrenOhneSitzung30g, this, notwendigeBedingung, Wertung.ofBool]

/-- § 30g Abs 4: Ausschüsse aus der Mitte; Anspruch der Arbeitnehmervertreter, nicht in Sitzungen über die Beziehungen zu den Geschäftsführern. -/
theorem ausschuss30g_beispiele :
    ausschussBestellbar30g 3 3 = some .besteht ∧ ausschussBestellbar30g 3 2 = some .nichtGeregelt ∧
    ausschussBestellbar30g 0 0 = none ∧ ausschussBestellbar30g 2 3 = none ∧ ausschussBestellbar30g 1 1 = some .besteht ∧
    anspruchArbeitnehmervertreter30g true false = .besteht ∧
    anspruchArbeitnehmervertreter30g true true = .ausgeschlossen ∧
    anspruchArbeitnehmervertreter30g false false = .nichtGeregelt ∧
    anspruchVerletzt30g true false 0 = true ∧ anspruchVerletzt30g true false 1 = false ∧
    anspruchVerletzt30g true true 0 = false ∧ anspruchVerletzt30g false false 0 = false := by decide

/-- Merkmale an einem Stichtag (ohne öffentliches Interesse, kein Investmentunternehmen). -/
def merkmale30g (bilanzsumme umsatz arbeitnehmer : Nat) : Merkmale :=
  { bilanzsumme := bilanzsumme, umsatz := umsatz, arbeitnehmer := arbeitnehmer, investmentOderBeteiligung := false, oeffentlichesInteresse := false }

/-- Kein Unternehmen von öffentlichem Interesse. -/
def keinOeffentlichesInteresse30g : OeffentlichesInteresse :=
  { geregelterMarkt := false, kreditinstitutKapitalgesellschaft := false, ausnahmeArt2Abs5 := false,
    versicherungKapitalgesellschaft := false, gesetzlichBezeichnet := false }

/-- Musterlage: aufsichtsratspflichtig, bisher nicht fünffach groß, an beiden Stichtagen die Bilanzsumme `b` und 300 Millionen Euro Umsatz nicht, sondern `u`, 600 Arbeitnehmer. -/
def musterGesellschaft30g (b u : Nat) : Gesellschaft30g :=
  { oeffentlichesInteresse := keinOeffentlichesInteresse30g, aufsichtsratspflichtig := true, bisherFuenffachGross := false,
    merkmaleVorjahr := merkmale30g b u 600, merkmaleLaufend := merkmale30g b u 600 }

/-- Musterausnahmen: keine Mutter, Aufsichtsrat mit `n` Mitgliedern, Wertungen verneint. -/
def musterAusnahmen30g (n : Nat) : Ausnahmen30g :=
  { anteileDerMutter := 0, anteileGesamt := 100, mutterGremiumErfuellt := .nein, aufsichtsratsmitglieder := n,
    zusammengesetztWiePruefungsausschuss := .nein, nimmtAufgabenWahr := .nein }

/-- **Grenze ‚Fünffache‘ (§ 30g Abs 4a Satz 1):** Bilanzsumme 125 000 000 Euro an beiden Stichtagen: keine Pflicht nach Abs 4a; 125 000 001 Euro: Pflicht. Ebenso Umsatzerlöse 250 000 000 und 250 000 001 Euro. Nicht aufsichtsratspflichtig: keine Pflicht nach Abs 4a. -/
theorem fuenffach30g_grenze :
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000000 0) (musterAusnahmen30g 6) = some .nichtGeregelt ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) (musterAusnahmen30g 6) = some .besteht ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 30000000 250000000) (musterAusnahmen30g 6) = some .nichtGeregelt ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 30000000 250000001) (musterAusnahmen30g 6) = some .besteht ∧
    pruefungsausschussPflicht30g { musterGesellschaft30g 125000001 0 with aufsichtsratspflichtig := false } (musterAusnahmen30g 6) = some .nichtGeregelt := by
  decide

/-- **§ 221 Abs 4 Satz 1 UGB im Verweis:** Nur ein Stichtag über dem Fünffachen ändert die bisherige Einordnung nicht, zwei aufeinanderfolgende schon; umgekehrt bleibt eine bisher fünffach große Gesellschaft es nach nur einem Stichtag darunter. -/
theorem fuenffach30g_zwei_stichtage :
    fuenffachGrossWirksam30g false (merkmale30g 130000000 0 600) (merkmale30g 130000000 0 600) = true ∧
    fuenffachGrossWirksam30g false (merkmale30g 100000000 0 600) (merkmale30g 130000000 0 600) = false ∧
    fuenffachGrossWirksam30g true (merkmale30g 130000000 0 600) (merkmale30g 100000000 0 600) = true ∧
    fuenffachGrossWirksam30g true (merkmale30g 100000000 0 600) (merkmale30g 100000000 0 600) = false := by decide

/-- **Satz (§ 221 Abs 4 Satz 1 UGB, für alle Merkmale):** Liegen beide Stichtage auf derselben Seite, entscheiden sie allein; die bisherige Einordnung ist dann unerheblich. -/
theorem fuenffach30g_bisher_unerheblich (m : Merkmale) : fuenffachGrossWirksam30g true m m = fuenffachGrossWirksam30g false m m := by
  unfold fuenffachGrossWirksam30g
  cases fuenffachGross m <;> rfl

/-- § 30g Abs 4a Satz 1, erste Gruppe: Eine börsennotierte Gesellschaft (lit a) braucht einen Prüfungsausschuss unabhängig von Größe und Aufsichtsratspflicht; ein Kreditinstitut (lit b) fällt nicht unter die erste Gruppe. -/
theorem litAD30g_beispiele :
    pruefungsausschussPflicht30g { musterGesellschaft30g 1000 1000 with oeffentlichesInteresse := { keinOeffentlichesInteresse30g with geregelterMarkt := true }, aufsichtsratspflichtig := false } (musterAusnahmen30g 3) = some .besteht ∧
    pruefungsausschussPflicht30g { musterGesellschaft30g 1000 1000 with oeffentlichesInteresse := { keinOeffentlichesInteresse30g with gesetzlichBezeichnet := true }, aufsichtsratspflichtig := false } (musterAusnahmen30g 3) = some .besteht ∧
    pruefungsausschussPflicht30g { musterGesellschaft30g 1000 1000 with oeffentlichesInteresse := { keinOeffentlichesInteresse30g with kreditinstitutKapitalgesellschaft := true }, aufsichtsratspflichtig := false } (musterAusnahmen30g 3) = some .nichtGeregelt := by
  decide

/-- **Grenzen der Ausnahmen (§ 30g Abs 4a Z 3):** Mutter mit genau 75 Prozent: keine Ausnahme; mit 75,01 Prozent und erfüllendem Gremium: Pflicht ausgeschlossen; offenes Gremium: offen. Aufsichtsrat mit vier Mitgliedern, wie ein Prüfungsausschuss zusammengesetzt und die Aufgaben wahrnehmend: ausgeschlossen; mit fünf: Pflicht. Bei einer börsennotierten Gesellschaft, die nicht fünffach groß ist, greift Z 3 Satz 3 nicht. Unmögliche Anteile: `none`. -/
theorem ausnahmen30g_grenzen :
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 6 with anteileDerMutter := 7500, anteileGesamt := 10000, mutterGremiumErfuellt := .ja } = some .besteht ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 6 with anteileDerMutter := 7501, anteileGesamt := 10000, mutterGremiumErfuellt := .ja } = some .ausgeschlossen ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 6 with anteileDerMutter := 7501, anteileGesamt := 10000, mutterGremiumErfuellt := .offen } = some .offen ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 4 with zusammengesetztWiePruefungsausschuss := .ja, nimmtAufgabenWahr := .ja } = some .ausgeschlossen ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 5 with zusammengesetztWiePruefungsausschuss := .ja, nimmtAufgabenWahr := .ja } = some .besteht ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 4 with zusammengesetztWiePruefungsausschuss := .ja, nimmtAufgabenWahr := .offen } = some .offen ∧
    pruefungsausschussPflicht30g { musterGesellschaft30g 1000 1000 with oeffentlichesInteresse := { keinOeffentlichesInteresse30g with geregelterMarkt := true } } { musterAusnahmen30g 4 with zusammengesetztWiePruefungsausschuss := .ja, nimmtAufgabenWahr := .ja } = some .besteht ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 6 with anteileDerMutter := 101, anteileGesamt := 100 } = none ∧
    pruefungsausschussPflicht30g (musterGesellschaft30g 125000001 0) { musterAusnahmen30g 6 with anteileGesamt := 0 } = none := by
  decide

/-- **Satz (unmögliche Anteile, für alle Eingaben):** Mehr gehaltene als vorhandene Anteile ergeben `none`. -/
theorem anteile30g_unmoeglich (g : Gesellschaft30g) (a : Ausnahmen30g) (h : a.anteileGesamt < a.anteileDerMutter) :
    pruefungsausschussPflicht30g g a = none := by
  simp [pruefungsausschussPflicht30g, mehrAlsDreiViertel30g, h]

/-- **Satz (ohne Anwendungsbereich keine Pflicht nach Abs 4a, für alle Ausnahmen mit möglichen Anteilen):** Ist die Gesellschaft weder nach lit a oder d noch fünffach groß, regelt Abs 4a nichts. -/
theorem ausserhalb30g_nicht_geregelt (g : Gesellschaft30g) (a : Ausnahmen30g) (h : imAnwendungsbereich30g g = false)
    (h0 : 0 < a.anteileGesamt) (h1 : a.anteileDerMutter ≤ a.anteileGesamt) : pruefungsausschussPflicht30g g a = some .nichtGeregelt := by
  have e1 : a.anteileGesamt ≠ 0 := by omega
  have e2 : ¬ a.anteileGesamt < a.anteileDerMutter := by omega
  simp [pruefungsausschussPflicht30g, mehrAlsDreiViertel30g, e1, e2, h]

/-- § 30g Abs 4a Z 1 Satz 1 und 3: Finanzexperte und Sektorkenntnis, je notwendig. Satz 4: Grenze zwei Sitzungen. -/
theorem zusammensetzung30g_beispiele :
    zusammensetzung30g .ja .ja = .nichtGeregelt ∧ zusammensetzung30g .nein .ja = .ausgeschlossen ∧
    zusammensetzung30g .ja .nein = .ausgeschlossen ∧ zusammensetzung30g .offen .ja = .offen ∧
    zusammensetzung30g .offen .nein = .ausgeschlossen ∧
    sitzungenGenuegen30g 1 = false ∧ sitzungenGenuegen30g 2 = true ∧ sitzungenGenuegen30g 0 = false := by decide

/-- Musterfunktion: Abschlussprüfer bis zum 30. Juni 2023. -/
def musterPruefer30g : Funktion30g := ⟨.abschlusspruefer, tag30g 2015 1 1, .endeteAm (tag30g 2023 6 30)⟩

/-- **Grenze drei Jahre (§ 30g Abs 4a Z 1 Satz 2, Abkühlungsfrist):** Abschlussprüfer bis 30. Juni 2023: Bestellung am 29. Juni 2026 ausgeschlossen, am 30. Juni 2026 (Grenztag) offen, am 1. Juli 2026 nicht ausgeschlossen (nicht geregelt). Ende vor Beginn: `none`. -/
theorem abkuehlung30g_grenze :
    vorsitzOderFinanzexperte30g .offen [musterPruefer30g] (tag30g 2026 6 29) .nein = some .ausgeschlossen ∧
    vorsitzOderFinanzexperte30g .offen [musterPruefer30g] (tag30g 2026 6 30) .nein = some .offen ∧
    vorsitzOderFinanzexperte30g .offen [musterPruefer30g] (tag30g 2026 7 1) .nein = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte30g .offen [⟨.abschlusspruefer, tag30g 2024 1 1, .endeteAm (tag30g 2023 1 1)⟩] (tag30g 2026 7 1) .nein = none ∧
    vorsitzOderFinanzexperte30g .offen [musterPruefer30g] (tag30g 2026 7 1) .ja = some .ausgeschlossen := by decide

/-- § 30g Abs 4a Z 1 Satz 2 am 29. Februar: Ende am 29. Februar 2024, der Grenztag ist der 28. Februar 2027 (Klemmregel, Annahme); am 27. Februar 2027 ausgeschlossen, am 1. März 2027 nicht. -/
theorem abkuehlung30g_schaltjahr :
    lage30g ⟨.leitenderAngestellter, tag30g 2020 1 1, .endeteAm (tag30g 2024 2 29)⟩ (tag30g 2027 2 27) = some .innerhalb ∧
    lage30g ⟨.leitenderAngestellter, tag30g 2020 1 1, .endeteAm (tag30g 2024 2 29)⟩ (tag30g 2027 2 28) = some .amGrenztag ∧
    lage30g ⟨.leitenderAngestellter, tag30g 2020 1 1, .endeteAm (tag30g 2024 2 29)⟩ (tag30g 2027 3 1) = some .frueher := by decide

/-- § 30g Abs 4a Z 1 Satz 2, Lesarten: Ein früherer Geschäftsführer schließt nur aus, soweit ‚Vorstandsmitglied‘ ihn erfasst (Lesart als Eingabe); eine Unterfertigung des Vermerks vor mehr als drei Jahren schließt `offen` aus (Bezug der drei Jahre), eine innerhalb der drei Jahre sicher. Eine andauernde Funktion schließt aus, eine erst künftige nicht. -/
theorem abkuehlung30g_lesarten :
    vorsitzOderFinanzexperte30g .offen [⟨.geschaeftsfuehrer, tag30g 2020 1 1, .endeteAm (tag30g 2025 1 1)⟩] (tag30g 2026 7 1) .nein = some .offen ∧
    vorsitzOderFinanzexperte30g .ja [⟨.geschaeftsfuehrer, tag30g 2020 1 1, .endeteAm (tag30g 2025 1 1)⟩] (tag30g 2026 7 1) .nein = some .ausgeschlossen ∧
    vorsitzOderFinanzexperte30g .nein [⟨.geschaeftsfuehrer, tag30g 2020 1 1, .endeteAm (tag30g 2025 1 1)⟩] (tag30g 2026 7 1) .nein = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte30g .nein [⟨.vermerkUnterfertigt, tag30g 2018 3 1, .endeteAm (tag30g 2018 3 1)⟩] (tag30g 2026 7 1) .nein = some .offen ∧
    vorsitzOderFinanzexperte30g .nein [⟨.vermerkUnterfertigt, tag30g 2025 3 1, .endeteAm (tag30g 2025 3 1)⟩] (tag30g 2026 7 1) .nein = some .ausgeschlossen ∧
    vorsitzOderFinanzexperte30g .nein [⟨.vorstandsmitglied, tag30g 2020 1 1, .dauertAn⟩] (tag30g 2026 7 1) .nein = some .ausgeschlossen ∧
    vorsitzOderFinanzexperte30g .nein [⟨.vorstandsmitglied, tag30g 2027 1 1, .dauertAn⟩] (tag30g 2026 7 1) .nein = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte30g .nein [⟨.vermerkUnterfertigt, tag30g 2027 1 1, .endeteAm (tag30g 2027 1 1)⟩] (tag30g 2026 7 1) .nein = some .nichtGeregelt ∧
    vorsitzOderFinanzexperte30g .nein [] (tag30g 2026 7 1) .offen = some .offen := by decide

/-- **Satz (eine feststehende Funktion in den drei Jahren schließt immer aus):** Ist eine der Funktionen feststehend ausschließend, ist das Ergebnis `ausgeschlossen`, gleich was für die übrigen und für die anderen Gründe gilt (für alle Eingaben). -/
theorem abkuehlung30g_schliesst_aus (lesart : Wertung) (f : Funktion30g) (s : Datum) (andere : Wertung)
    (h : schliesstAus30g lesart f s = some .ja) : vorsitzOderFinanzexperte30g lesart [f] s andere = some .ausgeschlossen := by
  simp [vorsitzOderFinanzexperte30g, h, List.mapM, List.mapM.loop, Wertung.oder, ausschlussWenn]

/-- § 30g Abs 4a Z 2 Satz 1: Bericht am Tag des Vermerks rechtzeitig, einen Tag später nicht. Z 2 Satz 2 und 3: Beizuziehende. Z 3: Empfänger des Berichts. -/
theorem bericht30g_beispiele :
    berichtRechtzeitig30g (tag30g 2026 3 20) (tag30g 2026 3 20) = true ∧
    berichtRechtzeitig30g (tag30g 2026 3 21) (tag30g 2026 3 20) = false ∧
    berichtRechtzeitig30g (tag30g 2026 3 1) (tag30g 2026 3 20) = true ∧
    beizuziehen30g [.jahresabschluss] = [.abschlusspruefer] ∧
    beizuziehen30g [.nachhaltigkeitsberichterstattung, .jahresabschluss] = [.abschlusspruefer, .prueferDerNachhaltigkeitsberichterstattung] ∧
    beizuziehen30g [.anderer] = [] ∧
    empfaenger30g .pruefungsausschuss = [.pruefungsausschuss] ∧
    empfaenger30g .gremiumDerMutter = [.pruefungsausschussOderGremiumDerMutter, .aufsichtsratDerTochter] ∧
    empfaenger30g .kleinerAufsichtsrat = [.aufsichtsrat] := by decide

/-- § 30g Abs 4a Z 4: Die Aufgaben mit und ohne die drei ‚gegebenenfalls‘; lit d und h Satz 2 bei Gesellschaften nach lit a und d. -/
theorem aufgaben30g_beispiele :
    aufgaben30g false false false = [.rechnungslegungsprozess, .kontrollUndRisikosystem, .ueberwachungDerPruefung, .unabhaengigkeit,
      .berichtUeberAbschlusspruefung, .jahresabschluss, .auswahlDesPruefers] ∧
    (aufgaben30g true true true).contains .konzernabschluss = true ∧
    (aufgaben30g true false false).contains .konzernabschluss = false ∧
    (aufgaben30g true false false).contains .nachhaltigkeitsprozess = true ∧
    (aufgaben30g false true false).contains .revisionssystem = true ∧
    (aufgaben30g false false true).contains .revisionssystem = false ∧
    massstabUnabhaengigkeit30g true .abschlusspruefung = [.gmbhg, .art5Verordnung, .p271aAbs6UGB] ∧
    massstabUnabhaengigkeit30g true .nachhaltigkeit = [.gmbhg] ∧
    massstabUnabhaengigkeit30g false .abschlusspruefung = [.gmbhg] ∧
    auswahlverfahren30g true .abschlusspruefung = .art16Verordnung ∧
    auswahlverfahren30g true .nachhaltigkeit = .gmbhg ∧
    auswahlverfahren30g false .abschlusspruefung = .gmbhg := by decide

/-- **Verweis auf § 271a Abs 6 UGB gerechnet (lit d):** Bei Gesellschaften nach lit a und d dürfen die dort genannten Steuerberatungs- und Bewertungsleistungen nur mit Genehmigung des Prüfungsausschusses erbracht werden (`UGB.AbschlusspruefungUnabhaengigkeit.leistungenErlaubt`): ohne Genehmigung ausgeschlossen, mit ihr (und den übrigen Voraussetzungen) besteht die Befugnis. -/
theorem lit_d_genehmigung30g :
    massstabUnabhaengigkeit30g (litAoderD30g { keinOeffentlichesInteresse30g with geregelterMarkt := true }) .abschlusspruefung = [.gmbhg, .art5Verordnung, .p271aAbs6UGB] ∧
    leistungenErlaubt .ja false true = .ausgeschlossen ∧ leistungenErlaubt .ja true true = .besteht := by decide

/-- **Grenze drei Mitglieder (§ 30g Abs 5 Satz 1):** zwei teilnehmende Mitglieder: nicht beschlussfähig, drei: ‚nicht geregelt‘ (Satz 1 ist nur notwendig). Satz 2: Der Vertrag setzt fünf fest: vier genügen nicht, fünf ja; eine vertragliche Zwei wirkt nicht. Satz 3: Ein Ausschuss mit zwei Mitgliedern ist bei Anwesenheit beider beschlussfähig, mit einem nicht. Unmögliche Eingaben: `none`. -/
theorem beschlussfaehig30g_grenzen :
    beschlussfaehig30g .aufsichtsrat 5 2 none = some .ausgeschlossen ∧
    beschlussfaehig30g .aufsichtsrat 5 3 none = some .nichtGeregelt ∧
    beschlussfaehig30g .aufsichtsrat 6 4 (some 5) = some .ausgeschlossen ∧
    beschlussfaehig30g .aufsichtsrat 6 5 (some 5) = some .nichtGeregelt ∧
    beschlussfaehig30g .aufsichtsrat 6 2 (some 2) = some .ausgeschlossen ∧
    noetigeZahl30g (some 2) = noetigeZahl30g none ∧ noetigeZahl30g (some 4) = 4 ∧
    beschlussfaehig30g .ausschuss 2 2 none = some .besteht ∧
    beschlussfaehig30g .ausschuss 2 1 none = some .ausgeschlossen ∧
    beschlussfaehig30g .ausschuss 3 2 none = some .ausgeschlossen ∧
    beschlussfaehig30g .ausschuss 3 3 none = some .nichtGeregelt ∧
    beschlussfaehig30g .ausschuss 1 1 none = some .besteht ∧
    beschlussfaehig30g .aufsichtsrat 3 4 none = none ∧
    beschlussfaehig30g .ausschuss 0 0 none = none := by decide

/-- **Satz (eine vertragliche Zahl unter drei wirkt nicht, für alle Zahlen):** § 30g Abs 5 Satz 2 erlaubt nur eine höhere Zahl. -/
theorem vertragliche_zahl_unter_drei30g (n : Nat) (h : n ≤ 3) : noetigeZahl30g (some n) = noetigeZahl30g none := by
  simp [noetigeZahl30g]; omega

/-- **Satz (weniger als drei Teilnehmende sind im Aufsichtsrat nie beschlussfähig, für alle Eingaben):** -/
theorem unter_drei_nie_beschlussfaehig30g (m t : Nat) (v : Option Nat) (ht : t < 3) (hm : t ≤ m) :
    beschlussfaehig30g .aufsichtsrat m t v = some .ausgeschlossen := by
  have h1 : ¬ m < t := by omega
  have h2 : ¬ noetigeZahl30g v ≤ t := by
    cases v with
    | none => simp [noetigeZahl30g]; omega
    | some n => simp [noetigeZahl30g]; omega
  simp [beschlussfaehig30g, h1, h2, notwendigeBedingung, Wertung.ofBool]

/-- **Wortlaut und Rechtsprechung (§ 30g Abs 5, RS0049282):** Mit zwei Teilnehmenden ist der Aufsichtsrat nach Abs 5 nicht beschlussfähig; was daraus für den Beschluss folgt, sagt der Wortlaut nicht; nach der Rechtsprechung ist der Beschluss nichtig. Ein Verfahrensfehler, bei dessen Einhaltung ein anderes Ergebnis möglich gewesen wäre, macht ihn ebenso nichtig; ohne beides ‚nicht geregelt‘, offen bei offener Lage. -/
theorem nichtigkeit30g_rechtsprechung :
    beschlussfaehig30g .aufsichtsrat 3 2 none = some .ausgeschlossen ∧
    nichtigkeitNachRechtsprechung30g .ausgeschlossen .nein = .besteht ∧
    nichtigkeitNachRechtsprechung30g .nichtGeregelt .ja = .besteht ∧
    nichtigkeitNachRechtsprechung30g .nichtGeregelt .nein = .nichtGeregelt ∧
    nichtigkeitNachRechtsprechung30g .besteht .nein = .nichtGeregelt ∧
    nichtigkeitNachRechtsprechung30g .offen .nein = .offen ∧
    nichtigkeitNachRechtsprechung30g .nichtGeregelt .offen = .offen := by decide

/-- § 30g Abs 4a Z 4: Mit allen drei ‚gegebenenfalls‘ stehen alle elf Aufgaben in der Reihenfolge von lit a bis h in der Liste. -/
theorem aufgaben30g_alle :
    aufgaben30g true true true = [.rechnungslegungsprozess, .nachhaltigkeitsprozess, .kontrollUndRisikosystem, .revisionssystem,
      .ueberwachungDerPruefung, .pruefungDerNachhaltigkeitsberichterstattung, .unabhaengigkeit, .berichtUeberAbschlusspruefung,
      .jahresabschluss, .konzernabschluss, .auswahlDesPruefers] := by decide

/-- **Grenze Beginn am Stichtag (§ 30g Abs 4a Z 1 Satz 2):** Eine Funktion, die am Tag der Bestellung beginnt, liegt schon in den letzten drei Jahren (andauernd oder am selben Tag beendet); eine erst am nächsten Tag beginnende nicht. -/
theorem abkuehlung30g_beginn_am_stichtag :
    lage30g ⟨.leitenderAngestellter, tag30g 2026 7 1, .dauertAn⟩ (tag30g 2026 7 1) = some .innerhalb ∧
    lage30g ⟨.vermerkUnterfertigt, tag30g 2026 7 1, .endeteAm (tag30g 2026 7 1)⟩ (tag30g 2026 7 1) = some .innerhalb ∧
    lage30g ⟨.leitenderAngestellter, tag30g 2026 7 2, .dauertAn⟩ (tag30g 2026 7 1) = some .nachDemStichtag := by decide

end AustrianLawLean.GmbHG.Ausschuesse30g
