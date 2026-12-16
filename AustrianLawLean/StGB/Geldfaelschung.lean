import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Geldfälschung, Verringerung von Geldmünzen und Weitergabe von Falschgeld (§§ 232 bis 237, 241 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 232 (`NOR40050401`), § 233 (`NOR40173712`), § 234 (`NOR40173713`), § 235 (`NOR40173714`), § 236 (`NOR40173715`), § 237 (`NOR40017135`), § 241 (`NOR40017137`).

Das Modul prüft die Tatbestände des Dreizehnten Abschnitts rund um Geld: Nachmachen und Verfälschen von Geld (§ 232 Abs 1, 3), das
Übernehmen im Einverständnis mit dem Fälscher (§ 232 Abs 2), Weitergabe und Besitz von Falschgeld (§ 233), die Verringerung von
Geldmünzen (§ 234), den Münzabfall (§ 235) und die privilegierte Weitergabe nach gutgläubigem Empfang (§ 236). § 237 dehnt die
Tatbestände der §§ 232, 233 und 236 auf bestimmte Wertpapiere aus, § 241 auf das Geld des Auslands. Wertzeichen (§ 238), Vorbereitung
und Tätige Reue (§§ 239, 240) stehen in `StGB.Wertzeichenfaelschung`, die unbaren Zahlungsmittel (§§ 241a bis 241h) in
`StGB.UnbareZahlungsmittel`.

Zitate:
* **§ 232 StGB:** Abs 1: „Wer Geld mit dem Vorsatz nachmacht oder verfälscht, daß es als echt und unverfälscht in Verkehr gebracht werde, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer solches nachgemachtes oder verfälschtes Geld im Einverständnis mit einem an der Fälschung Beteiligten (§ 12) oder einem Mittelsmann mit dem Vorsatz übernimmt, es als echt und unverfälscht in Verkehr zu bringen.“ Abs 3: „Als Nachmachen von Geld gilt auch die Herstellung unter Nutzung der zur rechtmäßigen Herstellung bestimmten Einrichtungen oder Materialien, jedoch unter Missachtung der Rechte oder der Bedingungen, nach denen die zuständigen Stellen zur Geldausgabe befugt sind, und ohne die Zustimmung dieser Stellen.“
* **§ 233 StGB:** Abs 1: „Wer nachgemachtes oder verfälschtes Geld“ Z 1: „mit dem Vorsatz, dass es als echt und unverfälscht ausgegeben werde, einführt, ausführt, befördert, außer dem im § 232 Abs. 2 genannten Fall von einem anderen übernimmt, sich sonst verschafft oder besitzt oder“ Z 2: „als echt und unverfälscht ausgibt, ist mit Freiheitsstrafe bis zu fünf Jahren zu bestrafen.“ Abs 2: „Wer die Tat an nachgemachtem oder verfälschtem Geld im Nennwert von mehr als 300 000 Euro begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 234 StGB:** Abs 1: „Wer eine Geldmünze mit dem Vorsatz verringert, daß sie als vollwertig ausgegeben werde, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 2: „Wer eine verringerte Geldmünze“ Z 1: „mit dem Vorsatz, daß sie als vollwertig ausgegeben werde, von einem anderen übernimmt oder sich auf andere Weise verschafft oder“ Z 2: „als vollwertig ausgibt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Wer die Tat an verringerten Geldmünzen begeht, deren Nennwert 300 000 Euro übersteigt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 235 StGB:** „Wer das von einem anderen durch die Verringerung von Geldmünzen (§ 234 Abs. 1) gewonnene Metall kauft, zum Pfand nimmt oder sonst an sich bringt, verheimlicht oder verhandelt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 236 StGB:** Abs 1: „Wer nachgemachtes oder verfälschtes Geld oder eine verringerte Geldmünze als echt und unverfälscht oder als vollwertig weitergibt, ist, wenn er oder ein anderer für ihn das Geld oder die Münze gutgläubig als echt und unverfälscht oder als vollwertig empfangen hat, ohne sich dadurch strafbar zu machen, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer eine der im Abs. 1 genannten Handlungen für einen anderen begeht, der, ohne sich dadurch strafbar zu machen, das Geld oder die Münze gutgläubig als echt und unverfälscht oder als vollwertig empfangen hat.“
* **§ 237 StGB:** „Nach den §§ 232, 233 oder 236 ist auch zu bestrafen, wer eine der dort mit Strafe bedrohten Handlungen in Beziehung auf Banknoten oder Geldmünzen, die nicht gesetzliche Zahlungsmittel sind, Pfandbriefe, Teilschuldverschreibungen, Aktien oder sonstige Anteilscheine, Zins-, Genuß-, Gewinnanteil- oder Erneuerungsscheine begeht, sofern diese Wertpapiere auf Inhaber lauten.“
* **§ 241 StGB:** „Die Bestimmungen dieses Abschnitts gelten auch für Geld, Wertpapiere, Wertzeichen sowie zur Ausgabe als gesetzliches Zahlungsmittel bestimmte Banknoten und Geldmünzen des Auslands.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 232 (31 Treffer, mehr als zehn: die übrigen 21 nicht gelesen), § 233
(16 Treffer, mehr als zehn: die übrigen sechs nicht gelesen), § 234 (0 Treffer), § 235 (0 Treffer), § 236 (3 Treffer), § 237 (2 Treffer),
§ 241 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Alle gelesenen Rechtssätze im Wortlaut (zu mehreren Paragraphen steht der Rechtssatz einmal):
* § 232, OGH **RS0095665** (`ECLI:AT:OGH0002:1984:RS0095665`, 11Os92/84; 12Os40/96 (12Os41/96); 15Os36/97 (15Os90/97); 12Os87/99; 13Os56/07w; 14Os79/16y; 14Os56/20x; 14Os72/21a; 12Os14/26i; 2026-03-24): »Für die Annahme eines "Einverständnisses mit dem Mittelsmann" genügt es, wenn der Täter sich dessen bewusst ist - wobei bedingter Vorsatz genügt -, dass die Person, von der er das Falschgeld übernimmt, mit dem Fälscher, wenn auch nur durch weitere an der Fälschung Beteiligte (§ 12 StGB) und/oder Mittelspersonen, die den gleichen Vorsatz hatten, in Verbindung steht.« Einordnung: Auslegung des Merkmals „im Einverständnis“ (Abs 2); bedingter Vorsatz genügt. Das Modell führt das Einverständnis als Wertung des Aufrufers (Konstruktor Handlung.uebernehmen), die Rechtsprechung sagt, was dafür genügt.
* § 232, OGH **RS0133999** (`ECLI:AT:OGH0002:2022:RS0133999`, 14Os132/21z; 12Os14/26i; 2026-03-24): »Die Eignung eines Falsifikats, den Eindruck zu erwecken, es handle sich um echtes Geld, betrifft eine Rechtsfrage (so schon 13 Os 134/10w). Nicht diese selbst, sondern die für die Beurteilung der Rechtsfrage erforderlichen konkreten Umstände des Einzelfalles sind daher Gegenstand von Feststellungen und Bezugspunkt des Vorsatzes.« Einordnung: Die Eignung des Falsifikats ist eine Rechtsfrage, der Vorsatz bezieht sich auf die Umstände. Das Modell führt die Eignung als Wertung (Feld eignung).
* § 232, § 233, OGH **RS0095642** (`ECLI:AT:OGH0002:1984:RS0095642`, 9Os150/84; 14Os62/04; 13Os134/10w; 14Os117/13g; 14Os132/21z; 13Os86/25h; 12Os14/26i; 2026-03-24): »1.) Geld ist nachgemacht, wenn es den Anschein gültigen echten Geldes erweckt und im gewöhnlichen Geldverkehr den Arglosen zu täuschen vermag, wobei an die Ähnlichkeit mit echtem Geld nicht allzu hohe Anforderungen gestellt werden dürfen. 2.) Auch eine Fälschung, die der Fachmann auf den ersten Blick als solche erkennen und die im Normalfall auch einem Laien sofort auffallen würde, kann Objekt eines Geldfälschungsdelikts sein, wenn sie im gewöhnlichen Geldverkehr wenigstens zur Täuschung eines Arglosen, Nachlässigen oder Sehbehinderten geeignet ist. 3.) Von einer den Anschein echten Geldes nicht erweckenden (und daher zur Vortäuschung von echtem Geld absolut ungeeigneten) Fälschung könnte nur dann gesprochen werden, wenn sie unter gar keinen Umständen geeignet ist, von irgendjemandem als echtes Geld angesehen zu werden.« Einordnung: Maßstab für „nachgemacht“ (Anschein echten Geldes, nicht allzu hohe Anforderungen). Das ist der Inhalt der Wertung im Feld eignung; das Modell entscheidet sie nicht.
* § 232, § 233, § 236, § 241, OGH **RS0126901** (`ECLI:AT:OGH0002:2011:RS0126901`, 13Os134/10w; 2011-05-12): »Die Existenz einer bestimmten, als Zahlungsmittel gesetzlich vorgesehenen Banknote als Vorbild ist keine Voraussetzung des Nachmachens. Das Falsifikat muss aber, um den Anforderungen an die Verwechslungstauglichkeit zu genügen, im Wesentlichen die von der Allgemeinheit (den Teilnehmern am Zahlungsverkehr) als für ein gesetzliches Zahlungsmittel wesensbestimmend angesehenen Merkmale aufweisen. Deshalb kommt ‑ unter der Voraussetzung der Verwechslungstauglichkeit ‑ auch sogenanntes […]« Einordnung: Kein bestimmtes Vorbild nötig, auch „Fantasiegeld“ kann Tatobjekt sein, wenn es verwechslungstauglich ist. Gehört zur Wertung eignung; ein eigener Parameter für das Vorbild ist deshalb nicht modelliert.
* § 232, OGH **RS0095661** (`ECLI:AT:OGH0002:1977:RS0095661`, 9Os63/77; 9Os162/76; 11Os206/85; 11Os1/96 (11Os11/96); 15Os36/97 (15Os90/97); 11Os135/04; 13Os56/07w; 14Os79/16y; 14Os56/20x; 2020-07-21): »Das Delikt der Geldfälschung nach § 232 Abs 2 StGB ist mit der Übernahme der Falsifikate mit dem Vorsatz, sie in Verkehr zu bringen, vollendet.« Einordnung: § 232 Abs 2 ist mit der Übernahme vollendet. Das Modell prüft die vollendete Tat; die Handlung ist die Übernahme (Handlung.uebernehmen).
* § 232, OGH **RS0122323** (`ECLI:AT:OGH0002:2007:RS0122323`, 13Os56/07w; 15Os124/16y; 2016-12-14): »Selbständige Taten im Sinn des § 232 Abs 2 StGB sind nach Maßgabe einzelner Übernahmen voneinander abzugrenzen. Zahl sowie Nennwert der von ein- und derselben Übernahme betroffenen Falsifikate stellen keine entscheidende Tatsache dar.« Einordnung: Zählung selbständiger Taten nach Übernahmen; Konkurrenz und Tatmehrheit sind nicht modelliert.
* § 232, OGH **RS0122322** (`ECLI:AT:OGH0002:2007:RS0122322`, 13Os56/07w; 14Os79/16y; 2016-10-20): »Für eine Verurteilung wegen Geldfälschung nach § 232 Abs 2 StGB wegen des Versuchs, Falsifikate als unmittelbare Täter […]« Einordnung: Versuch (§ 15) und Bestimmungstäterschaft (§ 12); das Modell prüft nur die vollendete Tat, der Versuch gehört in den Allgemeinen Teil.
* § 232, OGH **RS0133244** (`ECLI:AT:OGH0002:2020:RS0133244`, 14Os56/20x; 2020-07-21): »Eine Bestellung von Falschgeld im Internet stellt grundsätzlich eine sozial auffällige Handlung dar, durch welche die Gefahr der Beeinträchtigung des von § 232 Abs 2 StGB geschützten Rechtsguts unmittelbar geschaffen werden kann. Sie ist dann als ausführungsnahe Handlung zu beurteilen, wenn – nach der Vorstellung des Täters – durch die Bestellung ein Geschehensablauf in Gang gesetzt werden soll, auf den der Täter nicht mehr eingreifen kann (oder muss) und der ex ante betrachtet bei normalem Verlauf ohne weitere Zwischenschritte zur Gewahrsamserlangung führt. Ob das Falschgeld zum Zeitpunkt der Bestellung (tatsächlich oder nach der Erwartung des Täters) bereits existierte, ist dagegen nicht entscheidend, weil bei der Abgrenzung von strafloser Vorbereitungshandlung und Versuch auf den konkreten Tatplan abzustellen ist, von dem aus bei objektiver Ex-ante-Betrachtung das Fehlen von Zwischenakten des Täters, nicht von Dritten zu beurteilen ist.« Einordnung: Abgrenzung von Vorbereitung und Versuch bei der Internetbestellung von Falschgeld; nicht modelliert (Versuch, § 15).
* § 232, OGH **RS0104098** (`ECLI:AT:OGH0002:2003:RS0104098`, 15Os37/03; 14Os7/16k; 2016-03-08): »Eine im Ausland begangene (§ 67 Abs 2 StGB) Geldfälschung (§ 232 Abs 1 oder 2 StGB) von Euro-Banknoten, Euro-Münzen oder Cent-Münzen unterliegt gemäß § 64 Abs 1 Z 4 StGB schon deshalb der inländischen Gerichtsbarkeit, weil die nach dieser Bestimmung erforderliche Verletzung österreichischer Interessen immer dann gegeben ist, wenn in Österreich als gesetzliches Zahlungsmittel bestimmtes Geld Tatobjekt eines Deliktes nach § 232 StGB ist.« Einordnung: Gerichtsbarkeit für Auslandstaten bei Euro (§ 64 Abs 1 Z 4); nicht modelliert (Geltungsbereich, nicht dieses Paket).
* § 232, § 233, OGH **RS0126902** (`ECLI:AT:OGH0002:2011:RS0126902`, 13Os134/10w; 12Os133/14x; 14Os98/23b; 2023-10-24): »Es ist grundsätzlich von echter Konkurrenz von Geldfälschungs- und Vermögensdelikten auszugehen: Wer falsches oder verfälschtes Geld weitergibt, erfüllt in der Regel neben der jeweiligen strafbaren Handlung des 13. Abschnitts (§ 233 Abs 1 Z 2 oder § 236 StGB) auch den Tatbestand des Betrugs. Idealkonkurrierende Verwirklichung der in Rede stehenden Tatbestände ist begrifflich nicht ausgeschlossen, weshalb Exklusivität ausscheidet. Ebenso scheidet Spezialität mangels vollständiger Überdeckung eines Tatbestands (Gattung) durch einen ‑ weitere Elemente enthaltenden ‑ anderen (Art) aus. Schließlich kommt Verdrängung des nach § 147 Abs 3 StGB schadensqualifizierten Betrugs durch Weitergabe nachgemachten Geldes nach § 233 Abs 1 Z 2 und Abs 2 oder § 236 StGB unter dem Aspekt einer sogenannten typischen Begleittat nicht in Betracht.« Einordnung: Echte Konkurrenz mit Betrug; Konkurrenzen sind nicht modelliert, der Strafrahmen des Modells gilt je Tatbestand.
* § 233, OGH **RS0095673** (`ECLI:AT:OGH0002:1977:RS0095673`, 12Os84/77; 12Os133/14x; 14Os38/25g; 2025-06-12): »Der Täter, der mit dem selben Falschgeld eine Tathandlung nach Z 1 und eine nach Z 2 Abs 1 des § 233 StGB begeht, verantwortet nur § 233 Abs 1 Z 2 StGB.« Einordnung: Wer mit demselben Falschgeld Z 1 und Z 2 verwirklicht, verantwortet nur Z 2. Beide haben im Modell denselben Strafrahmen (`z1_z2_gleicher_rahmen`); eine Verurteilung nach Z 2 statt Z 1 ändert den Rahmen also nicht. Die Konkurrenz selbst ist nicht modelliert.
* § 233, OGH **RS0130353** (`ECLI:AT:OGH0002:2015:RS0130353`, 15Os89/15z; 14Os38/25g; 2025-06-12): »Bei § 233 Abs 1 Z 1 StGB handelt es sich um ein kumulatives Mischdelikt.« Einordnung: Z 1 ist ein kumulatives Mischdelikt (mehrere Handlungen am selben Falschgeld sind eine Tat). Zählung von Taten ist nicht modelliert; Parameter ist eine Handlung.
* § 233, OGH **RS0124022** (`ECLI:AT:OGH0002:2008:RS0124022`, 14Os76/08w; 12Os133/14x; 11Os94/14d; 14Os78/14y; 13Os4/15k; 13Os115/16k; 12Os14/18b; 14Os117/18i; 13Os85/18a; 11Os121/19g; 11Os126/19t; 14Os60/21m; 2021-08-10): »Eine typische Begleittat liegt vor, wenn die Verwirklichung eines bestimmten Deliktstypus regelmäßig mit der Erfüllung eines anderen Deliktstypus verbunden ist und die Begleittat im Verhältnis zur Haupttat einen wesentlich geringeren Unwertgehalt aufweist. Es ist nicht erforderlich, dass sich die Begleittat gegen dasselbe Rechtsgut richtet. Auch findet die Annahme einer Begleittat durch die formelle Vollendung der Haupttat keine starre Grenze.« Einordnung: Begriff der typischen Begleittat (Konkurrenz); nicht modelliert.
* § 233, § 236, OGH **RS0132567** (`ECLI:AT:OGH0002:2019:RS0132567`, 11Os46/19b; 2019-04-23): »In den Tatbestandsvarianten des Beförderns (dritter Fall) und des Besitzens (sechster Fall) ist § 233 Abs 1 Z 1 StGB um jene Fälle teleologisch zu reduzieren, in denen der Täter das nachgemachte oder verfälsche Geld zuvor gutgläubig (iSd § 236 StGB) als echt und unverfälscht empfangen hat.« Einordnung: Teleologische Reduktion von Z 1 beim Befördern und Besitzen nach gutgläubigem Empfang. Das Modell setzt sie um (`teleologisch_reduziert`); der Wortlaut kennt die Einschränkung nicht, siehe Spannungen.
* § 233, OGH **RS0130352** (`ECLI:AT:OGH0002:2015:RS0130352`, 15Os89/15z; 2015-10-07): »Für das Verbrechen der Weitergabe und des Besitzes nachgemachten oder verfälschten Geldes nach § 233 Abs 1 und Abs 2 StGB gilt das Zusammenrechnungsprinzip des § 29 StGB.« Einordnung: Zusammenrechnung nach § 29 auch bei Abs 2; das Modell rechnet die Nennwerte der Taten zusammen (Feld nennwerteCent, `zusammenrechnung_hebt_ueber_grenze`).
* § 233, OGH **RS0095675** (`ECLI:AT:OGH0002:1988:RS0095675`, 12Os8/88; 15Os156/94; 1994-12-20): »§ 233 Abs 1 Z 2 StGB erfaßt auch jene Fälle, in welchen der Täter erst im Zeitpunkt der Ausgabe der Falsifikate von deren Falschheit Kenntnis hat und sie mit dieser Kenntnis in die Hand eines Arglosen gelangen wissen will.« Einordnung: Z 2 erfasst auch, wer erst bei der Ausgabe von der Falschheit erfährt. Maßgeblich ist der Vorsatz zum Zeitpunkt der Ausgabe; so ist das Feld vorsatz zu lesen.
* § 233, OGH **RS0095676** (`ECLI:AT:OGH0002:1989:RS0095676`, 13Os53/89; 1989-07-06): »Wer Falschgeld nicht schon mit dem Vorsatz herstellt, es als echtes Geld in Verkehr zu bringen (§ 232 Abs 1 StGB), ist kein Fälscher und kann daher Täter des § 233 Abs 1 Z 2 StGB sein (so auch Kienapfel im WK § 233 RdZ 19).« Einordnung: Wer das Falschgeld nicht selbst mit dem Inverkehrbringensvorsatz hergestellt hat, kann Täter der Z 2 sein. Das Modell prüft die Handlung des Täters unabhängig von der Herstellung durch andere.
* § 236, OGH **RS0095674** (`ECLI:AT:OGH0002:1988:RS0095674`, 12Os8/88; 12Os96/20i; 2020-10-15): »Die privilegierende Strafnorm des § 236 Abs 1 StGB begünstigt nicht jeden, der ein für echt und unverfälscht gehaltenes Falsifikat gutgläubig und ohne sich dadurch strafbar zu machen in seinen Gewahrsam gebracht hat, sondern nur denjenigen, der es "empfangen" hat, worunter ein rechtsgeschäftlicher Erwerb zu verstehen ist. Das Gesetz billigt allein bei einer derartigen, durch gutgläubige Aufnahme eines Falsifikates in das Sachvermögen verursachten wirtschaftlichen Beeinträchtigung, die der Betroffene sodann durch (schlechtgläubige) Weitergabe des Tatobjektes von sich abwälzt, jene Motivation zu, die eine mindere Strafwürdigkeit der Weitergabe des Falsifikates zu rechtfertigen vermag.« Einordnung: „Empfangen“ in § 236 ist ein rechtsgeschäftlicher Erwerb. Das Modell kennt deshalb zwei Arten gutgläubigen Besitzerwerbs, nur der rechtsgeschäftliche privilegiert (Empfang.privilegiert).
* § 237, OGH **RS0119789** (`ECLI:AT:OGH0002:2005:RS0119789`, 15Os19/05s; 2005-03-17): »Wechsel werden als nicht im § 237 StGB genannte Wertpapiere von der Qualifikation nach § 224 StGB erfasst.« Einordnung: Wechsel stehen nicht in § 237; sie fallen unter § 224. Das Modell gibt für sie bei diesen Tatbeständen keinen Tatbestand aus (Gegenstand.sonstigesWertpapier), das ist keine Aussage über § 224.
* § 237, OGH **RS0103872** (`ECLI:AT:AUSL000:1983:RS0103872`, 1StR98/83; 1983-05-10): »Wird durch Wertzeichenfälschung zugleich der Tatbestand des Betruges verwirklicht, liegt Tateinheit, nicht Gesetzeseinheit vor. Das gleiche gilt in bezug auf Geldfälschungsdelikte und Betrug. Veröff: NJW 1983,2152 = MDR 1983,771« Einordnung: Gelesen und gestrichen: Entscheidung eines deutschen Gerichts (Tateinheit mit Betrug nach deutschem Recht), für österreichisches Recht ohne Bindung und ohne Bezug zum Wortlaut von § 237.
Zu § 234, § 235 und § 241 (außer RS0126901) wurde kein Rechtssatz gefunden.

## Spannungen

### Befördern und Besitzen von Falschgeld nach gutgläubigem Empfang
**Art:** Einschränkung

**Wortlaut:** § 233 Abs 1 Z 1 „… befördert, … besitzt …“ (`NOR40173712`): Das Gesetz nimmt den gutgläubigen Empfänger nicht aus.

**Rechtsprechung:** OGH RS0132567 (11Os46/19b, 2019): »In den Tatbestandsvarianten des Beförderns (dritter Fall) und des Besitzens (sechster Fall) ist § 233 Abs 1 Z 1 StGB um jene Fälle teleologisch zu reduzieren, in denen der Täter das nachgemachte oder verfälsche Geld zuvor gutgläubig (iSd § 236 StGB) als echt und unverfälscht empfangen hat.«

**Modell:** Das Modell folgt der Rechtsprechung: Befördern und Besitzen nach privilegierendem Empfang ergeben keinen Tatbestand des § 233 (`teleologisch_reduziert`); der Wortlaut allein ergäbe den Rahmen von Z 1 (`wortlaut_ohne_reduktion`). Einführen, Ausführen, Übernehmen und Verschaffen sind von der Rechtsprechung nicht ausgenommen.

**Wortlautfragen:**
* **„sofern diese Wertpapiere auf Inhaber lauten“ (§ 237):** Der Wortlaut lässt offen, ob die Inhaberklausel nur die Wertpapiere der Aufzählung (Pfandbriefe, Aktien, …) oder auch die Banknoten und Geldmünzen betrifft, die nicht gesetzliche Zahlungsmittel sind. Das Modell führt beide Lesarten (Lesart237) und beweist den Unterschied (`lesarten_unterscheiden_sich`). Rechtsprechung dazu wurde nicht gelesen.
* **Ein „Wertpapier“, das nicht in der Aufzählung steht (§ 237):** Der Wortlaut zählt auf; ob die Aufzählung abschließend ist, sagt er nicht. RS0119789 ordnet Wechsel nicht § 237 zu. Das Modell behandelt jeden Gegenstand außerhalb der Aufzählung als nicht erfasst (kein Tatbestand dieses Abschnitts), nicht als straflos.

## Befunde

* **Einverständnis trennt § 232 Abs 2 von § 233 Abs 1 Z 1 (`einverstaendnis_trennt_232_233`):** Wer Falschgeld mit Einverständnis übernimmt, hat den Rahmen von einem bis zu zehn Jahren, ohne Einverständnis (aber mit Vorsatz, es als echt auszugeben) den Rahmen bis zu fünf Jahren; § 233 Abs 1 Z 1 nimmt den Fall des § 232 Abs 2 ausdrücklich aus. Ist das Einverständnis offen, ist das Ergebnis offen.
* **Grenze 300 000 Euro (`grenze_300000`):** Genau 300 000 Euro Nennwert sind nicht „mehr als 300 000 Euro“; ein Cent mehr hebt den Rahmen von § 233 auf einen bis zu zehn Jahre, den von § 234 Abs 2 auf sechs Monate bis fünf Jahre. Bei mehreren Taten zählt die Summe (§ 29, `zusammenrechnung_hebt_ueber_grenze`).
* **Privilegierung durch gutgläubigen Empfang (`weitergabe_privilegiert`):** Gibt der Täter das Falschgeld als echt weiter und hat er es rechtsgeschäftlich gutgläubig empfangen, gilt § 236 (bis zu einem Jahr oder 720 Tagessätze), sonst § 233 Abs 1 Z 2 (bis zu fünf Jahre). Ein gutgläubiger Erwerb ohne Rechtsgeschäft (etwa Fund) privilegiert nicht (RS0095674, `fund_privilegiert_nicht`).
* **Verbrechen und Vergehen (§ 17, `verbrechen_vergehen`):** § 232, § 233 (Abs 1 und 2) und § 234 Abs 1 sind Verbrechen, § 234 Abs 2 ohne Qualifikation, § 235 und § 236 sind Vergehen; die Qualifikation des § 234 Abs 2 macht auch diese Tat zum Verbrechen.
* **Ausland und Inland gleich (`auslaendisch_unerheblich`):** § 241 stellt das Ausland gleich; das Ergebnis hängt vom Merkmal nicht ab. Ebenso gilt Abs 2 des § 236 wie Abs 1 (`fuer_anderen_unerheblich`).
* **Offen ist nie strafbar (`offen_nicht_strafbar`):** Ein offener Vorsatz oder eine offene Eignung ergibt `offen`, außer ein anderer Umstand schließt den Tatbestand schon aus.

**Annahmen:**
* Strafrahmen in ganzen Monaten (ein Jahr = 12 Monate), Geld in Cent. Bei „bis zu“ ohne Untergrenze ist die Untergrenze 0 (§ 18 Abs 2: mindestens ein Tag, hier nicht modelliert).
* Der Vorsatz (§ 5, § 7 Abs 1) wird als Wertung geführt; bei § 232 und § 233 Z 1, § 234 Abs 2 Z 1 ist der Vorsatz gemeint, das Falsifikat als echt (vollwertig) in Verkehr zu bringen oder ausgeben zu lassen, bei § 233 Z 2 der allgemeine Vorsatz zum Zeitpunkt der Ausgabe (RS0095675).
* „Ohne sich dadurch strafbar zu machen“ (§ 236 Abs 1): Der gutgläubige Empfang selbst ist mangels Vorsatz nicht strafbar; das Modell prüft das nicht eigens.
* Der Täter bei § 235 ist vom Verringerer verschieden („von einem anderen … gewonnene Metall“); hat der Täter selbst verringert, gilt § 234 Abs 1, nicht § 235 (Parameter vonAnderem).
* Die Wertgrenze 300 000 Euro nimmt `Delikte.wertgrenzeGrossCent` (streng, „mehr als“ bzw. „übersteigt“).

## Nicht modelliert

* Strafaufhebung durch Tätige Reue (§ 240) und Vorbereitungsdelikt (§ 239): siehe `StGB.Wertzeichenfaelschung`. § 238 (Wertzeichen) dort ebenso.
* Versuch, Beteiligung, Konkurrenzen (Tatmehrheit, Scheinkonkurrenz mit Betrug), Gerichtsbarkeit bei Auslandstaten (RS0104098), Verjährung, Strafbemessung.
* Die Tatsachenfragen hinter den Wertungen (wann ein Falsifikat verwechslungstauglich ist, wann Einverständnis vorliegt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232 bis 237, 241 StGB (Geldfälschung und Verwandtes), OGH RS0132567 u. a. | `p232_beispiele`, `z1_z2_gleicher_rahmen`, `ohne_vorsatz_kein_tatbestand`

namespace AustrianLawLean.StGB.Geldfaelschung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Gegenstand der Tat. Echtes Geld und Falschgeld unterscheidet das Modell nicht; geprüft wird die Handlung am Falsifikat. -/
inductive Gegenstand where
  /-- Banknote (gesetzliches Zahlungsmittel; nach § 241 auch des Auslands). -/
  | banknote
  /-- Geldmünze (gesetzliches Zahlungsmittel; nach § 241 auch des Auslands). -/
  | geldmuenze
  /-- Banknote oder Geldmünze, die nicht gesetzliches Zahlungsmittel ist (§ 237); `aufInhaber` sagt, ob sie auf Inhaber lautet. -/
  | nichtGesetzlichesGeld (aufInhaber : Bool)
  /-- Pfandbrief, Teilschuldverschreibung, Aktie oder sonstiger Anteilschein, Zins-, Genuß-, Gewinnanteil- oder Erneuerungsschein
      (§ 237); `aufInhaber` sagt, ob das Wertpapier auf Inhaber lautet. -/
  | katalogWertpapier (aufInhaber : Bool)
  /-- Ein Wertpapier außerhalb der Aufzählung des § 237 (etwa ein Wechsel, RS0119789). -/
  | sonstigesWertpapier
  deriving DecidableEq, Repr

/-- Lesart der Inhaberklausel in § 237: „sofern diese Wertpapiere auf Inhaber lauten“. -/
inductive Lesart237 where
  /-- Die Klausel gilt für alle Gegenstände des § 237, auch für Banknoten und Münzen, die nicht gesetzliche Zahlungsmittel sind. -/
  | inhaberBeiAllen
  /-- Die Klausel gilt nur für die Wertpapiere der Aufzählung; Banknoten und Münzen, die nicht gesetzliche Zahlungsmittel sind,
      sind ohne Inhaberklausel erfasst. -/
  | inhaberNurBeiWertpapieren
  deriving DecidableEq, Repr

/-- Die Tathandlung. Die Konstruktoren nennen die Stelle, die sie umsetzen. -/
inductive Handlung where
  /-- Geld nachmachen (§ 232 Abs 1). -/
  | nachmachen
  /-- Geld verfälschen (§ 232 Abs 1). -/
  | verfaelschen
  /-- Geld herstellen unter Nutzung der zur rechtmäßigen Herstellung bestimmten Einrichtungen oder Materialien, aber unter Missachtung der Rechte oder ohne Zustimmung der
      zuständigen Stellen (§ 232 Abs 3: gilt als Nachmachen). -/
  | nachmachenMitEinrichtungen
  /-- Falschgeld von einem anderen übernehmen. Der Parameter ist die Wertung, ob das im Einverständnis mit einem an der Fälschung Beteiligten (§ 12) oder einem
      Mittelsmann geschieht: `ja` ist § 232 Abs 2, `nein` ist § 233 Abs 1 Z 1 („außer dem im § 232 Abs. 2 genannten Fall“). -/
  | uebernehmen (einverstaendnis : Wertung)
  /-- Falschgeld einführen (§ 233 Abs 1 Z 1). -/
  | einfuehren
  /-- Falschgeld ausführen (§ 233 Abs 1 Z 1). -/
  | ausfuehren
  /-- Falschgeld befördern (§ 233 Abs 1 Z 1). -/
  | befoerdern
  /-- Falschgeld sich sonst verschaffen (§ 233 Abs 1 Z 1). -/
  | verschaffen
  /-- Falschgeld besitzen (§ 233 Abs 1 Z 1). -/
  | besitzen
  /-- Falschgeld als echt ausgeben oder weitergeben (§ 233 Abs 1 Z 2, bei gutgläubigem Empfang § 236). -/
  | ausgeben
  /-- Eine Geldmünze verringern (§ 234 Abs 1). -/
  | muenzeVerringern
  /-- Eine verringerte Geldmünze von einem anderen übernehmen (§ 234 Abs 2 Z 1). -/
  | verringerteMuenzeUebernehmen
  /-- Eine verringerte Geldmünze sich auf andere Weise verschaffen (§ 234 Abs 2 Z 1). -/
  | verringerteMuenzeVerschaffen
  /-- Eine verringerte Geldmünze als vollwertig ausgeben oder weitergeben (§ 234 Abs 2 Z 2, bei gutgläubigem Empfang § 236). -/
  | verringerteMuenzeAusgeben
  /-- Das durch Verringerung von Geldmünzen gewonnene Metall kaufen, zum Pfand nehmen, sonst an sich bringen, verheimlichen oder verhandeln (§ 235);
      der Parameter sagt, ob das Metall von einem anderen gewonnen wurde. -/
  | muenzabfall (vonAnderem : Bool)
  deriving DecidableEq, Repr

/-- Wie der Täter (oder der, für den er handelt) das Falsifikat empfangen hat (§ 236). -/
inductive Empfang where
  /-- Nicht gutgläubig, oder gar nicht empfangen (der Täter hat es selbst hergestellt oder wusste von der Falschheit). -/
  | nichtGutglaeubig
  /-- Gutgläubig als echt empfangen durch einen rechtsgeschäftlichen Erwerb (RS0095674). -/
  | gutglaeubigRechtsgeschaeftlich
  /-- Gutgläubig als echt in die Hand bekommen, aber ohne rechtsgeschäftlichen Erwerb (etwa gefunden). -/
  | gutglaeubigOhneRechtsgeschaeft
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Der Gegenstand. -/
  gegenstand : Gegenstand
  /-- Die Handlung. -/
  handlung : Handlung
  /-- Das Falsifikat ist zur Täuschung im gewöhnlichen Geldverkehr geeignet, erweckt den Anschein echten Geldes (Rechtsfrage, RS0095642, RS0133999; Wertung).
      Bei den Tatbeständen der Münzverringerung und des Münzabfalls (§§ 234, 235) ist das Feld ohne Wirkung. -/
  eignung : Wertung := .offen
  /-- Der Vorsatz (Wertung): bei § 232 und § 233 Z 1 sowie § 234 der Vorsatz, das Falsifikat als echt (vollwertig) in Verkehr zu bringen oder ausgeben zu lassen;
      bei der Ausgabe der Vorsatz zum Zeitpunkt der Ausgabe (RS0095675). -/
  vorsatz : Wertung := .offen
  /-- Wie das Falsifikat empfangen wurde (§ 236). -/
  empfang : Empfang
  /-- Die Nennwerte der Taten in Cent, die nach § 29 zusammenzurechnen sind (RS0130352). -/
  nennwerteCent : List Nat
  /-- Der Täter handelt für einen anderen, der gutgläubig empfangen hat (§ 236 Abs 2). Ohne Wirkung (`fuer_anderen_unerheblich`). -/
  handeltFuerAnderen : Bool
  /-- Das Geld oder Wertpapier ist ausländisch (§ 241). Ohne Wirkung (`auslaendisch_unerheblich`). -/
  auslaendisch : Bool
  deriving Repr

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nur, dass diese Normen nicht erfüllt sind, nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt (nicht: straflos; andere Tatbestände sind nicht geprüft). -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
  | strafbar (vonMonate bisMonate : Nat) (tagessaetze : Option Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b _ => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Der Empfang privilegiert nach § 236 nur, wenn er gutgläubig und rechtsgeschäftlich war (RS0095674). -/
def Empfang.privilegiert : Empfang → Bool
  | .gutglaeubigRechtsgeschaeftlich => true
  | _ => false

/-- @key p237/t1
    Erfasst § 237 den Gegenstand? Pfandbriefe und die übrigen Wertpapiere der Aufzählung nur, wenn sie auf Inhaber lauten; bei Banknoten und Münzen, die nicht
    gesetzliche Zahlungsmittel sind, hängt es von der Lesart der Inhaberklausel ab. Banknoten und Münzen, die gesetzliche Zahlungsmittel sind, erfasst
    schon §§ 232 ff (nicht dieser Weg). -/
def erfasstVon237 (l : Lesart237) : Gegenstand → Bool
  | .nichtGesetzlichesGeld aufInhaber =>
      match l with
      | .inhaberBeiAllen => aufInhaber
      | .inhaberNurBeiWertpapieren => true
  | .katalogWertpapier aufInhaber => aufInhaber
  | _ => false

/-- @key p241/t1
    Die Bestimmungen gelten auch für Geld des Auslands: Banknoten und Geldmünzen sind Gegenstand der Tatbestände (auch ausländische, `auslaendisch_unerheblich`);
    dazu die Gegenstände des § 237. -/
def geldOderErfasst (l : Lesart237) (g : Gegenstand) : Bool :=
  match g with
  | .banknote => true
  | .geldmuenze => true
  | g => erfasstVon237 l g

/-- Die Tathandlungen der §§ 234 und 235 betreffen nur Geldmünzen. -/
def Handlung.nurMuenze : Handlung → Bool
  | .muenzeVerringern => true
  | .verringerteMuenzeUebernehmen => true
  | .verringerteMuenzeVerschaffen => true
  | .verringerteMuenzeAusgeben => true
  | .muenzabfall _ => true
  | _ => false

/-- Passt der Gegenstand zur Handlung? Die Handlungen der §§ 234 und 235 nur bei Geldmünzen, die übrigen bei Geld und bei den Gegenständen des § 237. Dass der
    Wortlaut des § 237 nur §§ 232, 233, 236 nennt, entspricht dem: Münzverringerung und Münzabfall gibt es bei Wertpapieren nicht. -/
def gegenstandPasst (l : Lesart237) (h : Handlung) (g : Gegenstand) : Bool :=
  if h.nurMuenze then decide (g = .geldmuenze) else geldOderErfasst l g

/-- Teleologische Reduktion von § 233 Abs 1 Z 1 (RS0132567): Befördern und Besitzen nach gutgläubigem (privilegierendem) Empfang sind nicht erfasst. -/
def teleologischReduziert (h : Handlung) (e : Empfang) : Bool :=
  match h with
  | .befoerdern => e.privilegiert
  | .besitzen => e.privilegiert
  | _ => false

/-- Ist der Nennwert (Summe der Nennwerte der Taten nach § 29) höher als 300 000 Euro? Streng („mehr als“, „übersteigt“). -/
def hochwertig (nennwerteCent : List Nat) : Bool := decide (Delikte.wertgrenzeGrossCent < nennwerteCent.sum)

/-- Strafrahmen von § 233 Abs 1 (bis zu fünf Jahre) und Abs 2 (einem bis zu zehn Jahre bei mehr als 300 000 Euro Nennwert). -/
def rahmen233 (nennwerteCent : List Nat) : Ergebnis :=
  if hochwertig nennwerteCent then .strafbar 12 120 none else .strafbar 0 60 none

/-- Strafrahmen von § 234 Abs 2 (bis zu drei Jahre) und Satz 2 (sechs Monate bis fünf Jahre bei mehr als 300 000 Euro Nennwert). -/
def rahmen234Abs2 (nennwerteCent : List Nat) : Ergebnis :=
  if hochwertig nennwerteCent then .strafbar 6 60 none else .strafbar 0 36 none

/-- Strafrahmen von § 236 (und § 235): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen236 : Ergebnis := .strafbar 0 12 (some 720)

/-- Der Strafrahmen nach der Handlung, wenn der Tatbestand erfüllt ist. -/
def rahmenDerHandlung (h : Handlung) (empfang : Empfang) (nennwerteCent : List Nat) : Ergebnis :=
  match h with
  | .nachmachen => .strafbar 12 120 none
  | .verfaelschen => .strafbar 12 120 none
  | .nachmachenMitEinrichtungen => .strafbar 12 120 none
  | .uebernehmen e =>
      match e with
      | .ja => .strafbar 12 120 none
      | .nein => rahmen233 nennwerteCent
      | .offen => .offen
  | .einfuehren => rahmen233 nennwerteCent
  | .ausfuehren => rahmen233 nennwerteCent
  | .befoerdern => rahmen233 nennwerteCent
  | .verschaffen => rahmen233 nennwerteCent
  | .besitzen => rahmen233 nennwerteCent
  | .ausgeben => if empfang.privilegiert then rahmen236 else rahmen233 nennwerteCent
  | .muenzeVerringern => .strafbar 6 60 none
  | .verringerteMuenzeUebernehmen => rahmen234Abs2 nennwerteCent
  | .verringerteMuenzeVerschaffen => rahmen234Abs2 nennwerteCent
  | .verringerteMuenzeAusgeben => if empfang.privilegiert then rahmen236 else rahmen234Abs2 nennwerteCent
  | .muenzabfall _ => rahmen236

/-- Die Prüfung der §§ 232 bis 237 und 241.

    @key p232/abs1, p232/abs2, p232/abs3
    @key p233/abs1/satz1, p233/abs1/z1, p233/abs1/z2, p233/abs1/s1, p233/abs2
    @key p234/abs1, p234/abs2/satz1, p234/abs2/z1, p234/abs2/z2, p234/abs2/s1/satz1, p234/abs2/s1/satz2
    @key p235/t1, p236/abs1, p236/abs2

    Zuerst die feststehenden Ausschlüsse (Gegenstand passt nicht, teleologische Reduktion, § 235 nur für Metall von einem anderen), dann die Wertungen: Vorsatz und
    (außer bei §§ 234, 235) Eignung verknüpft nach Kleene; `nein` schlägt `offen`. Dann der Strafrahmen nach der Handlung. -/
def beurteile (l : Lesart237) (s : Sachverhalt) : Ergebnis :=
  if !(gegenstandPasst l s.handlung s.gegenstand) then .keinTatbestand
  else if teleologischReduziert s.handlung s.empfang then .keinTatbestand
  else if s.handlung = .muenzabfall false then .keinTatbestand
  else
    let eig := if s.handlung.nurMuenze then ja else s.eignung
    match und eig s.vorsatz with
    | nein => .keinTatbestand
    | offen => .offen
    | ja => rahmenDerHandlung s.handlung s.empfang s.nennwerteCent

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): ein Falsifikat einer Banknote wird nachgemacht. -/
def vollerSachverhalt : Sachverhalt :=
  { gegenstand := .banknote, handlung := .nachmachen, eignung := .ja, vorsatz := .ja, empfang := .nichtGutglaeubig,
    nennwerteCent := [5000], handeltFuerAnderen := false, auslaendisch := false }

/-- Befund (§ 232): Nachmachen, Verfälschen und die Herstellung mit Einrichtungen (Abs 3) haben alle den Rahmen von einem bis zu zehn Jahren; ohne Vorsatz oder
    ohne Eignung kein Tatbestand; offene Wertung: offen. -/
theorem p232_beispiele (l : Lesart237) :
    beurteile l vollerSachverhalt = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with handlung := .verfaelschen } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with handlung := .nachmachenMitEinrichtungen } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with eignung := .nein } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with vorsatz := .offen } = .offen ∧
    beurteile l { vollerSachverhalt with eignung := .offen } = .offen ∧
    beurteile l { vollerSachverhalt with eignung := .offen, vorsatz := .nein } = .keinTatbestand := by
  cases l <;> decide

/-- Befund (§ 232 Abs 2 gegen § 233 Abs 1 Z 1): Das Übernehmen im Einverständnis hat den Rahmen von einem bis zu zehn Jahren, ohne Einverständnis den von § 233
    (bis zu fünf Jahre); ist das Einverständnis offen, ist das Ergebnis offen. -/
theorem einverstaendnis_trennt_232_233 (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .uebernehmen .ja } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with handlung := .uebernehmen .nein } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .uebernehmen .offen } = .offen := by
  cases l <;> decide

/-- Befund (§ 233 Abs 1): Einführen, Ausführen, Befördern, Verschaffen, Besitzen und Ausgeben haben alle den Rahmen bis zu fünf Jahren, solange der Empfang nicht
    privilegiert. -/
theorem p233_beispiele (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .einfuehren } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .ausfuehren } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .befoerdern } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .verschaffen } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .besitzen } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, vorsatz := .nein } = .keinTatbestand := by
  cases l <;> decide

/-- **Satz (RS0095673):** Z 1 und Z 2 haben bei nicht privilegiertem Empfang denselben Rahmen; ob der Täter wegen Z 1 oder wegen Z 2 verantwortlich ist, ändert den
    Strafrahmen nicht. -/
theorem z1_z2_gleicher_rahmen (l : Lesart237) (s : Sachverhalt) (h : s.empfang = .nichtGutglaeubig) :
    beurteile l { s with handlung := .besitzen } = beurteile l { s with handlung := .ausgeben } := by
  cases hg : s.gegenstand <;> cases hv : s.vorsatz <;> cases he : s.eignung <;> cases l <;>
    simp [beurteile, gegenstandPasst, Handlung.nurMuenze, geldOderErfasst, erfasstVon237, teleologischReduziert, Empfang.privilegiert,
      rahmenDerHandlung, h, und] <;> rfl

/-- Befund (Grenze 300 000 Euro): Genau 300 000 Euro (30 000 000 Cent) sind nicht „mehr als“ 300 000 Euro; ein Cent mehr hebt § 233 auf einen bis zu zehn Jahre und
    § 234 Abs 2 auf sechs Monate bis fünf Jahre. -/
theorem grenze_300000 (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .ausgeben, nennwerteCent := [30000000] } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, nennwerteCent := [30000001] } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben, nennwerteCent := [30000000] } = .strafbar 0 36 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben, nennwerteCent := [30000001] } = .strafbar 6 60 none := by
  cases l <;> decide

/-- **Satz (§ 29, RS0130352):** Drei Taten zu je 100 000 Euro bleiben einzeln unter der Grenze, zusammen sind es 300 000 Euro, noch nicht mehr; vier Taten oder eine
    Tat mit einem Cent mehr heben die Grenze. -/
theorem zusammenrechnung_hebt_ueber_grenze (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .ausgeben, nennwerteCent := [10000000, 10000000, 10000000] } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, nennwerteCent := [10000000, 10000000, 10000000, 1] } = .strafbar 12 120 none := by
  cases l <;> decide

/-- Befund (§ 234 Abs 1, 2): Verringern hat sechs Monate bis fünf Jahre; Übernehmen, Verschaffen und Ausgeben einer verringerten Münze bis zu drei Jahre; Banknoten
    können nicht verringert werden (kein Tatbestand dieser Norm). -/
theorem p234_beispiele (l : Lesart237) :
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzeVerringern } = .strafbar 6 60 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeUebernehmen } = .strafbar 0 36 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeVerschaffen } = .strafbar 0 36 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben } = .strafbar 0 36 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .banknote, handlung := .muenzeVerringern } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzeVerringern, vorsatz := .nein } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzeVerringern, vorsatz := .offen } = .offen := by
  cases l <;> decide

/-- **Satz:** Bei der Verringerung von Münzen (§ 234) und beim Münzabfall (§ 235) ist die Eignung des Falsifikats ohne Wirkung. -/
theorem eignung_bei_muenzen_unerheblich (l : Lesart237) (s : Sachverhalt) (e : Wertung) (h : s.handlung.nurMuenze = true) :
    beurteile l { s with eignung := e } = beurteile l s := by
  simp [beurteile, gegenstandPasst, h, teleologischReduziert]

/-- Befund (§ 235): Wer das Metall von einem anderen an sich bringt, hat den Rahmen bis zu einem Jahr oder 720 Tagessätze; hat der Täter selbst verringert, gilt § 235
    nicht (kein Tatbestand dieser Norm; § 234 Abs 1 bleibt). -/
theorem p235_beispiele (l : Lesart237) :
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzabfall true } = .strafbar 0 12 (some 720) ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzabfall false } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with gegenstand := .banknote, handlung := .muenzabfall true } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzabfall true, vorsatz := .nein } = .keinTatbestand := by
  cases l <;> decide

/-- Befund (§ 236): Gibt der Täter das Falsifikat als echt weiter und hat er es gutgläubig rechtsgeschäftlich empfangen, gilt § 236 (bis zu einem Jahr oder 720
    Tagessätze), sonst § 233 Abs 1 Z 2; bei einer verringerten Münze ebenso gegenüber § 234 Abs 2. -/
theorem weitergabe_privilegiert (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .ausgeben, empfang := .gutglaeubigRechtsgeschaeftlich } = .strafbar 0 12 (some 720) ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, empfang := .nichtGutglaeubig } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben, empfang := .gutglaeubigRechtsgeschaeftlich } =
      .strafbar 0 12 (some 720) := by
  cases l <;> decide

/-- **Satz (RS0095674):** Ein gutgläubiger Erwerb ohne Rechtsgeschäft (etwa ein Fund) privilegiert nicht: Die Weitergabe bleibt im Rahmen von § 233 Abs 1 Z 2. -/
theorem fund_privilegiert_nicht (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .ausgeben, empfang := .gutglaeubigOhneRechtsgeschaeft } = .strafbar 0 60 none := by
  cases l <;> decide

/-- **Satz (RS0132567):** Befördern und Besitzen nach privilegierendem Empfang ergeben keinen Tatbestand des § 233; die übrigen Handlungen der Z 1 bleiben
    erfasst, ebenso Befördern und Besitzen ohne privilegierenden Empfang. -/
theorem teleologisch_reduziert (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .besitzen, empfang := .gutglaeubigRechtsgeschaeftlich } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with handlung := .befoerdern, empfang := .gutglaeubigRechtsgeschaeftlich } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with handlung := .einfuehren, empfang := .gutglaeubigRechtsgeschaeftlich } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .verschaffen, empfang := .gutglaeubigRechtsgeschaeftlich } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .besitzen, empfang := .gutglaeubigOhneRechtsgeschaeft } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .besitzen, empfang := .nichtGutglaeubig } = .strafbar 0 60 none := by
  cases l <;> decide

/-- Befund (Lesart, Wortlaut ohne Reduktion): Nach dem Wortlaut allein wäre das Besitzen nach gutgläubigem Empfang wie das Besitzen ohne Empfang nach § 233 Abs 1 Z 1 mit dem Rahmen von
    bis zu fünf Jahren strafbar (`rahmenDerHandlung`); mit der teleologischen Reduktion (RS0132567) gibt das Modell keinen Tatbestand aus. Der Unterschied ist der Inhalt der Spannung. -/
theorem wortlaut_ohne_reduktion (l : Lesart237) :
    rahmenDerHandlung .besitzen .gutglaeubigRechtsgeschaeftlich [5000] = .strafbar 0 60 none ∧
    rahmenDerHandlung .besitzen .nichtGutglaeubig [5000] = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with handlung := .besitzen, empfang := .gutglaeubigRechtsgeschaeftlich } = .keinTatbestand ∧
    beurteile l { vollerSachverhalt with handlung := .besitzen, empfang := .nichtGutglaeubig } = .strafbar 0 60 none := by
  cases l <;> decide

/-- Befund (§ 237, Lesarten): Eine Banknote, die nicht gesetzliches Zahlungsmittel ist und nicht auf Inhaber lautet, ist nach der ersten Lesart nicht erfasst, nach der
    zweiten schon; auf Inhaber lautende Wertpapiere der Aufzählung sind in beiden erfasst, nicht auf Inhaber lautende in keiner; Wechsel in keiner. -/
theorem lesarten_unterscheiden_sich :
    beurteile .inhaberBeiAllen { vollerSachverhalt with gegenstand := .nichtGesetzlichesGeld false } = .keinTatbestand ∧
    beurteile .inhaberNurBeiWertpapieren { vollerSachverhalt with gegenstand := .nichtGesetzlichesGeld false } = .strafbar 12 120 none ∧
    beurteile .inhaberBeiAllen { vollerSachverhalt with gegenstand := .nichtGesetzlichesGeld true } = .strafbar 12 120 none ∧
    (∀ l, beurteile l { vollerSachverhalt with gegenstand := .katalogWertpapier true } = .strafbar 12 120 none) ∧
    (∀ l, beurteile l { vollerSachverhalt with gegenstand := .katalogWertpapier false } = .keinTatbestand) ∧
    (∀ l, beurteile l { vollerSachverhalt with gegenstand := .sonstigesWertpapier } = .keinTatbestand) := by
  refine ⟨by decide, by decide, by decide, ?_, ?_, ?_⟩ <;> intro l <;> cases l <;> decide

/-- **Satz (§ 237):** Die Tatbestände der §§ 233 und 236 gelten auch für Inhaberwertpapiere; das Wertpapier einer Aufzählung, das auf Inhaber lautet, wird wie
    Geld behandelt. -/
theorem wertpapier_wie_geld (l : Lesart237) :
    beurteile l { vollerSachverhalt with gegenstand := .katalogWertpapier true, handlung := .ausgeben } = .strafbar 0 60 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .katalogWertpapier true, handlung := .ausgeben, empfang := .gutglaeubigRechtsgeschaeftlich } =
      .strafbar 0 12 (some 720) ∧
    beurteile l { vollerSachverhalt with gegenstand := .katalogWertpapier true, handlung := .muenzeVerringern } = .keinTatbestand := by
  cases l <;> decide

/-- **Satz (§ 241):** Ob das Geld oder Wertpapier ausländisch ist, ändert das Ergebnis nicht: Die Bestimmungen gelten auch für das Ausland. -/
theorem auslaendisch_unerheblich (l : Lesart237) (s : Sachverhalt) (b : Bool) :
    beurteile l { s with auslaendisch := b } = beurteile l s := rfl

/-- Befund (§ 241): Ausländisches Geld ist wie inländisches erfasst; die Eigenschaft rettet aber keinen Gegenstand, der sonst nicht erfasst ist. -/
theorem auslaendisches_geld_erfasst (l : Lesart237) :
    beurteile l { vollerSachverhalt with auslaendisch := true } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, auslaendisch := true } = .strafbar 12 120 none ∧
    beurteile l { vollerSachverhalt with gegenstand := .sonstigesWertpapier, auslaendisch := true } = .keinTatbestand := by
  cases l <;> decide

/-- Befund (§ 236 Abs 2): Handelt der Täter für einen anderen, der gutgläubig empfangen hat, gilt der privilegierte Rahmen (bis zu einem Jahr oder 720 Tagessätze); ohne Gutgläubigkeit des anderen nicht. -/
theorem fuer_anderen_beispiele (l : Lesart237) :
    beurteile l { vollerSachverhalt with handlung := .ausgeben, handeltFuerAnderen := true, empfang := .gutglaeubigRechtsgeschaeftlich } = .strafbar 0 12 (some 720) ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, handeltFuerAnderen := true, empfang := .nichtGutglaeubig } = .strafbar 0 60 none := by
  cases l <;> decide

/-- **Satz (§ 236 Abs 2):** Handelt der Täter für einen anderen, der gutgläubig empfangen hat, gilt dasselbe wie bei eigenem gutgläubigem Empfang; das Feld ist ohne
    Wirkung, der Empfang des anderen steht im Feld empfang. -/
theorem fuer_anderen_unerheblich (l : Lesart237) (s : Sachverhalt) (b : Bool) :
    beurteile l { s with handeltFuerAnderen := b } = beurteile l s := rfl

/-- **Satz (§ 7 Abs 1):** Ohne Vorsatz ist keine dieser Normen erfüllt, was auch sonst feststeht oder offen ist. -/
theorem ohne_vorsatz_kein_tatbestand (l : Lesart237) (s : Sachverhalt) (h : s.vorsatz = .nein) :
    beurteile l s = .keinTatbestand := by
  unfold beurteile
  cases hn : s.handlung.nurMuenze <;> cases s.eignung <;> simp [h, und]

/-- **Satz:** Ist der Vorsatz offen und alles andere so, dass der Tatbestand nicht ausgeschlossen ist, ist das Ergebnis offen, nie strafbar. -/
theorem offen_nicht_strafbar (l : Lesart237) :
    beurteile l { vollerSachverhalt with vorsatz := .offen } = .offen ∧
    beurteile l { vollerSachverhalt with handlung := .ausgeben, vorsatz := .offen } = .offen ∧
    beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzabfall true, vorsatz := .offen } = .offen := by
  cases l <;> decide

/-- Befund (§ 17): Verbrechen sind § 232, § 233 (Abs 1: bis zu fünf Jahre, Abs 2: einem bis zu zehn Jahre) und § 234 Abs 1 (bis zu fünf Jahre); Vergehen § 234 Abs 2
    ohne Qualifikation (bis zu drei Jahre), § 235 und § 236; mit der Qualifikation (mehr als 300 000 Euro) ist auch § 234 Abs 2 ein Verbrechen. -/
theorem verbrechen_vergehen (l : Lesart237) :
    (beurteile l vollerSachverhalt).deliktsart = some .verbrechen ∧
    (beurteile l { vollerSachverhalt with handlung := .ausgeben }).deliktsart = some .verbrechen ∧
    (beurteile l { vollerSachverhalt with handlung := .ausgeben, nennwerteCent := [30000001] }).deliktsart = some .verbrechen ∧
    (beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzeVerringern }).deliktsart = some .verbrechen ∧
    (beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben }).deliktsart = some .vergehen ∧
    (beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .verringerteMuenzeAusgeben, nennwerteCent := [30000001] }).deliktsart =
      some .verbrechen ∧
    (beurteile l { vollerSachverhalt with gegenstand := .geldmuenze, handlung := .muenzabfall true }).deliktsart = some .vergehen ∧
    (beurteile l { vollerSachverhalt with handlung := .ausgeben, empfang := .gutglaeubigRechtsgeschaeftlich }).deliktsart = some .vergehen ∧
    (beurteile l { vollerSachverhalt with vorsatz := .nein }).deliktsart = none := by
  cases l <;> decide

/-- Befund (§ 241, §§ 234, 235): Geldmünzen sind Gegenstand der Fälschungstatbestände; die Handlungen der §§ 234 und 235 passen nur zu Geldmünzen, nicht zu Banknoten. -/
theorem muenzhandlungen_nur_muenze (l : Lesart237) :
    gegenstandPasst l .nachmachen .geldmuenze = true ∧
    gegenstandPasst l .verringerteMuenzeUebernehmen .geldmuenze = true ∧
    gegenstandPasst l .verringerteMuenzeUebernehmen .banknote = false ∧
    gegenstandPasst l .verringerteMuenzeVerschaffen .banknote = false ∧
    gegenstandPasst l .verringerteMuenzeAusgeben .banknote = false ∧
    gegenstandPasst l .muenzeVerringern .banknote = false := by
  cases l <;> decide

end AustrianLawLean.StGB.Geldfaelschung
