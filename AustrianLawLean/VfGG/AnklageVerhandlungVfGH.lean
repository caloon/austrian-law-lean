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
  das Modell zählt die Tage von Antragstag bis Beschlusstag (Differenz der Tageszahlen). Fällt der Antrag vor das Ausscheiden, rechnet das Modell nur den Teil ein, der in die Jahresfrist fällt (Annahme).
* § 80 Abs 1 setzt die Frist ab dem „an dem die beschuldigte Person aus der Amtstätigkeit geschieden ist“; das Modell rechnet das Jahr nach § 125 Abs 2 ZPO (derselbe Tag im Folgejahr, bei fehlendem Tag der letzte des Monats) und verschiebt ein Ende auf einem freien Tag nach § 126 Abs 2 ZPO über § 35 VfGG.
  Ob die Verschiebung für diese Frist zur Erhebung der Anklage gilt, sagt der Text nicht ausdrücklich; Rechtsprechung dazu wurde nicht abgefragt.
* § 80 Abs 3 sagt nur, dass das Verfahren über eine „beschlossene“ Anklage nicht gehindert wird; für das Verfahren vor dem Beschluss sagt der Absatz nichts.
* § 78 nennt als Anfang die Verlesung durch den Schriftführer; ob vorher Aufrufe der Sache oder Feststellungen der Anwesenheit stattfinden, sagt der Text nicht (das Modell prüft nur, ob das Erste die Verlesung der Anklage durch den Schriftführer ist).

## Befunde

* **Beginn (`verhandlungsbeginn`):** Die Verhandlung beginnt mit der Verlesung der Anklage durch den Schriftführer.
* **Ersatzansprüche (`ersatzausspruchZulaessig`):** Bei Verurteilung und geltend gemachtem Anspruch erkennt der Gerichtshof in der Regel auch über den Ersatz; das Urteil kann sich auf die Verpflichtung beschränken und den Betrag dem ordentlichen Rechtsweg vorbehalten.
* **Anklagefrist (`anklagefristEnde`, `anklageRechtzeitig`):** ein Jahr ab dem Ausscheiden; ist ein Antrag im Vertretungskörper gestellt worden, verlängert sich das Ende um die Tage von Antrag bis endgültiger Beschlussfassung, höchstens um sechs Monate (Kalendermonate).
  Ein Ende auf einem Samstag rückt auf den Montag; bei Aufgabe zur Post zählt der Tag der Aufgabe.
* **Gesetzgebungsperiode (`hinderung`):** Ablauf der Gesetzgebungsperiode oder Ausscheiden der Bundesregierung hindern das Verfahren über eine beschlossene Anklage nicht.

**Annahmen:**

* Zeiten sind ganze Tage; die Frist des § 80 ist eine gesetzliche Frist, für die § 35 VfGG die ZPO-Regeln zur Berechnung und Verschiebung heranzieht.
* Die Hemmung rechnet nur Tage, die in die Jahresfrist fallen (Antrag vor dem Ausscheiden: ab dem Ausscheiden).

## Mutationstest

`tools/mutiere.py`: 31 Mutanten, 29 gültig, 29 getötet, 0 überlebt, 2 ungültig. Sätze ohne brechenden Mutanten: keine. Definitionen ohne gültigen Mutanten: `anklageRechtzeitig`; Handmutant mit `none` statt der Hemmung in der Fristrechnung bricht `anklagefrist_mit_hemmung` (getötet).

## Nicht modelliert

* @nicht-modelliert p81/t1: Verweisvorschrift (die StPO 1975 gilt „soweit in diesem Gesetz nicht anderes bestimmt ist“ sinngemäß) ohne eigene Zahl, Frist oder Ausnahme; was im Einzelnen sinngemäß gilt, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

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
Monate nach dem Antrag; der Beginn der spätere von Antrag und Ausscheiden. Liegt das Ende nicht nach dem Beginn, sind es null Tage. -/
def gehemmteTage (ausgeschieden antrag beschluss : Datum) : Nat :=
  min beschluss.toTag (antrag.plusMonate 6).toTag - max antrag.toTag ausgeschieden.toTag

/-- Die gehemmten Tage, wenn ein Antrag im Vertretungskörper gestellt wurde (Antragstag und Beschlusstag), sonst null. -/
def hemmungstage (ausgeschieden : Datum) (hemmung : Option (Datum × Datum)) : Nat :=
  match hemmung with
  | none => 0
  | some (antrag, beschluss) => gehemmteTage ausgeschieden antrag beschluss

/-- **§ 80 Abs 1 und 2:** Die Anklage muss binnen einem Jahr nach dem Tag erhoben werden, an dem die beschuldigte Person aus der Amtstätigkeit geschieden ist (nach § 125 Abs 2 ZPO am selben Tag des Folgejahres); der Zeitraum vom Antrag im Vertretungskörper bis zur
endgültigen Beschlussfassung, höchstens sechs Monate, wird nicht eingerechnet (`hemmung`: Antragstag und Beschlusstag, falls ein Antrag gestellt wurde). Ein Ende auf einem freien Tag wird nach § 126 Abs 2 ZPO verschoben (Spannung oben).
@key p80/abs1
@key p80/abs2 -/
def anklagefristEnde (k : Fristkalender) (ausgeschieden : Datum) (hemmung : Option (Datum × Datum)) : Ende :=
  Regel.zpo126.ende k ((ausgeschieden.plusJahre 1).toTag + hemmungstage ausgeschieden hemmung)

/-- Ob die Anklage rechtzeitig erhoben ist: bis zum Ende der Frist `ja`, danach `nein` (beim Postweg zählt der Tag der Aufgabe). -/
def anklageRechtzeitig (k : Fristkalender) (ausgeschieden : Datum) (hemmung : Option (Datum × Datum)) (b : Einbringung) : Wertung :=
  fristgerecht (anklagefristEnde k ausgeschieden hemmung) b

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
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 6, 15⟩ = 45 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 12, 1⟩ = 184 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 11, 1⟩ = 184 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 11, 2⟩ = 184 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 5, 1⟩ ⟨2026, 10, 31⟩ = 183 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 10⟩ = 10 ∧
    gehemmteTage ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ = 0 := by decide

/-- Die Hemmung ist nie länger als sechs Monate: Die gehemmten Tage übersteigen die Tage vom Antrag bis sechs Monate danach nicht. -/
theorem gehemmte_tage_hoechstens_sechs_monate (a antrag b : Datum) :
    gehemmteTage a antrag b ≤ (antrag.plusMonate 6).toTag - antrag.toTag := by
  unfold gehemmteTage
  omega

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
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 17⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 18⟩ = .ja ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨false, 0, t 2027 5 19⟩ = .nein ∧
    anklageRechtzeitig k ⟨2026, 3, 31⟩ h ⟨true, t 2027 5 18, t 2027 5 21⟩ = .ja := by decide

/-- Die Hemmung verlängert die Frist nie: Das Ende mit Hemmung liegt nie vor dem Ende ohne Hemmung. -/
theorem hemmung_verkuerzt_nie (k : Fristkalender) (a : Datum) (h : Option (Datum × Datum)) :
    (anklagefristEnde k a none).frueh ≤ (anklagefristEnde k a h).frueh := by
  unfold anklagefristEnde
  have : (a.plusJahre 1).toTag + hemmungstage a none ≤ (a.plusJahre 1).toTag + hemmungstage a h := by
    simp only [hemmungstage]
    omega
  exact (AustrianLawLean.Grundlagen.Fristende.ende_mono Regel.zpo126 k _ _ this).1

/-- **Gesetzgebungsperiode:** nur bei beschlossener Anklage und Ablauf oder Ausscheiden: nicht gehindert; sonst sagt § 80 Abs 3 nichts. -/
theorem hinderung_beispiele :
    hinderung true true false = .nichtGehindert ∧ hinderung true false true = .nichtGehindert ∧
    hinderung true true true = .nichtGehindert ∧ hinderung true false false = .nichtGeregelt ∧
    hinderung false true true = .nichtGeregelt := by decide

end AustrianLawLean.VfGG.AnklageVerhandlungVfGH
