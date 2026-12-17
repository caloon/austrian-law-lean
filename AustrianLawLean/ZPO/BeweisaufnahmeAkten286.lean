import AustrianLawLean.ZPO.BeweisaufnahmeRichter282
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Akten der Beweisaufnahme, Fragerecht und schonende Vernehmung (§§ 286 bis 289b ZPO)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 286 (`NOR40243660`), § 287 (`NOR12020423`), § 288 (`NOR12020424`), § 289 (`NOR12020425`), § 289a (`NOR40105205`), § 289b (`NOR40105206`).

Zitate:
* **§ 286 ZPO:**
  * § 286 Abs 1 Satz 1: „Der Vorsitzende hat die von dem beauftragten oder ersuchten Richter vorgelegten Protokolle und sonstigen Acten über die Beweisaufnahme zu prüfen und, falls er Mängel wahrnimmt, die erforderlichen Verbesserungen oder Vervollständigungen zu veranlassen.“
  * § 286 Abs 1 Satz 2: „Die Beweisaufnahme-Acten sind sodann unter gleichzeitiger Verständigung der Parteien bis zur nächsten, zur mündlichen Verhandlung bestimmten Tagsatzung der Einsichtnahme der Parteien offen zu halten.“
  * § 286 Abs 1a: „Wenn die Parteien bei der durch einen beauftragten oder ersuchten Richter oder einer außerhalb einer Verhandlung vorgenommenen Amtshandlung nicht anwesend waren, ist ihnen, sofern nicht die Bestimmungen des § 193 Abs. 3 zur Anwendung kommen, vor der Entscheidung Gelegenheit zu geben, sich in mündlicher Verhandlung zu den Ergebnissen dieser Amtshandlung zu äußern.“
  * § 286 Abs 2 Satz 1: „Über den in der Zwischenzeit von einer Partei gestellten Antrag, einzelne Mängel der Beweisaufnahme zu beheben oder diese Beweisaufnahme zu ergänzen, hat der Vorsitzende zu entscheiden.“
  * § 286 Abs 2 Satz 2: „Die hiedurch etwa nothwendig werdenden Verfügungen sind gleichfalls vom Vorsitzenden ohne Aufschub zu erlassen.“
  * § 286 Abs 2 Satz 3: „Der Antrag kann auch mündlich angebracht werden.“
  * § 286 Abs 3 Satz 1: „Ergibt sich erst bei der mündlichen Verhandlung die Nothwendigkeit einer Ergänzung oder Wiederholung der Beweisaufnahme, so hat das Gericht die der Sachlage entsprechenden Anordnungen zu treffen.“
  * § 286 Abs 3 Satz 2: „Dasselbe kann auch anordnen, dass die Ergänzung oder Wiederholung der Beweisaufnahme in der mündlichen Verhandlung selbst stattfinde.“
* **§ 287 ZPO:**
  * § 287 Abs 1: „Das Ergebnis einer nicht vor dem erkennenden Gerichte erfolgten Beweisaufnahme hat der Vorsitzende auf Grund der diese Beweisaufnahme betreffenden Protokolle und sonstigen Acten bei der mündlichen Verhandlung zu geeigneter Zeit darzulegen.“
  * § 287 Abs 2: „Wenn diese Darlegung nach Ansicht einer der Parteien in erheblichen Punkten vom Inhalte der Acten abweicht, sind auf ihren Antrag die Beweisaufnahme-Protokolle und die sonstigen die Beweisaufnahme betreffenden Acten dem vollen Inhalte nach vorzulesen.“
  * § 287 Abs 3: „Den Parteien bleibt es unbenommen, schon vor dieser Darlegung des Vorsitzenden in ihren Vorträgen auf den Inhalt der Beweisaufnahme-Acten Bezug zu nehmen.“
* **§ 288 ZPO:**
  * § 288 Abs 1 Satz 1: „Für die zum Zwecke einer Beweisaufnahme erforderlichen Ladungen und für alle anderen zur Beweisaufnahme erforderlichen Vorkehrungen hat, falls die Beweisaufnahme vor dem erkennenden Gerichte stattfindet, der Vorsitzende des Senates, außerdem aber der Richter, welchem die Beweisaufnahme obliegt, von amtswegen Sorge zu tragen.“
  * § 288 Abs 1 Satz 2: „Letzterer hat auch die Tagsatzung für die Beweisaufnahme von amtswegen anzuberaumen.“
  * § 288 Abs 2: „Die Parteien können die von ihnen benannten Zeugen oder die Personen, welche sie dem Gerichte bei der Verhandlung als Zeugen namhaft machen oder als Sachverständige in Vorschlag bringen wollen, auch ohne vorherige gerichtliche Vorladung zur Verhandlung vor dem erkennenden Gerichte mitbringen.“
* **§ 289 ZPO:**
  * § 289 Abs 1 Satz 1: „Die Parteien können bei der Beweisaufnahme zugegen sein; sie können an die Zeugen und Sachverständigen diejenigen Fragen durch den Vorsitzenden oder den die Beweisaufnahme leitenden Richter stellen lassen oder mit deren Zustimmung selbst stellen, welche sie zur Aufklärung oder Vervollständigung der Aussage, sowie zur Aufklärung des Streitverhältnisses oder der für die Beweiskraft der Aussagen wesentlichen Verhältnisse für dienlich erachten.“
  * § 289 Abs 1 Satz 2: „Fragen, welche dem Richter unangemessen erscheinen, hat er zurückzuweisen.“
  * § 289 Abs 2 Satz 1: „Mit der Beweisaufnahme ist, soweit dies nach Lage der Sache geschehen kann, vorzugehen, wenn auch keine der verständigten Parteien erschienen ist.“
  * § 289 Abs 2 Satz 2: „Es kann jedoch vom erkennenden Gerichte, oder, so lange die Beweisaufnahme noch nicht beendet ist, auch von dem beauftragten oder ersuchten Richter eine Ergänzung der Beweisaufnahme zugelassen werden, wenn die Partei glaubhaft macht, dass ihr durch ein unvorhergesehenes Ereignis verursachtes Nichterscheinen eine wesentliche Unvollständigkeit der Beweisaufnahme zur Folge hatte und wenn zugleich die Ergänzung der Beweisaufnahme ohne erhebliche Verzögerung des Rechtsstreites stattfinden kann.“
* **§ 289a ZPO:**
  * § 289a Abs 1 Satz 1: „Steht der Gegenstand des Zivilprozesses in sachlichem Zusammenhang mit einem Strafverfahren, so ist bei der Vernehmung einer Person, die in diesem Strafverfahren Opfer im Sinn des § 65 Z 1 lit. a StPO ist, auf deren Antrag die Teilnahme der Parteien des Verfahrens und ihrer Vertreter an der Vernehmung derart zu beschränken, dass diese die Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung mitverfolgen und ihr Fragerecht ausüben können, ohne bei der Befragung anwesend zu sein.“
  * § 289a Abs 1 Satz 2: „Ist das Opfer ein unmündiger Minderjähriger, so ist ein geeigneter Sachverständiger mit der Befragung zum Gegenstand des Strafverfahrens zu beauftragen.“
  * § 289a Abs 2: „Das Gericht kann auf Antrag eine Person auf die in Abs. 1 beschriebene Art und Weise vernehmen, wenn der zu vernehmenden Person eine Aussage in Anbetracht des Beweisthemas und der persönlichen Betroffenheit in Anwesenheit der Parteien des Verfahrens und ihrer Vertreter nicht zumutbar ist.“
  * § 289a Abs 3: „Gegen Entscheidungen nach Abs. 1 und 2 ist kein Rechtsmittel zulässig.“
* **§ 289b ZPO:**
  * § 289b Abs 1: „Ist die zu vernehmende Person minderjährig, so kann das Gericht auf Antrag oder von Amts wegen von ihrer Vernehmung zur Gänze oder zu einzelnen Themenbereichen absehen, wenn durch die Vernehmung das Wohl der minderjährigen Person unter Berücksichtigung ihrer geistigen Reife, des Gegenstands der Vernehmung und ihres Naheverhältnisses zu den Prozessparteien gefährdet würde.“
  * § 289b Abs 2: „Das Gericht kann auf Antrag oder von Amts wegen die Vernehmung auf die in § 289a Abs. 1 beschriebene Art und Weise, allenfalls auch durch einen geeigneten Sachverständigen, vornehmen lassen, wenn das Wohl der minderjährigen Person zwar nicht durch die Vernehmung an sich, jedoch unter Berücksichtigung ihrer geistigen Reife, des Gegenstands der Vernehmung und ihres Naheverhältnisses zu den Prozessparteien durch die Vernehmung in Anwesenheit der Parteien oder ihrer Vertreter gefährdet würde.“
  * § 289b Abs 3: „Der Vernehmung der minderjährigen Person ist, soweit es in ihrem Interesse zweckmäßig ist, eine Person ihres Vertrauens beizuziehen.“
  * § 289b Abs 4 Satz 1: „Gegen die Entscheidung nach Abs. 1 ist ein abgesondertes Rechtsmittel nicht zulässig.“
  * § 289b Abs 4 Satz 2: „Gegen die Entscheidung nach Abs. 2 ist kein Rechtsmittel zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Beweisaufnahme vor einem beauftragten oder ersuchten Richter und ihre Befristung stehen in `BeweisaufnahmeRichter282` und `Beweisaufnahme276`, der Schluss der Verhandlung nach § 193 in `VerhandlungsSchluss193`, die Beweisregeln in `Beweisregeln266`.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 286 (0 Treffer), § 287 (0), § 288 (1), § 289 (3), § 289a (0), § 289b (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der Abfrage „ZPO §…“ nichts verzeichnet ist. Rechtssätze im Wortlaut:
* § 289, Oberlandesgericht (OLG0819) **RI0100196** (`ECLI:AT:OLG0819:2023:RI0100196`, 13Ra30/23v; 23Rs4/24w; 2024-02-27): »Hat es eine rechtsanwaltlich vertretene Partei unterlassen, im Zuge einer Parteieneinvernahme der Gegenpartei an diese in einer ganz bestimmten, nun in der Berufung aufgeworfenen Richtung weitergehende Detailfragen zu stellen« … »kann das Unterbleiben weiterer Klarstellungen weder als Verfahrensmangel noch als Mangel des Beweisverfahrens erfolgreich geltend gemacht werden.« Einordnung: Entscheidung eines Gerichts zweiter Instanz zur Parteieneinvernahme (§§ 380 Abs 1, 341 Abs 1, 289 Abs 1); modelliert nur für diesen Fall in `unterlasseneFrageAlsMangel` als Lesart (Eingabe `rechtssatzTraegt`, Voreinstellung offen, wie RW0000865 in `BeweisaufnahmeAusland290`), für andere Befragte nicht angewandt (Analogie).
* § 289, OGH **RS0040376** (`ECLI:AT:OGH0002:1971:RS0040376`, 1Ob85/71; 2018-06-11): »Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu« Einordnung: Das Fragerecht gilt bei einem Sachverständigen auch, wenn das Gutachten schriftlich erstattet wird; modelliert in `fragerecht` (`Befragter.sachverstaendigerSchriftlich`, Satz `fragerecht_sachverstaendiger_gleich`). Der Rechtssatz stützt sich zusätzlich auf § 357 Satz 2 ZPO, der nicht zu diesem Paket gehört; nicht modelliert.
* § 289, OGH **RS0040374** (`ECLI:AT:OGH0002:1988:RS0040374`, 7Ob686/88; 1988-12-15): »"Unangemessen" kann eine Frage nicht nur mit Rücksicht auf ihre Form sondern auch wegen ihres Inhalts sein.« Einordnung: Auch der Inhalt kann eine Frage unangemessen machen; modelliert in `frageZurueckzuweisen` (Satz `unangemessen_nach_inhalt`).
* § 288, OGH **RS0011598** (`ECLI:AT:OGH0002:1993:RS0011598`, 5Ob97/93; 2019-01-29): »Stecken hinter dem Feststellungsprozess bedingte oder künftige Leistungsansprüche, so können provisorische Sicherungsmaßnahmen zumindest dann ausnahmsweise im Zusammenhang mit einem Feststellungsverfahren angeordnet werden.« Gelesen, nicht verwertet: Der Rechtssatz handelt von provisorischen Sicherungsmaßnahmen im Feststellungsverfahren und nicht von Ladungen oder Vorkehrungen zur Beweisaufnahme. Warum das RIS ihn unter dieser Abfrage führt, sagt er nicht; nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die Parteien … nicht anwesend waren‘ (§ 286 Abs 1a):** Der Wortlaut sagt nicht, ob die Gelegenheit zur Äußerung nur zu geben ist, wenn alle Parteien abwesend waren, oder auch, wenn nur einzelne fehlten. Das Modell entscheidet das nicht: Fehlen alle Parteien, besteht die Pflicht auf jede Lesart; fehlen nur einzelne, folgt der Ausgang der Lesart (Eingabe `einzelneAbwesendeGenuegen`, Voreinstellung offen).
* **‚Falls die Beweisaufnahme vor dem erkennenden Gerichte stattfindet‘ (§ 288 Abs 1 Satz 1):** Der Bedingungssatz steht vor dem Vorsitzenden, und das „außerdem aber“ nennt den Richter, welchem die Beweisaufnahme obliegt. Ob die Bedingung auch für diesen Richter gilt, sagt der Wortlaut nicht. Das Modell führt die Lesart als Eingabe (`bedingungGiltAuchFuerRichter`, Voreinstellung offen); findet die Beweisaufnahme vor dem erkennenden Gericht statt, trifft die Sorgepflicht beide auf jede Lesart.
* **Antrag bei unmündigem Opfer (§ 289a Abs 1 Satz 2):** Satz 1 knüpft die Beschränkung der Teilnahme an einen Antrag des Opfers, Satz 2 ordnet bei einem unmündigen Minderjährigen die Beauftragung eines Sachverständigen an, ohne einen Antrag zu nennen. Ob Satz 2 den Antrag aus Satz 1 voraussetzt, sagt der Wortlaut nicht; Eingabe `antragNoetig`, Voreinstellung offen.
* **‚Kein Rechtsmittel‘ gegen Entscheidungen nach § 289a Abs 1 und 2, § 289b Abs 2:** Der Wortlaut schließt „kein Rechtsmittel“ aus; § 289b Abs 4 Satz 1 sagt für Abs 1 dagegen nur „ein abgesondertes Rechtsmittel“. Ob „kein Rechtsmittel“ auch die Rüge im Rechtsmittel gegen die Hauptsache (Mängelrüge) ausschließt, sagt der Wortlaut nicht; Eingabe `schliesstHauptsachenrechtsmittelAus`, Voreinstellung offen. Für das abgesonderte Rechtsmittel ist der Ausschluss ausdrücklich; für Abs 1 des § 289b regelt der Text die Rüge im Hauptsachenrechtsmittel nicht (`nichtGeregelt`, kein Umkehrschluss).
* **Selbst Fragen ohne Zustimmung (§ 289 Abs 1 Satz 1):** Der Satz gibt das Fragerecht durch den Vorsitzenden oder den leitenden Richter und, mit Zustimmung, das eigene Fragen. Was ohne Zustimmung gilt, sagt er nicht; das Modell gibt dort `nichtGeregelt` und folgert kein Verbot.
* **Beendigung der Beweisaufnahme (§ 289 Abs 2 Satz 2):** Der beauftragte oder ersuchte Richter wird nur „so lange die Beweisaufnahme noch nicht beendet ist“ genannt. Nach der Beendigung nennt der Satz ihn nicht; das Modell gibt `nichtGeregelt` (die Befugnis weist ihm der Satz dann nicht zu), nicht `ausgeschlossen`.

## Befunde

* **Prüfung und Einsicht in die Akten (`akten_pruefen_beispiele`, `verbesserung_beispiele`, `offenhaltung_beispiele`):** Der Vorsitzende prüft die vom beauftragten oder ersuchten Richter vorgelegten Akten; nimmt er Mängel wahr, veranlasst er Verbesserungen. Die Akten sind danach unter gleichzeitiger Verständigung der Parteien bis zur nächsten Verhandlungstagsatzung offen zu halten.
* **Äußerung zu Amtshandlungen in Abwesenheit (`aeusserung_beispiele`, `aeusserung_lesarten`, `aeusserung_alle_abwesend_lesartunabhaengig`):** Waren die Parteien abwesend, ist ihnen vor der Entscheidung Gelegenheit zur Äußerung zu geben, außer § 193 Abs 3 kommt zur Anwendung; für einzelne abwesende Parteien hängt es von der Lesart ab.
* **Anträge in der Zwischenzeit (`antrag_beispiele`, `verfuegung_beispiele`, `antragsform_beispiele`, `nachtraeglich_beispiele`):** Über Anträge, Mängel zu beheben oder zu ergänzen, entscheidet der Vorsitzende (nicht der Senat), Verfügungen ohne Aufschub; der Antrag kann mündlich gestellt werden. Zeigt sich die Notwendigkeit erst in der Verhandlung, trifft das Gericht die Anordnungen und kann die Beweisaufnahme in der Verhandlung selbst anordnen.
* **Darlegung des Ergebnisses (`darlegung_beispiele`, `vorlesen_beispiele`, `bezugnahme_beispiele`):** Der Vorsitzende legt das Ergebnis einer Beweisaufnahme außerhalb des erkennenden Gerichts in der Verhandlung zu geeigneter Zeit dar; weicht die Darlegung nach Ansicht einer Partei in erheblichen Punkten ab, wird auf Antrag der ganze Inhalt vorgelesen. Die Ansicht der Partei genügt, es kommt nicht darauf an, ob sie zutrifft (`vorlesen_beispiele`).
* **Vorkehrungen und Fragerecht (`vorkehrungen_beispiele`, `vorkehrungen_lesarten`, `tagsatzung_beispiele`, `mitbringen_beispiele`, `anwesenheit_beispiele`, `fragerecht_beispiele`, `fragerecht_sachverstaendiger_gleich`, `zurueckweisung_beispiele`, `unangemessen_nach_inhalt`):** Ladungen und Vorkehrungen besorgt von Amts wegen der Vorsitzende, die Tagsatzung der Richter, welchem die Beweisaufnahme obliegt; Parteien dürfen Zeugen und Sachverständige mitbringen. Das Fragerecht besteht gegenüber Zeugen und Sachverständigen, bei Sachverständigen auch beim schriftlichen Gutachten; unangemessene Fragen sind zurückzuweisen, auch wegen ihres Inhalts.
* **Ausbleiben der Parteien (`ausbleiben_beispiele`, `ergaenzung_beispiele`, `ergaenzung_richter_nach_ende`):** Die Beweisaufnahme geht weiter, soweit es nach Lage der Sache möglich ist; eine Ergänzung wird nur zugelassen, wenn alle genannten Voraussetzungen erfüllt sind, und der beauftragte Richter kann sie nur bis zur Beendigung zulassen.
* **Schonende Vernehmung (`opfer_beispiele`, `sachverstaendiger_beispiele`, `sachverstaendiger_lesarten`, `abs2_289a_beispiele`, `absehen_beispiele`, `abs2_289b_beispiele`, `abs1_und_abs2_schliessen_einander_aus`, `vertrauensperson_beispiele`, `rechtsmittel_289a_beispiele`, `rechtsmittel_289a_lesarten`, `rechtsmittel_289b_beispiele`):** Ein Opfer in einem zusammenhängenden Strafverfahren wird auf Antrag per Bild- und Tonübertragung vernommen, bei einem unmündigen Opfer durch einen Sachverständigen; bei einem Minderjährigen kann das Gericht von der Vernehmung absehen (Gefährdung durch die Vernehmung) oder die Übertragung wählen (Gefährdung nur durch die Anwesenheit der Parteien), beides schließt einander aus.

**Annahmen:**

* Ausgang wie in `BeweisaufnahmeRichter282`: `besteht` (Pflicht erfüllt, Befugnis besteht), `ausgeschlossen`, `nichtGeregelt` (kein Umkehrschluss), `offen`. Bei einer Pflicht, die nur „soweit“ besteht (§ 289 Abs 2 Satz 1, § 289b Abs 3), heißt „Voraussetzung fehlt“ `nichtGeregelt` (keine Pflicht, aber auch kein Verbot); bei einer Befugnis, die nur „wenn“ besteht, heißt es `ausgeschlossen` (die Befugnis besteht nicht).
* Unbestimmte Begriffe („zu geeigneter Zeit“, „ohne Aufschub“, „nach Lage der Sache“, „unvorhergesehenes Ereignis“, „wesentliche Unvollständigkeit“, „ohne erhebliche Verzögerung“, „sachlicher Zusammenhang“, „nicht zumutbar“, „Wohl gefährdet“, „in ihrem Interesse zweckmäßig“, „unangemessen“) sind Wertungen als Eingaben, je Merkmal eine, mit Voreinstellung offen.
* Das Alter der zu vernehmenden Person steht in vollendeten Lebensjahren (wie `ABGB.Geschaeftsfaehigkeit`): minderjährig unter 18, unmündig unter 14.
* Ob eine Person Opfer im Sinn des § 65 Z 1 lit. a StPO ist, ist eine Tatsache aus dem Strafverfahren und Eingabe; die StPO gehört nicht zu diesem Paket.

## Nicht modelliert

Keine Stelle des Pakets bleibt unmodelliert: Alle Absätze und Sätze der §§ 286 bis 289b tragen einen `@key`. Nicht abgebildet sind nur Einzelheiten innerhalb der Sätze: ob von der Vernehmung „zur Gänze oder zu einzelnen Themenbereichen“ abgesehen wird (§ 289b Abs 1, beides ist dieselbe Befugnis), der Inhalt der Anordnungen nach § 286 Abs 3 und das Verfahren zum Vorlesen.

## Mutationstest

`tools/mutiere.py` (Stand nach den Review-Fixes, `-j 2`): 81 Mutanten, 78 gültig, 71 getötet, 7 überlebt, 3 ungültig. Alle überlebenden Mutanten dieser Art vertauschen die Operanden von `Wertung.und` oder `Wertung.oder`, die vertauschbar sind (Sätze `wertung_und_komm` und `wertung_oder_komm` in `BeweisaufnahmeAkten286`); sie sind gleichwertig und daher nicht zu brechen. Sätze ohne brechenden Mutanten (5 von 37, ohne die beiden Kommutativitätssätze): `aeusserung_alle_abwesend_lesartunabhaengig`, `antragsform_beispiele`, `tagsatzung_beispiele`, `fragerecht_sachverstaendiger_gleich`, `rechtsmittel_289b_beispiele`. Ohne gültigen Mutanten des Werkzeugs: `lesartAusschluss`, `antragsformZulaessig`, `tagsatzungAnzuberaumen`, `rechtsmittelNach289b`. Deshalb von Hand mutiert (je eine Ausgabe oder Zuordnung geändert, das Modul neu übersetzt): `lesartAusschluss` (zwei Ausgaben) bricht `rechtsmittel_289a_lesarten` und `rechtsmittel_289b_beispiele`; `antragsformZulaessig` (beide Ausgaben) bricht `antragsform_beispiele`; `tagsatzungAnzuberaumen` (beide Ausgaben) bricht `tagsatzung_beispiele`; `rechtsmittelNach289b` (drei Änderungen) bricht `rechtsmittel_289b_beispiele`. Zusätzlich von Hand: `.alleAbwesend` in `aeusserungsgelegenheit` von der Lesart abhängig gemacht bricht `aeusserung_alle_abwesend_lesartunabhaengig`, `aeusserung_beispiele` und `aeusserung_lesarten`; `.sachverstaendigerSchriftlich` in `fragerecht` abgesondert bricht `fragerecht_sachverstaendiger_gleich`. Für die Review-Fixes: `unterlasseneFrageAlsMangel` mit der Lesart `nein` als `ausgeschlossen` bricht `unterlassene_frage_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 286, 287, 288, 289, 289a, 289b ZPO, OGH RS0040376, RS0040374, OLG RI0100196 | `aeusserung_lesarten`, `vorkehrungen_lesarten`, `fragerecht_sachverstaendiger_gleich`, `abs1_und_abs2_schliessen_einander_aus`, `rechtsmittel_289a_lesarten`

namespace AustrianLawLean.ZPO.BeweisaufnahmeAkten286

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit (minderjaehrig unmuendig)

/-- Eine Anfechtungsform: das abgesonderte Rechtsmittel gegen die Entscheidung selbst oder die Rüge im Rechtsmittel gegen die Hauptsache (Mängelrüge). -/
inductive Anfechtung where
  /-- Das abgesonderte Rechtsmittel gegen die Entscheidung. -/
  | abgesondert
  /-- Die Rüge im Rechtsmittel gegen die Sachentscheidung. -/
  | mitRechtsmittelGegenHauptsache
  deriving DecidableEq, Repr

/-- Eine Lesart als Ausgang eines Ausschlusses: `ja` heißt, die Lesart schließt aus (`ausgeschlossen`), `nein` heißt, der Text regelt es nicht (`nichtGeregelt`), `offen` bleibt `offen`. -/
def lesartAusschluss : Wertung → Ausgang
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Prüfung der Akten und Einsicht (§ 286 Abs 1) -/

/-- Hat der Vorsitzende die Protokolle und Akten zu prüfen? Ja (`besteht`) für die von einem beauftragten oder ersuchten Richter vorgelegten Protokolle und sonstigen Akten über die Beweisaufnahme; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p286/abs1/satz1 -/
def aktenPruefenNoetig (vorgelegtVonBeauftragtemOderErsuchtemRichter : Bool) : Ausgang :=
  if vorgelegtVonBeauftragtemOderErsuchtemRichter then .besteht else .nichtGeregelt

/-- Sind Verbesserungen oder Vervollständigungen zu veranlassen? Ja (`besteht`), wenn der Vorsitzende bei den vorgelegten Akten Mängel *wahrnimmt*; der Satz knüpft an die Wahrnehmung an, nicht daran, ob objektiv Mängel bestehen. Nimmt er keine wahr, regelt der Satz nichts (`nichtGeregelt`).
    * @key p286/abs1/satz1 -/
def verbesserungVeranlassen (vorgelegtVonBeauftragtemOderErsuchtemRichter maengelWahrgenommen : Bool) : Ausgang :=
  if vorgelegtVonBeauftragtemOderErsuchtemRichter && maengelWahrgenommen then .besteht else .nichtGeregelt

/-- Sind die Akten offen zu halten? Nach der Prüfung (`nachPruefung`; „sodann“) ist die Pflicht erfüllt (`besteht`), wenn die Parteien gleichzeitig verständigt wurden und die Akten bis zur nächsten, zur mündlichen Verhandlung bestimmten Tagsatzung der Einsichtnahme offen gehalten werden; fehlt eines von beiden, ist sie verfehlt (`ausgeschlossen`); vor der Prüfung regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p286/abs1/satz2 -/
def aktenOffenhalten (nachPruefung parteienGleichzeitigVerstaendigt offenBisZurNaechstenVerhandlungstagsatzung : Bool) : Ausgang :=
  if !nachPruefung then .nichtGeregelt
  else if parteienGleichzeitigVerstaendigt && offenBisZurNaechstenVerhandlungstagsatzung then .besteht else .ausgeschlossen

/-! ## Abwesenheit der Parteien (§ 286 Abs 1a) -/

/-- Wie viele Parteien bei der Amtshandlung fehlten. -/
inductive Abwesenheit where
  /-- Alle Parteien waren abwesend. -/
  | alleAbwesend
  /-- Nur einzelne Parteien waren abwesend. -/
  | einzelneAbwesend
  /-- Alle Parteien waren anwesend. -/
  | niemandAbwesend
  deriving DecidableEq, Repr

/-- Ist den Parteien vor der Entscheidung Gelegenheit zu geben, sich in mündlicher Verhandlung zu den Ergebnissen der Amtshandlung zu äußern? Voraussetzung ist eine Amtshandlung durch einen beauftragten oder ersuchten Richter oder außerhalb einer Verhandlung, bei der die Parteien nicht anwesend waren. Kommen die Bestimmungen des § 193 Abs 3 zur Anwendung (siehe `VerhandlungsSchluss193`), regelt Abs 1a nichts (`nichtGeregelt`). Waren alle Parteien abwesend, besteht die Pflicht; waren nur einzelne abwesend, hängt es von der Lesart ab (`einzelneAbwesendeGenuegen`: `ja` `besteht`, `nein` `nichtGeregelt`, `offen` `offen`).
    * @key p286/abs1a -/
def aeusserungsgelegenheit (amtshandlungDurchBeauftragtenOderAusserhalbVerhandlung : Bool) (abwesenheit : Abwesenheit)
    (bestimmungenNach193Abs3Anwendbar : Bool) (einzelneAbwesendeGenuegen : Wertung) : Ausgang :=
  if !amtshandlungDurchBeauftragtenOderAusserhalbVerhandlung || bestimmungenNach193Abs3Anwendbar then .nichtGeregelt
  else match abwesenheit with
    | .alleAbwesend => .besteht
    | .einzelneAbwesend => Ausgang.ausWertung einzelneAbwesendeGenuegen
    | .niemandAbwesend => .nichtGeregelt

/-! ## Anträge und Ergänzung der Beweisaufnahme (§ 286 Abs 2 und 3) -/

/-- Wer über den Antrag entscheidet. -/
inductive Entscheider where
  /-- Der Vorsitzende. -/
  | vorsitzender
  /-- Der Senat. -/
  | senat
  deriving DecidableEq, Repr

/-- Entscheidet der Vorsitzende über den Antrag? Über den in der Zwischenzeit von einer Partei gestellten Antrag, einzelne Mängel der Beweisaufnahme zu beheben oder sie zu ergänzen, entscheidet der Vorsitzende (`besteht`); eine Entscheidung des Senats ist dafür nicht vorgesehen (`ausgeschlossen`); ein anderer Antrag ist nicht Gegenstand des Satzes (`nichtGeregelt`).
    * @key p286/abs2/satz1 -/
def zustaendigFuerAntrag (inDerZwischenzeitGestellt zielMaengelbehebungOderErgaenzung : Bool) (entscheider : Entscheider) : Ausgang :=
  if !(inDerZwischenzeitGestellt && zielMaengelbehebungOderErgaenzung) then .nichtGeregelt
  else match entscheider with
    | .vorsitzender => .besteht
    | .senat => .ausgeschlossen

/-- Ist die Verfügung ohne Aufschub zu erlassen? Die durch die Entscheidung nach Satz 1 etwa notwendig werdenden Verfügungen erlässt der Vorsitzende (sonst `ausgeschlossen`) ohne Aufschub (Wertung `ohneAufschub`: `ja` `besteht`, `nein` `ausgeschlossen`, `offen` `offen`); folgt keine Verfügung aus der Entscheidung, regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p286/abs2/satz2 -/
def verfuegungErlassen (folgtAusEntscheidungNachSatz1 vomVorsitzenden : Bool) (ohneAufschub : Wertung) : Ausgang :=
  if !folgtAusEntscheidungNachSatz1 then .nichtGeregelt
  else if !vomVorsitzenden then .ausgeschlossen
  else befugnis ohneAufschub

/-- Die Form, in der ein Antrag angebracht wird. -/
inductive Antragsform where
  /-- Mündlich. -/
  | muendlich
  /-- Schriftlich. -/
  | schriftlich
  deriving DecidableEq, Repr

/-- Kann der Antrag in dieser Form angebracht werden? Mündlich ausdrücklich ja (`besteht`); zur schriftlichen Form sagt Satz 3 nichts (`nichtGeregelt`), das Wort „auch“ lässt sie unberührt.
    * @key p286/abs2/satz3 -/
def antragsformZulaessig : Antragsform → Ausgang
  | .muendlich => .besteht
  | .schriftlich => .nichtGeregelt

/-- Hat das Gericht die der Sachlage entsprechenden Anordnungen zu treffen? Ergibt sich die Notwendigkeit der Ergänzung oder Wiederholung erst bei der mündlichen Verhandlung: Pflicht erfüllt (`besteht`), wenn die Anordnungen der Sachlage entsprechen (Wertung `derSachlageEntsprechend`: `ja` `besteht`, `nein` `ausgeschlossen`, `offen` `offen`); sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p286/abs3/satz1 -/
def anordnungenNachSachlage (notwendigkeitErstInDerVerhandlung : Bool) (derSachlageEntsprechend : Wertung) : Ausgang :=
  if notwendigkeitErstInDerVerhandlung then befugnis derSachlageEntsprechend else .nichtGeregelt

/-- Kann das Gericht anordnen, dass die Ergänzung oder Wiederholung in der mündlichen Verhandlung selbst stattfindet? Ja (`besteht`) im Fall des Satzes 1 (die Notwendigkeit zeigt sich erst bei der Verhandlung); „Dasselbe“ bezeichnet nach dem Satzbau das Gericht. Sonst `nichtGeregelt`.
    * @key p286/abs3/satz2 -/
def anordnungInDerVerhandlungSelbst (notwendigkeitErstInDerVerhandlung : Bool) : Ausgang :=
  if notwendigkeitErstInDerVerhandlung then .besteht else .nichtGeregelt

/-! ## Darlegung des Ergebnisses (§ 287) -/

/-- Hat der Vorsitzende das Ergebnis darzulegen? Pflicht erfüllt (`besteht`), wenn er es bei einer Beweisaufnahme, die nicht vor dem erkennenden Gericht erfolgt ist, auf Grund der Protokolle und Akten in der mündlichen Verhandlung zu geeigneter Zeit darlegt (Wertung `zuGeeigneterZeit`); geschah es nicht in der Verhandlung, ist sie verfehlt (`ausgeschlossen`); bei einer Beweisaufnahme vor dem erkennenden Gericht regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p287/abs1 -/
def darlegungErfuellt (beweisaufnahmeNichtVorErkennendemGericht inMuendlicherVerhandlung : Bool) (zuGeeigneterZeit : Wertung) : Ausgang :=
  if !beweisaufnahmeNichtVorErkennendemGericht then .nichtGeregelt
  else if !inMuendlicherVerhandlung then .ausgeschlossen
  else befugnis zuGeeigneterZeit

/-- Sind die Protokolle und Akten dem vollen Inhalt nach vorzulesen? Ja (`besteht`), wenn die Darlegung erfolgt ist, sie nach Ansicht einer der Parteien in erheblichen Punkten vom Inhalt der Akten abweicht und diese Partei es beantragt. Der Text stellt auf die *Ansicht* der Partei ab; ob die Abweichung tatsächlich besteht, ist keine Voraussetzung. Sonst `nichtGeregelt`.
    * @key p287/abs2 -/
def vorlesenAufAntrag (darlegungErfolgt parteiMeintAbweichungInErheblichenPunkten antragGestellt : Bool) : Ausgang :=
  if darlegungErfolgt && parteiMeintAbweichungInErheblichenPunkten && antragGestellt then .besteht else .nichtGeregelt

/-- Dürfen die Parteien auf den Inhalt der Beweisaufnahme-Akten Bezug nehmen? Schon vor der Darlegung des Vorsitzenden bleibt es ihnen unbenommen (`besteht`); für die Zeit danach sagt Abs 3 nichts (`nichtGeregelt`).
    * @key p287/abs3 -/
def bezugnahmeUnbenommen (vorDerDarlegung : Bool) : Ausgang :=
  if vorDerDarlegung then .besteht else .nichtGeregelt

/-! ## Vorkehrungen und Tagsatzung (§ 288) -/

/-- Wer für die Vorkehrungen sorgt. -/
inductive Verantwortlicher where
  /-- Der Vorsitzende des Senates. -/
  | vorsitzenderDesSenates
  /-- Der Richter, welchem die Beweisaufnahme obliegt. -/
  | richterDemDieBeweisaufnahmeObliegt
  deriving DecidableEq, Repr

/-- Hat die Person von Amts wegen für die Ladungen und die sonst erforderlichen Vorkehrungen zu sorgen? Findet die Beweisaufnahme vor dem erkennenden Gericht statt, trifft es den Vorsitzenden und außerdem den Richter, welchem sie obliegt (`besteht`). Findet sie anderswo statt, regelt der Satz für den Vorsitzenden nichts (`nichtGeregelt`); für den Richter hängt es von der Lesart ab, ob die Bedingung („falls die Beweisaufnahme vor dem erkennenden Gerichte stattfindet“) auch für ihn gilt (`bedingungGiltAuchFuerRichter`: `ja` `nichtGeregelt`, `nein` `besteht`, `offen` `offen`).
    * @key p288/abs1/satz1 -/
def vorkehrungenVonAmtswegen (v : Verantwortlicher) (beweisaufnahmeVorErkennendemGericht : Bool) (bedingungGiltAuchFuerRichter : Wertung) : Ausgang :=
  if beweisaufnahmeVorErkennendemGericht then .besteht
  else match v with
    | .vorsitzenderDesSenates => .nichtGeregelt
    | .richterDemDieBeweisaufnahmeObliegt => Ausgang.ausWertung (Wertung.nicht bedingungGiltAuchFuerRichter)

/-- Hat die Person die Tagsatzung für die Beweisaufnahme von Amts wegen anzuberaumen? „Letzterer“ ist der Richter, welchem die Beweisaufnahme obliegt (`besteht`); für den Vorsitzenden sagt Satz 2 nichts (`nichtGeregelt`).
    * @key p288/abs1/satz2 -/
def tagsatzungAnzuberaumen : Verantwortlicher → Ausgang
  | .richterDemDieBeweisaufnahmeObliegt => .besteht
  | .vorsitzenderDesSenates => .nichtGeregelt

/-- Wen die Parteien mitbringen. -/
inductive Mitgebrachter where
  /-- Ein von der Partei benannter Zeuge. -/
  | benannterZeuge
  /-- Eine Person, die die Partei dem Gericht bei der Verhandlung als Zeugen namhaft machen will. -/
  | beiVerhandlungNamhaftGemachterZeuge
  /-- Eine Person, die die Partei als Sachverständigen in Vorschlag bringen will. -/
  | vorgeschlagenerSachverstaendiger
  /-- Eine andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Können die Parteien die Person auch ohne vorherige gerichtliche Vorladung zur Verhandlung vor dem erkennenden Gericht mitbringen? Ja (`besteht`) für die drei genannten Gruppen; für andere Personen, und wenn die Verhandlung nicht vor dem erkennenden Gericht stattfindet, regelt Abs 2 nichts (`nichtGeregelt`). Dass das Gericht die mitgebrachte Person auch vernimmt, sagt der Satz nicht.
    * @key p288/abs2 -/
def mitbringenOhneVorladung (m : Mitgebrachter) (verhandlungVorErkennendemGericht : Bool) : Ausgang :=
  if !verhandlungVorErkennendemGericht then .nichtGeregelt
  else match m with
    | .benannterZeuge | .beiVerhandlungNamhaftGemachterZeuge | .vorgeschlagenerSachverstaendiger => .besteht
    | .sonstige => .nichtGeregelt

/-! ## Anwesenheit und Fragerecht (§ 289 Abs 1) -/

/-- Können die Parteien bei der Beweisaufnahme zugegen sein? Ja (`besteht`), außer ihre Teilnahme ist nach § 289a Abs 1 Satz 1 oder § 289b Abs 2 auf die Bild- und Tonübertragung beschränkt (dann können sie bei der Befragung nicht anwesend sein: `ausgeschlossen`); wer keine Partei ist, ist nicht Gegenstand des Satzes (`nichtGeregelt`).
    * @key p289/abs1/satz1 -/
def zugegenSein (istPartei teilnahmeAufUebertragungBeschraenkt : Bool) : Ausgang :=
  if !istPartei then .nichtGeregelt else if teilnahmeAufUebertragungBeschraenkt then .ausgeschlossen else .besteht

/-- Wer befragt wird. -/
inductive Befragter where
  /-- Ein Zeuge. -/
  | zeuge
  /-- Ein Sachverständiger bei mündlichem Gutachten. -/
  | sachverstaendigerMuendlich
  /-- Ein Sachverständiger bei vom Gericht angeordneter schriftlicher Begutachtung (OGH RS0040376). -/
  | sachverstaendigerSchriftlich
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Auf welchem Weg die Frage gestellt wird. -/
inductive Fragenweg where
  /-- Durch den Vorsitzenden oder den die Beweisaufnahme leitenden Richter. -/
  | durchRichter
  /-- Von der Partei selbst, mit Zustimmung des Richters. -/
  | selbstMitZustimmung
  /-- Von der Partei selbst, ohne Zustimmung. -/
  | selbstOhneZustimmung
  deriving DecidableEq, Repr

/-- Können die Parteien die Frage an den Zeugen oder Sachverständigen stellen (lassen)? Ja (`besteht`), wenn sie die Frage zur Aufklärung oder Vervollständigung der Aussage oder zur Aufklärung des Streitverhältnisses für dienlich *erachten* (die Ansicht der Partei genügt) und sie durch den Richter oder mit dessen Zustimmung selbst stellen. Selbst ohne Zustimmung regelt der Satz nichts (`nichtGeregelt`, kein Verbot); ebenso für andere Befragte.
    * @key p289/abs1/satz1 -/
def fragerecht (b : Befragter) (w : Fragenweg) (parteiErachtetDienlich : Bool) : Ausgang :=
  match b with
  | .andere => .nichtGeregelt
  | .zeuge | .sachverstaendigerMuendlich | .sachverstaendigerSchriftlich =>
    if !parteiErachtetDienlich then .nichtGeregelt
    else match w with
      | .durchRichter | .selbstMitZustimmung => .besteht
      | .selbstOhneZustimmung => .nichtGeregelt

/-- Hat der Richter die Frage zurückzuweisen? Sie ist unangemessen, wenn sie es nach Form oder nach Inhalt ist (OGH RS0040374; Wertungen `formAngemessen`, `inhaltAngemessen`): ist eine nicht angemessen, besteht die Pflicht (`besteht`), sind beide angemessen, regelt der Satz nichts (`nichtGeregelt`), sonst `offen`.
    * @key p289/abs1/satz2 -/
def frageZurueckzuweisen (formAngemessen inhaltAngemessen : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.nicht (Wertung.und formAngemessen inhaltAngemessen))

/-- Kann eine unterlassene weitere Frage als Verfahrensmangel geltend gemacht werden? Nach dem Rechtssatz RI0100196 eines Gerichts zweiter Instanz nicht (`ausgeschlossen`), wenn eine rechtsanwaltlich vertretene Partei bei der Parteieneinvernahme die Gelegenheit zu weiteren Fragen verstreichen ließ; ob dieser Rechtssatz eines Gerichts zweiter Instanz trägt, ist wie bei RW0000865 in `BeweisaufnahmeAusland290` Eingabe (`rechtssatzTraegt`: `ja` `ausgeschlossen`, `nein` `nichtGeregelt`, `offen` `offen`). Für andere Fälle (Zeugen, Sachverständige, nicht vertretene Partei) reicht der Wortlaut des Rechtssatzes nicht, hier `nichtGeregelt` (keine Analogie).
    * @key p289/abs1/satz1 -/
def unterlasseneFrageAlsMangel (parteieneinvernahme anwaltlichVertreten gelegenheitVerstreichenLassen : Bool) (rechtssatzTraegt : Wertung) : Ausgang :=
  if parteieneinvernahme && anwaltlichVertreten && gelegenheitVerstreichenLassen then
    match rechtssatzTraegt with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-! ## Ausbleiben der Parteien (§ 289 Abs 2) -/

/-- Ist mit der Beweisaufnahme vorzugehen? Sind die Parteien verständigt worden und keine erschienen, ist vorzugehen, soweit es nach Lage der Sache geschehen kann (Wertung `nachLageDerSache`: `ja` `besteht`, `nein` `nichtGeregelt` (keine Pflicht), `offen` `offen`); sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p289/abs2/satz1 -/
def vorgehenOhnePartei (parteienVerstaendigt keineErschienen : Bool) (nachLageDerSache : Wertung) : Ausgang :=
  if parteienVerstaendigt && keineErschienen then Ausgang.ausWertung nachLageDerSache else .nichtGeregelt

/-- Wer die Ergänzung zulässt. -/
inductive Zulasser where
  /-- Das erkennende Gericht. -/
  | erkennendesGericht
  /-- Der beauftragte oder ersuchte Richter. -/
  | beauftragterOderErsuchterRichter
  deriving DecidableEq, Repr

/-- Kann die Ergänzung der Beweisaufnahme zugelassen werden? Das erkennende Gericht kann sie zulassen; der beauftragte oder ersuchte Richter nur, solange die Beweisaufnahme noch nicht beendet ist (danach nennt ihn der Satz nicht: `nichtGeregelt`). Voraussetzungen, je Merkmal eine Wertung: die Partei macht glaubhaft (`glaubhaftGemacht`), dass ein unvorhergesehenes Ereignis ihr Nichterscheinen verursacht hat (`ereignisVerursachteNichterscheinen`) und dieses eine wesentliche Unvollständigkeit zur Folge hatte (`wesentlicheUnvollstaendigkeit`), und die Ergänzung ist ohne erhebliche Verzögerung möglich (`ohneErheblicheVerzoegerung`). Alle vier erfüllt `besteht`, ist eines nicht erfüllt `ausgeschlossen` (feststehend schlägt offen), sonst `offen`.
    * @key p289/abs2/satz2 -/
def ergaenzungZulassbar (z : Zulasser) (beweisaufnahmeBeendet : Bool)
    (glaubhaftGemacht ereignisVerursachteNichterscheinen wesentlicheUnvollstaendigkeit ohneErheblicheVerzoegerung : Wertung) : Ausgang :=
  if z = .beauftragterOderErsuchterRichter && beweisaufnahmeBeendet then .nichtGeregelt
  else befugnis (Wertung.und (Wertung.und glaubhaftGemacht ereignisVerursachteNichterscheinen)
    (Wertung.und wesentlicheUnvollstaendigkeit ohneErheblicheVerzoegerung))

/-! ## Schonende Vernehmung von Opfern (§ 289a) -/

/-- Die Voraussetzungen der Opfervernehmung nach Satz 1 ohne den Antrag: sachlicher Zusammenhang des Zivilprozesses mit einem Strafverfahren (Wertung) und die zu vernehmende Person ist in diesem Strafverfahren Opfer im Sinn des § 65 Z 1 lit. a StPO (Tatsache aus dem Strafverfahren). -/
def opferVoraussetzungen (sachlicherZusammenhang : Wertung) (opferImStrafverfahren : Bool) : Wertung :=
  Wertung.und sachlicherZusammenhang (Wertung.ofBool opferImStrafverfahren)

/-- Ist die Teilnahme der Parteien und ihrer Vertreter an der Vernehmung auf die Bild- und Tonübertragung zu beschränken? Ja (`besteht`) auf Antrag des Opfers bei sachlichem Zusammenhang mit einem Strafverfahren; fehlt eine Voraussetzung, regelt Satz 1 nichts (`nichtGeregelt`; Abs 2 bleibt unberührt).
    * @key p289a/abs1/satz1 -/
def teilnahmeBeschraenken (sachlicherZusammenhang : Wertung) (opferImStrafverfahren antragDesOpfers : Bool) : Ausgang :=
  Ausgang.ausWertung (Wertung.und (opferVoraussetzungen sachlicherZusammenhang opferImStrafverfahren) (Wertung.ofBool antragDesOpfers))

/-- Ist ein geeigneter Sachverständiger mit der Befragung zum Gegenstand des Strafverfahrens zu beauftragen? Ist das Opfer ein unmündiger Minderjähriger (Alter in vollendeten Lebensjahren unter 14) und liegen die Voraussetzungen des Satzes 1 vor, ja (`besteht`). Ob Satz 2 auch den Antrag aus Satz 1 voraussetzt, sagt der Wortlaut nicht (`antragNoetig`: `ja` Antrag nötig, `nein` nicht nötig, `offen` offen); fehlt eine feststehende Voraussetzung, regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p289a/abs1/satz2 -/
def sachverstaendigerBefragen (sachlicherZusammenhang : Wertung) (opferImStrafverfahren : Bool) (alterDesOpfers : Nat)
    (antragDesOpfers : Bool) (antragNoetig : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.und (Wertung.ofBool (unmuendig alterDesOpfers))
    (Wertung.und (opferVoraussetzungen sachlicherZusammenhang opferImStrafverfahren)
      (Wertung.oder (Wertung.ofBool antragDesOpfers) (Wertung.nicht antragNoetig))))

/-- Kann das Gericht auf Antrag eine Person auf die in Abs 1 beschriebene Art vernehmen? Ja (`besteht`) auf Antrag, wenn ihr eine Aussage in Anbetracht des Beweisthemas und der persönlichen Betroffenheit in Anwesenheit der Parteien nicht zumutbar ist (Wertung `aussageUnzumutbar`); ohne Antrag regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p289a/abs2 -/
def vernehmungNachAbs2 (antragGestellt : Bool) (aussageUnzumutbar : Wertung) : Ausgang :=
  if antragGestellt then befugnis aussageUnzumutbar else .nichtGeregelt

/-- Ist gegen die Entscheidung nach Abs 1 oder 2 ein Rechtsmittel zulässig? Das abgesonderte Rechtsmittel ist ausgeschlossen (`ausgeschlossen`). Ob „kein Rechtsmittel“ auch die Rüge im Rechtsmittel gegen die Hauptsache ausschließt, sagt der Wortlaut nicht (`schliesstHauptsachenrechtsmittelAus`: `ja` `ausgeschlossen`, `nein` `nichtGeregelt`, `offen` `offen`); andere Entscheidungen sind nicht Gegenstand (`nichtGeregelt`).
    * @key p289a/abs3 -/
def rechtsmittelNach289a (entscheidungNachAbs1Oder2 : Bool) (a : Anfechtung) (schliesstHauptsachenrechtsmittelAus : Wertung) : Ausgang :=
  if !entscheidungNachAbs1Oder2 then .nichtGeregelt
  else match a with
    | .abgesondert => .ausgeschlossen
    | .mitRechtsmittelGegenHauptsache => lesartAusschluss schliesstHauptsachenrechtsmittelAus

/-! ## Vernehmung minderjähriger Personen (§ 289b) -/

/-- Kann das Gericht von der Vernehmung absehen? Bei einer minderjährigen Person (Alter in vollendeten Lebensjahren unter 18) auf Antrag oder von Amts wegen, wenn durch die Vernehmung das Wohl der Person gefährdet würde (Wertung `wohlGefaehrdetDurchVernehmung`, unter Berücksichtigung von geistiger Reife, Gegenstand und Naheverhältnis zu den Prozessparteien); ob zur Gänze oder zu einzelnen Themenbereichen, ist dieselbe Befugnis. Ohne Gefährdung `ausgeschlossen`, bei einer volljährigen Person regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p289b/abs1 -/
def absehenVonVernehmung (alterDerPerson : Nat) (wohlGefaehrdetDurchVernehmung : Wertung) : Ausgang :=
  if minderjaehrig alterDerPerson then befugnis wohlGefaehrdetDurchVernehmung else .nichtGeregelt

/-- Kann das Gericht die Vernehmung auf die in § 289a Abs 1 beschriebene Art vornehmen lassen, allenfalls durch einen geeigneten Sachverständigen? Bei einer minderjährigen Person auf Antrag oder von Amts wegen, wenn das Wohl zwar nicht durch die Vernehmung an sich (Wertung `wohlGefaehrdetDurchVernehmung`), wohl aber durch die Vernehmung in Anwesenheit der Parteien oder ihrer Vertreter gefährdet würde (Wertung `wohlGefaehrdetDurchAnwesenheit`); sonst `ausgeschlossen`, bei einer volljährigen Person `nichtGeregelt`.
    * @key p289b/abs2 -/
def vernehmungWieNach289aAbs1 (alterDerPerson : Nat) (wohlGefaehrdetDurchVernehmung wohlGefaehrdetDurchAnwesenheit : Wertung) : Ausgang :=
  if minderjaehrig alterDerPerson then befugnis (Wertung.und (Wertung.nicht wohlGefaehrdetDurchVernehmung) wohlGefaehrdetDurchAnwesenheit)
  else .nichtGeregelt

/-- Ist eine Person des Vertrauens beizuziehen? Bei einer minderjährigen Person ja (`besteht`), soweit es in ihrem Interesse zweckmäßig ist (Wertung `zweckmaessigImInteresse`); ist es das nicht, besteht keine Pflicht, ohne dass der Satz die Beiziehung verbietet (`nichtGeregelt`).
    * @key p289b/abs3 -/
def vertrauenspersonBeiziehen (alterDerPerson : Nat) (zweckmaessigImInteresse : Wertung) : Ausgang :=
  if minderjaehrig alterDerPerson then Ausgang.ausWertung zweckmaessigImInteresse else .nichtGeregelt

/-- Die Entscheidung nach § 289b, gegen die ein Rechtsmittel fraglich ist. -/
inductive Entscheidung289b where
  /-- Die Entscheidung nach Abs 1 (Absehen von der Vernehmung). -/
  | nachAbs1
  /-- Die Entscheidung nach Abs 2 (Vernehmung wie nach § 289a Abs 1). -/
  | nachAbs2
  deriving DecidableEq, Repr

/-- Ist ein Rechtsmittel gegen die Entscheidung zulässig? Gegen die Entscheidung nach Abs 1 ist ein abgesondertes Rechtsmittel nicht zulässig (`ausgeschlossen`), zur Rüge im Hauptsachenrechtsmittel sagt der Satz nichts (`nichtGeregelt`); gegen die nach Abs 2 ist „kein Rechtsmittel“ zulässig: das abgesonderte ist ausgeschlossen, die Rüge im Hauptsachenrechtsmittel hängt von der Lesart ab (`schliesstHauptsachenrechtsmittelAus`, wie bei `rechtsmittelNach289a`).
    * @key p289b/abs4/satz1
    * @key p289b/abs4/satz2 -/
def rechtsmittelNach289b (e : Entscheidung289b) (a : Anfechtung) (schliesstHauptsachenrechtsmittelAus : Wertung) : Ausgang :=
  match e, a with
  | _, .abgesondert => .ausgeschlossen
  | .nachAbs1, .mitRechtsmittelGegenHauptsache => .nichtGeregelt
  | .nachAbs2, .mitRechtsmittelGegenHauptsache => lesartAusschluss schliesstHauptsachenrechtsmittelAus

/-! ## Sätze -/

theorem akten_pruefen_beispiele :
    aktenPruefenNoetig true = .besteht ∧ aktenPruefenNoetig false = .nichtGeregelt := by
  decide

theorem verbesserung_beispiele :
    verbesserungVeranlassen true true = .besteht ∧ verbesserungVeranlassen true false = .nichtGeregelt ∧
    verbesserungVeranlassen false true = .nichtGeregelt ∧ verbesserungVeranlassen false false = .nichtGeregelt := by
  decide

theorem offenhaltung_beispiele :
    aktenOffenhalten true true true = .besteht ∧ aktenOffenhalten true false true = .ausgeschlossen ∧
    aktenOffenhalten true true false = .ausgeschlossen ∧ aktenOffenhalten true false false = .ausgeschlossen ∧
    aktenOffenhalten false true true = .nichtGeregelt ∧ aktenOffenhalten false false false = .nichtGeregelt := by
  decide

theorem aeusserung_beispiele :
    aeusserungsgelegenheit true .alleAbwesend false .offen = .besteht ∧
    aeusserungsgelegenheit true .niemandAbwesend false .ja = .nichtGeregelt ∧
    -- § 193 Abs 3 anwendbar: Abs 1a regelt nichts
    aeusserungsgelegenheit true .alleAbwesend true .offen = .nichtGeregelt ∧
    -- keine Amtshandlung durch beauftragten Richter oder außerhalb der Verhandlung
    aeusserungsgelegenheit false .alleAbwesend false .offen = .nichtGeregelt := by
  decide

/-- Waren nur einzelne Parteien abwesend, folgt der Ausgang der Lesart; offen bleibt offen. -/
theorem aeusserung_lesarten :
    aeusserungsgelegenheit true .einzelneAbwesend false .ja = .besteht ∧
    aeusserungsgelegenheit true .einzelneAbwesend false .nein = .nichtGeregelt ∧
    aeusserungsgelegenheit true .einzelneAbwesend false .offen = .offen := by
  decide

/-- Waren alle Parteien abwesend, ist die Lesart unerheblich: Die Pflicht besteht auf jede Lesart. -/
theorem aeusserung_alle_abwesend_lesartunabhaengig (l l' : Wertung) :
    aeusserungsgelegenheit true .alleAbwesend false l = aeusserungsgelegenheit true .alleAbwesend false l' := rfl

theorem antrag_beispiele :
    zustaendigFuerAntrag true true .vorsitzender = .besteht ∧ zustaendigFuerAntrag true true .senat = .ausgeschlossen ∧
    zustaendigFuerAntrag false true .vorsitzender = .nichtGeregelt ∧ zustaendigFuerAntrag true false .vorsitzender = .nichtGeregelt := by
  decide

theorem verfuegung_beispiele :
    verfuegungErlassen true true .ja = .besteht ∧ verfuegungErlassen true true .nein = .ausgeschlossen ∧
    verfuegungErlassen true true .offen = .offen ∧ verfuegungErlassen true false .ja = .ausgeschlossen ∧
    verfuegungErlassen false true .ja = .nichtGeregelt := by
  decide

theorem antragsform_beispiele :
    antragsformZulaessig .muendlich = .besteht ∧ antragsformZulaessig .schriftlich = .nichtGeregelt := by
  decide

theorem nachtraeglich_beispiele :
    anordnungenNachSachlage true .ja = .besteht ∧ anordnungenNachSachlage true .nein = .ausgeschlossen ∧
    anordnungenNachSachlage true .offen = .offen ∧ anordnungenNachSachlage false .ja = .nichtGeregelt ∧
    anordnungInDerVerhandlungSelbst true = .besteht ∧ anordnungInDerVerhandlungSelbst false = .nichtGeregelt := by
  decide

theorem darlegung_beispiele :
    darlegungErfuellt true true .ja = .besteht ∧ darlegungErfuellt true true .nein = .ausgeschlossen ∧
    darlegungErfuellt true true .offen = .offen ∧ darlegungErfuellt true false .ja = .ausgeschlossen ∧
    darlegungErfuellt false true .ja = .nichtGeregelt ∧ darlegungErfuellt false false .nein = .nichtGeregelt := by
  decide

theorem vorlesen_beispiele :
    vorlesenAufAntrag true true true = .besteht ∧ vorlesenAufAntrag false true true = .nichtGeregelt ∧
    vorlesenAufAntrag true false true = .nichtGeregelt ∧ vorlesenAufAntrag true true false = .nichtGeregelt := by
  decide

theorem bezugnahme_beispiele :
    bezugnahmeUnbenommen true = .besteht ∧ bezugnahmeUnbenommen false = .nichtGeregelt := by
  decide

theorem vorkehrungen_beispiele :
    vorkehrungenVonAmtswegen .vorsitzenderDesSenates true .offen = .besteht ∧
    vorkehrungenVonAmtswegen .richterDemDieBeweisaufnahmeObliegt true .offen = .besteht ∧
    vorkehrungenVonAmtswegen .vorsitzenderDesSenates false .nein = .nichtGeregelt := by
  decide

/-- Findet die Beweisaufnahme nicht vor dem erkennenden Gericht statt, folgt die Sorgepflicht des Richters der Lesart; für den Vorsitzenden ist die Lesart unerheblich. -/
theorem vorkehrungen_lesarten :
    vorkehrungenVonAmtswegen .richterDemDieBeweisaufnahmeObliegt false .ja = .nichtGeregelt ∧
    vorkehrungenVonAmtswegen .richterDemDieBeweisaufnahmeObliegt false .nein = .besteht ∧
    vorkehrungenVonAmtswegen .richterDemDieBeweisaufnahmeObliegt false .offen = .offen ∧
    vorkehrungenVonAmtswegen .vorsitzenderDesSenates false .ja = vorkehrungenVonAmtswegen .vorsitzenderDesSenates false .nein := by
  decide

theorem tagsatzung_beispiele :
    tagsatzungAnzuberaumen .richterDemDieBeweisaufnahmeObliegt = .besteht ∧
    tagsatzungAnzuberaumen .vorsitzenderDesSenates = .nichtGeregelt := by
  decide

theorem mitbringen_beispiele :
    mitbringenOhneVorladung .benannterZeuge true = .besteht ∧ mitbringenOhneVorladung .beiVerhandlungNamhaftGemachterZeuge true = .besteht ∧
    mitbringenOhneVorladung .vorgeschlagenerSachverstaendiger true = .besteht ∧ mitbringenOhneVorladung .sonstige true = .nichtGeregelt ∧
    mitbringenOhneVorladung .benannterZeuge false = .nichtGeregelt := by
  decide

theorem anwesenheit_beispiele :
    zugegenSein true false = .besteht ∧ zugegenSein true true = .ausgeschlossen ∧
    zugegenSein false false = .nichtGeregelt ∧ zugegenSein false true = .nichtGeregelt := by
  decide

theorem fragerecht_beispiele :
    fragerecht .zeuge .durchRichter true = .besteht ∧ fragerecht .zeuge .selbstMitZustimmung true = .besteht ∧
    fragerecht .zeuge .selbstOhneZustimmung true = .nichtGeregelt ∧ fragerecht .zeuge .durchRichter false = .nichtGeregelt ∧
    fragerecht .sachverstaendigerMuendlich .durchRichter true = .besteht ∧ fragerecht .andere .durchRichter true = .nichtGeregelt := by
  decide

/-- Das Fragerecht gegenüber dem Sachverständigen besteht beim mündlichen wie beim schriftlichen Gutachten (OGH RS0040376). -/
theorem fragerecht_sachverstaendiger_gleich (w : Fragenweg) (d : Bool) :
    fragerecht .sachverstaendigerSchriftlich w d = fragerecht .sachverstaendigerMuendlich w d := by
  cases w <;> cases d <;> rfl

theorem zurueckweisung_beispiele :
    frageZurueckzuweisen .nein .ja = .besteht ∧ frageZurueckzuweisen .ja .nein = .besteht ∧
    frageZurueckzuweisen .ja .ja = .nichtGeregelt ∧ frageZurueckzuweisen .ja .offen = .offen ∧
    -- feststehend schlägt offen
    frageZurueckzuweisen .nein .offen = .besteht ∧ frageZurueckzuweisen .offen .nein = .besteht := by
  decide

/-- Eine Frage mit angemessener Form kann wegen ihres Inhalts unangemessen sein (OGH RS0040374). -/
theorem unangemessen_nach_inhalt : frageZurueckzuweisen .ja .nein = .besteht := by decide

theorem unterlassene_frage_beispiele :
    unterlasseneFrageAlsMangel true true true .ja = .ausgeschlossen ∧ unterlasseneFrageAlsMangel true true true .nein = .nichtGeregelt ∧
    unterlasseneFrageAlsMangel true true true .offen = .offen ∧
    unterlasseneFrageAlsMangel false true true .ja = .nichtGeregelt ∧
    unterlasseneFrageAlsMangel true false true .ja = .nichtGeregelt ∧ unterlasseneFrageAlsMangel true true false .ja = .nichtGeregelt := by
  decide

theorem ausbleiben_beispiele :
    vorgehenOhnePartei true true .ja = .besteht ∧ vorgehenOhnePartei true true .nein = .nichtGeregelt ∧
    vorgehenOhnePartei true true .offen = .offen ∧ vorgehenOhnePartei false true .ja = .nichtGeregelt ∧
    vorgehenOhnePartei true false .ja = .nichtGeregelt := by
  decide

theorem ergaenzung_beispiele :
    ergaenzungZulassbar .erkennendesGericht false .ja .ja .ja .ja = .besteht ∧
    ergaenzungZulassbar .erkennendesGericht true .ja .ja .ja .ja = .besteht ∧
    ergaenzungZulassbar .beauftragterOderErsuchterRichter false .ja .ja .ja .ja = .besteht ∧
    ergaenzungZulassbar .erkennendesGericht false .nein .ja .ja .ja = .ausgeschlossen ∧
    ergaenzungZulassbar .erkennendesGericht false .ja .nein .ja .ja = .ausgeschlossen ∧
    ergaenzungZulassbar .erkennendesGericht false .ja .ja .nein .ja = .ausgeschlossen ∧
    ergaenzungZulassbar .erkennendesGericht false .ja .ja .ja .nein = .ausgeschlossen ∧
    ergaenzungZulassbar .erkennendesGericht false .ja .ja .ja .offen = .offen ∧
    -- feststehend schlägt offen
    ergaenzungZulassbar .erkennendesGericht false .offen .nein .ja .ja = .ausgeschlossen := by
  decide

/-- Nach der Beendigung der Beweisaufnahme nennt der Satz den beauftragten oder ersuchten Richter nicht mehr, das erkennende Gericht bleibt befugt. -/
theorem ergaenzung_richter_nach_ende :
    ergaenzungZulassbar .beauftragterOderErsuchterRichter true .ja .ja .ja .ja = .nichtGeregelt ∧
    ergaenzungZulassbar .erkennendesGericht true .ja .ja .ja .ja = .besteht := by
  decide

theorem opfer_beispiele :
    teilnahmeBeschraenken .ja true true = .besteht ∧ teilnahmeBeschraenken .ja true false = .nichtGeregelt ∧
    teilnahmeBeschraenken .ja false true = .nichtGeregelt ∧ teilnahmeBeschraenken .nein true true = .nichtGeregelt ∧
    teilnahmeBeschraenken .offen true true = .offen ∧
    -- feststehend schlägt offen
    teilnahmeBeschraenken .offen true false = .nichtGeregelt := by
  decide

theorem sachverstaendiger_beispiele :
    -- unmündig (13 Jahre), Antrag gestellt: auf jede Lesart
    sachverstaendigerBefragen .ja true 13 true .ja = .besteht ∧ sachverstaendigerBefragen .ja true 13 true .nein = .besteht ∧
    -- Grenze: 14 Jahre ist nicht mehr unmündig
    sachverstaendigerBefragen .ja true 14 true .nein = .nichtGeregelt ∧
    sachverstaendigerBefragen .ja true 13 true .offen = .besteht ∧
    -- Voraussetzung des Satzes 1 fehlt
    sachverstaendigerBefragen .ja false 13 true .nein = .nichtGeregelt ∧ sachverstaendigerBefragen .nein true 13 true .nein = .nichtGeregelt := by
  decide

/-- Ohne Antrag hängt die Beauftragung des Sachverständigen von der Lesart ab, ob Satz 2 den Antrag aus Satz 1 voraussetzt. -/
theorem sachverstaendiger_lesarten :
    sachverstaendigerBefragen .ja true 13 false .ja = .nichtGeregelt ∧ sachverstaendigerBefragen .ja true 13 false .nein = .besteht ∧
    sachverstaendigerBefragen .ja true 13 false .offen = .offen := by
  decide

theorem abs2_289a_beispiele :
    vernehmungNachAbs2 true .ja = .besteht ∧ vernehmungNachAbs2 true .nein = .ausgeschlossen ∧
    vernehmungNachAbs2 true .offen = .offen ∧ vernehmungNachAbs2 false .ja = .nichtGeregelt := by
  decide

theorem absehen_beispiele :
    absehenVonVernehmung 17 .ja = .besteht ∧ absehenVonVernehmung 17 .nein = .ausgeschlossen ∧
    absehenVonVernehmung 17 .offen = .offen ∧
    -- Grenze: 18 Jahre vollendet ist volljährig
    absehenVonVernehmung 18 .ja = .nichtGeregelt := by
  decide

theorem abs2_289b_beispiele :
    vernehmungWieNach289aAbs1 15 .nein .ja = .besteht ∧ vernehmungWieNach289aAbs1 15 .ja .ja = .ausgeschlossen ∧
    vernehmungWieNach289aAbs1 15 .nein .nein = .ausgeschlossen ∧ vernehmungWieNach289aAbs1 15 .nein .offen = .offen ∧
    vernehmungWieNach289aAbs1 17 .nein .ja = .besteht ∧ vernehmungWieNach289aAbs1 18 .nein .ja = .nichtGeregelt := by
  decide

/-- Besteht die Befugnis, von der Vernehmung abzusehen (Gefährdung durch die Vernehmung selbst), besteht die Befugnis nach Abs 2 nicht; beides zugleich gibt es für eine minderjährige Person nie. -/
theorem abs1_und_abs2_schliessen_einander_aus (alter : Nat) (h : minderjaehrig alter = true) (a : Wertung) :
    absehenVonVernehmung alter .ja = .besteht ∧ vernehmungWieNach289aAbs1 alter .ja a = .ausgeschlossen := by
  have h1 : absehenVonVernehmung alter .ja = .besteht := by simp [absehenVonVernehmung, h, befugnis]
  refine ⟨h1, ?_⟩
  cases a <;> simp [vernehmungWieNach289aAbs1, h, befugnis, Wertung.nicht, Wertung.und]

theorem vertrauensperson_beispiele :
    vertrauenspersonBeiziehen 12 .ja = .besteht ∧ vertrauenspersonBeiziehen 12 .nein = .nichtGeregelt ∧
    vertrauenspersonBeiziehen 12 .offen = .offen ∧ vertrauenspersonBeiziehen 18 .ja = .nichtGeregelt := by
  decide

theorem rechtsmittel_289a_beispiele :
    rechtsmittelNach289a true .abgesondert .nein = .ausgeschlossen ∧ rechtsmittelNach289a true .abgesondert .offen = .ausgeschlossen ∧
    rechtsmittelNach289a false .abgesondert .ja = .nichtGeregelt := by
  decide

/-- Das Hauptsachenrechtsmittel folgt der Lesart. -/
theorem rechtsmittel_289a_lesarten :
    rechtsmittelNach289a true .mitRechtsmittelGegenHauptsache .ja = .ausgeschlossen ∧
    rechtsmittelNach289a true .mitRechtsmittelGegenHauptsache .nein = .nichtGeregelt ∧
    rechtsmittelNach289a true .mitRechtsmittelGegenHauptsache .offen = .offen := by
  decide

theorem rechtsmittel_289b_beispiele :
    rechtsmittelNach289b .nachAbs1 .abgesondert .offen = .ausgeschlossen ∧
    rechtsmittelNach289b .nachAbs2 .abgesondert .offen = .ausgeschlossen ∧
    -- Abs 1: zur Rüge im Hauptsachenrechtsmittel sagt der Text nichts, auf jede Lesart
    rechtsmittelNach289b .nachAbs1 .mitRechtsmittelGegenHauptsache .ja = .nichtGeregelt ∧
    rechtsmittelNach289b .nachAbs1 .mitRechtsmittelGegenHauptsache .offen = .nichtGeregelt ∧
    rechtsmittelNach289b .nachAbs2 .mitRechtsmittelGegenHauptsache .ja = .ausgeschlossen ∧
    rechtsmittelNach289b .nachAbs2 .mitRechtsmittelGegenHauptsache .nein = .nichtGeregelt ∧
    rechtsmittelNach289b .nachAbs2 .mitRechtsmittelGegenHauptsache .offen = .offen := by
  decide

/-- `Wertung.und` ist vertauschbar; deshalb sind Mutanten, die seine Operanden vertauschen, gleichwertig. -/
theorem wertung_und_komm (a b : Wertung) : Wertung.und a b = Wertung.und b a := by
  cases a <;> cases b <;> rfl

/-- `Wertung.oder` ist vertauschbar. -/
theorem wertung_oder_komm (a b : Wertung) : Wertung.oder a b = Wertung.oder b a := by
  cases a <;> cases b <;> rfl

end AustrianLawLean.ZPO.BeweisaufnahmeAkten286
