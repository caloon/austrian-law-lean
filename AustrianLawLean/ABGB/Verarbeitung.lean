import AustrianLawLean.Grundlagen.Wertung

/-!
# Künstlicher Zuwachs: Verarbeitung, Vereinigung, Vermengung, Ausbesserung (§§ 414 bis 416 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück, Vierter Abschnitt „II. Künstlicher Zuwachs durch Verarbeitung oder Vereinigung überhaupt“: § 414 (`NOR12018142`), § 415 (`NOR12018143`) und § 416 (`NOR12018144`), alle unverändert seit 1. Jänner 1812. Die Mengenvindikation bei vermengten Sachen (§ 371) steht in `ABGB.EigentumsklageBeweis`, der Bau auf fremdem Grund (§§ 417 bis 420) in `ABGB.BauAufFremdem`.

Zitate:
* **§ 414 ABGB:** „Wer fremde Sachen verarbeitet; wer sie mit den seinigen vereinigt, vermengt, oder vermischt, erhält dadurch noch keinen Anspruch auf das fremde Eigenthum.“
* **§ 415 ABGB:** „Können dergleichen verarbeitete Sachen in ihren vorigen Stand zurückgebracht; vereinigte, vermengte oder vermischte Sachen wieder abgesondert werden; so wird einem jeden Eigenthümer das Seinige zurückgestellet, und demjenigen Schadloshaltung geleistet, dem sie gebührt. Ist die Zurücksetzung in den vorigen Stand, oder die Absonderung nicht möglich, so wird die Sache den Theilnehmern gemein; doch steht demjenigen, mit dessen Sache der Andere durch Verschulden die Vereinigung vorgenommen hat, die Wahl frey, ob er den ganzen Gegenstand gegen Ersatz der Verbesserung behalten, oder ihn dem Andern ebenfalls gegen Vergütung überlassen wolle. Der Schuld tragende Theilnehmer wird nach Beschaffenheit seiner redlichen oder unredlichen Absicht behandelt. Kann aber keinem Theile ein Verschulden beygemessen werden, so bleibt dem, dessen Antheil mehr werth ist, die Auswahl vorbehalten.“
* **§ 416 ABGB:** „Werden fremde Materialien nur zur Ausbesserung einer Sache verwendet, so fällt die fremde Materie dem Eigenthümer der Hauptsache zu, und dieser ist verbunden, nach Beschaffenheit seines redlichen oder unredlichen Verfahrens, dem vorigen Eigenthümer der verbrauchten Materialien den Werth derselben zu bezahlen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 414 (13 Treffer, die ersten zehn gelesen), § 415 (30 Treffer, die ersten zehn gelesen), § 416 (6 Treffer, alle gelesen). Nicht gelesen: die weiteren Treffer zu den §§ 414 und 415, VwGH und VfGH.
* **§§ 414 ff, OGH RS0011060** (`ECLI:AT:OGH0002:1976:RS0011060`, 4 Ob 525/76) und **RS0112653** (`ECLI:AT:OGH0002:1999:RS0112653`, 1 Ob 49/99h): »Die Bestimmungen der §§ 414 ff ABGB sind unmittelbar nur auf die zufällige, ohne Wissen und Willen der Eigentümer geschehene Verarbeitung oder Vereinigung von Sachen anzuwenden, während bei einer vom Eigentümer gestatteten Verarbeitung grundsätzlich die Parteienvereinbarung maßgebend ist. Liegt eine sachenrechtlich wirksame Vereinbarung nicht vor, werden die gesetzlichen Verarbeitungsregeln analog herangezogen.« Siehe Spannungen. **RS0011063:** Die Regeln der §§ 414 ff seien nicht zwingend und fänden keine Anwendung, wenn die tatsächlichen Verhältnisse auf einen zwischen den Partnern abgeschlossenen Vertrag zurückzuführen sind. **RS0112649:** Die Verarbeitungsregeln würden auch durch ein besonderes gesetzliches Rechtsverhältnis (hier § 483 ABGB) ganz oder teilweise verdrängt.
* **RS0011061** (`ECLI:AT:OGH0002:1976:RS0011061`, zuletzt 6 Ob 208/13a): »Wenn die Parteien nichts anderes vereinbaren, entsteht bei Verarbeitung einer unter Eigentumsvorbehalt gelieferten Sache - von den nach § 416 ABGB zu beurteilenden Fällen abgesehen - Miteigentum des Lieferanten und des Verarbeiters im Verhältnis der beiderseitigen Wertanteile im Zeitpunkt der Verarbeitung.« Nicht modelliert (Eigentumsvorbehalt, Wertanteile). **RS0003418:** Die Wertanteile könnten nicht nach §§ 249 ff EO gepfändet werden, sondern nur nach § 331 EO. **RS0011068:** Die Abgrenzung der Verarbeitung vom rechtlichen Untergang durch Verbrauch erfolge im Einzelfall nach der Verkehrsauffassung. **RS0013378:** Ein vom Unternehmer angeliefertes und verarbeitetes Material, das mit der Hauptsache so eng verbunden werde, dass es nur durch eine unwirtschaftliche Vorgangsweise wieder abgesondert werden könnte, werde unselbständiger, sonderrechtsunfähiger Bestandteil. **RS0011064:** Der Unternehmer, der eine bewegliche Sache aus seinem Stoff hergestellt hat, sei Eigentümer der neuen Sache und müsse das Eigentum vertraglich übertragen. **RS0011065, RS0009737:** Urkunden und Fotokopien (bei RS0011065: keine Verarbeitung im Sinn der §§ 414 ff). Diese Rechtssätze sind gelesen und nicht modelliert.
* **§ 415, OGH RS0010926** (`ECLI:AT:OGH0002:1978:RS0010926`) und **RS0010944, RS0010924, RS0010927, RS0011077:** Mengenvindikation: »§ 415 ABGB gewährt im Falle einer Vermengung abgegrenzter, von anderen deutlich unterscheidbarer Mengen gleichartiger Sachen, zB von Geld, verschiedener Eigentümer jedem Eigentümer eine Eigentumsklage auf die bestimmte, von ihm stammende Menge […], die auf die Abtrennung eines entsprechenden Teils des Gemenges gerichtet ist, während § 371 ABGB im Falle einer Vermengung, nach der eine solche Abgrenzung und deutliche Unterscheidung nicht mehr möglich ist, […] die Eigentumsklage ausschließt.« Das ist der Fall des § 415 Satz 1 (Absonderung möglich); er wird bei `ABGB.EigentumsklageBeweis` (§ 371) abgebildet und hier nicht doppelt modelliert. **RS0012015:** Der Motor sei Nebensache des Kraftwagens; der Eigentümer der Hauptsache erwerbe durch Einbau eines fremden Motors auch das Eigentum am Motor (zu § 416 und § 415). **RS0011077:** Mengeneigentum (§ 415) sei vom Bruchteilseigentum der §§ 825 ff zu unterscheiden. **RS0105500, RS0112650:** Superädifikat und Tunneldienstbarkeit, nicht verwertet.
* **§ 416, OGH RS0108396** (`ECLI:AT:OGH0002:1997:RS0108396`, 2 Ob 210/97i): »Wenngleich das Gesetz zwar ausdrücklich nur von der Ausbesserung einer Sache mit fremden Materialien spricht, muß die Regelung wegen Gleichheit des gesetzgeberischen Grundes auch in den anderen Fällen der Vereinigung von Hauptsachen und Nebensachen Geltung haben.« Siehe Spannungen. **RS0108464:** Überbaut der Eigentümer die Grenze zweier eigener Grundstücke, wachse die überbaute Fläche dem Hauptteil zu (Grenzkataster, § 44 VermG). **RS0011044:** zur Überbaueigenschaft bei Miteigentum (§ 418, siehe `ABGB.BauAufFremdem`).

## Spannungen

### §§ 414 ff: Die gesetzlichen Verarbeitungsregeln gelten nach der Rechtsprechung unmittelbar nur bei zufälliger Verarbeitung
**Art:** Einschränkung

**Wortlaut:** § 414 „Wer fremde Sachen verarbeitet; wer sie mit den seinigen vereinigt, vermengt, oder vermischt, erhält dadurch noch keinen Anspruch auf das fremde Eigenthum.“ (`NOR12018142`) Der Wortlaut unterscheidet nicht nach Wissen und Willen der Eigentümer.

**Rechtsprechung:** OGH RS0011060, RS0112653: »Die Bestimmungen der §§ 414 ff ABGB sind unmittelbar nur auf die zufällige, ohne Wissen und Willen der Eigentümer geschehene Verarbeitung oder Vereinigung von Sachen anzuwenden, während bei einer vom Eigentümer gestatteten Verarbeitung grundsätzlich die Parteienvereinbarung maßgebend ist.«

**Modell:** `massgeblich414` hat zwei Lesarten (`Lesart414`). Nach dem Wortlaut gelten die gesetzlichen Regeln unmittelbar. Nach der Rechtsprechung gilt bei gestatteter Verarbeitung die Parteienvereinbarung (wenn sie sachenrechtlich wirksam ist), sonst werden die gesetzlichen Regeln analog herangezogen. Die Lesarten gehen genau dann auseinander, wenn die Verarbeitung gestattet war (`lesarten414_weichen_ab_gdw`).

### § 416: Die Regel gilt nach der Rechtsprechung für jede Vereinigung von Haupt- und Nebensache
**Art:** Analogie

**Wortlaut:** § 416 „Werden fremde Materialien nur zur Ausbesserung einer Sache verwendet […]“ (`NOR12018144`).

**Rechtsprechung:** OGH RS0108396: »Wenngleich das Gesetz zwar ausdrücklich nur von der Ausbesserung einer Sache mit fremden Materialien spricht, muß die Regelung wegen Gleichheit des gesetzgeberischen Grundes auch in den anderen Fällen der Vereinigung von Hauptsachen und Nebensachen Geltung haben.«

**Modell:** `anwendbar416` hat zwei Lesarten (`Lesart416`). Nach dem Wortlaut gilt § 416 nur bei Ausbesserung; nach der Rechtsprechung auch bei sonstiger Vereinigung von Haupt- und Nebensache, nicht bei gleichrangigen Sachen (dafür gilt § 415). Die Lesarten gehen genau dann auseinander, wenn eine Haupt- und Nebensache sonst vereinigt wurden (`lesarten416_weichen_ab_gdw`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 415 „durch Verschulden“: Wer „Verschulden“ hat und in welchem Maß (leichte oder grobe Fahrlässigkeit, Vorsatz), sagt der Wortlaut nicht; das Modell nimmt das Ergebnis der Beurteilung als Eingabe (`Verschulden415`).
* § 415 „Verschulden“ beider Teilnehmer: Der Wortlaut regelt weder, wer wählt, noch dass die Wahl entfällt; das Modell führt den Ausgang „Wahl nicht geregelt“ (`Folge415.gemeinWahlNichtGeregelt`).
* § 415 „dem, dessen Antheil mehr werth ist“: Bei gleich hohem Wert der Anteile nennt der Wortlaut niemanden; das Modell führt „Wahl nicht geregelt“. Wie der Wert zu ermitteln ist (Zeitpunkt, Maßstab), sagt der Wortlaut nicht; das Modell nimmt die Werte als Eingabe.
* § 415 „nach Beschaffenheit seiner redlichen oder unredlichen Absicht“: Wie sich die Redlichkeit auf die Behandlung des Schuldigen auswirkt (etwa auf die Höhe der Vergütung), sagt der Wortlaut nicht; das Modell lässt dies offen (Nicht modelliert).
* § 416 „nach Beschaffenheit seines redlichen oder unredlichen Verfahrens“: Wie sich das Verfahren des Hauptsacheneigentümers auf den „Werth“ auswirkt (etwa Verkehrswert oder Wert in der Hand des Eigentümers), sagt der Wortlaut nicht; das Modell führt nur den Grundbetrag (`wertersatzGrundbetrag416`).
* § 416 „nur zur Ausbesserung“: Wann etwas nur der Ausbesserung dient und nicht eine neue Sache entsteht, sagt der Wortlaut nicht; das Modell nimmt die Einordnung als Eingabe (`Verbindung416`).

## Befunde

* **§ 414: Das Verarbeiten, Vereinigen, Vermengen oder Vermischen fremder Sachen gibt für sich allein keinen Anspruch auf fremdes Eigentum (`anspruchAllein414`, `kein_anspruch_allein`).**
* **§ 415 Satz 1: Sind die Sachen in den vorigen Stand zurückzubringen oder abzusondern, erhält jeder das Seinige zurück (und Schadloshaltung) (`folge415`, `trennbar_rueckgabe`).**
* **§ 415 Satz 2 bis 5: Ist das nicht möglich, werden die Sachen gemeinsames Eigentum; gewählt wird von demjenigen, mit dessen Sache der andere durch Verschulden vereinigt hat, sonst vom Teilnehmer mit dem höheren Anteilswert (`folge415`, `wahl_beim_opfer`, `verschulden_geht_vor_wert`, `ohne_verschulden_hoeherer_wert`, `gleichstand_nicht_geregelt`, `beidseitiges_verschulden_nicht_geregelt`).**
* **§ 416: Bei bloßer Ausbesserung fällt die fremde Materie dem Eigentümer der Hauptsache zu; er schuldet den Wert (`anwendbar416`, `wertersatzGrundbetrag416`, `ausbesserung_immer`, `gleichrangig_nie`, `lesarten416_weichen_ab_gdw`).**

**Annahmen:** (1) „Trennbar“, „Verschulden“, die Einordnung als Ausbesserung oder Hauptsache und die Wertanteile sind Tatsachen oder Ergebnisse der Beurteilung und kommen als Eingabe; sie sind nicht aus dem Gesetz abgeleitet. (2) Die Wertanteile in § 415 werden in Cent als natürliche Zahlen geführt; der Wert wird nicht bestimmt. (3) Im Fall des Verschuldens beider (der Wortlaut sagt dazu nichts) und bei Wertgleichstand führt das Modell keinen Wahlberechtigten.

## Nicht modelliert

* Die Höhe der Schadloshaltung und Vergütung in § 415, die Behandlung nach redlicher oder unredlicher Absicht (§ 415 Satz 4), die Miteigentumsanteile nach Wertanteilen (RS0011061), der Eigentumsvorbehalt, die Pfändung der Wertanteile (RS0003418), die Abgrenzung vom Verbrauch (RS0011068), Bestandteile (RS0013378), Urkunden und Fotokopien (RS0011065, RS0009737), die Mengenvindikation (siehe `ABGB.EigentumsklageBeweis`), die Berichtigung des Grenzkatasters (RS0108464) und die Redlichkeit im Verfahren nach § 416.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 414 bis 416 ABGB (Verarbeitung, Vereinigung, Vermengung, Ausbesserung), OGH RS0011060, RS0112653, RS0108396 | `kein_anspruch_allein`, `lesarten414_weichen_ab_gdw`, `trennbar_rueckgabe`, `wahl_beim_opfer`, `ohne_verschulden_hoeherer_wert`, `gleichstand_nicht_geregelt`, `lesarten416_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.Verarbeitung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 414: Grundsatz -/

/-- Die Vorgänge des § 414. -/
inductive Vorgang414 where
  /-- Verarbeiten. -/
  | verarbeiten
  /-- Vereinigen. -/
  | vereinigen
  /-- Vermengen. -/
  | vermengen
  /-- Vermischen. -/
  | vermischen
  deriving DecidableEq, Repr

/-- § 414: Gibt der Vorgang für sich allein einen Anspruch auf das fremde Eigentum? Nein, in keinem der vier Fälle („noch keinen Anspruch“); ein Anspruch kann sich nur aus den §§ 415 und 416 ergeben. -/
def anspruchAllein414 (_v : Vorgang414) : Bool := false

/-- **Befund (§ 414 „noch keinen Anspruch“):** Kein Vorgang gibt allein einen Anspruch auf das fremde Eigentum. -/
theorem kein_anspruch_allein (v : Vorgang414) : anspruchAllein414 v = false := rfl

/-- Was für die Sachlage maßgeblich ist (siehe Spannungen im Dateikopf). -/
inductive Massgeblich414 where
  /-- Die gesetzlichen Regeln unmittelbar (zufällige, ungestattete Verarbeitung). -/
  | gesetzUnmittelbar
  /-- Die gesetzlichen Regeln analog (gestattete Verarbeitung ohne wirksame Vereinbarung). -/
  | gesetzAnalog
  /-- Die Parteienvereinbarung (gestattete Verarbeitung mit wirksamer Vereinbarung). -/
  | vereinbarung
  deriving DecidableEq, Repr

/-- Die Lesarten zu §§ 414 ff (siehe Spannungen im Dateikopf). -/
inductive Lesart414 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0011060 und RS0112653. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- §§ 414 ff mit RS0011060 und RS0112653: Was ist maßgeblich? `gestattet`: Der Eigentümer hat die Verarbeitung gestattet (also nicht zufällig und ohne Wissen und Willen); `wirksameVereinbarung`: Es gibt eine sachenrechtlich wirksame Vereinbarung. -/
def massgeblich414 (l : Lesart414) (gestattet wirksameVereinbarung : Bool) : Massgeblich414 :=
  match l with
  | .wortlaut => .gesetzUnmittelbar
  | .rechtsprechung =>
    if gestattet then (if wirksameVereinbarung then .vereinbarung else .gesetzAnalog) else .gesetzUnmittelbar

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen genau dann auseinander, wenn die Verarbeitung gestattet war. -/
theorem lesarten414_weichen_ab_gdw (g w : Bool) :
    massgeblich414 .wortlaut g w ≠ massgeblich414 .rechtsprechung g w ↔ g = true := by
  cases g <;> cases w <;> decide

/-! ## § 415: Verarbeitung und Vereinigung gleichrangiger Sachen -/

/-- Die Teilnehmer an der Vereinigung (zwei Eigentümer). -/
inductive Teilnehmer415 where
  /-- Der erste Teilnehmer. -/
  | a
  /-- Der zweite Teilnehmer. -/
  | b
  deriving DecidableEq, Repr

/-- Der andere Teilnehmer. -/
def Teilnehmer415.andere : Teilnehmer415 → Teilnehmer415
  | .a => .b
  | .b => .a

/-- Wer die Vereinigung durch Verschulden vorgenommen hat (§ 415 Satz 3). -/
inductive Verschulden415 where
  /-- Keinem Teil ist ein Verschulden beizumessen (Satz 5). -/
  | keines
  /-- Der angegebene Teilnehmer trägt die Schuld (Satz 3 und 4). -/
  | traegt (t : Teilnehmer415)
  /-- Beide tragen Schuld (vom Wortlaut nicht geregelt). -/
  | beide
  deriving DecidableEq, Repr

/-- Die Rechtsfolge des § 415. -/
inductive Folge415 where
  /-- Jedem Eigentümer wird das Seinige zurückgestellt und Schadloshaltung geleistet (Satz 1). -/
  | rueckgabe
  /-- Die Sache wird gemeinsam; der angegebene Teilnehmer hat die Wahl (Satz 2, 3 und 5). -/
  | gemeinMitWahl (wahl : Teilnehmer415)
  /-- Die Sache wird gemeinsam; wer wählt, ist im Wortlaut nicht geregelt. -/
  | gemeinWahlNichtGeregelt
  deriving DecidableEq, Repr

/-- § 415: Die Folge. `trennbar`: Die Sachen können in den vorigen Stand zurückgebracht oder abgesondert werden. `wertA`, `wertB`: die Werte der Anteile (Cent). -/
def folge415 (trennbar : Bool) (v : Verschulden415) (wertA wertB : Nat) : Folge415 :=
  if trennbar then .rueckgabe
  else
    match v with
    | .traegt t => .gemeinMitWahl t.andere
    | .beide => .gemeinWahlNichtGeregelt
    | .keines =>
      if wertB < wertA then .gemeinMitWahl .a
      else if wertA < wertB then .gemeinMitWahl .b
      else .gemeinWahlNichtGeregelt

/-- **Befund (§ 415 Satz 1):** Sind die Sachen trennbar, erhält jeder das Seinige zurück, gleich wer verschuldet hat und was die Anteile wert sind. -/
theorem trennbar_rueckgabe (v : Verschulden415) (a b : Nat) : folge415 true v a b = .rueckgabe := rfl

/-- **Befund (§ 415 Satz 3):** Sind die Sachen nicht trennbar, wählt derjenige, mit dessen Sache der andere durch Verschulden vereinigt hat. -/
theorem wahl_beim_opfer (t : Teilnehmer415) (a b : Nat) : folge415 false (.traegt t) a b = .gemeinMitWahl t.andere := rfl

/-- **Befund (§ 415 Satz 3 und 5):** Verschulden geht dem Wert vor: Bei Verschulden eines Teilnehmers ist der Wert der Anteile für die Wahl ohne Bedeutung. -/
theorem verschulden_geht_vor_wert (t : Teilnehmer415) (a b a' b' : Nat) :
    folge415 false (.traegt t) a b = folge415 false (.traegt t) a' b' := rfl

/-- **Befund (§ 415 Satz 5):** Ohne Verschulden wählt, wessen Anteil mehr wert ist (Grenze beidseitig: schon ein Cent mehr genügt). -/
theorem ohne_verschulden_hoeherer_wert (a b : Nat) :
    (b < a → folge415 false .keines a b = .gemeinMitWahl .a) ∧ (a < b → folge415 false .keines a b = .gemeinMitWahl .b) := by
  constructor
  · intro h
    simp [folge415, h]
  · intro h
    have h2 : ¬ b < a := by omega
    simp [folge415, h, h2]

/-- **Befund (§ 415 Satz 5, Grenze):** Bei gleich hohem Wert nennt der Wortlaut niemanden. -/
theorem gleichstand_nicht_geregelt (a : Nat) : folge415 false .keines a a = .gemeinWahlNichtGeregelt := by
  simp [folge415]

/-- **Befund (§ 415, Wortlautlücke):** Haben beide Teilnehmer verschuldet, nennt der Wortlaut niemanden. -/
theorem beidseitiges_verschulden_nicht_geregelt (a b : Nat) : folge415 false .beide a b = .gemeinWahlNichtGeregelt := rfl

/-! ## § 416: Ausbesserung -/

/-- Die Art der Verbindung zwischen fremdem Material und einer Sache (§ 416 und RS0108396). -/
inductive Verbindung416 where
  /-- Fremde Materialien werden nur zur Ausbesserung einer Sache verwendet. -/
  | ausbesserung
  /-- Haupt- und Nebensache werden sonst vereinigt (etwa ein fremder Motor wird eingebaut). -/
  | hauptNebensacheSonst
  /-- Gleichrangige Sachen werden vereinigt (dafür gilt § 415). -/
  | gleichrangig
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 416 (siehe Spannungen im Dateikopf). -/
inductive Lesart416 where
  /-- Wortlaut. -/
  | wortlaut
  /-- OGH RS0108396. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 416 mit RS0108396: Fällt die fremde Materie dem Eigentümer der Hauptsache zu? Wortlaut: nur bei Ausbesserung (andere Fälle regelt § 416 nicht, hier `nein`). Rechtsprechung: auch bei sonstiger Vereinigung von Haupt- und Nebensache, nicht bei gleichrangigen Sachen. -/
def anwendbar416 (l : Lesart416) (v : Verbindung416) : Wertung :=
  match l, v with
  | _, .ausbesserung => ja
  | .wortlaut, _ => nein
  | .rechtsprechung, .hauptNebensacheSonst => ja
  | .rechtsprechung, .gleichrangig => nein

/-- **Befund (§ 416):** Bei bloßer Ausbesserung fällt die Materie dem Eigentümer der Hauptsache zu, in beiden Lesarten. -/
theorem ausbesserung_immer (l : Lesart416) : anwendbar416 l .ausbesserung = ja := by
  cases l <;> rfl

/-- **Befund (§ 415 und § 416):** Bei gleichrangigen Sachen fällt die Materie in keiner Lesart nach § 416 zu. -/
theorem gleichrangig_nie (l : Lesart416) : anwendbar416 l .gleichrangig = nein := by
  cases l <;> rfl

/-- **Befund (Spannung Analogie):** Die Lesarten gehen genau dann auseinander, wenn Haupt- und Nebensache sonst vereinigt wurden. -/
theorem lesarten416_weichen_ab_gdw (v : Verbindung416) :
    anwendbar416 .wortlaut v ≠ anwendbar416 .rechtsprechung v ↔ v = .hauptNebensacheSonst := by
  cases v <;> decide

/-- § 416: Der Grundbetrag des Wertersatzes: der Wert der verbrauchten Materialien in Cent. Wie sich das redliche oder unredliche Verfahren auswirkt, sagt der Wortlaut nicht (siehe Wortlautfragen). -/
def wertersatzGrundbetrag416 (wertDerMaterialien : Nat) : Nat := wertDerMaterialien

/-- **Beispiele (§§ 414 bis 416):** Zwei Teilnehmer, nicht trennbar: Verschulden von A, Wahl bei B; ohne Verschulden wählt A bei 600 gegen 400 und B bei 400 gegen 600; bei 500 gegen 500 ist die Wahl nicht geregelt; trennbar: Rückgabe. Ein fremder Motor (Haupt- und Nebensache) fällt nach der Rechtsprechung zu, nach dem Wortlaut nicht; Ausbesserung mit Material im Wert von 12 345 Cent: Wertersatz 12 345. -/
theorem beispiele_414_416 :
    folge415 false (.traegt .a) 100 900 = .gemeinMitWahl .b ∧
    folge415 false .keines 600 400 = .gemeinMitWahl .a ∧
    folge415 false .keines 400 600 = .gemeinMitWahl .b ∧
    folge415 false .keines 500 500 = .gemeinWahlNichtGeregelt ∧
    folge415 true (.traegt .a) 100 900 = .rueckgabe ∧
    anwendbar416 .rechtsprechung .hauptNebensacheSonst = ja ∧ anwendbar416 .wortlaut .hauptNebensacheSonst = nein ∧
    wertersatzGrundbetrag416 12345 = 12345 ∧
    massgeblich414 .rechtsprechung true true = .vereinbarung ∧ massgeblich414 .rechtsprechung true false = .gesetzAnalog ∧
    massgeblich414 .rechtsprechung false true = .gesetzUnmittelbar := by
  decide

/-- **Befund (§ 415):** Der andere Teilnehmer ist der jeweils andere, und zweimal der andere ergibt wieder den ersten. -/
theorem andere_vertauscht (t : Teilnehmer415) : t.andere ≠ t ∧ t.andere.andere = t := by
  cases t <;> decide

end AustrianLawLean.ABGB.Verarbeitung
