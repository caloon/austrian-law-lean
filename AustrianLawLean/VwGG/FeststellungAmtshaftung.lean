import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Feststellungsanträge in Amtshaftungs-, Organhaftungs- und Vergabesachen (§§ 64 bis 70 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 64 (`NOR40221565`), § 65 (`NOR40221566`), § 66 (`NOR12011251`), § 67 (`NOR40148100`), § 68 (`NOR12011253`), § 69 (`NOR40148102`), § 70 (`NOR40228878`).

Zitate:
* **§ 64 VwGG:**
  * § 64: „Parteien im Verfahren nach diesem Unterabschnitt sind das antragstellende Gericht, die Behörde, die den Bescheid bzw. das Verwaltungsgericht, das das Erkenntnis oder den Beschluss erlassen hat, und die Parteien des Rechtsstreites vor dem antragstellenden Gericht (§ 11 des Amtshaftungsgesetzes – AHG, BGBl. Nr. 20/1949; § 9 des Organhaftpflichtgesetzes – OrgHG, BGBl. Nr. 181/1967; § 3 Abs. 9 des Fernseh-Exklusivrechtegesetzes – FERG, BGBl. I Nr. 85/2001; § 373 Abs. 5 des Bundesvergabegesetzes 2018 – BVergG 2018, BGBl. I Nr. 65/2018; § 142 Abs. 4 des Bundesvergabegesetzes Verteidigung und Sicherheit 2012 – BVergGVS 2012, BGBl. I Nr. 10/2012; § 116 Abs. 5 des Bundesvergabegesetzes Konzessionen 2018 – BVergGKonz 2018, BGBl. I Nr. 65/2018).“
* **§ 65 VwGG:**
  * § 65 Abs 1 Satz 1: „Sobald der Beschluss auf Unterbrechung des Verfahrens (§ 11 des Amtshaftungsgesetzes – AHG, BGBl. Nr. 20/1949; § 9 des Organhaftpflichtgesetzes – OrgHG, BGBl. Nr. 181/1967; § 3 Abs. 9 des Fernseh-Exklusivrechtegesetzes – FERG, BGBl. I Nr. 85/2001; § 373 Abs. 5 des Bundesvergabegesetzes 2018 – BVergG 2018, BGBl. I Nr. 65/2018; § 142 Abs. 4 des Bundesvergabegesetzes Verteidigung und Sicherheit 2012 – BVergGVS 2012, BGBl. I Nr. 10/2012; § 116 Abs. 5 des Bundesvergabegesetzes Konzessionen 2018 – BVergGKonz 2018, BGBl. I Nr. 65/2018) rechtskräftig geworden ist, hat das Gericht beim Verwaltungsgerichtshof den Antrag auf Überprüfung des Bescheides bzw. des Erkenntnisses oder des Beschlusses zu stellen.“
  * § 65 Abs 1 Satz 2: „Den übrigen Parteien steht es frei, binnen zwei Wochen nach Rechtskraft des Unterbrechungsbeschlusses ergänzende Ausführungen zur Frage der Rechtswidrigkeit des Bescheides bzw. des Erkenntnisses oder des Beschlusses zu machen.“
  * § 65 Abs 2 Satz 1: „Der Antrag (Abs. 1) hat den Bescheid bzw. das Erkenntnis oder den Beschluss und allenfalls die Punkte zu bezeichnen, deren Überprüfung das Gericht verlangt.“
  * § 65 Abs 2 Satz 2: „Dem Antrag sind die Akten des Rechtsstreites anzuschließen.“
  * § 65 Abs 3 Satz 1: „Der Verwaltungsgerichtshof hat die Behörde, die den Bescheid bzw. das Verwaltungsgericht, das das Erkenntnis oder den Beschluss erlassen hat, aufzufordern, die Akten des Verwaltungsverfahrens bzw. des Gerichtsverfahrens, soweit sie nicht bereits dem Akt des antragstellenden Gerichtes beiliegen, binnen zwei Wochen vorzulegen.“
  * § 65 Abs 3 Satz 2: „Kommt die Behörde dieser Aufforderung nicht nach, kann der Verwaltungsgerichtshof seinen Beschluss“
  * § 65 Abs 3 Z 1: „wenn es sich um ein gemäß § 11 AHG eingeleitetes Verfahren handelt, auf Grund der ihm vorliegenden Akten und der Behauptungen des Klägers,“
  * § 65 Abs 3 Z 2: „wenn es sich um ein gemäß § 9 OrgHG eingeleitetes Verfahren handelt, auf Grund der ihm vorliegenden Akten und der Behauptungen des Beklagten,“
  * § 65 Abs 3 Z 3: „wenn es sich um ein gemäß § 3 Abs. 9 FERG, § 373 Abs. 5 BVergG 2018, § 142 Abs. 4 BVergGVS 2012 oder § 116 Abs. 5 BVergGKonz 2018 eingeleitetes Verfahren handelt, auf Grund der ihm vorliegenden Akten und der Behauptungen der Parteien des Rechtsstreites vor dem antragstellenden Gericht“
  * § 65 Abs 3 Schlussteil: „fassen.“
* **§ 66 VwGG:**
  * § 66: „Die Durchführung einer Verhandlung bleibt dem Gerichtshof überlassen.“
* **§ 67 VwGG:**
  * § 67 Satz 1: „Das Erkenntnis des Verwaltungsgerichtshofes über die Rechtswidrigkeit eines Bescheides bzw. eines Erkenntnisses oder eines Beschlusses hat lediglich feststellende Bedeutung.“
  * § 67 Satz 2: „Je eine Ausfertigung des Erkenntnisses ist den Parteien zuzustellen.“
* **§ 68 VwGG:**
  * § 68: „Die in diesem Verfahren erwachsenden Kosten sind Kosten des Rechtsstreites vor dem antragstellenden Gericht.“
* **§ 69 VwGG:**
  * § 69: „Die Bewilligung der Verfahrenshilfe für den Rechtsstreit vor dem antragstellenden Gericht gilt auch für das Verfahren nach diesem Unterabschnitt.“
* **§ 70 VwGG:**
  * § 70: „Soweit sich aus den §§ 64 bis 69 nicht anderes ergibt, sind die §§ 22 bis 25, § 29, § 30c, § 31, § 32, § 33 Abs. 2, § 34, § 36, § 37, § 38b, § 40, § 41, § 43 Abs. 1 bis 5 und 7 bis 9 sowie die §§ 45, 46 und 62 Abs. 1 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 64 12 Treffer, § 65 26, § 66 2, § 67 38, § 68 1, § 69 1, § 70 32; OGH: kein Treffer; mehr als zehn: nur die ersten zehn gesichtet; VfGH nicht abgefragt). Gelesen und nicht übernommen: die Rechtssätze zu § 67, die sich auf das Erkenntnis des Verwaltungsgerichtshofes in anderen Verfahren beziehen (Fe 2022/09/0001 über Beweiswürdigung, Arbeitskräfteüberlassung; ihre Normenkette nennt § 67 nur als Verfahrensart), und die Rechtssätze zur früheren Rechtslage (Beschwerden nach Art 131 Abs 2 B-VG, 1993 bis 2008). Im Modell:
* **§§ 64 ff, VwGH Fe 2018/07/0001, 24. 4. 2018** (`ECLI:AT:VWGH:2018:FE2018070001.H01`): »Die §§ 64 ff VwGG treffen besondere verfahrensrechtliche Bestimmungen über solche Feststellungsanträge.« Der Antrag eines ordentlichen Gerichts auf Feststellung der Rechtswidrigkeit ist Gegenstand dieses Moduls.
* **§ 65 Abs 1, VwGH Fe 2024/11/0001, 16. 9. 2025** (`ECLI:AT:VWGH:2025:FE2024110001.H01`): »Für die Zulässigkeit eines Gerichtsantrages gemäß § 65 Abs. 1 VwGG kommt es nicht auf den Zeitpunkt der Beschlussfassung durch das Gericht, sondern auf jenen der Antragstellung beim VwGH an. Das ergibt sich auch daraus, dass der Antragstellung an den VwGH ein rechtskräftiger Unterbrechungsbeschluss voranzugehen hat.« Im Modell `antragPflicht` (Rechtskraft des Unterbrechungsbeschlusses als Voraussetzung).
* **§ 65 Abs 2, VwGH Fe 2024/11/0001, 16. 9. 2025** (`ECLI:AT:VWGH:2025:FE2024110001.H02`): »werden die Punkte nicht bezeichnet, prüft der VwGH den Rechtsakt aus jenem Blickwinkel, in dem dieser Akt für den Ausgang des Amtshaftungsverfahrens erkennbar von Bedeutung ist« (die Punkte sind nicht erforderlich: `antragMaengel` kennt sie nicht als Mangel).
* **§§ 65, 70, VwGH Fe 2022/11/0001, 9. 11. 2022** (`ECLI:AT:VWGH:2022:FE2022110001.H03`, Stammrechtssatz): »Der VwGH hat zu entscheiden, ob die vom Amtshaftungsgericht bezeichneten Bescheide rechtswidrig waren. Die Frage des Verschuldens (im Sinn einer Unvertretbarkeit) ist vom Amtshaftungsgericht in seinem Verfahren zu beurteilen.« Im Modell: `Wirkung.feststellend` ohne Aussage zum Verschulden.
* **§ 67, VwGH Fe 2024/11/0001, 16. 9. 2025** (`ECLI:AT:VWGH:2025:FE2024110001.H03`): »Dabei ist es bedeutungslos, ob bloß die Rechtswidrigkeit des Bescheids gemäß § 67 VwGG festgestellt oder der Bescheid wegen Rechtswidrigkeit gemäß § 42 VwGG aufgehoben wurde.« (Bindung des Amtshaftungsgerichts nach der Rechtsprechung des OGH, vom Verwaltungsgerichtshof wiedergegeben.)
* **§ 70, VwGH Fe 2024/11/0001, 16. 9. 2025** (`ECLI:AT:VWGH:2025:FE2024110001.H04`, Stammrechtssatz Fe 2016/05/0001): »Der VwGH hat bei der Überprüfung der Rechtmäßigkeit eines Bescheides bzw. eines Erkenntnisses oder Beschlusses im Sinn des § 65 Abs. 1 erster Satz VwGG die bei Erlassung der zu überprüfenden Entscheidung zu beachtende Sach- und Rechtslage zu Grunde zu legen« (Maßstab: die Lage bei Erlassung; im Modell nicht gerechnet).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 70: „die §§ 22 bis 25“: Ob die dazwischen liegende Bestimmung des § 24a (Eingabengebühr) mitgemeint ist, sagt der Text nicht; das Modell lässt sie offen (`erfasst`: `Wertung.offen`). Ob für den Feststellungsantrag eine Eingabengebühr nach § 24a anfällt, ist damit im Modell offen; § 24a nennt den Feststellungsantrag auch nicht (siehe `AustrianLawLean.VwGG.Eingabengebuehr`, Antrag „sonstige“).
* § 70: „Soweit sich aus den §§ 64 bis 69 nicht anderes ergibt“: Welche der verwiesenen Bestimmungen durch §§ 64 bis 69 verdrängt werden, ist eine Auslegungsfrage des Einzelfalls; das Modell nimmt sie als Eingabe von `anwendung`.
* § 65 Abs 1 Satz 2: „binnen zwei Wochen nach Rechtskraft“ lässt offen, ob der Tag der Rechtskraft mitzählt; das Modell zählt ihn nicht mit (gleicher Wochentag zwei Wochen später, `ergaenzungsfristEnde`, Annahme).
* § 65 Abs 3 Satz 1: Der Beginn der Zweiwochenfrist zur Aktenvorlage ist nicht genannt; das Modell nimmt den Tag der Aufforderung (`aktenfristEnde`, Annahme). Beide Fristen verschieben sich nach § 33 Abs 2 AVG (über § 70 mit § 62 Abs 1 VwGG) von einem freien Tag auf den nächsten Werktag.
* § 64: „Parteien im Verfahren nach diesem Unterabschnitt sind“: Ob die Aufzählung abschließend ist, sagt der Text nicht; für nicht genannte Beteiligte gibt `partei` `none` aus, nicht `false`.
* § 65 Abs 3 Satz 2: kann: Der Gerichtshof ist nicht verpflichtet, auf Grund der Akten und Behauptungen zu entscheiden (`Moeglichkeit.moeglich`), und erst, wenn die Behörde der Aufforderung nicht nachgekommen ist, also nach Ablauf der Zweiwochenfrist ohne Vorlage.
* § 66 „bleibt dem Gerichtshof überlassen“: Das Gesetz überlässt die Durchführung dem Gerichtshof; eine Pflicht und ein Verbot sind ausgeschlossen (`verhandlung`).

## Befunde

* **Parteien (`partei_beispiele`):** Das antragstellende Gericht, die Stelle, die entschieden hat, und die Parteien des Rechtsstreits; für andere ist § 64 stumm (`none`).
* **Antrag nur nach rechtskräftiger Unterbrechung (`antragPflicht_beispiele`):** Davor gibt es keine Pflicht; danach ist zu stellen.
* **Zwei Wochen beidseitig (`ergaenzung_grenze`, `ergaenzung_wochenende`):** Ergänzende Ausführungen am vierzehnten Tag nach Rechtskraft sind noch rechtzeitig, am fünfzehnten nicht; fällt das Ende auf ein Wochenende, gilt der Montag.
* **Folgen der Nichtvorlage (`beschluss_beispiele`, `abs3_nicht_vor_fristablauf`):** Erst nach Ablauf der Frist ohne Vorlage kann beschlossen werden; wer sich auf welche Behauptungen stützt, hängt von der Grundlage ab: Kläger im Amtshaftungsverfahren, Beklagter im Organhaftungsverfahren, die Parteien des Rechtsstreits in den Vergabe- und Fernsehverfahren.
* **Nur feststellend, Kosten wie im Rechtsstreit (`wirkung`, `kosten`), Verfahrenshilfe gilt weiter (`verfahrenshilfe_gilt`):** Die ersten beiden sind reine Festlegungen des Textes ohne Rechenregel und deshalb nur als Definition, nicht als Satz geführt.
* **Verweisliste (`verweis_beispiele`):** § 43 Abs 6 und § 33 Abs 1 sind nicht verwiesen, § 43 Abs 5 und 7 schon; § 24a ist offen.

**Annahmen:**
* Der Kalender der freien Tage ist eine Eingabe (`AustrianLawLean.AVG.Fristen.Kalender`); die Fristen enden am gleichen Wochentag und verschieben sich nach § 33 Abs 2 AVG.
* Die Verfahrensbeteiligten werden nur als Rollen geführt.

## Nicht modelliert

* **Die Überprüfung selbst (Rechtswidrigkeit des Bescheids):** nicht Gegenstand; das Verfahren ist ein Feststellungsverfahren mit Ergebnis `rechtswidrig` oder `nicht rechtswidrig`, das nach Verwaltungsrecht zu beurteilen ist.
* **Die Verfahren vor dem antragstellenden Gericht (AHG, OrgHG, FERG, BVergG 2018, BVergGVS 2012, BVergGKonz 2018):** nur als Grundlage (`Grundlage`) genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64 bis 70 VwGG (Feststellungsanträge in Amts- und Organhaftungssachen: Antrag, Ergänzungsfrist, Akten, Beschluss, Wirkung, Kosten, Verweise), VwGH Fe 2024/11/0001 | `anwendung_feststehend_schlaegt_offen`, `ergaenzung_grenze`, `abs3_nicht_vor_fristablauf`, `ergaenzung_wochenende`

namespace AustrianLawLean.VwGG.FeststellungAmtshaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender fristEndeWochen tagNr)

/-- Die Rechtsgrundlage des Verfahrens vor dem antragstellenden Gericht. -/
inductive Grundlage where
  /-- Amtshaftungsgesetz § 11. -/
  | ahg11
  /-- Organhaftpflichtgesetz § 9. -/
  | orghg9
  /-- Fernseh-Exklusivrechtegesetz § 3 Abs 9, Bundesvergabegesetz 2018 § 373 Abs 5, Bundesvergabegesetz Verteidigung und Sicherheit
  2012 § 142 Abs 4 oder Bundesvergabegesetz Konzessionen 2018 § 116 Abs 5. -/
  | fergOderVergabe
  deriving DecidableEq, Repr

/-! ## § 64: Parteien -/

/-- Die Rollen im Verfahren. -/
inductive Rolle where
  /-- Das antragstellende Gericht. -/
  | antragstellendesGericht
  /-- Die Behörde, die den Bescheid, oder das Verwaltungsgericht, das das Erkenntnis oder den Beschluss erlassen hat. -/
  | erlassendeStelle
  /-- Eine Partei des Rechtsstreites vor dem antragstellenden Gericht. -/
  | parteiDesRechtsstreits
  /-- Ein sonstiger Beteiligter. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ob die Rolle Partei im Verfahren nach dem 2. Unterabschnitt ist: `some true` für die drei genannten; für andere `none`
(§ 64 sagt nichts, auch nicht „nein“).
@key p64/t1 -/
def partei : Rolle → Option Bool
  | .sonstiger => none
  | _ => some true

/-! ## § 65: Einleitung -/

/-- Die Pflicht des Gerichts, den Antrag zu stellen: sobald der Unterbrechungsbeschluss rechtskräftig ist; davor sagt diese Stelle
nichts (`none`).
@key p65/abs1/satz1 -/
def antragPflicht (unterbrechungRechtskraeftig : Bool) : Option Bool :=
  if unterbrechungRechtskraeftig then some true else none

/-- Das Ende der Frist von zwei Wochen, binnen der die übrigen Parteien ergänzende Ausführungen machen können (der Tag der Rechtskraft
zählt nicht mit; Annahme): gleicher Wochentag zwei Wochen später, bei einem freien Tag der nächste Werktag (§ 33 Abs 2 AVG).
@key p65/abs1/satz2 -/
def ergaenzungsfristEnde (k : Kalender) (rechtskraft : Datum) : Datum :=
  Datum.ofTag (fristEndeWochen k (Datum.toTag rechtskraft) 2)

/-- Ob ergänzende Ausführungen am Tag `am` rechtzeitig sind. -/
def ergaenzungRechtzeitig (k : Kalender) (rechtskraft am : Datum) : Bool := Datum.le am (ergaenzungsfristEnde k rechtskraft)

/-- Ein Mangel des Antrags nach Abs 2. -/
inductive Mangel where
  /-- Der Bescheid, das Erkenntnis oder der Beschluss ist nicht bezeichnet. -/
  | entscheidungNichtBezeichnet
  /-- Die Akten des Rechtsstreites sind nicht angeschlossen. -/
  | aktenFehlen
  deriving DecidableEq, Repr

/-- Die Mängel eines Antrags: Pflicht sind die Bezeichnung der Entscheidung und der Anschluss der Akten; die Punkte sind nur
„allenfalls“ zu bezeichnen und daher kein Mangel (Fe 2024/11/0001). Die Folge eines Mangels nennt das Gesetz nicht.
@key p65/abs2/satz1
@key p65/abs2/satz2 -/
def antragMaengel (entscheidungBezeichnet aktenAngeschlossen : Bool) : List Mangel :=
  (if entscheidungBezeichnet then [] else [Mangel.entscheidungNichtBezeichnet]) ++
  (if aktenAngeschlossen then [] else [Mangel.aktenFehlen])

/-- Das Ende der Frist von zwei Wochen zur Vorlage der Verwaltungsakten, gerechnet ab dem Tag der Aufforderung (Annahme), bei einem freien Tag
der nächste Werktag (§ 33 Abs 2 AVG).
@key p65/abs3/satz1 -/
def aktenfristEnde (k : Kalender) (aufforderung : Datum) : Datum :=
  Datum.ofTag (fristEndeWochen k (Datum.toTag aufforderung) 2)

/-- Auf wessen Behauptungen der Gerichtshof seinen Beschluss stützen kann. -/
inductive Behauptungen where
  /-- Die des Klägers (Amtshaftung). -/
  | klaeger
  /-- Die des Beklagten (Organhaftung). -/
  | beklagter
  /-- Die der Parteien des Rechtsstreites (Fernseh-Exklusivrechte, Vergabe). -/
  | parteien
  deriving DecidableEq, Repr

/-- Die Behauptungen, auf die sich der Beschluss nach Abs 3 Satz 2 Z 1 bis 3 stützen kann.
@key p65/abs3/z1
@key p65/abs3/z2
@key p65/abs3/z3 -/
def behauptungen : Grundlage → Behauptungen
  | .ahg11 => .klaeger
  | .orghg9 => .beklagter
  | .fergOderVergabe => .parteien

/-- Die Möglichkeit, ohne Akten zu entscheiden. -/
inductive Moeglichkeit where
  /-- Die Akten wurden vorgelegt: Satz 2 ist nicht einschlägig. -/
  | nichtEinschlaegig
  /-- Die Behörde wurde nicht aufgefordert: Satz 2 ist nicht einschlägig. -/
  | keineAufforderung
  /-- Die Frist zur Vorlage läuft noch: die Behörde ist der Aufforderung noch nicht „nicht nachgekommen“. -/
  | fristLaeuft
  /-- Die Behörde ist der Aufforderung nicht nachgekommen: der Gerichtshof kann auf Grund der vorliegenden Akten und der Behauptungen
  entscheiden (kann, nicht muss). -/
  | moeglich (behauptungen : Behauptungen)
  deriving DecidableEq, Repr

/-- Satz 2 mit Schlussteil: Kommt die Behörde der Aufforderung nicht nach (also nach Ablauf der Frist ohne Vorlage), kann der Gerichtshof seinen Beschluss auf Grund der
Akten und der Behauptungen fassen.
@key p65/abs3/satz2
@key p65/abs3/s1 -/
def abs3Beschluss (k : Kalender) (g : Grundlage) (aufforderung : Option Datum) (heute : Datum) (aktenVorgelegt : Bool) :
    Moeglichkeit :=
  if aktenVorgelegt then .nichtEinschlaegig
  else match aufforderung with
    | none => .keineAufforderung
    | some a => if Datum.lt (aktenfristEnde k a) heute then .moeglich (behauptungen g) else .fristLaeuft

/-! ## §§ 66 bis 69 -/

/-- Ob eine Verhandlung stattfindet. -/
inductive Verhandlung where
  /-- Die Verhandlung ist vorgeschrieben. -/
  | pflicht
  /-- Die Verhandlung ist ausgeschlossen. -/
  | verbot
  /-- Es steht im Ermessen des Gerichtshofes. -/
  | imErmessen
  deriving DecidableEq, Repr

/-- Die Durchführung einer Verhandlung bleibt dem Gerichtshof überlassen.
@key p66/t1 -/
def verhandlung : Verhandlung := .imErmessen

/-- Die Bedeutung des Erkenntnisses. -/
inductive Wirkung where
  /-- Nur feststellend. -/
  | feststellend
  /-- Aufhebend oder abändernd (hier nicht vorgesehen). -/
  | gestaltend
  deriving DecidableEq, Repr

/-- Das Erkenntnis hat lediglich feststellende Bedeutung.
@key p67/t1/satz1 -/
def wirkung : Wirkung := .feststellend

/-- Je eine Ausfertigung des Erkenntnisses ist den Parteien zuzustellen: so viele Ausfertigungen wie Parteien.
@key p67/t1/satz2 -/
def ausfertigungen (parteien : Nat) : Nat := parteien

/-- Wessen Kosten die im Verfahren erwachsenden sind. -/
inductive Kostentraeger where
  /-- Kosten des Rechtsstreites vor dem antragstellenden Gericht. -/
  | rechtsstreitVorAntragstellendemGericht
  deriving DecidableEq, Repr

/-- Die erwachsenden Kosten sind Kosten des Rechtsstreites vor dem antragstellenden Gericht.
@key p68/t1 -/
def kosten : Kostentraeger := .rechtsstreitVorAntragstellendemGericht

/-- Die Verfahrenshilfe für den Rechtsstreit gilt auch hier: `some true`, wenn sie bewilligt ist; sonst sagt § 69 nichts (`none`).
@key p69/t1 -/
def verfahrenshilfeGilt (bewilligtFuerRechtsstreit : Bool) : Option Bool :=
  if bewilligtFuerRechtsstreit then some true else none

/-! ## § 70: sinngemäß anzuwendende Bestimmungen -/

/-- Eine Verweisung: ein ganzer Paragraph oder die Absätze von bis eines Paragraphen. -/
inductive Verweis where
  /-- Der ganze Paragraph. -/
  | ganz (par : String)
  /-- Die Absätze `von` bis `bis` des Paragraphen. -/
  | absaetze (par : String) (von bis : Nat)

/-- Die Verweisungen des § 70.
@key p70/t1 -/
def verweise : List Verweis :=
  [.ganz "22", .ganz "23", .ganz "24", .ganz "25", .ganz "29", .ganz "30c", .ganz "31", .ganz "32", .absaetze "33" 2 2,
   .ganz "34", .ganz "36", .ganz "37", .ganz "38b", .ganz "40", .ganz "41", .absaetze "43" 1 5, .absaetze "43" 7 9,
   .ganz "45", .ganz "46", .absaetze "62" 1 1]

/-- Ob die Verweisung die Stelle (Paragraph, Absatz) trifft. -/
def Verweis.trifft (v : Verweis) (par : String) (abs : Nat) : Bool :=
  match v with
  | .ganz p => p == par
  | .absaetze p von bis => p == par && von ≤ abs && abs ≤ bis

/-- Ob § 70 auf die Stelle verweist: `ja`, `nein` (nicht verwiesen; das heißt nicht „unanwendbar“) oder `offen` für § 24a, den die
Wendung „§§ 22 bis 25“ möglicherweise einschließt. -/
def erfasst (par : String) (abs : Nat) : Wertung :=
  if par == "24a" then .offen
  else if verweise.any (fun v => v.trifft par abs) then .ja else .nein

/-- Wie eine Bestimmung im Verfahren nach dem 2. Unterabschnitt gilt. -/
inductive Anwendung where
  /-- Sinngemäß anzuwenden. -/
  | sinngemaess
  /-- Verwiesen, aber durch die §§ 64 bis 69 verdrängt. -/
  | verdraengt
  /-- Von § 70 nicht erfasst; die Frage ist nach anderen Regeln zu beantworten (nicht: unanwendbar). -/
  | nichtVerwiesen
  /-- Ob § 70 die Bestimmung erfasst, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Anwendung einer Bestimmung: sinngemäß, soweit nicht die §§ 64 bis 69 anderes bestimmen. Feststehend schlägt offen: Eine
Bestimmung, die nicht verwiesen ist, bleibt es.
@key p70/t1 -/
def anwendung (par : String) (abs : Nat) (anderesBestimmt : Bool) : Anwendung :=
  match erfasst par abs with
  | .ja => if anderesBestimmt then .verdraengt else .sinngemaess
  | .nein => .nichtVerwiesen
  | .offen => .offen

/-! ## Beispiele -/

/-- Beispiel (alle Ausgänge): Die drei genannten Rollen sind Parteien, ein sonstiger Beteiligter ist nicht geregelt. -/
theorem partei_beispiele :
    partei .antragstellendesGericht = some true ∧ partei .erlassendeStelle = some true ∧
    partei .parteiDesRechtsstreits = some true ∧ partei .sonstiger = none := by
  decide

/-- Beispiel: Die Pflicht zum Antrag besteht erst nach Rechtskraft des Unterbrechungsbeschlusses. -/
theorem antragPflicht_beispiele : antragPflicht true = some true ∧ antragPflicht false = none := by decide

/-- Grenzfall: Am vierzehnten Tag nach der Rechtskraft sind ergänzende Ausführungen noch rechtzeitig, am fünfzehnten nicht;
über den Monatswechsel gerechnet. -/
theorem ergaenzung_grenze :
    ergaenzungRechtzeitig {} ⟨2026, 5, 20⟩ ⟨2026, 6, 3⟩ = true ∧ ergaenzungRechtzeitig {} ⟨2026, 5, 20⟩ ⟨2026, 6, 4⟩ = false := by
  decide +kernel

/-- Fristende auf einem Wochenende: Rechtskraft am Samstag, 2. 5. 2026; das rechnerische Ende Samstag, 16. 5. verschiebt sich auf
Montag, 18. 5.; mit Feiertag am 18. 5. auf Dienstag, 19. 5. -/
theorem ergaenzung_wochenende :
    ergaenzungRechtzeitig {} ⟨2026, 5, 2⟩ ⟨2026, 5, 18⟩ = true ∧ ergaenzungRechtzeitig {} ⟨2026, 5, 2⟩ ⟨2026, 5, 19⟩ = false ∧
    ergaenzungRechtzeitig { freieTage := [tagNr 2026 5 18] } ⟨2026, 5, 2⟩ ⟨2026, 5, 19⟩ = true := by
  decide +kernel

/-- Beispiel (Mängel des Antrags): ohne Bezeichnung, ohne Akten, beides, keiner. -/
theorem maengel_beispiele :
    antragMaengel false true = [.entscheidungNichtBezeichnet] ∧ antragMaengel true false = [.aktenFehlen] ∧
    antragMaengel false false = [.entscheidungNichtBezeichnet, .aktenFehlen] ∧ antragMaengel true true = [] := by
  decide

/-- Beispiel (alle Ausgänge von `abs3Beschluss`): Aufforderung am 1. 3. 2026, die Frist endet am Montag, 16. 3.; am 17. 3. kann
beschlossen werden, am 16. noch nicht; ohne Aufforderung oder mit vorgelegten Akten nie. -/
theorem beschluss_beispiele :
    abs3Beschluss {} .ahg11 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 17⟩ false = .moeglich .klaeger ∧
    abs3Beschluss {} .orghg9 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 17⟩ false = .moeglich .beklagter ∧
    abs3Beschluss {} .fergOderVergabe (some ⟨2026, 3, 2⟩) ⟨2026, 3, 17⟩ false = .moeglich .parteien ∧
    abs3Beschluss {} .ahg11 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 16⟩ false = .fristLaeuft ∧
    abs3Beschluss {} .ahg11 none ⟨2026, 3, 17⟩ false = .keineAufforderung ∧
    abs3Beschluss {} .ahg11 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 17⟩ true = .nichtEinschlaegig := by
  decide +kernel

/-- Beispiel zur Verweisliste, jede Stelle beidseitig: die ganz verwiesenen Paragraphen und ihre Nachbarn, die Grenzen der
Absatzbereiche bei § 43 und § 62. -/
theorem verweis_grenzen :
    (["22", "23", "24", "25", "29", "30c", "31", "32", "34", "36", "37", "38b", "40", "41", "45", "46"].all
      fun p => erfasst p 1 == .ja) = true ∧
    (["21", "26", "28", "30", "35", "38", "39", "42", "44", "47"].all fun p => erfasst p 1 == .nein) = true ∧
    erfasst "43" 0 = .nein ∧ erfasst "43" 1 = .ja ∧ erfasst "43" 5 = .ja ∧ erfasst "43" 6 = .nein ∧ erfasst "43" 7 = .ja ∧
    erfasst "43" 9 = .ja ∧ erfasst "43" 10 = .nein ∧ erfasst "62" 0 = .nein ∧ erfasst "62" 1 = .ja ∧
    erfasst "62" 2 = .nein ∧ erfasst "33" 2 = .ja ∧ erfasst "33" 3 = .nein := by
  decide +kernel

/-- Beispiel zur Frist der Aktenvorlage: zwei Wochen, über einen Monatswechsel; ein rechnerisches Ende am Sonntag, 29. 3. 2026
verschiebt sich auf Montag, 30. 3. -/
theorem aktenfrist_beispiele :
    aktenfristEnde {} ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ ∧ aktenfristEnde {} ⟨2026, 3, 18⟩ = ⟨2026, 4, 1⟩ ∧
    aktenfristEnde {} ⟨2026, 3, 15⟩ = ⟨2026, 3, 30⟩ := by
  decide +kernel

/-- Beispiel zur Verweisliste: § 43 Abs 5 und 7 sind verwiesen, Abs 6 nicht; § 33 nur Abs 2; § 62 nur Abs 1; § 24a offen. -/
theorem verweis_beispiele :
    erfasst "43" 5 = .ja ∧ erfasst "43" 6 = .nein ∧ erfasst "43" 7 = .ja ∧ erfasst "43" 10 = .nein ∧
    erfasst "33" 2 = .ja ∧ erfasst "33" 1 = .nein ∧ erfasst "62" 1 = .ja ∧ erfasst "62" 2 = .nein ∧
    erfasst "24" 3 = .ja ∧ erfasst "24a" 1 = .offen ∧ erfasst "25a" 1 = .nein := by
  decide +kernel

/-! ## Sätze -/

/-- Die Verfahrenshilfe gilt weiter, wenn sie für den Rechtsstreit bewilligt ist; sonst sagt § 69 nichts. -/
theorem verfahrenshilfe_gilt : verfahrenshilfeGilt true = some true ∧ verfahrenshilfeGilt false = none := by decide

/-- Nicht vor Ablauf der Frist: Am Tag des Fristendes und davor ist der Beschluss nach Satz 2 nie möglich, für jede Grundlage. -/
theorem abs3_nicht_vor_fristablauf (k : Kalender) (g : Grundlage) (a heute : Datum) (h : Datum.lt (aktenfristEnde k a) heute = false) :
    abs3Beschluss k g (some a) heute false = .fristLaeuft := by
  simp [abs3Beschluss, h]

/-- Feststehend schlägt offen: Eine nicht verwiesene Bestimmung bleibt es, ob etwas anderes bestimmt ist oder nicht. -/
theorem anwendung_feststehend_schlaegt_offen (b b' : Bool) :
    anwendung "43" 6 b = anwendung "43" 6 b' ∧ anwendung "43" 6 b = .nichtVerwiesen := by
  cases b <;> cases b' <;> decide +kernel

/-- Verwiesene Bestimmungen gelten sinngemäß, außer sie werden verdrängt; § 24a ist offen, auch wenn anderes bestimmt wäre. -/
theorem anwendung_beispiele :
    anwendung "43" 5 false = .sinngemaess ∧ anwendung "43" 5 true = .verdraengt ∧ anwendung "24a" 1 false = .offen ∧
    anwendung "24a" 1 true = .offen := by
  decide +kernel

end AustrianLawLean.VwGG.FeststellungAmtshaftung
