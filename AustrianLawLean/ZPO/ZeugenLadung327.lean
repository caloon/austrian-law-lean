import AustrianLawLean.ZPO.ZeugnisVerweigerung320

/-!
# Würdigung der Zeugenaussage, Beweisaufnahme durch Richter, Ladung und Vorschuss (§§ 327 bis 332 ZPO)

Das Modul erfasst die freie Würdigung der Zeugenaussage (§ 327), die Aufnahme des Zeugenbeweises durch einen beauftragten oder ersuchten Richter und die Vernehmung in der Wohnung (§ 328), Ausfertigung und Inhalt der Ladung (§ 329), die Ladung von Personen der bewaffneten Macht und von Beamten (§§ 330, 331) und den Kostenvorschuss für die Zeugengebühren samt den Folgen des Nichterlags (§ 332). Wo der Text einen unbestimmten Begriff nennt (förderlich, erhebliche Schwierigkeiten, unverhältnismäßig, thunlich), steht eine **Wertung** mit offenem Ausgang; wo er schweigt, antwortet das Modell `nichtGeregelt`. Beträge sind in Cent gerechnet; die Fristen setzt das Gericht (kein Rechenwert).

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 327 (`NOR12020463`), § 328 (`NOR12020464`), § 329 (`NOR40007670`), § 330 (`NOR40060668`), § 331 (`NOR12039805`), § 332 (`NOR40106064`).

Zitate:
* **§ 327 ZPO:**
  * § 327: „Alle Umstände, welche auf die Unbefangenheit des Zeugen und die Glaubwürdigkeit seiner Aussage von Einfluss sind, hat das Gericht nach freier Überzeugung sorgfältig zu würdigen.“
* **§ 328 ZPO:**
  * § 328 Abs 1 Satz 1: „Die Aufnahme des Zeugenbeweises kann durch einen beauftragten oder ersuchten Richter erfolgen:“
  * § 328 Abs 1 Z 1: „wenn die Vernehmung des Zeugen an Ort und Stelle der Ermittlung der Wahrheit förderlich erscheint;“
  * § 328 Abs 1 Z 2: „wenn die Beweisaufnahme vor dem erkennenden Gerichte erheblichen Schwierigkeiten unterliegen würde;“
  * § 328 Abs 1 Z 3: „wenn die Vernehmung des Zeugen vor dem erkennenden Gerichte mit Rücksicht auf die dem Zeugen zu gewährende Entschädigung für Zeitversäumnis und die ihm zu erstattenden Kosten der Reise und des Aufenthaltes am Orte der Vernehmung einen unverhältnismäßig großen Aufwand verursachen würde;“
  * § 328 Abs 1 Z 4: „wenn der Zeuge an dem Erscheinen vor dem erkennenden Gerichte gehindert ist.“
  * § 328 Abs 2: „Ein Zeuge, welcher infolge Krankheit, Gebrechlichkeit oder aus anderen Gründen außerstande ist, seine Wohnung zum Zwecke der Vernehmung zu verlassen, oder welcher infolge bestehender Anordnungen nicht verpflichtet ist, zur Abgabe einer Zeugenaussage in bürgerlichen Rechtsangelegenheiten im Gerichtshause zu erscheinen, wird in seiner Wohnung vernommen.“
  * § 328 Abs 3: „Mitglieder des kaiserlichen Hauses werden als Zeugen durch den Obersthofmarschall oder außer Wien durch den Präsidenten des Kreis- oder Landesgerichtes ihres Aufenthaltsortes in ihrer Wohnung vernommen.“
  * § 328 Abs 4 Satz 1: „Ungeachtet der im Absatze 1, Z 3, bezeichneten Umstände sind Zeugen auf Antrag zur Vernehmung vor das erkennende Gericht zu laden, wenn sich eine Partei bereit erklärt, den damit verbundenen Aufwand, soweit derselbe die Kosten der Beweisaufnahme durch den ersuchten Richter übersteigt, ohne Anspruch auf Ersatz zu bestreiten.“
  * § 328 Abs 4 Satz 2: „Der Vorsitzende kann anordnen, dass die antragstellende Partei innerhalb einer bestimmten Frist einen von ihm zu bestimmenden Betrag zur Deckung dieses Aufwandes vorschussweise erlege (§.“
  * § 328 Abs 4 Satz 3: „332, Absatz 2).“
* **§ 329 ZPO:**
  * § 329 Abs 1 Satz 1: „Die Ladung eines Zeugen ist vom Gerichte auszufertigen.“
  * § 329 Abs 1 Satz 2: „Die erstmalige Ladung hat ohne Zustellnachweis zu erfolgen.“
  * § 329 Abs 2 Satz 1: „Die Ladung hat nebst der Benennung der Parteien und einer kurzen Bezeichnung des Gegenstandes der Vernehmung die Aufforderung zu enthalten, zur Ablegung eines Zeugnisses bei der gleichzeitig nach Ort und Zeit bestimmten Tagsatzung zu erscheinen.“
  * § 329 Abs 2 Satz 2: „In der Ladungsurkunde sind die gesetzlichen Bestimmungen über die Zeugengebüren sowie die gesetzlichen Folgen des Ausbleibens bekannt zu geben.“
* **§ 330 ZPO:**
  * § 330 Abs 1: „Die Ladung einer in activer Dienstleistung stehenden Person der bewaffneten Macht erfolgt mittels eines an das vorgesetzte Commando des Zeugen oder an das nächste Militärstationscommando gerichteten Ersuchens.“
  * § 330 Abs 2 Satz 1: „Ladungen an selbständige Commandanten der Militärpolizeiwache und der Bundespolizei sind den Commandanten unmittelbar zuzustellen.“
  * § 330 Abs 2 Satz 2: „Wegen der Zustellung der Ladung an andere Mitglieder dieser Körper ist sich an deren Vorgesetzte zu wenden.“
* **§ 331 ZPO:**
  * § 331: „Steht die als Zeuge zu ladende Person in einem öffentlichen Amte oder Dienste und muss voraussichtlich zur Wahrung der Sicherheit oder anderer öffentlicher Interessen eine Stellvertretung während der Verhinderung dieser Person eintreten, so ist gleichzeitig deren unmittelbarer Vorgesetzter von der ergangenen Ladung zu benachrichtigen.“
* **§ 332 ZPO:**
  * § 332 Abs 1 Satz 1: „Ist einem Zeugen voraussichtlich eine Vergütung zu leisten und ist dem Beweisführer nicht die Verfahrenshilfe bewilligt, so hat der Vorsitzende oder der beauftragte oder ersuchte Richter anzuordnen, daß ein von ihm zu bestimmender Betrag zur Deckung des durch die Vernehmung des Zeugen entstehenden Aufwandes vom Beweisführer innerhalb einer bestimmten Frist vorschußweise zu erlegen ist.“
  * § 332 Abs 1 Satz 2: „Hievon ist abzusehen, wenn die vom Staatsschatze in dem Verfahren vorläufig zu leistenden Zeugengebühren insgesamt den Betrag von 200 Euro voraussichtlich nicht übersteigen und mit ihrer Einbringung bestimmt zu rechnen ist.“
  * § 332 Abs 2 Satz 1: „Bei nicht rechtzeitigem Erlag dieses Vorschusses hat die Ausfertigung der Ladung zu unterbleiben und ist die Verhandlung auf Antrag des Gegners ohne Rücksicht auf die ausständige Beweisaufnahme fortzusetzen (§ 279).“
  * § 332 Abs 2 Satz 2: „Der Beschluß, mit dem der Erlag eines Kostenvorschusses aufgetragen wird, ist nur hinsichtlich seiner Höhe und nur dann anfechtbar, wenn der Gesamtbetrag der einer Partei aufgetragenen Vorschüsse 4 000 Euro übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 327 (3 Treffer), § 328 (15 Treffer, 5 nicht abgefragt), § 329 (3), § 330 (0), § 331 (0), § 332 (40 Treffer, 30 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 327, OGH **RS0114627** (`ECLI:AT:OGH0002:2001:RS0114627`, 1Ob4/01x; 2001-01-30): »Ein Gutachten ist grundsätzlich nicht "höherrangig" zu bewerten als die Äußerung eines Kindes im Zuge einer Befundaufnahme, vielmehr ist das Gutachten, das auf einem ganz bestimmten Befund aufzubauen hat, nur eines von vielen Beweismitteln, das ebenso wie alle anderen Beweismittel der freien richterlichen Würdigung unterliegt.« Einordnung: Auch ein Gutachten unterliegt als eines von vielen Beweismitteln der freien richterlichen Würdigung; § 327 selbst nennt nur die Zeugenaussage, die Aussage gilt als Analogie; nicht modelliert.
* § 327, OGH **RS0040227** (`ECLI:AT:OGH0002:1987:RS0040227`, 14ObA66/87; 1987-06-17): »Ein Antrag auf Aufnahme eines indirekten Gegenbeweises zur Erschütterung der Glaubwürdigkeit eines vom Gegner geführten Zeugen setzt voraus, daß zumindest alle jene Umstände aufgezeigt werden, aus denen sich ein Widerspruch zu den Aussagen des vernommenen Zeugen ergeben soll.« Einordnung: Ein Antrag auf indirekten Gegenbeweis zur Erschütterung der Glaubwürdigkeit setzt voraus, dass alle Umstände aufgezeigt werden, aus denen sich der Widerspruch ergeben soll; modelliert in `gegenbeweisantragTauglich`.
* § 328, OGH **RS0036711** (`ECLI:AT:OGH0002:1986:RS0036711`, 1Ob28/86; 10Ob127/00z; 3Ob235/01g; 9Ob106/03h; 10Ob37/15m; 1Ob39/15i; 2015-10-22): »Zeugen sind im Verfahren mündlich zu vernehmen; schriftliche Zeugenaussagen sind dem österreichischen Recht fremd. Schriftliche Zeugenaussagen laufen sowohl dem Grundsatz der Unmittelbarkeit als auch dem Gebot der Mündlichkeit zuwider und sind somit als Beweismittel unzulässig.« Einordnung: Zeugen sind mündlich zu vernehmen, schriftliche Zeugenaussagen sind als Beweismittel unzulässig (auch zu §§ 329 und 340 abgefragt); modelliert in `zeugenaussageZulaessig`.
* § 328, OGH **RS0040610** (`ECLI:AT:OGH0002:1970:RS0040610`, 2Ob287/70; 5Ob46/72; 2Ob199/72 (2Ob200/72); 8Ob8/78; 1Ob154/97x; 1Ob189/03f; 2Ob59/09d; 7Ob99/13d; 2013-06-19): »Keine Mangelhaftigkeit des Berufungsverfahrens, wenn das Berufungsgericht im Rahmen seiner Beweiswiederholung die Protokolle über die Aussage von Zeugen und Parteien, die vom Erstgericht im Rechtshilfeweg vernommen wurden, verliest und dagegen kein Einspruch erhoben wird.« Einordnung: Verliest das Berufungsgericht bei einer Beweiswiederholung die Protokolle über die im Rechtshilfeweg vernommenen Zeugen und Parteien, und wird dagegen kein Einspruch erhoben, liegt keine Mangelhaftigkeit vor; modelliert in `mangelDurchVerlesung`.
* § 328, OGH **RS0040606** (`ECLI:AT:OGH0002:1963:RS0040606`, 4Ob92/63; 4Ob40/79; 1979-05-29): »Die Vorschrift des § 328 ZPO ist auch im arbeitsgerichtlichen Berufungsverfahren bei Einsprache einer Partei gegen die Verlesung der Protokolle über die in erster Instanz aufgenommenen Beweise anzuwenden.« Einordnung: Die Vorschrift gilt auch im arbeitsgerichtlichen Berufungsverfahren bei Einspruch einer Partei gegen die Verlesung der Protokolle; im Modell: mit Einspruch regelt der Rechtssatz nichts weiter (`mangelDurchVerlesung`: `nichtGeregelt`).
* § 328, OGH **RS0040614** (`ECLI:AT:OGH0002:1965:RS0040614`, 6Ob318/65; 8Ob292/66; 1Ob19/68; 8Ob41/69; 2Ob215/69; 5Ob254/69; 7Ob118/70; 2Ob183/70; 2Ob323/70; 1Ob112/72; 8Ob198/72; 1Ob62/73; 8Ob69/74; 7Ob15/75; 2Ob225/75; 8Ob44/76; 2Ob118/76; 3Ob590/76; 8Ob47/77; 4Ob537/77; 8Ob195/77; 8Ob29/78; 4Ob528/79; 7Ob570/80; 1980-04-24): »Das Berufungsgericht ist bei der Würdigung der Aussage eines in erster Instanz vor dem Rechtshilfegericht vernommenen Zeugen frei und nicht an die Würdigung durch das Erstgericht gebunden (vgl EvBl 1958/152 und SZ 22/40).« Einordnung: Das Berufungsgericht ist bei der Würdigung der Aussage eines im Rechtshilfeweg vernommenen Zeugen frei und nicht an die Würdigung des Erstgerichts gebunden; modelliert in `bindungAnWuerdigungErstgericht`.
* § 328, OGH **RS0040584** (`ECLI:AT:OGH0002:1965:RS0040584`, 1Ob34/65; 1965-03-03): »Die Übernahme einer derartigen Verpflichtung setzt eine ausdrückliche Erklärung voraus.« Einordnung: Die Verpflichtung, den Aufwand ohne Anspruch auf Ersatz zu bestreiten (Abs 4 Satz 1), setzt eine ausdrückliche Erklärung voraus; modelliert in `ladungVorErkennendesGericht` (Fall `nichtAusdruecklich`).
* § 328, OGH **RS0040591** (`ECLI:AT:OGH0002:1964:RS0040591`, 6Ob14/64; 1964-01-22): »Liegt der Tatbestand des § 328 Abs 1 Z 2 ZPO vor, so steht den Parteien kein Antragsrecht nach Abs 4 zu.« Einordnung: Liegt der Tatbestand der Z 2 vor, steht den Parteien kein Antragsrecht nach Abs 4 zu; modelliert in `ladungVorErkennendesGericht`.
* § 328, OGH **RS0040409** (`ECLI:AT:OGH0002:1983:RS0040409`, 6Ob824/83; 1983-12-22): »Überträgt der Senat (mit Ausnahme der Parteienvernehmung) sämtliche Beweisaufnahmen - ohne erkennbare Bedachtnahme auf die Umstände, die bei jedem einzelnen Beweismittel für eine Beweisaufnahme außerhalb der Verhandlungstagsatzung sprechen könnten - global einem Senatsmitglied als beauftragtem Richter, stellt eine solche Vorgangsweise im Ergebnis eine Umgehung der Vorschriften über die Senatsbesetzung dar. Ungeachtet des formellen Senatsbeschlusses führt das zu einer Nichtigkeit im Sinne des § 477 Abs 1 Z 2 ZPO.« Einordnung: Überträgt der Senat ohne erkennbare Bedachtnahme auf die Umstände jedes Beweismittels sämtliche Beweisaufnahmen einem Senatsmitglied als beauftragtem Richter, ist das eine Umgehung der Vorschriften über die Senatsbesetzung und führt zur Nichtigkeit nach § 477 Abs 1 Z 2; modelliert in `uebertragungAllerBeweisaufnahmen` (Wertung der Bedachtnahme).
* § 328, OGH **RS0040401** (`ECLI:AT:OGH0002:1958:RS0040401`, 2Ob664/57; 7Ob62/01w; 2001-03-30): »Kein abgesondertes Rechtsmittel, wenn die Vernehmung eines Zeugen im Rechtshilfeweg angeordnet wird. Wenn sich das Gericht die Beschlußfassung über einen Antrag auf Vernehmung von Zeugen vor dem erkennenden Gericht vorbehält, liegt auch keine gerichtliche Entscheidung vor.« Einordnung: Gegen die Anordnung der Vernehmung im Rechtshilfeweg gibt es kein abgesondertes Rechtsmittel, und wenn sich das Gericht die Beschlussfassung vorbehält, liegt keine Entscheidung vor; modelliert in `anordnungImRechtshilfewegAnfechtbar`.
* § 328, gelesen, nicht verwertet: RS0040593 (das ersuchte Gericht kann die Zweckmäßigkeit des Ersuchens nicht prüfen; modelliert in `Beweisaufnahme276.zweckmaessigkeitPruefbar`), RS0040612 (Untersuchungsgrundsatz im Verfahren nach dem UeKindG: nicht alle Zeugen vor dem erkennenden Gericht; anderes Verfahren, nicht Gegenstand dieses Moduls).
* § 329, OGH **RS0104144** (`ECLI:AT:OGH0002:1975:RS0104144`, 7Ob299/74; 10Os4/77; 11Os76/79; 13Os48/81; 13Os202/84; 11Os63/87; 13Os10/91 (13Os11/91); 4Ob542/95; 1995-06-13): »Die Nichtangabe des Vornamens eines Zeugen macht einen Beweisantrag noch nicht untauglich.« Einordnung: Die Nichtangabe des Vornamens eines Zeugen macht einen Beweisantrag noch nicht untauglich; modelliert in `untauglichkeitWegenFehlendemVornamen`.
* § 329, LG für Zivilrechtssachen Wien **RWZ0000100** (`ECLI:AT:LG00003:2006:RWZ0000100`, 40R253/06m; 2006-12-13): »Der Vorname des Zeugen ist im Beweisanbot zwingend bekanntzugeben, zumal die Zwangsfolgen für das Ausbleiben eines ordnungsgemäß geladenen Zeugen nur dann anwendbar sind. Die Nichtladung jenes Zeugen stellt keine Mangelhaftigkeit des Verfahrens dar.« Einordnung: Der Vorname ist im Beweisanbot zwingend bekanntzugeben, weil die Zwangsfolgen des Ausbleibens nur bei ordnungsgemäß geladenem Zeugen anwendbar sind (Entscheidung eines Landesgerichts als Rechtsmittelgericht); steht mit dem OGH-Rechtssatz RS0104144 in Spannung (siehe unten) und wird nicht fest verdrahtet.
* § 332, OGH und OLG, gelesen, nicht verwertet im Einzelnen: RW0000386, RW0000918, RW0001026, RW0000917, RS0132303, RW0000181 (alle zu Aufträgen über Kostenvorschüsse, überwiegend für Sachverständigengebühren oder im Außerstreit- und Kartellverfahren; die Frage der Anfechtung ist in `vorschussbeschlussAnfechtbar` nach dem Wortlaut des Abs 2 Satz 2 geführt, die Instanzentscheidungen beruhen auf Gebührenrecht und Verfahrensordnungen außerhalb dieses Moduls), RS0034650 und RS0034625 (Folgen des Nichterlags für das Fortführen des Prozesses, zum Sachverständigenbeweis: nicht modelliert).
* § 332, OLG **RW0000073** (`ECLI:AT:OLG0009:2002:RW0000073`, 16R203/02v; 2022-09-19; keine wörtliche Wiedergabe): Einordnung: Beschlüsse über Sachverständigengebührenvorschüsse seien über einer früheren Betragsgrenze von 2 500 Euro auch dem Grunde nach anfechtbar, § 332 Abs 2 sei nur sinngemäß anzuwenden; Entscheidung eines Oberlandesgerichts zum Sachverständigenvorschuss, der geltende Text nennt 4 000 Euro (siehe Wortlautfragen); nicht modelliert.
* § 332, OLG **RW0000700** (`ECLI:AT:OLG0009:2000:RW0000700`, 17R142/00b; 2018-05-28; keine wörtliche Wiedergabe): Einordnung: nennt als Grenze 30 000 Schilling, über der auch die Beweispflicht überprüfbar sei; zu einer früheren Betragsgrenze, durch den geltenden Betrag überholt; nicht modelliert.

## Spannungen

### Der fehlende Vorname macht einen Beweisantrag nach dem OGH noch nicht untauglich, nach einem Landesgericht ist er zwingend anzugeben
**Art:** Gerichte

**Wortlaut:** § 329 Abs 2 Satz 1: „Die Ladung hat nebst der Benennung der Parteien und einer kurzen Bezeichnung des Gegenstandes der Vernehmung die Aufforderung zu enthalten, zur Ablegung eines Zeugnisses bei der gleichzeitig nach Ort und Zeit bestimmten Tagsatzung zu erscheinen.“ (`NOR40007670`); der Wortlaut nennt den Vornamen nicht.

**Rechtsprechung:** OGH RS0104144: »Die Nichtangabe des Vornamens eines Zeugen macht einen Beweisantrag noch nicht untauglich.« Dagegen LG für Zivilrechtssachen Wien RWZ0000100 (40R253/06m, 2006-12-13): »Der Vorname des Zeugen ist im Beweisanbot zwingend bekanntzugeben, zumal die Zwangsfolgen für das Ausbleiben eines ordnungsgemäß geladenen Zeugen nur dann anwendbar sind.«

**Modell:** Das Modell folgt für die Tauglichkeit des Antrags dem OGH-Rechtssatz (`untauglichkeitWegenFehlendemVornamen`); ob die Ladung ohne Vornamen „ordnungsgemäß“ im Sinn des § 333 ist, entscheidet es nicht (kein Parameter für die Lesart der Instanzentscheidung, die Frage bleibt dem Aufrufer).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Betragsgrenzen in § 332 Abs 2 Satz 2:** Oberlandesgerichte nennen frühere Grenzen (2 500 Euro und 30 000 Schilling); der geltende Text nennt 4 000 Euro. Das Modell rechnet nach dem Text (`vorschussbeschlussAnfechtbar`).
* **Zustellung der ersten Ladung (§ 329 Abs 1 Satz 2):** Der Text sagt, die erstmalige Ladung „hat ohne Zustellnachweis zu erfolgen“; er sagt nicht, was eine Ladung mit Zustellnachweis für die Folgen des Ausbleibens bedeutet (`erstladungOhneZustellnachweis`: ‚verfehlt‘ ist nicht ‚unwirksam‘).
* **Reichweite der Befugnis in § 328 Abs 1:** Die Ziffern 1 bis 4 sind alternativ gelesen („wenn“); der Text sagt nicht ausdrücklich, ob jede genügt und ob die vier Ziffern abschließend sind. Das Modell lässt jede genügen und hält die Ziffern nicht für abschließend: Fehlt jede, regelt Abs 1 nichts (‚nicht geregelt‘, `richterAufnahmeMoeglich`).

## Befunde

* **Richter und Wohnung (`richter_aufnahme_beispiele`, `wohnung_328_beispiele`):** Die Aufnahme durch den beauftragten oder ersuchten Richter ist befugt, wenn eine der vier Ziffern feststeht; fehlen alle feststehend, regelt Abs 1 nichts (nicht geregelt, kein Umkehrschluss), bei offenen Wertungen ist es offen. Wer die Wohnung nicht verlassen kann oder nicht zum Erscheinen im Gerichtshaus verpflichtet ist, wird in der Wohnung vernommen.
* **Ladung vor das erkennende Gericht (`ladung_vor_erkennendes_gericht_beispiele`):** Auf Antrag ist zu laden, wenn der Aufwand der Z 3 betroffen ist und sich die Partei ausdrücklich bereit erklärt; liegt auch Z 2 vor, besteht dieses Antragsrecht nicht (OGH RS0040591).
* **Ladung (`ladung_329_beispiele`):** Die Ladung ist vom Gericht auszufertigen, enthält Parteien, Gegenstand, Ort und Zeit sowie Belehrungen über Gebühren und Folgen; die erste Ladung ist ohne Zustellnachweis zu erlassen.
* **Zustellung an Personen mit Dienstverhältnis (`zustellweg_330_beispiele`, `benachrichtigung_331_beispiele`):** Die Wege hängen von der Stellung der Person ab; der Vorgesetzte eines Beamten ist zu benachrichtigen, wenn eine Stellvertretung voraussichtlich nötig ist.
* **Vorschuss (`vorschuss_332_grenzen`, `anfechtung_332_grenzen`):** Der Vorschuss ist anzuordnen, wenn eine Vergütung zu leisten und keine Verfahrenshilfe bewilligt ist, nicht aber bei Gebühren bis 200 Euro, wenn ihre Einbringung bestimmt zu erwarten ist (200 Euro selbst fallen darunter, 200,01 nicht); der Beschluss ist nur hinsichtlich der Höhe und nur über 4 000 Euro Gesamtbetrag anfechtbar (4 000 Euro selbst nicht).

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 328 Abs 4 Satz 2“ und „Satz 3“ beruht auf dem Abkürzungspunkt von „§.“ und zerlegt keinen eigenen Rechtssatz; beide Sätze sind gemeinsam zugeordnet.
* Kodierung „Norm schweigt“ wie in `UrkundenVorlageVerweigerung305`: `Ausgang.nichtGeregelt`; Pflichten sind erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`), die Folge eines Verstoßes sagt der Text nicht.
* **Lesart ‚kann … wenn‘ (Befugnis):** Ist die Voraussetzung erfüllt, besteht die Befugnis; fehlt sie, regelt der Satz nichts (‚nicht geregelt‘), kein Umkehrschluss auf ‚ausgeschlossen‘; ist sie offen, ist das Ergebnis offen (§ 328 Abs 1, Satz `richter_aufnahme_beispiele`). Dieselbe Lesart gilt in `ZeugenAusbleiben333`, `ZeugenVernehmung339` und `Sachverstaendige351`.
* Beträge in Cent: 200 Euro sind 20 000 Cent, 4 000 Euro sind 400 000 Cent (die Zahlen nennt der Text selbst).
* § 328 Abs 3 (Mitglieder des kaiserlichen Hauses) ist nach der RIS-Anmerkung gegenstandslos (siehe unten).

## Nicht modelliert

* @nicht-modelliert p328/abs3: Das RIS führt die Anmerkung „Abs. 3 ist gegenstandslos (vgl. StGBl. Nr. 209/1919)“ zum Dokument NOR12020464; die Bestimmung hat keinen Anwendungsfall.
* @nicht-modelliert p328/abs4/satz2: Befugnis des Vorsitzenden („kann anordnen“), einen von ihm zu bestimmenden Betrag innerhalb einer bestimmten Frist erlegen zu lassen: Betrag und Frist setzt das Gericht, die Folge des Nichterlags regelt § 332 Abs 2 (`folgeNichtRechtzeitigerErlag`); keine Rechenregel.
* @nicht-modelliert p328/abs4/satz3: Verweis „§ 332, Absatz 2“ (Folge des Nichterlags), Teil desselben Satzes wie Satz 2; geführt in `folgeNichtRechtzeitigerErlag`.

Nicht abgebildet sind außerdem die Höhe der Zeugengebühren (Gebührenanspruchsgesetz), die Zustellung der Ladung im Einzelnen und die Würdigung der Aussage selbst (Beweiswürdigung ohne Rechenregel).

## Mutationstest

`tools/mutiere.py` (`-j 2`): 63 Mutanten, 57 gültig, 55 getötet, 2 überlebt, 6 ungültig. Alle überlebenden Mutanten vertauschen die Operanden von `Wertung.und` oder `Wertung.oder` oder die Argumente einer symmetrischen Funktion; sie sind gleichwertig und daher nicht zu brechen (Sätze `wertung_und_komm` und `wertung_oder_komm` in `BeweisaufnahmeAkten286`). Sätze ohne brechenden Mutanten (0 von 11): –. Ohne gültigen Mutanten des Werkzeugs: `wuerdigungspflicht`, `zeugenaussageZulaessig`. Von Hand mutiert (das Modul neu übersetzt): `wuerdigungspflicht` mit `befugnis` bricht `wuerdigung_327_beispiele`; `zeugenaussageZulaessig` mit schriftlich `nichtGeregelt` bricht `rechtshilfe_328_beispiele`.

Nach den Review-Fixes (17. 12. 2026; `richterAufnahmeMoeglich`, `ladungVorErkennendesGericht`, `-j 2`): 10 Mutanten, 9 gültig, 8 getötet, 1 überlebt (Vertauschen der Operanden von `Wertung.oder`, gleichwertig). Von Hand mutiert (getötet): `ladungVorErkennendesGericht` ohne die Prüfung der Umstände der Z 3 (Wertung `nein`) bricht `ladung_vor_erkennendes_gericht_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 327, 328, 329, 330, 331, 332 ZPO, OGH RS0036711, RS0040584, RS0040591, RS0104144, RS0040614 | `richter_aufnahme_beispiele`, `vorschuss_332_grenzen`, `ladung_vor_erkennendes_gericht_beispiele`, `anfechtung_332_grenzen`

namespace AustrianLawLean.ZPO.ZeugenLadung327

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Würdigung der Zeugenaussage (§ 327) -/

/-- Hat das Gericht den Umstand nach freier Überzeugung sorgfältig zu würdigen? Ja (`besteht`), wenn er auf die Unbefangenheit des Zeugen oder die Glaubwürdigkeit seiner Aussage von Einfluss ist (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen). An Beweisregeln ist das Gericht dabei nicht gebunden („nach freier Überzeugung“).
    * @key p327/t1 -/
def wuerdigungspflicht (einflussAufUnbefangenheitOderGlaubwuerdigkeit : Wertung) : Ausgang :=
  Ausgang.ausWertung einflussAufUnbefangenheitOderGlaubwuerdigkeit

/-- Ist der Antrag auf indirekten Gegenbeweis zur Erschütterung der Glaubwürdigkeit eines Zeugen tauglich? Nicht (`ausgeschlossen`), wenn nicht alle Umstände aufgezeigt werden, aus denen sich der Widerspruch zu den Aussagen ergeben soll (OGH RS0040227: „setzt voraus“, notwendige Bedingung); sind sie aufgezeigt, folgt daraus noch nicht, dass er zuzulassen ist (`nichtGeregelt`). -/
def gegenbeweisantragTauglich (alleUmstaendeAufgezeigt : Bool) : Ausgang :=
  if alleUmstaendeAufgezeigt then .nichtGeregelt else .ausgeschlossen

/-- Ist das Berufungsgericht bei der Würdigung der Aussage an die Würdigung des Erstgerichts gebunden? Nicht (`ausgeschlossen`), wenn der Zeuge im Rechtshilfeweg vernommen wurde (OGH RS0040614); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def bindungAnWuerdigungErstgericht (imRechtshilfewegVernommen : Bool) : Ausgang :=
  if imRechtshilfewegVernommen then .ausgeschlossen else .nichtGeregelt

/-! ## Beweisaufnahme durch den beauftragten oder ersuchten Richter (§ 328) -/

/-- Kann die Aufnahme des Zeugenbeweises durch einen beauftragten oder ersuchten Richter erfolgen? Befugt (`besteht`), wenn eine der vier Ziffern feststeht: die Vernehmung an Ort und Stelle der Ermittlung der Wahrheit förderlich erscheint (Z 1), die Beweisaufnahme vor dem erkennenden Gericht erheblichen Schwierigkeiten unterliegen würde (Z 2), die Vernehmung dort mit Rücksicht auf Entschädigung und Kosten einen unverhältnismäßig großen Aufwand verursachen würde (Z 3) oder der Zeuge am Erscheinen gehindert ist (Z 4); fehlen alle feststehend, regelt Abs 1 nichts (`nichtGeregelt`; Lesart ‚kann … wenn‘ im Modulkopf: die vier Ziffern gelten nicht als abschließend); sonst offen. Z 1 bis 3 sind Wertungen.
    * @key p328/abs1/satz1
    * @key p328/abs1/z1
    * @key p328/abs1/z2
    * @key p328/abs1/z3
    * @key p328/abs1/z4 -/
def richterAufnahmeMoeglich (z1Foerderlich z2ErheblicheSchwierigkeiten z3UnverhaeltnismaessigerAufwand : Wertung) (z4AmErscheinenGehindert : Bool) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder z1Foerderlich (Wertung.oder z2ErheblicheSchwierigkeiten (Wertung.oder z3UnverhaeltnismaessigerAufwand (Wertung.ofBool z4AmErscheinenGehindert))))

/-- Wird der Zeuge in seiner Wohnung vernommen? Ja (`besteht`), wenn er infolge Krankheit, Gebrechlichkeit oder aus anderen Gründen außerstande ist, die Wohnung zum Zwecke der Vernehmung zu verlassen (Wertung), oder infolge bestehender Anordnungen nicht verpflichtet ist, im Gerichtshaus zu erscheinen (Tatsache); sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p328/abs2 -/
def vernehmungInWohnung (kannWohnungNichtVerlassen : Wertung) (nichtVerpflichtetImGerichtshausZuErscheinen : Bool) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder kannWohnungNichtVerlassen (Wertung.ofBool nichtVerpflichtetImGerichtshausZuErscheinen))

/-- Ob die Partei ihre Bereitschaft zur Aufwandsübernahme ausdrücklich erklärt hat. -/
inductive Bereitschaft where
  /-- Die Partei hat ausdrücklich erklärt, den Aufwand ohne Anspruch auf Ersatz zu bestreiten (OGH RS0040584). -/
  | ausdruecklich
  /-- Keine ausdrückliche Erklärung. -/
  | nichtAusdruecklich
  deriving DecidableEq, Repr

/-- Sind Zeugen auf Antrag zur Vernehmung vor das erkennende Gericht zu laden? Ja (`besteht`), wenn die Umstände der Z 3 vorliegen (Wertung, wie in `richterAufnahmeMoeglich`), ein Antrag gestellt ist, die Partei ausdrücklich bereit ist, den über die Kosten der Beweisaufnahme durch den ersuchten Richter hinausgehenden Aufwand ohne Ersatzanspruch zu tragen, und nicht zugleich Z 2 feststeht (OGH RS0040591: dann kein Antragsrecht). Feststehend schlägt offen: Ohne Antrag oder bei feststehend fehlenden Umständen der Z 3 regelt Abs 4 Satz 1 nichts (`nichtGeregelt`); steht Z 2 fest, ausgeschlossen; fehlt die ausdrückliche Erklärung, ausgeschlossen; sonst, wenn Z 2 oder die Umstände der Z 3 offen sind, offen.
    * @key p328/abs4/satz1 -/
def ladungVorErkennendesGericht (antragGestellt : Bool) (z3Umstaende : Wertung) (b : Bereitschaft) (z2Erhebliche : Wertung) : Ausgang :=
  if !antragGestellt || z3Umstaende = .nein then .nichtGeregelt
  else if z2Erhebliche = .ja then .ausgeschlossen
  else match b with
    | .nichtAusdruecklich => .ausgeschlossen
    | .ausdruecklich => match z2Erhebliche, z3Umstaende with
      | .nein, .ja => .besteht
      | _, _ => .offen

/-- Die Form, in der ein Zeuge aussagt. -/
inductive Aussageform where
  /-- Mündlich, in der Verhandlung oder Tagsatzung. -/
  | muendlich
  /-- Schriftlich, auch als eidesstättige Erklärung. -/
  | schriftlich
  deriving DecidableEq, Repr

/-- Ist die Aussage in dieser Form als Zeugenbeweis zulässig? Mündlich ja (`besteht`); schriftlich nicht (`ausgeschlossen`; OGH RS0036711, RS0040532: Unmittelbarkeit und Mündlichkeit). -/
def zeugenaussageZulaessig : Aussageform → Ausgang
  | .muendlich => .besteht
  | .schriftlich => .ausgeschlossen

/-- Liegt in der Verlesung der Protokolle über im Rechtshilfeweg vernommene Zeugen und Parteien durch das Berufungsgericht ein Mangel? Nein (`ausgeschlossen`), wenn dagegen kein Einspruch erhoben wird (OGH RS0040610); mit Einspruch regelt der Rechtssatz nichts weiter (`nichtGeregelt`; OGH RS0040606). -/
def mangelDurchVerlesung (einspruchErhoben : Bool) : Ausgang :=
  if einspruchErhoben then .nichtGeregelt else .ausgeschlossen

/-- Führt die Übertragung sämtlicher Beweisaufnahmen an ein Senatsmitglied als beauftragten Richter zur Nichtigkeit nach § 477 Abs 1 Z 2? Ja (`besteht`; OGH RS0040409), wenn ein Senat sie ohne erkennbare Bedachtnahme auf die Umstände jedes Beweismittels übertragen hat (Wertung); ohne Senat regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def uebertragungAllerBeweisaufnahmen (senat : Bool) (ohneErkennbareBedachtnahme : Wertung) : Ausgang :=
  if senat then Ausgang.ausWertung ohneErkennbareBedachtnahme else .nichtGeregelt

/-- Ist gegen die Anordnung der Vernehmung eines Zeugen im Rechtshilfeweg ein abgesondertes Rechtsmittel zulässig? Nein (`ausgeschlossen`; OGH RS0040401), auch dann nicht, wenn sich das Gericht die Beschlussfassung vorbehält (dann liegt keine Entscheidung vor); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def anordnungImRechtshilfewegAnfechtbar (imRechtshilfewegAngeordnetOderVorbehalten : Bool) : Ausgang :=
  if imRechtshilfewegAngeordnetOderVorbehalten then .ausgeschlossen else .nichtGeregelt

/-! ## Ladung (§ 329) -/

/-- Wer die Ladung ausfertigt. -/
inductive Aussteller where
  | gericht
  | partei
  deriving DecidableEq, Repr

/-- Eine Ladung (alle Felder Pflichtfelder, keine Voreinstellungen). -/
structure Ladung where
  /-- Wer die Ladung ausgefertigt hat. -/
  ausgefertigtVon : Aussteller
  /-- Es ist die erstmalige Ladung des Zeugen. -/
  erstmalig : Bool
  /-- Die Ladung erfolgt mit Zustellnachweis. -/
  mitZustellnachweis : Bool
  /-- Die Parteien sind benannt. -/
  parteienBenannt : Bool
  /-- Der Gegenstand der Vernehmung ist kurz bezeichnet. -/
  gegenstandBezeichnet : Bool
  /-- Sie enthält die Aufforderung, bei der nach Ort und Zeit bestimmten Tagsatzung zu erscheinen. -/
  aufforderungMitOrtUndZeit : Bool
  /-- Die gesetzlichen Bestimmungen über die Zeugengebühren sind bekannt gegeben. -/
  zeugengebuehrenBekannt : Bool
  /-- Die gesetzlichen Folgen des Ausbleibens sind bekannt gegeben. -/
  folgenDesAusbleibensBekannt : Bool
  deriving DecidableEq, Repr

/-- Hat das Gericht die Ladung ausgefertigt? Pflicht erfüllt (`besteht`), wenn ja; sonst verfehlt (`ausgeschlossen`).
    * @key p329/abs1/satz1 -/
def ausfertigungDurchGericht (l : Ladung) : Ausgang :=
  if l.ausgefertigtVon = .gericht then .besteht else .ausgeschlossen

/-- Ist die erstmalige Ladung ohne Zustellnachweis erfolgt? Erfüllt (`besteht`), wenn erstmalig und ohne Zustellnachweis; verfehlt (`ausgeschlossen`) bei Zustellnachweis; bei einer späteren Ladung regelt Satz 2 nichts (`nichtGeregelt`; die Folge der Verfehlung sagt er nicht).
    * @key p329/abs1/satz2 -/
def erstladungOhneZustellnachweis (l : Ladung) : Ausgang :=
  if !l.erstmalig then .nichtGeregelt else if l.mitZustellnachweis then .ausgeschlossen else .besteht

/-- Enthält die Ladung die Benennung der Parteien, die kurze Bezeichnung des Gegenstandes und die Aufforderung, bei der nach Ort und Zeit bestimmten Tagsatzung zu erscheinen? Erfüllt (`besteht`), wenn alle drei vorliegen; sonst verfehlt (`ausgeschlossen`).
    * @key p329/abs2/satz1 -/
def ladungsinhalt (l : Ladung) : Ausgang :=
  if l.parteienBenannt && l.gegenstandBezeichnet && l.aufforderungMitOrtUndZeit then .besteht else .ausgeschlossen

/-- Sind in der Ladungsurkunde die gesetzlichen Bestimmungen über die Zeugengebühren und die gesetzlichen Folgen des Ausbleibens bekannt gegeben? Erfüllt (`besteht`), wenn beides; sonst verfehlt (`ausgeschlossen`).
    * @key p329/abs2/satz2 -/
def belehrungInLadung (l : Ladung) : Ausgang :=
  if l.zeugengebuehrenBekannt && l.folgenDesAusbleibensBekannt then .besteht else .ausgeschlossen

/-- Macht die Nichtangabe des Vornamens eines Zeugen einen Beweisantrag untauglich? Nicht allein deshalb (`ausgeschlossen`; OGH RS0104144 „noch nicht untauglich“); ist der Vorname angegeben, regelt der Rechtssatz nichts (`nichtGeregelt`). Ob die Ladung ohne Vornamen „ordnungsgemäß“ im Sinn des § 333 ist, beantwortet die Funktion nicht (Spannung). -/
def untauglichkeitWegenFehlendemVornamen (vornameAngegeben : Bool) : Ausgang :=
  if vornameAngegeben then .nichtGeregelt else .ausgeschlossen

/-! ## Ladung von Personen der bewaffneten Macht und Beamten (§§ 330, 331) -/

/-- Wer geladen werden soll. -/
inductive Geladener where
  /-- Eine in activer Dienstleistung stehende Person der bewaffneten Macht. -/
  | personDerBewaffnetenMacht
  /-- Ein selbständiger Commandant der Militärpolizeiwache oder der Bundespolizei. -/
  | selbstaendigerKommandant
  /-- Ein anderes Mitglied dieser Körper. -/
  | anderesMitgliedDieserKoerper
  /-- Eine andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Weg der Ladung. -/
inductive Ladungsweg where
  /-- Ein Ersuchen an das vorgesetzte Commando des Zeugen oder an das nächste Militärstationscommando. -/
  | ersuchenAnKommando
  /-- Die Zustellung unmittelbar an den Commandanten. -/
  | zustellungAnKommandanten
  /-- Das Gericht wendet sich an die Vorgesetzten. -/
  | anVorgesetzte
  deriving DecidableEq, Repr

/-- Welcher Weg gilt für diese Person? Für die genannten Gruppen der Weg des Satzes; für andere Personen regelt § 330 nichts (`none`).
    * @key p330/abs1
    * @key p330/abs2/satz1
    * @key p330/abs2/satz2 -/
def ladungsweg330 : Geladener → Option Ladungsweg
  | .personDerBewaffnetenMacht => some .ersuchenAnKommando
  | .selbstaendigerKommandant => some .zustellungAnKommandanten
  | .anderesMitgliedDieserKoerper => some .anVorgesetzte
  | .sonstiger => none

/-- Ist der unmittelbare Vorgesetzte gleichzeitig von der Ladung zu benachrichtigen? Pflicht erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`), wenn die Person in einem öffentlichen Amte oder Dienste steht und voraussichtlich zur Wahrung der Sicherheit oder anderer öffentlicher Interessen eine Stellvertretung eintreten muss (Wertung: bei `offen` bleibt es offen, bei `nein` regelt § 331 nichts); steht sie in keinem solchen Amt, `nichtGeregelt`.
    * @key p331/t1 -/
def vorgesetztenBenachrichtigen (imOeffentlichenAmtOderDienst : Bool) (stellvertretungVoraussichtlichNoetig : Wertung) (gleichzeitigBenachrichtigt : Bool) : Ausgang :=
  if !imOeffentlichenAmtOderDienst then .nichtGeregelt
  else match stellvertretungVoraussichtlichNoetig with
    | .ja => if gleichzeitigBenachrichtigt then .besteht else .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-! ## Kostenvorschuss für Zeugengebühren (§ 332) -/

/-- 200 Euro in Cent: die Grenze der Gebühren, bis zu der vom Vorschuss abzusehen ist. -/
def vorschussGrenzeCent : Nat := 20000

/-- 4 000 Euro in Cent: Grenze des Gesamtbetrags der aufgetragenen Vorschüsse, über der der Beschluss in der Höhe anfechtbar ist. -/
def anfechtungsGrenzeCent : Nat := 400000

/-- Hat der Vorsitzende oder der beauftragte oder ersuchte Richter den Erlag eines Vorschusses beim Beweisführer anzuordnen? Pflicht (`besteht`), wenn dem Zeugen voraussichtlich eine Vergütung zu leisten und dem Beweisführer nicht die Verfahrenshilfe bewilligt ist, außer die vom Staatsschatz vorläufig zu leistenden Zeugengebühren übersteigen insgesamt 200 Euro voraussichtlich nicht und mit ihrer Einbringung ist bestimmt zu rechnen (dann abzusehen: `ausgeschlossen`; bei offener Einbringung `offen`). Ohne Vergütung oder bei bewilligter Verfahrenshilfe regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p332/abs1/satz1
    * @key p332/abs1/satz2 -/
def vorschussAnzuordnen (verguetungVoraussichtlichZuLeisten verfahrenshilfeBewilligt : Bool) (gebuehrenGesamtCent : Nat) (einbringungBestimmtZuRechnen : Wertung) : Ausgang :=
  if !verguetungVoraussichtlichZuLeisten || verfahrenshilfeBewilligt then .nichtGeregelt
  else if gebuehrenGesamtCent ≤ vorschussGrenzeCent then
    match einbringungBestimmtZuRechnen with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  else .besteht

/-- Die Folgen eines nicht rechtzeitigen Erlags. -/
structure FolgeErlag where
  /-- Die Ausfertigung der Ladung hat zu unterbleiben. -/
  ladungUnterbleibt : Ausgang
  /-- Die Verhandlung ist auf Antrag des Gegners ohne Rücksicht auf die ausständige Beweisaufnahme fortzusetzen (§ 279). -/
  verhandlungFortzusetzen : Ausgang
  deriving DecidableEq, Repr

/-- Was gilt bei nicht rechtzeitigem Erlag des Vorschusses? Die Ladung unterbleibt (`besteht`), die Verhandlung ist auf Antrag des Gegners fortzusetzen (`besteht`; ohne Antrag `nichtGeregelt`); war der Vorschuss rechtzeitig erlegt, regelt Abs 2 Satz 1 nichts (`nichtGeregelt`).
    * @key p332/abs2/satz1 -/
def folgeNichtRechtzeitigerErlag (vorschussAngeordnet rechtzeitigErlegt antragDesGegners : Bool) : FolgeErlag :=
  if vorschussAngeordnet && !rechtzeitigErlegt then
    ⟨.besteht, if antragDesGegners then .besteht else .nichtGeregelt⟩
  else ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- Was am Beschluss über den Kostenvorschuss angefochten wird. -/
inductive Anfechtungsgegenstand where
  /-- Die Höhe des aufgetragenen Vorschusses. -/
  | hoehe
  /-- Etwas anderes (etwa der Grund). -/
  | andere
  deriving DecidableEq, Repr

/-- Ist der Beschluss, mit dem der Erlag eines Kostenvorschusses aufgetragen wird, anfechtbar? Nur hinsichtlich der Höhe und nur, wenn der Gesamtbetrag der einer Partei aufgetragenen Vorschüsse 4 000 Euro übersteigt; sonst ausgeschlossen. Ist die Höhe über der Grenze angreifbar, regelt Satz 2 darüber hinaus nichts (`nichtGeregelt`: Beschwer, Frist und Rechtsmittelgericht bestimmen andere Vorschriften).
    * @key p332/abs2/satz2 -/
def vorschussbeschlussAnfechtbar (g : Anfechtungsgegenstand) (gesamtbetragCent : Nat) : Ausgang :=
  match g with
  | .andere => .ausgeschlossen
  | .hoehe => if gesamtbetragCent > anfechtungsGrenzeCent then .nichtGeregelt else .ausgeschlossen

/-! ## Beispiele und Sätze -/

/-- Würdigung und Gegenbeweis: Die Pflicht folgt der Wertung; der Antrag setzt das Aufzeigen aller Umstände voraus; das Berufungsgericht ist bei im Rechtshilfeweg vernommenen Zeugen frei. -/
theorem wuerdigung_327_beispiele :
    wuerdigungspflicht .ja = .besteht ∧ wuerdigungspflicht .nein = .nichtGeregelt ∧ wuerdigungspflicht .offen = .offen ∧
    gegenbeweisantragTauglich true = .nichtGeregelt ∧ gegenbeweisantragTauglich false = .ausgeschlossen ∧
    bindungAnWuerdigungErstgericht true = .ausgeschlossen ∧ bindungAnWuerdigungErstgericht false = .nichtGeregelt := by decide

/-- Richter: Eine Ziffer genügt (jede einzeln), fehlen alle, regelt Abs 1 nichts (Lesart ‚kann … wenn‘: kein Umkehrschluss auf ‚ausgeschlossen‘); offene Wertungen bleiben offen, ein feststehender Grund schlägt eine offene Wertung. -/
theorem richter_aufnahme_beispiele :
    richterAufnahmeMoeglich .ja .nein .nein false = .besteht ∧
    richterAufnahmeMoeglich .nein .ja .nein false = .besteht ∧
    richterAufnahmeMoeglich .nein .nein .ja false = .besteht ∧
    richterAufnahmeMoeglich .nein .nein .nein true = .besteht ∧
    richterAufnahmeMoeglich .nein .nein .nein false = .nichtGeregelt ∧
    richterAufnahmeMoeglich .offen .nein .nein false = .offen ∧
    richterAufnahmeMoeglich .offen .nein .nein true = .besteht ∧
    richterAufnahmeMoeglich .offen .ja .offen false = .besteht := by decide

/-- Wohnung: Eine der beiden Voraussetzungen genügt. -/
theorem wohnung_328_beispiele :
    vernehmungInWohnung .ja false = .besteht ∧ vernehmungInWohnung .nein true = .besteht ∧
    vernehmungInWohnung .nein false = .nichtGeregelt ∧ vernehmungInWohnung .offen false = .offen ∧
    vernehmungInWohnung .offen true = .besteht := by decide

/-- Ladung vor das erkennende Gericht: Antrag, Z 3, ausdrückliche Erklärung; Z 2 schließt das Antragsrecht aus (OGH RS0040591), eine nur offene Z 2 oder offene Umstände der Z 3 lassen es offen; ohne Antrag oder bei feststehend fehlenden Umständen der Z 3 regelt der Satz nichts (feststehend vor offen). -/
theorem ladung_vor_erkennendes_gericht_beispiele :
    ladungVorErkennendesGericht true .ja .ausdruecklich .nein = .besteht ∧
    ladungVorErkennendesGericht true .ja .nichtAusdruecklich .nein = .ausgeschlossen ∧
    ladungVorErkennendesGericht true .ja .ausdruecklich .ja = .ausgeschlossen ∧
    ladungVorErkennendesGericht true .ja .nichtAusdruecklich .ja = .ausgeschlossen ∧
    ladungVorErkennendesGericht true .ja .ausdruecklich .offen = .offen ∧
    ladungVorErkennendesGericht false .ja .ausdruecklich .nein = .nichtGeregelt ∧
    ladungVorErkennendesGericht true .nein .ausdruecklich .nein = .nichtGeregelt ∧
    ladungVorErkennendesGericht true .offen .ausdruecklich .nein = .offen ∧
    ladungVorErkennendesGericht true .offen .ausdruecklich .ja = .ausgeschlossen ∧
    ladungVorErkennendesGericht true .offen .nichtAusdruecklich .nein = .ausgeschlossen ∧
    ladungVorErkennendesGericht true .nein .ausdruecklich .offen = .nichtGeregelt := by decide

/-- Rechtsprechung zu § 328: Mündlich ja, schriftlich nein; Verlesung ohne Einspruch kein Mangel; Nichtigkeit bei Übertragung ohne Bedachtnahme; keine abgesonderte Anfechtung der Anordnung. -/
theorem rechtshilfe_328_beispiele :
    zeugenaussageZulaessig .muendlich = .besteht ∧ zeugenaussageZulaessig .schriftlich = .ausgeschlossen ∧
    mangelDurchVerlesung false = .ausgeschlossen ∧ mangelDurchVerlesung true = .nichtGeregelt ∧
    uebertragungAllerBeweisaufnahmen true .ja = .besteht ∧ uebertragungAllerBeweisaufnahmen true .nein = .nichtGeregelt ∧
    uebertragungAllerBeweisaufnahmen true .offen = .offen ∧ uebertragungAllerBeweisaufnahmen false .ja = .nichtGeregelt ∧
    anordnungImRechtshilfewegAnfechtbar true = .ausgeschlossen ∧ anordnungImRechtshilfewegAnfechtbar false = .nichtGeregelt := by decide

/-- Eine vollständige, ordnungsgemäß gestaltete erste Ladung (Beispiel, keine Voreinstellung). -/
def musterLadung : Ladung :=
  ⟨.gericht, true, false, true, true, true, true, true⟩

/-- Ladung: Alle Pflichten erfüllt im Muster; je ein Mangel kippt genau die zugehörige Funktion; eine spätere Ladung mit Zustellnachweis regelt Satz 2 nicht. -/
theorem ladung_329_beispiele :
    ausfertigungDurchGericht musterLadung = .besteht ∧ erstladungOhneZustellnachweis musterLadung = .besteht ∧
    ladungsinhalt musterLadung = .besteht ∧ belehrungInLadung musterLadung = .besteht ∧
    ausfertigungDurchGericht { musterLadung with ausgefertigtVon := .partei } = .ausgeschlossen ∧
    erstladungOhneZustellnachweis { musterLadung with mitZustellnachweis := true } = .ausgeschlossen ∧
    erstladungOhneZustellnachweis { musterLadung with erstmalig := false, mitZustellnachweis := true } = .nichtGeregelt ∧
    ladungsinhalt { musterLadung with parteienBenannt := false } = .ausgeschlossen ∧
    ladungsinhalt { musterLadung with gegenstandBezeichnet := false } = .ausgeschlossen ∧
    ladungsinhalt { musterLadung with aufforderungMitOrtUndZeit := false } = .ausgeschlossen ∧
    belehrungInLadung { musterLadung with zeugengebuehrenBekannt := false } = .ausgeschlossen ∧
    belehrungInLadung { musterLadung with folgenDesAusbleibensBekannt := false } = .ausgeschlossen ∧
    untauglichkeitWegenFehlendemVornamen false = .ausgeschlossen ∧ untauglichkeitWegenFehlendemVornamen true = .nichtGeregelt := by decide

/-- §§ 330 und 331: Die Wege hängen von der Stellung ab; die Benachrichtigung hängt von der Stellvertretung ab. -/
theorem zustellweg_330_beispiele :
    ladungsweg330 .personDerBewaffnetenMacht = some .ersuchenAnKommando ∧
    ladungsweg330 .selbstaendigerKommandant = some .zustellungAnKommandanten ∧
    ladungsweg330 .anderesMitgliedDieserKoerper = some .anVorgesetzte ∧ ladungsweg330 .sonstiger = none := by decide

/-- § 331: Pflicht nur im Amt und bei voraussichtlich nötiger Stellvertretung; offen bleibt offen. -/
theorem benachrichtigung_331_beispiele :
    vorgesetztenBenachrichtigen true .ja true = .besteht ∧ vorgesetztenBenachrichtigen true .ja false = .ausgeschlossen ∧
    vorgesetztenBenachrichtigen true .nein false = .nichtGeregelt ∧ vorgesetztenBenachrichtigen true .offen false = .offen ∧
    vorgesetztenBenachrichtigen false .ja false = .nichtGeregelt := by decide

/-- § 332 Abs 1: Vorschuss bei Vergütung ohne Verfahrenshilfe; bei Gebühren bis 200 Euro (20 000 Cent) wird abgesehen, wenn die Einbringung bestimmt zu erwarten ist; 200 Euro fallen darunter, 200,01 Euro nicht; bei nicht gesicherter Einbringung ist anzuordnen, bei offener bleibt es offen. -/
theorem vorschuss_332_grenzen :
    vorschussAnzuordnen true false 20000 .ja = .ausgeschlossen ∧ vorschussAnzuordnen true false 20001 .ja = .besteht ∧
    vorschussAnzuordnen true false 20000 .nein = .besteht ∧ vorschussAnzuordnen true false 20000 .offen = .offen ∧
    vorschussAnzuordnen true false 20001 .offen = .besteht ∧ vorschussAnzuordnen true false 0 .ja = .ausgeschlossen ∧
    vorschussAnzuordnen false false 50000 .ja = .nichtGeregelt ∧ vorschussAnzuordnen true true 50000 .ja = .nichtGeregelt := by decide

/-- § 332 Abs 2 Satz 1: Bei nicht rechtzeitigem Erlag unterbleibt die Ladung; die Verhandlung wird nur auf Antrag des Gegners fortgesetzt; ohne Anordnung oder bei rechtzeitigem Erlag regelt der Satz nichts. -/
theorem folge_332_beispiele :
    folgeNichtRechtzeitigerErlag true false true = ⟨.besteht, .besteht⟩ ∧
    folgeNichtRechtzeitigerErlag true false false = ⟨.besteht, .nichtGeregelt⟩ ∧
    folgeNichtRechtzeitigerErlag true true true = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    folgeNichtRechtzeitigerErlag false false true = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by decide

/-- § 332 Abs 2 Satz 2: Anfechtbar nur die Höhe und nur über 4 000 Euro (400 000 Cent); 4 000 Euro selbst nicht, 4 000,01 Euro ja; der Grund nie. -/
theorem anfechtung_332_grenzen :
    vorschussbeschlussAnfechtbar .hoehe 400000 = .ausgeschlossen ∧ vorschussbeschlussAnfechtbar .hoehe 400001 = .nichtGeregelt ∧
    vorschussbeschlussAnfechtbar .andere 400001 = .ausgeschlossen ∧ vorschussbeschlussAnfechtbar .andere 0 = .ausgeschlossen := by decide

end AustrianLawLean.ZPO.ZeugenLadung327
