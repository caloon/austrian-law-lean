import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.BVG.VfGHZustaendigkeit
import AustrianLawLean.VfGG.GrundbausteineVfGH
import AustrianLawLean.VfGG.KompetenzfeststellungVfGH

/-!
# Prüfung der Rechtmäßigkeit von Staatsverträgen (§ 66 VfGG, Art 140a B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 66 (`NOR40166684`).

Das Modul erfasst den Abschnitt I des VfGG: Welche Verfahrensregeln auf die Prüfung eines Staatsvertrages anzuwenden sind (Abschnitt H der Gesetzesprüfung oder Abschnitt F der Verordnungsprüfung, je nach Art des Staatsvertrages) und
die vier Maßgaben (Ladung und Vertretung, Inhalt des Erkenntnisses, Zustellung, Inhalt der Kundmachung). Die Zuständigkeit, die Arten der Staatsverträge und die Höchstdauer der Frist stehen in `BVG.VfGHZustaendigkeit` (Art 140a B-VG); die
Abschnitte selbst in `VfGG.VerordnungspruefungVfGH` und `VfGG.GesetzespruefungVfGH`.

Zitate:
* **§ 66 VfGG:**
  * § 66 Satz 1: „Bei Prüfung der Rechtmäßigkeit von Staatsverträgen sind auf die politischen, gesetzändernden und gesetzesergänzenden Staatsverträge und auf die Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, die Bestimmungen des Abschnittes H, auf alle anderen Staatsverträge die Bestimmungen des Abschnittes F sinngemäß mit folgenden Maßgaben anzuwenden:“
  * § 66 Z 1 Satz 1: „Zur Verhandlung sind der Antragsteller und die Verwaltungsbehörde, die den Staatsvertrag abgeschlossen hat, zu laden.“
  * § 66 Z 1 Satz 2: „Zur Vertretung eines vom Bundespräsidenten abgeschlossenen Staatsvertrages ist die Bundesregierung, handelt es sich jedoch um einen Staatsvertrag gemäß Art. 16 Abs. 1 B-VG, die Landesregierung berufen.“
  * § 66 Z 2: „Das Erkenntnis hat auszusprechen, ob der ganze Inhalt des Staatsvertrages oder bestimmte Stellen wegen Rechtswidrigkeit von den zu seiner Vollziehung berufenen Organen nicht anzuwenden sind.“
  * § 66 Z 3 Satz 1: „Das Erkenntnis des Verfassungsgerichtshofes ist auch jener Verwaltungsbehörde zuzustellen, die den Staatsvertrag abgeschlossen hat.“
  * § 66 Z 3 Satz 2: „Hat der Bundespräsident den Staatsvertrag abgeschlossen, so ist das Erkenntnis der Bundesregierung, handelt es sich jedoch um einen Staatsvertrag gemäß Art. 16 Abs. 1 B-VG, der Landesregierung zuzustellen.“
  * § 66 Z 3 Satz 3: „Betrifft das Erkenntnis einen Staatsvertrag, der mit Genehmigung des Nationalrates abgeschlossen wurde, so ist es überdies dem Bundeskanzler zuzustellen, betrifft das Erkenntnis einen Staatsvertrag, der mit Genehmigung eines Landtages abgeschlossen wurde, so ist es überdies dem Landeshauptmann zuzustellen.“
  * § 66 Z 4: „Wird in dem Erkenntnis des Verfassungsgerichtshofes die Rechtswidrigkeit festgestellt, so muss in der nach Art. 140a B-VG im Zusammenhang mit Art. 139 Abs. 5 oder Art. 140 Abs. 5 B-VG zu erlassenden Kundmachung zum Ausdruck gebracht werden, dass der Staatsvertrag nach dem genau zu bezeichnenden Erkenntnis des Verfassungsgerichtshofes von den zu seiner Vollziehung berufenen Organen nicht anzuwenden und die Wirksamkeit eines allfälligen, diesen Staatsvertrag betreffenden Genehmigungsbeschlusses oder einer allfälligen Anordnung, den Staatsvertrag durch Verordnung zu erfüllen, erloschen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 66 (0 Treffer). „0 Treffer“ heißt nur, dass unter „VfGG §66“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung
anders zitiert, ist damit nicht geprüft. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen:**
* **§ 66 Z 1 Satz 2, Vertretung bei Staatsverträgen nach Art 16 Abs 1 B-VG:** Der Text nennt „die Landesregierung“, ohne zu sagen, welche. Das Modell nimmt die Landesregierung des Landes, das den Staatsvertrag abgeschlossen hat (Eingabe `Staatsvertrag.landNachArt16`).
* **§ 66 Z 3 Satz 3, „mit Genehmigung eines Landtages“:** Gemeint ist der Landeshauptmann dieses Landes; das Modell nimmt das Land als Eingabe der Genehmigung.
* **§ 66 Z 3 Satz 2 und 3, Zusammentreffen:** Der Satz 3 („überdies“) tritt zu Satz 2 hinzu; das Modell liefert die Zustellung an die Behörde, an die Regierung und dazu an den Bundeskanzler bzw. Landeshauptmann.

## Befunde

* **Je nach Art ein anderer Abschnitt** (`anwendbarerAbschnitt`, `abschnitt_beispiele`): Politische, gesetzändernde und gesetzesergänzende Staatsverträge und solche zur Änderung der Unionsgrundlagen folgen dem Abschnitt H (Gesetzesprüfung), alle anderen dem Abschnitt F
  (Verordnungsprüfung); das ist dieselbe Unterscheidung wie in `BVG.VfGHZustaendigkeit.anwendbareArt`.
* **Die Zustellung geht an drei Stellen** (`zustellung`): die Behörde, die abgeschlossen hat; die Regierung; bei Genehmigung des Nationalrates oder eines Landtages überdies der Bundeskanzler oder Landeshauptmann.
* **Die Kundmachung verlautbart zwei Dinge** (`kundmachungVerlangt`): die Nichtanwendung nach dem genau bezeichneten Erkenntnis und das Erlöschen der Wirksamkeit eines Genehmigungsbeschlusses oder einer Anordnung, den Staatsvertrag durch Verordnung zu erfüllen.

**Annahmen:**
* Die Regierung nach Z 1 ist die Bundesregierung bei einem vom Bundespräsidenten abgeschlossenen Staatsvertrag, sonst die Landesregierung des abschließenden Landes.

## Mutationstest

`tools/mutiere.py`: 17 Mutanten, 14 gültig, 14 getötet, 0 überlebt, 3 ungültig. Ohne gültigen Mutanten ist `vertretung` (Zuordnung); der Handmutant `.land .tirol` für jedes Land bricht `vertretung_land` (allquantifiziert über alle Länder) und `zustellung_beispiele`.

## Nicht modelliert

* Der Inhalt des Erkenntnisses in der Sache (Rechtswidrigkeit ganz oder bestimmter Stellen) und die Frist für das Außerkrafttreten (Art 140a Z 1 B-VG): `BVG.VfGHZustaendigkeit.fristHoechstdauer`.
* Das Erlöschen der Genehmigung und der Erfüllungsanordnung selbst (Art 140a Z 2 B-VG): `BVG.VfGHZustaendigkeit.erfuellungsanordnungWirksam`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66 VfGG (Staatsverträge: Abschnitt H oder F je nach Art, Vertretung, Ladung, Zustellung an drei Stellen, Inhalt der Kundmachung) | `abschnitt_beispiele`, `vertretung_beispiele`, `zustellung_beispiele`, `kundmachung_maengel`, `bundeskanzler_nur_bei_nationalrat`

namespace AustrianLawLean.VfGG.StaatsvertragspruefungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BVG.VfGHZustaendigkeit (Staatsvertragsart Pruefregel anwendbareArt)
open AustrianLawLean.VfGG.GrundbausteineVfGH
open AustrianLawLean.VfGG.KompetenzfeststellungVfGH (Regierung)

/-! ## Satz 1: welcher Abschnitt gilt -/

/-- Welcher Abschnitt des VfGG sinngemäß anzuwenden ist. -/
inductive Abschnitt where
  /-- Abschnitt F: Prüfung der Gesetzmäßigkeit von Verordnungen. -/
  | f
  /-- Abschnitt H: Prüfung der Verfassungsmäßigkeit von Gesetzen. -/
  | h
  deriving DecidableEq, Repr

/-- Auf politische, gesetzändernde und gesetzesergänzende Staatsverträge und solche, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, ist Abschnitt H, auf alle anderen Abschnitt F sinngemäß anzuwenden.
    Es ist dieselbe Unterscheidung wie Art 140a Satz 2 B-VG (`BVG.VfGHZustaendigkeit.anwendbareArt`).
    @key p66/t1/satz1 -/
def anwendbarerAbschnitt (a : Staatsvertragsart) : Abschnitt :=
  match anwendbareArt a with
  | .art140 => .h
  | .art139 => .f

/-- Alle fünf Arten: vier nach Abschnitt H, die fünfte nach F. -/
theorem abschnitt_beispiele :
    anwendbarerAbschnitt .politisch = .h ∧ anwendbarerAbschnitt .gesetzaendernd = .h ∧
    anwendbarerAbschnitt .gesetzesergaenzend = .h ∧ anwendbarerAbschnitt .unionsgrundlagen = .h ∧
    anwendbarerAbschnitt .andere = .f := by
  decide

/-! ## Z 1: Ladung und Vertretung -/

/-- Wer hat den Staatsvertrag abgeschlossen? -/
inductive Staatsvertrag where
  /-- Ein vom Bundespräsidenten abgeschlossener Staatsvertrag. -/
  | vomBundespraesidenten
  /-- Ein Staatsvertrag nach Art 16 Abs 1 B-VG, den das Land `l` abgeschlossen hat. -/
  | landNachArt16 (l : Bundesland)
  deriving DecidableEq, Repr

/-- Zur Vertretung des Staatsvertrages ist bei einem vom Bundespräsidenten abgeschlossenen Staatsvertrag die Bundesregierung, bei einem nach Art 16 Abs 1 B-VG die Landesregierung berufen.
    @key p66/z1/satz2 -/
def vertretung : Staatsvertrag → Regierung
  | .vomBundespraesidenten => .bund
  | .landNachArt16 l => .land l

/-- Beide Fälle, und das Land ist das abschließende. -/
theorem vertretung_beispiele :
    vertretung .vomBundespraesidenten = Regierung.bund ∧ vertretung (.landNachArt16 .salzburg) = Regierung.land .salzburg ∧
    vertretung (.landNachArt16 .salzburg) ≠ Regierung.land .tirol ∧ vertretung (.landNachArt16 .salzburg) ≠ Regierung.bund := by
  decide

/-- Für jedes Land vertritt dessen eigene Landesregierung. -/
theorem vertretung_land (l : Bundesland) : vertretung (.landNachArt16 l) = Regierung.land l := rfl

/-- Wer zur Verhandlung zu laden ist. -/
inductive Ladung where
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Die Verwaltungsbehörde, die den Staatsvertrag abgeschlossen hat. -/
  | abschliessendeBehoerde
  deriving DecidableEq, Repr

/-- Zur Verhandlung sind der Antragsteller und die Verwaltungsbehörde, die den Staatsvertrag abgeschlossen hat, zu laden.
    @key p66/z1/satz1 -/
def zuLaden : List Ladung := [.antragsteller, .abschliessendeBehoerde]

/-- Zwei Geladene. -/
theorem zuLaden_beispiele : zuLaden.length = 2 ∧ Ladung.antragsteller ∈ zuLaden ∧ Ladung.abschliessendeBehoerde ∈ zuLaden := by decide

/-! ## Z 2 und Z 4: Erkenntnis und Kundmachung -/

/-- Ein Bestandteil des Erkenntnisses oder der Kundmachung. -/
inductive Teil where
  /-- Der Ausspruch, ob der ganze Inhalt des Staatsvertrages oder bestimmte Stellen wegen Rechtswidrigkeit von den zu seiner Vollziehung berufenen Organen nicht anzuwenden sind (Z 2). -/
  | ausspruchNichtAnzuwenden
  /-- Die Kundmachung bringt zum Ausdruck, dass der Staatsvertrag nach dem genau bezeichneten Erkenntnis nicht anzuwenden ist (Z 4). -/
  | kundmachungNichtAnzuwenden
  /-- Die Kundmachung bringt zum Ausdruck, dass die Wirksamkeit eines allfälligen Genehmigungsbeschlusses oder einer Anordnung, den Staatsvertrag durch Verordnung zu erfüllen, erloschen ist (Z 4). -/
  | kundmachungErloschen
  deriving DecidableEq, Repr

/-- Der Ausspruch des Erkenntnisses (Z 2).
    @key p66/z2 -/
def erkenntnisVerlangt : List Teil := [.ausspruchNichtAnzuwenden]

/-- Wird die Rechtswidrigkeit festgestellt, muss die Kundmachung beides zum Ausdruck bringen (Z 4).
    @key p66/z4 -/
def kundmachungVerlangt : List Teil := [.kundmachungNichtAnzuwenden, .kundmachungErloschen]

/-- Fehlt der zweite Inhalt der Kundmachung, fehlt genau er; ohne Ausspruch fehlt der Ausspruch. -/
theorem kundmachung_maengel :
    fehlend kundmachungVerlangt [.kundmachungNichtAnzuwenden] = [Teil.kundmachungErloschen] ∧
    fehlend kundmachungVerlangt [.kundmachungErloschen] = [Teil.kundmachungNichtAnzuwenden] ∧
    fehlend kundmachungVerlangt kundmachungVerlangt = [] ∧
    fehlend erkenntnisVerlangt [] = [Teil.ausspruchNichtAnzuwenden] ∧ fehlend erkenntnisVerlangt [.ausspruchNichtAnzuwenden] = [] := by
  decide

/-! ## Z 3: Zustellung -/

/-- Wer genehmigt hat. -/
inductive Genehmigung where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Ein Landtag des Landes `l`. -/
  | landtag (l : Bundesland)
  /-- Keine Genehmigung durch ein Vertretungsorgan. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Empfänger der Zustellung. -/
inductive Empfaenger where
  /-- Die Verwaltungsbehörde, die den Staatsvertrag abgeschlossen hat. -/
  | abschliessendeBehoerde
  /-- Eine Regierung. -/
  | regierung (r : Regierung)
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Der Landeshauptmann des Landes `l`. -/
  | landeshauptmann (l : Bundesland)
  deriving DecidableEq, Repr

/-- Das Erkenntnis ist zuzustellen: der Verwaltungsbehörde, die den Staatsvertrag abgeschlossen hat (Satz 1); hat ihn der Bundespräsident abgeschlossen, der Bundesregierung, bei einem Staatsvertrag nach Art 16 Abs 1 B-VG der Landesregierung (Satz 2); überdies
    dem Bundeskanzler, wenn der Nationalrat, dem Landeshauptmann, wenn ein Landtag genehmigt hat (Satz 3).
    @key p66/z3/satz1, p66/z3/satz2, p66/z3/satz3 -/
def zustellung (v : Staatsvertrag) (g : Genehmigung) : List Empfaenger :=
  [.abschliessendeBehoerde, .regierung (vertretung v)] ++
    (match g with
      | .nationalrat => [.bundeskanzler]
      | .landtag l => [.landeshauptmann l]
      | .keine => [])

/-- Alle Zweige: Bundespräsident mit Nationalrat, Land nach Art 16 mit Landtag, ohne Genehmigung. -/
theorem zustellung_beispiele :
    zustellung .vomBundespraesidenten .nationalrat = [.abschliessendeBehoerde, .regierung .bund, .bundeskanzler] ∧
    zustellung (.landNachArt16 .tirol) (.landtag .tirol) = [.abschliessendeBehoerde, .regierung (.land .tirol), .landeshauptmann .tirol] ∧
    zustellung .vomBundespraesidenten .keine = [.abschliessendeBehoerde, .regierung .bund] ∧
    zustellung (.landNachArt16 .tirol) .keine = [.abschliessendeBehoerde, .regierung (.land .tirol)] := by
  decide

/-- Der Bundeskanzler bekommt das Erkenntnis nur bei Genehmigung des Nationalrates, nicht bei der eines Landtages. -/
theorem bundeskanzler_nur_bei_nationalrat (v : Staatsvertrag) :
    Empfaenger.bundeskanzler ∈ zustellung v .nationalrat ∧ Empfaenger.bundeskanzler ∉ zustellung v (.landtag .wien) ∧
    Empfaenger.bundeskanzler ∉ zustellung v .keine := by
  cases v <;> simp [zustellung]

end AustrianLawLean.VfGG.StaatsvertragspruefungVfGH
