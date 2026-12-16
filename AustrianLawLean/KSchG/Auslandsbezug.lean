import AustrianLawLean.Grundlagen.Wertung

/-!
# Verbraucherverträge mit Auslandsbezug (§ 13a KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 13a (`NOR40279529`).

Zitate:
* **§ 13a Abs 1 KSchG:** „Haben die Parteien eines Verbrauchervertrags mit Auslandsbezug das Recht eines Staates gewählt, der nicht Vertragsstaat des EWR-Abkommens ist, so ist diese Rechtswahl für die Beurteilung 1. der Gültigkeit und der Folgen der Ungültigkeit einer Vertragsbestimmung, die nicht eine der beiderseitigen Hauptleistungen festlegt und 2. der Folgen einer
  unklar und unverständlich abgefaßten Vertragsbestimmung (Anm.: Z 3 aufgehoben durch Art. 2 Z 4, BGBl. I Nr. 59/2026) (Anm.: Z 4 aufgehoben durch Art. 4 Z 1, BGBl. I Nr. 36/2026) insoweit unbeachtlich, als das gewählte Recht für den Verbraucher nachteiliger ist als das Recht, das ohne die Rechtswahl maßgebend wäre. Dies gilt nur, wenn ohne die Rechtswahl das Recht eines Staates
  anzuwenden wäre, der Vertragsstaat des EWR-Abkommens ist.“
* **§ 13a Abs 2 KSchG:** „§ 6 und die §§ 864a und 879 Abs. 3 ABGB sind zum Schutz des Verbrauchers ohne Rücksicht darauf anzuwenden, welchem Recht der Vertrag unterliegt, wenn dieser im Zusammenhang mit einer in Österreich entfalteten, auf die Schließung solcher Verträge gerichteten Tätigkeit des Unternehmers oder der von ihm hiefür verwendeten Personen zustande gekommen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "KSchG §13a"` (Justiz): 0 Treffer. Keine Rechtsprechung unter dieser Norm gefunden; unter anderen Normangaben (etwa „KSchG §13“) wurde nicht abgefragt.

## Spannungen

Keine belegt. Der Wortlaut ist zu den beiden Absätzen nicht von Rechtsprechung in Frage gestellt (keine abgefragt). Offene Wortlautfragen, die das Modell als Wertung oder Eingabe führt, stehen unter „Annahmen“.

## Befunde

* **§ 13a Abs 1: Die Rechtswahl ist unbeachtlich nur bei Verbrauchervertrag mit Auslandsbezug, Rechtswahl eines Nicht-EWR-Staats, Gegenstand Z 1 oder Z 2, EWR-Recht ohne die Rechtswahl und nachteiligerem gewähltem Recht (`unbeachtlich_nur_wenn_alles`); fehlt eine dieser Voraussetzungen sicher, regelt Abs 1 nichts
  (`fehlende_voraussetzung_nichts_geregelt`), und bleibt die Nachteiligkeit offen, ist es auch die Wirkung (`nachteil_offen_wirkung_offen`).**
* **§ 13a Abs 1 regelt die Rechtswahl nur hinsichtlich der genannten Gegenstände; die Antwort „nicht geregelt“ heißt nicht „beachtlich“ (`nicht_geregelt_ist_nicht_beachtlich`).**
* **§ 13a Abs 2: § 6 KSchG, § 864a ABGB und § 879 Abs 3 ABGB gelten unabhängig vom Vertragsstatut, wenn der Vertrag im Zusammenhang mit einer in Österreich entfalteten, auf die Schließung solcher Verträge gerichteten Tätigkeit zustande kam (`zwingend_gdw`); für andere Normen sagt Abs 2 nichts (`andere_norm_nicht_geregelt`).**
* **Nicht-Leerheit:** `rechtswahl_beispiele`, `abs2_beispiele`.

**Annahmen:** (1) „Auslandsbezug“, „Vertragsstaat des EWR-Abkommens“ und „das Recht, das ohne die Rechtswahl maßgebend wäre“ sind Eingaben (Tatsachen), keine Rechtsfragen des Modells. (2) „nachteiliger“ ist eine Wertung (ja, nein, offen). (3) Z 3 und Z 4 sind laut Anmerkung aufgehoben und nicht modelliert (BGBl. I Nr. 59/2026 beziehungsweise BGBl. I Nr. 36/2026); die Aufzählung gilt damit für
Z 1 und Z 2. (4) Abs 2 wird auf Verbraucherverträge bezogen (Abs 2 spricht von „dem Verbraucher“ und „solchen Verträgen“); eine Eingabe „Verbrauchervertrag“ führt das Modell nicht.

## Nicht modelliert

* Welches Recht „ohne die Rechtswahl maßgebend wäre“ (internationales Privatrecht) und wann ein „Auslandsbezug“ vorliegt.
* Der Vergleich der Rechtsordnungen („nachteiliger“) im Einzelnen und die Rechtsfolge im Fall der Unbeachtlichkeit (anwendbares Recht) über die Aussage „unbeachtlich“ hinaus.
* Die Tätigkeit „in Österreich entfaltet“ und „auf die Schließung solcher Verträge gerichtet“ im Einzelnen, sowie der Inhalt von § 6 KSchG, § 864a ABGB und § 879 Abs 3 ABGB (nur als Namen geführt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13a KSchG (Rechtswahl, zwingende Anwendung) | `unbeachtlich_nur_wenn_alles`, `fehlende_voraussetzung_nichts_geregelt`, `nicht_geregelt_ist_nicht_beachtlich`, `zwingend_gdw`, `andere_norm_nicht_geregelt`

namespace AustrianLawLean.KSchG.Auslandsbezug

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Rechtswahl (§ 13a Abs 1 KSchG) -/

/-- Gegenstand der Beurteilung, für den das gewählte Recht unbeachtlich sein kann (Z 1 und Z 2; Z 3 und Z 4 aufgehoben). -/
inductive Gegenstand where
  /-- Z 1: Gültigkeit und Folgen der Ungültigkeit einer Vertragsbestimmung, die nicht eine der beiderseitigen Hauptleistungen festlegt. -/
  | z1GueltigkeitNebenbestimmung
  /-- Z 2: Folgen einer unklar und unverständlich abgefassten Vertragsbestimmung. -/
  | z2UnklareBestimmung
  /-- Jeder andere Gegenstand (von Abs 1 nicht genannt). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Lage eines Verbrauchervertrags für Abs 1 (alle Tatsachen sind Eingaben). -/
structure Rechtswahl where
  /-- Der Verbrauchervertrag hat Auslandsbezug. -/
  auslandsbezug : Bool
  /-- Gewählt wurde das Recht eines Staates, der nicht Vertragsstaat des EWR-Abkommens ist. -/
  gewaehltNichtEwr : Bool
  /-- Ohne die Rechtswahl wäre das Recht eines EWR-Vertragsstaats anzuwenden. -/
  ohneRechtswahlEwrRecht : Bool
  /-- Gegenstand der Beurteilung. -/
  gegenstand : Gegenstand
  /-- Das gewählte Recht ist für den Verbraucher nachteiliger als das ohne die Rechtswahl maßgebende. -/
  nachteiliger : Wertung

/-- Wirkung der Rechtswahl nach Abs 1. -/
inductive Wirkung where
  /-- Die Rechtswahl ist insoweit unbeachtlich. -/
  | unbeachtlich
  /-- Abs 1 regelt die Wirkung nicht (nicht: die Rechtswahl ist beachtlich). -/
  | nichtGeregelt
  /-- Noch nicht entscheidbar, weil die Nachteiligkeit offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Sind die sicheren Voraussetzungen (Auslandsbezug, Nicht-EWR-Rechtswahl, EWR-Recht ohne Rechtswahl, Gegenstand Z 1 oder Z 2) erfüllt? -/
def tatbestandsmerkmale (r : Rechtswahl) : Bool :=
  r.auslandsbezug && r.gewaehltNichtEwr && r.ohneRechtswahlEwrRecht && (r.gegenstand != .sonstiger)

/-- § 13a Abs 1: Wirkung der Rechtswahl. Fehlt ein sicheres Merkmal, ist nichts geregelt (feststehend schlägt offen); sonst entscheidet die Nachteiligkeit. -/
def wirkung (r : Rechtswahl) : Wirkung :=
  if tatbestandsmerkmale r = false then .nichtGeregelt
  else match r.nachteiliger with
    | .ja => .unbeachtlich
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Befund (§ 13a Abs 1): Die Rechtswahl ist genau dann unbeachtlich, wenn alle Voraussetzungen vorliegen und das gewählte Recht nachteiliger ist. -/
theorem unbeachtlich_nur_wenn_alles (r : Rechtswahl) :
    wirkung r = .unbeachtlich ↔ tatbestandsmerkmale r = true ∧ r.nachteiliger = .ja := by
  unfold wirkung
  cases h : tatbestandsmerkmale r <;> cases hn : r.nachteiliger <;> simp

/-- Befund (§ 13a Abs 1): Fehlt eine der sicheren Voraussetzungen, ist nichts geregelt, auch wenn die Nachteiligkeit offen ist. -/
theorem fehlende_voraussetzung_nichts_geregelt (r : Rechtswahl) (h : tatbestandsmerkmale r = false) : wirkung r = .nichtGeregelt := by
  simp [wirkung, h]

/-- Befund (§ 13a Abs 1): Sind alle sicheren Voraussetzungen erfüllt und ist die Nachteiligkeit offen, ist die Wirkung offen. -/
theorem nachteil_offen_wirkung_offen (r : Rechtswahl) (h : tatbestandsmerkmale r = true) (hn : r.nachteiliger = .offen) : wirkung r = .offen := by
  simp [wirkung, h, hn]

/-- Befund (§ 13a Abs 1): „Nicht geregelt“ ist ein eigener Ausgang und nicht „beachtlich“ oder „unbeachtlich“: Fehlt eine sichere Voraussetzung, ist die Wirkung `nichtGeregelt`, also weder `unbeachtlich` noch `offen`. -/
theorem nicht_geregelt_ist_nicht_beachtlich (r : Rechtswahl) (h : tatbestandsmerkmale r = false) :
    wirkung r = .nichtGeregelt ∧ wirkung r ≠ .unbeachtlich ∧ wirkung r ≠ .offen := by
  simp [wirkung, h]

/-- Beispiele (Grenzfälle auf beiden Seiten): alle Voraussetzungen und nachteiliger: unbeachtlich. Nicht nachteiliger: nicht geregelt. Offen: offen. Kein EWR-Recht ohne die Rechtswahl: nicht geregelt. Gegenstand sonstiger: nicht geregelt. -/
theorem rechtswahl_beispiele :
    wirkung ⟨true, true, true, .z1GueltigkeitNebenbestimmung, .ja⟩ = .unbeachtlich ∧ wirkung ⟨true, true, true, .z2UnklareBestimmung, .nein⟩ = .nichtGeregelt ∧
    wirkung ⟨true, true, true, .z1GueltigkeitNebenbestimmung, .offen⟩ = .offen ∧ wirkung ⟨true, true, false, .z1GueltigkeitNebenbestimmung, .ja⟩ = .nichtGeregelt ∧
    wirkung ⟨true, true, true, .sonstiger, .ja⟩ = .nichtGeregelt := by
  decide

/-! ## Zwingende Anwendung (§ 13a Abs 2 KSchG) -/

/-- Die in Abs 2 genannten Normen. -/
inductive Norm where
  /-- § 6 KSchG -/
  | kschg6
  /-- § 864a ABGB -/
  | abgb864a
  /-- § 879 Abs 3 ABGB -/
  | abgb879Abs3
  /-- Eine andere Norm (in Abs 2 nicht genannt). -/
  | andere
  deriving DecidableEq, Repr

/-- § 13a Abs 2: Ist die Norm ohne Rücksicht auf das Vertragsstatut zum Schutz des Verbrauchers anzuwenden? `some true`: Abs 2 ordnet die Anwendung an. `some false`: Die Norm ist genannt, aber die Tätigkeit in Österreich fehlt, Abs 2 ordnet nichts an. `none`: Die Norm ist in Abs 2 nicht genannt. -/
def zwingendAnzuwenden (n : Norm) (taetigkeitInOesterreich : Bool) : Option Bool :=
  if n = .andere then none else some taetigkeitInOesterreich

/-- Befund (§ 13a Abs 2): Eine genannte Norm ist genau dann zwingend anzuwenden, wenn der Vertrag im Zusammenhang mit der in Österreich entfalteten Tätigkeit zustande kam. -/
theorem zwingend_gdw (n : Norm) (t : Bool) (h : n ≠ .andere) : zwingendAnzuwenden n t = some t := by
  simp [zwingendAnzuwenden, h]

/-- Befund (§ 13a Abs 2): Für andere Normen sagt Abs 2 nichts (kein Ergebnis, weder zwingend noch nicht zwingend). -/
theorem andere_norm_nicht_geregelt (t : Bool) : zwingendAnzuwenden .andere t = none := by
  simp [zwingendAnzuwenden]

/-- Beispiele (alle Ausgänge): Die drei genannten Normen mit und ohne Tätigkeit in Österreich, eine andere Norm. -/
theorem abs2_beispiele :
    zwingendAnzuwenden .kschg6 true = some true ∧ zwingendAnzuwenden .abgb864a true = some true ∧ zwingendAnzuwenden .abgb879Abs3 false = some false ∧
    zwingendAnzuwenden .andere true = none := by
  decide

end AustrianLawLean.KSchG.Auslandsbezug
