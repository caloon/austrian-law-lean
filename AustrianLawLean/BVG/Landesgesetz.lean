import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.Gerichtsbarkeit

/-!
# Landtag und Landesgesetz: Immunität, Zustandekommen, Notverordnung, Zustimmung der Bundesregierung (Art 96, 97, 98 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 96 (`NOR40045808`), Art. 97 (`NOR40211955`), Art. 98 (`NOR40211954`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Verfolgung eines Landtagsabgeordneten und die Einholung der Entscheidung des
Landtages nach der Rechtsprechung zur Immunität (Art 96 Abs 1), die Voraussetzungen eines Landesgesetzes (Art 97 Abs 1), die Zustimmung der
Bundesregierung bei Mitwirkung von Bundesorganen (Art 97 Abs 2), die vorläufigen gesetzändernden Verordnungen der Landesregierung samt ihren
Schranken (Art 97 Abs 3 und 4) und die Zustimmung der Bundesregierung zu einem Gesetzesbeschluss mit der Frist von acht Wochen (Art 98). Die
Immunität der Mitglieder des Nationalrates (Art 57), der Verzicht auf das Mandat (Art 56) und die Öffentlichkeit der Sitzungen (Art 32 und 33) stehen
im Text zu Art 96 nur als Verweise; die Module dazu gehören zu einem anderen Paket und sind hier nicht importiert. Die Landesverfassungen stehen in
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
* Art 96 Abs 1 verweist für die Immunität der Landtagsabgeordneten auf Art 57. Der Inhalt der Immunität (Verfolgung nur bei offensichtlich fehlendem
  Zusammenhang mit der politischen Tätigkeit, Einholung der Entscheidung auf Verlangen) steht nicht im Text von Art 96, sondern im Rechtssatz OGH
  RS0053508, der Art 57 Abs 3 in einer früheren Fassung (BGBl 1979/134) zitiert. Das Modell rechnet nach dem Rechtssatz; ob Art 57 heute noch genau so
  lautet, wurde nicht geprüft (Art 57 liegt in einem anderen Paket).
* Art 97 Abs 3 nennt als Voraussetzungen „offenkundig“, „nicht wieder gutzumachend“, „nicht rechtzeitig zusammentreten kann“, „höhere Gewalt“. Das
  sind Wertungen; das Modell führt sie als `Wertung` mit Voreinstellung `offen`.
* Art 98 Satz 2: „innerhalb von acht Wochen nach dem Tag, an dem der Gesetzesbeschluss beim Bundeskanzleramt eingelangt ist“. Wie bei Art 42 Abs 3
  rechnet das Modell acht Wochen als 56 Tage nach dem Einlangen; ob ein Fristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag
  rückt (Art 5 EuFrÜb), wurde nicht geprüft.
* Art 98 Satz 3 sagt nur, was vor Ablauf der Frist gilt; nach Ablauf gilt die Zustimmung als erteilt, wenn keine Verweigerung mitgeteilt wurde.
  Eine verspätete Verweigerung ist nach dem Wortlaut wirkungslos (Annahme).

## Befunde

* **Ein Drittel genügt, ein Mitglied weniger nicht** (`einholung_grenzfaelle`): Bei neun Ausschussmitgliedern verlangen drei die Einholung, zwei nicht.
* **Zustimmung oder offensichtlich kein Zusammenhang** (`verfolgung_faelle`): Ohne Zustimmung bleibt die Verfolgung bei offenem Zusammenhang offen;
  steht ein Zusammenhang fest, ist sie unzulässig.
* **Notverordnung, feststehend schlägt offen** (`notverordnung_beispiele`): Eine einzige verletzte Schranke macht sie unzulässig, auch wenn die
  Wertungen offen sind; ohne Schranke und mit offenen Wertungen bleibt sie offen.
* **Die Acht-Wochen-Frist beidseitig** (`zustimmung_stand_beispiele`): Am 56. Tag noch offen, am 57. Tag gilt die Zustimmung als erteilt; eine
  Verweigerung am 56. Tag wirkt, am 57. nicht mehr.
* **Nicht-Leerheit:** `landesgesetz_beispiele` und `kundmachung_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die Beurkundung und Gegenzeichnung bestimmt die Landesverfassung; das Modell nimmt sie als Tatsachen. Die Zahl der Ausschussmitglieder
und die Tage seit dem Einlangen sind Parameter.

**Mutationstest:** 49 Mutanten, 49 gültig, 49 getötet, 0 überlebt; alle Sätze und Definitionen mit Killer. Ein erster Überlebender (Ausschuss mit genau einem Mitglied in `einholungNoetig`) wurde durch einen Grenzfall getötet. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art96/abs2: Verweisvorschrift (Art 32 und 33 gelten auch für die Sitzungen der Landtage); die Artikel liegen in einem anderen Paket.
* @nicht-modelliert art96/abs3: Ermächtigung an den Landesgesetzgeber („kann“) mit Verweis auf Art 56 Abs 2 bis 4; diese Artikel liegen in einem anderen Paket.
* @nicht-modelliert art97/abs3/satz2: Pflicht „unverzüglich“ ohne Zahl oder Frist, zu erfüllen gegenüber der Bundesregierung; die Wertung „unverzüglich“ hat kein Merkmal im Text.
* @nicht-modelliert art97/abs3/satz3: Pflicht, den Landtag einzuberufen, sobald das Hindernis für sein Zusammentreten weggefallen ist, mit Verweis auf Art 18 Abs 4 (anderes Paket); keine Zahl und keine Frist.
* @nicht-modelliert art98/t1/satz1: Pflicht zur Bekanntgabe „unmittelbar“ nach der Beschlussfassung ohne Frist; die Acht-Wochen-Frist ab Einlangen steht in Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Landesgesetz

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BVG.Gerichtsbarkeit (Beurteilung)

/-! ### Art 96: Immunität der Landtagsabgeordneten -/

/-- Art 96 Abs 1 mit Art 57 Abs 3 nach OGH RS0053508: Ein Mitglied des Landtages darf ohne Zustimmung des Landtages wegen einer strafbaren Handlung
    nur verfolgt werden, wenn diese offensichtlich in keinem Zusammenhang mit der politischen Tätigkeit steht. Mit Zustimmung ist die Verfolgung
    zulässig; ohne Zustimmung hängt sie an der Wertung des Zusammenhangs (`offen`, wenn nicht entschieden). Die Vernehmung als Beschuldigter ohne
    Zustimmung der gesetzgebenden Körperschaft verletzt das Gesetz (OGH RS0053504).
    @key art96/abs1 -/
def verfolgungZulaessig (zustimmungLandtag : Bool) (offensichtlichKeinZusammenhang : Wertung) : Wertung :=
  oder (ofBool zustimmungLandtag) offensichtlichKeinZusammenhang

/-- Alle Ausgänge: mit Zustimmung `ja`; ohne Zustimmung gleich der Wertung (`ja`, `nein`, `offen`). -/
theorem verfolgung_faelle :
    verfolgungZulaessig true nein = ja ∧ verfolgungZulaessig true offen = ja ∧
    verfolgungZulaessig false ja = ja ∧ verfolgungZulaessig false nein = nein ∧ verfolgungZulaessig false offen = offen := by decide

/-- Art 96 Abs 1 mit Art 57 Abs 3 nach OGH RS0053508: Die zur Verfolgung berufene Behörde entscheidet den Zusammenhang als Vorfrage selbst; sie hat
    die Entscheidung des Landtages einzuholen, wenn dies der Abgeordnete oder ein Drittel der Mitglieder des mit diesen Angelegenheiten betrauten
    ständigen Ausschusses verlangt (ein Drittel: dreimal die Zahl der Verlangenden mindestens die Zahl der Mitglieder; ohne Mitglieder nie).
    @key art96/abs1 -/
def einholungNoetig (verlangtVomAbgeordneten : Bool) (verlangendeMitglieder ausschussmitglieder : Nat) : Bool :=
  verlangtVomAbgeordneten || (0 < ausschussmitglieder && ausschussmitglieder ≤ 3 * verlangendeMitglieder)

/-- Grenzfälle beidseitig: bei neun Ausschussmitgliedern genügen drei Verlangende, zwei nicht; der Abgeordnete allein genügt immer; ohne Ausschuss
    kein Verlangen. -/
theorem einholung_grenzfaelle :
    einholungNoetig false 3 9 = true ∧ einholungNoetig false 2 9 = false ∧ einholungNoetig true 0 9 = true ∧
    einholungNoetig false 0 0 = false ∧ einholungNoetig false 1 1 = true ∧ einholungNoetig false 4 10 = true ∧ einholungNoetig false 3 10 = false := by decide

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

/-- Art 98 Satz 3: Vor Ablauf der Frist darf die Kundmachung nur erfolgen, wenn die Bundesregierung die ausdrückliche Zustimmung mitgeteilt hat;
    gilt die Zustimmung als erteilt, ist die Kundmachung nach Ablauf zulässig. Bei Verweigerung oder offener Frist ist sie nicht zulässig; bei
    Widerspruch sagt der Text nichts (`none`).
    @key art98/t1/satz3 -/
def kundmachungZulaessig : Zustimmungsstand → Option Bool
  | .ausdruecklichErteilt => some true
  | .alsErteiltGeltend => some true
  | .verweigert => some false
  | .nochOffen => some false
  | .widerspruechlich => none

/-- Alle fünf Stände. -/
theorem kundmachung_beispiele :
    kundmachungZulaessig .ausdruecklichErteilt = some true ∧ kundmachungZulaessig .alsErteiltGeltend = some true ∧
    kundmachungZulaessig .verweigert = some false ∧ kundmachungZulaessig .nochOffen = some false ∧
    kundmachungZulaessig .widerspruechlich = none := by decide

end AustrianLawLean.BVG.Landesgesetz
