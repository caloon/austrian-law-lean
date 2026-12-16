import AustrianLawLean.Grundlagen.Wertung

/-!
# Letztwillige Verfügung und ihre Auslegung (§§ 552, 553 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Neuntes Hauptstück „Gewillkürte Erbfolge“, I. Grundsätze: § 552 (`NOR40172834`, „Letztwillige Verfügung“), § 553 (`NOR40172835`, „Auslegung letztwilliger Verfügungen“). Die Aufhebung früherer Verfügungen und den Widerruf im Einzelnen enthält `ABGB.TestamentWiderruf`, die Form `ABGB.TestamentForm`, Vermächtnis und Testament `ABGB.TestamentVermaechtnis`; die Abgrenzung der Erbeinsetzung vom Vermächtnis (§ 535) steht in `ABGB.ErbrechtBegriffeTitel`. Die in § 553 letzter Satz genannten §§ 681 bis 683 sind nicht Teil dieses Pakets (nicht modelliert).

Zitate:
* **§ 552 Abs 1 ABGB:** „Mit einer letztwilligen Verfügung wird das Schicksal der künftigen Verlassenschaft auf den Todesfall geregelt. Eine letztwillige Verfügung kann jederzeit widerrufen werden.“
* **§ 552 Abs 2 ABGB:** „Wird über die Erbfolge verfügt, so liegt ein Testament vor. Es können aber auch sonstige letztwillige Verfügungen getroffen werden, insbesondere über Vermächtnisse, Auflagen oder die Einsetzung von Testamentsvollstreckern.“
* **§ 553 ABGB:** „Wörter sind nach ihrer gewöhnlichen Bedeutung auszulegen, außer der Verstorbene hat mit gewissen Ausdrücken einen besonderen Sinn verbunden. Maßgeblich ist der wahre Wille des Verstorbenen, der im Wortlaut der Verfügung zumindest angedeutet sein muss. Die Auslegung soll so erfolgen, dass der vom Verstorbenen angestrebte Erfolg eintritt und dass die letztwillige Verfügung als solche zumindest teilweise aufrecht bleiben kann. Die §§ 681 bis 683 sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 552 (44 Treffer, die ersten zehn gelesen, die übrigen 34 nicht abgefragt), § 553 (27 Treffer, die ersten zehn gelesen, die übrigen 17 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Die gelesenen Rechtssätze sind großteils vor dem ErbRÄG 2015 ergangen und zu den damaligen §§ 552, 553, 655 (alt) ergangen; ihre Übertragbarkeit auf den geltenden Wortlaut ist an den Rechtssätzen selbst nicht geprüft, ihre jüngsten Bestätigungen reichen bis 2025 und 2026.
* **§§ 552, 553, OGH RS0012372** (`ECLI:AT:OGH0002:1952:RS0012372`, zuletzt 2Ob197/25x, 2025): »Bei der Auslegung eines Testamentes sind sowohl mündliche Äußerungen als auch im Testament nicht bezogene Schriftstücke zu beachten. Die Auslegung muss im Testament irgendeinen, wenn auch noch so geringen Anhaltspunkt finden und darf nicht völlig dem unzweideutig ausgedrückten Willen gerade zuwiderlaufen.« Das Modell führt es als Andeutung (`willeWirkt`).
* **§§ 552, 553, OGH RS0012367** (`ECLI:AT:OGH0002:1977:RS0012367`, zuletzt 2018): »Die Auslegung der letztwilligen Erklärung findet ihre Grenze darin, dass einerseits eine noch so deutlich erwiesene Absicht des Erblassers unbeachtlich ist, wenn sie durch den Wortlaut der letztwilligen Verfügung nicht gedeckt wird, andererseits aber der Wortlaut nach dem Willen des Erblassers beurteilt werden muss.« Das Modell führt es als `ohne_andeutung_nie`.
* **§§ 552, 553, OGH RS0012342** (`ECLI:AT:OGH0002:1975:RS0012342`, zuletzt 2024): »Die durch den Inhalt der letztwilligen Verfügung zum Ausdruck gebrachte Absicht ist nach dem wahren Willen des Erklärenden zu beurteilen.« Weiter: Da bei letztwilligen Verfügungen nach Möglichkeit dem subjektiven Willen des Erklärenden entsprochen werden müsse, könne sich niemand darauf berufen, dass er auf den Wortlaut vertraut habe.
* **§§ 552, 553, OGH RS0012370** (`ECLI:AT:OGH0002:1973:RS0012370`, zuletzt 2025): »Eine letztwillige Verfügung ist immer so auszulegen, dass der vom Erblasser erstrebte Erfolg eintritt.« Das Modell führt es als `bevorzugteAuslegung` (zusammen mit dem Erhalt der Verfügung nach dem Wortlaut des § 553).
* **§§ 552, 553, OGH RS0012352** (`ECLI:AT:OGH0002:1984:RS0012352`, zuletzt 2024): »Maßgebend ist nicht der Wille des Testators schlechthin sondern nur sein gültig erklärter Wille, weil andernfalls die Formvorschriften umgangen würden.« Das Modell führt es durch die Andeutung im Wortlaut mit.
* **§§ 552, 553, OGH RS0012346** (`ECLI:AT:OGH0002:1977:RS0012346`, zuletzt 2018): Sei ein wirklicher Wille des Erblassers nicht zu ermitteln, weil der eingetretene Fall von ihm nicht bedacht wurde, so greife die hypothetische Auslegung Platz; ihre Aufgabe sei es zu ermitteln, was der Erblasser gewollt hätte, wenn er zur Zeit der Errichtung vorausschauend die Lage bedacht hätte. Siehe Spannungen.
* **§§ 552, 553, OGH RS0012340** (`ECLI:AT:OGH0002:1978:RS0012340`, zuletzt 2018): Die letztwillige Erklärung sei nicht die einzige Quelle der Auslegung, es seien auch außerhalb der Anordnung liegende Umstände aller Art, sonstige mündliche oder schriftliche Äußerungen sowie ausdrückliche oder konkludente Erklärungen des Erblassers heranzuziehen.
* **§§ 552, 553, OGH RS0043463** (`ECLI:AT:OGH0002:1952:RS0043463`, zuletzt 2024): »Die Auslegung einer letztwilligen Verfügung ist Rechtsfrage und Tatfrage.« Nicht modelliert.
* **§ 552, OGH RS0012364** (`ECLI:AT:OGH0002:1976:RS0012364`, zuletzt 5Ob131/15y, 2015): Eine Zusage letztwilliger Bedenkung sei als mit dem Grundsatz der Testierfreiheit in Widerspruch stehend unverbindlich. Nicht modelliert.
* **§ 553, OGH RS0014968, RS0012245, RS0012236, RS0012238, RS0012250, RS0012246, RS0012374** (je gelesen): Abgrenzung Testament oder Kodizill, Erbeinsetzung oder Vermächtnis; im Einzelnen `ABGB.ErbrechtBegriffeTitel`. **RS0012598** (gelesen): Auslegung nach dem wahren Willen des Erblassers, Erkenntnismittel auch andere Umstände als die Gewohnheiten. Nicht modelliert.

## Spannungen

### § 553: Auslegung eines vom Erblasser nicht bedachten Falls
**Art:** Ergänzung

**Wortlaut:** § 553 „Maßgeblich ist der wahre Wille des Verstorbenen, der im Wortlaut der Verfügung zumindest angedeutet sein muss.“ (`NOR40172835`)

**Rechtsprechung:** OGH RS0012346 (1Ob583/77, 1977; zuletzt 2018): Sei ein wirklicher Wille des Erblassers nicht zu ermitteln, weil der eingetretene Fall von ihm nicht bedacht wurde, so greife die hypothetische Auslegung Platz.

**Modell:** Der Wortlaut kennt nur den wahren Willen; ob bei einem nicht bedachten Fall ein hypothetischer Wille maßgeblich ist, sagt er nicht (`Lesart553.wortlaut` gibt `offen`). Die Rechtsprechung füllt die Lücke mit der hypothetischen Auslegung (`Lesart553.rechtsprechung` gibt `ja`). Die Lesarten gehen genau dann auseinander, wenn der Fall nicht bedacht wurde (`lesarten_553_weichen_ab`). Die Rechtssätze sind vor dem ErbRÄG 2015 ergangen; ob sie mit dem Wortlaut des geltenden § 553 verbunden bleiben, ist hier nicht geprüft.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 552 sagt „Mit einer letztwilligen Verfügung wird das Schicksal der künftigen Verlassenschaft auf den Todesfall geregelt“; was zur Verlassenschaft gehört, regelt § 531 (siehe `ABGB.ErbrechtBegriffeTitel`).
* § 552 sagt „jederzeit widerrufen“; die Formen und Wirkungen des Widerrufs regeln die §§ 713 ff (siehe `ABGB.TestamentWiderruf`), das Modell führt den Widerruf nicht (siehe Nicht modelliert).
* § 553 sagt „zumindest angedeutet“; wie schwach eine Andeutung sein darf, sagt der Wortlaut nicht, die Rechtsprechung nennt »irgendeinen, wenn auch noch so geringen Anhaltspunkt« (RS0012372). Das Modell nimmt die Andeutung als Wertung (Wertung) und entscheidet das Maß nicht.
* § 553 sagt „soll so erfolgen“; ob es eine bloße Sollvorschrift ist, die der Ermittlung des wahren Willens nachgeht (RS0012370 sagt „immer“), sagt der Wortlaut nicht. Das Modell nimmt den Vorrang als Auswahl unter mehreren möglichen Auslegungen. Welche von mehreren Auslegungen, die beides erfüllen, vorgeht, sagt der Wortlaut nicht; das Modell nimmt die erste in der Ordnung des Auslegenden.
* § 553 sagt „gewöhnliche Bedeutung“ und „besonderen Sinn“; was eine Bedeutung gewöhnlich macht, sagt der Wortlaut nicht.

## Befunde

* **§ 552 Abs 2: Wird über die Erbfolge verfügt, liegt ein Testament vor; sonst eine sonstige letztwillige Verfügung (`testament_gdw_erbfolge`).**
* **§ 553 Satz 1: Eine Bedeutung wird nach dem Maßstab gewöhnlich, außer ein besonderer Sinn ist verbunden (`bedeutungsmassstab_gdw`).**
* **§ 553 Satz 2: Der wahre Wille ist nur maßgeblich, wenn er im Wortlaut zumindest angedeutet ist; ohne Andeutung nie, auch bei noch so deutlich erwiesenem Willen (`wille_wirkt_gdw`, `ohne_andeutung_nie`).**
* **§ 553 Satz 3: Eine Auslegung erfüllt den Satz, wenn sie den angestrebten Erfolg herbeiführt und die Verfügung zumindest teilweise aufrecht lässt; unter mehreren solchen wird (nach der vom Auslegenden vorgegebenen Ordnung, die der Wortlaut nicht kennt) die erste gewählt; gibt es keine, wird keine gewählt (`satz3_erfuellt_gdw`, `bevorzugte_auslegung_wirksam`, `keine_wirksame_keine_wahl`).**
* **Nicht-Leerheit:** `beispiele_552`, `beispiele_553` erreichen jeden Ausgang.

**Annahmen:** (1) Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (2) Die Auslegungen eines Textes werden als geordnete Liste möglicher Lesarten mit den Angaben geführt, ob die Lesart den angestrebten Erfolg herbeiführt und ob sie die Verfügung zumindest teilweise aufrecht lässt; die Ordnung gibt der Auslegende vor („die erste“ ist eine Zutat des Modells, nicht des Gesetzes). (3) Die Lesart der Rechtsprechung zum nicht bedachten Fall ist auf die geltende Fassung nicht geprüft.

## Nicht modelliert

* § 552 Abs 1 Satz 2 („kann jederzeit widerrufen werden“): keine Rechenregel, denn „jederzeit“ nimmt dem Widerruf jede Abhängigkeit von einem Zeitpunkt; eine Funktion ohne Eingabe wäre nur eine Konstante. Die Voraussetzungen und Formen des Widerrufs stehen in `ABGB.TestamentWiderruf`. Ebenso Satz 1 von Abs 1 (Begriffsbestimmung der letztwilligen Verfügung). Die Testierfreiheit und die Unverbindlichkeit von Zusagen (RS0012364), Widerruf im Einzelnen (siehe `ABGB.TestamentWiderruf`), Form (siehe `ABGB.TestamentForm`).
* § 553: die Verweise auf die §§ 681 bis 683, Rechts- und Tatfrage der Auslegung (RS0043463), Beweismittel der Auslegung (RS0012340, RS0012598), die Abgrenzung Erbeinsetzung und Vermächtnis (siehe `ABGB.ErbrechtBegriffeTitel`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 552, 553 ABGB (letztwillige Verfügung, Auslegung), OGH RS0012372, RS0012367, RS0012346, RS0012370 | `testament_gdw_erbfolge`, `satz3_erfuellt_gdw`, `bedeutungsmassstab_gdw`, `wille_wirkt_gdw`, `ohne_andeutung_nie`, `bevorzugte_auslegung_wirksam`, `keine_wirksame_keine_wahl`

namespace AustrianLawLean.ABGB.LetztwilligeVerfuegungAuslegung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 552: Testament und sonstige letztwillige Verfügung -/

/-- Die Art der letztwilligen Verfügung nach § 552 Abs 2. -/
inductive Verfuegungsart where
  /-- Es wird über die Erbfolge verfügt (Testament). -/
  | testament
  /-- Eine sonstige letztwillige Verfügung (Vermächtnis, Auflage, Testamentsvollstrecker). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 552 Abs 2: Wird über die Erbfolge verfügt, liegt ein Testament vor, sonst eine sonstige letztwillige Verfügung. -/
def art (verfuegtUeberErbfolge : Bool) : Verfuegungsart :=
  if verfuegtUeberErbfolge then .testament else .sonstige

/-- **Befund (§ 552 Abs 2):** Die Verfügung ist ein Testament genau dann, wenn über die Erbfolge verfügt wird. -/
theorem testament_gdw_erbfolge (b : Bool) : art b = .testament ↔ b = true := by
  cases b <;> simp [art]

/-- **Beispiele (§ 552, jeder Ausgang):** Verfügung über die Erbfolge ist ein Testament, sonst eine sonstige. -/
theorem beispiele_552 :
    art true = .testament ∧ art false = .sonstige := by
  decide

/-! ## § 553: Auslegung -/

/-- Der Maßstab, nach dem ein Ausdruck verstanden wird (§ 553 Satz 1). -/
inductive Massstab where
  /-- Die gewöhnliche Bedeutung. -/
  | gewoehnlich
  /-- Der besondere Sinn, den der Verstorbene mit dem Ausdruck verbunden hat. -/
  | besondererSinn
  deriving DecidableEq, Repr

/-- § 553 Satz 1: Gewöhnliche Bedeutung, außer der Verstorbene hat einen besonderen Sinn verbunden. -/
def bedeutungsmassstab (besondererSinnVerbunden : Bool) : Massstab :=
  if besondererSinnVerbunden then .besondererSinn else .gewoehnlich

/-- **Befund (§ 553 Satz 1):** Der besondere Sinn gilt genau dann, wenn er verbunden wurde. -/
theorem bedeutungsmassstab_gdw (b : Bool) : bedeutungsmassstab b = .besondererSinn ↔ b = true := by
  cases b <;> simp [bedeutungsmassstab]

/-- § 553 Satz 2: Der wahre Wille ist maßgeblich (`ja`), wenn er feststeht und im Wortlaut zumindest angedeutet ist. -/
def willeWirkt (willeFeststeht angedeutet : Wertung) : Wertung := und willeFeststeht angedeutet

/-- **Befund (§ 553 Satz 2):** Der wahre Wille wirkt feststehend genau dann, wenn er feststeht und angedeutet ist. -/
theorem wille_wirkt_gdw (w a : Wertung) : willeWirkt w a = ja ↔ (w = ja ∧ a = ja) := by
  cases w <;> cases a <;> decide

/-- **Befund (§ 553 Satz 2, RS0012367, Grenze):** Ohne Andeutung im Wortlaut wirkt der Wille nie, wie deutlich auch immer er feststeht. -/
theorem ohne_andeutung_nie (w : Wertung) : willeWirkt w nein = nein := by
  cases w <;> decide

/-- **Befund (§ 553 Satz 2, Grenze beidseitig):** Mit der schwächsten feststehenden Andeutung wirkt ein feststehender Wille; ist die Andeutung oder der Wille nicht feststehend, bleibt es offen, fehlt eines von beiden, wirkt der Wille nicht. -/
theorem schwache_andeutung_genuegt :
    willeWirkt ja ja = ja ∧ willeWirkt ja offen = offen ∧ willeWirkt offen ja = offen ∧ willeWirkt nein ja = nein := by
  decide

/-- Lesarten zum nicht bedachten Fall (siehe Spannungen). -/
inductive Lesart553 where
  /-- Wortlaut: nur der wahre Wille. -/
  | wortlaut
  /-- OGH RS0012346: die hypothetische Auslegung greift Platz. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 553 samt RS0012346: Ist ein hypothetischer Wille für einen nicht bedachten Fall maßgeblich? Der Wortlaut sagt es nicht (`offen`), die Rechtsprechung bejaht es (`ja`). Wurde der Fall bedacht, kommt es auf den hypothetischen Willen nicht an (`nein`). -/
def hypothetischerWille (l : Lesart553) (fallNichtBedacht : Bool) : Wertung :=
  if fallNichtBedacht then
    match l with
    | .wortlaut => offen
    | .rechtsprechung => ja
  else nein

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau dann auseinander, wenn der Fall nicht bedacht wurde. -/
theorem lesarten_553_weichen_ab (b : Bool) :
    hypothetischerWille .wortlaut b ≠ hypothetischerWille .rechtsprechung b ↔ b = true := by
  cases b <;> decide

/-- Eine mögliche Auslegung: eine Nummer und die zwei Merkmale des § 553 Satz 3. Beide Angaben stehen für die Beurteilung des Auslegenden (Eingabe, als feststehend genommen). -/
structure Auslegung where
  /-- Eine Nummer zur Unterscheidung der Auslegungen. -/
  nr : Nat
  /-- Die Auslegung führt dazu, dass der vom Verstorbenen angestrebte Erfolg eintritt. -/
  fuehrtZumAngestrebtenErfolg : Bool
  /-- Die Auslegung lässt die letztwillige Verfügung als solche zumindest teilweise aufrecht bleiben. -/
  erhaeltVerfuegungTeilweise : Bool
  deriving DecidableEq, Repr

/-- § 553 Satz 3: Beide Merkmale der Auslegung treffen zu („dass der vom Verstorbenen angestrebte Erfolg eintritt und dass die letztwillige Verfügung als solche zumindest teilweise aufrecht bleiben kann“). -/
def Auslegung.erfuelltSatz3 (a : Auslegung) : Bool := a.fuehrtZumAngestrebtenErfolg && a.erhaeltVerfuegungTeilweise

/-- **Befund (§ 553 Satz 3):** Eine Auslegung erfüllt den Satz genau dann, wenn sie den angestrebten Erfolg herbeiführt und die Verfügung zumindest teilweise aufrecht lässt; eines allein genügt nicht. -/
theorem satz3_erfuellt_gdw (a : Auslegung) :
    a.erfuelltSatz3 = true ↔ (a.fuehrtZumAngestrebtenErfolg = true ∧ a.erhaeltVerfuegungTeilweise = true) := by
  unfold Auslegung.erfuelltSatz3
  simp

/-- § 553 Satz 3: Unter den möglichen Auslegungen wird die erste (in der vom Auslegenden vorgegebenen Ordnung; der Wortlaut sagt nichts über eine Reihenfolge) gewählt, die den Satz 3 erfüllt. -/
def bevorzugteAuslegung (kandidaten : List Auslegung) : Option Auslegung :=
  kandidaten.find? (·.erfuelltSatz3)

/-- **Befund (§ 553 Satz 3):** Gibt es eine Auslegung, die den Satz erfüllt, ist die gewählte eine solche und eine der Kandidaten. -/
theorem bevorzugte_auslegung_wirksam (ks : List Auslegung) (h : ∃ a ∈ ks, a.erfuelltSatz3 = true) :
    ∃ a, bevorzugteAuslegung ks = some a ∧ a.erfuelltSatz3 = true ∧ a ∈ ks := by
  unfold bevorzugteAuslegung
  have hs : (ks.find? (·.erfuelltSatz3)).isSome := by
    rw [List.find?_isSome]
    exact h
  cases hf : ks.find? (·.erfuelltSatz3) with
  | none => rw [hf] at hs; simp at hs
  | some a =>
    refine ⟨a, rfl, ?_, List.mem_of_find?_eq_some hf⟩
    exact List.find?_some hf

/-- **Befund (§ 553 Satz 3, Grenze):** Erfüllt keine Auslegung den Satz, wird keine gewählt. -/
theorem keine_wirksame_keine_wahl (ks : List Auslegung) (h : ∀ a ∈ ks, a.erfuelltSatz3 = false) :
    bevorzugteAuslegung ks = none := by
  unfold bevorzugteAuslegung
  rw [List.find?_eq_none]
  intro a ha
  simp [h a ha]

/-- **Beispiele (§ 553, jeder Ausgang):** Ohne Andeutung nie; Wille und Andeutung feststehend `ja`; offene Andeutung bei feststehendem Willen `offen`; hypothetischer Wille: Wortlaut `offen`, Rechtsprechung `ja`, bedachter Fall `nein`; die erste wirksame Auslegung wird gewählt, bei keiner wirksamen keine. -/
theorem beispiele_553 :
    willeWirkt ja nein = nein ∧ willeWirkt ja ja = ja ∧ willeWirkt ja offen = offen ∧
    hypothetischerWille .wortlaut true = offen ∧ hypothetischerWille .rechtsprechung true = ja ∧
    hypothetischerWille .rechtsprechung false = nein ∧
    bevorzugteAuslegung [⟨1, true, false⟩, ⟨2, true, true⟩, ⟨3, true, true⟩] = some ⟨2, true, true⟩ ∧
    bevorzugteAuslegung [⟨1, true, false⟩, ⟨2, false, true⟩] = none ∧ bevorzugteAuslegung [] = none ∧
    bedeutungsmassstab true = .besondererSinn ∧
    bedeutungsmassstab false = .gewoehnlich := by
  decide

end AustrianLawLean.ABGB.LetztwilligeVerfuegungAuslegung
