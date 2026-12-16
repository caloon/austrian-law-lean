import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.GesbRBeschluss

/-!
# Gesellschaft bürgerlichen Rechts: Gestaltungsfreiheit, Beteiligung, Zinsen, Nachschuss (§§ 1181 bis 1184 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1181 (`NOR40165228`, „Gestaltungsfreiheit“, unter der Überschrift „2. Abschnitt Rechtsverhältnisse der Gesellschafter untereinander“),
§ 1182 (`NOR40165229`, „Gesellschaftsanteil und Beiträge der Gesellschafter“), § 1183 (`NOR40165230`, „Verzinsungspflicht“),
§ 1184 (`NOR40165231`, „Nachschuss“). Zur Mehrheit nach § 1192 Abs 2 siehe `ABGB.GesbRBeschluss`, zu Gewinn und Verlust `ABGB.GesbRGewinn`, zum Vermögen
`ABGB.GesbRVermoegen`, zu Gründung und Haftung `ABGB.Gesellschaft`.

Zitate:
* **§ 1181 ABGB:** „Die Rechtsverhältnisse der Gesellschafter untereinander richten sich nach dem Gesellschaftsvertrag; die Vorschriften dieses Abschnitts finden nur insoweit Anwendung, als nicht durch den Gesellschaftsvertrag anderes bestimmt ist.“
* **§ 1182 ABGB:** „(1) Der Gesellschaftsanteil ist die Summe der gesellschaftsvertraglichen Rechte und Pflichten eines Gesellschafters gegenüber allen übrigen Gesellschaftern. Ein Gesellschafter kann nicht ohne Zustimmung aller Gesellschafter über seinen Gesellschaftsanteil verfügen. (2) Das Ausmaß der Kapitalbeteiligung der Gesellschafter an der Gesellschaft bestimmt sich nach dem Verhältnis des Wertes der vereinbarten Einlagen (Kapitalanteil). Im Zweifel sind die Gesellschafter zu gleichen Teilen beteiligt. Soweit nichts anderes vereinbart ist, sind die Gesellschafter im gleichen Ausmaß zur Mitwirkung an der Förderung des Gesellschaftszwecks verpflichtet. (3) Der Beitrag eines Gesellschafters kann sich auch auf die Leistung von Diensten beschränken (Arbeitsgesellschafter). Einem solchen Gesellschafter kann im Gesellschaftsvertrag eine Beteiligungsquote zuerkannt werden, so als ob er einen Kapitalanteil geleistet hätte. Andernfalls steht ihm für seine Mitwirkung bloß ein angemessener Betrag des Jahresgewinns zu (§ 1195 Abs. 4).“
* **§ 1183 ABGB:** „(1) Ein Gesellschafter, der seine Geldeinlage nicht zur rechten Zeit einzahlt, eingenommenes Gesellschaftsgeld nicht zur rechten Zeit an das Gesellschaftsvermögen abführt oder unbefugt Geld aus dem Gesellschaftsvermögen entnimmt, hat Zinsen von dem Tag an zu entrichten, an dem die Zahlung oder die Ablieferung hätte geschehen sollen oder die Herausnahme des Geldes erfolgt ist. (2) Die Geltendmachung eines weiteren Schadens ist nicht ausgeschlossen.“
* **§ 1184 ABGB:** „(1) Die Gesellschafter sind nicht verpflichtet, Nachschüsse zur vertraglich zugesagten Einlage zu leisten. (2) Auch ohne Vereinbarung im Gesellschaftsvertrag können die Gesellschafter mit Stimmenmehrheit (§ 1192 Abs. 2) die Leistung von Nachschüssen im Verhältnis ihrer Kapitalanteile beschließen, wenn die Fortführung der Gesellschaft sonst nicht möglich wäre. Ein Gesellschafter, der dem Beschluss nicht zugestimmt hat und den Nachschuss nicht leistet, kann innerhalb angemessener Frist aus der Gesellschaft austreten oder aufgrund einer Klage der übrigen Gesellschafter vom Gericht aus der Gesellschaft ausgeschlossen werden. Auf das Austrittsrecht kann im Vorhinein nicht verzichtet werden. Für die Auseinandersetzung mit dem ausgetretenen oder ausgeschlossenen Gesellschafter und für die Ermittlung seiner Beteiligung an schwebenden Geschäften ist der Zeitpunkt der Beschlussfassung über die Nachschusspflicht maßgeblich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1181 (0 Treffer), § 1182 (13 Treffer, die ersten zehn gelesen), § 1183
(6 Treffer, alle gelesen), § 1184 (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen drei Treffer zu § 1182, VwGH und VfGH.
* **Keine Übernahme:** Die gelesenen Rechtssätze sprechen von „Hauptstamm“, „Beitrag“ und „Erwerbsgesellschaft“ und passen nicht auf den heutigen Text des § 1182
  (Gesellschaftsanteil, Kapitalanteil) und § 1184 (Nachschuss), etwa **OGH RS0022115** (`ECLI:AT:OGH0002:1970:RS0022115`, zu § 1184: der Beitragsbegriff umfasse
  körperliche Sachen, Geld und weitere Gegenstände) und **RS0022116** (`ECLI:AT:OGH0002:1957:RS0022116`, zu § 1182: Einbringung zum Eigentum oder nur zum Gebrauch,
  entscheidend sei die Auslegung des Gesellschaftsvertrages). Für § 1188 stellt **OGH RS0131121** (`ECLI:AT:OGH0002:2016:RS0131121`) den 1. 1. 2015 als Zeitpunkt der
  neuen Fassung fest; die älteren Rechtssätze gehören ersichtlich zur früheren Fassung und werden nicht als Beleg für den heutigen Wortlaut verwendet.
* **Der Gegenstand wandert:** **OGH RS0022122** (`ECLI:AT:OGH0002:1951:RS0022122`, abgefragt unter § 1186) sagt: »Die Abtretung eines Gesellschaftsanteiles an einen Dritten
  ohne Zustimmung der übrigen Gesellschafter ist nach § 1186 ABGB unwirksam, auch wenn dem Dritten die Rechtsnatur der Gesellschaft nicht bekannt war.« Der Gegenstand
  entspricht dem heutigen § 1182 Abs 1 Satz 2; das ist eine **Analogie** des Modells, der Rechtssatz ist zum alten Wortlaut ergangen. **RS0022123** (`ECLI:AT:OGH0002:1976:RS0022123`):
  Die »durch Gesellschaftsvertrag abdingbare Unübertragbarkeit der Mitgliedschaft« beruhe auf dem persönlichen Charakter der Gesellschaft; auch das gehört zum alten Text.

## Befunde

* **§ 1181 (Gestaltungsfreiheit) und die zwingenden Ausnahmen (`abweichung_im_abschnitt_vertrag`, `zwingende_gehen_vor`, `abweichung_ausserhalb_ungeklaert`, `zwingend_katalog`):**
  Eine Abweichung im Gesellschaftsvertrag gilt im 2. Abschnitt, außer bei den ausdrücklich unabdingbaren Bestimmungen (§§ 1184 Abs 2 Satz 4, 1188 Satz 2, 1193 Abs 2 Satz 2, 1194 Abs 2,
  1205 Abs 5, 1209 Abs 2, 1210 Abs 3). Für Paragraphen außerhalb des Abschnitts sagt § 1181 nichts.
* **§ 1182 Abs 2: Gleiche Einlagen ergeben gleiche Teile (`gleiche_einlagen_gleiche_teile`), höhere Einlage nie weniger Anteil (`anteil_monoton`), alle Teile zusammen höchstens das Ganze
  (`teile_zusammen_hoechstens_ganzes`), der einzige Gesellschafter bekommt alles (`alleiniger_gesellschafter_alles`).**
* **§ 1182 Abs 1 Satz 2: Ohne Zustimmung aller Gesellschafter wirkt eine Verfügung über den Gesellschaftsanteil nicht (`verfuegung_ohne_zustimmung_nein`).**
* **§ 1183: Zinsen laufen ab dem Tag, an dem die Zahlung hätte geschehen sollen oder das Geld entnommen wurde, nicht früher (`zinsen_ab_beginn`, `keine_zinsen_vor_beginn`, `zinsbeginn_beispiele`).**
* **§ 1184: Ohne Vertrag nur durch Mehrheitsbeschluss bei Notlage der Fortführung (`nachschuss_ohne_alles_nein`, `nachschuss_vertrag_genuegt`, `nachschuss_beschluss_braucht_notlage`);
  der Überstimmte, der nicht leistet, kann austreten oder ausgeschlossen werden (`austritt_nur_wenn_nicht_zugestimmt`); verteilt wird nach Kapitalanteilen (`nachschuss_hoechstens_gesamt`).**

**Annahmen:** (1) Beträge in ganzen Cent; der Anteil an einem Betrag ist der abgerundete Wert Betrag mal Anteil durch Gesamt. Ob und wohin ein Rest von wenigen Cent fällt, sagt das Gesetz nicht
(siehe unten). (2) Der Wert der vereinbarten Einlagen (§ 1182 Abs 2 Satz 1) wird als natürliche Zahl in Cent geführt; die Bewertung nichtgeldlicher Einlagen ist Eingabe. (3) Ob die Fortführung der
Gesellschaft ohne Nachschuss nicht möglich wäre, ist eine Wertung (`ja`, `nein`, `offen`). (4) Zinsen laufen am Beginntag selbst („von dem Tag an“). Der Zinssatz steht nicht in § 1183; er ist nicht
modelliert (siehe `ABGB.Zinsen`).

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz:**
  * § 1182 Abs 2 Satz 2 sagt „im Zweifel sind die Gesellschafter zu gleichen Teilen beteiligt“. Ob das auch gilt, wenn nur einzelne Einlagen bewertet sind, sagt der Wortlaut nicht; das Modell
    unterscheidet nur „alle bewertet“ (Anteile nach Einlagewert) und „keine bewertet“ (gleiche Teile, `gleiche_einlagen_gleiche_teile`).
  * § 1184 Abs 2 Satz 2 sagt, wer dem Beschluss nicht zugestimmt „und den Nachschuss nicht leistet“, kann austreten. Ob der Beschluss den Überstimmten auch zur Leistung verpflichtet (Pflicht mit
    Austrittsmöglichkeit) oder nur die Austrittslage begründet, ist dem Wortlaut nicht ausdrücklich zu entnehmen; das Modell fragt nur nach der Beschlussmöglichkeit und der Austrittslage.
  * § 1184 Abs 2 Satz 2 nennt eine „angemessene Frist“ für den Austritt; das Modell führt sie nicht (Wertung).
* Die Rundung von Centbeträgen, die Bewertung der Einlagen, die Abfindung des Ausgetretenen (§ 1184 Abs 2 Satz 4: Stichtag der Beschlussfassung; Abfindung nach `ABGB.GesbRNachfolge`), die
  Arbeitsgesellschafter (§ 1182 Abs 3; zum angemessenen Betrag des Jahresgewinns siehe `ABGB.GesbRGewinn`), der Zinssatz (§ 1183), der weitere Schaden (§ 1183 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1181 bis 1184 ABGB | `zwingende_gehen_vor`, `anteil_hoechstens_ganzes`, `teile_zusammen_hoechstens_ganzes`, `zinsen_ab_beginn`, `nachschuss_beschluss_braucht_notlage`

namespace AustrianLawLean.ABGB.GesbRBeteiligung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.GesbRBeschluss (Stimmenstand mehrheit)

/-! ## Gestaltungsfreiheit (§ 1181) und zwingende Bestimmungen -/

/-- Maßgebliche Quelle der Regel. -/
inductive Quelle where
  /-- Es gilt das Gesetz. -/
  | gesetz
  /-- Es gilt der Gesellschaftsvertrag. -/
  | vertrag
  /-- Weder § 1181 noch eine andere Vorschrift im Modell sagt, ob die Abweichung gilt. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Bestimmungen der Gesellschaft bürgerlichen Rechts, die ausdrücklich nicht abbedungen werden können. Die Aufzählung folgt dem Wortlaut (unwirksam, nichtig, Verzicht oder Ausschluss nicht möglich). -/
inductive Zwingend where
  /-- § 1184 Abs 2 Satz 4: Auf das Austrittsrecht kann im Vorhinein nicht verzichtet werden. -/
  | austrittNachschuss
  /-- § 1188 Satz 2: Abweichende Vereinbarungen über die Durchsetzung von Gesellschaftsansprüchen sind unwirksam. -/
  | durchsetzung
  /-- § 1193 Abs 2 Satz 2: Auf das Recht zur Kündigung der Geschäftsführung kann nicht verzichtet werden. -/
  | geschaeftsfuehrungKuendigung
  /-- § 1194 Abs 2: Beschränkung der Kontrollrechte ist unwirksam. -/
  | kontrollrechte
  /-- § 1205 Abs 5: Der Gesellschaftsvertrag kann die Vorschriften über die Fortsetzung mit den Erben nicht ausschließen. -/
  | erbenRechte
  /-- § 1209 Abs 2: Ausschluss oder Erschwerung des Kündigungsrechts ist nichtig (nicht bei Innengesellschaften). -/
  | kuendigungsrecht
  /-- § 1210 Abs 3: Ausschluss oder Beschränkung des Rechts, die gerichtliche Auflösung zu verlangen, ist nichtig. -/
  | gerichtlicheAufloesung
  deriving DecidableEq, Repr

/-- Die Bestimmungen der Aufzählung sind zwingend. Jede Bestimmung außerhalb der Aufzählung ist nicht „ausdrücklich zwingend“ im Sinn des Modells. -/
def Zwingend.alle : List Zwingend :=
  [.austrittNachschuss, .durchsetzung, .geschaeftsfuehrungKuendigung, .kontrollrechte, .erbenRechte, .kuendigungsrecht, .gerichtlicheAufloesung]

/-- § 1181: Die Rechtsverhältnisse der Gesellschafter untereinander richten sich nach dem Gesellschaftsvertrag; die Vorschriften des Abschnitts gelten nur, soweit der Vertrag nichts anderes
bestimmt. `abschnitt2`: Die Vorschrift steht im 2. Abschnitt. `zwingend`: Sie ist ausdrücklich zwingend. `vertragAbweichend`: Der Vertrag bestimmt etwas anderes. -/
def massgeblich (abschnitt2 zwingend vertragAbweichend : Bool) : Quelle :=
  if !vertragAbweichend then .gesetz
  else if zwingend then .gesetz
  else if abschnitt2 then .vertrag
  else .ungeklaert

/-- **Befund (§ 1181):** Im 2. Abschnitt geht der abweichende Gesellschaftsvertrag dem Gesetz vor, soweit die Bestimmung nicht ausdrücklich zwingend ist. -/
theorem abweichung_im_abschnitt_vertrag : massgeblich true false true = .vertrag := rfl

/-- **Befund (§ 1181 mit §§ 1184, 1188, 1193 ff):** Eine ausdrücklich zwingende Bestimmung gilt trotz abweichender Vereinbarung, auch im 2. Abschnitt. -/
theorem zwingende_gehen_vor (a : Bool) : massgeblich a true true = .gesetz := by
  cases a <;> rfl

/-- **Befund (§ 1181):** Außerhalb des Abschnitts und ohne ausdrückliche Anordnung sagt das Modell nicht, ob die Abweichung gilt. -/
theorem abweichung_ausserhalb_ungeklaert : massgeblich false false true = .ungeklaert := rfl

/-- **Befund (§ 1181):** Ohne abweichende Vereinbarung gilt das Gesetz. -/
theorem ohne_abweichung_gesetz (a z : Bool) : massgeblich a z false = .gesetz := by
  cases a <;> cases z <;> rfl

/-- Der Katalog der ausdrücklich zwingenden Bestimmungen enthält sieben Einträge, jeder genau einmal. -/
theorem zwingend_katalog : Zwingend.alle.length = 7 ∧ Zwingend.alle.Nodup := by
  decide

/-! ## Gesellschaftsanteil und Kapitalanteil (§ 1182) -/

/-- § 1182 Abs 2 Satz 1: Anteil an einem Betrag nach dem Verhältnis der Einlagenwerte, in ganzen Cent abgerundet: Betrag mal Einlage durch Gesamteinlagen. -/
def anteilsbetrag (betrag einlage gesamteinlagen : Nat) : Nat := betrag * einlage / gesamteinlagen

/-- § 1182 Abs 1 Satz 2: Ein Gesellschafter kann nicht ohne Zustimmung aller Gesellschafter über seinen Gesellschaftsanteil verfügen. Ergebnis: Ist die Verfügung wirksam möglich? -/
def verfuegungMoeglich (alleGesellschafterStimmenZu : Bool) : Bool := alleGesellschafterStimmenZu

/-- **Befund (§ 1182 Abs 2):** Kein Gesellschafter bekommt mehr als das Ganze. -/
theorem anteil_hoechstens_ganzes (betrag einlage gesamt : Nat) (h : einlage ≤ gesamt) :
    anteilsbetrag betrag einlage gesamt ≤ betrag := by
  unfold anteilsbetrag
  apply Nat.div_le_of_le_mul
  calc betrag * einlage ≤ betrag * gesamt := Nat.mul_le_mul_left _ h
    _ = gesamt * betrag := Nat.mul_comm _ _

/-- **Befund (§ 1182 Abs 2):** Je höher die Einlage, desto nie weniger Anteil. -/
theorem anteil_monoton (betrag a b gesamt : Nat) (h : a ≤ b) :
    anteilsbetrag betrag a gesamt ≤ anteilsbetrag betrag b gesamt :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Befund (§ 1182 Abs 2):** Der einzige Gesellschafter (Einlage gleich Gesamteinlagen) bekommt den ganzen Betrag. -/
theorem alleiniger_gesellschafter_alles (betrag gesamt : Nat) (h : 0 < gesamt) :
    anteilsbetrag betrag gesamt gesamt = betrag :=
  Nat.mul_div_cancel _ h

/-- **Befund (§ 1182 Abs 2):** Die Anteile zweier Gesellschafter zusammen sind höchstens das Ganze (wegen des Abrundens kann ein Rest von wenigen Cent bleiben). -/
theorem teile_zusammen_hoechstens_ganzes (betrag a b : Nat) :
    anteilsbetrag betrag a (a + b) + anteilsbetrag betrag b (a + b) ≤ betrag := by
  unfold anteilsbetrag
  rcases Nat.eq_zero_or_pos (a + b) with h | h
  · rw [h]; simp
  · have h1 : betrag * a / (a + b) + betrag * b / (a + b) ≤ (betrag * a + betrag * b) / (a + b) :=
      Nat.div_add_div_le_add_div
    have h2 : betrag * a + betrag * b = (a + b) * betrag := by rw [← Nat.mul_add, Nat.mul_comm]
    rw [h2, Nat.mul_div_cancel_left _ h] at h1
    exact h1

/-- **Befund (§ 1182 Abs 2 Satz 2):** Haben alle `n` Gesellschafter gleich hohe Einlagen (positiv), ist der Anteil jedes einzelnen derselbe wie bei der Beteiligung „zu gleichen Teilen“, nämlich der
Betrag durch die Zahl der Gesellschafter. -/
theorem gleiche_einlagen_gleiche_teile (betrag n e : Nat) (h : 0 < e) :
    anteilsbetrag betrag e (n * e) = betrag / n := by
  unfold anteilsbetrag
  rw [Nat.mul_comm n e, Nat.mul_comm betrag e]
  exact Nat.mul_div_mul_left _ _ h

/-- **Befund (§ 1182 Abs 1 Satz 2):** Ohne die Zustimmung aller Gesellschafter ist die Verfügung nicht möglich. -/
theorem verfuegung_ohne_zustimmung_nein : verfuegungMoeglich false = false := rfl

/-- Beispiele (Grenzen): 1000 Cent, Einlagen 3 und 7 (gesamt 10): 300 und 700; Einlagen 1 und 2 (gesamt 3): 333 und 666, ein Cent bleibt; drei gleiche Einlagen: je ein Drittel. -/
theorem anteil_beispiele :
    anteilsbetrag 1000 3 10 = 300 ∧ anteilsbetrag 1000 7 10 = 700 ∧
    anteilsbetrag 1000 1 3 = 333 ∧ anteilsbetrag 1000 2 3 = 666 ∧
    anteilsbetrag 900 5 15 = 300 := by
  decide

/-! ## Verzinsungspflicht (§ 1183) -/

/-- Die drei Verstöße des § 1183 Abs 1, mit dem Tag, an dem die Zinsen beginnen. -/
inductive Zahlungsfehler where
  /-- Die Geldeinlage wird nicht zur rechten Zeit eingezahlt; `faelligAm`: der Tag, an dem die Zahlung hätte geschehen sollen. -/
  | einlageVerspaetet (faelligAm : Datum)
  /-- Eingenommenes Gesellschaftsgeld wird nicht zur rechten Zeit abgeführt; `faelligAm`: der Tag, an dem die Ablieferung hätte geschehen sollen. -/
  | abfuehrungVerspaetet (faelligAm : Datum)
  /-- Geld wird unbefugt aus dem Gesellschaftsvermögen entnommen; `entnommenAm`: der Tag der Entnahme. -/
  | unbefugteEntnahme (entnommenAm : Datum)
  deriving DecidableEq, Repr

/-- § 1183 Abs 1: Zinsen sind von dem Tag an zu entrichten, an dem die Zahlung oder Ablieferung hätte geschehen sollen oder die Herausnahme des Geldes erfolgt ist. -/
def zinsbeginn : Zahlungsfehler → Datum
  | .einlageVerspaetet d => d
  | .abfuehrungVerspaetet d => d
  | .unbefugteEntnahme d => d

/-- Laufen am Stichtag Zinsen? Ja, vom Beginntag an (Annahme 4). -/
def zinsenLaufen (z : Zahlungsfehler) (stichtag : Datum) : Bool := Datum.le (zinsbeginn z) stichtag

/-- **Befund (§ 1183 Abs 1):** Am Beginntag selbst laufen die Zinsen. -/
theorem zinsen_ab_beginn (z : Zahlungsfehler) : zinsenLaufen z (zinsbeginn z) = true := by
  simp [zinsenLaufen, Datum.le]

/-- **Befund (§ 1183 Abs 1):** Vor dem Beginntag laufen keine Zinsen. -/
theorem keine_zinsen_vor_beginn (z : Zahlungsfehler) (stichtag : Datum) (h : Datum.lt stichtag (zinsbeginn z) = true) :
    zinsenLaufen z stichtag = false :=
  Datum.le_eq_false_of_lt _ _ h

/-- Beispiele (Grenzen): Fälligkeit am 1. 3. 2027: am 28. 2. keine Zinsen, am 1. 3. und am 2. 3. Zinsen; eine Entnahme am 15. 6. 2027 verzinst ab dem 15. 6. -/
theorem zinsbeginn_beispiele :
    zinsenLaufen (.einlageVerspaetet ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = false ∧
    zinsenLaufen (.einlageVerspaetet ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = true ∧
    zinsenLaufen (.abfuehrungVerspaetet ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = true ∧
    zinsbeginn (.unbefugteEntnahme ⟨2027, 6, 15⟩) = ⟨2027, 6, 15⟩ := by
  decide +kernel

/-! ## Nachschuss (§ 1184) -/

/-- § 1184 Abs 1 und 2 Satz 1: Eine Nachschusspflicht besteht aus dem Gesellschaftsvertrag (Abs 1 Satz 1 sagt: keine Pflicht „zur vertraglich zugesagten Einlage“, also nur durch Vereinbarung, § 1181)
oder durch einen Mehrheitsbeschluss, wenn die Fortführung der Gesellschaft sonst nicht möglich wäre. -/
def nachschussPflicht (vertraglichVereinbart : Bool) (beschlussGefasst : Bool) (fortfuehrungSonstUnmoeglich : Wertung) : Wertung :=
  if vertraglichVereinbart then .ja else (ofBool beschlussGefasst).und fortfuehrungSonstUnmoeglich

/-- § 1184 Abs 2 Satz 1: Der Beschluss über Nachschüsse braucht die Stimmenmehrheit (§ 1192 Abs 2). Ergebnis: Ist er mit dem Stimmenstand (Gewicht der Ja- und Nein-Stimmen) gefasst? -/
def beschlussGefasst (st : Stimmenstand) : Bool := mehrheit st

/-- § 1184 Abs 2 Satz 2: Ein Gesellschafter, der dem Beschluss nicht zugestimmt hat und den Nachschuss nicht leistet, kann austreten oder ausgeschlossen werden. Ergebnis: Besteht diese Lage
(unter dem Vorbehalt der angemessenen Frist, nicht modelliert)? -/
def austrittslage (nachschussPflichtig : Wertung) (zugestimmt nachschussGeleistet : Bool) : Wertung :=
  nachschussPflichtig.und (ofBool (!zugestimmt && !nachschussGeleistet))

/-- § 1184 Abs 2 Satz 1: Die Nachschüsse werden im Verhältnis der Kapitalanteile beschlossen: Anteil eines Gesellschafters am Gesamtnachschuss. -/
def nachschussAnteil (gesamtnachschuss kapitalanteil gesamtkapital : Nat) : Nat :=
  anteilsbetrag gesamtnachschuss kapitalanteil gesamtkapital

/-- **Befund (§ 1184 Abs 1):** Ohne Vertrag und ohne Beschluss gibt es keine Nachschusspflicht, gleich wie die Lage der Gesellschaft ist. -/
theorem nachschuss_ohne_alles_nein (w : Wertung) : nachschussPflicht false false w = .nein := by
  cases w <;> rfl

/-- **Befund (§ 1184 Abs 1, § 1181):** Eine vertragliche Vereinbarung genügt, auch ohne Beschluss und ohne Notlage. -/
theorem nachschuss_vertrag_genuegt (b : Bool) (w : Wertung) : nachschussPflicht true b w = .ja := by
  cases b <;> cases w <;> rfl

/-- **Befund (§ 1184 Abs 2 Satz 1):** Ohne Vertrag genügt der Beschluss nur, wenn die Fortführung sonst nicht möglich wäre. -/
theorem nachschuss_beschluss_braucht_notlage :
    nachschussPflicht false true .nein = .nein ∧ nachschussPflicht false true .ja = .ja ∧
    nachschussPflicht false true .offen = .offen := by
  decide

/-- **Befund (§ 1184 Abs 2 Satz 2):** Wer dem Beschluss zugestimmt hat oder den Nachschuss leistet, hat kein Austrittsrecht aus dieser Lage. -/
theorem austritt_nur_wenn_nicht_zugestimmt (p : Wertung) (g : Bool) :
    austrittslage p true g = .nein ∧ austrittslage p false true = .nein := by
  cases p <;> cases g <;> decide

/-- **Befund (§ 1184 Abs 2):** Die Nachschussanteile zweier Gesellschafter zusammen übersteigen den Gesamtnachschuss nicht. -/
theorem nachschuss_hoechstens_gesamt (gesamt a b : Nat) :
    nachschussAnteil gesamt a (a + b) + nachschussAnteil gesamt b (a + b) ≤ gesamt :=
  teile_zusammen_hoechstens_ganzes gesamt a b

/-- Beispiele: Eine Nachschusspflicht entsteht durch Beschluss mit 60 gegen 40 Gewicht bei Notlage; bei Gleichstand nicht; der Überstimmte, der nicht leistet, kann austreten. -/
theorem nachschuss_beispiele :
    nachschussPflicht false (beschlussGefasst ⟨60, 40⟩) .ja = .ja ∧
    nachschussPflicht false (beschlussGefasst ⟨50, 50⟩) .ja = .nein ∧
    austrittslage .ja false false = .ja ∧ austrittslage .ja false true = .nein ∧
    nachschussAnteil 1000 60 100 = 600 := by
  decide

end AustrianLawLean.ABGB.GesbRBeteiligung
