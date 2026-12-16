import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Staatsfeindliche Verbindungen und Bewegungen, religiös motivierte extremistische Verbindung, Herabwürdigung des Staates (§§ 246, 247, 247a, 247b, 248 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 246 (`NOR40173720`), § 247 (`NOR12029796`), § 247a (`NOR40194055`), § 247b (`NOR40235985`), § 248 (`NOR40173721`).

Das Modul prüft die staatsfeindliche Verbindung (§ 246) mit ihrer Tätigen Reue (§ 247), die staatsfeindliche Bewegung (§ 247a) und die religiös motivierte extremistische
Verbindung (§ 247b), die gleich gebaut sind und eine Prüfung teilen, und die Herabwürdigung des Staates und seiner Symbole (§ 248). „Tatbestand nicht erfüllt“ ist nie
„straflos“; die Subsidiarität (§ 247a Abs 4, § 247b Abs 4), der Rückzug (Abs 5) und die Tätige Reue (§ 247) sind eigene Ausgänge nach dem Tatbestand.
Der Hochverrat steht in `StGB.Hochverrat`, die Nötigung von Staatsorganen in `StGB.AngriffeStaatsorgane`.

Zitate:
* **§ 246 StGB:** Abs 1: „Wer eine Verbindung gründet, deren wenn auch nicht ausschließlicher Zweck es ist, auf gesetzwidrige Weise die Unabhängigkeit, die in der Verfassung festgelegte Staatsform oder eine verfassungsmäßige Einrichtung der Republik Österreich oder eines ihrer Bundesländer zu erschüttern, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ Abs 2: „Ebenso ist zu bestrafen, wer sich in einer solchen Verbindung führend betätigt, für sie Mitglieder wirbt oder sie mit Geldmitteln oder sonst in erheblicher Weise unterstützt.“ Abs 3: „Wer an einer solchen Verbindung sonst teilnimmt oder sie auf eine andere als die im Abs. 2 bezeichnete Weise unterstützt, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“
* **§ 247 StGB:** „Nach § 246 ist nicht zu bestrafen, wer freiwillig, bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, alles, was ihm von der Verbindung und ihren Plänen bekannt ist, zu einer Zeit, da es noch geheim ist, einer solchen Behörde aufdeckt.“
* **§ 247a StGB:** Abs 1: „Wer eine staatsfeindliche Bewegung gründet oder sich in einer solchen führend betätigt, ist, wenn er oder ein anderer Teilnehmer eine ernstzunehmende Handlung ausgeführt oder zu ihr beigetragen hat, in der sich die staatsfeindliche Ausrichtung eindeutig manifestiert, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ Abs 2: „Wer an einer solchen Bewegung mit dem Vorsatz teilnimmt, dadurch die Begehung von staatsfeindlichen Handlungen zu fördern, oder sie mit erheblichen Geldmitteln oder sonst in erheblicher Weise unterstützt, ist unter der Bedingung des Abs. 1 mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 3: „Eine staatsfeindliche Bewegung ist eine Gruppe vieler Menschen, die darauf ausgerichtet ist, die Hoheitsrechte der Republik Österreich (Bund, Länder, Gemeinden oder sonstige Selbstverwaltung) rundweg abzulehnen oder sich fortgesetzt die Ausübung solcher oder behaupteter Hoheitsrechte selbst anzumaßen, und deren Zweck es ist, fortgesetzt auf eine Weise, durch die sich die staatsfeindliche Ausrichtung eindeutig manifestiert, gesetzwidrig die Vollziehung von Gesetzen, Verordnungen oder sonstigen hoheitlichen Entscheidungen der Behörden zu verhindern oder die angemaßten oder behaupteten Hoheitsrechte durchzusetzen.“ Abs 4: „Der Täter ist nach Abs. 1 und 2 nicht zu bestrafen, wenn die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“ Abs 5: „Nach Abs. 1 und 2 ist nicht zu bestrafen, wer sich freiwillig und bevor die Behörde von seinem Verschulden erfahren hat, aus der Bewegung in einer Weise zurückzieht, die eindeutig zu erkennen gibt, dass die staatsfeindliche Ausrichtung nicht mehr unterstützt wird.“
* **§ 247b StGB:** Abs 1: „Wer eine religiös motivierte extremistische Verbindung gründet oder sich in einer solchen führend betätigt, ist, wenn er oder ein anderer Teilnehmer eine ernstzunehmende gesetzwidrige Handlung ausgeführt oder zu ihr beigetragen hat, in der sich die religiös motivierte extremistische Ausrichtung eindeutig manifestiert, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ Abs 2: „Wer an einer solchen Verbindung mit dem Vorsatz teilnimmt, dadurch die Begehung von religiös motivierten extremistischen Handlungen zu fördern, oder sie mit erheblichen Geldmitteln oder sonst in erheblicher Weise unterstützt, ist unter der Bedingung des Abs. 1 mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 3: „Eine religiös motivierte extremistische Verbindung ist eine solche, die fortgesetzt auf gesetzwidrige Art und Weise die wesentlichen Elemente der demokratischen rechtsstaatlichen Grundordnung der Republik durch eine ausschließlich religiös begründete Gesellschafts- und Staatsordnung zu ersetzen versucht, indem sie die Vollziehung von Gesetzen, Verordnungen oder sonstigen hoheitlichen Entscheidungen zu verhindern oder sich religiös begründete Hoheitsrechte anzumaßen oder solche Rechte durchzusetzen versucht.“ Abs 4: „Der Täter ist nach Abs. 1 und 2 nicht zu bestrafen, wenn die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“ Abs 5: „Nach Abs. 1 und 2 ist nicht zu bestrafen, wer sich freiwillig und bevor die Behörde von seinem Verschulden erfahren hat, aus der Verbindung in einer Weise zurückzieht, die eindeutig zu erkennen gibt, dass die religiös motivierte extremistische Ausrichtung nicht mehr unterstützt wird.“
* **§ 248 StGB:** Abs 1: „Wer auf eine Art, daß die Tat einer breiten Öffentlichkeit bekannt wird, in gehässiger Weise die Republik Österreich oder eines ihrer Bundesländer beschimpft oder verächtlich macht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“ Abs 2: „Wer in der im Abs. 1 bezeichneten Art in gehässiger Weise eine aus einem öffentlichen Anlaß oder bei einer allgemein zugänglichen Veranstaltung gezeigte Fahne der Republik Österreich oder eines ihrer Bundesländer, ein von einer österreichischen Behörde angebrachtes Hoheitszeichen, die Bundeshymne oder eine Landeshymne beschimpft, verächtlich macht oder sonst herabwürdigt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 246 (5 Treffer), § 247 (0), § 247a (0), § 247b (0), § 248 (2); alle gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut:
* § 246, OGH **RS0124166** (`ECLI:AT:OGH0002:2008:RS0124166`, 13Os83/08t; 13Os39/09y; 12Os106/15b; 12Os146/15k; 12Os114/16f; 14Os112/16a; 14Os40/18s; 11Os9/20p; 12Os86/20v (12Os87/20s; 12Os88/20p); 14Os135/20i; 12Os41/21b; 12Os151/21d; 12Os147/21s; 15Ns100/21f; 15Os37/22p; 12Os112/22w; 12Os29/25v (12Os30/25s); 14Os23/25a; 2025-06-12): »Beitragshandlungen sind hinsichtlich jeder Vereinigung und Organisation als tatbestandliche Handlungseinheit zusammenzufassen.« Einordnung: Beitragshandlungen werden hinsichtlich jeder Vereinigung als tatbestandliche Handlungseinheit zusammengefasst. Zählung von Taten ist nicht modelliert; das Modell prüft eine Handlung.
* § 246, OGH **RS0088004** (`ECLI:AT:OGH0002:1987:RS0088004`, 12Os177/86; 11Os44/00 (11Os45/00); 11Os163/03; 14Os33/20i; 14Os135/20i; 15Os24/22a; 2022-03-25): »Wesentliches Merkmal einer Verbindung im Sinn des § 12 Abs 3 Z 2 (und Abs 4) SGG ist der Zusammenschluss einer größeren, etwa mit mindestens 10 Personen anzunehmenden Zahl von Menschen zur Errichtung eines bestimmten Zwecks, nämlich der Begehung von strafbaren Handlungen nach § 12 Abs 1 SGG. Eine derartige Verbindung muss auf eine gewisse Dauer ausgerichtet sein und eine mehr oder minder ausgestattete Organisation aufweisen, um das damit angestrebte Ziel erreichen zu können.« Einordnung: Gelesen, zu § 12 SGG (Suchtgift), nicht zu § 246: Eine Verbindung braucht dort etwa zehn Personen, Dauer und Organisation. Die Übertragung auf § 246 wäre eine Analogie; das Modell führt „Verbindung“ als Wertung des Aufrufers (Feld verbindung) und übernimmt keine Mindestzahl.
* § 246, OGH **RS0120361** (`ECLI:AT:OGH0002:2005:RS0120361`, 11Os126/05x; 14Os121/17a; 15Os92/21z; 2021-10-20): »In einer Verbindung betätigt sich führend, wer anderen Mitgliedern gegenüber anordnungsbefugt ist, wobei die Weisungskompetenz nicht umfassend sein muss, sondern auch auf einen Teilbereich beschränkt sein kann, sofern dieser in Relation zum Gesamtgefüge als maßgebend einzustufen ist.« Einordnung: Führend betätigt sich, wer anderen Mitgliedern gegenüber anordnungsbefugt ist, auch in einem Teilbereich, wenn er in Relation zum Gesamtgefüge maßgebend ist. Der Rechtssatz steht im RIS bei § 246 Abs 2; das Modell führt es als Wertung im Konstruktor Beteiligung.fuehrend (für §§ 247a, 247b als Analogie).
* § 246, OGH **RS0079735** (`ECLI:AT:OGH0002:1994:RS0079735`, 13Os4/94; 1994-06-21): »Der Inhalt des Rechtsbegriffes der "Verbindung" deckt sich keineswegs mit der nach allgemeiner Vorstellung ihm zugeordneten Bedeutung.« Einordnung: Der Rechtsbegriff „Verbindung“ deckt sich nicht mit der allgemeinen Vorstellung. Das Modell entscheidet den Begriff nicht (Wertung verbindung).
* § 246, OGH **RS0103923** (`ECLI:AT:AUSL000:1991:RS0103923`, 2StR376/91; 1991-11-22): »Die Entnahme von Geld aus einem Bankautomaten mit Hilfe einer gefälschten Codekarte ist nicht als Diebstahl oder Unterschlagung, sondern als Computerbetrug strafbar. Veröff: JR 1993,512« Einordnung: Gelesen und gestrichen: Entscheidung eines deutschen Gerichts zum Bankautomaten (Computerbetrug), ohne Bezug zu § 246.
* § 248, OGH **RS0073166** (`ECLI:AT:OGH0002:1988:RS0073166`, 13Os121/87; 1988-01-21): »Der Umstand, daß sich der Angeklagte als "Dichter" bezeichnet, indiziert noch kein künstlerisches Schaffen in bezug auf - nach § 248 Abs 2 StGB - inkriminierte Textstellen eines Buchs, das infolge seiner vorwiegenden Tendenz nicht als Kunstwerk, sondern als ein Instrument der politischen Agitation zu beurteilen ist, und gibt demnach kein Tatsachensubstrat für eine Zusatzfrage nach dem Rechtfertigungsgrund der Ausübung der Kunst (Art 17 a StGG) ab.« Einordnung: Die Selbstbezeichnung als „Dichter“ zeigt noch kein künstlerisches Schaffen; ob Kunst vorliegt, ist Frage des Rechtfertigungsgrundes nach Art 17a StGG. Das Modell führt die Kunst als Wertung des Aufrufers (Feld kunst) und entscheidet sie nicht.
* § 248, OGH **RS0095680** (`ECLI:AT:OGH0002:1988:RS0095680`, 13Os121/87; 1988-01-21): »§ 243 Abs 2 StGB zählt zu den geschützten Staatssymbolen ausdrücklich die Bundeshymne. Auf welche Art und Weise ein bestimmter Text samt Melodie zur Hymne geworden ist, ist strafrechtlich ohne Bedeutung.« Einordnung: Zu den geschützten Staatssymbolen zählt ausdrücklich die Bundeshymne; wie ein Text zur Hymne wurde, ist strafrechtlich ohne Bedeutung. Der Rechtssatz nennt „§ 243 Abs 2“, das geltende Gesetz hat die Hymne in § 248 Abs 2; der Rechtssatz ist im RIS bei § 248 verknüpft und wird hier auf § 248 Abs 2 gelesen. Das Modell fragt nicht, wie die Hymne zur Hymne wurde (`hymne_herkunft_ohne_bedeutung`).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **Verhältnis von § 246 Abs 2 zu Abs 3:** Abs 3 erfasst, wer die Verbindung „auf eine andere als die im Abs. 2 bezeichnete Weise“ unterstützt; Abs 2 nennt die Unterstützung „mit Geldmitteln oder sonst in erheblicher Weise“. Das Modell trennt entsprechend die erhebliche (Abs 2) von der sonstigen (Abs 3) Unterstützung; die Grenze der Erheblichkeit zieht der Aufrufer durch die Wahl des Konstruktors.
* **Tätige Reue und die späteren Tatbestände:** § 247 nennt nur § 246. Für die staatsfeindliche Bewegung und die religiös motivierte extremistische Verbindung gibt es eigene Rückzugsregeln (Abs 5). Das Modell wendet § 247 nur auf § 246 an (`reue247_nur_246`).
* **Abs 4 und Abs 5 zugleich:** Sind sowohl die Subsidiarität (strengere Strafe nach anderer Bestimmung) als auch der Rückzug erfüllt, sagt der Wortlaut nichts über die Reihenfolge. Das Modell gibt die Subsidiarität aus (`abs4_vor_abs5`); beide führen dazu, dass nach Abs 1 und 2 nicht zu bestrafen ist.
* **Beschimpfung des Staates (§ 248 Abs 1):** „auf eine Art, daß die Tat einer breiten Öffentlichkeit bekannt wird“ und „in gehässiger Weise“ sind Wertungen des Aufrufers; für Abs 2 gilt beides ebenfalls („in der im Abs. 1 bezeichneten Art in gehässiger Weise“).

## Befunde

* **Gründen und führend Betätigen, Werben und erhebliche Unterstützung haben den hohen Rahmen (`p246_beispiele`):** § 246 Abs 1 und 2 sechs Monate bis fünf Jahre; Abs 3 (sonst teilnehmen, sonst unterstützen) bis zu einem Jahr oder 720 Tagessätze. Die Verbindung ist eine Wertung (RS0079735).
* **Tätige Reue nur bei Aufdecken von allem, vor Kenntnis der Behörde, solange geheim (`reue247_alle_bedingungen`):** Fehlt eine Bedingung, ist nichts aufgehoben; ist die Freiwilligkeit offen, ist die Aufhebung offen.
* **Bewegung braucht die Bedingung des Abs 1 für beide Beteiligungsformen (`p247a_beispiele`):** Gründen und führende Betätigung: bis zu zwei Jahren; Teilnehmen mit Förderungsvorsatz und erhebliche Unterstützung: bis zu einem Jahr oder 720 Tagessätze „unter der Bedingung des Abs 1“; ohne die ausgeführte, ernstzunehmende, sich eindeutig manifestierende Handlung (drei getrennte Wertungen) gibt es keinen Tatbestand.
* **Religiös motivierte Verbindung verlangt eine gesetzwidrige Handlung (`p247b_beispiele`, `religioes_verlangt_gesetzwidrig`):** Bei § 247b Abs 1 muss die ernstzunehmende Handlung gesetzwidrig sein; bei § 247a steht das nicht im Wortlaut.
* **Subsidiarität und Rückzug (`abs4_subsidiaer`, `abs5_rueckzug`):** Ist die Tat nach anderer Bestimmung strenger bedroht, ist nach Abs 1 und 2 nicht zu bestrafen (nicht strafbar nach dieser Bestimmung, keine Aussage über die andere); Rückzug freiwillig, bevor die Behörde vom Verschulden weiß, und so, dass er die Abkehr eindeutig zu erkennen gibt, hebt auf; offene Wertungen lassen es offen.
* **§ 248: Abs 1 und Abs 2 haben verschiedene Rahmen (`p248_beispiele`):** Staat: bis zu einem Jahr oder 720 Tagessätze; Fahne, Hoheitszeichen, Hymnen: bis zu sechs Monaten oder 360 Tagessätze, mit zusätzlicher Handlung „sonst herabwürdigt“ nur bei den Symbolen (`herabwuerdigen_nur_symbole`). Kunst ist Rechtfertigung, nicht Tatbestand (`kunst_rechtfertigt`); sie geht einem offenen Tatbestand vor.
* **Vergehen und Verbrechen (`verbrechen_vergehen`):** Alle Rahmen dieses Moduls außer § 246 Abs 1, 2 (sechs Monate bis fünf Jahre) sind Vergehen; § 246 Abs 1 ist ein Verbrechen (fünf Jahre sind mehr als drei).

**Annahmen:**
* Strafrahmen in ganzen Monaten; „bis zu“ ohne Untergrenze heißt Untergrenze 0 (§ 18 Abs 2 nicht modelliert).
* Vorsatz (§ 7 Abs 1) als Wertung; bei § 247a Abs 2 und § 247b Abs 2 der Vorsatz der Förderung als Merkmal der Beteiligungsform (Konstruktor teilnehmen).
* Die Begriffe der staatsfeindlichen Bewegung (§ 247a Abs 3) und der religiös motivierten extremistischen Verbindung (§ 247b Abs 3) sind je eine Wertung des Aufrufers; ihre Einzelmerkmale sind nicht aufgelöst.
* Der Rechtssatz RS0120361 (anordnungsbefugt) ist im RIS an § 246 Abs 2 verknüpft; seine Anwendung auf die führende Betätigung in §§ 247a und 247b ist eine Analogie des Modells, keine Rechtsprechung zu diesen Vorschriften.
* Der Rechtssatz zur Hymne nennt „§ 243 Abs 2“ und wird auf § 248 Abs 2 gelesen (siehe Rechtsprechung).

## Nicht modelliert

* Die Einzelmerkmale der Begriffe „staatsfeindliche Bewegung“ (Gruppe vieler Menschen, Ablehnung der Hoheitsrechte, Zweck) und „religiös motivierte extremistische Verbindung“ (§ 247a Abs 3, § 247b Abs 3).
* Konkurrenzen (§ 246 mit § 278, VerbotsG), Beteiligung, Versuch, Verjährung, Strafbemessung; die Vorschriften des Verbotsgesetzes und des Symbole-Gesetzes.
* Die Ermächtigung zur Verfolgung und die Frage, wann die Behörde im Sinn des § 151 Abs 3 Kenntnis hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 246 bis 248 StGB (staatsfeindliche Verbindungen und Bewegung) | `beurteile246`, `beurteileBewegung`, `beurteile248`

namespace AustrianLawLean.StGB.StaatsfeindlicheVerbindungen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ und „nicht zu bestrafen“ nach dieser Bestimmung heißen nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten, wahlweise Geldstrafe bis zu so vielen Tagessätzen. -/
  | strafbar (vonMonate bisMonate : Nat) (tagessaetze : Option Nat)
  /-- Der Tatbestand ist erfüllt, aber der Täter ist wegen strengerer Strafdrohung nach einer anderen Bestimmung nach dieser nicht zu bestrafen (Subsidiarität). -/
  | subsidiaer
  /-- Der Tatbestand ist erfüllt, aber der Täter ist nach der Tätigen Reue oder dem Rückzug nicht zu bestrafen. -/
  | strafaufgehoben
  /-- Der Tatbestand ist erfüllt, aber die Tat ist gerechtfertigt (§ 248: Ausübung der Kunst). -/
  | gerechtfertigt
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b _ => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-! ## § 246: Staatsfeindliche Verbindungen -/

/-- Die Beteiligung an der Verbindung. -/
inductive Beteiligung where
  /-- Die Verbindung gründen (Abs 1). -/
  | gruenden
  /-- Sich in der Verbindung führend betätigen (Abs 2); die Wertung sagt, ob der Täter anderen Mitgliedern gegenüber anordnungsbefugt und im Gesamtgefüge maßgebend ist (RS0120361). -/
  | fuehrend (anordnungsbefugtMassgebend : Wertung)
  /-- Für die Verbindung Mitglieder werben (Abs 2). -/
  | werben
  /-- Die Verbindung mit Geldmitteln oder sonst in erheblicher Weise unterstützen (Abs 2). -/
  | erheblichUnterstuetzen
  /-- An der Verbindung sonst teilnehmen (Abs 3). -/
  | sonstTeilnehmen
  /-- Die Verbindung auf eine andere Weise unterstützen (Abs 3). -/
  | sonstUnterstuetzen
  /-- Keine dieser Beteiligungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 246. Wertungen haben die Voreinstellung `offen`. -/
structure Verbindung where
  /-- Es besteht eine Verbindung, deren wenn auch nicht ausschließlicher Zweck es ist, auf gesetzwidrige Weise die Unabhängigkeit, die Staatsform oder eine verfassungsmäßige Einrichtung zu
      erschüttern (Wertung; RS0079735). -/
  verbindung : Wertung := .offen
  /-- Die Beteiligung des Täters. -/
  beteiligung : Beteiligung
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 246: Gründen, führende Betätigung, Werben und erhebliche Unterstützung (Abs 1, 2): sechs Monate bis fünf Jahre; sonstiges Teilnehmen und Unterstützen (Abs 3): bis zu einem Jahr
    oder 720 Tagessätze.

    @key p246/abs1, p246/abs2, p246/abs3 -/
def beurteile246 (v : Verbindung) : Ergebnis :=
  let beteiligtW : Wertung :=
    match v.beteiligung with
    | .keine => nein
    | .fuehrend w => w
    | _ => ja
  match und (und v.verbindung beteiligtW) v.vorsatz with
  | nein => .keinTatbestand
  | offen => .offen
  | ja =>
    match v.beteiligung with
    | .sonstTeilnehmen => .strafbar 0 12 (some 720)
    | .sonstUnterstuetzen => .strafbar 0 12 (some 720)
    | _ => .strafbar 6 60 none

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): Gründen einer staatsfeindlichen Verbindung. -/
def vollerSachverhalt : Verbindung :=
  { verbindung := .ja, beteiligung := .gruenden, vorsatz := .ja }

/-- Befund (§ 246): Die Beteiligungen des Abs 1 und 2 haben sechs Monate bis fünf Jahre, die des Abs 3 bis zu einem Jahr oder 720 Tagessätze; die führende Betätigung hängt an der Anordnungsbefugnis. -/
theorem p246_beispiele :
    beurteile246 vollerSachverhalt = .strafbar 6 60 none ∧
    beurteile246 { vollerSachverhalt with beteiligung := .fuehrend .ja } = .strafbar 6 60 none ∧
    beurteile246 { vollerSachverhalt with beteiligung := .fuehrend .nein } = .keinTatbestand ∧
    beurteile246 { vollerSachverhalt with beteiligung := .fuehrend .offen } = .offen ∧
    beurteile246 { vollerSachverhalt with beteiligung := .werben } = .strafbar 6 60 none ∧
    beurteile246 { vollerSachverhalt with beteiligung := .erheblichUnterstuetzen } = .strafbar 6 60 none ∧
    beurteile246 { vollerSachverhalt with beteiligung := .sonstTeilnehmen } = .strafbar 0 12 (some 720) ∧
    beurteile246 { vollerSachverhalt with beteiligung := .sonstUnterstuetzen } = .strafbar 0 12 (some 720) ∧
    beurteile246 { vollerSachverhalt with beteiligung := .keine } = .keinTatbestand ∧
    beurteile246 { vollerSachverhalt with verbindung := .nein } = .keinTatbestand ∧
    beurteile246 { vollerSachverhalt with verbindung := .offen } = .offen ∧
    beurteile246 { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile246 { vollerSachverhalt with vorsatz := .offen } = .offen := by
  decide

/-- Die Umstände der Tätigen Reue nach § 247. -/
structure Reue247 where
  /-- Die Aufdeckung geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Die Behörde (§ 151 Abs 3) hat schon von seinem Verschulden erfahren. -/
  behoerdeKenntnis : Bool
  /-- Der Täter hat alles, was ihm von der Verbindung und ihren Plänen bekannt ist, einer Behörde aufgedeckt. -/
  allesAufgedeckt : Bool
  /-- Es war zur Zeit der Aufdeckung noch geheim. -/
  nochGeheim : Bool
  deriving Repr

/-- Ergebnis der Prüfung einer Strafaufhebung. -/
inductive Strafaufhebung where
  /-- Der Täter ist nicht zu bestrafen. -/
  | aufgehoben
  /-- Kein Aufhebungsgrund (das heißt nicht: strafbar). -/
  | nichtGegeben
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tätige Reue nach § 247: freiwillig, bevor die Behörde vom Verschulden erfahren hat, alles aufgedeckt, solange noch geheim.

    @key p247/t1 -/
def aufhebung247 (r : Reue247) : Strafaufhebung :=
  match und r.freiwillig (ofBool (!r.behoerdeKenntnis && r.allesAufgedeckt && r.nochGeheim)) with
  | ja => .aufgehoben
  | nein => .nichtGegeben
  | offen => .offen

/-- Wendet die Strafaufhebung an. Beim erfüllten Tatbestand gilt sie wie festgestellt. Ist der Tatbestand offen und steht die Aufhebung fest, ist der Täter nach dieser Bestimmung so oder so
    nicht zu bestrafen: das Ergebnis ist `strafaufgehoben` (feststehend schlägt offen); fehlender Tatbestand bleibt fehlender Tatbestand. -/
def Ergebnis.mitAufhebung (e : Ergebnis) (a : Strafaufhebung) : Ergebnis :=
  match e with
  | .strafbar v b t =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | .nichtGegeben => .strafbar v b t
    | .offen => .offen
  | .offen =>
    match a with
    | .aufgehoben => .strafaufgehoben
    | _ => .offen
  | e => e

/-- Eine vollständige Reue (Beispiel). -/
def volleReue : Reue247 := { freiwillig := .ja, behoerdeKenntnis := false, allesAufgedeckt := true, nochGeheim := true }

/-- **Satz (§ 247):** Alle Bedingungen müssen vorliegen; fehlt eine, ist nichts aufgehoben; offene Freiwilligkeit lässt es offen. -/
theorem reue247_alle_bedingungen :
    aufhebung247 volleReue = .aufgehoben ∧
    aufhebung247 { volleReue with behoerdeKenntnis := true } = .nichtGegeben ∧
    aufhebung247 { volleReue with allesAufgedeckt := false } = .nichtGegeben ∧
    aufhebung247 { volleReue with nochGeheim := false } = .nichtGegeben ∧
    aufhebung247 { volleReue with freiwillig := .nein } = .nichtGegeben ∧
    aufhebung247 { volleReue with freiwillig := .offen } = .offen := by
  decide

/-- **Satz (§ 247 nur für § 246):** Die Reue wirkt auf den erfüllten Tatbestand des § 246; ein offenes Ergebnis bleibt offen, kein Tatbestand bleibt kein Tatbestand. Auf die Bewegungen
    (§§ 247a, 247b) wendet das Modell nur deren eigenen Rückzug an (Abs 5). -/
theorem reue247_nur_246 :
    (beurteile246 vollerSachverhalt).mitAufhebung (aufhebung247 volleReue) = .strafaufgehoben ∧
    (beurteile246 vollerSachverhalt).mitAufhebung (aufhebung247 { volleReue with nochGeheim := false }) = .strafbar 6 60 none ∧
    (beurteile246 vollerSachverhalt).mitAufhebung (aufhebung247 { volleReue with freiwillig := .offen }) = .offen ∧
    (beurteile246 { vollerSachverhalt with vorsatz := .nein }).mitAufhebung (aufhebung247 volleReue) = .keinTatbestand ∧
    (beurteile246 { vollerSachverhalt with vorsatz := .offen }).mitAufhebung (aufhebung247 volleReue) = .strafaufgehoben ∧
    (beurteile246 { vollerSachverhalt with vorsatz := .offen }).mitAufhebung (aufhebung247 { volleReue with nochGeheim := false }) = .offen ∧
    (beurteile246 { vollerSachverhalt with vorsatz := .offen }).mitAufhebung (aufhebung247 { volleReue with freiwillig := .offen }) = .offen := by
  decide

/-! ## §§ 247a, 247b: Staatsfeindliche Bewegung, religiös motivierte extremistische Verbindung -/

/-- Welche der beiden gleich gebauten Vorschriften? -/
inductive Art where
  /-- Staatsfeindliche Bewegung (§ 247a). -/
  | staatsfeindlich
  /-- Religiös motivierte extremistische Verbindung (§ 247b). -/
  | religioes
  deriving DecidableEq, Repr

/-- Die Beteiligung an der Bewegung (Verbindung). -/
inductive BeteiligungB where
  /-- Gründen (Abs 1). -/
  | gruenden
  /-- Sich führend betätigen (Abs 1). -/
  | fuehrend
  /-- Teilnehmen; die Wertung sagt, ob der Täter mit dem Vorsatz teilnimmt, dadurch die Begehung staatsfeindlicher (religiös motivierter extremistischer) Handlungen zu fördern (Abs 2). -/
  | teilnehmen (foerdervorsatz : Wertung)
  /-- Mit erheblichen Geldmitteln oder sonst in erheblicher Weise unterstützen (Abs 2). -/
  | erheblichUnterstuetzen
  /-- Keine dieser Beteiligungen. -/
  | keine
  deriving DecidableEq, Repr

/-- Der Rückzug nach Abs 5. -/
structure Rueckzug where
  /-- Der Rückzug geschah freiwillig (Wertung). -/
  freiwillig : Wertung := .offen
  /-- Die Behörde hat schon von seinem Verschulden erfahren. -/
  behoerdeKenntnis : Bool
  /-- Der Rückzug gibt eindeutig zu erkennen, dass die Ausrichtung nicht mehr unterstützt wird (Wertung). -/
  eindeutig : Wertung := .offen
  deriving Repr

/-- Der Sachverhalt zu §§ 247a, 247b. Wertungen haben die Voreinstellung `offen`. -/
structure Bewegung where
  /-- Welche Vorschrift. -/
  art : Art
  /-- Die Beteiligung des Täters. -/
  beteiligung : BeteiligungB
  /-- Es besteht eine staatsfeindliche Bewegung (Abs 3 von § 247a) bzw. eine religiös motivierte extremistische Verbindung (Abs 3 von § 247b; Wertung). -/
  begriff : Wertung := .offen
  /-- Er oder ein anderer Teilnehmer hat eine Handlung ausgeführt oder zu ihr beigetragen (Bedingung des Abs 1; Wertung). -/
  handlungAusgefuehrt : Wertung := .offen
  /-- Die Handlung ist ernstzunehmend (Bedingung des Abs 1; Wertung). -/
  ernstzunehmend : Wertung := .offen
  /-- In der Handlung manifestiert sich die staatsfeindliche (religiös motivierte extremistische) Ausrichtung eindeutig (Bedingung des Abs 1; Wertung). -/
  eindeutigManifestiert : Wertung := .offen
  /-- Nur bei § 247b: Die Handlung war gesetzwidrig (Wertung, Rechtsfrage). Bei § 247a ohne Wirkung. -/
  handlungGesetzwidrig : Wertung := .offen
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist nach einer anderen Bestimmung mit strengerer Strafe bedroht (Abs 4; Wertung). -/
  strengerBedroht : Wertung := .offen
  /-- Der Rückzug nach Abs 5, wenn es einen gibt. -/
  rueckzug : Option Rueckzug := none
  deriving Repr

/-- Die Prüfung der §§ 247a und 247b: Gründen und führende Betätigung bis zu zwei Jahren (Abs 1), Teilnehmen mit Förderungsvorsatz und erhebliche Unterstützung bis zu einem Jahr oder 720 Tagessätze
    (Abs 2), jeweils unter der Bedingung des Abs 1; dann Abs 4 (Subsidiarität) und Abs 5 (Rückzug).

    @key p247a/abs1, p247a/abs2, p247a/abs4, p247a/abs5
    @key p247b/abs1, p247b/abs2, p247b/abs4, p247b/abs5
    @nicht-modelliert p247a/abs3: Der Begriff der staatsfeindlichen Bewegung (Gruppe vieler Menschen, Ablehnung der Hoheitsrechte, Zweck) ist als eine Wertung des Aufrufers geführt (Feld begriff), die Einzelmerkmale sind nicht aufgelöst.
    @nicht-modelliert p247b/abs3: Der Begriff der religiös motivierten extremistischen Verbindung ist als eine Wertung des Aufrufers geführt (Feld begriff), die Einzelmerkmale sind nicht aufgelöst.

    Zuerst der Tatbestand nach Kleene (Begriff, die drei Teile der Bedingung, Vorsatz, Beteiligung, bei § 247b die gesetzwidrige Handlung); fehlt er feststehend, ist es kein Tatbestand. Sonst gehen
    feststehende Gründe, nach Abs 1 und 2 nicht zu bestrafen, einem offenen Tatbestand vor: Subsidiarität (Abs 4) vor Rückzug (Abs 5, Lesart des Modells); steht der Rückzug fest und ist die
    Subsidiarität offen, gibt das Modell `strafaufgehoben` aus (so oder so ist nicht zu bestrafen). -/
def beurteileBewegung (b : Bewegung) : Ergebnis :=
  let beteiligtW : Wertung :=
    match b.beteiligung with
    | .keine => nein
    | .teilnehmen w => w
    | _ => ja
  let gesetzwidrigW : Wertung := if b.art = .religioes then b.handlungGesetzwidrig else ja
  let bedingung : Wertung := und (und b.handlungAusgefuehrt b.ernstzunehmend) b.eindeutigManifestiert
  let tatbestand : Wertung := und (und b.begriff bedingung) (und (und b.vorsatz beteiligtW) gesetzwidrigW)
  let rahmen : Ergebnis :=
    match b.beteiligung with
    | .gruenden => .strafbar 0 24 none
    | .fuehrend => .strafbar 0 24 none
    | _ => .strafbar 0 12 (some 720)
  let rueckzugW : Wertung :=
    match b.rueckzug with
    | none => nein
    | some r => und r.freiwillig (und (ofBool (!r.behoerdeKenntnis)) r.eindeutig)
  match tatbestand with
  | nein => .keinTatbestand
  | t =>
    match b.strengerBedroht, rueckzugW with
    | ja, _ => .subsidiaer
    | _, ja => .strafaufgehoben
    | nein, nein => if t = ja then rahmen else .offen
    | _, _ => .offen

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): Gründen einer staatsfeindlichen Bewegung. -/
def vollerSachverhaltB : Bewegung :=
  { art := .staatsfeindlich, beteiligung := .gruenden, begriff := .ja, handlungAusgefuehrt := .ja, ernstzunehmend := .ja, eindeutigManifestiert := .ja, handlungGesetzwidrig := .ja, vorsatz := .ja, strengerBedroht := .nein }

/-- Befund (§ 247a): Gründen und führende Betätigung bis zu zwei Jahren, Teilnehmen mit Förderungsvorsatz und erhebliche Unterstützung bis zu einem Jahr oder 720 Tagessätze; ohne
    Begriff, ohne die Bedingung des Abs 1 oder ohne Vorsatz kein Tatbestand, bei offener Wertung offen. -/
theorem p247a_beispiele :
    beurteileBewegung vollerSachverhaltB = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .fuehrend } = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .teilnehmen .ja } = .strafbar 0 12 (some 720) ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .teilnehmen .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .teilnehmen .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .erheblichUnterstuetzen } = .strafbar 0 12 (some 720) ∧
    beurteileBewegung { vollerSachverhaltB with beteiligung := .keine } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with begriff := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with eindeutigManifestiert := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with eindeutigManifestiert := .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with handlungAusgefuehrt := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with handlungAusgefuehrt := .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with ernstzunehmend := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with ernstzunehmend := .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with vorsatz := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 247b): Dieselben Rahmen; die Handlung muss gesetzwidrig sein. -/
theorem p247b_beispiele :
    beurteileBewegung { vollerSachverhaltB with art := .religioes } = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with art := .religioes, beteiligung := .erheblichUnterstuetzen } = .strafbar 0 12 (some 720) ∧
    beurteileBewegung { vollerSachverhaltB with art := .religioes, handlungGesetzwidrig := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with art := .religioes, handlungGesetzwidrig := .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with art := .religioes, handlungGesetzwidrig := .nein, vorsatz := .offen } = .keinTatbestand := by
  decide

/-- **Satz (Unterschied im Wortlaut):** Bei § 247b Abs 1 muss die ernstzunehmende Handlung gesetzwidrig sein; bei § 247a verlangt der Wortlaut das nicht, das Feld ist dort ohne Wirkung. -/
theorem religioes_verlangt_gesetzwidrig (b : Bewegung) (g : Wertung) (h : b.art = .staatsfeindlich) :
    beurteileBewegung { b with handlungGesetzwidrig := g } = beurteileBewegung b := by
  simp [beurteileBewegung, h]

/-- **Satz (Abs 4, Subsidiarität):** Ist die Tat nach einer anderen Bestimmung strenger bedroht, ist nach Abs 1 und 2 nicht zu bestrafen (nicht strafbar nach dieser Bestimmung); ist das offen,
    ist das Ergebnis offen; bei fehlendem Tatbestand ändert das nichts, bei offenem Tatbestand geht die feststehende Subsidiarität vor. -/
theorem abs4_subsidiaer :
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja } = .subsidiaer ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .offen } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with art := .religioes, strengerBedroht := .ja } = .subsidiaer ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja, vorsatz := .offen } = .subsidiaer ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja, eindeutigManifestiert := .offen } = .subsidiaer ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja, begriff := .nein } = .keinTatbestand := by
  decide

/-- **Satz (Abs 5, Rückzug):** Freiwillig, bevor die Behörde vom Verschulden weiß, und eindeutig: nicht zu bestrafen; sonst bleibt der Rahmen; offene Wertungen lassen es offen. -/
theorem abs5_rueckzug :
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .ja } } = .strafaufgehoben ∧
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .ja, behoerdeKenntnis := true, eindeutig := .ja } } = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .nein, behoerdeKenntnis := false, eindeutig := .ja } } = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .nein } } = .strafbar 0 24 none ∧
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .offen, behoerdeKenntnis := false, eindeutig := .ja } } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .offen } } = .offen ∧
    beurteileBewegung { vollerSachverhaltB with vorsatz := .offen, rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .ja } } = .strafaufgehoben ∧
    beurteileBewegung { vollerSachverhaltB with begriff := .nein, rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .ja } } = .keinTatbestand ∧
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .offen, rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .ja } } = .strafaufgehoben ∧
    beurteileBewegung { vollerSachverhaltB with vorsatz := .offen, rueckzug := some { freiwillig := .ja, behoerdeKenntnis := true, eindeutig := .ja } } = .offen := by
  decide

/-- **Satz (Wortlautfrage):** Sind Abs 4 und Abs 5 beide erfüllt, gibt das Modell die Subsidiarität aus. -/
theorem abs4_vor_abs5 :
    beurteileBewegung { vollerSachverhaltB with strengerBedroht := .ja, rueckzug := some { freiwillig := .ja, behoerdeKenntnis := false, eindeutig := .ja } } = .subsidiaer := by
  decide

/-! ## § 248: Herabwürdigung des Staates und seiner Symbole -/

/-- Der Gegenstand der Herabwürdigung. -/
inductive Gegenstand248 where
  /-- Die Republik Österreich oder eines ihrer Bundesländer (Abs 1). -/
  | staat
  /-- Eine aus einem öffentlichen Anlass oder bei einer allgemein zugänglichen Veranstaltung gezeigte Fahne der Republik oder eines Bundeslandes (Abs 2). -/
  | fahne
  /-- Ein von einer österreichischen Behörde angebrachtes Hoheitszeichen (Abs 2). -/
  | hoheitszeichen
  /-- Die Bundeshymne (Abs 2); wie sie zur Hymne wurde, ist ohne Bedeutung (RS0095680). -/
  | bundeshymne
  /-- Eine Landeshymne (Abs 2). -/
  | landeshymne
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Handlung. -/
inductive Handlung248 where
  /-- Beschimpfen. -/
  | beschimpfen
  /-- Verächtlich machen. -/
  | verachtlichMachen
  /-- Sonst herabwürdigen (nur bei den Symbolen des Abs 2). -/
  | herabwuerdigen
  deriving DecidableEq, Repr

/-- Der Sachverhalt zu § 248. Wertungen haben die Voreinstellung `offen`. -/
structure Herabwuerdigung where
  /-- Der Gegenstand. -/
  gegenstand : Gegenstand248
  /-- Die Handlung. -/
  handlung : Handlung248
  /-- Die Tat wird auf eine Art begangen, dass sie einer breiten Öffentlichkeit bekannt wird (Wertung). -/
  breiteOeffentlichkeit : Wertung := .offen
  /-- Die Tat geschieht in gehässiger Weise (Wertung). -/
  gehaessig : Wertung := .offen
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  /-- Die Tat ist Ausübung der Kunst (Art 17a StGG; Wertung; die Selbstbezeichnung als Künstler genügt nicht, RS0073166). -/
  kunst : Wertung := .offen
  deriving Repr

/-- Die Prüfung des § 248: Abs 1 (Staat) bis zu einem Jahr oder 720 Tagessätze; Abs 2 (Fahne, Hoheitszeichen, Hymnen) bis zu sechs Monaten oder 360 Tagessätze; die Kunst als Rechtfertigung.

    @key p248/abs1, p248/abs2

    Zuerst die feststehenden Ausschlüsse (Gegenstand, Handlung „sonst herabwürdigen“ beim Staat), dann Öffentlichkeit, Gehässigkeit und Vorsatz nach Kleene; die feststehende Kunst als Rechtfertigung geht einem offenen Tatbestand vor (feststehend schlägt offen), ein feststehend fehlender Tatbestand bleibt kein Tatbestand. -/
def beurteile248 (h : Herabwuerdigung) : Ergebnis :=
  if h.gegenstand = .anderes then .keinTatbestand
  else if h.gegenstand = .staat && h.handlung = .herabwuerdigen then .keinTatbestand
  else
    match und (und h.breiteOeffentlichkeit h.gehaessig) h.vorsatz with
    | nein => .keinTatbestand
    | t =>
      match h.kunst with
      | ja => .gerechtfertigt
      | offen => .offen
      | nein =>
        match t with
        | ja => if h.gegenstand = .staat then .strafbar 0 12 (some 720) else .strafbar 0 6 (some 360)
        | _ => .offen

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): gehässige Beschimpfung der Republik vor breiter Öffentlichkeit. -/
def vollerSachverhalt248 : Herabwuerdigung :=
  { gegenstand := .staat, handlung := .beschimpfen, breiteOeffentlichkeit := .ja, gehaessig := .ja, vorsatz := .ja, kunst := .nein }

/-- Befund (§ 248): Staat bis zu einem Jahr oder 720 Tagessätze; Fahne, Hoheitszeichen und Hymnen bis zu sechs Monaten oder 360 Tagessätze; ohne breite Öffentlichkeit, ohne Gehässigkeit oder ohne Vorsatz
    kein Tatbestand; bei offener Wertung offen. -/
theorem p248_beispiele :
    beurteile248 vollerSachverhalt248 = .strafbar 0 12 (some 720) ∧
    beurteile248 { vollerSachverhalt248 with handlung := .verachtlichMachen } = .strafbar 0 12 (some 720) ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .fahne } = .strafbar 0 6 (some 360) ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .hoheitszeichen } = .strafbar 0 6 (some 360) ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .bundeshymne } = .strafbar 0 6 (some 360) ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .landeshymne, handlung := .herabwuerdigen } = .strafbar 0 6 (some 360) ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .anderes } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with breiteOeffentlichkeit := .nein } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with gehaessig := .nein } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with breiteOeffentlichkeit := .offen } = .offen ∧
    beurteile248 { vollerSachverhalt248 with gehaessig := .offen } = .offen ∧
    beurteile248 { vollerSachverhalt248 with vorsatz := .offen } = .offen := by
  decide

/-- **Satz (Handlung):** „Sonst herabwürdigen“ gibt es nur bei den Symbolen des Abs 2, nicht beim Staat des Abs 1. -/
theorem herabwuerdigen_nur_symbole :
    beurteile248 { vollerSachverhalt248 with handlung := .herabwuerdigen } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with gegenstand := .fahne, handlung := .herabwuerdigen } = .strafbar 0 6 (some 360) := by
  decide

/-- **Satz (RS0073166, Art 17a StGG):** Die Kunst ist eine Rechtfertigung, kein Merkmal des Tatbestands: Bei feststehender Kunst ist die Tat gerechtfertigt, bei offener offen; fehlt der Tatbestand, ändert die
    Kunst nichts. -/
theorem kunst_rechtfertigt :
    beurteile248 { vollerSachverhalt248 with kunst := .ja } = .gerechtfertigt ∧
    beurteile248 { vollerSachverhalt248 with kunst := .offen } = .offen ∧
    beurteile248 { vollerSachverhalt248 with kunst := .ja, vorsatz := .nein } = .keinTatbestand ∧
    beurteile248 { vollerSachverhalt248 with kunst := .ja, vorsatz := .offen } = .gerechtfertigt ∧
    beurteile248 { vollerSachverhalt248 with kunst := .ja, breiteOeffentlichkeit := .offen } = .gerechtfertigt ∧
    beurteile248 { vollerSachverhalt248 with kunst := .ja, gehaessig := .offen } = .gerechtfertigt ∧
    beurteile248 { vollerSachverhalt248 with kunst := .offen, vorsatz := .offen } = .offen ∧
    beurteile248 { vollerSachverhalt248 with kunst := .nein, vorsatz := .offen } = .offen := by
  decide

/-- **Satz (RS0095680, Modellierungsentscheidung):** Wie die Bundeshymne zur Hymne wurde, ist für das Modell ohne Bedeutung, weil es dafür keinen Parameter gibt. Der Satz beweist nur die Folge:
    Bundeshymne und Landeshymne haben für jeden Sachverhalt dasselbe Ergebnis; der Inhalt des Rechtssatzes selbst ist dadurch nicht bewiesen. -/
theorem hymne_herkunft_ohne_bedeutung (h : Herabwuerdigung) :
    beurteile248 { h with gegenstand := .bundeshymne } = beurteile248 { h with gegenstand := .landeshymne } := by
  simp [beurteile248]

/-- Befund (§ 17): § 246 Abs 1 und 2 (sechs Monate bis fünf Jahre) sind Verbrechen; alles andere in diesem Modul ist ein Vergehen. -/
theorem verbrechen_vergehen :
    (beurteile246 vollerSachverhalt).deliktsart = some .verbrechen ∧
    (beurteile246 { vollerSachverhalt with beteiligung := .sonstTeilnehmen }).deliktsart = some .vergehen ∧
    (beurteileBewegung vollerSachverhaltB).deliktsart = some .vergehen ∧
    (beurteile248 vollerSachverhalt248).deliktsart = some .vergehen ∧
    (beurteile248 { vollerSachverhalt248 with vorsatz := .nein }).deliktsart = none := by
  decide

end AustrianLawLean.StGB.StaatsfeindlicheVerbindungen
