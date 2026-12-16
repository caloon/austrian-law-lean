import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Bausteine der Verfahren vor dem Verfassungsgerichtshof: Pflichtinhalt, Wochenfristen, Innehalten (Hilfsmodul zu den §§ 51 bis 67 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`) und ZPO; das Modul ist ein Hilfsmodul und trägt keine Bestimmung des VfGG für sich (keine Dokumentnummer in dieser Zeile).

Dieses Hilfsmodul trägt keine Stelle des Verfassungsgerichtshofgesetzes 1953 (VfGG, Gesetzesnummer 10000245) für sich. Es sammelt die
Rechenregeln, die die Module `KompetenzfeststellungVfGH`, `VereinbarungsfeststellungVfGH`, `UntersuchungsausschussAnfechtungVfGH`,
`UntersuchungsausschussBeschwerdeVfGH`, `VerordnungspruefungVfGH`, `GesetzespruefungVfGH`, `StaatsvertragspruefungVfGH` und
`WahlanfechtungVfGH` gemeinsam brauchen. Es zitiert deshalb auch keine Norm als Modellgegenstand, sondern nennt nur, worauf die
Bausteine beruhen.

Grundlage der Fristrechnung: § 35 VfGG ordnet an, dass auf das Verfahren vor dem Verfassungsgerichtshof, soweit das VfGG nicht anderes
bestimmt, die Zivilprozessordnung sinngemäß anzuwenden ist, und dass die Tage des Postlaufs in die Fristen nicht eingerechnet werden.
Für Wochenfristen gilt danach § 125 Abs 2 ZPO (Ende am gleich benannten Tag der letzten Woche) und § 126 Abs 2 ZPO (Verschiebung eines
Fristendes auf Samstag, Sonntag, Feiertag oder Karfreitag).

Wortlaut, wie er am 16. Dezember 2026 im RIS stand (CC BY 4.0):
* **§ 35 VfGG:** „(1) Soweit in diesem Gesetz nicht anderes bestimmt ist, ist auf das Verfahren vor dem Verfassungsgerichtshof die
  Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, sinngemäß anzuwenden. (2) Insbesondere finden die Bestimmungen dieses Gesetzes auch auf die
  Berechnung von Fristen Anwendung; die Tage des Postlaufs werden in die Fristen nicht eingerechnet.“
* **§ 125 Abs 2 ZPO:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablaufe desjenigen Tages der letzten Woche oder des
  letzten Monates, welcher durch seine Benennung oder Zahl dem Tage entspricht, an welchem die Frist begonnen hat.“
* **§ 126 Abs 2 ZPO:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht
  einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Dieses Hilfsmodul modelliert keine Norm; die Rechtsprechung steht bei den Modulen der einzelnen Paragraphen.

## Spannungen

* **Wann beginnt eine Wochenfrist, die an ein Ereignis anknüpft?** Das Modell lässt die Frist am Tag des Ereignisses „beginnen“ und am
  gleich benannten Tag der letzten Woche enden (§ 125 Abs 2 ZPO); der Tag des Ereignisses wird nicht eingerechnet. Das entspricht der
  Rechnung des Moduls `AVG.Fristen` (`fristEndeWochen`). Anknüpfungen wie „seit dem Ablauf einer Frist“ (§ 56f, § 56h VfGG) lassen
  zwei Beginne zu; sie führen die Module der Paragraphen mit `lesartenVereint` zusammen.

## Befunde

* **Die Verschiebung nach § 126 Abs 2 ZPO hängt nicht an der Notifikation des Karfreitags** (`zpo126_ende_unabhaengig_von_karfreitag`):
  anders als nach Art 5 des Fristenübereinkommens ist der Karfreitag nach § 126 ZPO ohne Zweifel ein freier Tag.
* **Fristen werden hier nur nach vorne gerechnet.** Rückwärtsfristen („spätestens eine Woche vor der Verhandlung“) rechnet
  `aeusserungVorgelegt` ohne Verschiebung (Annahme unten).

**Annahmen:**
* Der Kalender (`Fristkalender`) ist ein Parameter des Aufrufers; die Beispiele nehmen `kalender2026` (Feiertage 2026 und 2027).
* Als Tag der Einbringung zählt der Tag der Postaufgabe oder der Überreichung (§ 35 Abs 2 VfGG: Tage des Postlaufs zählen nicht).
* Bei der Rückwärtsrechnung („spätestens eine Woche vor der Verhandlung“) gibt es keine Verschiebung auf einen Werktag; § 126 Abs 2 ZPO
  spricht vom „Ende einer Frist“, die Rückwärtsfrist hat kein Ende in diesem Sinn.

## Mutationstest

`tools/mutiere.py`: 24 Mutanten, 23 gültig, 20 getötet, 3 überlebt, 1 ungültig. Alle drei Überlebenden sind gleichwertig: `handlungErlaubt` und `fuerRechtswidrigZuErklaeren` mit vertauschten Argumenten von `Wertung.oder` bzw. `Wertung.und` (kommutativ), und `wochenfristEnde` mit `verschiebe k true` statt `false`, weil `Regel.zpo126` das Karfreitags-Kennzeichen nicht auswertet (ausgesprochen in `zpo126_ende_unabhaengig_von_karfreitag`; deshalb bricht auch dieser Satz keinen Mutanten, er belegt gerade die Gleichwertigkeit).

## Nicht modelliert

* Der Zeitpunkt innerhalb des Tages (Uhrzeit) und die elektronische Einbringung.
* Die Rechtsfolge einer Fristversäumung (Zurückweisung, Wiedereinsetzung): sie steht nicht in den §§ 51 bis 67 VfGG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Hilfsmodul zu den §§ 51 bis 67 VfGG (Pflichtinhalt von Schriftsätzen, Wochenfristen nach § 35 VfGG, § 125 und § 126 ZPO, Rückwärtsfrist für Äußerungen, Innehalten bis zum Erkenntnis, Verknüpfung ‚für rechtswidrig zu erklären‘) | `fehlend_vollstaendig`, `zwei_wochen_werktag`, `zwei_wochen_samstag`, `zwei_wochen_feiertag`, `lesarten_beginn_beispiel`, `aeusserung_grenzen`, `handlungErlaubt_beispiele`, `fuerRechtswidrig_beispiele`

namespace AustrianLawLean.VfGG.GrundbausteineVfGH

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel kalender2026)

/-! ## Pflichtinhalt eines Antrags, einer Anfechtung, einer Beschwerde, einer Äußerung -/

/-- Ein Bestandteil, den ein Schriftsatz nach den §§ 53 bis 56j VfGG enthalten muss (jeweils die Ziffern „Der Antrag hat zu enthalten“,
    „Die Anfechtung hat zu enthalten“, „Die Beschwerde hat zu enthalten“, „Die Äußerung hat zu enthalten“). -/
inductive Bestandteil where
  /-- Bezeichnung des Beschlusses bzw. Berichts des Geschäftsordnungsausschusses. -/
  | bezeichnungBeschlussOderBericht
  /-- Bezeichnung des Verlangens. -/
  | bezeichnungVerlangen
  /-- Bezeichnung des Beschlusses. -/
  | bezeichnungBeschluss
  /-- Bezeichnung der Entscheidung. -/
  | bezeichnungEntscheidung
  /-- Bezeichnung des angefochtenen Verhaltens (und, soweit zumutbar, wer es gesetzt hat). -/
  | bezeichnungVerhalten
  /-- Bezeichnung der Persönlichkeitsrechte, in denen der Beschwerdeführer verletzt zu sein behauptet. -/
  | persoenlichkeitsrechte
  /-- Der Sachverhalt. -/
  | sachverhalt
  /-- Die Gründe, auf die sich die Behauptung stützt. -/
  | gruende
  /-- Die erforderlichen Beweise. -/
  | beweise
  /-- Die Angaben (und Unterlagen), die erforderlich sind, um die Rechtzeitigkeit zu beurteilen. -/
  | rechtzeitigkeit
  /-- Die Stellungnahmen gemäß § 56i Abs 5. -/
  | stellungnahmen
  deriving DecidableEq, Repr

/-- Welche der verlangten Bestandteile in einem Schriftsatz fehlen (in der Reihenfolge der Verlangensliste). Eine leere Liste heißt:
    nichts fehlt. Die Rechtsfolge eines Mangels (Verbesserung, Zurückweisung) steht nicht in den hier behandelten Paragraphen und ist
    deshalb kein Teil dieses Ergebnisses. -/
def fehlend {α : Type} [DecidableEq α] (verlangt enthalten : List α) : List α :=
  verlangt.filter (fun b => !enthalten.contains b)

/-- Ein Schriftsatz, der alles Verlangte enthält, hat keinen Mangel. -/
theorem fehlend_vollstaendig {α : Type} [DecidableEq α] (verlangt : List α) : fehlend verlangt verlangt = [] := by
  unfold fehlend
  induction verlangt with
  | nil => rfl
  | cons b r _ =>
    rw [List.filter_eq_nil_iff]
    intro x hx
    simp [hx]

/-- Ein Schriftsatz ohne Inhalt lässt alles Verlangte fehlen. -/
theorem fehlend_leer {α : Type} [DecidableEq α] (verlangt : List α) : fehlend verlangt [] = verlangt := by
  unfold fehlend
  simp

/-- Beide Seiten: Fehlt genau der Sachverhalt, wird genau er gemeldet; ein zusätzlicher überzähliger Bestandteil schadet nicht. -/
theorem fehlend_beispiele :
    fehlend [Bestandteil.sachverhalt, .gruende, .beweise] [.gruende, .beweise] = [.sachverhalt] ∧
    fehlend [Bestandteil.sachverhalt, .gruende, .beweise] [.gruende, .beweise, .sachverhalt] = [] ∧
    fehlend [Bestandteil.sachverhalt, .gruende, .beweise] [.gruende, .beweise, .stellungnahmen] = [.sachverhalt] := by
  decide

/-! ## Wochenfristen (§ 35 VfGG, § 125 Abs 2 und § 126 Abs 2 ZPO) -/

/-- Der letzte Tag einer nach Wochen bestimmten Frist, die am Tag `beginn` begonnen hat: der gleich benannte Tag der letzten Woche
    (§ 125 Abs 2 ZPO), bei Samstag, Sonntag, Feiertag oder Karfreitag der nächste andere Tag (§ 126 Abs 2 ZPO). Der Karfreitag zählt
    stets als freier Tag, die Notifikation nach Art 5 EuFrÜb spielt keine Rolle (`zpo126_ende_unabhaengig_von_karfreitag`). -/
def wochenfristEnde (k : Fristkalender) (beginn : Tag) (wochen : Nat) : Tag :=
  Regel.zpo126.verschiebe k false (beginn + 7 * wochen)

/-- Ist der Schriftsatz, am Tag `eingebracht` zur Post gegeben oder überreicht (Postlauf nicht eingerechnet, § 35 Abs 2 VfGG),
    innerhalb der Wochenfrist eingebracht? Am letzten Tag ja, am Tag danach nein. -/
def wochenfristGewahrt (k : Fristkalender) (beginn eingebracht : Tag) (wochen : Nat) : Bool :=
  decide (eingebracht ≤ wochenfristEnde k beginn wochen)

/-- Die Verschiebung nach § 126 Abs 2 ZPO kennt den Karfreitag immer: Die Annahme zur Notifikation ändert nichts. -/
theorem zpo126_ende_unabhaengig_von_karfreitag (k : Fristkalender) (t : Tag) :
    Regel.zpo126.verschiebe k false t = Regel.zpo126.verschiebe k true t := rfl

/-- Das Ende liegt nie vor dem rechnerischen Ende. -/
theorem wochenfristEnde_nie_frueher (k : Fristkalender) (beginn : Tag) (wochen : Nat) :
    beginn + 7 * wochen ≤ wochenfristEnde k beginn wochen :=
  Grundlagen.Fristende.verschiebe_nie_frueher Regel.zpo126 k false _

/-- Zwei Wochen ab Montag, 2. November 2026: Das rechnerische Ende ist Montag, 16. November 2026, ein Werktag; am Tag davor ja, am
    Ende ja, einen Tag danach nein. -/
theorem zwei_wochen_werktag :
    wochenfristEnde kalender2026 (tagNr 2026 11 2) 2 = tagNr 2026 11 16 ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 15) 2 = true ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 16) 2 = true ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 17) 2 = false := by
  decide +kernel

/-- Ein Fristende am Samstag rückt auf den Montag: Zwei Wochen ab Samstag, 7. November 2026, enden rechnerisch am Samstag,
    21. November; letzter Tag ist Montag, der 23. November. Der Sonntag dazwischen ist noch rechtzeitig, der Dienstag danach nicht. -/
theorem zwei_wochen_samstag :
    wochenfristEnde kalender2026 (tagNr 2026 11 7) 2 = tagNr 2026 11 23 ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 23) 2 = true ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 24) 2 = false := by
  decide +kernel

/-- Ein Fristende auf einem Feiertag rückt weiter: Zwei Wochen ab Montag, 24. November 2026, enden rechnerisch am 8. Dezember 2026
    (Dienstag, Mariä Empfängnis); letzter Tag ist Mittwoch, der 9. Dezember. -/
theorem zwei_wochen_feiertag :
    wochenfristEnde kalender2026 (tagNr 2026 11 24) 2 = tagNr 2026 12 9 ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 24) (tagNr 2026 12 9) 2 = true ∧
    wochenfristGewahrt kalender2026 (tagNr 2026 11 24) (tagNr 2026 12 10) 2 = false := by
  decide +kernel

/-- Sechs Wochen sind 42 Tage, vier Wochen 28: die Zahl der Wochen geht ein. -/
theorem wochen_gehen_ein :
    wochenfristEnde kalender2026 (tagNr 2026 11 2) 4 = tagNr 2026 11 30 ∧
    wochenfristEnde kalender2026 (tagNr 2026 11 2) 6 = tagNr 2026 12 14 := by
  decide +kernel

/-- Zwei Lesarten eines Fristbeginns zusammenführen: Fallen beide gleich aus, steht das Ergebnis fest, sonst ist es offen. -/
def lesartenVereint (a b : Wertung) : Wertung := if a = b then a else .offen

/-- Gleiche Lesarten ergeben dasselbe, verschiedene `offen`; die Reihenfolge ist gleichgültig. -/
theorem lesartenVereint_beispiele :
    lesartenVereint .ja .ja = .ja ∧ lesartenVereint .nein .nein = .nein ∧
    lesartenVereint .ja .nein = .offen ∧ lesartenVereint .nein .ja = .offen ∧
    lesartenVereint .offen .ja = .offen ∧ lesartenVereint .ja .offen = .offen := by
  decide

/-- Die Zusammenführung ist symmetrisch. -/
theorem lesartenVereint_symm (a b : Wertung) : lesartenVereint a b = lesartenVereint b a := by
  unfold lesartenVereint
  by_cases h : a = b
  · subst h; rfl
  · have h' : ¬ b = a := fun e => h e.symm
    simp [h, h']

/-- Die Frist bei zwei möglichen Beginnen `beginn1` und `beginn2`: `ja`, wenn der Schriftsatz nach beiden Lesarten rechtzeitig ist,
    `nein`, wenn nach beiden verspätet, sonst `offen`. -/
def wochenfristGewahrtLesarten (k : Fristkalender) (beginn1 beginn2 eingebracht : Tag) (wochen : Nat) : Wertung :=
  lesartenVereint (Wertung.ofBool (wochenfristGewahrt k beginn1 eingebracht wochen))
    (Wertung.ofBool (wochenfristGewahrt k beginn2 eingebracht wochen))

/-- Beginne am 2. und 3. November 2026 (Montag und Dienstag): Am 16. November sind beide Lesarten rechtzeitig, am 17. November
    nur die zweite (offen), am 18. November keine mehr. -/
theorem lesarten_beginn_beispiel :
    wochenfristGewahrtLesarten kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 3) (tagNr 2026 11 16) 2 = .ja ∧
    wochenfristGewahrtLesarten kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 3) (tagNr 2026 11 17) 2 = .offen ∧
    wochenfristGewahrtLesarten kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 3) (tagNr 2026 11 18) 2 = .nein := by
  decide +kernel

/-! ## Rückwärtsfrist: Äußerung spätestens eine Woche vor der Verhandlung -/

/-- Liegt die Äußerung dem Gerichtshof „spätestens eine Woche vor der Verhandlung“ vor (§ 56 Abs 3, § 56b Abs 2, § 63 Abs 2 VfGG)?
    Am siebten Tag vor der Verhandlung ja, am sechsten nein; keine Verschiebung (Annahme im Kopf). -/
def aeusserungVorgelegt (verhandlung vorgelegt : Tag) : Bool := decide (vorgelegt + 7 ≤ verhandlung)

/-- Beide Seiten der Grenze: sieben Tage vorher ja, sechs Tage vorher nein, am Tag der Verhandlung nein. -/
theorem aeusserung_grenzen :
    aeusserungVorgelegt 100 93 = true ∧ aeusserungVorgelegt 100 94 = false ∧ aeusserungVorgelegt 100 100 = false ∧
    aeusserungVorgelegt 100 50 = true := by
  decide

/-! ## Innehalten bis zur Entscheidung des Verfassungsgerichtshofes -/

/-- Darf in dem Verfahren, das beim anfragenden Gericht (oder beim Rechtsmittelgericht) anhängig ist, eine Handlung vorgenommen, eine
    Anordnung oder Entscheidung getroffen werden, bis das Erkenntnis des Verfassungsgerichtshofes verkündet oder zugestellt ist
    (§ 56e Abs 5, § 56f Abs 2, § 56g Abs 5, § 56h Abs 2, § 57 Abs 3, § 57a Abs 6, § 62 Abs 3, § 62a Abs 6 VfGG)? Erlaubt sind nur
    Handlungen, die durch das Erkenntnis nicht beeinflusst werden können (`unbeeinflussbar`), oder die die Frage nicht abschließend
    regeln (`nichtAbschliessend`) und keinen Aufschub gestatten (`keinAufschub`). Die drei Merkmale sind Wertungen (Prognose,
    Dringlichkeit); ein feststehendes `nein` bei beiden Zweigen verbietet die Handlung, auch wenn das dritte Merkmal offen ist. -/
def handlungErlaubt (unbeeinflussbar nichtAbschliessend keinAufschub : Wertung) : Wertung :=
  Wertung.oder unbeeinflussbar (Wertung.und nichtAbschliessend keinAufschub)

/-- Alle Zweige: nur der erste, nur der zweite (beide Teile), keiner (verboten), und ein offenes Merkmal. -/
theorem handlungErlaubt_beispiele :
    handlungErlaubt .ja .nein .nein = .ja ∧
    handlungErlaubt .nein .ja .ja = .ja ∧
    handlungErlaubt .nein .ja .nein = .nein ∧
    handlungErlaubt .nein .nein .ja = .nein ∧
    handlungErlaubt .nein .nein .nein = .nein ∧
    handlungErlaubt .nein .ja .offen = .offen ∧
    handlungErlaubt .offen .nein .ja = .offen ∧
    handlungErlaubt .ja .offen .offen = .ja ∧
    handlungErlaubt .nein .nein .offen = .nein := by
  decide

/-! ## Entscheidung über die Anfechtung -/

/-- „Ist für rechtswidrig zu erklären, wenn die Anfechtung nicht zurückzuweisen oder als unbegründet abzuweisen ist“
    (§ 56c Abs 7 Satz 1, § 56i Abs 8, § 56j Abs 7 VfGG): `ja`, wenn weder Zurückweisung noch Abweisung in Frage kommt, `nein`, wenn eine
    von beiden feststeht, sonst `offen`. -/
def fuerRechtswidrigZuErklaeren (zurueckzuweisen abzuweisen : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder zurueckzuweisen abzuweisen)

/-- Alle Fälle: Eine feststehende Zurückweisung oder Abweisung schlägt eine offene Wertung der anderen Seite. -/
theorem fuerRechtswidrig_beispiele :
    fuerRechtswidrigZuErklaeren .nein .nein = .ja ∧
    fuerRechtswidrigZuErklaeren .ja .nein = .nein ∧
    fuerRechtswidrigZuErklaeren .nein .ja = .nein ∧
    fuerRechtswidrigZuErklaeren .ja .ja = .nein ∧
    fuerRechtswidrigZuErklaeren .ja .offen = .nein ∧
    fuerRechtswidrigZuErklaeren .offen .ja = .nein ∧
    fuerRechtswidrigZuErklaeren .nein .offen = .offen ∧
    fuerRechtswidrigZuErklaeren .offen .nein = .offen ∧
    fuerRechtswidrigZuErklaeren .offen .offen = .offen := by
  decide

/-- Was an die Erklärung der Rechtswidrigkeit anknüpft („gilt als eingesetzt“, „wird wirksam“): Folgt aus der Erklärung (`ja`), tritt es
    ein (`ja`). Ist sie nicht gegeben (`nein`) oder offen, sagt der Text nichts: `offen`, nie `nein`. -/
def anEntscheidungGeknuepft (rechtswidrigErklaert : Wertung) : Wertung :=
  match rechtswidrigErklaert with
  | .ja => .ja
  | _ => .offen

/-- Alle drei Eingaben. -/
theorem anEntscheidungGeknuepft_beispiele :
    anEntscheidungGeknuepft .ja = .ja ∧ anEntscheidungGeknuepft .nein = .offen ∧ anEntscheidungGeknuepft .offen = .offen := by
  decide

end AustrianLawLean.VfGG.GrundbausteineVfGH
