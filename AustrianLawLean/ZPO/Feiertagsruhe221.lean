import AustrianLawLean.ZPO.ProtokollWiderspruch210

/-!
# Sonn- und Feiertagsruhe (§ 221 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 221 (`NOR40125514`).

Die Rechnung von Fristen, deren Ende auf einen Samstag, Sonntag oder Feiertag fällt (§ 126 Abs 2), steht in `AustrianLawLean.Grundlagen.Fristende`; hier geht es nur um die Tagsatzungen.

Zitate:
* **§ 221 ZPO:**
  * § 221 Abs 1: „An Samstagen, Sonntagen und gesetzlichen Feiertagen dürfen Tagsatzungen nicht abgehalten werden.“
  * § 221 Abs 2: „Welche Tage im Sinne dieses Gesetzes als Feiertage zu gelten haben, wird durch Verordnung bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 221 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 221, OGH **RS0000687** (`ECLI:AT:OGH0002:1955:RS0000687`, 4Ob10/55; 2Ob148/55; 1955-03-09): »Der 8. Dezember 1954 war kein gesetzlicher Feiertag.« Einordnung: Entscheidung zu einem einzelnen Kalendertag des Jahres 1954 (Feiertag oder nicht); das Modell nimmt die Feiertage als Eingabe (`Fristkalender`), der Einzeltag ist nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **„Gesetzliche Feiertage“ (Abs 1) und „durch Verordnung“ (Abs 2):** Abs 2 verweist für die Feiertage auf eine Verordnung; das Modell nimmt die Feiertage aus dem `Fristkalender` (`anerkannterFeiertag`, Eingabe des Aufrufers) und liest „Verordnung“ als Quelle dieser Eingabe. Den Inhalt der Verordnung enthält § 221 nicht.
* **Rechtsfolge eines Verstoßes:** § 221 verbietet die Abhaltung; was gilt, wenn dennoch eine Tagsatzung stattfindet, sagt der Wortlaut nicht (nicht modelliert).
* **Karfreitag und 24. Dezember:** Sie sind keine gesetzlichen Feiertage (`Fristkalender.keineFeiertage`); für Tagsatzungen gilt deshalb kein Verbot nach Abs 1 (die Fristrechnung nach § 126 Abs 2 behandelt sie ausdrücklich anders).

## Befunde

* **Tagsatzungsverbot (`tagsatzung_beispiele`, `tagsatzung_samstag_sonntag`, `karfreitag_heiligabend_kein_verbot`):** Samstage, Sonntage und gesetzliche Feiertage sind ausgeschlossen; für alle anderen Tage regelt § 221 nichts (`nichtGeregelt`, nicht „erlaubt“); der Karfreitag und der 24. Dezember sind keine gesetzlichen Feiertage.

**Annahmen:**

* Die Feiertage sind Eingabe (`Fristkalender`, hier `kalender2026`); die Wochentage rechnet `wtNr` (0 Montag bis 6 Sonntag).
* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`.

## Mutationstest

`tools/mutiere.py`: 6 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten: keine (0 von 3); Definitionen ohne Killer: keine.

## Nicht modelliert

* Keine; beide Absätze sind einer Definition zugeordnet. Nicht modelliert ist der Inhalt der Feiertagsverordnung (Eingabe) und die Rechtsfolge einer verbotswidrig abgehaltenen Tagsatzung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 221 ZPO | `tagsatzung_beispiele`, `karfreitag_heiligabend_kein_verbot`

namespace AustrianLawLean.ZPO.Feiertagsruhe221

open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Darf an diesem Tag eine Tagsatzung abgehalten werden? Nicht an Samstagen, Sonntagen und gesetzlichen Feiertagen (`ausgeschlossen`); für alle anderen Tage regelt Abs 1 nichts (`nichtGeregelt`, nicht „erlaubt“).
    Welche Tage als Feiertage gelten, bestimmt eine Verordnung (Abs 2): Das Modell nimmt sie aus dem `Fristkalender` (`anerkannterFeiertag`).
    * @key p221/abs1
    * @key p221/abs2 -/
def tagsatzungZulaessig (k : Fristkalender) (t : Tag) : Ausgang :=
  if decide (5 ≤ wtNr t) || anerkannterFeiertag k t then .ausgeschlossen else .nichtGeregelt

/-- Beispiele (Kalender 2026): Mittwoch, 16. 12. 2026: nicht geregelt; Samstag, 19. 12. 2026, und Sonntag, 20. 12. 2026: ausgeschlossen; Dienstag, 8. 12. 2026 (Mariä Empfängnis), und Freitag, 25. 12. 2026 (Christtag): ausgeschlossen. -/
theorem tagsatzung_beispiele :
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 16) = .nichtGeregelt ∧
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 19) = .ausgeschlossen ∧
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 20) = .ausgeschlossen ∧
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 8) = .ausgeschlossen ∧
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 25) = .ausgeschlossen := by
  decide +kernel

/-- Samstag und Sonntag sind in jedem Kalender ausgeschlossen: der Wochentag (Samstag 5, Sonntag 6) allein genügt. -/
theorem tagsatzung_samstag_sonntag (k : Fristkalender) (t : Tag) (h : 5 ≤ wtNr t) :
    tagsatzungZulaessig k t = .ausgeschlossen := by
  simp [tagsatzungZulaessig, h]

/-- Der Karfreitag (3. 4. 2026, Freitag) und der 24. Dezember (Donnerstag, 2026) sind keine gesetzlichen Feiertage: Abs 1 verbietet die Tagsatzung nicht. -/
theorem karfreitag_heiligabend_kein_verbot :
    tagsatzungZulaessig kalender2026 (tagNr 2026 4 3) = .nichtGeregelt ∧
    tagsatzungZulaessig kalender2026 (tagNr 2026 12 24) = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.ZPO.Feiertagsruhe221
