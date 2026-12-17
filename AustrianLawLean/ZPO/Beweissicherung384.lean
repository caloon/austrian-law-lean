import AustrianLawLean.ZPO.Gutachtenserstattung357
import AustrianLawLean.ZPO.Parteienvortraege176

/-!
# Sicherung von Beweisen (§§ 384 bis 389 ZPO)

Das Modul erfasst die Sicherung von Beweisen (Beweissicherungsverfahren): die Voraussetzungen und das zuständige Gericht (§ 384), die Angaben des Antrags und die Benennung des Gegners (§ 385), das Verfahren und den Inhalt der Entscheidung samt Rechtsmittelausschluss (§ 386), die Ladung des Gegners und den vorzeitigen Beginn in dringenden Fällen (§ 387), die anzuwendenden Vorschriften, die Verwahrung des Protokolls und die Kosten (§ 388) sowie die Verwertung im Rechtsstreit (§ 389). Wo der Text einen unbestimmten Begriff nennt („zu besorgen“, „rechtliches Interesse“, „dringenden Fällen“, „Gefahr am Verzuge“, „nothwendigen Kosten“), ist er eine Wertung der Eingabe. Das Modul enthält auch die Entscheidungen im Beweissicherungsverfahren, auf die die Module `SachverstaendigenVerfahren364` und `Gutachtenserstattung357` verweisen (Rechtsmittel gegen Entscheidungen über die mündliche Erörterung des Befunds, OGH RS0124051).

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 384 (`NOR12020520`), § 385 (`NOR12020521`), § 386 (`NOR12020522`), § 387 (`NOR12020523`), § 388 (`NOR12020524`), § 389 (`NOR12020525`).

Zitate:
* **§ 384 ZPO:**
  * § 384 Abs 1: „Die Vornahme eines Augenscheines oder die Vernehmung von Zeugen und Sachverständigen kann zur Sicherung einer Beweisführung in jeder Lage des Rechtsstreites und selbst noch vor Beginn desselben beantragt werden, wenn zu besorgen ist, dass das Beweismittel sonst verloren oder die Benützung desselben erschwert werde.“
  * § 384 Abs 2: „Diese Beweisaufnahmen können auch, ohne daß die Voraussetzungen des Abs. 1 vorliegen, angeordnet werden, wenn der gegenwärtige Zustand einer Sache festgestellt werden soll und der Antragsteller ein rechtliches Interesse an dieser Feststellung hat.“
  * § 384 Abs 3 Satz 1: „Der Antrag ist bei dem Processgerichte, in dringenden Fällen aber sowie wenn ein Rechtsstreit noch nicht anhängig ist, bei dem Bezirksgerichte anzubringen, in dessen Sprengel die Sachen, welche in Augenschein zu nehmen sind oder die Grundlage des Sachverständigenbeweises zu bilden haben, oder die zu vernehmenden Personen sich befinden.“
  * § 384 Abs 3 Satz 2: „Der Antrag kann zu gerichtlichem Protokoll angebracht werden.“
* **§ 385 ZPO:**
  * § 385 Abs 1 Satz 1: „Die antragstellende Partei hat die Thatsachen, über welche die Beweisaufnahme erfolgen soll, sowie die Beweismittel unter Benennung der zu vernehmenden Zeugen und der allenfalls vorgeschlagenen Sachverständigen anzugeben.“
  * § 385 Abs 1 Satz 2: „Die Gründe, die den Antrag nach § 384 Abs. 1 oder 2 rechtfertigen, sind von der antragstellenden Partei darzulegen.“
  * § 385 Abs 2 Satz 1: „Die antragstellende Partei hat ferner den Gegner zu benennen.“
  * § 385 Abs 2 Satz 2: „Hievon kann nur dann abgesehen werden, wenn sich aus den von der Partei dargelegten Umständen ergibt, dass sie nach Lage der Sache außerstande ist, den Gegner zu bezeichnen.“
* **§ 386 ZPO:**
  * § 386 Abs 1 Satz 1: „Über den Antrag ist ohne vorhergehende mündliche Verhandlung durch Beschluss zu entscheiden.“
  * § 386 Abs 1 Satz 2: „Vor der Entscheidung ist jedoch, sofern nicht Gefahr am Verzuge ist, der Gegner zu vernehmen, falls derselbe bekannt und seine Zustimmung nicht bereits nachgewiesen ist.“
  * § 386 Abs 1 Satz 3: „Der antragstellenden Partei kann vor der Entscheidung aufgetragen werden, die Umstände glaubhaft zu machen, welche die Sicherung des Beweises nothwendig machen.“
  * § 386 Abs 2 Satz 1: „Zur Entscheidung ist bei Gerichtshöfen der Vorsteher des Gerichtshofes oder der Vorsitzende des Senates berufen, welchem die Rechtssache zugewiesen ist.“
  * § 386 Abs 2 Satz 2: „Er fällt die Entscheidung als Einzelrichter.“
  * § 386 Abs 3 Satz 1: „In dem dem Antrage stattgebenden Beschlusse hat das Gericht die Thatsachen, über welche die Beweisaufnahme erfolgen soll, sowie die Beweismittel unter Benennung der zu vernehmenden Zeugen und unter Bestellung der Sachverständigen zu bezeichnen.“
  * § 386 Abs 3 Satz 2: „Zugleich sind die zum Vollzuge der Beweisaufnahme nöthigen Anordnungen zu treffen.“
  * § 386 Abs 3 Satz 3: „Für den unbekannten Gegner kann das Gericht zur Wahrnehmung seiner Rechte bei der Beweisaufnahme einen Curator bestellen.“
  * § 386 Abs 4: „Der Beschluss, welcher dem Antrage stattgibt, kann durch ein Rechtsmittel nicht angefochten werden.“
* **§ 387 ZPO:**
  * § 387 Abs 1: „Der Gegner ist unter Zustellung des Beschlusses und, falls er über den Antrag nicht früher gehört wurde, auch eines Exemplars des von der antragstellenden Partei überreichten Schriftsatzes oder einer Abschrift des über ihren Antrag aufgenommenen Protokolles zu der für die Beweisaufnahme bestimmten Tagsatzung zu laden.“
  * § 387 Abs 2 Satz 1: „In dringenden Fällen kann jedoch noch vor Zustellung des Beschlusses an den bekannten Gegner mit der Beweisaufnahme begonnen werden.“
  * § 387 Abs 2 Satz 2: „Die Bewilligung hiezu kann auf Antrag gleichzeitig mit der Entscheidung über den Antrag auf Zulassung der Beweisaufnahme ertheilt werden.“
  * § 387 Abs 2 Satz 3: „Gegen die Gewährung oder Verweigerung dieser Bewilligung ist ein Rechtsmittel unzulässig.“
* **§ 388 ZPO:**
  * § 388 Abs 1: „Die Beweisaufnahme erfolgt nach den Vorschriften des zweiten, vierten, fünften und sechsten Titels dieses Abschnittes.“
  * § 388 Abs 2 Satz 1: „Das die Beweisaufnahme betreffende Protokoll wird bei dem Gerichte verwahrt, welches die Beweisaufnahme angeordnet hat.“
  * § 388 Abs 2 Satz 2: „Wenn der Rechtsstreit bei einem anderen Gerichte anhängig ist oder anhängig wird, ist das Protokoll dem Processgerichte auf dessen Ersuchen oder auf Antrag einer der Parteien zu übersenden.“
  * § 388 Abs 3 Satz 1: „Die Kosten der Beweisaufnahme werden von der antragstellenden Partei bestritten, unbeschadet eines ihr zustehenden Ersatzanspruches.“
  * § 388 Abs 3 Satz 2: „Dem Gegner sind die nothwendigen Kosten für seine Betheiligung bei der Beweisaufnahme unbeschadet der Entscheidung in der Hauptsache zu ersetzen.“
* **§ 389 ZPO:**
  * § 389 Abs 1: „Jede Partei kann im Verlaufe des Rechtsstreites die zur Sicherung eines Beweises erfolgte Beweisaufnahme benützen.“
  * § 389 Abs 2 Satz 1: „Welcher Einfluss der Einwendung einzuräumen sei, dass die Beweisaufnahme nicht nach den Bestimmungen stattgefunden hat, welche für eine im Laufe des Processes erfolgende Beweisaufnahme gelten, oder dass der Gegner von der Beweisaufnahme nicht oder nicht rechtzeitig verständigt wurde, hat das erkennende Gericht nach §.“
  * § 389 Abs 2 Satz 2: „272 zu würdigen.“
  * § 389 Abs 3: „Im Verlaufe des Rechtsstreites kann eine Ergänzung oder Wiederholung der Beweisaufnahme angeordnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 384 (13 Treffer), § 385 (1 Treffer), § 386 (12 Treffer), § 387 (1 Treffer), § 388 (19 Treffer), § 389 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 384, OGH **RS0130711** (`ECLI:AT:OGH0002:2016:RS0130711`, 9Ob3/16f; 5Ob188/23t; 2023-12-14): »Zwar ist eine Beweissicherung auch im Rahmen eines Prozesses möglich. Hauptanwendungsfall der §§ 384 ff ZPO ist aber das selbstständige Beweissicherungsverfahren, das vor Einleitung eines allfälligen Hauptverfahrens durchgeführt wird. Da die Ergebnisse des Beweissicherungsverfahrens mithelfen, zivilrechtliche Positionen vorab zu klären, trägt die Beweissicherung auch prozessvermeidende Komponenten in sich. Aus den Angaben des Antragstellers muss sich lediglich ein zivilrechtlicher Anspruch ableiten lassen, zu dessen Durchsetzung, Abwehr oder Sicherung eine Beweissicherung nötig ist.« Einordnung: Hauptanwendungsfall der §§ 384 ff ist das selbstständige Beweissicherungsverfahren vor einem Hauptverfahren; aus den Angaben des Antragstellers muss sich lediglich ein zivilrechtlicher Anspruch ableiten lassen, zu dessen Durchsetzung, Abwehr oder Sicherung die Beweissicherung nötig ist; modelliert in `angabenBegruendenAnspruch`.
* § 384, OLG Wien **RW0001062** (`ECLI:AT:OLG0009:2023:RW0001062`, 3R63/23s; 2023-11-28): »Generell erleichtert ein vor der Klage durchgeführtes Beweissicherungsverfahren die Rechtsverfolgung, weshalb dem im Prozess dann obsiegenden Kläger dessen Kosten vom Beklagten zu ersetzen sind.« Einordnung: Ein vor der Klage durchgeführtes Beweissicherungsverfahren erleichtert die Rechtsverfolgung, weshalb dem im Prozess obsiegenden Kläger dessen Kosten vom Beklagten zu ersetzen sind; Rechtssatz eines Gerichts zweiter Instanz zum Kostenersatz, siehe `kostenImHauptprozessErsetzbar`, dort nur als Einordnung (Zweckmäßigkeit: OLG Wien RW0001025).
* § 384, OLG Innsbruck **RI0100083** (`ECLI:AT:OLG0819:2021:RI0100083`, 4R141/21y; 2021-08-24): »Die Bestimmung des § 384 Abs 2 ZPO ist darin zu verstehen, dass eine Beweissicherung auch ohne Nachweis einer Gefährdung im Sinne des Abs 1 zugelassen werden kann, wenn nur ein rechtliches Interesse an der Feststellung des gegenwärtigen Zustands besteht. Diese Bestimmung trachtet danach, die Feststellung von Tatsachen, die sich auf Rechtspositionen des Antragstellers auswirken können, zuzulassen. Nach herrschender Ansicht werden hinsichtlich des rechtlichen Interesses im Beweissicherungsverfahren keine allzu strengen Maßstäbe gesetzt. Der Zustand einer Sache begründet in der Regel dann ein rechtliches Interesse, wenn er die Grundlage eines Anspruchs des Antragstellers oder eines anderen gegen ihn bilden kann, wobei der Anspruch Vorfrage für die Beurteilung des rechtlichen Interesses ist.« Einordnung: Für das rechtliche Interesse nach Abs 2 gelten keine allzu strengen Maßstäbe; der Zustand einer Sache begründet in der Regel ein rechtliches Interesse, wenn er die Grundlage eines Anspruchs des Antragstellers oder eines anderen gegen ihn bilden kann; Rechtssatz eines Gerichts zweiter Instanz, das rechtliche Interesse bleibt in `sicherungNachAbs2` eine Wertung der Eingabe (`offen`, wenn sie nicht gesetzt ist).
* § 384, OGH **RS0084610** (`ECLI:AT:OGH0002:1956:RS0084610`, 1Ob403/56; 2Ob221/00i; 8Ob93/10z; 2010-11-23): »Auch im Beweissicherungsverfahren ist der Revisionsrekurs gegen zwei gleichlautende Beschlüsse unstatthaft. Die Behandlung dieses Revisionsrekurses nach § 16 AußStrG ist nicht möglich.« Einordnung: Auch im Beweissicherungsverfahren ist der Revisionsrekurs gegen zwei gleichlautende Beschlüsse unstatthaft; modelliert in `revisionsrekursGegenGleichlautendeBeschluesse`.
* § 384, OGH **RS0111724** (`ECLI:AT:OGH0002:1999:RS0111724`, 2Ob81/99x; 5Nc2/10d; 2010-02-10): »Im Beweissicherungsverfahren findet der formelle Parteibegriff keine Anwendung. Es ist nicht nur derjenige als "Gegner" und damit als Partei anzusehen, der vom Antragsteller als solcher bezeichnet wird, sondern auch derjenige, dessen materielle Stellung als Anspruchsgegner sich aus den Behauptungen des Antrags im Zusammenhang mit den Behauptungen des später oder erstmalig im Rechtsmittel einschreitenden "Gegners" ergibt. Für die Parteistellung ist es daher nicht erforderlich, dass der "Gegner" tatsächlich im Verfahren auch bereits formell als Partei bezeichnet oder als solcher einbezogen worden ist.« Einordnung: Im Beweissicherungsverfahren gilt nicht der formelle Parteibegriff: Gegner ist auch, wessen materielle Stellung als Anspruchsgegner sich aus den Behauptungen des Antrags und des später einschreitenden Gegners ergibt; modelliert in `gegnerImBeweissicherungsverfahren`.
* § 384, OGH **RS0124051** (`ECLI:AT:OGH0002:2008:RS0124051`, 9Ob47/08i; 2008-08-20): »Der Rechtsmittelausschluss des § 386 Abs 4 ZPO betrifft nur den Beschluss, mit dem dem Beweissicherungsantrag stattgegeben wird. Es ist daher nicht jeder im Beweissicherungsverfahren gefasste Beschluss unanfechtbar. Es wäre auch mit dem Zweck der Beweissicherung unvereinbar, dass Entscheidungen über die mündliche Erörterung des schriftlichen Befunds im Sinn des § 366 ZPO erst mit der nächsten abgesondert anfechtbaren Entscheidung oder überhaupt erst mittels Mängelrüge in der Berufung gegen die Entscheidung in der Hauptsache bekämpft werden könnten.« Einordnung: Der Rechtsmittelausschluss des § 386 Abs 4 betrifft nur den Beschluss, mit dem dem Beweissicherungsantrag stattgegeben wird; Entscheidungen über die mündliche Erörterung des schriftlichen Befunds (§ 366) sind abgesondert anfechtbar; modelliert in `rechtsmittelGegenBeschluss` (Beschluss `erloerterungDesBefunds`).
* § 384, OGH **RS0123228** (`ECLI:AT:OGH0002:2008:RS0123228`, 2Ob247/07y; 2008-01-24): »Die Sicherstellung eines Beweismittels für eine beabsichtigte Prozessführung kann keinesfalls im Rahmen eines Beweissicherungsverfahrens, sondern, wenn überhaupt, in einem nach den Grundsätzen der §§ 378 ff EO durchzuführenden Provisorialverfahren erwirkt werden.« Einordnung: Die Sicherstellung eines Beweismittels für eine beabsichtigte Prozessführung ist nicht im Beweissicherungsverfahren, sondern, wenn überhaupt, im Provisorialverfahren nach den §§ 378 ff EO zu erwirken; modelliert in `sicherstellungImBeweissicherungsverfahren`.
* § 384, OLG Graz **RG0000033** (`ECLI:AT:OLG0639:2003:RG0000033`, 2R58/03x; 2003-05-05): »Zweiseitiger Rekurs im Beweissicherungsverfahren« Einordnung: Zweiseitiger Rekurs im Beweissicherungsverfahren; Rechtssatz eines Gerichts zweiter Instanz, das Rekursverfahren (Zweiseitigkeit) ist nicht modelliert.
* § 384, OGH **RS0040710** (`ECLI:AT:OGH0002:1987:RS0040710`, 1Ob573/87; 1987-04-27): »Der Beschluß, mit dem die Beweissicherung angeordnet wird, ist nicht nur Beweisbeschluß im Sinne des § 277 ZPO, sondern auch ein Beschluß, mit dem das Gericht über den Beweissicherungsanspruch einer Partei abspricht; erwächst dieser Beschluß in Rechtskraft, bleibt das Gericht - im Gegensatz zu den bloß prozeßleitenden Beschlüssen - für die Dauer des Verfahrens daran gebunden.« Einordnung: Der Beschluss, mit dem die Beweissicherung angeordnet wird, ist Beweisbeschluss nach § 277 und zugleich Beschluss über den Beweissicherungsanspruch; erwächst er in Rechtskraft, bleibt das Gericht für die Dauer des Verfahrens daran gebunden; modelliert in `bindungAnBewilligungsbeschluss`.
* § 385, LG **RWN0000034** (`ECLI:AT:LG00239:2021:RWN0000034`, 19R43/21s; 2021-10-22): »Für die Bejahung der Parteistellung im Beweissicherungsverfahren reicht nicht jegliche drohende Inanspruchnahme aus der Sache aus. Dafür ist vielmehr Voraussetzung, dass der Einschreiter als unmittelbarer Gegner des Antragstellers in Betracht kommt. Eine angekündigte Inanspruchnahme im Wege des Regresses durch einen Anspruchsgegner genügt sohin zur Begründung der Parteistellung nicht.« Einordnung: Parteistellung im Beweissicherungsverfahren verlangt, dass der Einschreiter als unmittelbarer Gegner des Antragstellers in Betracht kommt; eine angekündigte Inanspruchnahme im Regress genügt nicht; Rechtssatz eines Landesgerichts, in `gegnerImBeweissicherungsverfahren` die Wertung `anspruchsgegner` (ohne Setzen: `offen`).
* § 386, OGH **RS0074920** (`ECLI:AT:OGH0002:1985:RS0074920`, 1Ob14/85; 3Ob96/90; 7Ob667/90; 3Ob185/94; 1Ob502/96; 8Ob400/97z; 3Ob28/99k; 3Ob240/99m; 7Ob186/00d; 6Ob121/00p; 9ObA340/00s; 1Ob106/01x; 9ObA111/01s; 3Ob111/01x; 6Ob281/01v; 9ObA237/02x; 9Ob255/02v; 7Ob120/03b; 7Ob295/02m; 2Ob63/03h; 7Ob141/03s; 3Ob106/03i; 3Ob208/03i; 16Ok10/04; 3Ob27/06a; 7Ob264/06h; 16Ok4/07; 4Ob176/07x; 2Ob77/08z; 5Ob103/08w; 10Ob56/08w; 7Ob278/08w; 16Ok5/09; 6Ob51/09g; 5Ob98/09m; 1Ob61/10t; 17Ob11/10g; 7Ob166/10b; 2Ob140/10t; 4Ob143/10y; 1Ob156/10p (1Ob157/10k); 7Ob204/10s; 3Ob230/11m; 1Ob218/11g; 3Ob38/12b; 4Ob85/12x; 5Ob82/12p; 10Ob4/13f; 8Ob42/14f; 3Ob187/14t; 2Ob100/14s; 4Ob194/14d; 3Ob191/14f; 5Ob50/17i; 3Ob41/18b; 5Ob172/19h; 6Ob71/20i (6Ob189/20t); 9Ob52/20t; 7Ob59/21h; 7Ob188/21d; 6Ob162/21y; 1Ob44/23m; 4Ob195/23i; 6Ob65/26s; 2026-06-09): »Zur Chancengleichheit und damit zu den Garantien des Art 6 Abs 1 MRK gehört die Gewährleistung des rechtlichen Gehörs. Das rechtliche Gehör im Sinn dieser Bestimmung wird nicht nur dann verletzt, wenn einer Partei die Möglichkeit, sich im Verfahren zu äußern, überhaupt genommen wird, sondern auch dann, wenn einer gerichtlichen Entscheidung Tatsachen und Beweisergebnisse zugrunde gelegt werden, zu denen sich die Beteiligten nicht äußern konnten. Das Gericht hat daher den Parteien Verfahrensvorgänge, die erkennbar für sie wesentliche Tatsachen betreffen, bekanntzugeben und ihnen die Möglichkeit zu eröffnen, dazu Stellung zu nehmen. Eine Beweisaufnahme ohne Zuziehung der Parteien führt noch nicht zur Verletzung des rechtlichen Gehörs. Es genügt, dass sich eine Partei zu den Tatsachen und Beweisergebnissen vor der Entscheidung äußern kann.« Einordnung: Das rechtliche Gehör nach Art 6 Abs 1 EMRK verlangt, dass den Parteien die für sie wesentlichen Verfahrensvorgänge bekanntgegeben und Gelegenheit zur Stellungnahme gegeben wird; eine Beweisaufnahme ohne Zuziehung der Parteien verletzt es noch nicht, wenn sich die Partei vor der Entscheidung äußern kann; Einordnung zu § 386 Abs 1 Satz 2 (Vernehmung des Gegners vor der Entscheidung), nicht als eigene Regel modelliert.
* § 386, OGH **RS0040715** (`ECLI:AT:OGH0002:1987:RS0040715`, 7Ob621/87; 8Ob648/89; 7Ob609/94; 8Ob61/00d; 7Ob120/03b; 6Ob252/10t; 6Ob82/11v; 1Ob64/13p; 2013-05-21): »§ 386 Abs 4 ZPO schließt Rechtsmittel gegen die Beweissicherung bewilligende Beschlüsse des Erstgerichtes grundsätzlich aus. Auch die Bejahung der Zuständigkeit des die Beweissicherung bewilligenden Gerichtes kann daher nicht im Rechtsmittelwege überprüft werden.« Einordnung: Der Rechtsmittelausschluss des § 386 Abs 4 gilt grundsätzlich für Beschlüsse des Erstgerichts, die die Beweissicherung bewilligen; auch die Bejahung der Zuständigkeit des bewilligenden Gerichts kann daher nicht im Rechtsmittelweg überprüft werden; modelliert in `rechtsmittelGegenBeschluss` (Beschluss `bewilligung`) und `zustaendigkeitsBejahungUeberpruefbar`.
* § 386, LG **RFE0100003** (`ECLI:AT:LG00929:2011:RFE0100003`, 1R184/11h; 2011-07-01): »Da die Antragsabweisung in einem selbständigen Beweissicherungsverfahrens einer Verweigerung der Verfahrenseinleitung gleichkommt, handelt es sich bei der Entscheidung über den verfahrenseinleitenden Antrag nicht bloß um einen „verfahrensleitenden“ Beschluss. Unter Berücksichtigung der neuen Rechtslage zu § 521a ZPO ist daher von der Zweiseitigkeit des Rekursverfahrens auszugehen.« Einordnung: Die Antragsabweisung in einem selbständigen Beweissicherungsverfahren kommt einer Verweigerung der Verfahrenseinleitung gleich; es ist daher von einem zweiseitigen Rekursverfahren auszugehen; Rechtssatz eines Landesgerichts, das Rekursverfahren (Zweiseitigkeit, § 521a) ist nicht modelliert.
* § 386, LG **RKL0000009** (`ECLI:AT:LGKL729:2006:RKL0000009`, 3R99/06b; 2006-03-15): »Der Rechtsmittelausschluss hinsichtlich der die Beweissicherungsmaßnahmen anordnenden Beschlüsse gilt nicht für Rekurse gegen die Bestimmung von im Rahmen des Beweissicherungsverfahrens anerlaufener Sachverständigengebühren. Dem Antragsgegner im Beweissicherungsverfahren steht gegen den Sachverständigengebührenbestimmungsbeschluss ein Rekursrecht zu.« Einordnung: Der Rechtsmittelausschluss gilt nicht für Rekurse gegen die Bestimmung der im Beweissicherungsverfahren angelaufenen Sachverständigengebühren; dem Antragsgegner steht dagegen ein Rekursrecht zu; Rechtssatz eines Landesgerichts, in `rechtsmittelGegenBeschluss` (Beschluss `sachverstaendigengebuehren`) nur als `offen`.
* § 386, OGH **RS0117678** (`ECLI:AT:OGH0002:2003:RS0117678`, 7Ob120/03b; 2003-05-28): »Im Verfahren zur Beweissicherung durch Sachverständige ist ausschließlich die Befundnahme vorzunehmen, die Erstattung eines Gutachtens über strittige Fragen bildet nicht den Gegenstand eines Beweissicherungsverfahrens. Es hat aber auch dann bei der Unanfechtbarkeit eines die Beweissicherung bewilligenden Beschlusses zu bleiben, wenn der Beweissicherungsantrag und der darüber ergehende Beschluss über die eigentliche Befundaufnahme hinausgingen und bereits Elemente eines Gutachtensauftrages enthielten. Ein allfällig auftragsgemäß erstattetes, über die Befundaufnahme hinausgehendes Gutachten wäre im (nachfolgenden) Prozess unbeachtlich.« Einordnung: Im Beweissicherungsverfahren durch Sachverständige ist ausschließlich die Befundnahme vorzunehmen; ein Beschluss, der über die Befundaufnahme hinausgeht und bereits Elemente eines Gutachtensauftrags enthält, bleibt unanfechtbar; ein darüber hinausgehendes Gutachten wäre im Prozess unbeachtlich; modelliert in `gutachtenUeberBefundHinausBeachtlich` und `rechtsmittelGegenBeschluss` (Beschluss `bewilligung`).
* § 388, OGH **RS0036022** (`ECLI:AT:OGH0002:1983:RS0036022`, 1Ob588/83; 7Ob573/91; 6Ob98/00f; 6Ob235/01d; 10Ob88/04w; 9Ob7/09h; 9Ob50/10h; 6Ob82/11v; 1Ob55/11m; 5Ob188/23t; 10Ob50/23k; 2024-11-19): »Den Ersatz der Kosten des Beweissicherungsverfahrens kann der Antragsteller grundsätzlich nur als Teil der Prozesskosten des Hauptprozesses ersetzt verlangen, weil auch dieser Kostenersatzanspruch akzessorisch ist.« Einordnung: Den Ersatz der Kosten des Beweissicherungsverfahrens kann der Antragsteller grundsätzlich nur als Teil der Prozesskosten des Hauptprozesses ersetzt verlangen, weil auch dieser Kostenersatzanspruch akzessorisch ist; modelliert in `kostenersatzSelbstaendigGeltendzumachen` und `kostenImHauptprozessErsetzbar`.
* § 388, OGH **RS0036014** (`ECLI:AT:OGH0002:1965:RS0036014`, 8Ob304/65; 1Ob588/83; 7Ob573/91; 6Ob98/00f; 6Ob235/01d; 10Ob88/04w; 1Ob196/16d; 10Ob50/23k; 2024-11-19): »Selbständige Geltendmachung des Anspruches auf Ersatz der Kosten einer Beweissicherung, wenn feststeht, dass es zu einem Hauptprozess nicht mehr kommen wird.« Einordnung: Der Anspruch auf Ersatz der Kosten einer Beweissicherung kann selbständig geltend gemacht werden, wenn feststeht, dass es zu einem Hauptprozess nicht mehr kommt; modelliert in `kostenersatzSelbstaendigGeltendzumachen`.
* § 388, OLG Wien **RW0001025** (`ECLI:AT:OLG0009:2022:RW0001025`, 3R135/22b; 2022-08-10): »Die Kosten der Beweissicherung muss der Beklagte dem Kläger im nachfolgenden Prozess nur dann ersetzen, wenn der Beweissicherungsantrag für die Rechtsverfolgung zweckmäßig war.« Einordnung: Die Kosten der Beweissicherung muss der Beklagte dem Kläger im nachfolgenden Prozess nur ersetzen, wenn der Beweissicherungsantrag für die Rechtsverfolgung zweckmäßig war; Rechtssatz eines Gerichts zweiter Instanz, Wertung `zweckmaessig` in `kostenImHauptprozessErsetzbar`.
* § 388, OLG Wien **RW0000319** (`ECLI:AT:OLG0009:1999:RW0000319`, 14R235/98a; 1R6/18m; 2018-01-29): »§ 388 Abs 3 ZPO gilt auch für jene Beweissicherungsverfahren, die im Zuge eines bereits anhängigen Rechtsstreites abgeführt werden.« Einordnung: § 388 Abs 3 gilt auch für Beweissicherungsverfahren, die im Zuge eines bereits anhängigen Rechtsstreits geführt werden; Rechtssatz eines Gerichts zweiter Instanz, in `kostenDerBeweisaufnahme` ohnehin ohne Einschränkung auf selbständige Verfahren modelliert.
* § 388, OLG Wien **RW0000901** (`ECLI:AT:OLG0009:2018:RW0000901`, 1R6/18m; 2018-01-29): »Wenn eine Beweissicherung im Rahmen eines an­hängigen Prozesses geltend gemacht wird, gilt dessen Streitwert auch für die Beweissicherung, selbst wenn die Beweissicherung nur einen von mehreren in der Klage geltend gemachten Ansprüchen betrifft.« Einordnung: Wird die Beweissicherung im Rahmen eines anhängigen Prozesses geltend gemacht, gilt dessen Streitwert auch für die Beweissicherung, selbst wenn sie nur einen von mehreren Ansprüchen betrifft; Rechtssatz eines Gerichts zweiter Instanz zur Bemessungsgrundlage, nicht modelliert.
* § 388, OGH **RS0040347** (`ECLI:AT:OGH0002:1965:RS0040347`, 2Ob121/65 (2Ob122/65); 1Ob64/13p; 2013-05-21): »Unzulässigkeit des Rekurses gegen den Beschluss des Rekursgerichtes, mit dem dieses in Abänderung des Beschlusses erster Instanz die Beweissicherung bewilligt und zugleich den Sachverständigen bestellt hat.« Einordnung: Der Rekurs gegen den Beschluss des Rekursgerichts, mit dem dieses in Abänderung des Erstbeschlusses die Beweissicherung bewilligt und zugleich den Sachverständigen bestellt hat, ist unzulässig; modelliert in `rechtsmittelGegenBeschluss` (Beschluss `bewilligungDurchRekursgericht`).
* § 388, OLG Wien **RW0000724** (`ECLI:AT:OLG0009:2012:RW0000724`, 16R270/11k; 2012-01-20): »Der Antragsgegner hat die Kosten der Beteiligung an einer Befundaufnahme durch den Sachverständigen in einem Beweissicherungsverfahren binnen vier Wochen ab dieser Befundaufnahme und nicht erst ab Zustellung des schriftlichen Befundes des Sachverständigen zu verzeichnen (geltend zu machen).« Einordnung: Der Antragsgegner hat die Kosten der Beteiligung an einer Befundaufnahme binnen vier Wochen ab dieser Befundaufnahme und nicht erst ab Zustellung des schriftlichen Befundes zu verzeichnen; Rechtssatz eines Gerichts zweiter Instanz zur Kostenverzeichnung (Frist), nicht modelliert.
* § 389, OGH **RS0040390** (`ECLI:AT:OGH0002:1988:RS0040390`, 4Ob52/88 (4Ob55/88); 1988-07-12): »Unanfechtbar nach § 291 Abs 2 und § 389 Abs 3 ZPO sind auch jene Beschlüsse, durch welche im Zuge des Beweissicherungsverfahrens die Ergänzung oder Wiederholung einer Beweisaufnahme angeordnet wird. Bem: Rechtssatz stammt aus OGH R II 135/20 vom 10. 8. 1920 (SZ 2/79)« Einordnung: Unanfechtbar nach § 291 Abs 2 und § 389 Abs 3 sind auch die Beschlüsse, durch die im Beweissicherungsverfahren die Ergänzung oder Wiederholung einer Beweisaufnahme angeordnet wird; modelliert in `rechtsmittelGegenBeschluss` (Beschluss `ergaenzungOderWiederholung`).

Gelesen und als nicht einschlägig gestrichen (Rechtssätze ohne Bezug auf das Beweissicherungsverfahren der ZPO (Nebenintervention und Gläubigerwechsel RS0035811, Provisorialverfahren und Art 6 EMRK RS0028350, Auskunftsrecht nach dem PSG RS0127007, Inventarserrichtung RS0007726)): RS0035811, RS0028350, RS0127007, RS0007726.

## Spannungen

Eine belegte Spannung zwischen Wortlaut und Rechtsprechung gibt es in diesem Abschnitt nicht. Der Rechtssatz OGH RS0124051 widerspricht dem Wortlaut des § 386 Abs 4 nicht: Der Absatz nennt nur den Beschluss, ‚welcher dem Antrage stattgibt‘; die Entscheidungen über die mündliche Erörterung des Befunds regelt er nicht (`rechtsmittelGegenBeschluss`). Die Spannung zu § 366 Abs 1 (LG RLI0000010 zur Verwerfung der Ablehnung im Beweissicherungsverfahren) steht in `SachverstaendigenVerfahren364`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Entscheider (§ 386 Abs 2 Satz 1):** „der Vorsteher des Gerichtshofes oder der Vorsitzende des Senates“: Der Text nennt beide, ohne zu sagen, wann welcher entscheidet; das Modell liest die beiden als Alternativen und lässt beide als berufen gelten (Lesart, `zurEntscheidungBerufen`); die andere Lesart, dass nur einer von beiden berufen ist, würde für den anderen `ausgeschlossen` geben. Der Satz `entscheider_386_lesart` zeigt die Gleichbehandlung der beiden und den Ausschluss des Senats; welcher es im Einzelfall ist, sagt das Modell nicht.
* **Vernehmung des Gegners (§ 386 Abs 1 Satz 2):** ‚Gefahr am Verzug‘ ist eine Wertung der Eingabe; ob eine Verletzung der Vernehmungspflicht einen Verfahrensmangel begründet, sagt der Text nicht und wird nicht geregelt (zum rechtlichen Gehör: OGH RS0074920, nicht als eigene Regel modelliert).
* **Unbekannter Gegner (§ 387 Abs 1):** Der Absatz verlangt die Ladung ‚des Gegners‘ und sagt nicht, was für einen unbekannten Gegner gilt; das Modell lässt die Pflicht dann entfallen (`ladungDesGegnersErfuellt`: `nichtGeregelt`); § 386 Abs 3 Satz 3 kennt für ihn den Curator.
* **Sachverständige im Antrag (§ 385 Abs 1 Satz 1):** Der Text verlangt die Benennung der zu vernehmenden Zeugen und ‚allenfalls vorgeschlagenen Sachverständigen‘; eine Pflicht zum Vorschlag von Sachverständigen besteht nach dem Text nicht, die Pflicht zur Benennung der Zeugen schon (`antragsangabenErfuellt`).
* **Titel (§ 388 Abs 1):** „nach den Vorschriften des zweiten, vierten, fünften und sechsten Titels dieses Abschnittes“: Welche Beweisart zu welchem Titel gehört, wurde nicht abgefragt; das Modell nimmt die Nummern als Eingabe (`vorschriftenAnwendbar`) und nennt sie nicht den Modulen zu.
* **Satzteilung (§ 389 Abs 2):** Der RIS-Text zerlegt § 389 Abs 2 an der Abkürzung „§.“ in zwei Stellen; beide gehören zu `einwendungNachParagraph272Wuerdigen`.
* **Rekursverfahren:** Der Text sagt nichts zur Einseitigkeit oder Zweiseitigkeit eines Rekurses; Landesgerichte nehmen die Zweiseitigkeit an (LG RFE0100003, OLG Graz RG0000033); das Rekursverfahren ist nicht modelliert.

## Befunde

Das Modul `Beweissicherung384` bildet die Paragraphen 384 bis 389 in 39 Definitionen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Voraussetzungen und Gericht (`voraussetzungen_384_beispiele`, `abs2_unabhaengig_von_abs1`, `abs2_genuegt_ohne_abs1`, `lage_gleichgueltig`, `zustaendigkeit_384_beispiele`):** Abs 1 und Abs 2 als zwei Befugnisse, die unabhängig voneinander gelten (für jede Besorgnis und jede Lage; `befugnisNachAbs1Oder2` prüft nur die sachliche Voraussetzung, nicht die Angaben des Antrags nach § 385 und die Form nach § 384 Abs 3); die Lage des Rechtsstreits ist gleichgültig; das Bezirksgericht ist zuständig, wenn ein Rechtsstreit nicht anhängig ist oder ein dringender Fall vorliegt.
* **Angaben des Antrags (`angaben_385_beispiele`, `gegner_ausnahme_entlastet`, `gegner_ohne_ausnahme_verfehlt`):** Die vier Angaben mit der Ausnahme bei der Benennung des Gegners (`nurWenn`), die `gegnerBenannt` selbst aufruft (liegt die Ausnahme vor, ist die fehlende Benennung keine verfehlte Pflicht) und die Parteistellung nach dem materiellen Parteibegriff.
* **Entscheidung (`entscheidung_386_beispiele`, `rechtsmittel_386_beispiele`, `rechtsmittelausschluss_nicht_pauschal`):** Die Vernehmung des Gegners hängt von drei Voraussetzungen ab (bekannt, Zustimmung nicht nachgewiesen, keine Gefahr am Verzug; bei offener Voraussetzung bleibt das Ergebnis offen, auch wenn der Gegner vernommen wurde); der Rechtsmittelausschluss gilt für die bewilligenden und die ergänzenden Beschlüsse, nicht für die Entscheidungen über die Erörterung des Befunds.
* **Ladung und Kosten (`ladung_387_beispiele`, `durchfuehrung_388_beispiele`, `kosten_388_beispiele`, `ersatz_unabhaengig_von_hauptsache`):** Die Ladung samt Zustellung des Beschlusses und der Schriftsätze; die Titel an den Grenzen; die Kostentragung des Antragstellers und der Ersatz an den Gegner.
* **Verwertung (`verwertung_389_beispiele`):** Benützung im Rechtsstreit, Würdigung nach § 272, Ergänzung.

**Annahmen:**

* Die Zerlegung des RIS-Textes ist nicht künstlich; jeder Absatz und Satz ist einer eigenen Stelle zugeordnet; der an der Abkürzung „§.“ geteilte Satz des § 389 Abs 2 ist derselben Definition zugeordnet.
* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* „kann … wenn“ in § 384 Abs 1 und 2 und § 387 Abs 2 Satz 1 ist eine Befugnis (`befugnis`) mit der genannten Voraussetzung als notwendiger Bedingung (Annahme; der Text sagt es nicht ausdrücklich); „nur dann“ in § 385 Abs 2 Satz 2 ist `nurWenn`.
* Für den unbekannten Gegner entfällt die Pflicht zur Ladung (§ 387 Abs 1), weil niemand geladen werden kann; der Text sagt es nicht.

## Nicht modelliert

Nicht abgebildet sind das Rekursverfahren und seine Zweiseitigkeit (LG RFE0100003, OLG Graz RG0000033), die Bemessungsgrundlage der Kosten (OLG Wien RW0000901), die Frist zur Kostenverzeichnung durch den Antragsgegner (OLG Wien RW0000724) und der Kostenersatz nach der Sache selbst (OLG Wien RW0001062 ist nur als Einordnung geführt). Der Kern des Gesetzestextes ist vollständig zugeordnet.

## Mutationstest

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 96 Mutanten, 93 gültig, 91 getötet, 2 überlebt, 3 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (4 von 13):** `lage_gleichgueltig`, `rechtsmittelausschluss_nicht_pauschal`, `kosten_388_beispiele`, `ersatz_unabhaengig_von_hauptsache`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (13):** `sicherungNachAbs1`, `angabenBegruendenAnspruch`, `antragZuProtokollMoeglich`, `absehenVonGegnerbenennung`, `muendlicheVerhandlungVorEntscheidung`, `entscheidetAlsEinzelrichter`, `rechtsmittelGegenBeschluss`, `rechtsmittelGegenBewilligungOderVerweigerung`, `protokollVerwahrtBeimAnordnendenGericht`, `kostenDerBeweisaufnahme`, `gegnerKostenErsatz`, `kostenersatzSelbstaendigGeltendzumachen`, `kostenImHauptprozessErsetzbar`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 25 gebildet, 25 gültig, 25 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Nach dem Review (17. Dezember 2026), geänderte Definitionen erneut geprüft** (`gegnerBenannt`, `befugnisNachAbs1Oder2` (früher `beweissicherungZulaessig`), `zurEntscheidungBerufen`; `-j 2`): 8 Mutanten, 6 gültig, 5 getötet, 1 überlebt (gleichwertig: Vertauschung der Argumente von `Wertung.und` in `befugnisNachAbs1Oder2`), 2 ungültig. Dazu drei gezielte Handmutanten, alle getötet: `| .nichtGeregelt => .nichtGeregelt` → `| .besteht => .nichtGeregelt` in `gegnerBenannt` (der alte Fehler der Verkettung); `Wertung.oder` → `Wertung.und` in `befugnisNachAbs1Oder2`; der Vorsitzende des Senats `.besteht` → `.ausgeschlossen` in `zurEntscheidungBerufen` (bricht `entscheider_386_lesart`). Der Baustein `pflichtWennVoraussetzung` (in `Gutachtenserstattung357` geändert) geht hier in `gegnerVorEntscheidungZuVernehmen` und `ladungDesGegnersErfuellt` ein; das Beispiel mit offener Gefahr und erfüllter Pflicht lautet jetzt `offen`.
* **Überlebende:**
  * `sicherungNachAbs2` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
  * `befugnisNachAbs1Oder2` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `sicherungNachAbs1`: `befugnis besorgnis` → `(match _lage with | .vorBeginn => befugnis besorgnis | .imVerlauf => .nichtGeregelt)` bricht `lage_gleichgueltig`, `voraussetzungen_384_beispiele`.
  * `gegnerKostenErsatz`: `Ausgang.ausWertung notwendigeKosten` → `(if _hauptsacheZugunstenDesGegners then .nichtGeregelt else Ausgang.ausWertung notwendigeKosten)` bricht `ersatz_unabhaengig_von_hauptsache`, `kosten_388_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 384, 385, 386, 387, 388, 389 ZPO, OGH RS0124051, RS0040715, RS0111724, RS0036022, RS0040390, RS0130711 | `voraussetzungen_384_beispiele`, `angaben_385_beispiele`, `entscheidung_386_beispiele`, `rechtsmittel_386_beispiele`, `ladung_387_beispiele`, `kosten_388_beispiele`, `verwertung_389_beispiele`

namespace AustrianLawLean.ZPO.Beweissicherung384

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Parteienvortraege176 (nurWenn)
open AustrianLawLean.ZPO.Gutachtenserstattung357 (pflichtWennVoraussetzung)

/-! ## Voraussetzungen (§ 384 Abs 1 und 2) -/

/-- Lage des Rechtsstreits, in der der Antrag auf Sicherung des Beweises gestellt wird. -/
inductive Lage384 where
  /-- Ein Rechtsstreit ist noch nicht anhängig (selbständiges Beweissicherungsverfahren). -/
  | vorBeginn
  /-- Der Rechtsstreit ist anhängig. -/
  | imVerlauf
  deriving DecidableEq, Repr

/-- Kann die Vornahme eines Augenscheins oder die Vernehmung von Zeugen und Sachverständigen zur Sicherung einer Beweisführung beantragt werden? Eine Befugnis, wenn zu besorgen ist, dass das Beweismittel sonst verloren oder die Benützung erschwert werde (Wertung): `ja` besteht, `nein` ausgeschlossen, `offen` offen. Die Lage des Rechtsstreits spielt keine Rolle: in jeder Lage und selbst vor Beginn (Satz `lage_gleichgueltig`).
    * @key p384/abs1 -/
def sicherungNachAbs1 (besorgnis : Wertung) (_lage : Lage384) : Ausgang :=
  befugnis besorgnis

/-- Können diese Beweisaufnahmen auch ohne die Voraussetzungen des Abs 1 angeordnet werden? Eine Befugnis, wenn der gegenwärtige Zustand einer Sache festgestellt werden soll und der Antragsteller ein rechtliches Interesse an dieser Feststellung hat (Wertung): feststehend fehlt eines von beiden `ausgeschlossen`, sonst `ja` besteht, `offen` offen. Für das rechtliche Interesse gelten keine allzu strengen Maßstäbe (OLG Innsbruck RI0100083; als Rechtssatz eines Gerichts zweiter Instanz nicht als eigene Regel modelliert).
    * @key p384/abs2 -/
def sicherungNachAbs2 (zustandFestzustellen : Bool) (rechtlichesInteresse : Wertung) : Ausgang :=
  befugnis (Wertung.und (Wertung.ofBool zustandFestzustellen) rechtlichesInteresse)

/-- Besteht die Befugnis zur Beweissicherung nach Abs 1 oder Abs 2? Die sachliche Voraussetzung: Eine Befugnis, wenn die Voraussetzungen eines der beiden Absätze vorliegen (`oder`); Abs 2 gilt ohne die Voraussetzungen des Abs 1 (Sätze `abs2_unabhaengig_von_abs1`, `abs2_genuegt_ohne_abs1`). Die Angaben des Antrags (§ 385: `antragsangabenErfuellt`, `gruendeDargelegt`, `gegnerBenannt`) und die Form (§ 384 Abs 3) sind hier nicht geprüft; ob die Beweissicherung im Ganzen zulässig ist, folgt erst aus allen diesen Bausteinen.
    * Keine eigene Stelle des Gesetzes; fasst Abs 1 und Abs 2 zusammen. -/
def befugnisNachAbs1Oder2 (besorgnis : Wertung) (_lage : Lage384) (zustandFestzustellen : Bool) (rechtlichesInteresse : Wertung) : Ausgang :=
  befugnis (Wertung.oder besorgnis (Wertung.und (Wertung.ofBool zustandFestzustellen) rechtlichesInteresse))

/-- Genügen die Angaben des Antragstellers? Ja (`besteht`), wenn sich aus ihnen lediglich ein zivilrechtlicher Anspruch ableiten lässt, zu dessen Durchsetzung, Abwehr oder Sicherung die Beweissicherung nötig ist (Wertung; OGH RS0130711): `ja` besteht, `nein` ausgeschlossen, `offen` offen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 384. -/
def angabenBegruendenAnspruch (anspruchAbleitbar : Wertung) : Ausgang :=
  befugnis anspruchAbleitbar

/-- Kann die Sicherstellung eines Beweismittels für eine beabsichtigte Prozessführung im Beweissicherungsverfahren erwirkt werden? Nein (`ausgeschlossen`; OGH RS0123228: nur im Provisorialverfahren nach den §§ 378 ff EO); geht es nicht um eine solche Sicherstellung, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 384. -/
def sicherstellungImBeweissicherungsverfahren (sicherstellungEinesBeweismittels : Bool) : Ausgang :=
  if sicherstellungEinesBeweismittels then .ausgeschlossen else .nichtGeregelt

/-! ## Gericht und Form des Antrags (§ 384 Abs 3) -/

/-- Ist der Antrag bei dem Bezirksgericht anzubringen, in dessen Sprengel sich die Sachen oder die zu vernehmenden Personen befinden? Ja (`besteht`), wenn ein Rechtsstreit noch nicht anhängig ist; ist er anhängig, nur in dringenden Fällen (Wertung): `ja` besteht, `nein` ausgeschlossen (dann beim Prozessgericht), `offen` offen.
    * @key p384/abs3/satz1 -/
def antragBeimBezirksgericht (rechtsstreitAnhaengig : Bool) (dringenderFall : Wertung) : Ausgang :=
  if rechtsstreitAnhaengig then befugnis dringenderFall else .besteht

/-- Kann der Antrag zu gerichtlichem Protokoll angebracht werden? Ja (`besteht`).
    * @key p384/abs3/satz2 -/
def antragZuProtokollMoeglich : Ausgang := .besteht

/-- Ist die Bejahung der Zuständigkeit durch das die Beweissicherung bewilligende Gericht im Rechtsmittelweg überprüfbar? Nein (`ausgeschlossen`; OGH RS0040715), wenn das Erstgericht die Beweissicherung bewilligt hat; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 386 Abs 4. -/
def zustaendigkeitsBejahungUeberpruefbar (erstgerichtlicheBewilligung : Bool) : Ausgang :=
  if erstgerichtlicheBewilligung then .ausgeschlossen else .nichtGeregelt

/-! ## Angaben des Antrags (§ 385) -/

/-- Hat die antragstellende Partei die Tatsachen, über die die Beweisaufnahme erfolgen soll, sowie die Beweismittel angegeben und, wenn Zeugen vernommen werden sollen, diese benannt? Pflicht erfüllt (`besteht`), wenn alles angegeben ist, sonst verfehlt (`ausgeschlossen`). Vorgeschlagene Sachverständige sind nur ‚allenfalls‘ zu benennen; das Fehlen einer Benennung verfehlt die Pflicht nicht.
    * @key p385/abs1/satz1 -/
def antragsangabenErfuellt (tatsachenAngegeben beweismittelAngegeben zeugenBeantragt zeugenBenannt : Bool) : Ausgang :=
  if tatsachenAngegeben && beweismittelAngegeben && (!zeugenBeantragt || zeugenBenannt) then .besteht else .ausgeschlossen

/-- Hat die antragstellende Partei die Gründe dargelegt, die den Antrag nach § 384 Abs 1 oder 2 rechtfertigen? Pflicht erfüllt (`besteht`), wenn dargelegt, sonst verfehlt (`ausgeschlossen`).
    * @key p385/abs1/satz2 -/
def gruendeDargelegt (dargelegt : Bool) : Ausgang :=
  if dargelegt then .besteht else .ausgeschlossen

/-- Kann von der Benennung des Gegners abgesehen werden? Nur dann, wenn sich aus den von der Partei dargelegten Umständen ergibt, dass sie nach Lage der Sache außerstande ist, den Gegner zu bezeichnen (Wertung; `nurWenn`): `ja` nichtGeregelt (kein Umkehrschluss), `nein` ausgeschlossen, `offen` offen.
    * @key p385/abs2/satz2 -/
def absehenVonGegnerbenennung (ausserstandeGegnerZuBezeichnen : Wertung) : Ausgang :=
  nurWenn ausserstandeGegnerZuBezeichnen

/-- Hat die antragstellende Partei den Gegner benannt? Pflicht erfüllt (`besteht`), wenn benannt; sonst nur im Rahmen der Ausnahme des Satzes 2: Liegt sie vor (`absehenVonGegnerbenennung` ist dort `nichtGeregelt`, eine nur notwendige Bedingung), ist die Pflicht entfallen (`nichtGeregelt`); fehlt sie, ist die Pflicht verfehlt (`ausgeschlossen`); ist sie offen, bleibt es `offen`. Die Verkettung zeigen die Sätze `gegner_ausnahme_entlastet` und `gegner_ohne_ausnahme_verfehlt`.
    * @key p385/abs2/satz1 -/
def gegnerBenannt (benannt : Bool) (ausserstandeGegnerZuBezeichnen : Wertung) : Ausgang :=
  if benannt then .besteht
  else match absehenVonGegnerbenennung ausserstandeGegnerZuBezeichnen with
    | .nichtGeregelt => .nichtGeregelt
    | .offen => .offen
    | _ => .ausgeschlossen

/-- Ist der Einschreiter Gegner und damit Partei des Beweissicherungsverfahrens? Ja (`besteht`), wenn der Antragsteller ihn bezeichnet hat; sonst nach der materiellen Stellung als Anspruchsgegner, die sich aus den Behauptungen des Antrags und des einschreitenden Gegners ergibt (Wertung, OGH RS0111724: nicht der formelle Parteibegriff): `ja` besteht, `nein` nichtGeregelt, `offen` offen. Eine bloß angekündigte Inanspruchnahme im Regress begründet nach einem Landesgericht keine Parteistellung (LG RWN0000034; Wertung `anspruchsgegner` dann `nein`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 384 bis 388. -/
def gegnerImBeweissicherungsverfahren (vomAntragstellerBezeichnet : Bool) (anspruchsgegner : Wertung) : Ausgang :=
  if vomAntragstellerBezeichnet then .besteht else Ausgang.ausWertung anspruchsgegner

/-! ## Entscheidung (§ 386) -/

/-- Findet vor der Entscheidung über den Antrag eine mündliche Verhandlung statt? Nein (`ausgeschlossen`): Es wird ohne mündliche Verhandlung durch Beschluss entschieden.
    * @key p386/abs1/satz1 -/
def muendlicheVerhandlungVorEntscheidung : Ausgang := .ausgeschlossen

/-- Ist der Gegner vor der Entscheidung zu vernehmen? Pflicht, wenn nicht Gefahr am Verzuge ist (Wertung), der Gegner bekannt ist und seine Zustimmung nicht bereits nachgewiesen ist; die Pflicht ist erfüllt (`besteht`), wenn er vernommen wurde, verfehlt (`ausgeschlossen`), wenn nicht; steht die Voraussetzung nicht fest, bleibt die Verfehlung `offen`; fehlt sie, regelt Satz 2 nichts (`nichtGeregelt`). Eine Beweisaufnahme ohne Zuziehung der Parteien verletzt das rechtliche Gehör noch nicht, wenn sich die Partei vor der Entscheidung äußern kann (OGH RS0074920; nicht als eigene Regel modelliert).
    * @key p386/abs1/satz2 -/
def gegnerVorEntscheidungZuVernehmen (gefahrAmVerzug : Wertung) (gegnerBekannt zustimmungNachgewiesen vernommen : Bool) : Ausgang :=
  pflichtWennVoraussetzung
    (Wertung.und (Wertung.ofBool (gegnerBekannt && !zustimmungNachgewiesen)) (Wertung.nicht gefahrAmVerzug))
    vernommen

/-- Kann der antragstellenden Partei aufgetragen werden, die Umstände glaubhaft zu machen, welche die Sicherung des Beweises nothwendig machen? Ja (`besteht`), wenn sich der Auftrag auf diese Umstände bezieht; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p386/abs1/satz3 -/
def glaubhaftmachungAuftragbar (betrifftNotwendigkeitDerSicherung : Bool) : Ausgang :=
  if betrifftNotwendigkeitDerSicherung then .besteht else .nichtGeregelt

/-- Wer entscheidet über den Antrag. -/
inductive Entscheider386 where
  /-- Der Vorsteher des Gerichtshofes. -/
  | vorsteherDesGerichtshofs
  /-- Der Vorsitzende des Senates, dem die Rechtssache zugewiesen ist. -/
  | vorsitzenderDesSenats
  /-- Der Senat als Kollegium. -/
  | senat
  /-- Ein anderes Organ. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist das Organ bei Gerichtshöfen zur Entscheidung berufen? Lesart: Der Text nennt beide Organe durch „oder“ nebeneinander; das Modell liest die beiden als Alternativen, von denen jede zur Entscheidung berufen sein kann, und gibt für beide `besteht` (der Satz `entscheider_386_lesart` zeigt die Gleichbehandlung, die Beispiele den Ausschluss des Senats). Die andere Lesart, dass nur einer von beiden berufen ist, würde für den anderen `ausgeschlossen` geben; wann welcher entscheidet, sagt der Text nicht und das Modell nicht (siehe Wortlautfragen). Der Senat als Kollegium ist nicht berufen (`ausgeschlossen`); andere Organe und Gerichte, die keine Gerichtshöfe sind, regelt Satz 1 nicht (`nichtGeregelt`).
    * @key p386/abs2/satz1 -/
def zurEntscheidungBerufen (beiGerichtshof : Bool) (e : Entscheider386) : Ausgang :=
  if !beiGerichtshof then .nichtGeregelt else
  match e with
  | .vorsteherDesGerichtshofs => .besteht
  | .vorsitzenderDesSenats => .besteht
  | .senat => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- **Satz:** Lesart der Alternative: Der Vorsteher des Gerichtshofes und der Vorsitzende des Senates sind gleich behandelt, der Senat als Kollegium nicht (der Unterschied zur ausschließenden Lesart ‚nur einer von beiden‘ ist, dass dort einer der beiden `ausgeschlossen` wäre). -/
theorem entscheider_386_lesart (b : Bool) :
    zurEntscheidungBerufen b .vorsteherDesGerichtshofs = zurEntscheidungBerufen b .vorsitzenderDesSenats ∧
    (b = true → zurEntscheidungBerufen b .senat = .ausgeschlossen) := by
  cases b <;> simp [zurEntscheidungBerufen]

/-- Fällt das Organ die Entscheidung als Einzelrichter? Ja (`besteht`) für den Vorsteher und den Vorsitzenden; der Senat entscheidet nicht (`ausgeschlossen`); andere Organe regelt Satz 2 nicht (`nichtGeregelt`).
    * @key p386/abs2/satz2 -/
def entscheidetAlsEinzelrichter (e : Entscheider386) : Ausgang :=
  match e with
  | .vorsteherDesGerichtshofs => .besteht
  | .vorsitzenderDesSenats => .besteht
  | .senat => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- Enthält der stattgebende Beschluss alles, was Satz 1 verlangt (die Tatsachen, über die die Beweisaufnahme erfolgen soll, die Beweismittel, die benannten Zeugen und die bestellten Sachverständigen)? Pflicht erfüllt (`besteht`), wenn alles bezeichnet ist (werden keine Zeugen oder Sachverständigen vernommen, entfällt die jeweilige Angabe), sonst verfehlt (`ausgeschlossen`).
    * @key p386/abs3/satz1 -/
def beschlussInhaltVollstaendig (tatsachenBezeichnet beweismittelBezeichnet zeugenBenanntOderKeine sachverstaendigeBestelltOderKeine : Bool) : Ausgang :=
  if tatsachenBezeichnet && beweismittelBezeichnet && zeugenBenanntOderKeine && sachverstaendigeBestelltOderKeine then .besteht else .ausgeschlossen

/-- Sind die zum Vollzuge der Beweisaufnahme nöthigen Anordnungen zugleich getroffen? Pflicht erfüllt (`besteht`), wenn getroffen, sonst verfehlt (`ausgeschlossen`).
    * @key p386/abs3/satz2 -/
def vollzugsanordnungenGetroffen (getroffen : Bool) : Ausgang :=
  if getroffen then .besteht else .ausgeschlossen

/-- Kann das Gericht für den unbekannten Gegner zur Wahrnehmung seiner Rechte bei der Beweisaufnahme einen Curator bestellen? Ja (`besteht`), wenn der Gegner unbekannt ist; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p386/abs3/satz3 -/
def curatorBestellbar (gegnerUnbekannt : Bool) : Ausgang :=
  if gegnerUnbekannt then .besteht else .nichtGeregelt

/-- Die Beschlüsse im Beweissicherungsverfahren, für die sich die Frage des Rechtsmittels stellt. -/
inductive Beschluss386 where
  /-- Beschluss des Erstgerichts, der dem Antrag stattgibt. -/
  | bewilligung
  /-- Beschluss des Rekursgerichts, der in Abänderung des Erstbeschlusses die Beweissicherung bewilligt und zugleich den Sachverständigen bestellt. -/
  | bewilligungDurchRekursgericht
  /-- Beschluss, durch den die Ergänzung oder Wiederholung einer Beweisaufnahme angeordnet wird (§ 389 Abs 3). -/
  | ergaenzungOderWiederholung
  /-- Beschluss, der den Antrag abweist. -/
  | abweisung
  /-- Entscheidung über die mündliche Erörterung des schriftlichen Befunds (§ 366). -/
  | erloerterungDesBefunds
  /-- Beschluss über die Bestimmung der Sachverständigengebühren. -/
  | sachverstaendigengebuehren
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist gegen den Beschluss ein Rechtsmittel statthaft? Nein (`ausgeschlossen`) für den bewilligenden Beschluss (Abs 4; OGH RS0040715), auch wenn er über die Befundaufnahme hinausgeht (OGH RS0117678), für den abändernden Beschluss des Rekursgerichts (OGH RS0040347) und für die Anordnung der Ergänzung oder Wiederholung (OGH RS0040390). Ja (`besteht`) für Entscheidungen über die mündliche Erörterung des Befunds (OGH RS0124051). Für die Bestimmung der Sachverständigengebühren nimmt ein Landesgericht ein Rekursrecht an (LG RKL0000009): `offen`. Für die Abweisung und andere Beschlüsse regelt der Text nichts (`nichtGeregelt`; die Zweiseitigkeit des Rekursverfahrens ist nicht modelliert, LG RFE0100003, OLG Graz RG0000033).
    * @key p386/abs4 -/
def rechtsmittelGegenBeschluss (b : Beschluss386) : Ausgang :=
  match b with
  | .bewilligung => .ausgeschlossen
  | .bewilligungDurchRekursgericht => .ausgeschlossen
  | .ergaenzungOderWiederholung => .ausgeschlossen
  | .abweisung => .nichtGeregelt
  | .erloerterungDesBefunds => .besteht
  | .sachverstaendigengebuehren => .offen
  | .sonstiger => .nichtGeregelt

/-- Ist ein im Beweissicherungsverfahren erstattetes, über die Befundaufnahme hinausgehendes Gutachten im nachfolgenden Prozess beachtlich? Nein (`ausgeschlossen`; OGH RS0117678); geht es nicht darüber hinaus, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 386 Abs 4. -/
def gutachtenUeberBefundHinausBeachtlich (ueberBefundaufnahmeHinaus : Bool) : Ausgang :=
  if ueberBefundaufnahmeHinaus then .ausgeschlossen else .nichtGeregelt

/-- Bleibt das Gericht für die Dauer des Verfahrens an den rechtskräftig gewordenen Beschluss gebunden, mit dem die Beweissicherung angeordnet wird? Ja (`besteht`; OGH RS0040710), wenn er rechtskräftig ist; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 384. -/
def bindungAnBewilligungsbeschluss (rechtskraeftig : Bool) : Ausgang :=
  if rechtskraeftig then .besteht else .nichtGeregelt

/-- Ist der Revisionsrekurs gegen zwei gleichlautende Beschlüsse statthaft? Nein (`ausgeschlossen`; OGH RS0084610); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 384. -/
def revisionsrekursGegenGleichlautendeBeschluesse (gleichlautend : Bool) : Ausgang :=
  if gleichlautend then .ausgeschlossen else .nichtGeregelt

/-! ## Ladung und Beginn (§ 387) -/

/-- Ist der Gegner ordnungsgemäß zu der für die Beweisaufnahme bestimmten Tagsatzung geladen, unter Zustellung des Beschlusses und, falls er über den Antrag nicht früher gehört wurde, auch des Schriftsatzes der antragstellenden Partei oder einer Abschrift des über ihren Antrag aufgenommenen Protokolls? Pflicht erfüllt (`besteht`), wenn alles geschehen ist, sonst verfehlt (`ausgeschlossen`); ist der Gegner nicht bekannt, regelt Abs 1 nichts (`nichtGeregelt`; für ihn kann ein Curator bestellt werden, `curatorBestellbar`).
    * @key p387/abs1 -/
def ladungDesGegnersErfuellt (gegnerBekannt geladen beschlussZugestellt frueherGehoert schriftsatzOderProtokollZugestellt : Bool) : Ausgang :=
  pflichtWennVoraussetzung (Wertung.ofBool gegnerBekannt)
    (geladen && beschlussZugestellt && (frueherGehoert || schriftsatzOderProtokollZugestellt))

/-- Kann in dringenden Fällen noch vor Zustellung des Beschlusses an den bekannten Gegner mit der Beweisaufnahme begonnen werden? Eine Befugnis, wenn ein dringender Fall vorliegt (Wertung): `ja` besteht, `nein` ausgeschlossen, `offen` offen; für den unbekannten Gegner regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p387/abs2/satz1 -/
def beginnVorZustellungMoeglich (dringenderFall : Wertung) (gegnerBekannt : Bool) : Ausgang :=
  if gegnerBekannt then befugnis dringenderFall else .nichtGeregelt

/-- Kann die Bewilligung zum vorzeitigen Beginn auf Antrag gleichzeitig mit der Entscheidung über den Antrag auf Zulassung der Beweisaufnahme erteilt werden? Ja (`besteht`), wenn ein Antrag gestellt ist; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p387/abs2/satz2 -/
def bewilligungGleichzeitigErteilbar (antragGestellt : Bool) : Ausgang :=
  if antragGestellt then .besteht else .nichtGeregelt

/-- Ist gegen die Gewährung oder Verweigerung der Bewilligung ein Rechtsmittel zulässig? Nein (`ausgeschlossen`).
    * @key p387/abs2/satz3 -/
def rechtsmittelGegenBewilligungOderVerweigerung : Ausgang := .ausgeschlossen

/-! ## Durchführung und Kosten (§ 388) -/

/-- Gelten für die Beweisaufnahme die Vorschriften des Titels mit der angegebenen Nummer? Ja (`besteht`) für den zweiten, vierten, fünften und sechsten Titel des Abschnitts; für andere Titel regelt Abs 1 nichts (`nichtGeregelt`). Welche Beweisart zu welchem Titel gehört, ist nicht modelliert (siehe Spannungen).
    * @key p388/abs1 -/
def vorschriftenAnwendbar (titel : Nat) : Ausgang :=
  if titel == 2 || titel == 4 || titel == 5 || titel == 6 then .besteht else .nichtGeregelt

/-- Wird das die Beweisaufnahme betreffende Protokoll bei dem Gericht verwahrt, das die Beweisaufnahme angeordnet hat? Ja (`besteht`).
    * @key p388/abs2/satz1 -/
def protokollVerwahrtBeimAnordnendenGericht : Ausgang := .besteht

/-- Ist das Protokoll dem Prozessgericht zu übersenden? Ja (`besteht`), wenn der Rechtsstreit bei einem anderen Gericht anhängig ist oder wird und das Prozessgericht ersucht oder eine Partei es beantragt; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p388/abs2/satz2 -/
def protokollZuUebersenden (anderesGerichtAnhaengig ersuchenOderAntrag : Bool) : Ausgang :=
  if anderesGerichtAnhaengig && ersuchenOderAntrag then .besteht else .nichtGeregelt

/-- Wer trägt die Kosten der Beweisaufnahme. -/
inductive Partei388 where
  /-- Die antragstellende Partei. -/
  | antragsteller
  /-- Der Gegner. -/
  | gegner
  deriving DecidableEq, Repr

/-- Werden die Kosten der Beweisaufnahme von der Partei bestritten? Ja (`besteht`) für die antragstellende Partei, unbeschadet eines ihr zustehenden Ersatzanspruchs; für den Gegner regelt Satz 1 nichts (`nichtGeregelt`: kein Umkehrschluss). Die Regel gilt auch im Beweissicherungsverfahren innerhalb eines anhängigen Rechtsstreits (OLG Wien RW0000319).
    * @key p388/abs3/satz1 -/
def kostenDerBeweisaufnahme (p : Partei388) : Ausgang :=
  match p with
  | .antragsteller => .besteht
  | .gegner => .nichtGeregelt

/-- Sind dem Gegner die notwendigen Kosten für seine Beteiligung an der Beweisaufnahme zu ersetzen? Pflicht, wenn sie notwendig sind (Wertung): `ja` besteht, `nein` nichtGeregelt, `offen` offen; die Entscheidung in der Hauptsache ändert daran nichts (Satz `ersatz_unabhaengig_von_hauptsache`).
    * @key p388/abs3/satz2 -/
def gegnerKostenErsatz (notwendigeKosten : Wertung) (_hauptsacheZugunstenDesGegners : Bool) : Ausgang :=
  Ausgang.ausWertung notwendigeKosten

/-- Kann der Ersatz der Kosten des Beweissicherungsverfahrens selbständig geltend gemacht werden? Ja (`besteht`), wenn feststeht, dass es zu einem Hauptprozess nicht mehr kommt (Wertung; OGH RS0036014); sonst grundsätzlich nur als Teil der Prozesskosten des Hauptprozesses (`ausgeschlossen`; OGH RS0036022): `ja` besteht, `nein` ausgeschlossen, `offen` offen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 388. -/
def kostenersatzSelbstaendigGeltendzumachen (feststehtKeinHauptprozess : Wertung) : Ausgang :=
  befugnis feststehtKeinHauptprozess

/-- Sind die Kosten des Beweissicherungsverfahrens im nachfolgenden Prozess ersetzbar? Ja (`besteht`), wenn der Antrag für die Rechtsverfolgung zweckmäßig war (Wertung; OGH RS0036022: grundsätzlich als Teil der Prozesskosten; OLG Wien RW0001025, RW0001062); war er es nicht, füllt ein Rechtssatz eines Gerichts zweiter Instanz die Lücke nur als `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 388. -/
def kostenImHauptprozessErsetzbar (zweckmaessig : Wertung) : Ausgang :=
  match zweckmaessig with
  | .ja => .besteht
  | .nein => .offen
  | .offen => .offen

/-! ## Verwertung (§ 389) -/

/-- Kann jede Partei die zur Sicherung eines Beweises erfolgte Beweisaufnahme im Verlaufe des Rechtsstreits benützen? Ja (`besteht`); außerhalb des Rechtsstreits regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p389/abs1 -/
def beweisaufnahmeBenuetzbar (imVerlaufDesRechtsstreits : Bool) : Ausgang :=
  if imVerlaufDesRechtsstreits then .besteht else .nichtGeregelt

/-- Hat das erkennende Gericht den Einfluss der Einwendung, die Beweisaufnahme habe nicht nach den Bestimmungen für eine im Prozess erfolgende Beweisaufnahme stattgefunden oder der Gegner sei nicht oder nicht rechtzeitig verständigt worden, nach § 272 zu würdigen? Pflicht (`besteht`), wenn eine dieser Einwendungen erhoben ist; sonst regelt Abs 2 nichts (`nichtGeregelt`). Der Text zerlegt den Satz an der Abkürzung „§.“; beide Teile gehören zu dieser Definition.
    * @key p389/abs2/satz1
    * @key p389/abs2/satz2 -/
def einwendungNachParagraph272Wuerdigen (formMangelEingewendet nichtVerstaendigtEingewendet : Bool) : Ausgang :=
  if formMangelEingewendet || nichtVerstaendigtEingewendet then .besteht else .nichtGeregelt

/-- Kann im Verlaufe des Rechtsstreits eine Ergänzung oder Wiederholung der Beweisaufnahme angeordnet werden? Ja (`besteht`); außerhalb des Rechtsstreits regelt Abs 3 nichts (`nichtGeregelt`). Die Anordnung ist unanfechtbar (OGH RS0040390; `rechtsmittelGegenBeschluss`).
    * @key p389/abs3 -/
def ergaenzungOderWiederholungAnordenbar (imVerlaufDesRechtsstreits : Bool) : Ausgang :=
  if imVerlaufDesRechtsstreits then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- **Satz:** Die Lage des Rechtsstreits ist für die Befugnis nach Abs 1 gleichgültig: in jeder Lage und selbst vor Beginn. -/
theorem lage_gleichgueltig (b : Wertung) :
    sicherungNachAbs1 b .vorBeginn = sicherungNachAbs1 b .imVerlauf := rfl

/-- § 384 Abs 1 und 2: Besorgnis, Zustand, rechtliches Interesse (mit allen Wertungen), die Zusammenfassung und die beiden Rechtsprechungsfälle. -/
theorem voraussetzungen_384_beispiele :
    sicherungNachAbs1 .ja .vorBeginn = .besteht ∧
    sicherungNachAbs1 .nein .imVerlauf = .ausgeschlossen ∧
    sicherungNachAbs1 .offen .imVerlauf = .offen ∧
    sicherungNachAbs2 true .ja = .besteht ∧
    sicherungNachAbs2 true .nein = .ausgeschlossen ∧
    sicherungNachAbs2 true .offen = .offen ∧
    sicherungNachAbs2 false .ja = .ausgeschlossen ∧
    sicherungNachAbs2 false .offen = .ausgeschlossen ∧
    befugnisNachAbs1Oder2 .ja .imVerlauf false .nein = .besteht ∧
    befugnisNachAbs1Oder2 .nein .imVerlauf true .ja = .besteht ∧
    befugnisNachAbs1Oder2 .nein .vorBeginn true .nein = .ausgeschlossen ∧
    befugnisNachAbs1Oder2 .nein .vorBeginn false .ja = .ausgeschlossen ∧
    befugnisNachAbs1Oder2 .offen .vorBeginn true .nein = .offen ∧
    befugnisNachAbs1Oder2 .nein .vorBeginn true .offen = .offen ∧
    angabenBegruendenAnspruch .ja = .besteht ∧
    angabenBegruendenAnspruch .nein = .ausgeschlossen ∧
    angabenBegruendenAnspruch .offen = .offen ∧
    sicherstellungImBeweissicherungsverfahren true = .ausgeschlossen ∧
    sicherstellungImBeweissicherungsverfahren false = .nichtGeregelt := by decide

/-- **Satz:** Sind der Zustand festzustellen und das rechtliche Interesse gegeben, besteht die Befugnis für jede Besorgnis des Abs 1 (`ja`, `nein`, `offen`) und in jeder Lage: Abs 2 hängt nicht von Abs 1 ab. -/
theorem abs2_unabhaengig_von_abs1 (b : Wertung) (l : Lage384) :
    befugnisNachAbs1Oder2 b l true .ja = .besteht := by
  cases b <;> rfl

/-- **Satz:** Fehlt die Besorgnis des Abs 1 (`nein`), genügt Abs 2 allein: Die Befugnis besteht, obwohl Abs 1 sie nicht trägt, in jeder Lage. -/
theorem abs2_genuegt_ohne_abs1 (l : Lage384) :
    befugnisNachAbs1Oder2 .nein l true .ja = .besteht ∧ sicherungNachAbs1 .nein l = .ausgeschlossen := ⟨rfl, rfl⟩

/-- § 384 Abs 3: Gericht und Antrag zu Protokoll; Zuständigkeitsbejahung nicht überprüfbar. -/
theorem zustaendigkeit_384_beispiele :
    antragBeimBezirksgericht false .nein = .besteht ∧
    antragBeimBezirksgericht false .ja = .besteht ∧
    antragBeimBezirksgericht true .ja = .besteht ∧
    antragBeimBezirksgericht true .nein = .ausgeschlossen ∧
    antragBeimBezirksgericht true .offen = .offen ∧
    antragZuProtokollMoeglich = .besteht ∧
    zustaendigkeitsBejahungUeberpruefbar true = .ausgeschlossen ∧
    zustaendigkeitsBejahungUeberpruefbar false = .nichtGeregelt := by decide

/-- § 385: Angaben, Gründe, Gegner (auch Absehen und Parteistellung). -/
theorem angaben_385_beispiele :
    antragsangabenErfuellt true true false false = .besteht ∧
    antragsangabenErfuellt true true true true = .besteht ∧
    antragsangabenErfuellt true true true false = .ausgeschlossen ∧
    antragsangabenErfuellt false true false false = .ausgeschlossen ∧
    antragsangabenErfuellt true false false false = .ausgeschlossen ∧
    gruendeDargelegt true = .besteht ∧
    gruendeDargelegt false = .ausgeschlossen ∧
    gegnerBenannt true .nein = .besteht ∧
    gegnerBenannt false .nein = .ausgeschlossen ∧
    gegnerBenannt false .ja = .nichtGeregelt ∧
    gegnerBenannt false .offen = .offen ∧
    absehenVonGegnerbenennung .ja = .nichtGeregelt ∧
    absehenVonGegnerbenennung .nein = .ausgeschlossen ∧
    absehenVonGegnerbenennung .offen = .offen ∧
    gegnerImBeweissicherungsverfahren true .nein = .besteht ∧
    gegnerImBeweissicherungsverfahren false .ja = .besteht ∧
    gegnerImBeweissicherungsverfahren false .nein = .nichtGeregelt ∧
    gegnerImBeweissicherungsverfahren false .offen = .offen := by decide

/-- **Satz:** Liegt die Ausnahme des Satzes 2 vor (die Partei ist außerstande, den Gegner zu bezeichnen), ist die fehlende Benennung keine verfehlte Pflicht (§ 385 Abs 2 Satz 1 mit Satz 2). -/
theorem gegner_ausnahme_entlastet :
    gegnerBenannt false .ja = .nichtGeregelt := by decide

/-- **Satz:** Ohne die Ausnahme (die Partei ist nicht außerstande, den Gegner zu bezeichnen) ist die fehlende Benennung eine verfehlte Pflicht, für jede Eingabe der Ausnahme `nein`. -/
theorem gegner_ohne_ausnahme_verfehlt :
    gegnerBenannt false .nein = .ausgeschlossen := by decide

/-- § 386 Abs 1 bis 3: Verhandlung, Vernehmung des Gegners, Glaubhaftmachung, Entscheider, Inhalt, Curator. -/
theorem entscheidung_386_beispiele :
    muendlicheVerhandlungVorEntscheidung = .ausgeschlossen ∧
    gegnerVorEntscheidungZuVernehmen .nein true false true = .besteht ∧
    gegnerVorEntscheidungZuVernehmen .nein true false false = .ausgeschlossen ∧
    gegnerVorEntscheidungZuVernehmen .ja true false false = .nichtGeregelt ∧
    gegnerVorEntscheidungZuVernehmen .nein false false false = .nichtGeregelt ∧
    gegnerVorEntscheidungZuVernehmen .nein true true false = .nichtGeregelt ∧
    gegnerVorEntscheidungZuVernehmen .offen true false false = .offen ∧
    gegnerVorEntscheidungZuVernehmen .offen true false true = .offen ∧
    glaubhaftmachungAuftragbar true = .besteht ∧
    glaubhaftmachungAuftragbar false = .nichtGeregelt ∧
    zurEntscheidungBerufen true .vorsteherDesGerichtshofs = .besteht ∧
    zurEntscheidungBerufen true .vorsitzenderDesSenats = .besteht ∧
    zurEntscheidungBerufen true .senat = .ausgeschlossen ∧
    zurEntscheidungBerufen true .sonstiger = .nichtGeregelt ∧
    zurEntscheidungBerufen false .vorsitzenderDesSenats = .nichtGeregelt ∧
    entscheidetAlsEinzelrichter .vorsteherDesGerichtshofs = .besteht ∧
    entscheidetAlsEinzelrichter .vorsitzenderDesSenats = .besteht ∧
    entscheidetAlsEinzelrichter .senat = .ausgeschlossen ∧
    entscheidetAlsEinzelrichter .sonstiger = .nichtGeregelt ∧
    beschlussInhaltVollstaendig true true true true = .besteht ∧
    beschlussInhaltVollstaendig false true true true = .ausgeschlossen ∧
    beschlussInhaltVollstaendig true false true true = .ausgeschlossen ∧
    beschlussInhaltVollstaendig true true false true = .ausgeschlossen ∧
    beschlussInhaltVollstaendig true true true false = .ausgeschlossen ∧
    vollzugsanordnungenGetroffen true = .besteht ∧
    vollzugsanordnungenGetroffen false = .ausgeschlossen ∧
    curatorBestellbar true = .besteht ∧
    curatorBestellbar false = .nichtGeregelt := by decide

/-- § 386 Abs 4: Rechtsmittel gegen die Beschlüsse im Beweissicherungsverfahren, samt Rechtsprechungsfällen. -/
theorem rechtsmittel_386_beispiele :
    rechtsmittelGegenBeschluss .bewilligung = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .bewilligungDurchRekursgericht = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .ergaenzungOderWiederholung = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .abweisung = .nichtGeregelt ∧
    rechtsmittelGegenBeschluss .erloerterungDesBefunds = .besteht ∧
    rechtsmittelGegenBeschluss .sachverstaendigengebuehren = .offen ∧
    rechtsmittelGegenBeschluss .sonstiger = .nichtGeregelt ∧
    gutachtenUeberBefundHinausBeachtlich true = .ausgeschlossen ∧
    gutachtenUeberBefundHinausBeachtlich false = .nichtGeregelt ∧
    bindungAnBewilligungsbeschluss true = .besteht ∧
    bindungAnBewilligungsbeschluss false = .nichtGeregelt ∧
    revisionsrekursGegenGleichlautendeBeschluesse true = .ausgeschlossen ∧
    revisionsrekursGegenGleichlautendeBeschluesse false = .nichtGeregelt := by decide

/-- **Satz:** Der Rechtsmittelausschluss des Abs 4 gilt nicht pauschal für alle Beschlüsse des Beweissicherungsverfahrens (OGH RS0124051): Es gibt Beschlüsse, gegen die ein Rechtsmittel besteht, und solche, gegen die es ausgeschlossen ist. -/
theorem rechtsmittelausschluss_nicht_pauschal :
    rechtsmittelGegenBeschluss .erloerterungDesBefunds ≠ rechtsmittelGegenBeschluss .bewilligung := by decide

/-- § 387: Ladung, vorzeitiger Beginn, Bewilligung und Rechtsmittel. -/
theorem ladung_387_beispiele :
    ladungDesGegnersErfuellt true true true true false = .besteht ∧
    ladungDesGegnersErfuellt true true true false true = .besteht ∧
    ladungDesGegnersErfuellt true true true false false = .ausgeschlossen ∧
    ladungDesGegnersErfuellt true false true true true = .ausgeschlossen ∧
    ladungDesGegnersErfuellt true true false true true = .ausgeschlossen ∧
    ladungDesGegnersErfuellt false false false false false = .nichtGeregelt ∧
    beginnVorZustellungMoeglich .ja true = .besteht ∧
    beginnVorZustellungMoeglich .nein true = .ausgeschlossen ∧
    beginnVorZustellungMoeglich .offen true = .offen ∧
    beginnVorZustellungMoeglich .ja false = .nichtGeregelt ∧
    bewilligungGleichzeitigErteilbar true = .besteht ∧
    bewilligungGleichzeitigErteilbar false = .nichtGeregelt ∧
    rechtsmittelGegenBewilligungOderVerweigerung = .ausgeschlossen := by decide

/-- § 388 Abs 1 und 2: Anwendbare Titel (beidseitig an den Grenzen 1/2, 2/3, 3/4, 6/7), Protokoll. -/
theorem durchfuehrung_388_beispiele :
    vorschriftenAnwendbar 1 = .nichtGeregelt ∧
    vorschriftenAnwendbar 2 = .besteht ∧
    vorschriftenAnwendbar 3 = .nichtGeregelt ∧
    vorschriftenAnwendbar 4 = .besteht ∧
    vorschriftenAnwendbar 5 = .besteht ∧
    vorschriftenAnwendbar 6 = .besteht ∧
    vorschriftenAnwendbar 7 = .nichtGeregelt ∧
    protokollVerwahrtBeimAnordnendenGericht = .besteht ∧
    protokollZuUebersenden true true = .besteht ∧
    protokollZuUebersenden true false = .nichtGeregelt ∧
    protokollZuUebersenden false true = .nichtGeregelt := by decide

/-- § 388 Abs 3: Kosten und Kostenersatz. -/
theorem kosten_388_beispiele :
    kostenDerBeweisaufnahme .antragsteller = .besteht ∧
    kostenDerBeweisaufnahme .gegner = .nichtGeregelt ∧
    gegnerKostenErsatz .ja true = .besteht ∧
    gegnerKostenErsatz .nein false = .nichtGeregelt ∧
    gegnerKostenErsatz .offen true = .offen ∧
    kostenersatzSelbstaendigGeltendzumachen .ja = .besteht ∧
    kostenersatzSelbstaendigGeltendzumachen .nein = .ausgeschlossen ∧
    kostenersatzSelbstaendigGeltendzumachen .offen = .offen ∧
    kostenImHauptprozessErsetzbar .ja = .besteht ∧
    kostenImHauptprozessErsetzbar .nein = .offen ∧
    kostenImHauptprozessErsetzbar .offen = .offen := by decide

/-- **Satz:** Die Entscheidung in der Hauptsache ändert nichts am Anspruch des Gegners auf Ersatz der notwendigen Kosten seiner Beteiligung (‚unbeschadet der Entscheidung in der Hauptsache‘). -/
theorem ersatz_unabhaengig_von_hauptsache (w : Wertung) :
    gegnerKostenErsatz w true = gegnerKostenErsatz w false := rfl

/-- § 389: Verwertung, Würdigung nach § 272, Ergänzung. -/
theorem verwertung_389_beispiele :
    beweisaufnahmeBenuetzbar true = .besteht ∧
    beweisaufnahmeBenuetzbar false = .nichtGeregelt ∧
    einwendungNachParagraph272Wuerdigen true false = .besteht ∧
    einwendungNachParagraph272Wuerdigen false true = .besteht ∧
    einwendungNachParagraph272Wuerdigen false false = .nichtGeregelt ∧
    ergaenzungOderWiederholungAnordenbar true = .besteht ∧
    ergaenzungOderWiederholungAnordenbar false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Beweissicherung384
