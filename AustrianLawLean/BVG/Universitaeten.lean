import AustrianLawLean.BVG.Vollziehung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Autonomie der öffentlichen Universitäten (Art 81c B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 81c (`NOR40197294`).

Das Modul erfasst die drei Rechenregeln des Art 81c: Satzungen der öffentlichen Universitäten im Rahmen der Gesetze (Abs 1 Satz 2), die Weisungsfreiheit der Mitglieder universitärer Kollegialorgane (Abs 1 Satz 3) und die bundesgesetzliche Zulassung der Tätigkeit ohne österreichische Staatsbürgerschaft (Abs 2). Die Gesetzgeber stammen aus `BVG.Vollziehung`.

Zitate:
* **Art. 81c B-VG:**
  * Art 81c Abs 1 Satz 1: „Die öffentlichen Universitäten sind Stätten freier wissenschaftlicher Forschung, Lehre und Erschließung der Künste.“
  * Art 81c Abs 1 Satz 2: „Sie handeln im Rahmen der Gesetze autonom und können Satzungen erlassen.“
  * Art 81c Abs 1 Satz 3: „Die Mitglieder universitärer Kollegialorgane sind weisungsfrei.“
  * Art 81c Abs 2 Satz 1: „Bundesgesetzlich kann vorgesehen werden, dass die Tätigkeit an der Universität sowie die Mitwirkung in Organen der Universität und der Studierendenvertretung von Personen, die nicht die österreichische Staatsbürgerschaft besitzen, zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: Art. 81c 0 Treffer (das heißt nur: unter dieser Norm ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine als Spannung geführt. Wortlautfrage: Art 81c Abs 2 Satz 1 sagt, die Tätigkeit ohne Staatsbürgerschaft könne „bundesgesetzlich“ vorgesehen werden; ob ein Landesgesetz sie ausschließen oder gleichfalls vorsehen kann, sagt der Text nicht; das Modell lässt die Landesgesetzgebung `offen` (`Universitaeten.taetigkeitOhneStaatsbuergerschaftZulaessig`).

## Befunde

* **Satzung, Weisungsfreiheit, Staatsbürgerschaft (`Universitaeten.satzungVonAutonomieGedeckt`, `Universitaeten.weisungsfrei`, `Universitaeten.taetigkeitOhneStaatsbuergerschaftZulaessig`, `Universitaeten.universitaet_faelle`):** Eine Satzung der öffentlichen Universität ist von der Autonomie gedeckt, wenn sie im Rahmen der Gesetze erlassen wird; die Mitglieder der Kollegialorgane sind weisungsfrei, für andere sagt der Satz nichts; nur ein Bundesgesetz macht die Tätigkeit ohne Staatsbürgerschaft zulässig.

**Annahmen:** Wertungen sind `Wertung`; wo der Text schweigt, `offen`.

**Mutationstest:** 12 Mutanten, 12 gültig, 12 getötet, keine Überlebenden, keine Sätze ohne brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art81c/abs1/satz1: Programmsatz (freie wissenschaftliche Forschung, Lehre und Erschließung der Künste) ohne Voraussetzung, Frist oder Ausnahme.
* @nicht-modelliert art81c/abs2/satz2: Anmerkung des RIS (Abs 3 aufgehoben), keine Norm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 81c B-VG: Satzung, Weisungsfreiheit der Kollegialorgane, Tätigkeit ohne Staatsbürgerschaft | `universitaet_faelle`

namespace AustrianLawLean.BVG.Universitaeten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art 81c Abs 1 Satz 2: Die öffentlichen Universitäten handeln im Rahmen der Gesetze autonom und können Satzungen erlassen. Eine Satzung der öffentlichen Universität ist von der Autonomie gedeckt (`ja`), wenn sie im Rahmen der
    Gesetze liegt, und nicht gedeckt (`nein`), wenn sie ihn feststehend verlässt; ob sie im Rahmen der Gesetze liegt, ist eine Wertung ohne Voreinstellung. Für andere als öffentliche Universitäten sagt Art 81c nichts (`offen`).
    @key art81c/abs1/satz2 -/
def satzungVonAutonomieGedeckt (oeffentlicheUniversitaet : Bool) (imRahmenDerGesetze : Wertung) : Wertung :=
  if oeffentlicheUniversitaet then imRahmenDerGesetze else offen

/-- Art 81c Abs 1 Satz 3: Die Mitglieder universitärer Kollegialorgane sind weisungsfrei (`ja`); für andere Organe und Personen sagt der Satz nichts (`offen`).
    @key art81c/abs1/satz3 -/
def weisungsfrei (mitgliedEinesKollegialorgans : Bool) : Wertung :=
  if mitgliedEinesKollegialorgans then ja else offen

/-- Art 81c Abs 2 Satz 1: Bundesgesetzlich kann vorgesehen werden, dass die Tätigkeit an der Universität sowie die Mitwirkung in Organen der Universität und der Studierendenvertretung von Personen ohne österreichische
    Staatsbürgerschaft zulässig ist. Ist es durch Bundesgesetz vorgesehen: `ja`. Ohne eine solche Vorsehung und bei einem Landesgesetz sagt der Text nichts (`offen`).
    @key art81c/abs2/satz1 -/
def taetigkeitOhneStaatsbuergerschaftZulaessig (g : Vollziehung.Gesetzgeber) (vorgesehen : Bool) : Wertung :=
  match g with
  | .bund => if vorgesehen then ja else offen
  | .land => offen

/-- Grenzfälle der drei Sätze: Die Satzung hängt am Rahmen der Gesetze und an der öffentlichen Universität; Kollegialorgane sind weisungsfrei, sonst offen; nur das Bundesgesetz ermöglicht die Tätigkeit ohne Staatsbürgerschaft. -/
theorem universitaet_faelle :
    satzungVonAutonomieGedeckt true ja = ja ∧ satzungVonAutonomieGedeckt true nein = nein ∧ satzungVonAutonomieGedeckt true offen = offen ∧
    satzungVonAutonomieGedeckt false ja = offen ∧ weisungsfrei true = ja ∧ weisungsfrei false = offen ∧
    taetigkeitOhneStaatsbuergerschaftZulaessig .bund true = ja ∧ taetigkeitOhneStaatsbuergerschaftZulaessig .bund false = offen ∧
    taetigkeitOhneStaatsbuergerschaftZulaessig .land true = offen := by decide

end AustrianLawLean.BVG.Universitaeten
