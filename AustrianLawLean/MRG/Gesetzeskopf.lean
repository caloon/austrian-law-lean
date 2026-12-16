import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Mietrechtsgesetzes (§ 0 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (MRG, BGBl. Nr. 520/1981,
Gesetzesnummer `10002531`): § 0 (`NOR11002554`, Kopfdokument des Gesetzes, mit Inkrafttreten 1. 1. 1982 angezeigt).

Zitate:
* **§ 0 MRG (Kopfdokument), Titel:** „Bundesgesetz vom 12. November 1981 über das Mietrecht (Mietrechtsgesetz – MRG)“.
* **§ 0 MRG, Stammfassung:** „StF: BGBl. Nr. 520/1981“.
* **§ 0 MRG, jüngste genannte Novelle:** „BGBl. I Nr. 114/2025“ (das 5. Mietrechtliche Inflationslinderungsgesetz, 5. MILG).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Das Gesetz trat nach dem Tag seines Beschlusses in Kraft (`inkrafttreten_nach_beschluss`):** Der Titel nennt den
  12. November 1981, der Kopf das Inkrafttreten am 1. 1. 1982.
* **Die jüngste genannte Novelle liegt nach der Stammfassung (`juengste_novelle_nach_stammfassung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Daten und Novelle.

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen („01.01.1982“ im Kopfdokument); die
Inkrafttretensbestimmungen des Gesetzes selbst sind nicht Teil dieses Moduls.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten
  (Stammfassung, Beschluss, Inkrafttreten, jüngste genannte Novelle); die einzelnen Novellen mit Fundstellen im Nationalrat
  und Bundesrat sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 MRG (Kopf: Stammfassung, Beschluss, Inkrafttreten, jüngste Novelle) | `inkrafttreten_nach_beschluss`, `juengste_novelle_nach_stammfassung`, `kopf_beispiel`

namespace AustrianLawLean.MRG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 520/1981“): Nummer 520 des Jahres 1981. -/
def stammfassungBgbl : Nat × Nat := (520, 1981)

/-- Tag des Gesetzesbeschlusses laut Titel („Bundesgesetz vom 12. November 1981“). -/
def beschluss : Datum := ⟨1981, 11, 12⟩

/-- Inkrafttreten laut Kopfdokument („01.01.1982“). -/
def inkrafttreten : Datum := ⟨1982, 1, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 114/2025“, 5. MILG): Nummer 114 des Jahres 2025. -/
def juengsteNovelleBgbl : Nat × Nat := (114, 2025)

/-- Befund (§ 0): Das Inkrafttreten liegt nach dem Tag des Beschlusses. -/
theorem inkrafttreten_nach_beschluss : Datum.lt beschluss inkrafttreten = true := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem juengste_novelle_nach_stammfassung : stammfassungBgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Nicht-Leerheit: Nummer 520 und Jahr 1981, gültige Daten, Beschluss im Jahr der Kundmachung, Novelle 114/2025. -/
theorem kopf_beispiel :
    stammfassungBgbl = (520, 1981) ∧ Datum.gueltig beschluss = true ∧ Datum.gueltig inkrafttreten = true ∧
      beschluss.jahr = stammfassungBgbl.2 ∧ juengsteNovelleBgbl = (114, 2025) := by decide

end AustrianLawLean.MRG.Gesetzeskopf
