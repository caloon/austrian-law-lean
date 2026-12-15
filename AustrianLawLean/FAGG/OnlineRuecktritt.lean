import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Online-Rücktritt bei Verbraucherverträgen

## Quellen

* § 13a FAGG (NOR40279256, BGBl. I Nr. 59/2026), insbesondere Abs. 1 und 4–6.
* § 20 Abs. 5 FAGG (NOR40279262): Die Neuregelung erfasst Verträge, die nach
  dem 30. September 2026 geschlossen werden.

## Befunde

Die Abschlussart und der Vertragsstichtag bestimmen den Anwendungsbereich.
Die Rechtzeitigkeit der abgegebenen Online-Erklärung hängt nicht von der
Eingangsbestätigung des Unternehmers ab.

## Nicht modelliert

Nur gewöhnliche Verbraucher-Fernabsatzverträge mit anderweitig geprüftem
Rücktrittsrecht; keine Finanzdienstleistungen und keine anderen Rücktrittswege.
Keine Berechnung der Frist nach §§ 11–12, keine Prüfung der Gestaltung und
durchgehenden Verfügbarkeit der Rücktrittsfunktion nach Abs. 2–4.
Keine Schlussfolgerung zur Fristverlängerung aus einem fehlenden Button.
Die Unverzüglichkeit der Eingangsbestätigung wird nicht aus einer festen
Zeitspanne errechnet. Keine Rechtsprechung modelliert.

Keine Rechtsauskunft. Siehe README.
-/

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
    Fall bereitzustellen? Ein feststehender Ausschluss geht einem offenen Merkmal vor. -/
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
    Der Zeitpunkt von Abgabe und Fristgrenze muss auf derselben Zeitachse liegen. -/
inductive OnlineAbgabe where
  | unbekannt
  | nichtAbgegeben
  | abgegeben (zeitpunkt : Option Nat)
  deriving Repr

/-- § 13a Abs. 6 FAGG: War die Online-Erklärung vor dem separat ermittelten Fristende abgegeben?
    Diese Teilfrage setzt einen Fall voraus, auf den § 13a anwendbar ist.
    Bloßes Öffnen oder Ausfüllen des Formulars ist keine Abgabe. -/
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
    Unbekannter Versand und feststehender Nichtversand bleiben getrennte Ergebnisse. -/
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
