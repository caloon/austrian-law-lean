import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Allgemeinen bürgerlichen Gesetzbuchs (§ 0 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 0 (`NOR40198929`, Kopfdokument des Gesetzes, mit Inkrafttreten 1. 1. 1812 angezeigt).

Zitate:
* **§ 0 ABGB (Kopfdokument), Titel:** „Allgemeines bürgerliches Gesetzbuch für die gesammten deutschen Erbländer der Oesterreichischen Monarchie“.
* **§ 0 ABGB, Stammfassung:** „StF: JGS Nr. 946/1811“; als nächste Fundstelle nennt der Kopf „JGS Nr. 970/1846“.
* **§ 0 ABGB, Unionsrecht:** „CELEX-Nr.: 32019L1158, 32022L2041, 32023L1791“ (die im Kopf genannten umgesetzten Richtlinien).
* **§ 0 ABGB, letzte genannte Änderung:** „Budgetbegleitgesetz 2027-2028 (BGBl. I Nr. 62/2026)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Inhaltsverzeichnis und Vermerke.

## Befunde

* **Die Stammfassung beginnt nach dem Jahr der Kundmachung (`inkrafttreten_nach_kundmachungsjahr`):** Der Kopf nennt die Kundmachung im Jahr 1811 und den Beginn am 1. 1. 1812. Zu § 3 ABGB (Wirksamkeit gleich nach der Kundmachung, es sei denn, das Gesetz bestimmt einen späteren Zeitpunkt) ist das ein im Gesetz selbst bestimmter späterer Beginn (siehe `ABGB.EinleitungGeltung`); der genaue Tag der Kundmachung steht im Kopf nicht und ist nicht abgefragt.
* **Die Fundstellen sind geordnet (`aenderungen_geordnet`):** 1811, 1846 und 2026 liegen in dieser Reihenfolge.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Beginn und die drei Richtlinien nach.

**Annahme:** Das Datum des Inkrafttretens der Stammfassung ist aus dem im RIS angezeigten Kopf gelesen („01.01.1812“ beim Kopfdokument); die weiteren Zahlenangaben des Kopfes sind nur zitiert.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die Stammfassung, ihr Beginn, die erste weitere Fundstelle und die im Kopf genannten Richtlinien; das Inhaltsverzeichnis, die einzelnen Novellen mit Fundstellen und Materialien (die lange Liste von RGBl., StGBl., BGBl. und dRGBl.) und das am Ende des Kopfes angezeigte Datum 8. 10. 2026 sind nicht als Daten geführt, die Bedeutung des Datums ist nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 ABGB (Kopf des Gesetzes, JGS Nr. 946/1811) | `inkrafttreten_nach_kundmachungsjahr`, `kundmachungsjahr_nicht_nach_beginn`, `aenderungen_geordnet`, `kopf_beispiel`

namespace AustrianLawLean.ABGB.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: JGS Nr. 946/1811“): Justizgesetzsammlung Nummer 946 des Jahres 1811. -/
def stammfassungJgs : Nat × Nat := (946, 1811)

/-- Die erste im Kopf genannte weitere Fundstelle („JGS Nr. 970/1846“). -/
def ersteAenderungJgs : Nat × Nat := (970, 1846)

/-- Das Jahr der letzten im Kopf genannten Änderung („BGBl. I Nr. 62/2026“). -/
def letzteAenderungJahr : Nat := 2026

/-- Inkrafttreten der Stammfassung laut Kopfdokument („01.01.1812“). -/
def inkrafttretenStammfassung : Datum := ⟨1812, 1, 1⟩

/-- Die im Kopf genannten Richtlinien als CELEX-Nummern. -/
def celexRichtlinien : List String := ["32019L1158", "32022L2041", "32023L1791"]

/-- Befund (§ 0): Die Stammfassung beginnt in einem späteren Jahr als dem ihrer Kundmachung. -/
theorem inkrafttreten_nach_kundmachungsjahr : stammfassungJgs.2 < inkrafttretenStammfassung.jahr := by decide

/-- Befund (§ 0), Gegenrichtung: Das Jahr der Kundmachung liegt nicht nach dem Beginn, und beide sind verschieden. -/
theorem kundmachungsjahr_nicht_nach_beginn :
    ¬ inkrafttretenStammfassung.jahr < stammfassungJgs.2 ∧ inkrafttretenStammfassung.jahr ≠ stammfassungJgs.2 := by decide

/-- Befund (§ 0): Die Fundstellen des Kopfes liegen in der Reihenfolge 1811, 1846, 2026. -/
theorem aenderungen_geordnet : stammfassungJgs.2 < ersteAenderungJgs.2 ∧ ersteAenderungJgs.2 < letzteAenderungJahr := by decide

/-- Nicht-Leerheit: Das Kopfdokument nennt Nummer 946 und Jahr 1811, die erste weitere Fundstelle (970/1846), das Jahr 2026 der letzten Änderung, den Beginn am 1. 1. 1812 (ein gültiger Kalendertag) und drei Richtlinien. -/
theorem kopf_beispiel :
    stammfassungJgs = (946, 1811) ∧ ersteAenderungJgs = (970, 1846) ∧ letzteAenderungJahr = 2026 ∧
      inkrafttretenStammfassung = ⟨1812, 1, 1⟩ ∧ Datum.gueltig inkrafttretenStammfassung = true ∧ celexRichtlinien.length = 3 := by decide

end AustrianLawLean.ABGB.Gesetzeskopf
