import AustrianLawLean.Grundlagen.Wertung

/-!
# Bevollmächtigungsvertrag: Begriff, Entgelt, Form und besondere Vollmachten (§§ 1002 bis 1008, 1027 bis 1029 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweiundzwanzigstes Hauptstück „Von der Bevollmächtigung und andern Arten der Geschäftsführung“: § 1002 (`NOR12018731`, Überschrift „Bevollmächtigungsvertrag.“), § 1003 (`NOR12018732`), § 1004 (`NOR12018733`, „Eintheilung der Bevollmächtigung in eine unentgeldliche oder entgeldliche;“), § 1005 (`NOR12018734`, „mündliche oder schriftliche;“), § 1006 (`NOR12018735`, „allgemeine oder besondere;“), § 1007 (`NOR12018736`, „unumschränkte, oder beschränkte;“), § 1008 (`NOR12018737`), § 1027 (`NOR12018756`, „Stillschweigende Bevollmächtigung der Dienstpersonen.“), § 1028 (`NOR12018757`), § 1029 (`NOR40070125`). Die Pflichten der Beteiligten stehen in `ABGB.GewalthaberPflichten` und `ABGB.GewaltgeberPflichten`, die Wirkung gegenüber Dritten in `ABGB.Vertretungswirkung`, das Ende der Vollmacht in `ABGB.VollmachtEnde`. Zum Umfang der Vollmacht im Verkehr mit Verbrauchern siehe `KSchG.Vertretungsmacht`, zur Vertretungsmacht bei Verweisnormen `ABGB.Verweisnormen`.

Zitate:
* **§ 1002 ABGB:** „Der Vertrag, wodurch jemand ein ihm aufgetragenes Geschäft im Nahmen des Andern zur Besorgung übernimmt, heißt Bevollmächtigungsvertrag.“
* **§ 1003 ABGB:** „Personen, welche zur Besorgung bestimmter Geschäfte öffentlich bestellt worden, sind schuldig, über einen darauf sich beziehenden Auftrag ohne Zögerung gegen den Auftragenden sich ausdrücklich zu erklären, ob sie denselben annehmen oder nicht; widrigen Falls bleiben sie dem Auftragenden für den dadurch veranlaßten Nachtheil verantwortlich.“
* **§ 1004 ABGB:** „Wird für die Besorgung eines fremden Geschäftes entweder ausdrücklich, oder nach dem Stande des Geschäftsträgers auch nur stillschweigend eine Belohnung bedungen; so gehört der Vertrag zu den entgeldlichen, außer dem aber zu den unentgeldlichen.“
* **§ 1005 ABGB:** „Bevollmächtigungsverträge können mündlich oder schriftlich geschlossen werden. Die von dem Gewaltgeber dem Gewalthaber hierüber ausgestellte Urkunde wird Vollmacht genannt.“
* **§ 1006 ABGB:** „Es gibt allgemeine und besondere Vollmachten, je nachdem jemanden die Besorgung aller, oder nur einiger Geschäfte anvertraut wird. Die besonderen Vollmachten können bloß gerichtliche oder bloß außergerichtliche Geschäfte überhaupt; oder sie können einzelne Angelegenheiten der einen oder der andern Gattung zum Gegenstande haben.“
* **§ 1007 ABGB:** „Vollmachten werden entweder mit unumschränkter oder mit beschränkter Freyheit zu handeln ertheilet. Durch die erstere wird der Gewalthaber berechtiget, das Geschäft nach seinem besten Wissen und Gewissen zu leiten; durch die letztere aber werden ihm die Gränzen, wie weit, und die Art, wie er dasselbe betreiben soll, vorgeschrieben.“
* **§ 1008 ABGB:** „Folgende Geschäfte: Wenn im Nahmen eines Andern Sachen veräußert, oder entgeldlich übernommen; Anleihen oder Darleihen geschlossen; Geld oder Geldeswerth erhoben; Processe anhängig gemacht; Eide aufgetragen, angenommen oder zurückgeschoben, oder Vergleiche getroffen werden sollen, erfordern eine besondere, auf diese Gattungen der Geschäfte lautende Vollmacht. Wenn aber eine Erbschaft unbedingt angenommen oder ausgeschlagen; Gesellschaftsverträge errichtet; Schenkungen gemacht; das Befugniß, einen Schiedsrichter zu wählen, eingeräumt, oder Rechte unentgeldlich aufgegeben werden sollen; ist eine besondere, auf das einzelne Geschäft ausgestellte Vollmacht nothwendig. Allgemeine, selbst unbeschränkte Vollmachten sind in diesen Fällen nur hinreichend, wenn die Gattung des Geschäftes in der Vollmacht ausgedrücket worden ist.“
* **§ 1027 ABGB:** „Die in diesem Hauptstücke enthaltenen Vorschriften haben auch ihre Anwendung auf die Eigenthümer einer Handlung, eines Schiffes, Kaufladens oder andern Gewerbes, welche die Verwaltung einem Factor, Schiffer, Ladendiener oder andern Geschäftsträgern anvertrauen.“
* **§ 1028 ABGB:** „Die Rechte solcher Geschäftsführer sind vorzüglich aus der Urkunde ihrer Bestellung, dergleichen unter Handelsleuten das ordentlich kundgemachte Befugniß der Unterzeichnung (Firma) ist, zu beurtheilen.“
* **§ 1029 Abs 1 ABGB:** „Ist die Vollmacht nicht schriftlich gegeben worden; so wird ihr Umfang aus dem Gegenstande, und aus der Natur des Geschäftes beurtheilet. Wer einem Andern eine Verwaltung anvertraut hat, von dem wird vermuthet, daß er ihm auch die Macht eingeräumt habe, alles dasjenige zu thun, was die Verwaltung selbst erfordert und was gewöhnlich damit verbunden ist (§. 1009).“
* **§ 1029 Abs 2 ABGB:** „Der Überbringer einer Quittung gilt als ermächtigt, die Leistung zu empfangen, sofern nicht dem Leistenden bekannte Umstände der Annahme einer solchen Ermächtigung entgegenstehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, jeweils die ersten zehn Treffer mit Text abgefragt: `ris.py judikatur "ABGB §1002"` (223 Treffer), `"ABGB §1004"` (26), `"ABGB §1005"` (14), `"ABGB §1008"` (50), `"ABGB §1029"` (297); alle Treffer gelesen bei `"ABGB §1003"` (3), `"ABGB §1006"` (2), `"ABGB §1007"` (10), `"ABGB §1027"` (4), `"ABGB §1028"` (2). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die zitierten Rechtssätze sind ganz gelesen, die übrigen nur im Anfang.
* **§ 1002, OGH RS0019377** (`ECLI:AT:OGH0002:1979:RS0019377`, 2 Entscheidungen, zuletzt 2 Ob 91/23f, 16. 5. 2023, bei der Abfrage zu § 1004 gefunden): »Die Geschäftsbesorgung besteht im Rahmen eines Auftrags in der Vornahme von Rechtsgeschäften oder anderen Rechtshandlungen, wobei rein tatsächliche Handlungen im allgemeinen nicht unter den Begriff des Auftrags fallen. Sind sie jedoch mit rechtsgeschäftlicher Tätigkeit verbunden, so sind die Vorschriften über den Bevollmächtigungsvertrag bzw Auftrag für ihre rechtliche Beurteilung heranzuziehen.« **RS0038703** (`ECLI:AT:OGH0002:1968:RS0038703`, zuletzt 5 Ob 26/26y, 19. 5. 2026): »Auf den Vertrag des Rechtsanwaltes mit seinem Klienten ist zunächst die Rechtsanwaltsordnung anzuwenden; hilfsweise gelten die Bestimmungen über den Bevollmächtigungsvertrag.« Die Abgrenzung zu anderen Verträgen und die Sondergesetze sind nicht modelliert.
* **§ 1003, OGH RS0025277** (`ECLI:AT:OGH0002:1961:RS0025277`, 3 Entscheidungen, zuletzt 1 Ob 63/18y, 17. 7. 2018): »Der Rechtsanwalt hat sich ohne Zögerung und ausdrücklich zu äußern, ob er die ihm zugedachte Vertretung annimmt. Die Verletzung dieser Pflicht macht ihn nach Zivilrecht verantwortlich (Lohsing - Braun, Österreichisches Anwaltsrecht S 194).« **RS0128321** (`ECLI:AT:OGH0002:2012:RS0128321`, 7 Ob 56/12d; 1 Ob 63/18y): »Die für Personen, die zur Geschäftsbesorgung bestellt sind, normierte Verpflichtung, Anträge zum Abschluss eines Auftrags unverzüglich zu beantworten, beruht auf dem allgemeinen Vertrauen in öffentlich bekannt gemachte geschäftsbesorgende Berufsausübung und setzt keine öffentlich-rechtliche Bestellung voraus. Sie erfasst neben Rechtsanwälten auch Agenten, Architekten, Banken, Handelsvertreter, Hausverwalter, Kommissionäre, Notare (als Parteienvertreter und Geschäftsbesorger), Patentanwälte, Spediteure, Strafverteidiger, Wirtschaftstreuhänder und Ziviltechniker. Anders als nach dem früheren § 362 HGB führt Schweigen auf das Anbot nicht mehr zum Vertragsabschluss, sondern verpflichtet unter Umständen als culpa in contrahendo zum Ersatz jener Schäden, die der Offerent im Vertrauen auf die Annahme des Angebots und die Durchführung des Auftrags, erlitten hat.« Siehe Spannungen.
* **§ 1004, OGH RS0013114** (`ECLI:AT:OGH0002:1989:RS0013114`, 6 Entscheidungen, zuletzt 2 Ob 163/24w, 21. 1. 2025): »Der vom Erblasser bestimmte Testamentsvollstrecker hat gemäß § 816 ABGB als Machthaber für die Vollziehung der Anordnung des Erblassers zu sorgen. Er ist daher als Machthaber auf Grund rechtsgeschäftlicher Bestellung tätig und es steht ihm demgemäß nach § 1004 ABGB für seine Tätigkeit ein Entgeltanspruch zu, wenn Belohnung nach seinem Stande, (wie zum Beispiel bei einem Notar oder einem Rechtsanwalt) als bedungen gilt. Der Entgeltanspruch des Testamentsvollstreckers auf Ersatz von Barauslagen und auf Entgelt ist als Nachlassverbindlichkeit anzusehen.« **RS0019318** (`ECLI:AT:OGH0002:1981:RS0019318`, 8 Ob 535/90, 26. 2. 1991, bei der Abfrage zu § 1013 gefunden): ‚Entgeltlichkeit ist für die Besorgung fremder Geschäfte keineswegs typisch.‘ Das Modell führt die stillschweigende Belohnung nach dem Stande als Wertung.
* **§ 1005, OGH RS0019359** (`ECLI:AT:OGH0002:1985:RS0019359`, 5 Entscheidungen, zuletzt 5 Ob 38/23h, 22. 5. 2023): »Weder für den Abschluss des Bevollmächtigungsvertrages noch für den Widerruf der Vollmacht besteht Formzwang, es kommt daher auch konkludente Entziehung oder Einschränkung der Vollmacht in Betracht.« **RS0104095** (`ECLI:AT:OGH0002:1963:RS0104095`, 8 Entscheidungen, zuletzt 9 ObA 52/17p, 24. 5. 2017): »Der Zweck der für das Ausführungsgeschäft bestehenden Formvorschrift entscheidet darüber, ob auch die Vollmacht der gleichen Form bedarf. Wenn die Formvorschrift bloß die Feststellung des Inhaltes eines Rechtsgeschäftes bezweckt, wird sie sich auf die Vollmacht nicht erstrecken. Bezweckt sie aber die Feststellung der Ernstlichkeit des Parteiwillens oder wurde die deshalb erlassen, um durch die Notwendigkeit der besonderen Form die Partei zu gründlichen Überlegung des beabsichtigten Geschäfts zu veranlassen oder das Vorhandensein des Parteiwillens zu sichern, dann muß die Form auch bei der Erteilung der Vollmacht beachtet werden.« **RS0019354** (`ECLI:AT:OGH0002:1984:RS0019354`, 7 Ob 162/12t, 14. 11. 2012): Bezwecke eine Formvorschrift die Dokumentation der Ernstlichkeit des Parteiwillens oder eine gründliche Überlegung, gelte sie auch für die Vollmachtserteilung zum Abschluss dieses Vertrages. Siehe Spannungen. **RS0014340** (`ECLI:AT:OGH0002:1951:RS0014340`): »Eine Vollmacht zur Aufnahme eines Darlehens kann stillschweigend erteilt werden.« Das betrifft Satz 1 des § 1008 und ist nicht modelliert.
* **§ 1006, OGH RS0019363** (`ECLI:AT:OGH0002:1981:RS0019363`, 6 Ob 820/80, 30. 3. 1981, geführt zu §§ 1006, 1007): »Lag nicht etwa eine offene, unbegrenzte Vollmacht vor, die lediglich im Innenverhältnis beschränkt war, sondern nur eine beschränkte Einzelvollmacht im Sinne der §§ 1006, 1007 ABGB, kann der Gewaltgeber nur im Rahmen dieser Bevollmächtigung durch Vertrag verpflichtet werden. Wer ohne Kenntnis der Vollmachtserteilung oder des Vollmachtsumfanges im Vertrauen auf die Angabe des angeblich Bevollmächtigten hin sich mit diesem einläßt, handelt auf seine eigenen Gefahr, und zwar sowohl bezüglich der Vollmacht überhaupt wie wegen ihres Umfanges.« **RS0019372** (`ECLI:AT:OGH0002:1974:RS0019372`, 3 Ob 46/74): Die Mitwirkung bei der Errichtung eines vollstreckbaren Notariatsaktes und die Abgabe eines Schuldanerkenntnisses gehöre nicht zu den in § 1008 Satz 1 aufgezählten Geschäften, eine allgemeine Vollmacht genüge dazu.
* **§ 1007, OGH RS0105991** (`ECLI:AT:OGH0002:1996:RS0105991`, 3 Entscheidungen, zuletzt 5 Ob 136/18p, 18. 7. 2018): »Als eine auf das bestimmte Geschäft lautende Vollmacht ist dabei nur eine solche anzusehen, die außer dem Gegenstand des Vertrages auch die Vertragspartner und - bei entgeltlichen Geschäften - den Preis bezeichnet. Die einem Rechtsanwalt im Kaufvertrag erteilte Vollmacht (Subvollmacht) zur Empfangnahme des Grundbuchsbeschlusses ändert daran nichts, weil sich ein der Hauptvollmacht anhaftender Mangel auch in der vom Machtgeber einem Dritten erteilten Untervollmacht niederschlägt. Niemand kann mehr Rechte übertragen, als er selbst besitzt.« **RS0019341** (`ECLI:AT:OGH0002:1989:RS0019341`, 1 Ob 529/89): »Nicht möglich ist es, eine im Außenverhältnis verdrängende Vollmacht zu erteilen.« Beides ist nicht modelliert.
* **§ 1008, OGH RS0019351** (`ECLI:AT:OGH0002:1979:RS0019351`, 4 Entscheidungen, zuletzt 6 Ob 162/23a, 20. 9. 2024): »Der Geschäftsherr soll dadurch, dass er in der Vollmacht die Geschäftsgattung oder das einzelne Geschäft angeben muss, darauf besonders hingewiesen werden, dass derart wichtige, ungewöhnliche oder gefährliche Geschäfte mit inbegriffen sind.« **RS0019376** (`ECLI:AT:OGH0002:1979:RS0019376`, 3 Entscheidungen, zuletzt 5 Ob 181/11w, 7. 10. 2011): »Lautet die Vollmacht nicht auf das bestimmte Geschäft, so muss sie neben dem Erfordernis, dass sie nicht älter als drei Jahre sein darf, mit Rücksicht auf die Bestimmungen des § 1008 ABGB vom Vollmachtgeber bei der Veräußerung von Liegenschaften auf diese Gattung der Geschäfte ausdrücklich ausgestellt sein. Bei Schenkungen ist eine besondere auf das einzelne Geschäft ausgestellte Vollmacht notwendig. Allgemeine, selbst unbeschränkte Vollmachten sind in einem solchen Fall nur hinreichend, wenn die Gattung des Geschäftes in der Vollmacht ausgedrückt worden ist.« Das stützt die Prüfung für Satz 1 und die Sätze 2 und 3 im Modell. **RS0132334** (`ECLI:AT:OGH0002:2018:RS0132334`, 2 Ob 88/18g, 30. 10. 2018): »Soweit sich eine Vorsorgevollmacht auf Angelegenheiten bezieht, für die nach § 1008 Satz 2 ABGB an sich eine Einzelvollmacht erforderlich wäre, kann diesem Erfordernis jedenfalls im Fall einer Vorsorgevollmacht dadurch Genüge getan werden, dass im Rahmen einer allgemeinen Vollmacht die Gattung dieser Angelegenheiten angeführt wird.« **RS0019385** (`ECLI:AT:OGH0002:1978:RS0019385`, 4 Entscheidungen, zuletzt 6 Ob 162/23a): »Wenn auch § 1008 ABGB verhindern will, dass sich der Machtgeber dem Machthaber im Vertrauen auf dessen Redlichkeit völlig ausliefert, folgt daraus nicht, dass das, was nach den Umständen des Falles selbstverständlich ist, jedes Mal ausdrücklich gesagt werden muss.« **RS0134195** (`ECLI:AT:OGH0002:2022:RS0134195`, 4 Ob 92/22s, 22. 11. 2022): »Für eine Drittpfandbestellung ist keine Spezialvollmacht erforderlich, es genügt eine Gattungsvollmacht.« **RS0134917** (`ECLI:AT:OGH0002:2024:RS0134917`, 6 Ob 162/23a): »Für die Änderung der Stiftungserklärung durch einen rechtsgeschäftlichen Vertreter des Stifters ist eine Spezialvollmacht erforderlich.«
* **§ 1027, OGH RS0097240** (`ECLI:AT:OGH0002:1996:RS0097240`, 5 Ob 2015/96a, 16. 4. 1996): Ein Angestellter, der zum Abschluss eines Leihvertrags autorisiert war, sei es auch zum Versprechen einer nicht ungewöhnlichen Haftungsbeschränkung. **RS0025551** (`ECLI:AT:OGH0002:1925:RS0025551`, 2 Ob 858/25, 13. 10. 1925): Ein Kanzleiangestellter besitze nicht die ‚gesetzliche oder zu vermutende (§ 1027 ABGB) Vollmacht‘, Stundungen zu bewilligen (nach dem RIS-Text zitiert). § 1027 ist nur zitiert.
* **§ 1028, OGH RS0019723** (`ECLI:AT:OGH0002:1971:RS0019723`, 6 Ob 80/71, 30. 6. 1971): ‚Der Umfang einer Vollmacht ist primär aus der Urkunde der Bestellung zu entnehmen.‘ § 1028 ist nur zitiert.
* **§ 1029, OGH RS0019609** (`ECLI:AT:OGH0002:1979:RS0019609`, 77 Entscheidungen, zuletzt 9 Ob 128/25a, 27. 5. 2026): »Eine Anscheinsvollmacht (= Vollmacht wegen Vertrauens auf den äußeren Tatbestand) setzt voraus, dass Umstände vorliegen, die geeignet sind, im Dritten den begründeten Glauben an die Berechtigung des Vertreters zum Abschluss des beabsichtigten Geschäftes zu erwecken.« **RS0020145** (`ECLI:AT:OGH0002:1971:RS0020145`, 109 Entscheidungen, zuletzt 9 Ob 128/25a): »Um Vertretungsmacht begründen zu können, muss ein ‘äußerer Tatbestand‘ die Grundlage für die Überzeugung des Dritten vom Vorhandensein der Vertretungsmacht bieten und vom Vertretenen selbst geschaffen sein.« Die Anscheinsvollmacht steht nicht im Wortlaut des § 1029 und ist nicht modelliert. **RS0014717** (`ECLI:AT:OGH0002:1981:RS0014717`, 41 Entscheidungen, zuletzt 7 Ob 56/25y, 7. 8. 2025): Handlungsbeschränkungen der Organe juristischer Personen öffentlichen Rechts seien auch im Außenverhältnis wirksam (bei § 1029 gefunden). Nicht modelliert.

## Spannungen

### § 1005: Form der Vollmacht und Formzweck des Ausführungsgeschäfts
**Art:** Einschränkung

**Wortlaut:** § 1005 „Bevollmächtigungsverträge können mündlich oder schriftlich geschlossen werden. Die von dem Gewaltgeber dem Gewalthaber hierüber ausgestellte Urkunde wird Vollmacht genannt.“ (`NOR12018734`)

**Rechtsprechung:** OGH RS0104095 (zuletzt 9 ObA 52/17p, 24. 5. 2017): »Der Zweck der für das Ausführungsgeschäft bestehenden Formvorschrift entscheidet darüber, ob auch die Vollmacht der gleichen Form bedarf. Wenn die Formvorschrift bloß die Feststellung des Inhaltes eines Rechtsgeschäftes bezweckt, wird sie sich auf die Vollmacht nicht erstrecken. Bezweckt sie aber die Feststellung der Ernstlichkeit des Parteiwillens oder wurde die deshalb erlassen, um durch die Notwendigkeit der besonderen Form die Partei zu gründlichen Überlegung des beabsichtigten Geschäfts zu veranlassen oder das Vorhandensein des Parteiwillens zu sichern, dann muß die Form auch bei der Erteilung der Vollmacht beachtet werden.«

**Modell:** Das Modell hält zwei Lesarten (`LesartForm` des Moduls): Nach dem Wortlaut hat die Vollmacht keine Form, nach der Rechtsprechung braucht sie die Form des Ausführungsgeschäfts, wenn diese der Ernstlichkeit oder der gründlichen Überlegung dient. Die Lesarten weichen nur in diesem Fall ab (`lesarten_form_weichen_nur_ab`, `formpflicht_beispiele`).

### § 1003: Öffentliche Bestellung und Reichweite der Erklärungspflicht
**Art:** Ergänzung

**Wortlaut:** § 1003 „Personen, welche zur Besorgung bestimmter Geschäfte öffentlich bestellt worden, sind schuldig, über einen darauf sich beziehenden Auftrag ohne Zögerung gegen den Auftragenden sich ausdrücklich zu erklären, ob sie denselben annehmen oder nicht;“ (`NOR12018732`)

**Rechtsprechung:** OGH RS0128321 (7 Ob 56/12d; 1 Ob 63/18y, 17. 7. 2018): »Die für Personen, die zur Geschäftsbesorgung bestellt sind, normierte Verpflichtung, Anträge zum Abschluss eines Auftrags unverzüglich zu beantworten, beruht auf dem allgemeinen Vertrauen in öffentlich bekannt gemachte geschäftsbesorgende Berufsausübung und setzt keine öffentlich-rechtliche Bestellung voraus.«

**Modell:** Das Modell führt „öffentlich bestellt“ als Tatsache (`verantwortlich1003`); ob die Pflicht über die öffentliche Bestellung hinaus reicht (Rechtsprechung), ist darin zur Tatsache „öffentlich bestellt“ zu rechnen und nicht gesondert modelliert.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1008 gliedert die Geschäfte in zwei Gruppen; der Wortlaut sagt nicht, ob eine „besondere, auf diese Gattungen der Geschäfte lautende Vollmacht“ der Gruppe 1 auch die auf das einzelne Geschäft ausgestellte umfasst. Das Modell nimmt es an (Annahme 4).
* § 1008 Satz 3 nennt als Ausnahme nur „allgemeine, selbst unbeschränkte Vollmachten“; ob eine besondere (nicht allgemeine) Vollmacht, die auf die Gattung lautet, für die Geschäfte des Satzes 2 genügt, sagt der Wortlaut nicht. Das Modell hält beide Lesarten (`lesarten_besondere_weichen_nur_ab`, `besondere_gattungsvollmacht_beispiel`).
* § 1004 sagt „nach dem Stande des Geschäftsträgers auch nur stillschweigend“; wann das der Fall ist, sagt der Wortlaut nicht. RS0013114 nennt Notar und Rechtsanwalt als Beispiele. Das Modell führt es als Wertung.
* § 1029 Abs 2 sagt „dem Leistenden bekannte Umstände“; was dazu zählt, sagen die gelesenen Rechtssätze nicht. Das Modell führt es als Wertung.
* § 1029 Abs 1 sagt „von dem wird vermuthet“; wie die Vermutung widerlegt wird, sagt der Wortlaut nicht (nicht modelliert).

## Befunde

* **§ 1002: Die drei Merkmale (Geschäft aufgetragen, im Namen des Andern, zur Besorgung übernommen) gehören zusammen (`begriff_alle_merkmale`).**
* **§ 1003: Wer öffentlich bestellt ist und einen darauf bezogenen Auftrag nicht ohne Zögerung ausdrücklich annimmt oder ablehnt, bleibt dem Auftragenden verantwortlich (`verantwortung_bei_schweigen`, `keine_verantwortung_ohne_bestellung`).**
* **§ 1004: Ausdrücklich bedungene Belohnung macht den Vertrag entgeltlich; sonst entscheidet die stillschweigend bedungene Belohnung nach dem Stande (`ausdruecklich_entgeltlich`, `stillschweigend_entscheidet`).**
* **§ 1005: Der Bevollmächtigungsvertrag ist nach dem Wortlaut formfrei; die Rechtsprechung verlangt die Form des Ausführungsgeschäfts, wenn diese der Ernstlichkeit oder Überlegung dient (`lesarten_form_weichen_nur_ab`, `formpflicht_beispiele`).**
* **§ 1008: Für die Geschäfte des Satzes 1 braucht es eine auf die Gattung lautende (oder auf das einzelne Geschäft ausgestellte) Vollmacht, für die des Satzes 2 eine auf das einzelne Geschäft ausgestellte oder eine allgemeine mit ausgedrückter Gattung; sonstige Geschäfte erfasst § 1008 nicht (`satz1_gattung_noetig`, `satz2_einzel_oder_allgemein_mit_gattung`, `sonstiges_nicht_erfasst`, `lesarten_besondere_weichen_nur_ab`, `besondere_gattungsvollmacht_beispiel`).**
* **§ 1029: Die Vermutung des Abs 1 greift nur bei anvertrauter Verwaltung; der Überbringer einer Quittung gilt nach Abs 2 als ermächtigt, wenn dem Leistenden keine entgegenstehenden Umstände bekannt sind (`vermutung_nur_bei_verwaltung`, `quittungsueberbringer`).**

**Annahmen:** (1) Die Tatsachen (etwa ob ein Auftrag erteilt, im Namen des Andern gehandelt und übernommen wurde, ob öffentlich bestellt, ob die Belohnung ausdrücklich bedungen ist) sind Eingaben; unbestimmte Rechtsbegriffe („ohne Zögerung“, „nach dem Stande“, „gewöhnlich damit verbunden“, „entgegenstehende Umstände“) sind Wertungen (`ja`, `nein`, `offen`). (2) Die Vollmacht wird durch drei Tatsachen beschrieben: allgemein im Sinne des § 1006 Satz 1 (Besorgung aller Geschäfte), Gattung des Geschäfts in der Vollmacht ausgedrückt, auf das einzelne Geschäft ausgestellt. (3) Das Geschäft ist eine der in § 1008 aufgezählten Gattungen oder ein sonstiges Geschäft; die Einordnung ist Eingabe. (4) Eine auf das einzelne Geschäft ausgestellte Vollmacht genügt auch für die Geschäfte des Satzes 1, denn sie lautet erst recht auf die Gattung. (5) Die Lesarten zu § 1005 und § 1008 sind Parameter der Funktionen; welche gilt, entscheidet das Modell nicht. (6) Der Formzweck der Vorschrift für das Ausführungsgeschäft ist Eingabe; ob eine bestimmte Vorschrift der Ernstlichkeit dient, ist nicht modelliert.

## Nicht modelliert

* § 1002: Die Abgrenzung des Bevollmächtigungsvertrags (Auftrag) von anderen Verträgen, rein tatsächliche Handlungen (RS0019377), der Rechtsanwaltsvertrag und die Sondergesetze (RS0038703, RS0038942, RS0019392, RS0038382 und weitere Treffer zu Rechtsanwälten, gelesen und nicht übernommen), Treuhandverhältnisse (RS0107334), gemischte Verträge (RS0013941).
* § 1003: Höhe und Ursächlichkeit des Nachteils, die Rechtsfolge des Schweigens als Haftung nach culpa in contrahendo statt als Vertragsabschluss (RS0128321).
* § 1004: Die Höhe des Entgelts (Angemessenheit, Tarif), die Fälligkeit und Verjährung des Honorars (RS0019324, RS0019330), die Verwalter-, Testamentsvollstrecker- und Anwaltshonorare im Einzelnen.
* §§ 1006, 1007: Die Einteilungen der Vollmacht (allgemein und besonders, gerichtlich und außergerichtlich, unumschränkt und beschränkt) sind nur zitiert; sie sind bloß Begriffsbestimmungen. Das Modell benutzt die Einteilung in allgemeine und besondere Vollmacht in § 1008 (Tatsache `allgemein`). Die Wirkung einer beschränkten Einzelvollmacht gegenüber dem Dritten (RS0019363) steht in `ABGB.Vertretungswirkung`.
* §§ 1027, 1028: Nur zitiert: § 1027 erstreckt die Vorschriften des Hauptstücks auf die Verwaltung durch Faktor, Schiffer, Ladendiener oder andere Geschäftsträger, § 1028 verweist für die Rechte solcher Geschäftsführer auf die Urkunde ihrer Bestellung; beide sind Verweis- und Organisationsvorschriften ohne eigene Rechenregel (siehe auch UGB-Vorschriften zur Prokura und Handlungsvollmacht in anderen Modulen).
* § 1029: Die Anscheinsvollmacht und der äußere Tatbestand (RS0019609, RS0020145), Blankette (RS0019820), Handlungsbeschränkungen der Organe (RS0014717), die Widerlegung der Vermutung, der Umfang aus dem Gegenstand und der Natur des Geschäfts im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1002–1008, 1027–1029 ABGB, OGH RS0104095, RS0019354, RS0019351, RS0019376, RS0128321 | `begriff_alle_merkmale`, `lesarten_form_weichen_nur_ab`, `satz1_gattung_noetig`, `lesarten_besondere_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Bevollmaechtigung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Begriff (§ 1002) -/

/-- § 1002: Der Vertrag, wodurch jemand ein ihm aufgetragenes Geschäft im Namen des Andern zur Besorgung übernimmt, heißt Bevollmächtigungsvertrag. -/
def istBevollmaechtigungsvertrag1002 (geschaeftAufgetragen imNamenDesAnderen uebernommen : Bool) : Bool :=
  geschaeftAufgetragen && imNamenDesAnderen && uebernommen

/-- **Befund (§ 1002):** Die drei Merkmale (Geschäft aufgetragen, im Namen des Andern, zur Besorgung übernommen) gehören zusammen; fehlt eines, trifft die Bezeichnung nach § 1002 nicht zu (daraus folgt nicht, dass kein anderer Vertrag vorliegt). -/
theorem begriff_alle_merkmale :
    istBevollmaechtigungsvertrag1002 true true true = true ∧ istBevollmaechtigungsvertrag1002 false true true = false ∧
    istBevollmaechtigungsvertrag1002 true false true = false ∧ istBevollmaechtigungsvertrag1002 true true false = false := by
  decide

/-! ## Annahmeerklärung öffentlich Bestellter (§ 1003) -/

/-- § 1003: Personen, die zur Besorgung bestimmter Geschäfte öffentlich bestellt worden sind, sind schuldig, über einen darauf sich beziehenden Auftrag ohne Zögerung gegen den Auftragenden sich ausdrücklich zu erklären, ob sie ihn annehmen oder nicht; widrigen Falls bleiben sie dem Auftragenden für den dadurch veranlassten Nachteil verantwortlich. Ergebnis: `ja` = verantwortlich dem Grunde nach (Höhe und Ursächlichkeit des Nachteils sind nicht modelliert); `nein` = § 1003 trifft nicht zu; `offen`, wenn die Erklärung „ohne Zögerung“ (Wertung) offen ist. -/
def verantwortlich1003 (oeffentlichBestellt auftragBezogenAufDieGeschaefte : Bool) (ohneZoegerungErklaert : Wertung) : Wertung :=
  if oeffentlichBestellt && auftragBezogenAufDieGeschaefte then ohneZoegerungErklaert.nicht else .nein

/-- **Befund (§ 1003):** Wer öffentlich bestellt ist und nicht ohne Zögerung erklärt, bleibt verantwortlich; erklärt er sich ohne Zögerung, nicht; bei offener Frage bleibt es offen. -/
theorem verantwortung_bei_schweigen :
    verantwortlich1003 true true .nein = .ja ∧ verantwortlich1003 true true .ja = .nein ∧ verantwortlich1003 true true .offen = .offen := by
  decide

/-- **Befund (§ 1003):** Ist die Person nicht öffentlich bestellt oder bezieht sich der Auftrag nicht auf die Geschäfte, für die sie bestellt ist, gilt § 1003 nicht (anderer Rechtsgrund bleibt offen). -/
theorem keine_verantwortung_ohne_bestellung (w : Wertung) :
    verantwortlich1003 false true w = .nein ∧ verantwortlich1003 true false w = .nein := by
  simp [verantwortlich1003]

/-! ## Entgeltlichkeit (§ 1004) -/

/-- § 1004: Wird für die Besorgung eines fremden Geschäftes entweder ausdrücklich oder nach dem Stande des Geschäftsträgers auch nur stillschweigend eine Belohnung bedungen, so gehört der Vertrag zu den entgeltlichen, sonst zu den unentgeltlichen. Ergebnis: `ja` = entgeltlich, `nein` = unentgeltlich. Ob eine Belohnung „nach dem Stande“ stillschweigend bedungen ist, ist eine Wertung. -/
def entgeltlich1004 (ausdruecklichBedungen : Bool) (stillschweigendNachStand : Wertung) : Wertung :=
  if ausdruecklichBedungen then .ja else stillschweigendNachStand

/-- **Befund (§ 1004):** Ausdrücklich bedungene Belohnung macht den Vertrag entgeltlich, gleichgültig, was nach dem Stande gilt. -/
theorem ausdruecklich_entgeltlich (w : Wertung) : entgeltlich1004 true w = .ja := by
  simp [entgeltlich1004]

/-- **Befund (§ 1004):** Ohne ausdrückliche Vereinbarung entscheidet die stillschweigend bedungene Belohnung nach dem Stande: entgeltlich, unentgeltlich oder offen. -/
theorem stillschweigend_entscheidet :
    entgeltlich1004 false .ja = .ja ∧ entgeltlich1004 false .nein = .nein ∧ entgeltlich1004 false .offen = .offen := by
  decide

/-! ## Form (§ 1005) und Form des Ausführungsgeschäfts -/

/-- Zweck einer Formvorschrift für das Ausführungsgeschäft (nach RS0104095, RS0019354). -/
inductive Formzweck where
  /-- Die Formvorschrift bezweckt bloß die Feststellung des Inhalts des Rechtsgeschäfts. -/
  | inhaltFeststellen
  /-- Die Formvorschrift bezweckt die Feststellung der Ernstlichkeit des Parteiwillens oder die gründliche Überlegung. -/
  | ernstlichkeitUeberlegung
  deriving DecidableEq, Repr

/-- Lesart zur Form der Vollmacht. -/
inductive LesartForm where
  /-- § 1005 allein: Bevollmächtigungsverträge können mündlich oder schriftlich geschlossen werden; Formvorschriften für das Ausführungsgeschäft ändern daran nichts. -/
  | wortlaut
  /-- Mit RS0104095 und RS0019354: Bezweckt die Formvorschrift des Ausführungsgeschäfts die Ernstlichkeit oder die gründliche Überlegung, gilt sie auch für die Vollmacht. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1005 (Satz 1): Muss die Vollmacht in der Form des Ausführungsgeschäfts erteilt werden? `geschaeftFormbeduerftig`: Für das Ausführungsgeschäft ist eine Form vorgeschrieben. Der Wortlaut kennt keine Formpflicht der Vollmacht. -/
def vollmachtFormpflicht (l : LesartForm) (geschaeftFormbeduerftig : Bool) (z : Formzweck) : Bool :=
  match l with
  | .wortlaut => false
  | .mitRechtsprechung => geschaeftFormbeduerftig && (z == .ernstlichkeitUeberlegung)

/-- **Befund (§ 1005):** Nach dem Wortlaut hat die Vollmacht nie eine Form, in der Lesart mit der Rechtsprechung nur, wenn das Ausführungsgeschäft formbedürftig ist und die Form der Ernstlichkeit oder der gründlichen Überlegung dient. -/
theorem lesarten_form_weichen_nur_ab (g : Bool) (z : Formzweck)
    (h : vollmachtFormpflicht .wortlaut g z ≠ vollmachtFormpflicht .mitRechtsprechung g z) :
    g = true ∧ z = .ernstlichkeitUeberlegung := by
  cases g <;> cases z <;> simp_all [vollmachtFormpflicht]

/-- Beispiele (Spannung zu RS0104095): Ist die Formvorschrift des Ausführungsgeschäfts eine Ernstlichkeitsform, braucht die Vollmacht nach der Rechtsprechung dieselbe Form, nach dem Wortlaut nicht; dient sie nur der Feststellung des Inhalts oder fehlt eine Form, ist die Vollmacht in beiden Lesarten formfrei. -/
theorem formpflicht_beispiele :
    vollmachtFormpflicht .wortlaut true .ernstlichkeitUeberlegung = false ∧ vollmachtFormpflicht .mitRechtsprechung true .ernstlichkeitUeberlegung = true ∧
    vollmachtFormpflicht .mitRechtsprechung true .inhaltFeststellen = false ∧ vollmachtFormpflicht .mitRechtsprechung false .ernstlichkeitUeberlegung = false := by
  decide

/-! ## Besondere Vollmacht für bestimmte Geschäfte (§ 1008) -/

/-- Geschäfte, die § 1008 aufzählt (Satz 1: besondere, auf diese Gattungen lautende Vollmacht; Satz 2: besondere, auf das einzelne Geschäft ausgestellte Vollmacht). -/
inductive Geschaeft where
  /-- Sachen im Namen eines Andern veräußern (Satz 1). -/
  | veraeussern
  /-- Sachen im Namen eines Andern entgeltlich übernehmen (Satz 1). -/
  | entgeltlichUebernehmen
  /-- Anleihen oder Darlehen schließen (Satz 1). -/
  | anleiheOderDarlehen
  /-- Geld oder Geldeswert erheben (Satz 1). -/
  | geldOderGeldeswertErheben
  /-- Prozesse anhängig machen (Satz 1). -/
  | prozessAnhaengigMachen
  /-- Eide auftragen, annehmen oder zurückschieben (Satz 1). -/
  | eidAuftragenAnnehmenZurueckschieben
  /-- Vergleiche treffen (Satz 1). -/
  | vergleichTreffen
  /-- Eine Erbschaft unbedingt annehmen oder ausschlagen (Satz 2). -/
  | erbschaftUnbedingtAnnehmenOderAusschlagen
  /-- Gesellschaftsverträge errichten (Satz 2). -/
  | gesellschaftsvertragErrichten
  /-- Schenkungen machen (Satz 2). -/
  | schenken
  /-- Das Befugnis, einen Schiedsrichter zu wählen, einräumen (Satz 2). -/
  | schiedsrichterBefugnisEinraeumen
  /-- Rechte unentgeltlich aufgeben (Satz 2). -/
  | rechteUnentgeltlichAufgeben
  /-- Jedes andere Geschäft: § 1008 stellt keine besondere Anforderung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Was § 1008 für das Geschäft verlangt. -/
inductive Anforderung where
  /-- Satz 1: besondere, auf diese Gattung der Geschäfte lautende Vollmacht. -/
  | gattung
  /-- Satz 2: besondere, auf das einzelne Geschäft ausgestellte Vollmacht (Satz 3: eine allgemeine genügt, wenn die Gattung ausgedrückt ist). -/
  | einzelgeschaeft
  /-- Keine besondere Anforderung nach § 1008. -/
  | keineBesondere
  deriving DecidableEq, Repr

/-- Anforderung nach § 1008 für das Geschäft. -/
def anforderung1008 (g : Geschaeft) : Anforderung :=
  match g with
  | .veraeussern | .entgeltlichUebernehmen | .anleiheOderDarlehen | .geldOderGeldeswertErheben
  | .prozessAnhaengigMachen | .eidAuftragenAnnehmenZurueckschieben | .vergleichTreffen => .gattung
  | .erbschaftUnbedingtAnnehmenOderAusschlagen | .gesellschaftsvertragErrichten | .schenken
  | .schiedsrichterBefugnisEinraeumen | .rechteUnentgeltlichAufgeben => .einzelgeschaeft
  | .sonstiges => .keineBesondere

/-- Die erteilte Vollmacht (Tatsachen aus der Vollmachtsurkunde oder der Erteilung). -/
structure Vollmacht where
  /-- Allgemeine Vollmacht: Besorgung aller Geschäfte anvertraut (§ 1006 Satz 1). -/
  allgemein : Bool
  /-- Die Gattung des Geschäfts ist in der Vollmacht ausgedrückt. -/
  gattungAusgedrueckt : Bool
  /-- Die Vollmacht ist auf das einzelne Geschäft ausgestellt. -/
  aufEinzelgeschaeft : Bool
  deriving DecidableEq, Repr

/-- Lesart zu § 1008 Satz 2 und 3 für eine besondere (nicht allgemeine) Vollmacht, die auf die Gattung, aber nicht auf das einzelne Geschäft lautet. -/
inductive LesartBesondere where
  /-- Satz 2 verlangt die Vollmacht für das einzelne Geschäft, Satz 3 nennt als Ausnahme nur die allgemeinen Vollmachten: Die besondere Gattungsvollmacht genügt nicht. -/
  | nurEinzelOderAllgemeine
  /-- Ist die Gattung ausgedrückt, genügt jede Vollmacht (auch eine besondere). -/
  | gattungGenuegtStets
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 1008. -/
inductive Genuegt where
  /-- Die Vollmacht genügt § 1008. -/
  | genuegt
  /-- Die Vollmacht genügt § 1008 nicht. -/
  | genuegtNicht
  /-- § 1008 stellt keine Anforderung (das Geschäft ist nicht aufgezählt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1008: Prüfung der Vollmacht für das Geschäft. Satz 1: Gattungsvollmacht (eine auf das einzelne Geschäft ausgestellte Vollmacht lautet erst recht auf die Gattung, Annahme 4). Satz 2 und 3: besondere, auf das einzelne Geschäft ausgestellte Vollmacht; eine allgemeine, selbst unbeschränkte Vollmacht genügt nur, wenn die Gattung des Geschäfts ausgedrückt ist. -/
def genuegt1008 (l : LesartBesondere) (g : Geschaeft) (v : Vollmacht) : Genuegt :=
  match anforderung1008 g with
  | .keineBesondere => .nichtErfasst
  | .gattung => if v.gattungAusgedrueckt || v.aufEinzelgeschaeft then .genuegt else .genuegtNicht
  | .einzelgeschaeft =>
    if v.aufEinzelgeschaeft || (v.allgemein && v.gattungAusgedrueckt) then .genuegt
    else match l with
      | .nurEinzelOderAllgemeine => .genuegtNicht
      | .gattungGenuegtStets => if v.gattungAusgedrueckt then .genuegt else .genuegtNicht

/-- **Befund (§ 1008 Satz 1):** Für die Geschäfte des Satzes 1 genügt eine Vollmacht nur, wenn die Gattung in ihr ausgedrückt ist (oder sie auf das einzelne Geschäft lautet); eine allgemeine Vollmacht ohne Nennung der Gattung genügt nicht, auch eine unbeschränkte nicht. -/
theorem satz1_gattung_noetig (l : LesartBesondere) :
    genuegt1008 l .veraeussern ⟨true, false, false⟩ = .genuegtNicht ∧ genuegt1008 l .veraeussern ⟨true, true, false⟩ = .genuegt ∧
    genuegt1008 l .vergleichTreffen ⟨false, false, true⟩ = .genuegt := by
  cases l <;> decide

/-- **Befund (§ 1008 Sätze 2 und 3):** Für die Geschäfte des Satzes 2 genügt die auf das einzelne Geschäft ausgestellte Vollmacht, oder die allgemeine Vollmacht, in der die Gattung ausgedrückt ist; die allgemeine ohne Gattung nicht. -/
theorem satz2_einzel_oder_allgemein_mit_gattung (l : LesartBesondere) :
    genuegt1008 l .schenken ⟨false, false, true⟩ = .genuegt ∧ genuegt1008 l .schenken ⟨true, true, false⟩ = .genuegt ∧
    genuegt1008 l .schenken ⟨true, false, false⟩ = .genuegtNicht ∧ genuegt1008 l .gesellschaftsvertragErrichten ⟨true, false, false⟩ = .genuegtNicht := by
  cases l <;> decide

/-- **Befund (§ 1008):** Ein nicht aufgezähltes Geschäft erfasst § 1008 nicht, welche Vollmacht auch vorliegt (die Umfangsfrage richtet sich dann nach anderen Vorschriften, etwa § 1029). -/
theorem sonstiges_nicht_erfasst (l : LesartBesondere) (v : Vollmacht) :
    genuegt1008 l .sonstiges v = .nichtErfasst := by
  simp [genuegt1008, anforderung1008]

/-- **Befund (Lesarten zu § 1008):** Die Lesarten weichen nur ab bei einem Geschäft des Satzes 2 und einer nicht allgemeinen Vollmacht, die die Gattung ausdrückt, aber nicht auf das einzelne Geschäft lautet. -/
theorem lesarten_besondere_weichen_nur_ab (g : Geschaeft) (v : Vollmacht)
    (h : genuegt1008 .nurEinzelOderAllgemeine g v ≠ genuegt1008 .gattungGenuegtStets g v) :
    anforderung1008 g = .einzelgeschaeft ∧ v.allgemein = false ∧ v.gattungAusgedrueckt = true ∧ v.aufEinzelgeschaeft = false := by
  obtain ⟨a, b, c⟩ := v
  cases g <;> cases a <;> cases b <;> cases c <;> simp_all [genuegt1008, anforderung1008]

/-- Beispiel (Spannung der Lesarten): Eine besondere Vollmacht, die auf Schenkungen als Gattung lautet, aber nicht auf eine einzelne Schenkung, genügt nur in der zweiten Lesart. -/
theorem besondere_gattungsvollmacht_beispiel :
    genuegt1008 .nurEinzelOderAllgemeine .schenken ⟨false, true, false⟩ = .genuegtNicht ∧
    genuegt1008 .gattungGenuegtStets .schenken ⟨false, true, false⟩ = .genuegt := by
  decide

/-! ## Umfang der nicht schriftlichen Vollmacht, Quittungsüberbringer (§ 1029) -/

/-- § 1029 Abs 1 Satz 2: Wer einem Andern eine Verwaltung anvertraut hat, von dem wird vermutet, dass er ihm auch die Macht eingeräumt habe, alles dasjenige zu tun, was die Verwaltung selbst erfordert und was gewöhnlich damit verbunden ist. Ergebnis `ja`: Die Vermutung greift für das Geschäft; `nein`: nicht (kein Verwaltungsauftrag); `offen`: ob das Geschäft die Verwaltung erfordert oder gewöhnlich damit verbunden ist (Wertung `erfordertOderGewoehnlich`). Die Widerlegung der Vermutung ist nicht modelliert. -/
def vermutet1029 (verwaltungAnvertraut : Bool) (erfordertOderGewoehnlich : Wertung) : Wertung :=
  if verwaltungAnvertraut then erfordertOderGewoehnlich else .nein

/-- § 1029 Abs 2: Der Überbringer einer Quittung gilt als ermächtigt, die Leistung zu empfangen, sofern nicht dem Leistenden bekannte Umstände der Annahme einer solchen Ermächtigung entgegenstehen (`entgegenstehendeUmstaendeBekannt`, Wertung). -/
def gilt1029Abs2 (ueberbringerEinerQuittung : Bool) (entgegenstehendeUmstaendeBekannt : Wertung) : Wertung :=
  if ueberbringerEinerQuittung then entgegenstehendeUmstaendeBekannt.nicht else .nein

/-- **Befund (§ 1029 Abs 1):** Die Vermutung greift nur, wenn eine Verwaltung anvertraut wurde; dann richtet sie sich nach dem Erfordernis oder der gewöhnlichen Verbindung mit der Verwaltung. -/
theorem vermutung_nur_bei_verwaltung (w : Wertung) :
    vermutet1029 false w = .nein ∧ vermutet1029 true w = w := by
  simp [vermutet1029]

/-- **Befund (§ 1029 Abs 2):** Der Überbringer einer Quittung gilt als ermächtigt, wenn dem Leistenden keine entgegenstehenden Umstände bekannt sind; sind sie ihm bekannt, nicht; bei offener Frage bleibt es offen; wer keine Quittung überbringt, wird von Abs 2 nicht erfasst. -/
theorem quittungsueberbringer :
    gilt1029Abs2 true .nein = .ja ∧ gilt1029Abs2 true .ja = .nein ∧ gilt1029Abs2 true .offen = .offen ∧ gilt1029Abs2 false .nein = .nein := by
  decide

end AustrianLawLean.ABGB.Bevollmaechtigung
