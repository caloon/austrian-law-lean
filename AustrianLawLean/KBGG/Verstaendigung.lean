import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.Beihilfe

/-!
# Verständigungs-, Informations- und Datenübermittlungspflichten (§§ 15, 16, 17 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 15 (`NOR40111568`), § 16 (`NOR40021467`), § 17 (`NOR40021468`).

Zitate:
* **§ 15 KBGG:**
  * § 15: „Der zuständige Krankenversicherungsträger hat den Partner des Elternteiles (§§ 12, 13) von der Gewährung der Beihilfe zum Kinderbetreuungsgeld an einen Elternteil samt Hinweis auf die Freigrenze (§ 12, § 13 Abs. 3) und Hinweis auf die mögliche Rückforderung im Falle der Überschreitung der Freigrenze (§ 31 Abs. 3) zu verständigen.“
* **§ 16 KBGG:**
  * § 16: „Von der Gewährung eines Zuschusses zum Kinderbetreuungsgeld an einen alleinstehenden Elternteil gemäß § 11 Abs. 2 sowie von der Einstellung oder Rückforderung (§ 31) dieses Zuschusses hat der zuständige Krankenversicherungsträger den anderen, zur Rückzahlung gemäß § 18 verpflichteten Elternteil zu verständigen.“
* **§ 17 KBGG:**
  * § 17 Satz 1: „Die Krankenversicherungsträger haben den Abgabenbehörden die Daten, die für die Finanzämter zur Wahrnehmung der ihnen durch dieses Gesetz übertragenen Aufgaben eine wesentliche Voraussetzung bilden, im Wege automationsunterstützter Datenübermittlung mitzuteilen.“
  * § 17 Satz 2: „Dies sind insbesondere Name, Sozialversicherungsnummer, Geschlecht und Adresse der bezugsberechtigten Person, Name und Sozialversicherungsnummer des Kindes, für welches Kinderbetreuungsgeld bezogen wird, Anspruchsvoraussetzung gemäß § 9, die Höhe des Auszahlungsbetrages, die Länge des Bezugszeitraumes dieser Leistung sowie Name, Geschlecht und Sozialversicherungsnummer des zweiten Elternteils bei Abgabepflicht gemäß § 18 Abs. 1 Z 1 und 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Die Gruppen (`AustrianLawLean.KBGG.Beihilfe.Gruppe`) kommen aus dem Modul zur Beihilfe (§§ 9 bis 14); hier steht, wen der
Krankenversicherungsträger in welcher Gruppe verständigen muss.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 15 (0 Treffer), § 16 (0 Treffer), § 17 (0 Treffer). 0 Treffer heißt
nur: Unter diesen Normen ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten.

## Befunde

* **Verständigung des Partners (`verstaendigung15_beispiele`):** Bei verheirateten und nicht alleinstehenden Elternteilen ist der
  Partner von der Gewährung der Beihilfe zu verständigen, mit Hinweis auf die Freigrenze und die mögliche Rückforderung; bei
  alleinstehenden Elternteilen und ohne Gewährung sagt § 15 nichts (`none`, nicht „keine Verständigung“).
* **Verständigung des anderen Elternteils (`verstaendigung16_beispiele`):** Nur bei alleinstehenden Elternteilen; ob der andere
  Elternteil „zur Rückzahlung gemäß § 18 verpflichtet“ ist, ist eine Eingabe (Wertung), weil das RIS für § 18 keine geltende
  Fassung liefert (`ris.py "KBGG" § 18`: „Nichts gefunden“, abgefragt am 16. Dezember 2026). § 16 und § 17 verweisen auf § 18,
  der in der geltenden Fassung nicht mehr besteht. Das ist kein Fehler des Gesetzes: § 49 Abs 23 (Fassung vom 16. Dezember 2026)
  lässt die Abschnitte 3 und 4 in der Fassung BGBl. I Nr. 24/2009 nur für Geburten bis 31. Dezember 2009 weiter gelten und regelt
  Abgaben nach der früheren Fassung des § 18 für diese Fälle. Für Geburten ab 2010 (geltender Abschnitt 3) gibt es keinen nach § 18
  Rückzahlungspflichtigen; § 16 läuft für sie leer, die Eingabe `rueckzahlungspflichtig` ist dann `nein`. Kein Eintrag unter
  `site/fehler`, kein Issue.
* **Wortlaut „Zuschuss“:** § 16 spricht noch vom „Zuschusses zum Kinderbetreuungsgeld“ (Genitiv), die Bestimmungen des Abschnitts heißen
  inzwischen „Beihilfe“ (§ 9 ff). Das Modell liest beides als die Beihilfe.

**Annahmen:** (1) „Zuschuss“ in § 16 ist die Beihilfe. (2) § 15 gilt für die Gruppen des § 12 (verheiratet) und § 13 (nicht alleinstehend),
weil der Text „den Partner des Elternteiles (§§ 12, 13)“ nennt.

## Nicht modelliert

* @nicht-modelliert p17/t1/satz1: Pflicht zur automationsunterstützten Datenübermittlung an die Abgabenbehörden ohne Voraussetzung,
  Frist oder Rechenregel; sie lässt sich nicht als Tatbestand mit Ausgang prüfen.
* @nicht-modelliert p17/t1/satz2: Beispielhafter Katalog („insbesondere“) der zu übermittelnden Daten (Name, Versicherungsnummer,
  Adresse, Höhe, Dauer und weitere); er ist nicht abschließend und enthält keine Zahl, Frist oder Ausnahme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 17 KBGG | `verstaendigung15_beispiele`, `verstaendigung16_beispiele`

namespace AustrianLawLean.KBGG.Verstaendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KBGG.Beihilfe (Gruppe)

/-- Hinweise, die die Verständigung nach § 15 enthalten muss. -/
inductive Hinweis where
  /-- Hinweis auf die Freigrenze (§ 12, § 13 Abs 3). -/
  | freigrenze
  /-- Hinweis auf die mögliche Rückforderung bei Überschreiten der Freigrenze (§ 31 Abs 3). -/
  | rueckforderung
  deriving DecidableEq, Repr

/-- § 15: Der Krankenversicherungsträger hat den Partner des Elternteils (§§ 12, 13) von der Gewährung der Beihilfe samt Hinweis auf
    die Freigrenze und auf die mögliche Rückforderung zu verständigen. `some hinweise`: Verständigung nötig, mit diesen Hinweisen;
    `none`: § 15 ordnet nichts an (das heißt nicht, dass eine Verständigung verboten wäre).
    @key p15/t1 -/
def verstaendigung15 (g : Gruppe) (beihilfeGewaehrt : Bool) : Option (List Hinweis) :=
  match g with
  | .verheiratet | .nichtAlleinstehend => if beihilfeGewaehrt then some [.freigrenze, .rueckforderung] else none
  | .alleinstehend => none

/-- Befund: Beispiele zu § 15. -/
theorem verstaendigung15_beispiele :
    verstaendigung15 .verheiratet true = some [.freigrenze, .rueckforderung] ∧
    verstaendigung15 .nichtAlleinstehend true = some [.freigrenze, .rueckforderung] ∧
    verstaendigung15 .alleinstehend true = none ∧ verstaendigung15 .verheiratet false = none ∧
    verstaendigung15 .nichtAlleinstehend false = none := by decide

/-- § 16: Von der Gewährung der Beihilfe an einen alleinstehenden Elternteil (§ 11 Abs 2) sowie von der Einstellung oder
    Rückforderung ist der andere, zur Rückzahlung verpflichtete Elternteil zu verständigen. Ob er zur Rückzahlung verpflichtet ist
    (`rueckzahlungspflichtig`), ist eine Wertung der Eingabe; bei Gruppen außer alleinstehend gilt § 16 nicht. Der Anlass (Gewährung,
    Einstellung oder Rückforderung) ändert das Ergebnis nicht.
    @key p16/t1 -/
def verstaendigung16 (g : Gruppe) (rueckzahlungspflichtig : Wertung) : Wertung :=
  match g with
  | .alleinstehend => rueckzahlungspflichtig
  | .verheiratet | .nichtAlleinstehend => .nein

/-- Befund: Beispiele zu § 16: nur bei alleinstehenden Elternteilen, und die offene Wertung bleibt offen. -/
theorem verstaendigung16_beispiele :
    verstaendigung16 .alleinstehend .ja = .ja ∧ verstaendigung16 .alleinstehend .nein = .nein ∧
    verstaendigung16 .alleinstehend .offen = .offen ∧ verstaendigung16 .verheiratet .ja = .nein ∧
    verstaendigung16 .nichtAlleinstehend .ja = .nein := by decide

end AustrianLawLean.KBGG.Verstaendigung
