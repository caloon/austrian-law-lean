import AustrianLawLean.ZPO.Revisionserhebung505
import AustrianLawLean.ZPO.Strafen220

/-!
# Revisionsverfahren: Antrag nach § 508, Prüfung durch das Revisionsgericht, Entscheidung, Bindung und Mutwillensstrafe (§§ 508 bis 513 ZPO)

Das Modul erfasst den Antrag auf Abänderung des Zulässigkeitsausspruchs verbunden mit der ordentlichen Revision samt Frist, Entscheidung des Berufungsgerichts und Mitteilungen (§ 508), das Verfahren vor dem Revisionsgericht (§ 508a), die Entscheidung in nicht öffentlicher Sitzung mit Verhandlung und Erhebungen (§ 509), die Entscheidung in der Sache, die Zurückverweisung und den Umfang der Begründung (§ 510), die Bindung an die Rechtsansicht des aufhebenden Beschlusses (§ 511), die Mutwillensstrafe (§ 512) und die Verweisung auf die Berufungsvorschriften (§ 513). Die Fristrechnung folgt `Revisionserhebung505` (vier Wochen = 28 Tage, `Bevollmaechtigte34.tagesfristEnde`); die Zulässigkeit der Revision steht in `Revisionszulaessigkeit502`, die Höchstbeträge der Strafe in `Strafen220`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 508 (`NOR40106073`), § 508a (`NOR12039827`), § 509 (`NOR12020653`), § 510 (`NOR12039828`), § 511 (`NOR12020655`), § 512 (`NOR12020656`), § 513 (`NOR12020657`).

Zitate:
* **§ 508 ZPO:**
  * § 508 Abs 1 Satz 1: „Wird in Streitigkeiten, in denen der Entscheidungsgegenstand zwar 5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt (§ 502 Abs. 3), oder in familienrechtlichen Streitigkeiten nach § 49 Abs. 2 Z 1 und 2 JN, in denen der Entscheidungsgegenstand insgesamt 30 000 Euro nicht übersteigt (§ 502 Abs. 4), im Berufungsurteil nach § 500 Abs. 2 Z 3 ausgesprochen, daß die ordentliche Revision nach § 502 Abs. 1 nicht zulässig ist, so kann eine Partei einen Antrag an das Berufungsgericht stellen, seinen Ausspruch dahingehend abzuändern, daß die ordentliche Revision doch für zulässig erklärt werde; in diesem Antrag sind die Gründe dafür anzuführen, warum - entgegen dem Ausspruch des Berufungsgerichts - nach § 502 Abs. 1 die ordentliche Revision für zulässig erachtet wird.“
  * § 508 Abs 1 Satz 2: „Mit demselben Schriftsatz ist die ordentliche Revision auszuführen.“
  * § 508 Abs 2 Satz 1: „Der Antrag nach Abs. 1 verbunden mit der ordentlichen Revision ist beim Prozeßgericht erster Instanz binnen vier Wochen einzubringen; die Frist beginnt mit der Zustellung des Berufungserkenntnisses zu laufen; sie kann nicht verlängert werden.“
  * § 508 Abs 2 Satz 2: „Die §§ 464 Abs. 3 und 507 Abs. 6 sind sinngemäß anzuwenden.“
  * § 508 Abs 3: „Erachtet das Berufungsgericht den Antrag nach Abs. 1 für stichhältig, so hat es seinen Ausspruch mit Beschluß abzuändern und auszusprechen, daß die ordentliche Revision doch nach § 502 Abs. 1 zulässig ist; dieser Beschluß ist kurz zu begründen (§ 500 Abs. 3 letzter Satz).“
  * § 508 Abs 4 Satz 1: „Erachtet das Berufungsgericht den Antrag nach Abs. 1 für nicht stichhältig, so hat es diesen samt der ordentlichen Revision mit Beschluß zurückzuweisen; diese Entscheidung bedarf keiner Begründung.“
  * § 508 Abs 4 Satz 2: „Gegen diesen Beschluß ist ein Rechtsmittel nicht zulässig.“
  * § 508 Abs 5 Satz 1: „Erklärt das Berufungsgericht die ordentliche Revision doch für zulässig (Abs. 3), so hat es diesen Beschluß den Parteien zuzustellen und dem Revisionsgegner außerdem mitzuteilen, daß ihm die Beantwortung der Revision freistehe.“
  * § 508 Abs 5 Satz 2: „Eine vor Zustellung dieser Mitteilung erstattete Revisionsbeantwortung gilt im Fall der Zurückweisung des Antrags samt der ordentlichen Revision (Abs. 4) nicht als zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig.“
  * § 508 Abs 6: „Von einer Mitteilung nach Abs. 5 ist auch das Prozeßgericht erster Instanz zu verständigen.“
* **§ 508a ZPO:**
  * § 508a Abs 1: „Bei der Prüfung der Zulässigkeit der Revision ist das Revisionsgericht an einen Ausspruch des Berufungsgerichts nach § 500 Abs. 2 Z 3 nicht gebunden.“
  * § 508a Abs 2 Satz 1: „Findet das Revisionsgericht nicht schon bei der ersten Prüfung, daß eine außerordentliche Revision (§ 505 Abs. 4) mangels der Voraussetzungen nach § 502 Abs. 1 zurückzuweisen ist, so hat es dem Revisionsgegner mitzuteilen, daß ihm die Beantwortung der Revision (§§ 507, 507a) freistehe.“
  * § 508a Abs 2 Satz 2: „Eine vor der Zustellung dieser Mitteilung erstattete Revisionsbeantwortung gilt im Fall der Verwerfung der Revision nicht als zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig.“
  * § 508a Abs 3 Satz 1: „Von einer Mitteilung nach Abs. 2 sind auch das Prozeßgericht erster Instanz, das Berufungsgericht und der Revisionswerber zu verständigen.“
  * § 508a Abs 3 Satz 2: „Das Berufungsgericht hat nach dem Einlangen dieser Verständigung dem Revisionsgericht die diesen Rechtsstreit betreffenden berufungsgerichtlichen Akten vorzulegen.“
* **§ 509 ZPO:**
  * § 509 Abs 1: „Das Revisionsgericht entscheidet über die Revision in nicht öffentlicher Sitzung ohne vorhergehende mündliche Verhandlung.“
  * § 509 Abs 2 Satz 1: „Es kann jedoch, wenn dies im einzelnen Falle dem Revisionsgerichte behufs Entscheidung über die eingelegte Revision erforderlich erscheint, auch eine mündliche Verhandlung vor dem Revisionsgerichte auf Antrag oder von amtswegen angeordnet werden.“
  * § 509 Abs 2 Satz 2: „In Bezug auf diese Verhandlung haben die für die mündliche Verhandlung vor dem Berufungsgerichte erlassenen Vorschriften zu gelten.“
  * § 509 Abs 3 Satz 1: „Erhebungen oder Beweisaufnahmen, welche zur Feststellung der im §.“
  * § 509 Abs 3 Satz 2: „503, Z 1 und 2, angeführten Revisionsgründe nothwendig sind, haben durch einen ersuchten Richter zu erfolgen, welcher die Acten über die stattgefundenen Erhebungen oder Beweisaufnahmen unmittelbar dem Revisionsgerichte vorzulegen hat.“
  * § 509 Abs 3 Satz 3: „Diesen Erhebungen und Beweisaufnahmen sind stets die Parteien zuzuziehen.“
* **§ 510 ZPO:**
  * § 510 Abs 1 Satz 1: „Das Revisionsgericht hat in der Regel in der Sache selbst zu entscheiden.“
  * § 510 Abs 1 Satz 2: „Wenn es jedoch das Urtheil des Berufungsgerichtes nach §.“
  * § 510 Abs 1 Satz 3: „477, Z 4 und 5, als nichtig zu erklären oder aus dem im §.“
  * § 510 Abs 1 Satz 4: „503 Z 2 bezeichneten Grunde aufzuheben findet und infolge dessen eine neue Verhandlung zur Erledigung der Sache nothwendig erachtet, hat es die Streitsache zu diesem Zwecke an das Berufungsgericht zurückzuverweisen.“
  * § 510 Abs 1 Satz 5: „Wenn das Urteil des Berufungsgerichtes aus dem im § 503 Z 2, bezeichneten Grunde aufzuheben ist und es offenbar einer Verhandlung in erster Instanz bedarf, um die Sache spruchreif zu machen, ist auch das Urteil der ersten Instanz innerhalb der Grenzen der Revisionsanträge aufzuheben und die Streitsache an die erste Instanz zurückzuverweisen.“
  * § 510 Abs 1 Satz 6: „Das Revisionsgericht kann das Urteil des Berufungsgerichts überdies dann aufheben und die Sache zur neuerlichen Entscheidung an dieses zurückverweisen, wenn sich bei einer Revision aus der Lösung einer erheblichen Rechtsfrage (§ 502 Abs. 1) zur abschließenden Entscheidung über den strittigen Anspruch die Notwendigkeit einer näheren Prüfung einzelner Anspruchsgrundlagen oder eingehender Berechnungen ergibt.“
  * § 510 Abs 2 Satz 1: „Findet das Revisionsgericht das Urtheil oder Verfahren wegen einer schon in erster Instanz unterlaufenen, von amtswegen wahrzunehmenden Nichtigkeit aufzuheben, so hat die Zurückweisung der Sache an die erste Instanz zu erfolgen (§.“
  * § 510 Abs 2 Satz 2: „478, Absatz 2 und 3).“
  * § 510 Abs 3 Satz 1: „In der Ausfertigung seiner Entscheidung kann das Revisionsgericht die Wiedergabe des Parteivorbringens und der tatsächlichen Entscheidungsgrundlagen auf das beschränken, was zum Verständnis seiner Rechtsausführungen erforderlich ist.“
  * § 510 Abs 3 Satz 2: „Bestätigt der Oberste Gerichtshof das Urteil des Berufungsgerichts und erachtet er dessen Begründung für zutreffend, so reicht es aus, wenn er auf deren Richtigkeit hinweist.“
  * § 510 Abs 3 Satz 3: „Die Beurteilung, daß eine geltend gemachte Mangelhaftigkeit oder Aktenwidrigkeit (§ 503 Z 2 und 3) nicht vorliegen, sowie die Zurückweisung einer außerordentlichen Revision (§ 505 Abs. 4) bedürfen keiner Begründung.“
  * § 510 Abs 3 Satz 4: „Die Zurückweisung einer ordentlichen Revision wegen Fehlens einer erheblichen Rechtsfrage (§ 502 Abs. 1) kann sich auf die Ausführung der Zurückweisungsgründe beschränken.“
* **§ 511 ZPO:**
  * § 511 Abs 1: „Das Gericht, an welches die Sache zurückverwiesen wurde, ist bei der weiteren Verhandlung und Entscheidung an die rechtliche Beurtheilung gebunden, welche das Revisionsgericht seinem aufhebenden Beschlusse zugrunde gelegt hat.“
  * § 511 Abs 2: „Zum Zwecke der Aufnahme des Verfahrens beim Berufungsgerichte oder beim Gerichte erster Instanz haben diese die Tagsatzung zur mündlichen Verhandlung von amtswegen anzuberaumen.“
* **§ 512 ZPO:**
  * § 512: „Findet das Revisionsgericht, dass die Revision muthwillig oder nur zur Verzögerung der Sache angebracht wurde, so ist gegen den Revisionswerber auf eine Muthwillensstrafe zu erkennen.“
* **§ 513 ZPO:**
  * § 513: „Soweit sich nicht aus den Bestimmungen dieses Abschnittes Abweichungen ergeben, sind die Vorschriften über die Berufung auch auf die Revision anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 508 (42 Treffer), § 508a (147 Treffer), § 509 (6 Treffer), § 510 (28 Treffer), § 511 (28 Treffer), § 512 (8 Treffer), § 513 (40 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 508, 508a, 510, 511 und 513 sind die zehn gelesenen nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RES0000063 (zu § 65 Abs 2 EO, aus der Abfrage zu § 512) und RS0111745 (Antragsrücknahme im Firmenbuchverfahren, aus der Abfrage zu § 513). Mehrere Rechtssätze nennen die frühere Zählung („§ 502 Abs 4 Z 1“ für die heutige erhebliche Rechtsfrage des Abs 1) oder die Fassung der WGN 1997; sie gelten hier nur als Auslegungsbehelf für die heutige Fassung. Rechtssätze im Wortlaut:
* § 508, OGH **RS0123405** (`ECLI:AT:OGH0002:2008:RS0123405`, 2Ob30/08p; 1Ob157/08g; 9Ob19/09y; 2026-09-17): »Ein fälschlicherweise gestellter Antrag einer Partei auf Abänderung des Ausspruchs über die Unzulässigkeit der Revision, verbunden mit der ordentlichen Revision, ist in eine außerordentliche Revision nach § 505 Abs 4 ZPO umzudeuten (so schon 2 Ob 194/01w; 2 Ob 38/02f).« Einordnung: Ein fälschlich gestellter Antrag nach § 508 Abs 1 ist in eine außerordentliche Revision umzudeuten; die Umdeutung ist nicht modelliert (Eingabe ist die Art der Revision, siehe `Revisionserhebung505`).
* § 508, OGH **RS0109620** (`ECLI:AT:OGH0002:1998:RS0109620`, 2Ob80/98y; 2Ob100/98i; 2Ob113/98a; 2026-08-18): »Erhebt in den im § 528 Abs 2 Z 1a und Abs 2a ZPO idF WGN 1997 angeführten Fällen eine Partei ein Rechtsmittel, so ist dieses gemäß § 507b Abs 2 ZPO dem Gericht zweiter Instanz vorzulegen. Dies gilt auch, wenn das Rechtsmittel als "außerordentliches" Rechtsmittel bezeichnet wird (vergleiche § 84 Abs 2 letzter Satz ZPO) und wenn es an den Obersten Gerichtshof gerichtet ist; auch dieser darf hierüber nur und erst entscheiden, wenn das Gericht zweiter Instanz gemäß § 508 Abs 3 ZPO ausgesprochen hat, dass ein ordentliches Rechtsmittel doch zulässig sei. Dies gilt ferner auch dann, wenn der Rechtsmittelwerber in dem Schriftsatz nicht im Sinn des § 508 Abs 1 ZPO den Antrag auf Änderung des Ausspruchs des Gerichtes zweiter Instanz gestellt hat, weil dieser Mangel gemäß § 84 Abs 3 ZPO verbesserungsfähig ist.« Einordnung: Rechtsmittel in den Fällen des § 528 Abs 2 Z 1a und Abs 2a sind dem Gericht zweiter Instanz vorzulegen, auch wenn sie ‚außerordentlich‘ heißen; modelliert in `Revisionserhebung505.vorlageNachRechtsprechung507b`.
* § 508, OGH **RS0044057** (`ECLI:AT:OGH0002:1970:RS0044057`, 7Ob12/70; 1Ob170/74; 8Ob103/77 (8Ob104/77); 2026-06-24): »Weder Art 92 Abs 1 B-VG noch Art 6 MRK sind geeignet, Bedenken an der Verfassungsmäßigkeit der Rechtsmittelbeschränkung des § 528 Abs 1 erster Fall ZPO hervorzurufen. Der OGH sieht sich daher nicht veranlasst, die Aufhebung dieser Gesetzesbestimmung gemäß § 140 Abs 1 B-VG beim VfGH zu beantragen.« Einordnung: Zur Verfassungsmäßigkeit der Rechtsmittelbeschränkung des § 528 Abs 1 erster Fall; betrifft § 528, nicht modelliert.
* § 508, OGH **RS0112034** (`ECLI:AT:OGH0002:1999:RS0112034`, 6Ob118/99t; 8Ob233/02a; 8Ob14/03x; 2026-06-23): »Die Zurückweisung eines Antrages auf Änderung des Ausspruches über die Zulässigkeit der ordentlichen Revision durch das Berufungsgericht, weil es auf Grund des unter 52.000 Schilling liegenden Wertes des Entscheidungsgegenstandes an den gesetzlichen Voraussetzungen für eine Änderung des Ausspruchs fehle, ist anfechtbar und vom Rechtsmittelausschluss des § 508 Abs 4 ZPO nicht umfasst.« Einordnung: Die Zurückweisung des Antrags, weil der Wert des Entscheidungsgegenstands unter der Grenze liegt, ist anfechtbar und vom Rechtsmittelausschluss des Abs 4 nicht umfasst; modelliert in `rechtsmittelGegenBeschluss508` (Lesart Rechtsprechung, Spannung „Einschränkung“).
* § 508, OGH **RS0115271** (`ECLI:AT:OGH0002:2001:RS0115271`, 7Ob140/01s (7Ob141/01p); 10ObS297/01a; 5Ob285/02a (5Ob286/02y); 2026-06-23): »Der im § 508 Abs 4 ZPO (idF der WGN 1997 BGBl I 1997/140) normierte Rechtsmittelausschluss betrifft nur Entscheidungen des Gerichtes zweiter Instanz, mit denen das Berufungsgericht die Argumente des Antragstellers, es lägen doch erhebliche Rechtsfragen im Sinne des § 502 Abs 1 ZPO vor, prüft, sie aber nicht für stichhältig hält und deshalb den Antrag nach § 508 Abs 1 ZPO und die damit verbundene Revision zurückweist (6 Ob 93/99s).« Einordnung: Der Rechtsmittelausschluss des Abs 4 betrifft nur Entscheidungen, mit denen das Berufungsgericht die Argumente zur erheblichen Rechtsfrage prüft und nicht für stichhältig hält; modelliert in `rechtsmittelGegenBeschluss508`.
* § 508, OGH **RS0109623** (`ECLI:AT:OGH0002:1998:RS0109623`, 2Ob100/98i; 6Ob79/98f; 6Ob150/98x; 2026-06-16): »Erhebt in den im § 508 Abs 1 ZPO idF WGN 1997 angeführten Fällen eine Partei ein Rechtsmittel, so ist dieses gemäß § 507b Abs 2 ZPO dem Gericht zweiter Instanz vorzulegen. Dies gilt auch, wenn das Rechtsmittel als "außerordentliches" Rechtsmittel bezeichnet wird (vgl § 84 Abs 2 letzter Satz ZPO) und wenn es an den Obersten Gerichtshof gerichtet ist; auch dieser darf hierüber nur und erst entscheiden, wenn das Gericht zweiter Instanz gemäß § 508 Abs 3 ZPO ausgesprochen hat, dass ein ordentliches Rechtsmittel doch zulässig sei. Dies gilt ferner auch dann, wenn der Rechtsmittelwerber in dem Schriftsatz nicht im Sinn des § 508 Abs 1 ZPO den Antrag auf Änderung des Ausspruchs des Gerichtes zweiter Instanz gestellt hat, weil dieser Mangel gemäß § 84 Abs 3 ZPO verbesserungsfähig ist.« Einordnung: Ebenso in den Fällen des § 508 Abs 1: Vorlage an das Gericht zweiter Instanz; modelliert in `Revisionserhebung505.vorlageNachRechtsprechung507b`.
* § 508, OGH **RS0110049** (`ECLI:AT:OGH0002:1998:RS0110049`, 9Ob107/98w; 6Ob264/98m; 9Ob361/98y; 2026-05-19): »Der an das Berufungsgericht gerichtete Antrag, die Revision "nach § 502 ZPO idF Art VII Z 36 WGN 1997" zuzulassen, ist verfehlt, weil in Streitigkeiten über die Scheidung (§ 49 Abs 2 Z 2b JN, § 502 Abs 5 Z 1 ZPO), wenn das Berufungsgericht ausgesprochen hat, dass die ordentliche Revision nicht nach § 502 Abs 1 ZPO zulässig ist, eine außerordentliche Revision erhoben werden kann (§ 505 Abs 4 ZPO), ohne dass es einer Abänderung des Ausspruches über die Zulässigkeit der Revision durch das Berufungsgericht bedarf. Insoweit trat keine Änderung durch die WGN 1997 ein. Die Begründung des Antrages auf nachträgliche Zulassung der ordentlichen Revision gemäß § 508 Abs 1 ZPO hat sich inhaltlich mit der Zulassungsbeschwerde gemäß § 506 Abs 1 Z 5 ZPO zu decken; die ordentliche Revision gemäß § 508 Abs 2 ZPO wird daher in eine außerordentliche Revision gemäß § 505 Abs 4 ZPO umgedeutet.« Einordnung: In Scheidungsstreitigkeiten (§ 502 Abs 5 Z 1) kann die außerordentliche Revision ohne Abänderungsantrag erhoben werden; durch die Ausnahme in `antragNach508Moeglich` (Abs-5-Streitigkeiten) und in `Revisionserhebung505.ausserordentlicheRevisionErhebbar` abgedeckt.
* § 508, OGH **RS0109501** (`ECLI:AT:OGH0002:1998:RS0109501`, 1Ob78/98x; 8Ob89/98s; 7Ob131/98k; 2026-04-29): »Hat der Rechtsmittelwerber das Rechtsmittel gegen das vom Berufungsgericht nach dem 31. Dezember 1997 gefasste Urteil rechtzeitig beim Erstgericht eingebracht und darin auch ausgeführt, warum er entgegen dem Ausspruch des Berufungsgerichts die Revision für zulässig erachte, fehlt der Revision jedoch die ausdrückliche Erklärung, dass der Antrag auf Abänderung des Zulässigkeitsausspruchs durch das Berufungsgericht gestellt werde, ist der Rechtsmittelschriftsatz jedenfalls nicht dem Obersten Gerichtshof vorzulegen; denn im Streitwertbereich des § 502 Abs 3 ZPO sind Rechtsmittel gegen Entscheidungen, gegen die nach dem Ausspruch der zweiten Instanz die ordentliche Revision nicht zulässig ist, nur dem Gericht zweiter Instanz (sofort), nicht aber dem Obersten Gerichtshof vorzulegen. Ist das Erstgericht der Meinung, einer solchen Vorgangsweise stehe das Fehlen des ausdrücklichen Antrags entgegen, das Berufungsgericht möge seinen Zulässigkeitsausspruch abändern, und es genüge die im Rechtsmittel ohnehin enthaltene Zulassungsbeschwerde deshalb nicht, weil diese erkennbar (gleich den Revisionsausführungen zur Sache) an den Obersten Gerichtshof gerichtet seien, dann hat es einen, mit Fristsetzung verbundenen Verbesserungsauftrag zu erteilen. Fehlt nämlich einem fristgebundenen Schriftsatz ein Inhaltserfordernis im Sinne des § 84 Abs 3 ZPO, dann ist ein Verbesserungsverfahren einzuleiten. Das gilt nach § 474 Abs 2 zweiter Satz ZPO auch für das Fehlen des Rechtsmittelantrags.« Einordnung: Fehlt der Revision die ausdrückliche Erklärung, dass der Abänderungsantrag gestellt werde, ist der Schriftsatz nicht dem Obersten Gerichtshof vorzulegen; Auslegung des Schriftsatzes im Einzelfall, nicht modelliert (Eingabe `gruendeAngefuehrt`).
* § 508, OGH **RS0121195** (`ECLI:AT:OGH0002:2006:RS0121195`, 6Ob206/06x; 3Ob206/19v (3Ob209/19k); 4Ob15/26y; 2026-02-20): »Dem Rechtsmittelausschluss gemäß § 508 Abs 4 ZPO gilt nicht, wenn das Gericht zweiter Instanz den Antrag auf nachträgliche Zulassung des ordentlichen Revisionsrekurses mit der Begründung zurückgewiesen hat, dass § 508 Abs 4 letzter Satz ZPO (iVm § 528 Abs 2a ZPO) nicht anwendbar ist.« Einordnung: Der Rechtsmittelausschluss gilt nicht, wenn das Gericht zweiter Instanz den Antrag auf nachträgliche Zulassung des ordentlichen Revisionsrekurses zurückgewiesen hat, weil § 508 Abs 4 letzter Satz iVm § 528 Abs 2a nicht anwendbar sei; betrifft den Revisionsrekurs, hier nur sinngemäß übertragen (Analogie), modelliert in `rechtsmittelGegenBeschluss508`.
* § 508, OGH **RS0131273** (`ECLI:AT:OGH0002:2017:RS0131273`, 8Ob3/17z; 5Ob250/18b; 3Ob141/19k; 2026-02-20): »Die Befugnis zur Zurückweisung eines unzulässigen Rechtsmittels kann devolvierend auch vom Rechtsmittelgericht wahrgenommen werden. Dementsprechend ist das Berufungsgericht, dem der Antrag nach § 508 ZPO samt Revision vorgelegt wurde, ebenfalls zur Zurückweisung eines (von vornherein) unzulässigen Antrags nach § 508 ZPO befugt.« Einordnung: Das Berufungsgericht ist als Rechtsmittelgericht auch zur Zurückweisung eines von vornherein unzulässigen Antrags nach § 508 befugt; modelliert in `zurueckweisungUnzulaessigenAntrags508`.
* § 508a, OGH **RS0111271** (`ECLI:AT:OGH0002:1998:RS0111271`, 1Ob334/98v; 7Ob74/99d; 2Ob265/99f; 2026-11-17): »Eine erhebliche Rechtsfrage liegt nicht vor, wenn Fragen bloß rein theoretischer Natur gelöst werden sollen.« Einordnung: Fragen rein theoretischer Natur sind keine erhebliche Rechtsfrage; modelliert in `Revisionszulaessigkeit502.theoretischeFrageKeineErheblicheRechtsfrage`.
* § 508a, OGH **RS0044358** (`ECLI:AT:OGH0002:1984:RS0044358`, 7Ob1503/84; 7Ob1502/84; 8Ob527/84; 2026-10-23): »Vertragsauslegung; außerordentliche Revision nicht angenommen: Vom Wortlaut ausgehend, Erforschung der Parteienabsicht unter Berücksichtigung der redlichen Verkehrsübung unter Heranziehung des Parteienverhaltens und ihrer Erklärungen, gemessen am Empfängerhorizont (§ 914 ABGB).« Einordnung: Auslegung eines Vertrags im Einzelfall (außerordentliche Revision nicht angenommen); Einzelfallkasuistik zur erheblichen Rechtsfrage, nicht modelliert (Wertung der Eingabe `zurueckzuweisenBeiErsterPruefung`).
* § 508a, OGH **RS0110900** (`ECLI:AT:OGH0002:1998:RS0110900`, 3Ob68/98s; 9Ob274/01m; 9Ob32/02z; 2026-10-22): »Ob Rechtsmissbrauch vorliegt, ist eine nach den Umständen des Einzelfalles zu klärende Rechtsfrage (so schon 10 ObS 152/91).« Einordnung: Ob Rechtsmissbrauch vorliegt, ist eine nach den Umständen des Einzelfalls zu klärende Rechtsfrage; Einzelfallkasuistik, nicht modelliert.
* § 508a, OGH **RS0044088** (`ECLI:AT:OGH0002:1991:RS0044088`, 5Ob81/91; 8Ob1567/92; 8Ob1643/92 (8Ob1644/92); 2026-10-22): »Eine Einzelfallentscheidung ist für den OGH nur dann überprüfbar, wenn im Interesse der Rechtssicherheit ein grober Fehler bei der Auslegung der anzuwendenden Rechtsnorm, konkret bei der Auslegung des unbestimmten Gesetzesbegriffs der Unzumutbarkeit korrigiert werden müsste. Gebietet das Gesetz die Entscheidung nach billigem Ermessen, könnte letztlich nur eine eklatante Überschreitung dieses Ermessens aufgegriffen werden.« Einordnung: Eine Einzelfallentscheidung ist nur bei grobem Auslegungsfehler überprüfbar; Einzelfallkasuistik, nicht modelliert.
* § 508a, OGH **RS0043690** (`ECLI:AT:OGH0002:1984:RS0043690`, 1Ob1509/84; 3Ob1517/84; 7Ob1515/86; 2026-10-07): »Eine vor Zustellung der Mitteilung nach § 508a Abs 2 Satz 1 ZPO erstattete Beantwortung ist auch dann nicht zu honorieren, wenn die außerordentliche Revision aus einem anderen Grund als dem Mangel der Voraussetzungen des § 502 Abs 4 Z 1 ZPO zurückgewiesen wird.« Einordnung: Eine vor der Mitteilung nach § 508a Abs 2 erstattete Beantwortung ist auch bei Zurückweisung aus anderem Grund nicht zu honorieren; modelliert in `beantwortungVorMitteilungNotwendig508a` (Lesart Rechtsprechung, Spannung „Ergänzung“); die Kostenfolge selbst ist nicht modelliert.
* § 508a, OGH **RS0042773** (`ECLI:AT:OGH0002:1993:RS0042773`, 5Ob528/93 (5Ob529/93); 7Ob1526/94 (7Ob1527/94); 9Ob2278/96g; 2026-10-01): »Dem Rechtsanwender ist bei Beurteilung eines bestimmten Verhaltens als grobes Verschulden an der nicht rechtzeitigen Zahlung des Mietzinses ein gewisser Beurteilungsspielraum eingeräumt.« Einordnung: Beurteilungsspielraum beim groben Verschulden an der nicht rechtzeitigen Mietzinszahlung; Einzelfallkasuistik, nicht modelliert.
* § 508a, OGH **RS0042515** (`ECLI:AT:OGH0002:1984:RS0042515`, 7Ob655/84 (7Ob661/84; 7Ob662/84); 8Ob591/84; 2026-10-01): »An die Bewertung des Streitgegenstandes durch das Berufungsgericht ist auch der OGH gebunden.« Einordnung: An die Bewertung des Streitgegenstands durch das Berufungsgericht ist auch der Oberste Gerichtshof gebunden; modelliert in `bindungAnBewertung508a`.
* § 508a, OGH **RS0042742** (`ECLI:AT:OGH0002:1986:RS0042742`, 7Ob701/86; 7Ob1524/87; 7Ob30/87; 2026-10-01): »Die Anwendung der vom Berufungsgericht richtig dargestellten Rechtsgrundsätze auf einen konkreten Einzelfall, bezüglich dessen kaum anzunehmen ist, dass er in dieser Form auch weiteren Rechtsstreitigkeiten zugrundeliegen wird, ist nicht revisibel.« Einordnung: Die Anwendung richtig dargestellter Rechtsgrundsätze auf einen nicht wiederkehrenden Einzelfall ist nicht revisibel; Einzelfallkasuistik, nicht modelliert.
* § 508a, OGH **RS0021095** (`ECLI:AT:OGH0002:1991:RS0021095`, 5Ob1552/91; 8Ob607/93; 8Ob1642/93; 2026-09-30): »Hängt die Entscheidung von den konkreten Umständen des Einzelfalles ab, ist deren rechtliche Würdigung vom Obersten Gerichtshof nicht zu überprüfen. Nur bei einer auffallenden Fehlbeurteilung der Unzumutbarkeit einer Fortsetzung des Bestandverhältnisses hätte er einzugreifen.« Einordnung: Von den Umständen des Einzelfalls abhängige Würdigung ist nicht zu überprüfen; Einzelfallkasuistik, nicht modelliert.
* § 508a, OGH **RS0044298** (`ECLI:AT:OGH0002:1983:RS0044298`, 8Ob1501/83; 4Ob1505/83; 3Ob1508/83; 2026-09-30): »§ 914 ABGB; außerordentliche Revision nicht angenommen: Auslegungsfragen über Erklärungsabsicht im Einzelfall.« Einordnung: Auslegungsfragen über die Erklärungsabsicht im Einzelfall (außerordentliche Revision nicht angenommen); Einzelfallkasuistik, nicht modelliert.
* § 509, OGH **RS0043679** (`ECLI:AT:OGH0002:1968:RS0043679`, 2Ob404/67; 5Ob233/69 (5Ob234/69); 5Ob139/70; 2026-10-22): »Abweisung eines Antrags auf Durchführung einer Revisionsverhandlung.« Einordnung: Abweisung eines Antrags auf Durchführung einer Revisionsverhandlung; Entscheidungsnotiz ohne eigenen Inhalt, nicht modelliert.
* § 509, OGH **RS0043689** (`ECLI:AT:OGH0002:1993:RS0043689`, 1Ob10/93; 6Ob126/00y; 5Ob214/04p; 2026-10-20): »Das Unterbleiben einer mündlichen Verhandlung im Revisionsverfahren ist im Hinblick auf dessen Struktur, insbesondere mit Rücksicht auf die letztlich auf Rechtsfragen beschränkte Prüfungskompetenz des OGH, auch im Lichte der Judikatur des EGMR zu Art 6 MRK gerechtfertigt. Auch der öffentlichen Verkündigung des Revisionsurteils bedarf es nicht, wenn die letztinstanzliche Entscheidung zwar nur den Beteiligten zugestellt wird, zumal die letztinstanzliche Entscheidung der Öffentlichkeit durch Einräumung der Möglichkeit zur Einsichtnahme in der Gerichtskanzlei beziehungsweise zur Anforderung von Ausfertigungen zugänglich gemacht wird.« Einordnung: Das Unterbleiben einer mündlichen Verhandlung im Revisionsverfahren ist auch im Lichte des Art 6 MRK gerechtfertigt; stützt die Regel des Abs 1, modelliert in `entscheidungOhneVerhandlung509`.
* § 509, OGH **RS0036430** (`ECLI:AT:OGH0002:1978:RS0036430`, 4Ob14/78; 6Ob711/78; 6Ob286/06m; 2026-07-30): »Zur Prüfung der Rechtzeitigkeit eines Rechtsmittels kann der OGH selbst Erhebungen durchführen.« Einordnung: Zur Prüfung der Rechtzeitigkeit kann der Oberste Gerichtshof selbst Erhebungen durchführen; Verfahrensbefugnis, nicht modelliert (siehe `Revisionserhebung505`).
* § 509, OGH **RS0122288** (`ECLI:AT:OGH0002:2007:RS0122288`, 2Ob258/05p; 2Ob77/07y; 3Ob45/11f; 2022-06-30): »§ 526 Abs 1 ZPO steht der Anberaumung (auch) einer Rekursverhandlung anders als nach der Rechtslage vor der ZVN 1983 nicht entgegen. Bedarf es einer Erörterung bestimmter Grundlagen für die Beurteilung einer durch den Eintritt einer gerichtsbekannten Tatsache erst nach Einbringung der Rekurse aufgeworfenen Frage nach dem Vorliegen eines Prozesshindernisses, auf das noch in dritter Instanz von Amts wegen Bedacht zu nehmen wäre, so kann es dem Obersten Gerichtshof nicht verwehrt sein, analog § 509 Abs 2 ZPO und in insofern teleologischer Reduktion des § 526 Abs 1 ZPO eine mündliche Rekursverhandlung durchzuführen, um den Parteien vollständiges rechtliches Gehör zu gewähren und ferner zu klären, ob eine Sacherledigung der erhobenen Rekurse - allenfalls auch durch Erlassung eines Urteils in der Sache selbst wie sonst im Revisionsverfahren - überhaupt in Betracht kommt.« Einordnung: Im Rekursverfahren steht § 526 Abs 1 einer Rekursverhandlung analog § 509 Abs 2 nicht entgegen; betrifft den Revisionsrekurs, im Modul `Revisionsrekurs526` behandelt.
* § 509, OGH **RS0041857** (`ECLI:AT:OGH0002:1992:RS0041857`, 7Ob519/92; 7Ob597/92; 10ObS165/95; 2020-11-25): »In aus verfassungsrechtlichen Erwägungen gebotener Anwendung des § 509 Abs 3 ZPO auch auf das Rechtsmittelverfahren vor den Rekursgerichten muss den Parteien zur Wahrung des rechtlichen Gehörs Gelegenheit gegeben werden, zu den Ergebnissen der Erhebungen oder Beweisaufnahmen Stellung zu nehmen. Falls sie nicht zur einer Vernehmung geladen werden, sind ihnen die Ergebnisse der Erhebungen zur Kenntnis zu bringen und ihnen eine Frist zur Stellungnahme zu setzen (SSV - NF 4/151; SSV - NF 3/77 = JBl 1990, 335).« Einordnung: § 509 Abs 3 gilt auch im Rekursverfahren, den Parteien ist Gelegenheit zur Stellungnahme zu geben; betrifft den Revisionsrekurs, im Modul `Revisionsrekurs526` behandelt.
* § 509, OGH **RS0037167** (`ECLI:AT:OGH0002:1979:RS0037167`, 5Ob717/78; 5Ob666/78; 1Ob518/84; 1998-08-24): »Die Anwendung der Ausnahmebestimmung des § 163 Abs 3 ZPO hat zur Voraussetzung, daß eine mündliche Verhandlung bereits vor dem Eintritt der Unterbrechung geschlossen worden ist. Mangels Vorliegens der im § 163 Abs 3 ZPO, geregelten Ausnahme bewirkt die Unterbrechung die Unzulässigkeit einer bloß einleitenden, auf die Sachentscheidung gerichteten Gerichtstätigkeit, wie die Abstandnahme von der Anordnung einer Verhandlung vor dem Rechtsmittelgericht.« Einordnung: Eine Unterbrechung des Verfahrens macht die Anordnung einer Verhandlung vor dem Rechtsmittelgericht unzulässig; Folge der Unterbrechung, nicht modelliert.
* § 510, OGH **RS0035572** (`ECLI:AT:OGH0002:1955:RS0035572`, Prä290/55; 1Ob156/56; 3Ob443/56 (3Ob444/56); 2026-06-16): »Prozesshindernisse können in höherer Instanz auch von Amts wegen nicht mehr wahrgenommen werden, wenn eine noch bindende Entscheidung über das Prozesshindernis entgegensteht.« Einordnung: Prozesshindernisse können in höherer Instanz auch von Amts wegen nicht mehr wahrgenommen werden, wenn eine noch bindende Entscheidung entgegensteht; modelliert als Einschränkung des Abs 2 in `zurueckverweisungBeiNichtigkeit510`. Alter: nur Entscheidungen von 1955 und 1956; Geltung heute nicht geprüft (Eingabe `rechtssatzGiltHeute`).
* § 510, OGH **RS0124588** (`ECLI:AT:OGH0002:2009:RS0124588`, 1Ob1/09t; 9Ob48/09p; 1Ob8/10y; 2026-04-23): »Müsste der Oberste Gerichtshof infolge Abänderung der Entscheidung in der Hauptsache gemäß § 50 Abs 1 Satz 1 ZPO auch über die Verfahrenskosten erster und zweiter Instanz entscheiden, kann er in sinngemäßer Anwendung des § 510 Abs 1 letzter Satz ZPO die Kostenentscheidung des Berufungsgerichts aufheben und diesem eine neuerliche Kostenentscheidung auftragen, wenn dafür eingehende Berechnungen notwendig sind (hier: langes Verfahren, sieben Prozessbeteiligte, wiederholte Klageeinschränkungen, Teilabweisung).« Einordnung: Die Kostenentscheidung kann in sinngemäßer Anwendung des Abs 1 letzter Satz aufgehoben werden, wenn eingehende Berechnungen notwendig sind; modelliert in `aufhebungWegenBerechnungen510` (Analogie).
* § 510, OGH **RS0043691** (`ECLI:AT:OGH0002:1991:RS0043691`, 1Ob637/90; 8Ob585/92; 1Ob519/94; 2025-10-23): »Die Regelung des letzten Satzes des § 510 Abs 3 ZPO gilt kraft Größenschlusses auch für die Zurückweisung eines von der zweiten Instanz wegen einer - in Wahrheit nicht vorliegenden - erheblichen Rechtsfrage zugelassenen Rekurses gegen einen Aufhebungsbeschluss im Berufungsverfahren nach § 519 Abs 2 ZPO.« Einordnung: Abs 3 letzter Satz gilt kraft Größenschlusses auch für die Zurückweisung eines Rekurses gegen einen Aufhebungsbeschluss nach § 519 Abs 2; modelliert in `begruendung510` (Analogie).
* § 510, OGH **RS0130825** (`ECLI:AT:OGH0002:2016:RS0130825`, 4Ob116/16m; 4Ob9/19f; 5Ob78/22i; 2022-12-21): »In der begründungslosen Zurückweisung eines Rechtsmittels mangels erheblicher Rechtsfrage liegt nicht unter allen Umständen eine (inhaltliche) "Billigung" der angefochtenen Entscheidung. Eine solche - wie auch jede begründete - Zurückweisung bringt vielmehr lediglich zum Ausdruck, dass der zweiten Instanz keine aufgrund eines außerordentlichen Rechtsmittels aufzugreifende Fehlbeurteilung unterlief bzw eine solche im Rechtsmittel nicht aufgezeigt wurde.« Einordnung: Eine begründungslose Zurückweisung mangels erheblicher Rechtsfrage ist nicht unter allen Umständen eine inhaltliche Billigung; Bedeutung der Zurückweisung, nicht modelliert.
* § 510, OGH **RS0042128** (`ECLI:AT:OGH0002:1964:RS0042128`, 1Ob35/64; 6Ob64/66; 3Ob22/72; 2018-11-06): »Die Nichterledigung eines Klageteilbegehrens durch das Berufungsgericht, das in Abänderung des abweislichen Urteils der ersten Instanz, dem Klagebegehren an und für sich stattgeben will, begründet nicht Nichtigkeit, sondern eine Mangelhaftigkeit des Berufungsverfahens. Der OGH kann in einem solchen Fall gemäß §§ 510 und 513 in Verbindung mit § 496 Abs 3 ZPO selbst auf Ergänzung des Urteils erkennen.« Einordnung: Die Nichterledigung eines Klageteilbegehrens ist Mangelhaftigkeit, nicht Nichtigkeit; der Oberste Gerichtshof kann nach §§ 510 und 513 mit § 496 Abs 3 selbst das Urteil ergänzen; Urteilsergänzung, nicht modelliert.
* § 510, OGH **RS0114942** (`ECLI:AT:OGH0002:2001:RS0114942`, 7Ob241/00t; 1Ob182/02z; 1Ob65/03w; 2016-11-23): »Zur Vornahme eingehender Berechnungen im Unterhaltsverfahren kann der OGH das Verfahren gemäß § 16 Abs 4 AußStrG in Verbindung mit § 510 Abs 1 letzten Satz ZPO an das Rekursgericht zurückverweisen.« Einordnung: Zur Vornahme eingehender Berechnungen im Unterhaltsverfahren kann nach § 16 Abs 4 AußStrG mit § 510 Abs 1 letzter Satz zurückverwiesen werden; modelliert in `aufhebungWegenBerechnungen510` (Analogie).
* § 510, OGH **RS0117056** (`ECLI:AT:OGH0002:2002:RS0117056`, 8ObA10/02g; 8ObS22/03y; 10ObS20/04w; 2015-03-19): »Umfangreiche Berechnungen sollen dem Obersten Gerichtshof, selbst wenn er sie aufgrund der Aktenlage vornehmen könnte, erspart bleiben.« Einordnung: Umfangreiche Berechnungen sollen dem Obersten Gerichtshof auch dann erspart bleiben, wenn er sie vornehmen könnte; Zweck des Abs 1 Satz 6, modelliert in `aufhebungWegenBerechnungen510`.
* § 510, OGH **RS0115877** (`ECLI:AT:OGH0002:2001:RS0115877`, 10ObS291/01v; 4Ob235/06x; 2007-02-13): »Hat das Berufungsgericht einen von der beklagten Partei im Verfahren erster Instanz nicht relevierten und ohne entsprechende Sachverhaltsgrundlage angenommenen anspruchsvernichtenden Umstand dazu verwendet, die klagsabweisende erstgerichtliche Entscheidung im Ergebnis zu bestätigen, so ist dieser Umstand mit den Parteien im fortzusetzenden Verfahren zu erörtern, zumal auch der Oberste Gerichtshof die Parteien mit einer Rechtsansicht nicht überraschen darf. (Hier: Ruhen des Krankengeldanspruches gemäß § 143 Abs 1 Z 1 ASVG.)« Einordnung: Ein vom Berufungsgericht ohne Sachverhaltsgrundlage angenommener anspruchsvernichtender Umstand ist im fortgesetzten Verfahren mit den Parteien zu erörtern; Erörterungspflicht im zweiten Rechtsgang, nicht modelliert.
* § 510, OGH **RS0042378** (`ECLI:AT:OGH0002:1960:RS0042378`, 6Ob114/60; 8Ob260/79; 6Ob117/05g; 2005-12-01): »Zur Frage der Aufhebung der Entscheidung und der Rückverweisung der Sache an das Erstgericht zur neuerlichen Entscheidung (nicht auch zur neuerlichen Verhandlung - vgl 5 Ob 295/59).« Einordnung: Zur Aufhebung und Rückverweisung zur neuerlichen Entscheidung, nicht auch zur neuerlichen Verhandlung; Einzelheit der Entscheidungsform, nicht modelliert.
* § 510, OGH **RS0043712** (`ECLI:AT:OGH0002:1974:RS0043712`, 2Ob218/74; 1Ob612/95; 1995-10-17): »Die Anwendung des § 510 Abs 2 ZPO ist ausgeschlossen, wenn ein gemäß § 519 ZPO unanfechtbarer und damit rechtskräftig gewordener Beschluß des Berufungsgerichtes vorliegt.« Einordnung: Abs 2 ist ausgeschlossen, wenn ein nach § 519 unanfechtbarer Beschluss des Berufungsgerichts rechtskräftig vorliegt (Entscheidung aus 1995 als jüngster Nachweis); durch die Eingabe `bindendeEntscheidungSteht` (RS0035572) abgedeckt, nicht eigens modelliert.
* § 511, OGH **RS0042031** (`ECLI:AT:OGH0002:1993:RS0042031`, 1Ob547/93 (1Ob548/93); 9ObA302/93; 10ObS14/94; 2026-07-31): »Die Beantwortung jener Fragen, die vom Rechtsmittelgericht, das die Aufhebung verfügt hat, auf der Grundlage des gegebenen Sachverhalts bereits abschließend entschieden wurden, kann aufgrund neuer Tatsachen nicht mehr in Zweifel gezogen werden. Abschließend erledigte Streitpunkte können im fortgesetzten Verfahren somit nicht mehr aufgerollt werden.« Einordnung: Abschließend entschiedene Streitpunkte können im fortgesetzten Verfahren aufgrund neuer Tatsachen nicht mehr aufgerollt werden; als Teil der Eingabe `aenderungDesSachverhalts` in `bindungNach511` aufgefasst, nicht getrennt abgebildet (siehe Wortlautfragen).
* § 511, OGH **RS0007010** (`ECLI:AT:OGH0002:1951:RS0007010`, 1Ob31/51; Rkv64/51; Rkv150/51; 2026-05-19): »Auch der OGH ist an seine in derselben Sache in einem früheren Aufhebungsbeschluss ausgesprochene Rechtsansicht gebunden.« Einordnung: Auch der Oberste Gerichtshof ist an seine in einem früheren Aufhebungsbeschluss ausgesprochene Rechtsansicht gebunden; modelliert in `bindungNach511` (Spannung „Ergänzung“).
* § 511, OGH **RS0043717** (`ECLI:AT:OGH0002:1951:RS0043717`, 1Ob653/51; 5Ob628/76; 4Ob168/89; 2026-05-12): »Bei der Entscheidung über eine Revision ist der OGH nicht an die anläßlich der Entscheidung über eine einstweilige Verfügung in derselben Sache geäußert Rechtsansicht gebunden.« Einordnung: Der Oberste Gerichtshof ist an die bei einer einstweiligen Verfügung geäußerte Rechtsansicht nicht gebunden; modelliert in `bindungNach511` (Spannung „Ergänzung“).
* § 511, OGH **RS0042411** (`ECLI:AT:OGH0002:1985:RS0042411`, 3Ob589/84; 7Ob652/84; 8Ob59/85; 2026-04-15): »Wenn auch die Aufhebung nach § 496 Abs 1 Z 3 ZPO in § 496 Abs 2 ZPO nicht ausdrücklich erwähnt ist, so kann diese Bestimmung im Hinblick auf den Grundsatz der Prozessökonomie und des Wesens des österreichischen Rechtsmittelverfahrens nur dahin verstanden werden, dass auch bei der Aufhebung wegen des Vorliegens von Feststellungsmängeln nur zu einem ganz bestimmten, vom Feststellungsmangel betroffenen Teil des erstrichterlichen Verfahrens und Urteiles (zweiter Fall des § 496 Abs 2 ZPO) das Verfahren im zweiten Rechtsgang auf diesen von der Aufhebung ausdrücklich betroffenen Teil des Verfahrens und Urteils zu beschränken ist.« Einordnung: Auch bei Aufhebung wegen Feststellungsmängeln ist das Verfahren im zweiten Rechtsgang auf den betroffenen Teil zu beschränken (§ 496 Abs 2); betrifft die Berufungsentscheidung, nicht modelliert.
* § 511, OGH **RS0043752** (`ECLI:AT:OGH0002:1976:RS0043752`, 7Ob603/76; 2Ob110/77; 5Ob659/79; 2025-05-26): »Der OGH ist zwar auch selbst an seine im Aufhebungsbeschluss ausgesprochene Rechtsansicht gebunden; dies hindert aber nicht die freie Prüfung neu hervorgekommener Sachverhalte, die im Aufhebungsbeschluss mangels damaliger Anhaltspunkte unerörtert geblieben sind (Vgl Novak, JBl 1961,486).« Einordnung: Die Bindung hindert nicht die freie Prüfung neu hervorgekommener Sachverhalte; modelliert in `bindungNach511` (Eingabe `aenderungDesSachverhalts`).
* § 511, OGH **RS0042737** (`ECLI:AT:OGH0002:1990:RS0042737`, 4Ob78/90; 3Ob85/15v; 8Ob116/24b; 2025-03-28): »Eine rechtliche Beurteilung, die gegen eine vom OGH überbundene Rechtsansicht verstößt, gefährdet aber schon durch dieses Abgehen von der Rechtsprechung des OGH als solches, vor allem aber durch den Verstoß gegen die angeordnete Bindung (§ 511 ZPO) die Rechtssicherheit. Soweit die angefochtene Entscheidung von einer solchen Abweichung abhängt, liegt eine erhebliche Rechtsfrage des materiellen Rechts und des Verfahrensrechts im Sinne des § 502 Abs 1 ZPO des (hier anzuwendenden) § 528 Abs 1 ZPO vor.« Einordnung: Ein Verstoß gegen die überbundene Rechtsansicht ist eine erhebliche Rechtsfrage; modelliert in `verstossGegenBindungErheblicheRechtsfrage`.
* § 511, OGH **RS0110248** (`ECLI:AT:OGH0002:1998:RS0110248`, 2Ob159/98s; 7Ob144/05k; 1Ob47/08f; 2023-09-20): »Die Bindung an eine in einem Aufhebungsbeschluss eines Rechtsmittelgerichts ausgeführte Rechtsansicht besteht nur insoweit, als diese Ausführungen für die Aufhebung maßgebend waren.« Einordnung: Die Bindung besteht nur insoweit, als die Ausführungen für die Aufhebung maßgebend waren; modelliert in `bindungNach511` (Eingabe `massgebendFuerDieAufhebung`).
* § 511, OGH **RS0041854** (`ECLI:AT:OGH0002:1981:RS0041854`, 7Ob788/81; 1Ob574/84; 3Ob115/95; 2023-09-20): »Die Begründungspflicht des Berufungsgerichtes findet ihre teleologisch bestimmte Grenze in der Bindung an die Rechtsansicht des OGH gemäß § 511 Abs 1 ZPO. Daher keine Nichtigkeit durch bloßen Hinweis auf diese Bindung. Ausdrückliche Ablehnung von 5 Ob 140/75.« Einordnung: Die Begründungspflicht des Berufungsgerichts endet an der Bindung; keine Nichtigkeit durch bloßen Hinweis auf die Bindung; Folge für die Begründung des Berufungsgerichts, nicht modelliert.
* § 511, OGH **RS0042168** (`ECLI:AT:OGH0002:1966:RS0042168`, 6Ob287/65; 2Ob394/67; 5Ob16/70; 2022-05-18): »Die dritte Instanz ist an die Rechtsansicht eines unbekämpft gebliebenen Aufhebungsbeschlusses der zweiten Instanz nicht gebunden (Rkv 32/58 = EvBl 1958/291 und die dort zitierte Rechtsprechung).« Einordnung: Die dritte Instanz ist an die Rechtsansicht eines unbekämpften Aufhebungsbeschlusses der zweiten Instanz nicht gebunden; modelliert in `bindungNach511` (Spannung „Ergänzung“).
* § 511, OGH **RS0043723** (`ECLI:AT:OGH0002:1976:RS0043723`, 5Ob548/76; 5Ob628/77; 6Ob666/78; 2018-12-20): »Die Bindung des OGH an die in seinem Aufhebungsbeschluss geäußerte Rechtsansicht fällt weg, wenn eine Änderung des zu beurteilenden Sachverhaltes oder der Rechtslage - auch im Falle einer zwischenzeitlichen Änderung der Rechtsprechung des OGH durch die Entscheidung eines verstärkten Senates eingetreten ist.« Einordnung: Die Bindung fällt bei Änderung des Sachverhalts oder der Rechtslage weg; modelliert in `bindungNach511` (Eingabe `aenderungDesSachverhalts`).
* § 512, OGH **RS0043756** (`ECLI:AT:OGH0002:1957:RS0043756`, 2Ob346/57; 5Ob207/66 (5Ob208/66); 5Ob222/67; 2024-07-24): »Die Parteien können das Verhängen einer Mutwillensstrafe nach § 512 ZPO nicht beantragen.« Einordnung: Die Parteien können die Verhängung einer Mutwillensstrafe nicht beantragen; modelliert in `parteiantragAufMutwillensstrafe`. Alter: Entscheidungen von 1957 bis 1967; Geltung heute nicht geprüft (Eingabe `rechtssatzGiltHeute`).
* § 512, OGH **RS0043755** (`ECLI:AT:OGH0002:1956:RS0043755`, 2N21/56; 3Ob114/95; 6Ob43/05z; 2012-06-22): »Eine gemäß §§ 512, 528 Abs 2 ZPO verhängte Mutwillensstrafe kann nicht vom OGH im Gnadenwege erlassen werden.« Einordnung: Eine nach §§ 512, 528 Abs 2 verhängte Mutwillensstrafe kann der Oberste Gerichtshof nicht im Gnadenweg erlassen; modelliert in `erlassImGnadenweg512`.
* § 512, OGH **RS0063940** (`ECLI:AT:OGH0002:1995:RS0063940`, 8ObA285/95; 1995-08-18): »Im Verfahren über Arbeitsrechtssachen besteht wegen einiger Verfahrensbesonderheiten unsoweniger ein Bedürfnis nach einer Sanktion im Sinne des § 512 ZPO, da das Gesetz zusätzliche Handhabung bietet, eine rasche Entscheidung zu gewährleisten. Für die Anwendung der Bestimmung des § 512 ZPO bleibt somit umsoweniger Raum. (§ 48 ASGG).« Einordnung: In Arbeitsrechtssachen bleibt wegen der Verfahrensbesonderheiten umso weniger Raum für § 512 (Entscheidung von 1995 als jüngster Nachweis); Wertung ohne Maßstab, nicht modelliert.
* § 512, OGH **RS0040774** (`ECLI:AT:OGH0002:1978:RS0040774`, 7Ob720/78; 7Ob581/80; 7Ob611/88; 1990-03-13): »Verhängung einer Mutwillensstrafe wegen rechtsmißbräuchlicher Anfechtung eines Anerkenntnisurteils.« Einordnung: Mutwillensstrafe wegen rechtsmissbräuchlicher Anfechtung eines Anerkenntnisurteils (Entscheidung von 1990 als jüngster Nachweis); Einzelfall zur Wertung ‚mutwillig‘, nicht modelliert.
* § 512, OGH **RS0043753** (`ECLI:AT:OGH0002:1988:RS0043753`, 4Ob622/88; 1988-12-13): Wortlaut mit Schillingbeträgen („,--“) hier nicht wörtlich zitiert. Einordnung: Mutwillensstrafe gegen die Geschäftsführerin einer GmbH, wenn die Gesellschaft mutwillig Revision erhoben hat (Entscheidung von 1988 als jüngster Nachweis); Einzelfall, wem gegenüber, nicht modelliert; der Betrag wird nicht zitiert.
* § 512, OGH **RS0043754** (`ECLI:AT:OGH0002:1953:RS0043754`, 2Ob387/53; 3Ob596/84; 1985-01-30): »Frivole Revisionserhebung ist mit einer Mutwillensstrafe zu ahnden.« Einordnung: Frivole Revisionserhebung ist mit einer Mutwillensstrafe zu ahnden (Entscheidung von 1985 als jüngster Nachweis); entspricht der Pflicht des § 512 in `mutwillensstrafeZuVerhaengen`.
* § 512, OGH **RS0037350** (`ECLI:AT:OGH0002:1955:RS0037350`, 1Ob480/55; 1955-08-03): »Die Annahme, eine sorgfältig begründete Entscheidung des Patentgerichtshofes könnte zu einer Amtshaftung führen, ist so abwegig, daß die Revision als mutwillig bezeichnet werden muß.« Einordnung: Eine Revision, die in einem abwegigen Amtshaftungsgedanken gründet, ist mutwillig (Entscheidung von 1955 als jüngster Nachweis); Einzelfall, nicht modelliert.
* § 513, OGH **RS0104364** (`ECLI:AT:OGH0002:1996:RS0104364`, 1Ob2155/96k; 8ObA218/99p; 10ObS276/01p; 2026-10-22): »Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig.« Einordnung: Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig; modelliert in `zurueckziehungDerRevision`.
* § 513, OGH **RS0042029** (`ECLI:AT:OGH0002:1954:RS0042029`, 3Ob553/54; 8Ob564/77; 10ObS250/01i; 2026-10-22): »Eine nach Entscheidung des OGH und Hinausgabe der Entscheidung erklärte Rechtsmittelzurückziehung ist gegenstandslos.« Einordnung: Eine nach Hinausgabe der Entscheidung erklärte Zurückziehung ist gegenstandslos; modelliert in `zurueckziehungDerRevision`. Alter: Entscheidungen von 1954 bis 2001; Geltung in der heutigen Fassung nicht geprüft.
* § 513, OGH **RS0041994** (`ECLI:AT:OGH0002:1991:RS0041994`, 5Ob507/91; 2Ob116/97s; 9ObA165/99a; 2026-09-29): »Auch noch im Revisionsverfahren können die Parteien Ruhen des Verfahrens vereinbaren, wodurch eine Sachentscheidung des OGH für die Dauer des Ruhens des Verfahrens entfällt.« Einordnung: Auch im Revisionsverfahren können die Parteien das Ruhen vereinbaren; Ruhen des Verfahrens, nicht modelliert.
* § 513, OGH **RS0042041** (`ECLI:AT:OGH0002:1959:RS0042041`, 2Ob468/58; 1Ob217/70; 4Ob558/83; 2026-07-14): »Rechtsmittelverzicht und Rechtsmittelzurücknahme sind Prozesshandlungen und müssen dem Gericht gegenüber ausdrücklich erklärt werden. - Überweist der Beklagte den ihm vom Urteil zur Zahlung auferlegten Betrag an den Kläger, so kann sein Verhalten weder als Rechtsmittelverzicht noch als Zurücknahme des von ihm bereits erhobenen Rechtsmittels gewertet werden.« Einordnung: Zurücknahme und Verzicht sind Prozesshandlungen und müssen dem Gericht gegenüber ausdrücklich erklärt werden; modelliert in `zurueckziehungDerRevision`. Alter: Entscheidungen von 1958 bis 1983; Geltung in der heutigen Fassung nicht geprüft.
* § 513, OGH **RS0135434** (`ECLI:AT:OGH0002:2013:RS0135434`, 8Ob92/12f; 4Ob208/24b; 5Ob86/26x; 2026-07-14): »Über die aus der Zurückziehung einer Revision nach § 484 Abs 3 iVm § 513 ZPO resultierende Kostenersatzpflicht des Rechtsmittelwerbers ist nicht von Amts wegen zu entscheiden. Voraussetzung für einen Kostenersatzanspruch ist ein darauf gerichteter, fristgebundener Antrag des Rechtsmittelgegners. Auch Kosten, die der Höhe nach bereits in der Rechtsmittelbeantwortung verzeichnet wurden, sind in diesem Fall nur über gesonderten Antrag zuzusprechen, zumal die Zurückziehung eines Rechtsmittels häufig eine abschließende außergerichtliche Einigung der Parteien zugrunde liegt.« Einordnung: Der Kostenersatz nach Zurückziehung der Revision verlangt einen fristgebundenen Antrag des Gegners; modelliert in `kostenersatzNachZurueckziehung`.
* § 513, OGH **RS0118330** (`ECLI:AT:OGH0002:2003:RS0118330`, 8ObS204/02m; 10Ob17/07h; 3Ob43/08g; 2026-07-14): »Die für die Zurücknahme der Berufung geltenden Grundsätze sind auch für die Zurücknahme von Revisionen anzuwenden.« Einordnung: Die für die Zurücknahme der Berufung geltenden Grundsätze gelten auch für die Revision; durch `berufungsvorschriftenAnwendbar513` abgedeckt.
* § 513, OGH **RS0110466** (`ECLI:AT:OGH0002:1998:RS0110466`, 6Ob182/98b; 8Ob38/00x; 8Ob231/00d; 2026-06-30): »Auf die Zurücknahme eines Rekurses ist sowohl im Zivilprozess als auch im außerstreitigen Verfahren die Bestimmung über die Zurücknahme der Berufung (§ 484 ZPO) analog anzuwenden. Die Zurücknahme des Rekurses ist bedingungsfeindlich, unwiderruflich und bewirkt den sofortigen Eintritt der Rechtskraft.« Einordnung: Auf die Zurücknahme eines Rekurses ist § 484 analog anzuwenden, sie ist bedingungsfeindlich und unwiderruflich; betrifft den Rekurs, im Modul `Rekurs514` behandelt.
* § 513, OGH **RS0041771** (`ECLI:AT:OGH0002:1970:RS0041771`, 5Ob128/70; 6Ob230/70; 5Ob6/71; 2026-06-23): »Das Fehlen der Anfechtungserklärung in der Revision hat dann nicht die Verwerfung des Rechtsmittels zur Folge, wenn sich aus den Anträgen und der Begründung der Revision der Umfang der Anfechtung ergibt.« Einordnung: Das Fehlen der Anfechtungserklärung führt nicht zur Verwerfung, wenn sich der Umfang aus Anträgen und Begründung ergibt; Auslegung des Schriftsatzes, nicht modelliert (siehe Eingabe `anfechtungsumfang` in `Revisionserhebung505`).
* § 513, OGH **RS0042060** (`ECLI:AT:OGH0002:1974:RS0042060`, 8Ob91/74; 2Ob4/83; 6Ob542/86; 2026-03-25): »Kostenbestimmungsbeschluß des OGH bei Rückziehung der Revision (einfacher Senat).« Einordnung: Kostenbestimmungsbeschluss des Obersten Gerichtshofs bei Rückziehung der Revision (einfacher Senat); Entscheidungsform, nicht modelliert.

## Spannungen

### Rechtsmittelausschluss gegen die Zurückweisung des Antrags
**Art:** Einschränkung

**Wortlaut:** § 508 Abs 4 Satz 2 ZPO (`NOR40106073`): „Gegen diesen Beschluß ist ein Rechtsmittel nicht zulässig.“

**Rechtsprechung:** OGH RS0112034: »ist anfechtbar und vom Rechtsmittelausschluss des § 508 Abs 4 ZPO nicht umfasst.« OGH RS0115271: »betrifft nur Entscheidungen des Gerichtes zweiter Instanz, mit denen das Berufungsgericht die Argumente des Antragstellers, es lägen doch erhebliche Rechtsfragen im Sinne des § 502 Abs 1 ZPO vor, prüft, sie aber nicht für stichhältig hält«. OGH RS0121195 (zum Revisionsrekurs, für die Revision nur übertragen): »Dem Rechtsmittelausschluss gemäß § 508 Abs 4 ZPO gilt nicht, wenn das Gericht zweiter Instanz den Antrag auf nachträgliche Zulassung des ordentlichen Revisionsrekurses mit der Begründung zurückgewiesen hat, dass § 508 Abs 4 letzter Satz ZPO (iVm § 528 Abs 2a ZPO) nicht anwendbar ist.«

**Modell:** `rechtsmittelGegenBeschluss508` mit `Lesart.wortlaut` schließt jedes Rechtsmittel aus; mit `Lesart.rechtsprechung` bleibt der Ausschluss nur, wenn das Berufungsgericht die Argumente zur erheblichen Rechtsfrage geprüft hat, und fällt bei Zurückweisung wegen der Wertgrenze (RS0112034) und, übertragen, wegen Unanwendbarkeit des § 528 Abs 2a (RS0121195) weg; für jeden anderen Zurückweisungsgrund bleibt es `offen`. Der Satz `rechtsmittel508_lesarten` zeigt den Unterschied. Zu RS0121195 liegt keine Entscheidung zur Revision vor, die Übertragung ist eine Analogie.

### Beantwortung vor der Mitteilung des Revisionsgerichts
**Art:** Ergänzung

**Wortlaut:** § 508a Abs 2 Satz 2 ZPO (`NOR12039827`): „Eine vor der Zustellung dieser Mitteilung erstattete Revisionsbeantwortung gilt im Fall der Verwerfung der Revision nicht als zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig.“

**Rechtsprechung:** OGH RS0043690 (frühere Zählung): »Eine vor Zustellung der Mitteilung nach § 508a Abs 2 Satz 1 ZPO erstattete Beantwortung ist auch dann nicht zu honorieren, wenn die außerordentliche Revision aus einem anderen Grund als dem Mangel der Voraussetzungen des § 502 Abs 4 Z 1 ZPO zurückgewiesen wird.«

**Modell:** `beantwortungVorMitteilungNotwendig508a` nennt nach dem Wortlaut nur die Verwerfung; mit `Lesart.rechtsprechung` zählt auch die Zurückweisung aus anderem Grund. Der Satz `beantwortung508a_lesarten` zeigt den Unterschied. Die Kostenfolge selbst (‚nicht zu honorieren‘) ist nicht Teil des Modells.

### Wer an die Rechtsansicht des aufhebenden Beschlusses gebunden ist
**Art:** Ergänzung

**Wortlaut:** § 511 Abs 1 ZPO (`NOR12020655`): „Das Gericht, an welches die Sache zurückverwiesen wurde, ist bei der weiteren Verhandlung und Entscheidung an die rechtliche Beurtheilung gebunden, welche das Revisionsgericht seinem aufhebenden Beschlusse zugrunde gelegt hat.“

**Rechtsprechung:** OGH RS0007010: »Auch der OGH ist an seine in derselben Sache in einem früheren Aufhebungsbeschluss ausgesprochene Rechtsansicht gebunden.« OGH RS0110248: »Die Bindung an eine in einem Aufhebungsbeschluss eines Rechtsmittelgerichts ausgeführte Rechtsansicht besteht nur insoweit, als diese Ausführungen für die Aufhebung maßgebend waren.« OGH RS0043723: »Die Bindung des OGH an die in seinem Aufhebungsbeschluss geäußerte Rechtsansicht fällt weg, wenn eine Änderung des zu beurteilenden Sachverhaltes oder der Rechtslage - auch im Falle einer zwischenzeitlichen Änderung der Rechtsprechung des OGH durch die Entscheidung eines verstärkten Senates eingetreten ist.« OGH RS0042168: »Die dritte Instanz ist an die Rechtsansicht eines unbekämpft gebliebenen Aufhebungsbeschlusses der zweiten Instanz nicht gebunden (Rkv 32/58 = EvBl 1958/291 und die dort zitierte Rechtsprechung).« OGH RS0043717: »Bei der Entscheidung über eine Revision ist der OGH nicht an die anläßlich der Entscheidung über eine einstweilige Verfügung in derselben Sache geäußert Rechtsansicht gebunden.«

**Modell:** `bindungNach511` mit `Lesart.wortlaut` bindet nur das Gericht, an das zurückverwiesen wurde, ohne Einschränkung, und sagt zu den übrigen Adressaten nichts (‚nicht geregelt‘). Mit `Lesart.rechtsprechung` besteht die Bindung (für dieses Gericht und für den Obersten Gerichtshof im späteren Revisionsverfahren) nur, soweit die Ausführungen für die Aufhebung maßgebend waren und der Sachverhalt und die Rechtslage gleich geblieben sind; die dritte Instanz bei einem unbekämpften Aufhebungsbeschluss der zweiten Instanz und der Oberste Gerichtshof bei der Rechtsansicht aus einer einstweiligen Verfügung sind nicht gebunden. Der Satz `bindung511_lesarten` zeigt den Unterschied.

### Aufhebung wegen eingehender Berechnungen bei Kosten und im Außerstreitverfahren
**Art:** Analogie

**Wortlaut:** § 510 Abs 1 Satz 6 ZPO (`NOR12039828`): „Das Revisionsgericht kann das Urteil des Berufungsgerichts überdies dann aufheben und die Sache zur neuerlichen Entscheidung an dieses zurückverweisen, wenn sich bei einer Revision aus der Lösung einer erheblichen Rechtsfrage (§ 502 Abs. 1) zur abschließenden Entscheidung über den strittigen Anspruch die Notwendigkeit einer näheren Prüfung einzelner Anspruchsgrundlagen oder eingehender Berechnungen ergibt.“

**Rechtsprechung:** OGH RS0124588: »kann er in sinngemäßer Anwendung des § 510 Abs 1 letzter Satz ZPO die Kostenentscheidung des Berufungsgerichts aufheben und diesem eine neuerliche Kostenentscheidung auftragen, wenn dafür eingehende Berechnungen notwendig sind«. OGH RS0114942: »Zur Vornahme eingehender Berechnungen im Unterhaltsverfahren kann der OGH das Verfahren gemäß § 16 Abs 4 AußStrG in Verbindung mit § 510 Abs 1 letzten Satz ZPO an das Rekursgericht zurückverweisen.«

**Modell:** `aufhebungWegenBerechnungen510` mit `Lesart.wortlaut` kennt nur den Anspruch bei einer Revision (erhebliche Rechtsfrage und nähere Prüfung oder Berechnung, beides nötig); mit `Lesart.rechtsprechung` genügt für die Kostenentscheidung und das Unterhaltsverfahren die Notwendigkeit eingehender Berechnungen, die Rechtssätze nennen keine erhebliche Rechtsfrage. Der Satz `berechnungen510_lesarten` zeigt den Unterschied.

### Begründung bei Zurückweisung eines Rekurses gegen den Aufhebungsbeschluss
**Art:** Analogie

**Wortlaut:** § 510 Abs 3 Satz 4 ZPO (`NOR12039828`): „Die Zurückweisung einer ordentlichen Revision wegen Fehlens einer erheblichen Rechtsfrage (§ 502 Abs. 1) kann sich auf die Ausführung der Zurückweisungsgründe beschränken.“

**Rechtsprechung:** OGH RS0043691: »Die Regelung des letzten Satzes des § 510 Abs 3 ZPO gilt kraft Größenschlusses auch für die Zurückweisung eines von der zweiten Instanz wegen einer - in Wahrheit nicht vorliegenden - erheblichen Rechtsfrage zugelassenen Rekurses gegen einen Aufhebungsbeschluss im Berufungsverfahren nach § 519 Abs 2 ZPO.«

**Modell:** `begruendung510` mit `Lesart.wortlaut` kennt für den Rekurs nur die allgemeine Beschränkung des Satzes 1; mit `Lesart.rechtsprechung` genügt die Ausführung der Zurückweisungsgründe. Der Satz `begruendung510_lesarten` zeigt den Unterschied.

### Aufhebung wegen Nichtigkeit bei bindender Entscheidung
**Art:** Einschränkung

**Wortlaut:** § 510 Abs 2 Satz 1 ZPO (`NOR12039828`): „Findet das Revisionsgericht das Urtheil oder Verfahren wegen einer schon in erster Instanz unterlaufenen, von amtswegen wahrzunehmenden Nichtigkeit aufzuheben, so hat die Zurückweisung der Sache an die erste Instanz zu erfolgen (§.“

**Rechtsprechung:** OGH RS0035572: »Prozesshindernisse können in höherer Instanz auch von Amts wegen nicht mehr wahrgenommen werden, wenn eine noch bindende Entscheidung über das Prozesshindernis entgegensteht.«

**Modell:** `zurueckverweisungBeiNichtigkeit510` ist `ausgeschlossen`, wenn eine noch bindende Entscheidung über das Hindernis besteht (Eingabe `bindendeEntscheidungSteht`) und der Rechtssatz gilt; sonst gilt der Wortlaut. Der Rechtssatz beruht nur auf Entscheidungen von 1955 und 1956; ob er heute gilt, ist die Eingabe `rechtssatzGiltHeute` (ohne Voreinstellung; `ja`: ausgeschlossen, `nein`: Wortlaut, `offen`: offen, wo der Wortlaut die Zurückverweisung anordnet). Der Rechtssatz spricht von Prozesshindernissen, die Nichtigkeit nach Abs 2 ist darunter einzuordnen (Annahme); die Sätze `nichtigkeit510_bindende_entscheidung` und `zurueckverweisung510_lesarten` zeigen den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Stichhältig‘ (§ 508 Abs 3 und 4):** Ob der Antrag stichhältig ist, ist eine Wertung der Eingabe; Abs 3 und Abs 4 knüpfen an dieselbe Wertung (bewiesen: `abs3_abs4_schliessen_sich_aus`).
* **‚Offenbar‘ (§ 510 Abs 1 Satz 5):** Wann es ‚offenbar‘ einer Verhandlung in erster Instanz bedarf, sagt der Text nicht; Wertung der Eingabe.
* **‚Eingehende Berechnungen‘ (§ 510 Abs 1 Satz 6):** Ab wann Berechnungen ‚eingehend‘ sind, ist eine Wertung der Eingabe (RS0117056 nennt nur den Zweck).
* **‚Kann … beschränken‘ (§ 510 Abs 3):** Der Umfang der Begründung ist als Obergrenze der Beschränkung abgebildet (`Begruendung510`); ob das Gericht davon Gebrauch macht, ist nicht modelliert.
* **‚Mutwillig oder nur zur Verzögerung‘ (§ 512):** Beide Merkmale sind Wertungen der Eingabe; die Höhe der Strafe liegt im Ermessen innerhalb von 4 000 Euro (`Strafen220`).
* **‚Neue Tatsachen‘ und ‚Änderung des Sachverhalts‘ (§ 511):** RS0042031 (abschließend erledigte Streitpunkte bleiben auch bei neuen Tatsachen erledigt) und RS0043723 sowie RS0043752 (Bindung fällt bei Änderung des Sachverhalts weg, neu hervorgekommene Sachverhalte sind frei zu prüfen) ziehen die Grenze nicht eigens; was als Änderung des Sachverhalts gilt, ist die Wertung der Eingabe `aenderungDesSachverhalts`.
* **‚Abweichungen‘ (§ 513):** Welche Bestimmung des Abschnitts von den Berufungsvorschriften abweicht, ist Eingabe (`abweichungImAbschnitt`).
* **Mutwillensstrafe und Gnadenweg:** RS0037316 (zu § 220, siehe `Strafen220`) erlaubt den Zivilgerichten den Erlass rechtskräftiger Ordnungsstrafen; RS0043755 nimmt die vom Obersten Gerichtshof nach §§ 512, 528 Abs 2 verhängte Mutwillensstrafe aus. Die beiden betreffen verschiedene Strafen; kein Widerspruch.

## Befunde

Das Modul `Revisionsverfahren508` bildet §§ 508 bis 513 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Antrag (`antrag508_beispiele`, `antragsschriftsatz508_beispiele`, `antragsfrist508_beispiele`, `antragsfrist508_hemmung222`, `antragsfrist_wie_revisionsfrist`, `antrag_verlaengerung_unerheblich`, `antrag_protokoll_wie_revision`, `antrag508_grenze_abs4`, `antrag508_lesarten_abs5`):** Der Antrag ist in Streitigkeiten über 5 000 und bis 30 000 Euro und in familienrechtlichen Streitigkeiten des § 502 Abs 4 bis 30 000 Euro nach einem Ausspruch ‚nicht zulässig‘ möglich; für die Abs-5-Streitigkeiten hängt es an der Lesart des Verweises (Eingabe `verweisSchliesstAbs5Aus`); die Frist beträgt 28 Tage wie bei der Revision, ist nicht verlängerbar (bewiesen) und rückt bei freien Tagen (Feiertags-Beispiel 2026).
* **Entscheidung des Berufungsgerichts (`beschluss508_beispiele`, `abs3_abs4_schliessen_sich_aus`, `zurueckweisung_unzulaessig508_beispiele`, `rechtsmittel508_lesarten`, `mitteilung508_beispiele`):** Stichhältig: Abänderung mit kurzer Begründung; nicht stichhältig: Zurückweisung ohne Begründung; Rechtsmittel nach dem Wortlaut nie, nach der Rechtsprechung nicht bei Zurückweisung wegen der Wertgrenze; die Mitteilung an den Revisionsgegner und die Verständigung des Erstgerichts folgen der Abänderung.
* **Revisionsgericht (`bindung508a_beispiele`, `mitteilung508a_beispiele`, `beantwortung508a_lesarten`, `verstaendigung508a_beispiele`):** Das Revisionsgericht ist an den Ausspruch nicht gebunden, wohl an die Bewertung; bei der außerordentlichen Revision folgt die Mitteilung, wenn nicht schon bei der ersten Prüfung zurückzuweisen ist.
* **Verfahren (`verfahren509_beispiele`, `verhandlung509_beispiele`, `erhebung509_beispiele`):** Regel ist die nicht öffentliche Sitzung ohne Verhandlung; die Verhandlung ist bei Erforderlichkeit möglich; Erhebungen zu den Gründen des § 503 Z 1 und 2 führt ein ersuchter Richter unter Zuziehung der Parteien.
* **Sachentscheidung und Zurückverweisung (`sachentscheidung510_beispiele`, `erste_instanz_nur_bei_z2`, `berechnungen510_lesarten`, `nichtigkeit510_bindende_entscheidung`, `zurueckverweisung510_lesarten`, `begruendung510_beispiele`, `begruendung510_lesarten`):** Regel ist die Sachentscheidung; bei Nichtigkeit nach § 477 Z 4 und 5 oder Mangel nach § 503 Z 2 mit neuer Verhandlung wird an das Berufungsgericht, bei offenbarem Bedarf einer Verhandlung in erster Instanz (nur bei Z 2) an die erste Instanz zurückverwiesen; die Begründung ist je nach Erledigung bis zum Entfall beschränkbar.
* **Bindung (`bindung511_beispiele`, `bindung511_lesarten`, `bindung511_gleich_bei_wegfall`, `tagsatzung511_beispiele`, `verstoss511_beispiele`):** Die Bindung besteht nach dem Wortlaut unbedingt für das Gericht, an das zurückverwiesen wurde, nach der Rechtsprechung nur für die maßgebenden Ausführungen bei gleichem Sachverhalt; die Tagsatzung ist von Amts wegen anzuberaumen.
* **Mutwillensstrafe und Verweisung (`mutwillensstrafe512_beispiele`, `partei512_beispiele`, `gnade512_beispiele`, `zurueckziehung513_beispiele`, `kosten513_beispiele`, `berufungsvorschriften513_beispiele`):** Bei Mutwillen oder Verzögerung ist auf die Strafe zu erkennen, höchstens 4 000 Euro; die Parteien können sie nicht beantragen; die Berufungsvorschriften gelten, soweit der Abschnitt nicht abweicht.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts.
* Die Frist des Antrags nach § 508 Abs 2 ist eine Notfrist; sie rechnet wie die Revisionsfrist (`Revisionserhebung505.revisionsfristEnde`, vier Wochen = 28 Tage, Verfahrenshilfe nach § 464 Abs 3); die Hemmung der Notfristen im Revisionsverfahren nach § 222 ist eingerechnet (`Fristberechnung125.notfristEndeTag`), mit den Ausnahmen des Abs 2 über die Lage `Notfristlage` (Eingabe ohne Voreinstellung).
* Beträge in Cent (`Nat`): 5 000 Euro sind 500 000 Cent (`Verfahrensgang.grenzeRevision`), 30 000 Euro 3 000 000 Cent (`Revisionszulaessigkeit502.grenzeRevisionZulassung`).
* Wertungen (‚stichhältig‘, ‚offenbar‘, ‚eingehende Berechnungen‘, ‚mutwillig‘, ‚maßgebend für die Aufhebung‘) sind Eingaben; Voreinstellungen gibt es nicht.
* **Verweis auf § 502 Abs 3 in § 508 Abs 1 Satz 1:** Ob der Verweis die Streitigkeiten des § 502 Abs 5 (dessen Abs 5 sagt nur: ‚Die Abs 2 und 3 gelten nicht‘) vom Antrag ausnimmt, sagt der Text nicht. Das Modell führt es als Lesart (Eingabe `verweisSchliesstAbs5Aus` von `antragNach508Moeglich`, ohne Voreinstellung; `ja`: für Streitigkeiten des Abs 5 gibt es in der Gruppe des Abs 3 keinen Antrag, `nein`: der Antrag hängt nur am Betrag, `offen`: offen); der Satz `antrag508_lesarten_abs5` zeigt den Unterschied.
* **Alte Rechtssätze:** RS0035572 (Entscheidungen von 1955 und 1956) und RS0043756 (1957 bis 1967) beruhen nur auf alten Entscheidungen; ihre Geltung heute ist nicht geprüft und die Eingabe `rechtssatzGiltHeute` ohne Voreinstellung (`zurueckverweisung510_lesarten`, `partei512_beispiele`). RS0042029 (Entscheidungen von 1954 bis 2001), RS0042041 (1958 bis 1983) und RS0104364 (1996 bis 2001) zu `zurueckziehungDerRevision`: Geltung in der heutigen Fassung nicht geprüft.

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Revisionsverfahren508.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 99 Mutanten, 97 gültig, 89 getötet, 8 überlebt, 2 ungültig (Fehler in einer Definition). Alle 8 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Im ersten Lauf überlebten echte Lücken: die Grenze 30 000 Euro beim Antrag in den Streitigkeiten des § 502 Abs 4 und zwei Verknüpfungen in `sachentscheidung510` (Aufhebungsgrund mit Verhandlung in erster Instanz, Rechtsfrage mit Prüfung oder Berechnung). Die Sätze `antrag508_grenze_abs4` und `sachentscheidung510_einzelgruende` töten sie; zwei weitere Überlebende ersetzten in der Musterlage `keinGrund510` ein `nein` durch `offen` und waren gleichwertig, weil `nein` in der Kleene-Verknüpfung ein `offen` verschluckt.

Sätze ohne brechenden Mutanten (antrag_verlaengerung_unerheblich, beschluss508_beispiele, abs3_abs4_schliessen_sich_aus, zurueckweisung_unzulaessig508_beispiele, rechtsmittel508_lesarten, bindung511_lesarten, kosten513_beispiele, berufungsvorschriften513_beispiele): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: abaenderungDesAusspruchs, zurueckweisungDesAntrags, begruendungspflicht508, zurueckweisungUnzulaessigenAntrags508, rechtsmittelGegenBeschluss508, verhandlungAnordenbar509, erhebungDurchErsuchtenRichter509, mutwillensstrafeBetragZulaessig, berufungsvorschriftenAnwendbar513, kostenersatzNachZurueckziehung. Dafür 26 Handmutanten (Ausgang-Literale, Hilfsfunktionen, bei `mutwillensstrafeBetragZulaessig` der Betrag, bei `kostenersatzNachZurueckziehung` die Bedingung): alle gültig und getötet.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def antragNach508Moeglich --def zurueckverweisungBeiNichtigkeit510 --def parteiantragAufMutwillensstrafe --def zurueckziehungDerRevision`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert (Lesart `verweisSchliesstAbs5Aus`, Eingabe `rechtssatzGiltHeute` bei RS0035572 und RS0043756, Altersvermerk bei `zurueckziehungDerRevision`): 21 Mutanten, 20 gültig, 18 getötet, 2 überlebt, 1 ungültig. Beide Überlebenden sind gleichwertig (vertauschte Operanden der kommutativen `Wertung.und`). Handmutanten (alle gültig und getötet): `antragNach508Moeglich` mit `ausnahmeAbs5 s` oder `verweisSchliesstAbs5Aus` allein und mit `Wertung.oder` statt `Wertung.und` (der Satz `antrag508_lesarten_abs5` tötet sie); `zurueckverweisungBeiNichtigkeit510` mit jedem der drei Fälle der Eingabe `rechtssatzGiltHeute` einzeln geändert und mit `.ausgeschlossen` statt Wortlaut ohne bindende Entscheidung; `parteiantragAufMutwillensstrafe` mit `Ausgang.ausWertung`, mit immer ‚nicht geregelt‘ und mit vertauschter Bedingung.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def antragsfristEnde508 --def antragRechtzeitig508`, `-j 2`):** 3 Mutanten, 1 gültig, 1 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition). `antragsfristEnde508` hat keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (Zustellung plus 1: gültig, von `antragsfrist508_hemmung222` gebrochen).

## Nicht modelliert

Nicht abgebildet sind die Umdeutung von Anträgen (RS0123405) und die Auslegung des Antragsschriftsatzes (RS0109501), die Kostenfolgen der Beantwortung vor der Mitteilung (RS0043690, § 508 Abs 5 Satz 2 und § 508a Abs 2 Satz 2 nur als Feststellung ‚nicht notwendig‘), die Einzelfallkasuistik zur erheblichen Rechtsfrage (RS0044358, RS0110900, RS0044088, RS0042773, RS0042742, RS0021095, RS0044298), die Unterbrechung (RS0037167), die Urteilsergänzung (RS0042128), die Erörterung im zweiten Rechtsgang (RS0115877), das Ruhen (RS0041994), die Berechnung der Strafhöhe und die Einzelfälle des Mutwillens (RS0040774, RS0043753, RS0037350, RS0063940).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 508 bis 513 ZPO, OGH RS0112034, RS0115271, RS0043690, RS0043723, RS0110248, RS0043756, RS0043755 | `antragsfrist508_beispiele`, `rechtsmittel508_lesarten`, `beantwortung508a_lesarten`, `bindung511_lesarten`, `berechnungen510_lesarten`, `mutwillensstrafe512_beispiele`

namespace AustrianLawLean.ZPO.Revisionsverfahren508

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.ZPO.Verfahrensgang (grenzeRevision)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (Streitigkeit502 ausnahmeAbs4 ausnahmeAbs5 keineAusnahme grenzeRevisionZulassung ausschlussWenn)
open AustrianLawLean.ZPO.Revisionserhebung505 (revisionRechtzeitig revisionsfristEnde ersatzDurchProtokollErklaerung)

/-- Die Lesart bei einer Spannung zwischen Wortlaut und Rechtsprechung (siehe Spannungen): der Wortlaut des Gesetzes allein oder der Wortlaut mit den Rechtssätzen des Obersten Gerichtshofs. -/
inductive Lesart where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## Antrag auf Abänderung des Ausspruchs (§ 508 Abs 1 und 2) -/

/-- **§ 508 Abs 1 Satz 1:** Wird im Berufungsurteil nach § 500 Abs 2 Z 3 ausgesprochen, dass die ordentliche Revision nicht nach § 502 Abs 1 zulässig ist, kann eine Partei den Antrag auf Abänderung stellen, in Streitigkeiten mit einem Entscheidungsgegenstand über 5 000, aber nicht insgesamt über 30 000 Euro (§ 502 Abs 3, nicht in den Streitigkeiten des Abs 5) und in familienrechtlichen Streitigkeiten nach § 49 Abs 2 Z 1 und 2 JN bis 30 000 Euro (§ 502 Abs 4): `besteht`, wenn der Ausspruch ergangen ist und eine der beiden Gruppen vorliegt; sonst ‚nicht geregelt‘ (auch ohne Ausspruch); `offen`, wenn die Gruppe von einer offenen Wertung abhängt. Ob der Verweis auf § 502 Abs 3 die Streitigkeiten des Abs 5 ausnimmt, sagt der Text nicht (§ 502 Abs 5 sagt nur: ‚Die Abs 2 und 3 gelten nicht‘): Das ist die Lesart `verweisSchliesstAbs5Aus` (Eingabe ohne Voreinstellung): `ja`: In der Gruppe des Abs 3 gibt es für Streitigkeiten des Abs 5 keinen Antrag (‚nicht geregelt‘); `nein`: Abs 5 spielt für den Antrag keine Rolle, er hängt nur am Betrag (Satz `antrag508_lesarten_abs5`); `offen`: bleibt für eine Streitigkeit des Abs 5 `offen`.
    * @key p508/abs1/satz1 -/
def antragNach508Moeglich (ausspruchNichtZulaessig : Bool) (entscheidungsgegenstand : Nat) (s : Streitigkeit502)
    (verweisSchliesstAbs5Aus : Wertung) : Ausgang :=
  if ausspruchNichtZulaessig then
    Ausgang.ausWertung
      (Wertung.oder
        (Wertung.und (Wertung.nicht (Wertung.und verweisSchliesstAbs5Aus (ausnahmeAbs5 s)))
          (if grenzeRevision < entscheidungsgegenstand ∧ entscheidungsgegenstand ≤ grenzeRevisionZulassung then .ja else .nein))
        (Wertung.und (ausnahmeAbs4 s) (if entscheidungsgegenstand ≤ grenzeRevisionZulassung then .ja else .nein)))
  else .nichtGeregelt

/-- **§ 508 Abs 1 Satz 1 (zweiter Teil) und Satz 2:** In dem Antrag sind die Gründe anzuführen, warum die ordentliche Revision für zulässig erachtet wird, und mit demselben Schriftsatz ist die ordentliche Revision auszuführen: `besteht`, wenn beides erfüllt ist; `ausgeschlossen`, wenn eines feststehend fehlt; sonst `offen`.
    * @key p508/abs1/satz1
    * @key p508/abs1/satz2 -/
def antragsschriftsatzErfuellt (gruendeAngefuehrt revisionAusgefuehrt : Wertung) : Ausgang :=
  befugnis (Wertung.und gruendeAngefuehrt revisionAusgefuehrt)

/-- Das Ende der Frist für den Antrag verbunden mit der ordentlichen Revision: vier Wochen (28 Tage) nach der Zustellung des Berufungserkenntnisses, wie die Revisionsfrist (`Revisionserhebung505.revisionsfristEnde`) mit der Hemmung nach § 222 (Lage `l`).
    * @key p508/abs2/satz1 -/
def antragsfristEnde508 (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses : Tag) : Tag :=
  revisionsfristEnde k l zustellungDesBerufungserkenntnisses

/-- **§ 508 Abs 2 Satz 1 und 2 (mit § 464 Abs 3):** Der Antrag ist beim Prozessgericht erster Instanz binnen vier Wochen einzubringen, die Frist beginnt mit der Zustellung des Berufungserkenntnisses, sie kann nicht verlängert werden; § 464 Abs 3 (Verfahrenshilfe) gilt sinngemäß: Die Rechtzeitigkeit rechnet wie die der Revision (`Revisionserhebung505.revisionRechtzeitig`) und setzt die Einbringung beim Prozessgericht erster Instanz voraus; sonst ‚nicht geregelt‘ (Postlauf und Einlangen beim unzuständigen Gericht sind nicht modelliert). Eine gewährte Verlängerung (`_verlaengerungGewaehrt`) ist unerheblich (Satz `antrag_verlaengerung_unerheblich`).
    * @key p508/abs2/satz1
    * @key p508/abs2/satz2 -/
def antragRechtzeitig508 (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses einbringung : Tag) (a : Antrag464)
    (_verlaengerungGewaehrt : Bool) (beimProzessgerichtErsterInstanz : Bool) : Ausgang :=
  if beimProzessgerichtErsterInstanz then
    revisionRechtzeitig k l zustellungDesBerufungserkenntnisses einbringung a _verlaengerungGewaehrt
  else .nichtGeregelt

/-- **§ 508 Abs 2 Satz 2 (mit § 507 Abs 6):** Die Überreichung des Antrags kann nicht durch Erklärungen zu gerichtlichem Protokoll ersetzt werden: wie bei der Revision (`Revisionserhebung505.ersatzDurchProtokollErklaerung`).
    * @key p508/abs2/satz2 -/
def antragErsetzbarDurchProtokoll (nurZuProtokollErklaert : Bool) : Ausgang :=
  ersatzDurchProtokollErklaerung nurZuProtokollErklaert

/-! ## Entscheidung des Berufungsgerichts (§ 508 Abs 3 bis 6) -/

/-- **§ 508 Abs 3 Satz 1:** Erachtet das Berufungsgericht den Antrag für stichhältig, hat es seinen Ausspruch mit Beschluss abzuändern und auszusprechen, dass die ordentliche Revision doch zulässig ist: `besteht`, wenn der Antrag stichhältig ist; sonst ‚nicht geregelt‘ (die Zurückweisung regelt Abs 4); `offen`, wenn es offen ist.
    * @key p508/abs3 -/
def abaenderungDesAusspruchs (stichhaltig : Wertung) : Ausgang :=
  Ausgang.ausWertung stichhaltig

/-- **§ 508 Abs 4 Satz 1:** Erachtet das Berufungsgericht den Antrag für nicht stichhältig, hat es ihn samt der ordentlichen Revision mit Beschluss zurückzuweisen: `besteht`, wenn er nicht stichhältig ist; sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p508/abs4/satz1 -/
def zurueckweisungDesAntrags (stichhaltig : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.nicht stichhaltig)

/-- Die Beschlüsse des Berufungsgerichts über den Antrag. -/
inductive Beschluss508 where
  /-- Abänderung des Ausspruchs (Abs 3). -/
  | abaenderung
  /-- Zurückweisung des Antrags samt Revision (Abs 4). -/
  | zurueckweisung
  deriving DecidableEq, Repr

/-- **§ 508 Abs 3 Satz 2 und Abs 4 Satz 1 (zweiter Teil):** Der Abänderungsbeschluss ist kurz zu begründen (§ 500 Abs 3 letzter Satz): `besteht`; die Zurückweisung bedarf keiner Begründung: die Pflicht ist `ausgeschlossen`.
    * @key p508/abs3
    * @key p508/abs4/satz1 -/
def begruendungspflicht508 : Beschluss508 → Ausgang
  | .abaenderung => .besteht
  | .zurueckweisung => .ausgeschlossen

/-- Das Berufungsgericht darf einen von vornherein unzulässigen Antrag nach § 508 auch zurückweisen, wenn das Erstgericht es noch nicht getan hat (OGH RS0131273, devolvierende Zurückweisung): `ja` ⇒ `besteht` (Befugnis); `nein` ⇒ ‚nicht geregelt‘; `offen` ⇒ `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 508 (verwandt mit `Revisionserhebung505.zurueckweisungDurchBerufungsgericht507b`). -/
def zurueckweisungUnzulaessigenAntrags508 (vonVornhereinUnzulaessig : Wertung) : Ausgang :=
  Ausgang.ausWertung vonVornhereinUnzulaessig

/-- Die Gründe, aus denen das Berufungsgericht den Antrag zurückweist (für die Frage des Rechtsmittels nach Abs 4 Satz 2). -/
inductive Zurueckweisungsgrund508 where
  /-- Das Berufungsgericht hat die Argumente zur erheblichen Rechtsfrage geprüft und nicht für stichhältig gehalten. -/
  | rechtsfragenGeprueftNichtStichhaltig
  /-- Der Wert des Entscheidungsgegenstands liegt unter der Grenze (RS0112034). -/
  | wertgrenzeNichtErreicht
  /-- Beim Revisionsrekurs: § 528 Abs 2a (mit § 508 Abs 4 letzter Satz) ist nicht anwendbar (RS0121195, hier nur übertragen). -/
  | abs2aNichtAnwendbarBeimRevisionsrekurs
  /-- Ein anderer Grund (zu ihm liegt kein Rechtssatz vor). -/
  | sonstigerGrund
  deriving DecidableEq, Repr

/-- **§ 508 Abs 4 Satz 2:** Gegen diesen Beschluss ist ein Rechtsmittel nicht zulässig. Nach dem Wortlaut ist jedes Rechtsmittel `ausgeschlossen`; nach der Rechtsprechung (OGH RS0115271, RS0112034, RS0121195) trifft der Ausschluss nur die Prüfung der Argumente zur erheblichen Rechtsfrage; bei Zurückweisung wegen der Wertgrenze (und, übertragen, wegen Unanwendbarkeit des § 528 Abs 2a) ist der Beschluss anfechtbar (`besteht`), für sonstige Gründe bleibt es `offen`.
    * @key p508/abs4/satz2 -/
def rechtsmittelGegenBeschluss508 (l : Lesart) (g : Zurueckweisungsgrund508) : Ausgang :=
  match l, g with
  | .wortlaut, _ => .ausgeschlossen
  | .rechtsprechung, .rechtsfragenGeprueftNichtStichhaltig => .ausgeschlossen
  | .rechtsprechung, .wertgrenzeNichtErreicht => .besteht
  | .rechtsprechung, .abs2aNichtAnwendbarBeimRevisionsrekurs => .besteht
  | .rechtsprechung, .sonstigerGrund => .offen

/-- **§ 508 Abs 5 Satz 1:** Erklärt das Berufungsgericht die ordentliche Revision doch für zulässig, hat es den Beschluss den Parteien zuzustellen und dem Revisionsgegner mitzuteilen, dass ihm die Beantwortung der Revision freistehe: `besteht`, wenn es die Revision doch für zulässig erklärt hat; sonst regelt Satz 1 nichts.
    * @key p508/abs5/satz1 -/
def zustellungUndMitteilung508 (erklaertDochFuerZulaessig : Bool) : Ausgang :=
  if erklaertDochFuerZulaessig then .besteht else .nichtGeregelt

/-- **§ 508 Abs 5 Satz 2:** Eine vor der Zustellung dieser Mitteilung erstattete Revisionsbeantwortung gilt im Fall der Zurückweisung des Antrags samt der Revision nicht als zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig: `ausgeschlossen` (die Notwendigkeit), wenn beides zutrifft; sonst regelt Satz 2 nichts.
    * @key p508/abs5/satz2 -/
def beantwortungVorMitteilungNotwendig508 (vorZustellungDerMitteilung antragZurueckgewiesen : Bool) : Ausgang :=
  if vorZustellungDerMitteilung && antragZurueckgewiesen then .ausgeschlossen else .nichtGeregelt

/-- **§ 508 Abs 6:** Von einer Mitteilung nach Abs 5 ist auch das Prozessgericht erster Instanz zu verständigen: `besteht`, wenn eine Mitteilung ergangen ist; sonst regelt Abs 6 nichts.
    * @key p508/abs6 -/
def verstaendigungDesErstgerichts508 (mitteilungErgangen : Bool) : Ausgang :=
  if mitteilungErgangen then .besteht else .nichtGeregelt

/-! ## Verfahren vor dem Revisionsgericht (§ 508a) -/

/-- **§ 508a Abs 1:** Bei der Prüfung der Zulässigkeit der Revision ist das Revisionsgericht an einen Ausspruch des Berufungsgerichts nach § 500 Abs 2 Z 3 nicht gebunden: die Bindung ist `ausgeschlossen`, wenn es um einen solchen Ausspruch geht; sonst regelt Abs 1 nichts.
    * @key p508a/abs1 -/
def bindungAnAusspruch508a (ausspruchNachZ3 : Bool) : Ausgang :=
  if ausspruchNachZ3 then .ausgeschlossen else .nichtGeregelt

/-- An die Bewertung des Streitgegenstands durch das Berufungsgericht ist auch der Oberste Gerichtshof gebunden (OGH RS0042515): `besteht`, wenn das Berufungsgericht bewertet hat; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 508a Abs 1 (Gegenstück zur fehlenden Bindung an den Ausspruch). -/
def bindungAnBewertung508a (bewertungDurchBerufungsgericht : Bool) : Ausgang :=
  if bewertungDurchBerufungsgericht then .besteht else .nichtGeregelt

/-- **§ 508a Abs 2 Satz 1:** Findet das Revisionsgericht nicht schon bei der ersten Prüfung, dass eine außerordentliche Revision mangels der Voraussetzungen nach § 502 Abs 1 zurückzuweisen ist, hat es dem Revisionsgegner mitzuteilen, dass ihm die Beantwortung freistehe: `besteht` bei einer außerordentlichen Revision, die nicht schon bei der ersten Prüfung zurückzuweisen ist (`nein`); ist sie zurückzuweisen (`ja`), regelt Satz 1 nichts; `offen`, wenn es offen ist; bei einer anderen Revision regelt Satz 1 nichts.
    * @key p508a/abs2/satz1 -/
def mitteilungFreistehenDerBeantwortung508a (ausserordentlicheRevision : Bool) (zurueckzuweisenBeiErsterPruefung : Wertung) : Ausgang :=
  if ausserordentlicheRevision then Ausgang.ausWertung (Wertung.nicht zurueckzuweisenBeiErsterPruefung) else .nichtGeregelt

/-- Die Erledigungen der außerordentlichen Revision, für die Notwendigkeit einer vorzeitigen Beantwortung. -/
inductive Erledigung508a where
  /-- Die Revision wird verworfen (Wortlaut des Abs 2 Satz 2). -/
  | revisionVerworfen
  /-- Die Revision wird aus einem anderen Grund als dem Fehlen der erheblichen Rechtsfrage zurückgewiesen (RS0043690). -/
  | zurueckgewiesenAusAnderemGrund
  /-- Die Revision wird in der Sache erledigt (kein Fall des Satzes 2). -/
  | sachlichErledigt
  deriving DecidableEq, Repr

/-- **§ 508a Abs 2 Satz 2:** Eine vor der Zustellung der Mitteilung erstattete Revisionsbeantwortung gilt im Fall der Verwerfung der Revision nicht als zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendig: nach dem Wortlaut `ausgeschlossen` (die Notwendigkeit) nur bei Verwerfung; nach der Rechtsprechung (OGH RS0043690) auch bei Zurückweisung aus anderem Grund; sonst und ohne vorzeitige Beantwortung regelt Satz 2 nichts.
    * @key p508a/abs2/satz2 -/
def beantwortungVorMitteilungNotwendig508a (l : Lesart) (vorZustellungDerMitteilung : Bool) (e : Erledigung508a) : Ausgang :=
  if vorZustellungDerMitteilung then
    match l, e with
    | _, .revisionVerworfen => .ausgeschlossen
    | .rechtsprechung, .zurueckgewiesenAusAnderemGrund => .ausgeschlossen
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- **§ 508a Abs 3 Satz 1:** Von einer Mitteilung nach Abs 2 sind auch das Prozessgericht erster Instanz, das Berufungsgericht und der Revisionswerber zu verständigen: `besteht`, wenn eine Mitteilung ergangen ist; sonst regelt Satz 1 nichts.
    * @key p508a/abs3/satz1 -/
def verstaendigungNach508a (mitteilungErgangen : Bool) : Ausgang :=
  if mitteilungErgangen then .besteht else .nichtGeregelt

/-- **§ 508a Abs 3 Satz 2:** Das Berufungsgericht hat nach dem Einlangen dieser Verständigung dem Revisionsgericht die berufungsgerichtlichen Akten vorzulegen: `besteht`, wenn die Verständigung eingelangt ist; sonst regelt Satz 2 nichts.
    * @key p508a/abs3/satz2 -/
def aktenvorlageDurchBerufungsgericht (verstaendigungEingelangt : Bool) : Ausgang :=
  if verstaendigungEingelangt then .besteht else .nichtGeregelt

/-! ## Entscheidung des Revisionsgerichts, Verhandlung und Erhebungen (§ 509) -/

/-- **§ 509 Abs 1:** Das Revisionsgericht entscheidet über die Revision in nicht öffentlicher Sitzung ohne vorhergehende mündliche Verhandlung: `besteht`, wenn keine Verhandlung angeordnet ist; ist eine angeordnet (Abs 2), regelt Abs 1 nichts (Abs 2 nimmt ausdrücklich aus). Die Rechtsprechung hält das Unterbleiben der Verhandlung auch im Lichte des Art 6 MRK für gerechtfertigt (OGH RS0043689).
    * @key p509/abs1 -/
def entscheidungOhneVerhandlung509 (verhandlungAngeordnet : Bool) : Ausgang :=
  if verhandlungAngeordnet then .nichtGeregelt else .besteht

/-- **§ 509 Abs 2 Satz 1:** Das Revisionsgericht kann, wenn dies im einzelnen Fall zur Entscheidung über die Revision erforderlich erscheint, auf Antrag oder von Amts wegen eine mündliche Verhandlung anordnen: `besteht` (Befugnis), wenn es erforderlich erscheint (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist. Der Antrag der Partei ist nicht Voraussetzung.
    * @key p509/abs2/satz1 -/
def verhandlungAnordenbar509 (erforderlich : Wertung) : Ausgang :=
  Ausgang.ausWertung erforderlich

/-- **§ 509 Abs 2 Satz 2:** In Bezug auf diese Verhandlung gelten die für die mündliche Verhandlung vor dem Berufungsgericht erlassenen Vorschriften: `besteht`, wenn eine Verhandlung angeordnet ist; sonst regelt Satz 2 nichts.
    * @key p509/abs2/satz2 -/
def berufungsvorschriftenFuerVerhandlung509 (verhandlungAngeordnet : Bool) : Ausgang :=
  if verhandlungAngeordnet then .besteht else .nichtGeregelt

/-- **§ 509 Abs 3 Satz 1 und 2:** Erhebungen oder Beweisaufnahmen, die zur Feststellung der in § 503 Z 1 und 2 angeführten Revisionsgründe notwendig sind, haben durch einen ersuchten Richter zu erfolgen, der die Akten unmittelbar dem Revisionsgericht vorzulegen hat: `besteht`, wenn sie notwendig sind (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p509/abs3/satz1
    * @key p509/abs3/satz2 -/
def erhebungDurchErsuchtenRichter509 (fuerGruendeZ1Z2Notwendig : Wertung) : Ausgang :=
  Ausgang.ausWertung fuerGruendeZ1Z2Notwendig

/-- **§ 509 Abs 3 Satz 3:** Diesen Erhebungen und Beweisaufnahmen sind stets die Parteien zuzuziehen: `besteht`, wenn eine Erhebung oder Beweisaufnahme nach Abs 3 stattfindet; sonst regelt Satz 3 nichts.
    * @key p509/abs3/satz3 -/
def parteienZuzuziehen509 (erhebungNachAbs3 : Bool) : Ausgang :=
  if erhebungNachAbs3 then .besteht else .nichtGeregelt

/-! ## Entscheidung in der Sache, Zurückverweisung, Begründung (§ 510) -/

/-- Die Lage bei der Entscheidung des Revisionsgerichts (§ 510 Abs 1): Wertungen ohne Voreinstellung. -/
structure Lage510 where
  /-- Das Revisionsgericht findet das Urteil des Berufungsgerichts nach § 477 Z 4 und 5 nichtig. -/
  nichtigkeitNach477Z4Z5 : Wertung
  /-- Das Revisionsgericht findet, dass das Urteil aus dem in § 503 Z 2 bezeichneten Grund aufzuheben ist. -/
  aufhebungNach503Z2 : Wertung
  /-- Eine neue Verhandlung zur Erledigung der Sache ist notwendig. -/
  neueVerhandlungNotwendig : Wertung
  /-- Es bedarf offenbar einer Verhandlung in erster Instanz, um die Sache spruchreif zu machen. -/
  verhandlungErsterInstanzOffenbarNotwendig : Wertung
  /-- Aus der Lösung einer erheblichen Rechtsfrage (§ 502 Abs 1) ergibt sich zur abschließenden Entscheidung die Notwendigkeit näherer Prüfung oder eingehender Berechnungen: erste Hälfte, die erhebliche Rechtsfrage ist gelöst. -/
  erheblicheRechtsfrageGeloest : Wertung
  /-- Nähere Prüfung einzelner Anspruchsgrundlagen oder eingehende Berechnungen sind notwendig. -/
  naeherePruefungOderBerechnungNotwendig : Wertung

/-- **§ 510 Abs 1 Satz 2 bis 4:** Findet das Revisionsgericht das Urteil nach § 477 Z 4 und 5 nichtig oder aus dem Grund des § 503 Z 2 aufzuheben und ist infolgedessen eine neue Verhandlung notwendig, hat es die Streitsache an das Berufungsgericht zurückzuverweisen: `besteht` (Pflicht), wenn beides zutrifft; sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p510/abs1/satz2
    * @key p510/abs1/satz3
    * @key p510/abs1/satz4 -/
def zurueckverweisungAnBerufungsgericht510 (l : Lage510) : Ausgang :=
  Ausgang.ausWertung (Wertung.und (Wertung.oder l.nichtigkeitNach477Z4Z5 l.aufhebungNach503Z2) l.neueVerhandlungNotwendig)

/-- **§ 510 Abs 1 Satz 5:** Ist das Urteil aus dem Grund des § 503 Z 2 aufzuheben und bedarf es offenbar einer Verhandlung in erster Instanz, um die Sache spruchreif zu machen, ist auch das Urteil der ersten Instanz innerhalb der Grenzen der Revisionsanträge aufzuheben und die Streitsache an die erste Instanz zurückzuverweisen: `besteht` (Pflicht), wenn beides zutrifft; sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p510/abs1/satz5 -/
def zurueckverweisungAnErsteInstanz510 (l : Lage510) : Ausgang :=
  Ausgang.ausWertung (Wertung.und l.aufhebungNach503Z2 l.verhandlungErsterInstanzOffenbarNotwendig)

/-- Die Gegenstände, bei denen nähere Prüfung oder eingehende Berechnungen eine Aufhebung tragen können. -/
inductive Gegenstand510 where
  /-- Der strittige Anspruch bei einer Revision (Wortlaut des Satzes 6). -/
  | anspruchBeiRevision
  /-- Die Kostenentscheidung nach Abänderung der Hauptsache (RS0124588, sinngemäß). -/
  | kostenentscheidungNachAenderungDerHauptsache
  /-- Das Unterhaltsverfahren nach § 16 Abs 4 AußStrG (RS0114942, sinngemäß). -/
  | unterhaltsverfahrenNachAussStrG
  deriving DecidableEq, Repr

/-- **§ 510 Abs 1 Satz 6:** Das Revisionsgericht kann das Urteil überdies aufheben und die Sache zur neuerlichen Entscheidung an das Berufungsgericht zurückverweisen, wenn sich bei einer Revision aus der Lösung einer erheblichen Rechtsfrage zur abschließenden Entscheidung die Notwendigkeit näherer Prüfung einzelner Anspruchsgrundlagen oder eingehender Berechnungen ergibt: Befugnis (`besteht`) beim Anspruch, wenn die Rechtsfrage gelöst ist und die Prüfung oder Berechnung notwendig ist; nach der Rechtsprechung (OGH RS0124588, RS0114942, RS0117056) auch bei der Kostenentscheidung und im Unterhaltsverfahren, wenn eingehende Berechnungen notwendig sind (die Rechtssätze nennen keine erhebliche Rechtsfrage); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist. Nach dem Wortlaut regelt Satz 6 die beiden Fälle nicht.
    * @key p510/abs1/satz6 -/
def aufhebungWegenBerechnungen510 (l : Lesart) (g : Gegenstand510) (lage : Lage510) : Ausgang :=
  match g with
  | .anspruchBeiRevision =>
      Ausgang.ausWertung (Wertung.und lage.erheblicheRechtsfrageGeloest lage.naeherePruefungOderBerechnungNotwendig)
  | .kostenentscheidungNachAenderungDerHauptsache =>
      if l = .rechtsprechung then Ausgang.ausWertung lage.naeherePruefungOderBerechnungNotwendig else .nichtGeregelt
  | .unterhaltsverfahrenNachAussStrG =>
      if l = .rechtsprechung then Ausgang.ausWertung lage.naeherePruefungOderBerechnungNotwendig else .nichtGeregelt

/-- **§ 510 Abs 1 Satz 1:** Das Revisionsgericht hat in der Regel in der Sache selbst zu entscheiden: `besteht`, wenn kein Grund der Satz 2 bis 6 vorliegt (alle `nein`); liegt einer vor, regelt Satz 1 nichts (‚nicht geregelt‘); `offen`, wenn es offen ist. Der Satz 6 zählt als Ausnahme nur beim Anspruch bei einer Revision (Wortlaut).
    * @key p510/abs1/satz1 -/
def sachentscheidung510 (lage : Lage510) : Ausgang :=
  Ausgang.ausWertung
    (Wertung.nicht
      (Wertung.oder
        (Wertung.und (Wertung.oder lage.nichtigkeitNach477Z4Z5 lage.aufhebungNach503Z2) lage.neueVerhandlungNotwendig)
        (Wertung.oder (Wertung.und lage.aufhebungNach503Z2 lage.verhandlungErsterInstanzOffenbarNotwendig)
          (Wertung.und lage.erheblicheRechtsfrageGeloest lage.naeherePruefungOderBerechnungNotwendig))))

/-- **§ 510 Abs 2 Satz 1 und 2:** Findet das Revisionsgericht das Urteil oder Verfahren wegen einer schon in erster Instanz unterlaufenen, von Amts wegen wahrzunehmenden Nichtigkeit aufzuheben, hat die Zurückverweisung der Sache an die erste Instanz zu erfolgen (§ 478 Abs 2 und 3): `besteht` (Pflicht), wenn die Nichtigkeit vorliegt (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist. Steht dem Hindernis eine noch bindende Entscheidung entgegen, gilt nach OGH RS0035572 die Einschränkung. Alter: Der Rechtssatz beruht nur auf Entscheidungen aus den Jahren 1955 und 1956 (Prä290/55, 1Ob156/56, 3Ob443/56); ob er in der heutigen Fassung des § 510 gilt, ist nicht geprüft. Die Eingabe `rechtssatzGiltHeute` führt diese Lesart ohne Voreinstellung: Bei bindender Entscheidung ist die Zurückverweisung `ausgeschlossen` (`ja`), folgt dem Wortlaut (`nein`) oder ist `offen`, wo der Wortlaut sie anordnen würde (`offen`); ohne bindende Entscheidung gilt der Wortlaut.
    * @key p510/abs2/satz1
    * @key p510/abs2/satz2 -/
def zurueckverweisungBeiNichtigkeit510 (bindendeEntscheidungSteht : Bool) (nichtigkeitSchonInErsterInstanz rechtssatzGiltHeute : Wertung) :
    Ausgang :=
  let wortlaut := Ausgang.ausWertung nichtigkeitSchonInErsterInstanz
  if bindendeEntscheidungSteht then
    match rechtssatzGiltHeute with
    | .ja => .ausgeschlossen
    | .nein => wortlaut
    | .offen => if wortlaut = .besteht then .offen else wortlaut
  else wortlaut

/-- Die Erledigungen, für die der Umfang der Begründung geregelt ist (§ 510 Abs 3). -/
inductive Erledigung510 where
  /-- Das Urteil des Berufungsgerichts wird bestätigt und seine Begründung für zutreffend erachtet (Satz 2). -/
  | bestaetigungMitZutreffenderBegruendung
  /-- Eine geltend gemachte Mangelhaftigkeit oder Aktenwidrigkeit (§ 503 Z 2 und 3) liegt nicht vor (Satz 3). -/
  | verneinungVonMangelhaftigkeitOderAktenwidrigkeit
  /-- Eine außerordentliche Revision wird zurückgewiesen (Satz 3). -/
  | zurueckweisungAusserordentlicheRevision
  /-- Eine ordentliche Revision wird mangels erheblicher Rechtsfrage zurückgewiesen (Satz 4). -/
  | zurueckweisungOrdentlicheRevisionOhneRechtsfrage
  /-- Ein Rekurs gegen einen Aufhebungsbeschluss nach § 519 Abs 2 wird mangels erheblicher Rechtsfrage zurückgewiesen (RS0043691). -/
  | zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage
  /-- Eine andere Entscheidung. -/
  | sonstigeEntscheidung
  deriving DecidableEq, Repr

/-- Wie weit die Begründung der Entscheidung entfallen oder beschränkt sein darf. -/
inductive Begruendung510 where
  /-- Die Entscheidung bedarf keiner Begründung. -/
  | keineBegruendungNoetig
  /-- Der Hinweis auf die Richtigkeit der Begründung des Berufungsgerichts reicht aus. -/
  | hinweisAufBerufungsgerichtGenuegt
  /-- Die Begründung darf sich auf die Ausführung der Zurückweisungsgründe beschränken. -/
  | nurZurueckweisungsgruende
  /-- Die Wiedergabe des Parteivorbringens und der Entscheidungsgrundlagen darf auf das Verständnis der Rechtsausführungen beschränkt werden. -/
  | wiedergabeBeschraenkbar
  deriving DecidableEq, Repr

/-- **§ 510 Abs 3 Satz 1 bis 4:** Die Ausfertigung darf die Wiedergabe des Parteivorbringens und der tatsächlichen Entscheidungsgrundlagen auf das zum Verständnis der Rechtsausführungen Erforderliche beschränken (Satz 1, jede Entscheidung); bei Bestätigung mit zutreffender Begründung reicht der Hinweis auf deren Richtigkeit (Satz 2); die Verneinung von Mangelhaftigkeit oder Aktenwidrigkeit und die Zurückweisung einer außerordentlichen Revision bedürfen keiner Begründung (Satz 3); die Zurückweisung einer ordentlichen Revision mangels erheblicher Rechtsfrage kann sich auf die Ausführung der Zurückweisungsgründe beschränken (Satz 4), nach der Rechtsprechung (OGH RS0043691) auch die Zurückweisung eines Rekurses gegen den Aufhebungsbeschluss nach § 519 Abs 2 (Größenschluss); nach dem Wortlaut gilt für ihn nur Satz 1.
    * @key p510/abs3/satz1
    * @key p510/abs3/satz2
    * @key p510/abs3/satz3
    * @key p510/abs3/satz4 -/
def begruendung510 (l : Lesart) : Erledigung510 → Begruendung510
  | .bestaetigungMitZutreffenderBegruendung => .hinweisAufBerufungsgerichtGenuegt
  | .verneinungVonMangelhaftigkeitOderAktenwidrigkeit => .keineBegruendungNoetig
  | .zurueckweisungAusserordentlicheRevision => .keineBegruendungNoetig
  | .zurueckweisungOrdentlicheRevisionOhneRechtsfrage => .nurZurueckweisungsgruende
  | .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage =>
      match l with
      | .wortlaut => .wiedergabeBeschraenkbar
      | .rechtsprechung => .nurZurueckweisungsgruende
  | .sonstigeEntscheidung => .wiedergabeBeschraenkbar

/-! ## Bindung an die rechtliche Beurteilung (§ 511) -/

/-- Wer an die Rechtsansicht eines Aufhebungsbeschlusses oder einer anderen Entscheidung gebunden sein könnte. -/
inductive Adressat511 where
  /-- Das Gericht, an das die Sache zurückverwiesen wurde (Wortlaut). -/
  | zurueckverwiesenesGericht
  /-- Der Oberste Gerichtshof im späteren Revisionsverfahren, an seine eigene Rechtsansicht aus einem Aufhebungsbeschluss (RS0007010). -/
  | revisionsgerichtImSpaeterenRevisionsverfahren
  /-- Die dritte Instanz, bei einem unbekämpften Aufhebungsbeschluss der zweiten Instanz (RS0042168). -/
  | dritteInstanzBeiUnbekaempftemAufhebungsbeschluss
  /-- Der Oberste Gerichtshof, an die bei einer einstweiligen Verfügung in derselben Sache geäußerte Rechtsansicht (RS0043717). -/
  | revisionsgerichtBeiEinstweiligerVerfuegung
  deriving DecidableEq, Repr

/-- **§ 511 Abs 1:** Das Gericht, an das die Sache zurückverwiesen wurde, ist bei der weiteren Verhandlung und Entscheidung an die rechtliche Beurteilung gebunden, die das Revisionsgericht seinem aufhebenden Beschluss zugrunde gelegt hat: nach dem Wortlaut `besteht` die Bindung dieses Gerichts, für die übrigen Adressaten ist nichts geregelt. Nach der Rechtsprechung besteht die Bindung (auch des Obersten Gerichtshofs im späteren Verfahren, RS0007010) nur, soweit die Ausführungen für die Aufhebung maßgebend waren (RS0110248) und Sachverhalt und Rechtslage gleich geblieben sind (RS0043723, RS0043752): `ja` ⇒ `besteht`, `nein` ⇒ `ausgeschlossen`, `offen` ⇒ `offen`; die dritte Instanz bei einem unbekämpften Aufhebungsbeschluss der zweiten Instanz (RS0042168) und der Oberste Gerichtshof bei der Rechtsansicht aus einer einstweiligen Verfügung (RS0043717) sind nicht gebunden (`ausgeschlossen`).
    * @key p511/abs1 -/
def bindungNach511 (l : Lesart) (a : Adressat511) (massgebendFuerDieAufhebung aenderungDesSachverhalts : Wertung) : Ausgang :=
  match l, a with
  | .wortlaut, .zurueckverwiesenesGericht => .besteht
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .zurueckverwiesenesGericht => befugnis (Wertung.und massgebendFuerDieAufhebung (Wertung.nicht aenderungDesSachverhalts))
  | .rechtsprechung, .revisionsgerichtImSpaeterenRevisionsverfahren =>
      befugnis (Wertung.und massgebendFuerDieAufhebung (Wertung.nicht aenderungDesSachverhalts))
  | .rechtsprechung, .dritteInstanzBeiUnbekaempftemAufhebungsbeschluss => .ausgeschlossen
  | .rechtsprechung, .revisionsgerichtBeiEinstweiligerVerfuegung => .ausgeschlossen

/-- **§ 511 Abs 2:** Zum Zweck der Aufnahme des Verfahrens beim Berufungsgericht oder beim Gericht erster Instanz haben diese die Tagsatzung zur mündlichen Verhandlung von Amts wegen anzuberaumen: `besteht`, wenn die Sache zurückverwiesen wurde; sonst regelt Abs 2 nichts.
    * @key p511/abs2 -/
def tagsatzungVonAmtsWegen511 (sacheZurueckverwiesen : Bool) : Ausgang :=
  if sacheZurueckverwiesen then .besteht else .nichtGeregelt

/-- Ein Verstoß gegen die überbundene Rechtsansicht ist eine erhebliche Rechtsfrage im Sinn des § 502 Abs 1 (OGH RS0042737): `besteht`, wenn die angefochtene Entscheidung von einer solchen Abweichung abhängt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 511 Abs 1 (Verbindung zu `Revisionszulaessigkeit502`). -/
def verstossGegenBindungErheblicheRechtsfrage (entscheidungHaengtVonDerAbweichungAb : Bool) : Ausgang :=
  if entscheidungHaengtVonDerAbweichungAb then .besteht else .nichtGeregelt

/-! ## Mutwillensstrafe (§ 512) -/

/-- **§ 512:** Findet das Revisionsgericht, dass die Revision mutwillig oder nur zur Verzögerung der Sache angebracht wurde, ist gegen den Revisionswerber auf eine Mutwillensstrafe zu erkennen: `besteht` (Pflicht), wenn eines der beiden Merkmale vorliegt (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn beides offen ist. Die Höhe begrenzt § 220 Abs 1 (`mutwillensstrafeBetragZulaessig`).
    * @key p512/t1 -/
def mutwillensstrafeZuVerhaengen (mutwillig nurZurVerzoegerung : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder mutwillig nurZurVerzoegerung)

/-- Die Höhe der Mutwillensstrafe: bis 4 000 Euro (`Strafen220.mutwillensstrafeZulaessig`).
    * @key p512/t1 -/
def mutwillensstrafeBetragZulaessig (betragCent : Nat) : Ausgang :=
  AustrianLawLean.ZPO.Strafen220.mutwillensstrafeZulaessig betragCent

/-- Die Parteien können die Verhängung einer Mutwillensstrafe nicht beantragen (OGH RS0043756). Alter: Der Rechtssatz beruht nur auf Entscheidungen aus den Jahren 1957 bis 1967 (2Ob346/57, 5Ob207/66, 5Ob222/67); ob er heute gilt, ist nicht geprüft. Die Eingabe `rechtssatzGiltHeute` führt diese Lesart ohne Voreinstellung: Ein Antrag der Partei begründet keinen Anspruch (`ausgeschlossen`, `ja`), ‚nicht geregelt‘ (`nein`) oder `offen`; die Verhängung von Amts wegen regelt der Rechtssatz nicht (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 512. -/
def parteiantragAufMutwillensstrafe (vonPartei : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if vonPartei then ausschlussWenn rechtssatzGiltHeute else .nichtGeregelt

/-- Eine nach §§ 512, 528 Abs 2 verhängte Mutwillensstrafe kann der Oberste Gerichtshof nicht im Gnadenweg erlassen (OGH RS0043755): `ausgeschlossen`, wenn der Erlass vom Obersten Gerichtshof ausgeht und es um eine solche Strafe geht; sonst ‚nicht geregelt‘ (zu den Ordnungsstrafen siehe `Strafen220.gnadenweiserErlass`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 512. -/
def erlassImGnadenweg512 (durchOberstenGerichtshof mutwillensstrafeNach512Oder528Abs2 : Bool) : Ausgang :=
  if durchOberstenGerichtshof && mutwillensstrafeNach512Oder528Abs2 then .ausgeschlossen else .nichtGeregelt

/-! ## Verweisung auf die Berufungsvorschriften (§ 513) -/

/-- **§ 513:** Soweit sich nicht aus den Bestimmungen dieses Abschnitts Abweichungen ergeben, sind die Vorschriften über die Berufung auch auf die Revision anzuwenden: `besteht`, wenn keine Abweichung besteht (`nein`); besteht eine (`ja`), ist die Anwendung für diesen Punkt `ausgeschlossen`; `offen`, wenn es offen ist.
    * @key p513/t1 -/
def berufungsvorschriftenAnwendbar513 (abweichungImAbschnitt : Wertung) : Ausgang :=
  befugnis (Wertung.nicht abweichungImAbschnitt)

/-- Die Zurückziehung der Revision nach den Grundsätzen für die Zurücknahme der Berufung (OGH RS0118330): Sie ist eine Prozesshandlung und muss dem Gericht gegenüber ausdrücklich erklärt werden (RS0042041, notwendig: sonst `ausgeschlossen`); nach Entscheidung und Abgabe des Aktes an die Kanzlei (Hinausgabe der Entscheidung) ist sie nicht mehr zulässig und gegenstandslos (RS0104364, RS0042029: `ausgeschlossen`); sonst folgt aus beidem allein nichts (‚nicht geregelt‘). Alter: RS0042029 beruht auf Entscheidungen aus den Jahren 1954 bis 2001, RS0042041 auf solchen von 1958 bis 1983, RS0104364 auf solchen von 1996 bis 2001; ob sie in der heutigen Fassung gelten, ist nicht geprüft.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 513 (mit § 484). -/
def zurueckziehungDerRevision (ausdruecklichErklaert entscheidungHinausgegeben : Bool) : Ausgang :=
  if entscheidungHinausgegeben then .ausgeschlossen
  else if ausdruecklichErklaert then .nichtGeregelt
  else .ausgeschlossen

/-- Der Kostenersatz nach der Zurückziehung der Revision braucht einen fristgebundenen Antrag des Gegners (OGH RS0135434): ohne rechtzeitigen Antrag (`nein`) ist er `ausgeschlossen` (nicht von Amts wegen); mit Antrag folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 513 (mit § 484 Abs 3). -/
def kostenersatzNachZurueckziehung (antragRechtzeitigGestellt : Wertung) : Ausgang :=
  AustrianLawLean.ZPO.Revisionszulaessigkeit502.notwendigeBedingung antragRechtzeitigGestellt

/-! ## Sätze -/

/-- Beispiele zum Antrag: im Bereich über 5 000 bis 30 000 Euro (500 000 bis 3 000 000 Cent) nach dem Ausspruch ‚nicht zulässig‘ möglich, an den Grenzen und ohne den Ausspruch nicht geregelt; in Abs-5-Streitigkeiten (Arbeitsrecht) nicht; familienrechtlich (Abs 4) bis 30 000 Euro; bei offener Streitigkeit offen. -/
theorem antrag508_beispiele :
    antragNach508Moeglich true 500001 keineAusnahme .ja = .besteht ∧
    antragNach508Moeglich true 500000 keineAusnahme .ja = .nichtGeregelt ∧
    antragNach508Moeglich true 3000000 keineAusnahme .ja = .besteht ∧
    antragNach508Moeglich true 3000001 keineAusnahme .ja = .nichtGeregelt ∧
    antragNach508Moeglich false 600000 keineAusnahme .ja = .nichtGeregelt ∧
    antragNach508Moeglich true 600000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } .ja = .nichtGeregelt ∧
    antragNach508Moeglich true 600000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .offen } .ja = .offen ∧
    antragNach508Moeglich true 100 { keineAusnahme with familienrechtlichZ1Z2 := .ja } .ja = .besteht ∧
    antragNach508Moeglich true 3000001 { keineAusnahme with familienrechtlichZ1Z2 := .ja } .ja = .nichtGeregelt := by decide

theorem antragsschriftsatz508_beispiele :
    antragsschriftsatzErfuellt .ja .ja = .besteht ∧ antragsschriftsatzErfuellt .nein .ja = .ausgeschlossen ∧
    antragsschriftsatzErfuellt .ja .nein = .ausgeschlossen ∧ antragsschriftsatzErfuellt .ja .offen = .offen ∧
    antragsschriftsatzErfuellt .offen .nein = .ausgeschlossen := by decide

/-- Zustellung des Berufungserkenntnisses am 27. 11. 2026: vier Wochen enden am Freitag, 25. 12. (Feiertag); der 26. 12. ist Feiertag und Samstag, der 27. 12. ein Sonntag: Die Frist endet am Montag, 28. 12. 2026. Mit Verfahrenshilfe (abgewiesener Antrag am 1. 12., Beschluss rechtskräftig am 2. 12.) endet sie am 30. 12.; außerhalb des Prozessgerichts erster Instanz ist die Rechtzeitigkeit nicht geregelt. -/
theorem antragsfrist508_beispiele :
    antragsfristEnde508 kalender2026 .ohneHemmung (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    antragRechtzeitig508 kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner false true = .besteht ∧
    antragRechtzeitig508 kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 29) .keiner false true = .ausgeschlossen ∧
    antragRechtzeitig508 kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner false false = .nichtGeregelt ∧
    antragRechtzeitig508 kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) false true = .besteht ∧
    antragRechtzeitig508 kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltUnentschieden (tagNr 2026 12 1)) false true = .offen := by decide

/-- Hemmung nach § 222 (Revisionsverfahren): Zustellung des Berufungserkenntnisses am 1. Juli 2026: im gewöhnlichen Verfahren Ende 1. September 2026,
    gegen ein Versäumungs- oder Anerkenntnisurteil 29. Juli; Zustellung am 27. November 2026: Ende 8. Jänner 2027. -/
theorem antragsfrist508_hemmung222 :
    antragsfristEnde508 kalender2026 .gewoehnlich (tagNr 2026 7 1) = tagNr 2026 9 1 ∧
    antragsfristEnde508 kalender2026 ⟨.sonstige, true⟩ (tagNr 2026 7 1) = tagNr 2026 7 29 ∧
    antragRechtzeitig508 kalender2026 .gewoehnlich (tagNr 2026 11 27) (tagNr 2027 1 8) .keiner false true = .besteht ∧
    antragRechtzeitig508 kalender2026 .gewoehnlich (tagNr 2026 11 27) (tagNr 2027 1 9) .keiner false true = .ausgeschlossen := by
  decide

/-- Die Frist des Antrags rechnet wie die Revisionsfrist (beide vier Wochen). -/
theorem antragsfrist_wie_revisionsfrist (k : Fristkalender) (l : Notfristlage) (z : Tag) :
    antragsfristEnde508 k l z = revisionsfristEnde k l z := rfl

/-- Die Frist kann nicht verlängert werden: Eine gewährte Verlängerung ändert das Ergebnis nicht. -/
theorem antrag_verlaengerung_unerheblich (k : Fristkalender) (l : Notfristlage) (z e : Tag) (a : Antrag464) (o : Bool) :
    antragRechtzeitig508 k l z e a true o = antragRechtzeitig508 k l z e a false o := rfl

/-- Der Antrag kann wie die Revision nicht durch eine Protokollerklärung ersetzt werden. -/
theorem antrag_protokoll_wie_revision (b : Bool) :
    antragErsetzbarDurchProtokoll b = ersatzDurchProtokollErklaerung b := rfl

theorem beschluss508_beispiele :
    abaenderungDesAusspruchs .ja = .besteht ∧ abaenderungDesAusspruchs .nein = .nichtGeregelt ∧ abaenderungDesAusspruchs .offen = .offen ∧
    zurueckweisungDesAntrags .nein = .besteht ∧ zurueckweisungDesAntrags .ja = .nichtGeregelt ∧ zurueckweisungDesAntrags .offen = .offen ∧
    begruendungspflicht508 .abaenderung = .besteht ∧ begruendungspflicht508 .zurueckweisung = .ausgeschlossen := by decide

/-- Abänderung und Zurückweisung knüpfen an dieselbe Wertung und können nie beide zugleich geboten sein. -/
theorem abs3_abs4_schliessen_sich_aus (w : Wertung) :
    ¬ (abaenderungDesAusspruchs w = .besteht ∧ zurueckweisungDesAntrags w = .besteht) := by
  cases w <;> decide

theorem zurueckweisung_unzulaessig508_beispiele :
    zurueckweisungUnzulaessigenAntrags508 .ja = .besteht ∧ zurueckweisungUnzulaessigenAntrags508 .nein = .nichtGeregelt ∧
    zurueckweisungUnzulaessigenAntrags508 .offen = .offen := by decide

/-- Wortlaut und Rechtsprechung: Nach dem Wortlaut ist jedes Rechtsmittel gegen die Zurückweisung ausgeschlossen, nach der Rechtsprechung nicht bei Zurückweisung wegen der Wertgrenze; die Zurückweisung nach Prüfung der Rechtsfragen bleibt in beiden unanfechtbar. -/
theorem rechtsmittel508_lesarten :
    (∀ g, rechtsmittelGegenBeschluss508 .wortlaut g = .ausgeschlossen) ∧
    rechtsmittelGegenBeschluss508 .rechtsprechung .wertgrenzeNichtErreicht = .besteht ∧
    rechtsmittelGegenBeschluss508 .rechtsprechung .abs2aNichtAnwendbarBeimRevisionsrekurs = .besteht ∧
    rechtsmittelGegenBeschluss508 .rechtsprechung .rechtsfragenGeprueftNichtStichhaltig = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss508 .rechtsprechung .sonstigerGrund = .offen ∧
    rechtsmittelGegenBeschluss508 .wortlaut .wertgrenzeNichtErreicht ≠ rechtsmittelGegenBeschluss508 .rechtsprechung .wertgrenzeNichtErreicht := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | (intro g; cases g <;> rfl) | decide

theorem mitteilung508_beispiele :
    zustellungUndMitteilung508 true = .besteht ∧ zustellungUndMitteilung508 false = .nichtGeregelt ∧
    beantwortungVorMitteilungNotwendig508 true true = .ausgeschlossen ∧ beantwortungVorMitteilungNotwendig508 true false = .nichtGeregelt ∧
    beantwortungVorMitteilungNotwendig508 false true = .nichtGeregelt ∧
    verstaendigungDesErstgerichts508 true = .besteht ∧ verstaendigungDesErstgerichts508 false = .nichtGeregelt := by decide

theorem bindung508a_beispiele :
    bindungAnAusspruch508a true = .ausgeschlossen ∧ bindungAnAusspruch508a false = .nichtGeregelt ∧
    bindungAnBewertung508a true = .besteht ∧ bindungAnBewertung508a false = .nichtGeregelt := by decide

theorem mitteilung508a_beispiele :
    mitteilungFreistehenDerBeantwortung508a true .nein = .besteht ∧
    mitteilungFreistehenDerBeantwortung508a true .ja = .nichtGeregelt ∧
    mitteilungFreistehenDerBeantwortung508a true .offen = .offen ∧
    mitteilungFreistehenDerBeantwortung508a false .nein = .nichtGeregelt := by decide

/-- Wortlaut und Rechtsprechung: Bei Verwerfung ist die vorzeitige Beantwortung nach beiden nicht notwendig; bei Zurückweisung aus anderem Grund nur nach der Rechtsprechung. Ohne vorzeitige Beantwortung regelt Satz 2 nichts. -/
theorem beantwortung508a_lesarten :
    beantwortungVorMitteilungNotwendig508a .wortlaut true .revisionVerworfen = .ausgeschlossen ∧
    beantwortungVorMitteilungNotwendig508a .rechtsprechung true .revisionVerworfen = .ausgeschlossen ∧
    beantwortungVorMitteilungNotwendig508a .wortlaut true .zurueckgewiesenAusAnderemGrund = .nichtGeregelt ∧
    beantwortungVorMitteilungNotwendig508a .rechtsprechung true .zurueckgewiesenAusAnderemGrund = .ausgeschlossen ∧
    beantwortungVorMitteilungNotwendig508a .rechtsprechung true .sachlichErledigt = .nichtGeregelt ∧
    beantwortungVorMitteilungNotwendig508a .rechtsprechung false .revisionVerworfen = .nichtGeregelt := by decide

theorem verstaendigung508a_beispiele :
    verstaendigungNach508a true = .besteht ∧ verstaendigungNach508a false = .nichtGeregelt ∧
    aktenvorlageDurchBerufungsgericht true = .besteht ∧ aktenvorlageDurchBerufungsgericht false = .nichtGeregelt := by decide

theorem verfahren509_beispiele :
    entscheidungOhneVerhandlung509 false = .besteht ∧ entscheidungOhneVerhandlung509 true = .nichtGeregelt := by decide

theorem verhandlung509_beispiele :
    verhandlungAnordenbar509 .ja = .besteht ∧ verhandlungAnordenbar509 .nein = .nichtGeregelt ∧ verhandlungAnordenbar509 .offen = .offen ∧
    berufungsvorschriftenFuerVerhandlung509 true = .besteht ∧ berufungsvorschriftenFuerVerhandlung509 false = .nichtGeregelt := by decide

theorem erhebung509_beispiele :
    erhebungDurchErsuchtenRichter509 .ja = .besteht ∧ erhebungDurchErsuchtenRichter509 .nein = .nichtGeregelt ∧
    erhebungDurchErsuchtenRichter509 .offen = .offen ∧
    parteienZuzuziehen509 true = .besteht ∧ parteienZuzuziehen509 false = .nichtGeregelt := by decide

/-- Eine Lage ohne Grund zur Zurückverweisung (Muster für die Beispiele, keine Voreinstellung der Eingabe). -/
def keinGrund510 : Lage510 := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩

theorem sachentscheidung510_beispiele :
    sachentscheidung510 keinGrund510 = .besteht ∧
    sachentscheidung510 { keinGrund510 with aufhebungNach503Z2 := .ja, neueVerhandlungNotwendig := .ja } = .nichtGeregelt ∧
    zurueckverweisungAnBerufungsgericht510 keinGrund510 = .nichtGeregelt ∧
    zurueckverweisungAnBerufungsgericht510 { keinGrund510 with aufhebungNach503Z2 := .ja, neueVerhandlungNotwendig := .ja } = .besteht ∧
    zurueckverweisungAnBerufungsgericht510 { keinGrund510 with nichtigkeitNach477Z4Z5 := .ja, neueVerhandlungNotwendig := .ja } = .besteht ∧
    zurueckverweisungAnBerufungsgericht510 { keinGrund510 with nichtigkeitNach477Z4Z5 := .ja } = .nichtGeregelt ∧
    zurueckverweisungAnBerufungsgericht510 { keinGrund510 with aufhebungNach503Z2 := .ja, neueVerhandlungNotwendig := .offen } = .offen ∧
    zurueckverweisungAnErsteInstanz510 { keinGrund510 with aufhebungNach503Z2 := .ja, verhandlungErsterInstanzOffenbarNotwendig := .ja } = .besteht ∧
    zurueckverweisungAnErsteInstanz510 { keinGrund510 with verhandlungErsterInstanzOffenbarNotwendig := .ja } = .nichtGeregelt ∧
    sachentscheidung510 { keinGrund510 with erheblicheRechtsfrageGeloest := .ja, naeherePruefungOderBerechnungNotwendig := .ja } = .nichtGeregelt ∧
    sachentscheidung510 { keinGrund510 with neueVerhandlungNotwendig := .ja } = .besteht := by decide

/-- Die Zurückverweisung an die erste Instanz kommt nur beim Grund des § 503 Z 2 in Betracht: Ohne ihn ist Satz 5 nicht erfüllt, auch wenn offenbar eine Verhandlung in erster Instanz nötig wäre. -/
theorem erste_instanz_nur_bei_z2 (l : Lage510) (h : l.aufhebungNach503Z2 = .nein) :
    zurueckverweisungAnErsteInstanz510 l = .nichtGeregelt := by
  simp [zurueckverweisungAnErsteInstanz510, h, Wertung.und, Ausgang.ausWertung]

/-- Wortlaut und Rechtsprechung: Beim Anspruch nach dem Wortlaut braucht die Aufhebung die erhebliche Rechtsfrage und die Berechnung; bei der Kostenentscheidung und im Unterhaltsverfahren trägt nach der Rechtsprechung schon die Berechnung. -/
theorem berechnungen510_lesarten :
    aufhebungWegenBerechnungen510 .wortlaut .anspruchBeiRevision { keinGrund510 with erheblicheRechtsfrageGeloest := .ja, naeherePruefungOderBerechnungNotwendig := .ja } = .besteht ∧
    aufhebungWegenBerechnungen510 .wortlaut .anspruchBeiRevision { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .nichtGeregelt ∧
    aufhebungWegenBerechnungen510 .wortlaut .kostenentscheidungNachAenderungDerHauptsache { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .nichtGeregelt ∧
    aufhebungWegenBerechnungen510 .rechtsprechung .kostenentscheidungNachAenderungDerHauptsache { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .besteht ∧
    aufhebungWegenBerechnungen510 .rechtsprechung .unterhaltsverfahrenNachAussStrG { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .besteht ∧
    aufhebungWegenBerechnungen510 .rechtsprechung .unterhaltsverfahrenNachAussStrG { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .offen } = .offen ∧
    aufhebungWegenBerechnungen510 .rechtsprechung .anspruchBeiRevision { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .nichtGeregelt := by decide

/-- Wortlaut und Rechtsprechung: Bei einer bindenden Entscheidung über das Hindernis entfällt die Zurückverweisung nach Abs 2; sonst folgt sie der Nichtigkeit. -/
theorem nichtigkeit510_bindende_entscheidung :
    zurueckverweisungBeiNichtigkeit510 false .ja .ja = .besteht ∧
    zurueckverweisungBeiNichtigkeit510 false .ja .nein = .besteht ∧
    zurueckverweisungBeiNichtigkeit510 false .nein .ja = .nichtGeregelt ∧
    zurueckverweisungBeiNichtigkeit510 false .offen .nein = .offen ∧
    zurueckverweisungBeiNichtigkeit510 true .ja .ja = .ausgeschlossen ∧
    zurueckverweisungBeiNichtigkeit510 true .offen .ja = .ausgeschlossen ∧
    zurueckverweisungBeiNichtigkeit510 true .nein .ja = .ausgeschlossen := by decide

/-- Die Lesarten zu RS0035572 (Entscheidungen von 1955 und 1956) unterscheiden sich bei einer bindenden Entscheidung über das Hindernis: Gilt der Rechtssatz noch (`ja`), ist die Zurückverweisung ausgeschlossen; gilt er nicht (`nein`), folgt sie dem Wortlaut (hier `besteht`); unentschieden bleibt sie offen. Ohne Nichtigkeit regelt der Wortlaut nichts, die offene Lesart ändert daran nichts. -/
theorem zurueckverweisung510_lesarten :
    zurueckverweisungBeiNichtigkeit510 true .ja .ja = .ausgeschlossen ∧
    zurueckverweisungBeiNichtigkeit510 true .ja .nein = .besteht ∧
    zurueckverweisungBeiNichtigkeit510 true .ja .offen = .offen ∧
    zurueckverweisungBeiNichtigkeit510 true .nein .offen = .nichtGeregelt ∧
    zurueckverweisungBeiNichtigkeit510 true .nein .nein = .nichtGeregelt := by decide

theorem begruendung510_beispiele :
    begruendung510 .wortlaut .bestaetigungMitZutreffenderBegruendung = .hinweisAufBerufungsgerichtGenuegt ∧
    begruendung510 .wortlaut .verneinungVonMangelhaftigkeitOderAktenwidrigkeit = .keineBegruendungNoetig ∧
    begruendung510 .wortlaut .zurueckweisungAusserordentlicheRevision = .keineBegruendungNoetig ∧
    begruendung510 .wortlaut .zurueckweisungOrdentlicheRevisionOhneRechtsfrage = .nurZurueckweisungsgruende ∧
    begruendung510 .wortlaut .sonstigeEntscheidung = .wiedergabeBeschraenkbar := by decide

/-- Wortlaut und Rechtsprechung: Der Rekurs gegen den Aufhebungsbeschluss ohne erhebliche Rechtsfrage fällt erst nach der Rechtsprechung unter Satz 4. -/
theorem begruendung510_lesarten :
    begruendung510 .wortlaut .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage = .wiedergabeBeschraenkbar ∧
    begruendung510 .rechtsprechung .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage = .nurZurueckweisungsgruende ∧
    (∀ e, e ≠ .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage → begruendung510 .wortlaut e = begruendung510 .rechtsprechung e) := by
  refine ⟨by decide, by decide, ?_⟩
  intro e h
  cases e <;> first | rfl | exact absurd rfl h

/-- Das Gericht, an das zurückverwiesen wurde, ist nach dem Wortlaut stets gebunden; nach der Rechtsprechung nur bei Maßgeblichkeit und gleichem Sachverhalt; die übrigen Adressaten regelt der Wortlaut nicht. -/
theorem bindung511_lesarten :
    bindungNach511 .wortlaut .zurueckverwiesenesGericht .nein .ja = .besteht ∧
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht .nein .ja = .ausgeschlossen ∧
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht .ja .nein = .besteht ∧
    bindungNach511 .wortlaut .revisionsgerichtImSpaeterenRevisionsverfahren .ja .nein = .nichtGeregelt ∧
    bindungNach511 .rechtsprechung .revisionsgerichtImSpaeterenRevisionsverfahren .ja .nein = .besteht ∧
    bindungNach511 .wortlaut .dritteInstanzBeiUnbekaempftemAufhebungsbeschluss .ja .nein = .nichtGeregelt ∧
    bindungNach511 .rechtsprechung .dritteInstanzBeiUnbekaempftemAufhebungsbeschluss .ja .nein = .ausgeschlossen ∧
    bindungNach511 .wortlaut .revisionsgerichtBeiEinstweiligerVerfuegung .ja .nein = .nichtGeregelt ∧
    bindungNach511 .rechtsprechung .revisionsgerichtBeiEinstweiligerVerfuegung .ja .nein = .ausgeschlossen := by decide

theorem bindung511_beispiele :
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht .offen .nein = .offen ∧
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht .ja .offen = .offen ∧
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht .offen .ja = .ausgeschlossen := by decide

/-- Für das Gericht, an das zurückverwiesen wurde, und für den Obersten Gerichtshof im späteren Verfahren gilt nach der Rechtsprechung dieselbe Rechnung. -/
theorem bindung511_gleich_bei_wegfall (m a : Wertung) :
    bindungNach511 .rechtsprechung .zurueckverwiesenesGericht m a =
      bindungNach511 .rechtsprechung .revisionsgerichtImSpaeterenRevisionsverfahren m a := rfl

theorem tagsatzung511_beispiele :
    tagsatzungVonAmtsWegen511 true = .besteht ∧ tagsatzungVonAmtsWegen511 false = .nichtGeregelt := by decide

theorem verstoss511_beispiele :
    verstossGegenBindungErheblicheRechtsfrage true = .besteht ∧ verstossGegenBindungErheblicheRechtsfrage false = .nichtGeregelt := by decide

/-- Die Mutwillensstrafe ist bei Mutwillen oder Verzögerung zu verhängen, höchstens 4 000 Euro (400 000 Cent). -/
theorem mutwillensstrafe512_beispiele :
    mutwillensstrafeZuVerhaengen .ja .nein = .besteht ∧ mutwillensstrafeZuVerhaengen .nein .ja = .besteht ∧
    mutwillensstrafeZuVerhaengen .nein .nein = .nichtGeregelt ∧ mutwillensstrafeZuVerhaengen .offen .nein = .offen ∧
    mutwillensstrafeZuVerhaengen .offen .ja = .besteht ∧
    mutwillensstrafeBetragZulaessig 400000 = .besteht ∧ mutwillensstrafeBetragZulaessig 400001 = .ausgeschlossen := by decide

theorem partei512_beispiele :
    parteiantragAufMutwillensstrafe true .ja = .ausgeschlossen ∧ parteiantragAufMutwillensstrafe true .nein = .nichtGeregelt ∧
    parteiantragAufMutwillensstrafe true .offen = .offen ∧ parteiantragAufMutwillensstrafe false .ja = .nichtGeregelt ∧
    parteiantragAufMutwillensstrafe false .nein = .nichtGeregelt ∧ parteiantragAufMutwillensstrafe false .offen = .nichtGeregelt := by decide

theorem gnade512_beispiele :
    erlassImGnadenweg512 true true = .ausgeschlossen ∧ erlassImGnadenweg512 true false = .nichtGeregelt ∧
    erlassImGnadenweg512 false true = .nichtGeregelt := by decide

theorem zurueckziehung513_beispiele :
    zurueckziehungDerRevision true false = .nichtGeregelt ∧ zurueckziehungDerRevision false false = .ausgeschlossen ∧
    zurueckziehungDerRevision true true = .ausgeschlossen ∧ zurueckziehungDerRevision false true = .ausgeschlossen := by decide

theorem kosten513_beispiele :
    kostenersatzNachZurueckziehung .nein = .ausgeschlossen ∧ kostenersatzNachZurueckziehung .ja = .nichtGeregelt ∧
    kostenersatzNachZurueckziehung .offen = .offen := by decide

theorem berufungsvorschriften513_beispiele :
    berufungsvorschriftenAnwendbar513 .nein = .besteht ∧ berufungsvorschriftenAnwendbar513 .ja = .ausgeschlossen ∧
    berufungsvorschriftenAnwendbar513 .offen = .offen := by decide

/-- Jeder einzelne Grund der Sätze 2 bis 6 nimmt die Sachentscheidung von Satz 1 aus; zwei Gründe zugleich ändern daran nichts. -/
theorem sachentscheidung510_einzelgruende :
    sachentscheidung510 { keinGrund510 with aufhebungNach503Z2 := .ja } = .besteht ∧
    sachentscheidung510 { keinGrund510 with verhandlungErsterInstanzOffenbarNotwendig := .ja } = .besteht ∧
    sachentscheidung510 { keinGrund510 with erheblicheRechtsfrageGeloest := .ja } = .besteht ∧
    sachentscheidung510 { keinGrund510 with naeherePruefungOderBerechnungNotwendig := .ja } = .besteht ∧
    sachentscheidung510 { keinGrund510 with aufhebungNach503Z2 := .ja, verhandlungErsterInstanzOffenbarNotwendig := .ja } = .nichtGeregelt ∧
    sachentscheidung510 { keinGrund510 with erheblicheRechtsfrageGeloest := .ja, naeherePruefungOderBerechnungNotwendig := .ja } = .nichtGeregelt := by decide

/-- Grenze des Abänderungsantrags in den Streitigkeiten des § 502 Abs 4: Bei genau 30 000 Euro besteht der Antrag auch dann, wenn zugleich eine Streitigkeit des Abs 5 vorliegt (die Gruppe nach § 502 Abs 3 entfällt dann). -/
theorem antrag508_grenze_abs4 :
    antragNach508Moeglich true 3000000 { keineAusnahme with familienrechtlichZ1Z2 := .ja, z4ArbeitsOderSozialrechtssache := .ja } .ja = .besteht ∧
    antragNach508Moeglich true 3000001 { keineAusnahme with familienrechtlichZ1Z2 := .ja, z4ArbeitsOderSozialrechtssache := .ja } .ja = .nichtGeregelt := by decide

/-- Die Lesarten des Verweises auf § 502 Abs 3 unterscheiden sich bei einer Streitigkeit des Abs 5 (Arbeitsrechtssache, 6 000 Euro): Schließt der Verweis Abs 5 aus (`ja`), ist beim Antrag nichts geregelt; sonst (`nein`) besteht er nach dem Betrag; unentschieden bleibt er offen. Ohne Streitigkeit des Abs 5 gibt es keinen Unterschied (die Lesart bleibt ohne Wirkung); eine Streitigkeit des Abs 4 bleibt von der Lesart unberührt. -/
theorem antrag508_lesarten_abs5 :
    antragNach508Moeglich true 600000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } .ja = .nichtGeregelt ∧
    antragNach508Moeglich true 600000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } .nein = .besteht ∧
    antragNach508Moeglich true 600000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } .offen = .offen ∧
    antragNach508Moeglich true 600000 keineAusnahme .ja = .besteht ∧ antragNach508Moeglich true 600000 keineAusnahme .nein = .besteht ∧
    antragNach508Moeglich true 600000 keineAusnahme .offen = .besteht ∧
    antragNach508Moeglich true 3000001 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } .nein = .nichtGeregelt ∧
    antragNach508Moeglich true 100 { keineAusnahme with familienrechtlichZ1Z2 := .ja } .nein = .besteht := by decide

end AustrianLawLean.ZPO.Revisionsverfahren508
