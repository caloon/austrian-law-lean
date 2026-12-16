import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenrechtliche Vorschriften (§ 57 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 57 (`NOR12032547`).

Zitate:
* **§ 57 MRG:**
  * § 57 Abs 1: „Die Beträge, die der Nachmieter dem Vermieter im Sinne des § 27 Abs. 1 Z 1 des Mietrechtsgesetzes zur teilweisen oder gänzlichen Deckung des vom Vermieter dem Vormieter geleisteten Ersatzes von Aufwendungen nach § 10 des Mietrechtsgesetzes leistet, gelten nicht als Entgelt im Sinne des Umsatzsteuergesetzes 1972.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 57 hat die Abfrage im RIS keine Treffer ergeben (das heißt nur: unter dieser Norm ist nichts verzeichnet). VwGH und VfGH nicht abgefragt.
Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 57 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 57 Abs 1 verweist auf das Umsatzsteuergesetz 1972; ob und in welchem Umfang diese Fiktion im geltenden Umsatzsteuerrecht noch wirkt, wurde nicht geprüft (nicht abgefragt).
* Absatz 2 (Änderung des Einkommensteuergesetzes 1972) ist im RIS nur als Anmerkung enthalten.

## Befunde

* **Fiktion (§ 57 Abs 1; `entgelt_grenzen`):** Ersatzzahlungen des Nachmieters gelten nicht als Entgelt im Sinne des Umsatzsteuergesetzes 1972; sonst keine Aussage.

**Annahmen:** Ob eine Zahlung unter § 27 Abs 1 Z 1 MRG fällt, ist Eingabe (`Zahlung`).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 57 MRG (Umsatzsteuer: Ersatzzahlungen des Nachmieters) | `entgelt_grenzen`

namespace AustrianLawLean.MRG.AbgabenrechtlicheVorschriften

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Art einer Leistung des Nachmieters an den Vermieter. -/
inductive Zahlung where
  /-- Beträge im Sinne des § 27 Abs 1 Z 1 MRG zur teilweisen oder gänzlichen Deckung des vom Vermieter dem Vormieter geleisteten Ersatzes von Aufwendungen nach § 10 MRG. -/
  | ersatzDerAufwendungen
  /-- Jede andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 57 Abs 1 MRG:
    @key p57/abs1
    Beträge, die der Nachmieter zur Deckung des vom Vermieter dem Vormieter geleisteten Ersatzes von Aufwendungen nach § 10 MRG leistet, gelten nicht als Entgelt im Sinne des Umsatzsteuergesetzes 1972 (`nein`); für andere Leistungen sagt § 57 nichts (`offen`). Absatz 2 (Änderung des Einkommensteuergesetzes 1972, BGBl. Nr. 440/1972) steht im RIS nur als Anmerkung und ist nicht modelliert. -/
def giltAlsEntgelt : Zahlung → Wertung
  | .ersatzDerAufwendungen => nein
  | .sonstige => offen

/-- **Befund:** Ersatzzahlungen sind kein Entgelt, bei anderen Leistungen schweigt die Bestimmung. -/
theorem entgelt_grenzen :
    giltAlsEntgelt .ersatzDerAufwendungen = nein ∧ giltAlsEntgelt .sonstige = offen := by
  decide

end AustrianLawLean.MRG.AbgabenrechtlicheVorschriften
