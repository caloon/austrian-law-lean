import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Untreue und verwandte Vermögensdelikte (§§ 153, 153a, 153b, 153c, 153d, 153e StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 153 (`NOR40177265`), § 153a (`NOR40173659`), § 153b (`NOR40219964`), § 153c (`NOR40173661`), § 153d (`NOR40173662`), § 153e (`NOR40110124`).

Das Modul prüft die Untreue (§ 153), die Geschenkannahme durch Machthaber (§ 153a), den Förderungsmissbrauch (§ 153b), das
Vorenthalten von Dienstnehmerbeiträgen (§ 153c), das betrügerische Anmelden zur Sozialversicherung (§ 153d) und die organisierte
Schwarzarbeit (§ 153e). Die Ausgabe ist der Prüfausgang `Vermoegensrahmen.Ergebnis`: „Tatbestand nicht erfüllt“ ist nie
„straflos“, eine fehlende Wertung führt zu `offen`. Geld in Cent; die Wertgrenzen 5 000 und 300 000 Euro stammen aus
`StGB.Delikte` und sind streng („übersteigt“). Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt.

Zitate:
* **§ 153 StGB Abs 1:** „Wer seine Befugnis […] über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten, wissentlich missbraucht und dadurch den anderen am Vermögen schädigt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 153 StGB Abs 2:** „Seine Befugnis missbraucht, wer in unvertretbarer Weise gegen solche Regeln verstößt, die dem Vermögensschutz des wirtschaftlich Berechtigten dienen.“
* **§ 153 StGB Abs 3:** „Wer durch die Tat einen 5 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe bis zu drei Jahren, wer einen 300 000 Euro übersteigenden Schaden herbeiführt, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 153a StGB:** „Wer für die Ausübung der ihm durch Gesetz, behördlichen Auftrag oder Rechtsgeschäft eingeräumten Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten, einen nicht bloß geringfügigen Vermögensvorteil angenommen hat und pflichtwidrig nicht abführt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 153b StGB Abs 1:** „Wer eine ihm gewährte Förderung mißbräuchlich zu anderen Zwecken als zu jenen verwendet, zu denen sie gewährt wurde, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 153b StGB Abs 2:** „Nach Abs. 1 ist auch zu bestrafen, wer die Tat als leitender Angestellter (§ 74 Abs. 3) einer juristischen Person oder einer Personengemeinschaft ohne Rechtspersönlichkeit, der die Förderung gewährt wurde, oder zwar ohne Einverständnis mit demjenigen, dem die Förderung gewährt wurde, aber als dessen leitender Angestellter (§ 74 Abs. 3) begeht.“
* **§ 153b StGB Abs 3:** „Wer die Tat in bezug auf einen 5 000 Euro übersteigenden Betrag begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 153b StGB Abs 4:** „Wer die Tat in bezug auf einen 300 000 Euro übersteigenden Betrag begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 153b StGB Abs 5:** „Eine Förderung ist eine Zuwendung, die zur Verfolgung öffentlicher Interessen aus öffentlichen Haushalten gewährt wird und für die keine angemessene geldwerte Gegenleistung erbracht wird; ausgenommen sind Zuwendungen mit Sozialleistungscharakter und Zuschüsse nach § 12 des Finanz-Verfassungsgesetzes 1948. Öffentliche Haushalte sind die Haushalte der Gebietskörperschaften sowie anderer Personen des öffentlichen Rechts, mit Ausnahme der Kirchen und Religionsgesellschaften.“
* **§ 153c StGB Abs 1:** „Wer als Dienstgeber Beiträge eines Dienstnehmers zur Sozialversicherung dem berechtigten Versicherungsträger vorenthält, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 153c StGB Abs 2:** „Trifft die Pflicht zur Einzahlung der Beiträge eines Dienstnehmers zur Sozialversicherung eine juristische Person oder eine Personengemeinschaft ohne Rechtspersönlichkeit, so ist Abs. 1 auf alle natürlichen Personen anzuwenden, die dem zur Vertretung befugten Organ angehören. […] Dieses Organ ist berechtigt, die Verantwortung für die Einzahlung dieser Beiträge einzelnen oder mehreren Organmitgliedern aufzuerlegen; ist dies der Fall, findet Abs. 1 nur auf sie Anwendung.“
* **§ 153c StGB Abs 3:** „Der Täter ist nicht zu bestrafen, wenn er bis zum Schluss der Verhandlung […] die ausstehenden Beiträge zur Gänze einzahlt oder […] sich dem berechtigten Sozialversicherungsträger gegenüber vertraglich zur Nachentrichtung der ausstehenden Beiträge binnen einer bestimmten Zeit verpflichtet.“
* **§ 153c StGB Abs 4:** „Die Strafbarkeit lebt wieder auf, wenn der Täter seine nach Abs. 3 Z 2 eingegangene Verpflichtung nicht einhält.“
* **§ 153d StGB Abs 1:** „Wer die Anmeldung einer Person zur Sozialversicherung in dem Wissen, dass die in Folge der Anmeldung auflaufenden Sozialversicherungsbeiträge nicht vollständig geleistet werden sollen, vornimmt, vermittelt oder in Auftrag gibt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, wenn die in Folge der Anmeldung auflaufenden Sozialversicherungsbeiträge nicht vollständig geleistet werden.“
* **§ 153d StGB Abs 2:** „Ebenso ist zu bestrafen, wer die Meldung einer Person zur Bauarbeiter-Urlaubs- und Abfertigungskasse in dem Wissen, dass die in Folge der Meldung auflaufenden Zuschläge nach dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz nicht vollständig geleistet werden sollen, vornimmt, vermittelt oder in Auftrag gibt, wenn die in Folge der Meldung auflaufenden Zuschläge nicht vollständig geleistet werden.“
* **§ 153d StGB Abs 3:** „Wer die Tat nach Abs. 1 oder Abs. 2 gewerbsmäßig oder in Bezug auf eine größere Zahl von Personen begeht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 153e StGB Abs 1:** „Wer gewerbsmäßig […] Personen zur selbstständigen oder unselbstständigen Erwerbstätigkeit ohne die erforderliche Anmeldung zur Sozialversicherung oder ohne die erforderliche Gewerbeberechtigung anwirbt, vermittelt oder überlässt, […] eine größere Zahl illegal erwerbstätiger Personen (Z 1) beschäftigt oder mit der selbstständigen Durchführung von Arbeiten beauftragt oder […] in einer Verbindung einer größeren Zahl illegal erwerbstätiger Personen (Z 1) führend tätig ist, […] ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 153e StGB Abs 2:** „Nach Abs. 1 ist auch zu bestrafen, wer eine der dort genannten Handlungen als leitender Angestellter (§ 74 Abs. 3) einer juristischen Person oder einer Personengemeinschaft ohne Rechtspersönlichkeit begeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 153 (209 Treffer), § 153a (1), § 153b (2), § 153c (5), § 153d (11),
§ 153e (3). Bei § 153 und § 153d sind die übrigen Treffer nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Befugnis und Rechtshandlung (§ 153 Abs 1):** OGH RS0094545: »Untreue ist Mißbrauch rechtlich eingeräumter Verfügungsmacht; der Täter ist nach seiner Vertretungsmacht nach außen, nicht aber nach seinen Verpflichtungen im Innenverhältnis zu seinem Tun berechtigt.« OGH RS0094733: »Ein rein faktisches Handeln zum Nachteil des Machtgebers ohne rechtlichen Charakter kommt demnach als Tathandlung der Untreue nicht in Betracht.« und RS0094595: »Auszahlungsanordnungen vorzubereiten (die erst durch Unterschrift eines Dritten wirksam werden) ist keine in § 153 StGB umschriebene Befugnis.« Das sind Auslegungen der Merkmale `befugnis` und `rechtshandlung` (eigene Wertungen).
* **Unmittelbarkeit und Schaden:** OGH RS0130418: »Der von § 153 StGB verlangte Vermögensnachteil muss unmittelbar durch den Missbrauch der Vertretungsbefugnis entstehen und nicht etwa erst durch eine zusätzliche Handlung des Machtgebers oder eines Dritten.« (Wertung `schaden`), und RS0105921: »Das Eingehen einer bloßen Zahlungsverpflichtung bedeutet nicht schon den Eintritt eines Vermögensschadens«; RS0094836: »Ob ein effektiver Vermögensnachteil eingetreten ist, ist durch Vergleich der Vermögenslage vor und nach der missbräuchlichen Handlung im Wege der Gesamtsaldierung zu ermitteln.«
* **GmbH:** OGH RS0094723: »Bei einer Untreue zu Lasten einer GmbH ist nicht der Schaden der Gesellschafter maßgebend, sondern jener der Gesellschaft als eines eigenen Rechtssubjekts.« Der einzige Gesellschafter einer GmbH kommt nach demselben Rechtssatz nicht als Täter in Betracht (Einzelfall der Fremdheit des Vermögens; nicht eigens modelliert).
* **Bankangestellter, Konkurrenz:** OGH RS0094387: Kreditgewährung durch einen Bankangestellten erfüllt § 153, in echter Konkurrenz zum Betrug; nicht modelliert. OGH RS0095943: »Die Tathandlung der Untreue muss in einem Rechtsgeschäft oder in einer sonstigen Rechtshandlung bestehen.«
* **Zusammenrechnung und Vorsatz:** OGH RS0132778: »Wird eine Qualifikation durch die Zusammenrechnung von Schadensbeträgen aus mehreren Taten begründet (§ 29 StGB), genügt es zur rechtlichen Annahme der Qualifikation in subjektiver Hinsicht, dass der Vorsatz des Täters die (ziffernmäßig bestimmte Höhe der) einzelnen Schadensbeträge erfasst.« Die Zusammenrechnung ist nicht modelliert; das Modell rechnet je Tat.
* **Geschenkannahme (§ 153a):** OGH RS0094817: nur ein Rechtssatz; er grenzt die Annahme von Zuwendungen Dritter von der Untreue ab (Zuwendung ohne nachteiligen Einfluss auf den Machtgeber). Das Modell prüft § 153a für sich; die Abgrenzung zur Untreue ist nicht modelliert.
* **Förderungsmissbrauch (§ 153b):** OGH RS0116668: »Förderungsmissbrauch verlangt im Gegensatz zur Untreue keine Vermögensdisposition für einen anderen, sondern stellt allein auf ein zweckverfehlendes Verhalten des Förderungsempfängers ab.« OGH RS0131688: »§ 146 StGB wird nicht von § 153b StGB verdrängt.« (Konkurrenz).
* **Vorenthalten (§ 153c):** OGH RS0084575: »"Einbehalten" werden nicht schon die Dienstnehmeranteile der fälligen Löhne, sondern nur die Dienstnehmeranteile der tatsächlich ausbezahlten Löhne.« OGH RS0134502: »Der Strafaufhebungsgrund nach § 153c Abs 3 Z 1 StGB erfordert die Einzahlung der ausstehenden Beiträge zur Gänze. Zahlungen bloß in Höhe der in einem späteren Insolvenzverfahren festgesetzten Quote reichen hiezu nicht aus.« Das Modell lässt nur die Nachzahlung zur Gänze als Z 1 gelten (`Nachzahlung.ganz`). OGH RS0084661 (der faktische Geschäftsführer ist tauglicher Täter, Subjektqualität nach § 114 ASVG) und OGH RS0123255 (keine Scheinkonkurrenz zu § 156) betreffen Täterkreis und Konkurrenz. OGH RS0133671 (Zitierfehler im Schuldspruch) ist Verfahrensrecht und gestrichen.
* **Anmelden (§ 153d):** OGH RS0131527: »Dass die in der Folge der Anmeldung auflaufenden Sozialversicherungsbeiträge nicht vollständig geleistet werden, ist (seit BGBl I 2015/112) objektive Bedingung der Strafbarkeit des § 153d StGB« Das ist das Feld `bedingung`. OGH RS0133670: »Die in § 153d Abs 1 StGB genannten Tathandlungen stellen rechtlich gleichwertige Begehungsweisen dar.« OGH RS0131508: »§ 153d Abs 3 StGB normiert einen alternativen Mischtatbestand« (gewerbsmäßig oder größere Zahl von Personen). OGH RS0129628: unrechtsgeprägtes Sonderdelikt. Konkurrenz zum Betrug (RS0131254) und zur organisierten Schwarzarbeit (RS0131507: jeweils »echter Konkurrenz«) nicht modelliert. Die Entscheidungen der Oberlandesgerichte zu § 153d (RG0000181, RW0000750) und die Rechtssätze RS0131402 (Schadenersatz), RS0125317 (Vorenthalten unabhängig von vorhandenen Mitteln) sind für die Prüfung nicht erforderlich und gestrichen.
* **Schwarzarbeit (§ 153e):** OGH RS0127943: »Strafbarkeit nach § 153e Abs 1 Z 2 StGB setzt voraus, dass gleichzeitig eine größere Zahl illegal erwerbstätiger Personen beschäftigt oder beauftragt wird, worunter ein Richtwert von etwa zehn Personen zu verstehen ist.« Das Modell setzt bei mindestens zehn Personen `ja` und darunter `offen` (Richtwert, nicht Grenze); die Konkurrenz zum Betrug (RS0131506) ist nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 153 Abs 2 bestimmt, wann die Befugnis missbraucht wird („in unvertretbarer Weise gegen solche Regeln verstößt, die dem
  Vermögensschutz des wirtschaftlich Berechtigten dienen“); ob „wissentlich“ in Abs 1 auch diesen Verstoß umfasst, sagt der Text
  nicht. Das Modell verlangt sowohl den Verstoß nach Abs 2 als auch die Wissentlichkeit (`wissentlich`).
* § 153d Abs 1 stellt die Strafe unter die Bedingung, dass die Beiträge „nicht vollständig geleistet werden“; wann das feststeht,
  sagt der Text nicht (OGH RS0131527 nennt das Ende der Zahlungsfrist). Das Modell nimmt `bedingung` als Wertung.

## Befunde

* **Stufen der Untreue streng (`untreue_stufen`):** Genau 5 000 Euro Schaden bleiben bei sechs Monaten oder Geldstrafe, ein Cent
  mehr drohen bis zu drei Jahre; über 300 000 Euro ein bis zehn Jahre.
* **Förderungsmissbrauch hat andere Stufen als die Untreue (`foerderungsmissbrauch_stufen`):** Über 5 000 Euro bis zu zwei Jahre,
  über 300 000 Euro sechs Monate bis fünf Jahre (nicht ein bis zehn Jahre).
* **Nachzahlung zur Gänze hebt die Strafe auf (`vorenthalten_nachzahlung`):** Nur die vollständige Einzahlung, nicht eine Quote;
  eine vertragliche Verpflichtung hebt auf, bis sie gebrochen wird (Abs 4).
* **Zuweisung der Verantwortung (`verantwortlich_zuweisung`):** Weist das Organ die Verantwortung einzelnen Mitgliedern zu, trifft
  Abs 1 nur diese.
* **Objektive Bedingung der Strafbarkeit (`anmelden_bedingung`):** Ohne den Ausfall der Beiträge ist § 153d nicht erfüllt, auch
  bei Wissen; ist die Bedingung offen, ist der Ausgang offen.
* **Richtwert zehn (`richtwert_zehn`):** Neun Personen sind nicht „nein“, sondern offen.

**Annahmen:**
* Die Befugnis, der Missbrauch, der Schaden und die Gewerbsmäßigkeit (§ 70) sind Eingaben des Aufrufers.
* Die Förderung nach § 153b Abs 5 wird über `Zuwendung` und `istFoerderung` bestimmt; das öffentliche Interesse ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert p153e/abs2: erweitert nur die Zurechnung auf den leitenden Angestellten (§ 74 Abs 3); Abs 1 trifft jedermann („Wer“), das Modell hat keinen Täterkreis.
* Zusammenrechnung (§ 29), Verjährung (§ 57), Konkurrenzen und Beteiligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 153a, 153b, 153c, 153d, 153e StGB, OGH RS0094545, RS0094733, RS0094595, RS0130418, RS0105921, RS0094836, RS0094723, RS0094387 | `untreue_stufen`, `untreue_wissentlich`, `geschenkannahme_pruefung`, `foerderungsmissbrauch_stufen`

namespace AustrianLawLean.StGB.Untreue

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus ausMitAufhebung uebersteigt)

/-! ## § 153: Untreue -/

/-- Sachverhalt der Untreue. -/
structure UntreueTat where
  /-- Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten (OGH RS0094545, RS0094595). -/
  befugnis : Wertung
  /-- Die Tathandlung ist ein Rechtsgeschäft oder eine sonstige Rechtshandlung (OGH RS0094733). -/
  rechtshandlung : Wertung
  /-- Abs 2: Verstoß gegen Regeln, die dem Vermögensschutz des wirtschaftlich Berechtigten dienen. -/
  verstossSchutzregel : Wertung
  /-- Abs 2: Der Verstoß ist unvertretbar. -/
  unvertretbar : Wertung
  /-- Wissentlicher Missbrauch (§ 5 Abs 3). -/
  wissentlich : Wertung
  /-- Der andere ist am Vermögen geschädigt, unmittelbar durch den Missbrauch (OGH RS0130418). -/
  schaden : Wertung
  /-- Schaden in Cent (für die Stufen des Abs 3). -/
  schadenCent : Nat

/-- § 153 Abs 2: Die Befugnis missbraucht, wer in unvertretbarer Weise gegen Regeln verstößt, die dem Vermögensschutz des
    wirtschaftlich Berechtigten dienen.
    @key p153/abs2 -/
def missbrauch (t : UntreueTat) : Wertung := Wertung.und t.verstossSchutzregel t.unvertretbar

/-- § 153 Abs 1: Tatbestand.
    @key p153/abs1 -/
def tatbestand153 (t : UntreueTat) : Wertung :=
  Wertung.und t.befugnis (Wertung.und t.rechtshandlung (Wertung.und (missbrauch t) (Wertung.und t.wissentlich t.schaden)))

/-- § 153 Abs 1 und 3: bis sechs Monate oder 360 Tagessätze; Schaden über 5 000 Euro bis drei Jahre; über 300 000 Euro ein bis zehn
    Jahre.
    @key p153/abs3 -/
def rahmen153 (t : UntreueTat) : Rahmen :=
  if uebersteigt t.schadenCent Delikte.wertgrenzeGrossCent then Rahmen.vonBis 12 120
  else if uebersteigt t.schadenCent Delikte.wertgrenzeKleinCent then Rahmen.bis' 36
  else Rahmen.bisOderGeld 6 360

/-- § 153: Prüfausgang. -/
def untreue (t : UntreueTat) : Ergebnis := aus (tatbestand153 t) (rahmen153 t)

/-- Beispiel: Ein Prokurist schließt wissentlich ein unvertretbares Geschäft zum Nachteil der Gesellschaft. -/
def beispielUntreue : UntreueTat :=
  { befugnis := .ja, rechtshandlung := .ja, verstossSchutzregel := .ja, unvertretbar := .ja, wissentlich := .ja, schaden := .ja,
    schadenCent := 100000 }

/-- **Satz (Stufen, streng):** 5 000 Euro: sechs Monate oder Geldstrafe; ein Cent mehr: bis drei Jahre; 300 000 Euro: bis drei
    Jahre; ein Cent mehr: ein bis zehn Jahre. -/
theorem untreue_stufen :
    untreue beispielUntreue = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    untreue { beispielUntreue with schadenCent := Delikte.wertgrenzeKleinCent } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    untreue { beispielUntreue with schadenCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 36) ∧
    untreue { beispielUntreue with schadenCent := Delikte.wertgrenzeGrossCent } = .strafbar (Rahmen.bis' 36) ∧
    untreue { beispielUntreue with schadenCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (feststehend schlägt offen):** Ohne wissentlichen Missbrauch ist der Tatbestand nicht erfüllt, auch wenn andere Merkmale
    offen sind; fehlt nur ein feststehendes Merkmal nicht, ist der Ausgang offen. -/
theorem untreue_wissentlich :
    untreue { beispielUntreue with wissentlich := .nein, schaden := .offen } = .nichtErfuellt ∧
    untreue { beispielUntreue with wissentlich := .offen } = .offen ∧
    untreue { beispielUntreue with unvertretbar := .nein } = .nichtErfuellt ∧
    untreue { beispielUntreue with befugnis := .nein } = .nichtErfuellt := by decide

/-! ## § 153a: Geschenkannahme durch Machthaber -/

/-- Sachverhalt des § 153a. -/
structure Geschenkannahme where
  /-- Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten (Gesetz, behördlicher Auftrag oder
      Rechtsgeschäft). -/
  befugnis : Wertung
  /-- Für die Ausübung der Befugnis wurde ein Vermögensvorteil angenommen. -/
  vorteilAngenommen : Bool
  /-- Der Vermögensvorteil ist nicht bloß geringfügig. -/
  nichtBlossGeringfuegig : Wertung
  /-- Der Vorteil wird pflichtwidrig nicht abgeführt. -/
  nichtAbgefuehrt : Wertung

/-- § 153a: bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen.
    @key p153a/t1 -/
def geschenkannahme (t : Geschenkannahme) : Ergebnis :=
  aus (Wertung.und t.befugnis (Wertung.und (Wertung.ofBool t.vorteilAngenommen) (Wertung.und t.nichtBlossGeringfuegig t.nichtAbgefuehrt)))
    (Rahmen.bisOderGeld 12 720)

/-- **Satz:** Ein bloß geringfügiger Vorteil erfüllt § 153a nicht; ohne Annahme auch nicht; ein offenes Merkmal lässt den Ausgang offen. -/
theorem geschenkannahme_pruefung :
    geschenkannahme ⟨.ja, true, .ja, .ja⟩ = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    geschenkannahme ⟨.ja, true, .nein, .ja⟩ = .nichtErfuellt ∧
    geschenkannahme ⟨.ja, false, .ja, .ja⟩ = .nichtErfuellt ∧
    geschenkannahme ⟨.ja, true, .ja, .offen⟩ = .offen := by decide

/-! ## § 153b: Förderungsmissbrauch -/

/-- Wer führt den Haushalt (§ 153b Abs 5 Satz 2)? -/
inductive Haushalt where
  | gebietskoerperschaft
  | andereOeffentlichRechtlichePerson
  | kircheOderReligionsgesellschaft
  | privat
  deriving DecidableEq, Repr

/-- § 153b Abs 5 Satz 2: Öffentliche Haushalte sind die Haushalte der Gebietskörperschaften sowie anderer Personen des öffentlichen
    Rechts, mit Ausnahme der Kirchen und Religionsgesellschaften.
    @key p153b/abs5 -/
def Haushalt.istOeffentlich : Haushalt → Bool
  | .gebietskoerperschaft => true
  | .andereOeffentlichRechtlichePerson => true
  | _ => false

/-- Eine Zuwendung (§ 153b Abs 5 Satz 1). -/
structure Zuwendung where
  haushalt : Haushalt
  /-- Zur Verfolgung öffentlicher Interessen gewährt. -/
  oeffentlichesInteresse : Wertung
  /-- Es wird eine angemessene geldwerte Gegenleistung erbracht. -/
  angemesseneGegenleistung : Bool
  /-- Zuwendung mit Sozialleistungscharakter (ausgenommen). -/
  sozialleistungscharakter : Bool
  /-- Zuschuss nach § 12 des Finanz-Verfassungsgesetzes 1948 (ausgenommen). -/
  zuschussFVG12 : Bool

/-- § 153b Abs 5: Eine Förderung ist eine Zuwendung aus öffentlichen Haushalten zur Verfolgung öffentlicher Interessen ohne
    angemessene geldwerte Gegenleistung; ausgenommen sind Zuwendungen mit Sozialleistungscharakter und Zuschüsse nach § 12 F-VG.
    @key p153b/abs5 -/
def istFoerderung (z : Zuwendung) : Wertung :=
  if z.haushalt.istOeffentlich && !z.angemesseneGegenleistung && !z.sozialleistungscharakter && !z.zuschussFVG12 then
    z.oeffentlichesInteresse
  else .nein

/-- Stellung des Täters zur Förderung (Abs 1 und 2). -/
inductive Stellung where
  /-- Dem die Förderung gewährt wurde (Abs 1). -/
  | empfaenger
  /-- Leitender Angestellter (§ 74 Abs 3) der juristischen Person oder Personengemeinschaft, der die Förderung gewährt wurde. -/
  | leitenderAngestellter
  /-- Leitender Angestellter ohne Einverständnis mit dem Empfänger. -/
  | leitenderAngestellterOhneEinverstaendnis
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Gehört die Stellung zum Täterkreis des § 153b?
    @key p153b/abs2 -/
def Stellung.imTaeterkreis : Stellung → Bool
  | .andere => false
  | _ => true

/-- Sachverhalt des Förderungsmissbrauchs. -/
structure Foerderungsmissbrauch where
  zuwendung : Zuwendung
  stellung : Stellung
  /-- Missbräuchliche Verwendung zu anderen Zwecken als jenen, zu denen die Förderung gewährt wurde. -/
  zweckfremd : Wertung
  /-- Betrag in Cent, auf den sich die Tat bezieht. -/
  betragCent : Nat

/-- § 153b Abs 1, 3 und 4: bis sechs Monate oder 360 Tagessätze; über 5 000 Euro bis zu zwei Jahren; über 300 000 Euro sechs Monate
    bis fünf Jahre.
    @key p153b/abs1 p153b/abs3 p153b/abs4 -/
def rahmen153b (t : Foerderungsmissbrauch) : Rahmen :=
  if uebersteigt t.betragCent Delikte.wertgrenzeGrossCent then Rahmen.vonBis 6 60
  else if uebersteigt t.betragCent Delikte.wertgrenzeKleinCent then Rahmen.bis' 24
  else Rahmen.bisOderGeld 6 360

/-- § 153b: Prüfausgang. -/
def foerderungsmissbrauch (t : Foerderungsmissbrauch) : Ergebnis :=
  aus (Wertung.und (istFoerderung t.zuwendung) (Wertung.und (Wertung.ofBool t.stellung.imTaeterkreis) t.zweckfremd)) (rahmen153b t)

/-- Beispiel: Ein Verein verwendet eine Landesförderung zweckfremd. -/
def beispielFoerderung : Foerderungsmissbrauch :=
  { zuwendung := ⟨.gebietskoerperschaft, .ja, false, false, false⟩, stellung := .empfaenger, zweckfremd := .ja, betragCent := 100000 }

/-- **Satz (Stufen und Ausnahmen):** Die Stufen über 5 000 und 300 000 Euro sind streng; keine Förderung sind Sozialleistungen,
    Zuwendungen kirchlicher Haushalte und Zuwendungen mit angemessener Gegenleistung. -/
theorem foerderungsmissbrauch_stufen :
    foerderungsmissbrauch beispielFoerderung = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    foerderungsmissbrauch { beispielFoerderung with betragCent := Delikte.wertgrenzeKleinCent } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    foerderungsmissbrauch { beispielFoerderung with betragCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 24) ∧
    foerderungsmissbrauch { beispielFoerderung with betragCent := Delikte.wertgrenzeGrossCent } = .strafbar (Rahmen.bis' 24) ∧
    foerderungsmissbrauch { beispielFoerderung with betragCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 6 60) ∧
    foerderungsmissbrauch { beispielFoerderung with zuwendung := ⟨.gebietskoerperschaft, .ja, false, true, false⟩ } = .nichtErfuellt ∧
    foerderungsmissbrauch { beispielFoerderung with zuwendung := ⟨.kircheOderReligionsgesellschaft, .ja, false, false, false⟩ } =
      .nichtErfuellt ∧
    foerderungsmissbrauch { beispielFoerderung with zuwendung := ⟨.gebietskoerperschaft, .ja, true, false, false⟩ } = .nichtErfuellt ∧
    foerderungsmissbrauch { beispielFoerderung with zuwendung := ⟨.gebietskoerperschaft, .ja, false, false, true⟩ } = .nichtErfuellt ∧
    foerderungsmissbrauch { beispielFoerderung with zuwendung := ⟨.gebietskoerperschaft, .offen, false, false, false⟩ } = .offen ∧
    foerderungsmissbrauch { beispielFoerderung with stellung := .leitenderAngestellter } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    foerderungsmissbrauch { beispielFoerderung with stellung := .andere } = .nichtErfuellt := by decide

/-! ## § 153c: Vorenthalten von Dienstnehmerbeiträgen -/

/-- Nachzahlung nach Abs 3 und 4. -/
inductive Nachzahlung where
  /-- Keine Nachzahlung und keine Verpflichtung. -/
  | keine
  /-- Abs 3 Z 1: die ausstehenden Beiträge zur Gänze eingezahlt (nicht bloß eine Quote, OGH RS0134502). -/
  | ganz
  /-- Abs 3 Z 2: vertraglich zur Nachentrichtung binnen bestimmter Zeit verpflichtet; `eingehalten` sagt, ob die Verpflichtung
      eingehalten wird (Abs 4). -/
  | verpflichtet (eingehalten : Bool)
  deriving DecidableEq, Repr

/-- Sachverhalt des § 153c. -/
structure Vorenthalten where
  /-- Beiträge eines Dienstnehmers zur Sozialversicherung vorenthalten (OGH RS0084575). -/
  vorenthalten : Wertung
  /-- Die Pflicht zur Einzahlung trifft eine juristische Person oder Personengemeinschaft ohne Rechtspersönlichkeit. -/
  verbandPflichtig : Bool
  /-- Der Täter gehört dem zur Vertretung befugten Organ an. -/
  organMitglied : Bool
  /-- Das Organ hat die Verantwortung einzelnen Mitgliedern auferlegt. -/
  verantwortungZugewiesen : Bool
  /-- Dem Täter ist die Verantwortung auferlegt. -/
  istZugewiesen : Bool
  /-- Dienstgeber (ist der Täter selbst Pflichtiger, wenn kein Verband pflichtig ist). -/
  istDienstgeber : Bool
  nachzahlung : Nachzahlung
  /-- Die Nachzahlung oder Verpflichtung erfolgte bis zum Schluss der Verhandlung. -/
  rechtzeitig : Bool

/-- § 153c Abs 1 und 2: Wen trifft die Strafdrohung? Den Dienstgeber; ist ein Verband pflichtig, alle natürlichen Personen im
    Vertretungsorgan, bei Zuweisung der Verantwortung nur die dazu bestimmten Mitglieder.
    @key p153c/abs2/satz1 p153c/abs2/satz2 -/
def verantwortlich (t : Vorenthalten) : Bool :=
  if t.verbandPflichtig then t.organMitglied && (!t.verantwortungZugewiesen || t.istZugewiesen) else t.istDienstgeber

/-- § 153c Abs 3 und 4: Strafaufhebung durch Nachzahlung (bis zum Schluss der Verhandlung); sie lebt bei Nichteinhaltung der
    Verpflichtung wieder auf.
    @key p153c/abs3/satz1 p153c/abs3/z1 p153c/abs3/z2 p153c/abs4 -/
def aufhebung153c (t : Vorenthalten) : Wertung :=
  if !t.rechtzeitig then .nein
  else match t.nachzahlung with
    | .keine => .nein
    | .ganz => .ja
    | .verpflichtet eingehalten => Wertung.ofBool eingehalten

/-- § 153c Abs 1: bis ein Jahr oder 720 Tagessätze; Prüfausgang mit Strafaufhebung.
    @key p153c/abs1 -/
def vorenthalten (t : Vorenthalten) : Ergebnis :=
  ausMitAufhebung (Wertung.und (Wertung.ofBool (verantwortlich t)) t.vorenthalten) (aufhebung153c t) (Rahmen.bisOderGeld 12 720)

/-- Beispiel: Der Geschäftsführer einer GmbH behält Dienstnehmerbeiträge ein und führt sie nicht ab. -/
def beispielVorenthalten : Vorenthalten :=
  { vorenthalten := .ja, verbandPflichtig := true, organMitglied := true, verantwortungZugewiesen := false, istZugewiesen := false,
    istDienstgeber := false, nachzahlung := .keine, rechtzeitig := true }

/-- **Satz (Nachzahlung, Abs 3 und 4):** Nur die Nachzahlung zur Gänze oder die eingehaltene Verpflichtung, jeweils bis zum
    Schluss der Verhandlung, hebt die Strafe auf; eine gebrochene Verpflichtung lässt sie wieder aufleben. -/
theorem vorenthalten_nachzahlung :
    vorenthalten beispielVorenthalten = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    vorenthalten { beispielVorenthalten with nachzahlung := .ganz } = .strafaufgehoben (Rahmen.bisOderGeld 12 720) ∧
    vorenthalten { beispielVorenthalten with nachzahlung := .ganz, rechtzeitig := false } = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    vorenthalten { beispielVorenthalten with nachzahlung := .verpflichtet true } = .strafaufgehoben (Rahmen.bisOderGeld 12 720) ∧
    vorenthalten { beispielVorenthalten with nachzahlung := .verpflichtet false } = .strafbar (Rahmen.bisOderGeld 12 720) := by decide

/-- **Satz (Zuweisung der Verantwortung, Abs 2):** Weist das Organ die Verantwortung einzelnen Mitgliedern zu, trifft Abs 1 nur
    diese; ohne Verband trifft er den Dienstgeber. -/
theorem verantwortlich_zuweisung :
    verantwortlich beispielVorenthalten = true ∧
    verantwortlich { beispielVorenthalten with verantwortungZugewiesen := true } = false ∧
    verantwortlich { beispielVorenthalten with verantwortungZugewiesen := true, istZugewiesen := true } = true ∧
    verantwortlich { beispielVorenthalten with organMitglied := false } = false ∧
    verantwortlich { beispielVorenthalten with verbandPflichtig := false, organMitglied := false, istDienstgeber := true } = true ∧
    vorenthalten { beispielVorenthalten with organMitglied := false } = .nichtErfuellt := by decide

/-! ## § 153d: Betrügerisches Anmelden zur Sozialversicherung -/

/-- Sachverhalt des § 153d (Abs 1 für die Sozialversicherung, Abs 2 ebenso für die Bauarbeiter-Urlaubs- und Abfertigungskasse;
    beide werden gleich geprüft). -/
structure Anmelden where
  /-- Anmeldung oder Meldung vorgenommen, vermittelt oder in Auftrag gegeben (rechtlich gleichwertig, OGH RS0133670). -/
  handlung : Bool
  /-- Im Wissen, dass die auflaufenden Beiträge (Zuschläge) nicht vollständig geleistet werden sollen. -/
  wissen : Wertung
  /-- Objektive Bedingung der Strafbarkeit: die Beiträge werden nicht vollständig geleistet (OGH RS0131527). -/
  bedingung : Wertung
  /-- Abs 3: gewerbsmäßig. -/
  gewerbsmaessig : Wertung
  /-- Abs 3: in Bezug auf eine größere Zahl von Personen. -/
  groessereZahl : Wertung

/-- § 153d Abs 3: gewerbsmäßig oder bei einer größeren Zahl von Personen (alternativer Mischtatbestand, OGH RS0131508).
    @key p153d/abs3 -/
def qualifiziert153d (t : Anmelden) : Wertung := Wertung.oder t.gewerbsmaessig t.groessereZahl

/-- § 153d Abs 1 und 2: bis drei Jahre; Abs 3 sechs Monate bis fünf Jahre.
    @key p153d/abs1 p153d/abs2 -/
def anmelden (t : Anmelden) : Ergebnis :=
  match Wertung.und (Wertung.ofBool t.handlung) (Wertung.und t.wissen t.bedingung) with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match qualifiziert153d t with
    | .ja => .strafbar (Rahmen.vonBis 6 60)
    | .nein => .strafbar (Rahmen.bis' 36)
    | .offen => .offen

/-- **Satz (objektive Bedingung):** Ohne den Ausfall der Beiträge ist § 153d nicht erfüllt, auch bei Wissen; ist die Bedingung offen,
    bleibt der Ausgang offen; die Qualifikation hebt den Rahmen. -/
theorem anmelden_bedingung :
    anmelden ⟨true, .ja, .ja, .nein, .nein⟩ = .strafbar (Rahmen.bis' 36) ∧
    anmelden ⟨true, .ja, .nein, .nein, .nein⟩ = .nichtErfuellt ∧
    anmelden ⟨true, .ja, .offen, .nein, .nein⟩ = .offen ∧
    anmelden ⟨true, .ja, .ja, .ja, .nein⟩ = .strafbar (Rahmen.vonBis 6 60) ∧
    anmelden ⟨true, .ja, .ja, .nein, .ja⟩ = .strafbar (Rahmen.vonBis 6 60) ∧
    anmelden ⟨true, .ja, .ja, .nein, .offen⟩ = .offen ∧
    anmelden ⟨false, .ja, .ja, .nein, .nein⟩ = .nichtErfuellt := by decide

/-! ## § 153e: Organisierte Schwarzarbeit -/

/-- Handlung nach § 153e Abs 1. -/
inductive Handlung153e where
  /-- Z 1: Personen ohne die erforderliche Anmeldung oder Gewerbeberechtigung anwerben, vermitteln oder überlassen. -/
  | anwerbenVermitteln
  /-- Z 2: eine größere Zahl illegal erwerbstätiger Personen beschäftigen oder beauftragen (gleichzeitig; Zahl der Personen). -/
  | beschaeftigen (personen : Nat)
  /-- Z 3: in einer Verbindung einer größeren Zahl illegal Erwerbstätiger führend tätig. -/
  | fuehrend
  /-- Keine dieser Handlungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Z 2: Richtwert von etwa zehn Personen (OGH RS0127943): ab zehn `ja`, darunter `offen`. -/
def groessereZahl153e (n : Nat) : Wertung := if 10 ≤ n then .ja else .offen

/-- § 153e Abs 1: Tatbestand. Z 3 nimmt das Modell als erfüllt, wenn die Verbindung einer größeren Zahl Illegaler feststeht
    (Wertung `verbindungGroessereZahl`).
    @key p153e/abs1/satz1 p153e/abs1/z1 p153e/abs1/z2 p153e/abs1/z3 -/
def tatbestand153e (h : Handlung153e) (gewerbsmaessig verbindungGroessereZahl : Wertung) : Wertung :=
  Wertung.und gewerbsmaessig
    (match h with
     | .anwerbenVermitteln => .ja
     | .beschaeftigen n => groessereZahl153e n
     | .fuehrend => verbindungGroessereZahl
     | .keine => .nein)

/-- § 153e Abs 1: bis zu zwei Jahren.
    @key p153e/abs1/s1 -/
def rahmen153e : Rahmen := Rahmen.bis' 24

/-- § 153e: Prüfausgang. -/
def schwarzarbeit (h : Handlung153e) (gewerbsmaessig verbindungGroessereZahl : Wertung) : Ergebnis :=
  aus (tatbestand153e h gewerbsmaessig verbindungGroessereZahl) rahmen153e

/-- **Satz (Richtwert zehn):** Zehn Personen genügen, neun sind nicht „nein“, sondern offen; ohne Gewerbsmäßigkeit ist § 153e nicht
    erfüllt. -/
theorem richtwert_zehn :
    schwarzarbeit (.beschaeftigen 10) .ja .nein = .strafbar rahmen153e ∧
    schwarzarbeit (.beschaeftigen 9) .ja .nein = .offen ∧
    schwarzarbeit (.beschaeftigen 10) .nein .nein = .nichtErfuellt ∧
    schwarzarbeit .anwerbenVermitteln .ja .nein = .strafbar rahmen153e ∧
    schwarzarbeit .fuehrend .ja .ja = .strafbar rahmen153e ∧
    schwarzarbeit .fuehrend .ja .offen = .offen ∧
    schwarzarbeit .keine .ja .ja = .nichtErfuellt := by decide

/-- **Satz (Strafdrohung des § 153e):** Bis zu zwei Jahren, ohne Geldstrafe. -/
theorem rahmen153e_wert : rahmen153e = Rahmen.bis' 24 ∧ rahmen153e = ⟨0, .monate 24, none⟩ := by decide

/-- **Satz (jedes Merkmal des § 153 nötig):** Ohne Missbrauch (Verstoß gegen Schutzregeln, unvertretbar) und ohne Schaden ist der
    Tatbestand nicht erfüllt, auch wenn die übrigen Merkmale feststehen. -/
theorem untreue_missbrauch_und_schaden :
    untreue { beispielUntreue with verstossSchutzregel := .nein } = .nichtErfuellt ∧
    untreue { beispielUntreue with unvertretbar := .nein } = .nichtErfuellt ∧
    untreue { beispielUntreue with schaden := .nein } = .nichtErfuellt ∧
    untreue { beispielUntreue with schaden := .offen } = .offen := by decide

/-- **Satz (öffentliche Haushalte, § 153b Abs 5 Satz 2):** Gebietskörperschaften und andere Personen des öffentlichen Rechts sind
    öffentlich, Kirchen und Religionsgesellschaften und Private nicht. -/
theorem haushalt_oeffentlich :
    Haushalt.gebietskoerperschaft.istOeffentlich = true ∧ Haushalt.andereOeffentlichRechtlichePerson.istOeffentlich = true ∧
    Haushalt.kircheOderReligionsgesellschaft.istOeffentlich = false ∧ Haushalt.privat.istOeffentlich = false := by decide

end AustrianLawLean.StGB.Untreue
