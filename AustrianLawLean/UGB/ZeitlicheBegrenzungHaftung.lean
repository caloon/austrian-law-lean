import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.OGGesellschafterpflichten

/-!
# Zeitliche Begrenzung der Haftung: Verjährung der Ansprüche gegen einen Gesellschafter (§ 159 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 159 (`NOR40069899`).

Zitate:
* **§ 159 UGB:**
  * § 159 Abs 1: „Die Ansprüche gegen einen Gesellschafter aus Verbindlichkeiten der Gesellschaft verjähren in fünf Jahren nach der Auflösung der Gesellschaft, sofern nicht der Anspruch gegen die Gesellschaft einer kürzeren Verjährung unterliegt.“
  * § 159 Abs 2: „Die Verjährung beginnt mit dem Ende des Tages, an welchem die Auflösung der Gesellschaft in das Firmenbuch des für den Sitz der Gesellschaft zuständigen Gerichts eingetragen wird.“
  * § 159 Abs 3: „Wird der Anspruch des Gläubigers gegen die Gesellschaft erst nach der Eintragung fällig, so beginnt die Verjährung mit dem Zeitpunkt der Fälligkeit.“
  * § 159 Abs 4: „Die Unterbrechung der Verjährung gegenüber der aufgelösten Gesellschaft wirkt auch gegenüber den Gesellschaftern, die der Gesellschaft zur Zeit der Auflösung angehört haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 159 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm „UGB §159“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft. Keine Rechtssätze gelesen.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 159 Abs 1 nimmt Ansprüche aus, die gegen die Gesellschaft „einer kürzeren Verjährung“ unterliegen. Ob dann nur die kürzere Dauer gilt (gerechnet ab dem Beginn nach Abs 2 und 3) oder die kürzere Verjährung samt ihrem eigenen Beginn (dem gegen die Gesellschaft), sagt der Wortlaut nicht. Das Modell rechnet beide Lesarten und gibt dazwischen `offen` (`endeDerVerjaehrung`). Ohne bekannten Beginn gegen die Gesellschaft (`beginnGegenGesellschaft = none`, kürzere Frist) ist das Ende unbestimmt (`none`) und `verjaehrt` durchgängig `offen` (`ohne_beginn_gegen_gesellschaft_offen`).
* Offen ist auch, ob die fünf Jahre ab Eintragung oder Fälligkeit (§ 159 Abs 1) bei der kürzeren Verjährung mit eigenem Beginn (erste Lesart) eine absolute Obergrenze bilden. Das Modell deckelt nicht; wäre es so, stünde nach Ablauf der fünf Jahre sicher `ja`.
* § 159 Abs 3 lässt die Verjährung „mit dem Zeitpunkt der Fälligkeit“ beginnen, Abs 2 „mit dem Ende des Tages“ der Eintragung. Innerhalb desselben Kalendertags ergibt sich kein verschiedenes Fristende (die Frist von fünf Jahren endet mit Ablauf des Tages, der durch seine Zahl dem Tag des Ereignisses entspricht, § 902 Abs 2 ABGB); das Modell rechnet daher mit Kalendertagen und unterscheidet nicht nach der Uhrzeit.
* Eine Verjährungsfrist, die an einem Samstag, Sonntag oder Feiertag endet, endet am nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; OGH 1 Ob 55/13i, 7 Ob 157/07z, RS0017550, siehe `Grundlagen.Fristende`); das Modell rechnet das Ende mit `OGGesellschafterpflichten.verjaehrungsende` (nur der Karfreitag bleibt `offen`), wie das OG-Modul zu § 113. Für den Samstag fand sich keine Entscheidung zu einer Verjährung nach 2012 (Annahme).
* § 159 Abs 4 spricht von der „Unterbrechung der Verjährung“; das Modell führt, wer von ihr erfasst wird (`unterbrechungWirktGegenueber`), nicht die Voraussetzungen der Unterbrechung selbst.
* Wie sich § 159 zu § 160 Abs 1 verhält (Nachhaftung des ausgeschiedenen Gesellschafters; Modul `Personengesellschaften`), sagt § 159 nicht; beide Vorschriften werden getrennt modelliert.

## Befunde

* **Fünf Jahre ab Eintragung (`verjaehrungsbeginn`, `endeDerVerjaehrung`, `verjaehrt`):** Die Verjährung der Ansprüche gegen einen Gesellschafter aus Gesellschaftsverbindlichkeiten läuft fünf Jahre ab der Eintragung der Auflösung, bei späterer Fälligkeit ab dieser (`nachhaftung_beginn_beispiele`, `grenzfall_fuenf_jahre`).
* **Kürzere Verjährung (`lesarten_kuerzere_frist`, `ohne_beginn_gegen_gesellschaft_offen`):** Unterliegt der Anspruch gegen die Gesellschaft einer kürzeren Verjährung, ist das Ergebnis zwischen den Lesarten `offen`; ist der Beginn gegen die Gesellschaft nicht angegeben (`beginnGegenGesellschaft = none`), liefert `endeDerVerjaehrung` `none` und `verjaehrt` durchgängig `offen`.
* **Fristende am Wochenende (`grenzfall_wochenende`):** Fällt das rechnerische Ende auf einen Samstag, endet die Verjährung am nächsten Werktag; bis dahin ist der Anspruch nicht verjährt (nur ein Ende am Karfreitag bleibt `offen`).
* **Unterbrechung (`unterbrechungWirktGegenueber`):** Die Unterbrechung gegenüber der aufgelösten Gesellschaft wirkt gegenüber den Gesellschaftern, die ihr zur Zeit der Auflösung angehörten; für andere sagt Abs 4 nichts (`none`).

**Annahmen:**
* Die Eintragung der Auflösung im Firmenbuch und die Fälligkeit sind Tatsachen (Kalendertage); ohne Eintragung hat die Verjährung nach § 159 nicht begonnen (`offen`).
* Die Verjährung endet mit Ablauf des Tages, der der Zahl nach dem Ereignistag entspricht (Fristen nach Jahren und Monaten, `Datum.plusJahre`, `Datum.plusMonate` mit Klemmregel).
* Die kürzere Verjährung gegen die Gesellschaft wird in ganzen Monaten übergeben; sie gilt nur, wenn sie kürzer als sechzig Monate ist.
* Hemmung und andere Unterbrechungsgründe werden nicht gerechnet.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 28 Mutanten, 22 gültig, 18 getötet, 4 überlebt, 6 ungültig (Fehler in einer Definition). `grenzfall_karfreitag` und `kuerzere_frist_grenze` töten die Mutanten zu `k < 59` und zum Karfreitag.
* Überlebende, alle gleichwertig: `Datum.lt` zu `Datum.le` in `verjaehrungsbeginn` (bei gleichem Tag derselbe Tag); vertauschte Argumente von `verjaehrungsbeginn` (das Ergebnis ist in beiden Fällen der spätere Tag); `k < 61` und `k ≤ 60` (60 Monate sind fünf Jahre, dasselbe Datum).
* Keine Sätze ohne brechenden Mutanten.

## Nicht modelliert

* Hemmung, Unterbrechung und Neubeginn der Verjährung im Einzelnen (Abs 4 führt nur den Adressatenkreis), die Verbindlichkeiten selbst und ihre Fälligkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 159 UGB (zeitliche Begrenzung der Gesellschafterhaftung) | `nachhaftung_beginn_beispiele`, `grenzfall_fuenf_jahre`, `grenzfall_spaete_faelligkeit`, `grenzfall_wochenende`, `lesarten_kuerzere_frist`, `ohne_beginn_gegen_gesellschaft_offen`, `nicht_kuerzer`

namespace AustrianLawLean.UGB.ZeitlicheBegrenzungHaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.UGB.OGGesellschafterpflichten (verjaehrungsende)

/-- Ein Anspruch gegen einen Gesellschafter aus einer Verbindlichkeit der aufgelösten Gesellschaft. -/
structure Gesellschafteranspruch where
  /-- Tag, an dem die Auflösung der Gesellschaft in das Firmenbuch eingetragen wird; `none`: noch nicht eingetragen. -/
  aufloesungEingetragenAm : Option Datum
  /-- Tag der Fälligkeit des Anspruchs gegen die Gesellschaft. -/
  faelligAm : Datum
  /-- Dauer der kürzeren Verjährung des Anspruchs gegen die Gesellschaft in Monaten, falls er einer kürzeren Verjährung unterliegt. -/
  kuerzereVerjaehrungMonate : Option Nat := none
  /-- Beginn der kürzeren Verjährung nach den für den Anspruch gegen die Gesellschaft geltenden Regeln, falls bekannt. Pflichtfeld; bei `kuerzereVerjaehrungMonate = some k` mit `k < 60` und `none` steht das Ende nach Lesart A nicht fest, sodass `endeDerVerjaehrung` `none` und `verjaehrt` `.offen` liefert. -/
  beginnGegenGesellschaft : Option Datum

/-- § 159 Abs 2 und 3: Die Verjährung beginnt mit dem Ende des Tages, an dem die Auflösung in das Firmenbuch eingetragen wird; wird der Anspruch gegen die Gesellschaft erst nach der Eintragung fällig, mit dem Zeitpunkt der Fälligkeit.
    Beide Zeitpunkte werden als Kalendertag gerechnet (Annahme).
    @key p159/abs2
    @key p159/abs3 -/
def verjaehrungsbeginn (eintragung faellig : Datum) : Datum :=
  if Datum.lt eintragung faellig then faellig else eintragung

/-- § 159 Abs 1: Das Ende der Verjährung der Ansprüche gegen einen Gesellschafter: fünf Jahre nach dem Beginn, sofern nicht der Anspruch gegen die Gesellschaft einer kürzeren Verjährung unterliegt; dann zwei Lesarten (kürzere Dauer ab dem Beginn nach Abs 2 und 3, oder kürzere
    Verjährung mit dem Beginn gegen die Gesellschaft), zwischen denen das Ende `offen` ist. `none`, wenn die Auflösung noch nicht eingetragen ist (die Verjährung hat nach § 159 nicht begonnen) oder eine kürzere Verjährung (`k < 60`) ohne bekannten Beginn gegen die Gesellschaft (`beginnGegenGesellschaft = none`) vorliegt.
    @key p159/abs1 -/
def endeDerVerjaehrung (a : Gesellschafteranspruch) : Option Ende :=
  match a.aufloesungEingetragenAm with
  | none => none
  | some e =>
    let b := verjaehrungsbeginn e a.faelligAm
    match a.kuerzereVerjaehrungMonate with
    | some k =>
      if k < 60 then
        match a.beginnGegenGesellschaft with
        | none => none
        | some bg =>
          let lesartB := verjaehrungsende (Datum.plusMonate b k)
          let lesartA := verjaehrungsende (Datum.plusMonate bg k)
          some (Ende.aus (min lesartA.frueh lesartB.frueh) (max lesartA.spaet lesartB.spaet))
      else some (verjaehrungsende (Datum.plusJahre b 5))
    | none => some (verjaehrungsende (Datum.plusJahre b 5))

/-- § 159 Abs 1: Ist der Anspruch am Tag `tag` verjährt? `nein` bis zum Ende der Verjährung, `ja` danach, dazwischen (offene Lesarten), vor Beginn der Verjährung und bei kürzerer Verjährung ohne bekannten Beginn gegen die Gesellschaft `offen`. -/
def verjaehrt (a : Gesellschafteranspruch) (tag : Datum) : Wertung :=
  match endeDerVerjaehrung a with
  | none => .offen
  | some e => Wertung.nicht (e.rechtzeitig (Datum.toTag tag))

/-- § 159 Abs 4: Die Unterbrechung der Verjährung gegenüber der aufgelösten Gesellschaft wirkt auch gegenüber den Gesellschaftern, die der Gesellschaft zur Zeit der Auflösung angehört haben (`some true`); für andere sagt der Absatz nichts (`none`, nicht `some false`).
    @key p159/abs4 -/
def unterbrechungWirktGegenueber (angehoertZurZeitDerAufloesung : Bool) : Option Bool :=
  if angehoertZurZeitDerAufloesung then some true else none

/-! ## Sätze -/

/-- Beginn: Früher fällige Ansprüche beginnen mit der Eintragung, später fällige mit der Fälligkeit; am selben Tag mit diesem. -/
theorem nachhaftung_beginn_beispiele :
    verjaehrungsbeginn ⟨2027, 3, 15⟩ ⟨2027, 1, 1⟩ = ⟨2027, 3, 15⟩ ∧ verjaehrungsbeginn ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 1⟩ ∧
    verjaehrungsbeginn ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = ⟨2027, 3, 15⟩ := by decide

/-- Beispiel: Eintragung am Montag, 15. 3. 2027, Fälligkeit davor. -/
def beispielFrueh : Gesellschafteranspruch := { aufloesungEingetragenAm := some ⟨2027, 3, 15⟩, faelligAm := ⟨2027, 1, 1⟩, beginnGegenGesellschaft := none }

/-- Grenzfall (§ 159 Abs 1 und 2, beidseitig): Eintragung am 15. 3. 2027, Ende am Montag, 15. 3. 2032: An diesem Tag nicht verjährt, am nächsten Tag verjährt; ein Tag vor dem Ende nicht verjährt. -/
theorem grenzfall_fuenf_jahre :
    verjaehrt beispielFrueh ⟨2032, 3, 14⟩ = .nein ∧ verjaehrt beispielFrueh ⟨2032, 3, 15⟩ = .nein ∧ verjaehrt beispielFrueh ⟨2032, 3, 16⟩ = .ja := by decide +kernel

/-- Grenzfall (§ 159 Abs 3): Fälligkeit nach der Eintragung (1. 6. 2027, Dienstag): Ende am 1. 6. 2032; am Tag danach verjährt. -/
theorem grenzfall_spaete_faelligkeit :
    verjaehrt { beispielFrueh with faelligAm := ⟨2027, 6, 1⟩ } ⟨2032, 6, 1⟩ = .nein ∧ verjaehrt { beispielFrueh with faelligAm := ⟨2027, 6, 1⟩ } ⟨2032, 6, 2⟩ = .ja ∧
    verjaehrt { beispielFrueh with faelligAm := ⟨2027, 6, 1⟩ } ⟨2032, 3, 16⟩ = .nein := by decide +kernel

/-- Grenzfall (Fristende am Wochenende): Eintragung am 15. 3. 2026: Das rechnerische Ende ist Samstag, 15. 3. 2031; die Frist endet erst am Montag, 17. 3. Am 15., 16. und 17. 3. nicht verjährt, am 18. 3. verjährt. -/
theorem grenzfall_wochenende :
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2026, 3, 15⟩, faelligAm := ⟨2026, 1, 1⟩ } ⟨2031, 3, 15⟩ = .nein ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2026, 3, 15⟩, faelligAm := ⟨2026, 1, 1⟩ } ⟨2031, 3, 16⟩ = .nein ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2026, 3, 15⟩, faelligAm := ⟨2026, 1, 1⟩ } ⟨2031, 3, 17⟩ = .nein ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2026, 3, 15⟩, faelligAm := ⟨2026, 1, 1⟩ } ⟨2031, 3, 18⟩ = .ja := by decide +kernel

/-- Kürzere Verjährung gegen die Gesellschaft (36 Monate, Beginn gegen die Gesellschaft am 1. 1. 2027): Nach Lesart B (ab 15. 3. 2027) endet sie am 15. 3. 2030, nach Lesart A am 1. 1. 2030 (Neujahr, Verschiebung auf 2. 1.).
    Bis 1. 1. 2030 nicht verjährt, am 2. 2. 2030 `offen`, nach dem 15. 3. 2030 verjährt; ohne Angabe des Beginns gegen die Gesellschaft steht das Ende nach Lesart A nicht fest (`none` bzw. `offen` vor und nach dem Ende nach Lesart B). -/
theorem lesarten_kuerzere_frist :
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 36, beginnGegenGesellschaft := some ⟨2027, 1, 1⟩ } ⟨2030, 1, 1⟩ = .nein ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 36, beginnGegenGesellschaft := some ⟨2027, 1, 1⟩ } ⟨2030, 2, 2⟩ = .offen ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 36, beginnGegenGesellschaft := some ⟨2027, 1, 1⟩ } ⟨2030, 3, 16⟩ = .ja ∧
    endeDerVerjaehrung { beispielFrueh with kuerzereVerjaehrungMonate := some 36 } = none ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 36 } ⟨2030, 3, 15⟩ = .offen ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 36 } ⟨2030, 3, 16⟩ = .offen := by decide +kernel

/-- Bei kürzerer Verjährung (`k < 60`) ohne bekannten Beginn gegen die Gesellschaft (`beginnGegenGesellschaft = none`) bleibt `verjaehrt` für jeden Tag `offen`. -/
theorem ohne_beginn_gegen_gesellschaft_offen (a : Gesellschafteranspruch) (k : Nat) (tag : Datum)
    (hk : a.kuerzereVerjaehrungMonate = some k) (hlt : k < 60)
    (hb : a.beginnGegenGesellschaft = none) :
    endeDerVerjaehrung a = none ∧ verjaehrt a tag = .offen := by
  have he : endeDerVerjaehrung a = none := by
    unfold endeDerVerjaehrung
    cases a.aufloesungEingetragenAm with
    | none => rfl
    | some e => simp [hk, hlt, hb]
  exact ⟨he, by simp [verjaehrt, he]⟩

/-- Eine Verjährung von 60 Monaten oder mehr gegen die Gesellschaft ist nicht „kürzer“: Es bleibt bei den fünf Jahren. -/
theorem nicht_kuerzer :
    endeDerVerjaehrung { beispielFrueh with kuerzereVerjaehrungMonate := some 60 } = endeDerVerjaehrung beispielFrueh ∧
    endeDerVerjaehrung { beispielFrueh with kuerzereVerjaehrungMonate := some 120 } = endeDerVerjaehrung beispielFrueh := by decide +kernel

/-- Ohne Eintragung hat die Verjährung nach § 159 nicht begonnen: `offen`, nicht `nein`. -/
theorem ohne_eintragung_offen (tag : Datum) : verjaehrt { beispielFrueh with aufloesungEingetragenAm := none } tag = .offen := rfl

/-- § 159 Abs 4: Wer zur Zeit der Auflösung angehörte, ist erfasst; für andere `none`. -/
theorem nachhaftung_unterbrechung_beispiele :
    unterbrechungWirktGegenueber true = some true ∧ unterbrechungWirktGegenueber false = none := by decide

/-- Grenzfall zum Karfreitag (§ 159 Abs 1): Eintragung am 26. 3. 2027, rechnerisches Ende Karfreitag, 26. 3. 2032. Am Samstag, 27. 3., ist die Verjährung `offen` (spätes Ende Dienstag, 30. 3., nach dem Ostermontag); am 31. 3. ist sie eingetreten; am 26. 3. nicht. -/
theorem grenzfall_karfreitag :
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2027, 3, 26⟩ } ⟨2032, 3, 26⟩ = .nein ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2027, 3, 26⟩ } ⟨2032, 3, 27⟩ = .offen ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2027, 3, 26⟩ } ⟨2032, 3, 30⟩ = .offen ∧
    verjaehrt { beispielFrueh with aufloesungEingetragenAm := some ⟨2027, 3, 26⟩ } ⟨2032, 3, 31⟩ = .ja := by decide +kernel

/-- Grenze der „kürzeren“ Verjährung (beidseitig, mit Beginn gegen die Gesellschaft am Eintragungstag 15. 3. 2027): 58 Monate gegen die Gesellschaft sind kürzer als fünf Jahre (Ende 15. 1. 2032); 59 Monate ebenso (rechnerisches Ende Sonntag, 15. 2. 2032, späteres Ende Montag, 16. 2.); 60 Monate sind es nicht, dann gilt das Ende nach fünf Jahren (auch ohne Angabe von `beginnGegenGesellschaft`). -/
theorem kuerzere_frist_grenze :
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 58, beginnGegenGesellschaft := some ⟨2027, 3, 15⟩ } ⟨2032, 1, 15⟩ = .nein ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 58, beginnGegenGesellschaft := some ⟨2027, 3, 15⟩ } ⟨2032, 1, 16⟩ = .ja ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 59, beginnGegenGesellschaft := some ⟨2027, 3, 15⟩ } ⟨2032, 2, 14⟩ = .nein ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 59, beginnGegenGesellschaft := some ⟨2027, 3, 15⟩ } ⟨2032, 2, 17⟩ = .ja ∧
    verjaehrt { beispielFrueh with kuerzereVerjaehrungMonate := some 60 } ⟨2032, 2, 17⟩ = .nein := by decide +kernel

end AustrianLawLean.UGB.ZeitlicheBegrenzungHaftung
