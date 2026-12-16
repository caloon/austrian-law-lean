import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Maengelruege
import AustrianLawLean.UGB.Warenkauf

/-!
# Rügeobliegenheit bei Falschlieferung und Mengenfehlern, Aufbewahrungspflicht, Anwendungsbereich des Warenkaufs (§§ 378, 379, 381 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 378 (`NOR40069983`), § 379 (`NOR40069984`), § 381 (`NOR40070000`).

Viertes Buch, Zweiter Abschnitt „Warenkauf“. Modelliert ist, dass die Rügeobliegenheit des § 377 auch bei Lieferung einer anderen Ware oder einer anderen Menge gilt, außer die Abweichung ist offensichtlich so erheblich, dass der Verkäufer die Genehmigung ausgeschlossen sehen musste (§ 378); die Pflicht des Käufers, beanstandete, von einem anderen Ort übersendete Ware einstweilen aufzubewahren, und sein Notverkaufsrecht bei Verderb unter Beobachtung des § 373 (§ 379); und der Anwendungsbereich des Abschnitts auf Wertpapiere, Werkverträge über die Herstellung körperlicher beweglicher Sachen und Tauschverträge (§ 381), mit den Rechtssätzen zu Werkverträgen mit festem Einbau und mit untergeordneten Hilfsmitteln.

**Abgrenzung zur Gewährleistung:** Die Rüge nach § 377 und § 378 selbst (Frist, Rechtsfolge, Ausnahmen) rechnet das Modul `Maengelruege` (zu § 377); dieses Modul verwendet sein Ergebnis (`Maengelruege.anspruecheBestehenW`) und nimmt ihm nichts ab. Die Gewährleistung, der Schadenersatz wegen des Mangels selbst und die Irrtumsanfechtung, die § 377 Abs 2 bei unterlassener Rüge ausschließt, stehen im ABGB (`ABGB.GewaehrleistungFaelle`, `ABGB.MangelSchadenersatz`, `ABGB.Irrtum`, `ABGB.Kauf`) und werden nur genannt. Für die Frist der Rüge („binnen angemessener Frist“) verwendet das Modell wie dort Tage und eine Eingabe `frist`; die angemessene Frist ist keine Zahl des Gesetzes. Die Verkaufsvorschriften des § 373 (Art, Unternehmer, Androhung, Mitbieten, Benachrichtigung) rechnet `Warenkauf`; hier werden seine Bausteine für den Notverkauf des Käufers verwendet.

Zitate:
* **§ 378 UGB:**
  * § 378: „Die Vorschriften des § 377 finden auch dann Anwendung, wenn eine andere als die bedungene Ware oder eine andere als die bedungene Menge von Waren geliefert ist, sofern die gelieferte Ware nicht offensichtlich von der Bestellung so erheblich abweicht, daß der Verkäufer die Genehmigung des Käufers als ausgeschlossen betrachten mußte.“
* **§ 379 UGB:**
  * § 379 Abs 1: „Ist der Kauf für beide Teile ein unternehmensbezogenes Geschäft, so ist der Käufer, wenn er die ihm von einem anderen Orte übersendete Ware beanstandet, verpflichtet, für ihre einstweilige Aufbewahrung zu sorgen.“
  * § 379 Abs 2: „Er kann die Ware, wenn sie dem Verderb ausgesetzt und Gefahr im Verzug ist, unter Beobachtung der Vorschriften des § 373 verkaufen lassen.“
* **§ 381 UGB:**
  * § 381 Abs 1: „Die in diesem Abschnitte für den Kauf von Waren getroffenen Vorschriften gelten auch für den Kauf von Wertpapieren.“
  * § 381 Abs 2: „Sie finden auch auf Werkverträge über die Herstellung körperlicher beweglicher Sachen und Tauschverträge über körperliche bewegliche Sachen Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 378 (0 Treffer), § 379 (0 Treffer), § 381 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Zu §§ 378 und 379 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §378“ und „UGB §379“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 381, OGH **RS0131100** (`ECLI:AT:OGH0002:2016:RS0131100`, 3Ob153/16w; 2016-11-23): »Ist die herzustellende Sache an sich beweglich, aber zum festen Einbau in eine unbewegliche bestimmt, so geht es grundsätzlich insgesamt um die Herstellung einer unbeweglichen Sache, für die keine Rügeobliegenheit besteht, sofern der Schuldner vereinbarungsgemäß die bewegliche Sache selbst mit der unbeweglichen in feste Verbindung bringt.« Im Modell `werkvertragUnterAbs2`: In diesem Fall ist der Werkvertrag nicht von § 381 Abs 2 erfasst (`nein`). Das Wort „grundsätzlich“ lässt Ausnahmen zu; das Modell kennt keine (**Anwendung**, siehe „Nicht modelliert“).
* § 381, OGH **RS0125682** (`ECLI:AT:OGH0002:2010:RS0125682`, 2Ob245/09g; 2010-01-28): »Von einem Werkvertrag „über die Herstellung körperlicher beweglicher Sachen“ iSd § 381 Abs 2 UGB kann nicht mehr gesprochen werden, wenn die geschuldete Leistung unter Umständen zwar eines Hilfsmittels wie zB Papier bedarf, dieses aber technisch und wirtschaftlich von untergeordneter Bedeutung ist.« Im Modell ebenfalls `werkvertragUnterAbs2` (Eingabe `hilfsmittelUntergeordnet`): Dann ist der Werkvertrag nicht erfasst (`nein`).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Beide Rechtssätze zu § 381 grenzen den Begriff „Herstellung körperlicher beweglicher Sachen“ ein, den der Text nicht erklärt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 378 sagt, § 377 finde auch bei Falschlieferung und Mengenabweichung Anwendung, „sofern“ die Abweichung nicht offensichtlich so erheblich ist; ob die Abweichung offensichtlich so erheblich ist und was ein Verkäufer „als ausgeschlossen betrachten mußte“, ist eine Wertung (Eingabe `genehmigungOffensichtlichAusgeschlossen`). Anwendung von § 377 heißt: die Obliegenheit des § 377 besteht; ihr Ergebnis steht in `Maengelruege`.
* § 379 Abs 1 verlangt die Aufbewahrung für den beanstandenden Käufer bei einem für beide Teile unternehmensbezogenen Kauf und Ware, die „von einem anderen Orte übersendet“ wurde. Ein Kauf, bei dem eine Voraussetzung fehlt, ist nicht geregelt (`none`), nicht „keine Pflicht“.
* § 379 Abs 2 verweist auf „unter Beobachtung der Vorschriften des § 373“; das Modell übernimmt Art des Verkaufs, befugten Unternehmer und die Entbehrlichkeit der Androhung, nicht die Verkäufer-Vorschriften des § 373 Abs 1 (Hinterlegung) und Abs 3 (Rechnung des „säumigen Käufers“). Wem der Erlös des Käufer-Notverkaufs zugerechnet wird, sagt der Text nicht.
* § 381 Abs 1 und 2: Dass der Abschnitt auf andere als die genannten Geschäfte angewendet werden kann, sagt der Text nicht und schließt es auch nicht aus (`offen`).

## Befunde

* **Falschlieferung und Mengenfehler (`ansprueche378_beispiele`, `abweichungsart_egal`):** Bei Lieferung einer anderen Ware oder einer anderen Menge gilt die Rüge wie bei einem Mangel; ob die Ansprüche bleiben, hängt an `Maengelruege`. Ist die Abweichung offensichtlich so erheblich, dass der Verkäufer die Genehmigung als ausgeschlossen betrachten musste, bleiben die Ansprüche unberührt; die Art der Abweichung ist gleichgültig.
* **Aufbewahrung und Notverkauf (`aufbewahrung_beispiele`, `notverkauf_beispiele`, `notverkauf_androhung_entbehrlich`):** Die Aufbewahrungspflicht trifft den Käufer nur bei allen drei Voraussetzungen; der Notverkauf braucht dazu Verderb mit Gefahr im Verzug, eine zulässige Verkaufsart und einen befugten Unternehmer, die Androhung ist wegen des Verderbs entbehrlich (§ 373 Abs 2 Satz 2).
* **Anwendungsbereich (`anwendbar_beispiele`, `werkvertrag_beispiele`):** Kauf von Wertpapieren und Tauschverträge über körperliche bewegliche Sachen sind erfasst; ein Werkvertrag nur, wenn die Herstellung einer körperlichen beweglichen Sache geschuldet ist und weder ein fester Einbau durch den Schuldner noch ein bloß untergeordnetes Hilfsmittel vorliegt.

**Annahmen:**
* „Verderb“ und „Gefahr im Verzug“ (§ 379 Abs 2) sind wie in `Warenkauf` ein gemeinsamer `Bool` der Eingabe; die Frist der Rüge ist die Eingabe `frist` von `Maengelruege`.
* Das Wort „grundsätzlich“ in RS0131100 ist als Regel ohne Ausnahme modelliert.

## Nicht modelliert

* Wann eine Sache „zum festen Einbau in eine unbewegliche bestimmt“ ist und ob der Schuldner sie „vereinbarungsgemäß“ selbst einbaut (Tatsachen der Eingabe); Ausnahmen vom „grundsätzlich“ des Rechtssatzes RS0131100.
* Die Hinterlegung und den Selbsthilfeverkauf des Verkäufers (§ 373, Modul `Warenkauf`); die Gewährleistung (ABGB, siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 378, 379, 381 UGB, OGH RS0131100, RS0125682 | `ansprueche378_beispiele`, `abweichungsart_egal`, `notverkauf_androhung_entbehrlich`, `werkvertrag_beispiele`, `anwendbar_beispiele`

namespace AustrianLawLean.UGB.RuegeAliudAufbewahrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Warenkauf (Verkaufsart)
open AustrianLawLean.UGB.Maengelruege (Kauf)

/-- Die Abweichung der gelieferten Ware von der Bestellung. -/
inductive Abweichung where
  /-- Eine andere als die bedungene Ware. -/
  | andereWare
  /-- Eine andere als die bedungene Menge von Waren. -/
  | andereMenge
  deriving DecidableEq, Repr

/-- § 378: Die Vorschriften des § 377 finden auch bei Lieferung einer anderen Ware oder Menge Anwendung, sofern die Abweichung nicht offensichtlich so erheblich ist, dass der Verkäufer die Genehmigung des Käufers als ausgeschlossen betrachten musste. Die Art der Abweichung ist gleichgültig (`abweichungsart_egal`).
    @key 10001702/p378/t1 -/
def ruegeAnwendbar (_a : Abweichung) (genehmigungOffensichtlichAusgeschlossen : Wertung) : Wertung :=
  Wertung.nicht genehmigungOffensichtlichAusgeschlossen

/-- § 378 mit § 377 Abs 2 und 4: Bleiben die Ansprüche des Käufers bei Lieferung einer anderen Ware oder Menge erhalten? `ja` bei der Ausnahme (die Rüge ist nicht nötig) oder wenn `Maengelruege.anspruecheBestehenW` `ja` sagt; `nein`, wenn die Rüge gilt und verspätet ist; sonst `offen`.
    @key 10001702/p378/t1 -/
def ansprueche378 (a : Abweichung) (genehmigungOffensichtlichAusgeschlossen : Wertung) (k : Kauf) (tageBisAbsendung frist : Nat) : Wertung :=
  Wertung.oder (Wertung.nicht (ruegeAnwendbar a genehmigungOffensichtlichAusgeschlossen))
    (Maengelruege.anspruecheBestehenW k tageBisAbsendung frist)

/-- Der Kauf mit unternehmensbezogenem Geschäft und ohne Vorsatz des Verkäufers; ein Muster für die Beispiele. -/
def musterKauf : Kauf := { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein }

/-- Grenzfälle (§ 378, beidseitig): Rüge nach 14 Tagen bei einer Frist von 14 Tagen rechtzeitig, nach 15 verspätet; die Ausnahme hebt die Folge auf; offene Ausnahme bei verspäteter Rüge `offen`. -/
theorem ansprueche378_beispiele :
    ansprueche378 .andereWare .nein musterKauf 14 14 = .ja ∧ ansprueche378 .andereWare .nein musterKauf 15 14 = .nein ∧
    ansprueche378 .andereWare .ja musterKauf 15 14 = .ja ∧ ansprueche378 .andereWare .offen musterKauf 15 14 = .offen ∧
    ansprueche378 .andereWare .offen musterKauf 14 14 = .ja ∧
    ruegeAnwendbar .andereMenge .nein = .ja ∧ ruegeAnwendbar .andereMenge .ja = .nein ∧ ruegeAnwendbar .andereMenge .offen = .offen := by
  decide

/-- Die Art der Abweichung (andere Ware, andere Menge) ist gleichgültig. -/
theorem abweichungsart_egal (g : Wertung) (k : Kauf) (t f : Nat) :
    ansprueche378 .andereWare g k t f = ansprueche378 .andereMenge g k t f ∧
    ruegeAnwendbar .andereWare g = ruegeAnwendbar .andereMenge g := ⟨rfl, rfl⟩

/-- Die Lage des Käufers nach § 379 Abs 1. -/
structure Lage where
  /-- Der Kauf ist für beide Teile ein unternehmensbezogenes Geschäft. -/
  beideUnternehmer : Bool
  /-- Die Ware wurde von einem anderen Ort übersendet. -/
  vonAnderemOrtUebersendet : Bool
  /-- Der Käufer beanstandet die Ware. -/
  beanstandet : Bool
  deriving DecidableEq, Repr

/-- § 379 Abs 1: Der Käufer ist verpflichtet, für die einstweilige Aufbewahrung der Ware zu sorgen, wenn der Kauf für beide Teile unternehmensbezogen ist, die Ware von einem anderen Ort übersendet wurde und er sie beanstandet. Fehlt eine Voraussetzung, ist die Pflicht nicht geregelt (`none`).
    @key 10001702/p379/abs1 -/
def aufbewahrungspflicht (l : Lage) : Option Bool :=
  if l.beideUnternehmer && l.vonAnderemOrtUebersendet && l.beanstandet then some true else none

theorem aufbewahrung_beispiele :
    aufbewahrungspflicht ⟨true, true, true⟩ = some true ∧ aufbewahrungspflicht ⟨false, true, true⟩ = none ∧
    aufbewahrungspflicht ⟨true, false, true⟩ = none ∧ aufbewahrungspflicht ⟨true, true, false⟩ = none := by decide

/-- § 379 Abs 2: Der Käufer kann die Ware, wenn sie dem Verderb ausgesetzt und Gefahr im Verzug ist, unter Beobachtung der Vorschriften des § 373 verkaufen lassen: bei den Voraussetzungen des Abs 1, Verderb mit Gefahr im Verzug, zulässiger Verkaufsart (öffentliche Versteigerung, oder freihändig bei Börsen- oder Marktpreis und laufendem Preis) und befugtem Unternehmer. Eine Androhung braucht es nicht (`notverkauf_androhung_entbehrlich`).
    @key 10001702/p379/abs2 -/
def notverkaufBefugt (l : Lage) (verderbUndGefahrImVerzug : Bool) (befugterUnternehmer : Wertung) (art : Verkaufsart)
    (hatBoersenOderMarktpreis zumLaufendenPreis : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (l.beideUnternehmer && l.vonAnderemOrtUebersendet && l.beanstandet && verderbUndGefahrImVerzug))
    (Wertung.und (Wertung.ofBool (Warenkauf.verkaufsartZulaessig hatBoersenOderMarktpreis zumLaufendenPreis art)) befugterUnternehmer)

/-- Bei Verderb mit Gefahr im Verzug ist die Androhung entbehrlich (§ 373 Abs 2 Satz 2), gleichgültig, ob sie untunlich ist. -/
theorem notverkauf_androhung_entbehrlich (u : Wertung) :
    Warenkauf.androhungEntbehrlich true u = .ja := by
  cases u <;> rfl

theorem notverkauf_beispiele :
    notverkaufBefugt ⟨true, true, true⟩ true .ja .oeffentlicheVersteigerung false false = .ja ∧
    notverkaufBefugt ⟨true, true, true⟩ true .ja .freihaendig true true = .ja ∧
    notverkaufBefugt ⟨true, true, true⟩ true .ja .freihaendig false true = .nein ∧
    notverkaufBefugt ⟨true, true, true⟩ true .ja .freihaendig true false = .nein ∧
    notverkaufBefugt ⟨true, true, true⟩ false .ja .oeffentlicheVersteigerung false false = .nein ∧
    notverkaufBefugt ⟨true, true, false⟩ true .ja .oeffentlicheVersteigerung false false = .nein ∧
    notverkaufBefugt ⟨true, true, true⟩ true .nein .oeffentlicheVersteigerung false false = .nein ∧
    notverkaufBefugt ⟨true, true, true⟩ true .offen .oeffentlicheVersteigerung false false = .offen := by decide

/-- Die Werkvertrags-Lage nach § 381 Abs 2 mit den Rechtssätzen RS0131100 und RS0125682. -/
structure Werkvertrag where
  /-- Geschuldet ist die Herstellung einer körperlichen beweglichen Sache (Wertung des Begriffs, Eingabe). -/
  herstellungKoerperlichBeweglich : Wertung
  /-- RS0125682: Die Leistung bedarf eines Hilfsmittels, das technisch und wirtschaftlich von untergeordneter Bedeutung ist. -/
  hilfsmittelUntergeordnet : Bool
  /-- RS0131100: Die herzustellende Sache ist zum festen Einbau in eine unbewegliche bestimmt. -/
  zumFestenEinbauBestimmt : Bool
  /-- RS0131100: Der Schuldner bringt die Sache vereinbarungsgemäß selbst in feste Verbindung. -/
  schuldnerBautSelbstEin : Bool
  deriving DecidableEq, Repr

/-- § 381 Abs 2 mit RS0125682 und RS0131100: Ein Werkvertrag ist erfasst, wenn die Herstellung einer körperlichen beweglichen Sache geschuldet ist; nicht erfasst (`nein`), wenn das Hilfsmittel untergeordnet ist (RS0125682) oder die Sache zum festen Einbau bestimmt ist und der Schuldner selbst einbaut (RS0131100, „grundsätzlich“). Feststehendes schlägt Offenes.
    @key 10001702/p381/abs2 -/
def werkvertragUnterAbs2 (w : Werkvertrag) : Wertung :=
  if w.hilfsmittelUntergeordnet || (w.zumFestenEinbauBestimmt && w.schuldnerBautSelbstEin) then .nein
  else w.herstellungKoerperlichBeweglich

/-- Das Geschäft, dessen Zuordnung zum Abschnitt „Warenkauf“ gefragt ist. -/
inductive Geschaeft where
  /-- Kauf von Waren. -/
  | warenkauf
  /-- Kauf von Wertpapieren (§ 381 Abs 1). -/
  | wertpapierkauf
  /-- Ein Werkvertrag (§ 381 Abs 2). -/
  | werkvertrag (w : Werkvertrag)
  /-- Ein Tauschvertrag; die Eingabe sagt, ob er körperliche bewegliche Sachen betrifft (§ 381 Abs 2). -/
  | tausch (koerperlichBeweglich : Wertung)
  /-- Ein anderes Geschäft; § 381 sagt dazu nichts. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 381: Gelten die Vorschriften des Abschnitts für das Geschäft? Für den Kauf von Waren (Grundfall) und von Wertpapieren (Abs 1) `ja`; für Werkverträge und Tauschverträge nach Abs 2 und den Rechtssätzen; für andere Geschäfte sagt § 381 nichts (`offen`).
    @key 10001702/p381/abs1, 10001702/p381/abs2 -/
def anwendbar : Geschaeft → Wertung
  | .warenkauf => .ja
  | .wertpapierkauf => .ja
  | .werkvertrag w => werkvertragUnterAbs2 w
  | .tausch kb => kb
  | .sonstiges => .offen

theorem werkvertrag_beispiele :
    werkvertragUnterAbs2 ⟨.ja, false, false, false⟩ = .ja ∧ werkvertragUnterAbs2 ⟨.ja, true, false, false⟩ = .nein ∧
    werkvertragUnterAbs2 ⟨.ja, false, true, true⟩ = .nein ∧ werkvertragUnterAbs2 ⟨.ja, false, true, false⟩ = .ja ∧
    werkvertragUnterAbs2 ⟨.ja, false, false, true⟩ = .ja ∧ werkvertragUnterAbs2 ⟨.offen, false, false, false⟩ = .offen ∧
    werkvertragUnterAbs2 ⟨.offen, true, false, false⟩ = .nein ∧ werkvertragUnterAbs2 ⟨.nein, false, false, false⟩ = .nein := by decide

theorem anwendbar_beispiele :
    anwendbar .warenkauf = .ja ∧ anwendbar .wertpapierkauf = .ja ∧ anwendbar (.tausch .ja) = .ja ∧ anwendbar (.tausch .nein) = .nein ∧
    anwendbar (.tausch .offen) = .offen ∧ anwendbar .sonstiges = .offen ∧
    anwendbar (.werkvertrag ⟨.ja, true, false, false⟩) = .nein := by decide

end AustrianLawLean.UGB.RuegeAliudAufbewahrung
