import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.ZPO.Wiedereroeffnung194
import AustrianLawLean.ZPO.BeweisaufnahmeAkten286

/-!
# Unzulässigkeit und Verweigerung des Zeugnisses (§§ 320, 322 bis 326 ZPO)

Das Modul erfasst, wer als Zeuge nicht vernommen werden darf (§ 320), in welchen Fällen eine Weigerung wegen eines vermögensrechtlichen Nachteils nicht berechtigt ist (§ 322), wie die Gründe der Weigerung anzugeben sind (§ 323), wer über ihre Rechtmäßigkeit entscheidet (§ 324), die Zwangsmittel (§ 325) und die Folgen ungerechtfertigter Weigerung (§ 326). § 321 (Aussageverweigerung) ist im Rechtsstand schon über `RAO/Verschwiegenheit` erfasst und steht nicht im Paket. Wo der Text einen unbestimmten Begriff nennt (Unfähigkeit, Geheimhaltungspflicht, thunlich, mutwillig), steht eine **Wertung** mit offenem Ausgang; wo er schweigt, antwortet das Modell `nichtGeregelt`. Die Haft (Abs 1 Satz 2 des § 325) ist eine Höchstdauer, kein Fristende, und wird in Tagen gerechnet.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 320 (`NOR40271318`), § 322 (`NOR12020458`), § 323 (`NOR12020459`), § 324 (`NOR12020460`), § 325 (`NOR12020461`), § 326 (`NOR12020462`).

Zitate:
* **§ 320 ZPO:**
  * § 320 Satz 1: „Als Zeugen dürfen nicht vernommen werden:“
  * § 320 Z 1: „Personen, welche zur Mittheilung ihrer Wahrnehmungen unfähig sind, oder welche zur Zeit, auf welche sich ihre Aussage beziehen soll, zur Wahrnehmung der zu beweisenden Thatsache unfähig waren;“
  * § 320 Z 2: „Geistliche in Ansehung dessen, was ihnen in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut wurde;“
  * § 320 Z 3: „Beamte über Umstände, hinsichtlich derer sie einer gesetzlichen Verpflichtung zur Geheimhaltung unterliegen, soweit sie nicht davon entbunden wurden;“
  * § 320 Z 4: „eingetragene Mediatoren nach dem Zivilrechts-Mediations-Gesetz, BGBl. I Nr. 29/2003, in Ansehung dessen, was ihnen im Rahmen der Mediation anvertraut oder sonst bekannt wurde.“
* **§ 322 ZPO:**
  * § 322 Satz 1: „Über Errichtung und Inhalt von Rechtsgeschäften, bei welchen der Zeuge als Urkundsperson beigezogen worden ist, über Thatsachen, welche die durch das Ehe- oder Familienverhältnis bedingten Vermögensangelegenheiten betreffen, über Geburten, Verheiratungen oder Sterbefälle der im §.“
  * § 322 Satz 2: „321, Z 1, bezeichneten Angehörigen, endlich über Handlungen, welche der Zeuge in Betreff des streitigen Rechtsverhältnisses als Rechtsvorgänger oder Vertreter einer der Parteien vorgenommen hat, darf das Zeugnis wegen eines zu besorgenden vermögensrechtlichen Nachtheiles nicht verweigert werden.“
* **§ 323 ZPO:**
  * § 323 Abs 1: „Ein Zeuge, welcher die Aussage ganz oder über einzelne Fragen verweigern will, hat die Gründe der Weigerung mündlich oder schriftlich vor der zu seiner Vernehmung bestimmten Tagsatzung oder bei dieser Tagsatzung selbst anzugeben, und wenn ein Widerspruch erfolgt, glaubhaft zu machen.“
  * § 323 Abs 2: „Im ersteren Falle ist ein solches Vorbringen des Zeugen den Parteien, soweit thunlich, noch vor der zur Vernehmung bestimmten Tagsatzung bekannt zu geben.“
* **§ 324 ZPO:**
  * § 324 Abs 1 Satz 1: „Über die Rechtmäßigkeit der Weigerung hat, wenn die Weigerung vor dem erkennenden Gerichte vorgebracht wurde, dieses selbst, sonst aber der beauftragte oder ersuchte Richter, vor welchem die Weigerung erfolgte, mittels Beschluss zu entscheiden.“
  * § 324 Abs 1 Satz 2: „Vor der Entscheidung kann das Gericht die Parteien hören.“
  * § 324 Abs 2 Satz 1: „Bei etwaigen Verhandlungen über die Rechtmäßigkeit der Weigerung braucht sich der Zeuge nicht durch einen Rechtsanwalt vertreten zu lassen.“
  * § 324 Abs 2 Satz 2: „Hat er seine Weigerung schriftlich oder zu gerichtlichem Protokoll erklärt, so ist sein Vorbringen bei der Entscheidung auch dann zu berücksichtigen, wenn er bei der zu seiner Einvernehmung anberaumten Tagsatzung nicht erscheint.“
* **§ 325 ZPO:**
  * § 325 Abs 1 Satz 1: „Wird das Zeugnis ohne Angabe von Gründen verweigert oder beharrt der Zeuge auf seiner Weigerung auch, nachdem dieselbe als nicht gerechtfertigt erkannt worden ist, oder wird die Ableistung des geforderten Zeugeneides verweigert, so kann der Zeuge auf dem Wege der zur Erzwingung einer Handlung zulässigen Execution von amtswegen durch Geldstrafen oder durch Haft zur Aussage verhalten werden.“
  * § 325 Abs 1 Satz 2: „Die Haft darf nicht über den Zeitpunkt der Beendigung des Processes in der Instanz verlängert werden und in keinem Falle die Dauer von sechs Wochen überschreiten.“
  * § 325 Abs 2 Satz 1: „Die Entscheidung, dass gegen den Zeugen mit der Execution vorzugehen sei, sowie die Anordnung der einzelnen Zwangsmittel steht dem erkennenden Gerichte, wenn aber die Vernehmung durch einen ersuchten Richter geschehen soll, diesem zu.“
  * § 325 Abs 2 Satz 2: „Vor der Beschlussfassung ist der Zeuge zu hören.“
* **§ 326 ZPO:**
  * § 326 Abs 1 Satz 1: „Die Beschlussfassung darüber, ob und in welcher Weise der Fortgang des Verfahrens in der Hauptsache durch die ungerechtfertigte Weigerung der Aussage, der Ableistung des Zeugeneides oder durch die deshalb wider den Zeugen eingeleiteten Zwangsmaßregeln beeinflusst werde, steht dem erkennenden Gerichte zu.“
  * § 326 Abs 1 Satz 2: „Der beauftragte oder ersuchte Richter hat deshalb das Processgericht von diesen Vorfällen jederzeit ohne Aufschub in Kenntnis zu setzen.“
  * § 326 Abs 1 Satz 3: „Die Entscheidung des erkennenden Gerichtes kann ohne vorgängige mündliche Verhandlung erfolgen.“
  * § 326 Abs 2: „In allen Fällen ungerechtfertigter Weigerung haftet der Zeuge beiden Parteien für den ihnen durch die Vereitlung oder Verzögerung der Beweisführung verursachten Schaden; er ist insbesondere auch zum Ersatze aller durch seine Weigerung verursachten Kosten verpflichtet.“
  * § 326 Abs 3 Satz 1: „Wenn die Weigerung des Zeugen eine muthwillige war, ist gegen den Zeugen überdies eine Muthwillensstrafe zu verhängen.“
  * § 326 Abs 3 Satz 2: „Die Beschlussfassung über die Pflicht zum Kostenersatz steht dem erkennenden Gerichte zu; zur Verhängung von Muthwillensstrafen ist auch der beauftragte oder ersuchte Richter berechtigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 320 (19 Treffer, 9 nicht abgefragt), § 322 (1), § 323 (2), § 324 (5), § 325 (2), § 326 (4). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 320, OGH **RS0122811** (`ECLI:AT:OGH0002:2004:RS0122811`, 4Ob228/04i; 2004-12-21): »Die Verschwiegenheitspflichten schützen in aller Regel denjenigen, dessen Umstände (Informationen) vertraulich bleiben sollen. Daher ist regelmäßig eine Entbindung von der Verschwiegenheitspflicht möglich und wirksam. Wo außer den Interessen des Betroffenen auch noch andere Rechtsgüter geschützt sind, ist eine Entbindung nicht vorgesehen, wie etwa bei der vom § 320 Z 2 ZPO geregelten Verschwiegenheitspflicht Geistlicher, die aus diesem Grund auch Zeugnisunfähigkeit begründet.« Einordnung: Entbindung von der Verschwiegenheit ist möglich, wo die Pflicht den Betroffenen schützt; bei Geistlichen (Z 2) gibt es sie nicht, die Zeugnisunfähigkeit besteht fort; modelliert in `zeugnisverbotZ2` ohne Entbindungsfeld, in `zeugnisverbotZ3` mit Wertung `vonPflichtEntbunden` (die Wortlaut-Entbindung der Z 3).
* § 320, OGH **RS0040555** (`ECLI:AT:OGH0002:1962:RS0040555`, 5Ob36/62; 5Ob79/70; 1Ob217/73; 4Ob593/80; 4Ob543/82; 4Ob196/11v; 2012-02-28): »Ob eine Geisteskrankheit von der Vernehmung als Zeuge oder als Partei ausschließt, ist Sache der richterlichen Beweiswürdigung.« Einordnung: Ob eine Geisteskrankheit von der Vernehmung ausschließt, ist Sache der Beweiswürdigung (der Rechtssatz betrifft nur die Geisteskrankheit); das Modell führt die Unfähigkeiten der Z 1 als Wertungen, weil der Wortlaut unbestimmte Begriffe nennt, nicht aus diesem Rechtssatz allein (`zeugnisverbotZ1`).
* § 320, OGH **RS0040539** (`ECLI:AT:OGH0002:1972:RS0040539`, 1Ob93/72; 7Ob233/07a; 2007-11-28): »Die Bestimmung des § 349 Abs 1 ZPO, dass gegen die Entscheidung über die Rechtmäßigkeit der Weigerung einer Aussage ein abgesondertes Rechtsmittel nicht stattfindet, gilt nur für Fälle der Verweigerung des Zeugnisses (§ 321 ZPO), nicht aber für Fälle der Unzulässigkeit des Zeugnisses (§ 320 ZPO). Beschlüsse, die Fälle des § 320 ZPO betreffen, sind auch abgesondert anfechtbar.« Einordnung: Der Rechtsmittelausschluss des § 349 Abs 1 gilt nur für die Verweigerung des Zeugnisses (§ 321), nicht für die Unzulässigkeit (§ 320); modelliert in `ZeugenRechtsmittel345.abgesondertesRechtsmittel349` (Fall `unzulaessigkeit320`); dieselbe Entscheidung ist auch zu §§ 324 und 349 abgefragt.
* § 320, OGH **RS0115756** (`ECLI:AT:OGH0002:2001:RS0115756`, 1Ob151/01i; 2001-09-25): »Entgegen F. Graf, der unter anderem das Beratungsgeheimnis bewusst ausklammert, ist beim hypothetischen Nachvollzug gerichtlicher Ermessensentscheidungen die Vernehmung der im Vorprozess zuständigen Richter, jedenfalls dann, wenn Senate entschieden, als Eingriff in das Beratungsgeheimnis, von dem sie von ihren Vorgesetzten nicht entbunden werden können, in analoger Anwendung des § 320 Z 3 ZPO nicht zulässig. Es handelt sich dabei um ein von Amts wegen zu beachtendes Beweisaufnahmeverbot.« Einordnung: Die Vernehmung der im Vorprozess zuständigen Richter ist wegen des Beratungsgeheimnisses in analoger Anwendung von Z 3 unzulässig, ein von Amts wegen zu beachtendes Beweisaufnahmeverbot; **Analogie**, nicht modelliert (Z 3 nennt Beamte und gesetzliche Geheimhaltung; ob das Beratungsgeheimnis darunter fällt, ist eine Wertung der Eingabe `gesetzlicheGeheimhaltungspflicht`).
* § 320, OGH **RS0040525** (`ECLI:AT:OGH0002:1987:RS0040525`, 13Os126/87; 14Os114/91; 1991-10-29): »Die Parteien haben kein subjektives öffentliches Recht, daß Beamte vom Amtsgeheimnis entbunden werden. VfGH vom 18.06.1956, B 232/55« Einordnung: Die Parteien haben kein subjektives öffentliches Recht darauf, dass Beamte vom Amtsgeheimnis entbunden werden; die Entbindung ist Eingabe (Wertung), das Modell leitet sie nicht ab.
* § 320, gelesen, nicht verwertet: RS0008879 (Verfasser eines Gesetzentwurfs nicht über die Absicht des Gesetzgebers vernehmbar: Frage des Beweisthemas, nicht der Zeugnisunfähigkeit nach den Ziffern 1 bis 4), RS0040531 (Zeugenbeweis untauglich, wenn die Wahrnehmung noch durch Urkunden oder Augenschein möglich ist: Tauglichkeit des Beweismittels), RS0040535 (Zeuge bekundet Tatsachen, keine Bewertungsprobleme: Abgrenzung zum Sachverständigen, dort in `Sachverstaendige351`), RWZ0000061 (LG: Unmündiger nicht zeugnisfähig, wenn er die Tragweite der Aussage nicht erkennt: Einzelfall zu Z 1, Instanzentscheidung), RW0000259 (OLG: Abgeordnetenimmunität steht Ladung und Ordnungsstrafe nach § 333 nicht entgegen: Frage der Immunität, nicht der Normen dieses Moduls).
* § 322, OGH **RS0130444** (`ECLI:AT:OGH0002:2015:RS0130444`, 8Ob23/15p; 2015-09-29): »Der Begriff der "Handlungen" iSd § 322 ZPO ist eng auszulegen. Allerdings sind die Beweggründe und Motive, die den Zeugen zu bestimmten Handlungen veranlasst haben und die für das richtige Verständnis der äußeren Umstände erforderlich scheinen, untrennbar mit diesen Handlungen verbunden, sodass die Beantwortung von darauf gerichteten und zulässigen Fragen unter den Voraussetzungen des § 322 ZPO nicht verweigert werden darf.« Einordnung: Der Begriff „Handlungen“ ist eng auszulegen, die mit ihnen untrennbar verbundenen, für das Verständnis erforderlichen Beweggründe zählen aber dazu; modelliert in `Gegenstand.beweggrundZurHandlung` (Wertung der Erforderlichkeit).
* § 323, OGH **RS0108824** (`ECLI:AT:OGH0002:1997:RS0108824`, 1Ob310/97p; 6Ob252/08i; 2009-01-15): »Gründe, die eine Aussageverweigerung rechtfertigen können, sind nicht von Amts wegen wahrzunehmen. Es ist allein Sache des Zeugen, Gründe für eine Aussageverweigerung vorzubringen.« Einordnung: Gründe für eine Aussageverweigerung sind nicht von Amts wegen wahrzunehmen, es ist allein Sache des Zeugen, sie vorzubringen; modelliert in `vonAmtswegenWahrzunehmen` (Gründe der Verweigerung nach § 321, nicht die Zeugnisunfähigkeit des § 320).
* § 323, OGH **RS0037160** (`ECLI:AT:OGH0002:1957:RS0037160`, 1Ob91/57; 1Ob184/64; 1Ob58/65; 1Ob4/73; 7Ob139/74; 1Ob739/79; 4Ob46/84; 8Ob214/97x; 1Ob270/98g; 9Ob154/03t; 6Ob138/10b; 6Ob155/19s; 9ObA63/23i; 2023-09-27): »Eine Partei kann sich auf eine Verletzung der Vorschriften der §§ 321, 323 und 324 ZPO nur berufen, wenn sie den Vorgang im Sinne des § 196 ZPO gerügt hat.« Einordnung: Auf eine Verletzung der §§ 321, 323 und 324 kann sich eine Partei nur berufen, wenn sie den Vorgang im Sinne des § 196 gerügt hat; modelliert in `Wiedereroeffnung194.berufungAufVerletzung321bis324`, hier nicht wiederholt (auch zu § 324 abgefragt).
* § 324, OGH **RS0040565** (`ECLI:AT:OGH0002:1966:RS0040565`, 5Ob194/66; 6Ob685/79; 5Ob584/80; 1Ob8/94 (1Ob9/94); 2Ob61/13d; 8Ob23/15p; 1Ob231/22k; 2022-12-20): »Wird die Entscheidung, die Aussagenverweigerung des Zeugen sei ungerechtfertigt, zusammen mit der Entscheidung der Verlängerung einer Geldstrafe (§ 325 Abs 1 ZPO) mit Rekurs bekämpft, so ist dieses Rechtsmittel gegen die erstere Entscheidung zulässig, weil die Entscheidung über die Geldstrafe eine nächstfolgende anfechtbare Entscheidung darstellt (§ 515 ZPO).« Einordnung: Wird die Entscheidung, die Weigerung sei ungerechtfertigt, zusammen mit der Entscheidung über die Verlängerung einer Geldstrafe bekämpft, ist der Rekurs zulässig; Rechtsmittelfrage, modelliert in `ZeugenRechtsmittel345.abgesondertesRechtsmittel349` (Fall `unrechtmaessigerklaerungMitGeldstrafe`); auch zu §§ 325 und 349 abgefragt.
* § 324, gelesen, nicht verwertet: RS0037369 (Nimmt eine Partei die Entschlagung ohne Rüge hin, ist die Wiederaufnahme ausgeschlossen: Wiederaufnahme, nicht modelliert), RS0040541 (Beschluss, dass ein aussagebereiter Zeuge wegen Verschwiegenheitspflicht nicht vernommen werden darf, nicht abgesondert anfechtbar: modelliert beim § 349, `ZeugenRechtsmittel345`).
* § 325, OGH **RS0040572** (`ECLI:AT:OGH0002:1985:RS0040572`, 6Ob656/83 (6Ob657/83; 6Ob658/83); 1Ob270/98g; 2Ob273/01p; 3Ob189/17s; 10Ob18/26h; 2026-04-21): »Den Parteien des Rechtsstreites steht keinerlei unmittelbare Einflußnahme darauf zu, ob und welche im § 325 ZPO zur Durchsetzung der Aussagepflicht vorgesehenen Mittel das Gericht anwendet. Das Gericht wendet die Zwangsmittel - im Interesse der Aufrechterhaltung staatlicher Autorität - von Amts wegen nach seinem pflichtgemäßen Ermessen an. Eine von den Prozeßparteien dabei als Fehler des Gerichtes gewertete Unterlassung könnte höchstens als Verfahrensmangel bei der Anfechtung der Sachentscheidung geltend gemacht werden.« Einordnung: Die Parteien haben keine unmittelbare Einflussnahme darauf, ob und welche Zwangsmittel das Gericht anwendet; es wendet sie von Amts wegen nach pflichtgemäßem Ermessen an; das Modell kennt keinen Parteiantrag (`zwangsmittelVonAmtswegen`: Fälle des Abs 1 Satz 1 ohne Antragsfeld).
* § 326, OGH **RS0040576** (`ECLI:AT:OGH0002:1987:RS0040576`, 9ObA7/87; 1987-05-20): »Die Kostenersatzpflicht nach § 326 Abs 2 ZPO setzt nicht die Verhängung einer Beugestrafe voraus, sondern greift schon dann Platz, wenn durch die ungerechtfertigte Verweigerung eine Verzögerung eintritt und zusätzliche Kosten verursacht werden.« Einordnung: Die Kostenersatzpflicht nach Abs 2 setzt keine Beugestrafe voraus; modelliert in `kostenersatzpflicht` (Beugestrafe ohne Wirkung, Satz `beugestrafe_unerheblich_fuer_kostenersatz`).
* § 326, OGH **RS0040574** (`ECLI:AT:OGH0002:1987:RS0040574`, 9ObA7/87; 1987-05-20): »Das Wort "überdies" in § 326 Abs 3 ZPO ist nur dahin auszulegen, daß eine Mutwillensstrafe auch unabhängig von einer Beugestrafe verhängt werden kann und nicht nur gemeinsam mit dieser.« Einordnung: „überdies“ in Abs 3 heißt, dass die Mutwillensstrafe auch unabhängig von einer Beugestrafe verhängt werden kann; modelliert in `mutwillensstrafe326` (Satz `beugestrafe_unerheblich_fuer_mutwillensstrafe`).
* § 326, OGH **RS0038794** (`ECLI:AT:OGH0002:1981:RS0038794`, 5Ob680/81; 9Ob104/00k; 6Ob238/12m; 4Ob197/13v; 2014-02-27): »Die die Erscheinenspflicht und Aussagepflicht der Zeugen normierenden Vorschriften des zivilgerichtlichen und strafgerichtlichen Verfahrens sowie der Verfahren vor den Verwaltungsbehörden sind, wenn und insoweit es in diesen Verfahren (auch) um die Feststellung und Durchsetzung der Rechte einzelner geht, Schutzgesetze im Sinne des § 1311 ABGB. Daher zivilrechtlicher Haftung eines Zeugen, der in einem derartigen Verfahren ungerechtfertigt sein Erscheinen oder die Aussage verweigert, für den dadurch schuldhaft verursachten Schaden.« Einordnung: Die Vorschriften über Erscheinens- und Aussagepflicht sind Schutzgesetze im Sinne des § 1311 ABGB; ergänzt die Haftung nach Abs 2 um eine zivilrechtliche Grundlage; nicht modelliert (ABGB-Haftung, anderer Regelungsbereich).
* § 326, gelesen, nicht verwertet: RS0035792 (Revisionsrekurs bei abändernden Beschlüssen über die Pflicht eines Zeugen zur Duldung einer Blutuntersuchung: Rechtsmittelzug in einer Einzelfrage).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beauftragter Richter in § 325 Abs 2 Satz 1:** Der Text nennt nur den „ersuchten“ Richter, nicht den beauftragten (anders als § 324 Abs 1 und § 326 Abs 1 Satz 2). Das Modell antwortet für den beauftragten Richter ‚nicht geregelt‘ (`zustaendigFuerZwangsmittel`).
* **Zuständigkeit für den Kostenersatzbeschluss (§ 326 Abs 3 Satz 2):** Das Gesetz weist ihn dem erkennenden Gericht zu und sagt für die Mutwillensstrafe, dass „auch“ der beauftragte oder ersuchte Richter berechtigt ist; für den Kostenersatz anderer Organe sagt es nichts (`beschlussBerechtigt`: ‚nicht geregelt‘).
* **Beginn und Bestimmtheit der Haftdauer (§ 325 Abs 1 Satz 2):** Der Zeitpunkt der „Beendigung des Processes in der Instanz“ steht beim Anordnen der Haft meist nicht fest; das Modell lässt dann die Zulässigkeit offen (`haftdauerZulaessig`).
* **Z 1 (§ 320):** Ob Unfähigkeit der Mitteilung und der Wahrnehmung im Einzelfall vorliegt, ist ein unbestimmter Begriff; nach OGH RS0040555 ist es für die Geisteskrankheit Beweiswürdigung; das Modell nimmt keine Tatsache an (Wertung je Alternative).

## Befunde

* **Zeugnisverbot (`zeugnisverbot_beispiele`, `feststehend_schlaegt_offen_320`):** Jede der vier Ziffern genügt allein; bei einem Beamten hebt eine feststehende Entbindung das Verbot der Z 3 auf, bei einem Geistlichen (Z 2) gibt es nach dem Wortlaut keine Entbindung. Steht ein Verbot fest, bleibt es auch bei offenen anderen Merkmalen bestehen; fehlen alle Merkmale feststehend, regelt § 320 nichts (‚nicht geregelt‘, nicht ‚zulässig‘).
* **Weigerung wegen Vermögensnachteils (`weigerung_322_beispiele`):** Bei den vier Gegenständen des § 322 darf das Zeugnis wegen eines zu besorgenden vermögensrechtlichen Nachteils nicht verweigert werden; andere Gründe (etwa die Verschwiegenheitspflicht) bleiben unberührt.
* **Zuständigkeiten (`zustaendigkeit_324_beispiele`, `zustaendigkeit_325_beispiele`):** Über die Weigerung entscheidet das Organ, vor dem sie erfolgt; die Zwangsmittel ordnet das erkennende Gericht oder der ersuchte Richter an.
* **Haft (`haft_hoechstdauer_grenzen`):** Höchstens sechs Wochen (42 Tage) und nie über das Ende des Verfahrens in der Instanz; 42 Tage sind zulässig, 43 nicht.
* **Folgen der Weigerung (`beugestrafe_unerheblich_fuer_kostenersatz`, `beugestrafe_unerheblich_fuer_mutwillensstrafe`):** Kostenersatz und Mutwillensstrafe hängen nicht von einer Beugestrafe ab.

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 322 Satz 1“ und „Satz 2“ (und ebenso in § 334 und andere Stellen) beruht auf dem Abkürzungspunkt von „§.“ und zerlegt keinen eigenen Rechtssatz: Beide Teile gehören zu einem Satz und sind gemeinsam zugeordnet.
* Kodierung „Norm schweigt“ wie in `UrkundenVorlageVerweigerung305`: `Ausgang.nichtGeregelt`; ‚besteht‘ heißt bei Verboten: Das Verbot gilt.
* **Lesart ‚steht dem Gericht zu‘ (Zuständigkeit):** Die Zuweisung an ein Organ sagt nicht ausdrücklich, dass andere Organe es nicht dürfen; für sie regelt der Satz nichts (‚nicht geregelt‘), nicht ‚ausgeschlossen‘ (§ 326 Abs 1 Satz 1, § 326 Abs 3 Satz 2, § 325 Abs 2 Satz 1; Satz `zustaendigkeit_326_beispiele`). Ausdrückliche Gebote an ein Organ („muss in jedem Falle“) bleiben ‚ausgeschlossen‘.
* **Lesart ‚kann … wenn‘:** Siehe `ZeugenAusbleiben333` und `ZeugenLadung327`: Voraussetzung erfüllt → Befugnis; Voraussetzung fehlt → nicht geregelt; offen → offen.
* Ob eine Weigerung „ungerechtfertigt“ ist (§ 326 Abs 2 und 3), entscheidet der Beschluss nach § 324; das Modell führt es als Wertung der Eingabe, nicht als Tatsache (`schadenshaftung`, `kostenersatzpflicht`).
* Die RIS-Anmerkung zu § 320 („Zur Entbindung von der Geheimhaltungspflicht siehe § 46 BDG 1979, BGBl. Nr. 333/1979“) verweist für die Entbindung der Beamten auf ein anderes Gesetz; das Modell prüft sie nicht, die Entbindung ist eine Wertung der Eingabe (Z 3).
* Sechs Wochen sind 42 Tage; die Haft ist eine Höchstdauer, keine Frist mit Kalender (kein Fristende).

## Nicht modelliert

* @nicht-modelliert p324/abs1/satz2: Befugnis des Gerichts („kann“), die Parteien vor der Entscheidung zu hören: Ermessen ohne Voraussetzung, Frist oder Ausnahme; keine Rechenregel.

Nicht abgebildet sind außerdem die Verfahrensregeln der Execution (Exekutionsordnung), der Inhalt des Zeugeneides und der Zeugengebühren (andere Gesetze), Beweiswürdigung und Rechtsmittelzug (siehe `ZeugenRechtsmittel345`).

## Mutationstest

`tools/mutiere.py` (`-j 2`): 57 Mutanten, 53 gültig, 46 getötet, 7 überlebt, 4 ungültig. Alle überlebenden Mutanten vertauschen die Operanden von `Wertung.und` oder `Wertung.oder` oder die Argumente einer symmetrischen Funktion; sie sind gleichwertig und daher nicht zu brechen (Sätze `wertung_und_komm` und `wertung_oder_komm` in `BeweisaufnahmeAkten286`). Zwei davon ersetzen `zeugnisverbotZ2` durch `zeugnisverbotZ4` und umgekehrt: beide Funktionen rechnen dieselbe Verknüpfung zweier Tatsachen, der Ersatz ist gleichwertig. Sätze ohne brechenden Mutanten (3 von 11): `weigerung_322_beispiele`, `beugestrafe_unerheblich_fuer_kostenersatz`, `beugestrafe_unerheblich_fuer_mutwillensstrafe`. Ohne gültigen Mutanten des Werkzeugs: `weigerungWegenNachteil`, `grundAngegeben`, `entscheiderUeberWeigerung`, `zwangsmittelVonAmtswegen`, `entscheidetUeberFortgang`, `ohneMuendlicheVerhandlung`, `mutwillensstrafe326`, `beschlussBerechtigt`. Von Hand mutiert (je 1 bis 3 Änderungen, das Modul neu übersetzt, alle getötet): `weigerungWegenNachteil` (Ausgänge für sonstige Gegenstände, andere Gründe, Beweggrund `nein`, vierter Gegenstand) bricht `weigerung_322_beispiele`; `grundAngegeben` mit `spaeter` `besteht` bricht `angabe_323_beispiele`; `entscheiderUeberWeigerung` bricht `zustaendigkeit_324_beispiele`; `zwangsmittelVonAmtswegen` bricht `haft_hoechstdauer_grenzen`; `entscheidetUeberFortgang` und `ohneMuendlicheVerhandlung` und `beschlussBerechtigt` brechen `zustaendigkeit_326_beispiele`; `mutwillensstrafe326` mit `befugnis` bricht `folgen_326_beispiele`, mit Abhängigkeit von der Beugestrafe bricht sie auch `beugestrafe_unerheblich_fuer_mutwillensstrafe`; `kostenersatzpflicht` mit Abhängigkeit von der Beugestrafe bricht `beugestrafe_unerheblich_fuer_kostenersatz`.

Nach den Review-Fixes (17. 12. 2026; `entscheidetUeberFortgang`, `schadenshaftung`, `kostenersatzpflicht`, `-j 2`): 4 Mutanten, 4 gültig, 2 getötet, 2 überlebt. Die Überlebenden vertauschen die Operanden von `Wertung.und` (kommutativ, gleichwertig). Von Hand mutiert (getötet): `entscheidetUeberFortgang` mit `ausgeschlossen` für die Richter bricht `zustaendigkeit_326_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 320, 322, 323, 324, 325, 326 ZPO, OGH RS0122811, RS0040539, RS0130444, RS0040576, RS0040574 | `zeugnisverbot_beispiele`, `feststehend_schlaegt_offen_320`, `beugestrafe_unerheblich_fuer_kostenersatz`, `haft_hoechstdauer_grenzen`

namespace AustrianLawLean.ZPO.ZeugnisVerweigerung320

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zeugnisunfähigkeit (§ 320) -/

/-- **§ 320 Z 1:** Ist die Person unfähig, ihre Wahrnehmungen mitzuteilen, oder war sie zur Zeit, auf die sich ihre Aussage beziehen soll, unfähig, die zu beweisende Tatsache wahrzunehmen? Die beiden Alternativen sind unbestimmte Begriffe und daher Wertungen; `ja`, wenn eine feststeht. (OGH RS0040555 sagt nur zur Geisteskrankheit, ob sie von der Vernehmung ausschließt, sei Sache der Beweiswürdigung; für andere Unfähigkeiten sagt er nichts.)
    * @key p320/z1 -/
def zeugnisverbotZ1 (unfaehigZurMitteilung unfaehigZurWahrnehmung : Wertung) : Wertung :=
  Wertung.oder unfaehigZurMitteilung unfaehigZurWahrnehmung

/-- **§ 320 Z 2:** Ist die Person ein Geistlicher und geht es um das, was ihm in der Beichte oder sonst unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut wurde? Eine Entbindung kennt die Ziffer nicht (OGH RS0122811).
    * @key p320/z2 -/
def zeugnisverbotZ2 (geistlicher anvertrautInBeichteOderUnterSiegel : Bool) : Wertung :=
  Wertung.ofBool (geistlicher && anvertrautInBeichteOderUnterSiegel)

/-- **§ 320 Z 3:** Ist die Person ein Beamter, geht es um Umstände, hinsichtlich derer er einer gesetzlichen Verpflichtung zur Geheimhaltung unterliegt, und wurde er davon nicht entbunden? Die Geheimhaltungspflicht und die Entbindung sind Wertungen (Eingaben); „soweit sie nicht davon entbunden wurden“ ist als Verneinung der Entbindung gelesen.
    * @key p320/z3 -/
def zeugnisverbotZ3 (beamter : Bool) (gesetzlicheGeheimhaltungspflicht vonPflichtEntbunden : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beamter) (Wertung.und gesetzlicheGeheimhaltungspflicht (Wertung.nicht vonPflichtEntbunden))

/-- **§ 320 Z 4:** Ist die Person ein eingetragener Mediator nach dem Zivilrechts-Mediations-Gesetz und geht es um das, was ihm im Rahmen der Mediation anvertraut oder sonst bekannt wurde?
    * @key p320/z4 -/
def zeugnisverbotZ4 (eingetragenerMediator imRahmenDerMediationBekannt : Bool) : Wertung :=
  Wertung.ofBool (eingetragenerMediator && imRahmenDerMediationBekannt)

/-- Die Lage einer Person, die als Zeuge benannt ist (alle Felder Pflichtfelder, keine Voreinstellungen). -/
structure Zeugenlage where
  /-- Z 1: unfähig, die Wahrnehmungen mitzuteilen. -/
  unfaehigZurMitteilung : Wertung
  /-- Z 1: zur maßgeblichen Zeit unfähig, die Tatsache wahrzunehmen. -/
  unfaehigZurWahrnehmung : Wertung
  /-- Z 2: Geistlicher. -/
  geistlicher : Bool
  /-- Z 2: in der Beichte oder unter dem Siegel geistlicher Amtsverschwiegenheit anvertraut. -/
  anvertrautInBeichteOderUnterSiegel : Bool
  /-- Z 3: Beamter. -/
  beamter : Bool
  /-- Z 3: unterliegt einer gesetzlichen Verpflichtung zur Geheimhaltung. -/
  gesetzlicheGeheimhaltungspflicht : Wertung
  /-- Z 3: von der Pflicht entbunden. -/
  vonPflichtEntbunden : Wertung
  /-- Z 4: eingetragener Mediator. -/
  eingetragenerMediator : Bool
  /-- Z 4: im Rahmen der Mediation anvertraut oder bekannt geworden. -/
  imRahmenDerMediationBekannt : Bool
  deriving DecidableEq, Repr

/-- Darf die Person als Zeuge nicht vernommen werden? Das Verbot gilt (`besteht`), wenn eine der Ziffern 1 bis 4 feststeht; steht keine fest, regelt § 320 nichts (`nichtGeregelt`; das heißt nicht „zulässig“); ist ein Merkmal offen und keines feststehend erfüllt, bleibt es offen (feststehend schlägt offen).
    * @key p320/t1/satz1 -/
def zeugnisunzulaessig (l : Zeugenlage) : Ausgang :=
  Ausgang.ausWertung
    (Wertung.oder (zeugnisverbotZ1 l.unfaehigZurMitteilung l.unfaehigZurWahrnehmung)
      (Wertung.oder (zeugnisverbotZ2 l.geistlicher l.anvertrautInBeichteOderUnterSiegel)
        (Wertung.oder (zeugnisverbotZ3 l.beamter l.gesetzlicheGeheimhaltungspflicht l.vonPflichtEntbunden)
          (zeugnisverbotZ4 l.eingetragenerMediator l.imRahmenDerMediationBekannt))))

/-! ## Weigerung trotz vermögensrechtlichen Nachteils (§ 322) -/

/-- Der Gegenstand, über den der Zeuge aussagen soll. -/
inductive Gegenstand where
  /-- Errichtung und Inhalt von Rechtsgeschäften, bei denen der Zeuge als Urkundsperson beigezogen worden ist. -/
  | rechtsgeschaeftAlsUrkundsperson
  /-- Tatsachen der durch das Ehe- oder Familienverhältnis bedingten Vermögensangelegenheiten. -/
  | familienVermoegensangelegenheit
  /-- Geburten, Verheiratungen oder Sterbefälle der in § 321 Z 1 bezeichneten Angehörigen. -/
  | familienereignisAngehoeriger
  /-- Handlungen, die der Zeuge in Betreff des streitigen Rechtsverhältnisses als Rechtsvorgänger oder Vertreter einer Partei vorgenommen hat. -/
  | handlungAlsRechtsvorgaengerOderVertreter
  /-- Beweggründe und Motive zu einer solchen Handlung; sie zählen dazu, wenn sie für das Verständnis der äußeren Umstände erforderlich scheinen (OGH RS0130444; Wertung). -/
  | beweggrundZurHandlung (fuerVerstaendnisErforderlich : Wertung)
  /-- Ein anderer Gegenstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Grund, aus dem der Zeuge die Aussage verweigern will. -/
inductive Weigerungsgrund where
  /-- Ein zu besorgender vermögensrechtlicher Nachteil. -/
  | vermoegensrechtlicherNachteil
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Darf das Zeugnis aus diesem Grund über diesen Gegenstand nicht verweigert werden? Nicht verweigern darf der Zeuge wegen eines zu besorgenden vermögensrechtlichen Nachteils (`ausgeschlossen`) bei den vier Gegenständen des Satzes (Beweggründe zählen nach OGH RS0130444 dazu, wenn sie für das Verständnis erforderlich scheinen: `ja` ausgeschlossen, `nein` nicht geregelt, `offen` offen); bei anderen Gegenständen und aus anderen Gründen regelt § 322 nichts (`nichtGeregelt`).
    * @key p322/t1/satz1
    * @key p322/t1/satz2 -/
def weigerungWegenNachteil (g : Gegenstand) (grund : Weigerungsgrund) : Ausgang :=
  match grund with
  | .andererGrund => .nichtGeregelt
  | .vermoegensrechtlicherNachteil =>
    match g with
    | .rechtsgeschaeftAlsUrkundsperson | .familienVermoegensangelegenheit | .familienereignisAngehoeriger
    | .handlungAlsRechtsvorgaengerOderVertreter => .ausgeschlossen
    | .beweggrundZurHandlung w =>
      match w with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen
    | .sonstiger => .nichtGeregelt

/-! ## Angabe der Gründe (§ 323) -/

/-- Wann der Zeuge den Grund angibt. -/
inductive Zeitpunkt where
  /-- Vor der zu seiner Vernehmung bestimmten Tagsatzung. -/
  | vorTagsatzung
  /-- Bei dieser Tagsatzung selbst. -/
  | beiTagsatzung
  /-- Später. -/
  | spaeter
  deriving DecidableEq, Repr

/-- Wie der Zeuge den Grund angibt. -/
inductive Form where
  | muendlich
  | schriftlich
  /-- Eine andere Form. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Hat der Zeuge den Grund der Weigerung in der vom Gesetz genannten Weise angegeben? Ja (`besteht`) mündlich oder schriftlich vor der Tagsatzung oder bei dieser; sonst sagt Abs 1 nichts über die Folge (`nichtGeregelt`).
    * @key p323/abs1 -/
def grundAngegeben (z : Zeitpunkt) (f : Form) : Ausgang :=
  match z, f with
  | .vorTagsatzung, .muendlich | .vorTagsatzung, .schriftlich | .beiTagsatzung, .muendlich | .beiTagsatzung, .schriftlich => .besteht
  | _, _ => .nichtGeregelt

/-- Muss der Zeuge den Grund glaubhaft machen? Ja (`besteht`), wenn ein Widerspruch erfolgt; ohne Widerspruch regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p323/abs1 -/
def glaubhaftmachungNoetig (widerspruchErfolgt : Bool) : Ausgang :=
  if widerspruchErfolgt then .besteht else .nichtGeregelt

/-- Hat das Gericht Gründe der Aussageverweigerung von Amts wegen wahrzunehmen? Nein (`ausgeschlossen`), wenn der Zeuge sie nicht vorbringt (OGH RS0108824: allein Sache des Zeugen); bringt er sie vor, regelt der Rechtssatz nichts weiter (`nichtGeregelt`). Das gilt für die Verweigerung nach § 321, nicht für die Zeugnisunfähigkeit des § 320.
    * @key p323/abs1 -/
def vonAmtswegenWahrzunehmen (vomZeugenVorgebracht : Bool) : Ausgang :=
  if vomZeugenVorgebracht then .nichtGeregelt else .ausgeschlossen

/-- Ist das Vorbringen den Parteien noch vor der Tagsatzung bekannt zu geben? Ja (`besteht`) soweit thunlich (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen), wenn der Zeuge den Grund schon vor der Tagsatzung angegeben hat; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p323/abs2 -/
def bekanntgabeAnParteien (vorTagsatzungAngegeben : Bool) (thunlich : Wertung) : Ausgang :=
  if vorTagsatzungAngegeben then Ausgang.ausWertung thunlich else .nichtGeregelt

/-! ## Entscheidung über die Weigerung (§ 324) -/

/-- Das Organ, vor dem eine Weigerung erfolgt oder das über sie entscheidet. -/
inductive Organ where
  /-- Das erkennende Gericht. -/
  | erkennendesGericht
  /-- Der beauftragte Richter. -/
  | beauftragterRichter
  /-- Der ersuchte Richter. -/
  | ersuchterRichter
  deriving DecidableEq, Repr

/-- Wer entscheidet mittels Beschluss über die Rechtmäßigkeit der Weigerung? Das erkennende Gericht, wenn die Weigerung vor ihm vorgebracht wurde, sonst der beauftragte oder ersuchte Richter, vor dem sie erfolgte.
    * @key p324/abs1/satz1 -/
def entscheiderUeberWeigerung (vorgebrachtVor : Organ) : Organ := vorgebrachtVor

/-- Muss sich der Zeuge bei Verhandlungen über die Rechtmäßigkeit der Weigerung durch einen Rechtsanwalt vertreten lassen? Nein (`ausgeschlossen`: er „braucht“ es nicht); gibt es keine solche Verhandlung, regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p324/abs2/satz1 -/
def anwaltspflichtDesZeugen (verhandlungUeberRechtmaessigkeit : Bool) : Ausgang :=
  if verhandlungUeberRechtmaessigkeit then .ausgeschlossen else .nichtGeregelt

/-- Ist das Vorbringen des Zeugen bei der Entscheidung zu berücksichtigen, obwohl er bei der Tagsatzung nicht erscheint? Ja (`besteht`), wenn er die Weigerung schriftlich oder zu gerichtlichem Protokoll erklärt hat; sonst regelt Abs 2 Satz 2 nichts (`nichtGeregelt`).
    * @key p324/abs2/satz2 -/
def vorbringenZuBeruecksichtigen (schriftlichOderZuProtokoll nichtErschienen : Bool) : Ausgang :=
  if schriftlichOderZuProtokoll && nichtErschienen then .besteht else .nichtGeregelt

/-! ## Zwangsmittel (§ 325) -/

/-- Die Lage der Weigerung. -/
inductive Weigerung where
  /-- Das Zeugnis wird ohne Angabe von Gründen verweigert. -/
  | ohneGruende
  /-- Der Zeuge beharrt auf der Weigerung, nachdem sie als nicht gerechtfertigt erkannt worden ist. -/
  | beharrtNachUnrechtmaessigerklaerung
  /-- Die Ableistung des geforderten Zeugeneides wird verweigert. -/
  | eidVerweigert
  /-- Gründe sind angegeben und noch nicht entschieden. -/
  | mitGruendenNochNichtEntschieden
  deriving DecidableEq, Repr

/-- Kann der Zeuge von Amts wegen durch Geldstrafen oder durch Haft zur Aussage verhalten werden? Ja (`besteht`) in den drei Fällen des Satzes; für eine Weigerung mit angegebenen, noch nicht entschiedenen Gründen regelt Satz 1 nichts (`nichtGeregelt`). Einen Parteiantrag kennt der Satz nicht (OGH RS0040572).
    * @key p325/abs1/satz1 -/
def zwangsmittelVonAmtswegen : Weigerung → Ausgang
  | .ohneGruende | .beharrtNachUnrechtmaessigerklaerung | .eidVerweigert => .besteht
  | .mitGruendenNochNichtEntschieden => .nichtGeregelt

/-- Die Höchstdauer der Haft in Tagen: sechs Wochen (Annahme: eine Woche hat sieben Tage). -/
def haftHoechstdauerTage : Nat := 42

/-- Ist die Haft in dieser Dauer zulässig? Nicht (`ausgeschlossen`) über sechs Wochen oder über den Zeitpunkt der Beendigung des Prozesses in der Instanz hinaus; sonst ja (`besteht`). Steht der Zeitpunkt der Beendigung nicht fest (`none`), bleibt es für Haftdauern bis zu sechs Wochen offen.
    * @key p325/abs1/satz2 -/
def haftdauerZulaessig (dauerTage : Nat) (tageBisProzessende : Option Nat) : Ausgang :=
  if dauerTage > haftHoechstdauerTage then .ausgeschlossen
  else match tageBisProzessende with
    | some n => if dauerTage ≤ n then .besteht else .ausgeschlossen
    | none => .offen

/-- Wem steht die Entscheidung zu, dass mit der Execution vorzugehen ist, und die Anordnung der einzelnen Zwangsmittel? Dem erkennenden Gericht, bei Vernehmung durch einen ersuchten Richter diesem; für den beauftragten Richter sagt der Text nichts (`none`).
    * @key p325/abs2/satz1 -/
def zustaendigFuerZwangsmittel : Organ → Option Organ
  | .erkennendesGericht => some .erkennendesGericht
  | .ersuchterRichter => some .ersuchterRichter
  | .beauftragterRichter => none

/-- Ist der Zeuge vor der Beschlussfassung gehört worden? Pflicht erfüllt (`besteht`), wenn ja; sonst verfehlt (`ausgeschlossen`; die Folge eines Verstoßes sagt der Satz nicht).
    * @key p325/abs2/satz2 -/
def anhoerungVorBeschluss (gehoert : Bool) : Ausgang :=
  if gehoert then .besteht else .ausgeschlossen

/-! ## Folgen der ungerechtfertigten Weigerung (§ 326) -/

/-- Wer entscheidet darüber, ob und wie der Fortgang des Verfahrens in der Hauptsache beeinflusst wird? Das erkennende Gericht (`besteht`); für den beauftragten oder ersuchten Richter regelt Satz 1 nichts (`nichtGeregelt`, Lesart ‚steht dem Gericht zu‘ im Modulkopf: die Zuweisung an das erkennende Gericht sagt nicht ausdrücklich, dass der Richter es nicht darf; Satz 2 verpflichtet ihn „deshalb“, das Prozessgericht in Kenntnis zu setzen).
    * @key p326/abs1/satz1 -/
def entscheidetUeberFortgang : Organ → Ausgang
  | .erkennendesGericht => .besteht
  | .beauftragterRichter | .ersuchterRichter => .nichtGeregelt

/-- Hat der beauftragte oder ersuchte Richter das Prozessgericht von den Vorfällen ohne Aufschub in Kenntnis gesetzt? Pflicht erfüllt (`besteht`) oder verfehlt (`ausgeschlossen`), wenn ein Vorfall vorliegt und der Richter beauftragt oder ersucht ist; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p326/abs1/satz2 -/
def mitteilungAnProzessgericht (o : Organ) (vorfallDerWeigerung ohneAufschubMitgeteilt : Bool) : Ausgang :=
  if o = .erkennendesGericht || !vorfallDerWeigerung then .nichtGeregelt
  else if ohneAufschubMitgeteilt then .besteht else .ausgeschlossen

/-- Kann die Entscheidung des erkennenden Gerichts ohne vorgängige mündliche Verhandlung erfolgen? Ja (`besteht`) für das erkennende Gericht; für andere Organe regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p326/abs1/satz3 -/
def ohneMuendlicheVerhandlung : Organ → Ausgang
  | .erkennendesGericht => .besteht
  | .beauftragterRichter | .ersuchterRichter => .nichtGeregelt

/-- Haftet der Zeuge den Parteien für den Schaden aus der Vereitlung oder Verzögerung der Beweisführung? Ja (`besteht`) bei ungerechtfertigter Weigerung, soweit der Schaden dadurch verursacht ist (beides Wertungen: `ja` besteht, `nein` nicht geregelt, `offen` offen; ob die Weigerung ungerechtfertigt ist, entscheidet der Beschluss nach § 324 und ist daher kein Bool; ein feststehendes `nein` schlägt ein `offen`); ohne ungerechtfertigte Weigerung regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p326/abs2 -/
def schadenshaftung (ungerechtfertigteWeigerung : Wertung) (schadenDurchVereitelungOderVerzoegerung : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.und ungerechtfertigteWeigerung schadenDurchVereitelungOderVerzoegerung)

/-- Ist der Zeuge zum Ersatz der durch die Weigerung verursachten Kosten verpflichtet? Ja (`besteht`) bei ungerechtfertigter Weigerung (Wertung, siehe `schadenshaftung`), soweit die Kosten dadurch verursacht sind (Wertung); ob eine Beugestrafe verhängt wurde, ist unerheblich (OGH RS0040576; Satz `beugestrafe_unerheblich_fuer_kostenersatz`).
    * @key p326/abs2 -/
def kostenersatzpflicht (ungerechtfertigteWeigerung : Wertung) (_beugestrafeVerhaengt : Bool) (kostenDurchWeigerungVerursacht : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.und ungerechtfertigteWeigerung kostenDurchWeigerungVerursacht)

/-- Ist gegen den Zeugen überdies eine Mutwillensstrafe zu verhängen? Ja (`besteht`), wenn die Weigerung mutwillig war (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen); eine Beugestrafe ist dafür nicht nötig (OGH RS0040574; Satz `beugestrafe_unerheblich_fuer_mutwillensstrafe`). Der Betrag unterliegt dem Höchstbetrag des § 220 Abs 1 (`Strafen220.mutwillensstrafeZulaessig`).
    * @key p326/abs3/satz1 -/
def mutwillensstrafe326 (muthwillig : Wertung) (_beugestrafeVerhaengt : Bool) : Ausgang :=
  Ausgang.ausWertung muthwillig

/-- Die Art des Beschlusses. -/
inductive Beschlussart where
  /-- Beschluss über die Pflicht zum Kostenersatz. -/
  | kostenersatz
  /-- Verhängung einer Mutwillensstrafe. -/
  | mutwillensstrafe
  deriving DecidableEq, Repr

/-- Ist das Organ zu diesem Beschluss berechtigt? Über den Kostenersatz entscheidet das erkennende Gericht (`besteht`); für den beauftragten oder ersuchten Richter regelt der Satz es nicht (`nichtGeregelt`); zur Verhängung von Mutwillensstrafen sind alle drei Organe berechtigt (`besteht`).
    * @key p326/abs3/satz2 -/
def beschlussBerechtigt (a : Beschlussart) (o : Organ) : Ausgang :=
  match a, o with
  | .kostenersatz, .erkennendesGericht => .besteht
  | .kostenersatz, .beauftragterRichter | .kostenersatz, .ersuchterRichter => .nichtGeregelt
  | .mutwillensstrafe, _ => .besteht

/-! ## Beispiele und Sätze -/

/-- Eine Zeugenlage, in der kein Merkmal vorliegt (Beispiel, keine Voreinstellung). -/
def musterOhneVerbot : Zeugenlage :=
  ⟨.nein, .nein, false, false, false, .nein, .nein, false, false⟩

/-- Zeugnisverbot: Jede Ziffer genügt allein; bei der Z 3 hebt eine feststehende Entbindung das Verbot auf; ohne Merkmal regelt § 320 nichts. -/
theorem zeugnisverbot_beispiele :
    zeugnisunzulaessig musterOhneVerbot = .nichtGeregelt ∧
    zeugnisunzulaessig { musterOhneVerbot with unfaehigZurMitteilung := .ja } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with unfaehigZurWahrnehmung := .ja } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with geistlicher := true, anvertrautInBeichteOderUnterSiegel := true } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with geistlicher := true } = .nichtGeregelt ∧
    zeugnisunzulaessig { musterOhneVerbot with beamter := true } = .nichtGeregelt ∧
    zeugnisunzulaessig { musterOhneVerbot with beamter := true, gesetzlicheGeheimhaltungspflicht := .ja, vonPflichtEntbunden := .nein } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with beamter := true, gesetzlicheGeheimhaltungspflicht := .ja, vonPflichtEntbunden := .ja } = .nichtGeregelt ∧
    zeugnisunzulaessig { musterOhneVerbot with beamter := true, gesetzlicheGeheimhaltungspflicht := .ja, vonPflichtEntbunden := .offen } = .offen ∧
    zeugnisunzulaessig { musterOhneVerbot with eingetragenerMediator := true, imRahmenDerMediationBekannt := true } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with eingetragenerMediator := true } = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Ein feststehendes Verbot bleibt bei offener Unfähigkeit der anderen Alternative bestehen, bei einem Mediator ebenso, ein offenes Merkmal ohne feststehendes Verbot bleibt offen. -/
theorem feststehend_schlaegt_offen_320 :
    zeugnisunzulaessig { musterOhneVerbot with unfaehigZurMitteilung := .ja, unfaehigZurWahrnehmung := .offen } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with unfaehigZurMitteilung := .offen, eingetragenerMediator := true, imRahmenDerMediationBekannt := true } = .besteht ∧
    zeugnisunzulaessig { musterOhneVerbot with unfaehigZurMitteilung := .offen } = .offen := by decide

/-- § 322: Bei den vier Gegenständen darf die Weigerung wegen des Nachteils nicht erfolgen; bei Beweggründen hängt es von der Erforderlichkeit ab; andere Gründe und Gegenstände bleiben unberührt. -/
theorem weigerung_322_beispiele :
    weigerungWegenNachteil .rechtsgeschaeftAlsUrkundsperson .vermoegensrechtlicherNachteil = .ausgeschlossen ∧
    weigerungWegenNachteil .familienVermoegensangelegenheit .vermoegensrechtlicherNachteil = .ausgeschlossen ∧
    weigerungWegenNachteil .familienereignisAngehoeriger .vermoegensrechtlicherNachteil = .ausgeschlossen ∧
    weigerungWegenNachteil .handlungAlsRechtsvorgaengerOderVertreter .vermoegensrechtlicherNachteil = .ausgeschlossen ∧
    weigerungWegenNachteil (.beweggrundZurHandlung .ja) .vermoegensrechtlicherNachteil = .ausgeschlossen ∧
    weigerungWegenNachteil (.beweggrundZurHandlung .nein) .vermoegensrechtlicherNachteil = .nichtGeregelt ∧
    weigerungWegenNachteil (.beweggrundZurHandlung .offen) .vermoegensrechtlicherNachteil = .offen ∧
    weigerungWegenNachteil .sonstiger .vermoegensrechtlicherNachteil = .nichtGeregelt ∧
    weigerungWegenNachteil .rechtsgeschaeftAlsUrkundsperson .andererGrund = .nichtGeregelt := by decide

/-- § 323: Angabe vor oder bei der Tagsatzung, mündlich oder schriftlich; Glaubhaftmachung nur bei Widerspruch; Gründe nicht von Amts wegen; Bekanntgabe nur bei Angabe vor der Tagsatzung und soweit thunlich. -/
theorem angabe_323_beispiele :
    grundAngegeben .vorTagsatzung .schriftlich = .besteht ∧ grundAngegeben .beiTagsatzung .muendlich = .besteht ∧
    grundAngegeben .spaeter .muendlich = .nichtGeregelt ∧ grundAngegeben .vorTagsatzung .sonstige = .nichtGeregelt ∧
    glaubhaftmachungNoetig true = .besteht ∧ glaubhaftmachungNoetig false = .nichtGeregelt ∧
    vonAmtswegenWahrzunehmen false = .ausgeschlossen ∧ vonAmtswegenWahrzunehmen true = .nichtGeregelt ∧
    bekanntgabeAnParteien true .ja = .besteht ∧ bekanntgabeAnParteien true .nein = .nichtGeregelt ∧
    bekanntgabeAnParteien true .offen = .offen ∧ bekanntgabeAnParteien false .ja = .nichtGeregelt := by decide

/-- § 324: Das Organ, vor dem die Weigerung erfolgt, entscheidet; der Zeuge braucht keinen Anwalt; sein schriftliches Vorbringen zählt auch bei Nichterscheinen. -/
theorem zustaendigkeit_324_beispiele :
    entscheiderUeberWeigerung .erkennendesGericht = .erkennendesGericht ∧
    entscheiderUeberWeigerung .beauftragterRichter = .beauftragterRichter ∧
    entscheiderUeberWeigerung .ersuchterRichter = .ersuchterRichter ∧
    anwaltspflichtDesZeugen true = .ausgeschlossen ∧ anwaltspflichtDesZeugen false = .nichtGeregelt ∧
    vorbringenZuBeruecksichtigen true true = .besteht ∧ vorbringenZuBeruecksichtigen true false = .nichtGeregelt ∧
    vorbringenZuBeruecksichtigen false true = .nichtGeregelt := by decide

/-- § 325: Zwangsmittel in den drei Fällen; Haft bis 42 Tage und nie über das Ende des Verfahrens in der Instanz hinaus (Grenzfälle 42 und 43, Ende genau erreicht und um einen Tag überschritten, unbekanntes Ende). -/
theorem haft_hoechstdauer_grenzen :
    zwangsmittelVonAmtswegen .ohneGruende = .besteht ∧ zwangsmittelVonAmtswegen .eidVerweigert = .besteht ∧
    zwangsmittelVonAmtswegen .beharrtNachUnrechtmaessigerklaerung = .besteht ∧
    zwangsmittelVonAmtswegen .mitGruendenNochNichtEntschieden = .nichtGeregelt ∧
    haftdauerZulaessig 42 (some 100) = .besteht ∧ haftdauerZulaessig 43 (some 100) = .ausgeschlossen ∧
    haftdauerZulaessig 10 (some 10) = .besteht ∧ haftdauerZulaessig 11 (some 10) = .ausgeschlossen ∧
    haftdauerZulaessig 10 none = .offen ∧ haftdauerZulaessig 43 none = .ausgeschlossen ∧
    anhoerungVorBeschluss true = .besteht ∧ anhoerungVorBeschluss false = .ausgeschlossen := by decide

/-- § 325 Abs 2 Satz 1: Erkennendes Gericht und ersuchter Richter entscheiden selbst; für den beauftragten Richter steht nichts im Text. -/
theorem zustaendigkeit_325_beispiele :
    zustaendigFuerZwangsmittel .erkennendesGericht = some .erkennendesGericht ∧
    zustaendigFuerZwangsmittel .ersuchterRichter = some .ersuchterRichter ∧
    zustaendigFuerZwangsmittel .beauftragterRichter = none := by decide

/-- § 326 Abs 1 und 3 Satz 2: Zuständigkeiten, Mitteilungspflicht, Entscheidung ohne Verhandlung, Beschlüsse. -/
theorem zustaendigkeit_326_beispiele :
    entscheidetUeberFortgang .erkennendesGericht = .besteht ∧ entscheidetUeberFortgang .ersuchterRichter = .nichtGeregelt ∧
    entscheidetUeberFortgang .beauftragterRichter = .nichtGeregelt ∧
    mitteilungAnProzessgericht .ersuchterRichter true true = .besteht ∧ mitteilungAnProzessgericht .ersuchterRichter true false = .ausgeschlossen ∧
    mitteilungAnProzessgericht .beauftragterRichter false false = .nichtGeregelt ∧ mitteilungAnProzessgericht .erkennendesGericht true false = .nichtGeregelt ∧
    ohneMuendlicheVerhandlung .erkennendesGericht = .besteht ∧ ohneMuendlicheVerhandlung .ersuchterRichter = .nichtGeregelt ∧
    beschlussBerechtigt .kostenersatz .erkennendesGericht = .besteht ∧ beschlussBerechtigt .kostenersatz .ersuchterRichter = .nichtGeregelt ∧
    beschlussBerechtigt .mutwillensstrafe .beauftragterRichter = .besteht ∧ beschlussBerechtigt .mutwillensstrafe .ersuchterRichter = .besteht := by decide

/-- § 326 Abs 2 und 3 Satz 1: Haftung, Kostenersatz und Mutwillensstrafe samt den offenen und verneinten Wertungen; ohne ungerechtfertigte Weigerung regelt Abs 2 nichts. -/
theorem folgen_326_beispiele :
    schadenshaftung .ja .ja = .besteht ∧ schadenshaftung .ja .nein = .nichtGeregelt ∧ schadenshaftung .ja .offen = .offen ∧
    schadenshaftung .nein .ja = .nichtGeregelt ∧ schadenshaftung .offen .ja = .offen ∧ schadenshaftung .offen .nein = .nichtGeregelt ∧
    kostenersatzpflicht .ja false .ja = .besteht ∧ kostenersatzpflicht .ja false .nein = .nichtGeregelt ∧
    kostenersatzpflicht .nein false .ja = .nichtGeregelt ∧ kostenersatzpflicht .offen false .ja = .offen ∧
    kostenersatzpflicht .offen false .nein = .nichtGeregelt ∧
    mutwillensstrafe326 .ja true = .besteht ∧ mutwillensstrafe326 .nein true = .nichtGeregelt ∧ mutwillensstrafe326 .offen false = .offen := by decide

/-- OGH RS0040576: Der Kostenersatz hängt nicht davon ab, ob eine Beugestrafe verhängt wurde (ausgewiesen: Folge der Definition). -/
theorem beugestrafe_unerheblich_fuer_kostenersatz (u : Wertung) (w : Wertung) :
    kostenersatzpflicht u true w = kostenersatzpflicht u false w := rfl

/-- OGH RS0040574: Die Mutwillensstrafe hängt nicht davon ab, ob eine Beugestrafe verhängt wurde (ausgewiesen: Folge der Definition). -/
theorem beugestrafe_unerheblich_fuer_mutwillensstrafe (w : Wertung) :
    mutwillensstrafe326 w true = mutwillensstrafe326 w false := rfl

end AustrianLawLean.ZPO.ZeugnisVerweigerung320
