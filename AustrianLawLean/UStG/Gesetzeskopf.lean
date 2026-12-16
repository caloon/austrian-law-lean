/-!
# Kopf des Umsatzsteuergesetzes 1994 (§ 0 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, BGBl. Nr. 663/1994,
Gesetzesnummer `10004873`): § 0 (`NOR40278067`, Kopfdokument des Gesetzes mit Titel, Fundstellen und Inhaltsverzeichnis).

Zitate:
* **§ 0 UStG 1994, Titel:** „Bundesgesetz über die Besteuerung der Umsätze (Umsatzsteuergesetz 1994 – UStG 1994)“.
* **§ 0 UStG 1994, Stammfassung:** „StF: BGBl. Nr. 663/1994“.
* **§ 0 UStG 1994, Titelzeile:** „zuletzt geändert durch BGBl. I Nr. 106/2023“.
* **§ 0 UStG 1994, jüngste Novelle der Fundstellenliste:** „BGBl. I Nr. 62/2026“ (Budgetbegleitgesetz 2027-2028).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die Titelzeile hinkt der Fundstellenliste nach (`titelzeile_hinkt_nach`):** Die Titelzeile nennt als letzte Änderung
  BGBl. I Nr. 106/2023, die Fundstellenliste im selben Dokument reicht bis BGBl. I Nr. 62/2026. Das Modell führt beide Angaben
  getrennt; welche Angabe maßgeblich ist, entscheidet der Kopf nicht (er hat keine Rechtsfolge).
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummern und Jahre.

**Annahme:** Die Angaben sind aus dem im RIS angezeigten Kopf gelesen; das Inkrafttreten des Gesetzes steht nicht im Kopf und
ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 0 ungültig.
* Sätze ohne brechenden Mutanten: `titelzeile_hinkt_nach`, `stammfassung_vor_titelzeile`: Aussagen über feste Zahlen der Fundstellen, die keine mutierbare Rechenregel prüfen.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur Stammfassung, die Novelle der
  Titelzeile und die jüngste Novelle der Fundstellenliste; die übrigen Fundstellen mit Fundstellen im Nationalrat und Bundesrat
  und das Inhaltsverzeichnis sind nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 UStG 1994 | `titelzeile_hinkt_nach`, `stammfassung_vor_titelzeile`

namespace AustrianLawLean.UStG.Gesetzeskopf

/-- Kundmachung der Stammfassung („StF: BGBl. Nr. 663/1994“): Nummer 663 des Jahres 1994. -/
def stammfassungBgbl : Nat × Nat := (663, 1994)

/-- Novelle, die die Titelzeile als letzte Änderung nennt („zuletzt geändert durch BGBl. I Nr. 106/2023“). -/
def titelzeileNovelleBgbl : Nat × Nat := (106, 2023)

/-- Jüngste Novelle der Fundstellenliste im Kopf („BGBl. I Nr. 62/2026“): Nummer 62 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (62, 2026)

/-- Befund (§ 0): Die Novelle der Titelzeile liegt vor der jüngsten Novelle der Fundstellenliste. -/
theorem titelzeile_hinkt_nach : titelzeileNovelleBgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Befund (§ 0): Die Stammfassung liegt vor der Novelle der Titelzeile. -/
theorem stammfassung_vor_titelzeile : stammfassungBgbl.2 < titelzeileNovelleBgbl.2 := by decide

/-- Nicht-Leerheit: Nummern und Jahre der drei Angaben. -/
theorem kopf_beispiel :
    stammfassungBgbl = (663, 1994) ∧ titelzeileNovelleBgbl = (106, 2023) ∧ juengsteNovelleBgbl = (62, 2026) := by decide

end AustrianLawLean.UStG.Gesetzeskopf
