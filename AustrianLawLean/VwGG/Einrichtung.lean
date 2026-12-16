import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Einrichtung des Verwaltungsgerichtshofes: Mitglieder, Ausschreibung, Reihung, Disziplinarstimmen (§§ 1 bis 7 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 1 (`NOR40263268`), § 2 (`NOR40228863`), § 3 (`NOR40148114`), § 4 (`NOR40148045`), § 6 (`NOR40148046`), § 7 (`NOR12011192`).

Das Modul erfasst, was an §§ 1 bis 7 VwGG eine Rechenregel hat: den Aufbau nach Planstellen (§ 1 Abs 1), wer eine Planstelle
ausschreibt und wann (§ 1 Abs 2 und 3, Fristen in Monaten mit beidseitigen Grenzfällen), die Dreiervorschläge (§ 1 Abs 4),
die Angelobung (§ 2 Abs 2), die Außerdienststellung und Anrechnung (§ 3), die Reihung der Richter (§ 4) und die
Zweidrittelmehrheit für die Dienstentlassung (§ 7 Abs 2). Die Ernennung selbst und die Anforderungen an die Mitglieder
regelt Art 134 B-VG (im Modell nur im Text genannt); die Organisation der Verwaltungsgerichte steht in
`AustrianLawLean.BVG.VerwaltungsgerichteOrganisation`, die Zuständigkeit des Verwaltungsgerichtshofes in
`AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz` (Art 133 B-VG, vollständig). Die Eingabengebühr steht in
`AustrianLawLean.VwGG.Eingabengebuehr`, die weiteren Paragraphen dieses Abschnitts in `AustrianLawLean.VwGG.Leitung`.

Zitate:
* **§ 1 VwGG:**
  * § 1 Abs 1: „Der Verwaltungsgerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten und der erforderlichen Zahl von sonstigen Mitgliedern (Senatspräsidenten und Räten).“
  * § 1 Abs 2 Satz 1: „Die zu besetzenden Planstellen des Präsidenten und des Vizepräsidenten sind vom Bundeskanzler auszuschreiben, die Planstellen der sonstigen Mitglieder vom Präsidenten.“
  * § 1 Abs 2 Satz 2: „Die Ausschreibung hat möglichst sechs Monate vor, spätestens jedoch drei Monate nach Freiwerden der Planstelle zu erfolgen.“
  * § 1 Abs 2 Satz 3: „Soweit sie vom selben Organ auszuschreiben sind, können mehrere Planstellen gemeinsam ausgeschrieben werden und kann mit der Ausschreibung einer Planstelle die Ausschreibung der durch die Ernennung auf diese Planstelle allenfalls freiwerdenden Planstelle (Folgeposten) verbunden werden.“
  * § 1 Abs 3: „Die Planstelle ist auf der elektronischen Verlautbarungs- und Informationsplattform des Bundes und in den für amtliche Kundmachungen bestimmten Landeszeitungen auszuschreiben; die Ausschreibung kann daneben auch auf andere geeignete Weise verlautbart werden.“
  * § 1 Abs 4: „Für die Planstellen der Mitglieder des Verwaltungsgerichtshofes mit Ausnahme des Präsidenten und des Vizepräsidenten sind von der Vollversammlung Dreiervorschläge zu erstatten und vom Präsidenten dem Bundeskanzler vorzulegen.“
* **§ 2 VwGG:**
  * § 2 Abs 1: „Die Mitglieder des Verwaltungsgerichtshofes sind Berufsrichter/Berufsrichterinnen und in Ausübung ihres richterlichen Amtes unabhängig.“
  * § 2 Abs 2 Satz 1: „Die Mitglieder des Verwaltungsgerichtshofes geloben vor Antritt ihres Amtes die unverbrüchliche Beobachtung der Gesetze der Republik Österreich und die gewissenhafte Erfüllung ihrer Amtspflichten.“
  * § 2 Abs 2 Satz 2: „Der Präsident/Die Präsidentin und der Vizepräsident/die Vizepräsidentin leisten die Angelobung vor dem Bundespräsidenten/der Bundespräsidentin, die sonstigen Mitglieder vor der Vollversammlung.“
  * § 2 Abs 2 Satz 3: „Wenn die Vollversammlung im Fall außergewöhnlicher Verhältnisse nicht innerhalb angemessener Frist zusammentreten kann, leisten die sonstigen Mitglieder die Angelobung vor dem Präsidenten/der Präsidentin.“
* **§ 3 VwGG:**
  * § 3 Abs 1 Satz 1: „Mitglieder des Verwaltungsgerichtshofes, bei denen ein Ausschließungsgrund nach Art. 134 Abs. 5 B-VG eintritt, sind für die Dauer dieser Ausschließung außer Dienst gestellt.“
  * § 3 Abs 1 Satz 2: „Die Zeit der Außerdienststellung bleibt für die Vorrückung in höhere Bezüge und für die Bemessung des Ruhegenusses anrechenbar.“
  * § 3 Abs 2: „Im Übrigen dürfen Mitglieder des Verwaltungsgerichtshofes nur in den für Richter sonst vom Gesetz vorgeschriebenen Fällen und auf Grund eines gerichtlichen Erkenntnisses ihres Amtes entsetzt oder wider ihren Willen an eine andere Stelle oder in den Ruhestand versetzt werden.“
* **§ 4 VwGG:**
  * § 4 Satz 1: „Die Richter des Verwaltungsgerichtshofes sind wie folgt zu reihen:“
  * § 4 Z 1: „der Präsident,“
  * § 4 Z 2: „der Vizepräsident,“
  * § 4 Z 3: „die Senatspräsidenten entsprechend dem Zeitpunkt ihrer Ernennung,“
  * § 4 Z 4: „die Räte entsprechend dem Zeitpunkt ihrer Ernennung.“
  * § 4 Schlussteil: „Insoweit sich nicht schon hieraus eine bestimmte Reihung ergibt, sind für deren Beurteilung nacheinander folgende Umstände maßgebend:“
  * § 4 Z 1: „für die Senatspräsidenten die Reihung als Rat,“
  * § 4 Z 2: „das Lebensalter.“
* **§ 6 VwGG:**
  * § 6: „Die Mitglieder des Verwaltungsgerichtshofes tragen bei den Verhandlungen und bei den Erkenntnis- und Beschlussverkündungen das für die entsprechenden Mitglieder des Obersten Gerichtshofes festgesetzte Amtskleid mit dem Unterschied, dass statt der violetten die purpurrote Farbe zu verwenden ist.“
* **§ 7 VwGG:**
  * § 7 Abs 1: „Die Vorschriften über das Dienstverhältnis der Richter des Obersten Gerichtshofes gelten, soweit nicht anderes bestimmt ist, auch für das Dienstverhältnis der Mitglieder des Verwaltungsgerichtshofes.“
  * § 7 Abs 2 Satz 1: „Für die Disziplinarbehandlung von Mitgliedern des Verwaltungsgerichtshofes und für deren unfreiwillige Versetzung in den Ruhestand gelten entsprechend die für Richter sonst geltenden Vorschriften.“
  * § 7 Abs 2 Satz 2: „Disziplinargericht ist die Vollversammlung des Gerichtshofes.“
  * § 7 Abs 2 Satz 3: „Der Generalprokurator hat dieselben Aufgaben wie im Disziplinarverfahren gegen Richter des Obersten Gerichtshofes.“
  * § 7 Abs 2 Satz 4: „Die Disziplinarstrafe der Dienstentlassung darf nur verhängt werden, wenn wenigstens zwei Drittel der Mitglieder des Disziplinargerichtes dafür stimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 1, 2, 3, 4, 6 und 7
VwGG ohne Treffer. Das heißt nur, dass unter der Norm „VwGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht
abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des
Verwaltungsgerichtshofes wurde **nicht abgefragt**. Ob sie vom Wortlaut abweicht, ist offen.

## Befunde

* **Die Planstelle von Präsident und Vizepräsident schreibt der Bundeskanzler aus, jede andere der Präsident
  (`ausschreibendesOrgan`):** § 1 Abs 2 Satz 1; die Dreiervorschläge der Vollversammlung gibt es nur für die sonstigen
  Planstellen (`dreiervorschlagErforderlich`); für Präsident und Vizepräsident regelt § 1 Abs 4 nichts (`none`, nicht `false`).
* **Zwei Zeitpunkte, ein Soll und ein Muss (`ausschreibungszeit`):** Sechs Monate vor dem Freiwerden ist das Ziel („möglichst“),
  drei Monate danach die Grenze („spätestens“); dazwischen liegt der Zeitraum, in dem die Ausschreibung rechtzeitig, aber nicht
  zeitgerecht im Sinn des Ziels ist. Beide Grenztage stehen in `ausschreibungszeit_grenzen`.
* **Die Angelobung der sonstigen Mitglieder hängt an einer Wertung (`angelobungsstelle`):** Ob die Vollversammlung „im Fall
  außergewöhnlicher Verhältnisse nicht innerhalb angemessener Frist zusammentreten kann“, bleibt offen, solange sie nicht
  entschieden ist; Präsident und Vizepräsident leisten die Angelobung stets vor dem Bundespräsidenten
  (`angelobung_praesident_unabhaengig`).
* **Die Reihung ist eine Ordnung mit drei Schlüsseln (`reihung`):** Funktion, Zeitpunkt der Ernennung, bei Senatspräsidenten die
  Reihung als Rat, zuletzt das Lebensalter; der Präsident steht vor allen anderen (`praesident_vor_allen`) und jeder
  Senatspräsident vor jedem Rat (`senatspraesident_vor_rat`).
* **Die Zeit der Außerdienststellung zählt (`anrechenbareTage`):** für die Vorrückung und den Ruhegenuss; sie verkürzt die
  anrechenbare Zeit nie (`anrechenbar_mindestens_dienstzeit`).
* **Die Dienstentlassung braucht zwei Drittel aller Mitglieder des Disziplinargerichtes (`dienstentlassungStimmenErfuellt`),
  nicht der Anwesenden:** Beim Wortlaut „wenigstens zwei Drittel der Mitglieder des Disziplinargerichtes“ ist die Bezugsgröße die
  Zahl der Mitglieder (Lesart, siehe unten); sie ist ein Parameter.
* **Nicht-Leerheit:** `ausschreibungszeit_grenzen`, `reihung_beispiele` und `dienstentlassung_grenzen` rechnen alle Ausgänge.

**Annahmen:**

* Für die Aufbauregel des Abs 1 zählt das Modell Planstellen, nicht besetzte Stellen, weil Stellen unbesetzt sein können (§ 8
  Satz 3). Die „erforderliche Zahl“ der sonstigen Mitglieder ist eine Wertung, die der Aufrufer liefert.
* **Lesart zu § 1 Abs 2 Satz 2:** „möglichst sechs Monate vor“ heißt: Der Tag der Ausschreibung liegt nicht nach dem Tag, der sechs Monate
  **vor** dem Freiwerden liegt (`monateVor`, rückwärts gerechnet; fehlt der Tag im Zielmonat, gilt der letzte Tag dieses Monats). Beim
  Freiwerden am 28. 2. 2027 ist das der 28. 8. 2026; eine Ausschreibung am 29. bis 31. 8. 2026 verfehlt das Ziel (`ausschreibungszeit_monatsende`).
  Vorwärts gerechnet (Ausschreibung plus sechs Monate) käme sonst durch die Klemmregel der 28. 2. heraus und das Ziel würde zu Unrecht als
  erreicht gelten. Spätestens drei Monate nach dem Freiwerden heißt: nicht nach dem um drei Monate verschobenen Tag des Freiwerdens
  (`Datum.plusMonate`, mit Klemmregel; der gleichnamige Tag ist der letzte Tag).
* **Lesart zu § 7 Abs 2 Satz 4:** Die Bezugsgröße der zwei Drittel ist die Zahl aller Mitglieder des Disziplinargerichtes
  (der Vollversammlung), nicht der bei der Abstimmung Anwesenden.
* Zur Reihung nach § 4: Ein Rat hat nur seinen Ernennungszeitpunkt als Rat; bei Senatspräsidenten tritt als zweiter Schlüssel der
  Zeitpunkt der Ernennung zum Rat hinzu („Reihung als Rat“). Sind alle Schlüssel gleich, bestimmt der Text nichts weiter: Ergebnis
  `gleich`.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 16. Dezember 2026): 91 Mutanten, 88 gültig, 88 getötet, 0 überlebt, 3 ungültig (Fehler in der Definition). Zwei
Überlebende in `monateVor` (Jahreswechsel mit Teiler 13 und 11) deckte ein erster Lauf auf; sie sind durch die Beispiele zum Jänner, Juni
und Juli in `ausschreibungszeit_monatsende` getötet.

## Nicht modelliert

* @nicht-modelliert p1/abs2/satz3: Ermächtigung („können“) zur gemeinsamen Ausschreibung und zur Verbindung mit dem Folgeposten, ohne Tatbestand, den das Modell prüfen könnte.
* @nicht-modelliert p2/abs1: Statusbestimmung (Berufsrichter, Unabhängigkeit) ohne Zahl, Frist oder Ausnahme; das Modell hätte keine Eingabe, an der sie sich zeigt.
* @nicht-modelliert p2/abs2/satz1: Inhalt der Gelöbnisformel; das Modell prüft nur, vor wem sie geleistet wird (`angelobungsstelle`).
* @nicht-modelliert p3/abs1/satz1: Der Eintritt eines Ausschließungsgrundes nach Art 134 Abs 5 B-VG ist die Eingabe `ausserDienst`; die Gründe selbst stehen in Art 134 B-VG, das nicht Teil dieses Pakets ist.
* @nicht-modelliert p6/t1: Vorschrift über das Amtskleid (Farbe des Talars) ohne Rechenregel.
* @nicht-modelliert p7/abs1: Verweisung auf die Vorschriften über das Dienstverhältnis der Richter des Obersten Gerichtshofes; deren Inhalt steht nicht hier.
* @nicht-modelliert p7/abs2/satz1: Verweisung auf die für Richter sonst geltenden Vorschriften über Disziplinarbehandlung und unfreiwillige Versetzung in den Ruhestand.
* @nicht-modelliert p7/abs2/satz2: Bestimmung des Disziplinargerichts (Vollversammlung); die Zusammensetzung und Beschlussfähigkeit der Vollversammlung steht in `AustrianLawLean.VwGG.Leitung`.
* @nicht-modelliert p7/abs2/satz3: Aufgaben des Generalprokurators durch Verweisung auf das Verfahren gegen Richter des Obersten Gerichtshofes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4, 6, 7 VwGG (Aufbau, Ausschreibung und Dreiervorschläge, Angelobung, Außerdienststellung, Reihung, Zweidrittelmehrheit für die Dienstentlassung) | `ausschreibungszeit_grenzen`, `angelobung_praesident_unabhaengig`, `praesident_vor_allen`, `senatspraesident_vor_rat`, `dienstentlassung_grenzen`

namespace AustrianLawLean.VwGG.Einrichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mitglieder und Aufbau (§ 1 Abs 1) -/

/-- Die Funktion eines Mitglieds des Verwaltungsgerichtshofes (§ 1 Abs 1, § 4): Präsident, Vizepräsident, Senatspräsident
oder Rat. -/
inductive Funktion where
  /-- Der Präsident. -/
  | praesident
  /-- Der Vizepräsident. -/
  | vizepraesident
  /-- Ein Senatspräsident. -/
  | senatspraesident
  /-- Ein Rat. -/
  | rat
  deriving DecidableEq, Repr

/-- Sonstige Mitglieder sind die Senatspräsidenten und Räte (§ 1 Abs 1 neben Präsident und Vizepräsident). -/
def Funktion.sonstig : Funktion → Bool
  | .senatspraesident => true
  | .rat => true
  | _ => false

/-- **§ 1 Abs 1:** Der Gerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten und der erforderlichen Zahl von
sonstigen Mitgliedern. Das Modell zählt Planstellen (Stellen können unbesetzt sein, § 8 Satz 3); sind es nicht genau eine
Planstelle des Präsidenten und eine des Vizepräsidenten, entspricht der Aufbau nicht dem Absatz (`nein`, auch bei offener Zahl
der sonstigen); sonst entscheidet die Wertung, ob die Zahl der sonstigen Planstellen die „erforderliche“ ist.
@key p1/abs1 -/
def aufbauNachAbs1 (planstellenPraesident planstellenVizepraesident : Nat) (sonstigeZahlErforderlich : Wertung) : Wertung :=
  if planstellenPraesident = 1 ∧ planstellenVizepraesident = 1 then sonstigeZahlErforderlich else .nein

/-! ## Ausschreibung und Vorschlag (§ 1 Abs 2 bis 4) -/

/-- Das Organ, das eine Planstelle ausschreibt (§ 1 Abs 2 Satz 1). -/
inductive Organ where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Der Präsident des Verwaltungsgerichtshofes. -/
  | praesident
  deriving DecidableEq, Repr

/-- Die Art der Planstelle (§ 1 Abs 2 Satz 1). -/
inductive Planstelle where
  /-- Planstelle des Präsidenten. -/
  | praesident
  /-- Planstelle des Vizepräsidenten. -/
  | vizepraesident
  /-- Planstelle eines sonstigen Mitglieds (Senatspräsident oder Rat). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 1 Abs 2 Satz 1:** Die Planstellen des Präsidenten und des Vizepräsidenten schreibt der Bundeskanzler aus, die der
sonstigen Mitglieder der Präsident.
@key p1/abs2/satz1 -/
def ausschreibendesOrgan : Planstelle → Organ
  | .praesident => .bundeskanzler
  | .vizepraesident => .bundeskanzler
  | .sonstiges => .praesident

/-- Der Zeitpunkt einer Ausschreibung im Verhältnis zum Freiwerden der Planstelle (§ 1 Abs 2 Satz 2). -/
inductive Ausschreibungszeit where
  /-- Mindestens sechs Monate vor dem Freiwerden („möglichst“): das Ziel ist erreicht. -/
  | sollfristEingehalten
  /-- Weniger als sechs Monate vor dem Freiwerden, aber spätestens drei Monate danach: rechtzeitig, das Ziel ist verfehlt. -/
  | nurSpaetestensEingehalten
  /-- Später als drei Monate nach dem Freiwerden: die Grenze ist überschritten. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- Das Datum `n` Monate **vor** `d` (höchstens 12 Monate), mit Klemmregel: fehlt der Tag im Zielmonat, der letzte Tag dieses Monats. -/
def monateVor (d : Datum) (n : Nat) : Datum :=
  let gm := d.monat - 1 + 12 - n
  let j := d.jahr + gm / 12 - 1
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- **§ 1 Abs 2 Satz 2:** Die Ausschreibung hat möglichst sechs Monate vor, spätestens jedoch drei Monate nach Freiwerden der
Planstelle zu erfolgen. Lesart: siehe „Annahmen“ (sechs Monate rückwärts mit `monateVor`, drei Monate vorwärts mit `Datum.plusMonate`).
@key p1/abs2/satz2 -/
def ausschreibungszeit (freiwerden ausschreibung : Datum) : Ausschreibungszeit :=
  if Datum.le ausschreibung (monateVor freiwerden 6) then .sollfristEingehalten
  else if Datum.le ausschreibung (freiwerden.plusMonate 3) then .nurSpaetestensEingehalten
  else .verspaetet

/-- **§ 1 Abs 3:** Die Planstelle ist auf der elektronischen Verlautbarungs- und Informationsplattform des Bundes und in den
für amtliche Kundmachungen bestimmten Landeszeitungen auszuschreiben; jede andere Verlautbarung kommt „daneben“ hinzu und
ersetzt keine der beiden genannten. Das Modell prüft nur die beiden vorgeschriebenen Orte.
@key p1/abs3 -/
def ausschreibungVerlautbart (plattformDesBundes landeszeitungen : Bool) : Bool := plattformDesBundes && landeszeitungen

/-- **§ 1 Abs 4:** Für die Planstellen der Mitglieder mit Ausnahme von Präsident und Vizepräsident sind von der
Vollversammlung Dreiervorschläge zu erstatten und vom Präsidenten dem Bundeskanzler vorzulegen. Für Präsident und
Vizepräsident sagt der Absatz nichts: `none` (nicht `some false`).
@key p1/abs4 -/
def dreiervorschlagErforderlich : Planstelle → Option Bool
  | .sonstiges => some true
  | .praesident => none
  | .vizepraesident => none

/-! ## Angelobung (§ 2 Abs 2) -/

/-- Vor wem die Angelobung geleistet wird (§ 2 Abs 2 Satz 2 und 3). -/
inductive Angelobungsstelle where
  /-- Vor dem Bundespräsidenten. -/
  | bundespraesident
  /-- Vor der Vollversammlung. -/
  | vollversammlung
  /-- Vor dem Präsidenten (bei außergewöhnlichen Verhältnissen). -/
  | praesident
  deriving DecidableEq, Repr

/-- Der Ausgang der Frage, vor wem angelobt wird: eine Stelle oder offen. -/
inductive AngelobungAusgang where
  /-- Die Angelobung erfolgt vor dieser Stelle. -/
  | vor (s : Angelobungsstelle)
  /-- Es hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 2 Abs 2 Satz 2 und 3:** Präsident und Vizepräsident leisten die Angelobung vor dem Bundespräsidenten, die sonstigen
Mitglieder vor der Vollversammlung. Kann die Vollversammlung im Fall außergewöhnlicher Verhältnisse nicht innerhalb
angemessener Frist zusammentreten (`aussergewoehnlich`, Wertung), leisten die sonstigen Mitglieder sie vor dem Präsidenten.
Ist die Wertung offen, ist es auch die Stelle.
@key p2/abs2/satz2
@key p2/abs2/satz3 -/
def angelobungsstelle (f : Funktion) (aussergewoehnlich : Wertung) : AngelobungAusgang :=
  match f with
  | .praesident => .vor .bundespraesident
  | .vizepraesident => .vor .bundespraesident
  | _ =>
    match aussergewoehnlich with
    | .ja => .vor .praesident
    | .nein => .vor .vollversammlung
    | .offen => .offen

/-! ## Außerdienststellung und Amtsenthebung (§ 3) -/

/-- **§ 3 Abs 1 Satz 1:** Ein Mitglied, bei dem ein Ausschließungsgrund nach Art 134 Abs 5 B-VG eintritt, ist für die Dauer
der Ausschließung außer Dienst gestellt: am Tag `tag` ist es außer Dienst, wenn die Ausschließung `von` bis `bis` (beide Tage
einschließlich) dauert und `tag` darin liegt.
@key p3/abs1/satz1 -/
def ausserDienst (von bis tag : Datum) : Bool := Datum.le von tag && Datum.le tag bis

/-- **§ 3 Abs 1 Satz 2:** Die Zeit der Außerdienststellung bleibt für die Vorrückung in höhere Bezüge und für die Bemessung des
Ruhegenusses anrechenbar: Die anrechenbaren Tage sind die Dienstzeit zuzüglich der Zeit der Außerdienststellung.
@key p3/abs1/satz2 -/
def anrechenbareTage (dienstTage ausserDienstTage : Nat) : Nat := dienstTage + ausserDienstTage

/-- **§ 3 Abs 2:** Mitglieder dürfen nur in den für Richter sonst vom Gesetz vorgeschriebenen Fällen und auf Grund eines
gerichtlichen Erkenntnisses ihres Amtes entsetzt oder wider ihren Willen versetzt werden. Ergebnis: ob diese beiden notwendigen
Voraussetzungen vorliegen (ob die Maßnahme damit schon zulässig ist, bestimmen die Vorschriften für Richter).
@key p3/abs2 -/
def enthebungNichtGesperrt (gesetzlicherFall gerichtlichesErkenntnis : Bool) : Bool :=
  gesetzlicherFall && gerichtlichesErkenntnis

/-! ## Reihung (§ 4) -/

/-- Die Rangstufe einer Funktion: Präsident 0, Vizepräsident 1, Senatspräsident 2, Rat 3 (§ 4 Z 1 bis 4). -/
def Funktion.stufe : Funktion → Nat
  | .praesident => 0
  | .vizepraesident => 1
  | .senatspraesident => 2
  | .rat => 3

/-- Ein Mitglied mit den Daten, nach denen § 4 reiht. -/
structure Mitglied where
  /-- Funktion. -/
  funktion : Funktion
  /-- Zeitpunkt der Ernennung in die jetzige Funktion. -/
  ernennung : Datum
  /-- Zeitpunkt der Ernennung zum Rat (für Senatspräsidenten die „Reihung als Rat“; bei einem Rat gleich `ernennung`). -/
  ernennungAlsRat : Datum
  /-- Geburtstag (Lebensalter: wer früher geboren ist, ist älter). -/
  geburt : Datum
  deriving DecidableEq, Repr

/-- Vergleich zweier Tage: `lt`, wenn `a` früher liegt. -/
def vergleichDatum (a b : Datum) : Ordering :=
  if Datum.lt a b then .lt else if Datum.lt b a then .gt else .eq

/-- **§ 4:** Die Richter sind zu reihen: Präsident, Vizepräsident, Senatspräsidenten und Räte je nach Zeitpunkt ihrer
Ernennung; ergibt sich daraus keine Reihung, entscheiden nacheinander bei Senatspräsidenten die Reihung als Rat, dann das
Lebensalter. `lt` heißt: `a` ist vor `b` gereiht. Präsident und Vizepräsident gibt es je einmal: bei gleicher Funktion `eq`.
@key p4/t1/satz1
@key p4/z1
@key p4/z2
@key p4/z3
@key p4/z4
@key p4/s1 -/
def reihung (a b : Mitglied) : Ordering :=
  match compare a.funktion.stufe b.funktion.stufe with
  | .eq =>
    match a.funktion with
    | .praesident => .eq
    | .vizepraesident => .eq
    | .senatspraesident =>
      (vergleichDatum a.ernennung b.ernennung).then
        ((vergleichDatum a.ernennungAlsRat b.ernennungAlsRat).then (vergleichDatum a.geburt b.geburt))
    | .rat => (vergleichDatum a.ernennung b.ernennung).then (vergleichDatum a.geburt b.geburt)
  | o => o

/-! ## Disziplinarstimmen (§ 7 Abs 2 Satz 4) -/

/-- **§ 7 Abs 2 Satz 4:** Die Disziplinarstrafe der Dienstentlassung darf nur verhängt werden, wenn wenigstens zwei Drittel der
Mitglieder des Disziplinargerichtes dafür stimmen. Ergebnis: ob das Stimmenerfordernis erfüllt ist (`dafuer` von `mitglieder`,
Lesart: Bezugsgröße sind alle Mitglieder); die übrigen Voraussetzungen der Dienstentlassung stehen in den Vorschriften für
Richter (§ 7 Abs 2 Satz 1).
@key p7/abs2/satz4 -/
def dienstentlassungStimmenErfuellt (mitglieder dafuer : Nat) : Bool := decide (2 * mitglieder ≤ 3 * dafuer)

/-! ## Beispiele und Sätze -/

/-- Monatsende: Beim Freiwerden am 28. 2. 2027 ist der 28. 8. 2026 der letzte Tag des Ziels, der 29. bis 31. 8. 2026 verfehlt es; beim
Freiwerden am 31. 8. 2026 ist der 28. 2. 2026 (Klemmregel rückwärts) der letzte Tag; dazu der Jahreswechsel (Freiwerden im Jänner, Juni, Juli). -/
theorem ausschreibungszeit_monatsende :
    ausschreibungszeit ⟨2027, 2, 28⟩ ⟨2026, 8, 28⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2027, 2, 28⟩ ⟨2026, 8, 29⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2027, 2, 28⟩ ⟨2026, 8, 31⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 8, 31⟩ ⟨2026, 2, 28⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 8, 31⟩ ⟨2026, 3, 1⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 3, 15⟩ ⟨2025, 9, 15⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 3, 15⟩ ⟨2025, 9, 16⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 7, 15⟩ ⟨2026, 1, 15⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 7, 15⟩ ⟨2026, 1, 16⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 6, 15⟩ ⟨2025, 12, 15⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 6, 15⟩ ⟨2025, 12, 16⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 1, 15⟩ ⟨2025, 7, 15⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 1, 15⟩ ⟨2025, 7, 16⟩ = .nurSpaetestensEingehalten := by
  decide +kernel

/-- Nicht-Leerheit und Grenzfälle der Ausschreibungszeit (Freiwerden am 15. 12. 2026): am Tag genau sechs Monate vorher ist das
Ziel erreicht, einen Tag später nicht mehr; am Tag genau drei Monate nachher ist die Grenze noch eingehalten, einen Tag später
überschritten. -/
theorem ausschreibungszeit_grenzen :
    ausschreibungszeit ⟨2026, 12, 15⟩ ⟨2026, 6, 15⟩ = .sollfristEingehalten ∧
    ausschreibungszeit ⟨2026, 12, 15⟩ ⟨2026, 6, 16⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 12, 15⟩ ⟨2027, 3, 15⟩ = .nurSpaetestensEingehalten ∧
    ausschreibungszeit ⟨2026, 12, 15⟩ ⟨2027, 3, 16⟩ = .verspaetet ∧
    ausschreibungszeit ⟨2026, 12, 15⟩ ⟨2026, 12, 15⟩ = .nurSpaetestensEingehalten := by
  decide +kernel

/-- Ausschreibende Organe: Bundeskanzler für Präsident und Vizepräsident, Präsident für die sonstigen. -/
theorem ausschreibendesOrgan_beispiele :
    ausschreibendesOrgan .praesident = .bundeskanzler ∧ ausschreibendesOrgan .vizepraesident = .bundeskanzler ∧
    ausschreibendesOrgan .sonstiges = .praesident := by
  decide

/-- Dreiervorschläge gibt es nur für die sonstigen Planstellen; für Präsident und Vizepräsident schweigt § 1 Abs 4. -/
theorem dreiervorschlag_beispiele :
    dreiervorschlagErforderlich .sonstiges = some true ∧ dreiervorschlagErforderlich .praesident = none ∧
    dreiervorschlagErforderlich .vizepraesident = none := by
  decide

/-- Beide Orte sind nötig: Fehlt einer, ist die Ausschreibung nicht nach Abs 3 verlautbart. -/
theorem ausschreibungVerlautbart_beispiele :
    ausschreibungVerlautbart true true = true ∧ ausschreibungVerlautbart true false = false ∧
    ausschreibungVerlautbart false true = false ∧ ausschreibungVerlautbart false false = false := by
  decide

/-- Aufbau: Eine Planstelle je für Präsident und Vizepräsident; die Zahl der sonstigen entscheidet die Wertung; fehlt eine der
beiden Planstellen, steht fest, dass der Aufbau nicht entspricht (auch bei offener Zahl). -/
theorem aufbau_beispiele :
    aufbauNachAbs1 1 1 .ja = .ja ∧ aufbauNachAbs1 1 1 .nein = .nein ∧ aufbauNachAbs1 1 1 .offen = .offen ∧
    aufbauNachAbs1 0 1 .offen = .nein ∧ aufbauNachAbs1 1 2 .ja = .nein := by
  decide

/-- Angelobung: Präsident und Vizepräsident immer vor dem Bundespräsidenten, auch bei offener Wertung (feststehend schlägt
offen). -/
theorem angelobung_praesident_unabhaengig (w : Wertung) :
    angelobungsstelle .praesident w = .vor .bundespraesident ∧ angelobungsstelle .vizepraesident w = .vor .bundespraesident := by
  exact ⟨rfl, rfl⟩

/-- Angelobung der sonstigen Mitglieder: alle drei Ausgänge der Wertung. -/
theorem angelobung_sonstige_beispiele :
    angelobungsstelle .rat .nein = .vor .vollversammlung ∧ angelobungsstelle .senatspraesident .ja = .vor .praesident ∧
    angelobungsstelle .rat .offen = .offen := by
  decide

/-- Außerdienststellung: Beginn- und Endtag zählen mit, der Tag davor und danach nicht. -/
theorem ausserDienst_grenzen :
    ausserDienst ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ = true ∧ ausserDienst ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = true ∧
    ausserDienst ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 2, 28⟩ = false ∧ ausserDienst ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = false := by
  decide

/-- Die anrechenbare Zeit ist nie kürzer als die Dienstzeit: Die Außerdienststellung nach § 3 Abs 1 verkürzt sie nicht. -/
theorem anrechenbar_mindestens_dienstzeit (d a : Nat) : d ≤ anrechenbareTage d a := by
  unfold anrechenbareTage
  omega

/-- Die Außerdienststellung zählt ganz: Die anrechenbare Zeit ist die Summe. -/
theorem anrechenbar_beispiel : anrechenbareTage 3650 90 = 3740 := by decide

/-- Amtsenthebung: Nur wenn beide Voraussetzungen vorliegen, ist die Sperre nicht gegeben. -/
theorem enthebung_beispiele :
    enthebungNichtGesperrt true true = true ∧ enthebungNichtGesperrt true false = false ∧
    enthebungNichtGesperrt false true = false := by
  decide

/-- Sonstige Mitglieder sind Senatspräsidenten und Räte, nicht Präsident und Vizepräsident; die Rangstufen zählen von 0 bis 3. -/
theorem funktion_beispiele :
    Funktion.senatspraesident.sonstig = true ∧ Funktion.rat.sonstig = true ∧ Funktion.praesident.sonstig = false ∧
    Funktion.vizepraesident.sonstig = false ∧ Funktion.praesident.stufe = 0 ∧ Funktion.vizepraesident.stufe = 1 ∧
    Funktion.senatspraesident.stufe = 2 ∧ Funktion.rat.stufe = 3 := by
  decide

/-- Der Präsident steht vor allen anderen Mitgliedern. -/
theorem praesident_vor_allen (p m : Mitglied) (hp : p.funktion = .praesident) (hm : m.funktion ≠ .praesident) :
    reihung p m = .lt := by
  unfold reihung
  rcases p with ⟨fp, _, _, _⟩
  rcases m with ⟨fm, _, _, _⟩
  simp only at hp hm
  subst hp
  cases fm <;> first | exact absurd rfl hm | rfl

/-- Jeder Senatspräsident steht vor jedem Rat, gleich wann sie ernannt wurden. -/
theorem senatspraesident_vor_rat (s r : Mitglied) (hs : s.funktion = .senatspraesident) (hr : r.funktion = .rat) :
    reihung s r = .lt := by
  unfold reihung
  rcases s with ⟨fs, _, _, _⟩
  rcases r with ⟨fr, _, _, _⟩
  simp only at hs hr
  subst hs
  subst hr
  rfl

/-- Beispiele zur Reihung: Funktion vor Zeitpunkt, bei gleicher Ernennung zählt bei Senatspräsidenten die Reihung als Rat, dann das
Lebensalter (der früher Geborene steht vorn); bei Räten entscheidet nach der Ernennung das Lebensalter; sind alle Schlüssel
gleich, ist das Ergebnis `eq`. -/
theorem reihung_beispiele :
    let sp1 : Mitglied := ⟨.senatspraesident, ⟨2020, 1, 1⟩, ⟨2010, 1, 1⟩, ⟨1960, 5, 5⟩⟩
    let sp2 : Mitglied := ⟨.senatspraesident, ⟨2020, 1, 1⟩, ⟨2012, 1, 1⟩, ⟨1955, 5, 5⟩⟩
    let sp3 : Mitglied := ⟨.senatspraesident, ⟨2020, 1, 1⟩, ⟨2010, 1, 1⟩, ⟨1958, 5, 5⟩⟩
    let sp4 : Mitglied := ⟨.senatspraesident, ⟨2021, 1, 1⟩, ⟨2000, 1, 1⟩, ⟨1950, 5, 5⟩⟩
    let r1 : Mitglied := ⟨.rat, ⟨2015, 1, 1⟩, ⟨2015, 1, 1⟩, ⟨1970, 1, 1⟩⟩
    let r2 : Mitglied := ⟨.rat, ⟨2015, 1, 1⟩, ⟨2015, 1, 1⟩, ⟨1972, 1, 1⟩⟩
    let r3 : Mitglied := ⟨.rat, ⟨2016, 1, 1⟩, ⟨2016, 1, 1⟩, ⟨1960, 1, 1⟩⟩
    reihung sp1 sp2 = .lt ∧ reihung sp2 sp1 = .gt ∧ reihung sp1 sp3 = .gt ∧ reihung sp3 sp1 = .lt ∧
    reihung sp1 sp4 = .lt ∧ reihung r1 r2 = .lt ∧ reihung r2 r1 = .gt ∧ reihung r2 r3 = .lt ∧ reihung r1 r1 = .eq := by
  decide

/-- Beispiel: Präsident vor Vizepräsident vor Senatspräsident vor Rat. -/
theorem reihung_funktionen :
    let p : Mitglied := ⟨.praesident, ⟨2020, 1, 1⟩, ⟨2000, 1, 1⟩, ⟨1960, 1, 1⟩⟩
    let v : Mitglied := ⟨.vizepraesident, ⟨2010, 1, 1⟩, ⟨2000, 1, 1⟩, ⟨1950, 1, 1⟩⟩
    let s : Mitglied := ⟨.senatspraesident, ⟨2000, 1, 1⟩, ⟨1990, 1, 1⟩, ⟨1940, 1, 1⟩⟩
    let r : Mitglied := ⟨.rat, ⟨1990, 1, 1⟩, ⟨1990, 1, 1⟩, ⟨1930, 1, 1⟩⟩
    reihung p v = .lt ∧ reihung v s = .lt ∧ reihung s r = .lt ∧ reihung r p = .gt := by
  decide

/-- Dienstentlassung: Bei neun Mitgliedern genügen sechs Stimmen (genau zwei Drittel), fünf genügen nicht; bei zehn Mitgliedern
sind sieben nötig (6,67 aufgerundet). -/
theorem dienstentlassung_grenzen :
    dienstentlassungStimmenErfuellt 9 6 = true ∧ dienstentlassungStimmenErfuellt 9 5 = false ∧
    dienstentlassungStimmenErfuellt 10 7 = true ∧ dienstentlassungStimmenErfuellt 10 6 = false := by
  decide

/-- Mit allen Stimmen ist das Erfordernis stets erfüllt; ohne eine Stimme nur, wenn es keine Mitglieder gibt. -/
theorem dienstentlassung_extreme (n : Nat) :
    dienstentlassungStimmenErfuellt n n = true ∧ (dienstentlassungStimmenErfuellt n 0 = true → n = 0) := by
  unfold dienstentlassungStimmenErfuellt
  constructor
  · simp only [decide_eq_true_eq]; omega
  · intro h; simp only [decide_eq_true_eq] at h; omega

/-- Das Stimmenerfordernis ist monoton: Mehr Stimmen dafür machen es nicht schwerer. -/
theorem dienstentlassung_monoton (m d d' : Nat) (h : d ≤ d') (hd : dienstentlassungStimmenErfuellt m d = true) :
    dienstentlassungStimmenErfuellt m d' = true := by
  unfold dienstentlassungStimmenErfuellt at *
  simp only [decide_eq_true_eq] at *
  omega

end AustrianLawLean.VwGG.Einrichtung
