import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Lagergeschaeft

/-!
# Frachtgeschäft: Frachtführer, Frachtbrief, Begleitpapiere, Lieferfrist, Haftung und Umfang des Ersatzes (§§ 425 bis 430 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 425 (`NOR40070049`), § 426 (`NOR40070050`), § 427 (`NOR40070051`), § 428 (`NOR40070052`), § 429 (`NOR40070053`), § 430 (`NOR40070054`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“. Modelliert ist, wer Frachtführer ist und welches Haftungsrecht bei mehreren Teilstrecken maßgeblich ist, mit den Standgeldern als Teil des Frachtlohns (§ 425 und drei Rechtssätze), der Frachtbrief mit Verlangen, Soll-Inhalt in neun Angaben, genügender Unterschrift und Haftung des Absenders für Richtigkeit und Vollständigkeit (§ 426), die Begleitpapiere und die Haftung des Absenders bei Mängeln (§ 427), die Lieferfrist (Vertrag, Ortsgebrauch, angemessene Frist) und die Verhinderung der Beförderung mit Rücktritt und Entschädigung (§ 428), die Haftung des Frachtführers für Verlust, Beschädigung und Verspätung in der Obhutszeit mit Entlastungsbeweis, Kostbarkeiten und Sondergesetzen mit drei Rechtssätzen (§ 429) und der Umfang des Ersatzes bei Verlust, Beschädigung und Vorsatz oder grober Fahrlässigkeit (§ 430). Die Haftung für Gehilfen, mehrere Frachtführer, Verfügungsrecht und Empfänger stehen in `HaftungGehilfenFolgefrachtfuehrer` und `VerfuegungsrechtEmpfaenger`, die Verjährung in `Ablieferungshindernisse`. Die Lesarten zum Verschulden sind die von `Lagergeschaeft` (`Verschuldenslesart`). Beträge sind ganze Cent, Fristen rechnen nach `Grundlagen.Datum` und `Grundlagen.Fristende` (Art 5 EuFrÜb als Voreinstellung des Zivilrechts). Wo der Text einen unbestimmten Begriff nennt („Kostbarkeiten“, „Sorgfalt eines ordentlichen Frachtführers“), ist es eine `Wertung`-Eingabe mit Kleene-Logik; wo er zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 425 UGB:**
  * § 425: „Frachtführer ist, wer es übernimmt, die Beförderung von Gütern zu Lande oder auf Flüssen oder sonstigen Binnengewässern auszuführen.“
* **§ 426 UGB:**
  * § 426 Abs 1: „Der Frachtführer kann die Ausstellung eines Frachtbriefs verlangen.“
  * § 426 Abs 2 Satz 1: „Der Frachtbrief soll enthalten:“
  * § 426 Abs 2 Z 1: „den Ort und den Tag der Ausstellung;“
  * § 426 Abs 2 Z 2: „den Namen und den Wohnort des Frachtführers;“
  * § 426 Abs 2 Z 3: „den Namen dessen, an welchen das Gut abgeliefert werden soll (des Empfängers);“
  * § 426 Abs 2 Z 4: „den Ort der Ablieferung;“
  * § 426 Abs 2 Z 5: „die Bezeichnung des Gutes nach Beschaffenheit, Menge und Merkzeichen;“
  * § 426 Abs 2 Z 6: „die Bezeichnung der für eine zoll- oder steueramtliche Behandlung oder polizeiliche Prüfung nötigen Begleitpapiere;“
  * § 426 Abs 2 Z 7: „die Bestimmung über die Fracht sowie im Falle ihrer Vorausbezahlung einen Vermerk über die Vorausbezahlung;“
  * § 426 Abs 2 Z 8: „die besonderen Vereinbarungen, welche die Beteiligten über andere Punkte, namentlich über die Zeit, innerhalb welcher die Beförderung bewirkt werden soll, über die Entschädigung wegen verspäteter Ablieferung und über die auf dem Gute haftenden Nachnahmen, getroffen haben;“
  * § 426 Abs 2 Z 9: „die Unterschrift des Absenders; eine im Wege der mechanischen Vervielfältigung hergestellte Unterschrift ist genügend.“
  * § 426 Abs 3: „Der Absender haftet dem Frachtführer für die Richtigkeit und die Vollständigkeit der in den Frachtbrief aufgenommenen Angaben.“
* **§ 427 UGB:**
  * § 427 Satz 1: „Der Absender ist verpflichtet, dem Frachtführer die Begleitpapiere zu übergeben, welche zur Erfüllung der Zoll-, Steuer- oder Polizeivorschriften vor der Ablieferung an den Empfänger erforderlich sind.“
  * § 427 Satz 2: „Er haftet dem Frachtführer, sofern nicht diesem ein Verschulden zur Last fällt, für alle Folgen, die aus dem Mangel, der Unzulänglichkeit oder der Unrichtigkeit der Papiere entstehen.“
* **§ 428 UGB:**
  * § 428 Abs 1 Satz 1: „Ist über die Zeit, binnen welcher der Frachtführer die Beförderung bewirken soll, nichts bedungen, so bestimmt sich die Frist, innerhalb deren er die Reise anzutreten und zu vollenden hat, nach dem Ortsgebrauche.“
  * § 428 Abs 1 Satz 2: „Besteht ein Ortsgebrauch nicht, so ist die Beförderung binnen einer den Umständen nach angemessenen Frist zu bewirken.“
  * § 428 Abs 2 Satz 1: „Wird der Antritt oder die Fortsetzung der Reise ohne Verschulden des Absenders zeitweilig verhindert, so kann der Absender von dem Vertrage zurücktreten; er hat jedoch den Frachtführer, wenn diesem kein Verschulden zur Last fällt, für die Vorbereitung der Reise, die Wiederausladung und den zurückgelegten Teil der Reise zu entschädigen.“
  * § 428 Abs 2 Satz 2: „Über die Höhe der Entschädigung entscheidet der Ortsgebrauch; besteht ein Ortsgebrauch nicht, so ist eine den Umständen nach angemessene Entschädigung zu gewähren.“
* **§ 429 UGB:**
  * § 429 Abs 1: „Der Frachtführer haftet für den Schaden, der durch Verlust oder Beschädigung des Gutes in der Zeit von der Annahme bis zur Ablieferung oder durch Versäumung der Lieferzeit entsteht, es sei denn, daß der Verlust, die Beschädigung oder die Verspätung auf Umständen beruht, die durch die Sorgfalt eines ordentlichen Frachtführers nicht abgewendet werden konnten.“
  * § 429 Abs 2: „Für den Verlust oder die Beschädigung von Kostbarkeiten, Kunstgegenständen, Geld und Wertpapieren haftet der Frachtführer nur, wenn ihm diese Beschaffenheit oder der Wert des Gutes bei der Übergabe zur Beförderung angegeben worden ist.“
  * § 429 Abs 3: „Sondergesetzliche Haftungsansprüche bleiben unberührt.“
* **§ 430 UGB:**
  * § 430 Abs 1: „Muß auf Grund des Frachtvertrags von dem Frachtführer für gänzlichen oder teilweisen Verlust des Gutes Ersatz geleistet werden, so ist der gemeine Handelswert und in dessen Ermangelung der gemeine Wert zu ersetzen, welchen Gut derselben Art und Beschaffenheit am Orte der Ablieferung in dem Zeitpunkte hatte, in welchem die Ablieferung zu bewirken war; hiervon kommt in Abzug, was in Folge des Verlustes an Zöllen und sonstigen Kosten sowie an Fracht erspart ist.“
  * § 430 Abs 2: „Im Falle der Beschädigung ist der Unterschied zwischen dem Verkaufswerte des Gutes im beschädigten Zustand und dem gemeinen Handelswert oder dem gemeinen Werte zu ersetzen, welchen das Gut ohne die Beschädigung am Orte und zur Zeit der Ablieferung gehabt haben würde; hiervon kommt in Abzug, was infolge der Beschädigung an Zöllen und sonstigen Kosten erspart ist.“
  * § 430 Abs 3: „Ist der Schaden durch Vorsatz oder grobe Fahrlässigkeit des Frachtführers herbeigeführt, so kann Ersatz des vollen Schadens gefordert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 425 (3 Treffer, alle gelesen), § 426 bis § 428 (je 0 Treffer), § 429 (3 Treffer, alle gelesen), § 430 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen wurden nur die Rechtssatztexte, nicht die Entscheidungen. Zu § 426 bis § 428 und § 430 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §426“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft). Rechtssätze im Wortlaut:
* § 425, OGH **RS0126555** (`ECLI:AT:OGH0002:2011:RS0126555`, 7Ob145/10i; 7Ob2/16v; 7Ob45/20y; 2020-05-27): »Die für die jeweiligen Teilstrecken geltenden Haftungsbestimmungen sind nicht nur dann maßgeblich, wenn von vornherein feststeht, dass der Transport mit verschiedenen Transportmitteln durchgeführt werden soll, sondern auch dann, wenn der Frachtführer in Ausübung seines pflichtgemäßen Ermessens bestimmte Transportarten und ‑wege gewählt hat. Auch in diesem Fall ist für die Beurteilung auf die vom Frachtführer in Ausübung seines pflichtgemäßen Ermessens gewählten Transportarten und ‑wege abzustellen.« Einordnung: erweitert den Fall, in dem bei mehreren Teilstrecken das Recht der jeweiligen Teilstrecke gilt, auf den Fall, dass der Frachtführer die Transportarten selbst gewählt hat; das Modell trägt das über den Schadensort (`frachtrechtPara425ffMassgeblich`: maßgeblich ist die Teilstrecke, auf der der Schaden eintrat, gleich ob vereinbart oder vom Frachtführer gewählt).
* § 425, OGH **RS0128795** (`ECLI:AT:OGH0002:2013:RS0128795`, 7Ob45/13p; 7Ob105/14p; 2014-06-25): »Das Entgelt für Stehtage gehört zum Frachtlohn. Generell sind vereinbarte Standgelder ein Teil der Vergütung des Frachtführers.« Modelliert in `frachtlohn` (Standgeld, wenn vereinbart, zählt zum Frachtlohn).
* § 425, OGH **RS0126556** (`ECLI:AT:OGH0002:2011:RS0126556`, 7Ob145/10i; 2011-01-19): »Das Network‑System ist für die Ermittlung der Haftungsordnung bestimmend. Es ist daher bei bekanntem Schadensort auf den zwischen den Parteien des multimodalen Frachtvertrags hypothetisch abgeschlossenen Vertrag über die Beförderung auf derjenigen Teilstrecke abzustellen, auf der der Schaden eingetreten ist. Anstelle des Übernahme‑ und Auslieferungsorts der multimodalen Beförderung treten der Ort des Beginns und des Endes der betreffenden Teilstrecke.« Modelliert in `frachtrechtPara425ffMassgeblich` (bekannter Schadensort: Recht der Teilstrecke; unbekannter Schadensort: `offen`, der Rechtssatz sagt dazu nichts); die Ersetzung der Orte (Übernahme- und Auslieferungsort durch Beginn und Ende der Teilstrecke) ist nicht modelliert (keine Ortsangaben im Modell).
* § 429, OGH **RS0062591** (`ECLI:AT:OGH0002:1993:RS0062591`, 7Ob540/93; 1Ob503/96; 6Ob2200/96i; 7Ob376/97p; 1Ob66/98g; 6Ob349/97k; 7Ob145/98v; 5Ob74/99i; 2Ob232/97g; 8Ob97/98t; 7Ob160/00f; 7Ob184/01m; 8Ob65/01v; 6Ob267/01k; 4Ob252/03t; 6Ob232/04t; 9Ob133/04f; 9Ob12/05p; 4Ob77/06m; 4Ob180/07k; 6Ob257/07y; 7Ob268/08z; 7Ob126/09v; 7Ob186/10v; 7Ob216/10f; 7Ob5/13f; 7Ob230/12t; 7Ob222/13t; 7Ob46/14m; 7Ob229/15z; 7Ob181/16t; 7Ob160/17f; 7Ob184/18m; 7Ob118/21k; 7Ob150/21s; 7Ob115/22w; 7Ob54/26f; 2026-06-24): »Die Entlastungspflicht für mangelndes Verschulden trifft gemäß § 429 Abs 1 den Frachtführer. Diese Regelung über die Umkehr der Beweislast erfasst jedoch nur das leichte Verschulden. Vorsatz und grobe Fahrlässigkeit müssen auch hier grundsätzlich vom Geschädigten behauptet und bewiesen werden. Die besondere frachtrechtliche Situation kann jedoch dazu führen, dass der Geschädigte mit dem Beweis von Umständen belastet wird, die in der Sphäre des Frachtführers liegen und die er ohne ausreichende Aufklärung nicht kennen kann. Den Frachtführer trifft in diesen Fällen nach Treu und Glauben eine Darlegungspflicht über die Organisation in seinem Unternehmen zur Sicherung des übernommenen Gutes und über die im konkreten Fall gepflogenen Maßnahmen. Nach dem österreichischen Recht steht grobe Fahrlässigkeit dem Vorsatz gleich.« Modelliert: Der Entlastungsbeweis liegt beim Frachtführer (`haftungFrachtfuehrer`: gelingt er nicht, haftet er); Vorsatz oder grobe Fahrlässigkeit bleibt als eigene Wertung der Eingabe (`ersatzbetrag`), ihre Beweislast beim Geschädigten ist nicht abgebildet (Beweislast ist keine Frage der Rechenregel).
* § 429, OGH **RS0062452** (`ECLI:AT:OGH0002:1991:RS0062452`, 7Ob687/90; 9Ob133/04f; 6Ob257/07y; 7Ob126/09v; 7Ob104/11m; 7Ob108/12a; 7Ob159/16g; 2016-11-09): »Zur Hauptleistungspflicht des Frachtführers gehört die Obhutspflicht, die dem Frachtführer gebietet, alle handelsüblichen und nach den Umständen des Falles zumutbaren Maßnahmen zum Schutz des Gutes etwa vor Witterungseinflüssen, Verderb, Diebstahl etc zu treffen. Daneben können sich aus dem Frachtvertrag Nebenpflichten ergeben, so zum Beispiel Schutzpflichten für das Gut wie Kühlung, Belüftung, Bewachung und dergleichen.« Einordnung: erläutert den Inhalt der Sorgfalt, auf die § 429 Abs 1 abstellt; der Inhalt der Obhutspflicht im Einzelfall geht als Wertung in den Entlastungsbeweis ein (`haftungFrachtfuehrer`: Eingabe `entlastungsbeweisGelungen`), das Modell zählt die Maßnahmen nicht auf.
* § 429, OGH **RS0123252** (`ECLI:AT:OGH0002:2008:RS0123252`, 6Ob257/07y; 6Ob178/08g; 2008-11-06): »§ 429 Abs 2 UGB dient dazu, den Frachtführer vor ruinösen Schadenersatzpflichten zu bewahren. Es soll ihm die Möglichkeit gegeben werden, den Transport besonders schadensanfälliger Güter abzulehnen bzw entsprechende Sicherungsmaßnahmen zu treffen. Dazu muss das Risiko jedoch für den Frachtführer erkennbar sein. Nicht auf § 429 Abs 2 UGB berufen kann sich der, dem auch ohne entsprechende Angaben der Wert des Frachtguts bekannt ist, so zB aus einer laufenden Geschäftsbeziehung oder aus sonstigen Umständen wie etwa der Branche des Absenders.« Modelliert in `kenntnisDesFrachtfuehrers` (Angabe oder anderweitige Kenntnis); siehe Spannungen.

## Spannungen

### Die Kenntnis des Frachtführers ersetzt bei Kostbarkeiten die Angabe nach § 429 Abs 2
**Art:** Ergänzung

**Wortlaut:** § 429 Abs 2 UGB: „Für den Verlust oder die Beschädigung von Kostbarkeiten, Kunstgegenständen, Geld und Wertpapieren haftet der Frachtführer nur, wenn ihm diese Beschaffenheit oder der Wert des Gutes bei der Übergabe zur Beförderung angegeben worden ist.“ (`NOR40070053`)

**Rechtsprechung:** OGH RS0123252 (6Ob257/07y; 6Ob178/08g; 2008-11-06): »Nicht auf § 429 Abs 2 UGB berufen kann sich der, dem auch ohne entsprechende Angaben der Wert des Frachtguts bekannt ist, so zB aus einer laufenden Geschäftsbeziehung oder aus sonstigen Umständen wie etwa der Branche des Absenders.«

**Modell:** Der Wortlaut verlangt eine Angabe „bei der Übergabe“, der Rechtssatz lässt die Kenntnis aus anderen Umständen genügen. `kenntnisDesFrachtfuehrers` ist `ja` bei Angabe oder bei feststehender anderweitiger Kenntnis; nur ohne beides kann sich der Frachtführer auf Abs 2 berufen (`haftungsfreiNachAbs2`, Satz `kenntnis_ersetzt_angabe`). Die anderweitige Kenntnis ist eine Wertung der Eingabe.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 425 sagt nichts darüber, ob jemand, der Güter nur auf dem See- oder Luftweg befördert, Frachtführer im Sinn des UGB ist: § 425 nennt „zu Lande oder auf Flüssen oder sonstigen Binnengewässern“. Das Modell lässt das für andere Wege `offen` (`istFrachtfuehrer`: `Wertung`); es sagt nicht, dass es sich um kein Frachtgeschäft nach anderem Recht handelt.
* RS0126555 und RS0126556 sagen nur, dass bei bekanntem Schadensort die Haftungsordnung der Teilstrecke entscheidet (Network-System). Dass auf jeder Landstrecke die §§ 425 ff gelten, sagen sie nicht: Im Inland gilt auf der Straße im selben Paket die CMR kraft § 439a, grenzüberschreitend die CMR unmittelbar, auf der Schiene die COTIF, im Ausland fremdes Recht. Das Modell führt darum die Frage, ob ein Sonderrecht greift, als Eingabe: ohne Sonderrecht auf einer Land- oder Binnenstrecke `ja`, sonst `offen`; auf See- oder Luftstrecke gelten nicht die §§ 425 ff (`nein`, das Seerecht steht ebenfalls im UGB, aber in anderen Bestimmungen); bei unbekanntem Schadensort `offen` (`frachtrechtPara425ffMassgeblich`).
* Fristen (Lieferfrist, § 428): Ob ein Fristende an einem Samstag, Sonntag oder Feiertag verschoben wird, bestimmt die Regel aus `Grundlagen.Fristende`; `lieferfristEnde` und `lieferzeitVersaeumt` nehmen sie als Eingabe mit der Voreinstellung `Regel.zivilrecht` (Art 5 EuFrÜb, Haralds Entscheidung Paket G). Dieselbe Voreinstellung rechnen alle Fristen dieses Pakets (`Lagergeschaeft`, `Ablieferungshindernisse`, `PfandrechtFrachtfuehrer`); die Lieferfrist ist eine Leistungsfrist im Sinn des § 903 Satz 3 ABGB, bei der der Samstag nur über Art 5 EuFrÜb rückt.
* § 426 Abs 2 sagt, der Frachtbrief „soll“ die neun Angaben enthalten; die Rechtsfolge fehlender Angaben nennt der Text nicht (das Modell zeigt nur, welche fehlen, `fehlendeAngaben`, und trifft keine Aussage zu Wirksamkeit oder Haftung). § 426 Abs 1 gibt nur dem Frachtführer das Recht, die Ausstellung zu verlangen; für Absender und Empfänger sagt der Text nichts (`offen`).
* § 426 Abs 3 und § 427 Satz 2 nennen für die Haftung des Absenders kein Verschulden des Absenders; das Modell führt in beiden Vorschriften dieselben Lesarten (`Verschuldenslesart`, `absenderHaftetFuerAngaben`, `absenderHaftetFuerPapiere`; `papiere_verschuldenslesarten` zeigt den Unterschied). In § 427 Satz 2 schließt ein Verschulden des Frachtführers die Haftung aus („sofern nicht diesem ein Verschulden zur Last fällt“); ob es sie ganz ausschließt oder nur mindert, sagt der Text nicht (`Entlastungslesart`: bei Minderung ist die Haftung bei Verschulden des Frachtführers dem Grunde nach `offen`).
* § 428 Abs 1 nennt für die Lieferfrist keine Tage; das Modell nimmt die vereinbarte, sonst die ortsübliche, sonst eine Eingabe als „angemessene“ Frist (`fristTage`); der Text sagt „bedungen“, „Ortsgebrauch“ und „angemessen“ in dieser Reihenfolge.
* § 428 Abs 2 Satz 2: Die Höhe der Entschädigung bestimmt der Ortsgebrauch, sonst eine den Umständen nach angemessene; das Modell ordnet in dieser Reihenfolge (`entschaedigungshoehe`).
* § 429 Abs 1 „in der Zeit von der Annahme bis zur Ablieferung“ ist nach Tagen gerechnet; am Tag der Annahme und am Tag der Ablieferung ist die Reihenfolge innerhalb des Tages nicht bestimmt (`imObhutszeitraum`: `offen`).
* § 430 Abs 1 und 2: Das Modell nimmt den Ersatz nie negativ (die ersparten Kosten mindern nur bis null); der Text sagt „hiervon kommt in Abzug“, ohne die Untergrenze zu nennen. Bei teilweisem Verlust ist der Wert des verlorenen Teils Eingabe.
* § 430 Abs 3: Der Text sagt „kann Ersatz des vollen Schadens gefordert werden“; ob das über die Abs 1 und 2 hinausgeht oder sie ersetzt, ist nicht bestimmt; das Modell nimmt den vollen Schaden als Eingabe (`ersatzbetrag`).

## Befunde

* **Frachtführer und Teilstrecken (`frachtfuehrer_beispiele`, `teilstrecke_beispiele`, `frachtlohn_beispiele`):** Wer die Beförderung zu Lande oder auf Binnengewässern übernimmt, ist Frachtführer im Sinn des § 425; bei mehreren Teilstrecken entscheidet bei bekanntem Schadensort die Haftungsordnung der Teilstrecke; auf einer Land- oder Binnenstrecke gelten die §§ 425 ff nur, wenn kein Sonderrecht (etwa die CMR) greift (sonst `offen`), auf See- oder Luftstrecke nicht, bei unbekanntem Schadensort ist es `offen`; Standgelder zählen, wenn vereinbart, zum Frachtlohn.
* **Frachtbrief (`frachtbrief_beispiele`, `unterschrift_beispiele`, `absender_haftung_beispiele`):** Nur der Frachtführer hat nach dem Text das Recht, den Frachtbrief zu verlangen; es fehlen genau die Angaben, die nicht vorhanden sind; eine mechanisch vervielfältigte Unterschrift genügt, eine fehlende nicht; ist alles richtig, haftet der Absender nach Abs 3 nicht, sonst nach der Lesart zum Verschulden.
* **Begleitpapiere (`begleitpapiere_beispiele`, `absender_haftung_papiere`):** Die Übergabepflicht folgt der Wertung, ob die Papiere erforderlich sind (nur für Zoll-, Steuer- und Polizeivorschriften); die Haftung des Absenders entfällt ohne Mangel, bei Verschulden des Frachtführers je nach Lesart, und braucht je nach Lesart ein Verschulden des Absenders (`papiere_verschuldenslesarten`).
* **Lieferfrist und Verhinderung (`lieferfrist_beispiele`, `lieferzeit_grenzfaelle`, `lieferzeit_karfreitag`, `lieferzeit_regel_unterscheidet`, `ruecktritt_beispiele`, `entschaedigung_beispiele`):** Die Frist ist vereinbart, sonst ortsüblich, sonst angemessen; die Frist ist am letzten Tag (bei einem Ende an einem freien Tag am nächsten Werktag nach der Regel, Voreinstellung `Regel.zivilrecht`; Karfreitag offen) noch gewahrt; bei zeitweiliger Verhinderung ohne Verschulden des Absenders kann er zurücktreten und schuldet bei Rücktritt die Entschädigung, wenn den Frachtführer kein Verschulden trifft.
* **Haftung (`obhut_grenzfaelle`, `haftung_beispiele`, `kostbarkeit_beispiele`, `kostbarkeit_haftung`, `kenntnis_ersetzt_angabe`, `sondergesetz_beispiele`, `haftung_gesamt_kostbarkeit`):** Der Frachtführer haftet für Schäden in der Obhutszeit und für Versäumung der Lieferzeit, wenn ihm der Entlastungsbeweis nicht gelingt (Beweislast beim Frachtführer, RS0062591); für Kostbarkeiten, Kunstgegenstände, Geld und Wertpapiere nach dem UGB nur bei Angabe oder Kenntnis (RS0123252; `haftungNachUgb` verknüpft Abs 1 und Abs 2, ohne Angabe und Kenntnis ergibt es `nein`); Sondergesetze bleiben unberührt (`haftungGesamt`).
* **Umfang (`ersatz_verlust_beispiele`, `ersatz_beschaedigung_beispiele`, `ersatz_hoechstens_wert`, `ersatzbetrag_beispiele`):** Bei Verlust der Handelswert (sonst der gemeine Wert) abzüglich Ersparnissen, bei Beschädigung die Wertdifferenz abzüglich Ersparnissen, bei Vorsatz oder grober Fahrlässigkeit der volle Schaden.

**Annahmen:**
* Beträge sind ganze Cent; Tage sind Kalendertage; die Zeiten (Annahme, Ablieferung, Schadenstag) sind Tage.
* Die Wertungen ‚Kostbarkeit‘, ‚Entlastungsbeweis gelungen‘, ‚Vorsatz oder grobe Fahrlässigkeit‘ und ‚Verschulden‘ sind Eingaben mit Kleene-Logik; `offen` heißt, die Lage ist noch nicht gewürdigt.
* Beim Entlastungsbeweis bedeutet `nein`: der Beweis ist gescheitert (er scheitert auch bei Beweisnot, RS0062591).

## Nicht modelliert

* Die Höhe des Ersatzes bei Haftungsbeschränkungen, Höchstbeträge, Allgemeine Geschäftsbedingungen (AÖSp) und Zinsen; die Ermittlung des gemeinen Werts und des Handelswerts (Eingaben).
* Die Antrittsfrist der Reise gesondert von der Vollendung (§ 428 Abs 1 spricht von einer Frist, innerhalb deren der Frachtführer „die Reise anzutreten und zu vollenden“ hat; das Modell rechnet das Ende dieser Frist, `lieferfristEnde`).
* Der Inhalt der Ortsübungen und der Begriff der Kostbarkeiten im Einzelnen; der Inhalt der Begleitpapiere.
* Sondergesetzliche Haftungsansprüche selbst (CMR, § 439a; Montrealer Übereinkommen u. a.): § 429 Abs 3 sagt nur, dass sie unberührt bleiben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 425 bis 430 UGB, OGH RS0126555, RS0128795, RS0126556, RS0062591, RS0062452, RS0123252 (Frachtführer und Teilstrecken, Frachtbrief mit neun Angaben, Begleitpapiere, Lieferfrist, Rücktritt, Haftung mit Entlastungsbeweis, Kostbarkeiten, Ersatzumfang) | `frachtfuehrer_beispiele`, `teilstrecke_beispiele`, `frachtbrief_beispiele`, `absender_haftung_beispiele`, `lieferzeit_grenzfaelle`, `obhut_grenzfaelle`, `haftung_beispiele`, `kenntnis_ersetzt_angabe`, `ersatzbetrag_beispiele`

namespace AustrianLawLean.UGB.Frachtgeschaeft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)
open AustrianLawLean.UGB.Lagergeschaeft (Verschuldenslesart haftungDemGrunde mitLesart)

/-! ## § 425: Frachtführer -/

/-- Auf welchem Weg eine Beförderung oder Teilstrecke geführt wird. -/
inductive Befoerderungsweg where
  /-- Zu Lande (Straße, Schiene). -/
  | zuLande
  /-- Auf Flüssen oder sonstigen Binnengewässern. -/
  | binnengewaesser
  /-- Zur See. -/
  | zurSee
  /-- Auf dem Luftweg. -/
  | luft
  deriving DecidableEq, Repr

/-- § 425: Frachtführer ist, wer es übernimmt, die Beförderung von Gütern zu Lande oder auf Flüssen oder sonstigen Binnengewässern auszuführen. Wer die Beförderung übernimmt und zu Lande oder auf Binnengewässern ausführt, ist es (`ja`); wer sie nicht übernimmt, nicht (`nein`); bei einer Beförderung zur See oder auf dem Luftweg ist die Begriffsbestimmung des § 425 nicht erfüllt, ob die Person dennoch Frachtführer im Sinn des UGB ist oder ein anderes Recht gilt, sagt der Text nicht (`offen`).
    @key p425/t1 -/
def istFrachtfuehrer (uebernimmtBefoerderung : Bool) (weg : Befoerderungsweg) : Wertung :=
  if uebernimmtBefoerderung then
    (match weg with | .zuLande => .ja | .binnengewaesser => .ja | .zurSee => .offen | .luft => .offen)
  else .nein

theorem frachtfuehrer_beispiele :
    istFrachtfuehrer true .zuLande = .ja ∧ istFrachtfuehrer true .binnengewaesser = .ja ∧ istFrachtfuehrer true .zurSee = .offen ∧
    istFrachtfuehrer true .luft = .offen ∧ istFrachtfuehrer false .zuLande = .nein ∧ istFrachtfuehrer false .zurSee = .nein := by decide

/-- Rechtssätze RS0126555 und RS0126556 (Network-System bei mehreren Teilstrecken): Gelten für den Schaden die §§ 425 ff UGB? Bei bekanntem Schadensort entscheidet die Haftungsordnung der Teilstrecke, auf der der Schaden eintrat (auch wenn der Frachtführer die Transportart gewählt hat). Die Rechtssätze sagen nicht, dass auf jeder Landstrecke die §§ 425 ff gelten: Auf einer Land- oder Binnenstrecke ist es nur dann `ja`, wenn kein Sonderrecht greift (`sonderrechtGreift = .nein`: weder die CMR, etwa kraft § 439a oder unmittelbar, noch die COTIF, noch fremdes Recht); greift eines, ist es `offen`, ebenso bei offener Frage. Auf einer See- oder Luftstrecke gelten die §§ 425 ff nicht (`nein`; das heißt nicht, dass kein UGB-Recht gilt: das Seerecht steht in anderen Bestimmungen des UGB); bei unbekanntem Schadensort sagen die Rechtssätze nichts (`offen`).
    @key p425/t1 -/
def frachtrechtPara425ffMassgeblich (schadensort : Option Befoerderungsweg) (sonderrechtGreift : Wertung) : Wertung :=
  match schadensort with
  | none => .offen
  | some .zuLande => (match sonderrechtGreift with | .nein => .ja | _ => .offen)
  | some .binnengewaesser => (match sonderrechtGreift with | .nein => .ja | _ => .offen)
  | some .zurSee => .nein
  | some .luft => .nein

theorem teilstrecke_beispiele :
    frachtrechtPara425ffMassgeblich (some .zuLande) .nein = .ja ∧ frachtrechtPara425ffMassgeblich (some .binnengewaesser) .nein = .ja ∧
    frachtrechtPara425ffMassgeblich (some .zuLande) .ja = .offen ∧ frachtrechtPara425ffMassgeblich (some .zuLande) .offen = .offen ∧
    frachtrechtPara425ffMassgeblich (some .binnengewaesser) .ja = .offen ∧
    frachtrechtPara425ffMassgeblich (some .zurSee) .nein = .nein ∧ frachtrechtPara425ffMassgeblich (some .luft) .nein = .nein ∧
    frachtrechtPara425ffMassgeblich (some .zurSee) .ja = .nein ∧ frachtrechtPara425ffMassgeblich none .nein = .offen := by decide

/-- Rechtssatz RS0128795: Das Entgelt für Stehtage gehört zum Frachtlohn; vereinbarte Standgelder sind Teil der Vergütung des Frachtführers: der Frachtlohn in Cent ist die Fracht, dazu das Standgeld, wenn eines vereinbart ist. **Annahme:** Ist kein Standgeld vereinbart (`none`), rechnet das Modell mit dem Frachtlohn ohne Standgeld; der Rechtssatz sagt nur, dass vereinbartes Standgeld dazugehört, nicht, dass sonst keines geschuldet wäre.
    @key p425/t1 -/
def frachtlohn (fracht : Nat) (vereinbartesStandgeld : Option Nat) : Nat :=
  fracht + vereinbartesStandgeld.getD 0

theorem frachtlohn_beispiele :
    frachtlohn 1000 none = 1000 ∧ frachtlohn 1000 (some 250) = 1250 ∧ frachtlohn 0 (some 250) = 250 := by decide

/-! ## § 426: Frachtbrief -/

/-- Die Beteiligten eines Frachtgeschäfts. -/
inductive Beteiligter where
  /-- Der Absender. -/
  | absender
  /-- Der Frachtführer. -/
  | frachtfuehrer
  /-- Der Empfänger. -/
  | empfaenger
  deriving DecidableEq, Repr

/-- § 426 Abs 1: Der Frachtführer kann die Ausstellung eines Frachtbriefs verlangen (`ja`); für Absender und Empfänger sagt der Text nichts (`offen`).
    @key p426/abs1 -/
def frachtbriefVerlangbar (wer : Beteiligter) : Wertung :=
  match wer with
  | .frachtfuehrer => .ja
  | _ => .offen

/-- Die neun Angaben, die der Frachtbrief enthalten soll (§ 426 Abs 2 Z 1 bis 9): Ort und Tag der Ausstellung (Z 1), Name und Wohnort des Frachtführers (Z 2), Name des Empfängers (Z 3), Ort der Ablieferung (Z 4), Bezeichnung des Gutes nach Beschaffenheit, Menge und Merkzeichen (Z 5), Bezeichnung der für zoll- oder steueramtliche Behandlung oder polizeiliche Prüfung nötigen Begleitpapiere (Z 6), Bestimmung über die Fracht und Vermerk über die Vorausbezahlung (Z 7), die besonderen Vereinbarungen, namentlich über die Zeit der Beförderung, die Entschädigung wegen verspäteter Ablieferung und die auf dem Gute haftenden Nachnahmen (Z 8) und die Unterschrift des Absenders (Z 9).
    @key p426/abs2/satz1, p426/abs2/z1, p426/abs2/z2, p426/abs2/z3, p426/abs2/z4, p426/abs2/z5, p426/abs2/z6, p426/abs2/z7, p426/abs2/z8, p426/abs2/z9 -/
inductive Frachtbriefangabe where
  | ortUndTagDerAusstellung
  | frachtfuehrerNameUndWohnort
  | empfaengerName
  | ortDerAblieferung
  | gutBezeichnung
  | begleitpapiere
  | frachtUndVorausbezahlung
  | besondereVereinbarungen
  | unterschriftDesAbsenders
  deriving DecidableEq, Repr

/-- Alle neun Angaben des § 426 Abs 2. -/
def sollInhalt : List Frachtbriefangabe :=
  [.ortUndTagDerAusstellung, .frachtfuehrerNameUndWohnort, .empfaengerName, .ortDerAblieferung, .gutBezeichnung, .begleitpapiere,
   .frachtUndVorausbezahlung, .besondereVereinbarungen, .unterschriftDesAbsenders]

/-- § 426 Abs 2 Satz 1: Welche der Angaben, die der Frachtbrief enthalten „soll“, fehlen? Die Rechtsfolge einer fehlenden Angabe sagt der Text nicht; das Modell zeigt nur, was fehlt.
    @key p426/abs2/satz1 -/
def fehlendeAngaben (vorhanden : List Frachtbriefangabe) : List Frachtbriefangabe :=
  sollInhalt.filter fun a => !vorhanden.contains a

/-- Die Art der Unterschrift des Absenders. -/
inductive Unterschrift where
  /-- Eigenhändig unterschrieben. -/
  | eigenhaendig
  /-- Im Wege der mechanischen Vervielfältigung hergestellt. -/
  | mechanischVervielfaeltigt
  /-- Keine Unterschrift. -/
  | fehlt
  deriving DecidableEq, Repr

/-- § 426 Abs 2 Z 9: die Unterschrift des Absenders; eine im Wege der mechanischen Vervielfältigung hergestellte Unterschrift ist genügend: eigenhändig oder mechanisch vervielfältigt genügt, ohne Unterschrift nicht.
    @key p426/abs2/z9 -/
def unterschriftGenuegt : Unterschrift → Bool
  | .eigenhaendig => true
  | .mechanischVervielfaeltigt => true
  | .fehlt => false

theorem frachtbrief_beispiele :
    frachtbriefVerlangbar .frachtfuehrer = .ja ∧ frachtbriefVerlangbar .absender = .offen ∧ frachtbriefVerlangbar .empfaenger = .offen ∧
    fehlendeAngaben sollInhalt = [] ∧ fehlendeAngaben [] = sollInhalt ∧
    fehlendeAngaben (sollInhalt.filter fun a => a != .begleitpapiere) = [.begleitpapiere] ∧ sollInhalt.length = 9 := by decide

theorem unterschrift_beispiele :
    unterschriftGenuegt .eigenhaendig = true ∧ unterschriftGenuegt .mechanischVervielfaeltigt = true ∧ unterschriftGenuegt .fehlt = false := by decide

/-- Eine Angabe fehlt genau dann, wenn sie nicht vorhanden ist. -/
theorem fehlt_gdw (vorhanden : List Frachtbriefangabe) (a : Frachtbriefangabe) :
    a ∈ fehlendeAngaben vorhanden ↔ a ∉ vorhanden := by
  have h : a ∈ sollInhalt := by cases a <;> decide
  simp [fehlendeAngaben, h]

/-- § 426 Abs 3: Der Absender haftet dem Frachtführer für die Richtigkeit und die Vollständigkeit der in den Frachtbrief aufgenommenen Angaben: dem Grunde nach, wenn eine Angabe unrichtig oder unvollständig ist und dem Frachtführer ein Schaden entstanden ist; ob ein Verschulden des Absenders nötig ist, sagt der Text nicht (`Verschuldenslesart`).
    @key p426/abs3 -/
def absenderHaftetFuerAngaben (angabenRichtig angabenVollstaendig : Bool) (schadenDesFrachtfuehrers : Bool)
    (l : Verschuldenslesart) (verschuldenDesAbsenders : Wertung) : Wertung :=
  haftungDemGrunde (Wertung.ofBool (!(angabenRichtig && angabenVollstaendig))) schadenDesFrachtfuehrers l verschuldenDesAbsenders

theorem absender_haftung_beispiele :
    absenderHaftetFuerAngaben true true true .ohneVerschulden .ja = .nein ∧
    absenderHaftetFuerAngaben false true true .ohneVerschulden .nein = .ja ∧
    absenderHaftetFuerAngaben true false true .ohneVerschulden .nein = .ja ∧
    absenderHaftetFuerAngaben false true true .mitVerschulden .nein = .nein ∧
    absenderHaftetFuerAngaben false true true .mitVerschulden .offen = .offen ∧
    absenderHaftetFuerAngaben false true false .ohneVerschulden .ja = .nein := by decide

/-! ## § 427: Begleitpapiere -/

/-- Wofür ein Begleitpapier erforderlich ist. -/
inductive Vorschriftenart where
  /-- Zollvorschriften. -/
  | zoll
  /-- Steuervorschriften. -/
  | steuer
  /-- Polizeivorschriften. -/
  | polizei
  /-- Eine andere Vorschrift. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 427 Satz 1: Der Absender ist verpflichtet, dem Frachtführer die Begleitpapiere zu übergeben, die zur Erfüllung der Zoll-, Steuer- oder Polizeivorschriften vor der Ablieferung an den Empfänger erforderlich sind: Die Pflicht folgt der Wertung, ob die Papiere dafür erforderlich sind; für andere Vorschriften sagt der Satz nichts (`offen`).
    @key p427/t1/satz1 -/
def uebergabepflichtAbsender (art : Vorschriftenart) (erforderlichVorAblieferung : Wertung) : Wertung :=
  match art with
  | .sonstige => .offen
  | _ => erforderlichVorAblieferung

theorem begleitpapiere_beispiele :
    uebergabepflichtAbsender .zoll .ja = .ja ∧ uebergabepflichtAbsender .steuer .nein = .nein ∧
    uebergabepflichtAbsender .polizei .offen = .offen ∧ uebergabepflichtAbsender .sonstige .ja = .offen := by decide

/-- Die beiden Lesarten zu „sofern nicht diesem ein Verschulden zur Last fällt“: Das Verschulden des Frachtführers schließt die Haftung des Absenders aus, oder es mindert sie nur (dann ist die Haftung dem Grunde nach offen). -/
inductive Entlastungslesart where
  /-- Ein Verschulden des Frachtführers schließt die Haftung des Absenders aus. -/
  | ausschluss
  /-- Ein Verschulden des Frachtführers mindert die Haftung des Absenders. -/
  | minderung
  deriving DecidableEq, Repr

/-- § 427 Satz 2: Der Absender haftet dem Frachtführer, sofern nicht diesem ein Verschulden zur Last fällt, für alle Folgen, die aus dem Mangel, der Unzulänglichkeit oder der Unrichtigkeit der Papiere entstehen: ohne Mangel besteht die Haftung nach dieser Vorschrift nicht (`nein`); sonst folgt sie, unter der Lesart `l`, dem Verschulden des Frachtführers. Ob zur Haftung des Absenders ein Verschulden des Absenders gehört, sagt der Text nicht (wie bei § 426 Abs 3): Unter `Verschuldenslesart.ohneVerschulden` genügt der Mangel, unter `mitVerschulden` braucht es zusätzlich ein Verschulden des Absenders (Kleene-„und“).
    @key p427/t1/satz2 -/
def absenderHaftetFuerPapiere (papiereMangelhaft : Bool) (l : Entlastungslesart) (verschuldenDesFrachtfuehrers : Wertung)
    (vl : Verschuldenslesart) (verschuldenDesAbsenders : Wertung) : Wertung :=
  if papiereMangelhaft then
    mitLesart vl
      (match l with
        | .ausschluss => Wertung.nicht verschuldenDesFrachtfuehrers
        | .minderung => (match verschuldenDesFrachtfuehrers with | .nein => .ja | _ => .offen))
      verschuldenDesAbsenders
  else .nein

theorem absender_haftung_papiere :
    absenderHaftetFuerPapiere false .ausschluss .nein .ohneVerschulden .ja = .nein ∧
    absenderHaftetFuerPapiere true .ausschluss .nein .ohneVerschulden .nein = .ja ∧
    absenderHaftetFuerPapiere true .ausschluss .ja .ohneVerschulden .nein = .nein ∧
    absenderHaftetFuerPapiere true .ausschluss .offen .ohneVerschulden .nein = .offen ∧
    absenderHaftetFuerPapiere true .minderung .nein .ohneVerschulden .nein = .ja ∧
    absenderHaftetFuerPapiere true .minderung .ja .ohneVerschulden .nein = .offen ∧
    absenderHaftetFuerPapiere true .minderung .offen .ohneVerschulden .nein = .offen := by decide

/-- Die Lesarten zum Verschulden des Absenders gehen auch bei § 427 Satz 2 auseinander: Ist der Mangel da, trifft den Frachtführer kein Verschulden und den Absender keines, haftet er ohne Verschuldenserfordernis (`ja`), mit ihm nicht (`nein`); ist das Verschulden des Absenders offen, ist es mit dem Erfordernis `offen`, ohne es `ja`. -/
theorem papiere_verschuldenslesarten :
    absenderHaftetFuerPapiere true .ausschluss .nein .ohneVerschulden .nein = .ja ∧
    absenderHaftetFuerPapiere true .ausschluss .nein .mitVerschulden .nein = .nein ∧
    absenderHaftetFuerPapiere true .ausschluss .nein .mitVerschulden .ja = .ja ∧
    absenderHaftetFuerPapiere true .ausschluss .nein .mitVerschulden .offen = .offen ∧
    absenderHaftetFuerPapiere true .ausschluss .nein .ohneVerschulden .offen = .ja ∧
    absenderHaftetFuerPapiere false .ausschluss .nein .mitVerschulden .ja = .nein := by decide

/-! ## § 428: Lieferfrist; Verhinderung der Beförderung -/

/-- § 428 Abs 1: Ist über die Zeit, binnen der der Frachtführer die Beförderung bewirken soll, nichts bedungen, bestimmt sich die Frist nach dem Ortsgebrauch (Satz 1); besteht ein Ortsgebrauch nicht, ist die Beförderung binnen einer den Umständen nach angemessenen Frist zu bewirken (Satz 2). Die Frist in Tagen: die vereinbarte, sonst die ortsübliche, sonst die angemessene (Eingabe); `none`, wenn keine bestimmt ist.
    @key p428/abs1/satz1, p428/abs1/satz2 -/
def fristTage (bedungen ortsgebrauch angemessen : Option Nat) : Option Nat :=
  match bedungen with
  | some t => some t
  | none => (match ortsgebrauch with | some t => some t | none => angemessen)

/-- § 428 Abs 1: Das Ende der Frist, innerhalb deren der Frachtführer die Reise anzutreten und zu vollenden hat: der Tag der Annahme plus die Frist in Tagen, bei einem Ende an einem Samstag, Sonntag oder Feiertag nach der Regel `r` aus `Grundlagen.Fristende` (Voreinstellung `Regel.zivilrecht`, Art 5 EuFrÜb; das UGB ordnet dazu nichts an, die Lieferfrist ist eine Leistungsfrist im Sinn des § 903 Satz 3 ABGB); `karfreitag` ist die offene Wertung zum Karfreitag (Issue #832).
    @key p428/abs1/satz1, p428/abs1/satz2 -/
def lieferfristEnde (annahme : Datum) (tage : Nat) (karfreitag : Wertung := .offen) (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende (argKalender karfreitag) (Datum.plusTage annahme tage).toTag

/-- § 429 Abs 1 („Versäumung der Lieferzeit“): Wurde die Lieferzeit versäumt, wenn abgeliefert wird am `ablieferung`? `nein` bis zum letzten Tag, `ja` danach, bei offenem Karfreitag dazwischen `offen`; ist keine Frist bestimmt (`none`), `offen`.
    @key p429/abs1 -/
def lieferzeitVersaeumt (frist : Option Nat) (annahme ablieferung : Datum) (karfreitag : Wertung := .offen) (r : Regel := Regel.zivilrecht) : Wertung :=
  match frist with
  | none => .offen
  | some t => Wertung.nicht ((lieferfristEnde annahme t karfreitag r).rechtzeitig ablieferung.toTag)

theorem lieferfrist_beispiele :
    fristTage (some 3) (some 5) (some 7) = some 3 ∧ fristTage none (some 5) (some 7) = some 5 ∧
    fristTage none none (some 7) = some 7 ∧ fristTage none none none = none := by decide

/-- Grenzfälle der Lieferzeit (Annahme am Montag, 1. 3. 2027, Frist drei Tage, Ende Donnerstag, 4. 3. 2027): am letzten Tag und davor nicht versäumt, am Tag danach versäumt; fehlt eine bestimmte Frist, ist es offen. Fällt das Ende auf einen Samstag (Annahme Mittwoch, 3. 3. 2027, drei Tage: Samstag, 6. 3.), rückt es auf Montag, 8. 3. 2027: am Samstag und Sonntag und Montag nicht versäumt. -/
theorem lieferzeit_grenzfaelle :
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = .nein ∧ lieferzeitVersaeumt (some 3) ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .nein ∧
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .ja ∧ lieferzeitVersaeumt none ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .offen ∧
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ = .nein ∧ lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 7⟩ = .nein ∧
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ = .nein ∧ lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 9⟩ = .ja := by decide +kernel

/-- Fällt das Ende auf den Karfreitag (Annahme Montag, 22. 3. 2027, vier Tage: Freitag, 26. 3. 2027), bleibt offen, ob er als freier Tag gilt: am Karfreitag selbst nicht versäumt, in den Tagen danach bis Dienstag, 30. 3. (nach Ostermontag) `offen`, danach versäumt; ebenso beim Ende der Frist selbst mit der Voreinstellung. -/
theorem lieferzeit_karfreitag :
    lieferzeitVersaeumt (some 4) ⟨2027, 3, 22⟩ ⟨2027, 3, 26⟩ = .nein ∧ lieferzeitVersaeumt (some 4) ⟨2027, 3, 22⟩ ⟨2027, 3, 27⟩ = .offen ∧
    lieferzeitVersaeumt (some 4) ⟨2027, 3, 22⟩ ⟨2027, 3, 30⟩ = .offen ∧ lieferzeitVersaeumt (some 4) ⟨2027, 3, 22⟩ ⟨2027, 3, 31⟩ = .ja ∧
    (lieferfristEnde ⟨2027, 3, 22⟩ 4).rechtzeitig (Datum.toTag ⟨2027, 3, 27⟩) = .offen ∧ (lieferfristEnde ⟨2027, 3, 22⟩ 4).rechtzeitig (Datum.toTag ⟨2027, 3, 31⟩) = .nein := by decide +kernel

/-- Die Regel ist Eingabe: Fällt das Ende auf einen Samstag (Annahme Mittwoch, 3. 3. 2027, drei Tage: Samstag, 6. 3.), rückt es unter `Regel.zivilrecht` (Art 5 EuFrÜb) auf Montag, 8. 3.; unter `Regel.abgb903` (Samstag nicht erwähnt) bleibt es am Samstag, und am Sonntag ist die Lieferzeit schon versäumt. Auf einen Sonntag (Ende 7. 3.) rückt es unter beiden. -/
theorem lieferzeit_regel_unterscheidet :
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 7⟩ .offen Regel.abgb903 = .ja ∧
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 7⟩ .offen Regel.zivilrecht = .nein ∧
    lieferzeitVersaeumt (some 3) ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ .offen Regel.abgb903 = .nein ∧
    lieferzeitVersaeumt (some 4) ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ .offen Regel.abgb903 = .nein ∧
    lieferzeitVersaeumt (some 4) ⟨2027, 3, 3⟩ ⟨2027, 3, 9⟩ .offen Regel.abgb903 = .ja := by decide +kernel

/-- § 428 Abs 2 Satz 1 (Rücktritt): Wird der Antritt oder die Fortsetzung der Reise ohne Verschulden des Absenders zeitweilig verhindert, kann der Absender von dem Vertrag zurücktreten: `ja` bei zeitweiliger Verhinderung ohne Verschulden des Absenders; bei Verschulden `nein` (Abs 2 gibt das Recht dann nicht); ohne Verhinderung `nein`.
    @key p428/abs2/satz1 -/
def ruecktrittsrecht (zeitweiligVerhindert : Bool) (verschuldenDesAbsenders : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zeitweiligVerhindert) (Wertung.nicht verschuldenDesAbsenders)

/-- § 428 Abs 2 Satz 1 (Entschädigung): Tritt der Absender zurück, hat er den Frachtführer, wenn diesem kein Verschulden zur Last fällt, für die Vorbereitung der Reise, die Wiederausladung und den zurückgelegten Teil der Reise zu entschädigen: ohne Rücktritt sagt der Text nichts (`offen`), sonst folgt die Pflicht aus dem Rücktrittsrecht und dem fehlenden Verschulden des Frachtführers.
    @key p428/abs2/satz1 -/
def entschaedigungspflicht (ruecktrittErklaert zeitweiligVerhindert : Bool) (verschuldenDesAbsenders verschuldenDesFrachtfuehrers : Wertung) : Wertung :=
  if ruecktrittErklaert then
    Wertung.und (ruecktrittsrecht zeitweiligVerhindert verschuldenDesAbsenders) (Wertung.nicht verschuldenDesFrachtfuehrers)
  else .offen

/-- § 428 Abs 2 Satz 2: Über die Höhe der Entschädigung entscheidet der Ortsgebrauch; besteht keiner, ist eine den Umständen nach angemessene Entschädigung zu gewähren: der Betrag nach dem Ortsgebrauch, sonst der angemessene (Eingabe); `none`, wenn keiner bestimmt ist.
    @key p428/abs2/satz2 -/
def entschaedigungshoehe (nachOrtsgebrauch angemessen : Option Nat) : Option Nat :=
  match nachOrtsgebrauch with
  | some b => some b
  | none => angemessen

theorem ruecktritt_beispiele :
    ruecktrittsrecht true .nein = .ja ∧ ruecktrittsrecht true .ja = .nein ∧ ruecktrittsrecht true .offen = .offen ∧
    ruecktrittsrecht false .nein = .nein := by decide

theorem entschaedigung_beispiele :
    entschaedigungspflicht true true .nein .nein = .ja ∧ entschaedigungspflicht true true .nein .ja = .nein ∧
    entschaedigungspflicht true true .ja .nein = .nein ∧ entschaedigungspflicht false true .nein .nein = .offen ∧
    entschaedigungspflicht true false .nein .nein = .nein ∧ entschaedigungspflicht true true .nein .offen = .offen ∧
    entschaedigungshoehe (some 300) (some 250) = some 300 ∧ entschaedigungshoehe none (some 250) = some 250 ∧
    entschaedigungshoehe none none = none := by decide

/-! ## § 429: Haftung des Frachtführers -/

/-- Ist der Schadenstag im Zeitraum von der Annahme bis zur Ablieferung? Nach Tagen: zwischen den beiden Tagen (ausschließlich) `ja`, davor oder danach `nein`; am Tag der Annahme und am Tag der Ablieferung ist die Reihenfolge innerhalb des Tages nicht bestimmt (`offen`).
    @key p429/abs1 -/
def imObhutszeitraum (annahme ablieferung schadenstag : Datum) : Wertung :=
  if Datum.lt annahme schadenstag && Datum.lt schadenstag ablieferung then .ja
  else if Datum.lt schadenstag annahme || Datum.lt ablieferung schadenstag then .nein
  else .offen

theorem obhut_grenzfaelle :
    imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 2, 28⟩ = .nein ∧ imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 1⟩ = .offen ∧
    imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 2⟩ = .ja ∧ imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 4⟩ = .ja ∧
    imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = .offen ∧ imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 6⟩ = .nein ∧
    imObhutszeitraum ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen := by decide

/-- § 429 Abs 1: Der Frachtführer haftet für den Schaden, der durch Verlust oder Beschädigung des Gutes in der Zeit von der Annahme bis zur Ablieferung oder durch Versäumung der Lieferzeit entsteht, es sei denn, dass der Verlust, die Beschädigung oder die Verspätung auf Umständen beruht, die durch die Sorgfalt eines ordentlichen Frachtführers nicht abgewendet werden konnten. Die Haftung dem Grunde nach: ohne entstandenen Schaden `nein`; sonst folgt sie aus (Schaden in der Obhutszeit oder Versäumung der Lieferzeit) und fehlendem Entlastungsbeweis. Den Entlastungsbeweis führt der Frachtführer (RS0062591): `ja` gelungen, `nein` gescheitert (auch bei Beweisnot), `offen` noch nicht gewürdigt.
    @key p429/abs1 -/
def haftungFrachtfuehrer (schadenEntstanden : Bool) (schadenInObhutszeit lieferzeitVersaeumt entlastungsbeweisGelungen : Wertung) : Wertung :=
  if schadenEntstanden then
    Wertung.und (Wertung.oder schadenInObhutszeit lieferzeitVersaeumt) (Wertung.nicht entlastungsbeweisGelungen)
  else .nein

theorem haftung_beispiele :
    haftungFrachtfuehrer true .ja .nein .nein = .ja ∧ haftungFrachtfuehrer true .ja .nein .ja = .nein ∧
    haftungFrachtfuehrer true .nein .ja .nein = .ja ∧ haftungFrachtfuehrer true .nein .nein .nein = .nein ∧
    haftungFrachtfuehrer true .ja .nein .offen = .offen ∧ haftungFrachtfuehrer true .offen .nein .nein = .offen ∧
    haftungFrachtfuehrer false .ja .ja .nein = .nein := by decide

/-- Gelingt der Entlastungsbeweis, haftet der Frachtführer nicht, was immer sonst gilt (die Haftung ist dann `nein` oder, bei offenen Tatbeständen, `nein`: ein `nein` im „und“ entscheidet). -/
theorem entlastung_entscheidet (s : Bool) (a b : Wertung) : haftungFrachtfuehrer s a b .ja = .nein := by
  cases s <;> cases a <;> cases b <;> rfl

/-- § 429 Abs 2 (Rechtssatz RS0123252): Der Frachtführer kennt die Beschaffenheit oder den Wert, wenn sie ihm bei der Übergabe angegeben wurden oder ihm auch ohne Angabe bekannt sind (laufende Geschäftsbeziehung, Branche des Absenders): `ja` bei Angabe, sonst die Wertung zur anderweitigen Kenntnis. **Reichweite:** Der Rechtssatz spricht von der Kenntnis des „Werts des Frachtguts“; der Wortlaut des Abs 2 nennt „Beschaffenheit oder Wert“. Das Modell überträgt die Kenntnisregel auf beide (Analogie, nicht vom Rechtssatz gedeckt). Der reine Wortlaut („angegeben“) ist als eigener Wert ablesbar: `angegebenBeiUebergabe` ist ein eigener Parameter, `kenntnisDesFrachtfuehrers false …` ist die Rechtssatz-Lesart.
    @key p429/abs2 -/
def kenntnisDesFrachtfuehrers (angegebenBeiUebergabe : Bool) (andersBekannt : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool angegebenBeiUebergabe) andersBekannt

/-- § 429 Abs 2: Für den Verlust oder die Beschädigung von Kostbarkeiten, Kunstgegenständen, Geld und Wertpapieren haftet der Frachtführer „nur“, wenn ihm diese Beschaffenheit oder der Wert bei der Übergabe angegeben worden ist: Kann er sich auf Abs 2 berufen (haftungsfrei, soweit nicht die Angabe oder Kenntnis vorliegt)? `ja` bei einer Kostbarkeit ohne Angabe und ohne Kenntnis, `nein` bei Kenntnis; für ein Gut, das keine Kostbarkeit ist, `nein` (Abs 2 greift nicht).
    @key p429/abs2 -/
def haftungsfreiNachAbs2 (kostbarkeit : Wertung) (kenntnis : Wertung) : Wertung :=
  Wertung.und kostbarkeit (Wertung.nicht kenntnis)

theorem kostbarkeit_beispiele :
    haftungsfreiNachAbs2 .ja .nein = .ja ∧ haftungsfreiNachAbs2 .ja .ja = .nein ∧ haftungsfreiNachAbs2 .nein .nein = .nein ∧
    haftungsfreiNachAbs2 .ja .offen = .offen ∧ haftungsfreiNachAbs2 .offen .ja = .nein ∧
    kenntnisDesFrachtfuehrers true .nein = .ja ∧ kenntnisDesFrachtfuehrers false .ja = .ja ∧ kenntnisDesFrachtfuehrers false .nein = .nein ∧
    kenntnisDesFrachtfuehrers false .offen = .offen := by decide

/-- Rechtssatz RS0123252: Kenntnis ohne Angabe wirkt wie die Angabe: Der Frachtführer kann sich dann nicht auf Abs 2 berufen (`nein`), auch wenn nichts angegeben wurde. -/
theorem kenntnis_ersetzt_angabe (k : Wertung) :
    haftungsfreiNachAbs2 k (kenntnisDesFrachtfuehrers false .ja) = .nein ∧
    haftungsfreiNachAbs2 k (kenntnisDesFrachtfuehrers true .nein) = haftungsfreiNachAbs2 k (kenntnisDesFrachtfuehrers false .ja) := by
  cases k <;> decide

/-- § 429 Abs 1 und 2 zusammen: Die Haftung nach dem UGB besteht, wenn sie nach Abs 1 besteht (`haftungFrachtfuehrer`) und der Frachtführer sich nicht auf Abs 2 berufen kann (`haftungsfreiNachAbs2`: bei einer Kostbarkeit ohne Angabe und ohne Kenntnis haftet er „nur“ nicht). Kleene-„und“: Ein feststehendes `nein` einer Seite entscheidet.
    @key p429/abs1, p429/abs2 -/
def haftungNachUgb (schadenEntstanden : Bool) (schadenInObhutszeit lieferzeitVersaeumt entlastungsbeweisGelungen : Wertung)
    (kostbarkeit : Wertung) (angegebenBeiUebergabe : Bool) (andersBekannt : Wertung) : Wertung :=
  Wertung.und (haftungFrachtfuehrer schadenEntstanden schadenInObhutszeit lieferzeitVersaeumt entlastungsbeweisGelungen)
    (Wertung.nicht (haftungsfreiNachAbs2 kostbarkeit (kenntnisDesFrachtfuehrers angegebenBeiUebergabe andersBekannt)))

/-- Eine Kostbarkeit ohne Angabe und ohne Kenntnis führt zu `nein`, auch wenn Abs 1 die Haftung ergibt; mit Angabe oder Kenntnis oder ohne Kostbarkeit bleibt es bei Abs 1. -/
theorem kostbarkeit_haftung :
    haftungNachUgb true .ja .nein .nein .ja false .nein = .nein ∧
    haftungNachUgb true .ja .nein .nein .ja true .nein = .ja ∧
    haftungNachUgb true .ja .nein .nein .ja false .ja = .ja ∧
    haftungNachUgb true .ja .nein .nein .nein false .nein = .ja ∧
    haftungNachUgb true .ja .nein .nein .offen false .nein = .offen ∧
    haftungNachUgb true .ja .nein .ja .ja false .nein = .nein ∧
    haftungNachUgb false .ja .nein .nein .ja true .nein = .nein := by decide

/-- § 429 Abs 3: Sondergesetzliche Haftungsansprüche bleiben unberührt: Die Haftung im Ganzen besteht, wenn sie nach dem UGB (`haftungNachUgb`, Abs 1 und 2) oder nach einem Sondergesetz besteht (feststehend `ja` schlägt offen).
    @key p429/abs3 -/
def haftungGesamt (nachUgb nachSondergesetz : Wertung) : Wertung := Wertung.oder nachUgb nachSondergesetz

theorem sondergesetz_beispiele :
    haftungGesamt .nein .ja = .ja ∧ haftungGesamt .ja .nein = .ja ∧ haftungGesamt .nein .nein = .nein ∧
    haftungGesamt .offen .ja = .ja ∧ haftungGesamt .offen .nein = .offen := by decide

/-- Die Haftung im Ganzen baut auf `haftungNachUgb` auf: Eine nicht angegebene, nicht bekannte Kostbarkeit lässt die Haftung nach dem UGB entfallen; ein Sondergesetz kann sie dennoch ergeben. -/
theorem haftung_gesamt_kostbarkeit :
    haftungGesamt (haftungNachUgb true .ja .nein .nein .ja false .nein) .nein = .nein ∧
    haftungGesamt (haftungNachUgb true .ja .nein .nein .ja false .nein) .ja = .ja := by decide

/-! ## § 430: Umfang des Ersatzes -/

/-- § 430 Abs 1: Bei gänzlichem oder teilweisem Verlust ist der gemeine Handelswert, in dessen Ermangelung der gemeine Wert zu ersetzen, den Gut derselben Art und Beschaffenheit am Ort der Ablieferung in dem Zeitpunkt hatte, in dem die Ablieferung zu bewirken war; abzuziehen ist, was infolge des Verlusts an Zöllen und sonstigen Kosten sowie an Fracht erspart ist (nicht unter null).
    @key p430/abs1 -/
def ersatzVerlust (handelswert : Option Nat) (gemeinerWert : Nat) (ersparteKosten : Nat) : Nat :=
  (handelswert.getD gemeinerWert) - ersparteKosten

/-- § 430 Abs 2: Im Fall der Beschädigung ist der Unterschied zwischen dem Verkaufswert des Gutes im beschädigten Zustand und dem gemeinen Handelswert oder dem gemeinen Wert zu ersetzen, den das Gut ohne die Beschädigung am Ort und zur Zeit der Ablieferung gehabt haben würde; abzuziehen ist, was infolge der Beschädigung an Zöllen und sonstigen Kosten erspart ist (nicht unter null).
    @key p430/abs2 -/
def ersatzBeschaedigung (handelswertOhneBeschaedigung : Option Nat) (gemeinerWertOhneBeschaedigung : Nat)
    (verkaufswertBeschaedigt : Nat) (ersparteKosten : Nat) : Nat :=
  ((handelswertOhneBeschaedigung.getD gemeinerWertOhneBeschaedigung) - verkaufswertBeschaedigt) - ersparteKosten

theorem ersatz_verlust_beispiele :
    ersatzVerlust (some 1000) 800 0 = 1000 ∧ ersatzVerlust none 800 0 = 800 ∧ ersatzVerlust (some 1000) 800 100 = 900 ∧
    ersatzVerlust (some 1000) 800 1000 = 0 ∧ ersatzVerlust (some 1000) 800 1001 = 0 := by decide

theorem ersatz_beschaedigung_beispiele :
    ersatzBeschaedigung (some 1000) 800 400 0 = 600 ∧ ersatzBeschaedigung none 800 400 0 = 400 ∧
    ersatzBeschaedigung (some 1000) 800 400 100 = 500 ∧ ersatzBeschaedigung (some 1000) 800 1000 0 = 0 ∧
    ersatzBeschaedigung (some 1000) 800 1200 0 = 0 ∧ ersatzBeschaedigung (some 1000) 800 400 600 = 0 ∧
    ersatzBeschaedigung (some 1000) 800 400 601 = 0 := by decide

/-- Der Ersatz übersteigt weder bei Verlust den Wert noch bei Beschädigung den Wert ohne Beschädigung. -/
theorem ersatz_hoechstens_wert (h : Option Nat) (g v e : Nat) :
    ersatzVerlust h g e ≤ h.getD g ∧ ersatzBeschaedigung h g v e ≤ h.getD g := by
  unfold ersatzVerlust ersatzBeschaedigung
  constructor <;> omega

/-- § 430 Abs 3: Ist der Schaden durch Vorsatz oder grobe Fahrlässigkeit des Frachtführers herbeigeführt, kann Ersatz des vollen Schadens gefordert werden: bei feststehendem Vorsatz oder grober Fahrlässigkeit der volle Schaden, bei feststehendem Fehlen der Ersatz nach Abs 1 und 2 (`begrenzt`), sonst unbestimmt (`none`).
    @key p430/abs3 -/
def ersatzbetrag (begrenzterErsatz vollerSchaden : Nat) (vorsatzOderGrobeFahrlaessigkeit : Wertung) : Option Nat :=
  match vorsatzOderGrobeFahrlaessigkeit with
  | .ja => some vollerSchaden
  | .nein => some begrenzterErsatz
  | .offen => none

theorem ersatzbetrag_beispiele :
    ersatzbetrag 600 1000 .ja = some 1000 ∧ ersatzbetrag 600 1000 .nein = some 600 ∧ ersatzbetrag 600 1000 .offen = none := by decide

end AustrianLawLean.UGB.Frachtgeschaeft
