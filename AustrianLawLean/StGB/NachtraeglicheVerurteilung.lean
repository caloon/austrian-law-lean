import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Zusatzstrafe bei nachträglicher Verurteilung und nachträgliche Milderung (§§ 31, 31a, 40 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 31 (`NOR12029573`), § 31a (`NOR40123660`), § 40 (`NOR12029582`).

Strafen in Monaten Freiheitsstrafe; bei Geldstrafen zählen nach RS0090578 die Ersatzfreiheitsstrafen. Welche Strafe bei
gemeinsamer Aburteilung angemessen wäre, ist eine Wertung des Gerichts und hier eine Eingabe; berechnet werden die Grenzen.

Zitate:
* **§ 31 Abs 1 StGB:** „Wird jemand, der bereits zu einer Strafe verurteilt worden ist, wegen einer anderen Tat verurteilt, die nach der Zeit ihrer Begehung schon in dem früheren Verfahren hätte abgeurteilt werden können, so ist eine Zusatzstrafe zu verhängen. Diese darf das Höchstmaß der Strafe nicht übersteigen, die für die nun abzuurteilende Tat angedroht ist. Die Summe der Strafen darf die Strafe nicht übersteigen, die nach den Regeln über die Strafbemessung beim Zusammentreffen strafbarer Handlungen und über die Zusammenrechnung der Werte und Schadensbeträge zulässig wäre.“
* **§ 31 Abs 2 StGB:** „Einer früheren inländischen Verurteilung steht eine frühere ausländische auch dann gleich, wenn die Voraussetzungen nach § 73 nicht vorliegen.“
* **§ 31a Abs 1 StGB:** „Wenn nachträglich Umstände eintreten oder bekannt werden, die zu einer milderen Bemessung der Strafe geführt hätten, hat das Gericht die Strafe angemessen zu mildern.“
* **§ 31a Abs 2 StGB:** „Verschlechtern sich nachträglich die persönlichen Verhältnisse oder die wirtschaftliche Leistungsfähigkeit eines zu einer Geldstrafe Verurteilten nicht bloß unerheblich, so hat das Gericht für die noch aushaftende Geldstrafe die Höhe des Tagessatzes innerhalb der Grenzen des § 19 Abs. 2 neu zu bemessen, es sei denn, daß der Verurteilte die Verschlechterung vorsätzlich, und sei es auch nur durch Unterlassung einer zumutbaren Erwerbstätigkeit, herbeigeführt hat.“
* **§ 31a Abs 3 StGB:** „Wenn nachträglich Umstände eintreten oder bekannt werden, bei deren Vorliegen im Zeitpunkt des Urteils nicht auf Verfall oder nur auf Verfall geringerer Vermögenswerte zu erkennen gewesen wäre, hat das Gericht die Entscheidung entsprechend zu ändern.“
* **§ 40 StGB:** „Bei nachträglicher Verurteilung ist die Zusatzstrafe innerhalb der im § 31 bestimmten Grenzen so zu bemessen, daß die Summe der Strafen jener Strafe entspricht, die bei gemeinsamer Aburteilung zu verhängen wäre. Wäre bei gemeinsamer Aburteilung keine höhere Strafe als die im früheren Urteil verhängte auszusprechen, so ist von einer Zusatzstrafe abzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 31 (113 Treffer), § 31a (16 Treffer), § 40
(47 Treffer); mehr als zehn Treffer, nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 31, OGH **RS0113612** (`ECLI:AT:OGH0002:2000:RS0113612`, 13Os50/00, zuletzt 2026-10-29): »Eine Tat hätte nur dann in einem früheren Verfahren abgeurteilt werden können, wenn eine gemeinsame Verfahrensführung in erster Instanz möglich gewesen wäre.« (`Lage31.gemeinsamMoeglich`)
* § 31, OGH **RS0090610** (`ECLI:AT:OGH0002:1975:RS0090610`, 11Os75/75, zuletzt 2026-09-03): »Die Anwendung des § 31 StGB setzt die Rechtskraft des früheren Urteils voraus.« (`Lage31.fruehereRechtskraeftig`)
* § 31, OGH **RS0127461** (`ECLI:AT:OGH0002:2011:RS0127461`, 13Os136/11s, zuletzt 2026-10-19): »Der Umstand, dass eine Vorverurteilung bereits getilgt ist, hindert die Bedachtnahme darauf nicht« (`getilgt_unerheblich`)
* § 31, OGH **RS0091044** (`ECLI:AT:OGH0002:1983:RS0091044`, 13Os150/83, zuletzt 2026-07-22): »Bei Bedachtnahme auf eine ausländische Verurteilung ist zur Ermittlung der zulässigen Höchstsumme der Strafen die österreichische Strafdrohung für die im Ausland abgeurteilten Straftaten maßgeblich.« (Annahme zu `Nachtraeglich.hoechstSumme`)
* § 31, OGH **RS0090596** (`ECLI:AT:OGH0002:1995:RS0090596`, 15Os154/95, zuletzt 2026-06-24): »so ist anlässlich der zeitlich nachfolgenden Verurteilung zu prüfen, ob eine im zeitlich vorangegangenen Verfahren ausgesprochene bedingte Strafnachsicht auch bei gemeinsamer Aburteilung gewährt worden wäre.« (nicht modelliert)
* § 40, OGH **RS0090661** (`ECLI:AT:OGH0002:1975:RS0090661`, 13Os37/75, zuletzt 2025-11-11): »Von dieser Strafe ist sodann die in dem gemäß § 31 StGB zu beachtenden Vor-Urteil verhängte Strafe abzuziehen, wobei die Differenz die zu verhängende Zusatzstrafe ergibt.« (`zusatzstrafe`)
* § 40, OGH **RS0091425** (`ECLI:AT:OGH0002:1993:RS0091425`, 15Os52/93, zuletzt 2026-06-30): »Bei der gedanklichen Ermittlung der Strafhöhe für den Fall der Aburteilung sämtlicher Straftaten in einem Urteil sind selbstredend alle jene Strafzumessungsgründe mitzuberücksichtigen, die das Vor-Urteil betrafen.« (`Nachtraeglich.gemeinsam`)
* §§ 37, 40, OGH **RS0090578** (`ECLI:AT:OGH0002:1980:RS0090578`, 12Os65/79, zuletzt 2023-02-28): »die Summe der Ersatzfreiheitsstrafen (und nicht die Summe der Tagessätze) maßgebend« (Annahme: Monate Freiheitsstrafe)
* § 40, OGH **RS0090773** (`ECLI:AT:OGH0002:1976:RS0090773`, 12Os65/76, zuletzt 2022-12-06): »Vorverurteilungen, auf die gemäß § 31 StGB Bedacht zu nehmen ist, sind nicht erschwerend.« (Strafbemessung, nicht modelliert)
* § 31a, OGH **RS0133842** (`ECLI:AT:OGH0002:2022:RS0133842`, 20Ds21/21z, zuletzt 2022-01-03): »Die in § 31a StGB genannten Umstände allerdings sind solche, die Tatfragen des konkreten Falls betreffen, nicht aber nachträglich erkannte Rechtsfehler.« (`milderung31a`)
* § 31a, OGH **RS0127595** (`ECLI:AT:OGH0002:2012:RS0127595`, 15Os162/11d, zuletzt 2017-05-30): »Eine nachträgliche Milderung der Strafe gemäß § 31a StGB kann nicht nur in deren Herabsetzung, sondern auch in deren bedingter Nachsicht bestehen.« (nur die Herabsetzung modelliert)
* § 31a, OGH **RS0128869** (`ECLI:AT:OGH0002:2013:RS0128869`, 15Os102/12g, zuletzt 2013-04-24): »Eine analoge Anwendung des § 31 StGB im Weg nachträglicher Strafmilderung (§ 31a Abs 1 StGB) ist aus Anlass einer erst nach Rechtskraft des Urteils im Ausland erfolgten weiteren Verurteilung wegen einer früheren Tat mangels Vorliegens einer planwidrigen Gesetzeslücke nicht möglich.« (Abgrenzung, nicht modelliert)
* Gelesen und gestrichen (Verfahrensrecht, Finanzstraf- oder Disziplinarrecht, Gnadenrecht): § 31 RS0113142, RS0085974, RS0108409,
  RS0134876, RS0090926; § 31a RS0119249, RS0112525, RS0119620, RS0130299, RS0132441, RS0130940, RS0107405; § 40 RS0090868,
  RS0086229, RS0099852, RS0054840, RS0091447.

## Spannungen

Keine dokumentierte Abweichung.

## Befunde

* **Differenz (`zusatz_beispiele`):** Zusatzstrafe ist die gemeinsame Strafe weniger der früheren, gedeckelt durch das Höchstmaß
  der neuen Tat und die zulässige Gesamtstrafe; ist die gemeinsame Strafe nicht höher, wird abgesehen.
* **Nie über die Grenzen (`zusatz_in_grenzen`):** Die Zusatzstrafe übersteigt weder das Höchstmaß der neuen Tat noch, mit der
  früheren Strafe, die zulässige Summe.
* **Ausländische und getilgte Vorverurteilungen (`auslaendisch_gleich`, `getilgt_unerheblich`):** zählen gleich.

**Annahmen:**
* Bei ausländischen Vorverurteilungen ist die zulässige Summe nach österreichischen Strafdrohungen eingegeben (RS0091044).
* Die Grenzen des § 19 Abs 2 für den Tagessatz sind Eingaben (§ 19 nicht im Paket).
* § 31a Abs 2 senkt den Tagessatz nur (*verschlechtern sich … die wirtschaftliche Leistungsfähigkeit*); ein angemessener Betrag
  über dem alten bleibt beim alten (`tagessatzNeu`).
* `Nachtraeglich` und `zusatzstrafe` rechnen in einer Einheit (Monate Freiheitsstrafe); Mischfälle aus Freiheits- und
  Geldstrafe (§ 28 Abs 2) sind nicht ausgedrückt.

## Nicht modelliert

* Die bedingte Nachsicht im Zusammenhang mit § 31 (RS0090596) und als Form der nachträglichen Milderung (RS0127595).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 31a, 40 StGB (Zusatzstrafe, nachträgliche Milderung), OGH RS0090661, RS0113612, RS0127461, RS0133842 | `zusatz_beispiele`, `zusatz_in_grenzen`, `auslaendisch_gleich`, `tagessatz_faelle`

namespace AustrianLawLean.StGB.NachtraeglicheVerurteilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Voraussetzungen (§ 31) -/

/-- Die Lage zu § 31. -/
structure Lage31 where
  /-- Ist die frühere Verurteilung zu einer Strafe rechtskräftig (RS0090610)? -/
  fruehereRechtskraeftig : Wertung := .offen
  /-- Hätte die neue Tat nach ihrer Begehungszeit im früheren Verfahren abgeurteilt werden können (RS0113612)? -/
  gemeinsamMoeglich : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 1 und Abs 2: Ist eine Zusatzstrafe zu verhängen? Eine ausländische frühere Verurteilung steht einer
    inländischen gleich, auch ohne § 73; eine getilgte zählt ebenso (RS0127461). Die Parameter `_inlaendisch` und `_getilgt`
    sind deshalb wirkungslos (`auslaendisch_gleich`, `getilgt_unerheblich`).
    @key p31/abs1/satz1, p31/abs2 -/
def voraussetzung31 (l : Lage31) (_inlaendisch _getilgt : Bool) : Wertung :=
  Wertung.und l.fruehereRechtskraeftig l.gemeinsamMoeglich

/-- **Satz (§ 31 Abs 1, RS0090610, RS0113612):** Rechtskraft des früheren Urteils und Möglichkeit gemeinsamer Aburteilung. -/
theorem voraussetzung31_faelle :
    voraussetzung31 ⟨.ja, .ja⟩ true false = .ja ∧ voraussetzung31 ⟨.nein, .ja⟩ true false = .nein ∧
    voraussetzung31 ⟨.ja, .nein⟩ true false = .nein ∧ voraussetzung31 ⟨.ja, .offen⟩ true false = .offen := by
  decide

/-- **Satz (§ 31 Abs 2):** -/
theorem auslaendisch_gleich (l : Lage31) (g : Bool) : voraussetzung31 l true g = voraussetzung31 l false g := rfl

/-- **Befund (RS0127461):** -/
theorem getilgt_unerheblich (l : Lage31) (i : Bool) : voraussetzung31 l i true = voraussetzung31 l i false := rfl

/-! ## Bemessung der Zusatzstrafe (§§ 31, 40) -/

/-- Die Zahlen für die Zusatzstrafe, in Monaten. -/
structure Nachtraeglich where
  /-- Die im früheren Urteil verhängte Strafe. -/
  frueher : Nat
  /-- Die Strafe, die bei gemeinsamer Aburteilung zu verhängen wäre (RS0091425). -/
  gemeinsam : Nat
  /-- Höchstmaß der für die nun abzuurteilende Tat angedrohten Strafe. -/
  hoechstNeueTat : Nat
  /-- Zulässige Strafe nach Zusammentreffen und Zusammenrechnung (§§ 28, 29). -/
  hoechstSumme : Nat
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Zusatz where
  | zusatzstrafe (monate : Nat)
  /-- § 40 Satz 2: von einer Zusatzstrafe ist abzusehen. -/
  | absehen
  /-- § 31 greift nicht. -/
  | keinFall31
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 2 und 3 mit § 40: Zusatzstrafe ist die Differenz (RS0090661), höchstens das Höchstmaß der neuen Tat und
    höchstens der Rest bis zur zulässigen Summe; bleibt nichts, ist abzusehen.
    @key p31/abs1/satz2-3, p40/t1/satz1-2 -/
def zusatzstrafe (voraussetzung : Wertung) (z : Nachtraeglich) : Zusatz :=
  match voraussetzung with
  | .nein => .keinFall31
  | .offen => .offen
  | .ja =>
    let m := min (z.gemeinsam - z.frueher) (min z.hoechstNeueTat (z.hoechstSumme - z.frueher))
    if m = 0 then .absehen else .zusatzstrafe m

/-- **Beispiele (§§ 31, 40):** 18 gemeinsam, 12 früher: 6 Monate; gemeinsam nicht höher: absehen; Deckel durch die neue Tat und
    durch die Summe. -/
theorem zusatz_beispiele :
    zusatzstrafe .ja ⟨12, 18, 36, 60⟩ = .zusatzstrafe 6 ∧
    zusatzstrafe .ja ⟨12, 12, 36, 60⟩ = .absehen ∧
    zusatzstrafe .ja ⟨12, 10, 36, 60⟩ = .absehen ∧
    zusatzstrafe .ja ⟨12, 30, 6, 60⟩ = .zusatzstrafe 6 ∧
    zusatzstrafe .ja ⟨12, 30, 36, 20⟩ = .zusatzstrafe 8 ∧
    zusatzstrafe .nein ⟨12, 30, 36, 20⟩ = .keinFall31 ∧
    zusatzstrafe .offen ⟨12, 30, 36, 20⟩ = .offen := by
  decide

/-- **Satz (§ 31 Abs 1 Satz 2 und 3):** Die Zusatzstrafe hält beide Grenzen ein. -/
theorem zusatz_in_grenzen (z : Nachtraeglich) (m : Nat) (h : zusatzstrafe .ja z = .zusatzstrafe m) :
    m ≤ z.hoechstNeueTat ∧ z.frueher + m ≤ max z.hoechstSumme z.frueher := by
  simp only [zusatzstrafe] at h
  split at h
  · cases h
  · cases h
    omega

/-! ## Nachträgliche Milderung (§ 31a) -/

/-- § 31a Abs 1: Neue Strafe nach nachträglich eingetretenen oder bekannt gewordenen Umständen; nachträglich erkannte
    Rechtsfehler genügen nicht (RS0133842). `angemessen` ist die nun angemessene Strafe.
    @key p31a/abs1 -/
def milderung31a (alt angemessen : Nat) (neueUmstaende : Wertung) (nurRechtsfehler : Bool) : Option Nat :=
  if nurRechtsfehler then some alt
  else match neueUmstaende with
    | .ja => some (min alt angemessen)
    | .nein => some alt
    | .offen => none

/-- **Satz (§ 31a Abs 1):** -/
theorem milderung31a_faelle :
    milderung31a 12 8 .ja false = some 8 ∧ milderung31a 12 8 .ja true = some 12 ∧
    milderung31a 12 8 .nein false = some 12 ∧ milderung31a 12 8 .offen false = none ∧
    milderung31a 12 14 .ja false = some 12 := by
  decide

/-- § 31a Abs 2: Neuer Tagessatz (Cent) für die aushaftende Geldstrafe, innerhalb der Grenzen des § 19 Abs 2 (`mindestCent`,
    `hoechstCent`), außer der Verurteilte hat die Verschlechterung vorsätzlich herbeigeführt. Annahme: Nach einer
    Verschlechterung wird der Tagessatz nur gesenkt, nie erhöht (`min altCent`).
    @key p31a/abs2 -/
def tagessatzNeu (altCent angemessenCent mindestCent hoechstCent : Nat) (verschlechtert vorsaetzlich : Wertung) :
    Option Nat :=
  match Wertung.und verschlechtert (Wertung.nicht vorsaetzlich) with
  | .ja => some (min altCent (max mindestCent (min hoechstCent angemessenCent)))
  | .nein => some altCent
  | .offen => none

/-- **Satz (§ 31a Abs 2):** -/
theorem tagessatz_faelle :
    tagessatzNeu 5000 1000 400 500000 .ja .nein = some 1000 ∧
    tagessatzNeu 5000 100 400 500000 .ja .nein = some 400 ∧
    tagessatzNeu 5000 1000 400 500000 .ja .ja = some 5000 ∧
    tagessatzNeu 5000 1000 400 500000 .nein .nein = some 5000 ∧
    tagessatzNeu 5000 1000 400 500000 .ja .offen = none ∧
    tagessatzNeu 5000 6000 400 500000 .ja .nein = some 5000 ∧ tagessatzNeu 5000 5000 400 500000 .ja .nein = some 5000 ∧
    tagessatzNeu 5000 4999 400 500000 .ja .nein = some 4999 := by
  decide

/-- § 31a Abs 3: Neuer Verfallsbetrag (Cent), wenn nachträglich Umstände hervorkommen, nach denen nicht oder nur auf geringeren
    Verfall zu erkennen gewesen wäre.
    @key p31a/abs3 -/
def verfallNeu (altCent richtigCent : Nat) (neueUmstaende : Wertung) : Option Nat :=
  match neueUmstaende with
  | .ja => some (min altCent richtigCent)
  | .nein => some altCent
  | .offen => none

/-- **Satz (§ 31a Abs 3):** -/
theorem verfall_faelle :
    verfallNeu 100000 0 .ja = some 0 ∧ verfallNeu 100000 40000 .ja = some 40000 ∧ verfallNeu 100000 0 .nein = some 100000 := by
  decide

end AustrianLawLean.StGB.NachtraeglicheVerurteilung
