import AustrianLawLean.AStG.Informationspflicht
import AustrianLawLean.AStG.Verfahren
import AustrianLawLean.AStG.Verjaehrungshemmung

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Beispielfall „Die defekte Waschmaschine“ (fiktiv)

## Sachverhalt

Eine Wienerin (Verbraucherin) kauft am 15. Oktober 2026 online bei einem Händler mit Sitz in Graz eine Waschmaschine für 649 €.
Nach wenigen Wochen ist sie defekt, der Händler lehnt die Gewährleistung am 31. Jänner 2027 schriftlich ab. Eine Einigung kommt
nicht zustande. Der Händler verwendet allgemeine Geschäftsbedingungen und hat eine Website, nennt aber weder dort noch nach dem
Scheitern der Verhandlungen eine Schlichtungsstelle und gibt nicht an, ob er an einem Verfahren teilnähme. Er hat sich nicht
verpflichtet, an Schlichtungen teilzunehmen. Die Käuferin beschwert sich am 1. Februar 2027 bei der Schlichtung für
Verbrauchergeschäfte; die Beschwerde ist an diesem Tag vollständig. Die Stelle teilt das Ergebnis am Dienstag, 4. Mai 2027, mit.

Ein fiktiver Sachverhalt, der die vier Module zum AStG zusammen anwendet (`AStG/Anwendungsbereich.lean`,
`AStG/Verfahren.lean`, `AStG/Verjaehrungshemmung.lean`, `AStG/Informationspflicht.lean`; Wortlaut, Fassung und Lesarten dort). Er betrifft nur dieses Gesetz und steht
deshalb hier und nicht unter `Faelle/`.

## Was der Fall zeigt

* **Anwendungsbereich und Stelle (`AStG.Anwendungsbereich`):** Alle Voraussetzungen des § 1 Abs 1 liegen vor, keine Ausnahme greift;
  angenommen, keine Fachstelle der Z 1 bis 7 ist zuständig (bei einem Online-Kauf kommt möglicherweise der Internet Ombudsmann,
  § 4 Abs 1 Z 6, in Betracht; das Modell nimmt die Fachstelle als Eingabe, `fachstelle = none`), ist die Auffangstelle zuständig
  (§ 4 Abs 2).
* **Teilnahme (`AStG.Verfahren.teilnahmeFrei`):** Der Händler ist nicht zur Teilnahme verpflichtet.
* **Frist (`AStG.Verfahren.ergebnislage`):** 90 Tage nach dem 1. Februar 2027 enden am 2. Mai 2027, einem Sonntag; die Mitteilung am
  4. Mai 2027 ist verspätet, wenn die Stelle nicht verlängert hat, ob sich das Ende auf den Montag, 3. Mai, verschiebt oder nicht. Eine
  Mitteilung am 3. Mai wäre offen: Ob sich die Frist verschiebt, ist nicht entschieden (`fall_ergebnis` zeigt beide Tage).
* **Informationspflicht (`AStG.Informationspflicht`):** Ohne Einigung hätte der Händler auf die zuständige Stelle hinweisen und seine
  Teilnahme angeben müssen (§ 19 Abs 3); dass er das unterlassen hat, erfüllt den Tatbestand des § 29 (Geldstrafe bis 750 €, Verschulden
  und Verfolgung nicht geprüft). Ob seine Angaben in den Geschäftsbedingungen und auf der Website fehlerhaft waren, ist nicht
  Gegenstand, weil er nicht eingebunden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall zu §§ 1, 4, 12, 14, 18, 19, 29 AStG | `fall_ergebnis`

namespace AustrianLawLean.AStG.Beispielfall

open AustrianLawLean.AStG

/-- Die Streitigkeit der Käuferin: Verbraucherin, Händler in Österreich, Wohnsitz Wien, entgeltlich, keine Ausnahme. -/
def streit : Anwendungsbereich.Streit :=
  { verbraucher := .ja, unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := true,
    gesundheitsdienstleistung := .nein, oeffentlicheBildung := .nein, kaufUnbeweglicheSache := .nein,
    nichtwirtschaftlichAllgemeinesInteresse := .nein }

/-- Die Lage des Händlers nach § 19: nicht eingebunden, keine Einigung, kein Hinweis, keine Angabe zur Teilnahme. -/
def haendler : Informationspflicht.Lage :=
  { anwendung := Anwendungsbereich.pruefen streit, eingebunden := false, stelleMitWebsiteAngegeben := false,
    hatWebsite := true, aufWebsite := false, hatAgb := true, inAgb := false, darstellungKlar := .offen,
    keineEinigung := true, hinweisInForm := false, teilnahmeAngegeben := false, falscheAngaben := false }

/-- **Ergebnis des Falls:** Das Gesetz ist anwendbar, die Auffangstelle zuständig, der Händler nicht zur Teilnahme verpflichtet, die
    Mitteilung vom 4. Mai 2027 ohne Verlängerung verspätet (am Montag, 3. Mai, wäre es offen), die Hemmung der
    Verjährung hängt an der gehörigen Fortsetzung (`offen`), und der Händler hat den Tatbestand des § 29 durch das fehlende Hinweisen
    erfüllt: Mit Hinweis und Angabe zur Teilnahme wäre er es nicht, obwohl Website und Geschäftsbedingungen keine Stelle nennen
    (er ist nicht eingebunden). -/
theorem fall_ergebnis :
    Anwendungsbereich.pruefen streit = .anwendbar ∧
    Anwendungsbereich.zustaendige none = .verbrauchergeschaefte ∧
    Verfahren.teilnahmeFrei .unternehmer false = true ∧
    Verfahren.ergebnisfristEnde ⟨2027, 2, 1⟩ = ⟨2027, 5, 2⟩ ∧
    Verfahren.ergebnislage ⟨2027, 2, 1⟩ ⟨2027, 5, 2⟩ false .nein = .rechtzeitig ∧
    Verfahren.ergebnislage ⟨2027, 2, 1⟩ ⟨2027, 5, 3⟩ false .nein = .offen ∧
    Verfahren.ergebnislage ⟨2027, 2, 1⟩ ⟨2027, 5, 4⟩ false .nein = .verspaetet ∧
    Verjaehrungshemmung.hemmung true true .offen = .offen ∧
    Informationspflicht.verstossW haendler = .ja ∧
    Informationspflicht.verstossW { haendler with hinweisInForm := true, teilnahmeAngegeben := true } = .nein ∧
    Informationspflicht.verstossW { haendler with hinweisInForm := true } = .ja ∧
    Informationspflicht.verstossW { haendler with teilnahmeAngegeben := true } = .ja := by decide +kernel

end AustrianLawLean.AStG.Beispielfall
