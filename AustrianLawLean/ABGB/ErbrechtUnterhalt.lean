import AustrianLawLean.Grundlagen.Wertung

/-!
# Unterhalt des Ehegatten und des Pflichtteilsberechtigten gegen die Verlassenschaft (§§ 747, 777 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 747 (`NOR40173043`, „Anspruch auf Unterhalt“, Dreizehntes Hauptstück) und § 777 (`NOR40172991`, „3. Notwendiger Unterhalt des Pflichtteilsberechtigten“, Vierzehntes Hauptstück). Den Ehegatten als gesetzlichen Erben (§ 744), sein gesetzliches Vorausvermächtnis (§ 745) und den Ausschluss nach Auflösung der Ehe (§ 746) enthält `ABGB.Erbrecht`, die Erbunwürdigkeit (§§ 539 bis 541) `ABGB.Erbunwuerdigkeit`.

Zitate:
* **§ 747 ABGB:** „Der Ehegatte oder eingetragene Partner hat, außer in den Fällen der §§ 746 und 777, gegen die Verlassenschaft und nach Einantwortung gegen die Erben bis zum Wert der Verlassenschaft einen Anspruch auf Unterhalt nach den sinngemäß anzuwendenden Grundsätzen des § 94 oder des § 12 EPG, solange er nicht wieder eine Ehe oder eingetragene Partnerschaft eingeht. Auf diesen Anspruch ist alles anzurechnen, was der Ehegatte oder eingetragene Partner nach dem Verstorbenen durch vertragliche oder letztwillige Zuwendung, als gesetzlichen Erbteil, als Pflichtteil und durch öffentlich-rechtliche oder privatrechtliche Leistung erhält, desgleichen eigenes Vermögen des Ehegatten oder eingetragenen Partners sowie Erträgnisse einer von ihm tatsächlich ausgeübten oder einer solchen Erwerbstätigkeit, die von ihm den Umständen nach erwartet werden kann.“
* **§ 777 ABGB:** „Selbst wenn ein Pflichtteilsberechtigter erbunwürdig oder enterbt worden ist, steht ihm doch stets der notwendige Unterhalt zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 747 (5 Treffer, alle gelesen), § 777 (7 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 747, OGH RS0131314** (`ECLI:AT:OGH0002:2017:RS0131314`, 2Ob128/16m, 28. 3. 2017): »Der Unterhaltsschuld kommt Vorrang gegenüber den Vermächtnissen, nicht aber gegenüber Pflichtteilsansprüchen zu, weil das Pflichtteilsrecht als nicht zu beschneidende Mindestgarantie der Familienerbfolge anzusehen ist.« Das Modell führt es (`geht747Vor`, Lesart der Rechtsprechung).
* **§ 747, OGH RS0015444** (`ECLI:AT:OGH0002:1926:RS0015444`, zuletzt 2Ob128/16m, 28. 3. 2017, Normen: `ABGB idF ErbRÄG 2015 §747; ABGB §796`): »Der Unterhaltsanspruch des Ehegatten nach § 796 ABGB haftet auf dem ganzen reinen Nachlasse und geht den Ansprüchen aller Legatare und Erben, auch der versorgten Noterben, vor.« Der Rechtssatz nennt den früheren § 796; das RIS ordnet ihn auch dem heutigen § 747 zu. Das Modell führt den Vorrang vor Erben (`geht747Vor`, Lesart der Rechtsprechung). **Die beiden Rechtssätze widersprechen einander beim Pflichtteil:** RS0015444 (alt, zu § 796) stellt den Unterhalt vor ‚alle Legatare und Erben, auch der versorgten Noterben‘, RS0131314 (2017, zu § 747 nF, zuletzt bestätigt) nimmt den Pflichtteil aus. Das Modell folgt dem jüngeren RS0131314 (`pflichtteil: nein`); für Erben und Vermächtnisse stimmen beide überein.
* **§ 747, OGH RS0131313** (`ECLI:AT:OGH0002:2017:RS0131313`, 2Ob128/16m): Der Übergang der Unterhaltsschuld auf die Erben ergebe sich aus dem Recht der Vermögensnachfolge von Todes wegen und sei ein »erbrechtlicher Anspruch« im Sinn des § 176 AußStrG. Nicht modelliert (Verfahrensrecht).
* **§ 747, OGH RS0005279 und RS0005872** (je gelesen, 8Ob141/24d, 26. 5. 2025): Zur einstweiligen Verfügung nach § 382 Z 8 EO und zu Ansprüchen der Witwe nach dem früheren § 796. Nicht modelliert.
* **§ 777, OGH RS0012858, RS0012859, RS0012860, RS0012861, RS0012862, RS0012857, RS0048141** (je gelesen): Sie betreffen nach ihrem Inhalt die Übergehung nicht bedachter Kinder (etwa RS0012858: »Für den Anspruch des übergangenen Noterben nach § 777 ABGB gilt die kurze Verjährungsfrist des § 1487 ABGB.«). Das ist die Regelung, die heute § 775 Abs 2 enthält (siehe `ABGB.PflichtteilEnterbungVermutung`); zum heutigen Wortlaut des § 777 (notwendiger Unterhalt) wurde unter den sieben Treffern kein Rechtssatz gefunden. Die Rechtssätze sind vor dem ErbRÄG 2015 ergangen und hier nicht übertragen.

## Spannungen

### § 747: Rang des Unterhaltsanspruchs gegenüber Vermächtnissen, Erben und Pflichtteil
**Art:** Ergänzung

**Wortlaut:** § 747 „gegen die Verlassenschaft und nach Einantwortung gegen die Erben bis zum Wert der Verlassenschaft einen Anspruch auf Unterhalt“ (`NOR40173043`)

**Rechtsprechung:** OGH RS0131314 (2Ob128/16m, 28. 3. 2017): »Der Unterhaltsschuld kommt Vorrang gegenüber den Vermächtnissen, nicht aber gegenüber Pflichtteilsansprüchen zu«; RS0015444 sagt dagegen, der Anspruch gehe ‚den Ansprüchen aller Legatare und Erben, auch der versorgten Noterben‘ vor (also auch dem Pflichtteil; Rechtssatz zum früheren § 796). Beide haben im RIS 2Ob128/16m als letzte Entscheidung; dass sie einander widersprechen, ist die Deutung dieses Moduls.

**Modell:** Das Modell folgt dem jüngeren RS0131314 (Pflichtteil geht vor) und nicht RS0015444; eine eigene Lesart für RS0015444 gibt es nicht (Wahl des Moduls). Der Wortlaut nennt keinen Rang (`Lesart.wortlaut` gibt für jede Anspruchsart `offen`), die Rechtsprechung ordnet ihn: vor Vermächtnissen und Erben, nicht vor dem Pflichtteil (`Lesart.rechtsprechung`). Die Lesarten gehen bei allen drei Anspruchsarten auseinander (`lesarten_747_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 747 sagt „nach den sinngemäß anzuwendenden Grundsätzen des § 94 oder des § 12 EPG“; die Höhe des Unterhalts nach diesen Grundsätzen ist Eingabe (`unterhaltBedarfCent`).
* § 747 sagt „Erträgnisse einer von ihm tatsächlich ausgeübten oder einer solchen Erwerbstätigkeit, die von ihm den Umständen nach erwartet werden kann“; ob bei tatsächlich ausgeübter, aber geringerer Tätigkeit der tatsächliche oder der erwartbare Ertrag zählt, sagt der Wortlaut nicht. Das Modell nimmt den anzurechnenden Ertrag als Eingabe (`ertraegnisseCent`).
* § 747 sagt „bis zum Wert der Verlassenschaft“; ob dabei die Verlassenschaft nach Abzug der Lasten (reiner Nachlass) gemeint ist, sagt der Wortlaut nicht; RS0015444 spricht vom „reinen Nachlasse“. Das Modell nimmt den Wert als Eingabe.
* § 747 nennt als Ausnahmen „in den Fällen der §§ 746 und 777“; ob in diesen Fällen andere Unterhaltsansprüche bestehen, sagt § 747 nicht. Das Modell liefert dort null als Anspruch nach § 747, nicht als Anspruch überhaupt.
* § 777 sagt „stets der notwendige Unterhalt“; die Höhe, den Schuldner und eine Begrenzung (etwa durch den Wert der Verlassenschaft wie in § 747) nennt der Wortlaut nicht. Das Modell führt nur das Bestehen.

## Befunde

* **§ 747: Der Unterhalt gegen die Verlassenschaft ist der Bedarf nach § 94 ABGB oder § 12 EPG abzüglich aller sechs genannten Zuflüsse, höchstens der Wert der Verlassenschaft, und nur solange der Berechtigte keine neue Ehe eingeht (`anspruch747_hoechstens_verlassenschaft`, `anspruch747_anrechnung_mindert`, `anspruch747_gedeckt_null`, `anspruch747_jede_art_zaehlt`, `anspruch747_neue_ehe_nichts`).**
* **§ 747: Vor der Einantwortung ist die Verlassenschaft Schuldner, danach sind es die Erben (`schuldner747_phasen`).**
* **§ 777: Ein erbunwürdiger oder enterbter Pflichtteilsberechtigter hat Anspruch auf notwendigen Unterhalt; sonst trifft § 777 keine Aussage (`anspruch777_gdw`).**
* **Nicht-Leerheit:** `beispiele_747`, `beispiele_777` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent. (2) Der Bedarf nach § 94 ABGB oder § 12 EPG, der Wert der Verlassenschaft und die Zuflüsse sind Eingaben. (3) Ob einer der Fälle der §§ 746 und 777 vorliegt, ist Tatsache als Eingabe.

## Nicht modelliert

* § 747: die Berechnung des Unterhalts nach § 94 ABGB und § 12 EPG im Einzelnen (siehe `ABGB.EheLebensgemeinschaft`), die Bewertung der Verlassenschaft, die Dauer im Einzelnen (das Modell kennt nur neue Ehe oder Partnerschaft), die Bewertung von Leistungen „nach dem Verstorbenen“.
* § 777: die Höhe des notwendigen Unterhalts, der Schuldner, die Voraussetzungen der Erbunwürdigkeit und der Enterbung (siehe `ABGB.Erbunwuerdigkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 747, 777 ABGB (Unterhalt des Ehegatten und des Pflichtteilsberechtigten gegen die Verlassenschaft), OGH RS0131314, RS0015444 | `anspruch747_hoechstens_verlassenschaft`, `anspruch747_anrechnung_mindert`, `anspruch747_grenze_verlassenschaft`, `lesarten_747_weichen_ab`, `anspruch777_gdw`

namespace AustrianLawLean.ABGB.ErbrechtUnterhalt

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 747: Unterhalt des Ehegatten oder eingetragenen Partners -/

/-- Zuflüsse, die auf den Unterhaltsanspruch anzurechnen sind (§ 747 Satz 2), in Cent. -/
structure Zufluesse where
  /-- Vertragliche oder letztwillige Zuwendung. -/
  zuwendungCent : Nat
  /-- Gesetzlicher Erbteil. -/
  erbteilCent : Nat
  /-- Pflichtteil. -/
  pflichtteilCent : Nat
  /-- Öffentlich-rechtliche oder privatrechtliche Leistung nach dem Verstorbenen. -/
  leistungCent : Nat
  /-- Eigenes Vermögen des Ehegatten oder eingetragenen Partners. -/
  eigenesVermoegenCent : Nat
  /-- Erträgnisse der tatsächlich ausgeübten oder der erwartbaren Erwerbstätigkeit. -/
  ertraegnisseCent : Nat
  deriving Repr

/-- § 747 Satz 2: Alles zusammen ist auf den Anspruch anzurechnen. -/
def Zufluesse.summe (z : Zufluesse) : Nat :=
  z.zuwendungCent + z.erbteilCent + z.pflichtteilCent + z.leistungCent + z.eigenesVermoegenCent + z.ertraegnisseCent

/-- Die Lage nach § 747. -/
structure Lage747 where
  /-- Unterhalt nach den sinngemäß anzuwendenden Grundsätzen des § 94 ABGB oder des § 12 EPG in Cent. -/
  unterhaltBedarfCent : Nat
  /-- Wert der Verlassenschaft in Cent. -/
  verlassenschaftCent : Nat
  /-- Der Ehegatte oder eingetragene Partner ist wieder eine Ehe oder eingetragene Partnerschaft eingegangen. -/
  neueEheOderPartnerschaft : Bool
  /-- Es liegt ein Fall des § 746 vor (Auflösung der Ehe oder Partnerschaft zu Lebzeiten, Auflösungsverfahren). -/
  fall746 : Bool
  /-- Es liegt ein Fall des § 777 vor (erbunwürdig oder enterbt). -/
  fall777 : Bool
  /-- Anzurechnende Zuflüsse. -/
  zufluesse : Zufluesse
  deriving Repr

/-- § 747: Anspruch auf Unterhalt gegen die Verlassenschaft oder die Erben in Cent: Bedarf nach Abzug der Zuflüsse, höchstens der Wert der Verlassenschaft. Null heißt: kein Anspruch nach § 747 (neue Ehe, Fall des § 746 oder § 777, oder die Zuflüsse decken den Bedarf), nicht: kein Unterhalt überhaupt. -/
def anspruch747Cent (l : Lage747) : Nat :=
  if l.neueEheOderPartnerschaft || l.fall746 || l.fall777 then 0
  else min l.verlassenschaftCent (l.unterhaltBedarfCent - l.zufluesse.summe)

/-- Ein Muster ohne Ausnahmen mit einem Bedarf von 1000 Cent, einer großen Verlassenschaft und den Zuflüssen `z`. -/
def muster747 (z : Zufluesse) : Lage747 :=
  ⟨1000, 100000, false, false, false, z⟩

/-- Zuflüsse, die alle null sind. -/
def keineZufluesse : Zufluesse := ⟨0, 0, 0, 0, 0, 0⟩

/-- **Befund (§ 747 „bis zum Wert der Verlassenschaft“):** Der Anspruch übersteigt den Wert der Verlassenschaft nie. -/
theorem anspruch747_hoechstens_verlassenschaft (l : Lage747) : anspruch747Cent l ≤ l.verlassenschaftCent := by
  unfold anspruch747Cent
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- **Befund (§ 747 Satz 2):** Mehr anzurechnende Zuflüsse mindern den Anspruch oder lassen ihn gleich, nie steigen. -/
theorem anspruch747_anrechnung_mindert (l : Lage747) (z : Zufluesse) (h : l.zufluesse.summe ≤ z.summe) :
    anspruch747Cent { l with zufluesse := z } ≤ anspruch747Cent l := by
  unfold anspruch747Cent
  dsimp only
  by_cases hc : (l.neueEheOderPartnerschaft || l.fall746 || l.fall777) = true
  · simp [hc]
  · simp only [hc]
    simp only [Bool.false_eq_true, ↓reduceIte]
    omega

/-- **Befund (§ 747 Satz 2, Grenze beidseitig):** Decken die Zuflüsse den Bedarf genau oder mehr, ist der Anspruch null; fehlt ein Cent, ist er ein Cent. -/
theorem anspruch747_gedeckt_null :
    anspruch747Cent (muster747 ⟨1000, 0, 0, 0, 0, 0⟩) = 0 ∧ anspruch747Cent (muster747 ⟨1001, 0, 0, 0, 0, 0⟩) = 0 ∧
    anspruch747Cent (muster747 ⟨999, 0, 0, 0, 0, 0⟩) = 1 := by
  decide

/-- **Befund (§ 747 Satz 2):** Jede der sechs genannten Arten von Zuflüssen wird angerechnet: Je 100 Cent mindern den Anspruch von 1000 auf 900 Cent. -/
theorem anspruch747_jede_art_zaehlt :
    anspruch747Cent (muster747 ⟨100, 0, 0, 0, 0, 0⟩) = 900 ∧ anspruch747Cent (muster747 ⟨0, 100, 0, 0, 0, 0⟩) = 900 ∧
    anspruch747Cent (muster747 ⟨0, 0, 100, 0, 0, 0⟩) = 900 ∧ anspruch747Cent (muster747 ⟨0, 0, 0, 100, 0, 0⟩) = 900 ∧
    anspruch747Cent (muster747 ⟨0, 0, 0, 0, 100, 0⟩) = 900 ∧ anspruch747Cent (muster747 ⟨0, 0, 0, 0, 0, 100⟩) = 900 := by
  decide

/-- **Befund (§ 747 Satz 1, Grenze beidseitig, „bis zum Wert der Verlassenschaft“):** Reicht die Verlassenschaft genau oder mehr als der Bedarf, gilt der Bedarf; ist sie um einen Cent kleiner, gilt ihr Wert. -/
theorem anspruch747_grenze_verlassenschaft :
    anspruch747Cent ⟨1000, 1000, false, false, false, keineZufluesse⟩ = 1000 ∧
    anspruch747Cent ⟨1000, 999, false, false, false, keineZufluesse⟩ = 999 ∧
    anspruch747Cent ⟨1000, 1001, false, false, false, keineZufluesse⟩ = 1000 := by
  decide

/-- **Befund (§ 747 Satz 1, „solange er nicht wieder eine Ehe oder eingetragene Partnerschaft eingeht“, „außer in den Fällen der §§ 746 und 777“):** Mit neuer Ehe oder in einem Fall des § 746 oder § 777 besteht kein Anspruch nach § 747; ohne diese Umstände besteht er. -/
theorem anspruch747_neue_ehe_nichts :
    anspruch747Cent ⟨1000, 100000, true, false, false, keineZufluesse⟩ = 0 ∧
    anspruch747Cent ⟨1000, 100000, false, true, false, keineZufluesse⟩ = 0 ∧
    anspruch747Cent ⟨1000, 100000, false, false, true, keineZufluesse⟩ = 0 ∧
    anspruch747Cent ⟨1000, 100000, false, false, false, keineZufluesse⟩ = 1000 := by
  decide

/-- Wer schuldet den Unterhalt (§ 747 Satz 1)? -/
inductive Schuldner where
  /-- Die Verlassenschaft (vor der Einantwortung). -/
  | verlassenschaft
  /-- Die Erben (nach der Einantwortung). -/
  | erben
  deriving DecidableEq, Repr

/-- § 747 Satz 1: „gegen die Verlassenschaft und nach Einantwortung gegen die Erben“. -/
def schuldner747 (eingeantwortet : Bool) : Schuldner :=
  if eingeantwortet then .erben else .verlassenschaft

/-- **Befund (§ 747 Satz 1):** Vor der Einantwortung schuldet die Verlassenschaft, danach die Erben. -/
theorem schuldner747_phasen : schuldner747 false = .verlassenschaft ∧ schuldner747 true = .erben := by
  decide

/-- Anspruchsart, mit der der Unterhalt im Rang verglichen wird. -/
inductive Anspruchsart where
  /-- Vermächtnis. -/
  | vermaechtnis
  /-- Anspruch eines Erben. -/
  | erbe
  /-- Pflichtteilsanspruch. -/
  | pflichtteil
  deriving DecidableEq, Repr

/-- Lesarten zum Rang (siehe Spannungen). -/
inductive Lesart where
  /-- Wortlaut: § 747 nennt keinen Rang. -/
  | wortlaut
  /-- OGH RS0131314 (RS0015444 ist nicht modelliert, siehe Spannungen). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 747: Geht der Unterhaltsanspruch dem Anspruch der genannten Art vor? Der Wortlaut sagt dazu nichts (`offen`); die Rechtsprechung: vor Vermächtnissen und Erben (`ja`), nicht vor dem Pflichtteil (`nein`). -/
def geht747Vor (l : Lesart) : Anspruchsart → Wertung
  | .vermaechtnis => match l with | .wortlaut => offen | .rechtsprechung => ja
  | .erbe => match l with | .wortlaut => offen | .rechtsprechung => ja
  | .pflichtteil => match l with | .wortlaut => offen | .rechtsprechung => nein

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen bei jeder Anspruchsart auseinander. -/
theorem lesarten_747_weichen_ab (a : Anspruchsart) : geht747Vor .wortlaut a ≠ geht747Vor .rechtsprechung a := by
  cases a <;> decide

/-- **Befund (Rang, Spannung):** Alle sechs Werte: Wortlaut je `offen`; Rechtsprechung `ja` für Vermächtnis und Erbe, `nein` für den Pflichtteil. -/
theorem geht747Vor_tabelle :
    geht747Vor .wortlaut .vermaechtnis = offen ∧ geht747Vor .wortlaut .erbe = offen ∧ geht747Vor .wortlaut .pflichtteil = offen ∧
    geht747Vor .rechtsprechung .vermaechtnis = ja ∧ geht747Vor .rechtsprechung .erbe = ja ∧
    geht747Vor .rechtsprechung .pflichtteil = nein := by
  decide

/-- **Beispiele (§ 747, jeder Ausgang):** Verlassenschaft 100 000 Cent, Bedarf 1000 Cent: Anspruch 1000 Cent; Zuflüsse decken ihn nicht ganz: 400 Cent; neue Ehe: 0; Rang: Wortlaut `offen`, Rechtsprechung `ja` und `nein`. -/
theorem beispiele_747 :
    anspruch747Cent (muster747 keineZufluesse) = 1000 ∧ anspruch747Cent (muster747 ⟨0, 600, 0, 0, 0, 0⟩) = 400 ∧
    anspruch747Cent ⟨1000, 100000, true, false, false, keineZufluesse⟩ = 0 ∧
    geht747Vor .wortlaut .vermaechtnis = offen ∧ geht747Vor .rechtsprechung .vermaechtnis = ja ∧
    geht747Vor .rechtsprechung .pflichtteil = nein := by
  decide

/-! ## § 777: Notwendiger Unterhalt des Pflichtteilsberechtigten -/

/-- § 777: Hat ein Pflichtteilsberechtigter, der erbunwürdig oder enterbt worden ist, Anspruch auf den notwendigen Unterhalt? `some true` für einen Pflichtteilsberechtigten, der erbunwürdig oder enterbt ist; sonst trifft § 777 keine Aussage (`none`). -/
def anspruch777 (pflichtteilsberechtigt erbunwuerdigOderEnterbt : Bool) : Option Bool :=
  if pflichtteilsberechtigt && erbunwuerdigOderEnterbt then some true else none

/-- **Befund (§ 777):** Der Anspruch besteht genau dann (`some true`), wenn der Betroffene pflichtteilsberechtigt und erbunwürdig oder enterbt ist; sonst keine Aussage. -/
theorem anspruch777_gdw (p e : Bool) : anspruch777 p e = some true ↔ (p = true ∧ e = true) := by
  cases p <;> cases e <;> decide

/-- **Beispiele (§ 777, jeder Ausgang):** Pflichtteilsberechtigter und enterbt: Anspruch; nicht pflichtteilsberechtigt oder weder erbunwürdig noch enterbt: keine Aussage. -/
theorem beispiele_777 :
    anspruch777 true true = some true ∧ anspruch777 false true = none ∧ anspruch777 true false = none ∧
    anspruch777 false false = none := by
  decide

end AustrianLawLean.ABGB.ErbrechtUnterhalt
