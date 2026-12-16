import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Auktorbenennung

/-!
# Prozessvollmacht, Vollmachtsmangel und einstweilige Zulassung (§§ 34 bis 39 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 34 (`NOR12020165`), § 35 (`NOR12020166`), § 36 (`NOR12020167`), § 37 (`NOR12020168`), § 38 (`NOR12020169`), § 39 (`NOR12020170`).

Das Modul erfasst die Wirkung der Handlungen des Bevollmächtigten (§ 34), den Fortbestand der Prozessvollmacht beim Tod und bei Veränderungen auf Seiten des Vollmachtgebers (§ 35), die Wirksamkeit der Aufhebung der Vollmacht gegenüber dem Gegner samt den vierzehn Tagen nach der Kündigung (§ 36), die Prüfung des Vollmachtsmangels (§ 37), die einstweilige Zulassung ohne Nachweis der Vollmacht (§ 38) und die Gleichstellung des Bevollmächtigten mit der Partei (§ 39). Wo der Text einen unbestimmten Begriff nennt (dringlich, nötig zum Schutz vor Rechtsnachteilen, „unterscheidet“), steht eine **Wertung** mit offenem Ausgang; wo er zu einem Fall schweigt, antwortet das Modell `none` oder `offen`. Die Fristbausteine (`tagesfristEnde` mit der Verschiebung nach § 126 Abs 2) stehen hier, weil dieses Modul das erste des Pakets ist; spätere Module des Pakets verwenden sie.

Zitate:
* **§ 34 ZPO:**
  * § 34 Satz 1: „Die auf Grund einer Processvollmacht von dem Bevollmächtigten vorgenommenen Processhandlungen haben im Verhältnis zur Gegenpartei dieselbe Wirkung, als wenn sie von der Partei selbst vorgenommen worden wären.“
  * § 34 Satz 2: „Dies gilt jedoch von Geständnissen und anderen thatsächlichen Erklärungen nur insoweit, als sie nicht von der miterschienenen Partei sofort widerrufen oder berichtigt werden.“
* **§ 35 ZPO:**
  * § 35 Abs 1: „Die Processvollmacht wird weder durch den Tod des Vollmachtgebers noch durch eine Veränderung in Betreff seiner Processfähigkeit oder seiner gesetzlichen Vertretung aufgehoben.“
  * § 35 Abs 2: „Die Rechtsnachfolge des Vollmachtgebers, der für die processunfähig gewordene Partei bestellte gesetzliche Vertreter und der an Stelle des bisherigen gesetzlichen Vertreters neu eintretende gesetzliche Vertreter einer Partei können jedoch die Processvollmacht jederzeit widerrufen.“
* **§ 36 ZPO:**
  * § 36 Abs 1 Satz 1: „Die durch Widerruf oder Kündigung herbeigeführte Aufhebung der Vollmacht zur Processführung oder zur Vornahme einzelner Processhandlungen erlangt dem Processgegner gegenüber erst dann rechtliche Wirksamkeit, wenn ihm das Erlöschen der Vollmacht, in Rechtssachen aber, in welchen die Vertretung durch Rechtsanwälte geboten ist, die Bestellung eines anderen Rechtsanwalts von der Partei angezeigt wird.“
  * § 36 Abs 1 Satz 2: „Diese Anzeige hat durch Zustellung eines Schriftsatzes zu geschehen.“
  * § 36 Abs 1 Satz 3: „In Bezug auf diese Zustellung gilt die Vorschrift des §.“
  * § 36 Abs 2: „Nach Kündigung der Vollmacht bleibt der Bevollmächtigte noch durch vierzehn Tage berechtigt und verpflichtet, für den Vollmachtgeber zu handeln, soweit dies nöthig ist, um letzteren vor Rechtsnachtheilen zu schützen.“
* **§ 37 ZPO:**
  * § 37 Abs 1: „Das Gericht hat den Mangel der Vollmacht in jeder Lage des Rechtsstreites von amtswegen zu berücksichtigen.“
  * § 37 Abs 2 Satz 1: „Im Anwaltsprocesse überreichte Klage- und Klagebeantwortungsschriften, welche den Nachweis der Bestellung eines Rechtsanwalts nicht enthalten, sind vom Vorsitzenden des Senates, dem die Rechtssache zugewiesen ist, zurückzuweisen, wenn die Partei nicht innerhalb einer ihr vom Vorsitzenden zu bestimmenden Frist einen Rechtsanwalt bestellt und denselben dem Gerichte namhaft macht.“
  * § 37 Abs 2 Satz 2: „Eine Verlängerung dieser Frist ist nicht zulässig.“
* **§ 38 ZPO:**
  * § 38 Abs 1: „Wer für eine Partei, ohne die erfolgte Bevollmächtigung nachweisen zu können, behufs Vornahme einzelner dringlicher Processhandlungen einschreiten will, kann nach Ermessen des Gerichtes entweder gegen vorgängige Sicherheitsleistung für Kosten und Schäden, oder auch ohne solche Sicherheitsleistung als Bevollmächtigter einstweilen zugelassen werden.“
  * § 38 Abs 2 Satz 1: „Das Gericht hat zugleich die nachträgliche Vorlage einer zu jenen Processhandlungen berechtigenden Vollmacht oder die Beibringung der Genehmigung der Partei anzuordnen und bis zum Ablaufe der hiefür bestimmten Frist mit der zu erlassenden Entscheidung oder Verfügung inne zu halten.“
  * § 38 Abs 2 Satz 2: „Nach fruchtlosem Ablauf der Frist ist ohne Rücksicht auf jenes Einschreiten vorzugehen; der Gegner hat Anspruch auf Ersatz der durch die einstweilige Zulassung verursachten Kosten und Schäden.“
  * § 38 Abs 3: „Mit Ausnahme des Beschlusses über den Ersatz der Kosten und Schäden können die im Sinne der vorstehenden Absätze ergehenden gerichtlichen Beschlüsse durch ein abgesondertes Rechtsmittel nicht angefochten werden.“
* **§ 39 ZPO:**
  * § 39: „Soweit dieses Gesetz nicht unterscheidet, sind dessen Bestimmungen über die Parteien auch auf deren Bevollmächtigte zu beziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 34 (11 Treffer), § 35 (32 Treffer), § 36 (39 Treffer), § 37 (31 Treffer), § 38 (31 Treffer), § 39 (7 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 34, OGH **RS0123949** (`ECLI:AT:OGH0002:2008:RS0123949`, 6Ob156/08x; 8Ob9/13a; 2013-03-04): »§ 408 ZPO sieht ausdrücklich eine Haftung der Partei für mutwillige Prozessführung vor. Für diese Bestimmung kann es im Hinblick auf §§ 34, 39 ZPO aus systematischen Gründen keinem Zweifel unterliegen, dass (schwerwiegende) Fehler des Rechtsanwalts der Partei zuzurechnen sind. Im Fall des Bewusstseins der Unrichtigkeit des eigenen Rechtsstandpunkts besteht eine Schadenersatzpflicht wegen Sittenwidrigkeit. Insofern besteht zwischen § 408 ZPO und dem allgemeinen Zivilrecht eine wertungsmäßige Parallele. Eine Partei muss im Rahmen der Haftung für rechtsmissbräuchliche Prozesshandlungen für Fehler ihres Rechtsanwalts einstehen.« Einordnung: Fehler des Anwalts sind der Partei zuzurechnen (§§ 34, 39); nicht modelliert.
* § 34, OGH **RS0035172** (`ECLI:AT:OGH0002:1988:RS0035172`, 3Ob69/88; 6Ob156/08x; 2008-08-07): »Wird in einem Verfahren vom gesetzlichen oder bevollmächtigten Vertreter einer Partei eine Prozesshandlung vorgenommen, so ist im Zweifel, also wenn sich aus dem Inhalt der Erklärung nicht eindeutig etwas anderes ergibt, anzunehmen, dass er als Vertreter der Partei handelt und dass die Prozesshandlung daher dieser zuzurechnen ist.« Einordnung: stützt § 34 Satz 1 (im Zweifel handelt der Vertreter für die Partei); nicht eigens modelliert.
* § 34, OGH **RS0035893** (`ECLI:AT:OGH0002:1975:RS0035893`, 1Ob76/75 (1Ob77/75); 8Ob40/76; 6Ob695/76; 3Ob511/84; 8Ob603/86; 5Ob115/06g; 6Ob265/06y; 2006-11-30): »Eine nach Inhalt und Form ordnungsgemäße Prozessvollmacht berechtigt den Bevollmächtigten zu allen in der Zivilprozessordnung vorgesehenen Vertretungsverhandlungen unabhängig davon, ob sie mit den erhaltenen Aufträgen im Innenverhältnis übereinstimmen.« Einordnung: Umfang der Vertretungsmacht (§ 34 Satz 1, § 30); nicht modelliert.
* § 34, OGH **RS0016257** (`ECLI:AT:OGH0002:1975:RS0016257`, 1Ob76/75 (1Ob77/75); 8Ob603/86; 6Ob265/06y; 2006-11-30): »Die nach Inhalt und Form ordnungsgemäß ausgestellte Prozessvollmacht kann nur im Innenverhältnis, nicht aber mit Wirkung dem Gericht oder dem Prozessgegner gegenüber etwa wegen Irrtums mit Wirkung für die Vergangenheit angefochten werden.« Einordnung: die Vollmacht ist gegenüber Gericht und Gegner nur im Innenverhältnis anfechtbar; nicht modelliert.
* § 34, OGH **RS0034920** (`ECLI:AT:OGH0002:1969:RS0034920`, 5Ob71/69; 1Ob47/75; 4Ob26/81; 1Ob510/85; 2Ob543/90; 1990-04-25): »Auch das Unterlassen einer dem Prozeßbevollmächtigten aufgetragenen Prozeßhandlung - zB der gehörigen Fortsetzung des Verfahrens nach dem Eintritt der Unterbrechung der Verjährung - wirkt gegenüber den anderen Prozeßsubjekten, also nach außenhin, so, wie wenn sie die Partei selbst unterlassen hätte.« Einordnung: das Unterlassen des Bevollmächtigten wirkt wie das der Partei (§ 34 Satz 1); nicht modelliert.
* § 35, OGH **RS0035686** (`ECLI:AT:OGH0002:1979:RS0035686`, 5Ob639/79; 1Ob36/80 (1Ob37/80); 1Ob783/81; 6Ob844/81; 1Ob661/82; 5Ob578/83; 8Ob40/83 (8Ob41/83); 6Ob812/83; 1Ob143/04t; 7Ob20/13m; 7Ob75/17f; 9Ob7/18x; 1Ob26/24s; 4Ob69/25p; 6Ob17/25f; 1Ob157/25g; 2025-12-16): »Bei Tod einer anwaltlich vertretenen Prozeßpartei während des Verfahrens ist bloß die Bezeichnung der betreffenden Prozeßpartei durch die Beifügung der Worte "Verlassenschaft nach dem verstorbenen..." zu ändern.« Einordnung: Folge des Todes einer vertretenen Partei: nur die Bezeichnung der Partei ist zu ändern; nicht modelliert.
* § 35, OGH **RS0107344** (`ECLI:AT:OGH0002:1997:RS0107344`, 1Ob5/97k; 8Ob156/99w; 5Ob249/07i; 9ObA39/11t; 9ObA133/22g; 2023-04-27): »Durch die Eröffnung des Konkurses über das Vermögen des Vollmachtgebers wird die Prozessvollmacht nicht berührt, weil § 35 Abs 1 ZPO gegenüber § 1024 ABGB lex specialis ist. Dies gilt unabhängig davon, ob der Rechtsstreit vor oder nach Konkurseröffnung (Eintritt der Prozessunfähigkeit) eingeleitet wurde.« Einordnung: zu § 35 Abs 1 (Konkurseröffnung; § 35 Abs 1 geht § 1024 ABGB vor); die Aufzählung `Ereignis35` nennt sie nicht, das Modell antwortet dafür `sonstiges` (keine Aussage).
* § 35, OGH **RS0019873** (`ECLI:AT:OGH0002:1953:RS0019873`, 3Ob327/53; 3Ob572/56; 3Ob298/51; 4Ob23/30; 1Ob826/52; 7Ob333/62; 8Ob350/64; 3Ob2/67; 6Ob91/67; 5Ob224/67; 8Ob171/68; 5Ob69/69; 1Ob57/70; 8Ob199/70; 4Ob34/72; 5Ob147/72 (5Ob148/72); 4Ob31/73; 3Ob124/73 (3Ob125/73); 3Ob16/76; 5Ob557/80; 3Ob121/84; 4Ob586/88; 9Ob714/91; 8Ob523/94; 1Ob5/97k; 6Ob180/97g; 2Ob34/03v; 5Ob115/06g; 7Ob152/07i; 3Ob154/08f; 5Ob153/10a; 8Ob128/10x; 3Ob221/11p; 3Ob175/12z; 2Ob55/13x; 8ObA89/15v; 6Ob243/20h; 6Ob126/20b; 2020-12-17): »Durch die nachträgliche Handlungsunfähigkeit des Machtgebers erlischt nicht die erteilte Vollmacht (vgl auch Ev 18.02.1931, 3 Ob 54/31 = SZ XIII 71).« Einordnung: bestätigt § 35 Abs 1 für die nachträgliche Handlungsunfähigkeit (`vollmachtBleibtBestehen`).
* § 35, OGH **RS0133226** (`ECLI:AT:OGH0002:2020:RS0133226`, 6Ob85/20y; 2020-06-25): »Für den Fall der Vertretung auf Beklagtenseite ist § 35 ZPO auch dann anzuwenden, wenn die Klage gegen die Partei streitanhängig gemacht und Prozessvollmacht zur Vertretung in diesem Verfahren erteilt wurde, auch wenn der Bevollmächtigte zum Todeszeitpunkt noch nicht eingeschritten war.« Einordnung: § 35 gilt auch, wenn der Bevollmächtigte beim Tod noch nicht eingeschritten war; nicht modelliert.
* § 35, OGH **RS0128700** (`ECLI:AT:OGH0002:2012:RS0128700`, 2Ob195/12h; 17Ob21/19s; 2019-11-20): »Die Regelung, dass die Bevollmächtigung eines Prozessvertreters über den Tod der Partei hinaus wirkt, gilt nicht für den Verfahrenshelfer.« Einordnung: Einschränkung des § 35 Abs 1 für den Verfahrenshelfer (Rechtsprechung, nicht im Wortlaut); nicht modelliert.
* § 35, OGH **RS0019925** (`ECLI:AT:OGH0002:1960:RS0019925`, 4Ob131/60; 3Ob2/67; 7Ob40/75; 6Ob653/87; 3Ob508/91; 6Ob639/91; 6Ob67/98s; 1Ob202/98g; 2Ob233/98y; 3Ob193/17d; 3Ob149/18k; 2018-09-21): »Der ruhende Nachlass kann, solange für ihn kein anderer Vertreter bestellt ist, noch auf Grund der vom Erblasser erteilten und auch für die Erben und für die Zeit nach seinem Tode ausgestellten Vollmacht vom Gewalthaber vertreten werden; ohne daß es dazu einer abhandlungsbehördlichen Genehmigung bedarf.« Einordnung: der ruhende Nachlass kann auf Grund der Vollmacht vertreten werden (§ 35 Abs 1 und 2); nicht modelliert.
* § 35, OGH **RS0035674** (`ECLI:AT:OGH0002:1971:RS0035674`, 8Ob243/71; 6Ob729/87; 8Ob2185/96y; 8Ob104/97w (8Ob175/98p); 8Ob39/99i; 10Ob64/11a; 2011-10-04): »Durch den erst im Laufe des Prozesses eintretenden Verlust der Prozessfähigkeit einer Partei wird die auf § 64 Z 3 ZPO beruhende Vertretungsmacht des vor Verlust der Prozessfähigkeit der Partei bestellten Armenanwaltes nicht berührt. Die vom Armenanwalt gesetzten Prozesshandlungen und die an ihn bewirkten Zustellungen sind ohne Mitwirkung des nach Verlust der Prozessfähigkeit der Partei bestellten gesetzlichen Vertreters wirksam.« Einordnung: § 35 Abs 1 bei der auf § 64 Z 3 ZPO beruhenden Vertretungsmacht des Verfahrenshelfers; steht neben RS0128700 (nicht modelliert).
* § 36, OGH **RS0106741** (`ECLI:AT:OGH0002:1997:RS0106741`, 1Ob2394/96g; 3Ob211/97v; 10ObS276/98f; 5Ob93/01i; 6Ob142/22h; 3Ob73/25v; 2025-05-28): »Eine Partei, die im Anwaltsprozeß die Bewilligung der Verfahrenshilfe beantragte, ist nach Auflösung des Vollmachtsverhältnisses mit ihrem letzten Prozeßbevollmächtigten solange als unvertreten anzusehen, bis entweder ein Rechtsanwalt als Verfahrenshelfer bestellt wird oder die Abweisung eines Verfahrenshilfeantrags in Rechtskraft erwächst. Aufgrund des Schutzzwecks des § 36 Abs 1 ZPO ist aber eine Partei, die die Gewährung der Verfahrenshilfe erfolglos begehrte, im weiteren Verfahren so zu behandlen, als hätte sie keinen Verfahrenshilfeantrag gestellt. Solange daher diese Partei nach rechtskräftiger Abweisung ihres Verfahrenshilfeantrags die Anzeige der Bestellung eines anderen Rechtsanwalts unterläßt, haben alle Zustellungen an deren letzten Prozeßbevollmächtigten zu erfolgen.« Einordnung: Zustellung nach erfolglosem Verfahrenshilfeantrag (Schutzzweck des § 36 Abs 1); nicht modelliert.
* § 36, OGH **RS0035624** (`ECLI:AT:OGH0002:1975:RS0035624`, 7Ob95/75; 1Ob2394/96g; 10ObS276/98f; 1Ob291/99x; 6Ob142/22h; 6Ob213/22z; 3Ob73/25v; 2025-05-28): »Beantragt eine durch einen Rechtsanwalt vertretene Partei die Bewilligung der Verfahrenshilfe und die Beigebung eines Rechtsanwaltes, so ist die durch das Prozeßgericht über die allfällige Auflösung des Vollmachtsverhältnisses zu ihrem bisherigen Rechtsvertreter zu befragen und zu einer Anzeige im Sinne des § 36 Abs 1 ZPO anzuleiten. Wird das vom Prozeßgericht unterlassen und entscheidet es sofort im Sinne des Parteiantrages, so ist davon auszugehen, daß dieser Antrag auch die Anzeige des Erlöschens des Vollmachtsverhältnisses zu ihrem bisherigen Rechtsvertreter in sich schließt.« Einordnung: der Verfahrenshilfeantrag kann die Anzeige des Erlöschens in sich schließen; nicht modelliert.
* § 36, OGH **RS0035752** (`ECLI:AT:OGH0002:1975:RS0035752`, 8Ob240/75; 7Ob540/78; 6Ob547/88; 4Ob616/89; 1Ob595/93; 10ObS164/94; 6Ob1632/95; 1Ob2394/96g; 5Ob105/99y; 1Ob335/99t; 3Ob306/02z; 6Ob142/22h; 6Ob213/22z; 3Ob73/25v; 9Ob66/25h; 2025-05-28): »Gewiß erlangt in Rechtssachen, in welchen die Vertretung durch Rechtsanwälte geboten ist, die Aufhebung der Vollmacht dem Prozeßgegner gegenüber erst denn Rechtswirksamkeit, wenn ihm die Bestellung eines anderen Rechtsanwaltes angezeigt wird (§ 36 Abs 1 ZPO). Um aber dem Schutzzweck der Norm des § 464 Abs 3 (§ 505 Abs 2, § 507 Abs 2) ZPO gerecht zu werden, ist diese Bestimmung auch bei einer während der Rechtsmittelfrist durch Widerruf oder Kündigung herbeigeführten Aufhebung der Vollmacht des frei gewählten Rechtsanwaltes der (die Verfahrenshilfe genießenden oder beantragenden) Partei, die innerhalb der Rechtsmittelfrist den Antrag auf Beigebung eines Rechtsanwaltes im Rahmen der Verfahrenshilfe, stellt, anzuwenden.« Einordnung: Anwendung von § 36 Abs 1 bei Verfahrenshilfeantrag in der Rechtsmittelfrist (§ 464 Abs 3, Verfahrensgang); nicht modelliert.
* § 36, OGH **RS0035736** (`ECLI:AT:OGH0002:1977:RS0035736`, 1Ob546/77; 3Ob618/77; 7Ob540/78; 6Ob643/84; 9ObS45/87; 9ObA89/93; 3Ob211/97v; 10ObS85/98t; 2Ob305/99p; 1Ob335/99t; 4Ob109/07i; 4Ob179/08i; 4Ob42/11x; 10Ob7/12w; 7Ob178/11v; 5Ob85/20s; 6Ob99/20g; 6Ob46/24v; 2024-12-11): »Die Bestimmung des § 36 ZPO soll gerade verhindern, daß das Gericht Untersuchungen darüber anzustellen hat, wer nun eigentlich der bevollmächtigte Prozeßvertreter ist (Fasching II 289). Solange eine Neubestellung des Vertreters unter gleichzeitigem Nachweis seiner Vollmacht nicht erfolgt ist, ändert sich an der Vertretungsbefugnis des ausgewiesenen Vertreters nichts und es sind auch alle Zustellungen an den bisherigen Bevollmächtigten zu bewirken.« Einordnung: Zweck des § 36: das Gericht muss nicht erforschen, wer Vertreter ist; bis zur Anzeige gelten die Zustellungen an den bisherigen Vertreter (`wirksamGegenueberGegner`).
* § 36, OGH **RS0035744** (`ECLI:AT:OGH0002:1953:RS0035744`, 3Ob276/53; 1Ob183/73; 6Ob547/88; 4Ob179/08i; 4Ob11/10m; 8ObA53/10t; 4Ob42/11x; 10Ob7/12w; 7Ob178/11v; 2Ob212/16i; 6Ob46/24v; 2024-12-11): »§ 36 Abs 1 ZPO gilt in gleicher Weise gegenüber dem Gericht.« Einordnung: § 36 Abs 1 gilt auch gegenüber dem Gericht; das Modell prüft nur das Verhältnis zum Gegner.
* § 36, OGH **RS0035749** (`ECLI:AT:OGH0002:1976:RS0035749`, 4Ob98/76; 6Ob99/20g; 6Ob46/24v; 2024-12-11): »Der vom Kläger im Revisionsverfahren erklärte Widerruf der Vollmacht seines Vertreters ist mangels Bestellung eines anderen Rechtsanwaltes gemäß § 36 Abs 1 ZPO gegenüber dem Gegner und dem Gericht unwirksam.« Einordnung: Widerruf im Revisionsverfahren ohne neuen Rechtsanwalt ist unwirksam (`wirksamGegenueberGegner` mit Anwaltsprozess).
* § 36, OGH **RS0109541** (`ECLI:AT:OGH0002:1998:RS0109541`, 10ObS85/98t; 10ObS276/98f; 1Ob4/99s; 5Ob234/01z; 2Ob163/07w; 4Ob179/08i; 8ObA53/10t; 4Ob42/11x; 10Ob7/12w; 7Ob178/11v; 6Ob99/20g; 2020-12-17): »Grundsätzlich ist für Rechtsstreitigkeiten, in denen kein absoluter Anwaltszwang herrscht, die Kündigung oder der Widerruf der Vollmacht gegenüber Gericht und Gegenpartei erst mit der Mitteilung an sie wirksam. Wenngleich also im Innenverhältnis das Vollmachtsverhältnis durch Kündigung oder Widerruf im Zeitpunkt der Willenserklärung erlischt, ist der Eintritt der Wirkungen gegenüber Gericht und Gegenpartei von deren Benachrichtigung abhängig. Das Gericht hat, auch wenn ihm auf andere Weise Widerruf oder Kündigung der Vollmacht zur Kenntnis gelangt sind, bis zum Einlangen des Schriftsatzes den bisherigen Bevollmächtigten als voll befugten Parteienvertreter zu behandeln (§ 36 Abs 1 ZPO; EvBl 1976/68; EvBl 1963/451; ZBl 1937/707). Im bezirksgerichtlichen Verfahren könnte der Schriftsatz auch durch gerichtliches Protokoll ersetzt werden, wenn die Partei nicht durch Rechtsanwälte vertreten ist (§ 434 Abs 1 ZPO; EvBl 1964/228). Diese auch in Arbeitsrechtssachen und Sozialrechtssachen geltende Verfahrensbesonderheit ist allerdings ausgeschlossen, wenn die Partei durch eine qualifizierte Person vertreten ist (§§ 39 Abs 2 Z 2, 40 Abs 1 ASGG).« Einordnung: Lesart zu Abs 1 Satz 2 im bezirksgerichtlichen Verfahren (`wirksamNachRechtsprechung`), siehe Spannungen.
* § 36, OGH **RS0035634** (`ECLI:AT:OGH0002:1984:RS0035634`, 1Ob595/84; 9ObA89/93; 9ObA144/98m; 8ObA53/10t; 5Ob85/20s; 2020-06-23): »Auch die von Amts wegen erfolgenden Zustellungen müssen bei Endigung der Prozessvollmacht an den bisherigen Vertreter der Partei vorgenommen werden, bis die Partei dem Gericht die Bestellung eines anderen Rechtsanwaltes angezeigt hat. RG vom 17.06.1942, VIII 28; Veröff: DREvBl 1942/224« Einordnung: von Amts wegen zuzustellende Schriftstücke gehen bis zur Anzeige an den bisherigen Vertreter; nicht modelliert.
* § 37, OGH **RS0035627** (`ECLI:AT:OGH0002:1975:RS0035627`, 1Ob76/75 (1Ob77/75); 5Ob597/76; 5Ob610/76; 7Ob728/80; 6Ob640/81; 5Ob718/81; 5Ob1/82; 3Ob48/83; 7Ob648/84; 2Ob505/85; 8Ob65/84; 9ObA89/93; 5Ob237/09b; 3Ob32/11v; 8Ob132/12p; 6Ob41/24h; 2024-05-15): »Den Mangel der Vollmacht hat das Gericht in jeder Lage des Rechtsstreites von Amts wegen zu berücksichtigen. Die damit vorgeschriebene Prüfung der Vollmacht hat sich allerdings auf den in § 30 ZPO enthaltenen Vollmachtsnachweis zu beschränken. Hiezu gehört auch die Beurteilung, ob die vorliegende Vollmacht nach Inhalt und Form den gesetzlichen Vorschriften entspricht (Neumann 4.Auflage, 516).« Einordnung: Reichweite des § 37 Abs 1: Die Prüfung beschränkt sich auf den Vollmachtsnachweis nach § 30 ZPO (Inhalt und Form der Vollmacht); nicht modelliert.
* § 37, OGH **RS0038754** (`ECLI:AT:OGH0002:1975:RS0038754`, 1Ob76/75 (1Ob77/75); 8Ob555/77; 7Ob728/80; 8Ob65/84; 6Ob59/06d; 10Ob18/21a; 2022-08-18): »Es liegt keine dem Gesetz entsprechende Bevollmächtigung vor, wenn bei einer juristischen Person des öffentlichen Rechtes die vom Gesetz vorgeschriebene, äußere Form der Vollmacht nicht eingehalten wurde.« Einordnung: Formmangel der Vollmacht einer juristischen Person des öffentlichen Rechts ist ein Vollmachtsmangel; nicht modelliert.
* § 37, OGH **RS0035639** (`ECLI:AT:OGH0002:1975:RS0035639`, 1Ob111/75; 1Ob584/83; 3Ob187/01y; 7Ob95/08h; 3Ob32/11v; 7Ob175/21t; 2021-11-24): »Mangelt die Prozessvollmacht, so ist das Verfahren nichtig; diese Nichtigkeit kann durch nachträgliche Genehmigung der vom Nichtbevollmächtigten gesetzten Prozesshandlungen geheilt werden.« Einordnung: Die Nichtigkeit wegen fehlender Vollmacht ist durch nachträgliche Genehmigung heilbar; nicht modelliert.
* § 37, OGH **RS0111661** (`ECLI:AT:OGH0002:1999:RS0111661`, 1Ob4/99s; 1Ob335/99t; 4Ob42/11x; 10Ob7/12w; 2013-01-29): »Die Unterschiede der materiellrechtlichen Wirkungen eines Widerrufs der Prozeßvollmacht einerseits und seiner verfahrensrechtlichen Folgen gemäß § 36 Abs 1 ZPO andererseits können für das Gericht niemals Anlaß sein, einen Vollmachtsmangel gemäß § 37 Abs 1 ZPO von Amtswegen wahrzunehmen.« Einordnung: Ein Widerruf der Vollmacht ist kein Anlass, einen Vollmachtsmangel nach § 37 Abs 1 wahrzunehmen; nicht modelliert.
* § 37, OGH **RS0002413** (`ECLI:AT:OGH0002:1955:RS0002413`, 7Ob547/55; 2Ob692/56; 3Ob199/09z; 2009-09-30): »Die Nichtvorlage einer Vollmacht ist ein Formgebrechen, das iS der auch im Exekutionsverfahren (§ 78 EO) geltenden Bestimmungen der §§ 84, 85 ZPO zu beheben ist, soferne einer solchen Behebung nicht andere zwingende Vorschriften entgegen stehen.« Einordnung: Die Nichtvorlage einer Vollmacht ist ein Formgebrechen (§§ 84, 85 ZPO); nicht modelliert.
* § 37, OGH **RS0048255** (`ECLI:AT:OGH0002:1995:RS0048255`, 8Ob22/95; 10ObS347/99y; 3Ob199/09z; 2009-09-30): »Ist einem - nicht im § 37 Abs 2 ZPO genannten - Schriftsatz eine Vollmacht des als Vertreter bezeichneten Rechtsanwaltes nicht angeschlossen (und beruft er sich nicht gemäß § 30 Abs 2 ZPO auf die erteilte Vollmacht), ist ein Verbesserungsverfahren gemäß den im Konkursverfahren nach § 171 KO sinngemäß anzuwendenden §§ 84 ff ZPO einzuleiten. Dies gilt auch, wenn eine den gesetzlichen Vorschriften nicht entsprechende Vollmacht vorgelegt wurde.« Einordnung: Außerhalb des § 37 Abs 2 ist bei fehlender Vollmacht ein Verbesserungsverfahren einzuleiten; das Modell antwortet dafür `nichtErfasst`.
* § 38, OGH **RS0132954** (`ECLI:AT:OGH0002:2019:RS0132954`, 6Ob160/19a; 2019-09-24): »Schreitet ein Einschreiter eigenmächtig, das heißt ohne Vertretungslegitimation für eine Partei ein und trifft ihn ein Verschulden, dann hat er die mit seinem Einschreiten verbundenen Kosten zu ersetzen.« Einordnung: wer eigenmächtig und schuldhaft ohne Vertretungsbefugnis einschreitet, hat die Kosten zu ersetzen; nicht modelliert.
* § 38, OGH **RS0108950** (`ECLI:AT:OGH0002:1997:RS0108950`, 1Ob362/97k; 3Ob6/99z; 5Ob115/06g; 6Ob280/06d; 4Ob200/07a; 3Ob142/11w; 1Ob82/12h; 2012-05-24): »Kostenentscheidungen der zweiten Instanz sind im Umfang des § 38 Abs 3 ZPO auch dann nicht mittels Revisionsrekurses anfechtbar, wenn die zweite Instanz insoweit erstmals entschieden hat.« Einordnung: Reichweite des § 38 Abs 3 (Anfechtungssperre auch bei erster Entscheidung des Rekursgerichts); der Modell-Satz `abgesondertAnfechtbar` bleibt beim Wortlaut.
* § 38, OGH **RS0120145** (`ECLI:AT:OGH0002:2005:RS0120145`, 9Ob36/05t; 8ObA45/10s; 8ObA44/10v; 2010-07-22): »Die Prozesshandlungen, die ein gemäß § 38 ZPO vorläufig zugelassener Vertreter vornimmt, sind bedingt wirksam. Die Bedingung ist eine aufschiebende: Mit Nachweis der Vollmacht innerhalb der erteilten Frist werden sie rückwirkend gültig. Der Prozessgegner hat anlässlich der vorläufigen Zulassung sofort alle Anträge zu stellen, die im Falle des Erscheinens der Partei zu stellen sind. Läuft daher die Frist ohne Nachweis der erfolgten Bevollmächtigung oder Genehmigung ab, dann tritt Ruhen des Verfahrens ein, ein nachträglicher Antrag auf Eintritt der Versäumungsfolgen ist ausgeschlossen.« Einordnung: Handlungen des vorläufig zugelassenen Vertreters sind aufschiebend bedingt wirksam; bei Fristablauf ohne Nachweis tritt Ruhen ein; nicht modelliert.
* § 38, OGH **RS0035737** (`ECLI:AT:OGH0002:1961:RS0035737`, 5Ob276/61; 1Ob816/82; 2Ob205/08y; 2009-05-20): »Kosten der Vorlage der Vollmacht durch einen gemäß § 38 ZPO zugelassenen Anwalt und gerechtfertigter Vertagungsanträge sind zur zweckentsprechenden Rechtsverfolgung notwendig.« Einordnung: Kosten der Vorlage der Vollmacht gehören zur zweckentsprechenden Rechtsverfolgung (Kostenrecht, siehe `Kosten`); nicht modelliert.
* § 38, OGH **RS0107742** (`ECLI:AT:OGH0002:1997:RS0107742`, 2Ob2020/96i; 1Ob362/97k; 6Ob280/06d; 7Ob9/08m; 2008-03-12): »Wegen der vollkommen gleichen Interessenslage ist es geboten, § 38 Abs 2 ZPO (analog) auf alle Fälle anzuwenden, in denen das Verfahren ausschließlich wegen mangelnder Bevollmächtigung für nichtig erklärt wird. In all diesen Fällen hat der Prozessgegner gegenüber dem ohne Vollmacht Handelnden Anspruch auf Ersatz seiner Kosten und Schäden, die durch das vollmachtslose Einschreiten entstanden sind. Danach steht einem Prozessgegner ein Verfahren zur Geltendmachung seiner Kosten und Schäden offen. Es handelt sich dabei um ein Kostenersatzverfahren im Rahmen eines Zivilprozesses, das keine weitere abgesonderte Klagsführung gestattet.« Einordnung: analoge Anwendung des § 38 Abs 2 (Kostenersatz) auf alle Nichtigerklärungen wegen mangelnder Bevollmächtigung, siehe Spannungen.
* § 38, OGH **RS0123410** (`ECLI:AT:OGH0002:2008:RS0123410`, 7Ob9/08m; 2008-03-12): »Für die in § 37 Abs 1 MRG genannten außerstreitigen Mietrechtsverfahren ist § 38 ZPO sinngemäß anzuwenden.« Einordnung: sinngemäße Anwendung im außerstreitigen Mietrechtsverfahren; außerhalb des Modells.
* § 39, OGH **RS0111777** (`ECLI:AT:OGH0002:1999:RS0111777`, 1Ob373/98d; 9ObA297/00t (9ObA298/00i); 9ObA249/01k; 10ObS371/01h; 7Ob161/06m; 1Ob47/07d; 3Ob22/07t; 2Ob112/10z; 5Ob132/12s; 3Ob60/13i; 7Ob18/13t; 5Ob46/14x (5Ob41/15p); 5Ob185/15i; 6Ob6/16z; 6Ob66/17z; 1Ob119/17g; 1Ob213/17f; 10ObS37/23y; 1Ob101/24w; 2024-07-24): »Grobes Verschulden des Vertreters und dessen Hilfskräfte bei Versäumung befristeter Prozesshandlungen ist im Wiedereinsetzungsverfahren der Partei zuzurechnen.« Einordnung: § 39: grobes Verschulden des Vertreters ist im Wiedereinsetzungsverfahren der Partei zuzurechnen; nicht modelliert.

## Spannungen

### Die Anzeige der Aufhebung der Vollmacht: Schriftsatz nach dem Wortlaut, nach RS0109541 im bezirksgerichtlichen Verfahren auch Protokoll
**Art:** Höchstgericht

**Wortlaut:** § 36 Abs 1 Satz 2 ZPO: „Diese Anzeige hat durch Zustellung eines Schriftsatzes zu geschehen.“ (`NOR12020167`)

**Rechtsprechung:** OGH RS0109541: »Im bezirksgerichtlichen Verfahren könnte der Schriftsatz auch durch gerichtliches Protokoll ersetzt werden, wenn die Partei nicht durch Rechtsanwälte vertreten ist (§ 434 Abs 1 ZPO; EvBl 1964/228).«

**Modell:** `wirksamNachWortlaut` verlangt den Schriftsatz, `wirksamNachRechtsprechung` lässt das Protokoll im bezirksgerichtlichen Verfahren ohne Anwalt zu; `wirksamGegenueberGegner` ist bei Anzeige durch Protokoll `offen` (`wirksamkeit_beispiele`, `lesarten_gehen_bei_protokoll_auseinander`). Der Satz des Rechtssatzes steht im Konjunktiv („könnte“); das Modell führt ihn als Lesart, nicht als Ausspruch, und beschränkt ihn auf Verfahren ohne Anwaltsprozess.

### Kostenersatz bei Nichtigerklärung wegen fehlender Vollmacht: § 38 Abs 2 Satz 2 nur für die einstweilige Zulassung, nach RS0107742 analog für alle Fälle
**Art:** Analogie

**Wortlaut:** § 38 Abs 2 Satz 2 ZPO: „Nach fruchtlosem Ablauf der Frist ist ohne Rücksicht auf jenes Einschreiten vorzugehen; der Gegner hat Anspruch auf Ersatz der durch die einstweilige Zulassung verursachten Kosten und Schäden.“ (`NOR12020169`)

**Rechtsprechung:** OGH RS0107742: »Wegen der vollkommen gleichen Interessenslage ist es geboten, § 38 Abs 2 ZPO (analog) auf alle Fälle anzuwenden, in denen das Verfahren ausschließlich wegen mangelnder Bevollmächtigung für nichtig erklärt wird.«

**Modell:** `kostenersatzAnspruchGegner` bildet nur den Fall der einstweiligen Zulassung ab; die analoge Ausdehnung ist nicht modelliert.

**Wortlautfragen:**

* **Ob § 126 Abs 2 auf die vierzehn Tage des § 36 Abs 2 anzuwenden ist:** Der Absatz sagt „bleibt der Bevollmächtigte noch durch vierzehn Tage berechtigt und verpflichtet“; das ist ein Zeitraum, vor dessen Ablauf nichts „vorzunehmen“ ist. Das Modell rechnet beide Lesarten (`endeBefugnisNachKuendigung`, `Ende.offen`) und lässt die Befugnis dazwischen offen.
* **Wann der Bevollmächtigte „innezuhalten“ hat (§ 38 Abs 2 Satz 1):** Der Wortlaut nennt „bis zum Ablaufe der hiefür bestimmten Frist“; das Modell hält bis zum Ablauf inne (`mussInnehalten`), auch wenn der Nachweis früher erbracht wurde. Ob das Gericht nach rechtzeitigem Nachweis sofort entscheiden darf, sagt der Text nicht.

## Befunde

* **Handlungen des Bevollmächtigten wirken wie die der Partei, tatsächliche Erklärungen nur bis zum sofortigen Widerruf (`wirkung34`):** Die Ausnahme in Satz 2 trifft nur Geständnisse und andere tatsächliche Erklärungen; Prozesshandlungen ohne Vollmacht regelt § 34 nicht (`ohne_vollmacht_nicht_geregelt`).
* **Die Vollmacht überlebt Tod, Prozessunfähigkeit und Vertreterwechsel (`vollmachtBleibtBestehen`), ist aber von den Nachfolgern jederzeit widerrufbar (`kannJederzeitWiderrufen`):** Für andere Ereignisse und andere Personen antwortet das Modell `none`, nicht `false`.
* **Im Anwaltsprozess wirkt die Aufhebung gegenüber dem Gegner erst mit der Anzeige eines neuen Rechtsanwalts (`anzeige_inhalt_je_nach_prozess`, `wirksamkeit_beispiele`):** Anzeige des bloßen Erlöschens genügt dort nicht.
* **Die vierzehn Tage nach der Kündigung sind beidseitig geprüft (`befugnis_nach_kuendigung_beispiele`):** Fällt das rechnerische Ende auf einen freien Tag, ist die Befugnis am letzten rechnerischen Tag `ja`, am verschobenen offen und danach nein.
* **Zurückweisung der Klage ohne Anwaltsnachweis erst nach Fristablauf (`erledigung37_beispiele`):** Am letzten Tag der Frist kann der Anwalt noch bestellt werden, am Tag danach ist zurückzuweisen; die Frist ist nicht verlängerbar (`frist_nicht_verlaengerbar`).
* **Einstweilige Zulassung (`zulassung_moeglich_beispiele`, `abs2_grenzen`):** Ohne Dringlichkeit oder bei nachweisbarer Vollmacht scheidet § 38 aus; der Anspruch des Gegners auf Ersatz entsteht nach dem Text mit dem fruchtlosen Fristablauf, sonst bleibt er offen. Beschlüsse nach Abs 1 und 2 sind nicht abgesondert anfechtbar; für den Ersatzbeschluss sagt Abs 3 nichts über die Anfechtbarkeit (`abs3_beispiele`).

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Zeitpunkte sind Tage seit einem Bezugstag (`AVG.Fristen.Tag`); der Ereignistag zählt nicht mit (§ 125 Abs 1). Feiertage kommen aus dem Beispielkalender `Grundlagen.Fristende.kalender2026` (Jahre 2026 und 2027).
* Das „insoweit“ in § 34 Satz 2 ist ganz oder gar nicht abgebildet (`wirkung34`).
* Der letzte Tag der nach § 37 Abs 2 vom Vorsitzenden bestimmten Frist und der Tag des Nachweises im Fall des § 38 Abs 2 sind Eingaben; der Nachweis liegt nicht nach dem Tag der Entscheidung.
* „Dringlich“ (§ 38 Abs 1) ist eine Wertung des Gerichts und Eingabe, die Voreinstellung gibt es nicht.

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 85 Mutanten, 77 gültig, 74 getötet, 3 überlebt, 8 ungültig. Die Überlebenden sind gleichwertig: (1) `tagesfristEnde` setzt den Karfreitag-Schalter von `Regel.zpo126.verschiebe` auf `true` (er wirkt bei § 126 ZPO nicht; `tagesfristEnde_ist_zpo126_ende` beweist, dass das Ende davon unabhängig ist); (2) `endeBefugnisNachKuendigung` vertauscht Ereignis und Tage (gleiche Summe); (3) `fristEndeNachVerlaengerung` ändert `max` zu `min` in einem Zweig, der wegen `fristVerlaengerbar37 = false` nie erreicht wird. Ohne brechenden Mutanten sind `zustellung_der_anzeige_wie_paragraph25` und `partei_regel_beispiele`, weil `zustellungDerAnzeige` (reiner Verweis, eine Konstante) und `parteiregelGiltFuerBevollmaechtigte` keinen gültigen Mutanten haben; Handmutanten dazu sind getötet. `zulassungMoeglich` und `kostenersatzAnspruchGegner` (jetzt `Ausgang`) sind von den Sätzen `zulassung_moeglich_beispiele` und `abs2_grenzen` gebunden.

## Nicht modelliert

* Die Zustellungsregeln des § 25 selbst (Senatsbeschluss, Schriftsätze der §§ 18, 21, 22) stehen in `Auktorbenennung`; hier ist nur der Verweis des § 36 Abs 1 als `zustellungDerAnzeige` geführt.
* Rechtsprechung zu Zustellungen an mehrere Bevollmächtigte, zur Heilung und zur Vollmachtsform (Gemeinden, juristische Personen): nur zitiert (siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 39 ZPO, OGH RS0109541, RS0107742 (Bevollmächtigte: Wirkung der Handlungen, Erlöschen, Anzeige, Vollmachtsmangel; Fristbausteine nach § 125, § 126 ZPO) | `wirksamkeit_beispiele`, `lesarten_gehen_bei_protokoll_auseinander`

namespace AustrianLawLean.ZPO.Bevollmaechtigte34

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Fristbausteine (§§ 125, 126 ZPO), von den späteren Modulen dieses Pakets mitverwendet -/

/-- Das Ende einer nach Tagen bestimmten Frist nach den vorhandenen Bausteinen: Der Ereignistag zählt nicht mit
(§ 125 Abs 1), das rechnerische Ende ist `ereignis + tage`; fällt es auf einen Samstag, Sonntag, Feiertag oder
Karfreitag, ist der nächste andere Tag der letzte Tag (§ 126 Abs 2, `Regel.zpo126`). Die Verschiebung gilt nur für
Fristen, bis zu deren Ende etwas vorzunehmen ist, nicht für Rückwärts- oder Höchstfristen. -/
def tagesfristEnde (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Tag :=
  Regel.zpo126.verschiebe k false (ereignis + tage)

/-- Das rechnerische Ende einer Tagesfrist ohne Verschiebung (§ 125 Abs 1). -/
def tagesfristRechnerisch (ereignis : Tag) (tage : Nat) : Tag := ereignis + tage

/-- Das Ende einer Tagesfrist, wenn offen ist, ob § 126 Abs 2 ZPO auf sie angewendet wird: ein bestimmter letzter Tag,
wenn beide Lesarten übereinstimmen, sonst `offen` zwischen dem rechnerischen Ende und dem verschobenen. -/
def tagesfristEndeOffen (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Ende :=
  Ende.aus (tagesfristRechnerisch ereignis tage) (tagesfristEnde k ereignis tage)

/-- Der Baustein ist kein eigenes Fristrecht: `tagesfristEnde` ist das Ende, das `Grundlagen.Fristende` für `Regel.zpo126` liefert. Bei
`Regel.zpo126` hat der Karfreitag-Schalter keine Wirkung, deshalb steht das Ende auch bei offener Notifikation fest (`.am`). -/
theorem tagesfristEnde_ist_zpo126_ende (k : Fristkalender) (e n : Tag) :
    Regel.zpo126.ende k (e + n) = .am (tagesfristEnde k e n) := by
  have hf : Regel.zpo126.frei k true = Regel.zpo126.frei k false := rfl
  unfold Regel.ende tagesfristEnde
  cases h : k.karfreitagNotifiziert <;> simp [Regel.verschiebe, hf, Ende.aus]

/-! ## § 34: Wirkung der Prozesshandlungen des Bevollmächtigten -/

/-- Eine Prozesshandlung, die ein Bevollmächtigter für die Partei vornimmt (alle Felder Pflichtfelder). -/
structure Handlung34 where
  /-- Der Bevollmächtigte handelt auf Grund einer Prozessvollmacht. -/
  aufGrundProzessvollmacht : Bool
  /-- Die Handlung ist ein Geständnis oder eine andere tatsächliche Erklärung. -/
  tatsaechlicheErklaerung : Bool
  /-- Die Partei ist mit dem Bevollmächtigten erschienen. -/
  parteiMiterschienen : Bool
  /-- Die Partei hat die Erklärung sofort widerrufen oder berichtigt (wirkt nur, wenn sie miterschienen ist). -/
  sofortWiderrufenOderBerichtigt : Bool
  deriving DecidableEq, Repr

/-- Wirkung einer Handlung im Verhältnis zur Gegenpartei. -/
inductive Wirkung34 where
  /-- Dieselbe Wirkung, als wäre die Handlung von der Partei selbst vorgenommen worden. -/
  | wieParteiSelbst
  /-- Eine tatsächliche Erklärung wirkt nicht, soweit sie von der miterschienenen Partei sofort widerrufen oder
  berichtigt wurde. -/
  | durchWiderrufBeseitigt
  /-- Keine Handlung auf Grund einer Prozessvollmacht: § 34 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 34:** Handlungen des Bevollmächtigten haben im Verhältnis zur Gegenpartei dieselbe Wirkung wie solche der Partei
(Satz 1); Geständnisse und andere tatsächliche Erklärungen aber nur insoweit, als die miterschienene Partei sie nicht
sofort widerruft oder berichtigt (Satz 2). Eine Erklärung ohne Miterscheinen der Partei kann nicht widerrufen werden
und wirkt daher (Annahme: ganz oder gar nicht, der Teilumfang des „insoweit“ ist nicht abgebildet).
@key p34/t1/satz1
@key p34/t1/satz2 -/
def wirkung34 (h : Handlung34) : Wirkung34 :=
  if !h.aufGrundProzessvollmacht then .nichtGeregelt
  else if h.tatsaechlicheErklaerung && h.parteiMiterschienen && h.sofortWiderrufenOderBerichtigt then .durchWiderrufBeseitigt
  else .wieParteiSelbst

/-! ## § 35: Fortbestand der Prozessvollmacht -/

/-- Ereignisse auf Seiten des Vollmachtgebers. -/
inductive Ereignis35 where
  /-- Tod des Vollmachtgebers. -/
  | tod
  /-- Veränderung in Betreff seiner Prozessfähigkeit. -/
  | verlustOderAenderungProzessfaehigkeit
  /-- Veränderung in Betreff seiner gesetzlichen Vertretung. -/
  | aenderungGesetzlicheVertretung
  /-- Jedes andere Ereignis (der Text sagt dazu nichts). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1:** Die Prozessvollmacht wird weder durch den Tod noch durch eine Veränderung der Prozessfähigkeit oder der
gesetzlichen Vertretung aufgehoben (`some true`: bleibt bestehen). Zu anderen Ereignissen sagt der Satz nichts (`none`);
aus dem Satz folgt weder ihr Erlöschen noch ihr Fortbestand.
@key p35/abs1 -/
def vollmachtBleibtBestehen : Ereignis35 → Option Bool
  | .tod => some true
  | .verlustOderAenderungProzessfaehigkeit => some true
  | .aenderungGesetzlicheVertretung => some true
  | .sonstiges => none

/-- Wer die fortbestehende Prozessvollmacht widerrufen kann. -/
inductive Widerrufender where
  /-- Der Rechtsnachfolger des Vollmachtgebers. -/
  | rechtsnachfolger
  /-- Der für die prozessunfähig gewordene Partei bestellte gesetzliche Vertreter. -/
  | vertreterDerProzessunfaehigGewordenen
  /-- Der an die Stelle des bisherigen gesetzlichen Vertreters neu eintretende gesetzliche Vertreter. -/
  | neuerGesetzlicherVertreter
  /-- Jede andere Person (Abs 2 sagt dazu nichts). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 35 Abs 2:** Die drei genannten Personen können die Prozessvollmacht jederzeit widerrufen (`some true`); für andere
Personen trifft der Satz keine Aussage (`none`).
@key p35/abs2 -/
def kannJederzeitWiderrufen : Widerrufender → Option Bool
  | .rechtsnachfolger => some true
  | .vertreterDerProzessunfaehigGewordenen => some true
  | .neuerGesetzlicherVertreter => some true
  | .sonstiger => none

/-! ## § 36: Aufhebung der Vollmacht gegenüber dem Gegner -/

/-- Wie die Aufhebung dem Gegner angezeigt wurde. -/
inductive Anzeigeform where
  /-- Durch Zustellung eines Schriftsatzes (Abs 1 Satz 2). -/
  | schriftsatzZugestellt
  /-- Durch gerichtliches Protokoll (nur nach der Rechtsprechung RS0109541 im bezirksgerichtlichen Verfahren statt
  des Schriftsatzes). -/
  | gerichtlichesProtokoll
  /-- Auf andere Weise (etwa mündlich außerhalb des Protokolls). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Aufhebung einer Vollmacht durch Widerruf oder Kündigung und ihre Anzeige gegenüber dem Gegner. -/
structure Aufhebung36 where
  /-- Eine Rechtssache, in der die Vertretung durch Rechtsanwälte geboten ist. -/
  anwaltsprozess : Bool
  /-- Dem Gegner wurde das Erlöschen der Vollmacht von der Partei angezeigt. -/
  erloschenAngezeigt : Bool
  /-- Dem Gegner wurde die Bestellung eines anderen Rechtsanwalts von der Partei angezeigt. -/
  neuerAnwaltAngezeigt : Bool
  /-- Wie die Anzeige erfolgte. -/
  form : Anzeigeform
  deriving DecidableEq, Repr

/-- **§ 36 Abs 1 Satz 1:** Inhalt der Anzeige: im Anwaltsprozess die Bestellung eines anderen Rechtsanwalts, sonst das
Erlöschen der Vollmacht.
@key p36/abs1/satz1 -/
def anzeigeInhaltErfuellt (a : Aufhebung36) : Bool :=
  if a.anwaltsprozess then a.neuerAnwaltAngezeigt else a.erloschenAngezeigt

/-- **§ 36 Abs 1 Satz 1 und 2 nach dem Wortlaut:** Die Aufhebung wirkt gegenüber dem Gegner erst, wenn der Inhalt der Anzeige
erfüllt ist und sie durch Zustellung eines Schriftsatzes geschah.
@key p36/abs1/satz2 -/
def wirksamNachWortlaut (a : Aufhebung36) : Bool :=
  anzeigeInhaltErfuellt a && decide (a.form = .schriftsatzZugestellt)

/-- **Lesart nach RS0109541:** Im bezirksgerichtlichen Verfahren, in dem die Partei nicht durch Rechtsanwälte vertreten ist, kann
das gerichtliche Protokoll den Schriftsatz ersetzen. `bezirksgerichtlichOhneAnwalt` ist diese Eigenschaft des Verfahrens. -/
def wirksamNachRechtsprechung (bezirksgerichtlichOhneAnwalt : Bool) (a : Aufhebung36) : Bool :=
  anzeigeInhaltErfuellt a &&
    (decide (a.form = .schriftsatzZugestellt) || (decide (a.form = .gerichtlichesProtokoll) && bezirksgerichtlichOhneAnwalt))

/-- **Wirksamkeit der Aufhebung gegenüber dem Gegner** (§ 36 Abs 1): `ja` und `nein`, wenn Wortlaut und Rechtsprechungslesart
übereinstimmen, `offen` dazwischen (Anzeige durch Protokoll).
@key p36/abs1/satz2 -/
def wirksamGegenueberGegner (bezirksgerichtlichOhneAnwalt : Bool) (a : Aufhebung36) : Wertung :=
  if wirksamNachWortlaut a = wirksamNachRechtsprechung bezirksgerichtlichOhneAnwalt a then
    Wertung.ofBool (wirksamNachWortlaut a)
  else .offen

/-- **§ 36 Abs 1 Satz 3 und 4:** „In Bezug auf diese Zustellung gilt die Vorschrift des §. 25.“ (im RIS durch den Punkt nach „§“ in zwei Sätze
geteilt). Für die Zustellung des Schriftsatzes der Anzeige verfügt der Vorsitzende die Zustellung ohne vorgängige Beschlussfassung des
Senates (`besteht`), wie § 25 es für die in den §§ 18, 21 und 22 bezeichneten Schriftsätze sagt (`Auktorbenennung.vorsitzenderVerfuegtZustellung`). Die Anzeige ist keiner der in den §§ 18, 21, 22 bezeichneten Schriftsätze; der Verweis
erstreckt § 25 auf ihre Zustellung. Die Definition ist eine Konstante ohne Eingabe, weil der Satz nur verweist.
@key p36/abs1/satz3
@key p36/abs1/satz4 -/
def zustellungDerAnzeige : Ausgang := .besteht

/-- Der Verweis des § 36 Abs 1 auf § 25 führt zu demselben Ausgang wie die Zustellung der Schriftsätze, die § 25 nennt. -/
theorem zustellung_der_anzeige_wie_paragraph25 :
    zustellungDerAnzeige = Auktorbenennung.vorsitzenderVerfuegtZustellung .auktorAufforderung ∧
    zustellungDerAnzeige = Auktorbenennung.vorsitzenderVerfuegtZustellung .nebenintervention := by decide

/-- **§ 36 Abs 2:** Das Ende der vierzehn Tage, die der Bevollmächtigte nach der Kündigung noch berechtigt und verpflichtet ist.
Ob § 126 Abs 2 auf diesen Zeitraum angewendet wird (er ist keine Frist, in der eine Handlung vorzunehmen ist), sagt der Text nicht;
beide Lesarten werden gerechnet.
@key p36/abs2 -/
def endeBefugnisNachKuendigung (k : Fristkalender) (kuendigung : Tag) : Ende :=
  tagesfristEndeOffen k kuendigung 14

/-- Ist der Bevollmächtigte nach § 36 Abs 2 (Innenverhältnis; das Außenverhältnis zum Gegner regelt `wirksamGegenueberGegner`, Abs 1) am
Tag `heute` (nicht vor der Kündigung) noch berechtigt und verpflichtet zu handeln? `nein` nach dem vierzehnten Tag sagt nur, dass Abs 2
ihn nicht mehr berechtigt; die Wirksamkeit gegenüber dem Gegner bleibt bis zur Anzeige davon unberührt. Die Befugnis besteht nur, soweit es nötig ist, um den Vollmachtgeber vor Rechtsnachteilen zu schützen (Wertung). -/
def befugtNachKuendigung (k : Fristkalender) (kuendigung heute : Tag) (zumSchutzNoetig : Wertung) : Wertung :=
  Wertung.und ((endeBefugnisNachKuendigung k kuendigung).rechtzeitig heute) zumSchutzNoetig

/-! ## § 37: Mangel der Vollmacht -/

/-- Lagen des Rechtsstreits. -/
inductive Lage where
  | ersteInstanz
  | berufungsverfahren
  | revisionsverfahren
  | rekursverfahren
  deriving DecidableEq, Repr

/-- **§ 37 Abs 1:** Das Gericht berücksichtigt den Mangel der Vollmacht in jeder Lage des Rechtsstreits von Amts wegen.
@key p37/abs1 -/
def vollmachtsmangelAmtswegig (_ : Lage) : Bool := true

/-- Art des überreichten Schriftsatzes. -/
inductive Schriftsatzart where
  | klage
  | klagebeantwortung
  | sonstiger
  deriving DecidableEq, Repr

/-- Ein im Anwaltsprozess überreichter Schriftsatz und der Stand der Frist (alle Felder Pflichtfelder). -/
structure Eingabe37 where
  /-- Anwaltsprozess. -/
  anwaltsprozess : Bool
  /-- Art des Schriftsatzes. -/
  art : Schriftsatzart
  /-- Der Schriftsatz enthält den Nachweis der Bestellung eines Rechtsanwalts. -/
  nachweisEnthalten : Bool
  /-- Letzter Tag der vom Vorsitzenden bestimmten Frist (`none`: noch keine Frist bestimmt). -/
  fristEnde : Option Tag
  /-- Tag, an dem die Partei einen Rechtsanwalt bestellt und dem Gericht namhaft gemacht hat (`none`: noch nicht). -/
  anwaltNamhaftGemachtAm : Option Tag
  deriving DecidableEq, Repr

/-- Erledigung nach Abs 2. -/
inductive Erledigung37 where
  /-- Abs 2 erfasst den Schriftsatz nicht (kein Anwaltsprozess oder weder Klage noch Klagebeantwortung). -/
  | nichtErfasst
  /-- Der Nachweis ist im Schriftsatz enthalten. -/
  | nachweisVorhanden
  /-- Der Nachweis fehlt: der Vorsitzende bestimmt eine Frist oder sie läuft noch. -/
  | fristZuSetzenOderLaeuft
  /-- Der Anwalt wurde nicht später als zum Ende der Frist bestellt und namhaft gemacht. -/
  | anwaltRechtzeitigBestellt
  /-- Der Schriftsatz ist zurückzuweisen. -/
  | zurueckzuweisen
  deriving DecidableEq, Repr

/-- **§ 37 Abs 2 Satz 1:** Klage- und Klagebeantwortungsschriften ohne Nachweis der Bestellung eines Rechtsanwalts sind
zurückzuweisen, wenn die Partei nicht innerhalb der vom Vorsitzenden bestimmten Frist einen Rechtsanwalt bestellt und namhaft macht.
`heute` ist der Tag der Entscheidung.
@key p37/abs2/satz1 -/
def erledigung37 (heute : Tag) (e : Eingabe37) : Erledigung37 :=
  if !(e.anwaltsprozess && decide (e.art ≠ .sonstiger)) then .nichtErfasst
  else if e.nachweisEnthalten then .nachweisVorhanden
  else match e.anwaltNamhaftGemachtAm, e.fristEnde with
    | some b, some f => if b ≤ f then .anwaltRechtzeitigBestellt else .zurueckzuweisen
    | some _, none => .anwaltRechtzeitigBestellt
    | none, some f => if heute ≤ f then .fristZuSetzenOderLaeuft else .zurueckzuweisen
    | none, none => .fristZuSetzenOderLaeuft

/-- **§ 37 Abs 2 Satz 2:** Eine Verlängerung dieser Frist ist nicht zulässig.
@key p37/abs2/satz2 -/
def fristVerlaengerbar37 : Bool := false

/-- Das späteste Ende der Frist nach einer Verlängerung: wegen Satz 2 immer das ursprüngliche. -/
def fristEndeNachVerlaengerung (urspruenglich beantragt : Tag) : Tag :=
  if fristVerlaengerbar37 then max urspruenglich beantragt else urspruenglich

/-! ## § 38: Einstweilige Zulassung ohne Nachweis der Vollmacht -/

/-- Art der einstweiligen Zulassung nach dem Ermessen des Gerichts. -/
inductive Zulassung where
  | mitSicherheitsleistung
  | ohneSicherheitsleistung
  deriving DecidableEq, Repr

/-- **§ 38 Abs 1:** Wer ohne Nachweis der Bevollmächtigung für eine Partei dringliche Prozesshandlungen vornehmen will, kann
einstweilen zugelassen werden, wenn die Bevollmächtigung nicht nachweisbar ist und die Handlung dringlich ist (Wertung des
Gerichts, unbestimmter Begriff). Ist die Bevollmächtigung nachweisbar oder die Handlung nicht dringlich, trifft § 38 Abs 1 keine Aussage
(`nichtGeregelt`; kein Verbot); ob und wie das Gericht zulässt (mit oder ohne Sicherheit für Kosten und Schäden), steht in seinem
Ermessen (`Zulassung`).
@key p38/abs1 -/
def zulassungMoeglich (bevollmaechtigungNachweisbar : Bool) (dringlich : Wertung) : Ausgang :=
  if bevollmaechtigungNachweisbar then .nichtGeregelt else Ausgang.ausWertung dringlich

/-- Ob die Zulassung eine Sicherheit für Kosten und Schäden verlangt. -/
def sicherheitVerlangt : Zulassung → Bool
  | .mitSicherheitsleistung => true
  | .ohneSicherheitsleistung => false

/-- Der Nachweis der Vollmacht oder die Genehmigung der Partei wurde innerhalb der gesetzten Frist beigebracht. -/
def nachweisRechtzeitig (fristEnde : Tag) : Option Tag → Bool
  | some n => decide (n ≤ fristEnde)
  | none => false

/-- **§ 38 Abs 2 Satz 1:** Das Gericht hat bis zum Ablauf der gesetzten Frist mit der Entscheidung oder Verfügung innezuhalten.
@key p38/abs2/satz1 -/
def mussInnehalten (fristEnde heute : Tag) : Bool := decide (heute ≤ fristEnde)

/-- **§ 38 Abs 2 Satz 2 erster Teil:** Nach fruchtlosem Ablauf der Frist ist ohne Rücksicht auf das Einschreiten vorzugehen
(die Frist ist abgelaufen und der Nachweis nicht rechtzeitig beigebracht).
@key p38/abs2/satz2 -/
def vorzugehenOhneRuecksicht (fristEnde heute : Tag) (nachweisAm : Option Tag) : Bool :=
  decide (fristEnde < heute) && !nachweisRechtzeitig fristEnde nachweisAm

/-- **§ 38 Abs 2 Satz 2 zweiter Teil:** Der Gegner hat Anspruch auf Ersatz der durch die einstweilige Zulassung verursachten
Kosten und Schäden. Der Satz knüpft den Anspruch an den fruchtlosen Ablauf (`besteht`); für den Fall des rechtzeitigen Nachweises sagt er
nichts (`nichtGeregelt`), weder dass der Anspruch entfällt noch dass er besteht. -/
def kostenersatzAnspruchGegner (fristEnde heute : Tag) (nachweisAm : Option Tag) : Ausgang :=
  if vorzugehenOhneRuecksicht fristEnde heute nachweisAm then .besteht else .nichtGeregelt

/-- Beschlüsse nach § 38. -/
inductive Beschluss38 where
  /-- Zulassung oder Anordnung der Vorlage nach Abs 1 und 2. -/
  | zulassungOderAnordnung
  /-- Beschluss über den Ersatz der Kosten und Schäden. -/
  | ersatzKostenUndSchaeden
  deriving DecidableEq, Repr

/-- **§ 38 Abs 3:** Mit Ausnahme des Beschlusses über den Ersatz der Kosten und Schäden sind die Beschlüsse durch ein
abgesondertes Rechtsmittel nicht anfechtbar (`some false`). Für den Ersatzbeschluss nimmt Abs 3 nur die Sperre zurück; ob und wie
er anfechtbar ist, regelt der Absatz nicht (`none`).
@key p38/abs3 -/
def abgesondertAnfechtbar : Beschluss38 → Option Bool
  | .zulassungOderAnordnung => some false
  | .ersatzKostenUndSchaeden => none

/-! ## § 39: Bestimmungen über die Parteien gelten auch für Bevollmächtigte -/

/-- **§ 39:** Soweit das Gesetz nicht unterscheidet, gelten die Bestimmungen über die Parteien auch für die Bevollmächtigten.
Ob eine Bestimmung zwischen Partei und Bevollmächtigtem unterscheidet, ist Auslegungsfrage (Wertung). Unterscheidet das Gesetz, sagt § 39
nichts (`nichtGeregelt`, kein Umkehrschluss), wie bei § 5 (`Prozessfaehigkeit.giltAuchFuerVertreter`).
@key p39/t1 -/
def parteiregelGiltFuerBevollmaechtigte (gesetzUnterscheidet : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.nicht gesetzUnterscheidet)

/-! ## Sätze -/

/-- § 34 Satz 1: Eine Handlung auf Grund einer Prozessvollmacht, die keine tatsächliche Erklärung ist, wirkt wie die der Partei,
auch wenn die Partei etwas widerruft. -/
theorem handlung_wirkt_wie_partei (w : Bool) :
    wirkung34 ⟨true, false, true, w⟩ = .wieParteiSelbst := by
  cases w <;> rfl

/-- § 34 Satz 2: Das sofortige Widerrufen oder Berichtigen durch die miterschienene Partei nimmt der tatsächlichen Erklärung die
Wirkung, ohne Widerruf bleibt sie wirksam. -/
theorem widerruf_nur_bei_tatsaechlicher_erklaerung :
    wirkung34 ⟨true, true, true, true⟩ = .durchWiderrufBeseitigt ∧
    wirkung34 ⟨true, true, true, false⟩ = .wieParteiSelbst ∧
    wirkung34 ⟨true, false, true, true⟩ = .wieParteiSelbst ∧
    wirkung34 ⟨true, true, false, true⟩ = .wieParteiSelbst := by decide

/-- § 34: Ohne Prozessvollmacht trifft die Bestimmung nichts, auch wenn widerrufen wird. -/
theorem ohne_vollmacht_nicht_geregelt (t m w : Bool) : wirkung34 ⟨false, t, m, w⟩ = .nichtGeregelt := by
  simp [wirkung34]

/-- § 35 Abs 1: Tod, Verlust der Prozessfähigkeit und Wechsel des gesetzlichen Vertreters heben die Vollmacht nicht auf; für
andere Ereignisse schweigt der Text. -/
theorem vollmacht_bleibt_beispiele :
    vollmachtBleibtBestehen .tod = some true ∧
    vollmachtBleibtBestehen .verlustOderAenderungProzessfaehigkeit = some true ∧
    vollmachtBleibtBestehen .aenderungGesetzlicheVertretung = some true ∧
    vollmachtBleibtBestehen .sonstiges = none := by decide

/-- § 35 Abs 2: Widerruf nur durch die drei genannten Personen als Aussage; andere nicht entschieden. -/
theorem widerruf_beispiele :
    kannJederzeitWiderrufen .rechtsnachfolger = some true ∧
    kannJederzeitWiderrufen .vertreterDerProzessunfaehigGewordenen = some true ∧
    kannJederzeitWiderrufen .neuerGesetzlicherVertreter = some true ∧
    kannJederzeitWiderrufen .sonstiger = none := by decide

/-- § 36 Abs 1: Im Anwaltsprozess genügt die Anzeige des Erlöschens allein nicht, es muss ein neuer Rechtsanwalt angezeigt werden;
außerhalb genügt das Erlöschen. -/
theorem anzeige_inhalt_je_nach_prozess :
    anzeigeInhaltErfuellt ⟨true, true, false, .schriftsatzZugestellt⟩ = false ∧
    anzeigeInhaltErfuellt ⟨true, false, true, .schriftsatzZugestellt⟩ = true ∧
    anzeigeInhaltErfuellt ⟨false, true, false, .schriftsatzZugestellt⟩ = true ∧
    anzeigeInhaltErfuellt ⟨false, false, true, .schriftsatzZugestellt⟩ = false := by decide

/-- § 36 Abs 1: Die drei Ausgänge der Wirksamkeit: Schriftsatz mit neuem Anwalt `ja`; Erlöschen allein im Anwaltsprozess `nein`;
Protokoll im Verfahren ohne Anwalt `offen` (Wortlaut gegen Rechtsprechung); Protokoll im Anwaltsprozess `nein`. -/
theorem wirksamkeit_beispiele :
    wirksamGegenueberGegner true ⟨true, false, true, .schriftsatzZugestellt⟩ = .ja ∧
    wirksamGegenueberGegner true ⟨true, true, false, .schriftsatzZugestellt⟩ = .nein ∧
    wirksamGegenueberGegner true ⟨false, true, false, .gerichtlichesProtokoll⟩ = .offen ∧
    wirksamGegenueberGegner false ⟨false, true, false, .gerichtlichesProtokoll⟩ = .nein ∧
    wirksamGegenueberGegner true ⟨false, true, false, .andere⟩ = .nein := by decide

/-- § 36 Abs 1: Wortlaut und Rechtsprechungslesart gehen nur bei der Anzeige durch Protokoll auseinander. -/
theorem lesarten_gehen_bei_protokoll_auseinander :
    wirksamNachWortlaut ⟨false, true, false, .gerichtlichesProtokoll⟩ = false ∧
    wirksamNachRechtsprechung true ⟨false, true, false, .gerichtlichesProtokoll⟩ = true := by decide

/-- § 36 Abs 1: Ein zugestellter Schriftsatz mit dem Inhalt der Anzeige wirkt in beiden Lesarten. -/
theorem schriftsatz_wirkt_in_beiden_lesarten (b : Bool) (a : Aufhebung36) (h : a.form = .schriftsatzZugestellt)
    (hi : anzeigeInhaltErfuellt a = true) :
    wirksamNachWortlaut a = true ∧ wirksamNachRechtsprechung b a = true := by
  simp [wirksamNachWortlaut, wirksamNachRechtsprechung, h, hi]

/-- § 36 Abs 2, beidseitig: Kündigung am Sonntag, 20. 12. 2026. Das rechnerische Ende ist Sonntag, 3. 1. 2027; mit § 126 Abs 2 ZPO
Montag, 4. 1. 2027. Bis 3. 1. ist der Bevollmächtigte jedenfalls befugt (`ja`), am 4. 1. ist es offen, am 5. 1. nicht mehr (`nein`),
wenn der Schutz notwendig ist; steht fest, dass er nicht notwendig ist, ist es nein. -/
theorem befugnis_nach_kuendigung_beispiele :
    endeBefugnisNachKuendigung kalender2026 (tagNr 2026 12 20) = .offen (tagNr 2027 1 3) (tagNr 2027 1 4) ∧
    befugtNachKuendigung kalender2026 (tagNr 2026 12 20) (tagNr 2027 1 3) .ja = .ja ∧
    befugtNachKuendigung kalender2026 (tagNr 2026 12 20) (tagNr 2027 1 4) .ja = .offen ∧
    befugtNachKuendigung kalender2026 (tagNr 2026 12 20) (tagNr 2027 1 5) .ja = .nein ∧
    befugtNachKuendigung kalender2026 (tagNr 2026 12 20) (tagNr 2027 1 3) .nein = .nein ∧
    befugtNachKuendigung kalender2026 (tagNr 2026 12 20) (tagNr 2027 1 3) .offen = .offen := by decide

/-- § 36 Abs 2: Fällt das rechnerische Ende auf einen Werktag, steht das Ende fest. -/
theorem befugnis_ende_werktag :
    endeBefugnisNachKuendigung kalender2026 (tagNr 2026 12 1) = .am (tagNr 2026 12 15) := by decide

/-- Die Verschiebung macht das Ende nie früher. -/
theorem tagesfristEnde_nie_frueher (k : Fristkalender) (e n : Tag) :
    tagesfristRechnerisch e n ≤ tagesfristEnde k e n := by
  unfold tagesfristRechnerisch tagesfristEnde
  exact AustrianLawLean.Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _

/-- § 37 Abs 1: Der Mangel wird in jeder Lage beachtet. -/
theorem mangel_in_jeder_lage (l : Lage) : vollmachtsmangelAmtswegig l = true := rfl

/-- § 37 Abs 2, alle Ausgänge: Eine Klage ohne Nachweis, ohne Frist: Frist zu setzen; Frist läuft; Anwalt rechtzeitig am letzten Tag
bestellt; einen Tag danach zurückzuweisen; ohne Bestellung nach Fristablauf zurückzuweisen; mit Nachweis nichts; Sonstiger
Schriftsatz oder kein Anwaltsprozess nicht erfasst. -/
theorem erledigung37_beispiele :
    erledigung37 10 ⟨true, .klage, false, none, none⟩ = .fristZuSetzenOderLaeuft ∧
    erledigung37 10 ⟨true, .klage, false, some 14, none⟩ = .fristZuSetzenOderLaeuft ∧
    erledigung37 14 ⟨true, .klage, false, some 14, none⟩ = .fristZuSetzenOderLaeuft ∧
    erledigung37 15 ⟨true, .klage, false, some 14, none⟩ = .zurueckzuweisen ∧
    erledigung37 12 ⟨true, .klagebeantwortung, false, some 14, some 14⟩ = .anwaltRechtzeitigBestellt ∧
    erledigung37 16 ⟨true, .klagebeantwortung, false, some 14, some 15⟩ = .zurueckzuweisen ∧
    erledigung37 10 ⟨true, .klage, true, some 14, none⟩ = .nachweisVorhanden ∧
    erledigung37 10 ⟨true, .sonstiger, false, none, none⟩ = .nichtErfasst ∧
    erledigung37 10 ⟨false, .klage, false, none, none⟩ = .nichtErfasst ∧
    erledigung37 10 ⟨true, .klage, false, none, some 9⟩ = .anwaltRechtzeitigBestellt := by decide

/-- § 37 Abs 2 Satz 2: Eine Verlängerung ändert das Ende der Frist nicht. -/
theorem frist_nicht_verlaengerbar (u b : Tag) : fristEndeNachVerlaengerung u b = u := by
  simp [fristEndeNachVerlaengerung, fristVerlaengerbar37]

/-- § 37 Abs 2 Satz 2: Der Satz ist nicht leer: Wäre die Frist verlängerbar, gäbe es einen späteren Tag. -/
example : max 14 20 = 20 ∧ fristEndeNachVerlaengerung 14 20 = 14 := by decide

/-- § 38 Abs 1, alle Ausgänge: Ist die Bevollmächtigung nachweisbar, trifft § 38 Abs 1 keine Aussage; sonst hängt sie von der
Dringlichkeit ab; ist sie offen, bleibt es offen. -/
theorem zulassung_moeglich_beispiele :
    zulassungMoeglich true .ja = .nichtGeregelt ∧ zulassungMoeglich false .ja = .besteht ∧ zulassungMoeglich false .nein = .nichtGeregelt ∧
    zulassungMoeglich false .offen = .offen ∧ zulassungMoeglich true .offen = .nichtGeregelt := by decide

theorem sicherheit_je_zulassung :
    sicherheitVerlangt .mitSicherheitsleistung = true ∧ sicherheitVerlangt .ohneSicherheitsleistung = false := by decide

/-- § 38 Abs 2: Fristablauf am 14. Tag: Bis zum Ende ist innezuhalten, danach nicht; ohne Nachweis ist danach ohne Rücksicht auf das
Einschreiten vorzugehen, mit rechtzeitigem Nachweis nicht. Der Kostenanspruch folgt nur dem fruchtlosen Ablauf. -/
theorem abs2_grenzen :
    mussInnehalten 14 14 = true ∧ mussInnehalten 14 15 = false ∧
    vorzugehenOhneRuecksicht 14 14 none = false ∧ vorzugehenOhneRuecksicht 14 15 none = true ∧
    vorzugehenOhneRuecksicht 14 15 (some 14) = false ∧ vorzugehenOhneRuecksicht 14 20 (some 15) = true ∧
    kostenersatzAnspruchGegner 14 15 none = .besteht ∧ kostenersatzAnspruchGegner 14 15 (some 14) = .nichtGeregelt ∧
    kostenersatzAnspruchGegner 14 14 none = .nichtGeregelt := by decide

/-- § 38 Abs 2: Wer innehalten muss, darf nicht zugleich ohne Rücksicht vorgehen. -/
theorem innehalten_oder_vorgehen (f h : Tag) (n : Option Tag) :
    ¬ (mussInnehalten f h = true ∧ vorzugehenOhneRuecksicht f h n = true) := by
  unfold mussInnehalten vorzugehenOhneRuecksicht
  by_cases h1 : h ≤ f
  · have : ¬ f < h := Nat.not_lt.mpr h1
    simp [h1, this]
  · simp [h1]

/-- § 38 Abs 3: Zulassung und Anordnung sind nicht abgesondert anfechtbar; für den Ersatzbeschluss trifft Abs 3 keine Aussage. -/
theorem abs3_beispiele :
    abgesondertAnfechtbar .zulassungOderAnordnung = some false ∧ abgesondertAnfechtbar .ersatzKostenUndSchaeden = none := by decide

/-- § 39: Unterscheidet das Gesetz nicht, gilt die Parteiregel auch für den Bevollmächtigten; unterscheidet es, sagt § 39 nichts; ist es
offen, bleibt es offen. -/
theorem partei_regel_beispiele :
    parteiregelGiltFuerBevollmaechtigte .nein = .besteht ∧ parteiregelGiltFuerBevollmaechtigte .ja = .nichtGeregelt ∧
    parteiregelGiltFuerBevollmaechtigte .offen = .offen := by decide

/-- § 126 Abs 2 ZPO (anders als § 33 Abs 2 AVG): Der 24. Dezember verschiebt das Fristende nicht. Eine 14-Tage-Frist ab Donnerstag, 10. 12. 2026
endet am Donnerstag, 24. 12.; ab Freitag, 11. 12. endet sie am Freitag, 25. 12. (Feiertag) und rückt nach dem 26. 12. (Feiertag, Samstag), 27. 12.
(Sonntag) auf Montag, 28. 12. -/
theorem tagesfrist_heiliger_abend :
    tagesfristEnde kalender2026 (tagNr 2026 12 10) 14 = tagNr 2026 12 24 ∧
    tagesfristEnde kalender2026 (tagNr 2026 12 11) 14 = tagNr 2026 12 28 := by decide

end AustrianLawLean.ZPO.Bevollmaechtigte34
