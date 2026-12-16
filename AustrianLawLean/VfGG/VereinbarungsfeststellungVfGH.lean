import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.VfGG.GrundbausteineVfGH
import AustrianLawLean.VfGG.KompetenzfeststellungVfGH

/-!
# Feststellung des Vorliegens und der Erfüllung von Vereinbarungen nach Art 15a B-VG (§§ 56a, 56b VfGG, Art 138a B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 56a (`NOR40147843`), § 56b (`NOR40147844`).

Das Modul erfasst die Verfahrensvorschriften des Abschnitts D des VfGG: den Inhalt des Antrags nach Art 138a Abs 1 B-VG (§ 56a: Feststellung,
dass eine Vereinbarung zwischen dem Bund und einem oder mehreren Ländern oder der Länder untereinander vorliegt oder nicht vorliegt oder dass
eine Verpflichtung daraus erfüllt oder nicht erfüllt worden ist; Begründung im Einzelnen) und das Verfahren (§ 56b: öffentliche mündliche
Verhandlung, Ladung der beteiligten Regierungen, Vertretung des Bundes und der Länder, schriftliche Äußerung spätestens eine Woche vor der
Verhandlung). Wer den Antrag stellen darf, regelt Art 138a B-VG und steht in `BVG.VfGHZustaendigkeit` (`feststellung138a`).
Die Regierungen, ihre Ladung und die Rückwärtsfrist für Äußerungen kommen aus `VfGG.KompetenzfeststellungVfGH` und
`VfGG.GrundbausteineVfGH`.

Zitate:
* **§ 56a VfGG:**
  * § 56a Abs 1 Satz 1: „Der Antrag im Sinne des Art. 138a Abs. 1 B-VG hat die Feststellung zu begehren, dass“
  * § 56a Abs 1 Z 1: „eine Vereinbarung zwischen dem Bund und einem oder mehreren Ländern vorliegt oder nicht vorliegt oder“
  * § 56a Abs 1 Z 2: „eine aus einer Vereinbarung zwischen dem Bund und einem oder mehreren Ländern folgende Verpflichtung erfüllt oder nicht erfüllt worden ist.“
  * § 56a Abs 2: „Der Abs. 1 gilt für Vereinbarungen der Länder untereinander sinngemäß.“
  * § 56a Abs 3: „Der Antrag ist im Einzelnen zu begründen.“
* **§ 56b VfGG:**
  * § 56b Abs 1 Satz 1: „Der Präsident ordnet ohne Verzug die öffentliche mündliche Verhandlung an.“
  * § 56b Abs 1 Satz 2: „Zu dieser sind die an der Vereinbarung beteiligten Regierungen zu laden.“
  * § 56b Abs 1 Satz 3: „Der Bundesregierung obliegt die Vertretung des Bundes, der jeweiligen Landesregierung die Vertretung des Landes.“
  * § 56b Abs 2 Satz 1: „Zugleich mit der Anberaumung der Verhandlung werden die an der Sache beteiligten Regierungen aufgefordert, eine schriftliche Äußerung dem Verfassungsgerichtshof so rechtzeitig vorzulegen, dass sie spätestens eine Woche vor der Verhandlung dem Gerichtshof vorliegt.“
  * § 56b Abs 2 Satz 2: „Der Verfassungsgerichtshof kann auch die anderen an der Vereinbarung beteiligten Regierungen zur Abgabe von Äußerungen auffordern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 56a und § 56b je 0 Treffer. „0 Treffer“
heißt nur, dass unter „VfGG §56a“ und „VfGG §56b“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders
zitiert, ist damit nicht geprüft. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen:**
* **§ 56a Abs 2, „sinngemäß“:** Für Vereinbarungen der Länder untereinander gilt Abs 1 sinngemäß. Das Modell übernimmt beide Begehren (Vorliegen
  und Erfüllung) unverändert und unterscheidet nur die Beteiligten (`beteiligtePassen`); worin die Abweichung bei „sinngemäß“ sonst liegen
  könnte (etwa bei den Beteiligten der Verhandlung), sagt der Text nicht.
* **§ 56b Abs 2 Satz 2, „die anderen an der Vereinbarung beteiligten Regierungen“:** Der Satz setzt sie von den „an der Sache beteiligten“ Regierungen
  des Satzes 1 ab. Welche Regierungen an der Sache, aber nicht an der Vereinbarung beteiligt sind, sagt der Text nicht; das Modell nimmt als Eingabe,
  ob eine Regierung an der Vereinbarung beteiligt ist.

## Befunde

* **Beide Richtungen des Begehrens** (`gegenteil_involution`): Vorliegen oder Nichtvorliegen, Erfüllung oder Nichterfüllung sind je zwei Seiten
  derselben Frage; ein Antrag kann beide Richtungen begehren (§ 56a Abs 1 Z 1 und Z 2).
* **Vertretung** (`vertreter_bund`, `vertreter_land`): Der Bund wird von der Bundesregierung, ein Land von seiner Landesregierung vertreten.

**Annahmen:**
* „Ohne Verzug“ und „im Einzelnen“ begründet sind Wertungen; sie stehen als Eingaben mit `offen` als offenem Ausgang.
* Als beteiligt gelten die Regierungen, die die Eingabe `beteiligte` nennt; wer beteiligt ist, folgt aus der Vereinbarung selbst, nicht aus dem VfGG.

## Mutationstest

`tools/mutiere.py`: 35 Mutanten, 35 gültig, 35 getötet, 0 überlebt. Ohne gültigen Mutanten sind `ladungVollstaendig` und `vertreter`; Handmutanten (`any` statt `all`; `.land .tirol` statt `.land l`) brechen `ladungVollstaendig_beispiele` bzw. `vertreter_land` (Lean-Fehler beim Übersetzen). `vertreter_bund` und `vertreter_land` bricht kein Mutant des Werkzeugs; sie halten die Zuordnung für alle Länder fest.

## Nicht modelliert

* Die Zuständigkeit und die Antragsberechtigung nach Art 138a B-VG: `BVG.VfGHZustaendigkeit`.
* Die Entscheidung über das Vorliegen oder die Erfüllung der Vereinbarung selbst (Sache des Erkenntnisses; § 56a regelt nur den Antrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56a, 56b VfGG (Antrag auf Feststellung des Vorliegens und der Erfüllung von Vereinbarungen nach Art 138a B-VG, Beteiligte, Begründung, Verhandlung, Ladung, Vertretung, Äußerung eine Woche vorher) | `gegenteil_involution`, `beteiligte_grenzen`, `begruendung_beispiele`, `vertreter_land`, `aeusserungRechtzeitig_grenzen`

namespace AustrianLawLean.VfGG.VereinbarungsfeststellungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.GrundbausteineVfGH
open AustrianLawLean.VfGG.KompetenzfeststellungVfGH (Regierung)

/-! ## § 56a: Antrag -/

/-- Die Art der Vereinbarung: zwischen dem Bund und einem oder mehreren Ländern (Abs 1) oder der Länder untereinander (Abs 2). -/
inductive Vereinbarungsart where
  /-- Vereinbarung zwischen dem Bund und einem oder mehreren Ländern. -/
  | bundLand
  /-- Vereinbarung der Länder untereinander. -/
  | laenderUntereinander
  deriving DecidableEq, Repr

/-- Was festgestellt werden soll (Abs 1 Z 1 und Z 2). -/
inductive Feststellung where
  /-- Eine Vereinbarung liegt vor (Z 1). -/
  | vereinbarungLiegtVor
  /-- Eine Vereinbarung liegt nicht vor (Z 1). -/
  | vereinbarungLiegtNichtVor
  /-- Eine aus der Vereinbarung folgende Verpflichtung ist erfüllt worden (Z 2). -/
  | verpflichtungErfuellt
  /-- Eine aus der Vereinbarung folgende Verpflichtung ist nicht erfüllt worden (Z 2). -/
  | verpflichtungNichtErfuellt
  deriving DecidableEq, Repr

/-- Worauf sich die Feststellung bezieht: das Vorliegen oder die Erfüllung. -/
inductive Gegenstand where
  /-- Das Vorliegen der Vereinbarung (Z 1). -/
  | vorliegen
  /-- Die Erfüllung einer Verpflichtung (Z 2). -/
  | erfuellung
  deriving DecidableEq, Repr

/-- Der Gegenstand der Feststellung.
    @key p56a/abs1/satz1, p56a/abs1/z1, p56a/abs1/z2 -/
def Feststellung.gegenstand : Feststellung → Gegenstand
  | .vereinbarungLiegtVor => .vorliegen
  | .vereinbarungLiegtNichtVor => .vorliegen
  | .verpflichtungErfuellt => .erfuellung
  | .verpflichtungNichtErfuellt => .erfuellung

/-- Die entgegengesetzte Feststellung: Vorliegen gegen Nichtvorliegen, Erfüllung gegen Nichterfüllung. -/
def Feststellung.gegenteil : Feststellung → Feststellung
  | .vereinbarungLiegtVor => .vereinbarungLiegtNichtVor
  | .vereinbarungLiegtNichtVor => .vereinbarungLiegtVor
  | .verpflichtungErfuellt => .verpflichtungNichtErfuellt
  | .verpflichtungNichtErfuellt => .verpflichtungErfuellt

/-- Das Gegenteil des Gegenteils ist die Feststellung selbst, und das Gegenteil bleibt beim Gegenstand. -/
theorem gegenteil_involution (f : Feststellung) : f.gegenteil.gegenteil = f ∧ f.gegenteil.gegenstand = f.gegenstand := by
  cases f <;> decide

/-- Alle vier Feststellungen mit ihrem Gegenstand und ihrem Gegenteil. -/
theorem feststellung_beispiele :
    Feststellung.vereinbarungLiegtVor.gegenstand = .vorliegen ∧ Feststellung.vereinbarungLiegtNichtVor.gegenstand = .vorliegen ∧
    Feststellung.verpflichtungErfuellt.gegenstand = .erfuellung ∧ Feststellung.verpflichtungNichtErfuellt.gegenstand = .erfuellung ∧
    Feststellung.vereinbarungLiegtVor.gegenteil = .vereinbarungLiegtNichtVor ∧
    Feststellung.verpflichtungErfuellt.gegenteil = .verpflichtungNichtErfuellt := by
  decide

/-- Passen die Beteiligten zur Art der Vereinbarung? Eine Vereinbarung zwischen dem Bund und einem oder mehreren Ländern hat den Bund und
    mindestens ein Land zu Beteiligten (Abs 1 Z 1), eine Vereinbarung der Länder untereinander keinen Bund und mindestens zwei Länder
    (Abs 2, „untereinander“; die Mindestzahl zwei folgt aus dem Wort).
    @key p56a/abs2 -/
def beteiligtePassen (art : Vereinbarungsart) (bundBeteiligt : Bool) (anzahlLaender : Nat) : Bool :=
  match art with
  | .bundLand => bundBeteiligt && decide (1 ≤ anzahlLaender)
  | .laenderUntereinander => !bundBeteiligt && decide (2 ≤ anzahlLaender)

/-- Grenzfälle beidseitig: Bund mit einem Land ja, Bund ohne Land nein; zwei Länder untereinander ja, ein Land nein; mit Bund keine
    Vereinbarung der Länder untereinander. -/
theorem beteiligte_grenzen :
    beteiligtePassen .bundLand true 1 = true ∧ beteiligtePassen .bundLand true 0 = false ∧
    beteiligtePassen .bundLand false 3 = false ∧ beteiligtePassen .laenderUntereinander false 2 = true ∧
    beteiligtePassen .laenderUntereinander false 1 = false ∧ beteiligtePassen .laenderUntereinander true 2 = false := by
  decide

/-- Pflichtbestandteile des Antrags: das Begehren (Abs 1) und die Begründung im Einzelnen (Abs 3). -/
inductive Antragsteil where
  /-- Das Begehren einer der Feststellungen nach Abs 1. -/
  | begehren
  /-- Die Begründung im Einzelnen. -/
  | begruendung
  deriving DecidableEq, Repr

/-- Was der Antrag nach Art 138a Abs 1 B-VG enthalten muss.
    @key p56a/abs3 -/
def verlangt : List Antragsteil := [.begehren, .begruendung]

/-- Fehlt die Begründung, fehlt genau sie; fehlt das Begehren, fehlt genau es. -/
theorem antrag_maengel :
    fehlend verlangt [.begehren] = [Antragsteil.begruendung] ∧ fehlend verlangt [.begruendung] = [Antragsteil.begehren] ∧
    fehlend verlangt [.begehren, .begruendung] = [] := by
  decide

/-- Ist die Begründung „im Einzelnen“ gegeben? Ob sie ausreicht, ist eine Wertung; fehlt die Begründung ganz, ist der Antrag nach Abs 3
    mangelhaft (`nein`, feststehend vor der Wertung).
    @key p56a/abs3 -/
def begruendungImEinzelnen (vorhanden : Bool) (ausreichend : Wertung) : Wertung :=
  if vorhanden then ausreichend else .nein

/-- Beide Seiten: ohne Begründung `nein`, mit Begründung entscheidet die Wertung. -/
theorem begruendung_beispiele :
    begruendungImEinzelnen false .ja = .nein ∧ begruendungImEinzelnen true .ja = .ja ∧
    begruendungImEinzelnen true .nein = .nein ∧ begruendungImEinzelnen true .offen = .offen := by
  decide

/-! ## § 56b: Verfahren -/

/-- § 56b Abs 1 Satz 1: Der Präsident ordnet ohne Verzug die öffentliche mündliche Verhandlung an. Angeordnet durch den Präsidenten und
    als öffentliche mündliche Verhandlung: `ja`, wenn auch „ohne Verzug“ erfüllt ist; ist eines der beiden anderen Merkmale nicht
    gegeben, entspricht die Anordnung dem Satz nicht (`nein`, feststehend vor der offenen Unverzüglichkeit).
    @key p56b/abs1/satz1 -/
def verhandlungAngeordnet (durchPraesident oeffentlichMuendlich : Bool) (ohneVerzug : Wertung) : Wertung :=
  if durchPraesident && oeffentlichMuendlich then ohneVerzug else .nein

/-- Alle Zweige. -/
theorem verhandlungAngeordnet_beispiele :
    verhandlungAngeordnet true true .ja = .ja ∧ verhandlungAngeordnet true true .nein = .nein ∧
    verhandlungAngeordnet true true .offen = .offen ∧ verhandlungAngeordnet false true .ja = .nein ∧
    verhandlungAngeordnet true false .ja = .nein := by
  decide

/-- Zu der Verhandlung sind die an der Vereinbarung beteiligten Regierungen zu laden (Satz 2): Die Ladung ist vollständig, wenn jede beteiligte Regierung unter den
    geladenen ist; weitere Geladene schaden nicht.
    @key p56b/abs1/satz2 -/
def ladungVollstaendig (beteiligte geladen : List Regierung) : Bool := beteiligte.all (fun r => decide (r ∈ geladen))

/-- Fehlt eine beteiligte Regierung unter den Geladenen, ist die Ladung unvollständig; Zusätzliche schaden nicht; ohne Beteiligte ist sie vollständig. -/
theorem ladungVollstaendig_beispiele :
    ladungVollstaendig [.bund, .land .tirol] [.bund, .land .tirol] = true ∧ ladungVollstaendig [.bund, .land .tirol] [.bund] = false ∧
    ladungVollstaendig [.bund, .land .tirol] [.land .tirol] = false ∧ ladungVollstaendig [.bund] [.bund, .land .wien] = true ∧
    ladungVollstaendig [] [] = true := by
  decide

/-- Wer vertritt? Die Bundesregierung den Bund, die jeweilige Landesregierung das Land (Satz 3). -/
inductive Rechtstraeger where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land (l : Bundesland)
  deriving DecidableEq, Repr

/-- Die Vertretung: der Bund durch die Bundesregierung, ein Land durch seine Landesregierung.
    @key p56b/abs1/satz3 -/
def vertreter : Rechtstraeger → Regierung
  | .bund => .bund
  | .land l => .land l

/-- Der Bund wird von der Bundesregierung vertreten. -/
theorem vertreter_bund : vertreter .bund = Regierung.bund := rfl

/-- Ein Land wird von seiner eigenen Landesregierung vertreten, nicht von der eines anderen Landes. -/
theorem vertreter_land (l m : Bundesland) : vertreter (.land l) = Regierung.land m ↔ l = m := by
  simp [vertreter]

/-- § 56b Abs 2 Satz 1: Die Äußerung der beteiligten Regierungen muss spätestens eine Woche vor der Verhandlung vorliegen.
    @key p56b/abs2/satz1 -/
def aeusserungRechtzeitig (verhandlung vorgelegt : Tag) : Bool := aeusserungVorgelegt verhandlung vorgelegt

/-- Grenzfälle beidseitig: sieben Tage vorher ja, sechs Tage vorher nein. -/
theorem aeusserungRechtzeitig_grenzen :
    aeusserungRechtzeitig 500 493 = true ∧ aeusserungRechtzeitig 500 494 = false := by
  decide

/-- § 56b Abs 2 Satz 2: Der Gerichtshof kann auch die anderen an der Vereinbarung beteiligten Regierungen zur Äußerung auffordern.
    `ja`: Die Aufforderung ist zulässig (Ermessen), wenn die Regierung an der Vereinbarung beteiligt ist; sonst regelt der Satz den
    Fall nicht (`offen`).
    @key p56b/abs2/satz2 -/
def weitereAufforderungZulaessig (anVereinbarungBeteiligt : Bool) : Wertung :=
  if anVereinbarungBeteiligt then .ja else .offen

/-- Beide Seiten. -/
theorem weitereAufforderung_beispiele :
    weitereAufforderungZulaessig true = .ja ∧ weitereAufforderungZulaessig false = .offen := by
  decide

end AustrianLawLean.VfGG.VereinbarungsfeststellungVfGH
