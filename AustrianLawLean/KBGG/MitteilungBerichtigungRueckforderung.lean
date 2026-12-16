import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mitteilung, Berichtigung, Rückforderung und Mitwirkung (§§ 29 bis 32 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 29 (`NOR40021480`), § 30 (`NOR40021481`), § 31 (`NOR40255891`), § 32 (`NOR40213397`).

Zitate:
* **§ 29 KBGG:**
  * § 29: „Der Leistungsbezieher hat jede für das Fortbestehen und das Ausmaß des Anspruches bedeutsame Änderung ohne Verzug, spätestens jedoch zwei Wochen nach dem Eintritt des Ereignisses, dem zuständigen Krankenversicherungsträger anzuzeigen.“
* **§ 30 KBGG:**
  * § 30 Abs 1: „Wenn eine der Voraussetzungen für den Anspruch auf eine Leistung nach diesem Bundesgesetz wegfällt, ist die Leistung einzustellen; wenn sich eine für das Ausmaß des Leistungsanspruches maßgebende Voraussetzung ändert, ist die Leistung neu zu bemessen.“
  * § 30 Abs 2: „Wenn sich die Zuerkennung oder die Bemessung einer Leistung nach diesem Bundesgesetz nachträglich als gesetzlich nicht begründet herausstellt, ist die Zuerkennung zu widerrufen oder die Bemessung rückwirkend zu berichtigen.“
* **§ 31 KBGG:**
  * § 31 Abs 1: „Bei Einstellung, Herabsetzung, Widerruf oder Berichtigung einer Leistung ist der Leistungsbezieher zum Ersatz des unberechtigt Empfangenen zu verpflichten, wenn er den Bezug durch unrichtige Angaben oder durch Verschweigung von Tatsachen herbeigeführt hat oder wenn er erkennen musste, dass die Leistung nicht oder nicht in dieser Höhe gebührte.“
  * § 31 Abs 2 Satz 1: „Die Verpflichtung zum Ersatz der empfangenen Leistung besteht auch dann, wenn hervorkommt, dass eine oder mehrere Anspruchsvoraussetzungen bereits zum Zeitpunkt der Antragstellung nicht vorgelegen oder nachträglich weggefallen sind, oder die zur Ermittlung des Gesamtbetrages der maßgeblichen Einkünfte (§§ 8, 8b) erforderliche Mitwirkung trotz Aufforderung innerhalb angemessener Frist verweigert wird.“
  * § 31 Abs 2 Satz 2: „Der Empfänger einer Leistung nach diesem Bundesgesetz ist auch dann zum Ersatz des unberechtigt Empfangenen zu verpflichten, wenn sich ohne dessen Verschulden auf Grund des von der Abgabenbehörde an die Österreichische Gesundheitskasse übermittelten Gesamtbetrages der maßgeblichen Einkünfte ergibt, dass die Leistung nicht oder nicht in diesem Umfang gebührt hat.“
  * § 31 Abs 3: „Wenn eine dritte Person eine Anzeige unterlassen oder falsche Angaben gemacht und hiedurch einen unberechtigten Bezug verursacht oder ermöglicht hat, kann sie zum Ersatz verpflichtet werden.“
  * § 31 Abs 3a Satz 1: „Wird der Tod des Kindes nicht rechtzeitig gemeldet und ist daraus ein unrechtmäßiger Bezug einer Leistung nach diesem Bundesgesetz entstanden, so ist von Amts wegen von der Rückforderung abzusehen, sofern die Meldung binnen 31 Tagen ab dem Tod des Kindes erfolgt.“
  * § 31 Abs 3a Satz 2: „Wird durch den Tod des beziehenden Elternteiles oder des Kindes die Mindestbezugsdauer nicht erfüllt, ist von Amts wegen von der Rückforderung abzusehen.“
  * § 31 Abs 3b Satz 1: „Der Partner kann bis zur Hälfte zum Ersatz unberechtigt bezogener Leistungen nach diesem Bundesgesetz verpflichtet werden, soweit der unberechtigte Bezug während aufrechter Wirtschaftsgemeinschaft mit dem beziehenden Elternteil erfolgte.“
  * § 31 Abs 3b Satz 2: „Hat der Partner den unberechtigten Bezug jedoch ermöglicht oder sogar verursacht, kann er zum vollen Ersatz der unberechtigt bezogenen Leistungen verpflichtet werden.“
  * § 31 Abs 3b Satz 3: „Hat der Partner den unberechtigten Bezug der Beihilfe zum pauschalen Kinderbetreuungsgeld verursacht, kann er zum Ersatz der Leistung verpflichtet werden.“
  * § 31 Abs 3b Satz 4: „§ 31 Abs. 2 gilt sinngemäß auch für den Partner.“
  * § 31 Abs 3c: „Rückforderungen nach dem FamZeitbG werden auf die diesem Elternteil nach diesem Bundesgesetz zu erbringenden Leistungen voll, dem anderen Elternteil bis zur Hälfte aufgerechnet, sie vermindern den Leistungsanspruch nach diesem Bundesgesetz entsprechend.“
  * § 31 Abs 4 Satz 1: „Rückforderungen, die gemäß den Abs. 1 bis 3 vorgeschrieben wurden, können auf die zu erbringenden Leistungen bis zur Hälfte derselben aufgerechnet werden; sie vermindern den Leistungsanspruch entsprechend.“
  * § 31 Abs 4 Satz 2: „Zum Zwecke der Forderungssicherung kann eine vorläufige Aufrechnung bis zur Hälfte der zu erbringenden Leistungen erfolgen.“
  * § 31 Abs 4 Satz 3: „Der Krankenversicherungsträger kann unter Berücksichtigung der Familien-, Einkommens- und Vermögensverhältnisse des Empfängers“
  * § 31 Abs 4 Z 1: „die Erstattung des zu Unrecht gezahlten Betrages in Teilbeträgen (Ratenzahlungen) zulassen,“
  * § 31 Abs 4 Z 2: „die rechtskräftige Rückforderung stunden,“
  * § 31 Abs 4 Z 3: „auf die rechtskräftige Rückforderung ganz oder teilweise verzichten.“
  * § 31 Abs 4 Schlussteil Satz 1: „Dabei sind die §§ 72 bis 74 des Bundeshaushaltsgesetzes 2013 (BHG 2013), BGBl. I Nr. 139/2009, anzuwenden, sofern in diesem Bundesgesetz keine abweichenden Regelungen vorgesehen sind.“
  * § 31 Abs 4 Schlussteil Satz 2: „Abweichend von § 89 Abs. 4 ASGG obliegt den Gerichten in Angelegenheiten der Leistungen nach diesem Bundesgesetz nicht das Recht, die Erstattung des zu Unrecht gezahlten Betrages in Teilbeträgen anzuordnen und auch nicht das Recht, die Rückersatzpflicht zum Teil oder zur Gänze entfallen zu lassen, sondern ist dies ausschließlich dem Krankenversicherungsträger im nachgeschalteten Verwaltungsverfahren vorbehalten.“
  * § 31 Abs 5 Satz 1: „Ratenzahlungen sind zu gewähren, wenn auf Grund der wirtschaftlichen Verhältnisse des Schuldners die Hereinbringung der rechtskräftigen Forderung in einem Betrag nicht möglich ist.“
  * § 31 Abs 5 Satz 2: „Die Höhe der Raten ist unter Berücksichtigung der wirtschaftlichen Verhältnisse des Schuldners festzusetzen.“
  * § 31 Abs 6: „Werden Ratenzahlungen bewilligt oder Rückforderungen gestundet, so dürfen keine Zinsen ausbedungen werden.“
  * § 31 Abs 7 Satz 1: „Die Ausstellung von Bescheiden über Rückforderungen von Leistungen nach diesem Bundesgesetz ist nur binnen 7 Jahren, gerechnet ab Ablauf des Kalenderjahres, in welchem diese Leistungen zu Unrecht bezogen wurden, zulässig.“
  * § 31 Abs 7 Satz 2: „Ein Bescheid über eine Rückforderung tritt nach Ablauf von 3 Jahren ab dem Eintritt der Rechtskraft außer Kraft, wenn er bis zu diesem Zeitpunkt nicht vollzogen wurde; § 68 Abs. 2 ASVG zweiter und dritter Satz gelten sinngemäß.“
  * § 31 Abs 7 Satz 3: „Das Recht auf Berichtigung (§ 30) der vorläufigen Auszahlung gemäß § 33 Abs. 5 mangels Vorliegen eines erlassenen Einkommensteuerbescheides für das betreffende Kalenderjahr sowie das Recht auf Berichtigung aufgrund Abänderungen und Aufhebungen des Einkommensteuerbescheides nach § 24a Abs. 2 verjähren nach Ablauf von 3 Jahren ab Bezugsbeginn.“
* **§ 32 KBGG:**
  * § 32 Abs 1: „Der Antragsteller, der andere Elternteil sowie der mit dem Antragsteller im gemeinsamen Haushalt lebende Partner haben bei der Feststellung des für den Anspruch auf Leistungen nach diesem Bundesgesetz maßgeblichen Sachverhaltes mitzuwirken.“
  * § 32 Abs 2: „Dienstgeber (§ 35 ASVG, § 13 B-KUVG) und sonstige meldepflichtige Personen und Stellen (§ 36 ASVG) sowie der zuständige Kinder- und Jugendhilfeträger sind verpflichtet, den Krankenversicherungsträgern alle für den Vollzug dieses Bundesgesetzes erforderlichen Auskünfte zu erteilen.“
  * § 32 Abs 3: „Wer seinen Mitteilungs- oder Mitwirkungspflichten (§ 29, § 32 Abs. 1 und 2) trotz Aufforderung nicht oder nicht gehörig nachkommt, kann zum Ersatz der dadurch ausgelösten Verwaltungs- und Verfahrenskosten (§ 77 Abs. 3 ASGG) dem Krankenversicherungsträger gegenüber verpflichtet werden.“
  * § 32 Abs 4 Satz 1: „Kommt der antragstellende Elternteil trotz zweimaliger, schriftlicher Aufforderung seinen persönlichen Mitwirkungs- oder Mitteilungspflichten nicht nach und wird hierdurch die Aufklärung des Sachverhalts erheblich erschwert oder verhindert, kann der Krankenversicherungsträger den Leistungsanspruch ohne weitere Ermittlungen ablehnen.“
  * § 32 Abs 4 Satz 2: „Dieser Elternteil kann einen neuen Antrag stellen, der jedoch nur dann nicht sofort zurückgewiesen wird, wenn gleichzeitig mit der Antragstellung die Mitwirkungs- und Meldepflichten in vollem Umfang erfüllt werden; § 4 Abs. 2 gilt auch für den neuen Antrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 29 (0 Treffer), § 30 (0 Treffer), § 31 (18 Treffer, davon die ersten 10 gespeichert und gelesen; **mehr als zehn Treffer, die übrigen acht sind nicht gelesen**), § 32 (1 Treffer, eine Entscheidung eines Landesgerichts). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. Gelesen und eingeordnet:
* § 31, OGH **RS0124063** (`ECLI:AT:OGH0002:2008:RS0124063`, 10ObS52/08g; 10ObS58/08i; 10ObS59/08m; 10ObS64/08x; 10ObS65/08v; 10ObS66/08s; 10ObS71/08a; 10ObS72/08y; 10ObS77/08h; 10ObS78/08f; 10ObS79/08b; 10ObS81/08x; 10ObS82/08v; 10ObS87/08d; 10ObS88/08a; 10ObS91/08t; 10ObS92/08i; 10ObS93/08m; 10ObS140/08y; 10ObS133/08v; 10ObS43/09k; 10ObS44/09g; 10ObS46/09a; 10ObS47/09y; 10ObS48/09w; 10ObS49/09t; 10ObS50/09i; 10ObS51/09m; 10ObS52/09h; 10ObS55/09z; 10ObS56/09x; 10ObS57/09v; 10ObS58/09s; 10ObS59/09p; 10ObS60/09k; 10ObS45/09d; 10ObS53/09f; 10ObS54/09b; 10ObS61/09g; 10ObS62/09d; 10ObS124/09x; 10ObS136/09m; 10ObS147/09d; 10ObS31/10x; 10ObS173/10d; 10ObS52/12p; 10ObS51/12s; 10ObS53/12k; 10ObS136/12s; 10ObS2/13m; 10ObS102/13t; 10ObS34/13t; 10ObS27/14i; 10ObS192/13b; 10ObS124/15f; 10ObS69/18x; 10ObS4/19i; 10Ob2/21y; 10ObS52/21a; 10ObS72/21t; 10ObS73/21i; 10ObS44/22a; 10ObS128/22d; 10ObS104/25d; 2025-11-18): »Der auch für die Freigrenze nach § 12 Abs 1 KBGG (idF BGBl I 2001/103) maßgebliche Gesamtbetrag der Einkünfte aus nichtselbständiger Arbeit (§ 8 Abs 1 Z 1 KBGG idF BGBl I 2001/103) ist im Wesentlichen wie folgt zu ermitteln: Auszugehen ist von jenen Einkünften, die während der Kalendermonate mit Anspruch auf Auszahlung des Kinderbetreuungsgelds und des Zuschusses zum Kinderbetreuungsgeld zugeflossen sind. Als Anspruchsmonate zählen dabei nur jene Kalendermonate, in denen mehr als die Hälfte des Monats Anspruch auf Auszahlung des Kinderbetreuungsgelds und des Zuschusses bestanden hat. Bezüglich der zeitlichen Zuordnung des Einkommens gelangt das im Einkommensteuerrecht geltende Zuflussprinzip zur Anwendung. Bezüglich der Höhe der maßgeblichen Einkünfte aus nichtselbständiger Arbeit ist von einer Art Bruttoeinkommen auszugehen, das nicht den tatsächlichen Bruttoeinkünften entspricht. Die gemäß § 2 Abs 2 EStG 1988 während der Anspruchsmonate zugeflossenen Einkünfte sind um 30 % (bei Arbeitslosengeld oder Notstandshilfe um 15 %) zu erhöhen. Da die Freigrenze für den Anspruch auf Kinderbetreuungsgeld und auf Zuschuss zum Kinderbetreuungsgeld mit einem Jahresbetrag festgelegt ist, bedarf es auch einer entsprechenden Anpassung, wenn der Anspruch auf Kinderbetreuungsgeld bzw Zuschuss nicht das volle Kalenderjahr gegeben ist. Diese Anpassung erfolgt durch die Umrechnung der während des Anspruchszeitraums erzielten Einkünfte auf einen fiktiven Jahresbetrag. Die Summe der während der Anspruchsmonate zugeflossenen Einkünfte, erhöht um 30 % (bzw bei Arbeitslosengeld oder Notstandshilfe um 15 %), ist durch die Anzahl dieser Anspruchsmonate zu teilen und mit zwölf zu vervielfachen. Der sich ergebende Betrag ist schließlich der Freigrenze nach § 12 Abs 1 KBGG gegenüberzustellen.« Einordnung: Betrifft die Berechnung des Gesamtbetrags der Einkünfte nach der Stammfassung (§ 8 Abs 1 Z 1, Freigrenze § 12); das ist Sache der maßgeblichen Einkünfte (§ 8, im Modul zu den maßgeblichen Einkünften in Paket 1, nur im Text genannt) und hier nicht modelliert.
* § 31, OGH **RS0128672** (`ECLI:AT:OGH0002:2013:RS0128672`, 10ObS4/13f; 10ObS2/13m; 10ObS146/17v; 10ObS84/23k; 2024-05-14): »Für die Heranziehung des zweiten Satzes des § 31 Abs 2 KBGG ist das zusätzliche Vorliegen eines der Rückforderungstatbestände des ersten Satzes des § 31 Abs 2 KBGG nicht erforderlich.« Einordnung: Satz 2 des Abs 2 verlangt keinen Tatbestand des Satzes 1; im Modell die Funktion rueckforderung (Befund satz2_ohne_satz1).
* § 31, OGH **RS0132593** (`ECLI:AT:OGH0002:2018:RS0132593`, 10ObS146/17v; 10ObS13/19p; 10ObS43/19z; 10ObS67/19d; 10ObS22/19m; 10ObS35/19y; 10ObS58/19f; 10ObS25/19b; 10ObS20/19t; 10ObS56/19m; 10ObS21/19i; 10ObS15/19g; 10ObS26/19z; 10ObS71/19t; 10ObS100/19g; 10ObS94/19z; 10ObS84/19d; 10ObS22/22s; 10ObS75/22k; 10ObS96/22y; 2022-12-13): »Aus § 24 KBGG ergibt sich nicht, dass die Unterlassung einer fristgerechten Zuordnungserklärung gemäß § 8 Abs 1 Z 2 Satz 3 KBGG zur Folge hätte, dass es dem Kinderbetreuungsgeldwerber im gerichtlichen Verfahren über eine Rückforderung gemäß § 31 Abs 2 Satz 2 KBGG (nach Verstreichen der Frist) verwehrt sein könnte darzulegen, dass er objektiv die Zuverdienstgrenze während des Bezugs des Kinderbetreuungsgeldes nicht überschritten hat. Die in den Gesetzesmaterialien vertretene Ansicht, dass eine Versäumung der in § 8 Abs 1 Z 2 Satz 3 KBGG genannten Frist dazu führen solle, dass in einem zur Bekämpfung eines Rückforderungsverfahrens gemäß § 31 Abs 2 Satz 2 KBGG eingeleiteten Sozialgerichtsverfahren kein Zuordnungsnachweis erbracht werden könne, findet im Wortlaut des § 24 KBGG keine Deckung. Auf § 8 KBGG, der nicht die Anspruchsberechtigung regelt, kommt es dafür nicht an.« Einordnung: Betrifft die Zuordnungserklärung nach § 8 Abs 1 Z 2 und den Beweis im Rückforderungsverfahren nach Abs 2 Satz 2; die Zuordnung selbst ist nicht modelliert (§ 8), das Ergebnis der Rückforderung wird nicht von einer Frist zur Zuordnung abhängig gemacht.
* § 31, OGH **RS0130214** (`ECLI:AT:OGH0002:2015:RS0130214`, 10ObS157/14g; 10ObS88/16p; 10ObS174/21t; 2022-04-20): »Im Fall einer Nichtdurchführung einer Mutter-Kind-Pass-Untersuchung oder eines nicht rechtzeitigen Nachweises einer solchen Untersuchung ist eine Rückforderung des im Hinblick auf die Kürzung des Kinderbetreuungsgeldes nach § 24a Abs 4 KBGG zu Unrecht ausbezahlten Betrags zulässig.« Einordnung: Ist die Mutter-Kind-Pass-Untersuchung (heute Eltern-Kind-Pass) nicht nachgewiesen und der Betrag deshalb zu Unrecht ausbezahlt, ist die Rückforderung zulässig; im Modell ein Fall der Eingabe voraussetzungFehlteOderFielWeg (die Kürzung selbst steht in § 24a Abs 4, nicht modelliert).
* § 31, OGH **RS0133972** (`ECLI:AT:OGH0002:2022:RS0133972`, 10ObS44/22a; 2022-04-20): »Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 Abs 1 Z 1 lit a B‑VG) an den Verfassungsgerichtshof den Antrag, in § 31 Abs 2 erster Satz Kinderbetreuungsgeldgesetz (KBGG), BGBl I 2001/103 idF BGBl I 2016/53, die Wortfolge« Einordnung: Antrag des OGH an den VfGH, eine Wortfolge in § 31 Abs 2 Satz 1 aufzuheben. Der Ausgang ist hier nicht abgefragt (VfGH nicht abgefragt); die Fassung des Wortlauts oben ist die im RIS geltende. Nicht modelliert wird der Fall, dass die Auszahlung irrtümlich erfolgte.
* § 31, OGH **RS0124064** (`ECLI:AT:OGH0002:2008:RS0124064`, 10ObS52/08g; 10ObS58/08i; 10ObS59/08m; 10ObS64/08x; 10ObS65/08v; 10ObS66/08s; 10ObS71/08a; 10ObS72/08y; 10ObS77/08h; 10ObS78/08f; 10ObS79/08b; 10ObS81/08x; 10ObS82/08v; 10ObS87/08d; 10ObS88/08a; 10ObS91/08t; 10ObS92/08i; 10ObS93/08m; 10ObS140/08y; 10ObS133/08v; 10ObS43/09k; 10ObS44/09g; 10ObS46/09a; 10ObS48/09w; 10ObS49/09t; 10ObS51/09m; 10ObS52/09h; 10ObS55/09z; 10ObS56/09x; 10ObS57/09v; 10ObS58/09s; 10ObS59/09p; 10ObS60/09k; 10ObS45/09d; 10ObS53/09f; 10ObS54/09b; 10ObS61/09g; 10ObS54/10d; 10ObS156/12g; 10ObS106/13f; 10ObS72/21t; 10ObS73/21i; 10ObS44/22a; 2022-04-20): »Der Einwand des gutgläubigen Verbrauchs des Zuschusses zum Kinderbetreuungsgeld ist aufgrund der objektiven Rückzahlungsverpflichtung des § 31 Abs 2 KBGG nicht berechtigt.« Einordnung: Gutgläubiger Verbrauch des Zuschusses ist kein Einwand (objektive Rückzahlungspflicht); im Modell das Feld gutglaeubigVerbraucht ohne Wirkung (Befund gutglaeubiger_verbrauch_unerheblich), ausdrücklich auf den Zuschuss bezogen, hier aus dem Wortlaut des Abs 2 auf andere Leistungen übertragen (Analogie).
* § 31, OGH **RS0126122** (`ECLI:AT:OGH0002:2010:RS0126122`, 10ObS54/10d; 10ObS91/11x; 10ObS156/12g; 10ObS4/13f; 10ObS2/13m; 10ObS106/13f; 10ObS192/13b; 10ObS112/14i; 10ObS36/15i; 10ObS157/14g; 10ObS25/16y; 10ObS88/16p; 10ObS151/16b; 10ObS44/22a; 2022-04-20): »Wenn dem Krankenversicherungsträger bei der Gewährung des Kinderbetreuungsgeldes bereits alle für die Gewährung maßgebenden Umstände bekannt waren und er - etwa aufgrund einer unrichtigen Rechtsansicht oder einer unrichtigen Berechnung - trotzdem das Kinderbetreuungsgeld auszahlt, besteht kein Rückforderungsanspruch nach § 31 Abs 2 KBGG, falls der Krankenversicherungsträger nachträglich die Unrichtigkeit der Gewährung bemerkt. Der Widerrufsgrund muss sich erst nachträglich herausgestellt haben, um Grundlage für eine Rückforderung bilden zu können.« Einordnung: Kannte der Träger bei Gewährung alle Umstände, besteht kein Rückforderungsanspruch nach Abs 2; im Modell die Eingabe traegerKannteAlleUmstaende für Abs 2 Satz 1 (Befund traeger_kannte_alles). Ob der Rechtssatz auch Abs 1 oder Abs 2 Satz 2 erfasst, sagt sein Wortlaut nicht; das Modell wendet ihn nur auf Abs 2 Satz 1 an.
* § 31, OGH **RS0132474** (`ECLI:AT:OGH0002:2019:RS0132474`, 10ObS133/18h; 2019-01-22): »§ 31 Abs 4 letzter Satz KBGG idF der Novelle BGBl I 2016/53 schränkt zwar die von § 89 Abs 4 ASGG normierte Möglichkeit der Gewährung von Ratenzahlungen durch die Arbeits- und Sozialgerichte ein, nicht aber die Gewährung von Stundungen, die über die gesetzliche Leistungsfrist nach § 409 ZPO hinausgehen.« Einordnung: Der letzte Satz des Abs 4 (Gerichte dürfen keine Raten anordnen) schränkt die Ratenzahlung nach § 89 Abs 4 ASGG ein, nicht aber Stundungen über die Leistungsfrist hinaus; Zuständigkeitsfrage, nicht modelliert (siehe Spannungen).
* § 31, OGH **RS0124711** (`ECLI:AT:OGH0002:2009:RS0124711`, 10ObS43/09k; 10ObS46/09a; 10ObS48/09w; 10ObS49/09t; 10ObS55/09z; 10ObS56/09x; 10ObS58/09s; 10ObS59/09p; 10ObS133/18h; 2019-01-22): »In Rechtsstreitigkeiten über Ansprüche auf Kinderbetreuungsgeld oder Zuschuss zum Kinderbetreuungsgeld fällt die Rückerstattung in Teilbeträgen nicht in die ausschließliche Kompetenz des Versicherungsträgers. Die Befugnis des Gerichts zur Bestimmung der Leistungsfrist gemäß § 89 Abs 4 zweiter Satz ASGG besteht unabhängig davon, ob der bekämpfte Bescheid über die Einräumung derartiger Erleichterungen abgesprochen hat. Insoweit liegt eine Durchbrechung der zur sukzessiven Zuständigkeit entwickelten Grundsätze vor.« Einordnung: Rückerstattung in Teilbeträgen fällt nicht in die ausschließliche Kompetenz des Versicherungsträgers; Zuständigkeitsfrage, nicht modelliert (siehe Spannungen).
* § 31, OGH **RS0125851** (`ECLI:AT:OGH0002:2010:RS0125851`, 10ObS45/10f; 10ObS29/12f; 10ObS41/16a; 2016-05-10): »Die Bestimmung des § 31 Abs 7 KBGG in der Stammfassung (BGBl I 2001/103) kann schon ihrem klaren Wortlaut entsprechend, allein dahin verstanden werden, dass nur für einen Zeitraum von fünf Jahren - zurückgerechnet ab der Kenntnis des maßgeblichen Sachverhalts durch den Krankenversicherungsträger - die Rückforderung einer bereits bezahlten Leistung oder die Nachzahlung einer nicht gewährten Leistung (infolge nachträglicher Änderungen) zulässig sein soll.« Einordnung: Betrifft Abs 7 in der Stammfassung (fünf Jahre zurückgerechnet ab Kenntnis); die geltende Fassung rechnet sieben Jahre ab Ablauf des Kalenderjahres. Für die heutige Frist trägt der Rechtssatz nichts, das Modell folgt dem Wortlaut.
* § 32, OGH **RWA0000035** (`ECLI:AT:LG00021:2021:RWA0000035`, 24Cgs103/20t; 2021-02-21): »1. Die Verwirklichung des Tat­be­standes von § 32 Abs 4 KBGG begründet eine besondere Form von Ent­schei­dungs­reife. 2. Geht der Krankenversicherungsträger trotz Ver­wirk­li­chung der Vor­aus­set­zun­gen des § 32 Abs 4 KBGG nicht im Sinne dieser Bestimmung durch Er­las­sung eines (ab­lehnenden) Be­schei­des vor, dann ist er auch unter Berücksichtigung des § 27 Abs 4 KBGG säumig, was nach Ab­lauf der Frist des § 67 Abs 1 Z 2 ASGG die zulässige Er­he­bung einer Säumnisklage er­mög­licht.« Einordnung: Entscheidung eines Landesgerichts, kein OGH-Rechtssatz: Der Tatbestand des Abs 4 begründet eine besondere Form der Entscheidungsreife; im Modell als Ausnahme bei der Entscheidungsreife (Modul zu § 26a und § 27).

## Spannungen

**Rechtsprechung und Wortlaut nebeneinander (Lesart offen):** Der Wortlaut des Abs 4 Schlussteil Satz 2 behält die Ratenzahlung und das Entfallen der Rückersatzpflicht „ausschließlich dem Krankenversicherungsträger im nachgeschalteten Verwaltungsverfahren“ vor. Der Rechtssatz RS0124711 sagt, die Rückerstattung in Teilbeträgen falle nicht in die ausschließliche Kompetenz des Versicherungsträgers, und der Rechtssatz RS0132474 nennt die Einschränkung durch die Novelle BGBl I 2016/53 für Ratenzahlungen, nicht für Stundungen. Beide Rechtssätze nennen als jüngste Entscheidung dieselbe vom 22. 1. 2019; das RIS ordnet sie keiner bestimmten Fassung zu. Wie weit die Befugnis der Gerichte heute reicht, entscheidet das Modell nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 31 Abs 3a Satz 1 und § 29 zählen „binnen 31 Tagen ab dem Tod des Kindes“ und „zwei Wochen nach dem Eintritt“; ob der Ereignistag mitzählt, sagt der Text nicht. Das Modell rechnet mit dem Tag danach als erstem Tag und nimmt die Verschiebungsregel als Parameter.
* § 31 Abs 4 Satz 1 und 2 sagen „bis zur Hälfte“. Bei einem ungeraden Centbetrag rundet das Modell die Hälfte ab (höchstens die Hälfte).
* § 31 Abs 3a Satz 2 verweist auf die „Mindestbezugsdauer“, die das KBGG an anderer Stelle bestimmt (nicht in diesem Paket); das Modell nimmt sie als Eingabe.
* § 31 Abs 7 Satz 1 bis 3 nennen Fristen von 7 Jahren („gerechnet ab Ablauf des Kalenderjahres“) und von 3 Jahren (Außerkrafttreten und Verjährung). Ob ein Fristende an einem Wochenende oder Feiertag auf den nächsten Werktag rückt, sagt der Text für keinen der drei Sätze, und keine Rechtsprechung entscheidet es für Höchst- und Verjährungsfristen. Das Modell führt für alle drei Sätze beide Lesarten (mit Verschiebung nach `Regel`, ohne Verschiebung) und gibt `offen`, wo sie auseinandergehen (`sieben_jahre_grenzen`, `drei_jahre_grenzen`).
* § 32 Abs 4 Satz 1 sagt „zweimaliger, schriftlicher Aufforderung“; ob mehr als zwei Aufforderungen ebenfalls genügen, sagt der Text nicht (Annahme: mindestens zwei).
* § 31 Abs 4 Satz 2 und § 31 Abs 7 Satz 3 nennen zwei verschiedene Fristen für die Berichtigung (vorläufige Aufrechnung ohne Frist, Verjährung des Berichtigungsrechts nach 3 Jahren); das Modell hält nur die Verjährung fest.

## Befunde

* **Anzeigefrist (§ 29; anzeige_grenzen):** Zwei Wochen sind die äußerste Grenze; innerhalb gilt „ohne Verzug“ als Wertung.
* **Folgen der Berichtigung (§ 30; folge_beispiele):** Wegfall: einstellen; Änderung des Ausmaßes: neu bemessen; nachträglich als unbegründet herausgestellt: widerrufen oder rückwirkend berichtigen.
* **Rückforderung (§ 31; rueckforderung_tatbestaende, traeger_kannte_alles, satz2_ohne_satz1, gutglaeubiger_verbrauch_unerheblich, erkennen_offen_bleibt_offen):** Jeder der Tatbestände genügt allein; die Unkenntnis des Trägers (Abs 2 Satz 1) und der gutgläubige Verbrauch sind je nach Rechtssatz zu behandeln; ein feststehender Tatbestand schlägt die offene Wertung „musste erkennen“.
* **Dritte und Partner (§ 31 Abs 3, 3b; dritter_grenzen, partner_grenzen, partner_beihilfe_beispiele):** Der Partner haftet höchstens zur Hälfte, bei Ermöglichen oder Verursachen voll.
* **Aufrechnung (§ 31 Abs 3c, 4; aufrechnung_grenzen, aufrechnung_hoechstens_haelfte):** Aufgerechnet wird höchstens die Hälfte der Leistung, bei Rückforderungen nach dem FamZeitbG gegen denselben Elternteil die ganze Leistung.
* **Fristen (§ 31 Abs 3a, 7; absehen_grenzen, sieben_jahre_grenzen, drei_jahre_grenzen):** 31 Tage; sieben Jahre ab Ablauf des Bezugsjahres (31. Dezember); drei Jahre ab Rechtskraft oder Bezugsbeginn; beidseitige Grenzfälle mit Fristverschiebung auf einen Werktag.
* **Mitwirkung (§ 32; beteiligte_beispiele, kostenersatz_beispiele, ablehnung_grenzen, neuer_antrag_beispiele):** Wer nach Abs 1 und 2 genannt ist; die Ablehnung ohne Ermittlung braucht mindestens zwei Aufforderungen und eine erhebliche Erschwerung.

**Annahmen:** (1) Alle Tage sind Tagesnummern (Datum.toTag), Fristen rechnen mit dem Tag danach als erstem Tag; die Verschiebungsregel (`Regel`) ist ein Parameter, in den Beispielen Art 5 EuFrÜb mit Kalender ohne Karfreitag-Offenheit. (2) Die Tatsachen (Erledigung, Angaben, Mitwirkung, Bezugsjahr) sind Eingaben; „musste erkennen“, „ohne Verzug“, „erheblich erschwert“ und die Unmöglichkeit der Einmalzahlung sind Wertungen. (3) Beträge in Cent, Hälften abgerundet. (4) Die Rückforderung nach § 31 setzt eine vorangegangene Erledigung voraus (Abs 1 „bei Einstellung, Herabsetzung, Widerruf oder Berichtigung“); Abs 2 wird als Erweiterung der Gründe verstanden, nicht als eigene Rückforderung ohne Erledigung.

## Mutationstest

`python3 tools/mutiere.py` (116 Mutanten, 104 übersetzbar, 103 getötet, 1 überlebt, 12 nicht übersetzbar). Überlebender: `rueckforderung`, Vertauschen der Argumente einer `Wertung.oder`: gleichwertig, weil `oder` kommutativ ist. Satz ohne brechenden Mutanten: `gutglaeubiger_verbrauch_unerheblich` (Aussage über alle Eingaben, das Feld wird nirgends gelesen); `jahresfristEnde` und `jahresfristAbgelaufenVerschoben` haben keinen übersetzbaren Mutanten, werden aber durch die Beispiele in `sieben_jahre_grenzen` und `drei_jahre_grenzen` mit abgedeckt. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p31/abs3b/satz4: Verweisung: § 31 Abs 2 gilt sinngemäß auch für den Partner; die Tatbestände des Abs 2 stehen in der Funktion rueckforderung, eine eigene Eingabe für den Partner würde nur die Eingaben verdoppeln.
* @nicht-modelliert p31/abs4/satz3: Ermessen des Krankenversicherungsträgers nach den Familien-, Einkommens- und Vermögensverhältnissen; der Text nennt keinen Maßstab, der sich als Rechenregel oder Wertung mit Ausgang fassen ließe (eine Wertung, die nur durchgereicht würde, wäre ohne Aussage).
* @nicht-modelliert p31/abs4/z1: Ermessensentscheidung (Ratenzahlungen zulassen) ohne Voraussetzung im Text; die Pflicht zur Ratenzahlung bei fehlender Einmalzahlung steht in Abs 5 und ist dort modelliert.
* @nicht-modelliert p31/abs4/z2: Ermessensentscheidung (Stundung) ohne Voraussetzung und Frist im Text.
* @nicht-modelliert p31/abs4/z3: Ermessensentscheidung (Verzicht) ohne Voraussetzung und Betragsgrenze im Text.
* @nicht-modelliert p31/abs4/s1/satz1: Verweisung auf die §§ 72 bis 74 des Bundeshaushaltsgesetzes 2013; die Inhalte stehen dort, nicht in diesem Gesetz.
* @nicht-modelliert p31/abs4/s1/satz2: Zuständigkeitsabgrenzung zwischen Gerichten und Krankenversicherungsträger (Abweichung von § 89 Abs 4 ASGG); eine Rechenregel gibt es nicht, die Rechtsprechung dazu steht unter Rechtsprechung und Spannungen.
* @nicht-modelliert p31/abs5/satz2: Höhe der Raten nach den wirtschaftlichen Verhältnissen des Schuldners: Ermessen ohne Zahl oder Maßstab im Text.
* Das Verfahren nach § 68 Abs 2 ASVG (zweiter und dritter Satz) zum Außerkrafttreten, die Mindestbezugsdauer, die Höhe der Ratenzahlung, die Berechnung der maßgeblichen Einkünfte und die Verwaltungs- und Verfahrenskosten im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 bis 32 KBGG | `anzeige_grenzen`, `rueckforderung_tatbestaende`, `traeger_kannte_alles`

namespace AustrianLawLean.KBGG.MitteilungBerichtigungRueckforderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender Ende argKalender)

/-! ## Mitteilungspflicht (§ 29) -/

/-- § 29 KBGG: Der Leistungsbezieher hat jede für das Fortbestehen und das Ausmaß des Anspruchs bedeutsame Änderung ohne Verzug,
    spätestens jedoch zwei Wochen nach dem Eintritt des Ereignisses, anzuzeigen. Die Zwei-Wochen-Grenze rechnet sich in Tagen (14) nach
    dem Ereignistag, der nicht mitzählt (Annahme), mit dem Fristende nach `regel` im Kalender `kal`; „ohne Verzug“ ist eine Wertung.
    Nach der Grenze steht „nein“ fest, auch wenn „ohne Verzug“ offen ist.
    @key p29/t1 -/
def anzeigeRechtzeitig (regel : Regel) (kal : Fristkalender) (ereignisTag anzeigeTag : Nat) (ohneVerzug : Wertung) : Wertung :=
  Wertung.und ((regel.ende kal (ereignisTag + 14)).rechtzeitig anzeigeTag) ohneVerzug

/-- Der Ereignistag der Beispiele: Donnerstag, 7. Oktober 2027 (`Datum.toTag`). -/
def beispielEreignis : Nat := Datum.toTag ⟨2027, 10, 7⟩

/-- Befund: Am 14. Tag nach dem Ereignis ist die Anzeige in der Grenze, am 15. nicht mehr (Donnerstag, 21. Oktober 2027, ist ein
    Werktag, das Fristende wird nicht verschoben); die Wertung „ohne Verzug“ entscheidet nur innerhalb der Grenze. -/
theorem anzeige_grenzen :
    anzeigeRechtzeitig .art5 (argKalender .nein) beispielEreignis (beispielEreignis + 14) .ja = .ja ∧
    anzeigeRechtzeitig .art5 (argKalender .nein) beispielEreignis (beispielEreignis + 14) .offen = .offen ∧
    anzeigeRechtzeitig .art5 (argKalender .nein) beispielEreignis (beispielEreignis + 14) .nein = .nein ∧
    anzeigeRechtzeitig .art5 (argKalender .nein) beispielEreignis (beispielEreignis + 15) .ja = .nein ∧
    anzeigeRechtzeitig .art5 (argKalender .nein) beispielEreignis (beispielEreignis + 15) .offen = .nein := by
  decide +kernel

/-! ## Berichtigung (§ 30) -/

/-- Anlass einer Berichtigung nach § 30. -/
inductive Anlass where
  /-- Eine Voraussetzung für den Anspruch fällt weg (Abs 1). -/
  | voraussetzungFaelltWeg
  /-- Eine für das Ausmaß maßgebende Voraussetzung ändert sich (Abs 1). -/
  | ausmassAendertSich
  /-- Die Zuerkennung stellt sich als gesetzlich nicht begründet heraus; `nachtraeglich`: erst nachträglich (Abs 2). -/
  | zuerkennungUnbegruendet (nachtraeglich : Bool)
  /-- Die Bemessung stellt sich als gesetzlich nicht begründet heraus; `nachtraeglich`: erst nachträglich (Abs 2). -/
  | bemessungUnbegruendet (nachtraeglich : Bool)
  deriving DecidableEq, Repr

/-- Die Folge nach § 30. -/
inductive Folge where
  | einstellen
  | neuBemessen
  | widerrufen
  | rueckwirkendBerichtigen
  /-- § 30 sagt nichts (der Grund stellte sich nicht erst nachträglich heraus). -/
  | nichtsNachParagraph30
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 2 KBGG: Fällt eine Voraussetzung weg, ist die Leistung einzustellen; ändert sich eine für das Ausmaß maßgebende
    Voraussetzung, ist sie neu zu bemessen (Abs 1). Stellt sich die Zuerkennung oder die Bemessung nachträglich als nicht begründet
    heraus, ist sie zu widerrufen oder rückwirkend zu berichtigen (Abs 2).
    @key p30/abs1
    @key p30/abs2 -/
def folge : Anlass → Folge
  | .voraussetzungFaelltWeg => .einstellen
  | .ausmassAendertSich => .neuBemessen
  | .zuerkennungUnbegruendet true => .widerrufen
  | .bemessungUnbegruendet true => .rueckwirkendBerichtigen
  | .zuerkennungUnbegruendet false => .nichtsNachParagraph30
  | .bemessungUnbegruendet false => .nichtsNachParagraph30

/-- Befund: Jeder Anlass hat seine Folge; ein von Anfang an bekannter Mangel löst Abs 2 nicht aus (vergleiche Rechtssatz RS0126122
    zu § 31 Abs 2: Der Widerrufsgrund muss sich erst nachträglich herausgestellt haben). -/
theorem folge_beispiele :
    folge .voraussetzungFaelltWeg = .einstellen ∧ folge .ausmassAendertSich = .neuBemessen ∧
    folge (.zuerkennungUnbegruendet true) = .widerrufen ∧ folge (.bemessungUnbegruendet true) = .rueckwirkendBerichtigen ∧
    folge (.zuerkennungUnbegruendet false) = .nichtsNachParagraph30 ∧
    folge (.bemessungUnbegruendet false) = .nichtsNachParagraph30 := by decide

/-! ## Rückforderung (§ 31) -/

/-- Die Tatsachen zur Rückforderung nach § 31 Abs 1 und 2; Tatsachen sind Pflichtfelder, die Wertung hat die Voreinstellung `offen`. -/
structure Rueckforderungslage where
  /-- Die Leistung wurde eingestellt, herabgesetzt, widerrufen oder berichtigt (Abs 1). -/
  erledigung : Bool
  /-- Der Bezug wurde durch unrichtige Angaben oder durch Verschweigen von Tatsachen herbeigeführt (Abs 1). -/
  unrichtigeAngabenOderVerschwiegen : Bool
  /-- Der Empfänger musste erkennen, dass die Leistung nicht oder nicht in dieser Höhe gebührte (Abs 1; Wertung). -/
  erkennenMusste : Wertung := .offen
  /-- Eine oder mehrere Anspruchsvoraussetzungen lagen bei Antragstellung nicht vor oder sind nachträglich weggefallen (Abs 2 Satz 1). -/
  voraussetzungFehlteOderFielWeg : Bool
  /-- Die zur Ermittlung des Gesamtbetrages der maßgeblichen Einkünfte erforderliche Mitwirkung wird trotz Aufforderung innerhalb
      angemessener Frist verweigert (Abs 2 Satz 1). -/
  mitwirkungVerweigert : Bool
  /-- Der von der Abgabenbehörde übermittelte Gesamtbetrag der maßgeblichen Einkünfte ergibt ohne Verschulden des Empfängers, dass die
      Leistung nicht oder nicht in diesem Umfang gebührte (Abs 2 Satz 2). -/
  einkuenfteErgebenNichtGebuehr : Bool
  /-- Dem Krankenversicherungsträger waren bei der Gewährung schon alle maßgebenden Umstände bekannt (Rechtssatz RS0126122). -/
  traegerKannteAlleUmstaende : Bool
  /-- Der Empfänger hat die Leistung gutgläubig verbraucht (Rechtssatz RS0124064: kein Einwand; ohne Wirkung auf das Ergebnis). -/
  gutglaeubigVerbraucht : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung zur Rückforderung. -/
inductive Rueckforderung where
  /-- Der Empfänger ist zum Ersatz zu verpflichten. -/
  | zuVerpflichten
  /-- Weder Abs 1 noch Abs 2 trifft zu. -/
  | keinTatbestand
  /-- Es hängt von der offenen Wertung ab (musste erkennen). -/
  | offen
  /-- Es gab keine Einstellung, Herabsetzung, Widerruf oder Berichtigung, Abs 1 und 2 setzen sie voraus. -/
  | nichtAusgeloest
  deriving DecidableEq, Repr

/-- § 31 Abs 1 und 2 KBGG: Bei Einstellung, Herabsetzung, Widerruf oder Berichtigung ist der Empfänger zum Ersatz zu verpflichten, wenn
    er den Bezug durch unrichtige Angaben oder Verschweigen herbeigeführt hat oder erkennen musste, dass die Leistung nicht gebührte
    (Abs 1); ebenso, wenn eine Anspruchsvoraussetzung fehlte oder wegfiel oder die Mitwirkung verweigert wird (Abs 2 Satz 1; nicht, wenn
    der Träger alle Umstände kannte, RS0126122), und wenn die übermittelten Einkünfte ohne Verschulden ergeben, dass die Leistung nicht
    gebührte (Abs 2 Satz 2; unabhängig von Satz 1, RS0128672). Feststehendes schlägt Offenes: Trifft ein Tatbestand fest zu, ist das
    Ergebnis „zu verpflichten“, auch wenn „musste erkennen“ offen ist.
    @key p31/abs1
    @key p31/abs2/satz1
    @key p31/abs2/satz2 -/
def rueckforderung (l : Rueckforderungslage) : Rueckforderung :=
  if l.erledigung = false then .nichtAusgeloest
  else
    match Wertung.oder (Wertung.oder (Wertung.ofBool l.unrichtigeAngabenOderVerschwiegen) l.erkennenMusste)
        (Wertung.oder (Wertung.ofBool ((l.voraussetzungFehlteOderFielWeg || l.mitwirkungVerweigert) && !l.traegerKannteAlleUmstaende))
          (Wertung.ofBool l.einkuenfteErgebenNichtGebuehr)) with
    | .ja => .zuVerpflichten
    | .nein => .keinTatbestand
    | .offen => .offen

/-- Befund: Jeder Tatbestand allein genügt; ohne Erledigung ist die Pflicht nicht ausgelöst. -/
theorem rueckforderung_tatbestaende :
    rueckforderung ⟨true, true, .nein, false, false, false, false, false⟩ = .zuVerpflichten ∧
    rueckforderung ⟨true, false, .ja, false, false, false, false, false⟩ = .zuVerpflichten ∧
    rueckforderung ⟨true, false, .nein, true, false, false, false, false⟩ = .zuVerpflichten ∧
    rueckforderung ⟨true, false, .nein, false, true, false, false, false⟩ = .zuVerpflichten ∧
    rueckforderung ⟨true, false, .nein, false, false, true, false, false⟩ = .zuVerpflichten ∧
    rueckforderung ⟨true, false, .nein, false, false, false, false, false⟩ = .keinTatbestand ∧
    rueckforderung ⟨false, true, .ja, true, true, true, false, false⟩ = .nichtAusgeloest := by decide

/-- Befund (Rechtssatz RS0126122): Kannte der Träger bei der Gewährung alle Umstände, besteht aus Abs 2 Satz 1 kein Anspruch. -/
theorem traeger_kannte_alles :
    rueckforderung ⟨true, false, .nein, true, false, false, true, false⟩ = .keinTatbestand ∧
    rueckforderung ⟨true, false, .nein, true, false, false, false, false⟩ = .zuVerpflichten := by decide

/-- Befund (Rechtssatz RS0128672): Satz 2 verlangt keinen Tatbestand des Satzes 1. -/
theorem satz2_ohne_satz1 :
    rueckforderung ⟨true, false, .nein, false, false, true, false, false⟩ = .zuVerpflichten := by decide

/-- Befund (Rechtssatz RS0124064): Der gutgläubige Verbrauch ändert das Ergebnis nicht. -/
theorem gutglaeubiger_verbrauch_unerheblich (l : Rueckforderungslage) :
    rueckforderung { l with gutglaeubigVerbraucht := true } = rueckforderung { l with gutglaeubigVerbraucht := false } := by
  simp [rueckforderung]

/-- Befund: Bleibt „musste erkennen“ offen und trifft sonst nichts fest zu, bleibt das Ergebnis offen. -/
theorem erkennen_offen_bleibt_offen :
    rueckforderung ⟨true, false, .offen, false, false, false, false, false⟩ = .offen ∧
    rueckforderung ⟨true, false, .offen, false, false, true, false, false⟩ = .zuVerpflichten := by decide

/-- § 31 Abs 3 KBGG: Eine dritte Person kann zum Ersatz verpflichtet werden, wenn sie eine Anzeige unterlassen oder falsche Angaben
    gemacht und hierdurch den unberechtigten Bezug verursacht oder ermöglicht hat. „Kann“: eine Möglichkeit, keine Pflicht.
    @key p31/abs3 -/
def dritterErsatzMoeglich (anzeigeUnterlassen falscheAngaben verursachtOderErmoeglicht : Bool) : Bool :=
  (anzeigeUnterlassen || falscheAngaben) && verursachtOderErmoeglicht

/-- Befund: Beide Handlungen reichen einzeln, aber nur mit Ursächlichkeit oder Ermöglichung. -/
theorem dritter_grenzen :
    dritterErsatzMoeglich true false true = true ∧ dritterErsatzMoeglich false true true = true ∧
    dritterErsatzMoeglich true true false = false ∧ dritterErsatzMoeglich false false true = false := by decide

/-- Ergebnis zu § 31 Abs 3a. -/
inductive Absehen where
  /-- Von Amts wegen von der Rückforderung abzusehen. -/
  | abzusehen
  /-- Abs 3a verlangt es nicht (die Rückforderung bleibt nach Abs 1 und 2 zu prüfen). -/
  | nichtNachAbs3a
  /-- Es hängt von der offenen Wertung zum Fristende ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 3a KBGG: Wird der Tod des Kindes nicht rechtzeitig gemeldet, ist von Amts wegen von der Rückforderung abzusehen, wenn die
    Meldung binnen 31 Tagen ab dem Tod des Kindes erfolgt (Satz 1; der Todestag zählt nicht mit, Annahme). Wird durch den Tod des
    beziehenden Elternteils oder des Kindes die Mindestbezugsdauer nicht erfüllt, ist ebenfalls abzusehen (Satz 2).
    @key p31/abs3a/satz1
    @key p31/abs3a/satz2 -/
def absehenTod (regel : Regel) (kal : Fristkalender) (todTag meldeTag : Nat) (mindestbezugsdauerVerfehlt : Bool) : Absehen :=
  if mindestbezugsdauerVerfehlt then .abzusehen
  else
    match (regel.ende kal (todTag + 31)).rechtzeitig meldeTag with
    | .ja => .abzusehen
    | .nein => .nichtNachAbs3a
    | .offen => .offen

/-- Befund: Meldung am 31. Tag ja, am 32. nein (Todestag Montag, 4. Oktober 2027, Fristende Donnerstag, 4. November 2027); die
    verfehlte Mindestbezugsdauer genügt allein. -/
theorem absehen_grenzen :
    absehenTod .art5 (argKalender .nein) (Datum.toTag ⟨2027, 10, 4⟩) (Datum.toTag ⟨2027, 11, 4⟩) false = .abzusehen ∧
    absehenTod .art5 (argKalender .nein) (Datum.toTag ⟨2027, 10, 4⟩) (Datum.toTag ⟨2027, 11, 5⟩) false = .nichtNachAbs3a ∧
    absehenTod .art5 (argKalender .nein) (Datum.toTag ⟨2027, 10, 4⟩) (Datum.toTag ⟨2027, 12, 31⟩) true = .abzusehen := by
  decide +kernel

/-- Die Tatsachen zur Ersatzpflicht des Partners (§ 31 Abs 3b). -/
structure Partnerfall where
  /-- Der unberechtigt bezogene Betrag in Cent. -/
  unberechtigtCent : Nat
  /-- Der unberechtigte Bezug erfolgte während aufrechter Wirtschaftsgemeinschaft mit dem beziehenden Elternteil. -/
  wirtschaftsgemeinschaft : Bool
  /-- Der Partner hat den unberechtigten Bezug ermöglicht oder verursacht. -/
  ermoeglichtOderVerursacht : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 3b Satz 1 und 2 KBGG: Der Partner kann bis zur Hälfte des unberechtigt Bezogenen zum Ersatz verpflichtet werden, soweit
    der Bezug während aufrechter Wirtschaftsgemeinschaft erfolgte (Satz 1); hat er den Bezug ermöglicht oder verursacht, kann er zum
    vollen Ersatz verpflichtet werden (Satz 2). Das Ergebnis ist der höchste Betrag (Cent); `none`: Abs 3b Satz 1 und 2 geben keine
    Möglichkeit (wegen Satz 3 und 4 siehe unten). Die Hälfte ist abgerundet (höchstens die Hälfte).
    @key p31/abs3b/satz1
    @key p31/abs3b/satz2 -/
def partnerHoechstersatzCent (f : Partnerfall) : Option Nat :=
  if f.ermoeglichtOderVerursacht then some f.unberechtigtCent
  else if f.wirtschaftsgemeinschaft then some (f.unberechtigtCent / 2)
  else none

/-- Befund: Voll bei Ermöglichen oder Verursachen (auch ohne Wirtschaftsgemeinschaft), sonst die Hälfte, sonst nichts; die Hälfte von
    10 001 Cent ist 5 000 Cent (höchstens die Hälfte). -/
theorem partner_grenzen :
    partnerHoechstersatzCent ⟨10000, true, true⟩ = some 10000 ∧ partnerHoechstersatzCent ⟨10000, false, true⟩ = some 10000 ∧
    partnerHoechstersatzCent ⟨10000, true, false⟩ = some 5000 ∧ partnerHoechstersatzCent ⟨10001, true, false⟩ = some 5000 ∧
    partnerHoechstersatzCent ⟨10000, false, false⟩ = none := by decide

/-- § 31 Abs 3b Satz 3 KBGG: Hat der Partner den unberechtigten Bezug der Beihilfe zum pauschalen Kinderbetreuungsgeld verursacht, kann
    er zum Ersatz der Leistung verpflichtet werden. Der Satz nennt keine Höchstgrenze; „kann“ ist eine Möglichkeit.
    @key p31/abs3b/satz3 -/
def partnerBeihilfeErsatzMoeglich (beihilfeVerursacht : Bool) : Bool := beihilfeVerursacht

/-- Befund: Nur die Verursachung der Beihilfe eröffnet die Möglichkeit. -/
theorem partner_beihilfe_beispiele : partnerBeihilfeErsatzMoeglich true = true ∧ partnerBeihilfeErsatzMoeglich false = false := by decide

/-- § 31 Abs 3c KBGG: Rückforderungen nach dem FamZeitbG werden auf die Leistungen dieses Elternteils voll, dem anderen Elternteil bis
    zur Hälfte aufgerechnet. Das Ergebnis ist der höchste aufrechenbare Betrag in Cent (nie mehr als die Rückforderung).
    @key p31/abs3c -/
def aufrechnungFamZeitbGCent (rueckforderungCent leistungCent : Nat) (selberElternteil : Bool) : Nat :=
  min rueckforderungCent (if selberElternteil then leistungCent else leistungCent / 2)

/-- § 31 Abs 4 Satz 1 und 2 KBGG: Rückforderungen nach Abs 1 bis 3 können auf die zu erbringenden Leistungen bis zur Hälfte
    aufgerechnet werden (Satz 1); zur Forderungssicherung ist eine vorläufige Aufrechnung bis zur Hälfte möglich (Satz 2). Das
    Ergebnis ist der höchste aufrechenbare Betrag in Cent.
    @key p31/abs4/satz1
    @key p31/abs4/satz2 -/
def aufrechnungCent (rueckforderungCent leistungCent : Nat) : Nat :=
  min rueckforderungCent (leistungCent / 2)

/-- Befund: Die Aufrechnung nach Abs 4 ist nie höher als die Hälfte der Leistung und nie höher als die Rückforderung; nach Abs 3c
    gegen den anderen Elternteil gilt dasselbe, gegen denselben Elternteil die ganze Leistung. -/
theorem aufrechnung_grenzen :
    aufrechnungCent 50000 20000 = 10000 ∧ aufrechnungCent 5000 20000 = 5000 ∧ aufrechnungCent 50000 20001 = 10000 ∧
    aufrechnungFamZeitbGCent 50000 20000 true = 20000 ∧ aufrechnungFamZeitbGCent 50000 20000 false = 10000 ∧
    aufrechnungFamZeitbGCent 5000 20000 true = 5000 := by decide

/-- Befund: Für jeden Betrag gilt: höchstens die Hälfte der Leistung. -/
theorem aufrechnung_hoechstens_haelfte (r l : Nat) : 2 * aufrechnungCent r l ≤ l := by
  unfold aufrechnungCent; omega

/-- Ergebnis zu § 31 Abs 5 Satz 1. -/
inductive Ratenzahlung where
  | zuGewaehren
  | nichtNachAbs5
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 5 Satz 1 KBGG: Ratenzahlungen sind zu gewähren, wenn auf Grund der wirtschaftlichen Verhältnisse des Schuldners die
    Hereinbringung der rechtskräftigen Forderung in einem Betrag nicht möglich ist (Wertung).
    @key p31/abs5/satz1 -/
def ratenzahlung (inEinemBetragNichtMoeglich : Wertung) : Ratenzahlung :=
  match inEinemBetragNichtMoeglich with
  | .ja => .zuGewaehren
  | .nein => .nichtNachAbs5
  | .offen => .offen

/-- Befund: Jeder Ausgang. -/
theorem ratenzahlung_beispiele :
    ratenzahlung .ja = .zuGewaehren ∧ ratenzahlung .nein = .nichtNachAbs5 ∧ ratenzahlung .offen = .offen := by decide

/-- § 31 Abs 6 KBGG: Werden Ratenzahlungen bewilligt oder Rückforderungen gestundet, dürfen keine Zinsen ausbedungen werden.
    `some false`: Zinsen sind nicht zulässig; `none`: Abs 6 sagt nichts (keine Bewilligung).
    @key p31/abs6 -/
def zinsenAusbedingbar (ratenOderStundung : Bool) : Option Bool :=
  if ratenOderStundung then some false else none

/-- Befund: Mit Raten oder Stundung keine Zinsen; ohne sagt Abs 6 nichts. -/
theorem zinsen_beispiele : zinsenAusbedingbar true = some false ∧ zinsenAusbedingbar false = none := by decide

/-- Der letzte Tag der Frist von `jahre` Jahren ab einem Datum (dasselbe Kalenderdatum nach `jahre` Jahren), als Tagesnummer. -/
def jahresfristEnde (beginn : Datum) (jahre : Nat) : Nat := Datum.toTag (beginn.plusJahre jahre)

/-- Zwei Lesarten einer Frist (mit und ohne Verschiebung eines freien Endtages): Wo sie auseinandergehen, ist das Ergebnis `offen`. Der Wortlaut
    des § 31 Abs 7 sagt nicht, ob die Verschiebungsregel auch für Höchst- und Verjährungsfristen gilt; keine Rechtsprechung entscheidet das. -/
def lesartenAbgleich (a b : Wertung) : Wertung := if a = b then a else .offen

/-- § 31 Abs 7 Satz 1 KBGG, Lesart mit Verschiebung: Die Frist endet mit Ablauf des 31. Dezember des siebten Jahres nach dem Bezugsjahr,
    verschoben nach `regel`, falls dieser Tag frei ist. -/
def bescheidBinnenSiebenJahrenVerschoben (regel : Regel) (kal : Fristkalender) (bezugsjahr bescheidTag : Nat) : Wertung :=
  (regel.ende kal (Datum.toTag ⟨bezugsjahr + 7, 12, 31⟩)).rechtzeitig bescheidTag

/-- § 31 Abs 7 Satz 1 KBGG: Ein Bescheid über die Rückforderung ist nur binnen 7 Jahren, gerechnet ab Ablauf des Kalenderjahres, in dem
    die Leistungen zu Unrecht bezogen wurden, zulässig. Die Frist endet mit Ablauf des 31. Dezember des siebten Jahres nach dem Bezugsjahr;
    ob ein freier Endtag verschoben wird, sagt der Text nicht: beide Lesarten (mit Verschiebung nach `regel`, ohne Verschiebung), `offen`, wo sie
    auseinandergehen.
    @key p31/abs7/satz1 -/
def bescheidBinnenSiebenJahren (regel : Regel) (kal : Fristkalender) (bezugsjahr bescheidTag : Nat) : Wertung :=
  lesartenAbgleich (bescheidBinnenSiebenJahrenVerschoben regel kal bezugsjahr bescheidTag)
    (Wertung.ofBool (decide (bescheidTag ≤ Datum.toTag ⟨bezugsjahr + 7, 12, 31⟩)))

/-- Befund: Für Bezüge im Jahr 2020 ist ein Bescheid bis 31. Dezember 2027 zulässig, ab 1. Jänner 2028 nicht (der 31. Dezember 2027
    ist ein Freitag und kein freier Tag); für 2021 ist der 31. Dezember 2028 ein Sonntag und der 1. Jänner 2029 ein Feiertag: Mit Verschiebung
    (Art 5 EuFrÜb) reicht ein Bescheid bis Dienstag, 2. Jänner 2029; ohne Verschiebung nicht. Die Lesarten gehen am 1. und 2. Jänner 2029
    auseinander (Ergebnis `offen`); am 31. Dezember 2028 selbst und ab 3. Jänner 2029 stimmen sie überein. -/
theorem sieben_jahre_grenzen :
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2020 (Datum.toTag ⟨2027, 12, 31⟩) = .ja ∧
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2020 (Datum.toTag ⟨2028, 1, 1⟩) = .nein ∧
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2021 (Datum.toTag ⟨2028, 12, 31⟩) = .ja ∧
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2021 (Datum.toTag ⟨2029, 1, 1⟩) = .offen ∧
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2021 (Datum.toTag ⟨2029, 1, 2⟩) = .offen ∧
    bescheidBinnenSiebenJahren .art5 (argKalender .nein) 2021 (Datum.toTag ⟨2029, 1, 3⟩) = .nein ∧
    bescheidBinnenSiebenJahrenVerschoben .art5 (argKalender .nein) 2021 (Datum.toTag ⟨2029, 1, 2⟩) = .ja := by
  decide +kernel

/-- Läuft eine Frist von `jahre` Jahren ab `beginn` zum Tag `heute` schon ab (`ja`), nicht (`nein`)? Das Ende ist das Datum nach `jahre`
    Jahren, verschoben nach `regel`; „abgelaufen“ ab dem Tag danach. -/
def jahresfristAbgelaufenVerschoben (regel : Regel) (kal : Fristkalender) (beginn : Datum) (jahre heute : Nat) : Wertung :=
  Wertung.nicht ((regel.ende kal (jahresfristEnde beginn jahre)).rechtzeitig heute)

/-- Dieselbe Frage in beiden Lesarten (mit Verschiebung nach `regel`, ohne Verschiebung): `offen`, wo sie auseinandergehen (§ 31 Abs 7 Satz 2
    und 3 sagen nicht, ob für diese Fristen die Verschiebung gilt). -/
def jahresfristAbgelaufen (regel : Regel) (kal : Fristkalender) (beginn : Datum) (jahre heute : Nat) : Wertung :=
  lesartenAbgleich (jahresfristAbgelaufenVerschoben regel kal beginn jahre heute)
    (Wertung.ofBool (decide (jahresfristEnde beginn jahre < heute)))

/-- § 31 Abs 7 Satz 2 KBGG: Ein Rückforderungsbescheid tritt nach Ablauf von 3 Jahren ab Eintritt der Rechtskraft außer Kraft, wenn er
    bis dahin nicht vollzogen wurde (§ 68 Abs 2 ASVG zweiter und dritter Satz gelten sinngemäß: nicht modelliert). Beide Lesarten zur
    Verschiebung des Endes (siehe `jahresfristAbgelaufen`).
    @key p31/abs7/satz2 -/
def bescheidAusserKraft (regel : Regel) (kal : Fristkalender) (rechtskraft : Datum) (vollzogen : Bool) (heute : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (!vollzogen)) (jahresfristAbgelaufen regel kal rechtskraft 3 heute)

/-- § 31 Abs 7 Satz 3 KBGG: Das Recht auf Berichtigung der vorläufigen Auszahlung nach § 33 Abs 5 mangels Einkommensteuerbescheid und
    auf Berichtigung wegen Abänderung oder Aufhebung des Einkommensteuerbescheides verjährt nach Ablauf von 3 Jahren ab Bezugsbeginn.
    Beide Lesarten zur Verschiebung des Endes (siehe `jahresfristAbgelaufen`).
    @key p31/abs7/satz3 -/
def berichtigungVerjaehrt (regel : Regel) (kal : Fristkalender) (bezugsbeginn : Datum) (heute : Nat) : Wertung :=
  jahresfristAbgelaufen regel kal bezugsbeginn 3 heute

/-- Befund: Rechtskraft am Mittwoch, 1. Dezember 2027: Ende nach drei Jahren am Sonntag, 1. Dezember 2030. Mit Verschiebung (Art 5 EuFrÜb)
    endet die Frist am Montag, 2. Dezember 2030, ohne Verschiebung am Sonntag; am 2. Dezember 2030 gehen die Lesarten auseinander (`offen`);
    am Dienstag, 3. Dezember 2030, ist der Bescheid außer Kraft, wenn er nicht vollzogen wurde, sonst nie; die Verjährung der Berichtigung
    folgt demselben Ende. -/
theorem drei_jahre_grenzen :
    bescheidAusserKraft .art5 (argKalender .nein) ⟨2027, 12, 1⟩ false (Datum.toTag ⟨2030, 12, 1⟩) = .nein ∧
    bescheidAusserKraft .art5 (argKalender .nein) ⟨2027, 12, 1⟩ false (Datum.toTag ⟨2030, 12, 2⟩) = .offen ∧
    bescheidAusserKraft .art5 (argKalender .nein) ⟨2027, 12, 1⟩ false (Datum.toTag ⟨2030, 12, 3⟩) = .ja ∧
    bescheidAusserKraft .art5 (argKalender .nein) ⟨2027, 12, 1⟩ true (Datum.toTag ⟨2030, 12, 3⟩) = .nein ∧
    berichtigungVerjaehrt .art5 (argKalender .nein) ⟨2027, 12, 1⟩ (Datum.toTag ⟨2030, 12, 2⟩) = .offen ∧
    jahresfristAbgelaufenVerschoben .art5 (argKalender .nein) ⟨2027, 12, 1⟩ 3 (Datum.toTag ⟨2030, 12, 2⟩) = .nein ∧
    berichtigungVerjaehrt .art5 (argKalender .nein) ⟨2027, 12, 1⟩ (Datum.toTag ⟨2030, 12, 3⟩) = .ja := by
  decide +kernel

/-! ## Mitwirkung (§ 32) -/

/-- Personen und Stellen, die § 32 nennt oder nicht nennt. -/
inductive Beteiligter where
  | antragsteller
  | andererElternteil
  | partnerImGemeinsamenHaushalt
  | partnerAusserhalbDesHaushalts
  | dienstgeberOderMeldepflichtiger
  | kinderUndJugendhilfetraeger
  | sonstigeDritte
  deriving DecidableEq, Repr

/-- § 32 Abs 1 KBGG: Mitzuwirken haben der Antragsteller, der andere Elternteil und der mit dem Antragsteller im gemeinsamen Haushalt
    lebende Partner. `false`: Abs 1 nennt die Person nicht.
    @key p32/abs1 -/
def mitwirkungspflichtigNachAbs1 : Beteiligter → Bool
  | .antragsteller => true
  | .andererElternteil => true
  | .partnerImGemeinsamenHaushalt => true
  | _ => false

/-- § 32 Abs 2 KBGG: Auskunft über alles für den Vollzug Erforderliche haben Dienstgeber und sonstige meldepflichtige Personen und
    Stellen sowie der zuständige Kinder- und Jugendhilfeträger zu erteilen. `false`: Abs 2 nennt die Person nicht.
    @key p32/abs2 -/
def auskunftspflichtigNachAbs2 : Beteiligter → Bool
  | .dienstgeberOderMeldepflichtiger => true
  | .kinderUndJugendhilfetraeger => true
  | _ => false

/-- Befund: Wer nach Abs 1 oder Abs 2 genannt ist; der Partner außerhalb des Haushalts und Dritte nicht. -/
theorem beteiligte_beispiele :
    mitwirkungspflichtigNachAbs1 .partnerImGemeinsamenHaushalt = true ∧ mitwirkungspflichtigNachAbs1 .partnerAusserhalbDesHaushalts = false ∧
    mitwirkungspflichtigNachAbs1 .dienstgeberOderMeldepflichtiger = false ∧
    auskunftspflichtigNachAbs2 .kinderUndJugendhilfetraeger = true ∧ auskunftspflichtigNachAbs2 .antragsteller = false ∧
    auskunftspflichtigNachAbs2 .sonstigeDritte = false := by decide

/-- § 32 Abs 3 KBGG: Wer seinen Mitteilungs- oder Mitwirkungspflichten (§ 29, § 32 Abs 1 und 2) trotz Aufforderung nicht oder nicht
    gehörig nachkommt, kann zum Ersatz der dadurch ausgelösten Verwaltungs- und Verfahrenskosten verpflichtet werden („kann“).
    @key p32/abs3 -/
def kostenersatzMoeglich (aufgefordert nichtOderNichtGehoerigNachgekommen : Bool) : Bool :=
  aufgefordert && nichtOderNichtGehoerigNachgekommen

/-- Befund: Beide Voraussetzungen sind nötig. -/
theorem kostenersatz_beispiele :
    kostenersatzMoeglich true true = true ∧ kostenersatzMoeglich true false = false ∧ kostenersatzMoeglich false true = false := by decide

/-- § 32 Abs 4 Satz 1 KBGG: Kommt der antragstellende Elternteil trotz zweimaliger schriftlicher Aufforderung seinen persönlichen
    Mitwirkungs- oder Mitteilungspflichten nicht nach und wird dadurch die Aufklärung des Sachverhalts erheblich erschwert oder
    verhindert (Wertung), kann der Träger den Leistungsanspruch ohne weitere Ermittlungen ablehnen. „Zweimalig“ heißt hier: mindestens
    zwei Aufforderungen (Annahme).
    @key p32/abs4/satz1 -/
def ablehnungOhneErmittlungMoeglich (schriftlicheAufforderungen : Nat) (aufklaerungErheblichErschwert : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (2 ≤ schriftlicheAufforderungen))) aufklaerungErheblichErschwert

/-- Befund: Mit einer Aufforderung steht „nein“ fest, auch bei offener Erschwerung; mit zwei hängt es an der Wertung. -/
theorem ablehnung_grenzen :
    ablehnungOhneErmittlungMoeglich 1 .ja = .nein ∧ ablehnungOhneErmittlungMoeglich 1 .offen = .nein ∧
    ablehnungOhneErmittlungMoeglich 2 .ja = .ja ∧ ablehnungOhneErmittlungMoeglich 2 .nein = .nein ∧
    ablehnungOhneErmittlungMoeglich 3 .offen = .offen := by decide

/-- Ergebnis zu § 32 Abs 4 Satz 2. -/
inductive NeuerAntrag where
  /-- Der neue Antrag wird sofort zurückgewiesen. -/
  | sofortZurueckzuweisen
  /-- Aus diesem Grund wird er nicht sofort zurückgewiesen (andere Gründe bleiben unberührt). -/
  | nichtAusDiesemGrund
  deriving DecidableEq, Repr

/-- § 32 Abs 4 Satz 2 KBGG: Der Elternteil kann einen neuen Antrag stellen, der jedoch nur dann nicht sofort zurückgewiesen wird, wenn
    gleichzeitig mit der Antragstellung die Mitwirkungs- und Meldepflichten in vollem Umfang erfüllt werden.
    @key p32/abs4/satz2 -/
def neuerAntrag (pflichtenGleichzeitigVollErfuellt : Bool) : NeuerAntrag :=
  if pflichtenGleichzeitigVollErfuellt then .nichtAusDiesemGrund else .sofortZurueckzuweisen

/-- Befund: Beide Ausgänge. -/
theorem neuer_antrag_beispiele :
    neuerAntrag true = .nichtAusDiesemGrund ∧ neuerAntrag false = .sofortZurueckzuweisen := by decide

/-- Befund: Mitwirkungs- und Auskunftspflichtige im Einzelnen nach Abs 1 und Abs 2. -/
theorem beteiligte_einzeln :
    mitwirkungspflichtigNachAbs1 .antragsteller = true ∧ mitwirkungspflichtigNachAbs1 .andererElternteil = true ∧
    mitwirkungspflichtigNachAbs1 .dienstgeberOderMeldepflichtiger = false ∧
    auskunftspflichtigNachAbs2 .dienstgeberOderMeldepflichtiger = true ∧ auskunftspflichtigNachAbs2 .kinderUndJugendhilfetraeger = true ∧
    auskunftspflichtigNachAbs2 .antragsteller = false := by decide

end AustrianLawLean.KBGG.MitteilungBerichtigungRueckforderung
