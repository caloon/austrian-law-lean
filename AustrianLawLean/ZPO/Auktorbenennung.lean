import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Benennung des Auktors (§§ 22 bis 25 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 22 (`NOR40030158`), § 23 (`NOR40030159`), § 24 (`NOR40030160`), § 25 (`NOR12020156`).

Dieses Modul bildet die Benennung des Auktors nach den §§ 22 bis 25 ZPO ab.

Zitate:
* **§ 22 ZPO:**
  * § 22 Abs 1: „Wer als Besitzer einer Sache oder eines dinglichen Rechtes geklagt wird, sich aber in den Rechtsstreit nicht einlassen will, weil er im Namen eines Dritten zu besitzen behauptet, hat diesen (Auctor) sogleich nach Zustellung der Klage aufzufordern, sich über sein Verhältnis zum Streitgegenstande oder zu dem in der Klage geltend gemachten Anspruch binnen vier Wochen mit Schriftsatz zu erklären.“
  * § 22 Abs 2 Satz 1: „Die Aufforderung an den Auctor erfolgt durch Zustellung eines Schriftsatzes, welcher die zur Begründung dieser Aufforderung erforderliche Mittheilung über den eingeleiteten Rechtsstreit zu enthalten hat.“
  * § 22 Abs 2 Satz 2: „Eine Ausfertigung dieses Schriftsatzes ist dem Kläger mitzutheilen.“
* **§ 23 ZPO:**
  * § 23 Abs 1 Satz 1: „Erkennt der Auctor das vom Beklagten behauptete Verhältnis an, so kann er mit Zustimmung des Beklagten an dessen Stelle als Partei in den Rechtsstreit eintreten.“
  * § 23 Abs 1 Satz 2: „Die Zustimmung des Klägers ist hiezu nur insoweit erforderlich, als derselbe Ansprüche geltend macht, welche durch das zwischen dem Auctor und dem Beklagten bestehende Vertretungsverhältnis nicht berührt werden.“
  * § 23 Abs 2: „Kommt infolge der vom benannten Auktor abgegebenen Erklärung eine Einigung der Beteiligten in Ansehung der Übernahme des Prozesses durch den Auktor zustande, so hat der Vorsitzende auf entsprechenden Antrag den Beklagten noch vor der vorbereitenden Tagsatzung von der Klage zu entbinden.“
* **§ 24 ZPO:**
  * § 24 Abs 1: „Erstattet der Auktor trotz gehöriger Aufforderung keinen Schriftsatz, bestreitet er die Behauptung des Beklagten oder erklärt er sich in seinem Schriftsatz überhaupt nicht, so ist der Beklagte berechtigt, sich durch Befriedigung des Anspruchs des Klägers von der Klage zu befreien.“
  * § 24 Abs 2: „Inwiefern dem Auctor hieraus ein Anspruch auf Schadenersatz erwächst, ist nach dem bürgerlichen Rechte zu beurtheilen.“
* **§ 25 ZPO:**
  * § 25 Satz 1: „Die Zustellung der in den §§.“
  * § 25 Satz 2: „18, 21 und 22 bezeichneten Schriftsätze wird vom Vorsitzenden ohne vorgängige Beschlussfassung des Senates verfügt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen; nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Treffer: § 22 (6), § 23 (3), § 24 (0), § 25 (4).
* **§ 22, OGH RS0035595** (`ECLI:AT:OGH0002:1971:RS0035595`): »Ein Fall des § 22 ZPO (Auktorenbenennung) liegt nur dann vor, wenn der Beklagte als Besitzer einer Sache oder eines dinglichen Rechtes belangt wird, diesen Besitz auch zugesteht, zugleich aber behauptet, nicht im eigenen, sondern im Namen eines Dritten zu besitzen und sich deshalb von dem Prozess befreien will.« Ein Fall des § 22 liegt nur vor, wenn der Beklagte als Besitzer belangt wird, den Besitz zugesteht und behauptet, im Namen eines Dritten zu besitzen; das Modell hält dies als Eingabe von `aufforderungsPflicht`.
* **§ 22, OGH RS0109372** (`ECLI:AT:OGH0002:1998:RS0109372`): »Im Verfahren nach den §§ 22 ff ZPO genügt die Behauptung, im Namen des Dritten zu besitzen, Beweise sind nicht erforderlich, auch nicht anzubieten.« Es genügt die Behauptung, im Namen eines Dritten zu besitzen, ohne Beweise.
* **§ 22, OGH RS0134330** (`ECLI:AT:OGH0002:2023:RS0134330`): »Die Sachentscheidung zwischen dem Kläger und dem namhaft gemachten Auktor im fortgesetzten Prozess begründet unmittelbare Rechtskraftwirkung gegen den bisherigen Beklagten und ist auch gegen diesen vollstreckbar, wenn er im Besitz der Sache geblieben war.« Zur Wirkung der Sachentscheidung mit dem Auktor; das Modell rechnet keine Rechtskraft.
* **§ 23, OGH RS0015018** (`ECLI:AT:OGH0002:1953:RS0015018`): »Keine Entbindung eines Beklagten von der Klage, wenn Feststellung des Nichtbestandes der Dienstbarkeit gegen denjenigen, der sie sich im eigenen Namen anmaßt, begehrt wird.« Keine Entbindung bei einer Feststellungsklage gegen denjenigen, der sich die Dienstbarkeit im eigenen Namen anmaßt; das Modell hält die Voraussetzungen von § 23 Abs 2 als Eingaben.
* **§ 23, OGH RS0114447** (`ECLI:AT:OGH0002:2000:RS0114447`): »Wird der Beklagte aufgrund des Eintritts des benannten Auktors von der Klage gemäß § 23 Abs 2 ZPO entbunden, ist das Rechtsmittelverfahren in Analogie zu § 521a Abs 1 Z 3 ZPO zweiseitig.« Das Rechtsmittelverfahren ist nach der Entbindung zweiseitig; das Modell rechnet kein Rechtsmittel.
* **§ 25, OGH RS0035559** (`ECLI:AT:OGH0002:1983:RS0035559`): »Ein solcher Schriftsatz ist dem Dritten unbeschadet seines Inhaltes ohne Beifügen eines Schlusses (vgl § 25 ZPO) zuzustellen.« Ein Schriftsatz nach § 25 ist dem Dritten ohne Schluss zuzustellen.
* **§ 25, OLG RL0000174** (`ECLI:AT:OLG0459:2016:RL0000174`): »Das Gericht hat den die Streitverkündung enthaltenden Schriftsatz nur auf die Einhaltung der Formvorschriften zu prüfen, im Übrigen aber den Schriftsatz ohne weiteren Beschluss dem Adressaten« Das Gericht prüft nur die Form (`vorsitzenderVerfuegtZustellung`).
* § 24 (Schadenersatz): 0 Treffer; nicht abgefragt: übrige.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 22 Abs 2 Satz 1 sagt, die Erklärung sei „binnen vier Wochen“ abzugeben, setzt aber nicht fest, wann die Frist beginnt. Das Modell führt zwei Lesarten (`Fristbeginn`): ab Zustellung der Aufforderung oder ab Einlangen der Aufforderung beim Gericht. Die Ergebnisse stehen in `lesarten_weichen_ab`; wo sie abweichen, ist `erklaerungRechtzeitig` offen, wo beide übereinstimmen, steht das Ergebnis fest (`gleichzeitig_steht_fest`).
* § 23 Abs 1 und Abs 2: Wann der Beklagte „entbunden“ werden muss, ist eine Frage von Antrag, Zustimmung des Klägers und Eintritt des Dritten (`entbindungPflicht`); fehlt eine Voraussetzung, ist das Ergebnis nicht geregelt.
* § 23: Das Wort „insoweit“ (teilweise Entbindung) ist nicht modelliert.
* § 24 Abs 1 und 2: Die Befreiung durch Befriedigung (`befreiungDurchBefriedigung`) ist von der Reaktion des Klägers abhängig.

## Befunde

* **Aufforderung (`aufforderung_beispiele`, `aufforderung_schriftsatz_beispiele`):** Die Aufforderung ist nur wirksam, wenn der Beklagte als Besitzer belangt wird, Besitz zugesteht und behauptet, im Namen eines Dritten zu besitzen.
* **Frist (`frist_aufforderung_montag`, `frist_sonntag_rueckt`, `lesarten_weichen_ab`, `rechtzeitigkeit_grenzen`, `gleichzeitig_steht_fest`):** 28 Tage nach `Regel.zpo126` (§ 126 Abs 2 ZPO), beide Lesarten. Das Fristende ist keine Rückwärts- oder Höchstfrist.
* **Eintritt und Entbindung (`eintritt_beispiele`, `eintritt_ohne_zustimmung_nicht_offen`, `entbindung_beispiele`, `entbindung_zeitgrenze`):** Der Eintritt des Dritten bedarf der Zustimmung des Klägers; ohne sie ist das Ergebnis nicht offen.
* **Befriedigung und Schriftsatz (`befreiung_beispiele`, `ausgeblieben_beispiele`, `zustellung_beispiele`).**

**Annahmen:**
* Die Frist von vier Wochen wird als 28 Tage gerechnet; das Fristende folgt `Regel.zpo126`.
* Die Beispiele mit Daten werden mit `decide +kernel` bewiesen.

## Mutationstest

`tools/mutiere.py`: 42 Mutanten, 42 gültig, 40 getötet, 2 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (1 von 15: `zustellung_beispiele`). Zwei Überlebende: `eintrittAnStelleDesBeklagten` vertauscht die Argumente von `Wertung.oder` (gleichwertig), `erklaerungsfristEnde` setzt den Karfreitag-Parameter von `Regel.zpo126.verschiebe` auf `true` (ohne Einfluss, siehe oben). Der Mutant `beginn + 27` überlebte zuerst und wird seitdem von `frist_28_tage_werktag` gebrochen.  Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `vorsitzenderVerfuegtZustellung`.

## Nicht modelliert

* @nicht-modelliert 10001699/p24/abs2: Der Schadenersatz richtet sich nach bürgerlichem Recht; § 24 Abs 2 verweist darauf, ohne eine eigene Rechtsfolge zu setzen.
* Die Rechtskraftwirkung der Entscheidung im fortgesetzten Prozess und das Rechtsmittelverfahren nach der Entbindung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZPO.Auktorbenennung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Die Aufforderung an den Auktor (§ 22) -/

/-- Die Lage des Beklagten, der einen Auktor benennen will (§ 22 Abs 1). -/
structure BeklagterLage where
  /-- Er wird als Besitzer einer Sache oder eines dinglichen Rechtes geklagt. -/
  alsBesitzerGeklagt : Bool
  /-- Er will sich in den Rechtsstreit nicht einlassen. -/
  willSichNichtEinlassen : Bool
  /-- Er behauptet, im Namen eines Dritten zu besitzen (die Behauptung genügt, Beweise sind nicht anzubieten: OGH RS0109372). -/
  behauptetBesitzImNamenEinesDritten : Bool

/-- Hat der Beklagte den Auktor aufzufordern? „Sogleich nach Zustellung der Klage“: einen Zeitpunkt in Tagen nennt § 22 Abs 1 nicht; die
    Rechtzeitigkeit der Aufforderung ist nicht modelliert.
    @key p22/abs1 (Pflicht zur Aufforderung) -/
def aufforderungsPflicht (l : BeklagterLage) : Ausgang :=
  if l.alsBesitzerGeklagt && l.willSichNichtEinlassen && l.behauptetBesitzImNamenEinesDritten then .besteht else .nichtGeregelt

/-- Von wann an läuft die Frist von vier Wochen, in der sich der Auktor zu erklären hat? § 22 Abs 1 sagt nur: „aufzufordern, sich … binnen
    vier Wochen mit Schriftsatz zu erklären“, aber nicht, ab welchem Ereignis. Zwei Lesarten: ab Zustellung der Aufforderung (Abs 2:
    Zustellung eines Schriftsatzes an den Auktor) oder ab Zustellung der Klage an den Beklagten („sogleich nach Zustellung der Klage“). -/
inductive Fristbeginn where
  | zustellungAufforderung
  | zustellungKlage
  deriving DecidableEq, Repr

/-- Das Ende der Erklärungsfrist: Tag des Ereignisses plus vier Wochen (28 Tage nach § 125 Abs 2 ZPO, Ablauf des Tages gleicher Benennung),
    fällt es auf einen Samstag, Sonntag, Feiertag oder Karfreitag, der nächste Tag, der keiner davon ist (§ 126 Abs 2 ZPO,
    `Regel.zpo126`).
    @key p22/abs1 (Frist) -/
def erklaerungsfristEnde (b : Fristbeginn) (k : Fristkalender) (klageZugestellt aufforderungZugestellt : Tag) : Tag :=
  let beginn := match b with
    | .zustellungAufforderung => aufforderungZugestellt
    | .zustellungKlage => klageZugestellt
  Regel.zpo126.verschiebe k false (beginn + 28)

/-- Ist die Erklärung des Auktors am Tag `eingang` noch rechtzeitig? `ja`, wenn sie es in beiden Lesarten ist, `nein`, wenn in keiner,
    sonst `offen`. -/
def erklaerungRechtzeitig (k : Fristkalender) (klageZugestellt aufforderungZugestellt eingang : Tag) : Wertung :=
  let a := decide (eingang ≤ erklaerungsfristEnde .zustellungAufforderung k klageZugestellt aufforderungZugestellt)
  let b := decide (eingang ≤ erklaerungsfristEnde .zustellungKlage k klageZugestellt aufforderungZugestellt)
  if a == b then Wertung.ofBool a else .offen

/-- Die Aufforderung erfolgt durch Zustellung eines Schriftsatzes, der die zur Begründung erforderliche Mitteilung über den eingeleiteten
    Rechtsstreit enthält.
    @key p22/abs2/satz1 -/
def aufforderungWirksam (schriftsatzZugestellt mitteilungUeberRechtsstreitEnthalten : Bool) : Ausgang :=
  if schriftsatzZugestellt && mitteilungUeberRechtsstreitEnthalten then .besteht else .nichtGeregelt

/-- Eine Ausfertigung des Schriftsatzes ist dem Kläger mitzuteilen; die Pflicht setzt die Aufforderung voraus.
    @key p22/abs2/satz2 -/
def ausfertigungAnKlaeger (aufforderungErfolgt : Bool) : Ausgang :=
  if aufforderungErfolgt then .besteht else .nichtGeregelt

theorem aufforderung_beispiele :
    aufforderungsPflicht ⟨true, true, true⟩ = .besteht ∧ aufforderungsPflicht ⟨false, true, true⟩ = .nichtGeregelt ∧
    aufforderungsPflicht ⟨true, false, true⟩ = .nichtGeregelt ∧ aufforderungsPflicht ⟨true, true, false⟩ = .nichtGeregelt := by decide

theorem aufforderung_schriftsatz_beispiele :
    aufforderungWirksam true true = .besteht ∧ aufforderungWirksam true false = .nichtGeregelt ∧
    aufforderungWirksam false true = .nichtGeregelt ∧ ausfertigungAnKlaeger true = .besteht ∧
    ausfertigungAnKlaeger false = .nichtGeregelt := by decide

/-- Beispiel: Zustellung der Aufforderung am Montag, 7. 12. 2026: 28 Tage später ist Montag, 4. 1. 2027 (Werktag). -/
theorem frist_aufforderung_montag :
    erklaerungsfristEnde .zustellungAufforderung (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 7) = tagNr 2027 1 4 := by
  decide +kernel

/-- Beispiel: Zustellung am Sonntag, 6. 12. 2026 (gleiche Lesart): 28 Tage später ist Sonntag, 3. 1. 2027; das Ende rückt auf Montag, 4. 1. 2027. -/
theorem frist_sonntag_rueckt :
    erklaerungsfristEnde .zustellungKlage (argKalender .offen) (tagNr 2026 12 6) (tagNr 2026 12 6) = tagNr 2027 1 4 := by
  decide +kernel

/-- Beispiel: Zustellung der Aufforderung am Dienstag, 1. 12. 2026: Das Fristende ist genau 28 Tage später, Dienstag, 29. 12. 2026 (Werktag,
    nicht der Tag davor). -/
theorem frist_28_tage_werktag :
    erklaerungsfristEnde .zustellungAufforderung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 1) = tagNr 2026 12 29 := by
  decide +kernel

/-- Die Lesarten gehen auseinander, wenn die Aufforderung später als die Klage zugestellt wird: Klage am 7. 12., Aufforderung am
    14. 12. 2026 (Montage): Frist bis 4. 1. 2027 nach der Klage, bis 11. 1. 2027 nach der Aufforderung. -/
theorem lesarten_weichen_ab :
    erklaerungsfristEnde .zustellungKlage (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) = tagNr 2027 1 4 ∧
    erklaerungsfristEnde .zustellungAufforderung (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) = tagNr 2027 1 11 := by
  decide +kernel

/-- Beidseitige Grenzfälle der Rechtzeitigkeit: bis zum 4. 1. 2027 rechtzeitig, bis 11. 1. 2027 offen, danach nicht rechtzeitig. -/
theorem rechtzeitigkeit_grenzen :
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 4) = .ja ∧
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 5) = .offen ∧
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 11) = .offen ∧
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 12) = .nein := by
  decide +kernel

/-- Gleichzeitige Zustellung: Beide Lesarten stimmen überein, die Rechtzeitigkeit steht fest. -/
theorem gleichzeitig_steht_fest :
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 7) (tagNr 2027 1 4) = .ja ∧
    erklaerungRechtzeitig (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 7) (tagNr 2027 1 5) = .nein := by
  decide +kernel

/-! ## Eintritt des Auktors und Entbindung des Beklagten (§ 23) -/

/-- Kann der Auktor, der das vom Beklagten behauptete Verhältnis anerkennt, mit Zustimmung des Beklagten an dessen Stelle in den
    Rechtsstreit eintreten? Die Zustimmung des Klägers ist nur nötig, soweit er Ansprüche geltend macht, die durch das Vertretungsverhältnis
    nicht berührt werden (Wertung `ansprucheAusserhalb`). Der Satz gilt für den ganzen Anspruch; ein teilweiser Eintritt („nur insoweit“)
    ist nicht modelliert.
    * @key p23/abs1/satz1
    * @key p23/abs1/satz2 -/
def eintrittAnStelleDesBeklagten (erkennt zustimmungBeklagter : Bool) (ansprucheAusserhalb : Wertung) (zustimmungKlaeger : Bool) : Ausgang :=
  if !(erkennt && zustimmungBeklagter) then .nichtGeregelt
  else Ausgang.ausWertung (Wertung.oder (Wertung.nicht ansprucheAusserhalb) (Wertung.ofBool zustimmungKlaeger))

/-- Ist der Beklagte nach einer Einigung vom Vorsitzenden auf Antrag von der Klage zu entbinden? Voraussetzung: Die Erklärung des Auktors
    führt zu einer Einigung der Beteiligten über die Übernahme des Prozesses, und es liegt ein entsprechender Antrag vor.
    @key p23/abs2 (Pflicht) -/
def entbindungPflicht (einigung antrag : Bool) : Ausgang :=
  if einigung && antrag then .besteht else .nichtGeregelt

/-- Ist die Entbindung noch rechtzeitig? „Noch vor der vorbereitenden Tagsatzung“: der Entbindungstag liegt vor dem Tag der Tagsatzung
    (am Tag der Tagsatzung selbst ist es zu spät).
    @key p23/abs2 (Zeitpunkt) -/
def entbindungRechtzeitig (entbindungTag tagsatzungTag : Tag) : Bool := decide (entbindungTag < tagsatzungTag)

theorem eintritt_beispiele :
    eintrittAnStelleDesBeklagten true true .nein false = .besteht ∧
    eintrittAnStelleDesBeklagten true true .ja true = .besteht ∧
    eintrittAnStelleDesBeklagten true true .ja false = .nichtGeregelt ∧
    eintrittAnStelleDesBeklagten true true .offen false = .offen ∧
    eintrittAnStelleDesBeklagten true false .nein true = .nichtGeregelt ∧
    eintrittAnStelleDesBeklagten false true .nein true = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Fehlt die Zustimmung des Beklagten, ist das Ergebnis nicht offen, auch wenn die Ansprüche offen sind. -/
theorem eintritt_ohne_zustimmung_nicht_offen (z : Bool) :
    eintrittAnStelleDesBeklagten true false .offen z = .nichtGeregelt := by
  cases z <;> rfl

theorem entbindung_beispiele :
    entbindungPflicht true true = .besteht ∧ entbindungPflicht true false = .nichtGeregelt ∧
    entbindungPflicht false true = .nichtGeregelt := by decide

theorem entbindung_zeitgrenze (t : Tag) :
    entbindungRechtzeitig t (t + 1) = true ∧ entbindungRechtzeitig t t = false ∧ entbindungRechtzeitig (t + 1) t = false := by
  simp [entbindungRechtzeitig]

/-! ## Die Befreiung des Beklagten (§ 24) -/

/-- Die Reaktion des Auktors auf die Aufforderung. -/
inductive Reaktion where
  /-- Er erstattet keinen Schriftsatz. -/
  | keinSchriftsatz
  /-- Er bestreitet die Behauptung des Beklagten. -/
  | bestreitet
  /-- Er erklärt sich in seinem Schriftsatz überhaupt nicht. -/
  | ohneErklaerung
  /-- Er erkennt das behauptete Verhältnis an. -/
  | erkennt
  deriving DecidableEq, Repr

/-- Ist der Beklagte berechtigt, sich durch Befriedigung des Anspruchs des Klägers von der Klage zu befreien? Wenn der Auktor trotz gehöriger
    Aufforderung keinen Schriftsatz erstattet, die Behauptung bestreitet oder sich überhaupt nicht erklärt. Erkennt er an, gilt § 23.
    @key p24/abs1 -/
def befreiungDurchBefriedigung (aufforderungGehoerig : Bool) (r : Reaktion) : Ausgang :=
  if !aufforderungGehoerig then .nichtGeregelt
  else match r with
    | .keinSchriftsatz => .besteht
    | .bestreitet => .besteht
    | .ohneErklaerung => .besteht
    | .erkennt => .nichtGeregelt

/-- Ist der Schriftsatz des Auktors ausgeblieben (Reaktion `keinSchriftsatz`)? Ohne Eingang: ausgeblieben, wenn die Frist in beiden Lesarten
    abgelaufen ist, nicht, wenn sie in keiner abgelaufen ist, sonst offen. Mit Eingang: rechtzeitig eingelangt heißt nicht ausgeblieben; zu
    spät eingelangt lässt § 24 Abs 1 offen.
    @key p24/abs1 (Fristablauf) -/
def schriftsatzAusgeblieben (k : Fristkalender) (klageZugestellt aufforderungZugestellt heute : Tag) (eingang : Option Tag) : Wertung :=
  match eingang with
  | none => Wertung.nicht (erklaerungRechtzeitig k klageZugestellt aufforderungZugestellt heute)
  | some t => if erklaerungRechtzeitig k klageZugestellt aufforderungZugestellt t == .ja then .nein else .offen

theorem befreiung_beispiele :
    befreiungDurchBefriedigung true .keinSchriftsatz = .besteht ∧ befreiungDurchBefriedigung true .bestreitet = .besteht ∧
    befreiungDurchBefriedigung true .ohneErklaerung = .besteht ∧ befreiungDurchBefriedigung true .erkennt = .nichtGeregelt ∧
    befreiungDurchBefriedigung false .bestreitet = .nichtGeregelt := by decide

theorem ausgeblieben_beispiele :
    schriftsatzAusgeblieben (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 4) none = .nein ∧
    schriftsatzAusgeblieben (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 5) none = .offen ∧
    schriftsatzAusgeblieben (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 12) none = .ja ∧
    schriftsatzAusgeblieben (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 12) (some (tagNr 2027 1 4)) = .nein ∧
    schriftsatzAusgeblieben (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 14) (tagNr 2027 1 20) (some (tagNr 2027 1 12)) = .offen := by
  decide +kernel

/-! ## Zustellung der Schriftsätze (§ 25) -/

/-- Die Schriftsätze, die § 25 nennt, und alle anderen. -/
inductive Schriftsatz where
  /-- Der Beitrittsschriftsatz des Nebenintervenienten (§ 18). -/
  | nebenintervention
  /-- Der Schriftsatz der Streitverkündigung (§ 21). -/
  | streitverkuendigung
  /-- Der Schriftsatz der Aufforderung an den Auktor (§ 22). -/
  | auktorAufforderung
  /-- Jeder andere Schriftsatz. -/
  | anderer
  deriving DecidableEq, Repr

/-- Verfügt der Vorsitzende die Zustellung ohne vorgängige Beschlussfassung des Senates? Für die in den §§ 18, 21 und 22 bezeichneten
    Schriftsätze; für andere sagt § 25 nichts.
    @key p25/t1/satz1-2 -/
def vorsitzenderVerfuegtZustellung (s : Schriftsatz) : Ausgang :=
  match s with
  | .nebenintervention => .besteht
  | .streitverkuendigung => .besteht
  | .auktorAufforderung => .besteht
  | .anderer => .nichtGeregelt

theorem zustellung_beispiele :
    vorsitzenderVerfuegtZustellung .nebenintervention = .besteht ∧ vorsitzenderVerfuegtZustellung .streitverkuendigung = .besteht ∧
    vorsitzenderVerfuegtZustellung .auktorAufforderung = .besteht ∧ vorsitzenderVerfuegtZustellung .anderer = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Auktorbenennung
