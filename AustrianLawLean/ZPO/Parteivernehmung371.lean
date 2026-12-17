import AustrianLawLean.ZPO.ZeugenRechtsmittel345
import AustrianLawLean.ZPO.SachverstaendigenVerfahren364

/-!
# Beweis durch Vernehmung der Parteien (§§ 371 bis 376 ZPO)

Das Modul erfasst den Beweis durch Vernehmung der Parteien bis zur Eidesvernehmung: die Zulässigkeit und Anordnung (§ 371), den Ausschluss nach § 320 (§ 372), die Vernehmung bei Vertretung, Insolvenz, Gesellschaften und mehreren Personen (§ 373), den Entfall der Beweisführung (§ 374), die Anordnung durch Beschluss, die Befragung durch das Gericht und den ersuchten Richter (§ 375) und die Reihenfolge der unbeeideten und der eidlichen Vernehmung (§ 376). Die eidliche Vernehmung und die Folgen der Weigerung stehen im Modul `Parteieneid377`. Wo der Text einen unbestimmten Begriff nennt („erheblich“, „unübersteigliche Hindernisse“, „unverhältnismäßige Kosten“, „in der Regel“), ist er eine Wertung der Eingabe.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 371 (`NOR40106065`), § 372 (`NOR12020508`), § 373 (`NOR40192653`), § 374 (`NOR12020510`), § 375 (`NOR12020511`), § 376 (`NOR12020512`).

Zitate:
* **§ 371 ZPO:**
  * § 371: „Der Beweis über streitige, für die Entscheidung erhebliche Tatsachen kann auch durch die Vernehmung der Parteien geführt werden; die Anordnung dieser Beweisführung kann auf Antrag oder von Amts wegen erfolgen.“
* **§ 372 ZPO:**
  * § 372: „Parteien, in Ansehung deren Vernehmung oder Beeidigung einer der Ausschließungsgründe des § 320 vorliegt, dürfen nicht zum Zwecke der Beweisführung abgehört werden.“
* **§ 373 ZPO:**
  * § 373 Abs 1 Satz 1: „Wird der Rechtsstreit von dem gesetzlichen Vertreter einer schutzberechtigen Person geführt, so bleibt es dem Ermessen des Gerichtes überlassen, die Vernehmung des gesetzlichen Vertreters oder, sofern dies nach §.“
  * § 373 Abs 1 Satz 2: „372 statthaft erscheint, der schutzberechtigten Person oder beider zu verfügen.“
  * § 373 Abs 2: „Ist über das Vermögen einer Partei ein Insolvenzverfahren eröffnet und betrifft der Rechtsstreit einen in die Insolvenzmasse fallenden Anspruch, so können der Schuldner oder der Insolvenzverwalter oder beide als Partei vernommen werden.“
  * § 373 Abs 3: „In Rechtsstreitigkeiten einer offene Gesellschaft sind alle Gesellschafter, in Rechtsstreitigkeiten einer Commanditgesellschaft alle persönlich haftenden Gesellschafter und, wenn der Rechtsstreit von einer anderen Gesellschaft, einer Genossenschaft, einer Gemeinde, einem Vereine oder sonst von einem nicht zu den physischen Personen gehörigen Rechtssubjecte geführt wird, dessen gesetzliche Vertreter in Bezug auf die Vernehmung als Partei zu behandeln.“
  * § 373 Abs 4: „Können hienach oder, weil auf Seiten einer Partei Streitgenossen auftreten, mehrere Personen vernommen werden, so hat das Gericht zu bestimmen, ob alle oder welche unter diesen Personen abzuhören sind.“
* **§ 374 ZPO:**
  * § 374 Satz 1: „Das Gericht hat unter sorgfältiger Würdigung aller Umstände zu beurtheilen, ob die Beweisführung durch Vernehmung der Parteien ganz zu entfallen habe, wenn es die Überzeugung gewonnen hat, dass die Partei, welcher der Beweis der streitigen Thatsache obliegt, von derselben keine Kenntnis hat, oder wenn die Abhörung dieser Partei nach den Bestimmungen des §.“
  * § 374 Satz 2: „372 unstatthaft ist.“
* **§ 375 ZPO:**
  * § 375 Abs 1 Satz 1: „Die Beweisführung durch Vernehmung der Partei wird durch Beschluss angeordnet.“
  * § 375 Abs 1 Satz 2: „Gegen diesen Beschluss ist ein abgesondertes Rechtsmittel nicht zulässig.“
  * § 375 Abs 1 Satz 3: „Die Beweisführung geschieht dadurch, dass das Gericht an die zu vernehmende Partei über die Thatsachen, deren Beweis durch die Vernehmung hergestellt werden soll, die geeigneten Fragen stellt.“
  * § 375 Abs 1 Satz 4: „Für diese Befragung der Partei haben die Vorschriften der §§.“
  * § 375 Abs 1 Satz 5: „340 bis 343 sinngemäß zu gelten.“
  * § 375 Abs 2 Satz 1: „Diese Befragung hat vor dem erkennenden Gerichte zu geschehen.“
  * § 375 Abs 2 Satz 2: „Die Beweisaufnahme durch einen ersuchten Richter ist nur zulässig, wenn dem persönlichen Erscheinen der Partei unübersteigliche Hindernisse entgegenstehen, oder dasselbe unverhältnismäßige Kosten verursachen würde.“
* **§ 376 ZPO:**
  * § 376 Abs 1: „Die Parteien sind zuerst ohne Beeidigung zu befragen; der unbeeideten Vernehmung kann die Abhörung unter Eid folgen.“
  * § 376 Abs 2 Satz 1: „Bei der unbeeideten Vernehmung sind, wenn beide Parteien erschienen sind, in der Regel beide über die zu beweisenden Thatsachen zu befragen.“
  * § 376 Abs 2 Satz 2: „Vor der unbeeideten Vernehmung hat das Gericht die Parteien aufmerksam zu machen, dass sie unter Umständen verhalten werden können, über ihre Aussagen einen Eid abzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 371 (26 Treffer), § 372 (2 Treffer), § 373 (2 Treffer), § 374 (2 Treffer), § 375 (12 Treffer), § 376 (8 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 371, OGH **RS0038037** (`ECLI:AT:OGH0002:1954:RS0038037`, 3Ob777/54; 5Ob154/62; 1Ob82/63; 8Ob234/64; 8Ob93/65 (8Ob94/65); 4Ob348/65; 7Ob397/65; 1Ob83/66; 6Ob356/66; 6Ob174/67; 6Ob215/67; 6Ob226/67; 5Ob348/68; 1Ob125/69; 2Ob161/69; 5Ob166/70; 1Ob240/70; 6Ob158/71; 1Ob175/71; 7Ob151/71; 6Ob97/72; 6Ob89/73; 5Ob153/73; 5Ob174/73; 7Ob226/74; 8Ob256/74; 7Ob286/74; 5Ob101/75; 4Ob625/75 (4Ob626/75); 2Ob14/76; 5Ob519/76; 3Ob512/76 (3Ob513/76); 2Ob153/76; 3Ob586/76; 7Ob71/76; 7Ob34/77; 8Ob514/77; 3Ob593/77; 6Ob527/78; 6Ob540/78; 5Ob708/78; 6Ob752/78; 6Ob734/78; 5Ob754/78 (5Ob755/78); 5Ob508/79; 6Ob541/79; 6Ob503/79; 1Ob623/79; 1Ob589/79 (1Ob590/79); 5Ob734/79; 8Ob520/79; 3Ob641/78; 1Ob542/80; 7Ob550/80; 1Ob626/80; 7Ob58/80; 7Ob714/80; 6Ob739/80; 3Ob637/79; 6Ob784/80; 6Ob600/80; 6Ob767/80; 4Ob527/81; 8Ob63/81; 5Ob643/81; 5Ob720/81; 5Ob735/81; 4Ob569/81; 8Ob539/81; 7Ob639/82; 8Ob529/82; 6Ob742/82; 8Ob120/82; 8Ob88/82; 1Ob766/82; 2Ob95/83; 2Ob75/83; 8Ob264/82; 6Ob516/83; 4Ob65/83; 4Ob63/83; 8Ob503/83; 2Ob178/83; 1Ob713/83; 8Ob299/82; 1Ob586/84; 6Ob731/83; 4Ob333/84; 8Ob597/85; 8Ob556/86; 6Ob531/85 (6Ob532/85); 14Ob139/86; 6Ob541/85; 2Ob676/86; 7Ob594/87; 8Ob21/87; 6Ob719/87 (6Ob720/87); 4Ob591/88; 8Ob504/88; 3Ob37/89; 9ObA65/89; 5Ob631/89; 5Ob635/89; 4Ob59/90; 1Ob530/90; 6Ob627/90; 10ObS332/90; 8Ob517/90; 9ObA21/92; 9ObA49/92; 3Ob1597/92; 9Ob1583/95; 4Ob1520/96; 3Ob2063/96w; 10Ob2416/96h; 8ObA2303/96a; 9Ob231/97d; 3Ob376/97h; 9ObA196/97g; 9Ob71/98a; 9ObA88/98a; 10Ob399/97t; 4Ob151/98d; 8ObA166/98i; 9Ob201/98v; 9Ob315/98h; 9ObA245/98i; 9Ob29/99a; 8ObA68/99d; 7Ob154/99v; 9ObA5/00a; 8Ob232/99x; 1Ob66/01i (1Ob67/01m); 7Ob88/01v; 4Ob50/01h; 9Ob103/01i; 1Ob290/00d; 10ObS277/02m; 8Ob224/02b; 8ObA23/04x; 1Ob140/05b; 9ObA123/05m; 9Ob38/06p; 9Ob104/06v; 8Ob72/07g; 9ObA90/07m; 9ObA64/08i; 9ObA30/07p; 7Ob37/08d; 7Ob148/08b; 9Ob33/09g; 9ObA81/09s; 9Ob57/09m; 7Ob268/08z; 9ObA71/09w; 9ObA15/10m; 5Ob214/10x; 9ObA74/10p; 5Ob219/10g; 9ObA99/10i; 6Ob237/11p; 6Ob106/11y; 6Ob208/11y; 3Ob126/11t; 8ObA84/11b; 3Ob99/12y; 3Ob124/13a; 6Ob52/14m; 2Ob8/14m; 9ObA92/14s; 9ObA121/15g; 3Ob250/16k; 3Ob118/18a; 6Ob173/22t; 10ObS122/22x; 2Ob47/23k; 9ObA33/24d; 2024-06-26): »Angaben in der Parteiaussage können Prozessbehauptungen nicht ersetzen.« Einordnung: Angaben in der Parteiaussage können Prozessbehauptungen nicht ersetzen; modelliert in `parteiaussageAlsGestaendnisOderBehauptung`.
* § 371, OLG Innsbruck **RI0100212** (`ECLI:AT:OLG0819:2024:RI0100212`, 23Rs4/24w; 2024-02-27): »Die Aussage einer Partei ist zur Klärung von Fragen, die einer besonderen Sachkunde eines Sachverständigen bedürfen und daher der Beurteilung von Sachverständigen vorbehalten sind, wie etwa die Fragen des Gesundheitszustands des Klägers oder der Verursachung seiner beschriebenen Leiden durch ein bestimmtes Ereignis in medizinischer Hinsicht, grundsätzlich ungeeignet. Zu solchen fachspezifischen medizinischen Fragen kann nämlich ein medizinischer Laie wie etwa der betroffene Versicherte nichts beitragen, weil er nur seine subjektive Befindlichkeit darlegen kann.« Einordnung: Die Aussage einer Partei ist zur Klärung von Fragen, die einer besonderen Sachkunde bedürfen und den Sachverständigen vorbehalten sind (etwa Gesundheitszustand, Verursachung von Leiden), grundsätzlich ungeeignet; modelliert in `aussageFuerFachfrageGeeignet`; Rechtssatz eines Gerichts zweiter Instanz zum Sozialgerichtsverfahren.
* § 371, OGH **RS0040840** (`ECLI:AT:OGH0002:1970:RS0040840`, 5Ob210/70; 4Ob70/73; 7Ob226/73; 7Ob36/74; 7Ob34/75; 6Ob67/75; 1Ob114/75; 4Ob53/75; 1Ob332/75; 7Ob20/76; 1Ob578/76; 5Ob543/76 (5Ob692/76); 7Ob554/77; 2Ob42/78; 2Ob149/78; 7Ob703/78; 2Ob60/79; 7Ob752/79; 7Ob544/80; 8Ob185/80; 2Ob579/80; 6Ob762/81; 3Ob615/81; 3Ob510/82; 6Ob811/82; 5Ob778/82; 9ObA205/87; 10ObS115/88; 7Ob41/88; 8Ob24/88; 10ObS351/98k; 10ObS19/02w; 10ObS102/03b; 10ObS60/04b; 4Ob21/13m; 10ObS29/15k; 2015-04-28): »Ob die Parteienvernehmung durchzuführen ist, ist eine Frage der Beweiswürdigung. Wenn sich die Parteienvernehmung zur Beweisführung der strittigen Tatsache nicht eignet, bedeutet ihre Unterlassung keinen Verfahrensmangel.« Einordnung: Ob die Parteienvernehmung durchzuführen ist, ist eine Frage der Beweiswürdigung; eignet sie sich zur Beweisführung nicht, bedeutet ihre Unterlassung keinen Verfahrensmangel; modelliert in `unterlassungAlsVerfahrensmangel` (notwendige Bedingung).
* § 371, OGH **RS0040709** (`ECLI:AT:OGH0002:1985:RS0040709`, 7Ob611/85; 1Ob632/92 (1Ob633/92, 1Ob634/92); 9Ob382/97k; 1Ob127/11z; 2011-07-21): »Die Nichteinvernahme einer Partei kann keine Nichtigkeit des Verfahrens, sondern höchstens eine Mangelhaftigkeit begründen.« Einordnung: Die Nichteinvernahme einer Partei kann keine Nichtigkeit, sondern höchstens Mangelhaftigkeit begründen; modelliert in `nichtigkeitDurchNichteinvernahme`.
* § 371, OGH **RS0035709** (`ECLI:AT:OGH0002:1975:RS0035709`, 5Ob27/75; 6Ob313/97s; 1998-07-16): »Ein Geständnis (§ 266 ZPO) liegt nicht vor, wenn im Anwaltprozeß durch die Partei im Rahmen der Parteienvermehumg Wissensmitteilungen über bestimmte Tatsachen abgegeben werden. Vielmehr liegt (nur) ein der freien richterlichen Beweiswürdigung unterliegendes Beweismittel vor.« Einordnung: Wissensmitteilungen der Partei in der Parteienvernehmung sind im Anwaltsprozess kein Geständnis (§ 266), sondern ein der freien Beweiswürdigung unterliegendes Beweismittel; modelliert in `parteiaussageAlsGestaendnisOderBehauptung`.
* § 371, OGH **RS0040738** (`ECLI:AT:OGH0002:1974:RS0040738`, 3Ob203/74; 4Ob93/76; 5Ob612/77 (5Ob613/77); 6Ob556/79; 2Ob532/80; 2Ob123/81; 6Ob532/82; 8Ob64/82; 6Ob688/89; 1989-10-30): »Die Parteienvernehmung erstreckt sich grundsätzlich auf beide Parteien. Die Vernehmung nur einer Partei ist nur als Säumnisfolge nach § 380 Abs 2 ZPO zulässig.« Einordnung: Die Parteienvernehmung erstreckt sich grundsätzlich auf beide Parteien; die Vernehmung nur einer Partei ist nur als Säumnisfolge nach § 380 Abs 2 zulässig; modelliert in `vernehmungNurEinerPartei` (mit den Ausnahmen der Rechtssätze RS0040621 und RS0005320, siehe Wortlautfragen).
* § 371, OGH **RS0040646** (`ECLI:AT:OGH0002:1955:RS0040646`, 4Ob166/54; 6Ob10/58; 3Ob4/63; 6Ob16/67; 4Ob543/69; 4Ob77/70; 6Ob260/70; 2Ob532/80; 7Ob645/87; 9ObA40/88; 1988-04-13): »Keine Mangelhaftigkeit des Berufungsverfahrens wegen Unterlassung der Parteienvernehmung, wenn die Partei trotz Ladung ohne Entschuldigung ferngeblieben ist.« Einordnung: Keine Mangelhaftigkeit des Berufungsverfahrens wegen Unterlassung der Parteienvernehmung, wenn die Partei trotz Ladung ohne Entschuldigung ferngeblieben ist; modelliert in `berufungsverfahrenMangelhaft`.
* § 371, OGH **RS0040749** (`ECLI:AT:OGH0002:1950:RS0040749`, 1Ob274/50; 2Ob297/52; 1Ob303/53; 3Ob677/54; 7Ob21/57; 5Ob136/60; 1Ob79/62; 4Ob504/63; 2Ob46/63; 8Ob113/63; 5Ob61/64; 6Ob230/65; 6Ob306/65; 7Ob119/66; 5Ob136/66; 5Ob365/66; 4Ob344/66; 5Ob78/67; 1Ob76/67; 6Ob8/68; 8Ob80/68; 2Ob233/68; 6Ob282/68; 4Ob508/69; 7Ob39/69; 5Ob170/69; 8Ob177/69; 4Ob574/69 (4Ob593/69); 6Ob243/69; 2Ob343/69; 1Ob19/70; 1Ob36/70; 5Ob93/70; 4Ob601/70; 4Ob49/70; 5Ob92/71; 5Ob25/71; 5Ob64/72; 4Ob547/72; 4Ob19/73; 7Ob58/73; 5Ob213/73; 3Ob56/75; 7Ob65/75; 6Ob67/75; 4Ob53/75; 4Ob638/75; 6Ob569/76; 1Ob622/76; 7Ob42/76; 5Ob641/76 (5Ob642/76); 5Ob869/76; 5Ob582/77; 8Ob192/77; 6Ob559/78; 5Ob629/78; 1Ob606/78; 2Ob563/78; 4Ob505/79; 8Ob68/79 (8Ob69/79); 3Ob526/80; 4Ob501/80; 8Ob185/80; 5Ob733/81; 7Ob788/81; 1Ob555/82; 7Ob633/87; 3Ob540/87; 1988-03-02): »Die Ablehnung des Beweises durch Parteienvernehmung durch das Berufungsgericht wegen hinreichender Klärung des Sachverhaltes durch andere aufgenommene Beweise kann nicht mit Revision bekämpft werden.« Einordnung: Die Ablehnung der Parteienvernehmung durch das Berufungsgericht wegen hinreichender Klärung durch andere Beweise kann nicht mit Revision bekämpft werden; modelliert in `berufungsverfahrenMangelhaft`.
* § 371, OGH **RS0040615** (`ECLI:AT:OGH0002:1974:RS0040615`, 4Ob504/74; 5Ob600/76; 5Nd524/82; 1983-01-11): »Der Grundsatz der Subsidiarität der Zulassung der Parteienvernehmung gilt in Statussachen wegen des dort herrschenden Untersuchungsgrundsatzes nicht (Fasching II, 519, IV 942).« Einordnung: Der Grundsatz der Subsidiarität der Parteienvernehmung gilt in Statussachen wegen des Untersuchungsgrundsatzes nicht; modelliert in `subsidiaeritaetGilt`.
* § 371, OGH **RS0039981** (`ECLI:AT:OGH0002:1973:RS0039981`, 6Ob95/73; 6Ob142/75; 1Ob622/76; 2Ob532/80; 7Ob514/81; 3Ob511/82; 1982-04-14): »Hat der Beweispflichtige zum Beweis seiner Prozeßbehauptung sich nur auf seine Parteienvernehmung berufen, ist die Parteienvernehmung nicht nur subsidiäres Beweismittel; sie ist vielmehr auch dann durchzuführen, wenn sich der Gegner auch auf andere Beweismittel bezogen hat. Glaubte das Erstgericht einer solchen Parteiaussage des von ihm vernommenen Beweispflichtigen, ist das Berufungsverfahren wegen Verletzung des Unmittelbarkeitsprinzips mangelhaft geblieben, wenn bei der von ihm beschlossenen Beweiswiederholung nur die Zeugen der Gegenseite vernommen und ihnen ohne Wiederholung der Parteienvernehmung des Beweispflichtigen geglaubt wurde.« Einordnung: Beruft sich der Beweispflichtige nur auf seine Parteienvernehmung, ist sie nicht nur subsidiäres Beweismittel, sondern durchzuführen, auch wenn der Gegner sich auf andere Beweismittel bezogen hat; Verletzung der Unmittelbarkeit im Berufungsverfahren bei Beweiswiederholung ohne Wiederholung der Parteienvernehmung; modelliert in `subsidiaeritaetGilt` (die Berufungsfolge nicht).
* § 372, OGH **RS0040577** (`ECLI:AT:OGH0002:1972:RS0040577`, 4Ob562/72; 1972-07-11): »Die Vernehmung einer wegen falscher Zeugenaussage verurteilten Person als Partei ist unzulässig. Eine Ausnahme von diesem Verbot für den Fall, daß andere Beweismittel nicht zur Verfügung stehen, läßt sich aus dem klaren Wortlaut des § 372 ZPO nicht ableiten.« Einordnung: Die Vernehmung einer wegen falscher Zeugenaussage verurteilten Person als Partei ist unzulässig, eine Ausnahme bei fehlenden anderen Beweismitteln folgt nicht aus dem Wortlaut; die in `ZeugnisVerweigerung320` modellierten Ziffern 1 bis 4 des § 320 nennen ihn nicht; ob sich der Rechtssatz auf einen früheren Wortlaut bezieht, ist nicht geprüft; nicht modelliert.
* § 372, OGH **RS0040575** (`ECLI:AT:OGH0002:1955:RS0040575`, 7Ob352/55; 1955-08-31): »Zulässigkeit der Wiederholung der unbeeideten Vernehmung des Gegners der in erster Instanz beeidet vernommenen Partei durch das Berufungsgericht.« Einordnung: Das Berufungsgericht darf die unbeeidete Vernehmung des Gegners der in erster Instanz beeidet vernommenen Partei wiederholen; Berufungsverfahren, nicht modelliert.
* § 373, OGH **RS0103068** (`ECLI:AT:AUSL000:1964:RS0103068`, IIZR109/62; 1964-10-19): »Der persönlich haftende Gesellschafter einer in Liquidation befindlichen Kommanditgesellschaft kann, sofern er nicht Liquidator ist, zum Rechtsstreit der Gesellschaft nicht als Partei vornommen werden. Veröff: NJW 1965,106« Einordnung: Der persönlich haftende Gesellschafter einer in Liquidation befindlichen Kommanditgesellschaft kann, wenn er nicht Liquidator ist, im Rechtsstreit der Gesellschaft nicht als Partei vernommen werden; modelliert in `alsParteiZuBehandeln`.
* § 374, OGH **RS0040583** (`ECLI:AT:OGH0002:1964:RS0040583`, 7Ob135/64; 4Ob52/68; 1968-09-24): »Aus § 374 ZPO kann die Zulässigkeit der Unterlassung der Vernehmung einer der beiden Parteien unter gleichzeitiger Vernehmung der anwesenden Partei nicht abgeleitet werden.« Einordnung: Aus § 374 ist die Zulässigkeit der Unterlassung der Vernehmung einer der beiden Parteien bei gleichzeitiger Vernehmung der anwesenden Partei nicht abzuleiten; modelliert in `vernehmungNurEinerPartei` (Grund `ausParagraph374Abgeleitet`).
* § 375, OGH **RS0040593** (`ECLI:AT:OGH0002:1980:RS0040593`, 7Nd512/80; 8Nd501/81; 8Nd1/82; 5Nd524/82; 2Nd509/83; 8Nd3/86; 6Ob654/86; 7Ob663/86; 8Nd512/90; 7Nd3/94; 5Nd507/97; 16Ok4/26p; 2026-04-27): »Dem ersuchten Gericht ist die Prüfung der Zweckmäßigkeit und der prozessualen Richtigkeit des Rechtshilfeersuchens versagt.« Einordnung: Dem ersuchten Gericht ist die Prüfung der Zweckmäßigkeit und der prozessualen Richtigkeit des Rechtshilfeersuchens versagt; modelliert in `ersuchterRichterKannAblehnen`.
* § 375, OLG Wien **RW0001032** (`ECLI:AT:OLG0009:2022:RW0001032`, 3R149/22m; 2022-09-09): »Die Einvernahme einer Partei per Videokonferenz ist nur ausnahmsweise zulässig. Unübersteigliche Hindernisse liegen nur dann vor, wenn der Partei durch die Teilnahme an der Verhandlung nicht wieder gutzumachende Nachteile entstehen würden.« Einordnung: Die Einvernahme einer Partei per Videokonferenz ist nur ausnahmsweise zulässig; unübersteigliche Hindernisse liegen nur vor, wenn der Partei durch die Teilnahme an der Verhandlung nicht wieder gutzumachende Nachteile entstehen würden; Rechtssatz eines Oberlandesgerichts, der die Wertung `unuebersteiglicheHindernisse` in `ersuchterRichterZulaessig` füllt, aber nicht als eigene Regel modelliert ist (die Videokonferenz selbst nicht).
* § 375, OGH **RS0040587** (`ECLI:AT:OGH0002:1957:RS0040587`, 1N19/57; 1Nd541/78; 5Nd524/82; 2Nd509/83; 2Nd5/94; 4Nd517/97; 2Nc8/13v; 5Nc15/13w; 6Nc21/13k; 10Nc20/15w; 4Nc22/18z; 2018-11-27): »Auch dann, wenn für die Zweckmäßigkeit der Rechtshilfe die Auslegung einer gesetzlichen Bestimmung (etwa § 375 Abs 2 dritter Satz ZPO) eine Rolle spielt und strittig ist, ob der gesetzliche Tatbestand im konkreten Fall erfüllt ist, kann der ersuchte Richter das Ersuchen nicht ablehnen.« Einordnung: Auch wenn die Auslegung des § 375 Abs 2 für die Zweckmäßigkeit der Rechtshilfe strittig ist, kann der ersuchte Richter das Ersuchen nicht ablehnen; modelliert in `ersuchterRichterKannAblehnen`.
* § 375, OGH **RS0040610** (`ECLI:AT:OGH0002:1970:RS0040610`, 2Ob287/70; 5Ob46/72; 2Ob199/72 (2Ob200/72); 8Ob8/78; 1Ob154/97x; 1Ob189/03f; 2Ob59/09d; 7Ob99/13d; 2013-06-19): »Keine Mangelhaftigkeit des Berufungsverfahrens, wenn das Berufungsgericht im Rahmen seiner Beweiswiederholung die Protokolle über die Aussage von Zeugen und Parteien, die vom Erstgericht im Rechtshilfeweg vernommen wurden, verliest und dagegen kein Einspruch erhoben wird.« Einordnung: Keine Mangelhaftigkeit des Berufungsverfahrens, wenn das Berufungsgericht bei der Beweiswiederholung Protokolle über die im Rechtshilfeweg vernommenen Aussagen verliest und kein Einspruch erhoben wird; Berufungsverfahren, nicht modelliert.
* § 375, LG **RWZ0000069** (`ECLI:AT:LG00003:2001:RWZ0000069`, 40R216/01p; 2001-08-09): »Ladungen zur Parteienvernehmung sind trotz ausgewiesener Bevollmächtigung an die Partei selbst zuzustellen.« Einordnung: Ladungen zur Parteienvernehmung sind trotz ausgewiesener Bevollmächtigung an die Partei selbst zuzustellen; Rechtssatz eines Landesgerichts; modelliert in `ladungAnDiePartei`; steht in Spannung zu OLG Wien RW0001060 (siehe Spannungen).
* § 375, OGH **RS0037240** (`ECLI:AT:OGH0002:1973:RS0037240`, 7Ob175/73; 5Ob31/75; 10ObS112/89; 1989-05-09): »Das Vorgehen nach § 380 Abs 2 ZPO, obwohl weder im Beweisbeschluß auf Durchführung der Parteienvernehmung, somit entgegen der Vorschrift des § 277 Abs 1 ZPO, noch in der mittels ZPForm 44 ergangenen Ladung zur Parteienvernehmung, somit entgegen der Vorschrift des § 375 Abs 2 ZPO, die Tatsachen, welche Gegenstand dieses Beweismittels sein sollten, angeführt worden waren, stellt einen Verfahrensmangel dar. § 196 ZPO setzt ein Einlassen der durch den Mangel beschwerten Partei trotz Kenntnis desselben oder diesbezüglichen Kennenmüssens voraus. Nur wenn die Partei auch wirklich als Partei vernommen worden wäre, ohne daß sie vorher die Nichtbekanntgabe der Beweisgegenstände beanstandet hätte, wäre daher eine nachträgliche Bemängelung im Hinblick auf § 196 ZPO unstatthaft.« Einordnung: Das Vorgehen nach § 380 Abs 2, obwohl weder der Beweisbeschluss (§ 277 Abs 1) noch die Ladung die Tatsachen der Parteienvernehmung nennt (§ 375 Abs 2), ist ein Verfahrensmangel; die nachträgliche Bemängelung ist im Hinblick auf § 196 nur ausgeschlossen, wenn die Partei vernommen wurde, ohne die Nichtbekanntgabe zu beanstanden; modelliert in `mangelOhneMitteilungDerTatsache` (siehe Spannungen).
* § 375, OGH **RS0040611** (`ECLI:AT:OGH0002:1959:RS0040611`, 2Ob267/59; 6Ob353/60; 1Ob32/66; 5Ob2/71; 6Ob142/75; 1975-12-18): »Aus der Anführung des Umstandes, daß auch unverhältnismäßige Kosten einen Grund zum Abgehen von der Norm des § 375 Abs 2 Satz 1 ZPO abgeben, ist zu erkennen, daß nach dem Willen des Gesetzgebers nicht übermäßige Anforderungen gestellt werden dürfen. Ob ein Verstoß gegen diese Norm als wesentlich bezeichnet werden muß, ist nach der Lage des einzelnen Falles zu beurteilen.« Einordnung: Aus der Nennung unverhältnismäßiger Kosten ist zu erkennen, dass nicht übermäßige Anforderungen gestellt werden dürfen; ob ein Verstoß wesentlich ist, beurteilt sich nach dem Einzelfall; steht in der Wertung `unverhaeltnismaessigeKosten` in `ersuchterRichterZulaessig`, nicht als eigene Regel modelliert.
* § 375, OGH **RS0040617** (`ECLI:AT:OGH0002:1966:RS0040617`, 1Ob252/66; 1966-10-13): »Verhältnis von § 375 Abs 2 ZPO zu §§ 10, 12 JMV vom 09.12.1897, RGBl 283.« Einordnung: Der Rechtssatz betrifft das Verhältnis des § 375 Abs 2 zu den §§ 10, 12 der JMV vom 9. 12. 1897; außer Kraft, nicht modelliert.
* § 375, OGH **RS0040618** (`ECLI:AT:OGH0002:1966:RS0040618`, 6Ob44/66; 1966-02-16): »Der Grundsatz, daß das Berufungsgericht im Falle einer Beweiswiederholung nicht gehalten ist, auch die Parteienvernehmung zu wiederholen, gilt nur, wenn das Berufungsgericht auf Grund der Aussagen der Zeugen bestimmte Tatsachen als erwiesen angenommen hat. Er gilt aber dann nicht, wenn das Erstgericht eine bestimmte Tatsache auf Grund der Aussage eines Zeugen und einer Partei als erwiesen angenommen hat, das Berufungsgericht die Zeugenaussage aber nicht für glaubwürdig hält.« Einordnung: Das Berufungsgericht ist bei Beweiswiederholung nicht gehalten, die Parteienvernehmung zu wiederholen, wenn es auf Grund der Aussagen der Zeugen bestimmte Tatsachen als erwiesen angenommen hat, anders wenn das Erstgericht eine Tatsache auf Grund von Zeuge und Partei angenommen hat und das Berufungsgericht dem Zeugen nicht glaubt; Berufungsverfahren, nicht modelliert.
* § 375, OGH **RS0040605** (`ECLI:AT:OGH0002:1962:RS0040605`, 5Ob36/62; 1962-03-29): »Die Außerachtlassung der Vorschrift des § 375 Abs 2 ZPO, nach welcher die zu vernehmende Partei unter Mitteilung der Tatsache zu laden ist, über welche die Abhörung stattfinden soll, begründet einen Mangel des Verfahrens.« Einordnung: Die Außerachtlassung der Vorschrift des § 375 Abs 2, nach der die zu vernehmende Partei unter Mitteilung der Tatsache zu laden ist, über die die Abhörung stattfinden soll, begründet einen Mangel des Verfahrens; der geltende Text nennt diese Pflicht nicht (siehe Spannungen); modelliert in `mangelOhneMitteilungDerTatsache`.
* § 376, OLG Wien **RW0000227** (`ECLI:AT:OLG0009:1997:RW0000227`, 7Rs321/97w; 1997-12-01): »Dem Gericht steht die Fragestellung an die Partei (informative Befragung) jederzeit frei. Das auf diese Befragung hin Vorgebrachte gilt als Parteivorbringen. Das Ergebnis einer informativen Befragung kann aber nicht die Parteienvernehmung ersetzen. Wird eine Feststellung auf das Ergebnis einer informativen Befragung gestützt und wird dies im Berufungsverfahren als mangelhaft gerügt, so führt dies zur Aufhebung des Urteils gemäß §§ 2 ASGG, 496 Abs 2 ZPO.« Einordnung: Dem Gericht steht die Fragestellung an die Partei (informative Befragung) jederzeit frei; das darauf Vorgebrachte gilt als Parteivorbringen, die Befragung kann die Parteienvernehmung nicht ersetzen; modelliert in `informativeBefragungErsetztVernehmung` (Rechtssatz eines Oberlandesgerichts; die Aufhebungsfolge nicht).
* § 376, OGH **RS0037401** (`ECLI:AT:OGH0002:1977:RS0037401`, 1Ob608/77; 3Ob607/82; 1982-11-17): »Im Eheverfahren besteht eine besonders weitgehende Anleitungspflicht des Richters zur Erforschung der materiellen Wahrheit und der Hintanhaltung ungerechter Prozeßergebnisse, auch wenn die Parteien durch Rechtsanwälte vertreten sind. Bestehen bei einer Partei Zweifel, ist sie ohne Rücksicht auf vorherige schriftliche Belehrung auch nochmals auf die Bedeutung der Bestimmungen der §§ 376, 377, 381 ZPO hinzuweisen, wenn sie sich weigert, vor Ablegung einer beeideten Parteiaussage des anderen Ehegatten eine unbeeidete Parteiaussage abzulegen.« Einordnung: Im Eheverfahren besteht eine besonders weitgehende Anleitungspflicht; bei Zweifeln ist die Partei nochmals auf die Bedeutung der §§ 376, 377 und 381 hinzuweisen; Eheverfahren, nicht modelliert.
* § 376, OGH **RS0005320** (`ECLI:AT:OGH0002:1978:RS0005320`, 1Ob734/78; 1978-11-08): »Die Vernehmung der gefährdeten Partei allein ist zur Bescheinigung ihres Anspruches zulässig, wenn sich die des Gegners nicht sofort im Sinne des § 274 ZPO ausführen läßt.« Einordnung: Die Vernehmung der gefährdeten Partei allein ist zur Bescheinigung ihres Anspruchs zulässig, wenn sich die des Gegners nicht sofort ausführen lässt (§ 274); modelliert in `vernehmungNurEinerPartei`.
* § 376, OGH **RS0040621** (`ECLI:AT:OGH0002:1978:RS0040621`, 1Ob734/78; 1978-11-08): »Das Gericht muß sich mit der Vernehmung einer Partei begnügen, wenn die andere sich an einem Ort befindet, an dem die Vernehmung nicht oder nicht als absehbarer Zeit durchgeführt werden kann.« Einordnung: Das Gericht muss sich mit der Vernehmung einer Partei begnügen, wenn die andere sich an einem Ort befindet, an dem die Vernehmung nicht oder nicht in absehbarer Zeit durchgeführt werden kann; modelliert in `vernehmungNurEinerPartei`.
* § 376, OGH **RS0040628** (`ECLI:AT:OGH0002:1955:RS0040628`, 1Ob330/54; 4Ob557/75; 1975-09-09): »Wenn seitens einer Partei im Verfahren vor dem Erstgericht auf ihre Vernehmung verzichtet wird, so wirkt ein solcher Verzicht nicht ohne weiters auch für das Berufungsverfahren, wenn dieses die vom Erstgericht aufgenommenen Beweise zwecks Vornahme abweichender Feststellungen wiederholt.« Einordnung: Der Verzicht einer Partei auf ihre Vernehmung im Verfahren vor dem Erstgericht wirkt nicht ohne weiteres auch für das Berufungsverfahren, wenn dieses die Beweise für abweichende Feststellungen wiederholt; modelliert in `verzichtWirktImBerufungsverfahren`.
* § 376, OGH **RS0040351** (`ECLI:AT:OGH0002:1954:RS0040351`, 1Ob255/54; 1954-05-12): »Aus der Tatsache, das eine Partei im Laufe des Rechtsstreites einen längeren Studienaufenthalt im Ausland (USA) antritt, kann nicht geschlossen werden, daß sie auf ihre Vernehmung als Partei verzichtet hat.« Einordnung: Aus einem längeren Studienaufenthalt im Ausland kann nicht auf den Verzicht auf die Vernehmung geschlossen werden; modelliert in `verzichtAusAuslandsaufenthalt`.
* § 376, OGH **RS0040626** (`ECLI:AT:OGH0002:1953:RS0040626`, 4Ob15/53; 1953-04-24): »Es begründet keine Mangelhaftigkeit, wenn nicht alle Kläger oder Beklagten als Partei vernommen werden.« Einordnung: Es begründet keine Mangelhaftigkeit, wenn nicht alle Kläger oder Beklagten als Partei vernommen werden; modelliert in `mangelBeiNichtVernehmungAllerStreitgenossen`.

Gelesen und als nicht einschlägig gestrichen (Rechtssatz zur Gesellschafter-Eigenschaft eines Laienrichters (RS0040580) und zum Standesrecht der Rechtsanwälte (RS0120240), ohne Bezug auf die Parteienvernehmung): RS0040580, RS0120240.

## Spannungen

### Die Ladung zur Parteienvernehmung ist an die Partei selbst oder an ihren Bevollmächtigten zuzustellen
**Art:** Gerichte

**Wortlaut:** § 375 Abs 2 Satz 1: „Diese Befragung hat vor dem erkennenden Gerichte zu geschehen.“ (`NOR12020511`); der Wortlaut sagt nichts zur Zustellung der Ladung.

**Rechtsprechung:** LG RWZ0000069 (2001-08-09): »Ladungen zur Parteienvernehmung sind trotz ausgewiesener Bevollmächtigung an die Partei selbst zuzustellen.« Dagegen OLG Wien RW0001060 (2023-10-20), zu § 381: »Die freie Würdigung des Nichterscheinens der Partei setzt voraus, dass die Partei ordnungsgemäß vorgeladen wurde. Hat sie eine Prozessvollmacht erteilt, dann ist die Ladung der Partei diesem zuzustellen. Der Prozessbevollmächtigte kann auch wirksam auf eine Zustellung der Ladung verzichten.«

**Modell:** Das Modell lässt die Zustellung an die Partei `offen`, wenn sie einen Bevollmächtigten hat (`ladungAnDiePartei`); ohne Bevollmächtigten ist an die Partei zuzustellen. Die Rechtssätze sind vereinbar, wenn „zuzustellen“ in dem einen die Ladung zum persönlichen Erscheinen der Partei meint, in dem anderen die Ladung, auf die sich die Säumnisfolge stützt; der Text beider Rechtssätze sagt es nicht.

### Mitteilung der Tatsache bei der Ladung: Pflicht nach den Rechtssätzen, nicht im geltenden Wortlaut
**Art:** Höchstgericht

**Wortlaut:** § 375 Abs 2 Satz 2: „Die Beweisaufnahme durch einen ersuchten Richter ist nur zulässig, wenn dem persönlichen Erscheinen der Partei unübersteigliche Hindernisse entgegenstehen, oder dasselbe unverhältnismäßige Kosten verursachen würde.“ (`NOR12020511`); der geltende Text nennt keine Pflicht, bei der Ladung die Tatsachen mitzuteilen, über die die Partei abgehört werden soll.

**Rechtsprechung:** OGH RS0040605: »Die Außerachtlassung der Vorschrift des § 375 Abs 2 ZPO, nach welcher die zu vernehmende Partei unter Mitteilung der Tatsache zu laden ist, über welche die Abhörung stattfinden soll, begründet einen Mangel des Verfahrens.« Ähnlich RS0037240: Das Vorgehen nach § 380 Abs 2 ohne Angabe der Tatsachen in Beweisbeschluss und Ladung (»entgegen der Vorschrift des § 375 Abs 2 ZPO«) sei ein Verfahrensmangel. Der geltende Text des § 375 Abs 2 hat zwei Sätze; RS0040587 spricht von einem dritten Satz des § 375 Abs 2. Ob die Pflicht früher im Text stand, ist nicht geprüft.

**Modell:** Das Modell lässt es `offen`, ob die unterbliebene Mitteilung der Tatsache ein Verfahrensmangel ist (`mangelOhneMitteilungDerTatsache`), weil die Rechtssätze eine Vorschrift voraussetzen, die der geltende Wortlaut nicht hat; die Rechtssätze lassen sich vereinbaren, wenn die Pflicht aus § 277 Abs 1 (Angabe der Tatsachen im Beweisbeschluss) oder aus allgemeinen Grundsätzen folgt; der Text sagt es nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Subsidiarität der Parteienvernehmung (§ 371):** Die Rechtssätze RS0040615 und RS0039981 setzen einen Grundsatz der Subsidiarität voraus; der Wortlaut („kann auch durch die Vernehmung der Parteien geführt werden“) nennt ihn nicht; das Modell führt ihn als Rechtsprechung (`subsidiaeritaetGilt`).
* **Vernehmung nur einer Partei (§§ 371, 374, 380 Abs 2):** OGH RS0040738 sagt, die Vernehmung nur einer Partei sei „nur als Säumnisfolge nach § 380 Abs 2 ZPO zulässig“; zugleich nennen OGH RS0040621 (Vernehmungsort nicht erreichbar) und RS0005320 (gefährdete Partei, § 274) weitere Fälle; das Modell führt alle drei als zulässig und die Ableitung aus § 374 (RS0040583) als ausgeschlossen (`vernehmungNurEinerPartei`).
* **Ausschließungsgründe (§ 372):** „einer der Ausschließungsgründe des § 320“ verweist auf die Zeugnisverbote der Ziffern 1 bis 4 (`ZeugnisVerweigerung320.zeugnisunzulaessig`); der Rechtssatz RS0040577 zur wegen falscher Zeugenaussage verurteilten Person nennt einen Grund, den die modellierten Ziffern nicht kennen (nicht modelliert).
* **Vertreter und Vertretener (§ 373 Abs 1):** „Dem Ermessen des Gerichtes überlassen“ lässt jede der drei Verfügungen zu, soweit nach § 372 statthaft; das Modell übernimmt die Statthaftigkeit als Wertung der Eingabe; sie folgt aus dem Verbot des § 372 über `statthaftNach372` (`vernehmungBeiVertretung`, Satz `verbot_nach_372_schliesst_verfuegung_aus`).
* **Offene Gesellschaft (§ 373 Abs 3):** „Alle Gesellschafter“ bei der offenen Gesellschaft, „alle persönlich haftenden Gesellschafter“ bei der Kommanditgesellschaft; die Zuordnung des Kommanditisten und der Gesellschafter einer Kapitalgesellschaft regelt der Text nicht (`Prozessfaehigkeit.Ausgang.nichtGeregelt` in `alsParteiZuBehandeln`).
* **Gerichtliche Beurteilung (§ 374):** „unter sorgfältiger Würdigung aller Umstände“ nennt keinen Maßstab; das Modell sagt nur, dass die Beurteilung zu treffen ist und welche Voraussetzungen sie auslösen (`beweisfuehrungKannEntfallen`), nicht, wie sie ausfällt.
* **Satzteilung (§§ 373, 374, 375):** Der RIS-Text zerlegt § 373 Abs 1 Satz 1 und 2, § 374 Satz 1 und 2 und § 375 Abs 1 Satz 4 und 5 an der Abkürzung „§.“ beziehungsweise „§§.“; die Teile sind derselben Definition zugeordnet.
* **Sinngemäß (§ 375 Abs 1 Satz 4 und 5):** Der Text nennt die §§ 340 bis 343, nicht, was „sinngemäß“ im Einzelnen ändert; das Modell sagt nur, dass sie gelten (`vorschriftSinngemaess`).
* **„Unübersteigliche Hindernisse“ und „unverhältnismäßige Kosten“ (§ 375 Abs 2 Satz 2):** Der Text nennt keine Maße; ein Oberlandesgericht verlangt für die Videokonferenz nicht wieder gutzumachende Nachteile (RW0001032), der OGH sagt, es seien nicht übermäßige Anforderungen zu stellen (RS0040611); das Modell lässt beide Voraussetzungen als Wertungen der Eingabe (`ersuchterRichterZulaessig`).
* **„In der Regel“ (§ 376 Abs 2 Satz 1):** Der Text nennt kein Maß für die Ausnahme von der Befragung beider Parteien; das Modell lässt die Abweichung als Wertung der Eingabe (`beideParteienBefragt`).

## Befunde

Das Modul `Parteivernehmung371` bildet die Paragraphen 371 bis 376 in 32 Definitionen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Anordnung (`anordnung_371_beispiele`, `unterlassung_nie_besteht`):** Auf Antrag und von Amts wegen bei streitigen erheblichen Tatsachen; die Unterlassung ist nur bei Eignung ein Mangel (notwendige Bedingung, nie `besteht`).
* **Ausschluss und Beteiligte (`beteiligte_373_beispiele`, `verbot_nach_372_schliesst_verfuegung_aus`, `verbot_nach_372_laesst_beweisfuehrung_entfallen`, `insolvenz_nie_ausgeschlossen`):** Der Ausschluss ist das Zeugnisverbot des § 320 (Delegation an `ZeugnisVerweigerung320.zeugnisunzulaessig`; der Satz `abhoerung_wie_zeugnisverbot` entfaltet nur die Definition); die Statthaftigkeit der Abhörung geht aus diesem Verbot in § 373 Abs 1 und § 374 ein (`statthaftNach372`, `unstatthaftNach372`: ein offenes Verbot bleibt offen, es wird nicht zu einem `Bool` gepresst); die Vernehmung bei Vertretung, Insolvenz und Gesellschaften; im Insolvenzfall schweigt der Text, wenn eine Voraussetzung fehlt, und sagt nie „unzulässig“.
* **Entfall (`entfall_374_beispiele`):** Jede der Voraussetzungen genügt; ein `ja` schlägt ein `offen`.
* **Befragung (`befragung_375_beispiele`, `ersuchter_richter_nie_besteht`, `ersuchter_richter_entlastet`, `ersuchter_richter_fehlt`):** Die Grenzen 339 und 340, 343 und 344 für den Verweis auf die §§ 340 bis 343; der ersuchte Richter ist nur notwendige Bedingung; die Befragung nicht vor dem erkennenden Gericht ruft `ersuchterRichterZulaessig` selbst auf: Liegt die Ausnahme vor, ist die Pflicht entfallen, fehlt sie, verfehlt, ist sie offen, bleibt es offen (die Verkettung ist durch Sätze belegt).
* **Reihenfolge (`reihenfolge_376_beispiele`):** Die unbeeidete Vernehmung geht der eidlichen voraus; die Ausnahme von der Befragung beider Parteien.

**Annahmen:**

* Die Zerlegung des RIS-Textes ist nicht künstlich; jeder Absatz und Satz ist einer eigenen Stelle zugeordnet; die an Abkürzungen geteilten Sätze (§ 373 Abs 1, § 374, § 375 Abs 1 Satz 4 und 5) sind derselben Definition zugeordnet.
* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* „kann“ in § 371 ist eine Möglichkeit mit der Voraussetzung der streitigen erheblichen Tatsache; eine erfüllte Voraussetzung ist hinreichend, aber sie sagt nicht, dass die Vernehmung geboten ist.
* Die Ziffern 1 bis 4 des § 320 sind die Ausschließungsgründe des § 372; der Rechtssatz RS0040577 nennt einen Grund, den diese Ziffern nicht kennen; ob er sich auf einen früheren Wortlaut bezieht, ist nicht geprüft (nicht modelliert).
* „Nur … wenn“ in § 375 Abs 2 Satz 2 ist eine notwendige Bedingung (`nurWenn`).

## Nicht modelliert

Nicht abgebildet sind die Verhältnisse des Berufungsverfahrens über die modellierten Folgen hinaus (OGH RS0040575, RS0040610, RS0040618), das Eheverfahren (RS0037401), die frühere Verordnung über die Rechtshilfe (RS0040617), die Videokonferenz (OLG Wien RW0001032), die Frage des konkludenten Verzichts im Einzelnen und die Rechtssätze zur Verurteilung wegen falscher Zeugenaussage (RS0040577).

## Mutationstest

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 76 Mutanten, 72 gültig, 70 getötet, 2 überlebt, 4 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (4 von 9):** `unterlassung_nie_besteht`, `abhoerung_wie_zeugnisverbot`, `insolvenz_nie_ausgeschlossen`, `ersuchter_richter_nie_besteht`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (4):** `unterlassungAlsVerfahrensmangel`, `abhoerungUnzulaessig`, `vernehmungNurEinerPartei`, `abgesondertesRechtsmittelGegenAnordnung`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 4 gebildet, 4 gültig, 4 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Nach dem Review (17. Dezember 2026), geänderte Definitionen erneut geprüft** (`statthaftNach372`, `unstatthaftNach372`, `vernehmungBeiVertretung`, `beweisfuehrungKannEntfallen`, `befragungVorErkennendemGericht`; `-j 2`): 12 Mutanten, 10 gültig, 8 getötet, 2 überlebt (beide gleichwertig: Vertauschung der Argumente von `Wertung.und` in `vernehmungBeiVertretung` und von `Wertung.oder` in `beweisfuehrungKannEntfallen`), 2 ungültig. Dazu fünf gezielte Handmutanten, alle getötet: (1) `| .nichtGeregelt => .nichtGeregelt` → `| .besteht => .nichtGeregelt` in `befragungVorErkennendemGericht` (der alte Fehler der Verkettung; bricht `befragung_375_beispiele`); (2) `.besteht => .nein` → `.besteht => .ja` in `statthaftNach372`; (3) die Negation in `unstatthaftNach372` entfernt; (4) `Wertung.und` → `Wertung.oder` bei ‚beide‘ in `vernehmungBeiVertretung`; (5) `Wertung.oder` → `Wertung.und` in `beweisfuehrungKannEntfallen`.
* **Überlebende:**
  * `beweisfuehrungKannEntfallen` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
  * `ersuchterRichterZulaessig` (argumente): gleichwertig: `Wertung.und` und `Wertung.oder` sind kommutativ (Wahrheitstafel nach Kleene); der Tausch ändert keinen Wert.
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `abhoerungUnzulaessig`: `zeugnisunzulaessig l` → `.nichtGeregelt` bricht `abhoerung_wie_zeugnisverbot`.
  * `vernehmungImInsolvenzverfahren`: `then .besteht else .nichtGeregelt` → `then .besteht else .ausgeschlossen` bricht `beteiligte_373_beispiele`, `insolvenz_nie_ausgeschlossen`.
  * `ersuchterRichterZulaessig`: `nurWenn (` → `befugnis (` bricht `befragung_375_beispiele`, `ersuchter_richter_nie_besteht`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 371, 372, 373, 374, 375, 376 ZPO, OGH RS0040840, RS0040738, RS0040583, RS0040587, RS0040605, RS0040621 | `anordnung_371_beispiele`, `beteiligte_373_beispiele`, `entfall_374_beispiele`, `befragung_375_beispiele`, `reihenfolge_376_beispiele`

namespace AustrianLawLean.ZPO.Parteivernehmung371

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Parteienvortraege176 (nurWenn)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Zeugenlage zeugnisunzulaessig)

/-! ## Zulässigkeit und Anordnung (§ 371) -/

/-- Aus welchem Anlass die Parteienvernehmung angeordnet wird. -/
inductive Anlass371 where
  /-- Auf Antrag einer Partei. -/
  | antrag
  /-- Von Amts wegen. -/
  | amtswegen
  /-- Aus einem anderen Anlass, den der Text nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Kann der Beweis durch Vernehmung der Parteien geführt und angeordnet werden? Ja (`besteht`) für streitige Tatsachen, die für die Entscheidung erheblich sind (Wertung `erheblich`: `ja` besteht, `nein` nicht geregelt, `offen` offen), auf Antrag und von Amts wegen. Ist die Tatsache nicht streitig oder der Anlass ein anderer, regelt der Satz nichts (`nichtGeregelt`).
    * @key p371/t1 -/
def parteienvernehmungAnordenbar (a : Anlass371) (tatsacheStreitig : Bool) (erheblich : Wertung) : Ausgang :=
  match a with
  | .andere => .nichtGeregelt
  | .antrag | .amtswegen => if tatsacheStreitig then Ausgang.ausWertung erheblich else .nichtGeregelt

/-- Gilt der Grundsatz der Subsidiarität der Parteienvernehmung? Nach der Rechtsprechung ja (`besteht`, vorausgesetzt von OGH RS0040615 und RS0039981; der Wortlaut des § 371 nennt ihn nicht), nicht in Statussachen wegen des Untersuchungsgrundsatzes (`ausgeschlossen`; OGH RS0040615) und nicht, wenn der Beweispflichtige sich zum Beweis seiner Prozessbehauptung nur auf seine Parteienvernehmung berufen hat (`ausgeschlossen`; OGH RS0039981).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def subsidiaeritaetGilt (statussache beruftSichNurAufParteienvernehmung : Bool) : Ausgang :=
  if statussache || beruftSichNurAufParteienvernehmung then .ausgeschlossen else .besteht

/-- Ist die Unterlassung der Parteienvernehmung ein Verfahrensmangel? Nur wenn sich die Parteienvernehmung zur Beweisführung der strittigen Tatsache eignet (OGH RS0040840: Ob sie durchzuführen ist, ist Beweiswürdigung): eine notwendige Bedingung (`nurWenn`), daher nie schon `besteht`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def unterlassungAlsVerfahrensmangel (eignetSichZurBeweisfuehrung : Wertung) : Ausgang :=
  nurWenn eignetSichZurBeweisfuehrung

/-- Begründet die Nichteinvernahme einer Partei Nichtigkeit? Nein (`ausgeschlossen`; OGH RS0040709: höchstens Mangelhaftigkeit), wenn eine Partei nicht vernommen wurde; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def nichtigkeitDurchNichteinvernahme (parteiNichtVernommen : Bool) : Ausgang :=
  if parteiNichtVernommen then .ausgeschlossen else .nichtGeregelt

/-- Ein Geständnis oder eine Prozessbehauptung durch die Parteiaussage? Nein (`ausgeschlossen`): Wissensmitteilungen in der Parteienvernehmung sind kein Geständnis, sondern ein Beweismittel der freien Beweiswürdigung (OGH RS0035709), und Angaben in der Parteiaussage können Prozessbehauptungen nicht ersetzen (OGH RS0038037).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def parteiaussageAlsGestaendnisOderBehauptung (esIstEineAussageInDerParteienvernehmung : Bool) : Ausgang :=
  if esIstEineAussageInDerParteienvernehmung then .ausgeschlossen else .nichtGeregelt

/-- Ist die Aussage der Partei zur Klärung einer Frage geeignet, die einer besonderen Sachkunde bedarf? Grundsätzlich nein (`ausgeschlossen`; OLG Innsbruck RI0100212), wenn die Frage der Beurteilung durch Sachverständige vorbehalten ist; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def aussageFuerFachfrageGeeignet (fachfrageDemSachverstaendigenVorbehalten : Bool) : Ausgang :=
  if fachfrageDemSachverstaendigenVorbehalten then .ausgeschlossen else .nichtGeregelt

/-- Ist das Berufungsverfahren wegen Unterlassung der Parteienvernehmung mangelhaft? Nein (`ausgeschlossen`), wenn die Partei trotz Ladung ohne Entschuldigung ferngeblieben ist (OGH RS0040646) oder das Berufungsgericht die Vernehmung wegen hinreichender Klärung durch andere Beweise ablehnt (OGH RS0040749: nicht mit Revision bekämpfbar); sonst regelt keiner der Rechtssätze etwas (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 371. -/
def berufungsverfahrenMangelhaft (parteiUnentschuldigtFerngeblieben hinreichendDurchAndereBeweiseGeklaert : Bool) : Ausgang :=
  if parteiUnentschuldigtFerngeblieben || hinreichendDurchAndereBeweiseGeklaert then .ausgeschlossen else .nichtGeregelt

/-! ## Ausschluss und Beteiligte (§§ 372 und 373) -/

/-- Darf die Partei zum Zweck der Beweisführung nicht abgehört werden? Das Verbot gilt (`besteht`), wenn in Ansehung ihrer Vernehmung einer der Ausschließungsgründe des § 320 vorliegt (`ZeugnisVerweigerung320.zeugnisunzulaessig`: Ziffern 1 bis 4); liegt keiner vor, regelt § 372 nichts (`nichtGeregelt`).
    * @key p372/t1 -/
def abhoerungUnzulaessig (l : Zeugenlage) : Ausgang :=
  zeugnisunzulaessig l

/-- Wer bei einem Rechtsstreit eines gesetzlichen Vertreters einer schutzberechtigten Person vernommen werden kann. -/
inductive Vernommener where
  /-- Der gesetzliche Vertreter. -/
  | vertreter
  /-- Die schutzberechtigte Person. -/
  | schutzberechtigte
  /-- Beide. -/
  | beide
  deriving DecidableEq, Repr

/-- Ob die Abhörung nach § 372 statthaft erscheint, aus dem Ergebnis von `abhoerungUnzulaessig`: Gilt das Verbot (`besteht`), ist sie nicht statthaft (`nein`); ist das Verbot offen, ist es auch die Statthaftigkeit (`offen`); sonst regelt § 372 kein Verbot und die Abhörung erscheint statthaft (`ja`). -/
def statthaftNach372 (verbot : Ausgang) : Wertung :=
  match verbot with
  | .besteht => .nein
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .ja

/-- Ob die Abhörung nach § 372 unstatthaft ist (die Gegenwertung zu `statthaftNach372`). -/
def unstatthaftNach372 (verbot : Ausgang) : Wertung :=
  Wertung.nicht (statthaftNach372 verbot)

/-- Kann das Gericht die Vernehmung des Vertreters, der schutzberechtigten Person oder beider verfügen? Es steht in seinem Ermessen (`besteht`), soweit die Abhörung der betreffenden Person nach § 372 statthaft erscheint (Wertung, aus dem Verbot des § 372 abgeleitet: `statthaftNach372 (abhoerungUnzulaessig …)`); erscheint sie bei einer der Personen nicht statthaft, ist die Verfügung für sie ausgeschlossen (`ausgeschlossen`), für ‚beide‘ ausgeschlossen, wenn sie für eine der beiden nicht statthaft ist; ist die Statthaftigkeit offen und keine Person feststehend nicht statthaft, bleibt es `offen`.
    * @key p373/abs1/satz1
    * @key p373/abs1/satz2 -/
def vernehmungBeiVertretung (w : Vernommener) (vertreterStatthaft schutzberechtigteStatthaft : Wertung) : Ausgang :=
  match w with
  | .vertreter => befugnis vertreterStatthaft
  | .schutzberechtigte => befugnis schutzberechtigteStatthaft
  | .beide => befugnis (Wertung.und vertreterStatthaft schutzberechtigteStatthaft)

/-- Können im Insolvenzverfahren der Schuldner oder der Insolvenzverwalter oder beide als Partei vernommen werden? Ja (`besteht`), wenn über das Vermögen einer Partei ein Insolvenzverfahren eröffnet ist und der Rechtsstreit einen in die Insolvenzmasse fallenden Anspruch betrifft; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p373/abs2 -/
def vernehmungImInsolvenzverfahren (insolvenzverfahrenEroeffnet streitBetrifftMasseanspruch : Bool) : Ausgang :=
  if insolvenzverfahrenEroeffnet && streitBetrifftMasseanspruch then .besteht else .nichtGeregelt

/-- Die Art des Rechtssubjekts, das den Rechtsstreit führt. -/
inductive Rechtssubjekt where
  /-- Eine offene Gesellschaft. -/
  | offeneGesellschaft
  /-- Eine Kommanditgesellschaft. -/
  | kommanditgesellschaft
  /-- Eine andere Gesellschaft, Genossenschaft, Gemeinde, ein Verein oder sonst ein nicht zu den physischen Personen gehörendes Rechtssubjekt. -/
  | andereNichtNatuerlichePerson
  /-- Eine natürliche Person. -/
  | natuerlichePerson
  deriving DecidableEq, Repr

/-- Wer in Bezug auf die Vernehmung als Partei zu behandeln ist. -/
inductive Beteiligter where
  /-- Ein Gesellschafter. -/
  | gesellschafter
  /-- Ein persönlich haftender Gesellschafter. -/
  | persoenlichHaftenderGesellschafter
  /-- Ein gesetzlicher Vertreter. -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- Ist der Beteiligte in Bezug auf die Vernehmung als Partei zu behandeln? Ja (`besteht`) für alle Gesellschafter einer offenen Gesellschaft, alle persönlich haftenden Gesellschafter einer Kommanditgesellschaft und die gesetzlichen Vertreter eines anderen nicht natürlichen Rechtssubjekts; für andere Zuordnungen regelt Abs 3 nichts (`nichtGeregelt`). Ein persönlich haftender Gesellschafter einer in Liquidation befindlichen Kommanditgesellschaft, der nicht Liquidator ist, kann nach OGH RS0103068 nicht als Partei vernommen werden (`ausgeschlossen`).
    * @key p373/abs3 -/
def alsParteiZuBehandeln (r : Rechtssubjekt) (b : Beteiligter) (kommanditgesellschaftInLiquidation istLiquidator : Bool) : Ausgang :=
  match r, b with
  | .offeneGesellschaft, .gesellschafter => .besteht
  | .kommanditgesellschaft, .persoenlichHaftenderGesellschafter =>
      if kommanditgesellschaftInLiquidation && !istLiquidator then .ausgeschlossen else .besteht
  | .andereNichtNatuerlichePerson, .gesetzlicherVertreter => .besteht
  | _, _ => .nichtGeregelt

/-- Hat das Gericht zu bestimmen, ob alle oder welche der Personen abzuhören sind, wenn mehrere vernommen werden können (Abs 1 bis 3 oder Streitgenossen)? Pflicht erfüllt (`besteht`), wenn es bestimmt hat; sonst verfehlt (`ausgeschlossen`); können nicht mehrere Personen vernommen werden, regelt Abs 4 nichts (`nichtGeregelt`).
    * @key p373/abs4 -/
def auswahlDerAbzuhoerendenBestimmt (mehrerePersonenVernehmbar gerichtHatBestimmt : Bool) : Ausgang :=
  if !mehrerePersonenVernehmbar then .nichtGeregelt else if gerichtHatBestimmt then .besteht else .ausgeschlossen

/-- Ist es ein Mangel, wenn nicht alle Kläger oder Beklagten als Partei vernommen werden? Nein (`ausgeschlossen`; OGH RS0040626), wenn mehrere Streitgenossen auf einer Seite stehen und nicht alle vernommen wurden; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 373 Abs 4. -/
def mangelBeiNichtVernehmungAllerStreitgenossen (nichtAlleStreitgenossenVernommen : Bool) : Ausgang :=
  if nichtAlleStreitgenossenVernommen then .ausgeschlossen else .nichtGeregelt

/-! ## Entfall der Beweisführung (§ 374) -/

/-- Kann die Beweisführung durch Vernehmung der Parteien ganz entfallen? Das Gericht beurteilt es unter sorgfältiger Würdigung aller Umstände, wenn es die Überzeugung gewonnen hat, dass die Partei, der der Beweis obliegt, von der streitigen Tatsache keine Kenntnis hat (Wertung), oder wenn die Abhörung dieser Partei nach § 372 unstatthaft ist (Wertung, aus dem Verbot des § 372 abgeleitet: `unstatthaftNach372 (abhoerungUnzulaessig …)`; `ja`: `besteht`, `nein` nicht geregelt, `offen` offen: kein Umkehrschluss, die Voraussetzungen sind hinreichend, nicht notwendig).
    * @key p374/t1/satz1
    * @key p374/t1/satz2 -/
def beweisfuehrungKannEntfallen (beweispflichtigeParteiOhneKenntnis : Wertung) (abhoerungNachParagraph372Unstatthaft : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder beweispflichtigeParteiOhneKenntnis abhoerungNachParagraph372Unstatthaft)

/-- Aus welchem Grund nur eine der beiden Parteien vernommen wird. -/
inductive Grund374 where
  /-- Als Säumnisfolge nach § 380 Abs 2. -/
  | saeumnisfolge380
  /-- Weil die andere Partei sich an einem Ort befindet, an dem die Vernehmung nicht oder nicht in absehbarer Zeit durchgeführt werden kann (OGH RS0040621). -/
  | andereParteiUnerreichbar
  /-- Zur Bescheinigung des Anspruchs der gefährdeten Partei, wenn sich die Vernehmung des Gegners nicht sofort ausführen lässt (OGH RS0005320). -/
  | bescheinigungDerGefaehrdetenPartei
  /-- Aus § 374 abgeleitet (OGH RS0040583: nicht zulässig). -/
  | ausParagraph374Abgeleitet
  /-- Aus einem anderen Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist die Vernehmung nur einer Partei zulässig? Grundsätzlich erstreckt sich die Parteienvernehmung auf beide Parteien; die Vernehmung nur einer Partei ist nur als Säumnisfolge nach § 380 Abs 2 zulässig (OGH RS0040738), außerdem wenn die andere Partei unerreichbar ist (OGH RS0040621) und zur Bescheinigung der gefährdeten Partei (OGH RS0005320) (`besteht`). Aus § 374 lässt sie sich nicht ableiten (`ausgeschlossen`; OGH RS0040583), aus einem anderen Grund ist sie unzulässig (`ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 371 und 374. -/
def vernehmungNurEinerPartei (g : Grund374) : Ausgang :=
  match g with
  | .saeumnisfolge380 | .andereParteiUnerreichbar | .bescheinigungDerGefaehrdetenPartei => .besteht
  | .ausParagraph374Abgeleitet | .sonstiger => .ausgeschlossen

/-! ## Anordnung und Befragung (§ 375) -/

/-- Wird die Beweisführung durch Vernehmung der Partei durch Beschluss angeordnet? Pflicht erfüllt (`besteht`), wenn durch Beschluss, sonst verfehlt (`ausgeschlossen`).
    * @key p375/abs1/satz1 -/
def anordnungDurchBeschluss (durchBeschluss : Bool) : Ausgang :=
  if durchBeschluss then .besteht else .ausgeschlossen

/-- Ist gegen den Beschluss, mit dem die Parteienvernehmung angeordnet wird, ein abgesondertes Rechtsmittel zulässig? Nein (`ausgeschlossen`).
    * @key p375/abs1/satz2 -/
def abgesondertesRechtsmittelGegenAnordnung : Ausgang := .ausgeschlossen

/-- Geschieht die Beweisführung dadurch, dass das Gericht an die zu vernehmende Partei über die Tatsachen die geeigneten Fragen stellt? Ja (`besteht`), wenn das Gericht fragt; sonst verfehlt (`ausgeschlossen`). Das Fragerecht der Parteien regeln die sinngemäß geltenden §§ 340 bis 343.
    * @key p375/abs1/satz3 -/
def befragungDurchDasGericht (gerichtStelltGeeigneteFragen : Bool) : Ausgang :=
  if gerichtStelltGeeigneteFragen then .besteht else .ausgeschlossen

/-- Gilt der Paragraph sinngemäß für die Befragung der Partei? Ja (`besteht`) für die §§ 340 bis 343; für andere Paragraphen regelt § 375 Abs 1 nichts (`nichtGeregelt`). Satz 4 und 5 sind im RIS-Text an der Abkürzung „§§.“ geteilt; beide Teile gehören zu dieser Definition.
    * @key p375/abs1/satz4
    * @key p375/abs1/satz5 -/
def vorschriftSinngemaess (paragraph : Nat) : Ausgang :=
  if 340 ≤ paragraph && paragraph ≤ 343 then .besteht else .nichtGeregelt

/-- Ist die Beweisaufnahme durch einen ersuchten Richter zulässig? Nur wenn dem persönlichen Erscheinen der Partei unübersteigliche Hindernisse entgegenstehen oder das Erscheinen unverhältnismäßige Kosten verursachen würde: eine notwendige Bedingung (`nurWenn`), daher nie schon `besteht`. Beide Voraussetzungen sind Wertungen; ein `ja` bei einer genügt (`Wertung.oder`). Nicht übermäßige Anforderungen sind zu stellen (OGH RS0040611).
    * @key p375/abs2/satz2 -/
def ersuchterRichterZulaessig (unuebersteiglicheHindernisse unverhaeltnismaessigeKosten : Wertung) : Ausgang :=
  nurWenn (Wertung.oder unuebersteiglicheHindernisse unverhaeltnismaessigeKosten)

/-- Geschieht die Befragung vor dem erkennenden Gericht? Pflicht erfüllt (`besteht`), wenn vor dem erkennenden Gericht, sonst nur im Rahmen der Ausnahme des Satzes 2: Die Ausnahme ist `ersuchterRichterZulaessig` mit denselben Wertungen (Hindernisse, Kosten); liegt sie vor (`ersuchterRichterZulaessig` ist dort `nichtGeregelt`, eine nur notwendige Bedingung), ist die Pflicht entfallen (`nichtGeregelt`); fehlt sie, ist die Pflicht verfehlt (`ausgeschlossen`); ist sie offen, bleibt es `offen`. Die Verkettung zeigen die Sätze `ersuchter_richter_entlastet` und `ersuchter_richter_fehlt`.
    * @key p375/abs2/satz1 -/
def befragungVorErkennendemGericht (vorErkennendemGericht : Bool) (unuebersteiglicheHindernisse unverhaeltnismaessigeKosten : Wertung) : Ausgang :=
  if vorErkennendemGericht then .besteht
  else match ersuchterRichterZulaessig unuebersteiglicheHindernisse unverhaeltnismaessigeKosten with
    | .nichtGeregelt => .nichtGeregelt
    | .offen => .offen
    | _ => .ausgeschlossen

/-- Kann der ersuchte Richter das Rechtshilfeersuchen ablehnen oder dessen Zweckmäßigkeit prüfen? Nein (`ausgeschlossen`; OGH RS0040593, RS0040587), auch wenn für die Zweckmäßigkeit die Auslegung des Satzes 2 eine Rolle spielt und strittig ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 375 Abs 2. -/
def ersuchterRichterKannAblehnen (esGehtUmZweckmaessigkeitOderRichtigkeitDesErsuchens : Bool) : Ausgang :=
  if esGehtUmZweckmaessigkeitOderRichtigkeitDesErsuchens then .ausgeschlossen else .nichtGeregelt

/-- An wen ist die Ladung zur Parteienvernehmung zuzustellen? Hat die Partei einen Bevollmächtigten, ist es offen: Nach einem Rechtssatz eines Landesgerichts ist trotz ausgewiesener Bevollmächtigung an die Partei selbst zuzustellen (LG RWZ0000069), nach einem Rechtssatz eines Oberlandesgerichts ist an den Prozessbevollmächtigten zuzustellen (OLG Wien RW0001060, zu § 381); siehe Spannungen. Ohne Bevollmächtigten ist an die Partei zuzustellen (`besteht`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 375 und 381. -/
def ladungAnDiePartei (hatBevollmaechtigten : Bool) : Ausgang :=
  if hatBevollmaechtigten then .offen else .besteht

/-- Wird die Partei unter Mitteilung der Tatsache geladen, über die sie abgehört werden soll, und enthält der Beweisbeschluss sie? Der geltende Text des § 375 Abs 2 nennt es nicht; der Rechtssatz OGH RS0040605 (und RS0037240) sieht in der Außerachtlassung einen Mangel des Verfahrens: `offen` (siehe Spannungen), wenn die Tatsache nicht mitgeteilt wurde; sonst regelt keiner etwas (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 375 Abs 2. -/
def mangelOhneMitteilungDerTatsache (tatsacheMitgeteilt : Bool) : Ausgang :=
  if tatsacheMitgeteilt then .nichtGeregelt else .offen

/-! ## Reihenfolge und Hinweis (§ 376) -/

/-- Ist bei der eidlichen Abhörung die unbeeidete Vernehmung vorausgegangen? Pflicht erfüllt (`besteht`), wenn die Partei zuerst ohne Beeidigung befragt wurde; sonst verfehlt (`ausgeschlossen`); ohne eidliche Abhörung regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p376/abs1 -/
def unbeeideteVernehmungVorEid (eidlicheAbhoerung unbeeideteVernehmungVorausgegangen : Bool) : Ausgang :=
  if !eidlicheAbhoerung then .nichtGeregelt else if unbeeideteVernehmungVorausgegangen then .besteht else .ausgeschlossen

/-- Sind bei der unbeeideten Vernehmung beide Parteien über die zu beweisenden Tatsachen befragt? In der Regel ja (`besteht`), wenn beide erschienen sind; eine Abweichung ist eine Ausnahme, die gerechtfertigt sein muss (Wertung `abweichungGerechtfertigt`: `ja` besteht, `nein` ausgeschlossen, `offen` offen: `befugnis`); ist nur eine erschienen, regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p376/abs2/satz1 -/
def beideParteienBefragt (beideErschienen beideBefragt : Bool) (abweichungGerechtfertigt : Wertung) : Ausgang :=
  if !beideErschienen then .nichtGeregelt else if beideBefragt then .besteht else befugnis abweichungGerechtfertigt

/-- Hat das Gericht die Parteien vor der unbeeideten Vernehmung aufmerksam gemacht, dass sie unter Umständen verhalten werden können, einen Eid abzulegen? Pflicht erfüllt (`besteht`), wenn es den Hinweis gegeben hat, sonst verfehlt (`ausgeschlossen`).
    * @key p376/abs2/satz2 -/
def eidHinweisErteilt (hinweisGegeben : Bool) : Ausgang :=
  if hinweisGegeben then .besteht else .ausgeschlossen

/-- Ersetzt die informative Befragung der Partei die Parteienvernehmung? Nein (`ausgeschlossen`; OLG Wien RW0000227); das Vorbringen auf die Befragung hin gilt als Parteivorbringen. Sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 376. -/
def informativeBefragungErsetztVernehmung (esIstEineInformativeBefragung : Bool) : Ausgang :=
  if esIstEineInformativeBefragung then .ausgeschlossen else .nichtGeregelt

/-- Ist aus dem Auslandsaufenthalt der Partei ein Verzicht auf ihre Vernehmung abzuleiten? Nein (`ausgeschlossen`; OGH RS0040351), wenn nur ein längerer Studienaufenthalt im Ausland vorliegt; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 376. -/
def verzichtAusAuslandsaufenthalt (nurLaengererAuslandsaufenthalt : Bool) : Ausgang :=
  if nurLaengererAuslandsaufenthalt then .ausgeschlossen else .nichtGeregelt

/-- Wirkt der Verzicht auf die Vernehmung im Verfahren vor dem Erstgericht auch im Berufungsverfahren? Wiederholt das Berufungsgericht die Beweise, um abweichende Feststellungen zu treffen, nicht ohne weiteres (OGH RS0040628): `offen`; sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 376. -/
def verzichtWirktImBerufungsverfahren (berufungsgerichtWiederholtBeweiseFuerAbweichendeFeststellungen : Bool) : Ausgang :=
  if berufungsgerichtWiederholtBeweiseFuerAbweichendeFeststellungen then .offen else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- § 371: Anordnung auf Antrag oder von Amts wegen bei streitigen erheblichen Tatsachen; die Rechtsprechung zu Subsidiarität, Mangel und Nichtigkeit. -/
theorem anordnung_371_beispiele :
    parteienvernehmungAnordenbar .antrag true .ja = .besteht ∧
    parteienvernehmungAnordenbar .amtswegen true .ja = .besteht ∧
    parteienvernehmungAnordenbar .amtswegen true .nein = .nichtGeregelt ∧
    parteienvernehmungAnordenbar .antrag true .offen = .offen ∧
    parteienvernehmungAnordenbar .antrag false .ja = .nichtGeregelt ∧
    parteienvernehmungAnordenbar .andere true .ja = .nichtGeregelt ∧
    subsidiaeritaetGilt false false = .besteht ∧
    subsidiaeritaetGilt true false = .ausgeschlossen ∧
    subsidiaeritaetGilt false true = .ausgeschlossen ∧
    unterlassungAlsVerfahrensmangel .nein = .ausgeschlossen ∧
    unterlassungAlsVerfahrensmangel .ja = .nichtGeregelt ∧
    unterlassungAlsVerfahrensmangel .offen = .offen ∧
    nichtigkeitDurchNichteinvernahme true = .ausgeschlossen ∧
    nichtigkeitDurchNichteinvernahme false = .nichtGeregelt ∧
    parteiaussageAlsGestaendnisOderBehauptung true = .ausgeschlossen ∧
    aussageFuerFachfrageGeeignet true = .ausgeschlossen ∧
    berufungsverfahrenMangelhaft true false = .ausgeschlossen ∧
    berufungsverfahrenMangelhaft false true = .ausgeschlossen ∧
    berufungsverfahrenMangelhaft false false = .nichtGeregelt := by decide

/-- **Satz:** Die Unterlassung der Parteienvernehmung ist nie schon `besteht` als Mangel: die Eignung zur Beweisführung ist nur notwendige Bedingung. -/
theorem unterlassung_nie_besteht (w : Wertung) : unterlassungAlsVerfahrensmangel w ≠ .besteht := by
  cases w <;> decide

/-- § 372 und § 373: Der Ausschluss richtet sich nach § 320; die Vernehmung bei Vertretung, im Insolvenzverfahren, bei Gesellschaften und mehreren Personen. -/
theorem beteiligte_373_beispiele :
    vernehmungBeiVertretung .vertreter .ja .nein = .besteht ∧
    vernehmungBeiVertretung .schutzberechtigte .ja .nein = .ausgeschlossen ∧
    vernehmungBeiVertretung .beide .ja .ja = .besteht ∧
    vernehmungBeiVertretung .beide .ja .nein = .ausgeschlossen ∧
    vernehmungBeiVertretung .beide .ja .offen = .offen ∧
    vernehmungBeiVertretung .beide .nein .offen = .ausgeschlossen ∧
    vernehmungBeiVertretung .vertreter .offen .ja = .offen ∧
    statthaftNach372 .besteht = .nein ∧
    statthaftNach372 .nichtGeregelt = .ja ∧
    statthaftNach372 .offen = .offen ∧
    unstatthaftNach372 .besteht = .ja ∧
    unstatthaftNach372 .nichtGeregelt = .nein ∧
    vernehmungImInsolvenzverfahren true true = .besteht ∧
    vernehmungImInsolvenzverfahren true false = .nichtGeregelt ∧
    vernehmungImInsolvenzverfahren false true = .nichtGeregelt ∧
    alsParteiZuBehandeln .offeneGesellschaft .gesellschafter false false = .besteht ∧
    alsParteiZuBehandeln .kommanditgesellschaft .persoenlichHaftenderGesellschafter false false = .besteht ∧
    alsParteiZuBehandeln .kommanditgesellschaft .persoenlichHaftenderGesellschafter true false = .ausgeschlossen ∧
    alsParteiZuBehandeln .kommanditgesellschaft .persoenlichHaftenderGesellschafter true true = .besteht ∧
    alsParteiZuBehandeln .andereNichtNatuerlichePerson .gesetzlicherVertreter false false = .besteht ∧
    alsParteiZuBehandeln .natuerlichePerson .gesetzlicherVertreter false false = .nichtGeregelt ∧
    alsParteiZuBehandeln .offeneGesellschaft .gesetzlicherVertreter false false = .nichtGeregelt ∧
    auswahlDerAbzuhoerendenBestimmt true true = .besteht ∧
    auswahlDerAbzuhoerendenBestimmt true false = .ausgeschlossen ∧
    auswahlDerAbzuhoerendenBestimmt false false = .nichtGeregelt ∧
    mangelBeiNichtVernehmungAllerStreitgenossen true = .ausgeschlossen ∧
    mangelBeiNichtVernehmungAllerStreitgenossen false = .nichtGeregelt := by decide

/-- **Satz:** Gilt das Verbot des § 372 für den Vertreter (die Abhörung ist nicht statthaft), ist die Verfügung seiner Vernehmung und der Vernehmung beider ausgeschlossen, welche Lage auch für die schutzberechtigte Person besteht (§ 373 Abs 1 mit § 372). -/
theorem verbot_nach_372_schliesst_verfuegung_aus (l : Zeugenlage) (s : Wertung) :
    abhoerungUnzulaessig l = .besteht →
      vernehmungBeiVertretung .vertreter (statthaftNach372 (abhoerungUnzulaessig l)) s = .ausgeschlossen ∧
      vernehmungBeiVertretung .beide (statthaftNach372 (abhoerungUnzulaessig l)) s = .ausgeschlossen := by
  intro h
  rw [h]
  cases s <;> exact ⟨rfl, rfl⟩

/-- **Satz:** Gilt das Verbot des § 372, kann die Beweisführung ganz entfallen (§ 374 Satz 2 mit § 372), gleich wie es um die Kenntnis der beweispflichtigen Partei steht. -/
theorem verbot_nach_372_laesst_beweisfuehrung_entfallen (l : Zeugenlage) (w : Wertung) :
    abhoerungUnzulaessig l = .besteht →
      beweisfuehrungKannEntfallen w (unstatthaftNach372 (abhoerungUnzulaessig l)) = .besteht := by
  intro h
  rw [h]
  cases w <;> rfl

/-- **Satz** (Definition ausgesprochen, Beweis `rfl`): Der Ausschluss der Abhörung ist der Zeugnisverbote-Ausschluss des § 320: `abhoerungUnzulaessig` stimmt mit `zeugnisunzulaessig` überein. -/
theorem abhoerung_wie_zeugnisverbot (l : Zeugenlage) : abhoerungUnzulaessig l = zeugnisunzulaessig l := rfl

/-- **Satz:** Die Insolvenzvernehmung setzt beides voraus: Ohne eröffnetes Verfahren oder ohne Masseanspruch regelt Abs 2 nichts (kein Umkehrschluss auf „unzulässig“). -/
theorem insolvenz_nie_ausgeschlossen (a b : Bool) : vernehmungImInsolvenzverfahren a b ≠ .ausgeschlossen := by
  cases a <;> cases b <;> decide

/-- § 374 und die Vernehmung nur einer Partei. -/
theorem entfall_374_beispiele :
    beweisfuehrungKannEntfallen .ja .nein = .besteht ∧
    beweisfuehrungKannEntfallen .nein .ja = .besteht ∧
    beweisfuehrungKannEntfallen .nein .nein = .nichtGeregelt ∧
    beweisfuehrungKannEntfallen .offen .nein = .offen ∧
    beweisfuehrungKannEntfallen .offen .ja = .besteht ∧
    beweisfuehrungKannEntfallen .nein .offen = .offen ∧
    vernehmungNurEinerPartei .saeumnisfolge380 = .besteht ∧
    vernehmungNurEinerPartei .andereParteiUnerreichbar = .besteht ∧
    vernehmungNurEinerPartei .bescheinigungDerGefaehrdetenPartei = .besteht ∧
    vernehmungNurEinerPartei .ausParagraph374Abgeleitet = .ausgeschlossen ∧
    vernehmungNurEinerPartei .sonstiger = .ausgeschlossen := by decide

/-- § 375: Beschluss, Rechtsmittelausschluss, Fragen, Verweis auf §§ 340 bis 343 (beidseitig), ersuchter Richter. -/
theorem befragung_375_beispiele :
    anordnungDurchBeschluss true = .besteht ∧
    anordnungDurchBeschluss false = .ausgeschlossen ∧
    abgesondertesRechtsmittelGegenAnordnung = .ausgeschlossen ∧
    befragungDurchDasGericht true = .besteht ∧
    befragungDurchDasGericht false = .ausgeschlossen ∧
    vorschriftSinngemaess 339 = .nichtGeregelt ∧
    vorschriftSinngemaess 340 = .besteht ∧
    vorschriftSinngemaess 343 = .besteht ∧
    vorschriftSinngemaess 344 = .nichtGeregelt ∧
    befragungVorErkennendemGericht true .nein .nein = .besteht ∧
    befragungVorErkennendemGericht false .nein .nein = .ausgeschlossen ∧
    befragungVorErkennendemGericht false .ja .nein = .nichtGeregelt ∧
    befragungVorErkennendemGericht false .nein .ja = .nichtGeregelt ∧
    befragungVorErkennendemGericht false .offen .nein = .offen ∧
    befragungVorErkennendemGericht false .offen .ja = .nichtGeregelt ∧
    ersuchterRichterZulaessig .nein .nein = .ausgeschlossen ∧
    ersuchterRichterZulaessig .ja .nein = .nichtGeregelt ∧
    ersuchterRichterZulaessig .nein .ja = .nichtGeregelt ∧
    ersuchterRichterZulaessig .offen .nein = .offen ∧
    ersuchterRichterZulaessig .offen .ja = .nichtGeregelt ∧
    ersuchterRichterKannAblehnen true = .ausgeschlossen ∧
    ersuchterRichterKannAblehnen false = .nichtGeregelt ∧
    ladungAnDiePartei true = .offen ∧
    ladungAnDiePartei false = .besteht ∧
    mangelOhneMitteilungDerTatsache false = .offen ∧
    mangelOhneMitteilungDerTatsache true = .nichtGeregelt := by decide

/-- **Satz:** Liegt die Ausnahme des Satzes 2 vor (Hindernisse oder Kosten genügen, `ersuchterRichterZulaessig` ist `nichtGeregelt`), ist die Befragung nicht vor dem erkennenden Gericht keine Pflichtverletzung (§ 375 Abs 2 Satz 1 mit Satz 2). -/
theorem ersuchter_richter_entlastet (h k : Wertung) :
    ersuchterRichterZulaessig h k = .nichtGeregelt → befragungVorErkennendemGericht false h k = .nichtGeregelt := by
  intro e
  unfold befragungVorErkennendemGericht
  simp [e]

/-- **Satz:** Fehlt die Ausnahme des Satzes 2 (weder Hindernisse noch Kosten), ist die Befragung nicht vor dem erkennenden Gericht eine verfehlte Pflicht. -/
theorem ersuchter_richter_fehlt (h k : Wertung) :
    ersuchterRichterZulaessig h k = .ausgeschlossen → befragungVorErkennendemGericht false h k = .ausgeschlossen := by
  intro e
  unfold befragungVorErkennendemGericht
  simp [e]

/-- **Satz:** Der ersuchte Richter ist nie schon `besteht` zulässig: Hindernisse oder Kosten sind nur notwendige Bedingungen. -/
theorem ersuchter_richter_nie_besteht (a b : Wertung) : ersuchterRichterZulaessig a b ≠ .besteht := by
  cases a <;> cases b <;> decide

/-- § 376: Reihenfolge, Befragung beider Parteien, Hinweis auf den Eid, die Rechtsprechung. -/
theorem reihenfolge_376_beispiele :
    unbeeideteVernehmungVorEid true true = .besteht ∧
    unbeeideteVernehmungVorEid true false = .ausgeschlossen ∧
    unbeeideteVernehmungVorEid false false = .nichtGeregelt ∧
    beideParteienBefragt true true .nein = .besteht ∧
    beideParteienBefragt true false .ja = .besteht ∧
    beideParteienBefragt true false .nein = .ausgeschlossen ∧
    beideParteienBefragt true false .offen = .offen ∧
    beideParteienBefragt false false .nein = .nichtGeregelt ∧
    eidHinweisErteilt true = .besteht ∧
    eidHinweisErteilt false = .ausgeschlossen ∧
    informativeBefragungErsetztVernehmung true = .ausgeschlossen ∧
    informativeBefragungErsetztVernehmung false = .nichtGeregelt ∧
    verzichtAusAuslandsaufenthalt true = .ausgeschlossen ∧
    verzichtWirktImBerufungsverfahren true = .offen ∧
    verzichtWirktImBerufungsverfahren false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Parteivernehmung371
