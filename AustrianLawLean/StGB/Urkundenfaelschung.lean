import AustrianLawLean.Grundlagen.Wertung

/-!
# Urkundenfälschung, besonders geschützte Urkunden, Beglaubigungszeichen, Datenfälschung und tätige Reue (§§ 223 bis 226 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 223 (`NOR40173705`), § 224 (`NOR12029773`), § 224a (`NOR40173707`), § 225 (`NOR12029774`), § 225a (`NOR40173708`), § 226 (`NOR40033825`).

Zitate:
* **§ 223 StGB:** „Wer eine falsche Urkunde mit dem Vorsatz herstellt oder eine echte Urkunde mit dem Vorsatz verfälscht, daß sie im Rechtsverkehr zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht werde, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Ebenso ist zu bestrafen, wer eine falsche oder verfälschte Urkunde im Rechtsverkehr zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht.“
* **§ 224 StGB:** „Wer eine der im § 223 mit Strafe bedrohten Handlungen in Beziehung auf eine inländische öffentliche Urkunde, eine ausländische öffentliche Urkunde, wenn sie durch Gesetz oder zwischenstaatlichen Vertrag inländischen öffentlichen Urkunden gleichgestellt ist, eine letztwillige Verfügung oder ein nicht im § 237 genanntes Wertpapier begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 224a StGB:** „Wer eine falsche oder verfälschte besonders geschützte Urkunde (§ 224) mit dem Vorsatz, dass sie im Rechtsverkehr zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht werde, von einem anderen übernimmt, sich oder einem anderen verschafft, befördert, einem anderen überlässt oder sonst besitzt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 225 StGB:** „Wer an einer Sache ein öffentliches Beglaubigungszeichen nachmacht oder verfälscht, einem öffentlichen Beglaubigungszeichen eine andere Sache unterschiebt oder eine mit einem solchen Zeichen versehene Sache wesentlich verändert, ist, wenn er mit dem Vorsatz handelt, daß die Sache im Rechtsverkehr gebraucht werde, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Ebenso ist zu bestrafen, wer eine mit einem nachgemachten oder verfälschten öffentlichen Beglaubigungszeichen versehene, eine einem öffentlichen Beglaubigungszeichen unterschobene oder eine nach der Anbringung eines solchen Zeichens wesentlich veränderte Sache im Rechtsverkehr gebraucht. […] Als öffentliches Beglaubigungszeichen gilt jedes Zeichen, das ein Beamter innerhalb seiner Amtsbefugnisse oder eine mit öffentlichem Glauben versehene Person innerhalb des ihr zugewiesenen Geschäftskreises an einer Sache in der vorgeschriebenen Form angebracht hat, um eine auf die Sache bezügliche Tatsache zu bestätigen.“
* **§ 225a StGB:** „Wer durch Eingabe, Veränderung, Löschung oder Unterdrückung von Daten falsche Daten mit dem Vorsatz herstellt oder echte Daten mit dem Vorsatz verfälscht, dass sie im Rechtsverkehr zum Beweis eines Rechtes, eines Rechtsverhältnisses oder einer Tatsache gebraucht werden, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 226 StGB:** „Nach den §§ 223 bis 225a ist nicht zu bestrafen, wer freiwillig, bevor die falsche oder verfälschte Urkunde, die mit dem nachgemachten oder verfälschten öffentlichen Beglaubigungszeichen versehene oder die einem öffentlichen Beglaubigungszeichen unterschobene oder die nach Anbringung eines solchen Zeichens wesentlich veränderte Sache oder die falschen oder verfälschten Daten im Rechtsverkehr gebraucht worden sind, durch Vernichtung der Urkunde, des Beglaubigungszeichens oder der Daten oder auf andere Art die Gefahr beseitigt, dass die Urkunde, die Sache oder die Daten in der in den §§ 223 bis 225a bezeichneten Weise gebraucht werden. […] Besteht die Gefahr eines solchen Gebrauches nicht oder ist sie ohne Zutun des Täters beseitigt worden, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, sie zu beseitigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul beschreibt die Tatbestände (Herstellen, Verfälschen und Gebrauchen, § 223; die Qualifikation für besonders geschützte Urkunden, § 224; deren Übernahme und Besitz, § 224a; öffentliche Beglaubigungszeichen, § 225;
falsche oder verfälschte Daten, § 225a), die Strafdrohungen als `Rahmen` (lokal und schmal, kein allgemeiner Baustein) und die tätige Reue (§ 226) als eigenen Ausgang `nichtZuBestrafen`. „Tatbestand nicht erfüllt“ ist ein eigener
Ausgang und nie „straflos“; fehlende Angaben führen zu `offen`. Die Begriffe der Urkunde, der öffentlichen Urkunde, des Rechtsverkehrs und der Freiwilligkeit sind Wertungen (Eingaben); § 74 Abs 1 Z 7 StGB wird nicht nachgebildet.
Es gibt keinen Rat zu Straftaten; das Modul bildet nur die Rechtslage ab.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 223 (158 Treffer, 10 gespeichert und gelesen), § 224 (69, 10), § 224a (2, 2), § 225 (20, 10), § 225a (5, 5), § 226 (7, 7). Nicht abgefragt: weitere Treffer, VwGH und VfGH. Eingeordnet:
* § 223, OGH **RS0112566** (`ECLI:AT:OGH0002:1999:RS0112566`, 13Os139/99; 11Os141/07f; 15Os14/08k; 11Os100/08b; 13Os117/10w; 13Os91/23s; 15Os123/24p; 14Os117/25z; 2025-12-09): »Ausländische öffentliche Urkunden genießen den erhöhten strafrechtlichen Schutz des § 224 StGB dann, wenn sie kraft Gesetzes oder kraft zwischenstaatlichen Vertrages den inländischen öffentlichen Urkunden gleichgestellt sind. Inländischen öffentlichen Urkunden ausdrücklich gesetzlich gleichgestellt waren während des hier aktuellen Tatzeitraumes (vom 18. April 1992 bis Mitte 1994) zufolge § 39 PassG 1969 (in Verbindung mit § 22 dieses Gesetzes) in der damals geltenden Fassung sowie gemäß § 1 Abs 3 FrG 1992, BGBl 1992/838 (als fremdenbezogene Vorschrift in Geltung seit 1. Jänner 1993) nur ausländische Reisedokumente. Da es sich bei dem irakischen Personalausweis aber um kein solches Reisedokument handelt und es auch an einem (zudem zur Gleichstellung - nicht den Begriffen des Reisepasses oder des Passersatzes unterfallender - "sonstiger" Reisedokumente im Sinn der vorzitierten Gesetzesstellen erforderlichen) zwischenstaatlichen Übereinkommen zwischen der Republik Irak und der Republik Österreich fehlt, erweist sich die Unterstellung der Tat unter die Qualifikation des § 224 StGB als rechtsirrig.« Auslegung von § 224: ausländische öffentliche Urkunden nur, wenn sie ausdrücklich durch Gesetz oder zwischenstaatlichen Vertrag gleichgestellt sind (Wertung `besondersGeschuetzt`).
* § 223, OGH **RS0095731** (`ECLI:AT:OGH0002:1980:RS0095731`, 11Os134/80; 13Os30/92; 13Os158/93; 11Os165/95 (11Os169/95); 15Os23/06f; 13Os131/07z; 11Os141/07f; 15Os14/08k; 11Os100/08b; 11Os156/12v; 11Os121/25s; 2025-11-11): »Im Gegensatz zu Reisepässen - gemäß § 39 PaßG idF des AnpassungsG BGBl 1974/510 - sind ausdrückliche Gleichstellungen ausländischer Führerscheine im Sinn des § 224 StGB mit inländischen Führerscheinen, welche inländische öffentliche Urkunden darstellen, durch Gesetz oder zwischenstaatliche Verträge nicht erfolgt. Die Tatsache, dass derartige Urkunden (zumindest in Ansehung bestimmter Ursprungsländer) im Inland in der Praxis "anerkannt" werden, kann nicht als ausdrückliche Gleichstellung gewertet werden.« Ebenso: ausländische Führerscheine sind nicht ausdrücklich gleichgestellt; bloße Anerkennung in der Praxis genügt nicht (Wertung `besondersGeschuetzt`).
* § 224, OGH **RS0095967** (`ECLI:AT:OGH0002:1982:RS0095967`, 12Os145/81; 13Os56/83; 13Os170/83; 13Os15/84; 9Os131/85; 13Os162/87; 13Os153/87; 12Os160/86; 15Os105/87; 13Os24/88; 14Os119/90; 13Os130/90; 12Os123/94; 14Os183/94; 11Os43/95; 13Os31/03 (13Os32/03); 17Os8/13z; 17Os2/14v; 11Os103/17g; 14Os40/19t; 14Os23/20v; 14Os48/20w; 11Os51/23v; 12Os15/24h; 14Os64/25f; 2025-11-11): »1.) Nicht jede von einem Beamten amtlich ausgestellte Urkunde ist eine "öffentliche" im Sinne §§ 224, 228, 311 StGB, sondern nur eine solche, der ihrer Art, ihrem Inhalt und ihrer (spezifischen) rechtlichen Zweckbestimmung nach eben deswegen, weil sie von einem Beamten kraft Amts ausgestellt wurde, erhöhte Bestandsgarantie (Beweisgarantie) zukommt. 2.) Für die Beurteilung einer Urkunde als "öffentliche" kommt es (abgesehen von einer ausdrücklichen Erklärung des Gesetzgebers) nicht allein auf formelle, in der rechtlichen Beschaffenheit des Ausstellers gelegene Kriterien an, sondern darüber hinaus auf die inhaltlich-materielle Bedeutung dessen, was beurkundet wird; erst darin liegt der Grund für den besonderen strafrechtlichen Schutz.« Auslegung der „öffentlichen“ Urkunde: nicht jede amtlich ausgestellte; erhöhte Beweisgarantie nach Art, Inhalt und Zweck (Wertung `besondersGeschuetzt`).
* § 224, OGH **RS0130808** (`ECLI:AT:OGH0002:2016:RS0130808`, 17Os6/16k; 11Os103/17g; 14Os40/19t; 14Os23/20v; 14Os48/20w; 14Os64/25f; 2025-11-11): »Öffentliche Urkunden (mit qualifizierter Beweiskraft) sind nur solche, die ein Beamter innerhalb der Grenzen seiner hoheitlichen Amtsbefugnisse oder eine mit öffentlichem Glauben versehene Person innerhalb des ihr zugewiesenen Geschäftskreises in der vorgeschriebenen Form errichtet hat.« Öffentliche Urkunde: Beamter innerhalb hoheitlicher Amtsbefugnisse oder Person mit öffentlichem Glauben, in der vorgeschriebenen Form (Wertung `besondersGeschuetzt`; vgl § 225 Abs 3).
* § 224, OGH **RS0134905** (`ECLI:AT:OGH0002:2024:RS0134905`, 12Os61/24y; 2024-09-05): »Beziehen sich die Manipulationen nicht auf einen Reisepass, sondern auf darin angebrachte Reisestampiglien, die einer selbständigen strafrechtlichen Betrachtung unterliegen, macht allein der Umstand, dass derartige Vermerke Dritter auf einem Urkundenträger angebracht werden, der (wie hier) § 224 StGB unterfällt, diese selbst noch nicht zu öffentlichen Urkunden.« Reisestampiglien Dritter in einem Reisepass sind selbst noch keine öffentlichen Urkunden (Wertung `besondersGeschuetzt`).
* § 223, OGH **RS0121508** (`ECLI:AT:OGH0002:2006:RS0121508`, 11Os88/06k; 15Os93/06z; 15Os6/07g; 13Os125/08v; 15Os35/24x; 2024-05-15): »Die E-Card hat Urkundencharakter im strafrechtlichen Sinn.« Die E-Card hat Urkundencharakter (Wertung `urkunde`).
* § 224, OGH **RS0130519** (`ECLI:AT:OGH0002:2015:RS0130519`, 12Os78/15k; 12Os66/20b; 14Os102/20m; 2020-11-03): »Auf dem Bildschirm erstellte und elektronisch unterfertigte Verträge sind mangels der für die Erfüllung des Urkundenbegriffs nach § 74 Abs 1 Z 7 StGB notwendigen schriftlichen Verkörperung der Gedankenerklärung keine Urkunden und solcherart kein Täuschungsmittel des Urkundenbetrugs nach § 147 Abs 1 Z 1 erster Fall StGB.« Elektronisch erstellte und unterfertigte Verträge sind mangels schriftlicher Verkörperung keine Urkunden (Wertung `urkunde`; zum Urkundenbegriff siehe Nicht modelliert).
{{RL RL0000218 | Ebenso für ein elektronisch zugestelltes PDF-Dokument (Wertung `urkunde`).}}
* § 223, OGH **RS0095597** (`ECLI:AT:OGH0002:1977:RS0095597`, 12Os84/77; 13Os207/77; 10Os209/77; 9Os64/78; 12Os83/78; 9Os155/78; 11Os14/79; 13Os133/79; 11Os11/80; 10Os180/81; 12Os145/81; 11Os127/83; 14Os122/87; 13Os38/88; 12Os113/89 (12Os114/89); 15Os151/89; 13Os57/90 (13Os58/90); 14Os2/06k; 13Os107/08x (13Os108/08v, 13Os109/08s, 13Os130/08d); 17Os49/14f; 14Os117/15k; 15Ns89/17g; 15Os1/21t; 13Os89/22w; 2022-11-23): »Gebraucht der Täter in der Folge die von ihm gefälschte Urkunde selbst im Rechtsverkehr, so haftet er nur nach § 223 Abs 2 StGB; die Fälschung stellt insoweit eine straflose, weil nachbestrafte Vortat dar.« Gebraucht der Täter die selbst gefälschte Urkunde, haftet er nur nach § 223 Abs 2; die Fälschung ist nachbestrafte Vortat (Konkurrenz nicht modelliert, das Modell führt beide Handlungen als Tatbestand mit demselben Rahmen).
* § 223, OGH **RS0095792** (`ECLI:AT:OGH0002:1983:RS0095792`, 13Os182/83; 14Os63/22d; 2022-09-27): »An die Bestimmtheit des sogenannten erweiterten Vorsatzes des Täters können naturgemäß keine strengen Anforderungen gestellt werden, weswegen ein Wissen des Täters beim Fälschen, wann, von wem, gegenüber wem und in welcher Weise das Falsifikat gebraucht werden wird, nicht erforderlich ist.« Auslegung des erweiterten Vorsatzes: keine strengen Anforderungen an die Bestimmtheit (Wertung `gebrauchsvorsatz`).
* § 225a, OGH **RS0095812** (`ECLI:AT:OGH0002:1996:RS0095812`, 13Os1/96 (13Os2/96); 9ObA107/97v; 11Os146/07s; 14Os115/21z (14Os7/22v); 2022-01-18): »"Im Rechtsverkehr" bedeutet die Verwendung der gefälschten oder verfälschten Urkunde wegen ihres Inhalts in rechtserheblicher Weise. Dafür reicht zwar bloßes Renommieren nicht aus, wohl aber eine Einflussnahme zwecks rechtserheblicher Reaktion eines anderen.« „Im Rechtsverkehr“ heißt rechtserheblicher Gebrauch wegen des Inhalts; bloßes Renommieren genügt nicht (Wertungen `gebrauchsvorsatz`, `gebraucht`).
* § 225a, OGH **RS0122091** (`ECLI:AT:OGH0002:2007:RS0122091`, 15Os6/07g; 12Os106/12y; 15Os135/13m; 15Os159/13s; 17Os27/14w; 11Os146/14a; 14Os21/15t; 15Os113/15d; 15Os194/15s; 14Os114/16w; 12Os150/18b (12Os151/18z); 14Os102/20m; 14Ns37/21h; 11Os7/25a; 14Os77/25t; 2025-09-04): »Parallel zu den Begriffen der falschen oder verfälschten Urkunden sind falsche (= […]) Daten solche, die nicht von der Person stammen, die als Hersteller bzw Aussteller angegeben ist; verfälschte Daten hingegen sind ursprünglich echte, die nachträglich durch Austausch der Angabe des Herstellers oder Ausstellers oder durch einen anderen gedanklichen Inhalt geändert wurden. (WK-StGB - 2 § 147 Rz 28c)« Begriff der falschen und verfälschten Daten (Wertung `datenHergestellt`).
* § 224a, OGH **RS0120168** (`ECLI:AT:OGH0002:2005:RS0120168`, 13Os47/05v; 13Os137/11p; 2012-05-10): »Wer den von einem anderen ge- oder verfälschten Reisepass bei sich führt, um ihn bei einer allfälligen Identitätskontrolle vorzuweisen, verantwortet ein Besitzen im Sinne des fünften Deliktsfalles des § 224a StGB. Erst eine ausführungsnahe Handlung zum tatsächlichen Gebrauch des Falsifikats kann das Vergehen nach §§ 223 Abs 2, 224 StGB begründen. Eine solche die Versuchsstrafbarkeit auslösende ausführungsnahe Handlung (§ 15 Abs 2 StGB) ist erst dann anzunehmen, wenn eine konkrete Ausweisleistung unmittelbar bevorsteht, der Täter also in Begriff steht, das ge- oder verfälschte Dokument zum Nachweis seiner Identität vorzuweisen. Das bloße Mitsichtragen des Falsifikats reicht dafür noch nicht aus, weil der Gesetzgeber durch die neu geschaffenen, mit einer geringeren Strafdrohung versehenen Tatvarianten des §224a StGB klargestellt hat, dass er derartige, dem tatsächlichen Gebrauch der Fälschung vorgelagerte Tatmodalitäten in einem eigenen Delikt erfassen wollte.« Das bloße Mitsichtragen eines falschen Reisepasses ist Besitzen nach § 224a, noch kein Gebrauch (Wertungen `uebernimmtBesitzt`, `gebraucht`).
* § 225, OGH **RS0065480** (`ECLI:AT:OGH0002:1975:RS0065480`, 12Os123/75; 12Os31/78; 12Os95/78; 13Os3/79; 1Ob34/80; 12Os74/83 (12Os75/83); 1Ob37/83; 9Os53/84; 12Os42/86; 14Os61/11v; 12Os5/17b; 2017-03-02): »Die gemäß § 57 a Abs 5 bis 8 KFG an begutachteten Kraftfahrzeugen angebrachten Begutachtungsplaketten sind - anders als Kennzeichentafeln (welche öffentliche Urkunden sind) - öffentliche Beglaubigungszeichen.« Begutachtungsplaketten sind öffentliche Beglaubigungszeichen (ältere Entscheidung, siehe nächste Zeile; Wertung `oeffentlichesZeichen`).
* § 225, OGH **RS0112414** (`ECLI:AT:OGH0002:1999:RS0112414`, 12Os71/99; 1999-09-15): »Eine Begutachtungsplakette ist seit der 13. KFG-Novelle BGBl 1990/458 kein öffentliches Beglaubigungszeichen, sondern ex lege (§ 57a Abs 5 KFG) eine öffentliche Urkunde.« Seit der 13. KFG-Novelle ist die Begutachtungsplakette ex lege eine öffentliche Urkunde und kein Beglaubigungszeichen mehr (Wertung `oeffentlichesZeichen`).
* § 225, OGH **RS0095514** (`ECLI:AT:OGH0002:1995:RS0095514`, 15Os43/95; 1995-09-21): »Eine Einschränkung des Anwendungsbereiches des § 225 Abs 1 oder Abs 2 StGB bloß auf jene öffentlichen Beglaubigungszeichen, die an Gewichten, Waagen oder sonstigen Meßgeräten angebracht sind, läßt sich dem Gesetz nicht entnehmen (Ablehnung der Meinung, Kienapfel WK § 225 RdZ 31).« Der Anwendungsbereich von § 225 Abs 1 und 2 ist nicht auf Zeichen an Messgeräten beschränkt (Wertung `oeffentlichesZeichen`).
* § 226, OGH **RS0090002** (`ECLI:AT:OGH0002:1977:RS0090002`, 10Os85/77; 12Os160/79; 12Os7/80; 12Os102/81; 11Os156/81; 12Os137/82; 9Os169/82; 12Os106/83 (12Os111/83); 10Os82/86; 12Os149/86; 12Os87/90 (12Os88/90); 13Os148/93; 15Os131/96; 1996-10-24): »Freiwilligkeit bedeutet frei von psychischem oder physischem Zwang.« Freiwilligkeit heißt frei von psychischem oder physischem Zwang (Wertung `freiwillig`).
* § 226, OGH **RS0095518** (`ECLI:AT:OGH0002:1991:RS0095518`, 15Os67/91; 1991-06-06): »Gefahrenbeseitigung auf andere Art (als durch Vernichtung) erfordert eine Handlung, die sicherstellt, daß der Gebrauch des Falsifikats endgültig unterbleibt. Das bloße Liegenlassen in der (eigenen) Wohnung genügt hiefür nicht.« Gefahrenbeseitigung auf andere Art muss das Unterbleiben des Gebrauchs endgültig sicherstellen; Liegenlassen genügt nicht (Wertung `gefahrBeseitigt`).
* § 226, OGH **RS0095874** (`ECLI:AT:OGH0002:1982:RS0095874`, 12Os195/81; 1982-02-11): »Tätige Reue ist beim Tatbild des § 223 Abs 2 StGB nicht denkbar.« Tätige Reue ist beim Gebrauch nach § 223 Abs 2 nicht denkbar (Modell: `schonGebraucht` schließt Abs 1 aus; Satz `reue_nach_gebrauch_nicht`).
* § 226, OGH **RS0090150** (`ECLI:AT:OGH0002:1979:RS0090150`, 10Os75/79; 1979-06-27): »Keine Freiwilligkeit, wenn der Täter vom Verfälschen des Reisepasses deshalb Abstand nimmt, weil ihm die vorangehenden Radierungen nicht gelungen sind.« Keine Freiwilligkeit, wenn der Täter aus Misserfolg der Vorarbeiten Abstand nimmt (Wertung `freiwillig`).
* § 226, OGH **RS0095516** (`ECLI:AT:OGH0002:1978:RS0095516`, 12Os74/78; 1978-08-01): »Tätige Reue durch freiwillig (ohne physischen oder psychischen Zwang) erfolgte Dereliktion der Urkunde.« Freiwillige Dereliktion der Urkunde ist tätige Reue (Wertung `gefahrBeseitigt`).

Gelesen und gestrichen: Konkurrenz (RS0094523, RS0094599, RS0094390, RS0133582, RS0091432, RS0106261, RS0106262, RS0093078), Lugurkunden (RS0103663, § 293), Verfahrens- und Einzelfälle (RS0094513, RS0096061, RS0093320, RS0096026, RS0095713, RS0088465, RL0000201, RI0000075).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Zur Begutachtungsplakette (RS0065480 gegenüber RS0112414) wechselte die Rechtslage durch eine KFG-Novelle; das ist keine Spannung, sondern eine zeitliche Abfolge.

## Befunde

* **Tatbestände (`beispiele_urkunden`):** Herstellen oder Verfälschen mit Gebrauchsvorsatz oder Gebrauch ist strafbar (ein Jahr oder 720 Tagessätze); bei besonders geschützter Urkunde zwei Jahre (§ 224); Besitz einer falschen besonders geschützten Urkunde ein Jahr oder 720 Tagessätze (§ 224a).
* **Beglaubigungszeichen, Daten (`beispiele_zeichen_daten`):** zwei Jahre bei Zeichen, ein Jahr oder 720 Tagessätze bei Daten.
* **Tätige Reue (`reue_beispiele`):** nicht zu bestrafen bei Freiwilligkeit, Gefahrenbeseitigung vor Gebrauch; nach dem Gebrauch ausgeschlossen (RS0095874).

**Annahmen:**
* Urkunde, öffentliche Urkunde, Rechtsverkehr, Freiwilligkeit und Gefahrenbeseitigung sind Wertungen mit der Voreinstellung `offen`.
* § 226 gilt nach dem Wortlaut für die §§ 223 bis 225a, damit auch für § 224a (bei dem das „Gebrauchen“ keine Rolle spielt, weil Übernahme und Besitz genügen); das Modell wendet es einheitlich an.
* Die Qualifikation des § 224 gilt für die Handlungen des § 223 (Herstellen, Verfälschen, Gebrauchen), nicht für § 225 oder § 225a.

## Nicht modelliert

* Der Urkundenbegriff (§ 74 Abs 1 Z 7 StGB), Konkurrenz (mit Betrug, Amtsmissbrauch, Täuschung), Versuch, Beteiligung, Strafzumessung, Tagessatzhöhe (§ 19), Übergangsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 223, 224, 224a, 225, 225a, 226 StGB (Urkunden-, Zeichen- und Datenfälschung, tätige Reue), OGH RS0112566, RS0095731, RS0095967, RS0130808, RS0134905, RS0121508, RS0130519, RS0095597 | `beispiele_urkunden`, `beispiele_zeichen_daten`, `reue_beispiele`, `reue_nach_gebrauch_nicht`

namespace AustrianLawLean.StGB.Urkundenfaelschung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe bis zu so vielen Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Kein Tatbestand erfüllt (nicht: straflos). -/
  | keinTatbestand
  /-- Tatbestand erfüllt, aber die tätige Reue (§ 226) greift ein: nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; eine strengere Stufe ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Antwort auf „strafbar?“ als Wertung. -/
def Ergebnis.strafbarW : Ergebnis → Wertung
  | .strafbar _ => Wertung.ja
  | .strafbarRahmenOffen _ => Wertung.ja
  | .keinTatbestand => Wertung.nein
  | .nichtZuBestrafen => Wertung.nein
  | .offen => Wertung.offen

/-- Stufenauswahl: Die Stufen stehen von der strengsten zur mildesten; die erste erfüllte (`ja`) bestimmt den Rahmen; eine offene Stufe lässt den Rahmen offen (mindestens der Rahmen der folgenden Stufen). -/
def waehle : List (Wertung × Rahmen) → Rahmen → Rahmen × Bool
  | [], grund => (grund, false)
  | (w, r) :: rest, grund =>
    match w with
    | ja => (r, false)
    | nein => waehle rest grund
    | offen => ((waehle rest grund).1, true)

/-- Ergebnis der Stufenauswahl: genauer Rahmen oder „strafbar, Rahmen offen“. -/
def stufenErgebnis (stufen : List (Wertung × Rahmen)) (grund : Rahmen) : Ergebnis :=
  if (waehle stufen grund).2 then .strafbarRahmenOffen (waehle stufen grund).1 else .strafbar (waehle stufen grund).1

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Ausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Sachverhalt zu den §§ 223 bis 226. -/
structure Sachverhalt where
  /-- Der Gegenstand ist eine Urkunde (§ 74 Abs 1 Z 7 StGB; RS0121508, RS0130519). -/
  urkunde : Wertung := .offen
  /-- Die Urkunde ist besonders geschützt: inländische öffentliche Urkunde, gleichgestellte ausländische öffentliche Urkunde, letztwillige Verfügung oder ein nicht im § 237 genanntes Wertpapier (§ 224; RS0112566, RS0095967). -/
  besondersGeschuetzt : Wertung := .offen
  /-- Eine falsche Urkunde wird hergestellt oder eine echte verfälscht (Abs 1). -/
  hergestelltVerfaelscht : Wertung := .offen
  /-- Vorsatz, dass die Urkunde im Rechtsverkehr zum Beweis gebraucht werde (RS0095792, RS0095812). -/
  gebrauchsvorsatz : Wertung := .offen
  /-- Eine falsche oder verfälschte Urkunde wird im Rechtsverkehr zum Beweis gebraucht (Abs 2; RS0095812). -/
  gebraucht : Wertung := .offen
  /-- Übernehmen, Verschaffen, Befördern, Überlassen oder sonst Besitzen einer falschen oder verfälschten besonders geschützten Urkunde mit Gebrauchsvorsatz (§ 224a; RS0120168). -/
  uebernimmtBesitzt : Wertung := .offen
  /-- Es handelt sich um ein öffentliches Beglaubigungszeichen (§ 225 Abs 3; RS0095514, RS0112414). -/
  oeffentlichesZeichen : Wertung := .offen
  /-- Das Zeichen wird nachgemacht oder verfälscht, ein anderes Stück unterschoben oder die Sache wesentlich verändert, mit dem Vorsatz des Gebrauchs der Sache (§ 225 Abs 1). -/
  zeichenManipuliert : Wertung := .offen
  /-- Eine Sache mit nachgemachtem, verfälschtem oder unterschobenem Zeichen oder nach der Anbringung wesentlich verändert wird im Rechtsverkehr gebraucht (§ 225 Abs 2). -/
  zeichenSacheGebraucht : Wertung := .offen
  /-- Falsche Daten werden durch Eingabe, Veränderung, Löschung oder Unterdrückung von Daten hergestellt oder echte verfälscht (§ 225a; RS0122091); der Vorsatz des Gebrauchs zum Beweis steht in `gebrauchsvorsatz`. -/
  datenHergestellt : Wertung := .offen
  /-- Freiwilligkeit (RS0090002, RS0090150). -/
  freiwillig : Wertung := .offen
  /-- Die Gefahr, dass Urkunde, Sache oder Daten gebraucht werden, wurde beseitigt (Abs 1; RS0095518, RS0095516). -/
  gefahrBeseitigt : Wertung := .offen
  /-- Die Urkunde, Sache oder Daten sind schon im Rechtsverkehr gebraucht worden (RS0095874); ist die Tat selbst der Gebrauch (`gebraucht`), gilt das ebenfalls. -/
  schonGebraucht : Wertung := .offen
  /-- Die Gefahr des Gebrauchs bestand nicht oder wurde ohne Zutun des Täters beseitigt, und der Täter wusste das nicht (Abs 2). -/
  gefahrBestandNichtUnkenntnis : Wertung := .offen
  /-- Der Täter bemüht sich freiwillig und ernstlich, die Gefahr zu beseitigen (Abs 2). -/
  ernstlichBemueht : Wertung := .offen
  deriving Repr

/-- Tatbestand § 223: Herstellen oder Verfälschen mit Gebrauchsvorsatz (Abs 1) oder Gebrauch (Abs 2).
    @key p223/abs1
    @key p223/abs2 -/
def tatbestand223 (s : Sachverhalt) : Wertung :=
  und s.urkunde (oder (und s.hergestelltVerfaelscht s.gebrauchsvorsatz) s.gebraucht)

/-- Tatbestand § 224 (Qualifikation): eine Handlung des § 223 an einer besonders geschützten Urkunde.
    @key p224/t1 -/
def tatbestand224 (s : Sachverhalt) : Wertung := und (tatbestand223 s) s.besondersGeschuetzt

/-- Tatbestand § 224a: Übernahme, Verschaffen, Befördern, Überlassen oder Besitz.
    @key p224a/t1 -/
def tatbestand224a (s : Sachverhalt) : Wertung :=
  und (und s.urkunde s.besondersGeschuetzt) (und s.uebernimmtBesitzt s.gebrauchsvorsatz)

/-- Tatbestand § 225: Beglaubigungszeichen (Abs 1 und 2; Abs 3 begriffsbildend).
    @key p225/abs1
    @key p225/abs2
    @key p225/abs3 -/
def tatbestand225 (s : Sachverhalt) : Wertung :=
  und s.oeffentlichesZeichen (oder (und s.zeichenManipuliert s.gebrauchsvorsatz) s.zeichenSacheGebraucht)

/-- Tatbestand § 225a: falsche oder verfälschte Daten.
    @key p225a/t1 -/
def tatbestand225a (s : Sachverhalt) : Wertung := und s.datenHergestellt s.gebrauchsvorsatz

/-- Tätige Reue Abs 1: freiwillig, vor dem Gebrauch, Gefahr beseitigt.
    @key p226/abs1 -/
def reueAbs1 (s : Sachverhalt) : Wertung :=
  und s.freiwillig (und (nicht (oder s.schonGebraucht s.gebraucht)) s.gefahrBeseitigt)

/-- Tätige Reue Abs 2: Die Gefahr bestand nicht oder ist ohne Zutun beseitigt; der Täter bemüht sich in Unkenntnis freiwillig und ernstlich.
    @key p226/abs2 -/
def reueAbs2 (s : Sachverhalt) : Wertung :=
  und (und s.freiwillig s.ernstlichBemueht) s.gefahrBestandNichtUnkenntnis

/-- Strafausschluss durch tätige Reue (§ 226). -/
def ausschluss226 (s : Sachverhalt) : Wertung := oder (reueAbs1 s) (reueAbs2 s)

/-- Strafdrohung § 223, § 224a, § 225a: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmenEinJahr : Rahmen := ⟨12, some 720⟩

/-- Strafdrohung § 224 und § 225: Freiheitsstrafe bis zu zwei Jahren. -/
def rahmenZweiJahre : Rahmen := ⟨24, none⟩

/-- Strafe nach der strengsten erfüllten Stufe. -/
def strafe (s : Sachverhalt) : Ergebnis :=
  stufenErgebnis
    [(tatbestand224 s, rahmenZweiJahre), (tatbestand225 s, rahmenZweiJahre)]
    rahmenEinJahr

/-- Gesamtergebnis der §§ 223 bis 226. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  entscheide
    (oder (oder (oder (tatbestand223 s) (tatbestand224a s)) (tatbestand225 s)) (tatbestand225a s))
    (ausschluss226 s) (strafe s)

/-- Ein vollständig bestimmter Sachverhalt ohne Tatbestand (Ausgangspunkt der Beispiele). -/
def voll : Sachverhalt :=
  { urkunde := .ja, besondersGeschuetzt := .nein, hergestelltVerfaelscht := .nein, gebrauchsvorsatz := .nein,
    gebraucht := .nein, uebernimmtBesitzt := .nein, oeffentlichesZeichen := .ja, zeichenManipuliert := .nein,
    zeichenSacheGebraucht := .nein, datenHergestellt := .nein, freiwillig := .nein, gefahrBeseitigt := .nein,
    schonGebraucht := .nein, gefahrBestandNichtUnkenntnis := .nein, ernstlichBemueht := .nein }

/-- Befund (§§ 223, 224, 224a): Herstellen mit Vorsatz oder Gebrauch ist strafbar; bei besonders geschützter Urkunde zwei Jahre; Herstellen ohne Gebrauchsvorsatz und ohne Gebrauch ist kein Tatbestand;
    Besitz einer besonders geschützten Urkunde mit Vorsatz ist § 224a; keine Urkunde: kein Tatbestand. -/
theorem beispiele_urkunden :
    beurteile voll = .keinTatbestand ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with gebraucht := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with gebraucht := .ja, besondersGeschuetzt := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, besondersGeschuetzt := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with gebraucht := .ja, urkunde := .nein } = .keinTatbestand ∧
    beurteile { voll with besondersGeschuetzt := .ja, uebernimmtBesitzt := .ja, gebrauchsvorsatz := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with uebernimmtBesitzt := .ja, gebrauchsvorsatz := .ja } = .keinTatbestand ∧
    beurteile { voll with gebraucht := .offen } = .offen ∧
    beurteile { voll with gebraucht := .ja, besondersGeschuetzt := .offen } = .strafbarRahmenOffen ⟨12, some 720⟩ ∧
    beurteile { voll with gebraucht := .offen, besondersGeschuetzt := .nein } = .offen := by
  decide

/-- Befund (§§ 225, 225a): Zeichen zwei Jahre, Daten ein Jahr oder 720 Tagessätze; kein öffentliches Zeichen: kein Tatbestand. -/
theorem beispiele_zeichen_daten :
    beurteile { voll with zeichenManipuliert := .ja, gebrauchsvorsatz := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with zeichenSacheGebraucht := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with zeichenManipuliert := .ja, gebrauchsvorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with zeichenSacheGebraucht := .ja, oeffentlichesZeichen := .nein } = .keinTatbestand ∧
    beurteile { voll with zeichenSacheGebraucht := .ja, oeffentlichesZeichen := .offen } = .offen ∧
    beurteile { voll with datenHergestellt := .ja, gebrauchsvorsatz := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with datenHergestellt := .ja, gebrauchsvorsatz := .nein } = .keinTatbestand ∧
    beurteile { voll with datenHergestellt := .ja, gebrauchsvorsatz := .ja, zeichenSacheGebraucht := .ja } = .strafbar ⟨24, none⟩ ∧
    beurteile { voll with datenHergestellt := .offen, gebrauchsvorsatz := .ja } = .offen := by
  decide

/-- Befund (§ 226): tätige Reue nach Abs 1 und Abs 2; sie lässt den Tatbestand unberührt, schließt aber die Strafe aus (`nichtZuBestrafen`, nicht: kein Tatbestand). -/
theorem reue_beispiele :
    beurteile { voll with gebraucht := .ja, freiwillig := .ja, gefahrBeseitigt := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, gefahrBeseitigt := .ja } = .nichtZuBestrafen ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, gefahrBeseitigt := .ja, schonGebraucht := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .nein, gefahrBeseitigt := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, gefahrBeseitigt := .nein } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, ernstlichBemueht := .ja, gefahrBestandNichtUnkenntnis := .ja } = .nichtZuBestrafen ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, ernstlichBemueht := .nein, gefahrBestandNichtUnkenntnis := .ja } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, ernstlichBemueht := .ja, gefahrBestandNichtUnkenntnis := .nein } = .strafbar ⟨12, some 720⟩ ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, freiwillig := .ja, gefahrBeseitigt := .offen } = .offen ∧
    beurteile { voll with hergestelltVerfaelscht := .ja, gebrauchsvorsatz := .ja, gebraucht := .nein, freiwillig := .ja, gefahrBeseitigt := .ja, besondersGeschuetzt := .ja } = .nichtZuBestrafen := by
  decide

/-- Satz (RS0095874): Wer die Urkunde schon gebraucht hat, kann sich nicht auf Abs 1 berufen (gilt für jede Eingabe). -/
theorem reue_nach_gebrauch_nicht (s : Sachverhalt) (h : s.schonGebraucht = Wertung.ja) : reueAbs1 s = Wertung.nein := by
  unfold reueAbs1
  rw [h]
  cases s.gebraucht <;> cases s.freiwillig <;> cases s.gefahrBeseitigt <;> rfl

/-- Satz (zu `reue_nach_gebrauch_nicht`): Ist die Tat selbst der Gebrauch (§ 223 Abs 2), ist Abs 1 ausgeschlossen. -/
theorem reue_bei_gebrauchstat_nicht (s : Sachverhalt) (h : s.gebraucht = Wertung.ja) : reueAbs1 s = Wertung.nein := by
  unfold reueAbs1
  rw [h]
  cases s.schonGebraucht <;> cases s.freiwillig <;> cases s.gefahrBeseitigt <;> rfl

/-- Befund: Die Ausgänge als Wertung (`strafbarW`). -/
theorem strafbarW_ausgaenge :
    Ergebnis.strafbarW .keinTatbestand = Wertung.nein ∧ Ergebnis.strafbarW .nichtZuBestrafen = Wertung.nein ∧
    Ergebnis.strafbarW (.strafbar rahmenEinJahr) = Wertung.ja ∧ Ergebnis.strafbarW (.strafbarRahmenOffen rahmenEinJahr) = Wertung.ja ∧
    Ergebnis.strafbarW .offen = Wertung.offen := by
  decide

/-- Befund (§ 224a): Übernahme oder Besitz nur mit Gebrauchsvorsatz und bei besonders geschützter Urkunde. -/
theorem besitz_224a :
    tatbestand224a { voll with besondersGeschuetzt := .ja, uebernimmtBesitzt := .ja, gebrauchsvorsatz := .ja } = ja ∧
    tatbestand224a { voll with besondersGeschuetzt := .ja, uebernimmtBesitzt := .ja, gebrauchsvorsatz := .nein } = nein ∧
    tatbestand224a { voll with besondersGeschuetzt := .ja, uebernimmtBesitzt := .nein, gebrauchsvorsatz := .ja } = nein ∧
    tatbestand224a { voll with besondersGeschuetzt := .nein, uebernimmtBesitzt := .ja, gebrauchsvorsatz := .ja } = nein ∧
    tatbestand224a { voll with urkunde := .nein, besondersGeschuetzt := .ja, uebernimmtBesitzt := .ja, gebrauchsvorsatz := .ja } = nein := by
  decide

end AustrianLawLean.StGB.Urkundenfaelschung
