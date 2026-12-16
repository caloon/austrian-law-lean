import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.ABGB.Uebergang1983

/-!
# Übergangsrecht zum Kindschaftsrechts-Änderungsgesetz 2001: Obsorge der Vormünder und Sachwalter, Anerkenntnisse, Verlängerung der Minderjährigkeit (BGBl. I Nr. 135/2000 Art. XVIII §§ 2, 3, 4, 9)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), vier Dokumente „Art. 18 § 2“, „Art. 18 § 3“, „Art. 18 § 4“ und „Art. 18 § 9“ des Änderungsgesetzes BGBl. I Nr. 135/2000 (`NOR40013555`, `NOR40013556`, `NOR40013557`, `NOR40013558`). Das Inkrafttreten (1. Juli 2001) steht in keinem dieser Dokumente; der Tag stammt aus dem RIS-Metadatum und ist hier Eingabe. Die gleichnamigen Dokumente „Art. 18 § 3“ und „Art. 18 § 4“ des Änderungsgesetzes BGBl. I Nr. 75/2009 stehen in `UebergangAnknuepfung`; das Dokument „Art. 18 § 1“ von 2009 ebenso. Der Inhalt der Paragraphen 146c, 154b, 163e, 212, 273 steht nicht in diesem Modul.

Zitate:
* **Art. 18 § 2 (BGBl. I Nr. 135/2000):** „(Anm.: Art. XVIII) Mit dem Inkrafttreten dieses Bundesgesetzes sind Personen, die kraft Gesetzes oder kraft gerichtlicher Verfügung zu Vormündern oder Sachwaltern für Minderjährige bestellt sind, im Umfang ihrer Bestellung mit der Obsorge betraut. Die Bestellung eines Sachwalters für eine minderjährige Person nach § 273 ABGB hat, soweit der Wirkungsbereich des Sachwalters reicht, die Wirkungen eines Ausspruchs nach § 154b ABGB. Der Sachwalter ist kraft Gesetzes enthoben. Der Jugendwohlfahrtsträger als Sachwalter nach § 212 Abs. 2 und 3 ABGB in der geltenden Fassung wird neben dem sonstigen gesetzlichen Vertreter Vertreter des Kindes nach § 212 Abs. 2 und 3 in der Fassung dieses Bundesgesetzes.“
* **Art. 18 § 3 (BGBl. I Nr. 135/2000):** „(Anm.: Art. XVIII) (1) § 163e Abs. 1 ABGB gilt auch für Anerkenntnisse, die vor dem Inkrafttreten dieses Bundesgesetzes dem Standesbeamten zugekommen sind. (2) § 163e Abs. 2 bis 4 ABGB gelten nur für Anerkenntnisse, die nach dem Inkrafttreten dieses Bundesgesetzes dem Standesbeamten zugekommen sind.“
* **Art. 18 § 4 (BGBl. I Nr. 135/2000):** „(Anm.: Art. XVIII) Rechtskräftige Entscheidungen über die Verlängerung der Minderjährigkeit bleiben unberührt. Die Voraussetzungen und das Verfahren für die Verlängerung der Minderjährigkeit bestimmen sich nach dem bisher geltenden Recht, wenn das Verfahren vor Inkrafttreten dieses Bundesgesetzes eingeleitet wurde.“
* **Art. 18 § 9 (BGBl. I Nr. 135/2000):** „(Anm.: Art. XVIII) Von § 146c ABGB abweichende Regelungen über die Handlungsfähigkeit minderjähriger Kinder in besonderen Vorschriften bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. …"` für alle Dokumente des Pakets (35), jeweils 0 Treffer (das RIS führt die Schlussbestimmungen der Änderungsgesetze nicht als Norm des ABGB-Paragraphen). Stichproben mit Suchworten: siehe `UebergangAnknuepfung`; keine betrifft die Überleitung von 2001; nichts übernommen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 2 Satz 1 betraut „Vormündern oder Sachwaltern für Minderjährige“ im Umfang ihrer Bestellung mit der Obsorge; Satz 3 sagt, „der Sachwalter“ sei „kraft Gesetzes enthoben“. Bezieht sich Satz 3 auf den Sachwalter nach § 273 aus Satz 2 (so liest es das Modell), widerspricht er Satz 1 nicht; bezieht er sich auf alle Sachwalter für Minderjährige, wären sie zugleich betraut und enthoben. Das Modell rechnet die Sätze getrennt (`satz1_satz3_beide_fuer_sachwalter`).
* § 2 Satz 1 erfasst Sachwalter für Minderjährige ohne Ausnahme; Satz 4 regelt den Jugendwohlfahrtsträger als Sachwalter gesondert. Ob Satz 4 Satz 1 für ihn ausschließt oder beide gelten, sagt der Wortlaut nicht; das Modell liest nach dem Wortlaut von Satz 1 (er ist mitbetraut) und rechnet Satz 4 zusätzlich (`satz1_vormund_betraut`, `satz4_jugendwohlfahrtstraeger_vertreter`).
* § 2 Satz 2 spricht von der Bestellung „soweit der Wirkungsbereich des Sachwalters reicht“; wie weit er reicht, sagt der Wortlaut nicht, das Modell nimmt es als Eingabe.
* § 3 Abs 1 und Abs 2 sprechen vom „Inkrafttreten“. Für das Zukommen am Tag des Inkrafttretens selbst sagt keiner der beiden Absätze etwas; das Modell gibt dort `.ungeregelt`.
* § 4 Satz 1 sagt nicht, zu welchem Zeitpunkt die Entscheidung rechtskräftig sein muss; das Modell nimmt den Tag der Rechtskraft vor dem Inkrafttreten an. § 4 Satz 2 spricht von Einleiten „vor Inkrafttreten“; ob ein Antrag oder ein Einschreiten von Amts wegen gemeint ist, sagt der Wortlaut nicht (das Modell nimmt den Tag als Eingabe).
* § 9 spricht von „besonderen Vorschriften“; ob Bundes- oder Landesrecht gemeint ist, sagt der Wortlaut nicht (Eingabe der Funktion `besondereVorschrift`).

## Befunde

* **Obsorge der Vormünder und Sachwalter (§ 2; `satz1_vormund_betraut`, `satz1_satz3_beide_fuer_sachwalter`, `satz2_wirkung_wie_154b`, `satz4_jugendwohlfahrtstraeger_vertreter`):** Mit dem Inkrafttreten sind Vormünder und Sachwalter für Minderjährige im Umfang der Bestellung mit der Obsorge betraut; die Bestellung eines Sachwalters hat im Wirkungsbereich die Wirkung eines Ausspruchs nach § 154b und der Sachwalter ist enthoben; der Jugendwohlfahrtsträger als Sachwalter wird neben dem sonstigen gesetzlichen Vertreter Vertreter.
* **Anerkenntnisse (§ 3; `anerkenntnis_abs1_grenze`, `anerkenntnis_abs2_grenze`, `anerkenntnis_abs1_abs2_stichtag`):** § 163e Abs 1 gilt auch für Anerkenntnisse, die vor dem Inkrafttreten dem Standesbeamten zugekommen sind; § 163e Abs 2 bis 4 gelten nur für spätere.
* **Verlängerung der Minderjährigkeit (§ 4; `verlaengerung_rechtskraeftig_grenze`, `verlaengerung_verfahren_grenze`):** Rechtskräftige Entscheidungen bleiben unberührt; Voraussetzungen und Verfahren richten sich nach bisherigem Recht, wenn das Verfahren vor dem Inkrafttreten eingeleitet wurde.
* **Besondere Vorschriften (§ 9; `besondere_vorschrift_unberuehrt`):** Von § 146c abweichende Regelungen über die Handlungsfähigkeit minderjähriger Kinder in besonderen Vorschriften bleiben unberührt.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. „Vor dem Inkrafttreten“ heißt streng früher, „nach dem Inkrafttreten“ streng später als der Inkrafttretenstag (1. Juli 2001); der Tag selbst gehört zu keinem der beiden Fälle (Wortlautfrage, siehe oben). Das Ergebnis `none` heißt: Die Bestimmung ordnet nichts an.

## Nicht modelliert

* Alle vier Dokumente sind modelliert. Nicht modelliert sind die Inhalte der in Bezug genommenen Paragraphen (§§ 146c, 154b, 163e, 212, 273) in der alten und der neuen Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften zum Kindschaftsrechts-Änderungsgesetz 2001 (BGBl. I Nr. 135/2000 Art. XVIII §§ 2, 3, 4, 9: Obsorge, Anerkenntnisse, Verlängerung der Minderjährigkeit) | `satz1_vormund_betraut`, `satz1_satz3_beide_fuer_sachwalter`, `satz2_wirkung_wie_154b`, `satz4_jugendwohlfahrtstraeger_vertreter`, `anerkenntnis_abs1_grenze`, `anerkenntnis_abs2_grenze`

namespace AustrianLawLean.ABGB.UebergangObsorge2001

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung nach vor)
open AustrianLawLean.ABGB.Uebergang1983 (bisherigVor)

/-- Inkrafttreten von BGBl. I Nr. 135/2000: 1. Juli 2001 (RIS-Metadatum). -/
def inkraft2001 : Datum := ⟨2001, 7, 1⟩

/-- Wer nach § 2 betroffen ist. -/
inductive Amt where
  /-- Vormund (kraft Gesetzes oder kraft gerichtlicher Verfügung bestellt). -/
  | vormund
  /-- Sachwalter für eine minderjährige Person nach § 273 ABGB (alte Fassung). -/
  | sachwalterFuerMinderjaehrige
  /-- Der Jugendwohlfahrtsträger als Sachwalter nach § 212 Abs 2 und 3 (alte Fassung). -/
  | jugendwohlfahrtstraeger
  deriving DecidableEq, Repr

/-- Was § 2 anordnet. -/
inductive Folge where
  /-- Im Umfang der Bestellung mit der Obsorge betraut. -/
  | mitObsorgeBetraut
  /-- Die Bestellung hat die Wirkungen eines Ausspruchs nach § 154b ABGB. -/
  | wirkungAusspruch154b
  /-- Kraft Gesetzes enthoben. -/
  | enthoben
  /-- Vertreter nach § 212 Abs 2 und 3 neu, neben dem sonstigen gesetzlichen Vertreter. -/
  | vertreterNebenGesetzlichemVertreter
  deriving DecidableEq, Repr

/-- Die Bestellung bestand schon vor dem Inkrafttreten (Annahme: am Inkrafttretenstag selbst nicht). -/
def bestandVorInkrafttreten (bestellt : Datum) : Bool := vor bestellt inkraft2001

/-- BGBl. I Nr. 135/2000 Art. XVIII § 2 Satz 1:
    @key art18p2/t1/satz1
    Mit dem Inkrafttreten sind Personen, die kraft Gesetzes oder kraft gerichtlicher Verfügung zu Vormündern oder Sachwaltern für Minderjährige bestellt sind, im Umfang ihrer Bestellung mit der Obsorge betraut. Der Wortlaut nimmt den Jugendwohlfahrtsträger als Sachwalter nicht aus; das Modell rechnet ihn mit (`some`); dass Satz 4 für ihn zusätzlich etwas Eigenes anordnet, ändert das nicht (Wortlautfrage, siehe die Spannungen im Kopf). -/
def satz1 (amt : Amt) (bestellt : Datum) : Option Folge :=
  if bestandVorInkrafttreten bestellt then
    (match amt with
      | .vormund => some .mitObsorgeBetraut
      | .sachwalterFuerMinderjaehrige => some .mitObsorgeBetraut
      | .jugendwohlfahrtstraeger => some .mitObsorgeBetraut)
  else none

/-- BGBl. I Nr. 135/2000 Art. XVIII § 2 Satz 2:
    @key art18p2/t1/satz2
    Die Bestellung eines Sachwalters für eine minderjährige Person nach § 273 hat, soweit der Wirkungsbereich des Sachwalters reicht (Eingabe `imWirkungsbereich`), die Wirkungen eines Ausspruchs nach § 154b. -/
def satz2 (amt : Amt) (bestellt : Datum) (imWirkungsbereich : Bool) : Option Folge :=
  if bestandVorInkrafttreten bestellt && imWirkungsbereich then
    (match amt with
      | .sachwalterFuerMinderjaehrige => some .wirkungAusspruch154b
      | _ => none)
  else none

/-- BGBl. I Nr. 135/2000 Art. XVIII § 2 Satz 3:
    @key art18p2/t1/satz3
    Der Sachwalter ist kraft Gesetzes enthoben (Lesart: der Sachwalter nach § 273 aus Satz 2). -/
def satz3 (amt : Amt) (bestellt : Datum) : Option Folge :=
  if bestandVorInkrafttreten bestellt then
    (match amt with
      | .sachwalterFuerMinderjaehrige => some .enthoben
      | _ => none)
  else none

/-- BGBl. I Nr. 135/2000 Art. XVIII § 2 Satz 4:
    @key art18p2/t1/satz4
    Der Jugendwohlfahrtsträger als Sachwalter nach § 212 Abs 2 und 3 (alte Fassung) wird neben dem sonstigen gesetzlichen Vertreter Vertreter des Kindes nach § 212 Abs 2 und 3 in der neuen Fassung. -/
def satz4 (amt : Amt) (bestellt : Datum) : Option Folge :=
  if bestandVorInkrafttreten bestellt then
    (match amt with
      | .jugendwohlfahrtstraeger => some .vertreterNebenGesetzlichemVertreter
      | _ => none)
  else none

/-- BGBl. I Nr. 135/2000 Art. XVIII § 3 Abs 1:
    @key art18p3@NOR40013556/abs1
    § 163e Abs 1 gilt auch für Anerkenntnisse, die vor dem Inkrafttreten dem Standesbeamten zugekommen sind (`.neu`); für spätere sagt Abs 1 nichts (`.ungeregelt`). -/
def anerkenntnisAbs1 (zugekommen : Datum) : Anwendung :=
  if vor zugekommen inkraft2001 then .neu else .ungeregelt

/-- BGBl. I Nr. 135/2000 Art. XVIII § 3 Abs 2:
    @key art18p3@NOR40013556/abs2
    § 163e Abs 2 bis 4 gelten nur für Anerkenntnisse, die nach dem Inkrafttreten dem Standesbeamten zugekommen sind: für diese `.neu`, für vorher zugekommene gelten sie nicht (`.neuGiltNicht`); für den Tag des Inkrafttretens selbst sagt Abs 2 nichts (`.ungeregelt`). -/
def anerkenntnisAbs2bis4 (zugekommen : Datum) : Anwendung :=
  if nach inkraft2001 zugekommen then .neu
  else if vor zugekommen inkraft2001 then .neuGiltNicht
  else .ungeregelt

/-- BGBl. I Nr. 135/2000 Art. XVIII § 4 Satz 1:
    @key art18p4@NOR40013557/t1/satz1
    Rechtskräftige Entscheidungen über die Verlängerung der Minderjährigkeit bleiben unberührt; Eingabe ist der Tag der Rechtskraft, `none` ist: nicht rechtskräftig. Für später rechtskräftig gewordene sagt Satz 1 nichts (`.ungeregelt`). -/
def verlaengerungRechtskraeftig (rechtskraeftigAm : Option Datum) : Anwendung :=
  match rechtskraeftigAm with
  | some d => if vor d inkraft2001 then .bleibtUnberuehrt else .ungeregelt
  | none => .ungeregelt

/-- BGBl. I Nr. 135/2000 Art. XVIII § 4 Satz 2:
    @key art18p4@NOR40013557/t1/satz2
    Die Voraussetzungen und das Verfahren für die Verlängerung der Minderjährigkeit bestimmen sich nach dem bisher geltenden Recht, wenn das Verfahren vor Inkrafttreten eingeleitet wurde. -/
def verlaengerungVerfahren (eingeleitet : Datum) : Anwendung := bisherigVor inkraft2001 eingeleitet

/-- BGBl. I Nr. 135/2000 Art. XVIII § 9:
    @key art18p9/t1
    Von § 146c abweichende Regelungen über die Handlungsfähigkeit minderjähriger Kinder in besonderen Vorschriften bleiben unberührt (`.bleibtUnberuehrt`); für andere Regelungen sagt § 9 nichts (`.ungeregelt`). -/
def besondereVorschrift (abweichendeBesondereVorschrift : Bool) : Anwendung :=
  if abweichendeBesondereVorschrift then .bleibtUnberuehrt else .ungeregelt

/-- **Befund (Stichtag):** Der Stichtag ist ein gültiger Kalendertag. -/
theorem stichtag_gueltig : inkraft2001.gueltig = true := by
  decide

/-- **Befund (§ 2 Satz 1):** Ein Vormund, vor dem 1. Juli 2001 bestellt, ist im Umfang der Bestellung mit der Obsorge betraut; wer erst am 1. Juli 2001 bestellt wird, wird von Satz 1 nicht erfasst. -/
theorem satz1_vormund_betraut :
    satz1 .vormund ⟨2001, 6, 30⟩ = some .mitObsorgeBetraut ∧ satz1 .vormund ⟨2001, 7, 1⟩ = none ∧
    satz1 .jugendwohlfahrtstraeger ⟨2001, 6, 30⟩ = some .mitObsorgeBetraut := by
  decide

/-- **Befund (§ 2 Satz 1 und 3, offene Wortlautfrage):** Für denselben Sachwalter für Minderjährige ordnen Satz 1 (betraut) und Satz 3 (enthoben) etwas an; der Wortlaut sagt nicht, wie beide zusammenpassen. -/
theorem satz1_satz3_beide_fuer_sachwalter (bestellt : Datum) (h : vor bestellt inkraft2001 = true) :
    satz1 .sachwalterFuerMinderjaehrige bestellt = some .mitObsorgeBetraut ∧
    satz3 .sachwalterFuerMinderjaehrige bestellt = some .enthoben := by
  simp [satz1, satz3, bestandVorInkrafttreten, h]

/-- **Befund (§ 2 Satz 2):** Im Wirkungsbereich hat die Bestellung eines Sachwalters die Wirkung des § 154b; außerhalb des Wirkungsbereichs und für andere Ämter sagt Satz 2 nichts. -/
theorem satz2_wirkung_wie_154b :
    satz2 .sachwalterFuerMinderjaehrige ⟨2000, 1, 1⟩ true = some .wirkungAusspruch154b ∧
    satz2 .sachwalterFuerMinderjaehrige ⟨2000, 1, 1⟩ false = none ∧
    satz2 .vormund ⟨2000, 1, 1⟩ true = none := by
  decide

/-- **Befund (§ 2 Satz 4):** Der Jugendwohlfahrtsträger wird Vertreter neben dem sonstigen gesetzlichen Vertreter; ein Vormund wird davon nicht erfasst. -/
theorem satz4_jugendwohlfahrtstraeger_vertreter :
    satz4 .jugendwohlfahrtstraeger ⟨2000, 1, 1⟩ = some .vertreterNebenGesetzlichemVertreter ∧
    satz4 .vormund ⟨2000, 1, 1⟩ = none := by
  decide

/-- **Befund (§ 3 Abs 1, Grenze):** Am 30. Juni 2001 zugekommene Anerkenntnisse unterliegen § 163e Abs 1; für spätere sagt Abs 1 nichts. -/
theorem anerkenntnis_abs1_grenze :
    anerkenntnisAbs1 ⟨2001, 6, 30⟩ = .neu ∧ anerkenntnisAbs1 ⟨2001, 7, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (§ 3 Abs 2, Grenze):** § 163e Abs 2 bis 4 gelten für am 2. Juli 2001 zugekommene Anerkenntnisse, nicht für am 30. Juni 2001 zugekommene; für den 1. Juli 2001 sagt Abs 2 nichts. -/
theorem anerkenntnis_abs2_grenze :
    anerkenntnisAbs2bis4 ⟨2001, 7, 2⟩ = .neu ∧ anerkenntnisAbs2bis4 ⟨2001, 6, 30⟩ = .neuGiltNicht ∧
    anerkenntnisAbs2bis4 ⟨2001, 7, 1⟩ = .ungeregelt := by
  decide

/-- Hilfssatz: Ist `a` streng vor `b`, so ist `b` nicht streng vor `a`. -/
theorem lt_asymm_datum (a b : Datum) (h : Datum.lt a b = true) : Datum.lt b a = false := by
  obtain ⟨j, m, t⟩ := a
  obtain ⟨j', m', t'⟩ := b
  simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne]
  omega

/-- **Befund (§ 3 Abs 1 und 2):** Für jedes vor dem Inkrafttreten zugekommene Anerkenntnis ordnet Abs 1 die Anwendung des § 163e Abs 1 an und Abs 2 schließt § 163e Abs 2 bis 4 aus; die beiden Absätze haben denselben Stichtag. -/
theorem anerkenntnis_abs1_abs2_stichtag (d : Datum) (h : vor d inkraft2001 = true) :
    anerkenntnisAbs1 d = .neu ∧ anerkenntnisAbs2bis4 d = .neuGiltNicht := by
  have h2 : nach inkraft2001 d = false := lt_asymm_datum d inkraft2001 h
  simp [anerkenntnisAbs1, anerkenntnisAbs2bis4, h, h2]

/-- **Befund (§ 4 Satz 1):** Am 30. Juni 2001 rechtskräftig gewordene Entscheidungen bleiben unberührt; eine nicht rechtskräftige oder erst später rechtskräftige wird von Satz 1 nicht erfasst. -/
theorem verlaengerung_rechtskraeftig_grenze :
    verlaengerungRechtskraeftig (some ⟨2001, 6, 30⟩) = .bleibtUnberuehrt ∧
    verlaengerungRechtskraeftig (some ⟨2001, 7, 1⟩) = .ungeregelt ∧ verlaengerungRechtskraeftig none = .ungeregelt := by
  decide

/-- **Befund (§ 4 Satz 2):** Ein am 30. Juni 2001 eingeleitetes Verfahren folgt dem bisherigen Recht; ein vom 1. Juli 2001 nicht aufgrund dieser Bestimmung. -/
theorem verlaengerung_verfahren_grenze :
    verlaengerungVerfahren ⟨2001, 6, 30⟩ = .bisherig ∧ verlaengerungVerfahren ⟨2001, 7, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (§ 9):** Eine abweichende besondere Vorschrift bleibt unberührt; für andere Regelungen sagt § 9 nichts. -/
theorem besondere_vorschrift_unberuehrt :
    besondereVorschrift true = .bleibtUnberuehrt ∧ besondereVorschrift false = .ungeregelt := by
  decide

end AustrianLawLean.ABGB.UebergangObsorge2001
