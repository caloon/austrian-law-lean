import AustrianLawLean.ZPO.Revisionsverfahren508

/-!
# Rekurs: Zulässigkeit, Besitzstörung, Berufungsverfahren, Erhebung (§§ 514 bis 520 ZPO)

Das Modul erfasst die Zulässigkeit des Rekurses gegen Beschlüsse und die Aufhebung aus Nichtigkeitsgründen (§ 514), die Verbindung nicht abgesondert anfechtbarer Beschwerden mit dem nächsten Rechtsmittel (§ 515), die Rekursbeschränkungen bei Streitgegenständen bis 2 700 Euro (ab Entscheidungen erster Instanz nach dem 31. Dezember 2026 bis 3 500 Euro) samt Kostenrekurs bis 50 Euro (§ 517), die Rechtsmittel im Besitzstörungsverfahren (§ 518), den Rekurs gegen Beschlüsse des Berufungsgerichts im Berufungsverfahren (§ 519) und die Erhebung des Rekurses mit Rechtsanwaltspflicht (§ 520). Zur Beschwer und zum Rechtsschutzinteresse siehe auch `Berufung461.beschwerVorhanden`; die Zulässigkeit der Revision in `Revisionszulaessigkeit502`; die Wertgrenzen der Bagatellberufung in `Verfahrensgang` (`grenzeBagatelle`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 514 (`NOR12020658`), § 515 (`NOR12020659`), § 517 (`NOR40124573`), § 518 (`NOR40106075`), § 519 (`NOR12020663`), § 520 (`NOR40124574`).

Zitate:
* **§ 514 ZPO:**
  * § 514 Abs 1: „Gegen Beschlüsse (Bescheide) ist, sofern das gegenwärtige Gesetz die Anfechtung derselben nicht ausschließt, der Recurs zulässig.“
  * § 514 Abs 2 Satz 1: „Mittels Recurses können Beschlüsse insbesondere auch aus den im §.“
  * § 514 Abs 2 Satz 2: „477 angegebenen Gründen aufgehoben werden.“
* **§ 515 ZPO:**
  * § 515: „In den Fällen, in welchen nach den Bestimmungen dieses Gesetzes gegen einen Beschluss ein abgesondertes Rechtsmittel versagt ist, können die Parteien ihre Beschwerden gegen diesen Beschluss mit dem gegen die nächstfolgende anfechtbare Entscheidung eingebrachten Rechtsmittel zur Geltung bringen.“
* **§ 517 ZPO:**
  * § 517 Abs 1 Satz 1: „Übersteigt der Streitgegenstand an Geld oder Geldeswert nicht den Betrag von 2 700 Euro, so kann nur gegen die folgenden Beschlüsse erster Instanz Rekurs ergriffen werden:“
  * § 517 Abs 1 Z 1: „wenn die Einleitung oder Fortsetzung des gesetzmäßigen Verfahrens über die Klage verweigert wurde;“
  * § 517 Abs 1 Z 2: „wenn über den Antrag auf Bestellung einer Sicherheit für die Processkosten oder auf Ergänzung dieser Sicherheit entschieden wurde;“
  * § 517 Abs 1 Z 3 Satz 1: „wenn dem Begehren um Erstreckung einer Tagsatzung unter Verletzung der Bestimmungen des §.“
  * § 517 Abs 1 Z 3 Satz 2: „134 stattgegeben wurde und der Beschluss zugleich gemäß §.“
  * § 517 Abs 1 Z 3 Satz 3: „141 anfechtbar ist;“
  * § 517 Abs 1 Z 4: „wenn ein Antrag auf Bewilligung der Wiedereinsetzung in den vorigen Stand wegen Versäumung einer Tagsatzung oder wegen Verstreichens der Frist zur Erhebung eines Rechtsmittels abgewiesen wurde;“
  * § 517 Abs 1 Z 5: „wenn über Prozeßkosten entschieden worden ist;“
  * § 517 Abs 1 Z 6: „wenn über die Aufhebung der Bestätigung der Vollstreckbarkeit entschieden worden ist (§ 7 Abs. 3 EO).“
  * § 517 Abs 2: „Abs. 1 gilt nicht für die im § 502 Abs. 5 Z 3 bezeichneten Streitigkeiten.“
  * § 517 Abs 3: „Ein Kostenrekurs ist jedenfalls unzulässig, wenn der Betrag, dessen Zuspruch oder Aberkennung beantragt wird, 50 Euro nicht übersteigt.“
* **§ 518 ZPO:**
  * § 518 Abs 1 Satz 1: „Im Verfahren über Klagen wegen Störung des Besitzstandes (§.“
  * § 518 Abs 1 Satz 2: „454) kann nur gegen Beschlüsse, durch welche die Einleitung oder Fortsetzung des Verfahrens über die Klage verweigert wird, und gegen den Endbeschluss Recurs ergriffen werden.“
  * § 518 Abs 1 Satz 3: „Der § 461 Abs. 2 gilt sinngemäß.“
  * § 518 Abs 2: „Beschwerden gegen alle anderen im Laufe des Verfahrens gefassten Beschlüsse, und insbesondere gegen die während des Verfahrens erlassenen einstweiligen Verfügungen sind mit dem gegen den Endbeschluss gerichteten Recurs zu verbinden.“
  * § 518 Abs 3: „Übersteigt der Wert des Streitgegenstandes nicht den Betrag von 2 700 Euro, so kann der Endbeschluß nur aus den im § 501 angeführten Gründen angefochten werden.“
* **§ 519 ZPO:**
  * § 519 Abs 1 Satz 1: „Gegen einen im Berufungsverfahren ergehenden Beschluß des Berufungsgerichts ist der Rekurs nur zulässig,“
  * § 519 Abs 1 Z 1: „soweit das Berufungsgericht die Klage oder die Berufung ohne Sachentscheidung aus formellen Gründen zurückgewiesen hat;“
  * § 519 Abs 1 Z 2: „soweit das Berufungsgericht das erstgerichtliche Urteil aufgehoben und dem Gericht erster Instanz eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen oder die Sache an ein anderes Berufungsgericht verwiesen und wenn es dabei ausgesprochen hat, daß der Rekurs an den Obersten Gerichtshof zulässig ist.“
  * § 519 Abs 2 Satz 1: „Das Berufungsgericht darf die Zulässigkeit des Rekurses nach Abs. 1 Z 2 nur aussprechen, wenn es die Voraussetzungen für gegeben erachtet, unter denen nach § 502 die Revision zulässig ist; dieser Ausspruch ist kurz zu begründen.“
  * § 519 Abs 2 Satz 2: „Im Fall eines solchen Ausspruchs ist das Verfahren in erster Instanz erst nach Rechtskraft des Aufhebungsbeschlusses fortzusetzen.“
  * § 519 Abs 2 Satz 3: „Über einen solchen Rekurs kann der Oberste Gerichtshof durch Urteil in der Sache selbst erkennen, wenn die Streitsache zur Entscheidung reif ist.“
* **§ 520 ZPO:**
  * § 520 Abs 1 Satz 1: „Der Recurs wird durch Überreichung eines Schriftsatzes (Recursschrift) bei dem Gerichte erhoben, dessen Beschluss angefochten wird, dessen Vorsteher den angefochtenen Beschluss erlassen hat oder dem der Vorsitzende des Senates, der beauftragte oder ersuchte Richter angehört hat, gegen dessen Beschluss Recurs ergriffen wird; doch sind Rekurse gegen Entscheidungen der zweiten Instanz beim Gerichte erster Instanz zu überreichen.“
  * § 520 Abs 1 Satz 2: „Rekurse müssen mit der Unterschrift eines Rechtsanwalts versehen sein.“
  * § 520 Abs 2: „Wenn ein Beschluß wegen der ihm zugrunde liegenden unrichtigen rechtlichen Beurteilung mit Rekurs angefochten wird, ist der § 506 Abs. 2 entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 514 (273 Treffer), § 515 (34 Treffer), § 517 (41 Treffer), § 518 (8 Treffer), § 519 (312 Treffer), § 520 (122 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 514, 515, 517, 519 und 520 sind die zehn gelesenen nur ein Ausschnitt). Zusätzlich gelesen aus den Abfragen zu §§ 501 und 507: RS0117339 und RS0043676, weil sie den Rekurs gegen Beschlüsse des Berufungsgerichts betreffen. Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze der §§ 517 und 518 sind sehr alt (letzte Entscheidung vor 2000); sie sind bei den Lesarten und in den Einordnungen als solche gekennzeichnet. Rechtssätze im Wortlaut:
* § 514, OGH **RS0042059** (`ECLI:AT:OGH0002:1978:RS0042059`, 4Ob75/78; 8Ob544/80; 4Ob15/81; 2026-10-28): »Die Entscheidung eines funktionell unzuständigen Gerichtes ist als nichtig aufzuheben (hier hatte das Rekursgericht die zur Frage der sachlichen Zuständigkeit ergangene Entscheidung des Erstgerichtes zu überprüfen und war für eine nun erforderliche, aber noch nicht ergangene Entscheidung über die Einrede der örtlichen Unzuständigkeit funktionell nicht zuständig).« Einordnung: Die Entscheidung eines funktionell unzuständigen Gerichts ist als nichtig aufzuheben (Beispiel aus dem Rekursverfahren); Folge der Unzuständigkeit, nicht modelliert.
* § 514, OGH **RS0040285** (`ECLI:AT:OGH0002:1950:RS0040285`, 1Ob213/50; 2Ob406/57; 3Ob127/59; 2026-10-19): »Hat das Erstgericht die Klage wegen Unzulässigkeit des Rechtsweges unrichtigerweise in Urteilsform zurückgewiesen, so steht dagegen nur der Rekurs offen und wird die Bestimmung des § 528 ZPO hiedurch nicht ausgeschlossen (siehe auch JBl 1947/173; GlUNF 3988 und 4009).« Einordnung: Weist das Erstgericht die Klage wegen Unzulässigkeit des Rechtswegs unrichtig in Urteilsform zurück, steht nur der Rekurs offen; Entscheidungsform, nicht modelliert (siehe RS0041859).
* § 514, OGH **RS0041859** (`ECLI:AT:OGH0002:1955:RS0041859`, 1Ob326/55; 6Ob280/62; 6Ob292/62; 2026-10-19): »Vergreift sich ein Gericht in der Entscheidungsform, in der Weise, daß dadurch die Rechtsmittelzulässigkeit eingeschränkt wird, so wird ein der Form nach unzulässiges dem Inhalt der Entscheidung aber entsprechendes Rechtsmittel wohl dennoch als zulässig zu betrachten sein, denn in der Einbringung des dem Inhalt entsprechenden Rechtsmittels liegt schon ein Bekämpfen der Form, die auch selbständig durch ein Rechtsmittel erfolgen könnte.« Einordnung: Vergreift sich ein Gericht in der Entscheidungsform, ist ein dem Inhalt entsprechendes Rechtsmittel zulässig; Entscheidungsform, nicht modelliert.
* § 514, OGH **RS0002396** (`ECLI:AT:OGH0002:1964:RS0002396`, 3Ob65/64; 3Ob69/64; 1Ob171/64; 2026-10-01): »Das bezüglich der Hauptsache fehlende Anfechtungsinteresse kann nicht durch das Interesse an der Beseitigung der Kostenentscheidung der zweiten Instanz ersetzt werden.« Einordnung: Das fehlende Anfechtungsinteresse in der Hauptsache wird nicht durch das Interesse an der Kostenentscheidung ersetzt; Wertung des Anfechtungsinteresses, nicht modelliert (Eingabe `rechtsschutzinteresse`).
* § 514, OGH **RS0036258** (`ECLI:AT:OGH0002:1973:RS0036258`, 5Ob91/73; 7Ob182/73; 4Ob552/75; 2026-10-01): »Die unrichtige Benennung eines Rechtsmittels hindert nicht dessen Behandlung in einer dem Gesetz entsprechenden Weise.« Einordnung: Die unrichtige Benennung eines Rechtsmittels hindert nicht dessen Behandlung in einer dem Gesetz entsprechenden Weise; modelliert in `unrichtigeBenennungHindert514`.
* § 514, OGH **RS0002495** (`ECLI:AT:OGH0002:1973:RS0002495`, 3Ob137/73; 8Ob272/73; 3Ob31/74; 2026-09-30): »Das für die Zulässigkeit des Rechtsmittels im Zeitpunkt der Rechtsmittelentscheidung erforderliche Rechtsschutzinteresse fehlt, wenn der Entscheidung nur mehr theoretisch-abstrakte Bedeutung zukäme, da es nicht Aufgabe der Rechtsmittelinstanzen ist, über bloß theoretisch bedeutsame Fragen abzusprechen (ebenso Heller - Berger - Stix 648, Pollak System 2. Auflage 576, MietSlg 21957 ua).« Einordnung: Das Rechtsschutzinteresse fehlt, wenn der Entscheidung nur theoretisch-abstrakte Bedeutung zukäme; modelliert als Eingabe `rechtsschutzinteresse` in `rekursZulaessig514` (Spannung „Ergänzung“).
* § 514, OGH **RS0043917** (`ECLI:AT:OGH0002:1983:RS0043917`, 3Ob143/83; 3Ob53/86; 1Ob622/87; 2026-09-29): »Eine Beschwer liegt dann vor, wenn die gefällte Entscheidung von der beantragten zu Ungunsten des Rechtsmittelwerbers abweicht (Fasching IV 13 und 15 f).« Einordnung: Eine Beschwer liegt vor, wenn die Entscheidung von der beantragten zu Ungunsten des Rechtsmittelwerbers abweicht; modelliert in `Berufung461.beschwerVorhanden`, hier als Eingabe `beschwer`.
* § 514, OGH **RS0041746** (`ECLI:AT:OGH0002:1972:RS0041746`, 6Ob179/72; 1Ob39/73; 4Ob615/75; 2026-09-29): »Eine Beschwer liegt dann vor, wenn der Rechtsmittelwerber in seinem Rechtsschutzbegehren durch die angefochtene Entscheidung beeinträchtigt wird, er also ein Bedürfnis auf Rechtsschutz gegenüber der angefochtenen Entscheidung hat. Der Kläger kann sich durch die Zurückweisung des Rekurses des Beklagten nicht beschwert erachten.« Einordnung: Eine Beschwer liegt vor, wenn der Rechtsmittelwerber in seinem Rechtsschutzbegehren beeinträchtigt wird; modelliert als Eingabe `beschwer` in `rekursZulaessig514` (Spannung „Ergänzung“).
* § 514, OGH **RS0041679** (`ECLI:AT:OGH0002:1964:RS0041679`, 6Ob195/64; 8Ob261/66; 8Ob114/70; 2026-09-29): »Nach ständiger Rechtsprechung ist das Rechtsmittel nicht erst nach Zustellung der Entscheidung, sondern schon von dem Zeitpunkt an zulässig, in dem die Bindung des Gerichtes an seine Entscheidung eingetreten ist (vgl SZ XXI/2).« Einordnung: Das Rechtsmittel ist schon ab der Bindung des Gerichts an seine Entscheidung zulässig, nicht erst ab der Zustellung; modelliert in `rekursSchonNachBindung514`.
* § 514, OGH **RS0118925** (`ECLI:AT:OGH0002:2004:RS0118925`, 8Ob32/04w; 5Ob128/07w; 3Ob67/08m; 2026-09-29): »Materielle Beschwer bedeutet, dass derjenige ein Rechtsmittel erheben kann, der behauptet, dass seine rechtlich geschützten Interessen durch den angefochtenen Beschluss unmittelbar beeinträchtigt werden, das heißt in dessen Rechtssphäre nachteilig eingegriffen wird.« Einordnung: Materielle Beschwer: Die rechtlich geschützten Interessen müssen unmittelbar beeinträchtigt sein; Wertung der Eingabe `beschwer`, nicht eigens modelliert.
* § 515, OGH **RS0143794** (`ECLI:AT:OGH0002:2026:RS0143794`, 10Ob30/26y; 2026-06-30): »Die Zurückweisung eines nach Schluss der mündlichen Verhandlung eingebrachten Schriftsatzes kann durch ein abgesondertes Rechtsmittel nicht angefochten werden. Hier kann die Zurückweisung aber in der Berufung bzw in der Revision geltend gemacht werden, wobei die Behandlung des gleichzeitig mit der Revision eingebrachten Revisionsrekurses als Teil der Revision geboten ist.« Einordnung: Die Zurückweisung eines nach Schluss der mündlichen Verhandlung eingebrachten Schriftsatzes ist nur mit Berufung oder Revision anfechtbar; Beispiel für `beschwerdeMitNaechstemRechtsmittel515`, nicht eigens modelliert.
* § 515, OGH **RS0040543** (`ECLI:AT:OGH0002:1967:RS0040543`, 5Ob208/67; 6Ob1/02v; 1Ob231/22k; 2026-04-21): »Gegen die hier aufgezählten Entscheidungen ist kein abgesondertes Rechtsmittel zulässig, daher auch nicht gegen den Ausspruch, daß die Weigerung eines Zeugen, auszusagen, unrechtmäßig sei. Dieser Grundsatz erfährt nur dann eine Einschränkung, wenn in dieser Sache keine weiteren anfechtbaren Entscheidungen zu erwarten sind. Die Zustellung einer nicht abgesondert anfechtbaren Entscheidung eröffnet noch kein weiteres Rekursrecht.« Einordnung: Gegen die aufgezählten Entscheidungen ist kein abgesondertes Rechtsmittel zulässig, außer es sind keine weiteren anfechtbaren Entscheidungen zu erwarten; modelliert in `selbstaendigesRechtsmittel515` (Spannung „Einschränkung“).
* § 515, OGH **RS0043986** (`ECLI:AT:OGH0002:1975:RS0043986`, 1Ob145/75 (1Ob230/75; 1Ob231/75); 5Ob893/76; 2026-04-15): »Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt sind unanfechtbar. Sie können daher auch nicht mit verbundenem Rekurs (§ 515 ZPO) bekämpft werden.« Einordnung: Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt sind unanfechtbar, auch nicht mit verbundenem Rekurs; modelliert in `beschwerdeMitNaechstemRechtsmittel515` (Eingabe `ueberhauptUnanfechtbar`).
* § 515, OGH **RS0043969** (`ECLI:AT:OGH0002:1950:RS0043969`, 2Ob638/50; 2Ob315/58; 7Ob191/69; 2026-03-26): »Hat das Rekursgericht über einen Rekurs gegen einen Beschluss, gegen den ein abgesondertes Rechtsmittel nicht stattfindet, entschieden, so ist der dagegen erhobene Revisionsrekurs zulässig und in Abänderung des rekursgerichtlichen Beschlusses das Rechtsmittel gegen die erstinstanzliche Entscheidung zurückzuweisen.« Einordnung: Hat das Rekursgericht über einen nicht abgesondert anfechtbaren Beschluss entschieden, ist der Revisionsrekurs zulässig; Folge der Entscheidung des Rekursgerichts, im Modul `Revisionsrekurs526` behandelt.
* § 515, OGH **RS0115201** (`ECLI:AT:OGH0002:2001:RS0115201`, 4Ob83/01m; 1Ob156/06g; 5Ob116/08g; 2026-03-26): »Entscheidet ein Rekursgericht über den Rekurs gegen einen nicht abgesondert anfechtbaren Beschluss meritorisch statt ihn als unzulässig zurückzuweisen, ist diese Entscheidung mangels funktioneller Zuständigkeit mit Nichtigkeit behaftet.« Einordnung: Entscheidet das Rekursgericht meritorisch über einen nicht abgesondert anfechtbaren Beschluss, ist die Entscheidung mangels funktioneller Zuständigkeit nichtig; Folge, nicht modelliert.
* § 515, OGH **RS0035518** (`ECLI:AT:OGH0002:1952:RS0035518`, 2Ob285/52; 4Ob26/66; 1Ob592/76; 2025-10-30): »Ein nach dem Gesetze bis zur nächstfolgenden anfechtbaren Entscheidung aufgeschobener Rekurs kann auch selbständig überreicht werden, wenn infolge Abschlusses der Hauptsache eine weitere anfechtbare Entscheidung nicht mehr erfließen kann (Spruch 215). Einer Partei, der durch den Beschluss auf Zulassung eines Nebenintervenienten keinerlei Verpflichtungen auferlegt oder sonstige Nachteile entstanden sind, mangelt jedoch die Rekurslegitimation.« Einordnung: Ein aufgeschobener Rekurs kann selbständig überreicht werden, wenn keine weitere anfechtbare Entscheidung mehr ergehen kann; modelliert in `selbstaendigesRechtsmittel515` (Spannung „Einschränkung“).
* § 515, OGH **RS0043719** (`ECLI:AT:OGH0002:1966:RS0043719`, 6Ob374/66; 4Ob93/67; 5Ob124/71; 2025-09-18): »Wird eine Entscheidung, gegen die ein abgesondertes Rechtsmittel nicht zulässig ist, mit einer anderen Entscheidung in einem Beschluss vereinigt, so kann der Rekurs gegen die erstbezeichnete mit dem gegen die letztbezeichnete Entscheidung zulässigerweise eingebrachten Rechtsmittel verbunden werden (ZBl 1928/105).« Einordnung: Werden eine nicht abgesondert anfechtbare und eine anfechtbare Entscheidung in einem Beschluss vereinigt, kann der Rekurs gegen die erste mit dem gegen die zweite verbunden werden; durch `beschwerdeMitNaechstemRechtsmittel515` abgedeckt, nicht eigens modelliert.
* § 515, OGH **RS0043724** (`ECLI:AT:OGH0002:1979:RS0043724`, 6Ob685/79; 4Ob58/80; 1Ob637/81; 2025-09-18): »Ein vom Gericht zweiter Instanz gefällter nicht abgesondert anfechtbarer Beschluss kann erst gemeinsam mit der nächsten abgesondert anfechtbaren Entscheidung des Gerichtes zweiter Instanz im Rechtsmittelweg bekämpft werden.« Einordnung: Ein zweitinstanzlicher nicht abgesondert anfechtbarer Beschluss kann erst mit der nächsten abgesondert anfechtbaren Entscheidung der zweiten Instanz bekämpft werden; durch `beschwerdeMitNaechstemRechtsmittel515` abgedeckt.
* § 515, OGH **RS0037071** (`ECLI:AT:OGH0002:1966:RS0037071`, 8Ob157/66; 6Ob223/66; 1Ob119/70; 2025-06-26): »Die (vom Erstgericht ausgesprochene) Ablehnung eines Antrages auf Verfahrensunterbrechung ist nicht bloß mit einem abgesonderten Rechtsmittel nicht bekämpfbar, sondern überhaupt unanfechtbar. § 515 ZPO ist daher nicht anwendbar.« Einordnung: Die Ablehnung eines Antrags auf Verfahrensunterbrechung ist überhaupt unanfechtbar, § 515 daher nicht anwendbar; modelliert in `beschwerdeMitNaechstemRechtsmittel515` (Eingabe `ueberhauptUnanfechtbar`).
* § 515, OGH **RS0110741** (`ECLI:AT:OGH0002:1998:RS0110741`, 6Ob113/98f; 7Ob139/00t; 6Ob76/06d; 2024-11-21): »Auch nach der WGN 1997 ist daran festzuhalten, dass die bisherige Rechtsprechung, im Verfahren außer Streitsachen gelten die Regeln des § 366 ZPO über die Anfechtung der Ablehnung von Sachverständigen, weitergeführt wird.« Einordnung: Im Verfahren außer Streitsachen gelten die Regeln des § 366 ZPO über die Anfechtung der Ablehnung von Sachverständigen weiter; betrifft das Außerstreitverfahren, nicht modelliert.
* § 517, OGH **RS0115511** (`ECLI:AT:OGH0002:2001:RS0115511`, 1Ob109/01p; 3Ob106/07w; 2Ob98/08p; 2026-06-02): »Die Rechtsmittelbeschränkungen des § 528 ZPO beziehen sich nur auf Entscheidungen des Rekursgerichts, mit denen über ein an dieses gerichtetes Rechtsmittel abgesprochen wird, nicht aber auf solche, die das Gericht zweiter Instanz nur "im Rahmen" eines Rekursverfahrens, somit funktionell als Erstgericht trifft.« Einordnung: Die Rechtsmittelbeschränkungen des § 528 beziehen sich nur auf Entscheidungen des Rekursgerichts über ein an dieses gerichtetes Rechtsmittel; betrifft § 528, im Modul `Revisionsrekurs526` behandelt.
* § 517, OGH **RS0112633** (`ECLI:AT:OGH0002:1999:RS0112633`, 1Ob138/99x; 1Ob99/03w; 8Ob116/04y; 2026-06-02): »Auf einen Beschluss des Berufungsgerichts, mit dem eine nach seiner Ansicht jedenfalls unzulässige Revision zurückgewiesen wurde, sind die Rechtsmittelbeschränkungen nach § 519 Abs 1 ZPO, § 528 ZPO nicht anwendbar; ein solcher bereits im Revisionsverfahren erlassener Beschluss ist vielmehr zufolge § 514 Abs 1 ZPO bekämpfbar.« Einordnung: Auf den Beschluss, mit dem das Berufungsgericht eine unzulässige Revision zurückweist, sind §§ 519 Abs 1 und 528 nicht anwendbar; er ist nach § 514 Abs 1 bekämpfbar; modelliert in `rekursNachAbs1Von519` (Eingabe `imBerufungsverfahren`).
* § 517, OGH **RS0116349** (`ECLI:AT:OGH0002:2002:RS0116349`, 1Ob80/02z; 1Ob233/02z; 1Ob289/03m; 2026-06-02): »Entscheidungen des Oberlandesgerichtes in Delegierungsfragen, die in Wahrnehmung einer erstgerichtlichen Funktion ergingen, sind ungeachtet des Vorliegens einer erheblichen Rechtsfrage im Sinne des § 528 Abs 1 ZPO bekämpfbar, soweit einer Anrufung des Obersten Gerichtshofs nicht der Anfechtungsausschluss des § 517 ZPO entgegensteht.« Einordnung: Entscheidungen des Oberlandesgerichts in Delegierungsfragen in erstgerichtlicher Funktion sind bekämpfbar, soweit nicht § 517 entgegensteht; betrifft die Delegierung, nicht modelliert.
* § 517, OLG **RL0000260** (`ECLI:AT:OLG0459:2025:RL0000260`, 1R11/25f; 2025-02-13): »Bei einer formellen Streitgenossenschaft iSd § 11 Z 2 ZPO (RS0110982) ist die Zulässigkeit des Kostenrekurses für jeden Streitgenossen gesondert zu beurteilen.« Einordnung: Bei formeller Streitgenossenschaft ist die Zulässigkeit des Kostenrekurses für jeden Streitgenossen gesondert zu beurteilen; Eingabe betragCent (Betrag in Cent) in `kostenrekursGrenze517` ist dann der Betrag je Streitgenosse, nicht eigens modelliert.
* § 517, OLG **RL0000223** (`ECLI:AT:OLG0459:2023:RL0000223`, 1R55/23y; 2023-05-11): »Auch eine Berufung im Kostenpunkt unterliegt der Zulässigkeitsvoraussetzung des § 517 Abs 3 ZPO.« Einordnung: Auch eine Berufung im Kostenpunkt unterliegt der Voraussetzung des § 517 Abs 3 (Oberlandesgericht); modelliert in `kostenrekursGrenze517` (Lesart Rechtsprechung, Spannung „Analogie“).
* § 517, OLG **RW0000990** (`ECLI:AT:OLG0009:2021:RW0000990`, 33R2/21p; 2021-01-26): »Die Rekursbeschränkung des § 517 ZPO gilt auch für Rekurse nach § 332 Abs 2 ZPO (Höhe des Kostenvorschusses), weil keine „Entscheidung über die Prozesskosten“ betroffen ist. Maßgeblich ist der Streitwert in der Hauptsache, nicht die Höhe des Kostenvorschusses.« Einordnung: Die Rekursbeschränkung gilt auch für Rekurse nach § 332 Abs 2 (Höhe des Kostenvorschusses); maßgeblich ist der Streitwert der Hauptsache; modelliert als Eingabe `streitgegenstandDerHauptsache` in `rekursNachAbs1Von517`.
* § 517, OGH **RS0133452** (`ECLI:AT:OGH0002:2020:RS0133452`, 6Ob134/20d; 2020-12-16): »Eine allenfalls vorgenommene Bewertung durch den Kläger ist unbeachtlich und eine Anwendung der Anfechtungsbeschränkungen der §§ 501, 517 ZPO kommt nicht in Betracht, wenn der Streitgegenstand nicht vermögensrechtlicher Natur ist.« Einordnung: Bei nicht vermögensrechtlichem Streitgegenstand kommen die Anfechtungsbeschränkungen der §§ 501 und 517 nicht in Betracht; modelliert als Eingabe `vermoegensrechtlich` in `rekursNachAbs1Von517`.
* § 517, Landesgericht **RWH0000066** (`ECLI:AT:LG00007:2019:RWH0000066`, 60R108/19s; 2019-11-22): »Gegen einen Beschluss mit welchem die Klage (Antrag auf Erlassung eines Europäischen Zahlungsbefehls) gemäß § 252 Abs 3 ZPO zurückgewiesen wird, weil nach dem Einspruch gegen den Europäischen Zahlungsbefehl nicht fristgerecht ein zuständiges Gericht namhaft gemacht wurde, ist ein Rekurs gemäß § 517 Abs 1 Z 1 ZPO zulässig, da kein Fall des Art 11 EuMahnVO vorliegt.« Einordnung: Gegen die Zurückweisung der Klage (Antrag auf Europäischen Zahlungsbefehl) nach § 252 Abs 3 ist ein Rekurs nach § 517 Abs 1 Z 1 zulässig (Landesgericht, ein Beispiel); Beispiel für Z 1, nicht eigens modelliert.
* § 517, Landesgericht **RSA0000054** (`ECLI:AT:LG00569:2019:RSA0000054`, 21R146/19w; 2019-08-29): »Die Rechtsmittelbeschränkung des § 517 Abs 3 ZPO (Unzulässigkeit eines Kostenrekurses bei einem EUR 50 nicht übersteigendem Anfechtungsinteresse) gilt analog auch im Außerstreitverfahren.« Einordnung: Die Beschränkung des Abs 3 gilt analog auch im Außerstreitverfahren (Landesgericht); modelliert in `kostenrekursGrenze517` (Lesart Rechtsprechung, Spannung „Analogie“).
* § 517, Landesgericht **RSA0000055** (`ECLI:AT:LG00569:2019:RSA0000055`, 21R146/19w; 2019-08-29): »Die im Außerstreitverfahren analog geltende Rechtsmittelbeschränkung des § 517 Abs 3 ZPO (Unzulässigkeit eines Kostenrekurses bei einem EUR 50 nicht übersteigendem Anfechtungsinteresse) gilt auch für Entscheidungen über die Gebühr des Gerichtskommissärs.« Einordnung: Die im Außerstreitverfahren analog geltende Beschränkung gilt auch für die Gebühr des Gerichtskommissärs (Landesgericht); Einzelfall, nicht eigens modelliert.
* § 518, OGH **RS0005596** (`ECLI:AT:OGH0002:1950:RS0005596`, 3Ob219/50; 3Ob607/76; 3Ob176/98y; 2026-01-20): »Im Besitzstörungsverfahren ist ein Revisionsrekurs unter allen Umständen unzulässig, so auch dann, wenn es sich um die Aufhebung einer EV und um die Ausfolgung einer erlegten Sicherheit handelt. Auch ein Rechtskraftvorbehalt des Rekursgerichtes vermag hieran nichts zu ändern.« Einordnung: Im Besitzstörungsverfahren ist ein Revisionsrekurs unter allen Umständen unzulässig, auch bei Rechtskraftvorbehalt; betrifft § 528, im Modul `Revisionsrekurs526` behandelt.
* § 518, OGH **RS0005110** (`ECLI:AT:OGH0002:1948:RS0005110`, 1Ob321/48; 2Ob452/49; 2Ob312/48; 2003-10-23): »Einstweilige Verfügungen, die in einem Besitzstörungsverfahren erlassen werden, sind in jedem Falle nach den Bestimmungen der §§ 458 und 518 Abs 2 ZPO zu beurteilen, auch dann, wenn sie auf Grund eines Antrages bewilligt werden, der schon in der Klage gestellt und auf die §§ 378 und 381 EO gegründet wird.« Einordnung: Einstweilige Verfügungen im Besitzstörungsverfahren sind in jedem Fall nach §§ 458 und 518 Abs 2 zu beurteilen, auch wenn sie auf einen Antrag in der Klage bewilligt werden (letzte Entscheidung 2003); modelliert in `beschwerdeMitEndbeschlussVerbinden518` (Lesart `jede`, Spannung „Höchstgericht“).
* § 518, Landesgericht **RES0000004** (`ECLI:AT:LG00309:2003:RES0000004`, 13R50/03f; 2003-04-24): »Für die Rechtzeitigkeit einer Besitzstörungsklage ist der Kläger aufgrund seiner größeren "Nähe zum Beweis" beweispflichtig. Da die entscheidende Tatsache des Zeitpunktes der Kenntnis von der Störung in seiner Sphäre liegt und er den Beweis wesentlich leichter erbringen kann, trifft ihn diesbezüglich die Beweislast.« Einordnung: Der Kläger trägt die Beweislast für die Rechtzeitigkeit der Besitzstörungsklage (Landesgericht, 2003); Beweislast, nicht modelliert.
* § 518, OGH **RS0043786** (`ECLI:AT:OGH0002:1967:RS0043786`, 6Ob230/67; 1Ob535/84; 7Ob141/98f; 1998-05-19): »Die Bestimmung des § 518 Abs 1 ZPO, wonach im Besitzstörungsverfahren ein abgesonderter Rekurs unter anderem gegen Beschlüsse zulässig ist, durch welche die Einleitung oder Fortsetzung des Verfahrens verweigert wird, ist nur auf Beschlüsse anwendbar, die in erster Instanz gefaßt werden. Ergehen derartige Beschlüsse in zweiter Instanz, dann ist der Rekurs gemäß § 528 Abs 1 ZPO unzulässig.« Einordnung: Abs 1 gilt nur für Beschlüsse erster Instanz; ergehen sie in zweiter Instanz, ist der Rekurs nach § 528 Abs 1 unzulässig (letzte Entscheidung 1998); modelliert als Eingabe ersteInstanz (Entscheidung erster Instanz) in `rekursImBesitzstoerungsverfahren518`.
* § 518, OGH **RS0043790** (`ECLI:AT:OGH0002:1967:RS0043790`, 6Ob230/67; 1967-09-21): »Hat das Rekursgericht im Besitzstörungsverfahren ausgesprochen, daß das Verfahren gemäß § 7 Abs 1 KO unterbrochen ist, dann ist dagegen ein Rechtsmittel nicht zulässig.« Einordnung: Gegen den Ausspruch des Rekursgerichts, das Verfahren sei unterbrochen, ist ein Rechtsmittel nicht zulässig (1967); Folge nach § 528, nicht modelliert.
* § 518, OGH **RS0043793** (`ECLI:AT:OGH0002:1949:RS0043793`, 2Ob452/49; 1949-10-14): »Rechtsmittel gegen eine auf Grund der Besitzstörungsklage vor der Verhandlung erlassene einstweilige Verfügung nicht zulässig.« Einordnung: Rechtsmittel gegen eine auf Grund der Besitzstörungsklage vor der Verhandlung erlassene einstweilige Verfügung nicht zulässig (1949); bestätigt Abs 2, nicht eigens modelliert.
* § 518, OGH **RS0005303** (`ECLI:AT:OGH0002:1948:RS0005303`, 2Ob312/48; 1Ob321/48; 1948-10-12): »Die Rechtsmittelbeschränkung in § 518 Abs 2 ZPO gilt nur für einstweilige Vorkehrungen auf Grund der Verhandlung gemäß § 458 ZPO, nicht aber für einstweilige Verfügungen, die auf Grund eines in der Klage gestellten Antrages erlassen werden.« Einordnung: Die Beschränkung des Abs 2 gilt nur für einstweilige Vorkehrungen auf Grund der Verhandlung nach § 458, nicht für einstweilige Verfügungen auf Antrag in der Klage (1948, einzige Entscheidung); modelliert in `beschwerdeMitEndbeschlussVerbinden518` (Lesart `nurAufGrundDerVerhandlung`, Spannung „Höchstgericht“).
* § 518, OGH **RS0041629** (`ECLI:AT:OGH0002:1923:RS0041629`, 2Ob153/23; 1923-03-06): »Unzulässigkeit des abgesonderten Rekurses gegen eine einstweilige Verfügung im Sinne des § 458 ZPO.« Einordnung: Unzulässigkeit des abgesonderten Rekurses gegen eine einstweilige Verfügung im Sinn des § 458 (1923, einzige Entscheidung); bestätigt Abs 2, nicht eigens modelliert.
* § 519, OGH **RS0043796** (`ECLI:AT:OGH0002:1993:RS0043796`, 5Ob559/93; 4Ob557/95; 7Ob99/05t; 2026-10-22): »Solange der angefochtene vom Berufungsgericht im Rahmen des Berufungsverfahrens gefaßte Beschluß keine der in § 519 Abs 1 Z 1 und 2 ZPO genannten Tatbestände erfüllt, ist er unanfechtbar (hier: Verwerfung einer Berufung gemäß § 417 Z 4 ZPO).« Einordnung: Solange der Beschluss des Berufungsgerichts keinen Tatbestand des Abs 1 Z 1 oder 2 erfüllt, ist er unanfechtbar; modelliert in `rekursNachAbs1Von519`.
* § 519, OGH **RS0043822** (`ECLI:AT:OGH0002:1981:RS0043822`, 6Ob599/81; 1Ob313/99g; 6Ob260/01f; 2026-10-20): »Hat das Berufungsgericht die Nichtigkeitsberufung mit Beschluss als unbegründet zurückgewiesen oder abgewiesen, so kann es nicht durch Beifügung eines Rechtskraftvorbehalts eine Anfechtungsmöglichkeit eröffnen. Ein trotzdem gesetzter Rechtskraftvorbehalt ist wirkungslos. Dies gilt auch dann, wenn infolge einer auch aus anderen Gründen erhobenen Berufung das erstgerichtliche Urteil wegen Verfahrensmängeln oder Feststellungsmängeln aufgehoben und dem Aufhebungsbeschluss ein Rechtskraftvorbehalt beigefügt wird. Die die Nichtigkeitsberufung verwerfende Entscheidung ist jedenfalls unanfechtbar und damit bindend im Sinne des § 42 Abs 3 JN. Sie steht daher auch der amtswegigen Wahrnehmung der Nichtigkeit beziehungsweise des Prozesshindernisses entgegen.« Einordnung: Das Berufungsgericht kann durch einen Rechtskraftvorbehalt keine Anfechtbarkeit eröffnen, wenn es die Nichtigkeitsberufung verworfen hat; modelliert in `rechtskraftvorbehaltWirksam519`.
* § 519, OGH **RS0123463** (`ECLI:AT:OGH0002:2008:RS0123463`, 8Ob33/08y; 8Ob136/08w; 5Ob28/10v; 2026-10-20): »Die in Beschlussform ergangene Entscheidung des Berufungsgerichts, mit welcher es dem als Rekurs bezeichneten Teil der Berufung des Beklagten bezüglich der Verwerfung einer Prozesseinrede durch das Erstgericht nicht Folge gab, unterliegt den Anfechtungsbeschränkungen des § 519 Abs 1 ZPO und ist somit unanfechtbar.« Einordnung: Die in Beschlussform ergangene Entscheidung des Berufungsgerichts über den als Rekurs bezeichneten Teil der Berufung unterliegt den Beschränkungen des Abs 1 und ist unanfechtbar; Beispiel in `abs2519_beispiele`.
* § 519, OGH **RS0043802** (`ECLI:AT:OGH0002:1991:RS0043802`, 9ObA98/91; 9ObA36/95; 3Ob501/96; 2026-10-19): »Nach Ansicht der bisherigen Rechtsprechung vor der WGN 1989 war § 519 ZPO nur auf Beschlüsse des Berufungsgerichtes anzuwenden, auf zweitinstanzliche Beschlüsse im Rekursverfahren aber unanwendbar. Daran ist auch weiterhin festzuhalten, soweit der Rekurs die Funktion einer reinen Verfahrensbeschwerde hat, die auf die Überprüfung verfahrensrechtlicher Zwischenentscheidungen gerichtet ist. Richtet sich aber der Rekurs gegen einen Beschluss, mit dem über einen Sachantrag einer Partei oder über ein von ihr gestelltes Rechtsschutzbegehren entschieden wurde, dann entspricht der Rekurs in seiner Funktion einem Rechtsmittel in der (Hauptsache) Sache, und es sind ergänzend auch die Vorschriften über Berufung und Revision heranziehen.« Einordnung: § 519 gilt für Beschlüsse des Berufungsgerichts, nicht für zweitinstanzliche Beschlüsse im Rekursverfahren, soweit der Rekurs reine Verfahrensbeschwerde ist; modelliert als Eingabe `imBerufungsverfahren` in `rekursNachAbs1Von519`.
* § 519, OGH **RS0042741** (`ECLI:AT:OGH0002:1985:RS0042741`, 7Ob570/85; 5Ob570/85; 7Ob668/84; 2026-09-30): »Eine für die Beurteilung der Zulässigkeit der Revision erforderliche Zusammenrechnung verschiedener Forderungen ist nach der nunmehrigen Fassung des § 55 JN bereits dann vorzunehmen, wenn zwischen diesen Forderungen ein tatsächlicher oder rechtlicher Zusammenhang besteht. Hiebei ist vom Vorbringen des Klägers auszugehen.« Einordnung: Die Zusammenrechnung mehrerer Forderungen für die Zulässigkeit der Revision folgt § 55 JN; betrifft die Bewertung, nicht modelliert.
* § 519, OGH **RS0042917** (`ECLI:AT:OGH0002:1975:RS0042917`, 2Ob149/75; 6Ob607/77; 5Ob677/77; 2026-09-29): »Die Verneinung einer Nichtigkeit durch das Berufungsgericht ist auch dann unanfechtbar, wenn sie nur in den Entscheidungsgründen erfolgt, zumal wenn mangels Geltendmachung keine Möglichkeit einer spruchgemäßen Entscheidung besteht.« Einordnung: Die Verneinung einer Nichtigkeit durch das Berufungsgericht ist auch dann unanfechtbar, wenn sie nur in den Entscheidungsgründen erfolgt; durch `rekursNachAbs1Von519` abgedeckt (keine Z 1 oder Z 2).
* § 519, OGH **RS0042179** (`ECLI:AT:OGH0002:1958:RS0042179`, 2Ob367/58; 2Ob717/56; 6Ob303/60; 2026-09-17): »Wenn das Berufungsgericht der Ansicht ist, dass der Sachverhalt in der von ihm dargestellten Richtung noch nicht genügend geklärt ist, dann kann der OGH, der nicht Tatsacheninstanz ist, dem nicht entgegentreten.« Einordnung: Ist das Berufungsgericht der Ansicht, der Sachverhalt sei nicht genügend geklärt, kann der Oberste Gerichtshof als Nicht-Tatsacheninstanz dem nicht entgegentreten; Tatsachenfrage, nicht modelliert.
* § 519, OGH **RS0042091** (`ECLI:AT:OGH0002:1972:RS0042091`, 2Ob292/71 (2Ob293/71); 3Ob613/77; 5Ob687/80; 2026-09-15): »Das Neuerungsverbot gilt auch im Rekursverfahren.« Einordnung: Das Neuerungsverbot gilt auch im Rekursverfahren; modelliert in `neuerungImRekurs520`.
* § 519, OGH **RS0043848** (`ECLI:AT:OGH0002:1952:RS0043848`, 3Ob587/51; 3Ob555/51 (3Ob556/51); 1Ob651/51; 2026-08-19): »Ein vom Berufungsgericht unter Rechtskraftvorbehalt gefällter Aufhebungsbeschluß kann auch hinsichtlich seiner Begründung bekämpft werden.« Einordnung: Ein unter Rechtskraftvorbehalt gefällter Aufhebungsbeschluss kann auch hinsichtlich seiner Begründung bekämpft werden; Umfang der Anfechtung, nicht modelliert.
* § 519, OGH **RS0007094** (`ECLI:AT:OGH0002:1975:RS0007094`, 5Ob37/75; 3Ob637/76; 1Ob566/77; 2026-08-19): »Den Parteien steht der Rekurs gegen den Aufhebungsbeschluss nicht nur dann zu, wenn sie die Aufhebung der erstgerichtlichen Entscheidung bekämpfen, sondern auch dann, wenn sie lediglich die dem Erstgericht erteilten Aufträge und Bindungen anfechten, obwohl sich diese nur aus den Gründen des Beschlusses ergeben, da nicht nur die Aufhebung selbst, sondern auch eine nachteilige Rechtsansicht im Aufhebungsbeschluss die verfahrensrechtliche Stellung der Parteien beeinträchtigt (vgl SZ 18/48; Fasching 4,414).« Einordnung: Der Rekurs gegen den Aufhebungsbeschluss steht auch zu, wenn nur die Aufträge und Bindungen angefochten werden; Umfang der Anfechtung, nicht modelliert.
* § 501, OGH **RS0117339** (`ECLI:AT:OGH0002:2003:RS0117339`, 1Ob292/02a; 6Ob79/09z; 5Ob91/09g; 2026-06-16): »Der Rekurs gegen den Aufhebungsbeschluss des Berufungsgerichtes ist unzulässig, wenn das Erstgericht nur über einen 2.000 Euro nicht übersteigenden Streitgegenstand entschieden hat. Ein höherer Bewertungsausspruch durch das Berufungsgericht bindet den Obersten Gerichtshof nicht (abgesehen von einer offenbaren Unterbewertung).« Einordnung: Der Rekurs gegen den Aufhebungsbeschluss des Berufungsgerichts ist unzulässig, wenn das Erstgericht nur über einen Streitgegenstand unterhalb der Grenze (im Rechtssatz 2 000 Euro) entschieden hat; modelliert in `rekursGegenAufhebungBagatelle519` mit der heutigen Grenze (Annahme, siehe Wortlautfragen).
* § 507, OGH **RS0043676** (`ECLI:AT:OGH0002:1952:RS0043676`, 2Ob817/52; 7Ob207/57; 8Ob219/65; 2026-02-23): »Zulässigkeit des Rekurses gegen einen Beschluss des Berufungsgerichtes, mit dem eine unzulässige Revision zurückgewiesen wurde (kein "im Berufungsverfahren erlassener" Beschluss). RG vom 14.10.1940, VIII B 28/40« Einordnung: Der Beschluss des Berufungsgerichts, mit dem eine unzulässige Revision zurückgewiesen wurde, ist kein im Berufungsverfahren erlassener Beschluss; modelliert als Eingabe `imBerufungsverfahren` in `rekursNachAbs1Von519`.
* § 520, OGH **RS0006954** (`ECLI:AT:OGH0002:1957:RS0006954`, 2Ob676/56; 5Ob443/60 (5Ob444/60); 6Ob274/63; 2026-09-29): »Prozesshandlungen vertragen weder eine Bedingung noch eine Befristung. Ein nur "bedingt" erhobener Rekurs ist daher zurückzuweisen.« Einordnung: Prozesshandlungen vertragen weder Bedingung noch Befristung; ein nur bedingt erhobener Rekurs ist zurückzuweisen; modelliert in `rekursschriftErfuellt520`.
* § 520, OGH **RS0036385** (`ECLI:AT:OGH0002:1965:RS0036385`, 3Ob54/65; 8Ob313/65; 8Ob72/66; 2026-09-29): »Wenn der Rechtsmittelwerber trotz wiederholt gegebener Rechtsbelehrungen die Formvorschrift des § 467 Z 5 ZPO absichtlich verletzt (um Rechtsanwaltskosten zu sparen), dann steht in klarer und eindeutiger Weise fest, dass die Vorschriften der §§ 84, 85 ZPO nur missbraucht werden sollen. Das mangelhafte Rechtsmittel ist ohne Gewährung einer Frist gemäß § 85 Abs 2 ZPO zurückzuweisen.« Einordnung: Absichtliche Verletzung der Formvorschrift: Zurückweisung ohne Verbesserungsfrist; für die Berufung als `Berufung461.zurueckweisungOhneVerbesserungsfrist` modelliert, hier derselbe Maßstab, nicht eigens abgebildet.
* § 520, OGH **RS0006674** (`ECLI:AT:OGH0002:1967:RS0006674`, 5Ob101/67; 3Ob77/69; 5Ob287/69 (5Ob288/69); 2026-09-29): »Wenn auch im Rekursverfahren weder Rekursantrag noch Rekursgründe erforderlich sind, so muss doch verlangt werden, dass der Rechtsmittelwerber angibt, inwieweit er sich durch den angefochtenen Beschluss beschwert erachtet, welchem Erfordernis durch die bloße Anführung der gesetzlichen Anfechtungsgründe nicht Genüge getan wird. Das vollständige Fehlen entsprechender Angaben führt zur Zurückweisung des Rechtsmittels (3 Ob 130/65).« Einordnung: Im Rekursverfahren sind Rekursantrag und Rekursgründe nicht erforderlich, wohl aber die Angabe der Beschwer; modelliert in `rekursschriftErfuellt520`.
* § 520, OGH **RS0043919** (`ECLI:AT:OGH0002:1969:RS0043919`, 7Ob140/69; 4Ob343/78; 5Ob47/83; 2026-09-29): »Ein angeblicher Mangel des erstgerichtlichen Verfahrens, der vom Rekursgericht nicht als solcher erkannt wurde, kann nach dem Grundsatz, dass jeder Verfahrensmangel immer nur einmal und zwar in der nächsthöheren Instanz wahrgenommen werden kann, im Revisionsrekursverfahren nicht abermals geltend gemacht werden.« Einordnung: Ein vom Rekursgericht nicht erkannter Verfahrensmangel kann im Revisionsrekursverfahren nicht abermals geltend gemacht werden; betrifft den Revisionsrekurs, nicht modelliert.
* § 520, OGH **RS0006979** (`ECLI:AT:OGH0002:1971:RS0006979`, 6Ob160/71; 1Ob190/71; 1Ob220/72; 2026-09-24): »Wird der Rekurs gegen eine Entscheidung der zweiten Instanz bei dieser selbst eingebracht, ist er von Amts wegen dem Erstgericht zu überweisen. Die Rechtzeitigkeit des Rekurses ist nach dem Zeitpunkt seines Einlangens beim Gericht erster Instanz zu beurteilen (ZBl 1928/106 ua).« Einordnung: Wird der Rekurs gegen eine Entscheidung der zweiten Instanz bei dieser eingebracht, ist er dem Erstgericht zu überweisen, die Rechtzeitigkeit richtet sich nach dem Einlangen beim Erstgericht; modelliert in `einbringungsgericht520` und `ueberweisungVonAmtsWegen520`.
* § 520, OGH **RS0042091** (`ECLI:AT:OGH0002:1972:RS0042091`, 2Ob292/71 (2Ob293/71); 3Ob613/77; 5Ob687/80; 2026-09-15): »Das Neuerungsverbot gilt auch im Rekursverfahren.« Einordnung: Das Neuerungsverbot gilt auch im Rekursverfahren; modelliert in `neuerungImRekurs520`.
* § 520, OGH **RS0110466** (`ECLI:AT:OGH0002:1998:RS0110466`, 6Ob182/98b; 8Ob38/00x; 8Ob231/00d; 2026-06-30): »Auf die Zurücknahme eines Rekurses ist sowohl im Zivilprozess als auch im außerstreitigen Verfahren die Bestimmung über die Zurücknahme der Berufung (§ 484 ZPO) analog anzuwenden. Die Zurücknahme des Rekurses ist bedingungsfeindlich, unwiderruflich und bewirkt den sofortigen Eintritt der Rechtskraft.« Einordnung: Die Zurücknahme des Rekurses richtet sich analog nach § 484; sie ist bedingungsfeindlich, unwiderruflich und bewirkt den sofortigen Eintritt der Rechtskraft; modelliert in `zuruecknahmeBewirktRechtskraft520`.
* § 520, OGH **RS0043815** (`ECLI:AT:OGH0002:1958:RS0043815`, 2Ob672/57; 3Ob354/59; 4Ob146/61; 2026-06-02): »Das Rechtsschutzbedürfnis ist eine Voraussetzung der Rechtsmittelzulässigkeit.« Einordnung: Das Rechtsschutzbedürfnis ist Voraussetzung der Rechtsmittelzulässigkeit; modelliert als Eingabe `rechtsschutzinteresse` in `rekursZulaessig514`.
* § 520, OGH **RS0006923** (`ECLI:AT:OGH0002:1962:RS0006923`, 3Ob154/52; 7Ob115/69; 1Ob658/55; 2026-05-27): »Eine unrichtige Bezeichnung des Rekursgerichtes bildet keinen Grund zur Zurückweisung des Rechtsmittels.« Einordnung: Eine unrichtige Bezeichnung des Rekursgerichts ist kein Grund zur Zurückweisung; modelliert in `unrichtigeBezeichnungDesRekursgerichts520`.
* § 520, OGH **RS0007029** (`ECLI:AT:OGH0002:1976:RS0007029`, Okt10/76; 6Ob810/77; 5Ob760/80; 2026-05-27): »Die bloße Verweisung des Rekurswerbers in seinem Rechtsmittel auf seine Ausführungen in einem Schriftsatz macht den Rekurs unzulässig, weil jede Rechtsmittelschrift einen in sich geschlossenen selbständigen Schriftsatz darstellt und nicht durch die Bezugnahme auf den Inhalt anderer in derselben oder einer anderen Sache erstatteten Schriftsätze ersetzt oder ergänzt werden kann (AnwZ 1934,230, 5 Ob 312, 313/64, 1 Ob 114/73, 8 Ob 141/74 ua).« Einordnung: Die bloße Verweisung auf einen anderen Schriftsatz macht den Rekurs unzulässig; modelliert in `rekursschriftErfuellt520` (Eingabe `inSichGeschlossen`).

## Spannungen

### Beschwer und Rechtsschutzinteresse als Voraussetzungen des Rekurses
**Art:** Ergänzung

**Wortlaut:** § 514 Abs 1 ZPO (`NOR12020658`): „Gegen Beschlüsse (Bescheide) ist, sofern das gegenwärtige Gesetz die Anfechtung derselben nicht ausschließt, der Recurs zulässig.“

**Rechtsprechung:** OGH RS0041746: »Eine Beschwer liegt dann vor, wenn der Rechtsmittelwerber in seinem Rechtsschutzbegehren durch die angefochtene Entscheidung beeinträchtigt wird, er also ein Bedürfnis auf Rechtsschutz gegenüber der angefochtenen Entscheidung hat.« OGH RS0043815: »Das Rechtsschutzbedürfnis ist eine Voraussetzung der Rechtsmittelzulässigkeit.«

**Modell:** `rekursZulaessig514` mit `Lesart.wortlaut` knüpft die Zulässigkeit nur daran, dass das Gesetz die Anfechtung nicht ausschließt; mit `Lesart.rechtsprechung` kommen Beschwer und Rechtsschutzinteresse als notwendige Bedingungen hinzu (fehlt eine feststehend, ist der Rekurs `ausgeschlossen`). Der Satz `rekurs514_lesarten` zeigt den Unterschied.

### Selbständiges Rechtsmittel, wenn keine weitere anfechtbare Entscheidung zu erwarten ist
**Art:** Einschränkung

**Wortlaut:** § 515 ZPO (`NOR12020659`): „In den Fällen, in welchen nach den Bestimmungen dieses Gesetzes gegen einen Beschluss ein abgesondertes Rechtsmittel versagt ist, können die Parteien ihre Beschwerden gegen diesen Beschluss mit dem gegen die nächstfolgende anfechtbare Entscheidung eingebrachten Rechtsmittel zur Geltung bringen.“

**Rechtsprechung:** OGH RS0035518: »Ein nach dem Gesetze bis zur nächstfolgenden anfechtbaren Entscheidung aufgeschobener Rekurs kann auch selbständig überreicht werden, wenn infolge Abschlusses der Hauptsache eine weitere anfechtbare Entscheidung nicht mehr erfließen kann (Spruch 215).« OGH RS0040543: »Dieser Grundsatz erfährt nur dann eine Einschränkung, wenn in dieser Sache keine weiteren anfechtbaren Entscheidungen zu erwarten sind.«

**Modell:** `selbstaendigesRechtsmittel515` mit `Lesart.wortlaut` sagt zum selbständigen Rechtsmittel nach Abschluss der Hauptsache nichts (‚nicht geregelt‘; § 515 sagt nicht ‚nur‘ und schließt nichts aus, der Ausschluss stammt allein aus der Rechtsprechung); mit `Lesart.rechtsprechung` ist das selbständige Rechtsmittel zulässig, wenn keine weitere anfechtbare Entscheidung zu erwarten ist, und bleibt ausgeschlossen, wenn eine zu erwarten ist. Der Satz `selbstaendig515_lesarten` zeigt den Unterschied.

### Einstweilige Verfügungen auf Antrag in der Klage im Besitzstörungsverfahren
**Art:** Höchstgericht

**Wortlaut:** § 518 Abs 2 ZPO (`NOR40106075`): „Beschwerden gegen alle anderen im Laufe des Verfahrens gefassten Beschlüsse, und insbesondere gegen die während des Verfahrens erlassenen einstweiligen Verfügungen sind mit dem gegen den Endbeschluss gerichteten Recurs zu verbinden.“

**Rechtsprechung:** OGH RS0005110 (letzte Entscheidung 2003): »Einstweilige Verfügungen, die in einem Besitzstörungsverfahren erlassen werden, sind in jedem Falle nach den Bestimmungen der §§ 458 und 518 Abs 2 ZPO zu beurteilen, auch dann, wenn sie auf Grund eines Antrages bewilligt werden, der schon in der Klage gestellt und auf die §§ 378 und 381 EO gegründet wird.« OGH RS0005303 (einzige Entscheidung 1948): »Die Rechtsmittelbeschränkung in § 518 Abs 2 ZPO gilt nur für einstweilige Vorkehrungen auf Grund der Verhandlung gemäß § 458 ZPO, nicht aber für einstweilige Verfügungen, die auf Grund eines in der Klage gestellten Antrages erlassen werden.«

**Modell:** Die beiden Rechtssätze widersprechen einander bei der einstweiligen Verfügung auf Antrag in der Klage. Der ältere (RS0005303) ist sehr alt und einmal ergangen; welcher gilt, ist offen. `beschwerdeMitEndbeschlussVerbinden518` und `rekursImBesitzstoerungsverfahren518` nehmen die Lesart als Eingabe (`LesartEinstweiligeVerfuegung518.jede` oder `.nurAufGrundDerVerhandlung`); der Satz `einstweilige_verfuegung518_lesarten` zeigt den Unterschied. Der Wortlaut („insbesondere gegen die während des Verfahrens erlassenen einstweiligen Verfügungen“) entspricht der Lesart `jede`.

### Beschränkung des Kostenrekurses auch bei Berufung im Kostenpunkt und im Außerstreitverfahren
**Art:** Analogie

**Wortlaut:** § 517 Abs 3 ZPO (`NOR40124573`): „Ein Kostenrekurs ist jedenfalls unzulässig, wenn der Betrag, dessen Zuspruch oder Aberkennung beantragt wird, 50 Euro nicht übersteigt.“

**Rechtsprechung:** Oberlandesgericht RL0000223: »Auch eine Berufung im Kostenpunkt unterliegt der Zulässigkeitsvoraussetzung des § 517 Abs 3 ZPO.« Landesgericht RSA0000054: »Die Rechtsmittelbeschränkung des § 517 Abs 3 ZPO (Unzulässigkeit eines Kostenrekurses bei einem EUR 50 nicht übersteigendem Anfechtungsinteresse) gilt analog auch im Außerstreitverfahren.«

**Modell:** `kostenrekursGrenze517` mit `Lesart.wortlaut` kennt nur den Kostenrekurs; mit `Lesart.rechtsprechung` gilt die Grenze auch für die Berufung im Kostenpunkt und im Außerstreitverfahren. Beide Entscheidungen stammen von Instanzgerichten; Rechtsprechung des Obersten Gerichtshofs dazu ist nicht abgefragt. Der Satz `kostenrekurs517_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Altwert in RS0117339 (zu § 501):** Der Rechtssatz nennt 2 000 Euro, die Grenze der Zeit seiner Entscheidungen; das Modell wendet die heutige Grenze des § 501 Abs 1 an (`Verfahrensgang.grenzeBagatelle`, 2 700 Euro, ab Entscheidungen erster Instanz nach dem 31. Dezember 2026 3 500 Euro). Das ist eine Annahme, keine Entscheidung zur heutigen Grenze.
* **‚Im Berufungsverfahren ergehender Beschluss‘ (§ 519 Abs 1):** Der Text sagt nicht, ob ein Beschluss nach Erhebung der Revision (Zurückweisung der Revision durch das Berufungsgericht) noch ‚im Berufungsverfahren‘ ergeht; RS0043676 und RS0112633 verneinen das (dann gilt § 514 Abs 1), RS0043802 nimmt Beschlüsse im Rekursverfahren aus, soweit der Rekurs reine Verfahrensbeschwerde ist. Das Modell führt es als Eingabe `imBerufungsverfahren`.
* **‚Soweit‘ (§ 519 Abs 1 Z 1 und 2):** Dass der Rekurs nur ‚soweit‘ zulässig ist, wie die Z 1 oder 2 reicht, ist im Modell die Wertung der Eingabe (`zurueckweisungAusFormellenGruenden`, `aufhebungMitAuftragNeuerEntscheidung`); eine Teilung nach Teilen des Beschlusses gibt es nicht.
* **‚Voraussetzungen, unter denen nach § 502 die Revision zulässig ist‘ (§ 519 Abs 2):** Welche Voraussetzungen das sind (Wertgrenzen, erhebliche Rechtsfrage), ergibt die Rechnung der Revision (`Revisionszulaessigkeit502.revision502`); ob der Entscheidungsgegenstand des Aufhebungsbeschlusses dem Berufungsurteil gleichzusetzen ist, sagt der Text nicht (Eingabe `Revisionslage`).
* **‚Kurz zu begründen‘ (§ 519 Abs 2 Satz 1):** Die Pflicht zur kurzen Begründung des Ausspruchs ist als `besteht` erfasst; wie kurz, sagt der Text nicht.
* **Entscheidungsgegenstand ‚Streitgegenstand‘ in § 517 Abs 1:** Maßgeblich ist der Streitgegenstand der Hauptsache, nicht die Höhe eines Kostenvorschusses (RW0000990, Oberlandesgericht); das Modell nimmt ihn als Eingabe.

## Befunde

Das Modul `Rekurs514` bildet §§ 514 bis 520 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Zulässigkeit und Aufhebung (`rekurs514_lesarten`, `rekurs514_beispiele`, `bindung514_beispiele`, `benennung514_beispiele`, `aufhebung514_beispiele`):** Der Rekurs ist zulässig, soweit das Gesetz die Anfechtung nicht ausschließt (Wortlaut); die Rechtsprechung verlangt zusätzlich Beschwer und Rechtsschutzinteresse; mit dem Rekurs können Beschlüsse auch aus den Gründen des § 477 aufgehoben werden.
* **Aufgeschobene Beschwerden (`beschwerde515_beispiele`, `selbstaendig515_lesarten`):** Ist ein abgesondertes Rechtsmittel versagt, können die Beschwerden mit dem nächsten Rechtsmittel geltend gemacht werden, außer der Beschluss ist überhaupt unanfechtbar; nach der Rechtsprechung ist das Rechtsmittel selbständig zulässig, wenn keine weitere anfechtbare Entscheidung zu erwarten ist.
* **Rekursbeschränkung bei kleinen Streitgegenständen (`rekursNachAbs1_beispiele`, `bagatelle517_stichtag`, `kostenrekurs517_beispiele`, `kostenrekurs517_lesarten`):** Bis 2 700 Euro (ab 2027 für spätere Entscheidungen 3 500 Euro) bei vermögensrechtlichem Streitgegenstand kann nur gegen die Beschlüsse der Z 1 bis 6 Rekurs ergriffen werden, nicht in den Streitigkeiten der Verbände nach dem KSchG; der Kostenrekurs ist bis 50 Euro unzulässig.
* **Besitzstörung (`besitzstoerung518_beispiele`, `einstweilige_verfuegung518_lesarten`, `anmeldung518_beispiele`, `endbeschluss518_beispiele`):** Im Besitzstörungsverfahren sind abgesondert nur die Verweigerung der Verfahrenseinleitung und der Endbeschluss anfechtbar; alle anderen Beschwerden werden mit dem Rekurs gegen den Endbeschluss verbunden (für die einstweilige Verfügung auf Antrag in der Klage je nach Lesart); bis 2 700 Euro (ab 2027 3 500 Euro) kann der Endbeschluss nur aus den Gründen des § 501 angefochten werden.
* **Berufungsverfahren (`abs2519_beispiele`, `ausspruch519_beispiele`, `aufhebungBagatelle519_beispiele`, `rechtskraftvorbehalt519_beispiele`, `sachentscheidung519_beispiele`):** Gegen einen Beschluss des Berufungsgerichts im Berufungsverfahren ist der Rekurs nur bei Zurückweisung aus formellen Gründen oder bei einem Aufhebungsbeschluss mit Zulassungsausspruch zulässig; der Ausspruch ist nur bei den Voraussetzungen der Revision zulässig; der Oberste Gerichtshof kann bei Spruchreife durch Urteil entscheiden.
* **Erhebung (`einbringung520_beispiele`, `rekursschrift520_beispiele`, `rechtsrueg520_beispiele`, `zuruecknahme520_beispiele`, `neuerung520_beispiele`):** Der Rekurs wird beim Gericht erhoben, dessen Beschluss angefochten wird, gegen Entscheidungen der zweiten Instanz beim Gericht erster Instanz; ohne Unterschrift eines Rechtsanwalts ist er mangelhaft; die Rechtsrüge ist wie bei der Revision darzulegen.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts.
* Beträge in Cent (`Nat`): 2 700 Euro sind 270 000 Cent, 3 500 Euro 350 000 Cent (`Verfahrensgang.grenzeBagatelle`), 50 Euro 5 000 Cent; maßgeblich ist das Datum der Entscheidung erster Instanz (§ 636 Abs 7).
* Die Wertungen (‚Beschwer‘, ‚Rechtsschutzinteresse‘, ‚überhaupt unanfechtbar‘, ‚Aufhebung mit Auftrag neuer Entscheidung‘, ‚spruchreif‘) sind Eingaben; Voreinstellungen gibt es nicht.
* Die Beschränkungen der §§ 517 und 518 Abs 3 setzen einen vermögensrechtlichen Streitgegenstand voraus (OGH RS0133452); bei einem nicht vermögensrechtlichen ist die Beschränkung ‚nicht geregelt‘.
* Die Anmeldung des Rekurses nach § 518 Abs 1 Satz 3 folgt sinngemäß § 461 Abs 2 (`Berufung461.berufungNachAnmeldungErhebbar`, Frist 14 Tage).

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Rekurs514.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 72 Mutanten, 67 gültig, 64 getötet, 3 überlebt, 5 ungültig (Fehler in einer Definition). Alle 3 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Keine echte Lücke im ersten Lauf.

Sätze ohne brechenden Mutanten (aufhebung514_beispiele, endbeschluss518_beispiele, sachentscheidung519_beispiele): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: aufhebungAusNichtigkeit514, beschwerdeMitEndbeschlussVerbinden518, endbeschlussAnfechtungsgrund518, ausspruchRekursZulaessig519, sachentscheidungDurchUrteil519. Dafür 14 Handmutanten (Ausgang-Literale, Hilfsfunktionen, bei `endbeschlussAnfechtungsgrund518` der Streitgegenstand): alle gültig und getötet.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def selbstaendigesRechtsmittel515`, `-j 2`):** Die Definition wurde nach dem Review geändert (Wortlaut-Zweig ‚nicht geregelt‘ statt `ausgeschlossen`): 1 Mutant, gültig, getötet. Handmutanten (alle gültig und getötet): der Wortlaut-Zweig mit `.ausgeschlossen` (die frühere Fassung) und mit `.besteht`, der Fall ohne versagtes abgesondertes Rechtsmittel mit `.ausgeschlossen`; `selbstaendig515_lesarten` hat dafür vier Wortlaut-Fälle (beide Werte der Wertung, offen und ohne Versagung).

## Nicht modelliert

Nicht abgebildet sind die Folgen der funktionellen Unzuständigkeit und der meritorischen Entscheidung des Rekursgerichts (RS0042059, RS0115201), die Entscheidungsform und ihre Verfehlung (RS0040285, RS0041859), das Anfechtungsinteresse in der Kostenfrage (RS0002396), die Beweislast bei der Besitzstörungsklage (RES0000004), die Delegierung (RS0116349), die Zusammenrechnung nach § 55 JN (RS0042741), der Umfang der Anfechtung des Aufhebungsbeschlusses (RS0043848, RS0007094), die Tatsachenfrage der Ergänzungsbedürftigkeit (RS0042179), die Rekurse im Außerstreitverfahren (RS0110741) und die Rekurse gegen Entscheidungen des Rekursgerichts (RS0115511, RS0043969, RS0005596, RS0043790, RS0043919, im Modul `Revisionsrekurs526` behandelt).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 514 bis 520 ZPO, OGH RS0041746, RS0043815, RS0035518, RS0040543, RS0005110, RS0005303, RS0043796, RS0117339 | `rekurs514_lesarten`, `selbstaendig515_lesarten`, `rekursNachAbs1_beispiele`, `einstweilige_verfuegung518_lesarten`, `kostenrekurs517_lesarten`, `rekursschrift520_beispiele`

namespace AustrianLawLean.ZPO.Rekurs514

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Verfahrensgang (Datum Berufungsgrund grenzeBagatelle)
open AustrianLawLean.ZPO.Berufungsmitteilung473a (Nichtigkeit477 einerDerGruendeVorliegt keinGrund)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (Streitigkeit502 Revisionslage keineAusnahme notwendigeBedingung revision502 berufungsgrundNach501)
open AustrianLawLean.ZPO.Revisionserhebung505 (rechtsruegeDargelegt)
open AustrianLawLean.ZPO.Revisionsverfahren508 (Lesart)

/-! ## Zulässigkeit des Rekurses (§ 514) -/

/-- **§ 514 Abs 1:** Gegen Beschlüsse ist, sofern das Gesetz die Anfechtung nicht ausschließt, der Rekurs zulässig: Nach dem Wortlaut ist er zulässig (`besteht`), wenn die Anfechtung nicht ausgeschlossen ist (`nein`), und ausgeschlossen, wenn sie es ist (`ja`); `offen` bleibt offen. Nach der Rechtsprechung kommen Beschwer (OGH RS0041746, RS0043917, RS0118925) und Rechtsschutzinteresse (RS0043815, RS0002495) als notwendige Bedingungen hinzu: Fehlt eine feststehend, ist der Rekurs `ausgeschlossen`.
    * @key p514/abs1 -/
def rekursZulaessig514 (l : Lesart) (anfechtungDurchGesetzAusgeschlossen beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  match l with
  | .wortlaut => befugnis (Wertung.nicht anfechtungDurchGesetzAusgeschlossen)
  | .rechtsprechung =>
      befugnis (Wertung.und (Wertung.nicht anfechtungDurchGesetzAusgeschlossen) (Wertung.und beschwer rechtsschutzinteresse))

/-- Das Rechtsmittel ist schon von dem Zeitpunkt an zulässig, in dem die Bindung des Gerichts an seine Entscheidung eingetreten ist, nicht erst nach der Zustellung (OGH RS0041679): `besteht`, wenn das Gericht gebunden ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 514. -/
def rekursSchonNachBindung514 (gerichtAnEntscheidungGebunden : Bool) : Ausgang :=
  if gerichtAnEntscheidungGebunden then .besteht else .nichtGeregelt

/-- Die unrichtige Benennung eines Rechtsmittels hindert nicht dessen Behandlung in einer dem Gesetz entsprechenden Weise (OGH RS0036258): Die Hinderung ist `ausgeschlossen`, wenn die Benennung unrichtig ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 514. -/
def unrichtigeBenennungHindert514 (benennungUnrichtig : Bool) : Ausgang :=
  if benennungUnrichtig then .ausgeschlossen else .nichtGeregelt

/-- **§ 514 Abs 2 Satz 1 und 2:** Mittels Rekurses können Beschlüsse insbesondere auch aus den im § 477 angegebenen Gründen aufgehoben werden: `besteht` (Befugnis), wenn einer der Nichtigkeitsgründe vorliegt (`ja`); sonst ‚nicht geregelt‘ (der Rekurs kann auch aus anderen Gründen Erfolg haben); `offen`, wenn es offen ist.
    * @key p514/abs2/satz1
    * @key p514/abs2/satz2 -/
def aufhebungAusNichtigkeit514 (n : Nichtigkeit477) : Ausgang :=
  Ausgang.ausWertung (einerDerGruendeVorliegt n)

/-! ## Verbundener Rekurs (§ 515) -/

/-- **§ 515 (erster Teil):** Ist ein abgesondertes Rechtsmittel versagt, können die Parteien ihre Beschwerden mit dem gegen die nächstfolgende anfechtbare Entscheidung eingebrachten Rechtsmittel zur Geltung bringen: `besteht`, wenn das abgesonderte Rechtsmittel versagt ist und der Beschluss nicht überhaupt unanfechtbar ist (`nein`); ist er überhaupt unanfechtbar (`ja`; OGH RS0037071, RS0043986: Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt, Ablehnung der Unterbrechung), ist es `ausgeschlossen`; sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p515/t1 -/
def beschwerdeMitNaechstemRechtsmittel515 (abgesondertesRechtsmittelVersagt : Bool) (ueberhauptUnanfechtbar : Wertung) : Ausgang :=
  if abgesondertesRechtsmittelVersagt then befugnis (Wertung.nicht ueberhauptUnanfechtbar) else .nichtGeregelt

/-- **§ 515 (zweiter Teil, Aufschub):** Ist ein abgesondertes Rechtsmittel versagt, können die Parteien ihre Beschwerden mit dem gegen die nächstfolgende anfechtbare Entscheidung eingebrachten Rechtsmittel zur Geltung bringen. Zu einem selbständigen Rechtsmittel nach Abschluss des Verfahrens sagt der Wortlaut nichts (‚nicht geregelt‘; der Text sagt weder ‚nur‘ noch schließt er etwas aus); ein Ausschluss folgt allein aus der Rechtsprechung. Nach der Rechtsprechung (OGH RS0035518, RS0040543) ist es zulässig (`besteht`), wenn keine weitere anfechtbare Entscheidung zu erwarten ist (`nein`), und bleibt ausgeschlossen, wenn eine zu erwarten ist (`ja`); `offen` bleibt offen. Ist ein abgesondertes Rechtsmittel nicht versagt, regelt § 515 nichts.
    * @key p515/t1 -/
def selbstaendigesRechtsmittel515 (l : Lesart) (abgesondertesRechtsmittelVersagt : Bool) (weitereAnfechtbareEntscheidungZuErwarten : Wertung) : Ausgang :=
  if abgesondertesRechtsmittelVersagt then
    match l with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => befugnis (Wertung.nicht weitereAnfechtbareEntscheidungZuErwarten)
  else .nichtGeregelt

/-! ## Rekursbeschränkung bei kleinen Streitgegenständen (§ 517) -/

/-- Die Beschlüsse erster Instanz, gegen die nach § 517 Abs 1 bei kleinen Streitgegenständen Rekurs ergriffen werden kann, und die übrigen. -/
inductive Beschluss517 where
  /-- Z 1: Die Einleitung oder Fortsetzung des gesetzmäßigen Verfahrens über die Klage wurde verweigert. -/
  | verfahrenVerweigert
  /-- Z 2: Über den Antrag auf Bestellung oder Ergänzung einer Sicherheit für die Prozesskosten wurde entschieden. -/
  | sicherheitFuerProzesskosten
  /-- Z 3: Dem Begehren um Erstreckung einer Tagsatzung wurde unter Verletzung des § 134 stattgegeben und der Beschluss ist zugleich nach § 141 anfechtbar. -/
  | erstreckungUnterVerletzung134 (verletzung134 anfechtbarNach141 : Wertung)
  /-- Z 4: Ein Antrag auf Wiedereinsetzung in den vorigen Stand wegen Versäumung einer Tagsatzung oder der Frist zur Erhebung eines Rechtsmittels wurde abgewiesen. -/
  | wiedereinsetzungAbgewiesen
  /-- Z 5: Über Prozesskosten wurde entschieden. -/
  | prozesskosten
  /-- Z 6: Über die Aufhebung der Bestätigung der Vollstreckbarkeit wurde entschieden (§ 7 Abs 3 EO). -/
  | aufhebungDerVollstreckbarkeitsbestaetigung
  /-- Ein anderer Beschluss erster Instanz. -/
  | anderer
  deriving DecidableEq, Repr

/-- Gehört der Beschluss zu den Fällen der Z 1 bis 6? `ja`, wenn ja; `nein`, wenn er ein anderer ist; für Z 3 nach beiden Merkmalen (`Wertung.und`). -/
def listenfall517 : Beschluss517 → Wertung
  | .verfahrenVerweigert => .ja
  | .sicherheitFuerProzesskosten => .ja
  | .erstreckungUnterVerletzung134 v a => Wertung.und v a
  | .wiedereinsetzungAbgewiesen => .ja
  | .prozesskosten => .ja
  | .aufhebungDerVollstreckbarkeitsbestaetigung => .ja
  | .anderer => .nein

/-- **§ 517 Abs 1 Satz 1, Z 1 bis 6 und Abs 2:** Übersteigt der Streitgegenstand nicht 2 700 Euro (ab Entscheidungen erster Instanz nach dem 31. Dezember 2026 3 500 Euro, `Verfahrensgang.grenzeBagatelle`), kann nur gegen die Beschlüsse der Z 1 bis 6 Rekurs ergriffen werden (‚nur‘: notwendige Bedingung); Abs 1 gilt nicht für die Streitigkeiten der Verbände nach § 502 Abs 5 Z 3 (Abs 2); er gilt nur bei vermögensrechtlichem Streitgegenstand (OGH RS0133452), maßgeblich ist der Streitgegenstand der Hauptsache (RW0000990). Ist der Beschluss kein Fall der Z 1 bis 6, ist der Rekurs `ausgeschlossen`; ist er einer, folgt daraus allein nichts (‚nicht geregelt‘); gilt die Beschränkung nicht, regelt Abs 1 nichts; `offen`, wenn das von einer offenen Wertung abhängt.
    * @key p517/abs1/satz1
    * @key p517/abs1/z1
    * @key p517/abs1/z2
    * @key p517/abs1/z3/satz1
    * @key p517/abs1/z3/satz2
    * @key p517/abs1/z3/satz3
    * @key p517/abs1/z4
    * @key p517/abs1/z5
    * @key p517/abs1/z6
    * @key p517/abs2 -/
def rekursNachAbs1Von517 (vermoegensrechtlich : Bool) (streitgegenstandDerHauptsache : Nat) (entscheidungErsterInstanz : Datum)
    (s : Streitigkeit502) (b : Beschluss517) : Ausgang :=
  let beschraenkung : Wertung :=
    Wertung.und (if vermoegensrechtlich then .ja else .nein)
      (Wertung.und (if streitgegenstandDerHauptsache ≤ grenzeBagatelle entscheidungErsterInstanz then .ja else .nein)
        (Wertung.nicht s.z3VerbandMitAbgetretenemAnspruch))
  match beschraenkung with
  | .nein => .nichtGeregelt
  | .ja => notwendigeBedingung (listenfall517 b)
  | .offen => if listenfall517 b = .ja then .nichtGeregelt else .offen

/-- Die Rechtsmittel, bei denen die Grenze von 50 Euro in Betracht kommt. -/
inductive Rechtsmittelart517 where
  /-- Der Kostenrekurs (Wortlaut des Abs 3). -/
  | kostenrekurs
  /-- Die Berufung im Kostenpunkt (Oberlandesgericht, RL0000223). -/
  | berufungImKostenpunkt
  /-- Der Kostenrekurs im Außerstreitverfahren (Landesgericht, RSA0000054, analog). -/
  | kostenrekursImAusserstreitverfahren
  deriving DecidableEq, Repr

/-- **§ 517 Abs 3:** Ein Kostenrekurs ist jedenfalls unzulässig, wenn der Betrag, dessen Zuspruch oder Aberkennung beantragt wird, 50 Euro (5 000 Cent) nicht übersteigt: `ausgeschlossen` bis einschließlich 50 Euro, darüber ‚nicht geregelt‘. Nach dem Wortlaut gilt das nur für den Kostenrekurs; nach der Rechtsprechung der Instanzgerichte (OGH nicht abgefragt) auch für die Berufung im Kostenpunkt und im Außerstreitverfahren.
    * @key p517/abs3 -/
def kostenrekursGrenze517 (l : Lesart) (art : Rechtsmittelart517) (betragCent : Nat) : Ausgang :=
  if betragCent ≤ 5000 then
    match l, art with
    | _, .kostenrekurs => .ausgeschlossen
    | .rechtsprechung, _ => .ausgeschlossen
    | .wortlaut, _ => .nichtGeregelt
  else .nichtGeregelt

/-! ## Besitzstörungsverfahren (§ 518) -/

/-- Die Beschlüsse im Verfahren über Klagen wegen Störung des Besitzstandes (§ 454). -/
inductive Beschluss518 where
  /-- Die Einleitung oder Fortsetzung des Verfahrens über die Klage wird verweigert. -/
  | verfahrenVerweigert
  /-- Der Endbeschluss. -/
  | endbeschluss
  /-- Eine einstweilige Vorkehrung auf Grund der Verhandlung nach § 458. -/
  | einstweiligeVerfuegungNachVerhandlung
  /-- Eine einstweilige Verfügung auf Grund eines in der Klage gestellten Antrags (§§ 378, 381 EO). -/
  | einstweiligeVerfuegungAufAntragInDerKlage
  /-- Ein anderer im Laufe des Verfahrens gefasster Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Lesart zur einstweiligen Verfügung auf Antrag in der Klage: OGH RS0005110 (`jede`: in jedem Fall nach §§ 458 und 518 Abs 2) oder RS0005303 (`nurAufGrundDerVerhandlung`: Abs 2 nur für Vorkehrungen auf Grund der Verhandlung). -/
inductive LesartEinstweiligeVerfuegung518 where
  | jede
  | nurAufGrundDerVerhandlung
  deriving DecidableEq, Repr

/-- **§ 518 Abs 1 Satz 1 und 2:** Im Verfahren über Klagen wegen Störung des Besitzstandes kann nur gegen Beschlüsse, durch welche die Einleitung oder Fortsetzung des Verfahrens verweigert wird, und gegen den Endbeschluss Rekurs ergriffen werden (‚nur‘: notwendige Bedingung): für andere Beschlüsse erster Instanz ist der abgesonderte Rekurs `ausgeschlossen`; für die beiden genannten folgt daraus allein nichts (‚nicht geregelt‘); für die einstweilige Verfügung auf Antrag in der Klage gilt je nach Lesart (RS0005110 oder RS0005303) das eine oder das andere. Nur für Beschlüsse erster Instanz (OGH RS0043786, letzte Entscheidung 1998); sonst regelt Abs 1 nichts.
    * @key p518/abs1/satz1
    * @key p518/abs1/satz2 -/
def rekursImBesitzstoerungsverfahren518 (l : LesartEinstweiligeVerfuegung518) (ersteInstanz : Bool) (b : Beschluss518) : Ausgang :=
  if ersteInstanz then
    match b, l with
    | .verfahrenVerweigert, _ => .nichtGeregelt
    | .endbeschluss, _ => .nichtGeregelt
    | .einstweiligeVerfuegungAufAntragInDerKlage, .nurAufGrundDerVerhandlung => .nichtGeregelt
    | _, _ => .ausgeschlossen
  else .nichtGeregelt

/-- **§ 518 Abs 1 Satz 3:** Der § 461 Abs 2 gilt sinngemäß: Gegen einen in Anwesenheit beider Parteien mündlich verkündeten Endbeschluss kann Rekurs nur erhoben werden, wer ihn sofort nach der Verkündung mündlich oder binnen vierzehn Tagen ab der Zustellung der Protokollsabschrift schriftlich angemeldet hat (`Berufung461.berufungNachAnmeldungErhebbar`, sinngemäß für den Rekurs).
    * @key p518/abs1/satz3 -/
def endbeschlussRekursNachAnmeldung518 (k : Fristkalender) (inAnwesenheitBeiderMuendlichVerkuendet : Bool) (zustellungDerProtokollsabschrift : Tag)
    (a : AustrianLawLean.ZPO.Berufung461.Anmeldung461) (uebrigeVoraussetzungen : Wertung) : Ausgang :=
  AustrianLawLean.ZPO.Berufung461.berufungNachAnmeldungErhebbar k inAnwesenheitBeiderMuendlichVerkuendet zustellungDerProtokollsabschrift a uebrigeVoraussetzungen

/-- **§ 518 Abs 2:** Beschwerden gegen alle anderen im Laufe des Verfahrens gefassten Beschlüsse, insbesondere gegen die während des Verfahrens erlassenen einstweiligen Verfügungen, sind mit dem Rekurs gegen den Endbeschluss zu verbinden: `besteht` für andere Beschlüsse und einstweilige Vorkehrungen auf Grund der Verhandlung; für die einstweilige Verfügung auf Antrag in der Klage nur in der Lesart `jede` (RS0005110), in der Lesart RS0005303 gilt Abs 2 dafür nicht (‚nicht geregelt‘); für die Verweigerung des Verfahrens und den Endbeschluss selbst regelt Abs 2 nichts.
    * @key p518/abs2 -/
def beschwerdeMitEndbeschlussVerbinden518 (l : LesartEinstweiligeVerfuegung518) (b : Beschluss518) : Ausgang :=
  match b, l with
  | .verfahrenVerweigert, _ => .nichtGeregelt
  | .endbeschluss, _ => .nichtGeregelt
  | .einstweiligeVerfuegungAufAntragInDerKlage, .nurAufGrundDerVerhandlung => .nichtGeregelt
  | _, _ => .besteht

/-- **§ 518 Abs 3:** Übersteigt der Wert des Streitgegenstands nicht 2 700 Euro (ab Entscheidungen erster Instanz nach dem 31. Dezember 2026 3 500 Euro), kann der Endbeschluss nur aus den im § 501 angeführten Gründen angefochten werden: wie bei der Berufung (`Revisionszulaessigkeit502.berufungsgrundNach501`): Die übrigen Gründe sind `ausgeschlossen`, wenn die Bagatellgrenze gilt; Nichtigkeit und unrichtige rechtliche Beurteilung bleiben ‚nicht geregelt‘ (erlaubt).
    * @key p518/abs3 -/
def endbeschlussAnfechtungsgrund518 (entscheidungErsterInstanz : Datum) (streitgegenstand : Nat) (ausnahme502 : Wertung) :
    Berufungsgrund → Ausgang :=
  berufungsgrundNach501 entscheidungErsterInstanz streitgegenstand ausnahme502

/-! ## Rekurs gegen Beschlüsse des Berufungsgerichts (§ 519) -/

/-- Der Beschluss des Berufungsgerichts: im Berufungsverfahren ergangen oder nicht (Zurückweisung der Revision, Beschlüsse im Rekursverfahren: RS0043676, RS0112633, RS0043802), und die Merkmale der Z 1 und 2. -/
structure Berufungsbeschluss519 where
  /-- Der Beschluss ergeht im Berufungsverfahren. -/
  imBerufungsverfahren : Bool
  /-- Z 1: Das Berufungsgericht hat die Klage oder die Berufung ohne Sachentscheidung aus formellen Gründen zurückgewiesen. -/
  zurueckweisungAusFormellenGruenden : Wertung
  /-- Z 2: Das Berufungsgericht hat das Urteil aufgehoben und dem Gericht erster Instanz eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen oder die Sache an ein anderes Berufungsgericht verwiesen. -/
  aufhebungMitAuftragNeuerEntscheidung : Wertung
  /-- Z 2: Das Berufungsgericht hat dabei ausgesprochen, dass der Rekurs an den Obersten Gerichtshof zulässig ist. -/
  ausspruchRekursZulaessig : Bool

/-- **§ 519 Abs 1 Satz 1, Z 1 und 2:** Gegen einen im Berufungsverfahren ergehenden Beschluss des Berufungsgerichts ist der Rekurs nur zulässig, soweit es die Klage oder die Berufung ohne Sachentscheidung aus formellen Gründen zurückgewiesen hat (Z 1) oder soweit es das Urteil aufgehoben, eine neuerliche Entscheidung aufgetragen oder die Sache verwiesen und ausgesprochen hat, dass der Rekurs zulässig ist (Z 2): Ist der Beschluss weder Z 1 noch Z 2, ist der Rekurs `ausgeschlossen` (OGH RS0043796); trifft eines zu, folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist. Ergeht der Beschluss nicht im Berufungsverfahren, regelt Abs 1 nichts (§ 514 Abs 1 gilt, RS0112633).
    * @key p519/abs1/satz1
    * @key p519/abs1/z1
    * @key p519/abs1/z2 -/
def rekursNachAbs1Von519 (b : Berufungsbeschluss519) : Ausgang :=
  if b.imBerufungsverfahren then
    notwendigeBedingung
      (Wertung.oder b.zurueckweisungAusFormellenGruenden
        (Wertung.und b.aufhebungMitAuftragNeuerEntscheidung (if b.ausspruchRekursZulaessig then .ja else .nein)))
  else .nichtGeregelt

/-- **§ 519 Abs 2 Satz 1:** Das Berufungsgericht darf die Zulässigkeit des Rekurses nach Abs 1 Z 2 nur aussprechen, wenn es die Voraussetzungen für gegeben erachtet, unter denen nach § 502 die Revision zulässig ist (‚nur‘: notwendige Bedingung); der Ausspruch ist kurz zu begründen (`besteht`, siehe `begruendungDesAusspruchs519`): sind die Voraussetzungen der Revision ausgeschlossen, ist der Ausspruch `ausgeschlossen`; sonst folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist.
    * @key p519/abs2/satz1 -/
def ausspruchRekursZulaessig519 (l : Revisionslage) : Ausgang :=
  match revision502 l with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 519 Abs 2 Satz 1 (zweiter Halbsatz):** Der Ausspruch über die Zulässigkeit des Rekurses ist kurz zu begründen: `besteht`, wenn ein Ausspruch ergangen ist; sonst regelt der Halbsatz nichts.
    * @key p519/abs2/satz1 -/
def begruendungDesAusspruchs519 (ausspruchErgangen : Bool) : Ausgang :=
  if ausspruchErgangen then .besteht else .nichtGeregelt

/-- **§ 519 Abs 2 Satz 2:** Im Fall eines solchen Ausspruchs ist das Verfahren in erster Instanz erst nach Rechtskraft des Aufhebungsbeschlusses fortzusetzen: Vor der Rechtskraft ist die Fortsetzung `ausgeschlossen`; nach der Rechtskraft folgt daraus allein nichts (‚nicht geregelt‘); ohne Ausspruch regelt Satz 2 nichts.
    * @key p519/abs2/satz2 -/
def fortsetzungDesVerfahrens519 (ausspruchErgangen rechtskraftDesAufhebungsbeschlusses : Bool) : Ausgang :=
  if ausspruchErgangen && !rechtskraftDesAufhebungsbeschlusses then .ausgeschlossen else .nichtGeregelt

/-- **§ 519 Abs 2 Satz 3:** Über einen solchen Rekurs kann der Oberste Gerichtshof durch Urteil in der Sache selbst erkennen, wenn die Streitsache zur Entscheidung reif ist: `besteht` (Befugnis), wenn sie spruchreif ist (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p519/abs2/satz3 -/
def sachentscheidungDurchUrteil519 (spruchreif : Wertung) : Ausgang :=
  Ausgang.ausWertung spruchreif

/-- Der Rekurs gegen den Aufhebungsbeschluss ist unzulässig, wenn das Erstgericht nur über einen Streitgegenstand entschieden hat, der die Grenze des § 501 Abs 1 nicht übersteigt; ein höherer Bewertungsausspruch des Berufungsgerichts bindet den Obersten Gerichtshof nicht (OGH RS0117339; die Rechtssatznennung ‚2 000 Euro‘ ist die Grenze seiner Zeit, das Modell wendet die heutige Grenze an, Annahme): `ausgeschlossen` bis zur Grenze, darüber ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 519 (mit § 501). -/
def rekursGegenAufhebungBagatelle519 (entscheidungErsterInstanz : Datum) (streitgegenstandDesErstgerichts : Nat) : Ausgang :=
  if streitgegenstandDesErstgerichts ≤ grenzeBagatelle entscheidungErsterInstanz then .ausgeschlossen else .nichtGeregelt

/-- Hat das Berufungsgericht die Nichtigkeitsberufung verworfen, kann es durch einen Rechtskraftvorbehalt keine Anfechtungsmöglichkeit eröffnen (OGH RS0043822): Der Vorbehalt ist `ausgeschlossen` wirksam, wenn die Nichtigkeitsberufung verworfen wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 519. -/
def rechtskraftvorbehaltWirksam519 (nichtigkeitsberufungVerworfen : Bool) : Ausgang :=
  if nichtigkeitsberufungVerworfen then .ausgeschlossen else .nichtGeregelt

/-! ## Erhebung des Rekurses (§ 520) -/

/-- Wo der Rekurs einzubringen ist. -/
inductive Gericht520 where
  /-- Bei dem Gericht, dessen Beschluss angefochten wird (oder dessen Vorsteher, Vorsitzender, beauftragter oder ersuchter Richter ihn erlassen hat). -/
  | gerichtDesAngefochtenenBeschlusses
  /-- Beim Gericht erster Instanz. -/
  | gerichtErsterInstanz
  deriving DecidableEq, Repr

/-- **§ 520 Abs 1 Satz 1:** Der Rekurs wird durch Überreichung eines Schriftsatzes bei dem Gericht erhoben, dessen Beschluss angefochten wird, doch sind Rekurse gegen Entscheidungen der zweiten Instanz beim Gericht erster Instanz zu überreichen; für die Rechtzeitigkeit zählt das Einlangen beim Gericht erster Instanz (OGH RS0006979).
    * @key p520/abs1/satz1 -/
def einbringungsgericht520 (beschlussDerZweitenInstanz : Bool) : Gericht520 :=
  if beschlussDerZweitenInstanz then .gerichtErsterInstanz else .gerichtDesAngefochtenenBeschlusses

/-- Wird der Rekurs gegen eine Entscheidung der zweiten Instanz bei dieser selbst eingebracht, ist er von Amts wegen dem Erstgericht zu überweisen (OGH RS0006979): `besteht`, wenn er bei der zweiten Instanz eingebracht wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 520 Abs 1. -/
def ueberweisungVonAmtsWegen520 (beschlussDerZweitenInstanz beiZweiterInstanzEingebracht : Bool) : Ausgang :=
  if beschlussDerZweitenInstanz && beiZweiterInstanzEingebracht then .besteht else .nichtGeregelt

/-- Eine unrichtige Bezeichnung des Rekursgerichts bildet keinen Grund zur Zurückweisung des Rechtsmittels (OGH RS0006923): Die Zurückweisung ist `ausgeschlossen`, wenn die Bezeichnung unrichtig ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 520. -/
def unrichtigeBezeichnungDesRekursgerichts520 (bezeichnungUnrichtig : Bool) : Ausgang :=
  if bezeichnungUnrichtig then .ausgeschlossen else .nichtGeregelt

/-- **§ 520 Abs 1 Satz 2 (mit der Rechtsprechung):** Rekurse müssen mit der Unterschrift eines Rechtsanwalts versehen sein; Rekursantrag und Rekursgründe sind nicht erforderlich, wohl aber die Angabe, inwieweit sich der Rekurswerber beschwert erachtet (OGH RS0006674); der Rekurs muss ein in sich geschlossener Schriftsatz sein, die bloße Verweisung auf andere Schriftsätze genügt nicht (RS0007029); ein bedingt erhobener Rekurs ist zurückzuweisen (RS0006954): `ausgeschlossen` ohne Rechtsanwaltsunterschrift oder bei einer Bedingung; sonst `besteht`, wenn Beschwerangabe und Geschlossenheit erfüllt sind, `ausgeschlossen`, wenn eines feststehend fehlt, sonst `offen`.
    * @key p520/abs1/satz2 -/
def rekursschriftErfuellt520 (unterschriftEinesRechtsanwalts bedingungOderBefristung : Bool) (beschwerAngegeben inSichGeschlossen : Wertung) : Ausgang :=
  if bedingungOderBefristung then .ausgeschlossen
  else AustrianLawLean.ZPO.Berufung461.ausgangDerBerufungsschrift unterschriftEinesRechtsanwalts (Wertung.und beschwerAngegeben inSichGeschlossen)

/-- **§ 520 Abs 2:** Wird ein Beschluss wegen der ihm zugrunde liegenden unrichtigen rechtlichen Beurteilung angefochten, ist § 506 Abs 2 entsprechend anzuwenden: Die Rechtsrüge ist darzulegen wie bei der Revision (`Revisionserhebung505.rechtsruegeDargelegt`); wird sie nicht geltend gemacht, regelt Abs 2 nichts.
    * @key p520/abs2 -/
def rechtsruegeImRekurs520 (rechtsruegeGeltendGemacht : Bool) (dargelegtAusgehendVomFestgestelltenSachverhalt : Wertung) : Ausgang :=
  if rechtsruegeGeltendGemacht then rechtsruegeDargelegt dargelegtAusgehendVomFestgestelltenSachverhalt else .nichtGeregelt

/-- Das Neuerungsverbot gilt auch im Rekursverfahren (OGH RS0042091): Neues Vorbringen ist `ausgeschlossen`; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 519 und § 520. -/
def neuerungImRekurs520 (neuesVorbringen : Bool) : Ausgang :=
  if neuesVorbringen then .ausgeschlossen else .nichtGeregelt

/-- Die Zurücknahme des Rekurses ist bedingungsfeindlich und unwiderruflich und bewirkt den sofortigen Eintritt der Rechtskraft (OGH RS0110466, analog § 484): Eine bedingte Zurücknahme bewirkt sie nicht (`ausgeschlossen`), die unbedingte schon (`besteht`); ein Widerruf (`_widerrufen`) ist unerheblich.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 520 (zum Rekurs, mit § 484). -/
def zuruecknahmeBewirktRechtskraft520 (bedingt : Bool) (_widerrufen : Bool) : Ausgang :=
  if bedingt then .ausgeschlossen else .besteht

/-! ## Sätze -/

/-- Wortlaut und Rechtsprechung: Ist die Anfechtung nicht ausgeschlossen, ist der Rekurs nach dem Wortlaut zulässig, nach der Rechtsprechung nur mit Beschwer und Rechtsschutzinteresse; fehlt die Beschwer, unterscheiden sich die Lesarten. -/
theorem rekurs514_lesarten :
    rekursZulaessig514 .wortlaut .nein .nein .nein = .besteht ∧
    rekursZulaessig514 .rechtsprechung .nein .nein .ja = .ausgeschlossen ∧
    rekursZulaessig514 .rechtsprechung .nein .ja .nein = .ausgeschlossen ∧
    rekursZulaessig514 .rechtsprechung .nein .ja .ja = .besteht ∧
    rekursZulaessig514 .rechtsprechung .nein .ja .offen = .offen ∧
    rekursZulaessig514 .wortlaut .nein .nein .nein ≠ rekursZulaessig514 .rechtsprechung .nein .nein .nein := by decide

theorem rekurs514_beispiele :
    rekursZulaessig514 .wortlaut .ja .ja .ja = .ausgeschlossen ∧ rekursZulaessig514 .wortlaut .offen .ja .ja = .offen ∧
    rekursZulaessig514 .rechtsprechung .ja .ja .ja = .ausgeschlossen := by decide

theorem bindung514_beispiele :
    rekursSchonNachBindung514 true = .besteht ∧ rekursSchonNachBindung514 false = .nichtGeregelt := by decide

theorem benennung514_beispiele :
    unrichtigeBenennungHindert514 true = .ausgeschlossen ∧ unrichtigeBenennungHindert514 false = .nichtGeregelt := by decide

theorem aufhebung514_beispiele :
    aufhebungAusNichtigkeit514 keinGrund = .nichtGeregelt ∧
    aufhebungAusNichtigkeit514 { keinGrund with z6RechtswegFehlt := .ja } = .besteht ∧
    aufhebungAusNichtigkeit514 { keinGrund with z6RechtswegFehlt := .offen } = .offen := by decide

theorem beschwerde515_beispiele :
    beschwerdeMitNaechstemRechtsmittel515 true .nein = .besteht ∧
    beschwerdeMitNaechstemRechtsmittel515 true .ja = .ausgeschlossen ∧
    beschwerdeMitNaechstemRechtsmittel515 true .offen = .offen ∧
    beschwerdeMitNaechstemRechtsmittel515 false .nein = .nichtGeregelt := by decide

/-- Wortlaut und Rechtsprechung: Nach dem Wortlaut bleibt das selbständige Rechtsmittel ausgeschlossen; nach der Rechtsprechung ist es zulässig, wenn keine weitere anfechtbare Entscheidung zu erwarten ist. -/
theorem selbstaendig515_lesarten :
    selbstaendigesRechtsmittel515 .wortlaut true .nein = .nichtGeregelt ∧
    selbstaendigesRechtsmittel515 .wortlaut true .ja = .nichtGeregelt ∧
    selbstaendigesRechtsmittel515 .wortlaut true .offen = .nichtGeregelt ∧
    selbstaendigesRechtsmittel515 .wortlaut false .nein = .nichtGeregelt ∧
    selbstaendigesRechtsmittel515 .rechtsprechung true .nein = .besteht ∧
    selbstaendigesRechtsmittel515 .rechtsprechung true .ja = .ausgeschlossen ∧
    selbstaendigesRechtsmittel515 .rechtsprechung true .offen = .offen ∧
    selbstaendigesRechtsmittel515 .rechtsprechung false .nein = .nichtGeregelt ∧
    selbstaendigesRechtsmittel515 .wortlaut true .nein ≠ selbstaendigesRechtsmittel515 .rechtsprechung true .nein := by decide

/-- Bis zur Grenze (Entscheidung am 1. 6. 2026: 270 000 Cent) kann nur gegen die Beschlüsse der Z 1 bis 6 Rekurs ergriffen werden; darüber, bei nicht vermögensrechtlichem Streitgegenstand und in den Verbandsstreitigkeiten regelt Abs 1 nichts. -/
theorem rekursNachAbs1_beispiele :
    rekursNachAbs1Von517 true 270000 ⟨2026, 6, 1⟩ keineAusnahme .anderer = .ausgeschlossen ∧
    rekursNachAbs1Von517 true 270000 ⟨2026, 6, 1⟩ keineAusnahme .prozesskosten = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 270000 ⟨2026, 6, 1⟩ keineAusnahme .verfahrenVerweigert = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 270001 ⟨2026, 6, 1⟩ keineAusnahme .anderer = .nichtGeregelt ∧
    rekursNachAbs1Von517 false 100 ⟨2026, 6, 1⟩ keineAusnahme .anderer = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ { keineAusnahme with z3VerbandMitAbgetretenemAnspruch := .ja } .anderer = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ { keineAusnahme with z3VerbandMitAbgetretenemAnspruch := .offen } .anderer = .offen ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ { keineAusnahme with z3VerbandMitAbgetretenemAnspruch := .offen } .prozesskosten = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme (.erstreckungUnterVerletzung134 .ja .ja) = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme (.erstreckungUnterVerletzung134 .ja .nein) = .ausgeschlossen ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme (.erstreckungUnterVerletzung134 .ja .offen) = .offen ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme .wiedereinsetzungAbgewiesen = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme .sicherheitFuerProzesskosten = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 100 ⟨2026, 6, 1⟩ keineAusnahme .aufhebungDerVollstreckbarkeitsbestaetigung = .nichtGeregelt := by decide

/-- Stichtag der Grenze: Bei einer Entscheidung erster Instanz am 31. 12. 2026 gilt noch die Grenze von 2 700 Euro, ab dem 1. 1. 2027 die von 3 500 Euro. -/
theorem bagatelle517_stichtag :
    rekursNachAbs1Von517 true 300000 ⟨2026, 12, 31⟩ keineAusnahme .anderer = .nichtGeregelt ∧
    rekursNachAbs1Von517 true 300000 ⟨2027, 1, 1⟩ keineAusnahme .anderer = .ausgeschlossen ∧
    rekursNachAbs1Von517 true 350000 ⟨2027, 1, 1⟩ keineAusnahme .anderer = .ausgeschlossen ∧
    rekursNachAbs1Von517 true 350001 ⟨2027, 1, 1⟩ keineAusnahme .anderer = .nichtGeregelt := by decide

theorem kostenrekurs517_beispiele :
    kostenrekursGrenze517 .wortlaut .kostenrekurs 5000 = .ausgeschlossen ∧
    kostenrekursGrenze517 .wortlaut .kostenrekurs 5001 = .nichtGeregelt ∧
    kostenrekursGrenze517 .wortlaut .kostenrekurs 0 = .ausgeschlossen := by decide

/-- Wortlaut und Rechtsprechung: Bei der Berufung im Kostenpunkt und im Außerstreitverfahren gilt die Grenze erst nach den Entscheidungen der Instanzgerichte. -/
theorem kostenrekurs517_lesarten :
    kostenrekursGrenze517 .wortlaut .berufungImKostenpunkt 5000 = .nichtGeregelt ∧
    kostenrekursGrenze517 .rechtsprechung .berufungImKostenpunkt 5000 = .ausgeschlossen ∧
    kostenrekursGrenze517 .wortlaut .kostenrekursImAusserstreitverfahren 100 = .nichtGeregelt ∧
    kostenrekursGrenze517 .rechtsprechung .kostenrekursImAusserstreitverfahren 100 = .ausgeschlossen ∧
    kostenrekursGrenze517 .rechtsprechung .berufungImKostenpunkt 5001 = .nichtGeregelt ∧
    (∀ g, kostenrekursGrenze517 .wortlaut .kostenrekurs g = kostenrekursGrenze517 .rechtsprechung .kostenrekurs g) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro g
  simp [kostenrekursGrenze517]

theorem besitzstoerung518_beispiele :
    rekursImBesitzstoerungsverfahren518 .jede true .verfahrenVerweigert = .nichtGeregelt ∧
    rekursImBesitzstoerungsverfahren518 .jede true .endbeschluss = .nichtGeregelt ∧
    rekursImBesitzstoerungsverfahren518 .jede true .anderer = .ausgeschlossen ∧
    rekursImBesitzstoerungsverfahren518 .jede true .einstweiligeVerfuegungNachVerhandlung = .ausgeschlossen ∧
    rekursImBesitzstoerungsverfahren518 .jede false .anderer = .nichtGeregelt ∧
    beschwerdeMitEndbeschlussVerbinden518 .jede .anderer = .besteht ∧
    beschwerdeMitEndbeschlussVerbinden518 .jede .einstweiligeVerfuegungNachVerhandlung = .besteht ∧
    beschwerdeMitEndbeschlussVerbinden518 .jede .endbeschluss = .nichtGeregelt ∧
    beschwerdeMitEndbeschlussVerbinden518 .jede .verfahrenVerweigert = .nichtGeregelt := by decide

/-- Die zwei Rechtssätze zur einstweiligen Verfügung auf Antrag in der Klage führen zu verschiedenen Ergebnissen; bei den anderen Beschlüssen stimmen sie überein. -/
theorem einstweilige_verfuegung518_lesarten :
    beschwerdeMitEndbeschlussVerbinden518 .jede .einstweiligeVerfuegungAufAntragInDerKlage = .besteht ∧
    beschwerdeMitEndbeschlussVerbinden518 .nurAufGrundDerVerhandlung .einstweiligeVerfuegungAufAntragInDerKlage = .nichtGeregelt ∧
    rekursImBesitzstoerungsverfahren518 .jede true .einstweiligeVerfuegungAufAntragInDerKlage = .ausgeschlossen ∧
    rekursImBesitzstoerungsverfahren518 .nurAufGrundDerVerhandlung true .einstweiligeVerfuegungAufAntragInDerKlage = .nichtGeregelt ∧
    (∀ b, b ≠ .einstweiligeVerfuegungAufAntragInDerKlage →
      beschwerdeMitEndbeschlussVerbinden518 .jede b = beschwerdeMitEndbeschlussVerbinden518 .nurAufGrundDerVerhandlung b) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro b h
  cases b <;> first | rfl | exact absurd rfl h

/-- Anmeldung des Rekurses gegen den Endbeschluss: wie bei der Berufung (Frist von 14 Tagen ab Zustellung der Protokollsabschrift, 27. 11. 2026: Ende 11. 12.). -/
theorem anmeldung518_beispiele :
    endbeschlussRekursNachAnmeldung518 kalender2026 true (tagNr 2026 11 27) .sofortMuendlich .ja = .besteht ∧
    endbeschlussRekursNachAnmeldung518 kalender2026 true (tagNr 2026 11 27) .keine .ja = .ausgeschlossen ∧
    endbeschlussRekursNachAnmeldung518 kalender2026 true (tagNr 2026 11 27) (.schriftsatzAm (tagNr 2026 12 11)) .ja = .besteht ∧
    endbeschlussRekursNachAnmeldung518 kalender2026 true (tagNr 2026 11 27) (.schriftsatzAm (tagNr 2026 12 14)) .ja = .ausgeschlossen ∧
    endbeschlussRekursNachAnmeldung518 kalender2026 false (tagNr 2026 11 27) .keine .ja = .nichtGeregelt := by decide

/-- Die Gründe der Anfechtung des Endbeschlusses: bis 2 700 Euro nur Nichtigkeit und unrichtige rechtliche Beurteilung; die übrigen Gründe sind ausgeschlossen. -/
theorem endbeschluss518_beispiele :
    endbeschlussAnfechtungsgrund518 ⟨2026, 6, 1⟩ 270000 .nein .uebrige = .ausgeschlossen ∧
    endbeschlussAnfechtungsgrund518 ⟨2026, 6, 1⟩ 270000 .nein .nichtigkeit = .nichtGeregelt ∧
    endbeschlussAnfechtungsgrund518 ⟨2026, 6, 1⟩ 270000 .nein .unrichtigeRechtlicheBeurteilung = .nichtGeregelt ∧
    endbeschlussAnfechtungsgrund518 ⟨2026, 6, 1⟩ 270001 .nein .uebrige = .nichtGeregelt ∧
    endbeschlussAnfechtungsgrund518 ⟨2027, 1, 1⟩ 300000 .nein .uebrige = .ausgeschlossen := by decide

/-- Die Beschlüsse des Berufungsgerichts: Beispiel mit Z 1, Z 2 mit und ohne Ausspruch, ohne Tatbestand (RS0123463: Beschlussform der als Rekurs bezeichneten Berufung), und außerhalb des Berufungsverfahrens (Zurückweisung der Revision, RS0112633). -/
theorem abs2519_beispiele :
    rekursNachAbs1Von519 ⟨true, .ja, .nein, false⟩ = .nichtGeregelt ∧
    rekursNachAbs1Von519 ⟨true, .nein, .ja, true⟩ = .nichtGeregelt ∧
    rekursNachAbs1Von519 ⟨true, .nein, .ja, false⟩ = .ausgeschlossen ∧
    rekursNachAbs1Von519 ⟨true, .nein, .nein, true⟩ = .ausgeschlossen ∧
    rekursNachAbs1Von519 ⟨true, .nein, .nein, false⟩ = .ausgeschlossen ∧
    rekursNachAbs1Von519 ⟨false, .nein, .nein, false⟩ = .nichtGeregelt ∧
    rekursNachAbs1Von519 ⟨true, .offen, .nein, false⟩ = .offen ∧
    rekursNachAbs1Von519 ⟨true, .nein, .offen, true⟩ = .offen ∧
    rekursNachAbs1Von519 ⟨true, .nein, .offen, false⟩ = .ausgeschlossen := by decide

/-- Der Ausspruch nach Abs 2: Ist die Revision ausgeschlossen (Entscheidungsgegenstand unter 5 000 Euro), ist auch der Ausspruch ausgeschlossen. -/
theorem ausspruch519_beispiele :
    ausspruchRekursZulaessig519 ⟨100, false, false, keineAusnahme, .ja, .ja⟩ = .ausgeschlossen ∧
    ausspruchRekursZulaessig519 ⟨3000001, false, false, keineAusnahme, .ja, .ja⟩ = .nichtGeregelt ∧
    ausspruchRekursZulaessig519 ⟨3000001, false, false, keineAusnahme, .ja, .offen⟩ = .offen ∧
    ausspruchRekursZulaessig519 ⟨3000001, false, false, keineAusnahme, .nein, .ja⟩ = .ausgeschlossen ∧
    begruendungDesAusspruchs519 true = .besteht ∧ begruendungDesAusspruchs519 false = .nichtGeregelt ∧
    fortsetzungDesVerfahrens519 true false = .ausgeschlossen ∧ fortsetzungDesVerfahrens519 true true = .nichtGeregelt ∧
    fortsetzungDesVerfahrens519 false false = .nichtGeregelt := by decide

theorem sachentscheidung519_beispiele :
    sachentscheidungDurchUrteil519 .ja = .besteht ∧ sachentscheidungDurchUrteil519 .nein = .nichtGeregelt ∧
    sachentscheidungDurchUrteil519 .offen = .offen := by decide

theorem aufhebungBagatelle519_beispiele :
    rekursGegenAufhebungBagatelle519 ⟨2026, 6, 1⟩ 270000 = .ausgeschlossen ∧
    rekursGegenAufhebungBagatelle519 ⟨2026, 6, 1⟩ 270001 = .nichtGeregelt ∧
    rekursGegenAufhebungBagatelle519 ⟨2027, 1, 1⟩ 350000 = .ausgeschlossen := by decide

theorem rechtskraftvorbehalt519_beispiele :
    rechtskraftvorbehaltWirksam519 true = .ausgeschlossen ∧ rechtskraftvorbehaltWirksam519 false = .nichtGeregelt := by decide

theorem einbringung520_beispiele :
    einbringungsgericht520 true = .gerichtErsterInstanz ∧ einbringungsgericht520 false = .gerichtDesAngefochtenenBeschlusses ∧
    ueberweisungVonAmtsWegen520 true true = .besteht ∧ ueberweisungVonAmtsWegen520 true false = .nichtGeregelt ∧
    ueberweisungVonAmtsWegen520 false true = .nichtGeregelt ∧
    unrichtigeBezeichnungDesRekursgerichts520 true = .ausgeschlossen ∧ unrichtigeBezeichnungDesRekursgerichts520 false = .nichtGeregelt := by decide

theorem rekursschrift520_beispiele :
    rekursschriftErfuellt520 true false .ja .ja = .besteht ∧
    rekursschriftErfuellt520 false false .ja .ja = .ausgeschlossen ∧
    rekursschriftErfuellt520 true true .ja .ja = .ausgeschlossen ∧
    rekursschriftErfuellt520 true false .nein .ja = .ausgeschlossen ∧
    rekursschriftErfuellt520 true false .ja .nein = .ausgeschlossen ∧
    rekursschriftErfuellt520 true false .offen .ja = .offen ∧
    rekursschriftErfuellt520 false false .offen .offen = .ausgeschlossen := by decide

theorem rechtsrueg520_beispiele :
    rechtsruegeImRekurs520 true .ja = .besteht ∧ rechtsruegeImRekurs520 true .nein = .ausgeschlossen ∧
    rechtsruegeImRekurs520 true .offen = .offen ∧ rechtsruegeImRekurs520 false .nein = .nichtGeregelt := by decide

theorem neuerung520_beispiele :
    neuerungImRekurs520 true = .ausgeschlossen ∧ neuerungImRekurs520 false = .nichtGeregelt := by decide

/-- Die Zurücknahme ist unbedingt wirksam, bedingt unwirksam; ein Widerruf ändert nichts. -/
theorem zuruecknahme520_beispiele :
    zuruecknahmeBewirktRechtskraft520 false false = .besteht ∧ zuruecknahmeBewirktRechtskraft520 true false = .ausgeschlossen ∧
    (∀ b, zuruecknahmeBewirktRechtskraft520 b true = zuruecknahmeBewirktRechtskraft520 b false) := by
  refine ⟨by decide, by decide, ?_⟩
  intro b
  rfl

end AustrianLawLean.ZPO.Rekurs514
