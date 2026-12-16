import AustrianLawLean.VersG.Gesetzeskopf
import AustrianLawLean.VersG.Untersagung

/-!
# Vollziehung und Inkrafttreten (§§ 20, 21 VersG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Versammlungsgesetz 1953 (VersG, Gesetzesnummer `10000249`):
§ 20 (`NOR40193091`), ab 23. 5. 2017, § 21 (`NOR40193092`). Zum Vergleich die Inkrafttretensdaten der Dokumente der §§ 2, 6, 7a, 9, 9a, 13, 16,
18, 19, 19a, wie das RIS sie im Kopf des jeweiligen Dokuments zeigt (siehe die Module zu diesen Paragraphen).

Zitate:
* **§ 20 VersG:** „Mit der Vollziehung dieses Bundesgesetzes sind 1. hinsichtlich der §§ 6 Abs. 2 iVm. 16 Abs. 2 die Bundesregierung, 2. hinsichtlich des § 19a der Bundesminister für Justiz und 3. im Übrigen der Bundesminister für Inneres betraut.“
* **§ 21 Abs 1 VersG:** „§ 18 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 tritt mit 1. Juli 1996 in Kraft.“
* **§ 21 Abs 2 VersG:** „§ 19 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2001 tritt mit 1. Jänner 2002 in Kraft.“
* **§ 21 Abs 3 VersG:** „Die §§ 9, 9a, 19 und 19a in der Fassung des Bundesgesetzes BGBl. I Nr. 127/2002 treten mit 1. September 2002 in Kraft.“
* **§ 21 Abs 4 VersG:** „§ 16 lit. a und b sowie §§ 18 und 19 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2012 treten mit 1. September 2012 in Kraft.“
* **§ 21 Abs 5 VersG:** „§§ 18 und 19a in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2013 treten mit 1. Jänner 2014 in Kraft.“
* **§ 21 Abs 6 VersG:** „§§ 2 Abs. 1 und 1a, 6, 7a, 13 Abs. 1, 16 sowie 20 in der Fassung des Bundesgesetzes BGBl. I Nr. 63/2017 treten mit Ablauf des Tages der Kundmachung dieses Bundesgesetzes in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 20 (0 Treffer), § 21 (0 Treffer). 0 Treffer heißt nur, dass unter
der Norm „VersG §20“ bzw. „VersG §21“ im RIS (Justiz) nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegt. Die Vollziehungsklausel (§ 20) und die Inkrafttretensbestimmungen (§ 21) enthalten keine Rechtsfolge für Versammelnde.

## Befunde

* **Vollziehung (`organ_*`):** Die Bundesregierung vollzieht nur die Verbindung „§ 6 Abs 2 iVm § 16 Abs 2“; § 19a gehört zum Bundesminister für
  Justiz; alles andere zum Bundesminister für Inneres. Wo die Bundesregierung nach § 16 Abs 2 die zuständige Behörde ist
  (`Untersagung.zustaendigeBehoerde`), ist sie auch das Vollziehungsorgan (`bundesregierung_behoerde_und_organ`).
* **„iVm.“ (`organ_lesarten_unterscheiden_sich`):** Enge Lesart (näher am Wortlaut): Nur die Verbindung (§ 6 Abs 2 mit der Zuständigkeit nach § 16 Abs 2) gehört
  zur Bundesregierung; § 6 Abs 2 allein (Untersagung durch die Behörde nach § 16 Abs 1) fällt unter „im Übrigen“ und damit zum Bundesminister für
  Inneres. Die weitere Lesart, ganz § 6 Abs 2 gehöre zur Bundesregierung, unterscheidet sich vom Wortlaut genau in diesem einen Fall. Das Modell führt
  den Wortlaut als `organ`, die weitere Lesart als `organLesartWeit`; der Gesetzestext entscheidet nicht; in Justiz wurde keine Entscheidung gefunden, VwGH und VfGH sind nicht abgefragt.
* **§ 21 hat sechs Novellen (`novellen_chronologisch`):** BGBl. Nr. 201/1996 bis BGBl. I Nr. 63/2017, in der Reihenfolge der Absätze auch nach dem Tag
  des Inkrafttretens geordnet. Alle sechs stehen in der Fundstellenliste des Kopfes (`novellen_im_kopf`, siehe `Gesetzeskopf`); BGBl. Nr. 69/1965
  (VfGH-Aufhebung des § 3), BGBl. Nr. 392/1968 und BGBl. I Nr. 191/1999 (1. BRBG) stehen im Kopf, aber in keinem Absatz des § 21.
* **Fassung zu einem Stichtag (`fassungAb`):** `none` heißt nur, dass § 21 für die Bestimmung bis dahin keine Fassung nennt (Stammfassung oder eine
  Fassung nach einer in § 21 nicht genannten Novelle); es ist keine Aussage, dass die Bestimmung dann nicht galt. Grenzfälle beidseitig:
  § 19 am 31. 12. 2001 `none`, am 1. 1. 2002 BGBl. I Nr. 98/2001, am 31. 8. 2002 noch diese, am 1. 9. 2002 BGBl. I Nr. 127/2002
  (`fassung_paragraph19`), ab 1. 9. 2012 BGBl. I Nr. 50/2012; § 18 vom 1. 7. 1996 an in der Fassung 201/1996, vom 1. 9. 2012 an 50/2012, vom 1. 1. 2014
  an 161/2013 (`fassung_paragraph18`); § 19a seit 1. 9. 2002 (127/2002) und seit 1. 1. 2014 (161/2013) (`fassung_paragraph19a`); §§ 9 und 9a seit
  1. 9. 2002 (`fassung_paragraph9_9a`); § 16 lit a und b seit 1. 9. 2012, alle Teile seit 23. 5. 2017 (`fassung_paragraph16`).
* **Abs 6, „mit Ablauf des Tages der Kundmachung“ (`abs6_ablauf_kundmachung`):** BGBl. I Nr. 63/2017 wurde am 22. 5. 2017 kundgemacht (Ausgabedatum im
  RIS, BgblAuth, am 16. 12. 2026 abgefragt). Mit Ablauf dieses Tages beginnt der 23. 5. 2017: Am 22. 5. 2017 gilt die neue Fassung noch nicht, am
  23. 5. 2017 gilt sie. Das stimmt mit dem Datum überein, das das RIS im Kopf der Dokumente §§ 2, 6, 7a, 13, 16 und 20 zeigt (23. 5. 2017).
* **Das RIS-Datum der Dokumente stimmt mit § 21 überein (`risDatum_stimmt`):** Für jede Bestimmung, die § 21 nennt und die das RIS als eigenes Dokument
  mit Datum führt, ist das RIS-Datum der Beginn der letzten in § 21 genannten Fassung (§ 2: 23. 5. 2017, § 6: 23. 5. 2017, § 7a: 23. 5. 2017,
  § 9: 1. 9. 2002, § 9a: 1. 9. 2002, § 13: 23. 5. 2017, § 16: 23. 5. 2017, § 18: 1. 1. 2014, § 19: 1. 9. 2012, § 19a: 1. 1. 2014, § 20: 23. 5. 2017).

**Annahmen:** (1) „Kundmachung“ in Abs 6 ist das Ausgabedatum des Bundesgesetzblattes laut RIS (22. 5. 2017); nur dieses Datum wurde abgefragt, der
Text des Bundesgesetzblattes selbst nicht gelesen. (2) § 16 wird in Abs 6 als Ganzes genannt („16“), in Abs 4 nur „§ 16 lit. a und b“; das Modell
führt § 16 deshalb in vier Teilen (lit a, lit b, lit c, Abs 2): Abs 4 trifft lit a und b, Abs 6 alle vier. (3) § 2 Abs 1 und 1a und § 13 Abs 1 sind die
Teile, die Abs 6 nennt; die übrigen Teile dieser Paragraphen (§ 2 Abs 2, § 13 Abs 2) sind nicht genannt und bleiben außerhalb des Modells.

## Nicht modelliert

* § 21: Inkrafttretensbestimmungen für Fassungen, die § 21 nicht nennt (Stammfassung 1953, BGBl. Nr. 392/1968, BGBl. I Nr. 191/1999), und die
  Übergangsbestimmungen anderer Gesetze. Welche Fassung zu einem Stichtag galt, wenn § 21 für die Bestimmung keine Novelle nennt, steht nicht in § 21.
* § 20: Was die einzelnen Vollziehungsorgane im Einzelnen tun (Zuständigkeitsabgrenzung nach dem Bundesministeriengesetz), steht nicht im Text und ist
  nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21 VersG (Vollziehung; Inkrafttreten der Fassungen von §§ 2, 6, 7a, 9, 9a, 13, 16, 18, 19, 19a, 20) | `organ_beispiele`, `bundesregierung_behoerde_und_organ`, `organ_lesarten_unterscheiden_sich`, `novellen_chronologisch`, `novellen_im_kopf`, `fassung_paragraph19`, `fassung_paragraph18`, `fassung_paragraph19a`, `fassung_paragraph9_9a`, `fassung_paragraph16`, `abs6_ablauf_kundmachung`, `risDatum_bestimmungen`, `risDatum_stimmt`

namespace AustrianLawLean.VersG.Inkrafttreten

open AustrianLawLean.Grundlagen Gesetzeskopf Untersagung

/-! ## § 20: Vollziehung -/

/-- Die Organe, die § 20 nennt. -/
inductive Organ where
  | bundesregierung
  | bundesministerJustiz
  | bundesministerInneres
  deriving DecidableEq, Repr

/-- Gegenstand der Vollziehung, soweit § 20 danach unterscheidet: § 6 Abs 2 (mit oder ohne die Zuständigkeit der Bundesregierung nach § 16 Abs 2),
    § 19a und alles andere. -/
inductive Gegenstand where
  /-- § 6 Abs 2; `mitParagraph16Abs2`: in Verbindung mit § 16 Abs 2 (die Untersagung obliegt der Bundesregierung). -/
  | paragraph6Abs2 (mitParagraph16Abs2 : Bool)
  /-- § 19a. -/
  | paragraph19a
  /-- Jede andere Bestimmung des Gesetzes. § 16 Abs 2 allein fällt hierher: er gilt nur „in den Fällen des § 6 Abs. 2“, die
      Verbindung mit § 6 Abs 2 ist `paragraph6Abs2 true`. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 20: Die Bundesregierung vollzieht „§§ 6 Abs. 2 iVm. 16 Abs. 2“ (nur die Verbindung, enge Lesart), der Bundesminister für Justiz § 19a,
    „im Übrigen“ der Bundesminister für Inneres.
    @key p20/t1/satz1, p20/z1, p20/z2, p20/z3, p20/s1 -/
def organ : Gegenstand → Organ
  | .paragraph6Abs2 true => .bundesregierung
  | .paragraph19a => .bundesministerJustiz
  | _ => .bundesministerInneres

/-- Weite Lesart von Z 1: ganz § 6 Abs 2 gehört zur Bundesregierung, auch ohne die Zuständigkeit nach § 16 Abs 2. -/
def organLesartWeit : Gegenstand → Organ
  | .paragraph6Abs2 _ => .bundesregierung
  | .paragraph19a => .bundesministerJustiz
  | .anderes => .bundesministerInneres

/-- § 20 Z 1 bis 3: die drei Gegenstände und ihre Organe; § 6 Abs 2 allein gehört nach dem Wortlaut „im Übrigen“ zum Bundesminister für Inneres. -/
theorem organ_beispiele :
    organ (.paragraph6Abs2 true) = .bundesregierung ∧ organ .paragraph19a = .bundesministerJustiz ∧
      organ .anderes = .bundesministerInneres ∧ organ (.paragraph6Abs2 false) = .bundesministerInneres := by decide

/-- Die Bundesregierung vollzieht nur die Verbindung von § 6 Abs 2 mit § 16 Abs 2, der Bundesminister für Justiz nur § 19a. -/
theorem organ_nur_fuer_zugewiesenes (g : Gegenstand) :
    (organ g = .bundesregierung → g = .paragraph6Abs2 true) ∧ (organ g = .bundesministerJustiz → g = .paragraph19a) := by
  cases g with
  | paragraph6Abs2 b => cases b <;> simp [organ]
  | paragraph19a => simp [organ]
  | anderes => simp [organ]

/-- Ist nach § 16 Abs 2 die Bundesregierung die zuständige Behörde (`Untersagung.zustaendigeBehoerde`), so vollzieht sie die Verbindung
    von § 6 Abs 2 mit § 16 Abs 2 auch nach § 20: Behörde und Vollziehungsorgan fallen zusammen. -/
theorem bundesregierung_behoerde_und_organ (o : Ort) (untersagungNachAbs2 teilnahmeAngezeigt : Bool)
    (h : zustaendigeBehoerde o untersagungNachAbs2 teilnahmeAngezeigt = .bundesregierung) :
    organ (.paragraph6Abs2 (untersagungNachAbs2 && teilnahmeAngezeigt)) = .bundesregierung := by
  obtain ⟨ha, hb⟩ := bundesregierung_nur_abs2 o untersagungNachAbs2 teilnahmeAngezeigt h
  subst ha hb
  rfl

/-- Die beiden Lesarten von Z 1 unterscheiden sich genau bei § 6 Abs 2 ohne § 16 Abs 2. -/
theorem organ_lesarten_unterscheiden_sich (g : Gegenstand) :
    organ g ≠ organLesartWeit g ↔ g = .paragraph6Abs2 false := by
  cases g with
  | paragraph6Abs2 b => cases b <;> simp [organ, organLesartWeit]
  | paragraph19a => simp [organ, organLesartWeit]
  | anderes => simp [organ, organLesartWeit]

/-! ## § 21: Inkrafttreten -/

/-- Die Änderungsgesetze, die § 21 nennt (Abs 1 bis 6, in dieser Reihenfolge). -/
inductive Novelle where
  | bgbl201_1996
  | bgblI98_2001
  | bgblI127_2002
  | bgblI50_2012
  | bgblI161_2013
  | bgblI63_2017
  deriving DecidableEq, Repr

/-- Fundstelle der Novelle im Bundesgesetzblatt. -/
def Novelle.fundstelle : Novelle → Fundstelle
  | .bgbl201_1996 => ⟨201, 1996, false⟩
  | .bgblI98_2001 => ⟨98, 2001, true⟩
  | .bgblI127_2002 => ⟨127, 2002, true⟩
  | .bgblI50_2012 => ⟨50, 2012, true⟩
  | .bgblI161_2013 => ⟨161, 2013, true⟩
  | .bgblI63_2017 => ⟨63, 2017, true⟩

/-- Kundmachung von BGBl. I Nr. 63/2017: Ausgabedatum laut RIS (BgblAuth, abgefragt am 16. 12. 2026), Annahme 1. -/
def kundmachung63_2017 : Datum := ⟨2017, 5, 22⟩

/-- Tag, mit dem die Fassung der Novelle gilt: Abs 1 „1. Juli 1996“, Abs 2 „1. Jänner 2002“, Abs 3 „1. September 2002“, Abs 4 „1. September 2012“,
    Abs 5 „1. Jänner 2014“, Abs 6 „mit Ablauf des Tages der Kundmachung“, also der Tag nach der Kundmachung.
    @key p21/abs1, p21/abs2, p21/abs3, p21/abs4, p21/abs5, p21/abs6 -/
def Novelle.inkrafttreten : Novelle → Datum
  | .bgbl201_1996 => ⟨1996, 7, 1⟩
  | .bgblI98_2001 => ⟨2002, 1, 1⟩
  | .bgblI127_2002 => ⟨2002, 9, 1⟩
  | .bgblI50_2012 => ⟨2012, 9, 1⟩
  | .bgblI161_2013 => ⟨2014, 1, 1⟩
  | .bgblI63_2017 => Datum.folgetag kundmachung63_2017

/-- Die Bestimmungen, für die § 21 Fassungen nennt (§ 16 in vier Teilen, Annahme 2; § 2 Abs 1 und 1a, § 13 Abs 1 wie in Abs 6, Annahme 3). -/
inductive Bestimmung where
  | p2Abs1
  | p2Abs1a
  | p6
  | p7a
  | p9
  | p9a
  | p13Abs1
  | p16LitA
  | p16LitB
  | p16LitC
  | p16Abs2
  | p18
  | p19
  | p19a
  | p20
  deriving DecidableEq, Repr

/-- Die Bestimmungen, die die Novelle nach § 21 betrifft (Abs 1: § 18; Abs 2: § 19; Abs 3: §§ 9, 9a, 19, 19a; Abs 4: § 16 lit a und b, §§ 18, 19;
    Abs 5: §§ 18, 19a; Abs 6: §§ 2 Abs 1 und 1a, 6, 7a, 13 Abs 1, 16, 20).
    @key p21/abs1, p21/abs2, p21/abs3, p21/abs4, p21/abs5 -/
def Novelle.bestimmungen : Novelle → List Bestimmung
  | .bgbl201_1996 => [.p18]
  | .bgblI98_2001 => [.p19]
  | .bgblI127_2002 => [.p9, .p9a, .p19, .p19a]
  | .bgblI50_2012 => [.p16LitA, .p16LitB, .p18, .p19]
  | .bgblI161_2013 => [.p18, .p19a]
  | .bgblI63_2017 => [.p2Abs1, .p2Abs1a, .p6, .p7a, .p13Abs1, .p16LitA, .p16LitB, .p16LitC, .p16Abs2, .p20]

/-- Die Novellen in der Reihenfolge der Absätze von § 21. -/
def novellen : List Novelle :=
  [.bgbl201_1996, .bgblI98_2001, .bgblI127_2002, .bgblI50_2012, .bgblI161_2013, .bgblI63_2017]

/-- Ob die Novellen nach ihrem Tag des Inkrafttretens streng aufsteigend stehen. -/
def chronologisch : List Novelle → Bool
  | a :: b :: rest => Datum.lt a.inkrafttreten b.inkrafttreten && chronologisch (b :: rest)
  | _ => true

/-- Die in `novellen` zuletzt vor oder am Stichtag in Kraft getretene Novelle, die die Bestimmung betrifft; `none`, wenn § 21 bis dahin keine
    Fassung der Bestimmung nennt (keine Aussage, dass sie nicht galt). -/
def fassungAb (b : Bestimmung) (stichtag : Datum) : Option Novelle :=
  novellen.foldl
    (fun acc n => if n.bestimmungen.contains b && Datum.le n.inkrafttreten stichtag then some n else acc) none

/-- Befund: Die Novellen von § 21 sind nach dem Tag des Inkrafttretens geordnet; in anderer Reihenfolge nicht. -/
theorem novellen_chronologisch :
    chronologisch novellen = true ∧ chronologisch novellen.reverse = false ∧
      chronologisch [.bgblI98_2001, .bgblI98_2001] = false := by decide

/-- Befund: Alle sechs Novellen von § 21 stehen in der Fundstellenliste des Kopfes (`Gesetzeskopf.aenderungen`); die drei übrigen Fundstellen
    des Kopfes (BGBl. Nr. 69/1965, 392/1968, I 191/1999) kommen in § 21 nicht vor. -/
theorem novellen_im_kopf :
    novellen.all (fun n => aenderungen.contains n.fundstelle) = true ∧
      (aenderungen.filter (fun f => !(novellen.map Novelle.fundstelle).contains f)).length = 3 := by decide

/-- § 19: Vor dem 1. 1. 2002 nennt § 21 keine Fassung; am 1. 1. 2002 gilt die von BGBl. I Nr. 98/2001, bis 31. 8. 2002 noch, am 1. 9. 2002 die von
    BGBl. I Nr. 127/2002; ab 1. 9. 2012 die von BGBl. I Nr. 50/2012 (am 31. 8. 2012 noch die von 2002). -/
theorem fassung_paragraph19 :
    fassungAb .p19 ⟨2001, 12, 31⟩ = none ∧ fassungAb .p19 ⟨2002, 1, 1⟩ = some .bgblI98_2001 ∧
      fassungAb .p19 ⟨2002, 8, 31⟩ = some .bgblI98_2001 ∧ fassungAb .p19 ⟨2002, 9, 1⟩ = some .bgblI127_2002 ∧
      fassungAb .p19 ⟨2012, 8, 31⟩ = some .bgblI127_2002 ∧ fassungAb .p19 ⟨2012, 9, 1⟩ = some .bgblI50_2012 ∧
      fassungAb .p19 ⟨2026, 12, 16⟩ = some .bgblI50_2012 := by decide

/-- § 18: Vom 1. 7. 1996 an die Fassung 201/1996, vom 1. 9. 2012 an 50/2012, vom 1. 1. 2014 an 161/2013 (je mit dem Vortag als Gegenprobe). -/
theorem fassung_paragraph18 :
    fassungAb .p18 ⟨1996, 6, 30⟩ = none ∧ fassungAb .p18 ⟨1996, 7, 1⟩ = some .bgbl201_1996 ∧
      fassungAb .p18 ⟨2012, 8, 31⟩ = some .bgbl201_1996 ∧ fassungAb .p18 ⟨2012, 9, 1⟩ = some .bgblI50_2012 ∧
      fassungAb .p18 ⟨2013, 12, 31⟩ = some .bgblI50_2012 ∧ fassungAb .p18 ⟨2014, 1, 1⟩ = some .bgblI161_2013 := by decide

/-- § 19a: Vor dem 1. 9. 2002 keine Fassung nach § 21, seit 1. 9. 2002 die von 127/2002, seit 1. 1. 2014 die von 161/2013. -/
theorem fassung_paragraph19a :
    fassungAb .p19a ⟨2002, 8, 31⟩ = none ∧ fassungAb .p19a ⟨2002, 9, 1⟩ = some .bgblI127_2002 ∧
      fassungAb .p19a ⟨2013, 12, 31⟩ = some .bgblI127_2002 ∧ fassungAb .p19a ⟨2014, 1, 1⟩ = some .bgblI161_2013 := by decide

/-- §§ 9 und 9a: seit 1. 9. 2002 in der Fassung 127/2002, vorher keine Fassung nach § 21; spätere Novellen nennt § 21 nicht. -/
theorem fassung_paragraph9_9a :
    fassungAb .p9 ⟨2002, 8, 31⟩ = none ∧ fassungAb .p9 ⟨2002, 9, 1⟩ = some .bgblI127_2002 ∧
      fassungAb .p9a ⟨2002, 8, 31⟩ = none ∧ fassungAb .p9a ⟨2026, 12, 16⟩ = some .bgblI127_2002 := by decide

/-- Abs 6, „mit Ablauf des Tages der Kundmachung“: Kundmachung am 22. 5. 2017, die Fassung gilt ab dem 23. 5. 2017; am 22. 5. 2017 gilt sie noch nicht.
    Das trifft §§ 2 Abs 1 und 1a, 6, 7a, 13 Abs 1, 16 und 20; § 16 lit a und b vorher in der Fassung 50/2012. -/
theorem abs6_ablauf_kundmachung :
    Novelle.inkrafttreten .bgblI63_2017 = ⟨2017, 5, 23⟩ ∧
      fassungAb .p6 ⟨2017, 5, 22⟩ = none ∧ fassungAb .p6 ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p2Abs1 ⟨2017, 5, 22⟩ = none ∧ fassungAb .p2Abs1a ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p7a ⟨2017, 5, 22⟩ = none ∧ fassungAb .p7a ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p13Abs1 ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧ fassungAb .p20 ⟨2017, 5, 22⟩ = none ∧
      fassungAb .p20 ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p16LitA ⟨2017, 5, 22⟩ = some .bgblI50_2012 ∧ fassungAb .p16LitA ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p16Abs2 ⟨2017, 5, 22⟩ = none ∧ fassungAb .p16Abs2 ⟨2017, 5, 23⟩ = some .bgblI63_2017 := by decide

/-- § 16: Abs 4 (BGBl. I Nr. 50/2012) trifft nur lit a und b, Abs 6 (BGBl. I Nr. 63/2017) alle Teile; vor dem 1. 9. 2012 und für lit c und
    Abs 2 vor dem 23. 5. 2017 nennt § 21 keine Fassung. -/
theorem fassung_paragraph16 :
    fassungAb .p16LitA ⟨2012, 8, 31⟩ = none ∧ fassungAb .p16LitA ⟨2012, 9, 1⟩ = some .bgblI50_2012 ∧
      fassungAb .p16LitB ⟨2012, 8, 31⟩ = none ∧ fassungAb .p16LitB ⟨2012, 9, 1⟩ = some .bgblI50_2012 ∧
      fassungAb .p16LitB ⟨2017, 5, 22⟩ = some .bgblI50_2012 ∧ fassungAb .p16LitB ⟨2017, 5, 23⟩ = some .bgblI63_2017 ∧
      fassungAb .p16LitC ⟨2012, 9, 1⟩ = none ∧ fassungAb .p16LitC ⟨2017, 5, 22⟩ = none ∧
      fassungAb .p16LitC ⟨2017, 5, 23⟩ = some .bgblI63_2017 := by decide

/-- Das Inkrafttretensdatum, das das RIS im Kopf des Dokuments der Bestimmung zeigt (Dokumente der §§ 2, 6, 7a, 9, 9a, 13, 16, 18, 19, 19a, 20;
    bei § 2, § 13 und § 16 das Datum des ganzen Dokuments). -/
def risDatum : List (Bestimmung × Datum) :=
  [(.p2Abs1, ⟨2017, 5, 23⟩), (.p6, ⟨2017, 5, 23⟩), (.p7a, ⟨2017, 5, 23⟩), (.p9, ⟨2002, 9, 1⟩), (.p9a, ⟨2002, 9, 1⟩),
   (.p13Abs1, ⟨2017, 5, 23⟩), (.p16Abs2, ⟨2017, 5, 23⟩), (.p18, ⟨2014, 1, 1⟩), (.p19, ⟨2012, 9, 1⟩), (.p19a, ⟨2014, 1, 1⟩),
   (.p20, ⟨2017, 5, 23⟩)]

/-- Gegenprobe: Die geprüften Bestimmungen sind genau diese elf (je eine je Dokument, bei § 2 und § 13 der von Abs 6 genannte Teil, bei § 16 Abs 2). -/
theorem risDatum_bestimmungen :
    risDatum.map Prod.fst =
      [.p2Abs1, .p6, .p7a, .p9, .p9a, .p13Abs1, .p16Abs2, .p18, .p19, .p19a, .p20] := by decide

/-- Befund: Zum Stichtag der Fassung (16. 12. 2026) ist für jede dieser Bestimmungen der Beginn der letzten in § 21 genannten Fassung genau das
    Datum, das das RIS im Dokument zeigt; die Novelle liegt nie nach dem Stichtag. -/
theorem risDatum_stimmt :
    risDatum.all (fun p => ((fassungAb p.1 ⟨2026, 12, 16⟩).map Novelle.inkrafttreten) == some p.2) = true := by decide

end AustrianLawLean.VersG.Inkrafttreten
