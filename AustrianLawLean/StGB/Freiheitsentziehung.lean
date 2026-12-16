import AustrianLawLean.StGB.Gefaehrdung

/-!
# Freiheitsentziehung und Entführung einer geisteskranken oder wehrlosen Person (§§ 99, 100 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 99 (`NOR12029642`), § 100 (`NOR40050378`). Strafrahmen und Ergebnistyp kommen aus `StGB.Gefaehrdung`, die Monatsfrist nach § 68 aus `StGB.Begriffsbestimmungen`.

Zitate:
* **§ 99 StGB:** „Wer einen anderen widerrechtlich gefangen hält oder ihm auf andere Weise die persönliche Freiheit entzieht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen. … Wer die Freiheitsentziehung länger als einen Monat aufrecht erhält oder sie auf solche Weise, daß sie dem Festgehaltenen besondere Qualen bereitet, oder unter solchen Umständen begeht, daß sie für ihn mit besonders schweren Nachteilen verbunden ist, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 100 StGB:** „Wer eine geisteskranke oder wehrlose Person in der Absicht entführt, dass sie von ihm oder einem Dritten sexuell missbraucht werde, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 99 (106 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 100 (3). Nicht abgefragt: VwGH und VfGH.
* **§ 99, OGH RS0092914** (`ECLI:AT:OGH0002:1977:RS0092914`, 2023-12-20): »Besondere Qualen liegen vor, wenn sie zufolge ihrer außergewöhnlichen Intensität das Opfer schwer treffen oder für eine gewisse Zeitspanne einen fortdauernden Zustand einer erheblichen physischen oder psychischen Beeinträchtigung bewirken.« Ebenso RS0093194 (Todesangst), RS0093088 (Begriff „Qual“); im Modell die Wertung `besondereQualen`.
* **§ 99, OGH RS0134617** (`ECLI:AT:OGH0002:2023:RS0134617`, 2023-12-20): »Bei der rechtlichen Beurteilung der allfälligen Verwirklichung der Qualifikationsnorm des § 99 Abs 2 zweiter Fall StGB beeinflussen die Faktoren Intensität und Dauer einander wechselseitig.« Die Wertung `besondereQualen` ist daher eine Eingabe; die Dauer allein entscheidet nur den ersten Fall.
* **§ 99, OGH RS0076137** (`ECLI:AT:OGH0002:1972:RS0076137`, 2025-12-10): »Bei einem Dauerdelikt wird durch die Straftat ein rechtswidriger Zustand geschaffen, den der Täter in der Folge aufrecht erhält und durch dessen Fortdauer der Straftatbestand ununterbrochen weiter verwirklicht wird« Das Modell rechnet die Dauer vom ersten bis zum letzten Tag der Freiheitsentziehung.
* **§ 99:** RS0090842 (Verhältnis zu § 106), RS0091310, RS0093111, RS0093085 (Verhältnis zum Raub) und RS0090976 (Konsumtion) gelesen; Konkurrenzen sind nicht modelliert.
* **§ 100, OGH RS0092830** (`ECLI:AT:OGH0002:1986:RS0092830`, 1996-03-06): »"Entführung" als Tathandlung ist das Verbringen des Opfers von einem Ort an einen anderen, wenn dadurch das Opfer dem überwiegenden Einfluß des Täters (oder eines Dritten) ausgeliefert wird und die Tat ohne rechtserhebliche Einwilligung des Berechtigten geschieht.« Im Modell die Wertung `entfuehrt`.
* **§ 100:** RS0092835 (Begriff der „Unzucht“, ältere Fassung) und RS0092853 (geschützte Rechtsgüter) gelesen, nicht übernommen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 99 Abs 2 sagt „länger als einen Monat“, aber nicht, wie der Monat zu rechnen ist. Das Modell rechnet ihn nach § 68 (Annahme) und vergleicht Kalendertage: Die Freiheitsentziehung dauert länger als einen Monat, wenn ihr letzter Tag nach dem Tag liegt, an dem der Monat endet (`monat_grenze`).

## Befunde

* **Monatsgrenze (`monat_grenze`):** Beginnt die Freiheitsentziehung am 15. Jänner, ist sie bei Ende am 15. Februar nicht länger als einen Monat (bis drei Jahre), bei Ende am 16. Februar schon (ein bis zehn Jahre).
* **Qualifikationen (`qualifikation_offen`, `qualifikation_feststehend`):** Steht ein Fall des Abs 2 fest, gilt der höhere Rahmen, auch wenn die anderen offen sind; ist keiner fest und einer offen, ist das Ergebnis offen.
* **Entführung (`entfuehrung_braucht_absicht`):** Ohne die Absicht des sexuellen Missbrauchs ist § 100 nicht erfüllt.

**Annahmen:** Die Tage der Freiheitsentziehung sind Pflichtfelder; Vorsatz und Absicht sind Tatfragen als `Option Bool`; Widerrechtlichkeit, besondere Qualen, besonders schwere Nachteile, Geisteskrankheit oder Wehrlosigkeit und das Entführen sind Wertungen. „Tatbestand nicht erfüllt“ heißt nicht „straflos“.

## Nicht modelliert

Konkurrenzen (RS0090842, RS0091310, RS0093111, RS0093085, RS0090976), Versuch und Beteiligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 99, 100 StGB (Freiheitsentziehung, Entführung einer geisteskranken oder wehrlosen Person), OGH RS0092914, RS0134617, RS0092830 | `monat_grenze`, `qualifikation_feststehend`, `entfuehrung_braucht_absicht`

namespace AustrianLawLean.StGB.Freiheitsentziehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Gefaehrdung (Rahmen Ergebnis ausWertung)
open AustrianLawLean.StGB.Begriffsbestimmungen (ausFeststellung letzterTagMonate)

/-- Eingaben zu § 99. -/
structure Entziehung where
  /-- Der Täter hält das Opfer widerrechtlich gefangen oder entzieht ihm auf andere Weise die persönliche Freiheit (Wertung). -/
  freiheitEntzogen : Wertung
  /-- Vorsatz, Tatfrage. -/
  vorsatz : Option Bool
  /-- erster Tag der Freiheitsentziehung -/
  beginn : Datum
  /-- letzter Tag der Freiheitsentziehung -/
  ende : Datum
  /-- Abs 2 zweiter Fall: auf solche Weise, dass sie dem Festgehaltenen besondere Qualen bereitet (Wertung, RS0092914). -/
  besondereQualen : Wertung
  /-- Abs 2 dritter Fall: unter solchen Umständen, dass sie für ihn mit besonders schweren Nachteilen verbunden ist (Wertung). -/
  schwereNachteile : Wertung
  deriving Repr

/-- § 99 Abs 2 erster Fall mit § 68: länger als einen Monat aufrecht erhalten. -/
def laengerAlsMonat (beginn ende : Datum) : Bool := Datum.lt (letzterTagMonate beginn 1) ende

/-- § 99 Abs 1 und 2: Freiheitsentziehung mit Vorsatz bis drei Jahre; ist ein Fall des Abs 2 fest, ein bis zehn Jahre.
    @key p99/abs1, p99/abs2 -/
def freiheitsentziehung (e : Entziehung) : Ergebnis :=
  match Wertung.und e.freiheitEntzogen (ausFeststellung e.vorsatz),
      Wertung.oder (Wertung.ofBool (laengerAlsMonat e.beginn e.ende)) (Wertung.oder e.besondereQualen e.schwereNachteile) with
  | .nein, _ => .nichtErfuellt
  | .ja, .ja => .erfuellt ⟨12, 120, 0⟩
  | .ja, .nein => .erfuellt ⟨0, 36, 0⟩
  | _, _ => .offen

/-- Musterfall: Einsperren für eine Nacht. -/
def muster : Entziehung :=
  { freiheitEntzogen := .ja, vorsatz := some true, beginn := ⟨2026, 1, 15⟩, ende := ⟨2026, 1, 16⟩,
    besondereQualen := .nein, schwereNachteile := .nein }

/-- **Befund (Grenzfall Monat):** Ende am 15. Februar nicht länger als einen Monat, Ende am 16. Februar schon. -/
theorem monat_grenze :
    letzterTagMonate ⟨2026, 1, 15⟩ 1 = ⟨2026, 2, 15⟩ ∧
    freiheitsentziehung { muster with ende := ⟨2026, 2, 15⟩ } = .erfuellt ⟨0, 36, 0⟩ ∧
    freiheitsentziehung { muster with ende := ⟨2026, 2, 16⟩ } = .erfuellt ⟨12, 120, 0⟩ := by decide

/-- **Befund (feststehend schlägt offen):** Ein fester Fall des Abs 2 trägt den höheren Rahmen auch bei offenen anderen. -/
theorem qualifikation_feststehend :
    freiheitsentziehung { muster with besondereQualen := .ja, schwereNachteile := .offen } = .erfuellt ⟨12, 120, 0⟩ ∧
    freiheitsentziehung { muster with ende := ⟨2026, 3, 1⟩, besondereQualen := .offen } = .erfuellt ⟨12, 120, 0⟩ := by
  decide

/-- **Befund:** Ist kein Fall des Abs 2 fest und einer offen, ist das Ergebnis offen. -/
theorem qualifikation_offen :
    freiheitsentziehung { muster with schwereNachteile := .offen } = .offen ∧
    freiheitsentziehung { muster with vorsatz := none } = .offen ∧
    freiheitsentziehung { muster with freiheitEntzogen := .nein, besondereQualen := .ja } = .nichtErfuellt := by decide

/-- **Satz:** Steht fest, dass der Vorsatz fehlt, ist § 99 nicht erfüllt. -/
theorem ohne_vorsatz_nicht (e : Entziehung) (h : e.vorsatz = some false) : freiheitsentziehung e = .nichtErfuellt := by
  simp [freiheitsentziehung, h, ausFeststellung, Wertung.ofBool, Wertung.und]
  cases e.freiheitEntzogen <;> rfl

/-- Eingaben zu § 100. -/
structure Entfuehrung where
  /-- Das Opfer ist geisteskrank oder wehrlos (Wertung). -/
  geisteskrankOderWehrlos : Wertung
  /-- Der Täter entführt es (Wertung, RS0092830). -/
  entfuehrt : Wertung
  /-- Absicht, dass es von ihm oder einem Dritten sexuell missbraucht werde, Tatfrage. -/
  absicht : Option Bool
  deriving Repr

/-- § 100: sechs Monate bis fünf Jahre.
    @key p100/t1 -/
def entfuehrung (e : Entfuehrung) : Ergebnis :=
  ausWertung (Wertung.und e.geisteskrankOderWehrlos (Wertung.und e.entfuehrt (ausFeststellung e.absicht))) ⟨6, 60, 0⟩

/-- **Befund:** Ohne die Absicht ist § 100 nicht erfüllt; mit ihr sechs Monate bis fünf Jahre; offen bleibt offen. -/
theorem entfuehrung_braucht_absicht :
    entfuehrung ⟨.ja, .ja, some true⟩ = .erfuellt ⟨6, 60, 0⟩ ∧ entfuehrung ⟨.ja, .ja, some false⟩ = .nichtErfuellt ∧
    entfuehrung ⟨.ja, .ja, none⟩ = .offen ∧ entfuehrung ⟨.nein, .ja, some true⟩ = .nichtErfuellt := by decide

end AustrianLawLean.StGB.Freiheitsentziehung
