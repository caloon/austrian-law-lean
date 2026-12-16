import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Allgemeinen Verwaltungsverfahrensgesetzes 1991 (§ 0 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines Verwaltungsverfahrensgesetz 1991 (AVG,
BGBl. Nr. 51/1991, Gesetzesnummer `10005768`): § 0 (`NOR11005853`, Kopfdokument des Gesetzes, mit Inkrafttreten
1. 2. 1991 angezeigt).

Zitate:
* **§ 0 AVG (Kopfdokument), Titel:** „Allgemeines Verwaltungsverfahrensgesetz 1991 – AVG“.
* **§ 0 AVG, Stammfassung:** „StF: BGBl. Nr. 51/1991 (WV)“.
* **§ 0 AVG, letzte genannte Änderung:** „BGBl. I Nr. 86/2026“.
* **§ 0 AVG, Unionsrecht:** Das Kopfdokument nennt hinter einzelnen Novellen die umgesetzten Richtlinien als CELEX-Nummern,
  etwa „[CELEX-Nr.: 32012L0029, 32016L0343, 32016L0680, 32024L1260]“ bei „BGBl. I Nr. 157/2024“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die Stammfassung ist eine Wiederverlautbarung (`stammfassung_wiederverlautbart`):** Der Kopf nennt als Stammfassung
  „BGBl. Nr. 51/1991 (WV)“. Das Gesetz von 1991 ist also die wiederverlautbarte Fassung eines älteren Gesetzes; die
  Jahreszahl im Titel ist das Jahr der Wiederverlautbarung.
* **Die letzte genannte Änderung liegt nach der Stammfassung (`letzte_aenderung_nach_stammfassung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Inkrafttreten und letzte Änderung.

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen („01.02.1991“ im Kopfdokument); die
Inkrafttretensbestimmungen des Gesetzes selbst sind nicht Teil dieses Moduls.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten
  (Stammfassung, Inkrafttreten, letzte Änderung); die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat, die
  CELEX-Nummern und der Hinweis auf die englische Übersetzung sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 AVG (Kopf: Stammfassung als Wiederverlautbarung, letzte Änderung) | `stammfassung_wiederverlautbart`, `letzte_aenderung_nach_stammfassung`, `kopf_beispiel`

namespace AustrianLawLean.AVG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 51/1991 (WV)“): Nummer 51 des Jahres 1991. -/
def stammfassungBgbl : Nat × Nat := (51, 1991)

/-- Die Stammfassung ist als Wiederverlautbarung gekennzeichnet („(WV)“). -/
def stammfassungWiederverlautbarung : Bool := true

/-- Letzte im Kopf genannte Änderung („BGBl. I Nr. 86/2026“): Nummer 86 des Jahres 2026. -/
def letzteAenderungBgbl : Nat × Nat := (86, 2026)

/-- Inkrafttreten laut Kopfdokument („01.02.1991“). -/
def inkrafttreten : Datum := ⟨1991, 2, 1⟩

/-- Befund (§ 0): Die Stammfassung ist eine Wiederverlautbarung. -/
theorem stammfassung_wiederverlautbart : stammfassungWiederverlautbarung = true := rfl

/-- Befund (§ 0): Das Jahr der letzten genannten Änderung liegt nach dem Jahr der Stammfassung. -/
theorem letzte_aenderung_nach_stammfassung : stammfassungBgbl.2 < letzteAenderungBgbl.2 := by decide

/-- Nicht-Leerheit: Nummer 51 und Jahr 1991, gültiges Inkrafttretensdatum im Kundmachungsjahr, letzte Änderung 86/2026. -/
theorem kopf_beispiel :
    stammfassungBgbl = (51, 1991) ∧ Datum.gueltig inkrafttreten = true ∧
      inkrafttreten.jahr = stammfassungBgbl.2 ∧ letzteAenderungBgbl = (86, 2026) := by decide

end AustrianLawLean.AVG.Gesetzeskopf
