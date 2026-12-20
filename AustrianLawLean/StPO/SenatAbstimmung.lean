import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Vorsitz, Beratung und Abstimmung im Senat (§§ 40, 41, 42 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 40 (`NOR40050499`), § 41 (`NOR40164013`), § 42 (`NOR40164014`).

Das Modul rechnet, **in welcher Reihenfolge** die Mitglieder eines Senats abstimmen (`abstimmungsreihenfolge`: Berichterstatter zuerst, Geschworene und Schöffen alphabetisch vor den Richtern, die anderen Richter nach der Dienstzeit, der Vorsitzende zuletzt), **welche Meinung sich durchsetzt** (`entscheidung`: Mehrheit; bei Stimmengleichheit die für den Angeklagten günstigere; ohne Mehrheit werden die nachteiligeren Stimmen den günstigeren zugezählt), **wer sich der Stimme enthalten darf** (`stimmenthaltungZulaessig`), **worüber in welcher Reihenfolge abzustimmen ist** (`abstimmungsplan`) und **wann die Schuldfrage gegen den Vorsitzenden nicht bejaht werden kann** (`schuldfrageBejaht`, `nachteiligereBeurteilung`). Die Senatsgröße (§ 40 Abs 1 Satz 3) ist an die Besetzung nach § 32 gebunden (`StPO.SachlicheZustaendigkeit.Gerichtsbesetzung`).

Zitate:
* **§ 40 StPO:**
  * § 40 Abs 1 Satz 1: „Im Geschworenengericht, im Schöffengericht und in allen anderen Senaten führt ein Richter den Vorsitz.“
  * § 40 Abs 1 Satz 2: „Der Vorsitzende hat Verhandlungen und Sitzungen sowie Beratungen und Abstimmungen zu leiten.“
  * § 40 Abs 1 Satz 3: „Die Zahl der Senatsmitglieder darf weder größer noch kleiner sein als sie in den §§ 31 bis 34 festgesetzt ist.“
  * § 40 Abs 2 Satz 1: „Jeder Abstimmung hat eine Beratung vorauszugehen.“
  * § 40 Abs 2 Satz 2: „Sieht das Gesetz einen Berichterstatter vor, so stimmt dieser zuerst.“
  * § 40 Abs 2 Satz 3: „Der Vorsitzende stimmt zuletzt.“
  * § 40 Abs 2 Satz 4: „Die anderen Richter stimmen nach der Dienstzeit bei dem Gericht, das die Entscheidung trifft, bei gleicher Dienstzeit nach der für die Vorrückung in höhere Bezüge maßgebenden Dienstzeit, und zwar die älteren vor den jüngeren.“
  * § 40 Abs 2 Satz 5: „Die Geschworenen und Schöffen geben ihre Stimme in alphabetischer Reihenfolge vor den Richtern ab.“
  * § 40 Abs 3: „Eine Stimmenthaltung ist außer im Fall des § 42 Abs. 3 nicht zulässig.“
* **§ 41 StPO:**
  * § 41 Abs 1 Satz 1: „Soweit im Einzelnen nichts anderes bestimmt wird, entscheidet das Gericht mit der Mehrheit der Stimmen.“
  * § 41 Abs 1 Satz 2: „Bei Stimmengleichheit gilt die für den Angeklagten günstigere Meinung.“
  * § 41 Abs 1 Satz 3: „Gegen die Stimme des Vorsitzenden des nach § 32 Abs. 1 zuständigen Schöffengerichts kann die Schuldfrage nicht bejaht und keine für den Angeklagten nachteiligere rechtliche Beurteilung der Schuld vorgenommen werden.“
  * § 41 Abs 2 Satz 1: „Ergibt sich keine Mehrheit, weil mehr als zwei Meinungen vertreten werden, so hat der Vorsitzende durch Teilung der Fragen und neuerliche Umfrage zu versuchen, eine Mehrheit zu erzielen.“
  * § 41 Abs 2 Satz 2: „Wenn dies nicht gelingt, sind die für den Angeklagten nachteiligeren Stimmen den jeweils günstigeren solange zuzuzählen, bis sich eine Mehrheit ergibt.“
  * § 41 Abs 3 Satz 1: „Entstehen unterschiedliche Ansichten darüber, welche von zwei Meinungen für den Angeklagten die günstigere ist, so ist zunächst darüber abzustimmen.“
  * § 41 Abs 3 Satz 2: „Ergibt sich auch dabei keine Mehrheit, so gibt die Stimme des Vorsitzenden den Ausschlag.“
* **§ 42 StPO:**
  * § 42 Abs 1: „Über die Zuständigkeit des Gerichts, über eine Ergänzung des Verfahrens und andere Vorfragen ist vor der Hauptsache abzustimmen.“
  * § 42 Abs 2 Satz 1: „In der Hauptsache ist zunächst die Frage der Schuld und deren rechtliche Beurteilung zu entscheiden.“
  * § 42 Abs 2 Satz 2: „Liegen dem Angeklagten mehrere Straftaten zur Last, so muss über jede Tat einzeln abgestimmt werden.“
  * § 42 Abs 3 Satz 1: „Wer den Angeklagten auch nur in einem Fall für nicht schuldig hält, kann sich bei der Beratung über die Strafe der Stimme enthalten.“
  * § 42 Abs 3 Satz 2: „Diese ist der für den Angeklagten jeweils günstigsten Meinung zuzuzählen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 40: 9 Treffer, § 41: 158, § 42: 21; die ersten zehn je Paragraph gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: alle Rechtssätze zu den §§ 40 bis 42, weil sie zur früheren Zählung ergingen, in der diese Paragraphen die Verteidigung regelten (heute §§ 48 ff): § 40 RS0117602, RS0097300, RS0124742, RS0096215, RS0117600, RS0097287, RS0115007, RS0097290, RS0097304; § 41 RS0087515, RS0100172, RS0100175, RS0098070, RS0098131, RS0097555, RS0119765, RS0072335, RS0098107, RS0098019; § 42 RS0113952, RS0098186, RS0098026, RS0119250, RS0119251, RS0098179, RW0000217 und RW0000128 (Oberlandesgericht Wien), RS0096565. RS0125375 steht unter § 42, betrifft aber § 43 Abs 2 (siehe `StPO.AusschliessungBefangenheit`). Zu den heutigen §§ 40 bis 42 ist im RIS nach dieser Abfrage nichts verzeichnet; das heißt nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die älteren vor den jüngeren‘ (§ 40 Abs 2 Satz 4):** Der Text ordnet nach der Dienstzeit bei dem Gericht, bei Gleichheit nach der für die Vorrückung maßgebenden Dienstzeit; bei auch dann gleicher Dienstzeit sagt er nichts, das Modell lässt die Eingabereihenfolge (stabile Sortierung, `abstimmungsreihenfolge`).
* **‚Zuzuzählen‘ (§ 41 Abs 2 Satz 2):** Der Text zählt die nachteiligeren Stimmen den ‚jeweils günstigeren‘ zu, ‚solange bis sich eine Mehrheit ergibt‘; das Modell liest das als Zuzählung zur jeweils nächst günstigeren Meinung von der nachteiligsten her (`entscheidung`: die nachteiligste Meinung, deren Stimmen samt allen nachteiligeren die Hälfte übersteigen). Das stimmt bei zwei Meinungen mit Abs 1 überein (`entscheidung_zwei_meinungen_beispiele`).
* **Berichterstatter und Laien (§ 40 Abs 2 Satz 2 und 5):** Satz 2 sagt, der Berichterstatter stimme ‚zuerst‘, Satz 5, die Geschworenen und Schöffen gäben ihre Stimme ‚vor den Richtern‘ ab. Der Berichterstatter ist ein Richter; ob er in einem Senat mit Laien vor ihnen (Satz 2) oder nach ihnen (Satz 5) stimmt, sagt der Text nicht ausdrücklich, und ob das Gesetz in einem Senat mit Laien überhaupt einen Berichterstatter vorsieht, ist nicht abgefragt. Das Modell liest ‚zuerst‘ wörtlich (Lesart): Der Berichterstatter stimmt vor allen, auch vor den Laien (`Rolle.gruppe`: Berichterstatter 0, Laien 1, andere Richter 2, Vorsitzender 3; die Folge zeigt `reihenfolge_proben`: `stimmtVorOderGleich` Berichterstatter vor Laie `true`, Laie vor Berichterstatter `false`).
* **‚Versuch‘ (§ 41 Abs 2 Satz 1):** Die Teilung der Fragen und die neuerliche Umfrage sind Handlungen des Vorsitzenden ohne berechenbares Ergebnis; gerechnet wird die Pflicht (`versuchDerTeilung`), das Ergebnis geht als geänderte Stimmenliste in `entscheidung` ein.
* **‚Günstigere Meinung‘ (§ 41):** Die Günstigkeit für den Angeklagten ist die Eingabe: eine kleinere Zahl ist eine günstigere Meinung (z. B. die geringere Strafe).

## Befunde

* **Reihenfolge (`reihenfolge_beispiele`):** Berichterstatter, dann Geschworene und Schöffen alphabetisch, dann die Richter nach Dienstzeit (die älteren zuerst), zuletzt der Vorsitzende.
* **Mehrheit (`entscheidung_beispiele`, `entscheidung_zwei_meinungen_beispiele`):** Bei Stimmengleichheit gilt die günstigere Meinung; ohne Mehrheit unter mehr als zwei Meinungen entscheidet die mittlere (die Zuzählung der nachteiligeren Stimmen).
* **Enthaltung (`stimmenthaltung_beispiele`, `enthaltung_wird_guenstigster_meinung_zugezaehlt`):** Nur wer den Angeklagten mindestens in einem Fall für nicht schuldig hält, darf sich bei der Beratung über die Strafe enthalten; die Stimme zählt zur günstigsten Meinung.
* **Senatsgröße (`senatsgroesse_bruecke`):** Die Zahl der Mitglieder muss mit der Besetzung nach § 32 übereinstimmen.

**Annahmen:** Die Eingaben (Dienstzeit, alphabetischer Rang) sind natürliche Zahlen, größer heißt später beziehungsweise später im Alphabet bei der Namensfolge (`alphabetRang`) und länger bei der Dienstzeit. Meinungen sind Zahlen, kleiner ist günstiger für den Angeklagten.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40 bis 42 StPO | `reihenfolge_beispiele`, `entscheidung_beispiele`, `entscheidung_zwei_meinungen_beispiele`, `stimmenthaltung_beispiele`, `senatsgroesse_bruecke`

namespace AustrianLawLean.StPO.SenatAbstimmung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 40: Vorsitz, Beratung, Reihenfolge -/

/-- Die Rolle eines Mitglieds im Senat. -/
inductive Rolle where
  /-- Der Richter, der den Vorsitz führt. -/
  | vorsitzender
  /-- Der Berichterstatter, wo das Gesetz einen vorsieht. -/
  | berichterstatter
  /-- Ein anderer Richter. -/
  | richter
  /-- Ein Geschworener oder Schöffe. -/
  | laie
  deriving DecidableEq, Repr

/-- Ein Mitglied des Senats mit den Angaben, nach denen § 40 Abs 2 die Reihenfolge der Stimmabgabe bestimmt. -/
structure Mitglied where
  rolle : Rolle
  /-- Dienstzeit bei dem Gericht, das die Entscheidung trifft (größer heißt länger). -/
  dienstzeit : Nat
  /-- Für die Vorrückung in höhere Bezüge maßgebende Dienstzeit (größer heißt länger). -/
  vorrueckungsdienstzeit : Nat
  /-- Rang des Namens in der alphabetischen Reihenfolge (kleiner heißt früher); nur für Geschworene und Schöffen. -/
  alphabetRang : Nat
  deriving DecidableEq, Repr

/-- § 40 Abs 1 Satz 1: In allen Senaten führt ein Richter den Vorsitz; ein Geschworener oder Schöffe nicht (ausgeschlossen); für einen anderen Richter sagt der Text nichts.
    * @key p40/abs1/satz1 -/
def fuehrtVorsitz (r : Rolle) : Ausgang :=
  match r with
  | .vorsitzender => .besteht
  | .laie => .ausgeschlossen
  | _ => .nichtGeregelt

/-- § 40 Abs 1 Satz 2: Der Vorsitzende hat Verhandlungen und Sitzungen sowie Beratungen und Abstimmungen zu leiten; für die anderen Mitglieder sagt der Text nichts.
    * @key p40/abs1/satz2 -/
def leitetVerhandlungUndBeratung (r : Rolle) : Ausgang :=
  match r with
  | .vorsitzender => .besteht
  | _ => .nichtGeregelt

/-- § 40 Abs 1 Satz 3: Die Zahl der Senatsmitglieder darf weder größer noch kleiner sein als in den §§ 31 bis 34 festgesetzt. Stimmt die Zahl mit der festgesetzten überein, sagt der Satz nichts (nicht
    geregelt); weicht sie ab, ist die Besetzung ausgeschlossen.
    * @key p40/abs1/satz3 -/
def mitgliederzahlErlaubt (festgesetzt gegeben : Nat) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (decide (festgesetzt = gegeben)))

/-- **Brücke zu § 32:** Ein Geschworenengericht mit drei Richtern und acht Geschworenen und ein Schöffengericht mit zwei Richtern und zwei Schöffen sind erlaubt, mit einem Mitglied weniger oder mehr nicht;
    ein Senat von drei Richtern (§ 31 Abs 6, § 33 Abs 2 Satz 2) ebenfalls mit drei Richtern. -/
theorem senatsgroesse_bruecke :
    mitgliederzahlErlaubt (Gerichtsbesetzung.richter .schwurgericht + Gerichtsbesetzung.laien .schwurgericht) 11 = .nichtGeregelt ∧
    mitgliederzahlErlaubt (Gerichtsbesetzung.richter .schwurgericht + Gerichtsbesetzung.laien .schwurgericht) 10 = .ausgeschlossen ∧
    mitgliederzahlErlaubt (Gerichtsbesetzung.richter .schoeffenZweiRichter + Gerichtsbesetzung.laien .schoeffenZweiRichter) 4 = .nichtGeregelt ∧
    mitgliederzahlErlaubt (Gerichtsbesetzung.richter .schoeffenEinRichter + Gerichtsbesetzung.laien .schoeffenEinRichter) 4 = .ausgeschlossen ∧
    mitgliederzahlErlaubt 3 3 = .nichtGeregelt ∧ mitgliederzahlErlaubt 3 2 = .ausgeschlossen := by
  decide

/-- Die Gruppe in der Reihenfolge der Stimmabgabe: der Berichterstatter zuerst (0), dann die Geschworenen und Schöffen (1), die anderen Richter (2), der Vorsitzende zuletzt (3). -/
def Rolle.gruppe : Rolle → Nat
  | .berichterstatter => 0
  | .laie => 1
  | .richter => 2
  | .vorsitzender => 3

/-- Stimmt `a` vor oder gleichzeitig mit `b`? Zuerst die Gruppe; Geschworene und Schöffen alphabetisch; die anderen Richter nach der Dienstzeit (die älteren vor den jüngeren), bei gleicher Dienstzeit
    nach der für die Vorrückung maßgebenden Dienstzeit. -/
def stimmtVorOderGleich (a b : Mitglied) : Bool :=
  if a.rolle.gruppe ≠ b.rolle.gruppe then decide (a.rolle.gruppe < b.rolle.gruppe)
  else
    match a.rolle with
    | .laie => decide (a.alphabetRang ≤ b.alphabetRang)
    | .richter => decide (b.dienstzeit < a.dienstzeit ∨ (a.dienstzeit = b.dienstzeit ∧ b.vorrueckungsdienstzeit ≤ a.vorrueckungsdienstzeit))
    | _ => true

/-- Fügt ein Mitglied an der richtigen Stelle einer geordneten Liste ein (vor das erste, hinter dem es nicht mehr stimmen muss; stabil). -/
def einfuegen (x : Mitglied) : List Mitglied → List Mitglied
  | [] => [x]
  | y :: ys => if stimmtVorOderGleich x y then x :: y :: ys else y :: einfuegen x ys

/-- Sortiert die Mitglieder nach der Reihenfolge der Stimmabgabe. -/
def sortiere : List Mitglied → List Mitglied
  | [] => []
  | x :: xs => einfuegen x (sortiere xs)

/-- § 40 Abs 2 Satz 2 bis 5: Die Reihenfolge der Stimmabgabe: Der Berichterstatter (wo das Gesetz einen vorsieht) zuerst, der Vorsitzende zuletzt; die anderen Richter nach der Dienstzeit bei dem
    Gericht, bei gleicher Dienstzeit nach der für die Vorrückung maßgebenden, die älteren vor den jüngeren; die Geschworenen und Schöffen alphabetisch vor den Richtern.
    * @key p40/abs2/satz2
    * @key p40/abs2/satz3
    * @key p40/abs2/satz4
    * @key p40/abs2/satz5 -/
def abstimmungsreihenfolge (ms : List Mitglied) : List Mitglied := sortiere ms

/-- Beispiel: Vorsitzender, zwei Schöffen (Namensrang 2 und 1), zwei Richter (der ältere zweimal, der jüngere), Berichterstatter: Berichterstatter zuerst, dann die Schöffen alphabetisch, dann die Richter nach
    Dienstzeit (bei gleicher Dienstzeit nach der Vorrückungsdienstzeit), der Vorsitzende zuletzt. -/
theorem reihenfolge_beispiele :
    let v : Mitglied := ⟨.vorsitzender, 30, 30, 0⟩
    let b : Mitglied := ⟨.berichterstatter, 5, 5, 0⟩
    let s1 : Mitglied := ⟨.laie, 0, 0, 2⟩
    let s2 : Mitglied := ⟨.laie, 0, 0, 1⟩
    let r1 : Mitglied := ⟨.richter, 20, 25, 0⟩
    let r2 : Mitglied := ⟨.richter, 20, 28, 0⟩
    let r3 : Mitglied := ⟨.richter, 10, 10, 0⟩
    abstimmungsreihenfolge [v, r3, s1, r1, b, s2, r2] = [b, s2, s1, r2, r1, r3, v] := by
  decide

/-- § 40 Abs 2 Satz 1: Jeder Abstimmung hat eine Beratung vorauszugehen (notwendige Bedingung).
    * @key p40/abs2/satz1 -/
def abstimmungZulaessig (beratungVorausgegangen : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool beratungVorausgegangen)

/-! ## § 42: Gegenstände und Enthaltung -/

/-- Worüber abgestimmt wird. -/
inductive Abstimmungsgegenstand where
  /-- Zuständigkeit des Gerichts, Ergänzung des Verfahrens und andere Vorfragen (§ 42 Abs 1). -/
  | vorfrage
  /-- Schuld und deren rechtliche Beurteilung hinsichtlich einer Tat (Nummer der Tat; § 42 Abs 2 Satz 1 und 2). -/
  | schuld (tat : Nat)
  /-- Die Strafe (erst nach der Schuld). -/
  | strafe
  deriving DecidableEq, Repr

/-- § 42 Abs 1 und 2: Über Vorfragen ist vor der Hauptsache abzustimmen; in der Hauptsache zunächst über die Schuld und deren rechtliche Beurteilung, bei mehreren Straftaten über jede Tat einzeln,
    dann über die Strafe. Der Plan zählt die Taten von 1 an.
    * @key p42/abs1
    * @key p42/abs2/satz1
    * @key p42/abs2/satz2 -/
def abstimmungsplan (vorfragen taten : Nat) : List Abstimmungsgegenstand :=
  List.replicate vorfragen .vorfrage ++ (List.range taten).map (fun i => .schuld (i + 1)) ++ [.strafe]

/-- Beispiel: Zwei Vorfragen, drei Taten: zuerst die Vorfragen, dann jede Tat einzeln, zuletzt die Strafe. -/
theorem plan_beispiele :
    abstimmungsplan 2 3 = [.vorfrage, .vorfrage, .schuld 1, .schuld 2, .schuld 3, .strafe] ∧ abstimmungsplan 0 1 = [.schuld 1, .strafe] := by
  decide

/-- § 40 Abs 3 und § 42 Abs 3 Satz 1: Eine Stimmenthaltung ist außer im Fall des § 42 Abs 3 nicht zulässig; nach § 42 Abs 3 kann sich der Stimme bei der Beratung über die Strafe enthalten, wer den
    Angeklagten auch nur in einem Fall für nicht schuldig hält.
    * @key p40/abs3
    * @key p42/abs3/satz1 -/
def stimmenthaltungZulaessig (beratungUeberDieStrafe haeltFuerNichtSchuldigInMindestEinemFall : Bool) : Ausgang :=
  vonWertungAusloesend (Wertung.ofBool (beratungUeberDieStrafe && haeltFuerNichtSchuldigInMindestEinemFall))

/-- Beispiele zur Enthaltung: nur bei der Strafberatung und nur, wenn der Angeklagte in mindestens einem Fall für nicht schuldig gehalten wird; sonst nicht zulässig. -/
theorem stimmenthaltung_beispiele :
    stimmenthaltungZulaessig true true = .besteht ∧ stimmenthaltungZulaessig true false = .ausgeschlossen ∧
    stimmenthaltungZulaessig false true = .ausgeschlossen ∧ abstimmungZulaessig false = .ausgeschlossen ∧ abstimmungZulaessig true = .nichtGeregelt ∧
    fuehrtVorsitz .laie = .ausgeschlossen ∧ fuehrtVorsitz .vorsitzender = .besteht ∧ leitetVerhandlungUndBeratung .vorsitzender = .besteht ∧
    leitetVerhandlungUndBeratung .richter = .nichtGeregelt := by
  decide

/-! ## § 41: Mehrheit -/

/-- Die Meinungen sind Zahlen; eine kleinere Zahl ist die für den Angeklagten günstigere. Die Stimmen sind die Meinungen der abstimmenden Mitglieder. Wie viele Stimmen lauten auf diese Meinung
    oder auf eine für den Angeklagten nachteiligere? -/
def stimmenNachteiligerOderGleich (stimmen : List Nat) (m : Nat) : Nat := stimmen.countP (fun s => decide (m ≤ s))

/-- Hat die Meinung `m` samt allen nachteiligeren die Mehrheit (mehr als die Hälfte der Stimmen)? -/
def hatMehrheitMitNachteiligeren (stimmen : List Nat) (m : Nat) : Bool := decide (stimmen.length < 2 * stimmenNachteiligerOderGleich stimmen m)

/-- § 41 Abs 1 Satz 1 und 2, Abs 2 Satz 2: Welche Meinung setzt sich durch? Das Gericht entscheidet mit der Mehrheit der Stimmen; bei Stimmengleichheit gilt die für den Angeklagten günstigere Meinung;
    ergibt sich keine Mehrheit, weil mehr als zwei Meinungen vertreten werden, sind die für den Angeklagten nachteiligeren Stimmen den jeweils günstigeren so lange zuzuzählen, bis sich eine Mehrheit ergibt.
    Das Ergebnis ist die nachteiligste Meinung, die samt allen nachteiligeren Stimmen die Mehrheit hat (`none`, wenn niemand abgestimmt hat).
    * @key p41/abs1/satz1
    * @key p41/abs1/satz2
    * @key p41/abs2/satz2 -/
def entscheidung (stimmen : List Nat) : Option Nat :=
  (stimmen.filter (hatMehrheitMitNachteiligeren stimmen)).max?

/-- Beispiele zu § 41: Mehrheit für eine Meinung; Stimmengleichheit (die günstigere gilt); drei Meinungen ohne Mehrheit (die mittlere setzt sich durch); fünf Stimmen. -/
theorem entscheidung_beispiele :
    entscheidung [2, 2, 1] = some 2 ∧ entscheidung [1, 1, 2, 2] = some 1 ∧ entscheidung [3, 2, 1] = some 2 ∧ entscheidung [1, 2, 3, 3, 5] = some 3 ∧
    entscheidung [5, 1, 1, 1, 1] = some 1 ∧ entscheidung [] = none := by
  decide

/-- Bei zwei vertretenen Meinungen stimmt das Ergebnis mit Abs 1 überein: Hat die nachteiligere Meinung mehr als die Hälfte der Stimmen, gilt sie, sonst (auch bei Stimmengleichheit) die günstigere;
    gerechnet für alle Stimmverteilungen mit bis zu sechs Stimmen je Meinung. Die allgemeine Zuzählungsregel (Abs 2) ändert bei zwei Meinungen also nichts. -/
theorem entscheidung_zwei_meinungen_beispiele :
    ∀ na ∈ List.range 7, ∀ nb ∈ List.range 7, 0 < na + nb →
      entscheidung (List.replicate na 1 ++ List.replicate nb 2) = if na + nb < nb * 2 then some 2 else some 1 := by
  decide

/-- § 41 Abs 2 Satz 1: Ergibt sich keine Mehrheit, weil mehr als zwei Meinungen vertreten werden, hat der Vorsitzende durch Teilung der Fragen und neuerliche Umfrage zu versuchen, eine Mehrheit zu erzielen
    (Pflicht; das Ergebnis des Versuchs ist die neue Stimmenliste für `entscheidung`).
    * @key p41/abs2/satz1 -/
def versuchDerTeilung (keineMehrheit : Bool) (anzahlMeinungen : Nat) : Ausgang := hinreichend (keineMehrheit && 2 < anzahlMeinungen)

/-- § 41 Abs 3: Entstehen unterschiedliche Ansichten darüber, welche von zwei Meinungen für den Angeklagten die günstigere ist, ist darüber zuerst abzustimmen; ergibt sich dabei keine Mehrheit (Stimmengleichheit), gibt
    die Stimme des Vorsitzenden den Ausschlag. Ergebnis: ‚ja‘, wenn Meinung A die günstigere ist, ‚nein‘, wenn B.
    * @key p41/abs3/satz1
    * @key p41/abs3/satz2 -/
def meinungAGuenstiger (stimmenFuerA stimmenFuerB : Nat) (vorsitzenderStimmtFuerA : Bool) : Wertung :=
  if stimmenFuerA = stimmenFuerB then Wertung.ofBool vorsitzenderStimmtFuerA else Wertung.ofBool (stimmenFuerB < stimmenFuerA)

/-- § 41 Abs 1 Satz 3, erster Teil: Gegen die Stimme des Vorsitzenden des nach § 32 Abs 1 zuständigen Schöffengerichts (ein Richter und zwei Schöffen) kann die Schuldfrage nicht bejaht werden; bei den anderen
    Besetzungen (zwei Richter nach Abs 1a) und in anderen Gerichten gilt die Mehrheit. Ohne dieses Veto entscheidet die Mehrheit. Der zweite Teil des Satzes (keine nachteiligere rechtliche Beurteilung der Schuld) steht in
    `nachteiligereBeurteilung`.
    * @key p41/abs1/satz3 -/
def schuldfrageBejaht (b : Gerichtsbesetzung) (mehrheitFuerSchuld vorsitzenderStimmtFuerSchuld : Bool) : Ausgang :=
  if b = .schoeffenEinRichter && !vorsitzenderStimmtFuerSchuld then .ausgeschlossen else hinreichend mehrheitFuerSchuld

/-- § 41 Abs 1 Satz 3, zweiter Teil: Gegen die Stimme des Vorsitzenden des nach § 32 Abs 1 zuständigen Schöffengerichts kann auch keine für den Angeklagten nachteiligere rechtliche Beurteilung der Schuld
    vorgenommen werden (etwa die Annahme eines schwereren Delikts); bei anderen Besetzungen gilt die Mehrheit.
    * @key p41/abs1/satz3 -/
def nachteiligereBeurteilung (b : Gerichtsbesetzung) (mehrheitFuerNachteiligere vorsitzenderStimmtFuerNachteiligere : Bool) : Ausgang :=
  if b = .schoeffenEinRichter && !vorsitzenderStimmtFuerNachteiligere then .ausgeschlossen else hinreichend mehrheitFuerNachteiligere

/-- Beispiele zu Abs 3 und Abs 1 Satz 3: Der Vorsitzende gibt bei Gleichstand den Ausschlag; im Schöffengericht mit einem Richter kann gegen seine Stimme die Schuld nicht bejaht werden, im Schöffengericht mit zwei
    Richtern und im Geschworenengericht genügt die Mehrheit. -/
theorem schuldfrage_beispiele :
    meinungAGuenstiger 3 3 true = .ja ∧ meinungAGuenstiger 3 3 false = .nein ∧ meinungAGuenstiger 4 3 false = .ja ∧ meinungAGuenstiger 2 3 true = .nein ∧
    schuldfrageBejaht .schoeffenEinRichter true false = .ausgeschlossen ∧ schuldfrageBejaht .schoeffenEinRichter true true = .besteht ∧
    schuldfrageBejaht .schoeffenZweiRichter true false = .besteht ∧ schuldfrageBejaht .schwurgericht true false = .besteht ∧
    schuldfrageBejaht .schoeffenEinRichter false true = .nichtGeregelt ∧
    nachteiligereBeurteilung .schoeffenEinRichter true false = .ausgeschlossen ∧ nachteiligereBeurteilung .schoeffenEinRichter true true = .besteht ∧
    nachteiligereBeurteilung .schoeffenZweiRichter true false = .besteht ∧ nachteiligereBeurteilung .schwurgericht true false = .besteht ∧
    nachteiligereBeurteilung .schoeffenEinRichter false true = .nichtGeregelt ∧
    versuchDerTeilung true 3 = .besteht ∧ versuchDerTeilung true 2 = .nichtGeregelt ∧ versuchDerTeilung false 3 = .nichtGeregelt := by
  decide

/-- § 42 Abs 3 Satz 2: Die Stimme dessen, der sich enthält, ist der für den Angeklagten jeweils günstigsten Meinung zuzuzählen (der kleinsten der abgegebenen).
    * @key p42/abs3/satz2 -/
def stimmenMitEnthaltungen (abgegeben : List Nat) (enthaltungen : Nat) : List Nat :=
  abgegeben ++ List.replicate enthaltungen (abgegeben.min?.getD 0)

/-- Beispiel: Zwei Mitglieder stimmen für 3 und 5, eines enthält sich: Die Enthaltung zählt zu 3; damit gilt 3 (die Mehrheit von 2 von 3 für 3 oder nachteiligere ist erreicht, 5 hat allein nur eine Stimme). -/
theorem enthaltung_wird_guenstigster_meinung_zugezaehlt :
    stimmenMitEnthaltungen [3, 5] 1 = [3, 5, 3] ∧ entscheidung (stimmenMitEnthaltungen [3, 5] 1) = some 3 ∧ entscheidung [3, 5] = some 3 := by
  decide

/-- Proben zur Reihenfolge: die Gruppen, Gleichheit (wer gleich ist, stimmt „vor oder gleichzeitig“), Alphabet und Dienstzeit; Enthaltung ohne abgegebene Stimme. -/
theorem reihenfolge_proben :
    Rolle.berichterstatter.gruppe = 0 ∧ Rolle.laie.gruppe = 1 ∧ Rolle.richter.gruppe = 2 ∧ Rolle.vorsitzender.gruppe = 3 ∧
    stimmtVorOderGleich ⟨.laie, 0, 0, 3⟩ ⟨.laie, 0, 0, 3⟩ = true ∧ stimmtVorOderGleich ⟨.laie, 0, 0, 3⟩ ⟨.laie, 0, 0, 4⟩ = true ∧ stimmtVorOderGleich ⟨.laie, 0, 0, 4⟩ ⟨.laie, 0, 0, 3⟩ = false ∧
    stimmtVorOderGleich ⟨.richter, 9, 9, 0⟩ ⟨.richter, 9, 9, 0⟩ = true ∧ stimmtVorOderGleich ⟨.richter, 9, 8, 0⟩ ⟨.richter, 9, 9, 0⟩ = false ∧
    stimmtVorOderGleich ⟨.richter, 9, 9, 0⟩ ⟨.richter, 9, 8, 0⟩ = true ∧ stimmtVorOderGleich ⟨.richter, 9, 9, 0⟩ ⟨.richter, 8, 9, 0⟩ = true ∧
    stimmtVorOderGleich ⟨.richter, 8, 9, 0⟩ ⟨.richter, 9, 9, 0⟩ = false ∧
    stimmtVorOderGleich ⟨.berichterstatter, 0, 0, 0⟩ ⟨.berichterstatter, 0, 0, 0⟩ = true ∧ stimmtVorOderGleich ⟨.vorsitzender, 0, 0, 0⟩ ⟨.vorsitzender, 0, 0, 0⟩ = true ∧
    stimmtVorOderGleich ⟨.berichterstatter, 0, 0, 0⟩ ⟨.laie, 0, 0, 0⟩ = true ∧ stimmtVorOderGleich ⟨.laie, 0, 0, 0⟩ ⟨.berichterstatter, 0, 0, 0⟩ = false ∧
    stimmtVorOderGleich ⟨.laie, 0, 0, 0⟩ ⟨.richter, 0, 0, 0⟩ = true ∧ stimmtVorOderGleich ⟨.richter, 0, 0, 0⟩ ⟨.vorsitzender, 0, 0, 0⟩ = true ∧
    stimmtVorOderGleich ⟨.vorsitzender, 0, 0, 0⟩ ⟨.richter, 0, 0, 0⟩ = false ∧
    stimmenMitEnthaltungen [] 1 = [0] ∧ stimmenMitEnthaltungen [4, 2, 6] 2 = [4, 2, 6, 2, 2] := by
  decide

end AustrianLawLean.StPO.SenatAbstimmung
