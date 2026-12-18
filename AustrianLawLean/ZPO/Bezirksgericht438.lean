import AustrianLawLean.ZPO.Versaeumungsurteil396
import AustrianLawLean.ZPO.Klagebeantwortung239
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bezirksgerichtliches Verfahren: Ladung, Vorbereitung, Säumnis (§§ 438 bis 442a ZPO)

Das Modul erfasst den Fortgang des bezirksgerichtlichen Verfahrens nach der Klage: die Ladung des Beklagten (§ 438), die Gerichtstage ohne Vorladung (§ 439), die Besonderheiten der Vorbereitung (§ 440: Beweisverfahren in der vorbereitenden Tagsatzung, Wegfall der Klagebeantwortungspflicht, Wechsel von Schriftsätzen bei anwaltlicher Vertretung, Auftrag zur schriftlichen Feststellung, Anfechtung eines Kostenvorschusses), die Einrede der Unzuständigkeit und die Einlassung (§ 441), das Versäumungsurteil bei Ausbleiben von einer Tagsatzung (§ 442) und den Widerspruch (§ 442a). Das Versäumungsurteil und der Widerspruch führen auf `Versaeumungsurteil396` zurück, die Unzuständigkeit nach der Einlassung auf `Klagebeantwortung239`.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 438 (`NOR12020576`), § 439 (`NOR12020577`), § 440 (`NOR40106066`), § 441 (`NOR40030265`), § 442 (`NOR40057886`), § 442a (`NOR40030267`).

Zitate:
* **§ 438 ZPO:**
  * § 438 Satz 1: „Die Ladung des Beklagten geschieht durch Zustellung einer schriftlichen Ausfertigung des über die Klage ergehenden Beschlusses unter gleichzeitiger Mittheilung eines Exemplares der schriftlichen Klage oder einer Abschrift des über die Klage aufgenommenen Protokolles.“
  * § 438 Satz 2: „Bei protokollarischer Ergänzung oder Richtigstellung der schriftlichen Klage ist dem Beklagten auch eine Abschrift dieses Protokolles zuzustellen.“
  * § 438 Satz 3: „Der Beklagte ist zugleich aufzufordern, die sich auf den Rechtsstreit beziehenden Augenscheinsgegenstände und Urkunden zur Tagsatzung mitzubringen und wegen der Vorlage der im Besitze des Gegners oder in Verwahrung einer öffentlichen Behörde oder eines Notars befindlichen Beweisurkunden und Augenscheinsgegenstände, sowie wegen etwaiger gerichtlicher Vorladung von Zeugen noch vor der für die mündliche Verhandlung anberaumten Tagsatzung seine Anträge zu stellen.“
  * § 438 Satz 4: „In der Ladung ist dem Beklagten bekannt zu geben, welche Nachtheile das Gesetz mit dem Versäumen der Tagsatzung verbindet.“
* **§ 439 ZPO:**
  * § 439 Abs 1: „An bestimmten Gerichtstagen, welche im voraus festzusetzen und durch Anschlag am Gerichtshause bekannt zu machen sind, kann der Kläger mit der Gegenpartei auch ohne Vorladung vor Gericht erscheinen, um einen Rechtsstreit anhängig zu machen und darüber zu verhandeln.“
  * § 439 Abs 2: „In diesem Falle ist das Klagebegehren in dem Verhandlungsprotokolle aufzuzeichnen.“
* **§ 440 ZPO:**
  * § 440 Abs 1 Satz 1: „Im bezirksgerichtlichen Verfahren soll tunlichst schon in der vorbereitenden Tagsatzung das Beweisverfahren durchgeführt werden.“
  * § 440 Abs 1 Satz 2: „Ist aber insbesondere nach dem Inhalt der Klage anzunehmen, dass sich der Beklagte nicht in den Streit einlassen werde, so kann die vorbereitende Tagsatzung auf die in § 258 Abs. 1 Z 1 und 2 genannten Punkte beschränkt werden; § 258 Abs. 2 ist in diesem Fall nicht anzuwenden.“
  * § 440 Abs 2: „Die im zweiten Teil enthaltenen Vorschriften über die Verpflichtung des Beklagten zur Beantwortung der Klage mittels vorbereitenden Schriftsatzes sind im Verfahren vor Bezirksgerichten nicht anzuwenden.“
  * § 440 Abs 3 Satz 1: „Sind die Parteien durch Rechtsanwälte vertreten, so kann ihnen der Wechsel vorbereitender Schriftsätze aufgetragen werden.“
  * § 440 Abs 5 Satz 1: „Der Auftrag zur schriftlichen Feststellung von Anträgen und Erklärungen (§.“
  * § 440 Abs 5 Satz 2: „265) kann vom Richter nur denjenigen Parteien ertheilt werden, welche bei der mündlichen Verhandlung durch Rechtsanwälte vertreten sind.“
  * § 440 Abs 6: „Die Höhe eines aufgetragenen Kostenvorschusses kann schon dann angefochten werden (§ 332 Abs. 2), wenn der Gesamtbetrag der einer Partei aufgetragenen Vorschüsse 2 000 Euro übersteigt.“
* **§ 441 ZPO:**
  * § 441 Satz 1: „Die Einrede der Unzuständigkeit des Gerichtes hat der Beklagte vorzubringen, bevor er sich in die Verhandlung über die Hauptsache einlässt.“
  * § 441 Satz 2: „Nach Einlassung des Beklagten zur Hauptsache kann die Unzuständigkeit des Gerichtes nur unter den Voraussetzungen des § 240 berücksichtigt werden.“
* **§ 442 ZPO:**
  * § 442: „Bleibt eine der Parteien von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, so ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen.“
* **§ 442a ZPO:**
  * § 442a Abs 1 Satz 1: „Gegen ein Versäumungsurteil kann Widerspruch nach § 397a erhoben werden, es sei denn, die Partei hat in diesem Verfahren schon einmal Widerspruch gegen ein Versäumungsurteil erhoben.“
  * § 442a Abs 1 Satz 2: „Der Widerspruch ist ausgeschlossen, wenn in dem Verfahren bereits Einspruch gegen einen Zahlungsbefehl oder Einwendungen im Mandatsverfahren oder im Bestandverfahren erhoben wurden.“
  * § 442a Abs 2: „Der Beklagte hat Anspruch auf Ersatz der Kosten eines von ihm erhobenen Widerspruchs (§ 397a Abs. 4) nur, wenn ihm das Gericht nach § 440 Abs. 3 aufgetragen hatte, das darin Enthaltene in einem Schriftsatz vorzubringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 438 (1 Treffer), § 439 (2 Treffer), § 440 (3 Treffer), § 441 (7 Treffer), § 442 (20 Treffer), § 442a (11 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 438, OGH **RS0040770** (`ECLI:AT:OGH0002:1974:RS0040770`, 1Ob37/74; 1974-03-13): »Wurde in einem bezirksgerichtlichen Verfahren eine Klagsänderung darstellende protokollarische Richtigstellung des Klagebegehrens bei der ersten Tagsatzung vorgenommen und beantragte der Kläger damit, das Urteil nicht nach dem Begehren, wie es in der Klage gestellt und dem Beklagten mitgeteilt worden war, sondern im Sinne des geänderten Begehrens zu fällen, hat der Prozeßrichter die Zustellung des Protokolles mit dem geänderten Klagebegehren an den nicht erschienenen Beklagten zu veranlassen (§ 438 ZPO). Er ist hingegen nicht berechtigt, über ein Klagebegehren ein Versäumungsurteil zu fällen, das dem Beklagten in seinem nunmehr geltenden Wortlaut noch gar nicht bekannt ist.« Einordnung: Wurde die Klage in der ersten Tagsatzung des bezirksgerichtlichen Verfahrens protokollarisch geändert, darf über das geänderte Begehren kein Versäumungsurteil gegen den nicht erschienenen Beklagten ergehen, solange ihm das Protokoll nicht zugestellt ist; modelliert in `versaeumungsurteilUeberGeaendertesBegehren`.
* § 439, OGH **RS0037428** (`ECLI:AT:OGH0002:1950:RS0037428`, 3Ob187/50; 1950-04-19): »Im bezirksgerichtlichen Verfahren ist das Vorliegen einer Klage nicht unbedingte Voraussetzung für die Verhandlung und Urteilsfällung. Es genügt, wenn bei einer - allerdings gesetzwidrig - ohne Klage anberaumten mündlichen Streitverhandlung beide Parteien erscheinen und der Kläger sein Begehren mündlich vorbringt.« Einordnung: Im bezirksgerichtlichen Verfahren ist eine Klage nicht unbedingte Voraussetzung der Verhandlung und Urteilsfällung; es genügt, wenn bei einer gesetzwidrig ohne Klage anberaumten Streitverhandlung beide Parteien erscheinen und der Kläger sein Begehren mündlich vorbringt; modelliert in `verhandlungOhneKlage`.
* § 440, OGH **RS0036061** (`ECLI:AT:OGH0002:1962:RS0036061`, 8Ob251/62; 1962-09-11): »Wird im bezirksgerichtlichen Verfahren keine erste Tagsatzung nach § 239 ZPO, sondern sogleich die Tagsatzung zur mündlichen Streitverhandlung angeordnet, dann muß jedenfalls bei der ersten Tagsatzung zur mündlichen Streitverhandlung der Antrag auf Sicherheitsleistung gestellt werden. Er kann auch dann nicht bei Beginn der zweiten Tagsatzung zur mündlichen Streitverhandlung gestellt werden, wenn sich die beklagte Partei bei der ersten Verhandlungstagsatzung noch nicht in die Hauptsache eingelassen haben sollte.« Einordnung: Wird im bezirksgerichtlichen Verfahren keine erste Tagsatzung, sondern sogleich die Tagsatzung zur mündlichen Streitverhandlung angeordnet, muss der Antrag auf Sicherheitsleistung jedenfalls in der ersten Tagsatzung zur Streitverhandlung gestellt werden; Sicherheitsleistung (§ 57), nicht modelliert.
* § 441, OGH **RS0039738** (`ECLI:AT:OGH0002:1957:RS0039738`, 1Ob171/57; 1957-03-20): »Auch die testamentarisch angeordnete Schiedsgerichtsklausel ist auf Grund der Einrede zu berücksichtigen. Die Geltendmachung der (heilbaren) Unzuständigkeit erst in einer fortgesetzten Verhandlung (vor dem Bezirksgericht) ist verspätet.« Einordnung: Auch eine testamentarisch angeordnete Schiedsgerichtsklausel ist auf Grund der Einrede zu berücksichtigen; die Geltendmachung der heilbaren Unzuständigkeit erst in einer fortgesetzten Verhandlung vor dem Bezirksgericht ist verspätet; modelliert in `unzustaendigkeitseinredeNachFristBeruecksichtigbar`.
* § 441, OGH **RS0039770** (`ECLI:AT:OGH0002:1958:RS0039770`, 5Ob2/58; 5Ob220/62; 5Ob119/65; 1965-06-03): »Richterwechsel nach § 412 ZPO berechtigt die beklagte Partei nicht, erst bei der erneuerten Streitverhandlung die Einrede der sachlichen Unzuständigkeit zu erheben; trotz Neudurchführung der Verhandlung besteht keine Möglichkeit mehr, befristete und bis zum Richterwechsel versäumte Einreden nachzuholen.« Einordnung: Ein Richterwechsel berechtigt den Beklagten nicht, erst bei der erneuerten Streitverhandlung die Einrede der sachlichen Unzuständigkeit zu erheben, versäumte befristete Einreden können nicht nachgeholt werden; modelliert in `unzustaendigkeitseinredeNachFristBeruecksichtigbar` (Satz `richterwechsel_belebt_einrede_nicht`).
* § 441, OGH **RS0039790** (`ECLI:AT:OGH0002:1992:RS0039790`, 1Ob630/91; 6Ob650/94; 1Ob52/95; 2Ob228/22a; 2023-01-17): »Der zur Vermeidung bzw Abkürzung eines Zwischenstreits über die sachliche Zuständigkeit des angerufenen Gerichtes im § 45 JN angeordnete Rechtsmittelausschluß kann auch nicht dadurch umgangen werden, daß der Rechtsmittelwerber geltend macht, das Erstgericht habe mit seinem Beschluß einer nach § 441 bzw § 240 Abs 2 ZPO präkludierten Unzuständigkeitseinrede des Beklagten stattgegeben.« Einordnung: Der in § 45 JN angeordnete Rechtsmittelausschluss im Zwischenstreit über die sachliche Zuständigkeit kann nicht umgangen werden, indem eine nach § 441 oder § 240 Abs 2 präkludierte Einrede geltend gemacht wird; Rechtsmittelausschluss, nicht modelliert.
* § 441, OGH **RS0039874** (`ECLI:AT:OGH0002:1966:RS0039874`, 1Ob197/66; 6Ob161/67; 4Ob377/77; 5Ob5/81; 6Ob683/81; 8Ob639/89 (8Ob1537/89); 4Ob185/12b; 2012-11-28): »Die nach Abhaltung der ersten Tagsatzung oder nach Einlassung des Beklagten in die Hauptsache unter Berufung auf eine bestehende Schiedsgerichtsvereinbarung erhobene Einrede der Unzuständigkeit des Gerichtes ist verspätet und vom Prozeßgericht nicht zu berücksichtigen (§§ 240 Abs 2, 441 ZPO).« Einordnung: Die nach der ersten Tagsatzung oder nach der Einlassung in die Hauptsache unter Berufung auf eine Schiedsgerichtsvereinbarung erhobene Einrede der Unzuständigkeit ist verspätet und nicht zu berücksichtigen; modelliert in `unzustaendigkeitseinredeNachFristBeruecksichtigbar`.
* § 441, OGH **RS0041516** (`ECLI:AT:OGH0002:1954:RS0041516`, 2Ob677/54; 6Ob557/91; 4Ob35/19d; 2019-07-05): »Es schadet nicht, daß nach Bewilligung der Wiedereinsetzung die Unzuständigkeitseinreden erst nach allgemeiner Bestreitung des Klagsvorbringens vorgebracht wurden (im Wiedereinsetzungsantrag war das "Klagsvorbringen bestritten und sachliche Unzuständigkeit eingewendet" worden).« Einordnung: Nach bewilligter Wiedereinsetzung schadet es nicht, dass die Unzuständigkeitseinreden erst nach allgemeiner Bestreitung des Klagsvorbringens vorgebracht wurden, wenn der Wiedereinsetzungsantrag beides enthielt; Wiedereinsetzung im Einzelfall, nicht modelliert.
* § 441, OGH **RS0041526** (`ECLI:AT:OGH0002:1955:RS0041526`, 7Ob120/55; 2Ob342/58; 6Ob193/69; 7Ob199/70; 7Ob680/76; 1976-11-04): »Durch die Beantwortung des auf den Klagsanspruch bezüglichen Vorbringens des Klägers und Erhebung der gegen diesen Anspruch gerichteten Einwendungen läßt sich der Beklagte in die Verhandlung zur Hauptsache ein.« Einordnung: Der Beklagte lässt sich in die Verhandlung zur Hauptsache ein, wenn er das auf den Klagsanspruch bezügliche Vorbringen beantwortet und Einwendungen gegen den Anspruch erhebt; modelliert in `einlassungInDieHauptsache`.
* § 442, LG (zweite Instanz, Rechtssatz RFE0000067; nicht OGH) **RFE0000067** (`ECLI:AT:LG00929:2001:RFE0000067`, 4R156/01y; 2001-09-14): »Im bezirksgerichtlichen Verfahren darf gegen einen bei der ersten Tagsatzung zur mündlichen Streitverhandlung säumigen Beklagten auch dann ein echtes Versämungsurteil gemäß § 442 Abs 1 ZPO (§ 396 ZPO) auf Antrag des Klägers gefällt werden, wenn der Beklagte in seinem Einspruch bereits konkretisierte Tatsachen vorgetragen und Beweise angeboten hat. Die Wahrheitsfiktion bedeutet mehr als eine Geständnisfiktion, weil damit jede Beweisaufnahme ausgeschlossen wird - dies ist die rigorose Konsequenz der Präklusionswirkung der Versäumung. Nur Tatsachen, die Kraft zwingenden Rechtes berücksichtigt werden müssen, und solche, deren Existenz logisch zwingend die Klagsbehauptung widerlegt, führen zu einem gegen den Kläger ergehenden Versäumungsurteil. Eine privatrechtliche Vereinbarung über Mahn- und Inkassokosten hebt deren Akzessorietät auf.« Einordnung: Im bezirksgerichtlichen Verfahren darf gegen einen bei der ersten Tagsatzung säumigen Beklagten auch dann ein echtes Versäumungsurteil nach § 442 Abs 1 (§ 396) ergehen, wenn er im Einspruch konkretisierte Tatsachen vorgetragen und Beweise angeboten hat, weil die Wahrheitsfiktion jede Beweisaufnahme ausschließt; zweite Instanz, `erledigung442` kennt keinen Einfluss des Einspruchsinhalts (kein Parameter), nicht eigens modelliert.
* § 442, OGH **RS0037064** (`ECLI:AT:OGH0002:1975:RS0037064`, 3Ob78/75 (3Ob79/75 - 3Ob82/75); 8Ob510/83; 1Ob334/98v; 8ObA193/02v; 9Ob36/05t; 2005-08-03): »Infolge Unterlassung des Antrages auf Versäumungsurteil gemäß § 442 in Verbindung mit § 396 ZPO tritt ex lege Ruhen mit der Wirkung gemäß § 163 ZPO ein, dass das Erstgericht kein Urteil fällen darf. Ein dennoch gefälltes Urteil kann mit einer diesen Fehler als Beschwerdegrund geltend machenden Berufung während der Fortdauer des Ruhens bekämpft werden.« Einordnung: Wird der Antrag auf Versäumungsurteil nach § 442 in Verbindung mit § 396 unterlassen, tritt Ruhen nach § 163 ein, ein dennoch gefälltes Urteil ist mit Berufung anfechtbar; der Rechtssatz beruht auf § 442 Abs 2 idF vor der ZVN 2004 (siehe RS0123295), nicht modelliert; zum Verhältnis von Ruhen und Stillstand siehe die Spannung im Modul `Versaeumungsurteil396`.
* § 442, OGH **RS0040874** (`ECLI:AT:OGH0002:1991:RS0040874`, 1Ob576/91; 7Ob291/00w; 2001-02-14): »Ein nach (rechtzeitiger) Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden. Ein solcher Widerspruch kann auch nicht als Berufung umgedeutet werden.« Einordnung: Ein nach rechtzeitiger Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden, ein Widerspruch kann nicht als Berufung umgedeutet werden; modelliert in `widerspruchZulaessig` im Modul `Versaeumungsurteil396`.
* § 442, OGH **RS0040899** (`ECLI:AT:OGH0002:1981:RS0040899`, 2Ob507/81; 7Ob2005/96w; 4Ob147/08h; 2Ob179/08z; 2008-09-24): »Nach dem Gesetz kann gegen ein nach § 442 Abs 1 ZPO erlassenes Versäumungsurteil Widerspruch nach § 397a ZPO erhoben werden. Es kommt dabei nicht darauf an, ob bereits in einem vorangegangenen Mahnverfahren Widerspruch erhoben wurde, denn trotz der gleichlautenden Bezeichnung handelt es sich inhaltlich um Rechtsbehelfe gegen verschiedene Entscheidungen.« Einordnung: Gegen ein nach § 442 Abs 1 erlassenes Versäumungsurteil kann Widerspruch nach § 397a erhoben werden, gleich ob bereits in einem vorangegangenen Mahnverfahren Widerspruch erhoben wurde, weil es Rechtsbehelfe gegen verschiedene Entscheidungen sind; modelliert in `widerspruchGegenVersaeumungsurteil442` (das Feld `schonEinmalWiderspruchGegenVersaeumungsurteil` zählt nur einen früheren Widerspruch gegen ein Versäumungsurteil).
* § 442, OGH **RS0040927** (`ECLI:AT:OGH0002:1991:RS0040927`, 1Ob576/91; 7Ob291/00w; 6Ob208/09w; 2009-11-12): »Der Beschluss, mit dem ein Versäumungsurteil infolge eines nach den §§ 397a bzw 398 ZPO unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar. Der in § 397a Abs 3 letzter Satz ZPO angeordnete Rechtsmittelausschluss erstreckt sich nur auf solche Beschlüsse, denen ein danach zulässiger Widerspruch zugrunde liegt.« Einordnung: Der Beschluss, mit dem ein Versäumungsurteil infolge eines nach §§ 397a, 398 unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar; modelliert in `aufhebungsbeschlussAnfechtbar` im Modul `Versaeumungsurteil396`.
* § 442, OGH **RS0114762** (`ECLI:AT:OGH0002:2001:RS0114762`, 7Ob291/00w; 2001-02-14): »Ein unechtes, kontradiktorisches Versäumungsurteil ist nach Durchführung eines Beweisverfahrens auszufertigen. Die Erlassung eines unechten Versäumungsurteiles (hier: negatives Versäumungsurteil) in Form eines Urteilsvermerkes ist nicht zulässig.« Einordnung: Ein unechtes kontradiktorisches Versäumungsurteil ist nach Durchführung eines Beweisverfahrens auszufertigen, ein Urteilsvermerk ist nicht zulässig; Form des Urteils (§ 417), nicht modelliert.
* § 442, OGH **RS0123295** (`ECLI:AT:OGH0002:2008:RS0123295`, 8Ob29/08k; 2Ob138/10y; 2011-03-03): »Die Verlagerung der Regelung des § 442 Abs 2 ZPO idF vor ZVN 2004 in den § 398 Abs 1 idF ZVN 2004 sollte zu keiner Änderung bei deren Anwendung im bezirksgerichtlichen Verfahren führen. Hinsichtlich des - von neuem Vorbringen - nicht betroffenen Teils (zB hinsichtlich des ursprünglichen Klagsbetrags bei mündlicher Klagsausdehnung) ist somit die sofortige Fällung eines (Teil-)Versäumungsurteils möglich.« Einordnung: Die Regelung des § 442 Abs 2 idF vor der ZVN 2004 wurde in § 398 Abs 1 verlagert, ohne die Anwendung im bezirksgerichtlichen Verfahren zu ändern; hinsichtlich des von neuem Vorbringen nicht betroffenen Teils (etwa des ursprünglichen Klagsbetrags bei mündlicher Klagsausdehnung) ist sofort ein Teil-Versäumungsurteil möglich; modelliert in `teilversaeumungsurteilBeiKlagsausdehnung`.
* § 442, OGH **RS0127561** (`ECLI:AT:OGH0002:2011:RS0127561`, 3Ob219/11v; 4Ob185/16h; 2016-09-26): »Für einen Folgeprozess liegt bei einem zuvor ergangenen negativen Versäumungsurteil das Prozesshindernis der entschiedenen Sache nicht vor, weil der Klageabweisung im Vorprozess kein Tatsachensubstrat zugrunde lag.« Einordnung: Für einen Folgeprozess liegt bei einem zuvor ergangenen negativen Versäumungsurteil das Prozesshindernis der entschiedenen Sache nicht vor; modelliert in `entschiedeneSacheNachNegativemVersaeumungsurteil`.
* § 442, OGH **RS0129912** (`ECLI:AT:OGH0002:2014:RS0129912`, 4Ob198/14t; 8Ob77/15d; 6Ob40/18b; 2018-03-28): »Streitigkeiten über einen Anspruch nach § 97 ABGB sind auch dann als nicht rein vermögensrechtliche Streitigkeiten aus dem Eheverhältnis anzusehen, wenn das Leistungsbegehren auf Geld lautet. Ein Versäumungsurteil ist daher nicht zulässig.« Einordnung: Streitigkeiten über einen Anspruch nach § 97 ABGB sind auch bei einem auf Geld lautenden Leistungsbegehren nicht rein vermögensrechtliche Streitigkeiten aus dem Eheverhältnis, ein Versäumungsurteil ist daher nicht zulässig; modelliert in `erledigungZulaessig` im Modul `Ehesachen460`.
* § 442a, LG Eisenstadt (zweite Instanz, Rechtssatz RES0000145; nicht OGH) **RES0000145** (`ECLI:AT:LG00309:2007:RES0000145`, 13R40/07s; 2007-04-03): »Ein Widerspruch gegen ein Versäumungsurteil ist auch dann binnen 14 Tagen einzubringen, wenn gegen das Urteil gleichzeitig Berufung erhoben wurde.« Einordnung: Ein Widerspruch gegen ein Versäumungsurteil ist auch dann binnen vierzehn Tagen einzubringen, wenn gegen das Urteil gleichzeitig Berufung erhoben wurde; zweite Instanz, die Frist rechnet `Versaeumungsurteil396.widerspruchsfristEnde` ohne Rücksicht auf ein Rechtsmittel, nicht eigens modelliert.
* § 442a, OGH **RS0036666** (`ECLI:AT:OGH0002:1981:RS0036666`, 1Ob574/81; 6Ob764/83; 1Ob680/86; 5Ob516/87; 8ObA193/02v; 2003-03-20): »Der Widerspruch gegen das Versäumungsurteil (§ 397 a ZPO) steht nicht nur der Partei zu, die zu der für die Tagsatzung anberaumten Zeit nicht erscheint, sondern auch jener, die zwar erschienen ist, aber ungeachtet richterlicher Aufforderung nicht verhandelt oder nach dem Aufruf der Sache sich wieder entfernt.« Einordnung: Der Widerspruch steht auch der Partei zu, die erschienen ist, aber trotz richterlicher Aufforderung nicht verhandelt oder sich nach dem Aufruf wieder entfernt; modelliert in `saeumnisBeiVerhalten`.
* § 442a, OGH **RS0039818** (`ECLI:AT:OGH0002:1980:RS0039818`, 1Ob567/80; 7Ob781/81; 9Ob36/04s; 2004-04-21): »Für den vom ausgebliebenen Beklagten zu erhebenden Widerspruch sieht das Gesetz besondere Formerfordernisse nicht vor, insbesondere ist die Verwendung des Wortes "Widerspruch" nicht erforderlich. An die Verletzung der Bestimmung des § 397 a Abs 1 zweiter Satz ZPO, wonach der vom Beklagten erhobene Widerspruch zu enthalten hat, was nach § 243 Abs 2 ZPO als Inhalt der Klagebeantwortung vorgeschrieben ist, knüpft das Gesetz nicht die Rechtsfolge, daß der Widerspruch unwirksam wäre.« Einordnung: Für den Widerspruch sieht das Gesetz besondere Formerfordernisse nicht vor, das Wort „Widerspruch“ ist nicht erforderlich, an die Verletzung des § 397a Abs 1 zweiter Satz knüpft das Gesetz nicht die Rechtsfolge der Unzulässigkeit; modelliert in `alsWiderspruchAnzusehen` (Satz `bezeichnung_gleichgueltig`), die Folge eines Inhaltsmangels (`Versaeumungsurteil396.widerspruchInhalt`) nicht eigens.
* § 442a, OGH **RS0040874** (`ECLI:AT:OGH0002:1991:RS0040874`, 1Ob576/91; 7Ob291/00w; 2001-02-14): »Ein nach (rechtzeitiger) Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden. Ein solcher Widerspruch kann auch nicht als Berufung umgedeutet werden.« Einordnung: Ein nach rechtzeitiger Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden (derselbe Rechtssatz wie zu § 442); modelliert in `widerspruchZulaessig` im Modul `Versaeumungsurteil396`.
* § 442a, OGH **RS0040919** (`ECLI:AT:OGH0002:1980:RS0040919`, 1Ob567/80; 1Ob584/83; 1983-04-27): »Wendet sich der Beklagte mit einem als "Berufung" bezeichneten Schriftsatz, der jedoch keinen Berufungsantrag enthält, gegen das gegen ihn in der ersten Tagsatzung gefällten Versäumungsurteil und beantragt er die Anberaumung einer mündlichen Verhandlung, so ist die unwirksame Berufung als Widerspruch gemäß §§ 442 a, 397 a ZPO anzusehen.« Einordnung: Ein als „Berufung“ bezeichneter Schriftsatz ohne Berufungsantrag, der sich gegen ein in der ersten Tagsatzung gefälltes Versäumungsurteil wendet und die Anberaumung einer mündlichen Verhandlung beantragt, ist als Widerspruch nach §§ 442a, 397a anzusehen; modelliert in `alsWiderspruchAnzusehen`.
* § 442a, OGH **RS0040927** (`ECLI:AT:OGH0002:1991:RS0040927`, 1Ob576/91; 7Ob291/00w; 6Ob208/09w; 2009-11-12): »Der Beschluss, mit dem ein Versäumungsurteil infolge eines nach den §§ 397a bzw 398 ZPO unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar. Der in § 397a Abs 3 letzter Satz ZPO angeordnete Rechtsmittelausschluss erstreckt sich nur auf solche Beschlüsse, denen ein danach zulässiger Widerspruch zugrunde liegt.« Einordnung: Der Beschluss, mit dem ein Versäumungsurteil infolge eines unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar (derselbe Rechtssatz wie zu § 442); modelliert in `aufhebungsbeschlussAnfechtbar` im Modul `Versaeumungsurteil396`.
* § 442a, OGH **RS0120187** (`ECLI:AT:OGH0002:2005:RS0120187`, 2Ob134/05b; 7Ob208/05x; 2005-09-28): »Der Kläger hat auch im bezirksgerichtlichen Verfahren keinen Widerspruch gegen ein (negatives) Versäumungsurteil.« Einordnung: Der Kläger hat auch im bezirksgerichtlichen Verfahren keinen Widerspruch gegen ein negatives Versäumungsurteil; modelliert in `widerspruchGegenVersaeumungsurteil442` (Partei Kläger).
* § 442a, OGH **RS0124119** (`ECLI:AT:OGH0002:2008:RS0124119`, 4Ob147/08h; 2Ob179/08z; 2008-09-24): »Dehnt der Kläger nach einem Einspruch gegen einen Zahlungsbefehl das Klagebegehren aus und ergeht darüber ein Versäumungsurteil, so ist der Widerspruch gegen das Versäumungsurteil ungeachtet des § 442a Abs 1 Satz 2 ZPO im Umfang der Klageausdehnung zulässig.« Einordnung: Dehnt der Kläger nach einem Einspruch gegen einen Zahlungsbefehl das Klagebegehren aus und ergeht darüber ein Versäumungsurteil, ist der Widerspruch ungeachtet des § 442a Abs 1 Satz 2 im Umfang der Klageausdehnung zulässig; modelliert in `ausschlussNachVorverfahren` (Feld `betrifftNurKlageausdehnung`, Satz `klageausdehnung_hebt_ausschluss_auf`).
* § 442a, OGH **RS0130319** (`ECLI:AT:OGH0002:2015:RS0130319`, 1Ob115/15s; 2015-08-27): »Der Widerspruch des Beklagten gegen ein wegen Versäumung der vorbereitenden Tagsatzung erlassenes klagestattgebendes Versäumungsurteil ist auch dann gemäß § 442a Abs 1 Satz 2 ZPO ausgeschlossen, wenn zuvor Einspruch gegen einen Europäischen Zahlungsbefehl nach der EuMahnVO erhoben wurde.« Einordnung: Der Widerspruch gegen ein wegen Versäumung der vorbereitenden Tagsatzung erlassenes klagestattgebendes Versäumungsurteil ist auch ausgeschlossen, wenn zuvor Einspruch gegen einen Europäischen Zahlungsbefehl erhoben wurde; modelliert in `ausschlussNachVorverfahren` (Feld `einspruchGegenEuropaeischenZahlungsbefehl`, Satz `europaeischer_zahlungsbefehl_wie_innerstaatlicher`).
* § 442a, LG (zweite Instanz, Rechtssatz RWZ0000089; nicht OGH) **RWZ0000089** (`ECLI:AT:LG00003:2005:RWZ0000089`, 40R177/05h; 2005-06-28): »Der Kläger kann grundsätzlich keinen Widerspruch gegen das klagsabweisende Versäumungsurteil erheben.« Einordnung: Der Kläger kann grundsätzlich keinen Widerspruch gegen das klagsabweisende Versäumungsurteil erheben; zweite Instanz, modelliert in `widerspruchGegenVersaeumungsurteil442` (Partei Kläger).

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zum Vollstreckungs- und Kostenrecht ohne Bezug zu den §§ 438 bis 442a (Anfechtungsklage nach § 439 Z 3 EO: RW0001123; Einheitssatz nach § 23 Abs 6 RATG: RS0112599, RS0112598; Zuständigkeit nach § 12 RatenG: RS0039878; Sicherstellungsexekution nach § 371 Z 1 EO: RS0117815).

## Spannungen

### Kein Widerspruch des Klägers gegen das negative Versäumungsurteil im bezirksgerichtlichen Verfahren
**Art:** Höchstgericht

**Wortlaut:** § 442a Abs 1 Satz 1 ZPO (`NOR40030267`): „Gegen ein Versäumungsurteil kann Widerspruch nach § 397a erhoben werden, es sei denn, die Partei hat in diesem Verfahren schon einmal Widerspruch gegen ein Versäumungsurteil erhoben.“

**Rechtsprechung:** OGH RS0120187: »Der Kläger hat auch im bezirksgerichtlichen Verfahren keinen Widerspruch gegen ein (negatives) Versäumungsurteil.« LG RWZ0000089 (zweite Instanz): »Der Kläger kann grundsätzlich keinen Widerspruch gegen das klagsabweisende Versäumungsurteil erheben.«

**Modell:** `widerspruchGegenVersaeumungsurteil442` schließt den Widerspruch des Klägers aus (`Partei442a.klaeger`), nach dem Wortlaut allein stünde er jeder Partei zu; `widerspruch442a_beispiele` zeigt den Unterschied. Das Modul `Versaeumungsurteil396` führt die ältere Rechtsprechung zum Widerspruch des Klägers in der ersten Tagsatzung (RS0111095) als eigene Lesart; hier wird sie nicht aufgegriffen.

### Widerspruch trotz früheren Einspruchs bei Klageausdehnung
**Art:** Höchstgericht

**Wortlaut:** § 442a Abs 1 Satz 2 ZPO (`NOR40030267`): „Der Widerspruch ist ausgeschlossen, wenn in dem Verfahren bereits Einspruch gegen einen Zahlungsbefehl oder Einwendungen im Mandatsverfahren oder im Bestandverfahren erhoben wurden.“

**Rechtsprechung:** OGH RS0124119: »Dehnt der Kläger nach einem Einspruch gegen einen Zahlungsbefehl das Klagebegehren aus und ergeht darüber ein Versäumungsurteil, so ist der Widerspruch gegen das Versäumungsurteil ungeachtet des § 442a Abs 1 Satz 2 ZPO im Umfang der Klageausdehnung zulässig.«

**Modell:** `ausschlussNachVorverfahren` lässt Satz 2 im Umfang der Klageausdehnung nicht ausschließen (`betrifftNurKlageausdehnung`: ‚nicht geregelt‘); `klageausdehnung_hebt_ausschluss_auf` zeigt den Unterschied zum Wortlaut. Den Einspruch gegen den Europäischen Zahlungsbefehl behandelt das Modell wie den innerstaatlichen (OGH RS0130319, `europaeischer_zahlungsbefehl_wie_innerstaatlicher`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Tunlichst“ und „anzunehmen“ (§ 440 Abs 1):** Ob das Beweisverfahren in der vorbereitenden Tagsatzung tunlich ist und ob anzunehmen ist, dass sich der Beklagte nicht einlassen werde, sind Wertungen der Eingabe (`beweisverfahrenSchonInVorbereitenderTagsatzung`, `vorbereitendeTagsatzungBeschraenkbar`).
* **Anwaltliche Vertretung (§ 440 Abs 3):** „Sind die Parteien durch Rechtsanwälte vertreten“ lässt offen, ob beide Parteien vertreten sein müssen; das Modell verlangt beide (`wechselVorbereitenderSchriftsaetzeAuftragbar`).
* **„Nur … Parteien“ (§ 440 Abs 5):** Der Auftrag zur schriftlichen Feststellung kann „nur“ anwaltlich vertretenen Parteien erteilt werden: Das ist eine notwendige Bedingung (ohne Vertretung `ausgeschlossen`), mit Vertretung bleibt es ein Ermessen des Richters (‚nicht geregelt‘, `schriftlicheFeststellungAuftragbar`, `vorbereitung440_beispiele`).
* **Einlassung und Klagebeantwortung (§ 441 Satz 2):** § 240 verknüpft die Beschränkung mit der Klagebeantwortung, § 441 mit der Einlassung; das Modell setzt die Einlassung der unterlassenen Rüge in der Klagebeantwortung gleich (`unzustaendigkeitNachEinlassungImBezirksgericht`).
* **Kosten des Widerspruchs (§ 442a Abs 2):** „Anspruch auf Ersatz der Kosten … nur, wenn“ ist eine notwendige Bedingung: mit Auftrag nach § 440 Abs 3 ist sie erfüllt, aber nicht hinreichend (`kostenersatzBeiWiderspruch`).

## Befunde

Das Modul `Bezirksgericht438` bildet § 438 bis § 442a in 28 Definitionen und Typen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Ladung und Gerichtstage (`ladung438_beispiele`, `gerichtstag439_beispiele`):** Die Ladung des Beklagten ist vollständig mit Beschlussausfertigung, Klage oder Protokollabschrift, Aufforderung zur Mitnahme und Antragstellung sowie Bekanntgabe der Nachteile; bei protokollarischer Ergänzung kommt die Abschrift des Protokolls hinzu. Gerichtstage ohne Vorladung müssen im Voraus festgesetzt und angeschlagen sein.
* **Vorbereitung (`vorbereitung440_beispiele`, `kostenvorschuss_grenze`, `vorbereitung_monoton`):** Im bezirksgerichtlichen Verfahren entfällt die Klagebeantwortungspflicht des zweiten Teils; die schriftliche Feststellung von Anträgen kann nur anwaltlich vertretenen Parteien aufgetragen werden (ohne Vertretung `ausgeschlossen`, mit Vertretung bleibt es Ermessen: `nichtGeregelt`); die Höhe eines Kostenvorschusses ist erst über 2 000 Euro (200 000 Cent) sofort anfechtbar.
* **Einrede der Unzuständigkeit (`einrede441_beispiele`, `richterwechsel_belebt_einrede_nicht`, `nach_einlassung441_wie_240`):** Die Einrede ist vor der Einlassung vorzubringen; nach ihr gilt § 240; der Richterwechsel belebt eine verspätete Einrede nicht.
* **Versäumungsurteil und Widerspruch (`versaeumungsurteil442_beispiele`, `erledigung442_wie_396`, `rechtsprechung442_beispiele`, `widerspruch442a_beispiele`, `europaeischer_zahlungsbefehl_wie_innerstaatlicher`, `klageausdehnung_hebt_ausschluss_auf`, `widerspruch_form_und_kosten_beispiele`, `bezeichnung_gleichgueltig`):** § 442 führt auf § 396 zurück; der Widerspruch steht dem Beklagten einmal zu und ist nach Einspruch gegen einen Zahlungsbefehl oder Einwendungen im Mandats- oder Bestandverfahren ausgeschlossen, außer im Umfang einer Klageausdehnung; der Kostenersatz setzt einen Auftrag nach § 440 Abs 3 voraus.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Wertungen (‚tunlichst‘, ‚anzunehmen‘, Schlüssigkeit der Klage, Widerlegung des Vorbringens) sind Eingaben; Standardwert ist `offen`, wo `Versaeumungsurteil396` ihn vorsieht.
* Der Betrag von 2 000 Euro im Kostenvorschuss ist in Cent gerechnet.
* Der Einspruch gegen den Europäischen Zahlungsbefehl zählt wie der gegen den innerstaatlichen Zahlungsbefehl (RS0130319).

## Nicht modelliert

Nicht abgebildet sind § 440 Abs 3 Satz 2 (Anmerkung des Rechtsinformationssystems, keine Rechtsnorm), die Sicherheitsleistung (RS0036061), der Rechtsmittelausschluss nach § 45 JN (RS0039790), die Form des unechten Versäumungsurteils (RS0114762), das Ruhen bei unterlassenem Antrag auf Versäumungsurteil nach § 442 in der Fassung vor 2004 (RS0037064), die Wiedereinsetzung im Einzelfall (RS0041516) und die Rechtsmittelfragen zum Widerspruch (Reihung mit Berufung, Rekurs gegen den Aufhebungsbeschluss im Einzelnen).

* @nicht-modelliert p440/abs3/satz2: Anmerkung des Rechtsinformationssystems („Abs. 4 aufgehoben durch BGBl. I Nr. 76/2002“), keine Rechtsnorm und kein Inhalt zum Abbilden.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 86 Mutanten, 84 gültig, 84 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 16):** `richterwechsel_belebt_einrede_nicht`, `bezeichnung_gleichgueltig`, `vorbereitung_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (gezielte Handmutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (2):** `beweisverfahrenSchonInVorbereitenderTagsatzung`, `vorbereitendeTagsatzungBeschraenkbar`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; offene Wertungen entscheiden; Zweige und Literale ändern), siehe unten: alle gebildet, gültig und getötet, 0 überlebt.
* **Überlebende (0):** –
* **Gezielte Handmutanten (8, alle gültig und getötet):**
  * `unzustaendigkeitseinredeNachFristBeruecksichtigbar`: Richterwechsel wirksam: bricht `einrede441_beispiele`, `richterwechsel_belebt_einrede_nicht`.
  * `alsWiderspruchAnzusehen`: Bezeichnung wirksam; Bezeichnung als Widerspruch nötig: bricht `bezeichnung_gleichgueltig`, `widerspruch_form_und_kosten_beispiele`.
  * `beweisverfahrenSchonInVorbereitenderTagsatzung`: offen als nicht geregelt; offen als besteht: bricht `vorbereitung440_beispiele`, `vorbereitung_monoton`.
  * `vorbereitendeTagsatzungBeschraenkbar`: offen als nicht geregelt; offen als besteht; nein als besteht: bricht `vorbereitung440_beispiele`, `vorbereitung_monoton`.

* **Nachlauf nach dem Review (18. Dezember 2026, `tools/mutiere.py --def schriftlicheFeststellungAuftragbar`, `-j 2`):** Die Definition wurde nach dem Review geändert (mit anwaltlicher Vertretung `nichtGeregelt`, ohne `ausgeschlossen`): 2 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 0 ungültig. Gezielte Handmutanten dazu (alle gültig und getötet): mit Vertretung `besteht`; ohne Vertretung `nichtGeregelt`: bricht `vorbereitung440_beispiele`. Die übrigen Definitionen sind nicht geändert (die Änderung an `alsWiderspruchAnzusehen` betrifft nur den Docstring).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 438 bis 442a ZPO, OGH RS0040770, RS0037428, RS0039874, RS0041526, RS0123295, RS0127561, RS0130319, RS0124119, RS0120187, RS0036666, RS0040919 | `ladung438_beispiele`, `gerichtstag439_beispiele`, `vorbereitung440_beispiele`, `kostenvorschuss_grenze`, `einrede441_beispiele`, `richterwechsel_belebt_einrede_nicht`, `versaeumungsurteil442_beispiele`, `erledigung442_wie_396`, `widerspruch442a_beispiele`, `klageausdehnung_hebt_ausschluss_auf`, `europaeischer_zahlungsbefehl_wie_innerstaatlicher`, `widerspruch_form_und_kosten_beispiele`, `bezeichnung_gleichgueltig`

namespace AustrianLawLean.ZPO.Bezirksgericht438

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Versaeumungsurteil396 (Lage396 Erledigung396 erledigung396 Lesart397a Versaeumungsurteilsart widerspruchZulaessig Verhalten gleichgestelltDemAusbleiben)

/-! ## Ladung des Beklagten (§ 438) -/

/-- Die Ladung des Beklagten nach § 438. Alle Felder sind Pflichtfelder. -/
structure LadungBeklagter438 where
  /-- Eine schriftliche Ausfertigung des über die Klage ergehenden Beschlusses ist zugestellt (Satz 1). -/
  beschlussausfertigungZugestellt : Bool
  /-- Ein Exemplar der schriftlichen Klage oder eine Abschrift des über die Klage aufgenommenen Protokolls ist gleichzeitig mitgeteilt (Satz 1). -/
  klageOderProtokollabschriftMitgeteilt : Bool
  /-- Die schriftliche Klage wurde protokollarisch ergänzt oder richtiggestellt (Voraussetzung des Satzes 2). -/
  klageProtokollarischErgaenztOderRichtiggestellt : Bool
  /-- Dem Beklagten ist eine Abschrift dieses Protokolls zugestellt (Satz 2). -/
  abschriftDesErgaenzungsprotokollsZugestellt : Bool
  /-- Der Beklagte ist aufgefordert, Augenscheinsgegenstände und Urkunden zur Tagsatzung mitzubringen und seine Anträge wegen Vorlage und Vorladung noch vor der Tagsatzung zu stellen (Satz 3). -/
  aufforderungMitzubringenUndAntraegeZuStellen : Bool
  /-- In der Ladung sind die Nachteile des Versäumens der Tagsatzung bekannt gegeben (Satz 4). -/
  nachteileDesVersaeumensBekanntgegeben : Bool

/-- **§ 438 Satz 1 bis 4:** Die Ladung des Beklagten geschieht durch Zustellung einer Ausfertigung des Beschlusses unter gleichzeitiger Mitteilung der Klage oder der Protokollabschrift (Satz 1); bei
    protokollarischer Ergänzung oder Richtigstellung ist auch dem Beklagten eine Abschrift dieses Protokolls zuzustellen (Satz 2); der Beklagte ist zugleich aufzufordern, Gegenstände und Urkunden mitzubringen und seine Anträge
    zu stellen (Satz 3); die Nachteile des Versäumens sind bekannt zu geben (Satz 4). Die Ladung ist vollständig (`besteht`), wenn alles zutrifft; das Protokoll ist nur bei einer Ergänzung oder Richtigstellung nötig; sonst
    fehlt etwas (`ausgeschlossen`).
    * @key p438/t1/satz1
    * @key p438/t1/satz2
    * @key p438/t1/satz3
    * @key p438/t1/satz4 -/
def ladungDesBeklagtenVollstaendig (l : LadungBeklagter438) : Ausgang :=
  if l.beschlussausfertigungZugestellt && l.klageOderProtokollabschriftMitgeteilt
      && (!l.klageProtokollarischErgaenztOderRichtiggestellt || l.abschriftDesErgaenzungsprotokollsZugestellt)
      && l.aufforderungMitzubringenUndAntraegeZuStellen && l.nachteileDesVersaeumensBekanntgegeben
  then .besteht else .ausgeschlossen

/-- Wurde die Klage in der ersten Tagsatzung protokollarisch geändert und dem nicht erschienenen Beklagten das Protokoll mit dem geänderten Begehren nicht zugestellt, darf über das geänderte Begehren kein
    Versäumungsurteil ergehen (OGH RS0040770: `ausgeschlossen`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 438. -/
def versaeumungsurteilUeberGeaendertesBegehren (protokollarischGeaendert beklagterNichtErschienen protokollZugestellt : Bool) : Ausgang :=
  if protokollarischGeaendert && beklagterNichtErschienen && !protokollZugestellt then .ausgeschlossen else .nichtGeregelt

/-! ## Gerichtstage (§ 439) -/

/-- **§ 439 Abs 1:** An im Voraus festgesetzten und durch Anschlag am Gerichtshaus bekannt gemachten Gerichtstagen kann der Kläger mit der Gegenpartei auch ohne Vorladung vor Gericht erscheinen, um einen
    Rechtsstreit anhängig zu machen und darüber zu verhandeln: `besteht` an einem solchen Gerichtstag, sonst regelt der Absatz nichts.
    * @key p439/abs1 -/
def erscheinenOhneVorladung (gerichtstagImVorausFestgesetzt durchAnschlagBekanntgemacht : Bool) : Ausgang :=
  if gerichtstagImVorausFestgesetzt && durchAnschlagBekanntgemacht then .besteht else .nichtGeregelt

/-- **§ 439 Abs 2:** In diesem Fall ist das Klagebegehren im Verhandlungsprotokoll aufzuzeichnen (`besteht`, wenn die Parteien ohne Vorladung erschienen sind).
    * @key p439/abs2 -/
def klagebegehrenImProtokollAufzuzeichnen (ohneVorladungErschienen : Bool) : Ausgang :=
  if ohneVorladungErschienen then .besteht else .nichtGeregelt

/-- Das Vorliegen einer Klage ist im bezirksgerichtlichen Verfahren nicht unbedingte Voraussetzung der Verhandlung und Urteilsfällung: Erscheinen beide Parteien zu einer – wenngleich gesetzwidrig – ohne Klage
    anberaumten Streitverhandlung und bringt der Kläger sein Begehren mündlich vor, genügt das (OGH RS0037428: `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 439. -/
def verhandlungOhneKlage (beideParteienErschienen klaegerBringtBegehrenMuendlichVor : Bool) : Ausgang :=
  if beideParteienErschienen && klaegerBringtBegehrenMuendlichVor then .besteht else .nichtGeregelt

/-! ## Besonderheiten der Vorbereitung (§ 440) -/

/-- **§ 440 Abs 1 Satz 1:** Im bezirksgerichtlichen Verfahren soll tunlichst schon in der vorbereitenden Tagsatzung das Beweisverfahren durchgeführt werden. ‚Tunlichst‘ ist eine Wertung des Gerichts
    (`ja`: `besteht`, `nein`: `nichtGeregelt`, `offen`: `offen`).
    * @key p440/abs1/satz1 -/
def beweisverfahrenSchonInVorbereitenderTagsatzung (tunlich : Wertung) : Ausgang := Ausgang.ausWertung tunlich

/-- **§ 440 Abs 1 Satz 2 erster Teil:** Ist insbesondere nach dem Inhalt der Klage anzunehmen, dass sich der Beklagte nicht in den Streit einlassen werde, kann die vorbereitende Tagsatzung auf die in § 258
    Abs 1 Z 1 und 2 genannten Punkte beschränkt werden (Wertung ‚anzunehmen‘; Verneinung: `nichtGeregelt`, offen: `offen`).
    * @key p440/abs1/satz2 -/
def vorbereitendeTagsatzungBeschraenkbar (einlassungDesBeklagtenNichtAnzunehmen : Wertung) : Ausgang := Ausgang.ausWertung einlassungDesBeklagtenNichtAnzunehmen

/-- **§ 440 Abs 1 Satz 2 zweiter Teil:** § 258 Abs 2 ist in diesem Fall nicht anzuwenden (`ausgeschlossen`, wenn die Tagsatzung beschränkt wurde); sonst regelt der Satz nichts.
    * @key p440/abs1/satz2 -/
def paragraph258Abs2AnwendbarBeiBeschraenkung (tagsatzungBeschraenkt : Bool) : Ausgang :=
  if tagsatzungBeschraenkt then .ausgeschlossen else .nichtGeregelt

/-- **§ 440 Abs 2:** Die Vorschriften des zweiten Teils über die Verpflichtung des Beklagten zur Beantwortung der Klage mittels vorbereitenden Schriftsatzes sind im Verfahren vor Bezirksgerichten nicht
    anzuwenden (`ausgeschlossen`); im Verfahren vor einem anderen Gericht regelt der Absatz nichts.
    * @key p440/abs2 -/
def beantwortungspflichtDesBeklagtenAnwendbar (verfahrenVorBezirksgericht : Bool) : Ausgang :=
  if verfahrenVorBezirksgericht then .ausgeschlossen else .nichtGeregelt

/-- **§ 440 Abs 3 Satz 1:** Sind die Parteien durch Rechtsanwälte vertreten, kann ihnen der Wechsel vorbereitender Schriftsätze aufgetragen werden (`besteht`); der Text schweigt zu nicht oder nur einseitig
    anwaltlich vertretenen Parteien (`nichtGeregelt`, kein Umkehrschluss).
    * @key p440/abs3/satz1 -/
def wechselVorbereitenderSchriftsaetzeAuftragbar (klaegerAnwaltlichVertreten beklagterAnwaltlichVertreten : Bool) : Ausgang :=
  if klaegerAnwaltlichVertreten && beklagterAnwaltlichVertreten then .besteht else .nichtGeregelt

/-- **§ 440 Abs 5 Satz 1 und 2:** Der Auftrag zur schriftlichen Feststellung von Anträgen und Erklärungen (§ 265) kann vom Richter nur Parteien erteilt werden, die bei der mündlichen Verhandlung durch
    Rechtsanwälte vertreten sind. ‚Nur‘ nennt eine notwendige Bedingung: Ohne anwaltliche Vertretung ist der Auftrag `ausgeschlossen`; mit Vertretung ist die Bedingung erfüllt, aber nicht hinreichend, die Befugnis
    (‚kann‘) bleibt Ermessen des Richters und der Text sagt nichts weiter (`nichtGeregelt`, nicht `besteht`). (Der Satz ist im Rechtsinformationssystem hinter der Abkürzung „§.“ in zwei Teile getrennt.)
    * @key p440/abs5/satz1
    * @key p440/abs5/satz2 -/
def schriftlicheFeststellungAuftragbar (anwaltlichVertretenInVerhandlung : Bool) : Ausgang :=
  if anwaltlichVertretenInVerhandlung then .nichtGeregelt else .ausgeschlossen

/-- **§ 440 Abs 6:** Die Höhe eines aufgetragenen Kostenvorschusses kann schon dann angefochten werden (§ 332 Abs 2), wenn der Gesamtbetrag der der Partei aufgetragenen Vorschüsse 2 000 Euro übersteigt
    (Beträge in Cent): bei mehr als 200 000 Cent `besteht` die sofortige Anfechtbarkeit; bei 200 000 Cent oder weniger regelt der Absatz nichts (§ 332 Abs 2 gilt unverändert).
    * @key p440/abs6 -/
def kostenvorschussSofortAnfechtbar (gesamtbetragDerVorschuesseCent : Nat) : Ausgang :=
  if gesamtbetragDerVorschuesseCent > 200000 then .besteht else .nichtGeregelt

/-! ## Einrede der Unzuständigkeit und Einlassung (§ 441) -/

/-- **§ 441 Satz 1:** Die Einrede der Unzuständigkeit des Gerichts hat der Beklagte vorzubringen, bevor er sich in die Verhandlung über die Hauptsache einlässt: vor der Einlassung `besteht` die rechtzeitige
    Einrede, nach der Einlassung ist sie `ausgeschlossen` (soweit nicht Satz 2 sie zulässt).
    * @key p441/t1/satz1 -/
def unzustaendigkeitseinredeRechtzeitig (eingelassen : Bool) : Ausgang :=
  if eingelassen then .ausgeschlossen else .besteht

/-- Der Beklagte lässt sich in die Verhandlung zur Hauptsache ein, wenn er das auf den Klagsanspruch bezügliche Vorbringen des Klägers beantwortet und Einwendungen gegen den Anspruch erhebt (OGH RS0041526:
    `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 441. -/
def einlassungInDieHauptsache (beantwortetKlagsvorbringen erhobenEinwendungenGegenAnspruch : Bool) : Ausgang :=
  if beantwortetKlagsvorbringen && erhobenEinwendungenGegenAnspruch then .besteht else .nichtGeregelt

/-- Die Einrede der Unzuständigkeit ist nach der Einlassung oder nach der ersten Tagsatzung verspätet und nicht zu berücksichtigen (OGH RS0039874, RS0039738: `ausgeschlossen`); ein Richterwechsel
    (§ 412) lässt sie nicht wieder aufleben, die befristeten, bis dahin versäumten Einreden können nicht nachgeholt werden (RS0039770; Satz `richterwechsel_belebt_einrede_nicht`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 441. -/
def unzustaendigkeitseinredeNachFristBeruecksichtigbar (eingelassenOderErsteTagsatzungAbgehalten : Bool) (_richterwechselMitNeuerVerhandlung : Bool) : Ausgang :=
  if eingelassenOderErsteTagsatzungAbgehalten then .ausgeschlossen else .nichtGeregelt

/-- **§ 441 Satz 2:** Nach Einlassung des Beklagten zur Hauptsache kann die Unzuständigkeit des Gerichts nur unter den Voraussetzungen des § 240 berücksichtigt werden: Das Modell ruft
    `Klagebeantwortung239.unzustaendigkeitBeruecksichtigbar` mit ‚nicht in der Klagebeantwortung geltend gemacht‘ auf (die Einlassung vor der Rüge steht dem Unterlassen gleich).
    * @key p441/t1/satz2 -/
def unzustaendigkeitNachEinlassungImBezirksgericht (durchVereinbarungZustaendigMachbar bereitsGeheilt : Bool) : Ausgang :=
  AustrianLawLean.ZPO.Klagebeantwortung239.unzustaendigkeitBeruecksichtigbar false durchVereinbarungZustaendigMachbar bereitsGeheilt

/-! ## Versäumungsurteil und Widerspruch (§§ 442, 442a) -/

/-- **§ 442:** Bleibt eine der Parteien von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, ist auf Antrag der erschienenen Partei ein
    Versäumungsurteil nach § 396 zu fällen. Das Modell führt die Lage auf `Versaeumungsurteil396.erledigung396` zurück: Die Säumnis ist ‚ausgeblieben und nicht eingelassen‘; über Schlüssigkeit und Widerlegung
    entscheiden die Wertungen (Standard `offen`, wie dort).
    * @key p442/t1 -/
def erledigung442 (ausgeblieben eingelassen antragDerErschienenen prozesseinredeUnerledigt : Bool) (klageSchluessig vorbringenWiderlegt : Wertung) : Erledigung396 :=
  erledigung396 ⟨antragDerErschienenen, prozesseinredeUnerledigt, if ausgeblieben && !eingelassen then Wertung.ja else Wertung.nein, klageSchluessig, vorbringenWiderlegt⟩

/-- Für einen Folgeprozess liegt bei einem zuvor ergangenen negativen Versäumungsurteil das Prozesshindernis der entschiedenen Sache nicht vor, weil der Klageabweisung im Vorprozess kein Tatsachensubstrat
    zugrunde lag (OGH RS0127561: `ausgeschlossen`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 442. -/
def entschiedeneSacheNachNegativemVersaeumungsurteil (vorprozessNegativesVersaeumungsurteil : Bool) : Ausgang :=
  if vorprozessNegativesVersaeumungsurteil then .ausgeschlossen else .nichtGeregelt

/-- Wird nach einer mündlichen Klagsausdehnung nur über den von neuem Vorbringen nicht betroffenen Teil (z. B. den ursprünglichen Klagsbetrag) ein Versäumungsurteil gefällt, ist die sofortige Fällung eines
    (Teil-)Versäumungsurteils möglich (OGH RS0123295: `besteht`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 442. -/
def teilversaeumungsurteilBeiKlagsausdehnung (muendlicheKlagsausdehnung urteilNurUeberNichtBetroffenenTeil : Bool) : Ausgang :=
  if muendlicheKlagsausdehnung && urteilNurUeberNichtBetroffenenTeil then .besteht else .nichtGeregelt

/-- Die Partei, gegen die das Versäumungsurteil ergeht. -/
inductive Partei442a where
  /-- Der Beklagte. -/
  | beklagter
  /-- Der Kläger (negatives Versäumungsurteil). -/
  | klaeger
  deriving DecidableEq, Repr

/-- Die Lage des Widerspruchs gegen ein Versäumungsurteil nach § 442 (Abs 1). Alle Felder sind Pflichtfelder. -/
structure Lage442a where
  /-- Die Partei, die den Widerspruch erheben will. -/
  partei : Partei442a
  /-- Die Partei hat in diesem Verfahren schon einmal Widerspruch gegen ein Versäumungsurteil erhoben (Satz 1 zweiter Halbsatz). -/
  schonEinmalWiderspruchGegenVersaeumungsurteil : Bool
  /-- Es wurde in dem Verfahren bereits Einspruch gegen einen (innerstaatlichen) Zahlungsbefehl erhoben (Satz 2). -/
  einspruchGegenZahlungsbefehl : Bool
  /-- Es wurde in dem Verfahren bereits Einspruch gegen einen Europäischen Zahlungsbefehl erhoben (Satz 2; OGH RS0130319). -/
  einspruchGegenEuropaeischenZahlungsbefehl : Bool
  /-- Es wurden in dem Verfahren bereits Einwendungen im Mandatsverfahren erhoben (Satz 2). -/
  einwendungenImMandatsverfahren : Bool
  /-- Es wurden in dem Verfahren bereits Einwendungen im Bestandverfahren erhoben (Satz 2). -/
  einwendungenImBestandverfahren : Bool
  /-- Das Versäumungsurteil betrifft (nur) den Umfang einer nach dem Einspruch erfolgten Klageausdehnung (OGH RS0124119). -/
  betrifftNurKlageausdehnung : Bool

/-- **§ 442a Abs 1 Satz 2:** Der Widerspruch ist ausgeschlossen, wenn in dem Verfahren bereits Einspruch gegen einen Zahlungsbefehl oder Einwendungen im Mandatsverfahren oder im Bestandverfahren erhoben wurden.
    Dem innerstaatlichen steht der Einspruch gegen den Europäischen Zahlungsbefehl gleich (OGH RS0130319; Satz `europaeischer_zahlungsbefehl_wie_innerstaatlicher`). Dehnt der Kläger nach dem Einspruch das
    Begehren aus und ergeht darüber ein Versäumungsurteil, ist der Widerspruch im Umfang der Klageausdehnung dennoch zulässig (RS0124119): dann schließt Satz 2 nicht aus (`nichtGeregelt`).
    * @key p442a/abs1/satz2 -/
def ausschlussNachVorverfahren (l : Lage442a) : Ausgang :=
  if l.betrifftNurKlageausdehnung then .nichtGeregelt
  else if l.einspruchGegenZahlungsbefehl || l.einspruchGegenEuropaeischenZahlungsbefehl || l.einwendungenImMandatsverfahren || l.einwendungenImBestandverfahren
  then .ausgeschlossen else .nichtGeregelt

/-- **§ 442a Abs 1 Satz 1:** Gegen ein Versäumungsurteil kann Widerspruch nach § 397a erhoben werden, es sei denn, die Partei hat in diesem Verfahren schon einmal Widerspruch gegen ein Versäumungsurteil
    erhoben: dann `ausgeschlossen`. Der Kläger hat auch im bezirksgerichtlichen Verfahren keinen Widerspruch gegen ein negatives Versäumungsurteil (OGH RS0120187, RWZ0000089: `ausgeschlossen`). Sonst, wenn
    Satz 2 nicht ausschließt, `besteht` der Widerspruch des Beklagten; schließt Satz 2 aus, ist er `ausgeschlossen`.
    * @key p442a/abs1/satz1 -/
def widerspruchGegenVersaeumungsurteil442 (l : Lage442a) : Ausgang :=
  if l.partei == .klaeger then .ausgeschlossen
  else if l.schonEinmalWiderspruchGegenVersaeumungsurteil then .ausgeschlossen
  else if ausschlussNachVorverfahren l == .ausgeschlossen then .ausgeschlossen
  else .besteht

/-- Der Widerspruch steht auch der Partei zu, die erschienen ist, aber trotz richterlicher Aufforderung nicht verhandelt oder sich nach dem Aufruf wieder entfernt (OGH RS0036666); das gleichgestellte
    Verhalten richtet sich nach `Versaeumungsurteil396.gleichgestelltDemAusbleiben`: `besteht` (die Voraussetzung ‚Säumnis‘ ist erfüllt) für ein gleichgestelltes Verhalten, sonst `nichtGeregelt`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 442a. -/
def saeumnisBeiVerhalten (v : Verhalten) : Ausgang := if gleichgestelltDemAusbleiben v then .besteht else .nichtGeregelt

/-- Für den Widerspruch sieht das Gesetz keine besonderen Formerfordernisse vor, insbesondere ist das Wort ‚Widerspruch‘ nicht erforderlich (OGH RS0039818): Ein als ‚Berufung‘ bezeichneter Schriftsatz
    ohne Berufungsantrag, der sich gegen ein in der ersten Tagsatzung ergangenes Versäumungsurteil wendet und die Anberaumung einer mündlichen Verhandlung beantragt, ist als Widerspruch anzusehen (RS0040919). Die
    Bezeichnung ändert daran nichts (Satz `bezeichnung_gleichgueltig`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 442a. -/
def alsWiderspruchAnzusehen (_bezeichnetAlsWiderspruch : Bool) (wendetSichGegenVersaeumungsurteil beantragtMuendlicheVerhandlung ohneBerufungsantrag : Bool) : Ausgang :=
  if wendetSichGegenVersaeumungsurteil && beantragtMuendlicheVerhandlung && ohneBerufungsantrag then .besteht else .nichtGeregelt

/-- **§ 442a Abs 2:** Der Beklagte hat Anspruch auf Ersatz der Kosten eines von ihm erhobenen Widerspruchs (§ 397a Abs 4) nur, wenn ihm das Gericht nach § 440 Abs 3 aufgetragen hatte, das darin Enthaltene
    in einem Schriftsatz vorzubringen: ohne Auftrag `ausgeschlossen`; mit Auftrag ist die Bedingung erfüllt, aber nicht hinreichend (`nichtGeregelt`; weitere Voraussetzungen nach § 397a Abs 4).
    * @key p442a/abs2 -/
def kostenersatzBeiWiderspruch (auftragNach440Abs3 : Bool) : Ausgang :=
  if auftragNach440Abs3 then .nichtGeregelt else .ausgeschlossen

/-! ## Sätze und Beispiele -/

/-- Ladung des Beklagten: vollständig nur mit allen Teilen; das Protokoll nur bei Ergänzung oder Richtigstellung; Versäumungsurteil über ein geändertes Begehren nur nach Zustellung des Protokolls. -/
theorem ladung438_beispiele :
    ladungDesBeklagtenVollstaendig ⟨true, true, false, false, true, true⟩ = .besteht ∧
    ladungDesBeklagtenVollstaendig ⟨true, true, true, true, true, true⟩ = .besteht ∧
    ladungDesBeklagtenVollstaendig ⟨true, true, true, false, true, true⟩ = .ausgeschlossen ∧
    ladungDesBeklagtenVollstaendig ⟨false, true, false, false, true, true⟩ = .ausgeschlossen ∧
    ladungDesBeklagtenVollstaendig ⟨true, false, false, false, true, true⟩ = .ausgeschlossen ∧
    ladungDesBeklagtenVollstaendig ⟨true, true, false, false, false, true⟩ = .ausgeschlossen ∧
    ladungDesBeklagtenVollstaendig ⟨true, true, false, false, true, false⟩ = .ausgeschlossen ∧
    versaeumungsurteilUeberGeaendertesBegehren true true false = .ausgeschlossen ∧
    versaeumungsurteilUeberGeaendertesBegehren true true true = .nichtGeregelt ∧
    versaeumungsurteilUeberGeaendertesBegehren true false false = .nichtGeregelt ∧
    versaeumungsurteilUeberGeaendertesBegehren false true false = .nichtGeregelt := by decide

/-- Gerichtstage: nur im Voraus festgesetzt und bekannt gemacht; Aufzeichnung im Protokoll; Verhandlung ohne Klage. -/
theorem gerichtstag439_beispiele :
    erscheinenOhneVorladung true true = .besteht ∧ erscheinenOhneVorladung true false = .nichtGeregelt ∧ erscheinenOhneVorladung false true = .nichtGeregelt ∧
    klagebegehrenImProtokollAufzuzeichnen true = .besteht ∧ klagebegehrenImProtokollAufzuzeichnen false = .nichtGeregelt ∧
    verhandlungOhneKlage true true = .besteht ∧ verhandlungOhneKlage true false = .nichtGeregelt ∧ verhandlungOhneKlage false true = .nichtGeregelt := by decide

/-- Besonderheiten der Vorbereitung nach § 440 (Abs 1 bis 3 und 5). -/
theorem vorbereitung440_beispiele :
    beweisverfahrenSchonInVorbereitenderTagsatzung .ja = .besteht ∧ beweisverfahrenSchonInVorbereitenderTagsatzung .nein = .nichtGeregelt ∧
    beweisverfahrenSchonInVorbereitenderTagsatzung .offen = .offen ∧
    vorbereitendeTagsatzungBeschraenkbar .ja = .besteht ∧ vorbereitendeTagsatzungBeschraenkbar .nein = .nichtGeregelt ∧ vorbereitendeTagsatzungBeschraenkbar .offen = .offen ∧
    paragraph258Abs2AnwendbarBeiBeschraenkung true = .ausgeschlossen ∧ paragraph258Abs2AnwendbarBeiBeschraenkung false = .nichtGeregelt ∧
    beantwortungspflichtDesBeklagtenAnwendbar true = .ausgeschlossen ∧ beantwortungspflichtDesBeklagtenAnwendbar false = .nichtGeregelt ∧
    wechselVorbereitenderSchriftsaetzeAuftragbar true true = .besteht ∧ wechselVorbereitenderSchriftsaetzeAuftragbar true false = .nichtGeregelt ∧
    wechselVorbereitenderSchriftsaetzeAuftragbar false true = .nichtGeregelt ∧ wechselVorbereitenderSchriftsaetzeAuftragbar false false = .nichtGeregelt ∧
    schriftlicheFeststellungAuftragbar true = .nichtGeregelt ∧ schriftlicheFeststellungAuftragbar false = .ausgeschlossen := by decide

/-- Grenze des Kostenvorschusses: erst über 2 000 Euro (200 000 Cent) ist die Höhe sofort anfechtbar. -/
theorem kostenvorschuss_grenze :
    kostenvorschussSofortAnfechtbar 200000 = .nichtGeregelt ∧ kostenvorschussSofortAnfechtbar 200001 = .besteht ∧
    kostenvorschussSofortAnfechtbar 0 = .nichtGeregelt := by decide

/-- Einrede der Unzuständigkeit: nur vor der Einlassung rechtzeitig; Einlassung nur mit Beantwortung und Einwendungen; nach Einlassung gilt § 240. -/
theorem einrede441_beispiele :
    unzustaendigkeitseinredeRechtzeitig false = .besteht ∧ unzustaendigkeitseinredeRechtzeitig true = .ausgeschlossen ∧
    einlassungInDieHauptsache true true = .besteht ∧ einlassungInDieHauptsache true false = .nichtGeregelt ∧ einlassungInDieHauptsache false true = .nichtGeregelt ∧
    unzustaendigkeitseinredeNachFristBeruecksichtigbar true false = .ausgeschlossen ∧ unzustaendigkeitseinredeNachFristBeruecksichtigbar false false = .nichtGeregelt ∧
    unzustaendigkeitNachEinlassungImBezirksgericht false false = .nichtGeregelt ∧ unzustaendigkeitNachEinlassungImBezirksgericht true false = .ausgeschlossen ∧
    unzustaendigkeitNachEinlassungImBezirksgericht false true = .ausgeschlossen ∧ unzustaendigkeitNachEinlassungImBezirksgericht true true = .ausgeschlossen := by decide

/-- Ein Richterwechsel lässt die verspätete Einrede der Unzuständigkeit nicht wieder aufleben. -/
theorem richterwechsel_belebt_einrede_nicht (e : Bool) :
    unzustaendigkeitseinredeNachFristBeruecksichtigbar e true = unzustaendigkeitseinredeNachFristBeruecksichtigbar e false := rfl

/-- Nach Einlassung nimmt § 441 Satz 2 die Rechtslage des § 240 an: Die Rüge ist nur berücksichtigbar, wenn sie noch nicht verloren ist. -/
theorem nach_einlassung441_wie_240 (v h : Bool) :
    unzustaendigkeitNachEinlassungImBezirksgericht v h = AustrianLawLean.ZPO.Klagebeantwortung239.unzustaendigkeitBeruecksichtigbar false v h := rfl

/-- Versäumungsurteil nach § 442: ohne Ausbleiben oder nach Einlassung keine Säumnis (nichts geregelt); ohne Antrag nichts geregelt; mit Säumnis und Antrag zählen Schlüssigkeit und Widerlegung (wie in § 396). -/
theorem versaeumungsurteil442_beispiele :
    erledigung442 true false true false .ja .nein = .versaeumungsurteilStattgebend ∧
    erledigung442 true false true false .nein .nein = .klageAbweisenMangelsSchluessigkeit ∧
    erledigung442 true false true false .offen .nein = .offen ∧
    erledigung442 true false true false .ja .ja = .nichtGeregelt ∧
    erledigung442 false false true false .ja .nein = .nichtGeregelt ∧
    erledigung442 true true true false .ja .nein = .nichtGeregelt ∧
    erledigung442 true false false false .ja .nein = .nichtGeregelt ∧
    erledigung442 true false true true .ja .nein = .keinVersaeumungsurteil := by decide

/-- § 442 verweist ohne eigene Zusätze auf § 396: Die Entscheidung stimmt mit der des § 396 überein, wenn dort die Säumnis feststeht. -/
theorem erledigung442_wie_396 (a p : Bool) (s v : Wertung) :
    erledigung442 true false a p s v = erledigung396 ⟨a, p, Wertung.ja, s, v⟩ := by
  simp [erledigung442]

/-- Folgeprozess, Teilversäumungsurteil, Einlassung. -/
theorem rechtsprechung442_beispiele :
    entschiedeneSacheNachNegativemVersaeumungsurteil true = .ausgeschlossen ∧ entschiedeneSacheNachNegativemVersaeumungsurteil false = .nichtGeregelt ∧
    teilversaeumungsurteilBeiKlagsausdehnung true true = .besteht ∧ teilversaeumungsurteilBeiKlagsausdehnung true false = .nichtGeregelt ∧
    teilversaeumungsurteilBeiKlagsausdehnung false true = .nichtGeregelt := by decide

/-- Eine Lage ohne besondere Merkmale: der Beklagte, kein früherer Widerspruch, kein Vorverfahren, keine Klageausdehnung. -/
def lageOhneBesonderheit : Lage442a := ⟨.beklagter, false, false, false, false, false, false⟩

/-- Widerspruch nach § 442a: Der Beklagte darf ohne Vorverfahren, die Partei nicht ein zweites Mal; der Kläger gegen ein negatives Versäumungsurteil nie. -/
theorem widerspruch442a_beispiele :
    widerspruchGegenVersaeumungsurteil442 lageOhneBesonderheit = .besteht ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with schonEinmalWiderspruchGegenVersaeumungsurteil := true } = .ausgeschlossen ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with partei := .klaeger } = .ausgeschlossen ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with einspruchGegenZahlungsbefehl := true } = .ausgeschlossen ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with einwendungenImMandatsverfahren := true } = .ausgeschlossen ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with einwendungenImBestandverfahren := true } = .ausgeschlossen ∧
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with einspruchGegenEuropaeischenZahlungsbefehl := true } = .ausgeschlossen ∧
    ausschlussNachVorverfahren lageOhneBesonderheit = .nichtGeregelt ∧
    ausschlussNachVorverfahren { lageOhneBesonderheit with einspruchGegenZahlungsbefehl := true } = .ausgeschlossen := by decide

/-- Ein Einspruch gegen den Europäischen Zahlungsbefehl schließt den Widerspruch ebenso aus wie der gegen den innerstaatlichen Zahlungsbefehl (OGH RS0130319). -/
theorem europaeischer_zahlungsbefehl_wie_innerstaatlicher (l : Lage442a) (h2 : l.betrifftNurKlageausdehnung = false) :
    ausschlussNachVorverfahren { l with einspruchGegenEuropaeischenZahlungsbefehl := true } =
      ausschlussNachVorverfahren { l with einspruchGegenZahlungsbefehl := true, einspruchGegenEuropaeischenZahlungsbefehl := false } := by
  simp [ausschlussNachVorverfahren, h2]

/-- Nach einer Klageausdehnung ist der Widerspruch im Umfang der Ausdehnung auch bei früherem Einspruch zulässig (OGH RS0124119): Satz 2 schließt dort nicht aus, auch wenn in der Sache Einspruch erhoben wurde. -/
theorem klageausdehnung_hebt_ausschluss_auf :
    widerspruchGegenVersaeumungsurteil442 { lageOhneBesonderheit with einspruchGegenZahlungsbefehl := true, betrifftNurKlageausdehnung := true } = .besteht := by decide

/-- Dem Ausbleiben gleichgestellte Verhaltensweisen; Umdeutung; Kosten. -/
theorem widerspruch_form_und_kosten_beispiele :
    saeumnisBeiVerhalten .nichtErschienen = .besteht ∧ saeumnisBeiVerhalten .erschienenAberNichtVerhandelt = .besteht ∧
    saeumnisBeiVerhalten .nachAufrufEntfernt = .besteht ∧ saeumnisBeiVerhalten .wegenBetragensEntfernt = .besteht ∧
    saeumnisBeiVerhalten .verhandelt = .nichtGeregelt ∧
    alsWiderspruchAnzusehen false true true true = .besteht ∧ alsWiderspruchAnzusehen false false true true = .nichtGeregelt ∧
    alsWiderspruchAnzusehen false true false true = .nichtGeregelt ∧ alsWiderspruchAnzusehen false true true false = .nichtGeregelt ∧
    kostenersatzBeiWiderspruch false = .ausgeschlossen ∧ kostenersatzBeiWiderspruch true = .nichtGeregelt := by decide

/-- Das Wort ‚Widerspruch‘ ist keine Voraussetzung für die Umdeutung. -/
theorem bezeichnung_gleichgueltig (a b c : Bool) :
    alsWiderspruchAnzusehen true a b c = alsWiderspruchAnzusehen false a b c := rfl

/-- Die Befugnis zur Beschränkung der Tagsatzung und die Tunlichkeit des Beweisverfahrens sind monoton in der Wertung. -/
theorem vorbereitung_monoton :
    Monoton vorbereitendeTagsatzungBeschraenkbar ∧ Monoton beweisverfahrenSchonInVorbereitenderTagsatzung := by
  constructor <;> (intro z z' h; simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *; cases z <;> cases z' <;> revert h <;> decide)

end AustrianLawLean.ZPO.Bezirksgericht438
