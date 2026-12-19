import AustrianLawLean.ZPO.Berufungsurteil497
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Revision: Bagatellberufung, Zulässigkeit der Revision, Revisionsgründe, Prüfungsumfang (§§ 501 bis 504 ZPO)

Das Modul erfasst die Bagatellgrenze der Berufung (§ 501), die Zulässigkeit der Revision mit Wertgrenzen, Streitigkeiten ohne Wertgrenze und erheblicher Rechtsfrage (§ 502), die Revisionsgründe (§ 503) und den Umfang der Überprüfung samt Neuerungsverbot (§ 504). Die Wertgrenzen und das Datum der Bagatellgrenze kommen aus `Verfahrensgang` (`grenzeBagatelle`, `grenzeRevision`); dort stehen auch die Fassungen von § 501 ab 1. Jänner 2027 (`NOR40279836`, Grenze 3 500 Euro für Entscheidungen erster Instanz nach dem 31. Dezember 2026) und von § 502 ab 1. Jänner 2031 (`NOR40243677`, nur Abs 5 Z 5 entfällt). Das Modul ersetzt die dortigen Bool-Funktionen nicht, sondern bildet jede Stelle mit ehrlichen Ausgängen ab (feststehend schlägt offen; ‚nicht geregelt‘ statt Umkehrschluss).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 501 (`NOR40106070`), § 502 (`NOR40243637`), § 503 (`NOR12020646`), § 504 (`NOR12020647`).

Zitate:
* **§ 501 ZPO:**
  * § 501 Abs 1: „Hat das Erstgericht über einen Streitgegenstand entschieden, der an Geld oder Geldeswert 2 700 Euro nicht übersteigt, so kann das Urteil nur wegen Nichtigkeit und wegen einer ihm zugrunde liegenden unrichtigen rechtlichen Beurteilung der Sache angefochten werden; der § 473a ist nicht anzuwenden.“
  * § 501 Abs 2: „Der Abs. 1 gilt nicht für die im § 502 Abs. 4 und 5 bezeichneten Streitigkeiten.“
* **§ 502 ZPO:**
  * § 502 Abs 1: „Gegen das Urteil des Berufungsgerichts ist die Revision nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt, etwa weil das Berufungsgericht von der Rechtsprechung des Obersten Gerichtshofs abweicht oder eine solche Rechtsprechung fehlt oder uneinheitlich ist.“
  * § 502 Abs 2: „Die Revision ist jedoch jedenfalls unzulässig, wenn der Streitgegenstand, über den das Berufungsgericht entschieden hat, (Entscheidungsgegenstand) an Geld oder Geldeswert insgesamt 5 000 Euro nicht übersteigt.“
  * § 502 Abs 3: „Weiters ist die Revision – außer im Fall des § 508 Abs. 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand an Geld oder Geldeswert zwar 5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt und das Berufungsgericht die ordentliche Revision nach § 500 Abs. 2 Z 3 für nicht zulässig erklärt hat.“
  * § 502 Abs 4: „In den im § 49 Abs. 2 Z 1 und 2 JN bezeichneten familienrechtlichen Streitigkeiten ist die Revision – außer im Fall des § 508 Abs. 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand insgesamt 30 000 Euro nicht übersteigt und das Berufungsgericht die ordentliche Revision nach § 500 Abs. 2 Z 3 für nicht zulässig erklärt hat; die Abs. 2 und 3 sind nicht anzuwenden.“
  * § 502 Abs 5 Satz 1: „Die Abs. 2 und 3 gelten nicht“
  * § 502 Abs 5 Z 1: „für die im § 49 Abs. 2 Z 2a und 2b JN bezeichneten familienrechtlichen Streitigkeiten;“
  * § 502 Abs 5 Z 2: „für die unter § 49 Abs. 2 Z 5 JN fallenden Streitigkeiten, wenn dabei über eine Kündigung, über eine Räumung oder über das Bestehen oder Nichtbestehen des Vertrags entschieden wird;“
  * § 502 Abs 5 Z 3: „für Rechtsstreitigkeiten, in denen ein im § 29 KSchG genannter Verband einen ihm zur Geltendmachung abgetretenen Anspruch gegen eine Partei klagsweise geltend macht.“
  * § 502 Abs 5 Z 4: „für Streitigkeiten in Arbeits- und Sozialrechtssachen;“
  * § 502 Abs 5 Z 5: „für Streitigkeiten nach § 549;“
  * § 502 Abs 5 Z 6: „für Streitigkeiten nach dem Bundes-Behindertengleichstellungsgesetz.“
* **§ 503 ZPO:**
  * § 503 Satz 1: „Die Revision kann nur aus einem der folgenden Gründe begehrt werden:“
  * § 503 Z 1 Satz 1: „weil das Urtheil des Berufungsgerichtes wegen eines der im §.“
  * § 503 Z 1 Satz 2: „477 bezeichneten Mängel nichtig ist;“
  * § 503 Z 2: „weil das Berufungsverfahren an einem Mangel leidet, welcher, ohne die Nichtigkeit zu bewirken, eine erschöpfende Erörterung und gründliche Beurtheilung der Streitsache zu hindern geeignet war;“
  * § 503 Z 3: „weil dem Urtheile des Berufungsgerichtes in einem wesentlichen Punkte eine thatsächliche Voraussetzung zugrunde gelegt erscheint, welche mit den Processacten erster oder zweiter Instanz im Widerspruche steht;“
  * § 503 Z 4: „weil das Urtheil des Berufungsgerichtes auf einer unrichtigen rechtlichen Beurtheilung der Sache beruht.“
* **§ 504 ZPO:**
  * § 504 Abs 1: „Das Revisionsgericht überprüft das Urtheil des Berufungsgerichtes innerhalb der Grenzen der im Revisionsverfahren gestellten Anträge.“
  * § 504 Abs 2 Satz 1: „Neue thatsächliche Behauptungen oder Beweise können in der Revisionsinstanz nur zur Unterstützung oder Bekämpfung der Behauptung vorgebracht werden, dass das Urtheil des Berufungsgerichtes wegen eines der im §.“
  * § 504 Abs 2 Satz 2: „477 bezeichneten Mängel nichtig sei, oder dass das Berufungsverfahren an einem Mangel leide, welcher die erschöpfende Erörterung und gründliche Beurtheilung der Streitsache zu hindern vermochte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 501 (46 Treffer), § 502 (1222 Treffer), § 503 (1256 Treffer), § 504 (40 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 502 und 503 sind die zehn gelesenen nur ein kleiner Ausschnitt). Nicht abgefragt: VwGH und VfGH. Mehrere Rechtssätze stammen aus der Zeit vor der Wertgrenzen-Novelle und nennen Schilling-Beträge oder die frühere Zählung des § 502 (etwa „§ 502 Abs 4 Z 1“ für die heutige Rechtsfrage des Abs 1); sie gelten hier nur als Auslegungsbehelf für die heutige Fassung, soweit der Docstring es sagt. Rechtssätze im Wortlaut (Kennungen `RS…` sind Rechtssätze des OGH):
* § 501, OGH **RS0106759** (`ECLI:AT:OGH0002:1996:RS0106759`, 1Ob2295/96y; 1Ob202/97f; 1Ob125/98h; 2026-10-22): »Bei der Beurteilung der Frage, ob bei Anwendung des § 501 ZPO im Zusammenhang mit § 55 Abs 5 JN zwischen mehreren Forderungen des Klägers ein tatsächlicher oder rechtlicher Zusammenhang besteht, ist ausschließlich (arg. "geltend gemachte Ansprüche" in § 55 Abs 1 JN) vom Vorbringen des Klägers auszugehen. Ob die entsprechenden Klagsbehauptungen zu einem tatsächlichen oder rechtlichen Zusammenhang durch Feststellung des Erstgerichts gedeckt sind oder nicht, ist daher für diese Frage unerheblich.« Einordnung: Der tatsächliche oder rechtliche Zusammenhang mehrerer Ansprüche (§ 55 Abs 5 JN) richtet sich nach dem Vorbringen des Klägers; die Zusammenrechnung nach der JN ist nicht modelliert.
* § 501, OGH **RS0111425** (`ECLI:AT:OGH0002:1998:RS0111425`, 2Ob323/98h; 10ObS245/00b; 8ObA200/02y; 2026-07-14): »Es kommt nicht darauf an, wie die geltend gemachten Berufungsgründe bezeichnet werden, sondern darauf, welchem Berufungsgrund die Ausführungen im Rechtsmittel zu zuzählen sind.« Einordnung: Maßgeblich ist, welchem Berufungsgrund die Ausführungen inhaltlich zuzuzählen sind, nicht die Bezeichnung; im Modell ist der Parameter `grund` von `berufungsgrundNach501` der inhaltlich maßgebliche Berufungsgrund.
* § 501, OGH **RS0042469** (`ECLI:AT:OGH0002:1984:RS0042469`, 1Ob5/84; 1Ob668/84; 1Ob639/85; 2026-06-16): Wortlaut mit Schillingbeträgen („,--“) hier nicht wörtlich zitiert. Einordnung: Die Bagatellberufung ist in § 501 abschließend geregelt; ein Ausspruch nach § 500 Abs 2 Z 1 kommt nur bei zu hoch gegriffener oder offensichtlich zu niedriger Bewertung in Betracht; der alte Betrag (S 15.000) ist im Modell die Grenze `grenzeBagatelle`. Modelliert in `abweichendeBewertungDurchBerufungsgericht`.
* § 501, OGH **RS0042584** (`ECLI:AT:OGH0002:1986:RS0042584`, 3Ob625/86; 3Ob120/86; 9Ob1583/94; 2026-06-16): Wortlaut mit Schillingbeträgen („,--“) hier nicht wörtlich zitiert. Einordnung: Bindung des Berufungsgerichts an die Bewertung des Klägers, wenn schon das Erstgericht nicht über die Grenze entschieden hat, außer bei offensichtlicher Unterbewertung; modelliert in `abweichendeBewertungDurchBerufungsgericht` (der Betrag S 15.000 ist durch die heutige Grenze ersetzt: Übertragung des Modells, keine Aussage des Rechtssatzes).
* § 501, OGH **RS0106916** (`ECLI:AT:OGH0002:1997:RS0106916`, 1Ob2401/96m; 8ObA30/03z; 6Ob176/25p; 2025-11-26): »Der Wert eines Beschlußpunktes über den ausdrücklichen Vorbehalt einer weiteren erstgerichtlichen Entscheidung, somit des Ausspruchs, gerade keine Entscheidung zu treffen, kann auch beim maßgeblichen Gegenstand einer zweitinstanzlichen Entscheidung darüber schon begrifflich keine Berücksichtigung finden, ist somit auch bei der Frage der Rechtsmittelzulässigkeit (§§ 501, 502 Abs 2, 528 Abs 2 Z 1 ZPO in Verbindung mit § 55 Abs 5 JN) nicht Teil des Streitgegenstandes.« Einordnung: Ein ausdrücklich vorbehaltener Beschlusspunkt zählt für die Rechtsmittelzulässigkeit nicht zum Streitgegenstand; die Zusammenrechnung ist nicht modelliert (Entscheidungsgegenstand ist Eingabe).
* § 501, OGH **RS0042434** (`ECLI:AT:OGH0002:1988:RS0042434`, 4Ob501/88; 8Ob608/91; 1Ob204/06s; 2024-05-23): Wortlaut mit Schillingbeträgen („,--“) hier nicht wörtlich zitiert. Einordnung: Streitwertangaben nach RATG und GGG sind keine Bewertung nach § 56 JN; die Bewertungsvorschriften der JN sind nicht modelliert.
* § 501, OLG **RW0001105** (`ECLI:AT:OLG0009:2024:RW0001105`, 16r242/23k; 2024-04-29): »§ 501 ZPO ist im Kostenrekursverfahren analog anwendbar, sodass ein Kostenurteil nur aus den Rekursgründen der Nichtigkeit und unrichtigen rechtlichen Beurteilung angefochten werden kann.« Einordnung: Analoge Anwendung des § 501 auf Kostenurteile im Kostenrekursverfahren (OLG, eine Entscheidung); nicht modelliert.
* § 502, OGH **RS0042881** (`ECLI:AT:OGH0002:1985:RS0042881`, 1Ob586/85; 3Ob60/89; 3Ob1503/90; 2026-11-24): »Die Ausformung des Begriffes der Sittenwidrigkeit kann nur an Hand von Einzelfällen erfolgen und hat für die Rechtsentwicklung erhebliche Bedeutung.« Einordnung: Die Ausformung der Sittenwidrigkeit hat erhebliche Bedeutung für die Rechtsentwicklung; ein Beispiel für die Wertung der erheblichen Bedeutung, nicht modelliert (die Wertung ist Eingabe).
* § 502, OGH **RS0042940** (`ECLI:AT:OGH0002:1985:RS0042940`, 6Ob666/84; 7Ob610/85; 6Ob726/87; 2026-11-24): »Aus der nach § 3 IPRG gebotenen Bedachtnahme auf die Anwendung des maßgeblichen fremden Rechtes in dessen ursprünglichem Geltungsbereich folgt, dass es der Rechtssicherheit widersprechen könnte, würde bei der Entscheidung des Rechtsstreites durch die inländischen Gerichte eine im ursprünglichen Geltungsbereich des maßgeblichen fremden Rechts in Rechtsprechung und Lehre gefestigte Ansicht hintangesetzt. Nur in dieser Hinsicht ist das Vorliegen einer nach § 502 Abs 4 Z 1 ZPO qualifizierten Rechtsfrage denkbar.« Einordnung: Zu fremdem Recht ist eine erhebliche Rechtsfrage nur denkbar, wenn eine im Ursprungsstaat gefestigte Ansicht übergangen würde; Sonderfall des IPR, nicht modelliert.
* § 502, OGH **RS0111271** (`ECLI:AT:OGH0002:1998:RS0111271`, 1Ob334/98v; 7Ob74/99d; 2Ob265/99f; 2026-11-17): »Eine erhebliche Rechtsfrage liegt nicht vor, wenn Fragen bloß rein theoretischer Natur gelöst werden sollen.« Einordnung: Rein theoretische Fragen sind keine erhebliche Rechtsfrage; modelliert in `theoretischeFrageKeineErheblicheRechtsfrage`.
* § 502, OGH **RS0043654** (`ECLI:AT:OGH0002:1988:RS0043654`, 4Ob1529/88; 4Ob2128/96m; 1Ob121/97v; 2026-10-28): »Erschöpft sich die Zulassungsbeschwerde in der bloßen Rüge, das Berufungsgericht habe "die Rechtsfrage unrichtig gelöst", ist damit aber eine Prüfung der Frage, ob entgegen dem Ausspruch des Berufungsgerichtes die Revision nach § 502 Abs 4 Z 1 ZPO zulässig ist, weil die Entscheidung von einer im Sinne dieser Gesetzesstelle erheblichen Rechtsfrage des materiellen oder formellen Rechtes abhängig war, unmöglich.« Einordnung: Eine Zulassungsbeschwerde, die bloß rügt, die Rechtsfrage sei unrichtig gelöst, lässt die Prüfung nach Abs 1 nicht zu; betrifft die Begründung des Zulassungsantrags (§§ 506, 508), dort modelliert.
* § 502, OGH **RS0044358** (`ECLI:AT:OGH0002:1984:RS0044358`, 7Ob1503/84; 7Ob1502/84; 8Ob527/84; 2026-10-23): »Vertragsauslegung; außerordentliche Revision nicht angenommen: Vom Wortlaut ausgehend, Erforschung der Parteienabsicht unter Berücksichtigung der redlichen Verkehrsübung unter Heranziehung des Parteienverhaltens und ihrer Erklärungen, gemessen am Empfängerhorizont (§ 914 ABGB).« Einordnung: Einzelfall der Vertragsauslegung, außerordentliche Revision nicht angenommen; kein Rechtssatz zur Rechtsfrage, nicht modelliert.
* § 502, OGH **RS0042744** (`ECLI:AT:OGH0002:1987:RS0042744`, 1Ob516/87; 4Ob145/11v; 1Ob75/12d; 2026-10-22): »Widersprüchliche Feststellungen, die eine abschließende rechtliche Beurteilung nicht ermöglichen, sind Feststellungsmängel, deren Vermeidung zur Wahrung der Rechtssicherheit erhebliche Bedeutung zukommt.« Einordnung: Widersprüchliche Feststellungen, die keine abschließende rechtliche Beurteilung zulassen, sind Feststellungsmängel; deren Vermeidung hat erhebliche Bedeutung; die Wertung bleibt Eingabe, nicht modelliert.
* § 502, OGH **RS0026529** (`ECLI:AT:OGH0002:1973:RS0026529`, 1Ob66/73; 1Ob743/80; 3Ob545/82; 2026-10-22): »Umfang der ärztlichen Aufklärungspflicht, die grundsätzlich anzunehmen ist, ist Frage des Einzelfalls. Der Arzt muss nicht auf alle nur denkbaren Folgen der Behandlung hinweisen.« Einordnung: Der Umfang der ärztlichen Aufklärungspflicht ist Frage des Einzelfalls; der Rechtssatz sagt nicht, dass keine erhebliche Rechtsfrage vorliegt, nicht modelliert.
* § 502, OGH **RS0037648** (`ECLI:AT:OGH0002:1979:RS0037648`, 3Ob556/78 (3Ob557/78); 1Ob550/82; 1Ob688/82; 2026-10-22): »In rechtlichem Zusammenhang stehen Ansprüche insbesondere, wenn sie aus einer Gesetzesvorschrift oder aus einem einheitlichen Rechtsgeschäft zB aus einem einheitlichen Liefervertrag abgeleitet werden. Ein rechtlicher, zumindest aber ein tatsächlicher Zusammenhang mehrerer Ansprüche wird in der Regel auch bei einem unmittelbaren wirtschaftlichen Zusammenhang dieser Ansprüche bestehen (Fasching I/344, SZ 47/13).« Einordnung: Rechtlicher oder tatsächlicher Zusammenhang mehrerer Ansprüche (Zusammenrechnung nach § 55 JN); nicht modelliert.
* § 502, OGH **RS0110900** (`ECLI:AT:OGH0002:1998:RS0110900`, 3Ob68/98s; 9Ob274/01m; 9Ob32/02z; 2026-10-22): »Ob Rechtsmissbrauch vorliegt, ist eine nach den Umständen des Einzelfalles zu klärende Rechtsfrage (so schon 10 ObS 152/91).« Einordnung: Ob Rechtsmissbrauch vorliegt, ist eine nach den Umständen des Einzelfalls zu klärende Rechtsfrage; kein Rechtssatz zur Erheblichkeit, nicht modelliert.
* § 503, OGH **RS0053317** (`ECLI:AT:OGH0002:1995:RS0053317`, 10ObS118/95; 10ObS263/98v; 10ObS155/02w; 2026-11-17): »Die Feststellungsgrundlage ist nur dann mangelhaft, wenn Tatsachen fehlen, die für die rechtliche Beurteilung wesentlich sind und dies Umstände betrifft, die nach dem Vorbringen der Parteien und den Ergebnissen des Verfahrens zu prüfen waren.« Einordnung: Die Feststellungsgrundlage ist nur dann mangelhaft, wenn wesentliche Tatsachen fehlen, die nach Vorbringen und Ergebnissen des Verfahrens zu prüfen waren; modelliert in `feststellungsgrundlageMangelhaft` (‚nur dann‘ als notwendige Bedingung).
* § 503, OGH **RS0043182** (`ECLI:AT:OGH0002:1966:RS0043182`, 1Ob254/66; 6Ob176/69; 6Ob127/72; 2026-10-22): »Wenn die Unteristanzen in tatsächlicher Beziehung durch Schlußfolgerungen zu Annahmen gekommen sind, die mit weiteren Feststellungen in logischem Widerspruch stehen, ergibt sich ein Aufhebungsgrund im Rahmen des § 503 Z 4 ZPO, weil dann doch eine einwandfreie rechtliche Beurteilung nicht möglich ist (2 Ob 54/64).« Einordnung: Widersprechende Schlussfolgerungen der Unterinstanzen machen die rechtliche Beurteilung unmöglich: Aufhebungsgrund im Rahmen der Rechtsrüge (§ 503 Z 4); nicht modelliert.
* § 503, OGH **RS0037972** (`ECLI:AT:OGH0002:1974:RS0037972`, 3Ob51/74; 3Ob184/74; 3Ob120/75; 2026-10-22): »Sogenannte "überschießende Feststellungen" der ersten Instanz - tatsächliche Feststellungen, die an sich nicht durch ein entsprechendes Prozessvorbringen gedeckt sind, können bei der rechtlichen Beurteilung nicht unberücksichtigt bleiben.« Einordnung: Überschießende Feststellungen sind bei der rechtlichen Beurteilung zu berücksichtigen; nicht modelliert (kein Parameter des Modells).
* § 503, OGH **RS0040364** (`ECLI:AT:OGH0002:1973:RS0040364`, 5Ob77/73; 3Ob560/79; 7Ob600/81; 2026-10-21): »Die Frage, ob das Gericht § 273 ZPO anzuwenden hatte, ist revisibel. Eine Ermessensentscheidung nach dieser Gesetzesstelle kommt jedoch nur in Frage, wenn feststeht, "... dass eine Partei ... eine Forderung zu stellen hat".« Einordnung: Die Frage, ob § 273 anzuwenden war, ist revisibel; Verweis auf § 273, nicht modelliert.
* § 503, OGH **RS0043573** (`ECLI:AT:OGH0002:1954:RS0043573`, 2Ob381/54; 2Ob808/54; 1Ob91/55; 2026-10-20): »Hat die unterlegene Partei ihre Berufung nicht auch auf den Berufungsgrund einer unrichtigen Sachbeurteilung gestützt, so kann sie die von ihr versäumte Rechtsrüge in der Revision nicht mehr nachtragen (EvBl 59 Nr 283, EvBl 54 Nr 345).« Einordnung: Eine in der Berufung nicht erhobene Rechtsrüge kann in der Revision nicht mehr nachgetragen werden; modelliert in `rechtsruegeNachtragbar`. Alter: nur Entscheidungen von 1954 und 1955; ob der Rechtssatz heute gilt, ist die Eingabe `rechtssatzGiltHeute` (ohne Voreinstellung).
* § 503, OGH **RS0121557** (`ECLI:AT:OGH0002:2006:RS0121557`, 6Ob246/06d; 1Ob68/07t; 4Ob90/07z; 2026-10-20): »Die Berücksichtigung des Inhalts einer in den Feststellungen der Vorinstanzen - wenn auch ohne wörtliche Wiedergabe - enthaltenen Urkunde, deren Echtheit überdies zugestanden wurde, im Rahmen der rechtlichen Beurteilung erfordert nicht die amtswegige Durchführung einer mündlichen Berufungsverhandlung.« Einordnung: Eine in den Feststellungen enthaltene, zugestandene Urkunde verlangt keine amtswegige Berufungsverhandlung; betrifft das Berufungsverfahren, nicht modelliert.
* § 504, OGH **RS0016473** (`ECLI:AT:OGH0002:1959:RS0016473`, 6Ob46/59; 3Ob252/51; 6Ob281/63; 2026-10-20): »Eine Änderung der rechtlichen Argumentation einer Partei beziehungsweise die Geltendmachung eines neuen Gesichtspunktes bei der rechtlichen Beurteilung ist auch im Rechtsmittelverfahren zulässig, sofern die hiezu erforderlichen Tatsachen bereits im Verfahren erster Instanz behauptet oder festgestellt wurden und nicht etwa - wie bei der Verjährung (§ 1501 ABGB) - eine ausdrückliche Vorschrift besteht, die den Erstrichter hinderte, ohne diesbezügliche Einwendung der Partei auf diese Rechtsfrage einzugehen. Zur Frage der Einwendung der Sittenwidrigkeit im Rechtsmittelverfahren.« Einordnung: Neue rechtliche Argumentation ist auch im Rechtsmittelverfahren zulässig, wenn die Tatsachen schon in erster Instanz behauptet oder festgestellt wurden und keine ausdrückliche Vorschrift entgegensteht; modelliert in `neueRechtlicheArgumentation504`. Alter: Entscheidungen von 1951 bis 1963; ob der Rechtssatz heute gilt, ist die Eingabe `rechtssatzGiltHeute` (ohne Voreinstellung); ob das ‚sofern‘ auch notwendig ist, sagt der Rechtssatz nicht.
* § 504, OGH **RS0037612** (`ECLI:AT:OGH0002:1964:RS0037612`, 2Ob253/64; 8Ob614/88; 8Ob17/88; 2026-10-19): »Die den Anspruch begründenden Tatsachen (materielle Voraussetzungen) müssen von der klagenden Partei bereits in der Klage oder in erster Instanz behauptet und bewiesen werden. Im Revisionsverfahren kann eine solche Unterlassung nicht nachgetragen werden.« Einordnung: Anspruchsbegründende Tatsachen können im Revisionsverfahren nicht nachgetragen werden; im Modell bei `neueTatsachenFuerGrund504` für die Gründe außerhalb von Nichtigkeit und Verfahrensmangel (vom Wortlaut des Abs 2 getragen). Alter: Entscheidungen von 1964 bis 1988, Geltung nicht geprüft.
* § 504, OGH **RS0042025** (`ECLI:AT:OGH0002:1960:RS0042025`, 2Ob375/60; 3Ob588/81; 6Ob876/82 (6Ob877/82); 2026-10-19): »Ebenso wie neues Tatsachenvorbringen können auch neue Einreden rechtlicher Natur in der Revisionsinstanz nicht mehr vorgebracht werden, wenn die sie begründenden Tatsachen im Verfahren vor dem Erstgericht nicht erörtert wurden.« Einordnung: Auch neue rechtliche Einreden sind in der Revisionsinstanz nicht mehr zulässig, wenn die sie begründenden Tatsachen im Verfahren erster Instanz nicht erörtert wurden; modelliert in `neueRechtlicheArgumentation504`. Alter: Entscheidungen von 1960 bis 1982 (Geltung nicht geprüft, Eingabe `rechtssatzGiltHeute`).
* § 504, OGH **RS0042049** (`ECLI:AT:OGH0002:1990:RS0042049`, 10ObS113/90; 10ObS378/90; 10ObS332/90; 2026-06-30): »Im Rechtsmittelverfahren in Sozialrechtssachen gilt ausnahmslos das Neuerungsverbot des § 482 Abs 2 ZPO (so schon SSV - NF 1/45).« Einordnung: In Sozialrechtssachen gilt das Neuerungsverbot des § 482 Abs 2 ausnahmslos; betrifft § 482, nicht modelliert.
* § 504, OGH **RS0108589** (`ECLI:AT:OGH0002:1995:RS0108589`, 5Ob523/95; 3Ob285/97a; 3Ob221/00x; 2026-06-25): »Das Neuerungsverbot gemäß § 482 ZPO, das auch grundsätzlich im Rekursverfahren gilt, bezieht sich nur auf von den Parteien vorgebrachte Ansprüche, Einreden, Tatumstände und Beweise, nicht aber auch von Amts wegen zu beachtende Umstände, zu denen auch die Rechtswegzulässigkeit gehört.« Einordnung: Das Neuerungsverbot erfasst Parteivorbringen, nicht von Amts wegen zu beachtende Umstände (hier Rechtswegzulässigkeit im Rekursverfahren); fließt als Eingabe `amtswegigWahrzunehmen` in `ueberpruefbar504` ein.
* § 504, OGH **RS0120307** (`ECLI:AT:OGH0002:2005:RS0120307`, 1Ob163/05k; 7Ob154/21d; 7Ob25/26s; 2026-06-24): »Wenngleich die §§ 2 bis 4 IPRG für Gerichtsbarkeit und Verwaltung die Amtswegigkeit der kollisionsrechtlichen Beurteilung anordnen, hängt im Rechtsmittelverfahren die amtswegige Prüfung der Rechtsanwendungsfrage von der Erhebung einer Rechtsrüge ab.« Einordnung: Die amtswegige kollisionsrechtliche Prüfung hängt im Rechtsmittelverfahren von der Erhebung einer Rechtsrüge ab; modelliert in `anzuwendendesRechtVonAmtswegen` (Lesart `nurBeiRechtsruege`).
* § 504, OGH **RS0040083** (`ECLI:AT:OGH0002:1983:RS0040083`, 1Ob24/83; 1Ob128/07s; 2Ob137/08y; 2026-03-24): »Die Verwertung eines im Verfahren erster Instanz erfolgten Zugeständnisses kann auch noch in dritter Instanz erfolgen.« Einordnung: Ein Zugeständnis aus erster Instanz ist auch noch in dritter Instanz verwertbar; Sonderfall der Verwertung, nicht modelliert.
* § 504, OGH **RS0043575** (`ECLI:AT:OGH0002:1957:RS0043575`, 2Ob364/57; 2Ob498/57; 5Ob423/58; 2025-05-28): »Die gesetzliche Einschränkung des Neuerungsverbotes bezieht sich nur auf die Anfechtungsgründe der Nichtigkeit oder Mangelhaftigkeit des Verfahrens, nicht aber auf sonstige Anfechtungsgründe, insbesondere nicht auf die Tatbestandsseite.« Einordnung: Die gesetzliche Einschränkung des Neuerungsverbots betrifft nur Nichtigkeit und Mangelhaftigkeit des Verfahrens, nicht die sonstigen Anfechtungsgründe; modelliert in `neueTatsachenFuerGrund504` als Anwendung des Wortlauts von Abs 2 (‚nur‘ als notwendige Bedingung) auf jeden Revisionsgrund. Alter: Entscheidungen von 1957 und 1958, Geltung nicht geprüft.
* § 504, OGH **RS0060830** (`ECLI:AT:OGH0002:1969:RS0060830`, 5Ob267/69; 8Ob288/98f; 8Ob145/18h; 2024-10-24): »Das Neuerungsverbot gilt nicht in der Frage, ob der Rekurswerber zum Rechtsmittel legitimiert ist (hier: ob der Rekurswerber (Universalrechtsnachfolger) Rechtsnachfolger der durch die berichtigte Grundbuchshandlung benachteiligten Person ist).« Einordnung: Das Neuerungsverbot gilt nicht für die Frage der Rechtsmittellegitimation; nicht modelliert (Legitimation ist keine Stelle des Pakets).
* § 504, OGH **RS0045126** (`ECLI:AT:OGH0002:1971:RS0045126`, 1Ob8/71; 1Ob206/71; 1Ob70/72; 2024-06-25): »Zu den auch außerhalb der Revisionsausführungen von Amts wegen zu prüfenden Fragen gehört - falls sich Anhaltspunkte dafür ergeben, dass die Sache allenfalls nach ausländischem Recht zu beurteilen ist - auch die des anzuwendenden Rechts (SZ 25/17, EvBl 1965/22 ua).« Einordnung: Das anzuwendende Recht ist bei Anhaltspunkten auch außerhalb der Revisionsausführungen von Amts wegen zu prüfen; modelliert in `anzuwendendesRechtVonAmtswegen` (Lesart `vonAmtswegen`).

Gelesen und für das Modell gestrichen: RS0118963 (Feststellungsklage bei Servitut), RS0044208 (Wiederholungsgefahr im Wettbewerbsrecht), RS0026763 (Umfang der ärztlichen Aufklärung, Einzelfall), RS0058452 (Anregung eines Verfassungsgerichtshof-Antrags), RS0043728 (Beweislast im Versicherungsrecht): sie tragen zu den Stellen dieses Moduls nichts bei.

## Spannungen

### Das anzuwendende ausländische Recht: von Amts wegen oder nur auf Rüge
**Art:** Ergänzung

**Wortlaut:** § 504 Abs 1 ZPO (`NOR12020647`): „Das Revisionsgericht überprüft das Urtheil des Berufungsgerichtes innerhalb der Grenzen der im Revisionsverfahren gestellten Anträge.“

**Rechtsprechung:** OGH RS0045126: »Zu den auch außerhalb der Revisionsausführungen von Amts wegen zu prüfenden Fragen gehört - falls sich Anhaltspunkte dafür ergeben, dass die Sache allenfalls nach ausländischem Recht zu beurteilen ist - auch die des anzuwendenden Rechts (SZ 25/17, EvBl 1965/22 ua).« Dagegen OGH RS0120307: »Wenngleich die §§ 2 bis 4 IPRG für Gerichtsbarkeit und Verwaltung die Amtswegigkeit der kollisionsrechtlichen Beurteilung anordnen, hängt im Rechtsmittelverfahren die amtswegige Prüfung der Rechtsanwendungsfrage von der Erhebung einer Rechtsrüge ab.«

**Modell:** `anzuwendendesRechtVonAmtswegen` führt beide Rechtssätze als Lesarten (`vonAmtswegen`, `nurBeiRechtsruege`); ohne gewählte Lesart bleibt das Ergebnis offen. Der Satz `lesarten_kollisionsrecht` zeigt den Unterschied: Bei Anhaltspunkten und ohne Rechtsrüge geben die Lesarten verschiedene Ausgänge. Der ältere Rechtssatz (RS0045126, Rechtsprechung der Sechzigerjahre) und der jüngere (RS0120307) sind nicht gegeneinander abgegrenzt; das Modell entscheidet nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Streitgegenstand‘ und ‚Entscheidungsgegenstand‘ (§ 501, § 502):** Wie der Streitgegenstand bei mehreren Ansprüchen oder Teilanfechtung zu bewerten ist, sagt der Text nicht; das Modell nimmt den Betrag in Cent als Eingabe (`streitgegenstand`, `entscheidungsgegenstand`).
* **‚Gelten nicht‘ in § 502 Abs 5:** Ob bei einer Streitigkeit nach Abs 5 die Revision nur ohne Wertgrenze zulässig ist, sagt Abs 5 nicht; das Modell sagt dazu ‚nicht geregelt‘ (keine Aussage über die Zulässigkeit).
* **‚Etwa weil‘ in § 502 Abs 1:** Die genannten Gründe sind Beispiele, keine abschließende Aufzählung; ob ein vorliegendes Beispiel für die erhebliche Bedeutung genügt, sagt der Text nicht. Das Modell führt das als Lesart (Eingabe `beispielGenuegt` ohne Voreinstellung in `beispielsgrundFuerBedeutung`; `ja`: das Beispiel genügt, `nein` oder offen: die Bedeutung bleibt offen) und sagt beim Fehlen nie ‚keine Bedeutung‘.
* **‚Neue thatsächliche Behauptungen‘ (§ 504 Abs 2):** Der Text unterscheidet nicht zwischen Behauptungen zu Anspruch und Einwendung; das Modell prüft nur, ob die Behauptung der Nichtigkeit oder dem Verfahrensmangel dient.

## Befunde

Das Modul `Revisionszulaessigkeit502` bildet §§ 501 bis 504 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Bagatellberufung (`bagatelle501_beispiele`, `bagatelle_grenze_datum`, `neuerung473a_beispiele`, `ausnahme501_ist_ausnahme502`, `bewertung501_beispiele`):** Bei einem Streitgegenstand bis zur Grenze (2 700 Euro bei Entscheidung erster Instanz bis 31. Dezember 2026, 3 500 Euro danach) sind die übrigen Berufungsgründe ausgeschlossen, bei Streitigkeiten des § 502 Abs 4 und 5 gilt das nicht; ‚nicht geregelt‘ bleibt, was der Text nicht sagt (auch die Bewertung durch das Berufungsgericht über der Grenze: die Rechtssätze RS0042469 und RS0042584 handeln von der Bindung bis zur Grenze und von offensichtlicher Unterbewertung).
* **Revision (`revision502_abs2_beispiele`, `revision502_abs3_beispiele`, `revision502_abs4_beispiele`, `revision502_abs5_beispiele`, `revision502_beispiele`, `revision_wie_verfahrensgang`):** Über 5 000 Euro Entscheidungsgegenstand (Abs 2) und ab 30 000 Euro (Abs 3) ist die Revision nach den Voraussetzungen jedenfalls unzulässig; Abs 4 und 5 nehmen Streitigkeiten aus; ein feststehender Ausschluss schlägt offene Wertungen; der Abgleich mit `Verfahrensgang.revisionJedenfallsUnzulaessig` ist bewiesen.
* **Erhebliche Rechtsfrage (`rechtsfrage502_beispiele`, `theorie502_beispiele`, `beispielsgrund_beispiele`):** Fehlt die Rechtsfrage oder ihre erhebliche Bedeutung, ist die Revision ausgeschlossen; sind beide gegeben, folgt allein daraus nichts. Ob ein Beispiel des Gesetzes (‚etwa weil‘) für die erhebliche Bedeutung genügt, sagt der Text nicht: Das ist die Eingabe `beispielGenuegt` (ohne Voreinstellung) von `beispielsgrundFuerBedeutung`; `beispielsgrund_beispiele` zeigt, dass die Lesarten verschieden ausgehen und dass ein fehlendes Beispiel nie ‚keine Bedeutung‘ ergibt.
* **Revisionsgründe (`gruende503_beispiele`, `gruende503_notwendige_bedingung`, `mangel503_beispiele`, `rechtsruege_beispiele`):** ‚Nur‘ in § 503 Satz 1 nennt eine notwendige Bedingung: Ohne einen der vier Gründe ist das Begehren ausgeschlossen; liegt einer vor, folgt daraus allein nichts (‚nicht geregelt‘, die Zulässigkeit hängt zusätzlich an § 502 und den §§ 505 ff). Ob der alte Rechtssatz zum Nachtragen der Rechtsrüge (1954 und 1955) heute gilt, ist die Eingabe `rechtssatzGiltHeute`; `rechtsruege_beispiele` zeigt die Lesarten.
* **Prüfungsumfang und Neuerungen (`ueberpruefung504_beispiele`, `neuerung504_beispiele`, `neueTatsachen_beispiele`, `neueArgumentation_beispiele`, `lesarten_kollisionsrecht`):** Die Überprüfung reicht bis an die Anträge, von Amts wegen zu Beachtendes bleibt offen; neue Tatsachen sind nur zur Nichtigkeits- oder Mangelrüge möglich (die Tabelle `neueTatsachenFuerGrund504` wendet den Wortlaut von Abs 2 an); die alte Rechtsprechung zur neuen rechtlichen Argumentation (1951 bis 1982) steht unter der Eingabe `rechtssatzGiltHeute` (`neueArgumentation_beispiele` zeigt die Lesarten).

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ und ‚nur wenn‘ nennen eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts (‚nicht geregelt‘). ‚Jedenfalls unzulässig‘ ist `ausgeschlossen` für die Revision.
* Die Ausgänge der Zulässigkeit der Revision beantworten nur die Frage dieser Stellen (Wertgrenze, Ausnahmen, Rechtsfrage); Frist, Form und Anwaltszeichnung regeln §§ 505 ff. Bei ‚nicht geregelt‘ ist die Revision also nicht schon zulässig.
* Beträge in Cent; der Entscheidungsgegenstand ist Eingabe (kein Modell der Bewertung nach JN). Die Bagatellgrenze hängt am Datum der Entscheidung erster Instanz (§ 636 Abs 7, `Verfahrensgang.grenzeBagatelle`), das hier als Datum des Urteils gelesen wird.
* Die Rechtssätze zu § 501 nennen noch Schillingbeträge (S 15.000) oder frühere Euro-Grenzen (2 000 Euro); das Modell überträgt sie auf die jeweilige Grenze des § 501. Das ist eine Annahme des Modells, keine Aussage der Rechtssätze.
* Rechtssätze, die nur auf alten Entscheidungen beruhen (RS0043573: 1954 und 1955; RS0016473: 1951 bis 1963; RS0042025: 1960 bis 1982; RS0043575: 1957 und 1958; RS0037612: 1964 bis 1988; RS0042469 und RS0042584: 1984 bis 1994), sind in ihrer Geltung heute nicht geprüft; wo das Ergebnis an ihnen hängt, ist die Geltung die Eingabe `rechtssatzGiltHeute` ohne Voreinstellung.
* Die Rechtssätze zu §§ 502 bis 504 stammen aus verschiedenen Fassungen (bis 2009 war die Rechtsfrage in „§ 502 Abs 4 Z 1“ geregelt); im Modell stehen sie nur dort, wo der Docstring die Stelle nennt.

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Revisionszulaessigkeit502.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 89 Mutanten, 74 gültig, 67 getötet, 7 überlebt, 15 ungültig (Fehler in einer Definition). Alle 7 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Im ersten Lauf überlebte die Verwechslung von `ausnahmeAbs4` mit `keineWertgrenzen` in `revisionUnzulaessigAbs4`; der Satz `abs4_gegen_abs5_beispiele` unterscheidet die Streitigkeiten des Abs 4 von denen des Abs 5 und tötet sie.

Sätze ohne brechenden Mutanten (bagatelle_grenze_datum, beispielsgrund_beispiele, notwendig_ist_ausschluss_der_verneinung, kombiniere_beispiele, neueTatsachen_beispiele): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: ausschlussWenn, notwendigeBedingung, kombiniere, ausnahmeAbs4, ausnahmeVonBagatelle (`revisionAusGrundBegehrbar` und `neueTatsachenFuerGrund504` sind nach dem Review geändert, siehe Nachlauf). Dafür Handmutanten (jedes Ausgang-Literal einzeln auf einen anderen Wert gesetzt, die Hilfsfunktion durch jede andere ersetzt, bei `ausnahmeAbs4` und `ausnahmeVonBagatelle` die Quelle vertauscht): alle gültig und getötet.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def revisionAusGrundBegehrbar --def rechtsruegeNachtragbar --def neueTatsachenFuerGrund504 --def neueRechtlicheArgumentation504 --def beispielsgrundFuerBedeutung --def abweichendeBewertungDurchBerufungsgericht`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert (‚nur‘ in § 503 als notwendige Bedingung, Eingaben `rechtssatzGiltHeute` und `beispielGenuegt` ohne Voreinstellung, `neueTatsachenFuerGrund504` über `neuesTatsachenvorbringen504`, über der Bagatellgrenze ‚nicht geregelt‘): 29 Mutanten, 29 gültig, 24 getötet, 5 überlebt, 0 ungültig. Alle fünf Überlebenden sind gleichwertig: vertauschte Operanden der kommutativen `Wertung.oder` in `beispielsgrundFuerBedeutung`, und in `neueTatsachenFuerGrund504` die Ersetzung von `.nein` durch `.offen` neben einem `.ja` (`Wertung.oder` mit `.ja` ist `.ja`, zweimal) und der Ersatz von `neuesTatsachenvorbringen504 .nein .nein` durch `revisionNachAbs1 .nein .nein` (beide `ausgeschlossen`, zweimal). Handmutanten (alle gültig und getötet): `revisionAusGrundBegehrbar` mit `Ausgang.ausWertung` (die frühere Richtung, getötet von `gruende503_beispiele` und `gruende503_notwendige_bedingung`) und mit `ausschlussWenn`; `rechtsruegeNachtragbar` mit `Ausgang.ausWertung`, mit vertauschter Bedingung und mit `.offen` statt ‚nicht geregelt‘; `neueRechtlicheArgumentation504` mit vertauschtem `Bool`, mit `.ausgeschlossen` bei hindernder Vorschrift, mit vertauschten `ausschlussWenn` und `Ausgang.ausWertung` und mit verneinter Vorschrift; `beispielsgrundFuerBedeutung` mit `.offen` statt `.ja`, mit `.nein` statt `.offen` und mit `Wertung.oder` statt `Wertung.und`; `abweichendeBewertungDurchBerufungsgericht` mit `.besteht` über der Grenze; `neueTatsachenFuerGrund504` mit vertauschten Eingaben der Aktenwidrigkeit und der Nichtigkeit.

## Nicht modelliert

Nicht abgebildet sind die Bewertung des Streitgegenstands und die Zusammenrechnung mehrerer Ansprüche (§§ 54 bis 56 JN; RS0106759, RS0037648, RS0106916, RS0042434), die Frage, wann eine Rechtsfrage erhebliche Bedeutung hat (Einzelfallrechtsprechung zu § 502 Abs 1, etwa RS0042881, RS0044358, RS0026529, RS0110900), die Rechtsfolgen der Zulässigkeit (§§ 505 ff, im Folgemodul), die Grenze der Zulässigkeit von Revisionen in Sozialrechtssachen (RS0042049, § 482 Abs 2) und die Legitimationsfrage (RS0060830).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 501 bis 504 ZPO, OGH RS0042584, RS0111271, RS0043573, RS0043575, RS0016473, RS0045126, RS0120307 | `bagatelle501_beispiele`, `revision502_abs3_beispiele`, `revision502_beispiele`, `gruende503_beispiele`, `ueberpruefung504_beispiele`, `lesarten_kollisionsrecht`

namespace AustrianLawLean.ZPO.Revisionszulaessigkeit502

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrensgang (Datum Berufungsgrund grenzeBagatelle grenzeRevision revisionJedenfallsUnzulaessig)
open AustrianLawLean.ZPO.Berufungsmitteilung473a (Nichtigkeit477 einerDerGruendeVorliegt keinGrund)

/-! ## Bausteine für Verbote und notwendige Bedingungen -/

/-- Eine Rechtsfolge, die eintritt, wenn die Voraussetzung (`ja`) erfüllt ist: `besteht` bei `ja`, ‚nicht geregelt‘ bei `nein` (kein Umkehrschluss), `offen` bei `offen`.
    * Keine Stelle des Gesetzes; Baustein für ‚wenn‘. -/
def folgeWenn : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Ein Ausschluss, der eintritt, wenn die Voraussetzung (`ja`) erfüllt ist: `ausgeschlossen` bei `ja`, ‚nicht geregelt‘ bei `nein` (kein Umkehrschluss: ohne den Ausschlussgrund folgt nichts), `offen` bei `offen`.
    * Keine Stelle des Gesetzes; Baustein für ‚jedenfalls unzulässig‘. -/
def ausschlussWenn : Wertung → Ausgang
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Eine notwendige Bedingung (‚nur wenn‘): Fehlt sie (`nein`), ist die Folge `ausgeschlossen`; ist sie erfüllt (`ja`), folgt daraus allein nichts (‚nicht geregelt‘); `offen` bleibt `offen`.
    * Keine Stelle des Gesetzes; Baustein für ‚nur‘. -/
def notwendigeBedingung : Wertung → Ausgang
  | .nein => .ausgeschlossen
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- Zwei Ausgänge, die nur ‚ausgeschlossen‘, ‚offen‘ oder ‚nicht geregelt‘ sein dürfen, zusammengeführt: Feststehendes Ausgeschlossen schlägt offen, offen schlägt ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Baustein. -/
def kombiniere (a b : Ausgang) : Ausgang :=
  if a = .ausgeschlossen ∨ b = .ausgeschlossen then .ausgeschlossen
  else if a = .offen ∨ b = .offen then .offen
  else .nichtGeregelt

/-! ## Streitigkeiten des § 502 Abs 4 und 5 -/

/-- Welche der in § 502 Abs 4 und 5 bezeichneten Streitigkeiten vorliegt. Jedes Merkmal ist eine Wertung ohne Voreinstellung (Zuordnung zu den Ziffern des § 49 Abs 2 JN, zu § 549 und zum Bundes-Behindertengleichstellungsgesetz ist hier keine Rechenregel, sondern Eingabe). -/
structure Streitigkeit502 where
  /-- Abs 4: familienrechtliche Streitigkeit nach § 49 Abs 2 Z 1 und 2 JN. -/
  familienrechtlichZ1Z2 : Wertung
  /-- Abs 5 Z 1: familienrechtliche Streitigkeit nach § 49 Abs 2 Z 2a und 2b JN. -/
  z1FamilienrechtlichZ2aZ2b : Wertung
  /-- Abs 5 Z 2, erste Voraussetzung: Streitigkeit nach § 49 Abs 2 Z 5 JN. -/
  z2StreitigkeitNachJnZ5 : Wertung
  /-- Abs 5 Z 2, zweite Voraussetzung: Es wird über eine Kündigung, eine Räumung oder das Bestehen oder Nichtbestehen des Vertrags entschieden. -/
  z2KuendigungRaeumungOderBestand : Wertung
  /-- Abs 5 Z 3: Ein im § 29 KSchG genannter Verband macht einen ihm abgetretenen Anspruch klagsweise geltend. -/
  z3VerbandMitAbgetretenemAnspruch : Wertung
  /-- Abs 5 Z 4: Streitigkeit in Arbeits- und Sozialrechtssachen. -/
  z4ArbeitsOderSozialrechtssache : Wertung
  /-- Abs 5 Z 5: Streitigkeit nach § 549 (für Klagen nach dem 31. Dezember 2030 entfällt die Ziffer, `NOR40243677`; der Aufrufer setzt dann `nein`). -/
  z5Streitigkeit549 : Wertung
  /-- Abs 5 Z 6: Streitigkeit nach dem Bundes-Behindertengleichstellungsgesetz. -/
  z6Behindertengleichstellung : Wertung
  deriving DecidableEq, Repr

/-- Keine der Streitigkeiten des Abs 4 und 5 (Muster für die Beispiele, keine Voreinstellung der Eingabe). -/
def keineAusnahme : Streitigkeit502 :=
  ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- **§ 502 Abs 5 Satz 1, Z 1 bis 6:** Die Abs 2 und 3 gelten nicht für die Streitigkeiten der Z 1 bis 6: `ja`, wenn eine von ihnen vorliegt (Z 2 verlangt beide Voraussetzungen, `Wertung.und`), `nein`, wenn keine vorliegt, sonst `offen`.
    * @key p502/abs5 -/
def ausnahmeAbs5 (s : Streitigkeit502) : Wertung :=
  Wertung.oder s.z1FamilienrechtlichZ2aZ2b
    (Wertung.oder (Wertung.und s.z2StreitigkeitNachJnZ5 s.z2KuendigungRaeumungOderBestand)
      (Wertung.oder s.z3VerbandMitAbgetretenemAnspruch
        (Wertung.oder s.z4ArbeitsOderSozialrechtssache (Wertung.oder s.z5Streitigkeit549 s.z6Behindertengleichstellung))))

/-- Die Streitigkeiten des Abs 4 (familienrechtlich nach § 49 Abs 2 Z 1 und 2 JN): für sie gelten Abs 2 und 3 nicht, es gilt allein die Grenze des Abs 4. Eingabe als Wertung.
    * Keine eigene Stelle; Lesehilfe zu `p502/abs4` (Satzende). -/
def ausnahmeAbs4 (s : Streitigkeit502) : Wertung := s.familienrechtlichZ1Z2

/-- Streitigkeiten, für die die Abs 2 und 3 nicht gelten: die des Abs 4 oder des Abs 5.
    * Keine eigene Stelle; Zusammenfassung von `p502/abs4` (Satzende) und `p502/abs5`. -/
def keineWertgrenzen (s : Streitigkeit502) : Wertung :=
  Wertung.oder (ausnahmeAbs4 s) (ausnahmeAbs5 s)

/-! ## Bagatellberufung (§ 501) -/

/-- Gilt Abs 1 des § 501? Er gilt, wenn der Streitgegenstand die Grenze (je nach Datum der Entscheidung erster Instanz 2 700 oder 3 500 Euro, `Verfahrensgang.grenzeBagatelle`) nicht übersteigt und keine Streitigkeit des § 502 Abs 4 oder 5 vorliegt (Abs 2): `ja`, `nein` oder `offen`.
    * @key p501/abs1 -/
def bagatelleGilt (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Wertung) : Wertung :=
  if streitgegenstand ≤ grenzeBagatelle entscheidung then Wertung.nicht ausnahme502 else .nein

/-- **§ 501 Abs 2:** Der Abs 1 gilt nicht für die im § 502 Abs 4 und 5 bezeichneten Streitigkeiten: Die Ausnahme ist `keineWertgrenzen` der Streitigkeit.
    * @key p501/abs2 -/
def ausnahmeVonBagatelle (s : Streitigkeit502) : Wertung := keineWertgrenzen s

/-- **§ 501 Abs 1 (Anfechtungsgründe):** Gilt Abs 1, kann das Urteil ‚nur wegen Nichtigkeit und wegen einer unrichtigen rechtlichen Beurteilung‘ angefochten werden. Die übrigen Berufungsgründe (`Berufungsgrund.uebrige`, etwa Tatsachenfeststellung und Verfahrensmängel) sind dann `ausgeschlossen`; für Nichtigkeit und rechtliche Beurteilung sagt § 501 nichts über die Zulässigkeit (‚nicht geregelt‘). `grund` ist der inhaltlich maßgebliche Berufungsgrund (OGH RS0111425).
    * @key p501/abs1 -/
def berufungsgrundNach501 (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Wertung) :
    Berufungsgrund → Ausgang
  | .nichtigkeit => .nichtGeregelt
  | .unrichtigeRechtlicheBeurteilung => .nichtGeregelt
  | .uebrige => ausschlussWenn (bagatelleGilt entscheidung streitgegenstand ausnahme502)

/-- **§ 501 Abs 1 (letzter Halbsatz):** ‚Der § 473a ist nicht anzuwenden‘: Gilt Abs 1, sind die Neuerungen nach § 473a (Vorbringen zu Mängeln des Verfahrens erster Instanz im Berufungsverfahren) ausgeschlossen; sonst ist nichts bestimmt.
    * @key p501/abs1 -/
def neuerungenNach473aAnwendbar (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Wertung) : Ausgang :=
  ausschlussWenn (bagatelleGilt entscheidung streitgegenstand ausnahme502)

/-- Die Bewertung des Berufungsgerichts bei Bagatellfällen (OGH RS0042469, RS0042584): Hat schon das Erstgericht nicht über einen Streitgegenstand über der Grenze entschieden, darf das Berufungsgericht nicht abweichend von der Bewertung des Klägers aussprechen, eine Wertgrenze sei überschritten: `ausgeschlossen`; bei offensichtlicher Unterbewertung gilt das nicht (‚nicht geregelt‘); über der Grenze sagen die Rechtssätze nichts (‚nicht geregelt‘; sie handeln von der Bindung an die Bewertung des Klägers und von offensichtlicher Unterbewertung, nicht davon, dass das Berufungsgericht darüber frei sei). Die Rechtssätze nennen S 15.000 und stammen aus den Jahren 1984 bis 1994 (RS0042469: 1984 bis 1985; RS0042584: 1986 bis 1994); das Modell setzt die heutige Grenze ein (Annahme), die Geltung heute ist nicht geprüft.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 501 (mit § 500 Abs 2). -/
def abweichendeBewertungDurchBerufungsgericht (entscheidung : Datum) (streitgegenstandDesKlaegers : Nat)
    (offensichtlicheUnterbewertung : Wertung) : Ausgang :=
  if streitgegenstandDesKlaegers ≤ grenzeBagatelle entscheidung then ausschlussWenn (Wertung.nicht offensichtlicheUnterbewertung)
  else .nichtGeregelt

/-! ## Zulässigkeit der Revision (§ 502) -/

/-- Die Wertgrenze 30 000 Euro in Cent (§ 502 Abs 3 und 4; ‚insgesamt 30 000 Euro‘). -/
def grenzeRevisionZulassung : Nat := 3000000

/-- **§ 502 Abs 2:** Die Revision ist jedenfalls unzulässig, wenn der Entscheidungsgegenstand an Geld oder Geldeswert insgesamt 5 000 Euro nicht übersteigt: `ausgeschlossen`, sofern keine Streitigkeit des Abs 4 oder 5 vorliegt (Abs 4 und Abs 5 nehmen sie von Abs 2 aus; liegt eine vor, ‚nicht geregelt‘; bleibt das offen, `offen`); über 5 000 Euro regelt Abs 2 nichts. Der Betrag 5 000 Euro selbst gehört noch zu ‚nicht übersteigt‘.
    * @key p502/abs2 -/
def revisionUnzulaessigAbs2 (entscheidungsgegenstand : Nat) (s : Streitigkeit502) : Ausgang :=
  if entscheidungsgegenstand ≤ grenzeRevision then ausschlussWenn (Wertung.nicht (keineWertgrenzen s)) else .nichtGeregelt

/-- **§ 502 Abs 3:** Die Revision ist – außer im Fall des § 508 Abs 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand 5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt und das Berufungsgericht die ordentliche Revision nach § 500 Abs 2 Z 3 für nicht zulässig erklärt hat. `abgeaendertNach508Abs3` ist der Fall des § 508 Abs 3 (Ausspruch auf Antrag abgeändert); Streitigkeiten des Abs 4 und 5 sind ausgenommen (Abs 4: ‚Abs. 2 und 3 sind nicht anzuwenden‘; Abs 5 Satz 1).
    * @key p502/abs3 -/
def revisionUnzulaessigAbs3 (entscheidungsgegenstand : Nat) (fuerNichtZulaessigErklaert abgeaendertNach508Abs3 : Bool)
    (s : Streitigkeit502) : Ausgang :=
  if grenzeRevision < entscheidungsgegenstand ∧ entscheidungsgegenstand ≤ grenzeRevisionZulassung ∧
      fuerNichtZulaessigErklaert = true ∧ abgeaendertNach508Abs3 = false then
    ausschlussWenn (Wertung.nicht (keineWertgrenzen s))
  else .nichtGeregelt

/-- **§ 502 Abs 4:** In den im § 49 Abs 2 Z 1 und 2 JN bezeichneten familienrechtlichen Streitigkeiten ist die Revision – außer im Fall des § 508 Abs 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand insgesamt 30 000 Euro nicht übersteigt und das Berufungsgericht die ordentliche Revision für nicht zulässig erklärt hat; die Abs 2 und 3 sind nicht anzuwenden (Eingabe `familienrechtlichZ1Z2`).
    * @key p502/abs4 -/
def revisionUnzulaessigAbs4 (entscheidungsgegenstand : Nat) (fuerNichtZulaessigErklaert abgeaendertNach508Abs3 : Bool)
    (s : Streitigkeit502) : Ausgang :=
  if entscheidungsgegenstand ≤ grenzeRevisionZulassung ∧ fuerNichtZulaessigErklaert = true ∧ abgeaendertNach508Abs3 = false then
    ausschlussWenn (ausnahmeAbs4 s)
  else .nichtGeregelt

/-- **§ 502 Abs 1 (Zulässigkeit nur bei erheblicher Rechtsfrage):** Die Revision ist nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage abhängt (`rechtsfrageHaengtAb`), der erhebliche Bedeutung zukommt (`erheblicheBedeutung`). ‚Nur‘ ist eine notwendige Bedingung: Fehlt eines der beiden, ist die Revision nach Abs 1 `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts (‚nicht geregelt‘).
    * @key p502/abs1 -/
def revisionNachAbs1 (rechtsfrageHaengtAb erheblicheBedeutung : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und rechtsfrageHaengtAb erheblicheBedeutung)

/-- **§ 502 Abs 1 (Beispiele: ‚etwa weil …‘):** Das Gesetz nennt als Beispiele erheblicher Bedeutung, dass das Berufungsgericht von der Rechtsprechung des Obersten Gerichtshofs abweicht oder eine solche Rechtsprechung fehlt oder uneinheitlich ist. Ob ein Beispiel vorliegt, sind rechtliche Wertungen (drei Eingaben ohne Voreinstellung). Ob ein vorliegendes Beispiel für die erhebliche Bedeutung genügt, sagt der Text nicht (‚etwa‘ nennt Beispiele, keine abschließende oder hinreichende Aufzählung): Das ist die Lesart `beispielGenuegt` (ohne Voreinstellung). Hilfsdefinition für die Eingabe `erheblicheBedeutung` von `revisionNachAbs1`: `ja`, wenn ein Beispiel vorliegt und genügt; sonst `offen`, nie `nein` (das Fehlen eines Beispiels heißt nicht ‚keine Bedeutung‘).
    * @key p502/abs1 -/
def beispielsgrundFuerBedeutung (abweichungVonRechtsprechung rechtsprechungFehlt rechtsprechungUneinheitlich beispielGenuegt : Wertung) :
    Wertung :=
  if Wertung.und (Wertung.oder abweichungVonRechtsprechung (Wertung.oder rechtsprechungFehlt rechtsprechungUneinheitlich))
      beispielGenuegt = .ja then .ja
  else .offen

/-- Rein theoretische Fragen sind keine erhebliche Rechtsfrage (OGH RS0111271): `ausgeschlossen`, wenn die Frage nur theoretisch ist (`ja`); sonst folgt daraus nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 502 Abs 1. -/
def theoretischeFrageKeineErheblicheRechtsfrage (nurTheoretisch : Wertung) : Ausgang :=
  ausschlussWenn nurTheoretisch

/-- Die Lage einer Revision für §§ 502 bis 503: Entscheidungsgegenstand in Cent, Ausspruch des Berufungsgerichts, Art der Streitigkeit, Rechtsfrage und deren Bedeutung. -/
structure Revisionslage where
  /-- Entscheidungsgegenstand in Cent. -/
  entscheidungsgegenstand : Nat
  /-- Das Berufungsgericht hat die ordentliche Revision nach § 500 Abs 2 Z 3 für nicht zulässig erklärt. -/
  fuerNichtZulaessigErklaert : Bool
  /-- Das Berufungsgericht hat seinen Ausspruch nach § 508 Abs 3 abgeändert. -/
  abgeaendertNach508Abs3 : Bool
  /-- Welche Streitigkeit vorliegt. -/
  streit : Streitigkeit502
  /-- Die Entscheidung hängt von einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts ab. -/
  rechtsfrageHaengtAb : Wertung
  /-- Der Rechtsfrage kommt erhebliche Bedeutung zu. -/
  erheblicheBedeutung : Wertung

/-- **§ 502 Abs 1 bis 5 zusammen:** Ist die Revision nach den Voraussetzungen dieser Stellen ausgeschlossen? `ausgeschlossen`, wenn Abs 2, 3 oder 4 sie jedenfalls ausschließen oder die Rechtsfrage (Abs 1) fehlt; offen, wenn das davon abhängt, wie eine Wertung ausgeht; sonst ‚nicht geregelt‘ (Frist, Form und weitere Voraussetzungen regeln §§ 505 ff; zulässig im vollen Sinn ist die Revision damit nicht schon).
    * @key p502/abs1
    * @key p502/abs2
    * @key p502/abs3
    * @key p502/abs4
    * @key p502/abs5 -/
def revision502 (l : Revisionslage) : Ausgang :=
  kombiniere (kombiniere (revisionUnzulaessigAbs2 l.entscheidungsgegenstand l.streit)
      (revisionUnzulaessigAbs3 l.entscheidungsgegenstand l.fuerNichtZulaessigErklaert l.abgeaendertNach508Abs3 l.streit))
    (kombiniere (revisionUnzulaessigAbs4 l.entscheidungsgegenstand l.fuerNichtZulaessigErklaert l.abgeaendertNach508Abs3 l.streit)
      (revisionNachAbs1 l.rechtsfrageHaengtAb l.erheblicheBedeutung))

/-! ## Revisionsgründe (§ 503) -/

/-- Die Revisionsgründe des § 503 Z 1 bis 4. -/
inductive Revisionsgrund503 where
  /-- Z 1: Nichtigkeit nach § 477. -/
  | nichtigkeit
  /-- Z 2: Mangel des Berufungsverfahrens ohne Nichtigkeit. -/
  | verfahrensmangel
  /-- Z 3: Aktenwidrigkeit (zugrunde gelegte Tatsache im Widerspruch mit den Prozessakten). -/
  | aktenwidrigkeit
  /-- Z 4: Unrichtige rechtliche Beurteilung. -/
  | rechtlicheBeurteilung
  deriving DecidableEq, Repr

/-- Welche Revisionsgründe geltend gemacht und gegeben sind: Z 1 über die Nichtigkeitsgründe des § 477, die übrigen als Wertungen ohne Voreinstellung. -/
structure Gruende503 where
  /-- Z 1: Nichtigkeitsgründe des § 477 (`Berufungsmitteilung473a`). -/
  z1Nichtigkeit : Nichtigkeit477
  /-- Z 2: Das Berufungsverfahren leidet an einem Mangel, der ohne Nichtigkeit eine erschöpfende Erörterung und gründliche Beurteilung zu hindern geeignet war. -/
  z2Verfahrensmangel : Wertung
  /-- Z 3: Dem Urteil liegt in einem wesentlichen Punkt eine tatsächliche Voraussetzung zugrunde, die mit den Prozessakten erster oder zweiter Instanz im Widerspruch steht. -/
  z3Aktenwidrigkeit : Wertung
  /-- Z 4: Das Urteil beruht auf einer unrichtigen rechtlichen Beurteilung. -/
  z4UnrichtigeBeurteilung : Wertung

/-- Liegt einer der Revisionsgründe der Z 1 bis 4 vor? `ja`, wenn einer vorliegt, `nein`, wenn keiner vorliegt, sonst `offen`. -/
def grundVorliegt503 (g : Gruende503) : Wertung :=
  Wertung.oder (einerDerGruendeVorliegt g.z1Nichtigkeit)
    (Wertung.oder g.z2Verfahrensmangel (Wertung.oder g.z3Aktenwidrigkeit g.z4UnrichtigeBeurteilung))

/-- **§ 503 Satz 1 und Z 1 bis 4:** Die Revision kann ‚nur aus einem der folgenden Gründe begehrt werden‘ (Z 1 Nichtigkeit nach § 477, Z 2 Verfahrensmangel, Z 3 Aktenwidrigkeit, Z 4 unrichtige rechtliche Beurteilung). ‚Nur‘ nennt eine notwendige Bedingung: Liegt keiner der vier Gründe vor, ist das Begehren `ausgeschlossen`; liegt einer vor, folgt daraus allein nichts (‚nicht geregelt‘: die Zulässigkeit hängt zusätzlich an § 502 und den §§ 505 ff); `offen`, wenn das von einer offenen Wertung abhängt. Betrifft nur die Gründe, nicht die Zulässigkeit nach § 502.
    * @key p503/t1/satz1
    * @key p503/z1
    * @key p503/z2
    * @key p503/z3
    * @key p503/z4 -/
def revisionAusGrundBegehrbar (g : Gruende503) : Ausgang :=
  notwendigeBedingung (grundVorliegt503 g)

/-- Mangelhaftigkeit der Feststellungsgrundlage (OGH RS0053317): nur dann, wenn wesentliche Tatsachen fehlen, die nach dem Vorbringen und den Ergebnissen des Verfahrens zu prüfen waren. ‚Nur dann‘ ist notwendig: Fehlen sie nicht (`nein`), ist die Mangelhaftigkeit `ausgeschlossen`; fehlen sie, folgt daraus allein nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 503 Z 2. -/
def feststellungsgrundlageMangelhaft (wesentlicheTatsachenFehlen : Wertung) : Ausgang :=
  notwendigeBedingung wesentlicheTatsachenFehlen

/-- Eine in der Berufung nicht erhobene Rechtsrüge kann in der Revision nicht mehr nachgetragen werden (OGH RS0043573). Alter: Der Rechtssatz beruht nur auf Entscheidungen aus den Jahren 1954 und 1955 (2Ob381/54, 2Ob808/54, 1Ob91/55); ob er in der heutigen Fassung des § 503 gilt, ist nicht geprüft. Die Eingabe `rechtssatzGiltHeute` führt diese Lesart ohne Voreinstellung: `ja`: ohne Rüge in der Berufung `ausgeschlossen`; `nein`: ‚nicht geregelt‘; `offen`: `offen`. Mit Rüge in der Berufung regelt der Rechtssatz nichts (‚nicht geregelt‘). § 503 Z 4 selbst sagt dazu nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 503 Z 4. -/
def rechtsruegeNachtragbar (inBerufungGeruegt : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if inBerufungGeruegt then .nichtGeregelt else ausschlussWenn rechtssatzGiltHeute

/-! ## Umfang der Überprüfung und Neuerungsverbot (§ 504) -/

/-- **§ 504 Abs 1:** Das Revisionsgericht überprüft das Urteil innerhalb der Grenzen der gestellten Anträge: `besteht` innerhalb der Anträge, `ausgeschlossen` außerhalb, es sei denn, es geht um von Amts wegen Wahrzunehmendes: dann `offen` (der Text sagt nicht, ob die Amtswegigkeit die Grenze der Anträge durchbricht; OGH RS0108589 und RS0045126 betreffen Ausführungen und Parteivorbringen, nicht die Anträge).
    * @key p504/abs1 -/
def ueberpruefbar504 (innerhalbDerAntraege amtswegigWahrzunehmen : Bool) : Ausgang :=
  if innerhalbDerAntraege then .besteht else if amtswegigWahrzunehmen then .offen else .ausgeschlossen

/-- **§ 504 Abs 2:** Neue tatsächliche Behauptungen oder Beweise können in der Revisionsinstanz ‚nur‘ zur Unterstützung oder Bekämpfung der Behauptung vorgebracht werden, das Urteil sei wegen eines der im § 477 bezeichneten Mängel nichtig oder das Berufungsverfahren leide an einem Mangel, der die erschöpfende Erörterung und gründliche Beurteilung hindern konnte. Notwendige Bedingung: Dient das Vorbringen keinem der beiden Zwecke (beide `nein`), ist es `ausgeschlossen`; dient es einem, folgt daraus allein nichts (‚nicht geregelt‘).
    * @key p504/abs2/satz1
    * @key p504/abs2/satz2 -/
def neuesTatsachenvorbringen504 (dientNichtigkeitsbehauptung dientMangelbehauptung : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.oder dientNichtigkeitsbehauptung dientMangelbehauptung)

/-- Die Einschränkung des Neuerungsverbots betrifft nach der Rechtsprechung nur Nichtigkeit und Mangelhaftigkeit des Verfahrens, nicht die sonstigen Anfechtungsgründe, insbesondere nicht die Tatbestandsseite (OGH RS0043575, RS0037612). Das trägt schon der Wortlaut des Abs 2 (`neuesTatsachenvorbringen504`, ‚nur‘ als notwendige Bedingung): Die Definition ist keine eigene Tabelle der Rechtssätze, sondern wendet `neuesTatsachenvorbringen504` auf jeden Revisionsgrund an. Für Aktenwidrigkeit und rechtliche Beurteilung sind neue Tatsachen `ausgeschlossen`; für Nichtigkeit und Verfahrensmangel folgt aus der Einschränkung allein nichts (‚nicht geregelt‘). Alter der Rechtssätze: RS0043575 beruht auf Entscheidungen von 1957 und 1958, RS0037612 auf solchen von 1964 und 1988; ihre Geltung heute ist nicht geprüft, das Ergebnis hängt hier aber allein am Wortlaut.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 504 Abs 2. -/
def neueTatsachenFuerGrund504 : Revisionsgrund503 → Ausgang
  | .nichtigkeit => neuesTatsachenvorbringen504 .ja .nein
  | .verfahrensmangel => neuesTatsachenvorbringen504 .nein .ja
  | .aktenwidrigkeit => neuesTatsachenvorbringen504 .nein .nein
  | .rechtlicheBeurteilung => neuesTatsachenvorbringen504 .nein .nein

/-- Neue rechtliche Argumentation im Rechtsmittelverfahren (OGH RS0016473, RS0042025). Alter: RS0016473 beruht auf Entscheidungen von 1959 bis 1963, RS0042025 auf solchen von 1960 bis 1982; ob sie heute gelten, ist nicht geprüft. Die Eingabe `rechtssatzGiltHeute` führt diese Lesart ohne Voreinstellung: Nur die beiden ausdrücklichen Fälle der Rechtssätze ordnen etwas an. Waren die Tatsachen schon in erster Instanz behauptet oder festgestellt und hinderte keine ausdrückliche Vorschrift den Erstrichter (etwa Verjährung), ist die neue Argumentation `besteht` (`ja`), ‚nicht geregelt‘ (`nein`) oder `offen`. Wurden die Tatsachen in erster Instanz nicht erörtert, sind neue Einreden rechtlicher Natur `ausgeschlossen` (`ja`), ‚nicht geregelt‘ (`nein`) oder `offen`. Hinderte eine ausdrückliche Vorschrift den Erstrichter, nennt RS0016473 nur die Bedingung ‚sofern … und nicht etwa‘; ob das ‚sofern‘ auch notwendig ist, sagt der Rechtssatz nicht, das Modell lässt es ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 504 Abs 2. -/
def neueRechtlicheArgumentation504 (tatsachenInErsterInstanz vorschriftHinderteErstrichter : Bool)
    (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if tatsachenInErsterInstanz = false then ausschlussWenn rechtssatzGiltHeute
  else if vorschriftHinderteErstrichter then .nichtGeregelt
  else Ausgang.ausWertung rechtssatzGiltHeute

/-- Die Lesarten der Rechtsprechung zur amtswegigen Prüfung des anzuwendenden Rechts. -/
inductive Lesart504 where
  /-- OGH RS0045126: bei Anhaltspunkten von Amts wegen, auch außerhalb der Revisionsausführungen. -/
  | vonAmtswegen
  /-- OGH RS0120307: im Rechtsmittelverfahren hängt die amtswegige Prüfung von der Erhebung einer Rechtsrüge ab. -/
  | nurBeiRechtsruege
  deriving DecidableEq, Repr

/-- Wird das anzuwendende (ausländische) Recht im Revisionsverfahren von Amts wegen geprüft? Je nach Lesart (`none`: keine gewählt, Ergebnis `offen`): `vonAmtswegen` gibt `besteht`, wenn Anhaltspunkte vorliegen, sonst ‚nicht geregelt‘; `nurBeiRechtsruege` gibt ‚nicht geregelt‘ mit Rüge (die Rüge ist notwendig, nicht hinreichend) und `ausgeschlossen` ohne Rüge.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 504 Abs 1. -/
def anzuwendendesRechtVonAmtswegen (lesart : Option Lesart504) (anhaltspunkteFuerAuslandsrecht rechtsruegeErhoben : Bool) : Ausgang :=
  match lesart with
  | none => .offen
  | some .vonAmtswegen => if anhaltspunkteFuerAuslandsrecht then .besteht else .nichtGeregelt
  | some .nurBeiRechtsruege => if rechtsruegeErhoben then .nichtGeregelt else .ausgeschlossen

/-! ## Sätze -/

/-- Grenzfälle: Die Bagatellgrenze beträgt bei Entscheidung erster Instanz am 31. 12. 2026 genau 2 700 Euro (270 000 Cent) und ab dem 1. 1. 2027 3 500 Euro; bei einem Streitgegenstand von genau 2 700 Euro ist die Tatsachenrüge ausgeschlossen, bei 2 700,01 Euro nicht (aber bei Entscheidung ab 2027 erst ab 3 500,01 Euro). -/
theorem bagatelle501_beispiele :
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270000 .nein .uebrige = .ausgeschlossen ∧
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270001 .nein .uebrige = .nichtGeregelt ∧
    berufungsgrundNach501 ⟨2027, 1, 1⟩ 350000 .nein .uebrige = .ausgeschlossen ∧
    berufungsgrundNach501 ⟨2027, 1, 1⟩ 350001 .nein .uebrige = .nichtGeregelt ∧
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270000 .nein .nichtigkeit = .nichtGeregelt ∧
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270000 .nein .unrichtigeRechtlicheBeurteilung = .nichtGeregelt ∧
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270000 .ja .uebrige = .nichtGeregelt ∧
    berufungsgrundNach501 ⟨2026, 12, 31⟩ 270000 .offen .uebrige = .offen := by decide

theorem bagatelle_grenze_datum :
    grenzeBagatelle ⟨2026, 12, 31⟩ = 270000 ∧ grenzeBagatelle ⟨2027, 1, 1⟩ = 350000 := by decide

/-- § 473a gilt im Bagatellfall nicht; bei Ausnahmestreitigkeit oder über der Grenze sagt § 501 dazu nichts. -/
theorem neuerung473a_beispiele :
    neuerungenNach473aAnwendbar ⟨2026, 12, 31⟩ 270000 .nein = .ausgeschlossen ∧
    neuerungenNach473aAnwendbar ⟨2026, 12, 31⟩ 270001 .nein = .nichtGeregelt ∧
    neuerungenNach473aAnwendbar ⟨2026, 12, 31⟩ 270000 .ja = .nichtGeregelt ∧
    neuerungenNach473aAnwendbar ⟨2026, 12, 31⟩ 270000 .offen = .offen := by decide

/-- Die Ausnahme des Abs 2 ist genau die Ausnahme des § 502 Abs 4 und 5: Eine Arbeitsrechtssache (Abs 5 Z 4) nimmt die Bagatellgrenze aus, eine gewöhnliche Streitigkeit nicht. -/
theorem ausnahme501_ist_ausnahme502 :
    ausnahmeVonBagatelle { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .ja ∧
    ausnahmeVonBagatelle { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .ja ∧
    ausnahmeVonBagatelle keineAusnahme = .nein ∧
    berufungsgrundNach501 ⟨2026, 12, 1⟩ 100000
      (ausnahmeVonBagatelle { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja }) .uebrige = .nichtGeregelt := by decide

/-- Bewertung durch das Berufungsgericht: Bis zur Grenze gebunden (außer bei offensichtlicher Unterbewertung), darüber sagen die Rechtssätze nichts (‚nicht geregelt‘, nicht ‚frei‘). -/
theorem bewertung501_beispiele :
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270000 .nein = .ausgeschlossen ∧
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270000 .ja = .nichtGeregelt ∧
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270000 .offen = .offen ∧
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270001 .nein = .nichtGeregelt ∧
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270001 .ja = .nichtGeregelt ∧
    abweichendeBewertungDurchBerufungsgericht ⟨2026, 12, 1⟩ 270001 .offen = .nichtGeregelt := by decide

/-- Abs 2: Grenzfälle 5 000 und 5 000,01 Euro, ohne und mit Ausnahmestreitigkeit. -/
theorem revision502_abs2_beispiele :
    revisionUnzulaessigAbs2 500000 keineAusnahme = .ausgeschlossen ∧
    revisionUnzulaessigAbs2 500001 keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs2 0 keineAusnahme = .ausgeschlossen ∧
    revisionUnzulaessigAbs2 500000 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs2 500000 { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs2 500000 { keineAusnahme with z5Streitigkeit549 := .offen } = .offen := by decide

/-- Abs 3: Zwischen 5 000 und 30 000 Euro ist die Revision bei Ausspruch ‚nicht zulässig‘ jedenfalls ausgeschlossen, außer bei Abänderung nach § 508 Abs 3, bei fehlendem Ausspruch oder in Ausnahmestreitigkeiten. -/
theorem revision502_abs3_beispiele :
    revisionUnzulaessigAbs3 500001 true false keineAusnahme = .ausgeschlossen ∧
    revisionUnzulaessigAbs3 3000000 true false keineAusnahme = .ausgeschlossen ∧
    revisionUnzulaessigAbs3 3000001 true false keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs3 500000 true false keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs3 1000000 false false keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs3 1000000 true true keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs3 1000000 true false { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs3 1000000 true false { keineAusnahme with z1FamilienrechtlichZ2aZ2b := .offen } = .offen := by decide

/-- Abs 4: In familienrechtlichen Streitigkeiten nach § 49 Abs 2 Z 1 und 2 JN gilt die Grenze von 30 000 Euro ohne untere Schranke; die Abs 2 und 3 gelten nicht. -/
theorem revision502_abs4_beispiele :
    revisionUnzulaessigAbs4 100 true false { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .ausgeschlossen ∧
    revisionUnzulaessigAbs4 3000000 true false { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .ausgeschlossen ∧
    revisionUnzulaessigAbs4 3000001 true false { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs4 100 true true { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs4 100 false false { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs4 100 true false keineAusnahme = .nichtGeregelt ∧
    revisionUnzulaessigAbs4 100 true false { keineAusnahme with familienrechtlichZ1Z2 := .offen } = .offen ∧
    revision502 ⟨100, true, false, { keineAusnahme with familienrechtlichZ1Z2 := .ja }, .ja, .ja⟩ = .ausgeschlossen := by decide

/-- Abs 5: Jede der Ziffern 1 bis 6 nimmt aus; Z 2 verlangt beide Voraussetzungen. -/
theorem revision502_abs5_beispiele :
    ausnahmeAbs5 keineAusnahme = .nein ∧
    ausnahmeAbs5 { keineAusnahme with z1FamilienrechtlichZ2aZ2b := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z2StreitigkeitNachJnZ5 := .ja, z2KuendigungRaeumungOderBestand := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z2StreitigkeitNachJnZ5 := .ja } = .nein ∧
    ausnahmeAbs5 { keineAusnahme with z2KuendigungRaeumungOderBestand := .ja } = .nein ∧
    ausnahmeAbs5 { keineAusnahme with z3VerbandMitAbgetretenemAnspruch := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z5Streitigkeit549 := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z6Behindertengleichstellung := .ja } = .ja ∧
    ausnahmeAbs5 { keineAusnahme with z6Behindertengleichstellung := .offen } = .offen ∧
    ausnahmeAbs5 { keineAusnahme with z2StreitigkeitNachJnZ5 := .ja, z2KuendigungRaeumungOderBestand := .offen } = .offen := by decide

/-- Die Zusammenführung: Feststehend ausgeschlossen schlägt offen, offen schlägt ‚nicht geregelt‘. -/
theorem revision502_beispiele :
    revision502 ⟨400000, false, false, keineAusnahme, .ja, .ja⟩ = .ausgeschlossen ∧
    revision502 ⟨1000000, true, false, keineAusnahme, .ja, .ja⟩ = .ausgeschlossen ∧
    revision502 ⟨1000000, false, false, keineAusnahme, .ja, .ja⟩ = .nichtGeregelt ∧
    revision502 ⟨1000000, false, false, keineAusnahme, .nein, .ja⟩ = .ausgeschlossen ∧
    revision502 ⟨1000000, false, false, keineAusnahme, .ja, .nein⟩ = .ausgeschlossen ∧
    revision502 ⟨1000000, false, false, keineAusnahme, .offen, .ja⟩ = .offen ∧
    revision502 ⟨400000, false, false, keineAusnahme, .offen, .offen⟩ = .ausgeschlossen ∧
    revision502 ⟨400000, false, false, { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja }, .ja, .ja⟩ = .nichtGeregelt ∧
    revision502 ⟨4000000, true, false, { keineAusnahme with z3VerbandMitAbgetretenemAnspruch := .ja }, .ja, .ja⟩ = .nichtGeregelt := by decide

/-- Abgleich mit `Verfahrensgang.revisionJedenfallsUnzulaessig` (ohne Ausnahme): Abs 2 oder Abs 3 liefern genau dann `ausgeschlossen`, wenn die dortige Bool-Funktion `true` ist. -/
theorem revision_wie_verfahrensgang (g : Nat) (z : Bool) :
    (revisionUnzulaessigAbs2 g keineAusnahme = .ausgeschlossen ∨ revisionUnzulaessigAbs3 g z false keineAusnahme = .ausgeschlossen) ↔
      revisionJedenfallsUnzulaessig g z false = true := by
  have hk : ausschlussWenn (Wertung.nicht (keineWertgrenzen keineAusnahme)) = .ausgeschlossen := by decide
  unfold revisionUnzulaessigAbs2 revisionUnzulaessigAbs3 revisionJedenfallsUnzulaessig grenzeRevisionZulassung grenzeRevision
  rw [hk]
  by_cases h1 : g ≤ 500000
  · simp [h1]
  · have h1' : 500000 < g := by omega
    by_cases h2 : g ≤ 3000000 <;> cases z <;> simp [h1, h1', h2]

/-- Abs 1: Fehlt die Rechtsfrage oder ihre erhebliche Bedeutung, ist die Revision nach Abs 1 ausgeschlossen; sind beide gegeben, folgt allein daraus nichts; ein offener Teil bleibt offen, wenn der andere nicht schon fehlt. -/
theorem rechtsfrage502_beispiele :
    revisionNachAbs1 .ja .ja = .nichtGeregelt ∧ revisionNachAbs1 .nein .ja = .ausgeschlossen ∧
    revisionNachAbs1 .ja .nein = .ausgeschlossen ∧ revisionNachAbs1 .offen .ja = .offen ∧
    revisionNachAbs1 .offen .nein = .ausgeschlossen ∧ revisionNachAbs1 .nein .offen = .ausgeschlossen := by decide

theorem theorie502_beispiele :
    theoretischeFrageKeineErheblicheRechtsfrage .ja = .ausgeschlossen ∧
    theoretischeFrageKeineErheblicheRechtsfrage .nein = .nichtGeregelt ∧
    theoretischeFrageKeineErheblicheRechtsfrage .offen = .offen := by decide

/-- Die Lesarten zu ‚etwa weil‘ unterscheiden sich: Genügt ein Beispiel (`ja`), liefert jedes der drei Beispiele die erhebliche Bedeutung (`ja`), und `revisionNachAbs1` sagt bei vorliegender Rechtsfrage ‚nicht geregelt‘ (es folgt nur nichts Ausschließendes); genügt es nicht (`nein`) oder ist das offen, bleibt die Bedeutung `offen` und damit auch der Ausgang `offen`. Ohne Beispiel bleibt die Bedeutung in jeder Lesart `offen`, nie `nein`. -/
theorem beispielsgrund_beispiele :
    beispielsgrundFuerBedeutung .ja .nein .nein .ja = .ja ∧ beispielsgrundFuerBedeutung .nein .ja .nein .ja = .ja ∧
    beispielsgrundFuerBedeutung .nein .nein .ja .ja = .ja ∧ beispielsgrundFuerBedeutung .ja .nein .nein .nein = .offen ∧
    beispielsgrundFuerBedeutung .ja .nein .nein .offen = .offen ∧ beispielsgrundFuerBedeutung .nein .nein .nein .ja = .offen ∧
    beispielsgrundFuerBedeutung .offen .nein .nein .ja = .offen ∧
    revisionNachAbs1 .ja (beispielsgrundFuerBedeutung .ja .nein .nein .ja) = .nichtGeregelt ∧
    revisionNachAbs1 .ja (beispielsgrundFuerBedeutung .ja .nein .nein .nein) = .offen ∧
    revisionNachAbs1 .nein (beispielsgrundFuerBedeutung .ja .nein .nein .ja) = .ausgeschlossen := by decide

/-- Die Bausteine: ‚Nur wenn‘ ist der Ausschluss der Verneinung. -/
theorem notwendig_ist_ausschluss_der_verneinung (w : Wertung) :
    notwendigeBedingung w = ausschlussWenn (Wertung.nicht w) := by
  cases w <;> rfl

theorem kombiniere_beispiele :
    kombiniere .ausgeschlossen .offen = .ausgeschlossen ∧ kombiniere .offen .nichtGeregelt = .offen ∧
    kombiniere .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧ kombiniere .offen .ausgeschlossen = .ausgeschlossen := by decide

theorem gruende503_beispiele :
    revisionAusGrundBegehrbar ⟨keinGrund, .nein, .nein, .nein⟩ = .ausgeschlossen ∧
    revisionAusGrundBegehrbar ⟨keinGrund, .ja, .nein, .nein⟩ = .nichtGeregelt ∧
    revisionAusGrundBegehrbar ⟨keinGrund, .nein, .ja, .nein⟩ = .nichtGeregelt ∧
    revisionAusGrundBegehrbar ⟨keinGrund, .nein, .nein, .ja⟩ = .nichtGeregelt ∧
    revisionAusGrundBegehrbar ⟨{ keinGrund with z6RechtswegFehlt := .ja }, .nein, .nein, .nein⟩ = .nichtGeregelt ∧
    revisionAusGrundBegehrbar ⟨keinGrund, .offen, .nein, .nein⟩ = .offen ∧
    revisionAusGrundBegehrbar ⟨keinGrund, .offen, .nein, .ja⟩ = .nichtGeregelt := by decide

/-- ‚Nur aus einem der folgenden Gründe‘ ist eine notwendige, keine hinreichende Bedingung: Fehlt jeder Grund, ist das Begehren ausgeschlossen (feststehend schlägt offen); liegt ein Grund vor, folgt daraus nie `besteht`, sondern höchstens ‚nicht geregelt‘ (die Zulässigkeit hängt zusätzlich an § 502 und den §§ 505 ff). -/
theorem gruende503_notwendige_bedingung (g : Gruende503) :
    revisionAusGrundBegehrbar g ≠ .besteht ∧
    (grundVorliegt503 g = .nein → revisionAusGrundBegehrbar g = .ausgeschlossen) ∧
    (grundVorliegt503 g = .ja → revisionAusGrundBegehrbar g = .nichtGeregelt) := by
  unfold revisionAusGrundBegehrbar
  cases h : grundVorliegt503 g <;> simp [notwendigeBedingung]

theorem mangel503_beispiele :
    feststellungsgrundlageMangelhaft .nein = .ausgeschlossen ∧ feststellungsgrundlageMangelhaft .ja = .nichtGeregelt ∧
    feststellungsgrundlageMangelhaft .offen = .offen := by decide

/-- Die Lesarten zu RS0043573 (Entscheidungen von 1954 und 1955) gehen ohne Rüge in der Berufung verschieden aus: gilt der Rechtssatz noch (`ja`), ist das Nachtragen ausgeschlossen, sonst nicht geregelt, unentschieden offen; mit Rüge ist in jeder Lesart nichts geregelt. -/
theorem rechtsruege_beispiele :
    rechtsruegeNachtragbar false .ja = .ausgeschlossen ∧ rechtsruegeNachtragbar false .nein = .nichtGeregelt ∧
    rechtsruegeNachtragbar false .offen = .offen ∧ rechtsruegeNachtragbar true .ja = .nichtGeregelt ∧
    rechtsruegeNachtragbar true .nein = .nichtGeregelt ∧ rechtsruegeNachtragbar true .offen = .nichtGeregelt := by decide

theorem ueberpruefung504_beispiele :
    ueberpruefbar504 true false = .besteht ∧ ueberpruefbar504 true true = .besteht ∧
    ueberpruefbar504 false false = .ausgeschlossen ∧ ueberpruefbar504 false true = .offen := by decide

theorem neuerung504_beispiele :
    neuesTatsachenvorbringen504 .nein .nein = .ausgeschlossen ∧ neuesTatsachenvorbringen504 .ja .nein = .nichtGeregelt ∧
    neuesTatsachenvorbringen504 .nein .ja = .nichtGeregelt ∧ neuesTatsachenvorbringen504 .offen .nein = .offen ∧
    neuesTatsachenvorbringen504 .offen .ja = .nichtGeregelt := by decide

theorem neueTatsachen_beispiele :
    neueTatsachenFuerGrund504 .nichtigkeit = .nichtGeregelt ∧ neueTatsachenFuerGrund504 .verfahrensmangel = .nichtGeregelt ∧
    neueTatsachenFuerGrund504 .aktenwidrigkeit = .ausgeschlossen ∧ neueTatsachenFuerGrund504 .rechtlicheBeurteilung = .ausgeschlossen := by decide

/-- Die Lesarten zu RS0016473 und RS0042025 (Entscheidungen von 1959 bis 1982) unterscheiden sich in beiden ausdrücklichen Fällen: gilt der Rechtssatz noch (`ja`), ist die neue Argumentation bei Tatsachen aus erster Instanz `besteht`, ohne sie `ausgeschlossen`; gilt er nicht (`nein`), ist nichts geregelt; unentschieden bleibt es offen. Bei einer hindernden Vorschrift ist in jeder Lesart nichts geregelt. -/
theorem neueArgumentation_beispiele :
    neueRechtlicheArgumentation504 true false .ja = .besteht ∧ neueRechtlicheArgumentation504 true false .nein = .nichtGeregelt ∧
    neueRechtlicheArgumentation504 true false .offen = .offen ∧
    neueRechtlicheArgumentation504 false false .ja = .ausgeschlossen ∧ neueRechtlicheArgumentation504 false false .nein = .nichtGeregelt ∧
    neueRechtlicheArgumentation504 false false .offen = .offen ∧
    neueRechtlicheArgumentation504 false true .ja = .ausgeschlossen ∧
    neueRechtlicheArgumentation504 true true .ja = .nichtGeregelt ∧ neueRechtlicheArgumentation504 true true .nein = .nichtGeregelt ∧
    neueRechtlicheArgumentation504 true true .offen = .nichtGeregelt := by decide

/-- Die beiden Lesarten zum anzuwendenden Recht gehen bei Anhaltspunkten ohne Rechtsrüge verschieden aus; ohne gewählte Lesart bleibt es offen. -/
theorem lesarten_kollisionsrecht :
    anzuwendendesRechtVonAmtswegen (some .vonAmtswegen) true false = .besteht ∧
    anzuwendendesRechtVonAmtswegen (some .nurBeiRechtsruege) true false = .ausgeschlossen ∧
    anzuwendendesRechtVonAmtswegen (some .nurBeiRechtsruege) true true = .nichtGeregelt ∧
    anzuwendendesRechtVonAmtswegen (some .vonAmtswegen) false false = .nichtGeregelt ∧
    anzuwendendesRechtVonAmtswegen none true false = .offen := by decide

/-- Abs 4 gilt nur für die familienrechtlichen Streitigkeiten (nicht für die des Abs 5): Bei einer Arbeitsrechtssache allein ist nichts geregelt, bei einer familienrechtlichen Streitigkeit ausgeschlossen. -/
theorem abs4_gegen_abs5_beispiele :
    revisionUnzulaessigAbs4 1000000 true false { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } = .nichtGeregelt ∧
    revisionUnzulaessigAbs4 1000000 true false { keineAusnahme with familienrechtlichZ1Z2 := .ja } = .ausgeschlossen := by decide

end AustrianLawLean.ZPO.Revisionszulaessigkeit502
