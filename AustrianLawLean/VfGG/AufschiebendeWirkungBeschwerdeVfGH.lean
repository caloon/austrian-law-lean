import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH
import AustrianLawLean.VfGG.WahlanfechtungVfGH

/-!
# Aufschiebende Wirkung der Beschwerde nach Art 144 B-VG (§ 85 VfGG)

@@EIN
Das Modul erfasst die aufschiebende Wirkung: Die Beschwerde hat sie nicht (Abs 1); sie ist auf Antrag zuzuerkennen, wenn nicht zwingende öffentliche Interessen entgegenstehen und mit dem Vollzug für den Beschwerdeführer ein unverhältnismäßiger Nachteil
verbunden wäre (Abs 2 Satz 1), die Begründung nur, wenn Interessen anderer Parteien berührt werden (Satz 2), die Neuentscheidung bei wesentlicher Änderung (Satz 3), die Zustellung und die Wirkung der Zuerkennung (Abs 3) und die Zuständigkeit des Präsidenten,
wenn der Gerichtshof nicht versammelt ist (Abs 4). Die Wahlanfechtung verweist in § 67 Abs 3 VfGG auf Teile dieser Regel (`AustrianLawLean.VfGG.WahlanfechtungVfGH`); die Voraussetzungen von Abs 2 Satz 1 stimmen mit dem dortigen `aufschiebendeWirkungZuzuerkennen` überein (`zuerkennung_wie_wahlanfechtung`). Die Bausteine stammen aus `AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH`.
@@EIN@@

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 85 (`NOR40153308`).



Zitate:
* **§ 85 VfGG:**
  * § 85 Abs 1: „Die Beschwerde hat keine aufschiebende Wirkung.“
  * § 85 Abs 2 Satz 1: „Der Verfassungsgerichtshof hat der Beschwerde auf Antrag des Beschwerdeführers die aufschiebende Wirkung mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien mit dem Vollzug des angefochtenen Erkenntnisses oder mit der Ausübung der durch das angefochtene Erkenntnis eingeräumten Berechtigung für den Beschwerdeführer ein unverhältnismäßiger Nachteil verbunden wäre.“
  * § 85 Abs 2 Satz 2: „Die Zuerkennung der aufschiebenden Wirkung bedarf nur dann einer Begründung, wenn durch sie Interessen anderer Parteien berührt werden.“
  * § 85 Abs 2 Satz 3: „Wenn sich die Voraussetzungen, die für die Entscheidung über die aufschiebende Wirkung der Beschwerde maßgebend waren, wesentlich geändert haben, ist von Amts wegen oder auf Antrag einer Partei neu zu entscheiden.“
  * § 85 Abs 3 Satz 1: „Beschlüsse gemäß Abs. 2 sind den Parteien zuzustellen.“
  * § 85 Abs 3 Satz 2: „Wird die aufschiebende Wirkung zuerkannt, ist der Vollzug des angefochtenen Erkenntnisses aufzuschieben und sind die hiezu erforderlichen Anordnungen zu treffen; der durch das angefochtene Erkenntnis Berechtigte darf diese Berechtigung nicht ausüben.“
  * § 85 Abs 4: „Wenn der Verfassungsgerichtshof nicht versammelt ist, so sind Beschlüsse gemäß Abs. 2 auf Antrag des Referenten vom Präsidenten zu fassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, mit Text, erste zehn Treffer): § 85 VfGG ein Treffer. VwGH und VfGH: nicht abgefragt.

* **RRI0000040** (`ECLI:AT:LG00469:2010:RRI0000040`, 6R19/10a, Datum 2. 2. 2010 aus dem Zwischenspeicher; die Herkunft von einem Landesgericht übernimmt das Modell aus der Kennung, ohne sie geprüft zu haben): »Wegen Anrufung des Verfassungsgerichtshofes ist eine Exekution aufzuschieben, wenn der Verfassungsgerichtshof einer Individualbeschwerde aufschiebende Wirkung zuerkannt hat, oder sie kann aufgeschoben werden, wenn im Falle eines bejahenden Kompetenxkonfliktes (im Sinne des § 42 Abs 1 VfGG) das (bei Gericht und Verwaltungsbehörde) anhängige Verfahren bis zur Entscheidung des Verfassungsgerichtshofes unterbrochen wird.«
  Eingeordnet: Der Rechtssatz betrifft die Wirkung einer zuerkannten aufschiebenden Wirkung auf eine Exekution (Exekutionsrecht, nicht das Verfahren vor dem Verfassungsgerichtshof). Er geht über den Wortlaut von § 85 Abs 3 Satz 2 hinaus, der den Vollzug des angefochtenen Erkenntnisses betrifft, und nennt eine Individualbeschwerde;
  ob § 85 zur Zeit der Entscheidung (2010) gleich lautete, wurde nicht geprüft. Das Modell führt die Exekution nicht (`Wirkung` betrifft nur den Vollzug des Erkenntnisses und die Berechtigung).

## Spannungen

**Wortlautfragen:**

* § 85 Abs 2 Satz 1: „zwingende öffentliche Interessen“ und „unverhältnismäßiger Nachteil“ nach „Abwägung“ sind Wertungen (Eingaben mit der Voreinstellung offen), die Abwägung selbst ist nicht modelliert.
* § 85 Abs 2 Satz 1 sagt „hat … zuzuerkennen“, wenn die Voraussetzungen vorliegen; für den Fall, dass sie fehlen, sagt der Satz nichts (`Zuerkennung.nichtGeregelt`), nicht: Zuerkennung unzulässig.
* § 85 Abs 2 Satz 2 („bedarf nur dann einer Begründung“) bezieht sich auf die Zuerkennung; für die Abweisung des Antrags sagt der Satz nichts (`Begruendung.nichtGeregelt`).
* § 85 Abs 2 Satz 3 nennt „wesentlich geändert“ als Voraussetzung der Neuentscheidung; ob auch ohne Änderung neu entschieden werden darf, sagt der Satz nicht.

## Befunde

* **Regel und Ausnahme (`wirkung`):** keine aufschiebende Wirkung, außer sie wird zuerkannt; dann ist der Vollzug aufzuschieben und der Berechtigte darf seine Berechtigung nicht ausüben.
* **Zuerkennung (`zuerkennung`):** nur auf Antrag; Pflicht, wenn keine zwingenden öffentlichen Interessen entgegenstehen und der Nachteil unverhältnismäßig ist. Steht ein zwingendes Interesse fest, ist die Pflicht ausgeschlossen, auch wenn der Nachteil offen ist.
* **Begründung (`begruendung`):** nur bei Berührung von Interessen anderer Parteien.
* **Zuständigkeit (`beschlussorgan`):** Ist der Gerichtshof nicht versammelt, beschließt der Präsident auf Antrag des Referenten.

**Annahmen:**

* Die Wertungen liefert der Aufrufer; die Antragstellung ist eine Tatsache.
* **Gleichlauf mit § 67 Abs 3:** Die Bedingung (kein zwingendes öffentliches Interesse, unverhältnismäßiger Nachteil) ist dieselbe wie in `AustrianLawLean.VfGG.WahlanfechtungVfGH` (sinngemäße Anwendung); in den Fällen mit Antrag sind die Ausgänge gleich (Pflicht/`ja`, nicht/`nein`, `offen`). Ohne Antrag gehen sie auseinander: Die Wahlanfechtung führt „nicht zuzuerkennen“ (`nein`) als Wertung, § 85 Abs 2 Satz 1 sagt dazu nichts (`Zuerkennung.nichtGeregelt`): Hier gibt der Text für die Beschwerde keine Pflicht, regelt den Fall aber nicht ausdrücklich. Die beiden Ergebnistypen unterscheiden sich deshalb gewollt.

## Mutationstest

`tools/mutiere.py`: 28 Mutanten, 23 gültig, 22 getötet, 1 überlebt, 5 ungültig. Sätze ohne brechenden Mutanten: keine. Der Überlebende tauscht die Argumente von `Wertung.und` in `zuerkennung` (kommutativ, gleichwertig). Die Voreinstellung `offen` der beiden Wertungen bindet `voreinstellung_offen`;
den Gleichlauf mit § 67 Abs 3 bindet `zuerkennung_wie_wahlanfechtung`.

## Nicht modelliert

* keine: alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 85 VfGG (aufschiebende Wirkung der Beschwerde: Zuerkennung auf Antrag nach Wertungen, Begründung, Neuentscheidung, Wirkung, Präsident bei nicht versammeltem Gerichtshof), RRI0000040 | `zuerkennung_beispiele`, `ohne_antrag_keine_pflicht`, `zwingendes_interesse_schliesst_aus`, `begruendung_beispiele`

namespace AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH (Regelung)

/-- Die Wirkung der Beschwerde auf den Vollzug. -/
inductive Wirkung where
  /-- Keine aufschiebende Wirkung (Abs 1). -/
  | keineAufschiebendeWirkung
  /-- Der Vollzug des angefochtenen Erkenntnisses ist aufzuschieben, der Berechtigte darf die Berechtigung nicht ausüben (Abs 3 Satz 2). -/
  | vollzugAufgeschobenBerechtigungGesperrt
  deriving DecidableEq, Repr

/-- **§ 85 Abs 1 und Abs 3 Satz 2:** Die Beschwerde hat keine aufschiebende Wirkung; wird sie zuerkannt, ist der Vollzug des angefochtenen Erkenntnisses aufzuschieben, sind die erforderlichen Anordnungen zu treffen, und der durch das Erkenntnis Berechtigte darf die Berechtigung nicht ausüben.
@key p85/abs1
@key p85/abs3/satz2 -/
def wirkung (zuerkannt : Bool) : Wirkung :=
  if zuerkannt then .vollzugAufgeschobenBerechtigungGesperrt else .keineAufschiebendeWirkung

/-- Ob der Verfassungsgerichtshof die aufschiebende Wirkung zuerkennen muss. -/
inductive Zuerkennung where
  /-- Er hat sie zuzuerkennen. -/
  | pflicht
  /-- Die Pflicht des Satzes besteht nicht; was sonst gilt, sagt er nicht. -/
  | nichtGeregelt
  /-- Es hängt von offenen Wertungen ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 85 Abs 2 Satz 1:** Der Verfassungsgerichtshof hat der Beschwerde auf Antrag des Beschwerdeführers die aufschiebende Wirkung mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der berührten öffentlichen Interessen und der Interessen anderer Parteien
mit dem Vollzug für den Beschwerdeführer ein unverhältnismäßiger Nachteil verbunden wäre. Ohne Antrag besteht die Pflicht nicht; ein feststehendes Gegeninteresse oder ein feststehend fehlender Nachteil schließen sie aus, auch wenn die andere Wertung offen ist.
@key p85/abs2/satz1 -/
def zuerkennung (antrag : Bool) (zwingendeInteressen unverhaeltnismaessigerNachteil : Wertung := .offen) : Zuerkennung :=
  if !antrag then .nichtGeregelt
  else
    match Wertung.und (Wertung.nicht zwingendeInteressen) unverhaeltnismaessigerNachteil with
    | .ja => .pflicht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Ob die Entscheidung zu begründen ist. -/
inductive Begruendung where
  /-- Begründung erforderlich. -/
  | erforderlich
  /-- Keine Begründung nötig. -/
  | entbehrlich
  /-- Der Satz sagt dazu nichts (keine Zuerkennung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 85 Abs 2 Satz 2:** Die Zuerkennung der aufschiebenden Wirkung bedarf nur dann einer Begründung, wenn durch sie Interessen anderer Parteien berührt werden.
@key p85/abs2/satz2 -/
def begruendung (zuerkannt beruehrtInteressenAndererParteien : Bool) : Begruendung :=
  if !zuerkannt then .nichtGeregelt
  else if beruehrtInteressenAndererParteien then .erforderlich else .entbehrlich

/-- **§ 85 Abs 2 Satz 3:** Haben sich die Voraussetzungen, die für die Entscheidung über die aufschiebende Wirkung maßgebend waren, wesentlich geändert, ist von Amts wegen oder auf Antrag einer Partei neu zu entscheiden.
@key p85/abs2/satz3 -/
def neuentscheidung (wesentlichGeaendert : Bool) : Regelung :=
  if wesentlichGeaendert then .besteht else .nichtGeregelt

/-- **§ 85 Abs 3 Satz 1:** Beschlüsse gemäß Abs 2 sind den Parteien zuzustellen.
@key p85/abs3/satz1 -/
def zustellungAnParteien (beschlussNachAbs2 : Bool) : Regelung :=
  if beschlussNachAbs2 then .besteht else .nichtGeregelt

/-- Wer beschließt. -/
inductive Beschlussorgan where
  /-- Der Präsident auf Antrag des Referenten (Gerichtshof nicht versammelt). -/
  | praesidentAufAntragReferent
  /-- Der Satz sagt dazu nichts (Gerichtshof versammelt). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 85 Abs 4:** Wenn der Verfassungsgerichtshof nicht versammelt ist, sind Beschlüsse gemäß Abs 2 auf Antrag des Referenten vom Präsidenten zu fassen.
@key p85/abs4 -/
def beschlussorgan (gerichtshofVersammelt : Bool) : Beschlussorgan :=
  if gerichtshofVersammelt then .nichtGeregelt else .praesidentAufAntragReferent

/-! ## Sätze -/

/-- **Wirkung:** ohne Zuerkennung keine, mit Zuerkennung Aufschub und Sperre. -/
theorem wirkung_beispiele :
    wirkung false = .keineAufschiebendeWirkung ∧ wirkung true = .vollzugAufgeschobenBerechtigungGesperrt := by decide

/-- **Zuerkennung** (alle Kombinationen der Wertungen bei gestelltem Antrag): Pflicht nur bei fehlendem zwingenden Interesse und unverhältnismäßigem Nachteil; ein feststehendes Gegeninteresse oder fehlender Nachteil schließt sie aus; sonst offen. -/
theorem zuerkennung_beispiele :
    zuerkennung true .nein .ja = .pflicht ∧ zuerkennung true .ja .ja = .nichtGeregelt ∧ zuerkennung true .nein .nein = .nichtGeregelt ∧
    zuerkennung true .ja .nein = .nichtGeregelt ∧ zuerkennung true .offen .ja = .offen ∧ zuerkennung true .nein .offen = .offen ∧
    zuerkennung true .offen .offen = .offen ∧ zuerkennung true .ja .offen = .nichtGeregelt ∧ zuerkennung true .offen .nein = .nichtGeregelt ∧
    zuerkennung false .nein .ja = .nichtGeregelt ∧ zuerkennung false .offen .offen = .nichtGeregelt := by decide

/-- Die Voreinstellung der beiden Wertungen ist `offen`: Wer sie nicht angibt, erhält bei gestelltem Antrag `offen`, nie eine Pflicht und nie ein feststehendes Nein. -/
theorem voreinstellung_offen : zuerkennung true = .offen := rfl

/-- **Gleichlauf mit § 67 Abs 3 Satz 1:** Bei gestelltem Antrag ist die Zuerkennung nach § 85 Abs 2 Satz 1 genau dann Pflicht, wenn die sinngemäße Anwendung in der Wahlanfechtung `ja` liefert, nicht geregelt genau dann bei `nein`, offen genau dann bei `offen`.
Die Wahlanfechtung gründet hier auf einen Bescheid (zweites Argument `true`). -/
theorem zuerkennung_wie_wahlanfechtung (z n : Wertung) :
    (zuerkennung true z n = .pflicht ↔ AustrianLawLean.VfGG.WahlanfechtungVfGH.aufschiebendeWirkungZuzuerkennen true true z n = .ja) ∧
    (zuerkennung true z n = .nichtGeregelt ↔ AustrianLawLean.VfGG.WahlanfechtungVfGH.aufschiebendeWirkungZuzuerkennen true true z n = .nein) ∧
    (zuerkennung true z n = .offen ↔ AustrianLawLean.VfGG.WahlanfechtungVfGH.aufschiebendeWirkungZuzuerkennen true true z n = .offen) := by
  cases z <;> cases n <;> decide

/-- Ohne Antrag besteht die Pflicht zur Zuerkennung nie, gleich welche Wertungen vorliegen. -/
theorem ohne_antrag_keine_pflicht (z n : Wertung) : zuerkennung false z n = .nichtGeregelt := by
  cases z <;> cases n <;> rfl

/-- Feststehendes schlägt offen: Ein feststehendes zwingendes Interesse schließt die Zuerkennung aus, auch bei offenem Nachteil. -/
theorem zwingendes_interesse_schliesst_aus (n : Wertung) : zuerkennung true .ja n = .nichtGeregelt := by
  cases n <;> rfl

/-- **Begründung:** nur bei Zuerkennung, und nur bei Berührung anderer Parteien erforderlich. -/
theorem begruendung_beispiele :
    begruendung true true = .erforderlich ∧ begruendung true false = .entbehrlich ∧
    begruendung false true = .nichtGeregelt ∧ begruendung false false = .nichtGeregelt := by decide

/-- **Neuentscheidung, Zustellung, Beschlussorgan:** alle Fälle. -/
theorem uebrige_beispiele :
    neuentscheidung true = .besteht ∧ neuentscheidung false = .nichtGeregelt ∧
    zustellungAnParteien true = .besteht ∧ zustellungAnParteien false = .nichtGeregelt ∧
    beschlussorgan false = .praesidentAufAntragReferent ∧ beschlussorgan true = .nichtGeregelt := by decide

end AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH
