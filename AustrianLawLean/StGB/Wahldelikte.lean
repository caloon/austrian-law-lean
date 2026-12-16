import AustrianLawLean.StGB.Ehre

/-!
# Strafbare Handlungen bei Wahlen und Volksabstimmungen (§§ 262 bis 268 StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 262 (`NOR40173722`), § 263 (`NOR12029812`), § 264 (`NOR12029813`), § 265 (`NOR40173723`), § 265a (`NOR40254291`), § 266 (`NOR40136990`), § 267 (`NOR12029816`), § 268 (`NOR12029817`).
Strafrahmen und Ergebnistyp sind in diesem Modul bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die allgemeinen Bausteine des Allgemeinen Teils und die Begriffe des § 261 (Wahl, Volksabstimmung) stehen in anderen Paketen und werden hier nur im Text genannt.

Zitate:
* **§ 262 StGB:** „Wer einen anderen mit Gewalt oder durch gefährliche Drohung nötigt oder hindert, überhaupt oder in einem bestimmten Sinn zu wählen oder zu stimmen, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen, unter den Voraussetzungen des § 106 jedoch mit den dort bezeichneten Strafen zu bestrafen.“ […] „Wer einen anderen auf andere Weise als durch Nötigung an der Ausübung seines Wahl- oder Stimmrechts hindert, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 263 StGB:** „Wer durch Täuschung über Tatsachen bewirkt oder zu bewirken versucht, daß ein anderer bei der Stimmabgabe über den Inhalt seiner Erklärung irrt oder gegen seinen Willen eine ungültige Stimme abgibt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer durch Täuschung über einen die Durchführung der Wahl oder Volksabstimmung betreffenden Umstand bewirkt oder zu bewirken versucht, daß ein anderer die Stimmabgabe unterläßt.“
* **§ 264 StGB:** „Wer öffentlich eine falsche Nachricht über einen Umstand, der geeignet ist, Wahl- oder Stimmberechtigte von der Stimmabgabe abzuhalten oder zur Ausübung des Wahl- oder Stimmrechts in einem bestimmten Sinn zu veranlassen, zu einer Zeit verbreitet, da eine Gegenäußerung nicht mehr wirksam verbreitet werden kann, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „Wer sich dabei einer falschen oder verfälschten Urkunde bedient, um die falsche Nachricht glaubwürdig erscheinen zu lassen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 265 StGB:** „Wer einem Wahl- oder Stimmberechtigten ein Entgelt anbietet, verspricht oder gewährt, damit er in einem bestimmten Sinn oder damit er nicht oder nicht in einem bestimmten Sinn wähle oder stimme, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ […] „Ebenso ist ein Wahl- oder Stimmberechtigter zu bestrafen, der dafür, daß er in einem bestimmten Sinn, oder dafür, daß er nicht oder nicht in einem bestimmten Sinn wähle oder stimme, ein Entgelt fordert, annimmt oder sich versprechen läßt.“
* **§ 265a StGB:** „Wer im Zusammenhang mit einer Wahl zum Nationalrat, zu einem Landtag oder zum Europäischen Parlament als Verantwortlicher einer wahlwerbenden Partei für die Einflussnahme auf die Zuteilung eines Mandats an einen Bewerber für sich oder einen Dritten ein Entgelt fordert, annimmt oder sich versprechen lässt, ist, sofern es tatsächlich zur Angelobung des Bewerbers oder zur Einnahme des Sitzes durch diesen gekommen ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer im Zusammenhang mit einer Wahl nach Abs. 1 einem Verantwortlichen einer wahlwerbenden Partei für die Einflussnahme auf die Zuteilung eines Mandats an einen Bewerber ein Entgelt für ihn oder einen Dritten anbietet, verspricht oder gewährt, sofern es tatsächlich zur Angelobung des Bewerbers oder zur Einnahme des Sitzes durch diesen gekommen ist.“ […] „Wer die Tat in Bezug auf einen 50 000 Euro übersteigenden Wert des Entgelts begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ […] „Zusagen, Vereinbarungen oder Leistungen betreffend zulässige Parteispenden nach den bundes- und landesgesetzlich normierten Spendenregelungen, die Übernahme von Wahlwerbungsaufwendungen für die eigene Person, Parteiabgaben, aussichtsreichere Listenplätze für unterlegene Bewerber und vergleichbare Zusagen, Vereinbarungen oder Leistungen sind nicht rechtswidrig.“ […] „Der Täter ist nach den vorstehenden Absätzen nur dann zu bestrafen, wenn die Tat nicht nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“
* **§ 266 StGB:** „Wer, ohne wahl- oder stimmberechtigt zu sein, oder namens eines anderen ohne oder gegen dessen Auftrag unzulässigerweise wählt oder stimmt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“ […] „Wer das Ergebnis einer Wahl oder Volksabstimmung fälscht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 267 StGB:** „Wer mit Gewalt oder durch gefährliche Drohung eine Wahl, eine Volksabstimmung oder die Feststellung oder Verkündung ihrer Ergebnisse verhindert oder absichtlich stört, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 268 StGB:** „Wer einer dem Schutz des Wahl- oder Abstimmungsgeheimnisses dienenden Vorschrift in der Absicht zuwiderhandelt, sich oder einem anderen Kenntnis davon zu verschaffen, wie jemand gewählt oder gestimmt hat, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, jeweils die ersten zehn Treffer je Paragraph: § 262 (1 Treffer), § 263 (1), § 264 (0), § 265 (0), § 265a (0), § 266 (2), § 267 (0), § 268 (1). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0094499 (§ 262; betrifft den Anklagerahmen bei wiederholten Diebstählen, mit Wahlbehinderung ohne Berührung).
* **§ 263, OGH RS0093208** (`ECLI:AT:OGH0002:1980:RS0093208`, 2011-07-14): »Eine Täuschung (im Sinne des § 146 StGB) als Einwirkung auf das Vorstellungsbild eines anderen kann nur gegenüber physischen Personen stattfinden.« Der Rechtssatz betrifft § 146 und wird für § 263 nur als **Analogie** übernommen (Tatsache `gegenueberNatuerlicherPerson`).
* **§ 266, OGH RS0095686** (`ECLI:AT:OGH0002:1985:RS0095686`, 2016-03-07): »Bei Wahlmanipulationen, welche ein Beamter (Mitglied bzw Vorsitzender einer Wahlbehörde) als Organ in Vollziehung der Gesetze vornimmt, geht § 302 Abs 1 StGB als eine speziell für Beamte erlassene Vorschrift dem mit einer milderen Strafe bedrohten (allenfalls konkurrierenden) Tatbestand der Fälschung bei einer Wahl oder Volksabstimmung nach § 266 StGB vor.« Im Modell als Ausgang `verdraengt`.
* **§ 266, OGH RS0095685** (`ECLI:AT:OGH0002:1992:RS0095685`, 1992-11-24): »Die Meinung, ermächtigt zu sein, für jemand anderen die Unterschrift leisten zu dürfen, bedeutet nicht, von dieser Person auch zur Unterschrift beauftragt zu sein.« Der Rechtssatz wendet § 266 Abs 1 auf das Unterschreiben eines Wahlvorschlags an (§ 261 Abs 2, hier nicht modelliert); im Modell ist der fehlende Auftrag ein eigenes Merkmal.
* **§ 268, OGH RS0095687** (`ECLI:AT:OGH0002:1982:RS0095687`, 1985-10-22): »§ 268 StGB wird durch den speziell für Beamte erlassenen Tatbestand des § 310 StGB verdrängt.« Im Modell als Ausgang `verdraengt`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 264 Abs 2 sagt „dabei“: Das Modell liest ihn als Qualifikation des Abs 1 (gleiche Merkmale plus Urkunde, höherer Rahmen ohne Geldstrafe); ob er ein selbständiger Tatbestand ist, sagt der Text nicht.
* § 266 Abs 1: „unzulässigerweise“ steht nach beiden Alternativen (ohne Berechtigung; namens eines anderen ohne oder gegen Auftrag). Das Modell fordert es für beide.
* § 262 Abs 1 verweist für die schwere Nötigung auf „den dort bezeichneten Strafen“ des § 106; der Rahmen des § 106 ist hier ein Parameter.

## Befunde

* **Wahlbehinderung (`wahlbehinderung_abs1_grenzen`, `wahlbehinderung_schwere_noetigung`):** Abs 1 bis ein Jahr oder 720 Tagessätze, Abs 2 bis sechs Monate oder 360 Tagessätze; bei den Voraussetzungen des § 106 gilt dessen Rahmen (Parameter). Bleibt offen, ob sie vorliegen, steht die Strafbarkeit fest, der Rahmen nicht (`wahlbehinderung_rahmen_offen`).
* **Offen ist nie straflos (`wahlbehinderung_offen_nie_straflos`, `taeuschung_offen_nie_straflos`):** Ohne Eingaben bleibt das Ergebnis offen; ein feststehendes Nein bei einem Merkmal schlägt jedes Offen (`wahlbehinderung_nein_schlaegt_offen`, `taeuschung_keine_person_kein_tatbestand`).
* **Täuschung bei der Wahl (`taeuschung_abs2_genuegt`):** Abs 1 und Abs 2 haben denselben Rahmen; es genügt, den Erfolg zu versuchen.
* **Falsche Nachricht (`nachricht_rahmen_grenzen`, `nachricht_urkunde_hebt_rahmen`):** Mit Urkunde bis drei Jahre ohne Geldstrafe, sonst bis sechs Monate oder 360 Tagessätze.
* **Wahlbestechung (`bestechung_rahmen_grenzen`):** Beide Seiten (Abs 1 geben, Abs 2 nehmen) haben denselben Rahmen; das Modell unterscheidet die Seiten nicht.
* **Mandatskauf (`mandatskauf_wertgrenze`, `mandatskauf_abs4_schlaegt`, `mandatskauf_abs5_verdraengt`):** Die Wertgrenze von 50 000 Euro (5 000 000 Cent) ist beidseitig geprüft: bei genau 50 000 Euro gilt der Grundrahmen (bis zwei Jahre), erst darüber der des Abs 3 (sechs Monate bis fünf Jahre). Ohne Angabe des Werts ist der Rahmen offen. Die Tat ist nur strafbar, wenn es tatsächlich zur Angelobung oder Sitzeinnahme gekommen ist (`mandatskauf_ohne_angelobung_nicht_nein`: ein Nein auf diese Bedingung macht den Tatbestand zum Nein, ein offenes nie).
* **Fälschung und Geheimnis (`faelschung_verdraengt_durch_302`, `geheimnis_verdraengt_durch_310`):** Handelt der Täter als Beamter in Vollziehung der Gesetze, geht § 302 beziehungsweise § 310 vor (RS0095686, RS0095687); dieses Modul sagt dann nur „verdrängt“.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; ob sie vorliegen, nennt der Aufrufer (Annahme dort, wo der Leser das Ergebnis liest).
* Sind bei § 262 Abs 1 und Abs 2 beide Merkmale bejaht, gilt Abs 1 (Abs 2 setzt „auf andere Weise als durch Nötigung“ voraus).
* Bei § 266 Abs 1 und Abs 2 zugleich gilt der strengere Rahmen des Abs 2.

## Nicht modelliert

* § 261 (Begriff der Wahl und Volksabstimmung, Gleichstellung des Unterschreibens eines Wahlvorschlags) und die Wahlrechtsvorschriften außerhalb des StGB.
* Rechtswidrigkeit, Schuld, Versuch und Beteiligung im Einzelnen (Allgemeiner Teil), Strafzumessung und Tagessatzhöhe; Konkurrenzen außer den beiden Verdrängungen.
* Der Inhalt der „zulässigen“ Leistungen des § 265a Abs 4 im Einzelnen (nach den Spendenregelungen); das Modell nimmt das Ergebnis als Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262 bis 268 StGB (Wahlbehinderung, Täuschung, falsche Nachricht, Wahlbestechung, Mandatskauf, Wahlfälschung, Verhinderung, Wahlgeheimnis) als Kleene-Prüfung mit Offen-Ausgang; Wertgrenze 5 000 000 Cent; Verdrängung durch §§ 302 und 310 | `wahlbehinderung_abs1_grenzen`, `mandatskauf_wertgrenze`, `mandatskauf_abs5_verdraengt`, `faelschung_verdraengt_durch_302`

namespace AustrianLawLean.StGB.Wahldelikte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände. -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Tatbestand ist erfüllt, aber welcher Rahmen gilt, steht nicht fest. -/
  | tatbestandRahmenOffen
  /-- Die Tat ist nicht rechtswidrig (Rechtfertigung durch das Gesetz selbst). -/
  | nichtRechtswidrig
  /-- Eine speziellere oder strengere Bestimmung geht vor (Subsidiarität, Spezialität). -/
  | verdraengt
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatbestand erfüllt, `ja` / `nein` / `offen` auf das Ergebnis abgebildet. -/
def ausTatbestand (tb : Wertung) (r : Strafrahmen) : Ergebnis :=
  match tb with
  | .ja => .tatbestandErfuellt r
  | .nein => .keinTatbestand
  | .offen => .offen

/-- Verdrängung durch eine speziellere Bestimmung (Wertung `v`): Steht der Tatbestand nicht erfüllt fest, bleibt es dabei; sonst `ja` verdrängt, `nein` lässt das Ergebnis, `offen` bleibt offen. -/
def Ergebnis.verdraengtDurch (v : Wertung) (e : Ergebnis) : Ergebnis :=
  match e, v with
  | .keinTatbestand, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-! ### § 262: Wahlbehinderung -/

/-- § 262 Abs 1: bis zu einem Jahr oder 720 Tagessätzen. -/
def rahmen262Abs1 : Strafrahmen := ⟨0, 12, some 720⟩

/-- § 262 Abs 2: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen262Abs2 : Strafrahmen := ⟨0, 6, some 360⟩

/-- Die Wahlbehinderung. Jede Wertung ist ein Parameter mit der Voreinstellung `offen`.
    @key p262/abs1, p262/abs2 -/
structure Wahlbehinderung where
  /-- Abs 1: Nötigt oder hindert der Täter einen anderen mit Gewalt oder durch gefährliche Drohung, überhaupt oder in einem bestimmten Sinn zu wählen oder zu stimmen? -/
  noetigtOderHindert : Wertung := .offen
  /-- Abs 1 letzter Halbsatz: Liegen die Voraussetzungen des § 106 (schwere Nötigung) vor? -/
  schwereNoetigung : Wertung := .offen
  /-- Abs 2: Hindert der Täter einen anderen auf andere Weise als durch Nötigung an der Ausübung seines Wahl- oder Stimmrechts? -/
  hindertAufAndereWeise : Wertung := .offen

/-- Prüfung des § 262. `rahmen106` ist der Rahmen, den § 106 für die schwere Nötigung bezeichnet („den dort bezeichneten Strafen“; hier Parameter).
    Abs 1 geht vor; Abs 2 gilt nur, wenn Abs 1 nicht vorliegt.
    @key p262/abs1, p262/abs2 -/
def Wahlbehinderung.beurteile (w : Wahlbehinderung) (rahmen106 : Strafrahmen) : Ergebnis :=
  match w.noetigtOderHindert, w.hindertAufAndereWeise with
  | .ja, _ =>
    match w.schwereNoetigung with
    | .ja => .tatbestandErfuellt rahmen106
    | .nein => .tatbestandErfuellt rahmen262Abs1
    | .offen => .tatbestandRahmenOffen
  | .nein, .ja => .tatbestandErfuellt rahmen262Abs2
  | .nein, .nein => .keinTatbestand
  | .offen, .ja => .tatbestandRahmenOffen
  | _, _ => .offen

/-- **Satz (Grenzen beidseitig):** Abs 1: zwölf Monate und 720 Tagessätze liegen im Rahmen, ein Monat und ein Tagessatz mehr nicht; ebenso Abs 2 mit sechs Monaten und 360 Tagessätzen; Abs 1 ist schwerer. -/
theorem wahlbehinderung_abs1_grenzen :
    rahmen262Abs1.zulaessig 12 = true ∧ rahmen262Abs1.zulaessig 13 = false ∧
    rahmen262Abs1.geldstrafeZulaessig 720 = true ∧ rahmen262Abs1.geldstrafeZulaessig 721 = false ∧
    rahmen262Abs2.zulaessig 6 = true ∧ rahmen262Abs2.zulaessig 7 = false ∧
    rahmen262Abs2.geldstrafeZulaessig 360 = true ∧ rahmen262Abs2.geldstrafeZulaessig 361 = false ∧
    rahmen262Abs2.bisMonaten < rahmen262Abs1.bisMonaten := by
  decide

/-- **Satz (§ 106 ersetzt den Rahmen):** Bei bejahter schwerer Nötigung gilt der übergebene Rahmen, sonst der des Abs 1. -/
theorem wahlbehinderung_schwere_noetigung (r : Strafrahmen) :
    Wahlbehinderung.beurteile { noetigtOderHindert := .ja, schwereNoetigung := .ja } r = .tatbestandErfuellt r ∧
    Wahlbehinderung.beurteile { noetigtOderHindert := .ja, schwereNoetigung := .nein } r = .tatbestandErfuellt rahmen262Abs1 := by
  exact ⟨rfl, rfl⟩

/-- **Satz (Rahmen offen):** Steht die Nötigung fest, aber nicht, ob § 106 vorliegt, steht die Strafbarkeit fest und der Rahmen nicht. -/
theorem wahlbehinderung_rahmen_offen (r : Strafrahmen) :
    Wahlbehinderung.beurteile { noetigtOderHindert := .ja } r = .tatbestandRahmenOffen := rfl

/-- **Satz (Abs 2):** Ohne Nötigung, aber mit Hinderung auf andere Weise gilt der Rahmen des Abs 2. -/
theorem wahlbehinderung_abs2 (r : Strafrahmen) :
    Wahlbehinderung.beurteile { noetigtOderHindert := .nein, hindertAufAndereWeise := .ja } r = .tatbestandErfuellt rahmen262Abs2 := rfl

/-- **Satz (nichts angegeben):** Ohne jede Eingabe ist das Ergebnis offen, nie „kein Tatbestand“. -/
theorem wahlbehinderung_offen_nie_straflos (r : Strafrahmen) :
    Wahlbehinderung.beurteile {} r = .offen := rfl

/-- **Satz (Nein schlägt Offen):** Stehen beide Alternativen als nicht gegeben fest, ist der Tatbestand nicht erfüllt, auch wenn die Frage des § 106 offen ist. -/
theorem wahlbehinderung_nein_schlaegt_offen (r : Strafrahmen) :
    Wahlbehinderung.beurteile { noetigtOderHindert := .nein, hindertAufAndereWeise := .nein } r = .keinTatbestand := rfl

/-! ### § 263: Täuschung bei einer Wahl oder Volksabstimmung -/

/-- § 263: bis zu sechs Monaten oder 360 Tagessätzen (Abs 1 und Abs 2 gleich). -/
def rahmen263 : Strafrahmen := ⟨0, 6, some 360⟩

/-- Die Täuschung bei einer Wahl oder Volksabstimmung.
    @key p263/abs1, p263/abs2 -/
structure TaeuschungBeiWahl where
  /-- Abs 1: Täuscht der Täter über Tatsachen? -/
  taeuschungUeberTatsachen : Wertung := .offen
  /-- Abs 1, erste Alternative: Bewirkt oder versucht er zu bewirken, dass der andere bei der Stimmabgabe über den Inhalt seiner Erklärung irrt? -/
  irrtumUeberInhalt : Wertung := .offen
  /-- Abs 1, zweite Alternative: Bewirkt oder versucht er zu bewirken, dass der andere gegen seinen Willen eine ungültige Stimme abgibt? -/
  ungueltigeStimme : Wertung := .offen
  /-- Abs 2: Täuscht der Täter über einen die Durchführung der Wahl oder Volksabstimmung betreffenden Umstand? -/
  taeuschungUeberUmstand : Wertung := .offen
  /-- Abs 2: Bewirkt oder versucht er zu bewirken, dass der andere die Stimmabgabe unterlässt? -/
  stimmabgabeUnterlassen : Wertung := .offen
  /-- Tatsache: Richtet sich die Einwirkung auf eine natürliche Person (Täuschung kann nur gegenüber physischen Personen stattfinden; Analogie zu RS0093208)? -/
  gegenueberNatuerlicherPerson : Bool

/-- Der Tatbestand: Abs 1 oder Abs 2, jeweils Täuschung und (versuchter) Erfolg, gegenüber einer natürlichen Person.
    @key p263/abs1, p263/abs2 -/
def TaeuschungBeiWahl.tatbestand (t : TaeuschungBeiWahl) : Wertung :=
  und (ofBool t.gegenueberNatuerlicherPerson)
    (oder (und t.taeuschungUeberTatsachen (oder t.irrtumUeberInhalt t.ungueltigeStimme))
          (und t.taeuschungUeberUmstand t.stimmabgabeUnterlassen))

/-- Prüfung des § 263.
    @key p263/abs1, p263/abs2 -/
def TaeuschungBeiWahl.beurteile (t : TaeuschungBeiWahl) : Ergebnis :=
  ausTatbestand t.tatbestand rahmen263

/-- **Satz (Grenzen beidseitig):** Sechs Monate und 360 Tagessätze liegen im Rahmen, mehr nicht. -/
theorem taeuschung_rahmen_grenzen :
    rahmen263.zulaessig 6 = true ∧ rahmen263.zulaessig 7 = false ∧
    rahmen263.geldstrafeZulaessig 360 = true ∧ rahmen263.geldstrafeZulaessig 361 = false := by
  decide

/-- **Satz (Abs 2 genügt):** Täuschung über einen Durchführungsumstand mit (versuchter) Wirkung auf das Unterlassen der Stimmabgabe erfüllt den Tatbestand allein. -/
theorem taeuschung_abs2_genuegt :
    ({ taeuschungUeberUmstand := .ja, stimmabgabeUnterlassen := .ja, gegenueberNatuerlicherPerson := true } : TaeuschungBeiWahl).beurteile
      = .tatbestandErfuellt rahmen263 := rfl

/-- **Satz (Abs 1 genügt):** Ebenso Abs 1 allein. -/
theorem taeuschung_abs1_genuegt :
    ({ taeuschungUeberTatsachen := .ja, irrtumUeberInhalt := .ja, gegenueberNatuerlicherPerson := true } : TaeuschungBeiWahl).beurteile
      = .tatbestandErfuellt rahmen263 ∧
    ({ taeuschungUeberTatsachen := .ja, irrtumUeberInhalt := .nein, ungueltigeStimme := .ja, gegenueberNatuerlicherPerson := true } : TaeuschungBeiWahl).beurteile
      = .tatbestandErfuellt rahmen263 := ⟨rfl, rfl⟩

/-- **Satz (keine natürliche Person):** Wirkt die Täuschung nicht auf eine natürliche Person, ist der Tatbestand nicht erfüllt, auch wenn alle anderen Merkmale offen sind (Nein schlägt Offen; Analogie zu RS0093208). -/
theorem taeuschung_keine_person_kein_tatbestand :
    ({ gegenueberNatuerlicherPerson := false } : TaeuschungBeiWahl).beurteile = .keinTatbestand := rfl

/-- **Satz (offen ist nicht straflos):** Mit natürlicher Person, aber ohne weitere Angaben, ist das Ergebnis offen. -/
theorem taeuschung_offen_nie_straflos :
    ({ gegenueberNatuerlicherPerson := true } : TaeuschungBeiWahl).beurteile = .offen := rfl

/-- **Satz (nur ein Teil der Merkmale):** Täuschung ohne (versuchte) Wirkung und ohne zweite Alternative ist nicht strafbar nach Abs 1. -/
theorem taeuschung_ohne_erfolg :
    ({ taeuschungUeberTatsachen := .ja, irrtumUeberInhalt := .nein, ungueltigeStimme := .nein, taeuschungUeberUmstand := .nein,
       gegenueberNatuerlicherPerson := true } : TaeuschungBeiWahl).beurteile = .keinTatbestand := rfl

/-! ### § 264: Verbreitung falscher Nachrichten bei einer Wahl oder Volksabstimmung -/

/-- § 264 Abs 1: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen264Abs1 : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 264 Abs 2: bis zu drei Jahren, ohne Geldstrafe. -/
def rahmen264Abs2 : Strafrahmen := ⟨0, 36, none⟩

/-- Die Verbreitung einer falschen Nachricht bei einer Wahl.
    @key p264/abs1, p264/abs2 -/
structure FalscheNachrichtBeiWahl where
  /-- Wird die Nachricht öffentlich verbreitet? -/
  oeffentlichVerbreitet : Wertung := .offen
  /-- Ist die Nachricht falsch? -/
  nachrichtFalsch : Wertung := .offen
  /-- Betrifft sie einen Umstand, der geeignet ist, Wahl- oder Stimmberechtigte von der Stimmabgabe abzuhalten oder zur Ausübung in einem bestimmten Sinn zu veranlassen? -/
  umstandGeeignet : Wertung := .offen
  /-- Geschieht das zu einer Zeit, da eine Gegenäußerung nicht mehr wirksam verbreitet werden kann? -/
  gegenaeusserungNichtMehrWirksam : Wertung := .offen
  /-- Abs 2: Bedient sich der Täter dabei einer falschen oder verfälschten Urkunde, um die Nachricht glaubwürdig erscheinen zu lassen? -/
  urkundeVerwendet : Wertung := .offen

/-- Der Grundtatbestand des Abs 1.
    @key p264/abs1 -/
def FalscheNachrichtBeiWahl.grundtatbestand (n : FalscheNachrichtBeiWahl) : Wertung :=
  und (und n.oeffentlichVerbreitet n.nachrichtFalsch) (und n.umstandGeeignet n.gegenaeusserungNichtMehrWirksam)

/-- Prüfung des § 264: Abs 2 baut als Qualifikation auf Abs 1 auf („dabei“).
    @key p264/abs1, p264/abs2 -/
def FalscheNachrichtBeiWahl.beurteile (n : FalscheNachrichtBeiWahl) : Ergebnis :=
  match n.grundtatbestand with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match n.urkundeVerwendet with
    | .ja => .tatbestandErfuellt rahmen264Abs2
    | .nein => .tatbestandErfuellt rahmen264Abs1
    | .offen => .tatbestandRahmenOffen

/-- **Satz (Grenzen beidseitig):** Abs 1: sechs Monate und 360 Tagessätze; Abs 2: drei Jahre, keine Geldstrafe. -/
theorem nachricht_rahmen_grenzen :
    rahmen264Abs1.zulaessig 6 = true ∧ rahmen264Abs1.zulaessig 7 = false ∧
    rahmen264Abs1.geldstrafeZulaessig 360 = true ∧ rahmen264Abs1.geldstrafeZulaessig 361 = false ∧
    rahmen264Abs2.zulaessig 36 = true ∧ rahmen264Abs2.zulaessig 37 = false ∧
    rahmen264Abs2.geldstrafeZulaessig 1 = false := by
  decide

/-- Beispiel: alle Merkmale des Abs 1 bejaht. -/
def musterNachricht : FalscheNachrichtBeiWahl :=
  { oeffentlichVerbreitet := .ja, nachrichtFalsch := .ja, umstandGeeignet := .ja, gegenaeusserungNichtMehrWirksam := .ja }

/-- **Satz (Urkunde hebt den Rahmen):** Mit Urkunde gilt Abs 2, ohne Urkunde Abs 1, bei offener Urkundenfrage steht der Rahmen nicht fest. -/
theorem nachricht_urkunde_hebt_rahmen :
    { musterNachricht with urkundeVerwendet := .ja }.beurteile = .tatbestandErfuellt rahmen264Abs2 ∧
    { musterNachricht with urkundeVerwendet := .nein }.beurteile = .tatbestandErfuellt rahmen264Abs1 ∧
    musterNachricht.beurteile = .tatbestandRahmenOffen := by
  decide

/-- **Satz (Gegenäußerung noch möglich):** Kann eine Gegenäußerung noch wirksam verbreitet werden, ist § 264 nicht erfüllt, auch mit Urkunde. -/
theorem nachricht_gegenaeusserung_moeglich :
    { musterNachricht with gegenaeusserungNichtMehrWirksam := .nein, urkundeVerwendet := .ja }.beurteile = .keinTatbestand := rfl

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem nachricht_offen_nie_straflos : ({} : FalscheNachrichtBeiWahl).beurteile = .offen := rfl

/-! ### §§ 265, 265a: Bestechung und Mandatskauf -/

/-- § 265: bis zu einem Jahr oder 720 Tagessätzen (Abs 1 und Abs 2). -/
def rahmen265 : Strafrahmen := ⟨0, 12, some 720⟩

/-- Die Bestechung bei einer Wahl, aus Sicht des Gebenden (Abs 1) oder des Nehmenden (Abs 2); beide haben denselben Rahmen („Ebenso“).
    @key p265/abs1, p265/abs2 -/
structure WahlBestechung where
  /-- Die Handlung: Abs 1 Entgelt anbieten, versprechen oder gewähren; Abs 2 Entgelt fordern, annehmen oder sich versprechen lassen. -/
  entgeltHandlung : Wertung := .offen
  /-- Wahl- oder Stimmberechtigter (Abs 1 der Empfänger, Abs 2 der Täter). -/
  wahlOderStimmberechtigter : Wertung := .offen
  /-- Das Entgelt gilt dem Wählen oder Stimmen in einem bestimmten Sinn oder dem Nichtwählen oder Nichtstimmen (in einem bestimmten Sinn). -/
  gegenleistungWahlverhalten : Wertung := .offen

/-- Prüfung des § 265.
    @key p265/abs1, p265/abs2 -/
def WahlBestechung.beurteile (b : WahlBestechung) : Ergebnis :=
  ausTatbestand (und b.entgeltHandlung (und b.wahlOderStimmberechtigter b.gegenleistungWahlverhalten)) rahmen265

/-- **Satz (Grenzen beidseitig):** Zwölf Monate und 720 Tagessätze liegen im Rahmen, mehr nicht. -/
theorem bestechung_rahmen_grenzen :
    rahmen265.zulaessig 12 = true ∧ rahmen265.zulaessig 13 = false ∧
    rahmen265.geldstrafeZulaessig 720 = true ∧ rahmen265.geldstrafeZulaessig 721 = false := by
  decide

/-- **Satz (alle Merkmale):** Sind alle drei Merkmale bejaht, ist der Tatbestand erfüllt; fehlt eines (Nein), nicht, auch bei offenen anderen. -/
theorem bestechung_merkmale :
    ({ entgeltHandlung := .ja, wahlOderStimmberechtigter := .ja, gegenleistungWahlverhalten := .ja } : WahlBestechung).beurteile
      = .tatbestandErfuellt rahmen265 ∧
    ({ wahlOderStimmberechtigter := .nein } : WahlBestechung).beurteile = .keinTatbestand ∧
    ({} : WahlBestechung).beurteile = .offen := by
  decide

/-- § 265a Abs 1 und 2: bis zu zwei Jahren. -/
def rahmen265aGrund : Strafrahmen := ⟨0, 24, none⟩

/-- § 265a Abs 3: sechs Monate bis zu fünf Jahren, wenn der Wert des Entgelts 50 000 Euro übersteigt. -/
def rahmen265aAbs3 : Strafrahmen := ⟨6, 60, none⟩

/-- Die Wahlen, für die § 265a gilt: Nationalrat, Landtag, Europäisches Parlament. -/
inductive Wahl where
  | nationalrat
  | landtag
  | europaparlament
  /-- Jede andere Wahl (etwa Gemeinderat, Bundespräsident): vom Wortlaut des Abs 1 nicht genannt. -/
  | andere
  deriving DecidableEq, Repr

/-- Gilt § 265a für diese Wahl? Geschlossene Aufzählung des Abs 1.
    @key p265a/abs1, p265a/abs2 -/
def Wahl.erfasst : Wahl → Bool
  | .andere => false
  | _ => true

/-- Grenze des Abs 3 in Cent: 50 000 Euro. -/
def grenzeAbs3Cent : Nat := 5000000

/-- Übersteigt der Wert des Entgelts 50 000 Euro (Cent)? „Übersteigend“: genau 50 000 Euro genügt nicht.
    @key p265a/abs3 -/
def wertUeberGrenze (cent : Nat) : Bool := decide (grenzeAbs3Cent < cent)

/-- Der Mandatskauf (Abs 1 Nehmen, Abs 2 Geben; „Ebenso“).
    @key p265a/abs1, p265a/abs2, p265a/abs3, p265a/abs4, p265a/abs5 -/
structure Mandatskauf where
  /-- Die Wahl (Tatsache). -/
  wahl : Wahl
  /-- Verantwortlicher einer wahlwerbenden Partei (Abs 1 der Täter, Abs 2 der Empfänger)? -/
  verantwortlicherBeteiligt : Wertung := .offen
  /-- Entgelt (fordern, annehmen, sich versprechen lassen beziehungsweise anbieten, versprechen, gewähren) für die Einflussnahme auf die Zuteilung eines Mandats? -/
  entgeltFuerEinflussAufMandat : Wertung := .offen
  /-- Objektive Bedingung der Strafbarkeit: Ist es tatsächlich zur Angelobung des Bewerbers oder zur Einnahme des Sitzes gekommen? -/
  angelobungOderSitz : Wertung := .offen
  /-- Wert des Entgelts in Cent (`none`: nicht bekannt). -/
  entgeltWertCent : Option Nat := none
  /-- Abs 4: Handelt es sich um zulässige Parteispenden, Wahlwerbungsaufwendungen für die eigene Person, Parteiabgaben, aussichtsreichere Listenplätze oder vergleichbare Leistungen? -/
  zulaessigeLeistung : Wertung := .offen
  /-- Abs 5: Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht? -/
  strengerBedroht : Wertung := .offen

/-- Der Tatbestand der Abs 1 und 2 samt Bedingung der Strafbarkeit.
    @key p265a/abs1, p265a/abs2 -/
def Mandatskauf.tatbestand (m : Mandatskauf) : Wertung :=
  und (ofBool m.wahl.erfasst)
    (und m.verantwortlicherBeteiligt (und m.entgeltFuerEinflussAufMandat m.angelobungOderSitz))

/-- Der Rahmen: Abs 3 über 50 000 Euro, sonst Abs 1 und 2; ohne Wert steht der Rahmen nicht fest.
    @key p265a/abs3 -/
def Mandatskauf.rahmen (m : Mandatskauf) : Option Strafrahmen :=
  match m.entgeltWertCent with
  | none => none
  | some c => some (if wertUeberGrenze c then rahmen265aAbs3 else rahmen265aGrund)

/-- Prüfung des § 265a: Abs 4 (nicht rechtswidrig) und Abs 5 (Subsidiarität) vor dem Rahmen.
    @key p265a/abs1, p265a/abs2, p265a/abs3, p265a/abs4, p265a/abs5 -/
def Mandatskauf.beurteile (m : Mandatskauf) : Ergebnis :=
  match m.tatbestand with
  | .nein => .keinTatbestand
  | tb =>
    match m.zulaessigeLeistung, m.strengerBedroht with
    | .ja, _ => .nichtRechtswidrig
    | .nein, .ja => .verdraengt
    | .nein, .nein =>
      match tb with
      | .ja =>
        match m.rahmen with
        | some r => .tatbestandErfuellt r
        | none => .tatbestandRahmenOffen
      | _ => .offen
    | _, _ => .offen

/-- Beispiel: Tatbestand voll erfüllt, Ausnahmen verneint, Wert in Cent angegeben. -/
def musterMandat (cent : Nat) : Mandatskauf :=
  { wahl := .nationalrat, verantwortlicherBeteiligt := .ja, entgeltFuerEinflussAufMandat := .ja, angelobungOderSitz := .ja,
    entgeltWertCent := some cent, zulaessigeLeistung := .nein, strengerBedroht := .nein }

/-- **Satz (Grenzen beidseitig):** Grundrahmen: 24 Monate, keine Geldstrafe; Abs 3: sechs Monate Mindeststrafe (fünf Monate liegen darunter), 60 Monate Höchststrafe. -/
theorem mandatskauf_rahmen_grenzen :
    rahmen265aGrund.zulaessig 24 = true ∧ rahmen265aGrund.zulaessig 25 = false ∧
    rahmen265aAbs3.zulaessig 6 = true ∧ rahmen265aAbs3.zulaessig 5 = false ∧
    rahmen265aAbs3.zulaessig 60 = true ∧ rahmen265aAbs3.zulaessig 61 = false ∧
    rahmen265aGrund.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Wertgrenze beidseitig):** Genau 50 000 Euro (5 000 000 Cent) übersteigen die Grenze nicht, ein Cent mehr schon. -/
theorem mandatskauf_wertgrenze :
    wertUeberGrenze 5000000 = false ∧ wertUeberGrenze 5000001 = true ∧
    (musterMandat 5000000).beurteile = .tatbestandErfuellt rahmen265aGrund ∧
    (musterMandat 5000001).beurteile = .tatbestandErfuellt rahmen265aAbs3 := by
  decide

/-- **Satz (Wert unbekannt):** Ohne Wert steht die Strafbarkeit fest, der Rahmen nicht. -/
theorem mandatskauf_wert_unbekannt :
    { musterMandat 0 with entgeltWertCent := none }.beurteile = .tatbestandRahmenOffen := rfl

/-- **Satz (andere Wahl):** Bei einer Wahl, die Abs 1 nicht nennt, ist § 265a nicht erfüllt, auch wenn alle Merkmale sonst bejaht sind. -/
theorem mandatskauf_andere_wahl :
    { musterMandat 0 with wahl := .andere }.beurteile = .keinTatbestand := rfl

/-- **Satz (Bedingung der Strafbarkeit):** Steht fest, dass es nicht zur Angelobung oder Sitzeinnahme gekommen ist, ist der Tatbestand nicht erfüllt; ist es offen, bleibt das Ergebnis offen. -/
theorem mandatskauf_ohne_angelobung_nicht_nein :
    { musterMandat 0 with angelobungOderSitz := .nein }.beurteile = .keinTatbestand ∧
    { musterMandat 0 with angelobungOderSitz := .offen }.beurteile = .offen := by
  decide

/-- **Satz (Abs 4 schlägt den Tatbestand):** Zulässige Leistungen sind nicht rechtswidrig, auch bei erfülltem Tatbestand und offener Subsidiarität. -/
theorem mandatskauf_abs4_schlaegt :
    { musterMandat 0 with zulaessigeLeistung := .ja }.beurteile = .nichtRechtswidrig ∧
    { musterMandat 0 with zulaessigeLeistung := .ja, strengerBedroht := .offen }.beurteile = .nichtRechtswidrig := by
  decide

/-- **Satz (Abs 5 verdrängt):** Ist die Tat strenger bedroht und Abs 4 verneint, wird § 265a verdrängt; sind beide Fragen offen, bleibt das Ergebnis offen. -/
theorem mandatskauf_abs5_verdraengt :
    { musterMandat 0 with strengerBedroht := .ja }.beurteile = .verdraengt ∧
    { musterMandat 0 with zulaessigeLeistung := .offen, strengerBedroht := .ja }.beurteile = .offen := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem mandatskauf_offen_nie_straflos :
    ({ wahl := .landtag } : Mandatskauf).beurteile = .offen := rfl

/-! ### § 266: Fälschung bei einer Wahl oder Volksabstimmung -/

/-- § 266 Abs 1: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen266Abs1 : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 266 Abs 2: bis zu drei Jahren, ohne Geldstrafe. -/
def rahmen266Abs2 : Strafrahmen := ⟨0, 36, none⟩

/-- Die Fälschung bei einer Wahl oder Volksabstimmung.
    @key p266/abs1, p266/abs2 -/
structure WahlFaelschung where
  /-- Abs 1: Wählt oder stimmt der Täter unzulässigerweise? -/
  waehltOderStimmtUnzulaessig : Wertung := .offen
  /-- Abs 1 erste Alternative: ohne wahl- oder stimmberechtigt zu sein. -/
  ohneBerechtigung : Wertung := .offen
  /-- Abs 1 zweite Alternative: namens eines anderen ohne oder gegen dessen Auftrag (RS0095685: die bloße Meinung, ermächtigt zu sein, ist kein Auftrag). -/
  namensAnderenOhneAuftrag : Wertung := .offen
  /-- Abs 2: Fälscht der Täter das Ergebnis einer Wahl oder Volksabstimmung? -/
  ergebnisGefaelscht : Wertung := .offen
  /-- RS0095686: Manipuliert ein Beamter (Mitglied oder Vorsitzender einer Wahlbehörde) als Organ in Vollziehung der Gesetze? Dann geht § 302 Abs 1 vor. -/
  beamterAlsOrgan : Wertung := .offen

/-- Der Tatbestand des Abs 1. -/
def WahlFaelschung.abs1 (f : WahlFaelschung) : Wertung :=
  und f.waehltOderStimmtUnzulaessig (oder f.ohneBerechtigung f.namensAnderenOhneAuftrag)

/-- Prüfung des § 266 ohne die Verdrängung: Abs 2 hat den strengeren Rahmen und geht vor, wenn er vorliegt.
    @key p266/abs1, p266/abs2 -/
def WahlFaelschung.ohneVerdraengung (f : WahlFaelschung) : Ergebnis :=
  match f.ergebnisGefaelscht, f.abs1 with
  | .ja, _ => .tatbestandErfuellt rahmen266Abs2
  | .nein, .ja => .tatbestandErfuellt rahmen266Abs1
  | .nein, .nein => .keinTatbestand
  | .offen, .ja => .tatbestandRahmenOffen
  | _, _ => .offen

/-- Prüfung des § 266 samt Verdrängung durch § 302 Abs 1 (RS0095686).
    @key p266/abs1, p266/abs2 -/
def WahlFaelschung.beurteile (f : WahlFaelschung) : Ergebnis :=
  f.ohneVerdraengung.verdraengtDurch f.beamterAlsOrgan

/-- **Satz (Grenzen beidseitig):** Abs 1: sechs Monate und 360 Tagessätze; Abs 2: drei Jahre, keine Geldstrafe. -/
theorem faelschung_rahmen_grenzen :
    rahmen266Abs1.zulaessig 6 = true ∧ rahmen266Abs1.zulaessig 7 = false ∧
    rahmen266Abs1.geldstrafeZulaessig 360 = true ∧ rahmen266Abs1.geldstrafeZulaessig 361 = false ∧
    rahmen266Abs2.zulaessig 36 = true ∧ rahmen266Abs2.zulaessig 37 = false ∧
    rahmen266Abs2.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Abs 1, beide Alternativen):** Wer unzulässig wählt und dabei entweder nicht wahlberechtigt ist oder ohne Auftrag für einen anderen stimmt, erfüllt Abs 1; fehlen beide Alternativen, nicht. -/
theorem faelschung_abs1_alternativen :
    ({ waehltOderStimmtUnzulaessig := .ja, ohneBerechtigung := .ja, ergebnisGefaelscht := .nein, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile
      = .tatbestandErfuellt rahmen266Abs1 ∧
    ({ waehltOderStimmtUnzulaessig := .ja, namensAnderenOhneAuftrag := .ja, ergebnisGefaelscht := .nein, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile
      = .tatbestandErfuellt rahmen266Abs1 ∧
    ({ waehltOderStimmtUnzulaessig := .ja, ohneBerechtigung := .nein, namensAnderenOhneAuftrag := .nein, ergebnisGefaelscht := .nein, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile
      = .keinTatbestand := by
  decide

/-- **Satz (Abs 2 vor Abs 1):** Wird das Ergebnis gefälscht, gilt der Rahmen des Abs 2; bleibt das offen, steht bei erfülltem Abs 1 der Rahmen nicht fest. -/
theorem faelschung_abs2_strenger :
    ({ ergebnisGefaelscht := .ja, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile = .tatbestandErfuellt rahmen266Abs2 ∧
    ({ waehltOderStimmtUnzulaessig := .ja, ohneBerechtigung := .ja, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile = .tatbestandRahmenOffen := by
  decide

/-- **Satz (Verdrängung durch § 302):** Handelt der Täter als Beamter in Vollziehung der Gesetze, ist § 266 verdrängt; ein Tatbestand, der nicht erfüllt ist, wird dadurch nicht erfüllt; ist die Beamteneigenschaft offen, bleibt das Ergebnis offen. -/
theorem faelschung_verdraengt_durch_302 :
    ({ ergebnisGefaelscht := .ja, beamterAlsOrgan := .ja } : WahlFaelschung).beurteile = .verdraengt ∧
    ({ ergebnisGefaelscht := .nein, waehltOderStimmtUnzulaessig := .nein, beamterAlsOrgan := .ja } : WahlFaelschung).beurteile = .keinTatbestand ∧
    ({ ergebnisGefaelscht := .ja, beamterAlsOrgan := .offen } : WahlFaelschung).beurteile = .offen ∧
    ({ ergebnisGefaelscht := .ja, beamterAlsOrgan := .nein } : WahlFaelschung).beurteile = .tatbestandErfuellt rahmen266Abs2 := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem faelschung_offen_nie_straflos : ({} : WahlFaelschung).beurteile = .offen := rfl

/-! ### §§ 267, 268: Verhinderung einer Wahl und Verletzung des Wahlgeheimnisses -/

/-- § 267: bis zu drei Jahren, ohne Geldstrafe. -/
def rahmen267 : Strafrahmen := ⟨0, 36, none⟩

/-- § 268: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen268 : Strafrahmen := ⟨0, 6, some 360⟩

/-- Die Verhinderung einer Wahl oder Volksabstimmung.
    @key p267/t1 -/
structure WahlVerhinderung where
  /-- Mit Gewalt oder durch gefährliche Drohung? -/
  gewaltOderDrohung : Wertung := .offen
  /-- Verhindert der Täter die Wahl, die Volksabstimmung oder die Feststellung oder Verkündung ihrer Ergebnisse? -/
  verhindert : Wertung := .offen
  /-- Stört er sie absichtlich? -/
  absichtlichGestoert : Wertung := .offen

/-- Prüfung des § 267: Gewalt oder Drohung und (verhindern oder absichtlich stören).
    @key p267/t1 -/
def WahlVerhinderung.beurteile (v : WahlVerhinderung) : Ergebnis :=
  ausTatbestand (und v.gewaltOderDrohung (oder v.verhindert v.absichtlichGestoert)) rahmen267

/-- Die Verletzung des Wahl- oder Abstimmungsgeheimnisses.
    @key p268/t1 -/
structure Wahlgeheimnis where
  /-- Handelt der Täter einer dem Schutz des Wahl- oder Abstimmungsgeheimnisses dienenden Vorschrift zuwider? -/
  zuwiderhandlung : Wertung := .offen
  /-- In der Absicht, sich oder einem anderen Kenntnis davon zu verschaffen, wie jemand gewählt oder gestimmt hat? -/
  absichtKenntnis : Wertung := .offen
  /-- RS0095687: Handelt ein Beamter? Dann verdrängt ihn § 310. -/
  beamter : Wertung := .offen

/-- Prüfung des § 268 samt Verdrängung durch § 310 (RS0095687).
    @key p268/t1 -/
def Wahlgeheimnis.beurteile (g : Wahlgeheimnis) : Ergebnis :=
  (ausTatbestand (und g.zuwiderhandlung g.absichtKenntnis) rahmen268).verdraengtDurch g.beamter

/-- **Satz (Grenzen beidseitig):** § 267: drei Jahre, keine Geldstrafe; § 268: sechs Monate und 360 Tagessätze. -/
theorem geheimnis_rahmen_grenzen :
    rahmen267.zulaessig 36 = true ∧ rahmen267.zulaessig 37 = false ∧ rahmen267.geldstrafeZulaessig 1 = false ∧
    rahmen268.zulaessig 6 = true ∧ rahmen268.zulaessig 7 = false ∧
    rahmen268.geldstrafeZulaessig 360 = true ∧ rahmen268.geldstrafeZulaessig 361 = false := by
  decide

/-- **Satz (§ 267):** Gewalt und Verhindern erfüllen den Tatbestand, Gewalt und absichtliches Stören ebenso; ohne Gewalt oder Drohung nicht. -/
theorem verhinderung_alternativen :
    ({ gewaltOderDrohung := .ja, verhindert := .ja } : WahlVerhinderung).beurteile = .tatbestandErfuellt rahmen267 ∧
    ({ gewaltOderDrohung := .ja, absichtlichGestoert := .ja } : WahlVerhinderung).beurteile = .tatbestandErfuellt rahmen267 ∧
    ({ gewaltOderDrohung := .nein, verhindert := .ja } : WahlVerhinderung).beurteile = .keinTatbestand ∧
    ({} : WahlVerhinderung).beurteile = .offen := by
  decide

/-- **Satz (Verdrängung durch § 310):** Ein Beamter wird nach § 310 beurteilt (RS0095687); ohne erfüllten Tatbestand bleibt es beim Nein. -/
theorem geheimnis_verdraengt_durch_310 :
    ({ zuwiderhandlung := .ja, absichtKenntnis := .ja, beamter := .ja } : Wahlgeheimnis).beurteile = .verdraengt ∧
    ({ zuwiderhandlung := .ja, absichtKenntnis := .ja, beamter := .nein } : Wahlgeheimnis).beurteile = .tatbestandErfuellt rahmen268 ∧
    ({ zuwiderhandlung := .nein, beamter := .ja } : Wahlgeheimnis).beurteile = .keinTatbestand ∧
    ({} : Wahlgeheimnis).beurteile = .offen := by
  decide

/-- **Satz (weitere Fälle, Wahlbehinderung):** Bleibt Abs 1 offen und ist Abs 2 bejaht, steht der Rahmen nicht fest. -/
theorem wahlbehinderung_abs1_offen_abs2_ja (r : Strafrahmen) :
    Wahlbehinderung.beurteile { noetigtOderHindert := .offen, hindertAufAndereWeise := .ja } r = .tatbestandRahmenOffen := rfl

/-- **Satz (weitere Fälle, falsche Nachricht):** Ohne öffentliche Verbreitung (Nein) ist § 264 nicht erfüllt, auch wenn die übrigen Merkmale bejaht sind. -/
theorem nachricht_ohne_verbreitung :
    { musterNachricht with oeffentlichVerbreitet := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem wahldelikte_untergrenzen :
    rahmen262Abs1.zulaessig 0 = true ∧
    rahmen262Abs2.zulaessig 0 = true ∧
    rahmen263.zulaessig 0 = true ∧
    rahmen264Abs1.zulaessig 0 = true ∧
    rahmen264Abs2.zulaessig 0 = true ∧
    rahmen265.zulaessig 0 = true ∧
    rahmen265aGrund.zulaessig 0 = true ∧
    rahmen265aAbs3.zulaessig 6 = true ∧
    rahmen265aAbs3.zulaessig 5 = false ∧
    rahmen266Abs1.zulaessig 0 = true ∧
    rahmen266Abs2.zulaessig 0 = true ∧
    rahmen267.zulaessig 0 = true ∧
    rahmen268.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.Wahldelikte
