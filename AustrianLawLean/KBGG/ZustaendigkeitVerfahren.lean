import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

/-!
# Zuständigkeit und Verfahren (§§ 25, 25a, 26 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 25 (`NOR40210508`), § 25a (`NOR40182292`), § 26 (`NOR40182293`).

Zitate:
* **§ 25 KBGG:**
  * § 25 Abs 1: „In Angelegenheiten des Kinderbetreuungsgeldes sowie der Beihilfe zu dieser Leistung ist jener gesetzliche Krankenversicherungsträger zuständig, dessen Zuständigkeit sich aus § 28 für die Durchführung der Krankenversicherung ergibt.“
  * § 25 Abs 2: „Die Krankenversicherungsträger sowie die Österreichische Gesundheitskasse in ihrer Funktion als Kompetenzzentrum und Verbindungsstelle (Abs. 3) haben die ihnen nach diesem Bundesgesetz übertragenen Aufgaben im übertragenen Wirkungsbereich nach den Weisungen des Bundeskanzlers zu vollziehen.“
  * § 25 Abs 3 Satz 1: „Für die finanzielle Abwicklung und die Koordinierung der Krankenversicherungsträger in Angelegenheiten der Leistungen nach diesem Bundesgesetz wird die Österreichische Gesundheitskasse als Kompetenzzentrum unter Bedachtnahme auf Abs. 4 und als Verbindungsstelle im Sinne der Verordnung (EG) Nr. 987/2009 des Europäischen Parlaments und des Rates zur Festlegung der Modalitäten für die Durchführung der Verordnung (EG) Nr. 883/2004 über die Koordinierung der Systeme der sozialen Sicherheit eingerichtet.“
  * § 25 Abs 3 Satz 2: „Der Österreichischen Gesundheitskasse obliegt auch die Auszahlung dieser Leistungen.“
  * § 25 Abs 3 Satz 3: „Die Durchführung des Verfahrens obliegt dem nach Abs. 1 zuständigen Krankenversicherungsträger.“
  * § 25 Abs 4: „Der Dachverband der Sozialversicherungsträger hat den Betrieb eines entsprechenden Datennetzes bis längstens 1. Oktober 2001 sicherzustellen.“
* **§ 25a KBGG:**
  * § 25a: „Soweit dieses Bundesgesetz nichts anderes bestimmt, sind die für Leistungssachen in der Krankenversicherung geltenden verfahrensrechtlichen Bestimmungen des ASVG, GSVG, BSVG und Beamten-Kranken- und Unfallversicherungsgesetzes (B-KUVG), BGBl. Nr. 200/1967, anzuwenden.“
* **§ 26 KBGG:**
  * § 26 Abs 1 Satz 1: „Für die Geltendmachung des Anspruches ist ein bundeseinheitliches Antragsformular zu verwenden.“
  * § 26 Abs 1 Satz 2: „Der Krankenversicherungsträger hat dem Antragsteller oder seinem Vertreter auf deren Verlangen das Einlangen des Antrages zu bestätigen.“
  * § 26 Abs 2 Satz 1: „Wird der Bezug einer Leistung nach diesem Bundesgesetz unterbrochen oder ruht der Anspruch und ist das Ende des Unterbrechungs- oder Ruhenszeitraumes ungewiss, so ist der Fortbezug der Leistung durch Wiedermeldung geltend zu machen.“
  * § 26 Abs 2 Satz 2: „§ 4 Abs. 2 gilt auch für die Wiedermeldung.“
  * § 26 Abs 2 Satz 3: „Nach einer vorzeitigen Beendigung (§ 4a Abs. 2) ist für einen weiteren Bezug ein neuer Antrag zu stellen, eine bloße Wiedermeldung reicht nicht aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Welcher Krankenversicherungsträger nach § 28 zuständig ist, regelt § 28 (anderes Paket); das Modell führt dieses Ergebnis als
Eingabe. Die Rückwirkungsgrenze von 182 Tagen steht in `AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto` (§ 4 Abs 2).

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 25 (0 Treffer), § 25a (0 Treffer), § 26 (0 Treffer). 0 Treffer heißt
nur: Unter diesen Normen ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten.

## Befunde

* **Zuständigkeit je Aufgabe (`zustaendigkeit_beispiele`):** Die Durchführung des Verfahrens liegt beim Krankenversicherungsträger nach
  § 25 Abs 1 (welcher das ist, kommt aus § 28 und ist Eingabe: ohne Angabe `none`), finanzielle Abwicklung, Koordinierung, Verbindungsstelle
  und Auszahlung bei der Österreichischen Gesundheitskasse.
* **Fortbezug (`fortbezug_beispiele`):** Bei Unterbrechung oder Ruhen mit ungewissem Ende ist der Fortbezug durch Wiedermeldung geltend
  zu machen; nach vorzeitiger Beendigung braucht es einen neuen Antrag, eine bloße Wiedermeldung genügt nicht; ist das Ende der
  Unterbrechung gewiss, sagt § 26 Abs 2 nichts (`nichtGeregelt`, nicht „keine Meldung nötig“).
* **Rückwirkung der Wiedermeldung (`wiedermeldung_wie_antrag`):** Wie beim Antrag höchstens 182 Tage.
* **Verfahrensrecht (`verfahrensregeln_beispiele`):** Soweit das KBGG nichts anderes bestimmt, gelten die verfahrensrechtlichen Bestimmungen
  für Leistungssachen der Krankenversicherung.

**Annahmen:** (1) „Auszahlung dieser Leistungen“ (Abs 3 Satz 2) betrifft alle Leistungen des Gesetzes. (2) Die Österreichische Gesundheitskasse
ist als Träger auch der Verbindungsstelle ein einziger Wert `oesterreichischeGesundheitskasse`.

## Nicht modelliert

* @nicht-modelliert p25/abs2: Weisungsbindung im übertragenen Wirkungsbereich (Weisungen des Bundeskanzlers); Organisationsnorm ohne Zahl,
  Frist oder Ausnahme, die ein Ergebnis eines Falles ändert.
* @nicht-modelliert p25/abs4: Pflicht des Dachverbands, bis längstens 1. Oktober 2001 den Betrieb eines Datennetzes sicherzustellen; die Frist
  ist abgelaufen, aus ihr folgt keine Rechenregel für Leistungen.
* @nicht-modelliert p26/abs1/satz1: Verwaltungsform („bundeseinheitliches Antragsformular“); keine Voraussetzung, Frist oder Rechtsfolge, die an
  einem Fall zu prüfen wäre. Das Formular selbst ist nicht Teil des Gesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 25a, 26 KBGG | `zustaendigkeit_beispiele`, `fortbezug_beispiele`, `wiedermeldung_wie_antrag`

namespace AustrianLawLean.KBGG.ZustaendigkeitVerfahren

open AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto (bezugsbeginnMoeglich)

/-! ## Zuständigkeit (§ 25) -/

/-- Aufgaben der Träger nach § 25. -/
inductive Aufgabe where
  /-- Angelegenheiten des Kinderbetreuungsgeldes und der Beihilfe, Durchführung des Verfahrens (Abs 1, Abs 3 Satz 3). -/
  | durchfuehrungVerfahren
  /-- Finanzielle Abwicklung (Abs 3 Satz 1). -/
  | finanzielleAbwicklung
  /-- Koordinierung der Krankenversicherungsträger (Abs 3 Satz 1). -/
  | koordinierung
  /-- Verbindungsstelle nach der Verordnung (EG) Nr. 987/2009 (Abs 3 Satz 1). -/
  | verbindungsstelle
  /-- Auszahlung der Leistungen (Abs 3 Satz 2). -/
  | auszahlung
  deriving DecidableEq, Repr

/-- Zuständiger Träger. -/
inductive Traeger where
  /-- Der nach Abs 1 zuständige Krankenversicherungsträger (Nummer als Eingabe aus § 28). -/
  | krankenversicherungstraeger (nr : Nat)
  /-- Die Österreichische Gesundheitskasse als Kompetenzzentrum und Verbindungsstelle. -/
  | oesterreichischeGesundheitskasse
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 3: Zuständiger Träger je Aufgabe. Für die Durchführung des Verfahrens kommt der Träger aus § 28 (`none`, wenn nicht
    bekannt), für die übrigen Aufgaben die Österreichische Gesundheitskasse.
    @key p25/abs1
    @key p25/abs3/satz1
    @key p25/abs3/satz2
    @key p25/abs3/satz3 -/
def zustaendig (traegerNachParagraph28 : Option Nat) : Aufgabe → Option Traeger
  | .durchfuehrungVerfahren => traegerNachParagraph28.map Traeger.krankenversicherungstraeger
  | .finanzielleAbwicklung => some .oesterreichischeGesundheitskasse
  | .koordinierung => some .oesterreichischeGesundheitskasse
  | .verbindungsstelle => some .oesterreichischeGesundheitskasse
  | .auszahlung => some .oesterreichischeGesundheitskasse

/-- Befund: Beispiele zur Zuständigkeit. -/
theorem zustaendigkeit_beispiele :
    zustaendig (some 7) .durchfuehrungVerfahren = some (.krankenversicherungstraeger 7) ∧
    zustaendig none .durchfuehrungVerfahren = none ∧
    zustaendig (some 7) .finanzielleAbwicklung = some .oesterreichischeGesundheitskasse ∧
    zustaendig none .koordinierung = some .oesterreichischeGesundheitskasse ∧
    zustaendig (some 7) .verbindungsstelle = some .oesterreichischeGesundheitskasse ∧
    zustaendig (some 7) .auszahlung = some .oesterreichischeGesundheitskasse := by decide

/-! ## Verfahren (§§ 25a, 26) -/

/-- Welche Verfahrensregeln gelten? -/
inductive Verfahrensregeln where
  /-- Das KBGG bestimmt selbst etwas anderes. -/
  | kbgg
  /-- Die verfahrensrechtlichen Bestimmungen für Leistungssachen der Krankenversicherung (ASVG, GSVG, BSVG, B-KUVG). -/
  | krankenversicherungLeistungssachen
  deriving DecidableEq, Repr

/-- § 25a: Soweit das Gesetz nichts anderes bestimmt, gelten die verfahrensrechtlichen Bestimmungen für Leistungssachen in der
    Krankenversicherung.
    @key p25a/t1 -/
def verfahrensregeln (kbggBestimmtAnderes : Bool) : Verfahrensregeln :=
  if kbggBestimmtAnderes then .kbgg else .krankenversicherungLeistungssachen

/-- Befund: Beispiele zu § 25a. -/
theorem verfahrensregeln_beispiele :
    verfahrensregeln true = .kbgg ∧ verfahrensregeln false = .krankenversicherungLeistungssachen := by decide

/-- § 26 Abs 1 Satz 2: Auf Verlangen des Antragstellers oder seines Vertreters ist das Einlangen des Antrags zu bestätigen.
    @key p26/abs1/satz2 -/
def einlangenBestaetigungPflicht (verlangtVonAntragstellerOderVertreter : Bool) : Bool := verlangtVonAntragstellerOderVertreter

/-- Befund: Ohne Verlangen besteht keine Pflicht nach Satz 2 (ob eine Bestätigung trotzdem erteilt werden darf, sagt der Satz nicht). -/
theorem bestaetigung_nur_auf_verlangen :
    einlangenBestaetigungPflicht true = true ∧ einlangenBestaetigungPflicht false = false := by decide

/-- Wie ein Bezug nach Unterbrechung oder Ruhen weitergeht. -/
inductive Fortbezug where
  /-- Der Fortbezug ist durch Wiedermeldung geltend zu machen (§ 26 Abs 2 Satz 1). -/
  | wiedermeldung
  /-- Nach vorzeitiger Beendigung ist ein neuer Antrag zu stellen (§ 26 Abs 2 Satz 3). -/
  | neuerAntrag
  /-- § 26 Abs 2 sagt nichts (Ende nicht ungewiss, keine Unterbrechung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 26 Abs 2 Satz 1 und 3: Weg des Fortbezugs: nach vorzeitiger Beendigung (§ 4a Abs 2) ein neuer Antrag, eine bloße
    Wiedermeldung reicht nicht; sonst Wiedermeldung, wenn der Bezug unterbrochen ist oder ruht und das Ende ungewiss ist.
    @key p26/abs2/satz1
    @key p26/abs2/satz3 -/
def fortbezug (unterbrochenOderRuhend endeUngewiss vorzeitigBeendet : Bool) : Fortbezug :=
  if vorzeitigBeendet then .neuerAntrag
  else if unterbrochenOderRuhend && endeUngewiss then .wiedermeldung
  else .nichtGeregelt

/-- Befund: Beispiele zum Fortbezug. -/
theorem fortbezug_beispiele :
    fortbezug true true false = .wiedermeldung ∧ fortbezug true true true = .neuerAntrag ∧
    fortbezug false false true = .neuerAntrag ∧ fortbezug true false false = .nichtGeregelt ∧
    fortbezug false true false = .nichtGeregelt ∧ fortbezug false false false = .nichtGeregelt := by decide

/-- § 26 Abs 2 Satz 2: § 4 Abs 2 gilt auch für die Wiedermeldung: Ein Fortbezug ab dem Tag `fortbezugTag` bei Wiedermeldung am Tag
    `meldeTag` ist höchstens 182 Tage rückwirkend möglich.
    @key p26/abs2/satz2 -/
def wiedermeldungRueckwirkungMoeglich (meldeTag fortbezugTag : Nat) : Bool := bezugsbeginnMoeglich meldeTag fortbezugTag

/-- Befund: Wie beim Antrag; 182 Tage rückwirkend gehen, 183 nicht. -/
theorem wiedermeldung_wie_antrag :
    wiedermeldungRueckwirkungMoeglich 282 100 = true ∧ wiedermeldungRueckwirkungMoeglich 283 100 = false ∧
    wiedermeldungRueckwirkungMoeglich 100 100 = true := by decide

end AustrianLawLean.KBGG.ZustaendigkeitVerfahren
