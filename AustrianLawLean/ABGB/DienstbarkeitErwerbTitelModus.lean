import AustrianLawLean.ABGB.Dienstbarkeiten
import AustrianLawLean.ABGB.DienstbarkeitArtenEinteilung
import AustrianLawLean.ABGB.ErsitzungGrundsatz
import AustrianLawLean.ABGB.ErsitzungVoraussetzungen
import AustrianLawLean.ABGB.ErsitzungWirkung
import AustrianLawLean.ABGB.ErsitzungZeit
import AustrianLawLean.ABGB.ErsitzungDreissigJahre
import AustrianLawLean.Grundlagen.Wertung



/-!
# Dienstbarkeiten: Titel, Erwerbungsart und mehrere Dienstbarkeiten an einem Grundstück (§§ 480, 481, 486 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 480 (`NOR12018208`, „Erwerbung des Rechtes der Dienstbarkeit. Titel zur Erwerbung“), § 481 (`NOR12018209`, „Erwerbungsart“), § 486 (`NOR12018214`). Die Ersitzung (Verjährung als Titel) steht in `ABGB.ErsitzungGrundsatz`, `ABGB.ErsitzungVoraussetzungen`, `ABGB.ErsitzungWirkung`, `ABGB.ErsitzungZeit` und `ABGB.ErsitzungDreissigJahre`; der Begriff der Dienstbarkeit, ihr Regelinhalt und die Klagen in `ABGB.Dienstbarkeiten`; die Einteilung in `ABGB.DienstbarkeitArtenEinteilung`. Die Übergabearten der §§ 426 bis 428 und die Bestimmungen der §§ 434 und 435, auf die § 481 verweist, gehören zu einem anderen Paket und werden hier nur im Text genannt.

Zitate:
* **§ 480 ABGB:** „Der Titel zu einer Servitut ist auf einem Vertrage; auf einer letzten Willenserklärung; auf einem bey der Theilung gemeinschaftlicher Grundstücke erfolgten Rechtsspruche; oder endlich, auf Verjährung gegründet.“
* **§ 481 ABGB:** „(1) Das dingliche Recht der Dienstbarkeit kann an Gegenständen, die in den öffentlichen Büchern eingetragen sind, nur durch die Eintragung in diese erworben werden. (2) An bücherlich nicht eingetragenen Liegenschaften (§ 434) oder an Bauwerken (§ 435) wird das dingliche Recht durch die gerichtliche Hinterlegung einer über die Einräumung der Dienstbarkeit errichteten beglaubigten Urkunde; auf andere Sachen aber durch die oben (§§ 426 bis 428) angegebenen Arten der Übergabe erworben.“
* **§ 486 ABGB:** „Ein Grundstück kann mehrern Personen zugleich dienstbar seyn, wenn anders die ältern Rechte eines Dritten nicht darunter leiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 480 (86 Treffer) und § 481 (71 Treffer): je die ersten zehn gelesen. § 486 (5 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§§ 480, 481, OGH RS0131628** (`ECLI:AT:OGH0002:2017:RS0131628`, zuletzt 2026): »Bei Übereignung einer von zwei Liegenschaften desselben Eigentümers (Aufhebung der Eigentümeridentität), von denen eine offenkundig der anderen dient und weiterhin dienen soll, entsteht auch ohne spezifische Vereinbarung unmittelbar durch den Übertragungsakt eine (außerbücherliche) Dienstbarkeit.« Siehe Spannungen. **RS0011618** (`ECLI:AT:OGH0002:1984:RS0011618`): »Bei Übereignung einer zweier Liegenschaften desselben Eigentümers, von welchen eine offenkundig der anderen dient und weiterhin dienen soll, entsteht auch ohne Verbücherung eine Dienstbarkeit.«
* **§§ 480, 481, OGH RS0131629** (`ECLI:AT:OGH0002:2017:RS0131629`): »Für die Begründung einer Servitut mit Aufhebung der Eigentümeridentität ist vorausgesetzt, dass der Nutzen des fraglichen Grundstreifens weiter bestehen bleibt und der Grundstreifen der Benützung des herrschenden Gutes weiter dient.« **RS0142810** (`ECLI:AT:OGH0002:2026:RS0142810`): »Die Begründung einer (Grund-)Dienstbarkeit ist nicht möglich, wenn die herrschende und die dienende Liegenschaft im Eigentum derselben Miteigentümer stehen.« Im Modell: `eigentuemeridentitaetAufgehoben`, `nutzenBestehtWeiter` (diese beiden nur nach RS0131629; RS0142810 ist nicht modelliert, siehe Nicht modelliert).
* **§§ 480, 481, OGH RS0011631** (`ECLI:AT:OGH0002:1992:RS0011631`): »Wer einen gültigen Titel besitzt, ist bei offenkundigen Dienstbarkeiten, bei denen das Eintragungsprinzip nach herrschender Ansicht durchbrochen wird, trotz Nichtverbücherung geschützt.« **RS0034803** (zu §§ 480, 481, 1500): Eine offenkundige Dienstbarkeit, die der Erwerber einer Liegenschaft gegen sich gelten lassen muss, auch wenn sie nicht verbüchert ist (siehe auch `ABGB.ErsitzungWirkung`). **RS0011676**: Der gute Glaube an die Freiheit von Dienstbarkeiten sei nur möglich, wenn keine Umstände vorliegen, die bei gehöriger Aufmerksamkeit den wahren Sachverhalt erkennen lassen. Nicht modelliert (Gutglaubensschutz).
* **§§ 480, 481, OGH RS0011547** (`ECLI:AT:OGH0002:1961:RS0011547`): Überträgt der Eigentümer zweier Liegenschaften die herrschende und die dienende an verschiedene Personen, könne der Erwerber der herrschenden die Einverleibung einer Servitut begehren, wenn der tatsächliche Zustand im Zeitpunkt der Übertragung durch offenkundige oder doch ersichtliche Anlagen erkennbar war. **RS0011554**: Der Zustand, den der bisherige gemeinsame Eigentümer geschaffen hat, sei im Zweifel nur bei Anlagen als fortbestehend anzusehen, aus denen sich für den Erwerber ganz offenkundig ergibt, dass sie weiter bestehen bleiben sollen. Nicht modelliert.
* **§ 480, OGH RS0105766** (`ECLI:AT:OGH0002:1996:RS0105766`): »Für die Begründung einer Servitut durch Ersitzung ist eine für den Eigentümer des belasteten Gutes erkennbare Rechtsausübung während der Ersitzungszeit im wesentlichen gleichbleibend zu bestimmten Zwecken und im bestimmten Umfang notwendig.« **RS0009762**, **RS0011655**: Besitz eines Rechts als Voraussetzung der Ersitzung, Ausübung durch Stellvertreter, Boten oder andere Besitzmittler. Nicht modelliert (siehe die Ersitzungsmodule).
* **§ 481, OGH RS0119604** (`ECLI:AT:OGH0002:2004:RS0119604`): Die Vorschrift des § 12 Abs 2 GBG, nach der Dienstbarkeiten, die auf bestimmte räumliche Grenzen beschränkt sein sollen, genau bezeichnet werden müssen, habe grundbuchsrechtliche Bedeutung. Nicht modelliert.
* **§ 486, OGH RS0011728** (`ECLI:AT:OGH0002:1982:RS0011728`): »Aus § 486 ABGB folgt, daß der Eigentümer, der durch eine Dienstbarkeit nicht gehindert wird, eine mit ihr zu vereinbarende weitere Verfügung zu treffen, an seiner Sache auch mehrere Gleichartige oder ungleichartige Dienstbarkeiten bestellen kann.« Zwischen den Berechtigten bestehe im Zweifel keine Gemeinschaft, sondern es lägen mehrere selbständige, voneinander unabhängige Rechte vor. Im Modell: `mehrereZulaessig`. **RS0011772** (`ECLI:AT:OGH0002:1982:RS0011772`): Treten gleichartige Dienstbarkeitsrechte in Kollision, seien sie dem billigen Interesse aller Beteiligten entsprechend auszuüben. **RS0105604**, **RS0011515**, **RS0116401**: Erweiterung der Servitut bei mehreren Berechtigten, Unterlassungsbegehren, Einverleibung eines Mitbenützungsrechts. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 480 zählt die Gründe des Titels auf; das Modell liest die Aufzählung als Bestimmung der vier genannten Gründe und lässt für jeden anderen Grund offen, ob er ein Titel ist (`istTitel480` liefert `none`).
* § 481 Abs 1 sagt „nur durch die Eintragung“, Abs 2 nur „wird … erworben“. Das Modell liest Abs 1 als ausschließend (`nichtErworben`) und trifft für Abs 2 bei fehlendem Modus keine Aussage (`keineAussage`).
* § 481 Abs 2: „oben (§§ 426 bis 428) angegebenen Arten der Übergabe“: Welche Übergabeart genügt, ist hier nicht modelliert; das Modell kennt nur, dass eine der Übergabearten des Paketes vollzogen sein muss (`uebergabe426Bis428`).
* § 481 nennt selbst keinen Titel. Das Modell verbindet § 480 (Überschrift „Titel zur Erwerbung“) und § 481 („Erwerbungsart“) nach der Titel-Modus-Lehre: erworben ist das dingliche Recht mit gültigem Titel und vollzogenem Modus. Das ist Lehre, nicht Wortlaut des § 481; aus dem Wortlaut allein folgt für die Eintragung ohne Titel keine Aussage (`eintragung_ohne_titel_keine_aussage`). Ob der Titel gültig ist, ist eine Eingabe (`gueltigerTitel`).
* § 481 Abs 1 sagt „nur durch die Eintragung“: eine notwendige Bedingung. Dass die Eintragung allein genügt, sagt Abs 1 nicht; das Modell verlangt zusätzlich den gültigen Titel (`erwerb_titel_modus_gdw`).
* § 486: „wenn anders“ stellt eine Bedingung auf: Leidet ein älteres Recht eines Dritten, kann das Grundstück nicht mehreren zugleich dienstbar sein (notwendige Bedingung, Ausgang `unzulaessig`). Dass es genügt, dass kein älteres Recht leidet, sagt der Wortlaut nicht; erst RS0011728 lässt den Eigentümer mehrere Dienstbarkeiten bestellen, wenn ihn eine Dienstbarkeit nicht hindert. `Lesart486` führt beide (`wortlaut_nur_notwendig`, `rechtsprechung_hinreichend`). „Rechte eines Dritten“ nennt den Dritten nicht, und „leiden“ ist ein unbestimmter Rechtsbegriff: Das Modell nimmt es als Wertung der Eingabe; ist sie offen, bleibt das Ergebnis offen (`offenes_leiden_offen`).

### Entstehung der Dienstbarkeit ohne Eintragung
**Art:** Höchstgericht

**Wortlaut:** § 481 Abs 1 ABGB: „Das dingliche Recht der Dienstbarkeit kann an Gegenständen, die in den öffentlichen Büchern eingetragen sind, nur durch die Eintragung in diese erworben werden.“ (`NOR12018209`).

**Rechtsprechung:** OGH RS0131628 (`ECLI:AT:OGH0002:2017:RS0131628`): »Bei Übereignung einer von zwei Liegenschaften desselben Eigentümers (Aufhebung der Eigentümeridentität), von denen eine offenkundig der anderen dient und weiterhin dienen soll, entsteht auch ohne spezifische Vereinbarung unmittelbar durch den Übertragungsakt eine (außerbücherliche) Dienstbarkeit.« OGH RS0011631 (`ECLI:AT:OGH0002:1992:RS0011631`): Bei offenkundigen Dienstbarkeiten werde »das Eintragungsprinzip nach herrschender Ansicht durchbrochen«.

**Modell:** Der Wortlaut lässt das dingliche Recht bei eingetragenen Gegenständen nur durch die Eintragung entstehen; die Rechtsprechung lässt es bei Übereignung eines von zwei offenkundig verbundenen Grundstücken unmittelbar durch den Übertragungsakt entstehen. `Lesart481` führt beide; sie weichen nur ab, wenn die Voraussetzungen der Rechtsprechung vorliegen und der vorgesehene Modus fehlt (`lesarten_481_weichen_nur_ab`, `beispiele_dienstbarkeit_erwerb`).

## Befunde

* **§ 480: Vertrag, letzte Willenserklärung, Teilungsrechtsspruch und Verjährung sind Titel (`titel480_gdw`); für andere Gründe sagt § 480 nichts.**
* **§ 481: Die Erwerbungsart hängt vom Gegenstand ab (`erwerbsart_je_gegenstand`); bei eingetragenen Gegenständen genügt kein anderer Modus als die Eintragung (`eingetragen_nur_durch_eintragung`, „nur“); nach der Titel-Modus-Lehre (nicht Wortlaut des § 481) ist das dingliche Recht erworben, wenn ein gültiger Titel und der vorgesehene Modus vorliegen (`erwerb_titel_modus_gdw`); die Eintragung ohne Titel regelt der Wortlaut nicht (`eintragung_ohne_titel_keine_aussage`); die Rechtsprechung lässt die Dienstbarkeit bei offenkundig verbundenen Grundstücken ohne Eintragung entstehen (`lesarten_481_weichen_nur_ab`).**
* **§ 486: Leidet ein älteres Recht eines Dritten, kann das Grundstück nicht mehreren zugleich dienstbar sein (`leidendes_recht_unzulaessig`); dass es sonst zulässig ist, sagt erst RS0011728 (`wortlaut_nur_notwendig`, `rechtsprechung_hinreichend`); offenes Leiden lässt das Ergebnis offen (`offenes_leiden_offen`).**

**Annahmen:** (1) Alle Tatsachen (Grund, Gegenstand, gültiger Titel, vollzogener Modus, Eigentümeridentität, Offenkundigkeit, Nutzen) sind Eingaben ohne Voreinstellung; das Leiden eines älteren Rechts ist eine Wertung. (2) `none` und `keineAussage` heißen nur: Die Vorschrift regelt den Fall nicht; sie heißen nicht „kein Erwerb“. (3) „Offenkundig“ und der Fortbestand des Nutzens sind Tatsachenfragen, die das Modell nicht prüft.

## Nicht modelliert

* § 480: Ersitzung im Einzelnen (RS0105766, RS0009762, RS0011655; siehe die Ersitzungsmodule), Titel durch Teilung im Einzelnen, Gutglaubensschutz (RS0011676).
* § 481: Grundbuchsrechtliche Bestimmtheit (RS0119604), Eintragung im Einzelnen, Übergabearten (§§ 426 bis 428) und die Begriffe der §§ 434 und 435 (anderes Paket), Entstehung bei Übertragung im Einzelnen (RS0011547, RS0011554); RS0142810 (keine Grunddienstbarkeit, wenn herrschende und dienende Liegenschaft im Eigentum derselben Miteigentümer stehen) ist nicht kodiert.
* § 486: Kollision und Ausübung mehrerer Dienstbarkeiten (RS0011772, RS0105604, RS0011515, RS0116401).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer, VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 480, 481, 486 ABGB (Titel und Modus der Dienstbarkeit, mehrere Dienstbarkeiten an einem Grundstück, Lesarten zur Entstehung ohne Eintragung), OGH RS0131628, RS0011618, RS0011631 | `titel480_gdw`, `erwerbsart_je_gegenstand`, `erwerb_titel_modus_gdw`, `eintragung_ohne_titel_keine_aussage`, `lesarten_481_weichen_nur_ab`, `leidendes_recht_unzulaessig`, `offenes_leiden_offen`

namespace AustrianLawLean.ABGB.DienstbarkeitErwerbTitelModus

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Titel zur Erwerbung (§ 480 ABGB) -/

/-- Der Grund, auf den eine Servitut gestützt wird. -/
inductive Erwerbsgrund where
  /-- „auf einem Vertrage“. -/
  | vertrag
  /-- „auf einer letzten Willenserklärung“. -/
  | letzteWillenserklaerung
  /-- „auf einem bey der Theilung gemeinschaftlicher Grundstücke erfolgten Rechtsspruche“. -/
  | teilungsRechtsspruch
  /-- „auf Verjährung“ (Ersitzung). -/
  | verjaehrung
  /-- Jeder andere Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 480 ABGB: Der Titel zu einer Servitut ist auf einem Vertrag, einer letzten Willenserklärung, einem bei der Teilung gemeinschaftlicher
    Grundstücke erfolgten Rechtsspruch oder auf Verjährung gegründet (`some true`). Für andere Gründe regelt § 480 nichts (`none`). -/
def istTitel480 (g : Erwerbsgrund) : Option Bool :=
  match g with
  | .vertrag => some true
  | .letzteWillenserklaerung => some true
  | .teilungsRechtsspruch => some true
  | .verjaehrung => some true
  | .anderer => none

/-! ## Erwerbungsart (§ 481 ABGB) -/

/-- Der Gegenstand der Dienstbarkeit nach § 481. -/
inductive Gegenstand where
  /-- „Gegenständen, die in den öffentlichen Büchern eingetragen sind“ (Abs 1). -/
  | eingetragen
  /-- „bücherlich nicht eingetragenen Liegenschaften (§ 434) oder an Bauwerken (§ 435)“ (Abs 2). -/
  | nichtEingetrageneLiegenschaftOderBauwerk
  /-- „andere Sachen“ (Abs 2). -/
  | andereSache
  deriving DecidableEq, Repr

/-- Die Art des Erwerbs des dinglichen Rechts. -/
inductive Modus where
  /-- Die Eintragung in die öffentlichen Bücher. -/
  | eintragung
  /-- Die gerichtliche Hinterlegung einer über die Einräumung der Dienstbarkeit errichteten beglaubigten Urkunde. -/
  | hinterlegungBeglaubigteUrkunde
  /-- Die Übergabearten der §§ 426 bis 428. -/
  | uebergabe426Bis428
  deriving DecidableEq, Repr

/-- § 481 ABGB: Die Erwerbungsart je nach Gegenstand: Eintragung (Abs 1), Hinterlegung der beglaubigten Urkunde bei nicht eingetragenen Liegenschaften
    oder Bauwerken, Übergabe bei anderen Sachen (Abs 2). -/
def erwerbsart481 : Gegenstand → Modus
  | .eingetragen => .eintragung
  | .nichtEingetrageneLiegenschaftOderBauwerk => .hinterlegungBeglaubigteUrkunde
  | .andereSache => .uebergabe426Bis428

/-- Lesart des § 481: nur der Wortlaut oder mit der Entstehung ohne Verbücherung nach der Rechtsprechung (siehe Spannungen). -/
inductive Lesart481 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Das Ergebnis des Erwerbs. -/
inductive Erwerb where
  /-- Das dingliche Recht ist erworben. -/
  | erworben
  /-- Das dingliche Recht ist nicht erworben („nur durch die Eintragung“). -/
  | nichtErworben
  /-- § 481 trifft keine Aussage. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 481. Keine Voreinstellungen. -/
structure Vorgang481 where
  /-- Der Gegenstand der Dienstbarkeit. -/
  gegenstand : Gegenstand
  /-- Ein gültiger Titel (§ 480) liegt vor. -/
  gueltigerTitel : Bool
  /-- Der vollzogene Modus (`none`: keiner). -/
  vollzogen : Option Modus
  /-- Eine von zwei Liegenschaften desselben Eigentümers wurde übereignet (die Eigentümeridentität ist aufgehoben). -/
  eigentuemeridentitaetAufgehoben : Bool
  /-- Eine Liegenschaft dient offenkundig der anderen und soll ihr weiterhin dienen. -/
  offenkundigDienend : Bool
  /-- Der Nutzen besteht weiter und das Grundstück dient der Benützung des herrschenden Guts (RS0131629). -/
  nutzenBestehtWeiter : Bool
  deriving DecidableEq, Repr

/-- Entsteht die Dienstbarkeit nach RS0011618, RS0131628 und RS0131629 unmittelbar durch den Übertragungsakt (außerbücherlich)? -/
def Vorgang481.entstehtDurchUebertragung (v : Vorgang481) : Bool :=
  v.eigentuemeridentitaetAufgehoben && v.offenkundigDienend && v.nutzenBestehtWeiter

/-- Was § 481 für den Fall sagt, dass die Titel-Modus-Voraussetzungen nicht beide erfüllt sind: Bei eingetragenen Gegenständen erwirbt man „nur durch die Eintragung“
    (Abs 1), ein anderer oder fehlender Modus erwirbt also nichts (`nichtErworben`); ist die Eintragung vollzogen, aber der Titel nicht gültig, sagt der Wortlaut des
    § 481 nichts (`keineAussage`); bei den anderen Gegenständen (Abs 2) sagt er für einen fehlenden Modus ebenfalls nichts. -/
def Vorgang481.ohneTitelModus (v : Vorgang481) : Erwerb :=
  match v.gegenstand with
  | .eingetragen => if v.vollzogen = some .eintragung then .keineAussage else .nichtErworben
  | _ => .keineAussage

/-- § 481 ABGB: Das dingliche Recht der Dienstbarkeit wird durch die vorgeschriebene Erwerbungsart auf Grund eines Titels erworben (Titel-Modus-Lehre; § 481 selbst
    nennt keinen Titel); bei eingetragenen Gegenständen „nur durch die Eintragung“. Die Rechtsprechung lässt bei Übereignung eines von zwei offenkundig verbundenen
    Grundstücken die Dienstbarkeit unmittelbar durch den Übertragungsakt entstehen. Sonst trifft § 481 keine Aussage (`Vorgang481.ohneTitelModus`). -/
def erwerb481 (l : Lesart481) (v : Vorgang481) : Erwerb :=
  if v.gueltigerTitel && decide (v.vollzogen = some (erwerbsart481 v.gegenstand)) then .erworben
  else match l with
    | .rechtsprechung => if v.entstehtDurchUebertragung then .erworben else v.ohneTitelModus
    | .wortlaut => v.ohneTitelModus

/-- **Befund (§ 480):** Die vier genannten Gründe sind Titel; für andere sagt § 480 nichts. -/
theorem titel480_gdw (g : Erwerbsgrund) : istTitel480 g = some true ↔ g ≠ .anderer := by
  cases g <;> simp [istTitel480]

/-- **Befund (§ 481):** Die Erwerbungsart hängt vom Gegenstand ab. -/
theorem erwerbsart_je_gegenstand :
    erwerbsart481 .eingetragen = .eintragung ∧ erwerbsart481 .nichtEingetrageneLiegenschaftOderBauwerk = .hinterlegungBeglaubigteUrkunde ∧
    erwerbsart481 .andereSache = .uebergabe426Bis428 := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 481, Titel-Modus-Lehre):** Ohne die Ausnahme der Rechtsprechung ist das dingliche Recht genau dann erworben, wenn ein gültiger Titel vorliegt und die für
    den Gegenstand vorgesehene Erwerbungsart vollzogen ist. Der Titel steht nicht im Wortlaut des § 481, sondern folgt aus der Titel-Modus-Lehre. -/
theorem erwerb_titel_modus_gdw (v : Vorgang481) :
    erwerb481 .wortlaut v = .erworben ↔ (v.gueltigerTitel = true ∧ v.vollzogen = some (erwerbsart481 v.gegenstand)) := by
  obtain ⟨g, t, m, a, b, c⟩ := v
  cases t <;> cases g <;> cases m <;> (try cases ‹Modus›) <;> cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 481 Abs 1):** Bei eingetragenen Gegenständen erwirbt man das dingliche Recht nur durch die Eintragung: Ein anderer Modus genügt nicht. -/
theorem eingetragen_nur_durch_eintragung (t : Bool) (m : Modus) (h : m ≠ .eintragung) (a b c : Bool) :
    erwerb481 .wortlaut ⟨.eingetragen, t, some m, a, b, c⟩ = .nichtErworben := by
  cases t <;> cases m <;> simp_all [erwerb481, erwerbsart481, Vorgang481.ohneTitelModus]

/-- **Befund (§ 481 Abs 1):** Die Eintragung ohne gültigen Titel: Der Wortlaut des § 481 sagt dazu nichts („nur durch die Eintragung“ ist eine notwendige, keine
    hinreichende Bedingung); dass sie nichts erwirbt, ist die Titel-Modus-Lehre, nicht § 481. -/
theorem eintragung_ohne_titel_keine_aussage (a b c : Bool) :
    erwerb481 .wortlaut ⟨.eingetragen, false, some .eintragung, a, b, c⟩ = .keineAussage := by
  simp [erwerb481, erwerbsart481, Vorgang481.ohneTitelModus]

/-- **Befund (Lesarten zu § 481):** Die Lesarten weichen nur ab, wenn die vorgeschriebene Erwerbungsart fehlt, aber die Dienstbarkeit durch die Übereignung
    offenkundig verbundener Grundstücke entsteht. -/
theorem lesarten_481_weichen_nur_ab (v : Vorgang481) (h : erwerb481 .wortlaut v ≠ erwerb481 .rechtsprechung v) :
    v.entstehtDurchUebertragung = true ∧ ¬ (v.gueltigerTitel = true ∧ v.vollzogen = some (erwerbsart481 v.gegenstand)) := by
  obtain ⟨g, t, m, a, b, c⟩ := v
  revert h
  cases t <;> cases g <;> cases m <;> (try cases ‹Modus›) <;> cases a <;> cases b <;> cases c <;> decide

/-! ## Mehrere Dienstbarkeiten an einem Grundstück (§ 486 ABGB) -/

/-- Lesart des „wenn anders“ in § 486: nur als notwendige Bedingung (Wortlaut) oder mit RS0011728 auch als hinreichende (siehe Wortlautfragen). -/
inductive Lesart486 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ausgang der Frage, ob ein Grundstück mehreren zugleich dienstbar sein kann (§ 486). -/
inductive Mehrere486 where
  /-- Es kann mehreren zugleich dienstbar sein (nach RS0011728). -/
  | zulaessig
  /-- § 486 lässt es nicht zu: Ein älteres Recht eines Dritten leidet darunter. -/
  | unzulaessig
  /-- § 486 trifft für den Fall keine Aussage. -/
  | keineAussage
  /-- Offen, weil die Wertung, ob ein älteres Recht leidet, offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 486 ABGB: Ein Grundstück kann mehreren Personen zugleich dienstbar sein, „wenn anders die ältern Rechte eines Dritten nicht darunter leiden“. Der Wortlaut
    stellt eine Bedingung auf: Leidet ein älteres Recht, ist das nicht zulässig (`unzulaessig`); dass es sonst zulässig ist, sagt erst RS0011728 (`zulaessig` in der
    Lesart der Rechtsprechung), nach dem Wortlaut allein trifft § 486 dann keine Aussage. „Leiden“ ist eine Wertung der Eingabe; ist sie offen, bleibt das Ergebnis
    offen. -/
def mehrereZulaessig (l : Lesart486) (aelteresRechtLeidet : Wertung) : Mehrere486 :=
  match aelteresRechtLeidet with
  | ja => .unzulaessig
  | nein => (match l with | .wortlaut => .keineAussage | .rechtsprechung => .zulaessig)
  | offen => .offen

/-- **Befund (§ 486):** Leidet ein älteres Recht eines Dritten, ist das mehrfache Dienstbarkeitsrecht in beiden Lesarten unzulässig. -/
theorem leidendes_recht_unzulaessig (l : Lesart486) : mehrereZulaessig l ja = .unzulaessig := by
  cases l <;> rfl

/-- **Befund (§ 486):** Nach dem Wortlaut allein ist „wenn anders“ nur eine notwendige Bedingung: Leidet kein älteres Recht, trifft § 486 keine Aussage. -/
theorem wortlaut_nur_notwendig : mehrereZulaessig .wortlaut nein = .keineAussage := rfl

/-- **Befund (§ 486, RS0011728):** Mit der Rechtsprechung ist die Bedingung auch hinreichend: Leidet kein älteres Recht, ist es zulässig. -/
theorem rechtsprechung_hinreichend : mehrereZulaessig .rechtsprechung nein = .zulaessig := rfl

/-- **Befund (§ 486):** Ist offen, ob ein älteres Recht leidet, bleibt das Ergebnis in beiden Lesarten offen. -/
theorem offenes_leiden_offen (l : Lesart486) : mehrereZulaessig l offen = .offen := by
  cases l <;> rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_dienstbarkeit_erwerb :
    istTitel480 .vertrag = some true ∧ istTitel480 .verjaehrung = some true ∧ istTitel480 .anderer = none ∧
    erwerb481 .wortlaut ⟨.eingetragen, true, some .eintragung, false, false, false⟩ = .erworben ∧
    erwerb481 .wortlaut ⟨.eingetragen, true, some .uebergabe426Bis428, false, false, false⟩ = .nichtErworben ∧
    erwerb481 .wortlaut ⟨.eingetragen, true, none, true, true, true⟩ = .nichtErworben ∧
    erwerb481 .rechtsprechung ⟨.eingetragen, true, none, true, true, true⟩ = .erworben ∧
    erwerb481 .rechtsprechung ⟨.eingetragen, true, none, false, true, true⟩ = .nichtErworben ∧
    erwerb481 .rechtsprechung ⟨.eingetragen, true, none, true, false, true⟩ = .nichtErworben ∧
    erwerb481 .rechtsprechung ⟨.eingetragen, true, none, true, true, false⟩ = .nichtErworben ∧
    erwerb481 .wortlaut ⟨.nichtEingetrageneLiegenschaftOderBauwerk, true, some .hinterlegungBeglaubigteUrkunde, false, false, false⟩ = .erworben ∧
    erwerb481 .wortlaut ⟨.nichtEingetrageneLiegenschaftOderBauwerk, true, none, false, false, false⟩ = .keineAussage ∧
    erwerb481 .wortlaut ⟨.andereSache, true, some .uebergabe426Bis428, false, false, false⟩ = .erworben ∧
    erwerb481 .wortlaut ⟨.andereSache, false, some .uebergabe426Bis428, false, false, false⟩ = .keineAussage ∧
    mehrereZulaessig .wortlaut ja = .unzulaessig ∧ mehrereZulaessig .wortlaut nein = .keineAussage ∧
    mehrereZulaessig .rechtsprechung nein = .zulaessig ∧ mehrereZulaessig .rechtsprechung offen = .offen := by
  decide

end AustrianLawLean.ABGB.DienstbarkeitErwerbTitelModus
