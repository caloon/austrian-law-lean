import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Protokoll, Beratung, Abstimmung und Beschlussfassung im Verfassungsgerichtshof (§§ 29 bis 32 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 29 (`NOR12004583`), § 30 (`NOR40147816`), § 31 (`NOR40166291`), § 32 (`NOR40147818`).

Zitate:
* **§ 29 VfGG:**
  * § 29 Abs 1: „Über die Verhandlung ist ein Protokoll zu führen; es hat den Namen des Vorsitzenden, der anwesenden Stimmführer des Verfassungsgerichtshofes, die erschienenen Parteien und deren Vertreter sowie die wesentlichen Vorkommnisse der Verhandlung, insbesondere die von den Parteien gestellten Anträge, zu enthalten.“
  * § 29 Abs 2 Satz 1: „Über die nichtöffentliche Beratung und Abstimmung ist ein besonderes Protokoll zu führen.“
  * § 29 Abs 2 Satz 2: „Jedes Protokoll ist von dem Vorsitzenden und dem Schriftführer zu unterschreiben.“
* **§ 30 VfGG:**
  * § 30 Abs 1: „Die Beratung und Abstimmung sind nicht öffentlich.“
  * § 30 Abs 2 Satz 1: „Die Beratung beginnt mit der Antragstellung des Referenten, worauf die Wechselrede eingeleitet wird.“
  * § 30 Abs 2 Satz 2: „Nach Abschluss der Wechselrede erfolgt die Abstimmung.“
  * § 30 Abs 3 Satz 1: „Der Vorsitzende stellt fest, in welcher Ordnung über die gestellten Anträge abgestimmt werden soll.“
  * § 30 Abs 3 Satz 2: „Auf Antrag eines Stimmführers ist hierüber vom Gerichtshof ein Beschluss einzuholen.“
  * § 30 Abs 3 Satz 3: „Die Stimmführer haben ihre Stimmen nach dem Lebensalter vom ältesten angefangen, abzugeben.“
* **§ 31 VfGG:**
  * § 31 Satz 1: „Die Beschlüsse werden mit unbedingter Stimmenmehrheit gefasst.“
  * § 31 Satz 2: „Der Vorsitzende stimmt nicht mit.“
  * § 31 Satz 3: „Hat aber von mehreren Meinungen wenigstens eine die Hälfte aller Stimmen auf sich vereinigt, ist auch der Vorsitzende verpflichtet, seine Stimme abzugeben.“
  * § 31 Satz 4: „Tritt er in diesem Fall einer Meinung bei, die die Hälfte der Stimmen auf sich vereinigt hat, ist sie zum Beschluss erhoben.“
  * § 31 Satz 5: „Besteht zwischen zwei gleichgeteilten Meinungen der Unterschied nur über Summen, kann der Vorsitzende auch eine mittlere Summe bestimmen.“
  * § 31 Satz 6: „Beschlüsse gemäß § 19 Abs. 3 Z 1 bedürfen der Einstimmigkeit.“
* **§ 32 VfGG:**
  * § 32 Abs 1: „Hat sich für keine Meinung die zu einem Beschluss erforderliche Stimmenmehrheit ergeben, ist die Umfrage zu wiederholen.“
  * § 32 Abs 2: „Ergibt sich auch hiebei nicht die erforderliche Stimmenmehrheit, ist eine neue Abstimmung vorzunehmen, bei der die gestellten Anträge nötigenfalls in mehrere Fragepunkte zu zerlegen sind.“
  * § 32 Abs 3: „Der über einen Punkt gefasste Beschluss ist der Beratung und Beschlussfassung über alle folgenden Punkte in der Art zugrunde zu legen, dass ihn auch die Stimmführer, die dem früheren Beschluss nicht zugestimmt haben, als Grundlage anzunehmen und danach weiter abzustimmen haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 29, § 30, § 31 und § 32 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VfGG §29“ usw. im RIS (Justiz) nichts verzeichnet ist).
Nicht abgefragt: VwGH und VfGH; zur Beschlussfassung im Gerichtshof gibt es keine Rechtsprechung in dieser Abfrage.

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **„unbedingter Stimmenmehrheit“ (§ 31 Satz 1):** Der Text sagt nicht, ob sich die Mehrheit auf die abgegebenen Stimmen oder auf alle Stimmführer bezieht, und kennt keine Stimmenthaltung. Das Modell rechnet mit den abgegebenen Stimmen der Stimmführer ohne den Vorsitzenden:
  mehr als die Hälfte (`unbedingteMehrheit`). Die Beschlussfähigkeit (Zahl der Anwesenden) steht in anderen Bestimmungen und ist hier nicht gelesen.
* **„die Hälfte aller Stimmen“ (§ 31 Satz 3):** Genau die Hälfte (bei gerader Zahl) löst die Pflicht des Vorsitzenden aus; ob „aller Stimmen“ die Stimme des Vorsitzenden mitzählt, sagt der Text nicht. Das Modell zählt sie nicht mit.
* **Was nach der Stimme des Vorsitzenden geschieht, wenn er einer Meinung ohne die Hälfte beitritt (§ 31 Satz 4):** Der Satz regelt nur den Beitritt zu einer Meinung mit der Hälfte. Das Modell liefert dann „kein Beschluss“ (`keinBeschluss`), was zu § 32 Abs 1 führt; der Text sagt es nicht ausdrücklich.
* **„mittlere Summe“ (§ 31 Satz 5):** Der Text sagt nicht, ob das arithmetische Mittel gemeint ist oder jeder Betrag zwischen den beiden Summen. Das Modell nennt das Mittel `ja`, einen anderen Betrag strikt dazwischen `offen`, jeden Betrag außerhalb oder an den Enden `nein`
  (das wäre ein Beitritt zu einer der Meinungen).
* **Einstimmigkeit (§ 31 Satz 6):** Ob die Stimme des Vorsitzenden, der sonst nicht mitstimmt, für die Einstimmigkeit mitzählt, sagt der Text nicht; das Modell lässt sie unberücksichtigt.
* **Gleiches Lebensalter (§ 30 Abs 3 Satz 3):** Der Text sagt nichts zu Stimmführern gleichen Alters; das Modell behält die Reihenfolge der Eingabe bei (`stimmreihenfolge_gleiches_alter`).
* **Öffentlichkeit der Verhandlung (§ 30 Abs 1):** § 30 Abs 1 betrifft nur Beratung und Abstimmung; zur Verhandlung sagt dieser Paragraph nichts (`offen`).

## Befunde

* **Inhalt des Verhandlungsprotokolls (`protokollInhalt_faelle`):** Fehlt Vorsitzender, Stimmführer, Parteien oder Anträge, ist es unvollständig, auch wenn die Wesentlichkeit der Vorkommnisse offen ist (feststehend schlägt offen).
* **Zwei Protokolle, Unterschriften (`erforderlicheProtokolle_faelle`, `unterschrieben_faelle`):** Das Beratungsprotokoll ist ein besonderes; jedes Protokoll trägt beide Unterschriften.
* **Ablauf der Beratung (`ablauf_faelle`):** Beginn mit dem Antrag des Referenten, dann Wechselrede, dann Abstimmung; die Reihenfolge darf nicht zurückspringen.
* **Reihenfolge der Stimmabgabe (`stimmreihenfolge_beispiele`, `stimmreihenfolge_length`):** Vom ältesten zum jüngsten; ein Tag Altersunterschied genügt; die Zahl der Stimmführer bleibt.
* **Mehrheit und Hälfte (`beschlussfassung_faelle`, `mehrheit_grenzen`):** 4 von 7 sind Mehrheit, 3 von 7 nicht und auch nicht die Hälfte; 3 von 6 sind die Hälfte, aber keine Mehrheit; dann entscheidet die Stimme des Vorsitzenden.
* **Der Vorsitzende stimmt nicht mit (`vorsitz_bei_mehrheit_unerheblich`):** Hat eine Meinung die Mehrheit, ändert die Stimme des Vorsitzenden nichts.
* **Einstimmigkeit (`einstimmig_faelle`):** Für Beschlüsse nach § 19 Abs 3 Z 1 genügt die Mehrheit nicht.
* **Nächster Schritt (`schritt_faelle`):** Kein Beschluss: erst die Umfrage wiederholen, dann neue Abstimmung mit Fragepunkten; die früheren Beschlüsse binden unabhängig von der eigenen Zustimmung (`grundlage_unabhaengig_von_zustimmung`).

**Annahmen:**
* Die Meinungen sind durch ihre Stelle in der Liste der Stimmenzahlen bezeichnet; Stimmen in ganzen Zahlen (keine Enthaltung).
* Die Summen in § 31 Satz 5 sind ganze Zahlen (etwa Euro).
* Beschlüsse nach § 19 Abs 3 Z 1 sind die Ablehnung der Behandlung eines Antrages oder einer Beschwerde nach Art 139 Abs 1b, Art 140 Abs 1b und Art 144 Abs 2 B-VG (`AustrianLawLean.VfGG.BeratungAbstimmungProtokollVfGH.Beschlussart.ablehnungBehandlung`).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 93 Mutanten, 85 gültig, 83 getötet, 2 überlebt, 8 ungültig (Fehler in einer Definition).
* Überlebender 1: `rang`, `.abstimmung => 2` zu `3`: gleichwertig, denn `rang` wird nur zum Vergleich der Reihenfolge benutzt (`nichtFallend`); die Abstimmung bleibt der höchste Rang.
* Überlebender 2: `einstimmig`, Startindex von `stellenMit` `0` zu `1`: gleichwertig, bewiesen in `stellenMit_length_start` (die Zahl der Stellen hängt nicht vom Startindex ab). Der frühere Mutant `0 ≤` entfiel, weil der redundante Konjunkt `0 < gesamtStimmen` entfernt wurde.
* Sätze ohne brechenden Mutanten: `einfuegen_length`, `foldl_einfuegen_length`, `stimmreihenfolge_length` (Längenbeweise über die Struktur der Funktionen).
* Definition ohne gültigen Mutanten: `stimmreihenfolge`. Handmutanten (zwei): beide GETÖTET.

## Nicht modelliert

* Die Ordnung, in der über mehrere Anträge abgestimmt wird (Sachfrage ohne Rechenregel), Stimmenthaltung, die Beschlussfähigkeit des Gerichtshofes (andere Bestimmungen) und die Form der Protokolle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 bis 32 VfGG (Protokolle, Beratung und Abstimmung, Beschlussfassung mit Stimme des Vorsitzenden, Einstimmigkeit, Wiederholung der Umfrage) | `protokollInhalt_faelle`, `ablauf_faelle`, `stimmreihenfolge_beispiele`, `stimmreihenfolge_length`, `beschlussfassung_faelle`, `mehrheit_grenzen`, `vorsitz_bei_mehrheit_unerheblich`, `mittlereSumme_faelle`, `einstimmig_faelle`, `schritt_faelle`

namespace AustrianLawLean.VfGG.BeratungAbstimmungProtokollVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 29: Protokolle -/

/-- Der Inhalt des Verhandlungsprotokolls (§ 29 Abs 1). -/
structure Verhandlungsprotokoll where
  /-- Der Name des Vorsitzenden ist enthalten. -/
  vorsitzender : Bool
  /-- Die anwesenden Stimmführer sind enthalten. -/
  stimmfuehrer : Bool
  /-- Die erschienenen Parteien und deren Vertreter sind enthalten. -/
  parteienUndVertreter : Bool
  /-- Die von den Parteien gestellten Anträge sind enthalten. -/
  antraege : Bool
  /-- Die wesentlichen Vorkommnisse der Verhandlung sind enthalten (Wertung: was ist wesentlich). -/
  wesentlicheVorkommnisse : Wertung
  deriving DecidableEq, Repr

/-- § 29 Abs 1 VfGG: Das Protokoll hat den Namen des Vorsitzenden, die anwesenden Stimmführer, die erschienenen Parteien und deren Vertreter sowie die wesentlichen Vorkommnisse, insbesondere die gestellten Anträge, zu
    enthalten. `ja`: vollständig; `nein`: ein Bestandteil fehlt feststehend; `offen`: nur die Wesentlichkeit ist offen (feststehende Mängel schlagen offene Wertungen).
    @key p29/abs1 -/
def protokollInhaltVollstaendig (p : Verhandlungsprotokoll) : Wertung :=
  Wertung.und (Wertung.ofBool (p.vorsitzender && p.stimmfuehrer && p.parteienUndVertreter && p.antraege)) p.wesentlicheVorkommnisse

/-- **Satz (Fälle, beidseitig):** Alles enthalten: ja; ein Bestandteil fehlt: nein, auch bei offener Wesentlichkeit; alle Bestandteile da, Wesentlichkeit offen: offen. -/
theorem protokollInhalt_faelle :
    protokollInhaltVollstaendig ⟨true, true, true, true, .ja⟩ = .ja ∧
    protokollInhaltVollstaendig ⟨false, true, true, true, .offen⟩ = .nein ∧
    protokollInhaltVollstaendig ⟨true, true, true, false, .offen⟩ = .nein ∧
    protokollInhaltVollstaendig ⟨true, true, true, true, .offen⟩ = .offen ∧
    protokollInhaltVollstaendig ⟨true, true, true, true, .nein⟩ = .nein := by
  decide

/-- Die Protokollarten. -/
inductive Protokollart where
  /-- Protokoll über die Verhandlung. -/
  | verhandlung
  /-- Besonderes Protokoll über die nichtöffentliche Beratung und Abstimmung. -/
  | beratungAbstimmung
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und Abs 2 Satz 1 VfGG: Über die Verhandlung ist ein Protokoll zu führen, über die nichtöffentliche Beratung und Abstimmung ein besonderes. Eingänge: es hat eine Verhandlung stattgefunden, es hat eine Beratung stattgefunden.
    @key p29/abs2/satz1 -/
def erforderlicheProtokolle (verhandlungStattgefunden beratungStattgefunden : Bool) : List Protokollart :=
  (if verhandlungStattgefunden then [Protokollart.verhandlung] else []) ++
    (if beratungStattgefunden then [Protokollart.beratungAbstimmung] else [])

/-- **Satz (alle vier Fälle):** Zwei getrennte Protokolle, wenn beides stattgefunden hat; eines, wenn nur eines; keines sonst. -/
theorem erforderlicheProtokolle_faelle :
    erforderlicheProtokolle true true = [.verhandlung, .beratungAbstimmung] ∧ erforderlicheProtokolle true false = [.verhandlung] ∧
    erforderlicheProtokolle false true = [.beratungAbstimmung] ∧ erforderlicheProtokolle false false = [] := by
  decide

/-- § 29 Abs 2 Satz 2 VfGG: Jedes Protokoll ist von dem Vorsitzenden und dem Schriftführer zu unterschreiben. Eingänge: der Vorsitzende hat unterschrieben, der Schriftführer hat unterschrieben.
    @key p29/abs2/satz2 -/
def unterschrieben (vorsitzender schriftfuehrer : Bool) : Bool := vorsitzender && schriftfuehrer

/-- **Satz (alle Fälle):** Nur mit beiden Unterschriften. -/
theorem unterschrieben_faelle :
    unterschrieben true true = true ∧ unterschrieben true false = false ∧ unterschrieben false true = false ∧ unterschrieben false false = false := by
  decide

/-! ## § 30: Beratung und Abstimmung -/

/-- Die Abschnitte des Verfahrens, soweit § 30 Abs 1 sie unterscheidet. -/
inductive Phase where
  /-- Die Verhandlung. -/
  | verhandlung
  /-- Die Beratung. -/
  | beratung
  /-- Die Abstimmung. -/
  | abstimmung
  deriving DecidableEq, Repr

/-- § 30 Abs 1 VfGG: Die Beratung und Abstimmung sind nicht öffentlich. `nein`: nicht öffentlich; für die Verhandlung sagt § 30 nichts (`offen`).
    @key p30/abs1 -/
def oeffentlich : Phase → Wertung
  | .beratung | .abstimmung => .nein
  | .verhandlung => .offen

/-- **Satz (alle Fälle).** -/
theorem oeffentlich_faelle : oeffentlich .beratung = .nein ∧ oeffentlich .abstimmung = .nein ∧ oeffentlich .verhandlung = .offen := by decide

/-- Die Schritte der Beratung (§ 30 Abs 2). -/
inductive Beratungsschritt where
  /-- Antragstellung des Referenten. -/
  | antragReferent
  /-- Wechselrede. -/
  | wechselrede
  /-- Abstimmung. -/
  | abstimmung
  deriving DecidableEq, Repr

/-- Rang eines Schrittes in der Reihenfolge des Textes. -/
def rang : Beratungsschritt → Nat
  | .antragReferent => 0
  | .wechselrede => 1
  | .abstimmung => 2

/-- Ist die Liste von Zahlen nicht fallend? -/
def nichtFallend : List Nat → Bool
  | a :: b :: r => decide (a ≤ b) && nichtFallend (b :: r)
  | _ => true

/-- § 30 Abs 2 VfGG: Die Beratung beginnt mit der Antragstellung des Referenten, worauf die Wechselrede eingeleitet wird; nach Abschluss der Wechselrede erfolgt die Abstimmung. Eingang: die Schritte in der Reihenfolge, in der sie
    stattfanden. `true`: entspricht dem Text (beginnt mit dem Antrag, kein Rücksprung in der Reihenfolge); `false`: widerspricht.
    @key p30/abs2/satz1
    @key p30/abs2/satz2 -/
def ablaufEntspricht (schritte : List Beratungsschritt) : Bool :=
  schritte.head? == some .antragReferent && nichtFallend (schritte.map rang)

/-- **Satz (Fälle, beidseitig):** Mehrere Wortmeldungen in der Wechselrede und eine wiederholte Abstimmung (§ 32) widersprechen dem Text nicht (der Text sagt dazu nichts; das Modell lässt sie zu); Antrag, Wechselrede, Abstimmung: entspricht; Beginn mit der Wechselrede: nicht; Abstimmung vor Abschluss der Wechselrede (Abstimmung, dann Wechselrede): nicht; ohne Schritte: nicht. -/
theorem ablauf_faelle :
    ablaufEntspricht [.antragReferent, .wechselrede, .abstimmung] = true ∧ ablaufEntspricht [.wechselrede, .abstimmung] = false ∧
    ablaufEntspricht [.antragReferent, .abstimmung, .wechselrede] = false ∧ ablaufEntspricht [] = false ∧
    ablaufEntspricht [.antragReferent, .wechselrede, .antragReferent] = false ∧
    ablaufEntspricht [.antragReferent, .wechselrede, .wechselrede, .abstimmung] = true ∧
    ablaufEntspricht [.antragReferent, .wechselrede, .abstimmung, .abstimmung] = true := by
  decide

/-- Wer die Ordnung der Abstimmung festlegt. -/
inductive Entscheidungsstelle where
  /-- Der Vorsitzende. -/
  | vorsitzender
  /-- Der Gerichtshof durch Beschluss. -/
  | gerichtshofBeschluss
  deriving DecidableEq, Repr

/-- § 30 Abs 3 Satz 1 und 2 VfGG: Der Vorsitzende stellt fest, in welcher Ordnung über die gestellten Anträge abgestimmt werden soll; auf Antrag eines Stimmführers ist hierüber vom Gerichtshof ein Beschluss einzuholen.
    Eingang: ein Stimmführer hat den Antrag gestellt.
    @key p30/abs3/satz1
    @key p30/abs3/satz2 -/
def ordnungFestlegung (antragEinesStimmfuehrers : Bool) : Entscheidungsstelle :=
  if antragEinesStimmfuehrers then .gerichtshofBeschluss else .vorsitzender

/-- **Satz (beide Fälle).** -/
theorem ordnung_faelle : ordnungFestlegung false = .vorsitzender ∧ ordnungFestlegung true = .gerichtshofBeschluss := by decide

/-- Ein Stimmführer mit Kennung und Geburtstag. -/
structure Stimmfuehrer where
  /-- Die Kennung. -/
  kennung : Nat
  /-- Der Geburtstag (das Lebensalter folgt daraus). -/
  geburt : Datum
  deriving DecidableEq, Repr

/-- Fügt `x` in eine nach dem Alter geordnete Liste ein: ältere zuerst; bei gleichem Geburtstag bleibt die Reihenfolge der Eingabe. -/
def einfuegen (x : Stimmfuehrer) : List Stimmfuehrer → List Stimmfuehrer
  | [] => [x]
  | y :: ys => if Datum.le y.geburt x.geburt then y :: einfuegen x ys else x :: y :: ys

/-- § 30 Abs 3 Satz 3 VfGG: Die Stimmführer geben ihre Stimmen nach dem Lebensalter ab, vom ältesten angefangen: die Kennungen in der Reihenfolge der Stimmabgabe.
    @key p30/abs3/satz3 -/
def stimmreihenfolge (l : List Stimmfuehrer) : List Nat :=
  (l.foldl (fun acc x => einfuegen x acc) []).map (·.kennung)

/-- **Satz (Beispiele):** Geboren 1980, 1955, 1970: Reihenfolge 2, 3, 1; ein Tag Unterschied genügt (1. 3. 1955 vor 2. 3. 1955); die Eingabe in anderer Reihenfolge ergibt dieselbe. -/
theorem stimmreihenfolge_beispiele :
    stimmreihenfolge [⟨1, ⟨1980, 5, 5⟩⟩, ⟨2, ⟨1955, 3, 2⟩⟩, ⟨3, ⟨1970, 1, 1⟩⟩] = [2, 3, 1] ∧
    stimmreihenfolge [⟨1, ⟨1955, 3, 2⟩⟩, ⟨2, ⟨1955, 3, 1⟩⟩] = [2, 1] ∧
    stimmreihenfolge [⟨3, ⟨1970, 1, 1⟩⟩, ⟨1, ⟨1980, 5, 5⟩⟩, ⟨2, ⟨1955, 3, 2⟩⟩] = [2, 3, 1] := by
  decide

/-- **Satz (gleiches Alter):** Gleicher Geburtstag: die Reihenfolge der Eingabe bleibt. -/
theorem stimmreihenfolge_gleiches_alter :
    stimmreihenfolge [⟨1, ⟨1960, 1, 1⟩⟩, ⟨2, ⟨1960, 1, 1⟩⟩] = [1, 2] := by
  decide

/-- Das Einfügen fügt genau ein Element hinzu. -/
theorem einfuegen_length (x : Stimmfuehrer) (l : List Stimmfuehrer) : (einfuegen x l).length = l.length + 1 := by
  induction l with
  | nil => rfl
  | cons y ys ih =>
    unfold einfuegen
    split <;> simp [ih]

/-- Das Falten über eine Liste verlängert die Anfangsliste um deren Länge. -/
theorem foldl_einfuegen_length (l acc : List Stimmfuehrer) :
    (l.foldl (fun a x => einfuegen x a) acc).length = acc.length + l.length := by
  induction l generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, einfuegen_length, List.length_cons]
    omega

/-- **Satz (kein Stimmführer geht verloren oder kommt hinzu):** Die Reihenfolge enthält so viele Kennungen wie Stimmführer. -/
theorem stimmreihenfolge_length (l : List Stimmfuehrer) : (stimmreihenfolge l).length = l.length := by
  simp [stimmreihenfolge, foldl_einfuegen_length]

/-! ## § 31: Beschlussfassung -/

/-- Eine Abstimmung: die Stimmen je Meinung (ohne den Vorsitzenden) und die Meinung, der der Vorsitzende beigetreten ist, falls er abgestimmt hat. -/
structure Abstimmung where
  /-- Stimmen je Meinung; die Meinung ist durch ihre Stelle in der Liste bezeichnet. -/
  stimmen : List Nat
  /-- Die Meinung, der der Vorsitzende beigetreten ist; `none`: er hat nicht abgestimmt. -/
  vorsitzender : Option Nat
  deriving DecidableEq, Repr

/-- Die Gesamtzahl der Stimmen ohne den Vorsitzenden. -/
def gesamtStimmen (a : Abstimmung) : Nat := a.stimmen.foldl (· + ·) 0

/-- Die Stellen der Liste, deren Wert die Bedingung erfüllt. -/
def stellenMit (p : Nat → Bool) : List Nat → Nat → List Nat
  | [], _ => []
  | m :: r, i => (if p m then [i] else []) ++ stellenMit p r (i + 1)

/-- Die Zahl der Stellen hängt nicht vom Startindex ab; er verschiebt nur die Nummern (macht den Mutanten `stellenMit … 0 → 1` in `einstimmig` gleichwertig). -/
theorem stellenMit_length_start (p : Nat → Bool) (l : List Nat) (i j : Nat) :
    (stellenMit p l i).length = (stellenMit p l j).length := by
  induction l generalizing i j with
  | nil => rfl
  | cons m r ih =>
    simp only [stellenMit, List.length_append, ih (i + 1) (j + 1)]
    by_cases h : p m = true <;> simp [h]

/-- § 31 Satz 1 VfGG: „unbedingter Stimmenmehrheit“: mehr als die Hälfte der Stimmen (`m` von `n`). -/
def unbedingteMehrheit (n m : Nat) : Bool := decide (n < 2 * m)

/-- § 31 Satz 3 VfGG: „die Hälfte aller Stimmen“ (`m` von `n`, mindestens eine Stimme). -/
def haelfteErreicht (n m : Nat) : Bool := decide (0 < m) && decide (n ≤ 2 * m)

/-- Der Ausgang der Abstimmung. -/
inductive Ausgang where
  /-- Die Meinung (Stelle in der Liste) ist zum Beschluss erhoben. -/
  | beschluss (meinung : Nat)
  /-- Keine Meinung hat die Mehrheit, mehrere oder eine hat die Hälfte: der Vorsitzende ist verpflichtet, seine Stimme abzugeben; genannt sind die Meinungen mit der Hälfte. -/
  | vorsitzstimmeNoetig (meinungenMitHaelfte : List Nat)
  /-- Kein Beschluss; weiter nach § 32. -/
  | keinBeschluss
  deriving DecidableEq, Repr

/-- § 31 Satz 1 bis 4 VfGG: Beschlüsse werden mit unbedingter Stimmenmehrheit gefasst; der Vorsitzende stimmt nicht mit. Hat von mehreren Meinungen wenigstens eine die Hälfte aller Stimmen auf sich vereinigt (ohne Mehrheit),
    ist auch der Vorsitzende verpflichtet, seine Stimme abzugeben; tritt er einer Meinung bei, die die Hälfte hat, ist sie zum Beschluss erhoben. Tritt er einer anderen bei oder hat keine Meinung die Hälfte: kein Beschluss.
    @key p31/t1/satz1
    @key p31/t1/satz2
    @key p31/t1/satz3
    @key p31/t1/satz4 -/
def beschlussfassung (a : Abstimmung) : Ausgang :=
  let n := gesamtStimmen a
  match stellenMit (unbedingteMehrheit n) a.stimmen 0 with
  | i :: _ => .beschluss i
  | [] =>
    match stellenMit (haelfteErreicht n) a.stimmen 0 with
    | [] => .keinBeschluss
    | halbe =>
      match a.vorsitzender with
      | none => .vorsitzstimmeNoetig halbe
      | some j => if halbe.contains j then .beschluss j else .keinBeschluss

/-- **Satz (Fälle, beidseitig):** 4 von 7: Beschluss ohne den Vorsitzenden. 3 zu 3: die Stimme des Vorsitzenden ist nötig; er tritt der zweiten Meinung bei: sie ist Beschluss; er tritt einer dritten bei: kein Beschluss.
    3, 2, 1: die Meinung mit der Hälfte braucht den Vorsitzenden; tritt er der mit 2 Stimmen bei: kein Beschluss. 2, 2, 2: keine hat die Hälfte: kein Beschluss. -/
theorem beschlussfassung_faelle :
    beschlussfassung ⟨[4, 3], none⟩ = .beschluss 0 ∧ beschlussfassung ⟨[3, 3], none⟩ = .vorsitzstimmeNoetig [0, 1] ∧
    beschlussfassung ⟨[3, 3], some 1⟩ = .beschluss 1 ∧ beschlussfassung ⟨[3, 3, 0], some 2⟩ = .keinBeschluss ∧
    beschlussfassung ⟨[3, 2, 1], none⟩ = .vorsitzstimmeNoetig [0] ∧ beschlussfassung ⟨[3, 2, 1], some 1⟩ = .keinBeschluss ∧
    beschlussfassung ⟨[3, 2, 1], some 0⟩ = .beschluss 0 ∧ beschlussfassung ⟨[2, 2, 2], none⟩ = .keinBeschluss := by
  decide

/-- **Satz (Grenzen von Mehrheit und Hälfte, beidseitig):** Bei 7 Stimmen: 4 sind Mehrheit, 3 nicht und auch nicht die Hälfte; bei 6 Stimmen: 3 sind die Hälfte, aber keine Mehrheit, 4 sind Mehrheit, 2 nicht die Hälfte. -/
theorem mehrheit_grenzen :
    unbedingteMehrheit 7 4 = true ∧ unbedingteMehrheit 7 3 = false ∧ haelfteErreicht 7 3 = false ∧
    unbedingteMehrheit 6 3 = false ∧ haelfteErreicht 6 3 = true ∧ unbedingteMehrheit 6 4 = true ∧ haelfteErreicht 6 2 = false ∧
    haelfteErreicht 2 1 = true ∧ haelfteErreicht 0 0 = false := by
  decide

/-- **Satz (Vorsitzender stimmt nicht mit):** Hat eine Meinung die Mehrheit, ändert die Stimme des Vorsitzenden nichts. -/
theorem vorsitz_bei_mehrheit_unerheblich :
    beschlussfassung ⟨[4, 3], some 1⟩ = beschlussfassung ⟨[4, 3], none⟩ ∧
    beschlussfassung ⟨[4, 3], some 0⟩ = beschlussfassung ⟨[4, 3], none⟩ := by
  decide

/-- § 31 Satz 5 VfGG: Besteht zwischen zwei gleichgeteilten Meinungen der Unterschied nur über Summen, kann der Vorsitzende auch eine mittlere Summe bestimmen. Eingänge: Stimmen je Meinung, der Unterschied besteht nur über
    Summen, die beiden Summen (`a`, `b`) und die bestimmte Summe `s`. `ja`: das arithmetische Mittel; `offen`: ein anderer Betrag strikt dazwischen (der Text sagt nicht, welche „mittlere“ Summe gemeint ist); `nein`: ein Betrag außerhalb oder
    an den Enden; ohne zwei gleichgeteilte Meinungen oder ohne Unterschied nur über Summen sagt der Satz nichts (`offen`).
    @key p31/t1/satz5 -/
def mittlereSumme (stimmen : List Nat) (unterschiedNurUeberSummen : Bool) (a b s : Nat) : Wertung :=
  match stimmen with
  | [x, y] =>
    if x = y && 0 < x && unterschiedNurUeberSummen then
      if s ≤ min a b || max a b ≤ s then .nein
      else if 2 * s = a + b then .ja
      else .offen
    else .offen
  | _ => .offen

/-- **Satz (Grenzfälle, beidseitig):** Summen 100 und 200: 150 ja, 120 offen, 100 und 200 nein, 50 nein; ohne Gleichteilung (4 zu 2) oder ohne Unterschied nur über Summen offen. -/
theorem mittlereSumme_faelle :
    mittlereSumme [3, 3] true 100 200 150 = .ja ∧ mittlereSumme [3, 3] true 100 200 120 = .offen ∧
    mittlereSumme [3, 3] true 100 200 100 = .nein ∧ mittlereSumme [3, 3] true 100 200 200 = .nein ∧
    mittlereSumme [3, 3] true 100 200 50 = .nein ∧ mittlereSumme [4, 2] true 100 200 150 = .offen ∧
    mittlereSumme [3, 3] false 100 200 150 = .offen ∧ mittlereSumme [1, 1] true 100 200 150 = .ja ∧
    mittlereSumme [0, 0] true 100 200 150 = .offen ∧ mittlereSumme [3] true 100 200 150 = .offen ∧
    mittlereSumme [3, 3, 0] true 100 200 150 = .offen ∧ mittlereSumme [] true 100 200 150 = .offen := by
  decide

/-- Beschlüsse, für die § 31 besondere Anforderungen stellt. -/
inductive Beschlussart where
  /-- Beschlüsse nach § 19 Abs 3 Z 1 VfGG: Ablehnung der Behandlung eines Antrages oder einer Beschwerde nach Art 139 Abs 1b, Art 140 Abs 1b und Art 144 Abs 2 B-VG. -/
  | ablehnungBehandlung
  /-- Jeder andere Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Einstimmig: alle abgegebenen Stimmen (mindestens eine) auf eine Meinung. Genau eine Meinung mit mindestens einer Stimme schließt „mindestens eine Stimme“ ein; ein eigener Konjunkt `0 < gesamtStimmen a` wäre redundant (beim Mutationstest überlebten Änderungen daran) und steht deshalb nicht da. -/
def einstimmig (a : Abstimmung) : Bool :=
  decide ((stellenMit (fun m => decide (0 < m)) a.stimmen 0).length = 1)

/-- § 31 Satz 6 VfGG: Beschlüsse gemäß § 19 Abs 3 Z 1 bedürfen der Einstimmigkeit; andere nach der Regel der Sätze 1 bis 4.
    @key p31/t1/satz6 -/
def beschlussGefasst (art : Beschlussart) (a : Abstimmung) : Ausgang :=
  match art with
  | .sonstiger => beschlussfassung a
  | .ablehnungBehandlung =>
    if einstimmig a then
      match stellenMit (fun m => decide (0 < m)) a.stimmen 0 with
      | i :: _ => .beschluss i
      | [] => .keinBeschluss
    else .keinBeschluss

/-- **Satz (Einstimmigkeit, beidseitig):** 5 zu 0: einstimmig, auch bei Ablehnung der Behandlung; 5 zu 1: für den Ablehnungsbeschluss kein Beschluss, für einen anderen Beschluss ein Beschluss. -/
theorem einstimmig_faelle :
    beschlussGefasst .ablehnungBehandlung ⟨[0, 5], none⟩ = .beschluss 1 ∧ beschlussGefasst .ablehnungBehandlung ⟨[5, 1], none⟩ = .keinBeschluss ∧
    beschlussGefasst .sonstiger ⟨[5, 1], none⟩ = .beschluss 0 ∧ beschlussGefasst .ablehnungBehandlung ⟨[0, 0], none⟩ = .keinBeschluss ∧
    beschlussGefasst .ablehnungBehandlung ⟨[0, 1], none⟩ = .beschluss 1 := by
  decide

/-! ## § 32: Wiederholung und neue Abstimmung -/

/-- Der nächste Schritt. -/
inductive Schritt where
  /-- Beschluss erreicht. -/
  | beschlussErreicht
  /-- Die Stimme des Vorsitzenden ist einzuholen (§ 31 Satz 3). -/
  | vorsitzstimmeEinholen
  /-- Die Umfrage ist zu wiederholen (§ 32 Abs 1). -/
  | umfrageWiederholen
  /-- Neue Abstimmung, die Anträge nötigenfalls in mehrere Fragepunkte zerlegt (§ 32 Abs 2). -/
  | neueAbstimmungInFragepunkten
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 2 VfGG: Hat sich für keine Meinung die erforderliche Stimmenmehrheit ergeben, ist die Umfrage zu wiederholen; ergibt sich auch dann keine, ist eine neue Abstimmung vorzunehmen, bei der die Anträge nötigenfalls
    in mehrere Fragepunkte zu zerlegen sind. Eingänge: der Ausgang der letzten Umfrage, ob die Umfrage schon wiederholt wurde.
    @key p32/abs1
    @key p32/abs2 -/
def naechsterSchritt (ausgang : Ausgang) (umfrageSchonWiederholt : Bool) : Schritt :=
  match ausgang with
  | .beschluss _ => .beschlussErreicht
  | .vorsitzstimmeNoetig _ => .vorsitzstimmeEinholen
  | .keinBeschluss => if umfrageSchonWiederholt then .neueAbstimmungInFragepunkten else .umfrageWiederholen

/-- **Satz (alle Ausgänge):** Beschluss: fertig; Hälfte ohne Vorsitzstimme: Stimme einholen; kein Beschluss: erst Wiederholung, nach der Wiederholung neue Abstimmung. -/
theorem schritt_faelle :
    naechsterSchritt (.beschluss 0) false = .beschlussErreicht ∧ naechsterSchritt (.vorsitzstimmeNoetig [0]) false = .vorsitzstimmeEinholen ∧
    naechsterSchritt .keinBeschluss false = .umfrageWiederholen ∧ naechsterSchritt .keinBeschluss true = .neueAbstimmungInFragepunkten := by
  decide

/-- § 32 Abs 3 VfGG: Der über einen Punkt gefasste Beschluss ist der Beratung und Beschlussfassung über alle folgenden Punkte zugrunde zu legen; auch die Stimmführer, die ihm nicht zugestimmt haben, haben ihn als Grundlage
    anzunehmen. Eingang: der Stimmführer hat dem früheren Beschluss zugestimmt (ohne Einfluss).
    @key p32/abs3 -/
def beschlussIstGrundlage : Bool → Bool
  | _ => true

/-- **Satz (unabhängig von der eigenen Zustimmung):** Der frühere Beschluss ist für alle Stimmführer Grundlage. -/
theorem grundlage_unabhaengig_von_zustimmung :
    beschlussIstGrundlage true = true ∧ beschlussIstGrundlage false = true := by
  decide

end AustrianLawLean.VfGG.BeratungAbstimmungProtokollVfGH
