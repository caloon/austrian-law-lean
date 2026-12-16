import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Bundespflegegeldgesetzes (§ 0 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Bundespflegegeldgesetz (BPGG, BGBl. Nr. 110/1993,
Gesetzesnummer `10008859`): § 0 (`NOR40249142`, Kopfdokument des Gesetzes, mit Inkrafttreten 1. 7. 2023 angezeigt).

Zitate:
* **§ 0 BPGG (Kopfdokument), Titel:** „Bundesgesetz, mit dem ein Pflegegeld eingeführt wird (Bundespflegegeldgesetz — BPGG)“.
* **§ 0 BPGG, Stammfassung:** „StF: BGBl. Nr. 110/1993“.
* **§ 0 BPGG, jüngste genannte Novelle:** „BGBl. I Nr. 213/2022“.
* **§ 0 BPGG, Unionsrecht:** Das Kopfdokument nennt hinter einzelnen Novellen umgesetzte Richtlinien als CELEX-Nummern, etwa
  „[CELEX-Nr.: 31997L0078, 32001L0089]“ bei „BGBl. I Nr. 71/2003“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen, Inhaltsverzeichnis und Vermerke.

## Befunde

* **Das Kopfdokument ist nicht auf dem Stand des Gesetzestextes (`jungsteNovelle_vor_anzeigedatum`):** Als jüngste Novelle
  nennt es BGBl. I Nr. 213/2022, zeigt aber das Datum 1. 7. 2023 an, und der Gesetzestext enthält Bestimmungen, die erst ab
  1. 7. 2023 gelten (§ 21g, § 21h, Angehörigenbonus). Die Angabe „zuletzt geändert durch BGBl. I Nr. 213/2022“ ist deshalb
  nicht die Liste aller Änderungen; welche späteren Novellen im Kopf fehlen, ist nicht geprüft.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet die Kundmachungsnummer, die jüngste genannte Novelle und das Datum.

**Annahme:** Das Anzeigedatum ist aus dem im RIS angezeigten Kopf gelesen („01.07.2023“ hinter „BG § 0“); es sagt nichts
darüber, welche Fassung des Gesetzes an diesem Tag galt. Die Inkrafttretensbestimmungen (§ 49 ff.) sind nicht Teil dieses Moduls.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Daten (Kundmachung,
  jüngste Novelle, Anzeigedatum); das Inhaltsverzeichnis, die einzelnen Novellen mit Fundstellen im Nationalrat und Bundesrat
  und die CELEX-Nummern sind nur zitiert, nicht als Daten geführt.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 16 Mutanten, 16 gültig, 16 getötet, 0 überlebt.

* **Überlebende:** Keine.
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** Keine.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 BPGG (Kopf) | `jungsteNovelle_vor_anzeigedatum`, `kopf_beispiel`

namespace AustrianLawLean.BPGG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 110/1993“): Bundesgesetzblatt Nummer 110 des Jahres 1993. -/
def stammfassungBgbl : Nat × Nat := (110, 1993)

/-- Die jüngste im Kopfdokument genannte Novelle („BGBl. I Nr. 213/2022“): Nummer und Jahr. -/
def juengsteNovelle : Nat × Nat := (213, 2022)

/-- Das im Kopfdokument angezeigte Datum („01.07.2023“). -/
def anzeigedatum : Datum := ⟨2023, 7, 1⟩

/-- Der früheste Beginn des Angehörigenbonus nach dem Gesetzestext (§ 21g Abs 2 Satz 1: frühestens ab 1. Juli 2023).  -/
def angehoerigenbonusFruehestens : Datum := ⟨2023, 7, 1⟩

/-- Befund (§ 0): Der Gesetzestext enthält den Angehörigenbonus ab 1. Juli 2023 (`angehoerigenbonusFruehestens`), die im Kopf genannte jüngste Novelle ist aber von 2022 und liegt vor diesem
Tag; das Kopfdokument nennt also nicht alle Änderungen, die der Gesetzestext schon enthält. Das Anzeigedatum des Kopfes fällt mit dem Beginn des Angehörigenbonus zusammen. -/
theorem jungsteNovelle_vor_anzeigedatum :
    juengsteNovelle.2 < angehoerigenbonusFruehestens.jahr ∧ anzeigedatum = angehoerigenbonusFruehestens ∧ stammfassungBgbl.2 < juengsteNovelle.2 := by decide

/-- Das Anzeigedatum ist der 1. Juli 2023. -/
theorem anzeigedatum_tag : anzeigedatum.jahr = 2023 ∧ anzeigedatum.monat = 7 ∧ anzeigedatum.tag = 1 := by decide

/-- Nicht-Leerheit: Die Kundmachung, die jüngste Novelle und das Anzeigedatum sind gesetzt, und das Datum ist ein gültiger Kalendertag. -/
theorem kopf_beispiel :
    stammfassungBgbl = (110, 1993) ∧ juengsteNovelle = (213, 2022) ∧ Datum.gueltig anzeigedatum = true := by decide

end AustrianLawLean.BPGG.Gesetzeskopf
