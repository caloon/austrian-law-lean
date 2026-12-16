import AustrianLawLean.BVG.ParlamentOrganisation
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Bundesrat und Bundesversammlung: Vorsitz, Einberufung, Beschlüsse, Zustimmung der Länder (Art 36 bis 42a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 36 (`NOR40065228`), Art. 37 (`NOR40045761`), Art. 38 (`NOR40045762`), Art. 39 (`NOR40045763`), Art. 40 (`NOR12002714`), Art. 42a (`NOR40139713`).

Zitate:
* **Art. 36 B-VG:**
  * Art 36 Abs 1: „Im Vorsitz des Bundesrates wechseln die Länder halbjährlich in alphabetischer Reihenfolge.“
  * Art 36 Abs 2 Satz 1: „Als Vorsitzender fungiert der an erster Stelle entsendete Vertreter des zum Vorsitz berufenen Landes, dessen Mandat auf jene Partei zu entfallen hat, die die höchste Anzahl von Sitzen im Landtag oder, wenn mehrere Parteien die gleiche Anzahl von Sitzen haben, die höchste Zahl von Wählerstimmen bei der letzten Landtagswahl aufweist; bei gleichen Ansprüchen mehrerer Parteien entscheidet das Los.“
  * Art 36 Abs 2 Satz 2: „Der Landtag kann jedoch beschließen, dass der Vorsitz von einem anderen Vertreter des Landes geführt werden soll, dessen Mandat im Bundesrat auf diese Partei entfällt; ein solcher Beschluss bedarf jedenfalls der Zustimmung der Mehrheit jener Mitglieder des Landtages, deren Mandate im Landtag auf diese Partei entfallen.“
  * Art 36 Abs 2 Satz 3: „Die Bestellung der Stellvertreter des Vorsitzenden wird durch die Geschäftsordnung des Bundesrates geregelt.“
  * Art 36 Abs 2 Satz 4: „Der Vorsitzende führt den Titel … Präsident des Bundesrates … , seine Stellvertreter führen den Titel … Vizepräsident des Bundesrates … .“
  * Art 36 Abs 3 Satz 1: „Der Bundesrat wird von seinem Vorsitzenden an den Sitz des Nationalrates einberufen.“
  * Art 36 Abs 3 Satz 2: „Der Vorsitzende ist verpflichtet, den Bundesrat sofort einzuberufen, wenn wenigstens ein Viertel seiner Mitglieder oder die Bundesregierung es verlangt.“
  * Art 36 Abs 4 Satz 1: „Die Landeshauptmänner sind berechtigt, an allen Verhandlungen des Bundesrates teilzunehmen.“
  * Art 36 Abs 4 Satz 2: „Sie haben nach den näheren Bestimmungen der Geschäftsordnung des Bundesrates das Recht, auf ihr Verlangen jedes Mal zu Angelegenheiten ihres Landes gehört zu werden.“
* **Art. 37 B-VG:**
  * Art 37 Abs 1: „Zu einem Beschluss des Bundesrates ist, soweit in diesem Gesetz nicht anders bestimmt ist oder in der Geschäftsordnung des Bundesrates für einzelne Angelegenheiten nicht anders festgelegt ist, die Anwesenheit von mindestens einem Drittel der Mitglieder und die unbedingte Mehrheit der abgegebenen Stimmen erforderlich.“
  * Art 37 Abs 2 Satz 1: „Der Bundesrat gibt sich seine Geschäftsordnung durch Beschluss.“
  * Art 37 Abs 2 Satz 2: „Dieser Beschluss kann nur bei Anwesenheit der Hälfte der Mitglieder mit einer Mehrheit von mindestens zwei Dritteln der abgegebenen Stimmen gefasst werden.“
  * Art 37 Abs 2 Satz 3: „In der Geschäftsordnung können auch über den inneren Bereich des Bundesrates hinauswirkende Bestimmungen getroffen werden, sofern dies für die Regelung der Geschäftsbehandlung im Bundesrat erforderlich ist.“
  * Art 37 Abs 2 Satz 4: „Der Geschäftsordnung kommt die Wirkung eines Bundesgesetzes zu; sie ist durch den Bundeskanzler im Bundesgesetzblatt kundzumachen.“
  * Art 37 Abs 3 Satz 1: „Die Sitzungen des Bundesrates sind öffentlich.“
  * Art 37 Abs 3 Satz 2: „Die Öffentlichkeit kann jedoch gemäß den Bestimmungen der Geschäftsordnung durch Beschluss aufgehoben werden.“
  * Art 37 Abs 3 Satz 3: „Die Bestimmungen des Art. 33 gelten auch für öffentliche Sitzungen des Bundesrates und seiner Ausschüsse.“
* **Art. 38 B-VG:**
  * Art 38: „Der Nationalrat und der Bundesrat treten als Bundesversammlung in gemeinsamer öffentlicher Sitzung zur Angelobung des Bundespräsidenten, ferner zur Beschlussfassung über eine Kriegserklärung am Sitz des Nationalrates zusammen.“
* **Art. 39 B-VG:**
  * Art 39 Abs 1 Satz 1: „Die Bundesversammlung wird - abgesehen von den Fällen des Art. 60 Abs. 6, des Art. 63 Abs. 2, des Art. 64 Abs. 4 und des Art. 68 Abs. 2 - vom Bundespräsidenten einberufen.“
  * Art 39 Abs 1 Satz 2: „Der Vorsitz wird abwechselnd vom Präsidenten des Nationalrates und vom Vorsitzenden des Bundesrates, das erste Mal von jenem, geführt.“
  * Art 39 Abs 2: „In der Bundesversammlung wird das Bundesgesetz über die Geschäftsordnung des Nationalrates sinngemäß angewendet.“
  * Art 39 Abs 3: „Die Bestimmungen des Art. 33 gelten auch für die Sitzungen der Bundesversammlung.“
* **Art. 40 B-VG:**
  * Art 40 Abs 1: „Die Beschlüsse der Bundesversammlung werden von ihrem Vorsitzenden beurkundet und vom Bundeskanzler gegengezeichnet.“
  * Art 40 Abs 2: „Die Beschlüsse der Bundesversammlung über eine Kriegserklärung sind vom Bundeskanzler amtlich kundzumachen.“
* **Art. 42a B-VG:**
  * Art 42a Satz 1: „Insoweit ein Gesetzesbeschluss des Nationalrates der Zustimmung der Länder bedarf, ist er unmittelbar nach Beendigung des Verfahrens gemäß Art. 42 vom Bundeskanzler den Ämtern der Landesregierungen der beteiligten Länder bekanntzugeben.“
  * Art 42a Satz 2: „Die Zustimmung gilt als erteilt, wenn der Landeshauptmann nicht innerhalb von acht Wochen nach dem Tag, an dem der Gesetzesbeschluss beim Amt der Landesregierung eingelangt ist, dem Bundeskanzler mitgeteilt hat, dass die Zustimmung verweigert wird.“
  * Art 42a Satz 3: „Vor Ablauf dieser Frist darf die Kundmachung des Gesetzesbeschlusses nur erfolgen, wenn die Landeshauptmänner der beteiligten Länder die ausdrückliche Zustimmung des Landes mitgeteilt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 36, 37, 38, 39, 40 und 42a ohne Treffer. VwGH und VfGH nicht abgefragt. Keine Rechtssätze; es gibt daher keine Rechtsprechungssätze und keine Spannungen mit der Rechtsprechung.

## Spannungen

Keine belegten.

## Befunde

* **Das Quorum für die Geschäftsordnung des Bundesrates ist das des Nationalrates mit anderer Mitgliederzahl (`geschaeftsordnungBeschlossen`, `geschaeftsordnung_strenger`):** Art 37 Abs 2 Satz 2 verlangt die Hälfte der Mitglieder und zwei Drittel der abgegebenen Stimmen; das ist `Bundesrat.zweidrittelBeschluss` mit der Zahl der Bundesratsmitglieder als Parameter (Art 34 Abs 2 und 3 bestimmen sie nach der Volkszählung). Mit 183 Mitgliedern wäre der einfache Beschluss des Art 37 Abs 1 genau der des Art 31 (`beschluss_wie_nationalrat`).
* **Das Viertel des Bundesrates ist weniger als das Drittel des Nationalrates (`einberufungspflicht`, `Nationalrat.einberufungsart`):** bei 61 Mitgliedern genügen 16, bei 183 im Nationalrat 61 für das Drittel.
* **Art 42a: Fristende (`zustimmungsstand_grenzen`).** Die Verweigerung am letzten Tag (56. Tag nach dem Einlangen) ist rechtzeitig; ohne Mitteilung gilt die Zustimmung ab dem Tag danach als erteilt. Ein Land mit nicht abgelaufener Frist und ohne ausdrückliche Zustimmung sperrt die Kundmachung (`kundmachung_braucht_jedes`).
* **Die Rotation im Vorsitz (`vorsitzland`) ist eine reine Reihenfolge:** nach neun Halbjahren hat dasselbe Land wieder den Vorsitz (`vorsitz_nach_neun_halbjahren`); welches Land wann beginnt, steht nicht im B-VG.
* **Wo Art 36 Abs 3 keine Pflicht auslöst, sagt er nichts weiter (`einberufungspflicht`, `Nationalrat.Einberufung.keinePflicht`):** Das Ergebnis ist „Pflicht nicht ausgelöst“, nicht „Ermessen“; ob der Vorsitzende dann nach Ermessen einberufen darf, steht nicht im Text.

**Annahmen:** (1) Mindestens eine Ja-Stimme ist Modellannahme (wie bei `Verfassungsgesetz.beschlossen`). (2) Die Zahl der Mitglieder des Bundesrates `m` ist Parameter (Art 34). (3) Das Halbjahr des Vorsitzes ist das Kalenderhalbjahr; der Wechsel ist am 1. Jänner und am 1. Juli. (4) Die Frist des Art 42a (acht Wochen) wird mit 56 Kalendertagen ab dem Tag des Einlangens gerechnet; der 56. Tag zählt noch dazu. (5) Welche Länder an einem Gesetzesbeschluss beteiligt sind, ist Eingabe.

**Mutationstest** (`tools/mutiere.py`): 86 Mutanten, 77 gültig, alle getötet, keiner überlebt. Der frühere Überlebende (Negation von `ausschuss` in `berichtFreiBundesrat`) ist weggefallen: Der Parameter war wirkungslos, weil Bundesrat und Bundesratsausschuss dieselbe Regel haben (`bericht_bundesrat_wie_nationalrat`); er wurde entfernt. Sätze ohne brechenden Mutanten: `vorsitzpartei_beispiele` (`vorsitzpartei` hat keine mutierbare Stelle; von Hand `staerkste` gegen `zweiteStelle`: getötet) und `einberufungsort_regel` (`einberufungsort` ist die Identität; von Hand durch `Nationalrat.sitz` ersetzt: getötet). Definitionen ohne gültigen Mutanten: `vorsitzpartei`, `einberufungsort`, `verweigerungSpaetestens` (nur `plusTage` mit einer Konstante; von Hand `+ 1`: von `zustimmungsstand_grenzen` getötet).

## Nicht modelliert

* @nicht-modelliert art36/abs2/satz3: Verweis auf die Geschäftsordnung des Bundesrates für die Bestellung der Stellvertreter; der Inhalt steht nicht im B-VG
* @nicht-modelliert art36/abs2/satz4: Titelvorschrift (Präsident und Vizepräsident des Bundesrates) ohne Rechenregel
* @nicht-modelliert art36/abs4/satz1: Teilnahmerecht der Landeshauptmänner ohne Voraussetzung, Frist oder Ausnahme
* @nicht-modelliert art36/abs4/satz2: Anhörungsrecht der Landeshauptmänner nach den näheren Bestimmungen der Geschäftsordnung des Bundesrates; der Inhalt steht nicht im B-VG
* @nicht-modelliert art37/abs2/satz4: Wirkung der Geschäftsordnung als Bundesgesetz und Kundmachung durch den Bundeskanzler, Rechtsfolgenzuweisung ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art38/t1: Aufzählung der beiden Anlässe der Bundesversammlung (Angelobung und Kriegserklärung) am Sitz des Nationalrates, ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art39/abs2: Verweis auf die sinngemäße Anwendung des Geschäftsordnungsgesetzes des Nationalrates; der Inhalt steht nicht im B-VG
* @nicht-modelliert art40/abs2: Zuständigkeitszuweisung der amtlichen Kundmachung einer Kriegserklärung an den Bundeskanzler, ohne Zahl, Frist oder Ausnahme

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 36 bis 42a B-VG: Vorsitz im Bundesrat (halbjährlich alphabetisch, Vorsitzpartei, Viertel für die Einberufung), Beschlüsse und Geschäftsordnung des Bundesrates, Bundesversammlung (Einberufer, Vorsitz), Zustimmung der Länder (acht Wochen, Kundmachungssperre) | `vorsitz_nach_neun_halbjahren`, `beschluss_wie_nationalrat`, `geschaeftsordnung_strenger`, `zustimmungsstand_grenzen`, `kundmachung_braucht_jedes`

namespace AustrianLawLean.BVG.BundesratVorsitz

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)
open Nationalrat (Einberufung Ort mindestensViertel mindestensDrittel)
open ParlamentOrganisation (Zugang Organ Berichtsfall Partei Parteianspruch)

/-! ## Vorsitz im Bundesrat (Art 36 Abs 1 und 2) -/

/-- Stelle eines Landes in der alphabetischen Reihenfolge (Burgenland 0 bis Wien 8). -/
def index : Bundesland → Nat
  | .burgenland => 0
  | .kaernten => 1
  | .niederoesterreich => 2
  | .oberoesterreich => 3
  | .salzburg => 4
  | .steiermark => 5
  | .tirol => 6
  | .vorarlberg => 7
  | .wien => 8

/-- Das Land an der Stelle `i` der alphabetischen Reihenfolge (modulo neun). -/
def ausIndex (i : Nat) : Bundesland :=
  match i % 9 with
  | 0 => .burgenland
  | 1 => .kaernten
  | 2 => .niederoesterreich
  | 3 => .oberoesterreich
  | 4 => .salzburg
  | 5 => .steiermark
  | 6 => .tirol
  | 7 => .vorarlberg
  | _ => .wien

/-- Die Reihenfolge ist die des Art 2 Abs 2: Index und Rückabbildung sind zueinander invers. -/
theorem ausIndex_index (b : Bundesland) : ausIndex (index b) = b := by
  cases b <;> rfl

/-- Das Halbjahr eines Datums, fortlaufend gezählt (1. Jänner bis 30. Juni, 1. Juli bis 31. Dezember). -/
def halbjahr (d : Datum) : Nat := 2 * d.jahr + (if d.monat ≤ 6 then 0 else 1)

/-- Art 36 Abs 1: Im Vorsitz des Bundesrates wechseln die Länder halbjährlich in alphabetischer
    Reihenfolge. `anker` hat den Vorsitz im Halbjahr von `ankerDatum`; das Land im Halbjahr von `d` folgt
    daraus (`d` nicht vor `ankerDatum`). Welches Land wann den Vorsitz hat, steht nicht im B-VG; der Anker
    ist Eingabe. Das Halbjahr ist Kalenderhalbjahr (Annahme: der Wechsel ist am 1. Jänner und 1. Juli).
    @key art36/abs1 -/
def vorsitzland (anker : Bundesland) (ankerDatum d : Datum) : Bundesland :=
  ausIndex (index anker + (halbjahr d - halbjahr ankerDatum))

/-- Nach neun Halbjahren hat dasselbe Land wieder den Vorsitz. -/
theorem vorsitz_nach_neun_halbjahren (anker : Bundesland) (a d : Datum) (h : halbjahr a ≤ halbjahr d) :
    ausIndex (index anker + (halbjahr d + 9 - halbjahr a)) = vorsitzland anker a d := by
  have : halbjahr d + 9 - halbjahr a = (halbjahr d - halbjahr a) + 9 := by omega
  rw [this, vorsitzland]
  unfold ausIndex
  have h9 : (index anker + (halbjahr d - halbjahr a + 9)) % 9 = (index anker + (halbjahr d - halbjahr a)) % 9 := by
    omega
  rw [h9]

/-- Beispiel (angenommener Anker: Burgenland im ersten Halbjahr 2026): Kärnten folgt im zweiten Halbjahr,
    nach Wien (Halbjahr 1 2030) kommt wieder Burgenland; im selben Halbjahr bleibt es beim Anker. -/
theorem vorsitz_beispiele :
    vorsitzland .burgenland ⟨2026, 2, 1⟩ ⟨2026, 6, 30⟩ = .burgenland ∧
    vorsitzland .burgenland ⟨2026, 2, 1⟩ ⟨2026, 7, 1⟩ = .kaernten ∧
    vorsitzland .burgenland ⟨2026, 2, 1⟩ ⟨2030, 1, 1⟩ = .wien ∧
    vorsitzland .burgenland ⟨2026, 2, 1⟩ ⟨2030, 7, 1⟩ = .burgenland := by
  decide

/-- Art 36 Abs 2 Satz 1: Vorsitzender ist der erstentsendete Vertreter des Vorsitzlandes, dessen Mandat
    auf die Partei mit der höchsten Anzahl von Sitzen im Landtag oder, wenn mehrere Parteien gleich
    viele Sitze haben, der höchsten Zahl von Wählerstimmen entfällt; bei gleichen Ansprüchen entscheidet
    das Los. Ergebnis: die Partei (Anspruch), nicht die Person.
    @key art36/abs2/satz1 -/
def vorsitzpartei (ps : List Partei) : Parteianspruch :=
  match ParlamentOrganisation.staerkste ps with
  | none => .offen
  | some v => ParlamentOrganisation.ausAnspruchsliste ((ps.filter (ParlamentOrganisation.gleicheStaerke v)).map (·.id))

/-- Grenzfälle: Partei mit mehr Sitzen; bei gleich vielen Sitzen mehr Wählerstimmen; bei gleichen
    Ansprüchen das Los; ohne Parteien offen. -/
theorem vorsitzpartei_beispiele :
    vorsitzpartei [⟨1, 20, 500⟩, ⟨2, 12, 300⟩] = .eindeutig 1 ∧
    vorsitzpartei [⟨1, 12, 300⟩, ⟨2, 12, 310⟩] = .eindeutig 2 ∧
    vorsitzpartei [⟨1, 12, 300⟩, ⟨2, 12, 300⟩] = .los [1, 2] ∧
    vorsitzpartei [] = .offen := by
  decide

/-- Art 36 Abs 2 Satz 2: Der Landtag kann beschließen, dass ein anderer Vertreter derselben Partei den
    Vorsitz führt; der Beschluss bedarf jedenfalls der Zustimmung der Mehrheit der Landtagsmitglieder, deren
    Mandate auf diese Partei entfallen (`ja` von `parteimitglieder`). Die Hälfte ist keine Mehrheit.
    @key art36/abs2/satz2 -/
def anderenVorsitzendenBestimmt (landtagBeschluss : Bool) (ja parteimitglieder : Nat) : Bool :=
  landtagBeschluss && decide (parteimitglieder < 2 * ja)

/-- Grenzfälle beidseitig bei 10 Landtagsmitgliedern der Partei: 6 Ja genügen, 5 nicht; ohne Beschluss
    des Landtages nicht. -/
theorem andererVorsitz_grenzen :
    anderenVorsitzendenBestimmt true 6 10 = true ∧ anderenVorsitzendenBestimmt true 5 10 = false ∧
    anderenVorsitzendenBestimmt false 10 10 = false := by
  decide

/-! ## Einberufung und Beschlüsse des Bundesrates (Art 36 Abs 3, Art 37) -/

/-- Art 36 Abs 3 Satz 1: Der Bundesrat wird an den Sitz des Nationalrates einberufen (`nationalratsOrt`,
    in der Regel Wien, Art 25 Abs 1; sonst der nach Art 25 Abs 2 bestimmte Ort).
    @key art36/abs3/satz1 -/
def einberufungsort (nationalratsOrt : Ort) : Ort := nationalratsOrt

/-- Im Regelfall ist der Ort Wien; wurde der Nationalrat an einen anderen Ort einberufen (Art 25 Abs 2),
    folgt der Bundesrat dorthin. -/
theorem einberufungsort_regel :
    einberufungsort Nationalrat.sitz = .wien ∧ einberufungsort .anderer = .anderer := ⟨rfl, rfl⟩

/-- Art 36 Abs 3 Satz 2: Der Vorsitzende ist verpflichtet, den Bundesrat sofort einzuberufen, wenn
    wenigstens ein Viertel seiner `m` Mitglieder (`verlangende`) oder die Bundesregierung es verlangt;
    sonst ist die Pflicht nicht ausgelöst (`keinePflicht`); ob er dann nach Ermessen einberufen darf, sagt der
    Satz nicht.
    @key art36/abs3/satz2 -/
def einberufungspflicht (m verlangende : Nat) (regierungVerlangt : Bool) : Einberufung :=
  if regierungVerlangt || mindestensViertel m verlangende then .pflicht else .keinePflicht

/-- Grenzfälle beidseitig bei 61 Mitgliedern: 16 genügen (61 ≤ 64), 15 nicht (61 > 60). -/
theorem einberufungspflicht_grenzen :
    einberufungspflicht 61 16 false = .pflicht ∧ einberufungspflicht 61 15 false = .keinePflicht ∧
    einberufungspflicht 61 0 true = .pflicht := by
  decide

/-- Art 37 Abs 1: Zu einem Beschluss des Bundesrates mit `m` Mitgliedern ist die Anwesenheit von
    mindestens einem Drittel der Mitglieder und die unbedingte Mehrheit der abgegebenen Stimmen
    erforderlich (ohne abweichende Bestimmung im B-VG oder in der Geschäftsordnung). Annahme: mindestens
    eine Ja-Stimme, wie bei Art 31.
    @key art37/abs1 -/
def beschlussBundesrat (m anwesend ja nein : Nat) : Bool :=
  mindestensDrittel m anwesend && decide (nein < ja ∧ ja + nein ≤ anwesend)

/-- Mit 183 Mitgliedern wäre es genau die Regel des Art 31 für den Nationalrat. -/
theorem beschluss_wie_nationalrat (a j n : Nat) :
    beschlussBundesrat Verfassungsgesetz.mitglieder a j n = Gesetzgebung.beschlussEinfach a j n := by
  simp only [beschlussBundesrat, Gesetzgebung.beschlussEinfach, mindestensDrittel]
  simp only [Bool.decide_and, Verfassungsgesetz.mitglieder]

/-- Grenzfälle beidseitig bei 61 Mitgliedern: 21 Anwesende genügen (3 · 21 = 63 ≥ 61), 20 nicht;
    Stimmengleichheit ist keine Mehrheit. -/
theorem beschluss_grenzen :
    beschlussBundesrat 61 21 11 10 = true ∧ beschlussBundesrat 61 20 11 9 = false ∧
    beschlussBundesrat 61 40 20 20 = false ∧ beschlussBundesrat 61 40 0 0 = false := by
  decide

/-- Art 37 Abs 2 Satz 1 und 2: Der Bundesrat gibt sich seine Geschäftsordnung durch Beschluss, der nur
    bei Anwesenheit der Hälfte der Mitglieder mit einer Mehrheit von mindestens zwei Dritteln der
    abgegebenen Stimmen gefasst werden kann: das Quorum `Bundesrat.zweidrittelBeschluss` mit der
    Mitgliederzahl `m` des Bundesrates.
    @key art37/abs2/satz1
    @key art37/abs2/satz2 -/
def geschaeftsordnungBeschlossen (m anwesend ja nein : Nat) : Bool :=
  decide (Bundesrat.zweidrittelBeschluss m anwesend ja nein)

/-- Das Quorum der Geschäftsordnung ist strenger als der einfache Beschluss des Abs 1. -/
theorem geschaeftsordnung_strenger (m a j n : Nat)
    (h : geschaeftsordnungBeschlossen m a j n = true) : beschlussBundesrat m a j n = true := by
  have h' := of_decide_eq_true h
  simp only [beschlussBundesrat, mindestensDrittel, Bool.and_eq_true, decide_eq_true_eq]
  unfold Bundesrat.zweidrittelBeschluss at h'
  omega

/-- Grenzfälle beidseitig bei 61 Mitgliedern: 31 Anwesende (62 ≥ 61) mit 21 zu 10 genügen, 30
    Anwesende nicht, 20 zu 11 nicht. -/
theorem geschaeftsordnung_grenzen :
    geschaeftsordnungBeschlossen 61 31 21 10 = true ∧ geschaeftsordnungBeschlossen 61 30 30 0 = false ∧
    geschaeftsordnungBeschlossen 61 31 20 11 = false := by
  decide

/-- Art 37 Abs 2 Satz 3: Die Geschäftsordnung kann auch über den inneren Bereich hinauswirkende
    Bestimmungen treffen, sofern das für die Regelung der Geschäftsbehandlung erforderlich ist
    (Wertung). Eine Bestimmung im inneren Bereich braucht diese Voraussetzung nicht.
    @key art37/abs2/satz3 -/
def bestimmungMoeglich (innererBereich : Bool) (erforderlich : Wertung) : Wertung :=
  if innererBereich then .ja else erforderlich

/-- Beide Ausgänge und das offene Ergebnis sind erreichbar. -/
theorem bestimmung_beispiele :
    bestimmungMoeglich true .nein = .ja ∧ bestimmungMoeglich false .ja = .ja ∧
    bestimmungMoeglich false .nein = .nein ∧ bestimmungMoeglich false .offen = .offen := by
  decide

/-- Art 37 Abs 3 Satz 1 und 2: Die Sitzungen sind öffentlich; die Öffentlichkeit kann gemäß den
    Bestimmungen der Geschäftsordnung durch Beschluss aufgehoben werden (`beschlussNachGeschaeftsordnung`).
    Ohne Beschluss bleibt es bei der Öffentlichkeit.
    @key art37/abs3/satz1
    @key art37/abs3/satz2 -/
def zugang (beschlussNachGeschaeftsordnung : Bool) : Zugang :=
  if beschlussNachGeschaeftsordnung then .ausgeschlossen else .oeffentlich

/-- Beide Ausgänge. -/
theorem zugang_beispiele : zugang true = .ausgeschlossen ∧ zugang false = .oeffentlich := by decide

/-- Art 37 Abs 3 Satz 3: Art 33 gilt auch für öffentliche Sitzungen des Bundesrates und seiner
    Ausschüsse (`ParlamentOrganisation.berichtFrei`).
    @key art37/abs3/satz3 -/
def berichtFreiBundesrat (f : Berichtsfall) (oeffentlich : Bool) (wahrheitsgetreu : Wertung) : Wertung :=
  ParlamentOrganisation.berichtFrei .bundesrat f oeffentlich wahrheitsgetreu

/-- Bundesrat und Nationalrat stehen gleich, und der Ausschuss des Bundesrates steht dem Bundesrat gleich
    (Art 37 Abs 3 Satz 3 behandelt beide gleich; ein Parameter für den Ausschuss wäre wirkungslos). -/
theorem bericht_bundesrat_wie_nationalrat (f : Berichtsfall) (o : Bool) (w : Wertung) :
    berichtFreiBundesrat f o w = ParlamentOrganisation.berichtFrei .nationalrat f o w ∧
    berichtFreiBundesrat f o w = ParlamentOrganisation.berichtFrei .bundesratsAusschuss f o w := by
  cases f <;> simp [berichtFreiBundesrat, ParlamentOrganisation.berichtFrei, ParlamentOrganisation.geltungsgrund]

/-! ## Bundesversammlung (Art 38 bis 40) -/

/-- Die Fälle, in denen die Bundesversammlung nicht vom Bundespräsidenten einberufen wird
    (Art 39 Abs 1 Satz 1). -/
inductive Sonderfall where
  /-- Art 60 Abs 6. -/
  | art60Abs6
  /-- Art 63 Abs 2. -/
  | art63Abs2
  /-- Art 64 Abs 4. -/
  | art64Abs4
  /-- Art 68 Abs 2. -/
  | art68Abs2
  deriving DecidableEq, Repr

/-- Art 39 Abs 1 Satz 1: Die Bundesversammlung wird, abgesehen von vier Sonderfällen, vom
    Bundespräsidenten einberufen (`ja`). In den Sonderfällen nicht (`nein`); wer dort einberuft, steht in
    den genannten Artikeln und nicht hier.
    @key art39/abs1/satz1 -/
def einberufenVomBundespraesidenten (sonderfall : Option Sonderfall) : Wertung :=
  match sonderfall with
  | none => .ja
  | some _ => .nein

/-- Wer in der Bundesversammlung den Vorsitz führt. -/
inductive Vorsitz where
  /-- Der Präsident des Nationalrates. -/
  | praesidentNationalrat
  /-- Der Vorsitzende des Bundesrates. -/
  | vorsitzenderBundesrat
  deriving DecidableEq, Repr

/-- Art 39 Abs 1 Satz 2: Der Vorsitz wird abwechselnd geführt, das erste Mal vom Präsidenten des
    Nationalrates (`bisherigeSitzungen`: Zahl der früheren Sitzungen der Bundesversammlung).
    @key art39/abs1/satz2 -/
def vorsitz (bisherigeSitzungen : Nat) : Vorsitz :=
  if bisherigeSitzungen % 2 = 0 then .praesidentNationalrat else .vorsitzenderBundesrat

/-- Das erste Mal führt der Präsident des Nationalrates, danach wechselt es. -/
theorem vorsitz_wechselt :
    vorsitz 0 = .praesidentNationalrat ∧ vorsitz 1 = .vorsitzenderBundesrat ∧
    vorsitz 2 = .praesidentNationalrat ∧ vorsitz 3 = .vorsitzenderBundesrat := by
  decide

/-- Art 39 Abs 3: Art 33 gilt auch für die Sitzungen der Bundesversammlung.
    @key art39/abs3 -/
def berichtFreiBundesversammlung (f : Berichtsfall) (oeffentlich : Bool) (wahrheitsgetreu : Wertung) : Wertung :=
  ParlamentOrganisation.berichtFrei .bundesversammlung f oeffentlich wahrheitsgetreu

/-- Ein wahrheitsgetreuer Bericht über eine öffentliche Sitzung der Bundesversammlung ist frei. -/
theorem bericht_bundesversammlung_beispiel :
    berichtFreiBundesversammlung .verlaufDerVerhandlung true .ja = .ja := by decide

/-- Art 40 Abs 1: Die Beschlüsse der Bundesversammlung werden vom Vorsitzenden beurkundet und vom
    Bundeskanzler gegengezeichnet. Das Ergebnis sagt nur, ob beide Schritte vorliegen; welche Wirkung ein
    Fehlen hat, sagt Art 40 nicht.
    @key art40/abs1 -/
def beurkundungVollstaendig (beurkundetVomVorsitzenden gegengezeichnetVomKanzler : Bool) : Bool :=
  beurkundetVomVorsitzenden && gegengezeichnetVomKanzler

/-- Beide Schritte sind nötig. -/
theorem beurkundung_beide :
    beurkundungVollstaendig true true = true ∧ beurkundungVollstaendig true false = false ∧
    beurkundungVollstaendig false true = false := by decide

/-! ## Zustimmung der Länder (Art 42a) -/

/-- Frist für die Verweigerung: acht Wochen, 56 Tage. -/
def zustimmungsfristTage : Nat := 56

/-- Art 42a Satz 2: Letzter Tag der Mitteilung der Verweigerung: acht Wochen nach dem Tag, an dem der
    Gesetzesbeschluss beim Amt der Landesregierung eingelangt ist.
    @key art42a/t1/satz2 -/
def verweigerungSpaetestens (eingelangt : Datum) : Datum := eingelangt.plusTage zustimmungsfristTage

/-- Was der Landeshauptmann dem Bundeskanzler mitgeteilt hat. -/
inductive Mitteilung where
  /-- Nichts. -/
  | keine
  /-- Die Zustimmung wird verweigert (Datum der Mitteilung). -/
  | verweigert (am : Datum)
  /-- Das Land stimmt ausdrücklich zu. -/
  | ausdruecklich
  deriving DecidableEq, Repr

/-- Stand der Zustimmung eines Landes. -/
inductive Zustimmung where
  /-- Ausdrücklich erteilt. -/
  | ausdruecklich
  /-- Als erteilt geltend (Frist ohne rechtzeitige Verweigerung abgelaufen). -/
  | giltAlsErteilt
  /-- Rechtzeitig verweigert. -/
  | verweigert
  /-- Noch nicht entschieden, Frist läuft. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- Art 42a Satz 2: Die Zustimmung gilt als erteilt, wenn der Landeshauptmann nicht innerhalb von acht
    Wochen mitgeteilt hat, dass sie verweigert wird. Eine Verweigerung am letzten Tag der Frist ist
    rechtzeitig, eine danach nicht. `heute` ist der Prüftag.
    @key art42a/t1/satz2 -/
def zustimmungsstand (eingelangt heute : Datum) (m : Mitteilung) : Zustimmung :=
  match m with
  | .ausdruecklich => .ausdruecklich
  | .verweigert am =>
      if am.le (verweigerungSpaetestens eingelangt) then .verweigert else .giltAlsErteilt
  | .keine =>
      if heute.le (verweigerungSpaetestens eingelangt) then .ausstehend else .giltAlsErteilt

/-- Grenzfälle beidseitig: Eingelangt am 1. 3. 2026, Frist bis 26. 4. 2026. Verweigerung am 26. 4. ist
    rechtzeitig, am 27. 4. nicht; ohne Mitteilung gilt die Zustimmung ab dem 27. 4. als erteilt, davor ist
    sie ausstehend; die ausdrückliche Zustimmung gilt immer. -/
theorem zustimmungsstand_grenzen :
    zustimmungsstand ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (.verweigert ⟨2026, 4, 26⟩) = .verweigert ∧
    zustimmungsstand ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ (.verweigert ⟨2026, 4, 27⟩) = .giltAlsErteilt ∧
    zustimmungsstand ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ .keine = .ausstehend ∧
    zustimmungsstand ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ .keine = .giltAlsErteilt ∧
    zustimmungsstand ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .ausdruecklich = .ausdruecklich := by
  decide +kernel

/-- Art 42a Satz 1 und 3: Insoweit ein Gesetzesbeschluss der Zustimmung der Länder bedarf, darf er erst
    kundgemacht werden, wenn alle beteiligten Länder zugestimmt haben (ausdrücklich oder nach Fristablauf
    als erteilt geltend); vor Ablauf der Frist nur bei ausdrücklicher Zustimmung der beteiligten Länder.
    Ein Land mit verweigerter oder ausstehender Zustimmung sperrt die Kundmachung. Gemeint ist nur diese
    Voraussetzung; weitere Voraussetzungen der Kundmachung sind nicht Gegenstand.
    @key art42a/t1/satz1
    @key art42a/t1/satz3 -/
def kundmachungMoeglich (laender : List Zustimmung) : Bool :=
  laender.all (fun z => decide (z = .ausdruecklich ∨ z = .giltAlsErteilt))

/-- Ein verweigerndes oder ausstehendes Land sperrt die Kundmachung; sonst ist sie möglich. -/
theorem kundmachung_beispiele :
    kundmachungMoeglich [.ausdruecklich, .giltAlsErteilt] = true ∧
    kundmachungMoeglich [.ausdruecklich, .ausstehend] = false ∧
    kundmachungMoeglich [.ausdruecklich, .verweigert] = false ∧
    kundmachungMoeglich [] = true := by
  decide

/-- Jedes einzelne Land ist notwendig: Ist eines davon nicht zugestimmt, ist die Kundmachung gesperrt. -/
theorem kundmachung_braucht_jedes (l : List Zustimmung) (z : Zustimmung) (hz : z ∈ l)
    (h : z = .ausstehend ∨ z = .verweigert) : kundmachungMoeglich l = false := by
  simp only [kundmachungMoeglich, List.all_eq_false, decide_eq_true_eq]
  refine ⟨z, hz, ?_⟩
  rcases h with rfl | rfl <;> simp

/-- Ohne Sonderfall beruft der Bundespräsident die Bundesversammlung ein, mit einem Sonderfall nicht. -/
theorem einberufen_faelle :
    einberufenVomBundespraesidenten none = .ja ∧
    (∀ s, einberufenVomBundespraesidenten (some s) = .nein) := by
  exact ⟨rfl, fun _ => rfl⟩

end AustrianLawLean.BVG.BundesratVorsitz
