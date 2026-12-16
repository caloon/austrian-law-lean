import AustrianLawLean.Grundlagen.Wertung

/-!
# Geldentschädigung, Reisekosten und Gleichstellung der Mitglieder des Verfassungsgerichtshofes (§§ 4, 5a, 13b Abs 1 Satz 2 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 4 (`NOR40270774`), § 5a (`NOR40270775`),
§ 13b (`NOR40263283`, nur Abs 1 Satz 2).

Das Modul erfasst die Geldentschädigung in Prozenten (vH) des Ausgangsbetrages nach § 1 BezBegrBVG (180 vH, 160 vH, 90 vH), die Entschädigung
der Ersatzmitglieder je Sitzungstag (ein Zehntel der Monatsentschädigung eines weiteren Mitgliedes), die Gleichstellung des Vizepräsidenten
in der Doppelfunktion als Referent und des Leiters des Evidenzbüros mit einem ständigen Referenten, den Dienstwagen, die Gleichstellung mit
einem Bundesminister und einem Staatssekretär und den Anspruch auf Reisekostenvergütung der nicht in Wien wohnenden Mitglieder. Den Ausgangsbetrag
nennt der Paragraph nicht (er steht im Bundesverfassungsgesetz über die Begrenzung von Bezügen öffentlicher Funktionäre und wechselt); er ist
**Parameter**, die Beträge in den Beispielen sind nur Rechenbeispiele. Die Höchstgrenze des Gesamtbezuges (§ 5i) steht in
`AustrianLawLean.VfGG.Bezugsgrenze`, die Ruhebezüge (§§ 5b bis 5h) in `AustrianLawLean.VfGG.Ruhebezug`.

Zitate:
* **§ 4 VfGG:**
  * § 4 Abs 1 Satz 1: „Die Mitglieder des Verfassungsgerichtshofes erhalten eine Geldentschädigung, in einem Prozentsatz bezogen auf den Ausgangsbetrag des § 1 des Bundesverfassungsgesetzes über die Begrenzung von Bezügen öffentlicher Funktionäre, BGBl. I Nr. 64/1997, in folgender Höhe:“
  * § 4 Abs 1 Z 1: „der Präsident im Ausmaß von 180 vH,“
  * § 4 Abs 1 Z 2: „der Vizepräsident und die ständigen Referenten im Ausmaß von 160 vH,“
  * § 4 Abs 1 Z 3: „die übrigen Mitglieder im Ausmaß von 90 vH.“
  * § 4 Abs 1 Schlussteil: „Auf die Geldentschädigung ist § 4 des Bundesbezügegesetzes – BBezG, BGBl. I Nr. 64/1997, sinngemäß anzuwenden.“
  * § 4 Abs 2: „Bekleidet der Vizepräsident auch die Funktion eines ständigen Referenten, so erhält er für diese Funktion keine Entschädigung.“
  * § 4 Abs 3: „Ersatzmitglieder des Verfassungsgerichtshofes erhalten für jede Sitzung, an der sie teilgenommen haben, eine Entschädigung, die für jeden Sitzungstag ein Zehntel der für einen Monat entfallenden Entschädigung der in Abs. 1 Z 3 genannten Mitglieder beträgt.“
  * § 4 Abs 4: „Außer den Entschädigungen erhalten die Mitglieder des Verfassungsgerichtshofes Sonderzahlungen in sinngemäßer Anwendung der Bestimmungen der §§ 3 Abs. 3 und 7 Abs. 2 des Gehaltsgesetzes 1956, BGBl. Nr. 54/1956.“
  * § 4 Abs 5 Satz 1: „Dem Präsidenten gebührt ein Dienstwagen, der mit seinem Einverständnis auch dem Vizepräsidenten und den übrigen Mitgliedern des Verfassungsgerichtshofes für Dienstfahrten zur Verfügung zu stellen ist.“
  * § 4 Abs 5 Satz 2: „§ 9 Abs. 2 BBezG gilt.“
  * § 4 Abs 6: „Außer den Bezügen ist der Präsident einem Bundesminister, der Vizepräsident einem Staatssekretär, der mit der Besorgung bestimmter Aufgaben betraut ist, gleichgestellt.“
* **§ 5a VfGG:**
  * § 5a Satz 1: „Den nicht in Wien wohnenden Mitgliedern und Ersatzmitgliedern wird außer den im § 4 bestimmten Entschädigungen für jede Sitzung eine Vergütung der Reisekosten und überdies eine Vergütung der durch den Aufenthalt in Wien verursachten besonderen Kosten gewährt.“
  * § 5a Satz 2: „Das Ausmaß der Reisekosten und der durch den Aufenthalt in Wien verursachten besonderen Kosten wird von der Bundesregierung besonders geregelt.“
* **§ 13b VfGG:**
  * § 13b Abs 1 Satz 1: „Beim Verfassungsgerichtshof ist ein Evidenzbüro einzurichten.“
  * § 13b Abs 1 Satz 2: „Betraut der Präsident ein Mitglied des Verfassungsgerichtshofes mit der Leitung des Evidenzbüros, so ist jenes hinsichtlich der geldentschädigungs- und pensionsrechtlichen Ansprüche einem ständigen Referenten gleichgestellt.“
  * § 13b Abs 2: „Dem Evidenzbüro obliegt insbesondere die übersichtliche Erfassung der Erkenntnisse des Verfassungsgerichtshofes, im Bedarfsfall auch der Entscheidungen anderer oberster Gerichte und des einschlägigen Schrifttums.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 4, 5a und 13b VfGG ohne Treffer.
Das heißt nur, dass unter der Norm „VfGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem
Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat zu diesen Paragraphen keinen Treffer; die Rechtsprechung des VfGH und des VwGH
wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* § 4 Abs 3 spricht von „ein Zehntel der für einen Monat entfallenden Entschädigung“ und nennt keine Rundung auf Cent; das Modell rechnet in
  ganzen Cent mit Abrundung (Annahme) und zeigt die Rundung im Beispiel.
* § 4 Abs 2 sagt, dass der Vizepräsident für die Funktion des ständigen Referenten „keine Entschädigung“ erhält; weil beide Funktionen 160 vH
  tragen, ist der Betrag der des Vizepräsidenten allein und nicht die Summe beider Stufen (`vizepraesident_nicht_summe`); das Modell hat dafür keinen eigenen Parameter, weil ein Parameter „zugleich Referent“ nichts änderte.
* § 4 Abs 6 stellt den Präsidenten einem Bundesminister und den Vizepräsidenten einem Staatssekretär gleich, „außer den Bezügen“ (also nicht in der
  Entschädigung); für die anderen Mitglieder ist nichts bestimmt (`nichtGeregelt`).
* § 13b Abs 1 Satz 2 gleicht den Leiter des Evidenzbüros einem ständigen Referenten „hinsichtlich der geldentschädigungs- und pensionsrechtlichen
  Ansprüche“ an; das Modell setzt ihn für die Entschädigung mit 160 vH an, die pensionsrechtliche Seite steht in `AustrianLawLean.VfGG.Ruhebezug`.

## Befunde

* **Drei Stufen (`vh`):** Präsident 180 vH, Vizepräsident und ständige Referenten 160 vH, übrige Mitglieder 90 vH des Ausgangsbetrages
  (`vh_stufen`); die Stufen sind streng geordnet (`vh_geordnet`).
* **Der Betrag ist proportional zum Ausgangsbetrag (`entschaedigung`):** bei einem Ausgangsbetrag in ganzen Euro ohne Rundungsverlust (`entschaedigung_exakt`, ganze Euro).
* **Ersatzmitglieder erhalten nur für Sitzungstage (`ersatzmitgliedEntschaedigung`):** je Tag ein Zehntel der Monatsentschädigung eines weiteren
  Mitgliedes (90 vH); ohne Sitzungstag nichts, zehn Sitzungstage entsprechen (bei teilbarem Betrag) einer vollen Monatsentschädigung (`ersatz_zehn_tage`).
* **Der Dienstwagen steht dem Präsidenten zu, den anderen nur mit Einverständnis (`dienstwagen`):** Ohne Einverständnis sagt § 4 Abs 5 für sie nichts
  (`nichtGeregelt`), nicht „kein Anspruch“.
* **Reisekosten (`reisekostenAnspruch`):** Der Anspruch trifft nur nicht in Wien wohnende Mitglieder und Ersatzmitglieder; für in Wien Wohnende
  begründet § 5a keinen Anspruch (`keinAnspruchAusDieserBestimmung`). Das Ausmaß regelt die Bundesregierung, nicht das Gesetz.

**Annahmen:**

* Rundung der Beträge auf ganze Cent durch Abrunden (der Text nennt keine Rundung).
* Der Ausgangsbetrag (§ 1 BezBegrBVG) ist ein Parameter in Cent; sein Wert wird nicht festgeschrieben.

## Mutationstest

`tools/mutiere.py`: 32 Mutanten, 31 gültig, 30 getötet, 1 überlebt, 1 ungültig. Der Überlebende ersetzt in `entschaedigungVizepraesident` die Stufe des Vizepräsidenten durch die des ständigen Referenten; beide betragen nach § 4 Abs 1 160 vH, der Mutant ist gleichwertig (§ 4 Abs 2 sagt gerade, dass die Referentenfunktion nichts hinzufügt). `vh_geordnet` hat keinen brechenden Mutanten, weil die Mutationen der Stufen von `vh` deren Ordnung nicht verletzen; die Werte selbst sichert `vh_stufen`.

## Nicht modelliert

* @nicht-modelliert p4/abs1/s1: Verweisung auf § 4 BBezG (sinngemäß) ohne eigenen Inhalt im VfGG; das Bundesbezügegesetz ist nicht Teil dieses Pakets.
* @nicht-modelliert p4/abs4: Verweisung auf die Sonderzahlungen nach §§ 3 Abs 3 und 7 Abs 2 GehG (sinngemäß); Höhe und Zeitpunkt stehen dort.
* @nicht-modelliert p4/abs5/satz2: Verweisung auf § 9 Abs 2 BBezG; der Inhalt steht im Bundesbezügegesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5a, 13b Abs 1 Satz 2 VfGG (Entschädigung in Hundertsteln der Bezugsgrundlage, Ersatzmitglieder, Gleichstellung, Dienstwagen, Reisekosten) | `vh_geordnet`, `entschaedigung_exakt`, `ersatz_rundung`

namespace AustrianLawLean.VfGG.Geldentschaedigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Funktionen, nach denen die Entschädigung gestaffelt ist (§ 4 Abs 1). -/
inductive Funktion where
  /-- Der Präsident. -/
  | praesident
  /-- Der Vizepräsident. -/
  | vizepraesident
  /-- Ein ständiger Referent. -/
  | staendigerReferent
  /-- Ein Mitglied, dem der Präsident die Leitung des Evidenzbüros übertragen hat (§ 13b Abs 1 Satz 2). -/
  | leiterEvidenzbuero
  /-- Ein übriges Mitglied. -/
  | uebrigesMitglied
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1 Z 1 bis 3 und § 13b Abs 1 Satz 2:** Prozent (vH) des Ausgangsbetrages: Präsident 180, Vizepräsident und ständige Referenten 160, übrige
Mitglieder 90. Der Leiter des Evidenzbüros ist hinsichtlich der Geldentschädigung einem ständigen Referenten gleichgestellt (160).
@key p4/abs1/satz1
@key p4/abs1/z1
@key p4/abs1/z2
@key p4/abs1/z3
@key p13b/abs1/satz2 -/
def vh : Funktion → Nat
  | .praesident => 180
  | .vizepraesident => 160
  | .staendigerReferent => 160
  | .leiterEvidenzbuero => 160
  | .uebrigesMitglied => 90

/-- Die Geldentschädigung je Monat in Cent: `vh` Prozent des Ausgangsbetrages (in Cent), abgerundet auf ganze Cent (Annahme). -/
def entschaedigung (f : Funktion) (ausgangsbetragCent : Nat) : Nat := ausgangsbetragCent * vh f / 100

/-- **§ 4 Abs 2:** Bekleidet der Vizepräsident auch die Funktion eines ständigen Referenten, erhält er für diese Funktion keine Entschädigung: Er
bekommt die Entschädigung des Vizepräsidenten, nicht die Summe beider Stufen.
@key p4/abs2 -/
def entschaedigungVizepraesident (ausgangsbetragCent : Nat) : Nat := entschaedigung .vizepraesident ausgangsbetragCent

/-- **§ 4 Abs 3:** Ersatzmitglieder erhalten für jede Sitzung, an der sie teilgenommen haben, für jeden Sitzungstag ein Zehntel der für einen
Monat entfallenden Entschädigung der übrigen Mitglieder (Abs 1 Z 3).
@key p4/abs3 -/
def ersatzmitgliedEntschaedigung (ausgangsbetragCent sitzungstage : Nat) : Nat :=
  sitzungstage * (entschaedigung .uebrigesMitglied ausgangsbetragCent / 10)

/-- Wer sonst gleichgestellt ist (§ 4 Abs 6, „außer den Bezügen“). -/
inductive Gleichstellung where
  /-- Einem Bundesminister. -/
  | bundesminister
  /-- Einem Staatssekretär, der mit der Besorgung bestimmter Aufgaben betraut ist. -/
  | staatssekretaer
  /-- Der Text bestimmt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 4 Abs 6:** Außer den Bezügen ist der Präsident einem Bundesminister, der Vizepräsident einem Staatssekretär, der mit der Besorgung bestimmter
Aufgaben betraut ist, gleichgestellt. Für alle anderen Funktionen sagt der Absatz nichts.
@key p4/abs6 -/
def gleichgestellt : Funktion → Gleichstellung
  | .praesident => .bundesminister
  | .vizepraesident => .staatssekretaer
  | _ => .nichtGeregelt

/-- Der Anspruch auf einen Dienstwagen. -/
inductive Dienstwagen where
  /-- Dem Präsidenten gebührt der Dienstwagen. -/
  | gebuehrt
  /-- Mit Einverständnis des Präsidenten ist er zur Verfügung zu stellen (nur für Dienstfahrten). -/
  | zurVerfuegungMitEinverstaendnis
  /-- Der Text sagt für diesen Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 4 Abs 5 Satz 1:** Dem Präsidenten gebührt ein Dienstwagen; er ist mit seinem Einverständnis auch dem Vizepräsidenten und den übrigen Mitgliedern
für Dienstfahrten zur Verfügung zu stellen. Ohne Einverständnis des Präsidenten sagt der Satz für die anderen nichts.
@key p4/abs5/satz1 -/
def dienstwagen (f : Funktion) (einverstaendnisPraesident : Bool) : Dienstwagen :=
  match f with
  | .praesident => .gebuehrt
  | _ => if einverstaendnisPraesident then .zurVerfuegungMitEinverstaendnis else .nichtGeregelt

/-- Der Anspruch aus § 5a. -/
inductive Reisekosten where
  /-- Vergütung der Reisekosten je Sitzung und der besonderen Aufenthaltskosten in Wien. -/
  | verguetung
  /-- § 5a begründet keinen Anspruch (kein Ausspruch, dass anderswo keiner besteht). -/
  | keinAnspruchAusDieserBestimmung
  deriving DecidableEq, Repr

/-- **§ 5a Satz 1:** Den nicht in Wien wohnenden Mitgliedern und Ersatzmitgliedern wird außer den Entschädigungen nach § 4 für jede Sitzung eine Vergütung
der Reisekosten und der durch den Aufenthalt in Wien verursachten besonderen Kosten gewährt. Das Ausmaß regelt die Bundesregierung (Satz 2), nicht das Gesetz.
@key p5a/t1/satz1
@key p5a/t1/satz2 -/
def reisekostenAnspruch (wohntInWien : Bool) : Reisekosten :=
  if wohntInWien then .keinAnspruchAusDieserBestimmung else .verguetung

/-! ## Sätze und Beispiele -/

/-- Die Stufen und ihre Reihenfolge. -/
theorem vh_stufen :
    vh .praesident = 180 ∧ vh .vizepraesident = 160 ∧ vh .staendigerReferent = 160 ∧ vh .leiterEvidenzbuero = 160 ∧
    vh .uebrigesMitglied = 90 := by decide

/-- Streng geordnet: Präsident vor Vizepräsident und Referent vor übrigem Mitglied. -/
theorem vh_geordnet : vh .uebrigesMitglied < vh .staendigerReferent ∧ vh .staendigerReferent < vh .praesident := by decide

/-- Ein Rechenbeispiel (Ausgangsbetrag 1 000 000 Cent, nur ein Beispiel): 1 800 000, 1 600 000 und 900 000 Cent. -/
theorem entschaedigung_beispiel :
    entschaedigung .praesident 1000000 = 1800000 ∧ entschaedigung .vizepraesident 1000000 = 1600000 ∧
    entschaedigung .staendigerReferent 1000000 = 1600000 ∧ entschaedigung .leiterEvidenzbuero 1000000 = 1600000 ∧
    entschaedigung .uebrigesMitglied 1000000 = 900000 := by decide

/-- Ohne Rundungsverlust, wenn der Ausgangsbetrag ein Vielfaches von 100 Cent ist: Die Entschädigung ist dann genau `vh` Prozent. -/
theorem entschaedigung_exakt (a : Nat) (f : Funktion) : entschaedigung f (100 * a) = a * vh f := by
  unfold entschaedigung
  rw [Nat.mul_assoc]
  exact Nat.mul_div_cancel_left _ (by decide)

/-- Der Leiter des Evidenzbüros erhält dieselbe Entschädigung wie ein ständiger Referent. -/
theorem evidenzbuero_wie_referent (a : Nat) :
    entschaedigung .leiterEvidenzbuero a = entschaedigung .staendigerReferent a := rfl

/-- Die Entschädigung des Vizepräsidenten ist die seiner Stufe: bei 1 000 000 Cent Ausgangsbetrag 1 600 000 Cent, die des Präsidenten 1 800 000 Cent. -/
theorem vizepraesident_betrag :
    entschaedigungVizepraesident 1000000 = 1600000 ∧ entschaedigung .praesident 1000000 = 1800000 := by decide

/-- Der Vizepräsident erhält als zugleich ständiger Referent nichts zusätzlich: Seine Entschädigung ist echt kleiner als die Summe beider Stufen (sobald der
Ausgangsbetrag mindestens 1 Cent beträgt) und gleich der des Vizepräsidenten allein. -/
theorem vizepraesident_nicht_summe (a : Nat) (h : 1 ≤ a) :
    entschaedigungVizepraesident a < entschaedigung .vizepraesident a + entschaedigung .staendigerReferent a := by
  simp only [entschaedigungVizepraesident, entschaedigung, vh]
  omega

/-- Ersatzmitglieder: Beispiel 1 000 000 Cent Ausgangsbetrag, Monatsentschädigung 900 000, je Sitzungstag 90 000; fünf Tage 450 000; null Tage nichts. -/
theorem ersatz_beispiele :
    ersatzmitgliedEntschaedigung 1000000 1 = 90000 ∧ ersatzmitgliedEntschaedigung 1000000 5 = 450000 ∧
    ersatzmitgliedEntschaedigung 1000000 0 = 0 ∧ ersatzmitgliedEntschaedigung 1000000 10 = entschaedigung .uebrigesMitglied 1000000 := by
  decide

/-- Rundung: Bei 1 Cent Ausgangsbetrag ist die Monatsentschädigung abgerundet 0 Cent und jeder Tag 0 Cent (Annahme zur Abrundung). -/
theorem ersatz_rundung : entschaedigung .uebrigesMitglied 1 = 0 ∧ ersatzmitgliedEntschaedigung 1 30 = 0 := by decide

/-- Gleichstellung: Alle Funktionen. -/
theorem gleichstellung_beispiele :
    gleichgestellt .praesident = .bundesminister ∧ gleichgestellt .vizepraesident = .staatssekretaer ∧
    gleichgestellt .staendigerReferent = .nichtGeregelt ∧ gleichgestellt .leiterEvidenzbuero = .nichtGeregelt ∧
    gleichgestellt .uebrigesMitglied = .nichtGeregelt := by decide

/-- Dienstwagen: Der Präsident immer; die anderen nur mit Einverständnis, sonst nicht geregelt (nie „kein Anspruch“). -/
theorem dienstwagen_beispiele :
    dienstwagen .praesident false = .gebuehrt ∧ dienstwagen .praesident true = .gebuehrt ∧
    dienstwagen .vizepraesident true = .zurVerfuegungMitEinverstaendnis ∧ dienstwagen .vizepraesident false = .nichtGeregelt ∧
    dienstwagen .uebrigesMitglied true = .zurVerfuegungMitEinverstaendnis ∧ dienstwagen .uebrigesMitglied false = .nichtGeregelt := by
  decide

/-- Reisekosten: nur nicht in Wien Wohnende. -/
theorem reisekosten_beispiele :
    reisekostenAnspruch false = .verguetung ∧ reisekostenAnspruch true = .keinAnspruchAusDieserBestimmung := by decide

end AustrianLawLean.VfGG.Geldentschaedigung
