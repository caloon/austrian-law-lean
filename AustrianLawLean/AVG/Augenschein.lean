import AustrianLawLean.Grundlagen.Wertung

/-!
# Augenschein, mittelbare Beweisaufnahme und Amtshilfe (§§ 54, 55, 55a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 54 (`NOR12063044`), § 55 (`NOR12063045`), § 55a (`NOR40267269`).

Zitate:
* **§ 54 AVG:**
  * § 54: „Zur Aufklärung der Sache kann die Behörde auf Antrag oder von Amts wegen auch einen Augenschein, nötigenfalls mit Zuziehung von Sachverständigen, vornehmen.“
* **§ 55 AVG:**
  * § 55 Abs 1 Satz 1: „Die Behörde kann Beweisaufnahmen auch durch ersuchte oder beauftragte Verwaltungsbehörden oder einzelne dazu bestimmte amtliche Organe vornehmen lassen oder durch sonstige Erhebungen ersetzen oder ergänzen.“
  * § 55 Abs 1 Satz 2: „Insbesondere können Amtssachverständige außer dem Fall einer mündlichen Verhandlung mit der selbständigen Vornahme eines Augenscheines betraut werden.“
  * § 55 Abs 2: „Die Gerichte dürfen um die Aufnahme von Beweisen nur in den gesetzlich besonders bestimmten Fällen ersucht werden.“
* **§ 55a AVG:**
  * § 55a Satz 1: „Soweit dies für die Durchführung des Ermittlungsverfahrens erforderlich und nicht unverhältnismäßig ist, kann die Behörde die Kriminalpolizei, die Staatsanwaltschaften und die Gerichte um die Übermittlung von nach der Strafprozessordnung 1975 – StPO, BGBl. Nr. 631/1975, ermittelten personenbezogenen Daten ersuchen und die ihr übermittelten personenbezogenen Daten verarbeiten.“
  * § 55a Satz 2: „Ein solches Ersuchen hat alle erforderlichen Angaben, einschließlich des Zwecks der Datenverarbeitung, zu enthalten und ist zu begründen.“
  * § 55a Satz 3: „Dem Ersuchen ist ehestmöglich zu entsprechen oder es sind entgegenstehende Hindernisse unverzüglich bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: §§ 54, 55 und 55a (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter „AVG §54“, „AVG §55“ und „AVG §55a“ im RIS (Justiz) nichts verzeichnet ist.

## Spannungen

Keine belegte Spannung (keine Rechtsprechung abgefragt gefunden).

## Befunde

* **Selbständiger Augenschein (`selbstaendiger_augenschein`):** Amtssachverständige können mit dem selbständigen Augenschein betraut werden, außer in einer mündlichen Verhandlung; für die Verhandlung gibt der Satz kein Ergebnis (`offen`).
* **Ersuchen an Gerichte (`gericht_nur_besonders_bestimmt`):** Gerichte dürfen nur in den gesetzlich besonders bestimmten Fällen um Beweisaufnahme ersucht werden.
* **Datenübermittlung (`daten_ersuchen`, `ersuchen_inhalt`):** Die Behörde kann Kriminalpolizei, Staatsanwaltschaften und Gerichte um Übermittlung der nach der StPO ermittelten personenbezogenen Daten ersuchen, soweit erforderlich und nicht unverhältnismäßig; das Ersuchen nennt alle Angaben einschließlich des Zwecks und ist begründet.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob andere als die in § 55a genannten Stellen auf Grund anderer Vorschriften ersucht werden können, sagt § 55a nicht; das Modell gibt dafür `offen` (`daten_ersuchen`).
* Ob „erforderlich und nicht unverhältnismäßig“ eine Teilung der Daten verlangt (soweit), sagt der Text nicht; das Modell prüft nur, ob das Ersuchen insgesamt erforderlich und verhältnismäßig ist.

**Annahmen:**
* Erforderlichkeit und Unverhältnismäßigkeit sind Wertungen mit der Voreinstellung offen.

## Nicht modelliert

* @nicht-modelliert p54/t1: Ermessensnorm („kann“); die einzige Voraussetzung („zur Aufklärung der Sache“) ist selbst die Wertung der Behörde, eine Rechenregel gibt es nicht.
* @nicht-modelliert p55/abs1/satz1: Befugnis, Beweisaufnahmen durch ersuchte oder beauftragte Behörden vornehmen zu lassen oder durch Erhebungen zu ersetzen oder zu ergänzen („kann“), ohne messbare Voraussetzung.
* @nicht-modelliert p55a/t1/satz3: Pflicht, dem Ersuchen „ehestmöglich“ zu entsprechen oder Hindernisse „unverzüglich“ bekannt zu geben; die Fristen sind unbestimmt, ein Maßstab fehlt.
* Die Durchführung des Augenscheins im Einzelnen, die Wahrung von Geheimnissen (§ 40 Abs 2, siehe `AVG.MuendlicheVerhandlung`) und der Datenschutz bei der Verarbeitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 55, 55a AVG (selbständiger Augenschein, Ersuchen an Gerichte, Datenübermittlung durch Kriminalpolizei, Staatsanwaltschaften und Gerichte) | `selbstaendiger_augenschein`, `gericht_nur_besonders_bestimmt`, `daten_ersuchen`, `ersuchen_inhalt`

namespace AustrianLawLean.AVG.Augenschein

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 55 Abs 1 Satz 2: Amtssachverständige können außer in einer mündlichen Verhandlung mit der selbständigen Vornahme eines
    Augenscheins betraut werden. `ja`: außerhalb einer mündlichen Verhandlung möglich; `offen`: in einer mündlichen Verhandlung
    schließt der Satz es nicht aus, regelt aber auch nichts anderes; ein Ergebnis gibt der Satz dort nicht.
    @key p55/abs1/satz2 -/
def selbstaendigerAugenscheinMoeglich (inMuendlicherVerhandlung : Bool) : Wertung :=
  if inMuendlicherVerhandlung then offen else ja

/-- § 55 Abs 2: Die Gerichte dürfen um die Aufnahme von Beweisen nur in den gesetzlich besonders bestimmten Fällen ersucht
    werden. `ja`: zulässig; `nein`: nach dem AVG nicht.
    @key p55/abs2 -/
def gerichtErsuchenZulaessig (gesetzlichBesondersBestimmt : Bool) : Wertung := ofBool gesetzlichBesondersBestimmt

/-- Die Stelle, die um Übermittlung von Daten ersucht wird. -/
inductive Adressat where
  /-- Kriminalpolizei. -/
  | kriminalpolizei
  /-- Staatsanwaltschaft. -/
  | staatsanwaltschaft
  /-- Gericht. -/
  | gericht
  /-- Eine andere Stelle: von § 55a nicht erfasst. -/
  | andere
  deriving DecidableEq, Repr

/-- § 55a Satz 1: Soweit dies für die Durchführung des Ermittlungsverfahrens erforderlich und nicht unverhältnismäßig ist, kann die
    Behörde Kriminalpolizei, Staatsanwaltschaften und Gerichte um die Übermittlung von nach der StPO ermittelten personenbezogenen
    Daten ersuchen. Für andere Stellen sagt § 55a nichts: offen.
    @key p55a/t1/satz1 -/
def datenErsuchenMoeglich (adressat : Adressat) (erforderlich unverhaeltnismaessig : Wertung) : Wertung :=
  match adressat with
  | .andere => offen
  | _ => und erforderlich (nicht unverhaeltnismaessig)

/-- § 55a Satz 2: Das Ersuchen enthält alle erforderlichen Angaben einschließlich des Zwecks der Datenverarbeitung und ist begründet.
    @key p55a/t1/satz2 -/
def ersuchenInhaltOk (alleAngaben zweckAngegeben begruendet : Bool) : Bool := alleAngaben && zweckAngegeben && begruendet

theorem selbstaendiger_augenschein :
    selbstaendigerAugenscheinMoeglich false = ja ∧ selbstaendigerAugenscheinMoeglich true = offen := by decide

theorem gericht_nur_besonders_bestimmt :
    gerichtErsuchenZulaessig true = ja ∧ gerichtErsuchenZulaessig false = nein := by decide

/-- Die drei genannten Stellen: erforderlich und nicht unverhältnismäßig; andere Stellen offen; ein feststehender Mangel schlägt
    ein offenes Merkmal. -/
theorem daten_ersuchen :
    datenErsuchenMoeglich .gericht .ja .nein = ja ∧ datenErsuchenMoeglich .kriminalpolizei .ja .ja = nein ∧
    datenErsuchenMoeglich .staatsanwaltschaft .nein .offen = nein ∧ datenErsuchenMoeglich .gericht .ja .offen = offen ∧
    datenErsuchenMoeglich .andere .ja .nein = offen := by decide

theorem ersuchen_inhalt :
    ersuchenInhaltOk true true true = true ∧ ersuchenInhaltOk false true true = false ∧
    ersuchenInhaltOk true false true = false ∧ ersuchenInhaltOk true true false = false := by decide

end AustrianLawLean.AVG.Augenschein
