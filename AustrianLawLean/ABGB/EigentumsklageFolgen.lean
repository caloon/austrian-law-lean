import AustrianLawLean.ABGB.EigentumsklageBeweis

/-!
# Folgen von Leugnen, Vorgeben und Aufgeben des Besitzes im Eigentumsprozess (§§ 376, 377, 378, 379 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 376 (`NOR12018104`), § 377 (`NOR12018105`), § 378 (`NOR12018106`) und § 379 (`NOR12018107`), alle unverändert seit 1. Jänner 1812. Beweis und Macht (§ 369) stehen in `ABGB.EigentumsklageBeweis`, die Klage aus dem vermuteten Eigentum (§§ 372 bis 375) in `ABGB.EigentumsklageTitel`.

Zitate:
* **§ 376 ABGB:** „Wer den Besitz einer Sache vor Gericht läugnet, und dessen überwiesen wird, muß dem Kläger deßwegen allein schon den Besitz abtreten; doch behält er das Recht, in der Folge seine Eigenthumsklage anzustellen.“
* **§ 377 ABGB:** „Wer eine Sache, die er nicht besitzt, zu besitzen vorgibt, und den Kläger dadurch irre führt, haftet für allen daraus entstehenden Schaden.“
* **§ 378 ABGB:** „Wer eine Sache im Besitze hatte, und nach zugestellter Klage fahren ließ, muß sie dem Kläger, wenn dieser sich nicht an den wirklichen Inhaber halten will, auf seine Kosten zurück verschaffen, oder den außerordentlichen Werth derselben ersetzen.“
* **§ 379 ABGB:** „Was sowohl der redliche als unredliche Besitzer dem Eigenthümer in Ansehung des entgangenen Nutzens, oder des erlittenen Schadens zu ersetzen habe, ist in dem vorigen Hauptstücke bestimmt worden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 376 (1 Treffer, gelesen), § 377 (0 Treffer), § 378 (2 Treffer, beide gelesen), § 379 (0 Treffer). Nicht abgefragt: VwGH und VfGH.
* **§ 376, OGH RS0012091** (`ECLI:AT:OGH0002:1960:RS0012091`, 6 Ob 399/60): »Leugnen des Besitzes im technischen Sinn unter Geständnis der Innehabung genügt für die Anwendung dieser Gesetzesstelle. Dabei kommt es auf das Prozeßvorbringen an, nicht auf die Aussage als Partei.« Das trägt `besitzAbtreten376` (das Geständnis der Innehabung ist unerheblich: `innehabung_unerheblich`).
* **§ 378, OGH RS0127215** (`ECLI:AT:OGH0002:2011:RS0127215`, zuletzt 5 Ob 204/18p) und **RS0010949** (`ECLI:AT:OGH0002:1953:RS0010949`, zuletzt 2014): Das RIS führt beide auch zu § 378. RS0127215 (»Auch die Dereliktion von schlichtem Miteigentumsanteilen ist - so wie von Wohnungseigentum (5 Ob 197/02k) – unzulässig.«) betrifft die Preisgabe (siehe `ABGB.Zueignung`), RS0010949 die Verurteilung zur Einräumung einer bücherlichen Servitut nach einer Übertragung nach Klagszustellung (»Eine nach der Klagszustellung erfolgte grundbücherliche Übertragung steht der Verurteilung auf Einräumung einer bücherlichen Servitut gegen die Veräußerer nicht entgegen.«). Beide sind nicht modelliert.
* **§§ 377 und 379:** keine Rechtssätze im RIS (Abfrage ergab 0 Treffer).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 376 „läugnet, und dessen überwiesen wird“: Der Wortlaut sagt nicht, in welcher Form das Leugnen erfolgen muss; nach RS0012091 zählt das Prozessvorbringen, nicht die Aussage als Partei, und es genügt das Leugnen des Besitzes im technischen Sinn bei Geständnis der Innehabung. Das Modell führt beides als Tatsache der Eingabe (`besitzAbtreten376`).
* § 376 „den Besitz abtreten“: Ob der Kläger damit den Besitz oder nur die Innehabung erhält, sagt der Wortlaut nicht; das Modell führt nur, dass der Besitz abzutreten ist (`Folge376`).
* § 377 „vorgibt“ und „irre führt“: Ob ein Verschulden oder Vorsatz nötig ist, sagt der Wortlaut nicht; er nennt als Voraussetzungen nur das Vorgeben des Besitzes, das Irreführen des Klägers und den daraus entstehenden Schaden. Das Modell verlangt die drei Tatsachen und keine Wertung (`ersatz377`).
* § 378 „nach zugestellter Klage“: Ob die Aufgabe am Tag der Zustellung schon „nach“ ihr liegt, sagt der Wortlaut nicht; das Modell zählt Zeitpunkte und verlangt, dass die Aufgabe strikt später als die Zustellung liegt (`anspruch378`, `gleicher_zeitpunkt_kein_anspruch`).
* § 378 „zurück verschaffen, oder den außerordentlichen Werth derselben ersetzen“: Wer zwischen Rückverschaffung und Wertersatz wählt, sagt der Wortlaut nicht; das Modell führt beide als gemeinsamen Ausgang (`Anspruch378.rueckverschaffenOderWert`).
* § 379 verweist auf „dem vorigen Hauptstücke“, das den Besitz regelt; dieser Verweis wird nur zitiert.

## Befunde

* **§ 376: Wer den Besitz vor Gericht leugnet und dessen überwiesen wird, muss dem Kläger allein deshalb den Besitz abtreten; das Recht zur späteren Eigentumsklage bleibt unberührt (`besitzAbtreten376`, `folge376`, `besitz_abtreten_gdw`, `eigentumsklage_bleibt`, `innehabung_unerheblich`).**
* **§ 377: Wer vorgibt, eine Sache zu besitzen, die er nicht besitzt, und den Kläger dadurch irreführt, haftet für den ganzen daraus entstehenden Schaden (`ersatz377`, `ersatz_gdw`, `voller_schaden`, `ohne_irrefuehrung_kein_ersatz`).**
* **§ 378: Wer den Besitz nach zugestellter Klage aufgibt, schuldet dem Kläger Rückverschaffung oder Wertersatz, wenn der Kläger sich nicht an den Inhaber hält (`anspruch378`, `anspruch378_gdw`, `gleicher_zeitpunkt_kein_anspruch`, `haelt_sich_an_inhaber_kein_anspruch`).**
* **§§ 369 und 378: Wer den Besitz erst nach der Klagszustellung aufgibt, entgeht der Eigentumsklage nicht schon deshalb, denn die Macht zur Zeit der Zustellung genügt (`aufgabe_entgeht_klage_nicht`).**

**Annahmen:** (1) Alle Voraussetzungen sind Tatsachen der Eingabe; Wertungen kommen in diesen Bestimmungen nicht vor. (2) Zeitpunkte sind natürliche Zahlen (etwa Tageszahlen); die Datumsarithmetik ist hier nicht nötig. (3) Der Ersatz nach § 377 ist der Schaden in Cent als Parameter; seine Höhe im Einzelfall ist nicht modelliert.

## Nicht modelliert

* Der „außerordentliche Werth“ (§ 378, siehe § 305), die Kosten der Rückverschaffung, die Haftung des Besitzers für Nutzen und Schaden (§ 379 verweist auf §§ 326 ff), die Auskunftspflicht und das Verfahrensrecht, die Dereliktion von Miteigentumsanteilen (RS0127215) und die Einräumung bücherlicher Rechte nach Übertragung (RS0010949).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 376 bis 379 ABGB (Leugnen, Vorgeben, Aufgeben des Besitzes im Eigentumsprozess), OGH RS0012091 | `besitz_abtreten_gdw`, `voller_schaden`, `ersatz_gdw`, `anspruch378_gdw`, `gleicher_zeitpunkt_kein_anspruch`, `aufgabe_entgeht_klage_nicht`

namespace AustrianLawLean.ABGB.EigentumsklageFolgen

open AustrianLawLean.ABGB.EigentumsklageBeweis

/-! ## § 376: Leugnen des Besitzes -/

/-- Die Folge des § 376: ob der Besitz abzutreten ist, und dass das Recht zur späteren Eigentumsklage unberührt bleibt. -/
structure Folge376 where
  /-- Der Leugnende muss dem Kläger den Besitz abtreten. -/
  besitzAbtreten : Bool
  /-- Das Recht des Leugnenden, in der Folge seine Eigentumsklage anzustellen, bleibt unberührt („doch behält er das Recht“). -/
  eigentumsklageUnberuehrt : Bool
  deriving DecidableEq, Repr

/-- § 376 mit RS0012091: Wer den Besitz vor Gericht leugnet (`leugnetBesitz`, im Prozessvorbringen) und dessen überwiesen wird (`ueberwiesen`), muss den Besitz abtreten. Ein Geständnis der Innehabung (`innehabungGestanden`) ändert
    nichts. -/
def besitzAbtreten376 (leugnetBesitz _innehabungGestanden ueberwiesen : Bool) : Bool :=
  leugnetBesitz && ueberwiesen

/-- § 376: Die Folge des Leugnens. -/
def folge376 (leugnetBesitz innehabungGestanden ueberwiesen : Bool) : Folge376 :=
  { besitzAbtreten := besitzAbtreten376 leugnetBesitz innehabungGestanden ueberwiesen, eigentumsklageUnberuehrt := true }

/-- **Befund (§ 376 „läugnet, und dessen überwiesen wird“):** Der Besitz ist abzutreten genau dann, wenn er geleugnet und der Leugnende dessen überwiesen wird. -/
theorem besitz_abtreten_gdw (l g u : Bool) : besitzAbtreten376 l g u = true ↔ (l = true ∧ u = true) := by
  cases l <;> cases g <;> cases u <;> decide

/-- **Befund (RS0012091):** Ob die Innehabung gestanden wird, ändert die Folge nicht. -/
theorem innehabung_unerheblich (l u : Bool) : besitzAbtreten376 l true u = besitzAbtreten376 l false u := rfl

/-- **Befund (§ 376 „doch behält er das Recht“):** Das Recht zur späteren Eigentumsklage bleibt in jedem Fall unberührt, auch wenn der Besitz abzutreten ist. -/
theorem eigentumsklage_bleibt (l g u : Bool) : (folge376 l g u).eigentumsklageUnberuehrt = true := rfl

/-! ## § 377: Vorgeben des Besitzes -/

/-- § 377: Der Ersatz in Cent, wenn jemand eine Sache zu besitzen vorgibt, die er nicht besitzt (`besitztNicht`, `gibtBesitzVor`), und den Kläger dadurch irreführt (`fuehrtIrre`): der ganze daraus entstehende Schaden
    (`schaden`), sonst nichts aus dieser Bestimmung. -/
def ersatz377 (besitztNicht gibtBesitzVor fuehrtIrre : Bool) (schaden : Nat) : Nat :=
  if besitztNicht && gibtBesitzVor && fuehrtIrre then schaden else 0

/-- **Befund (§ 377 „für allen daraus entstehenden Schaden“):** Sind die drei Voraussetzungen erfüllt, ist der ganze Schaden zu ersetzen, nicht weniger und nicht mehr. -/
theorem voller_schaden (s : Nat) : ersatz377 true true true s = s := rfl

/-- **Befund (§ 377 „und den Kläger dadurch irre führt“):** Ohne Irreführung besteht aus dieser Bestimmung kein Ersatz, wie hoch der Schaden auch ist. -/
theorem ohne_irrefuehrung_kein_ersatz (a b : Bool) (s : Nat) : ersatz377 a b false s = 0 := by
  cases a <;> cases b <;> rfl

/-- **Befund (§ 377):** Bei einem Schaden über null ist der Ersatz der ganze Schaden genau dann, wenn alle drei Voraussetzungen erfüllt sind; er übersteigt den Schaden nie. -/
theorem ersatz_gdw (a b c : Bool) (s : Nat) (hs : 0 < s) :
    (ersatz377 a b c s = s ↔ (a = true ∧ b = true ∧ c = true)) ∧ ersatz377 a b c s ≤ s := by
  cases a <;> cases b <;> cases c <;> simp [ersatz377] <;> omega

/-! ## § 378: Aufgeben des Besitzes nach zugestellter Klage -/

/-- Der Anspruch des Klägers nach § 378. -/
inductive Anspruch378 where
  /-- Kein Anspruch aus § 378: Der Besitz wurde nicht nach zugestellter Klage aufgegeben. -/
  | keiner
  /-- Der Kläger hält sich an den wirklichen Inhaber; ein Anspruch aus § 378 besteht nicht. -/
  | anInhaberVerwiesen
  /-- Der Besitzer muss die Sache auf seine Kosten zurückverschaffen oder den außerordentlichen Wert ersetzen. -/
  | rueckverschaffenOderWert
  deriving DecidableEq, Repr

/-- § 378: Wer die Sache im Besitz hatte (`hatteBesitz`) und nach zugestellter Klage (`zustellung` liegt vor `aufgabe`, jeweils ein Zeitpunkt) fahren ließ, muss sie zurückverschaffen oder den außerordentlichen Wert
    ersetzen, wenn der Kläger sich nicht an den wirklichen Inhaber halten will (`klaegerHaeltSichAnInhaber`). -/
def anspruch378 (hatteBesitz : Bool) (zustellung aufgabe : Nat) (klaegerHaeltSichAnInhaber : Bool) : Anspruch378 :=
  if hatteBesitz && decide (zustellung < aufgabe) then
    (if klaegerHaeltSichAnInhaber then .anInhaberVerwiesen else .rueckverschaffenOderWert)
  else .keiner

/-- **Befund (§ 378):** Der Anspruch steht genau dann fest, wenn der Besitzer Besitz hatte, ihn nach der Zustellung aufgab und der Kläger sich nicht an den Inhaber hält. -/
theorem anspruch378_gdw (b : Bool) (z a : Nat) (h : Bool) :
    anspruch378 b z a h = .rueckverschaffenOderWert ↔ (b = true ∧ z < a ∧ h = false) := by
  cases b <;> cases h <;> by_cases hz : z < a <;> simp [anspruch378, hz]

/-- **Befund (§ 378 „nach zugestellter Klage“, Grenzfall):** Fällt die Aufgabe auf den Zeitpunkt der Zustellung, liegt sie nicht „nach“ ihr; liegt sie einen Zeitpunkt später, besteht der Anspruch. -/
theorem gleicher_zeitpunkt_kein_anspruch (z : Nat) :
    anspruch378 true z z false = .keiner ∧ anspruch378 true z (z + 1) false = .rueckverschaffenOderWert := by
  simp [anspruch378]

/-- **Befund (§ 378 „wenn dieser sich nicht an den wirklichen Inhaber halten will“):** Hält sich der Kläger an den Inhaber, besteht kein Anspruch auf Rückverschaffung oder Wertersatz. -/
theorem haelt_sich_an_inhaber_kein_anspruch (z a : Nat) (h : z < a) :
    anspruch378 true z a true = .anInhaberVerwiesen := by
  simp [anspruch378, h]

/-- **Befund (§§ 369, 378):** Wer die Sache bei Klagszustellung noch hatte und danach aufgab, ist nach § 369 (Macht zu einem der beiden Zeitpunkte, RS0010862) weiterhin Beklagter der Eigentumsklage; § 378 gibt dem Kläger
    zusätzlich den Anspruch auf Rückverschaffung oder Wertersatz. -/
theorem aufgabe_entgeht_klage_nicht (z a : Nat) (h : z < a) :
    inMacht369 .gewahrsame .keine = true ∧ anspruch378 true z a false = .rueckverschaffenOderWert := by
  simp [inMacht369, hatInne, anspruch378, h]

/-- **Beispiele (§§ 376 bis 378):** Der Beklagte leugnet den Besitz und wird überwiesen: Besitz abtreten, Eigentumsklage bleibt; er leugnet und wird nicht überwiesen: nichts; wer nicht besitzt und vorgibt zu besitzen und den Kläger irreführt,
    zahlt 500 Euro Schaden; wer den Besitz nach der Zustellung aufgibt, schuldet Rückverschaffung oder Wert. -/
theorem beispiele_376_378 :
    folge376 true false true = ⟨true, true⟩ ∧ folge376 true false false = ⟨false, true⟩ ∧ folge376 false true true = ⟨false, true⟩ ∧
    ersatz377 true true true 50000 = 50000 ∧ ersatz377 true false true 50000 = 0 ∧
    anspruch378 true 10 12 false = .rueckverschaffenOderWert ∧ anspruch378 false 10 12 false = .keiner := by
  decide

end AustrianLawLean.ABGB.EigentumsklageFolgen
