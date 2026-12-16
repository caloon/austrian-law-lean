import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Offene Gesellschaft: Beschlussfassung (§ 119 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 119 (`NOR40165283`).

§ 119 regelt, wie die Gesellschafter einer offenen Gesellschaft Beschlüsse fassen: grundsätzlich einstimmig (Abs 1), bei einer Mehrheitsklausel im Gesellschaftsvertrag nach den abgegebenen gültigen Stimmen, gewichtet nach den Beteiligungsverhältnissen oder, wenn nicht alle am Kapital beteiligt sind, nach Köpfen (Abs 2). Die Beteiligung selbst steht in `OGAnmeldungBeteiligung.Beitrag` (§ 109); der Vorrang des Gesellschaftsvertrags (§ 108) ist der Baustein `OGAnmeldungBeteiligung.massgeblich`. Verwendet wird die Beschlussrechnung in den Modulen `OGGesellschafterpflichten` (§ 113 Abs 2) und `OGGeschaeftsfuehrung`.

Zitate:
* **§ 119 UGB:**
  * § 119 Abs 1: „Gesellschafterbeschlüsse erfordern die Zustimmung aller zur Mitwirkung bei der Beschlussfassung berufenen Gesellschafter.“
  * § 119 Abs 2 Satz 1: „Hat nach dem Gesellschaftsvertrag die Mehrheit der Stimmen zu entscheiden, so bestimmt sie sich nach den abgegebenen gültigen Stimmen.“
  * § 119 Abs 2 Satz 2: „Das Stimmgewicht entspricht den Beteiligungsverhältnissen.“
  * § 119 Abs 2 Satz 3: „Sind nicht alle Gesellschafter am Kapital beteiligt, wird die Mehrheit nach Köpfen berechnet.“
  * § 119 Abs 2 Satz 4: „Arbeitsgesellschafter, denen der Gesellschaftsvertrag einen am Wert ihrer Arbeit orientierten Kapitalanteil zubilligt, gelten als am Kapital beteiligt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: „UGB §119“ 4 Treffer. Nicht abgefragt: VwGH und VfGH.
* **RS0016746** (`ECLI:AT:OGH0002:1979:RS0016746`, 1Ob633/79; 3Ob518/81; 8Ob577/83; 6Ob258/08x; 2009-03-26), auch bei den §§ 115 und 116: »Beschlüsse, deren Zustandekommen oder Inhalt gegen das Gesetz oder gegen den Gesellschaftsvertrag verstößt, sind grundsätzlich nichtig.« Das Wort „grundsätzlich“ lässt Ausnahmen zu; welche, sagt der Rechtssatz nicht. Das Modell prüft nur, ob ein Beschluss zustande gekommen ist (`OGBeschlussfassung.beschlussGefasst`); die Nichtigkeit wegen eines Verstoßes ist nicht modelliert (die Ausnahmen sind nicht belegt).
* **RS0135495** (`ECLI:AT:OGH0002:2025:RS0135495`, 6Ob29/24v; 2025-08-13), zu § 119: »Feststellungsklagen über die Wirksamkeit eines Gesellschafterbeschlusses einer Kommanditgesellschaft müssen auch dann sämtliche Gesellschafter auf Kläger- oder Beklagtenseite als notwendige Streitgenossen erfassen, wenn im Gesellschaftsvertrag vereinbart wurde, dass nur die Gesellschaft geklagt werden kann.« Verfahrensrecht (Streitgenossenschaft), nicht modelliert.
* **RS0014546** (`ECLI:AT:OGH0002:1981:RS0014546`, 3Ob518/81; 6Ob258/08x; 2009-03-26), zu § 119: Einzelfallentscheidung zur Genehmigung durch langes Zuwarten (mehr als 15 Monate, § 863 ABGB, Treu und Glauben); die Rechtsfolge hängt von den Umständen ab und ist nicht modelliert.
* **RS0124996** (`ECLI:AT:OGH0002:2009:RS0124996`, 6Ob258/08x; 2009-03-26), zu § 119: Rechtssatz zu einer Klausel im Gesellschaftsvertrag einer KG über einen gemeinsamen Bevollmächtigten der Rechtsnachfolger eines Gesellschafters; Auslegung einer Vertragsklausel, nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 119: Ohne Stimmberechtigten (leere Liste) gibt das Modell `Wertung.offen`, nicht die leere Allquantifizierung „einstimmig“. Die Köpfe-Regel des Abs 2 Satz 3 („nicht alle Gesellschafter am Kapital beteiligt“) rechnet über die Liste, die der Aufrufer übergibt; schließt er einen Gesellschafter aus (etwa nach § 113 Abs 2), gilt die Kopfrechnung für die übrigen (Annahme).
* § 119 Abs 1: „aller zur Mitwirkung bei der Beschlussfassung berufenen Gesellschafter“: Wer zur Mitwirkung berufen ist (etwa ob ein von der Geschäftsführung ausgeschlossener Gesellschafter bei einem Geschäftsführungsbeschluss mitwirkt), sagt Abs 1 nicht; das Modell nimmt die Liste der berufenen Gesellschafter als Eingabe.
* § 119 Abs 2 Satz 1: „nach den abgegebenen gültigen Stimmen“: Ob eine Enthaltung als abgegebene gültige Stimme zählt, sagt der Text nicht. Zählt sie mit, braucht die Mehrheit mehr Stimmen. Das Modell rechnet beide Lesarten und gibt `ja`, wenn die Mehrheit auch bei Mitzählen der Enthaltungen besteht, `nein`, wenn sie auch ohne sie fehlt, und sonst `offen` (`OGBeschlussfassung.og_beschluss_mehrheit_beispiele`).
* § 119 Abs 2 Satz 1: „die Mehrheit“ ist mehr als die Hälfte; bei Stimmengleichheit gibt es keine Mehrheit (`nein`: es fehlt die Mehrheit; was dann gilt, sagt § 119 nicht).
* § 119 Abs 2 Satz 2: Das Stimmgewicht „entspricht den Beteiligungsverhältnissen“; das Modell nimmt es als gegebene Zahl je Gesellschafter (aus § 109 Abs 1 oder einer Vereinbarung).
* § 119 Abs 2 Satz 3 und 4: Wenn auch nur ein Gesellschafter nicht am Kapital beteiligt ist, wird nach Köpfen gerechnet; ein Arbeitsgesellschafter ohne zugebilligten Kapitalanteil ist so ein Gesellschafter, einer mit zugebilligtem Kapitalanteil nicht (`OGBeschlussfassung.stimmberechtigter`).

## Befunde

* **Einstimmigkeit aller berufenen Gesellschafter (`OGBeschlussfassung.einstimmig_beispiele`).**
* **Mehrheit nach Stimmgewicht oder nach Köpfen, Enthaltungen in zwei Lesarten (`OGBeschlussfassung.og_beschluss_mehrheit_beispiele`, `OGBeschlussfassung.koepfe_beispiele`, `OGBeschlussfassung.stimmberechtigter_beispiele`).**
* **Ob ein Beschluss gefasst ist: Mehrheitsklausel oder Einstimmigkeit (`OGBeschlussfassung.og_beschluss_beschluss_beispiele`).**

**Annahmen:** (1) Die Mehrheitsklausel im Gesellschaftsvertrag ist Eingabe (`mehrheitsklausel`). (2) Das Stimmgewicht je Gesellschafter ist eine Zahl; nicht abgegebene und ungültige Stimmen zählen nicht, Enthaltungen nach den zwei Lesarten. (3) Gleichstand ist keine Mehrheit.

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 37 Mutanten, 36 gültig, 35 getötet, 1 überlebt, 1 ungültig. Der Überlebende ersetzt `dafuer` durch `dagegen` in der Summe von `mehrheitOhneEnthaltungen` und ist gleichwertig, weil `d + g < 2d` und `g + g < 2d` beide genau `g < d` bedeuten. Für `stimmberechtigter` gab es keinen gültigen Werkzeug-Mutanten; Handmutant (Negation von `isSome`) wird getötet. Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze des § 119 sind einer Definition zugeordnet. Die Nichtigkeit fehlerhafter Beschlüsse und das Verfahren der Feststellungsklage stehen in der Rechtsprechung, nicht im Text des § 119.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 119 UGB (Gesellschafterbeschlüsse: Einstimmigkeit, Mehrheit nach Gewicht oder Köpfen, Enthaltungen in zwei Lesarten) | `einstimmig_beispiele`, `og_beschluss_mehrheit_beispiele`, `koepfe_beispiele`, `og_beschluss_beschluss_beispiele`

namespace AustrianLawLean.UGB.OGBeschlussfassung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.OGAnmeldungBeteiligung (Beitrag)

/-- Wie ein Gesellschafter abgestimmt hat. -/
inductive Votum where
  /-- Eine gültige Stimme für den Beschluss. -/
  | dafuer
  /-- Eine gültige Stimme gegen den Beschluss. -/
  | dagegen
  /-- Enthaltung: abgegeben, aber weder dafür noch dagegen. -/
  | enthalten
  /-- Eine ungültige Stimme. -/
  | ungueltig
  /-- Keine Stimme abgegeben. -/
  | nichtAbgegeben
  deriving DecidableEq, Repr

/-- Ein zur Mitwirkung berufener Gesellschafter bei der Abstimmung. -/
structure Stimmberechtigter where
  /-- Ob der Gesellschafter am Kapital beteiligt ist (Abs 2 Satz 3 und 4). -/
  amKapitalBeteiligt : Bool
  /-- Sein Gewicht nach den Beteiligungsverhältnissen (Abs 2 Satz 2). -/
  beteiligung : Nat
  /-- Seine Stimme. -/
  votum : Votum
  deriving DecidableEq, Repr

/-- § 119 Abs 2 Satz 4: Arbeitsgesellschafter, denen der Gesellschaftsvertrag einen am Wert ihrer Arbeit orientierten Kapitalanteil zubilligt, gelten als am Kapital
    beteiligt; ein Beitrag ohne bestimmten Kapitalanteil begründet keine Kapitalbeteiligung.
    @key p119/abs2/satz4 -/
def stimmberechtigter (b : Beitrag) (beteiligung : Nat) (v : Votum) : Stimmberechtigter :=
  { amKapitalBeteiligt := b.kapitalanteil.isSome, beteiligung := beteiligung, votum := v }

theorem stimmberechtigter_beispiele :
    (stimmberechtigter (.einlage 100) 50 .dafuer).amKapitalBeteiligt = true ∧
    (stimmberechtigter (.dienste (some 10)) 10 .dafuer).amKapitalBeteiligt = true ∧
    (stimmberechtigter (.dienste none) 0 .dafuer).amKapitalBeteiligt = false := by
  decide

/-- § 119 Abs 1: Gesellschafterbeschlüsse erfordern die Zustimmung aller zur Mitwirkung berufenen Gesellschafter.
    @key p119/abs1 -/
def einstimmig (gs : List Stimmberechtigter) : Bool := gs.all (fun g => g.votum == .dafuer)

theorem einstimmig_beispiele :
    einstimmig [⟨true, 1, .dafuer⟩, ⟨true, 1, .dafuer⟩] = true ∧
    -- eine Gegenstimme, eine Enthaltung, eine ungültige oder fehlende Stimme verhindern die Einstimmigkeit
    einstimmig [⟨true, 1, .dafuer⟩, ⟨true, 1, .dagegen⟩] = false ∧
    einstimmig [⟨true, 1, .dafuer⟩, ⟨true, 1, .enthalten⟩] = false ∧
    einstimmig [⟨true, 1, .dafuer⟩, ⟨true, 1, .ungueltig⟩] = false ∧
    einstimmig [⟨true, 1, .dafuer⟩, ⟨true, 1, .nichtAbgegeben⟩] = false := by
  decide

/-- § 119 Abs 2 Satz 3: Sind nicht alle Gesellschafter am Kapital beteiligt, wird die Mehrheit nach Köpfen berechnet.
    @key p119/abs2/satz3 -/
def nachKoepfen (gs : List Stimmberechtigter) : Bool := gs.any (fun g => !g.amKapitalBeteiligt)

/-- § 119 Abs 2 Satz 2 und 3: Das Gewicht einer Stimme ist das Beteiligungsverhältnis, nach Köpfen 1.
    @key p119/abs2/satz2 -/
def gewicht (koepfe : Bool) (g : Stimmberechtigter) : Nat := if koepfe then 1 else g.beteiligung

/-- Die Summe der Gewichte der Stimmen einer Art. -/
def stimmen (gs : List Stimmberechtigter) (v : Votum) : Nat :=
  ((gs.filter (fun g => g.votum == v)).map (gewicht (nachKoepfen gs))).sum

/-- § 119 Abs 2 Satz 1, erste Lesart: Die Enthaltungen zählen nicht als abgegebene gültige Stimmen; die Mehrheit ist mehr als die Hälfte der Stimmen dafür und dagegen. -/
def mehrheitOhneEnthaltungen (gs : List Stimmberechtigter) : Bool :=
  decide (stimmen gs .dafuer + stimmen gs .dagegen < 2 * stimmen gs .dafuer)

/-- § 119 Abs 2 Satz 1, zweite Lesart: Die Enthaltungen zählen als abgegebene gültige Stimmen. -/
def mehrheitMitEnthaltungen (gs : List Stimmberechtigter) : Bool :=
  decide (stimmen gs .dafuer + stimmen gs .dagegen + stimmen gs .enthalten < 2 * stimmen gs .dafuer)

/-- § 119 Abs 2 Satz 1: Hat nach dem Gesellschaftsvertrag die Mehrheit der Stimmen zu entscheiden, so bestimmt sie sich nach den abgegebenen gültigen Stimmen. `ja`, wenn
    die Mehrheit in beiden Lesarten besteht; `nein`, wenn sie auch ohne Enthaltungen fehlt; sonst `offen`.
    @key p119/abs2/satz1 -/
def mehrheit (gs : List Stimmberechtigter) : Wertung :=
  if mehrheitMitEnthaltungen gs then .ja else if !mehrheitOhneEnthaltungen gs then .nein else .offen

theorem og_beschluss_mehrheit_beispiele :
    -- klare Mehrheit nach Gewicht
    mehrheit [⟨true, 60, .dafuer⟩, ⟨true, 40, .dagegen⟩] = .ja ∧
    -- Stimmengleichheit ist keine Mehrheit
    mehrheit [⟨true, 50, .dafuer⟩, ⟨true, 50, .dagegen⟩] = .nein ∧
    -- knapp: 51 zu 49
    mehrheit [⟨true, 51, .dafuer⟩, ⟨true, 49, .dagegen⟩] = .ja ∧
    -- Enthaltung entscheidet: 50 dafür, 30 dagegen, 20 enthalten: ohne Enthaltungen Mehrheit, mit nicht
    mehrheit [⟨true, 50, .dafuer⟩, ⟨true, 30, .dagegen⟩, ⟨true, 20, .enthalten⟩] = .offen ∧
    -- 60 dafür, 30 dagegen, 10 enthalten: auch mit Enthaltung Mehrheit
    mehrheit [⟨true, 60, .dafuer⟩, ⟨true, 30, .dagegen⟩, ⟨true, 10, .enthalten⟩] = .ja ∧
    -- ungültige und nicht abgegebene Stimmen zählen nicht
    mehrheit [⟨true, 10, .dafuer⟩, ⟨true, 5, .dagegen⟩, ⟨true, 50, .ungueltig⟩, ⟨true, 50, .nichtAbgegeben⟩] = .ja ∧
    -- niemand stimmt dafür
    mehrheit [⟨true, 10, .dagegen⟩] = .nein ∧ mehrheit [] = .nein := by
  decide

theorem koepfe_beispiele :
    -- alle am Kapital beteiligt: Gewicht der Beteiligung (60 gegen 40 ergibt ja)
    mehrheit [⟨true, 60, .dafuer⟩, ⟨true, 20, .dagegen⟩, ⟨true, 20, .dagegen⟩] = .ja ∧
    -- ist einer nicht am Kapital beteiligt, zählt jeder Kopf gleich: ein Kopf dafür, zwei dagegen
    mehrheit [⟨true, 60, .dafuer⟩, ⟨true, 20, .dagegen⟩, ⟨false, 0, .dagegen⟩] = .nein ∧
    nachKoepfen [⟨true, 60, .dafuer⟩, ⟨false, 0, .dagegen⟩] = true ∧
    nachKoepfen [⟨true, 60, .dafuer⟩] = false ∧ nachKoepfen [] = false ∧
    -- nach Köpfen zählt jede Stimme genau 1, nach Beteiligung die Beteiligung
    stimmen [⟨true, 60, .dafuer⟩, ⟨false, 0, .dafuer⟩, ⟨true, 20, .dagegen⟩] .dafuer = 2 ∧
    stimmen [⟨true, 60, .dafuer⟩, ⟨true, 40, .dafuer⟩, ⟨true, 20, .dagegen⟩] .dafuer = 100 ∧
    -- ein Kopf dafür ohne Gegenstimmen: Mehrheit
    mehrheit [⟨true, 60, .dafuer⟩, ⟨false, 0, .enthalten⟩] = .offen ∧
    mehrheit [⟨true, 60, .dafuer⟩, ⟨false, 0, .dafuer⟩] = .ja := by
  decide

/-- § 119: Ob ein Beschluss gefasst ist. Hat nach dem Gesellschaftsvertrag die Mehrheit zu entscheiden (`mehrheitsklausel`), entscheidet `mehrheit`; sonst muss jeder berufene
    Gesellschafter zustimmen (Abs 1).
    @key p119/abs1, p119/abs2/satz1 -/
def beschlussGefasst (mehrheitsklausel : Bool) (gs : List Stimmberechtigter) : Wertung :=
  if gs.isEmpty then .offen
  else if mehrheitsklausel then mehrheit gs else Wertung.ofBool (einstimmig gs)

theorem og_beschluss_beschluss_beispiele :
    -- ohne Klausel braucht es alle, auch bei klarer Mehrheit
    beschlussGefasst false [⟨true, 60, .dafuer⟩, ⟨true, 40, .dagegen⟩] = .nein ∧
    beschlussGefasst true [⟨true, 60, .dafuer⟩, ⟨true, 40, .dagegen⟩] = .ja ∧
    beschlussGefasst false [⟨true, 60, .dafuer⟩, ⟨true, 40, .dafuer⟩] = .ja ∧
    -- ohne einen Stimmberechtigten gibt es nichts zu beschließen: offen, nicht (leere Allquantifizierung) einstimmig
    beschlussGefasst false [] = .offen ∧ beschlussGefasst true [] = .offen := by
  decide

end AustrianLawLean.UGB.OGBeschlussfassung
