import AustrianLawLean.Grundlagen.Datum

/-!
# Tätigkeitsbericht des Verwaltungsgerichtshofes (§ 20 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 20 (`NOR40148055`).

Das Modul erfasst die Pflicht nach § 20 VwGG: Der Bericht über das Jahr wird erst nach dessen Schluss verfasst und dem
Bundeskanzler mitgeteilt. Beschlossen wird der Tätigkeitsbericht von der Vollversammlung (§ 10 Abs 2 Z 4,
`AustrianLawLean.VwGG.Leitung`). Der Paragraph nennt keine Frist für die Mitteilung; das Modell erfindet keine.

Zitate:
* **§ 20 VwGG:**
  * § 20: „Der Verwaltungsgerichtshof verfasst nach Schluss jedes Jahres einen Bericht über seine Tätigkeit und die hiebei gesammelten Erfahrungen und teilt diesen Bericht dem Bundeskanzler mit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): § 20 VwGG ohne Treffer. Das heißt nur,
dass unter der Norm „VwGG §20“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat keinen Treffer; die Rechtsprechung des Verwaltungsgerichtshofes
wurde **nicht abgefragt**.

## Befunde

* **Der Bericht über ein Jahr kann erst am 1. Jänner des Folgejahres verfasst sein (`berichtspflichtErfuellt`):** „nach Schluss jedes
  Jahres“ heißt: nach dem 31. Dezember; am 31. Dezember selbst ist die Pflicht noch nicht erfüllt (`berichtspflicht_grenzen`).
* **Keine Frist:** Der Paragraph nennt keinen Endtermin; deshalb gibt es keinen Ausgang „verspätet“ (Schweigen ist kein „zu spät“).
* **Die Vollversammlung beschließt den Bericht:** § 10 Abs 2 Z 4 nennt ihn unter den Aufgaben der Vollversammlung nach Z 1 bis 4; das
  Modell `AustrianLawLean.VwGG.Leitung` führt ihn als `Aufgabe.taetigkeitsbericht`. Hier ist es nur festgehalten, nicht gerechnet.

**Annahmen:**

* Das Verfassen und die Mitteilung zählen als erfüllt, wenn der Bericht nach Schluss des Berichtsjahres verfasst und an dem Tag
  oder später dem Bundeskanzler mitgeteilt wurde.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 16. Dezember 2026): 11 Mutanten, 11 gültig, 11 getötet, 0 überlebt. Ein erster Lauf hatte zwei Überlebende
(Monat 13 und Tag 32 im Vergleich mit dem 31. 12.; äquivalent, weil ungültige Daten): Sie sind jetzt getötet, weil `berichtspflicht_eigenschaften`
die Beziehung zwischen Verfassen und Berichtsjahr als Satz festhält. Der frühere Satz `taetigkeitsbericht_vollversammlung` (nur eine
Definitionsgleichung ohne brechenden Mutanten) ist ersetzt.

## Nicht modelliert

* Der Inhalt des Berichts („Tätigkeit und die hiebei gesammelten Erfahrungen“) hat keine prüfbare Größe; das Modell prüft nur Zeitpunkt und Adressat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 VwGG (Bericht nach Schluss des Jahres, Mitteilung an den Bundeskanzler) | `berichtspflicht_grenzen`, `berichtspflicht_eigenschaften`

namespace AustrianLawLean.VwGG.Taetigkeitsbericht

open AustrianLawLean.Grundlagen

/-- **§ 20:** Der Verwaltungsgerichtshof verfasst nach Schluss jedes Jahres einen Bericht über seine Tätigkeit und teilt ihn dem
Bundeskanzler mit. Die Pflicht für das Berichtsjahr `jahr` ist erfüllt, wenn der Bericht nach dem 31. Dezember des Jahres verfasst
wurde, die Mitteilung nicht vor dem Verfassen erfolgte und sie an den Bundeskanzler ging.
@key p20/t1 -/
def berichtspflichtErfuellt (jahr : Nat) (verfasstAm mitgeteiltAm : Datum) (anBundeskanzler : Bool) : Bool :=
  Datum.lt ⟨jahr, 12, 31⟩ verfasstAm && Datum.le verfasstAm mitgeteiltAm && anBundeskanzler

/-- Grenzfälle: Am 31. Dezember des Jahres ist der Bericht noch nicht „nach Schluss des Jahres“, am 1. Jänner schon; eine
Mitteilung vor dem Verfassen oder an einen anderen Adressaten erfüllt die Pflicht nicht. -/
theorem berichtspflicht_grenzen :
    berichtspflichtErfuellt 2026 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true = true ∧
    berichtspflichtErfuellt 2026 ⟨2026, 12, 31⟩ ⟨2027, 1, 10⟩ true = false ∧
    berichtspflichtErfuellt 2026 ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ true = false ∧
    berichtspflichtErfuellt 2026 ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false = false := by
  decide

/-- Nicht-Leerheit: Es gibt einen Bericht, der die Pflicht erfüllt. -/
theorem berichtspflicht_nicht_leer : ∃ j v m, berichtspflichtErfuellt j v m true = true :=
  ⟨2026, ⟨2027, 2, 1⟩, ⟨2027, 2, 2⟩, by decide⟩

/-- Eigenschaft: Eine erfüllte Berichtspflicht heißt, dass der Bericht nach dem 31. Dezember des Berichtsjahres verfasst wurde, nicht
vor dem Verfassen mitgeteilt wurde und dem Bundeskanzler zuging; ein Bericht, der schon im Berichtsjahr verfasst wurde, erfüllt sie nie. -/
theorem berichtspflicht_eigenschaften (jahr : Nat) (v m : Datum) (b : Bool)
    (h : berichtspflichtErfuellt jahr v m b = true) :
    Datum.lt ⟨jahr, 12, 31⟩ v = true ∧ Datum.le v m = true ∧ b = true := by
  unfold berichtspflichtErfuellt at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩
