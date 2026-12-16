import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Arbeitslosenversicherungsgesetzes 1977 (§ 0 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, BGBl. Nr. 609/1977,
Gesetzesnummer `10008407`): § 0 (`NOR40198908`, Kopfdokument des Gesetzes).

Zitate:
* **§ 0 AlVG (Kopfdokument), Kurztitel und Langtitel:** „Arbeitslosenversicherungsgesetz 1977 (AlVG)“, Abkürzung „AlVG“.
* **§ 0 AlVG, Stammfassung:** „StF: BGBl. Nr. 609/1977 (WV)“ (Wiederverlautbarung).
* **§ 0 AlVG, Erfassungsstichtag:** „Erfassungsstichtag: 1.7.1993“.
* **§ 0 AlVG, Änderungen:** Das Kopfdokument nennt hinter der Stammfassung die einzelnen Novellen mit Fundstellen im Nationalrat und
  Bundesrat, zuletzt „BGBl. I Nr. 62/2026“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Inhaltsverzeichnis und Vermerke.

## Befunde

* **Die Stammfassung ist älter als der Erfassungsstichtag (`stammfassung_vor_erfassungsstichtag`):** Das Gesetz wurde 1977 kundgemacht,
  der „Erfassungsstichtag“ der Rechtsdokumentation des RIS ist der 1. 7. 1993. Der Stichtag sagt etwas über die Dokumentation des
  RIS, nichts über das Inkrafttreten.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet die Kundmachungsnummer, das Jahr, die letzte Novelle und das gültige Datum.

**Annahmen:** Das Kopfdokument zeigt außerdem ein „Inkrafttretensdatum“ (01.07.2020); es ist ein Anzeigewert der Gesamtfassung,
kein Inkrafttretensdatum der Stammfassung, und wird nicht als Konstante geführt. Die einzelnen Inkrafttretensbestimmungen stehen in
`AustrianLawLean.AlVG.Inkrafttreten79` und `AustrianLawLean.AlVG.Uebergang2009`.

## Mutationstest

`tools/mutiere.py`, 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 0 ungültig. Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer (vor der Verschärfung von `stammfassung_vor_erfassungsstichtag` durch die Differenz von 16 Jahren brach kein Mutant diesen Satz).

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten (Kundmachung,
  letzte Novelle und Erfassungsstichtag); das Inhaltsverzeichnis, die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat,
  das Beachte-Feld und der Index sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 AlVG (Kopf: Stammfassung, Erfassungsstichtag) | `stammfassung_vor_erfassungsstichtag`, `kopf_beispiel`

namespace AustrianLawLean.AlVG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 609/1977“): Bundesgesetzblatt Nummer 609 des Jahres 1977. -/
def stammfassungBgbl : Nat × Nat := (609, 1977)

/-- Die letzte im Kopf genannte Novelle (§ 0, „BGBl. I Nr. 62/2026“): Nummer und Jahr (Teil I). -/
def letzteNovelleBgblI : Nat × Nat := (62, 2026)

/-- Erfassungsstichtag der Rechtsdokumentation laut Kopfdokument („Erfassungsstichtag: 1.7.1993“). -/
def erfassungsstichtag : Datum := ⟨1993, 7, 1⟩

/-- Befund (§ 0): Die Stammfassung wurde 16 Jahre vor dem Jahr des Erfassungsstichtags kundgemacht (1977 gegen 1993); der Stichtag ist kein Inkrafttretensdatum. -/
theorem stammfassung_vor_erfassungsstichtag :
    stammfassungBgbl.2 < erfassungsstichtag.jahr ∧ erfassungsstichtag.jahr - stammfassungBgbl.2 = 16 := by decide

/-- Nicht-Leerheit: Das Kopfdokument nennt Nummer 609 und Jahr 1977 sowie die letzte Novelle 62/2026; der Erfassungsstichtag ist ein gültiger Kalendertag, der 1. Juli 1993 liegt vor dem 2. Juli 1993 und nicht
    vor dem 30. Juni 1993. -/
theorem kopf_beispiel :
    stammfassungBgbl = (609, 1977) ∧ letzteNovelleBgblI = (62, 2026) ∧ Datum.gueltig erfassungsstichtag = true ∧
    Datum.lt erfassungsstichtag ⟨1993, 7, 2⟩ = true ∧ Datum.lt ⟨1993, 6, 30⟩ erfassungsstichtag = true ∧ Datum.lt erfassungsstichtag ⟨1993, 6, 30⟩ = false := by decide

end AustrianLawLean.AlVG.Gesetzeskopf
