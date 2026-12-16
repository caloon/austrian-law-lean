import AustrianLawLean.Grundlagen.Wertung

/-!
# Verleumdung und Vortäuschung einer mit Strafe bedrohten Handlung (§§ 297, 298 StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgefragt am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 297 (`NOR40173733`), § 298 (`NOR12029847`).

Das Modul prüft § 297 (Verleumdung: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen, bei einer angelasteten Handlung mit mehr als einem Jahr Höchststrafe sechs Monate bis fünf Jahre) und § 298 (Vortäuschung: bis zu sechs Monaten oder 360 Tagessätzen) samt der jeweiligen Strafaufhebung in Abs 2. Ergebnis ehrlich getrennt: Tatbestand nicht erfüllt, nach § 297 statt § 298 zu bestrafen, nicht zu bestrafen (Abs 2), strafbar mit Rahmen, offen.

Zitate (je Absatz wörtlich, RIS, CC BY 4.0):
* **§ 297 Abs 1 StGB:** „Wer einen anderen dadurch der Gefahr einer behördlichen Verfolgung aussetzt, daß er ihn einer von Amts wegen zu verfolgenden mit Strafe bedrohten Handlung oder der Verletzung einer Amts- oder Standespflicht falsch verdächtigt, ist, wenn er weiß (§ 5 Abs. 3), daß die Verdächtigung falsch ist, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen, wenn die fälschlich angelastete Handlung aber mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht ist, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 297 Abs 2 StGB:** „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig die Gefahr einer behördlichen Verfolgung beseitigt, bevor eine Behörde etwas zur Verfolgung des Verdächtigten unternommen hat.“
* **§ 298 Abs 1 StGB:** „Wer einer Behörde (§ 151 Abs. 3) oder einem zur Entgegennahme von Anzeigen zuständigen Beamten die Begehung einer mit Strafe bedrohten Handlung wissentlich vortäuscht, ist, wenn er nicht nach dem § 297 Abs. 1 mit Strafe bedroht ist, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 298 Abs 2 StGB:** „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig bewirkt, daß die Tat keine behördliche Ermittlung zur Folge hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 297 (83 Treffer), § 298 (30 Treffer); mehr als zehn Treffer, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 297, OGH **RS0096788** (`ECLI:AT:OGH0002:1975:RS0096788`): »Zum Tatbestand der Verleumdung ist erforderlich, daß der Täter einen anderen konkret der Gefahr einer (strafbehördlichen) behördlichen Verfolgung aussetzt.« Dazu: »Es muß daher nach Lage des Falles wenigstens wahrscheinlich sein, daß irgendeine Behörde den Verdächtigen verfolgen wird. Dieses Tatbestandsmerkmal muß vom Vorsatz des Täters umfaßt sein.« Das ist die Wertung `Verleumdung.gefahrKonkret`.
* § 297, OGH **RS0096807** (`ECLI:AT:OGH0002:1978:RS0096807`): Das Verbrechen sei »unabhängig davon, ob es tatsächlich zu einer Verfolgung kommt« vollendet, wenn die Verdächtigung die objektive Eignung besaß, die Verfolgung »in den Bereich naher Wahrscheinlichkeit zu rücken«. Auch das steht in `Verleumdung.gefahrKonkret`; eine tatsächliche Verfolgung ist kein Merkmal.
* § 297, OGH **RS0096618** (`ECLI:AT:OGH0002:1978:RS0096618`): »Die Verdächtigung muß sich auf eine mit gerichtlicher Strafe bedrohenden Handlung beziehen.« Diese Aussage nennt nur die Handlungsalternative; für die Verletzung einer Amts- oder Standespflicht sagt sie nichts (Wortlautfrage unten).
* § 297, OGH **RS0096879** (`ECLI:AT:OGH0002:1981:RS0096879`): »Hat sich nach den Beweisergebnissen bereits die Unrichtigkeit der Beschuldigungen herausgestellt, sodaß dem Täter ein anderer Ausweg als der Widerruf seiner Falschbezichtigung nicht übrigbleibt, so wird dadurch die Freiwilligkeit der Gefahrenbeseitigung ausgeschlossen.« Das ist die Wertung `Verleumdung.freiwillig` in Abs 2.
* § 297, OGH **RS0096770** (`ECLI:AT:OGH0002:1974:RS0096770`): Eine rechtswidrige strafbare Beschuldigung sei erst anzunehmen, wenn der Beschuldigte »über die bloße Abwehr hinaus unmissverständlich konkrete Tatsachen angibt«, wonach eine andere Person eine strafbare Handlung begangen hätte. Wer sich nur verteidigt, verleumdet nicht; im Modell die Wertung `Verleumdung.falschVerdaechtigt`.
* § 297, OGH **RS0096638** (`ECLI:AT:OGH0002:1994:RS0096638`): Das Verteidigungsrecht finde dort seine Grenze, wo sich der Beschuldigte »nicht mehr bloß auf die Abwehr der ihn belastenden Tatsachen beschränkt, sondern seine Stellung als Tatverdächtiger zur Verletzung der Rechte anderer benützt.« Ebenfalls `Verleumdung.falschVerdaechtigt`.
* § 297, OGH **RS0097595** (`ECLI:AT:OGH0002:1972:RS0097595`): Das Verteidigungsrecht werde überschritten, wenn der Beschuldigte über die bloße Abwehr hinaus »bewusst wahrheitswidrige erdichtete Tatsachen« vorbringe. Wie RS0096770, gleiche Wertung.
* § 298, OGH **RS0120218** (`ECLI:AT:OGH0002:2005:RS0120218`): »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« Wertung `Vortaeuschung.strafbareHandlung`.
* § 298, OGH **RS0095900** (`ECLI:AT:OGH0002:1985:RS0095900`): »§ 298 Abs 1 StGB ist ein abstraktes Gefährdungsdelikt«; dabei komme bei absurden Anzeigen eine Strafbarkeit wegen absoluter Täuschungsuntauglichkeit nicht in Betracht, und auch das freiwillige Bewirken des Unterbleibens behördlicher Ermittlungen führe zur Straflosigkeit (Abs 2). Wertungen `Vortaeuschung.ermittlungAbstraktMoeglich` und `Vortaeuschung.ermittlungVermieden`.
* § 298, OGH **RS0095965** (`ECLI:AT:OGH0002:1991:RS0095965`): Ein unmittelbar nach der wissentlich falschen Anzeige erklärtes Ersuchen, von weiteren Nachforschungen abzusehen, »entspricht nicht den Straflosigkeitsvoraussetzungen des § 298 Abs 2 StGB.« Das Ersuchen allein ist nicht „bewirkt“.
* § 298, OGH **RS0095898** (`ECLI:AT:OGH0002:1977:RS0095898`): »Auch die Vortäuschung einer (unmittelbar bevorstehend) zu begehenden Straftat erfüllt § 298 StGB.« Auslegung zu `Vortaeuschung.strafbareHandlung`.
* § 298, OGH **RS0091965** (`ECLI:AT:OGH0002:1986:RS0091965`): Unter dem Begriff des Beamten seien »nur österreichische Beamte zu verstehen; § 298 StGB schützt nur die österreichische Rechtspflege.« Wertung `Vortaeuschung.adressat`.
* Gelesen, nicht eingearbeitet: § 297 RS0120109 (Glaubwürdigkeitsbeurteilung von Zeugen), RS0096720 (Gesamtwürdigung der Äußerung, Beweiswürdigung), RS0096527 (geschütztes Rechtsgut); § 298 RS0092089 (Rechtsgut, Vergleich mit § 269), RS0094535 (Betrugsvorbereitung, Konkurrenz), RS0109693 (bedingter Vorsatz, Beweislage), RS0095915, RS0095850 (Zweck).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* Der Wortlaut nennt als Gegenstand der Verdächtigung eine „von Amts wegen zu verfolgenden mit Strafe bedrohten Handlung“ *oder* der „Verletzung einer Amts- oder Standespflicht“; RS0096618 spricht nur von der »mit gerichtlicher Strafe bedrohenden Handlung«. Das Modell führt beides in einer Wertung (`Verleumdung.falschVerdaechtigt`) und entscheidet die Abgrenzung nicht.
* § 297 Abs 1 verlangt, dass der Täter „weiß (§ 5 Abs. 3)“, dass die Verdächtigung falsch ist; ob dieses Wissen sich auch auf die Gefahr der Verfolgung erstreckt, sagt der Text nicht; RS0096788 verlangt es (»vom Vorsatz des Täters umfaßt«). Das Modell folgt dem Rechtssatz (Feld `wissentlich` und `gefahrKonkret`).

## Befunde

* **Strafrahmen nach der angelasteten Handlung (`rahmen297_grenze`):** Eine angelastete Handlung mit genau einem Jahr Höchststrafe führt zum ersten Strafsatz (12 Monate oder 720 Tagessätze), mit 13 Monaten und mit lebenslang zum zweiten (6 Monate bis 5 Jahre, ohne Geldstrafe). Eine bloße Pflichtverletzung (keine Strafdrohung) bleibt im ersten Strafsatz.
* **Reue nur vor dem Behördenschritt (`reue_nach_behoerdenschritt`):** § 297 Abs 2 gilt nur, solange eine Behörde noch nichts zur Verfolgung unternommen hat; danach bleibt es bei der Strafbarkeit.
* **§ 298 tritt hinter § 297 zurück (`vortaeuschung_nach_297`):** Ist die Tat nach § 297 Abs 1 bedroht, ist das Ergebnis `nachAndererNorm`, nie ein Rahmen nach § 298.
* **Annahmen:** Alle Begriffe außerhalb der Rechenregeln (Verdächtigung, Gefahr, Wissentlichkeit, Freiwilligkeit, Behörde, mit Strafe bedrohte Handlung) sind Wertungen des Aufrufers mit Voreinstellung `offen`. Das Höchstmaß der angelasteten Handlung gibt der Aufrufer an (aus der betroffenen Norm; die Wirkung des § 313 darauf ist nicht eingerechnet, RS0096828 in `Amtsmissbrauch`). Rahmen in Monaten (ein Jahr gleich 12, fünf Jahre gleich 60 Monate).

## Nicht modelliert

* Konkurrenzen (Idealkonkurrenz mit § 288, § 299, § 269, RS0096083), Verjährung, Tagessatzhöhe, Beweiswürdigung; die Behörde im Sinn des § 151 Abs 3 und der „zur Entgegennahme von Anzeigen zuständigen Beamten“ als Begriff (Wertung `Vortaeuschung.adressat`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 297, 298 StGB (Verleumdung, Vortäuschung), OGH RS0091965, RS0092089, RS0094535, RS0095850, RS0095898, RS0095900, RS0095915, RS0095965, RS0096083, RS0096527, RS0096618, RS0096638, RS0096720, RS0096770, RS0096788, RS0096807, RS0096828, RS0096879, RS0097595, RS0109693, RS0120109, RS0120218 | `rahmen297_grenze`, `reue_nach_behoerdenschritt`, `vortaeuschung_nach_297`

namespace AustrianLawLean.StGB.Verleumdung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Strafrahmen (lokal, schmal): Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
structure Rahmen where
  /-- Untergrenze der Freiheitsstrafe in Monaten (0: keine besondere Untergrenze). -/
  vonMonate : Nat
  /-- Obergrenze der Freiheitsstrafe in Monaten. -/
  bisMonate : Nat
  /-- Obergrenze der wahlweisen Geldstrafe in Tagessätzen (`none`: keine Geldstrafe angedroht). -/
  tagessaetze : Option Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 297 und § 298. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (nie „straflos“). -/
  | keinTatbestand
  /-- Die Tat ist nach § 297 Abs 1 bedroht und deshalb nicht nach § 298 Abs 1 zu bestrafen. -/
  | nachAndererNorm
  /-- Nach Abs 2 nicht zu bestrafen (freiwillige Beseitigung der Gefahr, freiwillig bewirkt, dass keine Ermittlung folgt). -/
  | nichtZuBestrafen
  /-- Strafbar mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Höchstmaß der Freiheitsstrafe der angelasteten Handlung (aus der Norm, die sie bedroht). -/
inductive Hoechstmass where
  /-- Keine Freiheitsstrafe angedroht (etwa Verletzung einer Amts- oder Standespflicht, nur Geldstrafe oder keine Strafdrohung). -/
  | keine
  /-- Freiheitsstrafe bis zu so vielen Monaten. -/
  | monate (n : Nat)
  /-- Lebenslange Freiheitsstrafe. -/
  | lebenslang
  deriving DecidableEq, Repr

/-- Ist die angelastete Handlung „mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht“ (§ 297 Abs 1, zweiter Strafsatz)? Mehr als 12 Monate;
    lebenslang ist mehr als ein Jahr.
    @key p297/abs1 -/
def uebersteigtJahr : Hoechstmass → Bool
  | .keine => false
  | .monate n => decide (12 < n)
  | .lebenslang => true

/-- Strafrahmen von § 297 Abs 1: bis zu einem Jahr oder 720 Tagessätze, bei einer angelasteten Handlung mit mehr als einem Jahr Höchststrafe sechs Monate bis zu fünf Jahren.
    @key p297/abs1 -/
def rahmen297 (angelastet : Hoechstmass) : Rahmen :=
  if uebersteigtJahr angelastet then ⟨6, 60, none⟩ else ⟨0, 12, some 720⟩

/-- Sachverhalt zu § 297. -/
structure Verleumdung where
  /-- Der Täter verdächtigt einen anderen falsch einer von Amts wegen zu verfolgenden mit Strafe bedrohten Handlung oder der Verletzung einer Amts- oder Standespflicht
      (RS0096770, RS0096638, RS0097595: über die bloße Abwehr hinaus; Wertung). -/
  falschVerdaechtigt : Wertung := .offen
  /-- Der andere ist konkret der Gefahr einer behördlichen Verfolgung ausgesetzt (RS0096788, RS0096807; Wertung). -/
  gefahrKonkret : Wertung := .offen
  /-- Der Täter weiß (§ 5 Abs 3), dass die Verdächtigung falsch ist (Wertung). -/
  wissentlich : Wertung := .offen
  /-- Höchstmaß der angelasteten Handlung. -/
  angelastet : Hoechstmass
  /-- Abs 2: Der Täter hat die Gefahr freiwillig beseitigt (RS0096879; Wertung). -/
  freiwillig : Wertung := .offen
  /-- Abs 2: Die Gefahr ist beseitigt (Tatsache). -/
  gefahrBeseitigt : Bool
  /-- Abs 2: Eine Behörde hatte schon etwas zur Verfolgung des Verdächtigten unternommen, bevor die Gefahr beseitigt wurde (Tatsache). -/
  behoerdeSchonTaetig : Bool
  deriving DecidableEq, Repr

/-- Abs 2: Strafaufhebung. Gefahr beseitigt, freiwillig, bevor eine Behörde etwas zur Verfolgung unternommen hat.
    @key p297/abs2 -/
def aufhebung297 (v : Verleumdung) : Wertung :=
  und (ofBool (v.gefahrBeseitigt && !v.behoerdeSchonTaetig)) v.freiwillig

/-- § 297: Tatbestand (Verdächtigung, Gefahr, Wissen), Abs 2 (Aufhebung) schlägt nur eine erfüllte Tat; sonst Rahmen nach der angelasteten Handlung.
    Feststehende Mängel im Tatbestand schlagen offene Wertungen.
    @key p297/abs1 -/
def beurteile297 (v : Verleumdung) : Ergebnis :=
  match und (und v.falschVerdaechtigt v.gefahrKonkret) v.wissentlich with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match aufhebung297 v with
    | ja => .nichtZuBestrafen
    | offen => .offen
    | nein => .strafbar (rahmen297 v.angelastet)

/-- Ein Sachverhalt, in dem § 297 Abs 1 erfüllt ist (Beispiel); die angelastete Handlung hat 5 Jahre Höchststrafe (60 Monate). -/
def muster297 : Verleumdung :=
  { falschVerdaechtigt := .ja, gefahrKonkret := .ja, wissentlich := .ja, angelastet := .monate 60,
    freiwillig := .nein, gefahrBeseitigt := false, behoerdeSchonTaetig := false }

/-- Befund (§ 297, Rahmen): genau ein Jahr führt zum ersten, 13 Monate und lebenslang zum zweiten Strafsatz; keine Freiheitsstrafe angedroht (Pflichtverletzung) zum ersten. -/
theorem rahmen297_grenze :
    rahmen297 (.monate 12) = ⟨0, 12, some 720⟩ ∧
    rahmen297 (.monate 13) = ⟨6, 60, none⟩ ∧
    rahmen297 .lebenslang = ⟨6, 60, none⟩ ∧
    rahmen297 .keine = ⟨0, 12, some 720⟩ := by
  decide

/-- Befund (§ 297, alle Ausgänge): strafbar mit zweitem Strafsatz; mit erstem bei kleiner angelasteter Handlung; kein Tatbestand bei Verteidigung ohne
    Verdächtigung, ohne Gefahr oder ohne Wissen; offen bei offener Wertung; nicht zu bestrafen bei freiwilliger Beseitigung vor dem Behördenschritt. -/
theorem beispiele297 :
    beurteile297 muster297 = .strafbar ⟨6, 60, none⟩ ∧
    beurteile297 { muster297 with angelastet := .monate 12 } = .strafbar ⟨0, 12, some 720⟩ ∧
    beurteile297 { muster297 with falschVerdaechtigt := .nein } = .keinTatbestand ∧
    beurteile297 { muster297 with gefahrKonkret := .nein } = .keinTatbestand ∧
    beurteile297 { muster297 with wissentlich := .nein } = .keinTatbestand ∧
    beurteile297 { muster297 with wissentlich := .offen } = .offen ∧
    beurteile297 { muster297 with freiwillig := .ja, gefahrBeseitigt := true } = .nichtZuBestrafen ∧
    beurteile297 { muster297 with freiwillig := .offen, gefahrBeseitigt := true } = .offen := by
  decide

/-- **Satz (Reue nach dem Behördenschritt):** Hat eine Behörde schon etwas zur Verfolgung unternommen, gibt es keine Strafaufhebung nach Abs 2, gleich ob die Gefahr beseitigt
    wurde und ob freiwillig. -/
theorem reue_nach_behoerdenschritt (v : Verleumdung) (h : v.behoerdeSchonTaetig = true) : aufhebung297 v = nein := by
  unfold aufhebung297
  simp [h, ofBool, und]

/-- Nicht-Leerheit von `reue_nach_behoerdenschritt`: freiwillig beseitigt, aber die Behörde war schon tätig. -/
example : beurteile297 { muster297 with freiwillig := .ja, gefahrBeseitigt := true, behoerdeSchonTaetig := true } = .strafbar ⟨6, 60, none⟩ := by decide

/-- Sachverhalt zu § 298. -/
structure Vortaeuschung where
  /-- Die vorgetäuschte Handlung ist mit Strafe bedroht (objektiver und subjektiver Tatbestand, RS0120218; auch eine bevorstehende, RS0095898; Wertung). -/
  strafbareHandlung : Wertung := .offen
  /-- Die Täuschung richtet sich an eine Behörde (§ 151 Abs 3) oder einen zur Entgegennahme von Anzeigen zuständigen Beamten (nur österreichische, RS0091965; Wertung). -/
  adressat : Wertung := .offen
  /-- Der Täter täuscht wissentlich (Wertung). -/
  wissentlich : Wertung := .offen
  /-- Es besteht wenigstens die abstrakte Gefahr behördlicher Ermittlungen, die Anzeige ist nicht absurd (RS0095900; Wertung). -/
  ermittlungAbstraktMoeglich : Wertung := .offen
  /-- Die Tat ist nach § 297 Abs 1 mit Strafe bedroht (Wertung). -/
  nach297Bedroht : Wertung := .offen
  /-- Abs 2: Der Täter hat freiwillig bewirkt, dass die Tat keine behördliche Ermittlung zur Folge hat (RS0095965: ein Ersuchen allein genügt nicht; Wertung). -/
  ermittlungVermieden : Wertung := .offen
  deriving DecidableEq, Repr

/-- Strafrahmen von § 298 Abs 1: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen.
    @key p298/abs1 -/
def rahmen298 : Rahmen := ⟨0, 6, some 360⟩

/-- § 298: Tatbestand (strafbare Handlung vorgetäuscht, Adressat, wissentlich, abstrakte Gefahr), dann Subsidiarität gegenüber § 297 Abs 1, dann Abs 2 (Aufhebung), dann Rahmen.
    @key p298/abs1, p298/abs2 -/
def beurteile298 (v : Vortaeuschung) : Ergebnis :=
  match und (und v.strafbareHandlung v.adressat) (und v.wissentlich v.ermittlungAbstraktMoeglich) with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match v.nach297Bedroht with
    | ja => .nachAndererNorm
    | offen => .offen
    | nein =>
      match v.ermittlungVermieden with
      | ja => .nichtZuBestrafen
      | offen => .offen
      | nein => .strafbar rahmen298

/-- Ein Sachverhalt, in dem § 298 Abs 1 erfüllt ist (Beispiel). -/
def muster298 : Vortaeuschung :=
  { strafbareHandlung := .ja, adressat := .ja, wissentlich := .ja, ermittlungAbstraktMoeglich := .ja, nach297Bedroht := .nein, ermittlungVermieden := .nein }

/-- Befund (§ 298, alle Ausgänge). -/
theorem beispiele298 :
    beurteile298 muster298 = .strafbar ⟨0, 6, some 360⟩ ∧
    beurteile298 { muster298 with strafbareHandlung := .nein } = .keinTatbestand ∧
    beurteile298 { muster298 with adressat := .nein } = .keinTatbestand ∧
    beurteile298 { muster298 with wissentlich := .nein } = .keinTatbestand ∧
    beurteile298 { muster298 with ermittlungAbstraktMoeglich := .nein } = .keinTatbestand ∧
    beurteile298 { muster298 with nach297Bedroht := .ja } = .nachAndererNorm ∧
    beurteile298 { muster298 with ermittlungVermieden := .ja } = .nichtZuBestrafen ∧
    beurteile298 { muster298 with nach297Bedroht := .offen } = .offen ∧
    beurteile298 { muster298 with ermittlungVermieden := .offen } = .offen := by
  decide

/-- **Satz (§ 298 hinter § 297):** Ist die Tat nach § 297 Abs 1 bedroht und der Tatbestand erfüllt, ist das Ergebnis `nachAndererNorm`, nie ein Rahmen nach § 298 und nie eine
    Straffreiheit nach Abs 2, gleich wie `ermittlungVermieden` steht. -/
theorem vortaeuschung_nach_297 (v : Vortaeuschung) (h : v.nach297Bedroht = .ja)
    (ht : und (und v.strafbareHandlung v.adressat) (und v.wissentlich v.ermittlungAbstraktMoeglich) = ja) :
    beurteile298 v = .nachAndererNorm := by
  unfold beurteile298
  simp [ht, h]

/-- Nicht-Leerheit von `vortaeuschung_nach_297`: Der volle Fall mit `nach297Bedroht = ja` und freiwillig bewirktem Unterbleiben der Ermittlung. -/
example : beurteile298 { muster298 with nach297Bedroht := .ja, ermittlungVermieden := .ja } = .nachAndererNorm := by decide

end AustrianLawLean.StGB.Verleumdung
