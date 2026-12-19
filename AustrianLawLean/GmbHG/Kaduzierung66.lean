import AustrianLawLean.GmbHG.Stammeinlagen61

/-!
# Ausschluss säumiger Gesellschafter und Ausfallhaftung (§§ 66 bis 71 GmbHG)

Das Modul erfasst das Kaduzierungsverfahren und die Haftung für die ausgefallene Stammeinlage: die Androhung des Ausschlusses mit einer Nachfrist von mindestens einem Monat, das Verbot, einzelne säumige Gesellschafter auszunehmen, die Erklärung des Ausschlusses nach fruchtlosem Ablauf und den Verlust sämtlicher Rechte (§ 66), die Haftung der Vormänner der letzten fünf Jahre mit dem Vorrang der späteren vor den früheren, der Vermutung nach einem Monat und dem Erwerb des Geschäftsanteils gegen Zahlung (§ 67), den Verkauf des Geschäftsanteils aus freier Hand binnen eines Monats oder durch Versteigerung, die Zustimmung zum Zuschlag mit der Frist von acht Tagen und die Verteilung des Erlöses (§ 68), die fortdauernde Haftung des Ausgeschlossenen (§ 69), die Ausfallhaftung der übrigen Gesellschafter nach dem Verhältnis ihrer Stammeinlagen mit Gewinnanspruch und Rückerstattung (§ 70) und das Verbot des Erlasses (§ 71). Fristen rechnen über `Grundlagen.Fristende` mit offenem Rahmen (`Kapitalherabsetzung54.rahmenOffen54`), Tage sind `ZPO.UebergangRegel.KalenderTag`; die Rechtzeitigkeit der Einzahlung kommt aus `GmbHG.Stammeinlagen61`, die Verhältnisrechnung aus `Kapitalerhoehung52.imVerhaeltnis52`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 66 (`NOR12023065`), § 67 (`NOR12023066`), § 68 (`NOR12038558`), § 69 (`NOR12023068`), § 70 (`NOR12023069`), § 71 (`NOR12023070`).

Zitate:
* **§ 66 GmbHG:**
  * § 66 Abs 1 Satz 1: „Erfolgt die Einzahlung nicht rechtzeitig, so kann die Gesellschaft den säumigen Gesellschaftern unter Bestimmung einer Nachfrist für die Einzahlung den Ausschluß aus der Gesellschaft mittels rekommandierten Schreibens androhen.“
  * § 66 Abs 1 Satz 2: „Die Nachfrist ist mindestens mit einem Monate vom Empfange der Aufforderung an zu bemessen.“
  * § 66 Abs 1 Satz 3: „Einzelne säumige Gesellschafter von der Androhung des Ausschlusses auszunehmen ist unzulässig.“
  * § 66 Abs 2 Satz 1: „Nach fruchtlosem Ablaufe der Nachfrist sind die säumigen Gesellschafter durch die Geschäftsführer als ausgeschlossen zu erklären und hievon abermals mittels rekommandierten Schreibens zu benachrichtigen.“
  * § 66 Abs 2 Satz 2: „Mit der Erklärung der Ausschließung ist der Verlust sämtlicher Rechte aus dem Geschäftsanteile, namentlich aller hierauf geleisteten Einzahlungen, verbunden.“
* **§ 67 GmbHG:**
  * § 67 Abs 1: „Für den von dem ausgeschlossenen Gesellschafter nicht bezahlten Betrag der Stammeinlagen samt Verzugszinsen haften der Gesellschaft alle seine Vormänner, die innerhalb der letzten fünf Jahre vor Erlassung der Einzahlungsaufforderung (§ 64) als Gesellschafter im Firmenbuch (§§ 9, 26) verzeichnet waren.“
  * § 67 Abs 2 Satz 1: „Ein früherer Rechtsvorgänger haftet nur, soweit die Zahlung von dessen Rechtsnachfolger nicht zu erlangen ist.“
  * § 67 Abs 2 Satz 2: „Dies ist bis zum Beweise des Gegenteils anzunehmen, wenn letzterer innerhalb eines Monats, nachdem er zur Zahlung aufgefordert und der Rechtsvorgänger hievon benachrichtigt worden war, keine Zahlung geleistet hat.“
  * § 67 Abs 2 Satz 3: „Aufforderung und Benachrichtigung haben mittels rekommandierten Schreibens zu erfolgen.“
  * § 67 Abs 3: „Der Rechtsvorgänger erwirbt gegen Zahlung des geschuldeten Betrages den Geschäftsanteil des ausgeschlossenen Gesellschafters.“
* **§ 68 GmbHG:**
  * § 68 Abs 1: „Ist die Zahlung des rückständigen Betrages von Rechtsvorgängern nicht zu erlangen oder sind keine Rechtsvorgänger vorhanden, so kann die Gesellschaft den Geschäftsanteil verkaufen.“
  * § 68 Abs 2 Satz 1: „Innerhalb eines Monats kann der Verkauf aus freier Hand zu einem Preise vorgenommen werden, der den Bilanzwert des Geschäftsanteiles mindestens erreicht.“
  * § 68 Abs 2 Satz 2: „Nach Ablauf der einmonatlichen Frist kann die Gesellschaft den Geschäftsanteil nur im Wege öffentlicher Versteigerung verkaufen lassen.“
  * § 68 Abs 3: „Die Versteigerung ist durch ein hiezu befugtes Organ, durch einen Handelsmakler oder durch das Gericht zu bewirken.“
  * § 68 Abs 4 Satz 1: „Der Zuschlag erlangt erst Wirksamkeit, wenn die Gesellschaft der Übertragung des Geschäftsanteils an den Ersteher zustimmt.“
  * § 68 Abs 4 Satz 2: „Diese Zustimmung gilt als erteilt, wenn der Ersteher nicht binnen acht Tagen nach der Versteigerung von der Verweigerung der Zustimmung benachrichtigt worden ist.“
  * § 68 Abs 5 Satz 1: „Übersteigt der Erlös den geschuldeten Betrag, so ist der Überschuß zunächst auf den noch unberichtigten Teil der Stammeinlage in Anrechnung zu bringen.“
  * § 68 Abs 5 Satz 2: „Um diesen Betrag vermindert sich die Haftung des ausgeschlossenen Gesellschafters.“
  * § 68 Abs 5 Satz 3: „Ein weiter gehender Überschuß fließt dem ausgeschlossenen Gesellschafter zu.“
* **§ 69 GmbHG:**
  * § 69 Abs 1: „Der säumige Gesellschafter bleibt ungeachtet seines Ausschlusses für den rückständigen Betrag vor allen übrigen verhaftet.“
  * § 69 Abs 2: „Ebenso wird durch den Ausschluß die Haftung des säumigen Gesellschafters für weitere Einzahlungen nicht berührt.“
* **§ 70 GmbHG:**
  * § 70 Abs 1: „Soweit eine Stammeinlage weder von den Zahlungspflichtigen eingebracht werden kann, noch durch Verkauf des Geschäftsanteiles gedeckt wird, haben die übrigen Gesellschafter den Fehlbetrag nach Verhältnis ihrer Stammeinlagen aufzubringen.“
  * § 70 Abs 2: „Beiträge, die von einzelnen Gesellschaftern nicht zu erlangen sind, werden nach dem bezeichneten Verhältnisse auf die übrigen verteilt.“
  * § 70 Abs 3 Satz 1: „Falls der Geschäftsanteil nicht verkauft worden ist, erwerben die Gesellschafter im Verhältnisse ihrer Beitragsleistung einen Anspruch auf den diesem Geschäftsanteile zufallenden Gewinn und Liquidationserlös.“
  * § 70 Abs 3 Satz 2: „Wenn nachträglich der Verkauf stattfindet, sind aus dem Erlöse den Gesellschaftern die von ihnen geleisteten Beiträge zurückzuerstatten, ein allfälliger Überschuß ist nach Vorschrift des § 68, Absatz 5 zu verwenden.“
* **§ 71 GmbHG:**
  * § 71: „Die in den § 67 und 70 bezeichneten Verpflichtungen können weder ganz noch teilweise erlassen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text: § 66 (17 Treffer), § 67 (10 Treffer), § 68 (2 Treffer), § 69 (1 Treffer), § 70 (10 Treffer), § 71 (0 Treffer). Bei § 66 sind nur die ersten zehn Treffer gelesen, bei §§ 67 bis 70 alle. Rechtssätze, die unter mehreren Paragraphen stehen (RS0114569, RS0004118, RS0114570, RS0110898), sind nur einmal aufgeführt. Bei § 71 heißen 0 Treffer nur, dass unter „GmbHG §71“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 66, OGH **RS0102055** (`ECLI:AT:OGH0002:1996:RS0102055`, 6Ob657/95; 3Ob57/00d; 4Ob216/01w; 1Ob135/06v; 6Ob80/11z; 20Os1/16x; 6Ob170/24d; 2025-06-04): »Wenn in der Satzung einer Gesellschaft mit beschränkter Haftung vorgesehen ist, daß ein Gesellschafter, bei dem ein wichtiger Grund im Sinne des § 140 HGB vorliegt, seinen Geschäftsanteil an einen von der Gesellschaft namhaft zu machenden Dritten abzutreten hat, ein Ausschlußverfahren in der Satzung aber nicht geregelt wurde, so ist ein Gesellschafterbeschluß auf Ausschluß des Gesellschafters von der Satzung nicht gedeckt und gemäß § 41 GmbHG anfechtbar.« Einordnung: Ausschluss aus wichtigem Grund nach der Satzung; nicht modelliert (Abtretungspflicht, Anfechtung nach § 41).
* §§ 66 und 4, OGH **RS0059745** (`ECLI:AT:OGH0002:1974:RS0059745`, 4Ob596/73; 6Ob657/95; 4Ob216/01w; 1Ob135/06v; 6Ob80/11z; 6Ob62/21t; 2021-04-15): »unzulässig hingegen ist der Ausschluß eines Gesellschafters, da § 66 GmbHG den einzigen Fall des zwangsweisen Ausschlusses des Gesellschafters unter gleichzeitigem Verlust aller Rechte aus dem Geschäftsanteil (für den Fall der Säumigkeit bei der Einzahlung der Stammeinlage) festlegt, in allen anderen Fällen aber eine solche einer Enteignung des Gesellschafters gleichkommende Zwangsmaßnahme unzulässig ist« Einordnung: Ohne Säumnis ist der zwangsweise Ausschluss ausgeschlossen; über den Wortlaut hinaus, der nur die Befugnis bei Säumnis nennt (`androhung66`, `ausschluss66_und_4`).
* §§ 66 und 67, OGH **RS0114569** (`ECLI:AT:OGH0002:2000:RS0114569`, 8Ob277/00v; 3Ob51/10m; 2010-05-26): »Auch wenn im Konkurs über das Vermögen von Gesellschaft und Alleingesellschafter der selbe Masseverwalter bestellt ist, sind die in § 66 GmbHG vorgeschriebenen Förmlichkeiten des Kaduzierungsverfahren einzuhalten.« Einordnung: Die Förmlichkeiten des § 66 sind Voraussetzungen (rekommandiertes Schreiben in `androhung66`); die Anwendung im Konkurs ist nicht modelliert.
* §§ 66 und 67, OGH **RS0004118** (`ECLI:AT:OGH0002:1979:RS0004118`, 1Ob510/79 (1Ob511/79, 1Ob512/79); 1Ob690/79; 1Ob156/07h; 2007-10-22): »Die Forderung der Gesellschaft auf Einzahlung der Stammeinlagen durch die Gesellschafter ist pfändbar.« Einordnung: Exekutionsrecht; nicht modelliert.
* § 66, OGH **RS0106488** (`ECLI:AT:OGH0002:1996:RS0106488`, 6Ob2016/96f; 2Ob81/02d; 2002-10-10): »Die Unwirksamkeit des Ausschlusses nach § 66 GmbHG kann vom kaduzierten Gesellschafter gegen die Gesellschaft mit Feststellungsklage geltend gemacht werden (so schon GesRZ 1977, 101).« Einordnung: Prozessrecht (Feststellungsklage); nicht modelliert.
* § 66, OGH **RS0060009** (`ECLI:AT:OGH0002:1977:RS0060009`, 1Ob690/77; 3Ob595/86; 8Ob277/00v; 2000-12-21): »Aus dem Wort "kann" ergibt sich, daß die Gesellschaft keineswegs verpflichtet ist, das Kaduzierungsverfahren durchzuführen; es ist nur ihr Recht.« Einordnung: Bestätigt die Befugnis (‚kann‘) als Recht ohne Pflicht (`androhung66` gibt `besteht` als Befugnis); Quelle. Die Ermächtigung im Innenverhältnis ist nicht modelliert.
* § 66, OGH **RS0059790** (`ECLI:AT:OGH0002:1977:RS0059790`, 1Ob690/77; 8Ob277/00v; 2000-12-21): »Der Geschäftsführer darf einzelne säumige Gesellschafter von der Androhung des Ausschlusses nicht ausnehmen. Ist er auch selbst säumig, muß er die Nachfristsetzung mit der Androhung des Ausschlusses auch an sich selbst zustellen; tut er es nicht, so muß ein anderer Geschäftsführer bestellt werden oder das Kaduzierungsverfahren hat zu unterbleiben.« Einordnung: Nennt die Folge des Satzes 3: Ohne Androhung an alle Säumigen hat das Verfahren zu unterbleiben (`androhung66`: `ausgeschlossen`).
* § 66, OGH **RS0060042** (`ECLI:AT:OGH0002:1977:RS0060042`, 6Ob503/77; 6Ob2016/96f; 8Ob277/00v; 2000-12-21): »Ein wirksamer Ausschluß eines säumigen Gesellschafters im Sinne des § 66 Abs 2 GmbHG tritt nicht ipso jure ein, sondern setzt voraus, daß der säumige Gesellschafter nach fruchtlosem Ablauf der Nachfrist als ausgeschlossen erklärt wird. Diese Bestimmung muß streng ausgelegt werden.« Einordnung: Ohne Erklärung kein Ausschluss, und die Förmlichkeiten des Abs 2 sind Voraussetzungen (`ausschluss66`).
* §§ 66 und 67, OGH **RS0114570** (`ECLI:AT:OGH0002:2000:RS0114570`, 8Ob277/00v; 2000-12-21): »Das Erfordernis der Durchführung des Kaduzierungsverfahrens besteht auch im Falle des Konkurses des Gesellschafters.« Einordnung: Konkurs des Gesellschafters (Zustellung an den Masseverwalter); nicht modelliert.
* § 66, OGH **RS0060025** (`ECLI:AT:OGH0002:1988:RS0060025`, 3Ob595/86; 1Ob374/97z; 1998-03-24): »Der Schutz des betroffenen Gesellschafters erfordert wegen der schwerwiegenden Rechtsfolgen eine strenge Auslegung des § 66 Abs 1 GmbHG und somit grundsätzlich die bestimmte Nennung des eingeforderten Betrages. Deshalb genügt bei der Einforderung eines zu geringen Betrages dessen Zahlung, um den Ausschluß abzuwenden.« Einordnung: Die bestimmte Nennung des Betrags ist Voraussetzung (Wertung, ‚grundsätzlich‘), und die Zahlung des genannten Betrags wendet den Ausschluss ab (`ausschluss66`); über den Wortlaut hinaus.
* § 67, OGH **RS0109735** (`ECLI:AT:OGH0002:1998:RS0109735`, 1Ob374/97z; 1Ob107/98m; 1Ob214/98x; 6Ob4/99b; 8ObA178/00k; Rkv1/01; 5Ob182/03f; 1Ob4/05b; 3Ob256/05a; 3Ob58/06k; 4Ob157/07b; 4Ob128/08i; 4Ob131/08f; 5Ob124/10m; 9ObA82/11s; 3Ob230/12p; 10ObS13/13d; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 8ObA57/15p; 6Ob183/17f; 2Ob101/21y; 6Ob141/25s; 2025-11-26): »Das Gesetz ist - selbst im Rahmen historischer Auslegung - nach der "ihm eigenen Vernünftigkeit", also teleologisch "gemäß den erkennbaren Zwecken und dem Grundgedanken einer Regelung" zu verstehen.« Einordnung: Allgemeiner Auslegungsgrundsatz (in der Sache zu § 67 Abs 1, siehe RS0109733); kein eigener Rechtssatz zu § 67, nicht modelliert.
* §§ 67 bis 70, OGH **RS0110898** (`ECLI:AT:OGH0002:1998:RS0110898`, 3Ob196/98i; 4Ob341/98w; 3Ob165/10a; 2010-10-13): »Das Vermögensrecht der Gesellschaft auf Kaduzierung und Verwertung des Geschäftsanteiles eines säumigen Gesellschafters kann Gegenstand einer Exekution nach den §§ 331 ff EO sein. Die Verwertung dieses Vermögensrechtes hat nach den Vorschriften des GmbHG zu erfolgen. Die Kaduzierung des einzigen Gesellschafters ist nicht unzulässig.« Einordnung: Exekution auf das Recht zur Kaduzierung (nicht modelliert); die Kaduzierung des einzigen Gesellschafters ist möglich: `androhung66` lässt einen einzigen Säumigen zu (`androhung66_beispiele`).
* § 67, OGH **RS0111451** (`ECLI:AT:OGH0002:1999:RS0111451`, 4Ob341/98w; 2Ob111/00p; 8Ob277/00v; 2000-12-21): »Die Haftung des Vormannes für eine nicht gezahlte Stammeinlage setzt die wirksame Kaduzierung des Anteiles, auf den die rückständige Leistung entfällt, voraus.« Einordnung: Notwendige Bedingung der Haftung der Vormänner (`haftungDesVormanns67`); der Text setzt den ‚ausgeschlossenen Gesellschafter‘ voraus, der Rechtssatz verlangt die Wirksamkeit auch im Konkurs und in der Liquidation (Quelle).
* § 67, OGH **RS0109733** (`ECLI:AT:OGH0002:1998:RS0109733`, 1Ob374/97z; 1998-03-24): »Die Haftung der Rechtsvorgänger ist gemäß § 67 Abs 1 GmbHG nicht auf die im Zeitpunkt der Kaduzierung aushaftenden und fälligen Beträge der Stammeinlage beschränkt, sondern erstreckt sich auch auf die nach der Kaduzierung bis zur Inanspruchnahme der Rechtsvorgänger des ausgeschlossenen Gesellschafters fällig gewordenen und noch unbeglichenen weiteren Bareinlagenbeträge.« Einordnung: Der Haftungsbetrag umfasst die später fällig gewordenen Beträge (`haftungsbetrag67`); legt den Wortlaut ‚nicht bezahlten Betrag der Stammeinlagen‘ aus.
* § 67, OGH **RS0042897** (`ECLI:AT:OGH0002:1991:RS0042897`, 7Ob591/91 (7Ob592/91, 7Ob593/91); 1991-11-28): »Der Regreß gegen die Vormänner eines ausgeschlossenen Gesellschafters nach § 67 GmbHG führt zu keiner Solidarverpflichtung der Inanspruchgenommenen.« Einordnung: Jeder Vormann haftet für sich in der Reihenfolge des § 67 Abs 2 (`haftungDesVormanns67` je Vormann, `haftetVor69`); die Revisionszulässigkeit ist nicht modelliert.
* § 67, OGH **RS0060046** (`ECLI:AT:OGH0002:1991:RS0060046`, 7Ob591/91 (7Ob592/91, 7Ob593/91); 1991-11-28): »Die Rechtsansicht, daß nur weitere Regreßschuldner gemäß § 67 Abs 2 GmbHG von der Einforderung der nicht einbezahlten Stammeinlagen beim Vormann verständigt werden müssen, ergibt sich eindeutig aus dem Gesetz.« Einordnung: Der unmittelbare Vormann ist kein ‚früherer‘ Rechtsvorgänger; nur für die weiteren gilt Abs 2 (`haftungDesVormanns67` mit Stufe 0); Auslegung des Wortlauts.
* § 67, OGH **RS0004085** (`ECLI:AT:OGH0002:1979:RS0004085`, 1Ob510/79 (1Ob511/79, 1Ob512/79); 1979-03-14): »Weder die Pfändung und Überweisung der der verpflichteten Gesellschaft mbH zustehenden Forderung auf Einzahlung nicht geleisteter Stammeinlagen gegen die Gesellschafter noch die Pfändung und Überweisung der der verpflichteten Gesellschaft angeblich zustehenden Forderung auf Einzahlung nicht geleisteter Stammeinlagen gegen die Vormänner der Gesellschafter gibt dem Gläubiger der Gesellschaft die Möglichkeit, an Stelle der Gesellschaft bzw ihrer Geschäftsführer Gesellschafter wegen Säumigkeit in der Entrichtung der auf die Stammeinlagen geforderten Einzahlung unter Androhung ihrer Ausschließung zu mahnen und sie dann auszuschließen sowie sodann auf die nur für den Fall der Ausschließung haftenden Vormänner zu greifen und gegen sie Drittschuldnerklage zu führen.« Einordnung: Exekutionsrecht (Überweisungsgläubiger); nicht modelliert.
* § 68, OGH **RS0060050** (`ECLI:AT:OGH0002:1993:RS0060050`, 6Ob27/92; 1993-02-25): »Ein Einflußrecht auf die Versteigerungsbedingungen steht den ausgeschlossenen Gesellschafter nur insoweit zu, als durch diese Bedingungen die Grundsätze einer öffentlichen Versteigerung und die in der Feilbietungsordnung enthaltenen Bestimmungen verletzt werden. Die Festlegung eines Ausrufungspreises, unter welchem Angebote nicht angenommen werden, in den Versteigerungsbedigungen kann er nicht erfolgreich bekämpfen.« Einordnung: Über den Wortlaut des § 68 Abs 3 hinaus (`einflussAufBedingungen68`).
* § 70, OGH **RS0048140** (`ECLI:AT:OGH0002:1992:RS0048140`, 3Ob522/92; 9Ob2039/96k; 7Ob2412/96y; 1Ob2410/96k; 2Ob218/99v; 6Ob78/13h; 9Ob63/25t; 8Ob36/26s; 2026-09-24): »Dies ist aber bei der Schenkung von GmbH - Anteilen auch dann nicht der Fall, wenn der Geschenkgeber die Haftung für die noch ausstehenden Stammeinlagen übernimmt, da - abgesehen vom Risiko der Einbringlichkeit - der Geschenknehmer allenfalls auch zu Aufbringung der von einem anderen Gesellschafter nicht voll eingezahlten Stammeinlage herangezogen werden könnte.« Einordnung: Pflegschaftsrecht (Kindeswohl), nennt die Ausfallhaftung des § 70 als Belastung; nicht modelliert.
* § 70, OGH **RS0060059** (`ECLI:AT:OGH0002:1979:RS0060059`, 5Ob764/78; 1Ob2085/96s; 6Ob143/16x; 6Ob55/18h; 2019-01-24): »Der Grundsatz der Gleichbehandlung der Gesellschafter ist zwar im Gesetz nicht ausdrücklich ausgesprochen, verlangt aber, dasss in gleicher Rechtsposition befindliche Gesellschafter gleich behandelt werden« Einordnung: Gleichbehandlungsgrundsatz; nicht modelliert (die Verhältnisrechnung des § 70 behandelt nach Stammeinlagen gleich).
* § 70, OGH **RS0042087** (`ECLI:AT:OGH0002:1958:RS0042087`, 2Ob265/58; 6Ob194/17y; 2017-11-21): »Die Einbeziehung eingezahlter Nachschüsse in das Stammkapital ist eine Kapitalerhöhung.« Einordnung: Nachschüsse; betrifft nicht § 70, nicht modelliert.
* § 70, OGH **RS0103846** (`ECLI:AT:OGH0002:1996:RS0103846`, 1Ob2085/96s; 8Ob277/00v; 2000-12-21): »Im Konkurs über das Vermögen der Gesellschaft mit beschränkter Haftung bedarf es zum Wirksamwerden der Ausfallshaftung eines Gesellschafters zur Hereinbringung der Stammeinlage nach § 70 GmbHG keines Versuchs des Masseverwalters, den Geschäftsanteil des säumigen Gesellschafters im Kaduzierungsverfahren zu verwerten, wohl aber des vom Masseverwalter zu führenden Nachweises, daß die nicht eingezahlte Stammeinlage beim zahlungspflichtigen Gesellschafter nicht eingebracht werden kann.« Einordnung: Im Konkurs der Gesellschaft kein Verkaufsversuch nötig (siehe Spannungen, `ausfallhaftung70`).
* § 70, OGH **RS0052118** (`ECLI:AT:OGH0002:1990:RS0052118`, 1Ob563/90; 2Ob111/00p; 2000-05-17): »Im Ausgleich über das Vermögen des Gesellschafters einer GmbH ist ungeachtet § 63 GmbHG der Anspruch der Gesellschaft auf Leistung der noch aushaftenden Stammeinlage von den Ausgleichswirkungen des § 53 Abs 1 AO erfaßt. Für diesen Fall greift auch ohne Durchführung eines Kaduzierungsverfahrens die Haftung der Mitgesellschafter Platz.« Einordnung: Zur früheren Ausgleichsordnung (AO, heute IO); frühere Rechtslage, nicht modelliert.
* § 70, OGH **RS0113645** (`ECLI:AT:OGH0002:2000:RS0113645`, 2Ob111/00p; 2000-05-17): »Zu den Voraussetzungen der subsidiären Haftung (Ausfallshaftung der übrigen Gesellschafter) gehört ganz allgemein die Kaduzierung des Geschäftsanteiles des säumigen Gesellschafters.« Einordnung: Notwendige Bedingung der Ausfallhaftung (siehe Spannungen, `ausfallhaftung70`).
* § 70, OGH **RS0103849** (`ECLI:AT:OGH0002:1996:RS0103849`, 1Ob2085/96s; 1996-04-23): »Eine - sachlich nicht gerechtfertigte - Ungleichbehandlung der Gesellschafter ist durch § 70 GmbHG nicht gegeben; es bestehen daher keine verfassungsrechtlichen Bedenken gegen diese Bestimmung.« Einordnung: Verfassungsmäßigkeit; Quelle, nicht modelliert.
* § 70, OGH **RS0103847** (`ECLI:AT:OGH0002:1996:RS0103847`, 1Ob2085/96s; 1996-04-23): »Wer sich als Gesellschafter vor den mit der Regelung des § 70 GmbHG verbundenen Gefahren schützen will, muß sich bei Gründung der Gesellschaft oder beim Eintritt in diese vergewissern, daß die übrigen Gesellschafter ihre Anteile voll eingezahlt haben (vgl HS 2236).« Einordnung: Obliegenheit beim Eintritt; nicht modelliert.
* § 70, OGH **RS0060053** (`ECLI:AT:OGH0002:1951:RS0060053`, 2Ob4/51 (2Ob31/51); 1951-01-18): »Ein Gesellschafter einer GmbH ist von der im § 70 GmbHG festgelegten Verpflichtung nicht deshalb befreit, weil er sich für Schulden der Gesellschaft verbürgt hat.« Einordnung: Eine Bürgschaft befreit nicht; `ausfallhaftung70` hat keine solche Eingabe (Quelle).

## Spannungen

### Die Ausfallhaftung setzt die Kaduzierung voraus
**Art:** Ergänzung

**Wortlaut:** § 70 Abs 1 GmbHG: „Soweit eine Stammeinlage weder von den Zahlungspflichtigen eingebracht werden kann, noch durch Verkauf des Geschäftsanteiles gedeckt wird, haben die übrigen Gesellschafter den Fehlbetrag nach Verhältnis ihrer Stammeinlagen aufzubringen.“ (`NOR12023069`)

**Rechtsprechung:** OGH RS0113645, Entscheidung von 2000: »Zu den Voraussetzungen der subsidiären Haftung (Ausfallshaftung der übrigen Gesellschafter) gehört ganz allgemein die Kaduzierung des Geschäftsanteiles des säumigen Gesellschafters.«

**Modell:** `ausfallhaftung70` rechnet beide Sichten: Nach dem Wortlaut entscheiden Uneinbringlichkeit und Verkauf, nach der Rechtsprechung ist ohne Kaduzierung die Haftung ausgeschlossen. `ausfall70_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Im Konkurs der Gesellschaft greift die Ausfallhaftung ohne Verkaufsversuch
**Art:** Ergänzung

**Wortlaut:** § 70 Abs 1 GmbHG: „Soweit eine Stammeinlage weder von den Zahlungspflichtigen eingebracht werden kann, noch durch Verkauf des Geschäftsanteiles gedeckt wird, haben die übrigen Gesellschafter den Fehlbetrag nach Verhältnis ihrer Stammeinlagen aufzubringen.“ (`NOR12023069`)

**Rechtsprechung:** OGH RS0103846, Entscheidungen von 1996 und 2000: »Im Konkurs über das Vermögen der Gesellschaft mit beschränkter Haftung bedarf es zum Wirksamwerden der Ausfallshaftung eines Gesellschafters zur Hereinbringung der Stammeinlage nach § 70 GmbHG keines Versuchs des Masseverwalters, den Geschäftsanteil des säumigen Gesellschafters im Kaduzierungsverfahren zu verwerten«

**Modell:** Nach dem Wortlaut ist ohne Verkauf offen, ob der Verkauf die Stammeinlage deckte (`offen`); nach der Rechtsprechung genügt im Konkurs der Gesellschaft die Uneinbringlichkeit (`besteht`). `ausfall70_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zu kurze Nachfrist (§ 66 Abs 1 Satz 2):** Welche Folge eine kürzere Nachfrist als ein Monat hat, sagt der Text nicht: Entweder ist das Verfahren unwirksam, oder es gilt die Mindestfrist. `ausschluss66` rechnet die Mindestfrist: Eine Erklärung vor deren Ablauf ist in beiden Lesarten ausgeschlossen, danach `offen` (`nachfrist66_zu_kurz`).
* **Rahmen der Fristen (§ 66 Abs 1, § 67 Abs 2 Satz 2, § 68 Abs 2 und 4):** Ob ein Ende am Samstag bleibt (§ 903 Satz 3 ABGB, `Regel.abgb903`) oder auf den Montag rückt (Art 5 EuFrÜb, `Regel.art5`), sagt der Text nicht; die Fristen geben dazwischen `offen` (`nachfrist66_samstag`, `zuschlag68_samstag`). Die fünf Jahre des § 67 Abs 1 sind ein Rückblick ohne Handlung; ob ein Ende an einem freien Tag verschoben wird, ist offen zwischen `Regel.keine` und `Regel.art5` (`zeitraum67_feiertag`).
* **Beginn des Monats (§ 68 Abs 2):** Ab wann der Monat für den Verkauf aus freier Hand läuft, sagt der Text nicht; der Beginn ist Eingabe von `verkaufsart68` (Lesart: der Tag, an dem die Voraussetzungen des Abs 1 vorliegen).
* **Verkauf aus freier Hand unter dem Bilanzwert (§ 68 Abs 2 Satz 1):** Satz 1 erlaubt ihn binnen des Monats ‚zum Bilanzwert‘ (ein ‚nur‘ steht nicht im Text), Abs 1 erlaubt den Verkauf allgemein; ob ein billigerer Verkauf binnen des Monats ausgeschlossen ist, sagt der Text nicht (`offen`).
* **Folge der Form (§ 66 Abs 2 Satz 1 zur Benachrichtigung, § 67 Abs 2 Satz 3, § 68 Abs 3):** Eine Folge nennt der Text nicht. Ohne rekommandiertes Schreiben bleibt die Vermutung des § 67 Abs 2 Satz 2 `offen` (`vermutung67`); die Benachrichtigung nach dem Ausschluss und der Versteigerer sind Tatfragen (`pflichtZurBenachrichtigung66`, `versteigererGenannt68`).
* **‚vor allen übrigen‘ (§ 69 Abs 1) und der unmittelbare Vormann:** Nach RS0060046 haftet der unmittelbare Vormann ohne den Vorbehalt des § 67 Abs 2 Satz 1. Ob ‚vor allen übrigen‘ eine Voraussetzung (zuerst beim Ausgeschlossenen) oder nur eine Reihenfolge ist, sagt der Text nicht; `haftetVor69` ist nur die Reihenfolge, keine Voraussetzung.
* **‚Erklärung der Ausschließung‘ und Zeitpunkt (§ 66 Abs 2):** Eine verspätete Zahlung nach Ablauf der Nachfrist, aber vor der Erklärung, ändert nach dem Text nichts am fruchtlosen Ablauf; das Modell folgt dem Text.

## Befunde

Das Modul `Kaduzierung66` bildet §§ 66 bis 71 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Androhung (`androhung66_beispiele`, `androhung66_mit_65`, `ausschluss66_und_4`):** Ein einziger Säumiger kann kaduziert werden (RS0110898); wer einen von zwei Säumigen ausnimmt oder kein rekommandiertes Schreiben verwendet, kann nicht ausschließen; bei rechtzeitiger Zahlung ist der Ausschluss ausgeschlossen (RS0059745), wie `Gesellschaftsvertrag4.bestimmungWiderDasGesetz4` eine Bestimmung gegen § 66 ausschließt. Mit einem Termin am Samstag und Zahlung am Montag ist die Befugnis `offen` (über `Stammeinlagen61.zahlungRechtzeitig65`).
* **Nachfrist (`nachfrist66_grenze`, `nachfrist66_feiertag`, `nachfrist66_samstag`, `nachfrist66_zu_kurz`):** Empfang am 8. 11. 2026: Eine Nachfrist bis 8. 12. genügt, bis 7. 12. nicht. Die Nachfrist bis zum Feiertag 8. 12. endet am 9. 12.: Zahlung am 9. 12. wendet den Ausschluss ab, eine Erklärung am 9. 12. ist zu früh, am 10. 12. wirksam. Nachfrist bis Samstag 5. 12.: Zahlung und Erklärung am Montag `offen`.
* **Ausschluss (`ausschluss66_beispiele`):** Ohne Erklärung kein Ausschluss (RS0060042); ein zu gering eingeforderter Betrag wendet ihn bezahlt ab (RS0060025); nicht durch die Geschäftsführer erklärt: ausgeschlossen.
* **Folgen (`verlust66_beispiele`):** Mit dem Ausschluss gehen Rechte und geleistete Einzahlungen verloren, die Haftung für den Rückstand und für weitere Einzahlungen nicht (§ 69).
* **Vormänner (`zeitraum67_feiertag`, `vormann67_beispiele`, `vermutung67_feiertag`, `erwerb67_grenze`):** Eingetragen bis 8. 12. 2021: Aufforderung am 8. 12. 2026 im Zeitraum, am 9. 12. `offen`, am 10. 12. nicht. Ohne wirksame Kaduzierung keine Haftung (RS0111451); der frühere Vormann haftet nur, wenn beim Nachfolger nicht zu erlangen; der unmittelbare ohne diesen Vorbehalt (RS0060046).
* **Verkauf (`verkauf68_feiertag`, `zuschlag68_feiertag`, `zuschlag68_samstag`, `erloes68_summe`, `erloes68_beispiele`):** Monat ab 8. 11. 2026 endet am 9. 12.; Verkauf aus freier Hand zum Bilanzwert am 9. 12. befugt, am 10. 12. ausgeschlossen. Versteigerung am 30. 11. 2026: Verweigerung am 9. 12. rechtzeitig, am 10. 12. gilt die Zustimmung als erteilt. Für alle Beträge verteilt sich der Erlös vollständig auf geschuldeten Betrag, unberichtigten Teil und Ausgeschlossenen.
* **Ausfallhaftung (`ausfall70_wortlaut_und_rechtsprechung`, `beitrag70_grenze`, `verhaeltnis63_und_70`, `gewinn70_beispiele`):** Fehlbetrag 3 000 Euro, Stammeinlagen der übrigen 6 000 und 4 000 Euro: 1 200 Euro vom Gesellschafter mit 4 000 Euro, ein Cent mehr nicht; fällt der andere aus, 3 000 Euro. Anders als § 63 Abs 2 (Bareinlagen) zählt § 70 die ganzen Stammeinlagen.
* **Kein Erlass (`erlass71_beispiele`, `erlass71_und_10`, `erlass71_und_63`):** Ein Erlass nach § 67 oder § 70 ist ganz wirkungslos, anders als § 10 Abs 6 (nur soweit zur Befriedigung der Gläubiger nötig: `Anmeldung9.unwirksamerTeil10`) und anders als § 63 Abs 3 (nur für einzelne Gesellschafter).

**Annahmen:**

* Kodierung wie `GmbHG.Stammeinlagen61`: Befugnis oder Rechtsfolge = `besteht`, ausdrücklich ausgeschlossen (‚unzulässig‘, ‚nur‘, ‚erst‘, ‚weder … noch‘) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Eine Wertung, die als Ausgang übergeben wird (Androhung, Kaduzierung), liest `alsWertung66` (`besteht` = `ja`, `ausgeschlossen` = `nein`, sonst `offen`).
* Beträge in Cent, Tage als `KalenderTag`. Monate rechnen mit `Datum.plusMonate` (Klemmregel am Monatsende), Jahre mit `Datum.plusJahre` (Jahrestag), acht Tage ab dem Tag der Versteigerung (der Tag selbst zählt nicht mit). Der Rahmen der Verschiebung ist offen zwischen `Regel.abgb903` und `Regel.art5` (bei § 67 Abs 1 zwischen `Regel.keine` und `Regel.art5`). Eine Erklärung oder ein Verkauf vor dem Beginn der Frist ist eine unmögliche Eingabe (`none`); Zahlungen vor dem Beginn sind rechtzeitig (RS0060084).
* Die ‚letzten fünf Jahre vor Erlassung der Einzahlungsaufforderung‘ rechnen vom letzten Tag der Eintragung des Vormanns fünf Jahre vorwärts; eingetragen am Tag der Aufforderung selbst ist `offen`.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 185 Mutanten, 135 gültig, 132 getötet, 3 überlebt, 50 ungültig. Der erste Lauf ließ 8 überleben; fünf davon (Gleichheit der Tage in `nachfristGenuegt66`, zweimal in `ausschluss66`, in `imZeitraum67` und in `vermutung67`) töten jetzt `nachfrist66_grenze`, `nachfrist66_feiertag`, `nachfrist66_zu_kurz`, `zeitraum67_feiertag` und `vermutung67_feiertag`. Die drei übrigen vertauschen nur die beiden Argumente eines Kleene-‚und‘ (`haftungDesVormanns67`, `vermutung67`, `verkaufMoeglich68`); `Wertung.und` ist symmetrisch, die Mutanten sind gleichwertig.

Ohne gültigen Werkzeug-Mutanten war `nachfristEnde66`. Handmutanten (Kopien außerhalb des Projekts): Rahmen nur § 903 ABGB, nur Art 5 EuFrÜb, `Regel.keine` statt § 903 ABGB und ein Tag Versatz. Alle 4 Handmutanten getötet (`nachfrist66_feiertag`, `nachfrist66_samstag`).

## Nicht modelliert

Nicht abgebildet sind der Ausschluss nach der Satzung aus wichtigem Grund (RS0102055), Konkurs und Exekution im Kaduzierungsverfahren (RS0114569 zur Anwendung im Konkurs, RS0114570, RS0004118, RS0110898 zur Exekution, RS0004085), die Feststellungsklage (RS0106488), die Ermächtigung im Innenverhältnis (RS0060009), die Revisionszulässigkeit (RS0042897), Gleichbehandlung, Nachschüsse, Pflegschaftsrecht und Verfassungsmäßigkeit (RS0060059, RS0042087, RS0048140, RS0103849, RS0103847), der Ausgleich nach der früheren AO (RS0052118), die Höhe der Verzugszinsen und die Durchführung der Versteigerung nach der Feilbietungsordnung.

Alle Stellen der §§ 66 bis 71 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 71 GmbHG, OGH RS0059745, RS0060042, RS0060025, RS0111451, RS0060046, RS0113645, RS0103846 | `androhung66_mit_65`, `nachfrist66_feiertag`, `zeitraum67_feiertag`, `erloes68_summe`, `ausfall70_wortlaut_und_rechtsprechung`, `verhaeltnis63_und_70`, `erlass71_und_10`

namespace AustrianLawLean.GmbHG.Kaduzierung66

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Stammeinlagen61 (ausWertung61)

/-- Ein Ausgang als Wertung, wo er Voraussetzung einer weiteren Folge ist: `besteht` = `ja`, `ausgeschlossen` = `nein`, sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def alsWertung66 : Ausgang → Wertung
  | .besteht => .ja
  | .ausgeschlossen => .nein
  | _ => .offen

/-! ## Androhung und Nachfrist (§ 66 Abs 1) -/

/-- **§ 66 Abs 1 Satz 1 und 3:** Kann die Gesellschaft diesem Gesellschafter den Ausschluss androhen? ‚Erfolgt die Einzahlung nicht rechtzeitig, so kann‘ die Gesellschaft androhen (Befugnis `besteht`, keine Pflicht: OGH RS0060009), ‚mittels rekommandierten Schreibens‘ (sonst `ausgeschlossen`: die Förmlichkeiten sind einzuhalten, OGH RS0114569). Einzelne Säumige auszunehmen ‚ist unzulässig‘; dann hat das Verfahren zu unterbleiben (OGH RS0059790): `ausgeschlossen`, wenn weniger Säumige angedroht werden als säumig sind. Hat dieser Gesellschafter rechtzeitig gezahlt, ist der zwangsweise Ausschluss ausgeschlossen (§ 66 ist der einzige Fall, OGH RS0059745). Offene Rechtzeitigkeit `offen`, feststehende Ausschlussgründe gehen vor. Mehr Angedrohte als Säumige oder kein Säumiger bei einem säumigen Gesellschafter: `none`. Ein einziger Säumiger genügt (OGH RS0110898).
    * @key p66/abs1/satz1
    * @key p66/abs1/satz3 -/
def androhung66 (einzahlungRechtzeitig : Wertung) (saeumige angedroht : Nat) (rekommandiert : Bool) : Option Ausgang :=
  if saeumige < angedroht then none
  else if einzahlungRechtzeitig = .ja then some .ausgeschlossen
  else if saeumige = 0 then none
  else if angedroht < saeumige || !rekommandiert then some .ausgeschlossen
  else if einzahlungRechtzeitig = .offen then some .offen
  else some .besteht

/-- **§ 66 Abs 1 Satz 2:** Der früheste Tag, auf den das Ende der Nachfrist gesetzt werden darf: ‚mindestens mit einem Monate vom Empfange der Aufforderung an‘ (`Datum.plusMonate`, Klemmregel am Monatsende).
    * @key p66/abs1/satz2 -/
def mindestnachfrist66 (empfang : KalenderTag) : Datum :=
  Datum.plusMonate empfang.val 1

/-- **§ 66 Abs 1 Satz 2:** Ist die gesetzte Nachfrist mindestens einen Monat lang? `some true` genau dann, wenn ihr Ende nicht vor `mindestnachfrist66` liegt. Ein Ende vor dem Empfang ist unmöglich: `none`.
    * @key p66/abs1/satz2 -/
def nachfristGenuegt66 (empfang nachfristEnde : KalenderTag) : Option Bool :=
  if nachfristEnde.val.toTag < empfang.val.toTag then none
  else some (decide ((mindestnachfrist66 empfang).toTag ≤ nachfristEnde.val.toTag))

/-- **§ 66 Abs 1 Satz 1 (Ende der Nachfrist, offener Rahmen):** Die Einzahlung ist eine Handlung des Gesellschafters: Sonntag und Feiertag verschieben (§ 903 Satz 3 ABGB); ob auch der Samstag verschiebt (Art 5 EuFrÜb), sagt der Text nicht (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key p66/abs1/satz1 -/
def nachfristEnde66 (k : Fristkalender) (tag : Datum) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k tag.toTag

/-! ## Ausschluss (§ 66 Abs 2) -/

/-- Der Ablauf eines Kaduzierungsverfahrens gegen einen Gesellschafter (Pflichtfelder, keine Voreinstellung). -/
structure Verfahren66 where
  /-- Ergebnis der Androhung (`androhung66`). -/
  androhung : Ausgang
  /-- Der eingeforderte Betrag ist in der Aufforderung bestimmt genannt (OGH RS0060025, Wertung). -/
  betragBestimmtGenannt : Wertung
  /-- Die Erklärung erfolgt durch die Geschäftsführer. -/
  durchDieGeschaeftsfuehrer : Bool
  /-- Tag des Empfangs der Aufforderung. -/
  empfang : KalenderTag
  /-- Das in der Aufforderung gesetzte Ende der Nachfrist. -/
  nachfristEnde : KalenderTag
  /-- Tag, an dem der genannte Betrag ganz gezahlt ist (`none`: nicht gezahlt). -/
  gezahltAm : Option KalenderTag
  /-- Tag der Erklärung des Ausschlusses (`none`: keine Erklärung). -/
  erklaerung : Option KalenderTag
  deriving DecidableEq

/-- **§ 66 Abs 2 Satz 1 und 2:** Ist der Gesellschafter wirksam ausgeschlossen (mit dem Verlust sämtlicher Rechte aus dem Geschäftsanteil und aller geleisteten Einzahlungen, `verlust66`)? Der Ausschluss tritt nicht von selbst ein, sondern setzt die Erklärung nach fruchtlosem Ablauf der Nachfrist voraus; die Bestimmung ist streng auszulegen (OGH RS0060042). Voraussetzungen (Kleene-‚und‘): Androhung befugt (`androhung66`), Betrag bestimmt genannt (RS0060025), Erklärung durch die Geschäftsführer, keine Zahlung des genannten Betrags bis zum Ende der Nachfrist (auch ein zu gering eingeforderter Betrag wendet bezahlt den Ausschluss ab, RS0060025) und Erklärung nach diesem Ende (beide Rahmen: `nachfristEnde66`). `besteht` bei `ja`, `ausgeschlossen` bei `nein`, sonst `offen`; ohne Erklärung `ausgeschlossen`. Ist die Nachfrist kürzer als ein Monat (`nachfristGenuegt66`), rechnet das Modell mit der Mindestfrist: Fehlt danach eine Voraussetzung, `ausgeschlossen`; sonst `offen` (Wortlautfrage: unwirksam oder Mindestfrist). Ende der Nachfrist oder Erklärung vor dem Empfang: `none`.
    * @key p66/abs2/satz1
    * @key p66/abs2/satz2 -/
def ausschluss66 (k : Fristkalender) (v : Verfahren66) : Option Ausgang :=
  if v.nachfristEnde.val.toTag < v.empfang.val.toTag then none
  else match v.erklaerung with
    | none => some .ausgeschlossen
    | some e =>
      if e.val.toTag < v.empfang.val.toTag then none
      else
        let genuegt := decide ((mindestnachfrist66 v.empfang).toTag ≤ v.nachfristEnde.val.toTag)
        let ende := nachfristEnde66 k (if genuegt then v.nachfristEnde.val else mindestnachfrist66 v.empfang)
        let fruchtlos : Wertung := match v.gezahltAm with
          | none => .ja
          | some z => Wertung.nicht (ende.rechtzeitig z.val.toTag)
        let w := Wertung.und (alsWertung66 v.androhung) (Wertung.und v.betragBestimmtGenannt
          (Wertung.und (Wertung.ofBool v.durchDieGeschaeftsfuehrer)
            (Wertung.und fruchtlos (Wertung.nicht (ende.rechtzeitig e.val.toTag)))))
        some (if genuegt then ausWertung61 w else if w = .nein then .ausgeschlossen else .offen)

/-- **§ 66 Abs 2 Satz 1 (Benachrichtigung):** Nach der Erklärung sind die Ausgeschlossenen ‚abermals mittels rekommandierten Schreibens zu benachrichtigen‘: Pflicht `besteht` nach der Erklärung, sonst ‚nicht geregelt‘. Eine Folge der Unterlassung nennt der Satz nicht (Tatfrage).
    * @key p66/abs2/satz1 -/
def pflichtZurBenachrichtigung66 (alsAusgeschlossenErklaert : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool alsAusgeschlossenErklaert)

/-- Was der Ausgeschlossene verlieren könnte (§ 66 Abs 2 Satz 2, § 69). -/
inductive Position66 where
  /-- Die Rechte aus dem Geschäftsanteil. -/
  | rechteAusDemGeschaeftsanteil
  /-- Die auf den Geschäftsanteil geleisteten Einzahlungen. -/
  | geleisteteEinzahlungen
  /-- Die Haftung für den rückständigen Betrag (§ 69 Abs 1). -/
  | haftungFuerDenRueckstand
  /-- Die Haftung für weitere Einzahlungen (§ 69 Abs 2). -/
  | haftungFuerWeitereEinzahlungen
  deriving DecidableEq, Repr

/-- **§ 66 Abs 2 Satz 2 und § 69:** Verliert der Gesellschafter die Position? Mit der Erklärung der Ausschließung ist der Verlust sämtlicher Rechte, namentlich aller geleisteten Einzahlungen, verbunden: Verlust so, wie der Ausschluss ausgeht (`ausschluss66`; ohne wirksamen Ausschluss kein Verlust, RS0060042). Die Haftung für den rückständigen Betrag (§ 69 Abs 1: ‚bleibt ungeachtet seines Ausschlusses … verhaftet‘) und für weitere Einzahlungen (§ 69 Abs 2: ‚nicht berührt‘) geht mit dem Ausschluss nicht verloren (`ausgeschlossen`); ohne Ausschluss sagt § 69 nichts.
    * @key p66/abs2/satz2
    * @key p69/abs1
    * @key p69/abs2 -/
def verlust66 (ausschluss : Ausgang) (p : Position66) : Ausgang :=
  match p with
  | .rechteAusDemGeschaeftsanteil | .geleisteteEinzahlungen => ausschluss
  | .haftungFuerDenRueckstand | .haftungFuerWeitereEinzahlungen => if ausschluss = .besteht then .ausgeschlossen else .nichtGeregelt

/-! ## Haftung der Vormänner (§ 67) -/

/-- **§ 67 Abs 1 (Ende des Zeitraums, offener Rahmen):** Fünf Jahre ab dem letzten Tag, an dem der Vormann im Firmenbuch verzeichnet war (`Datum.plusJahre`, Jahrestag); ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen `Regel.keine` und `Regel.art5`.
    * @key p67/abs1 -/
def fuenfJahreEnde67 (k : Fristkalender) (eingetragenBis : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusJahre eingetragenBis.val 5).toTag

/-- **§ 67 Abs 1:** War der Vormann ‚innerhalb der letzten fünf Jahre vor Erlassung der Einzahlungsaufforderung (§ 64)‘ als Gesellschafter im Firmenbuch verzeichnet? Er muss vor der Aufforderung eingetragen worden sein (am selben Tag `offen`) und die Aufforderung muss binnen fünf Jahren nach dem letzten Tag seiner Eintragung ergehen (`fuenfJahreEnde67`, `ja` bis zum frühesten Ende, `nein` nach dem spätesten). Kleene-‚und‘. Eintragung endet vor ihrem Beginn: `none`.
    * @key p67/abs1 -/
def imZeitraum67 (k : Fristkalender) (eingetragenSeit eingetragenBis aufforderung : KalenderTag) : Option Wertung :=
  if eingetragenBis.val.toTag < eingetragenSeit.val.toTag then none
  else
    let vorher : Wertung :=
      if eingetragenSeit.val.toTag < aufforderung.val.toTag then .ja
      else if eingetragenSeit.val.toTag = aufforderung.val.toTag then .offen else .nein
    some (Wertung.und vorher ((fuenfJahreEnde67 k eingetragenBis).rechtzeitig aufforderung.val.toTag))

/-- **§ 67 Abs 1 und Abs 2 Satz 1:** Haftet der Vormann auf Stufe `stufe` (0: unmittelbarer Vormann des Ausgeschlossenen, 1: dessen Vormann usw.) der Gesellschaft? Die Haftung setzt die wirksame Kaduzierung voraus (OGH RS0111451, notwendige Bedingung). Ein ‚früherer‘ Rechtsvorgänger (Stufe ab 1; der unmittelbare ist es nicht, OGH RS0060046) haftet ‚nur, soweit die Zahlung von dessen Rechtsnachfolger nicht zu erlangen ist‘ (notwendige Bedingung, Wertung, `vermutung67`). Fehlt eine Bedingung: `ausgeschlossen`. War er nicht im Zeitraum verzeichnet (`imZeitraum67`), haftet er nach Abs 1 nicht: ‚nicht geregelt‘. Sonst `besteht`, bei offener Wertung `offen`. Jeder Vormann haftet für sich (keine Solidarverpflichtung, OGH RS0042897).
    * @key p67/abs1
    * @key p67/abs2/satz1 -/
def haftungDesVormanns67 (kaduzierung : Ausgang) (imZeitraum : Wertung) (stufe : Nat) (beimNachfolgerNichtZuErlangen : Wertung) : Ausgang :=
  let bed := Wertung.und (alsWertung66 kaduzierung) (if 0 < stufe then beimNachfolgerNichtZuErlangen else .ja)
  if bed = .nein then .ausgeschlossen
  else if imZeitraum = .nein then .nichtGeregelt
  else if bed = .ja ∧ imZeitraum = .ja then .besteht
  else .offen

/-- **§ 67 Abs 1:** Wofür der Vormann haftet: der ‚nicht bezahlte Betrag der Stammeinlagen samt Verzugszinsen‘, auch die nach der Kaduzierung fällig gewordenen Beträge (OGH RS0109733), abzüglich dessen, was die Gesellschaft schon erlangt hat. Nichts offen oder mehr erlangt als offen: `none`.
    * @key p67/abs1 -/
def haftungsbetrag67 (rueckstandBeiKaduzierung spaeterFaellig verzugszinsen erlangt : Nat) : Option Nat :=
  let s := rueckstandBeiKaduzierung + spaeterFaellig + verzugszinsen
  if s = 0 ∨ s < erlangt then none else some (s - erlangt)

/-- **§ 67 Abs 2 Satz 2 (Ende des Monats, offener Rahmen):** Ein Monat ab der Benachrichtigung des Rechtsvorgängers (`Datum.plusMonate`); die Zahlung ist eine Handlung des Nachfolgers: zwischen `Regel.abgb903` und `Regel.art5`.
    * @key p67/abs2/satz2 -/
def monatEnde67 (k : Fristkalender) (benachrichtigung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate benachrichtigung.val 1).toTag

/-- **§ 67 Abs 2 Satz 2 und 3:** Ist am Tag `stichtag` anzunehmen, dass die Zahlung vom Rechtsnachfolger nicht zu erlangen ist? ‚Bis zum Beweise des Gegenteils‘, wenn er binnen eines Monats, nachdem er aufgefordert und der Rechtsvorgänger hievon benachrichtigt worden war, nicht gezahlt hat (Kleene-‚und‘: Monat abgelaufen, keine Zahlung binnen des Monats, Gegenteil nicht bewiesen). Satz 3 verlangt rekommandierte Schreiben, nennt aber keine Folge: ohne sie bleibt eine sonst eintretende Vermutung `offen`. Benachrichtigung vor der Aufforderung oder Stichtag vor der Benachrichtigung: `none`.
    * @key p67/abs2/satz2
    * @key p67/abs2/satz3 -/
def vermutung67 (k : Fristkalender) (aufforderung benachrichtigung stichtag : KalenderTag) (zahlungDesNachfolgers : Option KalenderTag)
    (rekommandiert : Bool) (gegenteilBewiesen : Wertung) : Option Wertung :=
  if benachrichtigung.val.toTag < aufforderung.val.toTag ∨ stichtag.val.toTag < benachrichtigung.val.toTag then none
  else
    let e := monatEnde67 k benachrichtigung
    let keineZahlung : Wertung := match zahlungDesNachfolgers with
      | none => .ja
      | some z => Wertung.nicht (e.rechtzeitig z.val.toTag)
    let w := Wertung.und (Wertung.nicht (e.rechtzeitig stichtag.val.toTag)) (Wertung.und keineZahlung (Wertung.nicht gegenteilBewiesen))
    some (if !rekommandiert && w = .ja then .offen else w)

/-- **§ 67 Abs 3:** Der Rechtsvorgänger erwirbt ‚gegen Zahlung des geschuldeten Betrages‘ den Geschäftsanteil: `besteht` bei voller Zahlung, bei teilweiser ‚nicht geregelt‘. Nichts geschuldet oder mehr gezahlt als geschuldet: `none`.
    * @key p67/abs3 -/
def erwerb67 (geschuldet gezahlt : Nat) : Option Ausgang :=
  if geschuldet = 0 ∨ geschuldet < gezahlt then none
  else some (if gezahlt = geschuldet then .besteht else .nichtGeregelt)

/-! ## Verkauf des Geschäftsanteils (§ 68) -/

/-- **§ 68 Abs 1:** Ist die Zahlung des Rückstands von Rechtsvorgängern nicht zu erlangen oder sind keine vorhanden, ‚so kann die Gesellschaft den Geschäftsanteil verkaufen‘ (Befugnis `besteht`). Vorausgesetzt ist der wirksame Ausschluss (der Text spricht vom Geschäftsanteil des Ausgeschlossenen; Annahme, wie RS0111451 bei § 67). Kleene-‚und‘; fehlt eine Voraussetzung, ‚nicht geregelt‘.
    * @key p68/abs1 -/
def verkaufMoeglich68 (kaduzierung : Ausgang) (rechtsvorgaengerVorhanden : Bool) (vonRechtsvorgaengernNichtZuErlangen : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (alsWertung66 kaduzierung) (if rechtsvorgaengerVorhanden then vonRechtsvorgaengernNichtZuErlangen else .ja))

/-- Die Art des Verkaufs (§ 68 Abs 2). -/
inductive Verkaufsart68 where
  | ausFreierHand
  | oeffentlicheVersteigerung
  deriving DecidableEq, Repr

/-- **§ 68 Abs 2 (Ende des Monats, offener Rahmen):** Ein Monat ab dem Beginn (`Datum.plusMonate`); der Verkauf ist eine Handlung der Gesellschaft: zwischen `Regel.abgb903` und `Regel.art5`.
    * @key p68/abs2/satz1 -/
def monatEnde68 (k : Fristkalender) (beginn : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate beginn.val 1).toTag

/-- **§ 68 Abs 2 Satz 1 und 2:** Darf die Gesellschaft auf diese Art am Tag `verkauf` verkaufen? Die öffentliche Versteigerung ist immer befugt (Abs 1, nach dem Monat ‚nur‘ sie). Aus freier Hand ‚innerhalb eines Monats‘ zu einem Preis, der den Bilanzwert ‚mindestens erreicht‘: `besteht`; nach dem spätesten Ende des Monats ‚nur‘ Versteigerung: `ausgeschlossen`; im offenen Rahmen `offen`; binnen des Monats unter dem Bilanzwert `offen` (Wortlautfrage). Der Beginn des Monats nennt der Text nicht (Eingabe). Ein Verkauf vor dem Beginn: `none`.
    * @key p68/abs2/satz1
    * @key p68/abs2/satz2 -/
def verkaufsart68 (k : Fristkalender) (art : Verkaufsart68) (beginn verkauf : KalenderTag) (preis bilanzwert : Nat) : Option Ausgang :=
  if verkauf.val.toTag < beginn.val.toTag then none
  else match art with
    | .oeffentlicheVersteigerung => some .besteht
    | .ausFreierHand =>
      some (match (monatEnde68 k beginn).rechtzeitig verkauf.val.toTag with
        | .nein => .ausgeschlossen
        | .offen => .offen
        | .ja => if bilanzwert ≤ preis then .besteht else .offen)

/-- Wer die Versteigerung bewirkt (§ 68 Abs 3). -/
inductive Versteigerer68 where
  | hiezuBefugtesOrgan
  | handelsmakler
  | gericht
  | andererVersteigerer
  deriving DecidableEq, Repr

/-- **§ 68 Abs 3:** Ist der Versteigerer einer der genannten (befugtes Organ, Handelsmakler, Gericht)? Tatfrage; eine Folge nennt der Absatz nicht.
    * @key p68/abs3 -/
def versteigererGenannt68 : Versteigerer68 → Bool
  | .andererVersteigerer => false
  | _ => true

/-- **OGH RS0060050:** Ein Einflussrecht auf die Versteigerungsbedingungen hat der Ausgeschlossene ‚nur insoweit‘, als die Bedingungen die Grundsätze einer öffentlichen Versteigerung oder die Feilbietungsordnung verletzen (Wertung; der Rechtssatz gibt das Recht in diesem Umfang selbst: `ja` `besteht`, `nein` `ausgeschlossen`). Den Ausrufungspreis kann er nicht bekämpfen: `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 68 Abs 3. -/
def einflussAufBedingungen68 (nurAusrufungspreis : Bool) (grundsaetzeOderFeilbietungsordnungVerletzt : Wertung) : Ausgang :=
  if nurAusrufungspreis then .ausgeschlossen else ausWertung61 grundsaetzeOderFeilbietungsordnungVerletzt

/-- Was die Gesellschaft zum Zuschlag erklärt hat (§ 68 Abs 4). -/
inductive Zustimmung68 where
  /-- Sie hat zugestimmt. -/
  | erteilt
  /-- Sie hat den Ersteher am Tag `benachrichtigt` von der Verweigerung benachrichtigt. -/
  | verweigert (benachrichtigt : KalenderTag)
  /-- Bis zum Tag `stichtag` keine Erklärung. -/
  | keineErklaerung (stichtag : KalenderTag)
  deriving DecidableEq

/-- **§ 68 Abs 4 Satz 2 (Ende der acht Tage, offener Rahmen):** Acht Tage nach dem Tag der Versteigerung (der Tag selbst zählt nicht); die Benachrichtigung ist eine Handlung der Gesellschaft: zwischen `Regel.abgb903` und `Regel.art5`.
    * @key p68/abs4/satz2 -/
def achtTageEnde68 (k : Fristkalender) (versteigerung : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (versteigerung.val.toTag + 8)

/-- **§ 68 Abs 4:** Ist der Zuschlag wirksam? Er ‚erlangt erst Wirksamkeit, wenn die Gesellschaft … zustimmt‘ (die Folge nennt der Satz: mit Zustimmung `besteht`). Die Zustimmung ‚gilt als erteilt‘, wenn der Ersteher nicht binnen acht Tagen von der Verweigerung benachrichtigt wird: Verweigerung bis zum frühesten Ende `ausgeschlossen`, nach dem spätesten `besteht`, dazwischen `offen`; ohne Erklärung am Stichtag bis zum frühesten Ende noch nicht wirksam (`ausgeschlossen`, ‚erst‘), danach `besteht`. Tage vor der Versteigerung: `none`.
    * @key p68/abs4/satz1
    * @key p68/abs4/satz2 -/
def zuschlagWirksam68 (k : Fristkalender) (versteigerung : KalenderTag) (z : Zustimmung68) : Option Ausgang :=
  let r (t : KalenderTag) : Option Ausgang :=
    if t.val.toTag < versteigerung.val.toTag then none
    else some (match (achtTageEnde68 k versteigerung).rechtzeitig t.val.toTag with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)
  match z with
  | .erteilt => some .besteht
  | .verweigert b => r b
  | .keineErklaerung s => r s

/-- Die Verteilung eines Erlöses nach § 68 Abs 5 (Beträge in Cent). -/
structure Verteilung68 where
  /-- Auf den geschuldeten Betrag. -/
  aufDenGeschuldetenBetrag : Nat
  /-- Auf den noch unberichtigten Teil der Stammeinlage. -/
  aufDieStammeinlage : Nat
  /-- An den ausgeschlossenen Gesellschafter. -/
  anDenAusgeschlossenen : Nat
  deriving DecidableEq, Repr

/-- **§ 68 Abs 5 Satz 1 und 3:** Der Erlös deckt zuerst den geschuldeten Betrag; ein Überschuss wird ‚zunächst auf den noch unberichtigten Teil der Stammeinlage in Anrechnung‘ gebracht, ein ‚weiter gehender Überschuß fließt dem ausgeschlossenen Gesellschafter zu‘. Kein geschuldeter Betrag: `none`.
    * @key p68/abs5/satz1
    * @key p68/abs5/satz3 -/
def erloesverteilung68 (erloes geschuldet unberichtigt : Nat) : Option Verteilung68 :=
  if geschuldet = 0 then none
  else
    let a := min erloes geschuldet
    let b := min (erloes - a) unberichtigt
    some ⟨a, b, erloes - a - b⟩

/-- **§ 68 Abs 5 Satz 2 und § 69:** Wofür der Ausgeschlossene nach dem Verkauf noch haftet: der vom Erlös nicht gedeckte Teil des geschuldeten Betrags (§ 69 Abs 1) und der unberichtigte Teil der Stammeinlage (§ 69 Abs 2), dieser vermindert ‚um diesen Betrag‘ (die Anrechnung nach Satz 1). `none` wie `erloesverteilung68`.
    * @key p68/abs5/satz2 -/
def restschuldNachVerkauf68 (erloes geschuldet unberichtigt : Nat) : Option Nat :=
  (erloesverteilung68 erloes geschuldet unberichtigt).map fun v =>
    (geschuldet - v.aufDenGeschuldetenBetrag) + (unberichtigt - v.aufDieStammeinlage)

/-! ## Reihenfolge der Haftung (§ 69 Abs 1, § 67 Abs 2, § 70 Abs 1) -/

/-- Wer für den Rückstand haftet. -/
inductive Schuldner69 where
  /-- Der ausgeschlossene Gesellschafter. -/
  | ausgeschlossener
  /-- Ein Vormann auf der Stufe `stufe` (0: unmittelbarer). -/
  | vormann (stufe : Nat)
  /-- Die übrigen Gesellschafter (§ 70). -/
  | uebrigeGesellschafter
  deriving DecidableEq, Repr

/-- **§ 69 Abs 1 mit § 67 Abs 2 Satz 1 und § 70 Abs 1:** Haftet `a` vor `b`? Der Ausgeschlossene ‚vor allen übrigen‘; ein späterer Vormann vor einem früheren (§ 67 Abs 2 Satz 1); Vormänner als Zahlungspflichtige vor den übrigen Gesellschaftern (§ 70 Abs 1: ‚weder von den Zahlungspflichtigen eingebracht‘). Eine Reihenfolge, keine Voraussetzung (Wortlautfrage zum unmittelbaren Vormann).
    * @key p69/abs1 -/
def haftetVor69 : Schuldner69 → Schuldner69 → Bool
  | .ausgeschlossener, .ausgeschlossener => false
  | .ausgeschlossener, _ => true
  | .vormann i, .vormann j => decide (i < j)
  | .vormann _, .uebrigeGesellschafter => true
  | _, _ => false

/-! ## Ausfallhaftung der übrigen Gesellschafter (§ 70) -/

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht70 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 70 Abs 1:** Greift die Ausfallhaftung der übrigen Gesellschafter? ‚Soweit eine Stammeinlage weder von den Zahlungspflichtigen eingebracht werden kann, noch durch Verkauf des Geschäftsanteiles gedeckt wird‘. Nach dem Wortlaut: nach einem Verkauf entscheidet die Uneinbringlichkeit (Wertung: `besteht`, ‚nicht geregelt‘, `offen`); ohne Verkauf ist offen, ob der Verkauf gedeckt hätte (`offen`, ‚nicht geregelt‘ bei einbringlicher Einlage). Nach der Rechtsprechung setzt die Haftung die Kaduzierung voraus (OGH RS0113645: ohne sie `ausgeschlossen`), und im Konkurs der Gesellschaft genügt ohne Verkaufsversuch der Nachweis der Uneinbringlichkeit (OGH RS0103846). Siehe Spannungen. Eine Bürgschaft für Schulden der Gesellschaft befreit nicht (OGH RS0060053) und ist deshalb keine Eingabe.
    * @key p70/abs1 -/
def ausfallhaftung70 (s : Sicht70) (konkursDerGesellschaft : Bool) (kaduziert : Wertung) (vonDenZahlungspflichtigenNichtEinzubringen : Wertung)
    (verkauft : Bool) : Ausgang :=
  let ohneVerkauf : Ausgang := if vonDenZahlungspflichtigenNichtEinzubringen = .nein then .nichtGeregelt else .offen
  match s with
  | .wortlaut => if verkauft then folgeWenn vonDenZahlungspflichtigenNichtEinzubringen else ohneVerkauf
  | .rechtsprechung =>
    let innen := if verkauft || konkursDerGesellschaft then folgeWenn vonDenZahlungspflichtigenNichtEinzubringen else ohneVerkauf
    match kaduziert with
    | .nein => .ausgeschlossen
    | .ja => innen
    | .offen => if innen = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 70 Abs 1 (Fehlbetrag):** Der Teil der Stammeinlage in Cent, der weder von den Zahlungspflichtigen eingebracht noch durch den Verkauf gedeckt ist. Stammeinlage null oder mehr eingebracht und gedeckt als die Stammeinlage: `none`.
    * @key p70/abs1 -/
def fehlbetrag70 (stammeinlage eingebracht durchVerkaufGedeckt : Nat) : Option Nat :=
  if stammeinlage = 0 ∨ stammeinlage < eingebracht + durchVerkaufGedeckt then none
  else some (stammeinlage - eingebracht - durchVerkaufGedeckt)

/-- **§ 70 Abs 1 und 2:** Ist der vom Gesellschafter verlangte Beitrag innerhalb seines Anteils am Fehlbetrag ‚nach Verhältnis ihrer Stammeinlagen‘? Grundlage ist die eigene Stammeinlage im Verhältnis zur Summe der Stammeinlagen der übrigen Gesellschafter, von denen der Beitrag zu erlangen ist (Abs 2: Beiträge, die von einzelnen nicht zu erlangen sind, werden auf die übrigen verteilt); `andere` sind die anderen übrigen Gesellschafter mit Stammeinlage und ‚zu erlangen‘. Kreuzmultiplikation (`Kapitalerhoehung52.imVerhaeltnis52`): innerhalb `besteht`, darüber ‚nicht geregelt‘. Eigene Stammeinlage null oder kein Fehlbetrag: `none`.
    * @key p70/abs1
    * @key p70/abs2 -/
def beitrag70 (eigeneStammeinlage : Nat) (andere : List (Nat × Bool)) (fehlbetrag begehrt : Nat) : Option Ausgang :=
  if eigeneStammeinlage = 0 then none
  else
    let summe := eigeneStammeinlage + Gesellschaftsvertrag4.summe6 ((andere.filter (·.2)).map (·.1))
    (Kapitalerhoehung52.imVerhaeltnis52 eigeneStammeinlage summe fehlbetrag begehrt).map fun v =>
      if v then .besteht else .nichtGeregelt

/-- **§ 70 Abs 3 Satz 1:** Falls der Geschäftsanteil nicht verkauft worden ist, erwerben die Gesellschafter ‚im Verhältnisse ihrer Beitragsleistung‘ einen Anspruch auf den Gewinn und Liquidationserlös des Geschäftsanteils: innerhalb des Anteils `besteht`, darüber und nach einem Verkauf ‚nicht geregelt‘. Keine Beiträge, ein eigener über der Summe oder kein Betrag: `none`.
    * @key p70/abs3/satz1 -/
def anspruchAufGewinn70 (verkauft : Bool) (eigenerBeitrag summeBeitraege gewinnOderErloes begehrt : Nat) : Option Ausgang :=
  (Kapitalerhoehung52.imVerhaeltnis52 eigenerBeitrag summeBeitraege gewinnOderErloes begehrt).map fun v =>
    if verkauft || !v then .nichtGeregelt else .besteht

/-- **§ 70 Abs 3 Satz 2:** Bei nachträglichem Verkauf sind aus dem Erlös zuerst die geleisteten Beiträge zurückzuerstatten, ein Überschuss ist ‚nach Vorschrift des § 68, Absatz 5‘ zu verwenden: dieselbe Rechnung wie `erloesverteilung68` mit den Beiträgen an der Stelle des geschuldeten Betrags. Keine Beiträge: `none`.
    * @key p70/abs3/satz2 -/
def nachtraeglicherVerkauf70 (erloes beitraege unberichtigt : Nat) : Option Verteilung68 :=
  erloesverteilung68 erloes beitraege unberichtigt

/-! ## Kein Erlass (§ 71) -/

/-- Welche Verpflichtung erlassen werden soll. -/
inductive Verpflichtung71 where
  /-- Die Haftung eines Vormanns nach § 67. -/
  | haftungDesVormanns67
  /-- Die Ausfallhaftung nach § 70. -/
  | ausfallhaftung70
  /-- Eine andere Verpflichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 71:** Die in § 67 und § 70 bezeichneten Verpflichtungen ‚können weder ganz noch teilweise erlassen werden‘: `ausgeschlossen` für jeden Betrag; für andere Verpflichtungen sagt § 71 nichts. Erlass von null oder über der Verpflichtung: `none`.
    * @key p71/t1 -/
def erlass71 (v : Verpflichtung71) (betragDerVerpflichtung erlassen : Nat) : Option Ausgang :=
  if erlassen = 0 ∨ betragDerVerpflichtung < erlassen then none
  else some (match v with
    | .andere => .nichtGeregelt
    | _ => .ausgeschlossen)

/-! ## Sätze -/

/-- § 66 Abs 1 Satz 1 und 3: Ein einziger Säumiger, rekommandiert angedroht: Befugnis (RS0110898); einer von zwei ausgenommen: ausgeschlossen; ohne rekommandiertes Schreiben ausgeschlossen; rechtzeitig gezahlt: ausgeschlossen (RS0059745); Rechtzeitigkeit offen: `offen`, aber ein ausgenommener Säumiger geht vor; unmögliche Zahlen `none`. -/
theorem androhung66_beispiele :
    androhung66 .nein 1 1 true = some .besteht ∧ androhung66 .nein 2 2 true = some .besteht ∧
    androhung66 .nein 2 1 true = some .ausgeschlossen ∧ androhung66 .nein 2 2 false = some .ausgeschlossen ∧
    androhung66 .ja 0 0 true = some .ausgeschlossen ∧ androhung66 .offen 2 2 true = some .offen ∧
    androhung66 .offen 2 1 true = some .ausgeschlossen ∧ androhung66 .nein 1 2 true = none ∧
    androhung66 .nein 0 0 true = none := by decide

/-- **Zusammenspiel mit `GmbHG.Stammeinlagen61` (§ 65 und § 66):** Termin am Samstag, 5. 12. 2026: Zahlung am Montag ist `offen` rechtzeitig, die Befugnis zur Androhung daher `offen`; Zahlung am Dienstag verspätet: Befugnis. -/
theorem androhung66_mit_65 :
    androhung66 (Stammeinlagen61.zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 7)) 1 1 true = some .offen ∧
    androhung66 (Stammeinlagen61.zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 8)) 1 1 true = some .besteht ∧
    androhung66 (Stammeinlagen61.zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 5)) 1 1 true = some .ausgeschlossen := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 66 und § 4 Abs 2, RS0059745):** Ohne Säumnis ist der zwangsweise Ausschluss ausgeschlossen, und eine Bestimmung des Vertrags, die ihn dennoch vorsieht, widerspricht dem GmbHG und ist nach `Gesellschaftsvertrag4.bestimmungWiderDasGesetz4` ausgeschlossen. Kein Widerspruch. -/
theorem ausschluss66_und_4 :
    androhung66 .ja 0 0 true = some .ausgeschlossen ∧ androhung66 .ja 3 3 true = some .ausgeschlossen ∧
    Gesellschaftsvertrag4.bestimmungWiderDasGesetz4 .ja = .ausgeschlossen := by decide

/-- **Grenze (§ 66 Abs 1 Satz 2):** Empfang am 8. 11. 2026: Nachfrist bis 8. 12. genügt, bis 7. 12. nicht; Empfang am 31. 1. 2026: bis 28. 2. genügt (Klemmregel); ein Ende vor dem Empfang `none`, am Tag des Empfangs zu kurz. -/
theorem nachfrist66_grenze :
    nachfristGenuegt66 (kt 2026 11 8) (kt 2026 12 8) = some true ∧
    nachfristGenuegt66 (kt 2026 11 8) (kt 2026 12 7) = some false ∧
    nachfristGenuegt66 (kt 2026 1 31) (kt 2026 2 28) = some true ∧
    nachfristGenuegt66 (kt 2026 1 31) (kt 2026 2 27) = some false ∧
    nachfristGenuegt66 (kt 2026 11 8) (kt 2026 11 7) = none ∧
    nachfristGenuegt66 (kt 2026 11 8) (kt 2026 11 8) = some false := by decide +kernel

/-- Ein Muster-Verfahren: befugte Androhung, Betrag genannt, durch die Geschäftsführer, Empfang am 8. 11. 2026, Nachfrist bis zum Feiertag 8. 12. 2026, nicht gezahlt, Erklärung am Tag `e`. -/
def musterVerfahren66 (e : KalenderTag) : Verfahren66 :=
  { androhung := .besteht, betragBestimmtGenannt := .ja, durchDieGeschaeftsfuehrer := true,
    empfang := kt 2026 11 8, nachfristEnde := kt 2026 12 8, gezahltAm := none, erklaerung := some e }

/-- **§ 66, Nachfrist bis zu einem Feiertag:** Die Nachfrist bis Dienstag, 8. 12. 2026 (Feiertag) endet in beiden Rahmen am 9. 12. Erklärung am 9. 12.: zu früh (ausgeschlossen); am 10. 12.: Ausschluss. Zahlung am 9. 12. wendet ihn ab, Zahlung am 10. 12. nicht; Erklärung vor dem Empfang `none`, am Tag des Empfangs zu früh. -/
theorem nachfrist66_feiertag :
    nachfristEnde66 (argKalender .offen) ⟨2026, 12, 8⟩ = .am (tagNr 2026 12 9) ∧
    ausschluss66 (argKalender .offen) (musterVerfahren66 (kt 2026 12 9)) = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) (musterVerfahren66 (kt 2026 12 10)) = some .besteht ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with gezahltAm := some (kt 2026 12 9) } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with gezahltAm := some (kt 2026 12 10) } = some .besteht ∧
    ausschluss66 (argKalender .offen) (musterVerfahren66 (kt 2026 11 7)) = none ∧
    ausschluss66 (argKalender .offen) (musterVerfahren66 (kt 2026 11 8)) = some .ausgeschlossen := by decide +kernel

/-- **§ 66, Nachfrist bis Samstag (offener Rahmen):** Empfang am 5. 11. 2026, Nachfrist bis Samstag, 5. 12. 2026: Erklärung am Montag, 7. 12., `offen`, am Dienstag Ausschluss; Zahlung am Montag und Erklärung am Dienstag: `offen`; Zahlung am Samstag wendet ab. -/
theorem nachfrist66_samstag :
    nachfristEnde66 (argKalender .offen) ⟨2026, 12, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 7) with empfang := kt 2026 11 5, nachfristEnde := kt 2026 12 5 } = some .offen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 8) with empfang := kt 2026 11 5, nachfristEnde := kt 2026 12 5 } = some .besteht ∧
    ausschluss66 (argKalender .offen)
      { musterVerfahren66 (kt 2026 12 8) with empfang := kt 2026 11 5, nachfristEnde := kt 2026 12 5, gezahltAm := some (kt 2026 12 7) } = some .offen ∧
    ausschluss66 (argKalender .offen)
      { musterVerfahren66 (kt 2026 12 8) with empfang := kt 2026 11 5, nachfristEnde := kt 2026 12 5, gezahltAm := some (kt 2026 12 5) } = some .ausgeschlossen := by
  decide +kernel

/-- **§ 66 Abs 1 Satz 2, zu kurze Nachfrist (Wortlautfrage):** Empfang am 8. 11. 2026, Nachfrist nur bis 1. 12.: Erklärung am 2. 12. oder am 9. 12. (vor Ablauf der Mindestfrist, verschoben vom Feiertag) ausgeschlossen; am 10. 12. `offen` (unwirksam oder Mindestfrist); Zahlung am 9. 12. wendet ab; eine Nachfrist, die am Tag des Empfangs endet, ebenso `offen`. -/
theorem nachfrist66_zu_kurz :
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 2) with nachfristEnde := kt 2026 12 1 } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 9) with nachfristEnde := kt 2026 12 1 } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with nachfristEnde := kt 2026 12 1 } = some .offen ∧
    ausschluss66 (argKalender .offen)
      { musterVerfahren66 (kt 2026 12 10) with nachfristEnde := kt 2026 12 1, gezahltAm := some (kt 2026 12 9) } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with nachfristEnde := kt 2026 11 8 } = some .offen := by
  decide +kernel

/-- § 66 Abs 2: Ohne Erklärung kein Ausschluss (RS0060042); Betrag nicht genannt (RS0060025), nicht durch die Geschäftsführer oder ohne befugte Androhung: ausgeschlossen; offene Androhung oder offene Nennung: `offen`. -/
theorem ausschluss66_beispiele :
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with erklaerung := none } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with betragBestimmtGenannt := .nein } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with durchDieGeschaeftsfuehrer := false } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with androhung := .ausgeschlossen } = some .ausgeschlossen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with androhung := .offen } = some .offen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with betragBestimmtGenannt := .offen } = some .offen ∧
    ausschluss66 (argKalender .offen) { musterVerfahren66 (kt 2026 12 10) with nachfristEnde := kt 2026 11 7 } = none ∧
    pflichtZurBenachrichtigung66 true = .besteht ∧ pflichtZurBenachrichtigung66 false = .nichtGeregelt := by decide +kernel

/-- § 66 Abs 2 Satz 2 und § 69: Mit dem Ausschluss gehen Rechte und Einzahlungen verloren, die Haftung für Rückstand und weitere Einzahlungen nicht; ohne Ausschluss kein Verlust, § 69 sagt dann nichts; offen bleibt offen. -/
theorem verlust66_beispiele :
    verlust66 .besteht .rechteAusDemGeschaeftsanteil = .besteht ∧ verlust66 .besteht .geleisteteEinzahlungen = .besteht ∧
    verlust66 .besteht .haftungFuerDenRueckstand = .ausgeschlossen ∧ verlust66 .besteht .haftungFuerWeitereEinzahlungen = .ausgeschlossen ∧
    verlust66 .ausgeschlossen .geleisteteEinzahlungen = .ausgeschlossen ∧ verlust66 .ausgeschlossen .haftungFuerDenRueckstand = .nichtGeregelt ∧
    verlust66 .offen .rechteAusDemGeschaeftsanteil = .offen := by decide

/-- **§ 67 Abs 1, Ende auf einem Feiertag (offener Rahmen):** Eingetragen vom 1. 3. 2018 bis 8. 12. 2021: Die fünf Jahre enden rechnerisch am Feiertag 8. 12. 2026 (ohne Verschiebung) oder am 9. 12. (Art 5 EuFrÜb). Aufforderung am 8. 12. 2026 im Zeitraum, am 9. 12. `offen`, am 10. 12. nicht; eingetragen erst am Tag der Aufforderung `offen`, danach `nein`; Ende vor Beginn `none`, eine Eintragung von einem Tag genügt. -/
theorem zeitraum67_feiertag :
    fuenfJahreEnde67 (argKalender .offen) (kt 2021 12 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    imZeitraum67 (argKalender .offen) (kt 2018 3 1) (kt 2021 12 8) (kt 2026 12 8) = some .ja ∧
    imZeitraum67 (argKalender .offen) (kt 2018 3 1) (kt 2021 12 8) (kt 2026 12 9) = some .offen ∧
    imZeitraum67 (argKalender .offen) (kt 2018 3 1) (kt 2021 12 8) (kt 2026 12 10) = some .nein ∧
    imZeitraum67 (argKalender .offen) (kt 2022 1 10) (kt 2023 1 1) (kt 2022 1 10) = some .offen ∧
    imZeitraum67 (argKalender .offen) (kt 2022 1 11) (kt 2023 1 1) (kt 2022 1 10) = some .nein ∧
    imZeitraum67 (argKalender .offen) (kt 2022 1 9) (kt 2023 1 1) (kt 2022 1 10) = some .ja ∧
    imZeitraum67 (argKalender .offen) (kt 2023 1 1) (kt 2022 1 1) (kt 2022 1 10) = none ∧
    imZeitraum67 (argKalender .offen) (kt 2022 1 1) (kt 2022 1 1) (kt 2022 1 10) = some .ja := by decide +kernel

/-- § 67 Abs 1 und 2 Satz 1: Der unmittelbare Vormann haftet bei wirksamer Kaduzierung im Zeitraum ohne Vorbehalt (RS0060046); der frühere nur, wenn beim Nachfolger nicht zu erlangen; ohne wirksame Kaduzierung ausgeschlossen (RS0111451); außerhalb des Zeitraums ‚nicht geregelt‘; offene Wertungen `offen`. -/
theorem vormann67_beispiele :
    haftungDesVormanns67 .besteht .ja 0 .nein = .besteht ∧ haftungDesVormanns67 .besteht .ja 1 .nein = .ausgeschlossen ∧
    haftungDesVormanns67 .besteht .ja 1 .ja = .besteht ∧ haftungDesVormanns67 .besteht .ja 2 .offen = .offen ∧
    haftungDesVormanns67 .ausgeschlossen .ja 0 .ja = .ausgeschlossen ∧ haftungDesVormanns67 .besteht .nein 0 .ja = .nichtGeregelt ∧
    haftungDesVormanns67 .offen .ja 0 .ja = .offen ∧ haftungDesVormanns67 .besteht .offen 0 .ja = .offen ∧
    haftungDesVormanns67 .ausgeschlossen .nein 0 .ja = .ausgeschlossen := by decide

/-- **Grenze (§ 67 Abs 1, Haftungsbetrag, RS0109733):** Rückstand 2 000 Euro, später fällig 1 000 Euro, Zinsen 50 Euro, erlangt 500 Euro: 2 550 Euro; erlangt alles: 0; ein Cent mehr erlangt oder nichts offen: `none`. -/
theorem haftungsbetrag67_grenze :
    haftungsbetrag67 200000 100000 5000 50000 = some 255000 ∧ haftungsbetrag67 200000 100000 5000 305000 = some 0 ∧
    haftungsbetrag67 200000 100000 5000 305001 = none ∧ haftungsbetrag67 0 0 0 0 = none := by decide

/-- **§ 67 Abs 2 Satz 2, Fristende auf einem Feiertag:** Aufforderung am 2. 11. 2026, Benachrichtigung am 8. 11.: Der Monat endet am Feiertag 8. 12. und rückt auf den 9. 12. Am 9. 12. ist nichts anzunehmen, am 10. 12. ist anzunehmen, dass nicht zu erlangen ist; Zahlung am 9. 12. schließt die Vermutung aus, am 10. 12. nicht; Gegenbeweis schließt aus; ohne rekommandierte Schreiben `offen`; unmögliche Tage `none`; Aufforderung und Benachrichtigung am selben Tag genügen. -/
theorem vermutung67_feiertag :
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 9) none true .nein = some .nein ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) none true .nein = some .ja ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) (some (kt 2026 12 9)) true .nein = some .nein ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) (some (kt 2026 12 10)) true .nein = some .ja ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) none true .ja = some .nein ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) none true .offen = some .offen ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 12 10) none false .nein = some .offen ∧
    vermutung67 (argKalender .offen) (kt 2026 11 9) (kt 2026 11 8) (kt 2026 12 10) none true .nein = none ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 11 7) none true .nein = none ∧
    vermutung67 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 8) (kt 2026 11 8) none true .nein = some .nein ∧
    vermutung67 (argKalender .offen) (kt 2026 11 8) (kt 2026 11 8) (kt 2026 12 10) none true .nein = some .ja := by decide +kernel

/-- **Grenze (§ 67 Abs 3):** Geschuldet 2 550 Euro: gezahlt 2 550 Euro, Erwerb; 2 549,99 Euro, ‚nicht geregelt‘; mehr gezahlt oder nichts geschuldet: `none`. -/
theorem erwerb67_grenze :
    erwerb67 255000 255000 = some .besteht ∧ erwerb67 255000 254999 = some .nichtGeregelt ∧
    erwerb67 255000 255001 = none ∧ erwerb67 0 0 = none := by decide

/-- § 68 Abs 1: Mit wirksamer Kaduzierung und ohne Rechtsvorgänger: Befugnis; mit Rechtsvorgängern nur, wenn nicht zu erlangen; ohne wirksame Kaduzierung ‚nicht geregelt‘; offene Wertungen `offen`. -/
theorem verkauf68_beispiele :
    verkaufMoeglich68 .besteht false .nein = .besteht ∧ verkaufMoeglich68 .besteht true .ja = .besteht ∧
    verkaufMoeglich68 .besteht true .nein = .nichtGeregelt ∧ verkaufMoeglich68 .ausgeschlossen false .ja = .nichtGeregelt ∧
    verkaufMoeglich68 .offen false .ja = .offen ∧ verkaufMoeglich68 .besteht true .offen = .offen := by decide

/-- **§ 68 Abs 2, Fristende auf einem Feiertag:** Beginn am 8. 11. 2026, der Monat endet am Feiertag 8. 12. und rückt auf den 9. 12. Aus freier Hand zum Bilanzwert am 9. 12. befugt, am 10. 12. ausgeschlossen; unter dem Bilanzwert am 9. 12. `offen`; Versteigerung immer befugt; Verkauf vor dem Beginn `none`. Am Samstag 5. 12. (Beginn 5. 11.) und Montag 7. 12. offen. -/
theorem verkauf68_feiertag :
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 8) (kt 2026 12 9) 100000 100000 = some .besteht ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 8) (kt 2026 12 10) 100000 100000 = some .ausgeschlossen ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 8) (kt 2026 12 9) 99999 100000 = some .offen ∧
    verkaufsart68 (argKalender .offen) .oeffentlicheVersteigerung (kt 2026 11 8) (kt 2026 12 10) 1 100000 = some .besteht ∧
    verkaufsart68 (argKalender .offen) .oeffentlicheVersteigerung (kt 2026 11 8) (kt 2026 11 8) 1 100000 = some .besteht ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 8) (kt 2026 11 8) 100000 100000 = some .besteht ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 8) (kt 2026 11 7) 100000 100000 = none ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 5) (kt 2026 12 5) 100000 100000 = some .besteht ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 5) (kt 2026 12 7) 100000 100000 = some .offen ∧
    verkaufsart68 (argKalender .offen) .ausFreierHand (kt 2026 11 5) (kt 2026 12 8) 100000 100000 = some .ausgeschlossen := by decide +kernel

/-- § 68 Abs 3 und RS0060050: Befugtes Organ, Handelsmakler und Gericht sind genannt, ein anderer nicht; den Ausrufungspreis kann der Ausgeschlossene nicht bekämpfen, sonst nur bei Verletzung der Grundsätze. -/
theorem versteigerung68_beispiele :
    versteigererGenannt68 .hiezuBefugtesOrgan = true ∧ versteigererGenannt68 .handelsmakler = true ∧
    versteigererGenannt68 .gericht = true ∧ versteigererGenannt68 .andererVersteigerer = false ∧
    einflussAufBedingungen68 true .ja = .ausgeschlossen ∧ einflussAufBedingungen68 false .ja = .besteht ∧
    einflussAufBedingungen68 false .nein = .ausgeschlossen ∧ einflussAufBedingungen68 false .offen = .offen := by decide

/-- **§ 68 Abs 4, Fristende auf einem Feiertag:** Versteigerung am Montag, 30. 11. 2026: Die acht Tage enden am Feiertag 8. 12. und rücken auf den 9. 12. Verweigerung am 9. 12.: Zuschlag unwirksam; am 10. 12.: Zustimmung gilt als erteilt. Ohne Erklärung am 9. 12. noch nicht wirksam, am 10. 12. wirksam; Zustimmung: wirksam; Tag vor der Versteigerung `none`. -/
theorem zuschlag68_feiertag :
    achtTageEnde68 (argKalender .offen) (kt 2026 11 30) = .am (tagNr 2026 12 9) ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.verweigert (kt 2026 12 9)) = some .ausgeschlossen ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.verweigert (kt 2026 12 10)) = some .besteht ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.keineErklaerung (kt 2026 12 9)) = some .ausgeschlossen ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.keineErklaerung (kt 2026 12 10)) = some .besteht ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) .erteilt = some .besteht ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.verweigert (kt 2026 11 30)) = some .ausgeschlossen ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 30) (.verweigert (kt 2026 11 29)) = none := by decide +kernel

/-- **§ 68 Abs 4, Samstag (offener Rahmen):** Versteigerung am Freitag, 27. 11. 2026: Ende am Samstag 5. 12. (§ 903 ABGB) oder Montag 7. 12. (Art 5 EuFrÜb). Verweigerung am Montag: `offen`; am Dienstag: Zustimmung gilt als erteilt. -/
theorem zuschlag68_samstag :
    achtTageEnde68 (argKalender .offen) (kt 2026 11 27) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 27) (.verweigert (kt 2026 12 5)) = some .ausgeschlossen ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 27) (.verweigert (kt 2026 12 7)) = some .offen ∧
    zuschlagWirksam68 (argKalender .offen) (kt 2026 11 27) (.verweigert (kt 2026 12 8)) = some .besteht := by decide +kernel

/-- **Satz (§ 68 Abs 5, für alle Beträge):** Der Erlös verteilt sich vollständig auf den geschuldeten Betrag, den unberichtigten Teil und den Ausgeschlossenen; an ihn fließt nur, was über beides hinausgeht. -/
theorem erloes68_summe (erloes geschuldet unberichtigt : Nat) (h : 0 < geschuldet) :
    (erloesverteilung68 erloes geschuldet unberichtigt).map
      (fun v => v.aufDenGeschuldetenBetrag + v.aufDieStammeinlage + v.anDenAusgeschlossenen) = some erloes ∧
    (erloesverteilung68 erloes geschuldet unberichtigt).map (·.anDenAusgeschlossenen) = some (erloes - geschuldet - unberichtigt) := by
  have h0 : geschuldet ≠ 0 := by omega
  simp only [erloesverteilung68, h0, ite_false, Option.map_some]
  constructor <;> congr 1 <;> omega

/-- **Grenze (§ 68 Abs 5):** Geschuldet 2 000 Euro, unberichtigt 3 000 Euro: Erlös 1 500 Euro deckt nur geschuldet, Rest 3 500 Euro; Erlös 4 000 Euro: 2 000 auf die Stammeinlage, Rest 1 000 Euro; Erlös 5 000 Euro: nichts an den Ausgeschlossenen; 5 000,01 Euro: 1 Cent an ihn; nichts geschuldet: `none`. -/
theorem erloes68_beispiele :
    erloesverteilung68 150000 200000 300000 = some ⟨150000, 0, 0⟩ ∧ restschuldNachVerkauf68 150000 200000 300000 = some 350000 ∧
    erloesverteilung68 400000 200000 300000 = some ⟨200000, 200000, 0⟩ ∧ restschuldNachVerkauf68 400000 200000 300000 = some 100000 ∧
    erloesverteilung68 500000 200000 300000 = some ⟨200000, 300000, 0⟩ ∧ restschuldNachVerkauf68 500000 200000 300000 = some 0 ∧
    erloesverteilung68 500001 200000 300000 = some ⟨200000, 300000, 1⟩ ∧ erloesverteilung68 1 0 300000 = none := by decide

/-- **Satz (§ 69 Abs 1, Reihenfolge, für alle Schuldner):** `haftetVor69` ist eine strenge Ordnung (nie vor sich selbst, transitiv); der Ausgeschlossene haftet vor jedem anderen. -/
theorem reihenfolge69 (a b c : Schuldner69) :
    haftetVor69 a a = false ∧ (haftetVor69 a b = true → haftetVor69 b c = true → haftetVor69 a c = true) ∧
    (a ≠ .ausgeschlossener → haftetVor69 .ausgeschlossener a = true) := by
  refine ⟨?_, ?_, ?_⟩
  · cases a <;> simp [haftetVor69]
  · cases a <;> cases b <;> cases c <;> simp [haftetVor69] <;> omega
  · cases a <;> simp [haftetVor69]

/-- § 69 und § 67 Abs 2: Der Ausgeschlossene vor dem unmittelbaren Vormann, dieser vor dem früheren, Vormänner vor den übrigen Gesellschaftern; nicht umgekehrt. -/
theorem reihenfolge69_beispiele :
    haftetVor69 .ausgeschlossener (.vormann 0) = true ∧ haftetVor69 (.vormann 0) (.vormann 1) = true ∧
    haftetVor69 (.vormann 1) (.vormann 0) = false ∧ haftetVor69 (.vormann 3) .uebrigeGesellschafter = true ∧
    haftetVor69 .uebrigeGesellschafter (.vormann 3) = false ∧ haftetVor69 (.vormann 0) .ausgeschlossener = false := by decide

/-- **§ 70 Abs 1 (Spannungen, RS0113645 und RS0103846):** Nach Verkauf und bei Uneinbringlichkeit haften die übrigen nach beiden Sichten (bei Kaduzierung); ohne Kaduzierung nach der Rechtsprechung ausgeschlossen, nach dem Wortlaut nicht; ohne Verkauf im Konkurs nach der Rechtsprechung `besteht`, nach dem Wortlaut `offen`; ohne Verkauf außerhalb des Konkurses in beiden `offen`; einbringlich: ‚nicht geregelt‘. -/
theorem ausfall70_wortlaut_und_rechtsprechung :
    ausfallhaftung70 .wortlaut false .ja .ja true = .besteht ∧ ausfallhaftung70 .rechtsprechung false .ja .ja true = .besteht ∧
    ausfallhaftung70 .wortlaut false .nein .ja true = .besteht ∧ ausfallhaftung70 .rechtsprechung false .nein .ja true = .ausgeschlossen ∧
    ausfallhaftung70 .wortlaut true .ja .ja false = .offen ∧ ausfallhaftung70 .rechtsprechung true .ja .ja false = .besteht ∧
    ausfallhaftung70 .rechtsprechung false .ja .ja false = .offen ∧ ausfallhaftung70 .wortlaut false .ja .nein false = .nichtGeregelt ∧
    ausfallhaftung70 .rechtsprechung false .ja .nein true = .nichtGeregelt ∧ ausfallhaftung70 .rechtsprechung false .offen .ja true = .offen ∧
    ausfallhaftung70 .rechtsprechung false .offen .nein true = .nichtGeregelt ∧ ausfallhaftung70 .wortlaut false .ja .offen true = .offen := by
  decide

/-- **Grenze (§ 70 Abs 1, Fehlbetrag):** Stammeinlage 10 000 Euro, eingebracht 2 500 Euro, durch Verkauf gedeckt 4 500 Euro: 3 000 Euro; alles gedeckt: 0; ein Cent mehr oder Stammeinlage null: `none`. -/
theorem fehlbetrag70_grenze :
    fehlbetrag70 1000000 250000 450000 = some 300000 ∧ fehlbetrag70 1000000 250000 750000 = some 0 ∧
    fehlbetrag70 1000000 250000 750001 = none ∧ fehlbetrag70 0 0 0 = none := by decide

/-- **Grenze (§ 70 Abs 1 und 2):** Fehlbetrag 3 000 Euro, eigene Stammeinlage 4 000 Euro, ein anderer mit 6 000 Euro: 1 200 Euro `besteht`, 1 200,01 Euro ‚nicht geregelt‘; ist vom anderen nichts zu erlangen, der ganze Fehlbetrag (3 000 Euro `besteht`, ein Cent mehr nicht); eigene Stammeinlage null oder kein Fehlbetrag: `none`. -/
theorem beitrag70_grenze :
    beitrag70 400000 [(600000, true)] 300000 120000 = some .besteht ∧
    beitrag70 400000 [(600000, true)] 300000 120001 = some .nichtGeregelt ∧
    beitrag70 400000 [(600000, false)] 300000 300000 = some .besteht ∧
    beitrag70 400000 [(600000, false)] 300000 300001 = some .nichtGeregelt ∧
    beitrag70 0 [(600000, true)] 300000 0 = none ∧ beitrag70 400000 [(600000, true)] 0 0 = none := by decide

/-- **Abweichung zu § 63 Abs 2 (Bareinlagen gegen Stammeinlagen):** Ein Gesellschafter mit 6 000 Euro Sacheinlage (Bareinlage null) neben einem mit 4 000 Euro Bareinlage: Von einer Einforderung von 4 000 Euro trifft ihn nach § 63 Abs 2 nichts (ein Cent ist schon über seinem Anteil), vom Fehlbetrag von 3 000 Euro nach § 70 aber 1 800 Euro. -/
theorem verhaeltnis63_und_70 :
    Stammeinlagen61.einforderungImVerhaeltnis63 false 0 400000 400000 0 = some .besteht ∧
    Stammeinlagen61.einforderungImVerhaeltnis63 false 0 400000 400000 1 = some .nichtGeregelt ∧
    beitrag70 600000 [(400000, true)] 300000 180000 = some .besteht ∧
    beitrag70 600000 [(400000, true)] 300000 180001 = some .nichtGeregelt := by decide

/-- § 70 Abs 3: Ohne Verkauf Anspruch auf Gewinn im Verhältnis der Beiträge (Beiträge 1 200 und 1 800 Euro, Gewinn 1 000 Euro: 400 Euro ja, 400,01 Euro nicht); nach Verkauf ‚nicht geregelt‘. Nachträglicher Verkauf um 4 000 Euro: 3 000 Euro Beiträge zurück, 1 000 Euro auf die Stammeinlage, nichts an den Ausgeschlossenen. -/
theorem gewinn70_beispiele :
    anspruchAufGewinn70 false 120000 300000 100000 40000 = some .besteht ∧
    anspruchAufGewinn70 false 120000 300000 100000 40001 = some .nichtGeregelt ∧
    anspruchAufGewinn70 true 120000 300000 100000 40000 = some .nichtGeregelt ∧
    anspruchAufGewinn70 false 120000 0 100000 0 = none ∧
    nachtraeglicherVerkauf70 400000 300000 200000 = some ⟨300000, 100000, 0⟩ ∧
    nachtraeglicherVerkauf70 600000 300000 200000 = some ⟨300000, 200000, 100000⟩ := by decide

/-- § 71: Erlass ganz oder teilweise nach § 67 und § 70 ausgeschlossen; für andere Verpflichtungen ‚nicht geregelt‘; Erlass von null oder über der Verpflichtung `none`. -/
theorem erlass71_beispiele :
    erlass71 .haftungDesVormanns67 100000 100000 = some .ausgeschlossen ∧ erlass71 .ausfallhaftung70 100000 1 = some .ausgeschlossen ∧
    erlass71 .andere 100000 100000 = some .nichtGeregelt ∧ erlass71 .ausfallhaftung70 100000 0 = none ∧
    erlass71 .haftungDesVormanns67 100000 100001 = none := by decide

/-- **Abweichung zu § 10 Abs 6 (`GmbHG.Anmeldung9`):** Ein Erlass von 1 000 Euro ist nach § 71 ganz ausgeschlossen; nach § 10 Abs 6 ist er nur in der Höhe wirkungslos, die zur Befriedigung der Gläubiger nötig ist (`Anmeldung9.unwirksamerTeil10`: 400 Euro). -/
theorem erlass71_und_10 :
    erlass71 .haftungDesVormanns67 100000 100000 = some .ausgeschlossen ∧
    Anmeldung9.unwirksamerTeil10 100000 (some 40000) = some 40000 := by decide

/-- **Abweichung zu § 63 Abs 3 Satz 1 (`GmbHG.Stammeinlagen61`):** Ein Erlass an alle Gesellschafter regelt § 63 Abs 3 nicht (‚einzelnen‘); die Ausfallhaftung nach § 70 kann auch allen nicht erlassen werden. -/
theorem erlass71_und_63 :
    Stammeinlagen61.erlassOderStundung63 3 3 = some .nichtGeregelt ∧ erlass71 .ausfallhaftung70 100000 100000 = some .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Kaduzierung66
