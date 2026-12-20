import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Haftungsbeteiligte und Vertreter (§§ 64, 73 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 64 (`NOR40123708`), § 73 (`NOR40050532`).
Der Verteidiger des Beschuldigten (§§ 57 bis 63) steht in `StPO.Verteidiger`; die Opfer und Privatbeteiligten (§§ 65 bis 67) stehen in `StPO.Rechte` und `StPO.Hinterbliebene`.

Das Modul rechnet, **wer Haftungsbeteiligter ist und welche Rechte er hat** (§ 64), und **wer sich vertreten lassen kann und wer als Vertreter bevollmächtigt werden kann** (§ 73).

Zitate:
* **§ 64 StPO:**
  * § 64 Abs 1 Satz 1: „Haftungsbeteiligte sind Personen, die für Geldstrafen, Geldbußen oder für die Kosten des Verfahrens haften, oder die, ohne selbst angeklagt zu sein, vom Verfall, vom erweiterten Verfall oder von der Einziehung einer Sache bedroht sind.“
  * § 64 Abs 1 Satz 2: „Sie haben in der Hauptverhandlung und im Rechtsmittelverfahren, soweit es sich um die Entscheidung über diese vermögensrechtlichen Anordnungen handelt, die Rechte des Angeklagten.“
  * § 64 Abs 2: „Haftungsbeteiligte können ihre Sache selbst führen oder sich vertreten lassen (§ 73).“
* **§ 73 StPO:**
  * § 73 Satz 1: „Vertreter stehen Haftungsbeteiligten, Opfern, Privatbeteiligten, Privatanklägern und Subsidiaranklägern beratend und unterstützend zur Seite.“
  * § 73 Satz 2: „Sie üben, soweit in diesem Gesetz nichts anderes bestimmt wird, die Verfahrensrechte aus, die den Vertretenen zustehen.“
  * § 73 Satz 3: „Als Vertreter kann eine zur Ausübung der Rechtsanwaltschaft berechtigte, eine nach § 25 Abs. 3 SPG anerkannte Opferschutzeinrichtung oder eine sonst geeignete Person bevollmächtigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 64 und § 73 (jeweils mehr als 10 Treffer; die übrigen betreffen überwiegend die frühere Gliederung der StPO und sind nicht abgefragt). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: die Rechtssätze zu § 64 und § 73 in der **früheren Gliederung** (Verfahrens- und Beteiligtenbegriffe vor 2008), die hier nicht gelten.

* **OGH RS0130162** (`ECLI:AT:OGH0002:2015:RS0130162`, 1Ob69/15a, Norm StPO § 64 Abs 1): »Bei den in § 64 Abs 1 StPO angeführten gegenstandsbezogenen Maßnahmen, zu denen auch der Verfall gehört, sollen diejenigen Personen geschützt werden, die entweder ein dingliches Recht an der (in casu für verfallen erklärten und damit in das Eigentum des Bundes übergangenen) Sache haben oder denen obligatorische Rechte auf die Sache zustehen (mwN).« Der Rechtssatz beschreibt den Schutzzweck; er gibt keine Rechenregel (nicht modelliert).
* **OGH RS0130964** (`ECLI:AT:OGH0002:2016:RS0130964`, 14Os34/16f, Norm StPO § 64): »Zwar beschränkt das Gesetz den Verfall nicht auf Vermögenswerte des Täters. Ist aber der letztlich zu ersetzende Vermögenswert anderen Personen zugekommen, sind nur diese (als Haftungsbeteiligte; § 64 StPO) vom Verfallsersatz bedroht.« Das bildet `verfallsersatzBedroht` ab.
* **OGH RS0134837** (`ECLI:AT:OGH0002:2024:RS0134837`, 11Os35/24t, Norm StPO § 73): »Der Verteidiger steht dem Beschuldigten – als Rechtsbeistand – beratend und unterstützend zur Seite; Vertreter stehen – vom Beschuldigten verschiedenen Prozessparteien, nämlich – Haftungsbeteiligten, Opfern, Privatbeteiligten und Subsidiaranklägern beratend und unterstützend zur Seite.« Der Rechtssatz grenzt den Verteidiger (§ 57) vom Vertreter ab: Der Beschuldigte hat einen Verteidiger, keinen Vertreter (`vertreterNachWortlaut`).
* **OGH RS0134836** (`ECLI:AT:OGH0002:2024:RS0134836`, 11Os35/24t, Normen StPO § 57, § 73): »Soweit die StPO nicht anderes bestimmt, übt der Verteidiger die Verfahrensrechte aus, die dem Beschuldigten zustehen; Vertreter üben die Verfahrensrechte aus, die Vertretenen zustehen (§ 73 zweiter Satz StPO).« Das bildet `vertreterUebtRechteAus` ab.
* **OGH RS0129965** (`ECLI:AT:OGH0002:2015:RS0129965`, 15Os158/14w, Norm StPO § 73): »Ungeachtet der Aufzählung in § 73 StPO steht es auch Zeugen zu, sich im Strafverfahren zur Ausübung prozessualer Rechte ‑ wie hier der Abgabe einer Erklärung nach § 159 Abs 2 StPO, aber auch beispielsweise der Einbringung einer Beschwerde nach § 243 Abs 1 StPO ‑ eines Vertreters (in Form eines Rechtsanwalts oder einer sonstigen geeigneten Person) zu bedienen. Dass die Pflicht des Zeugen zur Aussage (§ 154 Abs 2 StPO) hingegen höchstpersönlicher Natur und unvertretbar ist, steht dazu nicht in Widerspruch.« Das bildet `vertretungMoeglich` ab; der Wortlaut allein steht in `vertreterNachWortlaut`.

## Spannungen

### Auch Zeugen können sich vertreten lassen, obwohl § 73 sie nicht nennt
**Art:** Ergänzung

**Wortlaut:** § 73 Satz 1 „Vertreter stehen Haftungsbeteiligten, Opfern, Privatbeteiligten, Privatanklägern und Subsidiaranklägern beratend und unterstützend zur Seite.“ (NOR40050532)

**Rechtsprechung:** OGH RS0129965 (`ECLI:AT:OGH0002:2015:RS0129965`), 2015: »Ungeachtet der Aufzählung in § 73 StPO steht es auch Zeugen zu, sich im Strafverfahren zur Ausübung prozessualer Rechte ‑ wie hier der Abgabe einer Erklärung nach § 159 Abs 2 StPO, aber auch beispielsweise der Einbringung einer Beschwerde nach § 243 Abs 1 StPO ‑ eines Vertreters (in Form eines Rechtsanwalts oder einer sonstigen geeigneten Person) zu bedienen.«

**Modell:** Beide Lesarten stehen nebeneinander: `vertreterNachWortlaut` (die fünf Parteien; für den Zeugen nichts) und `vertretungMoeglich` (auch der Zeuge, außer bei seiner höchstpersönlichen Aussagepflicht; für andere Parteien sagt der Rechtssatz zur Aussage nichts). `zeuge_lesarten_unterscheiden_sich` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Haften‘ oder ‚bedroht‘ (§ 64 Abs 1 Satz 1):** Der Satz definiert den Begriff ‚Haftungsbeteiligte‘ mit zwei Alternativen (Haftung für Geldstrafen, Geldbußen oder Kosten; oder Bedrohung durch Verfall, erweiterten Verfall oder Einziehung, ohne selbst angeklagt zu sein). Beide Merkmale sind Eingaben; wer angeklagt ist und vom Verfall bedroht ist, ist wegen der zweiten Alternative nicht Haftungsbeteiligter, wohl aber, wenn er außerdem haftet.
* **‚Soweit es sich um die Entscheidung über diese vermögensrechtlichen Anordnungen handelt‘ (§ 64 Abs 1 Satz 2):** Die Rechte des Angeklagten stehen dem Haftungsbeteiligten nur in der Hauptverhandlung und im Rechtsmittelverfahren zu; für die übrigen Abschnitte sagt der Satz nichts (‚nicht geregelt‘).
* **‚Sonst geeignete Person‘ (§ 73 Satz 3):** Ob eine Person ‚sonst geeignet‘ ist, ist eine Wertung (Eingabe).

## Befunde

* **Haftungsbeteiligte (`haftungsbeteiligter_beispiele`):** Wer haftet oder, ohne angeklagt zu sein, vom Verfall oder der Einziehung bedroht ist, ist Haftungsbeteiligter; der Angeklagte selbst nicht allein durch die Bedrohung. Er hat in der Hauptverhandlung und im Rechtsmittelverfahren, soweit es um diese Anordnungen geht, die Rechte des Angeklagten, nicht im Ermittlungsverfahren.
* **Verfallsersatz (`haftungsbeteiligter_beispiele`):** Nach RS0130964 ist vom Verfallsersatz nur bedroht, wem der Vermögenswert zugekommen ist.
* **Vertreter (`vertreter_beispiele`, `zeuge_lesarten_unterscheiden_sich`):** Haftungsbeteiligte, Opfer, Privatbeteiligte, Privatankläger und Subsidiarankläger können sich vertreten lassen; der Beschuldigte hat einen Verteidiger. Der Zeuge kann sich nach der Rechtsprechung vertreten lassen, nicht aber bei der Aussage selbst. Als Vertreter kommen Rechtsanwälte, anerkannte Opferschutzeinrichtungen und sonst geeignete Personen in Betracht.

**Annahmen:** Alle Wertungen sind Eingaben. Der Begriff der Anklage und die Rechtsstellung der Opfer und Privatbeteiligten werden nicht gerechnet (siehe `StPO.Rechte`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* Nichts; alle Absätze und Sätze der §§ 64 und 73 sind einer Rechenregel zugeordnet. § 64 Abs 1 Satz 1 bestimmt den Begriff nur mit Eingaben (Haftung, Anklage, Bedrohung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 73 StPO, OGH RS0130964, RS0134836, RS0129965 | `haftungsbeteiligter_beispiele`, `vertreter_beispiele`, `zeuge_lesarten_unterscheiden_sich`

namespace AustrianLawLean.StPO.HaftungsbeteiligteVertreter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 64: Haftungsbeteiligte -/

/-- § 64 Abs 1 Satz 1: Haftungsbeteiligte sind Personen, die für Geldstrafen, Geldbußen oder für die Kosten des Verfahrens haften (`haftet`), oder die, ohne selbst angeklagt zu sein (`angeklagt`), vom Verfall, vom erweiterten Verfall oder von
    der Einziehung einer Sache bedroht sind (`bedroht`). Die Begriffsbestimmung ist erschöpfend („sind“).
    * @key p64/abs1/satz1 -/
def istHaftungsbeteiligter (haftet angeklagt bedroht : Bool) : Bool := haftet || (!angeklagt && bedroht)

/-- Rechtsprechung (RS0130964): Ist der letztlich zu ersetzende Vermögenswert anderen Personen zugekommen, sind nur diese (als Haftungsbeteiligte) vom Verfallsersatz bedroht. Notwendige Bedingung: Wem der Vermögenswert nicht zugekommen ist,
    ist nicht bedroht (`ausgeschlossen`); wem er zugekommen ist, dem sagt der Rechtssatz allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 64. -/
def verfallsersatzBedroht (vermoegenswertZugekommen : Bool) : Ausgang := if vermoegenswertZugekommen then .nichtGeregelt else .ausgeschlossen

/-- § 64 Abs 1 Satz 2: Haftungsbeteiligte haben in der Hauptverhandlung und im Rechtsmittelverfahren, soweit es sich um die Entscheidung über diese vermögensrechtlichen Anordnungen handelt, die Rechte des Angeklagten. Für die
    übrigen Abschnitte oder Gegenstände sagt der Satz nichts (`nichtGeregelt`).
    * @key p64/abs1/satz2 -/
def rechteDesAngeklagten (haftungsbeteiligter inHauptverhandlungOderRechtsmittelverfahren betrifftVermoegensrechtlicheAnordnung : Bool) : Ausgang :=
  if haftungsbeteiligter && inHauptverhandlungOderRechtsmittelverfahren && betrifftVermoegensrechtlicheAnordnung then .besteht else .nichtGeregelt

/-- § 64 Abs 2: Haftungsbeteiligte können ihre Sache selbst führen oder sich vertreten lassen (§ 73). Befugnis (kein Zwang): bei Haftungsbeteiligten `besteht` sie, sonst sagt der Absatz nichts.
    * @key p64/abs2 -/
def sacheSelbstFuehrenOderVertreten (haftungsbeteiligter : Bool) : Ausgang := if haftungsbeteiligter then .besteht else .nichtGeregelt

theorem haftungsbeteiligter_beispiele :
    istHaftungsbeteiligter true false false = true ∧ istHaftungsbeteiligter false false true = true ∧
    istHaftungsbeteiligter false true true = false ∧ istHaftungsbeteiligter true true false = true ∧ istHaftungsbeteiligter false false false = false ∧
    verfallsersatzBedroht false = .ausgeschlossen ∧ verfallsersatzBedroht true = .nichtGeregelt ∧
    rechteDesAngeklagten true true true = .besteht ∧ rechteDesAngeklagten true false true = .nichtGeregelt ∧
    rechteDesAngeklagten true true false = .nichtGeregelt ∧ rechteDesAngeklagten false true true = .nichtGeregelt ∧
    sacheSelbstFuehrenOderVertreten true = .besteht ∧ sacheSelbstFuehrenOderVertreten false = .nichtGeregelt := by
  decide

/-! ## § 73: Vertreter -/

/-- Die Beteiligten, für die sich die Frage der Vertretung stellt. -/
inductive Partei where
  | beschuldigter
  | haftungsbeteiligter
  | opfer
  | privatbeteiligter
  | privatanklaeger
  | subsidiaranklaeger
  | zeuge
  deriving DecidableEq, Repr

/-- § 73 Satz 1 nach dem Wortlaut: Vertreter stehen Haftungsbeteiligten, Opfern, Privatbeteiligten, Privatanklägern und Subsidiaranklägern zur Seite (`besteht`); für den Beschuldigten (Verteidiger, § 57; RS0134837) und den Zeugen sagt
    der Satz nichts (`nichtGeregelt`).
    * @key p73/t1/satz1 -/
def vertreterNachWortlaut (p : Partei) : Ausgang :=
  match p with
  | .haftungsbeteiligter | .opfer | .privatbeteiligter | .privatanklaeger | .subsidiaranklaeger => .besteht
  | .beschuldigter | .zeuge => .nichtGeregelt

/-- Rechtsprechung (RS0129965): Auch Zeugen können sich zur Ausübung prozessualer Rechte eines Vertreters bedienen, außer bei ihrer höchstpersönlichen Aussagepflicht (§ 154 Abs 2: beim Zeugen und `aussage` ist die Vertretung `ausgeschlossen`). Der Rechtssatz betrifft nur
    die Aussagepflicht des Zeugen: Für andere Parteien ist die Vertretung bei der Aussage `nichtGeregelt`; im Übrigen gilt der Wortlaut.
    * Rechtsprechung zu § 73. -/
def vertretungMoeglich (p : Partei) (aussage : Bool) : Ausgang :=
  match p with
  | .zeuge => if aussage then .ausgeschlossen else .besteht
  | _ => if aussage then .nichtGeregelt else vertreterNachWortlaut p

/-- § 73 Satz 2: Vertreter üben, soweit in diesem Gesetz nichts anderes bestimmt wird (`anderesBestimmt`), die Verfahrensrechte aus, die den Vertretenen zustehen. Ist anderes bestimmt, entscheidet diese Bestimmung (`nichtGeregelt`).
    * @key p73/t1/satz2 -/
def vertreterUebtRechteAus (anderesBestimmt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht anderesBestimmt)

/-- § 73 Satz 3: Als Vertreter kann eine zur Ausübung der Rechtsanwaltschaft berechtigte (`rechtsanwalt`), eine nach § 25 Abs 3 SPG anerkannte Opferschutzeinrichtung (`opferschutzeinrichtung`) oder eine sonst geeignete Person
    (`sonstGeeignet`) bevollmächtigt werden. Hinreichende Fälle; sonst sagt der Satz nichts.
    * @key p73/t1/satz3 -/
def bevollmaechtigbar (rechtsanwalt opferschutzeinrichtung : Bool) (sonstGeeignet : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.ofBool rechtsanwalt) (Wertung.oder (Wertung.ofBool opferschutzeinrichtung) sonstGeeignet))

theorem vertreter_beispiele :
    vertreterNachWortlaut .haftungsbeteiligter = .besteht ∧ vertreterNachWortlaut .opfer = .besteht ∧ vertreterNachWortlaut .privatbeteiligter = .besteht ∧
    vertreterNachWortlaut .privatanklaeger = .besteht ∧ vertreterNachWortlaut .subsidiaranklaeger = .besteht ∧ vertreterNachWortlaut .beschuldigter = .nichtGeregelt ∧
    vertretungMoeglich .opfer false = .besteht ∧ vertretungMoeglich .beschuldigter false = .nichtGeregelt ∧ vertretungMoeglich .opfer true = .nichtGeregelt ∧ vertretungMoeglich .haftungsbeteiligter true = .nichtGeregelt ∧ vertretungMoeglich .beschuldigter true = .nichtGeregelt ∧
    vertreterUebtRechteAus .nein = .besteht ∧ vertreterUebtRechteAus .ja = .nichtGeregelt ∧ vertreterUebtRechteAus .offen = .offen ∧
    bevollmaechtigbar true false .nein = .besteht ∧ bevollmaechtigbar false true .nein = .besteht ∧ bevollmaechtigbar false false .ja = .besteht ∧
    bevollmaechtigbar false false .nein = .nichtGeregelt ∧ bevollmaechtigbar false false .offen = .offen := by
  decide

/-- Lesarten (Wortlaut gegen RS0129965): Der Zeuge kann sich nach der Rechtsprechung vertreten lassen, nach dem Wortlaut sagt § 73 dazu nichts; bei der Aussage selbst nicht. -/
theorem zeuge_lesarten_unterscheiden_sich :
    vertreterNachWortlaut .zeuge = .nichtGeregelt ∧ vertretungMoeglich .zeuge false = .besteht ∧ vertretungMoeglich .zeuge true = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.HaftungsbeteiligteVertreter
