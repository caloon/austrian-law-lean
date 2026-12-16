import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.MRG.Ausserkrafttreten

/-!
# Übergangsregelung zum 4. Mietrechtlichen Inflationslinderungsgesetz (§§ 49j, 50, 51, 52, 52a MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 49j (`NOR40268864`), § 50 (`NOR12032540`), § 51 (`NOR12032541`), § 52 (`NOR12032542`), § 52a (`NOR12037231`).

Zitate:
* **§ 49j MRG:**
  * § 49j Abs 1: „Die Änderungen des § 15a und des § 16 durch das 4. Mietrechtliche Inflationslinderungsgesetz, BGBl. I Nr. 12/2025, treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 49j Abs 2 Satz 1: „§ 16 Abs. 6 in der Fassung des 4. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 12/2025, gilt für Valorisierungen nach der am 1. Juli 2023 mietrechtlich wirksam gewordenen Erhöhung (BGBl. II Nr. 170/2023).“
  * § 49j Abs 2 Satz 2: „Die durch das 3. Mietrechtliche Inflationslinderungsgesetz, BGBl. I Nr. 176/2023, für den 1. April 2025 vorgesehene Veränderung der Beträge entfällt.“
* **§ 50 MRG:**
  * § 50: „Die Gemeinden, auf die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes die Voraussetzungen des § 39 Abs. 1 zutreffen, sind durch die Kundmachung der Bundesminister für Justiz und für Inneres, BGBl. Nr. 299/1979, bestimmt.“
* **§ 51 MRG:**
  * § 51 Satz 1: „Für die Anwendung des für die Mietzinsreserve bestimmten Verrechnungszeitraums von zehn Jahren gilt für die Übergangszeit von drei Jahren die Beschränkung, daß dieser Verrechnungszeitraum nicht vor dem 1. Jänner 1975 beginnt.“
  * § 51 Satz 2: „Die Verrechnung der Mietzinsreserve aus der Zeit vor dem Inkrafttreten dieses Bundesgesetzes richtet sich nach den bisherigen Vorschriften des Mietengesetzes.“
* **§ 52 MRG:**
  * § 52: „Die in einem vor dem Inkrafttreten dieses Bundesgesetzes geschlossenen Darlehens- oder Kreditvertrag rechtswirksam vereinbarte Abtretung oder Verpfändung der Teilbeträge der Hauptmietzinse, die nach den bisherigen Vorschriften des Mietengesetzes von der Verwendungs- und Verrechnungspflicht ausgenommen waren, wird von der Exekutionsbeschränkung nach § 42 nicht erfaßt.“
* **§ 52a MRG:**
  * § 52a: „Ein vor dem 1. März 1994 zugunsten eines Darlehens oder Kredits zur Finanzierung von Erhaltungsarbeiten an einer Liegenschaft begründetes Pfandrecht geht dem Vorzugspfandrecht nach § 42a im Rang vor, soweit der Darlehens- oder Kreditbetrag tatsächlich für Erhaltungsarbeiten verwendet wurde.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen ist RS0008712 (zu den §§ 51 und 52 gespeichert). Zu den §§ 49j, 50 und 52a hat die Abfrage im RIS keine Treffer ergeben (das heißt nur: unter dieser Norm ist nichts verzeichnet). VwGH und VfGH nicht abgefragt.
Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 49j (0 Treffer), § 50 (0 Treffer), § 51 (1 Treffer), § 52 (1 Treffer), § 52a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 51, OGH **RS0008712** (`ECLI:AT:OGH0002:1983:RS0008712`, 6Ob668/83; 1983-05-26): »§ 5 ABGB findet mangels gegenteiliger Anordnung im MRG volle Anwendung.«
* § 52, OGH **RS0008712** (`ECLI:AT:OGH0002:1983:RS0008712`, 6Ob668/83; 1983-05-26): »§ 5 ABGB findet mangels gegenteiliger Anordnung im MRG volle Anwendung.«

**Einordnung:** RS0008712 (§ 5 ABGB, keine Rückwirkung ohne gegenteilige Anordnung) ist der allgemeine Grundsatz hinter den Stichtagsregeln dieses Moduls; ein eigener Satz zu § 51 oder § 52 folgt daraus nicht und ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 49j Abs 1 knüpft an die Kundmachung an; der Tag der Kundmachung steht nicht im Text und ist Eingabe.
* § 51 Satz 1 spricht von einer „Übergangszeit von drei Jahren“; das Modell rechnet ab dem Inkrafttreten (1. Jänner 1982) bis zum Tag vor dem dritten Jahrestag (`abs51_52a_grenzen`).
* § 52a sagt nicht, in welcher Reihenfolge mehrere vorrangige Pfandrechte untereinander stehen; modelliert ist nur der Betrag (`vorrangBetrag`).

## Befunde

* **4. Mietrechtliches Inflationslinderungsgesetz (§ 49j; `abs49j_grenzen`):** Neue Valorisierung nur nach der am 1. Juli 2023 wirksam gewordenen Erhöhung; die für den 1. April 2025 vorgesehene Veränderung der Beträge entfällt.
* **Mietzinsreserve, Abtretung, Pfandrechte (§§ 51, 52, 52a; `abs51_52a_grenzen`):** Verrechnungszeitraum in der Übergangszeit nicht vor dem 1. Jänner 1975; ältere Abtretungen unterliegen nicht der Exekutionsbeschränkung des § 42; ältere Pfandrechte gehen dem Vorzugspfandrecht bis zur Höhe der verwendeten Mittel vor.

**Annahmen:** Alle Tage sind Eingaben ohne Voreinstellung; Beträge sind in Cent. Die Wirksamkeit der Abtretung nach damaligem Recht ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert p50/t1: Bestimmung der Gemeinden, auf die § 39 Abs 1 zutrifft, durch Kundmachung (BGBl. Nr. 299/1979); der Inhalt der Kundmachung wurde nicht gelesen, die Gemeindeliste ist hier nicht modelliert; nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49j, 50, 51, 52, 52a MRG (4. Mietrechtliches Inflationslinderungsgesetz, Mietzinsreserve, Abtretung, Pfandrechte), OGH RS0008712 | `abs49j_grenzen`, `abs51_52a_grenzen`

namespace AustrianLawLean.MRG.UebergangsregelungMietrechtlichenInflationslinderungsgesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor nach)
open AustrianLawLean.MRG.Ausserkrafttreten (inkraft neuWennNach bisherigWennVor)

/-! ## § 49j: 4. Mietrechtliches Inflationslinderungsgesetz (BGBl. I Nr. 12/2025) -/

/-- § 49j Abs 1 MRG:
    @key p49j/abs1
    Die Änderungen des § 15a und des § 16 treten mit dem der Kundmachung folgenden Tag in Kraft: der Folgetag des Tages der Kundmachung (`kundmachung`, Eingabe, im Text nicht genannt). -/
def inkraft2025 (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- § 49j Abs 2 Satz 1 MRG:
    @key p49j/abs2/satz1
    § 16 Abs 6 in der neuen Fassung gilt für Valorisierungen nach der am 1. Juli 2023 mietrechtlich wirksam gewordenen Erhöhung (`neuWennNach`: Valorisierung wirksam nach dem 1. Juli 2023). -/
def valorisierung2025 (wirksamAm : Datum) : Anwendung := neuWennNach ⟨2023, 7, 1⟩ wirksamAm

/-- § 49j Abs 2 Satz 2 MRG:
    @key p49j/abs2/satz2
    Die durch das 3. Mietrechtliche Inflationslinderungsgesetz für den 1. April 2025 vorgesehene Veränderung der Beträge entfällt (`ja`, wenn die Veränderung für diesen Tag vorgesehen war); für andere Tage sagt Satz 2 nichts (`offen`). -/
def veraenderungEntfaellt (vorgesehenFuer : Datum) : Wertung :=
  if vorgesehenFuer = ⟨2025, 4, 1⟩ then ja else offen

theorem abs49j_grenzen :
    inkraft2025 ⟨2025, 2, 28⟩ = ⟨2025, 3, 1⟩ ∧ inkraft2025 ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧
    valorisierung2025 ⟨2023, 7, 2⟩ = .neu ∧ valorisierung2025 ⟨2023, 7, 1⟩ = .ungeregelt ∧ valorisierung2025 ⟨2022, 4, 1⟩ = .ungeregelt ∧
    veraenderungEntfaellt ⟨2025, 4, 1⟩ = ja ∧ veraenderungEntfaellt ⟨2025, 4, 2⟩ = offen ∧ veraenderungEntfaellt ⟨2024, 4, 1⟩ = offen := by
  decide

/-! ## §§ 51, 52 und 52a: Mietzinsreserve, Abtretung, Pfandrechte -/

/-- § 51 Satz 1 MRG:
    @key p51/t1/satz1
    In der Übergangszeit von drei Jahren ab dem Inkrafttreten (1. Jänner 1982 bis 31. Dezember 1984) darf der Verrechnungszeitraum von zehn Jahren für die Mietzinsreserve nicht vor dem 1. Jänner 1975 beginnen: der Beginn ist der spätere von regulärem Beginn und 1. Jänner 1975; außerhalb der Übergangszeit gilt der reguläre Beginn. -/
def verrechnungsbeginn (tag regulaerBeginn : Datum) : Datum :=
  if Datum.le inkraft tag && Datum.lt tag (Datum.plusJahre inkraft 3) && Datum.lt regulaerBeginn ⟨1975, 1, 1⟩ then ⟨1975, 1, 1⟩ else regulaerBeginn

/-- § 51 Satz 2 MRG:
    @key p51/t1/satz2
    Die Verrechnung der Mietzinsreserve aus der Zeit vor dem Inkrafttreten richtet sich nach den bisherigen Vorschriften des Mietengesetzes (`.bisherig`, wenn der Verrechnungstag vor dem Inkrafttreten liegt). -/
def mietzinsreserveBisherig (zeitraumTag : Datum) : Anwendung := bisherigWennVor inkraft zeitraumTag

/-- § 52 MRG:
    @key p52/t1
    Eine in einem vor dem Inkrafttreten geschlossenen Darlehens- oder Kreditvertrag rechtswirksam vereinbarte Abtretung oder Verpfändung der von der Verwendungs- und Verrechnungspflicht ausgenommenen Teilbeträge wird von der Exekutionsbeschränkung nach § 42 nicht erfasst (`nein`: die Beschränkung greift nicht). Ob die Vereinbarung rechtswirksam war, ist eine Wertung (`rechtswirksam`); fehlt die Wirksamkeit oder ist der Vertrag jünger, sagt § 52 nichts (`offen`). -/
def exekutionsbeschraenkungGreift (vertragAm : Datum) (rechtswirksam : Wertung) : Wertung :=
  if vor vertragAm inkraft then (match rechtswirksam with | .ja => nein | _ => offen) else offen

/-- § 52a MRG:
    @key p52a/t1
    Ein vor dem 1. März 1994 zugunsten eines Darlehens oder Kredits zur Finanzierung von Erhaltungsarbeiten begründetes Pfandrecht geht dem Vorzugspfandrecht nach § 42a im Rang vor, soweit der Betrag tatsächlich für Erhaltungsarbeiten verwendet wurde: der vorrangige Betrag (in Cent) ist das Kleinere von Pfandbetrag und verwendetem Betrag; für später begründete Pfandrechte sagt § 52a nichts (`none`). -/
def vorrangBetrag (begruendetAm : Datum) (pfandbetrag verwendet : Nat) : Option Nat :=
  if vor begruendetAm ⟨1994, 3, 1⟩ then some (min pfandbetrag verwendet) else none

theorem abs51_52a_grenzen :
    verrechnungsbeginn ⟨1982, 1, 1⟩ ⟨1970, 1, 1⟩ = ⟨1975, 1, 1⟩ ∧ verrechnungsbeginn ⟨1984, 12, 31⟩ ⟨1970, 1, 1⟩ = ⟨1975, 1, 1⟩ ∧
    verrechnungsbeginn ⟨1983, 1, 1⟩ ⟨1975, 6, 1⟩ = ⟨1975, 6, 1⟩ ∧ verrechnungsbeginn ⟨1985, 1, 1⟩ ⟨1970, 1, 1⟩ = ⟨1970, 1, 1⟩ ∧ verrechnungsbeginn ⟨1981, 12, 31⟩ ⟨1970, 1, 1⟩ = ⟨1970, 1, 1⟩ ∧
    verrechnungsbeginn ⟨1983, 1, 1⟩ ⟨1975, 1, 1⟩ = ⟨1975, 1, 1⟩ ∧ verrechnungsbeginn ⟨1983, 1, 1⟩ ⟨1976, 1, 1⟩ = ⟨1976, 1, 1⟩ ∧
    verrechnungsbeginn ⟨1983, 1, 1⟩ ⟨1974, 12, 31⟩ = ⟨1975, 1, 1⟩ ∧
    mietzinsreserveBisherig ⟨1981, 12, 31⟩ = .bisherig ∧ mietzinsreserveBisherig ⟨1982, 1, 1⟩ = .ungeregelt ∧
    exekutionsbeschraenkungGreift ⟨1981, 12, 31⟩ ja = nein ∧ exekutionsbeschraenkungGreift ⟨1981, 12, 31⟩ nein = offen ∧
    exekutionsbeschraenkungGreift ⟨1981, 12, 31⟩ offen = offen ∧ exekutionsbeschraenkungGreift ⟨1982, 1, 1⟩ ja = offen ∧
    vorrangBetrag ⟨1994, 2, 28⟩ 100 60 = some 60 ∧ vorrangBetrag ⟨1994, 2, 28⟩ 60 100 = some 60 ∧
    vorrangBetrag ⟨1994, 3, 1⟩ 100 60 = none := by
  decide +kernel

end AustrianLawLean.MRG.UebergangsregelungMietrechtlichenInflationslinderungsgesetz
