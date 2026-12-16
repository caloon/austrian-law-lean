import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Familienzuschläge, Schulungszuschlag und Anrechnung vorübergehender Erwerbstätigkeit (Art. 2 §§ 20 und 21a AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 20 (`NOR40272227`), Art. 2 § 21a (`NOR40053737`).

§ 20 AlVG setzt das Arbeitslosengeld aus Grundbetrag, Familienzuschlägen und Ergänzungsbetrag zusammen, regelt die Familienzuschläge für Kinder und Partner und den Schulungszuschlag mit 2,27 €, dem Dreifachen ab vier und dem Fünffachen ab zwölf Monaten bis zum Grenzbetrag von 46,67 €. § 21a rechnet Einkommen aus einer vorübergehenden Erwerbstätigkeit zu 90 vH über der Geringfügigkeitsgrenze an. Alle Beträge sind Cent. Der Grundbetrag und der Ergänzungsbetrag stehen in § 21 und kommen als Eingabe. Die Höhe der Geringfügigkeitsgrenze (§ 5 Abs 2 ASVG), der Kinderzuschuss (§ 262 Abs 2 ASVG) und der Anpassungsfaktor (§ 108f ASVG) sind ebenfalls Eingaben und stehen nicht in diesem Gesetzestext.

Zitate:
* **Art. 2 § 20 AlVG:**
  * § 20 Abs 1: „Das Arbeitslosengeld besteht aus dem Grundbetrag und den Familienzuschlägen sowie einem allfälligen Ergänzungsbetrag.“
  * § 20 Abs 2: „Familienzuschläge sind für Kinder und Enkel, Stiefkinder, Wahlkinder und Pflegekinder zu gewähren, wenn der Arbeitslose zum Unterhalt des jeweiligen Angehörigen tatsächlich wesentlich beiträgt und für diesen ein Anspruch auf Familienbeihilfe besteht.“
  * § 20 Abs 3: „Familienzuschläge sind für Ehegatten (Lebensgefährten), die kein Einkommen erzielen, das die Geringfügigkeitsgrenze des § 5 Abs. 2 ASVG für den Kalendermonat übersteigt, zu gewähren, wenn der Arbeitslose zu dessen Unterhalt tatsächlich wesentlich beiträgt und mindestens ein Familienzuschlag gemäß Abs. 2 für eine im gemeinsamen Haushalt mit dem Arbeitslosen lebende oder der Obsorge des Arbeitslosen oder des Ehegatten (Lebensgefährten) obliegende Person, die minderjährig ist oder für die eine Familienbeihilfe wegen Behinderung gebührt, gewährt wird.“
  * § 20 Abs 4: „Der Familienzuschlag beträgt für jede zuschlagsberechtigte Person täglich ein Dreißigstel des Kinderzuschusses gemäß § 262 Abs. 2 ASVG, kaufmännisch gerundet auf einen Cent.“
  * § 20 Abs 5: „Abs. 3 ist auf eingetragene Partner(innen) ebenso wie auf Lebensgefährtinnen sinngemäß anzuwenden.“
  * § 20 Abs 6 Satz 1: „Für die Dauer der Teilnahme an Maßnahmen der Nach- und Umschulung sowie zur Wiedereingliederung in den Arbeitsmarkt im Auftrag des Arbeitsmarktservice gebührt zusätzlich zum täglichen Arbeitslosengeld zur Abgeltung der mit der Teilnahme an solchen Maßnahmen verbundenen Mehraufwendungen ein Zusatzbetrag (Schulungszuschlag) in der Höhe von 2,27 € täglich.“
  * § 20 Abs 6 Satz 2: „Dauert die Maßnahme mindestens vier Monate, gebührt der dreifache Schulungszuschlag.“
  * § 20 Abs 6 Satz 3: „Dauert die Maßnahme mindestens zwölf Monate, gebührt der fünffache Schulungszuschlag, soweit dadurch das insgesamt täglich gebührende Arbeitslosengeld von 46,67 € (Grenzbetrag) nicht überschritten wird.“
  * § 20 Abs 6 Satz 4: „Wenn die mit der Teilnahme an Maßnahmen verbundenen Mehrkosten durch eine Zuschussleistung vom Träger der Einrichtung nach § 18 Abs. 6 lit. e gedeckt werden, gebührt kein Schulungszuschlag.“
  * § 20 Abs 6 Satz 5: „Leistet ein anderer Ausbildungsträger oder ein Betrieb, bei dem die Qualifizierung erfolgt, eine Zuschussleistung, so gebührt maximal der dreifache Schulungszuschlag.“
  * § 20 Abs 6 Satz 6: „Der Schulungszuschlag sowie der Grenzbetrag für den fünffachen Schulungszuschlag ist jährlich, erstmals für das Jahr 2024, mit dem Anpassungsfaktor gemäß § 108f ASVG zu vervielfachen und kaufmännisch auf einen Cent zu runden.“
  * § 20 Abs 6 Satz 7: „Zuschussleistungen von Ausbildungsträgern und Betrieben sind nur in einem Ausmaß zulässig, das die Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG nicht überschreitet.“
  * § 20 Abs 6 Satz 8: „…“
* **Art. 2 § 21a AlVG:**
  * § 21a Abs 1 Satz 1: „Das aus vorübergehender Erwerbstätigkeit erzielte Nettoeinkommen in einem Kalendermonat ist auf das an den verbleibenden Anspruchstagen gebührende Arbeitslosengeld in diesem Kalendermonat anzurechnen.“
  * § 21a Abs 1 Satz 2: „Als vorübergehende Erwerbstätigkeit gelten Beschäftigungen, die für weniger als vier Wochen vereinbart wurden, und selbständige Erwerbstätigkeiten, die weniger als vier Wochen lang ausgeübt werden.“
  * § 21a Abs 2: „Als Nettoeinkommen im Sinne des Abs. 1 gilt das auf der Lohnbestätigung bzw. auf der Honorarnote ausgewiesene Einkommen abzüglich der abgeführten Steuern und Sozialversicherungsbeiträge.“
  * § 21a Abs 3: „Bei der Anwendung des Abs. 1 ist der tägliche Anrechnungsbetrag in der Weise zu ermitteln, dass das Nettoeinkommen um den der Geringfügigkeitsgrenze für den Kalendermonat gemäß § 5 Abs. 2 ASVG entsprechenden Betrag zu vermindern und 90 vH des verbleibenden Betrages durch die Zahl der Tage im Kalendermonat zu teilen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §20“ und „AlVG §21a“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 20 (1 Treffer), § 21a (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.
* **RS0106786** (`ECLI:AT:OGH0002:1996:RS0106786`, 1Ob2292/96g; 3Ob250/97d; 1997-10-29), zu § 20: »Der Familienzuschlag zum Arbeitslosengeld beziehungsweise zur Notstandshilfe für den Lebensgefährten des Unterhaltsschuldners ist nicht in die Bemessungsgrundlage für den Kindesunterhalt einzubeziehen.« Der Rechtssatz betrifft die Unterhaltsbemessung und nicht die Höhe des Arbeitslosengeldes (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 20 Abs 6 Satz 3: „soweit dadurch das insgesamt täglich gebührende Arbeitslosengeld von 46,67 € (Grenzbetrag) nicht überschritten wird“. Das Modell bietet zwei Lesarten: der Zuschlag wird nur so weit gewährt, wie die Grenze es zulässt, mindestens aber der Dreifache, oder der Fünffache gebührt ganz oder gar nicht (`Leistungshoehe.GrenzLesart`, `Leistungshoehe.zuschlag_beispiele`).
* § 20 Abs 6 Satz 6: Ob die jährliche Vervielfachung auf den im Vorjahr gerundeten Wert oder stets auf den Grundwert zurückgeht, sagt der Text nicht; das Modell rechnet Jahr für Jahr aus dem gerundeten Vorjahreswert (`Leistungshoehe.wertNachAnpassungen`).
* § 21a Abs 3: Der Text nennt keine Rundung des täglichen Anrechnungsbetrags; das Modell gibt ihn als Bruch zurück (`Leistungshoehe.anrechnung_beispiele`). Ob ein Nettoeinkommen unter der Grenze null ergibt oder keine Anrechnung auslöst, ist dasselbe Ergebnis.
* § 21a Abs 1 Satz 1: „auf das ... gebührende Arbeitslosengeld ... anzurechnen“: Das Modell zieht den täglichen Anrechnungsbetrag vom täglichen Arbeitslosengeld ab, nicht unter null (`Leistungshoehe.nach_anrechnung_beispiele`).

## Befunde

* **Zusammensetzung und Familienzuschläge (`Leistungshoehe.tagesbetrag_beispiele`, `Leistungshoehe.kind_beispiele`, `Leistungshoehe.partner_beispiele`, `Leistungshoehe.familienzuschlag_beispiele`).**
* **Der Schulungszuschlag nach Dauerstufen mit beidseitigen Grenzfällen (`Leistungshoehe.dauerstufe_beispiele`, `Leistungshoehe.zuschlag_beispiele`, `Leistungshoehe.zuschuss_beispiele`).**
* **Jährliche Anpassung mit kaufmännischer Rundung (`Leistungshoehe.anpassung_beispiele`).**
* **Anrechnung vorübergehender Erwerbstätigkeit (`Leistungshoehe.vorUebergehend_beispiele`, `Leistungshoehe.netto_beispiele`, `Leistungshoehe.anrechnung_beispiele`, `Leistungshoehe.nach_anrechnung_beispiele`).**

**Annahmen:** (1) Alle Beträge sind Cent; Grundbetrag, Ergänzungsbetrag, Geringfügigkeitsgrenze, Kinderzuschuss und Anpassungsfaktor (in Tausendstel) sind Eingaben. (2) Der Schulungszuschlag von 2,27 € und der Grenzbetrag von 46,67 € sind die Werte des Gesetzestextes; die Anpassung ab dem Jahr 2024 folgt aus den Faktoren, die der Aufrufer liefert. (3) Der Familienzuschlag für Kinder und Partner hängt an Wertungen („tatsächlich wesentlich“), die offen bleiben dürfen.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 90 Mutanten, 86 gültig, 85 getötet, 1 überlebt, 4 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: wertNachAnpassungen; gezielt von Hand mutiert (Grundwert plus eins, Faltung von rechts): beide getötet. Überlebender (1), gleichwertig: vertauschte Argumente einer inneren Kleene-Konjunktion in familienzuschlagKind. Die Kleene-Verknüpfungen der Wertungen sind nach ihrer Tabelle (Grundlagen/Wertung.lean) in beiden Argumenten vertauschbar.

## Nicht modelliert

* @nicht-modelliert art2p20/abs6/satz8: Anmerkung des RIS zum Außerkrafttreten eines Absatzes, keine Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21a AlVG | `tagesbetrag_beispiele`, `kind_beispiele`, `partner_beispiele`, `familienzuschlag_beispiele`, `anpassung_beispiele`, `dauerstufe_beispiele`

namespace AustrianLawLean.AlVG.Leistungshoehe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 20: Zusammensetzung, Familienzuschläge und Schulungszuschlag (alle Beträge in Cent) -/

/-- Abs 1: Das Arbeitslosengeld besteht aus dem Grundbetrag, den Familienzuschlägen und einem allfälligen Ergänzungsbetrag (Tagesbeträge in Cent;
    Grundbetrag und Ergänzungsbetrag sind Eingaben).
    @key art2p20/abs1 -/
def tagesbetrag (grundbetrag familienzuschlaege ergaenzungsbetrag : Nat) : Nat :=
  grundbetrag + familienzuschlaege + ergaenzungsbetrag

/-- Abs 2: Familienzuschlag für Kinder, Enkel, Stiefkinder, Wahlkinder und Pflegekinder: nur wenn die Person zu diesem Kreis gehört, der
    Arbeitslose zum Unterhalt tatsächlich wesentlich beiträgt (Wertung) und Anspruch auf Familienbeihilfe besteht.
    @key art2p20/abs2 -/
def familienzuschlagKind (kreisKinderEnkel : Bool) (beitragWesentlich : Wertung) (familienbeihilfe : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool kreisKinderEnkel) (Wertung.und beitragWesentlich (Wertung.ofBool familienbeihilfe))

/-- Abs 3 und Abs 5: Familienzuschlag für Ehegatten, eingetragene Partner und Lebensgefährten: das Einkommen übersteigt die Geringfügigkeitsgrenze
    nicht, der Arbeitslose trägt tatsächlich wesentlich zum Unterhalt bei (Wertung), und mindestens ein Familienzuschlag nach Abs 2 wird für
    eine im gemeinsamen Haushalt oder in der Obsorge lebende minderjährige oder behinderte Person gewährt (hier: ihre Zahl).
    @key art2p20/abs3, art2p20/abs5 -/
def familienzuschlagPartner (einkommen geringfuegigkeitsgrenze : Nat) (beitragWesentlich : Wertung) (zuschlaegeImHaushalt : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (einkommen ≤ geringfuegigkeitsgrenze))
    (Wertung.und beitragWesentlich (Wertung.ofBool (1 ≤ zuschlaegeImHaushalt)))

/-- Abs 4: Der Familienzuschlag beträgt täglich ein Dreißigstel des Kinderzuschusses nach § 262 Abs 2 ASVG, kaufmännisch auf einen Cent gerundet
    (Kinderzuschuss in Cent).
    @key art2p20/abs4 -/
def familienzuschlagBetrag (kinderzuschuss : Nat) : Nat := (kinderzuschuss + 15) / 30

/-- Abs 6 Satz 1: Der Grundbetrag des Schulungszuschlags: 2,27 € täglich, in Cent.
    @key art2p20/abs6/satz1 -/
def schulungszuschlagGrund : Nat := 227

/-- Abs 6 Satz 3: Der Grundbetrag des Grenzbetrags für den fünffachen Schulungszuschlag: 46,67 €, in Cent.
    @key art2p20/abs6/satz3 -/
def grenzbetragGrund : Nat := 4667

/-- Abs 6 Satz 6: Ein Betrag wird mit dem Anpassungsfaktor (in Tausendstel) vervielfacht und kaufmännisch auf einen Cent gerundet. -/
def valorisieren (betrag faktorTausendstel : Nat) : Nat := (betrag * faktorTausendstel + 500) / 1000

/-- Abs 6 Satz 6: Der Wert nach den jährlichen Anpassungen (erstmals für das Jahr 2024): Jahr für Jahr vervielfacht und gerundet.
    @key art2p20/abs6/satz6 -/
def wertNachAnpassungen (grundwert : Nat) (faktoren : List Nat) : Nat := faktoren.foldl valorisieren grundwert

/-- Die Dauerstufen des Abs 6 Satz 1 bis 3. -/
inductive Dauerstufe where
  | unterVierMonate
  | abVierMonate
  | abZwoelfMonate
  deriving DecidableEq, Repr

/-- Ob eine Maßnahme von `beginn` bis `ende` (letzter Tag) mindestens `monate` Monate dauert. -/
def dauertMindestens (beginn ende : Datum) (monate : Nat) : Bool :=
  Datum.le (Datum.vortag (Datum.plusMonate beginn monate)) ende

/-- Abs 6 Satz 2 und 3: Die Dauerstufe einer Maßnahme (mindestens vier Monate, mindestens zwölf Monate).
    @key art2p20/abs6/satz2 -/
def dauerstufe (beginn ende : Datum) : Dauerstufe :=
  if dauertMindestens beginn ende 12 then .abZwoelfMonate
  else if dauertMindestens beginn ende 4 then .abVierMonate
  else .unterVierMonate

/-- Wie der Grenzbetrag bei der fünffachen Zuschlagshöhe wirkt: Der Zuschlag wird nur so weit gewährt, wie die Grenze es zulässt (nicht unter dem
    Dreifachen), oder der Fünffache nur ganz oder gar nicht (sonst das Dreifache). Der Text sagt „soweit“; beides ist vertretbar. -/
inductive GrenzLesart where
  | soweit
  | ganzOderGar
  deriving DecidableEq, Repr

/-- Abs 6 Satz 1 bis 5: Der tägliche Schulungszuschlag (Cent). Er beträgt den einfachen Zuschlag, ab vier Monaten den dreifachen, ab zwölf Monaten
    den fünffachen, soweit das insgesamt gebührende tägliche Arbeitslosengeld (ohne Zuschlag: `alg`) den Grenzbetrag nicht überschreitet; deckt
    der Träger der Einrichtung die Mehrkosten durch einen Zuschuss, gebührt nichts; leistet ein anderer Ausbildungsträger oder Betrieb einen Zuschuss,
    höchstens der dreifache.
    @key art2p20/abs6/satz1, art2p20/abs6/satz2, art2p20/abs6/satz3, art2p20/abs6/satz4, art2p20/abs6/satz5 -/
def schulungszuschlag (lesart : GrenzLesart) (zuschlag grenzbetrag alg : Nat) (stufe : Dauerstufe) (zuschussTraeger zuschussAnderer : Bool) : Nat :=
  if zuschussTraeger then 0
  else
    let roh :=
      match stufe with
      | .unterVierMonate => zuschlag
      | .abVierMonate => 3 * zuschlag
      | .abZwoelfMonate =>
        match lesart with
        | .soweit => max (3 * zuschlag) (min (5 * zuschlag) (grenzbetrag - alg))
        | .ganzOderGar => if alg + 5 * zuschlag ≤ grenzbetrag then 5 * zuschlag else 3 * zuschlag
    if zuschussAnderer then min roh (3 * zuschlag) else roh

/-- Abs 6 Satz 7: Zuschussleistungen von Ausbildungsträgern und Betrieben sind nur zulässig, soweit sie die Geringfügigkeitsgrenze nicht überschreiten.
    @key art2p20/abs6/satz7 -/
def zuschussZulaessig (zuschuss geringfuegigkeitsgrenze : Nat) : Bool := zuschuss ≤ geringfuegigkeitsgrenze

/-! ## § 21a: Anrechnung von Einkommen aus vorübergehender Erwerbstätigkeit -/

/-- Abs 1 Satz 2: Vorübergehend ist eine Beschäftigung, die für weniger als vier Wochen vereinbart wurde, oder eine selbständige Erwerbstätigkeit,
    die weniger als vier Wochen lang ausgeübt wird (hier: die Zahl der Tage).
    @key art2p21a/abs1/satz2 -/
def vorUebergehend (tage : Nat) : Bool := tage < 28

/-- Abs 2: Nettoeinkommen: das ausgewiesene Einkommen abzüglich der abgeführten Steuern und Sozialversicherungsbeiträge (Cent).
    @key art2p21a/abs2 -/
def nettoeinkommen (ausgewiesen steuern sozialversicherung : Nat) : Nat :=
  ausgewiesen - steuern - sozialversicherung

/-- Abs 3: Der tägliche Anrechnungsbetrag: das Nettoeinkommen, vermindert um die Geringfügigkeitsgrenze des Kalendermonats, davon 90 vH, geteilt
    durch die Zahl der Tage im Kalendermonat. Als Bruch (Zähler, Nenner) in Cent, weil der Text keine Rundung nennt; ein Nettoeinkommen unter der
    Grenze ergibt null.
    @key art2p21a/abs3 -/
def anrechnungTag (netto geringfuegigkeitsgrenze jahr monat : Nat) : Nat × Nat :=
  (90 * (netto - geringfuegigkeitsgrenze), 100 * Datum.tageImMonat jahr monat)

/-- Abs 1 Satz 1: Das Nettoeinkommen wird auf das an den verbleibenden Anspruchstagen gebührende Arbeitslosengeld angerechnet: je Anspruchstag
    bleibt das Arbeitslosengeld abzüglich des täglichen Anrechnungsbetrags, nicht unter null (als Bruch: Zähler, Nenner, in Cent).
    @key art2p21a/abs1/satz1 -/
def tagesbetragNachAnrechnung (alg : Nat) (anrechnung : Nat × Nat) : Nat × Nat :=
  (alg * anrechnung.2 - anrechnung.1, anrechnung.2)

/-! ## Beispiele und Sätze -/

/-- Befund: Das Arbeitslosengeld ist die Summe seiner drei Teile. -/
theorem tagesbetrag_beispiele : tagesbetrag 3000 200 150 = 3350 ∧ tagesbetrag 0 0 0 = 0 ∧ tagesbetrag 3000 0 0 = 3000 := by decide

/-- Befund: Familienzuschlag für Kinder: alle drei Voraussetzungen; ein Nein schlägt offen. -/
theorem kind_beispiele :
    familienzuschlagKind true .ja true = .ja ∧
    familienzuschlagKind false .ja true = .nein ∧
    familienzuschlagKind true .nein true = .nein ∧
    familienzuschlagKind true .ja false = .nein ∧
    familienzuschlagKind true .offen true = .offen ∧
    familienzuschlagKind true .offen false = .nein := by decide

/-- Befund: Familienzuschlag für den Partner: Einkommen höchstens an der Grenze, wesentlicher Beitrag, mindestens ein Zuschlag nach Abs 2. -/
theorem partner_beispiele :
    familienzuschlagPartner 55000 55000 .ja 1 = .ja ∧
    familienzuschlagPartner 55001 55000 .ja 1 = .nein ∧
    familienzuschlagPartner 0 55000 .ja 0 = .nein ∧
    familienzuschlagPartner 0 55000 .nein 2 = .nein ∧
    familienzuschlagPartner 0 55000 .offen 2 = .offen ∧
    familienzuschlagPartner 100 55000 .ja 2 = .ja := by decide

/-- Befund: Ein Dreißigstel, kaufmännisch gerundet: 15 Cent Rest rundet auf, 14 ab. -/
theorem familienzuschlag_beispiele :
    familienzuschlagBetrag 3000 = 100 ∧ familienzuschlagBetrag 3014 = 100 ∧ familienzuschlagBetrag 3015 = 101 ∧
    familienzuschlagBetrag 0 = 0 ∧ familienzuschlagBetrag 14 = 0 ∧ familienzuschlagBetrag 15 = 1 := by decide

/-- Befund: Die Grundbeträge des Schulungszuschlags und die jährliche Anpassung (Faktor in Tausendstel): 227 Cent mal 1,058 sind 240,166, also 240. -/
theorem anpassung_beispiele :
    schulungszuschlagGrund = 227 ∧ grenzbetragGrund = 4667 ∧
    valorisieren 227 1000 = 227 ∧ valorisieren 227 1058 = 240 ∧ valorisieren 4667 1058 = 4938 ∧
    valorisieren 1 1500 = 2 ∧ valorisieren 1 1499 = 1 ∧
    wertNachAnpassungen 227 [] = 227 ∧ wertNachAnpassungen 227 [1058] = 240 ∧ wertNachAnpassungen 227 [1058, 1100] = 264 := by decide

/-- Befund: Dauerstufen mit beidseitigen Grenzfällen: vier Monate ab 1. 3. enden am 30. 6., zwölf Monate ab 1. 3. 2026 am 28. 2. 2027. -/
theorem dauerstufe_beispiele :
    dauerstufe ⟨2026, 3, 1⟩ ⟨2026, 6, 29⟩ = .unterVierMonate ∧
    dauerstufe ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ = .abVierMonate ∧
    dauerstufe ⟨2026, 3, 1⟩ ⟨2027, 2, 27⟩ = .abVierMonate ∧
    dauerstufe ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = .abZwoelfMonate := by decide +kernel

/-- Befund: Der Schulungszuschlag nach Dauer: 227, 681, 1135; die Grenze begrenzt den Fünffachen nach der Lesart „soweit“ auf den Rest unter 4667,
    nicht unter dem Dreifachen; nach der Lesart „ganz oder gar nicht“ fällt er auf das Dreifache. -/
theorem zuschlag_beispiele :
    schulungszuschlag .soweit 227 4667 2000 .unterVierMonate false false = 227 ∧
    schulungszuschlag .soweit 227 4667 2000 .abVierMonate false false = 681 ∧
    schulungszuschlag .soweit 227 4667 2000 .abZwoelfMonate false false = 1135 ∧
    schulungszuschlag .soweit 227 4667 3600 .abZwoelfMonate false false = 1067 ∧
    schulungszuschlag .ganzOderGar 227 4667 3600 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .soweit 227 4667 4500 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .ganzOderGar 227 4667 3532 .abZwoelfMonate false false = 1135 ∧
    schulungszuschlag .ganzOderGar 227 4667 3533 .abZwoelfMonate false false = 681 ∧
    schulungszuschlag .soweit 227 4667 2000 .abZwoelfMonate true false = 0 ∧
    schulungszuschlag .soweit 227 4667 2000 .abZwoelfMonate false true = 681 ∧
    schulungszuschlag .soweit 227 4667 2000 .abVierMonate false true = 681 ∧
    schulungszuschlag .soweit 227 4667 2000 .unterVierMonate false true = 227 ∧
    schulungszuschlag .soweit 227 4667 2000 .unterVierMonate true true = 0 := by decide

/-- Befund: Zuschüsse sind bis zur Geringfügigkeitsgrenze zulässig, nicht darüber. -/
theorem zuschuss_beispiele :
    zuschussZulaessig 55000 55000 = true ∧ zuschussZulaessig 55001 55000 = false ∧ zuschussZulaessig 0 55000 = true := by decide

/-- Befund: Vorübergehend ist, was weniger als vier Wochen (28 Tage) dauert. -/
theorem vorUebergehend_beispiele :
    vorUebergehend 27 = true ∧ vorUebergehend 28 = false ∧ vorUebergehend 0 = true := by decide

/-- Befund: Das Nettoeinkommen: abzüglich Steuern und Sozialversicherung, nie unter null. -/
theorem netto_beispiele :
    nettoeinkommen 100000 10000 12000 = 78000 ∧ nettoeinkommen 100000 0 0 = 100000 ∧ nettoeinkommen 1000 2000 0 = 0 ∧
    nettoeinkommen 100000 10000 0 = 90000 ∧ nettoeinkommen 100000 0 12000 = 88000 := by decide

/-- Befund: Der tägliche Anrechnungsbetrag: 90 vH des Nettoeinkommens über der Grenze, geteilt durch die Tage des Monats (Februar 2026: 28, Dezember: 31);
    unter der Grenze nichts. -/
theorem anrechnung_beispiele :
    anrechnungTag 100000 55000 2026 2 = (90 * 45000, 2800) ∧
    anrechnungTag 100000 55000 2026 12 = (90 * 45000, 3100) ∧
    anrechnungTag 55000 55000 2026 12 = (0, 3100) ∧
    anrechnungTag 40000 55000 2026 12 = (0, 3100) := by decide

/-- Befund: Je Anspruchstag bleibt das Arbeitslosengeld abzüglich der Anrechnung (hier 40 Euro, Anrechnung 4050000/3100 Cent, also etwa 13,06 Euro);
    nie unter null. -/
theorem nach_anrechnung_beispiele :
    tagesbetragNachAnrechnung 4000 (4050000, 3100) = (4000 * 3100 - 4050000, 3100) ∧
    tagesbetragNachAnrechnung 4000 (0, 3100) = (4000 * 3100, 3100) ∧
    tagesbetragNachAnrechnung 1000 (4050000, 3100) = (0, 3100) := by decide

end AustrianLawLean.AlVG.Leistungshoehe
