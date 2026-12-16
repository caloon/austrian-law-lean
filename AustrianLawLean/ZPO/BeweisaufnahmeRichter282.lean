import AustrianLawLean.ZPO.Beweisaufnahme276

/-!
# Beweisaufnahme durch beauftragte oder ersuchte Richter (§§ 282 bis 285 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 282 (`NOR12020418`), § 283 (`NOR40030246`), § 284 (`NOR12020420`), § 285 (`NOR12020421`).

Zitate:
* **§ 282 ZPO:**
  * § 282: „Mit Beweisaufnahmen, welche außerhalb der Verhandlungstagsatzung am Orte des Processgerichtes oder in dessen Nähe stattzufinden haben, ist ein Mitglied des Processgerichtes, und zwar in der Regel ein Mitglied des zur Entscheidung der Rechtssache berufenen Senates zu beauftragen.“
* **§ 283 ZPO:**
  * § 283 Abs 1: „Ersuchschreiben, welche wegen einer Beweisaufnahme erlassen werden, die außerhalb des Geltungsgebietes dieses Gesetzes stattfinden soll, können dem Beweisführer auf seinen Antrag behufs Übermittlung an die ersuchte Behörde übergeben werden.“
  * § 283 Abs 2 Satz 1: „Auf Antrag des Beweisführers kann ferner das Gericht gestatten, dass von der Erlassung eines Ersuchschreibens abgesehen und der Beweisführer ermächtigt werde, eine den Gesetzen des Staatsgebietes, in welchem die Beweisaufnahme erfolgen soll, entsprechende öffentliche Urkunde über die Beweisaufnahme beizubringen.“
  * § 283 Abs 2 Satz 2: „Der Beweisführer hat den Gegner, wenn möglich, von Ort und Zeit der Beweisaufnahme so zeitig zu benachrichtigen, dass letzter seine Rechte bei der Beweisaufnahme in geeigneter Art wahrzunehmen vermag.“
  * § 283 Abs 2 Satz 3: „Ist die Benachrichtigung unterblieben, so hat das erkennende Gericht nach sorgfältiger Erwägung aller Umstände zu entscheiden, ob und inwieweit der Beweisführer zur Benützung der aufgenommenen Beweise in der mündlichen Verhandlung berechtigt sei.“
  * § 283 Abs 3 Satz 1: „Für die Vorlegung der Acten über die Beweisaufnahme ist in beiden Fällen eine Frist zu bestimmen, deren fruchtloser Ablauf die im §.“
  * § 283 Abs 3 Satz 2: „279 bezeichneten Rechtsfolgen nach sich zieht.“
* **§ 284 ZPO:**
  * § 284 Abs 1: „Dem Richter, welcher eine Beweisaufnahme infolge eines Auftrages oder Ersuchens vollzieht, kommen die Befugnisse zu, welche von dem Vorsitzenden bei einer Beweisaufnahme ausgeübt werden, die vor dem erkennenden Gerichte vor sich geht.“
  * § 284 Abs 2: „Andere auf die Beweisaufnahme sich beziehende richterliche Verfügungen kann ein solcher Richter insoweit treffen, als sie nicht ausdrücklich dem Processgerichte zugewiesen sind.“
* **§ 285 ZPO:**
  * § 285 Abs 1 Satz 1: „Ergibt sich bei der Beweisaufnahme vor einem beauftragten oder ersuchten Richter ein Streit, von dessen Erledigung die Fortsetzung der Beweisaufnahme abhängig, zu dessen Entscheidung der mit der Beweisaufnahme betraute Richter jedoch nicht berechtigt ist, so hat über seinen Bericht die Erledigung des Streites durch das Processgericht zu erfolgen.“
  * § 285 Abs 1 Satz 2: „Die Tagsatzung zur Verhandlung über diesen Zwischenstreit ist vom Processgerichte von amtswegen anzuberaumen.“
  * § 285 Abs 2 Satz 1: „Wenn im Verlaufe der durch einen beauftragten oder ersuchten Richter stattfindenden Beweisaufnahme behufs Durchführung oder Vollendung der Beweisaufnahme an ein anderes Gericht ein Ersuchen gestellt werden muss, so ist dasselbe unmittelbar von dem mit der Beweisaufnahme betrauten Richter zu stellen.“
  * § 285 Abs 2 Satz 2: „Derselbe ist auch befugt, ein anderes Gericht um die Aufnahme des Beweises zu ersuchen, falls sich Gründe ergeben, welche die Beweisaufnahme vor diesem Gerichte als sachgemäß erscheinen lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Beweisaufnahme vor dem erkennenden Gericht und die Befristung nach § 279 stehen in `Beweisaufnahme276`; die Regeln über die Beweisbedürftigkeit in `Beweisregeln266`.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 282 (2 Treffer), § 283 (2), § 284 (0), § 285 (0). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 282, OGH **RS0040370** (`ECLI:AT:OGH0002:1958:RS0040370`, 3Nd38/58; 1958-04-25): »Die Bestimmung der Sachverständigengebühren obliegt dem ersuchten Richter.« Einordnung: Die Bestimmung der Sachverständigengebühren obliegt dem ersuchten Richter; stützt `verfuegungDurchRichter` (keine ausdrückliche Zuweisung an das Prozessgericht).
* § 283, OGH **RS0040373** (`ECLI:AT:OGH0002:1963:RS0040373`, 7Ob6/63; 1963-01-23): »Gegen einen Beschluß nach § 283 Abs 2 ZPO ist ein Rekurs zulässig.« Einordnung: Gegen einen Beschluss nach § 283 Abs 2 ist ein Rekurs zulässig; modelliert in `rekursGegenBeschluss`.
* § 283, OGH **RS0040362** (`ECLI:AT:OGH0002:1973:RS0040362`, 2Ob158/72; 20Ds3/23f; 2023-12-15): »Eine Fristsetzung im Sinne des § 279 ZPO setzt - vom Fall des § 283 Abs 3 ZPO abgesehen - immer einen Antrag des Gegners der beweisführenden Partei voraus.« Einordnung: Eine Fristsetzung im Sinn des § 279 setzt, vom Fall des § 283 Abs 3 abgesehen, immer einen Antrag des Gegners der beweisführenden Partei voraus; modelliert in `fristVorzulegen` (hier ohne Antrag).
* § 282, gelesen, nicht verwertet: RS0108945 (Nachholung erforderlicher Beweisaufnahmen durch einen beauftragten Richter im Verfahren nach § 7 Abs 3 EO) betrifft das Exekutionsverfahren; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **‚Beschluss nach § 283 Abs 2‘ (RS0040373):** Der Rechtssatz sagt nicht, ob er den Beschluss über die Gestattung (Satz 1) oder die Entscheidung über die Benützung der Beweise bei unterbliebener Benachrichtigung (Satz 3) meint. Das Modell entscheidet das nicht: Welche der beiden Beschlussarten der Rechtssatz meint, ist eine Wertung als Eingabe (`rekursGegenBeschluss`, Voreinstellung offen); ist sie `ja`, gibt es einen Rekurs (`besteht`), ist sie `nein`, regelt der Rechtssatz für diese Art nichts (`nichtGeregelt`).
* **„in der Regel“ in § 282:** Der Text verlangt, ein Mitglied des zur Entscheidung berufenen Senates zu beauftragen, „in der Regel“; Gründe für eine Abweichung nennt er nicht. Das Modell gibt für ein anderes Mitglied des Prozessgerichts die Wertung, ob die Abweichung gerechtfertigt ist, als Eingabe weiter (Voreinstellung offen).
* **‚die im § 279 bezeichneten Rechtsfolgen‘ (§ 283 Abs 3 Satz 2):** Der Text nennt als Folge des fruchtlosen Fristablaufs die Rechtsfolgen des § 279; in § 279 Abs 1 setzt die Fristsetzung einen Antrag voraus, nach RS0040362 gilt das im Fall des § 283 Abs 3 nicht. Das Modell übernimmt dafür die Fortsetzung der Verhandlung auf Begehren (`rechtsfolgenWieNach279`, gleich `Beweisaufnahme276.verhandlungFortgesetzt`).
* **Zerlegung des § 283 Abs 3 im RIS:** Der erste Satz endet im RIS-Text bei „die im §.“, die Fortsetzung („279 bezeichneten Rechtsfolgen nach sich zieht.“) steht als zweiter Satz. Das Modell liest beide als einen Satz.

## Befunde

* **Beauftragte und ersuchte Richter (`beauftragung_beispiele`, `beauftragter_beispiele`, `beauftragter_monoton`, `befugnisse_beispiele`, `verfuegung_beispiele`):** Außerhalb der Verhandlungstagsatzung am Ort oder in der Nähe des Prozessgerichts ist ein Mitglied des Prozessgerichts, in der Regel des Entscheidungssenats, mit der Beweisaufnahme zu beauftragen; der Richter hat die Befugnisse des Vorsitzenden und kann andere Verfügungen treffen, soweit sie nicht ausdrücklich dem Prozessgericht zugewiesen sind.
* **Beweisaufnahme im Ausland (`ersuchschreiben_beispiele`, `absehen_beispiele`, `urkunde_beispiele`, `benachrichtigung_beispiele`, `benachrichtigung_monoton`, `benuetzung_beispiele`, `benuetzung_monoton`, `rekurs_beispiele`, `vorlegung_beispiele`, `rechtsfolgen_wie_279`, `rechtsfolgen_beispiele`):** Ersuchschreiben können dem Beweisführer auf Antrag übergeben werden, das Gericht kann gestatten, stattdessen eine Urkunde nach dem Recht des Beweisortes beizubringen; der Gegner ist wenn möglich rechtzeitig zu benachrichtigen, sonst entscheidet das erkennende Gericht über die Benützung; für die Vorlegung der Akten ist eine Frist zu bestimmen.
* **Zwischenstreit und weitere Ersuchen (`erledigung_beispiele`, `zwischenstreit_beispiele`, `ersuchen_beispiele`, `weiterersuchen_beispiele`, `weiterersuchen_monoton`):** Ein Streit, den der beauftragte oder ersuchte Richter nicht entscheiden darf, wird über seinen Bericht vom Prozessgericht erledigt, das die Tagsatzung von Amts wegen anberaumt; weitere Ersuchen stellt der Richter unmittelbar.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `Beweisaufnahme276`: `Ausgang.nichtGeregelt`; Pflichten und Befugnisse: `besteht` erfüllt oder angeordnet, `ausgeschlossen` untersagt oder verfehlt; „in der Regel“, „so zeitig, dass“ und „sachgemäß“ sind Wertungen (Voreinstellung offen).
* Die Zuständigkeit für die Beweisaufnahme im Ausland nach zwischenstaatlichen Vereinbarungen und die Rechtshilfe gehören nicht zu diesen Vorschriften; das Modell nimmt sie als Tatsachen (Eingaben).

## Nicht modelliert

Keine Stelle des Pakets bleibt unmodelliert: Alle Absätze und Sätze der §§ 282 bis 285 tragen einen `@key`.

## Mutationstest

`tools/mutiere.py`: 32 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (7 von 21): `beauftragter_beispiele`, `beauftragter_monoton`, `benachrichtigung_monoton`, `benuetzung_monoton`, `rekurs_beispiele`, `weiterersuchen_beispiele`, `weiterersuchen_monoton`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (eine Ausgabe oder Wertungszuordnung geändert) und von Sätzen des Moduls gebrochen: `beauftragterZulaessig` (`beauftragter_beispiele`); `rekursGegenBeschluss` (`rekurs_beispiele`); `tagsatzungZwischenstreit` (`zwischenstreit_beispiele`); `weiterersuchenBefugt` (`weiterersuchen_beispiele`, `weiterersuchen_monoton`). Die Monotonie- und Unabhängigkeitssätze brechen Handmutanten (der Fall `offen` wird `besteht`, oder ein bisher ungenutzter Parameter wird benutzt): `beauftragterZulaessig` (`beauftragter_beispiele`, `beauftragter_monoton`); `benachrichtigungErfuellt` (`benachrichtigung_beispiele`, `benachrichtigung_monoton`); `benuetzungBerechtigt` (`benuetzung_beispiele`, `benuetzung_monoton`).

Nach dem Review (Befunde 10, 11 b) von Hand mutiert (das Werkzeug hat für `beauftragterZulaessig` und `rekursGegenBeschluss` höchstens einen gültigen Mutanten): Ortsprüfung entfernt und `keinMitglied` gibt `nichtGeregelt` (`beauftragter_beispiele`); `rekursGegenBeschluss` mit fester Antwort für die Gestattung (`rekurs_beispiele`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 282, 283, 284, 285 ZPO, OGH RS0040370, RS0040373, RS0040362 | `beauftragung_beispiele`, `benachrichtigung_beispiele`, `rechtsfolgen_wie_279`, `verfuegung_beispiele`, `zwischenstreit_beispiele`

namespace AustrianLawLean.ZPO.BeweisaufnahmeRichter282

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Beauftragung eines Mitglieds des Prozessgerichts (§ 282) -/

/-- Ist mit der Beweisaufnahme ein Mitglied des Prozessgerichts zu beauftragen? Ja (`besteht`) für Beweisaufnahmen außerhalb der Verhandlungstagsatzung am Ort des Prozessgerichts oder in dessen Nähe; sonst regelt § 282 nichts (`nichtGeregelt`).
    * @key p282/t1 -/
def beauftragungErforderlich (ausserhalbDerVerhandlungstagsatzung amOrtOderInDerNaehe : Bool) : Ausgang :=
  if ausserhalbDerVerhandlungstagsatzung && amOrtOderInDerNaehe then .besteht else .nichtGeregelt

/-- Wer mit der Beweisaufnahme beauftragt wird. -/
inductive Beauftragter where
  /-- Ein Mitglied des zur Entscheidung der Rechtssache berufenen Senates. -/
  | mitgliedDesEntscheidungssenats
  /-- Ein anderes Mitglied des Prozessgerichts. -/
  | anderesMitgliedDesProzessgerichts
  /-- Jemand, der dem Prozessgericht nicht angehört. -/
  | keinMitglied
  deriving DecidableEq, Repr

/-- Darf der Beauftragte beauftragt werden? Nur für Beweisaufnahmen außerhalb der Verhandlungstagsatzung am Ort des Prozessgerichts oder in dessen Nähe (`amOrtOderInDerNaehe`) regelt § 282 etwas; sonst, etwa bei einem außerhalb beauftragten oder ersuchten Richter (§ 276 Abs 2, § 283), ist nichts gesagt (`nichtGeregelt`). Am Ort: Ein Mitglied des Entscheidungssenates in der Regel (`besteht`); ein anderes Mitglied des Prozessgerichts nur bei gerechtfertigter Abweichung (Wertung `abweichungGerechtfertigt`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); wer nicht Mitglied des Prozessgerichts ist, nicht (`ausgeschlossen`).
    * @key p282/t1 -/
def beauftragterZulaessig (b : Beauftragter) (amOrtOderInDerNaehe : Bool) (abweichungGerechtfertigt : Wertung) : Ausgang :=
  if !amOrtOderInDerNaehe then .nichtGeregelt
  else match b with
  | .mitgliedDesEntscheidungssenats => .besteht
  | .anderesMitgliedDesProzessgerichts => befugnis abweichungGerechtfertigt
  | .keinMitglied => .ausgeschlossen

/-! ## Beweisaufnahme außerhalb des Geltungsgebietes (§ 283) -/

/-- Kann das Ersuchschreiben dem Beweisführer zur Übermittlung übergeben werden? Ja (`besteht`) auf seinen Antrag, wenn die Beweisaufnahme außerhalb des Geltungsgebietes dieses Gesetzes stattfinden soll; sonst `nichtGeregelt`.
    * @key p283/abs1 -/
def ersuchschreibenUebergebbar (ausserhalbGeltungsgebiet antragDesBeweisfuehrers : Bool) : Ausgang :=
  if ausserhalbGeltungsgebiet && antragDesBeweisfuehrers then .besteht else .nichtGeregelt

/-- Kann das Gericht gestatten, von einem Ersuchschreiben abzusehen? Ja (`besteht`) auf Antrag des Beweisführers; ohne Antrag regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p283/abs2/satz1 -/
def absehenGestattbar (antragDesBeweisfuehrers : Bool) : Ausgang :=
  if antragDesBeweisfuehrers then .besteht else .nichtGeregelt

/-- Deckt die Ermächtigung die Urkunde? Eine den Gesetzen des Staatsgebietes der Beweisaufnahme entsprechende öffentliche Urkunde über die Beweisaufnahme ja (`besteht`), eine andere nicht (`ausgeschlossen`).
    * @key p283/abs2/satz1 -/
def ermaechtigungDeckt (urkundeEntsprichtOrtsrecht : Bool) : Ausgang :=
  if urkundeEntsprichtOrtsrecht then .besteht else .ausgeschlossen

/-- Der Beschluss, gegen den ein Rekurs fraglich ist. -/
inductive Beschlussart where
  /-- Der Beschluss über die Gestattung nach Satz 1 (OGH RS0040373). -/
  | gestattung
  /-- Die Entscheidung über die Benützung der Beweise nach Satz 3. -/
  | benuetzungsentscheidung
  deriving DecidableEq, Repr

/-- Welche Beschlussart der Rechtssatz RS0040373 (»Beschluß nach § 283 Abs 2 ZPO«) meint: je Art eine Wertung (`ja` gemeint, `nein` nicht gemeint, `offen` offen). Der Rechtssatz sagt das nicht (siehe Spannungen); die Voreinstellung ist deshalb für beide Arten `offen`. -/
def rechtssatzLesartOffen : Beschlussart → Wertung := fun _ => .offen

/-- Ist ein Rekurs gegen den Beschluss zulässig? Der Rechtssatz RS0040373 spricht von einem »Beschluß nach § 283 Abs 2 ZPO« und sagt nicht, ob er die Gestattung (Satz 1) oder die Benützungsentscheidung (Satz 3) meint. Die Lesart (`meintRechtssatz`) ist deshalb Eingabe: Meint er die gefragte Art (`ja`), gibt es einen Rekurs (`besteht`); meint er sie nicht (`nein`), regelt der Rechtssatz für diese Art nichts (`nichtGeregelt`); bleibt die Lesart `offen`, bleibt es der Ausgang.
    * @key p283/abs2/satz1 -/
def rekursGegenBeschluss (meintRechtssatz : Beschlussart → Wertung) (art : Beschlussart) : Ausgang :=
  Ausgang.ausWertung (meintRechtssatz art)

/-- Hat der Beweisführer den Gegner von Ort und Zeit der Beweisaufnahme zu benachrichtigen? Wenn möglich (sonst `nichtGeregelt`) ja: Er muss benachrichtigt haben (sonst `ausgeschlossen`) und so zeitig, dass der Gegner seine Rechte bei der Beweisaufnahme in geeigneter Art wahrnehmen kann (Wertung `zeitigGenug`: ja `besteht`, nein `ausgeschlossen`, offen `offen`).
    * @key p283/abs2/satz2 -/
def benachrichtigungErfuellt (benachrichtigungMoeglich benachrichtigt : Bool) (zeitigGenug : Wertung) : Ausgang :=
  if !benachrichtigungMoeglich then .nichtGeregelt
  else if !benachrichtigt then .ausgeschlossen
  else befugnis zeitigGenug

/-- Ist der Beweisführer zur Benützung der aufgenommenen Beweise in der mündlichen Verhandlung berechtigt? Ist die Benachrichtigung unterblieben, entscheidet das erkennende Gericht nach sorgfältiger Erwägung aller Umstände (Wertung `berechtigt`: ja `besteht`, nein `ausgeschlossen`, offen `offen`); sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p283/abs2/satz3 -/
def benuetzungBerechtigt (benachrichtigungUnterblieben : Bool) (berechtigt : Wertung) : Ausgang :=
  if benachrichtigungUnterblieben then befugnis berechtigt else .nichtGeregelt

/-- Ist für die Vorlegung der Akten über die Beweisaufnahme eine Frist zu bestimmen? Ja (`besteht`) in beiden Fällen (Ersuchschreiben oder Urkunde), und zwar ohne Antrag des Gegners (OGH RS0040362); sonst `nichtGeregelt`.
    * @key p283/abs3/satz1 -/
def fristVorzulegen (ersuchschreibenOderUrkunde : Bool) (_antragDesGegners : Bool) : Ausgang :=
  if ersuchschreibenOderUrkunde then .besteht else .nichtGeregelt

/-- Welche Rechtsfolgen hat der fruchtlose Ablauf der Frist? Die im § 279 bezeichneten: Die Verhandlung wird auf Begehren einer der Parteien ohne Rücksicht auf die ausstehende Beweisaufnahme fortgesetzt (`besteht`; siehe `Beweisaufnahme276.verhandlungFortgesetzt`).
    * @key p283/abs3/satz2 -/
def rechtsfolgenWieNach279 (fristFruchtlosAbgelaufen begehrenEinerPartei : Bool) : Ausgang :=
  AustrianLawLean.ZPO.Beweisaufnahme276.verhandlungFortgesetzt fristFruchtlosAbgelaufen begehrenEinerPartei

/-! ## Befugnisse des beauftragten oder ersuchten Richters (§ 284) -/

/-- Hat der Richter die Befugnisse des Vorsitzenden? Ja (`besteht`), wenn er eine Beweisaufnahme infolge eines Auftrages oder Ersuchens vollzieht; sonst `nichtGeregelt`.
    * @key p284/abs1 -/
def befugnisseDesVorsitzenden (vollziehtBeweisaufnahmeAufAuftragOderErsuchen : Bool) : Ausgang :=
  if vollziehtBeweisaufnahmeAufAuftragOderErsuchen then .besteht else .nichtGeregelt

/-- Kann der Richter die Verfügung treffen? Andere auf die Beweisaufnahme sich beziehende richterliche Verfügungen ja (`besteht`), soweit sie nicht ausdrücklich dem Prozessgericht zugewiesen sind (`ausgeschlossen`); betrifft sie nicht die Beweisaufnahme, regelt Abs 2 nichts (`nichtGeregelt`). Beispiel: die Bestimmung der Sachverständigengebühren (OGH RS0040370).
    * @key p284/abs2 -/
def verfuegungDurchRichter (betrifftBeweisaufnahme ausdruecklichDemProzessgerichtZugewiesen : Bool) : Ausgang :=
  if !betrifftBeweisaufnahme then .nichtGeregelt else if ausdruecklichDemProzessgerichtZugewiesen then .ausgeschlossen else .besteht

/-! ## Zwischenstreit und weitere Ersuchen (§ 285) -/

/-- Ist der Streit vom Prozessgericht über den Bericht des Richters zu erledigen? Ja (`besteht`), wenn von seiner Erledigung die Fortsetzung der Beweisaufnahme abhängt und der Richter zur Entscheidung nicht berechtigt ist; sonst `nichtGeregelt`.
    * @key p285/abs1/satz1 -/
def erledigungDurchProzessgericht (fortsetzungHaengtAb richterNichtBerechtigt : Bool) : Ausgang :=
  if fortsetzungHaengtAb && richterNichtBerechtigt then .besteht else .nichtGeregelt

/-- Ist die Tagsatzung zur Verhandlung über den Zwischenstreit von Amts wegen anzuberaumen? Ja (`besteht`), wenn der Streit nach Satz 1 vom Prozessgericht zu erledigen ist; sonst `nichtGeregelt`.
    * @key p285/abs1/satz2 -/
def tagsatzungZwischenstreit (erledigungDurchProzessgerichtNoetig : Ausgang) : Ausgang :=
  match erledigungDurchProzessgerichtNoetig with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Ist das Ersuchen an ein anderes Gericht unmittelbar vom Richter zu stellen? Ja (`besteht`), wenn im Verlauf der Beweisaufnahme behufs Durchführung oder Vollendung ein Ersuchen gestellt werden muss; sonst `nichtGeregelt`.
    * @key p285/abs2/satz1 -/
def ersuchenUnmittelbarVomRichter (ersuchenMussGestelltWerden : Bool) : Ausgang :=
  if ersuchenMussGestelltWerden then .besteht else .nichtGeregelt

/-- Ist der Richter befugt, ein anderes Gericht um die Aufnahme des Beweises zu ersuchen? Falls sich Gründe ergeben, welche die Beweisaufnahme vor diesem Gericht als sachgemäß erscheinen lassen (Wertung `sachgemaess`: ja `besteht`, nein `ausgeschlossen`, offen `offen`).
    * @key p285/abs2/satz2 -/
def weiterersuchenBefugt (sachgemaess : Wertung) : Ausgang := befugnis sachgemaess

/-! ## Sätze -/

theorem beauftragung_beispiele :
    beauftragungErforderlich true true = .besteht ∧ beauftragungErforderlich true false = .nichtGeregelt ∧
    beauftragungErforderlich false true = .nichtGeregelt ∧ beauftragungErforderlich false false = .nichtGeregelt := by
  decide

theorem beauftragter_beispiele :
    beauftragterZulaessig .mitgliedDesEntscheidungssenats true .nein = .besteht ∧ beauftragterZulaessig .anderesMitgliedDesProzessgerichts true .ja = .besteht ∧
    beauftragterZulaessig .anderesMitgliedDesProzessgerichts true .nein = .ausgeschlossen ∧
    beauftragterZulaessig .anderesMitgliedDesProzessgerichts true .offen = .offen ∧ beauftragterZulaessig .keinMitglied true .ja = .ausgeschlossen ∧
    -- nicht am Ort oder in der Nähe: § 282 regelt nichts
    beauftragterZulaessig .keinMitglied false .ja = .nichtGeregelt ∧ beauftragterZulaessig .mitgliedDesEntscheidungssenats false .nein = .nichtGeregelt ∧
    beauftragterZulaessig .anderesMitgliedDesProzessgerichts false .nein = .nichtGeregelt := by
  decide

theorem beauftragter_monoton (b : Beauftragter) (o : Bool) : Monoton (fun w => beauftragterZulaessig b o w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> cases o <;> (try cases y) <;> simp [beauftragterZulaessig, befugnis]

theorem ersuchschreiben_beispiele :
    ersuchschreibenUebergebbar true true = .besteht ∧ ersuchschreibenUebergebbar true false = .nichtGeregelt ∧
    ersuchschreibenUebergebbar false true = .nichtGeregelt ∧ ersuchschreibenUebergebbar false false = .nichtGeregelt := by
  decide

theorem absehen_beispiele :
    absehenGestattbar true = .besteht ∧ absehenGestattbar false = .nichtGeregelt := by
  decide

theorem urkunde_beispiele :
    ermaechtigungDeckt true = .besteht ∧ ermaechtigungDeckt false = .ausgeschlossen := by
  decide

theorem benachrichtigung_beispiele :
    benachrichtigungErfuellt true true .ja = .besteht ∧ benachrichtigungErfuellt true true .nein = .ausgeschlossen ∧
    benachrichtigungErfuellt true true .offen = .offen ∧ benachrichtigungErfuellt true false .ja = .ausgeschlossen ∧
    benachrichtigungErfuellt false false .nein = .nichtGeregelt ∧ benachrichtigungErfuellt false true .ja = .nichtGeregelt := by
  decide

theorem benachrichtigung_monoton (a b : Bool) : Monoton (fun w => benachrichtigungErfuellt a b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> (try cases y) <;> simp [benachrichtigungErfuellt, befugnis]

theorem benuetzung_beispiele :
    benuetzungBerechtigt true .ja = .besteht ∧ benuetzungBerechtigt true .nein = .ausgeschlossen ∧
    benuetzungBerechtigt true .offen = .offen ∧ benuetzungBerechtigt false .ja = .nichtGeregelt := by
  decide

theorem benuetzung_monoton (b : Bool) : Monoton (fun w => benuetzungBerechtigt b w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> (try cases y) <;> simp [benuetzungBerechtigt, befugnis]

/-- Lesart ‚Gestattung‘: Rekurs gegen sie, für die Benützungsentscheidung regelt der Rechtssatz nichts; Lesart ‚Benützungsentscheidung‘ umgekehrt; ohne Lesart bleibt beides offen. -/
theorem rekurs_beispiele :
    rekursGegenBeschluss (fun a => if a = .gestattung then .ja else .nein) .gestattung = .besteht ∧
    rekursGegenBeschluss (fun a => if a = .gestattung then .ja else .nein) .benuetzungsentscheidung = .nichtGeregelt ∧
    rekursGegenBeschluss (fun a => if a = .gestattung then .nein else .ja) .gestattung = .nichtGeregelt ∧
    rekursGegenBeschluss (fun a => if a = .gestattung then .nein else .ja) .benuetzungsentscheidung = .besteht ∧
    rekursGegenBeschluss rechtssatzLesartOffen .gestattung = .offen ∧ rekursGegenBeschluss rechtssatzLesartOffen .benuetzungsentscheidung = .offen := by
  decide

theorem vorlegung_beispiele :
    fristVorzulegen true false = .besteht ∧ fristVorzulegen true true = .besteht ∧
    fristVorzulegen false true = .nichtGeregelt ∧ fristVorzulegen false false = .nichtGeregelt := by
  decide

/-- Die Rechtsfolgen des fruchtlosen Fristablaufs sind die des § 279. -/
theorem rechtsfolgen_wie_279 (a b : Bool) :
    rechtsfolgenWieNach279 a b = AustrianLawLean.ZPO.Beweisaufnahme276.verhandlungFortgesetzt a b := rfl

theorem rechtsfolgen_beispiele :
    rechtsfolgenWieNach279 true true = .besteht ∧ rechtsfolgenWieNach279 true false = .nichtGeregelt ∧
    rechtsfolgenWieNach279 false true = .nichtGeregelt := by
  decide

theorem befugnisse_beispiele :
    befugnisseDesVorsitzenden true = .besteht ∧ befugnisseDesVorsitzenden false = .nichtGeregelt := by
  decide

theorem verfuegung_beispiele :
    verfuegungDurchRichter true false = .besteht ∧ verfuegungDurchRichter true true = .ausgeschlossen ∧
    verfuegungDurchRichter false false = .nichtGeregelt ∧ verfuegungDurchRichter false true = .nichtGeregelt := by
  decide

theorem erledigung_beispiele :
    erledigungDurchProzessgericht true true = .besteht ∧ erledigungDurchProzessgericht true false = .nichtGeregelt ∧
    erledigungDurchProzessgericht false true = .nichtGeregelt := by
  decide

theorem zwischenstreit_beispiele :
    tagsatzungZwischenstreit .besteht = .besteht ∧ tagsatzungZwischenstreit .offen = .offen ∧
    tagsatzungZwischenstreit .ausgeschlossen = .nichtGeregelt ∧ tagsatzungZwischenstreit .nichtGeregelt = .nichtGeregelt ∧
    tagsatzungZwischenstreit (erledigungDurchProzessgericht true true) = .besteht := by
  decide

theorem ersuchen_beispiele :
    ersuchenUnmittelbarVomRichter true = .besteht ∧ ersuchenUnmittelbarVomRichter false = .nichtGeregelt := by
  decide

theorem weiterersuchen_beispiele :
    weiterersuchenBefugt .ja = .besteht ∧ weiterersuchenBefugt .nein = .ausgeschlossen ∧ weiterersuchenBefugt .offen = .offen := by
  decide

theorem weiterersuchen_monoton : Monoton weiterersuchenBefugt := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> (try cases y) <;> simp [weiterersuchenBefugt, befugnis]

end AustrianLawLean.ZPO.BeweisaufnahmeRichter282
