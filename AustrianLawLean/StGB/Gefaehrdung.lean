import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Begriffsbestimmungen

/-!
# Aussetzung, Gefährdung der körperlichen Sicherheit, Einwilligung des Verletzten, Raufhandel und tätlicher Angriff auf Bedienstete (§§ 82, 89, 90, 91, 91a StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 82 (`NOR12029625`), § 89 (`NOR40173620`), § 90 (`NOR40281263`), § 91 (`NOR40173621`), § 91a (`NOR40217852`). Die Körperverletzungen (§§ 83 bis 88) stehen in `StGB.Koerperverletzung` und `StGB.Delikte`, die fahrlässige Tötung unter besonders gefährlichen Verhältnissen (§ 81) in `StGB.FahrlaessigeToetung`, das Imstichlassen eines Verletzten (§ 94) in `StGB.Imstichlassen`, die Strafdrohung (§ 17) in `StGB.AllgemeinerTeil`.

Zitate:
* **§ 82 StGB:** „Wer das Leben eines anderen dadurch gefährdet, daß er ihn in eine hilflose Lage bringt und in dieser Lage im Stich läßt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. … Ebenso ist zu bestrafen, wer das Leben eines anderen, der unter seiner Obhut steht oder dem er sonst beizustehen verpflichtet ist (§ 2), dadurch gefährdet, daß er ihn in einer hilflosen Lage im Stich läßt. … Hat die Tat den Tod des Gefährdeten zur Folge, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 89 StGB:** „Wer vorsätzlich, grob fahrlässig (§ 6 Abs. 3) oder fahrlässig unter den in § 81 Abs. 2 umschriebenen Umständen, eine Gefahr für das Leben, die Gesundheit oder die körperliche Sicherheit eines anderen herbeiführt, ist mit Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen.“
* **§ 90 StGB:** „Eine Körperverletzung oder Gefährdung der körperlichen Sicherheit ist nicht rechtswidrig, wenn der Verletzte oder Gefährdete in sie einwilligt und die Verletzung oder Gefährdung als solche nicht gegen die guten Sitten verstößt. … Die von einem Arzt an einer Person mit deren Einwilligung vorgenommene Sterilisation ist nicht rechtswidrig, wenn entweder die Person bereits das fünfundzwanzigste Lebensjahr vollendet hat oder der Eingriff aus anderen Gründen nicht gegen die guten Sitten verstößt. … In eine Genitalverstümmelung (§ 85 Abs. 1 Z 2a) kann nicht eingewilligt werden. … In die Entnahme eines Organs im Sinn des § 3 Z 6 des Bundesgesetzes über die Transplantation von menschlichen Organen (Organtransplantationsgesetz – OTPG), BGBl. I Nr. 108/2012, einer Person, die das 18. Lebensjahr noch nicht vollendet hat, kann nicht eingewilligt werden.“
* **§ 91 StGB:** „Wer an einer Schlägerei tätlich teilnimmt, ist schon wegen dieser Teilnahme mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen, wenn die Schlägerei eine schwere Körperverletzung (§ 84 Abs. 1) eines anderen verursacht, wenn sie aber den Tod eines anderen verursacht, mit Freiheitsstrafe bis zu zwei Jahren. … Wer an einem Angriff mehrerer tätlich teilnimmt, ist schon wegen dieser Teilnahme mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen, wenn der Angriff eine Körperverletzung eines anderen verursacht, wenn er aber eine schwere Körperverletzung eines anderen verursacht, mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen, wenn er den Tod eines anderen verursacht, mit Freiheitsstrafe bis zu zwei Jahren. … Wer an einer Schlägerei oder einem Angriff mehrerer in einem Sicherheitsbereich bei einer Sportgroßveranstaltung (§ 49a SPG) tätlich teilnimmt, ist schon wegen dieser Teilnahme mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. … Der Täter, dem aus der Teilnahme kein Vorwurf gemacht werden kann, ist nicht zu bestrafen.“
* **§ 91a StGB:** „Wer eine Person, … die mit der Kontrolle der Einhaltung der Beförderungsbedingungen oder der Lenkung eines Beförderungsmittels einer dem öffentlichen Verkehr dienenden Anstalt betraut ist, … in einem gesetzlich geregelten Gesundheitsberuf, für eine anerkannte Rettungsorganisation oder in der Verwaltung im Bereich eines solchen Berufs, insbesondere einer Krankenanstalt, oder als Organ der Feuerwehr tätig ist, … während der Ausübung ihrer Tätigkeit tätlich angreift, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 82 (22 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 89 (19, ebenso), § 90 (22, ebenso), § 91 (54, ebenso), § 91a (0). Nicht abgefragt: VwGH und VfGH.
* **§ 82, OGH RS0092317** (`ECLI:AT:OGH0002:1989:RS0092317`, 2020-07-10): »Der Tatbestand nach § 82 Abs 1 StGB erfordert ein in einem aktiven Tun gelegenes Verhalten, weshalb er durch bloßes Unterlassen nicht verwirklicht werden kann.« Ebenso RS0089106 (der untätige Garant nur nach Abs 2); im Modell die Tatsache `inHilfloseLageGebracht`.
* **§ 82, OGH RS0092309** (`ECLI:AT:OGH0002:1978:RS0092309`, 2020-07-10): »§ 82 StGB ist ein Erfolgsdelikt, das mit Eintritt der konkreten Lebensgefahr (die durch das Imstichlassen entweder erst geschaffen oder vergrößert wurde) vollendet ist.« Ebenso RS0092305 (»nahe Möglichkeit des Eintrittes des Todes«); im Modell die Wertung `konkreteLebensgefahr`.
* **§ 82, OGH RS0092300** (`ECLI:AT:OGH0002:1989:RS0092300`, 1989-11-08): »Die beiden im § 82 Abs 1 und Abs 2 StGB angeführten selbständigen Deliktsfälle setzen ein Handeln des Täters mit zumindest bedingtem, auf Herbeiführung einer konkreten Lebensgefährdung des Tatopfers gerichteten Vorsatz voraus.«
* **§ 82, OGH RS0092368** (`ECLI:AT:OGH0002:1994:RS0092368`, 1994-08-18): »Die Erfolgsqualifikation des § 82 Abs 3 StGB kann dem Täter nicht schon auf Grund der Tatsache des Todeseintritts schlechthin, sondern erst dann angelastet werden, wenn der Tod eine (quasikausale) Folge des Imstichlassens ist.« Im Modell die Tatsache `todAlsFolge`; ebenso RS0092366, RS0092355.
* **§ 82, OGH RS0092359** (`ECLI:AT:OGH0002:1977:RS0092359`, 2013-07-09): »Obhut verlangt ein faktisches Schutzverhältnis oder Betreuungsverhältnis zwischen Täter und Opfer« Im Modell die Wertung `obhutOderBeistandspflicht`; RS0089110 (Kleinkind, Garantenstellung der Eltern) gelesen.
* **§ 89, OGH RS0092809** (`ECLI:AT:OGH0002:1988:RS0092809`, 2025-09-10): »Zur Erfüllung des Tatbestands nach § 89 StGB ist die unter besonders gefährlichen Verhältnissen verschuldete Verursachung einer konkreten Gefährdung eines anderen erforderlich.« Ebenso RS0119773, RS0092786, RS0092776, RS0101077, RS0092558 (konkrete Gefahr); im Modell die Wertung `konkreteGefahr`.
* **§ 89, OGH RS0092828** (`ECLI:AT:OGH0002:1993:RS0092828`, 1993-04-27): »Das Gefährlichkeitsdelikt des § 89 StGB ist nicht auf die Schuldform der Fahrlässigkeit beschränkt.« Bestätigt den Wortlaut („vorsätzlich“).
* **§ 89, OGH RS0134838** (`ECLI:AT:OGH0002:2024:RS0134838`, 2024-05-14): »§ 89 StGB wird durch das Vergehen der fahrlässigen Gemeingefährdung nach § 177 Abs 1 StGB, das aufgrund des größeren Gefährdungsumfangs durch eine intensivere Rechtsgutbeeinträchtigung gekennzeichnet ist, verdrängt (stillschweigende Subsidiarität).« Nicht modelliert (Konkurrenz); RI0000007 und RS0102601 gelesen.
* **§ 90, OGH RS0092855** (`ECLI:AT:OGH0002:1978:RS0092855`, 2002-11-13): »es kommt vielmehr darauf an, ob in der Verletzung als solcher eine Sittenwidrigkeit liegt.« Bestätigt den Wortlaut („als solche“).
* **§ 90, OGH RS0089587** (`ECLI:AT:OGH0002:1978:RS0089587`, 2002-11-13): »Eine Einwilligung, die auf keinem wertorientierten oder allgemein verständlichen Grund (hier: auf bloßen Mutwillen) beruht, widerspricht den guten Sitten.«
* **§ 90, OGH RS0117222** (`ECLI:AT:OGH0002:2002:RS0117222`, 2002-11-13): »Bei der erfolgsbezogenen Einwilligung bezüglich schwerer Verletzungen ist es erforderlich, den Einzelnen gegen den unbedachten und voreiligen Gebrauch der Freiheit vor sich selbst zu schützen« Im Modell Teil der Wertung `sittenwidrig`.
* **§ 90, OGH RS0092882** (`ECLI:AT:OGH0002:1977:RS0092882`, 2007-01-23): »Sadistische oder masochistische Mißhandlungen verstoßen grundsätzlich gegen die guten Sitten« und **RS0092851** (`ECLI:AT:OGH0002:1989:RS0092851`, 2007-01-23): »Die Duldung der Zufügung von an sich leichten Verletzungen (Striemen nach Fesselung und Auspeitschen) im Verlauf eines freiwilligen sadomasochistischen Verkehrs ist angesichts der Zustimmung des Opfers nicht strafbar.« Beide Rechtssätze sind denselben Entscheidungen (12 Os 17/89, 11 Os 134/06z) zugeordnet; das Modell lässt die Sittenwidrigkeit als Wertung.
* **§ 90, OGH RS0089596** (`ECLI:AT:OGH0002:1978:RS0089596`, 1990-02-22): »Voraussetzung einer rechtswirksamen - ausdrücklich oder konkludent erklärten - Einwilligung ist ua die konkrete Einsichtsfähigkeit des Einwilligenden« Im Modell steckt das in der Tatsache `einwilligung` (wirksame Einwilligung).
* **§ 90, OGH RS0009076** (`ECLI:AT:OGH0002:1977:RS0009076`, 2012-06-12): »Die Einwilligung eines Pflegebefohlenen (hier: Entmündigten) in seine Sterilisation kann durch den gesetzlichen Vertreter ersetzt werden, wenn der Pflegebefohlene zu einer Willenserklärung hierüber unfähig ist.« Nicht modelliert (Zivilrecht, Vertretung); RS0117221, RS0117223 (Suchtgift, überlegenes Sachwissen) und RS0089532 (StG) gelesen, nicht übernommen.
* **§ 91, OGH RS0090679** (`ECLI:AT:OGH0002:1975:RS0090679`, 2017-12-12): »Der Vorsatz des Täters muss nur die tätliche Teilnahme an der Schlägerei oder an einem Angriff mehrerer umfassen.« Darum ist die Folge (Körperverletzung, Tod) im Modell eine Tatsache ohne Vorsatz.
* **§ 91, OGH RS0092952** (`ECLI:AT:OGH0002:1976:RS0092952`, 2006-10-10): »Sie setzt daher eine tätliche Auseinandersetzung von mindestens drei Personen voraus.« und **RS0092826** (`ECLI:AT:OGH0002:1976:RS0092826`, 2006-10-10): »Ein "Angriff mehrerer" setzt voraus, dass auf einer Seite zwei Personen aktiv teilnehmen.« Satz `beteiligte_mindestzahl`.
* **§ 91, OGH RS0092769** (`ECLI:AT:OGH0002:1976:RS0092769`, 2006-10-10): »Die beiden Deliktsfälle des § 91 StGB unterscheiden sich nicht durch die Anzahl der an der Aktion beteiligten beziehungsweise von ihr betroffenen Personen« Im Modell die Art `Auseinandersetzung` als Eingabe.
* **§ 91, OGH RS0125921** (`ECLI:AT:OGH0002:2010:RS0125921`, 2017-12-12) gelesen: Er nennt für Abs 1 »Geldstrafe bis zu 360 Tagessätzen«; die geltende Fassung droht in Abs 1 Geldstrafe bis zu 720 Tagessätzen an (der Rechtssatz betrifft eine frühere Fassung). RS0092496 (Auffangtatbestand), RS0088726, RS0088905 (Notwehr im Raufhandel), RS0090186, RS0092998 gelesen, nicht übernommen.
* **§ 91a:** keine Rechtssätze gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 91 Abs 1 nennt für die Schlägerei nur die Folgen schwere Körperverletzung und Tod, Abs 2 für den Angriff mehrerer auch die (leichte) Körperverletzung. Eine Schlägerei mit bloß leichter Verletzung erfüllt Abs 1 nicht (`schlaegerei_leichte_verletzung_nicht`); außerhalb einer Sportgroßveranstaltung bleibt dann nur die Körperverletzung selbst.
* § 91 sagt nicht, welcher Strafrahmen gilt, wenn Abs 2a und Abs 1 oder 2 zugleich erfüllt sind (Tod bei einer Sportgroßveranstaltung). Das Modell nimmt den Rahmen mit dem höheren Höchstmaß (Annahme, `raufhandel_hoeherer_rahmen`).
* § 90 Abs 2 spricht nur von der Sterilisation „von einem Arzt“. Was für eine Sterilisation durch einen Nichtarzt gilt, sagt er nicht; das Modell prüft sie nach Abs 1 (Annahme).
* § 90 Abs 4 verbietet die Einwilligung nur bei Personen unter achtzehn; die Organentnahme bei Volljährigen prüft das Modell nach Abs 1 (Annahme; das OTPG ist nicht modelliert).
* § 91a schützt die Personen nur „während der Ausübung ihrer Tätigkeit“, § 83 Abs 3 dieselben Gruppen „während oder wegen“; § 91a Z 2 nennt die Tätigkeit für eine anerkannte Rettungsorganisation, § 83 Abs 3 Z 2 die Tätigkeit in einer solchen. Das Modell folgt dem Wortlaut des § 91a (`angriff_nach_dienst_nicht`).

## Befunde

* **Aussetzung (`aussetzung_tun_oder_garant`, `aussetzung_todesfolge`):** Wer jemanden in eine hilflose Lage bringt, braucht keine Obhutspflicht (Abs 1); wer ihn nur im Stich lässt, nur mit Obhut oder Beistandspflicht (Abs 2). Die Todesfolge hebt den Rahmen auf ein bis zehn Jahre.
* **Gefährdung (`gefaehrdung_leichte_fahrlaessigkeit_nicht`):** Leichte Fahrlässigkeit ohne die Umstände des § 81 Abs 2 erfüllt § 89 nicht.
* **Einwilligung (`sterilisation_grenze_25`, `genitalverstuemmelung_keine_einwilligung`, `organentnahme_grenze_18`):** Ab dem fünfundzwanzigsten Geburtstag ist die ärztliche Sterilisation mit Einwilligung nicht rechtswidrig, davor nur, wenn sie nicht sittenwidrig ist; in die Genitalverstümmelung kann niemand einwilligen, in die Organentnahme niemand unter achtzehn.
* **Raufhandel (`schlaegerei_leichte_verletzung_nicht`, `sportveranstaltung_ohne_folge`, `abs3_kein_vorwurf`):** Bei einer Sportgroßveranstaltung genügt die tätliche Teilnahme ohne jede Folge; wem kein Vorwurf gemacht werden kann, ist nicht zu bestrafen.
* **Tätlicher Angriff (`angriff_nach_dienst_nicht`):** Ein Angriff auf eine Zugbegleiterin nach Dienstende erfüllt § 91a nicht.

**Annahmen:** Tatsachen sind Pflichtfelder; Vorsatz und Schuldform sind Tatfragen als `Option` (`none`: nicht festgestellt). Obhut, Sittenwidrigkeit und der Vorwurf aus der Teilnahme sind Wertungen. Die Zahl `beteiligte` in `raufhandel` zählt bei der Schlägerei alle Beteiligten, beim Angriff mehrerer die Angreifer. „Tatbestand nicht erfüllt“ heißt nicht „straflos“. Die Ergebnisse `Rechtfertigung.nichtRechtswidrig` und `Rechtfertigung.keineRechtfertigung` sagen nichts über andere Rechtfertigungsgründe.

## Nicht modelliert

Konkurrenzen (RS0134838, RS0092496), Notwehr im Raufhandel (RS0088726), die Ersetzung der Einwilligung durch Vertreter (RS0009076), das Organtransplantationsgesetz, Versuch und Beteiligung, die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 89, 90, 91, 91a StGB (Aussetzung, Gefährdung der körperlichen Sicherheit, Einwilligung, Raufhandel, tätlicher Angriff) | `aussetzung_tun_oder_garant`, `sterilisation_grenze_25`, `organentnahme_grenze_18`, `raufhandel_hoeherer_rahmen`, `einwilligung_monoton`

namespace AustrianLawLean.StGB.Gefaehrdung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung deliktsart)
open AustrianLawLean.StGB.Begriffsbestimmungen (ausFeststellung minderjaehrig)

/-! ## Strafrahmen (lokale Schnittstelle) -/

/-- Strafrahmen: Freiheitsstrafe von `minMonate` bis `maxMonate` Monaten, wahlweise Geldstrafe bis zu `tagessaetze`
    Tagessätzen (0: keine Geldstrafe angedroht). Lokale Schnittstelle dieses Moduls, bis ein gemeinsamer Baustein für die
    Strafdrohung besteht. -/
structure Rahmen where
  minMonate : Nat
  maxMonate : Nat
  tagessaetze : Nat
  deriving DecidableEq, Repr

/-- Der Freiheitsstrafenteil als `AllgemeinerTeil.Strafdrohung` (für § 17). -/
def Rahmen.alsStrafdrohung (r : Rahmen) : Strafdrohung := .freiheitsstrafeMonate r.minMonate r.maxMonate

/-- Ergebnis einer Tatbestandsprüfung mit Strafrahmen. -/
inductive Ergebnis where
  /-- Der Tatbestand ist erfüllt; der Strafrahmen. -/
  | erfuellt (r : Rahmen)
  /-- Der Tatbestand ist nicht erfüllt (das heißt nicht „straflos“). -/
  | nichtErfuellt
  /-- Der Tatbestand ist erfüllt, aber der Täter ist nicht zu bestrafen: § 91 Abs 3 (kein Vorwurf aus der Teilnahme); in
      `StGB.Schwangerschaftsabbruch` auch § 97 Abs 1 („nach § 96 nicht strafbar“) und § 98 Abs 2. -/
  | nichtZuBestrafen
  /-- Es steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Eine Wertung als Ergebnis: `ja` ergibt den Rahmen, `nein` „nicht erfüllt“, `offen` offen. -/
def ausWertung (w : Wertung) (r : Rahmen) : Ergebnis :=
  match w with
  | .ja => .erfuellt r
  | .nein => .nichtErfuellt
  | .offen => .offen

/-! ## § 82: Aussetzung -/

/-- Eingaben zu § 82. -/
structure Aussetzung where
  /-- Abs 1: der Täter bringt den anderen in eine hilflose Lage (aktives Tun, RS0092317). -/
  inHilfloseLageGebracht : Bool
  /-- Abs 1 und 2: er lässt ihn in der hilflosen Lage im Stich. -/
  imStichGelassen : Bool
  /-- Abs 2: der andere steht unter seiner Obhut, oder er ist ihm sonst beizustehen verpflichtet (§ 2), Wertung. -/
  obhutOderBeistandspflicht : Wertung
  /-- Das Leben des anderen wird dadurch konkret gefährdet (RS0092309, RS0092305: »nahe Möglichkeit des Eintrittes des
      Todes«), Wertung. -/
  konkreteLebensgefahr : Wertung
  /-- Abs 3: der Tod des Gefährdeten ist Folge der Tat (RS0092368). -/
  todAlsFolge : Bool
  /-- Vorsatz auf die konkrete Lebensgefährdung (RS0092300), Tatfrage. -/
  vorsatz : Option Bool
  deriving Repr

/-- § 82 Abs 1 und 2 als Wertung: Abs 1 (in hilflose Lage gebracht und im Stich gelassen) oder Abs 2 (Obhut oder
    Beistandspflicht und im Stich gelassen), jeweils mit konkreter Lebensgefahr und Vorsatz.
    @key p82/abs1, p82/abs2 -/
def aussetzungW (a : Aussetzung) : Wertung :=
  Wertung.und (ausFeststellung a.vorsatz)
    (Wertung.und (Wertung.und (Wertung.ofBool a.imStichGelassen) a.konkreteLebensgefahr)
      (Wertung.oder (Wertung.ofBool a.inHilfloseLageGebracht) a.obhutOderBeistandspflicht))

/-- § 82: Ergebnis mit Strafrahmen: sechs Monate bis fünf Jahre, mit Todesfolge (Abs 3) ein bis zehn Jahre.
    @key p82/abs3 -/
def aussetzung (a : Aussetzung) : Ergebnis :=
  ausWertung (aussetzungW a) (if a.todAlsFolge then ⟨12, 120, 0⟩ else ⟨6, 60, 0⟩)

/-- Musterfall: Der Täter setzt einen anderen bei Frost hilflos aus. -/
def musterAussetzung : Aussetzung :=
  { inHilfloseLageGebracht := true, imStichGelassen := true, obhutOderBeistandspflicht := .nein,
    konkreteLebensgefahr := .ja, todAlsFolge := false, vorsatz := some true }

/-- **Befund (Abs 1 und 2):** Wer in die hilflose Lage bringt, braucht keine Obhut; wer nur im Stich lässt, braucht sie,
    und ist sie offen, bleibt das Ergebnis offen. -/
theorem aussetzung_tun_oder_garant :
    aussetzung musterAussetzung = .erfuellt ⟨6, 60, 0⟩ ∧
    aussetzung { musterAussetzung with inHilfloseLageGebracht := false } = .nichtErfuellt ∧
    aussetzung { musterAussetzung with inHilfloseLageGebracht := false, obhutOderBeistandspflicht := .ja } = .erfuellt ⟨6, 60, 0⟩ ∧
    aussetzung { musterAussetzung with inHilfloseLageGebracht := false, obhutOderBeistandspflicht := .offen } = .offen := by
  decide

/-- **Befund (Abs 3):** Mit Todesfolge ein bis zehn Jahre. -/
theorem aussetzung_todesfolge : aussetzung { musterAussetzung with todAlsFolge := true } = .erfuellt ⟨12, 120, 0⟩ := by decide

/-- **Befund:** Ohne konkrete Lebensgefahr ist § 82 nicht erfüllt, gleich wie Obhut und Vorsatz stehen. -/
theorem aussetzung_braucht_lebensgefahr (a : Aussetzung) (h : a.konkreteLebensgefahr = .nein) :
    aussetzung a = .nichtErfuellt := by
  unfold aussetzung aussetzungW
  rw [h]
  cases ausFeststellung a.vorsatz <;> cases a.imStichGelassen <;>
    cases Wertung.oder (Wertung.ofBool a.inHilfloseLageGebracht) a.obhutOderBeistandspflicht <;> rfl

/-- **Befund:** Ist offen, ob das Leben konkret gefährdet wurde, bleibt § 82 offen. -/
theorem aussetzung_lebensgefahr_offen :
    aussetzung { musterAussetzung with konkreteLebensgefahr := .offen } = .offen := by decide

/-- **Befund (§ 17):** Die Aussetzung ist ein Verbrechen (Höchstmaß fünf Jahre). -/
theorem aussetzung_verbrechen : deliktsart true (Rahmen.alsStrafdrohung ⟨6, 60, 0⟩) = .verbrechen := by decide

/-! ## § 89: Gefährdung der körperlichen Sicherheit -/

/-- Schuldform nach § 89. -/
inductive Schuld where
  /-- vorsätzlich. -/
  | vorsatz
  /-- grob fahrlässig (§ 6 Abs 3). -/
  | grobFahrlaessig
  /-- fahrlässig unter den in § 81 Abs 2 umschriebenen Umständen. -/
  | fahrlaessigUnter81Abs2
  /-- nur leicht fahrlässig, ohne die Umstände des § 81 Abs 2. -/
  | leichtFahrlaessig
  /-- ohne Verschulden. -/
  | keine
  deriving DecidableEq, Repr

/-- § 89: Wer vorsätzlich, grob fahrlässig oder fahrlässig unter den in § 81 Abs 2 umschriebenen Umständen eine Gefahr für
    das Leben, die Gesundheit oder die körperliche Sicherheit eines anderen herbeiführt: Freiheitsstrafe bis zu drei
    Monaten oder Geldstrafe bis zu 180 Tagessätzen. `schuld`: Tatfrage (`none`: nicht festgestellt); `konkreteGefahr`:
    konkrete Gefahr für einen anderen (RS0092809), Wertung. Fehlt eines fest, ist § 89 nicht erfüllt, auch wenn das
    andere offen ist.
    @key p89/t1 -/
def gefaehrdung (schuld : Option Schuld) (konkreteGefahr : Wertung) : Ergebnis :=
  let schuldW : Wertung := match schuld with
    | none => .offen
    | some .vorsatz | some .grobFahrlaessig | some .fahrlaessigUnter81Abs2 => .ja
    | some .leichtFahrlaessig | some .keine => .nein
  ausWertung (Wertung.und schuldW konkreteGefahr) ⟨0, 3, 180⟩

/-- **Befund (§ 89):** Leichte Fahrlässigkeit ohne die Umstände des § 81 Abs 2 erfüllt § 89 nicht; grobe schon. -/
theorem gefaehrdung_leichte_fahrlaessigkeit_nicht :
    gefaehrdung (some .leichtFahrlaessig) .ja = .nichtErfuellt ∧
    gefaehrdung (some .grobFahrlaessig) .ja = .erfuellt ⟨0, 3, 180⟩ ∧
    gefaehrdung (some .fahrlaessigUnter81Abs2) .ja = .erfuellt ⟨0, 3, 180⟩ ∧
    gefaehrdung (some .vorsatz) .ja = .erfuellt ⟨0, 3, 180⟩ := by decide

/-- **Befund:** Ohne konkrete Gefahr nie erfüllt, auch wenn die Schuldform offen ist (feststehend schlägt offen). -/
theorem gefaehrdung_ohne_gefahr (s : Option Schuld) : gefaehrdung s .nein = .nichtErfuellt := by
  rcases s with _ | (_ | _ | _ | _ | _) <;> rfl

/-- **Befund:** Schuldform nicht festgestellt oder Gefahr offen ergibt offen; leichte Fahrlässigkeit schlägt die offene
    Gefahr. -/
theorem gefaehrdung_offen :
    gefaehrdung none .ja = .offen ∧ gefaehrdung (some .vorsatz) .offen = .offen ∧
    gefaehrdung (some .leichtFahrlaessig) .offen = .nichtErfuellt := by decide

/-- **Befund (§ 17):** § 89 ist auch vorsätzlich begangen ein Vergehen. -/
theorem gefaehrdung_vergehen : deliktsart true (Rahmen.alsStrafdrohung ⟨0, 3, 180⟩) = .vergehen := by decide

/-! ## § 90: Einwilligung des Verletzten -/

/-- Art des Eingriffs nach § 90. -/
inductive Eingriff where
  /-- Körperverletzung oder Gefährdung der körperlichen Sicherheit (Abs 1). -/
  | koerperverletzungOderGefaehrdung
  /-- Sterilisation (Abs 2). -/
  | sterilisation
  /-- Genitalverstümmelung im Sinn des § 85 Abs 1 Z 2a (Abs 3). -/
  | genitalverstuemmelung
  /-- Entnahme eines Organs im Sinn des § 3 Z 6 OTPG (Abs 4). -/
  | organentnahme
  deriving DecidableEq, Repr

/-- Ergebnis nach § 90. -/
inductive Rechtfertigung where
  /-- Nach § 90 nicht rechtswidrig. -/
  | nichtRechtswidrig
  /-- § 90 rechtfertigt nicht (über andere Rechtfertigungsgründe sagt das nichts). -/
  | keineRechtfertigung
  /-- Es steht nicht fest (Sittenwidrigkeit offen). -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Rechtfertigung := Verfeinerbar.flach Rechtfertigung.offen

/-- Sittenwidrigkeit als Ergebnis: nicht sittenwidrig rechtfertigt, sittenwidrig nicht, offen bleibt offen. -/
def nachSitten (sittenwidrig : Wertung) : Rechtfertigung :=
  match sittenwidrig with
  | .nein => .nichtRechtswidrig
  | .ja => .keineRechtfertigung
  | .offen => .offen

/-- § 90: Rechtfertigt die Einwilligung des Verletzten oder Gefährdeten? `einwilligung`: wirksame Einwilligung (Tatsache);
    `sittenwidrig`: verstößt die Verletzung oder Gefährdung als solche (Abs 1) oder der Eingriff aus anderen Gründen (Abs 2)
    gegen die guten Sitten (Wertung); `durchArzt`: Sterilisation durch einen Arzt; `alter`: vollendete Lebensjahre.
    @key p90/abs1, p90/abs2, p90/abs3, p90/abs4 -/
def einwilligung (e : Eingriff) (einwilligung : Bool) (sittenwidrig : Wertung) (durchArzt : Bool) (alter : Nat) :
    Rechtfertigung :=
  if !einwilligung then .keineRechtfertigung
  else match e with
    | .genitalverstuemmelung => .keineRechtfertigung
    | .organentnahme => if alter < 18 then .keineRechtfertigung else nachSitten sittenwidrig
    | .sterilisation => if durchArzt && 25 ≤ alter then .nichtRechtswidrig else nachSitten sittenwidrig
    | .koerperverletzungOderGefaehrdung => nachSitten sittenwidrig

/-- **Befund (Abs 2, Grenzfall 25):** Mit fünfundzwanzig vollendeten Jahren ist die ärztliche Sterilisation mit
    Einwilligung nicht rechtswidrig, auch wenn die Sittenwidrigkeit offen ist; mit vierundzwanzig kommt es darauf an. -/
theorem sterilisation_grenze_25 :
    einwilligung .sterilisation true .offen true 25 = .nichtRechtswidrig ∧
    einwilligung .sterilisation true .offen true 24 = .offen ∧
    einwilligung .sterilisation true .nein true 24 = .nichtRechtswidrig ∧
    einwilligung .sterilisation true .ja true 24 = .keineRechtfertigung := by decide

/-- **Befund (Abs 3):** In eine Genitalverstümmelung kann niemand wirksam einwilligen, gleich wie alt er ist und wie die
    Sitten stehen. -/
theorem genitalverstuemmelung_keine_einwilligung (b : Bool) (s : Wertung) (d : Bool) (a : Nat) :
    einwilligung .genitalverstuemmelung b s d a = .keineRechtfertigung := by
  cases b <;> rfl

/-- **Befund (Abs 4, Grenzfall 18):** Bei Siebzehnjährigen rechtfertigt die Einwilligung die Organentnahme nie, bei
    Achtzehnjährigen nach Abs 1. -/
theorem organentnahme_grenze_18 :
    einwilligung .organentnahme true .nein false 17 = .keineRechtfertigung ∧
    einwilligung .organentnahme true .nein false 18 = .nichtRechtswidrig := by decide

/-- **Befund:** Abs 4 deckt sich mit der Minderjährigkeit nach § 74 Abs 1 Z 3. -/
theorem organentnahme_minderjaehrig (s : Wertung) (d : Bool) (a : Nat) (h : minderjaehrig a = true) :
    einwilligung .organentnahme true s d a = .keineRechtfertigung := by
  simp [minderjaehrig] at h
  simp [einwilligung, h]

/-- **Befund:** Ohne Einwilligung keine Rechtfertigung nach § 90. -/
theorem ohne_einwilligung (e : Eingriff) (s : Wertung) (d : Bool) (a : Nat) :
    einwilligung e false s d a = .keineRechtfertigung := rfl

/-- Nicht-Leerheit (Abs 1): nicht sittenwidrige Verletzung gerechtfertigt, sittenwidrige nicht, offene offen. -/
theorem beispiel_einwilligung :
    einwilligung .koerperverletzungOderGefaehrdung true .nein false 30 = .nichtRechtswidrig ∧
    einwilligung .koerperverletzungOderGefaehrdung true .ja false 30 = .keineRechtfertigung ∧
    einwilligung .koerperverletzungOderGefaehrdung true .offen false 30 = .offen ∧
    einwilligung .sterilisation true .ja false 40 = .keineRechtfertigung := by decide

/-- **Satz (Monotonie):** Wer die Sittenwidrigkeit entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem einwilligung_monoton (e : Eingriff) (b d : Bool) (a : Nat) : Monoton (fun s => einwilligung e b s d a) := by
  intro s s' h
  show einwilligung e b s d a = .offen ∨ einwilligung e b s d a = einwilligung e b s' d a
  rcases h with rfl | rfl
  · cases b
    · exact Or.inr rfl
    · cases e
      · exact Or.inl rfl
      · by_cases hs : (d && decide (25 ≤ a)) = true <;> simp [einwilligung, hs, nachSitten]
      · exact Or.inr rfl
      · by_cases ha : a < 18 <;> simp [einwilligung, ha, nachSitten]
  · exact Or.inr rfl

/-! ## § 91: Raufhandel -/

/-- Art der Auseinandersetzung (RS0092769). -/
inductive Auseinandersetzung where
  /-- Schlägerei: Tätlichkeiten beider Seiten, mindestens drei Personen (RS0092952). -/
  | schlaegerei
  /-- Angriff mehrerer: mindestens zwei Angreifer auf einer Seite (RS0092826). -/
  | angriffMehrerer
  deriving DecidableEq, Repr

/-- Folge, die die Auseinandersetzung verursacht. -/
inductive Folge where
  | keine
  /-- Körperverletzung eines anderen. -/
  | koerperverletzung
  /-- schwere Körperverletzung (§ 84 Abs 1) eines anderen. -/
  | schwereKoerperverletzung
  /-- Tod eines anderen. -/
  | tod
  deriving DecidableEq, Repr

/-- Mindestzahl der Beteiligten nach der Rechtsprechung: Schlägerei drei (RS0092952), Angriff mehrerer zwei Angreifer
    (RS0092826). -/
def mindestzahl : Auseinandersetzung → Nat
  | .schlaegerei => 3
  | .angriffMehrerer => 2

/-- § 91 Abs 1 und 2: Strafrahmen nach der Folge; `none`, wenn die Folge für diese Art nicht genannt ist.
    @key p91/abs1, p91/abs2 -/
def rahmenAbs12 : Auseinandersetzung → Folge → Option Rahmen
  | .schlaegerei, .schwereKoerperverletzung => some ⟨0, 12, 720⟩
  | .schlaegerei, .tod => some ⟨0, 24, 0⟩
  | .schlaegerei, _ => none
  | .angriffMehrerer, .koerperverletzung => some ⟨0, 6, 360⟩
  | .angriffMehrerer, .schwereKoerperverletzung => some ⟨0, 12, 720⟩
  | .angriffMehrerer, .tod => some ⟨0, 24, 0⟩
  | .angriffMehrerer, .keine => none

/-- § 91 Abs 2a: in einem Sicherheitsbereich bei einer Sportgroßveranstaltung (§ 49a SPG) schon wegen der Teilnahme bis
    zu einem Jahr oder 720 Tagessätze.
    @key p91/abs2a -/
def rahmenAbs2a (sicherheitsbereich : Bool) : Option Rahmen :=
  if sicherheitsbereich then some ⟨0, 12, 720⟩ else none

/-- Der anzuwendende Rahmen; treffen Abs 2a und Abs 1 oder 2 zusammen, der mit dem höheren Höchstmaß (Annahme, siehe
    „Spannungen“). -/
def rahmenRaufhandel (art : Auseinandersetzung) (folge : Folge) (sicherheitsbereich : Bool) : Option Rahmen :=
  match rahmenAbs12 art folge, rahmenAbs2a sicherheitsbereich with
  | some r, some s => some (if s.maxMonate < r.maxMonate then r else s)
  | some r, none => some r
  | none, s => s

/-- § 91: Prüfung des Raufhandels. `beteiligte`: bei der Schlägerei die Zahl aller Beteiligten (mindestens drei,
    RS0092952), beim Angriff mehrerer die Zahl der Angreifer auf einer Seite (mindestens zwei, RS0092826); der Parameter
    zählt also je nach `art` etwas anderes. `taetlichTeilgenommen`: tätliche Teilnahme; `vorsatz`: Vorsatz auf die tätliche
    Teilnahme (RS0090679), Tatfrage; `vorwurf`: kann dem Täter aus der Teilnahme ein Vorwurf gemacht werden (Abs 3, Wertung).
    @key p91/abs3 -/
def raufhandel (art : Auseinandersetzung) (beteiligte : Nat) (taetlichTeilgenommen : Bool) (folge : Folge)
    (sicherheitsbereich : Bool) (vorsatz : Option Bool) (vorwurf : Wertung) : Ergebnis :=
  if !taetlichTeilgenommen || beteiligte < mindestzahl art then .nichtErfuellt
  else match rahmenRaufhandel art folge sicherheitsbereich with
    | none => .nichtErfuellt
    | some r =>
      match vorsatz with
      | none => .offen
      | some false => .nichtErfuellt
      | some true =>
        match vorwurf with
        | .ja => .erfuellt r
        | .nein => .nichtZuBestrafen
        | .offen => .offen

/-- **Befund (Abs 1):** Eine Schlägerei mit nur leichter Verletzung erfüllt § 91 nicht (außer bei einer
    Sportgroßveranstaltung); ein Angriff mehrerer mit leichter Verletzung erfüllt Abs 2. -/
theorem schlaegerei_leichte_verletzung_nicht :
    raufhandel .schlaegerei 3 true .koerperverletzung false (some true) .ja = .nichtErfuellt ∧
    raufhandel .angriffMehrerer 3 true .koerperverletzung false (some true) .ja = .erfuellt ⟨0, 6, 360⟩ ∧
    raufhandel .schlaegerei 3 true .koerperverletzung true (some true) .ja = .erfuellt ⟨0, 12, 720⟩ := by decide

/-- **Befund (Abs 2a):** Bei einer Sportgroßveranstaltung genügt die tätliche Teilnahme ohne jede Folge. -/
theorem sportveranstaltung_ohne_folge (a : Auseinandersetzung) :
    raufhandel a 3 true .keine true (some true) .ja = .erfuellt ⟨0, 12, 720⟩ := by
  cases a <;> decide

/-- **Befund (Annahme beim Zusammentreffen):** Tod bei einer Sportgroßveranstaltung: der Rahmen des Abs 1 oder 2 (zwei
    Jahre), nicht der des Abs 2a. -/
theorem raufhandel_hoeherer_rahmen (a : Auseinandersetzung) :
    raufhandel a 3 true .tod true (some true) .ja = .erfuellt ⟨0, 24, 0⟩ := by
  cases a <;> decide

/-- **Befund (Abs 3):** Wem aus der Teilnahme kein Vorwurf gemacht werden kann, der ist nicht zu bestrafen; ist das offen,
    bleibt das Ergebnis offen. -/
theorem abs3_kein_vorwurf :
    raufhandel .schlaegerei 3 true .tod false (some true) .nein = .nichtZuBestrafen ∧
    raufhandel .schlaegerei 3 true .tod false (some true) .offen = .offen := by decide

/-- **Befund:** Schwere Körperverletzung ergibt bei Schlägerei und Angriff mehrerer denselben Rahmen. -/
theorem schwere_kv_gleicher_rahmen : rahmenAbs12 .schlaegerei .schwereKoerperverletzung = rahmenAbs12 .angriffMehrerer .schwereKoerperverletzung := by
  decide

/-- **Befund:** Ohne tätliche Teilnahme nie erfüllt. -/
theorem ohne_teilnahme (a : Auseinandersetzung) (n : Nat) (f : Folge) (s : Bool) (v : Option Bool) (w : Wertung) :
    raufhandel a n false f s v w = .nichtErfuellt := rfl

/-- **Befund (Grenzfall Beteiligte, RS0092952, RS0092826):** Eine Schlägerei braucht drei Beteiligte, ein Angriff
    mehrerer zwei; mit einem weniger ist § 91 nicht erfüllt, auch nicht bei einer Sportgroßveranstaltung. Vorsatz nicht
    festgestellt: offen; Vorsatz fehlt: nicht erfüllt. -/
theorem beteiligte_mindestzahl :
    raufhandel .schlaegerei 2 true .tod false (some true) .ja = .nichtErfuellt ∧
    raufhandel .schlaegerei 3 true .tod false (some true) .ja = .erfuellt ⟨0, 24, 0⟩ ∧
    raufhandel .angriffMehrerer 1 true .tod false (some true) .ja = .nichtErfuellt ∧
    raufhandel .angriffMehrerer 2 true .tod false (some true) .ja = .erfuellt ⟨0, 24, 0⟩ ∧
    raufhandel .schlaegerei 2 true .keine true (some true) .ja = .nichtErfuellt ∧
    raufhandel .angriffMehrerer 3 true .tod false none .ja = .offen ∧
    raufhandel .angriffMehrerer 3 true .tod false (some false) .ja = .nichtErfuellt := by decide

/-! ## § 91a: Tätlicher Angriff auf bestimmte Bedienstete -/

/-- Wer nach § 91a geschützt ist. -/
inductive Person where
  /-- Z 1: mit der Kontrolle der Beförderungsbedingungen oder der Lenkung eines Beförderungsmittels einer dem öffentlichen
      Verkehr dienenden Anstalt betraut. -/
  | z1Verkehr
  /-- Z 2: in einem gesetzlich geregelten Gesundheitsberuf, für eine anerkannte Rettungsorganisation, in der Verwaltung
      eines solchen Berufs oder als Organ der Feuerwehr tätig. -/
  | z2GesundheitRettungFeuerwehr
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 91a: Wer eine Person nach Z 1 oder Z 2 während der Ausübung ihrer Tätigkeit tätlich angreift: Freiheitsstrafe bis zu
    sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen. `vorsatz`: Tatfrage.
    @key p91a/t1/satz1, p91a/z1, p91a/z2, p91a/s1 -/
def taetlicherAngriff (p : Person) (waehrendAusuebung taetlichAngegriffen : Bool) (vorsatz : Option Bool) : Ergebnis :=
  if p == .andere || !waehrendAusuebung || !taetlichAngegriffen then .nichtErfuellt
  else match vorsatz with
    | none => .offen
    | some false => .nichtErfuellt
    | some true => .erfuellt ⟨0, 6, 360⟩

/-- **Befund (nur „während“):** Der Angriff auf eine Zugbegleiterin nach Dienstende, wegen ihrer Tätigkeit, erfüllt § 91a
    nicht; während des Dienstes schon. -/
theorem angriff_nach_dienst_nicht :
    taetlicherAngriff .z1Verkehr false true (some true) = .nichtErfuellt ∧
    taetlicherAngriff .z1Verkehr true true (some true) = .erfuellt ⟨0, 6, 360⟩ ∧
    taetlicherAngriff .z2GesundheitRettungFeuerwehr true true (some true) = .erfuellt ⟨0, 6, 360⟩ := by decide

/-- **Befund:** Andere Personen schützt § 91a nicht. -/
theorem andere_nicht_geschuetzt (w t : Bool) (v : Option Bool) : taetlicherAngriff .andere w t v = .nichtErfuellt := rfl

/-- Nicht-Leerheit: Vorsatz nicht festgestellt oder fehlend. -/
theorem beispiel_angriff_vorsatz :
    taetlicherAngriff .z1Verkehr true true none = .offen ∧ taetlicherAngriff .z1Verkehr true true (some false) = .nichtErfuellt ∧
    taetlicherAngriff .z1Verkehr true false (some true) = .nichtErfuellt := by decide

end AustrianLawLean.StGB.Gefaehrdung
