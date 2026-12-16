import AustrianLawLean.Grundlagen.Wertung

/-!
# Korruption: Bestechlichkeit, Vorteilsannahme, Bestechung, Vorteilszuwendung, Verbotene Intervention (§§ 304 bis 309 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 304 (`NOR40254284`), § 305 (`NOR40254285`), § 306 (`NOR40254286`), § 307 (`NOR40254287`), § 307a (`NOR40254288`), § 307b (`NOR40254289`), § 308 (`NOR40254290`), § 309 (`NOR40140770`).

Das Modul prüft die acht Korruptionstatbestände nach Nehmerseite (§ 304, § 305, § 306), Geberseite (§ 307, § 307a, § 307b), Verbotene Intervention (§ 308) und Geschenkannahme und Bestechung von Bediensteten oder Beauftragten eines Unternehmens (§ 309). Alle Tatbestände haben dieselbe Rechenregel für die Strafdrohung: einen Grundrahmen und Wertstufen nach dem Wert des Vorteils, „3 000 Euro übersteigend“, „50 000 Euro übersteigend“ und (in § 304 bis § 307b) „300 000 Euro übersteigend“, alle streng („übersteigt“), Geld in Cent. Es gibt drei Staffeln (pflichtwidrig: § 304 und § 307; pflichtgemäß oder zur Beeinflussung: § 305, § 306, § 307a, § 307b; Intervention und Unternehmen: § 308 und § 309). Das Ergebnis trennt Tatbestand nicht erfüllt, nach anderer Norm (Subsidiarität), strafbar mit Rahmen und offen; „Tatbestand nicht erfüllt“ ist nie „straflos“.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 304 Abs 1 StGB:** „Ein Amtsträger oder Schiedsrichter, der für die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts einen Vorteil für sich oder einen Dritten fordert, annimmt oder sich versprechen lässt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Ebenso ist zu bestrafen, wer als von einem Gericht oder einer anderen Behörde für ein bestimmtes Verfahren bestellter Sachverständiger für die Erstattung eines unrichtigen Befundes oder Gutachtens einen Vorteil für sich oder einen Dritten fordert, annimmt oder sich versprechen lässt.“
* **§ 304 Abs 1a StGB:** „Ebenso ist zu bestrafen, wer als Kandidat für ein Amt für den Fall, dass er künftig Amtsträger sein würde, einen Vorteil für die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts in dieser Eigenschaft für sich oder einen Dritten fordert, annimmt oder sich versprechen lässt. Der Täter, der einen Vorteil fordert oder sich einen solchen versprechen lässt, ist nach diesem Absatz nur dann zu bestrafen, wenn er die Stellung als Amtsträger tatsächlich erlangt hat.“
* **§ 304 Abs 2 StGB:** „Wer die Tat in Bezug auf einen 3.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen, wer jedoch die Tat in Bezug auf einen 50.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu fünfzehn Jahren zu bestrafen.“
* **§ 304 Abs 3 StGB:** „Wer ausschließlich nach § 74 Abs. 1 Z 4a lit. b letzte Alternative Amtsträger ist, ist nach dieser Bestimmung strafbar, wenn er mit dem Vorsatz handelt, dass durch die Vornahme oder Unterlassung des Amtsgeschäftes die finanziellen Interessen der Union geschädigt oder wahrscheinlich geschädigt werden.“
* **§ 305 Abs 1 StGB:** „Ein Amtsträger oder Schiedsrichter, der für die pflichtgemäße Vornahme oder Unterlassung eines Amtsgeschäfts für sich oder einen Dritten einen Vorteil fordert oder einen ungebührlichen Vorteil (Abs. 4) annimmt oder sich versprechen lässt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 305 Abs 3 StGB:** „Wer die Tat in Bezug auf einen 3.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, wer jedoch die Tat in Bezug auf einen 50.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 305 Abs 4 StGB:** „Keine ungebührlichen Vorteile sind 1. Vorteile, deren Annahme gesetzlich erlaubt ist, oder die im Rahmen von Veranstaltungen gewährt werden, an deren Teilnahme ein amtlich oder sachlich gerechtfertigtes Interesse besteht, 2. Vorteile für gemeinnützige Zwecke (§ 35 BAO), auf deren Verwendung der Amtsträger, Schiedsrichter oder eine Person aus dem Familienkreis (§ 166 Abs. 1) des Amtsträgers oder Schiedsrichters keinen bestimmenden Einfluss ausübt, sowie 3. in Ermangelung von Erlaubnisnormen im Sinne der Z 1 orts- oder landesübliche Aufmerksamkeiten geringen Werts, es sei denn, dass die Tat gewerbsmäßig begangen wird.“
* **§ 305 Abs 5 StGB:** „§ 304 Abs. 3 gilt sinngemäß.“
* **§ 306 Abs 1 StGB:** „Ein Amtsträger oder Schiedsrichter, der außer in den Fällen der §§ 304 und 305 mit dem Vorsatz, sich dadurch in seiner Tätigkeit als Amtsträger oder Schiedsrichter beeinflussen zu lassen, für sich oder einen Dritten einen Vorteil fordert oder einen ungebührlichen Vorteil (§ 305 Abs. 4) annimmt oder sich versprechen lässt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 306 Abs 2 StGB:** „Wer die Tat in Bezug auf einen 3 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe bis zu drei Jahren, wer die Tat in Bezug auf einen 50 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 306 Abs 3 StGB:** „Wer lediglich einen geringfügigen Vorteil annimmt oder sich versprechen lässt, ist nach Abs. 1 nicht zu bestrafen, es sei denn, dass die Tat gewerbsmäßig begangen wird.“
* **§ 307 Abs 1 StGB:** „Wer einem Amtsträger oder Schiedsrichter für die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts einen Vorteil für ihn oder einen Dritten anbietet, verspricht oder gewährt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Ebenso ist zu bestrafen, wer einem Sachverständigen (§ 304 Abs. 1) für die Erstattung eines unrichtigen Befundes oder Gutachtens einen Vorteil für ihn oder einen Dritten anbietet, verspricht oder gewährt.“
* **§ 307 Abs 1a StGB:** „Ebenso ist zu bestrafen, wer einem Kandidaten für ein Amt für den Fall, dass dieser Amtsträger würde, für die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts in dieser Eigenschaft einen Vorteil für ihn oder einen Dritten anbietet, verspricht oder gewährt. Der Täter, der einen Vorteil anbietet oder verspricht, ist nach diesem Absatz nur dann zu bestrafen, wenn der Kandidat für ein Amt die Stellung als Amtsträger tatsächlich erlangt hat.“
* **§ 307 Abs 2 StGB:** „Wer die Tat in Bezug auf einen 3.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen, wer jedoch die Tat in Bezug auf einen 50.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu fünfzehn Jahren zu bestrafen.“
* **§ 307 Abs 3 StGB:** „Wer die Tat in Bezug auf eine Person begeht, die ausschließlich nach § 74 Abs. 1 Z 4a lit. b letzte Alternative Amtsträger ist, ist nach dieser Bestimmung strafbar, wenn er mit dem Vorsatz handelt, dass durch die Vornahme oder Unterlassung des Amtsgeschäftes die finanziellen Interessen der Union geschädigt oder wahrscheinlich geschädigt werden.“
* **§ 307a Abs 1 StGB:** „Wer einem Amtsträger oder Schiedsrichter für die pflichtgemäße Vornahme oder Unterlassung eines Amtsgeschäfts einen ungebührlichen Vorteil (§ 305 Abs. 4) für ihn oder einen Dritten anbietet, verspricht oder gewährt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 307a Abs 2 StGB:** „Wer die Tat in Bezug auf einen 3.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, wer jedoch die Tat in Bezug auf einen 50.000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 307a Abs 3 StGB:** „§ 307 Abs. 3 gilt sinngemäß.“
* **§ 307b Abs 1 StGB:** „Wer außer in den Fällen der §§ 307 und 307a einem Amtsträger oder Schiedsrichter einen ungebührlichen Vorteil (§ 305 Abs. 4) für ihn oder einen Dritten mit dem Vorsatz anbietet, verspricht oder gewährt, ihn dadurch in seiner Tätigkeit als Amtsträger oder Schiedsrichter zu beeinflussen, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 307b Abs 2 StGB:** „Wer die Tat in Bezug auf einen 3 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, wer jedoch die Tat in Bezug auf einen 50 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Übersteigt der Wert des Vorteils 300 000 Euro, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 308 Abs 1 StGB:** „Wer für sich oder einen Dritten dafür einen Vorteil fordert, annimmt oder sich versprechen lässt, dass er einen ungebührlichen Einfluss auf die Entscheidungsfindung eines Amtsträgers oder eines Schiedsrichters nehme, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 308 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer einem anderen dafür einen Vorteil anbietet, verspricht oder gewährt, dass dieser einen ungebührlichen Einfluss auf die Entscheidungsfindung eines Amtsträgers oder eines Schiedsrichters nehme.“
* **§ 308 Abs 3 StGB:** „Wer die Tat in Bezug auf einen 3 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. Wer die Tat in Bezug auf einen 50 000 Euro übersteigenden Wert des Vorteils begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 308 Abs 4 StGB:** „Eine Einflussnahme auf die Entscheidungsfindung eines Amtsträgers oder Schiedsrichters ist dann ungebührlich, wenn sie auf die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts abzielt oder mit dem Anbieten, Versprechen oder Gewähren eines ungebührlichen Vorteils (§ 305 Abs. 4) für den Amtsträger oder Schiedsrichter oder für ihn an einen Dritten verbunden ist.“
* **§ 308 Abs 5 StGB:** „Der Täter ist nicht nach den vorstehenden Absätzen zu bestrafen, wenn die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“
* **§ 309 Abs 1 StGB:** „Ein Bediensteter oder Beauftragter eines Unternehmens, der im geschäftlichen Verkehr für die pflichtwidrige Vornahme oder Unterlassung einer Rechtshandlung von einem anderen für sich oder einen Dritten einen Vorteil fordert, annimmt oder sich versprechen lässt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 309 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer einem Bediensteten oder Beauftragten eines Unternehmens im geschäftlichen Verkehr für die pflichtwidrige Vornahme oder Unterlassung einer Rechtshandlung für ihn oder einen Dritten einen Vorteil anbietet, verspricht oder gewährt.“
* **§ 309 Abs 3 StGB:** „Wer die Tat in Bezug auf einen 3 000 Euro übersteigenden Vorteil begeht, ist mit Freiheitsstrafe bis zu drei Jahren, übersteigt der Vorteil jedoch 50 000 Euro mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 304 (44 Treffer), § 305 (14), § 306 (6), § 307 (37), § 307a (7), § 307b (5), § 308 (5), § 309 (21); bei § 304, § 305, § 307 und § 309 sind mehr als zehn Treffer vorhanden, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 304 bis § 308, OGH **RS0130815** (`ECLI:AT:OGH0002:2016:RS0130815`): »Vorteile im Sinn der Korruptionstatbestände sind materielle wie immaterielle Leistungen, die zu einer Verbesserung der wirtschaftlichen, rechtlichen, gesellschaftlichen oder beruflichen Stellung des Annehmenden führen (können).« Dazu: »Leistungen, auf die der Empfänger einen rechtlich begründeten Anspruch hat, sind aus dem Begriff auszuklammern.« Das ist die Wertung `vorteil` in allen Sachverhalten.
* § 304 bis § 307a, OGH **RS0130816** (`ECLI:AT:OGH0002:2016:RS0130816`): »Tatbildlich sind auch Vorteile, die der Amtsträger für einen Dritten fordert, annimmt oder sich versprechen lässt. Dritter kann nach dem insoweit nicht differenzierenden Gesetzeswortlaut und mit Blick auf das geschützte Rechtsgut auch die vom Amtsträger vertretene Behörde (Dienststelle) sein.« Das Modell unterscheidet den Empfänger des Vorteils nicht (Amtsträger oder Dritter) und führt den Wert des Vorteils in `wertCent`.
* § 304, OGH **RS0095954** (`ECLI:AT:OGH0002:1982:RS0095954`): »§ 304 StGB umfaßt auch die Privatwirtschaftsverwaltung.« Daher kein Feld „Hoheitsverwaltung“ in `Bestechlichkeit`.
* § 304, OGH **RS0095972** (`ECLI:AT:OGH0002:1977:RS0095972`): »Ob der Vermögensvorteil vor, zugleich oder nach dem pflichtwidrig vorgenommenen (oder unterlassenen) Amtsgeschäft angenommen wurde ist gleichgültig.« Daher kein Zeitfeld.
* § 304, OGH **RS0096116** (`ECLI:AT:OGH0002:1985:RS0096116`): »"Pflichtwidrig" ist jede Parteilichkeit.« und »Folglich können auch Ermessungsentscheidungen "pflichtwidrig" sein.« Wertung `Bestechlichkeit.pflichtwidrig`.
* § 304, OGH **RS0096099** (`ECLI:AT:OGH0002:1980:RS0096099`): »Bei Ermessensentscheidungen kann eine Pflichtwidrigkeit (auch) dann vorliegen, wenn der Beamte dem Vermögensvorteil einen Einfluss auf seine - innerhalb des Ermessens liegende - Entscheidung einräumt.« Ebenfalls `pflichtwidrig`.
* § 304, OGH **RS0096009** (`ECLI:AT:OGH0002:1982:RS0096009`): »§ 304 StGB erfordert einen ursächlichen Zusammenhang zwischen Zuwendung einerseits und einem bestimmten Amtsgeschäft andererseits«, der nicht ohne weiteres angenommen werden könne, wenn die Hingabe des Geschenks dem allgemeinen „Wohlwollen“ diente. Wertung `Bestechlichkeit.zusammenhang`.
* § 304, OGH **RS0096125** (`ECLI:AT:OGH0002:1980:RS0096125`): »§ 304 Abs 1 StGB normiert völlig gleichwertige, beliebig vertauschbare Begehungsformen der Geschenkannahme durch Beamte (alternativer Mischtatbestand).« Fordern, Annehmen und Sich-versprechen-Lassen sind im Modell gleichwertig (`Nehmen`).
* § 304, OGH **RS0135461** (`ECLI:AT:OGH0002:2025:RS0135461`): »Verwirklicht der Täter in Bezug auf einen Vorteil mehrere Tatbestandsvarianten, wird die Tat durch deren erste vollendet und die Tat nur einmal zugerechnet.« Das Modell prüft eine Tat je Vorteil.
* § 304, OGH **RS0096174** (`ECLI:AT:OGH0002:1990:RS0096174`): Der Zusammenrechnungsgrundsatz des § 29 sei weder bei § 304 noch bei §§ 305 und 307 anwendbar, doch sei »bei mehreren, aus einem einheitlichen (Bestechungsvorsatz) Vorsatz aus demselben Anlass (vom selben Geschenkgeber) gewährten Geschenken« von deren Gesamtwert auszugehen. Das Modell nimmt den Gesamtwert eines einheitlichen Anlasses als `wertCent` (`gesamtwert`) und rechnet verschiedene Anlässe nicht zusammen.
* § 304, OGH **RS0128607** (`ECLI:AT:OGH0002:2013:RS0128607`): »Missbrauch der Amtsgewalt (§ 302 StGB) und Bestechlichkeit (§ 304 StGB) stehen im Verhältnis echter Konkurrenz zueinander.« Konkurrenz (siehe `Amtsmissbrauch`), nicht modelliert.
* § 304 und § 307, OGH **RS0135460** (`ECLI:AT:OGH0002:2025:RS0135460`): »Der unmittelbare Täter nach § 307 StGB ist wegen einer Bestechungshandlung nicht gleichzeitig wegen (§ 12 zweiter oder dritter Fall,) § 304 StGB zu bestrafen.« Beteiligung und Subsidiarität, nicht modelliert.
* § 305, OGH **RS0131549** (`ECLI:AT:OGH0002:2017:RS0131549`): § 59 Abs 2 BDG nehme orts- oder landesübliche Aufmerksamkeiten von geringem Wert vom Geschenkannahmeverbot aus; die Annahme sei daher »iSd § 305 Abs 4 Z 1 StGB gesetzlich erlaubt«, die Legaldefinition nach Z 3 »kommt insoweit nicht zur Anwendung.« Im Modell das Feld `Vorteilsart.erlaubnisnormen` (Z 3 gilt nur „in Ermangelung von Erlaubnisnormen“).
* § 305 bis § 307b, OGH **RS0134840** (`ECLI:AT:OGH0002:2024:RS0134840`): Die Subsumtion nach § 305 Abs 1 oder § 306 Abs 1 setze in den Varianten des Annehmens und Sich-Versprechen-Lassens, jene nach § 307a Abs 1 oder § 307b Abs 1 »in allen Tatvarianten (auch) einen auf die Ungebührlichkeit des Vorteils gerichteten Vorsatz des Täters voraus.« Wertung `ungebuehrlichVorsatz`.
* § 306 und § 307b, OGH **RS0133424** (`ECLI:AT:OGH0002:2020:RS0133424`): »Der Vorteil muss sich auf die künftige Tätigkeit als Amtsträger beziehen.« Zu `beeinflussungsvorsatz`.
* § 306, OGH **RS0096152** (`ECLI:AT:OGH0002:1983:RS0096152`): »Es muß ein erkennbarer Zusammenhang zwischen Vermögenszuwendung an den Beamten und einem Amtsgeschäft bestehen.« Der Rechtssatz stand in der Trefferliste zu § 306; ob er auf § 306 (der kein bestimmtes Amtsgeschäft nennt) übertragbar ist, ist nicht festgestellt, daher hat `Beeinflussung` kein Zusammenhangsfeld.
* § 306 und § 307a, OGH **RS0129093** (`ECLI:AT:OGH0002:2013:RS0129093`): Mitglieder des Europäischen Parlaments seien »auch "Gemeinschaftsbeamte" im Sinn des § 74 Abs 1 Z 4b StGB«; diese Begriffsbestimmung spiele für die Einordnung als Tatsubjekt der §§ 304 bis 307b StGB jedoch keine Rolle mehr. Der Täterkreis steht in der Wertung `amtstraeger` (Begriff nach § 74, nicht in diesem Paket).
* § 307, OGH **RS0133490** (`ECLI:AT:OGH0002:2021:RS0133490`): »Indirekte Vorteilsgewährung an den Amtsträger (etwa über einen Mittelsmann) begründet nicht unmittelbare, sondern – bei Vorliegen der übrigen Voraussetzungen – Bestimmungstäterschaft nach § 12 zweiter Fall StGB.« Beteiligung, nicht modelliert.
* § 307 bis § 309, OGH **RS0132513** (`ECLI:AT:OGH0002:2019:RS0132513`): »Aktive Korruption durch einen Machthaber begründet (auch wenn sie strafrechtlich relevant ist) für sich allein noch keinen Befugnismissbrauch im Sinn des Untreuetatbestands.« Zur Untreue (§ 153), nicht modelliert.
* § 308, OGH **RS0106576** (`ECLI:AT:OGH0002:1997:RS0106576`): »Bestimmung zur verbotenen Intervention ist rechtlich möglich.« Beteiligung, nicht modelliert.
* § 308, OGH **RS0082091** (`ECLI:AT:OGH0002:1975:RS0082091`): Das Begehren, eine Anzeige »fallen zu lassen« und stattdessen mit einer Ermahnung vorzugehen, sei »noch keine versuchte Verleitung zum Mißbrauch der Amtsgewalt, wenn die Verhängung einer Organstrafverfügung beziehungsweise die Ergreifung einer Maßnahme nach § 21 Abs 2 VStG zulässig sind.« Beispiel für `einflussUngebuehrlich = nein` (nicht auf Pflichtwidrigkeit gerichtet).
* § 309, OGH **RS0132511** (`ECLI:AT:OGH0002:2019:RS0132511`): »Der Tatbestand des § 309 (hier Abs 2) StGB setzt voraus, dass die (im funktionalen Zusammenhang mit der Bestechung oder Geschenkannahme stehende) Vornahme oder Unterlassung der Rechtshandlung selbst pflichtwidrig ist.« Dazu: »Die pflichtgemäße Vornahme oder Unterlassung von Rechtshandlungen im Austausch gegen Vorteile ist daher von § 309 StGB nicht erfasst.« Wertung `Unternehmensbestechung.pflichtwidrig`.
* § 309, OGH **RS0132760** (`ECLI:AT:OGH0002:2019:RS0132760`): »Unter Rechtshandlungen (iSd § 309 StGB) sind nur solche rechtsgeschäftliche oder prozessuale Handlungen zu verstehen, die (unmittelbar) rechtliche Wirkungen für das Unternehmen (auf welches sich die Bediensteten- oder Beauftragteneigenschaft bezieht) entfalten.« Wertung `Unternehmensbestechung.rechtshandlung`.
* § 309, OGH **RS0133669** (`ECLI:AT:OGH0002:2021:RS0133669`): »Beauftragter iSd § 309 StGB ist jede Person, die rechtsgeschäftlich für ein Unternehmen handeln darf oder zumindest eine faktische Möglichkeit der Einflussnahme auf betriebliche Entscheidungen hat.« Wertung `Unternehmensbestechung.bedienstetOderBeauftragter`.
* § 309, OGH **RS0089430** (`ECLI:AT:OGH0002:1990:RS0089430`): Mitglieder eines „Beirates“ einer juristischen Person scheinen in der taxativen Aufzählung des § 309 Abs 2 zweiter Satz nicht auf, die Ausdehnung des Täterkreises auf sie verstoße »gegen das Analogieverbot (§ 1 StGB)«. Hinweis zu `bedienstetOderBeauftragter` (Täterkreis nicht erweitern).
* § 309, OGH **RS0132761** (`ECLI:AT:OGH0002:2019:RS0132761`): »§ 309 StGB erfasst (wie § 304 StGB) auch Vorteile zu Gunsten Dritter. Der Geschäftsherr ist nach hA jedoch nicht als Dritter iSd § 309 StGB zu qualifizieren, sodass entsprechende Zuwendungen an ihn nicht tatbestandsmäßig sind.« Feld `Unternehmensbestechung.fuerGeschaeftsherrn`. Die Einordnung als „hA“ (herrschende Auffassung) steht im Rechtssatz selbst.
* Gelesen, nicht eingearbeitet: § 304 RS0132511 (zu § 309, dort), § 305 RS0094680, RS0106271 (zu § 309 und Untreue, ältere Fassung), RS0096036 (Vermögensvorteil durch Gewahrsamsbegründung), RS0096116 (oben); § 307a RS0096130 (zur früheren Zählung „§ 304 Abs 2“, nicht übertragen); § 309 RS0118043, RS0120155 (Untreue und Haftung der Organwalter).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 304 Abs 1 Satz 1 und § 307 Abs 1 Satz 1 verlangen „pflichtwidrige“ Amtsgeschäfte; RS0096116 und RS0096099 rechnen auch Ermessensentscheidungen dazu, wenn der Vorteil Einfluss hat. Das Modell überlässt die Einordnung der Wertung `pflichtwidrig`.
* § 305 Abs 4 Z 3 steht „in Ermangelung von Erlaubnisnormen im Sinne der Z 1“: Ob eine Erlaubnisnorm den Vorteil erlaubt oder nur ausdrücklich verbietet, sagt der Wortlaut nicht; das Modell nimmt: Gibt es Erlaubnisnormen, gilt Z 3 nicht; ob sie den Vorteil erlauben, ist dann die Wertung der Z 1.
* § 309 Abs 3 nennt den „Vorteil“ (nicht den „Wert des Vorteils“ wie in den anderen Paragraphen); das Modell rechnet den Wert in Cent.
* § 308 Abs 4 sagt „ist dann ungebührlich, wenn“; ob es außerhalb der beiden Fälle weitere ungebührliche Einflussnahmen gibt, sagt der Wortlaut nicht. Das Modell setzt die Ungebührlichkeit nur bei einem der beiden Fälle auf `ja`, sonst bleibt sie `offen`.
* § 308 Abs 3 hat nur zwei Wertstufen (3 000 und 50 000 Euro), nicht drei wie § 304 bis § 307b.

## Befunde

* **Wertgrenzen streng, drei Staffeln (`staffel_grenzen_pflichtwidrig`, `staffel_grenzen_pflichtgemaess`, `staffel_grenzen_intervention`):** Genau 3 000 Euro bleiben in der Grundstufe, ein Cent mehr nicht; ebenso bei 50 000 und 300 000 Euro. Die Staffel für § 308 und § 309 kennt keine Stufe über 300 000 Euro.
* **Nehmen vs. Geben bei Kandidaten (`kandidat_fordern_ohne_stellung`):** Fordern oder Sich-Versprechen-Lassen eines Kandidaten ist nur strafbar, wenn er die Stellung als Amtsträger tatsächlich erlangt hat; das Annehmen nicht. Ebenso beim Anbieten und Versprechen an einen Kandidaten (§ 307 Abs 1a Satz 2).
* **Ungebührlich nur, wenn kein Ausnahmegrund greift (`ungebuehrlich_beispiele`):** Die drei Ausnahmen des § 305 Abs 4 (erlaubt, gemeinnützig, orts- oder landesüblich ohne Erlaubnisnorm und nicht gewerbsmäßig) machen den Vorteil nicht ungebührlich; ohne feststehenden Ausnahmegrund bleibt die Wertung offen oder `ja`.
* **Annehmen verlangt Ungebührlichkeit, Fordern nicht (`fordern_ohne_ungebuehrlichkeit`):** § 305 Abs 1: Wer einen Vorteil fordert, ist unabhängig von der Ungebührlichkeit erfasst; wer ihn annimmt oder sich versprechen lässt, nur bei einem ungebührlichen Vorteil.
* **Geringfügiger Vorteil (`geringfuegig_nicht_strafbar`):** § 306 Abs 3: Wer lediglich einen geringfügigen Vorteil annimmt oder sich versprechen lässt, ist nicht zu bestrafen (Ergebnis `nichtZuBestrafen`, nach dem Tatbestand und vor der Subsidiarität), es sei denn gewerbsmäßig; Fordern bleibt strafbar.
* **Annahmen:** Alle unbestimmten Begriffe (Amtsträger, Vorteil, pflichtwidrig, ungebührlich, geringfügig, Einfluss, Rechtshandlung) sind Wertungen des Aufrufers mit Voreinstellung `offen`; der Wert des Vorteils ist eine Tatsache in Cent. Der Begriff „Amtsträger“ (§ 74 Abs 1 Z 4a) und die Unionsregel (`nurUnionsAmtstraeger`, `unionsVorsatz`) sind als Feld geführt, nicht hergeleitet. Rahmen in ganzen Monaten (ein Jahr gleich 12 Monate).

## Nicht modelliert

* Beteiligung (§ 12 StGB, RS0133490, RS0135460), Konkurrenzen (RS0128607 und andere), Verjährung, Tagessatzhöhe, die Begriffsbestimmungen in § 74 Abs 1 Z 4a (Amtsträger) und Z 4b, und die Berechnung des Werts eines nicht geldwerten Vorteils; die Fassungen vor dem Korruptionsstrafrechtsänderungsgesetz (RS0096130 usw.).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 304 bis 309 StGB (Korruptionsdelikte, drei Strafrahmenstaffeln), OGH RS0082091, RS0089430, RS0094680, RS0095954, RS0095972, RS0096009, RS0096036, RS0096099, RS0096116, RS0096125, RS0096130, RS0096152, RS0096174, RS0106271, RS0106576, RS0118043, RS0120155, RS0128607, RS0129093, RS0130815, RS0130816, RS0131549, RS0132511, RS0132513, RS0132760, RS0132761, RS0133424, RS0133490, RS0133669, RS0134840, RS0135460, RS0135461 | `staffel_grenzen_pflichtwidrig`, `staffel_grenzen_pflichtgemaess`, `staffel_grenzen_intervention`, `gesamtwert_hebt`, `ergebnis_beispiele`, `kandidat_fordern_ohne_stellung`, `bedingungen_beispiele`, `ungebuehrlich_beispiele`, `fordern_ohne_ungebuehrlichkeit`, `geringfuegig_nicht_strafbar`

namespace AustrianLawLean.StGB.Korruption

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten (keine Geldstrafe in diesem Abschnitt). -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Korruptionstatbestände. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Die Tat ist nach einer anderen Norm zu bestrafen (Subsidiarität). -/
  | nachAndererNorm
  /-- Der Tatbestand ist erfüllt, die Tat ist aber nicht zu bestrafen (Strafausschluss, etwa § 306 Abs 3). -/
  | nichtZuBestrafen
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Wertstufen eines Tatbestands: Grundrahmen und Rahmen für Vorteile über 3 000, über 50 000 und (wo vorgesehen) über 300 000 Euro. -/
structure Staffel where
  /-- Rahmen bis einschließlich 3 000 Euro. -/
  basis : Rahmen
  /-- Rahmen über 3 000 Euro. -/
  ueber3000 : Rahmen
  /-- Rahmen über 50 000 Euro. -/
  ueber50000 : Rahmen
  /-- Rahmen über 300 000 Euro (`none`: keine dritte Stufe, es bleibt bei der Stufe über 50 000 Euro). -/
  ueber300000 : Option Rahmen
  deriving DecidableEq, Repr

/-- 3 000 Euro in Cent. -/
def grenze3000 : Nat := 300000
/-- 50 000 Euro in Cent. -/
def grenze50000 : Nat := 5000000
/-- 300 000 Euro in Cent. -/
def grenze300000 : Nat := 30000000

/-- Rahmen nach dem Wert des Vorteils (in Cent): Die Grenzen sind streng („übersteigt“).
    @key p304/abs2/satz1, p304/abs2/satz2, p305/abs3/satz1, p305/abs3/satz2, p306/abs2/satz1, p306/abs2/satz2, p307/abs2/satz1, p307/abs2/satz2,
    p307a/abs2/satz1, p307a/abs2/satz2, p307b/abs2/satz1, p307b/abs2/satz2, p308/abs3/satz1, p308/abs3/satz2, p309/abs3 -/
def rahmenNachWert (s : Staffel) (wertCent : Nat) : Rahmen :=
  if grenze300000 < wertCent then s.ueber300000.getD s.ueber50000
  else if grenze50000 < wertCent then s.ueber50000
  else if grenze3000 < wertCent then s.ueber3000
  else s.basis

/-- Staffel bei pflichtwidriger Amtsführung (§ 304 Abs 1 und 2, § 307 Abs 1 und 2): bis 3 Jahre; über 3 000 Euro 6 Monate bis 5 Jahre; über 50 000 Euro 1 bis 10 Jahre;
    über 300 000 Euro 1 bis 15 Jahre.
    @key p304/t1/satz1, p307/abs1/satz1 -/
def staffelPflichtwidrig : Staffel := ⟨⟨0, 36⟩, ⟨6, 60⟩, ⟨12, 120⟩, some ⟨12, 180⟩⟩

/-- Staffel bei pflichtgemäßer Amtsführung und Beeinflussung (§ 305, § 306, § 307a, § 307b): bis 2 Jahre; über 3 000 Euro bis 3 Jahre; über 50 000 Euro 6 Monate bis 5 Jahre;
    über 300 000 Euro 1 bis 10 Jahre. -/
def staffelPflichtgemaess : Staffel := ⟨⟨0, 24⟩, ⟨0, 36⟩, ⟨6, 60⟩, some ⟨12, 120⟩⟩

/-- Staffel bei Verbotener Intervention und bei Unternehmensbestechung (§ 308 Abs 1 bis 3, § 309): bis 2 Jahre; über 3 000 Euro bis 3 Jahre; über 50 000 Euro 6 Monate bis 5 Jahre;
    keine Stufe über 300 000 Euro. -/
def staffelIntervention : Staffel := ⟨⟨0, 24⟩, ⟨0, 36⟩, ⟨6, 60⟩, none⟩

/-- Befund (Staffel pflichtwidrig, Grenzen): Genau 3 000, 50 000 und 300 000 Euro bleiben in der niedrigeren Stufe, ein Cent mehr führt in die höhere. -/
theorem staffel_grenzen_pflichtwidrig :
    rahmenNachWert staffelPflichtwidrig 300000 = ⟨0, 36⟩ ∧
    rahmenNachWert staffelPflichtwidrig 300001 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtwidrig 5000000 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtwidrig 5000001 = ⟨12, 120⟩ ∧
    rahmenNachWert staffelPflichtwidrig 30000000 = ⟨12, 120⟩ ∧
    rahmenNachWert staffelPflichtwidrig 30000001 = ⟨12, 180⟩ := by
  decide

/-- Befund (Staffel pflichtgemäß, Grenzen). -/
theorem staffel_grenzen_pflichtgemaess :
    rahmenNachWert staffelPflichtgemaess 300000 = ⟨0, 24⟩ ∧
    rahmenNachWert staffelPflichtgemaess 300001 = ⟨0, 36⟩ ∧
    rahmenNachWert staffelPflichtgemaess 5000000 = ⟨0, 36⟩ ∧
    rahmenNachWert staffelPflichtgemaess 5000001 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtgemaess 30000000 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelPflichtgemaess 30000001 = ⟨12, 120⟩ := by
  decide

/-- Befund (Staffel Intervention und Unternehmen, Grenzen): Über 300 000 Euro bleibt es bei der Stufe über 50 000 Euro. -/
theorem staffel_grenzen_intervention :
    rahmenNachWert staffelIntervention 300000 = ⟨0, 24⟩ ∧
    rahmenNachWert staffelIntervention 300001 = ⟨0, 36⟩ ∧
    rahmenNachWert staffelIntervention 5000000 = ⟨0, 36⟩ ∧
    rahmenNachWert staffelIntervention 5000001 = ⟨6, 60⟩ ∧
    rahmenNachWert staffelIntervention 30000001 = ⟨6, 60⟩ := by
  decide

/-- Gesamtwert mehrerer Vorteile aus einem einheitlichen Anlass (RS0096174; keine Zusammenrechnung nach § 29 über verschiedene Anlässe), in Cent. -/
def gesamtwert (vorteile : List Nat) : Nat := vorteile.foldl (· + ·) 0

/-- Befund (RS0096174): Zwei Geschenke zu je 2 000 Euro aus einem Anlass haben den Gesamtwert 4 000 Euro und fallen in die Stufe über 3 000 Euro; einzeln blieben sie darunter. -/
theorem gesamtwert_hebt :
    rahmenNachWert staffelPflichtwidrig (gesamtwert [200000]) = ⟨0, 36⟩ ∧
    gesamtwert [] = 0 ∧
    rahmenNachWert staffelPflichtwidrig (gesamtwert [300000]) = ⟨0, 36⟩ ∧
    rahmenNachWert staffelPflichtwidrig (gesamtwert [200000, 200000]) = ⟨6, 60⟩ := by
  decide

/-- Konjunktion über eine Liste von Wertungen (Kleene: ein `nein` schlägt jedes `offen`). -/
def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-- Ergebnis aus der Tatbestandswertung und dem Rahmen. -/
def ergebnis (tb : Wertung) (r : Rahmen) : Ergebnis :=
  match tb with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar r

/-- Ergebnis mit Subsidiaritätsklausel (die Tat ist nach einer anderen Norm mit Strafe bedroht): ist der Tatbestand erfüllt und die Tat nach der anderen Norm bedroht, `nachAndererNorm`. -/
def ergebnisSubsidiaer (tb anderer : Wertung) (r : Rahmen) : Ergebnis :=
  match tb with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match anderer with
    | ja => .nachAndererNorm
    | offen => .offen
    | nein => .strafbar r

/-- Befund (Hilfsfunktionen, alle Zweige). -/
theorem ergebnis_beispiele :
    alle [ja, ja] = ja ∧ alle [ja, nein, offen] = nein ∧ alle [ja, offen] = offen ∧ alle [] = ja ∧
    ergebnis ja ⟨0, 1⟩ = .strafbar ⟨0, 1⟩ ∧ ergebnis nein ⟨0, 1⟩ = .keinTatbestand ∧ ergebnis offen ⟨0, 1⟩ = .offen ∧
    ergebnisSubsidiaer ja nein ⟨0, 1⟩ = .strafbar ⟨0, 1⟩ ∧ ergebnisSubsidiaer ja ja ⟨0, 1⟩ = .nachAndererNorm ∧
    ergebnisSubsidiaer ja offen ⟨0, 1⟩ = .offen ∧ ergebnisSubsidiaer nein ja ⟨0, 1⟩ = .keinTatbestand ∧
    ergebnisSubsidiaer offen ja ⟨0, 1⟩ = .offen := by
  decide

/-- Art des Nehmens (Nehmerseite): fordern, annehmen, sich versprechen lassen. -/
inductive Nehmen where
  /-- Fordern. -/
  | fordern
  /-- Annehmen. -/
  | annehmen
  /-- Sich versprechen lassen. -/
  | versprechenLassen
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Art des Gebens (Geberseite): anbieten, versprechen, gewähren. -/
inductive Geben where
  /-- Anbieten. -/
  | anbieten
  /-- Versprechen. -/
  | versprechen
  /-- Gewähren. -/
  | gewaehren
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist es eine Handlung der Nehmerseite (nicht „andere“)? -/
def Nehmen.istTat (h : Nehmen) : Wertung := ofBool (decide (h ≠ .andere))

/-- Ist es eine Handlung der Geberseite (nicht „andere“)? -/
def Geben.istTat (h : Geben) : Wertung := ofBool (decide (h ≠ .andere))

/-- Wer nimmt oder empfängt: Amtsträger oder Schiedsrichter, bestellter Sachverständiger, Kandidat für ein Amt. -/
inductive Person where
  /-- Amtsträger oder Schiedsrichter. -/
  | amtstraeger
  /-- Von einem Gericht oder einer anderen Behörde für ein bestimmtes Verfahren bestellter Sachverständiger (§ 304 Abs 1 zweiter Satz). -/
  | sachverstaendiger
  /-- Kandidat für ein Amt, für den Fall, dass er künftig Amtsträger sein würde (Abs 1a). -/
  | kandidat
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 304 (Bestechlichkeit). -/
structure Bestechlichkeit where
  /-- Die Art des Täters. -/
  taeter : Person
  /-- Der Täter hat die Eigenschaft seiner Art (Amtsträger, Sachverständiger oder Kandidat; Wertung). -/
  eigenschaft : Wertung := .offen
  /-- Die Handlung. -/
  handlung : Nehmen
  /-- Es handelt sich um einen Vorteil im Sinn der Korruptionstatbestände (RS0130815; Wertung). -/
  vorteil : Wertung := .offen
  /-- Das Amtsgeschäft (der Befund oder das Gutachten, bei Kandidaten das künftige Amtsgeschäft) ist pflichtwidrig oder unrichtig (RS0096116, RS0096099; Wertung). -/
  pflichtwidrig : Wertung := .offen
  /-- Es besteht der ursächliche Zusammenhang zwischen Vorteil und bestimmtem Amtsgeschäft (RS0096009; Wertung). -/
  zusammenhang : Wertung := .offen
  /-- Der Täter ist Amtsträger geworden (Abs 1a Satz 2: bei Fordern und Sich-Versprechen-Lassen als Kandidat Voraussetzung; Tatsache). -/
  stellungErlangt : Bool
  /-- Der Täter ist ausschließlich nach § 74 Abs 1 Z 4a lit b letzte Alternative Amtsträger (Abs 3; Tatsache). -/
  nurUnionsAmtstraeger : Bool
  /-- Er handelt mit dem Vorsatz, dass die finanziellen Interessen der Union geschädigt oder wahrscheinlich geschädigt werden (Abs 3; Wertung). -/
  unionsVorsatz : Wertung := .offen
  /-- Wert des Vorteils in Cent (bei einheitlichem Anlass der Gesamtwert, RS0096174). -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- Abs 1a Satz 2 (und § 307 Abs 1a Satz 2): Ist der Täter Kandidat, ist das Fordern oder Sich-Versprechen-Lassen (bei § 307: Anbieten oder Versprechen) nur strafbar, wenn er die Stellung
    als Amtsträger tatsächlich erlangt hat. -/
def kandidatBedingung (kandidat nurFordernArt stellungErlangt : Bool) : Wertung :=
  ofBool (!(kandidat && nurFordernArt) || stellungErlangt)

/-- Abs 3: Wer ausschließlich als Amtsträger der Union gilt, ist nur strafbar, wenn er mit dem Vorsatz handelt, die finanziellen Interessen der Union zu schädigen. -/
def unionsBedingung (nurUnion : Bool) (vorsatz : Wertung) : Wertung :=
  if nurUnion then vorsatz else ja

/-- § 304: Bestechlichkeit. Tatbestand: Täter (Amtsträger, Schiedsrichter, Sachverständiger, Kandidat), Handlung, Vorteil, pflichtwidrig, Zusammenhang, Bedingung des Kandidaten, Unionsregel;
    Rahmen nach dem Wert (Abs 2).
    @key p304/t1/satz1, p304/t1/satz2, p304/abs1a/satz1, p304/abs1a/satz2, p304/abs3 -/
def beurteile304 (b : Bestechlichkeit) : Ergebnis :=
  ergebnis
    (alle [ofBool (decide (b.taeter ≠ .andere)), b.eigenschaft, b.handlung.istTat, b.vorteil, b.pflichtwidrig, b.zusammenhang,
           kandidatBedingung (decide (b.taeter = .kandidat)) (decide (b.handlung ≠ .annehmen)) b.stellungErlangt,
           unionsBedingung b.nurUnionsAmtstraeger b.unionsVorsatz])
    (rahmenNachWert staffelPflichtwidrig b.wertCent)

/-- Ein Sachverhalt, in dem § 304 erfüllt ist (Beispiel): ein Amtsträger nimmt einen Vorteil von 1 000 Euro für ein pflichtwidriges Amtsgeschäft an. -/
def muster304 : Bestechlichkeit :=
  { taeter := .amtstraeger, eigenschaft := .ja, handlung := .annehmen, vorteil := .ja, pflichtwidrig := .ja, zusammenhang := .ja, stellungErlangt := false,
    nurUnionsAmtstraeger := false, unionsVorsatz := .nein, wertCent := 100000 }

/-- Befund (§ 304, alle Ausgänge). -/
theorem beispiele304 :
    beurteile304 muster304 = .strafbar ⟨0, 36⟩ ∧
    beurteile304 { muster304 with taeter := .sachverstaendiger, handlung := .fordern } = .strafbar ⟨0, 36⟩ ∧
    beurteile304 { muster304 with wertCent := 300001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile304 { muster304 with wertCent := 5000001 } = .strafbar ⟨12, 120⟩ ∧
    beurteile304 { muster304 with wertCent := 30000001 } = .strafbar ⟨12, 180⟩ ∧
    beurteile304 { muster304 with taeter := .andere } = .keinTatbestand ∧
    beurteile304 { muster304 with eigenschaft := .nein } = .keinTatbestand ∧
    beurteile304 { muster304 with eigenschaft := .offen } = .offen ∧
    beurteile304 { muster304 with handlung := .andere } = .keinTatbestand ∧
    beurteile304 { muster304 with vorteil := .nein } = .keinTatbestand ∧
    beurteile304 { muster304 with pflichtwidrig := .nein } = .keinTatbestand ∧
    beurteile304 { muster304 with zusammenhang := .nein } = .keinTatbestand ∧
    beurteile304 { muster304 with pflichtwidrig := .offen } = .offen := by
  decide

/-- **Satz (Kandidat, Abs 1a Satz 2):** Fordert oder lässt sich ein Kandidat einen Vorteil versprechen und erlangt er die Stellung nicht, ist § 304 nicht erfüllt; nimmt er ihn an, ist die
    Stellung ohne Bedeutung. -/
theorem kandidat_fordern_ohne_stellung :
    beurteile304 { muster304 with taeter := .kandidat, handlung := .fordern, stellungErlangt := false } = .keinTatbestand ∧
    beurteile304 { muster304 with taeter := .kandidat, handlung := .versprechenLassen, stellungErlangt := false } = .keinTatbestand ∧
    beurteile304 { muster304 with taeter := .kandidat, handlung := .fordern, stellungErlangt := true } = .strafbar ⟨0, 36⟩ ∧
    beurteile304 { muster304 with taeter := .kandidat, handlung := .annehmen, stellungErlangt := false } = .strafbar ⟨0, 36⟩ := by
  decide

/-- Befund (§ 304 Abs 3): Wer ausschließlich Amtsträger der Union ist, ist nur mit Unionsvorsatz strafbar; offener Vorsatz: offen. -/
theorem beispiele304_union :
    beurteile304 { muster304 with nurUnionsAmtstraeger := true, unionsVorsatz := .nein } = .keinTatbestand ∧
    beurteile304 { muster304 with nurUnionsAmtstraeger := true, unionsVorsatz := .ja } = .strafbar ⟨0, 36⟩ ∧
    beurteile304 { muster304 with nurUnionsAmtstraeger := true, unionsVorsatz := .offen } = .offen ∧
    beurteile304 { muster304 with nurUnionsAmtstraeger := false, unionsVorsatz := .nein } = .strafbar ⟨0, 36⟩ := by
  decide

/-- Befund (Hilfsfunktionen): die Bedingungen des Kandidaten und der Union. -/
theorem bedingungen_beispiele :
    kandidatBedingung true true false = nein ∧ kandidatBedingung true true true = ja ∧ kandidatBedingung true false false = ja ∧
    kandidatBedingung false true false = ja ∧
    unionsBedingung true nein = nein ∧ unionsBedingung true ja = ja ∧ unionsBedingung false nein = ja := by
  decide

/-- Eigenschaften des Vorteils nach § 305 Abs 4: Wann ist ein Vorteil keine ungebührlicher? -/
structure Vorteilsart where
  /-- Z 1: Die Annahme des Vorteils ist gesetzlich erlaubt oder er wird im Rahmen einer Veranstaltung gewährt, an deren Teilnahme ein amtlich oder sachlich gerechtfertigtes Interesse besteht (Wertung). -/
  erlaubt : Wertung := .offen
  /-- Z 2: Vorteil für gemeinnützige Zwecke (§ 35 BAO), auf deren Verwendung weder der Amtsträger noch eine Person aus seinem Familienkreis bestimmenden Einfluss ausübt (Wertung). -/
  gemeinnuetzigOhneEinfluss : Wertung := .offen
  /-- Z 3: Orts- oder landesübliche Aufmerksamkeit geringen Werts (Wertung). -/
  ortsueblichGeringWert : Wertung := .offen
  /-- Es gibt Erlaubnisnormen im Sinn der Z 1 (RS0131549: dann gilt Z 3 nicht; Tatsache). -/
  erlaubnisnormen : Bool
  /-- Z 3: Die Tat wird gewerbsmäßig begangen (Wertung). -/
  gewerbsmaessig : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 305 Abs 4: Ein Vorteil ist ungebührlich, wenn keine der drei Ausnahmen greift. Z 3 nur „in Ermangelung von Erlaubnisnormen“ und wenn nicht gewerbsmäßig. `ja`: ungebührlich;
    `nein`: nicht ungebührlich; `offen`: unentschieden.
    @key p305/abs4/satz1, p305/abs4/z1, p305/abs4/z2, p305/abs4/z3 -/
def ungebuehrlich (v : Vorteilsart) : Wertung :=
  let z3 : Wertung := if v.erlaubnisnormen then nein else und v.ortsueblichGeringWert (nicht v.gewerbsmaessig)
  nicht (oder v.erlaubt (oder v.gemeinnuetzigOhneEinfluss z3))

/-- Ein Vorteil, bei dem keine Ausnahme greift (Beispiel). -/
def mustertVorteil : Vorteilsart :=
  { erlaubt := .nein, gemeinnuetzigOhneEinfluss := .nein, ortsueblichGeringWert := .nein, erlaubnisnormen := false, gewerbsmaessig := .nein }

/-- Befund (§ 305 Abs 4): Jede der drei Ausnahmen macht den Vorteil nicht ungebührlich; Z 3 nur ohne Erlaubnisnormen und ohne Gewerbsmäßigkeit; ohne Ausnahme ungebührlich. -/
theorem ungebuehrlich_beispiele :
    ungebuehrlich mustertVorteil = ja ∧
    ungebuehrlich { mustertVorteil with erlaubt := .ja } = nein ∧
    ungebuehrlich { mustertVorteil with gemeinnuetzigOhneEinfluss := .ja } = nein ∧
    ungebuehrlich { mustertVorteil with ortsueblichGeringWert := .ja } = nein ∧
    ungebuehrlich { mustertVorteil with ortsueblichGeringWert := .ja, erlaubnisnormen := true } = ja ∧
    ungebuehrlich { mustertVorteil with ortsueblichGeringWert := .ja, gewerbsmaessig := .ja } = ja ∧
    ungebuehrlich { mustertVorteil with ortsueblichGeringWert := .ja, gewerbsmaessig := .offen } = offen ∧
    ungebuehrlich { mustertVorteil with erlaubt := .offen } = offen := by
  decide

/-- Sachverhalt zu § 305 (Vorteilsannahme). -/
structure Vorteilsannahme where
  /-- Der Täter ist Amtsträger oder Schiedsrichter (Wertung). -/
  amtstraeger : Wertung := .offen
  /-- Die Handlung. -/
  handlung : Nehmen
  /-- Vorteil im Sinn der Korruptionstatbestände (Wertung). -/
  vorteil : Wertung := .offen
  /-- Es geht um die pflichtgemäße Vornahme oder Unterlassung eines Amtsgeschäfts (Wertung). -/
  pflichtgemaess : Wertung := .offen
  /-- Die Art des Vorteils (für Abs 4). -/
  art : Vorteilsart
  /-- Vorsatz auch auf die Ungebührlichkeit gerichtet (RS0134840; bei Annehmen und Sich-Versprechen-Lassen; Wertung). -/
  ungebuehrlichVorsatz : Wertung := .offen
  /-- Abs 5: ausschließlich Amtsträger der Union (Tatsache). -/
  nurUnionsAmtstraeger : Bool
  /-- Abs 5: Unionsvorsatz (Wertung). -/
  unionsVorsatz : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 305 Abs 1 (mit Abs 3 und 5): Fordern erfasst jeden Vorteil, Annehmen und Sich-Versprechen-Lassen nur einen ungebührlichen Vorteil, den der Täter auch als ungebührlich erkennt.
    @key p305/abs1, p305/abs3/satz1, p305/abs3/satz2, p305/abs5 -/
def beurteile305 (v : Vorteilsannahme) : Ergebnis :=
  let ungebuehrlichKeit : Wertung :=
    match v.handlung with
    | .fordern => ja
    | _ => und (ungebuehrlich v.art) v.ungebuehrlichVorsatz
  ergebnis
    (alle [v.amtstraeger, v.handlung.istTat, v.vorteil, v.pflichtgemaess, ungebuehrlichKeit, unionsBedingung v.nurUnionsAmtstraeger v.unionsVorsatz])
    (rahmenNachWert staffelPflichtgemaess v.wertCent)

/-- Ein Sachverhalt, in dem § 305 erfüllt ist (Beispiel): Annehmen eines ungebührlichen Vorteils von 500 Euro. -/
def muster305 : Vorteilsannahme :=
  { amtstraeger := .ja, handlung := .annehmen, vorteil := .ja, pflichtgemaess := .ja, art := mustertVorteil, ungebuehrlichVorsatz := .ja,
    nurUnionsAmtstraeger := false, unionsVorsatz := .nein, wertCent := 50000 }

/-- Befund (§ 305, alle Ausgänge). -/
theorem beispiele305 :
    beurteile305 muster305 = .strafbar ⟨0, 24⟩ ∧
    beurteile305 { muster305 with wertCent := 300001 } = .strafbar ⟨0, 36⟩ ∧
    beurteile305 { muster305 with wertCent := 5000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile305 { muster305 with wertCent := 30000001 } = .strafbar ⟨12, 120⟩ ∧
    beurteile305 { muster305 with amtstraeger := .nein } = .keinTatbestand ∧
    beurteile305 { muster305 with handlung := .andere } = .keinTatbestand ∧
    beurteile305 { muster305 with vorteil := .nein } = .keinTatbestand ∧
    beurteile305 { muster305 with pflichtgemaess := .nein } = .keinTatbestand ∧
    beurteile305 { muster305 with art := { mustertVorteil with erlaubt := .ja } } = .keinTatbestand ∧
    beurteile305 { muster305 with ungebuehrlichVorsatz := .nein } = .keinTatbestand ∧
    beurteile305 { muster305 with nurUnionsAmtstraeger := true, unionsVorsatz := .nein } = .keinTatbestand ∧
    beurteile305 { muster305 with amtstraeger := .offen } = .offen := by
  decide

/-- **Satz (Fordern ohne Ungebührlichkeit):** Wer einen Vorteil fordert, ist von der Ungebührlichkeit und vom Ungebührlichkeitsvorsatz unabhängig: Ein erlaubter Vorteil, der gefordert
    wird, ist trotzdem erfasst. -/
theorem fordern_ohne_ungebuehrlichkeit :
    beurteile305 { muster305 with handlung := .fordern, art := { mustertVorteil with erlaubt := .ja }, ungebuehrlichVorsatz := .nein } = .strafbar ⟨0, 24⟩ ∧
    beurteile305 { muster305 with handlung := .versprechenLassen, art := { mustertVorteil with erlaubt := .ja } } = .keinTatbestand := by
  decide

/-- Sachverhalt zu § 306 (Vorteilsannahme zur Beeinflussung). -/
structure Beeinflussung where
  /-- Der Täter ist Amtsträger oder Schiedsrichter (Wertung). -/
  amtstraeger : Wertung := .offen
  /-- Die Handlung. -/
  handlung : Nehmen
  /-- Vorteil im Sinn der Korruptionstatbestände (Wertung). -/
  vorteil : Wertung := .offen
  /-- Der Täter handelt mit dem Vorsatz, sich dadurch in seiner Tätigkeit als Amtsträger oder Schiedsrichter beeinflussen zu lassen (RS0133424; Wertung). -/
  beeinflussungsvorsatz : Wertung := .offen
  /-- Die Art des Vorteils (für den Begriff „ungebührlich“). -/
  art : Vorteilsart
  /-- Vorsatz auch auf die Ungebührlichkeit (RS0134840; Wertung). -/
  ungebuehrlichVorsatz : Wertung := .offen
  /-- Die Tat ist nach § 304 oder § 305 mit Strafe bedroht (Wertung). -/
  nach304Oder305 : Wertung := .offen
  /-- Abs 3: Der Täter nimmt lediglich einen geringfügigen Vorteil an oder lässt sich ihn versprechen (Wertung). -/
  geringfuegig : Wertung := .offen
  /-- Abs 3: Die Tat wird gewerbsmäßig begangen (Wertung). -/
  gewerbsmaessig : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 306 Abs 3: Wer lediglich einen geringfügigen Vorteil annimmt oder sich versprechen lässt, ist nach Abs 1 nicht zu bestrafen, es sei denn, die Tat wird gewerbsmäßig begangen.
    Gilt nur für Annehmen und Sich-Versprechen-Lassen, nicht für Fordern. `ja`: die Ausnahme greift (nicht zu bestrafen).
    @key p306/abs3 -/
def geringfuegigAusgenommen (h : Nehmen) (geringfuegig gewerbsmaessig : Wertung) : Wertung :=
  match h with
  | .fordern => nein
  | _ => und geringfuegig (nicht gewerbsmaessig)

/-- § 306: Tatbestand (Amtsträger, Vorteil, Beeinflussungsvorsatz, bei Annehmen und Sich-Versprechen-Lassen ungebührlich), Abs 3 (geringfügig), Subsidiarität zu
    §§ 304 und 305, dann Rahmen (Abs 2).
    @key p306/abs1, p306/abs2/satz1, p306/abs2/satz2 -/
def beurteile306 (b : Beeinflussung) : Ergebnis :=
  let ungebuehrlichKeit : Wertung :=
    match b.handlung with
    | .fordern => ja
    | _ => und (ungebuehrlich b.art) b.ungebuehrlichVorsatz
  let tat := alle [b.amtstraeger, b.handlung.istTat, b.vorteil, b.beeinflussungsvorsatz, ungebuehrlichKeit]
  match tat with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match geringfuegigAusgenommen b.handlung b.geringfuegig b.gewerbsmaessig with
    | ja => .nichtZuBestrafen
    | offen => .offen
    | nein => ergebnisSubsidiaer ja b.nach304Oder305 (rahmenNachWert staffelPflichtgemaess b.wertCent)

/-- Ein Sachverhalt, in dem § 306 erfüllt ist (Beispiel). -/
def muster306 : Beeinflussung :=
  { amtstraeger := .ja, handlung := .annehmen, vorteil := .ja, beeinflussungsvorsatz := .ja, art := mustertVorteil,
    ungebuehrlichVorsatz := .ja, nach304Oder305 := .nein, geringfuegig := .nein, gewerbsmaessig := .nein, wertCent := 50000 }

/-- Befund (§ 306, alle Ausgänge). -/
theorem beispiele306 :
    beurteile306 muster306 = .strafbar ⟨0, 24⟩ ∧
    beurteile306 { muster306 with wertCent := 300001 } = .strafbar ⟨0, 36⟩ ∧
    beurteile306 { muster306 with wertCent := 5000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile306 { muster306 with amtstraeger := .nein } = .keinTatbestand ∧
    beurteile306 { muster306 with handlung := .andere } = .keinTatbestand ∧
    beurteile306 { muster306 with vorteil := .nein } = .keinTatbestand ∧
    beurteile306 { muster306 with beeinflussungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile306 { muster306 with ungebuehrlichVorsatz := .nein } = .keinTatbestand ∧
    beurteile306 { muster306 with wertCent := 30000001 } = .strafbar ⟨12, 120⟩ ∧
    beurteile306 { muster306 with nach304Oder305 := .ja } = .nachAndererNorm ∧
    beurteile306 { muster306 with nach304Oder305 := .offen } = .offen ∧
    beurteile306 { muster306 with beeinflussungsvorsatz := .offen } = .offen := by
  decide

/-- **Satz (geringfügiger Vorteil):** Wer lediglich einen geringfügigen Vorteil annimmt oder sich versprechen lässt, ist nicht erfasst, außer gewerbsmäßig; Fordern bleibt erfasst. -/
theorem geringfuegig_nicht_strafbar :
    beurteile306 { muster306 with geringfuegig := .ja } = .nichtZuBestrafen ∧
    beurteile306 { muster306 with geringfuegig := .ja, gewerbsmaessig := .ja } = .strafbar ⟨0, 24⟩ ∧
    beurteile306 { muster306 with geringfuegig := .ja, handlung := .fordern } = .strafbar ⟨0, 24⟩ ∧
    beurteile306 { muster306 with geringfuegig := .ja, handlung := .versprechenLassen } = .nichtZuBestrafen ∧
    beurteile306 { muster306 with geringfuegig := .ja, vorteil := .nein } = .keinTatbestand ∧
    beurteile306 { muster306 with geringfuegig := .offen } = .offen := by
  decide

/-- Sachverhalt zu § 307 (Bestechung). -/
structure Bestechung where
  /-- Die Art des Empfängers. -/
  empfaenger : Person
  /-- Der Empfänger hat die Eigenschaft seiner Art (Amtsträger, Sachverständiger oder Kandidat; Wertung). -/
  eigenschaft : Wertung := .offen
  /-- Die Handlung des Täters. -/
  handlung : Geben
  /-- Vorteil im Sinn der Korruptionstatbestände (Wertung). -/
  vorteil : Wertung := .offen
  /-- Das Amtsgeschäft oder der Befund ist pflichtwidrig oder unrichtig (Wertung). -/
  pflichtwidrig : Wertung := .offen
  /-- Der Kandidat hat die Stellung als Amtsträger tatsächlich erlangt (Abs 1a Satz 2: bei Anbieten und Versprechen Voraussetzung; Tatsache). -/
  stellungErlangt : Bool
  /-- Abs 3: Der Empfänger ist ausschließlich nach § 74 Abs 1 Z 4a lit b letzte Alternative Amtsträger (Tatsache). -/
  nurUnionsAmtstraeger : Bool
  /-- Abs 3: Unionsvorsatz (Wertung). -/
  unionsVorsatz : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 307: Bestechung; wie § 304 spiegelbildlich (Empfänger Amtsträger, Schiedsrichter, Sachverständiger oder Kandidat). Bei Kandidaten ist Anbieten oder Versprechen nur strafbar, wenn er die Stellung
    erlangt (Abs 1a Satz 2), das Gewähren nicht.
    @key p307/abs1/satz1, p307/abs1/satz2, p307/abs1a/satz1, p307/abs1a/satz2, p307/abs3 -/
def beurteile307 (b : Bestechung) : Ergebnis :=
  ergebnis
    (alle [ofBool (decide (b.empfaenger ≠ .andere)), b.eigenschaft, b.handlung.istTat, b.vorteil, b.pflichtwidrig,
           kandidatBedingung (decide (b.empfaenger = .kandidat)) (decide (b.handlung ≠ .gewaehren)) b.stellungErlangt,
           unionsBedingung b.nurUnionsAmtstraeger b.unionsVorsatz])
    (rahmenNachWert staffelPflichtwidrig b.wertCent)

/-- Ein Sachverhalt, in dem § 307 erfüllt ist (Beispiel): Gewähren eines Vorteils von 1 000 Euro an einen Amtsträger für ein pflichtwidriges Amtsgeschäft. -/
def muster307 : Bestechung :=
  { empfaenger := .amtstraeger, eigenschaft := .ja, handlung := .gewaehren, vorteil := .ja, pflichtwidrig := .ja, stellungErlangt := false, nurUnionsAmtstraeger := false,
    unionsVorsatz := .nein, wertCent := 100000 }

/-- Befund (§ 307, alle Ausgänge, dazu der Kandidat). -/
theorem beispiele307 :
    beurteile307 muster307 = .strafbar ⟨0, 36⟩ ∧
    beurteile307 { muster307 with empfaenger := .sachverstaendiger, handlung := .anbieten } = .strafbar ⟨0, 36⟩ ∧
    beurteile307 { muster307 with wertCent := 300001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile307 { muster307 with wertCent := 30000001 } = .strafbar ⟨12, 180⟩ ∧
    beurteile307 { muster307 with empfaenger := .andere } = .keinTatbestand ∧
    beurteile307 { muster307 with eigenschaft := .nein } = .keinTatbestand ∧
    beurteile307 { muster307 with eigenschaft := .offen } = .offen ∧
    beurteile307 { muster307 with handlung := .andere } = .keinTatbestand ∧
    beurteile307 { muster307 with vorteil := .nein } = .keinTatbestand ∧
    beurteile307 { muster307 with pflichtwidrig := .nein } = .keinTatbestand ∧
    beurteile307 { muster307 with empfaenger := .kandidat, handlung := .anbieten, stellungErlangt := false } = .keinTatbestand ∧
    beurteile307 { muster307 with empfaenger := .kandidat, handlung := .versprechen, stellungErlangt := true } = .strafbar ⟨0, 36⟩ ∧
    beurteile307 { muster307 with empfaenger := .kandidat, handlung := .gewaehren, stellungErlangt := false } = .strafbar ⟨0, 36⟩ ∧
    beurteile307 { muster307 with nurUnionsAmtstraeger := true, unionsVorsatz := .nein } = .keinTatbestand ∧
    beurteile307 { muster307 with pflichtwidrig := .offen } = .offen := by
  decide

/-- Sachverhalt zu § 307a (Vorteilszuwendung). -/
structure Vorteilszuwendung where
  /-- Der Empfänger ist Amtsträger oder Schiedsrichter (Wertung). -/
  amtstraeger : Wertung := .offen
  /-- Die Handlung. -/
  handlung : Geben
  /-- Vorteil (Wertung). -/
  vorteil : Wertung := .offen
  /-- Pflichtgemäße Vornahme oder Unterlassung eines Amtsgeschäfts (Wertung). -/
  pflichtgemaess : Wertung := .offen
  /-- Die Art des Vorteils (für „ungebührlich“). -/
  art : Vorteilsart
  /-- Vorsatz auch auf die Ungebührlichkeit (RS0134840; bei allen Tatvarianten; Wertung). -/
  ungebuehrlichVorsatz : Wertung := .offen
  /-- Abs 3 (§ 307 Abs 3 sinngemäß): Der Empfänger ist ausschließlich Amtsträger der Union (Tatsache). -/
  nurUnionsAmtstraeger : Bool
  /-- Unionsvorsatz (Wertung). -/
  unionsVorsatz : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 307a: Der Täter bietet einem Amtsträger oder Schiedsrichter für die pflichtgemäße Vornahme oder Unterlassung einen ungebührlichen Vorteil an, verspricht oder gewährt ihn;
    der Vorsatz muss auch die Ungebührlichkeit umfassen.
    @key p307a/abs1, p307a/abs2/satz1, p307a/abs2/satz2, p307a/abs3 -/
def beurteile307a (v : Vorteilszuwendung) : Ergebnis :=
  ergebnis
    (alle [v.amtstraeger, v.handlung.istTat, v.vorteil, v.pflichtgemaess, ungebuehrlich v.art, v.ungebuehrlichVorsatz,
           unionsBedingung v.nurUnionsAmtstraeger v.unionsVorsatz])
    (rahmenNachWert staffelPflichtgemaess v.wertCent)

/-- Ein Sachverhalt, in dem § 307a erfüllt ist (Beispiel). -/
def muster307a : Vorteilszuwendung :=
  { amtstraeger := .ja, handlung := .gewaehren, vorteil := .ja, pflichtgemaess := .ja, art := mustertVorteil, ungebuehrlichVorsatz := .ja,
    nurUnionsAmtstraeger := false, unionsVorsatz := .nein, wertCent := 50000 }

/-- Befund (§ 307a, alle Ausgänge). -/
theorem beispiele307a :
    beurteile307a muster307a = .strafbar ⟨0, 24⟩ ∧
    beurteile307a { muster307a with wertCent := 300001 } = .strafbar ⟨0, 36⟩ ∧
    beurteile307a { muster307a with wertCent := 30000001 } = .strafbar ⟨12, 120⟩ ∧
    beurteile307a { muster307a with amtstraeger := .nein } = .keinTatbestand ∧
    beurteile307a { muster307a with handlung := .andere } = .keinTatbestand ∧
    beurteile307a { muster307a with vorteil := .nein } = .keinTatbestand ∧
    beurteile307a { muster307a with pflichtgemaess := .nein } = .keinTatbestand ∧
    beurteile307a { muster307a with art := { mustertVorteil with erlaubt := .ja } } = .keinTatbestand ∧
    beurteile307a { muster307a with ungebuehrlichVorsatz := .nein } = .keinTatbestand ∧
    beurteile307a { muster307a with nurUnionsAmtstraeger := true, unionsVorsatz := .nein } = .keinTatbestand ∧
    beurteile307a { muster307a with vorteil := .offen } = .offen := by
  decide

/-- Sachverhalt zu § 307b (Vorteilszuwendung zur Beeinflussung). -/
structure ZuwendungBeeinflussung where
  /-- Der Empfänger ist Amtsträger oder Schiedsrichter (Wertung). -/
  amtstraeger : Wertung := .offen
  /-- Die Handlung. -/
  handlung : Geben
  /-- Vorteil (Wertung). -/
  vorteil : Wertung := .offen
  /-- Die Art des Vorteils (für „ungebührlich“). -/
  art : Vorteilsart
  /-- Vorsatz, den Empfänger dadurch in seiner Tätigkeit als Amtsträger oder Schiedsrichter zu beeinflussen (RS0133424; Wertung). -/
  beeinflussungsvorsatz : Wertung := .offen
  /-- Vorsatz auch auf die Ungebührlichkeit (RS0134840; Wertung). -/
  ungebuehrlichVorsatz : Wertung := .offen
  /-- Die Tat ist nach § 307 oder § 307a mit Strafe bedroht (Wertung). -/
  nach307Oder307a : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 307b: Außer in den Fällen der §§ 307 und 307a bietet der Täter einem Amtsträger oder Schiedsrichter einen ungebührlichen Vorteil mit dem Vorsatz an, ihn zu beeinflussen;
    Subsidiarität, dann der Rahmen nach dem Wert (Abs 2).
    @key p307b/abs1, p307b/abs2/satz1, p307b/abs2/satz2 -/
def beurteile307b (z : ZuwendungBeeinflussung) : Ergebnis :=
  ergebnisSubsidiaer
    (alle [z.amtstraeger, z.handlung.istTat, z.vorteil, ungebuehrlich z.art, z.beeinflussungsvorsatz, z.ungebuehrlichVorsatz])
    z.nach307Oder307a
    (rahmenNachWert staffelPflichtgemaess z.wertCent)

/-- Ein Sachverhalt, in dem § 307b erfüllt ist (Beispiel). -/
def muster307b : ZuwendungBeeinflussung :=
  { amtstraeger := .ja, handlung := .anbieten, vorteil := .ja, art := mustertVorteil, beeinflussungsvorsatz := .ja, ungebuehrlichVorsatz := .ja,
    nach307Oder307a := .nein, wertCent := 50000 }

/-- Befund (§ 307b, alle Ausgänge). -/
theorem beispiele307b :
    beurteile307b muster307b = .strafbar ⟨0, 24⟩ ∧
    beurteile307b { muster307b with wertCent := 5000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile307b { muster307b with wertCent := 30000001 } = .strafbar ⟨12, 120⟩ ∧
    beurteile307b { muster307b with amtstraeger := .nein } = .keinTatbestand ∧
    beurteile307b { muster307b with handlung := .andere } = .keinTatbestand ∧
    beurteile307b { muster307b with vorteil := .nein } = .keinTatbestand ∧
    beurteile307b { muster307b with art := { mustertVorteil with gemeinnuetzigOhneEinfluss := .ja } } = .keinTatbestand ∧
    beurteile307b { muster307b with beeinflussungsvorsatz := .nein } = .keinTatbestand ∧
    beurteile307b { muster307b with ungebuehrlichVorsatz := .nein } = .keinTatbestand ∧
    beurteile307b { muster307b with nach307Oder307a := .ja } = .nachAndererNorm ∧
    beurteile307b { muster307b with nach307Oder307a := .offen } = .offen := by
  decide

/-- Handlung nach § 308: Nehmerseite (Abs 1) oder Geberseite (Abs 2). -/
inductive Handlung308 where
  /-- Abs 1: Für einen Vorteil, dass der Täter ungebührlichen Einfluss nehme: fordern. -/
  | fordern
  /-- Abs 1: annehmen. -/
  | annehmen
  /-- Abs 1: sich versprechen lassen. -/
  | versprechenLassen
  /-- Abs 2: einem anderen dafür einen Vorteil anbieten. -/
  | anbieten
  /-- Abs 2: versprechen. -/
  | versprechen
  /-- Abs 2: gewähren. -/
  | gewaehren
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 308 (Verbotene Intervention). -/
structure Intervention where
  /-- Die Handlung. -/
  handlung : Handlung308
  /-- Es handelt sich um einen Vorteil (Wertung). -/
  vorteil : Wertung := .offen
  /-- Der Einfluss richtet sich auf die Entscheidungsfindung eines Amtsträgers oder Schiedsrichters (Wertung). -/
  aufAmtstraeger : Wertung := .offen
  /-- Abs 4: Die Einflussnahme zielt auf die pflichtwidrige Vornahme oder Unterlassung eines Amtsgeschäfts ab (RS0082091; Wertung). -/
  zieltAufPflichtwidrigkeit : Wertung := .offen
  /-- Abs 4: Die Einflussnahme ist mit dem Anbieten, Versprechen oder Gewähren eines ungebührlichen Vorteils an den Amtsträger oder Schiedsrichter (oder an einen Dritten für ihn) verbunden (Wertung). -/
  verbundenMitUngebuehrlichemVorteil : Wertung := .offen
  /-- Abs 5: Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Wertung). -/
  strengerBedroht : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 308 Abs 4: Eine Einflussnahme ist ungebührlich, wenn sie auf die pflichtwidrige Vornahme oder Unterlassung abzielt oder mit einem ungebührlichen Vorteil für den Amtsträger verbunden ist. Der Wortlaut sagt „dann, wenn“, nicht „nur dann, wenn“: Fehlen beide Fälle, steht die Ungebührlichkeit nicht fest und das Ergebnis ist `offen`, nicht `nein`.
    @key p308/abs4 -/
def einflussUngebuehrlich (i : Intervention) : Wertung :=
  match oder i.zieltAufPflichtwidrigkeit i.verbundenMitUngebuehrlichemVorteil with
  | ja => ja
  | _ => offen

/-- § 308: Tatbestand (Handlung nach Abs 1 oder 2, Vorteil, Einfluss auf Amtsträger, ungebührlich), Abs 5 (Subsidiarität), Rahmen (Abs 3, nur zwei Wertstufen).
    @key p308/abs1, p308/abs2, p308/abs3/satz1, p308/abs3/satz2, p308/abs5 -/
def beurteile308 (i : Intervention) : Ergebnis :=
  ergebnisSubsidiaer
    (alle [ofBool (decide (i.handlung ≠ .andere)), i.vorteil, i.aufAmtstraeger, einflussUngebuehrlich i])
    i.strengerBedroht
    (rahmenNachWert staffelIntervention i.wertCent)

/-- Ein Sachverhalt, in dem § 308 erfüllt ist (Beispiel). -/
def muster308 : Intervention :=
  { handlung := .annehmen, vorteil := .ja, aufAmtstraeger := .ja, zieltAufPflichtwidrigkeit := .ja, verbundenMitUngebuehrlichemVorteil := .nein,
    strengerBedroht := .nein, wertCent := 50000 }

/-- Befund (§ 308, alle Ausgänge). -/
theorem beispiele308 :
    beurteile308 muster308 = .strafbar ⟨0, 24⟩ ∧
    beurteile308 { muster308 with handlung := .gewaehren } = .strafbar ⟨0, 24⟩ ∧
    beurteile308 { muster308 with zieltAufPflichtwidrigkeit := .nein, verbundenMitUngebuehrlichemVorteil := .ja } = .strafbar ⟨0, 24⟩ ∧
    beurteile308 { muster308 with wertCent := 300001 } = .strafbar ⟨0, 36⟩ ∧
    beurteile308 { muster308 with wertCent := 5000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile308 { muster308 with wertCent := 30000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile308 { muster308 with handlung := .andere } = .keinTatbestand ∧
    beurteile308 { muster308 with vorteil := .nein } = .keinTatbestand ∧
    beurteile308 { muster308 with aufAmtstraeger := .nein } = .keinTatbestand ∧
    beurteile308 { muster308 with zieltAufPflichtwidrigkeit := .nein, verbundenMitUngebuehrlichemVorteil := .nein } = .offen ∧
    beurteile308 { muster308 with strengerBedroht := .ja } = .nachAndererNorm ∧
    beurteile308 { muster308 with strengerBedroht := .offen } = .offen := by
  decide

/-- Sachverhalt zu § 309 (Geschenkannahme und Bestechung von Bediensteten oder Beauftragten). -/
structure Unternehmensbestechung where
  /-- Nehmerseite (Abs 1: fordern, annehmen, versprechen lassen) oder Geberseite (Abs 2: anbieten, versprechen, gewähren) als Handlung nach `Handlung308`
      (die Konstruktoren `fordern` bis `gewaehren` bedeuten dasselbe). -/
  handlung : Handlung308
  /-- Der Nehmende (Abs 1) oder der Empfänger (Abs 2) ist Bediensteter oder Beauftragter eines Unternehmens (RS0133669, RS0089430; Wertung). -/
  bedienstetOderBeauftragter : Wertung := .offen
  /-- Im geschäftlichen Verkehr (Wertung). -/
  geschaeftlicherVerkehr : Wertung := .offen
  /-- Die Handlung ist eine Rechtshandlung mit unmittelbaren rechtlichen Wirkungen für das Unternehmen (RS0132760; Wertung). -/
  rechtshandlung : Wertung := .offen
  /-- Die Vornahme oder Unterlassung der Rechtshandlung ist selbst pflichtwidrig (RS0132511; Wertung). -/
  pflichtwidrig : Wertung := .offen
  /-- Vorteil (Wertung). -/
  vorteil : Wertung := .offen
  /-- Der Vorteil kommt dem Geschäftsherrn zugute: dann nicht tatbestandsmäßig (RS0132761; Wertung). -/
  fuerGeschaeftsherrn : Wertung := .offen
  /-- Wert des Vorteils in Cent. -/
  wertCent : Nat
  deriving DecidableEq, Repr

/-- § 309 Abs 1 bis 3: Tatbestand (Handlung, Bediensteter oder Beauftragter, geschäftlicher Verkehr, Rechtshandlung, pflichtwidrig, Vorteil, nicht für den Geschäftsherrn), Rahmen nach dem Wert (Abs 3).
    @key p309/abs1, p309/abs2, p309/abs3 -/
def beurteile309 (u : Unternehmensbestechung) : Ergebnis :=
  ergebnis
    (alle [ofBool (decide (u.handlung ≠ .andere)), u.bedienstetOderBeauftragter, u.geschaeftlicherVerkehr, u.rechtshandlung, u.pflichtwidrig,
           u.vorteil, nicht u.fuerGeschaeftsherrn])
    (rahmenNachWert staffelIntervention u.wertCent)

/-- Ein Sachverhalt, in dem § 309 erfüllt ist (Beispiel). -/
def muster309 : Unternehmensbestechung :=
  { handlung := .annehmen, bedienstetOderBeauftragter := .ja, geschaeftlicherVerkehr := .ja, rechtshandlung := .ja, pflichtwidrig := .ja, vorteil := .ja,
    fuerGeschaeftsherrn := .nein, wertCent := 100000 }

/-- Befund (§ 309, alle Ausgänge). -/
theorem beispiele309 :
    beurteile309 muster309 = .strafbar ⟨0, 24⟩ ∧
    beurteile309 { muster309 with handlung := .anbieten } = .strafbar ⟨0, 24⟩ ∧
    beurteile309 { muster309 with wertCent := 300001 } = .strafbar ⟨0, 36⟩ ∧
    beurteile309 { muster309 with wertCent := 5000001 } = .strafbar ⟨6, 60⟩ ∧
    beurteile309 { muster309 with handlung := .andere } = .keinTatbestand ∧
    beurteile309 { muster309 with bedienstetOderBeauftragter := .nein } = .keinTatbestand ∧
    beurteile309 { muster309 with geschaeftlicherVerkehr := .nein } = .keinTatbestand ∧
    beurteile309 { muster309 with rechtshandlung := .nein } = .keinTatbestand ∧
    beurteile309 { muster309 with pflichtwidrig := .nein } = .keinTatbestand ∧
    beurteile309 { muster309 with vorteil := .nein } = .keinTatbestand ∧
    beurteile309 { muster309 with fuerGeschaeftsherrn := .ja } = .keinTatbestand ∧
    beurteile309 { muster309 with fuerGeschaeftsherrn := .offen } = .offen ∧
    beurteile309 { muster309 with pflichtwidrig := .offen } = .offen := by
  decide

end AustrianLawLean.StGB.Korruption
