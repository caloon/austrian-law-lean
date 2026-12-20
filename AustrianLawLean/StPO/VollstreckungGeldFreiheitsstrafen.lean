import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Vollstreckung von Geld- und Freiheitsstrafen (§ 90 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 90 (`NOR40050549`).
Die Beugemittel (Geldstrafe bis 10 000 Euro, Freiheitsstrafe bis sechs Wochen) und die Ordnungsstrafen, auf deren Vollzug Abs 3 verweist, stehen in `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen` (§§ 93, 94).

Das Modul rechnet, **wie das Gericht eine uneinbringliche Geldstrafe erledigt** (neu bemessen oder in eine Ersatzfreiheitsstrafe von höchstens acht Tagen umwandeln, Abs 2) und **auf welche Freiheitsentziehungen das Strafvollzugsgesetz sinngemäß anzuwenden ist** (Abs 3).

* **§ 90 StPO:**
  * § 90 Abs 1: „Alle Geldstrafen fließen dem Bund zu.“
  * § 90 Abs 2: „Ist eine nach diesem Gesetz ausgesprochene Geldstrafe ganz oder teilweise uneinbringlich, so hat das Gericht sie in berücksichtigungswürdigen Fällen neu zu bemessen, sonst aber in eine Ersatzfreiheitsstrafe bis zu acht Tagen umzuwandeln.“
  * § 90 Abs 3: „Auf den Vollzug von Ersatzfreiheitsstrafen nach Abs. 2 und der in diesem Gesetz angedrohten Freiheitsstrafen und der Beugehaft sind die Bestimmungen des Strafvollzugsgesetzes über den Vollzug von Freiheitsstrafen, deren Strafzeit drei Monate nicht übersteigt, sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 90 (16 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen 6 Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: alle zehn Rechtssätze (RS0119781, RS0034889, RS0097191, RS0097218, RS0103988, RS0072720, RS0097453, RS0096035, RS0091628, RS0097451). Sie betreffen den § 90 in der **früheren Gliederung** (Einstellung des Verfahrens durch die Staatsanwaltschaft, Verfolgungsverzicht, Wiederaufnahme, Strafverfügung); die heutige Bestimmung regelt Geldstrafen und Ersatzfreiheitsstrafen und steht in keinem der Rechtssätze.

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Berücksichtigungswürdige Fälle‘ (Abs 2):** Der Text nennt keine Beispiele; ob ein Fall berücksichtigungswürdig ist, ist eine Wertung der Eingabe (Voreinstellung `offen`), nicht festgelegt.
* **‚Ganz oder teilweise‘ (Abs 2):** Das Modell rechnet nur, ob die Geldstrafe (ganz oder zum Teil) uneinbringlich ist; wie ein uneinbringlicher Teilbetrag in Tage der Ersatzfreiheitsstrafe umgerechnet wird, sagt der Text nicht (das regelt das StGB), es bleibt bei der Obergrenze von acht Tagen.
* **‚Bis zu acht Tagen‘ (Abs 2):** Eine Untergrenze nennt der Text nicht; das Modell prüft nur die Obergrenze.

## Befunde

* **Uneinbringliche Geldstrafe (`geldstrafe_erledigung_beispiele`):** Neu bemessen wird nur im berücksichtigungswürdigen Fall, sonst umgewandelt; die Ersatzfreiheitsstrafe darf acht Tage nicht übersteigen (acht noch, neun nicht).
* **Vollzug (`freiheitsentziehung_vollzug_beispiele`):** Auf Ersatzfreiheitsstrafen, angedrohte Freiheitsstrafen und Beugehaft ist das Strafvollzugsgesetz sinngemäß anzuwenden; für andere Freiheitsentziehungen sagt Abs 3 nichts.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Strafvollzugsgesetz selbst wird nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p90/abs1: Zuweisung aller Geldstrafen an den Bund; eine Regelung der Zuordnung ohne Zahl, Frist, Ausnahme oder Voraussetzung, die ein Eingabefeld hätte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 90 StPO | `geldstrafe_erledigung_beispiele`, `freiheitsentziehung_vollzug_beispiele`

namespace AustrianLawLean.StPO.VollstreckungGeldFreiheitsstrafen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 2: Uneinbringliche Geldstrafen -/

/-- Wie das Gericht eine uneinbringliche Geldstrafe erledigt (Abs 2): neu bemessen oder in eine Ersatzfreiheitsstrafe umwandeln. -/
inductive GeldstrafeErledigung where
  | neuBemessen
  | inErsatzfreiheitsstrafeUmgewandelt
  /-- Abs 2 regelt den Fall nicht (die Geldstrafe ist einbringlich). -/
  | nichtGeregelt
  /-- Der Ausgang hängt von der offenen Wertung ab, ob ein berücksichtigungswürdiger Fall vorliegt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 90 Abs 2 Satz 1: Ist eine nach der StPO ausgesprochene Geldstrafe ganz oder teilweise uneinbringlich, so hat das Gericht sie „in berücksichtigungswürdigen Fällen neu zu bemessen, sonst aber in eine
    Ersatzfreiheitsstrafe“ umzuwandeln. Ob der Fall berücksichtigungswürdig ist, ist eine Wertung (Voreinstellung der Eingabe: `offen`). Ist die Geldstrafe einbringlich, sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p90/abs2 -/
def geldstrafeErledigung (ganzOderTeilweiseUneinbringlich : Bool) (beruecksichtigungswuerdig : Wertung) : GeldstrafeErledigung :=
  if ganzOderTeilweiseUneinbringlich then
    match beruecksichtigungswuerdig with
    | .ja => .neuBemessen
    | .nein => .inErsatzfreiheitsstrafeUmgewandelt
    | .offen => .offen
  else .nichtGeregelt

/-- § 90 Abs 2: Die Ersatzfreiheitsstrafe dauert „bis zu acht Tage“: Eine Dauer bis einschließlich acht Tage hält die Grenze ein (`besteht`), mehr als acht Tage sind `ausgeschlossen`. Eine Untergrenze nennt der Text nicht.
    * @key p90/abs2 -/
def ersatzfreiheitsstrafeInnerhalbDerGrenze (tage : Nat) : Ausgang :=
  if tage ≤ 8 then .besteht else .ausgeschlossen

/-- Beispiele zu Abs 2: Die einbringliche Geldstrafe ist nicht geregelt; die uneinbringliche wird bei einem berücksichtigungswürdigen Fall neu bemessen, sonst umgewandelt, bei offener Wertung offen; die
    Ersatzfreiheitsstrafe darf acht Tage nicht überschreiten (acht Tage noch, neun nicht mehr). -/
theorem geldstrafe_erledigung_beispiele :
    geldstrafeErledigung false .ja = .nichtGeregelt ∧ geldstrafeErledigung false .nein = .nichtGeregelt ∧
    geldstrafeErledigung true .ja = .neuBemessen ∧ geldstrafeErledigung true .nein = .inErsatzfreiheitsstrafeUmgewandelt ∧ geldstrafeErledigung true .offen = .offen ∧
    ersatzfreiheitsstrafeInnerhalbDerGrenze 8 = .besteht ∧ ersatzfreiheitsstrafeInnerhalbDerGrenze 9 = .ausgeschlossen ∧ ersatzfreiheitsstrafeInnerhalbDerGrenze 1 = .besteht := by
  decide

/-! ## Abs 3: Vollzug -/

/-- Die Art der Freiheitsentziehung, auf die Abs 3 sich bezieht: Ersatzfreiheitsstrafe nach Abs 2, in der StPO angedrohte Freiheitsstrafe (etwa nach § 93 Abs 4 als Beugemittel, § 235), Beugehaft, andere Freiheitsentziehung. -/
inductive Freiheitsentziehung where
  | ersatzfreiheitsstrafe
  | angedrohteFreiheitsstrafe
  | beugehaft
  | andere
  deriving DecidableEq, Repr

/-- § 90 Abs 3: Auf den Vollzug von Ersatzfreiheitsstrafen nach Abs 2, der in der StPO angedrohten Freiheitsstrafen und der Beugehaft sind die Bestimmungen des Strafvollzugsgesetzes über den Vollzug von
    Freiheitsstrafen, deren Strafzeit drei Monate nicht übersteigt, sinngemäß anzuwenden (`besteht`); für eine andere Freiheitsentziehung sagt Abs 3 nichts (`nichtGeregelt`).
    * @key p90/abs3 -/
def vollzugNachStrafvollzugsgesetz (a : Freiheitsentziehung) : Ausgang :=
  match a with
  | .ersatzfreiheitsstrafe | .angedrohteFreiheitsstrafe | .beugehaft => .besteht
  | .andere => .nichtGeregelt

/-- Beispiele zu Abs 3. -/
theorem freiheitsentziehung_vollzug_beispiele :
    vollzugNachStrafvollzugsgesetz .ersatzfreiheitsstrafe = .besteht ∧ vollzugNachStrafvollzugsgesetz .angedrohteFreiheitsstrafe = .besteht ∧
    vollzugNachStrafvollzugsgesetz .beugehaft = .besteht ∧ vollzugNachStrafvollzugsgesetz .andere = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VollstreckungGeldFreiheitsstrafen
