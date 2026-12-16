import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Konsumentenschutzgesetzes (§ 0 KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, BGBl. Nr. 140/1979,
Gesetzesnummer `10002462`): § 0 (`NOR11002485`, Kopfdokument des Gesetzes, mit Inkrafttreten 1. 10. 1979 angezeigt).

Zitate:
* **§ 0 KSchG (Kopfdokument), Titel:** „Bundesgesetz vom 8. März 1979, mit dem Bestimmungen zum Schutz der Verbraucher
  getroffen werden (Konsumentenschutzgesetz – KSchG)“.
* **§ 0 KSchG, Stammfassung:** „StF: BGBl. Nr. 140/1979“.
* **§ 0 KSchG, Beschlussformel und Erfassungsstichtag:** „Der Nationalrat hat beschlossen: 1. Erfassungsstichtag: 1.11.1988“.
* **§ 0 KSchG, Unionsrecht:** Das Kopfdokument nennt hinter den einzelnen Novellen die umgesetzten Richtlinien als CELEX-Nummern,
  zuletzt etwa „[CELEX-Nr.: 32024L1799]“ bei „BGBl. I Nr. 60/2026“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Inhaltsverzeichnis und Vermerke.

## Befunde

* **Die Stammfassung ist älter als der Erfassungsstichtag (`stammfassung_vor_erfassungsstichtag`, `stichtag_nach_stammfassung_nicht_gleich`):**
  Das Gesetz trat am 1. 10. 1979 in Kraft (laut Kopfdokument), der „Erfassungsstichtag“ der Rechtsdokumentation des RIS ist der
  1. 11. 1988. Der Stichtag sagt etwas über die Dokumentation des RIS, nichts über das Inkrafttreten.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet die Kundmachungsnummer und beide Daten.

**Annahme:** Das Datum des Inkrafttretens der Stammfassung ist aus dem im RIS angezeigten Kopf gelesen („01.10.1979“ im
Kopfdokument); die einzelnen Inkrafttretensbestimmungen (§ 41 ff.) sind nicht Teil dieses Moduls.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten (Kundmachung
  und Erfassungsstichtag); das Inhaltsverzeichnis, die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat, die
  CELEX-Nummern und der Hinweis auf die englische Übersetzung sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 KSchG (Kopf: Stammfassung, Erfassungsstichtag) | `stammfassung_vor_erfassungsstichtag`, `stichtag_nach_stammfassung_nicht_gleich`

namespace AustrianLawLean.KSchG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 140/1979“): Bundesgesetzblatt Nummer 140 des Jahres 1979. -/
def stammfassungBgbl : Nat × Nat := (140, 1979)

/-- Inkrafttreten der Stammfassung laut Kopfdokument („01.10.1979“). -/
def inkrafttretenStammfassung : Datum := ⟨1979, 10, 1⟩

/-- Erfassungsstichtag der Rechtsdokumentation laut Kopfdokument („Erfassungsstichtag: 1.11.1988“). -/
def erfassungsstichtag : Datum := ⟨1988, 11, 1⟩

/-- Befund (§ 0): Die Stammfassung trat vor dem Erfassungsstichtag in Kraft. Die Ordnung ist die kalendarische
    (`Datum.lt`), nicht eine Zählung ab 2000. -/
theorem stammfassung_vor_erfassungsstichtag :
    Datum.lt inkrafttretenStammfassung erfassungsstichtag = true := by decide

/-- Befund (§ 0), Gegenrichtung: Der Erfassungsstichtag liegt nicht vor dem Inkrafttreten, und die beiden Daten sind
    verschieden (der Stichtag ist kein Inkrafttretensdatum). -/
theorem stichtag_nach_stammfassung_nicht_gleich :
    Datum.lt erfassungsstichtag inkrafttretenStammfassung = false ∧
      erfassungsstichtag ≠ inkrafttretenStammfassung := by decide

/-- Nicht-Leerheit: Das Kopfdokument nennt Nummer 140 und Jahr 1979; beide Daten sind gültige Kalendertage. -/
theorem kopf_beispiel :
    stammfassungBgbl = (140, 1979) ∧ Datum.gueltig inkrafttretenStammfassung = true ∧
      Datum.gueltig erfassungsstichtag = true := by decide

end AustrianLawLean.KSchG.Gesetzeskopf
