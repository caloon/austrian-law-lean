import AustrianLawLean.Grundlagen.Wertung

/-!
# Bestandvertrag: vorzeitige Aufhebung, Bauführung, Veräußerung und Zwangsversteigerung (§§ 1117 bis 1121 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1117 (`NOR12018847`), § 1118 (`NOR12018848`), § 1119 (`NOR12019270`), § 1120 (`NOR12018849`, Überschrift „d) Veräußerung der Sache“) und § 1121 (`NOR12018850`), im Neunundzwanzigsten Hauptstück „Von Bestandverträgen“. Erneuerung, Aufkündigung und Tod einer Partei (§§ 1114 bis 1116a) stehen in `ABGB.BestandErneuerung`.

Zitate:
* **§ 1117 ABGB:** „Der Bestandnehmer ist berechtigt, auch vor Verlauf der bedungenen Zeit von dem Vertrag ohne Kündigung abzustehen, wenn das Bestandstück in einem Zustand übergeben oder ohne seine Schuld in einen Zustand geraten ist, der es zu dem bedungenen Gebrauch untauglich macht, oder wenn ein beträchtlicher Teil durch Zufall auf eine längere Zeit entzogen oder unbrauchbar wird. Aus dem Grunde der Gesundheitsschädlichkeit gemieteter Wohnräume steht dieses Recht dem Mieter auch dann zu, wenn er im Vertrage darauf verzichtet oder die Beschaffenheit der Räume beim Vertragsabschluß gekannt hat.“
* **§ 1118 ABGB:** „Der Bestandgeber kann seinerseits die frühere Aufhebung des Vertrages fordern, wenn der Bestandnehmer der Sache einen erheblichen nachtheiligen Gebrauch davon macht; wenn er nach geschehener Einmahnung mit der Bezahlung des Zinses dergestalt säumig ist, daß er mit Ablauf des Termins den rückständigen Bestandzins nicht vollständig entrichtet hat; oder, wenn ein vermiethetes Gebäude neu aufgeführt werden muß. Eine nützlichere Bauführung ist der Miether zu seinem Nachtheile zuzulassen nicht schuldig, wohl aber nothwendige Ausbesserungen.“
* **§ 1119 ABGB:** „Wenn dem Vermiether die Nothwendigkeit der neuen Bauführung schon zur Zeit des geschlossenen Vertrages bekannt seyn mußte; oder, wenn die Nothwendigkeit der durch längere Zeit fortzusetzenden Ausbesserungen aus Vernachlässigung der kleinern Ausbesserungen entstanden ist; so muß dem Miether für den vermißten Gebrauch eine angemessene Entschädigung geleistet werden.“
* **§ 1120 ABGB:** „Hat der Eigenthümer das Bestandstück an einen Andern veräußert, und ihm bereits übergeben; so muß der Bestandinhaber, wenn sein Recht nicht in die öffentlichen Bücher eingetragen ist (§. 1095), nach der gehörigen Aufkündigung dem neuen Besitzer weichen. Er ist aber berechtiget, von dem Bestandgeber in Rücksicht auf den erlittenen Schaden, und entgangenen Nutzen eine vollkommene Genugthuung zu fordern.“
* **§ 1121 ABGB:** „Bei einer zwangsweisen gerichtlichen Veräußerung ist das Bestandrecht, wenn es in die öffentlichen Bücher eingetragen ist, gleich einer Dienstbarkeit zu behandeln. Hat der Ersteher das Bestandrecht nicht zu übernehmen, so muß ihm der Bestandnehmer nach gehöriger Aufkündigung weichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1117 (53 Treffer), § 1118 (345 Treffer), § 1120 (154 Treffer) und § 1121 (21 Treffer): jeweils die ersten zehn gelesen, die übrigen nicht abgefragt; § 1119 (1 Treffer) gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1117, OGH RS0020879** (`ECLI:AT:OGH0002:1967:RS0020879`, zuletzt 2 Ob 180/23v): »Die Auflösungsgründe des § 1117 ABGB stellen nachgiebiges Recht dar.« (Der Rechtssatz nennt dazu einen Pachtfall mit einer behördlich gesperrten Zapfsäule.) **RS0020861** (`ECLI:AT:OGH0002:1952:RS0020861`): »Unbedeutende und leicht behebbare Mängel gewähren nicht ohne weiteres das Recht zur Aufhebung des Bestandvertrages nach § 1117 ABGB.« **RS0020868** (`ECLI:AT:OGH0002:1956:RS0020868`): »Die Besorgnis, es könnte in Zukunft ein solcher Zustand entstehen, begründet in aller Regel noch kein Rücktrittsrecht des Bestandnehmers nach § 1117 ABGB.« **RS0020907** (`ECLI:AT:OGH0002:1986:RS0020907`): Die ‚außerordentliche Kündigung‘ nach § 1117 müsse sich auf einen der im Gesetz angegebenen Gründe stützen.
* **§ 1117, OGH RS0102015** (`ECLI:AT:OGH0002:1996:RS0102015`): »Der Bestandnehmer ist zur Vertragsauflösung berechtigt, wenn er aus Gründen, die nicht in seiner Sphäre liegen, vom Bestandobjekt nicht den bedungenen Gebrauch machen kann, gleichgültig, ob aus Verschulden des Bestandgebers oder durch Zufall.« **RS0020916** (`ECLI:AT:OGH0002:1993:RS0020916`): Der Bestandnehmer verliere sein Auflösungsrecht »nur bei Verschulden oder bei Verursachung durch einen durch einleitendes Verschulden adäquat herbeigeführten Zufall«. **RS0133956** (`ECLI:AT:OGH0002:2022:RS0133956`, 4 Ob 191/21y): Bei Umstellung der Hochschule auf „Distance Learning“ ist die vorzeitige Aufkündigung eines Bestandvertrags über ein Studentenheimzimmer durch den auswärtigen Studenten zulässig.
* **§ 1118, OGH RS0021152** (`ECLI:AT:OGH0002:1958:RS0021152`): Die Aufhebung könne der Vermieter nur begehren, wenn der Mieter »trotz gehöriger Mahnung den rückständigen Zins zu bezahlen, bis zum nächsten Zinstermin den rückständigen Zins nicht bezahlt hat«; »Die Versäumung einer oder mehrerer Zinszahlungen berechtigt allein noch nicht zur Vertragsauflösung«. **RS0021065** (`ECLI:AT:OGH0002:1988:RS0021065`): Ein am Stichtag bestehender Zinsrückstand ist mangels Aufrechnungserklärung nicht getilgt, und eine spätere Aufrechnung »beseitigt aber nicht rückwirkend die Wirksamkeit der auf den Zinsrückstand gestützten rechtsgestaltenden Aufhebungserklärung«. **RS0107946** (`ECLI:AT:OGH0002:1997:RS0107946`): Die Aufhebungserklärung wird rückwirkend unwirksam, wenn der Mieter einen nicht grob verschuldeten qualifizierten Zinsrückstand bis zu dem in § 33 Abs 2 MRG genannten Zeitpunkt entrichtet (MRG, nicht modelliert).
* **§ 1119, OGH RS0025958** (`ECLI:AT:OGH0002:1963:RS0025958`, 7 Ob 42/63): »Die Anwendung des § 1119 ABGB ist ausgeschlossen, wenn die Räumung des Mietgegenstandes für den Fall des Unterganges desselben bzw für den Fall eines behördlichen Räumungsauftrages im Mietvertrag ausdrücklich vorgesehen wurde.«
* **§ 1120, OGH RS0021208** (`ECLI:AT:OGH0002:1993:RS0021208`): § 1120 sieht bei Rechtsbesitz des Bestandnehmers und Einzelrechtsnachfolge auf der Bestandgeberseite »eine vom Willen der Beteiligten unabhängige, kraft Gesetzes wirksam werdende Übernahme des Bestandvertrages durch den Erwerber« vor, wenn der Eigentümer ihm den Bestandgegenstand veräußert und bereits übergeben hat. **RS0113869** (`ECLI:AT:OGH0002:2000:RS0113869`): »Eine Bindung des Erwerbers oder Erstehers des Bestandgegenstands an die vertragliche Bestandzeit besteht nur bei verbüchertem Bestandrecht, Dreiparteienübereinkunft oder einem zwischen Veräußerer und Erwerber geschlossenen und vom Bestandnehmer nicht zurückgewiesenen Vertrag zugunsten Dritter.« **RS0014444** (`ECLI:AT:OGH0002:1992:RS0014444`): Der Einzelrechtsnachfolger ist an einen Kündigungsverzicht seines Vorgängers nicht gebunden (Anfang des Rechtssatzes).
* **§ 1121, OGH RS0105725** (`ECLI:AT:OGH0002:1996:RS0105725`, zuletzt über 2021): »§ 1121 ABGB dehnt die Vorschrift des § 1120 auf den Ersteher im Zwangsversteigerungsverfahren aus; für unverbücherte Bestandverträge besteht keinerlei Unterschied, der Ersteher tritt also gleich dem Erwerber in den Bestandvertrag einschließlich aller Sonderregelungen - außer hinsichtlich Kündigung - ein«. **RS0038520** (`ECLI:AT:OGH0002:1988:RS0038520`): Die Aufkündigung durch den Ersteher kann ohne Rücksicht auf vereinbarte Dauer und Kündigungsverzicht zu den gesetzlichen Terminen unter Einhaltung der gesetzlichen Frist erfolgen. **RS0026011** (`ECLI:AT:OGH0002:1936:RS0026011`): »Die allgemeine Vorschrift des § 1120 ABGB über die Ersatzpflicht des Vermieters gilt auch im Falle einer Zwangsversteigerung der Bestandliegenschaft.«

## Spannungen

### Keine Entschädigung nach § 1119, wenn die Räumung für den Untergang vertraglich vorgesehen ist
**Art:** Einschränkung

**Wortlaut:** § 1119 „Wenn dem Vermiether die Nothwendigkeit der neuen Bauführung schon zur Zeit des geschlossenen Vertrages bekannt seyn mußte; oder, wenn die Nothwendigkeit der durch längere Zeit fortzusetzenden Ausbesserungen aus Vernachlässigung der kleinern Ausbesserungen entstanden ist; so muß dem Miether für den vermißten Gebrauch eine angemessene Entschädigung geleistet werden.“ (`NOR12019270`)

**Rechtsprechung:** OGH 7 Ob 42/63, 6. 3. 1963, RS0025958: »Die Anwendung des § 1119 ABGB ist ausgeschlossen, wenn die Räumung des Mietgegenstandes für den Fall des Unterganges desselben bzw für den Fall eines behördlichen Räumungsauftrages im Mietvertrag ausdrücklich vorgesehen wurde.« (einziger Treffer zu § 1119)

**Modell:** `entschaedigung1119` folgt dem Wortlaut, `entschaedigung1119Rspr` dem Rechtssatz; `lesarten_1119_weichen_nur_bei_vereinbarter_raeumung` beweist, dass sie sich nur unterscheiden, wenn die Räumung ausdrücklich vorgesehen ist und der Wortlaut den Anspruch gibt.

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1117 Satz 1 verlangt für das Rücktrittsrecht, dass der Zustand „ohne seine Schuld“ des Bestandnehmers eingetreten ist; RS0102015 spricht von Gründen „nicht in seiner Sphäre“, gleichgültig ob Verschulden des Bestandgebers oder Zufall, und RS0020916 nennt als Verlust nur Verschulden oder einen durch einleitendes Verschulden herbeigeführten Zufall. Das Modell nimmt „ohne Schuld“ als Eingabe.
* § 1117 Satz 1: Welche Mängel „untauglich“ machen und wann ein „beträchtlicher Teil“ „auf eine längere Zeit“ entzogen ist, sagt der Wortlaut nicht; nach RS0020861 genügen unbedeutende, leicht behebbare Mängel nicht. Das Modell führt diese Merkmale als Wertung (`ja`, `nein`, `offen`).
* § 1117 Satz 2 sagt nicht, ob bei den Gründen des Satzes 1 ein Verzicht wirkt; RS0020879 nennt die Auflösungsgründe nachgiebiges Recht. Das Modell folgt der Rechtsprechung (Verzicht wirkt, außer bei Gesundheitsschädlichkeit gemieteter Wohnräume) und sagt das im Satz `verzicht_schliesst_abs1_aus`.
* § 1118 Satz 1: Wann ein Gebrauch „erheblich nachtheilig“ ist, sagt der Wortlaut nicht; Wertung. Der „Termin“, bis zu dessen Ablauf der Rückstand zu entrichten ist, ist nach RS0021152 der der Mahnung folgende Zinstermin; das Modell nimmt den Rückstand bei Ablauf dieses Termins als Eingabe.
* § 1120 Satz 1 sagt nichts für den Fall, dass das Recht in die öffentlichen Bücher eingetragen ist; aus dem Wortlaut („wenn sein Recht nicht … eingetragen ist“) und RS0113869 folgt, dass der Erwerber dann an die Bestandzeit gebunden ist. Das Modell führt das als Umkehrschluss (`erwerberGebunden`).
* § 1121 Satz 2 knüpft das Weichen an „nicht zu übernehmen“; wann der Ersteher das Bestandrecht übernehmen muss, regeln die Versteigerungsvorschriften (EO), nicht § 1121. Ist das Recht nicht eingetragen und der Ersteher zur Übernahme verpflichtet, regelt der Wortlaut nichts; RS0105725 lässt ihn nach § 1120 in den Vertrag eintreten (`nichtGeregelt`).

## Befunde

* **§ 1117: Der Bestandnehmer darf vorzeitig abstehen, wenn das Bestandstück bei der Übergabe untauglich ist, ohne seine Schuld untauglich wird oder ein beträchtlicher Teil durch Zufall auf längere Zeit entzogen wird; bei gesundheitsschädlichen gemieteten Wohnräumen auch bei Verzicht (`ruecktritt_bei_uebergabemangel`, `verzicht_schliesst_abs1_aus`, `gesundheit_trotz_verzicht`, `ohne_grund_kein_ruecktritt`).**
* **§ 1118: Der Bestandgeber kann die Aufhebung fordern bei erheblich nachteiligem Gebrauch, bei Zinsrückstand nach Einmahnung (schon ein Cent Rückstand bei Ablauf des Termins genügt, ohne Einmahnung nie) oder bei notwendigem Neubau; nützlichere Bauführung muss der Mieter nicht dulden, notwendige Ausbesserungen schon (`zinsverzug_ein_cent`, `zinsverzug_ohne_mahnung`, `aufhebung_bei_neubau`, `dulden_nur_notwendige`).**
* **§ 1119: Der Mieter bekommt Entschädigung, wenn dem Vermieter die Notwendigkeit der Bauführung schon bei Vertragsschluss bekannt sein musste oder die Ausbesserungen aus Vernachlässigung kleinerer entstanden (`entschaedigung_bei_kennenmuessen`, `entschaedigung_bei_vernachlaessigung`); nach der Rechtsprechung nicht, wenn die Räumung für den Untergang ausdrücklich vorgesehen ist (`lesarten_1119_weichen_nur_bei_vereinbarter_raeumung`).**
* **§ 1120: Wurde das Bestandstück veräußert und übergeben und ist das Recht nicht eingetragen, muss der Bestandinhaber nach gehöriger Aufkündigung weichen und kann vom Bestandgeber Genugtuung fordern; bei Eintragung ist der Erwerber gebunden (`weicht_wenn_nicht_eingetragen`, `genugtuung_nur_beim_weichen`, `erwerber_gebunden`, `ohne_uebergabe_nicht_erfasst`).**
* **§ 1121: Bei Zwangsversteigerung ist ein eingetragenes Bestandrecht wie eine Dienstbarkeit zu behandeln; muss der Ersteher das Recht nicht übernehmen, muss der Bestandnehmer nach gehöriger Aufkündigung weichen (`ersteher_ohne_uebernahme_weicht`, `eingetragen_wie_dienstbarkeit`, `uneingetragen_nicht_geregelt`).**

**Annahmen:** (1) Alle Tatsachen (Übergabe, Verschulden, Zufall, Einmahnung, Rückstand in Cent, Veräußerung, Übergabe an den Erwerber, Eintragung, Übernahmepflicht des Erstehers) sind Eingaben. (2) „Untauglich“, „beträchtlicher Teil“, „längere Zeit“, „erheblich nachtheilig“, „Gesundheitsschädlichkeit“ und „bekannt seyn mußte“ sind Wertungen und stehen in `Wertung` (Kleene-Verknüpfung: ein feststehendes `nein` entscheidet, sonst bleibt es offen). (3) Der Rückstand ist der nach Ablauf des der Mahnung folgenden Zinstermins noch offene Betrag in Cent. (4) Die Wirkung der Verzichts- und Kenntnisklausel in Satz 2 des § 1117 wird nur für die Gesundheitsschädlichkeit modelliert; eine Wirkung der Kenntnis auf die Gründe des Satzes 1 sagt der Wortlaut nicht, sie ist nicht modelliert.

## Nicht modelliert

* § 1117: Zinsminderung und Zinsbefreiung (§§ 1096, 1104, 1105), Zuhaltung des Vertrages und Schadenersatz (RS0021457), die Rückwirkung („ex nunc“, RS0018377) und das Verhältnis zu den Kündigungsgründen des MRG.
* § 1118: Mahnung und Fristsetzung im Einzelnen, das Verfahren der Räumungsklage (RS0021229, RS0111942), die Aufrechnung (RS0021065), die Heilung nach § 33 Abs 2 MRG (RS0107946) und die Kündigungsgründe des § 30 MRG.
* § 1119: Höhe der „angemessene Entschädigung“ und die Frage, wann der Vermieter die Notwendigkeit „kennen musste“.
* § 1120 und § 1121: Eintragung im Grundbuch und deren Wirkungen im Einzelnen (§ 1095), die Übernahmepflicht des Erstehers nach der Exekutionsordnung (EO § 150; RS0116368, RS0122434 sind gelesen, nicht modelliert), die Höhe der Genugtuung, § 2 Abs 1 MRG (RS0021130, RS0025173) und die Aufkündigung des Erstehers zu gesetzlichen Terminen (RS0038520).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1117–1121 ABGB, OGH RS0025958, RS0020879 | `ruecktritt_bei_uebergabemangel`, `gesundheit_trotz_verzicht`, `lesarten_1119_weichen_nur_bei_vereinbarter_raeumung`, `erwerber_gebunden`

namespace AustrianLawLean.ABGB.BestandAufhebung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Vorzeitiger Rücktritt des Bestandnehmers (§ 1117) -/

/-- Tatsachen und Wertungen zu den Gründen des § 1117 Satz 1. Jede Wertung ist offen, solange sie nicht entschieden ist. -/
structure Gebrauchsstoerung where
  /-- „in einem Zustand übergeben“, der den Gebrauch untauglich macht. -/
  untauglichBeiUebergabe : Wertung
  /-- „in einen Zustand geraten“, der den Gebrauch untauglich macht. -/
  untauglichGeworden : Wertung
  /-- „ohne seine Schuld“: Der Zustand ist nicht vom Bestandnehmer verschuldet. -/
  ohneSchuldDesBestandnehmers : Bool
  /-- Ein beträchtlicher Teil ist entzogen oder unbrauchbar. -/
  betraechtlicherTeilEntzogen : Wertung
  /-- Der Entzug beruht auf Zufall. -/
  durchZufall : Bool
  /-- Der Entzug dauert „auf eine längere Zeit“. -/
  laengereZeit : Wertung

/-- § 1117 Satz 1: Der Rücktrittsgrund liegt vor, wenn das Bestandstück bei der Übergabe untauglich ist, ohne Schuld des Bestandnehmers untauglich geworden ist oder ein beträchtlicher Teil durch Zufall auf längere Zeit entzogen oder unbrauchbar wird. -/
def grundAbs1 (s : Gebrauchsstoerung) : Wertung :=
  Wertung.oder s.untauglichBeiUebergabe
    (Wertung.oder (Wertung.und s.untauglichGeworden (Wertung.ofBool s.ohneSchuldDesBestandnehmers))
      (Wertung.und (Wertung.und s.betraechtlicherTeilEntzogen (Wertung.ofBool s.durchZufall)) s.laengereZeit))

/-- § 1117: Das Rücktrittsrecht. Die Gründe des Satzes 1 fallen weg, wenn der Bestandnehmer verzichtet hat (RS0020879: nachgiebiges Recht); die Gesundheitsschädlichkeit gemieteter Wohnräume (Satz 2) gibt das Recht auch bei Verzicht und bei Kenntnis. -/
def ruecktritt1117 (s : Gebrauchsstoerung) (gesundheitsschaedlichWohnraum : Wertung) (verzicht : Bool) : Wertung :=
  if verzicht then gesundheitsschaedlichWohnraum
  else Wertung.oder (grundAbs1 s) gesundheitsschaedlichWohnraum

/-- Muster: Ein Mangel bei der Übergabe, ohne Verzicht. -/
def stoerungMitUebergabemangel : Gebrauchsstoerung :=
  ⟨.ja, .nein, false, .nein, false, .nein⟩

/-- Muster: kein Grund nach Satz 1 (alles verneint). -/
def stoerungOhneGrund : Gebrauchsstoerung :=
  ⟨.nein, .nein, true, .nein, false, .nein⟩

/-- **Befund (§ 1117 Satz 1):** Ein Mangel bei der Übergabe gibt das Rücktrittsrecht, wenn nicht verzichtet wurde. -/
theorem ruecktritt_bei_uebergabemangel :
    ruecktritt1117 stoerungMitUebergabemangel .nein false = .ja := by
  decide

/-- **Befund (§ 1117 Satz 1 und RS0020879):** Hat der Bestandnehmer verzichtet, gibt ein Grund des Satzes 1 das Recht nicht; nur die Gesundheitsschädlichkeit bleibt. -/
theorem verzicht_schliesst_abs1_aus :
    ruecktritt1117 stoerungMitUebergabemangel .nein true = .nein := by
  decide

/-- **Befund (§ 1117 Satz 2):** Bei gesundheitsschädlichen gemieteten Wohnräumen besteht das Recht trotz Verzicht. -/
theorem gesundheit_trotz_verzicht (s : Gebrauchsstoerung) :
    ruecktritt1117 s .ja true = .ja ∧ ruecktritt1117 s .ja false = .ja := by
  simp [ruecktritt1117, Wertung.oder]
  cases grundAbs1 s <;> rfl

/-- **Befund (§ 1117):** Ohne Grund nach Satz 1 und ohne Gesundheitsschädlichkeit gibt es kein Rücktrittsrecht, mit oder ohne Verzicht. -/
theorem ohne_grund_kein_ruecktritt :
    ruecktritt1117 stoerungOhneGrund .nein false = .nein ∧ ruecktritt1117 stoerungOhneGrund .nein true = .nein := by
  decide

/-- **Befund (§ 1117 Satz 1):** Wird der Zustand vom Bestandnehmer verschuldet (die Eingabe `ohneSchuldDesBestandnehmers` ist falsch), gibt das Untauglichwerden allein kein Rücktrittsrecht. -/
theorem verschuldet_kein_ruecktritt :
    ruecktritt1117 ⟨.nein, .ja, false, .nein, false, .nein⟩ .nein false = .nein := by
  decide

/-! ## Aufhebung auf Verlangen des Bestandgebers (§ 1118) -/

/-- § 1118 Satz 1 zweite Alternative: Zinsverzug liegt vor, wenn der Zins eingemahnt wurde und bei Ablauf des Termins noch ein Rückstand (in Cent) besteht („nicht vollständig entrichtet“). -/
def zinsverzug1118 (eingemahnt : Bool) (rueckstandCent : Nat) : Bool :=
  eingemahnt && decide (0 < rueckstandCent)

/-- § 1118 Satz 1: Der Bestandgeber kann die Aufhebung fordern bei erheblich nachtheiligem Gebrauch (Wertung), bei Zinsverzug oder wenn ein vermiethetes Gebäude neu aufgeführt werden muss. -/
def aufhebung1118 (nachteiligerGebrauch : Wertung) (eingemahnt : Bool) (rueckstandCent : Nat) (neubauNoetig : Bool) : Wertung :=
  Wertung.oder nachteiligerGebrauch
    (Wertung.oder (Wertung.ofBool (zinsverzug1118 eingemahnt rueckstandCent)) (Wertung.ofBool neubauNoetig))

/-- Bauvorhaben nach § 1118 Satz 2. -/
inductive Bauvorhaben where
  /-- „Eine nützlichere Bauführung“. -/
  | nuetzlicheBauefuehrung
  /-- „nothwendige Ausbesserungen“. -/
  | notwendigeAusbesserung
  deriving DecidableEq, Repr

/-- § 1118 Satz 2: Der Mieter muss nur notwendige Ausbesserungen zulassen, eine nützlichere Bauführung nicht. -/
def mieterMussDulden : Bauvorhaben → Bool
  | .nuetzlicheBauefuehrung => false
  | .notwendigeAusbesserung => true

/-- **Befund (§ 1118):** Schon ein Cent Rückstand bei Ablauf des Termins nach Einmahnung ist Zinsverzug; kein Rückstand ist keiner (Grenze). -/
theorem zinsverzug_ein_cent :
    zinsverzug1118 true 1 = true ∧ zinsverzug1118 true 0 = false := by
  decide

/-- **Befund (§ 1118, RS0021152):** Ohne Einmahnung gibt auch ein hoher Rückstand keinen Zinsverzug. -/
theorem zinsverzug_ohne_mahnung (r : Nat) : zinsverzug1118 false r = false := by
  simp [zinsverzug1118]

/-- **Befund (§ 1118 Satz 1):** Muss das Gebäude neu aufgeführt werden, ist der Aufhebungsgrund gegeben, gleich wie der Gebrauch zu werten ist. -/
theorem aufhebung_bei_neubau (g : Wertung) (m : Bool) (r : Nat) : aufhebung1118 g m r true = .ja := by
  unfold aufhebung1118
  cases g <;> cases zinsverzug1118 m r <;> simp [Wertung.oder, Wertung.ofBool]

/-- **Befund (§ 1118):** Ohne nachteiligen Gebrauch, ohne Zinsverzug und ohne Neubau gibt es keinen Grund. -/
theorem aufhebung_ohne_grund (m : Bool) (r : Nat) (h : m = false ∨ r = 0) :
    aufhebung1118 .nein m r false = .nein := by
  rcases h with h | h <;> simp [aufhebung1118, zinsverzug1118, Wertung.oder, Wertung.ofBool, h]

/-- **Befund (§ 1118 Satz 2):** Der Mieter muss nur notwendige Ausbesserungen dulden. -/
theorem dulden_nur_notwendige :
    mieterMussDulden .notwendigeAusbesserung = true ∧ mieterMussDulden .nuetzlicheBauefuehrung = false := by
  decide

/-! ## Entschädigung des Mieters (§ 1119) -/

/-- § 1119 (Wortlaut): Der Mieter bekommt Entschädigung, wenn dem Vermieter die Notwendigkeit der neuen Bauführung schon bei Vertragsschluss bekannt sein musste oder die Notwendigkeit der Ausbesserungen aus Vernachlässigung der kleineren entstanden ist. -/
def entschaedigung1119 (kennenMusste vernachlaessigung : Wertung) : Wertung :=
  Wertung.oder kennenMusste vernachlaessigung

/-- § 1119 (Rechtsprechung, RS0025958): Die Anwendung ist ausgeschlossen, wenn die Räumung für den Untergang oder einen behördlichen Räumungsauftrag im Mietvertrag ausdrücklich vorgesehen wurde. -/
def entschaedigung1119Rspr (kennenMusste vernachlaessigung : Wertung) (raeumungAusdruecklichVorgesehen : Bool) : Wertung :=
  if raeumungAusdruecklichVorgesehen then .nein else entschaedigung1119 kennenMusste vernachlaessigung

/-- **Befund (§ 1119):** Musste der Vermieter die Notwendigkeit kennen, besteht der Anspruch. -/
theorem entschaedigung_bei_kennenmuessen (v : Wertung) : entschaedigung1119 .ja v = .ja := by
  cases v <;> rfl

/-- **Befund (§ 1119):** Sind die Ausbesserungen aus Vernachlässigung kleinerer entstanden, besteht der Anspruch. -/
theorem entschaedigung_bei_vernachlaessigung (k : Wertung) : entschaedigung1119 k .ja = .ja := by
  cases k <;> rfl

/-- **Lesarten (§ 1119, Spannung zu RS0025958):** Wortlaut und Rechtssatz weichen nur ab, wenn die Räumung ausdrücklich vorgesehen ist und der Wortlaut den Anspruch gibt. -/
theorem lesarten_1119_weichen_nur_bei_vereinbarter_raeumung (k v : Wertung) (r : Bool) :
    (entschaedigung1119 k v ≠ entschaedigung1119Rspr k v r) ↔ (r = true ∧ entschaedigung1119 k v ≠ .nein) := by
  cases r <;> cases k <;> cases v <;> decide

/-! ## Veräußerung der Sache (§ 1120) -/

/-- Stellung des Bestandinhabers nach der Veräußerung. -/
inductive Lage1120 where
  /-- Der Erwerber ist an den Bestandvertrag gebunden (Umkehrschluss aus Satz 1, RS0113869). -/
  | erwerberGebunden
  /-- Der Bestandinhaber muss nach gehöriger Aufkündigung dem neuen Besitzer weichen. -/
  | weichtNachAufkuendigung
  /-- § 1120 ist nicht anwendbar, weil die Sache nicht veräußert und übergeben ist. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1120 Satz 1: Bei Veräußerung und Übergabe muss der Bestandinhaber weichen, wenn sein Recht nicht in den öffentlichen Büchern eingetragen ist; ist es eingetragen, bleibt der Erwerber gebunden (Umkehrschluss). -/
def lage1120 (veraeussert uebergeben eingetragen : Bool) : Lage1120 :=
  if veraeussert && uebergeben then (if eingetragen then .erwerberGebunden else .weichtNachAufkuendigung)
  else .nichtErfasst

/-- § 1120 Satz 2: Wer weichen muss, kann vom Bestandgeber Genugtuung für Schaden und entgangenen Nutzen fordern. -/
def genugtuung1120 (l : Lage1120) : Bool := decide (l = .weichtNachAufkuendigung)

/-- **Befund (§ 1120 Satz 1):** Nach Veräußerung und Übergabe muss der Bestandinhaber weichen, wenn sein Recht nicht eingetragen ist. -/
theorem weicht_wenn_nicht_eingetragen : lage1120 true true false = .weichtNachAufkuendigung := by
  decide

/-- **Befund (§ 1120 Satz 1):** Ist das Recht eingetragen, ist der Erwerber gebunden und es besteht keine Genugtuung. -/
theorem erwerber_gebunden : lage1120 true true true = .erwerberGebunden ∧ genugtuung1120 (lage1120 true true true) = false := by
  decide

/-- **Befund (§ 1120 Satz 2):** Genugtuung gibt es genau dann, wenn der Bestandinhaber weichen muss. -/
theorem genugtuung_nur_beim_weichen (v u e : Bool) :
    genugtuung1120 (lage1120 v u e) = true ↔ (v = true ∧ u = true ∧ e = false) := by
  cases v <;> cases u <;> cases e <;> decide

/-- **Befund (§ 1120 Satz 1):** Ohne Veräußerung oder ohne Übergabe ist § 1120 nicht anwendbar. -/
theorem ohne_uebergabe_nicht_erfasst (e : Bool) :
    lage1120 true false e = .nichtErfasst ∧ lage1120 false true e = .nichtErfasst := by
  cases e <;> decide

/-! ## Zwangsweise gerichtliche Veräußerung (§ 1121) -/

/-- Stellung des Bestandnehmers bei der Zwangsversteigerung. -/
inductive Lage1121 where
  /-- Das eingetragene Bestandrecht ist gleich einer Dienstbarkeit zu behandeln (Satz 1). -/
  | wieDienstbarkeit
  /-- Der Ersteher muss das Recht nicht übernehmen: Der Bestandnehmer weicht nach gehöriger Aufkündigung (Satz 2). -/
  | weichtNachAufkuendigung
  /-- Der Wortlaut regelt den Fall nicht (nicht eingetragen, Ersteher muss übernehmen; RS0105725: Eintritt nach § 1120). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1121: Muss der Ersteher das Recht nicht übernehmen, weicht der Bestandnehmer nach Aufkündigung (Satz 2); sonst gilt ein eingetragenes Recht wie eine Dienstbarkeit (Satz 1), ein nicht eingetragenes regelt der Wortlaut nicht. -/
def lage1121 (eingetragen ersteherMussUebernehmen : Bool) : Lage1121 :=
  if ersteherMussUebernehmen then (if eingetragen then .wieDienstbarkeit else .nichtGeregelt)
  else .weichtNachAufkuendigung

/-- **Befund (§ 1121 Satz 2):** Muss der Ersteher das Bestandrecht nicht übernehmen, muss der Bestandnehmer nach gehöriger Aufkündigung weichen, eingetragen oder nicht. -/
theorem ersteher_ohne_uebernahme_weicht (e : Bool) : lage1121 e false = .weichtNachAufkuendigung := by
  cases e <;> rfl

/-- **Befund (§ 1121 Satz 1):** Ein eingetragenes Bestandrecht, das der Ersteher übernehmen muss, ist wie eine Dienstbarkeit zu behandeln. -/
theorem eingetragen_wie_dienstbarkeit : lage1121 true true = .wieDienstbarkeit := rfl

/-- **Befund (§ 1121):** Ist das Recht nicht eingetragen und muss der Ersteher es übernehmen, regelt der Wortlaut nichts (Grenzfall zum vorigen Satz). -/
theorem uneingetragen_nicht_geregelt : lage1121 false true = .nichtGeregelt := rfl

end AustrianLawLean.ABGB.BestandAufhebung
