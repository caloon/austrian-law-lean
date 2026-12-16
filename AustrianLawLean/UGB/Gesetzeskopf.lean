import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Unternehmensgesetzbuchs (§ 0 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Unternehmensgesetzbuch (UGB, dRGBl. S 219/1897, Gesetzesnummer `10001702`): § 0 (`NOR30004735`,
Kopfdokument des Gesetzes mit Titel, Fundstellen der Stammfassung und aller Novellen, mit Rechtsstand 1. 1. 2007 für den Namen „UGB“ angezeigt).

Zitate:
* **§ 0 UGB (Kopfdokument), Titel:** „Bundesgesetz über besondere zivilrechtliche Vorschriften für Unternehmen (Unternehmensgesetzbuch – UGB)“.
* **§ 0 UGB, Stammfassung:** „StF: dRGBl. S 219/1897 (GBlÖ Nr. 86/1939)“.
* **§ 0 UGB, Inkrafttreten in Österreich:** „Das HGB ist in Österreich in Kraft getreten am 1. März 1939 (dRGBl. I S 1999/1938), ausgenommen die §§ 416 bis 424.“
* **§ 0 UGB, jüngste genannte Novelle:** „BGBl. I Nr. 61/2026 (NR: GP XXVIII RV 526 AB 568 S. 87. BR: AB 11849 S. 993.)“ (ESAP-Justizgesetz).
* **§ 0 UGB, Erfassungsstichtag:** „1. Erfassungsstichtag: 1.1.1991“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die Einführung in Österreich liegt nach der Stammfassung (`einfuehrung_nach_stammfassung`):** Die Stammfassung stammt von 1897, die Einführung in Österreich von 1939.
* **Die jüngste genannte Novelle liegt nach der Einführung (`juengste_novelle_nach_einfuehrung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Jahre und Daten.
* **Auffälligkeit der Anzeige (kein Gesetzestext):** Die Überschrift des Kopfdokuments im RIS nennt als „zuletzt geändert durch“ BGBl. I Nr. 120/2005, die Fundstellenliste im Text reicht dagegen bis BGBl. I Nr. 61/2026. Das ist eine RIS-Anzeige, kein Fehler im Gesetzestext; das Modell nimmt die Fundstellenliste des Textes.

**Annahme:** Die Daten sind aus dem im RIS angezeigten Kopf gelesen; die Inkrafttretensbestimmungen des Gesetzes selbst sind nicht Teil dieses Moduls.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 16 Mutanten, 16 gültig, 16 getötet, 0 überlebt, 0 ungültig. `kopf_beispiel` hält alle vier Konstanten (Stammfassung, Einführung, jüngste Novelle, Erfassungsstichtag) mit `=` fest.
* Sätze ohne brechenden Mutanten: `einfuehrung_nach_stammfassung`, `juengste_novelle_nach_einfuehrung` (Ordnung der Jahreszahlen; die Daten selbst hält `kopf_beispiel`).

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten (Stammfassung, Einführung in Österreich, jüngste genannte Novelle); die einzelnen Novellen mit Fundstellen im
  Nationalrat und Bundesrat sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 UGB (Kopf: Stammfassung, Einführung in Österreich, jüngste Novelle) | `einfuehrung_nach_stammfassung`, `juengste_novelle_nach_einfuehrung`, `kopf_beispiel`

namespace AustrianLawLean.UGB.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Jahr der Stammfassung (§ 0, „StF: dRGBl. S 219/1897“): Seite 219 des Jahres 1897. -/
def stammfassung : Nat × Nat := (219, 1897)

/-- Einführung des HGB in Österreich (§ 0, „in Kraft getreten am 1. März 1939“). -/
def einfuehrungInOesterreich : Datum := ⟨1939, 3, 1⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 61/2026“): Nummer 61 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (61, 2026)

/-- Erfassungsstichtag laut Kopf („1.1.1991“). -/
def erfassungsstichtag : Datum := ⟨1991, 1, 1⟩

/-- Befund (§ 0): Die Einführung in Österreich liegt nach der Stammfassung (Jahr 1939 gegen 1897). -/
theorem einfuehrung_nach_stammfassung : stammfassung.2 < einfuehrungInOesterreich.jahr := by decide

/-- Befund (§ 0): Die jüngste genannte Novelle liegt nach der Einführung in Österreich. -/
theorem juengste_novelle_nach_einfuehrung : einfuehrungInOesterreich.jahr < juengsteNovelleBgbl.2 := by decide

/-- Alle Kopfdaten wörtlich festgehalten: Stammfassung 219/1897, Einführung am 1. 3. 1939, Novelle 61/2026, Erfassungsstichtag 1. 1. 1991; die Daten sind gültig, der Stichtag liegt nach der Einführung. -/
theorem kopf_beispiel :
    stammfassung = (219, 1897) ∧ einfuehrungInOesterreich = ⟨1939, 3, 1⟩ ∧ erfassungsstichtag = ⟨1991, 1, 1⟩ ∧
      Datum.gueltig einfuehrungInOesterreich = true ∧ Datum.gueltig erfassungsstichtag = true ∧
      juengsteNovelleBgbl = (61, 2026) ∧ Datum.lt einfuehrungInOesterreich erfassungsstichtag = true := by decide

end AustrianLawLean.UGB.Gesetzeskopf
