import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Kostenentscheidung48
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Teilurteil, Zwischenurteil, Verzichts- und Anerkenntnisurteil (§§ 391, 392, 393, 393a, 394, 395 ZPO)

Das Modul erfasst die Urteile, die den Rechtsstreit nur teilweise oder nur vorab erledigen, und die Urteile auf Grund einer Erklärung der Partei: das Teilurteil bei reifem Anspruch oder Anspruchsteil, bei Klage und Widerklage und bei prozessualer Gegenforderung (§ 391), seine Selbständigkeit in Rechtsmittel und Exekution (§ 392), das Zwischenurteil über den Grund und über ein Rechtsverhältnis (§ 393) und über die Verjährung (§ 393a), das Verzichtsurteil (§ 394) und das Anerkenntnisurteil (§ 395). Wo der Text einen unbestimmten Begriff nennt („zur Endentscheidung reif“), ist er eine Wertung der Eingabe; Schweigen ist ‚nicht geregelt‘, nie ‚verneint‘. Die Rechtssätze des Obersten Gerichtshofs, die das Gesetz ergänzen, stehen als eigene Definitionen mit dem Vermerk „Keine Stelle des Gesetzes“.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 391 (`NOR12020527`), § 392 (`NOR12020528`), § 393 (`NOR40124566`), § 393a (`NOR40124579`), § 394 (`NOR40030252`), § 395 (`NOR40030253`).

Zitate:
* **§ 391 ZPO:**
  * § 391 Abs 1: „Sind einzelne von mehreren in derselben Klage geltend gemachten Ansprüchen oder ist ein Teil eines Anspruches durch ausdrückliche Anerkennung von Seiten des Beklagten außer Streit gestellt oder zur Endentscheidung reif, so kann das Gericht in Ansehung dieses Anspruches oder des Teiles sofort zum Schluß der Verhandlung und zur Urteilsfällung schreiten (Teilurteil).“
  * § 391 Abs 2: „Ein Theilurteil kann auch erlassen werden, wenn bei erhobener Widerklage nur die Klage oder Widerklage zur Endentscheidung reif ist.“
  * § 391 Abs 3 Satz 1: „Hat der Beklagte mittels Einrede eine Gegenforderung geltend gemacht, welche mit der in der Klage geltend gemachten Forderung nicht im rechtlichen Zusammenhange steht, so kann, wenn nur die Verhandlung über den Klagsanspruch zur Entscheidung reif ist, über denselben durch Theilurtheil erkannt werden.“
  * § 391 Abs 3 Satz 2: „Die Verhandlung über die Gegenforderung ist ohne Unterbrechung fortzusetzen.“
* **§ 392 ZPO:**
  * § 392 Abs 1: „Jedes Theilurtheil ist in Betreff der Rechtsmittel und der Execution als ein selbständiges Urtheil zu betrachten.“
  * § 392 Abs 2 Satz 1: „Die Bestimmungen des §.“
  * § 392 Abs 2 Satz 2: „52, Absatz 2 gelten auch in Ansehung der Nebengebüren des Anspruches oder Theilanspruches, über welche mittels Theilurtheils erkannt wurde.“
* **§ 393 ZPO:**
  * § 393 Abs 1: „Wenn in einem Rechtsstreite ein Anspruch nach Grund und Betrag streitig und die Verhandlung zunächst bloß in Ansehung des Grundes zur Entscheidung reif ist, kann das Gericht vorab über den Grund des Anspruches durch Urtheil entscheiden (Zwischenurtheil), auch wenn noch strittig ist, ob der Anspruch überhaupt mit irgendeinem Betrag zu Recht besteht.“
  * § 393 Abs 2 Satz 1: „Ferner kann durch ein der Entscheidung der Hauptsache vorausgehendes Zwischenurtheil im Falle der §§.“
  * § 393 Abs 2 Satz 2: „236 und 259 über das Bestehen oder Nichtbestehen eines Rechtsverhältnisses oder Rechtes entschieden werden, sobald die Verhandlung über den Feststellungsantrag zur Entscheidung reif ist.“
  * § 393 Abs 3 Satz 1: „Die im Sinne der beiden ersten Absätze erlassenen Urtheile sind in Betreff der Rechtsmittel als Endurtheile anzusehen.“
  * § 393 Abs 3 Satz 2: „Durch die Erhebung der Berufung oder Revision gegen ein gemäß Absatz 1 erlassenes Zwischenurtheil wird die weitere Verhandlung über die Klage bis zum Eintritte der Rechtskraft des erlassenen Zwischenurtheiles gehemmt.“
  * § 393 Abs 3 Satz 3: „In allen anderen Fällen nimmt ungeachtet der Berufung oder Revision gegen das Zwischenurtheil die Verhandlung der Hauptsache ihren Fortgang.“
  * § 393 Abs 3 Satz 4: „Das Gericht kann jedoch, wenn ein für die Entscheidung der Hauptsache wesentliches Rechtsverhältnis oder Recht für nicht begründet erkannt wurde, anordnen, dass die weitere Verhandlung über die Klage bis zum Eintritte der Rechtskraft des erlassenen Zwischenurtheiles auszusetzen sei.“
  * § 393 Abs 3 Satz 5: „Diese Anordnung kann durch ein Rechtsmittel nicht angefochten werden.“
  * § 393 Abs 4: „In Ansehung der Kosten hat die Vorschrift des § 52 Abs. 4 sinngemäße Anwendung zu finden.“
* **§ 393a ZPO:**
  * § 393a Satz 1: „Wenn in einem Rechtsstreit der Einwand der Verjährung des geltend gemachten Anspruchs erhoben wird, kann das Gericht von Amts wegen oder auf Antrag über diesen Einwand gesondert mit Urteil entscheiden, soweit die Klage nicht aus diesem Grund abzuweisen ist.“
  * § 393a Satz 2: „§ 393 Abs. 3 erster und zweiter Satz sind sinngemäß anzuwenden.“
* **§ 394 ZPO:**
  * § 394 Abs 1: „Verzichtet der Kläger bei bei der mündlichen Streitverhandlung auf den geltend gemachten Anspruch, so ist die Klage auf Antrag des Beklagten auf Grund des Verzichtes durch Urtheil abzuweisen.“
  * § 394 Abs 2: „Bezieht sich der Verzicht nur auf einen von mehreren in der Klage geltend gemachten Ansprüchen oder auf einen Theil eines Anspruches, so kann auf Grund des Verzichtes auf Antrag ein Theilurtheil erlassen werden.“
* **§ 395 ZPO:**
  * § 395: „Wenn der Beklagte den gegen ihn erhobenen Anspruch bei der mündlichen Streitverhandlung ganz oder zum Theile anerkennt, so ist auf Antrag des Klägers dem Anerkenntnis gemäß durch Urtheil zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 391 (230 Treffer), § 392 (10 Treffer), § 393 (140 Treffer), § 393a (6 Treffer), § 394 (5 Treffer), § 395 (74 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 391, OGH **RS0006058** (`ECLI:AT:OGH0002:1981:RS0006058`, 3Ob552/81; 3Ob675/82; 2Ob674/84; 2Ob603/84 (2Ob604/84); 2Ob680/85; 1Ob714/86; 1Ob547/87; 8Ob539/88; 1Ob516/90; 8Ob519/93; 3Ob42/98t; 6Ob178/03z; 6Ob33/04b; 9Ob137/06x; 3Ob169/06h; 1Ob155/08p; 5Ob254/09b; 1Ob170/16f; 5Ob46/21g; 2Ob20/23i; 8Ob27/23p; 1Ob95/24p; 2Ob98/26i; 2026-07-28): »Im Außerstreitverfahren ist die einredeweise Geltendmachung von (nicht in diesem Verfahren zu entscheidenden) Gegenforderungen unzulässig, weil eine dem § 391 Abs 3 ZPO entsprechende Bestimmung fehlt.« Einordnung: Im Außerstreitverfahren ist die einredeweise Geltendmachung von Gegenforderungen unzulässig, weil eine dem Abs 3 entsprechende Bestimmung fehlt; modelliert in `einredeweiseGegenforderung`.
* § 391, OGH **RS0033824** (`ECLI:AT:OGH0002:1977:RS0033824`, 1Ob621/77; 8Ob616/87; 8ObA293/99t; 3Ob49/99y; 7Ob301/01t; 1Ob53/26i; 2026-06-24): »Wurde die Aufrechnungserklärung durch außerprozessuale Erklärung vorgenommen, dann hat das Gericht nur über die Berechtigung des Klagebegehrens selbst zu erkennen, dabei aber zu berücksichtigen, ob und inwieweit die Klagsforderung bei Schluß der mündlichen Verhandlung (§ 406 ZPO) durch Aufrechnung getilgt ist. Gelingt dem Beklagten dieser Beweis, so wird das Klagebegehren (ganz oder teilweise) abgewiesen, nicht anders, als wenn der Beklagte (gänzliche oder teilweise) Bezahlung der eingeklagten Forderung zu behaupten und auch nachzuweisen imstande gewesen wäre. Für eine Entscheidung über die (durch privatrechtliche Aufrechnung konsumierte) Gegenforderung bleibt kein Raum und damit auch nicht für die Fällung eines Teilurteiles im Sinne des § 391 ZPO.« Einordnung: Bei außerprozessualer Aufrechnungserklärung hat das Gericht nur über das Klagebegehren zu erkennen und dabei die schon eingetretene Tilgung zu berücksichtigen; § 391 Abs 3 betrifft nur die Einrede im Prozess; modelliert in `teilurteilBeiGegenforderung`.
* § 391, OGH **RS0034059** (`ECLI:AT:OGH0002:1972:RS0034059`, 2Ob68/72; 2Ob13/75; 3Ob286/75; 3Ob534/76; 3Ob525/77 (3Ob526/77); 6Ob510/78; 5Ob668/79; 5Ob762/81; 4Ob149/28; 7Ob690/86; 8Ob535/90; 9Ob335/97y; 8ObA182/97s; 8Ob111/00g; 6Ob126/04d; 5Ob50/07z; 6Ob208/14b; 8ObA45/16z; 4Ob209/17i; 7Ob246/18d; 1Ob53/26i; 6Ob90/26t; 2026-09-29): »Eine zur Aufrechnung herangezogene Gegenforderung muss ziffernmäßig bestimmt angegeben werden.« Einordnung: Eine zur Aufrechnung herangezogene Gegenforderung muss ziffernmäßig bestimmt angegeben werden; modelliert in `gegenforderungBestimmtGenug`.
* § 391, OGH **RS0037570** (`ECLI:AT:OGH0002:1991:RS0037570`, 1Ob617/91; 3Ob543/95; 3Ob280/01z; 3Ob246/02a; 3Ob30/04i; 7Ob54/14p; 4Ob42/15b; 3Ob64/15f; 2Ob71/26v; 2026-05-19): »Eine aus mehreren Gegenforderungen abgeleitete pauschale Aufrechnungseinrede widerstreitet dem Bestimmtheitsgebot.« Einordnung: Eine aus mehreren Gegenforderungen abgeleitete pauschale Aufrechnungseinrede widerspricht dem Bestimmtheitsgebot; modelliert in `gegenforderungBestimmtGenug`.
* § 391, OGH **RS0040779** (`ECLI:AT:OGH0002:1959:RS0040779`, 6Ob311/59; 3Ob149/65; 1Ob122/97s; 5Ob50/07z; 7Ob254/07i; 10Ob2/23a; 6Ob136/23b; 8Ob135/24x; 1Ob53/26i; 2026-06-24): »Die prozessuale Aufrechnungseinrede hat die Geltendmachung einer aufrechenbaren, aber noch nicht aufgerechneten Gegenforderung, mit der erst im Urteil aufgerechnet werden soll, zum Gegenstand. Von einer aufrechenbaren Gegenforderung kann nicht gesprochen werden, wenn diese nicht einmal ziffernmäßig angegeben wurde.« Einordnung: Die prozessuale Aufrechnungseinrede macht eine aufrechenbare, noch nicht aufgerechnete Gegenforderung geltend, mit der erst im Urteil aufgerechnet werden soll; sie unterscheidet sich von der außerprozessualen Aufrechnung; modelliert in `gegenforderungBestimmtGenug`.
* § 391, OGH **RS0040784** (`ECLI:AT:OGH0002:1983:RS0040784`, 7Ob525/83; 5Ob112/02k; 9Ob4/09t; 1Ob210/14k; 3Ob70/26d; 2026-06-23): »Hauptbegehren und Eventualbegehren sind als mehrere in derselben Klage geltend gemachte Ansprüche im Sinne des § 391 Abs 1 ZPO anzusehen. Es ist deshalb auch in der Lehre anerkannt, dass das Berufungsgericht ein Teilurteil fällen kann, wenn das Hauptbegehren spruchreif, das Eventualbegehren aber noch nicht.« Einordnung: Hauptbegehren und Eventualbegehren gelten als mehrere in derselben Klage geltend gemachte Ansprüche im Sinn des Abs 1; modelliert in `Gegenstand391`.
* § 391, OGH **RS0040843** (`ECLI:AT:OGH0002:1986:RS0040843`, 5Ob535/86; 1Ob711/80; 5Ob254/09b; 2Ob98/26i; 2026-07-28): »Prozessual unzulässige Aufrechnungseinreden sind zurückzuweisen (Fasching, Lehrbuch und Handbuch RdZ 1293).« Einordnung: Prozessual unzulässige Aufrechnungseinreden sind zurückzuweisen; die Zurückweisung der Einrede ist eine Folge, die das Modul nicht abbildet; nicht modelliert.
* § 391, OGH **RS0040941** (`ECLI:AT:OGH0002:1956:RS0040941`, 4Ob195/55; 1Ob5/68; 6Ob37/69; 8Ob167/70; 1Ob15/73; 2Ob72/73; 4Ob39/74; 8Ob194/74; 3Ob629/82; 7Ob7/85; 4Ob1513/87; 2Ob25/89 (2Ob26/89); 9ObA343/89; 7Ob2027/96f; 7Ob304/04p; 4Ob87/07h; 2Ob77/07y; 8Ob40/24a; 8Ob9/26w; 2026-04-22): »Über den Bestand der Gegenforderung ist nur bis zur Höhe der aufzurechnenden Hauptforderung zu entscheiden.« Einordnung: Über den Bestand der Gegenforderung ist nur bis zur Höhe der aufzurechnenden Hauptforderung zu entscheiden; modelliert in `entscheidungsgrenzeGegenforderung`.
* § 391, OGH **RS0040990** (`ECLI:AT:OGH0002:1977:RS0040990`, 7Ob686/77; 7Ob739/81; 5Ob261/02x; 5Ob242/02b; 1Ob178/04i; 6Ob187/05a; 6Ob163/05x; 7Ob176/06t; 6Ob141/11w; 7Ob169/14z; 7Ob117/15d; 4Ob96/20a; 6Ob64/22p; 2Ob149/23k; 7Ob47/25z; 1Ob93/25w; 7Ob15/26w; 2026-04-15): »Die Fällung eines Zwischenurteiles über Teilansprüche ist unter der Voraussetzung zulässig, dass sämtliche anspruchsbegründenden und anspruchsvernichtenden Umstände bezüglich dieser Teile geprüft worden sind.« Einordnung: Ein Zwischenurteil über Teilansprüche ist zulässig, wenn sämtliche anspruchsbegründenden und anspruchsvernichtenden Umstände bezüglich dieser Teile geprüft sind; modelliert in `zwischenurteilBeiTeilanspruch`.
* § 392, OGH **RS0040950** (`ECLI:AT:OGH0002:1992:RS0040950`, 1Ob640/92; 4Ob178/14a; 2015-02-17): »Daß ein Streitwert ursprünglich höher lag und durch die Fällung zweier Teilurteile unter die Grenze des § 501 ZPO sank, kann nicht dazu führen, den ursprünglichen Gesamtstreitwert als maßgeblich zu erachten.« Einordnung: Sank der Streitwert durch zwei Teilurteile unter die Rechtsmittelgrenze, ist nicht der ursprüngliche Gesamtstreitwert maßgebend; modelliert in `massgeblicherStreitwert`, `imBagatellbereich`.
* § 392, OGH **RS0040954** (`ECLI:AT:OGH0002:1981:RS0040954`, 5Ob709/80; 2Ob145/83; 1Ob640/92; 2Ob15/93 (2Ob16/93); 6Ob164/01p; 2001-07-05): »Gegen ein bestätigendes Teilurteil, dessen Streitgegenstand nicht« […] »übersteigt, ist die Revision unzulässig, auch wenn die Gesamtforderung« […] (Schillingbeträge hier ausgelassen) Einordnung: Betrifft die Revisionsgrenze bei bestätigenden Teilurteilen in Schilling; der Betrag ist nicht übertragen (die Grenze regelt § 502 ZPO, außerhalb des Pakets); der Gedanke der Streitwertberechnung steckt in `massgeblicherStreitwert`; nicht modelliert.
* § 392, OGH **RS0040956** (`ECLI:AT:OGH0002:1986:RS0040956`, 6Ob531/85 (6Ob532/85); 2Ob1108/94; 10Ob33/15y; 9Ob39/17a; 7Ob132/18i; 4Ob188/25p; 3Ob48/26v; 1Ob59/26x; 2026-05-27): »Die in einem Teilurteil getroffenen Tatsachenfeststellungen oder ausgesprochenen Rechtsansichten können für sich allein, mögen sie auch für das Teilurteil maßgeblich gewesen sein, keine für das weitere Verfahren bindende Wirkungen haben.« Einordnung: Tatsachenfeststellungen und Rechtsansichten im Teilurteil binden für sich allein das weitere Verfahren nicht; modelliert in `bindungFuerWeiteresVerfahren`.
* § 392, OGH **RS0041003** (`ECLI:AT:OGH0002:1958:RS0041003`, 2Ob13/58; 1958-05-07): »Zur berufungsgerichtlichen Teilurteilsfällung über den Klagsanspruch im Fall einer Prozeßaufrechnung.« Einordnung: Betrifft die Teilurteilsfällung des Berufungsgerichts bei Prozessaufrechnung; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 392, OGH **RS0109614** (`ECLI:AT:OGH0002:1998:RS0109614`, 6Ob361/97z; 10Ob205/01x; 7Ob6/04i; 7Ob254/07i; 3Ob82/08t; 4Ob72/11h; 5Ob90/21b; 2021-11-30): »Bei einem Zahlungsbegehren tritt die Tilgungswirkung der Eventualaufrechnung erst mit der Rechtskraft der Entscheidung ein. Wenn daher in einer Entscheidung über zwei verbundene Rechtssachen sowohl über die Gegenforderung als auch über die idente Widerklageforderung entschieden wird, kann bei Beurteilung des Widerklagebegehrens noch nicht über die Tilgungswirkung der Gegenforderung abgesprochen werden, weil diese Wirkung erst mit Rechtskraft der gerichtlichen Entscheidung eintritt.« Einordnung: Bei der Eventualaufrechnung tritt die Tilgung erst mit der Rechtskraft ein; das ist materielles Aufrechnungsrecht und liegt außerhalb des Moduls; nicht modelliert.
* § 392, OGH **RS0109746** (`ECLI:AT:OGH0002:1998:RS0109746`, 1Ob82/98k; 3Ob6/11w; 1Ob226/15i; 2015-11-24): »Eine streitanhängige Leistungsklage über die Gegenforderung hindert nicht deren Geltendmachung mittels prozessualer Aufrechnungseinrede in einem anderen Verfahren.« Einordnung: Eine streitanhängige Leistungsklage über die Gegenforderung hindert deren Geltendmachung durch prozessuale Aufrechnungseinrede nicht; Prozesshindernisse der Gegenforderung sind nicht modelliert; nicht modelliert.
* § 392, OGH **RS0129939** (`ECLI:AT:OGH0002:2014:RS0129939`, 1Ob193/14k; 2014-10-22): »Auch für die mittels Aufrechnungseinrede geltend gemachte Gegenforderung müssen die Prozessvoraussetzungen vorliegen und die Prozesshindernisse (rechtskräftig entschiedene Sache, Klagsrücknahme mit Anspruchsverzicht) fehlen (so auch schon 3 Ob 26/98i).« Einordnung: Auch für die durch Einrede geltend gemachte Gegenforderung müssen die Prozessvoraussetzungen vorliegen und Prozesshindernisse fehlen; nicht modelliert (Prozessvoraussetzungen der Gegenforderung); nicht modelliert.
* § 392, OLG Wien (zweite Instanz, Rechtssatz RW0000187; nicht OGH) **RW0000187** (`ECLI:AT:OLG0009:1995:RW0000187`, 7Ra101/96s; 1995-09-27): »Unzulässigkeit des Teilurteiles, wenn nur über einen Teilanspruch entschieden wurde, wiewohl die übrigen - der Höhe nach unstrittigen Ansprüche - auf demselben Rechtsgrund (berechtigter Austritt) beruhen.« Einordnung: Landesgerichts-Rechtssatz (Arbeitsrecht) zur Unzulässigkeit eines Teilurteils bei gleichem Rechtsgrund; die Reife ist als Wertung Eingabe, der Rechtssatz fügt keine Regel hinzu; nicht modelliert.
* § 393, OGH **RS0035896** (`ECLI:AT:OGH0002:1950:RS0035896`, 2Ob367/50; 6Ob281/64; 2Ob187/67; 4Ob513/72; 5Ob136/72; 7Ob644/76; 7Ob811/76; 7Ob802/76 (7Ob803/76-7Ob807/76); 6Ob789/77 (6Ob790/77-6Ob798/77); 7Ob775/79; 7Ob585/82; 1Ob805/82; 8Ob79/85; 8Ob30/86; 1Ob627/91; 1Ob601/92; 1Ob614/95; 3Ob126/95; 9ObA290/98g; 7Ob272/99x; 9ObA101/00v; 8Ob67/03s; 9Ob62/03p; 8Ob68/03p; 9Ob63/03k; 3Ob128/03z; 7Ob259/04w; 8ObS7/06x; 1Ob19/10s; 3Ob162/12p; 2Ob6/13s; 9Ob27/13f; 2Ob243/13v; 1Ob52/15a; 3Ob103/20y; 3Ob216/22v; 1Ob200/23b; 10ObS73/24v; 1Ob59/25w; 7Ob153/25p; 2026-02-25): »Bei Bestätigung eines stattgebenden Zwischenurteiles ist über die Kosten des Rechtsmittelverfahrens nicht zu entscheiden.« Einordnung: Bei Bestätigung eines stattgebenden Zwischenurteils ist über die Kosten des Rechtsmittelverfahrens nicht zu entscheiden; modelliert in `kostenDesRechtsmittelverfahrens`.
* § 393, OGH **RS0040743** (`ECLI:AT:OGH0002:1954:RS0040743`, 3Ob336/54 (3Ob337/54); 3Ob505/57; 1Ob411/53; 2Ob107/57; 2Ob312/58; 1Ob241/60; 6Ob187/61; 5Ob8/66; 4Ob15/69; 4Ob13/72; 1Ob65/75; 7Ob802/76 (7Ob803/76-7Ob807/76); 4Ob552/78 (4Ob553/78); 6Ob553/90; 1Ob8/90; 5Ob261/02x; 5Ob242/02b; 1Ob178/04i; 2Ob144/09d; 5Ob212/10b; 2Ob58/15s; 7Ob165/16i; 4Ob123/17t; 1Ob166/24d; 7Ob108/25w; 3Ob68/26k; 2026-07-20): »Die Einschränkung auf den Grund des Anspruches bedeutet nicht, dass nur über einzelne Voraussetzungen des Klagsanspruches wie etwa über das Verschulden, zu erkennen ist und dass weitere Voraussetzungen grundsätzlicher Art noch im Verfahren, das über die Höhe des Anspruches anzuführen ist, nicht zu behandeln wären. In das Verfahren über den Grund des Anspruches sind vielmehr sämtliche das Bestehen des Anspruches betreffende Behauptungen der Parteien verwiesen. Dies bezieht sich nicht nur auf das Klagsvorbringen, sondern auch auf die Einwendungen der beklagten Partei. Um den Eintritt der rechtskräftigen Feststellung des aufrechten Bestandes der Schadenersatzforderung zu verhindern, muss die beklagte Partei noch vor dem Schluss der Verhandlung erster Instanz, die den Grund des Anspruches betrifft, sämtliche Einwendungen dazu vorbringen.« Einordnung: Die Einschränkung auf den Grund bedeutet nicht, dass nur über einzelne Voraussetzungen zu erkennen wäre; modelliert in `gehoertZumGrund`.
* § 393, OGH **RS0040918** (`ECLI:AT:OGH0002:1964:RS0040918`, 8Ob29/64; 1Ob250/67; 2Ob320/69; 8Ob213/71; 2Ob114/71; 2Ob96/72; 2Ob72/72 (2Ob75/72); 2Ob186/72; 2Ob236/72; 2Ob28/73; 2Ob35/73; 2Ob167/73; 2Ob143/74; 6Ob211/74; 2Ob221/75; 2Ob86/77 (2Ob87/77); 6Ob673/77; 7Ob621/79; 3Ob538/78 (3Ob539/78); 4Ob139/79; 2Ob175/80; 2Ob249/80; 2Ob18/83; 5Ob600/83; 2Ob7/86; 2Ob598/86; 2Ob26/87; 7Ob507/88; 2Ob70/88; 7Ob548/89; 2Ob78/90 (2Ob1070/90); 10Ob527/94 (10Ob1555/94); 9ObA290/98g; 7Ob1/99v; 10ObS227/00f; 6Ob187/05a; 7Ob45/06b; 8Ob70/08i; 2Ob157/09s; 2Ob144/09d; 6Ob224/12b; 2Ob212/13k; 5Ob23/15s; 2Ob186/15i; 1Ob169/18m; 6Ob199/18k; 7Ob46/19v; 1Ob112/18d; 5Ob112/19k; 4Ob96/20a; 5Ob177/20w; 2Ob6/22d; 1Ob125/22x; 1Ob103/22m; 1Ob66/24y; 1Ob157/24f; 2Ob66/24f; 5Ob225/24k; 1Ob36/26i; 17Ob8/26i; 2026-07-06): »Ein prozessualer Verstoß durch Fällung eines Zwischenurteils muss ausdrücklich gerügt werden, um im Prüfungsverfahren Beachtung finden zu können. Von Amts wegen ist darauf nicht Bedacht zu nehmen.« Einordnung: Der Verstoß durch Fällung eines Zwischenurteils muss ausdrücklich gerügt werden, von Amts wegen ist darauf nicht Bedacht zu nehmen; modelliert in `verstossNurBeiRuegeBeachtlich`.
* § 393, OGH **RS0040935** (`ECLI:AT:OGH0002:1937:RS0040935`, 3Ob853/37; 7Ob300/65; 2Ob198/66; 2Ob157/68; 8Ob272/68; 8Ob20/71; 2Ob106/72 (2Ob107/72; 2Ob108/72); 2Ob72/72 (2Ob75/72); 2Ob28/73; 2Ob35/73; 2Ob71/73; 2Ob137/73; 2Ob143/74; 2Ob221/75; 8Ob109/76 (8Ob110/76); 8Ob83/82; 14Ob108/86; 2Ob598/86; 1Ob42/86; 4Ob2017/96p; 2Ob2356/96a; 6Ob236/00z; 5Ob242/02b; 6Ob54/04s; 1Ob270/04v; 7Ob176/06t; 8Ob70/08i; 6Ob215/08y; 5Ob212/10b; 2Ob112/10z; 7Ob171/11i; 2Ob17/12g; 7Ob169/14z; 7Ob153/14x; 7Ob165/16i; 4Ob123/17t; 7Ob207/17t; 2Ob209/17z; 2Ob237/18v; 2Ob6/20a; 6Ob64/22p; 1Ob188/23p; 7Ob51/25p; 1Ob166/24d; 7Ob47/25z; 7Ob108/25w; 3Ob68/26k; 2026-07-20): »Ein Zwischenurteil ist erst dann zu fällen, wenn alle dem Grund des Anspruches entgegenstehenden Einwendungen, wozu auch geltend gemachte Gegenforderungen gehören, erledigt sind.« Einordnung: Ein Zwischenurteil ist erst zu fällen, wenn alle dem Grund entgegenstehenden Einwendungen, auch Gegenforderungen, erledigt sind; modelliert in `gehoertZumGrund`.
* § 393, OGH **RS0041025** (`ECLI:AT:OGH0002:1973:RS0041025`, 2Ob35/73; 5Ob2/75; 8Ob205/79; 8Ob275/82; 8Ob224/83; 1Ob557/84; 1Ob687/84; 8Ob6/85; 8Ob10/86; 8Ob535/86; 3Ob1530/86; 2Ob1/87; 2Ob158/88; 2Ob1060/89; 2Ob138/89; 2Ob78/90 (2Ob1070/90); 9ObA158/92; 1Ob9/05p; 3Ob173/05w; 9ObA124/06k; 3Ob223/07a; 6Ob20/12b; 2Ob66/18x; 6Ob25/26h; 2Ob72/26s; 6Ob25/26h; 2026-08-12): »Für ein Zwischenurteil über den Grund des Anspruches ist der Wert des Streitgegenstandes im Zeitpunkt der Entscheidung des Berufungsgerichtes maßgebend (Fasching IV 281, ZBl 1936,401).« Einordnung: Für ein Zwischenurteil über den Grund ist der Wert des Streitgegenstands im Zeitpunkt der Berufungsentscheidung maßgebend; Wertberechnung für das Rechtsmittel, nicht modelliert; nicht modelliert.
* § 393, OGH **RS0102003** (`ECLI:AT:OGH0002:1996:RS0102003`, 4Ob2040/96w; 4Ob2017/96p; 4Ob180/97t; 5Ob444/97y; 1Ob378/98i; 2Ob80/99z; 1Ob148/99t; 2Ob285/99x; 3Ob146/99p; 6Ob236/00z; 7Ob200/00p; 5Ob49/01v; 3Ob81/01k; 3Ob131/03s; 6Ob54/04s; 1Ob2/05h; 6Ob163/05x; 7Ob45/06b; 7Ob176/06t; 2Ob268/06k; 9Ob70/08x; 2Ob157/09s; 1Ob182/10m; 2Ob112/10z; 6Ob141/11w; 2Ob114/11w; 2Ob92/11k; 7Ob121/12p; 1Ob58/13f; 7Ob20/14p; 7Ob153/14x; 7Ob117/15d; 7Ob165/16i; 5Ob98/16x; 2Ob86/17m; 7Ob46/19v; 6Ob64/22p; 5Ob146/22i; 7Ob125/22s; 7Ob51/25p; 1Ob166/24d; 7Ob25/25i; 1Ob93/25w; 7Ob195/25i; 7Ob15/26w; 2026-04-15): »Dass nach § 393 Abs 1, letzter Halbsatz, ZPO idF WGN 1989 ein Zwischenurteil auch dann gefällt werden kann, wenn noch strittig ist, ob der Anspruch überhaupt mit irgendeinem Betrag zu Recht besteht, bedeutet nicht, dass ein Zwischenurteil auch dann möglich ist, wenn noch gar nicht feststeht, dass das dem Beklagten vorgeworfene Verhalten einen Schaden des Klägers verursacht hat; der Gesetzgeber wollte das Zwischenurteil vielmehr nur in den Fällen ermöglichen, wo nur strittig ist, ob der tatsächlich entstandene Schaden, allenfalls durch eine Teilzahlung oder durch eine Aufrechnung einer Gegenforderung getilgt ist.« Einordnung: Der letzte Halbsatz des Abs 1 bedeutet nicht, dass ein Zwischenurteil ergehen dürfte, ohne dass der Eintritt eines Schadens feststeht; modelliert in `zwischenurteilBeiSchaden`.
* § 393, OGH **RS0106185** (`ECLI:AT:OGH0002:1948:RS0106185`, 2Ob43/48; 6Ob294/64; 8Ob182/66; 2Ob319/70 (2Ob320/70; 2Ob427/70); 8Ob20/71; 2Ob104/74; 14Ob108/86; 1Ob587/90; 1Ob28/94; 6Ob1587/95; 2Ob2343/96i; 9ObA135/00v; 1Ob270/04v; 7Ob176/06t; 8Ob70/08i; 2Ob4/08i; 2Ob144/09d; 6Ob141/11w; 7Ob171/11i; 7Ob121/12p; 2Ob192/12t; 1Ob97/13s; 6Ob62/13f; 7Ob207/17t; 2Ob18/18p; 2Ob209/17z; 5Ob81/19a; 6Ob61/25a; 2026-04-22): »Wird Mitverschulden des Klägers eingewendet, so kann ein Zwischenurteil nur dann gefällt werden, wenn gleichzeitig über die Frage des Mitverschuldens und über das Ausmaß der Schadensteilung entschieden wird.« Einordnung: Bei eingewendetem Mitverschulden ist ein Zwischenurteil nur zulässig, wenn gleichzeitig über das Mitverschulden und das Ausmaß der Schadensteilung entschieden wird; modelliert in `zwischenurteilBeiMitverschulden`.
* § 393, OGH **RS0122728** (`ECLI:AT:OGH0002:2007:RS0122728`, 2Ob268/06k; 2Ob20/11x; 5Ob212/10b; 9Ob64/11v; 2Ob92/11k; 7Ob169/14z; 2Ob58/15s; 7Ob127/15z; 7Ob165/16i; 7Ob207/17t; 7Ob46/19v; 1Ob112/18d; 4Ob116/19s; 2Ob26/20t; 4Ob96/20a; 6Ob64/22p; 7Ob125/22s; 2Ob66/24f; 7Ob51/25p; 1Ob166/24d; 7Ob25/25i; 7Ob108/25w; 7Ob195/25i; 7Ob15/26w; 3Ob68/26k; 2026-07-20): »Zum Grund des Anspruches gehören alle rechtserzeugenden Tatsachen, aus denen der Anspruch abgeleitet wird, und alle Einwendungen, die seinen Bestand berühren.« Einordnung: Zum Grund des Anspruchs gehören alle rechtserzeugenden Tatsachen und alle Einwendungen, die den Bestand berühren; modelliert in `gehoertZumGrund`.
* § 393a, OGH **RS0040736** (`ECLI:AT:OGH0002:1970:RS0040736`, 8Ob261/69 (8Ob262/69); 4Ob44/70; 8Ob20/71; 4Ob13/72; 1Ob65/75; 6Ob665/85; 1Ob575/87; 2Ob568/95; 9Ob254/02x; 5Ob87/05p; 5Ob221/07x; 5Ob140/08m; 2Ob4/08i; 2Ob213/08z; 2Ob91/10m; 5Ob212/10b; 1Ob103/11w; 2Ob51/11f; 5Ob31/13i; 7Ob127/15z; 10Ob33/15y; 7Ob191/16p; 4Ob123/17t; 9ObA1/18i; 2Ob164/17g; 4Ob52/18b; 9ObA111/18s; 7Ob46/19v; 6Ob171/19v; 2Ob65/20b; 2Ob139/21m; 4Ob12/22a; 1Ob188/23p; 7Ob51/25p; 1Ob166/24d; 7Ob25/25i; 4Ob135/25v; 1Ob114/25h; 7Ob195/25i; 1Ob173/25k; 2025-12-17): »Zur Rechtskraftwirkung eines Zwischenurteils über den Grund des Anspruches. Das Zwischenurteil beantwortet die Frage, ob ein Anspruch besteht, abschließend. Innerhalb des Rechtsstreites sind daher Gericht und Parteien daran gebunden und dürfen die Frage des Anspruchsgrundes nicht mehr neu aufrollen.« Einordnung: Zur Rechtskraftwirkung eines Zwischenurteils über den Grund: es beantwortet die Frage des Bestehens abschließend und bindet Gericht und Parteien; Rechtskraftlehre, nicht modelliert; nicht modelliert.
* § 393a, OGH **RS0127852** (`ECLI:AT:OGH0002:2012:RS0127852`, 2Ob63/12x; 5Ob123/12t; 3Ob162/12p; 2Ob6/13s; 4Ob102/13y; 3Ob146/13m; 1Ob65/14m; 4Ob60/14y; 3Ob9/14s; 1Ob211/14g; 1Ob81/15s; 9ObA160/16v; 7Ob176/17h; 4Ob145/18d; 1Ob183/19x; 4Ob31/22w; 6Ob224/21s; 9Ob33/23b; 9Ob50/23b; 6Ob90/24i; 4Ob156/24f; 1Ob57/25a; 8Ob93/25x; 5Ob102/25y; 2026-09-28): »Beim Zwischenurteil gemäß § 393a ZPO zur (verneinten) Verjährung wird nur die allfällige (nicht gegebene) Verjährung des Klagsanspruchs beurteilt und selbstständig im Instanzenzug überprüfbar, bevor ein uU umfangreiches (Beweis- )Verfahren über die übrigen Anspruchsgrundlagen des Klagsanspruchs durchgeführt werden muss. Dass die abgesonderte Prüfung der allfälligen Verjährung eines Anspruchs, dessen Tatsachengrundlagen im Übrigen noch gar nicht feststehen (müssen), die vorläufige Annahme dieser Anspruchsgrundlagen erfordert, liegt in der Natur des Zwischenurteils zur Verjährung gemäß § 393a ZPO.« Einordnung: Das Zwischenurteil über die Verjährung beurteilt nur die Verjährung und ist selbständig im Instanzenzug überprüfbar; das ordnet § 393a Satz 2 durch den Verweis auf § 393 Abs 3 an (`verjaehrungZwischenurteilWirkung`), ein eigener Satz kommt nicht hinzu; nicht modelliert.
* § 393a, OGH **RS0128615** (`ECLI:AT:OGH0002:2012:RS0128615`, 3Ob162/12p; 2Ob6/13s; 10Ob6/14a; 3Ob9/14s; 9ObA160/16v; 3Ob65/17f; 9Ob64/17b; 1Ob200/23b; 6Ob90/24i; 1Ob31/26d; 5Ob102/25y; 2026-09-28): »Auch für das Zwischenurteil zur Verjährung nach § 393a ZPO gilt der Kostenvorbehalt nach § 393 Abs 4 ZPO.« Einordnung: Auch für das Zwischenurteil zur Verjährung gilt der Kostenvorbehalt nach § 393 Abs 4; modelliert in `kostenBeiVerjaehrungszwischenurteil`.
* § 393a, OGH **RS0129001** (`ECLI:AT:OGH0002:2013:RS0129001`, 1Ob124/13m; 4Ob60/14y; 1Ob211/14g; 9ObA160/16v; 7Ob176/17h; 9Ob50/23b; 6Ob90/24i; 2Nc34/25k; 1Ob57/25a; 5Ob102/25y; 2026-09-28): »Ein Zwischenurteil über die Verjährung gemäß § 393a ZPO hat nur zu ergehen, wenn zumindest ein schlüssiges Tatsachenvorbringen der klagenden Partei zum Anspruchsgrund vorliegt; andernfalls hätte eine Klageabweisung zu erfolgen.« Einordnung: Ein Zwischenurteil über die Verjährung setzt zumindest schlüssiges Tatsachenvorbringen zum Anspruchsgrund voraus; modelliert in `zwischenurteilUeberVerjaehrung`.
* § 393a, OGH **RS0130163** (`ECLI:AT:OGH0002:2015:RS0130163`, 1Ob81/15s; 1Ob183/19x; 1Ob200/23b; 2024-04-08): »Ein Zwischenurteil zur Verjährung gemäß § 393a ZPO kommt auch bei einem Feststellungsbegehren über das Bestehen einer Schadenersatzpflicht in Betracht.« Einordnung: Ein Zwischenurteil zur Verjährung kommt auch bei einem Feststellungsbegehren über die Schadenersatzpflicht in Betracht; die Vorschrift schließt keine Klageart aus, einen eigenen Parameter dafür gibt es nicht; nicht modelliert.
* § 394, OGH **RS0037322** (`ECLI:AT:OGH0002:1956:RS0037322`, 3Ob193/56; 2Ob69/57 (2Ob70/57); 1957-02-20): »Jeder prozessuale Verzicht und jedes prozessuale Anerkenntnis kann wegen seiner materiellen Bedeutung vor Schluß der mündlichen Verhandlung, also bevor es noch zu einem Exekutionstitel führen konnte, aus materiell - rechtlichen Gründen bekämpft werden; eine solche Erklärung kann sogar im gleichen Rechtsstreit bis zu diesem Zeitpunkt noch auf jenen Umfang eingeschränkt und widerrufen werden, als es dem materiellen Recht entspricht. Es kann daher auch ein Anerkenntnis des Ausgleichsschuldners, das zu keinem Exekutionstitel geführt hat, den Schuldner nicht über den Ausgleich hinaus derart binden, daß es ihm nicht möglich wäre, auf die materiellrechtliche Grundlage des erhobenen Anspruches zurückzugehen.« Einordnung: Verzicht und Anerkenntnis können vor Schluss der mündlichen Verhandlung aus materiell-rechtlichen Gründen bekämpft werden; modelliert in `erklaerungBekaempfbar`.
* § 394, OGH **RS0039593** (`ECLI:AT:OGH0002:1966:RS0039593`, 5Ob216/66; 5Ob748/82 (5Ob749/82); 9ObA1/92; 1992-01-29): »Die Einschränkung des Klagebegehrens, die in jeder Lage des Verfahrens ohne Zustimmung des Gegners zulässig und nicht als eine Klagsrücknahme unter Anspruchsverzicht aufzufassen ist, rechtfertigt nicht die Fällung eines Verzichtsurteiles über den durch die Einschränkung fortgefallenen Anspruch.« Einordnung: Die Einschränkung des Klagebegehrens ist kein Anspruchsverzicht und rechtfertigt kein Verzichtsurteil; modelliert in `verzichtsurteil`.
* § 394, OGH **RS0039689** (`ECLI:AT:OGH0002:1953:RS0039689`, 1Ob658/53; 1953-08-31): »Bei einer Klagseinschränkung vor der ersten Tagsatzung (bzw im bezirksgerichtlichen Verfahren vor der ersten mündlichen Streitverhandlung) ist kein Verzichtsurteil zu fällen.« Einordnung: Bei einer Klagseinschränkung vor der ersten Tagsatzung ist kein Verzichtsurteil zu fällen; modelliert in `verzichtsurteil`.
* § 394, OGH **RS0040768** (`ECLI:AT:OGH0002:1953:RS0040768`, 4Ob171/52; 1953-02-03): »Der Beklagte ist zur Ergreifung der Berufung gegen die an Stelle eines von ihm beantragten Verzichtsurteils gefällte, das Klagebegehren abweisende Sachentscheidung legitimiert.« Einordnung: Der Beklagte ist zur Berufung gegen eine das Klagebegehren abweisende Sachentscheidung an Stelle eines beantragten Verzichtsurteils legitimiert; Rechtsmittellegitimation, nicht modelliert; nicht modelliert.
* § 394, OGH **RS0120239** (`ECLI:AT:OGH0002:2005:RS0120239`, 4Ob163/05g; 2Ob161/06z; 5Ob75/09d; 8ObA62/11t; 8ObA42/17k; 8ObA6/18t; 2018-02-23): »Ein Urteil, das auf einer Parteiendisposition über den geltend gemachten Anspruch beruht und dem daher keine Sachverhaltsermittlung durch das Gericht zugrundeliegt, ist in gleicher Weise der materiellen Rechtskraft teilhaft wie ein Urteil, das nach einem kontradiktorischen Verfahren gefällt wurde; es kommt ihm daher die gleiche Bindungswirkung zu.« Einordnung: Ein Urteil auf Grund einer Parteiendisposition über den Anspruch ist in gleicher Weise der materiellen Rechtskraft teilhaft wie ein kontradiktorisches Urteil; modelliert in `bindungWieKontradiktorisch`.
* § 395, OGH **RS0014276** (`ECLI:AT:OGH0002:1957:RS0014276`, 3Ob643/56; 2Ob465/59; 7Ob342/64; 2Ob23/72; 2Ob133/72; 2Ob174/75; 8Ob126/77; 1Ob618/78; 5Ob725/79; 5Ob779/79; 1Ob639/81; 7Ob713/81; 7Ob33/82; 7Ob611/83; 1Ob15/84; 8Ob578/84; 4Ob45/85; 7Ob33/88; 9Ob78/00m; 8ObA147/01b; 2Ob186/04y; 2Ob146/05t; 7Ob48/15g; 7Ob133/24w; 3Ob55/25x; 2025-07-23): »Aus einer Teilzahlung allein ist die Anerkennung der Restschuld nicht zu erschließen.« Einordnung: Aus einer Teilzahlung allein ist die Anerkennung der Restschuld nicht zu erschließen; modelliert in `restschuldAusTeilzahlungAllein`.
* § 395, OGH **RS0032319** (`ECLI:AT:OGH0002:1956:RS0032319`, 7Ob246/56; 3Ob255/57; 2Ob134/53; 2Ob213/54; 5Ob59/61; 1Ob308/57; 1Ob231/58; 2Ob290/51; 2Ob607/52; 1Ob867/52; 2Ob623/56; 8Ob52/63; 1Ob135/63; 6Ob214/66; 5Ob73/67; 6Ob270/67; 5Ob129/68; 8Ob223/68; 6Ob190/70; 1Ob149/70; 7Ob153/70; 1Ob40/71; 4Ob524/71; 2Ob403/70; 6Ob285/71; 1Ob336/71 (1Ob337/71); 4Ob302/72; 7Ob118/72; 8Ob113/72; 6Ob163/73; 8Ob273/73; 5Ob12/75; 2Ob57/75; 7Ob125/75; 1Ob312/75; 4Ob62/76; 7Ob620/76 (7Ob621/76 -7Ob630/76); 7Ob678/76; 7Ob823/76; 1Ob815/76; 7Ob515/77; 1Ob628/77; 1Ob642/77; 4Ob577/78; 2Ob133/78; 7Ob504/79; 7Ob551/79; 1Ob626/79; 1Ob765/79; 2Ob60/80; 4Ob504/80; 4Ob160/80; 6Ob654/81; 3Ob512/82; 3Ob550/82; 3Ob691/82; 7Ob29/83; 1Ob760/83; 2Ob553/83 (2Ob554/83); 8Ob575/83; 4Ob45/85; 2Ob2/87; 7Ob4/88; 9ObA174/90; 7Ob588/91; 2Ob113/97z; 2Ob100/97p; 8Ob343/99w; 7Ob187/99x; 7Ob105/01v; 2Ob132/09i; 2Ob203/10g; 3Ob160/11t; 9ObA108/14v; 7Ob9/15x; 5Ob34/15h; 4Ob167/15k; 9ObA26/21w; 2021-03-24): »Zur Wirksamkeit eines Anerkenntnisses genügt, dass der Gläubiger auf Grund eines bestimmten Sachverhaltes ernstlich den Bestand einer Forderung behauptet und dass der Schuldner die Zweifel an dem Bestand der Forderung durch sein Anerkenntnis wie bei einem Vergleich beseitigt. Voraussetzung für die Wirksamkeit des Anerkenntnisses ist nur, dass die vollständige Verwirklichung des Tatbestandes des anerkannten Grundverhältnisses als möglich angesehen wurde, dass das Anerkenntnis ernstgemeinte Feststellung ist. Das Anerkenntnis wirkt dann konstitutiv, die anerkannte Forderung wird begründet, auch wenn sie bisher nicht bestanden hat. Der Anerkennende kann sein Anerkenntnis allenfalls wegen eines Irrtums anfechten, er kann aber nicht den Nachweis führen, dass die anerkannte Forderung nicht zu Recht bestehe.« Einordnung: Zur Wirksamkeit eines Anerkenntnisses genügt, dass der Gläubiger ernstlich den Bestand einer Forderung behauptet und der Schuldner die Zweifel durch sein Anerkenntnis beseitigt; materielles Anerkenntnis, nicht modelliert; nicht modelliert.
* § 395, OGH **RS0032733** (`ECLI:AT:OGH0002:1956:RS0032733`, 2Ob208/56 (2Ob209/56); 2Ob464/56; 8Ob177/70; 6Ob686/76; 8Ob126/77; 6Ob758/77; 7Ob33/82; 7Ob611/83; 2Ob174/83; 8Ob352/97s; 7Ob48/15g; 7Ob133/24w; 2024-10-23): »Das Anerkenntnis hat über seinen Inhalt hinaus keinerlei Wirkung.« […] »bedeutet keineswegs die grundsätzliche Anerkennung eines darüber hinaus erhobenen Anspruches.« Einordnung: Das Anerkenntnis hat über seinen Inhalt hinaus keine Wirkung; modelliert in `anerkenntnisUmfang`.
* § 395, OGH **RS0035701** (`ECLI:AT:OGH0002:1957:RS0035701`, 1Ob284/57; 4Ob527/91; 4Ob553/91; 4Ob548/91; 5Ob2309/96m; 5Ob329/99i; 7Ob109/02h; 5Ob200/10p; 2Ob41/11k; 6Ob188/15p; 2Ob41/15s; 5Ob182/16z; 6Ob167/17b; 2018-02-28): »Bei einer notwendigen Streitgenossenschaft hat die von einem Streitgenossen gegen den Willen des anderen Streitgenossen vorgenommene Prozesshandlung keine rechtliche Wirkung. Anerkenntnisurteil gegen einen Teilgenossen ist unzulässig (siehe hiezu auch 1 Ob 423/56).« Einordnung: Bei notwendiger Streitgenossenschaft ist ein Anerkenntnisurteil gegen einen Teilgenossen unzulässig, wenn er gegen den Willen des anderen anerkennt; modelliert in `anerkenntnisurteil`.
* § 395, OGH **RS0040064** (`ECLI:AT:OGH0002:1981:RS0040064`, 7Ob644/81; 7Ob20/84; 9ObA205/98g; 4Ob174/24b; 2024-11-19): »Gegenstand des prozessualen Anerkenntnis ist der Streitgegenstand, der "Klagsanspruch", also die Behauptung der rechtserzeugenden Tatsachen, das daraus abgeleitete Begehren und die Ableitung des Begehrens. Damit unterscheidet es sich vom Geständnis das sich auf bestimmte Tatsachen beschränkt. Es umfaßt nicht auch ein Zugeständnis der dem Anspruch zugrundeliegenden Tatsachen.« Einordnung: Gegenstand des prozessualen Anerkenntnisses ist der Streitgegenstand, der Klagsanspruch; eine eigene Regel gibt es dazu im Modul nicht (der Umfang ist in `anerkenntnisUmfang` nach dem Betrag begrenzt); nicht modelliert.
* § 395, OGH **RS0040112** (`ECLI:AT:OGH0002:1969:RS0040112`, 5Ob55/69; 1Ob203/75; 7Ob236/75; 7Ob503/76; 2Ob144/78; 7Ob720/78; 3Ob641/80; 5Ob683/82; 5Ob631/89; 1Ob587/93; 10ObS252/97z; 3Ob30/02m; 7Ob72/03v; 5Ob120/09x; 17Ob1/11p; 17Ob19/11k; 2Ob89/11v; 10ObS116/14b; 10ObS84/26i; 2026-09-15): »Zugestandene Tatsachen sind dem Urteil ungeprüft zugrunde zu legen. Gegenteilige Feststellungen verstoßen gegen das Gesetz und kann dieser Verstoß mit Berufung geltend gemacht werden, soferne das Tatsachengeständnis Gegenstände betraf, hinsichtlich welcher ein Geständnis abgelegt werden kann. Tatsachen, von denen das Gegenteil allgemein bekannt ist, oder von denen das Gegenteil dem Gericht im Zuge seiner amtlichen Tätigkeit bekannt wird, sowie solche, die von Amts wegen zu prüfen und zu erheben sind, können nicht Gegenstand eines Geständnisses sein.« Einordnung: Zugestandene Tatsachen sind dem Urteil ungeprüft zugrunde zu legen; betrifft das Tatsachengeständnis, nicht das Anerkenntnis des Anspruchs, nicht modelliert; nicht modelliert.
* § 395, OGH **RS0040816** (`ECLI:AT:OGH0002:1985:RS0040816`, 4Ob368/85; 3Ob201/88; 9Ob4/09t; 2Ob127/15p; 10Ob71/24z; 8Ob99/24b; 2025-11-27): »Ohne Antrag darf ein Anerkenntnisurteil nicht ergehen. Die klagende Partei ist berechtigt, jedoch mangels jeglicher gesetzlicher Grundlage nicht verpflichtet, einen solchen Antrag zu stellen. Die Unterlassung eines derartigen Antrages führt nicht unbedingt zu einem Ruhen des Verfahrens. Ein solcher Verfahrensstillstand ist, wie sich aus den §§ 168 bis 170 ZPO ergibt, nämlich entweder die Folge einer darauf gerichteten Parteienvereinbarung oder einer Säumnis beider Parteien.« Einordnung: Ohne Antrag darf kein Anerkenntnisurteil ergehen; der Kläger ist nicht verpflichtet, den Antrag zu stellen; modelliert in `anerkenntnisurteil`.
* § 395, OGH **RS0040880** (`ECLI:AT:OGH0002:1961:RS0040880`, 6Ob187/61; 2Ob63/62; 2Ob114/71; 7Ob9/15x; 10Ob48/19k; 2019-11-19): »Das Anerkenntnis einer Forderung dem Grunde nach erstreckt sich auf alle Prämissen des erhobenen Anspruches (3 Ob 286/55 = SZ 28/150, auch 3 Ob 505/57, 2 Ob 312/58, 1 Ob 241/60 ua, Fasching in EvBl 1958,264 ff) und daher auch auf die gemäß § 406 ZPO - mit Ausnahme des dort angeführten Anspruches auf Alimente als wiederkehrende Leistung - bei Verurteilung zu einer Leistung erforderliche Fälligkeit des Anspruches. Die Einwendung, dass sich der Kläger eine Vorteilsausgleichung gefallen lassen müsse, berührt den Grund des Anspruches, sodass sie infolge des erfolgten Anerkenntnisses der Klagsforderung dem Grund nach im Verfahren über die Höhe überhaupt nicht mehr mit Erfolg erhoben werden kann (2 Ob 312/58).« Einordnung: Das Anerkenntnis dem Grunde nach erstreckt sich auf alle Prämissen des Anspruchs; nicht modelliert (Reichweite im Einzelfall, das Modul kennt den Umfang nur nach dem Betrag); nicht modelliert.
* § 395, OGH **RS0119634** (`ECLI:AT:OGH0002:2005:RS0119634`, 3Ob255/04b; 3Ob3/15k; 3Ob11/15m; 2Ob68/16p; 8Ob107/19x; 4Ob33/22i; 4Ob2/24h; 3Ob65/25t; 8Ob99/24b; 2025-11-27): »Auch in dritter Instanz ist ein (eindeutiges, unbedingtes, somit vorbehaltloses) Anerkenntnis des Klageanspruchs durch die beklagte Partei und die Fällung eines Anerkenntnisurteils nach § 395 ZPO über Antrag der klagenden Partei zulässig (mit näherer Begründung).« Einordnung: Auch in dritter Instanz sind ein eindeutiges, unbedingtes Anerkenntnis und ein Anerkenntnisurteil auf Antrag zulässig; modelliert in `anerkenntnisurteil`.
* § 395, OGH **RS0129365** (`ECLI:AT:OGH0002:2014:RS0129365`, 1Ob44/14y; 2Ob33/15i; 1Ob190/15w; 7Ob118/16b; 1Ob137/16b; 1Ob163/16a; 2Ob129/16h; 1Ob110/17h; 1Ob121/17a; 5Ob34/18p; 5Ob79/18f; 5Ob84/18s; 6Ob112/18s; 4Ob175/18s; 6Ob11/19i; 5Ob196/19p; 2Ob120/20s; 5Ob202/20x; 2Ob22/22g; 6Ob46/22s; 6Ob67/22d; 2Ob81/22h; 2Ob47/23k; 1Ob36/23k; 4Ob2/24h; 7Ob25/24p; 8Ob64/23d; 6Ob92/24h; 6Ob148/24v; 2Ob101/24b; 2Ob195/24a; 2Ob179/24y; 10Ob59/24k; 3Ob45/25a; 8Ob141/24d; 5Ob196/24w; 1Ob93/25w; 5Ob72/26p; 2026-10-01): »Der in erster Instanz ausgesprochene Kostenvorbehalt nach § 52 Abs 1 ZPO erfasst nur die vom Prozesserfolg in der Hauptsache abhängigen Kosten und steht der Kostenentscheidung im Zwischenstreit nicht entgegen. Dass sich § 52 Abs 3 ZPO nur auf die mit der Entscheidung in der Sache selbst verknüpften Kostenentscheidungen bezieht, ergibt sich schon aus § 52 Abs 1 letzter Satz ZPO, zu dem die Gesetzesmaterialien (ErläutRV 981 BlgNR 24. GP 81) ausdrücklich ausführen, von der Entscheidung in der Hauptsache unabhängige Kostenentscheidungen sollen (wie bisher) sogleich gefällt werden.« Einordnung: Der Kostenvorbehalt nach § 52 Abs 1 erfasst nur die vom Prozesserfolg abhängigen Kosten; die Vorbehaltsregel selbst steht im Modul zu § 52, hier nur über `vorbehaltBeiNebengebuehren` und `kostenBeiZwischenurteil` angebunden; nicht modelliert.

Gelesen und als nicht einschlägig gestrichen: Rechtssatz zum Schiedsvertrag und zur Zuständigkeit (RS0039844); Rechtssatz zur Sicherstellungsexekution nach der Exekutionsordnung (RS0004811); Rechtssatz aus dem Markenanmeldungsverfahren vor dem Patentamt (RW0000876); Rechtssatz zur Anrechnung des Mitverschuldens des Getöteten bei Hinterbliebenenansprüchen (RS0026892), materielles Schadenersatzrecht; Rechtssatz zur Bestimmung des Streitgegenstands (RS0039255).

## Spannungen

### Zwischenurteil über den Grund auch bei ungewissem Schadenseintritt?
**Art:** Einschränkung

**Wortlaut:** § 393 Abs 1 ZPO (`NOR40124566`): „Wenn in einem Rechtsstreite ein Anspruch nach Grund und Betrag streitig und die Verhandlung zunächst bloß in Ansehung des Grundes zur Entscheidung reif ist, kann das Gericht vorab über den Grund des Anspruches durch Urtheil entscheiden (Zwischenurtheil), auch wenn noch strittig ist, ob der Anspruch überhaupt mit irgendeinem Betrag zu Recht besteht.“

**Rechtsprechung:** OGH RS0102003: »bedeutet nicht, dass ein Zwischenurteil auch dann möglich ist, wenn noch gar nicht feststeht, dass das dem Beklagten vorgeworfene Verhalten einen Schaden des Klägers verursacht hat«

**Modell:** `zwischenurteilBeiSchaden` folgt dem Rechtssatz: steht der Schadenseintritt nicht fest, ist ein Zwischenurteil über den Grund nicht zulässig, auch wenn der Wortlaut des Halbsatzes das offenlässt; `wortlaut_und_rechtssatz_zum_schadenseintritt` zeigt den Unterschied an einem Beispiel.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Ausdrückliche Anerkennung“ (§ 391 Abs 1):** Der Text lässt offen, ob sich „durch ausdrückliche Anerkennung von Seiten des Beklagten außer Streit gestellt“ nur auf den Teil eines Anspruchs oder auch auf einzelne Ansprüche bezieht; das Modell lässt die Anerkennung für jeden erfassten Gegenstand genügen (`anerkennung_genuegt_fuer_jeden_gegenstand`).
* **Verweis auf § 52 Abs 2 (§ 392 Abs 2):** Der Text verweist auf § 52 Absatz 2 für die „Nebengebüren“; was dieser Absatz in der geltenden Fassung regelt, ist nicht abgefragt, das Modell überträgt den Kostenvorbehalt der Hauptsache auf die Nebengebühren (`vorbehaltBeiNebengebuehren`); die Fassungsgeschichte des Verweises ist nicht geprüft.
* **Gegenforderungen beim Zwischenurteil (§ 393 Abs 1):** Der Wortlaut sagt nichts darüber, ob geltend gemachte Gegenforderungen vorher erledigt sein müssen; der Rechtssatz RS0040935 verlangt die Erledigung aller dem Grund entgegenstehenden Einwendungen, auch von Gegenforderungen, der Rechtssatz RS0102003 lässt eine Aufrechnung als noch offen zu (`gehoertZumGrund`, `zwischenurteilBeiSchaden`).
* **Zwischenurteil bei Mitverschulden (§ 393 Abs 1):** Der Wortlaut sagt nichts; nach RS0106185 nur, wenn gleichzeitig über das Mitverschulden und das Ausmaß der Schadensteilung entschieden wird (`zwischenurteilBeiMitverschulden`).

## Befunde

Das Modul `Teilurteil391` bildet § 391, § 392, § 393, § 393a, § 394, § 395 in 46 Definitionen und Typen ab; alle 28 Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Teilurteil (`teilurteil_391_abs1_beispiele`, `teilurteil_391_abs2_beispiele`, `beide_reif_kein_teilurteil_nach_abs2`, `teilurteil_391_abs3_beispiele`, `zusammenhang_schlaegt_offene_reife`):** Die Befugnis zum Teilurteil besteht bei feststehender Außerstreitstellung oder reifem Gegenstand; Haupt- und Eventualbegehren sind mehrere Ansprüche; bei Widerklage genügt genau eine reife Seite; bei prozessualer Gegenforderung ohne rechtlichen Zusammenhang genügt die Reife des Klagsanspruchs, bei außerprozessualer Aufrechnung gilt Abs 3 nicht.
* **Selbständigkeit (`teilurteil_392_beispiele`, `nebengebuehren_vorbehalt_beim_versaeumungsurteil`, `bagatellbereich_beispiele`):** Das Teilurteil ist in Rechtsmittel und Exekution ein selbständiges Urteil, die Nebengebühren folgen der Hauptsache, für die Bagatellgrenze zählt der Wert des Teilurteils.
* **Zwischenurteil (`zwischenurteil_393_abs1_beispiele`, `wortlaut_und_rechtssatz_zum_schadenseintritt`, `zwischenurteil_393_abs2_beispiele`, `zwischenurteil_393_abs3_beispiele`, `aussetzung_beispiele`, `zwischenurteil_kosten_beispiele`, `zwischenurteil_393a_beispiele`):** Das Zwischenurteil über den Grund, über ein Rechtsverhältnis und über die Verjährung, seine Wirkungen im Rechtsmittel, die Hemmung der weiteren Verhandlung, die Aussetzung und der Kostenvorbehalt.
* **Verzicht und Anerkenntnis (`verzichtsurteil_beispiele`, `anerkenntnisurteil_beispiele`, `ohne_antrag_kein_anerkenntnisurteil`, `anerkenntnis_nie_ueber_begehren_und_anerkanntes`):** Das Verzichtsurteil auf Antrag des Beklagten, das Anerkenntnisurteil auf Antrag des Klägers, nie über das Anerkannte hinaus.
* **Monotonie (`teilurteilMoeglich_monoton`, `zwischenurteilBeiSchaden_monoton`, `anerkenntnisurteil_monoton`):** Wer eine offene Wertung entscheidet, ändert kein schon entschiedenes Ergebnis.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`; feststehende Umstände schlagen offene.
* Die Außerstreitstellung durch ausdrückliche Anerkennung genügt für jeden erfassten Gegenstand (Wortlautfrage oben).
* Beträge sind in Cent; die Wertgrenze der Bagatellberufung kommt aus `Verfahrensgang.grenzeBagatelle`.

## Nicht modelliert

Nicht abgebildet sind die Bemessung des Streitwerts für das Rechtsmittel und die Wertgrenze der Revision in Schilling (OGH RS0040954, § 502 ZPO liegt außerhalb des Pakets), die Rechtsmittelfragen zu den Urteilen (Berufung gegen die Abweisung statt des Verzichtsurteils RS0040768, Wertberechnung beim Zwischenurteil RS0041025), das Aufrechnungsrecht (Tilgungswirkung der Eventualaufrechnung RS0109614, Prozessvoraussetzungen der Gegenforderung RS0129939), die Rechtskraftwirkung des Zwischenurteils (RS0040736) und das materielle Anerkenntnis (RS0032319, RS0040880). Die Rechtssätze zum Schiedsvertrag, zum Markenanmeldungsverfahren, zur Sicherstellungsexekution, zum Mitverschulden des Getöteten und zum Streitgegenstand sind als nicht einschlägig gestrichen.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 67 Mutanten, 65 gültig, 60 getötet, 5 überlebt, 2 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (8 von 28):** `teilurteilMoeglich_monoton`, `nebengebuehren_wie_hauptsache`, `nebengebuehren_vorbehalt_beim_versaeumungsurteil`, `streitwert_unabhaengig_vom_gesamtstreitwert`, `zwischenurteilBeiSchaden_monoton`, `zwischenurteil_393_abs2_beispiele`, `zwischenurteil_kosten_wie_teilurteil`, `anerkenntnisurteil_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (10):** `gegenforderungBestimmtGenug`, `einredeweiseGegenforderung`, `alsSelbstaendigesUrteil`, `vorbehaltBeiNebengebuehren`, `massgeblicherStreitwert`, `gehoertZumGrund`, `zwischenurteilUeberFeststellung`, `alsEndurteilImRechtsmittel`, `kostenBeiZwischenurteil`, `kostenBeiVerjaehrungszwischenurteil`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; `befugnis` und `Ausgang.ausWertung`, `Wertung.und` und `Wertung.oder` gegeneinander tauschen, `Wertung.nicht` und `!` weglassen): 24 gebildet, 23 gültig, 23 getötet, 0 überlebt.
* **Überlebende (5), alle gleichwertig:** 5 Vertauschungen der Argumente von `Wertung.und` (in `aussetzungAnordnen`, `teilurteilBeiGegenforderung`, `teilurteilBeiWiderklage`, `zwischenurteilUeberVerjaehrung`; kommutativ nach der Wahrheitstafel).
* **Gezielte Handmutanten (7, alle getötet):**
  * `teilurteilMoeglich`: offen entschieden: bricht `teilurteilMoeglich_monoton`, `teilurteil_391_abs1_beispiele`.
  * `vorbehaltBeiNebengebuehren`: Entscheidung abgeändert: bricht `nebengebuehren_vorbehalt_beim_versaeumungsurteil`, `nebengebuehren_wie_hauptsache`, `teilurteil_392_beispiele`.
  * `massgeblicherStreitwert`: Gesamtstreitwert wirksam: bricht `nebengebuehren_vorbehalt_beim_versaeumungsurteil`, `streitwert_unabhaengig_vom_gesamtstreitwert`.
  * `zwischenurteilBeiSchaden`: offen entschieden: bricht `zwischenurteilBeiSchaden_monoton`, `zwischenurteil_393_abs1_beispiele`.
  * `kostenBeiZwischenurteil`: Wertung verneint: bricht `zwischenurteil_kosten_beispiele`, `zwischenurteil_kosten_wie_teilurteil`.
  * `kostenBeiVerjaehrungszwischenurteil`: Wertung verneint: bricht `zwischenurteil_kosten_beispiele`.
  * `anerkenntnisurteil`: offen entschieden: bricht `anerkenntnisurteil_beispiele`, `anerkenntnisurteil_monoton`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 391, 392, 393, 393a, 394, 395 ZPO, OGH RS0006058, RS0033824, RS0034059, RS0037570, RS0040779, RS0040784, RS0040941, RS0040990, RS0040950, RS0040956, RS0035896, RS0040743, RS0040918, RS0040935, RS0102003, RS0106185, RS0122728, RS0128615, RS0129001, RS0037322, RS0039593, RS0039689, RS0120239, RS0014276, RS0032733, RS0035701, RS0040816, RS0119634 | `teilurteil_391_abs1_beispiele`, `teilurteilMoeglich_monoton`, `anerkennung_genuegt_fuer_jeden_gegenstand`, `teilurteil_391_abs2_beispiele`, `beide_reif_kein_teilurteil_nach_abs2`, `teilurteil_391_abs3_beispiele`, `zusammenhang_schlaegt_offene_reife`, `aufrechnung_rechtsprechung_beispiele`, `gegenforderung_nie_ueber_hauptforderung`, `teilurteil_392_beispiele`, `nebengebuehren_vorbehalt_beim_versaeumungsurteil`, `bagatellbereich_beispiele`, `zwischenurteil_393_abs1_beispiele`, `wortlaut_und_rechtssatz_zum_schadenseintritt`, `zwischenurteilBeiSchaden_monoton`, `zwischenurteil_393_abs2_beispiele`, `zwischenurteil_393_abs3_beispiele`, `aussetzung_beispiele`, `zwischenurteil_kosten_beispiele`, `zwischenurteil_393a_beispiele`, `verzichtsurteil_beispiele`, `anerkenntnisurteil_beispiele`, `ohne_antrag_kein_anerkenntnisurteil`, `anerkenntnis_nie_ueber_begehren_und_anerkanntes`, `anerkenntnisurteil_monoton`

namespace AustrianLawLean.ZPO.Teilurteil391

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Kostenentscheidung48 (Entscheidung52 Vorbehalt52 Teilurteil52)

/-! ## Teilurteil (§ 391) -/

/-- Worüber ein Teilurteil ergehen soll (Abs 1): einer von mehreren in derselben Klage geltend gemachten Ansprüchen, ein Teil eines Anspruchs
    oder (nach dem Rechtssatz RS0040784) Haupt- oder Eventualbegehren, die als mehrere Ansprüche gelten; der ganze einzige Anspruch ist kein Gegenstand des Abs 1. -/
inductive Gegenstand391 where
  | einzelnerAnspruch
  | hauptOderEventualbegehren
  | teilEinesAnspruchs
  | ganzerEinzigerAnspruch
  deriving DecidableEq, Repr

/-- Erfasst Abs 1 den Gegenstand (einzelner Anspruch, Haupt- oder Eventualbegehren, Teil eines Anspruchs)? -/
def gegenstandErfasst : Gegenstand391 → Bool
  | .ganzerEinzigerAnspruch => false
  | _ => true

/-- **§ 391 Abs 1:** Das Gericht kann in Ansehung des Anspruchs oder Teils sofort zum Schluss der Verhandlung und zur Urteilsfällung schreiten (Teilurteil),
    wenn dieser Anspruch oder Teil durch ausdrückliche Anerkennung des Beklagten außer Streit gestellt oder zur Endentscheidung reif ist. Die Befugnis besteht,
    wenn die Außerstreitstellung feststeht (feststehend schlägt offen) oder der Gegenstand reif ist (Wertung); ist weder das eine noch das andere der Fall, regelt
    die Vorschrift nichts (kein Umkehrschluss). Annahme: die Außerstreitstellung durch Anerkennung gilt für jeden erfassten Gegenstand (Wortlautfrage unten).
    * @key p391/abs1 -/
def teilurteilMoeglich (g : Gegenstand391) (ausserStreitDurchAnerkennung : Bool) (endentscheidungsreif : Wertung) : Ausgang :=
  if gegenstandErfasst g then
    Ausgang.ausWertung (Wertung.oder (Wertung.ofBool ausserStreitDurchAnerkennung) endentscheidungsreif)
  else .nichtGeregelt

/-- **§ 391 Abs 2:** Ein Teilurteil kann auch erlassen werden, wenn bei erhobener Widerklage nur die Klage oder nur die Widerklage zur Endentscheidung reif ist
    (genau eine von beiden, Wertungen). Ohne Widerklage oder wenn beide reif sind (dann gilt § 390) oder keine, regelt Abs 2 nichts.
    * @key p391/abs2 -/
def teilurteilBeiWiderklage (widerklageErhoben : Bool) (klageReif widerklageReif : Wertung) : Ausgang :=
  if widerklageErhoben then
    Ausgang.ausWertung (Wertung.oder (Wertung.und klageReif (Wertung.nicht widerklageReif)) (Wertung.und (Wertung.nicht klageReif) widerklageReif))
  else .nichtGeregelt

/-- Wie die Gegenforderung geltend gemacht wurde. -/
inductive Aufrechnung391 where
  /-- Mittels Einrede im Prozess (prozessuale Aufrechnungseinrede, Abs 3). -/
  | prozessualEingewendet
  /-- Durch außerprozessuale Erklärung (der Anspruch ist dann schon getilgt, Rechtssatz RS0033824). -/
  | ausserprozessualErklaert
  /-- Keine Gegenforderung. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 391 Abs 3 Satz 1:** Hat der Beklagte mittels Einrede eine Gegenforderung geltend gemacht, die mit der Klagsforderung nicht im rechtlichen Zusammenhang steht,
    kann durch Teilurteil über den Klagsanspruch erkannt werden, wenn nur die Verhandlung über ihn zur Entscheidung reif ist (beides Wertungen). Wurde die Aufrechnung
    außerprozessual erklärt, ist kein Teilurteil nach Abs 3 über die Gegenforderung möglich (OGH RS0033824: für eine Entscheidung über die schon konsumierte Gegenforderung ‚bleibt kein Raum‘;
    `ausgeschlossen`); das sagt nichts über Teilurteile nach Abs 1 und 2. Ohne Gegenforderung regelt die Vorschrift nichts.
    * @key p391/abs3/satz1 -/
def teilurteilBeiGegenforderung (a : Aufrechnung391) (rechtlicherZusammenhang nurKlagsanspruchReif : Wertung) : Ausgang :=
  match a with
  | .keine => .nichtGeregelt
  | .ausserprozessualErklaert => .ausgeschlossen
  | .prozessualEingewendet => Ausgang.ausWertung (Wertung.und (Wertung.nicht rechtlicherZusammenhang) nurKlagsanspruchReif)

/-- **§ 391 Abs 3 Satz 2:** Die Verhandlung über die Gegenforderung ist nach einem Teilurteil über den Klagsanspruch ohne Unterbrechung fortzusetzen
    (`besteht`, Pflicht); ohne Teilurteil oder ohne prozessuale Einrede regelt der Satz nichts.
    * @key p391/abs3/satz2 -/
def verhandlungUeberGegenforderungFortsetzen (teilurteilUeberKlagsanspruchGefaellt : Bool) (a : Aufrechnung391) : Ausgang :=
  if teilurteilUeberKlagsanspruchGefaellt && a = .prozessualEingewendet then .besteht else .nichtGeregelt

/-- Wie bestimmt die zur Aufrechnung herangezogene Gegenforderung angegeben ist (Rechtsprechung zur Aufrechnungseinrede). -/
inductive Bestimmtheit where
  | ziffernmaessigBestimmt
  | nichtZiffernmaessig
  | pauschalAusMehrerenGegenforderungen
  deriving DecidableEq, Repr

/-- Eine zur Aufrechnung herangezogene Gegenforderung muss ziffernmäßig bestimmt angegeben werden (OGH RS0034059, RS0040779); eine pauschale Aufrechnungseinrede aus
    mehreren Gegenforderungen widerstreitet dem Bestimmtheitsgebot (RS0037570): beides `ausgeschlossen`; ist sie bestimmt, regeln die Rechtssätze nichts weiter.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 391 Abs 3. -/
def gegenforderungBestimmtGenug : Bestimmtheit → Ausgang
  | .ziffernmaessigBestimmt => .nichtGeregelt
  | .nichtZiffernmaessig => .ausgeschlossen
  | .pauschalAusMehrerenGegenforderungen => .ausgeschlossen

/-- Über den Bestand der Gegenforderung ist nur bis zur Höhe der aufzurechnenden Hauptforderung zu entscheiden (OGH RS0040941); Beträge in Cent.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 391 Abs 3. -/
def entscheidungsgrenzeGegenforderung (hauptforderung gegenforderung : Nat) : Nat := min hauptforderung gegenforderung

/-- Die Art des Verfahrens. -/
inductive Verfahrensart where
  | streitiges
  | ausserstreitiges
  deriving DecidableEq, Repr

/-- Im Außerstreitverfahren ist die einredeweise Geltendmachung von nicht in diesem Verfahren zu entscheidenden Gegenforderungen unzulässig (OGH RS0006058, weil eine dem
    Abs 3 entsprechende Bestimmung fehlt): `ausgeschlossen`; im streitigen Verfahren regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 391 Abs 3. -/
def einredeweiseGegenforderung : Verfahrensart → Ausgang
  | .ausserstreitiges => .ausgeschlossen
  | .streitiges => .nichtGeregelt

/-! ## Wirkung des Teilurteils (§ 392) -/

/-- Wofür ein Teilurteil als selbständiges Urteil gilt. -/
inductive Zweck392 where
  | rechtsmittel
  | exekution
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 392 Abs 1:** Jedes Teilurteil ist in Betreff der Rechtsmittel und der Exekution als selbständiges Urteil zu betrachten (`besteht`); für andere Zwecke
    sagt der Absatz nichts.
    * @key p392/abs1 -/
def alsSelbstaendigesUrteil : Zweck392 → Ausgang
  | .rechtsmittel => .besteht
  | .exekution => .besteht
  | .sonstiges => .nichtGeregelt

/-- **§ 392 Abs 2:** § 52 Abs 2 gilt auch in Ansehung der Nebengebühren des Anspruchs oder Teilanspruchs, über die mittels Teilurteils erkannt wurde: Die Verweisung
    übernimmt die Zielnorm (`Kostenentscheidung48.vorbehaltZulaessig`) für die Nebengebühren (Satz `nebengebuehren_wie_hauptsache`).
    * @key p392/abs2 -/
def vorbehaltBeiNebengebuehren (e : Entscheidung52) : Vorbehalt52 := Kostenentscheidung48.vorbehaltZulaessig e

/-- Tatsachenfeststellungen und Rechtsansichten im Teilurteil binden das weitere Verfahren für sich allein nicht (OGH RS0040956): `ausgeschlossen`, wenn sie nur im
    Teilurteil getroffen wurden; sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 392. -/
def bindungFuerWeiteresVerfahren (nurImTeilurteilGetroffen : Bool) : Ausgang :=
  if nurImTeilurteilGetroffen then .ausgeschlossen else .nichtGeregelt

/-- Der für die Bagatellgrenze maßgebende Streitwert nach Teilurteilen ist der des Teilurteils, nicht der ursprüngliche Gesamtstreitwert (OGH RS0040950); Cent.
    Der Gesamtstreitwert ist unerheblich (Satz `streitwert_unabhaengig_vom_gesamtstreitwert`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 392 (Streitwert und § 501). -/
def massgeblicherStreitwert (_gesamtstreitwert teilstreitwert : Nat) : Nat := teilstreitwert

/-- Liegt das Teilurteil im Bagatellbereich des § 501 (Streitwert höchstens die Grenze am Tag der Entscheidung, `Verfahrensgang.grenzeBagatelle`)?
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 392 (RS0040950). -/
def imBagatellbereich (entscheidungErsteInstanz : Datum) (gesamtstreitwert teilstreitwert : Nat) : Bool :=
  decide (massgeblicherStreitwert gesamtstreitwert teilstreitwert ≤ Verfahrensgang.grenzeBagatelle entscheidungErsteInstanz)

/-! ## Zwischenurteil (§ 393, § 393a) -/

/-- Welche Art Urteil (für die Wirkungen des Abs 3). -/
inductive Urteilsart393 where
  | teilurteil
  | zwischenurteilGrund
  | zwischenurteilFeststellung
  | zwischenurteilVerjaehrung
  deriving DecidableEq, Repr

/-- **§ 393 Abs 1:** Ist ein Anspruch nach Grund und Betrag streitig und die Verhandlung zunächst bloß in Ansehung des Grundes zur Entscheidung reif (Wertung),
    kann das Gericht vorab über den Grund durch Urteil entscheiden (Zwischenurteil), auch wenn noch strittig ist, ob der Anspruch überhaupt mit irgendeinem Betrag
    zu Recht besteht. Ist nicht beides streitig, regelt die Vorschrift nichts.
    * @key p393/abs1 -/
def zwischenurteilUeberGrund (grundUndBetragStreitig : Bool) (grundReif : Wertung) : Ausgang :=
  if grundUndBetragStreitig then Ausgang.ausWertung grundReif else .nichtGeregelt

/-- Rechtssatz RS0102003 zu Abs 1 (letzter Halbsatz): Bei einem Schadenersatzanspruch ist ein Zwischenurteil nicht möglich, wenn noch nicht feststeht, dass das
    vorgeworfene Verhalten einen Schaden verursacht hat (`ausgeschlossen`); steht der Schadenseintritt fest, entscheidet die Reife des Grundes (Wertung). Der Wortlaut
    des Abs 1 sagt das nicht (Spannung im Kopf).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393 Abs 1. -/
def zwischenurteilBeiSchaden (schadenseintrittFeststeht : Bool) (grundReif : Wertung) : Ausgang :=
  if schadenseintrittFeststeht then Ausgang.ausWertung grundReif else .ausgeschlossen

/-- Rechtssatz RS0040990: Ein Zwischenurteil über Teilansprüche ist nur zulässig, wenn sämtliche anspruchsbegründenden und anspruchsvernichtenden Umstände bezüglich
    dieser Teile geprüft worden sind (sonst `ausgeschlossen`); sind sie geprüft, entscheidet die Reife (Wertung).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393 und § 391. -/
def zwischenurteilBeiTeilanspruch (alleUmstaendeGeprueft : Bool) (grundReif : Wertung) : Ausgang :=
  if alleUmstaendeGeprueft then Ausgang.ausWertung grundReif else .ausgeschlossen

/-- Ein Vorbringen im Verfahren über den Grund. -/
inductive Vorbringen393 where
  | rechtserzeugendeTatsache
  | einwendungDieDenBestandBeruehrt
  | gegenforderungEinwendung
  | einwendungNurZurHoehe
  deriving DecidableEq, Repr

/-- Zum Grund des Anspruchs gehören alle rechtserzeugenden Tatsachen und alle Einwendungen, die den Bestand berühren (OGH RS0122728, RS0040743), und die Gegenforderungen
    (RS0040935: erst erledigt, dann Zwischenurteil); eine Einwendung nur zur Höhe gehört nach diesen Rechtssätzen nicht dazu (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393 Abs 1. -/
def gehoertZumGrund : Vorbringen393 → Ausgang
  | .rechtserzeugendeTatsache => .besteht
  | .einwendungDieDenBestandBeruehrt => .besteht
  | .gegenforderungEinwendung => .besteht
  | .einwendungNurZurHoehe => .nichtGeregelt

/-- Wird Mitverschulden des Klägers eingewendet, kann ein Zwischenurteil nur gefällt werden, wenn gleichzeitig über das Mitverschulden und das Ausmaß der Schadensteilung
    entschieden wird (OGH RS0106185); sonst `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393 Abs 1. -/
def zwischenurteilBeiMitverschulden (mitverschuldenEingewendet zugleichUeberMitverschuldenUndTeilung : Bool) : Ausgang :=
  if mitverschuldenEingewendet && !zugleichUeberMitverschuldenUndTeilung then .ausgeschlossen else .nichtGeregelt

/-- Fall des Abs 2: § 236 oder § 259 (Feststellungsantrag). -/
inductive Feststellung393 where
  | p236
  | p259
  | anderer
  deriving DecidableEq, Repr

/-- **§ 393 Abs 2:** Im Fall der §§ 236 und 259 kann durch ein der Entscheidung der Hauptsache vorausgehendes Zwischenurteil über das Bestehen oder Nichtbestehen eines
    Rechtsverhältnisses oder Rechtes entschieden werden, sobald die Verhandlung über den Feststellungsantrag zur Entscheidung reif ist (Wertung); in anderen Fällen
    regelt Abs 2 nichts.
    * @key p393/abs2 -/
def zwischenurteilUeberFeststellung (f : Feststellung393) (feststellungsantragReif : Wertung) : Ausgang :=
  match f with
  | .anderer => .nichtGeregelt
  | _ => Ausgang.ausWertung feststellungsantragReif

/-- **§ 393 Abs 3 Satz 1:** Die im Sinn der beiden ersten Absätze erlassenen Urteile sind in Betreff der Rechtsmittel als Endurteile anzusehen (`besteht`); über § 393a
    Satz 2 sinngemäß auch das Zwischenurteil zur Verjährung. Für das Teilurteil sagt § 393 nichts (es gilt § 392 Abs 1).
    * @key p393/abs3/satz1 -/
def alsEndurteilImRechtsmittel : Urteilsart393 → Ausgang
  | .teilurteil => .nichtGeregelt
  | .zwischenurteilGrund => .besteht
  | .zwischenurteilFeststellung => .besteht
  | .zwischenurteilVerjaehrung => .besteht

/-- **§ 393 Abs 3 Satz 2 und 3:** Durch die Erhebung der Berufung oder Revision gegen ein Zwischenurteil nach Abs 1 wird die weitere Verhandlung über die Klage bis zur
    Rechtskraft gehemmt (`besteht`); in allen anderen Fällen (Abs 2) nimmt die Verhandlung der Hauptsache ungeachtet des Rechtsmittels ihren Fortgang (`ausgeschlossen`:
    keine Hemmung). Für das Zwischenurteil zur Verjährung gilt Satz 2 sinngemäß (§ 393a Satz 2). Ohne Rechtsmittel regelt Abs 3 nichts.
    * @key p393/abs3/satz2
    * @key p393/abs3/satz3 -/
def verhandlungGehemmt (u : Urteilsart393) (rechtsmittelErhoben : Bool) : Ausgang :=
  if rechtsmittelErhoben then
    match u with
    | .teilurteil => .nichtGeregelt
    | .zwischenurteilGrund => .besteht
    | .zwischenurteilVerjaehrung => .besteht
    | .zwischenurteilFeststellung => .ausgeschlossen
  else .nichtGeregelt

/-- **§ 393 Abs 3 Satz 4:** In den Fällen des Satzes 3 kann das Gericht anordnen, die weitere Verhandlung bis zur Rechtskraft des Zwischenurteils auszusetzen, wenn ein für die
    Entscheidung der Hauptsache wesentliches Rechtsverhältnis oder Recht für nicht begründet erkannt wurde (beides: das Erkennen als Tatsache, die Wesentlichkeit als Wertung).
    Außerhalb der Fälle des Satzes 3 regelt der Satz nichts.
    * @key p393/abs3/satz4 -/
def aussetzungAnordnen (u : Urteilsart393) (fuerNichtBegruendetErkannt : Bool) (fuerHauptsacheWesentlich : Wertung) : Ausgang :=
  match u with
  | .zwischenurteilFeststellung => Ausgang.ausWertung (Wertung.und (Wertung.ofBool fuerNichtBegruendetErkannt) fuerHauptsacheWesentlich)
  | _ => .nichtGeregelt

/-- **§ 393 Abs 3 Satz 5:** Die Anordnung der Aussetzung kann durch ein Rechtsmittel nicht angefochten werden (`ausgeschlossen`); ohne Anordnung regelt der Satz nichts.
    * @key p393/abs3/satz5 -/
def aussetzungsanordnungAnfechtbar (angeordnet : Bool) : Ausgang :=
  if angeordnet then .ausgeschlossen else .nichtGeregelt

/-- **§ 393 Abs 4:** In Ansehung der Kosten findet § 52 Abs 4 sinngemäß Anwendung: Wie beim Teilurteil ist auszusprechen, inwiefern die Kostenentscheidung vorbehalten bleibt
    (`Kostenentscheidung48.teilurteilKosten`; „nicht in der Lage“ ist eine Wertung).
    * @key p393/abs4 -/
def kostenBeiZwischenurteil (gleichzeitigMoeglich : Wertung) : Teilurteil52 := Kostenentscheidung48.teilurteilKosten gleichzeitigMoeglich

/-- Die Berufung gegen ein stattgebendes Zwischenurteil wird bestätigt: Über die Kosten des Rechtsmittelverfahrens ist nicht zu entscheiden (OGH RS0035896): `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393 Abs 4. -/
def kostenDesRechtsmittelverfahrens (bestaetigtStattgebendesZwischenurteil : Bool) : Ausgang :=
  if bestaetigtStattgebendesZwischenurteil then .ausgeschlossen else .nichtGeregelt

/-- Ein prozessualer Verstoß durch die Fällung eines Zwischenurteils muss ausdrücklich gerügt werden, um im Rechtsmittelverfahren beachtet zu werden, von Amts wegen wird er nicht
    beachtet (OGH RS0040918): Die ausdrückliche Rüge ist eine notwendige Bedingung (‚um … Beachtung finden zu können‘): ohne Rüge ist die Beachtung `ausgeschlossen`; mit Rüge folgt daraus
    nicht schon, dass der Verstoß beachtlich ist (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393. -/
def verstossNurBeiRuegeBeachtlich (ausdruecklichGeruegt : Bool) : Ausgang :=
  if ausdruecklichGeruegt then .nichtGeregelt else .ausgeschlossen

/-- **§ 393a Satz 1:** Wird der Einwand der Verjährung erhoben, kann das Gericht von Amts wegen oder auf Antrag über ihn gesondert mit Urteil entscheiden, soweit die Klage
    nicht aus diesem Grund abzuweisen ist (Wertung). Nach dem Rechtssatz RS0129001 hat ein solches Zwischenurteil nur zu ergehen, wenn zumindest ein schlüssiges
    Tatsachenvorbringen des Klägers zum Anspruchsgrund vorliegt (Wertung); sonst wäre die Klage abzuweisen. Ohne Verjährungseinwand regelt die Vorschrift nichts.
    * @key p393a/t1/satz1 -/
def zwischenurteilUeberVerjaehrung (verjaehrungseinwandErhoben : Bool) (klageAusDiesemGrundAbzuweisen schluessigesVorbringenZumGrund : Wertung) : Ausgang :=
  if verjaehrungseinwandErhoben then
    Ausgang.ausWertung (Wertung.und (Wertung.nicht klageAusDiesemGrundAbzuweisen) schluessigesVorbringenZumGrund)
  else .nichtGeregelt

/-- **§ 393a Satz 2:** § 393 Abs 3 erster und zweiter Satz sind sinngemäß anzuwenden: Das Zwischenurteil zur Verjährung ist im Rechtsmittel ein Endurteil, und das
    Rechtsmittel hemmt die weitere Verhandlung (`alsEndurteilImRechtsmittel`, `verhandlungGehemmt` mit `Urteilsart393.zwischenurteilVerjaehrung`).
    * @key p393a/t1/satz2 -/
def verjaehrungZwischenurteilWirkung (rechtsmittelErhoben : Bool) : Ausgang × Ausgang :=
  (alsEndurteilImRechtsmittel .zwischenurteilVerjaehrung, verhandlungGehemmt .zwischenurteilVerjaehrung rechtsmittelErhoben)

/-- Der Kostenvorbehalt nach § 393 Abs 4 gilt auch für das Zwischenurteil zur Verjährung (OGH RS0128615).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 393a. -/
def kostenBeiVerjaehrungszwischenurteil (gleichzeitigMoeglich : Wertung) : Teilurteil52 := kostenBeiZwischenurteil gleichzeitigMoeglich

/-! ## Verzichtsurteil (§ 394) und Anerkenntnisurteil (§ 395) -/

/-- Was der Kläger erklärt hat. -/
inductive Erklaerung394 where
  /-- Verzicht auf den geltend gemachten Anspruch. -/
  | verzichtAufAnspruch
  /-- Einschränkung des Klagebegehrens (zulässig in jeder Lage ohne Zustimmung, kein Verzicht: OGH RS0039593). -/
  | einschraenkungDesBegehrens
  deriving DecidableEq, Repr

/-- **§ 394 Abs 1:** Verzichtet der Kläger bei der mündlichen Streitverhandlung auf den Anspruch, ist die Klage auf Antrag des Beklagten auf Grund des Verzichts durch Urteil
    abzuweisen (`besteht`, Pflicht). Eine bloße Einschränkung des Begehrens rechtfertigt kein Verzichtsurteil (OGH RS0039593, RS0039689: `ausgeschlossen`); ohne Verzicht bei der
    mündlichen Streitverhandlung oder ohne Antrag regelt der Absatz nichts.
    * @key p394/abs1 -/
def verzichtsurteil (e : Erklaerung394) (beiMuendlicherStreitverhandlung antragDesBeklagten : Bool) : Ausgang :=
  match e with
  | .einschraenkungDesBegehrens => .ausgeschlossen
  | .verzichtAufAnspruch => if beiMuendlicherStreitverhandlung && antragDesBeklagten then .besteht else .nichtGeregelt

/-- **§ 394 Abs 2:** Bezieht sich der Verzicht nur auf einen von mehreren Ansprüchen oder auf einen Teil eines Anspruchs, kann auf Antrag ein Teilurteil auf Grund des
    Verzichts erlassen werden (`besteht`, Befugnis); sonst regelt der Absatz nichts.
    * @key p394/abs2 -/
def verzichtsteilurteil (verzichtNurAufEinenAnspruchOderTeil antragGestellt : Bool) : Ausgang :=
  if verzichtNurAufEinenAnspruchOderTeil && antragGestellt then .besteht else .nichtGeregelt

/-- Ein Urteil auf Grund einer Parteiendisposition über den Anspruch (Verzicht, Anerkenntnis) ist in gleicher Weise der materiellen Rechtskraft teilhaft wie ein Urteil nach
    kontradiktorischem Verfahren (OGH RS0120239): `besteht` (gleiche Bindungswirkung).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 394. -/
def bindungWieKontradiktorisch (aufParteiendispositionBeruhend : Bool) : Ausgang :=
  if aufParteiendispositionBeruhend then .besteht else .nichtGeregelt

/-- Verzicht und Anerkenntnis können aus materiell-rechtlichen Gründen vor Schluss der mündlichen Verhandlung bekämpft und auf den dem materiellen Recht entsprechenden Umfang
    eingeschränkt oder widerrufen werden (OGH RS0037322): `besteht` vor dem Schluss, danach regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 394 und § 395. -/
def erklaerungBekaempfbar (schlussDerVerhandlungErreicht : Bool) : Ausgang :=
  if schlussDerVerhandlungErreicht then .nichtGeregelt else .besteht

/-- Die Lage für das Anerkenntnisurteil (alle Felder Pflichtfelder). -/
structure Anerkenntnis395 where
  /-- Der Beklagte hat bei der mündlichen Streitverhandlung anerkannt. -/
  beiMuendlicherStreitverhandlung : Bool
  /-- Der Kläger hat den Antrag auf Anerkenntnisurteil gestellt (OGH RS0040816: ohne Antrag darf es nicht ergehen). -/
  antragDesKlaegers : Bool
  /-- Das Anerkenntnis ist eindeutig und unbedingt (vorbehaltlos; OGH RS0119634), eine Wertung. -/
  eindeutigUndUnbedingt : Wertung
  /-- Der Anerkennende ist ein notwendiger Streitgenosse, dessen Anerkenntnis gegen den Willen der anderen erfolgt (OGH RS0035701). -/
  notwendigerStreitgenosseGegenDenWillenDerAnderen : Bool
  deriving DecidableEq, Repr

/-- **§ 395:** Erkennt der Beklagte den Anspruch bei der mündlichen Streitverhandlung ganz oder zum Teil an, ist auf Antrag des Klägers dem Anerkenntnis gemäß durch Urteil zu entscheiden
    (`besteht`, Pflicht). Ohne Antrag darf es nicht ergehen (OGH RS0040816, `ausgeschlossen`), ebenso nicht gegen einen notwendigen Streitgenossen, der gegen den Willen der anderen
    anerkennt (RS0035701). Ob das Anerkenntnis eindeutig und unbedingt ist, ist eine Wertung (RS0119634: auch in dritter Instanz möglich); ohne Anerkenntnis bei der Verhandlung
    regelt die Vorschrift nichts.
    * @key p395 -/
def anerkenntnisurteil (l : Anerkenntnis395) : Ausgang :=
  if !l.beiMuendlicherStreitverhandlung then .nichtGeregelt
  else if !l.antragDesKlaegers then .ausgeschlossen
  else if l.notwendigerStreitgenosseGegenDenWillenDerAnderen then .ausgeschlossen
  else Ausgang.ausWertung l.eindeutigUndUnbedingt

/-- Dem Anerkenntnis gemäß ist in der Höhe des Anerkannten zu entscheiden, nie darüber hinaus: Das Anerkenntnis hat über seinen Inhalt hinaus keine Wirkung (OGH RS0032733); Beträge in Cent.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 395. -/
def anerkenntnisUmfang (begehrt anerkannt : Nat) : Nat := min begehrt anerkannt

/-- Aus einer Teilzahlung allein ist die Anerkennung der Restschuld nicht zu erschließen (OGH RS0014276): Der Schluss aus der Teilzahlung allein ist `ausgeschlossen`. Das sagt nichts darüber, ob die
    Restschuld auf andere Weise anerkannt wurde, und ist kein Schluss darauf, dass sie nicht anerkannt ist; liegt mehr als die Teilzahlung vor, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 395. -/
def restschuldAusTeilzahlungAllein (nurTeilzahlung : Bool) : Ausgang :=
  if nurTeilzahlung then .ausgeschlossen else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- § 391 Abs 1: Alle erfassten Gegenstände; Anerkennung geht der offenen Reife vor (feststehend schlägt offen), ohne beides regelt Abs 1 nichts, beim ganzen einzigen Anspruch gilt Abs 1 nicht. -/
theorem teilurteil_391_abs1_beispiele :
    teilurteilMoeglich .einzelnerAnspruch false .ja = .besteht ∧
    teilurteilMoeglich .einzelnerAnspruch false .nein = .nichtGeregelt ∧
    teilurteilMoeglich .einzelnerAnspruch false .offen = .offen ∧
    teilurteilMoeglich .einzelnerAnspruch true .nein = .besteht ∧
    teilurteilMoeglich .einzelnerAnspruch true .offen = .besteht ∧
    teilurteilMoeglich .hauptOderEventualbegehren false .ja = .besteht ∧
    teilurteilMoeglich .teilEinesAnspruchs true .nein = .besteht ∧
    teilurteilMoeglich .teilEinesAnspruchs false .offen = .offen ∧
    teilurteilMoeglich .ganzerEinzigerAnspruch true .ja = .nichtGeregelt ∧
    teilurteilMoeglich .ganzerEinzigerAnspruch false .offen = .nichtGeregelt := by decide

/-- Die Reife der Teilentscheidung ist monoton in der Wertung (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem teilurteilMoeglich_monoton (g : Gegenstand391) (b : Bool) :
    Monoton (fun w : Wertung => teilurteilMoeglich g b w) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases g <;> cases b <;> cases z <;> cases z' <;> revert h <;> decide

/-- Die Außerstreitstellung durch Anerkennung genügt für jeden erfassten Gegenstand, was immer die Reife ist (Annahme zu Abs 1). -/
theorem anerkennung_genuegt_fuer_jeden_gegenstand (g : Gegenstand391) (w : Wertung) (h : gegenstandErfasst g = true) :
    teilurteilMoeglich g true w = .besteht := by
  cases g <;> simp_all [teilurteilMoeglich, gegenstandErfasst, Ausgang.ausWertung, Wertung.oder, Wertung.ofBool]

/-- § 391 Abs 2: Nur die Klage oder nur die Widerklage reif; beide oder keine reif regelt Abs 2 nicht; ohne Widerklage nichts. -/
theorem teilurteil_391_abs2_beispiele :
    teilurteilBeiWiderklage true .ja .nein = .besteht ∧
    teilurteilBeiWiderklage true .nein .ja = .besteht ∧
    teilurteilBeiWiderklage true .ja .ja = .nichtGeregelt ∧
    teilurteilBeiWiderklage true .nein .nein = .nichtGeregelt ∧
    teilurteilBeiWiderklage true .offen .ja = .offen ∧
    teilurteilBeiWiderklage true .ja .offen = .offen ∧
    teilurteilBeiWiderklage true .offen .nein = .offen ∧
    teilurteilBeiWiderklage false .ja .nein = .nichtGeregelt := by decide

/-- Abs 2 ist nicht dasselbe wie „eine von beiden reif“: Sind beide reif, gilt § 390 (kein Teilurteil nach Abs 2). -/
theorem beide_reif_kein_teilurteil_nach_abs2 : teilurteilBeiWiderklage true .ja .ja ≠ .besteht := by decide

/-- § 391 Abs 3: Prozessuale Einrede ohne rechtlichen Zusammenhang und reifer Klagsanspruch; außerprozessuale Aufrechnung ausgeschlossen; ohne Gegenforderung nichts. -/
theorem teilurteil_391_abs3_beispiele :
    teilurteilBeiGegenforderung .prozessualEingewendet .nein .ja = .besteht ∧
    teilurteilBeiGegenforderung .prozessualEingewendet .ja .ja = .nichtGeregelt ∧
    teilurteilBeiGegenforderung .prozessualEingewendet .nein .nein = .nichtGeregelt ∧
    teilurteilBeiGegenforderung .prozessualEingewendet .offen .ja = .offen ∧
    teilurteilBeiGegenforderung .prozessualEingewendet .nein .offen = .offen ∧
    teilurteilBeiGegenforderung .prozessualEingewendet .offen .nein = .nichtGeregelt ∧
    teilurteilBeiGegenforderung .ausserprozessualErklaert .nein .ja = .ausgeschlossen ∧
    teilurteilBeiGegenforderung .keine .nein .ja = .nichtGeregelt ∧
    verhandlungUeberGegenforderungFortsetzen true .prozessualEingewendet = .besteht ∧
    verhandlungUeberGegenforderungFortsetzen false .prozessualEingewendet = .nichtGeregelt ∧
    verhandlungUeberGegenforderungFortsetzen true .ausserprozessualErklaert = .nichtGeregelt ∧
    verhandlungUeberGegenforderungFortsetzen true .keine = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Steht fest, dass die Gegenforderung im rechtlichen Zusammenhang steht, ist ein Teilurteil nach Abs 3 nicht möglich, was immer die Reife ist. -/
theorem zusammenhang_schlaegt_offene_reife (w : Wertung) :
    teilurteilBeiGegenforderung .prozessualEingewendet .ja w = .nichtGeregelt := by
  cases w <;> decide

/-- Die Bestimmtheit der Gegenforderung und die Grenzen der Entscheidung über sie (OGH RS0034059, RS0037570, RS0040941, RS0006058). -/
theorem aufrechnung_rechtsprechung_beispiele :
    gegenforderungBestimmtGenug .ziffernmaessigBestimmt = .nichtGeregelt ∧
    gegenforderungBestimmtGenug .nichtZiffernmaessig = .ausgeschlossen ∧
    gegenforderungBestimmtGenug .pauschalAusMehrerenGegenforderungen = .ausgeschlossen ∧
    entscheidungsgrenzeGegenforderung 10000 4000 = 4000 ∧
    entscheidungsgrenzeGegenforderung 10000 10000 = 10000 ∧
    entscheidungsgrenzeGegenforderung 10000 10001 = 10000 ∧
    einredeweiseGegenforderung .ausserstreitiges = .ausgeschlossen ∧
    einredeweiseGegenforderung .streitiges = .nichtGeregelt := by decide

/-- Über die Gegenforderung wird nie über die Höhe der Hauptforderung hinaus entschieden (OGH RS0040941). -/
theorem gegenforderung_nie_ueber_hauptforderung (h g : Nat) : entscheidungsgrenzeGegenforderung h g ≤ h := by
  unfold entscheidungsgrenzeGegenforderung; omega

/-- § 392 Abs 1 und 2 und die Rechtssätze RS0040956 und RS0040950. -/
theorem teilurteil_392_beispiele :
    alsSelbstaendigesUrteil .rechtsmittel = .besteht ∧
    alsSelbstaendigesUrteil .exekution = .besteht ∧
    alsSelbstaendigesUrteil .sonstiges = .nichtGeregelt ∧
    bindungFuerWeiteresVerfahren true = .ausgeschlossen ∧
    bindungFuerWeiteresVerfahren false = .nichtGeregelt ∧
    massgeblicherStreitwert 900000 100000 = 100000 := by decide

/-- Die Verweisung des Abs 2 übernimmt § 52 Abs 2: Für die Nebengebühren gilt dasselbe wie für die Hauptsache. Definition ausgesprochen, Beweis `rfl`. -/
theorem nebengebuehren_wie_hauptsache (e : Entscheidung52) : vorbehaltBeiNebengebuehren e = Kostenentscheidung48.vorbehaltZulaessig e := rfl

/-- Der Vorbehalt beim Versäumungsurteil ist auch für die Nebengebühren unzulässig (§ 52 Abs 2 Satz 2 über § 392 Abs 2). -/
theorem nebengebuehren_vorbehalt_beim_versaeumungsurteil (anf : Bool) (z : Wertung) :
    vorbehaltBeiNebengebuehren ⟨.versaeumungsurteil, anf, z⟩ = .ausgeschlossen := by
  cases anf <;> cases z <;> decide

/-- Der Gesamtstreitwert ist für den maßgebenden Streitwert unerheblich (OGH RS0040950). Definition ausgesprochen, Beweis `rfl`. -/
theorem streitwert_unabhaengig_vom_gesamtstreitwert (a b t : Nat) : massgeblicherStreitwert a t = massgeblicherStreitwert b t := rfl

/-- Der Bagatellbereich knüpft an das Teilurteil an: Streitwert 100 000 Cent (1 000 Euro) liegt im Bagatellbereich, auch wenn der Gesamtstreitwert 900 000 Cent
    (9 000 Euro) beträgt; die Grenze 270 000 Cent (bis 2026) ist erreicht, 270 001 liegt darüber; ab 2027 gilt 350 000. -/
theorem bagatellbereich_beispiele :
    imBagatellbereich ⟨2026, 12, 18⟩ 900000 100000 = true ∧
    imBagatellbereich ⟨2026, 12, 18⟩ 900000 270000 = true ∧
    imBagatellbereich ⟨2026, 12, 18⟩ 900000 270001 = false ∧
    imBagatellbereich ⟨2027, 1, 1⟩ 900000 350000 = true ∧
    imBagatellbereich ⟨2027, 1, 1⟩ 900000 350001 = false := by decide

/-- § 393 Abs 1 und die Rechtssätze zu ihm. -/
theorem zwischenurteil_393_abs1_beispiele :
    zwischenurteilUeberGrund true .ja = .besteht ∧
    zwischenurteilUeberGrund true .nein = .nichtGeregelt ∧
    zwischenurteilUeberGrund true .offen = .offen ∧
    zwischenurteilUeberGrund false .ja = .nichtGeregelt ∧
    zwischenurteilBeiSchaden false .ja = .ausgeschlossen ∧
    zwischenurteilBeiSchaden true .ja = .besteht ∧
    zwischenurteilBeiSchaden true .offen = .offen ∧
    zwischenurteilBeiTeilanspruch false .ja = .ausgeschlossen ∧
    zwischenurteilBeiTeilanspruch true .ja = .besteht ∧
    zwischenurteilBeiTeilanspruch true .nein = .nichtGeregelt ∧
    gehoertZumGrund .rechtserzeugendeTatsache = .besteht ∧
    gehoertZumGrund .einwendungDieDenBestandBeruehrt = .besteht ∧
    gehoertZumGrund .gegenforderungEinwendung = .besteht ∧
    gehoertZumGrund .einwendungNurZurHoehe = .nichtGeregelt ∧
    zwischenurteilBeiMitverschulden true false = .ausgeschlossen ∧
    zwischenurteilBeiMitverschulden true true = .nichtGeregelt ∧
    zwischenurteilBeiMitverschulden false false = .nichtGeregelt := by decide

/-- Wortlaut und Rechtssatz RS0102003 gehen bei offenem Schadenseintritt auseinander: Der Wortlaut ließe das Zwischenurteil zu, der Rechtssatz schließt es aus. -/
theorem wortlaut_und_rechtssatz_zum_schadenseintritt :
    zwischenurteilUeberGrund true .ja = .besteht ∧ zwischenurteilBeiSchaden false .ja = .ausgeschlossen := by decide

/-- Die Zwischenurteile nach Abs 1 und bei Schaden sind monoton in der Wertung. -/
theorem zwischenurteilBeiSchaden_monoton (b : Bool) : Monoton (fun w : Wertung => zwischenurteilBeiSchaden b w) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases b <;> cases z <;> cases z' <;> revert h <;> decide

/-- § 393 Abs 2: §§ 236 und 259 kommen in Betracht, andere Fälle regelt Abs 2 nicht. -/
theorem zwischenurteil_393_abs2_beispiele :
    zwischenurteilUeberFeststellung .p236 .ja = .besteht ∧
    zwischenurteilUeberFeststellung .p259 .ja = .besteht ∧
    zwischenurteilUeberFeststellung .p259 .nein = .nichtGeregelt ∧
    zwischenurteilUeberFeststellung .p236 .offen = .offen ∧
    zwischenurteilUeberFeststellung .anderer .ja = .nichtGeregelt := by decide

/-- § 393 Abs 3 Satz 1 bis 3 und § 393a Satz 2: Endurteil im Rechtsmittel; Hemmung nur beim Zwischenurteil über den Grund (und die Verjährung), nicht beim Feststellungs-Zwischenurteil. -/
theorem zwischenurteil_393_abs3_beispiele :
    alsEndurteilImRechtsmittel .teilurteil = .nichtGeregelt ∧
    alsEndurteilImRechtsmittel .zwischenurteilGrund = .besteht ∧
    alsEndurteilImRechtsmittel .zwischenurteilFeststellung = .besteht ∧
    alsEndurteilImRechtsmittel .zwischenurteilVerjaehrung = .besteht ∧
    verhandlungGehemmt .zwischenurteilGrund true = .besteht ∧
    verhandlungGehemmt .zwischenurteilGrund false = .nichtGeregelt ∧
    verhandlungGehemmt .zwischenurteilVerjaehrung true = .besteht ∧
    verhandlungGehemmt .zwischenurteilFeststellung true = .ausgeschlossen ∧
    verhandlungGehemmt .zwischenurteilFeststellung false = .nichtGeregelt ∧
    verhandlungGehemmt .teilurteil true = .nichtGeregelt ∧
    verjaehrungZwischenurteilWirkung true = (.besteht, .besteht) ∧
    verjaehrungZwischenurteilWirkung false = (.besteht, .nichtGeregelt) := by decide

/-- § 393 Abs 3 Satz 4 und 5: Aussetzung nur im Fall des Satzes 3; die Anordnung ist unanfechtbar. -/
theorem aussetzung_beispiele :
    aussetzungAnordnen .zwischenurteilFeststellung true .ja = .besteht ∧
    aussetzungAnordnen .zwischenurteilFeststellung false .ja = .nichtGeregelt ∧
    aussetzungAnordnen .zwischenurteilFeststellung true .nein = .nichtGeregelt ∧
    aussetzungAnordnen .zwischenurteilFeststellung true .offen = .offen ∧
    aussetzungAnordnen .zwischenurteilGrund true .ja = .nichtGeregelt ∧
    aussetzungsanordnungAnfechtbar true = .ausgeschlossen ∧
    aussetzungsanordnungAnfechtbar false = .nichtGeregelt := by decide

/-- § 393 Abs 4 und § 393a: Kostenvorbehalt wie beim Teilurteil; Rechtssätze zu den Kosten und zur Rüge. -/
theorem zwischenurteil_kosten_beispiele :
    kostenBeiZwischenurteil .ja = .gleichzeitigEntschieden ∧
    kostenBeiZwischenurteil .nein = .vorbehaltImUrteilAuszusprechen ∧
    kostenBeiZwischenurteil .offen = .offen ∧
    kostenBeiVerjaehrungszwischenurteil .nein = .vorbehaltImUrteilAuszusprechen ∧
    kostenDesRechtsmittelverfahrens true = .ausgeschlossen ∧
    kostenDesRechtsmittelverfahrens false = .nichtGeregelt ∧
    verstossNurBeiRuegeBeachtlich true = .nichtGeregelt ∧
    verstossNurBeiRuegeBeachtlich false = .ausgeschlossen := by decide

/-- Die Kostenregel des Zwischenurteils ist die des Teilurteils (§ 393 Abs 4: „sinngemäße Anwendung“ von § 52 Abs 4); Definition ausgesprochen, Beweis `rfl`. -/
theorem zwischenurteil_kosten_wie_teilurteil (w : Wertung) : kostenBeiZwischenurteil w = Kostenentscheidung48.teilurteilKosten w := rfl

/-- § 393a Satz 1: Verjährungseinwand erhoben; Abweisung aus diesem Grund oder fehlende Schlüssigkeit schließt das Zwischenurteil aus bzw. lässt es offen. -/
theorem zwischenurteil_393a_beispiele :
    zwischenurteilUeberVerjaehrung true .nein .ja = .besteht ∧
    zwischenurteilUeberVerjaehrung true .ja .ja = .nichtGeregelt ∧
    zwischenurteilUeberVerjaehrung true .nein .nein = .nichtGeregelt ∧
    zwischenurteilUeberVerjaehrung true .nein .offen = .offen ∧
    zwischenurteilUeberVerjaehrung true .offen .ja = .offen ∧
    zwischenurteilUeberVerjaehrung true .ja .offen = .nichtGeregelt ∧
    zwischenurteilUeberVerjaehrung false .nein .ja = .nichtGeregelt := by decide

/-- § 394 und die Rechtssätze zum Verzicht. -/
theorem verzichtsurteil_beispiele :
    verzichtsurteil .verzichtAufAnspruch true true = .besteht ∧
    verzichtsurteil .verzichtAufAnspruch true false = .nichtGeregelt ∧
    verzichtsurteil .verzichtAufAnspruch false true = .nichtGeregelt ∧
    verzichtsurteil .einschraenkungDesBegehrens true true = .ausgeschlossen ∧
    verzichtsteilurteil true true = .besteht ∧
    verzichtsteilurteil true false = .nichtGeregelt ∧
    verzichtsteilurteil false true = .nichtGeregelt ∧
    bindungWieKontradiktorisch true = .besteht ∧
    bindungWieKontradiktorisch false = .nichtGeregelt ∧
    erklaerungBekaempfbar false = .besteht ∧
    erklaerungBekaempfbar true = .nichtGeregelt := by decide

/-- § 395: Anerkenntnisurteil; jede Voraussetzung einzeln. -/
theorem anerkenntnisurteil_beispiele :
    anerkenntnisurteil ⟨true, true, .ja, false⟩ = .besteht ∧
    anerkenntnisurteil ⟨true, true, .nein, false⟩ = .nichtGeregelt ∧
    anerkenntnisurteil ⟨true, true, .offen, false⟩ = .offen ∧
    anerkenntnisurteil ⟨true, false, .ja, false⟩ = .ausgeschlossen ∧
    anerkenntnisurteil ⟨true, true, .ja, true⟩ = .ausgeschlossen ∧
    anerkenntnisurteil ⟨false, true, .ja, false⟩ = .nichtGeregelt ∧
    anerkenntnisurteil ⟨false, false, .ja, true⟩ = .nichtGeregelt ∧
    anerkenntnisUmfang 10000 4000 = 4000 ∧
    anerkenntnisUmfang 4000 10000 = 4000 ∧
    anerkenntnisUmfang 5000 5000 = 5000 ∧
    restschuldAusTeilzahlungAllein true = .ausgeschlossen ∧
    restschuldAusTeilzahlungAllein false = .nichtGeregelt := by decide

/-- Ohne Antrag des Klägers ergeht kein Anerkenntnisurteil, was immer sonst zutrifft (OGH RS0040816). -/
theorem ohne_antrag_kein_anerkenntnisurteil (w : Wertung) (s : Bool) :
    anerkenntnisurteil ⟨true, false, w, s⟩ = .ausgeschlossen := by
  cases w <;> cases s <;> decide

/-- Das Anerkenntnisurteil geht nie über das Begehren und nie über das Anerkannte hinaus. -/
theorem anerkenntnis_nie_ueber_begehren_und_anerkanntes (b a : Nat) : anerkenntnisUmfang b a ≤ b ∧ anerkenntnisUmfang b a ≤ a := by
  unfold anerkenntnisUmfang; omega

/-- Die Monotonie des Anerkenntnisurteils in der Wertung der Eindeutigkeit. -/
theorem anerkenntnisurteil_monoton (a b c : Bool) :
    Monoton (fun w : Wertung => anerkenntnisurteil ⟨a, b, w, c⟩) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases b <;> cases c <;> cases z <;> cases z' <;> revert h <;> decide

end AustrianLawLean.ZPO.Teilurteil391
