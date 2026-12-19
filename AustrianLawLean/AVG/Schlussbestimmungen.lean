import AustrianLawLean.Grundlagen.Wertung


/-!
# Schlussbestimmungen: Verweisungen, sprachliche Gleichbehandlung, Vollziehung (§§ 80, 80a, 81 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 80 (`NOR12066832`), § 80a (`NOR40095847`), § 81 (`NOR40132479`).

Zitate:
* **§ 80 AVG:**
  * § 80: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 80a AVG:**
  * § 80a Satz 1: „Soweit sich die in diesem Bundesgesetz verwendeten Bezeichnungen auf natürliche Personen beziehen, gilt die gewählte Form für beide Geschlechter.“
  * § 80a Satz 2: „Bei der Anwendung dieser Bezeichnungen auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 81 AVG:**
  * § 81: „Mit der Vollziehung dieses Bundesgesetzes ist die Bundesregierung betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 80 (0 Treffer), § 80a (0), § 81 (0). Nicht abgefragt: VwGH und VfGH. „0 Treffer“ heißt nicht ‚keine Rechtsprechung‘. Das Modell enthält keinen Rechtsprechungssatz.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 80 sagt „anderer Bundesgesetze“; für Verweise auf Landesgesetze, Verordnungen oder Unionsrecht gibt er keine Regel. Das Modell liefert dafür `none`, nicht „festgeschriebene Fassung“ (`anzuwendendeFassung`).
* § 80a Satz 2 verlangt für „bestimmte natürliche Personen“ die „jeweils geschlechtsspezifische Form“; wie bei Personen zu verfahren ist, die sich weder dem weiblichen noch dem männlichen Geschlecht zuordnen oder bei denen es unbekannt ist, sagt der Text nicht. Das Modell liefert dafür `nichtGeregelt`.

## Befunde

* **Dynamische Verweisung (`verweis_beispiele`, `fassung_unabhaengig_vom_zeitpunkt`):** Verweise auf Bundesgesetze gelten in der jeweils geltenden Fassung, nicht in der Fassung bei Erlassung des Verweises; für andere Verweise sagt § 80 nichts.
* **Sprachliche Gleichbehandlung (`bezeichnung_beispiele`):** Die gewählte Form gilt für beide Geschlechter; auf bestimmte Personen ist die geschlechtsspezifische Form anzuwenden.

**Annahmen:**
* Die Fassung eines Bundesgesetzes ist hier ein beliebiger Wert `F`; welche Fassung gerade gilt, bringt der Aufrufer mit.
* Das Geschlecht einer bestimmten Person ist eine Tatsache des Aufrufers (`none`: weder weiblich noch männlich oder unbekannt).

## Nicht modelliert

* @nicht-modelliert p81/t1: Vollzugsklausel (Organisationsnorm: Betrauung der Bundesregierung mit der Vollziehung), keine Rechenregel und keine Voraussetzung. Nur zitiert.
* Die Frage, welche Bestimmungen anderer Bundesgesetze durch einen Verweis erfasst sind, die Fassungsgeschichte der verwiesenen Gesetze, die Geschlechtsangabe in Urkunden und Bescheiden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80, 80a, 81 AVG (Verweisungen, Bezeichnungen) | `verweis_beispiele`, `fassung_unabhaengig_vom_zeitpunkt`, `bezeichnung_beispiele`

namespace AustrianLawLean.AVG.Schlussbestimmungen

/-- § 80 AVG: Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden. Die Fassung `F` ist beliebig;
    `none`: § 80 regelt die Fassung nicht (Verweis auf anderes als ein Bundesgesetz).
    @key p80/t1 -/
def anzuwendendeFassung {F : Type} (zielIstBundesgesetz : Bool) (_fassungBeiErlassungDesVerweises fassungJetzt : F) : Option F :=
  if zielIstBundesgesetz then some fassungJetzt else none

/-- **Satz (Beispiele, beidseitig):** Verweis auf ein Bundesgesetz: die jetzige Fassung; sonst keine Regel. -/
theorem verweis_beispiele :
    anzuwendendeFassung true 1 2 = some 2 ∧ anzuwendendeFassung false 1 2 = none := by
  decide

/-- **Satz (unabhängig vom Zeitpunkt des Verweises):** Die Fassung bei Erlassung des Verweises spielt keine Rolle: Bei jeder Wahl gilt die jetzige. -/
theorem fassung_unabhaengig_vom_zeitpunkt {F : Type} (a b j : F) :
    anzuwendendeFassung true a j = anzuwendendeFassung true b j := rfl

/-- Das Geschlecht einer natürlichen Person (soweit der Text es unterscheidet). -/
inductive Geschlecht where
  /-- Weiblich. -/
  | weiblich
  /-- Männlich. -/
  | maennlich
  deriving DecidableEq, Repr

/-- Welche Form der Bezeichnung zu verwenden ist. -/
inductive Bezeichnung where
  /-- Die gewählte Form gilt für beide Geschlechter (Satz 1). -/
  | beideGeschlechter
  /-- Die geschlechtsspezifische Form der bestimmten Person (Satz 2). -/
  | formDes (g : Geschlecht)
  /-- Der Text regelt es nicht (Geschlecht unbekannt oder keines der beiden). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 80a AVG: Soweit sich die verwendeten Bezeichnungen auf natürliche Personen beziehen, gilt die gewählte Form für beide Geschlechter; bei der Anwendung auf bestimmte natürliche Personen ist
    die jeweils geschlechtsspezifische Form zu verwenden.
    @key p80a/t1/satz1
    @key p80a/t1/satz2 -/
def bezeichnung (bestimmtePerson : Bool) (geschlecht : Option Geschlecht) : Bezeichnung :=
  if !bestimmtePerson then .beideGeschlechter
  else match geschlecht with
    | some g => .formDes g
    | none => .nichtGeregelt

/-- **Satz (Beispiele, alle Ausgänge):** Allgemein beide Geschlechter; bei bestimmten Personen die eigene Form; ohne Zuordnung nicht geregelt. -/
theorem bezeichnung_beispiele :
    bezeichnung false none = .beideGeschlechter ∧ bezeichnung false (some .weiblich) = .beideGeschlechter ∧
    bezeichnung true (some .weiblich) = .formDes .weiblich ∧ bezeichnung true (some .maennlich) = .formDes .maennlich ∧
    bezeichnung true none = .nichtGeregelt := by
  decide

end AustrianLawLean.AVG.Schlussbestimmungen
