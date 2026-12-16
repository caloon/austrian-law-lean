import AustrianLawLean.Grundlagen.Wertung

/-!
# Wirkung der Ersitzung und Verjährung: Zuerkennung, Löschung, Schutz des Vertrauens auf die Bücher (§§ 1498 bis 1500 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1498 (`NOR12019247`, Überschrift „Wirkung der Ersitzung oder Verjährung“), § 1499 (`NOR12019249`), § 1500 (`NOR12019251`). Die Voraussetzungen der Ersitzung stehen im Modul `ABGB.ErsitzungVoraussetzungen`, die Zeiten in `ABGB.ErsitzungZeit`, die Verjährungsfristen im Modul `ABGB.Verjaehrung`.

Zitate:
* **§ 1498 ABGB:** „Wer eine Sache oder ein Recht ersessen hat, kann gegen den bisherigen Eigenthümer bey dem Gerichte die Zuerkennung des Eigenthumes ansuchen, und das zuerkannte Recht, wofern es einen Gegenstand der öffentlichen Bücher ausmacht, den letzteren einverleiben lassen.“
* **§ 1499 ABGB:** „Auf gleiche Art kann nach Verlauf der Verjährung der Verpflichtete die Löschung seiner in den öffentlichen Büchern eingetragenen Verbindlichkeit, oder die Nichtigerklärung des dem Berechtigten bisher zugestandenen Rechtes und der darüber ausgestellten Urkunden erwirken.“
* **§ 1500 ABGB:** „Das aus der Ersitzung oder Verjährung erworbene Recht kann aber demjenigen, welcher im Vertrauen auf die öffentlichen Bücher noch vor der Einverleibung desselben eine Sache oder ein Recht an sich gebracht hat, zu keinem Nachtheile gereichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1498 dreizehn (die ersten zehn gelesen, weitere nicht abgefragt), § 1499 keiner, § 1500 zweiundneunzig (die ersten zehn gelesen, weitere nicht abgefragt). Gelesen, hier verwendet:
* **OGH RS0011707** (`ECLI:AT:OGH0002:1981:RS0011707`, zu §§ 480, 1498, 1500): »Das Eintragungsprinzip erfährt insbesondere im Falle der Ersitzung gemäß §§ 1498, 1500 ABGB die Ausnahme, daß der Ersitzende das fragliche Recht schon nach dem Ablauf der Ersitzungszeit und nicht erst durch die Eintragung erwirbt.«
* **OGH RS0012126** (`ECLI:AT:OGH0002:1972:RS0012126`, zu § 1498): »Auf Grund eines Urteiles, das die Ersitzung einer Dienstbarkeit feststellt, kann die Einverleibung des Rechtes im öffentlichen Buch erfolgen.« **OGH RS0011310** (`ECLI:AT:OGH0002:1985:RS0011310`): »Ersitzung schafft zwar originär Eigentum, läßt aber nicht einen ersessenen Grundstreifen dem Grundstück des Ersitzers zuwachsen; der Grenzverlauf zwischen zwei Grundstücken kann nur durch einen bücherlichen Eigentumswechsel oder durch eine Berichtigung der strittigen Grenze geändert werden.« **OGH RS0034721** (`ECLI:AT:OGH0002:1988:RS0034721`): »Die Streitanmerkung nach § 70 GBG kann auch gegen den bücherlichen Nachmann des Ersitzungsgegners erwirkt werden.«
* **OGH RS0034727** (`ECLI:AT:OGH0002:1955:RS0034727`, zu §§ 1498, 1500): »Ist der Voreigentümer nicht nach § 1498 ABGB auf Zuerkennung des ersessenen Rechtes geklagt worden und war daher im Zeitpunkt des Ansuchens um Eigentumseinverleibung keine Streitanmerkung eingetragen, dann geht durch den Erwerb im Vertrauen auf das öffentliche Buch das ersessene Eigentum wieder verloren und es beginnt eine Neuersitzung zu laufen (gegenteilig zu 7 Ob 338/55).«
* **OGH RS0034776** (`ECLI:AT:OGH0002:1958:RS0034776`, zu § 1500): »Um den Liegenschaftserwerber des Schutzes des § 1500 ABGB teilhaftig werden zu lassen, ist erforderlich, dass diesem sowohl im Zeitpunkt des Erwerbsgeschäftes als auch des Ansuchens um Einverleibung die etwa vom Grundbuchsstand abweichende wahre Sachlage unbekannt war. Der redliche Erwerber wird jedoch nicht geschützt, wenn seine irrige Vorstellung auf Fahrlässigkeit beruht.« Und weiter: Eine Überprüfung des Grundbuchstandes durch eigene Nachforschungen könne vom Bucherwerber grundsätzlich nicht verlangt werden; er sei erst zur eigenen Prüfung verpflichtet, »wenn sich besondere Bedenken ergeben«.
* **OGH RS0034803** (`ECLI:AT:OGH0002:1951:RS0034803`, zu §§ 480, 481, 1500): »Eine offenkundige Dienstbarkeit, die der Erwerber einer Liegenschaft gegen sich gelten lassen muss, auch wenn sie nicht verbüchert ist, liegt vor, wenn vom dienenden Grundstück aus bei einiger Aufmerksamkeit Einrichtungen oder Vorgänge wahrgenommen werden können, die das Bestehen einer Dienstbarkeit vermuten lassen, mag auch die Ersitzungszeit noch nicht abgelaufen sein.« **OGH RS0012151** (`ECLI:AT:OGH0002:1984:RS0012151`, zu §§ 524, 1500): »Eine nicht verbücherte, nicht offenkundige Dienstbarkeit erlischt durch den gutgläubigen Erwerb des belasteten Grundstückes.« **OGH RS0011633** (`ECLI:AT:OGH0002:1955:RS0011633`): Unter den Begriff der offenkundigen Dienstbarkeit könnten »nur Grunddienstbarkeiten fallen, keineswegs aber persönliche wie das Wohnungsrecht«.
* **OGH RS0107329** (`ECLI:AT:OGH0002:1997:RS0107329`, zu § 1500): Indizien für ein Wegerecht könnten den Anstoß für die Erkundungspflicht verstärken; »Ob eine Erkundigungspflicht besteht, ist eine Frage des Einzelfalls.«
Zu § 1499 fand die Abfrage keinen Treffer.

## Spannungen

### Der Wortlaut des § 1500 schützt das Vertrauen auf die Bücher ohne Einschränkung, nach der Rechtsprechung nicht bei offenkundiger Dienstbarkeit oder fahrlässiger Unkenntnis
**Art:** Einschränkung

**Wortlaut:** § 1500 „Das aus der Ersitzung oder Verjährung erworbene Recht kann aber demjenigen, welcher im Vertrauen auf die öffentlichen Bücher noch vor der Einverleibung desselben eine Sache oder ein Recht an sich gebracht hat, zu keinem Nachtheile gereichen.“ (`NOR12019251`): Der Wortlaut nennt Vertrauen und Erwerb vor der Einverleibung, weitere Voraussetzungen nicht.

**Rechtsprechung:** OGH RS0034803 (`ECLI:AT:OGH0002:1951:RS0034803`): Eine offenkundige Dienstbarkeit müsse der Erwerber auch dann gegen sich gelten lassen, wenn sie nicht verbüchert ist. OGH RS0034776 (`ECLI:AT:OGH0002:1958:RS0034776`): Der Schutz setze voraus, dass die wahre Sachlage sowohl beim Erwerbsgeschäft als auch beim Ansuchen um Einverleibung unbekannt war; wer fahrlässig irrt, werde nicht geschützt.

**Modell:** `LesartVertrauen` führt beide: Nach `wortlaut` genügt die Unkenntnis beim Erwerbsgeschäft, nach `rechtsprechung` müssen die Unkenntnis auch beim Ansuchen vorliegen und weder Fahrlässigkeit noch Offenkundigkeit gegeben sein. Die Lesarten weichen genau dort ab, wo der Erwerber beim Erwerbsgeschäft unkundig war, das Recht aber noch nicht einverleibt ist und eine der weiteren Bedingungen nicht vorliegt (`lesarten_weichen_ab_gdw`, `offenkundig_nicht_geschuetzt`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1498 sagt, wer ersessen hat, „kann … die Zuerkennung des Eigenthumes ansuchen“. Ob das Eigentum schon mit dem Ablauf der Ersitzungszeit oder erst mit der Zuerkennung entsteht, sagt der Wortlaut nicht; RS0011707 verneint den Erwerb erst durch Eintragung (»schon nach dem Ablauf der Ersitzungszeit«). Das Modell folgt dem Rechtssatz (`eigentum_ohne_eintragung`); ob die Zuerkennung durch Urteil feststellend oder gestaltend wirkt, ist hier nicht geprüft.
* § 1499 sagt „auf gleiche Art“ nach „Verlauf der Verjährung“; ob der Verpflichtete sich auf die Verjährung berufen muss (Einrede), sagt § 1499 nicht. § 1499 enthält keine Fristen; das Modell nimmt die Verjährung als Tatsache (`verjaehrt`).
* § 1500 nennt „noch vor der Einverleibung desselben“; ob „desselben“ das ersessene Recht meint (so das Modell) oder die Sache, sagt der Wortlaut nicht; RS0034727 spricht vom Zeitpunkt des Ansuchens um Eigentumseinverleibung bei fehlender Streitanmerkung.
* Wann die Streitanmerkung den Dritten bindet, sagt RS0034727 nur im Fall ihres Fehlens (dann geht das ersessene Eigentum verloren und eine Neuersitzung beginnt); das Modell gibt für den Fall mit Streitanmerkung `nichtErfasst` zurück.

## Befunde

* **Erwerb ohne Eintragung (`eigentum_ohne_eintragung`, `einverleibung_nur_bei_buechern`, `einverleibung_gdw`):** Wer ersessen hat, hat das Recht, ob eingetragen oder nicht; die Einverleibung kann nur bei einem Gegenstand der öffentlichen Bücher erwirkt werden, und nur, solange das Recht noch nicht eingetragen ist.
* **Löschung (`loeschung_gdw`):** Der Verpflichtete kann die Löschung genau dann erwirken, wenn die Verjährung verstrichen ist und die Verbindlichkeit eingetragen ist.
* **Vertrauen (`lesarten_weichen_ab_gdw`, `offenkundig_nicht_geschuetzt`, `schutz_nur_vor_einverleibung`):** Die Lesarten weichen nur ab, wenn zusätzliche Bedingungen der Rechtsprechung verletzt sind; nach der Einverleibung des ersessenen Rechts schützt § 1500 nie.
* **Folge (`ohne_streitanmerkung_geht_verloren`, `mit_streitanmerkung_nicht_erfasst`):** Fehlt die Streitanmerkung, geht das ersessene Recht gegenüber dem geschützten Erwerber verloren (RS0034727); mit Streitanmerkung gibt das Modell keine Aussage.
* **Nicht-Leerheit:** Die Beispiele `beispiel_gutglaeubig` und `beispiel_offenkundig` erreichen alle drei Ausgänge von `folge`.

**Annahmen:** (1) Alle Angaben sind Tatsachen als Eingabe (keine Voreinstellungen): Unkenntnis beim Erwerbsgeschäft und beim Ansuchen, Fahrlässigkeit, Offenkundigkeit, Einverleibung, Streitanmerkung. (2) „Nicht geschützt“ heißt im Modell, dass das ersessene Recht gegen den Dritten wirkt (Umkehrschluss aus § 1500; RS0012151: Eine nicht verbücherte, nicht offenkundige Dienstbarkeit erlischt durch den gutgläubigen Erwerb). (3) Ob die Erkundigungspflicht besteht (RS0107329), ist Einzelfall und in `fahrlaessig` enthalten.

## Nicht modelliert

* § 1498: Klageformulierung und Zuerkennungsurteil (RS0034725, RS0012126); der Grenzverlauf (RS0011310); die Streitanmerkung selbst (§ 70 GBG, RS0034721).
* § 1499: die Fristen der Verjährung (Modul `ABGB.Verjaehrung`); die Nichtigerklärung von Urkunden.
* § 1500: der Begriff der offenkundigen Dienstbarkeit im Einzelnen (RS0011633: nur Grunddienstbarkeiten); die weiteren 82 Treffer zu § 1500 (nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1498–1500 ABGB, OGH RS0034803, RS0034776, RS0011707 | `eigentum_ohne_eintragung`, `einverleibung_nur_bei_buechern`, `einverleibung_gdw`, `loeschung_gdw`, `schutz_nur_vor_einverleibung`, `offenkundig_nicht_geschuetzt`, `lesarten_weichen_ab_gdw`, `ohne_streitanmerkung_geht_verloren`

namespace AustrianLawLean.ABGB.ErsitzungWirkung

/-! ## Erwerb und Löschung (§§ 1498, 1499) -/

/-- Die Lage nach der Ersitzung. Keine Voreinstellungen. -/
structure Ersitzung where
  /-- Die Ersitzung ist vollendet: Voraussetzungen und Zeit liegen vor. -/
  vollendet : Bool
  /-- Der Gegenstand ist ein Gegenstand der öffentlichen Bücher. -/
  gegenstandDerBuecher : Bool
  /-- Das Recht ist bereits im öffentlichen Buch eingetragen. -/
  eingetragen : Bool
  deriving DecidableEq, Repr

/-- § 1498 und RS0011707: Der Ersitzende hat das Recht mit Ablauf der Ersitzungszeit, nicht erst durch die Eintragung. -/
def rechtErworben (e : Ersitzung) : Bool := e.vollendet

/-- § 1498: Die Einverleibung kann erwirkt werden, wenn ersessen wurde, das Recht ein Gegenstand der öffentlichen Bücher ist und es
    noch nicht eingetragen ist. -/
def einverleibungErwirkbar (e : Ersitzung) : Bool := e.vollendet && e.gegenstandDerBuecher && !e.eingetragen

/-- § 1499: Nach Verlauf der Verjährung kann der Verpflichtete die Löschung seiner eingetragenen Verbindlichkeit erwirken. -/
def loeschungErwirkbar (verjaehrt eingetragen : Bool) : Bool := verjaehrt && eingetragen

/-- **Befund (RS0011707):** Das Recht besteht nach der Ersitzung unabhängig davon, ob es eingetragen ist. -/
theorem eigentum_ohne_eintragung (g : Bool) (ein : Bool) :
    rechtErworben ⟨true, g, ein⟩ = true ∧ rechtErworben ⟨false, g, ein⟩ = false := by
  simp [rechtErworben]

/-- **Befund (§ 1498):** Die Einverleibung kommt nur in Betracht, wenn ersessen wurde und das Recht ein Gegenstand der Bücher ist. -/
theorem einverleibung_nur_bei_buechern (e : Ersitzung) (h : einverleibungErwirkbar e = true) :
    e.vollendet = true ∧ e.gegenstandDerBuecher = true := by
  obtain ⟨a, b, c⟩ := e
  cases a <;> cases b <;> cases c <;> simp_all [einverleibungErwirkbar]

/-- **Befund (§ 1498):** Die Einverleibung ist genau dann erwirkbar, wenn ersessen wurde, das Recht ein Gegenstand der Bücher ist und es noch nicht eingetragen ist. -/
theorem einverleibung_gdw (e : Ersitzung) :
    einverleibungErwirkbar e = true ↔ (e.vollendet = true ∧ e.gegenstandDerBuecher = true ∧ e.eingetragen = false) := by
  obtain ⟨a, b, c⟩ := e
  cases a <;> cases b <;> cases c <;> simp [einverleibungErwirkbar]

/-- **Befund (§ 1499):** Die Löschung ist genau dann erwirkbar, wenn verjährt und eingetragen ist. -/
theorem loeschung_gdw (v e : Bool) : loeschungErwirkbar v e = true ↔ (v = true ∧ e = true) := by
  cases v <;> cases e <;> simp [loeschungErwirkbar]

/-! ## Schutz des Vertrauens auf die Bücher (§ 1500) -/

/-- Tatsachen des Erwerbs durch einen Dritten. Keine Voreinstellungen. -/
structure Dritter where
  /-- Dem Erwerber war die vom Grundbuchsstand abweichende wahre Sachlage beim Erwerbsgeschäft unbekannt (Vertrauen auf die Bücher). -/
  unkundigBeiErwerb : Bool
  /-- Dasselbe beim Ansuchen um Einverleibung (RS0034776). -/
  unkundigBeiAnsuchen : Bool
  /-- Die Unkenntnis beruht auf Fahrlässigkeit, etwa weil besondere Bedenken nicht geprüft wurden (RS0034776, RS0107329). -/
  fahrlaessig : Bool
  /-- Es liegt eine offenkundige Dienstbarkeit vor (RS0034803). -/
  offenkundig : Bool
  /-- Das ersessene Recht ist bereits einverleibt (der Erwerb liegt nicht „noch vor der Einverleibung desselben“). -/
  rechtSchonEinverleibt : Bool
  /-- Im Zeitpunkt des Ansuchens ist eine Streitanmerkung eingetragen (RS0034727). -/
  streitanmerkung : Bool
  deriving DecidableEq, Repr

/-- Lesarten zu „im Vertrauen auf die öffentlichen Bücher“ (§ 1500, Spannung im Dateikopf). -/
inductive LesartVertrauen where
  /-- Nur die Unkenntnis beim Erwerbsgeschäft. -/
  | wortlaut
  /-- Unkenntnis beim Erwerbsgeschäft und beim Ansuchen, nicht fahrlässig, nicht offenkundig (RS0034776, RS0034803). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Vertrauen des Erwerbers nach der Lesart. -/
def vertraut (l : LesartVertrauen) (d : Dritter) : Bool :=
  d.unkundigBeiErwerb &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => d.unkundigBeiAnsuchen && !d.fahrlaessig && !d.offenkundig)

/-- § 1500: Der Erwerber ist geschützt, wenn er im Vertrauen auf die Bücher noch vor der Einverleibung des ersessenen Rechts erworben hat. -/
def geschuetzt (l : LesartVertrauen) (d : Dritter) : Bool := !d.rechtSchonEinverleibt && vertraut l d

/-- Folge für das ersessene Recht gegenüber dem Dritten. -/
inductive Folge where
  /-- Das ersessene Recht geht verloren, eine Neuersitzung beginnt (RS0034727, ohne Streitanmerkung). -/
  | gehtVerloren
  /-- Das ersessene Recht wirkt gegen den Dritten (Umkehrschluss aus § 1500). -/
  | wirktGegenDritten
  /-- Das Modell trifft keine Aussage (geschützter Erwerber, aber Streitanmerkung eingetragen). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1500 und RS0034727: Folge des Erwerbs durch den Dritten. -/
def folge (l : LesartVertrauen) (d : Dritter) : Folge :=
  if geschuetzt l d then (if d.streitanmerkung then .nichtErfasst else .gehtVerloren) else .wirktGegenDritten

/-- **Befund (§ 1500):** Nach der Einverleibung des ersessenen Rechts schützt § 1500 den Erwerber nie. -/
theorem schutz_nur_vor_einverleibung (l : LesartVertrauen) (d : Dritter) (h : d.rechtSchonEinverleibt = true) :
    geschuetzt l d = false := by
  simp [geschuetzt, h]

/-- **Befund (Spannung zu § 1500, RS0034803):** Eine offenkundige Dienstbarkeit schützt den Erwerber nach der Rechtsprechung nicht, nach dem
    Wortlaut bei Unkenntnis schon. -/
theorem offenkundig_nicht_geschuetzt (d : Dritter) (ho : d.offenkundig = true) :
    geschuetzt .rechtsprechung d = false := by
  simp [geschuetzt, vertraut, ho]

/-- **Befund (Spannung zu § 1500):** Die Lesarten weichen genau ab, wenn das Recht noch nicht einverleibt ist, der Erwerber beim Erwerb unkundig
    war und zusätzlich beim Ansuchen kundig ist, fahrlässig war oder die Dienstbarkeit offenkundig ist. -/
theorem lesarten_weichen_ab_gdw (d : Dritter) :
    geschuetzt .wortlaut d ≠ geschuetzt .rechtsprechung d ↔
      (d.rechtSchonEinverleibt = false ∧ d.unkundigBeiErwerb = true ∧
        (d.unkundigBeiAnsuchen = false ∨ d.fahrlaessig = true ∨ d.offenkundig = true)) := by
  obtain ⟨a, b, c, e, f, g⟩ := d
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> simp [geschuetzt, vertraut]

/-- **Befund (RS0034727):** Ist der Dritte geschützt und fehlt die Streitanmerkung, geht das ersessene Recht verloren. -/
theorem ohne_streitanmerkung_geht_verloren (l : LesartVertrauen) (d : Dritter) (hs : geschuetzt l d = true)
    (ha : d.streitanmerkung = false) : folge l d = .gehtVerloren := by
  simp [folge, hs, ha]

/-- **Befund (RS0034727):** Mit Streitanmerkung trifft das Modell keine Aussage. -/
theorem mit_streitanmerkung_nicht_erfasst (l : LesartVertrauen) (d : Dritter) (hs : geschuetzt l d = true)
    (ha : d.streitanmerkung = true) : folge l d = .nichtErfasst := by
  simp [folge, hs, ha]

/-- Ein gutgläubiger Erwerber ohne Streitanmerkung (Muster). -/
def beispielGutglaeubig : Dritter :=
  { unkundigBeiErwerb := true, unkundigBeiAnsuchen := true, fahrlaessig := false, offenkundig := false,
    rechtSchonEinverleibt := false, streitanmerkung := false }

/-- Ein Erwerber, dem eine offenkundige Dienstbarkeit hätte auffallen müssen (Muster). -/
def beispielOffenkundig : Dritter := { beispielGutglaeubig with offenkundig := true }

/-- **Nicht-Leerheit:** Alle drei Ausgänge von `folge` und der Unterschied der Lesarten kommen vor. -/
theorem folge_beispiele :
    folge .rechtsprechung beispielGutglaeubig = .gehtVerloren ∧
    folge .rechtsprechung { beispielGutglaeubig with streitanmerkung := true } = .nichtErfasst ∧
    folge .rechtsprechung beispielOffenkundig = .wirktGegenDritten ∧
    folge .wortlaut beispielOffenkundig = .gehtVerloren := by decide

end AustrianLawLean.ABGB.ErsitzungWirkung
