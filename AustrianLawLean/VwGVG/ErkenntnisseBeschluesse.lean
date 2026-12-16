import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen

/-!
# Erkenntnisse, Verkündung, Belehrung und Beschlüsse (§§ 28 bis 31 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 28 (`NOR40196850`), § 29 (`NOR40189041`), § 30 (`NOR40189042`), § 31 (`NOR40205675`).

Zitate:
* **§ 28 VwGVG:**
  * § 28 Abs 1: „Sofern die Beschwerde nicht zurückzuweisen oder das Verfahren einzustellen ist, hat das Verwaltungsgericht die Rechtssache durch Erkenntnis zu erledigen.“
  * § 28 Abs 2 Satz 1: „Über Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG hat das Verwaltungsgericht dann in der Sache selbst zu entscheiden, wenn“
  * § 28 Abs 2 Z 1: „der maßgebliche Sachverhalt feststeht oder“
  * § 28 Abs 2 Z 2: „die Feststellung des maßgeblichen Sachverhalts durch das Verwaltungsgericht selbst im Interesse der Raschheit gelegen oder mit einer erheblichen Kostenersparnis verbunden ist.“
  * § 28 Abs 3 Satz 1: „Liegen die Voraussetzungen des Abs. 2 nicht vor, hat das Verwaltungsgericht im Verfahren über Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG in der Sache selbst zu entscheiden, wenn die Behörde dem nicht bei der Vorlage der Beschwerde unter Bedachtnahme auf die wesentliche Vereinfachung oder Beschleunigung des Verfahrens widerspricht.“
  * § 28 Abs 3 Satz 2: „Hat die Behörde notwendige Ermittlungen des Sachverhalts unterlassen, so kann das Verwaltungsgericht den angefochtenen Bescheid mit Beschluss aufheben und die Angelegenheit zur Erlassung eines neuen Bescheides an die Behörde zurückverweisen.“
  * § 28 Abs 3 Satz 3: „Die Behörde ist hiebei an die rechtliche Beurteilung gebunden, von welcher das Verwaltungsgericht bei seinem Beschluss ausgegangen ist.“
  * § 28 Abs 4 Satz 1: „Hat die Behörde bei ihrer Entscheidung Ermessen zu üben, hat das Verwaltungsgericht, wenn es nicht gemäß Abs. 2 in der Sache selbst zu entscheiden hat und wenn die Beschwerde nicht zurückzuweisen oder abzuweisen ist, den angefochtenen Bescheid mit Beschluss aufzuheben und die Angelegenheit zur Erlassung eines neuen Bescheides an die Behörde zurückzuverweisen.“
  * § 28 Abs 4 Satz 2: „Die Behörde ist hiebei an die rechtliche Beurteilung gebunden, von welcher das Verwaltungsgericht bei seinem Beschluss ausgegangen ist.“
  * § 28 Abs 5: „Hebt das Verwaltungsgericht den angefochtenen Bescheid auf, sind die Behörden verpflichtet, in der betreffenden Rechtssache mit den ihnen zu Gebote stehenden rechtlichen Mitteln unverzüglich den der Rechtsanschauung des Verwaltungsgerichtes entsprechenden Rechtszustand herzustellen.“
  * § 28 Abs 6 Satz 1: „Ist im Verfahren wegen Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt gemäß Art. 130 Abs. 1 Z 2 B-VG eine Beschwerde nicht zurückzuweisen oder abzuweisen, so hat das Verwaltungsgericht die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt für rechtswidrig zu erklären und gegebenenfalls aufzuheben.“
  * § 28 Abs 6 Satz 2: „Dauert die für rechtswidrig erklärte Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt noch an, so hat die belangte Behörde unverzüglich den der Rechtsanschauung des Verwaltungsgerichtes entsprechenden Zustand herzustellen.“
  * § 28 Abs 7 Satz 1: „Im Verfahren über Beschwerden wegen Verletzung der Entscheidungspflicht gemäß Art. 130 Abs. 1 Z 3 B-VG kann das Verwaltungsgericht sein Erkenntnis vorerst auf die Entscheidung einzelner maßgeblicher Rechtsfragen beschränken und der Behörde auftragen, den versäumten Bescheid unter Zugrundelegung der hiermit festgelegten Rechtsanschauung binnen bestimmter, acht Wochen nicht übersteigender Frist zu erlassen.“
  * § 28 Abs 7 Satz 2: „Kommt die Behörde dem Auftrag nicht nach, so entscheidet das Verwaltungsgericht über die Beschwerde durch Erkenntnis in der Sache selbst, wobei es auch das sonst der Behörde zustehende Ermessen handhabt.“
* **§ 29 VwGVG:**
  * § 29 Abs 1 Satz 1: „Die Erkenntnisse sind im Namen der Republik zu verkünden und auszufertigen.“
  * § 29 Abs 1 Satz 2: „Sie sind zu begründen.“
  * § 29 Abs 2: „Hat eine Verhandlung in Anwesenheit von Parteien stattgefunden, so hat in der Regel das Verwaltungsgericht das Erkenntnis mit den wesentlichen Entscheidungsgründen sogleich zu verkünden.“
  * § 29 Abs 2a Satz 1: „Das Verwaltungsgericht hat im Fall einer mündlichen Verkündung die Niederschrift den zur Erhebung einer Revision beim Verwaltungsgerichtshof oder einer Beschwerde beim Verfassungsgerichtshof legitimierten Parteien und Organen auszufolgen oder zuzustellen.“
  * § 29 Abs 2a Satz 2: „Der Niederschrift ist eine Belehrung anzuschließen:“
  * § 29 Abs 2a Z 1: „über das Recht, binnen zwei Wochen nach Ausfolgung bzw. Zustellung der Niederschrift eine Ausfertigung gemäß Abs. 4 zu verlangen;“
  * § 29 Abs 2a Z 2: „darüber, dass ein Antrag auf Ausfertigung des Erkenntnisses gemäß Abs. 4 eine Voraussetzung für die Zulässigkeit der Revision beim Verwaltungsgerichtshof und der Beschwerde beim Verfassungsgerichtshof darstellt.“
  * § 29 Abs 2b Satz 1: „Ist das Erkenntnis bereits einer Partei verkündet worden, kann ein Antrag auf Ausfertigung des Erkenntnisses gemäß Abs. 4 bereits ab dem Zeitpunkt gestellt werden, in dem der Antragsteller von dem Erkenntnis Kenntnis erlangt hat.“
  * § 29 Abs 2b Satz 2: „Ein Antrag auf Ausfertigung des Erkenntnisses gemäß Abs. 4 ist den übrigen Antragsberechtigten zuzustellen.“
  * § 29 Abs 3 Satz 1: „Die Verkündung des Erkenntnisses entfällt, wenn“
  * § 29 Abs 3 Z 1: „eine Verhandlung nicht durchgeführt (fortgesetzt) worden ist oder“
  * § 29 Abs 3 Z 2: „das Erkenntnis nicht sogleich nach Schluss der mündlichen Verhandlung gefasst werden kann“
  * § 29 Abs 3 Schlussteil: „und jedermann die Einsichtnahme in das Erkenntnis gewährleistet ist.“
  * § 29 Abs 4 Satz 1: „Den Parteien ist eine schriftliche Ausfertigung des Erkenntnisses zuzustellen.“
  * § 29 Abs 4 Satz 2: „Eine schriftliche Ausfertigung des Erkenntnisses ist in den in Art. 132 Abs. 1 Z 2 B-VG genannten Rechtssachen auch dem zuständigen Bundesminister zuzustellen.“
  * § 29 Abs 5 Satz 1: „Wird auf die Revision beim Verwaltungsgerichtshof und die Beschwerde beim Verfassungsgerichtshof von den Parteien verzichtet oder nicht binnen zwei Wochen nach Ausfolgung bzw. Zustellung der Niederschrift gemäß Abs. 2a eine Ausfertigung des Erkenntnisses gemäß Abs. 4 von mindestens einem der hiezu Berechtigten beantragt, so kann das Erkenntnis in gekürzter Form ausgefertigt werden.“
  * § 29 Abs 5 Satz 2: „Die gekürzte Ausfertigung hat den Spruch sowie einen Hinweis auf den Verzicht oder darauf, dass eine Ausfertigung des Erkenntnisses gemäß Abs. 4 nicht beantragt wurde, zu enthalten.“
* **§ 30 VwGVG:**
  * § 30 Satz 1: „Jedes Erkenntnis hat eine Belehrung über die Möglichkeit der Erhebung einer Beschwerde beim Verfassungsgerichtshof und einer ordentlichen oder außerordentlichen Revision beim Verwaltungsgerichtshof zu enthalten.“
  * § 30 Satz 2: „Das Verwaltungsgericht hat ferner hinzuweisen:“
  * § 30 Z 1: „auf die bei der Einbringung einer solchen Beschwerde bzw. Revision einzuhaltenden Fristen;“
  * § 30 Z 2: „auf die gesetzlichen Erfordernisse der Einbringung einer solchen Beschwerde bzw. Revision durch einen bevollmächtigten Rechtsanwalt;“
  * § 30 Z 3: „auf die für eine solche Beschwerde bzw. Revision zu entrichtenden Eingabengebühren;“
  * § 30 Z 4: „auf die Möglichkeit, auf die Revision beim Verwaltungsgerichtshof und die Beschwerde beim Verfassungsgerichtshof zu verzichten, und die Folgen des Verzichts.“
* **§ 31 VwGVG:**
  * § 31 Abs 1: „Soweit nicht ein Erkenntnis zu fällen ist, erfolgen die Entscheidungen und Anordnungen durch Beschluss.“
  * § 31 Abs 2: „An seine Beschlüsse ist das Verwaltungsgericht insoweit gebunden, als sie nicht nur verfahrensleitend sind.“
  * § 31 Abs 3 Satz 1: „Auf die Beschlüsse des Verwaltungsgerichtes sind § 29 Abs. 1 zweiter Satz, 2a, 2b, 4 und 5, § 30, § 38a Abs. 3 und § 50 Abs. 3 sinngemäß anzuwenden.“
  * § 31 Abs 3 Satz 2: „Dies gilt nicht für verfahrensleitende Beschlüsse.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 28 (1 Treffer), § 29 (0), § 30 (0), § 31 (0). Nicht abgefragt: VwGH und
VfGH. Zu § 28 (Sachentscheidung oder Zurückverweisung) und zu § 29 (Revisionsvoraussetzung des Antrags auf Ausfertigung) wäre die
VwGH-Rechtsprechung zu suchen; sie ist hier nicht abgefragt, das Modell stützt sich auf den Wortlaut.
* § 28, OGH **RS0130586** (`ECLI:AT:OGH0002:2015:RS0130586`, 1Ob127/15f; 5Ob103/22s; 2023-01-26): »Liegt bereits ein Erkenntnis eines
  Verwaltungsgerichts vor, stellt sich nicht mehr die Frage nach der Rechtskraft des bei diesem angefochtenen Bescheids und einer
  allfälligen Bindung daran, sondern jene nach der Rechtskraft und damit der Bindungswirkung des verwaltungsgerichtlichen Erkenntnisses,
  das an die Stelle des angefochtenen Bescheids getreten ist.« Einordnung: Das ist eine Aussage über die Wirkung des Erkenntnisses
  im Zivilverfahren (Bindung der Zivilgerichte). Sie geht über den Wortlaut des § 28 hinaus; das Modell bildet nur ab, an welchen Gegenstand sich
  die Frage der Bindung richtet (`bindungsgegenstand`).

## Spannungen

**Wortlautfragen, die das Modell nicht entscheidet:**
* **§ 28 Abs 3 Satz 1 gegen Abs 4 (Ermessen):** Abs 3 Satz 1 verlangt die Sachentscheidung, wenn die Voraussetzungen des Abs 2 nicht
  vorliegen und die Behörde nicht widerspricht. Abs 4 verlangt bei Ermessen der Behörde in denselben Fällen Aufhebung und
  Zurückverweisung. Das Modell liest Abs 4 als besondere Regel, die Abs 3 Satz 1 bei Ermessen vorgeht,
  außer die Beschwerde ist abzuweisen oder zurückzuweisen: Das nimmt Abs 4 Satz 1 ausdrücklich aus, dann gilt Abs 3 Satz 1
  (`sache_selbst_ohne_ermessen`, `ermessen_geht_vor`, `erledigung_beispiele`).
* **§ 28 Abs 3 Satz 1 gegen Satz 2:** Satz 1 verpflichtet zur Sachentscheidung, Satz 2 erlaubt bei unterlassenen Ermittlungen die
  Aufhebung. Das Modell führt beides als getrennte Wertungen (`aufhebungMoeglich` neben `sacheSelbst`).
* **§ 29 Abs 5 „von mindestens einem der hiezu Berechtigten“:** Die Berechtigten ergeben sich aus Abs 2a; das Modell bekommt die
  Antragstage als Liste und verlangt, dass ein Antrag am oder vor dem Fristende liegt.
* **§ 29 Abs 2 „in der Regel“:** Die Verkündung ist die Regel; wann die Ausnahme gilt, sagt der Wortlaut (außer Abs 3) nicht. Das
  Modell nennt den Ausgang `inDerRegel`, nicht „muss“.
* **§ 31 Abs 2 „insoweit“:** Bei verfahrensleitenden Beschlüssen ist das Verwaltungsgericht nicht gebunden; das Modell liest das als
  Grenze der Bindung.

## Befunde

* **Sachentscheidung oder Zurückverweisung (`erledigung_beispiele`, `sache_selbst_ohne_ermessen`, `ermessen_geht_vor`):** Steht
  der Sachverhalt fest oder ist die Feststellung im Interesse der Raschheit oder mit erheblicher Kostenersparnis verbunden, wird in der Sache
  selbst entschieden (Abs 2), sonst auch, wenn die Behörde nicht widerspricht, es sei denn, sie hat Ermessen und die Beschwerde ist nicht abzuweisen (Abs 4); wurden notwendige
  Ermittlungen unterlassen, kann aufgehoben werden.
* **Zwangsgewalt (`rechtswidrig_beispiele`, `herstellung_beispiele`):** Das Gericht erklärt sie für rechtswidrig und hebt sie
  gegebenenfalls auf; dauert sie an, hat die Behörde den Zustand herzustellen.
* **Säumnisbeschwerde (`auftragsfrist_grenze`):** Die Frist für den Auftrag an die Behörde darf acht Wochen nicht übersteigen (56
  Tage ja, 57 nein); erfüllt die Behörde den Auftrag nicht, entscheidet das Gericht selbst.
* **Verkündung und Ausfertigung (`verkuendung_beispiele`, `ausfertigung_frist_beispiele`, `gekuerzt_beispiele`):** Die Verkündung
  entfällt unter den Voraussetzungen des Abs 3; der Antrag auf Ausfertigung ist binnen zwei Wochen zu stellen; die gekürzte
  Ausfertigung ist zulässig bei Verzicht oder wenn kein Berechtigter binnen der Frist eine Ausfertigung beantragt.
* **Belehrung (`belehrung_beispiele`, `belehrung_erforderlich_beispiele`):** Jedes Erkenntnis braucht die Belehrung mit den vier
  Hinweisen; bei Beschlüssen gilt das sinngemäß, nicht bei verfahrensleitenden.
* **Beschlüsse (`form_beispiele`, `bindung_beispiele`, `beschluss_vorschriften_beispiele`):** Wo kein Erkenntnis zu fällen ist, entscheidet
  das Gericht durch Beschluss; nicht verfahrensleitende Beschlüsse binden es.

**Annahmen:** Die Wertungen (Sachverhalt steht fest, Raschheit, Widerspruch, unterlassene Ermittlungen, Zurück- oder Abweisung) entscheidet der
Aufrufer. Tage sind Tageszahlen (`AVG/Fristen.lean`).

## Nicht modelliert

* Der Inhalt der rechtlichen Beurteilung und die Reichweite der Bindung der Behörde (§ 28 Abs 3 Satz 3, Abs 4 Satz 2).
* Verfahren der Zustellung der Ausfertigung (§ 29 Abs 2b Satz 2, Abs 4 im Einzelnen) und des Wegs der Erkenntnisse (Verkündung vor
  Ort).
* @nicht-modelliert p28/abs3/satz3: Bindung der Behörde an die rechtliche Beurteilung des Beschlusses: Rechtsfolge ohne Frist, Zahl oder Ausnahme; der Inhalt der Beurteilung ist nicht Teil des Modells.
* @nicht-modelliert p28/abs4/satz2: Bindung der Behörde an die rechtliche Beurteilung des Beschlusses: Rechtsfolge ohne Frist, Zahl oder Ausnahme; der Inhalt der Beurteilung ist nicht Teil des Modells.
* @nicht-modelliert p28/abs5: Pflicht der Behörden, unverzüglich den der Rechtsanschauung entsprechenden Rechtszustand herzustellen: Pflicht ohne Zahl oder Frist; die „rechtlichen Mittel“ stehen in anderen Gesetzen.
* @nicht-modelliert p28/abs7/satz3: Aufhebungsvermerk des RIS („Abs. 8 aufgehoben“), kein Norminhalt.
* @nicht-modelliert p29/abs2b/satz2: Zustellung des Antrags an die übrigen Antragsberechtigten: Vorgang ohne Frist oder Zahl.

## Mutationstest

`tools/mutiere.py`, 16. Dezember 2026: 102 Mutanten, 98 gültig (4 ungültig), alle 98 getötet, keiner überlebt. `rechtswidrig_beispiele` bricht keinen Mutanten; `erkenntnis` und `rechtswidrigErklaeren` haben keinen gültigen Mutanten (einfache Weitergabe bzw. Konstanten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28–31 VwGVG (Erkenntnisse, Beschlüsse) | `ermessen_geht_vor`, `sacheSelbst_monoton`, `aufhebungGeboten_monoton`, `auftragsfrist_grenze`

namespace AustrianLawLean.VwGVG.ErkenntnisseBeschluesse

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Erkenntnisse: Sachentscheidung und Zurückverweisung (§ 28 Abs 1 bis 5) -/

/-- Die Tatsachen und Wertungen für die Entscheidung über eine Beschwerde gegen einen Bescheid (Art 130 Abs 1 Z 1 B-VG). Keine Voreinstellung. -/
structure Lage where
  /-- Die Beschwerde ist zurückzuweisen oder das Verfahren einzustellen (Abs 1; Wertung). -/
  zurueckweisenOderEinstellen : Wertung
  /-- Abs 2 Z 1: Der maßgebliche Sachverhalt steht fest (Wertung). -/
  sachverhaltSteht : Wertung
  /-- Abs 2 Z 2: Die Feststellung des Sachverhalts durch das Gericht liegt im Interesse der Raschheit oder bringt eine erhebliche
      Kostenersparnis (Wertung). -/
  raschheitOderKostenersparnis : Wertung
  /-- Abs 3 Satz 1: Die Behörde widerspricht bei der Vorlage unter Bedachtnahme auf die wesentliche Vereinfachung oder Beschleunigung
      des Verfahrens (Wertung). -/
  behoerdeWiderspricht : Wertung
  /-- Abs 3 Satz 2: Die Behörde hat notwendige Ermittlungen des Sachverhalts unterlassen (Wertung). -/
  ermittlungenUnterlassen : Wertung
  /-- Abs 4: Die Behörde hat bei ihrer Entscheidung Ermessen zu üben. -/
  ermessen : Bool
  /-- Abs 4: Die Beschwerde ist zurückzuweisen oder abzuweisen (Wertung). -/
  zurueckOderAbweisen : Wertung

/-- Hilfsgröße: Ein Erkenntnis ist zu fällen, sofern die Beschwerde nicht zurückzuweisen oder das Verfahren nicht einzustellen ist
    (Abs 1).
    @key p28/abs1 -/
def erkenntnis (l : Lage) : Wertung := Wertung.nicht l.zurueckweisenOderEinstellen

/-- § 28 Abs 2 VwGVG: Die Voraussetzungen der Sachentscheidung: Der Sachverhalt steht fest oder die Feststellung durch das Gericht liegt im
    Interesse der Raschheit oder bringt erhebliche Kostenersparnis (Kleene-`oder`).
    @key p28/abs2/satz1
    @key p28/abs2/z1
    @key p28/abs2/z2 -/
def abs2 (l : Lage) : Wertung := Wertung.oder l.sachverhaltSteht l.raschheitOderKostenersparnis

/-- § 28 Abs 2 und Abs 3 Satz 1 VwGVG: Das Verwaltungsgericht hat in der Sache selbst zu entscheiden, wenn ein Erkenntnis zu fällen ist und die
    Voraussetzungen des Abs 2 vorliegen, oder sie nicht vorliegen und die Behörde nicht widerspricht (Abs 3 Satz 1); bei
    Ermessen der Behörde geht Abs 4 vor, außer die Beschwerde ist abzuweisen oder zurückzuweisen: Diesen Fall nimmt Abs 4 Satz 1
    ausdrücklich aus, dann gilt Abs 3 Satz 1 (Lesart, siehe Spannungen).
    @key p28/abs3/satz1 -/
def sacheSelbst (l : Lage) : Wertung :=
  Wertung.und (erkenntnis l)
    (Wertung.oder (abs2 l)
      (Wertung.und (Wertung.nicht l.behoerdeWiderspricht) (Wertung.oder (Wertung.ofBool (!l.ermessen)) l.zurueckOderAbweisen)))

/-- § 28 Abs 4 Satz 1 VwGVG: Hat die Behörde Ermessen zu üben, ist der Bescheid mit Beschluss aufzuheben und die Angelegenheit zurückzuverweisen,
    wenn nicht nach Abs 2 in der Sache selbst zu entscheiden ist und die Beschwerde nicht zurückzuweisen oder abzuweisen ist.
    @key p28/abs4/satz1 -/
def aufhebungGeboten (l : Lage) : Wertung :=
  Wertung.und (erkenntnis l)
    (Wertung.und (Wertung.ofBool l.ermessen) (Wertung.und (Wertung.nicht (abs2 l)) (Wertung.nicht l.zurueckOderAbweisen)))

/-- § 28 Abs 3 Satz 2 VwGVG: Hat die Behörde notwendige Ermittlungen des Sachverhalts unterlassen, kann das Gericht den Bescheid mit
    Beschluss aufheben und zurückverweisen, wenn die Voraussetzungen des Abs 2 nicht vorliegen.
    @key p28/abs3/satz2 -/
def aufhebungMoeglich (l : Lage) : Wertung :=
  Wertung.und (erkenntnis l) (Wertung.und (Wertung.nicht (abs2 l)) l.ermittlungenUnterlassen)

/-- Beispiel: Ein Erkenntnis ist zu fällen, nichts spricht für die Sachentscheidung nach Abs 2, die Behörde widerspricht nicht, es gibt
    kein Ermessen und keine unterlassenen Ermittlungen (ausdrücklich gesetzte Annahmen). -/
def muster : Lage where
  zurueckweisenOderEinstellen := .nein
  sachverhaltSteht := .nein
  raschheitOderKostenersparnis := .nein
  behoerdeWiderspricht := .nein
  ermittlungenUnterlassen := .nein
  ermessen := false
  zurueckOderAbweisen := .nein

/-- Befund (Abs 2): Steht der Sachverhalt fest, wird in der Sache selbst entschieden, auch wenn die Behörde widerspricht oder Ermessen hat. -/
theorem sache_selbst_bei_abs2 :
    sacheSelbst { muster with sachverhaltSteht := .ja, behoerdeWiderspricht := .ja, ermessen := true } = .ja ∧
    sacheSelbst { muster with raschheitOderKostenersparnis := .ja, behoerdeWiderspricht := .ja } = .ja := by
  decide

/-- Befund (Abs 3 Satz 1): Ohne Ermessen und ohne Voraussetzungen des Abs 2 entscheidet das Gericht in der Sache, wenn die Behörde nicht
    widerspricht. -/
theorem sache_selbst_ohne_ermessen : sacheSelbst muster = .ja ∧ sacheSelbst { muster with behoerdeWiderspricht := .ja } = .nein := by
  decide

/-- Befund (Abs 4 gegen Abs 3 Satz 1): Bei Ermessen und ohne Abs 2 ist die Aufhebung geboten und die Sachentscheidung nicht, auch wenn
    die Behörde nicht widerspricht. -/
theorem ermessen_geht_vor :
    aufhebungGeboten { muster with ermessen := true } = .ja ∧ sacheSelbst { muster with ermessen := true } = .nein := by
  decide

/-- Beispiele (alle Ausgänge): Kein Erkenntnis (Zurückweisung): nichts davon; Abs 3 Satz 2: Aufhebung möglich bei unterlassenen
    Ermittlungen; Abs 4: nicht bei Abweisung, dann Sachentscheidung nach Abs 3 Satz 1 (beidseitig mit Nichtabweisung); offener Sachverhalt: offen. -/
theorem erledigung_beispiele :
    sacheSelbst { muster with zurueckweisenOderEinstellen := .ja, sachverhaltSteht := .ja } = .nein ∧
    aufhebungMoeglich { muster with ermittlungenUnterlassen := .ja } = .ja ∧
    aufhebungMoeglich { muster with ermittlungenUnterlassen := .ja, sachverhaltSteht := .ja } = .nein ∧
    aufhebungGeboten { muster with ermessen := true, zurueckOderAbweisen := .ja } = .nein ∧
    sacheSelbst { muster with ermessen := true, zurueckOderAbweisen := .ja } = .ja ∧
    sacheSelbst { muster with ermessen := true, zurueckOderAbweisen := .nein } = .nein ∧
    sacheSelbst { muster with ermessen := true, zurueckOderAbweisen := .offen } = .offen ∧
    sacheSelbst { muster with ermessen := true, zurueckOderAbweisen := .ja, behoerdeWiderspricht := .ja } = .nein ∧
    sacheSelbst { muster with sachverhaltSteht := .offen, behoerdeWiderspricht := .ja } = .offen ∧
    aufhebungMoeglich { muster with sachverhaltSteht := .offen, ermittlungenUnterlassen := .ja } = .offen := by
  decide

/-- **Satz (Monotonie der Sachentscheidung):** Werden die Wertungen der Lage entschieden (bei gleichem Ermessen), bleibt jedes
    entschiedene Ergebnis gleich. -/
theorem sacheSelbst_monoton (l l' : Lage) (hm : l.ermessen = l'.ermessen)
    (h1 : Wertung.Verfeinert l.zurueckweisenOderEinstellen l'.zurueckweisenOderEinstellen)
    (h2 : Wertung.Verfeinert l.sachverhaltSteht l'.sachverhaltSteht)
    (h3 : Wertung.Verfeinert l.raschheitOderKostenersparnis l'.raschheitOderKostenersparnis)
    (h4 : Wertung.Verfeinert l.behoerdeWiderspricht l'.behoerdeWiderspricht)
    (h5 : Wertung.Verfeinert l.zurueckOderAbweisen l'.zurueckOderAbweisen) :
    Wertung.Verfeinert (sacheSelbst l) (sacheSelbst l') := by
  unfold sacheSelbst erkenntnis abs2
  exact Wertung.und_mono (Wertung.nicht_mono h1)
    (Wertung.oder_mono (Wertung.oder_mono h2 h3)
      (Wertung.und_mono (Wertung.nicht_mono h4)
        (Wertung.oder_mono (by rw [hm]; exact Wertung.verfeinert_refl _) h5)))

/-- **Satz (Monotonie der gebotenen Aufhebung).** -/
theorem aufhebungGeboten_monoton (l l' : Lage) (hm : l.ermessen = l'.ermessen)
    (h1 : Wertung.Verfeinert l.zurueckweisenOderEinstellen l'.zurueckweisenOderEinstellen)
    (h2 : Wertung.Verfeinert l.sachverhaltSteht l'.sachverhaltSteht)
    (h3 : Wertung.Verfeinert l.raschheitOderKostenersparnis l'.raschheitOderKostenersparnis)
    (h4 : Wertung.Verfeinert l.zurueckOderAbweisen l'.zurueckOderAbweisen) :
    Wertung.Verfeinert (aufhebungGeboten l) (aufhebungGeboten l') := by
  unfold aufhebungGeboten erkenntnis abs2
  exact Wertung.und_mono (Wertung.nicht_mono h1)
    (Wertung.und_mono (by rw [hm]; exact Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.nicht_mono (Wertung.oder_mono h2 h3)) (Wertung.nicht_mono h4)))

/-- **Satz (Monotonie der möglichen Aufhebung).** -/
theorem aufhebungMoeglich_monoton (l l' : Lage)
    (h1 : Wertung.Verfeinert l.zurueckweisenOderEinstellen l'.zurueckweisenOderEinstellen)
    (h2 : Wertung.Verfeinert l.sachverhaltSteht l'.sachverhaltSteht)
    (h3 : Wertung.Verfeinert l.raschheitOderKostenersparnis l'.raschheitOderKostenersparnis)
    (h4 : Wertung.Verfeinert l.ermittlungenUnterlassen l'.ermittlungenUnterlassen) :
    Wertung.Verfeinert (aufhebungMoeglich l) (aufhebungMoeglich l') := by
  unfold aufhebungMoeglich erkenntnis abs2
  exact Wertung.und_mono (Wertung.nicht_mono h1)
    (Wertung.und_mono (Wertung.nicht_mono (Wertung.oder_mono h2 h3)) h4)

/-- Woran sich die Frage der Bindung richtet. -/
inductive Bindungsgegenstand where
  /-- Der angefochtene Bescheid (solange kein Erkenntnis vorliegt). -/
  | bescheid
  /-- Das Erkenntnis des Verwaltungsgerichts, das an die Stelle des Bescheids getreten ist. -/
  | erkenntnis
  deriving DecidableEq, Repr

/-- OGH RS0130586: Liegt ein Erkenntnis des Verwaltungsgerichts vor, richtet sich die Frage der Rechtskraft und Bindungswirkung nach
    dem Erkenntnis, nicht mehr nach dem angefochtenen Bescheid. -/
def bindungsgegenstand (erkenntnisLiegtVor : Bool) : Bindungsgegenstand :=
  if erkenntnisLiegtVor then .erkenntnis else .bescheid

/-- Befund (RS0130586). -/
theorem bindungsgegenstand_beispiele :
    bindungsgegenstand true = .erkenntnis ∧ bindungsgegenstand false = .bescheid := by decide

/-! ## Erkenntnisse: Zwangsgewalt und Säumnis (§ 28 Abs 6 und 7) -/

/-- § 28 Abs 6 Satz 1 VwGVG: Ist die Beschwerde gegen die Ausübung von Zwangsgewalt nicht zurückzuweisen oder abzuweisen, ist die Ausübung
    für rechtswidrig zu erklären und gegebenenfalls aufzuheben (`ja`); ist sie zurück- oder abzuweisen, ist das nicht der Fall.
    @key p28/abs6/satz1 -/
def rechtswidrigErklaeren (zurueckOderAbweisen : Wertung) : Wertung := Wertung.nicht zurueckOderAbweisen

/-- Beispiele (Abs 6 Satz 1). -/
theorem rechtswidrig_beispiele :
    rechtswidrigErklaeren .nein = .ja ∧ rechtswidrigErklaeren .ja = .nein ∧ rechtswidrigErklaeren .offen = .offen := by decide

/-- § 28 Abs 6 Satz 2 VwGVG: Dauert die für rechtswidrig erklärte Zwangsgewalt noch an, hat die belangte Behörde unverzüglich den der
    Rechtsanschauung entsprechenden Zustand herzustellen (`some true`); sonst sagt der Satz nichts (`none`).
    @key p28/abs6/satz2 -/
def herstellungspflicht (fuerRechtswidrigErklaert dauertAn : Bool) : Option Bool :=
  if fuerRechtswidrigErklaert && dauertAn then some true else none

/-- Beispiele (Abs 6 Satz 2). -/
theorem herstellung_beispiele :
    herstellungspflicht true true = some true ∧ herstellungspflicht true false = none ∧ herstellungspflicht false true = none := by
  decide

/-- § 28 Abs 7 Satz 1 VwGVG: Im Verfahren über die Säumnisbeschwerde darf das Gericht der Behörde auftragen, den Bescheid binnen einer Frist
    zu erlassen, die acht Wochen (56 Tage) nicht übersteigt.
    @key p28/abs7/satz1 -/
def auftragsfristZulaessig (tage : Nat) : Bool := decide (tage ≤ 56)

/-- Befund (Abs 7 Satz 1, beidseitige Grenzfälle): 56 Tage ja, 57 nein. -/
theorem auftragsfrist_grenze : auftragsfristZulaessig 56 = true ∧ auftragsfristZulaessig 57 = false := by decide

/-- § 28 Abs 7 Satz 2 VwGVG: Kommt die Behörde dem Auftrag nicht nach, entscheidet das Gericht in der Sache selbst und handhabt das
    Ermessen (`some true`); kommt sie ihm nach, sagt der Satz nichts (`none`).
    @key p28/abs7/satz2 -/
def entscheidetSelbstMitErmessen (behoerdeKommtNach : Bool) : Option Bool :=
  if behoerdeKommtNach then none else some true

/-- Befund (Abs 7 Satz 2). -/
theorem auftrag_beispiele : entscheidetSelbstMitErmessen false = some true ∧ entscheidetSelbstMitErmessen true = none := by decide

/-! ## Verkündung und Ausfertigung (§ 29) -/

/-- Angaben, die ein Erkenntnis haben muss (Abs 1). -/
inductive Formmangel where
  /-- Nicht im Namen der Republik verkündet und ausgefertigt (Satz 1). -/
  | nichtImNamenDerRepublik
  /-- Nicht begründet (Satz 2). -/
  | nichtBegruendet
  deriving DecidableEq, Repr

/-- § 29 Abs 1 VwGVG: Die Erkenntnisse sind im Namen der Republik zu verkünden und auszufertigen und zu begründen.
    @key p29/abs1/satz1
    @key p29/abs1/satz2 -/
def formmaengel (imNamenDerRepublik begruendet : Bool) : List Formmangel :=
  (if imNamenDerRepublik then [] else [.nichtImNamenDerRepublik]) ++ (if begruendet then [] else [.nichtBegruendet])

/-- Befund (Abs 1). -/
theorem formmaengel_beispiele :
    formmaengel true true = [] ∧ formmaengel false true = [.nichtImNamenDerRepublik] ∧ formmaengel true false = [.nichtBegruendet] ∧
    formmaengel false false = [.nichtImNamenDerRepublik, .nichtBegruendet] := by decide

/-- Wie das Erkenntnis bekanntzumachen ist. -/
inductive Verkuendung where
  /-- Sogleich mit den wesentlichen Entscheidungsgründen zu verkünden, in der Regel (Abs 2). -/
  | inDerRegel
  /-- Die Verkündung entfällt (Abs 3). -/
  | entfaellt
  /-- Abs 2 und 3 sagen nichts (keine Verhandlung in Anwesenheit von Parteien, aber auch kein Entfall nach Abs 3). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 29 Abs 3 VwGVG: Die Verkündung entfällt, wenn eine Verhandlung nicht durchgeführt oder fortgesetzt worden ist (Z 1) oder das
    Erkenntnis nicht sogleich nach Schluss der Verhandlung gefasst werden kann (Z 2), und jedermann die Einsichtnahme in das Erkenntnis
    gewährleistet ist (Schlussteil).
    @key p29/abs3/satz1
    @key p29/abs3/z1
    @key p29/abs3/z2
    @key p29/abs3/s1 -/
def verkuendungEntfaellt (keineVerhandlung nichtSogleichGefasst einsichtGewaehrleistet : Bool) : Bool :=
  (keineVerhandlung || nichtSogleichGefasst) && einsichtGewaehrleistet

/-- § 29 Abs 2 und 3 VwGVG: Hat eine Verhandlung in Anwesenheit von Parteien stattgefunden, ist das Erkenntnis in der Regel sogleich zu
    verkünden, es sei denn, die Verkündung entfällt nach Abs 3.
    @key p29/abs2 -/
def verkuendung (verhandlungMitParteien keineVerhandlung nichtSogleichGefasst einsichtGewaehrleistet : Bool) : Verkuendung :=
  if verkuendungEntfaellt keineVerhandlung nichtSogleichGefasst einsichtGewaehrleistet then .entfaellt
  else if verhandlungMitParteien then .inDerRegel else .nichtGeregelt

/-- Beispiele (alle Ausgänge): Verhandlung, sofort gefasst: in der Regel verkünden; keine Verhandlung, Einsicht gewährleistet: entfällt;
    ohne gewährleistete Einsicht entfällt es nicht; keine Verhandlung und keine Einsicht: nicht geregelt. -/
theorem verkuendung_beispiele :
    verkuendung true false false true = .inDerRegel ∧ verkuendung false true false true = .entfaellt ∧
    verkuendung true false true true = .entfaellt ∧ verkuendung true false true false = .inDerRegel ∧
    verkuendung false true false false = .nichtGeregelt := by
  decide

/-- Die Belehrung zur Niederschrift (Abs 2a Satz 2). -/
inductive BelehrungNiederschrift where
  /-- Über das Recht, binnen zwei Wochen eine Ausfertigung zu verlangen (Z 1). -/
  | recht
  /-- Darüber, dass der Antrag eine Voraussetzung der Zulässigkeit von Revision und Beschwerde ist (Z 2). -/
  | voraussetzung
  deriving DecidableEq, Repr

/-- § 29 Abs 2a Satz 2 VwGVG: Der Niederschrift ist eine Belehrung über das Antragsrecht und über die Voraussetzung der Zulässigkeit
    anzuschließen. Die Liste nennt die fehlenden Teile.
    @key p29/abs2a/satz1
    @key p29/abs2a/satz2
    @key p29/abs2a/z1
    @key p29/abs2a/z2 -/
def fehlendeBelehrung (rechtAngegeben voraussetzungAngegeben : Bool) : List BelehrungNiederschrift :=
  (if rechtAngegeben then [] else [.recht]) ++ (if voraussetzungAngegeben then [] else [.voraussetzung])

/-- Befund (Abs 2a). -/
theorem belehrung_niederschrift_beispiele :
    fehlendeBelehrung true true = [] ∧ fehlendeBelehrung false true = [.recht] ∧ fehlendeBelehrung true false = [.voraussetzung] := by
  decide

/-- § 29 Abs 2b Satz 1 VwGVG: Ist das Erkenntnis bereits einer Partei verkündet worden, kann der Antrag auf Ausfertigung ab dem Zeitpunkt
    gestellt werden, in dem der Antragsteller von dem Erkenntnis Kenntnis erlangt hat (einschließlich des Tages der Kenntnis).
    @key p29/abs2b/satz1 -/
def antragAusfertigungFruehestens (kenntnis heute : Tag) : Bool := decide (kenntnis ≤ heute)

/-- § 29 Abs 2a Z 1 und Abs 5 VwGVG: Ende der Frist zum Antrag auf Ausfertigung: zwei Wochen nach Ausfolgung bzw. Zustellung der
    Niederschrift (§ 32 Abs 2 und § 33 Abs 2 AVG). -/
def ausfertigungFristEnde (k : Kalender) (zugestellt : Tag) : Tag := fristEndeWochen k zugestellt 2

/-- Befund (Abs 2a, Abs 2b, Abs 5, beidseitige Grenzfälle): Zustellung der Niederschrift am Freitag 4. Dezember 2026: Fristende Freitag
    18. Dezember; am Tag der Kenntnis ist der Antrag möglich, am Tag davor nicht. -/
theorem ausfertigung_frist_beispiele :
    ausfertigungFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2026 12 18 ∧
    antragAusfertigungFruehestens (tagNr 2026 12 4) (tagNr 2026 12 4) = true ∧
    antragAusfertigungFruehestens (tagNr 2026 12 4) (tagNr 2026 12 3) = false := by
  decide

/-- Empfänger der schriftlichen Ausfertigung. -/
inductive Empfaenger where
  /-- Die Parteien (Satz 1). -/
  | parteien
  /-- Der zuständige Bundesminister (Satz 2). -/
  | bundesminister
  deriving DecidableEq, Repr

/-- § 29 Abs 4 VwGVG: Den Parteien ist eine schriftliche Ausfertigung zuzustellen (Satz 1); in den Rechtssachen des Art 132 Abs 1 Z 2 B-VG
    auch dem zuständigen Bundesminister (Satz 2).
    @key p29/abs4/satz1
    @key p29/abs4/satz2 -/
def empfaenger (art132Abs1Z2 : Bool) : List Empfaenger :=
  .parteien :: (if art132Abs1Z2 then [.bundesminister] else [])

/-- Befund (Abs 4). -/
theorem empfaenger_beispiele :
    empfaenger false = [.parteien] ∧ empfaenger true = [.parteien, .bundesminister] := by decide

/-- § 29 Abs 5 Satz 1 VwGVG: Wird auf Revision und Beschwerde von den Parteien verzichtet (`verzichtAller`) oder nicht binnen zwei Wochen nach
    Ausfolgung bzw. Zustellung der Niederschrift von mindestens einem Berechtigten eine Ausfertigung beantragt (`antragTage`), kann das
    Erkenntnis in gekürzter Form ausgefertigt werden. `ja`: möglich; `nein`: ein Antrag liegt rechtzeitig vor; `offen`: die Frist
    läuft noch und kein Antrag liegt vor.
    @key p29/abs5/satz1 -/
def gekuerztMoeglich (k : Kalender) (zugestellt : Tag) (verzichtAller : Bool) (antragTage : List Tag) (heute : Tag) : Wertung :=
  if verzichtAller then .ja
  else if antragTage.any (fun t => decide (t ≤ ausfertigungFristEnde k zugestellt)) then .nein
  else if ausfertigungFristEnde k zugestellt < heute then .ja
  else .offen

/-- § 29 Abs 5 Satz 2 VwGVG: Die gekürzte Ausfertigung hat den Spruch und einen Hinweis auf den Verzicht oder darauf, dass eine Ausfertigung
    nicht beantragt wurde, zu enthalten.
    @key p29/abs5/satz2 -/
def gekuerztVollstaendig (spruch hinweis : Bool) : Bool := spruch && hinweis

/-- Beispiele (alle Ausgänge und beidseitige Grenzfälle): Verzicht: möglich; rechtzeitiger Antrag am Fristende: nicht möglich;
    Antrag am Tag danach zählt nicht; ohne Antrag nach Fristablauf: möglich; ohne Antrag während der Frist: offen; Inhalt. -/
theorem gekuerzt_beispiele :
    gekuerztMoeglich kalender2026 (tagNr 2026 12 4) true [] (tagNr 2026 12 5) = .ja ∧
    gekuerztMoeglich kalender2026 (tagNr 2026 12 4) false [tagNr 2026 12 18] (tagNr 2026 12 30) = .nein ∧
    gekuerztMoeglich kalender2026 (tagNr 2026 12 4) false [tagNr 2026 12 19] (tagNr 2026 12 30) = .ja ∧
    gekuerztMoeglich kalender2026 (tagNr 2026 12 4) false [] (tagNr 2026 12 19) = .ja ∧
    gekuerztMoeglich kalender2026 (tagNr 2026 12 4) false [] (tagNr 2026 12 18) = .offen ∧
    gekuerztVollstaendig true true = true ∧ gekuerztVollstaendig true false = false ∧ gekuerztVollstaendig false true = false := by
  decide

/-! ## Belehrung (§ 30) und Beschlüsse (§ 31) -/

/-- Die Hinweise der Belehrung (§ 30). -/
inductive Hinweis where
  /-- Die Möglichkeit der Beschwerde beim Verfassungsgerichtshof und der Revision beim Verwaltungsgerichtshof (Satz 1). -/
  | moeglichkeit
  /-- Die einzuhaltenden Fristen (Z 1). -/
  | fristen
  /-- Die Einbringung durch einen bevollmächtigten Rechtsanwalt (Z 2). -/
  | rechtsanwalt
  /-- Die zu entrichtenden Eingabengebühren (Z 3). -/
  | eingabengebuehren
  /-- Die Möglichkeit zu verzichten und die Folgen des Verzichts (Z 4). -/
  | verzicht
  deriving DecidableEq, Repr

/-- Welche Hinweise die Belehrung enthält. Keine Voreinstellung. -/
structure Belehrung where
  /-- Möglichkeit von Beschwerde und Revision. -/
  moeglichkeit : Bool
  /-- Fristen. -/
  fristen : Bool
  /-- Rechtsanwalt. -/
  rechtsanwalt : Bool
  /-- Eingabengebühren. -/
  eingabengebuehren : Bool
  /-- Verzicht. -/
  verzicht : Bool
  deriving DecidableEq, Repr

/-- § 30 VwGVG: Jedes Erkenntnis hat eine Belehrung über die Möglichkeit der Beschwerde und der Revision zu enthalten (Satz 1) und hat
    hinzuweisen auf die Fristen (Z 1), das Erfordernis eines bevollmächtigten Rechtsanwalts (Z 2), die Eingabengebühren (Z 3) und
    die Möglichkeit zu verzichten samt Folgen (Z 4). Die Liste nennt die fehlenden Hinweise.
    @key p30/t1/satz1
    @key p30/t1/satz2
    @key p30/z1
    @key p30/z2
    @key p30/z3
    @key p30/z4 -/
def fehlendeHinweise (b : Belehrung) : List Hinweis :=
  (if b.moeglichkeit then [] else [.moeglichkeit]) ++ (if b.fristen then [] else [.fristen]) ++
  (if b.rechtsanwalt then [] else [.rechtsanwalt]) ++ (if b.eingabengebuehren then [] else [.eingabengebuehren]) ++
  (if b.verzicht then [] else [.verzicht])

/-- Befund (§ 30): Vollständig, wenn alle fünf Hinweise enthalten sind; jeder fehlende wird einzeln gemeldet. -/
theorem belehrung_beispiele :
    fehlendeHinweise ⟨true, true, true, true, true⟩ = [] ∧ fehlendeHinweise ⟨false, true, true, true, true⟩ = [.moeglichkeit] ∧
    fehlendeHinweise ⟨true, false, true, true, true⟩ = [.fristen] ∧ fehlendeHinweise ⟨true, true, false, true, true⟩ = [.rechtsanwalt] ∧
    fehlendeHinweise ⟨true, true, true, false, true⟩ = [.eingabengebuehren] ∧
    fehlendeHinweise ⟨true, true, true, true, false⟩ = [.verzicht] := by decide

/-- Die Form einer Entscheidung. -/
inductive Entscheidungsform where
  /-- Erkenntnis. -/
  | erkenntnis
  /-- Beschluss. -/
  | beschluss
  deriving DecidableEq, Repr

/-- § 31 Abs 1 VwGVG: Soweit nicht ein Erkenntnis zu fällen ist, erfolgen die Entscheidungen und Anordnungen durch Beschluss.
    @key p31/abs1 -/
def form (erkenntnisZuFaellen : Bool) : Entscheidungsform := if erkenntnisZuFaellen then .erkenntnis else .beschluss

/-- § 31 Abs 2 VwGVG: An seine Beschlüsse ist das Verwaltungsgericht insoweit gebunden, als sie nicht nur verfahrensleitend sind.
    @key p31/abs2 -/
def gebunden (nurVerfahrensleitend : Bool) : Bool := !nurVerfahrensleitend

/-- Befund (§ 31 Abs 1 und 2). -/
theorem form_beispiele : form true = .erkenntnis ∧ form false = .beschluss := by decide

/-- Befund (§ 31 Abs 2): Verfahrensleitende Beschlüsse binden nicht, andere schon. -/
theorem bindung_beispiele : gebunden true = false ∧ gebunden false = true := by decide

/-- Die Vorschriften, die § 31 Abs 3 Satz 1 sinngemäß auf Beschlüsse anwendet. -/
inductive Vorschrift where
  /-- § 29 Abs 1 zweiter Satz (Begründung). -/
  | p29Abs1Satz2
  /-- § 29 Abs 2a. -/
  | p29Abs2a
  /-- § 29 Abs 2b. -/
  | p29Abs2b
  /-- § 29 Abs 4. -/
  | p29Abs4
  /-- § 29 Abs 5. -/
  | p29Abs5
  /-- § 30. -/
  | p30
  /-- § 38a Abs 3. -/
  | p38aAbs3
  /-- § 50 Abs 3. -/
  | p50Abs3
  deriving DecidableEq, Repr

/-- § 31 Abs 3 VwGVG: Auf Beschlüsse sind die genannten Vorschriften sinngemäß anzuwenden (Satz 1), nicht auf verfahrensleitende Beschlüsse
    (Satz 2).
    @key p31/abs3/satz1
    @key p31/abs3/satz2 -/
def anwendbareVorschriften (verfahrensleitend : Bool) : List Vorschrift :=
  if verfahrensleitend then []
  else [.p29Abs1Satz2, .p29Abs2a, .p29Abs2b, .p29Abs4, .p29Abs5, .p30, .p38aAbs3, .p50Abs3]

/-- Befund (§ 31 Abs 3): Verfahrensleitende Beschlüsse: keine; andere: alle acht, in der Reihenfolge des Gesetzes. -/
theorem beschluss_vorschriften_beispiele :
    anwendbareVorschriften true = [] ∧ (anwendbareVorschriften false).length = 8 ∧
    anwendbareVorschriften false =
      [.p29Abs1Satz2, .p29Abs2a, .p29Abs2b, .p29Abs4, .p29Abs5, .p30, .p38aAbs3, .p50Abs3] := by decide

/-- Ob die Belehrung nach § 30 erforderlich ist: bei Erkenntnissen ja; bei Beschlüssen sinngemäß, außer verfahrensleitend (§ 31 Abs 3). -/
def belehrungErforderlich (f : Entscheidungsform) (verfahrensleitend : Bool) : Bool :=
  match f with
  | .erkenntnis => true
  | .beschluss => decide (Vorschrift.p30 ∈ anwendbareVorschriften verfahrensleitend)

/-- Befund (§ 30 mit § 31 Abs 3): Erkenntnisse und nicht verfahrensleitende Beschlüsse brauchen die Belehrung, verfahrensleitende nicht. -/
theorem belehrung_erforderlich_beispiele :
    belehrungErforderlich .erkenntnis false = true ∧ belehrungErforderlich .beschluss false = true ∧
    belehrungErforderlich .beschluss true = false := by decide

end AustrianLawLean.VwGVG.ErkenntnisseBeschluesse
