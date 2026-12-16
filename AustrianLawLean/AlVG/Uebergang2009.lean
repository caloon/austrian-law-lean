import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 135/2009 (Art. 79 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 79 (`NOR40112862`).

Zitate:
* **Art. 79 AlVG (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort „BGBl. I Nr. 135/2009“ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfragen ohne Rechtssatz (nicht entschieden):
* **Gegenstand des Art. 79:** Der Text betrifft ein Änderungspaket des Jahres 2009 (Änderungen von ABGB, Ehegesetz, StGB, Steuergesetzen und weiteren Gesetzen); ein Bezug zum Arbeitslosenversicherungsgesetz ergibt sich nur aus der Fundstelle im RIS (Anmerkungsartikel des AlVG). Das Modell bildet den Text ab, ohne den Bezug zum AlVG zu bewerten.
* **„Strafsachen“ und „Strafbestimmungen“ (Abs 2):** Welche Strafbestimmungen „durch dieses Bundesgesetz geändert“ sind, sagt der Text nicht; das Modell nimmt die Tatsachen (Urteil erster Instanz vor dem 1. Jänner 2010, Aufhebung) als Eingabe.

## Befunde

* **Inkrafttreten (`inkraft_beispiele`):** Die in Abs 1 genannten Artikel treten mit 1. Jänner 2010 in Kraft; für alle anderen Artikel sagt Abs 1 nichts.
* **Strafsachen (`vorgehen_beispiele`):** Die geänderten Strafbestimmungen sind nicht anzuwenden, wenn das Urteil erster Instanz vor dem Inkrafttreten gefällt wurde; nach Aufhebung des Urteils ist nach den §§ 1 und 61 StGB vorzugehen.

**Annahmen:** (1) Die Artikelnummern sind die des Änderungsgesetzes BGBl. I Nr. 135/2009. (2) Die §§ 1 und 61 StGB selbst sind nicht modelliert (siehe StGB-Modul, falls vorhanden).

## Mutationstest

`tools/mutiere.py`, 56 Mutanten, 56 gültig, 56 getötet, 0 überlebt (die 30 Mutanten der Liste `artikel` werden durch `artikel_zeilenweise` getötet). Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

Keine. Jede Stelle trägt eine Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 79 BGBl. I Nr. 135/2009 (Inkrafttreten, Strafsachen) | `inkraft_beispiele`, `vorgehen_beispiele`

namespace AustrianLawLean.AlVG.Uebergang2009

open AustrianLawLean.Grundlagen (Datum)

/-- Der Tag des Inkrafttretens der in Abs 1 genannten Artikel: 1. Jänner 2010. -/
def inkraft : Datum := ⟨2010, 1, 1⟩

/-- Die Artikel des Änderungsgesetzes, die Abs 1 nennt: Art. 2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77 und 78. -/
def artikel : List Nat := [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78]

/-- **Satz (Liste Zeile für Zeile):** Die Liste führt genau die Artikelnummern des Textes. -/
theorem artikel_zeilenweise : artikel = [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78] := by
  decide

/-- Abs 1 AlVG: Die genannten Artikel treten mit 1. Jänner 2010 in Kraft. `some true`: der Artikel steht in der Liste und gilt ab dem Tag (`tag` ist der Prüftag); `some false`: er steht in der Liste, der Tag
    liegt davor; `none`: der Artikel steht nicht in der Liste, Abs 1 sagt nichts.
    @key art79/abs1 -/
def inKraft (art : Nat) (tag : Datum) : Option Bool := if artikel.contains art then some (Datum.le inkraft tag) else none

/-- **Satz (Beispiele, beidseitig):** Art. 7 (StGB) am 31. 12. 2009 nicht, am 1. 1. 2010 in Kraft; Art. 5 nicht in der Liste; die Grenzfälle der Liste (Art. 2, Art. 78) und der Nachbarn (Art. 1, Art. 79). -/
theorem inkraft_beispiele :
    inKraft 7 ⟨2009, 12, 31⟩ = some false ∧ inKraft 7 ⟨2010, 1, 1⟩ = some true ∧ inKraft 5 ⟨2010, 1, 1⟩ = none ∧
    inKraft 2 ⟨2010, 1, 1⟩ = some true ∧ inKraft 78 ⟨2010, 1, 1⟩ = some true ∧ inKraft 1 ⟨2010, 1, 1⟩ = none ∧ inKraft 79 ⟨2010, 1, 1⟩ = none := by
  decide

/-- Das Vorgehen bei den geänderten Strafbestimmungen nach Abs 2. -/
inductive Vorgehen where
  /-- Die geänderten Strafbestimmungen sind nicht anzuwenden (Satz 1). -/
  | geaenderteNichtAnwenden
  /-- Es ist im Sinn der §§ 1 und 61 StGB vorzugehen (Satz 2). -/
  | nachStgb1Und61
  /-- Abs 2 sagt nichts. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- Abs 2 AlVG: Die geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten (1. Jänner 2010) das Urteil in erster Instanz gefällt worden ist (Satz 1); nach
    Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung des Strafverfahrens oder eines Einspruchs ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen (Satz 2).
    `urteilErsteInstanz`: der Tag des Urteils erster Instanz (`none`: keines gefällt).
    @key art79/abs2/satz1
    @key art79/abs2/satz2 -/
def vorgehen (urteilErsteInstanz : Option Datum) (aufgehoben : Bool) : Vorgehen :=
  match urteilErsteInstanz with
  | some u =>
    if Datum.lt u inkraft then (if aufgehoben then .nachStgb1Und61 else .geaenderteNichtAnwenden) else .keineAussage
  | none => .keineAussage

/-- **Satz (Beispiele, beidseitig):** Urteil am 31. 12. 2009 ohne Aufhebung: nicht anwenden; mit Aufhebung: §§ 1 und 61 StGB; Urteil am 1. 1. 2010 oder keines: keine Aussage. -/
theorem vorgehen_beispiele :
    vorgehen (some ⟨2009, 12, 31⟩) false = .geaenderteNichtAnwenden ∧ vorgehen (some ⟨2009, 12, 31⟩) true = .nachStgb1Und61 ∧
    vorgehen (some ⟨2010, 1, 1⟩) false = .keineAussage ∧ vorgehen (some ⟨2010, 1, 1⟩) true = .keineAussage ∧ vorgehen none true = .keineAussage := by
  decide

end AustrianLawLean.AlVG.Uebergang2009
