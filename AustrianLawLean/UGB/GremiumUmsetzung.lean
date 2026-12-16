import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine

/-!
# Gremium zur Weiterentwicklung der Unternehmensberichterstattung und Umsetzung von Unionsrecht (§§ 286, 287 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 286 (`NOR40275590`), § 287 (`NOR40279623`).

Fünfter Abschnitt des Dritten Buchs. Modelliert ist, unter welcher Voraussetzung sich der Bund an einem privatrechtlichen Gremium beteiligen kann und welche Anforderungen an dessen Beirat gestellt sind (§ 286), und die Tabelle der Bestimmungen, durch die die Bilanz-Richtlinie (Abs 1) und die Abschlussprüfungs-Richtlinie (Abs 2) umgesetzt werden (§ 287). Wann Interessen „angemessen“ beteiligt sind, wann Fachexpertise „anerkannt“ und ein Verfahren „unabhängig“ ist, sind Wertungen (Eingaben); das Gremium selbst hat keine Rechtsfolge, die zu rechnen wäre. § 287 ist ein reiner Umsetzungshinweis: Die Tabelle sagt, welche Bestimmung unter welchen Absatz fällt, und nichts über den Inhalt der Richtlinien (nicht gelesen).

Zitate:
* **§ 286 UGB:**
  * § 286 Abs 1: „Der Bund kann sich an einem privatrechtlichen Gremium beteiligen, das der Forschung, Auslegung und Weiterentwicklung der Rechnungslegung und der sonstigen Berichterstattung von Rechtsträgern in Österreich dient, wenn in einem solchen Gremium die Interessen von Anwendern und Adressaten der Unternehmensberichterstattung angemessen beteiligt sind.“
  * § 286 Abs 2: „Zur Erfüllung des in Abs. 1 genannten Zwecks hat das Gremium einen Beirat einzurichten, dessen Mitglieder über anerkannte Fachexpertise im Bereich der Unternehmensberichterstattung verfügen und ihre Empfehlungen und Stellungnahmen unabhängig in einem Verfahren entwickeln und beschließen, das die fachlich interessierte Öffentlichkeit einbezieht.“
* **§ 287 UGB:**
  * § 287 Abs 1: „Durch § 189 Abs. 1, § 189a, § 193 Abs. 4, §§ 195 bis 198, § 200, § 201, §§ 203 bis 211, § 221 bis 227, §§ 231 bis 267c, § 268 Abs. 1 und 4, § 269 Abs. 3 und §§ 277 bis 280, §§ 281 bis 281c, § 283 und § 284 wird die Bilanz-Richtlinie umgesetzt.“
  * § 287 Abs 2: „Durch § 268 Abs. 2 und 3, § 269 Abs. 2 und 5, §§ 269a bis 272, § 274, § 274a und § 275 Abs. 1 wird die Abschlussprüfungs-Richtlinie umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 286 (0 Treffer), § 287 (0 Treffer). Nicht abgefragt: VwGH und VfGH. **Keine Rechtssätze gefunden** (0 Treffer heißt nur: unter „UGB §286“ und „UGB §287“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze gefunden).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 286 Abs 1 sagt „kann sich beteiligen“; ob und in welcher Form (Mittel, Mehrheit) geschieht die Beteiligung, steht nicht im Text. Das Modell sagt nur, ob die Befugnis besteht.
* § 287 Abs 1 nennt „§§ 277 bis 280“ und „§§ 281 bis 281c“; § 280a steht in keinem der beiden Bereiche. Das Modell folgt dem Wortlaut (`umsetzung_grenzen`); warum § 280a fehlt, sagt der Text nicht.
* § 287 Abs 1 nennt „§ 268 Abs. 1 und 4“ und Abs 2 nennt „§ 268 Abs. 2 und 3“: Das Modell ordnet daher dieselbe Bestimmung je nach Absatz der einen oder der anderen Richtlinie zu; für „§ 268 Abs 5“ und andere Absätze sagt § 287 nichts (`none`).

## Befunde

* **Gremium (`gremium_beispiele`, `beirat_beispiele`):** Die Beteiligung des Bundes setzt ein privatrechtliches Gremium für den Zweck des Abs 1 voraus, in dem die Interessen von Anwendern und Adressaten angemessen beteiligt sind; ist die Angemessenheit offen, bleibt die Befugnis offen. Der Beirat braucht Fachexpertise, Unabhängigkeit und ein Verfahren mit Öffentlichkeit; fehlt eines feststehend, ist die Anforderung nicht erfüllt, auch wenn anderes offen ist (feststehend schlägt offen).
* **Umsetzung (`umsetzung_beispiele`, `umsetzung_grenzen`, `umsetzung_absaetze`):** Die Tabelle weist je Paragraph (mit Buchstaben, etwa § 267c) und Absatz die Richtlinie zu; die Bereichsgrenzen sind beidseitig geprüft (etwa § 199 und § 202 nicht, § 200 und § 203 ja); § 268 gehört je nach Absatz zu beiden Richtlinien.

**Annahmen:**
* Privatrechtlichkeit und Zweck des Gremiums sind Tatsachen, die Angemessenheit der Beteiligung, die Fachexpertise, die Unabhängigkeit und der Einbezug der Öffentlichkeit sind Wertungen ohne Voreinstellung.
* Das Modell kennt Paragraphen mit höchstens einem Buchstabensuffix (a, b, c); Absatzangaben sind Nummern.

## Nicht modelliert


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 286, 287 UGB (Beteiligung des Bundes an einem Gremium, Anforderungen an den Beirat, Tabelle der umgesetzten Richtlinien: Bilanz-Richtlinie und Abschlussprüfungs-Richtlinie) | `gremium_beispiele`, `beirat_beispiele`, `umsetzung_beispiele`, `umsetzung_grenzen`

namespace AustrianLawLean.UGB.GremiumUmsetzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis)

/-- § 286 Abs 1: Der Bund kann sich an einem privatrechtlichen Gremium beteiligen, das der Forschung, Auslegung und Weiterentwicklung der Rechnungslegung und der sonstigen Berichterstattung von Rechtsträgern in Österreich dient,
    wenn in einem solchen Gremium die Interessen von Anwendern und Adressaten der Unternehmensberichterstattung angemessen beteiligt sind. Die Befugnis besteht nur, wenn alle Voraussetzungen vorliegen; ein feststehendes
    Fehlen schließt sie aus, auch wenn die Angemessenheit offen ist.
    @key 10001702/p286/abs1 -/
def beteiligungBefugt (privatrechtlich dientDemZweck : Bool) (interessenAngemessenBeteiligt : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool (privatrechtlich && dientDemZweck)) interessenAngemessenBeteiligt)

theorem gremium_beispiele :
    beteiligungBefugt true true .ja = .besteht ∧ beteiligungBefugt true true .nein = .ausgeschlossen ∧ beteiligungBefugt true true .offen = .offen ∧
    beteiligungBefugt false true .ja = .ausgeschlossen ∧ beteiligungBefugt true false .ja = .ausgeschlossen ∧ beteiligungBefugt false true .offen = .ausgeschlossen ∧
    beteiligungBefugt true false .offen = .ausgeschlossen := by decide

/-- § 286 Abs 2: Zur Erfüllung des Zwecks hat das Gremium einen Beirat einzurichten, dessen Mitglieder über anerkannte Fachexpertise verfügen und ihre Empfehlungen und Stellungnahmen unabhängig in einem Verfahren
    entwickeln und beschließen, das die fachlich interessierte Öffentlichkeit einbezieht. Die Anforderung ist erfüllt, wenn der Beirat eingerichtet ist und alle drei Wertungen `ja` sind.
    @key 10001702/p286/abs2 -/
def beiratAnforderungErfuellt (beiratEingerichtet : Bool) (fachexpertiseAnerkannt unabhaengig oeffentlichkeitEinbezogen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beiratEingerichtet) (Wertung.und fachexpertiseAnerkannt (Wertung.und unabhaengig oeffentlichkeitEinbezogen))

theorem beirat_beispiele :
    beiratAnforderungErfuellt true .ja .ja .ja = .ja ∧ beiratAnforderungErfuellt false .ja .ja .ja = .nein ∧ beiratAnforderungErfuellt true .nein .ja .ja = .nein ∧
    beiratAnforderungErfuellt true .ja .nein .ja = .nein ∧ beiratAnforderungErfuellt true .ja .ja .nein = .nein ∧ beiratAnforderungErfuellt true .ja .ja .offen = .offen ∧
    beiratAnforderungErfuellt true .nein .offen .ja = .nein ∧ beiratAnforderungErfuellt false .offen .offen .offen = .nein := by decide

/-- Die Richtlinie, die eine Bestimmung umsetzt (§ 287). -/
inductive Richtlinie where
  /-- die Bilanz-Richtlinie (Abs 1). -/
  | bilanzRichtlinie
  /-- die Abschlussprüfungs-Richtlinie (Abs 2). -/
  | abschlusspruefungsRichtlinie
  deriving DecidableEq, Repr

/-- Eine Bestimmung des UGB: Paragraphennummer, Buchstabe (0 keiner, 1 a, 2 b, 3 c) und Absatz (0: ohne Absatzangabe). -/
structure Stelle where
  nr : Nat
  buchstabe : Nat
  absatz : Nat
  deriving DecidableEq, Repr

/-- Die Ordnungszahl eines Paragraphen mit Buchstaben (zum Vergleichen von Bereichen). -/
def Stelle.ordnung (s : Stelle) : Nat := s.nr * 10 + s.buchstabe

/-- Ein Eintrag der Tabelle: ein Bereich von Paragraphen (ganz) oder ein Paragraph, nur mit bestimmten Absätzen. -/
inductive Eintrag where
  /-- die Paragraphen von `von` bis `bis` einschließlich (Ordnungszahlen, Absätze beliebig). -/
  | bereich (von bis : Nat)
  /-- ein Paragraph, nur die genannten Absätze. -/
  | nurAbsaetze (ordnung : Nat) (absaetze : List Nat)
  deriving DecidableEq, Repr

/-- Ob eine Stelle von einem Eintrag erfasst ist. -/
def Eintrag.erfasst (s : Stelle) : Eintrag → Bool
  | .bereich von bis => decide (von ≤ s.ordnung) && decide (s.ordnung ≤ bis)
  | .nurAbsaetze o as => s.ordnung == o && as.contains s.absatz

/-- § 287 Abs 1: Durch § 189 Abs 1, § 189a, § 193 Abs 4, §§ 195 bis 198, § 200, § 201, §§ 203 bis 211, §§ 221 bis 227, §§ 231 bis 267c, § 268 Abs 1 und 4, § 269 Abs 3 und §§ 277 bis 280, §§ 281 bis 281c,
    § 283 und § 284 wird die Bilanz-Richtlinie umgesetzt.
    @key 10001702/p287/abs1 -/
def bilanzRichtlinieEintraege : List Eintrag :=
  [ .nurAbsaetze 1890 [1], .bereich 1891 1891, .nurAbsaetze 1930 [4], .bereich 1950 1980, .bereich 2000 2000, .bereich 2010 2010, .bereich 2030 2110, .bereich 2210 2270,
    .bereich 2310 2673, .nurAbsaetze 2680 [1, 4], .nurAbsaetze 2690 [3], .bereich 2770 2800, .bereich 2810 2813, .bereich 2830 2830, .bereich 2840 2840 ]

/-- § 287 Abs 2: Durch § 268 Abs 2 und 3, § 269 Abs 2 und 5, §§ 269a bis 272, § 274, § 274a und § 275 Abs 1 wird die Abschlussprüfungs-Richtlinie umgesetzt.
    @key 10001702/p287/abs2 -/
def abschlusspruefungsRichtlinieEintraege : List Eintrag :=
  [ .nurAbsaetze 2680 [2, 3], .nurAbsaetze 2690 [2, 5], .bereich 2691 2720, .bereich 2740 2740, .bereich 2741 2741, .nurAbsaetze 2750 [1] ]

/-- Die Richtlinie, durch deren Umsetzung eine Bestimmung nach § 287 genannt ist; für nicht genannte Bestimmungen sagt § 287 nichts (`none`). -/
def umgesetzteRichtlinie (s : Stelle) : Option Richtlinie :=
  if bilanzRichtlinieEintraege.any (Eintrag.erfasst s) then some .bilanzRichtlinie
  else if abschlusspruefungsRichtlinieEintraege.any (Eintrag.erfasst s) then some .abschlusspruefungsRichtlinie
  else none

theorem umsetzung_beispiele :
    umgesetzteRichtlinie ⟨189, 0, 1⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨189, 0, 2⟩ = none ∧ umgesetzteRichtlinie ⟨189, 1, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨193, 0, 4⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨193, 0, 3⟩ = none ∧ umgesetzteRichtlinie ⟨268, 0, 1⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨268, 0, 4⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨268, 0, 2⟩ = some .abschlusspruefungsRichtlinie ∧
    umgesetzteRichtlinie ⟨268, 0, 3⟩ = some .abschlusspruefungsRichtlinie ∧ umgesetzteRichtlinie ⟨268, 0, 5⟩ = none ∧
    umgesetzteRichtlinie ⟨269, 0, 3⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨269, 0, 2⟩ = some .abschlusspruefungsRichtlinie ∧
    umgesetzteRichtlinie ⟨269, 0, 5⟩ = some .abschlusspruefungsRichtlinie ∧ umgesetzteRichtlinie ⟨269, 0, 4⟩ = none ∧
    umgesetzteRichtlinie ⟨275, 0, 1⟩ = some .abschlusspruefungsRichtlinie ∧ umgesetzteRichtlinie ⟨275, 0, 2⟩ = none := by decide

/-- Die Bereichsgrenzen beidseitig: § 195 bis 198 (199 nicht), § 200 und 201 (202 nicht), § 203 bis 211 (212 nicht), § 221 bis 227 (220 und 228 nicht), § 231 bis 267c (230 und 268 Abs 5 nicht),
    §§ 277 bis 280 (§ 280a und § 282 nicht), §§ 281 bis 281c (§ 281d gibt es nicht), § 283 und § 284 (§ 285 nicht), §§ 269a bis 272 (§ 273 nicht), § 274 und § 274a (§ 275 Abs 2 nicht). -/
theorem umsetzung_grenzen :
    umgesetzteRichtlinie ⟨194, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨195, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨198, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨199, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨200, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨201, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨202, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨203, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨211, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨212, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨220, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨221, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨227, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨228, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨230, 0, 0⟩ = none ∧
    umgesetzteRichtlinie ⟨231, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨267, 3, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨269, 1, 0⟩ = some .abschlusspruefungsRichtlinie ∧ umgesetzteRichtlinie ⟨272, 0, 0⟩ = some .abschlusspruefungsRichtlinie ∧
    umgesetzteRichtlinie ⟨273, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨274, 0, 0⟩ = some .abschlusspruefungsRichtlinie ∧
    umgesetzteRichtlinie ⟨274, 1, 0⟩ = some .abschlusspruefungsRichtlinie ∧ umgesetzteRichtlinie ⟨276, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨277, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨280, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨280, 1, 0⟩ = none ∧ umgesetzteRichtlinie ⟨281, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨281, 3, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨282, 0, 0⟩ = none ∧ umgesetzteRichtlinie ⟨283, 0, 0⟩ = some .bilanzRichtlinie ∧
    umgesetzteRichtlinie ⟨284, 0, 0⟩ = some .bilanzRichtlinie ∧ umgesetzteRichtlinie ⟨285, 0, 0⟩ = none := by decide

/-- Für eine Bestimmung, die nur mit bestimmten Absätzen genannt ist, zählt der Absatz: § 189 Abs 1 ja, aber nicht Abs 2; § 268 Abs 1 und 4 (Bilanz-Richtlinie) gegenüber Abs 2 und 3 (Abschlussprüfungs-Richtlinie). -/
theorem umsetzung_absaetze :
    umgesetzteRichtlinie ⟨268, 0, 1⟩ ≠ umgesetzteRichtlinie ⟨268, 0, 2⟩ ∧ umgesetzteRichtlinie ⟨268, 0, 4⟩ ≠ umgesetzteRichtlinie ⟨268, 0, 3⟩ ∧
    umgesetzteRichtlinie ⟨269, 0, 3⟩ ≠ umgesetzteRichtlinie ⟨269, 0, 2⟩ := by decide

/-- Die beiden Tabellen des § 287 wörtlich, zum Festhalten jeder Zahl (Gleichheit mit der Aufzählung im Wortlaut: § 189 Abs 1, § 189a, § 193 Abs 4, §§ 195 bis 198, § 200, § 201, §§ 203 bis 211, §§ 221 bis 227, §§ 231 bis 267c, § 268 Abs 1 und 4,
    § 269 Abs 3, §§ 277 bis 280, §§ 281 bis 281c, § 283, § 284; Abs 2: § 268 Abs 2 und 3, § 269 Abs 2 und 5, §§ 269a bis 272, § 274, § 274a, § 275 Abs 1; Ordnungszahl = Paragraph mal 10 plus Buchstabe). -/
theorem umsetzung_tabellen :
    bilanzRichtlinieEintraege =
  [ .nurAbsaetze 1890 [1], .bereich 1891 1891, .nurAbsaetze 1930 [4], .bereich 1950 1980, .bereich 2000 2000, .bereich 2010 2010, .bereich 2030 2110, .bereich 2210 2270,
    .bereich 2310 2673, .nurAbsaetze 2680 [1, 4], .nurAbsaetze 2690 [3], .bereich 2770 2800, .bereich 2810 2813, .bereich 2830 2830, .bereich 2840 2840 ]
  ∧ abschlusspruefungsRichtlinieEintraege =
  [ .nurAbsaetze 2680 [2, 3], .nurAbsaetze 2690 [2, 5], .bereich 2691 2720, .bereich 2740 2740, .bereich 2741 2741, .nurAbsaetze 2750 [1] ] := by decide

end AustrianLawLean.UGB.GremiumUmsetzung
