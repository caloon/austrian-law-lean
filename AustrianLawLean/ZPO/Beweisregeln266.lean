import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Beweisbedürftigkeit, freie Beweiswürdigung und Glaubhaftmachung (§§ 266 bis 275 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 266 (`NOR12020401`), § 267 (`NOR12020402`), § 269 (`NOR12020404`), § 270 (`NOR12020405`), § 271 (`NOR12020406`), § 272 (`NOR12020407`), § 273 (`NOR40030242`), § 274 (`NOR12020409`), § 275 (`NOR12039803`).

Zitate:
* **§ 266 ZPO:**
  * § 266 Abs 1 Satz 1: „Die von einer Partei behaupteten Thatsachen bedürfen insoweit keines Beweises, als sie vom Gegner in einem vorbereitenden Schriftsatze, im Laufe des Rechtsstreites bei einer mündlichen Verhandlung oder im Protokolle eines beauftragten oder ersuchten Richters ausdrücklich zugestanden werden.“
  * § 266 Abs 1 Satz 2: „Zur Wirksamkeit eines gerichtlichen Thatsachengeständnisses ist dessen Annahme seitens des Gegners nicht erforderlich.“
  * § 266 Abs 2: „Inwieferne ein solches Geständnis durch demselben von der Partei beigefügte Zusätze und Einschränkungen aufgehoben oder in seiner Wirksamkeit beeinträchtigt wird, und welchen Einfluss ein Widerruf auf die Wirksamkeit des Geständnisses hat, ist vom Gerichte nach seinem durch sorgfältige Erwägung aller Umstände geleiteten Ermessen zu beurtheilen.“
  * § 266 Abs 3: „In gleicher Weise hat das Gericht zu beurtheilen, inwieferne zufolge eines außergerichtlichen Geständnisses die Nothwendigkeit des Beweises entfalle.“
* **§ 267 ZPO:**
  * § 267 Abs 1: „Ob thatsächliche Behauptungen einer Partei mangels eines ausdrücklichen Geständnisses des Gegners als zugestanden anzusehen seien, hat das Gericht unter sorgfältiger Berücksichtigung des gesammten Inhaltes des gegnerischen Vorbringens zu beurtheilen.“
  * § 267 Abs 2: „In gleicher Weise hat das Gericht insbesondere auch zu beurtheilen, ob die Erklärung mit Nichtwissen oder Nichterinnern als eine die Annahme eines Zugeständnisses ausschließende oder aber ein Zugeständnis in sich schließende Erklärung anzusehen sei.“
* **§ 269 ZPO:**
  * § 269: „Thatsachen, welche bei dem Gerichte offenkundig sind, bedürfen keines Beweises.“
* **§ 270 ZPO:**
  * § 270 Satz 1: „Thatsachen, für deren Vorhandensein das Gesetz eine Vermuthung aufstellt, bedürfen keines Beweises.“
  * § 270 Satz 2: „Der Beweis des Gegentheiles ist zulässig, sofern das Gesetz denselben nicht ausschließt.“
  * § 270 Satz 3: „Dieser Gegenbeweis kann auch durch Vernehmung der Parteien gemäß §§.“
  * § 270 Satz 4: „371 ff. geführt werden.“
* **§ 271 ZPO:**
  * § 271 Abs 1: „Das in einem anderen Staatsgebiete geltende Recht, Gewohnheitsrechte, Privilegien und Statuten bedürfen des Beweises nur insofern, als sie dem Gerichte unbekannt sind.“
  * § 271 Abs 2: „Bei Ermittlung dieser Rechtsnormen ist das Gericht auf die von den Parteien angebotenen Beweise nicht beschränkt; es kann alle zu diesem Zwecke ihm nöthig scheinenden Erhebungen von amtswegen einleiten und insbesondere, soweit erforderlich, das Einschreiten des Justizministers in Anspruch nehmen.“
* **§ 272 ZPO:**
  * § 272 Abs 1: „Das Gericht hat, soferne in diesem Gesetze nicht etwas anderes bestimmt ist, unter sorgfältiger Berücksichtigung der Ergebnisse der gesammten Verhandlung und Beweisführung nach freier Überzeugung zu beurtheilen, ob eine thatsächliche Angabe für wahr zu halten sei oder nicht.“
  * § 272 Abs 2: „Es hat insbesondere in gleicher Weise zu entscheiden, welchen Einfluss es auf die Beurtheilung des Falles hat, wenn eine Partei die Beantwortung von Fragen verweigert, welche durch den Vorsitzenden oder mit dessen oder des Senates Zustimmung an sie gestellt werden.“
  * § 272 Abs 3: „Die Umstände und Erwägungen, welche für die Überzeugung des Gerichtes maßgebend waren, sind in der Begründung der Entscheidung anzugeben.“
* **§ 273 ZPO:**
  * § 273 Abs 1 Satz 1: „Wenn feststeht, dass einer Partei der Ersatz eines Schadens oder des Interesses gebürt oder dass sie sonst eine Forderung zu stellen hat, der Beweis über den streitigen Betrag des zu ersetzenden Schadens oder Interesses oder der Forderung aber gar nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen ist, so kann das Gericht auf Antrag oder von amtswegen selbst mit Übergehung eines von der Partei angebotenen Beweises diesen Betrag nach freier Überzeugung festsetzen.“
  * § 273 Abs 1 Satz 2: „Der Festsetzung des Betrages kann auch die eidliche Vernehmung einer der Parteien über die für die Bestimmung des Betrages maßgebenden Umstände vorausgehen.“
  * § 273 Abs 2 Satz 1: „Sind von mehreren in derselben Klage geltend gemachten Ansprüchen einzelne, im Verhältnis zum Gesamtbetrag unbedeutende streitig und ist die vollständige Aufklärung aller für sie maßgebenden Umstände mit Schwierigkeiten verbunden, die zur Bedeutung der streitigen Ansprüche in keinem Verhältnisse stehen, so kann das Gericht darüber in der gleichen Weise (Absatz 1) nach freier Überzeugung entscheiden.“
  * § 273 Abs 2 Satz 2: „Gleiches gilt auch für einzelne Ansprüche, wenn der begehrte Betrag jeweils 1 000 Euro nicht übersteigt.“
* **§ 274 ZPO:**
  * § 274 Abs 1 Satz 1: „Wer eine thatsächliche Behauptung glaubhaft zu machen hat (Bescheinigung), kann sich hiezu aller Beweismittel mit Ausnahme der eidlichen Vernehmung der Parteien bedienen.“
  * § 274 Abs 1 Satz 2: „Eine Beweisaufnahme, die sich nicht sofort ausführen lässt, eignet sich nicht zum Zwecke der Glaubhaftmachung.“
  * § 274 Abs 2: „Eine behufs Glaubhaftmachung eines Umstandes erfolgende Beweisaufnahme ist an die besonderen, für das Beweisverfahren bestehenden Vorschriften nicht gebunden.“
* **§ 275 ZPO:**
  * § 275 Abs 1: „Von den Parteien angebotene, jedoch dem Gerichte unerheblich scheinende Beweise sind ausdrücklich zurückzuweisen.“
  * § 275 Abs 2: „Die Aufnahme angebotener Beweise kann vom Gericht auf Antrag oder von Amts wegen verweigert werden, wenn bei sorgfältiger Berücksichtigung aller Umstände kein vernünftiger Zweifel darüber besteht, daß durch das Beweisanbot der Prozeß verschleppt werden soll, und die Aufnahme der Beweise die Erledigung des Prozesses erheblich verzögern würde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Verhalten des Beklagten, das ein Zugeständnis begründen kann (Bestreiten in der Klagebeantwortung), steht in `Klagebeantwortung239`; die Beweisaufnahme selbst folgt in `Beweisaufnahme276`.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 266 (252 Treffer), § 267 (26), § 269 (58), § 270 (5), § 271 (31), § 272 (152), § 273 (112), § 274 (44), § 275 (15). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die Abfragen „ZPO §266“ und „ZPO §272“ liefern auch Rechtssätze, die die Paragraphen nur nebenbei nennen (Beweislast, Anscheinsbeweis). Rechtssätze im Wortlaut:
* § 266, OGH **RS0039949** (`ECLI:AT:OGH0002:1989:RS0039949`, 10ObS239/89; 5Ob631/89; 1Ob587/93; 6Ob510/96; 7Ob269/00k; 10ObS319/01m; 10Ob43/04b; 2Ob53/06t; 17Ob1/11p; 17Ob19/11k; 2Ob89/11v; 2Ob252/12s; 6Ob52/14m; 7Ob226/14g; 8ObA80/15w; 10ObS116/14b; 2Ob159/16w; 6Ob246/15t; 1Ob80/17x; 1Ob121/17a; 9ObA39/18b; 4Ob80/18w; 5Ob129/21p; 1Ob149/22a; 10ObS49/24i; 4Ob191/23a; 10ObS131/24y; 10ObS101/24m; 7Ob98/25z; 10ObS84/26i; 7Ob2/26h; 2026-09-15): »Das gerichtliche Geständnis bindet das Gericht an die zugestandenen Tatsachen und schafft bezüglich dieser Tatsachen ein Beweisthemenverbot. Nimmt das Gericht entgegen diesem Beweisthemenverbot Beweise auf und kommt es dabei zu dem vom Geständnis abweichenden Tatsachenfeststellungen, dann liegt zwar eine Verletzung einer Verfahrensvorschrift vor, die aber nicht erheblich ist. Schließlich kann ein Geständnis ausdrücklich oder schlüssig in erster Instanz bis zum Schluss der mündlichen Streitverhandlung widerrufen werden.« Einordnung: Das gerichtliche Geständnis bindet das Gericht und schafft ein Beweisthemenverbot; es kann bis zum Schluss der mündlichen Streitverhandlung erster Instanz widerrufen werden; modelliert in `beweisthemaVerboten` und `widerrufMoeglich`.
* § 267, OGH **RS0040110** (`ECLI:AT:OGH0002:1971:RS0040110`, 1Ob26/71; 7Ob236/75; 7Ob51/76; 2Ob144/78; 4Ob505/82; 4Ob513/88; 1Ob587/93; 9Ob174/97x; 10ObS319/01m; 3Ob30/02m; 7Ob72/03v; 9ObA5/05h; 2Ob53/06t; 7Ob121/10k; 17Ob1/11p; 5Ob49/12k; 9ObA48/12t; 3Ob42/14v; 8ObA80/15w; 1Ob201/15p; 1Ob80/17x; 1Ob121/17a; 4Ob80/18w; 6Ob129/18s; 6Ob209/18f; 2Ob47/19d; 9Ob57/20b; 16Ok6/22a; 10ObS49/24i; 1Ob162/24s; 10ObS4/25y; 10ObS131/24y; 10ObS101/24m; 6Ob106/25v; 7Ob2/26h; 2026-08-18): »Zugestandene Tatsachen sind - so weit es sich nicht um einen der Ausnahmsfälle handelt, in denen kein bindendes Tatsachengeständnis möglich ist - ohne weiteres der Entscheidung zugrunde zu legen.« Einordnung: Zugestandene Tatsachen sind der Entscheidung ohne weiteres zugrunde zu legen, soweit kein Ausnahmefall vorliegt; stützt `beweisthemaVerboten`.
* § 267, OGH **RS0111277** (`ECLI:AT:OGH0002:1998:RS0111277`, 9ObA248/98f; 9ObA356/98p; 9ObA118/01w; 2Ob179/02s; 5Ob179/07w; 4Ob151/07w; 1Ob50/08x; 6Ob138/09a; 3Ob57/10v; 17Ob1/11p; 4Ob18/13w; 6Ob52/14m; 3Ob47/16g; 3Ob79/17i; 4Ob245/17h; 2Ob26/19s; 10ObS12/23x; 10obs123/23w; 4Ob157/24b; 10ObS131/24y; 4Ob98/24a; 6Ob106/25v; 6Ob237/24g; 10ObS84/26i; 7Ob83/26w; 2026-09-17): »Rechtliche Qualifikationen können nicht Gegenstand eines prozessualen Geständnisses sein. Verwenden aber die Parteien in ihrem Geständnis einfache und eindeutige Rechtsbegriffe des täglichen Lebens, gelten die dem Rechtsbegriff zugrundeliegenden Tatsachen als zugestanden.« Einordnung: Rechtliche Qualifikationen können nicht Gegenstand eines prozessualen Geständnisses sein, einfache und eindeutige Rechtsbegriffe des täglichen Lebens aber zugestehen die zugrunde liegenden Tatsachen; modelliert in `gestaendnisfaehig`.
* § 267, OGH **RS0039941** (`ECLI:AT:OGH0002:1957:RS0039941`, 2Ob230/57; 6Ob166/58; 6Ob341/61; 1Ob85/66; 2Ob331/66; 1Ob203/67; 1Ob191/67; 2Ob362/68; 7Ob51/76; 7Ob586/77; 7Ob26/81; 7Ob799/81; 5Ob663/82; 3Ob507/85; 9ObA292/90; 1Ob711/89; 1Ob14/93; 9ObA270/97i; 4Ob149/98k; 1Ob183/98p; 2Ob82/99v; 7Ob275/02w; 8Ob100/03v; 1Ob144/06t; 2Ob198/07t; 4Ob79/08h; 2Ob116/08k; 4Ob28/09k; 17Ob1/11p; 4Ob101/11y; 17Ob19/11k; 7Ob63/12h; 2Ob20/13z; 5Ob152/15m; 3Ob172/16i; 3Ob79/17i; 1Ob73/18v; 2Ob47/19d; 5Ob129/21p; 6Ob106/22i; 10ObS10/23b; 10Ob2/23a; 2Ob241/22p; 9ObA52/23x; 6Ob177/23g; 9Ob67/24d; 9Ob92/24f; 8Ob118/24x; 10Ob26/24g; 8Ob75/25z; 4Ob168/25x; 7Ob28/26g; 6Ob44/26b; 6Ob45/26z; 2026-10-20): »Für die Beweisbedürftigkeit einer Tatsache gemäß § 267 ZPO ist der Mangel eines Zugeständnisses und nicht das ausdrückliche Bestreiten entscheidend (übereinstimmend mit Ev 10.05.1947, 1 Ob 289/47 = JBl 1948,163).« Einordnung: Für die Beweisbedürftigkeit nach § 267 entscheidet der Mangel eines Zugeständnisses, nicht das ausdrückliche Bestreiten; modelliert in `beweisbeduerftig` (und `bestreiten_unerheblich`).
* § 267, OGH **RS0039955** (`ECLI:AT:OGH0002:1975:RS0039955`, 7Ob50/75; 7Ob51/76; 7Ob551/79; 7Ob26/81; 2Ob242/81; 1Ob680/82; 1Ob14/93; 3Ob143/98w; 1Ob183/98p; 1Ob144/06t; 4Ob79/08h; 2Ob116/08k; 4Ob28/09k; 17Ob1/11p; 17Ob19/11k; 2Ob20/13z; 5Ob152/15m; 2Ob8/16i; 3Ob79/17i; 6Ob129/18s; 6Ob209/18f; 5Ob129/21p; 10ObS10/23b; 6Ob44/26b; 6Ob45/26z; 2026-10-20): »Tatsachen, die nicht zugestanden, aber auch nicht ausdrücklich bestritten worden sind, bedürfen eines Beweises.« Einordnung: Tatsachen, die weder zugestanden noch ausdrücklich bestritten wurden, bedürfen des Beweises; modelliert in `beweisbeduerftig`.
* § 267, OGH **RS0039927** (`ECLI:AT:OGH0002:1982:RS0039927`, 7Ob799/81; 4Ob143/89; 1Ob711/89; 8Ob509/92; 1Ob14/93; 6Ob1512/94; 5Ob546/95; 7Ob1653/95; 6Ob2075/96g; 4Ob2088/96d; 4Ob2278/96w; 9ObA270/97i; 9Ob306/97h; 1Ob183/98p; 3Ob311/98; 2Ob46/99z; 2Ob82/99v; 9ObA62/99d; 6Ob141/99z; 9ObA336/99y; 4Ob96/00x; 4Ob275/00w; 5Ob295/00v; 2Ob29/01f; 8Ob312/00s; 9ObA85/01t; 9ObA55/02g; 4Ob101/02k; 7Ob209/02i; 7Ob275/02w; 9ObA235/02b; 9ObA7/03z; 7Ob38/03v; 6Ob65/03g; 8Ob100/03v; 1Ob264/03k; 6Ob242/04p; 10ObS151/04k; 10ObS39/05s; 3Ob13/05s; 3Ob252/06i; 3Ob66/07p; 4Ob9/07p; 9Ob27/07x; 2Ob214/07w; 2Ob198/07t; 4Ob79/08h; 4Ob101/09w; 3Ob135/09p; 9Ob26/09b; 4Ob221/09t; 4Ob102/10v; 7Ob121/10k; 3Ob197/10g; 9ObA22/10s; 17Ob21/10b; 17Ob1/11p; 4Ob101/11y; 17Ob19/11k; 7Ob63/12h; 3Ob42/13t; 2Ob20/13z; 9Ob19/13d; 4Ob147/13s; 9ObA102/13k; 3Ob42/14v; 1Ob88/14v; 4Ob39/15m; 7Ob226/14g; 8ObA80/15w; 5Ob12/16z; 9ObA143/15t; 6Ob85/16t; 3Ob172/16i; 3Ob153/16w; 2Ob8/16i; 3Ob190/16m; 3Ob217/16g; 6Ob105/17k; 2Ob176/17x; 3Ob79/17i; 3Ob195/17y; 3Ob191/17k; 3Ob31/18g; 9ObA68/18t; 1Ob73/18v; 6Ob129/18s; 8Ob158/18w; 6Ob209/18f; 4Ob44/19b; 3Ob50/19b; 1Ob100/19s; 2Ob47/19d; 3Ob95/20x; 4Ob94/21h; 8Ob28/21g; 5Ob129/21p; 4Ob69/22h; 10ObS10/23b; 10Ob2/23a; 8Ob30/23d; 1Ob93/23t; 2Ob187/23y; 2Ob130/23s; 9ObA52/23x; 7Ob101/24i; 8Ob118/24x; 10Ob26/24g; 9Ob113/24v; 8Ob75/25z; 9Ob62/25w; 7Ob98/25z; 1Ob84/25x; 7Ob28/26g; 6Ob44/26b; 6Ob45/26z; 2026-10-20): »Bloßes unsubstantiiertes Bestreiten ist ausnahmsweise als Geständnis anzusehen, wenn die vom Gegner aufgestellte Behauptung offenbar leicht widerlegbar sein musste, dazu aber nie konkret Stellung genommen wird.« Einordnung: Bloßes unsubstantiiertes Bestreiten ist ausnahmsweise als Geständnis anzusehen, wenn die Behauptung offenbar leicht widerlegbar sein musste und dazu nie konkret Stellung genommen wird; modelliert in `unsubstantiiertesBestreiten`.
* § 267, OGH **RS0040146** (`ECLI:AT:OGH0002:1985:RS0040146`, 3Ob507/85; 8Ob509/92; 1Ob14/93; 9ObA196/98h; 1Ob183/98p; 6Ob141/99z; 7Ob209/02i; 10ObS314/02b; 8Ob17/04i; 2Ob306/04w; 4Ob151/07w; 7Ob121/10k; 7Ob226/14g; 1Ob153/19k; 9ObA143/19y; 5Ob89/22g; 10ObS10/23b; 7Ob101/24i; 3Ob59/25k; 7Ob134/25v; 7Ob98/25z; 1Ob84/25x; 3Ob68/26k; 2026-07-20): »Der erkennende Senat tritt der Auffassung bei, dass zwar § 267 Abs 1 ZPO und § 272 ZPO ein inhaltlich weitgehend gleiches richterliches "Ermessen" zu Grunde legen, dass aber die Würdigung, ob ein Geständnis vorliegt oder nicht, ob Beifügungen oder Einschränkungen es seiner Wirksamkeit berauben und dergleichen mehr, der Beweisaufnahme stets vorausgeht und nur die Prüfung zum Gegenstand hat, ob die "unvollkommen" zugestandenen Tatsachen überhaupt bewiesen werden müssen. Die Überprüfung dieses Ermessens ist also im Rahmen einer Verfahrensrüge möglich. Wenn zwei Instanzen diese Verfahrensfrage übereinstimmend gelöst haben, kann aber ein behaupteter Verfahrensverstoß in dritter Instanz nicht mehr geltend gemacht werden.« Einordnung: Die Würdigung, ob ein Geständnis vorliegt und ob Beifügungen oder Einschränkungen es seiner Wirksamkeit berauben, geht der Beweisaufnahme voraus und betrifft nur die Frage, ob die unvollkommen zugestandenen Tatsachen bewiesen werden müssen; stützt `gestaendnisBleibtWirksam` und `alsZugestandenAnzusehen`.
* § 269, OGH **RS0040230** (`ECLI:AT:OGH0002:1951:RS0040230`, 3Ob124/51; 6Ob571/78; 4Ob307/80; 6Ob516/81; 8Ob50/84; 10ObS239/98i; 10ObS277/03p; 6Ob147/05v; 6Ob38/17g; 6Ob129/18s; 10ObS6/20k; 1Ob141/20x; 10Ob39/21i; 1Ob155/26i; 2026-11-04): »Bei Gericht offenkundig sind nur solche Tatsachen, die allen auf die Verhältnisse ihrer Umgebung aufmerksamen Personen bekannt sind oder die aus der täglichen Erfahrung abgeleitet werden können, also Naturereignisse, historische Begebenheiten und dergleichen, hingegen nicht Tatsachen, die nur zufällig einem einzelnen Richter, wenn auch anläßlich einer Amtshandlung, zur Kenntnis gekommen sind.« Einordnung: Bei Gericht offenkundig sind nur Tatsachen, die allen aufmerksamen Personen der Umgebung bekannt sind oder aus der täglichen Erfahrung abgeleitet werden können, nicht Tatsachen, die nur zufällig einem einzelnen Richter bekannt wurden; modelliert in `offenkundigBeimGericht`.
* § 269, OGH **RS0111112** (`ECLI:AT:OGH0002:1998:RS0111112`, 3Ob224/97f; 6Ob156/00k; 3Ob135/02b; 5Ob78/05i; 3Ob156/06x; 2Ob105/07s; 3Ob115/08w; 5Ob224/09s; 8Ob11/10s; 8Ob48/17t; 3Ob205/17v; 6Ob80/18k; 10Ob42/24k; 5Ob48/25g; 2026-03-12): »Der Umstand, dass ein Register (Firmenbuch, Grundbuch) öffentlich ist, bedeutet nicht, dass die dem Register zu entnehmenden Tatsachen allgemein bekannt oder auch nur gerichtskundig sind. Die Gerichtskundigkeit erfordert, dass der Richter die Tatsache kennt, ohne erst in bestimmte Unterlagen Einsicht nehmen zu müssen; andernfalls kann er nämlich nicht als "kundig" angesehen werden. Es reicht auch nicht aus, wenn Tatsachen ohne weiteres aus den Akten desselben Gerichtes zu ersehen sind (so schon 3 Ob 2122/96x).« Einordnung: Die Öffentlichkeit eines Registers macht seine Tatsachen nicht allgemein bekannt oder gerichtskundig; Gerichtskundigkeit verlangt, dass der Richter die Tatsache kennt, ohne in Unterlagen Einsicht nehmen zu müssen, und es reicht nicht, wenn Tatsachen aus den Akten desselben Gerichts zu ersehen sind; modelliert in `offenkundigBeimGericht` (Fälle `erstNachRegistereinsicht`, siehe Spannungen, und `ausAktenDesselbenGerichts`).
* § 269, OGH **RS0110714** (`ECLI:AT:OGH0002:1998:RS0110714`, 10ObS239/98i; 3Ob224/97f; 9ObA326/98a; 4Ob129/99w; 9Ob174/99z; 9ObA89/00d; 6Ob36/00p; 4Ob153/03h; 9Ob143/03z; 9ObA93/04x; 10ObS277/03p; 6Ob147/05v; 9ObA119/06z; 3Ob115/08w; 5Ob168/08d; 3Ob28/09b; 5Ob6/10h; 1Ob210/10d; 4Ob189/14v; 6Ob38/17g; 8Ob48/17t; 3Ob205/17v; 10Ob39/21i; 10Ob42/24k; 5Ob48/25g; 1Ob155/26i; 2026-11-04): »Allgemeinkundig sind nur jene Tatsachen, die einer beliebig großen Anzahl von Menschen bekannt oder doch ohne Schwierigkeiten jederzeit zuverlässig wahrnehmbar sind. Gemeint sind zum Beispiel Erfahrungssätze der allgemeinen Lebenserfahrung, geographische Tatsachen oder Ereignisse des Zeitgeschehens; ebenso wird man etwa die Tatsachen einer Eintragung im Firmenbuch oder Grundbuch als notorisch ansehen können.« Einordnung: Allgemeinkundig sind Tatsachen, die einer beliebig großen Anzahl von Menschen bekannt oder ohne Schwierigkeiten jederzeit zuverlässig wahrnehmbar sind; die Tatsachen einer Eintragung im Firmenbuch oder Grundbuch kann man als notorisch ansehen; modelliert in `offenkundigBeimGericht` (Fall `erstNachRegistereinsicht`, siehe Spannungen).
* § 269, OGH **RS0037536** (`ECLI:AT:OGH0002:1971:RS0037536`, 2Ob198/71; 5Ob321/74; 2Ob73/10i; 6Ob38/17g; 6Ob129/18s; 10ObS6/20k; 10Ob39/21i; 10Ob2/23a; 5Ob48/25g; 2026-03-12): »Offenkundige Tatsachen hat das Gericht seiner Entscheidung auch dann zugrunde zu legen, wenn sie nicht vorgebracht wurden.« Einordnung: Offenkundige Tatsachen hat das Gericht der Entscheidung auch zugrunde zu legen, wenn sie nicht vorgebracht wurden; modelliert in `ohneBehauptungBeruecksichtigbar`.
* § 270, OGH **RS0130746** (`ECLI:AT:OGH0002:2016:RS0130746`, 4Ob36/16x; 2016-03-30): »Eine gesetzliche Vermutung ist widerlegbar, es sei denn, das Gesetz verbietet ausnahmsweise die Widerlegung.« Einordnung: Eine gesetzliche Vermutung ist widerlegbar, es sei denn, das Gesetz verbietet ausnahmsweise die Widerlegung; modelliert in `gegenbeweisZulaessig`.
* § 270, OGH **RS0129461** (`ECLI:AT:OGH0002:2014:RS0129461`, 7Ob41/14a; 2014-04-22): »§ 270 ZPO ist nur auf gesetzliche Vermutungen und nicht auf Fiktionen anzuwenden.« Einordnung: § 270 gilt nur für gesetzliche Vermutungen, nicht für Fiktionen; modelliert in `Vermutung` (Fall `anderes`) und `keinBeweisFuerVermutung`.
* § 271, OGH **RS0040189** (`ECLI:AT:OGH0002:1971:RS0040189`, 5Ob21/71; 2Ob194/71; 1Ob211/73; 2Ob360/74; 4Ob527/79; 4Ob345/82; 1Ob138/97v; 4Ob34/99z; 7Ob2/05b; 1Ob163/05k; 4Ob122/06d; 4Ob232/07g; 5Ob184/08g; 8Ob62/09i; 4Ob75/11z; 7Ob59/11v; 2Ob121/11z; 9ObA6/11i; 1Ob70/11t; 9Ob68/13k; 6Ob206/14h; 6Ob178/14s; 4Ob225/14p; 9ObA81/15z; 4Ob30/15p; 6Ob145/17t; 3Ob104/17s; 6Ob233/18k; 1Ob33/19p; 2Ob130/20m; 7Ob154/21d; 5Ob173/21h; 2Ob210/21b; 6Ob226/22m; 5Ob73/24g; 4Ob191/23a; 6Ob221/23b; 6Ob230/23a; 17Ob4/25z; 1Ob19/26i; 7Ob25/26s; 4Ob108/26z; 2026-09-15): »Das Gericht hat von Amts wegen ausländisches Recht zu erforschen und anzuwenden, wenn die Aktenlage einen Anhaltspunkt für die Möglichkeit der Anwendung eines solchen Rechtes gibt (ZBl 1932/56 ua).« Einordnung: Das Gericht hat ausländisches Recht von Amts wegen zu erforschen und anzuwenden, wenn die Aktenlage einen Anhaltspunkt für die Möglichkeit seiner Anwendung gibt; modelliert in `ermittlungspflichtBeiAnhaltspunkt`.
* § 271, OGH **RS0009230** (`ECLI:AT:OGH0002:1974:RS0009230`, 1Ob43/74; 3Ob174/74; 7Ob201/75; 5Ob590/80; 5Ob677/80; 8Ob547/82; 1Ob582/84; 6Ob543/85; 1Ob543/85 (1Ob544/85); 7Ob526/84; 1Ob592/88; 1Ob520/89; 1Ob707/88; 2Ob517/89; 1Ob664/89; 1Ob562/91; 1Ob26/91; 1Ob604/93; 10Ob2284/96x; 4Ob68/03h; 1Ob163/05k; 4Ob122/06d; 5Ob184/08g; 4Ob20/09h; 9ObA6/11i; 1Ob98/12m; 3Ob189/12h; 7Ob92/13z; 9Ob68/13k; 10Ob2/14p; 4Ob225/14p; 3Ob104/17s; 2Ob130/20m; 6Ob186/21b; 4Ob191/23a; 3Ob9/25g; 7Ob25/26s; 2026-06-24): »Die Frage der Anwendung ausländischen Rechtes ist stets, auch ohne dass sich die Parteien darauf berufen, zu prüfen, sofern Anhaltspunkte dafür bestehen, dass die Sache ausländischem Recht unterliegen könnte. Solche Anhaltspunkte bestehen immer, wenn Gegenstand des Rechtsstreites Verträge sind, die zwischen einem im Ausland befindlichen Ausländer und einem im Inland befindlichen Inländer abgeschlossen wurden.« Einordnung: Die Frage der Anwendung ausländischen Rechts ist stets, auch ohne Berufung der Parteien, zu prüfen, wenn Anhaltspunkte bestehen; solche bestehen immer bei Verträgen zwischen einem im Ausland befindlichen Ausländer und einem im Inland befindlichen Inländer; stützt `ermittlungspflichtBeiAnhaltspunkt`.
* § 272, OGH **RS0040165** (`ECLI:AT:OGH0002:1971:RS0040165`, 8Ob136/71; 8Ob289/71; 8Ob154/72; 8Ob42/73; 5Ob53/73; 7Ob170/74 (7Ob171/74; 7Ob172/74); 4Ob74/74 (4Ob75/74); 4Ob9/75; 8Ob194/76 (8Ob195/76); 5Ob644/79; 8Ob200/81; 8Ob53/85; 2Ob77/95; 5Ob111/09y; 5Ob218/09h; 5Ob191/10i; 4Ob196/11v; 4Ob196/12w; 7Ob163/13s; 2Ob92/15s; 7Ob37/17t; 7Ob59/17b; 7Ob213/18a; 10Ob81/18m; 1Ob149/20y; 10Ob6/25t; 7Ob137/26m; 2026-09-17): »Keine Mangelhaftigkeit bei der Entscheidung von Beweiswürdigungsfragen, wenn in der Begründung der Entscheidung ein Umstand nicht erwähnt wurde, der hätte erwähnt werden können oder eine Erwägung nicht angestellt wurde, die hätte angestellt werden können.« Einordnung: Keine Mangelhaftigkeit bei der Beweiswürdigung, wenn in der Begründung ein Umstand nicht erwähnt wurde, der hätte erwähnt werden können; stützt `begruendungGenuegt` (nur die maßgebenden Umstände müssen angegeben sein).
* § 273, OGH **RS0040364** (`ECLI:AT:OGH0002:1973:RS0040364`, 5Ob77/73; 3Ob560/79; 7Ob600/81; 7Ob645/83; 7Ob583/84; 9ObA200/91 (9ObA201/91); 9ObA115/93; 2Ob2006/96f; 2Ob13/99x; 5Ob155/03k; 6Ob70/05w; 6Ob294/07i; 2Ob175/07k; 9ObA35/09a; 7Ob71/10g; 9Ob11/11z; 8ObA55/15v; 1Ob224/15w; 6Ob130/16k; 10Ob84/16z; 1Ob70/18b; 8Ob166/18x; 8Ob20/19b; 2Ob17/19t; 1Ob155/20f; 5Ob192/22d; 8ob125/23z; 10ob41/24p; 6Ob219/24k; 2Ob179/24y; 6Ob61/25a; 2Ob31/26m; 2026-10-21): »Die Frage, ob das Gericht § 273 ZPO anzuwenden hatte, ist revisibel. Eine Ermessensentscheidung nach dieser Gesetzesstelle kommt jedoch nur in Frage, wenn feststeht, "... dass eine Partei ... eine Forderung zu stellen hat".« Einordnung: Die Frage, ob das Gericht § 273 anzuwenden hatte, ist revisibel; eine Ermessensentscheidung kommt nur in Frage, wenn feststeht, dass eine Partei eine Forderung zu stellen hat; modelliert in `betragFreiFestsetzbar`.
* § 274, OGH **RS0005284** (`ECLI:AT:OGH0002:1968:RS0005284`, 6Ob241/68; 4Ob315/72; 4Ob386/76; 4Ob408/79; 6Ob506/88; 4Ob40/04t; 17Ob8/07m; 4Ob53/26m; 10Ob44/26g; 2026-06-30): »Als Bescheinigungsmittel können auch urkundliche Angaben von Zeugen und Sachverständigen herangezogen werden.« Einordnung: Als Bescheinigungsmittel können auch urkundliche Angaben von Zeugen und Sachverständigen herangezogen werden; modelliert in `alsBescheinigungsmittel`.
* § 275, Gericht zweiter Instanz **RI0100225** (`ECLI:AT:OLG0819:2024:RI0100225`, 13Ra8/24k; 2024-05-28): »Die Ablehnung von Beweisaufnahmen liegt nicht im freien richterlichen Ermessen. Sie ist dann zulässig, wenn das Beweisthema rechtlich unerheblich oder nicht beweisbedürftig ist, ein Beweisthemen- oder Beweismittelverbot besteht, die Präklusionsfrist für eine Beweisaufnahme fruchtlos verstrichen ist (und ein Antrag auf Verfahrensfortsetzung unter Abstandnahme von diesem Beweismittel vorliegt: § 279 Abs 2 ZPO), ein Beweisantrag schuldhaft verspätet oder gar in offenbarer Verschleppungsabsicht gestellt wurde (§§ 179 Abs 1, 275 Abs 2, 279 Abs 2 ZPO) oder wenn das Gericht vom Vorhandensein der zu beweisenden Tatsachen überzeugt ist. Hingegen darf ein Beweisantrag nicht mit der Begründung abgewiesen werden, das Gericht sei bereits vom Gegenteil überzeugt oder der beantragte Beweis sei voraussichtlich unergiebig oder unglaubwürdig. Dies stellt nämlich eine sog unzulässige „vorgreifende Beweiswürdigung“ dar. Das Gericht muss – um diesen primären Verfahrensmangel zu verwirklichen – also Feststellungen zu einem bestimmten, rechtlich relevanten Beweisthema getroffen haben, obwohl es nicht alle vom Berufungswerber dazu angebotenen Beweise aufgenommen hat, insbesondere weil es die nicht aufgenommenen Beweise von vornherein (also vorgreifend) als unergiebig oder unglaubwürdig einschätzt.« Einordnung: Die Ablehnung von Beweisaufnahmen liegt nicht im freien richterlichen Ermessen; sie ist aus bestimmten Gründen zulässig, nicht aber als unzulässige vorgreifende Beweiswürdigung (Gericht zweiter Instanz); modelliert in `ablehnungZulaessig`.
* § 275, Gericht zweiter Instanz **RGZ0000005** (`ECLI:AT:LG00638:2004:RGZ0000005`, 7R46/04t; 2004-05-07): »§ 275 Abs 2 ZPO, der zwar durch die ZVN 2002 seinem Wortlaut nach nicht geändert wurde, ist im Sinne des strengeren § 179 ZPO auszulegen. Wenn eine Partei bei bereits bekanntem Beweisthema und durchgeführter vorbereitender Tagsatzung erst unmittelbar vor Schluss der Verhandlung einen weiteren Zeugen namhaft macht, kann ein solches Beweismittel iSd §275 Abs2 ZPO präkludiert werden.« Einordnung: § 275 Abs 2 ist im Sinne des strengeren § 179 auszulegen; ein bei bekanntem Beweisthema erst unmittelbar vor Schluss der Verhandlung namhaft gemachter Zeuge kann präkludiert werden (Gericht zweiter Instanz); siehe Spannungen, nicht eigens modelliert.
* § 266, gelesen, nicht verwertet: RS0034456, RS0106638, RS0005402, RS0011623 (Beweislast für einzelne Tatsachen und im Allgemeinen) betreffen die Beweislastverteilung des materiellen Rechts, nicht die Beweisbedürftigkeit nach § 266; RS0121557 (Urkunde im Rechtsmittelverfahren) betrifft das Rechtsmittelrecht; nicht modelliert.
* § 267, gelesen, nicht verwertet: RS0040078 (Frage des schlüssigen Geständnisses ist Verfahrensfrage), RS0040119 (Frage des Geständnisses nicht vor dem OGH, wenn es nicht ausdrücklich ist) betreffen die Überprüfbarkeit im Rechtsmittelverfahren; RS0040169 (Rechtswahl durch unbestrittenes Vorbringen) und RS0040091 (schlüssiges Geständnis neben dem ausdrücklichen) wiederholen den Text oder betreffen das IPR.
* § 269, gelesen, nicht verwertet: RS0040046 und RS0040219 (Überprüfbarkeit im Revisionsverfahren, Berufungsgericht ohne Beweisaufnahme), RS0040040 (Grundbuchsverfahren), RS0123760 und RS0036826 (Bindung an Vorprozess) betreffen Rechtsmittel- und Registerverfahren; nicht modelliert.
* § 270, gelesen, nicht verwertet: RS0112762 (Beweislastumkehr nur aus besonderen Sachgründen), RS0040030 (Vermutung des Todeserklärungsgesetzes als Sondernorm) und RS0105133 (Vaterschaftsanerkenntnis als Zugeständnis) betreffen andere Normen oder die Beweislast; nicht modelliert.
* § 271, gelesen, nicht verwertet: RS0120307 (IPRG, Rechtsrüge), RS0045163 (Mitwirkung der Parteien bei der Ermittlung), RS0040045 und RS0009223 (Anwendung ausländischen Rechts wie im Ausland), RS0045126 und RS0040031 (amtswegige Prüfung im Rechtsmittelverfahren), RS0134340 (kollektivvertragliche Normen) und RS0040200 (Schranken der Ermittlungspflicht) betreffen das Kollisionsrecht oder das Rechtsmittelrecht; nicht modelliert.
* § 272, gelesen, nicht verwertet: RS0037972 (überschießende Feststellungen), RS0112460, RS0040266, RS0123919, RS0040274 und RS0022624 (Anscheinsbeweis, nicht im Gesetz geregelt), RS0120702 und RS0043563 (Beweislast im Einzelfall) betreffen Rechtsmittelrecht oder Beweislast; RS0040146 siehe oben.
* § 273, gelesen, nicht verwertet: RS0111576, RS0132465, RS0040341 (Überprüfbarkeit der Betragsfestsetzung), RS0040282 (Anwendbarkeit als verfahrensrechtliche Entscheidung), RS0121220 (keine Bedeutung über den Einzelfall hinaus), RS0031646, RS0031614 und RS0134498 (Schadensberechnung im Einzelfall) und RS0040440 (Sachverständigengutachten über übliche Beträge) betreffen Rechtsmittelrecht oder materielles Schadenersatzrecht; nicht modelliert.
* § 274, gelesen, nicht verwertet: RS0005118 (Anspruchsgefährdung), RS0005412 und RS0040286 (Würdigung der Bescheinigung ist Beweiswürdigung), RS0125405 (ausländische Entscheidungen), RS0112710, RS0093532, RS0123178 und RS0132122 (Tonbandaufnahmen und Videoüberwachung als Beweismittel) und RS0040284 (dringender Tatverdacht) betreffen andere Normen oder das Rechtsmittelrecht; nicht modelliert.
* § 275, gelesen, nicht verwertet: RS0036739 (Überprüfbarkeit der Präklusion nach § 179 in dritter Instanz), RS0114446 (keine erhebliche Rechtsfrage), RS0043308 (Begriff der vorgreifenden Beweiswürdigung), RS0040305 und RI0100185 (Beweisantrag auf Einvernahme informierter Vertreter ohne Namen), RI0100177 (Parteienvernehmung zu medizinischen Fachfragen) und RW0000865 (Anfechtung im Wege der Mängelrüge, Gericht zweiter Instanz) betreffen Beweisanträge im Einzelnen oder Rechtsmittelrecht; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Register als „offenkundig“ (§ 269):** RS0110714 hält die Eintragungen im Firmenbuch oder Grundbuch für notorisch (»wird man … ansehen können«), RS0111112 verneint Allgemein- oder Gerichtskundigkeit, solange der Richter erst Einsicht nehmen muss. Beide Rechtssätze führen dieselben Entscheidungen an und stehen in Spannung zueinander; ob einer den anderen verdrängt, sagen die Fundstellen nicht. Das Modell entscheidet nicht und gibt für diesen Fall `offen` (`offenkundigBeimGericht`, Fall `erstNachRegistereinsicht`); `ohneBehauptungBeruecksichtigbar` trägt das `offen` weiter. Tatsachen, die nur aus den Akten desselben Gerichts zu ersehen sind, macht RS0111112 (dritter Satz) nicht gerichtskundig (Fall `ausAktenDesselbenGerichts`: `nein`).
* **„nur insofern“ in § 271 Abs 1:** Der Text sagt, ausländisches Recht, Gewohnheitsrechte, Privilegien und Statuten bedürften des Beweises „nur insofern“, als sie dem Gericht unbekannt sind. Das Modell liest das als Gleichung (unbekannt: Beweis erforderlich, `besteht`; bekannt: kein Beweis, `ausgeschlossen`); die Ermittlung selbst steht in Abs 2 und ist nicht auf die Beweisanbote der Parteien beschränkt.
* **„Gleiches gilt auch für einzelne Ansprüche“ (§ 273 Abs 2 Satz 2):** Der Text lässt offen, ob die Voraussetzungen des Satzes 1 (unbedeutend im Verhältnis zum Gesamtbetrag, unverhältnismäßige Schwierigkeiten) zusätzlich zur Betragsgrenze von 1 000 Euro verlangt werden. Das Modell liest „Gleiches“ als Rechtsfolge (Entscheidung nach freier Überzeugung) und die Betragsgrenze als eigene Voraussetzung (`kleinanspruchFreiEntscheidbar`); verlangt wird, dass der Anspruch streitig ist.
* **„Verschleppung“ in § 275 Abs 2 und § 179:** RGZ0000005 (Gericht zweiter Instanz) will § 275 Abs 2 im Sinne des strengeren § 179 auslegen; RW0000366 (Gericht zweiter Instanz) nennt die beiden Vorschriften als zwei voneinander zu unterscheidende Präklusionsfälle und spricht dabei von einem „Abs 3“ des § 275, den der geltende Text nicht hat. Das Modell folgt dem Text des Abs 2 (`aufnahmeVerweigerbar`); die Präklusion nach § 179 steht in `Parteienvortraege176`.
* **Pflicht zur Ermittlung ausländischen Rechts (§ 271 Abs 2):** Der Text sagt „kann … einleiten“; RS0040189 und RS0009230 sprechen von einer Pflicht, wenn Anhaltspunkte bestehen. Das Modell folgt dem Rechtssatz für die Pflicht (`ermittlungspflichtBeiAnhaltspunkt`) und dem Text für die Befugnis (`ermittlungVonAmtsWegen`).

## Befunde

* **Geständnis (`zugestanden_beispiele`, `annahme_unabhaengig`, `gestaendnisfaehig_beispiele`, `beweisthema_beispiele`, `widerruf_beispiele`, `gestaendnis_wirksam_beispiele`, `gestaendnis_wirksam_monoton`, `ausser_gerichtlich_beispiele`, `ausser_gerichtlich_monoton`):** Ausdrücklich zugestandene Tatsachen bedürfen keines Beweises, ob im vorbereitenden Schriftsatz, in der Verhandlung oder im Protokoll des beauftragten oder ersuchten Richters; die Annahme durch den Gegner ist nicht nötig; über Zusätze, Einschränkungen und Widerruf entscheidet das Gericht nach Ermessen, ebenso über das außergerichtliche Geständnis.
* **Zugeständnis ohne ausdrückliche Erklärung (`zugestanden_gericht_beispiele`, `zugestanden_gericht_monoton`, `unsubstantiiert_beispiele`, `unsubstantiiert_monoton`, `nichtwissen_beispiele`, `nichtwissen_monoton`, `beweisbeduerftig_beispiele`, `bestreiten_unerheblich`):** Das Gericht beurteilt aus dem gesamten Vorbringen, ob eine Tatsache als zugestanden anzusehen ist, auch bei Erklärungen mit Nichtwissen; entscheidend für die Beweisbedürftigkeit ist der Mangel eines Zugeständnisses, nicht das ausdrückliche Bestreiten.
* **Offenkundigkeit und Vermutungen (`offenkundig_beispiele`, `offenkundig_ohne_behauptung`, `offenkundig_ohne_behauptung_monoton`, `vermutung_beispiele`, `gegenbeweis_beispiele`, `parteivernehmung_beispiele`):** Bei Gericht offenkundige Tatsachen und gesetzliche Vermutungen bedürfen keines Beweises; der Gegenbeweis ist zulässig, außer das Gesetz schließt ihn aus, und kann auch durch Parteienvernehmung geführt werden.
* **Fremdes Recht (`rechtsquelle_beispiele`, `rechtsquelle_monoton`, `ermittlung_beispiele`, `justizminister_beispiele`):** Ausländisches Recht, Gewohnheitsrechte, Privilegien und Statuten bedürfen nur des Beweises, soweit sie dem Gericht unbekannt sind; das Gericht ermittelt von Amts wegen und kann den Justizminister einschalten.
* **Freie Beweiswürdigung und Schätzung (`wahrheit_beispiele`, `wahrheit_monoton`, `weigerung_beispiele`, `begruendung_beispiele`, `festsetzung_beispiele`, `festsetzung_monoton`, `eid_beispiele`, `einzelanspruch_beispiele`, `einzelanspruch_monoton`, `kleinanspruch_grenzen`):** Das Gericht würdigt nach freier Überzeugung, bewertet die Weigerung einer Partei, Fragen zu beantworten, und gibt seine Erwägungen in der Begründung an; einen Betrag setzt es frei fest, wenn der Grund feststeht und der Beweis des Betrags nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen ist, ebenso bei unbedeutenden Einzelansprüchen und bei Beträgen bis 1 000 Euro.
* **Glaubhaftmachung und Zurückweisung (`mittel_beispiele`, `glaubhaft_beispiele`, `gebunden_beispiele`, `zurueckweisung_beispiele`, `zurueckweisung_monoton`, `ablehnung_beispiele`, `verweigerung_beispiele`, `verweigerung_monoton`):** Zur Glaubhaftmachung genügen alle Beweismittel außer der eidlichen Parteienvernehmung, soweit sie sich sofort ausführen lassen, ohne die Verfahrensvorschriften des Beweisverfahrens; unerhebliche Beweise sind ausdrücklich zurückzuweisen, die Aufnahme kann bei Verschleppungsabsicht verweigert werden.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `Klagebeantwortung239` und `VorbereitendeTagsatzung257`: `Ausgang.nichtGeregelt`; Anordnungen und Pflichten: `besteht` erfüllt oder angeordnet, `ausgeschlossen` untersagt oder verfehlt. Was jede Definition mit `besteht` meint (kein Beweis nötig, Beweis nötig, als zugestanden anzusehen), steht in ihrem Doc-Kommentar.
* „nach freier Überzeugung“, „nach Ermessen“, „unbedeutend“, ‚unverhältnismäßige Schwierigkeiten‘, „kein vernünftiger Zweifel“ und „unerheblich scheinend“ sind Wertungen (`Wertung`, Voreinstellung offen).
* Geldbeträge in Cent: 1 000 Euro sind 100 000 Cent.

## Nicht modelliert

Keine Stelle des Pakets bleibt unmodelliert: Alle Absätze und Sätze der §§ 266 bis 275 tragen einen `@key`.

## Mutationstest

`tools/mutiere.py`: 71 Mutanten, 69 gültig, 68 getötet, 1 überlebt, 2 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.und` in `aufnahmeVerweigerbar`; `Wertung.und` ist kommutativ (`Grundlagen.Wertung`), der Mutant ist gleichwertig. Sätze ohne brechenden Mutanten (17 von 44): `annahme_unabhaengig`, `gestaendnisfaehig_beispiele`, `gestaendnis_wirksam_monoton`, `ausser_gerichtlich_monoton`, `zugestanden_gericht_monoton`, `unsubstantiiert_monoton`, `bestreiten_unerheblich`, `nichtwissen_monoton`, `vermutung_beispiele`, `rechtsquelle_beispiele`, `rechtsquelle_monoton`, `justizminister_beispiele`, `wahrheit_monoton`, `festsetzung_monoton`, `mittel_beispiele`, `zurueckweisung_monoton`, `ablehnung_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (eine Ausgabe oder Wertungszuordnung geändert) und von Sätzen des Moduls gebrochen: `gestaendnisfaehig` (`gestaendnisfaehig_beispiele`); `keinBeweisNoetigOffenkundig` (`offenkundig_beispiele`); `keinBeweisFuerVermutung` (`vermutung_beispiele`); `gegenbeweisDurchParteivernehmung` (`parteivernehmung_beispiele`); `rechtsquelleBeweisbeduerftig` (`rechtsquelle_beispiele`); `justizministerAnrufbar` (`justizminister_beispiele`); `eidlicheVernehmungVorFestsetzung` (`eid_beispiele`); `alsBescheinigungsmittel` (`mittel_beispiele`); `ablehnungZulaessig` (`ablehnung_beispiele`). Die Monotonie- und Unabhängigkeitssätze brechen Handmutanten (der Fall `offen` wird `besteht`, oder ein bisher ungenutzter Parameter wird benutzt): `gestaendnisBleibtWirksam` (`gestaendnis_wirksam_beispiele`, `gestaendnis_wirksam_monoton`); `ausserGerichtlichBeweisEntfaellt` (`ausser_gerichtlich_beispiele`, `ausser_gerichtlich_monoton`); `alsZugestandenAnzusehen` (`zugestanden_gericht_beispiele`, `zugestanden_gericht_monoton`); `unsubstantiiertesBestreiten` (`unsubstantiiert_beispiele`, `unsubstantiiert_monoton`); `nichtwissenAlsZugestaendnis` (`nichtwissen_beispiele`, `nichtwissen_monoton`); `rechtsquelleBeweisbeduerftig` (`rechtsquelle_beispiele`, `rechtsquelle_monoton`); `fuerWahrZuHalten` (`wahrheit_beispiele`, `wahrheit_monoton`); `betragFreiFestsetzbar` (`festsetzung_beispiele`, `festsetzung_monoton`); `beweisZurueckzuweisen` (`zurueckweisung_beispiele`, `zurueckweisung_monoton`); `annahmeErforderlich` (`annahme_unabhaengig`, `beweisthema_beispiele`, `zugestanden_beispiele`); `beweisbeduerftig` (`bestreiten_unerheblich`, `beweisbeduerftig_beispiele`).

Nach dem Review (Befund 8) neu mutiert: `offenkundigBeimGericht`, `ohneBehauptungBeruecksichtigbar`, `keinBeweisNoetigOffenkundig` (5 Mutanten des Werkzeugs, alle gültig und getötet). Handmutanten, von Sätzen gebrochen: `ausAktenDesselbenGerichts` gibt `ja` (`offenkundig_beispiele`), `offen` wird `ja` in `ohneBehauptungBeruecksichtigbar` (`offenkundig_ohne_behauptung`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 266, 267, 269, 270, 271, 272, 273, 274, 275 ZPO, OGH RS0039949, RS0111277, RS0039941, RS0040230 | `zugestanden_beispiele`, `beweisbeduerftig_beispiele`, `offenkundig_beispiele`, `gegenbeweis_beispiele`, `kleinanspruch_grenzen`

namespace AustrianLawLean.ZPO.Beweisregeln266

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Geständnis (§ 266) -/

/-- Wo ein Zugeständnis abgegeben wird. -/
inductive Zugestaendnisort where
  /-- In einem vorbereitenden Schriftsatz. -/
  | vorbereitenderSchriftsatz
  /-- Im Laufe des Rechtsstreites bei einer mündlichen Verhandlung. -/
  | muendlicheVerhandlung
  /-- Im Protokoll eines beauftragten oder ersuchten Richters. -/
  | protokollBeauftragterOderErsuchterRichter
  /-- Anderswo (außergerichtlich, Abs 3). -/
  | anderer
  deriving DecidableEq, Repr

/-- Bedarf die Tatsache keines Beweises? Ja (`besteht`), wenn der Gegner sie ausdrücklich zugesteht, in einem vorbereitenden Schriftsatz, bei einer mündlichen Verhandlung oder im Protokoll eines beauftragten oder ersuchten Richters; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p266/abs1/satz1 -/
def keinBeweisNoetig (ort : Zugestaendnisort) (ausdruecklichZugestanden : Bool) : Ausgang :=
  if ausdruecklichZugestanden && ort ≠ .anderer then .besteht else .nichtGeregelt

/-- Der Gegenstand, den ein Geständnis erfassen soll. -/
inductive Gestaendnisgegenstand where
  /-- Eine Tatsache. -/
  | tatsache
  /-- Eine rechtliche Qualifikation. -/
  | rechtlicheQualifikation
  /-- Ein einfacher und eindeutiger Rechtsbegriff des täglichen Lebens. -/
  | einfacherRechtsbegriff
  deriving DecidableEq, Repr

/-- Kann das Geständnis den Gegenstand erfassen? Tatsachen ja (`besteht`); rechtliche Qualifikationen nicht (`ausgeschlossen`); einfache und eindeutige Rechtsbegriffe des täglichen Lebens gestehen die zugrunde liegenden Tatsachen zu (`besteht`; OGH RS0111277).
    * @key p266/abs1/satz1 -/
def gestaendnisfaehig : Gestaendnisgegenstand → Ausgang
  | .tatsache => .besteht
  | .rechtlicheQualifikation => .ausgeschlossen
  | .einfacherRechtsbegriff => .besteht

/-- Ist über die zugestandene Tatsache Beweis aufzunehmen? Nein (`ausgeschlossen`), wenn ein wirksames gerichtliches Geständnis vorliegt: Es bindet das Gericht und schafft ein Beweisthemenverbot (OGH RS0039949, RS0040110); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p266/abs1/satz1 -/
def beweisthemaVerboten (gerichtlichesGestaendnisWirksam : Bool) : Ausgang :=
  if gerichtlichesGestaendnisWirksam then .ausgeschlossen else .nichtGeregelt

/-- Ist die Annahme des Geständnisses durch den Gegner zur Wirksamkeit erforderlich? Nein (`ausgeschlossen`) für das gerichtliche Tatsachengeständnis, gleich ob der Gegner es annimmt; sonst `nichtGeregelt`.
    * @key p266/abs1/satz2 -/
def annahmeErforderlich (gerichtlichesGestaendnis : Bool) (_vomGegnerAngenommen : Bool) : Ausgang :=
  if gerichtlichesGestaendnis then .ausgeschlossen else .nichtGeregelt

/-- Kann das Geständnis noch widerrufen werden? Ja (`besteht`) in erster Instanz bis zum Schluss der mündlichen Streitverhandlung, ausdrücklich oder schlüssig (OGH RS0039949); sonst `nichtGeregelt`. Den Einfluss des Widerrufs bestimmt das Gericht nach Ermessen (`gestaendnisBleibtWirksam`).
    * @key p266/abs2 -/
def widerrufMoeglich (ersteInstanz bisSchlussDerVerhandlung : Bool) : Ausgang :=
  if ersteInstanz && bisSchlussDerVerhandlung then .besteht else .nichtGeregelt

/-- Bleibt das Geständnis trotz Zusätzen, Einschränkungen oder Widerruf wirksam? Das Gericht beurteilt es nach seinem durch sorgfältige Erwägung aller Umstände geleiteten Ermessen (Wertung `bleibtWirksam`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); die Würdigung geht der Beweisaufnahme voraus (OGH RS0040146); ohne Zusatz und Widerruf regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p266/abs2 -/
def gestaendnisBleibtWirksam (zusatzOderWiderruf : Bool) (bleibtWirksam : Wertung) : Ausgang :=
  if zusatzOderWiderruf then befugnis bleibtWirksam else .nichtGeregelt

/-- Entfällt aufgrund eines außergerichtlichen Geständnisses die Notwendigkeit des Beweises? Das Gericht beurteilt es in gleicher Weise nach Ermessen (Wertung `entfaellt`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); ohne außergerichtliches Geständnis regelt Abs 3 nichts (`nichtGeregelt`).
    * @key p266/abs3 -/
def ausserGerichtlichBeweisEntfaellt (ausserGerichtlichesGestaendnis : Bool) (entfaellt : Wertung) : Ausgang :=
  if ausserGerichtlichesGestaendnis then befugnis entfaellt else .nichtGeregelt

/-! ## Stillschweigendes Zugeständnis (§ 267) -/

/-- Ist die Tatsache als zugestanden anzusehen? Mangels ausdrücklichen Geständnisses beurteilt das Gericht es unter sorgfältiger Berücksichtigung des gesamten gegnerischen Vorbringens (Wertung `zugestanden`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); bei ausdrücklichem Geständnis regelt Abs 1 nichts (`nichtGeregelt`; dann gilt § 266).
    * @key p267/abs1 -/
def alsZugestandenAnzusehen (ausdruecklichesGestaendnis : Bool) (zugestanden : Wertung) : Ausgang :=
  if ausdruecklichesGestaendnis then .nichtGeregelt else befugnis zugestanden

/-- Gilt unsubstantiiertes Bestreiten als Geständnis? Ausnahmsweise ja (`besteht`), wenn nie konkret Stellung genommen wurde und die Behauptung offenbar leicht widerlegbar sein musste (Wertung `offenbarLeichtWiderlegbar`; OGH RS0039927); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p267/abs1 -/
def unsubstantiiertesBestreiten (unsubstantiiertBestritten nieKonkretStellung : Bool) (offenbarLeichtWiderlegbar : Wertung) : Ausgang :=
  if unsubstantiiertBestritten && nieKonkretStellung then Ausgang.ausWertung offenbarLeichtWiderlegbar else .nichtGeregelt

/-- Ist die Tatsache beweisbedürftig? Ja (`besteht`), wenn sie nicht zugestanden ist, gleich ob sie ausdrücklich bestritten wurde (OGH RS0039941, RS0039955); nein (`ausgeschlossen`), wenn sie zugestanden ist.
    * @key p267/abs1 -/
def beweisbeduerftig (zugestanden : Bool) (_ausdruecklichBestritten : Bool) : Ausgang :=
  if zugestanden then .ausgeschlossen else .besteht

/-- Schließt die Erklärung mit Nichtwissen oder Nichterinnern ein Zugeständnis ein? Das Gericht beurteilt es in gleicher Weise (Wertung `schliesstZugestaendnisEin`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); ohne eine solche Erklärung regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p267/abs2 -/
def nichtwissenAlsZugestaendnis (erklaerungMitNichtwissenOderNichterinnern : Bool) (schliesstZugestaendnisEin : Wertung) : Ausgang :=
  if erklaerungMitNichtwissenOderNichterinnern then befugnis schliesstZugestaendnisEin else .nichtGeregelt

/-! ## Offenkundige Tatsachen (§ 269) -/

/-- Wie bekannt die Tatsache dem Gericht ist. -/
inductive Kundigkeit where
  /-- Allen aufmerksamen Personen der Umgebung bekannt oder ohne Schwierigkeiten zuverlässig wahrnehmbar. -/
  | allgemeinBekannt
  /-- Aus der täglichen Erfahrung abzuleiten (Naturereignisse, historische Begebenheiten). -/
  | taeglicheErfahrung
  /-- Nur zufällig einem einzelnen Richter bekannt geworden. -/
  | zufaelligNurEinemRichter
  /-- Dem Richter erst nach Einsicht in ein Register (Firmenbuch, Grundbuch) bekannt. -/
  | erstNachRegistereinsicht
  /-- Ohne weiteres aus den Akten desselben Gerichts zu ersehen (OGH RS0111112, dritter Satz). -/
  | ausAktenDesselbenGerichts
  deriving DecidableEq, Repr

/-- Ist die Tatsache bei dem Gerichte offenkundig? Allgemein Bekanntes und aus täglicher Erfahrung Abzuleitendes ja (`ja`); nur zufällig einem einzelnen Richter Bekanntes nein (`nein`; OGH RS0040230); Tatsachen, die nur aus den Akten desselben Gerichts zu ersehen sind, nein (`nein`; OGH RS0111112: das reicht nicht aus); Tatsachen, die erst nach Registereinsicht bekannt sind, `offen` (OGH RS0110714 und RS0111112 stehen in Spannung, siehe Spannungen). -/
def offenkundigBeimGericht : Kundigkeit → Wertung
  | .allgemeinBekannt => .ja
  | .taeglicheErfahrung => .ja
  | .zufaelligNurEinemRichter => .nein
  | .erstNachRegistereinsicht => .offen
  | .ausAktenDesselbenGerichts => .nein

/-- Bedarf die Tatsache keines Beweises? Ja (`besteht`), wenn sie bei Gericht offenkundig ist; `nein` regelt nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p269/t1 -/
def keinBeweisNoetigOffenkundig (k : Kundigkeit) : Ausgang := Ausgang.ausWertung (offenkundigBeimGericht k)

/-- Hat das Gericht die offenkundige Tatsache auch ohne Behauptung zu berücksichtigen? Ist sie offenkundig (`ja`), ja (`besteht`; OGH RS0037536); sonst `nichtGeregelt`; bleibt die Offenkundigkeit `offen` (etwa bei Registertatsachen, `offenkundigBeimGericht`), bleibt auch das `offen`.
    * @key p269/t1 -/
def ohneBehauptungBeruecksichtigbar (offenkundig : Wertung) : Ausgang := Ausgang.ausWertung offenkundig

/-! ## Gesetzliche Vermutungen (§ 270) -/

/-- Die Art der Vermutung. -/
inductive Vermutung where
  /-- Eine gesetzliche Vermutung. -/
  | gesetzlich
  /-- Etwas anderes, etwa eine Fiktion (OGH RS0129461: § 270 gilt dafür nicht). -/
  | anderes
  deriving DecidableEq, Repr

/-- Bedarf die Tatsache, für die das Gesetz eine Vermutung aufstellt, keines Beweises? Ja (`besteht`) bei gesetzlichen Vermutungen; für anderes (Fiktionen) regelt § 270 nichts (`nichtGeregelt`).
    * @key p270/t1/satz1 -/
def keinBeweisFuerVermutung : Vermutung → Ausgang
  | .gesetzlich => .besteht
  | .anderes => .nichtGeregelt

/-- Ist der Beweis des Gegenteils zulässig? Bei gesetzlichen Vermutungen ja (`besteht`), sofern das Gesetz ihn nicht ausschließt (`ausgeschlossen`; OGH RS0130746); für anderes regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p270/t1/satz2 -/
def gegenbeweisZulaessig (v : Vermutung) (gesetzSchliesstAus : Bool) : Ausgang :=
  match v with
  | .gesetzlich => if gesetzSchliesstAus then .ausgeschlossen else .besteht
  | .anderes => .nichtGeregelt

/-- Kann der zulässige Gegenbeweis auch durch Vernehmung der Parteien (§ 371 ff) geführt werden? Ja (`besteht`), wenn der Gegenbeweis zulässig ist; bleibt dies offen, bleibt es `offen`; sonst regelt der Satz nichts (`nichtGeregelt`).
    * @key p270/t1/satz3
    * @key p270/t1/satz4 -/
def gegenbeweisDurchParteivernehmung (gegenbeweis : Ausgang) : Ausgang :=
  match gegenbeweis with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-! ## Fremdes Recht (§ 271) -/

/-- Die Rechtsquellen des Abs 1. -/
inductive Rechtsquelle where
  /-- Das in einem anderen Staatsgebiet geltende Recht. -/
  | auslaendischesRecht
  /-- Gewohnheitsrecht. -/
  | gewohnheitsrecht
  /-- Privilegien. -/
  | privileg
  /-- Statuten. -/
  | statut
  /-- Inländisches Gesetzesrecht (Abs 1 sagt dazu nichts). -/
  | inlaendischesGesetz
  deriving DecidableEq, Repr

/-- Bedarf die Rechtsquelle des Beweises? Nur insofern, als sie dem Gericht unbekannt ist (Wertung `demGerichtUnbekannt`: ja `besteht` (Beweis oder Ermittlung nötig), nein `ausgeschlossen`, offen `offen`); für inländisches Gesetzesrecht regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p271/abs1 -/
def rechtsquelleBeweisbeduerftig (q : Rechtsquelle) (demGerichtUnbekannt : Wertung) : Ausgang :=
  match q with
  | .inlaendischesGesetz => .nichtGeregelt
  | _ => befugnis demGerichtUnbekannt

/-- Ist das Gericht bei der Ermittlung auf die Beweisanbote der Parteien beschränkt? Nein (`ausgeschlossen`); es kann alle ihm nötig scheinenden Erhebungen von Amts wegen einleiten; ohne unbekannte Rechtsnorm regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p271/abs2 -/
def beschraenktAufBeweisanbote (unbekannteRechtsnorm : Bool) : Ausgang :=
  if unbekannteRechtsnorm then .ausgeschlossen else .nichtGeregelt

/-- Kann das Gericht Erhebungen von Amts wegen einleiten? Ja (`besteht`), wenn die Rechtsnorm unbekannt ist; sonst `nichtGeregelt`.
    * @key p271/abs2 -/
def ermittlungVonAmtsWegen (unbekannteRechtsnorm : Bool) : Ausgang :=
  if unbekannteRechtsnorm then .besteht else .nichtGeregelt

/-- Hat das Gericht ausländisches Recht zu erforschen? Ja (`besteht`), wenn die Aktenlage einen Anhaltspunkt für die Möglichkeit seiner Anwendung gibt (OGH RS0040189, RS0009230); sonst `nichtGeregelt`.
    * @key p271/abs2 -/
def ermittlungspflichtBeiAnhaltspunkt (anhaltspunktFuerAuslaendischesRecht : Bool) : Ausgang :=
  if anhaltspunktFuerAuslaendischesRecht then .besteht else .nichtGeregelt

/-- Kann das Gericht das Einschreiten des Justizministers in Anspruch nehmen? Soweit erforderlich (Wertung `erforderlich`): ja `besteht`, nein `ausgeschlossen`, offen `offen`.
    * @key p271/abs2 -/
def justizministerAnrufbar (erforderlich : Wertung) : Ausgang := befugnis erforderlich

/-! ## Freie Beweiswürdigung (§ 272) -/

/-- Ist die tatsächliche Angabe für wahr zu halten? Das Gericht beurteilt es nach freier Überzeugung unter sorgfältiger Berücksichtigung der Ergebnisse der gesamten Verhandlung und Beweisführung (Wertung `ueberzeugt`: ja `besteht`, nein `ausgeschlossen`, offen `offen`), soweit das Gesetz nichts anderes bestimmt (dann `nichtGeregelt`).
    * @key p272/abs1 -/
def fuerWahrZuHalten (gesetzlichAnderesBestimmt : Bool) (ueberzeugt : Wertung) : Ausgang :=
  if gesetzlichAnderesBestimmt then .nichtGeregelt else befugnis ueberzeugt

/-- Hat das Gericht den Einfluss der Weigerung zu würdigen? Ja (`besteht`), wenn eine Partei die Beantwortung von Fragen verweigert, die der Vorsitzende oder mit Zustimmung des Vorsitzenden oder des Senates ein anderer an sie stellt; sonst `nichtGeregelt`.
    * @key p272/abs2 -/
def weigerungWuerdigbar (frageVomVorsitzendenOderMitZustimmung verweigert : Bool) : Ausgang :=
  if frageVomVorsitzendenOderMitZustimmung && verweigert then .besteht else .nichtGeregelt

/-- Genügt die Begründung? Die für die Überzeugung maßgebenden Umstände und Erwägungen sind in der Begründung anzugeben (`besteht` erfüllt, sonst `ausgeschlossen`); nicht erwähnte, nicht maßgebende Umstände machen sie nicht mangelhaft (OGH RS0040165).
    * @key p272/abs3 -/
def begruendungGenuegt (massgebendeUmstaendeAngegeben : Bool) : Ausgang :=
  if massgebendeUmstaendeAngegeben then .besteht else .ausgeschlossen

/-! ## Freie Festsetzung des Betrags (§ 273) -/

/-- Kann das Gericht den Betrag nach freier Überzeugung festsetzen? Nur wenn feststeht, dass der Ersatz oder die Forderung gebührt (sonst `ausgeschlossen`; OGH RS0040364), und der Beweis über den Betrag gar nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen ist (Wertung `beweisUnzumutbar`: ja `besteht`, nein `ausgeschlossen`, offen `offen`).
    * @key p273/abs1/satz1 -/
def betragFreiFestsetzbar (demGrundeNachFeststeht : Bool) (beweisUnzumutbar : Wertung) : Ausgang :=
  if demGrundeNachFeststeht then befugnis beweisUnzumutbar else .ausgeschlossen

/-- Kann der Festsetzung die eidliche Vernehmung einer Partei vorausgehen? Ja (`besteht`), wenn die Festsetzung möglich ist; bleibt dies offen, bleibt es `offen`; sonst `nichtGeregelt`.
    * @key p273/abs1/satz2 -/
def eidlicheVernehmungVorFestsetzung (festsetzung : Ausgang) : Ausgang :=
  match festsetzung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Kann das Gericht über einzelne unbedeutende Ansprüche nach freier Überzeugung entscheiden? Bei mehreren Ansprüchen in derselben Klage, deren einzelne streitig sind, wenn sie im Verhältnis zum Gesamtbetrag unbedeutend sind und die Aufklärung mit unverhältnismäßigen Schwierigkeiten verbunden ist (beide Wertungen müssen `ja` sein: ja `besteht`, nein `ausgeschlossen`, offen `offen`); sonst `nichtGeregelt`.
    * @key p273/abs2/satz1 -/
def einzelanspruchFreiEntscheidbar (mehrereAnspruecheInDerselbenKlage streitig : Bool) (unbedeutend aufklaerungUnverhaeltnismaessig : Wertung) : Ausgang :=
  if mehrereAnspruecheInDerselbenKlage && streitig then befugnis (Wertung.und unbedeutend aufklaerungUnverhaeltnismaessig) else .nichtGeregelt

/-- Die Betragsgrenze für einzelne Ansprüche: 1 000 Euro, in Cent.
    * @key p273/abs2/satz2 -/
def kleinbetragsgrenzeCent : Nat := 100000

/-- Gilt Gleiches für einzelne streitige Ansprüche, deren begehrter Betrag jeweils 1 000 Euro nicht übersteigt? Ja (`besteht`); darüber regelt Satz 2 nichts (`nichtGeregelt`). Lesart (der Text lässt das offen, siehe Spannungen): „Gleiches“ ist die Rechtsfolge des Satzes 1 (Entscheidung nach freier Überzeugung), die Voraussetzungen des Satzes 1 (unbedeutend, unverhältnismäßige Schwierigkeiten) werden hier nicht zusätzlich verlangt, und `streitig` ist eine weitere Voraussetzung, die im Satz 2 selbst nicht steht.
    * @key p273/abs2/satz2 -/
def kleinanspruchFreiEntscheidbar (streitig : Bool) (begehrterBetragCent : Nat) : Ausgang :=
  if streitig && begehrterBetragCent ≤ kleinbetragsgrenzeCent then .besteht else .nichtGeregelt

/-! ## Glaubhaftmachung (§ 274) -/

/-- Die Beweismittel, mit denen glaubhaft gemacht werden kann. -/
inductive Bescheinigungsmittel where
  /-- Eine Urkunde. -/
  | urkunde
  /-- Ein Zeuge. -/
  | zeuge
  /-- Ein Sachverständiger. -/
  | sachverstaendiger
  /-- Ein Augenschein. -/
  | augenschein
  /-- Urkundliche Angaben von Zeugen und Sachverständigen (OGH RS0005284). -/
  | urkundlicheAngaben
  /-- Die uneidliche Vernehmung der Parteien. -/
  | parteienvernehmungUneidlich
  /-- Die eidliche Vernehmung der Parteien. -/
  | parteienvernehmungEidlich
  deriving DecidableEq, Repr

/-- Kann sich der Glaubhaftmachende des Beweismittels bedienen? Aller Beweismittel mit Ausnahme der eidlichen Vernehmung der Parteien (`ausgeschlossen`).
    * @key p274/abs1/satz1 -/
def alsBescheinigungsmittel : Bescheinigungsmittel → Ausgang
  | .parteienvernehmungEidlich => .ausgeschlossen
  | _ => .besteht

/-- Eignet sich die Beweisaufnahme zur Glaubhaftmachung? Nur wenn sie sich sofort ausführen lässt (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p274/abs1/satz2 -/
def fuerGlaubhaftmachungGeeignet (sofortAusfuehrbar : Bool) : Ausgang :=
  if sofortAusfuehrbar then .besteht else .ausgeschlossen

/-- Ist die Beweisaufnahme an die besonderen Vorschriften des Beweisverfahrens gebunden? Nicht, wenn sie dem Zweck der Glaubhaftmachung dient (`ausgeschlossen`); sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p274/abs2 -/
def anVerfahrensvorschriftenGebunden (zumZweckDerGlaubhaftmachung : Bool) : Ausgang :=
  if zumZweckDerGlaubhaftmachung then .ausgeschlossen else .nichtGeregelt

/-! ## Zurückweisung und Verweigerung der Beweisaufnahme (§ 275) -/

/-- Ist der angebotene Beweis ausdrücklich zurückzuweisen? Ja (`besteht`), wenn er dem Gericht unerheblich scheint (Wertung `scheintUnerheblich`: ja `besteht`, nein `nichtGeregelt`, offen `offen`); ohne Beweisanbot regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p275/abs1 -/
def beweisZurueckzuweisen (angeboten : Bool) (scheintUnerheblich : Wertung) : Ausgang :=
  if angeboten then Ausgang.ausWertung scheintUnerheblich else .nichtGeregelt

/-- Die Gründe, aus denen ein Beweisantrag abgelehnt wird. -/
inductive Ablehnungsgrund where
  /-- Das Beweisthema ist rechtlich unerheblich oder nicht beweisbedürftig. -/
  | unerheblichOderNichtBeweisbeduerftig
  /-- Es besteht ein Beweisthemen- oder Beweismittelverbot. -/
  | beweisverbot
  /-- Die Präklusionsfrist ist fruchtlos verstrichen. -/
  | praeklusion
  /-- Der Antrag wurde schuldhaft verspätet oder in offenbarer Verschleppungsabsicht gestellt. -/
  | verspaetetOderVerschleppung
  /-- Das Gericht ist vom Vorhandensein der zu beweisenden Tatsachen überzeugt. -/
  | vomVorhandenseinUeberzeugt
  /-- Das Gericht ist schon vom Gegenteil überzeugt oder hält den Beweis für unergiebig oder unglaubwürdig. -/
  | vorgreifendeBeweiswuerdigung
  deriving DecidableEq, Repr

/-- Ist die Ablehnung zulässig? Aus den ersten fünf Gründen ja (`besteht`), als vorgreifende Beweiswürdigung nicht (`ausgeschlossen`); die Ablehnung liegt nicht im freien Ermessen des Gerichts (RI0100225, Gericht zweiter Instanz).
    * @key p275/abs1 -/
def ablehnungZulaessig : Ablehnungsgrund → Ausgang
  | .vorgreifendeBeweiswuerdigung => .ausgeschlossen
  | _ => .besteht

/-- Kann das Gericht die Aufnahme angebotener Beweise verweigern? Auf Antrag oder von Amts wegen, wenn bei sorgfältiger Berücksichtigung aller Umstände kein vernünftiger Zweifel besteht, dass das Beweisanbot den Prozess verschleppen soll (Wertung `keinVernuenftigerZweifel`), und die Aufnahme die Erledigung erheblich verzögern würde (Wertung `erheblicheVerzoegerung`); beide müssen `ja` sein (ja `besteht`, nein `ausgeschlossen`, offen `offen`).
    * @key p275/abs2 -/
def aufnahmeVerweigerbar (keinVernuenftigerZweifel erheblicheVerzoegerung : Wertung) : Ausgang :=
  befugnis (Wertung.und keinVernuenftigerZweifel erheblicheVerzoegerung)

/-! ## Sätze -/

theorem zugestanden_beispiele :
    keinBeweisNoetig .vorbereitenderSchriftsatz true = .besteht ∧ keinBeweisNoetig .muendlicheVerhandlung true = .besteht ∧
    keinBeweisNoetig .protokollBeauftragterOderErsuchterRichter true = .besteht ∧ keinBeweisNoetig .anderer true = .nichtGeregelt ∧
    keinBeweisNoetig .muendlicheVerhandlung false = .nichtGeregelt := by
  decide

/-- Die Annahme des Geständnisses durch den Gegner ändert nichts. -/
theorem annahme_unabhaengig (g a b : Bool) : annahmeErforderlich g a = annahmeErforderlich g b := rfl

theorem gestaendnisfaehig_beispiele :
    gestaendnisfaehig .tatsache = .besteht ∧ gestaendnisfaehig .rechtlicheQualifikation = .ausgeschlossen ∧
    gestaendnisfaehig .einfacherRechtsbegriff = .besteht := by
  decide

theorem beweisthema_beispiele :
    beweisthemaVerboten true = .ausgeschlossen ∧ beweisthemaVerboten false = .nichtGeregelt ∧
    annahmeErforderlich true false = .ausgeschlossen ∧ annahmeErforderlich false true = .nichtGeregelt := by
  decide

theorem widerruf_beispiele :
    widerrufMoeglich true true = .besteht ∧ widerrufMoeglich true false = .nichtGeregelt ∧
    widerrufMoeglich false true = .nichtGeregelt ∧ widerrufMoeglich false false = .nichtGeregelt := by
  decide

theorem gestaendnis_wirksam_beispiele :
    gestaendnisBleibtWirksam true .ja = .besteht ∧ gestaendnisBleibtWirksam true .nein = .ausgeschlossen ∧
    gestaendnisBleibtWirksam true .offen = .offen ∧ gestaendnisBleibtWirksam false .nein = .nichtGeregelt := by
  decide

theorem gestaendnis_wirksam_monoton (z : Bool) : Monoton (fun w => gestaendnisBleibtWirksam z w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> (try cases y) <;> simp [gestaendnisBleibtWirksam, befugnis]

theorem ausser_gerichtlich_beispiele :
    ausserGerichtlichBeweisEntfaellt true .ja = .besteht ∧ ausserGerichtlichBeweisEntfaellt true .nein = .ausgeschlossen ∧
    ausserGerichtlichBeweisEntfaellt true .offen = .offen ∧ ausserGerichtlichBeweisEntfaellt false .ja = .nichtGeregelt := by
  decide

theorem ausser_gerichtlich_monoton (z : Bool) : Monoton (fun w => ausserGerichtlichBeweisEntfaellt z w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> (try cases y) <;> simp [ausserGerichtlichBeweisEntfaellt, befugnis]

theorem zugestanden_gericht_beispiele :
    alsZugestandenAnzusehen false .ja = .besteht ∧ alsZugestandenAnzusehen false .nein = .ausgeschlossen ∧
    alsZugestandenAnzusehen false .offen = .offen ∧ alsZugestandenAnzusehen true .ja = .nichtGeregelt := by
  decide

theorem zugestanden_gericht_monoton (z : Bool) : Monoton (fun w => alsZugestandenAnzusehen z w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> (try cases y) <;> simp [alsZugestandenAnzusehen, befugnis]

theorem unsubstantiiert_beispiele :
    unsubstantiiertesBestreiten true true .ja = .besteht ∧ unsubstantiiertesBestreiten true true .nein = .nichtGeregelt ∧
    unsubstantiiertesBestreiten true true .offen = .offen ∧ unsubstantiiertesBestreiten true false .ja = .nichtGeregelt ∧
    unsubstantiiertesBestreiten false true .ja = .nichtGeregelt := by
  decide

theorem unsubstantiiert_monoton (a b : Bool) : Monoton (fun w => unsubstantiiertesBestreiten a b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> (try cases y) <;> simp [unsubstantiiertesBestreiten, Ausgang.ausWertung]

theorem beweisbeduerftig_beispiele :
    beweisbeduerftig false false = .besteht ∧ beweisbeduerftig false true = .besteht ∧
    beweisbeduerftig true false = .ausgeschlossen ∧ beweisbeduerftig true true = .ausgeschlossen := by
  decide

/-- Das ausdrückliche Bestreiten ändert die Beweisbedürftigkeit nicht (OGH RS0039941). -/
theorem bestreiten_unerheblich (z a b : Bool) : beweisbeduerftig z a = beweisbeduerftig z b := rfl

theorem nichtwissen_beispiele :
    nichtwissenAlsZugestaendnis true .ja = .besteht ∧ nichtwissenAlsZugestaendnis true .nein = .ausgeschlossen ∧
    nichtwissenAlsZugestaendnis true .offen = .offen ∧ nichtwissenAlsZugestaendnis false .ja = .nichtGeregelt := by
  decide

theorem nichtwissen_monoton (z : Bool) : Monoton (fun w => nichtwissenAlsZugestaendnis z w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases z <;> (try cases y) <;> simp [nichtwissenAlsZugestaendnis, befugnis]

theorem offenkundig_beispiele :
    keinBeweisNoetigOffenkundig .allgemeinBekannt = .besteht ∧ keinBeweisNoetigOffenkundig .taeglicheErfahrung = .besteht ∧
    keinBeweisNoetigOffenkundig .zufaelligNurEinemRichter = .nichtGeregelt ∧ keinBeweisNoetigOffenkundig .erstNachRegistereinsicht = .offen ∧
    keinBeweisNoetigOffenkundig .ausAktenDesselbenGerichts = .nichtGeregelt := by
  decide

theorem offenkundig_ohne_behauptung :
    ohneBehauptungBeruecksichtigbar .ja = .besteht ∧ ohneBehauptungBeruecksichtigbar .nein = .nichtGeregelt ∧
    ohneBehauptungBeruecksichtigbar .offen = .offen ∧
    ohneBehauptungBeruecksichtigbar (offenkundigBeimGericht .allgemeinBekannt) = .besteht ∧
    ohneBehauptungBeruecksichtigbar (offenkundigBeimGericht .erstNachRegistereinsicht) = .offen ∧
    ohneBehauptungBeruecksichtigbar (offenkundigBeimGericht .ausAktenDesselbenGerichts) = .nichtGeregelt := by
  decide

theorem offenkundig_ohne_behauptung_monoton : Monoton ohneBehauptungBeruecksichtigbar :=
  AustrianLawLean.ZPO.Prozessfaehigkeit.ausWertung_monoton

theorem vermutung_beispiele :
    keinBeweisFuerVermutung .gesetzlich = .besteht ∧ keinBeweisFuerVermutung .anderes = .nichtGeregelt := by
  decide

theorem gegenbeweis_beispiele :
    gegenbeweisZulaessig .gesetzlich false = .besteht ∧ gegenbeweisZulaessig .gesetzlich true = .ausgeschlossen ∧
    gegenbeweisZulaessig .anderes false = .nichtGeregelt ∧ gegenbeweisZulaessig .anderes true = .nichtGeregelt := by
  decide

theorem parteivernehmung_beispiele :
    gegenbeweisDurchParteivernehmung .besteht = .besteht ∧ gegenbeweisDurchParteivernehmung .ausgeschlossen = .nichtGeregelt ∧
    gegenbeweisDurchParteivernehmung .nichtGeregelt = .nichtGeregelt ∧ gegenbeweisDurchParteivernehmung .offen = .offen ∧
    gegenbeweisDurchParteivernehmung (gegenbeweisZulaessig .gesetzlich true) = .nichtGeregelt := by
  decide

theorem rechtsquelle_beispiele :
    rechtsquelleBeweisbeduerftig .auslaendischesRecht .ja = .besteht ∧ rechtsquelleBeweisbeduerftig .auslaendischesRecht .nein = .ausgeschlossen ∧
    rechtsquelleBeweisbeduerftig .gewohnheitsrecht .offen = .offen ∧ rechtsquelleBeweisbeduerftig .privileg .ja = .besteht ∧
    rechtsquelleBeweisbeduerftig .statut .nein = .ausgeschlossen ∧ rechtsquelleBeweisbeduerftig .inlaendischesGesetz .ja = .nichtGeregelt := by
  decide

theorem rechtsquelle_monoton (q : Rechtsquelle) : Monoton (fun w => rechtsquelleBeweisbeduerftig q w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases q <;> (try cases y) <;> simp [rechtsquelleBeweisbeduerftig, befugnis]

theorem ermittlung_beispiele :
    beschraenktAufBeweisanbote true = .ausgeschlossen ∧ beschraenktAufBeweisanbote false = .nichtGeregelt ∧
    ermittlungVonAmtsWegen true = .besteht ∧ ermittlungVonAmtsWegen false = .nichtGeregelt ∧
    ermittlungspflichtBeiAnhaltspunkt true = .besteht ∧ ermittlungspflichtBeiAnhaltspunkt false = .nichtGeregelt := by
  decide

theorem justizminister_beispiele :
    justizministerAnrufbar .ja = .besteht ∧ justizministerAnrufbar .nein = .ausgeschlossen ∧ justizministerAnrufbar .offen = .offen := by
  decide

theorem wahrheit_beispiele :
    fuerWahrZuHalten false .ja = .besteht ∧ fuerWahrZuHalten false .nein = .ausgeschlossen ∧
    fuerWahrZuHalten false .offen = .offen ∧ fuerWahrZuHalten true .ja = .nichtGeregelt := by
  decide

theorem wahrheit_monoton (b : Bool) : Monoton (fun w => fuerWahrZuHalten b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [fuerWahrZuHalten, befugnis]

theorem weigerung_beispiele :
    weigerungWuerdigbar true true = .besteht ∧ weigerungWuerdigbar true false = .nichtGeregelt ∧
    weigerungWuerdigbar false true = .nichtGeregelt ∧ weigerungWuerdigbar false false = .nichtGeregelt := by
  decide

theorem begruendung_beispiele :
    begruendungGenuegt true = .besteht ∧ begruendungGenuegt false = .ausgeschlossen := by
  decide

theorem festsetzung_beispiele :
    betragFreiFestsetzbar true .ja = .besteht ∧ betragFreiFestsetzbar true .nein = .ausgeschlossen ∧
    betragFreiFestsetzbar true .offen = .offen ∧ betragFreiFestsetzbar false .ja = .ausgeschlossen ∧
    betragFreiFestsetzbar false .offen = .ausgeschlossen := by
  decide

theorem festsetzung_monoton (b : Bool) : Monoton (fun w => betragFreiFestsetzbar b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [betragFreiFestsetzbar, befugnis]

theorem eid_beispiele :
    eidlicheVernehmungVorFestsetzung .besteht = .besteht ∧ eidlicheVernehmungVorFestsetzung .offen = .offen ∧
    eidlicheVernehmungVorFestsetzung .ausgeschlossen = .nichtGeregelt ∧ eidlicheVernehmungVorFestsetzung .nichtGeregelt = .nichtGeregelt ∧
    eidlicheVernehmungVorFestsetzung (betragFreiFestsetzbar true .ja) = .besteht := by
  decide

theorem einzelanspruch_beispiele :
    einzelanspruchFreiEntscheidbar true true .ja .ja = .besteht ∧ einzelanspruchFreiEntscheidbar true true .ja .nein = .ausgeschlossen ∧
    einzelanspruchFreiEntscheidbar true true .nein .offen = .ausgeschlossen ∧ einzelanspruchFreiEntscheidbar true true .ja .offen = .offen ∧
    einzelanspruchFreiEntscheidbar false true .ja .ja = .nichtGeregelt ∧ einzelanspruchFreiEntscheidbar true false .ja .ja = .nichtGeregelt := by
  decide

theorem einzelanspruch_monoton (a b : Bool) (v : Wertung) : Monoton (fun w => einzelanspruchFreiEntscheidbar a b w v) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> cases v <;> (try cases y) <;> simp [einzelanspruchFreiEntscheidbar, befugnis, Wertung.und]

theorem kleinanspruch_grenzen :
    kleinanspruchFreiEntscheidbar true 100000 = .besteht ∧ kleinanspruchFreiEntscheidbar true 100001 = .nichtGeregelt ∧
    kleinanspruchFreiEntscheidbar true 0 = .besteht ∧ kleinanspruchFreiEntscheidbar false 100000 = .nichtGeregelt := by
  decide

theorem mittel_beispiele :
    alsBescheinigungsmittel .urkunde = .besteht ∧ alsBescheinigungsmittel .zeuge = .besteht ∧ alsBescheinigungsmittel .sachverstaendiger = .besteht ∧
    alsBescheinigungsmittel .augenschein = .besteht ∧ alsBescheinigungsmittel .urkundlicheAngaben = .besteht ∧
    alsBescheinigungsmittel .parteienvernehmungUneidlich = .besteht ∧ alsBescheinigungsmittel .parteienvernehmungEidlich = .ausgeschlossen := by
  decide

theorem glaubhaft_beispiele :
    fuerGlaubhaftmachungGeeignet true = .besteht ∧ fuerGlaubhaftmachungGeeignet false = .ausgeschlossen := by
  decide

theorem gebunden_beispiele :
    anVerfahrensvorschriftenGebunden true = .ausgeschlossen ∧ anVerfahrensvorschriftenGebunden false = .nichtGeregelt := by
  decide

theorem zurueckweisung_beispiele :
    beweisZurueckzuweisen true .ja = .besteht ∧ beweisZurueckzuweisen true .nein = .nichtGeregelt ∧
    beweisZurueckzuweisen true .offen = .offen ∧ beweisZurueckzuweisen false .ja = .nichtGeregelt := by
  decide

theorem zurueckweisung_monoton (b : Bool) : Monoton (fun w => beweisZurueckzuweisen b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [beweisZurueckzuweisen, Ausgang.ausWertung]

theorem ablehnung_beispiele :
    ablehnungZulaessig .unerheblichOderNichtBeweisbeduerftig = .besteht ∧ ablehnungZulaessig .beweisverbot = .besteht ∧
    ablehnungZulaessig .praeklusion = .besteht ∧ ablehnungZulaessig .verspaetetOderVerschleppung = .besteht ∧
    ablehnungZulaessig .vomVorhandenseinUeberzeugt = .besteht ∧ ablehnungZulaessig .vorgreifendeBeweiswuerdigung = .ausgeschlossen := by
  decide

theorem verweigerung_beispiele :
    aufnahmeVerweigerbar .ja .ja = .besteht ∧ aufnahmeVerweigerbar .ja .nein = .ausgeschlossen ∧
    aufnahmeVerweigerbar .nein .ja = .ausgeschlossen ∧ aufnahmeVerweigerbar .ja .offen = .offen ∧
    aufnahmeVerweigerbar .nein .offen = .ausgeschlossen := by
  decide

theorem verweigerung_monoton (v : Wertung) : Monoton (fun w => aufnahmeVerweigerbar w v) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases v <;> (try cases y) <;> simp [aufnahmeVerweigerbar, befugnis, Wertung.und]

end AustrianLawLean.ZPO.Beweisregeln266
