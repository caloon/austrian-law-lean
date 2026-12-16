import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Aufwandersatz: Kostentragung, Wegfall des Rechtsschutzinteresses und Antrag (§§ 58, 59 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 58 (`NOR40148093`), § 59 (`NOR40148144`).

Zitate:
* **§ 58 VwGG:**
  * § 58 Abs 1: „Soweit die §§ 47 bis 56 nicht anderes bestimmen, hat jede Partei den ihr im Verfahren vor dem Verwaltungsgerichtshof erwachsenden Aufwand selbst zu tragen.“
  * § 58 Abs 2: „Fällt bei einer Revision oder einem Fristsetzungsantrag das Rechtsschutzinteresse nachträglich weg, so ist dies bei der Entscheidung über die Kosten nicht zu berücksichtigen; würde hiebei die Entscheidung über die Kosten einen unverhältnismäßigen Aufwand erfordern, so ist darüber nach freier Überzeugung zu entscheiden.“
* **§ 59 VwGG:**
  * § 59 Abs 1: „Aufwandersatz ist vom Verwaltungsgerichtshof auf Antrag zuzuerkennen.“
  * § 59 Abs 2 Satz 1: „Der Antrag auf Zuerkennung von Aufwandersatz ist einzubringen“
  * § 59 Abs 2 Z 1: „für Schriftsatzaufwand im Schriftsatz;“
  * § 59 Abs 2 Z 2: „für Reisekosten und Verhandlungsaufwand am Schluss der mündlichen Verhandlung;“
  * § 59 Abs 2 Z 3: „für Leistungen betreffend Kommissionsgebühren und Barauslagen binnen einer Woche nach dem Entstehen der Leistungspflicht.“
  * § 59 Abs 2 Schlussteil: „Alle Anträge sind schriftlich zu stellen und zu begründen.“
  * § 59 Abs 3 Satz 1: „Über rechtzeitig gestellte Anträge auf Zuerkennung von Aufwandersatz hat der Verwaltungsgerichtshof in dem das Verfahren abschließenden Erkenntnis bzw. Beschluss, wenn dies jedoch nicht möglich ist, mit abgesondertem Beschluss zu entscheiden.“
  * § 59 Abs 3 Satz 2: „Nicht rechtzeitig gestellte Anträge sind zurückzuweisen.“
  * § 59 Abs 3 Satz 3: „Wurde jedoch bis zur Entscheidung zumindest ein allgemeiner Antrag auf Zuerkennung von Aufwandersatz gestellt, sind die Pauschalbeträge für Schriftsatzaufwand und Verhandlungsaufwand sowie die tatsächlich entrichteten Kommissionsgebühren und die Eingabengebühr gemäß § 24a im gebührenden Ausmaß jedenfalls zuzusprechen.“
  * § 59 Abs 4 Satz 1: „In der Entscheidung über den Antrag auf Zuerkennung von Aufwandersatz hat der Verwaltungsgerichtshof eine Leistungsfrist von zwei Wochen festzusetzen.“
  * § 59 Abs 4 Satz 2: „Die Exekution dieser Entscheidungen wird von den ordentlichen Gerichten durchgeführt.“
  * § 59 Abs 4 Satz 3: „Der Verwaltungsgerichtshof hat durch seine Geschäftsstelle auf einer Ausfertigung der Entscheidung über den Aufwandersatz der anspruchsberechtigten Partei die Vollstreckbarkeit dieser Entscheidung zu bestätigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 58 643 Treffer, § 59 364 Treffer; OGH: kein Treffer; mehr als zehn: nur die ersten zehn gesichtet, im Wortlaut gelesen sind die hier genannten; VfGH nicht abgefragt). Im Modell:
* **§ 58 Abs 1, VwGH Ra 2023/05/0014, 14. 4. 2026** (`ECLI:AT:VWGH:2026:RA2023050014.L02`, Stammrechtssatz Ra 2016/09/0038): »Einen Anspruch auf Ersatz des Aufwandes, der mit der Einbringung der Revisionsbeantwortung verbunden war, sehen die §§ 47 bis 56 VwGG in Ansehung einer Partei nach § 21 Abs. 1 Z. 3 VwGG nicht vor« (dann trägt die Partei den Aufwand selbst, `selbstTragen`).
* **§ 58 Abs 2, VwGH Ro 2025/02/0001, 6. 11. 2026** (`ECLI:AT:VWGH:2026:RO2025020001.J02`): »Mangels formeller Klaglosstellung ist die Kostenentscheidung in einem solchen Fall nach § 58 Abs. 2 VwGG zu treffen und daher hypothetisch zu prüfen, ob die vorliegende Revision bei einer inhaltlichen Behandlung Erfolg gehabt hätte« (Ausgang `Weg.hypothetischePruefung`).
* **§ 58 Abs 2, VwGH Ra 2025/09/0039, 20. 8. 2026** (`ECLI:AT:VWGH:2026:RA2025090039.L02`, Stammrechtssatz Ro 2016/07/0010): »Ein Zuspruch von Aufwandersatz nach § 58 Abs. 2 VwGG setzt voraus, dass die Entscheidung hierüber keinen unverhältnismäßigen Aufwand erfordert. Ist dies nicht der Fall, so wird im Sinn der Übung der freien Überzeugung nach § 58 Abs. 2 VwGG kein Aufwandersatz zuerkannt« (Ausgang `Weg.freieUeberzeugung`, `zuerkennungNachUebung`).
* **§ 59 Abs 1, VwGH Fr 2026/01/0003, 3. 8. 2026** (`ECLI:AT:VWGH:2026:FR2026010003.F01`, Stammrechtssatz Ro 2014/03/0022): »Aufwandersatz kann gemäß dem sich aus § 59 VwGG ergebenden Antragsprinzip nur zugesprochen werden, wenn ein diesbezüglicher Antrag gestellt wird« (Ausgang `Entscheidung.keinZuspruch`).
* **§ 59 Abs 1, VwGH Ko 2026/03/0002, 18. 6. 2026** (`ECLI:AT:VWGH:2026:KO2026030002.K06`): »Damit kann ein Aufwandersatz im Rahmen des § 71 VwGG jedenfalls nur dann Platz greifen, wenn ein entsprechender Antrag auf Aufwandersatz gestellt wurde« (Kompetenzkonflikt, siehe `AustrianLawLean.VwGG.Kompetenzkonflikt`).

## Spannungen

### Wegfall des Rechtsschutzinteresses: nach dem Wortlaut „nicht zu berücksichtigen“, nach der Übung bei unverhältnismäßigem Aufwand kein Aufwandersatz
**Art:** Höchstgericht

**Wortlaut:** § 58 Abs 2: „Fällt bei einer Revision oder einem Fristsetzungsantrag das Rechtsschutzinteresse nachträglich weg, so ist dies bei der Entscheidung über die Kosten nicht zu berücksichtigen; würde hiebei die Entscheidung über die Kosten einen unverhältnismäßigen Aufwand erfordern, so ist darüber nach freier Überzeugung zu entscheiden.“ (`NOR40148093`)

**Rechtsprechung:** VwGH Ra 2025/09/0039, 20. 8. 2026 (`ECLI:AT:VWGH:2026:RA2025090039.L02`): »Ist dies nicht der Fall, so wird im Sinn der Übung der freien Überzeugung nach § 58 Abs. 2 VwGG kein Aufwandersatz zuerkannt«

**Modell:** Der Wortlaut lässt offen, wie nach freier Überzeugung zu entscheiden ist; die Übung der Rechtsprechung ist „kein Zuspruch“. Das Modell trägt beides getrennt: `Weg.freieUeberzeugung` (Wortlaut) und `zuerkennungNachUebung` (Übung, `some false`); `zuerkennung_uebung_nicht_wortlaut` zeigt, dass der Wortlaut allein nichts über den Zuspruch sagt (`none`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 59 Abs 2 Z 3 nennt Kommissionsgebühren und Barauslagen, nicht die Eingabengebühr; § 59 Abs 3 Satz 3 nennt dagegen die Eingabengebühr und die Kommissionsgebühren, nicht die Barauslagen. Das Modell folgt dem Wortlaut je Stelle: Für die Eingabengebühr gibt es keine Antragsfrist (`rechtzeitig` liefert `none`), und Barauslagen gehören nicht zu den „jedenfalls“ zuzusprechenden Beträgen (`jedenfallsZuzusprechen`).
* § 59 Abs 2 Z 3: „binnen einer Woche nach dem Entstehen der Leistungspflicht“ lässt offen, ob der Tag des Entstehens mitzählt; das Modell zählt ihn nicht mit (gleicher Wochentag eine Woche später, `woche`, Annahme).
* § 59 Abs 2 Schlussteil: Die Rechtsfolge eines nicht schriftlich gestellten oder nicht begründeten Antrags nennt der Text nicht; das Modell gibt `Entscheidung.formverletzung` aus und entscheidet nicht, ob ein Verbesserungsverfahren folgt.
* § 59 Abs 4 Satz 1: Der Beginn der Leistungsfrist von zwei Wochen ist nicht genannt; das Modell nimmt ihn als Eingabe (`leistungsfristEnde`); das Ende verschiebt sich nach § 33 Abs 2 AVG (über § 62 Abs 1 VwGG) von einem freien Tag auf den nächsten Werktag.
* § 58 Abs 2: „unverhältnismäßigen Aufwand“ ist eine Wertung (Eingabe `Wertung`, offen möglich).

## Befunde

* **Ersatz nur auf Antrag (`entscheidung_ohne_antrag`):** Ohne jeden Antrag gibt es keinen Zuspruch, auch wenn alle Voraussetzungen vorliegen.
* **Fristen je Kostenart beidseitig (`rechtzeitig_beispiele`, `rechtzeitig_woche_grenze`):** Schriftsatzaufwand nur im Schriftsatz, Reisekosten und Verhandlungsaufwand nur am Schluss der Verhandlung, Kommissionsgebühren und Barauslagen am siebten Tag noch, am achten nicht mehr.
* **Verspätet, aber ein allgemeiner Antrag liegt vor (`entscheidung_beispiele`):** Die Pauschalbeträge, die tatsächlich entrichteten Kommissionsgebühren und die Eingabengebühr gibt es jedenfalls; Reisekosten und Barauslagen nicht (`jedenfalls_nur_diese`).
* **Feststehend schlägt offen (`abs2_feststehend_schlaegt_offen`):** Fällt das Rechtsschutzinteresse nicht weg, ist § 58 Abs 2 nicht anzuwenden, gleichgültig ob der Aufwand unverhältnismäßig wäre.
* **Offen ist offen (`abs2_monoton`):** Hängt der Weg nur an der offenen Wertung „unverhältnismäßig“, ist das Ergebnis offen; entschieden bleibt entschieden.

**Annahmen:**
* Der Antragstag und der Tag des Entstehens der Leistungspflicht sind Daten (`Datum`); die Woche endet nach § 32 Abs 2 AVG am gleichen Wochentag und verschiebt sich nach § 33 Abs 2 AVG (über § 62 Abs 1 VwGG, wie in `AustrianLawLean.VwGG.Revisionsfrist.fristende`) von einem freien Tag auf den nächsten Werktag. Der Kalender der freien Tage ist eine Eingabe (`AustrianLawLean.AVG.Fristen.Kalender`); ob § 33 Abs 2 AVG auf die Antragsfrist des § 59 Abs 2 Z 3 anzuwenden ist, ist eine Rechtsfrage ohne Rechtssatz, das Modell folgt § 62 Abs 1.
* Die Art des Antrags (keiner, allgemein oder bestimmt) ist eine Tatsache, die der Aufrufer angibt; ein allgemeiner Antrag ist ein Antrag.

## Nicht modelliert

* @nicht-modelliert p59/abs4/satz2: Zuständigkeit der ordentlichen Gerichte für die Exekution; reine Zuständigkeitsvorschrift ohne Voraussetzung.
* @nicht-modelliert p59/abs4/satz3: Pflicht der Geschäftsstelle, die Vollstreckbarkeit auf der Ausfertigung zu bestätigen; Organisationsvorschrift, der Text nennt keine Folgen einer fehlenden Bestätigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58, 59 VwGG (Zuerkennung auf Antrag, Antragsfrist, Vollstreckung; Übung bei Verspätung) | `abs2_monoton`, `entscheidung_ohne_antrag`, `rechtzeitig_wochenende`, `jedenfalls_nur_diese`

namespace AustrianLawLean.VwGG.AufwandersatzAntrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender fristEndeWochen tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 58 -/

/-- Ob die Partei den Aufwand selbst trägt: soweit die §§ 47 bis 56 keinen Ersatz bestimmen.
@key p58/abs1 -/
def selbstTragen (ersatzNachDenParagraphen47bis56 : Bool) : Bool := !ersatzNachDenParagraphen47bis56

/-- Wie über die Kosten zu entscheiden ist, wenn das Rechtsschutzinteresse nachträglich wegfällt. -/
inductive Weg where
  /-- Das Rechtsschutzinteresse ist nicht weggefallen: § 58 Abs 2 gilt nicht. -/
  | nichtEinschlaegig
  /-- Der Wegfall ist nicht zu berücksichtigen; es ist hypothetisch zu prüfen, ob die Revision Erfolg gehabt hätte
  (Ro 2025/02/0001). -/
  | hypothetischePruefung
  /-- Die Entscheidung erfordert unverhältnismäßigen Aufwand: nach freier Überzeugung. -/
  | freieUeberzeugung
  /-- Ob der Aufwand unverhältnismäßig wäre, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Weg der Kostenentscheidung nach Abs 2. Feststehend schlägt offen: Ohne Wegfall des Rechtsschutzinteresses ist die
Wertung „unverhältnismäßig“ gleichgültig.
@key p58/abs2 -/
def abs2 (rechtsschutzinteresseWeggefallen : Bool) (unverhaeltnismaessig : Wertung) : Weg :=
  if !rechtsschutzinteresseWeggefallen then .nichtEinschlaegig
  else match unverhaeltnismaessig with
    | .nein => .hypothetischePruefung
    | .ja => .freieUeberzeugung
    | .offen => .offen

/-- Die Übung der Rechtsprechung nach freier Überzeugung (Ra 2025/09/0039): kein Aufwandersatz. Nur diese Stelle entscheidet über
den Zuspruch; in den anderen Fällen sagt § 58 Abs 2 nichts (`none`). -/
def zuerkennungNachUebung : Weg → Option Bool
  | .freieUeberzeugung => some false
  | _ => none

/-! ## § 59 -/

/-- Die Art des Aufwands, für die Ersatz beantragt wird. -/
inductive Kostenart where
  /-- Schriftsatzaufwand. -/
  | schriftsatz
  /-- Verhandlungsaufwand. -/
  | verhandlung
  /-- Reisekosten. -/
  | reisekosten
  /-- Kommissionsgebühren. -/
  | kommission
  /-- Barauslagen. -/
  | barauslagen
  /-- Eingabengebühr nach § 24a. -/
  | eingabengebuehr
  deriving DecidableEq, Repr

/-- Die Tatsachen zum Antrag. -/
structure Antragslage where
  /-- Der Antrag steht im Schriftsatz. -/
  imSchriftsatz : Bool
  /-- Der Antrag wurde am Schluss der mündlichen Verhandlung gestellt. -/
  amVerhandlungsschluss : Bool
  /-- Tag des Antrags. -/
  antragAm : Datum
  /-- Tag, an dem die Leistungspflicht entstand. -/
  entstandenAm : Datum
  /-- Der Antrag ist schriftlich gestellt und begründet. -/
  schriftlichBegruendet : Bool

/-- Das Ende der Woche nach dem Entstehen der Leistungspflicht: gleicher Wochentag eine Woche später (der Tag des Entstehens
zählt nicht mit; Annahme), bei einem freien Tag des Kalenders der nächste Werktag (§ 32 Abs 2, § 33 Abs 2 AVG über § 62 Abs 1). -/
def woche (k : Kalender) (entstandenAm : Datum) : Datum :=
  Datum.ofTag (fristEndeWochen k (Datum.toTag entstandenAm) 1)

/-- Ob der Antrag für die Kostenart rechtzeitig gestellt ist (Abs 2 Z 1 bis 3); `none` für die Eingabengebühr, für die Abs 2
keine Frist nennt (nicht „verspätet“).
@key p59/abs2/satz1
@key p59/abs2/z1
@key p59/abs2/z2
@key p59/abs2/z3 -/
def rechtzeitig (k : Kalender) (art : Kostenart) (l : Antragslage) : Option Bool :=
  match art with
  | .schriftsatz => some l.imSchriftsatz
  | .verhandlung | .reisekosten => some l.amVerhandlungsschluss
  | .kommission | .barauslagen => some (Datum.le l.antragAm (woche k l.entstandenAm))
  | .eingabengebuehr => none

/-- Die Kostenarten, die bei einem allgemeinen Antrag bis zur Entscheidung „jedenfalls“ zuzusprechen sind (Abs 3 Satz 3): die
Pauschalbeträge für Schriftsatz- und Verhandlungsaufwand, die tatsächlich entrichteten Kommissionsgebühren und die
Eingabengebühr; nicht Reisekosten und Barauslagen.
@key p59/abs3/satz3 -/
def jedenfallsZuzusprechen : Kostenart → Bool
  | .schriftsatz | .verhandlung | .kommission | .eingabengebuehr => true
  | .reisekosten | .barauslagen => false

/-- Die Art des gestellten Antrags auf Aufwandersatz. -/
inductive Antragsart where
  /-- Es wurde kein Antrag gestellt. -/
  | keiner
  /-- Ein allgemeiner Antrag (ohne bestimmte Kostenart), er ist ein Antrag (Abs 3 Satz 3). -/
  | allgemein
  /-- Ein bestimmter Antrag. -/
  | bestimmt
  deriving DecidableEq, Repr

/-- Das Ergebnis der Entscheidung über einen Antrag. -/
inductive Entscheidung where
  /-- Es liegt kein Antrag vor: kein Zuspruch (Antragsprinzip, Fr 2026/01/0003). -/
  | keinZuspruch
  /-- Der Antrag ist schriftlich und begründet zu stellen; die Rechtsfolge des Mangels nennt das Gesetz nicht. -/
  | formverletzung
  /-- Rechtzeitig: zu entscheiden nach den Voraussetzungen der §§ 47 bis 56. -/
  | zuEntscheiden
  /-- Verspätet, aber wegen eines allgemeinen Antrags jedenfalls im gebührenden Ausmaß zuzusprechen. -/
  | jedenfalls
  /-- Verspätet: zurückzuweisen. -/
  | zurueckweisen
  /-- Für die Eingabengebühr nennt Abs 2 keine Frist; ohne allgemeinen Antrag nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Entscheidung über einen Antrag auf Aufwandersatz der Kostenart `art`: ohne Antrag nichts (Abs 1); sonst nach der Frist
nach Abs 2: rechtzeitige Anträge sind zu entscheiden (Abs 3 Satz 1), nicht rechtzeitige zurückzuweisen (Satz 2), außer es liegt
ein allgemeiner Antrag vor und die Kostenart gehört zu den „jedenfalls“ zuzusprechenden (Satz 3).
@key p59/abs1
@key p59/abs2/s1
@key p59/abs3/satz1
@key p59/abs3/satz2 -/
def entscheidung (k : Kalender) (antrag : Antragsart) (art : Kostenart) (l : Antragslage) : Entscheidung :=
  if antrag = .keiner then .keinZuspruch
  else if !l.schriftlichBegruendet then .formverletzung
  else match rechtzeitig k art l with
    | some true => .zuEntscheiden
    | some false => if antrag = .allgemein && jedenfallsZuzusprechen art then .jedenfalls else .zurueckweisen
    | none => if antrag = .allgemein then .jedenfalls else .nichtGeregelt

/-- Die Leistungsfrist von zwei Wochen, festgesetzt in der Entscheidung; `beginn` ist der Tag, ab dem sie läuft (der Text nennt
ihn nicht). Das Ende verschiebt sich von einem freien Tag auf den nächsten Werktag (§ 33 Abs 2 AVG über § 62 Abs 1).
@key p59/abs4/satz1 -/
def leistungsfristEnde (k : Kalender) (beginn : Datum) : Datum :=
  Datum.ofTag (fristEndeWochen k (Datum.toTag beginn) 2)

/-! ## Beispiele -/

/-- Eine Antragslage zum Probieren: Antrag nicht im Schriftsatz, nicht am Verhandlungsschluss, am 10. Mai 2026, Leistungspflicht
am Montag, dem 4. Mai 2026 entstanden, schriftlich und begründet. -/
def musterLage : Antragslage :=
  { imSchriftsatz := false, amVerhandlungsschluss := false, antragAm := ⟨2026, 5, 10⟩, entstandenAm := ⟨2026, 5, 4⟩,
    schriftlichBegruendet := true }

/-- Der Kalender ohne zusätzliche freie Tage: nur Samstag und Sonntag sind frei. -/
def ohneFeiertage : Kalender := {}

/-- Beispiel (Fristen je Kostenart, beide Seiten): Die Woche ab Montag, 4. 5. endet am Montag, 11. 5.; am 11. noch rechtzeitig, am
12. nicht mehr; Schriftsatzaufwand nur im Schriftsatz; die Eingabengebühr hat keine Frist. -/
theorem rechtzeitig_beispiele :
    rechtzeitig ohneFeiertage .kommission musterLage = some true ∧
    rechtzeitig ohneFeiertage .kommission { musterLage with antragAm := ⟨2026, 5, 11⟩ } = some true ∧
    rechtzeitig ohneFeiertage .barauslagen { musterLage with antragAm := ⟨2026, 5, 12⟩ } = some false ∧
    rechtzeitig ohneFeiertage .schriftsatz { musterLage with imSchriftsatz := true } = some true ∧
    rechtzeitig ohneFeiertage .schriftsatz musterLage = some false ∧
    rechtzeitig ohneFeiertage .reisekosten { musterLage with amVerhandlungsschluss := true } = some true ∧
    rechtzeitig ohneFeiertage .verhandlung musterLage = some false ∧
    rechtzeitig ohneFeiertage .eingabengebuehr musterLage = none := by
  decide +kernel

/-- Grenzfall über den Monatswechsel: Entstanden am 28. 5., Antrag am 4. 6. noch, am 5. 6. nicht mehr. -/
theorem rechtzeitig_woche_grenze :
    rechtzeitig ohneFeiertage .kommission { musterLage with entstandenAm := ⟨2026, 5, 28⟩, antragAm := ⟨2026, 6, 4⟩ } = some true ∧
    rechtzeitig ohneFeiertage .kommission { musterLage with entstandenAm := ⟨2026, 5, 28⟩, antragAm := ⟨2026, 6, 5⟩ } = some false := by
  decide +kernel

/-- Fristende auf einem Wochenende (§ 33 Abs 2 AVG): Entstanden am Samstag, 2. 5., endet die Woche rechnerisch am Samstag, 9. 5.,
und damit am Montag, 11. 5.; der Antrag am 11. ist rechtzeitig, am 12. nicht. Ist der 11. 5. ein Feiertag im Kalender, endet sie am
12. 5. -/
theorem rechtzeitig_wochenende :
    let l : Antragslage := { musterLage with entstandenAm := ⟨2026, 5, 2⟩ }
    let frei : Kalender := { freieTage := [tagNr 2026 5 11] }
    rechtzeitig ohneFeiertage .kommission { l with antragAm := ⟨2026, 5, 9⟩ } = some true ∧
    rechtzeitig ohneFeiertage .kommission { l with antragAm := ⟨2026, 5, 11⟩ } = some true ∧
    rechtzeitig ohneFeiertage .kommission { l with antragAm := ⟨2026, 5, 12⟩ } = some false ∧
    rechtzeitig frei .kommission { l with antragAm := ⟨2026, 5, 12⟩ } = some true ∧
    rechtzeitig frei .kommission { l with antragAm := ⟨2026, 5, 13⟩ } = some false := by
  decide +kernel

/-- Beispiel (jeder Ausgang von `entscheidung`). -/
theorem entscheidung_beispiele :
    entscheidung ohneFeiertage .keiner .schriftsatz musterLage = .keinZuspruch ∧
    entscheidung ohneFeiertage .allgemein .schriftsatz { musterLage with schriftlichBegruendet := false } = .formverletzung ∧
    entscheidung ohneFeiertage .bestimmt .kommission musterLage = .zuEntscheiden ∧
    entscheidung ohneFeiertage .allgemein .schriftsatz musterLage = .jedenfalls ∧
    entscheidung ohneFeiertage .bestimmt .schriftsatz musterLage = .zurueckweisen ∧
    entscheidung ohneFeiertage .bestimmt .eingabengebuehr musterLage = .nichtGeregelt ∧
    entscheidung ohneFeiertage .allgemein .eingabengebuehr musterLage = .jedenfalls := by
  decide +kernel

/-- Beispiel (Wegfall, jeder Ausgang). -/
theorem abs2_beispiele :
    abs2 false .ja = .nichtEinschlaegig ∧ abs2 true .nein = .hypothetischePruefung ∧ abs2 true .ja = .freieUeberzeugung ∧
    abs2 true .offen = .offen := by
  decide

/-! ## Sätze -/

/-- Ohne Antrag gibt es keinen Zuspruch, für jede Kostenart und jede Lage (§ 59 Abs 1). -/
theorem entscheidung_ohne_antrag (kal : Kalender) (k : Kostenart) (l : Antragslage) :
    entscheidung kal .keiner k l = .keinZuspruch := by
  simp [entscheidung]

/-- Reisekosten und Barauslagen sind auch bei einem allgemeinen Antrag nicht „jedenfalls“ zuzusprechen; die anderen vier
Kostenarten schon (Abs 3 Satz 3). -/
theorem jedenfalls_nur_diese :
    jedenfallsZuzusprechen .reisekosten = false ∧ jedenfallsZuzusprechen .barauslagen = false ∧
    jedenfallsZuzusprechen .schriftsatz = true ∧ jedenfallsZuzusprechen .verhandlung = true ∧
    jedenfallsZuzusprechen .kommission = true ∧ jedenfallsZuzusprechen .eingabengebuehr = true := by
  decide

/-- Verspätete Reisekosten sind trotz allgemeinen Antrags zurückzuweisen. -/
theorem verspaetete_reisekosten_zurueckweisen (kal : Kalender) (l : Antragslage) (h : l.schriftlichBegruendet = true)
    (hv : l.amVerhandlungsschluss = false) : entscheidung kal .allgemein .reisekosten l = .zurueckweisen := by
  simp [entscheidung, rechtzeitig, jedenfallsZuzusprechen, h, hv]

/-- Feststehend schlägt offen: Ohne Wegfall des Rechtsschutzinteresses ist die Wertung gleichgültig. -/
theorem abs2_feststehend_schlaegt_offen (w w' : Wertung) : abs2 false w = abs2 false w' := by
  rfl

/-- Monotonie (AGENTS.md 3.2): Wird die Wertung „unverhältnismäßig“ entschieden, bleibt ein entschiedener Weg gleich. -/
theorem abs2_monoton (b : Bool) :
    letI := Verfeinerbar.flach Weg.offen
    Monoton (abs2 b) := by
  letI := Verfeinerbar.flach Weg.offen
  intro a a' h
  have h' : a = Wertung.offen ∨ a = a' := h
  show abs2 b a = Weg.offen ∨ abs2 b a = abs2 b a'
  rcases h' with h' | h'
  · subst h'
    cases b
    · exact Or.inr rfl
    · exact Or.inl rfl
  · subst h'
    exact Or.inr rfl

/-- Nur bei freier Überzeugung sagt die Übung etwas über den Zuspruch; der Wortlaut allein sagt nichts. -/
theorem zuerkennung_uebung_nicht_wortlaut :
    zuerkennungNachUebung .freieUeberzeugung = some false ∧ zuerkennungNachUebung .hypothetischePruefung = none ∧
    zuerkennungNachUebung .offen = none ∧ zuerkennungNachUebung .nichtEinschlaegig = none := by
  decide

/-- Wer den Aufwand nach den §§ 47 bis 56 ersetzt bekommt, trägt ihn nicht selbst; sonst schon (Abs 1). -/
theorem selbstTragen_beispiele : selbstTragen true = false ∧ selbstTragen false = true := by
  decide

/-- Die Leistungsfrist beträgt zwei Wochen: Das Ende ab Montag, 25. 5. ist Montag, 8. 6.; ab Sonntag, 20. 12. 2026 ist es der
rechnerische Sonntag, 3. 1. 2027 und damit der Montag, 4. 1.; mit dem Feiertag am 4. 1. der Dienstag, 5. 1. -/
theorem leistungsfrist_beispiel :
    leistungsfristEnde ohneFeiertage ⟨2026, 5, 25⟩ = ⟨2026, 6, 8⟩ ∧
    leistungsfristEnde ohneFeiertage ⟨2026, 12, 20⟩ = ⟨2027, 1, 4⟩ ∧
    leistungsfristEnde { freieTage := [tagNr 2027 1 4] } ⟨2026, 12, 20⟩ = ⟨2027, 1, 5⟩ := by
  decide +kernel

end AustrianLawLean.VwGG.AufwandersatzAntrag
