import AustrianLawLean.ABGB.Eigentum
import AustrianLawLean.ABGB.RedlichkeitBesitzer
import AustrianLawLean.ABGB.MuendelgeldAnlage
import AustrianLawLean.Grundlagen.Wertung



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
* § 466d sagt „genügt für die Redlichkeit“. Das Modell liest es als hinreichende Bedingung: Wer an die Befugnis des Pfandgläubigers glaubt, ist redlich (`genuegt`). Ob in anderen Fällen Redlichkeit nach §§ 367 und 368 besteht, sagt § 466d nicht (`keineAussage`); der Ausgangstyp hat kein „unredlich“. „Guter Glaube“ ist ein unbestimmter Rechtsbegriff und im Modell eine Wertung der Eingabe; ist sie offen, bleibt das Ergebnis offen (`offener_guter_glaube_offen`).
* § 466d nennt als Voraussetzung nur die außergerichtliche Verwertung; für die gerichtliche Verwertung regelt der Paragraph nichts.
* § 466e Abs 1 nennt nur Inhaber- und Orderpapiere; für andere Papiere (etwa Namenspapiere) gilt Abs 1 nach seinem Wortlaut nicht (`darfKuendigenUndEinziehen` liefert `keineAussage`). Abs 2 spricht vom „verpfändeten Papier“; das Modell bezieht ihn auf die Papiere des Abs 1 (`darfVorFaelligkeitEinziehen` mit dem Papier).
* § 466e Abs 2 Satz 1: Das Modell liest „bereits fällig“ als Fälligkeit der Papierforderung und „noch nicht fällig“ als Fälligkeit der gesicherten Forderung. Ist die gesicherte Forderung schon fällig, ist Abs 2 nach seinem Wortlaut nicht einschlägig (`keine_folge_ohne_vorfaelligkeit`). Satz 2 („In diesem Fall“) und Satz 3 gelten nur für die Einziehung nach Satz 1; das Modell führt sie als Ausgang `Einziehungsfolge`.
* § 466e Abs 2 Satz 3: Welche Bestimmungen über die Anlegung von Mündelgeld gelten, ergibt sich aus den §§ 215 ff; das Modell hält nur fest, dass diese Pflicht bei Geld entsteht (`pfandrechtAnLeistungUndVeranlagung`).

## Befunde

* **§ 466d: Bei außergerichtlicher Verwertung genügt der gute Glaube des Erwerbers in die Befugnis des Pfandgläubigers für seine Redlichkeit (`redlichkeit466d_gdw`); ist der gute Glaube offen, bleibt das Ergebnis offen (`offener_guter_glaube_offen`); § 466d kennt keinen Ausgang „unredlich“.**
* **§ 466e Abs 1: Kündigen und Einziehen darf der Pfandgläubiger bei Inhaber- und Orderpapieren (`einziehung_nur_inhaber_order`).**
* **§ 466e Abs 2: Er darf bei Inhaber- und Orderpapieren einziehen, wenn die Papierforderung fällig, die gesicherte Forderung aber noch nicht fällig ist (`einziehung_vor_faelligkeit_gdw`); er erwirbt ein Pfandrecht an der Leistung, bei Geld mit der Pflicht zur Veranlagung nach den Regeln über Mündelgeld (`folge_bei_einziehung`, `keine_folge_ohne_vorfaelligkeit`).**

**Annahmen:** (1) Alle Tatsachen (außergerichtliche Verwertung, guter Glaube, Art des Papiers, Fälligkeiten, Geldleistung) sind Eingaben ohne Voreinstellung. (2) `keineAussage` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt weder „nicht berechtigt“ noch „unredlich“. (3) Ob der Erwerber tatsächlich gutgläubig ist, entscheidet das Modell nicht; es ist eine Wertung der Eingabe.

## Nicht modelliert

* § 466d: Wann der gute Glaube vorliegt (Maßstab der Sorgfalt), die Redlichkeit nach §§ 367 und 368 im Einzelnen und der Erwerb vom Nichtberechtigten.
* § 466e: Welche Papiere Inhaber- oder Orderpapiere sind, wann eine Kündigung erforderlich ist und wie die Forderung eingezogen wird, die Rechte des Papierschuldners, die Veranlagung nach den §§ 215 ff im Einzelnen.
* Die gesamte Rechtsprechung: Zu beiden Paragraphen gibt es keinen Rechtssatz im RIS (0 Treffer in der Abfrage vom 15. 12. 2026).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 466d, 466e ABGB (Redlichkeit des Pfanderwerbers, Einziehung bei Inhaber- und Orderpapieren) | `redlichkeit466d_gdw`, `offener_guter_glaube_offen`, `einziehung_nur_inhaber_order`, `einziehung_vor_faelligkeit_gdw`, `keine_folge_ohne_vorfaelligkeit`

namespace AustrianLawLean.ABGB.PfandErwerberRedlichkeitWertpapier

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ausgang der Frage nach der Redlichkeit des Erwerbers (§ 466d). -/
inductive Redlichkeit466d where
  /-- § 466d: Die Redlichkeit des Erwerbers (§§ 367 und 368) ist gegeben; der gute Glaube in die Befugnis des Pfandgläubigers genügt. -/
  | genuegt
  /-- § 466d trifft keine Aussage (keine außergerichtliche Verwertung oder kein guter Glaube in die Befugnis): Das ist kein „unredlich“. -/
  | keineAussage
  /-- Offen, weil die Wertung, ob der Erwerber in die Befugnis gutgläubig war, offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 466d ABGB: Verwertet der Pfandgläubiger die Sache außergerichtlich als Pfand, genügt für die Redlichkeit des Erwerbers (§§ 367 und 368) der
    gute Glaube in die Befugnis des Pfandgläubigers, über die Sache zu verfügen (`genuegt`). „Guter Glaube“ ist ein unbestimmter Rechtsbegriff und eine Wertung
    der Eingabe; ist sie offen, bleibt das Ergebnis offen. Ohne außergerichtliche Verwertung oder bei verneintem guten Glauben trifft § 466d keine Aussage
    (`keineAussage`): Das ist kein „unredlich“; § 466d kennt keinen Ausgang „unredlich“. -/
def redlichkeitGenuegt466d (aussergerichtlicheVerwertung : Bool) (gutGlaubeInBefugnis : Wertung) : Redlichkeit466d :=
  if !aussergerichtlicheVerwertung then .keineAussage
  else match gutGlaubeInBefugnis with
    | ja => .genuegt
    | nein => .keineAussage
    | offen => .offen

/-- Die Art des verpfändeten Wertpapiers (§ 466e Abs 1). -/
inductive Papier where
  /-- Inhaberpapier. -/
  | inhaber
  /-- Orderpapier. -/
  | order
  /-- Jedes andere Papier (etwa ein Namenspapier). -/
  | andere
  deriving DecidableEq, Repr

/-- Ausgang der Frage nach der Befugnis des Pfandgläubigers (§ 466e). -/
inductive Befugnis466e where
  /-- Der Pfandgläubiger ist berechtigt. -/
  | berechtigt
  /-- § 466e regelt den Fall nicht (anderes Papier oder Voraussetzung nicht erfüllt): Das heißt nicht „nicht berechtigt“. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 466e Abs 1 ABGB: Besteht das Pfandrecht an einem Inhaber- oder Orderpapier, ist der Pfandgläubiger berechtigt, eine etwa erforderliche
    Kündigung vorzunehmen und die Forderung aus dem Wertpapier einzuziehen (`berechtigt`). Für andere Papiere regelt § 466e Abs 1 nichts (`keineAussage`). -/
def darfKuendigenUndEinziehen (p : Papier) : Befugnis466e :=
  match p with
  | .inhaber => .berechtigt
  | .order => .berechtigt
  | .andere => .keineAussage

/-- § 466e Abs 2 Satz 1 ABGB: Ist die Forderung aus dem verpfändeten Papier (Inhaber- oder Orderpapier, Abs 1) bereits fällig, kann der Pfandgläubiger sie auch
    einziehen, wenn die gesicherte Forderung noch nicht fällig ist (`berechtigt`). Andernfalls regelt Abs 2 die Einziehung nicht (`keineAussage`). -/
def darfVorFaelligkeitEinziehen (p : Papier) (papierforderungFaellig gesicherteForderungFaellig : Bool) : Befugnis466e :=
  if darfKuendigenUndEinziehen p = .berechtigt && papierforderungFaellig && !gesicherteForderungFaellig then .berechtigt else .keineAussage

/-- Was bei der Einziehung vor Fälligkeit der gesicherten Forderung folgt (§ 466e Abs 2 Sätze 2 und 3). -/
inductive Einziehungsfolge where
  /-- Abs 2 ordnet keine Folge an (Einziehung vor Fälligkeit nicht nach Abs 2). -/
  | keineAussage
  /-- „erwirbt der Pfandgläubiger ein Pfandrecht an der erhaltenen Leistung“ (Satz 2); besteht die Leistung nicht in Geld, folgt nichts weiter. -/
  | pfandrechtAnLeistung
  /-- Satz 2 und Satz 3: Pfandrecht an der Leistung, und besteht sie in Geld, ist der Betrag nach den Bestimmungen über die Anlegung von Mündelgeld zu veranlagen. -/
  | pfandrechtAnLeistungUndVeranlagung
  deriving DecidableEq, Repr

/-- § 466e Abs 2 ABGB Sätze 2 und 3: Zieht der Pfandgläubiger nach Satz 1 vor der Fälligkeit der gesicherten Forderung ein, erwirbt er ein Pfandrecht an der
    erhaltenen Leistung; besteht sie in Geld, hat er den Betrag nach den Bestimmungen über die Anlegung von Mündelgeld zu veranlagen. -/
def folgeDerEinziehung (p : Papier) (papierforderungFaellig gesicherteForderungFaellig leistungInGeld : Bool) : Einziehungsfolge :=
  if darfVorFaelligkeitEinziehen p papierforderungFaellig gesicherteForderungFaellig = .berechtigt then
    (if leistungInGeld then .pfandrechtAnLeistungUndVeranlagung else .pfandrechtAnLeistung)
  else .keineAussage

/-- **Befund (§ 466d):** Bei außergerichtlicher Verwertung genügt der gute Glaube in die Befugnis des Pfandgläubigers für die Redlichkeit des Erwerbers;
    ohne außergerichtliche Verwertung oder ohne diesen guten Glauben sagt § 466d nichts. -/
theorem redlichkeit466d_gdw (a : Bool) (g : Wertung) :
    redlichkeitGenuegt466d a g = .genuegt ↔ (a = true ∧ g = ja) := by
  cases a <;> cases g <;> simp [redlichkeitGenuegt466d]

/-- **Befund (§ 466d):** Ist offen, ob der Erwerber gutgläubig war, bleibt die Redlichkeit offen; ohne außergerichtliche Verwertung steht fest, dass § 466d nichts
    sagt (feststehend schlägt offen). -/
theorem offener_guter_glaube_offen (a : Bool) :
    redlichkeitGenuegt466d true offen = .offen ∧ redlichkeitGenuegt466d false offen = .keineAussage ∧
      redlichkeitGenuegt466d a nein = .keineAussage := by
  cases a <;> decide

/-- **Befund (§ 466e Abs 1):** Nur bei Inhaber- und Orderpapieren ist der Pfandgläubiger zur Kündigung und Einziehung berechtigt. -/
theorem einziehung_nur_inhaber_order (p : Papier) :
    darfKuendigenUndEinziehen p = .berechtigt ↔ (p = .inhaber ∨ p = .order) := by
  cases p <;> simp [darfKuendigenUndEinziehen]

/-- **Befund (§ 466e Abs 2):** Die Einziehung vor Fälligkeit setzt ein Inhaber- oder Orderpapier voraus, dessen Forderung fällig ist; die gesicherte Forderung
    darf noch nicht fällig sein. -/
theorem einziehung_vor_faelligkeit_gdw (p : Papier) (a b : Bool) :
    darfVorFaelligkeitEinziehen p a b = .berechtigt ↔ ((p = .inhaber ∨ p = .order) ∧ a = true ∧ b = false) := by
  cases p <;> cases a <;> cases b <;> simp [darfVorFaelligkeitEinziehen, darfKuendigenUndEinziehen]

/-- **Befund (§ 466e Abs 2):** Bei der Einziehung vor Fälligkeit entsteht ein Pfandrecht an der Leistung; nur bei Geld kommt die Veranlagungspflicht nach den
    Regeln über Mündelgeld hinzu. -/
theorem folge_bei_einziehung (p : Papier) (hp : p ≠ .andere) :
    folgeDerEinziehung p true false true = .pfandrechtAnLeistungUndVeranlagung ∧
      folgeDerEinziehung p true false false = .pfandrechtAnLeistung := by
  cases p <;> simp_all [folgeDerEinziehung, darfVorFaelligkeitEinziehen, darfKuendigenUndEinziehen]

/-- **Befund (§ 466e):** Ist die Papierforderung nicht fällig, die gesicherte Forderung schon fällig oder das Papier weder Inhaber- noch Orderpapier, ordnet
    Abs 2 keine Folge an. -/
theorem keine_folge_ohne_vorfaelligkeit (p : Papier) (g : Bool) :
    folgeDerEinziehung p false false g = .keineAussage ∧ folgeDerEinziehung p true true g = .keineAussage ∧
      folgeDerEinziehung .andere true false g = .keineAussage := by
  cases p <;> simp [folgeDerEinziehung, darfVorFaelligkeitEinziehen, darfKuendigenUndEinziehen]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_pfand_redlichkeit_papier :
    redlichkeitGenuegt466d true ja = .genuegt ∧ redlichkeitGenuegt466d true nein = .keineAussage ∧
    redlichkeitGenuegt466d true offen = .offen ∧ redlichkeitGenuegt466d false ja = .keineAussage ∧
    darfKuendigenUndEinziehen .inhaber = .berechtigt ∧ darfKuendigenUndEinziehen .order = .berechtigt ∧
    darfKuendigenUndEinziehen .andere = .keineAussage ∧
    darfVorFaelligkeitEinziehen .inhaber true false = .berechtigt ∧ darfVorFaelligkeitEinziehen .order true false = .berechtigt ∧
    darfVorFaelligkeitEinziehen .inhaber false false = .keineAussage ∧
    darfVorFaelligkeitEinziehen .inhaber true true = .keineAussage ∧ darfVorFaelligkeitEinziehen .andere true false = .keineAussage ∧
    folgeDerEinziehung .inhaber true false true = .pfandrechtAnLeistungUndVeranlagung ∧
    folgeDerEinziehung .order true false false = .pfandrechtAnLeistung ∧
    folgeDerEinziehung .inhaber true true true = .keineAussage := by
  decide

end AustrianLawLean.ABGB.PfandErwerberRedlichkeitWertpapier
