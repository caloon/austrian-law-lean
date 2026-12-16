import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Lohnsteuerprüfung, Mitwirkung, Auskunft und Ersatzanknüpfungen (§§ 85 bis 92 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 85 (`NOR12049988`), § 86 (`NOR40224058`), § 87 (`NOR12052826`), § 88 (`NOR12052827`), § 89 (`NOR40263373`), § 90 (`NOR40217577`), § 91 (`NOR12049994`), § 92 (`NOR40217578`).

Dieses Modul gehört zum Lohnsteuerabschnitt des EStG (Verfahrensvorschriften nach der Lohnsteuerberechnung, `EStG.Lohnsteuer`). Modelliert sind die Stellen mit
einer Rechenregel oder einem Termin: der Lohnzettel bei Zuteilung zu einer anderen Kasse (§ 85 Abs 2), die Prüfzuständigkeit je Abgabe (§ 86 Abs 1),
die Bindung an den Feststellungsbescheid (§ 86 Abs 1a), die Pauschalnachforderung (§ 86 Abs 2), die steuerliche Behandlung der Haftungsnachforderung
(§ 86 Abs 3), der Abfragezeitraum und der Übermittlungstermin (§ 89), die Sollfrist der Auskunft (§ 90), die Ersatzanknüpfung für den Wohnsitz (§ 91) und die
Auslandsbeamten (§ 92). Die Mitwirkungspflichten (§§ 87, 88) und die Amtshilfe (§ 89) sind als Verfahrenspflichten ohne Rechenregel nur zitiert, mit
Grund bei jeder Stelle.

Zitate:
* **§ 85 EStG 1988:**
  * § 85 Abs 1 Satz 1: „Körperschaften des öffentlichen Rechts haben die Lohnsteuer nach diesem Bundesgesetz wie alle sonstigen Arbeitgeber einzubehalten.“
  * § 85 Abs 1 Satz 2: „Öffentliche Kassen haben bei Auszahlung des Arbeitslohnes die Rechte und Pflichten des Arbeitgebers im Sinne dieses Bundesgesetzes.“
  * § 85 Abs 2 Satz 1: „Wird ein Arbeitnehmer, der den Arbeitslohn im voraus für einen Lohnzahlungszeitraum erhalten hat, während dieser Zeit einer anderen Dienststelle zugeteilt und geht die Zahlung des Arbeitslohnes auf die Kasse dieser Dienststelle über, so hat die früher zuständige Kasse im Lohnzettel (§ 84) den vollen von ihr gezahlten Arbeitslohn und die davon einbehaltene Lohnsteuer auch dann aufzunehmen, wenn ihr ein Teil des Arbeitslohnes von der nunmehr zuständigen Kasse erstattet wird.“
  * § 85 Abs 2 Satz 2: „Die nunmehr zuständige Kasse hat den der früher zuständigen Kasse erstatteten Teil des Arbeitslohnes in den von ihr auszuschreibenden Lohnzettel nicht aufzunehmen.“
* **§ 86 EStG 1988:**
  * § 86 Abs 1 Satz 1: „Dem Finanzamt der Betriebsstätte (§ 81) obliegt die Prüfung der Einhaltung aller für die ordnungsgemäße Einbehaltung und Abfuhr“
  * § 86 Abs 1 Z 1: „der Lohnsteuer,“
  * § 86 Abs 1 Z 2: „der Abzugsteuer gemäß § 99 Abs. 1 Z 1, Z 4 und Z 5 zweiter Fall“
  * § 86 Abs 1 Schlussteil: „sowie die für die Erhebung“
  * § 86 Abs 1 Z 3: „des Dienstgeberbeitrages (§ 41 FLAG) und“
  * § 86 Abs 1 Z 4: „des Zuschlages zum Dienstgeberbeitrag (§ 122 Abs. 8 Wirtschaftskammergesetz 1998)“
  * § 86 Abs 1 Schlussteil Satz 1: „maßgebenden tatsächlichen und rechtlichen Verhältnisse (Lohnsteuerprüfung) nach Maßgabe der Bestimmungen des Bundesgesetzes über die Prüfung lohnabhängiger Abgaben und Beiträge – PLABG, BGBl. I Nr. 98/2018.“
  * § 86 Abs 1 Schlussteil Satz 2: „Es hat sich für die Durchführung der Prüfung des Prüfdienstes für Lohnabgaben und Beiträge zu bedienen.“
  * § 86 Abs 1a Satz 1: „Liegt ein rechtskräftiger Feststellungsbescheid nach § 412c ASVG oder § 194b GSVG oder § 182a BSVG vor, so ist die Versicherungszuordnung auch für die Qualifikation der Einkünfte nach § 2 Abs. 3 bindend.“
  * § 86 Abs 1a Satz 2: „Dies gilt nicht, wenn der Bescheid auf falschen Angaben beruht oder sich der zugrunde liegende Sachverhalt geändert hat.“
  * § 86 Abs 2 Satz 1: „Ergibt sich bei einer Lohnsteuerprüfung, dass die genaue Ermittlung der auf den einzelnen Arbeitnehmer infolge einer Nachforderung entfallenden Lohnsteuer mit unverhältnismäßigen Schwierigkeiten verbunden ist, so kann die Nachforderung in einem Pauschbetrag erfolgen.“
  * § 86 Abs 2 Satz 2: „Bei der Festsetzung dieses Pauschbetrages ist auf die Anzahl der durch die Nachforderung erfassten Arbeitnehmer, die Steuerabsetzbeträge sowie auf die durchschnittliche Höhe des Arbeitslohnes der durch die Nachforderung erfassten Arbeitnehmer Bedacht zu nehmen.“
  * § 86 Abs 3 Satz 1: „Lohnsteuernachforderungen auf Grund der Haftung des Arbeitgebers (§ 82), für die der Arbeitgeber seine Arbeitnehmer nicht in Anspruch nimmt, sind nicht als Vorteil aus dem Dienstverhältnis im Sinne des § 25 anzusehen.“
* **§ 87 EStG 1988:**
  * § 87 Abs 1: „Die Arbeitgeber und ihre Angestellten haben den Organen des Finanzamtes Einsicht in die nach § 76 vorgeschriebenen Aufzeichnungen und in die Lohnaufzeichnungen der Betriebe sowie in die Geschäftsbücher und in die Unterlagen zu gewähren, soweit dies für die Feststellung der den Arbeitnehmern gezahlten Vergütungen aller Art und für die Lohnsteuerprüfung erforderlich ist.“
  * § 87 Abs 2: „Die Arbeitgeber haben ferner jede vom Prüfungsorgan zum Verständnis der Aufzeichnungen verlangte Erläuterung zu geben.“
  * § 87 Abs 3: „Die Arbeitgeber haben auf Verlangen dem Prüfungsorgan des Finanzamtes auch über sonstige für den Betrieb tätige Personen, bei denen es zweifelhaft ist, ob sie Arbeitnehmer des Betriebes sind, jede gewünschte Auskunft zur Feststellung ihrer Steuerverhältnisse zu geben.“
* **§ 88 EStG 1988:**
  * § 88 Abs 1: „Die Arbeitnehmer des Betriebes haben dem Prüfungsorgan jede gewünschte Auskunft über Art und Höhe ihres Arbeitslohnes zu geben und auf Verlangen die in ihrem Besitz befindlichen Aufzeichnungen und Belege über bereits entrichtete Lohnsteuer vorzulegen.“
  * § 88 Abs 2: „Das Prüfungsorgan ist auch berechtigt, von Personen, bei denen es zweifelhaft ist, ob sie Arbeitnehmer des Betriebes sind, jede Auskunft zur Feststellung ihrer Steuerverhältnisse zu verlangen.“
* **§ 89 EStG 1988:**
  * § 89 Abs 1 Satz 1: „Die Träger der gesetzlichen Sozialversicherung haben den Abgabenbehörden des Bundes jede zur Durchführung des Steuerabzuges und der den Finanzämtern obliegenden Prüfung und Aufsicht dienliche Hilfe zu leisten (§ 158 Abs. 1 der Bundesabgabenordnung).“
  * § 89 Abs 1 Satz 2: „Insbesondere sind ohne Aufforderung die Feststellungen und das Ergebnis aller Prüfungen (§§ 41a und 42 Abs. 1 ASVG) dem Finanzamt zur Verfügung zu stellen.“
  * § 89 Abs 2 Satz 1: „Die Zurverfügungstellung der Prüfungsergebnisse im Sinne des Abs. 1 kann im Wege des Datenträgeraustausches oder der automationsunterstützten Datenübermittlung erfolgen.“
  * § 89 Abs 2 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem Bundesminister für Soziales das Verfahren der Übermittlung beziehungsweise den Inhalt der Meldungen und das Verfahren des Datenträgeraustausches und der automationsunterstützten Datenübermittlung mit Verordnung festzulegen.“
  * § 89 Abs 3 Satz 1: „Die Abgabenbehörden und das Amt für Betrugsbekämpfung haben im Rahmen der Vollziehung der abgabenrechtlichen Bestimmungen insbesondere zu erheben (§§ 143 und 144 BAO), ob“
  * § 89 Abs 3 Strich 1: „die versicherungs- und melderechtlichen Bestimmungen des ASVG,“
  * § 89 Abs 3 Strich 2: „die Anzeigepflichten des AlVG und“
  * § 89 Abs 3 Strich 3: „die Bestimmungen, deren Missachtung den Tatbestand der §§ 366 Abs. 1 Z 1 oder 367 Z 54 GewO erfüllt,“
  * § 89 Abs 3 Schlussteil Satz 1: „eingehalten wurden.“
  * § 89 Abs 3 Schlussteil Satz 2: „Zum Zweck der Prüfung der Einhaltung der Anzeigepflichten überprüfter Personen sind die Abgabenbehörden und das Amt für Betrugsbekämpfung berechtigt, die Arbeitslosmeldung und den Bezug von Leistungen aus der Arbeitslosenversicherung und von Überbrückungshilfen nach dem ÜHG für die letzten drei Monate durch Eingabe des Namens und der Sozialversicherungsnummer der überprüften Person automationsunterstützt abzufragen.“
  * § 89 Abs 3 Schlussteil Satz 3: „Die Geschäftsstellen des Arbeitsmarktservice sind verpflichtet, den Abgabenbehörden und dem Amt für Betrugsbekämpfung den Zugriff auf diese Daten in einer technisch geeigneten Form kostenlos zur Verfügung zu stellen.“
  * § 89 Abs 4 Satz 1: „Die Finanzämter haben der Österreichischen Gesundheitskasse, der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau und den Gemeinden alle für die Erhebung von lohnabhängigen Abgaben bedeutsamen Daten zur Verfügung zu stellen.“
  * § 89 Abs 4 Satz 2: „Insbesondere sind den Gemeinden die Daten der Dienstgeberbeitragszahlungen der Arbeitgeber bereitzustellen.“
  * § 89 Abs 4 Satz 3: „Diese Daten dürfen nur in der Art und dem Umfang verwendet werden, als dies zur Wahrnehmung der gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung ist.“
  * § 89 Abs 4 Satz 4: „Die Verwendung nicht notwendiger Daten (Ballastwissen, Überschusswissen) ist unzulässig.“
  * § 89 Abs 4 Satz 5: „Daten, die mit an Sicherheit grenzender Wahrscheinlichkeit nicht mehr benötigt werden, sind möglichst rasch zu löschen.“
  * § 89 Abs 5 Satz 1: „Die IEF-Service-GmbH und deren Geschäftsstellen haben alle für die Erhebung von Abgaben bedeutsamen Daten zur Verfügung zu stellen.“
  * § 89 Abs 5 Satz 2: „Die Sätze 3, 4 und 5 des Abs. 4 gelten entsprechend.“
  * § 89 Abs 6 Satz 1: „Die Träger der gesetzlichen Sozialversicherung haben an dem der An- oder Abmeldung folgenden Werktag den Abgabenbehörden des Bundes den Namen, die Wohnanschrift und die Sozialversicherungsnummer (bei Nichtvorhandensein jedenfalls das Geburtsdatum) der an- und abgemeldeten Dienstnehmer zu übermitteln.“
  * § 89 Abs 6 Satz 2: „Wenn für Dienstnehmer eine Befreiung gemäß § 1 Z 7 Neugründungs-Förderungsgesetz – NeuFöG, BGBl. I Nr. 106/1999, in Anspruch genommen wird, ist dies ebenfalls zu übermitteln.“
  * § 89 Abs 6 Satz 3: „Weiters sind die Meldungen der monatlichen Beitragsgrundlagen nach Ablauf eines jeden Beitragszeitraumes sowie allfällige Berichtigungen der Beitragsgrundlagen pro versicherter Person zu übermitteln. Abs. 2 gilt sinngemäß.“
  * § 89 Abs 6 Satz 4: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz das Verfahren der Übermittlung bzw. den Inhalt der Meldungen und das Verfahren des Datenträgeraustausches sowie der automationsunterstützten Datenübermittlung, mit Verordnung festzulegen.“
* **§ 90 EStG 1988:**
  * § 90: „Das Finanzamt des Arbeitgebers hat auf Anfrage einer Partei tunlichst innerhalb von 14 Tagen darüber Auskunft zu geben, ob und inwieweit im einzelnen Fall die Vorschriften über die Lohnsteuer anzuwenden sind.“
* **§ 91 EStG 1988:**
  * § 91: „Soweit in diesem Abschnitt der Wohnsitz des Arbeitnehmers maßgebend ist, ein inländischer Wohnsitz jedoch nicht besteht, tritt an seine Stelle der inländische gewöhnliche Aufenthalt und, wenn ein solcher nicht besteht, die Betriebsstätte.“
* **§ 92 EStG 1988:**
  * § 92 Abs 1 Satz 1: „Für Auslandsbeamte im Sinne des § 26 Abs. 3 der Bundesabgabenordnung ist die Lohnsteuer nach den §§ 33 und 66 bis 68 zu berechnen.“
  * § 92 Abs 1 Satz 2: „Der Arbeitnehmer hat die für die Anwendung dieser Bestimmungen maßgebenden Verhältnisse durch eine amtliche Bescheinigung nachzuweisen.“
  * § 92 Abs 2 Satz 1: „Weisen die im Abs. 1 genannten Arbeitnehmer nach, daß bei ihnen besondere Verhältnisse gemäß § 63 vorliegen, so stellt das Finanzamt des Arbeitgebers auf Antrag des Arbeitnehmers einen den §§ 63 und 64 entsprechenden Freibetragsbescheid und die Mitteilung zur Vorlage beim Arbeitgeber aus.“
  * § 92 Abs 2 Satz 2: „Auf Grund dieser Mitteilung hat der Arbeitgeber die ausgewiesenen Freibeträge zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 85, § 87, § 88, § 89, § 90, § 91 und § 92 je 0 Treffer (0 Treffer heißt nur:
unter dieser Zitierung ist im RIS (Justiz) nichts verzeichnet), § 86: 1 Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0124296** (`ECLI:AT:OGH0002:2008:RS0124296`, 3Ob173/08z; 2008-11-19), gelesen: »Bei der gemäß § 86 Abs 1 EStG 1988 gemeinsam durchgeführten Lohnsteuer- und Sozialversicherungsprüfung ist das Prüforgan des Finanzamts Organ des Krankenversicherungsträgers.«
  Der Rechtssatz betrifft die Wissenszurechnung bei der Insolvenzanfechtung (§ 31 KO), nicht die Lohnsteuer; für § 86 Abs 1 gibt er nur,
  dass es eine gemeinsame Prüfung gibt. Eine Regel daraus ist nicht modelliert (Anfechtungsrecht, nicht dieses Paket).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (nur ein Rechtssatz, zu einer anderen Frage).

**Wortlautfragen:**
* Jahrestag (einheitliche Regel im Paket EStG 5): Wo der Text eine Frist mit „binnen“, „innerhalb“, „bis“ oder „mindestens“ nennt, endet sie nach dem Modell am Jahrestag (Lesart nach § 108 Abs 2 BAO, nicht gelesen), und das Ergebnis ist ein sicheres `true` oder `false`. Wo der Text mit „vor Ablauf“, „mehr als“, „Frist von“ oder „nach dem Beginn“ in der Richtung nicht eindeutig ist, ist der Jahrestag `offen` (siehe `Bausparpraemie`, `Zuzugsbeguenstigung`, `Forschungspraemie`).
* § 89 Abs 6 Satz 1 sagt „folgenden Werktag“, ohne „Werktag“ zu bestimmen. Ob der Samstag ein Werktag ist, steht nicht im Text; das Modell nimmt
  den Parameter `samstagWerktag` und die Feiertage als Eingabe (`uebermittlungstag`, Satz `werktag_lesarten_unterscheiden_sich`). Die Beispiele (Freitag, Samstag) zeigen beide Lesarten.
* § 90 sagt „tunlichst innerhalb von 14 Tagen“. Das Wort „tunlichst“ macht die 14 Tage zur Sollfrist; was eine Überschreitung bewirkt, sagt der Text nicht
  (`Sollfrist.ueberschritten` trägt keine Rechtsfolge).
* § 86 Abs 3 Satz 1 sagt, die Haftungsnachforderung sei „nicht als Vorteil aus dem Dienstverhältnis“ anzusehen, wenn der Arbeitgeber seine Arbeitnehmer nicht in Anspruch
  nimmt. Für den Fall, dass er sie in Anspruch nimmt, sagt der Satz nichts; das Modell gibt dort `none` (`vorteilAusDienstverhaeltnis`).
* § 89 Abs 3 Schlussteil Satz 2 erlaubt die Abfrage „für die letzten drei Monate“. Das Modell rechnet das Fenster vom Ereignis an drei Kalendermonate weiter (Klemmregel bei kurzen Monaten) und zählt den Grenztag noch dazu (Lesart; `imAbfragefenster`); ob der Grenztag gemeint ist, sagt der Text nicht.
* § 92 Abs 1 Satz 2 verlangt den Nachweis durch eine amtliche Bescheinigung, sagt aber nicht, was ohne Nachweis gilt (`auslandsbeamter_ohne_nachweis`).

## Befunde

* **Die Prüfzuständigkeit des § 86 Abs 1 nennt sechs Abgaben (`pruefung_aufzaehlung`):** Lohnsteuer, drei Fälle der Abzugsteuer nach § 99 Abs 1 (Z 1, Z 4 und Z 5 zweiter Fall,
  Gestellung von Arbeitskräften), Dienstgeberbeitrag und Zuschlag zum Dienstgeberbeitrag. Die Abzugsteuer für Beratung (Z 5 erster Fall) und für Gewinnanteile
  (Z 2) ist nicht genannt: dort gibt das Modell `none`, nicht „nein“.
* **Der Lohnzettel der früher zuständigen Kasse hängt nicht von der Erstattung ab (`lohnzettel_fruehere_unabhaengig`):** Sie weist den vollen Lohn aus, die nunmehr zuständige
  Kasse nur ihren Lohn ohne den erstatteten Teil; zusammen wird kein Lohn doppelt ausgewiesen (`lohnzettel_ohne_doppelzaehlung`).
* **Die Bindung an den Feststellungsbescheid hat zwei Ausnahmen (`bindung_ausnahmen`):** Falsche Angaben oder ein geänderter Sachverhalt heben die Bindung auf.
  Ohne rechtskräftigen Bescheid gibt es nichts, woran der Text bindet.
* **Wer im Abfragefenster liegt, entscheidet die Monatsrechnung (`abfragefenster_grenzen`):** Ein Ereignis ist drei Monate lang abfragbar (Klemmregel bei kurzen Monaten wie in `Datum.plusMonate`).

**Annahmen:**
* Beträge in Cent. Die Prüfung, ob die genaue Ermittlung der Nachforderung „mit unverhältnismäßigen Schwierigkeiten“ verbunden ist (§ 86 Abs 2), ist eine Wertung des
  Aufrufers (`Wertung`, Voreinstellung `.offen`).
* Fristen rechnet das Modell mit `Datum.plusTage`; der Anfragetag zählt nicht mit (wie § 108 Abs 1 BAO; die BAO ist hier nicht gelesen, die Rechnung ist eine Annahme).
* Die Feiertage für § 89 Abs 6 sind Eingabe; das Modell kennt keinen Kalender.

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 92 Mutanten, 86 gültig, 86 getötet, 0 überlebt (6 ungültig, Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Ohne gültigen Mutanten sind `lohnzettelFruehere` und `pauschalMoeglich`: Beide sind bewusst Identitäten (Konstruktor beziehungsweise die Wertung der Voraussetzung selbst), weil der Text keine Rechenregel nennt; der Satz sagt gerade, dass nichts abgezogen oder verändert wird (`lohnzettel_fruehere_unabhaengig`, `pauschal_folgt_voraussetzung`).

## Nicht modelliert

* @nicht-modelliert p86/abs1/s2/satz1: Verweis auf das PLABG, das nicht Teil dieses Pakets ist
* @nicht-modelliert p86/abs1/s2/satz2: Organisationsnorm: das Finanzamt bedient sich des Prüfdienstes; keine Zahl, Frist oder Ausnahme
* @nicht-modelliert p86/abs3/satz2: Anmerkung des RIS (Aufhebung von Abs 4), kein Normtext
* @nicht-modelliert p87/abs1: Mitwirkungspflicht des Arbeitgebers (Einsicht, Erläuterung, Auskunft), soweit erforderlich; Erforderlichkeit ist ein unbestimmter Rechtsbegriff ohne Zahl oder Frist, die Pflicht selbst ist Verfahrensrecht ohne Rechenregel
* @nicht-modelliert p87/abs2: Mitwirkungspflicht des Arbeitgebers (Einsicht, Erläuterung, Auskunft), soweit erforderlich; Erforderlichkeit ist ein unbestimmter Rechtsbegriff ohne Zahl oder Frist, die Pflicht selbst ist Verfahrensrecht ohne Rechenregel
* @nicht-modelliert p87/abs3: Mitwirkungspflicht des Arbeitgebers (Einsicht, Erläuterung, Auskunft), soweit erforderlich; Erforderlichkeit ist ein unbestimmter Rechtsbegriff ohne Zahl oder Frist, die Pflicht selbst ist Verfahrensrecht ohne Rechenregel
* @nicht-modelliert p88/abs1: Mitwirkungspflicht und Auskunftsrecht gegenüber Arbeitnehmern; keine Zahl, Frist oder Ausnahme
* @nicht-modelliert p88/abs2: Mitwirkungspflicht und Auskunftsrecht gegenüber Arbeitnehmern; keine Zahl, Frist oder Ausnahme
* @nicht-modelliert p89/abs1/satz1: Pflicht der Sozialversicherungsträger zur Hilfeleistung; Amtshilfe ohne Zahl, Frist oder Ausnahme (Verweis auf § 158 Abs 1 BAO, nicht gelesen)
* @nicht-modelliert p89/abs1/satz2: Pflicht der Sozialversicherungsträger zur Hilfeleistung; Amtshilfe ohne Zahl, Frist oder Ausnahme (Verweis auf § 158 Abs 1 BAO, nicht gelesen)
* @nicht-modelliert p89/abs2/satz1: Form der Übermittlung (Datenträgeraustausch) und Verordnungsermächtigung; keine Rechenregel
* @nicht-modelliert p89/abs2/satz2: Form der Übermittlung (Datenträgeraustausch) und Verordnungsermächtigung; keine Rechenregel
* @nicht-modelliert p89/abs3/satz1: Prüfauftrag der Abgabenbehörden (Aufzählung der zu prüfenden Vorschriften in den Strichen und im Schlussteil); die Vorschriften stehen in anderen Gesetzen, die nicht Teil dieses Pakets sind
* @nicht-modelliert p89/abs3/strich1: Teil der Aufzählung des Prüfauftrags (siehe Satz 1); verweist auf Vorschriften anderer Gesetze (ASVG, AlVG, GewO), die nicht Teil dieses Pakets sind
* @nicht-modelliert p89/abs3/strich2: Teil der Aufzählung des Prüfauftrags (siehe Satz 1); verweist auf Vorschriften anderer Gesetze (ASVG, AlVG, GewO), die nicht Teil dieses Pakets sind
* @nicht-modelliert p89/abs3/strich3: Teil der Aufzählung des Prüfauftrags (siehe Satz 1); verweist auf Vorschriften anderer Gesetze (ASVG, AlVG, GewO), die nicht Teil dieses Pakets sind
* @nicht-modelliert p89/abs3/s1/satz1: Schluss des Prüfauftrags (siehe Satz 1)
* @nicht-modelliert p89/abs3/s1/satz3: Pflicht des Arbeitsmarktservice, den Zugriff kostenlos zu gewähren; Organisationsnorm ohne Zahl oder Frist
* @nicht-modelliert p89/abs4/satz1: Datenweitergabe der Finanzämter; Verwaltungsorganisation ohne Zahl oder Frist
* @nicht-modelliert p89/abs4/satz2: Konkretisierung zu Satz 1 (Dienstgeberbeitragszahlungen an Gemeinden)
* @nicht-modelliert p89/abs4/satz3: Zweckbindung der Datenverwendung („wesentliche Voraussetzung“): unbestimmter Rechtsbegriff, keine Zahl oder Frist
* @nicht-modelliert p89/abs4/satz4: Verbot der Verwendung nicht notwendiger Daten: Datenschutzgrundsatz ohne Zahl oder Frist
* @nicht-modelliert p89/abs4/satz5: Löschungsgebot ohne Frist („möglichst rasch“, „mit an Sicherheit grenzender Wahrscheinlichkeit nicht mehr benötigt“)
* @nicht-modelliert p89/abs5/satz1: Datenweitergabe der IEF-Service-GmbH und entsprechende Anwendung der Zweckbindung von Abs 4; keine Zahl oder Frist
* @nicht-modelliert p89/abs5/satz2: Datenweitergabe der IEF-Service-GmbH und entsprechende Anwendung der Zweckbindung von Abs 4; keine Zahl oder Frist
* @nicht-modelliert p89/abs6/satz2: Zusätzliche Meldung einer NeuFöG-Befreiung; Inhalt der Meldung, keine Zahl oder Frist
* @nicht-modelliert p89/abs6/satz3: Meldung der monatlichen Beitragsgrundlagen nach Ablauf des Beitragszeitraums: der Zeitpunkt ist „nach Ablauf eines jeden Beitragszeitraumes“ ohne Frist
* @nicht-modelliert p89/abs6/satz4: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85 bis 92 EStG 1988, OGH RS0124296 | `lohnzettel_ohne_doppelzaehlung`, `pruefung_aufzaehlung`, `bindung_ausnahmen`

namespace AustrianLawLean.EStG.LohnsteuerPruefung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 85: Lohnzettel bei Zuteilung zu einer anderen Kasse -/

/-- § 85 Abs 1: Körperschaften des öffentlichen Rechts haben die Lohnsteuer wie alle sonstigen Arbeitgeber einzubehalten (Satz 1); öffentliche Kassen haben bei Auszahlung des Arbeitslohnes die Rechte und Pflichten des Arbeitgebers (Satz 2). Das Ergebnis `some true`: Die Stellung des Arbeitgebers besteht;
    sonst sagt § 85 Abs 1 nichts (`none`).
    @key p85/abs1/satz1
    @key p85/abs1/satz2 -/
def arbeitgeberStellung (koerperschaftOeffentlichenRechts oeffentlicheKasseBeiAuszahlung : Bool) : Option Bool :=
  if koerperschaftOeffentlichenRechts || oeffentlicheKasseBeiAuszahlung then some true else none

/-- **Satz (Stellung des Arbeitgebers):** Körperschaft oder öffentliche Kasse bei der Auszahlung haben sie; sonst ist nichts geregelt. -/
theorem arbeitgeber_stellung_beispiele :
    arbeitgeberStellung true false = some true ∧ arbeitgeberStellung false true = some true ∧ arbeitgeberStellung false false = none := by decide

/-- Ein Lohnzettel in Cent: Arbeitslohn und einbehaltene Lohnsteuer. -/
structure Lohnzettel where
  /-- Der im Lohnzettel ausgewiesene Arbeitslohn. -/
  arbeitslohn : Nat
  /-- Die im Lohnzettel ausgewiesene einbehaltene Lohnsteuer. -/
  lohnsteuer : Nat
  deriving DecidableEq, Repr

/-- § 85 Abs 2 Satz 1: Die früher zuständige Kasse weist den vollen von ihr gezahlten Arbeitslohn und die davon einbehaltene Lohnsteuer aus, auch wenn ihr ein
    Teil von der nunmehr zuständigen Kasse erstattet wird; die Erstattung ändert den Lohnzettel nicht (kein Parameter dafür).
    @key p85/abs2/satz1 -/
def lohnzettelFruehere (gezahlt lohnsteuer : Nat) : Lohnzettel := ⟨gezahlt, lohnsteuer⟩

/-- § 85 Abs 2 Satz 2: Die nunmehr zuständige Kasse nimmt den der früheren Kasse erstatteten Teil des Arbeitslohnes nicht in ihren Lohnzettel auf
    (`gezahlt` ist, was sie insgesamt gezahlt hat, einschließlich des erstatteten Teils).
    @key p85/abs2/satz2 -/
def lohnzettelNunmehr (gezahlt erstattet lohnsteuer : Nat) : Lohnzettel := ⟨gezahlt - erstattet, lohnsteuer⟩

/-- **Satz (Erstattung ändert den früheren Lohnzettel nicht):** Der Lohnzettel der früher zuständigen Kasse ist von der Höhe der Erstattung unabhängig; in
    `lohnzettelFruehere` gibt es dafür keinen Parameter, und der erstattete Teil fehlt im Lohnzettel der nunmehr zuständigen Kasse. -/
theorem lohnzettel_fruehere_unabhaengig (g l e : Nat) (h : 0 < e) (he : e ≤ g) :
    lohnzettelFruehere g l = ⟨g, l⟩ ∧ (lohnzettelNunmehr g e l).arbeitslohn < g := by
  constructor
  · rfl
  · show g - e < g
    omega

/-- **Satz (kein Arbeitslohn doppelt):** Zählt man die Arbeitslöhne beider Lohnzettel zusammen und gibt den erstatteten Teil dazu, kommt man auf die Summe
    der Zahlungen beider Kassen; der erstattete Teil steht also nur einmal in den Lohnzetteln. -/
theorem lohnzettel_ohne_doppelzaehlung (gF gN e lF lN : Nat) (h : e ≤ gN) :
    (lohnzettelFruehere gF lF).arbeitslohn + (lohnzettelNunmehr gN e lN).arbeitslohn + e = gF + gN := by
  show gF + (gN - e) + e = gF + gN
  omega

/-- Beispiel: Die frühere Kasse hat 2 000 Euro gezahlt (Lohnsteuer 300 Euro) und bekommt 800 Euro erstattet; die neue Kasse hat 1 500 Euro gezahlt (Lohnsteuer 100 Euro):
    2 000 Euro und 700 Euro. -/
theorem lohnzettel_beispiel :
    lohnzettelFruehere 200000 30000 = ⟨200000, 30000⟩ ∧ lohnzettelNunmehr 150000 80000 10000 = ⟨70000, 10000⟩ := by decide

/-! ## § 86: Prüfzuständigkeit, Bindung, Pauschbetrag, Haftungsnachforderung -/

/-- Die Abgaben, bei denen sich fragt, ob das Finanzamt der Betriebsstätte prüft (§ 86 Abs 1). -/
inductive Abgabe where
  /-- Die Lohnsteuer (Z 1). -/
  | lohnsteuer
  /-- Die Abzugsteuer nach § 99 Abs 1 Z 1 (Künstler, Vortragende und Ähnliche). -/
  | abzugsteuerKuenstler
  /-- Die Abzugsteuer nach § 99 Abs 1 Z 4 (Aufsichtsratsvergütungen). -/
  | abzugsteuerAufsichtsrat
  /-- Die Abzugsteuer nach § 99 Abs 1 Z 5 zweiter Fall (Gestellung von Arbeitskräften). -/
  | abzugsteuerGestellung
  /-- Die Abzugsteuer nach § 99 Abs 1 Z 5 erster Fall (Beratung). -/
  | abzugsteuerBeratung
  /-- Die übrigen Abzugsteuern des § 99 Abs 1 (Z 2, 3, 6, 7). -/
  | abzugsteuerSonstige
  /-- Der Dienstgeberbeitrag (§ 41 FLAG, Z 3). -/
  | dienstgeberbeitrag
  /-- Der Zuschlag zum Dienstgeberbeitrag (§ 122 Abs 8 WKG 1998, Z 4). -/
  | zuschlagDienstgeberbeitrag
  /-- Eine andere Abgabe. -/
  | andere
  deriving DecidableEq, Repr

/-- § 86 Abs 1 Satz 1, Z 1 bis 4 und Schlussteil: Dem Finanzamt der Betriebsstätte obliegt die Prüfung der Einhaltung der Vorschriften für die Einbehaltung und Abfuhr
    der Lohnsteuer und der Abzugsteuer nach § 99 Abs 1 Z 1, Z 4 und Z 5 zweiter Fall sowie für die Erhebung des Dienstgeberbeitrages und des Zuschlages dazu.
    Für alle anderen Abgaben sagt der Text nichts: `none`.
    @key p86/abs1/satz1
    @key p86/abs1/z1
    @key p86/abs1/z2
    @key p86/abs1/s1
    @key p86/abs1/z3
    @key p86/abs1/z4 -/
def pruefungObliegt : Abgabe → Option Bool
  | .lohnsteuer => some true
  | .abzugsteuerKuenstler => some true
  | .abzugsteuerAufsichtsrat => some true
  | .abzugsteuerGestellung => some true
  | .dienstgeberbeitrag => some true
  | .zuschlagDienstgeberbeitrag => some true
  | _ => none

/-- **Satz (die Aufzählung des § 86 Abs 1):** Genau die sechs genannten Abgaben sind zugewiesen; Beratung, sonstige Abzugsteuern und andere Abgaben lässt der Text offen. -/
theorem pruefung_aufzaehlung :
    pruefungObliegt .lohnsteuer = some true ∧ pruefungObliegt .abzugsteuerKuenstler = some true ∧
    pruefungObliegt .abzugsteuerAufsichtsrat = some true ∧ pruefungObliegt .abzugsteuerGestellung = some true ∧
    pruefungObliegt .dienstgeberbeitrag = some true ∧ pruefungObliegt .zuschlagDienstgeberbeitrag = some true ∧
    pruefungObliegt .abzugsteuerBeratung = none ∧ pruefungObliegt .abzugsteuerSonstige = none ∧
    pruefungObliegt .andere = none := by decide

/-- Wirkung eines Feststellungsbescheids über die Versicherungszuordnung auf die Einkunftsart (§ 86 Abs 1a). -/
inductive Bindung where
  /-- Die Versicherungszuordnung bindet auch für die Qualifikation der Einkünfte nach § 2 Abs 3 (Satz 1). -/
  | bindend
  /-- Die Bindung entfällt, weil der Bescheid auf falschen Angaben beruht oder sich der Sachverhalt geändert hat (Satz 2). -/
  | entfallen
  /-- Es liegt kein rechtskräftiger Feststellungsbescheid vor; der Text regelt dafür keine Bindung. -/
  | keinBescheid
  deriving DecidableEq, Repr

/-- § 86 Abs 1a: Liegt ein rechtskräftiger Feststellungsbescheid nach § 412c ASVG, § 194b GSVG oder § 182a BSVG vor, bindet die Versicherungszuordnung auch für die
    Einkunftsart, außer der Bescheid beruht auf falschen Angaben oder der Sachverhalt hat sich geändert.
    @key p86/abs1a/satz1
    @key p86/abs1a/satz2 -/
def bindung (rechtskraeftigerBescheid falscheAngaben sachverhaltGeaendert : Bool) : Bindung :=
  if !rechtskraeftigerBescheid then .keinBescheid
  else if falscheAngaben || sachverhaltGeaendert then .entfallen
  else .bindend

/-- **Satz (Ausnahmen und fehlender Bescheid):** Ohne Ausnahme bindet der Bescheid; jede der beiden Ausnahmen für sich hebt die Bindung auf; ohne rechtskräftigen Bescheid
    ist die Bindung nicht geregelt (auch nicht bei Ausnahmen). -/
theorem bindung_ausnahmen :
    bindung true false false = .bindend ∧ bindung true true false = .entfallen ∧ bindung true false true = .entfallen ∧
    bindung true true true = .entfallen ∧ bindung false false false = .keinBescheid ∧ bindung false true true = .keinBescheid := by decide

/-- Die drei Umstände, auf die bei der Festsetzung des Pauschbetrages Bedacht zu nehmen ist (§ 86 Abs 2 Satz 2). -/
inductive Pauschbetragsumstand where
  /-- Die Anzahl der erfassten Arbeitnehmer. -/
  | anzahlArbeitnehmer
  /-- Die Steuerabsetzbeträge. -/
  | steuerabsetzbetraege
  /-- Die durchschnittliche Höhe des Arbeitslohnes der erfassten Arbeitnehmer. -/
  | durchschnittlicherLohn
  deriving DecidableEq, Repr

/-- § 86 Abs 2 Satz 2: Bei der Festsetzung des Pauschbetrages sind diese drei Umstände zu berücksichtigen.
    @key p86/abs2/satz2 -/
def pauschbetragsumstaende : List Pauschbetragsumstand :=
  [.anzahlArbeitnehmer, .steuerabsetzbetraege, .durchschnittlicherLohn]

/-- § 86 Abs 2 Satz 1: Die Nachforderung „kann“ in einem Pauschbetrag erfolgen, wenn die genaue Ermittlung der auf den einzelnen Arbeitnehmer entfallenden
    Lohnsteuer mit unverhältnismäßigen Schwierigkeiten verbunden ist. Das Ergebnis ist die Wertung der Voraussetzung; ob das Finanzamt davon Gebrauch macht (Ermessen), regelt der Text nicht.
    @key p86/abs2/satz1 -/
def pauschalMoeglich (unverhaeltnismaessigeSchwierigkeiten : Wertung) : Wertung := unverhaeltnismaessigeSchwierigkeiten

/-- **Satz (die Voraussetzung entscheidet):** Das Ergebnis folgt der Wertung der Voraussetzung, auch im offenen Fall; und die Festsetzung kennt genau die drei Umstände des Satzes 2. -/
theorem pauschal_folgt_voraussetzung :
    pauschalMoeglich .ja = .ja ∧ pauschalMoeglich .nein = .nein ∧ pauschalMoeglich .offen = .offen ∧
    pauschbetragsumstaende.length = 3 := by decide

/-- § 86 Abs 3 Satz 1: Lohnsteuernachforderungen auf Grund der Haftung des Arbeitgebers (§ 82), für die er seine Arbeitnehmer nicht in Anspruch nimmt, sind kein Vorteil aus
    dem Dienstverhältnis im Sinne des § 25. Nimmt er sie in Anspruch, oder liegt keine Haftungsnachforderung vor, sagt der Satz nichts: `none`.
    @key p86/abs3/satz1 -/
def vorteilAusDienstverhaeltnis (haftungsnachforderung arbeitnehmerInAnspruchGenommen : Bool) : Option Bool :=
  if haftungsnachforderung && !arbeitnehmerInAnspruchGenommen then some false else none

/-- **Satz (nur der genannte Fall ist geregelt):** Nur die Haftungsnachforderung ohne Inanspruchnahme der Arbeitnehmer ist ausdrücklich kein Vorteil; alle anderen Fälle bleiben offen (`none`),
    nicht „Vorteil“. -/
theorem haftungsnachforderung_nur_genannter_fall :
    vorteilAusDienstverhaeltnis true false = some false ∧ vorteilAusDienstverhaeltnis true true = none ∧
    vorteilAusDienstverhaeltnis false false = none ∧ vorteilAusDienstverhaeltnis false true = none := by decide

/-! ## § 89: Übermittlung und Abfragezeitraum -/

/-- Ob `d` ein Werktag ist: nicht Sonntag, nicht Feiertag, und ein Samstag nur, wenn er als Werktag zählt (`samstagWerktag`). Die Wochentage zählen 0 (Montag) bis 6 (Sonntag). -/
def istWerktag (samstagWerktag : Bool) (feiertag : Datum → Bool) (d : Datum) : Bool :=
  d.wochentag != 6 && (samstagWerktag || d.wochentag != 5) && !feiertag d

/-- Der erste Werktag ab `d` (einschließlich); sucht höchstens `n` Tage weit. -/
def werktagAb (samstagWerktag : Bool) (feiertag : Datum → Bool) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if istWerktag samstagWerktag feiertag d then d else werktagAb samstagWerktag feiertag n d.folgetag

/-- § 89 Abs 6 Satz 1: Die Sozialversicherungsträger übermitteln an dem der An- oder Abmeldung folgenden Werktag Name, Wohnanschrift und Versicherungsnummer der
    an- und abgemeldeten Dienstnehmer. Der Tag ist der erste Werktag nach dem Tag der Meldung (der Tag der Meldung selbst zählt nicht).
    @key p89/abs6/satz1 -/
def uebermittlungstag (samstagWerktag : Bool) (feiertag : Datum → Bool) (meldung : Datum) : Datum :=
  werktagAb samstagWerktag feiertag 14 meldung.folgetag

/-- Beispiel: Meldung am Montag, dem 14. Dezember 2026 (kein Feiertag am Folgetag): Übermittlung am Dienstag, dem 15. Dezember 2026, in beiden Lesarten. -/
theorem uebermittlung_unter_der_woche :
    uebermittlungstag true (fun _ => false) ⟨2026, 12, 14⟩ = ⟨2026, 12, 15⟩ ∧
    uebermittlungstag false (fun _ => false) ⟨2026, 12, 14⟩ = ⟨2026, 12, 15⟩ := by decide +kernel

/-- **Satz (die Lesarten von „Werktag“ unterscheiden sich):** Meldung am Freitag, dem 18. Dezember 2026: Zählt der Samstag als Werktag, ist der 19. Dezember 2026 der Tag der Übermittlung,
    sonst der Montag, 21. Dezember 2026. Ein Feiertag am Folgetag schiebt weiter (hier der 19. Dezember als Feiertag, mit Samstag als Werktag: 21. Dezember). -/
theorem werktag_lesarten_unterscheiden_sich :
    uebermittlungstag true (fun _ => false) ⟨2026, 12, 18⟩ = ⟨2026, 12, 19⟩ ∧
    uebermittlungstag false (fun _ => false) ⟨2026, 12, 18⟩ = ⟨2026, 12, 21⟩ ∧
    uebermittlungstag true (fun d => d = ⟨2026, 12, 19⟩) ⟨2026, 12, 18⟩ = ⟨2026, 12, 21⟩ := by decide +kernel

/-- § 89 Abs 3 Schlussteil Satz 2: Die Abgabenbehörden dürfen die Arbeitslosmeldung und den Leistungsbezug „für die letzten drei Monate“ abfragen. Ein Ereignis am Tag `ereignis`
    liegt am Tag `heute` im Abfragefenster, wenn seit ihm höchstens drei Monate vergangen sind (`heute` nicht nach `ereignis + 3 Monate`).
    @key p89/abs3/s1/satz2 -/
def imAbfragefenster (ereignis heute : Datum) : Bool := heute.le (ereignis.plusMonate 3)

/-- **Satz (Grenzen des Abfragefensters):** Ein Ereignis vom 15. September 2026 ist am 15. Dezember 2026 (genau drei Monate danach) noch abfragbar, am 16. Dezember 2026 nicht mehr;
    ein Ereignis vom 30. November 2026 ist am 28. Februar 2027 (Klemmregel) noch abfragbar, am 1. März 2027 nicht. -/
theorem abfragefenster_grenzen :
    imAbfragefenster ⟨2026, 9, 15⟩ ⟨2026, 12, 15⟩ = true ∧ imAbfragefenster ⟨2026, 9, 15⟩ ⟨2026, 12, 16⟩ = false ∧
    imAbfragefenster ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧ imAbfragefenster ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by decide +kernel

/-! ## § 90: Auskunft des Finanzamts -/

/-- Lage der Antwort zur Sollfrist des § 90. -/
inductive Sollfrist where
  /-- Die Auskunft kam innerhalb von 14 Tagen. -/
  | eingehalten
  /-- Die Sollfrist von 14 Tagen ist überschritten; der Text knüpft daran keine Rechtsfolge. -/
  | ueberschritten
  deriving DecidableEq, Repr

/-- § 90: Das Finanzamt des Arbeitgebers hat auf Anfrage einer Partei „tunlichst innerhalb von 14 Tagen“ Auskunft zu geben. Der Anfragetag zählt nicht mit; der 14. Tag danach
    ist der letzte Tag der Sollfrist.
    @key p90/t1 -/
def sollfristLage (anfrage antwort : Datum) : Sollfrist :=
  if antwort.le (anfrage.plusTage 14) then .eingehalten else .ueberschritten

/-- **Satz (Grenzfall 14 Tage):** Eine Anfrage am 1. Dezember 2026 beantwortet das Finanzamt am 15. Dezember 2026 (14 Tage später) noch innerhalb der Sollfrist, am 16. Dezember 2026 nicht mehr. -/
theorem sollfrist_grenzfall :
    sollfristLage ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = .eingehalten ∧ sollfristLage ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = .ueberschritten := by decide +kernel

/-! ## § 91: Wohnsitz, gewöhnlicher Aufenthalt, Betriebsstätte -/

/-- Woran der Lohnsteuerabschnitt anknüpft, wenn der Wohnsitz maßgebend ist (§ 91). -/
inductive Anknuepfung where
  /-- Der inländische Wohnsitz. -/
  | wohnsitz
  /-- Der inländische gewöhnliche Aufenthalt (wenn kein inländischer Wohnsitz besteht). -/
  | gewoehnlicherAufenthalt
  /-- Die Betriebsstätte (wenn auch kein inländischer gewöhnlicher Aufenthalt besteht). -/
  | betriebsstaette
  deriving DecidableEq, Repr

/-- § 91: Wo der Wohnsitz des Arbeitnehmers maßgebend ist und ein inländischer Wohnsitz nicht besteht, tritt der inländische gewöhnliche Aufenthalt an seine Stelle, und wenn auch
    der nicht besteht, die Betriebsstätte. Besteht nichts davon, regelt der Text nichts: `none`.
    @key p91/t1 -/
def massgebendeAnknuepfung (inlandWohnsitz inlandAufenthalt betriebsstaette : Bool) : Option Anknuepfung :=
  if inlandWohnsitz then some .wohnsitz
  else if inlandAufenthalt then some .gewoehnlicherAufenthalt
  else if betriebsstaette then some .betriebsstaette
  else none

/-- **Satz (Reihenfolge der Ersatzanknüpfung):** Der Wohnsitz geht vor, dann der gewöhnliche Aufenthalt, dann die Betriebsstätte; ohne alle drei ist nichts geregelt. -/
theorem anknuepfung_reihenfolge :
    massgebendeAnknuepfung true true true = some .wohnsitz ∧ massgebendeAnknuepfung false true true = some .gewoehnlicherAufenthalt ∧
    massgebendeAnknuepfung false false true = some .betriebsstaette ∧ massgebendeAnknuepfung false false false = none ∧
    massgebendeAnknuepfung true false false = some .wohnsitz := by decide

/-! ## § 92: Auslandsbeamte -/

/-- Ergebnis für Auslandsbeamte (§ 92 Abs 1). -/
inductive Auslandsbeamtenregel where
  /-- Die Lohnsteuer ist nach den §§ 33 und 66 bis 68 zu berechnen. -/
  | nachParagraphen33Und66Bis68
  /-- Der Nachweis durch amtliche Bescheinigung fehlt; der Text sagt nicht, was dann gilt. -/
  | nachweisFehlt
  /-- Die Person ist kein Auslandsbeamter im Sinne des § 26 Abs 3 BAO; die Vorschrift gilt nicht. -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 92 Abs 1: Für Auslandsbeamte (§ 26 Abs 3 BAO) ist die Lohnsteuer nach den §§ 33 und 66 bis 68 zu berechnen; der Arbeitnehmer hat die dafür maßgebenden Verhältnisse
    durch eine amtliche Bescheinigung nachzuweisen.
    @key p92/abs1/satz1
    @key p92/abs1/satz2 -/
def auslandsbeamter (istAuslandsbeamter amtlicheBescheinigung : Bool) : Auslandsbeamtenregel :=
  if !istAuslandsbeamter then .nichtAnwendbar
  else if amtlicheBescheinigung then .nachParagraphen33Und66Bis68
  else .nachweisFehlt

/-- **Satz (ohne Nachweis keine Regel):** Ohne amtliche Bescheinigung gibt der Text keine Rechtsfolge (`nachweisFehlt`, nicht die Berechnung nach den §§ 33 und 66 bis 68 und nicht „nichts“);
    für andere Arbeitnehmer gilt die Vorschrift nicht. -/
theorem auslandsbeamter_ohne_nachweis :
    auslandsbeamter true true = .nachParagraphen33Und66Bis68 ∧ auslandsbeamter true false = .nachweisFehlt ∧
    auslandsbeamter false true = .nichtAnwendbar ∧ auslandsbeamter false false = .nichtAnwendbar := by decide

/-- § 92 Abs 2: Weist ein Auslandsbeamter auf Antrag besondere Verhältnisse nach § 63 nach, stellt das Finanzamt des Arbeitgebers einen Freibetragsbescheid und die Mitteilung zur Vorlage
    beim Arbeitgeber aus; auf Grund dieser Mitteilung hat der Arbeitgeber die ausgewiesenen Freibeträge zu berücksichtigen. Das Ergebnis ist der vom Arbeitgeber zu berücksichtigende
    Freibetrag in Cent; ohne Antrag oder Nachweis gibt es keine Mitteilung und der Text sagt nichts (`none`).
    @key p92/abs2/satz1
    @key p92/abs2/satz2 -/
def beruecksichtigterFreibetrag (antrag nachweisBesondereVerhaeltnisse : Bool) (ausgewiesen : Nat) : Option Nat :=
  if antrag && nachweisBesondereVerhaeltnisse then some ausgewiesen else none

/-- **Satz (Antrag und Nachweis nötig):** Der Arbeitgeber berücksichtigt den ausgewiesenen Freibetrag nur, wenn Antrag und Nachweis vorliegen. -/
theorem freibetrag_braucht_antrag_und_nachweis :
    beruecksichtigterFreibetrag true true 120000 = some 120000 ∧ beruecksichtigterFreibetrag true false 120000 = none ∧
    beruecksichtigterFreibetrag false true 120000 = none ∧ beruecksichtigterFreibetrag false false 120000 = none := by decide

/-- **Satz (alle drei Umstände des Pauschbetrags):** Die Aufzählung enthält genau drei Umstände. -/
theorem pauschbetragsumstaende_vollstaendig :
    pauschbetragsumstaende.length = 3 ∧ Pauschbetragsumstand.anzahlArbeitnehmer ∈ pauschbetragsumstaende ∧
    Pauschbetragsumstand.steuerabsetzbetraege ∈ pauschbetragsumstaende ∧ Pauschbetragsumstand.durchschnittlicherLohn ∈ pauschbetragsumstaende := by decide

/-- **Satz (Werktagssuche):** Ein Feiertag am Freitag, dem 4. Dezember 2026, schiebt die Übermittlung nach einer Meldung am Donnerstag auf den Montag (ohne Samstag als Werktag); mit Samstag als Werktag auf den Samstag.
    Sind alle Tage Feiertage, endet die Suche nach vierzehn Tagen. -/
theorem werktagssuche :
    uebermittlungstag false (fun d => d = ⟨2026, 12, 4⟩) ⟨2026, 12, 3⟩ = ⟨2026, 12, 7⟩ ∧
    uebermittlungstag true (fun d => d = ⟨2026, 12, 4⟩) ⟨2026, 12, 3⟩ = ⟨2026, 12, 5⟩ ∧
    uebermittlungstag false (fun _ => true) ⟨2026, 12, 1⟩ = ⟨2026, 12, 16⟩ := by decide +kernel

end AustrianLawLean.EStG.LohnsteuerPruefung
