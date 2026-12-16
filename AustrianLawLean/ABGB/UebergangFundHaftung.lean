import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.UebergangAnknuepfung

/-!
# Übergangsrecht für Fund und Schadensereignisse: Stichtage in den Änderungsgesetzen von 1989, 1997, 2001 und 2002

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Schluss- und Übergangsbestimmungen von vier Änderungsgesetzen (im RIS als „Art. …“ beim ABGB geführt): BGBl. Nr. 343/1989 Art. 41 (`NOR12160116`), BGBl. I Nr. 140/1997 Art. 32 (`NOR12160349`), BGBl. I Nr. 98/2001 Art. 96 (`NOR40021286`) und BGBl. I Nr. 104/2002 Art. 5 (`NOR40032805`). Die Fassung der §§ 389 bis 397 selbst steht in `Fund`, die des § 970a in `Gastaufnahme`; die Übergangsbestimmungen der anderen Änderungsgesetze stehen in `UebergangAnknuepfung` (dessen Ausgänge dieses Modul verwendet).

Zitate:
* **Art. 41 (BGBl. Nr. 343/1989):** „1. Dieses Bundesgesetz tritt mit dem 1. August 1989 in Kraft; dies soweit im folgenden nichts anderes bestimmt wird. 2. Der Art. I Z 1 bis 3 (§§ 389, 390 und 391 ABGB) gilt für Sachen, die nach dem 31. Juli 1989 gefunden worden sind. 3. Die Art. I Z 4 (§ 970a ABGB), IV (ReichshaftpflichtG), XVII (Gastwirtehaftung), XIX (LuftverkehrsG), XXVI (EKHG) und XXXIII (RohrleitungsG) sind auf Schadensereignisse anzuwenden, die sich nach dem 31. Juli 1989 ereignet haben. aufgehoben.“
* **Art. 32 (BGBl. I Nr. 140/1997):** „1. (Anm.: Inkrafttretensbestimmung) 2. (Anm.: Außerkrafttretensbestimmung) 3. Der Art. I Z 1 bis 3 (§§ 389, 390 und 391 ABGB) gilt für Sachen, die nach dem 31. Dezember 1997 gefunden worden sind. 4. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 5. Die Art. I Z 4 (§ 970a ABGB), IV (Reichshaftpflichtgesetz), X (Bundesgesetz über die Haftung der Gastwirte und anderer Unternehmer), XIV (EKHG), XVI (Atomhaftpflichtgesetz) und XX (Rohrleitungsgesetz) sind auf Schadensereignisse anzuwenden, die sich nach dem 30. Juni 1998 ereignet haben. 6. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 7. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 8. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 9. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 10. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 11. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 12. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 13. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 14. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 15. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 16. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 17. (Anm.: ÜR zu anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 18. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 19. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997) 20. (Anm.: ÜR zu einem anderen Artikel der Sammelnovelle BGBl. I Nr. 140/1997)“
* **Art. 96 (BGBl. I Nr. 98/2001):** „1. Die Bestimmungen dieses Abschnitts treten – soweit im Folgenden nichts anderes bestimmt ist – mit 1. Jänner 2002 in Kraft. 2. Der Art. 35 Z 4 bis 6 (§§ 389, 390 und 391 ABGB) ist auf Sachen anzuwenden, die nach dem 31. Dezember 2001 gefunden worden sind. 3. Die Art. 35 Z 7 (§ 970a ABGB), 45 (Bundesgesetz über die Haftung der Gastwirte und anderer Unternehmer), 78 (Reichshaftpflichtgesetz) und 80 (Rohrleitungsgesetz) sind auf Schadensereignisse anzuwenden, die sich nach dem 31. Dezember 2001 ereignet haben. 4. – 30 . (Anm.: betrifft andere Rechtsvorschriften)“
* **Art. 5 (BGBl. I Nr. 104/2002):** „(1) Art. IV tritt mit 1. Februar 2003 in Kraft. (2) Die §§ 392 bis 397 ABGB in der Fassung dieses Bundesgesetzes gelten nicht, wenn der Finder die verlorene oder vergessene Sache vor dem In-Kraft-Treten dieses Bundesgesetzes entdeckt und an sich genommen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. …"` für alle Dokumente des Pakets (35), jeweils 0 Treffer (das RIS führt die Schlussbestimmungen der Änderungsgesetze nicht als Norm des ABGB-Paragraphen). Stichproben mit Suchworten: siehe `UebergangAnknuepfung`; keine betrifft Fund oder Schadensereignisse. Nicht abgefragt: VwGH und VfGH, Rechtsprechung zu den §§ 389 bis 397 und zu § 970a (steht in `Fund` und `Gastaufnahme`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Jede der drei Vorschriften sagt nur, dass ihre Fassung auf Sachen gilt, die nach ihrem Stichtag gefunden wurden. Dass bei einem Fund nach mehreren Stichtagen die jüngste Fassung die ältere ablöst, sagt keine von ihnen; das Modell nimmt das an (Reihenfolge der Kundmachungen) und rechnet die jüngste anwendbare Novelle (`novelleFund`, `novelleSchaden`).
* Für Funde vor dem ersten Stichtag und für Schadensereignisse vor dem jeweiligen Stichtag sagen die Vorschriften nichts. Das Modell gibt dort `.ungeregelt` (nicht „altes Recht“); es bleibt bei der allgemeinen Regel (§ 5 ABGB, `EinleitungGeltung`).
* BGBl. I Nr. 140/1997 Art. 32 verwendet für Funde den 31. Dezember 1997 und für Schadensereignisse den 30. Juni 1998; die beiden anderen Gesetze verwenden denselben Tag. Der Wortlaut sagt nicht, warum (`stichtage1997_verschieden`).
* Die Listen der Haftungsvorschriften wechseln: 1989 nennt Art. 41 Z 3 das Luftverkehrsgesetz, 1997 und 2001 nicht; 1997 nennt Art. 32 Z 5 das Atomhaftpflichtgesetz, 1989 und 2001 nicht. Für eine nicht genannte Vorschrift sagt die jeweilige Bestimmung nichts (`.ungeregelt`), das ist kein Ausschluss. Das Modell setzt die „Gastwirtehaftung“ (1989) mit dem „Bundesgesetz über die Haftung der Gastwirte und anderer Unternehmer“ (1997, 2001) gleich; der Wortlaut von 1989 nennt keinen Gesetzestitel.
* BGBl. I Nr. 104/2002 Art. 5 Abs 1 sagt nur, dass Art. IV mit 1. Februar 2003 in Kraft tritt; Abs 2 spricht vom In-Kraft-Treten „dieses Bundesgesetzes“. Welcher Tag das ist, sagt der Wortlaut nicht (das RIS führt für das Dokument den 17. Juli 2002 als Inkrafttretensdatum, Art. IV den 1. Februar 2003); das Modell nimmt den Tag als Eingabe. „Entdeckt und an sich genommen“ verlangt beides vor dem Inkrafttreten; liegt nur eines davor, sagt Abs 2 nichts (`.ungeregelt`).

## Befunde

* **Funde (BGBl. Nr. 343/1989 Art. 41 Z 2, BGBl. I Nr. 140/1997 Art. 32 Z 3, BGBl. I Nr. 98/2001 Art. 96 Z 2; `fund_stichtage_grenzen`, `fund_stichtag_ist_inkrafttreten`, `fund_stichtage_aufsteigend`, `fund_novelle_beispiele`):** Die Fassungen der §§ 389 bis 391 gelten für Sachen, die nach dem 31. Juli 1989, nach dem 31. Dezember 1997 und nach dem 31. Dezember 2001 gefunden wurden; der Stichtag ist jeweils der Tag vor dem Inkrafttreten.
* **Schadensereignisse (Art. 41 Z 3, Art. 32 Z 5, Art. 96 Z 3; `schaden_stichtage_grenzen`, `stichtage1997_verschieden`, `schaden_nicht_genannt_ungeregelt`, `schaden_novelle_beispiele`):** Für § 970a und die weiteren genannten Haftungsvorschriften gilt die Fassung für Ereignisse nach dem 31. Juli 1989, nach dem 30. Juni 1998 und nach dem 31. Dezember 2001. 1997 liegt der Stichtag sechs Monate nach dem für Funde.
* **Fundrecht 2002 (BGBl. I Nr. 104/2002 Art. 5 Abs 2; `fundrecht2002_grenze`, `fundrecht2002_nur_beides_vorher`):** Die §§ 392 bis 397 in der neuen Fassung gelten nicht, wenn der Finder die Sache vor dem Inkrafttreten entdeckt und an sich genommen hat.

**Annahmen:** Der Tag des Fundes und des Schadensereignisses, der Tag des Entdeckens und des An-sich-Nehmens sind Tatsachen und Eingaben. „Nach dem 31. Dezember …“ heißt streng später. Die Inkrafttretensdaten stehen für 1989 (1. August 1989) und 2001 (1. Jänner 2002) in Z 1 der zitierten Texte; für 1997 ist Z 1 im RIS nur als Anmerkung („Inkrafttretensbestimmung“) ohne Text geführt, der 1. Jänner 1998 stammt aus dem RIS-Metadatum des Dokuments. Das Modell prüft die Eingaben nicht auf gültige Kalendertage.

## Nicht modelliert

* @nicht-modelliert art41/s1: aufgehoben (der Text nennt nur „aufgehoben“), keine Rechtsfolge mehr; nur zitiert.
* @nicht-modelliert art32@NOR12160349/z2: Anmerkung ohne Text (Außerkrafttretensbestimmung), nichts zu modellieren.
* @nicht-modelliert art32@NOR12160349/z4: Anmerkung (Übergangsrecht zu anderen Artikeln der Sammelnovelle BGBl. I Nr. 140/1997), nur zitiert.
* @nicht-modelliert art32@NOR12160349/z6-20: Anmerkungen (Übergangsrecht zu anderen Artikeln der Sammelnovelle), nur zitiert.
* @nicht-modelliert art96/z4: Anmerkung („betrifft andere Rechtsvorschriften“), nur zitiert.
* @nicht-modelliert art5@NOR40032805/abs1: Art. IV tritt mit 1. Februar 2003 in Kraft: nur ein Datum; es geht als Eingabe in `fundrecht2002` ein.
* Der Inhalt der Fassungen (§§ 389 bis 397 in `Fund`, § 970a in `Gastaufnahme`, die weiteren Haftungsgesetze gar nicht) und die Gesetze, die in den Listen nur mit Namen vorkommen, stehen nicht in diesem Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften zu Fund und Schadensereignissen (BGBl. Nr. 343/1989 Art. 41, BGBl. I Nr. 140/1997 Art. 32, BGBl. I Nr. 98/2001 Art. 96, BGBl. I Nr. 104/2002 Art. 5; Stichtage) | `fund_stichtage_grenzen`, `fund_stichtag_ist_inkrafttreten`, `stichtage1997_verschieden`, `schaden_stichtage_grenzen`, `schaden_nicht_genannt_ungeregelt`, `listen_wechseln`

namespace AustrianLawLean.ABGB.UebergangFundHaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung nach vor)

/-- Die drei Änderungsgesetze mit Stichtagen für Fund und Schadensereignisse. -/
inductive Novelle where
  /-- BGBl. Nr. 343/1989, Art. 41. -/
  | bgbl1989
  /-- BGBl. I Nr. 140/1997, Art. 32. -/
  | bgbl1997
  /-- BGBl. I Nr. 98/2001, Art. 96. -/
  | bgbl2001
  deriving DecidableEq, Repr

/-- Die Haftungsvorschriften, die die Listen der Schadensereignis-Stichtage nennen. -/
inductive Haftungsvorschrift where
  /-- § 970a ABGB. -/
  | paragraph970a
  | reichshaftpflichtgesetz
  /-- „Gastwirtehaftung“ (1989), „Bundesgesetz über die Haftung der Gastwirte und anderer Unternehmer“ (1997, 2001). -/
  | gastwirtehaftung
  | luftverkehrsgesetz
  | ekhg
  | atomhaftpflichtgesetz
  | rohrleitungsgesetz
  deriving DecidableEq, Repr

/-- Inkrafttreten der Novelle: 1. August 1989 (Art. 41 Z 1), 1. Jänner 1998 (Art. 32 Z 1, nur Anmerkung im RIS; Datum aus dem RIS-Metadatum), 1. Jänner 2002 (Art. 96 Z 1).
    @key art41/z1
    @key art32@NOR12160349/z1
    @key art96/z1 -/
def inkrafttreten : Novelle → Datum
  | .bgbl1989 => ⟨1989, 8, 1⟩
  | .bgbl1997 => ⟨1998, 1, 1⟩
  | .bgbl2001 => ⟨2002, 1, 1⟩

/-- Der letzte Tag vor der neuen Rechtslage für Funde: „nach dem 31. Juli 1989“ (Art. 41 Z 2), „nach dem 31. Dezember 1997“ (Art. 32 Z 3), „nach dem 31. Dezember 2001“ (Art. 96 Z 2). -/
def fundLetzterTag : Novelle → Datum
  | .bgbl1989 => ⟨1989, 7, 31⟩
  | .bgbl1997 => ⟨1997, 12, 31⟩
  | .bgbl2001 => ⟨2001, 12, 31⟩

/-- Der letzte Tag vor der neuen Rechtslage für Schadensereignisse: „nach dem 31. Juli 1989“ (Art. 41 Z 3), „nach dem 30. Juni 1998“ (Art. 32 Z 5), „nach dem 31. Dezember 2001“ (Art. 96 Z 3). -/
def schadenLetzterTag : Novelle → Datum
  | .bgbl1989 => ⟨1989, 7, 31⟩
  | .bgbl1997 => ⟨1998, 6, 30⟩
  | .bgbl2001 => ⟨2001, 12, 31⟩

/-- Die Vorschriften, die die Liste der Novelle nennt: Art. 41 Z 3 (§ 970a, ReichshaftpflichtG, Gastwirtehaftung, LuftverkehrsG, EKHG, RohrleitungsG), Art. 32 Z 5 (§ 970a, Reichshaftpflichtgesetz, Gastwirte-Gesetz, EKHG, Atomhaftpflichtgesetz, Rohrleitungsgesetz), Art. 96 Z 3 (§ 970a, Gastwirte-Gesetz, Reichshaftpflichtgesetz, Rohrleitungsgesetz).
    @key art41/z3
    @key art32@NOR12160349/z5
    @key art96/z3 -/
def genannt : Novelle → Haftungsvorschrift → Bool
  | .bgbl1989, .paragraph970a | .bgbl1989, .reichshaftpflichtgesetz | .bgbl1989, .gastwirtehaftung
  | .bgbl1989, .luftverkehrsgesetz | .bgbl1989, .ekhg | .bgbl1989, .rohrleitungsgesetz => true
  | .bgbl1997, .paragraph970a | .bgbl1997, .reichshaftpflichtgesetz | .bgbl1997, .gastwirtehaftung
  | .bgbl1997, .ekhg | .bgbl1997, .atomhaftpflichtgesetz | .bgbl1997, .rohrleitungsgesetz => true
  | .bgbl2001, .paragraph970a | .bgbl2001, .gastwirtehaftung | .bgbl2001, .reichshaftpflichtgesetz
  | .bgbl2001, .rohrleitungsgesetz => true
  | _, _ => false

/-- Funde nach dem Stichtag der Novelle: Die Fassung der §§ 389 bis 391 ist anzuwenden (`.neu`); für frühere Funde sagt die Vorschrift nichts.
    @key art41/z2
    @key art32@NOR12160349/z3
    @key art96/z2 -/
def fund (n : Novelle) (gefunden : Datum) : Anwendung :=
  if nach (fundLetzterTag n) gefunden then .neu else .ungeregelt

/-- Schadensereignisse nach dem Stichtag der Novelle: Die Fassung der genannten Vorschrift ist anzuwenden (`.neu`); für frühere Ereignisse und für nicht genannte Vorschriften sagt die Bestimmung nichts.
    @key art41/z3
    @key art32@NOR12160349/z5
    @key art96/z3 -/
def schaden (n : Novelle) (v : Haftungsvorschrift) (ereignet : Datum) : Anwendung :=
  if genannt n v && nach (schadenLetzterTag n) ereignet then .neu else .ungeregelt

/-- Die jüngste Novelle, die für einen Fund anzuwenden ist (`none`: keine der drei Vorschriften erfasst ihn). -/
def novelleFund (gefunden : Datum) : Option Novelle :=
  [Novelle.bgbl2001, .bgbl1997, .bgbl1989].find? (fun n => fund n gefunden == .neu)

/-- Die jüngste Novelle, die für ein Schadensereignis an einer Haftungsvorschrift anzuwenden ist (`none`: keine erfasst es). -/
def novelleSchaden (v : Haftungsvorschrift) (ereignet : Datum) : Option Novelle :=
  [Novelle.bgbl2001, .bgbl1997, .bgbl1989].find? (fun n => schaden n v ereignet == .neu)

/-- **Befund (Art. 41 Z 2, Art. 32 Z 3, Art. 96 Z 2, Grenzen):** Für jede der drei Novellen: Der Fund am letzten Tag davor ist `.ungeregelt`, der am ersten Tag danach `.neu`. -/
theorem fund_stichtage_grenzen :
    fund .bgbl1989 ⟨1989, 7, 31⟩ = .ungeregelt ∧ fund .bgbl1989 ⟨1989, 8, 1⟩ = .neu ∧
    fund .bgbl1997 ⟨1997, 12, 31⟩ = .ungeregelt ∧ fund .bgbl1997 ⟨1998, 1, 1⟩ = .neu ∧
    fund .bgbl2001 ⟨2001, 12, 31⟩ = .ungeregelt ∧ fund .bgbl2001 ⟨2002, 1, 1⟩ = .neu := by
  decide

/-- **Befund (Art. 41 Z 1 und 2, Art. 96 Z 1 und 2):** Der Stichtag für Funde ist der Tag vor dem Inkrafttreten, bei allen drei Novellen (1997 mit dem Datum aus dem RIS-Metadatum). -/
theorem fund_stichtag_ist_inkrafttreten (n : Novelle) : Datum.folgetag (fundLetzterTag n) = inkrafttreten n := by
  cases n <;> decide

/-- **Befund (Art. 32 Z 3 und Z 5):** Bei der Novelle von 1997 liegen die Stichtage für Fund und Schadensereignis auseinander, bei den beiden anderen nicht. -/
theorem stichtage1997_verschieden :
    fundLetzterTag .bgbl1997 ≠ schadenLetzterTag .bgbl1997 ∧ fundLetzterTag .bgbl1989 = schadenLetzterTag .bgbl1989 ∧
    fundLetzterTag .bgbl2001 = schadenLetzterTag .bgbl2001 := by
  decide

/-- **Befund (Z 2 und Z 3, Grenzen):** Schadensereignisse an § 970a: für jede Novelle am letzten Tag davor `.ungeregelt`, am ersten danach `.neu`. -/
theorem schaden_stichtage_grenzen :
    schaden .bgbl1989 .paragraph970a ⟨1989, 7, 31⟩ = .ungeregelt ∧ schaden .bgbl1989 .paragraph970a ⟨1989, 8, 1⟩ = .neu ∧
    schaden .bgbl1997 .paragraph970a ⟨1998, 6, 30⟩ = .ungeregelt ∧ schaden .bgbl1997 .paragraph970a ⟨1998, 7, 1⟩ = .neu ∧
    schaden .bgbl2001 .paragraph970a ⟨2001, 12, 31⟩ = .ungeregelt ∧ schaden .bgbl2001 .paragraph970a ⟨2002, 1, 1⟩ = .neu := by
  decide

/-- **Befund (Umkehrschluss ausgeschlossen):** Eine Haftungsvorschrift, die die Liste der Novelle nicht nennt, bleibt für jeden Tag `.ungeregelt`; sie wird nicht „ausgeschlossen“ (Luftverkehrsgesetz 1997 und 2001, Atomhaftpflichtgesetz 1989 und 2001). -/
theorem schaden_nicht_genannt_ungeregelt (n : Novelle) (v : Haftungsvorschrift) (h : genannt n v = false) (d : Datum) :
    schaden n v d = .ungeregelt := by
  simp [schaden, h]

/-- Die Listen im Einzelnen: das Luftverkehrsgesetz steht nur 1989, das Atomhaftpflichtgesetz nur 1997, § 970a in allen drei. -/
theorem listen_wechseln :
    genannt .bgbl1989 .luftverkehrsgesetz = true ∧ genannt .bgbl1997 .luftverkehrsgesetz = false ∧
    genannt .bgbl2001 .luftverkehrsgesetz = false ∧ genannt .bgbl1997 .atomhaftpflichtgesetz = true ∧
    genannt .bgbl1989 .atomhaftpflichtgesetz = false ∧ genannt .bgbl2001 .atomhaftpflichtgesetz = false ∧
    genannt .bgbl1989 .paragraph970a = true ∧ genannt .bgbl1997 .paragraph970a = true ∧
    genannt .bgbl2001 .paragraph970a = true := by
  decide

/-- Alle Haftungsvorschriften, die in den Listen vorkommen können. -/
def alleVorschriften : List Haftungsvorschrift :=
  [.paragraph970a, .reichshaftpflichtgesetz, .gastwirtehaftung, .luftverkehrsgesetz, .ekhg, .atomhaftpflichtgesetz,
   .rohrleitungsgesetz]

/-- Die drei Listen im Einzelnen: Art. 41 Z 3 (1989) nennt sechs Vorschriften, Art. 32 Z 5 (1997) ebenfalls sechs, Art. 96 Z 3 (2001) vier. -/
theorem genannt_listen_vollstaendig :
    alleVorschriften.filter (genannt .bgbl1989) =
      [.paragraph970a, .reichshaftpflichtgesetz, .gastwirtehaftung, .luftverkehrsgesetz, .ekhg, .rohrleitungsgesetz] ∧
    alleVorschriften.filter (genannt .bgbl1997) =
      [.paragraph970a, .reichshaftpflichtgesetz, .gastwirtehaftung, .ekhg, .atomhaftpflichtgesetz, .rohrleitungsgesetz] ∧
    alleVorschriften.filter (genannt .bgbl2001) =
      [.paragraph970a, .reichshaftpflichtgesetz, .gastwirtehaftung, .rohrleitungsgesetz] := by
  decide

/-- **Befund (Fund, Reihenfolge der Stichtage):** Die Stichtage für Funde liegen in der Reihenfolge der Novellen (1989, 1997, 2001); wer nach dem Stichtag der jüngeren Novelle gefunden wurde, liegt auch nach dem der älteren. `fund_novelle_beispiele` zeigt die Wirkung auf `novelleFund`. -/
theorem fund_stichtage_aufsteigend :
    nach (fundLetzterTag .bgbl1989) (fundLetzterTag .bgbl1997) = true ∧
    nach (fundLetzterTag .bgbl1997) (fundLetzterTag .bgbl2001) = true := by
  decide

/-- Nicht-Leerheit der Zuordnung von Funden zur jüngsten Novelle: vor dem ersten Stichtag keine, danach 1989, 1997 und 2001. -/
theorem fund_novelle_beispiele :
    novelleFund ⟨1989, 7, 31⟩ = none ∧ novelleFund ⟨1989, 8, 1⟩ = some .bgbl1989 ∧
    novelleFund ⟨1997, 12, 31⟩ = some .bgbl1989 ∧ novelleFund ⟨1998, 1, 1⟩ = some .bgbl1997 ∧
    novelleFund ⟨2001, 12, 31⟩ = some .bgbl1997 ∧ novelleFund ⟨2002, 1, 1⟩ = some .bgbl2001 := by
  decide

/-- Nicht-Leerheit der Zuordnung von Schadensereignissen: § 970a am 1. Juli 1998 nach 1997, am 15. März 1998 noch nach 1989; Luftverkehrsgesetz nach 2002 nur nach 1989 (die späteren Listen nennen es nicht); § 970a nach 2002 nach 2001; Atomhaftpflichtgesetz am 1. Juli 1998 nach 1997, am 15. März 1998 keine. -/
theorem schaden_novelle_beispiele :
    novelleSchaden .paragraph970a ⟨1998, 7, 1⟩ = some .bgbl1997 ∧ novelleSchaden .paragraph970a ⟨1998, 3, 15⟩ = some .bgbl1989 ∧
    novelleSchaden .luftverkehrsgesetz ⟨2003, 1, 1⟩ = some .bgbl1989 ∧
    novelleSchaden .paragraph970a ⟨2003, 1, 1⟩ = some .bgbl2001 ∧
    novelleSchaden .atomhaftpflichtgesetz ⟨1998, 7, 1⟩ = some .bgbl1997 ∧
    novelleSchaden .atomhaftpflichtgesetz ⟨1998, 3, 15⟩ = none := by
  decide

/-! ## BGBl. I Nr. 104/2002 Art. 5 Abs 2: Fundrecht -/

/-- BGBl. I Nr. 104/2002 Art. 5 Abs 2:
    @key art5@NOR40032805/abs2
    Die §§ 392 bis 397 in der neuen Fassung gelten nicht, wenn der Finder die Sache vor dem Inkrafttreten entdeckt und an sich genommen hat (`.neuGiltNicht`). Liegt nur eines von beidem vor dem Inkrafttreten, sagt Abs 2 nichts (`.ungeregelt`). Der Tag des Inkrafttretens ist Eingabe (siehe die Spannungen im Kopf). -/
def fundrecht2002 (inkraft entdeckt anSichGenommen : Datum) : Anwendung :=
  if vor entdeckt inkraft && vor anSichGenommen inkraft then .neuGiltNicht else .ungeregelt

/-- **Befund (Art. 5 Abs 2, Grenze; Inkrafttreten angenommen am 1. Februar 2003, der Wortlaut von Abs 2 nennt den Tag nicht):** Entdeckt und an sich genommen am Tag vor dem Inkrafttreten: Die neue Fassung gilt nicht. Entdeckt am Tag vor, an sich genommen am Tag des Inkrafttretens (und umgekehrt): Abs 2 sagt nichts. -/
theorem fundrecht2002_grenze :
    fundrecht2002 ⟨2003, 2, 1⟩ ⟨2003, 1, 31⟩ ⟨2003, 1, 31⟩ = .neuGiltNicht ∧
    fundrecht2002 ⟨2003, 2, 1⟩ ⟨2003, 1, 31⟩ ⟨2003, 2, 1⟩ = .ungeregelt ∧
    fundrecht2002 ⟨2003, 2, 1⟩ ⟨2003, 2, 1⟩ ⟨2003, 1, 31⟩ = .ungeregelt := by
  decide

/-- **Befund (Art. 5 Abs 2, Umkehrschluss ausgeschlossen):** Der Ausschluss braucht beide Umstände: Liegt eines nicht vor dem Inkrafttreten, ist das Ergebnis `.ungeregelt`, nie `.neu`. -/
theorem fundrecht2002_nur_beides_vorher (i e a : Datum) (h : vor e i = false ∨ vor a i = false) :
    fundrecht2002 i e a = .ungeregelt := by
  rcases h with h | h <;> simp [fundrecht2002, h]

end AustrianLawLean.ABGB.UebergangFundHaftung
