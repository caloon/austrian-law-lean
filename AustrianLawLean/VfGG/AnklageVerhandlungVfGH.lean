import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Anklagen gegen oberste Organe: Verhandlung, Ersatzansprüche und Frist zur Erhebung (§§ 78 bis 81 VfGG)

@@EIN
Das Modul erfasst den Beginn der öffentlichen mündlichen Verhandlung (§ 78: Verlesung der Anklage durch den Schriftführer), die Entscheidung über Ersatzansprüche im Urteil (§ 79), die Frist zur Erhebung der Anklage von einem Jahr
mit der Hemmung durch den Antrag im Vertretungskörper von höchstens sechs Monaten (§ 80 Abs 1 und 2) und die Unabhängigkeit des Verfahrens vom Ablauf der Gesetzgebungsperiode und vom Ausscheiden der Bundesregierung (§ 80 Abs 3). § 81 (sinngemäße
Anwendung der StPO) ist eine Verweisvorschrift. Erhebung, Voruntersuchung und Vorbereitung der Verhandlung stehen in `AustrianLawLean.VfGG.AnklageErhebungVfGH`; die Bausteine stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 78 (`NOR12004632`), § 79 (`NOR40147866`), § 80 (`NOR40147867`), § 81 (`NOR40147868`).



Zitate:
* **§ 78 VfGG:**
  * § 78: „Die öffentliche mündliche Verhandlung beginnt mit der Verlesung der Anklage durch den Schriftführer.“
* **§ 79 VfGG:**
  * § 79 Abs 1: „Wenn der Angeklagte verurteilt wird, hat der Verfassungsgerichtshof in der Regel auch über geltend gemachte Ersatzansprüche zu erkennen.“
  * § 79 Abs 2: „Das Urteil kann sich darauf beschränken, die Verpflichtung zur Ersatzleistung auszusprechen und die Feststellung des Betrages dem ordentlichen Rechtsweg vorzubehalten.“
* **§ 80 VfGG:**
  * § 80 Abs 1: „Die Anklage muss beim Verfassungsgerichtshof binnen einem Jahr nach dem Tag erhoben werden, an dem die beschuldigte Person aus der Amtstätigkeit geschieden ist, auf die sich die zu erhebende Anklage beziehen würde.“
  * § 80 Abs 2: „In die einjährige Frist gemäß Abs. 1 ist der Zeitraum von dem Tag, an dem der Antrag auf Erhebung der Anklage im Vertretungskörper (im jeweiligen Vertretungskörper) gestellt worden ist, bis zur endgültigen Beschlussfassung über diesen Antrag – jedoch höchstens in der Dauer von sechs Monaten – nicht einzurechnen.“
  * § 80 Abs 3: „Durch den Ablauf der Gesetzgebungsperiode des Vertretungskörpers (eines der Vertretungskörper) oder durch das Ausscheiden der Bundesregierung aus dem Amt wird das Verfahren über eine beschlossene Anklage nicht gehindert.“
* **§ 81 VfGG:**
  * § 81: „Auf das Verfahren über die gemäß den Art. 142 und 143 B-VG erhobenen Anklagen ist, soweit in diesem Gesetz nicht anderes bestimmt ist, die Strafprozeßordnung 1975 – StPO, BGBl. Nr. 631/1975, sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): §§ 78 bis 81 VfGG ohne Treffer (das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 79 Abs 1 sagt „in der Regel“: Wann der Verfassungsgerichtshof von der Entscheidung über Ersatzansprüche absehen darf, sagt der Text nicht; das Modell lässt diesen Fall `offen` (`ersatzausspruchZulaessig`), nicht „unzulässig“. Für den Freispruch sagt der Absatz nichts.
* § 80 Abs 2: „höchstens in der Dauer von sechs Monaten“ rechnet das Modell mit Kalendermonaten ab dem Tag des Antrags (`Datum.plusMonate`, bei kürzerem Monat auf dessen Ende). Ob der Tag des Antrags und der Tag der Beschlussfassung selbst mitzählen, sagt der Text nicht;
  das Modell führt beide Lesarten: die Differenz der Tageszahlen (Hauptlesart) und die Zählung mit dem Beschlusstag; wo sie auseinandergehen, ist die Rechtzeitigkeit `offen`.
  Fällt der Antrag vor das Ausscheiden, rechnet das Modell nur den Teil ein, der in die Jahresfrist fällt (Annahme); wird der Antrag erst nach dem Ende der Frist gestellt, hemmt er nichts (Annahme: ohne laufende Frist keine Hemmung).
* § 80 Abs 1 setzt die Frist ab dem „an dem die beschuldigte Person aus der Amtstätigkeit geschieden ist“; das Modell rechnet das Jahr nach § 125 Abs 2 ZPO (derselbe Tag im Folgejahr, bei fehlendem Tag der letzte des Monats) und verschiebt ein Ende auf einem freien Tag nach § 126 Abs 2 ZPO über § 35 VfGG.
  Ob die Verschiebung für diese Frist zur Erhebung der Anklage gilt, sagt der Text nicht ausdrücklich; Rechtsprechung dazu wurde nicht abgefragt. Das Modell führt daher beide Lesarten (mit und ohne Verschiebung); zwischen rechnerischem und verschobenem Ende ist die Rechtzeitigkeit `offen`.
* § 80 Abs 3 sagt nur, dass das Verfahren über eine „beschlossene“ Anklage nicht gehindert wird; für das Verfahren vor dem Beschluss sagt der Absatz nichts.
* § 78 nennt als Anfang die Verlesung durch den Schriftführer; ob vorher Aufrufe der Sache oder Feststellungen der Anwesenheit stattfinden, sagt der Text nicht (das Modell prüft nur, ob das Erste die Verlesung der Anklage durch den Schriftführer ist).

## Befunde

* **Beginn (`verhandlungsbeginn`):** Die Verhandlung beginnt mit der Verlesung der Anklage durch den Schriftführer.
* **Ersatzansprüche (`ersatzausspruchZulaessig`):** Bei Verurteilung und geltend gemachtem Anspruch erkennt der Gerichtshof in der Regel auch über den Ersatz; das Urteil kann sich auf die Verpflichtung beschränken und den Betrag dem ordentlichen Rechtsweg vorbehalten.
* **Anklagefrist (`anklagefristEnde`, `anklageRechtzeitig`):** ein Jahr ab dem Ausscheiden; ist ein Antrag im Vertretungskörper gestellt worden, verlängert sich das Ende um die Tage von Antrag bis endgültiger Beschlussfassung, höchstens um sechs Monate (Kalendermonate).
  Ein Ende auf einem Samstag rückt nach der Hauptlesart auf den Montag, dazwischen ist das Ergebnis `offen`; ein Antrag nach Fristablauf hemmt nichts; bei Aufgabe zur Post zählt der Tag der Aufgabe.
* **Gesetzgebungsperiode (`hinderung`):** Ablauf der Gesetzgebungsperiode oder Ausscheiden der Bundesregierung hindern das Verfahren über eine beschlossene Anklage nicht.

**Annahmen:**

* Zeiten sind ganze Tage; die Frist des § 80 ist eine gesetzliche Frist, für die § 35 VfGG die ZPO-Regeln zur Berechnung und Verschiebung heranzieht.
* Die Hemmung rechnet nur Tage, die in die Jahresfrist fallen (Antrag vor dem Ausscheiden: ab dem Ausscheiden) und nur bei einem Antrag innerhalb der noch offenen Frist (auch am letzten Tag des Fristendes ohne Hemmung, dem Endtag nach Verschiebung, hemmt der Antrag noch; am Tag danach nicht mehr).

## Mutationstest

`tools/mutiere.py`: 60 Mutanten, 54 gültig, 50 getötet, 4 überlebt, 6 ungültig. Sätze ohne brechenden Mutanten: keine. Die vier Überlebenden sind gleichwertig: In `anklageRechtzeitig` bestimmen nur das früheste Ende (ohne Verschiebung, ohne Beschlusstag) und das späteste Ende (mit Verschiebung und mit Beschlusstag) das Ergebnis;
die Mutanten tauschen die Argumente oder ersetzen eine der beiden mittleren Lesarten, ohne eines der beiden Enden zu ändern. Der Mutant, der in der Bedingung von `gehemmteTage` fünf statt sechs Monate nimmt, wird vom Satz `gehemmte_tage_beispiele` getötet (Antrag 1. 1., Ausscheiden 15. 6. 2026, 16 Tage).
Handmutanten, alle getötet: `hemmungstage` ohne die Bedingung des Antrags innerhalb der Frist bricht `antrag_nach_fristablauf`, `anklageRechtzeitig` ohne Hemmung bricht `anklagefrist_mit_hemmung`.

## Nicht modelliert

* @nicht-modelliert p81/t1: Verweisvorschrift (die StPO 1975 gilt „soweit in diesem Gesetz nicht anderes bestimmt ist“ sinngemäß) ohne eigene Zahl, Frist oder Ausnahme; was im Einzelnen sinngemäß gilt, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78 bis 81 VfGG (Anklagen: Beginn der Verhandlung, Ersatzansprüche, Jahresfrist der Erhebung mit Hemmung bis sechs Monate, Gesetzgebungsperiode) | `gehemmte_tage_beispiele`, `gehemmte_tage_hoechstens_sechs_monate`, `anklagefrist_mit_hemmung`, `hemmung_verkuerzt_nie`, `ersatz_nie_nein`

namespace AustrianLawLean.VfGG.AnklageVerhandlungVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung Pflichtlage Einbringung fristgerecht)

/-! ## Beginn der Verhandlung (§ 78) -/

/-- **§ 78:** Die öffentliche mündliche Verhandlung beginnt mit der Verlesung der Anklage durch den Schriftführer: erfüllt, wenn das Erste die Verlesung der Anklage ist und der Schriftführer sie verliest.
@key p78/t1 -/
def verhandlungsbeginn (erstesIstVerlesungDerAnklage verlesenVomSchriftfuehrer : Bool) : Pflichtlage :=
  if erstesIstVerlesungDerAnklage && verlesenVomSchriftfuehrer then .erfuellt else .verletzt

/-! ## Ersatzansprüche (§ 79) -/

/-- Wie über den Ersatzanspruch erkannt wird. -/
inductive Ersatzentscheidung where
  /-- Der Gerichtshof erkennt auch über den Betrag. -/
  | mitBetrag
  /-- Das Urteil spricht nur die Verpflichtung aus; die Feststellung des Betrages ist dem ordentlichen Rechtsweg vorbehalten (Abs 2). -/
  | verpflichtungMitVorbehaltDesBetrags
  /-- Das Urteil sagt zum Ersatz nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 79 Abs 1 und 2:** Wird der Angeklagte verurteilt, hat der Verfassungsgerichtshof in der Regel auch über geltend gemachte Ersatzansprüche zu erkennen (Abs 1); das Urteil kann sich darauf beschränken, die Verpflichtung zur Ersatzleistung auszusprechen
und die Feststellung des Betrages dem ordentlichen Rechtsweg vorzubehalten (Abs 2). Ob ein Urteil ohne Ersatzausspruch zulässig ist, sagt „in der Regel“ nicht (`offen`); ohne Verurteilung oder ohne geltend gemachten Anspruch sagt der Absatz nichts (`offen`).
@key p79/abs1
@key p79/abs2 -/
def ersatzausspruchZulaessig (verurteilt anspruchGeltendGemacht : Bool) (e : Ersatzentscheidung) : Wertung :=
  if verurteilt && anspruchGeltendGemacht then
    match e with
    | .mitBetrag => .ja
    | .verpflichtungMitVorbehaltDesBetrags => .ja
    | .keine => .offen
  else .offen

/-! ## Frist zur Erhebung der Anklage (§ 80) -/

/-- Die Tage, die der Zeitraum vom Antrag im Vertretungskörper bis zur endgültigen Beschlussfassung (höchstens sechs Monate ab dem Antragstag) in die Jahresfrist fällt: Das Ende der Hemmung ist der frühere der Beschlusstag und der Tag sechs
Monate nach dem Antrag; der Beginn der spätere von Antrag und Ausscheiden. Liegt das Ende vor dem Beginn, sind es null Tage. `zusatz` ist die Lesart zur Zählung: 0 zählt die Differenz der Tageszahlen (Hauptlesart),
1 zählt auch den Beschlusstag mit (beide Tage zählen). Ob der Beschlusstag selbst zählt, sagt der Text nicht. -/
def gehemmteTage (zusatz : Nat) (ausgeschieden antrag beschluss : Datum) : Nat :=
  if min beschluss.toTag (antrag.plusMonate 6).toTag < max antrag.toTag ausgeschieden.toTag then 0
  else min beschluss.toTag (antrag.plusMonate 6).toTag - max antrag.toTag ausgeschieden.toTag + zusatz

/-- Das Ende der Jahresfrist ohne Hemmung: ein Jahr nach dem Ausscheiden (§ 125 Abs 2 ZPO), in der Lesart `v` zur Verschiebung nach § 126 Abs 2 ZPO. -/
def endeOhneHemmung (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (k : Fristkalender) (ausgeschieden : Datum) : Tag :=
  AustrianLawLean.VfGG.FristberechnungVfGH.verschiebeEnde v k (ausgeschieden.plusJahre 1).toTag

/-- Die gehemmten Tage, wenn ein Antrag im Vertretungskörper gestellt wurde (Antragstag und Beschlusstag), sonst null. Die Hemmung wirkt nur, wenn der Antrag innerhalb der noch offenen Frist gestellt wird
(auch am Endtag der Frist ohne Hemmung, nach Verschiebung, noch); ein Antrag nach Ablauf der Jahresfrist hemmt nichts, weil keine Frist mehr läuft. -/
def hemmungstage (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (zusatz : Nat) (k : Fristkalender) (ausgeschieden : Datum)
    (hemmung : Option (Datum × Datum)) : Nat :=
  match hemmung with
  | none => 0
  | some (antrag, beschluss) =>
    if antrag.toTag ≤ endeOhneHemmung v k ausgeschieden then gehemmteTage zusatz ausgeschieden antrag beschluss else 0

/-- **§ 80 Abs 1 und 2:** Die Anklage muss binnen einem Jahr nach dem Tag erhoben werden, an dem die beschuldigte Person aus der Amtstätigkeit geschieden ist (nach § 125 Abs 2 ZPO am selben Tag des Folgejahres); der Zeitraum vom Antrag im Vertretungskörper bis zur
endgültigen Beschlussfassung, höchstens sechs Monate, wird nicht eingerechnet (`hemmung`: Antragstag und Beschlusstag, falls ein Antrag gestellt wurde) und nur, wenn der Antrag innerhalb der laufenden Frist gestellt wird.
Das Ende in der Hauptlesart (Verschiebung nach § 126 Abs 2 ZPO, Differenz der Tage); ein Ende auf einem freien Tag wird nach § 126 Abs 2 ZPO verschoben (Spannung oben).
@key p80/abs1
@key p80/abs2 -/
def anklagefristEnde (k : Fristkalender) (ausgeschieden : Datum) (hemmung : Option (Datum × Datum)) : Ende :=
  Regel.zpo126.ende k ((ausgeschieden.plusJahre 1).toTag + hemmungstage .zpo126 0 k ausgeschieden hemmung)

/-- Das Ende der Frist in einer bestimmten Lesart: Verschiebung `v` und Zählung der gehemmten Tage `zusatz`. -/
def anklagefristEndeLesart (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (zusatz : Nat) (k : Fristkalender) (ausgeschieden : Datum)
    (hemmung : Option (Datum × Datum)) : Tag :=
  AustrianLawLean.VfGG.FristberechnungVfGH.verschiebeEnde v k ((ausgeschieden.plusJahre 1).toTag + hemmungstage v zusatz k ausgeschieden hemmung)

/-- Ob die Anklage rechtzeitig erhoben ist: Nach allen vier Lesarten (Verschiebung des Fristendes mit und ohne, Beschlusstag mitgezählt oder nicht) bis zum Ende `ja`, nach allen danach `nein`, sonst `offen`
(beim Postweg zählt der Tag der Aufgabe). -/
def anklageRechtzeitig (k : Fristkalender) (ausgeschieden : Datum) (hemmung : Option (Datum × Datum)) (b : Einbringung) : Wertung :=
  let w (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (z : Nat) : Wertung :=
    Wertung.ofBool (decide (b.massgeblich ≤ anklagefristEndeLesart v z k ausgeschieden hemmung))
  AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint
    (AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint (w .zpo126 0) (w .keine 0))
    (AustrianLawLean.VfGG.GrundbausteineVfGH.lesartenVereint (w .zpo126 1) (w .keine 1))

/-- Ob das Verfahren gehindert wird. -/
inductive Hinderung where
  /-- Das Verfahren wird nicht gehindert. -/
  | nichtGehindert
  /-- Der Absatz sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 80 Abs 3:** Durch den Ablauf der Gesetzgebungsperiode des Vertretungskörpers oder durch das Ausscheiden der Bundesregierung aus dem Amt wird das Verfahren über eine beschlossene Anklage nicht gehindert.
@key p80/abs3 -/
def hinderung (anklageBeschlossen periodeAbgelaufen regierungAusgeschieden : Bool) : Hinderung :=
  if anklageBeschlossen && (periodeAbgelaufen || regierungAusgeschieden) then .nichtGehindert else .nichtGeregelt

/-! ## Sätze -/

/-- **Beginn:** erfüllt nur mit Verlesung der Anklage durch den Schriftführer. -/
theorem beginn_beispiele :
    verhandlungsbeginn true true = .erfuellt ∧ verhandlungsbeginn true false = .verletzt ∧
    verhandlungsbeginn false true = .verletzt ∧ verhandlungsbeginn false false = .verletzt := by decide

/-- **Ersatzansprüche:** bei Verurteilung und geltend gemachtem Anspruch ja für beide Entscheidungsformen, ohne Ausspruch offen; sonst offen. -/
theorem ersatz_beispiele :
    ersatzausspruchZulaessig true true .mitBetrag = .ja ∧ ersatzausspruchZulaessig true true .verpflichtungMitVorbehaltDesBetrags = .ja ∧
    ersatzausspruchZulaessig true true .keine = .offen ∧ ersatzausspruchZulaessig false true .mitBetrag = .offen ∧
    ersatzausspruchZulaessig true false .mitBetrag = .offen ∧ ersatzausspruchZulaessig false false .keine = .offen := by decide

/-- Der Text verbietet nie einen Ersatzausspruch: Das Ergebnis ist nie `nein`. -/
theorem ersatz_nie_nein (v a : Bool) (e : Ersatzentscheidung) : ersatzausspruchZulaessig v a e ≠ .nein := by
  cases v <;> cases a <;> cases e <;> decide

/-- **Gehemmte Tage:** Antrag am 1. 5. 2026, Beschluss am 15. 6. 2026: 45 Tage; Beschluss erst nach mehr als sechs Monaten: höchstens bis zum 1. 11. 2026 (184 Tage); Antrag vor dem Ausscheiden (31. 3. 2026): nur ab dem Ausscheiden; Beschluss vor dem Beginn: null. -/
theorem gehemmte_tage_beispiele :
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 6, 15⟩ = 45 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 12, 1⟩ = 184 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 11, 1⟩ = 184 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 11, 2⟩ = 184 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 10, 31⟩ = 183 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 10⟩ = 10 ∧
    gehemmteTage 0 ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ = 0 ∧
    gehemmteTage 1 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 6, 15⟩ = 46 ∧
    gehemmteTage 1 ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = 1 ∧
    gehemmteTage 1 ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ = 0 ∧
    gehemmteTage 1 ⟨2026, 7, 15⟩ ⟨2026, 1, 1⟩ ⟨2026, 9, 1⟩ = 0 ∧
    gehemmteTage 0 ⟨2026, 6, 15⟩ ⟨2026, 1, 1⟩ ⟨2026, 9, 1⟩ = 16 := by decide

/-- Die Hemmung ist nie länger als sechs Monate: Die gehemmten Tage übersteigen die Tage vom Antrag bis sechs Monate danach nicht. -/
theorem gehemmte_tage_hoechstens_sechs_monate (a antrag b : Datum) :
    gehemmteTage 0 a antrag b ≤ (antrag.plusMonate 6).toTag - antrag.toTag := by
  unfold gehemmteTage
  split <;> omega

/-- **Jahresfrist ohne Antrag:** ausgeschieden am Dienstag, 31. 3. 2026: Ende Mittwoch, 31. 3. 2027; am Ende `ja`, am Tag danach `nein`; bei Ausscheiden am 29. 2. 2028 (Schaltjahr) fehlt der Tag im Folgejahr, die Frist endet am 28. 2. 2029 (§ 125 Abs 2 Satz 2 ZPO). -/
theorem anklagefrist_ohne_hemmung :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    anklagefristEnde k ⟨2026, 3, 31⟩ none = .am (t 2027 3 31) ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ none ⟨false, 0, t 2027 3 31⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ none ⟨false, 0, t 2027 4 1⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ none ⟨false, 0, t 2027 3 30⟩ = .ja ∧
    anklagefristEnde k ⟨2028, 2, 29⟩ none = .am (t 2029 2 28) := by decide

/-- **Hemmung und Verschiebung:** Ausgeschieden 31. 3. 2026, Antrag 1. 5., Beschluss 15. 6. 2026: Das rechnerische Ende ist Samstag, 15. 5. 2027 (31. 3. 2027 plus 45 Tage); der Montag danach ist Pfingstmontag (17. 5. 2027, Feiertag), das Ende rückt auf Dienstag, 18. 5. 2027. Am Freitag davor, am Pfingstmontag und am Dienstag `ja`, am Mittwoch `nein`. -/
theorem anklagefrist_mit_hemmung :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let h : Option (Datum × Datum) := some (⟨2026, 5, 1⟩, ⟨2026, 6, 15⟩)
    anklagefristEnde k ⟨2026, 3, 31⟩ h = .am (t 2027 5 18) ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 14⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 15⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 16⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 17⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 18⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 19⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨true, t 2027 5 15, t 2027 5 21⟩ = .ja := by decide

/-- **Beginn der Hemmung innerhalb der Frist:** Ausgeschieden 31. 3. 2026, Antrag am letzten Tag der Frist (31. 3. 2027), Beschluss 15. 4. 2027: Die 15 Tage hemmen (Ende Donnerstag, 15. 4. 2027; Beschlusstag mitgezählt Freitag, 16. 4.);
am 15. 4. `ja`, am 16. 4. `offen`, am 17. 4. `nein`. Ein Antrag erst am Tag danach (1. 4. 2027) hemmt nichts: Am 1. 4. ist die Anklage in jeder Lesart verspätet. -/
theorem hemmung_nur_in_offener_frist :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let h : Option (Datum × Datum) := some (⟨2027, 3, 31⟩, ⟨2027, 4, 15⟩)
    let h2 : Option (Datum × Datum) := some (⟨2027, 4, 1⟩, ⟨2027, 4, 15⟩)
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 4 15⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 4 16⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 4 17⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h2 ⟨false, 0, t 2027 4 1⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h2 ⟨false, 0, t 2027 3 31⟩ = .ja := by decide

/-- **Antrag nach Fristablauf (Prüfung der Zweitlesung):** Ausgeschieden 1. 1. 2026, Antrag 15. 3. 2027 (nach dem Ende der Jahresfrist, Montag, 4. 1. 2027 nach Verschiebung des Neujahrstages), Beschluss 1. 4. 2027:
Der Antrag hemmt nichts, eine Anklage vom 10. 1. 2027 ist verspätet (`nein`); die Anklage am 4. 1. 2027 ist nach der Hauptlesart rechtzeitig, am 1. 1. nach beiden Lesarten. -/
theorem antrag_nach_fristablauf :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let h : Option (Datum × Datum) := some (⟨2027, 3, 15⟩, ⟨2027, 4, 1⟩)
    anklagefristEnde k ⟨2026, 1, 1⟩ h = .am (t 2027 1 4) ∧
    anklageRechtzeitig k ⟨2026, 1, 1⟩ h ⟨false, 0, t 2027 1 10⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 1, 1⟩ h ⟨false, 0, t 2027 1 1⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 1, 1⟩ h ⟨false, 0, t 2027 1 4⟩ = .offen := by decide

/-- Ein Antrag, der nach dem Ende der Frist ohne Hemmung gestellt wird, hemmt keine Tage. -/
theorem antrag_nach_ende_hemmt_nichts (v : AustrianLawLean.VfGG.FristberechnungVfGH.Verschiebung) (z : Nat) (k : Fristkalender)
    (a antrag beschluss : Datum) (h : endeOhneHemmung v k a < antrag.toTag) :
    hemmungstage v z k a (some (antrag, beschluss)) = 0 := by
  unfold hemmungstage
  have : ¬ antrag.toTag ≤ endeOhneHemmung v k a := Nat.not_le.mpr h
  simp [this]

/-- **Alle Lesarten des Endes** (Verschiebung, Zählung des Beschlusstages): Ausgeschieden 31. 3. 2026, Antrag 1. 5., Beschluss 14. 6. 2026 (44 Tage): ohne Beschlusstag endet die Frist am Freitag, 14. 5. 2027 in beiden Lesarten der Verschiebung;
mit Beschlusstag am Samstag, 15. 5. 2027 oder verschoben (Pfingstmontag) am Dienstag, 18. 5. 2027. Bis 14. 5. `ja`, vom 15. bis 18. 5. `offen`, danach `nein`. -/
theorem anklagefrist_alle_lesarten :
    let k := AustrianLawLean.Grundlagen.Fristende.argKalender .offen
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let h : Option (Datum × Datum) := some (⟨2026, 5, 1⟩, ⟨2026, 6, 14⟩)
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 14⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 15⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 16⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 18⟩ = .offen ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 19⟩ = .nein := by decide

/-- Die Hemmung verlängert die Frist nie: Das Ende mit Hemmung liegt nie vor dem Ende ohne Hemmung. -/
theorem hemmung_verkuerzt_nie (k : Fristkalender) (a : Datum) (h : Option (Datum × Datum)) :
    (anklagefristEnde k a none).frueh ≤ (anklagefristEnde k a h).frueh := by
  unfold anklagefristEnde
  have : (a.plusJahre 1).toTag + hemmungstage .zpo126 0 k a none ≤ (a.plusJahre 1).toTag + hemmungstage .zpo126 0 k a h := by
    simp only [hemmungstage]
    omega
  exact (AustrianLawLean.Grundlagen.Fristende.ende_mono Regel.zpo126 k _ _ this).1

/-- **Gesetzgebungsperiode:** nur bei beschlossener Anklage und Ablauf oder Ausscheiden: nicht gehindert; sonst sagt § 80 Abs 3 nichts. -/
theorem hinderung_beispiele :
    hinderung true true false = .nichtGehindert ∧ hinderung true false true = .nichtGehindert ∧
    hinderung true true true = .nichtGehindert ∧ hinderung true false false = .nichtGeregelt ∧
    hinderung false true true = .nichtGeregelt := by decide

end AustrianLawLean.VfGG.AnklageVerhandlungVfGH
