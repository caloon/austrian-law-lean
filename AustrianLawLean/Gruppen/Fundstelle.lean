/-!
# Gruppen kleiner Vorschriften: gemeinsame Bausteine der Schemata (Fundstelle im BGBl)

Pilot „Kleine Vorschriften formal erfassen“ (16. 12. 2026). Jede Instanz einer Gruppe trägt ihre Fundstelle im
Bundesgesetzblatt, damit jede Aussage zurückverfolgbar ist. Dieses Modul enthält keine Gesetzeszitate; es ist der gemeinsame Baustein der
Schemata unter `AustrianLawLean/Gruppen/`.

## Nicht modelliert

* Fundstellen in anderen Verlautbarungsorganen (Landesgesetzblätter, Amtsblätter), Seitenzahlen und Berichtigungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Gruppen

/-- Teil des Bundesgesetzblatts: `alt` ist das BGBl vor der Teilung (BGBl. Nr. …, bis 1997), `i`, `ii` und `iii` die Teile
BGBl. I, II und III (Gesetze, Verordnungen, Staatsverträge und Kundmachungen). -/
inductive BglTeil where
  | alt
  | i
  | ii
  | iii
  deriving DecidableEq, Repr

/-- Eine Fundstelle im Bundesgesetzblatt („BGBl. II Nr. 18/2000“: Teil `ii`, Nummer 18, Jahr 2000). -/
structure Bgbl where
  teil : BglTeil
  nr : Nat
  jahr : Nat
  deriving DecidableEq, Repr

end AustrianLawLean.Gruppen
