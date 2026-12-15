

/-!
# Pfandrecht: Redlichkeit des Erwerbers bei außergerichtlicher Verwertung und Einziehung bei Wertpapieren (§§ 466d, 466e ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 466d (`NOR40070102`), § 466e (`NOR40070103`). Die Redlichkeit nach §§ 367 und 368 steht in `ABGB.Eigentum` und `ABGB.RedlichkeitBesitzer`, die Anlegung von Mündelgeld (§§ 215 ff), auf die § 466e verweist, in `ABGB.MuendelgeldAnlage`. Die außergerichtliche Verwertung selbst (§§ 460a bis 466c) und das Pfandrecht an Wertpapieren davor sind nicht Teil dieses Moduls.

Zitate:
* **§ 466d ABGB:** „Wenn der Pfandgläubiger die Sache außergerichtlich als Pfand verwertet, genügt für die Redlichkeit des Erwerbers (§§ 367 und 368) der gute Glaube in die Befugnis des Pfandgläubigers, über die Sache zu verfügen.“
* **§ 466e ABGB:** „(1) Besteht das Pfandrecht an einem Inhaber- oder Orderpapier, so ist der Pfandgläubiger berechtigt, eine etwa erforderliche Kündigung vorzunehmen und die Forderung aus dem Wertpapier einzuziehen. (2) Ist die Forderung aus dem verpfändeten Papier bereits fällig, so kann der Pfandgläubiger diese auch dann einziehen, wenn die gesicherte Forderung noch nicht fällig ist. In diesem Fall erwirbt der Pfandgläubiger ein Pfandrecht an der erhaltenen Leistung. Besteht die Leistung in Geld, so hat der Pfandgläubiger den erhaltenen Betrag nach den Bestimmungen über die Anlegung von Mündelgeld zu veranlagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text: § 466d (0 Treffer), § 466e (0 Treffer). Nicht abgefragt: VwGH und VfGH. Es gibt also keinen Rechtssatz zu diesen beiden Paragraphen; das Modell setzt nur den Wortlaut um.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 466d sagt „genügt für die Redlichkeit“. Das Modell liest es als hinreichende Bedingung: Wer an die Befugnis des Pfandgläubigers glaubt, ist redlich (`some true`). Ob in anderen Fällen Redlichkeit nach §§ 367 und 368 besteht, sagt § 466d nicht (`none`); es ist kein „unredlich“ (`nie_unredlich`).
* § 466d nennt als Voraussetzung nur die außergerichtliche Verwertung; für die gerichtliche Verwertung regelt der Paragraph nichts.
* § 466e Abs 1 nennt nur Inhaber- und Orderpapiere; für andere Papiere (etwa Namenspapiere) gilt Abs 1 nach seinem Wortlaut nicht (`darfKuendigenUndEinziehen` liefert `none`).
* § 466e Abs 2 Satz 1: Das Modell liest „bereits fällig“ als Fälligkeit der Papierforderung und „noch nicht fällig“ als Fälligkeit der gesicherten Forderung. Ist die gesicherte Forderung schon fällig, ist Abs 2 nach seinem Wortlaut nicht einschlägig (`keine_folge_ohne_vorfaelligkeit`).
* § 466e Abs 2 Satz 3: Welche Bestimmungen über die Anlegung von Mündelgeld gelten, ergibt sich aus den §§ 215 ff; das Modell hält nur fest, dass diese Pflicht bei Geld entsteht (`veranlagungNachMuendelgeld`).

## Befunde

* **§ 466d: Bei außergerichtlicher Verwertung steht die Redlichkeit des Erwerbers fest, wenn er an die Befugnis des Pfandgläubigers glaubt (`redlichkeit466d_gdw`); § 466d spricht nie ein „unredlich“ aus (`nie_unredlich`).**
* **§ 466e Abs 1: Kündigen und Einziehen darf der Pfandgläubiger bei Inhaber- und Orderpapieren (`einziehung_nur_inhaber_order`).**
* **§ 466e Abs 2: Er darf einziehen, wenn die Papierforderung fällig, die gesicherte Forderung aber noch nicht fällig ist (`einziehung_vor_faelligkeit_gdw`); er erwirbt ein Pfandrecht an der Leistung, bei Geld mit der Pflicht zur Veranlagung nach den Regeln über Mündelgeld (`folge_bei_einziehung`, `keine_folge_ohne_vorfaelligkeit`).**

**Annahmen:** (1) Alle Tatsachen (außergerichtliche Verwertung, guter Glaube, Art des Papiers, Fälligkeiten, Geldleistung) sind Eingaben ohne Voreinstellung. (2) `none` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt weder „nicht berechtigt“ noch „unredlich“. (3) Ob der Erwerber tatsächlich gutgläubig ist, ist Tatfrage und nicht modelliert.

## Nicht modelliert

* § 466d: Wann der gute Glaube vorliegt (Maßstab der Sorgfalt), die Redlichkeit nach §§ 367 und 368 im Einzelnen und der Erwerb vom Nichtberechtigten.
* § 466e: Welche Papiere Inhaber- oder Orderpapiere sind, wann eine Kündigung erforderlich ist und wie die Forderung eingezogen wird, die Rechte des Papierschuldners, die Veranlagung nach den §§ 215 ff im Einzelnen.
* Die gesamte Rechtsprechung: Zu beiden Paragraphen gibt es keinen Rechtssatz im RIS (0 Treffer in der Abfrage vom 15. 12. 2026).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.PfandErwerberRedlichkeitWertpapier

/-- § 466d ABGB: Verwertet der Pfandgläubiger die Sache außergerichtlich als Pfand, genügt für die Redlichkeit des Erwerbers (§§ 367 und 368) der
    gute Glaube in die Befugnis des Pfandgläubigers, über die Sache zu verfügen (`some true`: die Redlichkeit steht fest). Sonst trifft § 466d
    keine Aussage (`none`): Das ist kein „unredlich“. -/
def redlichkeitGenuegt466d (aussergerichtlicheVerwertung gutGlaubeInBefugnis : Bool) : Option Bool :=
  if aussergerichtlicheVerwertung && gutGlaubeInBefugnis then some true else none

/-- Die Art des verpfändeten Wertpapiers (§ 466e Abs 1). -/
inductive Papier where
  /-- Inhaberpapier. -/
  | inhaber
  /-- Orderpapier. -/
  | order
  /-- Jedes andere Papier (etwa ein Namenspapier). -/
  | andere
  deriving DecidableEq, Repr

/-- § 466e Abs 1 ABGB: Besteht das Pfandrecht an einem Inhaber- oder Orderpapier, ist der Pfandgläubiger berechtigt, eine etwa erforderliche
    Kündigung vorzunehmen und die Forderung aus dem Wertpapier einzuziehen (`some true`). Für andere Papiere regelt § 466e Abs 1 nichts (`none`). -/
def darfKuendigenUndEinziehen (p : Papier) : Option Bool :=
  match p with
  | .inhaber => some true
  | .order => some true
  | .andere => none

/-- Was der Pfandgläubiger nach § 466e Abs 2 erhält. -/
structure Einziehungsfolge where
  /-- „In diesem Fall erwirbt der Pfandgläubiger ein Pfandrecht an der erhaltenen Leistung.“ -/
  pfandrechtAnLeistung : Bool
  /-- Besteht die Leistung in Geld: Veranlagung nach den Bestimmungen über die Anlegung von Mündelgeld (`some true`); sonst keine Aussage (`none`). -/
  veranlagungNachMuendelgeld : Option Bool
  deriving DecidableEq, Repr

/-- § 466e Abs 2 ABGB: Ist die Forderung aus dem verpfändeten Papier bereits fällig, kann der Pfandgläubiger sie auch einziehen, wenn die gesicherte
    Forderung noch nicht fällig ist (`some true`). Andernfalls regelt Abs 2 die Einziehung nicht (`none`). -/
def darfVorFaelligkeitEinziehen (papierforderungFaellig gesicherteForderungFaellig : Bool) : Option Bool :=
  if papierforderungFaellig && !gesicherteForderungFaellig then some true else none

/-- § 466e Abs 2 ABGB Sätze 2 und 3: Zieht der Pfandgläubiger vor der Fälligkeit der gesicherten Forderung ein, erwirbt er ein Pfandrecht an der
    erhaltenen Leistung; besteht sie in Geld, hat er den Betrag nach den Bestimmungen über die Anlegung von Mündelgeld zu veranlagen. -/
def folgeDerEinziehung (papierforderungFaellig gesicherteForderungFaellig leistungInGeld : Bool) : Option Einziehungsfolge :=
  if papierforderungFaellig && !gesicherteForderungFaellig then
    some ⟨true, if leistungInGeld then some true else none⟩
  else none

/-- **Befund (§ 466d):** Bei außergerichtlicher Verwertung steht die Redlichkeit des Erwerbers fest, wenn er an die Befugnis des Pfandgläubigers
    glaubt; ohne außergerichtliche Verwertung oder ohne diesen guten Glauben sagt § 466d nichts. -/
theorem redlichkeit466d_gdw (a g : Bool) :
    redlichkeitGenuegt466d a g = some true ↔ (a = true ∧ g = true) := by
  cases a <;> cases g <;> simp [redlichkeitGenuegt466d]

/-- **Befund (§ 466d):** § 466d spricht nie ein „unredlich“ aus: Das Ergebnis ist nie `some false`. -/
theorem nie_unredlich (a g : Bool) : redlichkeitGenuegt466d a g ≠ some false := by
  cases a <;> cases g <;> simp [redlichkeitGenuegt466d]

/-- **Befund (§ 466e Abs 1):** Nur bei Inhaber- und Orderpapieren ist der Pfandgläubiger zur Kündigung und Einziehung berechtigt. -/
theorem einziehung_nur_inhaber_order (p : Papier) :
    darfKuendigenUndEinziehen p = some true ↔ (p = .inhaber ∨ p = .order) := by
  cases p <;> simp [darfKuendigenUndEinziehen]

/-- **Befund (§ 466e Abs 2):** Die Einziehung vor Fälligkeit hängt von der Fälligkeit der Papierforderung ab; die gesicherte Forderung darf noch
    nicht fällig sein. -/
theorem einziehung_vor_faelligkeit_gdw (a b : Bool) :
    darfVorFaelligkeitEinziehen a b = some true ↔ (a = true ∧ b = false) := by
  cases a <;> cases b <;> simp [darfVorFaelligkeitEinziehen]

/-- **Befund (§ 466e Abs 2):** Bei der Einziehung vor Fälligkeit entsteht ein Pfandrecht an der Leistung; Geld ist nach den Regeln über Mündelgeld
    zu veranlagen, andere Leistungen nicht. -/
theorem folge_bei_einziehung (g : Bool) :
    folgeDerEinziehung true false g = some ⟨true, if g then some true else none⟩ := by
  simp [folgeDerEinziehung]

/-- **Befund (§ 466e Abs 2):** Ist die Papierforderung nicht fällig oder die gesicherte Forderung schon fällig, ordnet Abs 2 keine Folge an. -/
theorem keine_folge_ohne_vorfaelligkeit (g : Bool) :
    folgeDerEinziehung false false g = none ∧ folgeDerEinziehung true true g = none := by
  simp [folgeDerEinziehung]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_pfand_redlichkeit_papier :
    redlichkeitGenuegt466d true true = some true ∧ redlichkeitGenuegt466d true false = none ∧
    redlichkeitGenuegt466d false true = none ∧
    darfKuendigenUndEinziehen .inhaber = some true ∧ darfKuendigenUndEinziehen .order = some true ∧
    darfKuendigenUndEinziehen .andere = none ∧
    darfVorFaelligkeitEinziehen true false = some true ∧ darfVorFaelligkeitEinziehen false false = none ∧
    darfVorFaelligkeitEinziehen true true = none ∧
    folgeDerEinziehung true false true = some ⟨true, some true⟩ ∧
    folgeDerEinziehung true false false = some ⟨true, none⟩ ∧
    folgeDerEinziehung true true true = none := by
  decide

end AustrianLawLean.ABGB.PfandErwerberRedlichkeitWertpapier
