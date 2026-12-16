import AustrianLawLean.Grundlagen.Wertung

/-!
# Verkürzter Pflichtteil, Enterbung, Beweislast und Vermutungen bei Enterbung ohne Grund und Übergehung (§§ 729, 769, 774, 775 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 729 (`NOR40172955`, „Verkürzter Pflichtteil und Folgen einer Enterbung“, Dreizehntes Hauptstück), § 769 (`NOR40172982`, „Enterbung“, Vierzehntes Hauptstück), § 774 (`NOR40172988`, „Beweislast“), § 775 (`NOR40172989`, „Enterbung ohne Grund und Übergehung“). Den Pflichtteil selbst (§§ 756 bis 760, 776) enthält `ABGB.Erbrecht`, die Enterbungsgründe und das Widerrufsrecht (§§ 770 bis 773) `ABGB.Erbunwuerdigkeit`, die Erfüllung (§§ 761 bis 764) `ABGB.PflichtteilErfuellungDeckung`.

Zitate:
* **§ 729 Abs 1 ABGB:** „Ist eine pflichtteilsberechtigte Person durch eine letztwillige Verfügung verkürzt worden, so kann sie sich auf das Gesetz berufen und den ihr gebührenden Pflichtteil fordern.“
* **§ 729 Abs 2 ABGB:** „Hat der Verstorbene die gänzliche oder teilweise Entziehung des Pflichtteils verfügt, so wird vermutet, dass er der enterbten Person auch deren gesetzlichen Erbteil entziehen wollte.“
* **§ 729 Abs 3 ABGB:** „Bei gesetzlicher Erbfolge erben die Nachkommen der enterbten Person an deren Stelle, auch wenn diese den Verstorbenen überlebt hat.“
* **§ 769 ABGB:** „Enterbung ist die gänzliche oder teilweise Entziehung des Pflichtteils durch letztwillige Verfügung.“
* **§ 774 Abs 1 ABGB:** „Das Vorliegen eines Enterbungsgrundes muss der Pflichtteilsschuldner beweisen.“ **Abs 2:** „Bei Vorliegen eines Enterbungsgrundes wird vermutet, dass dieser für die ausdrückliche oder stillschweigende Enterbung ursächlich war.“
* **§ 775 Abs 1 ABGB:** „Hat der Verstorbene den Pflichtteilsberechtigten wegen eines bestimmten Verhaltens, das keinen Enterbungsgrund darstellt, ausdrücklich oder stillschweigend enterbt, so wird vermutet, dass er ihn auf den Pflichtteil setzen und nicht mit einem Erbteil bedenken wollte.“
* **§ 775 Abs 2 ABGB:** „Wenn der Verstorbene Kinder und deren Nachkommen hatte, von deren Geburt er bei Errichtung einer letztwilligen Verfügung nicht wusste, wird vermutet, dass er ihnen letztwillig etwas zukommen lassen wollte. Hatte er daneben noch andere Kinder, so wird vermutet, dass er das ihm nicht bekannte Kind zumindest gleich bedacht hätte wie das am mindesten bedachte Kind. Wenn das ihm nicht bekannte Kind sein einziges war, gilt die letztwillige Verfügung als widerrufen, es sei denn, dass der Verstorbene diese Verfügung auch in Kenntnis von seinem Kind errichtet hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 729 (0 Treffer), § 769 (5 Treffer, alle gelesen), § 774 (30 Treffer, die ersten zehn gelesen, die übrigen 20 nicht abgefragt), § 775 (26 Treffer, die ersten zehn gelesen, die übrigen 16 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Die meisten Rechtssätze unter diesen Nummern sind vor dem ErbRÄG 2015 ergangen und betreffen die damaligen Paragraphen gleicher Nummer (Enterbungsgründe, Belastung des Pflichtteils, Anrechnung); sie sind hier nicht auf den heutigen Wortlaut übertragen.
* **§ 775 Abs 2, OGH RS0133177** (`ECLI:AT:OGH0002:2020:RS0133177`, 2Ob87/19m, 26. 5. 2020): »Von der Bestimmung des § 775 Abs 2 ABGB ist auch der Fall eines nach Errichtung der letztwilligen Verfügung geborenen Kindes mitumfasst.« Das Modell führt das nach Errichtung geborene Kind als unbekanntes Kind (`LageAbs2.unbekannt`).
* **§ 775 Abs 2, OGH RS0133179** (`ECLI:AT:OGH0002:2020:RS0133179`, 2Ob87/19m, 26. 5. 2020): »Die Voraussetzung der „Kausalität der Unkenntnis“ in § 775 Abs 2 ABGB ist auf alle in dieser Bestimmung genannten Fälle anzuwenden.« Siehe Spannungen.
* **§ 775, OGH RS0012879** (`ECLI:AT:OGH0002:1987:RS0012879`, zuletzt 2Ob239/15h, 31. 8. 2016): »Mehrere Pflichtteilsberechtigte sind formelle Streitgenossen.« Nicht modelliert (Verfahrensrecht).
* **§ 774, OGH RS0012871** (`ECLI:AT:OGH0002:1972:RS0012871`, zuletzt 3Ob209/14b, 21. 1. 2015, Normen: `ABGB §774; ABGB §784`): Der Pflichtteilsanspruch sei ‚eine Forderung auf einen verhältnismäßigen Teil des Nachlaßwertes‘ und eine Schuld des Nachlasses. Dieser Rechtssatz und die übrigen gelesenen zu § 774 (RS0110911, RS0105265, RS0131267, RS0012566, RS0012874, RS0012876, RS0015381, RS0127902) betreffen nach ihrem Inhalt die Belastung und Beschränkung zugewendeter Vermögenswerte und die Anrechnung (heute etwa § 762); sie sind nicht modelliert.
* **§ 775, OGH RS0012882, RS0008114, RS0106573, RS0013794, RS0012293, RS0012566, RS0012876** (je gelesen): Zum Pflichtteilsanspruch des gesetzlichen Erben, zur Anfechtung durch die Verlassenschaft, zum Pflichtteilsverzicht, zur Form des Verzichts und zur Pflichtteilsklage gegen die Verlassenschaft. Nicht modelliert.
* **§ 769, OGH RS0106221, RS0115480, RS0106223, RS0106222, RS0012847** (je gelesen): Sie betreffen nach ihrem Inhalt die Enterbungsgründe der früheren Fassung (Notstand, Beistandspflicht, anstößige Lebensart) und werden hier nicht verwendet (siehe `ABGB.Erbunwuerdigkeit` für §§ 770 bis 773).

## Spannungen

### § 775 Abs 2: Kausalität der Unkenntnis auch für Satz 1 und Satz 2
**Art:** Ergänzung

**Wortlaut:** § 775 Abs 2 Satz 1 „wird vermutet, dass er ihnen letztwillig etwas zukommen lassen wollte“ und Satz 3 „es sei denn, dass der Verstorbene diese Verfügung auch in Kenntnis von seinem Kind errichtet hätte“ (`NOR40172989`)

**Rechtsprechung:** OGH RS0133179 (2Ob87/19m, 26. 5. 2020): »Die Voraussetzung der ‚Kausalität der Unkenntnis‘ in § 775 Abs 2 ABGB ist auf alle in dieser Bestimmung genannten Fälle anzuwenden.«

**Modell:** Der Wortlaut knüpft die Ausnahme (auch in Kenntnis errichtet) nur an Satz 3; Satz 1 und 2 nennen sie nicht (`Lesart.wortlaut`: Satz 1 gibt bei unbekanntem Kind `ja`, gleichgültig, ob die Verfügung auch in Kenntnis errichtet worden wäre). Die Rechtsprechung wendet die Kausalität auf alle Fälle an (`Lesart.rechtsprechung`: Satz 1 gibt `nein`, wenn er die Verfügung auch in Kenntnis errichtet hätte). Die Lesarten gehen genau dort auseinander (`satz1_lesarten_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 729 Abs 1 sagt „verkürzt worden“; das Modell liest das als: Der Wert dessen, was die Person aus der letztwilligen Verfügung erhält, liegt unter dem Pflichtteil. Was darauf anzurechnen ist, regeln §§ 761 bis 763 und 780 (siehe `ABGB.PflichtteilErfuellungDeckung`).
* § 729 Abs 2 sagt „gänzliche oder teilweise Entziehung“ und „auch deren gesetzlichen Erbteil entziehen“; ob bei teilweiser Entziehung des Pflichtteils auch der Erbteil nur teilweise als entzogen vermutet wird, sagt der Wortlaut nicht. Das Modell führt nur, dass die Vermutung eintritt.
* § 729 Abs 2 und § 774 Abs 2 sagen „wird vermutet“; ob und wie die Vermutung zu widerlegen ist, sagt der Wortlaut nicht. Das Modell führt die Vermutung, nicht ihre Widerlegung.
* § 774 Abs 1 sagt, wer beweisen muss, nicht, was bei misslungenem Beweis folgt. Das Modell liefert dann `offen`, nicht „kein Enterbungsgrund“.
* § 775 Abs 1 sagt „ausdrücklich oder stillschweigend“; beide Fälle haben dieselbe Folge, das Modell unterscheidet sie nicht.
* § 775 Abs 2 Satz 2 sagt „zumindest gleich bedacht“; wie sich „bedacht“ bewertet (Wert der Zuwendung an die anderen Kinder), sagt der Wortlaut nicht. Das Modell nimmt die Zuwendungen an die anderen Kinder in Cent als Eingabe und führt den kleinsten Betrag.

## Befunde

* **§ 729 Abs 1: Wer durch die Verfügung weniger als den Pflichtteil erhält, kann den Pflichtteil fordern; wer genau oder mehr erhält, ist nicht verkürzt und § 729 Abs 1 trifft keine Aussage (`abs1_grenze`).**
* **§ 729 Abs 2 und 769: Eine Enterbung ist jede gänzliche oder teilweise Entziehung des Pflichtteils durch letztwillige Verfügung (`enterbung_gdw`); dann wird vermutet, dass auch der gesetzliche Erbteil entzogen werden sollte (`abs2_vermutung`).**
* **§ 729 Abs 3: Bei gesetzlicher Erbfolge erben die Nachkommen des Enterbten an seiner Stelle (`abs3_nachkommen`).**
* **§ 774: Steht der Enterbungsgrund nach dem Beweis des Pflichtteilsschuldners fest, wird seine Ursächlichkeit vermutet; ohne den Beweis ist die Frage offen (`beweis774`, `ursaechlichkeit_nur_bei_beweis`).**
* **§ 775 Abs 1: Wer wegen eines Verhaltens enterbt wurde, das keinen Enterbungsgrund darstellt, wird im Zweifel auf den Pflichtteil gesetzt (`abs1_775_tabelle`).**
* **§ 775 Abs 2: Das unbekannte Kind wird bedacht, mindestens wie das am mindesten bedachte Kind; war es das einzige, gilt die Verfügung als widerrufen, außer er hätte sie auch in Kenntnis errichtet (`satz2_kleinste`, `satz2_kleinste_le_jede`, `satz3_tabelle`, `satz1_lesarten_weichen_ab`).**
* **Nicht-Leerheit:** `beispiele_729`, `beispiele_774`, `beispiele_775` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent. (2) Ob ein Verhalten einen Enterbungsgrund darstellt (`verhaltenIstGrund`) und ob der Verstorbene die Verfügung auch in Kenntnis errichtet hätte (`auchInKenntnis`), sind Wertungen als Eingaben. (3) Ein nach der Errichtung geborenes Kind gilt als unbekanntes Kind (RS0133177). (4) `ja` heißt bei den Vermutungen: Die Vermutung gilt; `offen`: keine Aussage; `nein`: Die Voraussetzung der Vermutung fehlt nach der Lesart.

## Nicht modelliert

* § 729 Abs 1: die Höhe des gebührenden Pflichtteils (siehe `ABGB.Erbrecht`), die Berechnung der Verkürzung im Einzelnen, die Frage, auf wen sich die Berufung auf das Gesetz richtet. § 729 Abs 3: die Verteilung unter mehreren Nachkommen (siehe `ABGB.Erbrecht`, §§ 733, 734).
* § 769: die Gründe der Enterbung (§ 770, siehe `ABGB.Erbunwuerdigkeit`), die Form der letztwilligen Verfügung (siehe `ABGB.TestamentForm`).
* § 774: die Widerlegung der Vermutung, die Beweiswürdigung, die Bestimmung des Pflichtteilsschuldners (siehe `ABGB.PflichtteilErfuellungDeckung`).
* § 729 Abs 1: die Voraussetzung, dass die Person pflichtteilsberechtigt ist (§ 757), prüft `kannPflichtteilFordern` nicht; sie ist Aufrufersache. § 729 Abs 3: „auch wenn diese den Verstorbenen überlebt hat“ ist im Code nicht eigens belegt; die Funktion ändert ihr Ergebnis nicht danach, ob die enterbte Person überlebt hat.
* § 775: der Wert der Zuwendungen im Einzelnen, die Wirkung eines teilweisen Widerrufs, die Rechtsfolgen der Setzung auf den Pflichtteil im Einzelnen (siehe `ABGB.PflichtteilErfuellungDeckung`, § 761 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 729, 769, 774, 775 ABGB (Pflichtteilsrecht bei Enterbung, Vermutung, Verkürzung), OGH RS0133179 | `abs1_grenze`, `enterbung_gdw`, `ursaechlichkeit_gdw`, `satz1_lesarten_weichen_ab`, `satz2_kleinste`, `kleinste_le`

namespace AustrianLawLean.ABGB.PflichtteilEnterbungVermutung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 729 und § 769: Verkürzung und Enterbung -/

/-- § 729 Abs 1: Kann die Person den Pflichtteil fordern? `some true`, wenn sie durch die letztwillige Verfügung verkürzt worden ist (sie erhält weniger als den Pflichtteil, beides in Cent); sonst trifft § 729 Abs 1 keine Aussage (`none`). -/
def kannPflichtteilFordern (pflichtteilCent erhaltenCent : Nat) : Option Bool :=
  if erhaltenCent < pflichtteilCent then some true else none

/-- **Befund (§ 729 Abs 1, Grenze beidseitig):** Ein Cent weniger als der Pflichtteil: verkürzt; genau der Pflichtteil und mehr: keine Aussage. -/
theorem abs1_grenze :
    kannPflichtteilFordern 1000 999 = some true ∧ kannPflichtteilFordern 1000 1000 = none ∧
    kannPflichtteilFordern 1000 1001 = none ∧ kannPflichtteilFordern 1000 0 = some true := by
  decide

/-- Ausmaß der Entziehung des Pflichtteils (§ 769). -/
inductive Entziehung where
  /-- Keine Entziehung. -/
  | keine
  /-- Teilweise Entziehung. -/
  | teilweise
  /-- Gänzliche Entziehung. -/
  | gaenzlich
  deriving DecidableEq, Repr

/-- § 769: Enterbung ist die gänzliche oder teilweise Entziehung des Pflichtteils durch letztwillige Verfügung. -/
def istEnterbung (e : Entziehung) (durchLetztwilligeVerfuegung : Bool) : Bool :=
  e != .keine && durchLetztwilligeVerfuegung

/-- **Befund (§ 769):** Enterbung ist genau die gänzliche oder teilweise Entziehung durch letztwillige Verfügung. -/
theorem enterbung_gdw (e : Entziehung) (b : Bool) :
    istEnterbung e b = true ↔ ((e = .teilweise ∨ e = .gaenzlich) ∧ b = true) := by
  cases e <;> cases b <;> decide

/-- § 729 Abs 2: Wird vermutet, dass der Verstorbene der enterbten Person auch den gesetzlichen Erbteil entziehen wollte? `some true`, wenn er die gänzliche oder teilweise Entziehung des Pflichtteils verfügt hat (Enterbung nach § 769); sonst keine Aussage (`none`). -/
def erbteilMitentzogenVermutet (e : Entziehung) (durchLetztwilligeVerfuegung : Bool) : Option Bool :=
  if istEnterbung e durchLetztwilligeVerfuegung then some true else none

/-- **Befund (§ 729 Abs 2):** Bei gänzlicher und bei teilweiser Entziehung durch letztwillige Verfügung wird die Entziehung des Erbteils vermutet; ohne Entziehung oder ohne letztwillige Verfügung keine Aussage. -/
theorem abs2_vermutung :
    erbteilMitentzogenVermutet .gaenzlich true = some true ∧ erbteilMitentzogenVermutet .teilweise true = some true ∧
    erbteilMitentzogenVermutet .keine true = none ∧ erbteilMitentzogenVermutet .gaenzlich false = none := by
  decide

/-- § 729 Abs 3: Erben die Nachkommen der enterbten Person an deren Stelle? `some true` bei gesetzlicher Erbfolge, enterbter Person und vorhandenen Nachkommen (gleichgültig, ob die enterbte Person den Verstorbenen überlebt hat); sonst keine Aussage (`none`). -/
def nachkommenErbenAnStelle (gesetzlicheErbfolge enterbt hatNachkommen : Bool) : Option Bool :=
  if gesetzlicheErbfolge && enterbt && hatNachkommen then some true else none

/-- **Befund (§ 729 Abs 3):** Nur wenn alle drei Voraussetzungen vorliegen, erben die Nachkommen; sonst keine Aussage. -/
theorem abs3_nachkommen (g e n : Bool) :
    nachkommenErbenAnStelle g e n = some true ↔ (g = true ∧ e = true ∧ n = true) := by
  cases g <;> cases e <;> cases n <;> decide

/-- **Beispiele (§§ 729, 769, jeder Ausgang):** Verkürzt: Forderung; nicht verkürzt: keine Aussage; Enterbung: Vermutung; Nachkommen treten ein. -/
theorem beispiele_729 :
    kannPflichtteilFordern 5000 2000 = some true ∧ kannPflichtteilFordern 5000 5000 = none ∧
    istEnterbung .gaenzlich true = true ∧ istEnterbung .keine true = false ∧
    erbteilMitentzogenVermutet .teilweise true = some true ∧ erbteilMitentzogenVermutet .keine false = none ∧
    nachkommenErbenAnStelle true true true = some true ∧ nachkommenErbenAnStelle false true true = none := by
  decide

/-! ## § 774: Beweislast und Vermutung der Ursächlichkeit -/

/-- § 774 Abs 1: Der Pflichtteilsschuldner muss das Vorliegen des Enterbungsgrundes beweisen. Hat er es bewiesen, steht der Grund fest (`ja`); sonst trifft § 774 keine Aussage über den Grund (`offen`). -/
def beweis774 (bewiesenVomPflichtteilsschuldner : Bool) : Wertung :=
  if bewiesenVomPflichtteilsschuldner then ja else offen

/-- § 774 Abs 2: Liegt ein Enterbungsgrund vor (`ja`), wird vermutet, dass er für die Enterbung ursächlich war (`ja`); sonst trifft Abs 2 keine Aussage (`offen`). -/
def ursaechlichkeit774 (grund : Wertung) : Wertung :=
  match grund with
  | ja => ja
  | _ => offen

/-- **Befund (§ 774):** Ist der Grund bewiesen, wird die Ursächlichkeit vermutet; ohne Beweis bleibt beides offen (nicht verneint). -/
theorem ursaechlichkeit_nur_bei_beweis :
    ursaechlichkeit774 (beweis774 true) = ja ∧ ursaechlichkeit774 (beweis774 false) = offen ∧
    beweis774 true = ja ∧ beweis774 false = offen := by
  decide

/-- **Befund (§ 774 Abs 2):** Die Vermutung der Ursächlichkeit gilt nur bei feststehendem Grund; bei verneintem oder offenem Grund trifft Abs 2 keine Aussage. -/
theorem ursaechlichkeit_gdw (g : Wertung) : ursaechlichkeit774 g = ja ↔ g = ja := by
  cases g <;> decide

/-- **Beispiele (§ 774, jeder Ausgang):** Bewiesener Grund: Vermutung der Ursächlichkeit; nicht bewiesener Grund: offen; verneinter Grund: offen. -/
theorem beispiele_774 :
    ursaechlichkeit774 (beweis774 true) = ja ∧ ursaechlichkeit774 (beweis774 false) = offen ∧
    ursaechlichkeit774 nein = offen := by
  decide

/-! ## § 775: Enterbung ohne Grund und Übergehung -/

/-- § 775 Abs 1: Wird vermutet, dass der Verstorbene den Pflichtteilsberechtigten auf den Pflichtteil setzen und nicht mit einem Erbteil bedenken wollte? `ja`, wenn er ihn wegen eines bestimmten Verhaltens (ausdrücklich oder stillschweigend) enterbt hat und das Verhalten keinen Enterbungsgrund darstellt (`nein`); sonst keine Aussage (`offen`). -/
def setzungAufPflichtteilVermutet (enterbtWegenVerhalten : Bool) (verhaltenIstGrund : Wertung) : Wertung :=
  if enterbtWegenVerhalten then
    match verhaltenIstGrund with
    | nein => ja
    | _ => offen
  else offen

/-- **Befund (§ 775 Abs 1):** Die Vermutung gilt nur, wenn die Enterbung auf einem Verhalten beruht, das feststehend keinen Grund darstellt; stellt es einen Grund dar oder ist das offen, keine Aussage. -/
theorem abs1_775_tabelle :
    setzungAufPflichtteilVermutet true nein = ja ∧ setzungAufPflichtteilVermutet true ja = offen ∧
    setzungAufPflichtteilVermutet true offen = offen ∧ setzungAufPflichtteilVermutet false nein = offen := by
  decide

/-- Lesarten zu § 775 Abs 2 (siehe Spannungen). -/
inductive Lesart where
  /-- Wortlaut: Die Ausnahme ‚auch in Kenntnis … errichtet‘ steht nur in Satz 3. -/
  | wortlaut
  /-- OGH RS0133179: Die Kausalität der Unkenntnis gilt für alle Fälle. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage nach § 775 Abs 2. -/
structure LageAbs2 where
  /-- Der Verstorbene hatte ein Kind, von dessen Geburt er bei Errichtung nicht wusste (auch ein nach der Errichtung geborenes, RS0133177). -/
  unbekannt : Bool
  /-- Zuwendungen an die anderen Kinder in Cent (leer, wenn das unbekannte Kind sein einziges war). -/
  zuwendungenAndere : List Nat
  /-- Hätte der Verstorbene die Verfügung auch in Kenntnis des Kindes errichtet? -/
  auchInKenntnis : Wertung
  deriving Repr

/-- § 775 Abs 2 Satz 1: Wird vermutet, dass der Verstorbene dem unbekannten Kind letztwillig etwas zukommen lassen wollte? Wortlaut: `ja` bei unbekanntem Kind. Rechtsprechung: nur, wenn er die Verfügung nicht auch in Kenntnis errichtet hätte (`nein`, wenn doch; `offen`, wenn das offen ist). Ohne unbekanntes Kind keine Aussage (`offen`). -/
def satz1 (les : Lesart) (l : LageAbs2) : Wertung :=
  if l.unbekannt then
    match les with
    | .wortlaut => ja
    | .rechtsprechung => nicht l.auchInKenntnis
  else offen

/-- Der kleinste Betrag einer Liste, `none` bei leerer Liste. -/
def kleinste : List Nat → Option Nat
  | [] => none
  | x :: xs => some (match kleinste xs with | none => x | some m => min x m)

/-- § 775 Abs 2 Satz 2: Hatte er daneben andere Kinder, wird vermutet, dass er das unbekannte Kind zumindest gleich bedacht hätte wie das am mindesten bedachte Kind: der kleinste Betrag der Zuwendungen an die anderen Kinder. Ohne andere Kinder oder ohne geltende Vermutung nach Satz 1 keine Aussage (`none`). -/
def satz2 (les : Lesart) (l : LageAbs2) : Option Nat :=
  if satz1 les l = ja then kleinste l.zuwendungenAndere else none

/-- § 775 Abs 2 Satz 3: Gilt die Verfügung als widerrufen? Nur wenn das unbekannte Kind das einzige war (keine anderen Kinder): `ja`, außer er hätte sie auch in Kenntnis errichtet (dann `nein`; offen, wenn das offen ist). Sonst keine Aussage (`offen`). -/
def satz3 (l : LageAbs2) : Wertung :=
  if l.unbekannt && l.zuwendungenAndere.isEmpty then nicht l.auchInKenntnis else offen

/-- **Befund (Spannung Ergänzung):** Bei unbekanntem Kind gehen die Lesarten für Satz 1 genau auseinander, wenn der Verstorbene die Verfügung auch in Kenntnis errichtet hätte oder das offen ist. -/
theorem satz1_lesarten_weichen_ab (z : List Nat) (w : Wertung) :
    satz1 .wortlaut ⟨true, z, w⟩ ≠ satz1 .rechtsprechung ⟨true, z, w⟩ ↔ (w = ja ∨ w = offen) := by
  cases w <;> simp [satz1, nicht]

/-- **Befund (§ 775 Abs 2 Satz 2):** Der Mindestbetrag ist der kleinste Betrag der anderen Kinder. -/
theorem satz2_kleinste :
    satz2 .wortlaut ⟨true, [300, 100, 200], nein⟩ = some 100 ∧ satz2 .wortlaut ⟨true, [], nein⟩ = none ∧
    satz2 .wortlaut ⟨false, [300], nein⟩ = none ∧ satz2 .rechtsprechung ⟨true, [300, 100], ja⟩ = none := by
  decide

/-- Hilfssatz: Der kleinste Betrag ist höchstens jedes Element. -/
theorem kleinste_le (xs : List Nat) (x : Nat) (h : x ∈ xs) : ∃ m, kleinste xs = some m ∧ m ≤ x := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
    unfold kleinste
    rcases List.mem_cons.mp h with rfl | hm
    · cases hk : kleinste ys with
      | none => exact ⟨x, rfl, Nat.le_refl _⟩
      | some m => exact ⟨min x m, rfl, Nat.min_le_left _ _⟩
    · obtain ⟨m, hm1, hm2⟩ := ih hm
      rw [hm1]
      exact ⟨min y m, rfl, Nat.le_trans (Nat.min_le_right _ _) hm2⟩

/-- **Befund (§ 775 Abs 2 Satz 2):** Der Mindestbetrag, den das unbekannte Kind nach Satz 2 zumindest erhält (so viel wie das am mindesten bedachte Kind), ist höchstens so groß wie jeder der Beträge der anderen Kinder. Satz 2 setzt nur diese Untergrenze, keine Obergrenze. -/
theorem satz2_kleinste_le_jede (l : LageAbs2) (m : Nat) (h : satz2 .wortlaut l = some m) (x : Nat)
    (hx : x ∈ l.zuwendungenAndere) (hu : l.unbekannt = true) : m ≤ x := by
  unfold satz2 at h
  have h1 : satz1 .wortlaut l = ja := by
    unfold satz1
    simp [hu]
  simp only [h1, ↓reduceIte] at h
  obtain ⟨m', hm', hle⟩ := kleinste_le _ x hx
  rw [hm'] at h
  injection h with h
  omega

/-- **Befund (§ 775 Abs 2 Satz 3):** War das unbekannte Kind das einzige, gilt die Verfügung als widerrufen, außer der Verstorbene hätte sie auch in Kenntnis errichtet; mit anderen Kindern oder ohne unbekanntes Kind keine Aussage. -/
theorem satz3_tabelle :
    satz3 ⟨true, [], nein⟩ = ja ∧ satz3 ⟨true, [], ja⟩ = nein ∧ satz3 ⟨true, [], offen⟩ = offen ∧
    satz3 ⟨true, [100], nein⟩ = offen ∧ satz3 ⟨false, [], nein⟩ = offen := by
  decide

/-- **Beispiele (§ 775, jeder Ausgang):** Setzung auf den Pflichtteil vermutet `ja`, keine Aussage `offen`; Satz 1 im Wortlaut `ja`, in der Rechtsprechung `nein`; Satz 2 `some`; Satz 3 widerrufen `ja`, bleibt `nein`. -/
theorem beispiele_775 :
    setzungAufPflichtteilVermutet true nein = ja ∧ setzungAufPflichtteilVermutet true ja = offen ∧
    satz1 .wortlaut ⟨true, [500], ja⟩ = ja ∧ satz1 .rechtsprechung ⟨true, [500], ja⟩ = nein ∧
    satz2 .wortlaut ⟨true, [500, 400], nein⟩ = some 400 ∧
    satz3 ⟨true, [], nein⟩ = ja ∧ satz3 ⟨true, [], ja⟩ = nein := by
  decide

end AustrianLawLean.ABGB.PflichtteilEnterbungVermutung
