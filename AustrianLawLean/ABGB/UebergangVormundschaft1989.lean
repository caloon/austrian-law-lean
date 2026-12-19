import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.ABGB.Uebergang1983

/-!
# Übergangsrecht von 1989: Amtsvormundschaft, Vaterschaftsanerkenntnis, Mitvormundschaft, Pflegevertrag und Erziehungsmaßnahme (BGBl. Nr. 162/1989 Art. VI §§ 3 bis 9)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), sieben Dokumente „Art. 6 § 3“ bis „Art. 6 § 9“ des Änderungsgesetzes BGBl. Nr. 162/1989 (`NOR12160108`, `NOR12160109`, `NOR12160110`, `NOR12160111`, `NOR12160112`, `NOR12160113`, `NOR12160114`). Das Inkrafttreten (1. Juli 1989) steht nicht in diesen Dokumenten; der Tag stammt aus dem RIS-Metadatum des Kundmachungsorgans und ist hier als Eingabe zu lesen. Der Inhalt der neuen Fassungen (§§ 164a, 164b, 176, 176a, 186, 211, 212, 213, 215) steht nicht in diesem Modul; die allgemeine Übergangsregel steht in `EinleitungGeltung`, ein Hilfsbegriff in `Uebergang1983`.

Zitate:
* **Art. 6 § 3 (BGBl. Nr. 162/1989):** „(1) Mit dem Inkrafttreten dieses Bundesgesetzes werden die bestehenden gesetzlichen Amtsvormundschaften beendet, soweit nicht § 211 ABGB in der Fassung dieses Bundesgesetzes Vormundschaften vorsieht. (2) Bestehende gesetzliche Amtsvormundschaften werden zu Sachwalterschaften nach § 212 Abs. 2 ABGB in der Fassung dieses Bundesgesetzes.“
* **Art. 6 § 4 (BGBl. Nr. 162/1989):** „(1) Die bestellten Amtsvormundschaften (Amtssachwalterschaften) gelten als Vormundschaften (Sachwalterschaften) nach § 213 ABGB in der Fassung dieses Bundesgesetzes. (2) Gesetzliche Amtssachwalterschaften nach dem Jugendwohlfahrtsgesetz, BGBl. 99/1954, in der geltenden Fassung sind bei Vorliegen von dessen Voraussetzungen als gesetzliche Sachwalterschaften nach § 215 Abs. 1 zweiter Satz ABGB in der Fassung dieses Bundesgesetzes fortzuführen.“
* **Art. 6 § 5 (BGBl. Nr. 162/1989):** „Die Voraussetzungen und das Verfahren für das Wirksamwerden oder Unwirksamwerden von Vaterschaftsanerkenntnissen, über die die Niederschrift vor dem Inkrafttreten dieses Bundesgesetzes aufgenommen worden ist, bestimmen sich nach dem bisher geltenden Recht, es sei denn, das Anerkenntnis wäre nach diesem Bundesgesetz rechtswirksam. Für Klagen nach §§ 164a ABGB und 164b Abs. 2 zweiter Satz ABGB, die vor dem Inkrafttreten dieses Bundesgesetzes eingebracht worden sind, gelten die bisherigen Vorschriften.“
* **Art. 6 § 6 (BGBl. Nr. 162/1989):** „Ist für ein minderjähriges uneheliches Kind vor dem Inkrafttreten dieses Bundesgesetzes ein Vormund bestellt worden, so erlischt dessen Amt mit diesem Zeitpunkt, wenn dieses Bundesgesetz für die gesetzliche Vertretung des Kindes anderes vorsieht.“
* **Art. 6 § 7 (BGBl. Nr. 162/1989):** „Mit dem Inkrafttreten dieses Bundesgesetzes erlöschen die Mitvormundschaften.“
* **Art. 6 § 8 (BGBl. Nr. 162/1989):** „Pflegeverträge, die nach § 186 ABGB in der bisherigen Fassung vor dem Inkrafttreten dieses Bundesgesetzes gerichtlich bestätigt worden sind, bleiben unberührt.“
* **Art. 6 § 9 (BGBl. Nr. 162/1989):** „Die gerichtliche Anordnung einer Erziehungsmaßnahme nach dem bisherigen Jugendwohlfahrtsrecht gilt als Verfügung nach § 176 ABGB, ist aber das Kind dadurch gänzlich aus seiner bisherigen Umgebung entfernt worden, als Verfügung nach dem § 176 a ABGB in der Fassung dieses Bundesgesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. …"` für alle Dokumente des Pakets (35), jeweils 0 Treffer (das RIS führt die Schlussbestimmungen der Änderungsgesetze nicht als Norm des ABGB-Paragraphen). Stichproben mit Suchworten: ‚Amtsvormundschaft‘ ergab 8 Treffer und ‚Mitvormundschaft‘ 0; die 8 Treffer wurden gelesen, keiner betrifft die Überleitung von 1989; nichts übernommen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 3 Abs 1 beendet die bestehenden gesetzlichen Amtsvormundschaften, „soweit nicht § 211 ABGB in der Fassung dieses Bundesgesetzes Vormundschaften vorsieht“; § 3 Abs 2 sagt, bestehende gesetzliche Amtsvormundschaften „werden zu Sachwalterschaften nach § 212 Abs. 2“. Der Wortlaut sagt nicht, wie sich beide Absätze zueinander verhalten: Was zu einer Sachwalterschaft wird, ist nicht beendet. Das Modell rechnet beide Absätze getrennt (`gesetzlicheAmtsvormundschaftBeendet`, `gesetzlicheAmtsvormundschaftWirdSachwalterschaft`) und entscheidet das Verhältnis nicht (`abs1_abs2_getrennt_gerechnet`).
* § 4 Abs 2 verlangt, dass „dessen“ (des Jugendwohlfahrtsgesetzes) Voraussetzungen vorliegen. Ob die Voraussetzungen zum Inkrafttreten oder dauerhaft vorliegen müssen, sagt der Wortlaut nicht; das Modell nimmt das Vorliegen als Eingabe.
* § 5 Satz 1 sagt, das bisherige Recht gelte, „es sei denn, das Anerkenntnis wäre nach diesem Bundesgesetz rechtswirksam“. Welches Recht für den Ausnahmefall gilt, sagt der Satz nicht (vermutlich das neue); das Modell gibt dort `.ungeregelt`.
* § 6 knüpft an „anderes“ an, das das neue Gesetz für die gesetzliche Vertretung vorsieht; was das ist, ergibt sich aus dem neuen Recht und ist hier Eingabe (Parameter von `vormundUneheliches`).
* § 9 sagt, die Anordnung gelte als Verfügung nach § 176 und, wenn das Kind „gänzlich aus seiner bisherigen Umgebung entfernt“ wurde, als Verfügung nach § 176a. Ob die beiden Verfügungen einander ausschließen, sagt der Wortlaut nicht; das Modell nimmt Ausschluss an (Annahme). „Gänzlich aus seiner bisherigen Umgebung entfernt“ ist ein unbestimmter Rechtsbegriff (`Wertung`).

## Befunde

* **Amtsvormundschaft (§ 3 Abs 1 und 2, § 4 Abs 1 und 2; `abs1_abs2_getrennt_gerechnet`, `bestellte_amtsvormundschaft_gilt_als`, `jwg_sachwalterschaft_fortfuehren`):** Bestehende gesetzliche Amtsvormundschaften werden beendet, soweit § 211 neu keine Vormundschaft vorsieht, und werden zu Sachwalterschaften; bestellte Amtsvormundschaften gelten als Vormundschaften, bestellte Amtssachwalterschaften als Sachwalterschaften nach § 213; gesetzliche Amtssachwalterschaften nach dem Jugendwohlfahrtsgesetz werden fortgeführt, wenn dessen Voraussetzungen vorliegen.
* **Vaterschaftsanerkenntnis (§ 5; `vaterschaft1989_grenze`, `vaterschaft_ausnahme_nicht_bisherig`, `klagen1989_grenze`):** Für Anerkenntnisse mit Niederschrift vor dem 1. Juli 1989 gilt das bisherige Recht, außer sie wären nach neuem Recht rechtswirksam; für davor eingebrachte Klagen nach §§ 164a und 164b Abs 2 Satz 2 gelten die bisherigen Vorschriften.
* **Vormund, Mitvormundschaft, Pflegevertrag (§§ 6 bis 8; `vormund_erlischt_nur_bei_anderem`, `mitvormundschaft_grenze`, `pflegevertrag_grenze`):** Das Amt des Vormunds eines unehelichen minderjährigen Kindes erlischt zum Inkrafttreten, wenn das neue Gesetz für die gesetzliche Vertretung anderes vorsieht; Mitvormundschaften erlöschen zum Inkrafttreten; vor dem Inkrafttreten bestätigte Pflegeverträge nach § 186 bleiben unberührt.
* **Erziehungsmaßnahme (§ 9; `erziehungsmassnahme_ausschluss`, `erziehungsmassnahme_beispiele`):** Eine gerichtlich angeordnete Erziehungsmaßnahme gilt als Verfügung nach § 176, bei gänzlicher Entfernung des Kindes aus seiner bisherigen Umgebung als Verfügung nach § 176a.

**Annahmen:** Die Tage sind Eingaben und werden nicht auf gültige Kalendertage geprüft. „Vor dem Inkrafttreten“ heißt streng früher als der Inkrafttretenstag (1. Juli 1989). Bei § 7 und § 6 rechnet das Modell den Tag des Inkrafttretens selbst zur Wirkung („mit dem Inkrafttreten“).

## Nicht modelliert

* Alle sieben Dokumente sind modelliert; die Inhalte der in Bezug genommenen Paragraphen (§§ 164a, 164b, 176, 176a, 186, 211, 212, 213, 215 in der alten und der neuen Fassung) und des Jugendwohlfahrtsgesetzes stehen nicht in diesem Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften von 1989 (BGBl. Nr. 162/1989 Art. VI §§ 3 bis 9: Amtsvormundschaft, Vaterschaftsanerkenntnis, Mitvormundschaft, Pflegevertrag, Erziehungsmaßnahme) | `abs1_abs2_getrennt_gerechnet`, `bestellte_amtsvormundschaft_gilt_als`, `jwg_sachwalterschaft_fortfuehren`, `vaterschaft1989_grenze`, `vaterschaft_ausnahme_nicht_bisherig`, `klagen1989_grenze`

namespace AustrianLawLean.ABGB.UebergangVormundschaft1989

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung vor)
open AustrianLawLean.ABGB.Uebergang1983 (bisherigVor)

/-- Inkrafttreten von BGBl. Nr. 162/1989: 1. Juli 1989 (RIS-Metadatum, nicht aus den Dokumentschlüsseln). -/
def inkraft1989 : Datum := ⟨1989, 7, 1⟩

/-- Was nach den Übergangsbestimmungen aus einem bestehenden Amt oder Verhältnis wird. -/
inductive Folge where
  /-- Das Amt ist beendet. -/
  | beendet
  /-- Es wird zur Sachwalterschaft nach § 212 Abs 2 in der neuen Fassung (§ 3 Abs 2). -/
  | wirdSachwalterschaft212
  /-- Es gilt als Vormundschaft nach § 213 neu (§ 4 Abs 1). -/
  | giltAlsVormundschaft213
  /-- Es gilt als Sachwalterschaft nach § 213 neu (§ 4 Abs 1). -/
  | giltAlsSachwalterschaft213
  /-- Es ist als gesetzliche Sachwalterschaft nach § 215 Abs 1 Satz 2 neu fortzuführen (§ 4 Abs 2). -/
  | fortzufuehrenAlsGesetzlicheSachwalterschaft215
  /-- Das Amt erlischt. -/
  | erlischt
  /-- Das Verhältnis bleibt unberührt. -/
  | bleibtUnberuehrt
  deriving DecidableEq, Repr

/-- BGBl. Nr. 162/1989 Art. VI § 3 Abs 1:
    @key art6p3/abs1
    Mit dem Inkrafttreten werden die bestehenden gesetzlichen Amtsvormundschaften beendet, soweit nicht § 211 in der neuen Fassung Vormundschaften vorsieht. Sieht § 211 neu Vormundschaften vor, sagt Abs 1 nichts (`none`). -/
def gesetzlicheAmtsvormundschaftBeendet (paragraph211SiehtVormundschaftVor : Bool) : Option Folge :=
  if paragraph211SiehtVormundschaftVor then none else some .beendet

/-- BGBl. Nr. 162/1989 Art. VI § 3 Abs 2:
    @key art6p3/abs2
    Bestehende gesetzliche Amtsvormundschaften werden zu Sachwalterschaften nach § 212 Abs 2 in der neuen Fassung. -/
def gesetzlicheAmtsvormundschaftWirdSachwalterschaft : Folge := .wirdSachwalterschaft212

/-- Die Art der bestellten Amtsvormundschaft nach § 4 Abs 1. -/
inductive Bestellt where
  | amtsvormundschaft
  | amtssachwalterschaft
  deriving DecidableEq, Repr

/-- BGBl. Nr. 162/1989 Art. VI § 4 Abs 1:
    @key art6p4/abs1
    Die bestellten Amtsvormundschaften gelten als Vormundschaften, die bestellten Amtssachwalterschaften als Sachwalterschaften nach § 213 in der neuen Fassung. -/
def bestellteAmtsvormundschaft : Bestellt → Folge
  | .amtsvormundschaft => .giltAlsVormundschaft213
  | .amtssachwalterschaft => .giltAlsSachwalterschaft213

/-- BGBl. Nr. 162/1989 Art. VI § 4 Abs 2:
    @key art6p4/abs2
    Gesetzliche Amtssachwalterschaften nach dem Jugendwohlfahrtsgesetz sind bei Vorliegen von dessen Voraussetzungen als gesetzliche Sachwalterschaften nach § 215 Abs 1 Satz 2 neu fortzuführen; liegen sie nicht vor, sagt Abs 2 nichts (`none`). -/
def jwgSachwalterschaft (voraussetzungenDesJwgVorhanden : Bool) : Option Folge :=
  if voraussetzungenDesJwgVorhanden then some .fortzufuehrenAlsGesetzlicheSachwalterschaft215 else none

/-- BGBl. Nr. 162/1989 Art. VI § 5 Satz 1:
    @key art6p5/t1/satz1
    Für Voraussetzungen und Verfahren des Wirksamwerdens oder Unwirksamwerdens von Vaterschaftsanerkenntnissen, über die die Niederschrift vor dem Inkrafttreten aufgenommen wurde, gilt das bisherige Recht (`.bisherig`), es sei denn, das Anerkenntnis wäre nach dem neuen Gesetz rechtswirksam (dann sagt der Satz nicht, welches Recht gilt: `.ungeregelt`). Für Niederschriften ab dem Inkrafttreten sagt § 5 nichts (`.ungeregelt`). -/
def vaterschaft1989 (niederschrift : Datum) (nachNeuemRechtWirksam : Bool) : Anwendung :=
  if vor niederschrift inkraft1989 then (if nachNeuemRechtWirksam then .ungeregelt else .bisherig) else .ungeregelt

/-- BGBl. Nr. 162/1989 Art. VI § 5 Satz 2:
    @key art6p5/t1/satz2
    Für Klagen nach §§ 164a und 164b Abs 2 Satz 2, die vor dem Inkrafttreten eingebracht wurden, gelten die bisherigen Vorschriften. -/
def klagen1989 (eingebracht : Datum) : Anwendung := bisherigVor inkraft1989 eingebracht

/-- BGBl. Nr. 162/1989 Art. VI § 6:
    @key art6p6/t1
    Ist für ein minderjähriges uneheliches Kind vor dem Inkrafttreten ein Vormund bestellt worden, so erlischt dessen Amt mit diesem Zeitpunkt, wenn das neue Gesetz für die gesetzliche Vertretung des Kindes anderes vorsieht. Sonst sagt § 6 nichts (`none`). -/
def vormundUneheliches (bestellt : Datum) (vorgesehenAnderes : Bool) : Option Folge :=
  if vor bestellt inkraft1989 && vorgesehenAnderes then some .erlischt else none

/-- BGBl. Nr. 162/1989 Art. VI § 7:
    @key art6p7/t1
    Mit dem Inkrafttreten erlöschen die Mitvormundschaften; für Zeitpunkte vor dem Inkrafttreten sagt § 7 nichts (`none`). -/
def mitvormundschaft (zeitpunkt : Datum) : Option Folge :=
  if vor zeitpunkt inkraft1989 then none else some .erlischt

/-- BGBl. Nr. 162/1989 Art. VI § 8:
    @key art6p8/t1
    Pflegeverträge, die nach § 186 in der bisherigen Fassung vor dem Inkrafttreten gerichtlich bestätigt worden sind, bleiben unberührt; für später bestätigte sagt § 8 nichts (`none`). -/
def pflegevertrag (bestaetigt : Datum) : Option Folge :=
  if vor bestaetigt inkraft1989 then some .bleibtUnberuehrt else none

/-- BGBl. Nr. 162/1989 Art. VI § 9, Verfügung nach § 176:
    @key art6p9/t1
    Die gerichtliche Anordnung einer Erziehungsmaßnahme nach dem bisherigen Jugendwohlfahrtsrecht gilt als Verfügung nach § 176. Ist das Kind dadurch gänzlich aus seiner bisherigen Umgebung entfernt worden (Eingabe `gaenzlichEntfernt`, unbestimmter Rechtsbegriff), gilt sie als Verfügung nach § 176a; Annahme: die beiden schließen einander aus. -/
def giltAlsVerfuegung176 (gaenzlichEntfernt : Wertung) : Wertung := nicht gaenzlichEntfernt

/-- Dieselbe Bestimmung, Verfügung nach § 176a in der neuen Fassung. -/
def giltAlsVerfuegung176a (gaenzlichEntfernt : Wertung) : Wertung := gaenzlichEntfernt

/-- **Befund (Stichtag):** Der Stichtag ist ein gültiger Kalendertag. -/
theorem stichtag_gueltig : inkraft1989.gueltig = true := by
  decide

/-- **Befund (§ 3 Abs 1 und 2):** Beide Absätze werden getrennt gerechnet: Sieht § 211 neu keine Vormundschaft vor, ist die gesetzliche Amtsvormundschaft beendet und wird (nach Abs 2) zur Sachwalterschaft; sieht er sie vor, sagt Abs 1 nichts. Dass beides zugleich gelten kann, ist die offene Wortlautfrage. -/
theorem abs1_abs2_getrennt_gerechnet :
    gesetzlicheAmtsvormundschaftBeendet false = some .beendet ∧ gesetzlicheAmtsvormundschaftBeendet true = none ∧
    gesetzlicheAmtsvormundschaftWirdSachwalterschaft = .wirdSachwalterschaft212 := by
  decide

/-- **Befund (§ 4 Abs 1):** Eine bestellte Amtsvormundschaft gilt als Vormundschaft, eine bestellte Amtssachwalterschaft als Sachwalterschaft nach § 213. -/
theorem bestellte_amtsvormundschaft_gilt_als :
    bestellteAmtsvormundschaft .amtsvormundschaft = .giltAlsVormundschaft213 ∧
    bestellteAmtsvormundschaft .amtssachwalterschaft = .giltAlsSachwalterschaft213 := by
  decide

/-- **Befund (§ 4 Abs 2):** Die gesetzliche Amtssachwalterschaft nach dem Jugendwohlfahrtsgesetz wird nur bei dessen Voraussetzungen fortgeführt; fehlen sie, sagt Abs 2 nichts. -/
theorem jwg_sachwalterschaft_fortfuehren :
    jwgSachwalterschaft true = some .fortzufuehrenAlsGesetzlicheSachwalterschaft215 ∧ jwgSachwalterschaft false = none := by
  decide

/-- **Befund (§ 5 Satz 1, Grenze):** Niederschrift am 30. Juni 1989 ohne Wirksamkeit nach neuem Recht: bisheriges Recht; am 1. Juli 1989: die Vorschrift sagt nichts. -/
theorem vaterschaft1989_grenze :
    vaterschaft1989 ⟨1989, 6, 30⟩ false = .bisherig ∧ vaterschaft1989 ⟨1989, 7, 1⟩ false = .ungeregelt := by
  decide

/-- **Befund (§ 5 Satz 1, Ausnahme):** War das Anerkenntnis nach dem neuen Gesetz rechtswirksam, wird das bisherige Recht nicht angeordnet, für kein Datum. -/
theorem vaterschaft_ausnahme_nicht_bisherig (d : Datum) : vaterschaft1989 d true ≠ .bisherig := by
  unfold vaterschaft1989
  split <;> simp

/-- **Befund (§ 5 Satz 2, Grenze):** Eine am 30. Juni 1989 eingebrachte Klage fällt unter die bisherigen Vorschriften, eine vom 1. Juli 1989 nicht. -/
theorem klagen1989_grenze :
    klagen1989 ⟨1989, 6, 30⟩ = .bisherig ∧ klagen1989 ⟨1989, 7, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (§ 6):** Das Amt des vor dem Inkrafttreten bestellten Vormunds erlischt nur, wenn das neue Gesetz anderes vorsieht; sonst, und für später bestellte Vormünder, sagt § 6 nichts. -/
theorem vormund_erlischt_nur_bei_anderem :
    vormundUneheliches ⟨1989, 6, 30⟩ true = some .erlischt ∧ vormundUneheliches ⟨1989, 6, 30⟩ false = none ∧
    vormundUneheliches ⟨1989, 7, 1⟩ true = none := by
  decide

/-- **Befund (§ 7, Grenze):** Mitvormundschaften sind mit dem 1. Juli 1989 erloschen; für Tage davor sagt § 7 nichts. -/
theorem mitvormundschaft_grenze :
    mitvormundschaft ⟨1989, 6, 30⟩ = none ∧ mitvormundschaft ⟨1989, 7, 1⟩ = some .erlischt ∧
    mitvormundschaft ⟨1995, 1, 1⟩ = some .erlischt := by
  decide

/-- **Befund (§ 8, Grenze):** Ein am 30. Juni 1989 bestätigter Pflegevertrag bleibt unberührt, ein am 1. Juli 1989 bestätigter wird von § 8 nicht erfasst. -/
theorem pflegevertrag_grenze :
    pflegevertrag ⟨1989, 6, 30⟩ = some .bleibtUnberuehrt ∧ pflegevertrag ⟨1989, 7, 1⟩ = none := by
  decide

/-- **Befund (§ 9, Ausschluss und Offenheit):** Die beiden Verfügungen schließen einander aus (nie beide `ja`); bei offener Entfernung bleiben beide offen. -/
theorem erziehungsmassnahme_ausschluss (g : Wertung) :
    ¬ (giltAlsVerfuegung176 g = ja ∧ giltAlsVerfuegung176a g = ja) ∧
    (g = offen → giltAlsVerfuegung176 g = offen ∧ giltAlsVerfuegung176a g = offen) := by
  cases g <;> simp [giltAlsVerfuegung176, giltAlsVerfuegung176a, nicht]

/-- Nicht-Leerheit: gänzlich entfernt (`ja`) gibt § 176a, nicht gänzlich entfernt (`nein`) gibt § 176. -/
theorem erziehungsmassnahme_beispiele :
    giltAlsVerfuegung176a ja = ja ∧ giltAlsVerfuegung176 ja = nein ∧
    giltAlsVerfuegung176 nein = ja ∧ giltAlsVerfuegung176a nein = nein := by
  decide

end AustrianLawLean.ABGB.UebergangVormundschaft1989
