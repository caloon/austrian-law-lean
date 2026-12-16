import AustrianLawLean.Grundlagen.Wertung

/-!
# Ordnungs- und Mutwillensstrafen (§§ 34, 35, 36 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 34 (`NOR40024011`), § 35 (`NOR40024012`), § 36 (`NOR40104714`).

Zitate:
* **§ 34 AVG:**
  * § 34 Abs 1: „Das Verwaltungsorgan, das eine Verhandlung, Vernehmung, einen Augenschein oder eine Beweisaufnahme leitet, hat für die Aufrechterhaltung der Ordnung und für die Wahrung des Anstandes zu sorgen.“
  * § 34 Abs 2: „Personen, die die Amtshandlung stören oder durch ungeziemendes Benehmen den Anstand verletzen, sind zu ermahnen; bleibt die Ermahnung erfolglos, so kann ihnen nach vorausgegangener Androhung das Wort entzogen, ihre Entfernung verfügt und ihnen die Bestellung eines Bevollmächtigten aufgetragen werden oder gegen sie eine Ordnungsstrafe bis 726 Euro verhängt werden.“
  * § 34 Abs 3: „Die gleichen Ordnungsstrafen können von der Behörde gegen Personen verhängt werden, die sich in schriftlichen Eingaben einer beleidigenden Schreibweise bedienen.“
  * § 34 Abs 4: „Gegen öffentliche Organe und gegen Bevollmächtigte, die zur berufsmäßigen Parteienvertretung befugt sind, ist, wenn sie einem Disziplinarrecht unterstehen, keine Ordnungsstrafe zu verhängen, sondern lediglich die Anzeige an die Disziplinarbehörde zu erstatten.“
  * § 34 Abs 5: „Die Verhängung einer Ordnungsstrafe schließt die strafgerichtliche Verfolgung wegen derselben Handlung nicht aus.“
* **§ 35 AVG:**
  * § 35: „Gegen Personen, die offenbar mutwillig die Tätigkeit der Behörde in Anspruch nehmen oder in der Absicht einer Verschleppung der Angelegenheit unrichtige Angaben machen, kann die Behörde eine Mutwillensstrafe bis 726 Euro verhängen.“
* **§ 36 AVG:**
  * § 36 Satz 1: „Die Ordnungs- und Mutwillensstrafen fließen der Gebietskörperschaft zu, die den Aufwand der Behörde zu tragen hat.“
  * § 36 Satz 2: „Die Bestimmungen des Verwaltungsstrafgesetzes über den Strafvollzug sind sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 34 (0 Treffer), § 35 (0 Treffer), § 36 (1 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter „AVG §34“ und „AVG §35“ im RIS (Justiz) nichts verzeichnet ist.
* **RS0081194** (1Ob35/94, 29. 6. 1995) wird zu § 36 geführt, betrifft aber die Teilrechtskraft bei mehreren Berufungen gegen einen Bescheid, nicht die Strafen; für dieses Modul nicht verwertet.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (die Abfrage lieferte keinen einschlägigen Rechtssatz).

## Befunde

* **Rahmen (`betrag_grenze`):** „bis 726 Euro“ ist nach dem Modell einschließlich 726 Euro (72 600 Cent); 72 601 Cent liegen darüber.
* **Voraussetzungen der Ordnungsmaßnahmen (`ohne_ermahnung_nein`, `ohne_androhung_nein`):** Ohne vorausgegangene Ermahnung und ohne Androhung ist jede Maßnahme nach Abs 2 ausgeschlossen, auch wenn die Störung noch offen ist („feststehend schlägt offen“).
* **Disziplinarrecht (`disziplin_schliesst_geldstrafe_aus`, `disziplin_nur_geldstrafe`):** Gegen öffentliche Organe und berufsmäßige Parteienvertreter unter Disziplinarrecht gibt es keine Ordnungsstrafe, nur die Anzeige (`anzeige_statt_strafe`); das Modell liest den Ausschluss nur für die Geldstrafe.
* **Mutwillensstrafe (`mutwille_oder`, `mutwille_rahmen`):** Eine der beiden Handlungen genügt; der Rahmen ist derselbe.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob „bis 726 Euro“ die Grenze einschließt, sagt der Text nicht ausdrücklich; das Modell liest es einschließlich (beidseitig geprüft).
* Ob „Die gleichen Ordnungsstrafen“ in Abs 3 auch Wortentzug, Entfernung und die Auflage eines Bevollmächtigten meint, lässt der Wortlaut offen; das Modell gibt für diese Maßnahmen bei schriftlichen Eingaben höchstens „offen“ (`schriftlich_andere_massnahmen_nie_ja`).
* Ob Abs 4 („keine Ordnungsstrafe“) auch Wortentzug oder Entfernung ausschließt, sagt der Text nicht; das Modell liest nur die Geldstrafe als ausgeschlossen.

**Annahmen:**
* Beträge sind ganze Cent. Welche Handlung eine Störung, ungeziemendes Benehmen, eine beleidigende Schreibweise oder offenbaren Mutwillen darstellt, und ob eine Ermahnung erfolglos blieb, sind Wertungen mit der Voreinstellung offen; Ermahnung und Androhung sind Tatsachen.
* Das Ergebnis `ja` heißt: Die Maßnahme ist nach den Voraussetzungen dieses Moduls zulässig; die Ermessensentscheidung der Behörde („kann“) ist damit nicht getroffen.

## Nicht modelliert

* @nicht-modelliert p34/abs1: Pflicht des Verhandlungsleiters ohne eigenen Tatbestand und ohne Rechtsfolge; die Maßnahmen stehen in Abs 2 und sind dort modelliert.
* @nicht-modelliert p34/abs5: Negativaussage über das Verhältnis zur strafgerichtlichen Verfolgung (StGB); es gibt nichts zu berechnen, ein Parameter ohne Wirkung wäre wertlos.
* @nicht-modelliert p36/t1/satz1: Zuordnungsnorm: Welche Gebietskörperschaft den Aufwand der Behörde trägt, regeln andere Gesetze (Finanzverfassung), nicht dieses Paket.
* @nicht-modelliert p36/t1/satz2: Verweis auf den Strafvollzug nach dem Verwaltungsstrafgesetz, das hier nicht modelliert wird.
* Das Ermessen der Behörde („kann“), die Höhe der Strafe im Einzelfall, das Rechtsmittel gegen die Strafe, die Verfahrensanordnung bei Wortentzug und Entfernung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 35, 36 AVG (Ordnungs- und Mutwillensstrafen bis 726 Euro, Disziplinarrecht, Anzeige) | `betrag_grenze`, `geldstrafe_ueber_rahmen_nein`, `ohne_ermahnung_nein`, `disziplin_schliesst_geldstrafe_aus`, `mutwille_oder`

namespace AustrianLawLean.AVG.OrdnungsMutwillensstrafen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Höchstbetrag der Ordnungs- und Mutwillensstrafe in ganzen Cent: „bis 726 Euro“.
    @key p34/abs2, p35/t1 -/
def hoechstbetragCent : Nat := 72600

/-- Der Betrag liegt innerhalb des Rahmens „bis 726 Euro“ (einschließlich 726 Euro, siehe Wortlautfragen).
    @key p34/abs2, p35/t1 -/
def imRahmen (cent : Nat) : Bool := decide (cent ≤ hoechstbetragCent)

/-- Anlass der Ordnungsmaßnahme: Störung der Amtshandlung (Abs 2) oder schriftliche Eingabe (Abs 3). -/
inductive Anlass where
  /-- Eine Verhandlung, Vernehmung, ein Augenschein oder eine Beweisaufnahme (Abs 1 und 2). -/
  | amtshandlung
  /-- Eine schriftliche Eingabe (Abs 3). -/
  | schriftlicheEingabe
  deriving DecidableEq, Repr

/-- Die Ordnungsmaßnahmen des Abs 2. -/
inductive Massnahme where
  /-- Das Wort entziehen. -/
  | wortentzug
  /-- Die Entfernung verfügen. -/
  | entfernung
  /-- Die Bestellung eines Bevollmächtigten auftragen. -/
  | bevollmaechtigterAuftrag
  /-- Eine Ordnungsstrafe in ganzen Cent. -/
  | geldstrafe (cent : Nat)
  deriving DecidableEq, Repr

/-- Die Lage, in der die Behörde eine Ordnungsmaßnahme erwägt. Tatsachen sind Pflichtfelder, Wertungen haben
    die Voreinstellung offen. -/
structure Lage where
  /-- Störung der Amtshandlung oder schriftliche Eingabe. -/
  anlass : Anlass
  /-- Abs 2: Die Person stört die Amtshandlung oder verletzt durch ungeziemendes Benehmen den Anstand. -/
  stoerungOderUnanstand : Wertung := .offen
  /-- Abs 3: Die Person bedient sich in schriftlichen Eingaben einer beleidigenden Schreibweise. -/
  beleidigendeSchreibweise : Wertung := .offen
  /-- Die Person wurde ermahnt. -/
  ermahnt : Bool
  /-- Die Ermahnung blieb erfolglos. -/
  ermahnungErfolglos : Wertung := .offen
  /-- Die Maßnahme wurde vorher angedroht. -/
  angedroht : Bool
  /-- Die Person ist ein öffentliches Organ oder ein zur berufsmäßigen Parteienvertretung befugter Bevollmächtigter. -/
  organOderBerufsvertreter : Bool
  /-- Die Person untersteht einem Disziplinarrecht. -/
  untersteht : Bool

/-- Abs 4: öffentliches Organ oder berufsmäßiger Vertreter, der einem Disziplinarrecht untersteht.
    @key p34/abs4 -/
def Lage.disziplinarGeschuetzt (l : Lage) : Bool := l.organOderBerufsvertreter && l.untersteht

/-- Die Voraussetzungen der Maßnahmen: bei einer Amtshandlung Störung oder Unanstand, Ermahnung, erfolglose
    Ermahnung und Androhung (Abs 2); bei einer schriftlichen Eingabe die beleidigende Schreibweise (Abs 3).
    @key p34/abs2, p34/abs3 -/
def Lage.tatbestand (l : Lage) : Wertung :=
  match l.anlass with
  | .amtshandlung =>
    und l.stoerungOderUnanstand (und (ofBool l.ermahnt) (und l.ermahnungErfolglos (ofBool l.angedroht)))
  | .schriftlicheEingabe => l.beleidigendeSchreibweise

/-- Ist die Maßnahme zulässig? Die Geldstrafe scheitert feststehend am Rahmen (Abs 2, § 35) und am Disziplinarrecht
    (Abs 4); die anderen Maßnahmen gelten bei einer Amtshandlung unter den Voraussetzungen des Abs 2. Bei einer
    schriftlichen Eingabe sagt Abs 3 nur „die gleichen Ordnungsstrafen“: Die Geldstrafe hängt an der beleidigenden
    Schreibweise, jede andere Maßnahme bleibt höchstens offen.
    @key p34/abs2, p34/abs3, p34/abs4 -/
def Lage.zulaessig (l : Lage) : Massnahme → Wertung
  | .geldstrafe c =>
    if l.disziplinarGeschuetzt then nein
    else if imRahmen c then l.tatbestand else nein
  | _ =>
    match l.anlass with
    | .amtshandlung => l.tatbestand
    | .schriftlicheEingabe => und l.beleidigendeSchreibweise .offen

/-- Abs 4: Statt der Ordnungsstrafe ist die Anzeige an die Disziplinarbehörde zu erstatten, wenn die Voraussetzungen
    einer Ordnungsstrafe vorliegen und die Person geschützt ist.
    @key p34/abs4 -/
def Lage.anzeigeGeboten (l : Lage) : Wertung :=
  if l.disziplinarGeschuetzt then l.tatbestand else nein

/-- § 35: Die Lage für die Mutwillensstrafe. -/
structure Mutwille where
  /-- Die Person nimmt offenbar mutwillig die Tätigkeit der Behörde in Anspruch. -/
  offenbarMutwillig : Wertung := .offen
  /-- Die Person macht in der Absicht einer Verschleppung der Angelegenheit unrichtige Angaben. -/
  unrichtigeAngabenZurVerschleppung : Wertung := .offen

/-- § 35: Die Mutwillensstrafe ist zulässig, wenn eine der beiden Handlungen vorliegt und der Betrag im Rahmen bleibt.
    @key p35/t1 -/
def Mutwille.zulaessig (m : Mutwille) (cent : Nat) : Wertung :=
  if imRahmen cent then oder m.offenbarMutwillig m.unrichtigeAngabenZurVerschleppung else nein

/-- Ein Beispiel für eine Störung mit Ermahnung, erfolgloser Ermahnung und Androhung gegen eine Privatperson. -/
def musterStoerung : Lage where
  anlass := .amtshandlung
  stoerungOderUnanstand := .ja
  ermahnt := true
  ermahnungErfolglos := .ja
  angedroht := true
  organOderBerufsvertreter := false
  untersteht := false

/-- Rahmen beidseitig: 726 Euro sind noch im Rahmen, 726,01 Euro nicht. -/
theorem betrag_grenze : imRahmen 72600 = true ∧ imRahmen 72601 = false := by decide

/-- Eine Geldstrafe über dem Rahmen ist feststehend unzulässig, auch wenn der Tatbestand offen ist. -/
theorem geldstrafe_ueber_rahmen_nein (l : Lage) (c : Nat) (h : 72600 < c) :
    l.zulaessig (.geldstrafe c) = nein := by
  have : imRahmen c = false := by
    unfold imRahmen hoechstbetragCent; exact decide_eq_false (by omega)
  by_cases hd : l.disziplinarGeschuetzt <;> simp [Lage.zulaessig, hd, this]

/-- Grenzfall der Geldstrafe an der Rahmengrenze: bei erfüllten Voraussetzungen ist 72 600 Cent zulässig, 72 601 nicht. -/
theorem geldstrafe_grenze :
    musterStoerung.zulaessig (.geldstrafe 72600) = ja ∧ musterStoerung.zulaessig (.geldstrafe 72601) = nein := by
  decide

/-- Ohne vorausgegangene Ermahnung ist bei einer Amtshandlung jede Maßnahme feststehend ausgeschlossen. -/
theorem ohne_ermahnung_nein (l : Lage) (h : l.anlass = .amtshandlung) (he : l.ermahnt = false) :
    l.tatbestand = nein := by
  unfold Lage.tatbestand
  rw [h]; simp only [he, ofBool]
  cases l.stoerungOderUnanstand <;> cases l.ermahnungErfolglos <;> cases l.angedroht <;> decide

/-- Ohne Androhung ist bei einer Amtshandlung jede Maßnahme feststehend ausgeschlossen. -/
theorem ohne_androhung_nein (l : Lage) (h : l.anlass = .amtshandlung) (ha : l.angedroht = false) :
    l.tatbestand = nein := by
  unfold Lage.tatbestand
  rw [h]; simp only [ha, ofBool]
  cases l.stoerungOderUnanstand <;> cases l.ermahnungErfolglos <;> cases l.ermahnt <;> decide

/-- Ein offenes Merkmal bei sonst erfüllten Voraussetzungen macht die Maßnahme offen, nicht unzulässig. -/
theorem stoerung_offen_bleibt_offen :
    { musterStoerung with stoerungOderUnanstand := .offen }.zulaessig .wortentzug = offen := by decide

/-- Abs 4: Wer geschützt ist, bekommt keine Ordnungsstrafe, gleich welche Merkmale vorliegen. -/
theorem disziplin_schliesst_geldstrafe_aus (l : Lage) (c : Nat) (h : l.disziplinarGeschuetzt = true) :
    l.zulaessig (.geldstrafe c) = nein := by
  simp [Lage.zulaessig, h]

/-- Abs 4 nach dem Modell: Die anderen Ordnungsmaßnahmen bleiben gegen einen geschützten Vertreter zulässig
    (Wortlautfrage, siehe Befunde). -/
theorem disziplin_nur_geldstrafe :
    { musterStoerung with organOderBerufsvertreter := true, untersteht := true }.zulaessig .wortentzug = ja ∧
    { musterStoerung with organOderBerufsvertreter := true, untersteht := true }.zulaessig (.geldstrafe 100) = nein := by
  decide

/-- Beide Merkmale sind nötig: Ein Berufsvertreter ohne Disziplinarrecht ist nicht geschützt, und umgekehrt. -/
theorem disziplin_beide_merkmale :
    { musterStoerung with organOderBerufsvertreter := true, untersteht := false }.zulaessig (.geldstrafe 100) = ja ∧
    { musterStoerung with organOderBerufsvertreter := false, untersteht := true }.zulaessig (.geldstrafe 100) = ja := by
  decide

/-- Statt der Strafe die Anzeige: bei einem geschützten Vertreter mit erfüllten Voraussetzungen ist sie geboten,
    bei einer Privatperson nicht. -/
theorem anzeige_statt_strafe :
    { musterStoerung with organOderBerufsvertreter := true, untersteht := true }.anzeigeGeboten = ja ∧
    musterStoerung.anzeigeGeboten = nein := by
  decide

/-- Bei einer schriftlichen Eingabe ist die Geldstrafe bei beleidigender Schreibweise zulässig. -/
theorem schriftlich_geldstrafe :
    ({ anlass := .schriftlicheEingabe, beleidigendeSchreibweise := .ja, ermahnt := false, angedroht := false,
       organOderBerufsvertreter := false, untersteht := false } : Lage).zulaessig (.geldstrafe 5000) = ja := by
  decide

/-- Bei einer schriftlichen Eingabe sagt Abs 3 nichts Sicheres über die anderen Maßnahmen: höchstens offen, nie ja. -/
theorem schriftlich_andere_massnahmen_nie_ja (l : Lage) (h : l.anlass = .schriftlicheEingabe) (m : Massnahme)
    (hm : ∀ c, m ≠ .geldstrafe c) : l.zulaessig m ≠ ja := by
  cases m with
  | geldstrafe c => exact absurd rfl (hm c)
  | _ => simp [Lage.zulaessig, h]; cases l.beleidigendeSchreibweise <;> decide

/-- § 35: Eine der beiden Handlungen genügt (feststehend schlägt offen). -/
theorem mutwille_oder :
    (Mutwille.zulaessig { offenbarMutwillig := .ja } 100 = ja) ∧
    (Mutwille.zulaessig { unrichtigeAngabenZurVerschleppung := .ja } 100 = ja) ∧
    (Mutwille.zulaessig { offenbarMutwillig := .nein, unrichtigeAngabenZurVerschleppung := .nein } 100 = nein) ∧
    (Mutwille.zulaessig {} 100 = offen) := by decide

/-- § 35: Rahmen beidseitig. -/
theorem mutwille_rahmen :
    Mutwille.zulaessig { offenbarMutwillig := .ja } 72600 = ja ∧
    Mutwille.zulaessig { offenbarMutwillig := .ja } 72601 = nein := by decide

end AustrianLawLean.AVG.OrdnungsMutwillensstrafen
