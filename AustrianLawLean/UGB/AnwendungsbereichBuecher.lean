import AustrianLawLean.UGB.Unternehmer

/-!
# Anwendungsbereich der weiteren Bücher und öffentliches Recht (§§ 5, 6 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 5 (`NOR40148640`), § 6 (`NOR40069778`).

Zitate:
* **§ 5 UGB:**
  * § 5 Satz 1: „Der Anwendungsbereich des Zweiten Buches ergibt sich für offene Gesellschaften aus § 105, für Kommanditgesellschaften aus § 161 und für stille Gesellschaften aus § 179.“
  * § 5 Satz 2: „Der Anwendungsbereich des Dritten Buches ergibt sich aus § 189, der des Vierten Buches aus § 343, für dessen Achten Abschnitt aber aus § 455, und der des Fünften Buches aus den §§ 1 bis 3.“
* **§ 6 UGB:**
  * § 6: „Durch Vorschriften des öffentlichen Rechtes, nach denen die Befugnis zur unternehmerischen Tätigkeit ausgeschlossen oder von gewissen Voraussetzungen abhängig gemacht ist, wird die Anwendung dieses Gesetzbuchs nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 5 (0 Treffer), § 6 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Es gibt daher
keinen Rechtssatz, der hier gelesen oder eingeordnet werden könnte.

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 5 Satz 2 nennt als Anknüpfung des „Fünften Buches“ die §§ 1 bis 3; § 4 Abs 1 UGB sagt dagegen, das Erste Buch sei auf Unternehmer im Sinn der §§ 1 bis 3 anzuwenden. Der Wortlaut nennt für die §§ 1 bis 3 also zwei verschiedene Bücher. Das Modell führt beide Wortlaute
  getrennt (`Gegenstand.fuenftesBuch` für § 5, `Unternehmer.erstesBuch` für § 4) und entscheidet nicht, welche Bezeichnung gemeint ist
  (`fuenftesBuch_anknuepfung`).
* Für das Erste Buch nennt § 5 selbst keine Anknüpfung; das Modell erfindet keine (`Gegenstand` hat keinen Fall dafür).

## Befunde

* **Die Anknüpfungen sind Zahlen im Gesetz (`anknuepfung_beispiele`):** Zweites Buch: § 105 (offene Gesellschaft), § 161 (Kommanditgesellschaft),
  § 179 (stille Gesellschaft); Drittes Buch § 189; Viertes Buch § 343, sein Achter Abschnitt § 455; Fünftes Buch §§ 1 bis 3.
* **Der Achte Abschnitt weicht vom Vierten Buch ab (`achter_abschnitt_weicht_ab`).**
* **Das öffentliche Recht berührt die Anwendung nicht (`oeffentliches_recht_beruehrt_nicht`):** Ob die Befugnis zur unternehmerischen Tätigkeit
  fehlt, ausgeschlossen oder vorhanden ist, ändert nichts daran, ob jemand nach den §§ 1 bis 3 Unternehmer ist.
  Wer ohne Befugnis ein Unternehmen betreibt, ist Unternehmer (`ohne_befugnis_trotzdem_unternehmer`).
* **Die Befugnis begründet die Unternehmereigenschaft nicht (`befugnis_ohne_unternehmen_kein_unternehmer`):** Wer die Befugnis hat, aber nichts
  betreibt, ist kein Unternehmer.

**Annahmen:**
* Ob jemand ein Unternehmen betreibt, steht im Sachverhalt (`Unternehmer.Sachverhalt`), nicht in diesem Modul.
* „Die Anwendung dieses Gesetzbuchs“ wird auf die Unternehmereigenschaft nach den §§ 1 bis 3 bezogen (`Unternehmer.istUnternehmer`); andere
  Anwendungsbereiche (etwa der Bücher) bleiben bei § 5.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 28 Mutanten, 28 gültig, 28 getötet, 0 überlebt, 0 ungültig.
* Sätze ohne brechenden Mutanten: `achter_abschnitt_weicht_ab` (die Mutanten der Zahlen 343 und 455 bleiben verschieden, der Satz sagt nur, dass beide Bücher verschieden angeknüpft werden), `oeffentliches_recht_beruehrt_nicht` (Strukturbeweis durch `rfl`: der Parameter kommt in der Definition nicht vor, das ist die Aussage des § 6), `ohne_befugnis_trotzdem_unternehmer` und `befugnis_ohne_unternehmen_kein_unternehmer` (die Definition `ugbAnwendbar` hat keinen gültigen Mutanten, siehe nächste Zeile).
* Definitionen ohne gültigen Mutanten: `ugbAnwendbar` (der Parameter `_befugnis` ist absichtlich unbenutzt). Handmutant (Ergebnis immer `true`): GETÖTET durch `befugnis_ohne_unternehmen_kein_unternehmer` (Lean-Fehler beim Übersetzen).

## Nicht modelliert

* Die Inhalte der verwiesenen Paragraphen (§§ 105, 161, 179, 189, 343, 455) stehen in ihren eigenen Modulen; hier sind nur die Verweise Daten.
* Die Inhalte der öffentlich-rechtlichen Befugnisregelungen (Gewerbeordnung und andere) sind nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.AnwendungsbereichBuecher

open AustrianLawLean.UGB

/-- Gegenstand, dessen Anwendungsbereich § 5 UGB an eine Norm knüpft. -/
inductive Gegenstand where
  /-- Zweites Buch, offene Gesellschaft (§ 5 Satz 1). -/
  | offeneGesellschaft
  /-- Zweites Buch, Kommanditgesellschaft (§ 5 Satz 1). -/
  | kommanditgesellschaft
  /-- Zweites Buch, stille Gesellschaft (§ 5 Satz 1). -/
  | stilleGesellschaft
  /-- Drittes Buch (§ 5 Satz 2). -/
  | drittesBuch
  /-- Viertes Buch, ohne seinen Achten Abschnitt (§ 5 Satz 2). -/
  | viertesBuch
  /-- Achter Abschnitt des Vierten Buches (§ 5 Satz 2). -/
  | viertesBuchAchterAbschnitt
  /-- Fünftes Buch, wie § 5 Satz 2 es nennt (siehe Spannungen). -/
  | fuenftesBuch
  deriving DecidableEq, Repr

/-- Die Norm oder der Paragraphenbereich, aus dem sich der Anwendungsbereich ergibt (`von` bis `bis`, beide eingeschlossen). -/
structure Anknuepfung where
  von : Nat
  bis : Nat
  deriving DecidableEq, Repr

/-- Der Anwendungsbereich eines Gegenstands ergibt sich aus dieser Norm.
    @key p5/t1/satz1
    @key p5/t1/satz2 -/
def anknuepfung : Gegenstand → Anknuepfung
  | .offeneGesellschaft => ⟨105, 105⟩
  | .kommanditgesellschaft => ⟨161, 161⟩
  | .stilleGesellschaft => ⟨179, 179⟩
  | .drittesBuch => ⟨189, 189⟩
  | .viertesBuch => ⟨343, 343⟩
  | .viertesBuchAchterAbschnitt => ⟨455, 455⟩
  | .fuenftesBuch => ⟨1, 3⟩

/-- Die Befugnis zur unternehmerischen Tätigkeit nach öffentlichem Recht (§ 6): Sie kann fehlen, ausgeschlossen oder vorhanden sein. -/
inductive Befugnis where
  | fehlt
  | ausgeschlossen
  | vorhanden
  deriving DecidableEq, Repr

/-- Ob dieses Gesetzbuch auf jemanden als Unternehmer anzuwenden ist: Maßgeblich ist die Unternehmereigenschaft der §§ 1 bis 3
    (`Unternehmer.istUnternehmer`); die öffentlich-rechtliche Befugnis berührt sie nicht.
    @key p6/t1 -/
def ugbAnwendbar (s : Unternehmer.Sachverhalt) (_befugnis : Befugnis) : Bool := Unternehmer.istUnternehmer s

/-! ## Sätze -/

/-- Die Zahlen des § 5: Zweites Buch 105, 161, 179; Drittes Buch 189; Viertes Buch 343, Achter Abschnitt 455; Fünftes Buch §§ 1 bis 3. -/
theorem anknuepfung_beispiele :
    anknuepfung .offeneGesellschaft = ⟨105, 105⟩ ∧ anknuepfung .kommanditgesellschaft = ⟨161, 161⟩ ∧
    anknuepfung .stilleGesellschaft = ⟨179, 179⟩ ∧ anknuepfung .drittesBuch = ⟨189, 189⟩ ∧
    anknuepfung .viertesBuch = ⟨343, 343⟩ ∧ anknuepfung .viertesBuchAchterAbschnitt = ⟨455, 455⟩ ∧
    anknuepfung .fuenftesBuch = ⟨1, 3⟩ := by
  decide

/-- Der Achte Abschnitt des Vierten Buches knüpft an eine andere Norm an als das Vierte Buch („für dessen Achten Abschnitt aber aus § 455“). -/
theorem achter_abschnitt_weicht_ab :
    anknuepfung .viertesBuchAchterAbschnitt ≠ anknuepfung .viertesBuch := by decide

/-- Das „Fünfte Buch“ des § 5 knüpft an dieselben Paragraphen wie § 4 Abs 1 für das Erste Buch (§§ 1 bis 3): beide Wortlaute nennen
    denselben Bereich, aber verschiedene Bücher (siehe Spannungen). -/
theorem fuenftesBuch_anknuepfung :
    (anknuepfung .fuenftesBuch).von = 1 ∧ (anknuepfung .fuenftesBuch).bis = 3 := by decide

/-- § 6: Die öffentlich-rechtliche Befugnis ändert die Anwendbarkeit nicht (Ausschluss, Fehlen und Vorhandensein sind gleich). -/
theorem oeffentliches_recht_beruehrt_nicht (s : Unternehmer.Sachverhalt) (b b' : Befugnis) :
    ugbAnwendbar s b = ugbAnwendbar s b' := rfl

/-- Wer ein Unternehmen betreibt, ist auch ohne Befugnis und bei ausgeschlossener Befugnis Unternehmer. -/
theorem ohne_befugnis_trotzdem_unternehmer :
    ugbAnwendbar { dauerhafteOrganisation := true } .fehlt = true ∧
    ugbAnwendbar { dauerhafteOrganisation := true } .ausgeschlossen = true := by decide

/-- Die Befugnis allein macht niemanden zum Unternehmer. -/
theorem befugnis_ohne_unternehmen_kein_unternehmer :
    ugbAnwendbar {} .vorhanden = false := by decide

end AustrianLawLean.UGB.AnwendungsbereichBuecher
