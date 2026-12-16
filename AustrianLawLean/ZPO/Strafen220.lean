import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Strafen: Höchstbeträge, Verwendung, Vollzug (§ 220 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 220 (`NOR40106061`).

Zitate:
* **§ 220 ZPO:**
  * § 220 Abs 1: „Eine Ordnungsstrafe darf den Betrag von 2 000 Euro, eine Mutwillensstrafe den Betrag von 4 000 Euro nicht übersteigen.“
  * § 220 Abs 2 Satz 1: „Die nach den Bestimmungen dieses Gesetzes gegen eine Person verhängten Geldstrafen fließen dem Bund zu.“
  * § 220 Abs 2 Satz 2: „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 98/2001)“
  * § 220 Abs 4: „Strafverfügungen sind von amtswegen zu vollziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 220 (28 Treffer). Nicht abgefragt: die übrigen 18 Treffer, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 220, OGH **RS0110424** (`ECLI:AT:OGH0002:1998:RS0110424`, 3Ob184/98z; 5Ob83/99p; 2Ob78/16h; 3Ob202/25i; 2026-01-27): »Die Verhängung einer Ordnungsstrafe über einen Vertreter außerhalb einer Verhandlung ist unzulässig, auch wenn er nicht Rechtsanwalt ist.« Einordnung: Ordnungsstrafen gegen Vertreter nur in der Verhandlung; modelliert in `ordnungsstrafeGegenVertreter`.
* § 220, OGH **RS0036270** (`ECLI:AT:OGH0002:1958:RS0036270`, 6Ob276/58; 2Ob564/58; 2Ob665/53; 3Ob2/56; 2024-05-27): »Gegen die Verhängung einer Ordnungsstrafe durch das Berufungsgericht oder Rekursgericht ist der Rekurs zulässig; die Wertgrenze des § 528 ZPO ist hier bedeutungslos.« Einordnung: Rekurs gegen die Verhängung durch das Berufungs- oder Rekursgericht ohne Wertgrenze; modelliert in `rekursGegenStrafe`.
* § 220, OGH **RS0119127** (`ECLI:AT:OGH0002:2004:RS0119127`, 1Ob105/04d; 9Ob4/17d; 2017-02-28): »Für die Anfechtbarkeit eines Beschlusses des Gerichts zweiter Instanz über die Verhängung einer Ordnungsstrafe ist nicht von Bedeutung, ob der Rechtsschutzantrag, der Gegenstand des Rechtsmittelverfahrens als Anlass für die Bestrafung ist, an sich der Kognition des Obersten Gerichtshofs unterliegt.« Einordnung: Für die Anfechtbarkeit zählt nicht, ob der Anlassantrag der Kognition des OGH unterliegt; in `rekursGegenStrafe` kein Parameter dafür (`rekurs_unabhaengig_vom_anlassantrag`).
* § 220, OGH **RS0119128** (`ECLI:AT:OGH0002:2004:RS0119128`, 1Ob105/04d; 9Ob4/17d; 2017-02-28): »Im Rechtsmittelverfahren über die Rechtmäßigkeit der Verhängung einer Ordnungsstrafe findet ein Kostenersatz nicht statt.« Einordnung: Kein Kostenersatz im Rechtsmittelverfahren über die Rechtmäßigkeit der Ordnungsstrafe; modelliert in `kostenersatz`.
* § 220, Landesgericht (LG00929) **RFE0100010** (`ECLI:AT:LG00929:2012:RFE0100010`, 2R38/12x; 2012-02-21): »Ungeachtet des Erfolges einer Partei finden auch im erstinstanzlichen Verfahren über die Verhängung einer Mutwillensstrafe die Bestimmungen der ZPO über den Prozesskostenersatz nicht Anwendung, da das bezüglich einer Mutwillensstrafe abgeführte Verfahren keinen streitähnlichen Charakter hat. Deshalb stehen einer Partei für ihren „Rechtfertigungsschriftsatz“ keine Kosten zu.« Einordnung: Kein Prozesskostenersatz auch im erstinstanzlichen Verfahren über eine Mutwillensstrafe (Entscheidung eines Landesgerichts als Rechtsmittelgericht); modelliert in `kostenersatz`.
* § 220, OGH **RS0037316** (`ECLI:AT:OGH0002:1953:RS0037316`, 1Ob155/53; 1Nd27/95; 2Ob118/99p; 6Ob43/05z; 2008-06-11): »Die Zivilgerichte können rechtskräftige verhängte Ordnungsstrafen gnadenweise erlassen. Das Gnadenrecht des Bundespräsidenten erstreckt sich nicht auf den Erlaß von Ordnungsstrafen der Zivilgerichte. Eine analoge Anwendung des § 411 StPO ist abzulehnen.« Einordnung: Die Zivilgerichte können rechtskräftig verhängte Ordnungsstrafen gnadenweise erlassen, nicht der Bundespräsident; modelliert in `gnadenweiserErlass`.
* § 200, OGH **RS0036369** (`ECLI:AT:OGH0002:1936:RS0036369`, 4Ob40/36; 1Ob114/97i; 1997-06-24): »Gegen die in einem Bagatellverfahren verhängte Ordnungsstrafe ist der Rekurs zulässig.« Einordnung: Rekurs auch gegen die im Bagatellverfahren verhängte Ordnungsstrafe (§ 200, mit § 220 gelesen); modelliert in `rekursGegenStrafe` (keine Wertgrenze).
* § 200, OGH **RS0037438** (`ECLI:AT:OGH0002:1987:RS0037438`, 3Ob531/87; 1987-07-01): »Die bloße Androhung einer Ordnungsstrafe im Zusammenhang mit der aufgetragenen Vorlage von Beweismitteln ist unanfechtbar (so schon SZ 25/108).« Einordnung: Die bloße Androhung einer Ordnungsstrafe (hier: im Zusammenhang mit der Vorlage von Beweismitteln) ist unanfechtbar; modelliert in `rekursGegenStrafe`.
* § 220, gelesen, nicht verwertet: RS0134710 (Strafbemessung nach Schwere der Tat sowie Einkommens- und Vermögensverhältnissen, Präventionszweck: Ermessen ohne Zahl), RS0037275 (Einzelfall: provokante Äußerungen in einer Pflegschaftssache), RS0120945 (Art 6 MRK: Kriterien der strafrechtlichen Anklage), RL0000256 (§ 9 Abs 2 GEG: keine nachträgliche Herabsetzung rechtskräftiger Geldstrafen) sind nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Höchstbeträge nur für den Einzelfall:** § 220 Abs 1 begrenzt „eine Ordnungsstrafe“ und „eine Mutwillensstrafe“; ob mehrere Strafen im selben Verfahren zusammenzurechnen sind, sagt der Wortlaut nicht (`ordnungsstrafeZulaessig` prüft die einzelne Strafe).
* **Rekurs gegen Androhung und Verhängung (`rekursGegenStrafe`):** Die Rechtssätze sind enger als die Funktion: RS0037438 betrifft die Androhung „im Zusammenhang mit der aufgetragenen Vorlage von Beweismitteln“, RS0036270 die Verhängung durch das Berufungs- oder Rekursgericht, RS0036369 das Bagatellverfahren. Dass jede bloße Androhung unanfechtbar und jede Verhängung durch Rekurs anfechtbar ist, ist eine Verallgemeinerung (Analogie) des Modells, kein Rechtssatzwortlaut; § 220 selbst regelt den Rekurs nicht.
* **Die Verweisung auf Abs 3 in der Anmerkung (Abs 2 Satz 2):** Der RIS-Text führt die Aufhebung von Abs 3 als Satz 2 von Abs 2; sie ist keine Rechtsvorschrift, sondern Hinweis (`@nicht-modelliert`).

## Befunde

* **Höchstbeträge (`betraege_grenzen`, `ordnungsstrafe_gdw`):** Die Ordnungsstrafe bis 2 000 Euro (200 000 Cent) und die Mutwillensstrafe bis 4 000 Euro (400 000 Cent) sind zulässig, je einen Cent mehr nicht; die Mutwillensstrafe darf das Doppelte.
* **Zufluss und Vollzug (`zufluss_vollzug_beispiele`):** Geldstrafen nach diesem Gesetz fließen dem Bund zu, Strafverfügungen sind von Amts wegen zu vollziehen.
* **Rechtsprechung (`rechtsprechung_beispiele`, `rekurs_unabhaengig_vom_anlassantrag`):** Der Rekurs gegen die Verhängung ist zulässig, gegen die bloße Androhung nicht (nach den Rechtssätzen für die Verhängung durch das Rechtsmittelgericht, im Bagatellverfahren und für die Androhung bei der Vorlage von Beweismitteln; darüber hinaus Analogie, siehe Spannungen); Kostenersatz gibt es im Rechtsmittelverfahren nicht; gnadenweiser Erlass nur durch das Zivilgericht; Ordnungsstrafen gegen Vertreter außerhalb der Verhandlung sind unzulässig.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`.
* Beträge in Cent (`Nat`); die Höchstbeträge nennt der Text selbst (2 000 und 4 000 Euro).

## Mutationstest

`tools/mutiere.py`: 18 Mutanten, 18 gültig, 18 getötet, 0 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten: keine (0 von 7); Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (fünf Handmutanten) und von `rechtsprechung_beispiele` gebrochen: `kostenersatz`, `gnadenweiserErlass`.

## Nicht modelliert

* @nicht-modelliert p220/abs2/satz2: Anmerkung über die Aufhebung des Absatzes 3 durch BGBl. I Nr. 98/2001; keine Rechtsvorschrift mit prüfbarem Inhalt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 220 ZPO, OGH RS0036270, RS0110424, RS0037316 | `betraege_grenzen`, `rechtsprechung_beispiele`

namespace AustrianLawLean.ZPO.Strafen220

open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Der Höchstbetrag einer Ordnungsstrafe in Cent: 2 000 Euro.
    * @key p220/abs1 -/
def ordnungsstrafeHoechstbetragCent : Nat := 200000

/-- Der Höchstbetrag einer Mutwillensstrafe in Cent: 4 000 Euro.
    * @key p220/abs1 -/
def mutwillensstrafeHoechstbetragCent : Nat := 400000

/-- Ist die Ordnungsstrafe in dieser Höhe zulässig? Ja (`besteht`) bis einschließlich 2 000 Euro, darüber nein (`ausgeschlossen`).
    * @key p220/abs1 -/
def ordnungsstrafeZulaessig (betragCent : Nat) : Ausgang :=
  if betragCent ≤ ordnungsstrafeHoechstbetragCent then .besteht else .ausgeschlossen

/-- Ist die Mutwillensstrafe in dieser Höhe zulässig? Ja (`besteht`) bis einschließlich 4 000 Euro, darüber nein (`ausgeschlossen`).
    * @key p220/abs1 -/
def mutwillensstrafeZulaessig (betragCent : Nat) : Ausgang :=
  if betragCent ≤ mutwillensstrafeHoechstbetragCent then .besteht else .ausgeschlossen

/-- Fließt die Geldstrafe dem Bund zu? Ja (`besteht`), wenn sie nach den Bestimmungen dieses Gesetzes gegen eine Person verhängt wurde; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p220/abs2/satz1 -/
def fliesstDemBund (nachDiesemGesetzVerhaengt : Bool) : Ausgang :=
  if nachDiesemGesetzVerhaengt then .besteht else .nichtGeregelt

/-- Ist die Strafverfügung von Amts wegen zu vollziehen? Ja (`besteht`) für Strafverfügungen; sonst regelt Abs 4 nichts (`nichtGeregelt`).
    * @key p220/abs4 -/
def vollzugVonAmtswegen (istStrafverfuegung : Bool) : Ausgang :=
  if istStrafverfuegung then .besteht else .nichtGeregelt

/-! ## Rechtsprechung zu Strafen -/

/-- Ist eine Ordnungsstrafe über einen Vertreter zulässig? Außerhalb einer Verhandlung nein (`ausgeschlossen`), auch wenn er nicht Rechtsanwalt ist (OGH RS0110424); in der Verhandlung regelt der Rechtssatz nichts (`nichtGeregelt`; Voraussetzungen in den §§ 199, 200).
    * @key p220/abs1 -/
def ordnungsstrafeGegenVertreter (innerhalbDerVerhandlung : Bool) : Ausgang :=
  if innerhalbDerVerhandlung then .nichtGeregelt else .ausgeschlossen

/-- Das Strafverfahren, in dem eine Frage des Rechtsmittels oder der Kosten auftritt. -/
inductive Strafverfahren where
  /-- Rechtsmittelverfahren über die Rechtmäßigkeit einer Ordnungsstrafe. -/
  | rechtsmittelOrdnungsstrafe
  /-- Erstinstanzliches Verfahren über die Verhängung einer Mutwillensstrafe. -/
  | erstinstanzMutwillensstrafe
  /-- Erstinstanzliches Verfahren über eine Ordnungsstrafe. -/
  | erstinstanzOrdnungsstrafe
  deriving DecidableEq, Repr

/-- Gibt es in diesem Verfahren Kostenersatz? Nein (`ausgeschlossen`) im Rechtsmittelverfahren über die Rechtmäßigkeit der Ordnungsstrafe (OGH RS0119128) und im erstinstanzlichen Verfahren über eine Mutwillensstrafe (RFE0100010); für das erstinstanzliche Verfahren über eine Ordnungsstrafe regeln die gelesenen Rechtssätze nichts (`nichtGeregelt`).
    * @key p220/abs1 -/
def kostenersatz : Strafverfahren → Ausgang
  | .rechtsmittelOrdnungsstrafe => .ausgeschlossen
  | .erstinstanzMutwillensstrafe => .ausgeschlossen
  | .erstinstanzOrdnungsstrafe => .nichtGeregelt

/-- Ist der Rekurs gegen die Ordnungsstrafe zulässig? Gegen die bloße Androhung nein (`ausgeschlossen`), gegen die Verhängung ja (`besteht`), und zwar ohne Rücksicht auf eine Wertgrenze (§ 528) und ohne Rücksicht darauf, ob der Anlassantrag der Kognition des OGH unterliegt (RS0119127).
    Der Wortlaut der Rechtssätze reicht weniger weit: RS0037438 nennt die bloße Androhung „im Zusammenhang mit der aufgetragenen Vorlage von Beweismitteln“, RS0036270 die Verhängung durch das Berufungs- oder Rekursgericht (ohne Wertgrenze), RS0036369 die im Bagatellverfahren verhängte Strafe. Die allgemeine Fassung (jede Androhung, jede Verhängung) ist eine **Analogie** (Verallgemeinerung) des Modells, siehe Spannungen.
    * @key p220/abs1 -/
def rekursGegenStrafe (verhaengt nurAngedroht : Bool) : Ausgang :=
  if nurAngedroht then .ausgeschlossen
  else if verhaengt then .besteht
  else .nichtGeregelt

/-- Wer kann eine rechtskräftig verhängte Ordnungsstrafe gnadenweise erlassen? -/
inductive Erlassender where
  | zivilgericht
  | bundespraesident
  deriving DecidableEq, Repr

/-- Kann dieser Erlassende die rechtskräftig verhängte Ordnungsstrafe der Zivilgerichte gnadenweise erlassen? Das Zivilgericht ja (`besteht`), der Bundespräsident nein (`ausgeschlossen`; OGH RS0037316).
    * @key p220/abs1 -/
def gnadenweiserErlass : Erlassender → Ausgang
  | .zivilgericht => .besteht
  | .bundespraesident => .ausgeschlossen

/-! ## Sätze -/

/-- Grenzfälle der Höchstbeträge: 200 000 und 400 000 Cent sind noch zulässig, ein Cent mehr nicht. -/
theorem betraege_grenzen :
    ordnungsstrafeZulaessig 0 = .besteht ∧ ordnungsstrafeZulaessig 200000 = .besteht ∧ ordnungsstrafeZulaessig 200001 = .ausgeschlossen ∧
    mutwillensstrafeZulaessig 200001 = .besteht ∧ mutwillensstrafeZulaessig 400000 = .besteht ∧ mutwillensstrafeZulaessig 400001 = .ausgeschlossen := by
  decide

theorem ordnungsstrafe_gdw (n : Nat) : ordnungsstrafeZulaessig n = .besteht ↔ n ≤ 200000 := by
  unfold ordnungsstrafeZulaessig ordnungsstrafeHoechstbetragCent
  split <;> simp_all

/-- Die Mutwillensstrafe darf das Doppelte der Ordnungsstrafe betragen (4 000 gegen 2 000 Euro). -/
theorem mutwillensstrafe_doppelt : mutwillensstrafeHoechstbetragCent = 2 * ordnungsstrafeHoechstbetragCent := by
  decide

theorem zufluss_vollzug_beispiele :
    fliesstDemBund true = .besteht ∧ fliesstDemBund false = .nichtGeregelt ∧
    vollzugVonAmtswegen true = .besteht ∧ vollzugVonAmtswegen false = .nichtGeregelt := by
  decide

theorem rechtsprechung_beispiele :
    ordnungsstrafeGegenVertreter false = .ausgeschlossen ∧ ordnungsstrafeGegenVertreter true = .nichtGeregelt ∧
    kostenersatz .rechtsmittelOrdnungsstrafe = .ausgeschlossen ∧ kostenersatz .erstinstanzMutwillensstrafe = .ausgeschlossen ∧
    kostenersatz .erstinstanzOrdnungsstrafe = .nichtGeregelt ∧
    rekursGegenStrafe true false = .besteht ∧ rekursGegenStrafe false true = .ausgeschlossen ∧ rekursGegenStrafe true true = .ausgeschlossen ∧
    rekursGegenStrafe false false = .nichtGeregelt ∧
    gnadenweiserErlass .zivilgericht = .besteht ∧ gnadenweiserErlass .bundespraesident = .ausgeschlossen := by
  decide

/-- Eine bloße Androhung ist nie anfechtbar, ob etwas verhängt wurde oder nicht. -/
theorem androhung_nie_anfechtbar (v : Bool) : rekursGegenStrafe v true = .ausgeschlossen := by
  cases v <;> rfl

/-- Der Rekurs gegen die Verhängung hängt nicht vom Anlassantrag ab (OGH RS0119127): `rekursGegenStrafe` hat dafür keinen Parameter; die Verhängung allein entscheidet. -/
theorem rekurs_unabhaengig_vom_anlassantrag : rekursGegenStrafe true false = .besteht := rfl

end AustrianLawLean.ZPO.Strafen220
