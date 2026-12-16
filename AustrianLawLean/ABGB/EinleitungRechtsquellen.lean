import AustrianLawLean.Grundlagen.Wertung

/-!
# Einleitung des ABGB: Andere Arten der Vorschriften (§§ 10, 11, 12, 13 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`), Einleitung, „Andere Arten der Vorschriften“: § 10 (`NOR12017700`, „Gewohnheiten“), § 11 (`NOR12017701`, „Provinzial-Statuten“), § 12 (`NOR12017702`, „Richterliche Aussprüche“), § 13 (`NOR12017703`, „Privilegien“). Die Geltung der Gesetze (§§ 1 bis 5, 8) steht in `ABGB.EinleitungGeltung`, die Auslegung (§§ 6, 7) in `ABGB.Auslegung`, der Stufenbau in `ABGB.Stufenbau`.

Zitate:
* **§ 10 ABGB:** „Auf Gewohnheiten kann nur in den Fällen, in welchen sich ein Gesetz darauf beruft, Rücksicht genommen werden.“
* **§ 11 ABGB:** „Nur jene Statuten einzelner Provinzen und Landesbezirke haben Gesetzeskraft, welche nach der Kundmachung dieses Gesetzbuches von dem Landesfürsten ausdrücklich bestätigt werden.“
* **§ 12 ABGB:** „Die in einzelnen Fällen ergangenen Verfügungen und die von Richterstühlen in besonderen Rechtsstreitigkeiten gefällten Urtheile haben nie die Kraft eines Gesetzes, sie können auf andere Fälle oder auf andere Personen nicht ausgedehnet werden.“
* **§ 13 ABGB:** „Die einzelnen Personen oder auch ganzen Körpern verliehenen Privilegien und Befreyungen sind, in so fern hierüber die politischen Verordnungen keine besondere Bestimmung enthalten, gleich den übrigen Rechten zu beurtheilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 10 siebzehn (die ersten zehn gelesen, weitere nicht abgefragt), § 11 keiner, § 12 neun (alle gelesen), § 13 einer (gelesen). Gelesen, hier verwendet:
* **OGH RS0008920** (`ECLI:AT:OGH0002:1981:RS0008920`, zu § 10): »Auch nach Auffassung der Befürworter des Gewohnheitsrechtes als Rechtsquelle ist daran festzuhalten, dass eine tatsächliche Übung in der Rechtsgemeinschaft bestehen muss, die auf der Überzeugung beruht, dass die Maxime dieses Verhaltens geltendes Recht darstellt.« **OGH RS0008923** (`ECLI:AT:OGH0002:1983:RS0008923`): »Ein bäuerliches Gewohnheitsrecht kommt bei gegenteiligem Gerichtsgebrauch nicht in Gebrauch.« **OGH RS0008269** (`ECLI:AT:OGH0002:1953:RS0008269`): Es sei allgemeines bäuerliches Gewohnheitsrecht, dass auch außerhalb des Geltungsbereichs des Tiroler und Kärntner Höfegesetzes vom Gericht von Amts wegen zu beachten ist, dass die Schätzung des Hofes bei der Hofübernahme so durchzuführen ist, dass der Übernehmer wohl bestehen könne. **OGH RS0008921** (`ECLI:AT:OGH0002:1976:RS0008921`): »In dem nicht allgemein durch Gesetz geregelten, sondern durch Gewohnheit entstandenen Treuhandrecht gilt das Surrogationsprinzip.« **OGH RS0008922** (`ECLI:AT:OGH0002:1952:RS0008922`): Im Tiroler Höferecht sei die Berücksichtigung von Gewohnheitsrecht ausgeschlossen, »da sich das Gesetz nicht darauf beruft«. **OGH RS0008918** (`ECLI:AT:OGH0002:1989:RS0008918`): »Handelsbrauch und Verkehrssitte sind keine Rechtsquelle, sondern eine ‚faktische Ordnung‘ und daher gem § 10 ABGB nur dann rechtserheblich, wenn sich das Gesetz darauf beruft; sie gelten dann als mittelbarer Gesetzesinhalt.« RS0008919 (abweichende örtliche Gepflogenheiten bei Zuwiderhandlungen gegen die StVO kein Entschuldigungsgrund), RS0008930 (Ehrbegriffe), RS0105503 (Bühnengewohnheitsrecht, Bühnen-Oberschiedsgericht) und RS0102192 (Hinweis) sind nur zitiert.
* **OGH RS0110582** (`ECLI:AT:OGH0002:1998:RS0110582`, zu § 12): »Die Entscheidungen des EuGH binden alle Gerichte der Mitgliedstaaten auch für andere Fälle; sie schaffen objektives Recht.« **OGH RS0109592** (`ECLI:AT:OGH0002:1998:RS0109592`): Urteile des Europäischen Gerichtshofes binden die Gerichte der Mitgliedstaaten auch für andere Fälle und schaffen objektives Recht; »insoweit werde § 12 ABGB eingeschränkt«. **OGH RS0109027** (`ECLI:AT:OGH0002:1997:RS0109027`): »Das Fallrecht erweist sich in Übereinstimmung mit § 12 ABGB als eine gegenüber dem Gesetz deutlich schwächere Rechtsquelle. Es bindet nur, wenn nicht nachgewiesen werden kann, daß eine andere Lösung der Rechtsordnung deutlich besser entspricht.« **OGH RS0109026** (`ECLI:AT:OGH0002:1997:RS0109026`): Für zivilgerichtliche Erkenntnisse bestehe kein Rückwirkungsverbot; Änderungen der Judikatur erfassten auch davor verwirklichte Sachverhalte (siehe `ABGB.EinleitungGeltung`). **OGH RS0007711** (`ECLI:AT:OGH0002:1993:RS0007711`): Dem OGH obliege auch die Wahrung der Rechtseinheit, Rechtssicherheit und Rechtsentwicklung im gesamten Bundesgebiet (nur zitiert). **OGH RS0008915** (`ECLI:AT:OGH0002:1974:RS0008915`): Nach § 8 ABGB stehe die Macht, ein Gesetz auf eine allgemein verbindliche Art zu erklären, nur dem Gesetzgeber zu; eine Spruchpraxis komme dem nicht gleich (nur zitiert). RS0117857 (Unterhaltsverfahren nach einer Entscheidung des Verfassungsgerichtshofs), RS0125913 und RS0037721 betreffen andere Fragen (nur zitiert).
* **OGH RS0008981** (`ECLI:AT:OGH0002:1965:RS0008981`, zu § 13): Der Rechtssatz betrifft einen »besonderen Privatrechtstitel« aus der Zeit vor 1870 an Gewässern (§ 287, § 2 Abs 2 WRG); der Text ist im RIS nur lückenhaft wiedergegeben (nur zitiert, nicht modelliert).

## Spannungen

### Der Wortlaut des § 10 beachtet Gewohnheiten nur, wenn ein Gesetz sich darauf beruft, die Rechtsprechung wendet auch Gewohnheitsrecht ohne Verweis an
**Art:** Ergänzung

**Wortlaut:** § 10 „Auf Gewohnheiten kann nur in den Fällen, in welchen sich ein Gesetz darauf beruft, Rücksicht genommen werden.“ (`NOR12017700`)

**Rechtsprechung:** OGH RS0008269: allgemeines bäuerliches Gewohnheitsrecht werde vom Gericht von Amts wegen beachtet, auch außerhalb des Geltungsbereichs der Höfegesetze; OGH RS0008921: im »nicht allgemein durch Gesetz geregelten, sondern durch Gewohnheit entstandenen Treuhandrecht« gelte das Surrogationsprinzip; OGH RS0008920 und RS0008923 nennen die Voraussetzungen (tatsächliche Übung, Überzeugung der Geltung, kein gegenteiliger Gerichtsgebrauch). Im Einklang mit dem Wortlaut stehen RS0008922 (Tiroler Höferecht: Gewohnheitsrecht ausgeschlossen, weil das Gesetz sich nicht darauf beruft) und RS0008918 (Handelsbrauch und Verkehrssitte nur bei Verweis des Gesetzes rechtserheblich).

**Modell:** `LesartGewohnheit` führt beide: Nach `wortlaut` ist die Gewohnheit beachtlich genau dann, wenn ein Gesetz sich darauf beruft; nach `rechtsprechung` auch dann, wenn der Bereich nicht gesetzlich geregelt ist und tatsächliche Übung und Überzeugung der Geltung vorliegen und kein gegenteiliger Gerichtsgebrauch besteht. Die Lesarten weichen genau dann ab, wenn kein Verweis vorliegt und die Rechtsprechung die Gewohnheit nicht verneint (`lesarten_gewohnheit_weichen_ab_gdw`). Dass ein gesetzlich geregelter Bereich auch bei Übung nicht ergänzt wird, ist aus RS0008922 gelesen (eine Fundstelle, ein Gesetz); ob das verallgemeinert werden kann, ist nicht abgefragt.

### Der Wortlaut des § 12 lässt richterliche Aussprüche nie auf andere Fälle wirken, nach der Rechtsprechung binden Entscheidungen des EuGH alle Gerichte
**Art:** Unionsrecht

**Wortlaut:** § 12 „… haben nie die Kraft eines Gesetzes, sie können auf andere Fälle oder auf andere Personen nicht ausgedehnet werden.“ (`NOR12017702`)

**Rechtsprechung:** OGH RS0110582, RS0109592: Entscheidungen des EuGH bänden alle Gerichte der Mitgliedstaaten auch für andere Fälle und schüfen objektives Recht; »insoweit werde § 12 ABGB eingeschränkt«.

**Modell:** `LesartBindung` führt beide: Nach `wortlaut` bindet keine Entscheidung andere Fälle, nach `rechtsprechung` bindet die des EuGH. Ob und wie weit der Satz auf Entscheidungen anderer Gerichte der Union oder auf Vorabentscheidungen im Einzelnen reicht, ist nicht abgefragt.

### Der Wortlaut des § 12 lässt Urteile nie auf andere Fälle wirken, nach der Rechtsprechung bindet das Fallrecht, wenn nichts deutlich Besseres nachgewiesen ist
**Art:** Höchstgericht

**Wortlaut:** § 12 „… sie können auf andere Fälle oder auf andere Personen nicht ausgedehnet werden.“ (`NOR12017702`)

**Rechtsprechung:** OGH RS0109027: Das Fallrecht sei »in Übereinstimmung mit § 12 ABGB« eine gegenüber dem Gesetz deutlich schwächere Rechtsquelle, es binde aber, wenn nicht nachgewiesen werden kann, dass eine andere Lösung der Rechtsordnung deutlich besser entspricht. Der OGH sieht darin keinen Widerspruch zu § 12; ob der Wortlaut dies trägt (Bindung „auf andere Fälle“), bleibt hier offen.

**Modell:** Dieselbe `LesartBindung`: Nach `rechtsprechung` bindet das Fallrecht nationaler Gerichte (`nationalesGericht`) genau dann, wenn nicht nachgewiesen ist, dass eine andere Lösung deutlich besser entspricht (Eingabe deutlichBesser, eine Wertung). Die Bindung ist die faktische des Fallrechts, nicht Gesetzeskraft.

**Wortlautfragen ohne Rechtssatz zur selben Frage** (nicht als Spannung geführt):
* § 10 sagt nicht, was eine „Gewohnheit“ ist; RS0008920 verlangt tatsächliche Übung und Überzeugung der Geltung. Das Modell nimmt beide als Eingabe (Wertungen).
* § 10 sagt nicht, wer die Gewohnheit beweist oder ob sie von Amts wegen zu beachten ist; RS0008269 bejaht die Beachtung von Amts wegen für ein bäuerliches Gewohnheitsrecht, das Modell trifft dazu keine Aussage.
* § 11 knüpft die Gesetzeskraft an die Bestätigung „von dem Landesfürsten“; was das heute bedeutet, steht im Wortlaut nicht und ist nicht abgefragt (kein Rechtssatz).
* § 13 sagt, Privilegien seien „gleich den übrigen Rechten zu beurtheilen“, soweit „die politischen Verordnungen“ nichts Besonderes enthalten; welche Verordnungen das heute sind, sagt der Wortlaut nicht.

## Befunde

* **§ 10 (`gewohnheit_verweis_genuegt`, `gewohnheit_ohne_verweis_wortlaut_nein`, `gegenteiliger_gerichtsgebrauch_nein`, `ohne_uebung_nein`, `geregelter_bereich_nein`, `lesarten_gewohnheit_weichen_ab_gdw`, `gewohnheit_beispiele`):** Nach dem Wortlaut zählt eine Gewohnheit nur bei Verweis des Gesetzes; nach der Rechtsprechung auch ohne Verweis in einem nicht gesetzlich geregelten Bereich, wenn tatsächliche Übung und Überzeugung der Geltung vorliegen und kein gegenteiliger Gerichtsgebrauch besteht.
* **§ 12 (`wortlaut_bindet_nie`, `euGH_bindet`, `fallrecht_bindet_gdw_nicht_besser`, `lesarten_bindung_weichen_ab_gdw`, `bindung_beispiele`):** Nach dem Wortlaut bindet keine richterliche Entscheidung andere Fälle; nach der Rechtsprechung die des EuGH, und das Fallrecht, wenn nichts deutlich Besseres nachgewiesen ist.
* **Nicht-Leerheit:** `gewohnheit_beispiele` und `bindung_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Angaben sind Tatsachen als Eingabe (Verweis des Gesetzes, ob der Bereich gesetzlich geregelt ist, ob tatsächliche Übung und Überzeugung der Geltung vorliegen, ob ein gegenteiliger Gerichtsgebrauch besteht, die Art der Entscheidung). (2) Die Wertungen zu Übung und Überzeugung sowie zum deutlich besseren Lösungsvorschlag werden nicht entschieden, sondern als Eingabe geführt. (3) Die Bedeutung von „bindet“ in `fallrecht_bindet_gdw_nicht_besser` ist die faktische Bindung nach RS0109027, nicht Gesetzeskraft.

## Nicht modelliert

* § 10: Handelsbrauch und Verkehrssitte als mittelbarer Gesetzesinhalt (RS0008918, nur zitiert); die Beweislast; Gewohnheiten in Spezialgesetzen (RS0105503); die strafrechtlichen Fragen (RS0008919, RS0102192).
* § 11: nur zitiert, keine Rechtsprechung; die Norm ist historisch (Provinzial-Statuten); eine Rechtsfolge wird nicht gerechnet.
* § 12: der Stufenbau (`ABGB.Stufenbau`), das Verhältnis zur Rückwirkung von Judikaturänderungen (RS0109026, siehe `ABGB.EinleitungGeltung`), die Aufgabe des OGH (RS0007711), die authentische Auslegung (RS0008915, § 8).
* § 13: nur zitiert; die Rechtsprechung (RS0008981) betrifft einen besonderen Privatrechtstitel an Gewässern; eine Rechtsfolge wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10–13 ABGB, OGH RS0008920, RS0008923, RS0110582, RS0109027 | `gewohnheit_verweis_genuegt`, `gegenteiliger_gerichtsgebrauch_nein`, `geregelter_bereich_nein`, `lesarten_gewohnheit_weichen_ab_gdw`, `wortlaut_bindet_nie`, `euGH_bindet`, `fallrecht_bindet_gdw_nicht_besser`, `lesarten_bindung_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.EinleitungRechtsquellen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gewohnheiten (§ 10) -/

/-- Tatsachen zu einer Gewohnheit. Keine Voreinstellungen. -/
structure Gewohnheit where
  /-- Ein Gesetz beruft sich ausdrücklich auf die Gewohnheit. -/
  verweis : Bool
  /-- Der Bereich ist durch Gesetz geregelt (RS0008922). -/
  bereichGeregelt : Bool
  /-- Es besteht eine tatsächliche Übung in der Rechtsgemeinschaft (RS0008920). -/
  uebung : Wertung
  /-- Die Übung beruht auf der Überzeugung, dass die Maxime geltendes Recht darstellt (RS0008920). -/
  rechtsueberzeugung : Wertung
  /-- Es besteht ein gegenteiliger Gerichtsgebrauch (RS0008923). -/
  gegenteiligerGerichtsgebrauch : Bool
  deriving DecidableEq, Repr

/-- Lesarten zu § 10 (Spannung im Dateikopf). -/
inductive LesartGewohnheit where
  /-- Die Gewohnheit zählt nur, wenn ein Gesetz sich darauf beruft. -/
  | wortlaut
  /-- Auch ohne Verweis zählt Gewohnheitsrecht im nicht gesetzlich geregelten Bereich (RS0008269, RS0008921). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist auf die Gewohnheit Rücksicht zu nehmen? -/
def beachtlich (l : LesartGewohnheit) (g : Gewohnheit) : Wertung :=
  match l with
  | .wortlaut => ofBool g.verweis
  | .rechtsprechung =>
    if g.verweis then ja
    else if g.bereichGeregelt then nein
    else und (und g.uebung g.rechtsueberzeugung) (ofBool (!g.gegenteiligerGerichtsgebrauch))

/-- Hilfssatz: Mit `nein` links ist die Und-Verknüpfung `nein`. -/
theorem und_nein_links (b : Wertung) : und nein b = nein := by cases b <;> rfl

/-- Hilfssatz: Mit `nein` rechts ist die Und-Verknüpfung `nein`. -/
theorem und_nein_rechts (a : Wertung) : und a nein = nein := by cases a <;> rfl

/-- **Befund (§ 10):** Beruft sich ein Gesetz auf die Gewohnheit, ist sie in beiden Lesarten zu beachten. -/
theorem gewohnheit_verweis_genuegt (g : Gewohnheit) (h : g.verweis = true) :
    beachtlich .wortlaut g = ja ∧ beachtlich .rechtsprechung g = ja := by
  simp [beachtlich, h, ofBool]

/-- **Befund (§ 10, Wortlaut):** Ohne Verweis ist die Gewohnheit nach dem Wortlaut nicht zu beachten. -/
theorem gewohnheit_ohne_verweis_wortlaut_nein (g : Gewohnheit) (h : g.verweis = false) :
    beachtlich .wortlaut g = nein := by
  simp [beachtlich, h, ofBool]

/-- **Befund (§ 10, RS0008923):** Bei gegenteiligem Gerichtsgebrauch ist ein Gewohnheitsrecht ohne Verweis nicht zu beachten. -/
theorem gegenteiliger_gerichtsgebrauch_nein (g : Gewohnheit) (h1 : g.verweis = false) (h2 : g.gegenteiligerGerichtsgebrauch = true) :
    beachtlich .rechtsprechung g = nein := by
  simp [beachtlich, h1, h2, ofBool, und_nein_rechts]

/-- **Befund (§ 10, RS0008920):** Fehlt die tatsächliche Übung, ist ein Gewohnheitsrecht ohne Verweis nicht zu beachten. -/
theorem ohne_uebung_nein (g : Gewohnheit) (h1 : g.verweis = false) (h2 : g.uebung = nein) :
    beachtlich .rechtsprechung g = nein := by
  cases hb : g.bereichGeregelt <;> simp [beachtlich, h1, h2, hb, und_nein_links]

/-- **Befund (§ 10, RS0008922):** In einem gesetzlich geregelten Bereich wird ohne Verweis kein Gewohnheitsrecht beachtet, auch bei voller Übung. -/
theorem geregelter_bereich_nein (g : Gewohnheit) (h1 : g.verweis = false) (h2 : g.bereichGeregelt = true) :
    beachtlich .rechtsprechung g = nein := by
  simp [beachtlich, h1, h2]

/-- **Befund (Spannung zu § 10):** Die Lesarten weichen genau dann ab, wenn kein Verweis vorliegt und die Rechtsprechung die Gewohnheit nicht verneint. -/
theorem lesarten_gewohnheit_weichen_ab_gdw (g : Gewohnheit) :
    beachtlich .wortlaut g ≠ beachtlich .rechtsprechung g ↔ (g.verweis = false ∧ beachtlich .rechtsprechung g ≠ nein) := by
  cases h : g.verweis
  · simp [beachtlich, h, ofBool]
    intro _
    exact ⟨fun a b => a b.symm, fun a b => a b.symm⟩
  · simp [beachtlich, h, ofBool]

/-- Beispiele: Verweis: ja; ohne Verweis, nicht geregelter Bereich, Übung und Überzeugung, kein gegenteiliger Gerichtsgebrauch: nach der Rechtsprechung ja,
    nach dem Wortlaut nein; mit gegenteiligem Gerichtsgebrauch: nein; Überzeugung offen: offen. -/
theorem gewohnheit_beispiele :
    beachtlich .wortlaut ⟨true, true, nein, nein, true⟩ = ja ∧
    beachtlich .rechtsprechung ⟨false, false, ja, ja, false⟩ = ja ∧ beachtlich .wortlaut ⟨false, false, ja, ja, false⟩ = nein ∧
    beachtlich .rechtsprechung ⟨false, false, ja, ja, true⟩ = nein ∧ beachtlich .rechtsprechung ⟨false, false, ja, offen, false⟩ = offen := by decide

/-! ## Richterliche Aussprüche (§ 12) -/

/-- Art der Entscheidung. -/
inductive Entscheidung where
  /-- Entscheidung eines Gerichts des Mitgliedstaats (Fallrecht). -/
  | nationalesGericht
  /-- Entscheidung des Europäischen Gerichtshofs. -/
  | euGH
  deriving DecidableEq, Repr

/-- Lesarten zu § 12 (Spannungen im Dateikopf). -/
inductive LesartBindung where
  /-- Keine richterliche Entscheidung wirkt auf andere Fälle oder Personen. -/
  | wortlaut
  /-- Entscheidungen des EuGH binden (RS0110582, RS0109592), das Fallrecht, wenn nichts deutlich Besseres nachgewiesen ist (RS0109027). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Bindet die Entscheidung andere Fälle? `deutlichBesser`: Es ist nachgewiesen, dass eine andere Lösung der Rechtsordnung deutlich besser entspricht
    (RS0109027, nur für das Fallrecht). -/
def bindetAndereFaelle (l : LesartBindung) (e : Entscheidung) (deutlichBesser : Wertung) : Wertung :=
  match l, e with
  | .wortlaut, _ => nein
  | .rechtsprechung, .euGH => ja
  | .rechtsprechung, .nationalesGericht => nicht deutlichBesser

/-- **Befund (§ 12, Wortlaut):** Nach dem Wortlaut bindet keine Entscheidung andere Fälle. -/
theorem wortlaut_bindet_nie (e : Entscheidung) (d : Wertung) : bindetAndereFaelle .wortlaut e d = nein := by
  cases e <;> rfl

/-- **Befund (§ 12, RS0110582, RS0109592):** Entscheidungen des EuGH binden nach der Rechtsprechung, gleich was zu einer besseren Lösung vorliegt. -/
theorem euGH_bindet (d : Wertung) : bindetAndereFaelle .rechtsprechung .euGH d = ja := by
  rfl

/-- **Befund (§ 12, RS0109027):** Das Fallrecht bindet genau dann, wenn nicht nachgewiesen ist, dass eine andere Lösung deutlich besser entspricht. -/
theorem fallrecht_bindet_gdw_nicht_besser (d : Wertung) :
    bindetAndereFaelle .rechtsprechung .nationalesGericht d = ja ↔ d = nein := by
  cases d <;> simp [bindetAndereFaelle, nicht]

/-- **Befund (Spannung zu § 12):** Die Lesarten weichen ab beim EuGH immer und beim Fallrecht, wenn die bessere Lösung nicht nachgewiesen ist. -/
theorem lesarten_bindung_weichen_ab_gdw (e : Entscheidung) (d : Wertung) :
    bindetAndereFaelle .wortlaut e d ≠ bindetAndereFaelle .rechtsprechung e d ↔ (e = .euGH ∨ d ≠ ja) := by
  cases e <;> cases d <;> simp [bindetAndereFaelle, nicht]

/-- Beispiele: EuGH: ja; Fallrecht ohne besseren Nachweis: ja; mit Nachweis: nein; offen: offen; der Wortlaut sagt immer nein. -/
theorem bindung_beispiele :
    bindetAndereFaelle .rechtsprechung .euGH nein = ja ∧ bindetAndereFaelle .rechtsprechung .nationalesGericht nein = ja ∧
    bindetAndereFaelle .rechtsprechung .nationalesGericht ja = nein ∧ bindetAndereFaelle .rechtsprechung .nationalesGericht offen = offen ∧
    bindetAndereFaelle .wortlaut .euGH nein = nein := by decide

end AustrianLawLean.ABGB.EinleitungRechtsquellen
