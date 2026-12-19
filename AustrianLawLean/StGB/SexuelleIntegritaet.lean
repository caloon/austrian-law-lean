import AustrianLawLean.Grundlagen.Wertung

/-!
# Vergewaltigung, geschlechtliche Nötigung, Schändung, sexueller Missbrauch von Unmündigen und Jugendlichen (§§ 201, 202, 205, 205a, 206, 207, 207b StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(Gesetzesnummer `10002296`): § 201 (`NOR40217855`), § 202 (`NOR40152323`), § 205 (`NOR40152324`), § 205a (`NOR40173745`), § 206 (`NOR40152325`), § 207 (`NOR40152326`), § 207b (`NOR40173698`).

Zitate:
* **§ 201 StGB:** „Wer eine Person mit Gewalt, durch Entziehung der persönlichen Freiheit oder durch Drohung mit gegenwärtiger Gefahr für Leib oder Leben (§ 89) zur Vornahme oder Duldung des Beischlafes oder einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung nötigt, ist mit Freiheitsstrafe von zwei bis zu zehn Jahren zu bestrafen. […] Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) oder eine Schwangerschaft der vergewaltigten Person zur Folge oder wird die vergewaltigte Person durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt oder in besonderer Weise erniedrigt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat aber den Tod der vergewaltigten Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 202 StGB:** „Wer außer den Fällen des § 201 eine Person mit Gewalt oder durch gefährliche Drohung zur Vornahme oder Duldung einer geschlechtlichen Handlung nötigt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) oder eine Schwangerschaft der genötigten Person zur Folge oder wird die genötigte Person durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt oder in besonderer Weise erniedrigt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat aber den Tod der genötigten Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 205 StGB:** „Wer eine wehrlose Person oder eine Person, die wegen einer Geisteskrankheit, wegen einer geistigen Behinderung, wegen einer tiefgreifenden Bewusstseinsstörung oder wegen einer anderen schweren, einem dieser Zustände gleichwertigen seelischen Störung unfähig ist, die Bedeutung des Vorgangs einzusehen oder nach dieser Einsicht zu handeln, unter Ausnützung dieses Zustands dadurch missbraucht, dass er mit ihr den Beischlaf oder eine dem Beischlaf gleichzusetzende Handlung vornimmt oder sie zur Vornahme oder Duldung des Beischlafes oder einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung mit einer anderen Person oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine dem Beischlaf gleichzusetzende geschlechtliche Handlung an sich selbst vorzunehmen, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. […] Wer außer dem Fall des Abs. 1 eine wehrlose oder psychisch beeinträchtigte Person (Abs. 1) unter Ausnützung dieses Zustands dadurch missbraucht, dass er an ihr eine geschlechtliche Handlung vornimmt oder von ihr an sich vornehmen lässt oder sie zu einer geschlechtlichen Handlung mit einer anderen Person oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine geschlechtliche Handlung an sich selbst vorzunehmen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) oder eine Schwangerschaft der missbrauchten Person zur Folge oder wird die missbrauchte Person durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt oder in besonderer Weise erniedrigt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat die Tat aber den Tod der missbrauchten Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 205a StGB:** „Wer mit einer Person gegen deren Willen, unter Ausnützung einer Zwangslage oder nach vorangegangener Einschüchterung den Beischlaf oder eine dem Beischlaf gleichzusetzende geschlechtliche Handlung vornimmt, ist, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen. […] Ebenso ist zu bestrafen, wer eine Person auf die im Abs. 1 beschriebene Weise zur Vornahme oder Duldung des Beischlafes oder einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung mit einer anderen Person oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu veranlasst, eine dem Beischlaf gleichzusetzende geschlechtliche Handlung unfreiwillig an sich selbst vorzunehmen.“
* **§ 206 StGB:** „Wer mit einer unmündigen Person den Beischlaf oder eine dem Beischlaf gleichzusetzende geschlechtliche Handlung unternimmt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. […] Ebenso ist zu bestrafen, wer eine unmündige Person zur Vornahme oder Duldung des Beischlafes oder einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung mit einer anderen Person oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine dem Beischlaf gleichzusetzende geschlechtliche Handlung an sich selbst vorzunehmen. […] Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) oder eine Schwangerschaft der unmündigen Person zur Folge oder wird die unmündige Person durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt oder in besonderer Weise erniedrigt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod der unmündigen Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen. […] Übersteigt das Alter des Täters das Alter der unmündigen Person nicht um mehr als drei Jahre, wird die unmündige Person durch die Tat weder längere Zeit hindurch in einen qualvollen Zustand versetzt noch in besonderer Weise erniedrigt und hat die Tat weder eine schwere Körperverletzung (§ 84 Abs. 1) noch den Tod der unmündigen Person zur Folge, so ist der Täter nach Abs. 1 und 2 nicht zu bestrafen, es sei denn, die unmündige Person hätte das 13. Lebensjahr noch nicht vollendet.“
* **§ 207 StGB:** „Wer außer dem Fall des § 206 eine geschlechtliche Handlung an einer unmündigen Person vornimmt oder von einer unmündigen Person an sich vornehmen läßt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. […] Ebenso ist zu bestrafen, wer eine unmündige Person zu einer geschlechtlichen Handlung (Abs. 1) mit einer anderen Person oder, um sich oder einen Dritten geschlechtlich zu erregen oder zu befriedigen, dazu verleitet, eine geschlechtliche Handlung an sich selbst vorzunehmen. […] Hat die Tat eine schwere Körperverletzung (§ 84 Abs. 1) zur Folge oder wird die unmündige Person durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt oder in besonderer Weise erniedrigt, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod der unmündigen Person zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen. […] Übersteigt das Alter des Täters das Alter der unmündigen Person nicht um mehr als vier Jahre, wird die unmündige Person durch die Tat weder längere Zeit hindurch in einen qualvollen Zustand versetzt noch in besonderer Weise erniedrigt und ist keine der Folgen des Abs. 3 eingetreten, so ist der Täter nach Abs. 1 und 2 nicht zu bestrafen, es sei denn, die unmündige Person hätte das zwölfte Lebensjahr noch nicht vollendet.“
* **§ 207b StGB:** „Wer an einer Person, die das 16. Lebensjahr noch nicht vollendet hat und aus bestimmten Gründen noch nicht reif genug ist, die Bedeutung des Vorgangs einzusehen oder nach dieser Einsicht zu handeln, unter Ausnützung dieser mangelnden Reife sowie seiner altersbedingten Überlegenheit eine geschlechtliche Handlung vornimmt, von einer solchen Person an sich vornehmen lässt oder eine solche Person dazu verleitet, eine geschlechtliche Handlung an einem Dritten vorzunehmen oder von einem Dritten an sich vornehmen zu lassen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. […] Wer an einer Person, die das 18. Lebensjahr noch nicht vollendet hat, unter Ausnützung einer Zwangslage dieser Person eine geschlechtliche Handlung vornimmt, von einer solchen Person an sich vornehmen lässt oder eine solche Person dazu verleitet, eine geschlechtliche Handlung an einem Dritten vorzunehmen oder von einem Dritten an sich vornehmen zu lassen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. […] Wer eine Person, die das 18. Lebensjahr noch nicht vollendet hat, unmittelbar durch ein Entgelt dazu verleitet, eine geschlechtliche Handlung an ihm oder einem Dritten vorzunehmen oder von ihm oder einem Dritten an sich vornehmen zu lassen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modell gibt je Paragraph an, ob der Tatbestand erfüllt ist, welche Strafdrohung gilt (mit den Stufen der Folgen: schwere Körperverletzung,
Schwangerschaft, qualvoller Zustand, besondere Erniedrigung, Tod) und ob ein Strafausschluss (Altersdifferenz bei Unmündigen) eingreift.
„Tatbestand nicht erfüllt“ ist ein eigener Ausgang und nie „straflos“; fehlende Angaben (Wertungen) führen zu `offen`, eine offene Folge zu „strafbar,
Rahmen offen“. Das Modul legt keinen allgemeinen Baustein an; `Rahmen` und `Ergebnis` sind lokal und schmal (später ersetzbar durch `Strafrahmen`
und `qualifiziere` des Allgemeinen Teils, Paket 1). Es enthält keine Beratung zu Straftaten, nur ein Modell der Rechtslage.

Der Begriff „geschlechtliche Handlung“ und die Gleichstellung mit dem Beischlaf stehen als Eingabe `Art` (der Aufrufer ordnet ein), die Rechtssätze unten
nennen die Auslegung. Alter wird in vollendeten Lebensmonaten geführt (Altersgrenzen sind in vollendeten Monaten genau; beim Altersabstand ‚nicht um mehr als drei/vier Jahre‘ lässt der Grenzmonat die Tage offen, das Ergebnis ist dort `offen`).

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 201 (205 Treffer), § 202 (110), § 205 (36), § 205a (0), § 206 (57), § 207 (90), § 207b (6).
Bei allen Paragraphen mit mehr als zehn Treffern sind nur die ersten zehn gelesen, die übrigen nicht. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 201, OGH **RS0130997** (`ECLI:AT:OGH0002:2016:RS0130997`, 14Os87/16z; 12Os83/21d; 15Os151/23d; 11Os96/24p; 14Os106/26h; 2026-10-20): »Das fehlende Einverständnis des Opfers ist implizites Tatbestandsmerkmal des § 201 StGB und muss vom Vorsatz des Täters umfasst sein.« Das fehlende Einverständnis ist implizites Merkmal des Tatbestands und muss vom Vorsatz umfasst sein. Im Modell Wertung `einverstaendnis` (Tatbestand verlangt `nein`) und `vorsatz`.
* § 201, OGH **RS0095071** (`ECLI:AT:OGH0002:1993:RS0095071`, 15Os68/93 (15Os69/93); 11Os60/07v; 11Os97/14w; 15Os70/19m; 13Os31/22s; 11Os1/24t; 15Os114/25s; 12Os70/26z; 2026-09-09): »Das Fehlen der Einwilligung ist Tatbestandsmerkmal, weil die Abnötigung eines Verhaltens sich begrifflich nur auf die Beugung oder Brechung des widerstrebenden Willens des Tatopfers beziehen kann.« Ebenso für die Nötigungsdelikte allgemein: Die Einwilligung fehlt als Tatbestandsmerkmal (`einverstaendnis`).
* § 201, OGH **RS0118696** (`ECLI:AT:OGH0002:2004:RS0118696`, 11Os10/04; 11Os12/06h; 12Os59/06b; 14Os103/06p; 11Os141/06d; 12Os88/07v; 11Os44/07s; 12Os132/07i; 14Os90/10g; 12Os102/13m; 14Os109/19i; 12Os17/21y; 15Os134/20z; 15Os40/21b; 12Os139/25w; 12Os48/26i; 15Os79/26w; 2026-10-19): »Die Drohung muss sich auf eine gegenwärtige Gefahr für die Gesundheit oder die körperliche Sicherheit beziehen, sodass die Drohung mit einer bloßen körperlichen Misshandlung im Sinn des § 83 Abs 2 StGB als Begehungsmittel ausscheidet. Die wörtliche Drohung, jemanden zu schlagen, kann - je nach den Umständen - sowohl (im Sinn ihres Wortlauts) als solche mit einer bloßen Misshandlung, aber auch als solche mit einer Körperverletzung verstanden werden.« Auslegung der Drohung bei § 201 Abs 1 (Gefahr für Leib oder Leben): Eine bloße Misshandlung genügt nicht, der Wortlaut „Drohung zu schlagen“ kann je nach Umständen beides sein. Wertung `drohungLeibLeben`; das Modell entscheidet sie nicht.
* § 201, OGH **RS0095232** (`ECLI:AT:OGH0002:1992:RS0095232`, 12Os74/92; 15Os31/93; 15Os141/93; 14Os178/94; 11Os77/97 (11Os78/97); 13Os111/99; 14Os2/04; 13Os102/05g; 13Os45/06a; 13Os118/08i; 14Os65/12h; 12Os9/15p; 11Os13/17x; 12Os125/17z; 14Os24/19i; 14Os90/19w; 12Os112/20t; 14Os104/21g; 14Os62/26p; 12Os39/26s; 14Os78/26s; 2026-09-22): »Den Kriterien der Gewalt im Sinn des § 201 Abs 2 StGB genügt nach gefestigter Judikatur jede Art von Gewalt als Einsatz einer nicht ganz unerheblichen physischen Kraft zur Überwindung eines wirklichen oder vermuteten Widerstandes, ohne dass daraus eine Körperverletzung oder Gesundheitsschädigung folgen muss.« Auslegung der Gewalt (Wertung `gewalt`).
* § 201, OGH **RS0095776** (`ECLI:AT:OGH0002:1990:RS0095776`, 11Os47/90; 14Os121/95; 13Os111/99; 13Os45/06a; 15Os26/07y; 11Os39/13i; 15Os41/18w; 14Os104/21g; 12Os71/22s; 14Os20/25k; 11Os39/25g; 15Os4/26s; 11Os40/26f; 15Os48/26m; 14Os61/26s; 2026-09-22): »Unter Gewalt im Sinn des § 202 Abs 1 StGB nF ist die Anwendung jeder nach Lage des Falles überlegenen und zur Beugung bzw Beseitigung eines tatsächlichen oder etwa zu erwartenden Widerstandswillens des Opfers geeigneten physischen Kraft zu verstehen, wobei das bloße Festhalten einer Person genügt.« Auslegung der Gewalt bei § 202 Abs 1 (Wertung `gewalt`); das bloße Festhalten genügt.
* § 202, OGH **RS0120379** (`ECLI:AT:OGH0002:2005:RS0120379`, 13Os102/05g; 15Os6/11p; 15Os98/11t; 13Os43/14v; 15Os133/20b; 14Os39/26f; 2026-05-19): »Der Einsatz betäubender Mittel ist als Gewalt (auch iSd § 201 Abs 1 StGB idgF) anzusehen. Dieser erweiterte, auf die Beeinträchtigung der Willensfreiheit abstellende Gewaltbegriff setzt allerdings voraus, dass dem Tatopfer ein betäubendes (berauschendes) Mittel ohne seinen Willen verabreicht wird, welches in seiner Wirkung dazu führt, dass eine tiefgreifende Bewusstseinsstörung hervorgerufen wird, in der dem Opfer eine eigenständige Willensentfaltung unmöglich gemacht wird. Nur dann entspricht das Hervorrufen dieses Zustands der Anwendung von umfassender Gewalt, die mit der völligen Ausschaltung der Willensbildung beim Opfer einhergeht. Das heimliche Verabreichen eines Betäubungsmittels in einer Dosis, welche diese Fähigkeit zur eigenständigen Willensbildung noch nicht ausschaltet, kann hingegen die strafrechtlich geschützte freie Willensbetätigung des Opfers -anders als bei der sonstigen Gewalteinwirkung - weder umlenken noch fremdsteuern, weil dem Tatobjekt mangels Kenntnis eines auf ihn wirkenden Mittels nicht bewusst wird, dass von ihm eine (vom Täter bezweckte) Verhaltensänderung erreicht werden soll. Dass das Opfer durch die Verabreichung eines berauschenden Mittels leichter beeinflussbar wird, kann aber selbst bei extensiver Auslegung des Gewaltbegriffes noch nicht als das Rechtsgut der Freiheit beeinträchtigende und vom Betroffenen als auf ihn einwirkend wahrnehmbare Willenssteuerung angesehen werden.« Auslegung der Gewalt: betäubende Mittel nur bei tiefgreifender Bewusstseinsstörung (Wertung `gewalt`).
* § 205, OGH **RS0090720** (`ECLI:AT:OGH0002:1990:RS0090720`, 12Os80/90; 16Os21/91; 13Os21/92; 13Os113/93; 13Os149/94; 14Os60/02; 13Os92/09t (13Os104/09g; 13Os130/09f); 13Os121/11k; 13Os96/13m; 15Os45/14b; 13Os32/14a; 11Os116/14i; 11Os126/14k; 11Os4/17y; 13Os47/17m; 13Os87/17v (113Os98/17m); 13Os147/17t; 11Os19/20h; 14Os104/21g; 15Os12/22m; 14Os109/22v; 14Os30/23b; 14Os129/23m; 12Os131/24t; 14Os118/24w; 2025-02-25): »Nach der für die Deliktsvollendung maßgebenden verbal fixierten Tätigkeitsform (".... zur Vornahme und Duldung des Beischlafes oder einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung nötigt ....") genügt ein "Unternehmen" des Beischlafs (vgl die Judikatur zu § 206 StGB) oder von diesem gleichzusetzenden geschlechtlichen Handlungen, wenn das Tatopfer mithin solche Akte vorzunehmen oder zu dulden beginnt.« Auslegung der Tätigkeitsform bei § 201 (Beginn genügt, „Unternehmen“); das Modell kennt keinen Versuch (§ 15 StGB nicht modelliert), die Wertung `gewalt` und die Art der Handlung sind Eingaben.
* § 206, OGH **RS0094905** (`ECLI:AT:OGH0002:1989:RS0094905`, 14Os127/89; 13Os10/90; 12Os166/89; 12Os80/90; 15Os11/92; 14Os169/93; 14Os188/93; 15Os149/95; 11Os48/00; 13Os162/00; 15Os72/01; 15Os88/01; 11Os70/02; 14Os42/03; 14Os2/04; 13Os7/04; 14Os126/04; 11Os88/05h; 11Os4/05f; 14Os15/06x; 13Os141/06v; 13Os64/07x; 13Os185/08t; 15Os100/09h; 11Os131/10i; 14Os57/11f (14Os58/11b; 14Os69/11w); 11Os91/11h; 12Os183/11w; 11Os105/12v; 11Os11/13x; 13Os18/13s; 12Os63/13a; 11Os102/13d; 15Os109/13p; 13Os54/13k; 11Os134/13k; 15Os31/14v; 13Os43/14v; 13Os45/15i; 14Os91/15m; 12Os74/16y; 12Os61/17p; 12Os58/20a; 14Os86/20h; 11Os117/22y; 13Os121/22a; 14Os117/23x; 12Os129/23x; 14Os20/25k; 14Os71/25k; 2025-09-04): »Unter geschlechtlichen Handlungen, die dem Beischlaf gleichzusetzen, das heißt nach dem allgemeinen Verständnis in der Summe ihrer Auswirkungen und Begleiterscheinungen einem solchen vergleichbar sind, ist "jede auf Befriedigung des Geschlechtstriebes gerichtete Form einer oralen, vaginalen oder analen Penetration" zu verstehen (JAB zur Vergewaltigung, Punkt 7). Dabei kommt es nicht darauf an, ob die Tathandlung der geschlechtlichen Befriedigung beider Partner dient; durch die Gleichstellung von Beischlaf und beischlafsähnlichen Sexualakten sollte vielmehr der vergleichbaren Intensität und sexuellen Inanspruchnahme des Opfers und der Schwere des Eingriffes in die sexuelle Selbstbestimmung sowie dem Ausmaß der Demütigung und Erniedrigung Rechnung getragen werden. Ein Mundverkehr ist demnach strafrechtlich wie ein Beischlaf zu behandeln und diese Form der geschlechtlichen Betätigung als eine dem Beischlaf gleichzusetzende Handlung zu werten.« Auslegung von „dem Beischlaf gleichzusetzen“: orale, vaginale und anale Penetration. Das ist die Zuordnung zu `Art.beischlafGleich`.
* § 201, OGH **RS0132647** (`ECLI:AT:OGH0002:2019:RS0132647`, 14Os47/19x; 14Os25/19m; 11Os126/19t; 14Os104/21g; 11Os93/24x; 11Os66/26d; 2026-08-25): »Nach gefestigter jüngerer Rechtsprechung erfüllt jede digitale (Vaginal‑)Penetration das Tatbild (einer dem Beischlaf gleichzusetzenden geschlechtlichen Handlung).« Ebenso: jede digitale (Vaginal-)Penetration (`Art.beischlafGleich`).
* § 201, OGH **RS0095211** (`ECLI:AT:OGH0002:1993:RS0095211`, 14Os144/93; 14Os188/93; 15Os21/95; 15Os15/95; 11Os77/97 (11Os78/97); 11Os101/99; 14Os42/03; 15Os114/12x; 15Os31/14v; 14Os91/15m; 12Os86/21w; 11Os93/24x; 15Os65/25k; 11Os66/26d; 2026-08-25): »Zur Frage der Einführung eines Fingers in die Scheide einer Unmündigen als dem Beischlaf gleichzusetzende geschlechtliche Handlung: Da ein Eindringen mit dem männlichen Glied in die Scheide einer Frau ohnedies als Beischlaf tatbildlich ist, ist zu folgern, daß der Gesetzgeber mit der beispielhaften Anführung auch einer vaginalen Penetration als einer dem Beischlaf gleichzusetzenden Handlung andere Formen des Eindringens in die Scheide einer Frau als tatbestandsmäßig erfassen wollte.« Ältere Fassung derselben Auslegung: Eindringen eines Fingers in die Scheide (`Art.beischlafGleich`).
* § 202, OGH **RS0095733** (`ECLI:AT:OGH0002:1992:RS0095733`, 13Os20/92; 13Os56/03; 12Os46/05i; 14Os142/06y; 12Os131/07t; 12Os151/08k; 12Os5/09s; 12Os67/10k; 11Os11/13x; 11Os11/14y; 12Os23/14w; 13Os43/14v; 13Os45/15i; 12Os74/16y; 15Os63/17d; 11Os33/18i; 15Os74/19z; 11Os68/20i; 12Os58/20a; 14Os53/21g; 14Os104/21g; 14Os120/21k; 15Os12/22m; 15Os54/22p; 11Os117/22y; 13Os121/22a; 15Os38/22k; 14Os114/23f; 12Os131/24t; 14Os20/25k; 15Os40/26k; 2026-05-06): »Als geschlechtliche Handlungen im Sinne des § 202 StGB idF der StGNov 1989, BGBl 1989/242, sind solche objektiv erkennbar sexualbezogenen Handlungen anzusehen, die sowohl nach ihrer Bedeutung als auch nach Intensität und Dauer von einiger Erheblichkeit sind, so dass in ihnen nach den Wertmaßstäben eines sozial integrierten Durchschnittsmenschen eine unzumutbare, sozial störende Rechtsgutbeeinträchtigung im Intimbereich zu erblicken ist.« Auslegung von „geschlechtliche Handlung“ (`Art.geschlechtlich`): Erheblichkeit; die Auslegung bezieht sich auf § 202 in der damaligen Fassung.
* § 207, OGH **RS0078135** (`ECLI:AT:OGH0002:2000:RS0078135`, 15Os21/00; 14Os142/06y; 14Os87/08p; 13Os62/09f; 12Os5/09s; 15Os103/13f; 11Os11/14y; 14Os44/14y; 12Os165/14b; 15Os94/15k; 12Os71/18k; 14Os147/18a; 11Os68/20i; 14Os53/21g; 11Os117/22y; 15Os40/26k; 2026-05-06): »Zum Begriff der geschlechtlichen Handlung: Der früher von der Legistik verwendete Begriff "Unzucht" und "unzüchtige Handlungen" wird durch die neue, inhaltsgleiche Umschreibung "geschlechtliche Handlung" ersetzt, ohne ein zusätzliches Merkmal der sexuellen Lustbetonung ins Tatbild aufzunehmen.« Zum Begriff „geschlechtliche Handlung“ (`Art.geschlechtlich`): Der frühere Begriff „Unzucht“ ist inhaltsgleich ersetzt, ohne zusätzliches Merkmal sexueller Lustbetonung.
* § 207, OGH **RS0102141** (`ECLI:AT:OGH0002:1996:RS0102141`, 13Os87/96 (13Os88/96); 14Os1/05m; 14Os73/08d; 15Os24/12m; 15Os103/13f; 12Os106/13z; 12Os147/13d; 14Os44/14y; 11Os144/15h; 14Os49/15k; 14Os135/18m; 14Os5/19w; 14Os12/19z; 12Os58/20a; 11Os33/23x; 15Os102/23y; 14Os142/25a; 15Os40/26k; 2026-05-06): »Eine dem Verbrechenstatbestand des § 207 Abs 1 StGB entsprechende Unzucht im Sinne geschlechtlichen Missbrauchs liegt jedenfalls dann vor, wenn zur unmittelbaren Geschlechtssphäre gehörige Körperpartien des Täters oder des Opfers mit dem Körper des (jeweils) anderen in einen sexual sinnbezogenen und nicht bloß flüchtigen Kontakt gebracht werden. Soweit die Judikatur flüchtige Berührungen zur Tatbestandsverwirklichung nicht genügen lässt, wird damit lediglich in verschiedenen Lebensbereichen anzutreffenden, immer wieder ungewollten Berührungskontakten zwischen Menschen Rechnung getragen, welche von so geringer Intensität und Dauer sind, dass darin eine Beziehung zum Geschlechtsleben oder doch eine einem geschlechtlichen Missbrauch entsprechende Betätigung zum Nachteil der geschützten Sexualsphäre einer Person nicht zum Ausdruck kommt.« Auslegung bei § 207 Abs 1: Berührung der Geschlechtssphäre mit sexuellem, nicht bloß flüchtigem Kontakt genügt (`Art.geschlechtlich`).
* § 207, OGH **RS0095315** (`ECLI:AT:OGH0002:1990:RS0095315`, 13Os10/90; 12Os75/91; 12Os88/01 (12Os100/01); 15Os146/02; 12Os118/05b; 13Os5/06v; 14Os143/06w; 15Os14/07h; 11Os113/10t; 14Os65/12h; 12Os102/12k; 15Os165/13y; 13Os77/14v; 13Os134/14a; 13Os43/14v; 14Os67/16h; 12Os22/17b; 14Os97/17x; 15Os11/18h; 14Os41/18p; 12Os133/17a; 13Os78/18x; 15Os107/18a; 11Os90/20z; 15Os27/21s; 15Os101/21y; 13Os62/23a; 15Os31/25k; 11Os59/25y; 15Os150/25k; 14Os130/25m; 14Os58/26z; 2026-06-30): »In besonderer Weise erniedrigt wird die vergewaltigte Person, wenn die Tat unter Begleitumständen verübt wird, die das mit einer Vergewaltigung notwendigerweise verbundene Maß der Demütigung des Opfers erheblich überschreiten (Punkt 8 JAB, 927 BlgNR XVII.GP).« Auslegung von „in besonderer Weise erniedrigt“ (Folge, Wertung `erniedrigung`).
* § 205, OGH **RS0114590** (`ECLI:AT:OGH0002:2001:RS0114590`, 15Os178/00; 11Os126/19t; 11Os59/25y; 14Os80/26k; 2026-09-22): »Der Tatbestand der Schändung nach § 205 StGB kommt nur zur Anwendung, wenn das Opfer im Tatzeitpunkt das 14. Lebensjahr überschritten hat, weil § 205 StGB bei Unmündigen vom Verbrechen nach § 207 StGB verdrängt wird.« § 205 gilt nur bei Opfern, die das 14. Lebensjahr überschritten haben; bei Unmündigen geht § 207 vor. Das Modell verlangt für § 205 ein vollendetes vierzehntes Lebensjahr (siehe Spannungen).
* § 205, OGH **RS0130916** (`ECLI:AT:OGH0002:2016:RS0130916`, 12Os47/16b; 12Os93/16t; 15Os87/25w; 2025-09-10): »Ein Missbrauch iSd § 205 Abs 1 StGB liegt nur dann vor, wenn der Täter das Opfer in einer gegen dessen Interessen gerichteten Weise ausnützt.« Auslegung von „missbraucht“ (§ 205 Abs 1): Ausnützung gegen die Interessen des Opfers (Wertung `ausnuetzung`).
* § 205, OGH **RS0102727** (`ECLI:AT:OGH0002:1996:RS0102727`, 11Os78/96; 14Os141/96; 12Os83/07h; 13Os32/10w; 11Os78/14a; 12Os165/14b; 15Os122/18g; 12Os31/22h; 12Os43/22y; 13Os32/23i; 15Os125/23f; 15Os15/24f; 13Os84/24p; 14Os118/24w; 12Os79/25x; 11Os59/25y; 15Os148/25s; 2026-01-20): »Sowohl eine schlafende als auch eine im Erwachen begriffene Person kann sich in einem Zustand befinden, der sie zum Widerstand unfähig macht, sodass sie als Deliktsobjekt und Opfer der Schändung in Betracht kommt.« Auslegung von „wehrlos“: auch eine schlafende oder im Erwachen begriffene Person kann zum Widerstand unfähig sein (Wertung `zustand`).
* § 205, OGH **RS0119550** (`ECLI:AT:OGH0002:2004:RS0119550`, 14Os138/04; 14Os140/04; 14Os18/05m; 11Os70/05m; 11Os99/05a; 13Os102/05g; 15Os94/08z; 11Os108/18v; 13Os94/23g; 15Os125/23f; 14Os135/23v; 12Os19/24x; 2024-03-21): »Dem in § 205 Abs 1 StGB idF nach dem StRÄG 2004 verwendeten Begriff "wehrlos" kommt derselbe Bedeutungsinhalt zu wie dem Ausdruck "widerstandsunfähig" in der alten Fassung. Da die Strafdrohung der neuen Bestimmung keine Untergrenze aufweist, ist das neue Gesetz für den Angeklagten in seinen Gesamtwirkungen günstiger als jenes, das zur Zeit der Tat gegolten hat, sodass es nach § 61 StGB anzuwenden ist.« „Wehrlos“ bedeutet dasselbe wie das frühere „widerstandsunfähig“; Übergangsrecht (§ 61 StGB) nicht modelliert (Wertung `zustand`).
* § 207b, OGH **RS0118877** (`ECLI:AT:OGH0002:2004:RS0118877`, 14Os44/04; 11Os36/05m; 13Os130/07b; 2007-12-05): »§ 207b StGB kommt nur bei jugendlichen Personen, die also das 14. Lebensjahr bereits vollendet haben, zum Tragen. Wenn aber unmündige Personen von der Tat betroffen sind, ist nur § 207 StGB anzuwenden.« § 207b gilt nur bei Jugendlichen, die das 14. Lebensjahr vollendet haben, bei Unmündigen nur § 207. Das Modell verlangt für § 207b ein vollendetes vierzehntes Lebensjahr.
* § 207b, OGH **RS0122318** (`ECLI:AT:OGH0002:2007:RS0122318`, 15Os40/07g; 14Os37/19a; 2019-06-25): »Ein unmittelbares Verleiten zu einer geschlechtlichen Handlung gegen Entgelt liegt vor, wenn die Zuwendung oder auch das bloße Anbieten von Entgelt für die Bereitschaft des (der) Jugendlichen zum Sexualkontakt ursächlich ist, das heißt das Opfer dadurch konkret zur Vornahme oder Duldung sexueller Handlungen bestimmt wird. […] im Sinn des § 207b StGB bedeutet nichts anderes als […], nämlich das Erwecken eines Handlungsentschlusses, wobei es nicht darauf ankommt, ob die jugendliche Person grundsätzlich zur Prostitution bereit war. Entscheidend ist vielmehr, dass sie in einzelnen konkreten Fällen durch das (unter Umständen über ihr Verlangen) angebotene oder zugewendete Entgelt tatsächlich zur Vornahme geschlechtlicher Handlungen veranlasst worden ist.« Auslegung von „verleiten“ in § 207b Abs 3 (Wertung `entgeltVerleitet`): bestimmen, ursächliches Entgelt.
* § 207b, OGH **RS0132563** (`ECLI:AT:OGH0002:2019:RS0132563`, 14Os24/19i; 2019-04-09): »Ein schriftliches Anbot, für die Duldung geschlechtlicher Handlungen Geld zu zahlen, ist Ausführungshandlung iSd § 207b Abs 3 StGB (nicht bloß straflose Vorbereitungshandlung), auch wenn der Täter (wie hier) die Ablehnung des Opfers akezptiert.« § 207b Abs 3: Auch ein schriftliches Anbot von Entgelt ist Ausführungshandlung (Versuchsfragen sind nicht modelliert).
* § 207b, OGH **RS0120169** (`ECLI:AT:OGH0002:2005:RS0120169`, 11Os36/05m; 2005-07-26): »Als Zwangslage im Sinne des § 207b Abs 2 StGB ist ein solches Zusammentreffen widriger Umstände zu verstehen, durch die eine unter sechzehn Jahre alte Person sich nach ihren persönlichen Verhältnissen genötigt sieht, geschlechtliche Handlungen vorzunehmen oder an sich vornehmen zu lassen, zu denen sie sich ohne diese Umstände nie verstanden hätte. Diese Zwangslage muss zwar die unter sechzehnjährige Person betreffen, kann aber - ebenso wie bei einer durch gefährliche Drohung ausgelösten Drucksituation - auch durch ein Übel, das einem der unter sechzehn Jahre alten Person Nahestehenden ([…]) droht, begründet werden. Für die Annahme einer Zwangslage ist zudem nicht entscheidend, ob das ihr zu Grunde liegende Übel objektiv gegeben ist oder bloß vorgetäuscht wird. In letzterem Fall würde das Vergehen des sexuellen Missbrauches von Jugendlichen nach § 207b Abs 2 StGB mit dem Vergehen der Täuschung nach § 108 Abs 1 StGB in Tateinheit zusammentreffen.« Auslegung von „Zwangslage“ bei § 207b Abs 2 (Wertung `zwangslage`); der Rechtssatz spricht von »unter sechzehn Jahre« (siehe Spannungen).
* § 201, OGH **RS0120828** (`ECLI:AT:OGH0002:2006:RS0120828`, 15Os26/06x; 11Os82/06b; 14Os52/07i; 13Os149/08y (13Os150/08w); 12Os23/09p; 13Os114/09b; 12Os4/11x; 14Os24/11b; 15Os38/11v; 13Os114/11f; 13Os100/11x; 15Os102/11f; 14Os134/11d; 14Os172/11t; 12Os105/12a; 15Os166/12v; 15Os52/13f; 15Os109/13p; 11Os161/13f; 14Os7/14g; 11Os32/16i; 12Os128/16i; 15Os41/17v; 12Os41/17x; 14Os12/19z; 14Is108/19t; 14Os114/19z; 12Os124/19f; 12Os107/19f; 11Os12/21f; 14Os60/21m; 15Os28/21p; 15Os49/21a; 15Os100/21a; 12Os148/21p; 11Os125/21y; 11Os24/22x; 12Os90/22k; 15Os95/25x; 14Os58/26z; 12Os64/26t; 11Os112/26v (11Os114/26p); 2026-11-17): »Sind mehrere gleichartige sexuelle Übergriffe nach §§ 201 Abs 1, 202 Abs 1, 205 Abs 1, 206 Abs 1 oder 2 oder 207 Abs 1 oder 2 StGB für eine der Folgen nach §§ 201 Abs 2, 202 Abs 2, 205 Abs 2, 206 Abs 3 oder 207 Abs 3 StGB ursächlich geworden, darf die Erfolgsqualifikation nur bei einer dieser Taten angelastet werden.« Konkurrenz: Die Erfolgsqualifikation darf bei gleichartigen Übergriffen nur einmal angelastet werden. Nicht modelliert (Konkurrenz).
* § 201, OGH **RS0128224** (`ECLI:AT:OGH0002:2012:RS0128224`, 14Os172/11t; 15Os166/12v; 15Os52/13f; 15Os109/13p; 13Os97/13h; 14Os87/16z; 12Os128/16i; 12Os41/17x; 15Os28/21p; 11Os125/21y; 12Os90/22k; 11Os122/22h; 13Os24/26t; 12Os64/26t; 14Os80/26k; 2026-09-22): »Ein- und derselbe Erfolg begründet auch im Verhältnis ungleichartiger Realkonkurrenz erfolgsqualifizierter strafbarer Handlungen (nicht nur im Verhältnis der strafbaren Handlungen des Zehnten Abschnitts des Strafgesetzbuchs, sondern in dessen Anwendungsbereich insgesamt) die darauf bezogene Qualifikation nur bei einer der zusammentreffenden Taten (materielle Subsidiarität); begründet wird diejenige mit dem strengsten Strafsatz.« Ebenso allgemein (materielle Subsidiarität der Erfolgsqualifikation). Nicht modelliert.
* § 206, OGH **RS0115550** (`ECLI:AT:OGH0002:2001:RS0115550`, 13Os36/01; 13Os65/02; 14Os25/06t; 15Os60/06x; 13Os62/06a; 11Os145/09x; 15Os102/11f; 11Os116/14i; 14Os87/16z; 14Os12/19z; 12Os107/19f; 12Os23/25m; 13Os24/26t; 12Os64/26t; 2026-07-01): »Bei Idealkonkurrenz der Grundtatbestände nach §§ 201 Abs 1 und 206 Abs 1 StGB ist ein und dieselbe Tatfolge (schwere Körperverletzung), die jeweils die Qualifikation des Abs 3 erster Fall beider Straftatbestände erfüllen würde, dem Täter nicht doppelt anzulasten.« Ebenso bei Idealkonkurrenz von § 201 Abs 1 und § 206 Abs 1. Nicht modelliert.
* § 202, OGH **RS0095615** (`ECLI:AT:OGH0002:1986:RS0095615`, 10Os153/85; 9Os80/86; 10Os84/86; 13Os122/86; 14Os150/87; 11Os66/88; 12Os139/88; 13Os149/88; 11Os139/93; 15Os112/94; 14Os40/02; 14Os123/03; 15Os133/03; 14Os18/05m; 11Os116/14i; 11Os77/20p; 12Os65/20f; 14Os60/21m; 15Os12/25s; 12Os64/26t; 2026-07-01): »An Unmündigen begangene, in den §§ 201 bis 204 StGB bezeichnete Delikte stehen in Idealkonkurrenz zu jenen der §§ 206, 207 StGB.« Konkurrenz: Idealkonkurrenz der §§ 201 bis 204 mit §§ 206, 207 bei Unmündigen. Nicht modelliert; das Modell prüft jeden Paragraphen für sich.
* § 205, OGH **RS0132891** (`ECLI:AT:OGH0002:2019:RS0132891`, 11Os126/19t; 14Os93/21i; 12Os148/21p; 14Os80/26k; 2026-09-22): »Weil kein Scheinkonkurrenztypus eingreift, ist von echter Konkurrenz zwischen § 205 Abs 1 StGB und § 206 Abs 1 StGB einerseits und § 205 Abs 2 StGB und § 207 Abs 1 StGB andererseits auszugehen.« Konkurrenz: echte Konkurrenz zwischen § 205 Abs 1 und § 206 Abs 1 sowie § 205 Abs 2 und § 207 Abs 1. Nicht modelliert.
* § 205, OGH **RS0117038** (`ECLI:AT:OGH0002:2002:RS0117038`, 12Os96/02; 11Os130/08i; 14Os188/08s; 15Os63/10v; 11Os132/11p; 11Os12/12t; 11Os68/13d; 12Os28/13d; 11Os97/14w; 12Os11/15g; 12Os111/15p; 11Os162/15f; 14Os81/21z; 14Os39/23a; 14Os115/24d; 2024-12-16): »Mehrere geschlechtliche Handlungen, die nicht im Beischlaf bestehen oder diesem gleichzusetzen sind, die aber einem einheitlichen, auf die Erzwingung eines geschlechtlichen Missbrauchs gerichteten Tätervorsatz entspringen und in einem nahen zeitlichen Zusammenhang an dem selben Opfer begangen werden, gehen im Verbrechen der Vergewaltigung nach § 201 Abs 1 oder Abs 2 StGB auf.« Konkurrenz: Andere geschlechtliche Handlungen gehen in der Vergewaltigung auf. Nicht modelliert.
* Gelesen und gestrichen (kein Merkmal des Modells): § 201, RS0091798 (Günstigkeitsvergleich, Übergangsrecht); § 202, RS0095185 (Autoritätsverhältnis, gehört zu § 212), RS0095260 (Gewalt, wie RS0095232), RS0091146 (Spezialität der Blutschande);
  § 206, RS0090958 (Strafzumessung), RS0095110 (Konkurrenz mit § 212), RS0096677 (frühere Fassung des Begriffs), RS0094905 oben behalten; § 207, RS0090958 (Strafzumessung), RS0095186 (frühere Fassung des Begriffs; vgl. RS0102141);
  § 207b, RS0016896 (Zwangslage beim Wucher, § 154), RS0118442 (Übergangsrecht § 209 StGB).

## Spannungen

### § 205: Der Rechtssatz beschränkt die Schändung auf Opfer über vierzehn Jahren
**Art:** Einschränkung

**Wortlaut:** § 205 Abs 1 und 2 StGB nennen als Opfer eine wehrlose oder psychisch beeinträchtigte Person ohne Altersgrenze.

**Rechtsprechung:** OGH RS0114590: »Der Tatbestand der Schändung nach § 205 StGB kommt nur zur Anwendung, wenn das Opfer im Tatzeitpunkt das 14. Lebensjahr überschritten hat, weil § 205 StGB bei Unmündigen vom Verbrechen nach § 207 StGB verdrängt wird.«

**Modell:** Das Modell folgt dem Rechtssatz (Opfer ab 14 Jahren, vollendetes vierzehntes Lebensjahr); bei Unmündigen gilt § 207. Das Modell liest „überschritten“ als „vollendet“.

### § 207b: Der Rechtssatz beschränkt den Tatbestand auf jugendliche Personen ab vierzehn Jahren
**Art:** Einschränkung

**Wortlaut:** § 207b Abs 1 StGB nennt eine Person, die das 16. Lebensjahr noch nicht vollendet hat, ohne untere Altersgrenze; Abs 2 und 3 nennen Personen, die das 18. Lebensjahr noch nicht vollendet haben.

**Rechtsprechung:** OGH RS0118877: »§ 207b StGB kommt nur bei jugendlichen Personen, die also das 14. Lebensjahr bereits vollendet haben, zum Tragen. Wenn aber unmündige Personen von der Tat betroffen sind, ist nur § 207 StGB anzuwenden.«

**Modell:** Das Modell folgt dem Rechtssatz: § 207b gilt ab dem vollendeten 14. Lebensjahr (Grenzfall 167 und 168 Monate in beispiele_207b); bei Unmündigen gilt § 207.

**Wortlautfragen und Hinweise zu Rechtssätzen:**
* § 206 Abs 4 nennt die Schwangerschaft nicht unter den Folgen, die den Strafausschluss hindern (nur qualvoller Zustand, Erniedrigung, schwere Körperverletzung, Tod). Abs 3 nennt sie als Folge.
  Der Wortlaut sagt nicht, ob bei einer Schwangerschaft der Strafausschluss gilt; das Modell lässt das Ergebnis dann offen (ausschluss206) und entscheidet nicht.
* § 207 Abs 4 stellt auf „keine der Folgen des Abs 3“ ab; Abs 3 kennt die Schwangerschaft nicht, daher fehlt sie dort auch im Strafausschluss.
* RS0114590 sagt, § 205 gelte bei Opfern, die das 14. Lebensjahr „überschritten“ haben; das Modell liest das als vollendetes vierzehntes Lebensjahr (Unmündigkeit: unter 14, § 1 JGG, vgl. JGG.Strafmuendigkeit).
  Ein Opfer im vierzehnten Lebensjahr (13 Jahre und mehr) ist nach dieser Lesart noch unmündig und fällt unter § 207; ob „überschritten“ etwas anderes meint, sagt der Rechtssatz nicht.
* RS0120169 beschreibt die Zwangslage bei § 207b Abs 2 für eine ‚unter sechzehn Jahre alte Person‘; der heutige Abs 2 nennt Personen unter achtzehn Jahren. Der Rechtssatz stammt aus der Zeit vor der Änderung der Altersgrenze; das Modell wendet die
  Auslegung der Zwangslage unverändert an, die Altersgrenze folgt dem heutigen Wortlaut.
* § 202 Abs 1 („außer den Fällen des § 201“) und § 205 Abs 2 („außer dem Fall des Abs. 1“) sowie § 207 Abs 1 („außer dem Fall des § 206“) wirken als Vorrang des schwereren Tatbestands. Das Modell behandelt sie als Tatbestandsmerkmal (kein Tatbestand), nicht als Strafausschluss.

## Befunde

* **Stufen der Folgen (`beispiele_201`):** § 201 hat die Rahmen 2 bis 10 Jahre, 5 bis 15 Jahre (Folge) und 10 bis 20 Jahre oder lebenslang (Tod); eine offene Folge ergibt „strafbar, Rahmen offen“ mit der nächstniedrigeren Stufe als Untergrenze der Aussage.
* **Vorrang des § 201 vor § 202 (`vorrang_201_202`):** Wer den Tatbestand des § 201 erfüllt, erfüllt § 202 nicht.
* **Altersdifferenz bei Unmündigen (`ausschluss_206_grenzen`, `ausschluss_207_grenzen`):** Der Strafausschluss gilt bei einer Altersdifferenz von unter drei (§ 206) oder vier Jahren (§ 207) in vollendeten Monaten, bei genau drei beziehungsweise vier Jahren in Monaten bleibt er offen, aber nur, wenn das Opfer
  das 13. (§ 206) beziehungsweise 12. Lebensjahr (§ 207) vollendet hat und keine der genannten Folgen eintrat; die Grenzen sind beidseitig geprüft.
* **Jugendliche (`beispiele_207b`):** § 207b setzt ein vollendetes vierzehntes Lebensjahr voraus (RS0118877); Abs 1 gilt bis 16 Jahre (ein Jahr oder 720 Tagessätze), Abs 2 und 3 bis 18 Jahre (drei Jahre).
* **Subsidiarität des § 205a (`beispiele_205a`):** Bei einer strengeren Strafdrohung nach anderer Bestimmung ist § 205a verdrängt (`verdraengt`), nicht „straflos“.

**Annahmen:**
* Alle unbestimmten Begriffe (Nötigungsmittel, Einverständnis, Vorsatz, wehrlos oder psychisch beeinträchtigt, Ausnützung, Zwangslage, Folgen) sind Wertungen mit der Voreinstellung `offen`.
* Ob eine Handlung dem Beischlaf gleichzusetzen ist, entscheidet der Aufrufer (`Art`); die Handlung selbst (Vornehmen, Verleiten, Duldung) steht in einer Wertung `handlung`.
* Vorsatz: § 7 Abs 1 StGB; bei den Folgen wird kein Vorsatz verlangt (nur ursächliche Folge nach dem Wortlaut „zur Folge hat“; § 7 Abs 2 nicht modelliert).

## Nicht modelliert

* Versuch (§ 15), Beteiligung (§ 12), Konkurrenz und materielle Subsidiarität der Folgen, Strafzumessung, Verjährung (Sonderregeln des § 58 StGB), Tagessatzhöhe (§ 19), Übergangsrecht (§ 61 StGB), Tatortregeln.
* Die Unterschiede innerhalb der Tathandlungen (Vornehmen, Verleiten, Duldung, Selbstvornahme) werden nicht einzeln geführt; sie stehen zusammen in der Wertung `handlung`.
* § 205a Abs 2 (Veranlassen) ist wie Abs 1 mit derselben Strafdrohung bewertet (Wortlaut „Ebenso ist zu bestrafen“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201, 202, 205, 205a, 206, 207, 207b StGB (Vergewaltigung, geschlechtliche Nötigung, Schändung, Missbrauch Unmündiger und Jugendlicher), OGH RS0130997, RS0095071, RS0118696, RS0095232, RS0095776, RS0120379, RS0090720, RS0094905 | `vorrang_201_202`, `ausschluss_206_grenzen`, `ausschluss_207_grenzen`, `beispiele_207b`

namespace AustrianLawLean.StGB.SexuelleIntegritaet

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafdrohung: Freiheitsstrafe von … bis … Monaten (Obergrenze), auch lebenslang möglich, wahlweise Geldstrafe bis zu so vielen Tagessätzen (`none`: keine Geldstrafe). -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der zeitlichen Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Auch lebenslange Freiheitsstrafe ist angedroht. -/
  lebenslang : Bool
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen. -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis einer Prüfung. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt. -/
  | keinTatbestand
  /-- Ein Strafausschluss greift ein: der Täter ist nicht zu bestrafen (gleich, ob der Tatbestand erfüllt wäre). -/
  | nichtZuBestrafen
  /-- Der Paragraph ist verdrängt (nach einer anderen Bestimmung mit strengerer Strafe zu beurteilen). -/
  | verdraengt
  /-- Strafbar mit dem angegebenen Strafrahmen. -/
  | strafbar (r : Rahmen)
  /-- Strafbar; die Folge (Qualifikation) ist offen, mindestens gilt der angegebene Rahmen. -/
  | strafbarRahmenOffen (grund : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Zusammenführung: Tatbestand nein: kein Tatbestand; Strafausschluss ja: nicht zu bestrafen; Tatbestand ja und Ausschluss nein: die Strafe; sonst offen. -/
def entscheide (tatbestand ausschluss : Wertung) (strafe : Ergebnis) : Ergebnis :=
  match tatbestand, ausschluss with
  | nein, _ => .keinTatbestand
  | _, ja => .nichtZuBestrafen
  | ja, nein => strafe
  | _, _ => .offen

/-- Antwort auf „strafbar?“ als Wertung: `ja` bei jeder Strafbarkeit (auch mit offenem Rahmen), `nein` bei keinem Tatbestand, Ausschluss und Verdrängung, sonst `offen`. -/
def strafbarW : Ergebnis → Wertung
  | .strafbar _ => ja
  | .strafbarRahmenOffen _ => ja
  | .offen => offen
  | .keinTatbestand => nein
  | .nichtZuBestrafen => nein
  | .verdraengt => nein

/-- Art der geschlechtlichen Handlung: dem Beischlaf gleichzusetzen (Penetration, RS0094905) oder sonstige geschlechtliche Handlung. -/
inductive Art where
  /-- Beischlaf oder dem Beischlaf gleichzusetzende Handlung. -/
  | beischlafGleich
  /-- Sonstige geschlechtliche Handlung. -/
  | geschlechtlich
  deriving DecidableEq, Repr

/-- Die Folgen der Tat, die die höheren Strafdrohungen auslösen (Wertungen). -/
structure Folgen where
  /-- Schwere Körperverletzung (§ 84 Abs 1) als Folge. -/
  schwereKoerperverletzung : Wertung := .offen
  /-- Schwangerschaft der Person als Folge (nicht bei § 207). -/
  schwangerschaft : Wertung := .offen
  /-- Die Person wird durch die Tat längere Zeit hindurch in einen qualvollen Zustand versetzt. -/
  qualvollerZustand : Wertung := .offen
  /-- Die Person wird in besonderer Weise erniedrigt. -/
  erniedrigung : Wertung := .offen
  /-- Tod der Person als Folge. -/
  tod : Wertung := .offen
  deriving Repr

/-- Keine der Folgen ist eingetreten (Beispiel). -/
def keineFolgen : Folgen := ⟨.nein, .nein, .nein, .nein, .nein⟩

/-- Ist eine der Folgen der mittleren Stufe eingetreten (ohne Tod)? Bei § 207 ohne Schwangerschaft (`mitSchwangerschaft = false`). -/
def mittlereFolge (mitSchwangerschaft : Bool) (f : Folgen) : Wertung :=
  oder (oder f.schwereKoerperverletzung (if mitSchwangerschaft then f.schwangerschaft else nein)) (oder f.qualvollerZustand f.erniedrigung)

/-- Strafrahmen nach den Folgen: Tod: 10 bis 20 Jahre oder lebenslang; eine der mittleren Folgen: 5 bis 15 Jahre; sonst der Grundrahmen. Offene Folgen ergeben „strafbar, Rahmen offen“ mit der nächstniedrigeren Stufe. -/
def folgenErgebnis (grund : Rahmen) (mitSchwangerschaft : Bool) (f : Folgen) : Ergebnis :=
  match f.tod, mittlereFolge mitSchwangerschaft f with
  | ja, _ => .strafbar ⟨120, 240, true, none⟩
  | nein, ja => .strafbar ⟨60, 180, false, none⟩
  | nein, nein => .strafbar grund
  | offen, ja => .strafbarRahmenOffen ⟨60, 180, false, none⟩
  | _, _ => .strafbarRahmenOffen grund

/-- Aus Jahren Monate. -/
def jahre (n : Nat) : Nat := 12 * n

/-! ## § 201 und § 202: Vergewaltigung und geschlechtliche Nötigung -/

/-- Sachverhalt zu §§ 201 und 202. -/
structure Noetigung where
  /-- Art der Handlung, zu der genötigt wird. -/
  art : Art
  /-- Gewalt (Wertung). -/
  gewalt : Wertung := .offen
  /-- Entziehung der persönlichen Freiheit (§ 201 Abs 1; Wertung). -/
  freiheitsentziehung : Wertung := .offen
  /-- Drohung mit gegenwärtiger Gefahr für Leib oder Leben (§ 89; § 201 Abs 1; Wertung). -/
  drohungLeibLeben : Wertung := .offen
  /-- Gefährliche Drohung (§ 202 Abs 1; Wertung). -/
  gefaehrlicheDrohung : Wertung := .offen
  /-- Die Person war mit der Handlung einverstanden (Wertung; der Tatbestand verlangt `nein`). -/
  einverstaendnis : Wertung := .offen
  /-- Vorsatz, auch hinsichtlich des fehlenden Einverständnisses (§ 7 Abs 1 StGB, RS0130997; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Folgen der Tat (Abs 2). -/
  folgen : Folgen := {}
  deriving Repr

/-- Die Merkmale des § 201 Abs 1 ohne Vorsatz und Einverständnis: Beischlaf oder Gleichgesetztes durch Gewalt, Freiheitsentziehung oder Drohung mit gegenwärtiger Gefahr für Leib oder Leben. -/
def faelle201 (s : Noetigung) : Wertung :=
  und (ofBool (s.art == .beischlafGleich)) (oder (oder s.gewalt s.freiheitsentziehung) s.drohungLeibLeben)

/-- Tatbestand des § 201 Abs 1.
    @key p201/abs1 -/
def tatbestand201 (s : Noetigung) : Wertung :=
  und (faelle201 s) (und (nicht s.einverstaendnis) s.vorsatz)

/-- Prüfung von § 201: Grundrahmen zwei bis zehn Jahre; Folgen nach Abs 2.
    @key p201/abs1
    @key p201/abs2 -/
def beurteile201 (s : Noetigung) : Ergebnis :=
  entscheide (tatbestand201 s) nein (folgenErgebnis ⟨jahre 2, jahre 10, false, none⟩ true s.folgen)

/-- Tatbestand des § 202 Abs 1: Gewalt oder gefährliche Drohung zur geschlechtlichen Handlung, „außer den Fällen des § 201“.
    @key p202/abs1 -/
def tatbestand202 (s : Noetigung) : Wertung :=
  und (und (oder s.gewalt s.gefaehrlicheDrohung) (und (nicht s.einverstaendnis) s.vorsatz)) (nicht (faelle201 s))

/-- Prüfung von § 202: Grundrahmen sechs Monate bis fünf Jahre; Folgen nach Abs 2.
    @key p202/abs1
    @key p202/abs2 -/
def beurteile202 (s : Noetigung) : Ergebnis :=
  entscheide (tatbestand202 s) nein (folgenErgebnis ⟨6, jahre 5, false, none⟩ true s.folgen)

/-- Ein Sachverhalt, in dem § 201 voll erfüllt ist (Beispiel). -/
def voll201 : Noetigung :=
  { art := .beischlafGleich, gewalt := .ja, freiheitsentziehung := .nein, drohungLeibLeben := .nein, gefaehrlicheDrohung := .nein,
    einverstaendnis := .nein, vorsatz := .ja, folgen := keineFolgen }

/-- Befund (§ 201): Rahmen 2 bis 10 Jahre, Folge 5 bis 15 Jahre, Tod 10 bis 20 Jahre oder lebenslang; offene Folge: Rahmen offen; jedes Mittel genügt; ohne Beischlaf, mit Einverständnis oder ohne Vorsatz kein Tatbestand. -/
theorem beispiele_201 :
    beurteile201 voll201 = .strafbar ⟨24, 120, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with schwereKoerperverletzung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with schwangerschaft := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with qualvollerZustand := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with erniedrigung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with tod := .ja, schwereKoerperverletzung := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with tod := .offen } } = .strafbarRahmenOffen ⟨24, 120, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with tod := .offen, schwangerschaft := .ja } } = .strafbarRahmenOffen ⟨60, 180, false, none⟩ ∧
    beurteile201 { voll201 with folgen := { keineFolgen with erniedrigung := .offen } } = .strafbarRahmenOffen ⟨24, 120, false, none⟩ ∧
    beurteile201 { voll201 with gewalt := .nein, freiheitsentziehung := .ja } = .strafbar ⟨24, 120, false, none⟩ ∧
    beurteile201 { voll201 with gewalt := .nein, drohungLeibLeben := .ja } = .strafbar ⟨24, 120, false, none⟩ ∧
    beurteile201 { voll201 with gewalt := .nein } = .keinTatbestand ∧
    beurteile201 { voll201 with art := .geschlechtlich } = .keinTatbestand ∧
    beurteile201 { voll201 with einverstaendnis := .ja } = .keinTatbestand ∧
    beurteile201 { voll201 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile201 { voll201 with einverstaendnis := .offen } = .offen ∧
    beurteile201 { voll201 with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 202): Rahmen 6 Monate bis 5 Jahre; Folge 5 bis 15 Jahre; gefährliche Drohung genügt (nicht aber bei einem Fall des § 201). -/
theorem beispiele_202 :
    beurteile202 { voll201 with art := .geschlechtlich } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile202 { voll201 with art := .geschlechtlich, folgen := { keineFolgen with erniedrigung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile202 { voll201 with art := .geschlechtlich, folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile202 { voll201 with art := .geschlechtlich, gewalt := .nein, gefaehrlicheDrohung := .ja } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile202 { voll201 with art := .beischlafGleich, gewalt := .nein, gefaehrlicheDrohung := .ja } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile202 { voll201 with art := .geschlechtlich, gewalt := .nein } = .keinTatbestand ∧
    beurteile202 { voll201 with art := .geschlechtlich, einverstaendnis := .ja } = .keinTatbestand ∧
    beurteile202 { voll201 with art := .geschlechtlich, vorsatz := .nein } = .keinTatbestand ∧
    beurteile202 { voll201 with art := .geschlechtlich, folgen := { keineFolgen with schwangerschaft := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile202 { voll201 with art := .geschlechtlich, vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Vorrang des § 201):** Ist der Tatbestand des § 201 erfüllt, ist § 202 nicht erfüllt („außer den Fällen des § 201“). -/
theorem vorrang_201_202 (s : Noetigung) (h : tatbestand201 s = ja) : tatbestand202 s = nein := by
  unfold tatbestand201 at h
  unfold tatbestand202
  have hf : faelle201 s = ja := by
    cases hf : faelle201 s <;> cases he : s.einverstaendnis <;> cases hv : s.vorsatz <;> simp_all [und, nicht]
  rw [hf]
  generalize und (oder s.gewalt s.gefaehrlicheDrohung) (und (nicht s.einverstaendnis) s.vorsatz) = x
  cases x <;> rfl

/-- Nicht-Leerheit von `vorrang_201_202`: Der volle Sachverhalt erfüllt § 201 und nicht § 202. -/
example : tatbestand201 voll201 = ja ∧ tatbestand202 voll201 = nein := by decide

/-! ## § 205: Sexueller Missbrauch einer wehrlosen oder psychisch beeinträchtigten Person -/

/-- Sachverhalt zu § 205. -/
structure Schaendung where
  /-- Alter der Person in vollendeten Lebensmonaten. -/
  opferAlterMonate : Nat
  /-- Art der Handlung (Abs 1: dem Beischlaf gleichzusetzen, Abs 2: sonstige geschlechtliche Handlung). -/
  art : Art
  /-- Die Person ist wehrlos oder wegen einer Geisteskrankheit, geistigen Behinderung, tiefgreifenden Bewusstseinsstörung oder gleichwertigen seelischen Störung psychisch beeinträchtigt (Wertung). -/
  zustand : Wertung := .offen
  /-- Der Täter nützt diesen Zustand aus und missbraucht die Person dadurch (Wertung). -/
  ausnuetzung : Wertung := .offen
  /-- Die Tathandlung ist verwirklicht (Vornehmen, Vornehmenlassen, Verleiten; Wertung). -/
  handlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Folgen der Tat (Abs 3). -/
  folgen : Folgen := {}
  deriving Repr

/-- Tatbestand des § 205 Abs 1 und 2 (Opfer ab vollendetem 14. Lebensjahr nach RS0114590).
    @key p205/abs1
    @key p205/abs2 -/
def tatbestand205 (s : Schaendung) : Wertung :=
  und (ofBool (decide (jahre 14 ≤ s.opferAlterMonate))) (und (und s.zustand s.ausnuetzung) (und s.handlung s.vorsatz))

/-- Grundrahmen: Abs 1 (Beischlaf oder Gleichgesetztes) ein bis zehn Jahre, Abs 2 (sonstige geschlechtliche Handlung) sechs Monate bis fünf Jahre. -/
def grundrahmen205 (a : Art) : Rahmen :=
  match a with
  | .beischlafGleich => ⟨jahre 1, jahre 10, false, none⟩
  | .geschlechtlich => ⟨6, jahre 5, false, none⟩

/-- Prüfung von § 205 mit den Folgen nach Abs 3.
    @key p205/abs3 -/
def beurteile205 (s : Schaendung) : Ergebnis :=
  entscheide (tatbestand205 s) nein (folgenErgebnis (grundrahmen205 s.art) true s.folgen)

/-- Ein Sachverhalt, in dem § 205 Abs 1 voll erfüllt ist (Beispiel). -/
def voll205 : Schaendung :=
  { opferAlterMonate := jahre 20, art := .beischlafGleich, zustand := .ja, ausnuetzung := .ja, handlung := .ja, vorsatz := .ja, folgen := keineFolgen }

/-- Befund (§ 205): Abs 1: 1 bis 10 Jahre, Abs 2: 6 Monate bis 5 Jahre, Abs 3: 5 bis 15 Jahre beziehungsweise bei Tod 10 bis 20 Jahre oder lebenslang; unter 14 Jahren (168 Monate) nicht § 205 (Grenzfall 167/168). -/
theorem beispiele_205 :
    beurteile205 voll205 = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile205 { voll205 with art := .geschlechtlich } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile205 { voll205 with folgen := { keineFolgen with schwangerschaft := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile205 { voll205 with art := .geschlechtlich, folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile205 { voll205 with art := .geschlechtlich, folgen := { keineFolgen with tod := .offen } } = .strafbarRahmenOffen ⟨6, 60, false, none⟩ ∧
    beurteile205 { voll205 with opferAlterMonate := 168 } = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile205 { voll205 with opferAlterMonate := 167 } = .keinTatbestand ∧
    beurteile205 { voll205 with zustand := .nein } = .keinTatbestand ∧
    beurteile205 { voll205 with ausnuetzung := .nein } = .keinTatbestand ∧
    beurteile205 { voll205 with handlung := .nein } = .keinTatbestand ∧
    beurteile205 { voll205 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile205 { voll205 with zustand := .offen } = .offen := by
  decide

/-! ## § 205a: Verletzung der sexuellen Selbstbestimmung -/

/-- Sachverhalt zu § 205a. -/
structure Selbstbestimmung where
  /-- Abs 1: Beischlaf oder Gleichgesetztes mit einer Person wird vorgenommen (Wertung). -/
  abs1Handlung : Wertung := .offen
  /-- Abs 2: Eine Person wird zu Beischlaf oder Gleichgesetztem mit einer anderen Person veranlasst oder zu einer Handlung an sich selbst (Wertung). -/
  abs2Handlung : Wertung := .offen
  /-- Gegen den Willen, unter Ausnützung einer Zwangslage oder nach vorangegangener Einschüchterung (Wertung). -/
  weise : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Wertung). -/
  strengerBedroht : Wertung := .offen
  deriving Repr

/-- Tatbestand des § 205a Abs 1 oder 2.
    @key p205a/abs1
    @key p205a/abs2 -/
def tatbestand205a (s : Selbstbestimmung) : Wertung :=
  und (oder s.abs1Handlung s.abs2Handlung) (und s.weise s.vorsatz)

/-- Prüfung von § 205a: Freiheitsstrafe bis zu zwei Jahren, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist (sonst verdrängt).
    @key p205a/abs1
    @key p205a/abs2 -/
def beurteile205a (s : Selbstbestimmung) : Ergebnis :=
  match tatbestand205a s, s.strengerBedroht with
  | nein, _ => .keinTatbestand
  | _, ja => .verdraengt
  | ja, nein => .strafbar ⟨0, 24, false, none⟩
  | _, _ => .offen

/-- Ein Sachverhalt, in dem § 205a Abs 1 voll erfüllt ist (Beispiel). -/
def voll205a : Selbstbestimmung :=
  { abs1Handlung := .ja, abs2Handlung := .nein, weise := .ja, vorsatz := .ja, strengerBedroht := .nein }

/-- Befund (§ 205a): bis 24 Monate; Abs 2 genügt statt Abs 1; bei strengerer Strafdrohung nach anderer Bestimmung verdrängt (auch bei offenem Vorsatz), sonst kein Tatbestand ohne Handlung, Weise oder Vorsatz; offen bei offener Verdrängung. -/
theorem beispiele_205a :
    beurteile205a voll205a = .strafbar ⟨0, 24, false, none⟩ ∧
    beurteile205a { voll205a with abs1Handlung := .nein, abs2Handlung := .ja } = .strafbar ⟨0, 24, false, none⟩ ∧
    beurteile205a { voll205a with strengerBedroht := .ja } = .verdraengt ∧
    beurteile205a { voll205a with strengerBedroht := .ja, vorsatz := .offen } = .verdraengt ∧
    beurteile205a { voll205a with strengerBedroht := .offen } = .offen ∧
    beurteile205a { voll205a with abs1Handlung := .nein } = .keinTatbestand ∧
    beurteile205a { voll205a with weise := .nein } = .keinTatbestand ∧
    beurteile205a { voll205a with vorsatz := .nein, strengerBedroht := .ja } = .keinTatbestand ∧
    beurteile205a { voll205a with vorsatz := .offen } = .offen := by
  decide

/-! ## § 206 und § 207: Sexueller Missbrauch von Unmündigen -/

/-- Sachverhalt zu §§ 206 und 207. -/
structure Unmuendige where
  /-- Alter der unmündigen Person in vollendeten Lebensmonaten. -/
  opferAlterMonate : Nat
  /-- Alter des Täters in vollendeten Lebensmonaten. -/
  taeterAlterMonate : Nat
  /-- Art der Handlung (§ 206: dem Beischlaf gleichzusetzen; § 207: sonstige geschlechtliche Handlung). -/
  art : Art
  /-- Die Tathandlung ist verwirklicht (Unternehmen, Vornehmen, Vornehmenlassen, Verleiten; Wertung). -/
  handlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Folgen der Tat (Abs 3). -/
  folgen : Folgen := {}
  deriving Repr

/-- Tatbestand des § 206 Abs 1 und 2: unmündige Person (unter 14), Beischlaf oder Gleichgesetztes.
    @key p206/abs1
    @key p206/abs2 -/
def tatbestand206 (s : Unmuendige) : Wertung :=
  und (ofBool (decide (s.opferAlterMonate < jahre 14))) (und (ofBool (s.art == .beischlafGleich)) (und s.handlung s.vorsatz))

/-- Tatbestand des § 207 Abs 1 und 2: unmündige Person, sonstige geschlechtliche Handlung („außer dem Fall des § 206“).
    @key p207/abs1
    @key p207/abs2 -/
def tatbestand207 (s : Unmuendige) : Wertung :=
  und (ofBool (decide (s.opferAlterMonate < jahre 14))) (und (ofBool (s.art == .geschlechtlich)) (und s.handlung s.vorsatz))

/-- Altersabstand „nicht um mehr als n Jahre“ bei Alter in vollendeten Monaten: Ein Unterschied von weniger als n Jahren in Monaten ist sicher erfüllt, über n Jahre sicher nicht;
    bei genau n Jahren in vollendeten Monaten hängt es von den Tagen ab, das Ergebnis bleibt `offen`. -/
def abstandHoechstens (taeterMonate opferMonate n : Nat) : Wertung :=
  if taeterMonate + 1 ≤ opferMonate + jahre n then ja
  else if taeterMonate = opferMonate + jahre n then offen else nein

/-- Hilfsfunktion der Schwangerschaft bei § 206 Abs 4: Der Wortlaut nennt die Schwangerschaft dort nicht; liegt sie vor oder ist sie offen, bleibt der Strafausschluss offen. -/
def schwangerschaftUnklar (w : Wertung) : Wertung :=
  match w with
  | nein => ja
  | _ => offen

/-- Strafausschluss des § 206 Abs 4: Das Alter des Täters übersteigt das der unmündigen Person nicht um mehr als drei Jahre, kein qualvoller Zustand, keine besondere Erniedrigung, keine schwere Körperverletzung, kein Tod,
    und die Person hat das 13. Lebensjahr vollendet; die Schwangerschaft nennt der Wortlaut nicht (Spannungen).
    @key p206/abs4 -/
def ausschluss206 (s : Unmuendige) : Wertung :=
  und (und (abstandHoechstens s.taeterAlterMonate s.opferAlterMonate 3) (ofBool (decide (jahre 13 ≤ s.opferAlterMonate))))
    (und (und (nicht s.folgen.qualvollerZustand) (nicht s.folgen.erniedrigung))
      (und (und (nicht s.folgen.schwereKoerperverletzung) (nicht s.folgen.tod)) (schwangerschaftUnklar s.folgen.schwangerschaft)))

/-- Prüfung von § 206: Grundrahmen ein bis zehn Jahre; Folgen nach Abs 3; Strafausschluss nach Abs 4.
    @key p206/abs3 -/
def beurteile206 (s : Unmuendige) : Ergebnis :=
  entscheide (tatbestand206 s) (ausschluss206 s) (folgenErgebnis ⟨jahre 1, jahre 10, false, none⟩ true s.folgen)

/-- Strafausschluss des § 207 Abs 4: Altersdifferenz bis vier Jahre, keine der Folgen des Abs 3, die Person hat das 12. Lebensjahr vollendet.
    @key p207/abs4 -/
def ausschluss207 (s : Unmuendige) : Wertung :=
  und (und (abstandHoechstens s.taeterAlterMonate s.opferAlterMonate 4) (ofBool (decide (jahre 12 ≤ s.opferAlterMonate))))
    (und (und (nicht s.folgen.qualvollerZustand) (nicht s.folgen.erniedrigung)) (und (nicht s.folgen.schwereKoerperverletzung) (nicht s.folgen.tod)))

/-- Prüfung von § 207: Grundrahmen sechs Monate bis fünf Jahre; Folgen nach Abs 3 (ohne Schwangerschaft); Strafausschluss nach Abs 4.
    @key p207/abs3 -/
def beurteile207 (s : Unmuendige) : Ergebnis :=
  entscheide (tatbestand207 s) (ausschluss207 s) (folgenErgebnis ⟨6, jahre 5, false, none⟩ false s.folgen)

/-- Ein Sachverhalt, in dem § 206 voll erfüllt ist: Opfer elf Jahre, Täter zwanzig Jahre (Beispiel). -/
def voll206 : Unmuendige :=
  { opferAlterMonate := jahre 11, taeterAlterMonate := jahre 20, art := .beischlafGleich, handlung := .ja, vorsatz := .ja, folgen := keineFolgen }

/-- Befund (§ 206): Rahmen 1 bis 10 Jahre; mit 14 Jahren (168 Monate) ist die Person nicht mehr unmündig (Grenzfall 167/168); Folgen 5 bis 15 Jahre, Tod 10 bis 20 Jahre oder lebenslang. -/
theorem beispiele_206 :
    beurteile206 voll206 = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 167, taeterAlterMonate := jahre 30 } = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 168, taeterAlterMonate := jahre 30 } = .keinTatbestand ∧
    beurteile206 { voll206 with art := .geschlechtlich } = .keinTatbestand ∧
    beurteile206 { voll206 with folgen := { keineFolgen with schwangerschaft := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile206 { voll206 with folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile206 { voll206 with folgen := { keineFolgen with tod := .offen } } = .strafbarRahmenOffen ⟨12, 120, false, none⟩ ∧
    beurteile206 { voll206 with handlung := .nein } = .keinTatbestand ∧
    beurteile206 { voll206 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile206 { voll206 with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 206 Abs 4): Der Strafausschluss gilt bei einer Altersdifferenz bis 35 vollendete Monate Unterschied, bei genau 36 Monaten bleibt er offen (Tage unbekannt), ab 37 gilt er nicht; nicht, wenn das Opfer das 13. Lebensjahr nicht vollendet hat
    (155/156 Monate); nicht bei den Folgen; bei einer Schwangerschaft bleibt er offen (Wortlautfrage). -/
theorem ausschluss_206_grenzen :
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191 } = .nichtZuBestrafen ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 192 } = .offen ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 193 } = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 155, taeterAlterMonate := 156 } = .strafbar ⟨12, 120, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 156 } = .nichtZuBestrafen ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with qualvollerZustand := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with erniedrigung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with schwereKoerperverletzung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with schwangerschaft := .ja } } = .offen ∧
    beurteile206 { voll206 with opferAlterMonate := 156, taeterAlterMonate := 191, folgen := { keineFolgen with tod := .offen } } = .offen := by
  decide

/-- Ein Sachverhalt, in dem § 207 voll erfüllt ist: Opfer elf Jahre, Täter zwanzig Jahre (Beispiel). -/
def voll207 : Unmuendige :=
  { opferAlterMonate := jahre 11, taeterAlterMonate := jahre 20, art := .geschlechtlich, handlung := .ja, vorsatz := .ja, folgen := keineFolgen }

/-- Befund (§ 207): Rahmen 6 Monate bis 5 Jahre; Folgen 5 bis 15 Jahre (die Schwangerschaft gehört nicht dazu), Tod 10 bis 20 Jahre oder lebenslang; Beischlaf fällt unter § 206, nicht § 207. -/
theorem beispiele_207 :
    beurteile207 voll207 = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile207 { voll207 with art := .beischlafGleich } = .keinTatbestand ∧
    beurteile207 { voll207 with opferAlterMonate := 168, taeterAlterMonate := jahre 30 } = .keinTatbestand ∧
    beurteile207 { voll207 with opferAlterMonate := 167, taeterAlterMonate := jahre 30 } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile207 { voll207 with folgen := { keineFolgen with schwangerschaft := .ja } } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile207 { voll207 with folgen := { keineFolgen with erniedrigung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile207 { voll207 with folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile207 { voll207 with handlung := .nein } = .keinTatbestand ∧
    beurteile207 { voll207 with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 207 Abs 4): Der Strafausschluss gilt bei einem Unterschied bis 47 vollendete Monate, bei genau 48 Monaten bleibt er offen, darüber gilt er nicht; ab zwölf vollendeten Jahren (143/144 Monate) und ohne die Folgen des Abs 3. -/
theorem ausschluss_207_grenzen :
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191 } = .nichtZuBestrafen ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 192 } = .offen ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 193 } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 143, taeterAlterMonate := 144 } = .strafbar ⟨6, 60, false, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191, folgen := { keineFolgen with qualvollerZustand := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191, folgen := { keineFolgen with erniedrigung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191, folgen := { keineFolgen with schwereKoerperverletzung := .ja } } = .strafbar ⟨60, 180, false, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191, folgen := { keineFolgen with tod := .ja } } = .strafbar ⟨120, 240, true, none⟩ ∧
    beurteile207 { voll207 with opferAlterMonate := 144, taeterAlterMonate := 191, folgen := { keineFolgen with schwangerschaft := .ja } } = .nichtZuBestrafen := by
  decide

/-! ## § 207b: Sexueller Missbrauch von Jugendlichen -/

/-- Sachverhalt zu § 207b. -/
structure Jugendliche where
  /-- Alter der Person in vollendeten Lebensmonaten. -/
  opferAlterMonate : Nat
  /-- Abs 1: Die Person ist aus bestimmten Gründen noch nicht reif genug, die Bedeutung des Vorgangs einzusehen oder danach zu handeln (Wertung). -/
  mangelndeReife : Wertung := .offen
  /-- Abs 1: Der Täter nützt diese mangelnde Reife und seine altersbedingte Überlegenheit aus (Wertung). -/
  ausnuetzungReife : Wertung := .offen
  /-- Abs 2: Zwangslage der Person (Wertung; RS0120169). -/
  zwangslage : Wertung := .offen
  /-- Abs 2: Der Täter nützt die Zwangslage aus (Wertung). -/
  ausnuetzungZwangslage : Wertung := .offen
  /-- Abs 3: Die Person wird unmittelbar durch ein Entgelt verleitet (Wertung; RS0122318). -/
  entgeltVerleitet : Wertung := .offen
  /-- Die geschlechtliche Handlung (Vornehmen, Vornehmenlassen, Verleiten zu einer Handlung an oder mit einem Dritten) ist verwirklicht (Wertung). -/
  handlung : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1 StGB; Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Ist die Person jugendlich im Sinn von RS0118877 (14 Jahre vollendet) und unter einer Altersgrenze? -/
def jugendlichUnter (grenzeJahre : Nat) (s : Jugendliche) : Wertung :=
  ofBool (decide (jahre 14 ≤ s.opferAlterMonate && s.opferAlterMonate < jahre grenzeJahre))

/-- Tatbestand des Abs 1: unter 16 Jahren, mangelnde Reife, Ausnützung, Handlung, Vorsatz.
    @key p207b/abs1 -/
def tatbestand207b1 (s : Jugendliche) : Wertung :=
  und (jugendlichUnter 16 s) (und (und s.mangelndeReife s.ausnuetzungReife) (und s.handlung s.vorsatz))

/-- Tatbestand des Abs 2 und 3: unter 18 Jahren, Zwangslage und Ausnützung (Abs 2) oder Verleiten durch Entgelt (Abs 3), Handlung, Vorsatz.
    @key p207b/abs2
    @key p207b/abs3 -/
def tatbestand207b23 (s : Jugendliche) : Wertung :=
  und (jugendlichUnter 18 s) (und (oder (und s.zwangslage s.ausnuetzungZwangslage) s.entgeltVerleitet) (und s.handlung s.vorsatz))

/-- Prüfung von § 207b: Abs 2 und 3 bis zu drei Jahre; Abs 1 bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen; ist offen, ob Abs 2 oder 3 erfüllt ist, bleibt der Rahmen offen.
    @key p207b/abs1
    @key p207b/abs2
    @key p207b/abs3 -/
def beurteile207b (s : Jugendliche) : Ergebnis :=
  match tatbestand207b23 s, tatbestand207b1 s with
  | ja, _ => .strafbar ⟨0, 36, false, none⟩
  | nein, ja => .strafbar ⟨0, 12, false, some 720⟩
  | offen, ja => .strafbarRahmenOffen ⟨0, 12, false, some 720⟩
  | nein, nein => .keinTatbestand
  | _, _ => .offen

/-- Ein Sachverhalt, in dem Abs 1 voll erfüllt ist: fünfzehn Jahre (Beispiel). -/
def voll207b : Jugendliche :=
  { opferAlterMonate := jahre 15, mangelndeReife := .ja, ausnuetzungReife := .ja, zwangslage := .nein, ausnuetzungZwangslage := .nein,
    entgeltVerleitet := .nein, handlung := .ja, vorsatz := .ja }

/-- Befund (§ 207b): Abs 1 bis 12 Monate oder 720 Tagessätze unter 16 Jahren (Grenzfall 191/192), Abs 2 und 3 bis 36 Monate unter 18 Jahren (Grenzfall 215/216); unter 14 Jahren nicht § 207b (Grenzfall 167/168). -/
theorem beispiele_207b :
    beurteile207b voll207b = .strafbar ⟨0, 12, false, some 720⟩ ∧
    beurteile207b { voll207b with opferAlterMonate := 191 } = .strafbar ⟨0, 12, false, some 720⟩ ∧
    beurteile207b { voll207b with opferAlterMonate := 192 } = .keinTatbestand ∧
    beurteile207b { voll207b with opferAlterMonate := 168 } = .strafbar ⟨0, 12, false, some 720⟩ ∧
    beurteile207b { voll207b with opferAlterMonate := 167 } = .keinTatbestand ∧
    beurteile207b { voll207b with mangelndeReife := .nein, zwangslage := .ja, ausnuetzungZwangslage := .ja } = .strafbar ⟨0, 36, false, none⟩ ∧
    beurteile207b { voll207b with mangelndeReife := .nein, entgeltVerleitet := .ja } = .strafbar ⟨0, 36, false, none⟩ ∧
    beurteile207b { voll207b with opferAlterMonate := 215, mangelndeReife := .nein, entgeltVerleitet := .ja } = .strafbar ⟨0, 36, false, none⟩ ∧
    beurteile207b { voll207b with opferAlterMonate := 216, mangelndeReife := .nein, entgeltVerleitet := .ja } = .keinTatbestand ∧
    beurteile207b { voll207b with zwangslage := .ja, ausnuetzungZwangslage := .nein } = .strafbar ⟨0, 12, false, some 720⟩ ∧
    beurteile207b { voll207b with entgeltVerleitet := .offen } = .strafbarRahmenOffen ⟨0, 12, false, some 720⟩ ∧
    beurteile207b { voll207b with mangelndeReife := .offen, entgeltVerleitet := .nein } = .offen ∧
    beurteile207b { voll207b with mangelndeReife := .nein, entgeltVerleitet := .ja, handlung := .nein } = .keinTatbestand ∧
    beurteile207b { voll207b with mangelndeReife := .nein, entgeltVerleitet := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile207b { voll207b with handlung := .nein } = .keinTatbestand ∧
    beurteile207b { voll207b with vorsatz := .nein } = .keinTatbestand ∧
    beurteile207b { voll207b with vorsatz := .offen } = .offen := by
  decide

/-- Befund: Die Ausgänge als Wertung (`strafbarW`): jede Form der Strafbarkeit ist `ja`, fehlender Tatbestand und Strafausschluss sind `nein`, offen bleibt offen. -/
theorem strafbarW_ausgaenge :
    strafbarW (.keinTatbestand) = nein ∧
    strafbarW (.nichtZuBestrafen) = nein ∧
    strafbarW (.verdraengt) = nein ∧
    strafbarW (.strafbar ⟨0, 12, false, none⟩) = ja ∧
    strafbarW (.strafbarRahmenOffen ⟨0, 12, false, none⟩) = ja ∧
    strafbarW .offen = offen := by
  decide

end AustrianLawLean.StGB.SexuelleIntegritaet
