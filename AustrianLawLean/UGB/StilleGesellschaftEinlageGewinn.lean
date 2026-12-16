import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGGeschaeftsfuehrung

/-!
# Stille Gesellschaft: Einlage, Gewinn und Verlust, Kontrollrecht (§§ 180 bis 183 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 180 (`NOR40069920`), § 181 (`NOR12021906`), § 182 (`NOR12021907`), § 183 (`NOR40069921`).

Zitate:
* **§ 180 UGB:**
  * § 180: „Zur Erhöhung der vereinbarten oder zur Ergänzung der durch Verlust verminderten Einlage ist der stille Gesellschafter nicht verpflichtet.“
* **§ 181 UGB:**
  * § 181 Abs 1: „Ist der Anteil des stillen Gesellschafters am Gewinn und Verlust nicht bestimmt, so gilt ein den Umständen nach angemessener Anteil als bedungen.“
  * § 181 Abs 2: „Im Gesellschaftsvertrag kann bestimmt werden, daß der stille Gesellschafter nicht am Verlust beteiligt sein soll; seine Beteiligung am Gewinn kann nicht ausgeschlossen werden.“
  * § 181 Abs 3: „Ist im Gesellschaftsvertrag nur der Anteil am Gewinn oder am Verlust bestimmt, so gilt die Bestimmung im Zweifel für Gewinn und Verlust.“
* **§ 182 UGB:**
  * § 182 Abs 1: „Am Schluß jedes Geschäftsjahres ist der Gewinn oder Verlust zu berechnen und der auf den stillen Gesellschafter fallende Gewinn auszuzahlen.“
  * § 182 Abs 2 Satz 1: „Der stille Gesellschafter nimmt an dem Verlust nur bis zum Betrag seiner eingezahlten oder rückständigen Einlage teil.“
  * § 182 Abs 2 Satz 2: „Er ist nicht verpflichtet, den bezogenen Gewinn wegen späterer Verluste zurückzuzahlen; jedoch wird, solange seine Einlage durch Verlust vermindert ist, der jährliche Gewinn zur Deckung des Verlustes verwendet.“
  * § 182 Abs 3: „Der Gewinn, der von dem stillen Gesellschafter nicht behoben wird, vermehrt dessen Einlage nicht, sofern nicht ein anderes vereinbart ist.“
* **§ 183 UGB:**
  * § 183 Abs 1: „Der stille Gesellschafter ist berechtigt, die abschriftliche Mitteilung des Jahresabschlusses oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, einer sonstigen Abrechnung zu verlangen und dessen Richtigkeit unter Einsicht der Bücher und Schriften zu prüfen.“
  * § 183 Abs 2: „Die im § 118 dem von der Geschäftsführung ausgeschlossenen Gesellschafter eingeräumten weiteren Rechte stehen dem stillen Gesellschafter nicht zu.“
  * § 183 Abs 3: „Auf Antrag des stillen Gesellschafters kann das Gericht, wenn wichtige Gründe vorliegen, die Mitteilung eines Status oder sonstiger Aufklärungen sowie die Vorlage der Bücher und Schriften jederzeit anordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 180 (0 Treffer), § 181 (0 Treffer), § 182 (0 Treffer),
§ 183 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm „UGB §180“ usw. ist im RIS (Justiz) nichts
verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft.

## Spannungen

* **Wortlautfrage zu § 181 Abs 2 und Abs 1:** Abs 2 Satz 1 sagt, die Beteiligung am Gewinn „kann nicht ausgeschlossen werden“. Was
  an die Stelle eines unwirksamen Gewinnausschlusses tritt (der angemessene Anteil nach Abs 1 oder der übrige Vertragsinhalt), sagt
  der Text nicht; das Modell antwortet `Anteil.ausschlussUnwirksam` und rechnet keinen Ersatzanteil.
* **Wortlautfrage zu § 182 Abs 2 Satz 1:** „eingezahlten oder rückständigen Einlage“: Das Modell rechnet die Verlustteilnahme bis zur
  vereinbarten Einlage (eingezahlt und rückständig zusammen); ob die rückständige Einlage nur im Innenverhältnis zählt, sagt der Text nicht.

## Befunde

* **Keine Nachschusspflicht kraft Gesetzes (`nachschuss_ohne_vereinbarung`, `nachschuss_vereinbart_offen`):** § 180 verneint die
  Pflicht zur Erhöhung oder Ergänzung der Einlage; ob eine Vereinbarung sie begründen kann, sagt der Text nicht (Ergebnis `offen`).
* **Gewinn nicht ausschließbar, Verlust ausschließbar (`gewinnausschluss_unwirksam`, `verlustausschluss_zulaessig`):** Abs 2 Satz 1.
* **Angemessener Anteil nur ohne jede Bestimmung (`beide_unbestimmt_angemessen`):** Abs 1.
* **Einseitige Bestimmung im Zweifel für beides (`einseitig_gewinn_zweifel`, `einseitig_verlust_zweifel`, `einseitig_ohne_zweifel`,
  `einseitig_zweifel_offen`):** Abs 3; ob ein Zweifel besteht, ist eine Wertung.
* **Der Verlust zehrt höchstens die Einlage auf (`verlust_nie_ueber_einlage`):** § 182 Abs 2 Satz 1; der Gewinn deckt zuerst den
  Verlust (`gewinn_deckt_zuerst_den_verlust`) und wird nie zurückgefordert (`bezogener_gewinn_bleibt`).
* **Gerichtliche Anordnung nur auf Antrag und mit wichtigem Grund (`anordnung_ohne_antrag`, `anordnung_ohne_grund`,
  `anordnung_befugnis`):** § 183 Abs 3; „kann“ ordnet die Befugnis an, nicht die Anordnung selbst.

**Annahmen:** Beträge in ganzen Cent. Der Gewinn- und Verlustanteil eines Jahres ist schon berechnet (die Anteilsrechnung aus Abs 1 bis 3
liefert nur den Anteil, nicht den Betrag; ein Satz, der aus Gewinn und Anteil den Betrag rechnet, steht nicht im Text). Das Jahr hat
entweder einen Gewinn- oder einen Verlustanteil. Die Wertung „Zweifel“ (§ 181 Abs 3) und der „wichtige Grund“ (§ 183 Abs 3) sind
Eingaben ohne Voreinstellung.

## Nicht modelliert

* Die Höhe des „angemessenen“ Anteils (§ 181 Abs 1): unbestimmter Rechtsbegriff, das Modell nennt nur den Ausgang `Anteil.angemessen`.
* Die „weiteren Rechte“ des § 118 (§ 183 Abs 2): Das Modell verneint die persönliche Unterrichtung (`Recht.weitereRechteNachParagraph118 .unterrichtung`) und lässt Einsicht und Abschluss offen
  (`OGGeschaeftsfuehrung.Kontrollrecht`); welche davon „weitere“ gegenüber dem Prüfungsrecht des § 183 Abs 1 sind (die Einsicht steht beiden nahe), sagt der Text nicht.
* Die Entscheidung des Gerichts nach § 183 Abs 3 (Ermessen, Verfahren).

@nicht-modelliert 10001702/p182/abs1: Nur der zweite Teil (Auszahlung des Gewinns) ist modelliert; die Pflicht, am Schluss jedes Geschäftsjahrs zu berechnen, ist kein Rechenschritt (ein Zeitpunkt ohne Folge im Text).

## Mutationstest

Die Sätze `einseitig_gewinn_zweifel`, `einseitig_verlust_zweifel`, `einseitig_zweifel_offen`, `eigene_bestimmung_geht_vor` sind für alle Beträge ausgesprochen (Variable `p`, `q`) und brechen deshalb keinen Mutanten der Zahlen; die Zweige der Fälle stehen in den Beispielsätzen. `anordnung_ohne_grund` ist durch `anordnung_befugnis` mitgetestet. Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. `Konto.nach`: Der Mutant, der `gewinnDeckung` durch `verlustBeteiligung` ersetzt, wird von `konto_nach_gewinn_deckt_verlust` getötet. Die Monotoniesätze (`…_monoton`, Schnittstelle `Verfeinerbar`) sind Aussagen für alle Eingaben und brechen keinen Mutanten; sie hängen an den getesteten Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 180 bis 183 UGB (stille Gesellschaft: Einlage, Gewinn- und Verlustbeteiligung, Auszahlung, Mitteilung) | `nachschuss_ohne_vereinbarung`, `nachschuss_vereinbart_offen`, `beide_unbestimmt_angemessen`, `gewinnausschluss_unwirksam`, `verlustausschluss_zulaessig`, `einseitig_gewinn_zweifel`

namespace AustrianLawLean.UGB.StilleGesellschaftEinlageGewinn

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.OGGeschaeftsfuehrung (Kontrollrecht)

/-! ## § 180: keine Pflicht zur Erhöhung der Einlage -/

/-- Ob der stille Gesellschafter zur Erhöhung oder Ergänzung seiner Einlage verpflichtet ist.
    Ohne Vereinbarung `nein`; mit Vereinbarung sagt § 180 nichts (`offen`).
    @key 10001702/p180/t1 -/
def nachschussPflicht (vertraglichVereinbart : Bool) : Wertung :=
  if vertraglichVereinbart then .offen else .nein

/-- § 180: Ohne Vereinbarung gibt es keine Pflicht zum Nachschuss. -/
theorem nachschuss_ohne_vereinbarung : nachschussPflicht false = .nein := by decide

/-- § 180: Mit Vereinbarung ist die Pflicht nicht entschieden (der Text regelt nur das Fehlen). -/
theorem nachschuss_vereinbart_offen : nachschussPflicht true = .offen := by decide

/-! ## § 181: Anteil am Gewinn und Verlust -/

/-- Der Anteil des stillen Gesellschafters am Gewinn oder am Verlust. -/
inductive Anteil where
  /-- Der Anteil ist in Promille festgelegt (aus dem Vertrag, auch kraft der Zweifelsregel des Abs 3). -/
  | festgelegt (promille : Nat)
  /-- „Ein den Umständen nach angemessener Anteil“ gilt als bedungen (Abs 1); seine Höhe ist nicht berechenbar. -/
  | angemessen
  /-- Der Verlust ist vertraglich ausgeschlossen (Abs 2 Satz 1). -/
  | keinAnteil
  /-- Ein Ausschluss der Gewinnbeteiligung ist unwirksam (Abs 2 Satz 1); der Text nennt keinen Ersatz. -/
  | ausschlussUnwirksam
  /-- Ob die Zweifelsregel greift, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Was der Gesellschaftsvertrag über die Anteile sagt (§ 181). -/
structure Beteiligung where
  /-- Vereinbarter Gewinnanteil in Promille, falls bestimmt. -/
  gewinn : Option Nat
  /-- Vereinbarter Verlustanteil in Promille, falls bestimmt. -/
  verlust : Option Nat
  /-- Der Vertrag schließt die Verlustbeteiligung aus (Abs 2 Satz 1). -/
  verlustAusgeschlossen : Bool
  /-- Der Vertrag schließt die Gewinnbeteiligung aus (Abs 2 Satz 1). -/
  gewinnAusgeschlossen : Bool
  /-- Abs 3: Besteht Zweifel, ob die einseitige Bestimmung nur für Gewinn oder nur für Verlust gelten soll? (Wertung) -/
  zweifel : Wertung
  deriving DecidableEq, Repr

/-- Der Anteil aus der Bestimmung für eine Seite (`eigen`) und der anderen Seite (`fremd`).
    @key 10001702/p181/abs1, 10001702/p181/abs3 -/
def anteilAusBestimmung (eigen fremd : Option Nat) (zweifel : Wertung) : Anteil :=
  match eigen, fremd with
  | some p, _ => .festgelegt p
  | none, some p =>
    match zweifel with
    | .ja => .festgelegt p
    | .nein => .angemessen
    | .offen => .offen
  | none, none => .angemessen

/-- Der Gewinnanteil: Ein Ausschluss ist unwirksam, sonst gilt Abs 1 und Abs 3.
    @key 10001702/p181/abs1, 10001702/p181/abs2, 10001702/p181/abs3 -/
def gewinnAnteil (b : Beteiligung) : Anteil :=
  if b.gewinnAusgeschlossen then .ausschlussUnwirksam
  else anteilAusBestimmung b.gewinn b.verlust b.zweifel

/-- Der Verlustanteil: Ein Ausschluss ist zulässig (`keinAnteil`), sonst gilt Abs 1 und Abs 3.
    @key 10001702/p181/abs1, 10001702/p181/abs2, 10001702/p181/abs3 -/
def verlustAnteil (b : Beteiligung) : Anteil :=
  if b.verlustAusgeschlossen then .keinAnteil
  else anteilAusBestimmung b.verlust b.gewinn b.zweifel

/-- Ein Vertrag ohne Bestimmung und ohne Ausschluss; der Zweifel ist ausdrücklich entschieden. -/
def beispielOhneBestimmung (z : Wertung) : Beteiligung :=
  { gewinn := none, verlust := none, verlustAusgeschlossen := false, gewinnAusgeschlossen := false, zweifel := z }

/-- Abs 1: Ist weder Gewinn- noch Verlustanteil bestimmt, gilt in beiden Fällen der angemessene Anteil. -/
theorem beide_unbestimmt_angemessen (z : Wertung) :
    gewinnAnteil (beispielOhneBestimmung z) = .angemessen ∧
    verlustAnteil (beispielOhneBestimmung z) = .angemessen := by
  cases z <;> decide

/-- Abs 2 Satz 1 zweiter Halbsatz: Der Ausschluss der Gewinnbeteiligung ist unwirksam, was immer sonst im Vertrag steht. -/
theorem gewinnausschluss_unwirksam (b : Beteiligung) (h : b.gewinnAusgeschlossen = true) :
    gewinnAnteil b = .ausschlussUnwirksam := by
  simp [gewinnAnteil, h]

/-- Abs 2 Satz 1 erster Halbsatz: Der Ausschluss der Verlustbeteiligung ist zulässig. -/
theorem verlustausschluss_zulaessig (b : Beteiligung) (h : b.verlustAusgeschlossen = true) :
    verlustAnteil b = .keinAnteil := by
  simp [verlustAnteil, h]

/-- Abs 3: Ist nur der Gewinnanteil bestimmt und besteht Zweifel, gilt er auch für den Verlust. -/
theorem einseitig_gewinn_zweifel (p : Nat) :
    verlustAnteil { beispielOhneBestimmung .ja with gewinn := some p } = .festgelegt p := by
  simp [verlustAnteil, beispielOhneBestimmung, anteilAusBestimmung]

/-- Abs 3: Ist nur der Verlustanteil bestimmt und besteht Zweifel, gilt er auch für den Gewinn. -/
theorem einseitig_verlust_zweifel (p : Nat) :
    gewinnAnteil { beispielOhneBestimmung .ja with verlust := some p } = .festgelegt p := by
  simp [gewinnAnteil, beispielOhneBestimmung, anteilAusBestimmung]

/-- Abs 3 mit Abs 1: Besteht kein Zweifel, ist die andere Seite nicht bestimmt, also gilt der angemessene Anteil. -/
theorem einseitig_ohne_zweifel (p : Nat) :
    verlustAnteil { beispielOhneBestimmung .nein with gewinn := some p } = .angemessen := by
  simp [verlustAnteil, beispielOhneBestimmung, anteilAusBestimmung]

/-- Ist offen, ob Zweifel besteht, ist auch der Anteil offen (nicht „angemessen“). -/
theorem einseitig_zweifel_offen (p : Nat) :
    verlustAnteil { beispielOhneBestimmung .offen with gewinn := some p } = .offen ∧
    gewinnAnteil { beispielOhneBestimmung .offen with verlust := some p } = .offen := by
  simp [verlustAnteil, gewinnAnteil, beispielOhneBestimmung, anteilAusBestimmung]

/-- Eine eigene Bestimmung geht immer vor, auch gegen die Zweifelsregel. -/
theorem eigene_bestimmung_geht_vor (p q : Nat) (z : Wertung) :
    gewinnAnteil { beispielOhneBestimmung z with gewinn := some p, verlust := some q } = .festgelegt p ∧
    verlustAnteil { beispielOhneBestimmung z with gewinn := some p, verlust := some q } = .festgelegt q := by
  simp [gewinnAnteil, verlustAnteil, beispielOhneBestimmung, anteilAusBestimmung]

/-! ## § 182: Gewinn- und Verlustberechnung -/

/-- Das Konto des stillen Gesellschafters: die Einlage (eingezahlt und rückständig) und der Verlust, der sie bisher vermindert. -/
structure Konto where
  /-- Die vereinbarte Einlage in Cent (§ 182 Abs 2 Satz 1: „eingezahlten oder rückständigen Einlage“). -/
  einlage : Nat
  /-- Der bisher auf den stillen Gesellschafter entfallene und nicht durch Gewinn gedeckte Verlust in Cent. -/
  verlustGetragen : Nat
  deriving DecidableEq, Repr

/-- Das Ergebnis eines Geschäftsjahrs für den stillen Gesellschafter: sein Gewinnanteil oder sein Verlustanteil, in Cent. -/
inductive Jahr where
  | gewinn (betrag : Nat)
  | verlust (betrag : Nat)
  deriving DecidableEq, Repr

/-- Die Einlage, die noch nicht durch Verlust aufgezehrt ist. -/
def Konto.restEinlage (k : Konto) : Nat := k.einlage - k.verlustGetragen

/-- Die Teilnahme am Verlust: nur bis zum Betrag der Einlage.
    @key 10001702/p182/abs2/satz1 -/
def verlustBeteiligung (k : Konto) (verlust : Nat) : Nat := min verlust k.restEinlage

/-- Der Teil des Gewinns, der den Verlust deckt, solange die Einlage durch Verlust vermindert ist.
    @key 10001702/p182/abs2/satz2 -/
def gewinnDeckung (k : Konto) (gewinn : Nat) : Nat := min gewinn k.verlustGetragen

/-- Die Auszahlung am Schluss des Geschäftsjahrs: der Gewinn abzüglich der Deckung; bei Verlust nichts.
    @key 10001702/p182/abs1 -/
def auszahlung (k : Konto) : Jahr → Nat
  | .gewinn g => g - gewinnDeckung k g
  | .verlust _ => 0

/-- Das Konto nach dem Geschäftsjahr.
    @key 10001702/p182/abs2/satz1, 10001702/p182/abs2/satz2 -/
def Konto.nach (k : Konto) : Jahr → Konto
  | .gewinn g => { k with verlustGetragen := k.verlustGetragen - gewinnDeckung k g }
  | .verlust v => { k with verlustGetragen := k.verlustGetragen + verlustBeteiligung k v }

/-- Der Lauf über mehrere Geschäftsjahre: das Konto am Ende und die Summe der Auszahlungen. Ein späterer Verlust fordert
    nichts zurück: Die Auszahlungen früherer Jahre bleiben in der Summe stehen (§ 182 Abs 2 Satz 2 erster Halbsatz). -/
def lauf (k : Konto) : List Jahr → Konto × Nat
  | [] => (k, 0)
  | j :: js => ((lauf (k.nach j) js).1, auszahlung k j + (lauf (k.nach j) js).2)

/-- Die Einlage nach einem nicht behobenen Gewinn: sie wird nicht vermehrt, sofern nichts anderes vereinbart ist. Ist anderes vereinbart, sagt
    der Text nicht, was gilt (`none`).
    @key 10001702/p182/abs3 -/
def einlageNachNichtBehobenemGewinn (k : Konto) (abweichendVereinbart : Bool) : Option Nat :=
  if abweichendVereinbart then none else some k.einlage

/-- Der Verlust verbraucht nie mehr als die Einlage. -/
theorem verlust_nie_ueber_einlage (k : Konto) (j : Jahr) (h : k.verlustGetragen ≤ k.einlage) :
    (k.nach j).verlustGetragen ≤ k.einlage := by
  cases j <;> simp [Konto.nach, verlustBeteiligung, Konto.restEinlage, gewinnDeckung] <;> omega

/-- Abs 2 Satz 1: Bei einer Einlage von 300 und einem Verlust von 500 trägt der stille Gesellschafter 300. -/
theorem verlust_hoechstens_einlage_beispiel :
    verlustBeteiligung ⟨300, 0⟩ 500 = 300 ∧ verlustBeteiligung ⟨300, 100⟩ 500 = 200 ∧
    verlustBeteiligung ⟨300, 0⟩ 299 = 299 ∧ verlustBeteiligung ⟨300, 0⟩ 300 = 300 := by decide

/-- Abs 1 und Abs 2 Satz 2: Die Auszahlung ist nie höher als der Gewinn. -/
theorem auszahlung_le_gewinn (k : Konto) (g : Nat) : auszahlung k (.gewinn g) ≤ g := by
  simp [auszahlung]

/-- Abs 2 Satz 2 zweiter Halbsatz: Solange die Einlage durch Verlust vermindert ist, deckt der Gewinn zuerst den Verlust. Bei einem
    Verlust von 100 und einem Gewinn von 80 gibt es nichts auszuzahlen; bei 130 bleiben 30. -/
theorem gewinn_deckt_zuerst_den_verlust :
    auszahlung ⟨300, 100⟩ (.gewinn 80) = 0 ∧ auszahlung ⟨300, 100⟩ (.gewinn 100) = 0 ∧
    auszahlung ⟨300, 100⟩ (.gewinn 130) = 30 ∧ auszahlung ⟨300, 0⟩ (.gewinn 80) = 80 ∧
    (Konto.nach ⟨300, 100⟩ (.gewinn 80)).verlustGetragen = 20 := by decide

/-- Abs 1: Bei einem Verlust wird nichts ausgezahlt. -/
theorem verlustjahr_keine_auszahlung (k : Konto) (v : Nat) : auszahlung k (.verlust v) = 0 := by
  simp [auszahlung]

/-- Abs 2 Satz 2 erster Halbsatz: Der in einem Jahr bezogene Gewinn bleibt, wie viel Verlust danach auch kommt. -/
theorem bezogener_gewinn_bleibt (k : Konto) (j : Jahr) (js : List Jahr) :
    auszahlung k j ≤ (lauf k (j :: js)).2 := by
  simp [lauf]

/-- Ein Beispiel für beide Richtungen: Im ersten Jahr 100 Gewinn, im zweiten 500 Verlust bei einer Einlage von 300: Es wird 100 ausgezahlt,
    nichts zurückgefordert, und der Verlust zehrt die Einlage ganz auf. -/
theorem spaeterer_verlust_fordert_nichts_zurueck :
    lauf ⟨300, 0⟩ [.gewinn 100, .verlust 500] = (⟨300, 300⟩, 100) := by decide

/-- Abs 3: Ohne abweichende Vereinbarung bleibt die Einlage, wie sie war. -/
theorem nicht_behobener_gewinn_vermehrt_nicht (k : Konto) :
    einlageNachNichtBehobenemGewinn k false = some k.einlage := by
  simp [einlageNachNichtBehobenemGewinn]

/-- Abs 3: Bei abweichender Vereinbarung sagt der Text nichts. -/
theorem nicht_behobener_gewinn_abweichend_offen (k : Konto) :
    einlageNachNichtBehobenemGewinn k true = none := by
  simp [einlageNachNichtBehobenemGewinn]

/-! ## § 183: Kontrollrecht -/

/-- Die Rechte des stillen Gesellschafters nach § 183 (und das ausgeschlossene weitere Recht). -/
inductive Recht where
  /-- Abs 1: abschriftliche Mitteilung des Jahresabschlusses. -/
  | abschriftJahresabschluss
  /-- Abs 1: abschriftliche Mitteilung einer sonstigen Abrechnung (wenn keine Pflicht zur Rechnungslegung besteht). -/
  | abschriftAbrechnung
  /-- Abs 1: Prüfung der Richtigkeit unter Einsicht der Bücher und Schriften. -/
  | buecherEinsichtZurPruefung
  /-- Abs 2: die „weiteren Rechte“ des von der Geschäftsführung ausgeschlossenen Gesellschafters nach § 118. -/
  | weitereRechteNachParagraph118 (r : Kontrollrecht)
  deriving DecidableEq, Repr

/-- Abs 1: Der Gegenstand der Mitteilung hängt davon ab, ob nach dem Dritten Buch eine Pflicht zur Rechnungslegung besteht.
    @key 10001702/p183/abs1 -/
def mitteilungsGegenstand (pflichtZurRechnungslegung : Bool) : Recht :=
  if pflichtZurRechnungslegung then .abschriftJahresabschluss else .abschriftAbrechnung

/-- Abs 1 und Abs 2: Welche Rechte dem stillen Gesellschafter zustehen.
    @key 10001702/p183/abs1, 10001702/p183/abs2 -/
def stehtZu : Recht → Wertung
  | .abschriftJahresabschluss => .ja
  | .abschriftAbrechnung => .ja
  | .buecherEinsichtZurPruefung => .ja
  | .weitereRechteNachParagraph118 .unterrichtung => .nein
  | .weitereRechteNachParagraph118 _ => .offen

/-- Abs 3: Ob das Gericht auf Antrag die Mitteilung eines Status oder die Vorlage der Bücher jederzeit anordnen kann. `ja` heißt: Die
    Befugnis besteht (Antrag und wichtiger Grund); ob das Gericht anordnet, bleibt sein Ermessen („kann“).
    @key 10001702/p183/abs3 -/
def anordnungsBefugnis (antrag : Bool) (wichtigerGrund : Wertung) : Wertung :=
  if antrag then wichtigerGrund else .nein

/-- Abs 1: Mit Pflicht zur Rechnungslegung bekommt der stille Gesellschafter den Jahresabschluss, sonst die Abrechnung. -/
theorem mitteilung_je_nach_rechnungslegung :
    mitteilungsGegenstand true = .abschriftJahresabschluss ∧ mitteilungsGegenstand false = .abschriftAbrechnung := by decide

/-- Abs 1 und Abs 2: Die drei Rechte des Abs 1 stehen zu. Die persönliche Unterrichtung nach § 118 steht nicht zu (sie geht über Abs 1 hinaus); bei Einsicht und Abschluss sagt der Text nicht,
    ob sie über Abs 1 hinausgehen (`offen`), die Einsicht in Abs 1 steht ohnehin zu. -/
theorem kontrollrechte_ohne_paragraph118 :
    stehtZu .abschriftJahresabschluss = .ja ∧ stehtZu .abschriftAbrechnung = .ja ∧
    stehtZu .buecherEinsichtZurPruefung = .ja ∧ stehtZu (.weitereRechteNachParagraph118 .unterrichtung) = .nein ∧
    stehtZu (.weitereRechteNachParagraph118 .einsicht) = .offen ∧ stehtZu (.weitereRechteNachParagraph118 .abschlussAnfertigenOderFordern) = .offen ∧
    (OGGeschaeftsfuehrung.kontrollrechte false).all (fun r => stehtZu (.weitereRechteNachParagraph118 r) != .ja) = true := by decide

/-- Abs 3: Ohne Antrag keine Befugnis des Gerichts, auch nicht bei wichtigem Grund. -/
theorem anordnung_ohne_antrag (w : Wertung) : anordnungsBefugnis false w = .nein := by
  simp [anordnungsBefugnis]

/-- Abs 3: Ohne wichtigen Grund keine Befugnis, auch nicht mit Antrag. -/
theorem anordnung_ohne_grund : anordnungsBefugnis true .nein = .nein := by decide

/-- Abs 3: Mit Antrag und wichtigem Grund besteht die Befugnis; ist der Grund offen, ist auch die Befugnis offen. -/
theorem anordnung_befugnis :
    anordnungsBefugnis true .ja = .ja ∧ anordnungsBefugnis true .offen = .offen := by decide

/-- § 182 Abs 2 Satz 2: Ein Gewinn mindert den früheren Verlust nur bis zu dessen Betrag, nicht bis zur Restlinie der Einlage: Einlage 100, getragener Verlust 90, Gewinn 50 ergibt 40 Verlust. -/
theorem konto_nach_gewinn_deckt_verlust :
    (Konto.nach ⟨100, 90⟩ (.gewinn 50)).verlustGetragen = 40 ∧ (Konto.nach ⟨100, 90⟩ (.verlust 50)).verlustGetragen = 100 := by decide

/-- `Anteil` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Anteil.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Anteil := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Anteil.offen

/-- **Monotonie (§ 181 Abs 3):** Entscheidet man die Zweifelswertung, verfeinert sich der Anteil. -/
theorem anteil_zweifel_monoton (p : Nat) : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun z => anteilAusBestimmung none (some p) z) := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, anteilAusBestimmung] <;> (repeat' split) <;> simp_all

end AustrianLawLean.UGB.StilleGesellschaftEinlageGewinn
