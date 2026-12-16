import AustrianLawLean.Grundlagen.Wertung

/-!
# Besitz: Rechte und Pflichten des redlichen und des unredlichen Besitzers (§§ 329 bis 336, 338 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Besitze“, Abschnitt über die Rechte des redlichen Besitzes: § 329 (`NOR12018055`), § 330 (`NOR12018056`), § 331 (`NOR12018057`), § 332 (`NOR12018058`), § 333 (`NOR12018059`), § 334 (`NOR12018060`), § 335 (`NOR12018061`), § 336 (`NOR12018062`), § 338 (`NOR12018064`). Der Wortlaut ist seit dem Inkrafttreten am 1. Jänner 1812 unverändert. Wer redlich oder unredlich ist (§§ 326 bis 328, 337), steht im Modul `BesitzRedlichkeit` (selbes Paket, nur im Text erwähnt, kein `import`). Die Geschäftsführung ohne Auftrag, auf die § 336 verweist, steht in `GeschaeftsfuehrungOhneAuftrag`, die Bereicherungsansprüche in `Nichtschuld` und `NichtschuldFolgen`, die Eigentumsklage (§§ 366 ff) in `Eigentum`.

Zitate:
* **§ 329 ABGB:** „Ein redlicher Besitzer kann schon allein aus dem Grunde des redlichen Besitzes die Sache, die er besitzt, ohne Verantwortung nach Belieben brauchen, verbrauchen, auch wohl vertilgen.“
* **§ 330 ABGB:** „Dem redlichen Besitzer gehören alle aus der Sache entspringende Früchte, so bald sie von der Sache abgesondert worden sind; ihm gehören auch alle andere schon eingehobene Nutzungen, in so fern sie während des ruhigen Besitzes bereits fällig gewesen sind.“
* **§ 331 ABGB:** „Hat der redliche Besitzer an die Sache entweder zur fortwährenden Erhaltung der Substanz einen nothwendigen, oder, zur Vermehrung noch fortdauernder Nutzungen einen nützlichen Aufwand gemacht; so gebührt ihm der Ersatz nach dem gegenwärtigen Werthe, in so fern er den wirklich gemachten Aufwand nicht übersteigt.“
* **§ 332 ABGB:** „Von dem Aufwande, welcher nur zum Vergnügen und zur Verschönerung gemacht worden ist, wird nur so viel ersetzt, als die Sache dem gemeinen Werthe nach wirklich dadurch gewonnen hat; doch hat der vorige Besitzer die Wahl, Alles für sich wegzunehmen, was davon ohne Schaden der Substanz weggenommen werden kann.“
* **§ 333 ABGB:** „Selbst der redliche Besitzer kann den Preis, welchen er seinem Vormanne für die ihm überlassene Sache gegeben hat, nicht fordern. Wer aber eine fremde Sache, die der Eigenthümer sonst schwerlich wieder erlangt haben würde, redlicher Weise an sich gelöset, und dadurch dem Eigenthümer einen erweislichen Nutzen verschaffet hat, kann eine angemessene Vergütung fordern.“
* **§ 334 ABGB:** „Ob einem redlichen Inhaber das Recht zustehe, seiner Forderung wegen die Sache zurück zu behalten, wird in dem Hauptstücke vom Pfandrechte bestimmt.“
* **§ 335 ABGB:** „Der unredliche Besitzer ist verbunden, nicht nur alle durch den Besitz einer fremden Sache erlangte Vortheile zurück zu stellen; sondern auch diejenigen, welche der Verkürzte erlangt haben würde, und allen durch seinen Besitz entstandenen Schaden zu ersetzen. In dem Falle, daß der unredliche Besitzer durch eine in den Strafgesetzen verbothene Handlung zum Besitze gelanget ist, erstrecket sich der Ersatz bis zum Werthe der besondern Vorliebe.“
* **§ 336 ABGB:** „Hat der unredliche Besitzer einen Aufwand auf die Sache gemacht, so ist dasjenige anzuwenden, was in Rücksicht des von einem Geschäftsführer ohne Auftrag gemachten Aufwandes in dem Hauptstücke von der Bevollmächtigung verordnet ist.“
* **§ 338 ABGB:** „Auch der redliche Besitzer, wenn er durch richterlichen Ausspruch zur Zurückstellung der Sache verurtheilet wird, ist in Rücksicht des Ersatzes der Nutzungen und des Schadens, wie auch in Rücksicht des Aufwandes, von dem Zeitpuncte der ihm zugestellten Klage, gleich einem unredlichen Besitzer zu behandeln; doch haftet er für den Zufall, der die Sache bey dem Eigenthümer nicht getroffen hätte, nur in dem Falle, daß er die Zurückgabe durch einen muthwilligen Rechtsstreit verzögert hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 329 (11 Treffer, die ersten zehn gelesen, **einer nicht gelesen**), § 330 (15, zehn gelesen, **fünf nicht**), § 331 (19, zehn gelesen, **neun nicht**), § 332 (1), § 333 (2), § 334 (0), § 335 (38, zehn gelesen, **28 nicht**), § 336 (16, zehn gelesen, **sechs nicht**), § 338 (10, alle gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 329, OGH RS0010200** (`ECLI:AT:OGH0002:1924:RS0010200`): »Der redliche Besitzer einer Sache kann über sie wie ein Eigentümer verfügen.« **RS0010196** (`ECLI:AT:OGH0002:1959:RS0010196`): »Das dem redlichen Besitzer nach § 329 ABGB zustehende Recht zum Verbrauch der Sache schließt zwar Schadenersatzansprüche wegen des Verlustes der Sache aus, enthebt ihn aber nicht der Verpflichtung, den Wert der Sache herauszugeben, wie er ja auch verhalten wäre, die Sache selbst herauszugeben, wenn er sie noch im Besitz hätte.« **RS0010199**: »Der redliche Besitzer kann, wenn er die Sache vor Zustellung der Klage veräußert hat, auch nicht auf Ersatz ihres Wertes belangt werden. Nur ein Bereicherungsanspruch (Verwendungsanspruch) nach § 1041 ABGB ist möglich.« **RS0108262** (`ECLI:AT:OGH0002:1997:RS0108262`): »Das gilt auch für den redlichen Besitzer. Auch er hat kein Recht an der Sache und ist daher Bereicherungsansprüchen des Verkürzten ausgesetzt. Der redliche Besitzer oder sonstige Bereicherungsschuldner hat, wenn der Ausgleich der Vermögensverschiebung nicht oder nicht zur Gänze in Natur erfolgen kann, nach Maßgabe seines individuellen Nutzens für den ihm zugekommenen Vorteil Wertersatz zu leisten.« **RS0010191**: »Verpflichtung auch des redlichen Besitzers einer Sache zur Leistung eines angemessenen Benützungsentgeltes.« Weitere Rechtssätze zu § 329 (Geldleistungen, Lohnrückforderung, Erbübereinkommen, Staat als Erbe, Vermächtnisschuldner) sind nicht verwertet.
* **§ 330, OGH RS0010220** (`ECLI:AT:OGH0002:1954:RS0010220`): »Der redliche Besitzer ist nach § 330 ABGB berechtigt, die Nutzungen der Sache zu behalten, auch wenn die Sache selbst infolge Beseitigung des Eigentumstitels herausgegeben werden mußte. Gegenüber dieser gesetzl. Vorschrift sind die Bestimmungen der §§ 1041, 1437 ABGB nicht anwendbar.« **RS0010209** (`ECLI:AT:OGH0002:1991:RS0010209`): »Da die Zuerkennung der Früchte an den redlichen Besitzer aber nur als bescheidener Ausgleich für den Verlust des Preises gedacht ist, den dieser zur Erlangung der Sache einem Dritten gezahlt hat und den ihm der Eigentümer nach § 333 ABGB nicht zu ersetzen hat, besteht im Falle der Kondiktion - sofern der Empfänger die Sache vom Rückforderer ohne Gegenleistung erlangt hat - kein ausreichender Grund, dem Empfänger die Früchte zu belassen.« **RS0010214**: Bei der Kondiktion von Leistungen aus gegenseitigen Verträgen sei eine Verpflichtung des redlichen Besitzers, die nach Herstellung des Austauschverhältnisses bezogenen Früchte und Nutzungen herauszugeben, zu verneinen. **RS0017961**: »Der redliche Erbschaftsbesitzer hat Anspruch auf alle bis zur Klagszustellung abgesonderten Nutzungen.« **RS0010204**: der Empfänger sei nach seinem guten Glauben zu behandeln, bis er wusste oder erkennen konnte, dass er die Sache zurückstellen muss; danach kämen § 335 und die Regeln des Schadenersatzes zur Anwendung. **RS0102752**: Der Staat als Gesamtrechtsnachfolger eines erblosen Nachlasses habe bei Einhaltung der abhandlungsrechtlichen Vorschriften in jeder Hinsicht die Stellung eines redlichen Besitzers (nicht modelliert).
* **§ 331, OGH RS0130237** (`ECLI:AT:OGH0002:2015:RS0130237`): »Der Ersatz des Aufwands ist zweifach begrenzt: einerseits durch den noch vorhandenen, also den gegenwärtigen Wert der Aufwände und andererseits, wenn diese Wertsteigerung den wirklichen Aufwand übersteigt, durch diesen. Anders gesagt, wird fruchtloser Aufwand ebensowenig ersetzt wie eine den Aufwand übersteigende Werterhöhung.« **RS0108249**: Bei Aufwendungen auf eine Liegenschaft, die nur eine geringere Wertsteigerung erfährt, bemesse sich der Ersatz nach dem geringeren Betrag; die Nützlichkeit sei »nach objektivem Maßstab zu beurteilen«. **RS0017942**: »Die Beurteilung der Notwendigkeit und Nützlichkeit des Aufwandes ist nach den Verhältnissen zu beurteilen, wie sie sich zur Zeit der Vornahme des Geschäftes darstellten.« **RS0010221**: »Im Falle der Redlichkeit des Besitzes ist bei Berechnung des Ersatzes für notwendigen oder nützlichen Aufwand ein Abzug von abgesonderten Früchten oder ihres Wertes nicht vorzunehmen.« **RS0010232**: »Dem Kondiktionenschuldner gebührt, soweit er als redlicher Besitzer anzusehen ist, Aufwandersatz iSd § 331 ABGB und, soweit er als unredlicher Besitzer anzusehen ist, Aufwandersatz iSd § 336 ABGB.« **RS0011487**, **RS0010234** (Zurückbehaltungsrecht, § 471) und **RS0108234**: nicht modelliert.
* **§ 332, OGH RS0010235** (Rückgriff nach dem 3. Rückstellungsgesetz): nicht verwertet.
* **§ 333, OGH RS0003109**: Das Meistbot entspreche dem Preis beim bürgerlich-rechtlichen Kauf, es falle daher unter § 333 erster Satz. **RS0010243** (nur Verweis auf den zweiten Satz): nicht verwertet.
* **§ 335, OGH RS0010249** (`ECLI:AT:OGH0002:1977:RS0010249`): »Vorteile, die nur durch sehr erhebliche Leistungen des unredlichen Besitzers entstanden sind, hat dieser nur teilweise - in der Regel nach der Beteiligung am Gesamterfolg - herauszugeben.« **RS0107346**: »Auch der unredliche, ja selbst der bewusst rechtswidrig handelnde Bereicherungsschuldner hat dem Verkürzten nicht alle Vorteile herauszugeben, für die das fremde Rechtsgut kausal war, wenn er einen gewichtigen eigenen Beitrag für die Vermögensvermehrung leistete.« **RS0108385**: »Unter Nutzen und Vorteil im Sinne des § 335 ABGB sind nur die gesetzlichen oder diejenigen höheren Zinsen zu verstehen, die der Empfänger des Geldes allenfalls durch eine bessere Kapitalanlage erzielt hätte.« **RS0110732** und **RS0010260**: Rechnungslegung, weil der unredliche Besitzer ein unechter Geschäftsführer ohne Auftrag sei. **RS0058545**: »Diese Bestimmungen sind nur im Fall einer Vindikation, nicht aber bei Abwicklung von Schuldverhältnissen anzuwenden.« (zu §§ 335, 338). **RS0010250** (Mietentgelt gegenüber dem unredlichen Besitzer »unter schadenersatzrechtlichen Gesichtspunkten gerechtfertigt sein«) und **RS0010204** (siehe § 330) sind nicht modelliert.
* **§ 336, OGH RS0010286** (`ECLI:AT:OGH0002:1972:RS0010286`): »Die Vorschrift des § 336 ABGB ist dahin zu verstehen, daß der Rückstellungspflichtige als unredlicher Besitzer nur Anspruch auf Ersatz seines notwendigen ( § 1035 ABGB ) und seines nützlichen ( § 1037 ABGB ) Aufwandes hat, bezüglich des letzteren überdies mit der Einschränkung, ‚daß hier der Maßstab für die Nützlichkeit kein abstrakter ist, sondern der klare Vorteil für den Herausgabeberechtigten nach seinen persönlichen Zwecken‘.« **RS0010233**: Ein Erwerber, der um die Genehmigungspflicht und die voraussichtliche Versagung wusste, sei »in Ansehung des Aufwandersatzes doch wie ein redlicher Besitzer zu behandeln« (Ausnahme im Einzelfall; nicht modelliert). **RS0114790**: Der Aufwandersatzanspruch nach § 331 oder § 336 unterliege »als Verwendungsanspruch grundsätzlich der dreißigjährigen Verjährung« (Verjährung nicht modelliert). **RS0010282**: Dem unredlichen Besitzer gebühre nicht der Ersatz des Aufwandes, sondern der seiner Kosten (nicht modelliert).
* **§ 338, OGH RS0010245** (`ECLI:AT:OGH0002:1954:RS0010245`): »Im Rückstelungsverfahren wird der redliche Besitzer erst durch die Zustellung jenes Rückstellungsantrages, zum unredlichen Besitzer […].« **RS0010239**: »Von der Zustellung des Rückstellungsantrages angefangen gebühren die Erträgnisse - auch wenn bei der Entziehung im übrigen die Regeln des redlichen Verkehrs eingehalten wurden - dem geschädigten Eigentümer.« **RS0010240**: »Die Bestimmung des § 338 ABGB besagt nicht, daß jemand im Einzelfall nicht auch schon vor Klagseinbringung als unredlicher Besitzer qualifiziert werden könnte.« **RS0010237** (Einantwortung, positive Kenntnis), **RS0010241** (Widerrufsbescheid), **RS0010242** (UrhG) und **RS0010278** (Pachtliegenschaft): nicht verwertet. Zum Anwendungsbereich siehe die Spannung unten (RS0010276, RS0010246, RS0058545).

## Spannungen

### § 329: „ohne Verantwortung“ gegenüber den Bereicherungsansprüchen des Verkürzten
**Art:** Einschränkung

**Wortlaut:** § 329 „Ein redlicher Besitzer kann schon allein aus dem Grunde des redlichen Besitzes die Sache, die er besitzt, ohne Verantwortung nach Belieben brauchen, verbrauchen, auch wohl vertilgen.“ (`NOR12018055`)

**Rechtsprechung:** OGH RS0010196: Das Recht zum Verbrauch »schließt zwar Schadenersatzansprüche wegen des Verlustes der Sache aus, enthebt ihn aber nicht der Verpflichtung, den Wert der Sache herauszugeben«. RS0108262: »Auch er hat kein Recht an der Sache und ist daher Bereicherungsansprüchen des Verkürzten ausgesetzt.« RS0010199: Nach Veräußerung vor Zustellung der Klage gelte »Nur ein Bereicherungsanspruch (Verwendungsanspruch) nach § 1041 ABGB ist möglich«.

**Modell:** `haftet329` hat zwei Lesarten (`Lesart329`): Nach dem `wortlaut` haftet der redliche Besitzer für den Verbrauch weder auf Schadenersatz noch auf Bereicherung; nach der `rechtsprechung` nicht auf Schadenersatz, wohl aber dem Grunde nach auf Bereicherung (Höhe und Maßstab, Wert der Sache oder individueller Nutzen, bleiben offen: RS0010196 gegen RS0108262). `lesarten_329_weichen_ab` zeigt den Unterschied.

### § 330: Früchte des redlichen Besitzers bei der Kondiktion ohne Gegenleistung
**Art:** Einschränkung

**Wortlaut:** § 330 „Dem redlichen Besitzer gehören alle aus der Sache entspringende Früchte, so bald sie von der Sache abgesondert worden sind“ (`NOR12018056`).

**Rechtsprechung:** OGH RS0010209: Im Falle der Kondiktion bestehe, wenn der Empfänger die Sache »ohne Gegenleistung erlangt hat«, »kein ausreichender Grund, dem Empfänger die Früchte zu belassen«. Dagegen RS0010220: Der redliche Besitzer sei berechtigt, die Nutzungen zu behalten, auch wenn die Sache infolge Beseitigung des Eigentumstitels herausgegeben werden musste; »Gegenüber dieser gesetzl. Vorschrift sind die Bestimmungen der §§ 1041, 1437 ABGB nicht anwendbar«.

**Modell:** `gehoertNach330` hat zwei Lesarten (`Lesart330`): `wortlaut` (auch RS0010220) und `rechtsprechung` (RS0010209: nicht bei Kondiktion ohne Gegenleistung). Sie gehen genau dann auseinander, wenn eine Kondiktion ohne Gegenleistung vorliegt und die Frucht sonst dem redlichen Besitzer gehörte (`lesarten_330_weichen_ab_gdw`). Welcher Rechtssatz sich durchsetzt, sagt das Modell nicht.

### § 335: „alle“ Vorteile gegenüber dem Anteil am Gesamterfolg
**Art:** Einschränkung

**Wortlaut:** § 335 „Der unredliche Besitzer ist verbunden, nicht nur alle durch den Besitz einer fremden Sache erlangte Vortheile zurück zu stellen; sondern auch diejenigen, welche der Verkürzte erlangt haben würde“ (`NOR12018061`).

**Rechtsprechung:** OGH RS0010249: »Vorteile, die nur durch sehr erhebliche Leistungen des unredlichen Besitzers entstanden sind, hat dieser nur teilweise - in der Regel nach der Beteiligung am Gesamterfolg - herauszugeben.« RS0107346: Auch der unredliche Bereicherungsschuldner habe »nicht alle Vorteile herauszugeben […], wenn er einen gewichtigen eigenen Beitrag für die Vermögensvermehrung leistete«.

**Modell:** `zurueckzustellen335` rechnet in der Lesart `wortlaut` alle Vorteile, in der Lesart `rechtsprechung` den Anteil des Verkürzten am Gesamterfolg (`anteilDesVerkuerztenPromille`; 1000 ist voll). Die Lesarten gehen genau dann auseinander, wenn der Anteil unter 1000 liegt und Vorteile da sind (`lesarten_335_weichen_ab`, `beispiel_335`). Wann ein Beitrag „sehr erheblich“ oder „gewichtig“ ist, entscheidet das Modell nicht; der Anteil ist Eingabe.

### § 338: Gilt die Gleichstellung auch bei der Rückgabe aufgrund eines Schuldverhältnisses?
**Art:** Höchstgericht

**Wortlaut:** § 338 „Auch der redliche Besitzer, wenn er durch richterlichen Ausspruch zur Zurückstellung der Sache verurtheilet wird, ist […] von dem Zeitpuncte der ihm zugestellten Klage, gleich einem unredlichen Besitzer zu behandeln“ (`NOR12018064`). Der Wortlaut unterscheidet nicht nach dem Grund der Rückstellung.

**Rechtsprechung:** OGH RS0010276: »§ 338 ABGB findet als allgemeine Rechtsregel auch bei schuldhafter Verzögerung der Übergabe einer nicht in Geld bestehenden Leistung Anwendung.« Dagegen RS0010246: »Bei Verletzung obliegatorischer Rechte kann Schadenersatz nur nach §§ 1295 ff ABGB, aber nicht nach den strengeren Vorschriften des § 338 ABGB gefordert werden«, und RS0058545: »Diese Bestimmungen sind nur im Fall einer Vindikation, nicht aber bei Abwicklung von Schuldverhältnissen anzuwenden.«

**Modell:** `behandlung338` hat zwei Lesarten (`LesartAnwendung338`): `auchSchuldverhaeltnisse` (Wortlaut, RS0010276) und `nurVindikation` (RS0010246, RS0058545). Sie gehen bei der Rückstellung aus einem Schuldverhältnis auseinander (`lesarten_338_weichen_ab`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 332 begrenzt den Ersatz nicht durch den wirklich gemachten Aufwand, § 331 schon. Nach dem Wortlaut kann der Ersatz für Verschönerungen den Aufwand übersteigen (`verschoenerung_kann_aufwand_uebersteigen`); ob das gewollt ist, sagt weder der Wortlaut noch ein gelesener Rechtssatz.
* § 335 Satz 2 „erstrecket sich der Ersatz bis zum Werthe der besondern Vorliebe“: Ob der Wert der besonderen Vorliebe zum Ersatz des Schadens hinzutritt oder ihn nach oben begrenzt, sagt der Wortlaut nicht. Das Modell rechnet ihn als Zuschlag zum Schaden (`vorliebe_nur_bei_straftat`); das ist eine Lesart, kein Beleg.
* § 338: Der Wortlaut sagt „von dem Zeitpuncte der ihm zugestellten Klage“; das Modell nimmt den Tag der Zustellung als ersten Tag der Gleichbehandlung (`grenze_klagezustellung`). Die Rechtssätze RS0010245 und RS0010239 stützen das für das Rückstellungsverfahren (»Von der Zustellung […] angefangen«). Dass Unredlichkeit auch früher eintreten kann, sagt RS0010240, es ändert die Regel nicht.
* § 338 zum Zufall: Der Halbsatz regelt nur den Besitzer, der erst durch die Klage unredlich behandelt wird; für den ursprünglich unredlichen Besitzer sagt § 338 nichts (`zufallshaftung338` gibt dafür `offen`).
* § 336 verweist nur auf die Geschäftsführung ohne Auftrag (§§ 1035 ff). Ob ein Aufwand zur Verschönerung „nützlich“ im Sinn des § 1037 ist, sagen weder § 336 noch RS0010286; das Modell gibt `offen` (`ersatzfaehig336`).

## Befunde

* **§ 329 (`haftet329`, `schadenersatz_nie`, `lesarten_329_weichen_ab`):** Der redliche Besitzer haftet nicht auf Schadenersatz für Verbrauch; ob er auf Bereicherung haftet, hängt von der Lesart ab; für den unredlichen sagt § 329 nichts.
* **§ 330 (`gehoertNach330`, `unredlicher_behaelt_nichts`, `frucht_nach_klage_nicht`, `frucht_braucht_absonderung`, `lesarten_330_weichen_ab_gdw`):** Früchte gehören dem redlichen Besitzer mit der Absonderung, andere Nutzungen mit Einhebung und Fälligkeit im ruhigen Besitz; ab der Klagezustellung (§ 338) nicht mehr.
* **§§ 331, 332 (`ersatz331`, `ersatz_hoechstens_aufwand`, `fruchtloser_aufwand_nichts`, `verschoenerung_kann_aufwand_uebersteigen`, `wegnahme_nur_bei_verschoenerung`):** Notwendiger oder nützlicher Aufwand wird nach dem gegenwärtigen Wert ersetzt, höchstens in Höhe des Aufwands; Verschönerung nur nach dem Wertzuwachs, mit Wahlrecht auf Wegnahme.
* **§ 333 (`kannPreisFordern333`, `verguetung333`, `preis_nie`, `verguetung_gdw`):** Den Preis kann auch der redliche Besitzer nicht fordern; wer redlicherweise eine fremde Sache gelöst und dem Eigentümer erweislichen Nutzen verschafft hat, kann eine angemessene Vergütung fordern, wenn der Eigentümer sie sonst schwerlich wiedererlangt hätte.
* **§ 335 (`zurueckzustellen335`, `rechtsprechung_nicht_mehr`, `lesarten_335_weichen_ab`, `vorliebe_nur_bei_straftat`):** Alle Vorteile samt den entgangenen und der Schaden; die besondere Vorliebe nur bei strafbarem Erwerb.
* **§ 336 (`ersatzfaehig336`, `notwendiger_aufwand_ersatzfaehig`):** Der unredliche Besitzer erhält notwendigen Aufwand ersetzt, nützlichen nach dem klaren Vorteil, Verschönerung ist offen.
* **§ 338 (`behandlung338`, `grenze_klagezustellung`, `unredlich_bleibt`, `ohne_verurteilung_bleibt_redlich`, `zufallshaftung338`, `redlich_bleibt_ohne_zufallshaftung`, `lesarten_338_weichen_ab`):** Ab der Zustellung der Klage und bei Verurteilung wird der redliche Besitzer wie ein unredlicher behandelt; für Zufall haftet er nur bei mutwilliger Verzögerung und nur, wenn der Zufall die Sache beim Eigentümer nicht getroffen hätte.

**Annahmen:** Wer redlich oder unredlich ist, steht fest und kommt als `Behandlung` herein (Ergebnis von `BesitzRedlichkeit`, § 328). Tatsachen (Absonderung, Einhebung, Fälligkeit, Verurteilung, Tag der Zustellung) und Beträge (in Cent, ganze Zahlen) sind Pflichtfelder; Wertungen (§ 333, § 336) sind `Wertung`. Rechnungen mit Anteilen laufen in Promille (ganzzahlig, abgerundet). Tage sind natürliche Zahlen; die Fristrechnung steht anderswo.

## Nicht modelliert

* **§ 334:** Verweis auf das Pfandrecht (Zurückbehaltungsrecht des redlichen Inhabers); keine Rechenregel, zitiert und als erfasst gezählt. Das Zurückbehaltungsrecht selbst steht in `Pfandrecht`.
* Die Klage auf Herausgabe (§ 366 ff, `Eigentum`), die Verjährung der Ansprüche, die Höhe der Bereicherungsansprüche nach der Rechtsprechung (Wert gegen individuellen Nutzen: RS0010196, RS0108262), Rückabwicklung gegenseitiger Verträge (RS0010214), der Erbschaftsbesitzer (RS0017961) und der Staat als Erbe (RS0102752), Zinsen als Nutzen (RS0108385), die Rechnungslegung des unredlichen Besitzers (RS0110732, RS0010260), Zurückbehaltungsrecht und Aufwand bei Liegenschaften (RS0011487, RS0010234).
* Die Geschäftsführung ohne Auftrag nach §§ 1035 ff (Module `GeschaeftsfuehrungOhneAuftrag`): Die Höhe des Ersatzes nach § 336 wird dort geregelt, hier nicht berechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 329 bis 336, 338 ABGB, OGH RS0010196, RS0108262, RS0010209, RS0010220, RS0130237, RS0010249, RS0010286, RS0010276, RS0010246 | `grenze_klagezustellung`, `lesarten_338_weichen_ab`, `zufall_nur_bei_mutwillen`, `lesarten_329_weichen_ab`, `lesarten_330_weichen_ab_gdw`, `ersatz_hoechstens_aufwand`, `verguetung_gdw`, `rechtsprechung_nicht_mehr`

namespace AustrianLawLean.ABGB.BesitzerRechte

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wie der Besitzer zu behandeln ist: wie ein redlicher oder wie ein unredlicher Besitzer. Das Ergebnis der Prüfung nach §§ 326 bis 328 und 338 (siehe `BesitzRedlichkeit`). -/
inductive Behandlung where
  /-- Wie ein redlicher Besitzer. -/
  | redlich
  /-- Wie ein unredlicher Besitzer. -/
  | unredlich
  deriving DecidableEq, Repr

/-! ## § 338: Gleichbehandlung ab Zustellung der Klage -/

/-- Der Grund des Anspruchs auf Rückstellung. -/
inductive Anspruchsart where
  /-- Die Sache wird als fremde Sache herausverlangt (Eigentumsklage, Vindikation). -/
  | vindikation
  /-- Die Rückgabe wird aus einem Schuldverhältnis verlangt (etwa aus einem Bestandverhältnis). -/
  | schuldverhaeltnis
  deriving DecidableEq, Repr

/-- Die Lesarten zum Anwendungsbereich des § 338 (siehe Spannung im Dateikopf). -/
inductive LesartAnwendung338 where
  /-- Wortlaut und RS0010276: auch bei der Rückgabe aus einem Schuldverhältnis. -/
  | auchSchuldverhaeltnisse
  /-- RS0010246, RS0058545: nur bei der Vindikation. -/
  | nurVindikation
  deriving DecidableEq, Repr

/-- § 338 Satz 1: Wie ist der Besitzer am Tag `zeitpunkt` (bezüglich Nutzungen, Schaden und Aufwand) zu behandeln? Der ursprünglich redliche Besitzer wird wie ein unredlicher behandelt, wenn er durch richterlichen Ausspruch zur Zurückstellung verurteilt wird (`verurteilt`), die Klage ihm am Tag `klageZugestellt` zugestellt wurde (`none`: noch nicht) und dieser Tag nicht nach dem `zeitpunkt` liegt. Bei der Rückgabe aus einem Schuldverhältnis gilt das nur in der Lesart `auchSchuldverhaeltnisse`. -/
def behandlung338 (l : LesartAnwendung338) (urspruenglich : Behandlung) (anspruch : Anspruchsart) (verurteilt : Bool)
    (klageZugestellt : Option Nat) (zeitpunkt : Nat) : Behandlung :=
  let anwendbar := match l, anspruch with
    | .nurVindikation, .schuldverhaeltnis => false
    | _, _ => true
  let klageSchonZugestellt := match klageZugestellt with
    | some z => decide (z ≤ zeitpunkt)
    | none => false
  match urspruenglich with
  | .unredlich => .unredlich
  | .redlich => if anwendbar && verurteilt && klageSchonZugestellt then .unredlich else .redlich

/-- **Befund (§ 338, Grenze):** Bei Zustellung der Klage am Tag 10 ist der redliche Besitzer am Tag 9 noch redlich zu behandeln, am Tag 10 und danach wie ein unredlicher. -/
theorem grenze_klagezustellung :
    behandlung338 .auchSchuldverhaeltnisse .redlich .vindikation true (some 10) 9 = .redlich ∧
    behandlung338 .auchSchuldverhaeltnisse .redlich .vindikation true (some 10) 10 = .unredlich ∧
    behandlung338 .auchSchuldverhaeltnisse .redlich .vindikation true (some 10) 11 = .unredlich := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 338):** Wer ursprünglich unredlich ist, bleibt es. -/
theorem unredlich_bleibt (l : LesartAnwendung338) (a : Anspruchsart) (v : Bool) (k : Option Nat) (t : Nat) :
    behandlung338 l .unredlich a v k t = .unredlich := rfl

/-- **Befund (§ 338 „wenn er […] verurtheilet wird“):** Ohne Verurteilung bleibt der redliche Besitzer redlich, auch nach Zustellung der Klage. -/
theorem ohne_verurteilung_bleibt_redlich (l : LesartAnwendung338) (a : Anspruchsart) (k : Option Nat) (t : Nat) :
    behandlung338 l .redlich a false k t = .redlich := by
  cases l <;> cases a <;> cases k <;> simp [behandlung338]

/-- **Befund (Spannung zu § 338):** Bei der Rückgabe aus einem Schuldverhältnis gehen die Lesarten auseinander: `auchSchuldverhaeltnisse` behandelt den verurteilten Besitzer ab Zustellung wie einen unredlichen, `nurVindikation` nicht. Bei der Vindikation stimmen sie überein. -/
theorem lesarten_338_weichen_ab :
    behandlung338 .auchSchuldverhaeltnisse .redlich .schuldverhaeltnis true (some 10) 12 = .unredlich ∧
    behandlung338 .nurVindikation .redlich .schuldverhaeltnis true (some 10) 12 = .redlich ∧
    behandlung338 .nurVindikation .redlich .vindikation true (some 10) 12 = .unredlich := ⟨rfl, rfl, rfl⟩

/-- § 338 Halbsatz 2: Haftet der Besitzer für den Zufall? `urspruenglich`: wie der Besitzer vor der Klage zu behandeln war; `nach`: wie er jetzt zu behandeln ist (`behandlung338`); `haetteEigentuemerAuchGetroffen`: Der Zufall hätte die Sache auch beim Eigentümer getroffen; `mutwillig`: Er hat die Zurückgabe durch einen mutwilligen Rechtsstreit verzögert. Ursprünglich redlich und noch redlich zu behandeln: nein (§ 329 „ohne Verantwortung“). Ursprünglich redlich, jetzt wie unredlich: nur bei mutwilliger Verzögerung und nur, wenn der Zufall die Sache beim Eigentümer nicht getroffen hätte. Ursprünglich unredlich: § 338 sagt nichts (`offen`). -/
def zufallshaftung338 (urspruenglich nach : Behandlung) (haetteEigentuemerAuchGetroffen mutwillig : Bool) : Wertung :=
  match urspruenglich, nach with
  | .redlich, .redlich => nein
  | .redlich, .unredlich => if !haetteEigentuemerAuchGetroffen && mutwillig then ja else nein
  | .unredlich, _ => offen

/-- **Befund (§ 338 Halbsatz 2):** Nach der Klage haftet der ursprünglich redliche Besitzer für den Zufall nur bei mutwilliger Verzögerung und nur für Zufälle, die die Sache beim Eigentümer nicht getroffen hätten. -/
theorem zufall_nur_bei_mutwillen (e m : Bool) :
    zufallshaftung338 .redlich .unredlich e m = ja ↔ (e = false ∧ m = true) := by
  cases e <;> cases m <;> decide

/-- **Befund (§ 329, § 338 Halbsatz 2):** Bleibt der ursprünglich redliche Besitzer redlich zu behandeln, haftet er für den Zufall nie, auch nicht bei Mutwillen. -/
theorem redlich_bleibt_ohne_zufallshaftung (e m : Bool) : zufallshaftung338 .redlich .redlich e m = nein := rfl

/-- **Befund (§ 338 Halbsatz 2, Gegenprobe):** Ohne mutwillige Verzögerung haftet er nicht, mit mutwilliger Verzögerung nicht für einen Zufall, der die Sache auch beim Eigentümer getroffen hätte; für den ursprünglich unredlichen Besitzer sagt § 338 nichts. -/
theorem zufall_beispiele :
    zufallshaftung338 .redlich .unredlich false false = nein ∧ zufallshaftung338 .redlich .unredlich true true = nein ∧
    zufallshaftung338 .unredlich .unredlich false true = offen := ⟨rfl, rfl, rfl⟩

/-! ## § 329: Verbrauch -/

/-- Die Lesarten zur Verantwortung des redlichen Besitzers beim Verbrauch (siehe Spannung im Dateikopf). -/
inductive Lesart329 where
  /-- Wortlaut: „ohne Verantwortung“. -/
  | wortlaut
  /-- RS0010196, RS0108262: Schadenersatz nein, Bereicherung dem Grunde nach ja. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Grund, auf den sich der Verkürzte stützt. -/
inductive Grund329 where
  /-- Schadenersatz wegen des Verlusts der Sache. -/
  | schadenersatz
  /-- Bereicherung (Wertersatz, Verwendungsanspruch). -/
  | bereicherung
  deriving DecidableEq, Repr

/-- § 329: Haftet der Besitzer für den Verbrauch der Sache aus dem Grund `g`? Der redliche Besitzer nie auf Schadenersatz; auf Bereicherung nur nach der Lesart `rechtsprechung` (und nur dem Grunde nach). Für den unredlichen Besitzer sagt § 329 nichts (`offen`; siehe § 335). -/
def haftet329 (l : Lesart329) (b : Behandlung) (g : Grund329) : Wertung :=
  match b with
  | .unredlich => offen
  | .redlich =>
    match g, l with
    | .schadenersatz, _ => nein
    | .bereicherung, .wortlaut => nein
    | .bereicherung, .rechtsprechung => ja

/-- **Befund (§ 329, RS0010196):** Der redliche Besitzer haftet für den Verbrauch in keiner Lesart auf Schadenersatz. -/
theorem schadenersatz_nie (l : Lesart329) : haftet329 l .redlich .schadenersatz = nein := by
  cases l <;> rfl

/-- **Befund (Spannung zu § 329):** Auf Bereicherung haftet der redliche Besitzer nach dem Wortlaut nicht, nach der Rechtsprechung dem Grunde nach schon. -/
theorem lesarten_329_weichen_ab :
    haftet329 .wortlaut .redlich .bereicherung = nein ∧ haftet329 .rechtsprechung .redlich .bereicherung = ja := ⟨rfl, rfl⟩

/-- **Befund (§ 329):** Für den unredlichen Besitzer regelt § 329 nichts. -/
theorem unredlicher_offen (l : Lesart329) (g : Grund329) : haftet329 l .unredlich g = offen := by
  cases l <;> cases g <;> rfl

/-! ## § 330: Früchte und Nutzungen -/

/-- Art der Nutzung: Frucht (§ 330 Halbsatz 1) oder andere Nutzung (Halbsatz 2). -/
inductive Nutzungsart where
  /-- Eine aus der Sache entspringende Frucht. -/
  | frucht
  /-- Eine andere Nutzung (etwa Zins, Miete). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Lesarten zu den Früchten bei der Kondiktion (siehe Spannung im Dateikopf). -/
inductive Lesart330 where
  /-- Wortlaut und RS0010220: immer. -/
  | wortlaut
  /-- RS0010209: nicht bei der Kondiktion einer ohne Gegenleistung erlangten Sache. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 330: Gehört die Nutzung dem Besitzer? Früchte dem redlichen Besitzer, sobald sie abgesondert sind (`abgesondert`); andere Nutzungen, wenn sie eingehoben (`eingehoben`) und während des ruhigen Besitzes fällig waren (`faellig`). Dem unredlichen Besitzer gehören sie nach § 330 nicht (er muss sie nach § 335 herausgeben). Nach der Lesart `rechtsprechung` nicht bei der Kondiktion ohne Gegenleistung (`kondiktionOhneGegenleistung`). -/
def gehoertNach330 (l : Lesart330) (b : Behandlung) (art : Nutzungsart) (abgesondert eingehoben faellig kondiktionOhneGegenleistung : Bool) : Bool :=
  match b with
  | .unredlich => false
  | .redlich =>
    let grund := match art with
      | .frucht => abgesondert
      | .andere => eingehoben && faellig
    let lesartOk := match l with
      | .wortlaut => true
      | .rechtsprechung => !kondiktionOhneGegenleistung
    grund && lesartOk

/-- **Befund (§ 330):** Dem unredlichen Besitzer gehört nach § 330 nichts. -/
theorem unredlicher_behaelt_nichts (l : Lesart330) (a : Nutzungsart) (x y z k : Bool) : gehoertNach330 l .unredlich a x y z k = false := by
  cases l <;> cases a <;> rfl

/-- **Befund (§ 330 mit § 338):** Eine Frucht, die der redliche Besitzer nach der Zustellung der Klage absondert, behandelt § 338 wie die eines unredlichen Besitzers, sie gehört ihm nicht mehr; eine vorher abgesonderte gehört ihm. -/
theorem frucht_nach_klage_nicht :
    gehoertNach330 .wortlaut (behandlung338 .auchSchuldverhaeltnisse .redlich .vindikation true (some 10) 12) .frucht true false false false = false ∧
    gehoertNach330 .wortlaut (behandlung338 .auchSchuldverhaeltnisse .redlich .vindikation true (some 10) 9) .frucht true false false false = true := ⟨rfl, rfl⟩

/-- **Befund (§ 330):** Eine Frucht gehört dem redlichen Besitzer erst, wenn sie abgesondert ist; Einhebung und Fälligkeit ersetzen die Absonderung nicht. -/
theorem frucht_braucht_absonderung (l : Lesart330) (k : Bool) :
    gehoertNach330 l .redlich .frucht false true true k = false := by
  cases l <;> rfl

/-- **Befund (Spannung zu § 330):** Die Lesarten gehen bei einer abgesonderten Frucht genau dann auseinander, wenn die Sache ohne Gegenleistung kondiziert wird. -/
theorem lesarten_330_weichen_ab_gdw (k : Bool) :
    gehoertNach330 .wortlaut .redlich .frucht true false false k ≠ gehoertNach330 .rechtsprechung .redlich .frucht true false false k ↔ k = true := by
  cases k <;> decide

/-- **Befund (§ 330 Halbsatz 2):** Eine andere Nutzung gehört dem redlichen Besitzer nur, wenn sie eingehoben und im ruhigen Besitz fällig war; fehlt eines von beiden, nicht. -/
theorem andere_nutzung_braucht_beides :
    gehoertNach330 .wortlaut .redlich .andere false true true false = true ∧
    gehoertNach330 .wortlaut .redlich .andere false true false false = false ∧
    gehoertNach330 .wortlaut .redlich .andere false false true false = false := ⟨rfl, rfl, rfl⟩

/-! ## §§ 331, 332: Aufwand des redlichen Besitzers -/

/-- Die Art des Aufwands (§§ 331, 332). -/
inductive Aufwandsart where
  /-- Notwendiger Aufwand zur fortwährenden Erhaltung der Substanz (§ 331). -/
  | notwendig
  /-- Nützlicher Aufwand zur Vermehrung noch fortdauernder Nutzungen (§ 331). -/
  | nuetzlich
  /-- Aufwand nur zum Vergnügen und zur Verschönerung (§ 332). -/
  | vergnuegenOderVerschoenerung
  deriving DecidableEq, Repr

/-- Ein Aufwand des Besitzers; Beträge in Cent. -/
structure Aufwand where
  /-- Die Art. -/
  art : Aufwandsart
  /-- Der wirklich gemachte Aufwand (§ 331). -/
  gemacht : Nat
  /-- Der noch vorhandene, gegenwärtige Wert des Aufwands (§ 331, RS0130237) bzw. der Wertzuwachs nach dem gemeinen Wert (§ 332). -/
  vorhandenerWert : Nat
  /-- Der Aufwand kann ohne Schaden der Substanz weggenommen werden (§ 332). -/
  ohneSchadenWegnehmbar : Bool
  deriving DecidableEq, Repr

/-- §§ 331, 332: Der Ersatz an den redlichen Besitzer in Cent. Notwendiger und nützlicher Aufwand: der gegenwärtige Wert, höchstens der wirklich gemachte Aufwand. Verschönerung: nur der Wertzuwachs (ohne Begrenzung durch den Aufwand im Wortlaut). -/
def ersatz331 (a : Aufwand) : Nat :=
  match a.art with
  | .notwendig => min a.vorhandenerWert a.gemacht
  | .nuetzlich => min a.vorhandenerWert a.gemacht
  | .vergnuegenOderVerschoenerung => a.vorhandenerWert

/-- § 332 Halbsatz 2: Der vorige Besitzer darf bei Aufwand zur Verschönerung wegnehmen, was ohne Schaden der Substanz weggenommen werden kann. -/
def darfWegnehmen332 (a : Aufwand) : Bool :=
  match a.art with
  | .vergnuegenOderVerschoenerung => a.ohneSchadenWegnehmbar
  | _ => false

/-- **Befund (§ 331, RS0130237):** Für notwendigen und nützlichen Aufwand ist der Ersatz nie höher als der gemachte Aufwand und nie höher als der gegenwärtige Wert. -/
theorem ersatz_hoechstens_aufwand (a : Aufwand) (h : a.art ≠ .vergnuegenOderVerschoenerung) :
    ersatz331 a ≤ a.gemacht ∧ ersatz331 a ≤ a.vorhandenerWert := by
  cases a with
  | mk art g v w =>
    cases art <;> simp_all [ersatz331, Nat.min_le_left, Nat.min_le_right]

/-- **Befund (§ 331, RS0130237):** Fruchtloser Aufwand (kein vorhandener Wert) wird nicht ersetzt, ebenso keine den Aufwand übersteigende Werterhöhung. -/
theorem fruchtloser_aufwand_nichts :
    ersatz331 ⟨.notwendig, 1000, 0, false⟩ = 0 ∧ ersatz331 ⟨.nuetzlich, 1000, 1500, false⟩ = 1000 ∧
    ersatz331 ⟨.nuetzlich, 1000, 400, false⟩ = 400 := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 332, Wortlautfrage):** Für Verschönerung wird der Wertzuwachs ersetzt, auch wenn er den Aufwand übersteigt (der Wortlaut nennt keine Obergrenze). -/
theorem verschoenerung_kann_aufwand_uebersteigen :
    ersatz331 ⟨.vergnuegenOderVerschoenerung, 1000, 1500, false⟩ = 1500 ∧
    ersatz331 ⟨.vergnuegenOderVerschoenerung, 1000, 1500, false⟩ > 1000 := ⟨rfl, by decide⟩

/-- **Befund (§ 332 Halbsatz 2):** Wegnahme ohne Schaden der Substanz gibt es nur bei Aufwand zur Verschönerung und nur, wenn sie ohne Schaden möglich ist. -/
theorem wegnahme_nur_bei_verschoenerung (g v : Nat) (w : Bool) :
    darfWegnehmen332 ⟨.notwendig, g, v, w⟩ = false ∧ darfWegnehmen332 ⟨.nuetzlich, g, v, w⟩ = false ∧
    darfWegnehmen332 ⟨.vergnuegenOderVerschoenerung, g, v, w⟩ = w := ⟨rfl, rfl, rfl⟩

/-! ## § 333: Preis und Lösung -/

/-- § 333 Satz 1: Kann der redliche Besitzer den Preis fordern, den er seinem Vormann gegeben hat? Nein. -/
def kannPreisFordern333 (_b : Behandlung) : Bool := false

/-- **Befund (§ 333 Satz 1, RS0010209):** Weder ein redlicher noch ein unredlicher Besitzer kann den Preis fordern (der Satz nennt „selbst der redliche Besitzer“). -/
theorem preis_nie (b : Behandlung) : kannPreisFordern333 b = false := rfl

/-- Die Voraussetzungen der Vergütung nach § 333 Satz 2 (Wertungen). -/
structure Loesung where
  /-- Die Sache wurde „redlicher Weise“ gelöst. -/
  redlicherWeise : Wertung
  /-- Der Eigentümer hätte die Sache „sonst schwerlich wieder erlangt“. -/
  sonstSchwerlichWiedererlangt : Wertung
  /-- Dem Eigentümer wurde ein „erweislicher Nutzen“ verschafft. -/
  erweislicherNutzen : Wertung
  deriving DecidableEq, Repr

/-- § 333 Satz 2: Kann der Löser eine angemessene Vergütung fordern? Alle drei Voraussetzungen müssen vorliegen. -/
def verguetung333 (l : Loesung) : Wertung :=
  und l.redlicherWeise (und l.sonstSchwerlichWiedererlangt l.erweislicherNutzen)

/-- **Befund (§ 333 Satz 2):** Die Vergütung steht genau dann fest, wenn alle drei Voraussetzungen feststehen. -/
theorem verguetung_gdw (l : Loesung) :
    verguetung333 l = ja ↔ (l.redlicherWeise = ja ∧ l.sonstSchwerlichWiedererlangt = ja ∧ l.erweislicherNutzen = ja) := by
  obtain ⟨a, b, c⟩ := l
  cases a <;> cases b <;> cases c <;> simp [verguetung333, Wertung.und]

/-- **Befund (§ 333 Satz 2):** Fehlt eine Voraussetzung feststehend (etwa der erweisliche Nutzen), gibt es keine Vergütung, auch wenn die anderen offen sind. -/
theorem fehlende_voraussetzung_keine_verguetung :
    verguetung333 ⟨offen, ja, nein⟩ = nein ∧ verguetung333 ⟨ja, offen, ja⟩ = offen := ⟨rfl, rfl⟩

/-! ## § 335: Pflichten des unredlichen Besitzers -/

/-- Die Lesarten zu „alle“ Vorteile (siehe Spannung im Dateikopf). -/
inductive Lesart335 where
  /-- Wortlaut: alle erlangten und alle entgangenen Vorteile. -/
  | wortlaut
  /-- RS0010249, RS0107346: bei gewichtigem eigenen Beitrag nur der Anteil des Verkürzten am Gesamterfolg. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Größen zu § 335 in Cent. -/
structure Herausgabe where
  /-- Die durch den Besitz erlangten Vorteile. -/
  erlangteVorteile : Nat
  /-- Die Vorteile, „welche der Verkürzte erlangt haben würde“. -/
  entgangeneVorteile : Nat
  /-- Der durch den Besitz entstandene Schaden. -/
  schaden : Nat
  /-- Der Besitzer ist durch eine in den Strafgesetzen verbotene Handlung zum Besitz gelangt. -/
  durchStrafbareHandlung : Bool
  /-- Der Wert der besonderen Vorliebe. -/
  vorliebe : Nat
  /-- Anteil des Verkürzten am Gesamterfolg in Promille (1000: voll); nur für die Lesart `rechtsprechung` erheblich. -/
  anteilDesVerkuerztenPromille : Nat
  deriving DecidableEq, Repr

/-- § 335: Der Betrag in Cent, den der unredliche Besitzer zurückzustellen und zu ersetzen hat: die erlangten und die entgangenen Vorteile (je nach Lesart ganz oder im Anteil des Verkürzten) und der Schaden, bei strafbarem Erwerb samt dem Wert der besonderen Vorliebe (als Zuschlag; siehe Wortlautfragen). -/
def zurueckzustellen335 (l : Lesart335) (h : Herausgabe) : Nat :=
  let vorteile := h.erlangteVorteile + h.entgangeneVorteile
  let vorteileHerauszugeben := match l with
    | .wortlaut => vorteile
    | .rechtsprechung => vorteile * h.anteilDesVerkuerztenPromille / 1000
  let schadenErsatz := h.schaden + (if h.durchStrafbareHandlung then h.vorliebe else 0)
  vorteileHerauszugeben + schadenErsatz

/-- **Befund (Spannung zu § 335):** Die Rechtsprechung verlangt nie mehr als der Wortlaut, wenn der Anteil höchstens 1000 Promille beträgt. -/
theorem rechtsprechung_nicht_mehr (h : Herausgabe) (hk : h.anteilDesVerkuerztenPromille ≤ 1000) :
    zurueckzustellen335 .rechtsprechung h ≤ zurueckzustellen335 .wortlaut h := by
  have h1 : (h.erlangteVorteile + h.entgangeneVorteile) * h.anteilDesVerkuerztenPromille / 1000 ≤ h.erlangteVorteile + h.entgangeneVorteile := by
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm 1000]
    exact Nat.mul_le_mul_left _ hk
  simp only [zurueckzustellen335]
  omega

/-- **Befund (Spannung zu § 335):** Bei einem Anteil von 60 Prozent (600 Promille) an Vorteilen von 10 000 Cent und 2000 Cent Schaden stellt der Besitzer nach dem Wortlaut 12 000 Cent zurück, nach der Rechtsprechung 8000 Cent. Bei vollem Anteil stimmen beide überein. -/
theorem beispiel_335 :
    zurueckzustellen335 .wortlaut ⟨10000, 0, 2000, false, 0, 600⟩ = 12000 ∧
    zurueckzustellen335 .rechtsprechung ⟨10000, 0, 2000, false, 0, 600⟩ = 8000 ∧
    zurueckzustellen335 .rechtsprechung ⟨10000, 0, 2000, false, 0, 1000⟩ = 12000 := ⟨rfl, rfl, rfl⟩

/-- **Befund (Spannung zu § 335):** Die Lesarten gehen auseinander, sobald der Anteil unter 1000 liegt und Vorteile da sind. -/
theorem lesarten_335_weichen_ab (e n s v : Nat) (p : Bool) (a : Nat) (ha : a < 1000) (hp : 0 < e + n) :
    zurueckzustellen335 .wortlaut ⟨e, n, s, p, v, a⟩ ≠ zurueckzustellen335 .rechtsprechung ⟨e, n, s, p, v, a⟩ := by
  simp only [zurueckzustellen335]
  have : (e + n) * a / 1000 < e + n := by
    apply Nat.div_lt_of_lt_mul
    rw [Nat.mul_comm 1000]
    exact Nat.mul_lt_mul_of_pos_left ha hp
  omega

/-- **Befund (§ 335 Satz 2):** Der Wert der besonderen Vorliebe wird nur ersetzt, wenn der Besitz durch eine strafbare Handlung erlangt wurde. -/
theorem vorliebe_nur_bei_straftat (l : Lesart335) (e n s v a : Nat) :
    zurueckzustellen335 l ⟨e, n, s, true, v, a⟩ = zurueckzustellen335 l ⟨e, n, s, false, v, a⟩ + v := by
  simp only [zurueckzustellen335, Bool.false_eq_true, ↓reduceIte]
  omega

/-! ## § 336: Aufwand des unredlichen Besitzers -/

/-- § 336 mit RS0010286: Kann der unredliche Besitzer Ersatz seines Aufwands verlangen? Notwendiger Aufwand: ja; nützlicher nur, wenn der Vorteil für den Herausgabeberechtigten nach dessen persönlichen Zwecken klar ist (`klarerVorteil`, Wertung); Aufwand zur Verschönerung: offen (ob er „nützlich“ im Sinn des § 1037 ist, sagt der Rechtssatz nicht). -/
def ersatzfaehig336 (art : Aufwandsart) (klarerVorteil : Wertung) : Wertung :=
  match art with
  | .notwendig => ja
  | .nuetzlich => klarerVorteil
  | .vergnuegenOderVerschoenerung => offen

/-- **Befund (§ 336, RS0010286):** Notwendiger Aufwand ist stets ersatzfähig, was immer zum klaren Vorteil offen ist; nützlicher folgt dem klaren Vorteil; Verschönerung ist offen. -/
theorem notwendiger_aufwand_ersatzfaehig (k : Wertung) :
    ersatzfaehig336 .notwendig k = ja ∧ ersatzfaehig336 .nuetzlich k = k ∧ ersatzfaehig336 .vergnuegenOderVerschoenerung k = offen := ⟨rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.BesitzerRechte
