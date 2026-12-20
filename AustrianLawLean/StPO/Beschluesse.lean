import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Staatsanwaltschaft
import AustrianLawLean.StPO.Rechtsmittelgerichte

/-!
# Beschlüsse und Beschwerden (§§ 86 bis 89 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 86 (`NOR40092925`), § 87 (`NOR40050546`), § 88 (`NOR40124599`), § 89 (`NOR40124600`).
Die Fristen rechnet `StPO.Fristberechnung84` (§ 84), die Zuständigkeit der Rechtsmittelgerichte steht in `StPO.Rechtsmittelgerichte` (§§ 33 bis 35), die Stellungnahme der Staatsanwaltschaft in `StPO.Staatsanwaltschaft` (§ 24).

Das Modul rechnet, **was ein Beschluss enthalten muss und wem er zuzustellen ist** (§ 86), **wer Beschwerde erheben kann und wann sie aufschiebende Wirkung hat** (§ 87), **wie lange und wo die Beschwerde einzubringen ist** (§ 88)
und **wie das Rechtsmittelgericht entscheidet** (§ 89: Zurückweisung, Aufhebung oder Entscheidung in der Sache, Mitbeschuldigte, Vernichtung von Ermittlungsergebnissen, Gehör, kein weiterer Rechtszug).

* **§ 86 StPO:**
  * § 86 Abs 1 Satz 1: „Ein Beschluss hat Spruch, Begründung und Rechtsmittelbelehrung zu enthalten.“
  * § 86 Abs 1 Satz 2: „Der Spruch hat die Anordnung, Bewilligung oder Feststellung des Gerichts sowie die darauf bezogenen gesetzlichen Bestimmungen zu enthalten.“
  * § 86 Abs 1 Satz 3: „Ein Beschluss über einen Einspruch oder einen Antrag hat darüber hinaus auszusprechen, ob und in welchem Umfang dem Begehren stattgegeben wird.“
  * § 86 Abs 1 Satz 4: „In der Begründung sind die tatsächlichen Feststellungen und die rechtlichen Überlegungen auszuführen, die der Entscheidung zugrundegelegt werden.“
  * § 86 Abs 1 Satz 5: „Die Rechtsmittelbelehrung hat die Mitteilung zu enthalten, ob ein Rechtsmittel zusteht, welchen Förmlichkeiten es zu genügen hat und innerhalb welcher Frist und wo es einzubringen ist.“
  * § 86 Abs 2 Satz 1: „Jeder Beschluss ist schriftlich auszufertigen und den zur Beschwerde Berechtigten (§ 87) zuzustellen.“
  * § 86 Abs 2 Satz 2: „Ein Beschluss, mit dem das Verfahren eingestellt wird, ist überdies der Kriminalpolizei und dem Privatbeteiligten zu übermitteln.“
  * § 86 Abs 3 Satz 1: „Ausfertigung und Zustellung eines Beschlusses, der nach dem Gesetz mündlich zu verkünden ist, können unterbleiben, wenn die Berechtigten sogleich nach der Verkündung auf Beschwerde verzichten.“
  * § 86 Abs 3 Satz 2: „In diesem Fall und soweit das Gesetz die Verkündung des Beschlusses in der Hauptverhandlung vorsieht, jedoch ein selbstständiges, die weitere Verhandlung hemmendes Rechtsmittel dagegen nicht zulässt, ist der wesentliche Inhalt des Beschlusses im Protokoll zu beurkunden.“
* **§ 87 StPO:**
  * § 87 Abs 1: „Gegen gerichtliche Beschlüsse steht der Staatsanwaltschaft, dem Beschuldigten, soweit dessen Interessen unmittelbar betroffen sind, und jeder anderen Person, der durch den Beschluss unmittelbar Rechte verweigert werden oder Pflichten entstehen oder die von einem Zwangsmittel betroffen ist, gegen einen Beschluss, mit dem das Verfahren eingestellt wird, auch dem Privatbeteiligten Beschwerde an das Rechtsmittelgericht zu, soweit das Gesetz im Einzelnen nichts anderes bestimmt.“
  * § 87 Abs 2 Satz 1: „Der Staatsanwaltschaft steht auch Beschwerde zu, wenn ihre Anträge gemäß § 101 Abs. 2 nicht erledigt wurden.“
  * § 87 Abs 2 Satz 2: „Überdies steht jeder Person Beschwerde zu, die behauptet, durch das Gericht im Rahmen einer Beweisaufnahme in einem subjektiven Recht (§ 106 Abs. 1) verletzt worden zu sein.“
  * § 87 Abs 3: „Aufschiebende Wirkung hat eine Beschwerde nur dann, wenn das Gesetz dies ausdrücklich vorsieht.“
* **§ 88 StPO:**
  * § 88 Abs 1 Satz 1: „Die Beschwerde hat den Beschluss, Antrag oder Vorgang, auf den sie sich bezieht, anzuführen und anzugeben, worin die Verletzung des Rechts bestehen soll.“
  * § 88 Abs 1 Satz 2: „Sie ist binnen vierzehn Tagen ab Bekanntmachung oder ab Kenntnis der Nichterledigung oder Verletzung des subjektiven Rechts schriftlich oder auf elektronischem Weg beim Gericht einzubringen oder im Fall der mündlichen Verkündung zu Protokoll zu geben.“
  * § 88 Abs 2 Satz 1: „Eine Beschwerde gegen einen Beschluss, mit dem eine Anordnung der Staatsanwaltschaft im Ermittlungsverfahren bewilligt wird, ist bei der Staatsanwaltschaft einzubringen.“
  * § 88 Abs 2 Satz 2: „Die Staatsanwaltschaft hat die Beschwerde mit einer allfälligen Stellungnahme unverzüglich an das Gericht weiterzuleiten.“
  * § 88 Abs 3 Satz 1: „Die Beschwerde ist dem Rechtsmittelgericht ohne Verzug mit dem Akt vorzulegen.“
  * § 88 Abs 3 Satz 2: „Der Gang des Verfahrens darf dadurch nicht aufgehalten werden; erforderlichenfalls sind Kopien jener Aktenteile, die zur Fortführung des Verfahrens erforderlich sind, zurückzubehalten.“
  * § 88 Abs 4: „Eine Beschwerde, die innerhalb der Frist beim Rechtsmittelgericht oder im Fall des Abs. 1 bei der Staatsanwaltschaft, im Fall des Abs. 2 beim Gericht eingebracht wird, gilt als rechtzeitig.“
* **§ 89 StPO:**
  * § 89 Abs 1: „Das Rechtsmittelgericht hat der zuständigen Staatsanwaltschaft Gelegenheit zur Stellungnahme zu geben (§ 24) und über die Beschwerde in nicht öffentlicher Sitzung mit Beschluss zu entscheiden.“
  * § 89 Abs 2: „Beschwerden, die verspätet oder von einer Person eingebracht wurden, der ein Rechtsmittel nicht zusteht (§ 87 Abs. 1), hat das Rechtsmittelgericht als unzulässig zurückzuweisen.“
  * § 89 Abs 2a Satz 1: „Das Rechtsmittelgericht kann den Beschluss aufheben und an das Erstgericht zur neuen Entscheidung nach Verfahrensergänzung unter sinngemäßer Anwendung des § 293 Abs. 2 verweisen, wenn“
  * § 89 Abs 2a Z 1: „das Erstgericht örtlich oder sachlich unzuständig oder nicht gehörig besetzt war oder wenn ein gesetzlich ausgeschlossener Richter (§§ 43 und 46) den Beschluss gefasst hat,“
  * § 89 Abs 2a Z 2: „das Erstgericht zu Unrecht seine Unzuständigkeit ausgesprochen hat,“
  * § 89 Abs 2a Z 3: „das Erstgericht die Anträge nicht erledigt oder zur Entscheidung in der Sache erforderliche Beweisaufnahmen unterlassen hat oder einer der im § 281 Abs. 1 Z 5 oder 5a angeführten Gründe vorliegt, oder“
  * § 89 Abs 2a Z 4: „rechtliches Gehör (§ 6) nicht gewährt werden kann, weil der Gegenstand der Beschwerde auf die Bewilligung einer Anordnung gerichtet ist, deren Erfolg voraussetzt, dass sie dem Gegner der Beschwerde vor ihrer Durchführung nicht bekannt wird.“
  * § 89 Abs 2b Satz 1: „Bei Beschwerden gegen die Bewilligung der Festnahme und gegen die Verhängung oder Fortsetzung der Untersuchungshaft hat das Rechtsmittelgericht stets in der Sache zu entscheiden und dabei gegebenenfalls auch Umstände zu berücksichtigen, die nach dem bekämpften Beschluss eingetreten oder bekannt geworden sind.“
  * § 89 Abs 2b Satz 2: „Gleiches gilt, wenn es keinen Anlass findet, nach Abs. 2a vorzugehen.“
  * § 89 Abs 2b Satz 3: „An die geltend gemachten Beschwerdepunkte ist das Rechtsmittelgericht nicht gebunden, zum Nachteil des Beschuldigten darf es jedoch niemals Beschlüsse ändern, gegen die nicht Beschwerde erhoben wurde.“
  * § 89 Abs 3: „Entscheidet das Oberlandesgericht, dass die Untersuchungshaft aufzuheben sei, und treffen die hiefür maßgebenden Umstände auch bei einem Mitbeschuldigten zu, der keine Beschwerde erhoben hat, so hat das Oberlandesgericht so vorzugehen, als ob eine solche Beschwerde vorläge.“
  * § 89 Abs 4 Satz 1: „Wird einer Beschwerde wegen Unzulässigkeit einer im 5. und 6.“
  * § 89 Abs 4 Satz 2: „Abschnitt des 8. Hauptstückes (§§ 134 bis 143) geregelten Ermittlungsmaßnahme gemäß Abs. 2b Folge gegeben, so ist zugleich anzuordnen, dass alle durch diese Ermittlungsmaßnahme gewonnenen Ergebnisse zu vernichten sind.“
  * § 89 Abs 5 Satz 1: „Das Rechtsmittelgericht kann vom Erstgericht und von der Staatsanwaltschaft weitere Aufklärungen verlangen.“
  * § 89 Abs 5 Satz 2: „Vor seiner Entscheidung hat es dem Gegner der Beschwerde Gelegenheit zur Äußerung binnen sieben Tagen einzuräumen es sei denn, dass ein Fall des Abs. 2a Z 4 vorliegt.“
  * § 89 Abs 5 Satz 3: „§ 24 zweiter Satz ist anzuwenden.“
  * § 89 Abs 6: „Gegen die Entscheidung des Rechtsmittelgerichts steht ein weiterer Rechtszug nicht zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 86: 35, § 87: 25, § 88: 30, § 89: 39 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen 25 (§ 86), 15 (§ 87), 20 (§ 88) und 29 (§ 89) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: § 86 RS0127459 (Beschwerde nach den §§ 494, 494a StPO, anderer Gegenstand), RS0132725 (Begründungsdefizit der Tatsachenannahmen: Wertungsfrage der Qualität einer Begründung, keine Rechenregel), RS0097183, RS0097195, RS0031957 und RS0093011 (Strafanzeige und Anhaltungsrecht, zum Anzeigerecht der früheren Zählung des § 86), RS0096224 (nur Titel ‚Unrichtige Rechtsmittelbelehrung‘, ohne Aussage);
§ 87 RS0124618 (Wiedereinsetzung, siehe Abs 6 unten), RS0113952 (frühere Fassung: Ratskammer und Untersuchungsrichter), RS0101604 (Kostenbeschwerde, anderer Gegenstand), RS0125616 (Protokollierung der Rechtsmittelanmeldung zum Urteil), RL0000250 und RL0000173 (OLG Linz: ob die Entscheidung über eine Übersetzung ein Beschluss oder eine prozessleitende Verfügung ist, ist die Abgrenzung des § 35 Abs 2, nicht des § 87), RG0000147 (OLG Graz: Beschluss über die Annahme einer Sicherheit bei der Untersuchungshaft ist anfechtbar; Haftrecht, nicht in diesem Modul);
§ 88 RS0089977 und RS0097230 (frühere Gliederung, § 114 und Vorerhebungen der früheren Fassung), RS0096224 (siehe oben), RS0133119 (Beschluss des Vollzugsgerichts nach dem StVG, anderes Gesetz), RS0129483 (Disziplinarstatut, § 88 Abs 4 StPO sinngemäß: anderes Gesetz); § 89 RS0129414 und RS0128657 (Disziplinarverfahren nach dem RStDG, anderes Verfahren), RS0124162 (Verwendungsverbot nach der StPO, kein Gegenstand der Rechenregel von Abs 4), RS0123231 (Erneuerungsantrag, § 363a, anderer Gegenstand), RS0135521 (siehe § 86).

* **OGH RS0135521** (`ECLI:AT:OGH0002:2025:RS0135521`, Norm StPO § 86 Abs 1): »Ein Beschluss, der keinen Spruch (§ 86 Abs 1 StPO) enthält, ist keine "Nichtentscheidung", weil nur Fehler außerhalb des von der Rechtsordnung normierten Fehlerkalküls zu absoluter Nichtigkeit führen können.« Fehlt ein Bestandteil des Abs 1, folgt daraus keine Nichtentscheidung; das Modell zählt die Mängel nur auf (`maengel`) und knüpft keine Rechtsfolge daran.
* **OGH RS0124017** (`ECLI:AT:OGH0002:2008:RS0124017`, Norm StPO § 86): »Der eindeutige Verweis auf die Begründung der staatsanwaltschaftlichen Anordnung, der der Bewilligungsbeschluss überdies unmittelbar angeschlossen ist, stellt methodisch nichts anderes dar als die - ebenfalls zulässige (13 Os 21/01) - Wiedergabe dieses Textes selbst.« Ein Verweis auf die angeschlossene Anordnung kann die Begründung des Bewilligungsbeschlusses sein; ob er ‚Feststellungen und rechtliche Überlegungen‘ enthält, sind die Tatsachenfelder `begruendungNenntFeststellungen` und `begruendungNenntRechtlicheUeberlegungen`.
* **OGH RS0123942** (`ECLI:AT:OGH0002:2008:RS0123942`, Norm StPO § 86 Abs 1, § 88 Abs 1): »Ein schriftlich auszufertigender Beschluss (§ 86 Abs 2 und 3 erster Satz StPO) ist daher nur dann - die Beschwerdefrist des § 88 Abs 1 zweiter Satz StPO auslösend - bekanntgemacht, wenn er samt Rechtsmittelbelehrung zugestellt wurde.« Das ist `bekanntmachungLoestFristAus` (zugestellt ohne Belehrung: `ausgeschlossen`); ob andere Mängel des Abs 1 die Bekanntmachung hindern, verneint der Rechtssatz im Folgesatz (es bleibt bei der Belehrung).
* **OGH RS0128397** (`ECLI:AT:OGH0002:2012:RS0128397`, Norm StPO § 88 Abs 1): »Die Bekanntmachung eines Beschlusses ohne Rechtsmittelbelehrung an die Staatsanwaltschaft löst ihr gegenüber trotzdem den Lauf der Beschwerdefrist aus.« Ausnahme für die Staatsanwaltschaft in `bekanntmachungLoestFristAus`.
* **OLG Graz RG0000075** (`ECLI:AT:OLG0639:2011:RG0000075`, Norm StPO § 88 Abs 1): »Die Zustellung einer Beschlussausfertigung durch die Kriminalpolizei löst auch dann den Lauf der Beschwerdefrist aus, wenn keine im Interesse der Strafrechtspflege liegenden Erfordernisse eines derartigen Zustellvorganges bestanden.« Wer zustellt, ist für die Fristauslösung gleichgültig: `bekanntmachungLoestFristAus` hat keinen Parameter dafür.
* **OLG Graz RG0000125** (`ECLI:AT:OLG0639:2016:RG0000125`, Norm StPO § 88 Abs 4): »Für die rechtzeitige Einbringung des Rechtsmittels hat der Beschwerdeführer (selbst) Sorge zu tragen.« Bei einer anderen Stelle (zum Beispiel die Kriminalpolizei) sagt Abs 4 nichts; das Modell lässt es `nichtGeregelt` (`beschwerdeRechtzeitig`, Stelle `andere`).
* **OGH RS0117216** (`ECLI:AT:OGH0002:2002:RS0117216`, Norm StPO § 88 Abs 1): »Zu einer Begründung seiner Beschwerde ist er zwar berechtigt, nicht aber verpflichtet.« Siehe Spannungen.
* **OGH RS0125078** (`ECLI:AT:OGH0002:2009:RS0125078`, Norm StPO § 87 Abs 1): »Hinsichtlich eines Beschlusses auf Beigebung eines Verteidigers nach § 61 Abs 2 StPO bedeutet dies, dass dem aufgrund eines solchen von der Rechtsanwaltskammer bestellten Verteidiger sehr wohl die Beschwerdelegitimation zukommt, weil die mit der Verfahrenshilfeverteidigung verbundenen Pflichten aus dem gerichtlichen Beigebungsbeschluss resultieren.« Der Rechtssatz nennt den Kreis des Abs 1 ‚grundsätzlich‘ legitimiert; ein Fall der anderen Person (Pflichten aus dem Beschluss): `rechteVerweigertOderPflichten` bei `Beschwerdefuehrer.andere`.
* **OLG Linz RL0000213** (`ECLI:AT:OLG0459:2021:RL0000213`, Norm StPO § 87 Abs 2): »Gegen einen in der Hauptverhandlung verkündeten Beschluss (§ 35 Abs 2 erster Fall StPO), mit dem einem Antrag eines Beteiligten des Verfahrens (§ 220 StPO) auf Beiziehung eines weiteren Sachverständigen stattgegeben wurde (§ 238 StPO), steht dem zuvor vom Gericht bestellten Sachverständigen sowie jeder Person, die gemäß § 87 Abs 2 zweiter Satz StPO behauptet, durch das Gericht im Rahmen der Beweisaufnahme in einem subjektiven Recht (§ 106 Abs 1 StPO) verletzt worden zu sein, grundsätzlich Beschwerde zu.« Ein Anwendungsfall des Abs 2 Satz 2 (`beschwerdeNachAbs2`, behauptete Verletzung bei der Beweisaufnahme).
* **OGH RS0124936** (`ECLI:AT:OGH0002:2009:RS0124936`, Norm StPO § 34, § 87 Abs 1): »Den dazu Legitimierten steht Beschwerde gegen jeden Beschluss des Bezirksgerichts an das Landesgericht und jeden nicht als Rechtsmittelgericht gefassten Beschluss des Landesgerichts an das Oberlandesgericht zu.« Das Rechtsmittelgericht und die Instanzen rechnet `StPO.Rechtsmittelgerichte.beschwerdeZulaessig`; die Brücke steht unten (`bruecke_weiterer_rechtszug`).
* **OGH RS0123977** (`ECLI:AT:OGH0002:2008:RS0123977`, Norm StPO § 89 Abs 5): »Nach § 6 Abs 2 erster Satz StPO hat aber jede an einem Beschwerdeverfahren beteiligte Person das Recht auf angemessenes rechtliches Gehör.« Der Rechtssatz zitiert die Gliederung des § 89 vor den Absätzen 2a und 2b (‚§ 89 Abs 5 zweiter Satz‘, ‚§ 89 Abs 2 zweiter Satz‘, so wörtlich im Rechtssatz); er verlangt Gelegenheit zur Stellungnahme zum Ergebnis verlangter oder durchgeführter tatsächlicher Erhebungen (`gehoerZumErgebnis`; Lesart).
* **OGH RS0124618** (`ECLI:AT:OGH0002:2008:RS0124618`, Norm StPO § 87, § 89): »Ein vom Beschwerde- oder Berufungsgericht gefasster Beschluss über die Wiedereinsetzung in den vorigen Stand - mit dem im Fall der Abweisung des Antrags nach § 364 Abs 1 StPO das zugleich eingebrachte Rechtsmittel gegenstandslos wird - ist nicht weiter anfechtbar.« Ein Anwendungsfall von Abs 6 (`weitererRechtszug`).
* **OGH RS0107396** (`ECLI:AT:OGH0002:1997:RS0107396`, Norm StPO § 89 Abs 6): »Den Gesetzen sind Rechtsmittel gegen Entscheidungen von Rechtsmittelgerichten - mit hier nicht zutreffenden Ausnahmen - sowie gegen eine Strafvollzugsanordnung (siehe § 7 Abs 2 StVG) fremd.« Bestätigt Abs 6; ‚Ausnahmen‘ nennt der Rechtssatz, ohne sie hier zu bestimmen (deshalb für andere Entscheidungen `nichtGeregelt`).
* **OGH RS0131252** (`ECLI:AT:OGH0002:2017:RS0131252`, Norm StPO § 89): »Nachträglich eingetretene oder bekannt gewordene Umstände, die aus späterer Sicht zur Annahme führen, es fehle an einer Durchsuchungsvoraussetzung, machen die seinerzeitige Entscheidung nicht rechtswidrig.« Siehe Wortlautfragen (Zeitpunkt der Prüfung).

## Spannungen

### Der Wortlaut verlangt die Angabe der Rechtsverletzung, der Rechtssatz verlangt keine Begründung der Beschwerde
**Art:** Höchstgericht

**Wortlaut:** § 88 Abs 1 Satz 1 „Die Beschwerde hat den Beschluss, Antrag oder Vorgang, auf den sie sich bezieht, anzuführen und anzugeben, worin die Verletzung des Rechts bestehen soll.“ (NOR40124599)

**Rechtsprechung:** OGH RS0117216 (`ECLI:AT:OGH0002:2002:RS0117216`), 2017: »Zu einer Begründung seiner Beschwerde ist er zwar berechtigt, nicht aber verpflichtet.« Der Rechtssatz verlangt ‚nur die Bezeichnung der angefochtenen Entscheidung und die Erklärung, diese anzufechten, aber keine Begründung‘; seine erste Entscheidung ist aus 2003, die Gliederung des heutigen Abs 1 Satz 1 ist im Rechtssatz nicht erwähnt.

**Modell:** Beide Lesarten stehen nebeneinander: `inhaltEntspricht` hat die Lesart (Parameter angabeDerVerletzungVerlangt) (`ja` Wortlaut, `nein` Rechtssatz, `offen`); `beschwerdeinhalt_beispiele` zeigt, dass beide nur bei fehlender Angabe der Verletzung verschieden ausgehen. Eine Rechtsfolge eines Inhaltsmangels nennt § 88 nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sinngemäß‘ der Lesart des § 86 Abs 3 Satz 2:** Der Satz knüpft an ‚in diesem Fall und soweit‘ an: Ob die beiden Fälle jeder für sich oder nur zusammen die Beurkundung verlangen, sagt der Text nicht; `beurkundungPflicht` hat die Lesart Parameter oderLesart (Voreinstellung der Eingabe: `offen`).
* **‚Soweit‘ beim Beschuldigten (§ 87 Abs 1):** Das Modell liest ‚soweit dessen Interessen unmittelbar betroffen sind‘ als Grenze: Sind sie nicht betroffen, ist die Beschwerde nach diesem Fall `ausgeschlossen` (der Beschuldigte ist nicht ‚andere Person‘). Ob er sich dann auf die Gruppe der anderen Personen berufen kann, sagt der Text nicht.
* **‚Der ein Rechtsmittel nicht zusteht (§ 87 Abs 1)‘ in § 89 Abs 2:** Abs 2 setzt voraus, dass es Personen gibt, denen nach § 87 Abs 1 keine Beschwerde zusteht, sagt aber nicht, ob Abs 1 abschließend aufzählt; § 87 Abs 1 selbst kennt keine Beschränkung (‚nur‘). Das Modell lässt bei einer Person, auf die kein Fall des Abs 1 zutrifft, die Lesart Parameter abs1Abschliessend entscheiden (`zusteht`, `zurueckweisungUnzulaessig`).
* **‚Nicht gebunden‘ und ‚Gleiches gilt‘ (§ 89 Abs 2b):** Satz 2 sagt, bei fehlendem Anlass nach Abs 2a gelte ‚Gleiches‘ wie nach Satz 1: stets in der Sache zu entscheiden und dabei auch Umstände zu berücksichtigen, die nach dem Beschluss eingetreten oder bekannt geworden sind. RS0131252 (Durchsuchung) prüft die Bewilligung aus der Sicht des Zeitpunkts der Entscheidung des Erstgerichts. Ob Satz 2 den zeitlichen Maßstab von Satz 1 auf Beschlüsse außerhalb von Festnahme und Untersuchungshaft überträgt, entscheidet das Modell nicht; es rechnet nur die Pflicht, in der Sache zu entscheiden (`inDerSacheZuEntscheiden`).
* **‚Binnen sieben Tagen‘ (§ 89 Abs 5 Satz 2):** Das Modell rechnet die sieben Tage als Tagesfrist ab dem Tag, an dem die Gelegenheit eingeräumt wird (`aeusserungsfristEnde`, `Fristberechnung84.fristende`); ob die Frist als Höchstgrenze für das Gericht oder als Mindestfrist für den Gegner gemeint ist, sagt der Text nicht.

## Befunde

* **Beschluss (`beschlussinhalt_beispiele`, `einzelheiten_beispiele`):** Ein Beschluss braucht Spruch, Begründung und Rechtsmittelbelehrung; bei Einspruch oder Antrag zusätzlich den Ausspruch zur Stattgabe. Fehlt etwas, zählt das Modell nur den Beschlussmangel auf; eine Rechtsfolge nennt § 86 nicht (RS0135521).
* **Zustellung (`beschluss_empfaenger_beispiele`, `beschluss_ausfertigung_beispiele`, `beurkundung_beispiele`):** Die Beschwerdeberechtigten bekommen jeden Beschluss, der Einstellungsbeschluss geht überdies an Kriminalpolizei und Privatbeteiligten; Beschlussausfertigung und Zustellung können nach mündlicher Verkündung und sofortigem Verzicht unterbleiben, dann ist der wesentliche Inhalt im Protokoll zu beurkunden.
* **Beschwerderecht (`berechtigung_beispiele`, `beschwerde_abs2_beispiele`, `beschwerde_aufschiebung_beispiele`):** Staatsanwaltschaft immer, Beschuldigter bei unmittelbar betroffenen Interessen, Privatbeteiligter gegen die Einstellung, andere Personen bei Rechtsverweigerung, Pflichten oder Zwangsmittel; aufschiebende Wirkung nur auf ausdrückliche Anordnung.
* **Frist (`beschwerdefrist_stpo_beispiele`, `beschwerdefrist_bekanntmachung_beispiele`):** 14 Tage ab Bekanntmachung; 14 Tage ab dem 10. Dezember 2026 enden am Donnerstag, dem 24. Dezember 2026, ab dem 12. Dezember 2026 am Montag, dem 28. Dezember 2026; die Belehrung ist für die Auslösung nötig, außer für die Staatsanwaltschaft; beim Rechtsmittelgericht oder der jeweils anderen Stelle eingebracht gilt die Beschwerde als rechtzeitig.
* **Entscheidung (`beschwerde_zurueckweisung_beispiele`, `beschluss_aufhebung_beispiele`, `beschluss_aenderung_beispiele`, `mitbeschuldigter_beispiele`, `ermittlungsergebnis_vernichtung_beispiele`, `beschwerde_abs5_beispiele`, `bruecke_weiterer_rechtszug`):** Verspätete oder von Unberechtigten eingebrachte Beschwerden sind zurückzuweisen; Aufhebung nur aus den vier Gründen und nie bei Festnahme und Untersuchungshaft; nicht angefochtene Beschlüsse nicht zum Nachteil des Beschuldigten ändern; ein weiterer Rechtszug gegen die Entscheidung des Rechtsmittelgerichts ist `ausgeschlossen`.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Ob ein Beschluss ein Einstellungsbeschluss oder ein Beschluss über Einspruch oder Antrag ist, ist eine Tatsache der Eingabe, ebenso ob das Gesetz im Einzelnen anderes bestimmt (`sonderbestimmung`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p88/abs2/satz2: Pflicht der Staatsanwaltschaft, die Beschwerde ‚unverzüglich‘ weiterzuleiten; weder Zahl noch Frist noch Voraussetzung, eine Rechtsfolge nennt der Text nicht.
* @nicht-modelliert p88/abs3/satz1: Pflicht, die Beschwerde dem Rechtsmittelgericht ‚ohne Verzug‘ mit dem Akt vorzulegen; weder Frist noch Voraussetzung noch Rechtsfolge.
* @nicht-modelliert p88/abs3/satz2: Der Gang des Verfahrens darf nicht aufgehalten werden, Kopien sind zurückzubehalten; Organisationsregel ohne Voraussetzung und ohne Rechtsfolge.
* @nicht-modelliert p89/abs1: Pflicht, der Staatsanwaltschaft Gelegenheit zur Stellungnahme zu geben (Zustellung: `StPO.Staatsanwaltschaft`, § 24), und in nicht öffentlicher Sitzung mit Beschluss zu entscheiden; Verfahrensform ohne Zahl, Frist oder Ausnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86, 87, 88, 89 StPO, OGH RS0135521, RS0123942, RS0128397, RS0117216, RS0125078, RS0124936, RS0123977, RS0124618 | `beschlussinhalt_beispiele`, `berechtigung_beispiele`, `beschwerdefrist_bekanntmachung_beispiele`, `beschwerdefrist_stpo_beispiele`, `beschwerde_zurueckweisung_beispiele`, `beschluss_aufhebung_beispiele`, `ermittlungsergebnis_vernichtung_beispiele`

namespace AustrianLawLean.StPO.Beschluesse

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende eingabeRechtzeitig Uebermittlung Einbringung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 86: Inhalt, Beschlussausfertigung und Zustellung eines Beschlusses -/

/-- Die Art des Beschlusses für Abs 1 Satz 3: ein Beschluss über einen Einspruch oder einen Antrag oder ein sonstiger Beschluss. -/
inductive Beschlussgegenstand where
  | ueberEinspruchOderAntrag
  | sonstiger
  deriving DecidableEq, Repr

/-- Was ein Beschluss nach § 86 Abs 1 nicht hat, obwohl er es haben müsste. -/
inductive Beschlussmangel where
  | keinSpruch
  | spruchOhneEntscheidung
  | spruchOhneBestimmungen
  | keinAusspruchUeberStattgabe
  | keineBegruendung
  | begruendungOhneFeststellungen
  | begruendungOhneRechtlicheUeberlegungen
  | keineRechtsmittelbelehrung
  | belehrungOhneAngabeZuRechtsmittel
  | belehrungOhneFormvorschriften
  | belehrungOhneFrist
  | belehrungOhneEinbringungsort
  deriving DecidableEq, Repr

/-- Die Bestandteile eines Beschlusses, wie sie das Gericht ausgefertigt hat (alles Tatsachen, keine Voreinstellung). -/
structure Beschlussinhalt where
  art : Beschlussgegenstand
  hatSpruch : Bool
  spruchEnthaeltEntscheidung : Bool
  spruchNenntBestimmungen : Bool
  spruchSagtStattgabeUndUmfang : Bool
  hatBegruendung : Bool
  begruendungNenntFeststellungen : Bool
  begruendungNenntRechtlicheUeberlegungen : Bool
  hatRechtsmittelbelehrung : Bool
  belehrungSagtObRechtsmittelZusteht : Bool
  belehrungNenntFormvorschriften : Bool
  belehrungNenntFrist : Bool
  belehrungNenntEinbringungsort : Bool
  deriving DecidableEq, Repr

/-- Hilfsfunktion: ein Beschlussmangel, wenn die Anforderung nicht erfüllt ist. -/
def fehltWenn (erfuellt : Bool) (m : Beschlussmangel) : List Beschlussmangel := if erfuellt then [] else [m]

/-- § 86 Abs 1: Ein Beschluss hat Spruch, Begründung und Rechtsmittelbelehrung zu enthalten (Satz 1); der Spruch die Anordnung, Bewilligung oder Feststellung und die darauf bezogenen gesetzlichen
    Bestimmungen (Satz 2), bei einem Beschluss über einen Einspruch oder Antrag auch den Ausspruch, ob und in welchem Umfang dem Begehren stattgegeben wird (Satz 3); die Begründung die tatsächlichen
    Feststellungen und die rechtlichen Überlegungen (Satz 4); die Rechtsmittelbelehrung die Mitteilung, ob ein Rechtsmittel zusteht, welchen Förmlichkeiten es zu genügen hat und innerhalb welcher Frist und
    wo es einzubringen ist (Satz 5). Die Funktion zählt auf, was fehlt; eine Rechtsfolge nennt § 86 nicht (RS0135521: Rechtsfehler fallen in das Fehlerkalkül der §§ 87 ff). Fehlt ein Bestandteil ganz,
    steht nur dieser Beschlussmangel in der Liste (seine Einzelheiten sind dann gegenstandslos).
    * @key p86/abs1/satz1
    * @key p86/abs1/satz2
    * @key p86/abs1/satz3
    * @key p86/abs1/satz4
    * @key p86/abs1/satz5 -/
def maengel (b : Beschlussinhalt) : List Beschlussmangel :=
  (if b.hatSpruch then
    fehltWenn b.spruchEnthaeltEntscheidung .spruchOhneEntscheidung ++
    fehltWenn b.spruchNenntBestimmungen .spruchOhneBestimmungen ++
    (if b.art = .ueberEinspruchOderAntrag then fehltWenn b.spruchSagtStattgabeUndUmfang .keinAusspruchUeberStattgabe else [])
  else [.keinSpruch]) ++
  (if b.hatBegruendung then
    fehltWenn b.begruendungNenntFeststellungen .begruendungOhneFeststellungen ++
    fehltWenn b.begruendungNenntRechtlicheUeberlegungen .begruendungOhneRechtlicheUeberlegungen
  else [.keineBegruendung]) ++
  (if b.hatRechtsmittelbelehrung then
    fehltWenn b.belehrungSagtObRechtsmittelZusteht .belehrungOhneAngabeZuRechtsmittel ++
    fehltWenn b.belehrungNenntFormvorschriften .belehrungOhneFormvorschriften ++
    fehltWenn b.belehrungNenntFrist .belehrungOhneFrist ++
    fehltWenn b.belehrungNenntEinbringungsort .belehrungOhneEinbringungsort
  else [.keineRechtsmittelbelehrung])

/-- Ein vollständiger Beschluss über einen Einspruch oder Antrag (Beispieldaten). -/
def musterVollstaendig : Beschlussinhalt :=
  { art := .ueberEinspruchOderAntrag, hatSpruch := true, spruchEnthaeltEntscheidung := true, spruchNenntBestimmungen := true
    spruchSagtStattgabeUndUmfang := true, hatBegruendung := true, begruendungNenntFeststellungen := true
    begruendungNenntRechtlicheUeberlegungen := true, hatRechtsmittelbelehrung := true, belehrungSagtObRechtsmittelZusteht := true
    belehrungNenntFormvorschriften := true, belehrungNenntFrist := true, belehrungNenntEinbringungsort := true }

/-- Beispiele zu Abs 1: Der vollständige Beschluss hat keinen Beschlussmangel; ohne Belehrung fehlt genau sie (die Einzelheiten der Belehrung sind dann gegenstandslos); bei einem Beschluss über einen Einspruch
    oder Antrag fehlt ohne den Ausspruch zur Stattgabe genau dieser; ein sonstiger Beschluss braucht den Ausspruch nicht; fehlt der Spruch, steht nur der fehlende Spruch in der Liste. -/
theorem beschlussinhalt_beispiele :
    maengel musterVollstaendig = [] ∧
    maengel { musterVollstaendig with hatRechtsmittelbelehrung := false, belehrungNenntFrist := false } = [.keineRechtsmittelbelehrung] ∧
    maengel { musterVollstaendig with spruchSagtStattgabeUndUmfang := false } = [.keinAusspruchUeberStattgabe] ∧
    maengel { musterVollstaendig with art := .sonstiger, spruchSagtStattgabeUndUmfang := false } = [] ∧
    maengel { musterVollstaendig with hatSpruch := false, spruchEnthaeltEntscheidung := false } = [.keinSpruch] ∧
    maengel { musterVollstaendig with hatBegruendung := false } = [.keineBegruendung] := by
  decide

/-- Beispiele zu den Einzelheiten von Spruch, Begründung und Belehrung (Satz 2, 4 und 5): Jede fehlende Einzelheit ergibt genau ihren Beschlussmangel. -/
theorem einzelheiten_beispiele :
    maengel { musterVollstaendig with spruchEnthaeltEntscheidung := false } = [.spruchOhneEntscheidung] ∧
    maengel { musterVollstaendig with spruchNenntBestimmungen := false } = [.spruchOhneBestimmungen] ∧
    maengel { musterVollstaendig with begruendungNenntFeststellungen := false } = [.begruendungOhneFeststellungen] ∧
    maengel { musterVollstaendig with begruendungNenntRechtlicheUeberlegungen := false } = [.begruendungOhneRechtlicheUeberlegungen] ∧
    maengel { musterVollstaendig with belehrungSagtObRechtsmittelZusteht := false } = [.belehrungOhneAngabeZuRechtsmittel] ∧
    maengel { musterVollstaendig with belehrungNenntFormvorschriften := false } = [.belehrungOhneFormvorschriften] ∧
    maengel { musterVollstaendig with belehrungNenntFrist := false } = [.belehrungOhneFrist] ∧
    maengel { musterVollstaendig with belehrungNenntEinbringungsort := false } = [.belehrungOhneEinbringungsort] := by
  decide

/-- Wer einen Beschluss empfängt: die zur Beschwerde Berechtigten (§ 87), bei einem Einstellungsbeschluss überdies Kriminalpolizei und Privatbeteiligter. -/
inductive Beschlussempfaenger where
  | beschwerdeBerechtigte
  | kriminalpolizei
  | privatbeteiligter
  deriving DecidableEq, Repr

/-- § 86 Abs 2: Die zur Beschwerde Berechtigten erhalten jeden Beschluss zugestellt (Satz 1); ein Beschluss, mit dem das Verfahren eingestellt wird, ist überdies der Kriminalpolizei und dem
    Privatbeteiligten zu übermitteln (Satz 2). Für andere Beschlüsse sagt § 86 zur Kriminalpolizei und zum Privatbeteiligten nichts (`nichtGeregelt`; andere Vorschriften können sie nennen).
    * @key p86/abs2/satz1
    * @key p86/abs2/satz2 -/
def mussErhalten (e : Beschlussempfaenger) (einstellungsbeschluss : Bool) : Ausgang :=
  match e with
  | .beschwerdeBerechtigte => .besteht
  | .kriminalpolizei | .privatbeteiligter => if einstellungsbeschluss then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2. -/
theorem beschluss_empfaenger_beispiele :
    mussErhalten .beschwerdeBerechtigte false = .besteht ∧ mussErhalten .beschwerdeBerechtigte true = .besteht ∧
    mussErhalten .kriminalpolizei true = .besteht ∧ mussErhalten .privatbeteiligter true = .besteht ∧
    mussErhalten .kriminalpolizei false = .nichtGeregelt ∧ mussErhalten .privatbeteiligter false = .nichtGeregelt := by
  decide

/-- Ob die Beschlussausfertigung und Zustellung eines Beschlusses geboten ist oder unterbleiben kann (sie bleibt dann zulässig). -/
inductive Beschlussausfertigung where
  | geboten
  | kannUnterbleiben
  deriving DecidableEq, Repr

/-- § 86 Abs 3 Satz 1: Beschlussausfertigung und Zustellung eines Beschlusses, der nach dem Gesetz mündlich zu verkünden ist, können unterbleiben, wenn die Berechtigten sogleich nach der Verkündung auf Beschwerde
    verzichten; sonst bleibt es bei Abs 2 Satz 1 (geboten).
    * @key p86/abs3/satz1 -/
def ausfertigung (muendlichZuVerkuenden verzichtSogleich : Bool) : Beschlussausfertigung :=
  if muendlichZuVerkuenden && verzichtSogleich then .kannUnterbleiben else .geboten

/-- Beispiele zu Abs 3 Satz 1: Nur wenn der Beschluss mündlich zu verkünden ist und die Berechtigten sogleich verzichten, kann die Beschlussausfertigung unterbleiben. -/
theorem beschluss_ausfertigung_beispiele :
    ausfertigung true true = .kannUnterbleiben ∧ ausfertigung true false = .geboten ∧
    ausfertigung false true = .geboten ∧ ausfertigung false false = .geboten := by
  decide

/-- § 86 Abs 3 Satz 2: „In diesem Fall“ (die Beschlussausfertigung unterbleibt nach Satz 1) „und soweit das Gesetz die Verkündung des Beschlusses in der Hauptverhandlung vorsieht, jedoch ein selbstständiges, die
    weitere Verhandlung hemmendes Rechtsmittel dagegen nicht zulässt“, ist der wesentliche Inhalt des Beschlusses im Protokoll zu beurkunden. Ob die beiden Fälle jeder für sich oder nur
    zusammen genügen („und“), sagt der Text nicht (Lesart `oderLesart`: `ja` = jeder für sich, `nein` = nur zusammen, `offen`): Treffen beide zu, besteht die Pflicht in jeder Lesart, trifft keiner zu,
    sagt Satz 2 nichts.
    * @key p86/abs3/satz2 -/
def beurkundungPflicht (oderLesart : Wertung) (muendlichZuVerkuenden verzichtSogleich verkuendungInHauptverhandlungVorgesehen hemmendesRechtsmittelZulaessig : Bool) : Ausgang :=
  let unterbleibt := muendlichZuVerkuenden && verzichtSogleich
  let hauptverhandlungOhneHemmung := verkuendungInHauptverhandlungVorgesehen && !hemmendesRechtsmittelZulaessig
  if unterbleibt && hauptverhandlungOhneHemmung then .besteht
  else if unterbleibt || hauptverhandlungOhneHemmung then vonWertungHinreichend oderLesart
  else .nichtGeregelt

/-- Beispiele zu Abs 3 Satz 2: Beide Fälle ergeben in jeder Lesart die Pflicht; ein einzelner Fall hängt an der Lesart; kein Fall ergibt `nichtGeregelt`; ein zulässiges hemmendes Rechtsmittel nimmt die
    Hauptverhandlung aus. -/
theorem beurkundung_beispiele :
    beurkundungPflicht .nein true true true false = .besteht ∧ beurkundungPflicht .offen true true true false = .besteht ∧
    beurkundungPflicht .ja true true false false = .besteht ∧ beurkundungPflicht .nein true true false false = .nichtGeregelt ∧ beurkundungPflicht .offen true true false false = .offen ∧
    beurkundungPflicht .ja false false true false = .besteht ∧ beurkundungPflicht .nein false false true false = .nichtGeregelt ∧
    beurkundungPflicht .ja false false true true = .nichtGeregelt ∧ beurkundungPflicht .ja false false false false = .nichtGeregelt ∧
    beurkundungPflicht .ja true false false false = .nichtGeregelt ∧ beurkundungPflicht .ja false true false false = .nichtGeregelt := by
  decide

/-! ## § 87: Beschwerde gegen gerichtliche Beschlüsse -/

/-- Wer eine Beschwerde erhebt (Abs 1): die Staatsanwaltschaft, der Beschuldigte, der Privatbeteiligte oder eine andere Person. -/
inductive Beschwerdefuehrer where
  | staatsanwaltschaft
  | beschuldigter
  | privatbeteiligter
  | andere
  deriving DecidableEq, Repr

/-- Die Lage der Beschwerdeführerin oder des Beschwerdeführers nach § 87 Abs 1. Die Wertungen haben die Voreinstellung `offen`; ob ein Beschluss das Verfahren einstellt, ist eine Tatsache. -/
structure Beschwerdelage where
  fuehrer : Beschwerdefuehrer
  /-- Beschuldigter: Seine Interessen sind unmittelbar betroffen. -/
  interessenUnmittelbarBetroffen : Wertung := .offen
  /-- Andere Person: Durch den Beschluss werden ihr unmittelbar Rechte verweigert oder es entstehen unmittelbar Pflichten. -/
  rechteVerweigertOderPflichten : Wertung := .offen
  /-- Andere Person: Sie ist von einem Zwangsmittel betroffen. -/
  vonZwangsmittelBetroffen : Wertung := .offen
  /-- Privatbeteiligter: Der Beschluss ist ein Beschluss, mit dem das Verfahren eingestellt wird. -/
  beschlussStelltVerfahrenEin : Bool
  /-- Das Gesetz bestimmt im Einzelnen etwas anderes (Schlusssatzteil von Abs 1). -/
  sonderbestimmung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Der Vorbehalt „soweit das Gesetz im Einzelnen nichts anderes bestimmt“: Gibt es keine Sonderbestimmung, gilt das Ergebnis; gibt es eine, entscheidet sie (`nichtGeregelt`); ist offen, ob es eine gibt, bleibt
    das Ergebnis offen. -/
def mitVorbehalt (sonderbestimmung : Wertung) (a : Ausgang) : Ausgang :=
  match sonderbestimmung with
  | .nein => a
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- § 87 Abs 1: Gegen gerichtliche Beschlüsse steht Beschwerde zu der Staatsanwaltschaft, dem Beschuldigten, soweit dessen Interessen unmittelbar betroffen sind (nicht betroffen: `ausgeschlossen`, so
    der Wortlaut „soweit“), jeder anderen Person, der durch den Beschluss unmittelbar Rechte verweigert werden oder Pflichten entstehen oder die von einem Zwangsmittel betroffen ist (trifft keines zu: `nichtGeregelt`,
    kein Umkehrschluss), und gegen einen Beschluss, mit dem das Verfahren eingestellt wird, auch dem Privatbeteiligten (sonst `nichtGeregelt`). Alles „soweit das Gesetz im Einzelnen nichts anderes bestimmt“.
    * @key p87/abs1 -/
def beschwerdeBerechtigt (l : Beschwerdelage) : Ausgang :=
  mitVorbehalt l.sonderbestimmung
    (match l.fuehrer with
     | .staatsanwaltschaft => .besteht
     | .beschuldigter => vonWertungAusloesend l.interessenUnmittelbarBetroffen
     | .privatbeteiligter => if l.beschlussStelltVerfahrenEin then .besteht else .nichtGeregelt
     | .andere => vonWertungHinreichend (Wertung.oder l.rechteVerweigertOderPflichten l.vonZwangsmittelBetroffen))

/-- Beispiele zu Abs 1: Die Staatsanwaltschaft hat Beschwerde; der Beschuldigte nur bei unmittelbar betroffenen Interessen; der Privatbeteiligte gegen die Einstellung; die andere Person bei einer
    Verweigerung von Rechten, Pflichten oder einem Zwangsmittel (feststehend schlägt offen: ein `ja` genügt neben einem offenen Merkmal); eine Sonderbestimmung geht vor. -/
theorem berechtigung_beispiele :
    beschwerdeBerechtigt { fuehrer := .staatsanwaltschaft, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .beschuldigter, interessenUnmittelbarBetroffen := .ja, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .beschuldigter, interessenUnmittelbarBetroffen := .nein, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .ausgeschlossen ∧
    beschwerdeBerechtigt { fuehrer := .privatbeteiligter, beschlussStelltVerfahrenEin := true, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .privatbeteiligter, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .nichtGeregelt ∧
    beschwerdeBerechtigt { fuehrer := .andere, rechteVerweigertOderPflichten := .ja, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .andere, vonZwangsmittelBetroffen := .ja, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .andere, rechteVerweigertOderPflichten := .ja, vonZwangsmittelBetroffen := .offen, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .besteht ∧
    beschwerdeBerechtigt { fuehrer := .andere, rechteVerweigertOderPflichten := .nein, vonZwangsmittelBetroffen := .nein, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .nichtGeregelt ∧
    beschwerdeBerechtigt { fuehrer := .andere, rechteVerweigertOderPflichten := .offen, vonZwangsmittelBetroffen := .nein, beschlussStelltVerfahrenEin := false, sonderbestimmung := .nein } = .offen ∧
    beschwerdeBerechtigt { fuehrer := .staatsanwaltschaft, beschlussStelltVerfahrenEin := false, sonderbestimmung := .ja } = .nichtGeregelt ∧
    beschwerdeBerechtigt { fuehrer := .staatsanwaltschaft, beschlussStelltVerfahrenEin := false } = .offen := by
  decide

/-- § 87 Abs 2: Der Staatsanwaltschaft steht auch Beschwerde zu, wenn ihre Anträge gemäß § 101 Abs 2 nicht erledigt wurden (Satz 1); überdies jeder Person, die behauptet, durch das Gericht im Rahmen einer
    Beweisaufnahme in einem subjektiven Recht (§ 106 Abs 1) verletzt worden zu sein (Satz 2). Trifft keiner der beiden Fälle zu, sagt Abs 2 nichts (`nichtGeregelt`); Satz 1 nennt nur die Staatsanwaltschaft.
    * @key p87/abs2/satz1
    * @key p87/abs2/satz2 -/
def beschwerdeNachAbs2 (f : Beschwerdefuehrer) (antraegeNachParagraph101NichtErledigt behauptetVerletzungBeiBeweisaufnahme : Bool) : Ausgang :=
  if behauptetVerletzungBeiBeweisaufnahme then .besteht
  else if f = .staatsanwaltschaft && antraegeNachParagraph101NichtErledigt then .besteht
  else .nichtGeregelt

/-- Beispiele zu Abs 2: Nicht erledigte Anträge geben nur der Staatsanwaltschaft Beschwerde; die behauptete Verletzung bei der Beweisaufnahme jeder Person. -/
theorem beschwerde_abs2_beispiele :
    beschwerdeNachAbs2 .staatsanwaltschaft true false = .besteht ∧ beschwerdeNachAbs2 .beschuldigter true false = .nichtGeregelt ∧
    beschwerdeNachAbs2 .andere false true = .besteht ∧ beschwerdeNachAbs2 .staatsanwaltschaft false false = .nichtGeregelt := by
  decide

/-- § 87 Abs 3: Aufschiebende Wirkung hat eine Beschwerde nur dann, wenn das Gesetz dies ausdrücklich vorsieht (notwendige Bedingung): Ohne ausdrückliche Anordnung ist sie `ausgeschlossen`; mit
    ihr entscheidet die anordnende Bestimmung (`nichtGeregelt`; so § 107 Abs 3 und § 108 Abs 4).
    * @key p87/abs3 -/
def aufschiebendeWirkung (gesetzSiehtDiesAusdruecklichVor : Wertung) : Ausgang := vonWertungNotwendig gesetzSiehtDiesAusdruecklichVor

/-- Beispiele zu Abs 3. -/
theorem beschwerde_aufschiebung_beispiele :
    aufschiebendeWirkung .nein = .ausgeschlossen ∧ aufschiebendeWirkung .ja = .nichtGeregelt ∧ aufschiebendeWirkung .offen = .offen := by
  decide

/-! ## § 88: Verfahren über Beschwerden -/

/-- § 88 Abs 1 Satz 2: Die Beschwerde ist binnen vierzehn Tagen ab Bekanntmachung oder ab Kenntnis der Nichterledigung oder der Verletzung des subjektiven Rechts einzubringen (`anlassTag` ist der Tag der
    Bekanntmachung oder der Kenntnis); das Ende rechnet `StPO.Fristberechnung84.fristende` (der Tag des Anlasses zählt nicht,
    Samstag, Sonntag, Feiertag und Karfreitag rücken das Ende auf den nächsten Werktag; die Frist ist nicht verlängerbar, RS0135526).
    * @key p88/abs1/satz2 -/
def beschwerdefristEnde (k : Fristkalender) (anlassTag : Tag) : Tag := fristende k anlassTag 14

/-- Ob die Bekanntmachung eines Beschlusses die Beschwerdefrist auslöst. Der Beschluss wurde zugestellt oder mündlich verkündet; bei Zustellung kommt es nach RS0123942 darauf an, ob er samt
    Rechtsmittelbelehrung zugestellt wurde (nur dann ist ein schriftlich auszufertigender Beschluss bekanntgemacht). Für die Staatsanwaltschaft löst auch die Bekanntmachung ohne Belehrung die Frist aus
    (RS0128397). Zur mündlichen Verkündung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 88 Abs 1 Satz 2 und § 86 Abs 1 Satz 1. -/
def bekanntmachungLoestFristAus (zugestellt mitBelehrung adressatStaatsanwaltschaft : Bool) : Ausgang :=
  if !zugestellt then .nichtGeregelt
  else if mitBelehrung then .besteht
  else if adressatStaatsanwaltschaft then .besteht
  else .ausgeschlossen

/-- Beispiele (RS0123942, RS0128397): Zustellung samt Belehrung löst aus; ohne Belehrung nur gegenüber der Staatsanwaltschaft; mündliche Verkündung ist nicht geregelt. -/
theorem beschwerdefrist_bekanntmachung_beispiele :
    bekanntmachungLoestFristAus true true false = .besteht ∧ bekanntmachungLoestFristAus true false false = .ausgeschlossen ∧
    bekanntmachungLoestFristAus true false true = .besteht ∧ bekanntmachungLoestFristAus false false false = .nichtGeregelt ∧
    bekanntmachungLoestFristAus false true true = .nichtGeregelt := by
  decide

/-- Wo die Beschwerde eingebracht wird: beim Gericht, das den Beschluss gefasst hat, bei der Staatsanwaltschaft, beim Rechtsmittelgericht oder bei einer anderen Stelle (etwa der Kriminalpolizei). -/
inductive Eingangsstelle where
  | erstgericht
  | staatsanwaltschaft
  | rechtsmittelgericht
  | andere
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 2 und Abs 2 Satz 1: Die Stelle, bei der die Beschwerde einzubringen ist: beim Gericht, bei einer Beschwerde gegen einen Beschluss, mit dem eine Anordnung der Staatsanwaltschaft im
    Ermittlungsverfahren bewilligt wird, bei der Staatsanwaltschaft.
    * @key p88/abs1/satz2
    * @key p88/abs2/satz1 -/
def zustaendigeEingangsstelle (gegenBewilligungEinerAnordnungDerStaatsanwaltschaft : Bool) : Eingangsstelle :=
  if gegenBewilligungEinerAnordnungDerStaatsanwaltschaft then .staatsanwaltschaft else .erstgericht

/-- § 88 Abs 4: Eine Beschwerde, die innerhalb der Frist beim Rechtsmittelgericht, im Fall des Abs 1 bei der Staatsanwaltschaft, im Fall des Abs 2 beim Gericht eingebracht wird, gilt als rechtzeitig; das
    ist die Stelle des Abs 1 oder 2 selbst, die jeweils andere dieser beiden Stellen und das Rechtsmittelgericht. Bei einer anderen Stelle sagt der Text nichts. Die Frist und der Postlauf folgen
    `Fristberechnung84.eingabeRechtzeitig` (Postlauf zählt nicht, § 84 Abs 1 Z 2).
    * @key p88/abs4 -/
def beschwerdeRechtzeitig (u : Uebermittlung) (stelle : Eingangsstelle) (aufgabe eingang ende : Tag) : Ausgang :=
  eingabeRechtzeitig u
    (match stelle with
     | .erstgericht | .staatsanwaltschaft => .beiAdressat
     | .rechtsmittelgericht => .beiEntscheidenderBehoerde
     | .andere => .beiAndererStelle) aufgabe eingang ende

/-- Beispiele zu Abs 1 Satz 2, Abs 2 und Abs 4: Bekanntmachung am Donnerstag, dem 10. Dezember 2026: Ende am Donnerstag, dem 24. Dezember 2026 (ein Werktag); am Samstag, dem 12. Dezember 2026,
    rückt es auf Montag, den 28. Dezember. Eine Beschwerde, die am Fristende zur Post gegeben wird, ist rechtzeitig, auch wenn sie später eingeht; ein Telefax nach dem Fristende nicht; beim
    Rechtsmittelgericht, beim Erstgericht und bei der Staatsanwaltschaft gilt sie als rechtzeitig, bei einer anderen Stelle ist es nicht geregelt. -/
theorem beschwerdefrist_stpo_beispiele :
    beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 12) = tagNr 2026 12 28 ∧
    zustaendigeEingangsstelle true = .staatsanwaltschaft ∧ zustaendigeEingangsstelle false = .erstgericht ∧
    beschwerdeRechtzeitig .post .erstgericht (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .besteht ∧
    beschwerdeRechtzeitig .telefax .erstgericht (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .ausgeschlossen ∧
    beschwerdeRechtzeitig .post .staatsanwaltschaft (tagNr 2026 12 24) (tagNr 2026 12 24) (tagNr 2026 12 24) = .besteht ∧
    beschwerdeRechtzeitig .post .rechtsmittelgericht (tagNr 2026 12 24) (tagNr 2026 12 24) (tagNr 2026 12 24) = .besteht ∧
    beschwerdeRechtzeitig .post .andere (tagNr 2026 12 24) (tagNr 2026 12 24) (tagNr 2026 12 24) = .nichtGeregelt ∧
    beschwerdeRechtzeitig .post .rechtsmittelgericht (tagNr 2026 12 25) (tagNr 2026 12 25) (tagNr 2026 12 24) = .ausgeschlossen := by
  decide +kernel

/-- Der Inhalt einer Beschwerde nach Abs 1 Satz 1. -/
structure Beschwerdeinhalt where
  nenntBeschlussAntragOderVorgang : Bool
  nenntWorinDieVerletzungBestehtSoll : Bool
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Satz 1: Die Beschwerde hat den Beschluss, Antrag oder Vorgang, auf den sie sich bezieht, anzuführen und anzugeben, worin die Verletzung des Rechts bestehen soll. Der Wortlaut verlangt beides;
    RS0117216 verlangt vom Beschwerdeführer nur die Bezeichnung der angefochtenen Entscheidung und die Erklärung, sie anzufechten, keine Begründung. Ob die Angabe der Verletzung verlangt ist, ist die Lesart
    `angabeDerVerletzungVerlangt` (`ja` = Wortlaut, `nein` = Rechtssatz, `offen`). Das Ergebnis sagt nur, ob der Inhalt dem Erfordernis entspricht; eine Rechtsfolge nennt § 88 nicht.
    * @key p88/abs1/satz1 -/
def inhaltEntspricht (angabeDerVerletzungVerlangt : Wertung) (i : Beschwerdeinhalt) : Wertung :=
  if !i.nenntBeschlussAntragOderVorgang then .nein
  else if i.nenntWorinDieVerletzungBestehtSoll then .ja
  else Wertung.nicht angabeDerVerletzungVerlangt

/-- Beispiele zu Abs 1 Satz 1: Fehlt die Bezeichnung des Gegenstands, entspricht der Inhalt in jeder Lesart nicht; fehlt nur die Angabe der Verletzung, kommt es auf die Lesart an (Wortlaut: nein,
    Rechtssatz: ja, offen: offen); mit beidem entspricht er. -/
theorem beschwerdeinhalt_beispiele :
    inhaltEntspricht .offen ⟨false, true⟩ = .nein ∧ inhaltEntspricht .nein ⟨false, false⟩ = .nein ∧
    inhaltEntspricht .offen ⟨true, true⟩ = .ja ∧ inhaltEntspricht .ja ⟨true, true⟩ = .ja ∧
    inhaltEntspricht .ja ⟨true, false⟩ = .nein ∧ inhaltEntspricht .nein ⟨true, false⟩ = .ja ∧ inhaltEntspricht .offen ⟨true, false⟩ = .offen := by
  decide

/-! ## § 89: Verfahren vor dem Rechtsmittelgericht -/

/-- Übersetzt die Rechtzeitigkeit (`beschwerdeRechtzeitig`) in die Wertung „verspätet“: `besteht` heißt nicht verspätet, `ausgeschlossen` verspätet, sonst offen. -/
def verspaetetAus : Ausgang → Wertung
  | .besteht => .nein
  | .ausgeschlossen => .ja
  | .nichtGeregelt | .offen => .offen

/-- Übersetzt die Beschwerdeberechtigung (`beschwerdeBerechtigt`) in die Wertung ‚dem Beschwerdeführer steht ein Rechtsmittel zu‘. `abs1Abschliessend` ist die Lesart, dass § 87 Abs 1 die Berechtigten
    abschließend aufzählt (`ja`): Dann steht es einer Person, auf die kein Fall zutrifft, nicht zu; sonst bleibt es offen. -/
def zusteht (abs1Abschliessend : Wertung) : Ausgang → Wertung
  | .besteht => .ja
  | .ausgeschlossen => .nein
  | .nichtGeregelt => (match abs1Abschliessend with | .ja => .nein | _ => .offen)
  | .offen => .offen

/-- § 89 Abs 2: Beschwerden, die verspätet oder von einer Person eingebracht wurden, der ein Rechtsmittel nicht zusteht (§ 87 Abs 1), hat das Rechtsmittelgericht als unzulässig zurückzuweisen (Pflicht).
    Liegt keiner der beiden Gründe vor, folgt aus Abs 2 nichts (`nichtGeregelt`, andere Gründe bleiben unberührt, etwa RS0124936: kein Rechtsmittelgericht). Der Wortlaut von Abs 2 verweist auf § 87 Abs 1; ob diese
    Aufzählung abschließend ist, ist die Lesart `abs1Abschliessend` (Abs 2 setzt voraus, dass es Personen gibt, denen kein Rechtsmittel zusteht; RS0125078 nennt den Kreis „grundsätzlich“).
    * @key p89/abs2 -/
def zurueckweisungUnzulaessig (abs1Abschliessend : Wertung) (rechtzeitigkeit berechtigung : Ausgang) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (verspaetetAus rechtzeitigkeit) (Wertung.nicht (zusteht abs1Abschliessend berechtigung)))

/-- Beispiele zu Abs 2: Eine verspätete Beschwerde ist zurückzuweisen, auch bei offener Berechtigung; die Beschwerde einer Person, der nichts zusteht, ebenso; die rechtzeitige Beschwerde einer
    Berechtigten nicht (`nichtGeregelt`); steht nur fest, dass § 87 Abs 1 nichts regelt, hängt es von der Lesart ab. -/
theorem beschwerde_zurueckweisung_beispiele :
    zurueckweisungUnzulaessig .offen .ausgeschlossen .offen = .besteht ∧ zurueckweisungUnzulaessig .offen .besteht .ausgeschlossen = .besteht ∧
    zurueckweisungUnzulaessig .offen .besteht .besteht = .nichtGeregelt ∧
    zurueckweisungUnzulaessig .ja .besteht .nichtGeregelt = .besteht ∧ zurueckweisungUnzulaessig .nein .besteht .nichtGeregelt = .offen ∧
    zurueckweisungUnzulaessig .offen .besteht .nichtGeregelt = .offen ∧ zurueckweisungUnzulaessig .offen .nichtGeregelt .besteht = .offen ∧
    zurueckweisungUnzulaessig .offen .besteht .offen = .offen := by
  decide

/-- Die vier Gründe des Abs 2a, aus denen das Rechtsmittelgericht den Beschluss aufheben und an das Erstgericht verweisen kann. -/
structure Aufhebungsgruende where
  /-- Z 1: Das Erstgericht war örtlich oder sachlich unzuständig oder nicht gehörig besetzt oder ein gesetzlich ausgeschlossener Richter (§§ 43 und 46) hat den Beschluss gefasst. -/
  z1ZustaendigkeitBesetzungOderAusschluss : Wertung := .offen
  /-- Z 2: Das Erstgericht hat zu Unrecht seine Unzuständigkeit ausgesprochen. -/
  z2UnzustaendigkeitZuUnrechtAusgesprochen : Wertung := .offen
  /-- Z 3: Das Erstgericht hat die Anträge nicht erledigt oder erforderliche Beweisaufnahmen unterlassen, oder einer der Gründe des § 281 Abs 1 Z 5 oder 5a liegt vor. -/
  z3AntraegeBeweiseOderNichtigkeitsgrund : Wertung := .offen
  /-- Z 4: Rechtliches Gehör kann nicht gewährt werden, weil die Bewilligung einer Anordnung begehrt wird, deren Erfolg voraussetzt, dass sie dem Gegner vorher nicht bekannt wird. -/
  z4GehoerNichtGewaehrbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ob mindestens ein Grund des Abs 2a vorliegt (Kleene-Oder). -/
def Aufhebungsgruende.einerLiegtVor (g : Aufhebungsgruende) : Wertung :=
  Wertung.oder (Wertung.oder g.z1ZustaendigkeitBesetzungOderAusschluss g.z2UnzustaendigkeitZuUnrechtAusgesprochen)
    (Wertung.oder g.z3AntraegeBeweiseOderNichtigkeitsgrund g.z4GehoerNichtGewaehrbar)

/-- § 89 Abs 2a (Satz 1, Z 1 bis 4) und Abs 2b Satz 1: Das Rechtsmittelgericht „kann“ den Beschluss aufheben und an das Erstgericht verweisen, wenn einer der vier Gründe vorliegt (`besteht`, eine Befugnis,
    keine Pflicht); liegt keiner vor, sagt Abs 2a nichts (`nichtGeregelt`). Bei Beschwerden gegen die Bewilligung der Festnahme und gegen die Verhängung oder Fortsetzung der Untersuchungshaft hat das Rechtsmittelgericht
    „stets in der Sache zu entscheiden“; die Aufhebung ist dort `ausgeschlossen`.
    * @key p89/abs2a/satz1
    * @key p89/abs2a/z1
    * @key p89/abs2a/z2
    * @key p89/abs2a/z3
    * @key p89/abs2a/z4 -/
def aufhebungMoeglich (festnahmeOderUntersuchungshaft : Bool) (g : Aufhebungsgruende) : Ausgang :=
  if festnahmeOderUntersuchungshaft then .ausgeschlossen else vonWertungHinreichend g.einerLiegtVor

/-- § 89 Abs 2b Satz 1 und 2: Bei der Beschwerde gegen die Bewilligung der Festnahme und gegen die Verhängung oder Fortsetzung der Untersuchungshaft hat das Rechtsmittelgericht stets in der Sache zu
    entscheiden und dabei auch Umstände zu berücksichtigen, die nach dem bekämpften Beschluss eingetreten oder bekannt geworden sind; „Gleiches gilt“, wenn es keinen Anlass findet, nach Abs 2a vorzugehen. Das
    Ergebnis ist die Pflicht, in der Sache zu entscheiden: bei Festnahme und Untersuchungshaft `besteht`; sonst nur, wenn kein Grund des Abs 2a vorliegt (kein Anlass); liegt einer vor, hat das Gericht die Wahl
    (`nichtGeregelt`, Ermessen: „kann“, „keinen Anlass findet“).
    * @key p89/abs2b/satz1
    * @key p89/abs2b/satz2 -/
def inDerSacheZuEntscheiden (festnahmeOderUntersuchungshaft : Bool) (g : Aufhebungsgruende) : Ausgang :=
  if festnahmeOderUntersuchungshaft then .besteht
  else match g.einerLiegtVor with
    | .nein => .besteht
    | .ja => .nichtGeregelt
    | .offen => .offen

/-- Alle vier Gründe des Abs 2a liegen nicht vor (Beispieldaten). -/
def keineGruende : Aufhebungsgruende :=
  { z1ZustaendigkeitBesetzungOderAusschluss := .nein, z2UnzustaendigkeitZuUnrechtAusgesprochen := .nein, z3AntraegeBeweiseOderNichtigkeitsgrund := .nein, z4GehoerNichtGewaehrbar := .nein }

/-- Beispiele zu Abs 2a und 2b: Ein Grund der Z 1 bis 4 gibt die Befugnis zur Aufhebung; bei Festnahme und Untersuchungshaft nie; ohne Grund (alle `nein`) ist in der Sache zu entscheiden; mit Grund
    hat das Gericht die Wahl; sind die Gründe offen, bleibt es offen, ein feststehender Grund schlägt ein offenes Merkmal. -/
theorem beschluss_aufhebung_beispiele :
    aufhebungMoeglich false { z1ZustaendigkeitBesetzungOderAusschluss := .ja } = .besteht ∧
    aufhebungMoeglich false { z2UnzustaendigkeitZuUnrechtAusgesprochen := .ja } = .besteht ∧
    aufhebungMoeglich false { z3AntraegeBeweiseOderNichtigkeitsgrund := .ja } = .besteht ∧
    aufhebungMoeglich false { z4GehoerNichtGewaehrbar := .ja } = .besteht ∧
    aufhebungMoeglich true { z1ZustaendigkeitBesetzungOderAusschluss := .ja } = .ausgeschlossen ∧
    aufhebungMoeglich false keineGruende = .nichtGeregelt ∧
    aufhebungMoeglich false {} = .offen ∧
    inDerSacheZuEntscheiden true { z1ZustaendigkeitBesetzungOderAusschluss := .ja } = .besteht ∧
    inDerSacheZuEntscheiden false keineGruende = .besteht ∧
    inDerSacheZuEntscheiden false { z3AntraegeBeweiseOderNichtigkeitsgrund := .ja } = .nichtGeregelt ∧
    inDerSacheZuEntscheiden false {} = .offen := by
  decide

/-- § 89 Abs 2b Satz 3: An die geltend gemachten Beschwerdepunkte ist das Rechtsmittelgericht nicht gebunden; zum Nachteil des Beschuldigten darf es jedoch niemals Beschlüsse ändern, gegen die nicht
    Beschwerde erhoben wurde. Ein angefochtener Beschluss kann über die Beschwerdepunkte hinaus geändert werden (`besteht`); ein nicht angefochtener nicht zum Nachteil des Beschuldigten
    (`ausgeschlossen`); zu seinen Gunsten sagt der Satz nichts (`nichtGeregelt`).
    * @key p89/abs2b/satz3 -/
def aenderungUeberDieBeschwerdepunkteHinaus (beschlussAngefochten : Bool) (zumNachteilDesBeschuldigten : Wertung) : Ausgang :=
  if beschlussAngefochten then .besteht
  else match zumNachteilDesBeschuldigten with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Beispiele zu Abs 2b Satz 3. -/
theorem beschluss_aenderung_beispiele :
    aenderungUeberDieBeschwerdepunkteHinaus true .ja = .besteht ∧ aenderungUeberDieBeschwerdepunkteHinaus false .ja = .ausgeschlossen ∧
    aenderungUeberDieBeschwerdepunkteHinaus false .nein = .nichtGeregelt ∧ aenderungUeberDieBeschwerdepunkteHinaus false .offen = .offen := by
  decide

/-- § 89 Abs 3: Entscheidet das Oberlandesgericht, dass die Untersuchungshaft aufzuheben sei, und treffen die dafür maßgebenden Umstände auch bei einem Mitbeschuldigten zu, der keine Beschwerde erhoben
    hat, so hat es so vorzugehen, als ob eine solche Beschwerde vorläge (Pflicht, `besteht`); fehlt eine dieser Voraussetzungen, sagt Abs 3 nichts (`nichtGeregelt`).
    * @key p89/abs3 -/
def mitbeschuldigterWieBeschwerdefuehrer (oberlandesgerichtHebtAuf : Bool) (umstaendeTreffenAuchMitbeschuldigtenZu : Wertung) (mitbeschuldigterHatBeschwerdeErhoben : Bool) : Ausgang :=
  if oberlandesgerichtHebtAuf && !mitbeschuldigterHatBeschwerdeErhoben then vonWertungHinreichend umstaendeTreffenAuchMitbeschuldigtenZu else .nichtGeregelt

/-- Beispiele zu Abs 3. -/
theorem mitbeschuldigter_beispiele :
    mitbeschuldigterWieBeschwerdefuehrer true .ja false = .besteht ∧ mitbeschuldigterWieBeschwerdefuehrer true .nein false = .nichtGeregelt ∧
    mitbeschuldigterWieBeschwerdefuehrer true .offen false = .offen ∧ mitbeschuldigterWieBeschwerdefuehrer true .ja true = .nichtGeregelt ∧
    mitbeschuldigterWieBeschwerdefuehrer false .ja false = .nichtGeregelt := by
  decide

/-- § 89 Abs 4: Wird einer Beschwerde wegen Unzulässigkeit einer im 5. und 6. Abschnitt des 8. Hauptstückes (§§ 134 bis 143) geregelten Ermittlungsmaßnahme gemäß Abs 2b Folge gegeben, so ist zugleich anzuordnen,
    dass alle durch diese Ermittlungsmaßnahme gewonnenen Ergebnisse zu vernichten sind (Pflicht); für Maßnahmen außerhalb der §§ 134 bis 143 sagt Abs 4 nichts (`nichtGeregelt`).
    * @key p89/abs4/satz1
    * @key p89/abs4/satz2 -/
def vernichtungAnzuordnen (beschwerdeWegenUnzulaessigkeitStattgegeben : Bool) (paragraphDerMassnahme : Nat) : Ausgang :=
  if beschwerdeWegenUnzulaessigkeitStattgegeben && 134 ≤ paragraphDerMassnahme && paragraphDerMassnahme ≤ 143 then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 4: Grenzen § 134 und § 143 gehören dazu, § 133 und § 144 nicht; ohne Stattgabe keine Anordnung. -/
theorem ermittlungsergebnis_vernichtung_beispiele :
    vernichtungAnzuordnen true 134 = .besteht ∧ vernichtungAnzuordnen true 143 = .besteht ∧ vernichtungAnzuordnen true 138 = .besteht ∧
    vernichtungAnzuordnen true 133 = .nichtGeregelt ∧ vernichtungAnzuordnen true 144 = .nichtGeregelt ∧ vernichtungAnzuordnen false 138 = .nichtGeregelt := by
  decide

/-- § 89 Abs 5 Satz 1 mit RS0123977: Das Rechtsmittelgericht kann vom Erstgericht und von der Staatsanwaltschaft weitere Aufklärungen verlangen (Befugnis). Hat es Aufklärungen verlangt oder tatsächliche Erhebungen
    durchgeführt, hat es den Beteiligten des Beschwerdeverfahrens vor der endgültigen Entscheidung Gelegenheit zur Stellungnahme zum Ergebnis zu geben (rechtliches Gehör, § 6 Abs 2); das steht nicht im
    Gesetzestext, sondern im Rechtssatz (`besteht`); ohne Aufklärung oder Erhebungen sagt er nichts (`nichtGeregelt`).
    * @key p89/abs5/satz1 -/
def gehoerZumErgebnis (aufklaerungenVerlangtOderErhebungenDurchgefuehrt : Bool) : Ausgang :=
  if aufklaerungenVerlangtOderErhebungenDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 89 Abs 5 Satz 2: Vor seiner Entscheidung hat das Rechtsmittelgericht dem Gegner der Beschwerde Gelegenheit zur Äußerung binnen sieben Tagen einzuräumen, es sei denn, dass ein Fall des Abs 2a Z 4 vorliegt.
    `besteht`, wenn Z 4 nicht vorliegt, `ausgeschlossen` bei Z 4 (die Gelegenheit entfällt).
    * @key p89/abs5/satz2 -/
def aeusserungGelegenheit (z4Liegt : Wertung) : Ausgang := vonWertungAusloesend (Wertung.nicht z4Liegt)

/-- Das Ende der Äußerungsfrist von sieben Tagen (`Fristberechnung84.fristende`), wenn die Gelegenheit am Tag `beginn` eingeräumt wird. -/
def aeusserungsfristEnde (k : Fristkalender) (beginn : Tag) : Tag := fristende k beginn 7

/-- § 89 Abs 5 Satz 3: „§ 24 zweiter Satz ist anzuwenden“: Die Zustellung der Stellungnahme der Staatsanwaltschaft an den Gegner der Beschwerde kann unterbleiben, wenn sie nur zu seinen Gunsten Stellung nimmt
    (`Staatsanwaltschaft.stellungnahmeZustellung`).
    * @key p89/abs5/satz3 -/
def stellungnahmeZuzustellen (nurZuGunstenDesGegners : Bool) : Staatsanwaltschaft.Zustellung :=
  Staatsanwaltschaft.stellungnahmeZustellung nurZuGunstenDesGegners

/-- Beispiele zu Abs 5: Die Äußerungsgelegenheit entfällt nur bei Z 4; sieben Tage ab Montag, dem 14. Dezember 2026, enden am Montag, dem 21. Dezember 2026; ab Mittwoch, dem 16. Dezember 2026, am Mittwoch, dem
    23. Dezember 2026; ab Freitag, dem 18. Dezember 2026, am Freitag, dem 25. Dezember 2026 (Feiertag) und rücken über Samstag, Sonntag und den Stephanstag auf Montag, den 28. Dezember 2026. -/
theorem beschwerde_abs5_beispiele :
    gehoerZumErgebnis true = .besteht ∧ gehoerZumErgebnis false = .nichtGeregelt ∧
    aeusserungGelegenheit .nein = .besteht ∧ aeusserungGelegenheit .ja = .ausgeschlossen ∧ aeusserungGelegenheit .offen = .offen ∧
    aeusserungsfristEnde (argKalender .offen) (tagNr 2026 12 14) = tagNr 2026 12 21 ∧
    aeusserungsfristEnde (argKalender .offen) (tagNr 2026 12 16) = tagNr 2026 12 23 ∧
    aeusserungsfristEnde (argKalender .offen) (tagNr 2026 12 18) = tagNr 2026 12 28 ∧
    stellungnahmeZuzustellen true = .kannUnterbleiben ∧ stellungnahmeZuzustellen false = .geboten := by
  decide +kernel

/-- § 89 Abs 6: Gegen die Entscheidung des Rechtsmittelgerichts steht ein weiterer Rechtszug nicht zu: Entscheidet das Rechtsmittelgericht, ist ein weiteres Rechtsmittel `ausgeschlossen`; für andere
    Entscheidungen sagt Abs 6 nichts (`nichtGeregelt`; RS0124618 und RS0107396 nennen Ausnahmen nicht, sie bestätigen den Satz).
    * @key p89/abs6 -/
def weitererRechtszug (entscheidungDesRechtsmittelgerichts : Bool) : Ausgang :=
  if entscheidungDesRechtsmittelgerichts then .ausgeschlossen else .nichtGeregelt

/-- Brücke zu `Rechtsmittelgerichte.beschwerdeZulaessig` (§ 34, RS0124936): Gegen einen Beschluss, den das Oberlandesgericht als Rechtsmittelgericht fasst, ist keine Beschwerde an den Obersten Gerichtshof
    zulässig, es sei denn, das Gesetz ordnet es ausdrücklich an; Abs 6 ist die allgemeine Regel dazu. -/
theorem bruecke_weiterer_rechtszug :
    weitererRechtszug true = .ausgeschlossen ∧ weitererRechtszug false = .nichtGeregelt ∧
    Rechtsmittelgerichte.beschwerdeZulaessig .oberlandesgericht true .obersterGerichtshof false = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.Beschluesse
