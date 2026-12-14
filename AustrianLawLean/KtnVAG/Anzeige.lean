/-!
# Kärntner Veranstaltungsgesetz 2010: Antrags- und Versagungsfristen, Strafrahmen (§§ 6, 15, 30)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000230
(„StF: LGBl. Nr. 27/2011“, Änderungen bis LGBl. Nr. 14/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 6 LKT40011783 und § 15 LKT40011790 (ab 1. November 2017), § 30 LKT40020973 (ab
11. März 2026). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 6 Abs 1: „Einer Bewilligung bedürfen, sofern sie nicht vom Anwendungsbereich dieses Gesetzes ausgenommen
sind, folgende Veranstaltungen: […] lit b: Veranstaltungen, zu denen während des gesamten
Veranstaltungszeitraums der jeweiligen Veranstaltung mehr als 20.000 Besucher oder Teilnehmer erwartet werden
[…]“. Die Buchstaben a bis j werden hier nicht einzeln modelliert; die Einordnung nach Gruppe ist Eingabe.

§ 15 Abs 1: Der Antrag muss „bei Veranstaltungen nach § 6 Abs. 1 lit. i und j spätestens vierzehn Tage, […]
bei Veranstaltungen nach § 6 Abs. 1 lit. d, e, f, g und h spätestens einen Monat […] bei Veranstaltungen nach
§ 6 Abs. 1 lit. a, b und c spätestens zwei Monate vor dem geplanten Beginn der Veranstaltung bei der
zuständigen Behörde einlangen.“

§ 15 Abs 4: „Ist die Behörde der Ansicht, dass die Voraussetzungen zur Versagung der Veranstaltung vorliegen, hat
sie […] lit. a die Bewilligung von Anträgen nach § 6 Abs. 1 lit. i und j innerhalb von 10 Tagen, lit. b […]
innerhalb von drei Wochen und lit. c […] innerhalb von sechs Wochen ab Einlangen des Antrages mit Bescheid zu
versagen.“

§ 30 Abs 1 lit a: Verwaltungsübertretung, wer „bewilligungspflichtige Veranstaltungen ohne Bewilligung oder
abweichend von dieser durchführt“; § 30 Abs 2: „mit Geldstrafe bis zu 7260 Euro zu bestrafen.“

Rechtsprechung: abgefragt im RIS am 14. Dezember 2026 (Website, Abfrage nach der Norm „Kärntner Veranstaltungsgesetz
2010“): Lvwg und VwGH ohne Treffer. Ein VwGH-Beschluss nach Suchwort (13. 2. 2024, Ra 2024/02/0025,
ECLI:AT:VWGH:2024:RA2024020025.L00) betrifft § 8 Abs 3 (Veranstaltungsverbot am Karfreitag) und § 33 Abs 7 (Weitergeltung von
Altbewilligungen) und keinen modellierten Paragraphen. Schlussbestimmungen gelesen: § 33 betrifft das Inkrafttreten der
Stammfassung (2011) und anhängige Verfahren; § 6, § 15 und § 30 stehen in der Fassung LGBl. Nr. 65/2017 bzw. 14/2026.

## Befunde

* **Die Frist richtet sich nach der Gruppe, nicht nach der Größe allein:** Für die Gruppen a bis c ist der Antrag
  zwei Monate, für d bis h einen Monat und für i und j vierzehn Tage vorher einzureichen (`antragsfrist`).
* **Die Versagungsfrist ist für jede Gruppe kürzer als die Antragszeit:** Ist der Antrag rechtzeitig, kann die
  Behörde innerhalb der Versagungsfrist noch vor Beginn entscheiden (`versagung_in_antragszeit`). Das gilt
  mit der Lesart „ein Monat sind 28 Tage“, die den kürzesten Monat nimmt.
* **Keine Monatsfrist ist in Tagen festgelegt:** Die Fristen nach Monaten bleiben als `Frist.monate`, die
  Umrechnung ist nur eine Untergrenze (Annahme 1).

## Annahmen und Lesarten

1. **Lesart Monat:** Für die Rechnung „in Tagen“ zählt jeder Monat mit 28 Tagen (`tageMindest`). Das ist die
   kürzeste mögliche Dauer (ein Monat hat mindestens 28 Tage); sie ist für den Satz `versagung_in_antragszeit` die ungünstigste Annahme. Ob Monatsfristen nach § 32 AVG
   zu rechnen sind, ist hier nicht modelliert.
2. **Gruppen als Eingabe:** Welche Buchstaben des § 6 Abs 1 eine Veranstaltung erfüllt, ist eine Tatfrage und
   wird als `Kategorie` eingegeben. Die Gruppen a bis c, d bis h und i bis j sind nach § 15 zusammengefasst.

## Nicht modelliert

* Die Tatbestände des § 6 Abs 1 lit a bis j im Einzelnen (Tourneebetrieb, Motorsport, Peep-Shows, Tierschauen,
  Pratermäßige Veranstaltungen, freie Veranstaltungen nach § 7).
* § 6 Abs 2 bis § 6 Abs 8 (Bewilligungsvoraussetzungen, Genehmigungsfiktion nach § 15 Abs 7 und Abs 8),
  § 9 bis § 14 (Veranstaltungsstätten und -einrichtungen), § 15 Abs 2 und Abs 5 (Genehmigung der Stätten).
* § 19 bis § 26 (Behördenzuständigkeit, Organbefugnisse, Register).
* § 15 Abs 1 letzter Satz (die Behörde darf einen verspäteten Antrag zurückweisen oder trotzdem behandeln), § 15 Abs 6 und
  § 16 Abs 4 (Beginn der Entscheidungsfristen), § 15 Abs 7 (Genehmigungsfiktion; Mitteilung, dass die
  Entscheidungsfrist verlängert wird): das Modell zählt die Versagungsfrist ab Einlangen, wie § 15 Abs 4
  es sagt; verschiebt § 16 Abs 4 den Beginn, ändert sich der Befund zur Versagungsfrist.
* § 30 Abs 1 lit b bis n und Abs 3 (Versuch strafbar). Der Strafrahmen wird nur als Zahl festgehalten (`hoechstStrafeEuro`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KtnVAG.Anzeige

/-- Gruppe der Veranstaltung nach § 15 Abs 1 (Zusammenfassung der Buchstaben des § 6 Abs 1):
`ij` für lit i und j, `defgh` für lit d bis h, `abc` für lit a bis c. -/
inductive Kategorie where
  | ij
  | defgh
  | abc
  deriving DecidableEq, Repr

/-- Eine Frist in ihrer Einheit, wie das Gesetz sie nennt. -/
inductive Frist where
  | tage (n : Nat)
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 15 Abs 1: der Antrag muss einlangen: lit a (i, j) vierzehn Tage, lit b (d bis h) einen Monat,
lit c (a bis c) zwei Monate vor dem geplanten Beginn. -/
def antragsfrist : Kategorie → Frist
  | .ij => .tage 14
  | .defgh => .monate 1
  | .abc => .monate 2

/-- § 15 Abs 4: die Behörde hat, wenn die Voraussetzungen zur Versagung vorliegen, innerhalb von
lit a (i, j) 10 Tagen, lit b (d bis h) drei Wochen, lit c (a bis c) sechs Wochen ab Einlangen mit Bescheid
zu versagen. -/
def versagungsfrist : Kategorie → Frist
  | .ij => .tage 10
  | .defgh => .wochen 3
  | .abc => .wochen 6

/-- Lesart (Annahme 1): ein Monat sind 28 Tage, eine Woche sind 7 Tage. -/
def tageMindest : Frist → Nat
  | .tage n => n
  | .wochen n => 7 * n
  | .monate n => 28 * n

/-- § 15 Abs 1 lit c und § 15 Abs 4 lit c: zwei Monate sind mindestens 56 Tage; sechs Wochen sind 42 Tage.
Definitionsentfaltung (ausgewiesen). -/
theorem abc_fristen : tageMindest (antragsfrist .abc) = 56 ∧ tageMindest (versagungsfrist .abc) = 42 := by
  decide

/-- § 15 Abs 1: Ein Antrag, der `tage` Tage vor Beginn einlangt, ist **sicher verspätet**, wenn er auch die
Mindestdauer der Frist (Annahme 1: Monat mindestens 28 Tage) unterschreitet. Das Gegenteil heißt nicht „rechtzeitig“:
ein Monat kann länger als 28 Tage sein, das Modell rechnet die Monate nach dem Kalender nicht aus. -/
def antragSicherVerspaetet (k : Kategorie) (tage : Nat) : Bool :=
  decide (tage < tageMindest (antragsfrist k))

/-- § 15 Abs 1: die Grenzen der sicheren Verspätung beidseitig: 13/14 (ij), 27/28 (defgh), 55/56 (abc). Ab der
Mindestdauer ist das Modell nicht mehr sicher (Kalendermonate). -/
theorem antrag_sicher_verspaetet_grenzen :
    antragSicherVerspaetet .ij 13 = true ∧ antragSicherVerspaetet .ij 14 = false ∧
      antragSicherVerspaetet .defgh 27 = true ∧ antragSicherVerspaetet .defgh 28 = false ∧
      antragSicherVerspaetet .abc 55 = true ∧ antragSicherVerspaetet .abc 56 = false := by
  decide

/-- Die Versagungsfrist ist in jeder Gruppe kürzer als die kürzeste Antragszeit: Wer rechtzeitig beantragt
hat, kann innerhalb der Versagungsfrist noch vor Beginn versagt werden. -/
theorem versagung_in_antragszeit (k : Kategorie) :
    tageMindest (versagungsfrist k) < tageMindest (antragsfrist k) := by
  cases k <;> decide

/-- § 15 Abs 1: die Antragsfristen in Tagen (Definitionsentfaltung, ausgewiesen), mit der Lesart aus Annahme 1: vierzehn Tage (ij), ein Monat
als 28 Tage (defgh), zwei Monate als 56 Tage (abc). -/
theorem antragsfrist_werte :
    tageMindest (antragsfrist .ij) = 14 ∧ tageMindest (antragsfrist .defgh) = 28 ∧
      tageMindest (antragsfrist .abc) = 56 := by
  decide

/-- Beispiel: die Gruppe abc hat sechs Wochen (42 Tage) Versagungszeit, der Antrag kam 56 Tage vor
Beginn; sie endet also 14 Tage vor Beginn. -/
example : tageMindest (versagungsfrist .abc) + 14 = tageMindest (antragsfrist .abc) := by decide

/-- § 30 Abs 2: Geldstrafe bis zu 7 260 Euro. -/
def hoechstStrafeEuro : Nat := 7260

example : hoechstStrafeEuro = 7260 := by decide

end AustrianLawLean.KtnVAG.Anzeige
