import AustrianLawLean.Grundlagen.Datum

/-!
# Datenschutz, Vollziehung und Verweisungen (§§ 76a, 77, 78, 80 und Art. 25 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 76a (`NOR40201331`), § 77 (`NOR40148153`), § 78 (`NOR40153306`), § 80 (`NOR40148113`), Art. 25 (`NOR40182085`).

Zitate:
* **§ 76a VwGG:**
  * § 76a: „Die §§ 84 und 85 GOG gelten sinngemäß mit der Maßgabe, dass über behauptete Verletzungen solcher Rechte (Art. 133 Abs. 2a B-VG) ein Senat des Verwaltungsgerichtshofes nach den Bestimmungen dieses Bundesgesetzes entscheidet.“
* **§ 77 VwGG:**
  * § 77 Satz 1: „Soweit in diesem Bundesgesetz auf natürliche Personen bezogene Bezeichnungen nur in männlicher Form angeführt sind, beziehen sie sich auf Frauen und Männer in gleicher Weise.“
  * § 77 Satz 2: „Bei der Anwendung der Bezeichnung auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 78 VwGG:**
  * § 78: „Mit der Vollziehung des § 24a ist, soweit darin nicht anderes bestimmt ist, der Bundesminister für Finanzen betraut, mit der Vollziehung der sonstigen Bestimmungen dieses Bundesgesetzes, soweit in den §§ 49 und 54 bis 56 nicht anderes bestimmt ist, die Bundesregierung.“
* **§ 80 VwGG:**
  * § 80: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **Art. 25 VwGG (BGBl. I Nr. 50/2016):**
  * Art 25: „Dieses Gesetz wurde unter Einhaltung der Bestimmungen der Richtlinie (EU) 2015/1535 über ein Informationsverfahren auf dem Gebiet der technischen Vorschriften und der Vorschriften für die Dienste der Informationsgesellschaft (kodifizierter Text), ABl. Nr. L 241 vom 17.09.2015 S. 1, notifiziert (Notifikationsnummer: 2016/142/A).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text (§ 76a, § 77, § 78 und § 80: VwGH und OGH je kein Treffer; Art. 25 nicht abgefragt, die Notifikationsvorschrift hat keine Rechtsfolge, über die entschieden würde; VfGH nicht abgefragt). Keine Rechtssätze im Modell.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, da keine Rechtsprechung gefunden wurde.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 78: Wer die „sonstigen Bestimmungen“ vollzieht, wenn eine der Ausnahmen (§§ 49 und 54 bis 56) „nicht anderes bestimmt“, sagt § 78 nicht; das Modell lässt die Antwort für diese Paragraphen offen (`none`), weil die Bestimmung selbst das Organ nennt.
* § 80: Ob die Verweisung auch auf Verordnungen und Staatsverträge geht, sagt der Text nicht; er nennt nur Bundesgesetze.

## Befunde

* **Vollziehung (`vollziehung_beispiele`):** § 24a der Bundesminister für Finanzen; die sonstigen Bestimmungen die Bundesregierung; für die §§ 49 und 54 bis 56 bestimmt die Bestimmung selbst das Organ, das Modell sagt dazu nichts (`none`).
* **Datenschutz (`datenschutz_beispiele`):** Über behauptete Verletzungen der Datenschutzrechte entscheidet ein Senat; ohne behauptete Verletzung sagt § 76a nichts (`none`). Die sinngemäß geltenden §§ 84 und 85 GOG sind nicht Teil dieses Gesetzes und nicht modelliert.
* **Dynamische Verweisung (`fassung_beispiele`):** Maßgeblich ist die am Anwendungstag geltende Fassung; vor der ersten Fassung gibt es keine; am Tag des Inkrafttretens gilt die neue Fassung schon (Grenze beidseitig).

**Annahmen:**
* Die Fassungen eines anderen Bundesgesetzes sind eine Liste der Tage ihres Inkrafttretens, vom Aufrufer angegeben.
* Der Paragraph wird als Text geführt, damit „24a“ möglich ist.

## Nicht modelliert

* @nicht-modelliert p77/t1/satz1: Sprachliche Gleichbehandlung (männliche Bezeichnungen gelten für alle); Auslegungsregel ohne Rechenregel.
* @nicht-modelliert p77/t1/satz2: Pflicht, bei bestimmten Personen die geschlechtsspezifische Form zu verwenden; Formulierungsvorschrift ohne Rechtsfolge.
* @nicht-modelliert art25/t1: Vermerk über die Notifikation nach der Richtlinie (EU) 2015/1535 (Notifikationsnummer 2016/142/A); Feststellung über die Entstehung des Gesetzes, keine Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76a, 77, 78, 80, Art. 25 VwGG (Datenschutz, Vollziehung, dynamische Verweisung; zum Teil nur zitiert) | `vollziehung_beispiele`, `fassung_beispiele`

namespace AustrianLawLean.VwGG.Schlussbestimmungen

open AustrianLawLean.Grundlagen

/-! ## § 76a: Datenschutz -/

/-- Wer über behauptete Verletzungen der Datenschutzrechte entscheidet. -/
inductive Entscheider where
  /-- Ein Senat des Verwaltungsgerichtshofes nach den Bestimmungen des VwGG. -/
  | senat
  deriving DecidableEq, Repr

/-- Über behauptete Verletzungen der Rechte nach den §§ 84 und 85 GOG (Art. 133 Abs. 2a B-VG) entscheidet ein Senat; ohne behauptete
Verletzung sagt § 76a nichts (`none`).
@key p76a/t1 -/
def datenschutzEntscheider (verletzungBehauptet : Bool) : Option Entscheider :=
  if verletzungBehauptet then some .senat else none

/-! ## § 78: Vollziehung -/

/-- Wer mit der Vollziehung betraut ist. -/
inductive Organ where
  /-- Der Bundesminister für Finanzen. -/
  | finanzminister
  /-- Die Bundesregierung. -/
  | bundesregierung
  deriving DecidableEq, Repr

/-- Das mit der Vollziehung betraute Organ: § 24a der Bundesminister für Finanzen; die §§ 49 und 54 bis 56 bestimmen es
selbst (`none`); sonst die Bundesregierung.
@key p78/t1 -/
def vollziehung (paragraph : String) : Option Organ :=
  if paragraph == "24a" then some .finanzminister
  else if paragraph == "49" || paragraph == "54" || paragraph == "55" || paragraph == "56" then none
  else some .bundesregierung

/-! ## § 80: dynamische Verweisung -/

/-- Die jeweils geltende Fassung eines Bundesgesetzes am Anwendungstag: die jüngste mit Inkrafttreten bis einschließlich
zu diesem Tag; ohne solche keine (`none`).
@key p80/t1 -/
def geltendeFassung (fassungen : List Datum) (anwendungstag : Datum) : Option Datum :=
  fassungen.foldl
    (fun besser f =>
      if Datum.le f anwendungstag then
        match besser with
        | none => some f
        | some b => if Datum.le b f then some f else some b
      else besser)
    none

/-! ## Beispiele und Sätze -/

/-- Beispiel (beide Zweige): bei behaupteter Verletzung der Senat, sonst nichts. -/
theorem datenschutz_beispiele : datenschutzEntscheider true = some .senat ∧ datenschutzEntscheider false = none := by
  decide

/-- Beispiel (alle Zweige): § 24a, sonstige und die vier Ausnahmen; auch die Nachbarn 48 und 57. -/
theorem vollziehung_beispiele :
    vollziehung "24a" = some .finanzminister ∧ vollziehung "24" = some .bundesregierung ∧
    vollziehung "48" = some .bundesregierung ∧ vollziehung "49" = none ∧ vollziehung "54" = none ∧
    vollziehung "55" = none ∧ vollziehung "56" = none ∧ vollziehung "57" = some .bundesregierung := by
  decide

/-- Beispiel (Grenzen beidseitig): Fassungen vom 1. 1. 2020 und 1. 7. 2024; am Vortag der ersten keine, am Tag selbst die erste,
einen Tag vor der zweiten noch die erste, am Tag der zweiten die zweite; die Reihenfolge der Liste ist gleichgültig. -/
theorem fassung_beispiele :
    geltendeFassung [⟨2020, 1, 1⟩, ⟨2024, 7, 1⟩] ⟨2019, 12, 31⟩ = none ∧
    geltendeFassung [⟨2020, 1, 1⟩, ⟨2024, 7, 1⟩] ⟨2020, 1, 1⟩ = some ⟨2020, 1, 1⟩ ∧
    geltendeFassung [⟨2020, 1, 1⟩, ⟨2024, 7, 1⟩] ⟨2024, 6, 30⟩ = some ⟨2020, 1, 1⟩ ∧
    geltendeFassung [⟨2020, 1, 1⟩, ⟨2024, 7, 1⟩] ⟨2024, 7, 1⟩ = some ⟨2024, 7, 1⟩ ∧
    geltendeFassung [⟨2024, 7, 1⟩, ⟨2020, 1, 1⟩] ⟨2024, 7, 1⟩ = some ⟨2024, 7, 1⟩ ∧
    geltendeFassung [] ⟨2024, 7, 1⟩ = none := by
  decide

end AustrianLawLean.VwGG.Schlussbestimmungen
