import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen

/-!
# Unabhängigkeit des Abschlussprüfers: Befangenheit, Ausschluss, Netzwerk, Tätigkeitsverbot (§§ 271, 271a, 271b, 271c, 271d, 271e UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 271 (`NOR40275575`), § 271a (`NOR40275576`), § 271b (`NOR40098018`), § 271c (`NOR40181535`), § 271d (`NOR40275587`), § 271e (`NOR40275588`).

Vierter Abschnitt, Erster Titel, zweiter Teil. Modelliert sind die Ausschlussgründe des § 271 Abs 2 und 3 je Grund, die Folge (ausgeschlossen, befangen, nicht geregelt, offen), die zusätzlichen Gründe bei fünffach großen Gesellschaften
(§ 271a), die Folgen im Netzwerk (§ 271b), das befristete Tätigkeitsverbot (§ 271c) und die verbotenen Nichtprüfungsleistungen (§ 271d). Wiederverwendet sind `Rechnungslegung.klasse` und `Merkmale` für „fünffach groß“, `RechnungslegungFristen`
für die Rückrechnung von 24 Monaten (Z 2) und `rechtzeitigBis` für die Jahresfristen, sowie der Baustein `RechnungslegungBausteine.befugnis`; keine eigene Rückrechnung.

Zitate:
* **§ 271 UGB:**
  * § 271 Abs 1: „Ein Wirtschaftsprüfer darf die Abschlussprüfung nicht durchführen, wenn während des zu prüfenden Geschäftsjahres oder bis zur Abgabe des Bestätigungsvermerks Gründe, insbesondere Beziehungen geschäftlicher, finanzieller oder persönlicher Art, vorliegen, nach denen die Besorgnis der Befangenheit besteht.“
  * § 271 Abs 2 Satz 1: „Ein Wirtschaftsprüfer ist als Abschlussprüfer ausgeschlossen, wenn er während des zu prüfenden Geschäftsjahres oder bis zur Abgabe des Bestätigungsvermerks“
  * § 271 Abs 2 Z 1: „Anteile an der zu prüfenden Gesellschaft oder an einem Unternehmen besitzt, das mit dieser Gesellschaft verbunden ist oder an dieser mindestens 20 von Hundert der Anteile besitzt, oder auf Erwerb, Verwaltung und Veräußerung derartiger Anteile maßgeblichen Einfluss hat;“
  * § 271 Abs 2 Z 2: „gesetzlicher Vertreter oder Mitglied des Aufsichtsrats oder Arbeitnehmer der zu prüfenden Gesellschaft oder eines Unternehmens ist, das mit dieser Gesellschaft verbunden ist oder an dieser mindestens 20 von Hundert der Anteile besitzt, oder diese Tatbestände innerhalb von 24 Monaten vor dem Beginn des zu prüfenden Geschäftsjahrs erfüllt hat;“
  * § 271 Abs 2 Z 3: „über keine dem Umfang der Prüfung (Abschlussprüfung oder Prüfung der Nachhaltigkeitsberichterstattung) entsprechende Eintragung im Register gemäß § 52 Abschlussprüfer-Aufsichtsgesetz – APAG, BGBl. I Nr. 83/2016, verfügt;“
  * § 271 Abs 2 Z 4 Satz 1: „bei der zu prüfenden Gesellschaft oder für die zu prüfende Gesellschaft“
  * § 271 Abs 2 Z 4 lit a: „bei der Führung der Bücher oder der Aufstellung des zu prüfenden Jahresabschlusses über die Prüfungstätigkeit hinaus mitgewirkt hat,“
  * § 271 Abs 2 Z 4 lit b: „bei der internen Revision mitgewirkt hat,“
  * § 271 Abs 2 Z 4 lit c: „Managementaufgaben übernommen hat oder in das Treffen von Entscheidungen, insbesondere über die Auswahl der gesetzlichen Vertreter oder der im Bereich der Rechnungslegung leitenden Angestellten, einbezogen war,“
  * § 271 Abs 2 Z 4 lit d: „Bewertungsleistungen oder versicherungsmathematische Dienstleistungen erbracht hat, die sich auf den zu prüfenden Jahresabschluss nicht nur unwesentlich auswirken;“
  * § 271 Abs 2 Z 5: „gesetzlicher Vertreter, Mitglied des Aufsichtsrats oder Gesellschafter einer juristischen Person oder einer Personengesellschaft, Arbeitnehmer einer natürlichen oder juristischen Person oder einer Personengesellschaft ist, sofern die natürliche oder juristische Person, die Personengesellschaft oder einer ihrer Gesellschafter gemäß Z 4 nicht Abschlussprüfer der zu prüfenden Gesellschaft sein darf;“
  * § 271 Abs 2 Z 6: „bei der Prüfung eine Person beschäftigt, die gemäß Z 1, 2, 4 oder 5 nicht Abschlussprüfer sein darf;“
  * § 271 Abs 2 Z 7: „in den letzten fünf Jahren jeweils mindestens 30 von Hundert der Gesamteinnahmen aus seiner beruflichen Tätigkeit aus der Prüfung und Beratung der zu prüfenden Gesellschaft oder von mit dieser verbundenen Unternehmen oder von Unternehmen, an denen die zu prüfende Gesellschaft mindestens 20 von Hundert der Anteile besitzt, bezogen hat, wenn dies auch im laufenden Geschäftsjahr zu erwarten ist.“
  * § 271 Abs 3: „Ein Wirtschaftsprüfer ist als Abschlussprüfer ferner ausgeschlossen, wenn er seinen Beruf zusammen mit einer gemäß Abs. 2 Z 1, 2, 4, 5, 6 oder 7 ausgeschlossenen Person ausübt oder gemeinsam mit dieser im Rahmen gemeinsamer Berufsausübung die Voraussetzung des Abs. 2 Z 7 erfüllt.“
  * § 271 Abs 4 Satz 1: „Eine Wirtschaftsprüfungsgesellschaft gilt bei der Abschlussprüfung als befangen, wenn der den Bestätigungsvermerk unterzeichnende Wirtschaftsprüfer oder eine für ihn tätige Person, die eine maßgeblich leitende Funktion bei der Prüfung ausübt, nach Abs. 1 befangen ist.“
  * § 271 Abs 4 Satz 2: „Eine Wirtschaftsprüfungsgesellschaft ist von der Abschlussprüfung ausgeschlossen, wenn sie selbst, einer ihrer gesetzlichen Vertreter, ein Gesellschafter, ein mit ihr verbundenes Unternehmen oder eine von ihr bei der Prüfung beschäftigte Person nach Abs. 2 Z 1, 2, 4, 5, 6 oder 7 ausgeschlossen ist, oder einer ihrer Gesellschafter an einer ausgeschlossenen Gesellschaft beteiligt ist, oder jemand, der zumindest mittelbar an der Wirtschaftsprüfungsgesellschaft beteiligt ist, auch an einer ausgeschlossenen Gesellschaft mit mehr als fünf von Hundert zumindest mittelbar beteiligt ist.“
  * § 271 Abs 4 Satz 3: „Eine Wirtschaftsprüfungsgesellschaft ist ferner ausgeschlossen, wenn sie über keine dem Umfang der Prüfung (Abschlussprüfung oder Prüfung der Nachhaltigkeitsberichterstattung) entsprechende Eintragung im Register gemäß § 52 APAG verfügt.“
  * § 271 Abs 5: „Die Anforderungen der Abs. 1 bis 4 gelten auch für die Prüfung der Nachhaltigkeitsberichterstattung und sind mit der Maßgabe anzuwenden, dass statt auf den Bestätigungsvermerk auf den Zusicherungsvermerk Bezug zu nehmen ist. Abs. 1 bis 4 sind auch auf Konzernabschlussprüfer anzuwenden.“
  * § 271 Abs 6 Satz 1: „Weiß der Abschlussprüfer, dass er ausgeschlossen oder befangen ist, so gebührt ihm für dennoch erbrachte Leistungen kein Entgelt.“
  * § 271 Abs 6 Satz 2: „Dies gilt auch, wenn er seine Ausgeschlossenheit erkennen hätte müssen oder wenn er grob fahrlässig seine Befangenheit nicht erkannt hat.“
* **§ 271a UGB:**
  * § 271a Abs 1 Satz 1: „Ein Wirtschaftsprüfer ist von der Abschlussprüfung einer großen Gesellschaft, bei der das Fünffache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft (§ 221 Abs. 3 erster Satz in Verbindung mit Abs. 4 bis 6) überschritten wird, neben den in § 271 Abs. 2 genannten Gründen ausgeschlossen, wenn er“
  * § 271a Abs 1 Z 1: „in den letzten fünf Jahren jeweils mindestens 15 von Hundert der Gesamteinnahmen aus seiner beruflichen Tätigkeit aus der Prüfung und Beratung der zu prüfenden Gesellschaft oder von mit dieser verbundenen Unternehmen oder von Unternehmen, an denen die zu prüfende Gesellschaft mindestens 20 von Hundert der Anteile besitzt, bezogen hat, wenn dies auch im laufenden Geschäftsjahr zu erwarten ist;“
  * § 271a Abs 1 Z 2: „in dem zu prüfenden Geschäftsjahr über die Prüfungstätigkeit hinaus für die zu prüfende Gesellschaft Rechts- oder Steuerberatungsleistungen erbracht hat, die über das Aufzeigen von Gestaltungsalternativen hinausgehen und die sich auf den Jahresabschluss nicht nur unwesentlich auswirken;“
  * § 271a Abs 1 Z 3: „in dem zu prüfenden Geschäftsjahr für die zu prüfende Gesellschaft bei der Entwicklung, Installation und Einführung von Rechnungslegungsinformationssystemen mitgewirkt hat;“
  * § 271a Abs 1 Z 4: „einen Bestätigungsvermerk gemäß § 274 über die Prüfung des Jahresabschlusses der Gesellschaft bereits in sieben Fällen gezeichnet hat; dies gilt nicht nach einer Unterbrechung der Prüfungstätigkeit für zumindest drei aufeinander folgende Geschäftsjahre.“
  * § 271a Abs 2: „Ein Wirtschaftsprüfer ist von der Abschlussprüfung einer in Abs. 1 genannten Gesellschaft neben den in § 271 Abs. 2 und 3 genannten Gründen ferner ausgeschlossen, wenn er seinen Beruf zusammen mit einer gemäß Abs. 1 Z 2 oder 3 ausgeschlossenen Person ausübt oder gemeinsam mit dieser im Rahmen gemeinsamer Berufsausübung die Voraussetzung des Abs. 1 Z 1 erfüllt.“
  * § 271a Abs 3: „Eine Wirtschaftsprüfungsgesellschaft ist von der Abschlussprüfung einer in Abs. 1 genannten Gesellschaft neben den in § 271 Abs. 4 genannten Gründen ausgeschlossen, wenn sie selbst, einer ihrer gesetzlichen Vertreter, ein Gesellschafter, ein mit ihr verbundenes Unternehmen oder eine von ihr bei der Prüfung beschäftigte Person nach Abs. 1 ausgeschlossen ist, oder einer ihrer Gesellschafter an einer ausgeschlossenen Gesellschaft beteiligt ist, oder jemand, der zumindest mittelbar an der Wirtschaftsprüfungsgesellschaft beteiligt ist, auch an einer ausgeschlossenen Gesellschaft mit mehr als fünf von Hundert zumindest mittelbar beteiligt ist. Abs. 1 Z 4 findet dabei mit der Maßgabe Anwendung, dass von der Prüfung der den Bestätigungsvermerk unterzeichnende Wirtschaftsprüfer nach Abs. 1 Z 4 ausgeschlossen wäre; dies gilt sinngemäß für eine für ihn tätige Person, die eine maßgeblich leitende Funktion bei der Prüfung ausübt.“
  * § 271a Abs 4 Satz 1: „Die Abs. 1 bis 3 sind auf den Konzernabschlussprüfer sinngemäß anzuwenden.“
  * § 271a Abs 4 Satz 2: „Ausgeschlossen sind darüber hinaus Personen, die gemäß Abs. 1 Z 4 von der Prüfung eines bedeutenden verbundenen Unternehmens ausgeschlossen sind, sowie Wirtschaftsprüfungsgesellschaften, die gemäß Abs. 3 in Verbindung mit Abs. 1 Z 4 von der Prüfung eines bedeutenden verbundenen Unternehmens ausgeschlossen sind.“
  * § 271a Abs 5: „Abweichend von Abs. 1 bis 4 ist ein Wirtschaftsprüfer oder eine Wirtschaftsprüfungsgesellschaft von der Abschlussprüfung einer Gesellschaft von öffentlichem Interesse nach den in § 271 Abs. 2 genannten Gründen ausgeschlossen, sofern sich nicht aus der Verordnung (EU) Nr. 537/2014 oder den Abs. 6 und Abs. 7 anderes ergibt.“
  * § 271a Abs 6 Satz 1: „Abweichend von Art. 5 Abs. 1 Unterabs.“
  * § 271a Abs 6 Satz 2: „2 der Verordnung (EU) Nr. 537/2014 darf der Abschlussprüfer in Gesellschaften im Sinn des § 189a Z 1 lit. a und lit. d Steuerberatungsleistungen gemäß Art. 5 Abs. 1 Unterabs.“
  * § 271a Abs 6 Satz 3: „2 lit. a (i) und (iv) bis (vii) Verordnung (EU) Nr. 537/2014 oder Bewertungsleistungen gemäß Art. 5 Abs. 1 Unterabs.“
  * § 271a Abs 6 Satz 4: „2 lit. f Verordnung (EU) Nr. 537/2014 erbringen, wenn“
  * § 271a Abs 6 Z 1: „diese Leistungen in dem Geschäftsjahr, für dessen Schluss der zu prüfende Jahresabschluss aufzustellen ist, einzeln oder zusammen keine direkten oder nur unwesentliche Auswirkungen auf die geprüften Abschlüsse haben,“
  * § 271a Abs 6 Z 2: „der Prüfungsausschuss diese Leistungen unter Bedachtnahme auf die Unabhängigkeit des Abschlussprüfers und die angewendeten Schutzmaßnahmen genehmigt und“
  * § 271a Abs 6 Z 3: „der Abschlussprüfer die Auswirkungen dieser Leistungen auf den zu prüfenden Jahresabschluss im zusätzlichen Bericht an den Prüfungsausschuss darstellt und erläutert.“
  * § 271a Abs 7 Satz 1: „Die Abschlussprüferaufsichtsbehörde kann den Abschlussprüfer einer Gesellschaft im Sinn des § 189a Z 1 lit. a und lit. d auf dessen Antrag ausnahmsweise und unter Bedachtnahme auf seine weiter bestehende Unabhängigkeit von den Anforderungen des Art. 4 Abs. 2 Unterabs.“
  * § 271a Abs 7 Satz 2: „1 der Verordnung (EU) Nr. 537/2014 für höchstens zwei Geschäftsjahre ausnehmen.“
  * § 271a Abs 7 Satz 3: „Der weitere Zeitraum gemäß Art. 4 Abs. 3 Unterabs.“
  * § 271a Abs 7 Satz 4: „2 der Verordnung (EU) Nr. 537/2014 darf ein Jahr nicht überschreiten.“
* **§ 271b UGB:**
  * § 271b Abs 1: „Ein Netzwerk liegt vor, wenn Personen bei ihrer Berufsausübung zur Verfolgung gemeinsamer wirtschaftlicher Interessen für eine gewisse Dauer zusammenwirken.“
  * § 271b Abs 2 Satz 1: „Ein Abschlussprüfer ist befangen, wenn bei einem Mitglied seines Netzwerks die Voraussetzungen des § 271 Abs. 1, Abs. 2 Z 1, 2, 5 oder 6, oder des § 271a Abs. 1 Z 3 vorliegen, sofern nicht durch Schutzmaßnahmen sichergestellt ist, dass das Netzwerkmitglied auf das Ergebnis der Abschlussprüfung keinen Einfluss nehmen kann.“
  * § 271b Abs 2 Satz 2: „Er ist ausgeschlossen, wenn bei einem Mitglied seines Netzwerks die Voraussetzungen des § 271 Abs. 2 Z 4 oder des § 271a Abs. 1 Z 2 vorliegen.“
  * § 271b Abs 2 Satz 3: „Ist das Netzwerkmitglied keine natürliche Person, so sind § 271 Abs. 4 zweiter Satz und § 271a Abs. 3 sinngemäß anzuwenden.“
  * § 271b Abs 3: „Abs. 2 ist auf den Konzernabschlussprüfer sinngemäß anzuwenden.“
* **§ 271c UGB:**
  * § 271c Abs 1: „Der Abschlussprüfer, der Konzernabschlussprüfer, der Abschlussprüfer eines bedeutenden verbundenen Unternehmens und der den jeweiligen Bestätigungsvermerk unterzeichnende Wirtschaftsprüfer dürfen innerhalb eines Jahres, in einer Gesellschaft von öffentlichem Interesse im Sinn des § 189a Z 1 lit. a und lit. d sowie in einer großen Gesellschaft mit den Merkmalen des § 271a Abs. 1 innerhalb von zwei Jahren nach Zeichnung des Bestätigungsvermerks weder eine Organfunktion noch eine leitende Stellung (§ 80 AktG) einnehmen.“
  * § 271c Abs 1a: „Mitarbeiter und Mitgesellschafter eines Abschlussprüfers sowie alle anderen natürlichen Personen, deren Leistungen der Abschlussprüfer in Anspruch nehmen oder kontrollieren kann, dürfen dann, wenn sie selbst zugelassene Abschlussprüfer sind, innerhalb eines Jahres nach ihrer unmittelbaren Beteiligung an der Abschlussprüfung einer Gesellschaft weder eine Organfunktion noch eine leitende Stellung (§ 80 AktG) in dieser Gesellschaft einnehmen.“
  * § 271c Abs 2 Satz 1: „Wenn eine der in Abs. 1 und Abs. 1a genannten Personen eine Organfunktion einnimmt, gilt sie als nicht bestellt.“
  * § 271c Abs 2 Satz 2: „Ihr gebührt für dennoch erbrachte Leistungen kein Entgelt; das gilt auch für die Einnahme einer leitenden Stellung.“
* **§ 271d UGB:**
  * § 271d Abs 1 Satz 1: „Der Abschlussprüfer, der bei einer Gesellschaft von öffentlichem Interesse die Prüfung der Nachhaltigkeitsberichterstattung durchführt, und jedes Mitglied eines Netzwerks, dem der Abschlussprüfer angehört, dürfen weder direkt noch indirekt für die Gesellschaft, deren Nachhaltigkeitsberichterstattung bestätigt wird, dessen Mutterunternehmen oder die von ihm beherrschten Unternehmen in der EU oder im EWR die in Art. 5 Abs. 1 Unterabs.“
  * § 271d Abs 1 Satz 2: „2 lit. b und c sowie lit. e bis k der Verordnung (EU) Nr. 537/2014 genannten verbotenen Nichtprüfungsleistungen erbringen, und zwar“
  * § 271d Abs 1 Z 1: „innerhalb des Zeitraums zwischen dem Beginn des Zeitraums, der Gegenstand der Prüfung der Nachhaltigkeitsberichterstattung ist, und der Abgabe des Zusicherungsvermerks und“
  * § 271d Abs 1 Z 2 Satz 1: „in Bezug auf die in Art. 5 Abs. 1 Unterabs.“
  * § 271d Abs 1 Z 2 Satz 2: „2 lit. e der Verordnung (EU) Nr. 537/2014 genannten Leistungen innerhalb des Geschäftsjahrs, das dem in Z 1 genannten Zeitraum unmittelbar vorausgeht.“
  * § 271d Abs 2: „Die Erbringung anderer Nichtprüfungsleistungen als die verbotenen Nichtprüfungsleistungen nach Abs. 1 ist nur zulässig, wenn der Prüfungsausschuss nach einer ordnungsgemäßen Beurteilung der Gefährdungen für die Unabhängigkeit und der vom Abschlussprüfer ergriffenen Schutzmaßnahmen seine Zustimmung erteilt hat.“
  * § 271d Abs 3: „Werden nach Abs. 1 oder Abs. 2 verbotene Leistungen dennoch erbracht, gebührt dem betreffenden Abschlussprüfer oder Netzwerkmitglied dafür kein Entgelt.“
* **§ 271e UGB:**
  * § 271e: „Art. 7 der Verordnung (EU) Nr. 537/2014 gilt entsprechend für Abschlussprüfer, die bei Gesellschaften von öffentlichem Interesse Prüfungen der Nachhaltigkeitsberichterstattung durchführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 271 (1 Treffer), § 271a (0 Treffer), § 271b (0 Treffer), § 271c (0 Treffer), § 271d (0 Treffer), § 271e (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 271, OGH **RS0130980** (`ECLI:AT:OGH0002:2016:RS0130980`, 6Ob31/16a; 2016-09-27): »Befangenheit des Wirtschaftsprüfers ist schon dann zu besorgen, wenn bei objektiver Betrachtungsweise auch nur der Anschein einer Abhängigkeit besteht, sodass es nicht darauf ankommt, dass der Prüfer tatsächlich möglicherweise unabhängig ist.« Einordnung: Befangenheit ist schon zu besorgen, wenn bei objektiver Betrachtung der Anschein einer Abhängigkeit besteht; die tatsächliche Unabhängigkeit ist ohne Bedeutung. Modelliert in `besorgnisBefangenheit`: Das Ergebnis hängt nur vom Anschein ab (Satz `unabhaengigkeit_befangenheit_nur_anschein`).

## Spannungen

**Wortlautfragen** (außer dem oben genannten Rechtssatz gibt es zu den Normen selbst keine Rechtsprechung unter „UGB §N“):
* § 271 Abs 2 Z 1 und 2: „mindestens 20 von Hundert der Anteile“ ist als mindestens 200 Promille gelesen (an der Grenze 199 und 200); „verbunden“ ist eine Wertung.
* § 271 Abs 2 Z 2: „innerhalb von 24 Monaten vor dem Beginn des zu prüfenden Geschäftsjahrs“ ist rückgerechnet; an der Klemmgrenze (Monatsende) und bei freien Tagen sind zwei Lesarten möglich (der gerechnete Tag oder der vorangehende Werktag, nie der nächste; `RechnungslegungFristen.fruehesterTag`), das Ergebnis kann `offen` sein. Dass das Rückblickfenster als zurückberechnete Frist mit möglichem vorangehendem Werktag gilt, ist eine Annahme (Analogie zu den Erklärungsfristen; siehe `Grundlagen.Fristende`, Annahme 10, und die Annahmen in `RechnungslegungFristen`).
* § 271 Abs 2 Z 7: „in den letzten fünf Jahren jeweils mindestens 30 von Hundert“ verlangt fünf Jahreswerte; hat man weniger als fünf, ist die Voraussetzung nicht erfüllt (`nein`). „wenn dies auch im laufenden Geschäftsjahr zu erwarten ist“ ist eine Wertung.
* § 271 Abs 4 Satz 2: „einer ihrer Gesellschafter an einer ausgeschlossenen Gesellschaft beteiligt ist“ nennt keine Mindestbeteiligung für den Gesellschafter selbst; nur die mittelbare Beteiligung an der Gesellschaft hat die Schwelle „mehr als fünf von Hundert“ (50 Promille, mehr als).
* § 271 Abs 6 Satz 2: „wenn er seine Ausgeschlossenheit erkennen hätte müssen oder wenn er grob fahrlässig seine Befangenheit nicht erkannt hat“: Das Modell bezieht „erkennen hätte müssen“ nur auf den Ausschluss und „grob fahrlässig“ nur auf die Befangenheit.
* § 271a Abs 1 Satz 1: „das Fünffache eines der in Euro ausgedrückten Größenmerkmale“ sind Bilanzsumme und Umsatzerlöse (nicht die Arbeitnehmerzahl); überschritten heißt über der Grenze (125 000 000 und 250 000 000 Euro). Ob zusätzlich die Größenklasse „groß“ nach § 221 Abs 3 bestehen muss, folgt aus „von der Abschlussprüfung einer großen Gesellschaft“.
* § 271a Abs 1 Z 4: „bereits in sieben Fällen gezeichnet hat“ ist als sieben und mehr gelesen.
* § 271a Abs 5: „Abweichend von Abs. 1 bis 4 …“ ist so gelesen, dass bei Gesellschaften von öffentlichem Interesse die Gründe des Abs 1 nicht gelten (nur § 271 Abs 2 und die Verordnung); die Verordnung (EU) Nr. 537/2014 selbst ist nicht modelliert.
* § 271c Abs 1: „innerhalb eines Jahres … nach Zeichnung des Bestätigungsvermerks“ ist vorwärts mit der Klemmregel des § 902 ABGB gerechnet (`Datum.plusMonate`), der Tag der Zeichnung selbst gehört zum Zeitraum.
* § 271d Abs 1 Z 2: Der Satz „in Bezug auf die in Art. 5 Abs. 1 Unterabs. 2 lit. e … genannten Leistungen innerhalb des Geschäftsjahrs, das dem in Z 1 genannten Zeitraum unmittelbar vorausgeht“ ist als zusätzlicher Zeitraum nur für lit e gelesen; die Sätze sind im RIS-Text nach den Verweisen auf Unterabsätze zerteilt.

## Befunde

* **Praktische Sicht (`pruefverbot`, `netzwerkPruefverbot`, `unabhaengigkeit_pruefverbot_monoton`, `unabhaengigkeit_pruefverbot_beispiele`, `unabhaengigkeit_netzwerk_pruefverbot_beispiele`):** Steht Ausschluss oder Befangenheit fest, darf der Prüfer nicht prüfen, auch wenn die andere Frage offen ist; `folge` allein bliebe dann `offen`, weil sie unterscheidet, welche Folge eintritt. Die Einnahmenanteile (`fuenfJahreMindestens`) prüfen die letzten fünf Einträge (älteste zuerst).
* **Folge (`folge`, `unabhaengigkeit_folge_beispiele`, `unabhaengigkeit_folge_monoton`, `besorgnisBefangenheit`, `unabhaengigkeit_befangenheit_nur_anschein`):** Ausschluss geht vor Befangenheit; ist der Ausschluss offen, bleibt die Folge offen, auch wenn Befangenheit feststeht.
* **Gründe des § 271 Abs 2 (`z1` bis `z7`, `ausgeschlossenEigen`, `unabhaengigkeit_gruende_beispiele`, `unabhaengigkeit_z2_grenzen`, `unabhaengigkeit_z7_grenzen`, `berufsgenosse`, `unabhaengigkeit_berufsgenosse_beispiele`, `gesellschaftBefangen`, `gesellschaftAusgeschlossen`, `unabhaengigkeit_gesellschaft_beispiele`, `anforderungenGelten`, `entgelt`, `unabhaengigkeit_entgelt_beispiele`):** Die Gründe sind je einzeln und beidseitig geprüft (199/200 Promille, 299/300, vier und fünf Jahre, 24-Monats-Grenze). Z 3 (fehlende Eintragung) gilt nicht für den Berufsgenossen.
* **Fünffach groß und § 271a (`fuenffachGross`, `unabhaengigkeit_fuenffach_grenzen`, `a1z1` bis `a1z4`, `gruende271a`, `gruendeAnwendbar`, `unabhaengigkeit_271a_beispiele`, `berufsgenosse271a`, `gesellschaft271a`, `konzernpruefer271a`, `leistungenErlaubt`, `unabhaengigkeit_erlaubt_monoton`, `unabhaengigkeit_erlaubt_beispiele`, `ausnahmeVonBehoerde`, `unabhaengigkeit_ausnahme_beispiele`):** Grenzen 125 000 000 und 250 000 000 Euro; sieben Vermerke, Unterbrechung ab drei Geschäftsjahren; Ausnahme höchstens zwei Geschäftsjahre.
* **Netzwerk (`netzwerk`, `unabhaengigkeit_netzwerk_beispiele`, `netzwerkFolge`, `unabhaengigkeit_netzwerk_monoton`, `unabhaengigkeit_netzwerk_beispiele2`):** Befangenheit entfällt bei wirksamen Schutzmaßnahmen, der Ausschluss nicht.
* **Tätigkeitsverbot (`verbotsjahre`, `verbotenImZeitraum`, `abs1aErfasst`, `giltAlsBestellt`, `entgeltBeiVerbot`, `unabhaengigkeit_verbot_beispiele`):** Ein Jahr, bei öffentlichem Interesse oder fünffach großer Gesellschaft zwei; beidseitig am Tag der Zeichnung und am Fristende.
* **Nichtprüfungsleistungen (`verbotenNachParagraph271d`, `zeitraumErfasst`, `andereLeistungZulaessig`, `entgeltFuerVerboteneLeistung`, `unabhaengigkeit_271d_beispiele`):** Verboten sind lit b, c und e bis k; für lit a und d sagt § 271d nichts (`none`).

**Annahmen:**
* Tatsachen (Beteiligungen, Stellungen, Leistungen, Einnahmenanteile) sind Eingaben; „verbunden“, „wesentlich“, „zu erwarten“, „gewisse Dauer“, „Schutzmaßnahmen wirksam“ sind `Wertung`. Anteile in Promille, Beträge in Euro (wie `Rechnungslegung.Merkmale`).
* Ein Grund in der Person eines anderen (Berufsgenosse, Gesellschafter, Netzwerkmitglied) wird als eigene Wertung übergeben; die Rechtsform der Gesellschaften und die Verordnung (EU) Nr. 537/2014 sind nicht modelliert.
* Eine Befugnis („kann“, „darf“) ist nach dem Baustein `befugnis` gelesen: Die Voraussetzungen sind notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (nach der Überarbeitung: 268 Mutanten, 259 gültig, 9 ungültig, 241 getötet; im ersten Lauf überlebten 51, nach Ergänzung von `unabhaengigkeit_ausgangsfaelle` und `unabhaengigkeit_mutationstest` 15, jetzt 18). Die 18 Überlebenden sind gleichwertige Mutanten: 17 vertauschen die Argumente einer Kleeneschen Verknüpfung (`Wertung.oder`, `Wertung.und`; sie sind kommutativ und assoziativ, daher ist der Wert gleich: `z1`, `gruendeOhneZ3`, `ausgeschlossenEigen`, `berufsgenosse`, `ausgeschlossen`, `gesellschaftBefangen`, `a1z2`, `gruende271a`, `berufsgenosse271a`, `konzernpruefer271a`, `ausnahmeVonBehoerde`, `netzwerkPruefverbot`; dazu ersetzt ein Mutant `pruefverbot` durch `gesellschaftBefangen`, das dieselbe Verknüpfung `Wertung.oder` ist). Der letzte ersetzt in `zeitraumErfasst` das `Datum.lt leistungstag zeitraumBeginn` durch `≤`; am Tag des Zeitraumbeginns ist schon der erste Teil der Verknüpfung wahr, der Mutant ist also gleichwertig.
Sätze ohne brechenden Mutanten: `folge_h1`, `folge_h2`, `unabhaengigkeit_folge_monoton` (Monotonie- und Verfeinerungssätze; ein Mutant der Definition macht sie nicht falsch, er bricht höchstens die Beispiele) und `unabhaengigkeit_befangenheit_nur_anschein` (Gleichheit, weil `besorgnisBefangenheit` den Parameter `_tatsaechlichUnabhaengig` absichtlich nicht benutzt; der Hand-Mutant unten bricht ihn). Die zugehörigen Definitionen sind durch die Beispielsätze getötet.
Definitionen ohne gültigen Mutanten (`besorgnisBefangenheit`, `z3`, `z5`, `z6`, `a1z3`): einfache Weitergabe eines einzigen Bool. Hand-Mutanten, mit `lake env lean` auf Kopien der Datei ausgeführt und je getötet: `z3` mit `!g.eintragungFehlt` (bricht `unabhaengigkeit_gruende_beispiele`), `z5` mit `!g.verbundenMitZ4Person` und `z6` mit `!g.beschaeftigtAusgeschlossene` (brechen `unabhaengigkeit_gruende_beispiele`), `a1z3` mit `!g.mitwirkungInformationssysteme` (bricht `unabhaengigkeit_271a_beispiele`), `besorgnisBefangenheit` mit `if _tatsaechlichUnabhaengig then .nein else anscheinAbhaengigkeit` (bricht `unabhaengigkeit_befangenheit_nur_anschein`).

## Nicht modelliert

* @nicht-modelliert p271b/abs2/satz3: Verweis: Ist das Netzwerkmitglied keine natürliche Person, sind § 271 Abs 4 zweiter Satz und § 271a Abs 3 sinngemäß anzuwenden. Der Inhalt liegt in den modellierten `gesellschaftAusgeschlossen` und `gesellschaft271a`; der Satz ordnet nur die sinngemäße Anwendung an.
* @nicht-modelliert p271b/abs3: Verweis: Abs 2 ist auf den Konzernabschlussprüfer sinngemäß anzuwenden (`netzwerkFolge` ist für ihn gleich zu lesen); der Satz ordnet nur die sinngemäße Anwendung an.
* @nicht-modelliert p271e/t1: Verweis: Art. 7 der Verordnung (EU) Nr. 537/2014 (Unregelmäßigkeiten) gilt entsprechend für Abschlussprüfer, die bei Gesellschaften von öffentlichem Interesse die Nachhaltigkeitsberichterstattung prüfen. Der Inhalt liegt in der EU-Verordnung, nicht im Gesetzestext.
* Die Verordnung (EU) Nr. 537/2014 (Art. 4, 5 und 7) und die Auslegung der Besorgnis der Befangenheit im Einzelfall (RS0130980: Anschein genügt).
* Die Rechtsform der Wirtschaftsprüfungsgesellschaft und die Einzelheiten ihrer Beteiligungsverhältnisse (mittelbare Beteiligung) über die Schwellen hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 271, 271a, 271b, 271c, 271d, 271e UGB (Befangenheit, Ausschlussgründe, fünffach große Gesellschaften, Netzwerk, Tätigkeitsverbot, Nichtprüfungsleistungen; RS0130980) | `unabhaengigkeit_gruende_beispiele`, `unabhaengigkeit_z2_grenzen`, `unabhaengigkeit_z7_grenzen`, `unabhaengigkeit_fuenffach_grenzen`, `unabhaengigkeit_271a_beispiele`, `unabhaengigkeit_verbot_beispiele`, `unabhaengigkeit_271d_beispiele`

namespace AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton flach_monoton2)
open AustrianLawLean.UGB.Rechnungslegung (Klasse Merkmale klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (fruehesterTag nichtFrueherAls rechtzeitigBis)

/-! ## Folge einer Unabhängigkeitsverletzung -/

/-- Die Folge eines Umstands für den Prüfer. -/
inductive Folge where
  /-- Der Prüfer ist ausgeschlossen. -/
  | ausgeschlossen
  /-- Der Prüfer ist befangen (oder darf wegen der Besorgnis der Befangenheit nicht prüfen). -/
  | befangen
  /-- Weder ausgeschlossen noch befangen nach dieser Vorschrift; die Norm sagt zu weiteren Folgen nichts. -/
  | nichtGeregelt
  /-- Es ist offen, welche Folge eintritt. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Folge := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Folge.offen

/-- Aus den Wertungen „ausgeschlossen“ und „Besorgnis der Befangenheit“ die Folge: Ausschluss geht vor Befangenheit; ist der Ausschluss `nein`, entscheidet die Befangenheit; ist der Ausschluss offen, bleibt die Folge offen. -/
def folge (ausgeschlossen befangen : Wertung) : Folge :=
  match ausgeschlossen, befangen with
  | .ja, _ => .ausgeschlossen
  | .nein, .ja => .befangen
  | .nein, .nein => .nichtGeregelt
  | _, _ => .offen

private theorem folge_h1 : ∀ a a' b : Wertung, Wertung.Verfeinert a a' → folge a b = Folge.offen ∨ folge a b = folge a' b := by
  intro a a' b; cases a <;> cases a' <;> cases b <;> decide

private theorem folge_h2 : ∀ a b b' : Wertung, Wertung.Verfeinert b b' → folge a b = Folge.offen ∨ folge a b = folge a b' := by
  intro a b b'; cases a <;> cases b <;> cases b' <;> decide

/-- **Satz (Monotonie):** Verfeinert man Ausschluss und Befangenheit, bleibt `offen` oder die Folge ändert sich nicht. -/
theorem unabhaengigkeit_folge_monoton : Monoton (fun t : Wertung × Wertung => folge t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  exact flach_monoton2 Folge.offen folge folge_h1 folge_h2 a a' b b' ha hb

theorem unabhaengigkeit_folge_beispiele :
    folge .ja .ja = .ausgeschlossen ∧ folge .ja .nein = .ausgeschlossen ∧ folge .nein .ja = .befangen ∧ folge .nein .nein = .nichtGeregelt ∧
    folge .nein .offen = .offen ∧ folge .offen .ja = .offen ∧ folge .offen .nein = .offen ∧ folge .ja .offen = .ausgeschlossen := by decide

/-- Praktische Sicht: Der Prüfer darf nach dieser Vorschrift nicht prüfen, wenn er ausgeschlossen oder befangen ist. Steht eines von beiden fest (`ja`), ist das Verbot `ja`, auch wenn das andere offen ist
    (feststehend schlägt offen); sind beide `nein`, gibt es aus dieser Vorschrift kein Verbot (`nein`); sonst ist es `offen`. Anders als `folge` unterscheidet diese Sicht nicht, welche der beiden Folgen eintritt. -/
def pruefverbot (ausgeschlossen befangen : Wertung) : Wertung := Wertung.oder ausgeschlossen befangen

theorem unabhaengigkeit_pruefverbot_monoton : Monoton (fun t : Wertung × Wertung => pruefverbot t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  exact Wertung.oder_mono ha hb

theorem unabhaengigkeit_pruefverbot_beispiele :
    pruefverbot .ja .offen = .ja ∧ pruefverbot .offen .ja = .ja ∧ pruefverbot .offen .nein = .offen ∧ pruefverbot .nein .offen = .offen ∧
    pruefverbot .nein .nein = .nein ∧ pruefverbot .offen .offen = .offen := by decide

/-! ## § 271 Abs 1: Besorgnis der Befangenheit -/

/-- § 271 Abs 1 und RS0130980: Befangenheit ist zu besorgen, wenn bei objektiver Betrachtung auch nur der Anschein einer Abhängigkeit besteht; auf die tatsächliche Unabhängigkeit kommt es nicht an. Das Ergebnis
    hängt nur vom Anschein ab (`unabhaengigkeit_befangenheit_nur_anschein`).
    @key 10001702/p271/abs1 -/
def besorgnisBefangenheit (anscheinAbhaengigkeit : Wertung) (_tatsaechlichUnabhaengig : Bool) : Wertung := anscheinAbhaengigkeit

/-- Dokumentation der Lesart von RS0130980, kein Beweis über die Rechtslage: Die Funktion benutzt ihren zweiten Parameter nicht; der Satz hält das fest, damit eine spätere Änderung auffällt. -/
theorem unabhaengigkeit_befangenheit_nur_anschein (w : Wertung) (a b : Bool) : besorgnisBefangenheit w a = besorgnisBefangenheit w b := rfl

/-! ## § 271 Abs 2 und 3: Ausschlussgründe -/

/-- Die Tatsachen und Wertungen zu den Ausschlussgründen des § 271 Abs 2 und 3. Anteile in Promille. -/
structure Grund where
  /-- Z 1: Der Wirtschaftsprüfer besitzt Anteile an der zu prüfenden Gesellschaft. -/
  besitztAnteileGesellschaft : Bool
  /-- Z 1: Er besitzt Anteile an einem anderen Unternehmen. -/
  besitztAnteileAnderes : Bool
  /-- Z 1: Das andere Unternehmen ist mit der Gesellschaft verbunden (Wertung). -/
  anderesVerbunden : Wertung
  /-- Z 1: Der Anteil des anderen Unternehmens an der Gesellschaft in Promille. -/
  anderesAnteilPromille : Nat
  /-- Z 1: Er hat maßgeblichen Einfluss auf Erwerb, Verwaltung und Veräußerung solcher Anteile. -/
  einflussAufAnteile : Bool
  /-- Z 2: Er ist gesetzlicher Vertreter, Aufsichtsratsmitglied oder Arbeitnehmer der Gesellschaft. -/
  organGesellschaft : Bool
  /-- Z 2: Er ist es bei einem verbundenen Unternehmen oder einem Unternehmen mit mindestens 20 Prozent der Anteile. -/
  organAnderes : Bool
  /-- Z 2: Der letzte Tag, an dem er diese Stellung hatte (falls er sie früher hatte). -/
  organZuletzt : Option Datum
  /-- Z 2: Beginn des zu prüfenden Geschäftsjahrs. -/
  geschaeftsjahrBeginn : Datum
  /-- Z 3: Es fehlt die dem Prüfungsumfang entsprechende Registereintragung nach § 52 APAG. -/
  eintragungFehlt : Bool
  /-- Z 4 lit a: Er hat über die Prüfungstätigkeit hinaus bei Buchführung oder Aufstellung mitgewirkt. -/
  mitwirkungBuecher : Bool
  /-- Z 4 lit b: Er hat bei der internen Revision mitgewirkt. -/
  mitwirkungRevision : Bool
  /-- Z 4 lit c: Er hat Managementaufgaben übernommen oder war in Entscheidungen einbezogen. -/
  managementaufgaben : Bool
  /-- Z 4 lit d: Er hat Bewertungs- oder versicherungsmathematische Leistungen erbracht, die sich nicht nur unwesentlich auswirken (Wertung). -/
  bewertungsleistungen : Wertung
  /-- Z 5: Er ist Vertreter, Gesellschafter oder Arbeitnehmer einer Person, die nach Z 4 nicht Abschlussprüfer sein darf. -/
  verbundenMitZ4Person : Bool
  /-- Z 6: Er beschäftigt bei der Prüfung eine Person, die nach Z 1, 2, 4 oder 5 nicht Abschlussprüfer sein darf. -/
  beschaeftigtAusgeschlossene : Bool
  /-- Z 7: Die Anteile der Einnahmen aus der Gesellschaft an den Gesamteinnahmen in den letzten Jahren in Promille (älteste zuerst; geprüft werden die letzten fünf). -/
  einnahmenanteile : List Nat
  /-- Z 7: Dies ist auch im laufenden Geschäftsjahr zu erwarten (Wertung). -/
  einnahmenAuchLaufendErwartet : Wertung

/-- „In den letzten fünf Jahren jeweils mindestens“ `grenze` Promille: Geprüft werden die letzten fünf Einträge der Liste (älteste zuerst, das jüngste Jahr zuletzt); ältere Einträge sind ohne Einfluss, und es
    müssen fünf Jahre vorliegen (ein fehlendes Jahr genügt nicht). -/
def fuenfJahreMindestens (grenze : Nat) (anteile : List Nat) : Bool :=
  let letzte := anteile.reverse.take 5
  letzte.length == 5 && letzte.all (fun x => grenze ≤ x)

/-- Ein neutraler Fall ohne Ausschlussgrund. -/
def neutral : Grund :=
  { besitztAnteileGesellschaft := false, besitztAnteileAnderes := false, anderesVerbunden := .nein, anderesAnteilPromille := 0, einflussAufAnteile := false,
    organGesellschaft := false, organAnderes := false, organZuletzt := none, geschaeftsjahrBeginn := ⟨2027, 1, 1⟩, eintragungFehlt := false,
    mitwirkungBuecher := false, mitwirkungRevision := false, managementaufgaben := false, bewertungsleistungen := .nein, verbundenMitZ4Person := false,
    beschaeftigtAusgeschlossene := false, einnahmenanteile := [], einnahmenAuchLaufendErwartet := .nein }

/-- Ein anderes Unternehmen ist nahestehend, wenn es verbunden ist oder mindestens 20 Prozent (200 Promille) der Anteile besitzt. -/
def nahestehend (verbunden : Wertung) (anteilPromille : Nat) : Wertung :=
  Wertung.oder verbunden (Wertung.ofBool (200 ≤ anteilPromille))

/-- § 271 Abs 2 Z 1: Anteile an der Gesellschaft oder an einem nahestehenden Unternehmen oder maßgeblicher Einfluss auf Erwerb, Verwaltung und Veräußerung.
    @key 10001702/p271/abs2/satz1, 10001702/p271/abs2/z1 -/
def z1 (g : Grund) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.besitztAnteileGesellschaft || g.einflussAufAnteile))
    (Wertung.und (Wertung.ofBool g.besitztAnteileAnderes) (nahestehend g.anderesVerbunden g.anderesAnteilPromille))

/-- § 271 Abs 2 Z 2: Organ- oder Arbeitnehmerstellung bei der Gesellschaft oder einem nahestehenden Unternehmen zurzeit oder innerhalb von 24 Monaten vor dem Beginn des zu prüfenden Geschäftsjahrs (die
    Rückrechnung über `RechnungslegungFristen`).
    @key 10001702/p271/abs2/z2 -/
def z2 (g : Grund) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.organGesellschaft || g.organAnderes))
    (match g.organZuletzt with
     | none => .nein
     | some d => nichtFrueherAls (fruehesterTag g.geschaeftsjahrBeginn 24) d)

/-- § 271 Abs 2 Z 3: Fehlende Registereintragung entsprechend dem Prüfungsumfang.
    @key 10001702/p271/abs2/z3 -/
def z3 (g : Grund) : Wertung := Wertung.ofBool g.eintragungFehlt

/-- § 271 Abs 2 Z 4: Mitwirkung bei Buchführung, interner Revision, Managementaufgaben oder Bewertungsleistungen.
    @key 10001702/p271/abs2/z4/satz1, 10001702/p271/abs2/z4/lita, 10001702/p271/abs2/z4/litb, 10001702/p271/abs2/z4/litc, 10001702/p271/abs2/z4/litd -/
def z4 (g : Grund) : Wertung :=
  Wertung.oder (Wertung.ofBool (g.mitwirkungBuecher || g.mitwirkungRevision || g.managementaufgaben)) g.bewertungsleistungen

/-- § 271 Abs 2 Z 5: Verbindung zu einer Person, die nach Z 4 nicht Abschlussprüfer sein darf.
    @key 10001702/p271/abs2/z5 -/
def z5 (g : Grund) : Wertung := Wertung.ofBool g.verbundenMitZ4Person

/-- § 271 Abs 2 Z 6: Beschäftigung einer Person, die nach Z 1, 2, 4 oder 5 nicht Abschlussprüfer sein darf.
    @key 10001702/p271/abs2/z6 -/
def z6 (g : Grund) : Wertung := Wertung.ofBool g.beschaeftigtAusgeschlossene

/-- § 271 Abs 2 Z 7: In den letzten fünf Jahren jeweils mindestens 30 Prozent (300 Promille) der Gesamteinnahmen aus der Prüfung und Beratung der Gesellschaft, wenn dies auch im laufenden Geschäftsjahr zu erwarten ist.
    Alle fünf Jahre müssen erfasst und jeweils mindestens 300 Promille sein; ein fehlendes Jahr genügt nicht.
    @key 10001702/p271/abs2/z7 -/
def z7 (g : Grund) : Wertung :=
  Wertung.und (Wertung.ofBool (fuenfJahreMindestens 300 g.einnahmenanteile)) g.einnahmenAuchLaufendErwartet

/-- Die Gründe, die auch für den Berufsgenossen (Abs 3) und für Netzwerk und Gesellschaft gelten: Z 1, 2, 4, 5, 6 und 7 (nicht Z 3). -/
def gruendeOhneZ3 (g : Grund) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.oder (z1 g) (z2 g)) (Wertung.oder (z4 g) (z5 g))) (Wertung.oder (z6 g) (z7 g))

/-- § 271 Abs 2 Satz 1: Ausgeschlossen ist, wer einen der Gründe Z 1 bis 7 erfüllt. -/
def ausgeschlossenEigen (g : Grund) : Wertung := Wertung.oder (gruendeOhneZ3 g) (z3 g)

/-- § 271 Abs 3: Ausgeschlossen ist ferner, wer seinen Beruf zusammen mit einer nach Abs 2 Z 1, 2, 4, 5, 6 oder 7 ausgeschlossenen Person ausübt oder gemeinsam mit ihr im Rahmen gemeinsamer Berufsausübung die
    Voraussetzung der Z 7 erfüllt (Wertung).
    @key 10001702/p271/abs3 -/
def berufsgenosse (berufsausuebungMitAusgeschlossenem : Bool) (partner : Grund) (gemeinsamZ7 : Wertung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool berufsausuebungMitAusgeschlossenem) (gruendeOhneZ3 partner)) gemeinsamZ7

/-- Der Wirtschaftsprüfer ist ausgeschlossen (Abs 2 und 3). -/
def ausgeschlossen (g : Grund) (berufsausuebungMitAusgeschlossenem : Bool) (partner : Grund) (gemeinsamZ7 : Wertung) : Wertung :=
  Wertung.oder (ausgeschlossenEigen g) (berufsgenosse berufsausuebungMitAusgeschlossenem partner gemeinsamZ7)

theorem unabhaengigkeit_gruende_beispiele :
    ausgeschlossenEigen neutral = .nein ∧
    ausgeschlossenEigen { neutral with besitztAnteileGesellschaft := true } = .ja ∧
    ausgeschlossenEigen { neutral with besitztAnteileAnderes := true, anderesAnteilPromille := 200 } = .ja ∧
    ausgeschlossenEigen { neutral with besitztAnteileAnderes := true, anderesAnteilPromille := 199 } = .nein ∧
    ausgeschlossenEigen { neutral with besitztAnteileAnderes := true, anderesAnteilPromille := 199, anderesVerbunden := .offen } = .offen ∧
    ausgeschlossenEigen { neutral with organGesellschaft := true } = .ja ∧
    ausgeschlossenEigen { neutral with eintragungFehlt := true } = .ja ∧
    ausgeschlossenEigen { neutral with mitwirkungBuecher := true } = .ja ∧ ausgeschlossenEigen { neutral with mitwirkungRevision := true } = .ja ∧
    ausgeschlossenEigen { neutral with managementaufgaben := true } = .ja ∧ ausgeschlossenEigen { neutral with bewertungsleistungen := .ja } = .ja ∧
    ausgeschlossenEigen { neutral with bewertungsleistungen := .offen } = .offen ∧
    ausgeschlossenEigen { neutral with verbundenMitZ4Person := true } = .ja ∧ ausgeschlossenEigen { neutral with beschaeftigtAusgeschlossene := true } = .ja := by decide

/-- Z 2, Rückrechnung: Beginn des Geschäftsjahrs 1. 1. 2027, 24 Monate zurück. Der gerechnete Tag ist der 1. 1. 2025 (Neujahr); der vorangehende Werktag ist der 31. 12. 2024. Wer die Stellung zuletzt am 1. 1. 2025 hatte, liegt an der Grenze (`ja`), am 31. 12. 2024 ist es `offen`, am 30. 12. 2024 `nein`. -/
theorem unabhaengigkeit_z2_grenzen :
    z2 { neutral with organZuletzt := some ⟨2024, 12, 30⟩ } = .nein ∧ z2 { neutral with organZuletzt := some ⟨2024, 12, 31⟩ } = .offen ∧ z2 { neutral with organZuletzt := some ⟨2025, 1, 1⟩ } = .ja ∧ z2 { neutral with organZuletzt := some ⟨2025, 1, 2⟩ } = .ja ∧
    z2 { neutral with organZuletzt := some ⟨2026, 6, 1⟩ } = .ja := by decide +kernel

/-- Z 7 beidseitig: 299 und 300 Promille, vier und fünf Jahre. -/
theorem unabhaengigkeit_z7_grenzen :
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300, 300], einnahmenAuchLaufendErwartet := .ja } = .ja ∧
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300, 299], einnahmenAuchLaufendErwartet := .ja } = .nein ∧
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300], einnahmenAuchLaufendErwartet := .ja } = .nein ∧
    z7 { neutral with einnahmenanteile := [10, 300, 300, 300, 300, 300], einnahmenAuchLaufendErwartet := .ja } = .ja ∧
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300, 300, 299], einnahmenAuchLaufendErwartet := .ja } = .nein ∧
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300, 300], einnahmenAuchLaufendErwartet := .nein } = .nein ∧
    z7 { neutral with einnahmenanteile := [300, 300, 300, 300, 300], einnahmenAuchLaufendErwartet := .offen } = .offen := by decide

theorem unabhaengigkeit_berufsgenosse_beispiele :
    berufsgenosse true { neutral with besitztAnteileGesellschaft := true } .nein = .ja ∧
    berufsgenosse false { neutral with besitztAnteileGesellschaft := true } .nein = .nein ∧
    berufsgenosse true { neutral with eintragungFehlt := true } .nein = .nein ∧
    berufsgenosse false neutral .ja = .ja ∧ berufsgenosse true neutral .nein = .nein := by decide

/-- § 271 Abs 4 Satz 1: Eine Wirtschaftsprüfungsgesellschaft gilt als befangen, wenn der den Bestätigungsvermerk unterzeichnende Wirtschaftsprüfer oder eine für ihn tätige Person mit maßgeblich leitender Funktion
    nach Abs 1 befangen ist.
    @key 10001702/p271/abs4/satz1 -/
def gesellschaftBefangen (unterzeichnenderBefangen leitendePersonBefangen : Wertung) : Wertung := Wertung.oder unterzeichnenderBefangen leitendePersonBefangen

/-- § 271 Abs 4 Satz 2 und 3: Eine Wirtschaftsprüfungsgesellschaft ist ausgeschlossen, wenn sie selbst, ein gesetzlicher Vertreter, ein Gesellschafter, ein verbundenes Unternehmen oder eine beschäftigte Person nach Abs 2
    Z 1, 2, 4, 5, 6 oder 7 ausgeschlossen ist (`gruende`, je Person), wenn ein Gesellschafter an einer ausgeschlossenen Gesellschaft beteiligt ist oder jemand, der mittelbar an ihr beteiligt ist, an einer ausgeschlossenen
    Gesellschaft mit mehr als fünf Prozent (50 Promille) mittelbar beteiligt ist, oder wenn die Registereintragung fehlt.
    @key 10001702/p271/abs4/satz2, 10001702/p271/abs4/satz3 -/
def gesellschaftAusgeschlossen (gruende : List Wertung) (gesellschafterAnAusgeschlossenerBeteiligt : Bool) (beteiligungAnAusgeschlossenerPromille : Nat)
    (eintragungFehlt : Bool) : Wertung :=
  Wertung.oder (Wertung.oder (gruende.foldr Wertung.oder .nein) (Wertung.ofBool (gesellschafterAnAusgeschlossenerBeteiligt || 50 < beteiligungAnAusgeschlossenerPromille)))
    (Wertung.ofBool eintragungFehlt)

theorem unabhaengigkeit_gesellschaft_beispiele :
    gesellschaftAusgeschlossen [.nein, .nein] false 50 false = .nein ∧ gesellschaftAusgeschlossen [.nein, .nein] false 51 false = .ja ∧
    gesellschaftAusgeschlossen [.nein, .ja] false 0 false = .ja ∧ gesellschaftAusgeschlossen [.nein, .offen] false 0 false = .offen ∧
    gesellschaftAusgeschlossen [.offen, .ja] false 0 false = .ja ∧ gesellschaftAusgeschlossen [] true 0 false = .ja ∧
    gesellschaftAusgeschlossen [] false 0 true = .ja ∧ gesellschaftAusgeschlossen [] false 0 false = .nein ∧
    gesellschaftBefangen .ja .nein = .ja ∧ gesellschaftBefangen .nein .nein = .nein ∧ gesellschaftBefangen .nein .offen = .offen := by decide

/-- Die Prüfungsart (§ 271 Abs 5). -/
inductive Pruefungsart where
  | abschlusspruefung
  | nachhaltigkeitsberichterstattung
  | konzernabschlusspruefung
  deriving DecidableEq, Repr

/-- § 271 Abs 5: Die Anforderungen der Abs 1 bis 4 gelten auch für die Prüfung der Nachhaltigkeitsberichterstattung (mit Bezug auf den Zusicherungsvermerk statt des Bestätigungsvermerks) und für
    Konzernabschlussprüfer: für alle drei Arten. Die Funktion ist deshalb konstant `true`; sie ist Dokumentation der Zuordnung (Satz `unabhaengigkeit_anforderungen_alle_arten`: für jede Art), kein Rechenschritt.
    @key 10001702/p271/abs5 -/
def anforderungenGelten : Pruefungsart → Bool
  | _ => true

theorem unabhaengigkeit_anforderungen_alle_arten : ∀ a : Pruefungsart, anforderungenGelten a = true := by
  intro a; cases a <;> rfl

/-- § 271 Abs 6: Kein Entgelt für dennoch erbrachte Leistungen, wenn der Abschlussprüfer weiß, dass er ausgeschlossen oder befangen ist (Satz 1), wenn er seine Ausgeschlossenheit erkennen hätte müssen oder
    seine Befangenheit grob fahrlässig nicht erkannt hat (Satz 2). In den anderen Fällen sagt die Norm nichts (`none`).
    @key 10001702/p271/abs6/satz1, 10001702/p271/abs6/satz2 -/
def entgelt (ausgeschlossen befangen weiss ausgeschlossenheitErkennenMuessen befangenheitGrobFahrlaessigNichtErkannt : Bool) : Option Bool :=
  if (ausgeschlossen || befangen) && weiss then some false
  else if ausgeschlossen && ausgeschlossenheitErkennenMuessen then some false
  else if befangen && befangenheitGrobFahrlaessigNichtErkannt then some false
  else none

theorem unabhaengigkeit_entgelt_beispiele :
    entgelt true false true false false = some false ∧ entgelt false true true false false = some false ∧
    entgelt true false false true false = some false ∧ entgelt true false false false true = none ∧
    entgelt false true false false true = some false ∧ entgelt false true false true false = none ∧
    entgelt false false true true true = none ∧ entgelt true false false false false = none ∧
    anforderungenGelten .abschlusspruefung = true ∧ anforderungenGelten .nachhaltigkeitsberichterstattung = true ∧
    anforderungenGelten .konzernabschlusspruefung = true := by decide

/-! ## § 271a: Weitere Ausschlussgründe bei fünffach großen Gesellschaften und öffentlichem Interesse -/

/-- § 271a Abs 1 Satz 1: Eine fünffach große Gesellschaft ist eine große Gesellschaft, bei der das Fünffache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft überschritten wird: Bilanzsumme
    über 125 Millionen Euro (5 mal 25) oder Umsatzerlöse über 250 Millionen Euro (5 mal 50); die Arbeitnehmerzahl zählt nicht, da sie nicht in Euro ausgedrückt ist. Überschritten heißt über der Grenze.
    @key 10001702/p271a/abs1/satz1 -/
def fuenffachGross (m : Merkmale) : Bool :=
  klasse m == Klasse.gross && (125000000 < m.bilanzsumme || 250000000 < m.umsatz)

theorem unabhaengigkeit_fuenffach_grenzen :
    fuenffachGross { bilanzsumme := 125000000, umsatz := 0, arbeitnehmer := 1000 } = false ∧
    fuenffachGross { bilanzsumme := 125000001, umsatz := 0, arbeitnehmer := 1000 } = true ∧
    fuenffachGross { bilanzsumme := 0, umsatz := 250000000, arbeitnehmer := 1000 } = false ∧
    fuenffachGross { bilanzsumme := 0, umsatz := 250000001, arbeitnehmer := 1000 } = true ∧
    fuenffachGross { bilanzsumme := 0, umsatz := 250000001, arbeitnehmer := 10 } = false := by decide

/-- Die Tatsachen zu den Gründen des § 271a Abs 1. -/
structure Grund271a where
  /-- Z 1: Die Anteile der Einnahmen aus der Gesellschaft an den Gesamteinnahmen der letzten Jahre in Promille (älteste zuerst; geprüft werden die letzten fünf). -/
  einnahmenanteile : List Nat
  /-- Z 1: Dies ist auch im laufenden Geschäftsjahr zu erwarten (Wertung). -/
  einnahmenAuchLaufendErwartet : Wertung
  /-- Z 2: Er hat im Geschäftsjahr Rechts- oder Steuerberatungsleistungen erbracht. -/
  beratung : Bool
  /-- Z 2: Sie gehen über das Aufzeigen von Gestaltungsalternativen hinaus (Wertung). -/
  beratungUeberAufzeigenHinaus : Wertung
  /-- Z 2: Sie wirken sich auf den Jahresabschluss nicht nur unwesentlich aus (Wertung). -/
  beratungWesentlich : Wertung
  /-- Z 3: Er hat im Geschäftsjahr bei Entwicklung, Installation und Einführung von Rechnungslegungsinformationssystemen mitgewirkt. -/
  mitwirkungInformationssysteme : Bool
  /-- Z 4: Die Zahl der bereits gezeichneten Bestätigungsvermerke über die Prüfung des Jahresabschlusses. -/
  vermerke : Nat
  /-- Z 4: Die Zahl der aufeinander folgenden Geschäftsjahre, für die die Prüfungstätigkeit unterbrochen war. -/
  unterbrechungGeschaeftsjahre : Nat

/-- Ein neutraler Fall ohne Grund nach § 271a. -/
def neutral271a : Grund271a :=
  { einnahmenanteile := [], einnahmenAuchLaufendErwartet := .nein, beratung := false, beratungUeberAufzeigenHinaus := .nein, beratungWesentlich := .nein,
    mitwirkungInformationssysteme := false, vermerke := 0, unterbrechungGeschaeftsjahre := 0 }

/-- § 271a Abs 1 Z 1: In den letzten fünf Jahren jeweils mindestens 15 Prozent (150 Promille), wenn dies auch im laufenden Geschäftsjahr zu erwarten ist.
    @key 10001702/p271a/abs1/z1 -/
def a1z1 (g : Grund271a) : Wertung :=
  Wertung.und (Wertung.ofBool (fuenfJahreMindestens 150 g.einnahmenanteile)) g.einnahmenAuchLaufendErwartet

/-- § 271a Abs 1 Z 2: Rechts- oder Steuerberatung über das Aufzeigen von Gestaltungsalternativen hinaus mit nicht nur unwesentlicher Auswirkung.
    @key 10001702/p271a/abs1/z2 -/
def a1z2 (g : Grund271a) : Wertung :=
  Wertung.und (Wertung.ofBool g.beratung) (Wertung.und g.beratungUeberAufzeigenHinaus g.beratungWesentlich)

/-- § 271a Abs 1 Z 3: Mitwirkung an Rechnungslegungsinformationssystemen.
    @key 10001702/p271a/abs1/z3 -/
def a1z3 (g : Grund271a) : Wertung := Wertung.ofBool g.mitwirkungInformationssysteme

/-- § 271a Abs 1 Z 4: Bereits sieben Bestätigungsvermerke gezeichnet (sieben und mehr); dies gilt nicht nach einer Unterbrechung der Prüfungstätigkeit für zumindest drei aufeinander folgende Geschäftsjahre.
    @key 10001702/p271a/abs1/z4 -/
def a1z4 (g : Grund271a) : Wertung := Wertung.ofBool (7 ≤ g.vermerke && g.unterbrechungGeschaeftsjahre < 3)

/-- Die Gründe des § 271a Abs 1 insgesamt. -/
def gruende271a (g : Grund271a) : Wertung := Wertung.oder (Wertung.oder (a1z1 g) (a1z2 g)) (Wertung.oder (a1z3 g) (a1z4 g))

/-- § 271a Abs 1 und 5: Die Gründe des Abs 1 gelten nur bei einer fünffach großen Gesellschaft (neben denen des § 271 Abs 2); bei einer Gesellschaft von öffentlichem Interesse gilt abweichend Abs 5
    (Gründe nur nach § 271 Abs 2, sofern sich nicht aus der Verordnung (EU) Nr. 537/2014 oder den Abs 6 und 7 anderes ergibt).
    @key 10001702/p271a/abs5 -/
def gruendeAnwendbar (fuenffachGrossGesellschaft oeffentlichesInteresse : Bool) : Bool := fuenffachGrossGesellschaft && !oeffentlichesInteresse

theorem unabhaengigkeit_271a_beispiele :
    a1z4 { neutral271a with vermerke := 6 } = .nein ∧ a1z4 { neutral271a with vermerke := 7 } = .ja ∧
    a1z4 { neutral271a with vermerke := 7, unterbrechungGeschaeftsjahre := 2 } = .ja ∧ a1z4 { neutral271a with vermerke := 7, unterbrechungGeschaeftsjahre := 3 } = .nein ∧
    a1z1 { neutral271a with einnahmenanteile := [150, 150, 150, 150, 150], einnahmenAuchLaufendErwartet := .ja } = .ja ∧
    a1z1 { neutral271a with einnahmenanteile := [150, 150, 150, 150, 149], einnahmenAuchLaufendErwartet := .ja } = .nein ∧
    a1z1 { neutral271a with einnahmenanteile := [0, 150, 150, 150, 150, 150], einnahmenAuchLaufendErwartet := .ja } = .ja ∧
    a1z2 { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .ja, beratungWesentlich := .ja } = .ja ∧
    a1z2 { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .nein, beratungWesentlich := .ja } = .nein ∧
    a1z2 { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .offen, beratungWesentlich := .ja } = .offen ∧
    a1z3 { neutral271a with mitwirkungInformationssysteme := true } = .ja ∧ gruende271a neutral271a = .nein ∧
    gruendeAnwendbar true false = true ∧ gruendeAnwendbar true true = false ∧ gruendeAnwendbar false false = false := by decide

/-- § 271a Abs 2: Ausgeschlossen ist ferner, wer seinen Beruf zusammen mit einer nach Abs 1 Z 2 oder 3 ausgeschlossenen Person ausübt oder gemeinsam mit ihr im Rahmen gemeinsamer Berufsausübung die Voraussetzung der Z 1
    erfüllt.
    @key 10001702/p271a/abs2 -/
def berufsgenosse271a (berufsausuebungMitAusgeschlossenem : Bool) (partner : Grund271a) (gemeinsamZ1 : Wertung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool berufsausuebungMitAusgeschlossenem) (Wertung.oder (a1z2 partner) (a1z3 partner))) gemeinsamZ1

/-- § 271a Abs 3: Eine Wirtschaftsprüfungsgesellschaft ist ausgeschlossen, wenn sie selbst, ein gesetzlicher Vertreter, ein Gesellschafter, ein verbundenes Unternehmen oder eine beschäftigte Person nach Abs 1
    ausgeschlossen ist (je Person eine Wertung in `gruende`) oder wenn Beteiligungen an ausgeschlossenen Gesellschaften bestehen (mehr als 50 Promille mittelbar); Abs 1 Z 4 gilt mit der Maßgabe, dass es auf den
    unterzeichnenden Wirtschaftsprüfer (sinngemäß die leitende Person) ankommt (`z4UnterzeichnenderAusgeschlossen`).
    @key 10001702/p271a/abs3 -/
def gesellschaft271a (gruende : List Wertung) (beteiligtAnAusgeschlossener : Bool) (beteiligungPromille : Nat) (z4UnterzeichnenderAusgeschlossen : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder (gruende.foldr Wertung.oder .nein) (Wertung.ofBool (beteiligtAnAusgeschlossener || 50 < beteiligungPromille))) z4UnterzeichnenderAusgeschlossen

/-- § 271a Abs 4 Satz 1 und 2: Die Abs 1 bis 3 gelten sinngemäß für den Konzernabschlussprüfer (Satz 1); ausgeschlossen sind darüber hinaus Personen und Gesellschaften, die nach Abs 1 Z 4 von der Prüfung eines
    bedeutenden verbundenen Unternehmens ausgeschlossen sind (Satz 2).
    @key 10001702/p271a/abs4/satz1, 10001702/p271a/abs4/satz2 -/
def konzernpruefer271a (eigenAusgeschlossen z4BeiBedeutendemVerbundenenAusgeschlossen : Wertung) : Wertung :=
  Wertung.oder eigenAusgeschlossen z4BeiBedeutendemVerbundenenAusgeschlossen

/-- § 271a Abs 6: Abweichend von Art. 5 Abs. 1 Unterabs. 2 der Verordnung darf der Abschlussprüfer bei Gesellschaften nach § 189a Z 1 lit a und d bestimmte Steuerberatungs- und Bewertungsleistungen erbringen, wenn
    sie keine oder nur unwesentliche Auswirkungen auf die geprüften Abschlüsse haben (Z 1, Wertung), der Prüfungsausschuss sie genehmigt (Z 2) und der Abschlussprüfer die Auswirkungen im zusätzlichen Bericht darstellt
    (Z 3): alle drei Voraussetzungen notwendig (Befugnis).
    @key 10001702/p271a/abs6/satz1, 10001702/p271a/abs6/satz2, 10001702/p271a/abs6/satz3, 10001702/p271a/abs6/satz4, 10001702/p271a/abs6/z1, 10001702/p271a/abs6/z2, 10001702/p271a/abs6/z3 -/
def leistungenErlaubt (unwesentlicheAuswirkungen : Wertung) (genehmigtVomPruefungsausschuss berichtetImZusaetzlichenBericht : Bool) : Befugnis :=
  befugnis (Wertung.und unwesentlicheAuswirkungen (Wertung.ofBool (genehmigtVomPruefungsausschuss && berichtetImZusaetzlichenBericht)))

theorem unabhaengigkeit_erlaubt_monoton (a b : Bool) : Monoton (fun w => leistungenErlaubt w a b) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono h (Wertung.verfeinert_refl _))

theorem unabhaengigkeit_erlaubt_beispiele :
    leistungenErlaubt .ja true true = .besteht ∧ leistungenErlaubt .nein true true = .ausgeschlossen ∧ leistungenErlaubt .ja false true = .ausgeschlossen ∧
    leistungenErlaubt .ja true false = .ausgeschlossen ∧ leistungenErlaubt .offen true true = .offen ∧ leistungenErlaubt .offen false true = .ausgeschlossen := by decide

/-- § 271a Abs 7 Satz 1 und 2: Die Abschlussprüferaufsichtsbehörde kann den Abschlussprüfer auf dessen Antrag ausnahmsweise und unter Bedachtnahme auf seine weiter bestehende Unabhängigkeit für höchstens zwei
    Geschäftsjahre von den Anforderungen des Art. 4 Abs. 2 Unterabs. 1 der Verordnung ausnehmen; der weitere Zeitraum (Satz 3 und 4) darf ein Jahr nicht überschreiten. Befugnis: Antrag, Ausnahmefall (Wertung) und
    weiter bestehende Unabhängigkeit (Wertung) sind notwendig, und die Dauer darf zwei Geschäftsjahre (Zeitraum: ein Jahr) nicht überschreiten.
    @key 10001702/p271a/abs7/satz1, 10001702/p271a/abs7/satz2, 10001702/p271a/abs7/satz3, 10001702/p271a/abs7/satz4 -/
def ausnahmeVonBehoerde (antragGestellt : Bool) (ausnahmefall unabhaengigkeitBesteht : Wertung) (geschaeftsjahre : Nat) (weitererZeitraumJahre : Nat) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool (antragGestellt && geschaeftsjahre ≤ 2 && weitererZeitraumJahre ≤ 1)) (Wertung.und ausnahmefall unabhaengigkeitBesteht))

theorem unabhaengigkeit_ausnahme_beispiele :
    ausnahmeVonBehoerde true .ja .ja 2 1 = .besteht ∧ ausnahmeVonBehoerde true .ja .ja 3 1 = .ausgeschlossen ∧
    ausnahmeVonBehoerde true .ja .ja 2 2 = .ausgeschlossen ∧ ausnahmeVonBehoerde false .ja .ja 1 0 = .ausgeschlossen ∧
    ausnahmeVonBehoerde true .nein .ja 1 0 = .ausgeschlossen ∧ ausnahmeVonBehoerde true .ja .offen 1 0 = .offen := by decide

/-! ## § 271b: Netzwerk -/

/-- § 271b Abs 1: Ein Netzwerk liegt vor, wenn Personen bei ihrer Berufsausübung zur Verfolgung gemeinsamer wirtschaftlicher Interessen für eine gewisse Dauer zusammenwirken. Die gewisse Dauer ist eine Wertung.
    @key 10001702/p271b/abs1 -/
def netzwerk (zusammenwirken gemeinsameInteressen : Bool) (gewisseDauer : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (zusammenwirken && gemeinsameInteressen)) gewisseDauer

theorem unabhaengigkeit_netzwerk_beispiele :
    netzwerk true true .ja = .ja ∧ netzwerk true true .nein = .nein ∧ netzwerk true false .ja = .nein ∧ netzwerk false true .ja = .nein ∧
    netzwerk true true .offen = .offen := by decide

/-- § 271b Abs 2 Satz 1 und 2: Der Abschlussprüfer ist befangen, wenn bei einem Mitglied seines Netzwerks die Voraussetzungen des § 271 Abs 1, Abs 2 Z 1, 2, 5 oder 6 oder des § 271a Abs 1 Z 3 vorliegen, sofern nicht
    durch Schutzmaßnahmen sichergestellt ist, dass das Netzwerkmitglied auf das Ergebnis keinen Einfluss nehmen kann; er ist ausgeschlossen, wenn bei einem Mitglied die Voraussetzungen des § 271 Abs 2 Z 4 oder des
    § 271a Abs 1 Z 2 vorliegen (ohne Schutzmaßnahmen-Ausnahme).
    @key 10001702/p271b/abs2/satz1, 10001702/p271b/abs2/satz2 -/
def netzwerkFolge (imNetzwerk befangenheitsgrund ausschlussgrund schutzmassnahmenWirksam : Wertung) : Folge :=
  folge (Wertung.und imNetzwerk ausschlussgrund) (Wertung.und imNetzwerk (Wertung.und befangenheitsgrund (Wertung.nicht schutzmassnahmenWirksam)))

/-- Praktische Sicht im Netzwerk: Der Abschlussprüfer darf wegen des Netzwerkmitglieds nicht prüfen, wenn er ausgeschlossen oder befangen ist (feststehend schlägt offen). -/
def netzwerkPruefverbot (imNetzwerk befangenheitsgrund ausschlussgrund schutzmassnahmenWirksam : Wertung) : Wertung :=
  pruefverbot (Wertung.und imNetzwerk ausschlussgrund) (Wertung.und imNetzwerk (Wertung.und befangenheitsgrund (Wertung.nicht schutzmassnahmenWirksam)))

theorem unabhaengigkeit_netzwerk_pruefverbot_beispiele :
    netzwerkPruefverbot .ja .offen .ja .nein = .ja ∧ netzwerkPruefverbot .ja .ja .offen .nein = .ja ∧ netzwerkPruefverbot .ja .offen .nein .nein = .offen ∧
    netzwerkPruefverbot .nein .ja .ja .nein = .nein ∧ netzwerkFolge .ja .offen .ja .nein = .ausgeschlossen := by decide

/-- **Satz (Monotonie):** Die Folge im Netzwerk ist in allen vier Wertungen monoton. -/
theorem unabhaengigkeit_netzwerk_monoton :
    Monoton (fun t : Wertung × Wertung × Wertung × Wertung => netzwerkFolge t.1 t.2.1 t.2.2.1 t.2.2.2) := by
  intro ⟨a, b, c, d⟩ ⟨a', b', c', d'⟩ ⟨ha, hb, hc, hd⟩
  exact unabhaengigkeit_folge_monoton (_, _) (_, _) ⟨Wertung.und_mono ha hc, Wertung.und_mono ha (Wertung.und_mono hb (Wertung.nicht_mono hd))⟩

theorem unabhaengigkeit_netzwerk_beispiele2 :
    netzwerkFolge .ja .ja .nein .nein = .befangen ∧ netzwerkFolge .ja .ja .nein .ja = .nichtGeregelt ∧ netzwerkFolge .ja .nein .ja .ja = .ausgeschlossen ∧
    netzwerkFolge .ja .ja .ja .ja = .ausgeschlossen ∧ netzwerkFolge .nein .ja .ja .nein = .nichtGeregelt ∧ netzwerkFolge .ja .ja .nein .offen = .offen ∧
    netzwerkFolge .ja .nein .nein .nein = .nichtGeregelt := by decide

/-! ## § 271c: Befristetes Tätigkeitsverbot -/

/-- § 271c Abs 1: Die Dauer des Verbots nach Zeichnung des Bestätigungsvermerks: ein Jahr, bei einer Gesellschaft von öffentlichem Interesse (§ 189a Z 1 lit a und d) und bei einer großen Gesellschaft mit den
    Merkmalen des § 271a Abs 1 (fünffach groß) zwei Jahre.
    @key 10001702/p271c/abs1 -/
def verbotsjahre (oeffentlichesInteresseLitAD fuenffachGrossGesellschaft : Bool) : Nat :=
  if oeffentlichesInteresseLitAD || fuenffachGrossGesellschaft then 2 else 1

/-- § 271c Abs 1 und 1a: Ob die Übernahme einer Organfunktion oder leitenden Stellung am Tag `beginn` in den Verbotszeitraum fällt, der am Tag der Zeichnung (Abs 1) beziehungsweise der unmittelbaren
    Beteiligung an der Prüfung (Abs 1a: ein Jahr, nur für selbst zugelassene Abschlussprüfer) beginnt und nach den `jahre` Jahren endet. Vor dem Beginn des Zeitraums gilt das Verbot nicht (`nein`); das Ende der Frist wird
    nach `rechtzeitigBis` mit Verschiebung bei freiem Tag (Art 5 EuFrÜb; `offen` nur am Karfreitag) gerechnet.
    @key 10001702/p271c/abs1a -/
def verbotenImZeitraum (zeichnung beginn : Datum) (jahre : Nat) : Wertung :=
  if Datum.le zeichnung beginn then rechtzeitigBis (zeichnung.plusMonate (12 * jahre)) beginn else .nein

/-- § 271c Abs 1a: Die Mitarbeiter und Mitgesellschafter und alle Personen, deren Leistungen der Abschlussprüfer in Anspruch nehmen oder kontrollieren kann, sind nur erfasst, wenn sie selbst zugelassene Abschlussprüfer
    sind; sonst gilt Abs 1a nicht (`false`), die Folge für andere Personen sagt die Norm nicht.
    -/
def abs1aErfasst (zugelasseneAbschlusspruefer : Bool) : Bool := zugelasseneAbschlusspruefer

/-- § 271c Abs 2 Satz 1: Nimmt eine der in Abs 1 und 1a genannten Personen innerhalb des Verbotszeitraums eine Organfunktion ein, gilt sie als nicht bestellt (`some false`); sonst sagt die Norm nichts (`none`).
    @key 10001702/p271c/abs2/satz1 -/
def giltAlsBestellt (verbotVerletzt organfunktion : Bool) : Option Bool := if verbotVerletzt && organfunktion then some false else none

/-- § 271c Abs 2 Satz 2: Ihr gebührt für dennoch erbrachte Leistungen kein Entgelt; das gilt auch für die Einnahme einer leitenden Stellung.
    @key 10001702/p271c/abs2/satz2 -/
def entgeltBeiVerbot (verbotVerletzt organfunktionOderLeitendeStellung : Bool) : Option Bool := if verbotVerletzt && organfunktionOderLeitendeStellung then some false else none

theorem unabhaengigkeit_verbot_beispiele :
    verbotsjahre false false = 1 ∧ verbotsjahre true false = 2 ∧ verbotsjahre false true = 2 ∧
    verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 1 = .ja ∧ verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ 1 = .nein ∧
    verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2029, 3, 15⟩ 2 = .ja ∧ verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2029, 3, 16⟩ 2 = .nein ∧
    verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ 1 = .nein ∧ verbotenImZeitraum ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ 1 = .ja ∧
    abs1aErfasst true = true ∧ abs1aErfasst false = false ∧
    giltAlsBestellt true true = some false ∧ giltAlsBestellt true false = none ∧ giltAlsBestellt false true = none ∧
    entgeltBeiVerbot true true = some false ∧ entgeltBeiVerbot true false = none ∧ entgeltBeiVerbot false true = none := by decide +kernel

/-! ## § 271d: Verbotene Nichtprüfungsleistungen bei der Prüfung der Nachhaltigkeitsberichterstattung -/

/-- Eine Leistungsart nach Art. 5 Abs. 1 Unterabs. 2 lit a bis k der Verordnung (EU) Nr. 537/2014. -/
inductive Litera where
  | a | b | c | d | e | f | g | h | i | j | k
  deriving DecidableEq, Repr

/-- § 271d Abs 1 Satz 1 und 2: Verboten sind die in Art. 5 Abs. 1 Unterabs. 2 lit b und c sowie lit e bis k genannten Nichtprüfungsleistungen; für lit a und d sagt § 271d nichts (`none`).
    @key 10001702/p271d/abs1/satz1, 10001702/p271d/abs1/satz2 -/
def verbotenNachParagraph271d : Litera → Option Bool
  | .a => none
  | .d => none
  | _ => some true

/-- § 271d Abs 1 Z 1 und Z 2: Der Zeitraum, in dem die Leistungen verboten sind: zwischen dem Beginn des geprüften Zeitraums und der Abgabe des Zusicherungsvermerks (Z 1, beide Tage eingeschlossen) und, für lit e, auch
    innerhalb des unmittelbar vorausgehenden Geschäftsjahrs (Z 2).
    @key 10001702/p271d/abs1/z1, 10001702/p271d/abs1/z2/satz1, 10001702/p271d/abs1/z2/satz2 -/
def zeitraumErfasst (l : Litera) (leistungstag zeitraumBeginn vermerkstag vorjahrBeginn : Datum) : Bool :=
  (Datum.le zeitraumBeginn leistungstag && Datum.le leistungstag vermerkstag) ||
    (l == Litera.e && Datum.le vorjahrBeginn leistungstag && Datum.lt leistungstag zeitraumBeginn)

/-- § 271d Abs 2: Andere Nichtprüfungsleistungen sind nur zulässig, wenn der Prüfungsausschuss nach ordnungsgemäßer Beurteilung der Gefährdungen und Schutzmaßnahmen zugestimmt hat. Fehlt die Zustimmung oder die
    Beurteilung, sind sie unzulässig (`nein`); liegen beide vor, sagt der Satz nichts weiter (`offen`).
    @key 10001702/p271d/abs2 -/
def andereLeistungZulaessig (zustimmung beurteilungOrdnungsgemaess : Bool) : Wertung := if zustimmung && beurteilungOrdnungsgemaess then .offen else .nein

/-- § 271d Abs 3: Werden verbotene Leistungen dennoch erbracht, gebührt dem Abschlussprüfer oder Netzwerkmitglied dafür kein Entgelt.
    @key 10001702/p271d/abs3 -/
def entgeltFuerVerboteneLeistung (verbotenErbracht : Bool) : Option Bool := if verbotenErbracht then some false else none

theorem unabhaengigkeit_271d_beispiele :
    verbotenNachParagraph271d .a = none ∧ verbotenNachParagraph271d .b = some true ∧ verbotenNachParagraph271d .c = some true ∧ verbotenNachParagraph271d .d = none ∧
    verbotenNachParagraph271d .e = some true ∧ verbotenNachParagraph271d .k = some true ∧
    zeitraumErfasst .b ⟨2027, 6, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = true ∧
    zeitraumErfasst .b ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = false ∧
    zeitraumErfasst .e ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = true ∧
    zeitraumErfasst .e ⟨2025, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = false ∧
    zeitraumErfasst .b ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = true ∧
    zeitraumErfasst .b ⟨2027, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = true ∧
    zeitraumErfasst .b ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = false ∧
    andereLeistungZulaessig true true = .offen ∧ andereLeistungZulaessig true false = .nein ∧ andereLeistungZulaessig false true = .nein ∧
    entgeltFuerVerboteneLeistung true = some false ∧ entgeltFuerVerboteneLeistung false = none := by decide +kernel


/-- Die Ausgangsfälle `neutral` und `neutral271a` sind Testgrundlage vieler Beispiele; ihre Felder werden einzeln festgehalten, damit eine Änderung eines Ausgangswerts auffällt. -/
theorem unabhaengigkeit_ausgangsfaelle :
    neutral.besitztAnteileGesellschaft = false ∧ neutral.besitztAnteileAnderes = false ∧ neutral.anderesVerbunden = .nein ∧ neutral.anderesAnteilPromille = 0 ∧
    neutral.einflussAufAnteile = false ∧ neutral.organGesellschaft = false ∧ neutral.organAnderes = false ∧ neutral.organZuletzt = none ∧
    neutral.geschaeftsjahrBeginn = ⟨2027, 1, 1⟩ ∧ neutral.eintragungFehlt = false ∧ neutral.mitwirkungBuecher = false ∧ neutral.mitwirkungRevision = false ∧
    neutral.managementaufgaben = false ∧ neutral.bewertungsleistungen = .nein ∧ neutral.verbundenMitZ4Person = false ∧ neutral.beschaeftigtAusgeschlossene = false ∧
    neutral.einnahmenanteile = [] ∧ neutral.einnahmenAuchLaufendErwartet = .nein ∧
    neutral271a.einnahmenanteile = [] ∧ neutral271a.einnahmenAuchLaufendErwartet = .nein ∧ neutral271a.beratung = false ∧
    neutral271a.beratungUeberAufzeigenHinaus = .nein ∧ neutral271a.beratungWesentlich = .nein ∧ neutral271a.mitwirkungInformationssysteme = false ∧
    neutral271a.vermerke = 0 ∧ neutral271a.unterbrechungGeschaeftsjahre = 0 := by decide +kernel

/-- Verknüpfung der Gründe: jeder Grund allein genügt, bei Berufsgenossen und Gesellschaften (Mutationstest). -/
theorem unabhaengigkeit_mutationstest :
    ausgeschlossen neutral true { neutral with besitztAnteileGesellschaft := true } .nein = .ja ∧
    ausgeschlossen neutral false { neutral with besitztAnteileGesellschaft := true } .nein = .nein ∧
    ausgeschlossen { neutral with eintragungFehlt := true } false neutral .nein = .ja ∧
    ausgeschlossen neutral false neutral .ja = .ja ∧
    gruende271a { neutral271a with einnahmenanteile := [150, 150, 150, 150, 150], einnahmenAuchLaufendErwartet := .ja } = .ja ∧
    gruende271a { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .ja, beratungWesentlich := .ja } = .ja ∧
    gruende271a { neutral271a with mitwirkungInformationssysteme := true } = .ja ∧ gruende271a { neutral271a with vermerke := 7 } = .ja ∧
    gruende271a { neutral271a with vermerke := 6 } = .nein ∧
    berufsgenosse271a true { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .ja, beratungWesentlich := .ja } .nein = .ja ∧
    berufsgenosse271a true { neutral271a with mitwirkungInformationssysteme := true } .nein = .ja ∧
    berufsgenosse271a false { neutral271a with mitwirkungInformationssysteme := true } .nein = .nein ∧
    berufsgenosse271a false { neutral271a with beratung := true, beratungUeberAufzeigenHinaus := .ja, beratungWesentlich := .ja } .nein = .nein ∧
    berufsgenosse271a false neutral271a .ja = .ja ∧ berufsgenosse271a true neutral271a .nein = .nein ∧
    berufsgenosse271a true { neutral271a with vermerke := 7 } .nein = .nein ∧
    gesellschaft271a [.nein, .nein] false 50 .nein = .nein ∧ gesellschaft271a [.nein, .nein] false 51 .nein = .ja ∧
    gesellschaft271a [.nein, .nein] true 0 .nein = .ja ∧ gesellschaft271a [.nein, .ja] false 0 .nein = .ja ∧ gesellschaft271a [] false 0 .nein = .nein ∧
    gesellschaft271a [.nein, .nein] false 0 .ja = .ja ∧ gesellschaft271a [.nein, .offen] false 0 .nein = .offen ∧
    konzernpruefer271a .ja .nein = .ja ∧ konzernpruefer271a .nein .ja = .ja ∧ konzernpruefer271a .nein .nein = .nein ∧
    zeitraumErfasst .e ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = true ∧
    zeitraumErfasst .e ⟨2025, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = false := by decide +kernel

end AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit
