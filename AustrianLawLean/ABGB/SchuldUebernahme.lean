import AustrianLawLean.Grundlagen.Wertung

/-!
# Schuldübernahme: Erfüllungsübernahme, befreiende Übernahme, Haftung neben dem Schuldner, Liegenschaft, Abgrenzung zur Neuerung (§§ 1404 bis 1408 und 1410 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1404 (`NOR12019149`, Überschrift „Schuldübernahme“), § 1405 (`NOR12019150`), § 1406 (`NOR12019151`), § 1407 (`NOR12019152`), § 1408 (`NOR12019153`), § 1410 (`NOR12019156`). Der Erwerb eines Vermögens oder Unternehmens (§§ 1409, 1409a) steht im Modul ABGB.Unternehmenserwerb. Den Neuerungsvertrag (§§ 1377, 1378) behandelt dieses Paket nicht.

Zitate:
* **§ 1404 ABGB:** „Wer einem Schuldner verspricht, die Leistung an dessen Gläubiger zu bewirken (Erfüllungsübernahme), haftet dem Schuldner dafür, daß der Gläubiger ihn nicht in Anspruch nehme. Dem Gläubiger erwächst daraus unmittelbar kein Recht.“
* **§ 1405 ABGB:** „Wer einem Schuldner erklärt, seine Schuld zu übernehmen (Schuldübernahme), tritt als Schuldner an dessen Stelle, wenn der Gläubiger einwilligt. Bis diese Einwilligung erfolgt oder falls sie verweigert wird, haftet er wie bei Erfüllungsübernahme (§ 1404). Die Einwilligung des Gläubigers kann entweder dem Schuldner oder dem Übernehmer erklärt werden.“
* **§ 1406 ABGB:** „(1) Auch ohne Vereinbarung mit dem Schuldner kann ein Dritter durch Vertrag mit dem Gläubiger die Schuld übernehmen. (2) Im Zweifel ist aber die dem Gläubiger erklärte Übernahme als Haftung neben dem bisherigen Schuldner, nicht an dessen Stelle zu verstehen.“
* **§ 1407 ABGB:** „(1) Die Verbindlichkeiten des Übernehmers sind mit den Verbindlichkeiten des bisherigen Schuldners in Rücksicht auf die übernommene Schuld ebendieselben. Der Übernehmer kann dem Gläubiger die aus dem Rechtsverhältnis zwischen diesem und dem bisherigen Schuldner entspringenden Einwendungen entgegensetzen. (2) Die Nebenrechte der Forderung werden durch den Schuldnerwechsel nicht berührt. Bürgen und von dritten Personen bestellte Pfänder haften jedoch nur dann fort, wenn der Bürge oder Verpfänder dem Schuldnerwechsel zugestimmt hat.“
* **§ 1408 ABGB:** „Übernimmt bei Veräußerung einer Liegenschaft der Erwerber ein auf ihr haftendes Pfandrecht, so ist dies im Zweifel als Schuldübernahme zu verstehen. Der Veräußerer kann, nach vollzogener Übertragung des Eigentums, den Gläubiger zur Annahme des neuen Schuldners an seiner Stelle schriftlich mit der Wirkung auffordern, daß die Einwilligung als erteilt gilt, wenn sie nicht binnen sechs Monaten versagt wird. Auf diese Wirkung muß in der Aufforderung ausdrücklich hingewiesen sein.“
* **§ 1410 ABGB:** „Wird der Eintritt des neuen Schuldners an Stelle des bisherigen Schuldners in der Weise verabredet, daß an die Stelle des aufgehobenen Schuldverhältnisses eine Verpflichtung des neuen Schuldners aus selbständigem Rechtsgrunde oder unter Änderung des Hauptgegenstandes der Forderung gesetzt wird, so treten nicht die Wirkungen der Schuldübernahme, sondern eines Neuerungsvertrages (§§ 1377, 1378) ein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1404" --text --anzahl 10`: 57 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1405: 74 Treffer, zu § 1406: 45 Treffer, zu § 1407: 16 Treffer, jeweils die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1408: 4 Treffer, alle gelesen. Zu § 1410: kein Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0097736** (`ECLI:AT:OGH0002:1996:RS0097736`, 1 Ob 605/95 und weitere, zuletzt 8 ObA 57/23z): »Der Erfüllungsübernehmer ist gegenüber dem Schuldner verpflichtet, ihn klag- und schadlos zu halten; gegenüber dem Gläubiger trifft ihn keine Pflicht.« **RS0017119** (`ECLI:AT:OGH0002:1988:RS0017119`, zuletzt 8 Ob 150/18v): Die Erfüllungsübernahme sei ein »unechter Vertrag zugunsten Dritter«, für den § 1404 Satz 2 anordne, dass dem Gläubiger unmittelbar kein Recht erwächst. **RS0033124** (`ECLI:AT:OGH0002:1972:RS0033124`, zuletzt 8 Ob 150/18v): Die Belastungsübernahme sei ein Vertrag zwischen dem Schuldner und einem Dritten ohne Rechtswirkung für den Gläubiger; das übernommene Schuldverhältnis müsse wenigstens dem Grunde nach feststehen.
* **OGH RS0032629** (`ECLI:AT:OGH0002:1972:RS0032629`, 3 Ob 113/72 und weitere, zuletzt 10 Ob 43/23f): Solange die Zustimmung des Gläubigers nicht vorliegt oder nicht erteilt wird, sei eine zwischen Schuldner und Übernehmer vereinbarte Vertragsübernahme nicht unwirksam, sondern bloß unvollständig; die damit verbundene Schuldübernahme habe bloß die Rechtswirkungen der Erfüllungsübernahme. **RS0032623** (`ECLI:AT:OGH0002:1979:RS0032623`, 2 Ob 509/79 und weitere, zuletzt 7 Ob 60/26p) und **RS0032607** (`ECLI:AT:OGH0002:1979:RS0032607`): Die Vertragsübernahme sei ein eigenes Rechtsinstitut und erfordere grundsätzlich die Übereinkunft aller Beteiligten.
* **OGH RS0115028** (`ECLI:AT:OGH0002:2001:RS0115028`, 6 Ob 55/01h bis 1 Ob 87/18b): Die Zustimmung des Gläubigers zu einer befreienden Schuldübernahme könne auch dem Altschuldner gegenüber erfolgen, bedürfe keiner ausdrücklichen Entlassung des bisherigen Schuldners und könne im Vorhinein erteilt werden. **RS0033054** (`ECLI:AT:OGH0002:1965:RS0033054`, zuletzt 2 Ob 224/22p): Die Übernahme einer fremden Schuld ohne jeden Ersatz und im Bewusstsein der Mittellosigkeit des Schuldners bedeute je nach der Willensrichtung eine Freigebigkeit zugunsten des Schuldners oder des Gläubigers. Nicht modelliert.
* **OGH RS0108117** (`ECLI:AT:OGH0002:1997:RS0108117`, 1 Ob 138/97v und weitere, zuletzt 2 Ob 59/19v): »Beim Schuldbeitritt (kumulative Schuldübernahme) tritt der Übernehmer neben dem Altschuldner in das Schuldverhältnis ein. Auch der Schuldbeitritt kommt durch einen Vertrag zwischen Altschuldner und Neuschuldner (Schuldnervertrag) beziehungsweise einen solchen zwischen Neuschuldner und Gläubiger (Gläubigervertrag) zustande.« Der Beitritt unterliege keinen besonderen Formvorschriften, begründe eine Solidarverpflichtung und bedürfe keiner Zustimmung des Gläubigers. **RS0017057** (`ECLI:AT:OGH0002:1978:RS0017057`, zuletzt 4 Ob 33/23s): Bei der kumulativen Schuldübernahme genüge ein Vertrag zwischen Altschuldner und Neuschuldner; dem Gläubiger erwüchsen im Zweifel unmittelbar Rechte, wenn die Leistung hauptsächlich ihm zum Vorteil gereichen soll. **RS0108118** (`ECLI:AT:OGH0002:1997:RS0108118`, zuletzt 7 Ob 211/17f): Der Gläubiger müsse beim Vertragsabschluss nur bestimmbar sein. **RS0131970** (`ECLI:AT:OGH0002:2018:RS0131970`, 7 Ob 211/17f): Der Direktanspruch des Geschädigten gegen den Haftpflichtversicherer beruhe auf einem vertraglichen Schuldbeitritt. Siehe Spannungen.
* **OGH RS0032137** (`ECLI:AT:OGH0002:1976:RS0032137`, 1 Ob 568/76 und weitere, zuletzt 4 Ob 168/23v): Der Unterschied zwischen Bürgschaft und Beitritt als Mitschuldner liege in der Subsidiarität und Akzessorietät der Bürgschaft. **RS0033023** (`ECLI:AT:OGH0002:1929:RS0033023`, 4 Ob 393/29 bis 1 Ob 138/97v): Wer der Schuld einer Einzelperson beitritt, verpflichte sich zur Zahlung des ganzen Schuldbetrages zur ungeteilten Hand. Nicht modelliert.
* **OGH RS0032653** (`ECLI:AT:OGH0002:1984:RS0032653`, 5 Ob 512/84 und weitere, zuletzt 7 Ob 60/26p): Die gesamte Rechtsstellung der ausscheidenden Vertragspartei gehe in dem Entwicklungsstand über, den sie im Zeitpunkt des Wirksamwerdens der Vertragsübernahme erreicht hat. **RS0033481** (`ECLI:AT:OGH0002:1969:RS0033481`, zuletzt 3 Ob 160/10s): Durch die Schuldübernahme oder den Beitritt werde der Rechtsgrund der übernommenen Schuld nicht berührt; die Schuldübernahme sei ein abstrakter Vertrag. **RS0122585** (`ECLI:AT:OGH0002:2007:RS0122585`, 4 Ob 151/07w): Eine Schuldübernahme erfasse im Zweifel auch Nebenpflichten, die sich auf die Festlegung der Hauptleistungspflicht beziehen. Nicht modelliert.
* **OGH RS0033026** (`ECLI:AT:OGH0002:1993:RS0033026`, 3 Ob 536/93, 9 Ob 50/08f): »Nach dieser Gesetzesstelle liegt im Zweifel eine Schuldübernahme vor.« **RS0033476** (`ECLI:AT:OGH0002:1988:RS0033476`, 6 Ob 512/88, 9 Ob 50/08f): Privative Schuldübernahme bei Veräußerung einer mit einem Pfandrecht belasteten Liegenschaft nur, wenn der Hypothekargläubiger der Schuldübernahme zustimmt oder sich auf eine schriftliche Aufforderung des Veräußerers nicht fristgerecht äußert.

## Spannungen

### Der Schuldbeitritt kommt nach der Rechtsprechung auch durch Vertrag zwischen Alt- und Neuschuldner zustande
**Art:** Ergänzung

**Wortlaut:** § 1406 Abs 1 „Auch ohne Vereinbarung mit dem Schuldner kann ein Dritter durch Vertrag mit dem Gläubiger die Schuld übernehmen.“ (`NOR12019151`): Der Wortlaut nennt für die Übernahme neben dem Schuldner den Vertrag mit dem Gläubiger; zum Beitritt durch Vertrag nur zwischen den Schuldnern sagt er nichts.

**Rechtsprechung:** OGH RS0108117 (`ECLI:AT:OGH0002:1997:RS0108117`): »Auch der Schuldbeitritt kommt durch einen Vertrag zwischen Altschuldner und Neuschuldner (Schuldnervertrag) beziehungsweise einen solchen zwischen Neuschuldner und Gläubiger (Gläubigervertrag) zustande.«

**Modell:** `LesartBeitritt` führt beide: Nach dem Wortlaut entsteht die Haftung neben dem bisherigen Schuldner durch den Vertrag mit dem Gläubiger, nach der Rechtsprechung auch durch den bloßen Schuldnervertrag. Die Lesarten weichen nur ab, wenn ein Vertrag nur zwischen den Schuldnern besteht (`lesarten_beitritt_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1404 Satz 1 sagt „haftet dem Schuldner dafür, daß der Gläubiger ihn nicht in Anspruch nehme“; das Modell nimmt das als Anspruch des Schuldners auf Freihaltung (RS0097736).
* § 1405 Satz 2 sagt „Bis diese Einwilligung erfolgt oder falls sie verweigert wird“; das Modell trennt Erteilung, Ausstehen und Verweigerung der Einwilligung.
* § 1406 Abs 2 sagt „Im Zweifel“; ob ein Zweifel vorliegt, ist als Wertung Eingabe.
* § 1407 Abs 2 Satz 2 sagt „von dritten Personen bestellte Pfänder“; ein vom bisherigen Schuldner selbst bestelltes Pfand zählt das Modell zu den nicht berührten Nebenrechten.
* § 1408 Satz 2 sagt „binnen sechs Monaten“; das Modell zählt vollendete Monate seit der Aufforderung (Frist abgelaufen ab sechs vollendeten Monaten, Annahme 2).
* § 1408 Satz 1 sagt „im Zweifel als Schuldübernahme zu verstehen“; wann ein Zweifel vorliegt, sagt der Wortlaut nicht. Das Modell gibt `none`, wenn kein Pfandrecht übernommen wird oder etwas anderes vereinbart ist.
* § 1410 sagt „selbständigem Rechtsgrunde oder unter Änderung des Hauptgegenstandes“; das Modell nimmt beides als Tatsachen.

## Befunde

* **§ 1404: Die Erfüllungsübernahme lässt den Schuldner Schuldner bleiben und gibt dem Gläubiger kein Recht gegen den Übernehmer (`erfuellungsuebernahme_wirkung`); der Schuldner kann Freihaltung verlangen (`freihaltung_nur_bei_erfuellungsuebernahme`).**
* **§ 1405: Mit der Einwilligung des Gläubigers tritt der Übernehmer an die Stelle des Schuldners, bis dahin und bei Verweigerung haftet er wie bei Erfüllungsübernahme (`art_nach_einwilligung_gdw`).**
* **§ 1406: Der Vertrag mit dem Gläubiger genügt für die Übernahme; im Zweifel bedeutet er Haftung neben dem bisherigen Schuldner (`zweifel_haftung_neben`, `befreiend_nur_bei_feststehender_stellung`); die Rechtsprechung lässt den Beitritt auch durch Schuldnervertrag zu (`lesarten_beitritt_weichen_nur_ab`).**
* **§ 1407: Bürgen und von Dritten bestellte Pfänder haften nach dem Schuldnerwechsel nur bei Zustimmung fort, andere Nebenrechte bleiben (`nebenrecht_bleibt_gdw`).**
* **§ 1408: Die Übernahme eines Pfandrechts gilt im Zweifel als Schuldübernahme (`liegenschaft_zweifel_gdw`); die Einwilligung gilt nach schriftlicher, hinweisender Aufforderung nach sechs Monaten ohne Versagung als erteilt (`einwilligung_durch_aufforderung_gdw`, `aufforderung_grenze_sechs_monate`), und der Übernehmer ist dann befreiender Schuldner (`aufforderung_fuehrt_zur_befreienden_uebernahme`).**
* **§ 1410: Bei selbständigem Rechtsgrund oder geändertem Hauptgegenstand tritt Neuerung ein (`wechselart_gdw`).**

**Annahmen:** (1) Ein Vertrag mit dem Gläubiger über die Schuld ist im Zweifel Haftung neben dem bisherigen Schuldner; ob ein Zweifel vorliegt, ist Wertung. (2) Die Frist des § 1408 ist in vollendeten Monaten gerechnet: Mit dem sechsten vollendeten Monat ist die Frist abgelaufen. (3) Die Einwilligung durch Aufforderung nach § 1408 ist nur eine von mehreren Möglichkeiten, die Einwilligung zu erteilen.

## Nicht modelliert

* § 1404: die Belastungsübernahme im Einzelnen (RS0033124), die Vertragsübernahme als Zusammensetzung aus Schuldübernahme und Zession (RS0032629, RS0032623, RS0032607, RS0032653), die Unwirksamkeit von Klauseln nach dem KSchG bei Vertragsübernahme (RS0115698).
* § 1405: der Schuldbeitritt in seinen Wirkungen und der Haftpflichtdirektanspruch (RS0108117, RS0131970), die Vorab-Zustimmung des Gläubigers (RS0115028), die Freigebigkeit der Schuldübernahme (RS0033054).
* § 1406: die Bürgschaft im Vergleich zum Beitritt (RS0032137), die Solidarhaftung des Beitretenden (RS0033023), die Bestimmbarkeit des Gläubigers (RS0108118), die unmittelbaren Rechte des Gläubigers bei kumulativer Übernahme (RS0017057), der Vertrag zugunsten Dritter im Allgemeinen (Modul ABGB.VertragZugunstenDritter).
* § 1407: die Einwendungen des Übernehmers im Einzelnen (Abs 1 Satz 2), die Abstraktheit der Schuldübernahme und der Rechtsgrund (RS0033481), die Nebenpflichten (RS0122585).
* § 1408: der Schutz des Hypothekargläubigers im Einzelnen und die Hypothekarschulden bei Lastenfreistellung (RS0020009, RS0033126).
* § 1410: der Neuerungsvertrag selbst (§§ 1377, 1378).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1404–1408, 1410 ABGB, OGH RS0108117, RS0033476 | `art_nach_einwilligung_gdw`, `lesarten_beitritt_weichen_nur_ab`, `aufforderung_grenze_sechs_monate`, `wechselart_gdw`

namespace AustrianLawLean.ABGB.SchuldUebernahme

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arten der Übernahme (§§ 1404 bis 1406 ABGB) -/

/-- Art der Übernahme: Erfüllungsübernahme (§ 1404), befreiende Schuldübernahme an Stelle des bisherigen Schuldners (§ 1405) oder Haftung neben dem bisherigen Schuldner (§ 1406 Abs 2). -/
inductive Uebernahmeart where
  | erfuellungsuebernahme
  | befreiendeUebernahme
  | haftungNeben
  deriving DecidableEq, Repr

/-- Wirkung einer Übernahme: Der bisherige Schuldner bleibt Schuldner; dem Gläubiger erwächst ein Recht gegen den Übernehmer. -/
structure UebernahmeWirkung where
  bisherigerSchuldnerBleibt : Bool
  glaeubigerHatRechtGegenUebernehmer : Bool
  deriving DecidableEq, Repr

/-- Wirkungen je Art: Bei der Erfüllungsübernahme bleibt der Schuldner Schuldner, und dem Gläubiger erwächst kein Recht (§ 1404 Satz 2); bei der befreienden Übernahme tritt der Übernehmer an Stelle des
    Schuldners (§ 1405); bei der Haftung neben dem bisherigen Schuldner haften beide (§ 1406 Abs 2). -/
def wirkung : Uebernahmeart → UebernahmeWirkung
  | .erfuellungsuebernahme => ⟨true, false⟩
  | .befreiendeUebernahme => ⟨false, true⟩
  | .haftungNeben => ⟨true, true⟩

/-- **Befund (§ 1404 Satz 2):** Bei der Erfüllungsübernahme bleibt der Schuldner Schuldner, und dem Gläubiger erwächst unmittelbar kein Recht. -/
theorem erfuellungsuebernahme_wirkung : wirkung .erfuellungsuebernahme = ⟨true, false⟩ := rfl

/-- **Befund (§ 1405):** Bei der befreienden Übernahme tritt der Übernehmer an die Stelle des Schuldners; der Gläubiger erwirbt das Recht gegen ihn. -/
theorem befreiende_uebernahme_wirkung : wirkung .befreiendeUebernahme = ⟨false, true⟩ := rfl

/-- **Befund (§ 1406 Abs 2):** Bei der Haftung neben dem bisherigen Schuldner haften beide. -/
theorem haftung_neben_wirkung : wirkung .haftungNeben = ⟨true, true⟩ := rfl

/-- § 1404 Satz 1: Der Erfüllungsübernehmer haftet dem Schuldner dafür, dass der Gläubiger ihn nicht in Anspruch nehme (`some true`); bei den anderen Arten sagt § 1404 nichts (`none`). -/
def freihaltungsanspruch : Uebernahmeart → Option Bool
  | .erfuellungsuebernahme => some true
  | .befreiendeUebernahme => none
  | .haftungNeben => none

/-- **Befund (§ 1404 Satz 1):** Den Freihaltungsanspruch des Schuldners nennt das Gesetz genau bei der Erfüllungsübernahme. -/
theorem freihaltung_nur_bei_erfuellungsuebernahme (a : Uebernahmeart) :
    freihaltungsanspruch a = some true ↔ a = .erfuellungsuebernahme := by
  cases a <;> simp [freihaltungsanspruch]

/-- Stand der Einwilligung des Gläubigers in die Schuldübernahme: erteilt, noch ausstehend oder verweigert. -/
inductive Einwilligung where
  | erteilt
  | ausstehend
  | verweigert
  deriving DecidableEq, Repr

/-- § 1405: Die Schuldübernahme wirkt befreiend, wenn der Gläubiger einwilligt; bis dahin und bei Verweigerung haftet der Übernehmer wie bei Erfüllungsübernahme. -/
def artNachSchuldnererklaerung : Einwilligung → Uebernahmeart
  | .erteilt => .befreiendeUebernahme
  | .ausstehend => .erfuellungsuebernahme
  | .verweigert => .erfuellungsuebernahme

/-- **Befund (§ 1405):** Befreiend wirkt die Übernahme genau bei erteilter Einwilligung. -/
theorem art_nach_einwilligung_gdw (e : Einwilligung) :
    artNachSchuldnererklaerung e = .befreiendeUebernahme ↔ e = .erteilt := by
  cases e <;> simp [artNachSchuldnererklaerung]

/-- § 1406 Abs 2: Im Zweifel ist die dem Gläubiger erklärte Übernahme als Haftung neben dem bisherigen Schuldner, nicht an dessen Stelle zu verstehen. `anStelleVereinbart`: Haben die Beteiligten
    vereinbart, dass der Übernehmer an die Stelle des Schuldners tritt (`ja`), dass er daneben haftet (`nein`) oder ist das zweifelhaft (`offen`)? -/
def artNachGlaeubigervertrag (anStelleVereinbart : Wertung) : Uebernahmeart :=
  match anStelleVereinbart with
  | ja => .befreiendeUebernahme
  | nein => .haftungNeben
  | offen => .haftungNeben

/-- **Befund (§ 1406 Abs 2):** Im Zweifel ist es Haftung neben dem bisherigen Schuldner. -/
theorem zweifel_haftung_neben : artNachGlaeubigervertrag offen = .haftungNeben := rfl

/-- **Befund (§ 1406 Abs 2):** An die Stelle des bisherigen Schuldners tritt der Übernehmer nur, wenn das feststeht. -/
theorem befreiend_nur_bei_feststehender_stellung (w : Wertung) :
    artNachGlaeubigervertrag w = .befreiendeUebernahme ↔ w = ja := by
  cases w <;> simp [artNachGlaeubigervertrag]

/-- Zwei Lesarten zum Beitritt: Wortlaut (Vertrag mit dem Gläubiger) und Rechtsprechung (RS0108117: auch Schuldnervertrag). -/
inductive LesartBeitritt where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Entsteht die Haftung neben dem bisherigen Schuldner (Beitritt)? `vertragMitGlaeubiger`: ein Vertrag des Dritten mit dem Gläubiger; `nurSchuldnervertrag`: ein Vertrag nur zwischen Altschuldner und
    Neuschuldner. -/
def beitrittEntsteht (l : LesartBeitritt) (vertragMitGlaeubiger nurSchuldnervertrag : Bool) : Option Bool :=
  if vertragMitGlaeubiger then some true
  else match l with
    | .wortlaut => none
    | .rechtsprechung => if nurSchuldnervertrag then some true else none

/-- **Befund (§ 1406):** Besteht ein Vertrag mit dem Gläubiger, entsteht die Haftung neben dem bisherigen Schuldner in beiden Lesarten. -/
theorem beitritt_mit_glaeubigervertrag (l : LesartBeitritt) (n : Bool) : beitrittEntsteht l true n = some true := by
  cases l <;> simp [beitrittEntsteht]

/-- **Befund (Spannung zu § 1406):** Die Lesarten weichen nur ab, wenn ein Vertrag nur zwischen den Schuldnern besteht. -/
theorem lesarten_beitritt_weichen_nur_ab (g s : Bool) :
    beitrittEntsteht .wortlaut g s ≠ beitrittEntsteht .rechtsprechung g s ↔ (g = false ∧ s = true) := by
  cases g <;> cases s <;> simp [beitrittEntsteht]

/-! ## Nebenrechte (§ 1407 Abs 2 ABGB) -/

/-- Nebenrecht der Forderung: Bürgschaft, von einem Dritten bestelltes Pfand oder ein sonstiges Nebenrecht. -/
inductive Nebenrecht where
  | buergschaft
  | drittpfand
  | sonstiges
  deriving DecidableEq, Repr

/-- § 1407 Abs 2: Die Nebenrechte werden durch den Schuldnerwechsel nicht berührt; Bürgen und von dritten Personen bestellte Pfänder haften nur fort, wenn der Bürge oder Verpfänder zugestimmt hat. -/
def nebenrechtBleibt (n : Nebenrecht) (zugestimmt : Bool) : Bool :=
  match n with
  | .buergschaft => zugestimmt
  | .drittpfand => zugestimmt
  | .sonstiges => true

/-- **Befund (§ 1407 Abs 2):** Ein Nebenrecht bleibt genau, wenn es sonstiges ist oder der Bürge oder Verpfänder zugestimmt hat. -/
theorem nebenrecht_bleibt_gdw (n : Nebenrecht) (z : Bool) :
    nebenrechtBleibt n z = true ↔ (n = .sonstiges ∨ z = true) := by
  cases n <;> cases z <;> simp [nebenrechtBleibt]

/-! ## Liegenschaft (§ 1408 ABGB) -/

/-- § 1408 Satz 1: Übernimmt bei Veräußerung einer Liegenschaft der Erwerber ein haftendes Pfandrecht, ist das im Zweifel Schuldübernahme (`some true`); sonst sagt der Wortlaut nichts (`none`). -/
def liegenschaftSchuldUebernahme (pfandrechtUebernommen anderesVereinbart : Bool) : Option Bool :=
  if pfandrechtUebernommen && !anderesVereinbart then some true else none

/-- **Befund (§ 1408 Satz 1):** Im Zweifel ist es Schuldübernahme genau bei Übernahme des Pfandrechts ohne anderweitige Vereinbarung. -/
theorem liegenschaft_zweifel_gdw (p a : Bool) :
    liegenschaftSchuldUebernahme p a = some true ↔ (p = true ∧ a = false) := by
  cases p <;> cases a <;> simp [liegenschaftSchuldUebernahme]

/-- § 1408 Satz 2 und 3: Die Einwilligung des Gläubigers gilt als erteilt, wenn der Veräußerer ihn nach vollzogener Übertragung des Eigentums schriftlich und mit ausdrücklichem Hinweis auf diese Wirkung
    zur Annahme des neuen Schuldners auffordert und der Gläubiger nicht binnen sechs Monaten versagt. Wird versagt, ist die Einwilligung verweigert; sonst bleibt sie ausstehend. -/
def einwilligungDurchAufforderung (eigentumUebertragen schriftlich hinweisAufWirkung versagtBinnenFrist : Bool)
    (vollendeteMonate : Nat) : Einwilligung :=
  if versagtBinnenFrist then .verweigert
  else if eigentumUebertragen && schriftlich && hinweisAufWirkung && 6 ≤ vollendeteMonate then .erteilt
  else .ausstehend

/-- **Befund (§ 1408 Satz 2):** Die Einwilligung gilt durch die Aufforderung genau als erteilt, wenn alle Förmlichkeiten erfüllt sind, nicht versagt wurde und sechs Monate vollendet sind. -/
theorem einwilligung_durch_aufforderung_gdw (e s h v : Bool) (m : Nat) :
    einwilligungDurchAufforderung e s h v m = .erteilt ↔ (v = false ∧ e = true ∧ s = true ∧ h = true ∧ 6 ≤ m) := by
  cases e <;> cases s <;> cases h <;> cases v <;> simp [einwilligungDurchAufforderung]

/-- **Befund (§ 1408 Satz 2):** Grenze der Frist: Nach fünf vollendeten Monaten gilt die Einwilligung noch nicht als erteilt, nach sechs ja. -/
theorem aufforderung_grenze_sechs_monate :
    einwilligungDurchAufforderung true true true false 5 = .ausstehend ∧
    einwilligungDurchAufforderung true true true false 6 = .erteilt := by
  decide

/-- **Befund (§ 1408):** Nach ordnungsgemäßer Aufforderung und sechs Monaten ohne Versagung ist der Übernehmer befreiender Schuldner; ohne Hinweis auf die Wirkung haftet er nur wie ein Erfüllungsübernehmer. -/
theorem aufforderung_fuehrt_zur_befreienden_uebernahme (e s v : Bool) (m : Nat) (h : e = true) (hs : s = true) (hv : v = false) (hm : 6 ≤ m) :
    artNachSchuldnererklaerung (einwilligungDurchAufforderung e s true v m) = .befreiendeUebernahme ∧
    artNachSchuldnererklaerung (einwilligungDurchAufforderung e s false v m) = .erfuellungsuebernahme := by
  subst h hs hv
  simp [einwilligungDurchAufforderung, artNachSchuldnererklaerung, hm]

/-! ## Abgrenzung zur Neuerung (§ 1410 ABGB) -/

/-- Wirkung eines verabredeten Schuldnerwechsels: Schuldübernahme oder Neuerungsvertrag. -/
inductive Schuldnerwechsel where
  | schuldubernahme
  | neuerungsvertrag
  deriving DecidableEq, Repr

/-- § 1410: Tritt an die Stelle des aufgehobenen Schuldverhältnisses eine Verpflichtung des neuen Schuldners aus selbständigem Rechtsgrund oder unter Änderung des Hauptgegenstandes, tritt Neuerung ein,
    sonst Schuldübernahme. -/
def wechselart (selbstaendigerRechtsgrund aenderungHauptgegenstand : Bool) : Schuldnerwechsel :=
  if selbstaendigerRechtsgrund || aenderungHauptgegenstand then .neuerungsvertrag else .schuldubernahme

/-- **Befund (§ 1410):** Neuerung tritt genau bei selbständigem Rechtsgrund oder geändertem Hauptgegenstand ein. -/
theorem wechselart_gdw (r h : Bool) : wechselart r h = .neuerungsvertrag ↔ (r = true ∨ h = true) := by
  cases r <;> cases h <;> simp [wechselart]

/-- Beispiele: Nach Erklärung gegenüber dem Schuldner und erteilter Einwilligung tritt der Übernehmer an Stelle des Schuldners, vorher haftet er wie Erfüllungsübernehmer; zweifelhafter Vertrag mit dem
    Gläubiger bedeutet Haftung daneben; Aufforderung des Gläubigers nach sechs Monaten ohne Versagung gilt als Einwilligung, nach fünf noch nicht, bei Versagung ist sie verweigert; ein
    Drittpfand haftet ohne Zustimmung nicht fort. -/
theorem schuld_uebernahme_beispiele :
    wirkung (artNachSchuldnererklaerung .erteilt) = ⟨false, true⟩ ∧ wirkung (artNachSchuldnererklaerung .ausstehend) = ⟨true, false⟩ ∧
    artNachGlaeubigervertrag offen = .haftungNeben ∧ artNachGlaeubigervertrag ja = .befreiendeUebernahme ∧
    beitrittEntsteht .rechtsprechung false true = some true ∧ beitrittEntsteht .wortlaut false true = none ∧
    einwilligungDurchAufforderung true true true false 6 = .erteilt ∧ einwilligungDurchAufforderung true true true false 5 = .ausstehend ∧
    einwilligungDurchAufforderung true true true true 3 = .verweigert ∧ einwilligungDurchAufforderung true true false false 12 = .ausstehend ∧
    nebenrechtBleibt .drittpfand false = false ∧ nebenrechtBleibt .buergschaft true = true ∧ nebenrechtBleibt .sonstiges false = true ∧
    liegenschaftSchuldUebernahme true false = some true ∧ liegenschaftSchuldUebernahme true true = none ∧
    wechselart false true = .neuerungsvertrag ∧ wechselart false false = .schuldubernahme := by
  decide

end AustrianLawLean.ABGB.SchuldUebernahme
