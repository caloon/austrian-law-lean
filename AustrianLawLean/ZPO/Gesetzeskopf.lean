import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf der Zivilprozessordnung (§ 0 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, RGBl. Nr. 113/1895, Gesetzesnummer `10001699`):
§ 0 (`NOR30004070`, Kopfdokument des Gesetzes, im RIS mit Stand 29. 10. 2026 angezeigt).

Zitate:
* **§ 0 ZPO (Kopfdokument), Titel:** „Gesetz vom 1. August 1895, über das gerichtliche Verfahren in bürgerlichen Rechtsstreitigkeiten
  (Zivilprozessordnung – ZPO)“.
* **§ 0 ZPO, Stammfassung:** „StF: RGBl. Nr. 113/1895“.
* **§ 0 ZPO, Erfassungsstichtag:** „1. Erfassungsstichtag: 1.3.1993“.
* **§ 0 ZPO, Einführung:** „2. Die ZPO ist durch Art. I EGZPO (RGBl. Nr. 112/1895) mit Wirkung vom 1.1.1898 eingeführt worden.“
* **§ 0 ZPO, jüngste genannte Novelle:** „BGBl. I Nr. 62/2026“ (Budgetbegleitgesetz 2027-2028).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Vermerke und die Liste der Novellen.

## Befunde

* **Die Einführung liegt nach dem Tag des Gesetzesbeschlusses (`einfuehrung_nach_beschluss`):** Der Titel nennt den 1. August 1895, der
  Vermerk 2 die Einführung mit Wirkung vom 1. 1. 1898.
* **Die jüngste genannte Novelle liegt nach der Stammfassung (`juengste_novelle_nach_stammfassung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Daten und Novelle.

**Annahme:** Der Tag des Beschlusses ist dem Titel („Gesetz vom 1. August 1895“) entnommen, die Einführung dem Vermerk 2 des Kopfdokuments;
die Inkrafttretensbestimmungen der einzelnen Novellen sind nicht Teil dieses Moduls.

## Mutationstest

`tools/mutiere.py`: 20 Mutanten, 20 gültig, 20 getötet, 0 überlebt. Zuerst überlebten zehn Mutanten, die die Daten des Kopfes um einen Tag oder ein Jahr verschieben; `kopf_werte` hält die Werte fest und bricht sie. Die drei Ordnungssätze (`einfuehrung_nach_beschluss`, `juengste_novelle_nach_stammfassung`, `stichtag_nach_einfuehrung`) brechen keinen Mutanten, weil die Verschiebung um einen Tag oder ein Jahr die Ordnung nicht umkehrt; sie halten nur die Reihenfolge der Daten fest.

## Nicht modelliert

* @nicht-modelliert 10001699/p0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten
  Daten (Stammfassung, Beschluss, Einführung, jüngste genannte Novelle); die Fundstellen der einzelnen Novellen im Nationalrat und
  Bundesrat und die Namen der Novellen sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 ZPO (Kopf: Stammfassung, Erfassungsstichtag, Einführung) | `einfuehrung_nach_beschluss`, `stichtag_nach_einfuehrung`, `juengste_novelle_nach_stammfassung`

namespace AustrianLawLean.ZPO.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: RGBl. Nr. 113/1895“): Nummer 113 des Jahres 1895. -/
def stammfassungRgbl : Nat × Nat := (113, 1895)

/-- Tag des Gesetzes laut Titel („Gesetz vom 1. August 1895“). -/
def beschluss : Datum := ⟨1895, 8, 1⟩

/-- Einführung mit Wirkung vom 1. 1. 1898 (Vermerk 2 des Kopfdokuments: Art. I EGZPO, RGBl. Nr. 112/1895). -/
def einfuehrung : Datum := ⟨1898, 1, 1⟩

/-- Erfassungsstichtag (Vermerk 1 des Kopfdokuments: „1.3.1993“). -/
def erfassungsstichtag : Datum := ⟨1993, 3, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 62/2026“, Budgetbegleitgesetz 2027-2028): Nummer 62 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (62, 2026)

/-- Befund (§ 0): Die Einführung liegt nach dem Tag des Gesetzes. -/
theorem einfuehrung_nach_beschluss : Datum.lt beschluss einfuehrung = true := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem juengste_novelle_nach_stammfassung : stammfassungRgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Befund (§ 0): Der Erfassungsstichtag liegt nach der Einführung. -/
theorem stichtag_nach_einfuehrung : Datum.lt einfuehrung erfassungsstichtag = true := by decide

/-- Die Werte des Kopfes (Tag des Gesetzes 1. 8. 1895, Einführung 1. 1. 1898, Erfassungsstichtag 1. 3. 1993): Sie sind festgehalten, weil die
    Ordnungssätze oben jede Verschiebung um einen Tag überstehen. -/
theorem kopf_werte :
    beschluss = ⟨1895, 8, 1⟩ ∧ einfuehrung = ⟨1898, 1, 1⟩ ∧ erfassungsstichtag = ⟨1993, 3, 1⟩ := by decide

/-- Nicht-Leerheit: Nummer 113 und Jahr 1895, gültige Daten, Beschluss im Jahr der Kundmachung, Novelle 62/2026. -/
theorem kopf_beispiel :
    stammfassungRgbl = (113, 1895) ∧ Datum.gueltig beschluss = true ∧ Datum.gueltig einfuehrung = true ∧
      Datum.gueltig erfassungsstichtag = true ∧ beschluss.jahr = stammfassungRgbl.2 ∧ juengsteNovelleBgbl = (62, 2026) := by decide

end AustrianLawLean.ZPO.Gesetzeskopf
