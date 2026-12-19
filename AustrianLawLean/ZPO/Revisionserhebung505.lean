import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Revision: Erhebung, Frist, Revisionsschrift, Vorprüfung, Beantwortung und Vorlage (§§ 505 bis 507b ZPO)

Das Modul erfasst die Erhebung der Revision beim Prozessgericht erster Instanz, die Revisionsfrist mit Verfahrenshilfe (§ 505 Abs 1 und 2), die Hemmung von Rechtskraft und Vollstreckbarkeit (Abs 3), die außerordentliche Revision (Abs 4), die Erfordernisse der Revisionsschrift (§ 506), die Vorprüfung durch das Erstgericht, Zustellung, Einwendungen und Beantwortung (§ 507), Frist, Beginn und Einbringungsort der Revisionsbeantwortung (§ 507a) und die Vorlage der Revision an Berufungs- und Revisionsgericht (§ 507b). Die Rechnung der Fristen folgt `Berufungsbeantwortung468` (vier Wochen = 28 Tage, `Bevollmaechtigte34.tagesfristEnde`, Verfahrenshilfe nach § 464 Abs 3 sinngemäß); die Zulässigkeit der Revision selbst steht in `Revisionszulaessigkeit502`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 505 (`NOR40106072`), § 506 (`NOR12039822`), § 507 (`NOR12039823`), § 507a (`NOR12039824`), § 507b (`NOR12039825`).

Zitate:
* **§ 505 ZPO:**
  * § 505 Abs 1 Satz 1: „Die Revision wird durch Überreichung eines Schriftsatzes (Revisionsschrift) bei dem Processgerichte erster Instanz erhoben.“
  * § 505 Abs 1 Satz 2: „Einer Anmeldung der Revision bedarf es nicht.“
  * § 505 Abs 2 Satz 1: „Die Revisionsfrist beträgt vier Wochen von der Zustellung des Berufungserkenntnisses an; sie kann nicht verlängert werden.“
  * § 505 Abs 2 Satz 2: „§ 464 Abs. 3 ist sinngemäß anzuwenden.“
  * § 505 Abs 3: „Durch die rechtzeitige Erhebung einer ordentlichen Revision oder eines Antrags nach § 508 Abs. 1 verbunden mit einer ordentlichen Revision wird der Eintritt der Rechtskraft und Vollstreckbarkeit des angefochtenen Urteils im Umfang der Revisionsanträge bis zur Erledigung des Rechtsmittels gehemmt.“
  * § 505 Abs 4 Satz 1: „Hat das Berufungsgericht im Berufungsurteil nach § 500 Abs. 2 Z 3 ausgesprochen, daß die ordentliche Revision nicht nach § 502 Abs. 1 zulässig ist, so kann nur in Streitigkeiten nach § 502 Abs. 5 und in solchen, in denen der Entscheidungsgegenstand insgesamt 30 000 Euro übersteigt, dennoch eine Revision erhoben werden (außerordentliche Revision).“
  * § 505 Abs 4 Satz 2: „Die Erhebung einer außerordentlichen Revision hemmt nicht den Eintritt der Vollstreckbarkeit, sondern nur den der Rechtskraft.“
* **§ 506 ZPO:**
  * § 506 Abs 1 Satz 1: „Die Revisionsschrift muss nebst den allgemeinen Erfordernissen eines Schriftsatzes enthalten:“
  * § 506 Abs 1 Z 1: „die Bezeichnung des Urtheiles, gegen welches die Revision gerichtet ist;“
  * § 506 Abs 1 Z 2: „die bestimmte Erklärung, inwieweit das Urteil angefochten wird, die ebenso bestimmte kurze Bezeichnung der Gründe der Anfechtung (Revisionsgründe) und die Erklärung, ob die Aufhebung oder eine Abänderung des Urteils und welche beantragt werde, (Revisionsantrag);“
  * § 506 Abs 1 Z 3: „das thatsächliche Vorbringen und die Beweismittel, durch welche die Wahrheit der im § 503 Z 1 und 2 angegebenen Revisionsgründe erwiesen werden soll;“
  * § 506 Abs 1 Z 4: „die Unterschrift eines Rechtsanwalts;“
  * § 506 Abs 1 Z 5: „bei einer außerordentlichen Revision (§ 505 Abs. 4) gesondert die Gründe, warum, entgegen dem Ausspruch des Berufungsgerichts, nach § 502 Abs. 1 die Revision für zulässig erachtet wird.“
  * § 506 Abs 2: „Insoweit die Revision auf den im § 503 Z 4 angegebenen Revisionsgrund gestützt wird, ist in der Revisionsschrift ohne Weitläufigkeiten darzulegen, aus welchen Gründen die rechtliche Beurtheilung der Sache unrichtig erscheint.“
* **§ 507 ZPO:**
  * § 507 Abs 1: „Das Prozeßgericht erster Instanz hat Revisionen zurückzuweisen, die verspätet oder aus einem anderen Grund als dem nach § 502 Abs. 1 unzulässig sind; dies gilt auch für Anträge nach § 508 Abs. 1, die mit einer ordentlichen Revision verbunden sind.“
  * § 507 Abs 2: „Findet das Prozeßgericht erster Instanz keinen Anlaß zur Zurückweisung einer Revision oder eines Antrags nach § 508 Abs. 1, der mit einer ordentlichen Revision verbunden ist, so hat es die Zustellung einer Ausfertigung der Revisionsschrift beziehungsweise des Antrags nach § 508 Abs. 1 verbunden mit der Revisionsschrift an den Gegner des Revisionswerbers (Revisionsgegner) zu verfügen.“
  * § 507 Abs 3: „Einwendungen gegen die Rechtzeitigkeit oder Zulässigkeit einer Revision oder eines Antrags nach § 508 Abs. 1, der mit einer ordentlichen Revision verbunden ist, kann der Revisionsgegner nicht durch Rekurs, sondern nur in der Revisionsbeantwortung geltend machen.“
  * § 507 Abs 4 Satz 1: „Auf die Revisionsbeantwortung finden die Bestimmungen des §.“
  * § 507 Abs 4 Satz 2: „506 mit Ausnahme der unter Abs. 1 Z 1 und 2 angegebenen Erfordernisse sinngemäße Anwendung.“
  * § 507 Abs 4 Satz 3: „Neue Thatsachen und Beweise, welche der Revisionsgegner zur Widerlegung der in der Revisionsschrift angegebenen Revisionsgründe benützen will, werden im Revisionsverfahren nur soweit berücksichtigt, als sie bereits in der Revisionsbeantwortung angeführt sind.“
  * § 507 Abs 5: „Von der Einbringung der Revisionsbeantwortung ist der Revisionswerber durch Mittheilung eines Exemplares der Revisionsbeantwortung zu verständigen.“
  * § 507 Abs 6: „Die Überreichung der Revisionsschrift und Revisionsbeantwortung kann nicht durch Erklärungen zu gerichtlichem Protokoll ersetzt werden.“
* **§ 507a ZPO:**
  * § 507a Abs 1: „Dem Revisionsgegner steht es frei, binnen der Notfrist von vier Wochen ab der Zustellung der Revisionsschrift eine Revisionsbeantwortung mittels Schriftsatzes zu überreichen.“
  * § 507a Abs 2 Satz 1: „Die Frist nach Abs. 1 beginnt“
  * § 507a Abs 2 Z 1: „bei einer Revision, deren Zulässigkeit das Berufungsgericht nach § 500 Abs. 2 Z 3 ausgesprochen hat, (ordentliche Revision) mit der Zustellung der Revisionsschrift durch das Prozeßgericht;“
  * § 507a Abs 2 Z 2: „im Falle eines Antrags nach § 508 Abs. 1 verbunden mit einer ordentlichen Revision mit der Zustellung der Mitteilung des Berufungsgerichts, daß dem Revisionsgegner die Beantwortung der Revision freigestellt werde (§ 508 Abs. 5);“
  * § 507a Abs 2 Z 3: „bei einer außerordentlichen Revision (§ 505 Abs. 4) mit der Zustellung der Mitteilung des Obersten Gerichtshofs, daß dem Revisionsgegner die Beantwortung der Revision freigestellt werde (§ 508a Abs. 2).“
  * § 507a Abs 3 Satz 1: „Die Revisionsbeantwortung ist einzubringen:“
  * § 507a Abs 3 Z 1: „beim Berufungsgericht, wenn dieses dem Revisionsgegner nach § 508 Abs. 5 freigestellt hat, eine Revisionsbeantwortung einzubringen;“
  * § 507a Abs 3 Z 2: „beim Revisionsgericht, wenn dieses dem Revisionsgegner nach § 508a Abs. 2 freigestellt hat, eine Revisionsbeantwortung einzubringen;“
  * § 507a Abs 3 Z 3: „sonst beim Prozeßgericht erster Instanz.“
  * § 507a Abs 4: „Für die Behandlung der Revisionsbeantwortung tritt im Fall des Abs. 3 Z 1 das Berufungsgericht, im Fall des Abs. 3 Z 2 das Revisionsgericht an die Stelle des Prozeßgerichts erster Instanz.“
  * § 507a Abs 5: „Der § 464 Abs. 3 ist sinngemäß anzuwenden.“
* **§ 507b ZPO:**
  * § 507b Abs 1: „Nach der Erstattung der Beantwortung einer ordentlichen Revision (§ 507a Abs. 2 Z 1) oder nach dem fruchtlosen Ablauf der hiefür offenstehenden Frist hat das Prozeßgericht erster Instanz diese Schriften samt allen sich auf den Rechtsstreit beziehenden Prozeßakten dem Berufungsgericht vorzulegen, welches diese sodann nach Anschluß der diesen Rechtsstreit betreffenden berufungsgerichtlichen Akten an das Revisionsgericht weiterzubefördern hat.“
  * § 507b Abs 2: „Ein Antrag nach § 508 Abs. 1 verbunden mit einer ordentlichen Revision ist dem Berufungsgericht samt allen sich auf den Rechtsstreit beziehenden Prozeßakten sofort vorzulegen.“
  * § 507b Abs 3: „Eine außerordentliche Revision (§ 505 Abs. 4) ist dem Revisionsgericht samt allen sich auf den Rechtsstreit beziehenden Prozeßakten sofort und unmittelbar vorzulegen.“
  * § 507b Abs 4: „Ordentliche Revisionen, die verspätet oder aus einem anderen Grund als dem nach § 502 Abs. 1 unzulässig sind, hat das Berufungsgericht zurückzuweisen, wenn das Prozeßgericht erster Instanz dies noch nicht getan hat; dies vorbehaltlich des § 508.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 505 (56 Treffer), § 506 (122 Treffer), § 507 (46 Treffer), § 507a (7 Treffer), § 507b (4 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 505 bis 507 sind die zehn gelesenen nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze nennen die frühere Zählung („§ 502 Abs 4 Z 1“ für die heutige erhebliche Rechtsfrage des Abs 1) oder die Fassung der WGN 1997; sie gelten hier nur als Auslegungsbehelf für die heutige Fassung. Rechtssätze im Wortlaut:
* § 505, OGH **RS0117835** (`ECLI:AT:OGH0002:2003:RS0117835`, 1Ob141/03x; 10Ob58/03g; 6Ob43/06a; 2026-09-17): »Die Bestimmung des § 464 Abs 3 zweiter Satz ZPO ist in Verbindung mit § 505 Abs 2 ZPO dahin auszulegen, dass die vierwöchige Revisionsfrist am Tag nach Eintritt der Rechtskraft des den Antrag auf Bewilligung der Verfahrenshilfe unter Beigebung eines Rechtsanwalts abweisenden Beschlusses neuerlich zu laufen beginnt; sie endet mit dem Tag, der seiner Bezeichnung nach dem Tag des fristauslösenden Ereignisses entspricht.« Einordnung: Verfahrenshilfe mit Beigebung eines Rechtsanwalts: Die vierwöchige Revisionsfrist läuft nach Rechtskraft des abweisenden Beschlusses neu; modelliert in `revisionsfristBeginn` (über `Berufungsbeantwortung468.beantwortungsfristBeginn`).
* § 505, OGH **RS0123405** (`ECLI:AT:OGH0002:2008:RS0123405`, 2Ob30/08p; 1Ob157/08g; 9Ob19/09y; 2026-09-17): »Ein fälschlicherweise gestellter Antrag einer Partei auf Abänderung des Ausspruchs über die Unzulässigkeit der Revision, verbunden mit der ordentlichen Revision, ist in eine außerordentliche Revision nach § 505 Abs 4 ZPO umzudeuten (so schon 2 Ob 194/01w; 2 Ob 38/02f).« Einordnung: Ein fälschlich gestellter Antrag nach § 508 Abs 1 ist in eine außerordentliche Revision umzudeuten; die Umdeutung ist nicht modelliert (Eingabe ist die Art der Revision).
* § 505, OGH **RS0036430** (`ECLI:AT:OGH0002:1978:RS0036430`, 4Ob14/78; 6Ob711/78; 6Ob286/06m; 2026-07-30): »Zur Prüfung der Rechtzeitigkeit eines Rechtsmittels kann der OGH selbst Erhebungen durchführen.« Einordnung: Der OGH kann zur Rechtzeitigkeit selbst Erhebungen durchführen; Verfahrensbefugnis, nicht modelliert.
* § 505, OGH **RS0041608** (`ECLI:AT:OGH0002:1950:RS0041608`, 2Ob732/50; 2Ob826/53; 2Ob656/53; 2026-06-23): »Die Anwendung des § 89 GOG hat zur Voraussetzung, dass die Anschrift der Postsendung an jenes Gericht lautet, bei dem die Eingabe gesetzmäßig zu überreichen ist, andernfalls entscheidet nur der Tag ihres Einlangens bei dem zuständigen Gericht.« Einordnung: § 89 GOG (Postlauf) setzt richtige Anschrift an das zuständige Gericht voraus; Postlauf ist nicht modelliert (Einbringungstag ist Eingabe).
* § 505, OGH **RS0041838** (`ECLI:AT:OGH0002:1973:RS0041838`, 3Ob61/73; 3Ob156/74; 3Ob83/85; 2026-06-02): »Nach Lehre (Fasching 3.Bd 691, 4.Bd 7 und 348) und Rechtsprechung (SZ 25/298 ua) kann die Erhebung eines unzulässigen Rechtsmittels den Eintritt der Rechtskraft und damit auch der Rechtskraftwirkung nicht hindern.« Einordnung: Ein unzulässiges Rechtsmittel kann Eintritt der Rechtskraft nicht hindern; modelliert in `hemmungNachRechtsprechung`.
* § 505, OGH **RS0110049** (`ECLI:AT:OGH0002:1998:RS0110049`, 9Ob107/98w; 6Ob264/98m; 9Ob361/98y; 2026-05-19): »Der an das Berufungsgericht gerichtete Antrag, die Revision "nach § 502 ZPO idF Art VII Z 36 WGN 1997" zuzulassen, ist verfehlt, weil in Streitigkeiten über die Scheidung (§ 49 Abs 2 Z 2b JN, § 502 Abs 5 Z 1 ZPO), wenn das Berufungsgericht ausgesprochen hat, dass die ordentliche Revision nicht nach § 502 Abs 1 ZPO zulässig ist, eine außerordentliche Revision erhoben werden kann (§ 505 Abs 4 ZPO), ohne dass es einer Abänderung des Ausspruches über die Zulässigkeit der Revision durch das Berufungsgericht bedarf. Insoweit trat keine Änderung durch die WGN 1997 ein. Die Begründung des Antrages auf nachträgliche Zulassung der ordentlichen Revision gemäß § 508 Abs 1 ZPO hat sich inhaltlich mit der Zulassungsbeschwerde gemäß § 506 Abs 1 Z 5 ZPO zu decken; die ordentliche Revision gemäß § 508 Abs 2 ZPO wird daher in eine außerordentliche Revision gemäß § 505 Abs 4 ZPO umgedeutet.« Einordnung: In Scheidungsstreitigkeiten (Abs 5 Z 1) kann die außerordentliche Revision ohne Abänderungsantrag erhoben werden; durch die Abs-5-Ausnahme in `ausserordentlicheRevisionErhebbar` abgedeckt.
* § 505, OGH **RS0041666** (`ECLI:AT:OGH0002:1959:RS0041666`, 2Ob57/59; 2Ob400/50; 1Ob504/52; 2026-04-28): »Jeder Partei steht nur eine einzige Rechtsmittelschrift oder Rechtsmittelgegenschrift zu. Weitere Rechtsmittelschriften und Rechtsmittelgegenschriften, Nachträge oder Ergänzungen sind auch dann unzulässig, wenn sie innerhalb der gesetzlichen Frist angebracht werden.« Einordnung: Jede Partei hat nur eine Rechtsmittelschrift; weitere Schriften, Nachträge und Ergänzungen sind unzulässig (auch innerhalb der Frist); nicht modelliert (`Berufung461.weitereRechtsmittelschriftZulaessig` ist die Berufungsvariante).
* § 505, OGH **RS0041584** (`ECLI:AT:OGH0002:1955:RS0041584`, 2Ob21/55; 7Ob41/56; 3Ob379/56; 2025-12-16): »Wenn das Rechtsmittel beim unzuständigen Gericht eingebracht wurde und erst von diesem dem zuständigen Gericht übersendet wurde, ist die Zeit dieser Übersendung in die Rechtsmittelfrist einzurechnen.« Einordnung: Wird das Rechtsmittel beim unzuständigen Gericht eingebracht, zählt die Übersendungszeit zur Frist; nicht modelliert (Einbringung beim zuständigen Gericht ist Eingabe).
* § 505, OGH **RS0036530** (`ECLI:AT:OGH0002:1984:RS0036530`, 1Ob569/84 (1Ob570/84); 6Ob697/84; 2Ob575/86 (2Ob576/86); 2025-11-19): »§ 125 ZPO enthält für nach Wochen, Monaten oder Jahren bestimmte Fristen keine Regelung über den Beginn, sondern nur über den Ablauf der Frist und sagt nichts darüber aus, ob der Tag, mit dem die Frist beginnt, mitzuzählen ist. Für den Beginn der Berufungsfrist ist die Aussage aber im § 464 Abs 2 ZPO enthalten: Sie beginnt am Tag der Zustellung der schriftlichen Ausfertigung des Urteils und endet an einem gleich bezeichneten Tag.« Einordnung: Der Fristbeginn nach Wochen gleicht dem § 464 Abs 2; die Frist endet an einem gleich bezeichneten Tag; entspricht der Rechnung in `tagesfristEnde` (28 Tage).
* § 505, OGH **RS0043564** (`ECLI:AT:OGH0002:1987:RS0043564`, 14ObA84/87; 9ObA45/87; 6Ob264/99p; 2025-08-07): »Die Revisionsfrist bleibt gewahrt, wenn die Revision rechtzeitig an das nach dem Zeitpunkt der Urteilsfällung maßgeblichen Vorschriften zuständige Gericht adressiert und zur Post gegeben wird.« Einordnung: Die Revisionsfrist bleibt gewahrt, wenn die Revision rechtzeitig an das nach den Vorschriften zuständige Gericht adressiert und zur Post gegeben wird; Postlauf nicht modelliert.
* § 506, OGH **RS0043654** (`ECLI:AT:OGH0002:1988:RS0043654`, 4Ob1529/88; 4Ob2128/96m; 1Ob121/97v; 2026-10-28): »Erschöpft sich die Zulassungsbeschwerde in der bloßen Rüge, das Berufungsgericht habe "die Rechtsfrage unrichtig gelöst", ist damit aber eine Prüfung der Frage, ob entgegen dem Ausspruch des Berufungsgerichtes die Revision nach § 502 Abs 4 Z 1 ZPO zulässig ist, weil die Entscheidung von einer im Sinne dieser Gesetzesstelle erheblichen Rechtsfrage des materiellen oder formellen Rechtes abhängig war, unmöglich.« Einordnung: Eine Zulassungsbeschwerde, die nur rügt, die Rechtsfrage sei unrichtig gelöst, lässt die Prüfung unmöglich; modelliert in `zulassungsbeschwerdePruefbar`.
* § 506, OGH **RS0041761** (`ECLI:AT:OGH0002:1976:RS0041761`, 7Ob673/76; 8Ob138/78; 4Ob60/78; 2026-10-22): »Sind die Rechtsmittelgründe unzulässigerweise nicht getrennt ausgeführt, gehen Unklarheiten zu Lasten des Rechtsmittelwerbers.« Einordnung: Unzulässigerweise nicht getrennt ausgeführte Gründe: Unklarheiten gehen zu Lasten des Rechtsmittelwerbers; modelliert mit `Berufung461.gruendeAusreichendAbgegrenzt` (dort für die Berufung; für die Revision derselbe Maßstab, nicht eigens abgebildet).
* § 506, OGH **RS0107501** (`ECLI:AT:OGH0002:1997:RS0107501`, 10Ob50/97v; 7Ob59/02f; 6Ob329/02d; 2026-09-29): »Der Oberste Gerichtshof hat sich bei der Prüfung der Frage, ob eine außerordentliche Revision einer weiteren Behandlung unterzogen oder verworfen werden soll, auf jene Gründe zu beschränken, die in der Zulassungsbeschwerde als solche angeführt wurden.« Einordnung: Das Revisionsgericht beschränkt sich bei der außerordentlichen Revision auf die in der Zulassungsbeschwerde angeführten Gründe; modelliert in `zulassungsgrundBeruecksichtigt`.
* § 506, OGH **RS0036385** (`ECLI:AT:OGH0002:1965:RS0036385`, 3Ob54/65; 8Ob313/65; 8Ob72/66; 2026-09-29): »Wenn der Rechtsmittelwerber trotz wiederholt gegebener Rechtsbelehrungen die Formvorschrift des § 467 Z 5 ZPO absichtlich verletzt (um Rechtsanwaltskosten zu sparen), dann steht in klarer und eindeutiger Weise fest, dass die Vorschriften der §§ 84, 85 ZPO nur missbraucht werden sollen. Das mangelhafte Rechtsmittel ist ohne Gewährung einer Frist gemäß § 85 Abs 2 ZPO zurückzuweisen.« Einordnung: Absichtlich verletzte Anwaltsunterschrift: Zurückweisung ohne Verbesserungsfrist; für die Berufung als `Berufung461.zurueckweisungOhneVerbesserungsfrist` modelliert; hier derselbe Maßstab, nicht eigens abgebildet.
* § 506, OGH **RS0109506** (`ECLI:AT:OGH0002:1998:RS0109506`, 4Ob73/98h; 4Ob91/98f; 4Ob121/98t; 2026-09-29): »Fehlt einem fristgebundenen Schriftsatz ein Inhaltserfordernis im Sinn des § 84 Abs 3 ZPO, dann ist - auch im Verfahren außer Streitsachen - ein Verbesserungsverfahren einzuleiten; das gilt nach § 474 Abs 2 Satz 2 ZPO auch für das Fehlen des Rechtsmittelantrages.« Einordnung: Fehlt einem fristgebundenen Schriftsatz ein Inhaltserfordernis, ist ein Verbesserungsverfahren einzuleiten, auch beim fehlenden Rechtsmittelantrag (§ 474 Abs 2 Satz 2); das Verbesserungsverfahren ist nicht modelliert.
* § 506, OGH **RS0041911** (`ECLI:AT:OGH0002:1975:RS0041911`, 1Ob318/75; 7Ob544/76; 4Ob56/76; 2026-07-31): »Sind die Rechtsmittelgründe nicht getrennt ausgeführt schadet dies nicht, soweit sich die Zugehörigkeit der Ausführungen zu dem einen oder anderen Rechtsmittelgrund erkennen lässt.« Einordnung: Nicht getrennte Rechtsmittelgründe schaden nicht, soweit die Zugehörigkeit erkennbar ist; wie RS0041761, nicht eigens abgebildet.
* § 506, OGH **RS0043644** (`ECLI:AT:OGH0002:1992:RS0043644`, 5Ob140/92; 4Ob2128/96m; 10ObS1003/96; 2026-07-14): »Hat das Rekursgericht das Vorliegen einer erheblichen Rechtsfrage im Sinne des § 528 Abs 1 ZPO verneint und deshalb die Unzulässigkeit des ordentlichen Revisionsrekurses ausgesprochen, so sind im außerordentlichen Rechtsmittel gesondert die Gründe anzugeben, warum dennoch der Revisionsrekurs für zulässig erachtet wird (so schon 5 Ob 1027/91, 5 Ob 1028/91).« Einordnung: Für den Revisionsrekurs gilt dasselbe wie für die außerordentliche Revision: gesonderte Gründe der Zulässigkeit; im Modul `Revisionsrekurs526` modelliert.
* § 506, OGH **RS0043605** (`ECLI:AT:OGH0002:1969:RS0043605`, 1Ob187/69; 1Ob206/69; 4Ob27/80; 2026-06-30): »Hat es der Revisionswerber unterlassen, darzulegen, aus welchen Gründen die rechtliche Beurteilung der Sache unrichtig erscheint, ist damit die Rechtsrüge, die sich auf die bloße und nicht weiter ausgeführte Behauptung beschränkt, das Berufungsgericht habe die Sache rechtlich unrichtig beurteilt, nicht gesetzmäßig ausgeführt (ZBl 1824/279).« Einordnung: Die bloße Behauptung, das Berufungsgericht habe die Sache rechtlich unrichtig beurteilt, ist keine gesetzmäßig ausgeführte Rechtsrüge; modelliert in `Revisionserhebung505.rechtsruegeDargelegt`.
* § 506, OGH **RS0043603** (`ECLI:AT:OGH0002:1987:RS0043603`, 10ObS102/87; 10ObS266/88; 7Ob32/00g; 2026-06-24): »Die Rechtsrüge ist nicht dem Gesetz gemäß ausgeführt, wenn nicht dargelegt wird, aus welchen Gründen - ausgehend vom von den Vorinstanzen festgestellten Sachverhalt - die rechtliche Beurteilung der Sache durch das Berufungsgericht unrichtig erscheint (§ 2 Abs 1 ASGG).« Einordnung: Die Rechtsrüge muss ausgehend vom festgestellten Sachverhalt darlegen, warum die rechtliche Beurteilung unrichtig sei; modelliert in `Revisionserhebung505.rechtsruegeDargelegt`.
* § 506, OGH **RS0043624** (`ECLI:AT:OGH0002:1955:RS0043624`, 1Ob579/55 (1Ob580/55); 1Ob156/72; 7Ob601/81; 2026-06-23): »Für die Prüfung des Umfanges der Anfechtung kommt dem Revisionsantrag und den Revisionsgründen auch dann Bedeutung zu, wenn in der Revision zwar eine Anfechtungserklärung enthalten ist, diese aber mit Revisionsantrag und Revisionsgründen nicht im Einklang steht.« Einordnung: Für den Umfang der Anfechtung sind Revisionsantrag und Revisionsgründe auch bei Widerspruch zur Anfechtungserklärung bedeutsam; Auslegung im Einzelfall, nicht modelliert (Wertung `anfechtungsumfang`).
* § 507, OGH **RS0043690** (`ECLI:AT:OGH0002:1984:RS0043690`, 1Ob1509/84; 3Ob1517/84; 7Ob1515/86; 2026-10-07): »Eine vor Zustellung der Mitteilung nach § 508a Abs 2 Satz 1 ZPO erstattete Beantwortung ist auch dann nicht zu honorieren, wenn die außerordentliche Revision aus einem anderen Grund als dem Mangel der Voraussetzungen des § 502 Abs 4 Z 1 ZPO zurückgewiesen wird.« Einordnung: Beantwortung vor der Mitteilung nach § 508a Abs 2 ist auch bei Zurückweisung aus anderem Grund nicht zu honorieren; Kostenfrage, nicht modelliert.
* § 507, OGH **RS0006957** (`ECLI:AT:OGH0002:1976:RS0006957`, 7Ob609/76; 6Ob726/76; 6Ob711/78; 2026-06-25): »Der Rechtssatz, dass ein Rechtsmittel bis zur sicheren Widerlegung von Zweifeln die Vermutung der Rechtzeitigkeit für sich habe (EvBl 1974/30 ua), kann nicht auf Fälle angewendet werden, in denen bereits eine öffentliche Urkunde vorliegt (hier: RS; vgl hiezu Fasching III 364), die zunächst vollen Beweis macht. In solchen Fällen muss der Rechtsmittelwerber den Gegenbeweis führen.« Einordnung: Die Vermutung der Rechtzeitigkeit gilt nicht, wenn eine öffentliche Urkunde vorliegt; modelliert für die Berufung in `Berufungsbeantwortung468.vermutungDerRechtzeitigkeit`, hier derselbe Maßstab, nicht eigens abgebildet.
* § 507, OGH **RS0035962** (`ECLI:AT:OGH0002:1950:RS0035962`, 2Ob198/50; 2Ob195/53; 4Ob104/61; 2026-04-14): »Wurde die Unzulässigkeit der Revision in der Revisionsbeantwortung nicht geltend gemacht, so gebühren dem Revisionsgegner bei Verwerfung der Revision keine Kosten.« Einordnung: Kein Kostenanspruch, wenn die Unzulässigkeit der Revision in der Beantwortung nicht geltend gemacht wurde; Kostenfrage, nicht modelliert.
* § 507, OGH **RS0043676** (`ECLI:AT:OGH0002:1952:RS0043676`, 2Ob817/52; 7Ob207/57; 8Ob219/65; 2026-02-23): »Zulässigkeit des Rekurses gegen einen Beschluss des Berufungsgerichtes, mit dem eine unzulässige Revision zurückgewiesen wurde (kein "im Berufungsverfahren erlassener" Beschluss). RG vom 14.10.1940, VIII B 28/40« Einordnung: Zum Rekurs gegen den Beschluss, mit dem das Berufungsgericht eine unzulässige Revision zurückweist; im Modul `Rekurs514` (§ 519) behandelt, hier nicht modelliert.
* § 507, OGH **RS0131273** (`ECLI:AT:OGH0002:2017:RS0131273`, 8Ob3/17z; 5Ob250/18b; 3Ob141/19k; 2026-02-20): »Die Befugnis zur Zurückweisung eines unzulässigen Rechtsmittels kann devolvierend auch vom Rechtsmittelgericht wahrgenommen werden. Dementsprechend ist das Berufungsgericht, dem der Antrag nach § 508 ZPO samt Revision vorgelegt wurde, ebenfalls zur Zurückweisung eines (von vornherein) unzulässigen Antrags nach § 508 ZPO befugt.« Einordnung: Das Rechtsmittelgericht kann ein unzulässiges Rechtsmittel devolvierend zurückweisen, auch das Berufungsgericht den Antrag nach § 508; modelliert in `zurueckweisungDurchBerufungsgericht507b` (Befugnis).
* § 507, OGH **RS0044054** (`ECLI:AT:OGH0002:1987:RS0044054`, 8Ob515/87; 5Ob593/88; 2Ob264/98g; 2026-02-20): »Der Sinn der im § 528 Abs 2 ZPO angeordneten Rechtsmittelbeschränkung liegt darin, Anfechtungsmöglichkeiten und Anfechtungsgründe dann zu beschränken, wenn das Rekursgericht über ein an dieses gerichtetes Rechtsmittel abgesprochen hat, nicht aber dann, wenn es die Zulässigkeit eines an die dritte Instanz gerichteten Rechtsmitteln als Durchlaufgericht verneinte.« Einordnung: Zum Sinn der Rechtsmittelbeschränkung des § 528 Abs 2 beim Durchlaufgericht; betrifft § 528, nicht modelliert.
* § 507, OGH **RS0123268** (`ECLI:AT:OGH0002:2008:RS0123268`, 2Ob127/07a; 5Ob103/09x; 2Ob11/12z; 2025-11-20): »Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd (so schon 6 Ob 24/05f, 1 Ob 362/97k).« Einordnung: Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd; Folge für die Beantwortung, nicht modelliert (Kostenfolge).
* § 507, OGH **RS0108295** (`ECLI:AT:OGH0002:1997:RS0108295`, 10ObS218/97z; 10ObS398/97w; 10ObS183/98d; 2025-04-24): »§ 40 ASGG enthält Sonderbestimmungen über die Vertretung vor den Gerichten erster und zweiter Instanz. Für die Vertretung vor dem Obersten Gerichtshof gelten mangels solcher Sonderbestimmungen die allgemeinen Bestimmungen der Zivilprozessordnung. Für das Verfahren vor dem Obersten Gerichtshof herrscht absoluter Anwaltszwang.« Einordnung: Vor dem Obersten Gerichtshof herrscht absoluter Anwaltszwang; entspricht dem Erfordernis der Anwaltsunterschrift in `revisionsschriftErfuellt`.
* § 507, OGH **RS0043688** (`ECLI:AT:OGH0002:1975:RS0043688`, 2Ob192/75; 4Ob158/77; 8Ob209/79; 2025-01-22): »Eine verspätete Revisionsbeantwortung ist nicht zu beachten (keine Zurückweisung).« Einordnung: Eine verspätete Revisionsbeantwortung ist nicht zu beachten (keine Zurückweisung); modelliert in `verspaeteteBeantwortungBeachtlich`.
* § 507, OGH **RS0035958** (`ECLI:AT:OGH0002:1975:RS0035958`, 5Ob203/75; 8Ob214/79; 2Ob151/80; 2025-01-22): »Kein Kostenzuspruch für eine verspätete Revisionsbeantwortung (sie war von den Untergerichten nicht zurückgewiesen worden; keine Zurückweisung durch den OGH).« Einordnung: Kein Kostenzuspruch für eine verspätete Revisionsbeantwortung; Kostenfrage, nicht modelliert.
* § 507a, OGH **RS0124353** (`ECLI:AT:OGH0002:2008:RS0124353`, 8Ob142/08b; 1Ob10/10t; 1Ob43/11x; 2026-06-23): »Eine nicht freigestellte und erst nach Zurückweisung der gegnerischen außerordentlichen Revision durch den Obersten Gerichtshof eingebrachte (eingelangte) Revisionsbeantwortung ist beschlussmäßig zurückzuweisen.« Einordnung: Eine nicht freigestellte, erst nach Zurückweisung der gegnerischen außerordentlichen Revision eingelangte Beantwortung ist zurückzuweisen; Folge für die Beantwortung, nicht modelliert.
* § 507a, OGH **RS0041584** (`ECLI:AT:OGH0002:1955:RS0041584`, 2Ob21/55; 7Ob41/56; 3Ob379/56; 2025-12-16): »Wenn das Rechtsmittel beim unzuständigen Gericht eingebracht wurde und erst von diesem dem zuständigen Gericht übersendet wurde, ist die Zeit dieser Übersendung in die Rechtsmittelfrist einzurechnen.« Einordnung: Übersendungszeit bei Einbringung beim unzuständigen Gericht zählt zur Frist; nicht modelliert.
* § 507a, OGH **RS0123268** (`ECLI:AT:OGH0002:2008:RS0123268`, 2Ob127/07a; 5Ob103/09x; 2Ob11/12z; 2025-11-20): »Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd (so schon 6 Ob 24/05f, 1 Ob 362/97k).« Einordnung: Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd; nicht modelliert.
* § 507a, OGH **RS0043678** (`ECLI:AT:OGH0002:1991:RS0043678`, 9Ob702/91; 1Ob568/91 (1Ob567/92); 8Ob1/93; 2024-12-16): »Gemäß § 508a Abs 2 Satz 2 ZPO ist die Beantwortung einer außerordentlichen Revision beim Revisionsgericht einzubringen. Wird ein Rechtsmittel bei einem funktionell nicht zuständigen Gericht (Erstgericht) eingebracht, ist es zwar von Amts wegen an das funktionell zuständige Gericht weiterzuleiten, doch ist für die Rechtzeitigkeit der Zeitpunkt des Einlangens bei diesem Gericht maßgebend. Der Oberste Gerichtshof als das funktionell zuständige Gericht hat daher nicht nur die Rechtzeitigkeit der Revisionsbeantwortung zu prüfen, sondern ist auch zur Entscheidung über ein allenfalls erhobenes Wiedereinsetzungsbegehren zuständig.« Einordnung: Die Beantwortung der außerordentlichen Revision ist beim Revisionsgericht einzubringen; für die Rechtzeitigkeit zählt das Einlangen beim zuständigen Gericht; modelliert in `fuerBeantwortungZustaendig`.
* § 507a, OGH **RS0124973** (`ECLI:AT:OGH0002:2009:RS0124973`, 4Ob10/09p; 4Ob186/21p; 2022-09-23): »Der Beschluss auf Freistellung der Revisionsrekursbeantwortung begründet keine Pflicht zur Sacherledigung.« Einordnung: Der Freistellungsbeschluss begründet keine Pflicht zur Sacherledigung; Folge, nicht modelliert.
* § 507a, OGH **RS0123701** (`ECLI:AT:OGH0002:2008:RS0123701`, 1Ob186/07w; 9Ob39/09i; 1Ob104/13w; 2022-07-11): »Die Fristenregelung des § 507a Abs 1 ZPO hat den Normalfall der bereits erfolgten Zustellung der Berufungsentscheidung an alle Parteien vor Erhebung eines dagegen gerichteten Rechtsmittels vor Augen. Wird dagegen einer Partei die Rechtsmittelentscheidung (irrtümlich) nicht zugestellt, beginnt für sie der Lauf der Frist für die Revisionsbeantwortung jedenfalls dann erst mit Zustellung auch der Berufungsentscheidung zu laufen, wenn sie diese Zustellung im Rahmen ihrer prozessualen Mitwirkungspflicht unverzüglich urgiert.« Einordnung: Wird einer Partei die Berufungsentscheidung irrtümlich nicht zugestellt, beginnt die Beantwortungsfrist erst mit Zustellung, wenn sie unverzüglich urgiert; nicht modelliert (Fristbeginn ist Eingabe `Beginnanlass507a`).
* § 507a, OGH **RS0111775** (`ECLI:AT:OGH0002:1999:RS0111775`, 1Ob373/98d; 3Ob22/07t; 2Ob112/10z; 2014-04-23): »Bei Freistellung der Revisionsbeantwortung ist ein Antrag auf Wiedereinsetzung gegen die Versäumung der Revisionsbeantwortungsfrist unmittelbar beim Obersten Gerichtshof einzubringen.« Einordnung: Wiedereinsetzungsantrag gegen die Versäumung der freigestellten Beantwortungsfrist ist beim Obersten Gerichtshof einzubringen; Wiedereinsetzung nicht modelliert.
* § 507b, OGH **RS0109620** (`ECLI:AT:OGH0002:1998:RS0109620`, 2Ob80/98y; 2Ob100/98i; 2Ob113/98a; 2026-08-18): »Erhebt in den im § 528 Abs 2 Z 1a und Abs 2a ZPO idF WGN 1997 angeführten Fällen eine Partei ein Rechtsmittel, so ist dieses gemäß § 507b Abs 2 ZPO dem Gericht zweiter Instanz vorzulegen. Dies gilt auch, wenn das Rechtsmittel als "außerordentliches" Rechtsmittel bezeichnet wird (vergleiche § 84 Abs 2 letzter Satz ZPO) und wenn es an den Obersten Gerichtshof gerichtet ist; auch dieser darf hierüber nur und erst entscheiden, wenn das Gericht zweiter Instanz gemäß § 508 Abs 3 ZPO ausgesprochen hat, dass ein ordentliches Rechtsmittel doch zulässig sei. Dies gilt ferner auch dann, wenn der Rechtsmittelwerber in dem Schriftsatz nicht im Sinn des § 508 Abs 1 ZPO den Antrag auf Änderung des Ausspruchs des Gerichtes zweiter Instanz gestellt hat, weil dieser Mangel gemäß § 84 Abs 3 ZPO verbesserungsfähig ist.« Einordnung: In den Fällen des § 528 Abs 2 Z 1a und Abs 2a ist das Rechtsmittel dem Gericht zweiter Instanz vorzulegen, auch wenn es als außerordentlich bezeichnet wird; modelliert in `vorlageNachRechtsprechung507b`.
* § 507b, OGH **RS0109623** (`ECLI:AT:OGH0002:1998:RS0109623`, 2Ob100/98i; 6Ob79/98f; 6Ob150/98x; 2026-06-16): »Erhebt in den im § 508 Abs 1 ZPO idF WGN 1997 angeführten Fällen eine Partei ein Rechtsmittel, so ist dieses gemäß § 507b Abs 2 ZPO dem Gericht zweiter Instanz vorzulegen. Dies gilt auch, wenn das Rechtsmittel als "außerordentliches" Rechtsmittel bezeichnet wird (vgl § 84 Abs 2 letzter Satz ZPO) und wenn es an den Obersten Gerichtshof gerichtet ist; auch dieser darf hierüber nur und erst entscheiden, wenn das Gericht zweiter Instanz gemäß § 508 Abs 3 ZPO ausgesprochen hat, dass ein ordentliches Rechtsmittel doch zulässig sei. Dies gilt ferner auch dann, wenn der Rechtsmittelwerber in dem Schriftsatz nicht im Sinn des § 508 Abs 1 ZPO den Antrag auf Änderung des Ausspruchs des Gerichtes zweiter Instanz gestellt hat, weil dieser Mangel gemäß § 84 Abs 3 ZPO verbesserungsfähig ist.« Einordnung: Ebenso in den Fällen des § 508 Abs 1: Vorlage an das Gericht zweiter Instanz; modelliert in `vorlageNachRechtsprechung507b`.
* § 507b, OGH **RS0037828** (`ECLI:AT:OGH0002:1965:RS0037828`, 7Ob350/65 (7Ob351/65); 7Ob350/65 (7Ob351/65); 5Ob112/73; 2000-12-21): »Auftrag an das Berufungsgericht, welches der Berufung bezüglich des Begehrens auf Feststellung eines Absonderungsrechtes an einem Miteigentumsanteil nicht Folge gegeben, hingegen das Ersturteil bezüglich seiner Entscheidung über das Leistungsbegehren bei Exekution in die Anwartschaft auf Übertragung des vorgenannten Miteigentumsanteils unter Rechtskraftvorbehalt aufgehoben hat, den Streitgegenstand gemäß § 500 Abs 2 ZPO zu bewerten.« Einordnung: Auftrag an das Berufungsgericht, den Streitgegenstand zu bewerten (§ 500 Abs 2); betrifft die Bewertung, nicht modelliert.
* § 507b, Landesgericht **RFE0000038** (`ECLI:AT:LG00929:1998:RFE0000038`, 1R459/98b; 1998-09-25): »Auch nach der WGN 1997 ist eine trotz absoluten Unzulässigkeitsausspruches nach § 500 Abs 2 Z 2 (§ 502 Abs 2) ZPO erhobene außerordentliche Revision nicht vom Erstgericht nach § 507 Abs 1 ZPO zurückzuweisen, sondern von diesem gemäß § 507b Abs 3 ZPO dem OGH sofort und unmittelbar zur Entscheidung vozulegen.« Einordnung: Eine trotz absoluten Unzulässigkeitsausspruchs erhobene außerordentliche Revision ist vom Erstgericht nicht zurückzuweisen, sondern nach § 507b Abs 3 vorzulegen (Landesgericht, eine Entscheidung); modelliert in `zurueckweisungAoRevisionDurchErstgericht`.

## Spannungen

### Hemmung der Rechtskraft nur bei zulässigem Rechtsmittel
**Art:** Einschränkung

**Wortlaut:** § 505 Abs 3 ZPO (`NOR40106072`): „Durch die rechtzeitige Erhebung einer ordentlichen Revision oder eines Antrags nach § 508 Abs. 1 verbunden mit einer ordentlichen Revision wird der Eintritt der Rechtskraft und Vollstreckbarkeit des angefochtenen Urteils im Umfang der Revisionsanträge bis zur Erledigung des Rechtsmittels gehemmt.“

**Rechtsprechung:** OGH RS0041838: »Nach Lehre (Fasching 3.Bd 691, 4.Bd 7 und 348) und Rechtsprechung (SZ 25/298 ua) kann die Erhebung eines unzulässigen Rechtsmittels den Eintritt der Rechtskraft und damit auch der Rechtskraftwirkung nicht hindern.«

**Modell:** `hemmungNachWortlaut` knüpft die Hemmung von Rechtskraft und Vollstreckbarkeit nur an die Rechtzeitigkeit (Abs 3); die Vollstreckbarkeit bei außerordentlicher Revision ist davon unabhängig immer `ausgeschlossen`, weil Abs 4 Satz 2 die Rechtzeitigkeit nicht nennt (Satz `ao_vollstreckbarkeit_unabhaengig_von_rechtzeitigkeit`); `hemmungNachRechtsprechung` verlangt zusätzlich, dass das Rechtsmittel zulässig ist (Eingabe `zulaessig` als Wertung). Der Satz `hemmung_wortlaut_und_rechtsprechung` zeigt den Unterschied: Bei einem rechtzeitigen, aber unzulässigen Rechtsmittel hemmt der Wortlaut, die Rechtsprechung nicht.

### Erstgerichtliche Zurückweisung der außerordentlichen Revision
**Art:** Gerichte

**Wortlaut:** § 507 Abs 1 ZPO (`NOR12039823`): „Das Prozeßgericht erster Instanz hat Revisionen zurückzuweisen, die verspätet oder aus einem anderen Grund als dem nach § 502 Abs. 1 unzulässig sind; dies gilt auch für Anträge nach § 508 Abs. 1, die mit einer ordentlichen Revision verbunden sind.“

**Rechtsprechung:** Landesgericht RFE0000038: »Auch nach der WGN 1997 ist eine trotz absoluten Unzulässigkeitsausspruches nach § 500 Abs 2 Z 2 (§ 502 Abs 2) ZPO erhobene außerordentliche Revision nicht vom Erstgericht nach § 507 Abs 1 ZPO zurückzuweisen, sondern von diesem gemäß § 507b Abs 3 ZPO dem OGH sofort und unmittelbar zur Entscheidung vozulegen.«

**Modell:** `zurueckweisungDurchErstgericht507` folgt dem Wortlaut für ordentliche Revision und Antrag; `zurueckweisungAoRevisionDurchErstgericht` führt die Entscheidung des Landesgerichts (`ausgeschlossen`). Ob andere Gerichte oder der Oberste Gerichtshof dem folgen, ist nicht abgefragt; der Satz `aoRevision_wortlaut_und_landesgericht` zeigt den Unterschied. Der Gegenstand der Vorprüfung (ordentliche Revision oder verbundener Antrag) ändert das Ergebnis von `zurueckweisungDurchErstgericht507` nicht, weil Abs 1 für beide dasselbe anordnet (Satz `zurueckweisung507_gegenstand_unerheblich`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sinngemäße Anwendung‘ des § 506 auf die Revisionsbeantwortung (§ 507 Abs 4):** Welche Erfordernisse des § 506 (Z 3, Z 4, Z 5, Abs 2) die Beantwortung sinngemäß treffen, sagt der Text nur für Z 1 und 2 (ausgenommen); das Modell führt Z 3, Z 5 und Abs 2 als Wertungen der Eingabe (`revisionsbeantwortungErfuellt`).
* **‚Neue Tatsachen und Beweise‘ des Revisionsgegners (§ 507 Abs 4 Satz 3):** Was ‚zur Widerlegung der in der Revisionsschrift angegebenen Revisionsgründe‘ dient, ist eine Wertung der Eingabe.
* **‚Außerordentliche Revision‘ in § 507b Abs 3:** Ob die ‚sofortige und unmittelbare‘ Vorlage auch bei offensichtlicher Unzulässigkeit gilt, sagt der Text nicht (siehe die Spannung zu RFE0000038).
* **Fristbeginn nach § 507a Abs 2 bei Zustellungsmängeln:** Der Text kennt nur die Zustellung der Revisionsschrift oder der Mitteilung; zu irrtümlich nicht zugestellten Entscheidungen sagt er nichts (RS0123701 nur zitiert, nicht modelliert).

## Befunde

Das Modul `Revisionserhebung505` bildet §§ 505 bis 507b in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Erhebung und Frist (`erhebung505_beispiele`, `anmeldung505_beispiele`, `revisionsfrist505_beispiele`, `revisionsfrist_verfahrenshilfe`, `revisionsfrist_hemmung222`, `revisionsfrist_wie_notfristEndeImVerfahren`, `revisionsfrist_verlaengerung_unerheblich`, `revisionsfrist_wie_beantwortungsfrist`):** Die Revision wird durch Schriftsatz beim Erstgericht erhoben, eine Anmeldung braucht es nicht; die Frist beträgt 28 Tage, fällt das Ende auf einen freien Tag, rückt es (Feiertags-Beispiele 2026), eine Verlängerung ist unerheblich (bewiesen), ein Verfahrenshilfeantrag verschiebt den Beginn wie in § 464 Abs 3.
* **Hemmung und außerordentliche Revision (`hemmung505_beispiele`, `hemmung_wortlaut_und_rechtsprechung`, `aoRevision505_beispiele`, `aoRevision_nur_mit_ausnahme`):** Die rechtzeitige ordentliche Revision hemmt Rechtskraft und Vollstreckbarkeit, die außerordentliche nur die Rechtskraft (die Vollstreckbarkeit hemmt sie auch bei verspäteter Erhebung nicht, `ao_vollstreckbarkeit_unabhaengig_von_rechtzeitigkeit`); eine außerordentliche Revision ist nur bei Ausspruch ‚nicht zulässig‘ vorgesehen und nur in Streitigkeiten des § 502 Abs 5 oder über 30 000 Euro.
* **Revisionsschrift (`revisionsschrift506_beispiele`, `revisionsschrift_fehlende_unterschrift`, `rechtsruege506_beispiele`, `zulassungsbeschwerde506_beispiele`):** Fehlt die Unterschrift eines Rechtsanwalts, ist die Schrift mangelhaft, auch wenn alles Übrige `offen` ist; die Zulassungsgründe sind nur bei der außerordentlichen Revision gefordert.
* **Vorprüfung und Beantwortung (`zurueckweisung507_beispiele`, `aoRevision_wortlaut_und_landesgericht`, `zustellung507_beispiele`, `einwendung507_beispiele`, `beantwortung507_beispiele`, `neuesVorbringen507_beispiele`, `verstaendigung507_beispiele`, `protokoll507_beispiele`):** Das Erstgericht weist verspätete und aus anderem Grund als § 502 Abs 1 unzulässige Revisionen zurück; Einwendungen gehören in die Beantwortung; neue Tatsachen des Revisionsgegners zählen nur, wenn sie in der Beantwortung stehen.
* **Revisionsbeantwortung (`beantwortungsfrist507a_beispiele`, `beginn507a_beispiele`, `beantwortung507a_beispiele`, `gericht507a_beispiele`, `beantwortung507a_verspaetet_beispiele`):** Die Frist beträgt vier Wochen ab dem Anlass nach Abs 2 (ordentlich: Zustellung der Revisionsschrift, mit Antrag: Mitteilung des Berufungsgerichts, außerordentlich: Mitteilung des Revisionsgerichts); eine verspätete Beantwortung ist nicht zu beachten.
* **Vorlage (`vorlage507b_beispiele`, `vorlage_sofort`, `vorlage_rechtsprechung_beispiele`, `zurueckweisung507b_beispiele`):** Die ordentliche Revision geht nach der Beantwortung oder dem Fristablauf an das Berufungsgericht, der Antrag nach § 508 Abs 1 sofort, die außerordentliche Revision sofort an das Revisionsgericht; das Berufungsgericht weist nur nach, was das Erstgericht noch nicht zurückgewiesen hat.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts.
* Die Revisionsfrist und die Beantwortungsfrist sind Notfristen und Handlungsfristen nach § 125 Abs 1 und § 126 Abs 2: Sie rechnen ab dem Tag nach der Zustellung, vier Wochen sind 28 Tage, ein Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten anderen Tag; die Notfristen im Revisionsverfahren werden nach § 222 gehemmt (15. Juli bis 17. August, 24. Dezember bis 6. Jänner), außer gegen Versäumungs- und Anerkenntnisurteile und in den Verfahren des Abs 2 Satz 2 (`Fristberechnung125.notfristEndeTag` mit der Lage `Notfristlage`, eine Eingabe ohne Voreinstellung; die Beispiele rechnen mit `Notfristlage.ohneHemmung`, wenn sie nur den Fristlauf prüfen).
* Das Modell prüft nicht die Zulässigkeit nach § 502; es setzt sie voraus (Eingaben `zulaessig`, `art`).
* Die Revisionsschrift wird auf Inhaltserfordernisse geprüft; das Erfordernis Z 3 (Vorbringen zu den Gründen des § 503 Z 1 und 2) gilt nur, wenn solche Gründe geltend gemacht werden, Z 5 nur bei der außerordentlichen Revision (Annahme des Modells, der Text sagt es für Z 3 nicht eigens).

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Revisionserhebung505.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 118 Mutanten, 98 gültig, 93 getötet, 5 überlebt, 20 ungültig (Fehler in einer Definition). Alle 5 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Im ersten Lauf überlebten vier echte Lücken: die Grenze der Einbringung bei unentschiedenem Antrag (`<` statt `≤`), die Beantwortung am Tag des Fristbeginns (`≤` statt `<`), die Verneinung des Falls des § 508 Abs 1 in `vorlageNachRechtsprechung507b` und ein Feld der vollständigen Revisionsschrift (`vollstaendigeRevisionsschrift`, nur bei außerordentlicher Revision mit Z 3 und Abs 2 geprüft). Der Satz `grenzfaelle505_beispiele` tötet alle vier.

Sätze ohne brechenden Mutanten (anmeldung505_beispiele, revisionsfrist_verlaengerung_unerheblich, revisionsschrift_fehlende_unterschrift, rechtsruege506_beispiele, zustellung507_beispiele, einwendung507_beispiele): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: anmeldungErforderlich, revisionsfristBeginn, rechtsruegeDargelegt, zustellungDerRevisionsschriftZuVerfuegen, einwendungMoeglich, beginntMitAnlass. Dafür 11 Handmutanten (Ausgang-Literale und Hilfsfunktionen wie bei § 502, bei `revisionsfristBeginn`, `beginntMitAnlass` und `Revisionserhebung505.rechtsruegeDargelegt` die Weiterleitung ersetzt): alle gültig und getötet.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def hemmungNachWortlaut --def ausserordentlicheRevisionErhebbar --def zurueckweisungDurchErstgericht507`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert (Vollstreckbarkeit bei außerordentlicher Revision unabhängig von der Rechtzeitigkeit `ausgeschlossen`, `grenzeRevisionZulassung` statt des Literals, Satz zur Unerheblichkeit des Gegenstands): 14 Mutanten, 13 gültig, 11 getötet, 2 überlebt, 1 ungültig. Beide Überlebenden sind gleichwertig (vertauschte Operanden der kommutativen `Wertung.oder`). Handmutanten (alle gültig und getötet): `hemmungNachWortlaut` mit `.nichtGeregelt` statt `.ausgeschlossen` bei der Vollstreckbarkeit, mit immer `.besteht` bei der Rechtskraft und mit der früheren Fassung (Vollstreckbarkeit nur bei Rechtzeitigkeit); `ausserordentlicheRevisionErhebbar` mit `≤` statt `<` und mit `Ausgang.ausWertung` statt `notwendigeBedingung`; `zurueckweisungDurchErstgericht507` mit einem Parameter `_g`, der das Ergebnis ändert (bricht `zurueckweisung507_gegenstand_unerheblich`).

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def revisionsfristEnde --def revisionsfristBeginn --def revisionsfristEndeNachAntrag --def revisionRechtzeitig --def beantwortungsfristEnde507a --def beantwortungRechtzeitig507a`, `-j 2`):** Die Fristen rechnen seitdem mit der Hemmung nach § 222 (`Notfristlage`): 31 Mutanten, 20 gültig, 20 getötet, 0 überlebt, 11 ungültig. `revisionsfristBeginn` hat keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (immer die Zustellung als Beginn: gültig, von `revisionsfrist_verfahrenshilfe` gebrochen).

## Nicht modelliert

Nicht abgebildet sind die Kostenfolgen der Revisionsbeantwortung (RS0043690, RS0035962, RS0035958, RS0123268), Postlauf und Einlangen beim unzuständigen Gericht (RS0041608, RS0041584, RS0043564), die Umdeutung von Anträgen und Rechtsmitteln (RS0123405), die Erhebungen zur Rechtzeitigkeit (RS0036430), der Inhalt der Verbesserung (RS0109506), die Wiedereinsetzung gegen die Versäumung der Beantwortungsfrist (RS0111775) und der irrtümlich nicht zugestellte Fristbeginn (RS0123701).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 505 bis 507b ZPO, OGH RS0117835, RS0041838, RS0043654, RS0107501, RS0043605, RS0043603, RS0043688, RS0109623 | `revisionsfrist505_beispiele`, `hemmung_wortlaut_und_rechtsprechung`, `aoRevision505_beispiele`, `revisionsschrift506_beispiele`, `beantwortung507a_beispiele`, `vorlage507b_beispiele`

namespace AustrianLawLean.ZPO.Revisionserhebung505

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage notfristEndeTag)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464 beantwortungsfristBeginn)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (Streitigkeit502 ausnahmeAbs5 notwendigeBedingung keineAusnahme grenzeRevisionZulassung)

/-- Die Art der Revision (für §§ 505 bis 507b): die ordentliche Revision (das Berufungsgericht hat sie für zulässig erklärt), der Antrag nach § 508 Abs 1 verbunden mit der ordentlichen Revision und die außerordentliche Revision (§ 505 Abs 4). -/
inductive Revisionsart505 where
  | ordentlich
  | ordentlichMitAntrag508
  | ausserordentlich
  deriving DecidableEq, Repr

/-! ## Erhebung und Anmeldung (§ 505 Abs 1) -/

/-- **§ 505 Abs 1 Satz 1:** Die Revision wird durch Überreichung eines Schriftsatzes (Revisionsschrift) bei dem Prozessgericht erster Instanz erhoben: `besteht`, wenn ein Schriftsatz beim Prozessgericht erster Instanz überreicht wird; sonst ‚nicht geregelt‘ (Postlauf und Einlangen beim unzuständigen Gericht sind nicht modelliert; für die Protokollerklärung siehe § 507 Abs 6).
    * @key p505/abs1/satz1 -/
def revisionErhoben (schriftsatz beimProzessgerichtErsterInstanz : Bool) : Ausgang :=
  if schriftsatz && beimProzessgerichtErsterInstanz then .besteht else .nichtGeregelt

/-- Die Rechtsmittel, bei denen sich die Frage der Anmeldung stellt. -/
inductive Rechtsmittel505 where
  /-- Die Revision (§ 505 Abs 1 Satz 2). -/
  | revision
  /-- Ein anderes Rechtsmittel (etwa die Berufung nach § 461: dort regelt eine eigene Vorschrift die Anmeldung). -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 505 Abs 1 Satz 2:** Einer Anmeldung der Revision bedarf es nicht: Für die Revision ist eine Anmeldung `ausgeschlossen` (nicht erforderlich), für andere Rechtsmittel regelt Abs 1 nichts.
    * @key p505/abs1/satz2 -/
def anmeldungErforderlich : Rechtsmittel505 → Ausgang
  | .revision => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-! ## Revisionsfrist (§ 505 Abs 2) -/

/-- Das Ende der Revisionsfrist: vier Wochen (28 Tage) nach der Zustellung des Berufungserkenntnisses; der Zustellungstag zählt nicht mit, fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten anderen Tag; sie wird nach § 222 gehemmt, soweit die Lage `l` keine Ausnahme des Abs 2 begründet (`Fristberechnung125.notfristEndeTag`).
    * @key p505/abs2/satz1 -/
def revisionsfristEnde (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses : Tag) : Tag :=
  notfristEndeTag k .revision l zustellungDesBerufungserkenntnisses 28

/-- **§ 505 Abs 2 Satz 2 (mit § 464 Abs 3):** Beginn der Revisionsfrist nach einem Verfahrenshilfeantrag (Beigebung eines Rechtsanwalts), sinngemäß wie bei der Berufungsbeantwortung (`Berufungsbeantwortung468.beantwortungsfristBeginn`: vier Wochen = 28 Tage): ein innerhalb der Frist gestellter Antrag verschiebt den Beginn auf die Zustellung des Bescheids und der Urteilsausfertigung an den beigegebenen Anwalt oder bei Abweisung auf die Rechtskraft des Beschlusses (OGH RS0117835); `none`, solange der Beginn nicht feststeht.
    * @key p505/abs2/satz2 -/
def revisionsfristBeginn (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses : Tag) (a : Antrag464) : Option Tag :=
  beantwortungsfristBeginn k l zustellungDesBerufungserkenntnisses a

/-- Das Ende der Revisionsfrist unter Berücksichtigung der Verfahrenshilfe (`revisionsfristBeginn`); `none`, solange der Beginn nicht feststeht.
    * @key p505/abs2/satz1
    * @key p505/abs2/satz2 -/
def revisionsfristEndeNachAntrag (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses : Tag) (a : Antrag464) : Option Tag :=
  (revisionsfristBeginn k l zustellungDesBerufungserkenntnisses a).map fun b => notfristEndeTag k .revision l b 28

/-- **§ 505 Abs 2 (Rechtzeitigkeit und Verlängerung):** Die Revision ist rechtzeitig, wenn sie vom Zustellungstag an bis einschließlich zum Fristende (nach Verfahrenshilfe) eingebracht wird: `besteht`; später `ausgeschlossen`; vor der Zustellung ‚nicht geregelt‘; hängt der Beginn an einem unentschiedenen Antrag, `offen` (innerhalb der Frist ohne Antrag `besteht`). Die Frist ‚kann nicht verlängert werden‘: Eine gewährte Verlängerung (`_verlaengerungGewaehrt`) ist unerheblich (Satz `revisionsfrist_verlaengerung_unerheblich`).
    * @key p505/abs2/satz1
    * @key p505/abs2/satz2 -/
def revisionRechtzeitig (k : Fristkalender) (l : Notfristlage) (zustellungDesBerufungserkenntnisses einbringung : Tag) (a : Antrag464)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  if einbringung < zustellungDesBerufungserkenntnisses then .nichtGeregelt
  else match revisionsfristEndeNachAntrag k l zustellungDesBerufungserkenntnisses a with
    | none => if einbringung ≤ revisionsfristEnde k l zustellungDesBerufungserkenntnisses then .besteht else .offen
    | some ende => if einbringung ≤ ende then .besteht else .ausgeschlossen

/-! ## Hemmung und außerordentliche Revision (§ 505 Abs 3 und 4) -/

/-- Die Wirkungen der Revision auf das angefochtene Urteil: Hemmung von Rechtskraft und Vollstreckbarkeit. -/
structure Hemmung505 where
  /-- Der Eintritt der Rechtskraft wird gehemmt. -/
  rechtskraft : Ausgang
  /-- Der Eintritt der Vollstreckbarkeit wird gehemmt. -/
  vollstreckbarkeit : Ausgang
  deriving DecidableEq, Repr

/-- **§ 505 Abs 3 (Wortlaut) und Abs 4 Satz 2:** Durch die rechtzeitige Erhebung einer ordentlichen Revision oder eines Antrags nach § 508 Abs 1 verbunden mit einer ordentlichen Revision wird der Eintritt der Rechtskraft und Vollstreckbarkeit im Umfang der Revisionsanträge gehemmt (beides `besteht`); die Erhebung einer außerordentlichen Revision hemmt nicht den Eintritt der Vollstreckbarkeit (`ausgeschlossen`), und zwar unabhängig von der Rechtzeitigkeit (Satz 2 nennt sie nicht), sondern nur den der Rechtskraft (`besteht`, bei rechtzeitiger Erhebung nach Abs 3). Eine verspätete Revision hemmt die Rechtskraft nach dem Wortlaut nicht (Abs 3 sagt ‚rechtzeitig‘: ‚nicht geregelt‘).
    * @key p505/abs3
    * @key p505/abs4/satz2 -/
def hemmungNachWortlaut (art : Revisionsart505) (rechtzeitig : Bool) : Hemmung505 :=
  match art with
  | .ordentlich => if rechtzeitig then ⟨.besteht, .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩
  | .ordentlichMitAntrag508 => if rechtzeitig then ⟨.besteht, .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩
  | .ausserordentlich => ⟨if rechtzeitig then .besteht else .nichtGeregelt, .ausgeschlossen⟩

/-- Die Hemmung nach der Rechtsprechung (OGH RS0041838): Ein unzulässiges Rechtsmittel kann den Eintritt der Rechtskraft nicht hindern; ist es unzulässig (`nein`), hemmt es nicht (beide `ausgeschlossen`); ist die Zulässigkeit offen, bleibt die Hemmung offen (beide `offen`), soweit der Wortlaut sie anordnet; sonst gilt der Wortlaut.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 505 Abs 3. -/
def hemmungNachRechtsprechung (art : Revisionsart505) (rechtzeitig : Bool) (zulaessig : Wertung) : Hemmung505 :=
  match zulaessig with
  | .ja => hemmungNachWortlaut art rechtzeitig
  | .nein => ⟨.ausgeschlossen, .ausgeschlossen⟩
  | .offen =>
      let h := hemmungNachWortlaut art rechtzeitig
      ⟨if h.rechtskraft = .besteht then .offen else h.rechtskraft, if h.vollstreckbarkeit = .besteht then .offen else h.vollstreckbarkeit⟩

/-- **§ 505 Abs 4 Satz 1:** Hat das Berufungsgericht ausgesprochen, dass die ordentliche Revision nicht nach § 502 Abs 1 zulässig ist, so kann ‚nur‘ in Streitigkeiten nach § 502 Abs 5 und in solchen, in denen der Entscheidungsgegenstand insgesamt 30 000 Euro übersteigt, dennoch eine Revision erhoben werden (außerordentliche Revision). Notwendige Bedingung: Weder Abs-5-Streitigkeit noch Entscheidungsgegenstand über 30 000 Euro: `ausgeschlossen`; sonst folgt daraus allein nichts (‚nicht geregelt‘), offen, wenn die Streitigkeit offen ist. Ohne den Ausspruch regelt Satz 1 nichts.
    * @key p505/abs4/satz1 -/
def ausserordentlicheRevisionErhebbar (fuerNichtZulaessigErklaert : Bool) (entscheidungsgegenstand : Nat) (s : Streitigkeit502) : Ausgang :=
  if fuerNichtZulaessigErklaert then
    notwendigeBedingung (Wertung.oder (ausnahmeAbs5 s) (if grenzeRevisionZulassung < entscheidungsgegenstand then .ja else .nein))
  else .nichtGeregelt

/-! ## Revisionsschrift (§ 506) -/

/-- Die Erfordernisse der Revisionsschrift nach § 506 Abs 1 Z 1 bis 5 und Abs 2. Die Felder sind Wertungen ohne Voreinstellung (ob das Erfordernis aus dem Schriftsatz verlässlich erkennbar ist, ist Auslegung); die Unterschrift eines Rechtsanwalts ist eine Tatsache. -/
structure Revisionsschrift506 where
  /-- Z 1: Die Bezeichnung des Urteils, gegen das die Revision gerichtet ist. -/
  urteilBezeichnet : Wertung
  /-- Z 2: Die bestimmte Erklärung, inwieweit das Urteil angefochten wird. -/
  anfechtungsumfang : Wertung
  /-- Z 2: Die ebenso bestimmte kurze Bezeichnung der Gründe der Anfechtung (Revisionsgründe). -/
  revisionsgruende : Wertung
  /-- Z 2: Die Erklärung, ob Aufhebung oder Abänderung und welche beantragt wird (Revisionsantrag). -/
  revisionsantrag : Wertung
  /-- Z 3: Das tatsächliche Vorbringen und die Beweismittel zu den Revisionsgründen des § 503 Z 1 und 2. -/
  tatsachenvorbringenZuZ1Z2 : Wertung
  /-- Z 4: Die Unterschrift eines Rechtsanwalts. -/
  unterschriftEinesRechtsanwalts : Bool
  /-- Z 5: Bei einer außerordentlichen Revision gesondert die Gründe, warum entgegen dem Ausspruch des Berufungsgerichts nach § 502 Abs 1 die Revision für zulässig erachtet wird. -/
  zulassungsgruendeGesondert : Wertung
  /-- Abs 2: Bei Geltendmachung des Revisionsgrundes des § 503 Z 4 ist dargelegt, aus welchen Gründen die rechtliche Beurteilung unrichtig erscheint. -/
  rechtsruegeDargelegt : Wertung

/-- Die Wertung der Revisionsschrift: alle für diese Revision geforderten Erfordernisse erfüllt (`ja`), eines feststehend nicht erfüllt (`nein`), sonst `offen`. Z 3 gilt nur, wenn Gründe des § 503 Z 1 oder 2 geltend gemacht werden (`gruendeZ1Z2Geltend`), Z 5 nur bei der außerordentlichen Revision, Abs 2 nur bei Geltendmachung des § 503 Z 4 (`gruendeZ4Geltend`) (Annahmen des Modells).
    * Keine eigene Stelle; Zusammenführung zu `revisionsschriftErfuellt`. -/
def erfordernisseErfuellt (art : Revisionsart505) (gruendeZ1Z2Geltend gruendeZ4Geltend : Bool) (r : Revisionsschrift506) : Wertung :=
  Wertung.und r.urteilBezeichnet
    (Wertung.und r.anfechtungsumfang
      (Wertung.und r.revisionsgruende
        (Wertung.und r.revisionsantrag
          (Wertung.und (if gruendeZ1Z2Geltend then r.tatsachenvorbringenZuZ1Z2 else .ja)
            (Wertung.und (if art = .ausserordentlich then r.zulassungsgruendeGesondert else .ja)
              (if gruendeZ4Geltend then r.rechtsruegeDargelegt else .ja))))))

/-- **§ 506 Abs 1 Satz 1, Z 1 bis 5 und Abs 2:** Die Revisionsschrift muss nebst den allgemeinen Erfordernissen eines Schriftsatzes enthalten: das Urteil (Z 1), Umfang, Gründe und Antrag (Z 2), Tatsachenvorbringen und Beweismittel zu den Gründen des § 503 Z 1 und 2 (Z 3), die Unterschrift eines Rechtsanwalts (Z 4), bei der außerordentlichen Revision die Gründe der Zulässigkeit (Z 5) und bei der Rechtsrüge die Darlegung ohne Weitläufigkeiten (Abs 2): `besteht`, wenn alles erfüllt ist; `ausgeschlossen` (Formgebrechen; §§ 84, 85), wenn die Unterschrift fehlt oder ein Erfordernis feststehend fehlt; sonst `offen`. ‚Ohne Weitläufigkeiten‘ ist keine Voraussetzung, die das Modell prüft.
    * @key p506/abs1/satz1
    * @key p506/abs1/z1
    * @key p506/abs1/z2
    * @key p506/abs1/z3
    * @key p506/abs1/z4
    * @key p506/abs1/z5
    * @key p506/abs2 -/
def revisionsschriftErfuellt (art : Revisionsart505) (gruendeZ1Z2Geltend gruendeZ4Geltend : Bool) (r : Revisionsschrift506) : Ausgang :=
  AustrianLawLean.ZPO.Berufung461.ausgangDerBerufungsschrift r.unterschriftEinesRechtsanwalts
    (erfordernisseErfuellt art gruendeZ1Z2Geltend gruendeZ4Geltend r)

/-- Die Rechtsrüge ist nur gesetzmäßig ausgeführt, wenn dargelegt wird, aus welchen Gründen die rechtliche Beurteilung unrichtig erscheint, ausgehend vom festgestellten Sachverhalt (OGH RS0043605, RS0043603): `ja` ⇒ `besteht`; die bloße Behauptung (`nein`) ⇒ `ausgeschlossen`; `offen` ⇒ `offen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 506 Abs 2. -/
def rechtsruegeDargelegt (dargelegtAusgehendVomFestgestelltenSachverhalt : Wertung) : Ausgang :=
  AustrianLawLean.ZPO.FristenFestsetzung.befugnis dargelegtAusgehendVomFestgestelltenSachverhalt

/-- Eine Zulassungsbeschwerde, die sich in der bloßen Rüge erschöpft, das Berufungsgericht habe die Rechtsfrage unrichtig gelöst, lässt die Prüfung nach § 502 Abs 1 unmöglich (OGH RS0043654): `ausgeschlossen`; sonst ‚nicht geregelt‘ (der Rechtssatz sagt nicht, dass jede andere Begründung genügt).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 506 Abs 1 Z 5. -/
def zulassungsbeschwerdePruefbar (erschoepftSichInRuegeUnrichtigerLoesung : Bool) : Ausgang :=
  if erschoepftSichInRuegeUnrichtigerLoesung then .ausgeschlossen else .nichtGeregelt

/-- Das Revisionsgericht beschränkt sich bei der außerordentlichen Revision auf die in der Zulassungsbeschwerde angeführten Gründe (OGH RS0107501): Ein dort nicht angeführter Grund wird nicht berücksichtigt (`ausgeschlossen`); ein angeführter folgt daraus nicht schon (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 506 Abs 1 Z 5. -/
def zulassungsgrundBeruecksichtigt (inZulassungsbeschwerdeAngefuehrt : Bool) : Ausgang :=
  if inZulassungsbeschwerdeAngefuehrt then .nichtGeregelt else .ausgeschlossen

/-! ## Vorprüfung durch das Erstgericht, Zustellung, Einwendungen, Beantwortung (§ 507) -/

/-- Der Gegenstand der Vorprüfung nach § 507 Abs 1. -/
inductive Gegenstand507 where
  /-- Eine ordentliche Revision. -/
  | ordentlicheRevision
  /-- Ein Antrag nach § 508 Abs 1, verbunden mit einer ordentlichen Revision. -/
  | antragNach508VerbundenMitOrdentlicherRevision
  deriving DecidableEq, Repr

/-- **§ 507 Abs 1:** Das Prozessgericht erster Instanz hat Revisionen zurückzuweisen, die verspätet oder aus einem anderen Grund als dem nach § 502 Abs 1 unzulässig sind; dasselbe gilt für Anträge nach § 508 Abs 1, die mit einer ordentlichen Revision verbunden sind: `besteht` (Pflicht), wenn einer der beiden Gründe feststeht, auch bei offener Wertung des anderen; `nichtGeregelt`, wenn keiner feststeht; ist die Unzulässigkeit allein auf § 502 Abs 1 gestützt, regelt Abs 1 nichts. Der Gegenstand (`_g`: ordentliche Revision oder Antrag nach § 508 Abs 1 verbunden mit ihr) ist unerheblich, weil Abs 1 für beide dasselbe anordnet (Satz `zurueckweisung507_gegenstand_unerheblich`).
    * @key p507/abs1 -/
def zurueckweisungDurchErstgericht507 (_g : Gegenstand507) (verspaetet unzulaessigAusAnderemGrund : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder verspaetet unzulaessigAusAnderemGrund)

/-- Eine trotz absoluten Unzulässigkeitsausspruchs erhobene außerordentliche Revision ist vom Erstgericht nicht nach § 507 Abs 1 zurückzuweisen, sondern nach § 507b Abs 3 sofort und unmittelbar dem Obersten Gerichtshof vorzulegen (Landesgericht, RFE0000038): `ausgeschlossen`, wenn es sich um eine außerordentliche Revision trotz absoluten Unzulässigkeitsausspruchs handelt; sonst ‚nicht geregelt‘ (Eingabe `absoluterUnzulaessigkeitsausspruch`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 507 Abs 1 (ein Landesgericht). -/
def zurueckweisungAoRevisionDurchErstgericht (ausserordentlicheRevision absoluterUnzulaessigkeitsausspruch : Bool) : Ausgang :=
  if ausserordentlicheRevision && absoluterUnzulaessigkeitsausspruch then .ausgeschlossen else .nichtGeregelt

/-- **§ 507 Abs 2:** Findet das Prozessgericht erster Instanz keinen Anlass zur Zurückweisung, hat es die Zustellung der Revisionsschrift (oder des Antrags nach § 508 Abs 1 verbunden mit der Revisionsschrift) an den Gegner zu verfügen: `besteht`, wenn kein Anlass besteht (`nein`); besteht einer (`ja`), regelt Abs 2 nichts (‚nicht geregelt‘); offen bleibt offen.
    * @key p507/abs2 -/
def zustellungDerRevisionsschriftZuVerfuegen (anlassZurZurueckweisung : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.nicht anlassZurZurueckweisung)

/-- Die Wege, auf denen der Revisionsgegner Einwendungen gegen Rechtzeitigkeit oder Zulässigkeit geltend machen kann. -/
inductive Weg507 where
  | rekurs
  | revisionsbeantwortung
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 507 Abs 3:** Einwendungen gegen die Rechtzeitigkeit oder Zulässigkeit einer Revision kann der Revisionsgegner nicht durch Rekurs, sondern ‚nur‘ in der Revisionsbeantwortung geltend machen: `besteht` in der Revisionsbeantwortung, `ausgeschlossen` auf jedem anderen Weg (Rekurs und sonstiger Weg).
    * @key p507/abs3 -/
def einwendungMoeglich : Weg507 → Ausgang
  | .revisionsbeantwortung => .besteht
  | .rekurs => .ausgeschlossen
  | .sonstiger => .ausgeschlossen

/-- Die Erfordernisse der Revisionsbeantwortung nach § 507 Abs 4 Satz 1 und 2: § 506 sinngemäß, ausgenommen Abs 1 Z 1 und 2. Z 4 (Unterschrift eines Rechtsanwalts) ist eine Tatsache; ob Z 3, Z 5 und Abs 2 sinngemäß zu erfüllen sind und erfüllt werden, ist eine Wertung der Eingabe (Wortlautfrage, siehe Spannungen). -/
structure Beantwortungserfordernisse507 where
  /-- § 506 Abs 1 Z 3 sinngemäß. -/
  z3Sinngemaess : Wertung
  /-- § 506 Abs 1 Z 5 sinngemäß. -/
  z5Sinngemaess : Wertung
  /-- § 506 Abs 2 sinngemäß. -/
  abs2Sinngemaess : Wertung
  /-- Z 4: Unterschrift eines Rechtsanwalts. -/
  unterschriftEinesRechtsanwalts : Bool

/-- **§ 507 Abs 4 Satz 1 und 2:** Auf die Revisionsbeantwortung finden die Bestimmungen des § 506 mit Ausnahme der in Abs 1 Z 1 und 2 angegebenen Erfordernisse sinngemäße Anwendung: Fehlt die Unterschrift eines Rechtsanwalts, ist sie mangelhaft (`ausgeschlossen`); sonst bestimmt die Wertung von Z 3, Z 5 und Abs 2 den Ausgang (`ja` ⇒ `besteht`, `nein` ⇒ `ausgeschlossen`, `offen` ⇒ `offen`).
    * @key p507/abs4/satz1
    * @key p507/abs4/satz2 -/
def revisionsbeantwortungErfuellt (e : Beantwortungserfordernisse507) : Ausgang :=
  AustrianLawLean.ZPO.Berufung461.ausgangDerBerufungsschrift e.unterschriftEinesRechtsanwalts
    (Wertung.und e.z3Sinngemaess (Wertung.und e.z5Sinngemaess e.abs2Sinngemaess))

/-- **§ 507 Abs 4 Satz 3:** Neue Tatsachen und Beweise, die der Revisionsgegner zur Widerlegung der Revisionsgründe benützen will, werden nur berücksichtigt, soweit sie bereits in der Revisionsbeantwortung angeführt sind. Notwendige Bedingung: Dient das Vorbringen der Widerlegung (`ja`) und ist es nicht angeführt, ist die Berücksichtigung `ausgeschlossen`; ist es angeführt, folgt daraus allein nichts (‚nicht geregelt‘); dient es nicht der Widerlegung (`nein`), regelt Satz 3 nichts.
    * @key p507/abs4/satz3 -/
def neuesVorbringenDesRevisionsgegners (inBeantwortungAngefuehrt : Bool) (dientDerWiderlegung : Wertung) : Ausgang :=
  match dientDerWiderlegung with
  | .nein => .nichtGeregelt
  | .offen => if inBeantwortungAngefuehrt then .nichtGeregelt else .offen
  | .ja => if inBeantwortungAngefuehrt then .nichtGeregelt else .ausgeschlossen

/-- **§ 507 Abs 5:** Von der Einbringung der Revisionsbeantwortung ist der Revisionswerber durch Mitteilung eines Exemplars zu verständigen: `besteht`, wenn eine Beantwortung eingebracht wurde; sonst regelt Abs 5 nichts.
    * @key p507/abs5 -/
def verstaendigungDesRevisionswerbers (beantwortungEingebracht : Bool) : Ausgang :=
  if beantwortungEingebracht then .besteht else .nichtGeregelt

/-- **§ 507 Abs 6:** Die Überreichung der Revisionsschrift und Revisionsbeantwortung kann nicht durch Erklärungen zu gerichtlichem Protokoll ersetzt werden: Erfolgt nur eine Protokollerklärung, ist die Überreichung `ausgeschlossen` ersetzt; sonst regelt Abs 6 nichts.
    * @key p507/abs6 -/
def ersatzDurchProtokollErklaerung (nurZuProtokollErklaert : Bool) : Ausgang :=
  if nurZuProtokollErklaert then .ausgeschlossen else .nichtGeregelt

/-! ## Revisionsbeantwortung: Frist, Beginn, Einbringungsort (§ 507a) -/

/-- Der Anlass, an dem die Notfrist des § 507a Abs 2 beginnt (mit dem Tag der Zustellung). -/
inductive Beginnanlass507a where
  /-- Zustellung der Revisionsschrift durch das Prozessgericht (Z 1). -/
  | zustellungDerRevisionsschrift (tag : Tag)
  /-- Zustellung der Mitteilung des Berufungsgerichts, dass die Beantwortung freigestellt wird (Z 2, § 508 Abs 5). -/
  | mitteilungDesBerufungsgerichts (tag : Tag)
  /-- Zustellung der Mitteilung des Obersten Gerichtshofs, dass die Beantwortung freigestellt wird (Z 3, § 508a Abs 2). -/
  | mitteilungDesRevisionsgerichts (tag : Tag)
  deriving DecidableEq, Repr

/-- **§ 507a Abs 2 Satz 1, Z 1 bis 3:** Die Frist beginnt bei der ordentlichen Revision mit der Zustellung der Revisionsschrift durch das Prozessgericht, im Fall des Antrags nach § 508 Abs 1 verbunden mit einer ordentlichen Revision mit der Zustellung der Mitteilung des Berufungsgerichts und bei einer außerordentlichen Revision mit der Zustellung der Mitteilung des Obersten Gerichtshofs: der Tag, an dem sie beginnt (`some`); passt der Anlass nicht zur Art der Revision, steht der Beginn nicht fest (`none`).
    * @key p507a/abs2 -/
def fristbeginn507a : Revisionsart505 → Beginnanlass507a → Option Tag
  | .ordentlich, .zustellungDerRevisionsschrift t => some t
  | .ordentlichMitAntrag508, .mitteilungDesBerufungsgerichts t => some t
  | .ausserordentlich, .mitteilungDesRevisionsgerichts t => some t
  | _, _ => none

/-- **§ 507a Abs 1 und Abs 5 (mit § 464 Abs 3):** Das Ende der Notfrist von vier Wochen (28 Tage) für die Revisionsbeantwortung ab dem Anlass nach Abs 2, mit Verfahrenshilfe wie bei der Berufungsbeantwortung; `none`, solange der Beginn nicht feststeht.
    * @key p507a/abs1
    * @key p507a/abs5 -/
def beantwortungsfristEnde507a (k : Fristkalender) (l : Notfristlage) (art : Revisionsart505) (anlass : Beginnanlass507a) (a : Antrag464) : Option Tag :=
  (fristbeginn507a art anlass).bind fun b => (beantwortungsfristBeginn k l b a).map fun s => notfristEndeTag k .revision l s 28

/-- **§ 507a Abs 1:** Dem Revisionsgegner steht es frei, binnen der Notfrist von vier Wochen eine Revisionsbeantwortung zu überreichen: `besteht`, wenn sie ab dem Beginn bis einschließlich zum Fristende eingebracht wird; später `ausgeschlossen`; vor dem Beginn oder bei unbekanntem Beginn ‚nicht geregelt‘ (vor der Freistellung eingebrachte Beantwortungen: § 508 Abs 5 Satz 2).
    * @key p507a/abs1 -/
def beantwortungRechtzeitig507a (k : Fristkalender) (l : Notfristlage) (art : Revisionsart505) (anlass : Beginnanlass507a) (a : Antrag464) (einbringung : Tag) : Ausgang :=
  match fristbeginn507a art anlass, beantwortungsfristEnde507a k l art anlass a with
  | some b, some ende => if einbringung < b then .nichtGeregelt else if einbringung ≤ ende then .besteht else .ausgeschlossen
  | some _, none => .offen
  | none, _ => .nichtGeregelt

/-- Eine verspätete Revisionsbeantwortung ist nicht zu beachten, aber auch nicht zurückzuweisen (OGH RS0043688): Verspätet (`ausgeschlossen` nach `beantwortungRechtzeitig507a`) ⇒ nicht zu beachten (`ausgeschlossen`); sonst regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 507a Abs 1. -/
def verspaeteteBeantwortungBeachtlich (rechtzeitigkeit : Ausgang) : Ausgang :=
  if rechtzeitigkeit = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt

/-- Die Gerichte, bei denen die Revisionsbeantwortung einzubringen ist. -/
inductive Gericht507a where
  | berufungsgericht
  | revisionsgericht
  | prozessgerichtErsterInstanz
  deriving DecidableEq, Repr

/-- **§ 507a Abs 3 und 4:** Die Revisionsbeantwortung ist beim Berufungsgericht einzubringen, wenn dieses nach § 508 Abs 5 freigestellt hat (Z 1), beim Revisionsgericht, wenn dieses nach § 508a Abs 2 freigestellt hat (Z 2), sonst beim Prozessgericht erster Instanz (Z 3). Für die Behandlung tritt im Fall der Z 1 das Berufungsgericht, im Fall der Z 2 das Revisionsgericht an die Stelle des Prozessgerichts erster Instanz (Abs 4): Das Gericht, bei dem einzubringen ist, behandelt sie auch (OGH RS0043678: für die Rechtzeitigkeit zählt das Einlangen bei diesem Gericht). Haben beide Gerichte freigestellt (kein vorgesehener Fall), gilt Z 1.
    * @key p507a/abs3/satz1
    * @key p507a/abs3/z1
    * @key p507a/abs3/z2
    * @key p507a/abs3/z3
    * @key p507a/abs4 -/
def fuerBeantwortungZustaendig (freigestelltNach508Abs5 freigestelltNach508aAbs2 : Bool) : Gericht507a :=
  if freigestelltNach508Abs5 then .berufungsgericht
  else if freigestelltNach508aAbs2 then .revisionsgericht
  else .prozessgerichtErsterInstanz

/-- **§ 507a Abs 2 Z 1 bis 3 (Satzanfang):** Die Beantwortungsfrist beginnt je nach Art der Revision (Lesehilfe: ordentlich Z 1, mit Antrag Z 2, außerordentlich Z 3).
    * @key p507a/abs2/satz1
    * @key p507a/abs2/z1
    * @key p507a/abs2/z2
    * @key p507a/abs2/z3 -/
def beginntMitAnlass (art : Revisionsart505) (anlass : Beginnanlass507a) : Bool :=
  (fristbeginn507a art anlass).isSome

/-! ## Vorlage der Revision (§ 507b) -/

/-- Wohin die Revision vorzulegen ist (§ 507b). -/
inductive Vorlage507b where
  /-- Noch nicht vorzulegen (die Beantwortung ist noch offen). -/
  | nochNichtVorzulegen
  /-- Dem Berufungsgericht vorzulegen. -/
  | anBerufungsgericht
  /-- Dem Revisionsgericht sofort und unmittelbar vorzulegen. -/
  | anRevisionsgericht
  deriving DecidableEq, Repr

/-- **§ 507b Abs 1 bis 3:** Die ordentliche Revision legt das Prozessgericht erster Instanz nach der Erstattung der Beantwortung oder nach fruchtlosem Ablauf der Frist dem Berufungsgericht vor (Abs 1), der Antrag nach § 508 Abs 1 mit ordentlicher Revision ist dem Berufungsgericht sofort vorzulegen (Abs 2), eine außerordentliche Revision dem Revisionsgericht sofort und unmittelbar (Abs 3).
    * @key p507b/abs1
    * @key p507b/abs2
    * @key p507b/abs3 -/
def vorlageNach507b (art : Revisionsart505) (beantwortungErstattetOderFristFruchtlosAbgelaufen : Bool) : Vorlage507b :=
  match art with
  | .ordentlich => if beantwortungErstattetOderFristFruchtlosAbgelaufen then .anBerufungsgericht else .nochNichtVorzulegen
  | .ordentlichMitAntrag508 => .anBerufungsgericht
  | .ausserordentlich => .anRevisionsgericht

/-- Die Vorlage nach der Rechtsprechung (OGH RS0109620, RS0109623): Liegt ein Fall des § 508 Abs 1 (oder § 528 Abs 2 Z 1a, Abs 2a) vor, ist das Rechtsmittel dem Gericht zweiter Instanz vorzulegen, auch wenn es als ‚außerordentlich‘ bezeichnet wird und an den Obersten Gerichtshof gerichtet ist; sonst entscheidet die Art des Rechtsmittels (`vorlageNach507b`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 507b Abs 2. -/
def vorlageNachRechtsprechung507b (bezeichnetAls : Revisionsart505) (liegtFallDes508Abs1Vor : Bool)
    (beantwortungErstattetOderFristFruchtlosAbgelaufen : Bool) : Vorlage507b :=
  if liegtFallDes508Abs1Vor then .anBerufungsgericht else vorlageNach507b bezeichnetAls beantwortungErstattetOderFristFruchtlosAbgelaufen

/-- **§ 507b Abs 4:** Ordentliche Revisionen, die verspätet oder aus einem anderen Grund als dem nach § 502 Abs 1 unzulässig sind, hat das Berufungsgericht zurückzuweisen, wenn das Prozessgericht erster Instanz dies noch nicht getan hat; dies vorbehaltlich des § 508: `besteht` (Pflicht) für die ordentliche Revision, wenn ein Grund feststeht und das Erstgericht noch nicht zurückgewiesen hat; hat es zurückgewiesen oder liegt kein Grund vor oder ist die Revision keine ordentliche Revision (für den Antrag nach § 508 gilt § 508), regelt Abs 4 nichts.
    * @key p507b/abs4 -/
def zurueckweisungDurchBerufungsgericht507b (art : Revisionsart505) (verspaetet unzulaessigAusAnderemGrund : Wertung) (erstgerichtHatZurueckgewiesen : Bool) : Ausgang :=
  if art = .ordentlich && !erstgerichtHatZurueckgewiesen then Ausgang.ausWertung (Wertung.oder verspaetet unzulaessigAusAnderemGrund)
  else .nichtGeregelt

/-! ## Sätze -/

theorem erhebung505_beispiele :
    revisionErhoben true true = .besteht ∧ revisionErhoben true false = .nichtGeregelt ∧ revisionErhoben false true = .nichtGeregelt := by decide

theorem anmeldung505_beispiele :
    anmeldungErforderlich .revision = .ausgeschlossen ∧ anmeldungErforderlich .anderes = .nichtGeregelt := by decide

/-- Zustellung des Berufungserkenntnisses am 27. 11. 2026: vier Wochen enden am Freitag, 25. 12. (Feiertag); der 26. 12. ist Feiertag und Samstag, der 27. 12. ein Sonntag: Die Frist endet am Montag, 28. 12. 2026. Zustellung am 3. 12.: Ende am 31. 12. -/
theorem revisionsfrist505_beispiele :
    revisionsfristEnde kalender2026 .ohneHemmung (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    revisionsfristEnde kalender2026 .ohneHemmung (tagNr 2026 12 3) = tagNr 2026 12 31 ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner false = .besteht ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 29) .keiner false = .ausgeschlossen ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 11 27) .keiner false = .besteht ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 11 26) .keiner false = .nichtGeregelt := by decide

/-- Verfahrenshilfe (§ 505 Abs 2 mit § 464 Abs 3): Eine am 30. 12. 2026 eingebrachte Revision ist ohne Antrag verspätet, bei einem am 1. 12. gestellten und am 2. 12. rechtskräftig abgewiesenen Antrag rechtzeitig (neuer Beginn 2. 12., Ende 30. 12.); ein unentschiedener rechtzeitiger Antrag lässt es offen. -/
theorem revisionsfrist_verfahrenshilfe :
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) .keiner false = .ausgeschlossen ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) false = .besteht ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 31) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) false = .ausgeschlossen ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 30) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .offen ∧
    revisionsfristBeginn kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 14)) = some (tagNr 2026 12 14) ∧
    revisionsfristEndeNachAntrag kalender2026 .ohneHemmung (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) = some (tagNr 2026 12 30) := by decide

/-- Die Frist kann nicht verlängert werden: Eine gewährte Verlängerung ändert das Ergebnis nicht. -/
theorem revisionsfrist_verlaengerung_unerheblich (k : Fristkalender) (l : Notfristlage) (z e : Tag) (a : Antrag464) :
    revisionRechtzeitig k l z e a true = revisionRechtzeitig k l z e a false := rfl

/-- Die Revisionsfrist rechnet wie die Frist der Berufungsbeantwortung (beide vier Wochen). -/
theorem revisionsfrist_wie_beantwortungsfrist (k : Fristkalender) (l : Notfristlage) (z : Tag) :
    revisionsfristEnde k l z = AustrianLawLean.ZPO.Berufungsbeantwortung468.beantwortungsfristEnde k l z := rfl

/-- Hemmung nach § 222 (Revisionsverfahren): Zustellung des Berufungserkenntnisses am 1. Juli 2026: im gewöhnlichen Verfahren Ende 1. September 2026,
    gegen ein Versäumungs- oder Anerkenntnisurteil 29. Juli; Zustellung am 27. November 2026: Ende 8. Jänner 2027. Die Beantwortung nach § 507a
    rechnet mit derselben Lage. -/
theorem revisionsfrist_hemmung222 :
    revisionsfristEnde kalender2026 .gewoehnlich (tagNr 2026 7 1) = tagNr 2026 9 1 ∧
    revisionsfristEnde kalender2026 ⟨.sonstige, true⟩ (tagNr 2026 7 1) = tagNr 2026 7 29 ∧
    revisionsfristEnde kalender2026 .gewoehnlich (tagNr 2026 11 27) = tagNr 2027 1 8 ∧
    revisionRechtzeitig kalender2026 .gewoehnlich (tagNr 2026 11 27) (tagNr 2027 1 8) .keiner false = .besteht ∧
    revisionRechtzeitig kalender2026 .gewoehnlich (tagNr 2026 11 27) (tagNr 2027 1 9) .keiner false = .ausgeschlossen ∧
    revisionRechtzeitig kalender2026 ⟨.sonstige, true⟩ (tagNr 2026 11 27) (tagNr 2026 12 29) .keiner false = .ausgeschlossen ∧
    beantwortungsfristEnde507a kalender2026 .gewoehnlich .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner =
      some (tagNr 2027 1 8) ∧
    beantwortungRechtzeitig507a kalender2026 .gewoehnlich .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 12 29) =
      .besteht := by
  decide

/-- Brücke zu `Fristberechnung125`: Die Revisionsfrist ist das Ende, das `notfristEndeImVerfahren` für das Revisionsverfahren liefert. -/
theorem revisionsfrist_wie_notfristEndeImVerfahren (k : Fristkalender) (l : Notfristlage) (z : Tag) :
    Fristberechnung125.notfristEndeImVerfahren k .revision l.art l.gegenVersaeumnisOderAnerkenntnisurteil z 28 = .am (revisionsfristEnde k l z) :=
  Fristberechnung125.notfristEndeTag_wie_im_verfahren k .revision l z 28

theorem hemmung505_beispiele :
    hemmungNachWortlaut .ordentlich true = ⟨.besteht, .besteht⟩ ∧
    hemmungNachWortlaut .ordentlichMitAntrag508 true = ⟨.besteht, .besteht⟩ ∧
    hemmungNachWortlaut .ausserordentlich true = ⟨.besteht, .ausgeschlossen⟩ ∧
    hemmungNachWortlaut .ordentlich false = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    hemmungNachWortlaut .ordentlichMitAntrag508 false = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    hemmungNachWortlaut .ausserordentlich false = ⟨.nichtGeregelt, .ausgeschlossen⟩ := by decide

/-- Abs 4 Satz 2 nennt die Rechtzeitigkeit nicht: Die Erhebung einer außerordentlichen Revision hemmt den Eintritt der Vollstreckbarkeit in keinem Fall (auch nicht bei verspäteter Erhebung); die Rechtskraft hemmt sie nur bei rechtzeitiger Erhebung (Abs 3). -/
theorem ao_vollstreckbarkeit_unabhaengig_von_rechtzeitigkeit :
    (hemmungNachWortlaut .ausserordentlich true).vollstreckbarkeit = .ausgeschlossen ∧
    (hemmungNachWortlaut .ausserordentlich false).vollstreckbarkeit = .ausgeschlossen ∧
    (hemmungNachWortlaut .ausserordentlich true).rechtskraft = .besteht ∧
    (hemmungNachWortlaut .ausserordentlich false).rechtskraft = .nichtGeregelt := by decide

/-- Wortlaut und Rechtsprechung: Ein rechtzeitiges, aber unzulässiges Rechtsmittel hemmt nach dem Wortlaut (Abs 3 knüpft nur an die Rechtzeitigkeit), nach RS0041838 nicht; bei offener Zulässigkeit bleibt die Hemmung offen. -/
theorem hemmung_wortlaut_und_rechtsprechung :
    hemmungNachWortlaut .ordentlich true ≠ hemmungNachRechtsprechung .ordentlich true .nein ∧
    hemmungNachRechtsprechung .ordentlich true .ja = hemmungNachWortlaut .ordentlich true ∧
    hemmungNachRechtsprechung .ordentlich true .nein = ⟨.ausgeschlossen, .ausgeschlossen⟩ ∧
    hemmungNachRechtsprechung .ordentlich true .offen = ⟨.offen, .offen⟩ ∧
    hemmungNachRechtsprechung .ausserordentlich true .offen = ⟨.offen, .ausgeschlossen⟩ ∧
    hemmungNachRechtsprechung .ordentlich false .offen = ⟨.nichtGeregelt, .nichtGeregelt⟩ := by decide

theorem aoRevision505_beispiele :
    ausserordentlicheRevisionErhebbar true 3000001 keineAusnahme = .nichtGeregelt ∧
    ausserordentlicheRevisionErhebbar true 3000000 keineAusnahme = .ausgeschlossen ∧
    ausserordentlicheRevisionErhebbar true 100 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .nichtGeregelt ∧
    ausserordentlicheRevisionErhebbar true 100 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .offen } = .offen ∧
    ausserordentlicheRevisionErhebbar false 100 keineAusnahme = .nichtGeregelt := by decide

/-- Die Rechtsfolge der Ausnahme: Beide Voraussetzungen der Abs-5-Ausnahme (hier: der Z 2) müssen zusammen vorliegen. -/
theorem aoRevision_nur_mit_ausnahme :
    ausserordentlicheRevisionErhebbar true 100 { keineAusnahme with z2StreitigkeitNachJnZ5 := .ja } = .ausgeschlossen ∧
    ausserordentlicheRevisionErhebbar true 100 { keineAusnahme with z2StreitigkeitNachJnZ5 := .ja, z2KuendigungRaeumungOderBestand := .ja } = .nichtGeregelt := by decide

/-- Die Revisionsschrift mit allen Erfordernissen. -/
def vollstaendigeRevisionsschrift : Revisionsschrift506 := ⟨.ja, .ja, .ja, .ja, .ja, true, .ja, .ja⟩

theorem revisionsschrift506_beispiele :
    revisionsschriftErfuellt .ordentlich true true vollstaendigeRevisionsschrift = .besteht ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with unterschriftEinesRechtsanwalts := false } = .ausgeschlossen ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with revisionsgruende := .nein } = .ausgeschlossen ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with revisionsantrag := .offen } = .offen ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with revisionsantrag := .offen, urteilBezeichnet := .nein } = .ausgeschlossen := by decide

/-- Z 3, Z 5 und Abs 2 verlangt die Schrift nur, wenn die Voraussetzung besteht: Z 3 nur bei Gründen des § 503 Z 1 und 2, Z 5 nur bei der außerordentlichen Revision, Abs 2 nur bei der Rechtsrüge. -/
theorem revisionsschrift_bedingte_erfordernisse :
    revisionsschriftErfuellt .ordentlich false true { vollstaendigeRevisionsschrift with tatsachenvorbringenZuZ1Z2 := .nein } = .besteht ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with tatsachenvorbringenZuZ1Z2 := .nein } = .ausgeschlossen ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with zulassungsgruendeGesondert := .nein } = .besteht ∧
    revisionsschriftErfuellt .ausserordentlich true true { vollstaendigeRevisionsschrift with zulassungsgruendeGesondert := .nein } = .ausgeschlossen ∧
    revisionsschriftErfuellt .ordentlich true false { vollstaendigeRevisionsschrift with rechtsruegeDargelegt := .nein } = .besteht ∧
    revisionsschriftErfuellt .ordentlich true true { vollstaendigeRevisionsschrift with rechtsruegeDargelegt := .nein } = .ausgeschlossen := by decide

/-- Die fehlende Unterschrift eines Rechtsanwalts macht die Schrift mangelhaft, auch wenn alle anderen Erfordernisse offen sind. -/
theorem revisionsschrift_fehlende_unterschrift (art : Revisionsart505) (a b : Bool) (r : Revisionsschrift506)
    (h : r.unterschriftEinesRechtsanwalts = false) :
    revisionsschriftErfuellt art a b r = .ausgeschlossen := by
  simp [revisionsschriftErfuellt, AustrianLawLean.ZPO.Berufung461.ausgangDerBerufungsschrift, h]

theorem rechtsruege506_beispiele :
    rechtsruegeDargelegt .ja = .besteht ∧ rechtsruegeDargelegt .nein = .ausgeschlossen ∧ rechtsruegeDargelegt .offen = .offen := by decide

theorem zulassungsbeschwerde506_beispiele :
    zulassungsbeschwerdePruefbar true = .ausgeschlossen ∧ zulassungsbeschwerdePruefbar false = .nichtGeregelt ∧
    zulassungsgrundBeruecksichtigt false = .ausgeschlossen ∧ zulassungsgrundBeruecksichtigt true = .nichtGeregelt := by decide

/-- Abs 1 ordnet für die ordentliche Revision und für den mit ihr verbundenen Antrag nach § 508 Abs 1 dasselbe an: Der Gegenstand ändert das Ergebnis nicht. -/
theorem zurueckweisung507_gegenstand_unerheblich (g g' : Gegenstand507) (v u : Wertung) :
    zurueckweisungDurchErstgericht507 g v u = zurueckweisungDurchErstgericht507 g' v u := rfl

theorem zurueckweisung507_beispiele :
    zurueckweisungDurchErstgericht507 .ordentlicheRevision .ja .nein = .besteht ∧
    zurueckweisungDurchErstgericht507 .ordentlicheRevision .nein .ja = .besteht ∧
    zurueckweisungDurchErstgericht507 .ordentlicheRevision .nein .nein = .nichtGeregelt ∧
    zurueckweisungDurchErstgericht507 .antragNach508VerbundenMitOrdentlicherRevision .ja .offen = .besteht ∧
    zurueckweisungDurchErstgericht507 .antragNach508VerbundenMitOrdentlicherRevision .offen .nein = .offen := by decide

/-- Wortlaut und Landesgericht: Der Wortlaut sagt ‚Revisionen‘ ohne Einschränkung, das Landesgericht schließt die erstgerichtliche Zurückweisung der außerordentlichen Revision trotz absoluten Unzulässigkeitsausspruchs aus. -/
theorem aoRevision_wortlaut_und_landesgericht :
    zurueckweisungDurchErstgericht507 .ordentlicheRevision .ja .nein ≠ zurueckweisungAoRevisionDurchErstgericht true true ∧
    zurueckweisungAoRevisionDurchErstgericht true true = .ausgeschlossen ∧
    zurueckweisungAoRevisionDurchErstgericht true false = .nichtGeregelt ∧
    zurueckweisungAoRevisionDurchErstgericht false true = .nichtGeregelt := by decide

theorem zustellung507_beispiele :
    zustellungDerRevisionsschriftZuVerfuegen .nein = .besteht ∧ zustellungDerRevisionsschriftZuVerfuegen .ja = .nichtGeregelt ∧
    zustellungDerRevisionsschriftZuVerfuegen .offen = .offen := by decide

theorem einwendung507_beispiele :
    einwendungMoeglich .revisionsbeantwortung = .besteht ∧ einwendungMoeglich .rekurs = .ausgeschlossen ∧ einwendungMoeglich .sonstiger = .ausgeschlossen := by decide

/-- Die Beantwortung: Ohne Unterschrift ausgeschlossen, offene Wertungen bleiben offen, ein feststehender Mangel schlägt offen. -/
theorem beantwortung507_beispiele :
    revisionsbeantwortungErfuellt ⟨.ja, .ja, .ja, true⟩ = .besteht ∧
    revisionsbeantwortungErfuellt ⟨.ja, .ja, .ja, false⟩ = .ausgeschlossen ∧
    revisionsbeantwortungErfuellt ⟨.offen, .ja, .ja, true⟩ = .offen ∧
    revisionsbeantwortungErfuellt ⟨.offen, .nein, .ja, true⟩ = .ausgeschlossen ∧
    revisionsbeantwortungErfuellt ⟨.ja, .ja, .nein, true⟩ = .ausgeschlossen := by decide

theorem neuesVorbringen507_beispiele :
    neuesVorbringenDesRevisionsgegners false .ja = .ausgeschlossen ∧ neuesVorbringenDesRevisionsgegners true .ja = .nichtGeregelt ∧
    neuesVorbringenDesRevisionsgegners false .nein = .nichtGeregelt ∧ neuesVorbringenDesRevisionsgegners false .offen = .offen ∧
    neuesVorbringenDesRevisionsgegners true .offen = .nichtGeregelt := by decide

theorem verstaendigung507_beispiele :
    verstaendigungDesRevisionswerbers true = .besteht ∧ verstaendigungDesRevisionswerbers false = .nichtGeregelt := by decide

theorem protokoll507_beispiele :
    ersatzDurchProtokollErklaerung true = .ausgeschlossen ∧ ersatzDurchProtokollErklaerung false = .nichtGeregelt := by decide

/-- Beantwortungsfrist: Zustellung der Revisionsschrift am 27. 11. 2026: Ende Montag, 28. 12. 2026. -/
theorem beantwortungsfrist507a_beispiele :
    beantwortungsfristEnde507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner = some (tagNr 2026 12 28) ∧
    beantwortungsfristEnde507a kalender2026 .ohneHemmung .ordentlichMitAntrag508 (.mitteilungDesBerufungsgerichts (tagNr 2026 12 3)) .keiner = some (tagNr 2026 12 31) ∧
    beantwortungsfristEnde507a kalender2026 .ohneHemmung .ausserordentlich (.mitteilungDesRevisionsgerichts (tagNr 2026 12 3)) .keiner = some (tagNr 2026 12 31) ∧
    beantwortungsfristEnde507a kalender2026 .ohneHemmung .ordentlich (.mitteilungDesRevisionsgerichts (tagNr 2026 12 3)) .keiner = none := by decide

theorem beginn507a_beispiele :
    fristbeginn507a .ordentlich (.zustellungDerRevisionsschrift 10) = some 10 ∧
    fristbeginn507a .ordentlichMitAntrag508 (.mitteilungDesBerufungsgerichts 10) = some 10 ∧
    fristbeginn507a .ausserordentlich (.mitteilungDesRevisionsgerichts 10) = some 10 ∧
    fristbeginn507a .ordentlich (.mitteilungDesBerufungsgerichts 10) = none ∧
    fristbeginn507a .ausserordentlich (.zustellungDerRevisionsschrift 10) = none ∧
    fristbeginn507a .ordentlichMitAntrag508 (.mitteilungDesRevisionsgerichts 10) = none ∧
    beginntMitAnlass .ordentlich (.zustellungDerRevisionsschrift 10) = true ∧
    beginntMitAnlass .ordentlich (.mitteilungDesRevisionsgerichts 10) = false := by decide

theorem beantwortung507a_beispiele :
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 12 28) = .besteht ∧
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 12 29) = .ausgeschlossen ∧
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 11 26) = .nichtGeregelt ∧
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ausserordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 12 1) = .nichtGeregelt ∧
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) (.gestelltUnentschieden (tagNr 2026 12 1)) (tagNr 2026 12 30) = .offen := by decide

theorem beantwortung507a_verspaetet_beispiele :
    verspaeteteBeantwortungBeachtlich .ausgeschlossen = .ausgeschlossen ∧ verspaeteteBeantwortungBeachtlich .besteht = .nichtGeregelt ∧
    verspaeteteBeantwortungBeachtlich .nichtGeregelt = .nichtGeregelt ∧ verspaeteteBeantwortungBeachtlich .offen = .nichtGeregelt := by decide

theorem gericht507a_beispiele :
    fuerBeantwortungZustaendig true false = .berufungsgericht ∧ fuerBeantwortungZustaendig false true = .revisionsgericht ∧
    fuerBeantwortungZustaendig false false = .prozessgerichtErsterInstanz ∧ fuerBeantwortungZustaendig true true = .berufungsgericht := by decide

theorem vorlage507b_beispiele :
    vorlageNach507b .ordentlich false = .nochNichtVorzulegen ∧ vorlageNach507b .ordentlich true = .anBerufungsgericht ∧
    vorlageNach507b .ordentlichMitAntrag508 false = .anBerufungsgericht ∧ vorlageNach507b .ausserordentlich false = .anRevisionsgericht := by decide

/-- Antrag nach § 508 und außerordentliche Revision werden sofort vorgelegt, die ordentliche erst nach der Beantwortung oder dem Fristablauf. -/
theorem vorlage_sofort (b : Bool) :
    vorlageNach507b .ordentlichMitAntrag508 b = .anBerufungsgericht ∧ vorlageNach507b .ausserordentlich b = .anRevisionsgericht := by
  simp [vorlageNach507b]

theorem vorlage_rechtsprechung_beispiele :
    vorlageNachRechtsprechung507b .ausserordentlich true false = .anBerufungsgericht ∧
    vorlageNachRechtsprechung507b .ausserordentlich false false = .anRevisionsgericht ∧
    vorlageNach507b .ausserordentlich false ≠ vorlageNachRechtsprechung507b .ausserordentlich true false := by decide

theorem zurueckweisung507b_beispiele :
    zurueckweisungDurchBerufungsgericht507b .ordentlich .ja .nein false = .besteht ∧
    zurueckweisungDurchBerufungsgericht507b .ordentlich .ja .nein true = .nichtGeregelt ∧
    zurueckweisungDurchBerufungsgericht507b .ordentlich .nein .nein false = .nichtGeregelt ∧
    zurueckweisungDurchBerufungsgericht507b .ordentlichMitAntrag508 .ja .nein false = .nichtGeregelt ∧
    zurueckweisungDurchBerufungsgericht507b .ausserordentlich .ja .nein false = .nichtGeregelt ∧
    zurueckweisungDurchBerufungsgericht507b .ordentlich .offen .nein false = .offen := by decide

/-- Grenzfälle: Bei unentschiedenem Antrag ist die Einbringung am Fristende rechtzeitig, danach offen; die Beantwortung am Tag der Zustellung ist rechtzeitig; die Vorlage nach der Rechtsprechung folgt sonst der Art der Revision; die vollständige Revisionsschrift erfüllt auch bei außerordentlicher Revision mit Z 3 und Abs 2 alle Erfordernisse. -/
theorem grenzfaelle505_beispiele :
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 28) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .besteht ∧
    revisionRechtzeitig kalender2026 .ohneHemmung (tagNr 2026 11 27) (tagNr 2026 12 29) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .offen ∧
    beantwortungRechtzeitig507a kalender2026 .ohneHemmung .ordentlich (.zustellungDerRevisionsschrift (tagNr 2026 11 27)) .keiner (tagNr 2026 11 27) = .besteht ∧
    vorlageNachRechtsprechung507b .ordentlich false true = .anBerufungsgericht ∧
    vorlageNachRechtsprechung507b .ordentlich false false = .nochNichtVorzulegen ∧
    revisionsschriftErfuellt .ausserordentlich true true vollstaendigeRevisionsschrift = .besteht := by decide

end AustrianLawLean.ZPO.Revisionserhebung505
