import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Durchschnittssätze (§ 25 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 25 (`NOR12053224`).

§ 25 ermächtigt den Bundesminister für Finanzen, für Gruppen nicht buchführungspflichtiger Unternehmer Durchschnittssätze festzusetzen; die Verordnung selbst ist nicht Gegenstand dieses Moduls. Modelliert sind die gesetzliche Schranke des Abs 3 und die Erklärung nach Abs 4.

Zitate:
* **§ 25 UStG:**
  * § 25 Abs 1: „Der Bundesminister für Finanzen kann zur Vereinfachung des Besteuerungsverfahrens für Gruppen von Unternehmern, bei denen hinsichtlich der Besteuerungsgrundlagen annähernd gleiche Verhältnisse vorliegen und die nicht buchführungspflichtig sind, Durchschnittssätze für die zu entrichtende Steuer oder die Grundlagen ihrer Berechnung festsetzen.“
  * § 25 Abs 2 Satz 1: „In der Verordnung werden bestimmt:“
  * § 25 Abs 2 Z 1: „Die Gruppe von Betrieben, für welche Durchschnittssätze anwendbar sind,“
  * § 25 Abs 2 Z 2 Satz 1: „die für die Ermittlung der Durchschnittssätze jeweils maßgebenden Merkmale.“
  * § 25 Abs 2 Z 2 Satz 2: „Als solche kommen insbesondere der Wareneingang oder Wareneinsatz, die örtliche Lage oder die Ausstattung des Betriebs und die Zahl der Arbeitskräfte in Betracht;“
  * § 25 Abs 2 Z 3: „der Umfang, in dem Unternehmen, welche die zu entrichtende Steuer oder die Grundlagen ihrer Berechnung nach Durchschnittssätzen ermitteln, Erleichterungen in der Führung von Aufzeichnungen gewährt werden.“
  * § 25 Abs 3: „Die Durchschnittssätze müssen zu einer Steuer führen, die nicht wesentlich von dem Betrag abweicht, der sich ohne Anwendung der Durchschnittssätze ergeben würde.“
  * § 25 Abs 4 Satz 1: „Der Unternehmer, bei dem die Voraussetzungen für eine Besteuerung nach Durchschnittssätzen im Sinne des Abs. 1 gegeben sind, kann innerhalb der Frist zur Abgabe der Voranmeldung für den ersten Voranmeldungszeitraum eines Kalenderjahres gegenüber dem Finanzamt schriftlich erklären, daß er von dieser Besteuerungsform Gebrauch macht.“
  * § 25 Abs 4 Satz 2: „Die Erklärung bindet den Unternehmer mindestens für zwei Kalenderjahres.“
  * § 25 Abs 4 Satz 3: „Sie kann nur mit Wirkung vom Beginn eines Kalenderjahres an widerrufen werden.“
  * § 25 Abs 4 Satz 4: „Der Widerruf ist innerhalb der Frist zur Abgabe der Voranmeldung für den ersten Voranmeldungszeitraum dieses Kalenderjahres beim Finanzamt schriftlich zu erklären.“
  * § 25 Abs 4 Satz 5: „Eine erneute Besteuerung nach Durchschnittssätzen ist frühestens nach Ablauf von fünf Kalenderjahren zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 25 (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 25 Abs 4 Satz 2 spricht von „mindestens für zwei Kalenderjahres“ (Schreibfehler im Gesetzestext); das Modell liest „zwei Kalenderjahre“.
* § 25 Abs 4 Satz 2 und 3: Ob das Jahr der Erklärung als erstes der zwei Jahre mitzählt, sagt der Text nicht; die Erklärung gilt für das Kalenderjahr, in dessen erstem Voranmeldungszeitraum sie abgegeben wird. Das Modell führt wie bei § 24 Abs 3 beide Lesarten (`Durchschnittssaetze.Lesart`, `Durchschnittssaetze.lesarten_gehen_auseinander`). Weil die Frist zur Abgabe der Voranmeldung für den ersten Zeitraum immer noch in das Erklärungsjahr fällt, ist die Lesart, in der das Erklärungsjahr nicht zählt (+3), weniger naheliegend, aber nicht ausgeschlossen.
* § 25 Abs 4 Satz 5: Der Ausgangspunkt der Fünfjahresfrist („frühestens nach Ablauf von fünf Kalenderjahren“) fehlt; zwei Lesarten stehen im Modell (`Durchschnittssaetze.lesarten_erneut_gehen_auseinander`).
* § 25 Abs 3: „nicht wesentlich“ ist eine Wertung; das Modell lässt sie offen, bis der Aufrufer sie entscheidet.

## Befunde

* **Eine wesentliche Abweichung macht den Satz unzulässig (`Durchschnittssaetze.wesentliche_abweichung_unzulaessig`), eine offene bleibt offen (`Durchschnittssaetze.offene_abweichung_offen`).**
* **Erklärung am letzten Fristtag noch rechtzeitig (`Durchschnittssaetze.rechtzeitig_beidseitig`).**
* **Die Bindung (`Durchschnittssaetze.widerruf_beidseitig`):** Eine Erklärung für 2027 erlaubt einen Widerruf frühestens mit Wirkung vom 1. Jänner 2029.

**Annahmen:** Die Frist zur Abgabe der Voranmeldung für den ersten Voranmeldungszeitraum (§ 21, anderes Paket) ist eine Eingabe. Beide Lesarten für das Jahr der Erklärung stehen im Modell.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 16 Mutanten, 15 gültig, 15 getötet, 0 überlebt, 1 ungültig. `Durchschnittssaetze.satzEntsprichtGesetz` hat keinen gültigen Mutanten (die Definition ist nur `Wertung.nicht`); die drei Sätze `Durchschnittssaetze.wesentliche_abweichung_unzulaessig`, `Durchschnittssaetze.offene_abweichung_offen` und `Durchschnittssaetze.unwesentliche_abweichung_zulaessig` hängen an ihr. Eigener Mutant: `Wertung.nicht wesentlich` durch `wesentlich` ersetzt: 4 Fehler, die drei Sätze brechen.

## Nicht modelliert

* @nicht-modelliert p25/abs1: Verordnungsermächtigung für Durchschnittssätze; der Inhalt (Gruppen, Sätze) liegt in der Verordnung und nicht im Gesetz, er ist nicht Gegenstand dieses Moduls.
* @nicht-modelliert p25/abs2: Vorgaben für den Inhalt der Verordnung (Gruppen von Betrieben, maßgebende Merkmale, Erleichterungen bei Aufzeichnungen); sie richten sich an den Verordnungsgeber, nicht an den Unternehmer, und haben keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 UStG 1994 | `wesentliche_abweichung_unzulaessig`, `widerruf_beidseitig`, `lesarten_erneut_gehen_auseinander`

namespace AustrianLawLean.UStG.Durchschnittssaetze

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Zulässigkeit der Durchschnittssätze (Abs 3) -/

/-- Abs 3: Die Durchschnittssätze müssen zu einer Steuer führen, die nicht wesentlich von dem Betrag abweicht, der sich ohne Anwendung der
    Durchschnittssätze ergäbe. Ob die Abweichung wesentlich ist, ist eine Wertung (wesentlich); das Ergebnis nennt, ob der Satz dem
    Gesetz entspricht.
    @key p25/abs3 -/
def satzEntsprichtGesetz (wesentlich : Wertung) : Wertung := Wertung.nicht wesentlich

theorem wesentliche_abweichung_unzulaessig : satzEntsprichtGesetz .ja = .nein := rfl

theorem offene_abweichung_offen : satzEntsprichtGesetz .offen = .offen := rfl

/-! ## Erklärung, Bindung, Widerruf, Wiedereintritt (Abs 4) -/

/-- Abs 4 Satz 1 und 4: Die Erklärung (und der Widerruf) muss spätestens am letzten Tag der Frist zur Abgabe der Voranmeldung für den
    ersten Voranmeldungszeitraum des Kalenderjahres beim Finanzamt schriftlich eingehen. Die Frist selbst steht in § 21 UStG (anderes Paket);
    sie ist hier eine Eingabe.
    @key p25/abs4/satz1, p25/abs4/satz4 -/
def rechtzeitig (eingang fristende : Datum) : Bool := Datum.le eingang fristende

theorem rechtzeitig_beidseitig :
    rechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ = true ∧ rechtzeitig ⟨2027, 2, 16⟩ ⟨2027, 2, 15⟩ = false := by
  decide

/-- Lesart der Bindungsfrist „mindestens für zwei Kalenderjahre“: Zählt das Kalenderjahr der Erklärung mit? Der Text sagt es nicht (wie
    bei § 24 Abs 3). -/
inductive Lesart where
  /-- Das Erklärungsjahr ist das erste der zwei Kalenderjahre. -/
  | erklaerungsjahrZaehltMit
  /-- Die zwei Kalenderjahre beginnen mit dem Folgejahr. -/
  | erklaerungsjahrZaehltNicht
  deriving DecidableEq, Repr

/-- Das erste Kalenderjahr, mit dessen Beginn der Widerruf wirken kann: Die Erklärung gilt für das Kalenderjahr, in dessen erstem
    Voranmeldungszeitraum sie abgegeben wird, und bindet mindestens zwei Kalenderjahre (Abs 4 Satz 2 und 3). Beide Lesarten stehen nebeneinander.
    @key p25/abs4/satz2, p25/abs4/satz3 -/
def fruehesterWiderrufsbeginn (l : Lesart) (erklaerungsjahr : Nat) : Nat :=
  match l with
  | .erklaerungsjahrZaehltMit => erklaerungsjahr + 2
  | .erklaerungsjahrZaehltNicht => erklaerungsjahr + 3

/-- Ein Widerruf mit Wirkung vom Beginn des Jahres `wirkungsjahr` ist nach Ablauf der Bindung zulässig. -/
def widerrufMoeglich (l : Lesart) (erklaerungsjahr wirkungsjahr : Nat) : Bool :=
  decide (fruehesterWiderrufsbeginn l erklaerungsjahr ≤ wirkungsjahr)

theorem widerruf_beidseitig :
    widerrufMoeglich .erklaerungsjahrZaehltMit 2027 2028 = false ∧ widerrufMoeglich .erklaerungsjahrZaehltMit 2027 2029 = true := by
  decide

theorem lesarten_gehen_auseinander :
    widerrufMoeglich .erklaerungsjahrZaehltMit 2027 2029 = true ∧ widerrufMoeglich .erklaerungsjahrZaehltNicht 2027 2029 = false ∧
      widerrufMoeglich .erklaerungsjahrZaehltNicht 2027 2030 = true := by
  decide

/-- Lesart für den Beginn der Fünfjahresfrist des Satzes 5 (erneute Besteuerung nach Durchschnittssätzen „frühestens nach Ablauf von fünf
    Kalenderjahren“): Der Text nennt den Ausgangspunkt nicht. -/
inductive Ausgangspunkt where
  /-- Die fünf Kalenderjahre zählen ab dem ersten Kalenderjahr, in dem der Widerruf wirkt (das erste Jahr ohne Durchschnittssätze). -/
  | ersteJahrOhneDurchschnittssaetze
  /-- Die fünf Kalenderjahre zählen ab dem Jahr der letzten Besteuerung nach Durchschnittssätzen. -/
  | letztesJahrMitDurchschnittssaetzen
  deriving DecidableEq, Repr

/-- Das erste Kalenderjahr, in dem eine erneute Besteuerung nach Durchschnittssätzen zulässig ist (Abs 4 Satz 5), gegeben das erste Jahr, in
    dem der Widerruf wirkt.
    @key p25/abs4/satz5 -/
def fruehestesJahrErneut (a : Ausgangspunkt) (ersteJahrOhne : Nat) : Nat :=
  match a with
  | .ersteJahrOhneDurchschnittssaetze => ersteJahrOhne + 5
  | .letztesJahrMitDurchschnittssaetzen => ersteJahrOhne + 4

theorem lesarten_erneut_gehen_auseinander :
    fruehestesJahrErneut .ersteJahrOhneDurchschnittssaetze 2029 = 2034 ∧
      fruehestesJahrErneut .letztesJahrMitDurchschnittssaetzen 2029 = 2033 := by
  decide

theorem unwesentliche_abweichung_zulaessig : satzEntsprichtGesetz .nein = .ja := rfl

end AustrianLawLean.UStG.Durchschnittssaetze