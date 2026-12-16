import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Bundes-Verfassungsgesetzes (§ 0 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): § 0 (`NOR11001371`).
Das Dokument ist das Kopfdokument des Gesetzes und wird im RIS mit dem Datum 1. 1. 1995 angezeigt.

Zitate:
* **§ 0 B-VG (Kopfdokument), Titel:** „Bundes-Verfassungsgesetz (B-VG)“.
* **§ 0 B-VG, Stammfassung:** „StF: BGBl. Nr. 1/1930“.
* **§ 0 B-VG, Inkrafttreten (Hinweis des RIS):** „wird zu Dokumentationszwecken als Datum des Inkrafttretens aller Bestimmungen des B-VG der 19. Dezember 1945 angenommen“.
* **§ 0 B-VG, jüngste genannte Novelle:** „BGBl. I Nr. 41/2026“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke. Ob das B-VG schon am 1. Mai 1945 oder erst am 19. Dezember 1945 wieder in
Kraft trat, nennt der Hinweis selbst „strittig“; das Datum ist nur eine Dokumentationsannahme des RIS.

## Befunde

* **Stammfassung vor dem dokumentierten Inkrafttreten (`stammfassung_vor_inkrafttreten`):** 1930 gegenüber dem 19. 12. 1945.
* **Die jüngste genannte Novelle liegt nach der Stammfassung (`juengste_novelle_nach_stammfassung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummer, Jahre und Novelle.

**Annahme:** Das Datum des Inkrafttretens ist der Dokumentationsannahme des RIS-Hinweises entnommen; es ist keine Regel des B-VG.

**Mutationstest:** `stammfassung_vor_inkrafttreten` und `juengste_novelle_nach_stammfassung` vergleichen nur Konstanten des Kopfes; die Konstanten selbst legen `kopf_beispiel` und `inkrafttreten_datum` fest, daher gibt es für diese beiden Sätze keinen brechenden Mutanten.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten (Stammfassung, dokumentiertes
  Inkrafttreten, jüngste genannte Novelle); die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat sind nur zitiert, nicht als
  Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 B-VG: Kopf des Gesetzes (Titel, Stammfassung BGBl. Nr. 1/1930, dokumentiertes Inkrafttreten, jüngste genannte Novelle) | `stammfassung_vor_inkrafttreten`, `juengste_novelle_nach_stammfassung`, `kopf_beispiel`

namespace AustrianLawLean.BVG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 1/1930“): Nummer 1 des Jahres 1930. -/
def stammfassungBgbl : Nat × Nat := (1, 1930)

/-- Als Datum des Inkrafttretens angenommen (Hinweis im Kopfdokument): 19. Dezember 1945. -/
def inkrafttretenDokumentiert : Datum := ⟨1945, 12, 19⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 41/2026“): Nummer 41 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (41, 2026)

/-- Befund (§ 0): Das Jahr der Stammfassung liegt vor dem Jahr des dokumentierten Inkrafttretens. -/
theorem stammfassung_vor_inkrafttreten : stammfassungBgbl.2 < inkrafttretenDokumentiert.jahr := by decide

/-- Befund (§ 0): Das Jahr der jüngsten genannten Novelle liegt nach dem Jahr der Stammfassung. -/
theorem juengste_novelle_nach_stammfassung : stammfassungBgbl.2 < juengsteNovelleBgbl.2 := by decide

/-- Das dokumentierte Datum: 19. Dezember 1945 (Jahr, Monat und Tag je für sich). -/
theorem inkrafttreten_datum :
    inkrafttretenDokumentiert.jahr = 1945 ∧ inkrafttretenDokumentiert.monat = 12 ∧ inkrafttretenDokumentiert.tag = 19 := by decide

/-- Nicht-Leerheit: Nummer 1 und Jahr 1930, gültiges Datum, Novelle 41/2026. -/
theorem kopf_beispiel :
    stammfassungBgbl = (1, 1930) ∧ Datum.gueltig inkrafttretenDokumentiert = true ∧ juengsteNovelleBgbl = (41, 2026) := by decide

end AustrianLawLean.BVG.Gesetzeskopf
