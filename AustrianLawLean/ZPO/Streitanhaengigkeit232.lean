import AustrianLawLean.ZPO.Klage226

/-!
# Streitanhängigkeit: Beginn, Wirkung, Veräußerung der Streitsache (§§ 232 bis 234 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 232 (`NOR12020367`), § 233 (`NOR12020368`), § 234 (`NOR12020369`).

Zitate:
* **§ 232 ZPO:**
  * § 232 Abs 1 Satz 1: „Die Rechtshängigkeit der Streitsache (Streitanhängigkeit) wird durch die Zustellung der Klageschrift an den Beklagten begründet.“
  * § 232 Abs 1 Satz 2: „Zur Wahrung einer Frist sowie zur Unterbrechung des Ablaufes einer Frist genügt, wenn nichts anderes vorgeschrieben ist, die Überreichung der Klage bei Gericht.“
  * § 232 Abs 2: „Wird von einer Partei erst im Laufe des Processes ein Anspruch erhoben, so tritt die Streitanhängigkeit in Ansehung dieses Anspruches mit dem Zeitpunkte ein, in welchem derselbe bei der mündlichen Verhandlung geltend gemacht wurde.“
* **§ 233 ZPO:**
  * § 233 Abs 1 Satz 1: „Die Streitanhängigkeit hat die Wirkung, dass während ihrer Dauer über den geltend gemachten Anspruch weder bei demselben noch bei einem anderen Gerichte ein Rechtsstreit durchgeführt werden darf.“
  * § 233 Abs 1 Satz 2: „Eine während der Streitanhängigkeit wegen des nämlichen Anspruches angebrachte Klage ist auf Antrag oder von amtswegen zurückzuweisen.“
  * § 233 Abs 2: „Nach dem Eintritte der Streitanhängigkeit kann der Beklagte, wenn die sonstigen gesetzlichen Bedingungen des Gerichtsstandes der Widerklage vorhanden sind, bei dem Gerichte der Klage insolange eine Widerklage anbringen, als nicht die mündliche Verhandlung in erster Instanz geschlossen ist.“
* **§ 234 ZPO:**
  * § 234 Satz 1: „Die Veräußerung einer in Streit verfangenen Sache oder Forderung hat auf den Process keinen Einfluss.“
  * § 234 Satz 2: „Der Erwerber ist nicht berechtigt, ohne Zustimmung des Gegners als Hauptpartei in den Process einzutreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 232 (76 Treffer), § 233 (134), § 234 (107). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 232, OGH **RS0039482** (`ECLI:AT:OGH0002:1978:RS0039482`, 7Ob23/78; 4Ob527/78; 3Ob9/81; 4Ob374/83 (4Ob375/83); 2022-03-29): »Das Prozeßhindernis der Streitanhängigkeit beginnt mit der Zustellung der Klage an den Beklagten und endet erst mit der (rechtskräftigen) Beendigung des Rechtsstreites, mag diese durch Sachurteil, Zurückweisung der Klage oder aus einem anderen formellen Grund erfolgen.« Einordnung: Beginn mit der Zustellung der Klage, Ende erst mit der rechtskräftigen Beendigung des Rechtsstreits; modelliert in `streitanhaengigkeit`.
* § 230, OGH **RS0132837** (`ECLI:AT:OGH0002:2019:RS0132837`, 18OCg6/19k; 2019-09-23): »Streitanhängigkeit tritt erst mit der durch die vom Gericht nach Abschluss des Vorprüfungsverfahrens verfügten Zustellung der Klage ein.« Einordnung: Die Streitanhängigkeit tritt erst mit der nach der Vorprüfung verfügten Zustellung der Klage ein; modelliert in `streitanhaengigkeit` (Eingabe `zugestellt`).
* § 232, OGH **RS0050070** (`ECLI:AT:OGH0002:1995:RS0050070`, 4Ob532/95; 8Ob86/97y; 4Ob163/21f; 2022-03-29): »Die Wirkungen der Streitanhängigkeit treten in allen Fällen der Klageänderung nach Klagezustellung jedenfalls mit dem Vortrag in der mündlichen Verhandlung ein.« Einordnung: Bei Klageänderung nach Klagezustellung treten die Wirkungen jedenfalls mit dem Vortrag in der mündlichen Verhandlung ein; modelliert in `neuerAnspruchStreitanhaengig` (`schriftsatz_unerheblich`).
* § 232, OGH **RS0005087** (`ECLI:AT:OGH0002:1957:RS0005087`, 7Ob146/57; 2Ob100/24f; 2024-06-25): »Wird während eines Feststellungsprozesses das Klagebegehren in der mündlichen Streitverhandlung auch auf Leistung ausgedeht, diese Ausdehnung vom Prozeßrichter aber nicht zugelassen, weil das Leistungsbegehren neben dem Feststellungsbegehren nicht zulässig sei, dann wird hiedurch die gemäß § 232 Abs 2 ZPO begründete Streitanhängigkeit des Leistungsbegehrens nicht beendet, solange der Zurückweisungsbeschluß nicht rechtskräftig geworden ist. Bis zu diesem Zeitpunkt ist zur Bewilligung einer einstweiligen Verfügung der Prozeßrichter zuständig.« Einordnung: Die Streitanhängigkeit des Leistungsbegehrens nach § 232 Abs 2 endet nicht schon mit der Nichtzulassung der Ausdehnung, solange der Zurückweisungsbeschluss nicht rechtskräftig ist; berücksichtigt in `streitanhaengigkeit` (Eingabe „rechtskräftig beendet“).
* § 232, OGH **RS0123716** (`ECLI:AT:OGH0002:2008:RS0123716`, 8Ob18/08t; 9Ob50/21z; 3Ob71/26a; 2026-06-23): »Die Frage, ob und wann Rechtshängigkeit im Ausland eingetreten ist, ist grundsätzlich nach der ausländischen lex fori zu beantworten. Das gilt uneingeschränkt jedenfalls dann, wenn die nach der ausländischen lex fori (hier: Serbien) bereits mit Einbringung Rechtshängigkeit bewirkende Klage auch zeitlich vor der inländischen Klage eingebracht wurde.« Einordnung: Ob und wann Rechtshängigkeit im Ausland eingetreten ist, richtet sich grundsätzlich nach der ausländischen lex fori; modelliert in `erstesVerfahrenZaehlt`.
* § 233, OGH **RS0120264** (`ECLI:AT:OGH0002:2005:RS0120264`, 8Ob82/05z; 8Ob18/08t; 6Ob96/11b; 8Ob116/11h; 2026-06-23): »Außerhalb des Anwendungsbereiches eigenständiger Regeln der internationalen Rechtshängigkeit (zB Art 19 EuGVVO II)- sind im inländischen Zivilprozess die Regeln über die Rechtshängigkeit (Streitanhängigkeit) im Hinblick auf das ausländische Verfahren dann anzuwenden, wenn das zu erwartende ausländische Urteil im Inland anerkennungsfähig wäre. Ein anhängiges ausländisches Verfahren stellt daher nur dann ein Prozesshindernis dar, wenn die ausländische Entscheidung in Österreich anerkannt und vollstreckt werden kann. (Hier: Aufteilungsverfahren nach §§ 81ff EheG).« Einordnung: Ein ausländisches Verfahren ist Prozesshindernis nur, wenn das zu erwartende Urteil im Inland anerkennungsfähig wäre; modelliert in `erstesVerfahrenZaehlt`.
* § 233, OGH **RS0039347** (`ECLI:AT:OGH0002:1975:RS0039347`, 1Ob217/75; 8Ob565/76; 4Ob334/79; 3Ob85/79; 2026-05-20): »Der gleiche Streitgegenstand liegt nur vor, wenn der in der neuen Klage geltend gemachte prozessuale Anspruch sowohl hinsichtlich des Begehrens als auch des rechtserzeugenden Sachverhaltes, also des Klagsgrundes, ident ist mit jenem des Vorprozesses.« Einordnung: Gleicher Streitgegenstand nur bei Identität von Begehren und rechtserzeugendem Sachverhalt; modelliert in `anspruchIdentisch`.
* § 233, OGH **RS0039366** (`ECLI:AT:OGH0002:1972:RS0039366`, 6Ob59/72 (6Ob60/72); 3Ob9/81; 3Ob85/79; 7Ob683/81; 2025-11-26): »Streitanhängigkeit ist dort ausgeschlossen, wo die Identität der rechtserzeugenden Tatsachen nur eine teilweise ist, wo also beim weiteren Anspruch zu den in der ersten Klage vorgebrachten Tatsachen weitere rechtserzeugende Tatsachen hinzutreten.« Einordnung: Bei nur teilweiser Identität der rechtserzeugenden Tatsachen keine Streitanhängigkeit; modelliert in `anspruchIdentisch`.
* § 233, OGH **RS0109015** (`ECLI:AT:OGH0002:1997:RS0109015`, 1Ob60/97y; 3Ob107/99b; 3Ob92/00a; 1Ob281/01g; 2026-01-27): »Die Streitanhängigkeit ist die Vorläuferin der Einmaligkeitswirkung (ne bis in idem) der materiellen Rechtskraft und deckt sich in ihren Auswirkungen mit dieser vollständig.« Einordnung: Die Streitanhängigkeit deckt sich mit der Rechtskraft; auch das begriffliche Gegenteil des Begehrens bei identischem Sachverhalt ist erfasst; modelliert in `anspruchIdentisch`.
* § 232, OGH **RS0123717** (`ECLI:AT:OGH0002:2008:RS0123717`, 8Ob18/08t; 1Ob44/11v; 6Ob156/20i; 8Ob95/23p; 2026-06-23): »Identität der Parteien und des Streitgegenstandes liegt - trotz gegenteiliger Parteirollen - dann vor, wenn beide Scheidungsklagen die Scheidung der Ehe wegen Zerrüttung anstreben.« Einordnung: Identität auch bei gegenteiliger Parteirolle (zwei Scheidungsklagen); modelliert in `anspruchIdentisch` (Eingabe `begehrenGegenteil`).
* § 233, OGH **RS0039155** (`ECLI:AT:OGH0002:1955:RS0039155`, 7Ob455/55; 7Ob158/66; 2Ob348/66; 8Ob565/76; 2026-04-29): »Wird nur ein Teil einer Forderung eingeklagt, so tritt Streitanhängigkeit nur bezüglich des eingeklagten Teiles ein; es tritt auch die Rechtskraftwirkung des Urteiles nur bezüglich dieses Teiles ein, hinsichtlich des weiteren Restanspruches kann das Urteil keine Rechtskraft erzeugen.« Einordnung: Bei Teilklage tritt die Streitanhängigkeit nur für den eingeklagten Teil ein; modelliert in `teilklageErfasst`.
* § 232, OGH **RS0039473** (`ECLI:AT:OGH0002:1985:RS0039473`, 3Ob501/85; 7Ob721/88; 6Ob672/90; 9ObA73/95 (9ObA74/95); 2024-12-16): »Die Zurückweisung einer Klage wegen Streitanhängigkeit setzt zwei nacheinander streitanhängig gewordene Prozesse sowie die Identität der Parteien und Ansprüche in diesen beiden Prozessen voraus.« Einordnung: Zurückweisung wegen Streitanhängigkeit setzt zwei nacheinander streitanhängig gewordene Prozesse und Identität der Parteien und Ansprüche voraus; modelliert in `zweiteKlageZurueckzuweisen`.
* § 230, OGH **RS0039226** (`ECLI:AT:OGH0002:1981:RS0039226`, 6Ob599/81; 2Ob701/87; 9Ob1548/95; 1Ob2088/96g; 2026-07-14): »Hat das Berufungsgericht das Vorliegen des Prozesshindernisses der Streitanhängigkeit von Amts wegen geprüft und - wenn auch nur in den Gründen seiner Entscheidung - verneint, liegt darin eine den OGH bindende Entscheidung.« Einordnung: Hat das Berufungsgericht das Prozesshindernis der Streitanhängigkeit von Amts wegen geprüft und verneint, bindet das den OGH; modelliert in `bindungDesOGH`.
* § 234, OGH **RS0039314** (`ECLI:AT:OGH0002:1979:RS0039314`, 7Ob677/79; 1Ob36/80 (1Ob37/80); 1Ob754/82; 8Ob559/83; 2026-06-23): »Die Veräußerung der streitverfangenen Sache oder Forderung ist materiellrechtlich erlaubt und wirksam. § 234 ZPO ist eine Schutzvorschrift zugunsten der Gegenpartei, die verhindern soll, dass sich eine Partei durch Veräußerung des Streitgegenstandes ihrer Sachlegitimation entledigt und damit einen an sich berechtigten Anspruch des Gegners zum Scheitern bringt.« Einordnung: Die Veräußerung ist materiellrechtlich wirksam; § 234 ist eine Schutzvorschrift zugunsten der Gegenpartei; berücksichtigt in `prozessLaeuftUnveraendert`.
* § 234, OGH **RS0039282** (`ECLI:AT:OGH0002:1949:RS0039282`, 1Ob72/49; 1Ob253/11d; 5Ob7/16i; 3Ob69/26g; 2026-06-23): »Unter Veräußerung der streitverfangenen Sache oder Forderung ist jede Art von Rechtsnachfolge, mag sie entgeltlich oder unentgeltlich, mag sie freiwillig oder zwangsweise erfolgt sein, zu verstehen.« Einordnung: Veräußerung ist jede Art von Rechtsnachfolge, entgeltlich oder unentgeltlich, freiwillig oder zwangsweise; modelliert in `veraeusserungErfasst` (`veraeusserung_art_unerheblich`).
* § 234, OGH **RS0039231** (`ECLI:AT:OGH0002:1981:RS0039231`, 1Ob36/80 (1Ob37/80); 1Ob754/82; 8Ob559/83; 1Ob581/90; 2026-06-23): »Die Vorschrift des § 234 ZPO ist auf jede Art von Einzelrechtsnachfolge anzuwenden, somit auch auf die Übertragung einer durch den Erbgang geteilten Forderung an bloß zwei Miterben.« Einordnung: § 234 gilt für jede Art von Einzelrechtsnachfolge, auch für die Übertragung einer durch den Erbgang geteilten Forderung an zwei Miterben; gedeckt von `veraeusserungErfasst`.
* § 234, OGH **RS0011254** (`ECLI:AT:OGH0002:1967:RS0011254`, 6Ob217/66; 7Ob100/70; 5Ob32/73; 6Ob548/77; 2026-06-23): »Bei Beurteilung, ob die streitgegenständliche Liegenschaft vor oder nach Eintritt der Streitanhängigkeit veräußert wurde, ist nicht das Datum des Kaufvertrages noch jenes der Anmerkung der Rangordnung für die beabsichtigte Veräußerung, sondern nur das Datum der Einverleibung des Eigentums des Käufers maßgebend (vgl SZ 26/288).« Einordnung: Bei Liegenschaften ist das Datum der Einverleibung des Eigentums maßgebend, nicht Kaufvertrag oder Rangordnungsanmerkung; modelliert in `massgebenderTagLiegenschaft`.
* § 234, OGH **RS0109183** (`ECLI:AT:OGH0002:1997:RS0109183`, 5Ob498/97i; 5Ob165/00a; 9ObA330/00w; 5Ob131/03f; 2026-06-23): »§ 234 ZPO stellt nach der herrschenden Irrelevanztheorie insofern eine Ausnahme gegenüber § 406 ZPO dar, als für die Frage der Aktivlegitimation und Passivlegitimation der Zeitpunkt der Streitanhängigkeit entscheidet; für die anderen Entscheidungsgrundlagen bleibt es bei der Maßgeblichkeit des Zeitpunktes des Schlusses der Verhandlung der Tatsacheninstanz.« Einordnung: Für Aktiv- und Passivlegitimation entscheidet der Zeitpunkt der Streitanhängigkeit, für die übrigen Entscheidungsgrundlagen der Schluss der Verhandlung; modelliert in `massgebenderZeitpunkt`.
* § 234, OGH **RS0039242** (`ECLI:AT:OGH0002:1965:RS0039242`, 6Ob367/64; 2Ob351/66; 4Ob563/72; 8Ob154/72; 2026-06-23): »Die Veräußerung einer Forderung während des Prozesses hat auf den Rechtsstreit keinen Einfluss. Es ist daher auf die Zession nicht Rücksicht zu nehmen, sondern in der Sache so zu entscheiden, als ob die Zession überhaupt nicht erfolgt wäre.« Einordnung: Die Veräußerung einer Forderung hat auf den Rechtsstreit keinen Einfluss, in der Sache ist so zu entscheiden, als ob die Zession nicht erfolgt wäre; modelliert in `prozessLaeuftUnveraendert`.
* § 234, OGH **RS0111150** (`ECLI:AT:OGH0002:1998:RS0111150`, 1Ob256/98y; 1Ob109/00m; 7Ob44/02z; 9ObA112/04t; 2026-10-21): »Die Erstreckung der Wirkungen der materiellen Rechtskraft auf Einzelrechtsnachfolger ist eine Funktion des Rechtsübergangs an sich. Sie bedarf keines weiteren konstitutiven Akts. Soweit die Rechtskraft eines Urteils unmittelbar für und gegen die Rechtsnachfolger der Prozessparteien wirkt, ist damit auch die mangelnde Identität zwischen den Parteien und ihren Sukzessoren aufgehoben.« Einordnung: Die Rechtskraft wirkt unmittelbar für und gegen Einzelrechtsnachfolger; modelliert in `rechtskraftWirktAufNachfolger`.
* § 234, OGH **RS0111151** (`ECLI:AT:OGH0002:1998:RS0111151`, 1Ob256/98y; 3Ob129/05z; 4Ob212/12y; 5Ob161/16m; 2026-06-23): »Voraussetzung der Erstreckung der Rechtskraftwirkungen auf Einzelrechtsnachfolger ist, dass die Rechtsnachfolge nicht zugleich eine Anspruchsänderung bewirkte, also der Anspruch des Rechtsnachfolgers beziehungsweise gegen diesen mit jenem des beziehungsweise gegen diesen identisch blieb.« Einordnung: Voraussetzung der Erstreckung der Rechtskraft ist, dass die Rechtsnachfolge nicht zugleich den Anspruch ändert; modelliert in `rechtskraftWirktAufNachfolger`.
* § 234, OGH **RS0005764** (`ECLI:AT:OGH0002:1956:RS0005764`, Rkv121/55; 1Ob575/86; 1Ob581/90; 5Ob515/92; 2026-07-30): »Dem Außerstreitverfahren (und dem Rückstellungsverfahren) ist die Bestimmung des § 234 ZPO fremd, ein Wechsel in der Parteistellung vor Schluss des Verfahrens erster Instanz ist daher zu beachten.« Einordnung: Dem Außerstreitverfahren ist § 234 fremd, ein Parteiwechsel ist zu beachten; modelliert in `paragraph234Anwendbar`.
* § 232, gelesen, nicht verwertet: RS0015027 (actio negatoria und actio confessoria begründen gegenseitig keine Streitanhängigkeit), RS0039651 (Einschränkung des Klagebegehrens ohne Zustimmung) und RS0039346 (Unterlassungsbegehren und Sachverhalt, Einzelfall) betreffen Einzelfälle des Streitgegenstands oder die Klageeinschränkung (§ 235 Abs 4); nicht modelliert.
* § 233, gelesen, nicht verwertet: RS0046564 (Wegfall eines Prozesshindernisses, Beurteilungszeitpunkt der inländischen Gerichtsbarkeit) und RS0039255 (Streitgegenstand und vorweggenommene Repliken) betreffen andere Prozesshindernisse und den Streitgegenstandsbegriff; nicht modelliert.
* § 234, gelesen, nicht verwertet: RS0000291 (Exekutionstitel und Rechtsnachfolge im Titelverfahren) betrifft das Exekutionsrecht; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Der Tag der Veräußerung (§ 234 Satz 1):** Ob eine Veräußerung am Tag der Zustellung der Klage vor oder nach der Streitanhängigkeit liegt, sagt der Text nicht; das Modell lässt es offen (`veraeusserungNachStreitanhaengigkeit`: `Wertung.offen`).
* **Der Tag der Beendigung (§ 232 und OGH RS0039482):** Die Streitanhängigkeit »endet erst mit der (rechtskräftigen) Beendigung des Rechtsstreites«; ob der Tag der Rechtskraft selbst noch dazu zählt, sagen weder Text noch Rechtssatz; das Modell fragt nur, ob sie rechtskräftig beendet ist (Eingabe von `streitanhaengigkeit`).
* **Zustellung der Klage und Einbringung (§ 232 Abs 1 Satz 1 und 2):** Für die Streitanhängigkeit zählt die Zustellung, für die Wahrung und Unterbrechung von Fristen genügt die Überreichung bei Gericht; beides gilt nebeneinander (`streitanhaengigkeit` und `fristwahrungDurchUeberreichung`).
* **„Rechtshängigkeit“ im Ausland (§ 233):** Der Text nennt nur die inländische Streitanhängigkeit; das ausländische Verfahren beachten die Gerichte nach OGH RS0120264 nur bei Anerkennungsfähigkeit (Wertung, `erstesVerfahrenZaehlt`). Für Regelungen nach der EuGVVO II (Art 19) gilt das Modell nicht.
* **Gegenteiliges Begehren (§ 233 Abs 1 Satz 2):** Der Text nennt Klagen „wegen des nämlichen Anspruches“; OGH RS0109015 und RS0123717 erfassen auch das begriffliche Gegenteil und gegenteilige Parteirollen. Das Modell zählt diese als identisch (`anspruchIdentisch`), ohne zu entscheiden, wo die Grenze liegt.

## Befunde

* **Beginn und Dauer (`streitanhaengigkeit_beispiele`, `fristwahrung_beispiele`, `neuer_anspruch_beispiele`, `schriftsatz_unerheblich`):** Die Streitanhängigkeit beginnt mit der Zustellung und dauert bis zur rechtskräftigen Beendigung; für Fristen genügt die Überreichung bei Gericht; ein neu erhobener Anspruch wird mit dem Vortrag in der mündlichen Verhandlung streitanhängig, nicht mit einem zugestellten Schriftsatz.
* **Wirkung (`sperrwirkung_beispiele`, `zurueckweisung_beispiele`, `zurueckweisung_ohne_antrag`, `zurueckweisung_monoton`, `auslandsverfahren_beispiele`, `auslandsverfahren_monoton`, `inland_ohne_anerkennung`, `anspruch_beispiele`, `teilklage_beispiele`, `bindung_beispiele`):** Ein zweiter Rechtsstreit über denselben Anspruch ist verboten; die zweite Klage ist auf Antrag oder von Amts wegen zurückzuweisen, wenn Parteien und Ansprüche identisch sind; ein ausländisches Verfahren zählt nur bei Anerkennungsfähigkeit; bei Teilklage ist nur der eingeklagte Teil erfasst.
* **Widerklage (`widerklage_beispiele`):** Nach dem Eintritt der Streitanhängigkeit ist die Widerklage bis zum Schluss der mündlichen Verhandlung erster Instanz möglich, wenn der Gerichtsstand der Widerklage gegeben ist.
* **Veräußerung (`veraeusserung_beispiele`, `veraeusserung_wertung_monoton`, `veraeusserung_erfasst_beispiele`, `massgebender_tag`, `veraeusserung_art_unerheblich`, `erwerber_beispiele`, `zeitpunkt_beispiele`, `rechtskraft_beispiele`, `verfahrensart_beispiele`):** Die Veräußerung nach der Streitanhängigkeit hat auf den Prozess keinen Einfluss; der Erwerber tritt nur mit Zustimmung des Gegners ein; bei Liegenschaften zählt die Einverleibung; die Rechtskraft wirkt für und gegen den Einzelrechtsnachfolger; im Außerstreitverfahren gilt § 234 nicht.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; „kann nur, wenn“ ist eine notwendige Bedingung, „hat die Wirkung“ ist hinreichend (`Ausgang.ausWertung`).
* „Nicht berechtigt, ohne Zustimmung“ (§ 234 Satz 2, `eintrittErwerber`) ist wie „darf erst, wenn“ eine notwendige Bedingung: Ohne Zustimmung ausgeschlossen, mit Zustimmung nicht geregelt (nicht `besteht`).
* In `rechtskraftWirktAufNachfolger` ist die Bedingung, dass die Rechtsnachfolge nach der Streitanhängigkeit eintritt, ein Zusatz des Modells: Sie steht weder in OGH RS0111150 noch in RS0111151 (dort nur: kein Anspruchswechsel), ist aber nach § 234 (Veräußerung während des Prozesses) plausibel; ohne sie regelt das Modell nichts (`nichtGeregelt`).
* Tage sind `Tag = Nat` (`AVG.Fristen`); die Fristberechnung selbst kommt aus dem Modul zur Klage.

## Mutationstest

`tools/mutiere.py`: 54 Mutanten, 54 gültig, 54 getötet, 0 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (9 von 24): `zurueckweisung_monoton`, `auslandsverfahren_monoton`, `veraeusserung_wertung_monoton` (allgemeine Monotoniesätze), `schriftsatz_unerheblich`, `zurueckweisung_ohne_antrag`, `inland_ohne_anerkennung`, `veraeusserung_art_unerheblich` (Aussagesätze über ignorierte Parameter, `rfl`), `massgebender_tag` und `verfahrensart_beispiele` (Handmutanten brechen sie). Zunächst überlebte die Negation in `veraeusserungErfasst`; `veraeusserung_erfasst_beispiele` bindet sie jetzt. Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert und von Sätzen des Moduls gebrochen: `massgebenderTagLiegenschaft` (`massgebender_tag`), `prozessLaeuftUnveraendert` (`veraeusserung_beispiele`), `paragraph234Anwendbar` (`verfahrensart_beispiele`).

**Nachtrag nach dem Review:** `eintrittErwerber` (jetzt `nichtGeregelt` bei Zustimmung) und `rechtskraftWirktAufNachfolger` neu mutiert: 6 Mutanten, 6 gültig, 6 getötet, 0 überlebt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 232, 233, 234 ZPO, OGH RS0039482, RS0039347, RS0011254, RS0109183 | `streitanhaengigkeit_beispiele`, `zurueckweisung_beispiele`, `veraeusserung_beispiele`

namespace AustrianLawLean.ZPO.Streitanhaengigkeit232

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Beginn der Streitanhängigkeit (§ 232) -/

/-- Besteht die Streitanhängigkeit? Sie wird durch die Zustellung der Klageschrift an den Beklagten begründet (nicht durch die Einbringung; OGH RS0132837: erst nach der Vorprüfung) und dauert bis zur rechtskräftigen Beendigung des Rechtsstreits, gleich ob durch Sachurteil, Zurückweisung oder aus einem anderen formellen Grund (OGH RS0039482, RS0005087).
    Besteht sie (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p232/abs1/satz1 -/
def streitanhaengigkeit (zugestellt rechtskraeftigBeendet : Bool) : Ausgang :=
  if zugestellt && !rechtskraeftigBeendet then .besteht else .ausgeschlossen

/-- Genügt die Überreichung der Klage bei Gericht zur Wahrung oder Unterbrechung einer Frist? Ja (`besteht`), wenn nichts anderes vorgeschrieben ist und die Überreichung nicht nach dem Fristende liegt; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p232/abs1/satz2 -/
def fristwahrungDurchUeberreichung (andersVorgeschrieben : Bool) (ueberreicht fristende : Tag) : Ausgang :=
  if !andersVorgeschrieben && ueberreicht ≤ fristende then .besteht else .nichtGeregelt

/-- Ist ein im Lauf des Prozesses erhobener Anspruch am Tag `t` streitanhängig? Ja (`besteht`), wenn er in der mündlichen Verhandlung bis einschließlich `t` geltend gemacht wurde; sonst nicht (`ausgeschlossen`). Ein dem Gegner zugestellter Schriftsatz begründet die Streitanhängigkeit nicht (OGH RS0050070; `schriftsatz_unerheblich`).
    * @key p232/abs2 -/
def neuerAnspruchStreitanhaengig (vortragInVerhandlung : Option Tag) (_schriftsatzZugestellt : Option Tag) (t : Tag) : Ausgang :=
  match vortragInVerhandlung with
  | some v => if v ≤ t then .besteht else .ausgeschlossen
  | none => .ausgeschlossen

/-! ## Wirkung der Streitanhängigkeit (§ 233) -/

/-- Wo das erste Verfahren geführt wird. -/
inductive Verfahrensort where
  | inland
  | ausland
  deriving DecidableEq, Repr

/-- Zählt das erste Verfahren als Streitanhängigkeit? Es muss anhängig sein (im Ausland nach der ausländischen lex fori, OGH RS0123716); ein ausländisches Verfahren zählt nur, wenn das zu erwartende Urteil im Inland anerkennungsfähig wäre (Wertung `anerkennungsfaehig`; OGH RS0120264). Im Inland ist die Wertung ohne Bedeutung (`inland_ohne_anerkennung`). -/
def erstesVerfahrenZaehlt (ort : Verfahrensort) (anhaengig : Bool) (anerkennungsfaehig : Wertung) : Wertung :=
  if !anhaengig then Wertung.nein
  else match ort with
    | .inland => Wertung.ja
    | .ausland => anerkennungsfaehig

/-- Ist der Anspruch derselbe? Begehren (oder sein begriffliches Gegenteil, auch bei gegenteiliger Parteirolle) und rechtserzeugender Sachverhalt müssen identisch sein; bei nur teilweiser Identität der Tatsachen fehlt die Identität (OGH RS0039347, RS0039366, RS0109015, RS0123717).
    * @key p233/abs1/satz2 -/
def anspruchIdentisch (begehrenGleich begehrenGegenteil sachverhaltIdentisch : Bool) : Bool :=
  (begehrenGleich || begehrenGegenteil) && sachverhaltIdentisch

/-- Erfasst die Streitanhängigkeit den Anspruchsteil? Bei Teilklage nur den eingeklagten Teil (OGH RS0039155; `ausgeschlossen` für den nicht eingeklagten Rest), sonst den ganzen Anspruch (`besteht`).
    * @key p233/abs1/satz1 -/
def teilklageErfasst (nurTeilEingeklagt anspruchsteilEingeklagt : Bool) : Ausgang :=
  if nurTeilEingeklagt && !anspruchsteilEingeklagt then .ausgeschlossen else .besteht

/-- Darf während der Streitanhängigkeit über denselben Anspruch bei demselben oder einem anderen Gericht ein Rechtsstreit durchgeführt werden? Nein (`ausgeschlossen`) bei bestehender Streitanhängigkeit und identischem Anspruch; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p233/abs1/satz1 -/
def zweiterRechtsstreitZulaessig (streitanhaengig anspruchGleich : Bool) : Ausgang :=
  if streitanhaengig && anspruchGleich then .ausgeschlossen else .nichtGeregelt

/-- Ist die zweite Klage zurückzuweisen? Ja (`besteht`), wenn das erste Verfahren als Streitanhängigkeit zählt (Wertung `erstesZaehlt`; ja ergibt `besteht`, offen `offen`, nein `nichtGeregelt`), die zweite Klage nach der ersten angebracht wurde und Parteien und Ansprüche identisch sind (OGH RS0039473); sonst regelt Satz 2 nichts (`nichtGeregelt`).
    Ob auf Antrag oder von Amts wegen, ist ohne Bedeutung (`zurueckweisung_ohne_antrag`).
    * @key p233/abs1/satz2 -/
def zweiteKlageZurueckzuweisen (erstesZaehlt : Wertung) (parteienIdentisch anspruchGleich zweiteNachErster : Bool) (_aufAntrag : Bool) : Ausgang :=
  if parteienIdentisch && anspruchGleich && zweiteNachErster then Ausgang.ausWertung erstesZaehlt else .nichtGeregelt

/-- Bindet die Verneinung der Streitanhängigkeit durch das Berufungsgericht den OGH? Ja (`besteht`), wenn das Berufungsgericht das Prozesshindernis von Amts wegen geprüft und, wenn auch nur in den Gründen, verneint hat (OGH RS0039226); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p233/abs1/satz2 -/
def bindungDesOGH (berufungsgerichtHatVonAmtswegenGeprueftUndVerneint : Bool) : Ausgang :=
  if berufungsgerichtHatVonAmtswegenGeprueftUndVerneint then .besteht else .nichtGeregelt

/-- Kann der Beklagte eine Widerklage anbringen? Nach dem Eintritt der Streitanhängigkeit (davor regelt Abs 2 nichts: `nichtGeregelt`) nur, wenn die sonstigen Bedingungen des Gerichtsstands der Widerklage vorhanden sind und die mündliche Verhandlung erster Instanz nicht geschlossen ist (`besteht`, sonst `ausgeschlossen`).
    * @key p233/abs2 -/
def widerklageZulaessig (streitanhaengigkeitEingetreten gerichtsstandBedingungenErfuellt verhandlungErsterInstanzGeschlossen : Bool) : Ausgang :=
  if !streitanhaengigkeitEingetreten then .nichtGeregelt
  else if gerichtsstandBedingungenErfuellt && !verhandlungErsterInstanzGeschlossen then .besteht else .ausgeschlossen

/-! ## Veräußerung der Streitsache (§ 234) -/

/-- Liegt die Veräußerung nach dem Eintritt der Streitanhängigkeit? Davor nein, danach ja, am selben Tag offen (der Text sagt nichts).
    * @key p234/t1/satz1 -/
def veraeusserungNachStreitanhaengigkeit (beginn aktTag : Tag) : Wertung :=
  if aktTag < beginn then Wertung.nein else if beginn < aktTag then Wertung.ja else Wertung.offen

/-- Der für die Veräußerung einer Liegenschaft maßgebende Tag ist der Tag der Einverleibung des Eigentums des Käufers, nicht der Kaufvertrag und nicht die Anmerkung der Rangordnung (OGH RS0011254).
    * @key p234/t1/satz1 -/
def massgebenderTagLiegenschaft (_kaufvertrag _rangordnung einverleibung : Tag) : Tag := einverleibung

/-- Ist die Übertragung eine Veräußerung im Sinn des § 234? Jede Übertragung der Sache oder Forderung, entgeltlich oder unentgeltlich, freiwillig oder zwangsweise (OGH RS0039282, RS0039231); Entgelt und Freiwilligkeit sind ohne Bedeutung.
    * @key p234/t1/satz1 -/
def veraeusserungErfasst (_entgeltlich _freiwillig uebertragung : Bool) : Bool := uebertragung

/-- Läuft der Prozess unverändert weiter? Ja (`besteht`), wenn die Veräußerung nach der Streitanhängigkeit liegt (Wertung; ja `besteht`, offen `offen`); davor regelt Satz 1 nichts (`nichtGeregelt`). Die Veräußerung ist materiellrechtlich wirksam (OGH RS0039314); in der Sache ist zu entscheiden, als wäre sie nicht erfolgt (OGH RS0039242).
    * @key p234/t1/satz1 -/
def prozessLaeuftUnveraendert (nachStreitanhaengigkeit : Wertung) : Ausgang := Ausgang.ausWertung nachStreitanhaengigkeit

/-- Ist der Erwerber berechtigt, als Hauptpartei in den Prozess einzutreten? Der Text sagt „nicht berechtigt, ohne Zustimmung des Gegners“, nennt also nur eine notwendige Bedingung: Ohne Zustimmung ist er nicht berechtigt (`ausgeschlossen`);
    mit Zustimmung sagt der Satz nicht, dass er berechtigt ist, und regelt Weiteres nicht (`nichtGeregelt`, nicht `besteht`).
    * @key p234/t1/satz2 -/
def eintrittErwerber (zustimmungGegner : Bool) : Ausgang :=
  if zustimmungGegner then .nichtGeregelt else .ausgeschlossen

/-- Die Entscheidungsgrundlagen, für die der maßgebende Zeitpunkt verschieden ist. -/
inductive Entscheidungsgrundlage where
  | aktivlegitimation
  | passivlegitimation
  | sonstige
  deriving DecidableEq, Repr

/-- Die Zeitpunkte. -/
inductive Zeitpunktart where
  /-- Der Eintritt der Streitanhängigkeit. -/
  | streitanhaengigkeit
  /-- Der Schluss der Verhandlung der Tatsacheninstanz. -/
  | verhandlungsschluss
  deriving DecidableEq, Repr

/-- Welcher Zeitpunkt ist maßgebend? Für die Aktiv- und Passivlegitimation der Zeitpunkt der Streitanhängigkeit, für die übrigen Entscheidungsgrundlagen der Schluss der Verhandlung der Tatsacheninstanz (OGH RS0109183; Irrelevanztheorie).
    * @key p234/t1/satz1 -/
def massgebenderZeitpunkt : Entscheidungsgrundlage → Zeitpunktart
  | .aktivlegitimation => .streitanhaengigkeit
  | .passivlegitimation => .streitanhaengigkeit
  | .sonstige => .verhandlungsschluss

/-- Wirkt die Rechtskraft für und gegen den Einzelrechtsnachfolger? Ja (`besteht`), wenn die Rechtsnachfolge den Anspruch nicht ändert (OGH RS0111150: die Erstreckung ist „eine Funktion des Rechtsübergangs an sich“; RS0111151: Voraussetzung ist, dass die Rechtsnachfolge nicht zugleich eine Anspruchsänderung bewirkte).
    Die Bedingung, dass die Rechtsnachfolge nach der Streitanhängigkeit eintritt, steht in keinem der beiden Rechtssätze; sie ist ein **Zusatz des Modells**, weil § 234 die Veräußerung während des Prozesses regelt (siehe Annahmen). Sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p234/t1/satz1 -/
def rechtskraftWirktAufNachfolger (rechtsnachfolgeNachStreitanhaengigkeit anspruchBleibtIdentisch : Bool) : Ausgang :=
  if rechtsnachfolgeNachStreitanhaengigkeit && anspruchBleibtIdentisch then .besteht else .nichtGeregelt

/-- Die Verfahrensarten. -/
inductive Verfahrensart where
  | streitig
  | ausserstreit
  deriving DecidableEq, Repr

/-- Gilt § 234 im Verfahren? Im streitigen Verfahren ja (`besteht`), im Außerstreitverfahren nicht (`ausgeschlossen`; OGH RS0005764: ein Wechsel in der Parteistellung vor Schluss des Verfahrens erster Instanz ist zu beachten).
    * @key p234/t1/satz2 -/
def paragraph234Anwendbar : Verfahrensart → Ausgang
  | .streitig => .besteht
  | .ausserstreit => .ausgeschlossen

/-! ## Sätze -/

theorem streitanhaengigkeit_beispiele :
    streitanhaengigkeit true false = .besteht ∧ streitanhaengigkeit false false = .ausgeschlossen ∧
    streitanhaengigkeit true true = .ausgeschlossen ∧ streitanhaengigkeit false true = .ausgeschlossen := by
  decide

theorem fristwahrung_beispiele :
    fristwahrungDurchUeberreichung false (tagNr 2026 12 14) (tagNr 2026 12 14) = .besteht ∧
    fristwahrungDurchUeberreichung false (tagNr 2026 12 15) (tagNr 2026 12 14) = .nichtGeregelt ∧
    fristwahrungDurchUeberreichung true (tagNr 2026 12 10) (tagNr 2026 12 14) = .nichtGeregelt := by
  decide +kernel

theorem neuer_anspruch_beispiele :
    neuerAnspruchStreitanhaengig (some (tagNr 2026 12 14)) none (tagNr 2026 12 14) = .besteht ∧
    neuerAnspruchStreitanhaengig (some (tagNr 2026 12 14)) none (tagNr 2026 12 13) = .ausgeschlossen ∧
    neuerAnspruchStreitanhaengig none (some (tagNr 2026 12 1)) (tagNr 2026 12 14) = .ausgeschlossen := by
  decide +kernel

/-- Ein zugestellter Schriftsatz ändert nichts am Eintritt der Streitanhängigkeit des neuen Anspruchs (OGH RS0050070). -/
theorem schriftsatz_unerheblich (v s s' : Option Tag) (t : Tag) :
    neuerAnspruchStreitanhaengig v s t = neuerAnspruchStreitanhaengig v s' t := rfl

theorem sperrwirkung_beispiele :
    zweiterRechtsstreitZulaessig true true = .ausgeschlossen ∧ zweiterRechtsstreitZulaessig true false = .nichtGeregelt ∧
    zweiterRechtsstreitZulaessig false true = .nichtGeregelt := by
  decide

theorem zurueckweisung_beispiele :
    zweiteKlageZurueckzuweisen .ja true true true false = .besteht ∧ zweiteKlageZurueckzuweisen .offen true true true false = .offen ∧
    zweiteKlageZurueckzuweisen .nein true true true false = .nichtGeregelt ∧ zweiteKlageZurueckzuweisen .ja false true true false = .nichtGeregelt ∧
    zweiteKlageZurueckzuweisen .ja true false true false = .nichtGeregelt ∧ zweiteKlageZurueckzuweisen .ja true true false false = .nichtGeregelt := by
  decide

/-- Die Zurückweisung gilt auf Antrag wie von Amts wegen. -/
theorem zurueckweisung_ohne_antrag (w : Wertung) (p a n : Bool) :
    zweiteKlageZurueckzuweisen w p a n true = zweiteKlageZurueckzuweisen w p a n false := rfl

theorem zurueckweisung_monoton (p a n b : Bool) : Monoton (fun w => zweiteKlageZurueckzuweisen w p a n b) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases p <;> cases a <;> cases n <;> (try cases y) <;>
    simp [zweiteKlageZurueckzuweisen, Ausgang.ausWertung]

theorem auslandsverfahren_beispiele :
    erstesVerfahrenZaehlt .inland true .offen = .ja ∧ erstesVerfahrenZaehlt .ausland true .ja = .ja ∧
    erstesVerfahrenZaehlt .ausland true .nein = .nein ∧ erstesVerfahrenZaehlt .ausland true .offen = .offen ∧
    erstesVerfahrenZaehlt .ausland false .ja = .nein ∧ erstesVerfahrenZaehlt .inland false .ja = .nein := by
  decide

/-- Im Inland ist die Anerkennungsfähigkeit ohne Bedeutung. -/
theorem inland_ohne_anerkennung (h : Bool) (a b : Wertung) :
    erstesVerfahrenZaehlt .inland h a = erstesVerfahrenZaehlt .inland h b := by
  cases h <;> rfl

theorem auslandsverfahren_monoton (h : Bool) : Monoton (fun a => erstesVerfahrenZaehlt .ausland h a) := by
  intro x y hxy
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases hxy with hxy | hxy <;> subst hxy <;> cases h <;> (try cases y) <;> simp [erstesVerfahrenZaehlt]

theorem anspruch_beispiele :
    anspruchIdentisch true false true = true ∧ anspruchIdentisch false true true = true ∧ anspruchIdentisch true false false = false ∧
    anspruchIdentisch false false true = false := by
  decide

theorem teilklage_beispiele :
    teilklageErfasst true true = .besteht ∧ teilklageErfasst true false = .ausgeschlossen ∧ teilklageErfasst false false = .besteht := by
  decide

theorem bindung_beispiele :
    bindungDesOGH true = .besteht ∧ bindungDesOGH false = .nichtGeregelt := by
  decide

theorem widerklage_beispiele :
    widerklageZulaessig true true false = .besteht ∧ widerklageZulaessig true true true = .ausgeschlossen ∧
    widerklageZulaessig true false false = .ausgeschlossen ∧ widerklageZulaessig false true false = .nichtGeregelt := by
  decide

theorem veraeusserung_beispiele :
    veraeusserungNachStreitanhaengigkeit (tagNr 2026 12 14) (tagNr 2026 12 15) = .ja ∧
    veraeusserungNachStreitanhaengigkeit (tagNr 2026 12 14) (tagNr 2026 12 13) = .nein ∧
    veraeusserungNachStreitanhaengigkeit (tagNr 2026 12 14) (tagNr 2026 12 14) = .offen ∧
    prozessLaeuftUnveraendert .ja = .besteht ∧ prozessLaeuftUnveraendert .nein = .nichtGeregelt ∧ prozessLaeuftUnveraendert .offen = .offen := by
  decide +kernel

theorem veraeusserung_wertung_monoton : Monoton prozessLaeuftUnveraendert := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> (try cases y) <;> simp [prozessLaeuftUnveraendert, Ausgang.ausWertung]

/-- Maßgebend ist allein die Einverleibung, Kaufvertrag und Rangordnung ändern nichts (OGH RS0011254). -/
theorem massgebender_tag (k k' r r' e : Tag) : massgebenderTagLiegenschaft k r e = massgebenderTagLiegenschaft k' r' e := rfl

theorem veraeusserung_erfasst_beispiele :
    veraeusserungErfasst true true true = true ∧ veraeusserungErfasst false false true = true ∧
    veraeusserungErfasst true false false = false ∧ veraeusserungErfasst false true false = false := by
  decide

/-- Ob entgeltlich oder unentgeltlich, freiwillig oder zwangsweise übertragen wird, ändert nichts (OGH RS0039282). -/
theorem veraeusserung_art_unerheblich (e f e' f' u : Bool) : veraeusserungErfasst e f u = veraeusserungErfasst e' f' u := rfl

theorem erwerber_beispiele :
    eintrittErwerber true = .nichtGeregelt ∧ eintrittErwerber false = .ausgeschlossen := by
  decide

theorem zeitpunkt_beispiele :
    massgebenderZeitpunkt .aktivlegitimation = .streitanhaengigkeit ∧ massgebenderZeitpunkt .passivlegitimation = .streitanhaengigkeit ∧
    massgebenderZeitpunkt .sonstige = .verhandlungsschluss := by
  decide

theorem rechtskraft_beispiele :
    rechtskraftWirktAufNachfolger true true = .besteht ∧ rechtskraftWirktAufNachfolger true false = .nichtGeregelt ∧
    rechtskraftWirktAufNachfolger false true = .nichtGeregelt := by
  decide

theorem verfahrensart_beispiele :
    paragraph234Anwendbar .streitig = .besteht ∧ paragraph234Anwendbar .ausserstreit = .ausgeschlossen := by
  decide

end AustrianLawLean.ZPO.Streitanhaengigkeit232
