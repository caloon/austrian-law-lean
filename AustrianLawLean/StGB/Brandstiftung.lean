import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen

/-!
# Brandstiftung (§ 169 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 169 (`NOR40173671`).

Das Modul prüft die Brandstiftung (§ 169) und gibt den Prüfausgang `Vermoegensrahmen.Ergebnis` aus: „Tatbestand nicht erfüllt“
ist nie „straflos“, eine fehlende Wertung führt zu `offen`. Die Feuersbrunst, die Gefahr und die Folgen sind Wertungsmerkmale
(`Wertung`); das Modell entscheidet sie nicht. Das Gesetz kennt keine Geldbeträge hier, die Folgen nach Abs 3 hängen an Zahlen von
Menschen (`größere Zahl`, ohne feste Zahl). Beteiligung (§ 12), Versuch (§ 15), Vorsatz und Schuld prüft der Aufrufer getrennt
(das Feld `vorsatz` hält fest, ob der Vorsatz auf die Feuersbrunst gerichtet ist).

Zitate:
* **§ 169 StGB Abs 1:** „Wer an einer fremden Sache ohne Einwilligung des Eigentümers eine Feuersbrunst verursacht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 169 StGB Abs 2:** „Ebenso ist zu bestrafen, wer an einer eigenen Sache oder an der Sache eines anderen mit dessen Einwilligung eine Feuersbrunst verursacht und dadurch eine Gefahr für Leib oder Leben (§ 89) des anderen oder eines Dritten oder für das Eigentum eines Dritten in großem Ausmaß herbeiführt.“
* **§ 169 StGB Abs 3:** „Hat die Tat den Tod eines Menschen oder schwere Körperverletzungen (§ 84 Abs. 1) einer größeren Zahl von Menschen zur Folge oder sind durch die Tat viele Menschen in Not versetzt worden, so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren, hat sie aber den Tod einer größeren Zahl von Menschen nach sich gezogen, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 169 (60 Treffer); alle zehn gelesen, die übrigen nicht. Nicht
abgefragt: VwGH und VfGH. Eingeordnet:
* **Feuersbrunst:** OGH RS0094944: »Feuersbrunst ist ein ausgedehnter, mit gewöhnlichen Mitteln nicht mehr beherrschbarer Brand gleich einer entfesselten Naturgewalt, der (fremdes) Eigentum in großem Ausmaß erfasst.« OGH RS0094826: »Feuersbrunst ist ein in seiner Ausdehnung nur mühsam oder gar nicht mehr beherrschbarer großer Brand im Sinn einer Entfesselung der einer menschlichen Kontrolle entgleitenden Naturgewalt.« OGH RS0105885: »Eine Feuersbrunst ist ein ausgedehnter, sich weiter verbreitender Brand, der mit gewöhnlichen Maßnahmen, das heißt mit den üblichen Handfeuerlöschmitteln nur mehr mühsam oder überhaupt nicht unter Kontrolle gebracht werden, sondern nur mehr durch den Einsatz besonderer Mittel (wie der Feuerwehr) wirksam bekämpft werden kann.« Ob ein Brand so ein Ausmaß erreicht hat, ist die Wertung `feuersbrunst`.
* **Versuch statt Vollendung:** OGH RS0094987: »Nur Versuch, wenn ein Brand, der im Begriff steht, sich zu einer Feuersbrunst zu entwickeln, gelöscht werden kann, noch ehe er ein solches Ausmaß erreicht.« OGH RS0090314: Konnte der Brand noch bekämpft werden, bevor er sich ungehindert ausbreiten und den Umfang eines nicht mehr beherrschbaren Feuers erreichen konnte, liegt das Stadium des beendeten Versuchs vor. Das Modell gibt in diesem Fall (`feuersbrunst = nein`) „Tatbestand nicht erfüllt“ als vollendete Brandstiftung aus; ein Versuch ist nicht Gegenstand dieses Moduls.
* **Gefährdung:** OGH RS0133325: »Bei Verwirklichung der ausdrücklich normierten Tatbestandsmerkmale des § 169 Abs 1 StGB wird die (mit Blick auf die Einordnung in den siebenten Abschnitt des Besonderen Teiles des StGB verlangte) Gefährdung ex lege unwiderleglich vermutet, womit dieser Tatbestand insoweit ein abstraktes Gefährdungsdelikt umschreibt.« OGH RS0094956: »Für die Erfüllung des ersten Deliktsfalles des § 169 StGB (Abs 1 dieser Gesetzesstelle) genügt die vorsätzliche Verursachung einer Feuersbrunst als solcher.« Daher hat Abs 1 kein Gefährdungsfeld; Abs 2 verlangt die Gefahr als eigenes Merkmal.
* **Vorsatz:** OGH RS0094899: »Bedingter Vorsatz auf Herbeiführung einer Feuersbrunst reicht aus.« Das Feld `vorsatz` ist eine Wertung ohne Unterscheidung der Vorsatzarten.
* **Größere Zahl:** OGH RS0066542: »Eine stringente ziffernmäßige Abgrenzung des Begriffs der "größeren Zahl" (zum Beispiel zehn) ist bedenklich, weil der Gesetzgeber selbst eine bestimmte Zahl hätte angeben können.« Das Modell setzt deshalb keine Mindestzahl; die Wertungen `groessereZahlTod` und `groessereZahlSchwer` bleiben Eingaben; der Tod eines einzelnen Menschen genügt für Abs 3 (`todEinesMenschen`).
* OGH RS0092212 (Zusatzfrage nach fahrlässiger Herbeiführung des Todes im Sinn der Qualifikation des Abs 3 im Geschworenenverfahren) betrifft das Verfahren und wird nicht verwertet.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 169 Abs 3 sagt „zur Folge“ und „nach sich gezogen“; welches Verschulden für die Folge verlangt ist, sagt der Wortlaut nicht (nicht abgefragt, vom Aufrufer zu prüfen).
* § 169 Abs 3 nennt „viele Menschen in Not“ ohne Zahl; das Modell führt die Wertung `vieleInNot`.

## Befunde

* **Fremde Sache ohne Einwilligung (`brand_abs1`):** Feuersbrunst an einer fremden Sache ohne Einwilligung: ein bis zehn Jahre. Mit Einwilligung des Eigentümers erfüllt Abs 1 nicht (Abs 2 ist zu prüfen).
* **Eigene Sache (`brand_abs2`):** Dieselbe Strafdrohung, aber nur mit Gefahr für Leib oder Leben oder für das Eigentum Dritter in großem Ausmaß.
* **Folgen (`brand_folgen`):** Tod eines Menschen (ein Mensch genügt), schwere Körperverletzung einer größeren Zahl oder viele in Not: fünf bis fünfzehn Jahre; Tod einer größeren Zahl: zehn bis zwanzig Jahre.

**Annahmen:**
* Feuersbrunst, Eigentumslage, Einwilligung, Gefahr, Vorsatz und die Folgen sind Eingaben; eine fehlende Eingabe ist `offen`.
* Fehlt für die Folgen eine Eingabe, bleibt der Ausgang offen und nicht automatisch Abs 1 oder 2: sonst würde eine fehlende Angabe wie `nein` wirken.

## Nicht modelliert

* Die Qualifikationen des Abs 3 sind nicht auf ihr Verschulden hin geprüft (§ 7 Abs 2 als Verweis des Aufrufers, nicht abgefragt).
* Beteiligung, Versuch, Konkurrenzen (insbesondere mit den Tötungsdelikten), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 169 StGB, OGH RS0094944, RS0094826, RS0105885, RS0094987, RS0090314, RS0133325, RS0094956, RS0094899 | `brand_abs1`, `brand_abs2`, `brand_folgen`

namespace AustrianLawLean.StGB.Brandstiftung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus)

/-- Eigentumslage der Sache, an der die Feuersbrunst verursacht wird. -/
inductive Sache where
  /-- Eine fremde Sache; Abs 1 verlangt, dass der Eigentümer nicht eingewilligt hat. -/
  | fremd (einwilligung : Wertung)
  /-- Eine eigene Sache. -/
  | eigen
  deriving DecidableEq, Repr

/-- Sachverhalt der Brandstiftung. -/
structure Brand where
  sache : Sache
  /-- Der Brand hat das Ausmaß einer Feuersbrunst erreicht (OGH RS0094944, RS0094826, RS0105885). -/
  feuersbrunst : Wertung
  /-- Vorsatz auf die Feuersbrunst (bedingter Vorsatz genügt, OGH RS0094899). -/
  vorsatz : Wertung
  /-- Abs 2: Gefahr für Leib oder Leben (§ 89) des anderen oder eines Dritten oder für das Eigentum eines Dritten in großem Ausmaß. -/
  gefahr : Wertung
  /-- Abs 3: Die Tat hat den Tod eines Menschen zur Folge (ein Mensch genügt). -/
  todEinesMenschen : Wertung
  /-- Abs 3: Die Tat hat schwere Körperverletzungen (§ 84 Abs 1) einer größeren Zahl von Menschen zur Folge. -/
  groessereZahlSchwer : Wertung
  /-- Abs 3: Viele Menschen wurden in Not versetzt. -/
  vieleInNot : Wertung
  /-- Abs 3: Die Tat hat den Tod einer größeren Zahl von Menschen nach sich gezogen. -/
  groessereZahlTod : Wertung

/-- Der Tatbestand der Abs 1 und 2: Feuersbrunst und Vorsatz; bei fremder Sache ohne Einwilligung genügt das (Abs 1), mit
    Einwilligung des Eigentümers und bei eigener Sache braucht es zusätzlich die Gefahr (Abs 2). Ist die Einwilligung offen, genügt
    die feststehende Gefahr, sonst bleibt der Ausgang offen.
    @key p169/abs1 p169/abs2 -/
def tatbestand169 (t : Brand) : Wertung :=
  Wertung.und (Wertung.und t.feuersbrunst t.vorsatz)
    (match t.sache with
     | .fremd einwilligung => Wertung.oder (Wertung.nicht einwilligung) t.gefahr
     | .eigen => t.gefahr)

/-- § 169: Strafdrohung ein bis zehn Jahre; mit den Folgen des Abs 3 fünf bis fünfzehn, bei Tod einer größeren Zahl zehn bis zwanzig
    Jahre. Ist eine Folge offen, ist der Ausgang offen.
    @key p169/abs3 -/
def brand (t : Brand) : Ergebnis :=
  match tatbestand169 t with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match t.groessereZahlTod with
    | .ja => .strafbar (Rahmen.vonBis 120 240)
    | .offen => .offen
    | .nein =>
      match Wertung.oder t.todEinesMenschen (Wertung.oder t.groessereZahlSchwer t.vieleInNot) with
      | .ja => .strafbar (Rahmen.vonBis 60 180)
      | .offen => .offen
      | .nein => .strafbar (Rahmen.vonBis 12 120)

/-- Beispiel: Eine Feuersbrunst an einer fremden Sache ohne Einwilligung des Eigentümers, keine besonderen Folgen. -/
def beispielBrand : Brand :=
  { sache := .fremd .nein, feuersbrunst := .ja, vorsatz := .ja, gefahr := .nein, todEinesMenschen := .nein, groessereZahlSchwer := .nein,
    vieleInNot := .nein, groessereZahlTod := .nein }

/-- **Satz (Abs 1):** Eine Feuersbrunst an einer fremden Sache ohne Einwilligung ist mit ein bis zehn Jahren bedroht, ohne dass eine
    Gefahr feststehen muss; entwickelt sich der Brand nicht zur Feuersbrunst, ist der Tatbestand als vollendete Tat nicht
    erfüllt; mit Einwilligung ohne Gefahr ebenso. -/
theorem brand_abs1 :
    brand beispielBrand = .strafbar (Rahmen.vonBis 12 120) ∧
    brand { beispielBrand with feuersbrunst := .nein } = .nichtErfuellt ∧
    brand { beispielBrand with feuersbrunst := .offen } = .offen ∧
    brand { beispielBrand with sache := .fremd .ja } = .nichtErfuellt ∧
    brand { beispielBrand with sache := .fremd .ja, gefahr := .ja } = .strafbar (Rahmen.vonBis 12 120) ∧
    brand { beispielBrand with vorsatz := .nein } = .nichtErfuellt := by decide

/-- **Satz (Abs 2):** An der eigenen Sache nur mit Gefahr; ist die Gefahr offen, ist der Ausgang offen. -/
theorem brand_abs2 :
    brand { beispielBrand with sache := .eigen } = .nichtErfuellt ∧
    brand { beispielBrand with sache := .eigen, gefahr := .ja } = .strafbar (Rahmen.vonBis 12 120) ∧
    brand { beispielBrand with sache := .eigen, gefahr := .offen } = .offen := by decide

/-- **Satz (Folgen, Abs 3):** Schwere Folgen für eine größere Zahl oder viele in Not heben auf fünf bis fünfzehn Jahre, der Tod
    einer größeren Zahl auf zehn bis zwanzig Jahre; ist eine Folge offen, ist der Ausgang offen. -/
theorem brand_folgen :
    brand { beispielBrand with groessereZahlSchwer := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    brand { beispielBrand with todEinesMenschen := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    brand { beispielBrand with todEinesMenschen := .offen } = .offen ∧
    brand { beispielBrand with vieleInNot := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    brand { beispielBrand with groessereZahlTod := .ja } = .strafbar (Rahmen.vonBis 120 240) ∧
    brand { beispielBrand with groessereZahlTod := .ja, groessereZahlSchwer := .ja } = .strafbar (Rahmen.vonBis 120 240) ∧
    brand { beispielBrand with groessereZahlTod := .offen } = .offen ∧
    brand { beispielBrand with groessereZahlSchwer := .offen } = .offen ∧
    brand { beispielBrand with groessereZahlSchwer := .offen, vieleInNot := .ja } = .strafbar (Rahmen.vonBis 60 180) ∧
    brand { beispielBrand with feuersbrunst := .nein, groessereZahlTod := .ja } = .nichtErfuellt := by decide

end AustrianLawLean.StGB.Brandstiftung
