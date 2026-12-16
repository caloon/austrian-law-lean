import AustrianLawLean.Grundlagen.Datum

/-!
# Kosten der Leihe und Ausschluss der Klagen (§§ 981, 982 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 981 (`NOR12018710`, Überschrift „4) der Erhaltungskosten.“) und § 982 (`NOR12018711`, Überschrift „Beschränkung der wechselseitigen Klagen.“), beide im Zwanzigsten Hauptstück „Von dem Leihvertrage“. Die übrigen Vorschriften des Leihvertrags (§§ 971 bis 980) gehören nicht zu diesem Modul. Zur Fristberechnung siehe §§ 902, 903 ABGB (Annahme 3).

Zitate:
* **§ 981 ABGB:** „Die mit dem Gebrauche ordentlicher Weise verbundenen Kosten muß der Entlehner selbst bestreiten. Die außerordentlichen Erhaltungskosten hat er zwar, dafern er die Sache dem Verleiher nicht zur eigenen Besorgung überlassen kann oder will, inzwischen vorzuschießen; doch werden sie ihm gleich einem redlichen Besitzer vergütet.“
* **§ 982 ABGB:** „Wenn der Verleiher nach der Zurücknahme des Lehnstückes dessen Mißbrauch, oder übertriebene Abnutzung innerhalb dreyßig Tagen nicht gerüget; oder, wenn der Entlehner nach der Zurückgabe von den auf die Sache verwendeten außerordentlichen Kosten binnen eben diesem Zeitraume keine Meldung gemacht hat; so ist die Klage erloschen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §981"` (10 Treffer, alle mit Text abgefragt; die zitierten Rechtssätze ganz gelesen, die übrigen nur im Anfang) und `"ABGB §982"` (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 981, OGH RS0019086** (`ECLI:AT:OGH0002:1986:RS0019086`, 2 Entscheidungen, zuletzt 8 Ob 25/06v, 30. 3. 2006): § 981 ordne an, welche Kosten der Entlehner zu tragen hat; es sei zwar nachgiebiges Recht, aber der Privatautonomie seien insofern Grenzen gesetzt, als eine Verpflichtung des Entlehners, an sich den Verleiher treffende Aufwendungen zu bestreiten, bereits Entgelt für die Gebrauchsüberlassung wäre und dann die zwingenden Vorschriften des Mietrechts anzuwenden wären. Nicht zu den Kosten des § 981 gehöre »jener Aufwand, der schon aus der Bereitstellung der Sache, somit auch ohne das konkrete Benützungsverhältnis, entsteht«. **RS0120897** (`ECLI:AT:OGH0002:2006:RS0120897`, 8 Ob 25/06v): Ob Gebrauchskosten im Sinne des § 981 vorliegen oder ein Entgelt für eine Gebrauchsüberlassung erbracht wird, sei »ausschließlich darauf abzustellen, ob die übernommenen Kosten ihrer Natur nach aus dem Gebrauch resultieren«. **RS0019260** (`ECLI:AT:OGH0002:1991:RS0019260`, 1 Ob 542/91): Betriebskosten nach § 21 Abs 1 Z 2 MRG, die durch den Gebrauch entstehen, habe der Entlehner mangels gegenteiliger Vereinbarung zu tragen. Die Abgrenzung der Gebrauchskosten vom Entgelt (Leihe oder Miete) ist nicht modelliert; das Modell nimmt die Kostenart als Eingabe.
* **§ 981, OGH RS0105082** (`ECLI:AT:OGH0002:1996:RS0105082`, 3 Ob 542/95, 24. 4. 1996): »Wendet der Entlehner Kosten auf, die nicht dazu dienten, die entliehene Sache in brauchbarem Zustand zu erhalten, ist er als Geschäftsführer ohne Auftrag zu behandeln.« Das betrifft Aufwendungen außerhalb des Satzes 2 und ist nicht modelliert.
* **§ 981, LG für ZRS Wien RWZ0000141** (`ECLI:AT:LG00003:2009:RWZ0000141`, 40 R 30/09x, 24. 3. 2009): »Geregelt wird nur die Bestreitung der beim Entlehner selbst anfallenden ordentlichen Gebrauchskosten. Die bekommt der Entlehner nicht auch noch ersetzt. Klarges« (Anfang des Rechtssatzes; Untergericht, kein Höchstgericht).
* **§ 982, OGH RS0019198** (`ECLI:AT:OGH0002:1987:RS0019198`, 3 Entscheidungen, zuletzt 2 Ob 165/14z, 2. 10. 2014): »Der Rügeobliegenheit wird durch die Anzeige des Mangels entsprochen; die Geltendmachung eines ziffernmäßig konkretisierten Schadenersatzanspruchs innerhalb der Rügefrist fordert das Gesetz nicht.« **RS0019201** (`ECLI:AT:OGH0002:1989:RS0019201`, 6 Ob 604/89): »Keine Bedenken gegen die Verfassungsmäßigkeit der Fristsetzung nach § 982 ABGB.«

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 982 sagt, die Klage sei erloschen, wenn nicht „innerhalb dreyßig Tagen“ gerügt oder gemeldet wurde. Welche Handlung als Rüge oder Meldung gilt, sagt der Wortlaut nicht; RS0019198 nennt für die Rüge die Anzeige des Mangels und verlangt keinen bezifferten Anspruch. Das Modell nimmt den Tag der Rüge oder Meldung als Eingabe.
* § 982 knüpft den Fristbeginn an die „Zurücknahme“ (Verleiher) und die „Zurückgabe“ (Entlehner). Ob der Tag der Rücknahme selbst mitzählt, sagt § 982 nicht; das Modell folgt § 902 Abs 1 (Tagesfrist: Der Tag des Ereignisses wird nicht mitgezählt).
* § 981 Satz 2 bindet die Vorschusspflicht des Entlehners daran, dass er die Sache nicht „zur eigenen Besorgung überlassen kann oder will“. Wer die Kosten trägt, wenn er die Sache überlassen kann und will, sagt § 981 nicht; das Modell nennt das Ergebnis „keine Vorschusspflicht“.
* § 981 Satz 2 lässt die außerordentlichen Kosten „gleich einem redlichen Besitzer“ vergüten. Die Höhe der Vergütung eines redlichen Besitzers regelt eine andere Vorschrift; sie ist hier nicht modelliert.

## Befunde

* **§ 981 Satz 1: Die ordentlichen Gebrauchskosten trägt der Entlehner endgültig, ohne Ersatz (`ordentliche_kosten_traegt_entlehner`).**
* **§ 981 Satz 2: Kann oder will der Entlehner die Sache nicht dem Verleiher zur eigenen Besorgung überlassen, schießt er die außerordentlichen Erhaltungskosten vor und bekommt sie vergütet; kann und will er sie überlassen, besteht keine Vorschusspflicht (`ausserordentliche_kosten_vorschuss`, `ausserordentliche_kosten_ueberlassen`).**
* **§ 982: Die Klage ist erloschen, wenn nach der Zurücknahme (Zurückgabe) innerhalb von dreißig Tagen weder gerügt noch gemeldet wurde; am dreißigsten Tag nach dem Ereignis ist die Rüge noch rechtzeitig, am folgenden Tag nicht (`meldung_am_letzten_tag`, `meldung_zu_spaet`, `ohne_meldung_nach_frist`, `ohne_meldung_in_frist`, `fristen982_beispiele`).**

**Annahmen:** (1) Ob die Kosten ordentliche Gebrauchskosten oder außerordentliche Erhaltungskosten sind, ist eine Eingabe (die Abgrenzung nach RS0019086 und RS0120897 ist nicht modelliert). (2) Ob der Entlehner die Sache dem Verleiher zur eigenen Besorgung überlassen kann und will, ist eine Tatsache und Eingabe. (3) Die Frist von dreißig Tagen läuft ab dem Tag nach der Zurücknahme oder Zurückgabe (§ 902 Abs 1: Bei einer nach Tagen bestimmten Frist wird der Tag des Ereignisses nicht mitgezählt) und endet nach Ablauf ihres letzten Tages (§ 903 Satz 2: Die Rechtsfolgen eines Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein); das Modell zählt den letzten Tag noch zur Frist. Der Fristablauf an einem Samstag, Sonntag oder Feiertag (§ 903 Satz 3) ist nicht modelliert (siehe `Grundlagen.Fristende`). (4) Der Tag der Rüge oder Meldung, der Tag der Zurücknahme oder Zurückgabe und der Stichtag sind gültige Kalendertage und Eingaben; Form, Inhalt und Zugang der Rüge sind nicht modelliert.

## Nicht modelliert

* § 981: Die Höhe der Vergütung „gleich einem redlichen Besitzer“, die Abgrenzung der Gebrauchskosten vom Entgelt und damit der Leihe von der Miete (RS0019086, RS0120897, RS0019260, ebenso RS0019169 und RS0019152 zur Geringfügigkeit des Entgelts), Aufwendungen, die nicht der Erhaltung dienen (RS0105082), die Kostentragung beim Verleiher (RWZ0000141).
* § 982: Was als Missbrauch oder übertriebene Abnutzung gilt, die Höhe der Ansprüche, Klagen aus anderem Rechtsgrund, Hemmung und Unterbrechung der Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 981, 982 ABGB, OGH RS0019086, RS0120897, RS0019260 | `ordentliche_kosten_traegt_entlehner`, `meldung_am_letzten_tag`, `meldung_zu_spaet`, `ohne_meldung_nach_frist`

namespace AustrianLawLean.ABGB.LeiheKosten

open AustrianLawLean.Grundlagen (Datum)

/-! ## Gebrauchs- und Erhaltungskosten (§ 981) -/

/-- Art der Kosten nach § 981: die mit dem Gebrauch ordentlicher Weise verbundenen Kosten oder die außerordentlichen Erhaltungskosten. -/
inductive Kostenart where
  /-- „Die mit dem Gebrauche ordentlicher Weise verbundenen Kosten“ (§ 981 Satz 1). -/
  | ordentlich
  /-- „Die außerordentlichen Erhaltungskosten“ (§ 981 Satz 2). -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- Wer die Kosten nach § 981 zu tragen oder vorzuschießen hat. -/
inductive Tragung where
  /-- Der Entlehner bestreitet die Kosten selbst; kein Ersatz (§ 981 Satz 1). -/
  | entlehnerTraegt
  /-- Der Entlehner hat die Kosten vorzuschießen; sie werden ihm wie einem redlichen Besitzer vergütet (§ 981 Satz 2). -/
  | entlehnerSchiesstVorMitVerguetung
  /-- § 981 Satz 2 verpflichtet den Entlehner nicht zum Vorschuss, weil er die Sache dem Verleiher zur eigenen Besorgung überlassen kann und will; wer die Kosten dann trägt, sagt § 981 nicht. -/
  | keineVorschusspflicht
  deriving DecidableEq, Repr

/-- § 981: Die ordentlichen Gebrauchskosten bestreitet der Entlehner selbst. Die außerordentlichen Erhaltungskosten hat er vorzuschießen, wenn er die Sache dem Verleiher nicht zur eigenen Besorgung überlassen kann oder will (`ueberlassenKannUndWill` ist dann `false`); sie werden ihm wie einem redlichen Besitzer vergütet. -/
def tragung981 (art : Kostenart) (ueberlassenKannUndWill : Bool) : Tragung :=
  match art with
  | .ordentlich => .entlehnerTraegt
  | .ausserordentlich => if ueberlassenKannUndWill then .keineVorschusspflicht else .entlehnerSchiesstVorMitVerguetung

/-- § 981 Satz 2: Der Entlehner bekommt (nur) die vorgeschossenen außerordentlichen Kosten vergütet, nie die ordentlichen. -/
def verguetet981 (t : Tragung) : Bool :=
  match t with
  | .entlehnerSchiesstVorMitVerguetung => true
  | .entlehnerTraegt => false
  | .keineVorschusspflicht => false

/-- **Befund (§ 981 Satz 1):** Die ordentlichen Gebrauchskosten trägt der Entlehner endgültig, unabhängig davon, ob er die Sache überlassen kann und will; vergütet werden sie nicht. -/
theorem ordentliche_kosten_traegt_entlehner (u : Bool) :
    tragung981 .ordentlich u = .entlehnerTraegt ∧ verguetet981 (tragung981 .ordentlich u) = false := by
  cases u <;> decide

/-- **Befund (§ 981 Satz 2):** Kann oder will der Entlehner die Sache nicht überlassen, schießt er die außerordentlichen Erhaltungskosten vor und bekommt sie wie ein redlicher Besitzer vergütet. -/
theorem ausserordentliche_kosten_vorschuss :
    tragung981 .ausserordentlich false = .entlehnerSchiesstVorMitVerguetung ∧
    verguetet981 (tragung981 .ausserordentlich false) = true := by
  decide

/-- **Befund (§ 981 Satz 2):** Kann und will der Entlehner die Sache dem Verleiher zur eigenen Besorgung überlassen, besteht keine Vorschusspflicht; § 981 sagt dann nichts über die Kostentragung und gibt auch keine Vergütung. -/
theorem ausserordentliche_kosten_ueberlassen :
    tragung981 .ausserordentlich true = .keineVorschusspflicht ∧ verguetet981 (tragung981 .ausserordentlich true) = false := by
  decide

/-! ## Ausschluss der Klagen nach 30 Tagen (§ 982) -/

/-- Stand der Klage nach § 982. -/
inductive Klage where
  /-- Innerhalb der Frist gerügt oder gemeldet: die Klage ist nicht nach § 982 erloschen. -/
  | gewahrt
  /-- Die Frist läuft noch, eine Rüge oder Meldung steht aus. -/
  | frist
  /-- Die Klage ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- Letzter Tag der Frist von dreißig Tagen nach der Zurücknahme der Sache (Verleiher) oder der Zurückgabe (Entlehner): Der Tag des Ereignisses wird nicht mitgezählt (§ 902 Abs 1 ABGB). -/
def fristende982 (ereignis : Datum) : Datum := Datum.plusTage ereignis 30

/-- § 982: Hat der Verleiher den Missbrauch oder die übertriebene Abnutzung (Entlehner: die auf die Sache verwendeten außerordentlichen Kosten) nicht innerhalb von dreißig Tagen nach der Zurücknahme (Zurückgabe) gerügt (gemeldet), ist die Klage erloschen. `ereignis`: Tag der Zurücknahme oder Zurückgabe; `gemeldetAm`: Tag der Rüge oder Meldung, falls erfolgt; `stichtag`: Tag der Betrachtung. Der letzte Tag der Frist gehört noch zur Frist (Annahme 3). -/
def klage982 (ereignis stichtag : Datum) (gemeldetAm : Option Datum) : Klage :=
  match gemeldetAm with
  | some g => if Datum.le g (fristende982 ereignis) then .gewahrt else .erloschen
  | none => if Datum.le stichtag (fristende982 ereignis) then .frist else .erloschen

/-- **Befund (§ 982):** Wird am letzten Tag der Frist gerügt oder gemeldet, ist die Klage gewahrt. -/
theorem meldung_am_letzten_tag (e s : Datum) : klage982 e s (some (fristende982 e)) = .gewahrt := by
  have h : Datum.le (fristende982 e) (fristende982 e) = true := by simp [Datum.le]
  simp [klage982, h]

/-- **Befund (§ 982):** Wird erst nach dem letzten Tag der Frist gerügt oder gemeldet, ist die Klage erloschen. -/
theorem meldung_zu_spaet (e s g : Datum) (h : Datum.lt (fristende982 e) g = true) : klage982 e s (some g) = .erloschen := by
  have h' : Datum.le g (fristende982 e) = false := Datum.le_eq_false_of_lt g _ h
  simp [klage982, h']

/-- **Befund (§ 982):** Ohne Rüge oder Meldung ist die Klage nach Ablauf des letzten Tages der Frist erloschen. -/
theorem ohne_meldung_nach_frist (e s : Datum) (h : Datum.lt (fristende982 e) s = true) : klage982 e s none = .erloschen := by
  have h' : Datum.le s (fristende982 e) = false := Datum.le_eq_false_of_lt s _ h
  simp [klage982, h']

/-- **Befund (§ 982):** Ohne Rüge oder Meldung läuft die Frist bis zum letzten Tag noch. -/
theorem ohne_meldung_in_frist (e s : Datum) (h : Datum.le s (fristende982 e) = true) : klage982 e s none = .frist := by
  simp [klage982, h]

/-- Beispiele (Grenzen): Zurücknahme am 1. 3. 2027 (Frist bis 31. 3. 2027), Meldung am 31. 3. gewahrt, am 1. 4. erloschen; ohne Meldung am 31. 3. noch Frist, am 1. 4. erloschen; Zurücknahme am 2. 1. 2027: Ende am 1. 2. 2027 (30 Tage, Tag des Ereignisses nicht mitgezählt). -/
theorem fristen982_beispiele :
    klage982 ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨2027, 3, 31⟩) = .gewahrt ∧ klage982 ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨2027, 4, 1⟩) = .erloschen ∧
    klage982 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ none = .frist ∧ klage982 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = .erloschen ∧
    fristende982 ⟨2027, 1, 2⟩ = ⟨2027, 2, 1⟩ := by
  decide +kernel

end AustrianLawLean.ABGB.LeiheKosten
