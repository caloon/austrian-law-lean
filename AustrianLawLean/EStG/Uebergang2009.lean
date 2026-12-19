import AustrianLawLean.StGB.Uebergang2009Nr135

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 135/2009 (Art. 79): Inkrafttreten der Änderung des EStG 1988 (Art. 27)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Art. 79 (`NOR40115105`) aus BGBl. I Nr. 135/2009 (Gesetz mit vielen Änderungsartikeln; das Einkommensteuergesetz 1988 ändert dessen Art. 27). Der Text von Art. 79 ist derselbe wie der bei den anderen Gesetzen geführte Anmerkungsartikel des Änderungsgesetzes. Er ist beim StGB (`NOR40114228`) bereits in `StGB.Uebergang2009Nr135` modelliert (Abs. 1 als Liste der Artikel mit Inkrafttreten am 1. Jänner 2010, Abs. 2 als Urteilsregel); dieses Modul verwendet jene Definitionen und schreibt nur die Anwendung auf Art. 27 (EStG 1988) hin, ohne sie zu doppeln.

Zitate:
* **Art. 79 EStG (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (VwGH, VfGH und Justiz): Das RIS führt Rechtsprechung zu den Übergangsbestimmungen eines Änderungsgesetzes nicht unter der Normbezeichnung dieses Artikels (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘). Für Abs. 2 siehe die Rechtsprechung im Modul `StGB.Uebergang2009Nr135`; für das EStG 1988 wurde keine eigene abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs. 1 nennt Art. 27 als „Änderung des Einkommensteuergesetzes 1988“ mit Inkrafttreten am 1. Jänner 2010. Ab wann die geänderten Bestimmungen des EStG 1988 anzuwenden sind (etwa für Veranlagungszeiträume), sagt Abs. 1 nicht; dafür müsste Art. 27 selbst (er steht nicht in diesem Dokument) oder eine eigene Übergangsbestimmung gelesen werden. Das Modell sagt dazu nichts.
* Abs. 2 spricht von „Strafbestimmungen“ aller geänderten Gesetze. Ob Art. 27 (EStG 1988) selbst Strafbestimmungen ändert, wurde nicht geprüft; `urteilsregel_art27` nimmt es als Eingabe (`art27AendertStrafbestimmung`) und gibt ohne diese Voraussetzung `none`.

## Befunde

* **Inkrafttreten (Abs. 1; `inkraftEStG`, `inkraftEStG_grenzen`):** Art. 27 (Änderung des Einkommensteuergesetzes 1988) ist in der Aufzählung des Abs. 1 genannt und tritt am 1. Jänner 2010 in Kraft; der davor liegende Art. 26 und der folgende Art. 32 sind nicht genannt (`none`, nicht „anderer Tag“).
* **Urteilsregel (Abs. 2; `urteilsregel_art27`):** Sie greift nur, wenn Art. 27 die Strafbestimmung ändert (Eingabe, nicht geprüft). Der Stichtag der Urteilsregel ist das Inkrafttreten nach Abs. 1; ein Urteil erster Instanz vom 31. Dezember 2009 schließt die geänderten Strafbestimmungen aus, eines vom 1. Jänner 2010 nicht.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft.

## Mutationstest

Der Lauf von `tools/mutiere.py` fand für `inkraftEStG` keinen gültigen Mutanten; von Hand geprüft (Nummer des Artikels 26 oder 28, `none`): alle getötet (`inkraftEStG_grenzen`).

## Nicht modelliert

Nichts: Abs. 1 und Abs. 2 sind durch Definitionen und Sätze erfasst (soweit in `StGB.Uebergang2009Nr135` modelliert, nicht gedoppelt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 79 EStG 1988 (BGBl. I Nr. 135/2009: Inkrafttreten der Änderung des EStG 1988, Urteil vor Inkrafttreten) | `inkraftEStG_grenzen`, `urteilsregel_art27_stichtag`

namespace AustrianLawLean.EStG.Uebergang2009

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGB.UebergangUrteilsregel
open AustrianLawLean.StGB.Uebergang2009Nr135 (inkraft2010 inkraftDatum urteilsregel)

/-- Die Nummer des Artikels des Änderungsgesetzes, der das Einkommensteuergesetz 1988 ändert (Abs. 1: „Art. 27 (Änderung des Einkommensteuergesetzes 1988)“). -/
def artikelEStG : Nat := 27

/-- Art. 79 Abs. 1 (BGBl. I Nr. 135/2009), für Art. 27 (Änderung des Einkommensteuergesetzes 1988):
    @key art79/abs1
    Art. 27 tritt mit 1. Jänner 2010 in Kraft (Aufzählung in Abs. 1, nach `StGB.Uebergang2009Nr135.inkraftDatum`). -/
def inkraftEStG : Option Datum := inkraftDatum artikelEStG

/-- Art. 79 Abs. 2 (BGBl. I Nr. 135/2009), mit dem Inkrafttreten von Art. 27 (1. Jänner 2010) als Stichtag:
    @key art79/abs2/satz1
    @key art79/abs2/satz2
    Abs. 2 gilt nur für „die durch dieses Bundesgesetz geänderten Strafbestimmungen“. `art27AendertStrafbestimmung` sagt, ob Art. 27
    (Änderung des Einkommensteuergesetzes 1988) die fragliche Strafbestimmung ändert; das ist Eingabe und wurde nicht geprüft. Ändert Art. 27 sie
    nicht, regelt Abs. 2 für sie nichts (`none`). Sonst: Urteil erster Instanz vor dem Inkrafttreten: nicht anzuwenden; nach Aufhebung aus
    einem der fünf Gründe ist nach §§ 1 und 61 StGB vorzugehen (nach `StGB.Uebergang2009Nr135.urteilsregel`). -/
def urteilsregel_art27 (art27AendertStrafbestimmung : Bool) (urteil : Option Datum) (schicksal : Option Schicksal) :
    Option Vorgehen :=
  if art27AendertStrafbestimmung then urteilsregel inkraft2010 urteil schicksal else none

/-- **Satz (Inkrafttreten, beidseitig):** Art. 27 ist aufgezählt und tritt am 1. Jänner 2010 in Kraft; Art. 26, 32 und 79 sind es nicht. -/
theorem inkraftEStG_grenzen :
    inkraftEStG = some ⟨2010, 1, 1⟩ ∧ inkraftDatum 26 = none ∧ inkraftDatum 32 = none ∧ inkraftDatum 79 = none ∧
    inkraftEStG = some inkraft2010 ∧ artikelEStG = 27 ∧ inkraftDatum 28 = some inkraft2010 := by
  decide

/-- **Satz (Urteilsregel, beidseitig):** Ändert Art. 27 die Strafbestimmung, bleibt ein Urteil erster Instanz vom 31. Dezember 2009 vom neuen Strafrecht
    ausgeschlossen, eines vom 1. Jänner 2010 nicht; nach Aufhebung wegen Nichtigkeitsbeschwerde oder Erneuerung gilt „§§ 1 und 61“. Ändert er sie
    nicht, regelt Abs. 2 nichts, auch nicht für das Urteil vom 31. Dezember 2009. Der Stichtag ist das Inkrafttreten nach Abs. 1. -/
theorem urteilsregel_art27_stichtag :
    urteilsregel_art27 true (some ⟨2009, 12, 31⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    urteilsregel_art27 true (some ⟨2010, 1, 1⟩) (some .bestehend) = none ∧
    urteilsregel_art27 true (some ⟨2009, 12, 31⟩) (some (.aufgehoben .nichtigkeitsbeschwerde)) = some .nachParagraphen1Und61 ∧
    urteilsregel_art27 true (some ⟨2009, 12, 31⟩) (some (.aufgehoben .erneuerung)) = some .nachParagraphen1Und61 ∧
    urteilsregel_art27 true none (some .bestehend) = none ∧
    urteilsregel_art27 false (some ⟨2009, 12, 31⟩) (some .bestehend) = none ∧
    urteilsregel_art27 false (some ⟨2009, 12, 31⟩) (some (.aufgehoben .erneuerung)) = none ∧
    inkraftEStG = some inkraft2010 := by
  decide

end AustrianLawLean.EStG.Uebergang2009
