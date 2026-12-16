import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung
import AustrianLawLean.BVG.Mandatare

/-!
# Landtag und Landesgesetz: Immunität, Zustandekommen, Notverordnung, Zustimmung der Bundesregierung (Art 96, 97, 98 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 96 (`NOR40045808`), Art. 97 (`NOR40211955`), Art. 98 (`NOR40211954`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Verfolgung eines Landtagsabgeordneten und die Einholung der Entscheidung des
Landtages nach der Rechtsprechung zur Immunität (Art 96 Abs 1), die Voraussetzungen eines Landesgesetzes (Art 97 Abs 1), die Zustimmung der
Bundesregierung bei Mitwirkung von Bundesorganen (Art 97 Abs 2), die vorläufigen gesetzändernden Verordnungen der Landesregierung samt ihren
Schranken (Art 97 Abs 3 und 4) und die Zustimmung der Bundesregierung zu einem Gesetzesbeschluss mit der Frist von acht Wochen (Art 98). Die
Immunität der Mitglieder des Nationalrates (Art 57) rechnet das Modul `BVG.Mandatare`; Art 96 Abs 1 erklärt sie sinngemäß für die Landtagsabgeordneten
und das Modul baut darauf auf. Der Verzicht auf das Mandat (Art 56) und die Öffentlichkeit der Sitzungen (Art 32 und 33) stehen im Text zu Art 96
nur als Verweise. Die Landesverfassungen stehen in
den Modulen unter `Landesverfassung`.

Zitate:
* **Art. 96 B-VG:**
  * Art 96 Abs 1: „Die Mitglieder des Landtages genießen die gleiche Immunität wie die Mitglieder des Nationalrates; die Bestimmungen des Art. 57 sind sinngemäß anzuwenden.“
  * Art 96 Abs 2: „Die Bestimmungen der Art. 32 und 33 gelten auch für die Sitzungen der Landtage und ihrer Ausschüsse.“
  * Art 96 Abs 3: „Durch Landesgesetz kann für Mitglieder des Landtages, die aus Anlass ihrer Wahl in den Bundesrat oder in die Landesregierung auf ihr Mandat verzichten, eine dem Art. 56 Abs. 2 bis 4 entsprechende Regelung getroffen werden.“
* **Art. 97 B-VG:**
  * Art 97 Abs 1: „Zu einem Landesgesetz sind der Beschluss des Landtages, die Beurkundung und Gegenzeichnung nach den Bestimmungen der Landesverfassung und die Kundmachung durch den Landeshauptmann im Landesgesetzblatt erforderlich.“
  * Art 97 Abs 2: „Insoweit ein Landesgesetz bei der Vollziehung die Mitwirkung von Bundesorganen vorsieht, muss hiezu die Zustimmung der Bundesregierung eingeholt werden.“
  * Art 97 Abs 3 Satz 1: „Wenn die sofortige Erlassung von Maßnahmen, die verfassungsgemäß einer Beschlussfassung des Landtages bedürfen, zur Abwehr eines offenkundigen, nicht wieder gutzumachenden Schadens für die Allgemeinheit zu einer Zeit notwendig wird, in der der Landtag nicht rechtzeitig zusammentreten kann oder in seiner Tätigkeit durch höhere Gewalt behindert ist, kann die Landesregierung im Einvernehmen mit einem nach dem Grundsatz der Verhältniswahl bestellten Ausschuss des Landtages diese Maßnahmen durch vorläufige gesetzändernde Verordnungen treffen.“
  * Art 97 Abs 3 Satz 2: „Sie sind von der Landesregierung unverzüglich der Bundesregierung zur Kenntnis zu bringen.“
  * Art 97 Abs 3 Satz 3: „Sobald das Hindernis für das Zusammentreten des Landtages weggefallen ist, ist dieser einzuberufen. Art. 18 Abs. 4 gilt sinngemäß.“
  * Art 97 Abs 4: „Die im Abs. 3 bezeichneten Verordnungen dürfen jedenfalls nicht eine Abänderung landesverfassungsgesetzlicher Bestimmungen bedeuten und weder eine dauernde finanzielle Belastung des Landes, noch eine finanzielle Belastung des Bundes oder der Gemeinden, noch finanzielle Verpflichtungen der Staatsbürger, noch eine Veräußerung von Landesvermögen, noch Maßnahmen in Angelegenheiten der Kammern für Arbeiter und Angestellte auf land- und forstwirtschaftlichem Gebiet zum Gegenstand haben.“
* **Art. 98 B-VG:**
  * Art 98 Satz 1: „Insoweit ein Gesetzesbeschluss der Zustimmung der Bundesregierung bedarf, ist er unmittelbar nach der Beschlussfassung des Landtages vom Landeshauptmann dem Bundeskanzleramt bekanntzugeben.“
  * Art 98 Satz 2: „Die Zustimmung gilt als erteilt, wenn die Bundesregierung nicht innerhalb von acht Wochen nach dem Tag, an dem der Gesetzesbeschluss beim Bundeskanzleramt eingelangt ist, dem Landeshauptmann mitgeteilt hat, dass die Zustimmung verweigert wird.“
  * Art 98 Satz 3: „Vor Ablauf dieser Frist darf die Kundmachung des Gesetzesbeschlusses nur erfolgen, wenn die Bundesregierung die ausdrückliche Zustimmung mitgeteilt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 96 (7 Treffer), Art. 97 (1 Treffer), Art. 98 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 96, OGH **RS0053508** (`ECLI:AT:OGH0002:1990:RS0053508`, Bkd4/90; 1990-06-18): »Gemäß Art 57 Abs 3 B-VG (idF des B-VG BGBl 1979/134) dürfen Mitglieder des Nationalrates ohne Zustimmung des Nationalrates (und im Hinblick auf Art 96 B-VG Mitglieder eines Landtages ohne Zustimmung des Landtages) wegen einer strafbaren Handlung (worunter auch Handlungen zu verstehen sind, die von Disziplinarbehörden zu verfolgen sind; vgl SSt 55/42) nur dann verfolgt werden, wenn diese offensichtlich in keinem Zusammenhang mit der politischen Tätigkeit des betreffenden Abgeordneten stehen. Ob ein solcher Zusammenhang besteht, hat grundsätzlich die zur Verfolgung berufene Behörde als Vorfrage selbst zu entscheiden; sie hat jedoch die Entscheidung des Nationalrates (Landtages) darüber einzuholen, wenn dies der betreffende Abgeordnete oder ein Drittel der Mitglieder des mit diesen Angelegenheiten betrauten ständigen Ausschusses verlangt.«
* Art. 96, OGH **RS0053504** (`ECLI:AT:OGH0002:1963:RS0053504`, 10Os279/63; 1963-11-25): »Die Vernehmung eines Landtagsabgeordneten als Beschuldigten, ohne daß die Zustimmung der gesetzgebenden Körperschaft zur behördlichen Verfolgung ihres Mitgliedes vorlag, verletzt das Gesetz.«
* Art. 97, OGH **RS0058474** (`ECLI:AT:OGH0002:1995:RS0058474`, 4Ob535/95; 1995-06-27): »"Ob sämtliche in einem Landesgesetz zusammengefaßte Regelungen nach dem Willen des Landtages nur als untrennbare Einheit oder bei einem teilweise bestehenden Kundmachungshindernis auch bloß teilweise, so vollständig wie möglich, in Geltung gesetzt werden sollen, ist eine Frage des erkennbaren Sachzusammenhanges und nicht allgemein im Sinne eines Ganzkundmachungshindernisses oder Teilkundmachungshindernisses zu beantworten (so schon 6 Ob 608/94).«

OGH RS0058474 betrifft die Frage, ob ein Landesgesetz bei einem teilweisen Kundmachungshindernis ganz oder teilweise in Geltung gesetzt wird; das ist
eine Frage des erkennbaren Sachzusammenhangs (Wertung) und nicht modelliert. Die übrigen abgefragten Rechtssätze (sachliche Immunität RS0053370,
RS0053375, Verjährung RS0053950, Ehrverletzung durch Gemeindebedienstete RS0053484, RS0029774) wurden gelesen und als nicht beitragend gestrichen.

## Spannungen

**Wortlautfragen:**
* Art 96 Abs 1 erklärt Art 57 „sinngemäß“ für anwendbar. Das Modul liest Art 57 in der geltenden Fassung (Abs 2 Verhaftung und Hausdurchsuchung brauchen
  die Zustimmung auch bei offensichtlich fehlendem Zusammenhang; Abs 3 Satz 1 „Ansonsten“ für jede andere Verfolgung; Satz 3 die Verfolgung unterbleibt
  auf Verlangen; Abs 4 die Zustimmung gilt nach acht Wochen als erteilt, die tagungsfreie Zeit zählt nicht) und rechnet über `BVG.Mandatare`. OGH
  RS0053508 zitiert noch die Fassung BGBl 1979/134 (ohne „Ansonsten“ und ohne Abs 2); das Modell folgt dem geltenden Text. Was „sinngemäß“ für den
  Landtag ändert (Landtag statt Nationalrat, Landtagspräsident, die tagungsfreie Zeit des Landtages), ist Parameter oder Eingabe; die Landesverfassungen
  regeln das Nähere.
* Art 97 Abs 3 nennt als Voraussetzungen „offenkundig“, „nicht wieder gutzumachend“, „nicht rechtzeitig zusammentreten kann“, „höhere Gewalt“. Das
  sind Wertungen; das Modell führt sie als `Wertung` mit Voreinstellung `offen`.
* Art 98 Satz 2: „innerhalb von acht Wochen nach dem Tag, an dem der Gesetzesbeschluss beim Bundeskanzleramt eingelangt ist“. Wie bei Art 42 Abs 3
  rechnet das Modell acht Wochen als 56 Tage nach dem Einlangen; ob ein Fristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag
  rückt, wurde nicht geprüft.
* Art 98 Satz 3 sagt nur, was vor Ablauf der Frist gilt; nach Ablauf gilt die Zustimmung als erteilt, wenn keine Verweigerung mitgeteilt wurde.
  Eine verspätete Verweigerung ist nach dem Wortlaut wirkungslos (Annahme).

## Befunde

* **Ein Drittel genügt, ein Mitglied weniger nicht** (`einholung_grenzfaelle`): Bei neun Ausschussmitgliedern verlangen drei die Einholung, zwei nicht.
* **Zustimmung des Landtages nach Maßnahme** (`landtag_zustimmung_faelle`): Verhaftung (außer auf frischer Tat bei einem Verbrechen) und Hausdurchsuchung
  brauchen sie immer; jede andere Verfolgung nur, wenn der Zusammenhang nicht offensichtlich fehlt.
* **Verfolgung unterbleibt und Frist** (`landtag_verfolgung_unterbleibt`, `landtag_frist_faelle`): Auf Verlangen unterbleibt jede Verfolgungshandlung; die
  Zustimmung gilt nach acht Wochen als erteilt (wie `Mandatare.zustimmungsfrist_grenze`).
* **Notverordnung, feststehend schlägt offen** (`notverordnung_beispiele`): Eine einzige verletzte Schranke macht sie unzulässig, auch wenn die
  Wertungen offen sind; ohne Schranke und mit offenen Wertungen bleibt sie offen.
* **Die Acht-Wochen-Frist beidseitig** (`zustimmung_stand_beispiele`): Am 56. Tag noch offen, am 57. Tag gilt die Zustimmung als erteilt; eine
  Verweigerung am 56. Tag wirkt, am 57. nicht mehr.
* **Nicht-Leerheit:** `landesgesetz_beispiele` und `kundmachung_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die Beurkundung und Gegenzeichnung bestimmt die Landesverfassung; das Modell nimmt sie als Tatsachen. Die Zahl der Ausschussmitglieder
und die Tage seit dem Einlangen sind Parameter.

**Mutationstest:** 41 Mutanten, 37 gültig, 37 getötet, 0 überlebt, 4 ungültig; `landtagZustimmungsstand` ist ein reiner Aufruf von `Mandatare.zustimmungsstand` und hat keinen gültigen Mutanten, `landtag_frist_faelle` hat deshalb keinen brechenden; ein von Hand gebauter Mutant (Ergebnis fest `erteilt`) bricht den Satz, und die Sätze des Moduls `BVG.Mandatare` prüfen die Rechenregel selbst. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art96/abs2: Verweisvorschrift (Art 32 und 33 gelten auch für die Sitzungen der Landtage); die Artikel liegen in einem anderen Paket.
* @nicht-modelliert art96/abs3: Ermächtigung an den Landesgesetzgeber („kann“) mit Verweis auf Art 56 Abs 2 bis 4; diese Artikel liegen in einem anderen Paket.
* @nicht-modelliert art97/abs3/satz3: Pflicht, den Landtag einzuberufen, sobald das Hindernis für sein Zusammentreten weggefallen ist, mit Verweis auf Art 18 Abs 4 (anderes Paket); keine Zahl und keine Frist.
* @nicht-modelliert art98/t1/satz1: Pflicht zur Bekanntgabe „unmittelbar“ nach der Beschlussfassung ohne Frist; die Acht-Wochen-Frist ab Einlangen steht in Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 96, 97, 98 B-VG: Verfolgung eines Landtagsabgeordneten und Einholung der Entscheidung (ein Drittel des Ausschusses, OGH RS0053508), Zustandekommen eines Landesgesetzes, Zustimmung der Bundesregierung bei Mitwirkung von Bundesorganen, vorläufige gesetzändernde Verordnungen mit sechs Schranken (feststehend schlägt offen), Zustimmung der Bundesregierung binnen acht Wochen (56 Tage, Zustimmung gilt danach als erteilt) | `landtag_zustimmung_faelle`, `einholung_grenzfaelle`, `landesgesetz_beispiele`, `notverordnung_beispiele`, `zustimmung_stand_beispiele`, `kundmachung_beispiele`

namespace AustrianLawLean.BVG.Landesgesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 96: Immunität der Landtagsabgeordneten -/

open AustrianLawLean.BVG.Mandatare (Massnahme Zustimmung)

/-- Art 96 Abs 1 mit Art 57 Abs 2 und 3 Satz 1: Bedarf die Maßnahme gegen ein Mitglied des Landtages der Zustimmung des Landtages (`ja`), ist keine nötig
    (`nein`) oder hängt es von einer offenen Wertung ab (`offen`)? Die Verhaftung braucht sie außer bei Ergreifung auf frischer Tat bei Verübung eines
    Verbrechens, die Hausdurchsuchung immer, jede andere Verfolgung nur, wenn die Tat nicht offensichtlich ohne Zusammenhang mit der politischen Tätigkeit
    ist. Das gilt für die Verhaftung, die Hausdurchsuchung und die behördliche Verfolgung, nicht für Äußerungen und Abstimmungen (Art 57 Abs 1). Die
    Rechenregel liegt in `Mandatare.zustimmungErforderlich`; die Vernehmung als Beschuldigter ohne Zustimmung verletzt das Gesetz (OGH RS0053504).
    @key art96/abs1 -/
def zustimmungDesLandtagesErforderlich (m : Massnahme) (frischeTatBeiVerbrechen : Bool) (offensichtlichOhneZusammenhang : Wertung) : Wertung :=
  Mandatare.zustimmungErforderlich m frischeTatBeiVerbrechen offensichtlichOhneZusammenhang

/-- Alle drei Maßnahmen und ihre Ausgänge für den Landtag. -/
theorem landtag_zustimmung_faelle :
    zustimmungDesLandtagesErforderlich .verhaftung true offen = nein ∧ zustimmungDesLandtagesErforderlich .verhaftung false ja = ja ∧
    zustimmungDesLandtagesErforderlich .hausdurchsuchung false ja = ja ∧
    zustimmungDesLandtagesErforderlich .sonstigeVerfolgung false ja = nein ∧
    zustimmungDesLandtagesErforderlich .sonstigeVerfolgung false nein = ja ∧
    zustimmungDesLandtagesErforderlich .sonstigeVerfolgung false offen = offen := by decide

/-- Art 96 Abs 1 mit Art 57 Abs 3 Satz 2 nach OGH RS0053508: Die zur Verfolgung berufene Behörde entscheidet den Zusammenhang als Vorfrage selbst; sie hat
    die Entscheidung des Landtages einzuholen, wenn dies der Abgeordnete oder ein Drittel der Mitglieder des mit diesen Angelegenheiten betrauten
    ständigen Ausschusses verlangt (ein Drittel: dreimal die Zahl der Verlangenden mindestens die Zahl der Mitglieder; ohne Mitglieder nie).
    @key art96/abs1 -/
def einholungNoetig (verlangtVomAbgeordneten : Bool) (verlangendeMitglieder ausschussmitglieder : Nat) : Bool :=
  Mandatare.entscheidungEinzuholen verlangtVomAbgeordneten verlangendeMitglieder ausschussmitglieder

/-- Grenzfälle beidseitig: bei neun Ausschussmitgliedern genügen drei Verlangende, zwei nicht; der Abgeordnete allein genügt immer; ohne Ausschuss
    kein Verlangen. -/
theorem einholung_grenzfaelle :
    einholungNoetig false 3 9 = true ∧ einholungNoetig false 2 9 = false ∧ einholungNoetig true 0 9 = true ∧
    einholungNoetig false 0 0 = false ∧ einholungNoetig false 1 1 = true ∧ einholungNoetig false 4 10 = true ∧ einholungNoetig false 3 10 = false := by decide

/-- Art 96 Abs 1 mit Art 57 Abs 3 Satz 3: Im Falle eines solchen Verlangens hat jede behördliche Verfolgungshandlung sofort zu unterbleiben oder ist
    abzubrechen (`some true`); ohne Verlangen sagt der Satz nichts (`none`).
    @key art96/abs1 -/
def verfolgungUnterbleibt (verlangt : Bool) : Option Bool := Mandatare.verfolgungMussUnterbleiben verlangt

/-- Beide Seiten. -/
theorem landtag_verfolgung_unterbleibt :
    verfolgungUnterbleibt true = some true ∧ verfolgungUnterbleibt false = none := ⟨rfl, rfl⟩

/-- Art 96 Abs 1 mit Art 57 Abs 4: Die Zustimmung des Landtages gilt als erteilt, wenn er über das Ersuchen nicht innerhalb von acht Wochen (56 Tage ohne den
    Tag des Ersuchens; die tagungsfreie Zeit `frei` des Landtages zählt nicht) entschieden hat. Die Rechenregel liegt in `Mandatare.zustimmungsstand`.
    @key art96/abs1 -/
def landtagZustimmungsstand (frei : Datum → Bool) (ersuchen heute : Datum) (entscheidung : Option (Datum × Bool)) : Zustimmung :=
  Mandatare.zustimmungsstand frei ersuchen heute entscheidung

/-- Ersuchen am 1. Februar 2027: am 29. März noch ausstehend, am 30. März gilt die Zustimmung als erteilt; eine Verweigerung am 29. März wirkt. -/
theorem landtag_frist_faelle :
    landtagZustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 29⟩ none = .ausstehend ∧
    landtagZustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 30⟩ none = .erteilt ∧
    landtagZustimmungsstand (fun _ => false) ⟨2027, 2, 1⟩ ⟨2027, 3, 29⟩ (some (⟨2027, 3, 29⟩, false)) = .verweigert := by
  decide +kernel

/-! ### Art 97: Landesgesetz -/

/-- Die Schritte zu einem Landesgesetz. -/
structure Landesgesetz where
  /-- Der Landtag hat beschlossen. -/
  beschlussDesLandtages : Bool
  /-- Beurkundung nach den Bestimmungen der Landesverfassung. -/
  beurkundung : Bool
  /-- Gegenzeichnung nach den Bestimmungen der Landesverfassung. -/
  gegenzeichnung : Bool
  /-- Kundmachung durch den Landeshauptmann im Landesgesetzblatt. -/
  kundmachungDurchLandeshauptmannImLgbl : Bool
  deriving DecidableEq, Repr

/-- Art 97 Abs 1: Zu einem Landesgesetz sind der Beschluss des Landtages, die Beurkundung und Gegenzeichnung nach der Landesverfassung und die
    Kundmachung durch den Landeshauptmann im Landesgesetzblatt erforderlich. Fehlt ein Schritt, ist es verletzt; sind alle vorhanden, ist
    nichts ausgeschlossen (weitere Erfordernisse der Landesverfassung prüft das Modell nicht).
    @key art97/abs1 -/
def Landesgesetz.beurteilung (g : Landesgesetz) : Beurteilung :=
  if g.beschlussDesLandtages && g.beurkundung && g.gegenzeichnung && g.kundmachungDurchLandeshauptmannImLgbl then .nichtAusgeschlossen
  else .verletzt

/-- Jeder Schritt ist nötig. -/
theorem landesgesetz_beispiele :
    Landesgesetz.beurteilung ⟨true, true, true, true⟩ = .nichtAusgeschlossen ∧
    Landesgesetz.beurteilung ⟨false, true, true, true⟩ = .verletzt ∧
    Landesgesetz.beurteilung ⟨true, false, true, true⟩ = .verletzt ∧
    Landesgesetz.beurteilung ⟨true, true, false, true⟩ = .verletzt ∧
    Landesgesetz.beurteilung ⟨true, true, true, false⟩ = .verletzt := by decide

/-- Art 97 Abs 2: Sieht ein Landesgesetz bei der Vollziehung die Mitwirkung von Bundesorganen vor, muss die Zustimmung der Bundesregierung
    eingeholt werden. Ohne Mitwirkung sagt der Absatz nichts (`nichtErfasst`).
    @key art97/abs2 -/
def zustimmungBeiMitwirkung (mitwirkungBundesorgane zustimmungBundesregierung : Bool) : Beurteilung :=
  if !mitwirkungBundesorgane then .nichtErfasst
  else if zustimmungBundesregierung then .nichtAusgeschlossen else .verletzt

/-- Alle Ausgänge. -/
theorem mitwirkung_faelle :
    zustimmungBeiMitwirkung true true = .nichtAusgeschlossen ∧ zustimmungBeiMitwirkung true false = .verletzt ∧
    zustimmungBeiMitwirkung false false = .nichtErfasst ∧ zustimmungBeiMitwirkung false true = .nichtErfasst := by decide

/-- Eine vorläufige gesetzändernde Verordnung der Landesregierung (Art 97 Abs 3 und 4). -/
structure Notverordnung where
  /-- Sofortige Erlassung zur Abwehr eines offenkundigen, nicht wieder gutzumachenden Schadens für die Allgemeinheit nötig? -/
  schadenAbzuwehren : Wertung := .offen
  /-- Der Landtag kann nicht rechtzeitig zusammentreten oder ist durch höhere Gewalt behindert? -/
  landtagVerhindert : Wertung := .offen
  /-- Einvernehmen mit einem nach dem Grundsatz der Verhältniswahl bestellten Ausschuss des Landtages. -/
  einvernehmenMitAusschuss : Bool
  /-- Schranke: Abänderung landesverfassungsgesetzlicher Bestimmungen. -/
  aendertLandesverfassung : Bool
  /-- Schranke: dauernde finanzielle Belastung des Landes. -/
  belastetLandDauernd : Bool
  /-- Schranke: finanzielle Belastung des Bundes oder der Gemeinden. -/
  belastetBundOderGemeinden : Bool
  /-- Schranke: finanzielle Verpflichtungen der Staatsbürger. -/
  verpflichtetStaatsbuerger : Bool
  /-- Schranke: Veräußerung von Landesvermögen. -/
  veraeussertLandesvermoegen : Bool
  /-- Schranke: Maßnahmen in Angelegenheiten der Kammern für Arbeiter und Angestellte auf land- und forstwirtschaftlichem Gebiet. -/
  betrifftLandarbeiterkammern : Bool

/-- Keine der sechs Schranken des Abs 4 ist berührt. -/
def Notverordnung.ohneSchranke (n : Notverordnung) : Bool :=
  !(n.aendertLandesverfassung || n.belastetLandDauernd || n.belastetBundOderGemeinden || n.verpflichtetStaatsbuerger ||
    n.veraeussertLandesvermoegen || n.betrifftLandarbeiterkammern)

/-- Art 97 Abs 3 Satz 1 und Abs 4: Die Landesregierung kann im Einvernehmen mit dem Ausschuss vorläufige gesetzändernde Verordnungen treffen, wenn
    die beiden Wertungen (Schaden, Verhinderung des Landtages) zu bejahen sind; Abs 4 zieht Schranken, die jedenfalls nicht überschritten werden
    dürfen. Feststehend schlägt offen: Fehlt das Einvernehmen oder ist eine Schranke berührt, ist es `nein`, auch wenn die Wertungen offen sind.
    @key art97/abs3/satz1, art97/abs4 -/
def Notverordnung.zulaessig (n : Notverordnung) : Wertung :=
  und (ofBool (n.einvernehmenMitAusschuss && n.ohneSchranke)) (und n.schadenAbzuwehren n.landtagVerhindert)

/-- Muster: Einvernehmen, keine Schranke, beide Wertungen offen. -/
def musterNotverordnung : Notverordnung :=
  { einvernehmenMitAusschuss := true, aendertLandesverfassung := false, belastetLandDauernd := false, belastetBundOderGemeinden := false,
    verpflichtetStaatsbuerger := false, veraeussertLandesvermoegen := false, betrifftLandarbeiterkammern := false }

/-- Jeder Ausgang: beide Wertungen `ja` ergibt `ja`; offen bleibt offen; eine berührte Schranke oder fehlendes Einvernehmen ergibt `nein`, auch bei
    offenen Wertungen; eine verneinte Wertung ergibt `nein`. Jede der sechs Schranken wirkt einzeln. -/
theorem notverordnung_beispiele :
    { musterNotverordnung with schadenAbzuwehren := ja, landtagVerhindert := ja }.zulaessig = ja ∧
    musterNotverordnung.zulaessig = offen ∧
    { musterNotverordnung with schadenAbzuwehren := ja }.zulaessig = offen ∧
    { musterNotverordnung with schadenAbzuwehren := nein }.zulaessig = nein ∧
    { musterNotverordnung with einvernehmenMitAusschuss := false }.zulaessig = nein ∧
    { musterNotverordnung with aendertLandesverfassung := true }.zulaessig = nein ∧
    { musterNotverordnung with belastetLandDauernd := true }.zulaessig = nein ∧
    { musterNotverordnung with belastetBundOderGemeinden := true }.zulaessig = nein ∧
    { musterNotverordnung with verpflichtetStaatsbuerger := true }.zulaessig = nein ∧
    { musterNotverordnung with veraeussertLandesvermoegen := true }.zulaessig = nein ∧
    { musterNotverordnung with betrifftLandarbeiterkammern := true }.zulaessig = nein := by decide

/-- Art 97 Abs 3 Satz 2: Die vorläufigen gesetzändernden Verordnungen sind von der Landesregierung unverzüglich der Bundesregierung zur Kenntnis zu bringen.
    „Unverzüglich“ ist eine Wertung (ohne Zahl im Text); ohne Mitteilung ist die Pflicht verletzt (`nein`), mit Mitteilung hängt es an der Wertung.
    @key art97/abs3/satz2 -/
def kenntnisgabeEntspricht (mitgeteilt : Bool) (unverzueglich : Wertung) : Wertung :=
  und (ofBool mitgeteilt) unverzueglich

/-- Alle Ausgänge. -/
theorem kenntnisgabe_faelle :
    kenntnisgabeEntspricht true ja = ja ∧ kenntnisgabeEntspricht true offen = offen ∧ kenntnisgabeEntspricht true nein = nein ∧
    kenntnisgabeEntspricht false ja = nein := by decide

/-! ### Art 98: Zustimmung der Bundesregierung zu einem Gesetzesbeschluss -/

/-- Art 98 Satz 2: acht Wochen sind im Modell 56 Tage (wie Art 42 Abs 3 im Modul `BVG.Bundesrat`). -/
def zustimmungsfristTage : Nat := 56

/-- Der Stand der Zustimmung. -/
inductive Zustimmungsstand where
  /-- Die Bundesregierung hat ausdrücklich zugestimmt. -/
  | ausdruecklichErteilt
  /-- Die Frist ist abgelaufen, ohne dass innerhalb der Frist eine Verweigerung mitgeteilt wurde: Die Zustimmung gilt als erteilt. -/
  | alsErteiltGeltend
  /-- Die Bundesregierung hat innerhalb der Frist die Verweigerung mitgeteilt. -/
  | verweigert
  /-- Ausdrückliche Zustimmung und rechtzeitige Verweigerung zugleich; der Text sagt nichts. -/
  | widerspruechlich
  /-- Die Frist läuft noch und weder Zustimmung noch Verweigerung liegen vor. -/
  | nochOffen
  deriving DecidableEq, Repr

/-- Art 98 Satz 2: Der Stand der Zustimmung `tage` Tage nach dem Einlangen des Gesetzesbeschlusses beim Bundeskanzleramt. `verweigerungAmTag` ist der Tag
    (gezählt ab dem Einlangen), an dem die Verweigerung mitgeteilt wurde. Die Zustimmung gilt als erteilt, wenn nicht innerhalb von 56 Tagen eine
    Verweigerung mitgeteilt wurde; eine spätere Verweigerung ändert nichts (Annahme).
    @key art98/t1/satz2 -/
def zustimmungStand (tage : Nat) (ausdruecklich : Bool) (verweigerungAmTag : Option Nat) : Zustimmungsstand :=
  let rechtzeitigVerweigert := match verweigerungAmTag with
    | some t => t ≤ zustimmungsfristTage
    | none => false
  if ausdruecklich && rechtzeitigVerweigert then .widerspruechlich
  else if ausdruecklich then .ausdruecklichErteilt
  else if rechtzeitigVerweigert then .verweigert
  else if zustimmungsfristTage < tage then .alsErteiltGeltend
  else .nochOffen

/-- Grenzfälle beidseitig: am 56. Tag noch offen, am 57. gilt die Zustimmung als erteilt; Verweigerung am 56. Tag wirkt, am 57. nicht mehr. -/
theorem zustimmung_stand_beispiele :
    zustimmungStand 56 false none = .nochOffen ∧ zustimmungStand 57 false none = .alsErteiltGeltend ∧
    zustimmungStand 56 false (some 56) = .verweigert ∧ zustimmungStand 60 false (some 57) = .alsErteiltGeltend ∧
    zustimmungStand 10 true none = .ausdruecklichErteilt ∧ zustimmungStand 10 true (some 5) = .widerspruechlich := by decide

/-- Art 98 Satz 3: Vor Ablauf der Frist darf die Kundmachung nur erfolgen, wenn die Bundesregierung die ausdrückliche Zustimmung mitgeteilt hat. Der Satz
    nennt nur eine notwendige Bedingung vor Fristablauf: Bei Verweigerung oder offener Frist ohne ausdrückliche Zustimmung ist die Kundmachung
    `verletzt`; sonst ist sie `nichtAusgeschlossen` (nicht „zulässig“: ob nach Fristablauf oder bei als erteilt geltender Zustimmung weitere Erfordernisse
    bestehen, sagt Art 98 nicht). Bei Widerspruch (Zustimmung und rechtzeitige Verweigerung) sagt der Text nichts (`none`).
    @key art98/t1/satz3 -/
def kundmachungNichtAusgeschlossen : Zustimmungsstand → Option Beurteilung
  | .ausdruecklichErteilt => some .nichtAusgeschlossen
  | .alsErteiltGeltend => some .nichtAusgeschlossen
  | .verweigert => some .verletzt
  | .nochOffen => some .verletzt
  | .widerspruechlich => none

/-- Alle fünf Stände. -/
theorem kundmachung_beispiele :
    kundmachungNichtAusgeschlossen .ausdruecklichErteilt = some .nichtAusgeschlossen ∧
    kundmachungNichtAusgeschlossen .alsErteiltGeltend = some .nichtAusgeschlossen ∧
    kundmachungNichtAusgeschlossen .verweigert = some .verletzt ∧ kundmachungNichtAusgeschlossen .nochOffen = some .verletzt ∧
    kundmachungNichtAusgeschlossen .widerspruechlich = none := by decide

end AustrianLawLean.BVG.Landesgesetz
