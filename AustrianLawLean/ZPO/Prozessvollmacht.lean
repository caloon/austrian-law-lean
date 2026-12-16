import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Prozessvollmacht: Nachweis, Umfang, Beschränkung (§§ 30 bis 33 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 30 (`NOR40192651`), § 31 (`NOR40030162`), § 32 (`NOR12020163`), § 33 (`NOR12020164`).

Dieses Modul bildet die Prozessvollmacht nach den §§ 30 bis 33 ZPO ab.

Zitate:
* **§ 30 ZPO:**
  * § 30 Abs 1 Satz 1: „Bevollmächtigte haben bei der ersten von ihnen in einer Streitsache vorgenommenen Prozeßhandlung ihre Bevollmächtigung durch eine Urkunde (Vollmacht) darzutun, welche in Urschrift oder in beglaubigter Abschrift vorzulegen ist und bei Gericht zurückbehalten werden kann.“
  * § 30 Abs 1 Satz 2: „Geschieht dies mit einer Privaturkunde und entstehen gegen deren Echtheit Bedenken, so kann das Gericht auf Antrag oder von Amts wegen eine gerichtliche oder notarielle Beglaubigung der Unterschrift anordnen; diese Anordnung kann durch ein Rechtsmittel nicht angefochten werden.“
  * § 30 Abs 2: „Schreitet ein Rechtsanwalt oder Notar ein, so ersetzt die Berufung auf die ihm erteilte Bevollmächtigung deren urkundlichen Nachweis.“
  * § 30 Abs 2a: „Schreitet ein Kinder- und Jugendhilfeträger als gesetzlicher Vertreter des Kindes ein, so ist Abs. 2 sinngemäß anzuwenden.“
  * § 30 Abs 3: „Die Erklärung über die ertheilte Bevollmächtigung kann vor Bezirksgerichten, wenn die Partei bei einer in der Streitsache anberaumten Tagsatzung mit dem Bevollmächtigten persönlich vor Gericht erscheint, auch zu gerichtlichem Protokoll aufgenommen werden.“
* **§ 31 ZPO:**
  * § 31 Abs 1 Satz 1: „Die einem Rechtsanwalt ertheilte Vollmacht zur Processführung (Processvollmacht) ermächtigt kraft Gesetzes:“
  * § 31 Abs 1 Z 1 Satz 1: „zur Anbringung und Empfangnahme der Klage und zu allen den Rechtsstreit betreffenden Processhandlungen, einschließlich derjenigen, welche durch eine Widerklage, durch eine Wiederaufnahme des Verfahrens, durch den Antrag auf einstweilige Verfügungen, oder durch eine im Sinne des §.“
  * § 31 Abs 1 Z 1 Satz 2: „16 erfolgende Klageführung veranlasst werden;“
  * § 31 Abs 1 Z 2: „zum Abschlusse von Vergleichen über den Gegenstand des Rechtsstreites, zu Anerkenntnissen der vom Gegner behaupteten Ansprüche, sowie zu Verzichtleistungen auf die von der bevollmächtigenden Partei geltend gemachten Ansprüche;“
  * § 31 Abs 1 Z 3: „zur Einleitung der Execution wider den Processgegner, zur Vornahme aller im Executionsverfahren auf Seiten des Executionsführers vorkommenden Handlungen und zur Erwirkung des Sicherungsverfahrens;“
  * § 31 Abs 1 Z 4: „zur Empfangnahme der von dem Processgegner zu erstattenden Processkosten.“
  * § 31 Abs 2 Satz 1: „Der Rechtsanwalt kann die ihm erteilte Prozeßvollmacht für einzelne Akte oder Abschnitte des Verfahrens an einen anderen Rechtsanwalt übertragen.“
  * § 31 Abs 2 Satz 2: „Inwiefern der Rechtsanwalt berechtigt ist, sich durch einen Rechtsanwaltsanwärter vertreten zu lassen, regelt die Rechtsanwaltsordnung.“
  * § 31 Abs 3 Satz 1: „Der Rechtsanwalt kann sich ferner bei den im Zwangsvollstreckungsverfahren vorkommenden Vollzugshandlungen, Tagsatzungen und Einvernehmungen durch einen bei ihm angestellten vertretungsbefugten Kanzleibeamten vertreten lassen.“
  * § 31 Abs 3 Satz 2: „Die Vertretungsbefugnis wird vom Ausschusse der Rechtsanwaltskammer auf Antrag des Rechtsanwalts durch Ausfertigung einer Beglaubigungsurkunde gewährt.“
  * § 31 Abs 3 Satz 3: „Sie kann vom Ausschusse jederzeit zurückgenommen werden.“
* **§ 32 ZPO:**
  * § 32 Satz 1: „Eine Beschränkung des gesetzlichen Umfanges der Processvollmacht hat, auch wenn sie in der Urkunde ausgedrückt ist, dem Gegner gegenüber nur insoweit rechtliche Wirkung, als die Beschränkung die im §.“
  * § 32 Satz 2: „31, Z 2 und 3, bezeichneten Befugnisse betrifft und dem Gegner besonders bekannt gegeben wurde.“
* **§ 33 ZPO:**
  * § 33 Abs 1: „Personen, welche nicht Rechtsanwälte sind, kann die Partei entweder eine Processvollmacht ertheilen, oder sie kann dieselben auch nur für einzelne bestimmte Processhandlungen bevollmächtigen.“
  * § 33 Abs 2: „Umfang, Wirkung und Dauer der Processvollmacht sind nach den Bestimmungen dieses Gesetzes, Umfang, Wirkung und Dauer einer Vollmacht zu einzelnen Processhandlungen aber, sofern im folgenden nichts anderes angeordnet ist, nach dem Inhalte dieser Vollmacht und nach den Vorschriften des bürgerlichen Rechtes zu beurtheilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen; nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Treffer: § 30 (64), § 31 (68), § 32 (9), § 33 (9).
* **§ 30, OGH RS0035830** (`ECLI:AT:OGH0002:1993:RS0035830`): »Wenn ein Rechtsanwalt oder Notar als Bevollmächtigter einschreitet, ersetzt die Berufung auf die ihm erteilte Bevollmächtigung deren urkundlichen Nachweis (§ 30 Abs 2 ZPO), nicht jedoch die Erteilung einer Vollmacht.« Die Berufung des Rechtsanwalts auf die Bevollmächtigung ersetzt den urkundlichen Nachweis (§ 30 Abs 2), nicht die Erteilung; das Modell: `vollmachtsnachweis`.
* **§ 30, OGH RS0035835** (`ECLI:AT:OGH0002:1984:RS0035835`): »Aus § 30 Abs 2 ZPO ergibt sich, dass dem Rechtsanwalt oder Notar grundsätzlich vertraut wird, wenn er ein Vollmachtsverhältnis behauptet. Dieses Vertrauen erstreckt sich im allgemeinen auch darauf, dass die Bevollmächtigung von einer hiezu befugten Person erteilt wurde.« Dem Rechtsanwalt oder Notar wird grundsätzlich vertraut.
* **§ 30, OGH RS0035833** (`ECLI:AT:OGH0002:1984:RS0035833`): »Der erleichterte Vollmachtsnachweis des § 30 Abs 2 ZPO befreit das Gericht zwar nicht von der Prüfung, ob tatsächlich Prozessvollmacht erteilt wurde, wenn sich aus der Aktenlage oder aus Gerichtsnotorietät Zweifel gegen eine solche Vollmachtserteilung ergeben. Es muss sich hier jedoch um konkrete Zweifel handeln.« Das Gericht prüft bei konkreten Zweifeln dennoch; das Modell kennt diese Zweifel als Wertung nicht.
* **§ 30, OGH RS0035627** (`ECLI:AT:OGH0002:1975:RS0035627`): »Den Mangel der Vollmacht hat das Gericht in jeder Lage des Rechtsstreites von Amts wegen zu berücksichtigen. Die damit vorgeschriebene Prüfung der Vollmacht hat sich allerdings auf den in § 30 ZPO enthaltenen Vollmachtsnachweis zu beschränken.« Der Mangel der Vollmacht ist in jeder Lage von Amts wegen zu berücksichtigen; die Prüfung beschränkt sich auf den Nachweis nach § 30.
* **§ 31, OGH RS0035997** (`ECLI:AT:OGH0002:1969:RS0035997`): »Gemäß § 31 Abs 1 Z 3 ZPO ermächtigt die einem Rechtsanwalt zur Prozeßführung erteilte Vollmacht auch zur Einleitung der Exekution gegen den Prozeßgegner.« Die Vollmacht des Rechtsanwalts ermächtigt zur Einleitung der Exekution gegen den Prozessgegner (§ 31 Abs 1 Z 3); das Modell: `ermaechtigtKraftGesetzes`.
* **§ 31, OGH RS0123209** (`ECLI:AT:OGH0002:2007:RS0123209`): »Die Berufung auf die erteilte Vollmacht gemäß § 8 Abs 1 RAO ersetzt die Vollmachtsurkunde nur hinsichtlich der in dieser Gesetzesstelle genannten Vertretungshandlungen. Hiezu gehört zum Beispiel nicht die Empfangnahme von Geld.« Die Berufung auf die Vollmacht nach § 8 Abs 1 RAO ersetzt die Urkunde nur hinsichtlich der dort genannten Handlungen (nicht Empfangnahme von Geld).
* **§ 31, OGH RS0133046** (`ECLI:AT:OGH0002:2019:RS0133046`): »Auch der Verfahrenshilfeanwalt kann sich eines Substituten bedienen, dem er einzelne Akte oder Abschnitte des Verfahrens, ja sogar die gesamte Prozessführung, übertragen kann.« Auch der Verfahrenshilfeanwalt darf einen Substituten bestellen; das Modell: `Uebertragung`.
* **§ 31, OGH RS0115976** (`ECLI:AT:OGH0002:2002:RS0115976`): »Auch der im Rahmen der Verfahrenshilfe beigegebene Rechtsanwalt darf sich eines Substituten bedienen.« Dasselbe zur Zustellung an den Verfahrenshelfer.
* **§ 32, OGH RS0035893** (`ECLI:AT:OGH0002:1975:RS0035893`): »Eine nach Inhalt und Form ordnungsgemäße Prozessvollmacht berechtigt den Bevollmächtigten zu allen in der Zivilprozessordnung vorgesehenen Vertretungsverhandlungen unabhängig davon, ob sie mit den erhaltenen Aufträgen im Innenverhältnis übereinstimmen.« Die ordnungsgemäße Prozessvollmacht berechtigt zu allen Vertretungshandlungen unabhängig vom Innenverhältnis.
* **§ 32, OGH RS0016257** (`ECLI:AT:OGH0002:1975:RS0016257`): »Die nach Inhalt und Form ordnungsgemäß ausgestellte Prozessvollmacht kann nur im Innenverhältnis, nicht aber mit Wirkung dem Gericht oder dem Prozessgegner gegenüber etwa wegen Irrtums mit Wirkung« Anfechtung nur im Innenverhältnis.
* **§ 32, OGH RS0035621** (`ECLI:AT:OGH0002:1988:RS0035621`): »Nur der inhaltlichen, nicht auch der zeitlichen Beschränkung steht § 32 ZPO entgegen.« Nur der inhaltlichen, nicht der zeitlichen Beschränkung steht § 32 entgegen; das Modell: `beschraenkungWirktGegenueber`.
* **§ 32, OGH RS0035623** (`ECLI:AT:OGH0002:1986:RS0035623`): »Für die Mitteilung genügt es, wenn sie mündlich oder außergerichtlich schriftlich erfolgt.« Die Mitteilung kann mündlich oder außergerichtlich schriftlich erfolgen.
* **§ 32, OGH RS0035915** (`ECLI:AT:OGH0002:1976:RS0035915`): »Eine Beschränkung der Formalvollmacht nach § 31 Z 1 ZPO im Außenverhältnis ist nur im Rahmen des § 32 ZPO möglich.« Beschränkung der Formalvollmacht im Außenverhältnis nur im Rahmen des § 32.
* **§ 33, OGH RS0019681** (`ECLI:AT:OGH0002:1972:RS0019681`): »Auch eine juristische Person kann eine ihr erteilte Vollmacht annehmen und die im Rahmen dieser Vollmacht und der gegebenen Ermächtigung erforderlichen Maßnahmen treffen.« Auch eine juristische Person kann Vollmacht annehmen und einen Rechtsanwalt bestellen (§ 33).
* **gelesen, nicht verwertet** (§§ 30 bis 33): RS0035626 (Bevollmächtigung ausländischer Rechtsanwälte).

## Spannungen

### Beschränkung der Prozessvollmacht: zeitliche Beschränkung
**Art:** Einschränkung

**Wortlaut:** § 32 Satz 1 ZPO: Eine Beschränkung „des gesetzlichen Umfanges der Processvollmacht“ hat dem Gegner gegenüber nur insoweit Wirkung, als sie die in § 31 Z 2 und 3 bezeichneten Befugnisse betrifft und ihm besonders bekannt gegeben wurde (`NOR12020163`).

**Rechtsprechung:** OGH RS0035621: Nur der inhaltlichen, nicht auch der zeitlichen Beschränkung steht § 32 ZPO entgegen.

**Modell:** `beschraenkungWirktGegenueber` bildet den Wortlaut des gesetzlichen Umfangs ab; für `anderes` (auch eine zeitliche Begrenzung) liefert es `BeschraenkungWirkung.nichtGeregelt`, nicht `BeschraenkungWirkung.ausgeschlossen`. Die zeitliche Begrenzung der Vollmacht selbst (§ 36) ist nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 31 Abs 3 „im Zwangsvollstreckungsverfahren“: Das Modell liest die Wendung so, dass sie alle drei Verfahrensarten deckt (`kanzleibeamterVertritt`, ein Bool-Parameter für das Zwangsvollstreckungsverfahren).
* § 30 Abs 1 Satz 2: Ob das Gericht eine Beglaubigung der Unterschrift anordnen darf („kann“: Befugnis), hängt bei einer Privaturkunde von Bedenken gegen die Echtheit ab (Wertung, `beglaubigungAnordnenBefugt`); das Rechtsmittel gegen die Anordnung regelt `beglaubigungsanordnungRechtsmittel`.
* § 33 Abs 1 und 2: Die Wahl des maßgeblichen Rechts (`massgeblichesRecht`) hängt von der Vollmachtsart ab; sonst nichts geregelt.

## Befunde

* **Nachweis (`nachweis_erste_handlung`, `nachweis_spaetere_handlung`, `nachweis_protokoll_vor_bezirksgericht`, `beglaubigung_beispiele`):** Bei der ersten Handlung ist die Vollmacht nachzuweisen, beim Rechtsanwalt genügt die Berufung.
* **Ermächtigung kraft Gesetzes (`ermaechtigung_beispiele`, `uebertragung_beispiele`):** Die Prozessvollmacht eines Rechtsanwalts ermächtigt kraft Gesetzes zu den in § 31 Abs 1 Z 1 bis 4 genannten Befugnissen (`ermaechtigung_beispiele`); die Übertragung auf einen anderen Rechtsanwalt für einzelne Akte oder Abschnitte ist eine eigene Befugnis nach Abs 2 (`uebertragung_beispiele`).
* **Kanzleibeamter (`kanzleibeamter_beispiele`, `kanzleibeamter_voraussetzungen`):** Der Kanzleibeamte darf in den Fällen des § 31 Abs 3 vertreten.
* **Beschränkung (`beschraenkung_beispiele`, `nur_z2_z3_beschraenkbar`):** Eine Beschränkung des gesetzlichen Umfangs wirkt dem Gegner gegenüber nur insoweit, als sie Z 2 oder 3 betrifft und besonders bekannt gegeben wurde (notwendige Bedingung: sonst `ausgeschlossen`, sonst `nichtAusgeschlossen`, für Befugnisse über den gesetzlichen Umfang hinaus `nichtGeregelt`).
* **Erteilung (`erteilbar_beispiele`, `erteilbar_art_unerheblich`, `massgeblich_beispiele`).

**Annahmen:**
* Alle Tatsachen sind Eingaben; Beispieleingaben (`musterBeamter`) sind keine Voreinstellungen.
* `Ausgang` wie in `Prozessfaehigkeit`.

## Mutationstest

`tools/mutiere.py`: 53 Mutanten, 44 gültig, 44 getötet, 0 überlebt, 9 ungültig. Sätze ohne brechenden Mutanten (2 von 14: `ermaechtigung_beispiele`, `erteilbar_art_unerheblich`). Es gibt keinen Überlebenden; die vier ersten Überlebenden in `inZ2OderZ3` bricht seit der Ergänzung der Satz `z2_z3_befugnisse`. Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `ermaechtigtKraftGesetzes`.

## Nicht modelliert

* @nicht-modelliert 10001699/p31/abs2/satz2: Der Satz überlässt der Rechtsanwaltsordnung (RAO), inwiefern sich der Rechtsanwalt durch einen Rechtsanwaltsanwärter vertreten lassen darf; die Regel steht nicht in der ZPO und ist hier nicht zu rechnen.
* Die zeitliche Beschränkung der Vollmacht, die Substitutionsvollmacht im Einzelnen und die Prüfung des Gerichts bei konkreten Zweifeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30 bis 33 ZPO, OGH RS0035621 | `nachweis_erste_handlung`, `kanzleibeamter_voraussetzungen`, `nur_z2_z3_beschraenkbar`, `erteilbar_art_unerheblich`

namespace AustrianLawLean.ZPO.Prozessvollmacht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Der Nachweis der Vollmacht (§ 30) -/

/-- Wer als Bevollmächtigter oder Vertreter einschreitet. -/
inductive Einschreiter where
  | rechtsanwalt
  | notar
  /-- Ein Kinder- und Jugendhilfeträger als gesetzlicher Vertreter des Kindes. -/
  | kinderUndJugendhilfetraeger
  /-- Jeder andere Bevollmächtigte. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wie ist die Bevollmächtigung nachzuweisen? -/
inductive Vollmachtsnachweis where
  /-- Durch eine Urkunde (Vollmacht) in Urschrift oder beglaubigter Abschrift, die bei Gericht zurückbehalten werden kann. -/
  | urkunde
  /-- Die Berufung auf die erteilte Bevollmächtigung ersetzt den urkundlichen Nachweis. -/
  | berufungGenuegt
  /-- Urkunde oder Erklärung zu gerichtlichem Protokoll (vor Bezirksgerichten bei persönlichem Erscheinen der Partei in der Tagsatzung). -/
  | urkundeOderProtokoll
  /-- Bei dieser (nicht ersten) Prozesshandlung ordnet § 30 keinen Nachweis an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Nachweis der Vollmacht bei der Prozesshandlung.
    * @key p30/abs1/satz1
    Bei der ersten vom Bevollmächtigten in einer Streitsache vorgenommenen Prozesshandlung durch Urkunde.
    * @key p30/abs2
    Rechtsanwalt oder Notar: Die Berufung auf die Bevollmächtigung ersetzt den urkundlichen Nachweis.
    * @key p30/abs2a
    Ein Kinder- und Jugendhilfeträger als gesetzlicher Vertreter des Kindes: Abs 2 sinngemäß.
    * @key p30/abs3
    Vor Bezirksgerichten kann die Erklärung über die erteilte Bevollmächtigung auch zu gerichtlichem Protokoll aufgenommen
      werden, wenn die Partei bei einer in der Streitsache anberaumten Tagsatzung mit dem Bevollmächtigten persönlich vor Gericht erscheint. -/
def vollmachtsnachweis (e : Einschreiter) (ersteProzesshandlung bezirksgericht parteiMitBevollmaechtigtemInTagsatzung : Bool) :
    Vollmachtsnachweis :=
  if !ersteProzesshandlung then .nichtGeregelt
  else match e with
    | .rechtsanwalt => .berufungGenuegt
    | .notar => .berufungGenuegt
    | .kinderUndJugendhilfetraeger => .berufungGenuegt
    | .anderer => if bezirksgericht && parteiMitBevollmaechtigtemInTagsatzung then .urkundeOderProtokoll else .urkunde

/-- Kann das Gericht eine gerichtliche oder notarielle Beglaubigung der Unterschrift anordnen? Wenn die Vollmacht mit einer Privaturkunde
    dargetan wird und gegen deren Echtheit Bedenken (Wertung) entstehen; auf Antrag oder von Amts wegen („kann“: Befugnis).
    @key p30/abs1/satz2 (Anordnung) -/
def beglaubigungAnordnenBefugt (privaturkunde : Bool) (bedenkenGegenEchtheit : Wertung) : Ausgang :=
  if privaturkunde then Ausgang.ausWertung bedenkenGegenEchtheit else .nichtGeregelt

/-- Ist die Anordnung der Beglaubigung durch ein Rechtsmittel anfechtbar? Nein.
    @key p30/abs1/satz2 (Rechtsmittel) -/
def beglaubigungsanordnungRechtsmittel (anordnungErgangen : Bool) : Ausgang :=
  if anordnungErgangen then .ausgeschlossen else .nichtGeregelt

theorem nachweis_erste_handlung :
    vollmachtsnachweis .anderer true false false = .urkunde ∧ vollmachtsnachweis .rechtsanwalt true false false = .berufungGenuegt ∧
    vollmachtsnachweis .notar true false false = .berufungGenuegt ∧
    vollmachtsnachweis .kinderUndJugendhilfetraeger true false false = .berufungGenuegt := by decide

theorem nachweis_spaetere_handlung (e : Einschreiter) (b p : Bool) : vollmachtsnachweis e false b p = .nichtGeregelt := by
  cases e <;> rfl

theorem nachweis_protokoll_vor_bezirksgericht :
    vollmachtsnachweis .anderer true true true = .urkundeOderProtokoll ∧ vollmachtsnachweis .anderer true true false = .urkunde ∧
    vollmachtsnachweis .anderer true false true = .urkunde := by decide

theorem beglaubigung_beispiele :
    beglaubigungAnordnenBefugt true .ja = .besteht ∧ beglaubigungAnordnenBefugt true .nein = .nichtGeregelt ∧
    beglaubigungAnordnenBefugt true .offen = .offen ∧ beglaubigungAnordnenBefugt false .ja = .nichtGeregelt ∧
    beglaubigungAnordnenBefugt false .offen = .nichtGeregelt ∧ beglaubigungsanordnungRechtsmittel true = .ausgeschlossen ∧
    beglaubigungsanordnungRechtsmittel false = .nichtGeregelt := by decide

/-! ## Der Umfang der Prozessvollmacht des Rechtsanwalts (§ 31) -/

/-- Die Prozesshandlungen und Befugnisse, die § 31 Abs 1 nennt, und alle anderen. -/
inductive Befugnis where
  /-- Z 1: Anbringung und Empfangnahme der Klage und alle den Rechtsstreit betreffenden Prozesshandlungen. -/
  | klageUndProzesshandlungen
  /-- Z 1: Prozesshandlungen, die durch eine Widerklage veranlasst werden. -/
  | widerklage
  /-- Z 1: Prozesshandlungen, die durch eine Wiederaufnahme des Verfahrens veranlasst werden. -/
  | wiederaufnahme
  /-- Z 1: Prozesshandlungen, die durch den Antrag auf einstweilige Verfügungen veranlasst werden. -/
  | einstweiligeVerfuegung
  /-- Z 1: Prozesshandlungen, die durch eine Klageführung nach § 16 (Hauptintervention) veranlasst werden. -/
  | hauptintervention
  /-- Z 2: Abschluss von Vergleichen über den Gegenstand des Rechtsstreits. -/
  | vergleich
  /-- Z 2: Anerkenntnisse der vom Gegner behaupteten Ansprüche. -/
  | anerkenntnis
  /-- Z 2: Verzichtleistungen auf die von der Partei geltend gemachten Ansprüche. -/
  | verzicht
  /-- Z 3: Einleitung der Exekution wider den Prozessgegner. -/
  | exekutionEinleiten
  /-- Z 3: alle im Exekutionsverfahren auf Seiten des Exekutionsführers vorkommenden Handlungen. -/
  | exekutionshandlungen
  /-- Z 3: Erwirkung des Sicherungsverfahrens. -/
  | sicherungsverfahren
  /-- Z 4: Empfangnahme der vom Prozessgegner zu erstattenden Prozesskosten. -/
  | kostenEmpfangen
  /-- Jede andere Befugnis. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ermächtigt die einem Rechtsanwalt erteilte Prozessvollmacht kraft Gesetzes zu der Befugnis? Für die in Z 1 bis 4 genannten (`besteht`);
    für andere sagt Abs 1 nichts (kein Umkehrschluss: sie können ausdrücklich eingeräumt sein). Zu RS0035893 (eine ordnungsgemäße Vollmacht berechtigt zu allen Vertretungshandlungen
    unabhängig vom Innenverhältnis) und RS0035915 (Beschränkung der Formalvollmacht im Außenverhältnis nur im Rahmen des § 32): Die Rechtssätze sagen
    nicht, dass die Aufzählung Gericht und Gegner „bindet“; das Modell stützt sich nicht auf diese Übertragung (sie wäre eine Analogie).
    * @key p31/abs1/satz1
    * @key p31/abs1/z1/satz1-2
    * @key p31/abs1/z2
    * @key p31/abs1/z3
    * @key p31/abs1/z4 -/
def ermaechtigtKraftGesetzes (b : Befugnis) : Ausgang :=
  match b with
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- Gehört die Befugnis zu Z 2 oder Z 3 des § 31 Abs 1 (Vergleich, Anerkenntnis, Verzicht, Exekution, Sicherungsverfahren)? -/
def inZ2OderZ3 (b : Befugnis) : Bool :=
  match b with
  | .vergleich => true
  | .anerkenntnis => true
  | .verzicht => true
  | .exekutionEinleiten => true
  | .exekutionshandlungen => true
  | .sicherungsverfahren => true
  | _ => false

/-- Der Umfang der Übertragung der Prozessvollmacht an einen anderen Rechtsanwalt. -/
inductive Uebertragung where
  | einzelneAkteOderAbschnitte
  | gesamteProzessfuehrung
  deriving DecidableEq, Repr

/-- Kann der Rechtsanwalt die Prozessvollmacht übertragen? „Für einzelne Akte oder Abschnitte des Verfahrens an einen anderen Rechtsanwalt“
    (Befugnis, „kann“). Die Übertragung der gesamten Prozessführung regelt der Wortlaut nicht. Für den im Rahmen der Verfahrenshilfe
    beigegebenen Rechtsanwalt hat der OGH entschieden, dass er sogar die gesamte Prozessführung auf einen Substituten übertragen kann
    (RS0133046); darauf stützt sich dieses Modell nicht.
    @key p31/abs2/satz1 -/
def uebertragungBefugt (anAnderenRechtsanwalt : Bool) (u : Uebertragung) : Ausgang :=
  if anAnderenRechtsanwalt then
    (match u with
      | .einzelneAkteOderAbschnitte => .besteht
      | .gesamteProzessfuehrung => .nichtGeregelt)
  else .nichtGeregelt

/-- Ein vertretungsbefugter Kanzleibeamter des Rechtsanwalts. -/
structure Kanzleibeamter where
  /-- Er ist beim Rechtsanwalt angestellt. -/
  beimRechtsanwaltAngestellt : Bool
  /-- Der Ausschuss der Rechtsanwaltskammer hat auf Antrag des Rechtsanwalts die Vertretungsbefugnis durch Ausfertigung einer
      Beglaubigungsurkunde gewährt (Satz 2). -/
  beglaubigungsurkundeAusgefertigt : Bool
  /-- Der Ausschuss hat die Vertretungsbefugnis zurückgenommen (Satz 3: „jederzeit“). -/
  zurueckgenommen : Bool

/-- Die Handlungen, bei denen sich der Rechtsanwalt durch einen Kanzleibeamten vertreten lassen kann. -/
inductive Handlungsart where
  | vollzugshandlung
  | tagsatzung
  | einvernehmung
  | andere
  deriving DecidableEq, Repr

/-- Kann sich der Rechtsanwalt durch den Kanzleibeamten vertreten lassen? Bei den im Zwangsvollstreckungsverfahren vorkommenden
    Vollzugshandlungen, Tagsatzungen und Einvernehmungen, wenn der Kanzleibeamte angestellt und vertretungsbefugt (Beglaubigungsurkunde, nicht
    zurückgenommen) ist. Das Wort „Zwangsvollstreckungsverfahren“ ist auf alle drei Handlungsarten bezogen gelesen. Sonst regelt Abs 3 nichts.
    * @key p31/abs3/satz1
    * @key p31/abs3/satz2
    * @key p31/abs3/satz3 -/
def kanzleibeamterVertritt (k : Kanzleibeamter) (imZwangsvollstreckungsverfahren : Bool) (a : Handlungsart) : Ausgang :=
  if k.beimRechtsanwaltAngestellt && k.beglaubigungsurkundeAusgefertigt && !k.zurueckgenommen && imZwangsvollstreckungsverfahren
    && a != .andere
  then .besteht else .nichtGeregelt

theorem ermaechtigung_beispiele :
    ermaechtigtKraftGesetzes .klageUndProzesshandlungen = .besteht ∧ ermaechtigtKraftGesetzes .widerklage = .besteht ∧
    ermaechtigtKraftGesetzes .wiederaufnahme = .besteht ∧ ermaechtigtKraftGesetzes .einstweiligeVerfuegung = .besteht ∧
    ermaechtigtKraftGesetzes .hauptintervention = .besteht ∧ ermaechtigtKraftGesetzes .vergleich = .besteht ∧
    ermaechtigtKraftGesetzes .anerkenntnis = .besteht ∧ ermaechtigtKraftGesetzes .verzicht = .besteht ∧
    ermaechtigtKraftGesetzes .exekutionEinleiten = .besteht ∧ ermaechtigtKraftGesetzes .exekutionshandlungen = .besteht ∧
    ermaechtigtKraftGesetzes .sicherungsverfahren = .besteht ∧ ermaechtigtKraftGesetzes .kostenEmpfangen = .besteht ∧
    ermaechtigtKraftGesetzes .anderes = .nichtGeregelt := by decide

theorem uebertragung_beispiele :
    uebertragungBefugt true .einzelneAkteOderAbschnitte = .besteht ∧ uebertragungBefugt true .gesamteProzessfuehrung = .nichtGeregelt ∧
    uebertragungBefugt false .einzelneAkteOderAbschnitte = .nichtGeregelt := by decide

/-- Muster: ein angestellter, befugter, nicht zurückgenommener Kanzleibeamter. -/
def musterBeamter : Kanzleibeamter :=
  { beimRechtsanwaltAngestellt := true, beglaubigungsurkundeAusgefertigt := true, zurueckgenommen := false }

theorem kanzleibeamter_beispiele :
    kanzleibeamterVertritt musterBeamter true .vollzugshandlung = .besteht ∧ kanzleibeamterVertritt musterBeamter true .tagsatzung = .besteht ∧
    kanzleibeamterVertritt musterBeamter true .einvernehmung = .besteht ∧ kanzleibeamterVertritt musterBeamter true .andere = .nichtGeregelt ∧
    kanzleibeamterVertritt musterBeamter false .tagsatzung = .nichtGeregelt := by decide

theorem kanzleibeamter_voraussetzungen :
    kanzleibeamterVertritt { musterBeamter with beimRechtsanwaltAngestellt := false } true .tagsatzung = .nichtGeregelt ∧
    kanzleibeamterVertritt { musterBeamter with beglaubigungsurkundeAusgefertigt := false } true .tagsatzung = .nichtGeregelt ∧
    kanzleibeamterVertritt { musterBeamter with zurueckgenommen := true } true .tagsatzung = .nichtGeregelt := by decide

/-! ## Beschränkung der Vollmacht (§ 32) -/

/-- Das Ergebnis zu § 32: Eine Beschränkung des gesetzlichen Umfangs der Vollmacht wirkt dem Gegner gegenüber nicht (`ausgeschlossen`), sie ist
    nicht ausgeschlossen (`nichtAusgeschlossen`: die Bedingungen von § 32 sind erfüllt, mehr sagt „nur insoweit“ nicht), oder § 32 sagt nichts
    dazu (`nichtGeregelt`). -/
inductive BeschraenkungWirkung where
  | ausgeschlossen
  | nichtAusgeschlossen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wirkt eine Beschränkung des gesetzlichen Umfangs der Prozessvollmacht dem Gegner gegenüber? „Nur insoweit“, als sie die in § 31 Abs 1
    Z 2 und 3 bezeichneten Befugnisse betrifft und dem Gegner besonders bekannt gegeben wurde, auch wenn sie in der Urkunde ausgedrückt ist: Das
    ist eine notwendige Bedingung. Betrifft sie Z 1 oder Z 4, oder fehlt die besondere Bekanntgabe, wirkt sie nicht (`ausgeschlossen`); sonst ist
    sie nicht ausgeschlossen (`nichtAusgeschlossen`), ohne dass § 32 die Wirkung anordnet. Für Befugnisse über den gesetzlichen Umfang hinaus
    (`anderes`) sagt § 32 nichts (`nichtGeregelt`; zeitliche Beschränkung: siehe Spannungen, RS0035621).
    * @key p32/t1/satz1
    * @key p32/t1/satz2 -/
def beschraenkungWirktGegenueber (b : Befugnis) (besondersBekanntGegeben : Bool) : BeschraenkungWirkung :=
  match b with
  | .anderes => .nichtGeregelt
  | _ => if inZ2OderZ3 b && besondersBekanntGegeben then .nichtAusgeschlossen else .ausgeschlossen

theorem beschraenkung_beispiele :
    beschraenkungWirktGegenueber .vergleich true = .nichtAusgeschlossen ∧ beschraenkungWirktGegenueber .vergleich false = .ausgeschlossen ∧
    beschraenkungWirktGegenueber .exekutionEinleiten true = .nichtAusgeschlossen ∧
    beschraenkungWirktGegenueber .klageUndProzesshandlungen true = .ausgeschlossen ∧
    beschraenkungWirktGegenueber .kostenEmpfangen true = .ausgeschlossen ∧
    beschraenkungWirktGegenueber .anderes true = .nichtGeregelt ∧ beschraenkungWirktGegenueber .anderes false = .nichtGeregelt := by decide

/-- Z 2 und Z 3 sind genau die sechs Befugnisse Vergleich, Anerkenntnis, Verzicht, Exekution einleiten, Exekutionshandlungen und
    Sicherungsverfahren. Die Befugnisse der Z 1 und Z 4 sind nicht beschränkbar. -/
theorem nur_z2_z3_beschraenkbar (b : Befugnis) (h : inZ2OderZ3 b = false) (hb : b ≠ .anderes) (k : Bool) :
    beschraenkungWirktGegenueber b k = .ausgeschlossen := by
  cases b <;> simp_all [beschraenkungWirktGegenueber]

/-! ## Vollmacht an Personen, die nicht Rechtsanwälte sind (§ 33) -/

/-- Die Arten der Vollmacht. -/
inductive Vollmachtsart where
  | prozessvollmacht
  | einzelvollmacht
  deriving DecidableEq, Repr

/-- Welches Recht bestimmt Umfang, Wirkung und Dauer der Vollmacht? -/
inductive Massgeblich where
  /-- Die Bestimmungen der ZPO. -/
  | zpo
  /-- Der Inhalt der Vollmacht und die Vorschriften des bürgerlichen Rechts. -/
  | inhaltUndBuergerlichesRecht
  /-- Eine folgende Bestimmung ordnet etwas anderes an. -/
  | folgendeBestimmung
  deriving DecidableEq, Repr

/-- Kann die Partei Personen, die nicht Rechtsanwälte sind, diese Vollmacht erteilen? Eine Prozessvollmacht oder eine Vollmacht nur für einzelne
    bestimmte Prozesshandlungen. Für Rechtsanwälte regelt Abs 1 nichts (§ 31).
    @key p33/abs1 -/
def vollmachtErteilbar (istRechtsanwalt : Bool) (_v : Vollmachtsart) : Ausgang :=
  if istRechtsanwalt then .nichtGeregelt else .besteht

/-- Umfang, Wirkung und Dauer der Prozessvollmacht beurteilen sich nach der ZPO, die einer Vollmacht zu einzelnen Prozesshandlungen aber,
    sofern im Folgenden nichts anderes angeordnet ist, nach dem Inhalt der Vollmacht und den Vorschriften des bürgerlichen Rechts.
    @key p33/abs2 -/
def massgeblichesRecht (v : Vollmachtsart) (folgendeBestimmungOrdnetAnderesAn : Bool) : Massgeblich :=
  match v with
  | .prozessvollmacht => .zpo
  | .einzelvollmacht => if folgendeBestimmungOrdnetAnderesAn then .folgendeBestimmung else .inhaltUndBuergerlichesRecht

theorem erteilbar_beispiele :
    vollmachtErteilbar false .prozessvollmacht = .besteht ∧ vollmachtErteilbar false .einzelvollmacht = .besteht ∧
    vollmachtErteilbar true .prozessvollmacht = .nichtGeregelt := by decide

/-- Für beide Vollmachtsarten gilt dasselbe (die Art ist für die Erteilbarkeit unerheblich). -/
theorem erteilbar_art_unerheblich (r : Bool) (v v' : Vollmachtsart) : vollmachtErteilbar r v = vollmachtErteilbar r v' := rfl

theorem massgeblich_beispiele :
    massgeblichesRecht .prozessvollmacht false = .zpo ∧ massgeblichesRecht .prozessvollmacht true = .zpo ∧
    massgeblichesRecht .einzelvollmacht false = .inhaltUndBuergerlichesRecht ∧
    massgeblichesRecht .einzelvollmacht true = .folgendeBestimmung := by decide

/-- Genau die Befugnisse der Z 2 und Z 3 (Vergleich, Anerkenntnis, Verzicht, Einleitung und Handlungen der Exekution, Sicherungsverfahren) sind
    es im Sinn des § 32; Z 1 und Z 4 und andere nicht. -/
theorem z2_z3_befugnisse :
    inZ2OderZ3 .vergleich = true ∧ inZ2OderZ3 .anerkenntnis = true ∧ inZ2OderZ3 .verzicht = true ∧
    inZ2OderZ3 .exekutionEinleiten = true ∧ inZ2OderZ3 .exekutionshandlungen = true ∧ inZ2OderZ3 .sicherungsverfahren = true ∧
    inZ2OderZ3 .klageUndProzesshandlungen = false ∧ inZ2OderZ3 .widerklage = false ∧ inZ2OderZ3 .wiederaufnahme = false ∧
    inZ2OderZ3 .einstweiligeVerfuegung = false ∧ inZ2OderZ3 .hauptintervention = false ∧ inZ2OderZ3 .kostenEmpfangen = false ∧
    inZ2OderZ3 .anderes = false := by decide

end AustrianLawLean.ZPO.Prozessvollmacht
