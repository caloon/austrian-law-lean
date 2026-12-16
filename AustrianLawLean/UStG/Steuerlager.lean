import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Steuersatz

/-!
# Steuerlager (§ 24b UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 24b (`NOR40268790`).

§ 24b ermächtigt den Bundesminister für Finanzen zu einer Verordnung; die Steuerbefreiungen entstehen erst durch sie. Der Inhalt der Verordnung ist nicht Gegenstand dieses Moduls. Modelliert sind die Schranken und Rechtsfolgen, die das Gesetz selbst bestimmt (Abs 2 Z 1 und 2, Abs 3, Abs 5 Satz 1).

Zitate:
* **§ 24b UStG:**
  * § 24b Abs 1 Satz 1: „Der Bundesminister für Finanzen kann durch Verordnung bestimmen, dass unter den Voraussetzungen des Abs. 2 bis 5 folgende oder einige der folgenden Umsätze steuerfrei sind:“
  * § 24b Abs 1 Z 1: „Die Einfuhr von Gegenständen, die einer anderen Lagerregelung als der Zollagerregelung unterliegen sollen.“
  * § 24b Abs 1 Z 2 Satz 1: „Die Lieferung von Gegenständen,“
  * § 24b Abs 1 Z 2 lit a: „die zollamtlich erfaßt und gegebenenfalls vorläufig verwahrt bleiben sollen,“
  * § 24b Abs 1 Z 2 lit b: „die einer Freilagerregelung unterliegen sollen,“
  * § 24b Abs 1 Z 2 lit c: „die einer Zollagerregelung oder einer Regelung für den aktiven Veredelungsverkehr unterliegen sollen,“
  * § 24b Abs 1 Z 2 lit d: „die im Inland einer anderen Lagerregelung als der Zollagerregelung unterliegen sollen.“
  * § 24b Abs 1 Z 3: „Die Lieferung von Gegenständen, die sich in den unter Z 2 genannten Regelungen befinden.“
  * § 24b Abs 1 Z 4: „Die Lieferung von Gegenständen, die sich im Zollverfahren der vorübergehenden Verwendung bei vollständiger Befreiung der Eingangsabgaben, im externen Versandverfahren oder im internen gemeinschaftlichen Versandverfahren befinden.“
  * § 24b Abs 1 Z 5: „Die sonstigen Leistungen, die mit den unter Z 2 bis 4 genannten Lieferungen zusammenhängen.“
  * § 24b Abs 2 Z 1 Satz 1: „Bei den Gegenständen der Lieferung oder Einfuhr darf es sich nicht um solche handeln, die für eine endgültige Verwendung oder einen Endverbrauch bestimmt sind.“
  * § 24b Abs 2 Z 1 Satz 2: „Bei einer anderen Regelung als einer Zollagerregelung dürfen die Gegenstände überdies nicht zur Lieferung auf der Einzelhandelsstufe bestimmt sein.“
  * § 24b Abs 2 Z 2: „Bei Verlassen der unter Abs. 1 genannten Regelungen muß die zu entrichtende Steuer jenem Betrag entsprechen, der bei der Steuerpflicht der befreiten Umsätze zu entrichten gewesen wäre.“
  * § 24b Abs 3: „Die nach Abs. 2 Z 2 zu entrichtende Steuer wird von der Person geschuldet, die veranlaßt, dass die Gegenstände die im Abs. 1 angeführten Regelungen verlassen.“
  * § 24b Abs 4 Satz 1: „Der Bundesminister für Finanzen kann für die Umsätze gemäß Abs. 1 und für die bei Verlassen der unter Abs. 1 genannten Verfahren geschuldete Steuer von den §§ 4, 12, 18 bis 21 abweichende Regelungen treffen.“
  * § 24b Abs 4 Satz 2: „In der Verordnung wird das im Steuerlager einzuhaltende Verfahren geregelt.“
  * § 24b Abs 5 Satz 1: „Die Eröffnung eines Steuerlagers bedarf einer Bewilligung.“
  * § 24b Abs 5 Satz 2: „In der Verordnung werden festgelegt:“
  * § 24b Abs 5 Strich 1: „welche Voraussetzungen für die Bewilligung als Steuerlager erforderlich sind;“
  * § 24b Abs 5 Strich 2: „welche Aufzeichnungen der Unternehmer, dem ein Steuerlager bewilligt wurde, zu führen hat und welche Unterlagen er aufzubewahren hat;“
  * § 24b Abs 5 Strich 3: „welche Haftungen den Unternehmer, dem ein Steuerlager bewilligt wurde, hinsichtlich der Vorgänge im Steuerlager treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 24b (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 24b Abs 2 Z 1 Satz 2: „Bei einer anderen Regelung als einer Zollagerregelung dürfen die Gegenstände überdies nicht zur Lieferung auf der Einzelhandelsstufe bestimmt sein“: bei der Zollagerregelung ist die Einzelhandelsbestimmung also unschädlich; das Modell folgt dem Wortlaut.

## Befunde

* **Endverbrauch schließt die Befreiung immer aus (`Steuerlager.endverbrauch_nie`).**
* **Einzelhandel schadet nur außerhalb der Zollagerregelung (`Steuerlager.einzelhandel_nur_bei_zollager`).**
* **Beim Verlassen schuldet der Veranlasser die Steuer, die ohne Befreiung angefallen wäre (`Steuerlager.verlassen_zahlt_steuer_ohne_befreiung`, `Steuerlager.veranlasser_schuldet`).**
* **Eröffnung nur mit Bewilligung (`Steuerlager.eroeffnung_braucht_bewilligung`).**

**Annahmen:** Die Schranken des Abs 2 Z 1 sind Voraussetzungen für eine Verordnung, nicht für den Einzelfall; das Modell prüft, ob eine Befreiung nach den gesetzlichen Schranken überhaupt vorgesehen werden darf.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 12 Mutanten, 11 gültig, 11 getötet, 0 überlebt, 1 ungültig. Keine Zeile offen.

## Nicht modelliert

* @nicht-modelliert p24b/abs1: Verordnungsermächtigung (Katalog der möglichen Umsätze: Einfuhr, Lieferungen in Lagerregelungen, zugehörige sonstige Leistungen); die Befreiungen entstehen erst durch die Verordnung, deren Inhalt nicht im Gesetz steht.
* @nicht-modelliert p24b/abs4: Verordnungsermächtigung zu abweichenden Regelungen der §§ 4, 12, 18 bis 21 und zum Verfahren im Steuerlager: Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht.
* @nicht-modelliert p24b/abs5/satz2: Inhalt der Verordnung (Voraussetzungen der Bewilligung, Aufzeichnungen, Haftungen): Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht.
* @nicht-modelliert p24b/abs5/strich1: Inhalt der Verordnung (siehe Satz 2): Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht.
* @nicht-modelliert p24b/abs5/strich2: Inhalt der Verordnung (siehe Satz 2): Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht.
* @nicht-modelliert p24b/abs5/strich3: Inhalt der Verordnung (siehe Satz 2): Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24b UStG 1994 | `einzelhandel_nur_bei_zollager`, `endverbrauch_nie`

namespace AustrianLawLean.UStG.Steuerlager

/-! ## Steuerlager (§ 24b UStG): Verordnungsermächtigung und ihre gesetzlichen Schranken -/

/-- Welche Lagerregelung der Gegenstand unterliegt (Abs 2 Z 1 unterscheidet die Zollagerregelung von anderen Regelungen). -/
inductive Lagerregelung where
  /-- Zollagerregelung. -/
  | zollager
  /-- Eine andere Lagerregelung (etwa Freilager). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Tatsachen zu den Schranken des Abs 2 Z 1. -/
structure Gegenstand where
  /-- Lagerregelung. -/
  regelung : Lagerregelung
  /-- Der Gegenstand ist für eine endgültige Verwendung oder einen Endverbrauch bestimmt. -/
  fuerEndverbrauch : Bool
  /-- Der Gegenstand ist zur Lieferung auf der Einzelhandelsstufe bestimmt. -/
  fuerEinzelhandel : Bool
  deriving Repr

/-- Abs 2 Z 1: Eine Verordnung darf die Steuerbefreiung nur vorsehen, wenn der Gegenstand nicht für eine endgültige Verwendung
    oder einen Endverbrauch bestimmt ist und (bei einer anderen Regelung als der Zollagerregelung) nicht zur Lieferung auf der
    Einzelhandelsstufe.
    @key p24b/abs2/z1 -/
def befreiungErlaubt (g : Gegenstand) : Bool :=
  !g.fuerEndverbrauch && (g.regelung == .zollager || !g.fuerEinzelhandel)

/-- Abs 2 Z 2: Wird der Gegenstand aus der Lagerregelung genommen (die Befreiung endet), ist jene Steuer zu entrichten, die bei Steuerpflicht der
    Umsätze zu entrichten gewesen wäre: die Steuer nach Satz und Bemessungsgrundlage (Cent, nach unten gerundet wie in `Steuersatz.steuer`).
    Solange der Gegenstand im Steuerlager bleibt, fällt nichts an.
    @key p24b/abs2/z2 -/
def steuerBeimVerlassen (verlassen : Bool) (satz : Steuersatz.Satz) (bemessungsgrundlage : Nat) : Nat :=
  if verlassen then Steuersatz.steuer satz bemessungsgrundlage else 0

/-- Abs 3: Schuldner der Steuer ist, wer das Verlassen der Lagerregelung veranlasst (Personen als Kennzahlen, `true` für den Veranlasser).
    @key p24b/abs3 -/
def schuldnerBeimVerlassen (person veranlasser : Nat) : Bool := person == veranlasser

/-- Abs 5 Satz 1: Die Eröffnung eines Steuerlagers bedarf einer Bewilligung.
    @key p24b/abs5/satz1 -/
def steuerlagerEroeffnenErlaubt (bewilligt : Bool) : Bool := bewilligt

theorem einzelhandel_nur_bei_zollager (e : Bool) :
    befreiungErlaubt { regelung := .zollager, fuerEndverbrauch := false, fuerEinzelhandel := e } = true ∧
      befreiungErlaubt { regelung := .andere, fuerEndverbrauch := false, fuerEinzelhandel := true } = false ∧
      befreiungErlaubt { regelung := .andere, fuerEndverbrauch := false, fuerEinzelhandel := false } = true := by
  cases e <;> decide

theorem endverbrauch_nie (r : Lagerregelung) (e : Bool) :
    befreiungErlaubt { regelung := r, fuerEndverbrauch := true, fuerEinzelhandel := e } = false := by
  simp [befreiungErlaubt]

theorem eroeffnung_braucht_bewilligung : steuerlagerEroeffnenErlaubt true = true ∧ steuerlagerEroeffnenErlaubt false = false := by decide

theorem verlassen_zahlt_steuer_ohne_befreiung :
    steuerBeimVerlassen true .normal 10000 = 2000 ∧ steuerBeimVerlassen true .zehn 10000 = 1000 ∧ steuerBeimVerlassen false .normal 10000 = 0 := by
  decide

theorem verlassen_gleich_steuerpflichtig (s : Steuersatz.Satz) (b : Nat) : steuerBeimVerlassen true s b = Steuersatz.steuer s b := rfl

theorem veranlasser_schuldet : schuldnerBeimVerlassen 7 7 = true ∧ schuldnerBeimVerlassen 8 7 = false := by decide

end AustrianLawLean.UStG.Steuerlager
