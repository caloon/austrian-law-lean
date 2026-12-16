import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Online-Rücktritt bei Verbraucherverträgen

Fassung: RIS, Fern- und Auswärtsgeschäfte-Gesetz (FAGG), Gesetzesnummer 20008847,
Fassung vom 15. Dezember 2026.
Dokumentnummern: § 13a (`NOR40279256`) und § 20 (`NOR40279262`), BGBl. I Nr. 59/2026.

Zitate (wörtlich aus dem RIS, CC BY 4.0):

* § 13a Abs. 1 (`NOR40279256`): „Bei Fernabsatzverträgen, die über eine
  Online-Benutzeroberfläche geschlossen werden, hat der Unternehmer sicherzustellen,
  dass dem Verbraucher für den Rücktritt vom Vertrag auch eine Rücktrittsfunktion
  zur Verfügung steht, die den in Abs. 2 bis 4 festgelegten Anforderungen entspricht.“
* § 13a Abs. 4 (`NOR40279256`): „Sobald der Verbraucher die Online-Rücktrittserklärung
  gemäß Abs. 3 ausgefüllt hat, muss er die Möglichkeit haben, dem Unternehmer diese
  Erklärung mittels einer Bestätigungsfunktion zu übermitteln, wobei diese
  Bestätigungsfunktion gut lesbar und ausschließlich mit den Worten
  […] oder einer entsprechenden eindeutigen Formulierung gekennzeichnet sein muss.“
  Die ausdrücklich genannte Beschriftung lautet „Widerruf bestätigen“.
* § 13a Abs. 5 (`NOR40279256`): „Sobald der Verbraucher die Bestätigungsfunktion aktiviert
  hat, hat der Unternehmer dem Verbraucher auf einem dauerhaften Datenträger
  unverzüglich eine Eingangsbestätigung zu übermitteln, die unter anderem den Inhalt
  der Rücktrittserklärung sowie das Datum und die Uhrzeit ihres Eingangs enthält.“
* § 13a Abs. 6 (`NOR40279256`): „Das Rücktrittsrecht des Verbrauchers gilt als innerhalb
  der Rücktrittsfrist ausgeübt, wenn der Verbraucher die Online-Rücktrittserklärung
  vor Ablauf dieser Frist abgegeben hat.“
* § 20 Abs. 5 (`NOR40279262`, Auszug): „§ 13a samt Überschrift, die Abschnittsbezeichnung
  nach § 18 samt Überschrift, die §§ 18a bis 18d jeweils samt Überschrift, § 19 Abs. 1 Z 6a
  und Z 8 bis 10, § 22 sowie der Anhang I in der Fassung des Verbraucherrechts-Änderungsgesetzes
  2026, BGBl. I Nr. 59/2026, treten mit 1. Oktober 2026 in Kraft und sind in dieser Fassung
  auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“

## Rechtsprechung

Nicht abgefragt; das Teilmodell bildet hier nur den Gesetzeswortlaut ab.

## Befunde

Die Abschlussart und der Vertragsstichtag bestimmen den modellierten Anwendungsbereich.
Die Rechtzeitigkeit der abgegebenen Online-Erklärung hängt nicht von der
Eingangsbestätigung des Unternehmers ab.

## Spannungen

Nicht untersucht. Aus der Pflicht, eine Rücktrittsfunktion bereitzustellen, wird
keine Verlängerung der Frist nach § 12 FAGG abgeleitet.

## Annahmen

* Ein erfasster Verbrauchervertrag im Fernabsatz und ein Rücktrittsrecht werden
  außerhalb des Modells geprüft; gewöhnliche Fernabsatzverträge stehen im Fokus.
* `fristende` ist der exklusive Ablaufzeitpunkt auf derselben Zeitachse wie die
  Abgabe. Gleichheit erfüllt die strikte Prüfung „vor Ablauf dieser Frist“ nicht.
* Die Prüfung der Eingangsbestätigung setzt die Aktivierung der Bestätigungsfunktion
  voraus. Unverzüglichkeit ist eine Eingabewertung und keine feste Zeitdauer.

## Nicht modelliert

Keine Finanzdienstleistungen und keine anderen Rücktrittswege; keine Berechnung
der Frist nach §§ 11–12. Die Kennzeichnung und Lesbarkeit der Bestätigungsfunktion
nach Abs. 4 und die technische Verfügbarkeit der Übermittlung bleiben offen.
§ 20 Abs. 5 wird nur für § 13a ausgewertet; die anderen dort genannten Bestimmungen
werden nicht modelliert.

@nicht-modelliert 20008847/p13a/abs2: Kennzeichnung, Zugänglichkeit und dauernde Verfügbarkeit der Rücktrittsfunktion werden nicht geprüft.
@nicht-modelliert 20008847/p13a/abs3: Inhalt, Eingabefelder und Bereitstellung der Online-Rücktrittserklärung werden vorausgesetzt.
@nicht-modelliert 20008847/p20/abs1: Betrifft die frühere Inkrafttretensregel zu § 8 Abs. 4.
@nicht-modelliert 20008847/p20/abs2: Allgemeine Inkrafttretensregel von 2014.
@nicht-modelliert 20008847/p20/abs3: Betrifft die Novelle 2017, nicht § 13a.
@nicht-modelliert 20008847/p20/abs4: Betrifft die Novelle 2022, nicht § 13a.
@nicht-modelliert 20008847/p20/abs6: Anderes Maßnahmenpaket der Novelle 2026.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13a Abs. 1, 4–6 und § 20 Abs. 5 FAGG | `bestaetigung_aendert_rechtzeitigkeit_nicht`, `rechtzeitig_trotz_bestaetigungsmaengel`, `fehlende_tatsachen_bleiben_offen`

namespace AustrianLawLean.FAGG.OnlineRuecktritt

open Grundlagen.Wertung (Wertung)

/-- Tatsachen zum hier abgegrenzten Anwendungsbereich des § 13a Abs. 1 und § 20 Abs. 5 FAGG.
    Ein fehlendes oder ungültiges Kalenderdatum wird nicht als Ausschluss gewertet.
    Fehlende Fakten sind nicht dasselbe wie verneinte Fakten. -/
structure Vertrag where
  abschlussdatum : Option Grundlagen.Datum
  ueberOnlineOberflaecheGeschlossen : Option Bool
  ruecktrittsrecht : Option Bool
  deriving Repr

private def bekannteTatsache (a : Option Bool) : Wertung :=
  match a with
  | none => .offen
  | some b => Wertung.ofBool b

/-- § 13a Abs. 1 iVm § 20 Abs. 5 FAGG: Ist die Online-Rücktrittsfunktion im modellierten
    Fall bereitzustellen? Ein feststehender Ausschluss geht einem offenen Merkmal vor.
    @key 20008847/p13a/abs1
    @key 20008847/p20/abs5 -/
def funktionGeschuldet (v : Vertrag) : Wertung :=
  let abStichtag :=
    match v.abschlussdatum with
    | none => Wertung.offen
    | some d =>
      if d.gueltig then Wertung.ofBool (!d.lt ⟨2026, 10, 1⟩) else Wertung.offen
  abStichtag.und
    ((bekannteTatsache v.ueberOnlineOberflaecheGeschlossen).und
      (bekannteTatsache v.ruecktrittsrecht))

/-- Übermittlung über die Bestätigungsfunktion, § 13a Abs. 4–6 FAGG.
    Das Übermittlungsereignis wird vorausgesetzt, nicht die Gestaltung der Funktion geprüft.
    Der Zeitpunkt von Abgabe und Fristgrenze muss auf derselben Zeitachse liegen.
    @key 20008847/p13a/abs4 -/
inductive OnlineAbgabe where
  | unbekannt
  | nichtAbgegeben
  | abgegeben (zeitpunkt : Option Nat)
  deriving Repr

/-- § 13a Abs. 6 FAGG: War die Online-Erklärung vor dem separat ermittelten Fristende abgegeben?
    Diese Teilfrage setzt einen Fall voraus, auf den § 13a anwendbar ist.
    Bloßes Öffnen oder Ausfüllen des Formulars ist keine Abgabe.
    @key 20008847/p13a/abs6 -/
def onlineRechtzeitig (abgabe : OnlineAbgabe) (fristende : Option Nat) : Wertung :=
  match abgabe, fristende with
  | .nichtAbgegeben, _ => .nein
  | .abgegeben (some zeitpunkt), some grenze => Wertung.ofBool (decide (zeitpunkt < grenze))
  | _, _ => .offen

/-- Eingangsbestätigung des Unternehmers, § 13a Abs. 5 FAGG.
    Unverzüglichkeit ist eine getrennte, ausdrücklich zu treffende Wertung. -/
structure Bestaetigung where
  dauerhafterDatentraeger : Option Bool
  inhaltDerErklaerung : Option Bool
  datumUndUhrzeitDesEingangs : Option Bool
  unverzueglich : Wertung
  deriving Repr

/-- Prüfung nach § 13a Abs. 5 FAGG für einen Fall mit bestätigter Aktivierung der
    Bestätigungsfunktion. Keine Aussage über die Rechtzeitigkeit der Erklärung.
    Unbekannter Versand und feststehender Nichtversand bleiben getrennte Ergebnisse.
    @key 20008847/p13a/abs5 -/
def eingangBestaetigt (versandt : Option Bool) (b : Bestaetigung) : Wertung :=
  (bekannteTatsache versandt).und
    ((bekannteTatsache b.dauerhafterDatentraeger).und
      ((bekannteTatsache b.inhaltDerErklaerung).und
        ((bekannteTatsache b.datumUndUhrzeitDesEingangs).und b.unverzueglich)))

/-- Getrennte Ergebnisse der Absätze 5 und 6 nach feststehender Aktivierung im Anwendungsbereich.
    Auch am Fristende noch unbekannte Bestätigungsdaten gehen in die erste Komponente nicht ein. -/
def abgabeUndBestaetigung (abgabezeit fristende : Option Nat) (versandt : Option Bool)
    (b : Bestaetigung) : Wertung × Wertung :=
  (onlineRechtzeitig (.abgegeben abgabezeit) fristende, eingangBestaetigt versandt b)

/-- Eine Änderung der Bestätigungsfakten ändert das Ergebnis nach Abs. 6 nicht. -/
theorem bestaetigung_aendert_rechtzeitigkeit_nicht (a f : Option Nat)
    (v₁ v₂ : Option Bool) (b₁ b₂ : Bestaetigung) :
    (abgabeUndBestaetigung a f v₁ b₁).1 = (abgabeUndBestaetigung a f v₂ b₂).1 := rfl

/-- Nein: Ein Abschluss per gewöhnlicher E-Mail, hier als nicht über eine
    Online-Benutzeroberfläche geschlossen vorausgesetzt, löst die Funktionspflicht nicht aus. -/
theorem email_ohne_onlineoberflaeche :
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some false, some true⟩ = .nein := by decide

/-- Nein: Das geöffnete, aber nicht abgesendete Formular ist keine Erklärung nach Abs. 6. -/
theorem bloss_geoeffnet_ist_nicht_abgegeben :
    onlineRechtzeitig .nichtAbgegeben none = .nein := by decide

/-- Ja: Eine Abgabe vor Fristende bleibt rechtzeitig, auch bei einer nach eigener Wertung
    nicht unverzüglichen Bestätigung. Bei Abgabe am exklusiven Ende greift Abs. 6 nicht. -/
theorem rechtzeitig_trotz_bestaetigungsmaengel :
    abgabeUndBestaetigung (some 59) (some 60) (some true)
      ⟨some true, some true, some true, .nein⟩ = (.ja, .nein) ∧
    onlineRechtzeitig (.abgegeben (some 60)) (some 60) = .nein := by decide

/-- Offen: Unbekanntes Abschlussdatum, Abgabeereignis, Abgabezeit oder unverifizierte
    Bestätigung sind nicht automatisch ein negatives Ergebnis. -/
theorem fehlende_tatsachen_bleiben_offen :
    funktionGeschuldet ⟨none, some true, some true⟩ = .offen ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 31⟩, some true, some true⟩ = .offen ∧
    onlineRechtzeitig .unbekannt (some 60) = .offen ∧
    onlineRechtzeitig (.abgegeben none) (some 60) = .offen ∧
    eingangBestaetigt none ⟨some true, some true, some true, .ja⟩ = .offen := by decide

end AustrianLawLean.FAGG.OnlineRuecktritt
