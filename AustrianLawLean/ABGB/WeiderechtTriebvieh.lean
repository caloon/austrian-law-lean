import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstbarkeiten: Weiderecht und Triebvieh (§§ 498 bis 503 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 498 (`NOR12019258`, „Weiderecht.“), § 499 (`NOR12018226`, „Gesetzliche Bestimmung: a) über die Gattung des Triebviehes;“), § 500 (`NOR12018227`, „b) dessen Anzahl;“), § 501 (`NOR12018228`, „c) Triftzeit;“), § 502 (`NOR12018229`, „d) Maß des Genusses.“), § 503 (`NOR12018230`, „Anwendung dieser Bestimmungen auf andere Servituten.“). Der Begriff der Dienstbarkeit und ihr Regelinhalt stehen in `ABGB.Dienstbarkeiten`, die Einteilung in `ABGB.DienstbarkeitArtenEinteilung`. Die Grundsätze der Gemeinschaft des Eigentums, auf die § 503 verweist, gehören zu einem anderen Paket und werden hier nur im Text genannt.

Zitate:
* **§ 498 ABGB:** „Ist bey Erwerbung des Weiderechtes die Gattung und die Anzahl des Triebviehes; ferner, die Zeit und das Maß des Genusses nicht bestimmt worden; so ist der ruhige dreyßigjährige Besitz zu schützen. In zweifelhaften Fällen dienen folgende Vorschriften zur Richtschnur.“
* **§ 499 ABGB:** „Das Weiderecht erstrecket sich, in so weit die politischen, und im Forstwesen gegebenen Verordnungen nicht entgegenstehen, auf jede Gattung von Zug-, Rind- und Schafvieh, aber nicht auf Schweine und Federvieh; eben so wenig in waldigen Gegenden auf Ziegen. Unreines, ungesundes und fremdes Vieh ist stets von der Weide ausgeschlossen.“
* **§ 500 ABGB:** „Hat die Anzahl des Triebviehes während der letzten dreyßig Jahre abgewechselt; so muß aus dem Triebe der drey ersten Jahre die Mittelzahl angenommen werden. Erhellet auch diese nicht; so ist theils auf den Umfang, theils auf die Beschaffenheit der Weide billige Rücksicht zu nehmen, und dem Berechtigten wenigstens nicht gestattet, daß er mehr Vieh auf der fremden Weide halte, als er mit dem auf dem herrschenden Grunde erzeugten Futter durchwintern kann. Säugevieh wird nicht zur bestimmten Anzahl gerechnet.“
* **§ 501 ABGB:** „Die Triftzeit wird zwar überhaupt durch den in jeder Feldmarke eingeführten unangefochtenen Gebrauch bestimmt: allein in keinem Falle darf der vermöge politischer Bestimmungen geordnete Wirthschaftsbetrieb durch die Behüthung verhindert, oder erschweret werden.“
* **§ 502 ABGB:** „Der Genuß des Weiderechtes erstreckt sich auf keine andere Benutzung. Der Berechtigte darf weder Gras mähen, noch in der Regel den Eigenthümer des Grundstückes von der Mitweide ausschließen, am wenigsten aber die Substanz der Weide verletzen. Wenn ein Schade zu befürchten ist, muß er sein Vieh von einem Hirten hüthen lassen.“
* **§ 503 ABGB:** „Was bisher in Rücksicht auf das Weiderecht vorgeschrieben worden, ist verhältnißmäßig auch auf die Rechte des Thierfanges, des Holzschlages, des Steinbrechens und die übrigen Servituten anzuwenden. Glaubt jemand diese Rechte auf das Miteigenthum gründen zu können; so sind die darüber entstehenden Streitigkeiten nach den, in dem Hauptstücke von der Gemeinschaft des Eigenthumes, enthaltenen Grundsätzen zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 498 (4 Treffer), § 499 (1), § 500 (1), § 501 (0), § 502 (2), § 503 (2): alle gelesen. Zu § 500, § 502 und § 503 (RS0010192) betrafen die Treffer andere Normen (Gütergemeinschaft, § 502 und § 503 ZPO); sie sind für diese Paragraphen unerheblich. Nicht abgefragt: VwGH und VfGH.
* **§ 498, OGH RS0011585** (`ECLI:AT:OGH0002:1979:RS0011585`): »Die Einräumung eines Weiderechtes bedarf zu ihre Rechtswirksamkeit in jedem Falle der Genehmigung der zuständigen Agrarbehörde«; vorher bestehe kein Duldungsanspruch. Siehe Spannungen. **RS0038070** (`ECLI:AT:OGH0002:1981:RS0038070`): »Die Einräumung eines Weiderechtes in Kärnten bedarf nicht der Genehmigung der zuständigen Agrarbehörden (ausdrückliche Ablehnung von 4 Ob 535/78, 4 Ob 536/78).« Im Modell: `LesartGenehmigung`, `genehmigungErforderlich498`.
* **§ 498, OGH RS0109732** (`ECLI:AT:OGH0002:1998:RS0109732`): Nach der Rechtsnatur der Weiderechte in der Steiermark können Felddienstbarkeiten nicht Gegenstand einer Sachherausgabe an Personen sein; »Rechtlich möglich ist jedoch deren Übertragung auf eine andere Liegenschaft als herrschendes Gut.« (Rest des Rechtssatzes im Abfrageauszug abgeschnitten.) **RS0015261**: Zur Frage des Bestandes einer Weideservitut (Gemeinschaftsweide). Nicht modelliert.
* **§ 499, OGH RS0128683** (`ECLI:AT:OGH0002:2013:RS0128683`): Nach § 499 sei allgemein fremdes Vieh vom Weiderecht ausgeschlossen. »Das Weiderecht räumt somit nur das Recht ein, Vieh das wirtschaftlich dem herrschenden Grundstück zuzurechnen ist, auf dem dienenden Grundstück Futter suchen zu lassen.« Siehe Spannungen. Im Modell: `Lesart499`.
* **§ 503, OGH RS0015259** (`ECLI:AT:OGH0002:1957:RS0015259`): Holzbezugsrecht bei Verpachtung eines Zulehens (Land Salzburg). Nicht modelliert.
* **§§ 500, 501, 502:** Keine einschlägige Rechtsprechung gefunden (§ 501: kein Treffer; § 500 und § 502: nur Treffer zu anderen Normen).

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 498 Satz 1: „die Gattung und die Anzahl des Triebviehes; ferner, die Zeit und das Maß des Genusses nicht bestimmt worden“ kann so gelesen werden, dass nichts davon bestimmt sein darf, oder dass mindestens eines unbestimmt ist. `Lesart498` führt beide; sie weichen nur ab, wenn einiges bestimmt ist, anderes nicht (`lesarten_498_weichen_nur_ab`).
* § 498: „ruhige dreyßigjährige Besitz“: Das Modell rechnet „dreißigjährig“ als mindestens dreißig Jahre Besitz (Grenze 29 zu 30 in `beispiele_weiderecht_triebvieh`) und „ruhig“ als Tatsache der Eingabe. Ohne die Voraussetzungen trifft § 498 Satz 1 keine Aussage (`none`).
* § 498 Satz 2: „In zweifelhaften Fällen dienen folgende Vorschriften zur Richtschnur“ macht die §§ 499 bis 502 zur Richtschnur, nicht zu zwingendem Recht; das Modell führt sie als Auslegungsregeln ohne Rechtsfolge bei abweichender Vereinbarung und trifft dazu keine Aussage.
* § 499: „in so weit … Verordnungen nicht entgegenstehen“: Das Modell nimmt als Eingabe, ob eine politische oder forstliche Verordnung entgegensteht; dann ist das Vieh nicht erfasst. Ziegen außerhalb waldiger Gegenden und andere Gattungen als die genannten regelt § 499 nicht (`none`).
* § 500: „Mittelzahl“ sagt nichts zur Rundung; das Modell rundet ab (`mittelzahl500`). Die Grenze der Durchwinterung steht im Wortlaut im zweiten Satz („Erhellet auch diese nicht“); das Modell wendet sie nur an, wenn die Mittelzahl nicht erhellt (`durchwinterung_nur_ohne_mittelzahl`). „billige Rücksicht“ ist eine Wertung, die das Modell nicht ausrechnet (`billigeRuecksicht`).
* § 501: „eingeführten unangefochtenen Gebrauch“ und „verhindert, oder erschweret“ sind Tatsachenfragen der Eingabe; ohne eingeführten Gebrauch trifft § 501 keine Aussage (`none`).
* § 502: „in der Regel“ lässt Ausnahmen vom Verbot, den Eigentümer von der Mitweide auszuschließen, zu, ohne sie zu nennen; das Modell trifft für den Fall außerhalb der Regel keine Aussage (`erlaubt502`). „Wenn ein Schade zu befürchten ist“ ist eine Prognose der Eingabe.
* § 503 Satz 2: „diese Rechte“ nennt grammatisch Tierfang, Holzschlag, Steinbrechen und die übrigen Servituten; ob auch das Weiderecht gemeint ist, sagt der Wortlaut nicht. Das Modell trifft für das Weiderecht bei Berufung auf Miteigentum keine Aussage (`massstab503` liefert `none`).

### Genehmigung der Agrarbehörde für das Weiderecht
**Art:** Höchstgericht

**Wortlaut:** § 498 ABGB (`NOR12019258`) nennt keine Genehmigung einer Behörde: Ist bei Erwerbung nichts bestimmt, „so ist der ruhige dreyßigjährige Besitz zu schützen“.

**Rechtsprechung:** OGH RS0011585 (`ECLI:AT:OGH0002:1979:RS0011585`): Die Einräumung bedürfe in jedem Fall der Genehmigung der zuständigen Agrarbehörde; vorher bestehe kein Duldungsanspruch. OGH RS0038070 (`ECLI:AT:OGH0002:1981:RS0038070`): In Kärnten bedürfe die Einräumung nicht der Genehmigung (ausdrückliche Ablehnung von 4 Ob 535/78); weder das Servitutenpatent noch das Grundsatzgesetz 1951 zählten zum Rechtsbestand Kärntens.

**Modell:** Der Wortlaut nennt keine Genehmigung, die eine Entscheidungsreihe verlangt sie in jedem Fall, die andere nicht für Kärnten. Die Rechtssätze stehen nebeneinander (zuletzt bestätigt 1998 beziehungsweise 1990), und das Modell entscheidet nicht. `LesartGenehmigung` führt alle drei (`genehmigung498_lesarten`, `beispiele_weiderecht_triebvieh`).

### „Fremdes“ Vieh
**Art:** Höchstgericht

**Wortlaut:** § 499 ABGB (`NOR12018226`): „Unreines, ungesundes und fremdes Vieh ist stets von der Weide ausgeschlossen.“

**Rechtsprechung:** OGH RS0128683 (`ECLI:AT:OGH0002:2013:RS0128683`): Das Weiderecht räume nur das Recht ein, Vieh, das wirtschaftlich dem herrschenden Grundstück zuzurechnen ist, auf dem dienenden Grundstück Futter suchen zu lassen.

**Modell:** Der Wortlaut sagt nicht, wem das Vieh „fremd“ sein muss; naheliegend ist: nicht dem Berechtigten gehörig. Die Rechtsprechung stellt auf die wirtschaftliche Zurechnung zum herrschenden Grundstück ab. `Lesart499` führt beide; sie weichen nur ab, wenn das Vieh nach genau einer der Auffassungen fremd ist (`lesarten_499_weichen_nur_ab`).

## Befunde

* **§ 498: Der Besitz wird erst ab dreißig Jahren geschützt (`schutz_ab_dreissig_jahren`); die Voraussetzung nichts bestimmt ist strenger als mindestens eines unbestimmt (`unbestimmt498_gdw`, `nichts_bestimmt_staerker`, `lesarten_498_weichen_nur_ab`); die Genehmigung der Agrarbehörde ist eine offene Frage der Rechtsprechung (`genehmigung498_lesarten`).**
* **§ 499: Unreines, ungesundes und fremdes Vieh ist stets ausgeschlossen (`stets_ausgeschlossen`); Zug-, Rind- und Schafvieh sind erfasst (`zug_rind_schaf_erfasst`), Schweine und Federvieh nie (`schweine_federvieh_nie`), Ziegen nur außerhalb waldiger Gegenden nicht ausgeschlossen (`ziegen_nach_gegend`).**
* **§ 500: Die Mittelzahl liegt zwischen der kleinsten und der größten Triebzahl (`mittelzahl_zwischen`); ohne Wechsel der Anzahl und bei erhellter Mittelzahl bestimmt sie die Anzahl (`anzahl_500`); die Durchwinterungsgrenze gilt nur ohne Mittelzahl (`durchwinterung_gdw`, `durchwinterung_nur_ohne_mittelzahl`); Säugevieh zählt nicht (`saeugevieh_nicht_gezaehlt`).**
* **§ 501: Der Wirtschaftsbetrieb geht dem eingeführten Gebrauch vor (`wirtschaftsbetrieb_geht_vor`, `triftzeit_nach_gebrauch`).**
* **§ 502: Gras mähen, die Substanz verletzen und andere Benutzungen sind verboten, den Eigentümer von der Mitweide auszuschließen in der Regel (`verbote_502`); die Hirtenpflicht gilt bei zu befürchtendem Schaden (`hirtenpflicht502_gdw`).**
* **§ 503: Die Weiderechtsregeln gelten verhältnismäßig, bei Berufung auf Miteigentum gelten die Grundsätze der Gemeinschaft (`massstab_503`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung. (2) `none` heißt nur: Die Vorschrift regelt den Fall nicht; es heißt nicht „nicht erfasst“ oder „nicht erlaubt“. (3) „Ruhig“, „fremd“, „waldig“, „verhindert oder erschwert“ und „Schaden zu befürchten“ sind Tatsachenfragen, die das Modell nicht prüft. (4) Anzahlen sind natürliche Zahlen; die Mittelzahl wird abgerundet. (5) Landesrecht (Weide- und Waldservitutengesetze der Länder, Grundsatzgesetz 1951) ist nicht modelliert; § 498 ff. gelten als bundesrechtliche Auffangregeln, soweit das Landesrecht nichts bestimmt, ohne dass das Modell das Landesrecht prüft.

## Nicht modelliert

* § 498: Weiderechte in der Steiermark und Übertragung auf andere Liegenschaften (RS0109732), Bestand einer Gemeinschaftsweide (RS0015261), Landesrecht und agrarbehördliche Verfahren.
* § 499: Welche politischen und forstlichen Verordnungen entgegenstehen; die Beurteilung der wirtschaftlichen Zurechnung im Einzelnen.
* § 500: Die „billige Rücksicht“ auf Umfang und Beschaffenheit der Weide; die Berechnung des durchwinterbaren Bestands aus dem Futter.
* § 503: Holzbezugsrecht und andere Servituten im Einzelnen (RS0015259); die Grundsätze der Gemeinschaft des Eigentums (anderes Paket).
* Rechtsprechung zu diesen Paragraphen jenseits der gelesenen Treffer (alle Treffer der Abfragen wurden gelesen), VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.WeiderechtTriebvieh

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Schutz des Besitzes (§ 498 ABGB) -/

/-- Was bei der Erwerbung des Weiderechts bestimmt wurde. -/
structure Bestimmung498 where
  /-- Die Gattung des Triebviehes ist bestimmt. -/
  gattung : Bool
  /-- Die Anzahl des Triebviehes ist bestimmt. -/
  anzahl : Bool
  /-- Die Zeit des Genusses ist bestimmt. -/
  zeit : Bool
  /-- Das Maß des Genusses ist bestimmt. -/
  mass : Bool
  deriving DecidableEq, Repr

/-- Lesart des „nicht bestimmt worden“ in § 498: Nichts von den vier Dingen ist bestimmt, oder mindestens eines nicht. -/
inductive Lesart498 where
  | nichtsBestimmt
  | mindestensEinesUnbestimmt
  deriving DecidableEq, Repr

/-- Die Voraussetzung des § 498 Satz 1 nach der Lesart: Gattung, Anzahl, Zeit und Maß sind (alle, oder mindestens eines davon) nicht bestimmt. -/
def unbestimmt498 (l : Lesart498) (b : Bestimmung498) : Bool :=
  match l with
  | .nichtsBestimmt => !b.gattung && !b.anzahl && !b.zeit && !b.mass
  | .mindestensEinesUnbestimmt => !b.gattung || !b.anzahl || !b.zeit || !b.mass

/-- § 498 ABGB Satz 1: Ist bei Erwerbung des Weiderechts nichts Näheres bestimmt worden, ist der ruhige dreißigjährige Besitz zu schützen (`some true`). Sind die
    Voraussetzungen nicht erfüllt, regelt § 498 den Besitzschutz nicht (`none`). -/
def besitzGeschuetzt498 (l : Lesart498) (b : Bestimmung498) (besitzJahre : Nat) (ruhig : Bool) : Option Bool :=
  if unbestimmt498 l b && ruhig && decide (30 ≤ besitzJahre) then some true else none

/-- Lesart zur Genehmigung der Agrarbehörde: Der Wortlaut des § 498 nennt sie nicht; nach RS0011585 ist sie in jedem Fall erforderlich, nach RS0038070 in Kärnten nicht. -/
inductive LesartGenehmigung where
  | wortlaut
  | rs0011585
  | rs0038070
  deriving DecidableEq, Repr

/-- Ob die Einräumung eines Weiderechts zur Rechtswirksamkeit der Genehmigung der Agrarbehörde bedarf (`some true`), nicht bedarf (`some false`) oder nicht geregelt ist
    (`none`). Die Rechtssätze sind für die Steiermark (RS0109732) und Kärnten (RS0038070) ergangen; `kaernten` sagt, ob das Weiderecht in Kärnten liegt. -/
def genehmigungErforderlich498 (l : LesartGenehmigung) (kaernten : Bool) : Option Bool :=
  match l with
  | .wortlaut => none
  | .rs0011585 => some true
  | .rs0038070 => if kaernten then some false else none

/-- **Befund (§ 498):** Mit der Lesart nichts bestimmt ist die Voraussetzung strenger als mit der Lesart mindestens eines unbestimmt. -/
theorem nichts_bestimmt_staerker (b : Bestimmung498) :
    unbestimmt498 .nichtsBestimmt b = true → unbestimmt498 .mindestensEinesUnbestimmt b = true := by
  obtain ⟨a, c, d, e⟩ := b
  cases a <;> cases c <;> cases d <;> cases e <;> decide

/-- **Befund (§ 498):** Die Lesart nichts bestimmt verlangt, dass alle vier Dinge unbestimmt sind; die Lesart mindestens eines unbestimmt, dass es mindestens eines ist. -/
theorem unbestimmt498_gdw (b : Bestimmung498) :
    (unbestimmt498 .nichtsBestimmt b = true ↔ (b.gattung = false ∧ b.anzahl = false ∧ b.zeit = false ∧ b.mass = false)) ∧
    (unbestimmt498 .mindestensEinesUnbestimmt b = true ↔ (b.gattung = false ∨ b.anzahl = false ∨ b.zeit = false ∨ b.mass = false)) := by
  obtain ⟨a, c, d, e⟩ := b
  cases a <;> cases c <;> cases d <;> cases e <;> decide

/-- **Befund (Lesarten zu § 498):** Die Lesarten weichen nur ab, wenn einiges, aber nicht alles bestimmt ist. -/
theorem lesarten_498_weichen_nur_ab (b : Bestimmung498) (j : Nat) (r : Bool)
    (h : besitzGeschuetzt498 .nichtsBestimmt b j r ≠ besitzGeschuetzt498 .mindestensEinesUnbestimmt b j r) :
    r = true ∧ 30 ≤ j ∧ unbestimmt498 .nichtsBestimmt b = false ∧ unbestimmt498 .mindestensEinesUnbestimmt b = true := by
  obtain ⟨a, c, d, e⟩ := b
  cases a <;> cases c <;> cases d <;> cases e <;> cases r <;> by_cases hj : 30 ≤ j <;> simp_all [besitzGeschuetzt498, unbestimmt498]

/-- **Befund (§ 498):** Geschützt wird der Besitz erst ab dreißig Jahren und nur, wenn er ruhig ist. -/
theorem schutz_ab_dreissig_jahren (l : Lesart498) (b : Bestimmung498) (j : Nat) (r : Bool) :
    besitzGeschuetzt498 l b j r = some true → 30 ≤ j ∧ r = true := by
  unfold besitzGeschuetzt498
  by_cases h : (unbestimmt498 l b && r && decide (30 ≤ j)) = true
  · intro _
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨h.2, h.1.2⟩
  · simp [h]

/-- **Befund (§ 498, RS0011585, RS0038070):** Die Lesarten zur Genehmigung gehen für Kärnten auseinander. -/
theorem genehmigung498_lesarten :
    genehmigungErforderlich498 .wortlaut true = none ∧ genehmigungErforderlich498 .rs0011585 true = some true ∧
      genehmigungErforderlich498 .rs0038070 true = some false ∧ genehmigungErforderlich498 .rs0038070 false = none := by
  decide

/-! ## Gattung des Triebviehes (§ 499 ABGB) -/

/-- Gattungen, soweit § 499 sie nennt; `sonstiges` steht für jede andere. -/
inductive Gattung499 where
  | zugvieh
  | rindvieh
  | schafvieh
  | schweine
  | federvieh
  | ziegen
  | sonstiges
  deriving DecidableEq, Repr

/-- Lesart des „fremden“ Viehs: nicht dem Berechtigten gehörig (Wortlaut) oder wirtschaftlich nicht dem herrschenden Grundstück zuzurechnen (RS0128683). -/
inductive Lesart499 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Das Vieh im Einzelfall. -/
structure Stueck499 where
  gattung : Gattung499
  /-- Das Vieh gehört dem Berechtigten. -/
  gehoertDemBerechtigten : Bool
  /-- Das Vieh ist wirtschaftlich dem herrschenden Grundstück zuzurechnen. -/
  wirtschaftlichDemHerrschendenGut : Bool
  unrein : Bool
  ungesund : Bool
  /-- Es steht eine politische oder forstliche Verordnung entgegen. -/
  verordnungEntgegen : Bool
  /-- Die Gegend ist waldig. -/
  waldigeGegend : Bool
  deriving DecidableEq, Repr

/-- „Fremd“ nach der Lesart. -/
def fremd499 (l : Lesart499) (s : Stueck499) : Bool :=
  match l with
  | .wortlaut => !s.gehoertDemBerechtigten
  | .rechtsprechung => !s.wirtschaftlichDemHerrschendenGut

/-- § 499 ABGB: Das Weiderecht erstreckt sich, soweit keine politische oder forstliche Verordnung entgegensteht, auf jede Gattung von Zug-, Rind- und Schafvieh, nicht auf Schweine und Federvieh, in
    waldigen Gegenden ebenso wenig auf Ziegen; unreines, ungesundes und fremdes Vieh ist stets ausgeschlossen. `some true`: erfasst; `some false`: ausgeschlossen; `none`: nicht geregelt (andere
    Gattungen, Ziegen außerhalb waldiger Gegenden). -/
def erfasst499 (l : Lesart499) (s : Stueck499) : Option Bool :=
  if s.unrein || s.ungesund || fremd499 l s then some false
  else if s.verordnungEntgegen then some false
  else match s.gattung with
    | .zugvieh => some true
    | .rindvieh => some true
    | .schafvieh => some true
    | .schweine => some false
    | .federvieh => some false
    | .ziegen => if s.waldigeGegend then some false else none
    | .sonstiges => none

/-- **Befund (§ 499):** Unreines, ungesundes und fremdes Vieh ist stets ausgeschlossen, auch wenn es zu einer genannten Gattung gehört. -/
theorem stets_ausgeschlossen (l : Lesart499) (s : Stueck499) (h : s.unrein = true ∨ s.ungesund = true ∨ fremd499 l s = true) :
    erfasst499 l s = some false := by
  rcases h with h | h | h <;> simp [erfasst499, h]

/-- **Befund (§ 499):** Reines, gesundes, nicht fremdes Vieh der Gattungen Zug-, Rind- und Schafvieh ist ohne entgegenstehende Verordnung erfasst. -/
theorem zug_rind_schaf_erfasst (l : Lesart499) (s : Stueck499) (hg : s.gattung = .zugvieh ∨ s.gattung = .rindvieh ∨ s.gattung = .schafvieh)
    (h1 : s.unrein = false) (h2 : s.ungesund = false) (h3 : fremd499 l s = false) (h4 : s.verordnungEntgegen = false) :
    erfasst499 l s = some true := by
  rcases hg with hg | hg | hg <;> simp [erfasst499, hg, h1, h2, h3, h4]

/-- **Befund (§ 499):** Schweine und Federvieh sind nie erfasst. -/
theorem schweine_federvieh_nie (l : Lesart499) (s : Stueck499) (hg : s.gattung = .schweine ∨ s.gattung = .federvieh) :
    erfasst499 l s = some false := by
  unfold erfasst499
  rcases hg with hg | hg <;> simp [hg] <;> split <;> simp

/-- **Befund (§ 499):** Ziegen sind in waldigen Gegenden ausgeschlossen, sonst trifft § 499 keine Aussage. -/
theorem ziegen_nach_gegend (l : Lesart499) (s : Stueck499) (hg : s.gattung = .ziegen) (h1 : s.unrein = false) (h2 : s.ungesund = false)
    (h3 : fremd499 l s = false) (h4 : s.verordnungEntgegen = false) :
    erfasst499 l s = (if s.waldigeGegend then some false else none) := by
  simp [erfasst499, hg, h1, h2, h3, h4]

/-- **Befund (Lesarten zu § 499):** Die Lesarten weichen nur ab, wenn das Vieh nach genau einer der beiden Auffassungen fremd ist. -/
theorem lesarten_499_weichen_nur_ab (s : Stueck499) (h : erfasst499 .wortlaut s ≠ erfasst499 .rechtsprechung s) :
    fremd499 .wortlaut s ≠ fremd499 .rechtsprechung s := by
  intro e
  apply h
  simp [erfasst499, e]

/-! ## Anzahl des Triebviehes (§ 500 ABGB) -/

/-- Die Mittelzahl aus den Triebzahlen der drei ersten Jahre, abgerundet (das Gesetz sagt nichts zur Rundung). -/
def mittelzahl500 (erstes zweites drittes : Nat) : Nat :=
  (erstes + zweites + drittes) / 3

/-- Ausgang der Frage nach der Anzahl. -/
inductive Anzahl500 where
  /-- Die Anzahl hat nicht abgewechselt: § 500 Satz 1 regelt den Fall nicht. -/
  | keineAussage
  /-- Die Mittelzahl der drei ersten Jahre ist anzunehmen. -/
  | mittelzahl (n : Nat)
  /-- Die Mittelzahl erhellt nicht: billige Rücksicht auf Umfang und Beschaffenheit der Weide. -/
  | billigeRuecksicht
  deriving DecidableEq, Repr

/-- § 500 ABGB Satz 1 und 2: Hat die Anzahl in den letzten dreißig Jahren abgewechselt, ist aus den drei ersten Jahren die Mittelzahl anzunehmen; erhellt auch diese nicht, ist billige
    Rücksicht zu nehmen. `triftzahlen`: die drei Zahlen, sofern bekannt. -/
def anzahl500 (abgewechselt : Bool) (triftzahlen : Option (Nat × Nat × Nat)) : Anzahl500 :=
  if abgewechselt then
    match triftzahlen with
    | some (a, b, c) => .mittelzahl (mittelzahl500 a b c)
    | none => .billigeRuecksicht
  else .keineAussage

/-- § 500 ABGB Satz 2: Dem Berechtigten ist in diesem Fall (Mittelzahl erhellt nicht) nicht gestattet, mehr Vieh auf der fremden Weide zu halten, als er mit dem auf dem herrschenden Grund
    erzeugten Futter durchwintern kann. `some b`: die Grenze gilt und `b` sagt, ob sie eingehalten ist; `none`: die Grenze gilt nach dem Wortlaut nicht (Mittelzahl erhellt). -/
def durchwinterung500 (mittelzahlErhellt : Bool) (vieh durchwinterbar : Nat) : Option Bool :=
  if mittelzahlErhellt then none else some (decide (vieh ≤ durchwinterbar))

/-- § 500 ABGB Satz 3: Säugevieh wird nicht zur bestimmten Anzahl gerechnet. -/
def gezaehlteAnzahl500 (alleStuecke saeugevieh : Nat) : Nat :=
  alleStuecke - saeugevieh

/-- **Befund (§ 500):** Die Mittelzahl liegt zwischen der kleinsten und der größten Triebzahl. -/
theorem mittelzahl_zwischen (a b c : Nat) : min a (min b c) ≤ mittelzahl500 a b c ∧ mittelzahl500 a b c ≤ max a (max b c) := by
  unfold mittelzahl500
  constructor
  · apply (Nat.le_div_iff_mul_le (by decide)).2
    have h1 : min a (min b c) ≤ a := Nat.min_le_left _ _
    have h2 : min a (min b c) ≤ min b c := Nat.min_le_right _ _
    have h3 : min b c ≤ b := Nat.min_le_left _ _
    have h4 : min b c ≤ c := Nat.min_le_right _ _
    omega
  · apply Nat.div_le_of_le_mul
    have h1 : a ≤ max a (max b c) := Nat.le_max_left _ _
    have h2 : b ≤ max b c := Nat.le_max_left _ _
    have h3 : c ≤ max b c := Nat.le_max_right _ _
    have h4 : max b c ≤ max a (max b c) := Nat.le_max_right _ _
    omega

/-- **Befund (§ 500):** Ohne Wechsel der Anzahl trifft § 500 Satz 1 keine Aussage; mit Wechsel gilt die Mittelzahl, sonst die billige Rücksicht. -/
theorem anzahl_500 (z : Option (Nat × Nat × Nat)) :
    anzahl500 false z = .keineAussage ∧ anzahl500 true none = .billigeRuecksicht ∧
      ∀ a b c, anzahl500 true (some (a, b, c)) = .mittelzahl (mittelzahl500 a b c) := by
  simp [anzahl500]

/-- **Befund (§ 500):** Die Durchwinterungsgrenze gilt nur, wenn die Mittelzahl nicht erhellt, und ist bei gleich vielen Stücken noch eingehalten. -/
theorem durchwinterung_gdw (v d : Nat) :
    durchwinterung500 false v d = some true ↔ v ≤ d := by
  simp [durchwinterung500]

/-- **Befund (§ 500):** Erhellt die Mittelzahl, trifft die Durchwinterungsgrenze nicht. -/
theorem durchwinterung_nur_ohne_mittelzahl (v d : Nat) : durchwinterung500 true v d = none := by
  simp [durchwinterung500]

/-- **Befund (§ 500):** Das Säugevieh verkleinert die gezählte Anzahl und kann sie nicht unter null drücken. -/
theorem saeugevieh_nicht_gezaehlt (a s : Nat) : gezaehlteAnzahl500 a s ≤ a ∧ (s ≤ a → gezaehlteAnzahl500 a s + s = a) := by
  unfold gezaehlteAnzahl500
  omega

/-! ## Triftzeit, Maß des Genusses, andere Servituten (§§ 501 bis 503 ABGB) -/

/-- § 501 ABGB: Die Triftzeit wird durch den in jeder Feldmark eingeführten unangefochtenen Gebrauch bestimmt; in keinem Fall darf der politisch geordnete Wirtschaftsbetrieb durch die
    Behütung verhindert oder erschwert werden. `some false`: die Behütung ist in dieser Zeit nicht zulässig; `some true`: nach dem Gebrauch zulässig; `none`: nicht geregelt. -/
def triftzeitZulaessig501 (eingefuehrterGebrauch wirtschaftsbetriebVerhindertOderErschwert : Bool) : Option Bool :=
  if wirtschaftsbetriebVerhindertOderErschwert then some false
  else if eingefuehrterGebrauch then some true
  else none

/-- Handlungen des Berechtigten nach § 502. -/
inductive Handlung502 where
  | grasMaehen
  | eigentuemerVonMitweideAusschliessen
  | substanzVerletzen
  | andereBenutzung
  | weidenMitVieh
  deriving DecidableEq, Repr

/-- § 502 ABGB Sätze 1 und 2: Der Genuss des Weiderechts erstreckt sich auf keine andere Benutzung; der Berechtigte darf weder Gras mähen noch in der Regel den Eigentümer von der
    Mitweide ausschließen, am wenigsten die Substanz der Weide verletzen. `ausnahmeVonDerRegel`: Es liegt ein Fall außerhalb der Regel vor (nur für den Ausschluss von der Mitweide). `none`: nicht geregelt. -/
def erlaubt502 (h : Handlung502) (ausnahmeVonDerRegel : Bool) : Option Bool :=
  match h with
  | .grasMaehen => some false
  | .eigentuemerVonMitweideAusschliessen => if ausnahmeVonDerRegel then none else some false
  | .substanzVerletzen => some false
  | .andereBenutzung => some false
  | .weidenMitVieh => none

/-- § 502 ABGB Satz 3: Wenn ein Schaden zu befürchten ist, muss der Berechtigte sein Vieh von einem Hirten hüten lassen (`some true`); sonst regelt § 502 es nicht (`none`). -/
def hirtePflicht502 (schadenZuBefuerchten : Bool) : Option Bool :=
  if schadenZuBefuerchten then some true else none

/-- Rechte, auf die § 503 verweist. -/
inductive Recht503 where
  | weiderecht
  | tierfang
  | holzschlag
  | steinbrechen
  | uebrigeServitut
  deriving DecidableEq, Repr

/-- Nach welchen Regeln ein Streit entschieden wird. -/
inductive Massstab503 where
  /-- Die Vorschriften des Weiderechts selbst (§§ 498 bis 502). -/
  | weiderechtVorschriften
  /-- Die Vorschriften des Weiderechts verhältnismäßig (§ 503 Satz 1). -/
  | weiderechtVerhaeltnismaessig
  /-- Die Grundsätze der Gemeinschaft des Eigentums (§ 503 Satz 2). -/
  | gemeinschaftDesEigentums
  deriving DecidableEq, Repr

/-- § 503 ABGB: Die Vorschriften über das Weiderecht gelten verhältnismäßig auch für Tierfang, Holzschlag, Steinbrechen und die übrigen Servituten; wer diese Rechte auf Miteigentum gründen zu
    können glaubt, dessen Streit ist nach den Grundsätzen über die Gemeinschaft des Eigentums zu entscheiden. Ob der Satz 2 auch das Weiderecht erfasst, sagt der Wortlaut nicht (`none`). -/
def massstab503 (r : Recht503) (gruendetAufMiteigentum : Bool) : Option Massstab503 :=
  match r, gruendetAufMiteigentum with
  | .weiderecht, false => some .weiderechtVorschriften
  | .weiderecht, true => none
  | _, true => some .gemeinschaftDesEigentums
  | _, false => some .weiderechtVerhaeltnismaessig

/-- **Befund (§ 501):** Ein Wirtschaftsbetrieb, der verhindert oder erschwert würde, geht dem eingeführten Gebrauch immer vor. -/
theorem wirtschaftsbetrieb_geht_vor (g : Bool) : triftzeitZulaessig501 g true = some false := by
  simp [triftzeitZulaessig501]

/-- **Befund (§ 501):** Ohne Behinderung des Wirtschaftsbetriebs entscheidet der eingeführte Gebrauch; fehlt er, trifft § 501 keine Aussage. -/
theorem triftzeit_nach_gebrauch (g : Bool) :
    triftzeitZulaessig501 g false = (if g then some true else none) := by
  cases g <;> simp [triftzeitZulaessig501]

/-- **Befund (§ 502):** Gras mähen, die Substanz verletzen und andere Benutzungen sind nie erlaubt; den Eigentümer von der Mitweide auszuschließen nur außerhalb der Regel nicht geregelt. -/
theorem verbote_502 (a : Bool) :
    erlaubt502 .grasMaehen a = some false ∧ erlaubt502 .substanzVerletzen a = some false ∧ erlaubt502 .andereBenutzung a = some false ∧
      erlaubt502 .eigentuemerVonMitweideAusschliessen false = some false ∧ erlaubt502 .eigentuemerVonMitweideAusschliessen true = none := by
  simp [erlaubt502]

/-- **Befund (§ 502):** Die Hirtenpflicht gilt nur, wenn ein Schaden zu befürchten ist. -/
theorem hirtenpflicht502_gdw (s : Bool) : hirtePflicht502 s = some true ↔ s = true := by
  cases s <;> simp [hirtePflicht502]

/-- **Befund (§ 503):** Außer beim Weiderecht selbst gilt bei Miteigentum die Gemeinschaft, sonst die Weiderechtsvorschriften verhältnismäßig. -/
theorem massstab_503 (r : Recht503) (hr : r ≠ .weiderecht) :
    massstab503 r true = some .gemeinschaftDesEigentums ∧ massstab503 r false = some .weiderechtVerhaeltnismaessig := by
  cases r <;> simp_all [massstab503]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_weiderecht_triebvieh :
    besitzGeschuetzt498 .nichtsBestimmt ⟨false, false, false, false⟩ 30 true = some true ∧
    besitzGeschuetzt498 .nichtsBestimmt ⟨false, false, false, false⟩ 29 true = none ∧
    besitzGeschuetzt498 .nichtsBestimmt ⟨false, false, false, false⟩ 30 false = none ∧
    besitzGeschuetzt498 .nichtsBestimmt ⟨true, false, false, false⟩ 40 true = none ∧
    besitzGeschuetzt498 .mindestensEinesUnbestimmt ⟨true, false, false, false⟩ 40 true = some true ∧
    genehmigungErforderlich498 .rs0011585 false = some true ∧
    erfasst499 .wortlaut ⟨.rindvieh, true, true, false, false, false, false⟩ = some true ∧
    erfasst499 .wortlaut ⟨.schweine, true, true, false, false, false, false⟩ = some false ∧
    erfasst499 .wortlaut ⟨.ziegen, true, true, false, false, false, true⟩ = some false ∧
    erfasst499 .wortlaut ⟨.ziegen, true, true, false, false, false, false⟩ = none ∧
    erfasst499 .wortlaut ⟨.sonstiges, true, true, false, false, false, false⟩ = none ∧
    erfasst499 .wortlaut ⟨.rindvieh, true, true, true, false, false, false⟩ = some false ∧
    erfasst499 .wortlaut ⟨.rindvieh, true, true, false, false, true, false⟩ = some false ∧
    erfasst499 .wortlaut ⟨.rindvieh, true, false, false, false, false, false⟩ = some true ∧
    erfasst499 .rechtsprechung ⟨.rindvieh, true, false, false, false, false, false⟩ = some false ∧
    anzahl500 false none = .keineAussage ∧ anzahl500 true (some (10, 20, 30)) = .mittelzahl 20 ∧ anzahl500 true none = .billigeRuecksicht ∧
    mittelzahl500 1 1 2 = 1 ∧
    durchwinterung500 false 10 10 = some true ∧ durchwinterung500 false 11 10 = some false ∧ durchwinterung500 true 11 10 = none ∧
    gezaehlteAnzahl500 12 2 = 10 ∧
    triftzeitZulaessig501 true true = some false ∧ triftzeitZulaessig501 true false = some true ∧ triftzeitZulaessig501 false false = none ∧
    erlaubt502 .grasMaehen false = some false ∧ erlaubt502 .eigentuemerVonMitweideAusschliessen true = none ∧ erlaubt502 .weidenMitVieh false = none ∧
    hirtePflicht502 true = some true ∧ hirtePflicht502 false = none ∧
    massstab503 .tierfang true = some .gemeinschaftDesEigentums ∧ massstab503 .holzschlag false = some .weiderechtVerhaeltnismaessig ∧
    massstab503 .weiderecht false = some .weiderechtVorschriften ∧ massstab503 .weiderecht true = none := by
  decide

end AustrianLawLean.ABGB.WeiderechtTriebvieh
