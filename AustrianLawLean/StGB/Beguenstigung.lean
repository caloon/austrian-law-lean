import AustrianLawLean.Grundlagen.Wertung

/-!
# Begünstigung, Befreiung von Gefangenen und Verbotene Veröffentlichung (§§ 299 bis 301 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 299 (`NOR40173734`), § 300 (`NOR40173735`), § 301 (`NOR40173736`).

Das Modul prüft die drei Delikte gegen die Rechtspflege mit ihren Ausnahmen: Begünstigung (§ 299: Freiheitsstrafe bis zu zwei Jahren, mit den Straflosigkeitsgründen der Abs 2 bis 4), Befreiung von Gefangenen (§ 300: ebenso, Abs 2 für den Gefangenen) und Verbotene Veröffentlichung (§ 301: bis zu sechs Monaten oder 360 Tagessätzen, bei Überwachungsergebnissen bis zu einem Jahr oder 720 Tagessätzen). Das Ergebnis trennt Tatbestand nicht erfüllt, nach anderer Norm, nicht zu bestrafen (mit Grund) und strafbar mit Rahmen; fehlt eine Eingabe, ist das Ergebnis `offen`.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 299 Abs 1 StGB:** „Wer einen anderen, der eine mit Strafe bedrohte Handlung begangen hat, der Verfolgung oder der Vollstreckung der Strafe oder vorbeugenden Maßnahme absichtlich ganz oder zum Teil entzieht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 299 Abs 2 StGB:** „Wer einen anderen dazu verleitet, ihn zu begünstigen, ist nach Abs. 1 nicht zu bestrafen.“
* **§ 299 Abs 3 StGB:** „Nach Abs. 1 ist ferner nicht zu bestrafen, wer die Tat in der Absicht begeht, einen Angehörigen zu begünstigen oder zu verhindern, daß er selbst wegen Beteiligung an der strafbaren Handlung, derentwegen der Begünstigte verfolgt wird oder eine Strafe oder vorbeugende Maßnahme an ihm vollstreckt werden soll, bestraft oder einer vorbeugenden Maßnahme unterworfen werde.“
* **§ 299 Abs 4 StGB:** „Wer eine der im Abs. 1 mit Strafe bedrohten Handlungen begeht, um von sich oder einem Angehörigen Schande oder die Gefahr strafrechtlicher Verfolgung oder eines unmittelbaren und bedeutenden vermögensrechtlichen Nachteils abzuwenden, ist nicht zu bestrafen, wenn die Folgen, die durch die Tat abgewendet werden sollten, auch unter Berücksichtigung der Gefährlichkeit des Begünstigten und der Schwere der Tat, die der Begünstigte begangen hat oder derentwegen er verurteilt worden ist, schwerer gewogen hätten als die nachteiligen Folgen, die aus der Tat entstanden sind oder hätten entstehen können.“
* **§ 300 Abs 1 StGB:** „Wer einen Gefangenen, der auf Grund einer Entscheidung oder Verfügung eines Gerichtes oder einer Verwaltungsbehörde festgehalten wird, befreit, zum Entweichen verleitet oder ihm dazu Hilfe leistet, ist, sofern der Täter nicht nach den §§ 196 oder 299 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 300 Abs 2 StGB:** „Ein Gefangener, der einen anderen dazu verleitet, ihn zu befreien oder beim Entweichen zu unterstützen, ist nach Abs. 1 nicht zu bestrafen.“
* **§ 301 Abs 1 StGB:** „Wer einem gesetzlichen Verbot zuwider eine Mitteilung über den Inhalt einer Verhandlung vor einem Gericht oder einer Verwaltungsbehörde, in der die Öffentlichkeit ausgeschlossen war, in einem Druckwerk, im Rundfunk oder sonst auf eine Weise veröffentlicht, daß die Mitteilung einer breiten Öffentlichkeit zugänglich wird, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 301 Abs 2 StGB:** „Ebenso ist zu bestrafen, wer auf eine im Abs. 1 bezeichnete Weise eine Mitteilung über die Beratung in einem Verfahren vor einem Gericht oder einer Verwaltungsbehörde, über eine solche Abstimmung oder deren Ergebnis veröffentlicht und wer die ihm in einem solchen Verfahren auf Grund einer gesetzlichen Bestimmung vom Gericht oder von der Verwaltungsbehörde auferlegte Pflicht zur Geheimhaltung verletzt.“
* **§ 301 Abs 3 StGB:** „Wer auf eine im Abs. 1 bezeichnete Weise eine Mitteilung über den Inhalt von Ergebnissen aus einer Auskunft über Vorratsdaten oder Daten einer Nachrichtenübermittlung oder einer Überwachung von Nachrichten oder aus einer optischen oder akustischen Überwachung von Personen unter Verwendung technischer Mittel (§ 134 Z 5 StPO) veröffentlicht, ist, wenn diese Ergebnisse nicht zuvor zum Akt genommen wurden (§ 145 Abs. 2 StPO), mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 299 (39 Treffer, mehr als zehn, die übrigen nicht gelesen), § 300 (1 Treffer), § 301 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 299, OGH **RS0096100** (`ECLI:AT:OGH0002:1978:RS0096100`): »"Entziehen" umfaßt nicht nur das "Verbergen" im engeren Sinn, sondern jede Handlung, die dem Ziele dient, den Vortäter der Strafverfolgung oder Strafvollstreckung zu entziehen (hier: Fluchthilfe ins Ausland).« Wertung `Beguenstigung.entzieht`.
* § 299, OGH **RS0096089** (`ECLI:AT:OGH0002:1995:RS0096089`): »dabei genügt es, daß die Verfolgung (oder Vollstreckung) zumindest erschwert wird, wobei auch eine bloß vorübergehende Entziehung ausreicht.« Ebenfalls `Beguenstigung.entzieht`.
* § 299, OGH **RS0096072** (`ECLI:AT:OGH0002:1975:RS0096072`): »Die bloße Verweigerung der Auskunftserteilung erfüllt nicht den Tatbestand der Begünstigung nach dem § 299 StGB.« Ein Beispiel für `entzieht = nein`.
* § 299, OGH **RS0117599** (`ECLI:AT:OGH0002:2003:RS0117599`): »Der Tatbestand nach § 299 Abs 1 StGB liegt nur dann vor, wenn der Begünstigte die ihm angelastete Tat auch tatsächlich begangen hat.« Wertung `Beguenstigung.vortat`.
* § 299, OGH **RS0120218** (`ECLI:AT:OGH0002:2005:RS0120218`): »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« Ebenfalls `Beguenstigung.vortat`.
* § 299, OGH **RS0095968** (`ECLI:AT:OGH0002:1978:RS0095968`): »§ 299 Abs 3 StGB verlangt nicht Handeln ausschließlich zur Selbstbegünstigung, es genügt, wenn der Täter auch nur zum Teil sich selbst (mitbegünstigen) begünstigen wollte.« Einordnung zu Abs 3 (zweite Alternative): Wertung `Beguenstigung.eigeneBeteiligungAbwenden` ist auch bei Mischmotiv `ja`.
* § 299, OGH **RS0096144** (`ECLI:AT:OGH0002:1983:RS0096144`): »Die Voraussetzungen für die Anwendung dieses Strafausschließungsgrundes liegen ausschließlich auf der subjekten Tatseite; der Täter wird auch straflos, wenn er an der strafbaren Handlung des Begünstigten gar nicht beteiligt gewesen ist«. Das ist die Begründung, warum Abs 3 zweite Alternative nur an der Absicht hängt (kein Beteiligungsfeld).
* § 300, OGH **RS0096137** (`ECLI:AT:OGH0002:1978:RS0096137`): Der Strafausschließungsgrund des § 299 Abs 2 gelte nur, wenn der Täter des Vordelikts einen anderen zur Begünstigung verleitet; unternehme er »selbst eine Handlung zu seiner Begünstigung, so kommt ihm der allgemeine, seit jeher anerkannte, nunmehr sinngemäß in den §§ 299 Abs 2 und 300 Abs 2 StGB verankerte Rechtsgrundsätze der Straffreiheit der Selbstbegünstigung zustatten«. Das Modell bildet nur das Verleiten (`Rolle299.verleitetAnderen`) ab; die allgemeine Straffreiheit der Selbstbegünstigung ist dort nicht als eigener Fall geführt.
* § 301, OGH **RS0123351** (`ECLI:AT:OGH0002:2008:RS0123351`): Die Verlesung eines Protokolls in einer öffentlichen Hauptverhandlung bewirke nicht die Zugänglichkeit für eine breite Öffentlichkeit und schließe »die spätere Verwirklichung des Vergehens nach § 301 Abs 1 StGB durch Veröffentlichung eines Faksimiles des geschützten Protokolls im Internet nicht aus.« Wertung `Tat301.breiteOeffentlichkeit` ist nach dem Wortlaut der Veröffentlichung selbst zu beurteilen.
* Gelesen, nicht eingearbeitet (Konkurrenz): § 299 RS0094974 (Hehlerei), RS0096083 (Idealkonkurrenz mit § 297 und § 288), RS0096070.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 299 Abs 3 nennt zwei Absichten (Angehörigen begünstigen; verhindern, dass der Täter selbst wegen Beteiligung bestraft werde); das Modell führt beide als eigene Wertung und lässt für die Straflosigkeit die Oder-Verknüpfung genügen.
* § 301 Abs 2 verweist „auf eine im Abs. 1 bezeichnete Weise“ (veröffentlichen in einem Druckwerk, im Rundfunk oder sonst so, dass die Mitteilung einer breiten Öffentlichkeit zugänglich wird); ob dort auch das „gesetzliche Verbot“ von Abs 1 mitzulesen ist, sagt der Text nicht. Das Modell verlangt das Verbot nur bei der Verhandlung nach Abs 1 (`Gegenstand301.verhandlung`) und nicht bei Beratung (Abs 2) und Überwachungsergebnissen (Abs 3).

## Befunde

* **Drei Straflosigkeitsgründe, drei Ausgänge (`beispiele299`):** Verleiten zur eigenen Begünstigung (Abs 2), Angehörigen- oder Selbstschutz (Abs 3) und Abwägung bei Abwendung eigener Nachteile (Abs 4) ergeben je `nichtZuBestrafen` mit eigenem Grund; ohne Vortat oder ohne Entziehen gibt es keinen Tatbestand.
* **Abs 4 braucht beides (`abs4_braucht_abwaegung`):** Die Absicht, Schande, Verfolgungsgefahr oder einen unmittelbaren und bedeutenden Vermögensnachteil abzuwenden, genügt allein nicht; die Abwägung („schwerer gewogen“) muss zugunsten des Täters ausgehen.
* **Strafrahmen (`rahmen301_stufen`):** § 301 Abs 1 und 2 sechs Monate oder 360 Tagessätze, Abs 3 ein Jahr oder 720 Tagessätze.
* **Annahmen:** Alle unbestimmten Begriffe sind Wertungen des Aufrufers (Voreinstellung `offen`). Wer „Angehöriger“ ist, bestimmt § 72 StGB (nicht in diesem Paket); der Aufrufer gibt die Wertung. Die Reihenfolge der Straflosigkeitsgründe (Abs 2 vor Abs 3 vor Abs 4) ist eine Lesart des Modells, der Wortlaut ordnet sie nicht; das Ergebnis `nichtZuBestrafen` nennt den ersten zutreffenden Grund. Rahmen in ganzen Monaten.

## Nicht modelliert

* Die Verfolgungshindernisse und Konkurrenzen, die Frage, ob der Begünstigte verurteilt wurde, § 196 StGB (in § 300 Abs 1 als Wertung `nach196Oder299`), Tagessatzhöhe und Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 299 bis 301 StGB (Begünstigung, Befreiung von Gefangenen, verbotene Veröffentlichung), OGH RS0094974, RS0095968, RS0096070, RS0096072, RS0096083, RS0096089, RS0096100, RS0096137, RS0096144, RS0117599, RS0120218, RS0123351 | `abs4_braucht_abwaegung`, `rahmen301_stufen`

namespace AustrianLawLean.StGB.Beguenstigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (`none`: keine Geldstrafe angedroht). -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Grund, aus dem der Täter nicht zu bestrafen ist. -/
inductive Grund where
  /-- § 299 Abs 2 (und § 300 Abs 2): Der Täter hat einen anderen dazu verleitet, ihn zu begünstigen (oder zu befreien). -/
  | verleitung
  /-- § 299 Abs 3: Absicht, einen Angehörigen zu begünstigen oder die eigene Bestrafung wegen Beteiligung zu verhindern. -/
  | angehoerigeOderBeteiligung
  /-- § 299 Abs 4: Abwendung eigener oder naher Nachteile, die Folgen hätten schwerer gewogen. -/
  | abwaegung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von §§ 299 bis 301. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Die Tat ist nach einer anderen Norm bedroht (§ 300 Abs 1: §§ 196 oder 299). -/
  | nachAndererNorm
  /-- Nicht zu bestrafen, mit Grund. -/
  | nichtZuBestrafen (g : Grund)
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Rolle des Täters in § 299. -/
inductive Rolle299 where
  /-- Der Täter entzieht den Vortäter selbst. -/
  | beguenstigt
  /-- Der Täter ist der Vortäter und verleitet einen anderen dazu, ihn zu begünstigen (Abs 2). -/
  | verleitetAnderen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 299. -/
structure Beguenstigung where
  /-- Rolle des Täters. -/
  rolle : Rolle299
  /-- Der andere hat eine mit Strafe bedrohte Handlung begangen (RS0117599, RS0120218; Wertung). -/
  vortat : Wertung := .offen
  /-- Der Täter entzieht ihn der Verfolgung oder der Vollstreckung der Strafe oder vorbeugenden Maßnahme ganz oder zum Teil (RS0096100, RS0096089; Wertung). -/
  entzieht : Wertung := .offen
  /-- Der Täter handelt absichtlich (Wertung). -/
  absicht : Wertung := .offen
  /-- Abs 3: Absicht, einen Angehörigen zu begünstigen (Wertung). -/
  angehoerigen : Wertung := .offen
  /-- Abs 3: Absicht zu verhindern, dass er selbst wegen Beteiligung an der strafbaren Handlung bestraft werde (RS0095968, RS0096144; Wertung). -/
  eigeneBeteiligungAbwenden : Wertung := .offen
  /-- Abs 4: Absicht, von sich oder einem Angehörigen Schande, die Gefahr strafrechtlicher Verfolgung oder eines unmittelbaren und bedeutenden vermögensrechtlichen
      Nachteils abzuwenden (Wertung). -/
  nachteilAbwenden : Wertung := .offen
  /-- Abs 4: Die abgewendeten Folgen hätten schwerer gewogen als die aus der Tat entstandenen (Wertung). -/
  folgenSchwerer : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 299 Abs 1 und § 300 Abs 1: Freiheitsstrafe bis zu zwei Jahren (24 Monate), keine Geldstrafe.
    @key p299/abs1, p300/abs1 -/
def rahmenZweiJahre : Rahmen := ⟨0, 24, none⟩

/-- § 299: Tatbestand (Vortat, Entziehen, Absicht), dann die Straflosigkeitsgründe: Abs 2 (Verleiten), Abs 3 (Angehörige oder eigene Beteiligung), Abs 4
    (Abwendungsabsicht und Abwägung), sonst Rahmen. Feststehende Mängel im Tatbestand schlagen offene Wertungen.
    @key p299/abs1, p299/abs2, p299/abs3, p299/abs4 -/
def beurteile299 (b : Beguenstigung) : Ergebnis :=
  match und (und b.vortat b.entzieht) b.absicht with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match b.rolle with
    | .verleitetAnderen => .nichtZuBestrafen .verleitung
    | .beguenstigt =>
      match oder b.angehoerigen b.eigeneBeteiligungAbwenden with
      | ja => .nichtZuBestrafen .angehoerigeOderBeteiligung
      | offen => .offen
      | nein =>
        match und b.nachteilAbwenden b.folgenSchwerer with
        | ja => .nichtZuBestrafen .abwaegung
        | offen => .offen
        | nein => .strafbar rahmenZweiJahre

/-- Ein Sachverhalt, in dem § 299 Abs 1 erfüllt und kein Straflosigkeitsgrund gegeben ist (Beispiel). -/
def muster299 : Beguenstigung :=
  { rolle := .beguenstigt, vortat := .ja, entzieht := .ja, absicht := .ja, angehoerigen := .nein, eigeneBeteiligungAbwenden := .nein,
    nachteilAbwenden := .nein, folgenSchwerer := .nein }

/-- Befund (§ 299, alle Ausgänge). -/
theorem beispiele299 :
    beurteile299 muster299 = .strafbar ⟨0, 24, none⟩ ∧
    beurteile299 { muster299 with vortat := .nein } = .keinTatbestand ∧
    beurteile299 { muster299 with entzieht := .nein } = .keinTatbestand ∧
    beurteile299 { muster299 with absicht := .nein } = .keinTatbestand ∧
    beurteile299 { muster299 with rolle := .verleitetAnderen } = .nichtZuBestrafen .verleitung ∧
    beurteile299 { muster299 with angehoerigen := .ja } = .nichtZuBestrafen .angehoerigeOderBeteiligung ∧
    beurteile299 { muster299 with eigeneBeteiligungAbwenden := .ja } = .nichtZuBestrafen .angehoerigeOderBeteiligung ∧
    beurteile299 { muster299 with nachteilAbwenden := .ja, folgenSchwerer := .ja } = .nichtZuBestrafen .abwaegung ∧
    beurteile299 { muster299 with nachteilAbwenden := .ja, folgenSchwerer := .nein } = .strafbar ⟨0, 24, none⟩ ∧
    beurteile299 { muster299 with angehoerigen := .offen } = .offen ∧
    beurteile299 { muster299 with vortat := .offen } = .offen := by
  decide

/-- **Satz (Abs 4 braucht beides):** Ist die Abwägung nicht zugunsten des Täters ausgefallen (`folgenSchwerer = nein`), hilft auch die Abwendungsabsicht nicht:
    Das Ergebnis ist nie `nichtZuBestrafen .abwaegung`. -/
theorem abs4_braucht_abwaegung (b : Beguenstigung) (h : b.folgenSchwerer = .nein) : beurteile299 b ≠ .nichtZuBestrafen .abwaegung := by
  unfold beurteile299
  cases hv : b.vortat <;> cases he : b.entzieht <;> cases ha : b.absicht <;> cases hr : b.rolle <;>
    cases hg : b.angehoerigen <;> cases hb : b.eigeneBeteiligungAbwenden <;> cases hn : b.nachteilAbwenden <;> simp [h, und, oder]

/-- Nicht-Leerheit von `abs4_braucht_abwaegung`: Voller Tatbestand, Abwendungsabsicht ja, Abwägung nein: strafbar. -/
example : beurteile299 { muster299 with nachteilAbwenden := .ja, folgenSchwerer := .nein } ≠ .nichtZuBestrafen .abwaegung := by decide

/-- Handlung nach § 300 Abs 1. -/
inductive Handlung300 where
  /-- Den Gefangenen befreien. -/
  | befreit
  /-- Ihn zum Entweichen verleiten. -/
  | verleitetZumEntweichen
  /-- Ihm zum Entweichen Hilfe leisten. -/
  | hilfe
  /-- Eine andere Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 300. -/
structure Befreiung where
  /-- Die Handlung. -/
  handlung : Handlung300
  /-- Der andere ist ein Gefangener, der auf Grund einer Entscheidung oder Verfügung eines Gerichts oder einer Verwaltungsbehörde festgehalten wird (Wertung). -/
  gefangener : Wertung := .offen
  /-- Der Täter ist nach den §§ 196 oder 299 mit Strafe bedroht (Wertung). -/
  nach196Oder299 : Wertung := .offen
  /-- Abs 2: Der Täter ist selbst der Gefangene und hat einen anderen dazu verleitet, ihn zu befreien oder beim Entweichen zu unterstützen (Wertung; „verleitet“ ist ein Rechtsbegriff). -/
  gefangenerVerleitetAnderen : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 300: Tatbestand (Handlung, Gefangener), Abs 2 (der verleitende Gefangene ist nach Abs 1 nicht zu bestrafen), Subsidiarität, Rahmen.
    @key p300/abs1, p300/abs2 -/
def beurteile300 (b : Befreiung) : Ergebnis :=
  match und (ofBool (decide (b.handlung ≠ .andere))) b.gefangener with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match b.gefangenerVerleitetAnderen with
    | ja => .nichtZuBestrafen .verleitung
    | offen => .offen
    | nein =>
      match b.nach196Oder299 with
      | ja => .nachAndererNorm
      | offen => .offen
      | nein => .strafbar rahmenZweiJahre

/-- Ein Sachverhalt, in dem § 300 Abs 1 erfüllt ist (Beispiel). -/
def muster300 : Befreiung :=
  { handlung := .befreit, gefangener := .ja, nach196Oder299 := .nein, gefangenerVerleitetAnderen := .nein }

/-- Befund (§ 300, alle Ausgänge). -/
theorem beispiele300 :
    beurteile300 muster300 = .strafbar ⟨0, 24, none⟩ ∧
    beurteile300 { muster300 with handlung := .verleitetZumEntweichen } = .strafbar ⟨0, 24, none⟩ ∧
    beurteile300 { muster300 with handlung := .hilfe } = .strafbar ⟨0, 24, none⟩ ∧
    beurteile300 { muster300 with handlung := .andere } = .keinTatbestand ∧
    beurteile300 { muster300 with gefangener := .nein } = .keinTatbestand ∧
    beurteile300 { muster300 with nach196Oder299 := .ja } = .nachAndererNorm ∧
    beurteile300 { muster300 with nach196Oder299 := .offen } = .offen ∧
    beurteile300 { muster300 with gefangenerVerleitetAnderen := .ja } = .nichtZuBestrafen .verleitung ∧
    beurteile300 { muster300 with gefangenerVerleitetAnderen := .offen } = .offen := by
  decide

/-- Gegenstand der Mitteilung in § 301. -/
inductive Gegenstand301 where
  /-- Abs 1: Inhalt einer Verhandlung, in der die Öffentlichkeit ausgeschlossen war. -/
  | verhandlung
  /-- Abs 2: Beratung, Abstimmung oder deren Ergebnis. -/
  | beratung
  /-- Abs 2: Verletzung einer auferlegten Pflicht zur Geheimhaltung. -/
  | geheimhaltung
  /-- Abs 3: Ergebnisse einer Überwachung (Vorratsdaten, Nachrichtenübermittlung, optische oder akustische Überwachung). -/
  | ueberwachung
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 301. -/
structure Tat301 where
  /-- Der Gegenstand. -/
  gegenstand : Gegenstand301
  /-- Die Mitteilung widerspricht einem gesetzlichen Verbot (Abs 1; Wertung). -/
  verbotZuwider : Wertung := .offen
  /-- Die Mitteilung wird in einem Druckwerk, im Rundfunk oder sonst so veröffentlicht, dass sie einer breiten Öffentlichkeit zugänglich wird (RS0123351; Wertung). -/
  breiteOeffentlichkeit : Wertung := .offen
  /-- Abs 2: Eine auf Grund einer gesetzlichen Bestimmung vom Gericht oder der Verwaltungsbehörde auferlegte Pflicht zur Geheimhaltung wurde verletzt (Wertung). -/
  geheimhaltungVerletzt : Wertung := .offen
  /-- Abs 3: Die Ergebnisse wurden nicht zuvor zum Akt genommen (§ 145 Abs 2 StPO; Wertung). -/
  nichtZumAkt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 301 nach dem Gegenstand: Abs 1 und 2 bis zu sechs Monaten oder 360 Tagessätzen, Abs 3 bis zu einem Jahr oder 720 Tagessätzen.
    @key p301/abs1, p301/abs2, p301/abs3 -/
def rahmen301 : Gegenstand301 → Rahmen
  | .ueberwachung => ⟨0, 12, some 720⟩
  | _ => ⟨0, 6, some 360⟩

/-- § 301: Je nach Gegenstand die Merkmale (Verhandlung: Verbot und breite Öffentlichkeit; Beratung und Überwachung: breite Öffentlichkeit, bei Überwachung dazu nicht zum Akt genommen;
    Geheimhaltung: Verletzung der auferlegten Pflicht), dann der Rahmen.
    @key p301/abs1, p301/abs2, p301/abs3 -/
def beurteile301 (t : Tat301) : Ergebnis :=
  let erfuellt :=
    match t.gegenstand with
    | .verhandlung => und t.verbotZuwider t.breiteOeffentlichkeit
    | .beratung => t.breiteOeffentlichkeit
    | .geheimhaltung => t.geheimhaltungVerletzt
    | .ueberwachung => und t.breiteOeffentlichkeit t.nichtZumAkt
  match erfuellt with
  | nein => .keinTatbestand
  | offen => .offen
  | ja => .strafbar (rahmen301 t.gegenstand)

/-- Ein Sachverhalt, in dem alle Merkmale der Veröffentlichung gegeben sind (Beispiel). -/
def muster301 (g : Gegenstand301) : Tat301 :=
  { gegenstand := g, verbotZuwider := .ja, breiteOeffentlichkeit := .ja, geheimhaltungVerletzt := .ja, nichtZumAkt := .ja }

/-- Befund (§ 301, Strafrahmen): Abs 1 und 2 sechs Monate oder 360 Tagessätze, Abs 3 ein Jahr oder 720 Tagessätze. -/
theorem rahmen301_stufen :
    beurteile301 (muster301 .verhandlung) = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile301 (muster301 .beratung) = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile301 (muster301 .geheimhaltung) = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile301 (muster301 .ueberwachung) = .strafbar ⟨0, 12, some 720⟩ := by
  decide

/-- Befund (§ 301, Ausgänge): Fehlt ein Merkmal des jeweiligen Gegenstands, kein Tatbestand; ein bereits zum Akt genommenes Überwachungsergebnis ist kein Tatbestand;
    offenes Merkmal: offen. -/
theorem beispiele301 :
    beurteile301 { muster301 .verhandlung with verbotZuwider := .nein } = .keinTatbestand ∧
    beurteile301 { muster301 .verhandlung with breiteOeffentlichkeit := .nein } = .keinTatbestand ∧
    beurteile301 { muster301 .beratung with breiteOeffentlichkeit := .nein } = .keinTatbestand ∧
    beurteile301 { muster301 .geheimhaltung with geheimhaltungVerletzt := .nein } = .keinTatbestand ∧
    beurteile301 { muster301 .ueberwachung with nichtZumAkt := .nein } = .keinTatbestand ∧
    beurteile301 { muster301 .verhandlung with verbotZuwider := .offen } = .offen ∧
    beurteile301 { muster301 .beratung with verbotZuwider := .nein } = .strafbar ⟨0, 6, some 360⟩ := by
  decide

end AustrianLawLean.StGB.Beguenstigung
