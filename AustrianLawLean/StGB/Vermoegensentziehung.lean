import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Entziehung von Energie, Veruntreuung, Unterschlagung, dauernde Sachentziehung (§§ 132, 133, 134, 135 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 132 (`NOR40173647`), § 133 (`NOR40173648`), § 134 (`NOR40173649`), § 135 (`NOR40173650`).

Die Paragraphen 132 bis 135 schützen vor der Entziehung von Energie, der Veruntreuung anvertrauter Güter, der Unterschlagung gefundener oder ohne Zutun erlangter Güter und der dauernden Sachentziehung ohne Zueignung. Alle vier kennen
Wertstufen (5 000 und 300 000 Euro); die Grenzen kommen aus `StGB.Delikte` (Cent). Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen).
Die Abgrenzung zum Diebstahl (Gewahrsamsbruch, §§ 127 bis 129) wird nicht nachgebildet; sie steht in `StGB.Delikte`. Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt,
dieser Rahmen ist anzuwenden. Ein unbekannter Wert ist `none`, nie 0. Die Verweise auf den Allgemeinen Teil (§ 5 Vorsatz) sind Wertungen des Aufrufers.

Zitate:
* **§ 132 Abs 1 StGB:** „Wer mit dem Vorsatz, sich oder einen Dritten unrechtmäßig zu bereichern, aus einer Anlage, die der Gewinnung, Umformung, Zuführung oder Speicherung von Energie dient, Energie entzieht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 132 Abs 2 StGB:** „Wer Energie entzieht, deren Wert 5 000 Euro übersteigt, ist mit Freiheitsstrafe bis zu drei Jahren, wer Energie im Wert von mehr als 300 000 Euro entzieht, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 133 Abs 1 StGB:** „Wer ein Gut, das ihm anvertraut worden ist, sich oder einem Dritten mit dem Vorsatz zueignet, sich oder den Dritten dadurch unrechtmäßig zu bereichern, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 133 Abs 2 StGB:** „Wer ein Gut veruntreut, dessen Wert 5 000 Euro übersteigt, ist mit Freiheitsstrafe bis zu drei Jahren, wer ein Gut im Wert von mehr als 300 000 Euro veruntreut, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 134 Abs 1 StGB:** „Wer ein fremdes Gut, das er gefunden hat oder das durch Irrtum oder sonst ohne sein Zutun in seinen Gewahrsam geraten ist, sich oder einem Dritten mit dem Vorsatz zueignet, sich oder den Dritten dadurch unrechtmäßig zu bereichern, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 134 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer ein fremdes Gut, das er ohne Zueignungsvorsatz in seinen Gewahrsam gebracht hat, unterschlägt.“
* **§ 134 Abs 3 StGB:** „Wer ein fremdes Gut unterschlägt, dessen Wert 5 000 Euro übersteigt, ist mit Freiheitsstrafe bis zu zwei Jahren, wer ein fremdes Gut im Wert von mehr als 300 000 Euro unterschlägt, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 135 Abs 1 StGB:** „Wer einen anderen dadurch schädigt, daß er eine fremde bewegliche Sache aus dessen Gewahrsam dauernd entzieht, ohne die Sache sich oder einem Dritten zuzueignen, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 135 Abs 2 StGB:** „Wer die Tat an einer der im § 126 Abs. 1 Z 1 bis 6 genannten Sachen oder an einer Sache begeht, deren Wert 5 000 Euro übersteigt, ist mit Freiheitsstrafe bis zu zwei Jahren, wer die Tat an einer Sache begeht, deren Wert 300 000 Euro übersteigt, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 132 (2 Treffer, 2 gelesen), § 133 (150 Treffer, 10 gelesen), § 134 (37 Treffer, 10 gelesen), § 135 (42 Treffer, 10 gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 132, OGH RS0093851** (`ECLI:AT:OGH0002:1985:RS0093851`, 12Os156/85; 15Os165/87; 1987-11-24): »Eine Kabelfernsehanlage zählt nicht zu jenen Anlagen, auf die § 132 Abs 1 StGB abstellt; denn sie dient ihrem Wesen nach weder der Umformung noch der Zuführung von Energie. Daher ist der unberechtigte Empfang von mittels eines Kabelfernsehsystems übertragenen Fernsehsendungen nicht nach dieser Gesetzesstelle strafbar; ebensowenig liegt eine Leistungserschleichung oder ein Automatenmißbrauch im Sinn des § 149 Abs 1 oder Abs 2 StGB vor.« Das trägt das Feld `anlageDientEnergie`: Eine Kabelfernsehanlage ist keine Anlage im Sinn des § 132; die Wertung bleibt beim Aufrufer.
* **§ 132, OGH RS0093845** (`ECLI:AT:OGH0002:1976:RS0093845`, 13Os72/76; 1976-12-21): »Daß ein einzelner Telephonapparat als Anlage im Sinne des § 132 StGB angesehen werden kann, kann weder den Erläuternden Bemerkungen zur Regierungsvorlage noch dem Justizausschußbericht entnommen werden (ob er es ist, blieb in der Entscheidung offen).« Ob ein einzelner Telefonapparat eine Anlage ist, blieb offen; nicht modelliert (Wertung `anlageDientEnergie`).
* **§ 133, OGH RS0093492** (`ECLI:AT:OGH0002:1975:RS0093492`, 10Os93/75; 13Os57/77 (13Os58/77); 13Os162/77; …; 2026-10-19): »Ob widerrechtlicher Sachentzug Diebstahl oder Veruntreuung begründet, hängt objektiv davon ab, ob der Täter den Gewahrsam an der Sache durch eine Entziehungshandlung erlangt oder ob er eine Entziehungshandlung hinsichtlich von Sachen gesetzt hat, die sich bereits zulässigerweise in seinem ausschließlichen Gewahrsam befanden.« Abgrenzung zum Diebstahl durch den Gewahrsam; im Modell das Feld `anvertraut`, die Prüfung des Gewahrsams steht in `StGB.Delikte`.
* **§ 133, OGH RS0093781** (`ECLI:AT:OGH0002:1975:RS0093781`, 10Os93/75; 9Os91/76; 11Os140/76; …; 2026-09-15): »"Obergewahrsam" des Dienstgebers besteht nur, wenn der Dienstnehmer mit der Sache bloß im Rahmen einer jederzeit gegebenen und zugleich ein körperliches Naheverhältnis zur Sache voraussetzenden Aufsicht, also unter der Kontrolle seiner Vorgesetzten als deren "verlängerte Hand" unselbständig verfahren soll; fehlt eine solche unmittelbare Kontrolle und Überwachungsmöglichkeit, ist die Zueignung der Sache durch den Dienstnehmer Veruntreuung und nicht Diebstahl (hier: Zueignung der Tageslosung durch einen stellvertretenden Hoteldirektor, der das Geld jeweils nach Betriebsschluß zu übernehmen und in den Nachttresor einer Bank einzuwerfen hat = Veruntreuung).« Zum Obergewahrsam des Dienstgebers; nicht modelliert (Wertung `anvertraut`).
* **§ 133, OGH RS0094038** (`ECLI:AT:OGH0002:1980:RS0094038`, 13Os28/80; 9Os80/82; 11Os7/88; …; 2026-09-15): »Veruntreuung ist schon mit der widerrechtlichen Begründung der wirtschaftlichen Macht über das anvertraute Gut in Bereicherungstendenz vollendet (so schon 9 Os 80/78).« Zur Vollendung; nicht modelliert (Vollendung und Versuch sind nicht Teil des Modells).
* **§ 133, OGH RS0094117** (`ECLI:AT:OGH0002:1976:RS0094117`, 13Os40/76; 12Os6/77; 10Os22/77; …; 2026-09-15): »Zueignung ist die Überführung eines dem Täter anvertrauten Gutes oder des in ihm verkörperten Wertes in das freie Vermögen des Täters oder eines Dritten.« Das trägt das Feld `zueignung`.
* **§ 133, OGH RS0093896** (`ECLI:AT:OGH0002:1987:RS0093896`, 12Os69/87; 15Os108/90; 15Os63/99; …; 2026-06-11): »Eine Sache ist nur dann anvertraut, wenn sie auf Grund eines Rechtsgeschäftes oder vertragsähnlichen Rechtsverhältnisses in den ausschließlichen Gewahrsam des Täters mit der Verpflichtung übertragen wird, diese Verfügungsgewalt entsprechend der getroffenen Vereinbarung im Sinne des Berechtigten auszuüben. Demgemäß setzt Veruntreuung die mit einer Rückstellungsverpflichtung und Verwendungsverpflichtung verbundene Gewahrsamsüberlassung durch den Berechtigten an einen anderen unter Verzicht auf den eigenen Gewahrsam voraus.« Das trägt das Feld `anvertraut`: Gewahrsamsüberlassung mit Rückstellungs- und Verwendungspflicht.
* **§ 133, OGH RS0094283** (`ECLI:AT:OGH0002:1980:RS0094283`, 11Os166/79; 10Os36/80; 10Os158/81; …; 2026-03-25): »Das Vorhandensein eines präsenten Deckungsfonds schließt unrechtmäßige Bereicherung nur in Verbindung mit dem Erstattungswillen aus (im gleichen Sinn ua SSt 46/14 = JBl 1976,47).« Das trägt, dass Deckungsfonds und Erstattungswille nur zusammen und nur als notwendige Bedingung den Ausschluss tragen: Das Modell erkennt den vom Aufrufer gewerteten Ausschluss (`ersatzAusschluss`) nur an, wenn `praesenterDeckungsfonds` und `erstattungswille` beide `ja` sind (`ausschlussWirkt`); hinreichend sind sie nicht.
* **§ 133, OGH RS0094428** (`ECLI:AT:OGH0002:1978:RS0094428`, 12Os115/78; 10Os159/78; 12Os60/79; …; 2026-03-25): »Präsenter Deckungsfonds verlangt freie, vom Willen oder der Zustimmung eines Dritten unabhängige Verfügungsmöglichkeit über den Fonds.« Auslegung von „präsenter Deckungsfonds“ (Wertung `praesenterDeckungsfonds`).
* **§ 133, OGH RS0094326** (`ECLI:AT:OGH0002:1988:RS0094326`, 13Os125/88; 13Os13/91; 13Os174/99; …; 2026-03-25): »Präsenter Deckungsfonds - Bereicherungsvorsatz ist nur auszuschließen, wenn der Täter bei der Zueignung anvertrauter Gelder zu deren sofortigem vollständigen Ersatz willens und fähig gewesen wäre. Liegenschaftsbesitz, dessen Veräußerung jedenfalls zeitraubend und auch mit einem gewissen Unsicherheitsfaktor behaftet ist, oder die ebenfalls immer vom Willen eines anderen abhängige Möglichkeit einer Kreditaufnahme gibt dem Verwahrer nicht jene liquiden Mittel, die ihn allein befähigen, das treuwidrig verwendete Gut sogleich zu ersetzen.« Bestätigt, dass der Bereicherungsvorsatz nur bei sofortigem vollständigem Ersatz auszuschließen ist (Wertung `praesenterDeckungsfonds`); auch das ist eine Bedingung, kein hinreichender Grund.
* **§ 133, OGH RS0094486** (`ECLI:AT:OGH0002:1993:RS0094486`, 15Os95/93; 11Os80/99; 13Os165/03; …; 2026-03-25): »Ein die unrechtmäßige Bereicherung ausschließender präsenter Deckungsfonds liegt nur dann vor, wenn das zugeeignete fremde Gut durch eine dem Täter zur Tatzeit frei verfügbare, sofort zur Verfügung stehende oder doch binnen kurzem verwertbare gleichwertige Sache ausgetauscht werden kann (Leukauf-Steininger Kommentar 3.Auflage § 133 RN 25). Forderungen, deren Bestehen oder deren Fälligkeit fraglich oder deren sofortige Einbringlichkeit nicht gewährleistet ist, wie dies auf die vom Angeklagten ins Treffen geführten Architektenhonorare aus künftigen anderweitigen Leistungen zutrifft, entsprechen diesen Anforderungen nicht (Leukauf-Steininger aaO).« Auslegung von „präsenter Deckungsfonds“ (Wertung `praesenterDeckungsfonds`).
* **§ 133, OGH RS0094470** (`ECLI:AT:OGH0002:1975:RS0094470`, 9Os5/75; 12Os195/76; 10Os159/78; …; 2026-03-25): »1) Ein präsenter Deckungsfonds schließt in Verbindung mit dem Erstattungswillen das Bewußtsein der Rechtswidrigkeit der Zueignung aus (nicht aber die Rechtswidrigkeit selbst, weil die vertragswidrige Zueignung anvertrauten Guts jedenfalls rechtswidrig ist und bleibt: so schon EvBl 1970/121). 2) Der Bereicherungsvorsatz ergibt sich zwingend aus der Verschleierung der Verrechnung und damit aus dem Unwillen, den Schaden sogleich zu erstatten.« Der Deckungsfonds schließt das Bewusstsein der Rechtswidrigkeit, nicht die Rechtswidrigkeit aus; das Modell prüft die Rechtswidrigkeit nicht. Nach Z 2 des Rechtssatzes folgt der Bereicherungsvorsatz zwingend aus Verschleierung der Verrechnung und Unwillen zum Ersatz: Ein so festgestellter Bereicherungsvorsatz (`bereicherungsvorsatz = ja`) wird vom Deckungsfonds nicht überstimmt.
* **§ 134, OGH RS0093878** (`ECLI:AT:OGH0002:1985:RS0093878`, 10Os206/84; 10Os85/85; 15Os143/88; …; 2025-11-19): »sind entsprechend der ökonomischen Konsequenz von Buchungsvorgängen« Auslegung von „Gut“: Giralgeld zählt dazu (Wertung `fremdesGut`).
* **§ 134, OGH RS0093513** (`ECLI:AT:OGH0002:1980:RS0093513`, 10Os157/79; 12Os129/80; 9Os91/80; …; 2023-08-01): »Die Zuordnung von Sachen, die einem Kunden in einem Geschäftslokal (hier: Schalterraum eines Pfandleihbetriebes) unbemerkt entfallen sind, zum gewahrsamsbegründenden Machtbereich der im Geschäftslokal Beschäftigten entspricht den in der Gesellschaft bestehenden allgemeinen Gepflogenheiten. Zueignung der Sachen durch einen Dritten ist daher Diebstahl (und nicht Unterschlagung).« Abgrenzung zum Diebstahl; im Modell das Feld `gewahrsamOhneZutun`, die Prüfung steht in `StGB.Delikte`.
* **§ 134, OGH RS0093478** (`ECLI:AT:OGH0002:1989:RS0093478`, 14Os34/89; 14Os82/92; 12Os129/21v; 2021-11-10): »Nur gewahrsamslose Sachen können im strafrechtlichen Sinn gefunden« Das trägt das Feld `gewahrsamOhneZutun` für den Fund.
* **§ 134, OGH RS0093656** (`ECLI:AT:OGH0002:1976:RS0093656`, 10Os63/76; 11Os58/80; 11Os156/81; …; 2019-08-12): »Objekt einer unrechtmäßigen Bereicherung und einer Schädigung am Vermögen kann jede Sache sein, die wirtschaftlich nicht gänzlich wertlos ist und daher Gegenstand einer Vermögensverschiebung sein kann.« Auslegung der Sache (Wertung `fremdesGut`).
* **§ 134, OGH RS0094711** (`ECLI:AT:OGH0002:1977:RS0094711`, 9Os64/77; 13Os170/78; 17Os9/18d; 2018-08-03): »Amtsmißbrauch oder Unterschlagung (unter Ausnützung einer Amtshandlung: § 313 StGB) durch Nichtablieferung sichergestellter Gegenstände hängt davon ab, wann der Entschluß zur Nichtablieferung gefaßt wurde.« Abgrenzung zu § 313; nicht modelliert.
* **§ 134, OGH RS0093770** (`ECLI:AT:OGH0002:1989:RS0093770`, 11Os120/89 (11Os121/89); 15Os41/12m; 12Os122/15f; 2015-12-17): »Das Ansichbringen im Sinne der §§ 164 Abs 1 Z 2, 165 StGB erfasst nur den Erwerb des Gewahrsams an einer Sache, nicht aber die Erlangung fremden Gutes durch Gewahrsamsbruch. In einem solchen Fall kommt - Bereicherungsvorsatz vorausgesetzt - nur Diebstahl, im Fall einer Sachzueignung unter den Voraussetzungen des § 134 Abs 1 StGB ohne Gewahrsamsbruch allenfalls Unterschlagung in Betracht.« Abgrenzung zu den §§ 164, 165; nicht modelliert.
* **§ 134, OGH RS0094687** (`ECLI:AT:OGH0002:1995:RS0094687`, 12Os153/94; 17Os19/15w; 2015-09-14): »Die dolose Umbuchung eines aufgrund einer Fehlbuchung der kontoführenden Bank entstandenen Scheinguthabens auf ein Sparkonto ist als Betrug zu beurteilen; eine Unterstellung unter § 134 StGB kommt nur im Fall einer Fehlüberweisung in Betracht.« Abgrenzung zum Betrug bei Fehlbuchung; nicht modelliert.
* **§ 134, OGH RS0093552** (`ECLI:AT:OGH0002:1980:RS0093552`, 11Os32/80; 10Os2/83; 10Os62/83; …; 2009-10-15): »Sachzueignung im Anschluss an unbefugten Gebrauch verwirklicht Unterschlagung (nicht Diebstahl).« Das trägt Abs 2: Zueignung im Anschluss an unbefugten Gebrauch ist Unterschlagung; im Modell die Wertung `gewahrsamOhneZueignungsvorsatz`.
* **§ 134, OGH RS0120456** (`ECLI:AT:OGH0002:2005:RS0120456`, 11Os39/05b; 2005-12-13): »Sachen, die jemand dem Täter übergeben und dieser mit Wissen des Übergebers in Empfang genommen hat, können nicht Gegenstand einer Unterschlagung sein.« Das trägt das Feld `einvernehmlichErlangt`: Was mit Wissen des Übergebers in Empfang genommen wurde, kann nicht unterschlagen werden.
* **§ 134, OGH RS0094555** (`ECLI:AT:OGH0002:1981:RS0094555`, 9Os168/81 (9Os169/81); 10Os54/84; 10Os206/84; …; 1998-10-01): »Jene Fälle, in denen der Täter den Gewahrsam an fremden Gut zwar mit seinem Zutun, aber einvernehmlich mit dem Berechtigten erlangt, sind - sofern nicht Betrug vorliegt - durch § 133 StGB abschließend geregelt, eine Ahndung als (Anschlußunterschlagung) Unterschlagung im Sinne des § 134 Abs 2 StGB kommt nicht in Betracht.« Das trägt dasselbe Feld `einvernehmlichErlangt`: Einvernehmlich erlangter Gewahrsam fällt unter § 133, nicht unter § 134 Abs 2.
* **§ 135, OGH RS0106096** (`ECLI:AT:OGH0002:1996:RS0106096`, 15Os111/96; 15Os73/02; 13Os54/20w; 2020-09-16): »§ 135 StGB ist mit der durch die Sachentziehung bewirkten Schädigung des Berechtigten vollendet. Dass dieser die entzogene Sache zufällig wiedererlangt, vermag an der eingetretenen Deliktsvollendung nichts zu ändern.« Zur Vollendung; nicht modelliert.
* **§ 135, OGH RS0093634** (`ECLI:AT:OGH0002:1981:RS0093634`, 10Os104/80; 13Os152/81; 12Os139/83; …; 2016-06-14): »genügt es, wenn der Vorsatz, eine Sache« Das trägt das Feld `dauerndEntzogen`: Der Entziehungsvorsatz kann erst bei der Tathandlung entstehen.
* **§ 135, OGH RS0093488** (`ECLI:AT:OGH0002:1977:RS0093488`, 13Os153/77; 11Os25/83; 13Os37/86; …; 2016-05-12): »Bereicherungsvorsatz setzt Vorsatz auf a) Verwertung oder b) Behalten der Sache oder c) Überführung des wirtschaftlichen Wertes in eigenes Vermögen gleich einer effektiven Vermögensvermehrung wie beim verbrauchenden Gebrauch voraus. Bei Benützungsabsicht für vorübergehende Zwecke kommt § 135 StGB falls die Sache dem Berechtigten dauernd entzogen bleiben soll, in Betracht.« Das trägt die Abgrenzung der Zueignung (Feld `ohneZueignung`).
* **§ 135, OGH RS0093303** (`ECLI:AT:OGH0002:1976:RS0093303`, 12Os173/75; 12Os184/76; 12Os156/10y (12Os168/10g, 12Os169/10k, 12Os170/10g, 12Os171/10d, 12Os172/10a); …; 2015-09-23): »Wer einem anderen eine fremde bewegliche Sache aus dessen Gewahrsam im Sinne des § 125 Abs 1 StGB dauernd entzogen hat, verantwortet in der Regel der Fälle bei nachträglicher Sachbeschädigung nicht auch noch das Vergehen der Sachbeschädigung nach dem § 125 StGB.« Konkurrenz mit Sachbeschädigung; nicht modelliert.
* **§ 135, OGH RS0093753** (`ECLI:AT:OGH0002:1980:RS0093753`, 13Os29/80; 13Os109/80; 11Os124/81; …; 2015-07-09): »Der Sachbegriff des § 135 StGB entspricht jenem des § 127 StGB. Mangels Sachwert und Tauschwert sind Beweisurkunden und Legitimationsurkunden weder Deliktsobjekte des § 127 StGB noch des § 135 StGB, in ihrer Wegnahme kann daher ausschließlich ein "Unterdrücken" im Sinne des § 229 Abs 1 StGB erblickt werden.« Das trägt, dass Beweis- und Legitimationsurkunden ohne Sachwert keine Sache im Sinn des § 135 sind (Wertung `fremdeBeweglicheSache`).
* **§ 135, OGH RS0089637** (`ECLI:AT:OGH0002:1977:RS0089637`, 12Os28/77; 9Os148/80; 11Os50/91; …; 2011-03-29): »Richtet sich der Vorsatz eines Täters bei Wegnahme eines Fahrzeuges auf dessen Diebstahl, der seines Begleiters jedoch nur auf unbefugten Gebrauch (allenfalls auf dauernde Sachentziehung), ist gemäß § 13 StGB dieser nach § 135 (allenfalls § 136) StGB, jener aber nach § 127 StGB (jedoch mangels eines Tatbeteiligten nicht nach Abs 2 Z 1) zu verurteilen.« Beteiligungsform; nicht modelliert.
* **§ 135, OGH RS0093409** (`ECLI:AT:OGH0002:1978:RS0093409`, 13Os123/78; 13Os29/80; 13Os52/10m; 2010-11-18): »Wer einen anderen dadurch schädigt, daß er eine Legitimationsurkunde oder Beweisurkunde ohne wirtschaftlichen (Tauschwert) Wert entzieht, ohne diese Sache - die mangels eines (Tauschwertes) Wertes nicht in das wirtschaftliche Vermögen des Täters (oder eines Dritten) übergeführt worden und daher nicht Gegenstand einer Zueignung sein kann - sich oder einem Dritten zuzueignen, hat das Vergehen der dauernden Sachentziehung nach dem § 135 Abs 1 StGB zu verantworten, für dessen Tatbildlichkeit die Art des Schadens, der weder einem durch die Sache selbst repräsentierten Wirtschaftswert entsprechen, noch überhaupt vermögensrechtlicher Natur sein muß, sondern sich auch aus den Persönlichen Verhältnissen des Verletzten zur entzogenen Sache ergeben kann, belanglos ist.« Gegenbeleg zu RS0093753 für den Schaden bei Legitimationsurkunden; nicht modelliert (Wertung `schaedigtAnderen`).
* **§ 135, OGH RS0091727** (`ECLI:AT:OGH0002:1982:RS0091727`, 9Os153/81; 10Os101/82; 12Os136/83; …; 2010-11-18): »Wurde ein selbständiger Wertträger (hier: Sparbuch) dem Berechtigten gestohlen, sodaß dieser schon durch die Entfremdung am bestimmungsgemäßen Gebrauch der Urkunde gehindert ist, so richtet sich das anschließende Unterdrücken der Urkunde insoweit gegen das nämliche Rechtsgut desselben Opfers; das Unterdrücken ist daher diesfalls straflose Nachtat.« Nachtat; nicht modelliert.
* **§ 135, OGH RS0093628** (`ECLI:AT:OGH0002:1977:RS0093628`, 12Os27/77; 12Os69/77; 11Os51/78; …; 2002-08-08): »Dauernde Sachentziehung auch bei einer möglichen oder tatsächlichen zufälligen Wiedererlangung der Sache.« Das trägt das Feld `dauerndEntzogen`: Die zufällige Wiedererlangung ändert nichts.
* **§ 135, OGH RS0093768** (`ECLI:AT:OGH0002:1975:RS0093768`, 13Os151/75; 12Os184/76; 12Os27/77; …; 2002-08-08): »Dauernde Sachentziehung schon dann, wenn der Gewahrsamsbruch auf eine Weise erfolgt, die die Erwartung des Täters, der Geschädigte werde die Sache nicht rückerlangen, nach dem gewöhnlichen Verlauf der Dinge (objektiv) rechtfertigt.« Das trägt das Feld `dauerndEntzogen` (objektive Erwartung des Täters).

## Spannungen

* **Kein Wert im Rahmen von § 132 Abs 1:** Die Wertgrenze in § 132 Abs 2 spricht vom Wert der „Energie“; das Modell nimmt den Wert der entzogenen Energie als Eingabe in Cent. Wie er bei fortgesetzter Entziehung zu berechnen ist (Zusammenrechnung), sagt der Wortlaut nicht und wurde nicht abgefragt.
* **§ 134 Abs 2 und RS0094555:** Der Wortlaut des Abs 2 verlangt kein Fehlen der Einwilligung des Berechtigten; der Rechtssatz schließt einvernehmlich erlangten Gewahrsam aus. Das Modell folgt dem Rechtssatz (`einvernehmlichErlangt`).
* **Grenze der Wertstufen:** „übersteigt“ heißt: genau 5 000 Euro (500 000 Cent) reicht nicht (`schwelle_grenzen`).

## Befunde

* **Vier Delikte, je drei Stufen (`beurteile132_ausgaenge`, `beurteile133_ausgaenge`, `beurteile134_ausgaenge`, `beurteile135_ausgaenge`):** Grundrahmen bis sechs Monate oder 360 Tagessätze; ab Wert über 5 000 Euro bis drei Jahre (§§ 132, 133), zwei Jahre (§§ 134, 135); ab Wert über 300 000 Euro ein bis zehn Jahre (§§ 132, 133) oder sechs Monate bis fünf Jahre (§§ 134, 135). Die oberste Stufe ist je ein Verbrechen.
* **Deckungsfonds mit Erstattungswillen ist nur notwendige Bedingung des Ausschlusses (`ausschluss_nur_mit_fonds_und_willen`, `ausschluss_ohne_wertung_bleibt_erfuellt`, `ausschluss_wirkt`):** Der Ausschluss des Bereicherungsvorsatzes (`ersatzAusschluss`) ist eine Wertung des Aufrufers und gilt nur, wenn Deckungsfonds und Erstattungswille beide `ja` sind; fehlt eines, ist er wirkungslos. Sind beide `ja`, ersetzt das die Wertung nicht: Ein festgestellter Bereicherungsvorsatz (etwa aus Verschleierung, RS0094470) bleibt, ein offener Ausschluss macht das Ergebnis `offen`. Ist § 133 so nicht erfüllt, ist das nie „straflos“.
* **Einvernehmlicher Gewahrsam schließt § 134 aus (`einvernehmlich_kein_tatbestand134`).**
* **§ 135 Abs 2 hat zwei Wege zur mittleren Stufe (`beurteile135_ausgaenge`):** Sache nach § 126 Abs 1 Z 1 bis 6 oder Wert über 5 000 Euro.
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Anlage, Entziehen, Anvertrauen, Zueignung, Gewahrsam, Fremdheit, Schädigung, dauernd, Vorsatz), sind Wertungen des Aufrufers.

## Nicht modelliert

* Diebstahl (siehe `StGB.Delikte`), die Abgrenzungen zu §§ 164, 165, 313, Konkurrenz, Strafzumessung, Rechtswidrigkeit und Schuld, Versuch (§ 15), Beteiligung (§ 12), Verjährung; die Sachen des § 126 Abs 1 Z 1 bis 6 im Einzelnen (sie sind die Wertung `sachNach126Abs1`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 132, 133, 134, 135 StGB, OGH RS0093851, RS0093845, RS0093492, RS0093781, RS0094038, RS0094117, RS0093896, RS0094283 | `rahmen_grenzen`, `rahmen_deliktsart`, `schwelle_grenzen`, `beurteile132_ausgaenge`, `beurteile133_ausgaenge`, `ausschluss_nur_mit_fonds_und_willen`

namespace AustrianLawLean.StGB.Vermoegensentziehung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen (und, wo das Gesetz sie nennt, wahlweise Geldstrafe). -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob ein höherer oder niedrigerer Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- Grundrahmen der §§ 132 bis 135: bis zu sechs Monaten oder bis zu 360 Tagessätzen.
    @key p132/abs1 @key p133/abs1 @key p134/abs1 @key p134/abs2 @key p135/abs1 -/
def rahmenGrund : Strafrahmen := ⟨0, 6, some 360⟩

/-- §§ 132 und 133, mittlere Stufe: bis zu drei Jahren.
    @key p132/abs2 @key p133/abs2 -/
def rahmenDreiJahre : Strafrahmen := ⟨0, 36, none⟩

/-- §§ 132 und 133, oberste Stufe: ein bis zehn Jahre. -/
def rahmenEinsBisZehn : Strafrahmen := ⟨12, 120, none⟩

/-- §§ 134 und 135, mittlere Stufe: bis zu zwei Jahren.
    @key p134/abs3 @key p135/abs2 -/
def rahmenZweiJahre : Strafrahmen := ⟨0, 24, none⟩

/-- §§ 134 und 135, oberste Stufe: sechs Monate bis fünf Jahre. -/
def rahmenSechsBisFuenf : Strafrahmen := ⟨6, 60, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt Unter- und Obergrenze zu und weder einen Monat darunter noch darüber; die Geldstrafe gibt es nur im Grundrahmen. -/
theorem rahmen_grenzen :
    rahmenGrund.zulaessig 6 = true ∧ rahmenGrund.zulaessig 7 = false ∧ rahmenGrund.geldstrafeZulaessig 360 = true ∧ rahmenGrund.geldstrafeZulaessig 361 = false ∧
    rahmenDreiJahre.zulaessig 36 = true ∧ rahmenDreiJahre.zulaessig 37 = false ∧ rahmenDreiJahre.geldstrafeZulaessig 1 = false ∧
    rahmenEinsBisZehn.zulaessig 11 = false ∧ rahmenEinsBisZehn.zulaessig 12 = true ∧ rahmenEinsBisZehn.zulaessig 120 = true ∧ rahmenEinsBisZehn.zulaessig 121 = false ∧
    rahmenZweiJahre.zulaessig 24 = true ∧ rahmenZweiJahre.zulaessig 25 = false ∧
    rahmenSechsBisFuenf.zulaessig 5 = false ∧ rahmenSechsBisFuenf.zulaessig 6 = true ∧ rahmenSechsBisFuenf.zulaessig 60 = true ∧ rahmenSechsBisFuenf.zulaessig 61 = false := by
  decide

/-- **Satz (Untergrenze):** Rahmen ohne Mindeststrafe lassen auch null Monate zu. -/
theorem rahmen_untergrenzen :
    rahmenGrund.zulaessig 0 = true ∧ rahmenDreiJahre.zulaessig 0 = true ∧ rahmenZweiJahre.zulaessig 0 = true := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17):** Grundrahmen, bis drei Jahre und bis zwei Jahre sind Vergehen; ein bis zehn und sechs Monate bis fünf Jahre sind Verbrechen. -/
theorem rahmen_deliktsart :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenGrund) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenDreiJahre) = .vergehen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenZweiJahre) = .vergehen ∧ AllgemeinerTeil.deliktsart true (alsDrohung rahmenEinsBisZehn) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmenSechsBisFuenf) = .verbrechen := by
  decide

/-- Hilfssatz: Ein verneintes rechtes Glied macht das Kleene-„und“ zu `nein`, gleich wie das linke ausfällt. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by
  cases a <;> rfl

/-- Aus einer Liste von Bedingungen mit Rahmen (höchster zuerst) wählt die Rechtsfolge: Der erste Rahmen, dessen Bedingung `ja` ist, gilt, wenn vorher keine Bedingung offen war; war vorher eine offen, ist
    der Rahmen offen; sonst gilt der Grundrahmen (auch hier `rahmenOffen`, wenn eine Bedingung offen war). -/
def waehleRahmen (stufen : List (Wertung × Strafrahmen)) (grund : Strafrahmen) (offenGesehen : Bool) : Ergebnis :=
  match stufen with
  | [] => if offenGesehen then .rahmenOffen else .strafbar grund
  | (.ja, r) :: _ => if offenGesehen then .rahmenOffen else .strafbar r
  | (.nein, _) :: rest => waehleRahmen rest grund offenGesehen
  | (.offen, _) :: rest => waehleRahmen rest grund true

/-- **Satz (Wirkung offener Bedingungen):** Eine offene Bedingung vor einer erfüllten macht den Rahmen offen; steht eine Bedingung offen, bleibt es auch ohne weitere Stufe offen; ohne offene Bedingung gilt die erste erfüllte Stufe, sonst der Grundrahmen. -/
theorem waehleRahmen_offen_wirkt (a b g : Strafrahmen) :
    waehleRahmen [(.offen, a), (.ja, b)] g false = .rahmenOffen ∧ waehleRahmen [(.nein, a)] g true = .rahmenOffen ∧ waehleRahmen [(.ja, a)] g true = .rahmenOffen ∧
    waehleRahmen [(.ja, a), (.ja, b)] g false = .strafbar a ∧ waehleRahmen [(.nein, a), (.ja, b)] g false = .strafbar b ∧ waehleRahmen [(.nein, a)] g false = .strafbar g := by
  simp [waehleRahmen]

/-- Der Wert übersteigt die Grenze (in Cent): `ja`, wenn größer, `nein`, wenn nicht größer, `offen`, wenn der Wert unbekannt ist. Genau die Grenze übersteigt sie nicht.
    @key p132/abs2 @key p133/abs2 @key p134/abs3 @key p135/abs2 -/
def schwelle (grenzeCent : Nat) (wertCent : Option Nat) : Wertung :=
  match wertCent with
  | none => .offen
  | some n => ofBool (decide (grenzeCent < n))

/-- **Satz (Wertgrenzen, beidseitig):** 5 000 Euro übersteigen die Grenze nicht, 5 000,01 Euro schon; 300 000 Euro nicht, 300 000,01 Euro schon; ein unbekannter Wert ist `offen`, nie `nein`. -/
theorem schwelle_grenzen :
    schwelle Delikte.wertgrenzeKleinCent (some 500000) = .nein ∧ schwelle Delikte.wertgrenzeKleinCent (some 500001) = .ja ∧
    schwelle Delikte.wertgrenzeGrossCent (some 30000000) = .nein ∧ schwelle Delikte.wertgrenzeGrossCent (some 30000001) = .ja ∧
    schwelle Delikte.wertgrenzeKleinCent none = .offen ∧ schwelle Delikte.wertgrenzeGrossCent none = .offen := by
  decide

/-! ## § 132: Entziehung von Energie -/

/-- Der Sachverhalt für § 132. -/
structure Energie where
  /-- Bereicherungsvorsatz: sich oder einen Dritten unrechtmäßig zu bereichern (Wertung). -/
  bereicherungsvorsatz : Wertung := .offen
  /-- Die Anlage dient der Gewinnung, Umformung, Zuführung oder Speicherung von Energie (Wertung; RS0093851). -/
  anlageDientEnergie : Wertung := .offen
  /-- Der Täter entzieht Energie (Wertung). -/
  entziehtEnergie : Wertung := .offen
  /-- Der Wert der entzogenen Energie in Cent; `none`, wenn unbekannt. -/
  wertCent : Option Nat := none
  deriving Repr

/-- § 132 Abs 1 (Kleene-„und“).
    @key p132/abs1 -/
def tatbestand132 (s : Energie) : Wertung := und s.bereicherungsvorsatz (und s.anlageDientEnergie s.entziehtEnergie)

/-- § 132 mit den Wertstufen des Abs 2. -/
def beurteile132 (s : Energie) : Ergebnis :=
  match tatbestand132 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(schwelle Delikte.wertgrenzeGrossCent s.wertCent, rahmenEinsBisZehn), (schwelle Delikte.wertgrenzeKleinCent s.wertCent, rahmenDreiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 132 Abs 1 voll erfüllt ist (Beispiel). -/
def voll132 : Energie :=
  { bereicherungsvorsatz := .ja, anlageDientEnergie := .ja, entziehtEnergie := .ja, wertCent := some 1000 }

/-- Das Beispiel `voll132` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll132_entschieden :
    voll132.bereicherungsvorsatz ≠ .offen ∧ voll132.anlageDientEnergie ≠ .offen ∧ voll132.entziehtEnergie ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll132` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll132_beispieldaten :
    voll132.wertCent = some 1000 :=
  rfl

/-- Befund (§ 132, alle Ausgänge): drei Stufen mit Grenzfällen; unbekannter Wert: `rahmenOffen`; ohne Vorsatz, ohne Anlage oder ohne Entziehen: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile132_ausgaenge :
    beurteile132 voll132 = .strafbar rahmenGrund ∧
    beurteile132 { voll132 with wertCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile132 { voll132 with wertCent := some 500001 } = .strafbar rahmenDreiJahre ∧
    beurteile132 { voll132 with wertCent := some 30000000 } = .strafbar rahmenDreiJahre ∧
    beurteile132 { voll132 with wertCent := some 30000001 } = .strafbar rahmenEinsBisZehn ∧
    beurteile132 { voll132 with wertCent := none } = .rahmenOffen ∧
    beurteile132 { voll132 with bereicherungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile132 { voll132 with anlageDientEnergie := .nein } = .keinTatbestand ∧
    beurteile132 { voll132 with entziehtEnergie := .nein } = .keinTatbestand ∧
    beurteile132 { voll132 with bereicherungsvorsatz := .offen } = .offen ∧
    beurteile132 { voll132 with anlageDientEnergie := .offen } = .offen ∧
    beurteile132 { voll132 with entziehtEnergie := .offen } = .offen := by
  decide

/-! ## § 133: Veruntreuung -/

/-- Der Sachverhalt für § 133. -/
structure Veruntreuung where
  /-- Das Gut ist dem Täter anvertraut worden (Wertung; RS0093896). -/
  anvertraut : Wertung := .offen
  /-- Der Täter eignet sich oder einem Dritten das Gut zu (Wertung; RS0094117). -/
  zueignung : Wertung := .offen
  /-- Der Täter handelt mit Bereicherungsvorsatz, sich oder den Dritten unrechtmäßig zu bereichern (Wertung, ohne den Ausschluss durch Ersatz; ein festgestellter Vorsatz wird nicht überstimmt, RS0094470 Z 2). -/
  bereicherungsvorsatz : Wertung := .offen
  /-- Der Aufrufer wertet, dass der Bereicherungsvorsatz durch sofortigen vollständigen Ersatz entfällt (Wertung; wirkt nur mit Deckungsfonds und Erstattungswillen, RS0094283, RS0094326). -/
  ersatzAusschluss : Wertung := .offen
  /-- Es besteht ein präsenter Deckungsfonds: freie, sofort verfügbare Mittel zum vollständigen Ersatz (Wertung; RS0094428, RS0094326, RS0094486). -/
  praesenterDeckungsfonds : Wertung := .offen
  /-- Der Täter ist zum sofortigen Ersatz willens (Wertung; RS0094283). -/
  erstattungswille : Wertung := .offen
  /-- Der Wert des Guts in Cent; `none`, wenn unbekannt. -/
  wertCent : Option Nat := none
  deriving Repr

/-- Der Ausschluss des Bereicherungsvorsatzes wirkt: Der Aufrufer wertet ihn als gegeben, und Deckungsfonds und Erstattungswille sind beide gegeben (notwendige Bedingung, Kleene-„und“).
    @key p133/abs1 -/
def ausschlussWirkt (s : Veruntreuung) : Wertung := und s.ersatzAusschluss (und s.praesenterDeckungsfonds s.erstattungswille)

/-- § 133 Abs 1: anvertrautes Gut zueignen mit Bereicherungsvorsatz, den der wirkende Ausschluss nicht beseitigt.
    @key p133/abs1 -/
def tatbestand133 (s : Veruntreuung) : Wertung :=
  und (und s.anvertraut s.zueignung) (und s.bereicherungsvorsatz (nicht (ausschlussWirkt s)))

/-- § 133 mit den Wertstufen des Abs 2. -/
def beurteile133 (s : Veruntreuung) : Ergebnis :=
  match tatbestand133 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(schwelle Delikte.wertgrenzeGrossCent s.wertCent, rahmenEinsBisZehn), (schwelle Delikte.wertgrenzeKleinCent s.wertCent, rahmenDreiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 133 Abs 1 voll erfüllt ist (Beispiel). -/
def voll133 : Veruntreuung :=
  { anvertraut := .ja, zueignung := .ja, bereicherungsvorsatz := .ja, praesenterDeckungsfonds := .nein, erstattungswille := .nein, ersatzAusschluss := .nein, wertCent := some 1000 }

/-- Das Beispiel `voll133` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll133_entschieden :
    voll133.anvertraut ≠ .offen ∧ voll133.zueignung ≠ .offen ∧ voll133.bereicherungsvorsatz ≠ .offen ∧ voll133.ersatzAusschluss ≠ .offen ∧ voll133.praesenterDeckungsfonds ≠ .offen ∧ voll133.erstattungswille ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll133` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll133_beispieldaten :
    voll133.wertCent = some 1000 :=
  rfl

/-- Befund (§ 133, alle Ausgänge): drei Stufen mit Grenzfällen; unbekannter Wert: `rahmenOffen`; Deckungsfonds mit Erstattungswillen und gewertetem Ausschluss: kein Tatbestand; ohne einen der beiden oder ohne gewerteten Ausschluss: erfüllt (offener Ausschluss: `offen`); ohne Anvertrauen, Zueignung oder Vorsatz: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile133_ausgaenge :
    beurteile133 voll133 = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with wertCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with wertCent := some 500001 } = .strafbar rahmenDreiJahre ∧
    beurteile133 { voll133 with wertCent := some 30000000 } = .strafbar rahmenDreiJahre ∧
    beurteile133 { voll133 with wertCent := some 30000001 } = .strafbar rahmenEinsBisZehn ∧
    beurteile133 { voll133 with wertCent := none } = .rahmenOffen ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .ja, ersatzAusschluss := .ja } = .keinTatbestand ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .ja, ersatzAusschluss := .nein } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .ja, ersatzAusschluss := .offen } = .offen ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .ja, ersatzAusschluss := .nein, bereicherungsvorsatz := .ja } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .nein, ersatzAusschluss := .ja } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .nein, erstattungswille := .ja, ersatzAusschluss := .ja } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .offen, ersatzAusschluss := .ja } = .offen ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .offen, erstattungswille := .nein, ersatzAusschluss := .ja } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with praesenterDeckungsfonds := .ja, erstattungswille := .ja, ersatzAusschluss := .ja, bereicherungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile133 { voll133 with ersatzAusschluss := .offen } = .strafbar rahmenGrund ∧
    beurteile133 { voll133 with anvertraut := .nein } = .keinTatbestand ∧
    beurteile133 { voll133 with zueignung := .nein } = .keinTatbestand ∧
    beurteile133 { voll133 with bereicherungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile133 { voll133 with anvertraut := .offen } = .offen ∧
    beurteile133 { voll133 with zueignung := .offen } = .offen ∧
    beurteile133 { voll133 with bereicherungsvorsatz := .offen } = .offen := by
  decide

/-- **Satz (RS0094283, notwendige Bedingung):** Fehlt Deckungsfonds oder Erstattungswille (`nein`), ist der Ausschluss wirkungslos: Das Ergebnis hängt dann nicht vom gewerteten Ausschluss ab. -/
theorem ausschluss_nur_mit_fonds_und_willen (s : Veruntreuung) (w : Wertung)
    (h : s.praesenterDeckungsfonds = .nein ∨ s.erstattungswille = .nein) :
    beurteile133 { s with ersatzAusschluss := w } = beurteile133 { s with ersatzAusschluss := .nein } := by
  have h1 : ∀ w' : Wertung, ausschlussWirkt { s with ersatzAusschluss := w' } = .nein := by
    intro w'
    rcases h with h | h <;> cases w' <;> cases hx : s.erstattungswille <;> cases hy : s.praesenterDeckungsfonds <;> simp_all [ausschlussWirkt, und]
  unfold beurteile133 tatbestand133
  rw [h1 w, h1 .nein]

/-- **Satz (nicht hinreichend):** Auch wenn Deckungsfonds und Erstattungswille beide gegeben sind, ändert das ein feststehendes Ergebnis nicht, solange der Aufrufer den Ausschluss nicht wertet (`nein`): Ein festgestellter Bereicherungsvorsatz bleibt. -/
theorem ausschluss_ohne_wertung_bleibt_erfuellt (s : Veruntreuung) (h1 : s.praesenterDeckungsfonds = .ja) (h2 : s.erstattungswille = .ja)
    (h3 : s.ersatzAusschluss = .nein) (ha : s.anvertraut = .ja) (hz : s.zueignung = .ja) (hb : s.bereicherungsvorsatz = .ja) :
    tatbestand133 s = .ja := by
  simp [tatbestand133, ausschlussWirkt, h1, h2, h3, ha, hz, hb, und, nicht]

/-- **Satz (Ausschluss wirkt):** Sind Deckungsfonds und Erstattungswille beide gegeben und wertet der Aufrufer den Ausschluss, ist § 133 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ausschluss_wirkt (s : Veruntreuung) (h1 : s.praesenterDeckungsfonds = .ja) (h2 : s.erstattungswille = .ja) (h3 : s.ersatzAusschluss = .ja) :
    beurteile133 s = .keinTatbestand := by
  have hb : ausschlussWirkt s = .ja := by simp [ausschlussWirkt, h1, h2, h3, und]
  have hn : nicht (ausschlussWirkt s) = .nein := by simp [hb, nicht]
  unfold beurteile133 tatbestand133
  rw [hn, und_nein_rechts, und_nein_rechts]

/-! ## § 134: Unterschlagung -/

/-- Der Sachverhalt für § 134. -/
structure Unterschlagung where
  /-- Das Gut ist fremd (Wertung; RS0093878, RS0093656). -/
  fremdesGut : Wertung := .offen
  /-- Abs 1: Der Täter hat das Gut gefunden oder es ist durch Irrtum oder sonst ohne sein Zutun in seinen Gewahrsam geraten (Wertung; RS0093478). -/
  gewahrsamOhneZutun : Wertung := .offen
  /-- Abs 2: Der Täter hat das Gut ohne Zueignungsvorsatz in seinen Gewahrsam gebracht (Wertung; RS0093552). -/
  gewahrsamOhneZueignungsvorsatz : Wertung := .offen
  /-- Der Gewahrsam wurde einvernehmlich mit dem Berechtigten erlangt (Wertung; RS0120456, RS0094555). -/
  einvernehmlichErlangt : Wertung := .offen
  /-- Der Täter eignet sich oder einem Dritten das Gut zu bzw. unterschlägt es (Wertung). -/
  zueignung : Wertung := .offen
  /-- Abs 1: Bereicherungsvorsatz (Wertung). -/
  bereicherungsvorsatz : Wertung := .offen
  /-- Der Wert des Guts in Cent; `none`, wenn unbekannt. -/
  wertCent : Option Nat := none
  deriving Repr

/-- § 134 Abs 1: fremdes Gut, gefunden oder ohne Zutun erlangt, zugeeignet mit Bereicherungsvorsatz; nicht einvernehmlich erlangt.
    @key p134/abs1 -/
def tatbestandAbs1 (s : Unterschlagung) : Wertung :=
  und (und s.fremdesGut s.gewahrsamOhneZutun) (und (und s.zueignung s.bereicherungsvorsatz) (nicht s.einvernehmlichErlangt))

/-- § 134 Abs 2: fremdes Gut, ohne Zueignungsvorsatz in Gewahrsam gebracht, unterschlagen; nicht einvernehmlich erlangt.
    @key p134/abs2 -/
def tatbestandAbs2 (s : Unterschlagung) : Wertung :=
  und (und s.fremdesGut s.gewahrsamOhneZueignungsvorsatz) (und s.zueignung (nicht s.einvernehmlichErlangt))

/-- § 134 mit den Wertstufen des Abs 3. -/
def beurteile134 (s : Unterschlagung) : Ergebnis :=
  match oder (tatbestandAbs1 s) (tatbestandAbs2 s) with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(schwelle Delikte.wertgrenzeGrossCent s.wertCent, rahmenSechsBisFuenf), (schwelle Delikte.wertgrenzeKleinCent s.wertCent, rahmenZweiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 134 Abs 1 voll erfüllt ist (Beispiel). -/
def voll134 : Unterschlagung :=
  { fremdesGut := .ja, gewahrsamOhneZutun := .ja, gewahrsamOhneZueignungsvorsatz := .nein, einvernehmlichErlangt := .nein, zueignung := .ja,
    bereicherungsvorsatz := .ja, wertCent := some 1000 }

/-- Das Beispiel `voll134` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll134_entschieden :
    voll134.fremdesGut ≠ .offen ∧ voll134.gewahrsamOhneZutun ≠ .offen ∧ voll134.gewahrsamOhneZueignungsvorsatz ≠ .offen ∧ voll134.einvernehmlichErlangt ≠ .offen ∧ voll134.zueignung ≠ .offen ∧ voll134.bereicherungsvorsatz ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll134` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll134_beispieldaten :
    voll134.wertCent = some 1000 :=
  rfl

/-- Befund (§ 134, alle Ausgänge): Abs 1 und Abs 2 mit denselben Stufen; drei Stufen mit Grenzfällen; unbekannter Wert: `rahmenOffen`; einvernehmlich erlangt, nicht fremd, ohne Gewahrsamsweg oder ohne Zueignung: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile134_ausgaenge :
    beurteile134 voll134 = .strafbar rahmenGrund ∧
    beurteile134 { voll134 with wertCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile134 { voll134 with wertCent := some 500001 } = .strafbar rahmenZweiJahre ∧
    beurteile134 { voll134 with wertCent := some 30000000 } = .strafbar rahmenZweiJahre ∧
    beurteile134 { voll134 with wertCent := some 30000001 } = .strafbar rahmenSechsBisFuenf ∧
    beurteile134 { voll134 with wertCent := none } = .rahmenOffen ∧
    beurteile134 { voll134 with gewahrsamOhneZutun := .nein, gewahrsamOhneZueignungsvorsatz := .ja, bereicherungsvorsatz := .nein } = .strafbar rahmenGrund ∧
    beurteile134 { voll134 with gewahrsamOhneZutun := .nein } = .keinTatbestand ∧
    beurteile134 { voll134 with einvernehmlichErlangt := .ja } = .keinTatbestand ∧
    beurteile134 { voll134 with fremdesGut := .nein } = .keinTatbestand ∧
    beurteile134 { voll134 with zueignung := .nein } = .keinTatbestand ∧
    beurteile134 { voll134 with bereicherungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile134 { voll134 with fremdesGut := .offen } = .offen ∧
    beurteile134 { voll134 with gewahrsamOhneZutun := .offen } = .offen ∧
    beurteile134 { voll134 with einvernehmlichErlangt := .offen } = .offen ∧
    beurteile134 { voll134 with zueignung := .offen } = .offen ∧
    beurteile134 { voll134 with bereicherungsvorsatz := .offen } = .offen := by
  decide

/-- **Satz (RS0120456, RS0094555):** Wurde der Gewahrsam einvernehmlich erlangt, ist § 134 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. Das sagt nichts über § 133. -/
theorem einvernehmlich_kein_tatbestand134 (s : Unterschlagung) (h : s.einvernehmlichErlangt = .ja) : beurteile134 s = .keinTatbestand := by
  have hn : nicht s.einvernehmlichErlangt = .nein := by simp [h, nicht]
  unfold beurteile134 tatbestandAbs1 tatbestandAbs2
  rw [hn, und_nein_rechts, und_nein_rechts, und_nein_rechts, und_nein_rechts]
  rfl

/-! ## § 135: Dauernde Sachentziehung -/

/-- Der Sachverhalt für § 135. -/
structure Sachentziehung where
  /-- Der Täter schädigt einen anderen (Wertung; RS0093409). -/
  schaedigtAnderen : Wertung := .offen
  /-- Die Sache ist eine fremde bewegliche Sache (Wertung; RS0093753). -/
  fremdeBeweglicheSache : Wertung := .offen
  /-- Der Täter entzieht die Sache aus dem Gewahrsam dauernd (Wertung; RS0093634, RS0093628, RS0093768). -/
  dauerndEntzogen : Wertung := .offen
  /-- Der Täter eignet sich die Sache weder selbst noch einem Dritten zu (Wertung; RS0093488). -/
  ohneZueignung : Wertung := .offen
  /-- Abs 2: Die Sache ist eine der in § 126 Abs 1 Z 1 bis 6 genannten (Wertung). -/
  sachNach126Abs1 : Wertung := .offen
  /-- Der Wert der Sache in Cent; `none`, wenn unbekannt. -/
  wertCent : Option Nat := none
  deriving Repr

/-- § 135 Abs 1 (Kleene-„und“).
    @key p135/abs1 -/
def tatbestand135 (s : Sachentziehung) : Wertung :=
  und (und s.schaedigtAnderen s.fremdeBeweglicheSache) (und s.dauerndEntzogen s.ohneZueignung)

/-- § 135 Abs 1 und 2: Grundrahmen; Sache nach § 126 Abs 1 Z 1 bis 6 oder Wert über 5 000 Euro: bis zwei Jahre; Wert über 300 000 Euro: sechs Monate bis fünf Jahre.
    @key p135/abs2 -/
def beurteile135 (s : Sachentziehung) : Ergebnis :=
  match tatbestand135 s with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja => waehleRahmen [(schwelle Delikte.wertgrenzeGrossCent s.wertCent, rahmenSechsBisFuenf),
                         (oder s.sachNach126Abs1 (schwelle Delikte.wertgrenzeKleinCent s.wertCent), rahmenZweiJahre)] rahmenGrund false

/-- Ein Sachverhalt, in dem § 135 Abs 1 voll erfüllt ist (Beispiel). -/
def voll135 : Sachentziehung :=
  { schaedigtAnderen := .ja, fremdeBeweglicheSache := .ja, dauerndEntzogen := .ja, ohneZueignung := .ja, sachNach126Abs1 := .nein, wertCent := some 1000 }

/-- Das Beispiel `voll135` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll135_entschieden :
    voll135.schaedigtAnderen ≠ .offen ∧ voll135.fremdeBeweglicheSache ≠ .offen ∧ voll135.dauerndEntzogen ≠ .offen ∧ voll135.ohneZueignung ≠ .offen ∧ voll135.sachNach126Abs1 ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll135` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll135_beispieldaten :
    voll135.wertCent = some 1000 :=
  rfl

/-- Befund (§ 135, alle Ausgänge): drei Stufen mit Grenzfällen; Sache nach § 126: mittlere Stufe unabhängig vom Wert; unbekannter Wert: `rahmenOffen`; ohne Schädigung, ohne fremde Sache, ohne dauernden Entzug oder mit Zueignung: kein Tatbestand; offene Wertungen: `offen`. -/
theorem beurteile135_ausgaenge :
    beurteile135 voll135 = .strafbar rahmenGrund ∧
    beurteile135 { voll135 with wertCent := some 500000 } = .strafbar rahmenGrund ∧
    beurteile135 { voll135 with wertCent := some 500001 } = .strafbar rahmenZweiJahre ∧
    beurteile135 { voll135 with wertCent := some 30000000 } = .strafbar rahmenZweiJahre ∧
    beurteile135 { voll135 with wertCent := some 30000001 } = .strafbar rahmenSechsBisFuenf ∧
    beurteile135 { voll135 with wertCent := none } = .rahmenOffen ∧
    beurteile135 { voll135 with sachNach126Abs1 := .ja } = .strafbar rahmenZweiJahre ∧
    beurteile135 { voll135 with sachNach126Abs1 := .ja, wertCent := some 30000001 } = .strafbar rahmenSechsBisFuenf ∧
    beurteile135 { voll135 with sachNach126Abs1 := .offen } = .rahmenOffen ∧
    beurteile135 { voll135 with schaedigtAnderen := .nein } = .keinTatbestand ∧
    beurteile135 { voll135 with fremdeBeweglicheSache := .nein } = .keinTatbestand ∧
    beurteile135 { voll135 with dauerndEntzogen := .nein } = .keinTatbestand ∧
    beurteile135 { voll135 with ohneZueignung := .nein } = .keinTatbestand ∧
    beurteile135 { voll135 with schaedigtAnderen := .offen } = .offen ∧
    beurteile135 { voll135 with fremdeBeweglicheSache := .offen } = .offen ∧
    beurteile135 { voll135 with dauerndEntzogen := .offen } = .offen ∧
    beurteile135 { voll135 with ohneZueignung := .offen } = .offen := by
  decide

/-- **Satz (nie mit Zueignung):** Eignet sich der Täter die Sache zu, ist § 135 nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. Das sagt nichts über §§ 127, 133, 134. -/
theorem zueignung_kein_tatbestand135 (s : Sachentziehung) (h : s.ohneZueignung = .nein) : beurteile135 s = .keinTatbestand := by
  unfold beurteile135 tatbestand135
  simp [h, und_nein_rechts]

end AustrianLawLean.StGB.Vermoegensentziehung
