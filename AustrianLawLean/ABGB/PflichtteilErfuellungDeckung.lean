import AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis
import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistung und Deckung des Pflichtteils, Bedingungen und Belastungen, Geldpflichtteil, Pflichtteilsschuldner, Anrechnung von Zuwendungen auf den Todesfall (§§ 761 bis 764, 780 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Vierzehntes Hauptstück „Vom Pflichtteil“: § 761 (`NOR40172974`, ‚3. Erfüllungsarten, Leistung und Deckung des Pflichtteils‘), § 762 (`NOR40172975`, „Bedingungen und Belastungen“), § 763 (`NOR40172976`, „Geldpflichtteil“), § 764 (`NOR40172977`, „4. Pflichtteilsschuldner“), § 780 (`NOR40172994`, „2. Anrechnung von Zuwendungen auf den Todesfall“). Den Pflichtteil dem Grunde und der Höhe nach (§§ 756 bis 760, 776) enthält `ABGB.Erbrecht`, die Hinzu- und Anrechnung von Schenkungen (§§ 781 bis 791) `ABGB.Schenkungsanrechnung`, Fälligkeit und Stundung (§§ 765 bis 768) `ABGB.PflichtteilFaelligkeitStundung`, Verkürzung und Enterbung `ABGB.PflichtteilEnterbungVermutung`.

Zitate:
* **§ 761 Abs 1 ABGB:** „Der Pflichtteil ist in Geld zu leisten. Er kann aber auch durch eine Zuwendung auf den Todesfall des Verstorbenen (§ 780) oder eine Schenkung unter Lebenden (§ 781) gedeckt werden.“ **Abs 2:** „Wenn der Verstorbene jemanden auf den Pflichtteil gesetzt hat, wird vermutet, dass er ihm einen Geldanspruch und nicht ein Vermächtnis zuwenden wollte.“
* **§ 762 ABGB:** „Haften einer Zuwendung oder Schenkung im Sinn der §§ 780 und 781 Bedingungen oder Belastungen an, die der Verwertung des zugewendeten Vermögens entgegenstehen, so hindert dies nicht deren Eignung zur Pflichtteilsdeckung; ein dadurch fehlender oder verminderter Nutzen ist aber bei der Bewertung der Zuwendung oder Schenkung zu berücksichtigen.“
* **§ 763 ABGB:** „Soweit der Pflichtteil durch eine Zuwendung oder Schenkung im Sinn der §§ 780 und 781 nicht oder nicht voll gedeckt wird, kann der Pflichtteilsberechtigte den Pflichtteil selbst oder dessen Ergänzung in Geld fordern.“
* **§ 764 Abs 1 ABGB:** „Der Pflichtteilsanspruch ist von der Verlassenschaft und nach der Einantwortung von den Erben zu erfüllen.“ **Abs 2:** „Wenn der Pflichtteil durch eine Zuwendung oder Schenkung im Sinn der §§ 780 und 781 nicht oder nicht voll gedeckt wird, haben neben den Erben auch die Vermächtnisnehmer höchstens bis zum Wert der Verlassenschaft zu seiner Bedeckung verhältnismäßig beizutragen, nicht jedoch der Ehegatte oder eingetragene Partner mit dem gesetzlichen Vorausvermächtnis, der Lebensgefährte mit einem solchen gesetzlichen Vermächtnis und der Begünstigte aus einem Pflegevermächtnis.“
* **§ 780 Abs 1 ABGB:** „Alles, was der Pflichtteilsberechtigte als Erbteil, Vermächtnis oder nach dem Erbfall als Begünstigter einer vom Verstorbenen errichteten Privatstiftung oder vergleichbaren Vermögensmasse erhält, wird auf den Geldpflichtteil angerechnet, also von diesem abgezogen.“ **Abs 2:** „Zuwendungen auf den Todesfall sind auf den Zeitpunkt des Todes des Verstorbenen zu bewerten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 761 (27 Treffer), § 762 (22 Treffer), § 763 (10 Treffer), § 764 (10 Treffer), § 780 (4 Treffer); gelesen sind jeweils die ersten zehn (bei § 780 alle), die übrigen 17 (§ 761) und 12 (§ 762) nicht abgefragt. Nicht abgefragt: VwGH und VfGH. Viele Rechtssätze unter diesen Nummern sind vor dem ErbRÄG 2015 ergangen und betreffen die damaligen Paragraphen gleicher Nummer (Pflichtteilsrecht, Aufgriffsrecht, Noterbenrecht); sie sind hier nicht auf den heutigen Wortlaut übertragen.
* **§§ 761 Abs 2, 764 Abs 2, OGH RS0133677** (`ECLI:AT:OGH0002:2021:RS0133677`, 2Ob13/21g, 26. 5. 2021): »Der Gesetzgeber hat mit § 761 Abs 2 ABGB eine Zweifelsregel geschaffen, die bei einer Setzung auf den Pflichtteil gegen die Annahme eines Vermächtnisses spricht. […] Daraus folgt, dass das ‚Setzen auf den Pflichtteil‘ nun anders als nach altem Recht im Zweifel zu einer Beitragspflicht der Vermächtnisnehmer zur Erfüllung der vom Erblasser durch seine Verfügungen nicht (voll) gedeckten Pflichtteilsansprüche führt […]. Eine diese Vermutung widerlegende Auslegung des letzten Willens muss der sich darauf berufende Vermächtnisnehmer behaupten und beweisen.« Das Modell führt die Vermutung (`vermuteteArt761`); die daraus folgende Beitragspflicht der Vermächtnisnehmer ist nicht verknüpft: `beitraege` nimmt die Beteiligten und ihre Gewichte als Eingabe.
* **§ 764, OGH RS0012848** (`ECLI:AT:OGH0002:1975:RS0012848`, zuletzt 2Ob25/26d, 28. 4. 2026, Normen: `ABGB §762; ABGB §764`): »Der Anspruch auf Zahlung des Pflichtteils ist bis zur Einantwortung gegen den Nachlaß geltend zu machen und aus diesem zu berichtigen. Der Noterbe braucht nicht zu warten, bis der Nachlaß eingeantwortet oder auch nur eine Erbserklärung abgegeben ist.« Das Modell führt es (`schuldner764`). **RS0143770** (`ECLI:AT:OGH0002:2026:RS0143770`, 2Ob25/26d, 28. 4. 2026): Bei internationaler Zuständigkeit österreichischer Gerichte führe der Übergang von Teilen des Nachlasses nach dem Recht eines Drittstaats nicht dazu, dass sich der Pflichtteilsanspruch vor der Einantwortung gegen den Erben statt gegen die Verlassenschaft richte. Das Modell führt die Phase nur nach der Einantwortung.
* **§ 764, OGH RS0012855** (`ECLI:AT:OGH0002:1976:RS0012855`, zuletzt 2Ob135/23a, 25. 7. 2023): Unter den pflichtteilsberechtigten Personen seien »nur zu verstehen, die im konkreten Fall tatsächlich pflichtteilsberechtigt (Noterben) sind«. Nicht modelliert (Kreis der Berechtigten, siehe `ABGB.Erbrecht`).
* **§§ 762, 764, OGH RS0017959** (`ECLI:AT:OGH0002:1994:RS0017959`, 3Ob209/14b, 21. 1. 2015): »Auch der Pflichtteilsanspruch ist ein Geldanspruch.« Das Modell führt ihn als Geldforderung (`geldpflichtteil763`). Weitere gelesene Rechtssätze zu §§ 762 bis 764 (RS0012843, RS0114530, RS0005823, RS0120694, RS0012852, RS0003854, RS0017958, RS0012851, RS0131708, RS0131707, RS0012821, RS0012846, RS0012649, RS0012205, RS0012845) betreffen Entstehung, Verjährung, Übergang, Fälligkeit, Streitwert und Schenkungspflichtteil; nicht modelliert.
* **§ 761, OGH RS0012830, RS0008273, RS0008324, RS0111779, RS0127914, RS0127913, RS0127912** (je gelesen): Das Aufgriffsrecht und die Auflösung von Widersprüchen bei Erbteilungsanordnungen. Nicht modelliert.
* **§ 780, OGH RS0012270, RS0012267, RS0016116, RS0012268** (je gelesen): Sie betreffen nach ihrem Inhalt die Nachkommen eines Enterbten (heute § 729 Abs 3, siehe `ABGB.PflichtteilEnterbungVermutung`) und nicht die Anrechnung. Nicht übertragen.

## Spannungen

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 764 Abs 2 sagt „höchstens bis zum Wert der Verlassenschaft zu seiner Bedeckung verhältnismäßig beizutragen“; ob die Grenze für jeden Beitragspflichtigen oder für alle zusammen gilt und woran „verhältnismäßig“ gemessen wird (Wert der Zuwendung, Erbquote), sagt der Wortlaut nicht. Das Modell begrenzt die Summe der Beiträge auf den Wert der Verlassenschaft und nimmt die Gewichte der Beteiligten als Eingabe.
* § 764 Abs 2 nimmt drei Gruppen aus („nicht jedoch“); ob außer diesen noch andere Gruppen nicht beitragen, sagt der Wortlaut nicht. Das Modell führt nur die drei und die Erben und Vermächtnisnehmer; andere Gruppen sind nicht beitragspflichtig nach § 764 Abs 2, ob sie aus anderem Grund beitragen, sagt das Modell nicht.
* § 762 sagt „hindert dies nicht deren Eignung“; es nennt keine weiteren Voraussetzungen der Eignung. Das Modell trifft nur die Aussage, dass Bedingungen oder Belastungen die Eignung nicht ausschließen, sonst keine.
* § 761 Abs 2 sagt „wird vermutet“; die Widerlegung regelt der Wortlaut nicht (RS0133677: der Vermächtnisnehmer muss sie behaupten und beweisen). Das Modell führt die Vermutung, nicht ihre Widerlegung.
* § 780 Abs 1 nennt „nach dem Erbfall als Begünstigter einer … Privatstiftung oder vergleichbaren Vermögensmasse“; was eine vergleichbare Vermögensmasse ist, sagt der Wortlaut nicht. Das Modell führt die Begünstigung als eine Art der Zuwendung.

## Befunde

* **§§ 761, 763, 780: Der Pflichtteil wird in Geld geleistet, soweit er nicht durch Erbteil, Vermächtnis, Stiftungsbegünstigung oder Schenkung gedeckt ist; der Geldanspruch ist der ungedeckte Rest und nie größer als der Pflichtteil (`geldpflichtteil_grenze`, `deckung_plus_forderung`, `forderungsart763_tabelle`).**
* **§ 762: Bedingungen und Belastungen schließen die Eignung zur Deckung nicht aus, mindern aber den bewerteten Wert; eine nutzlose Zuwendung ist geeignet und deckt nichts (`eignung762_gdw`, `belastung_mindert`, `nutzlose_zuwendung`).**
* **§ 764 Abs 2: Den ungedeckten Teil tragen Erben und Vermächtnisnehmer verhältnismäßig, höchstens bis zum Wert der Verlassenschaft; die drei ausgenommenen Gruppen tragen nichts bei (`beitraege_summe_hoechstens`, `ausgenommene_tragen_nichts`).**
* **§ 764 Abs 1: Vor der Einantwortung schuldet die Verlassenschaft, danach die Erben (`schuldner764_phasen`).**
* **§ 780 Abs 2: Zuwendungen auf den Todesfall werden auf den Todeszeitpunkt bewertet (`bewertetAufTod780_tabelle`); die Bewertung der Schenkung (§ 788) ist nicht Teil von § 780 und nicht modelliert; der Wert ist jeweils Eingabe.**
* **Nicht-Leerheit:** `beispiele_761_763`, `beispiele_762`, `beispiele_764`, `beispiele_780` erreichen jeden Ausgang.

**Annahmen:** (1) Beträge sind ganze Cent, Anteile werden abgerundet. (2) Der Pflichtteil, der Wert der Zuwendungen zum maßgeblichen Zeitpunkt, die Minderung des Nutzens durch Bedingungen und Belastungen und der Wert der Verlassenschaft sind Eingaben. (3) Die Summe der Beiträge der Beitragspflichtigen ist durch den Wert der Verlassenschaft begrenzt (siehe Wortlautfragen).

## Nicht modelliert

* § 761 Abs 1: die Form der Leistung, die Eignung einer Zuwendung im Einzelnen; Abs 2: die Widerlegung der Vermutung und ihre Wirkung auf die Auslegung.
* § 762: die Bemessung des geminderten Nutzens (Wert einer Belastung, etwa einer Nacherbschaft); das Modell nimmt ihn als Eingabe.
* § 763: Verzinsung und Fälligkeit (siehe `ABGB.PflichtteilFaelligkeitStundung`, `ABGB.PflichtteilBerechnungAuskunft`).
* § 764: Rückgriffsansprüche der Erben gegen die Vermächtnisnehmer, die Beitragsbemessung im Einzelnen, die Haftung der Geschenknehmer (siehe `ABGB.Schenkungsanrechnung`, § 789).
* § 764 Abs 2 mit § 761 Abs 2: die Verknüpfung der Setzung auf den Pflichtteil mit der Beitragspflicht (der Aufrufer bestimmt, wer als Vermächtnisnehmer beiträgt); sind alle Gewichte null, sind alle Beiträge null und der Fehlbetrag bleibt ungedeckt.
* § 780 Abs 2: die Bewertung von Schenkungen (§ 788, Anpassung nach dem Verbraucherpreisindex).
* § 780: die Bestimmung des Werts im Einzelnen (Bewertungsmethoden), vergleichbare Vermögensmassen im Ausland.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 761 bis 764, 780 ABGB (Erfüllung und Deckung des Pflichtteils, Geldpflichtteil, Pflichtteilsschuldner), OGH RS0133677, RS0012848 | `geldpflichtteil_grenze`, `deckung_plus_forderung`, `forderungsart763_tabelle`, `belastung_mindert`, `beitraege_summe_hoechstens`, `ausgenommene_tragen_nichts`

namespace AustrianLawLean.ABGB.PflichtteilErfuellungDeckung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.ErbfolgeVerwandtschaftVermaechtnis (verhaeltnismaessig verhaeltnismaessig_summe_hoechstens)

/-! ## §§ 761, 762, 763, 780: Deckung und Geldpflichtteil -/

/-- Art der Zuwendung, die den Pflichtteil deckt (§ 761 Abs 1, § 780 Abs 1). -/
inductive Deckungsart where
  /-- Erbteil (§ 780 Abs 1). -/
  | erbteil
  /-- Vermächtnis (§ 780 Abs 1). -/
  | vermaechtnis
  /-- Begünstigung einer Privatstiftung oder vergleichbaren Vermögensmasse nach dem Erbfall (§ 780 Abs 1). -/
  | stiftungsbeguenstigung
  /-- Schenkung unter Lebenden (§ 781). -/
  | schenkung
  deriving DecidableEq, Repr

/-- § 780 Abs 2: Zuwendungen auf den Todesfall (Erbteil, Vermächtnis, Stiftungsbegünstigung; dass die Stiftungsbegünstigung eine solche Zuwendung ist, ist eine Auslegung, Abs 1 nennt sie „nach dem Erbfall … als Begünstigter“) sind auf den Zeitpunkt des Todes des Verstorbenen zu bewerten (`some true`). Für Schenkungen gilt nicht § 780 Abs 2, sondern § 788 (Wert zur Zeit der Schenkung, angepasst nach dem Verbraucherpreisindex, siehe `ABGB.Schenkungsanrechnung`): keine Aussage (`none`). -/
def bewertetAufTod780 : Deckungsart → Option Bool
  | .schenkung => none
  | _ => some true

/-- Eine Zuwendung zur Pflichtteilsdeckung. -/
structure Zuwendung where
  /-- Art der Zuwendung. -/
  art : Deckungsart
  /-- Wert zum maßgeblichen Zeitpunkt in Cent. -/
  wertCent : Nat
  /-- Wegen Bedingungen oder Belastungen fehlender oder verminderter Nutzen in Cent (§ 762). -/
  nutzenminderungCent : Nat
  deriving Repr

/-- § 762: Eignung zur Pflichtteilsdeckung. Haften der Zuwendung Bedingungen oder Belastungen an, die der Verwertung entgegenstehen, hindert das die Eignung nicht (`some true`); sonst trifft § 762 keine Aussage (`none`). -/
def eignung762 (bedingungOderBelastung : Bool) : Option Bool :=
  if bedingungOderBelastung then some true else none

/-- § 762: Der fehlende oder verminderte Nutzen ist bei der Bewertung zu berücksichtigen: Wert nach Abzug der Minderung, nie unter null. -/
def Zuwendung.bewertet (z : Zuwendung) : Nat := z.wertCent - min z.wertCent z.nutzenminderungCent

/-- §§ 761 Abs 1, 763, 780 Abs 1: Wert aller Zuwendungen und Schenkungen, soweit sie den Pflichtteil decken (bewertet nach § 762). -/
def gedeckt (zs : List Zuwendung) : Nat := (zs.map Zuwendung.bewertet).sum

/-- §§ 761 Abs 1 Satz 1, 763, 780 Abs 1: Der Geldpflichtteil, den der Pflichtteilsberechtigte fordern kann: der Pflichtteil abzüglich der Deckung, nie unter null. -/
def geldpflichtteil763 (pflichtteilCent : Nat) (zs : List Zuwendung) : Nat :=
  pflichtteilCent - min pflichtteilCent (gedeckt zs)

/-- Was der Pflichtteilsberechtigte fordern kann (§ 763): den Pflichtteil selbst, dessen Ergänzung oder nichts. -/
inductive Forderungsart where
  /-- Den Pflichtteil selbst (nichts gedeckt). -/
  | pflichtteilSelbst
  /-- Die Ergänzung (teilweise gedeckt). -/
  | ergaenzung
  /-- Keine Forderung (voll gedeckt). -/
  | keine
  deriving DecidableEq, Repr

/-- § 763: Wird der Pflichtteil „nicht“ gedeckt, kann er den Pflichtteil selbst fordern; „nicht voll“ gedeckt, die Ergänzung. -/
def forderungsart763 (pflichtteilCent : Nat) (zs : List Zuwendung) : Forderungsart :=
  if gedeckt zs = 0 then (if pflichtteilCent = 0 then .keine else .pflichtteilSelbst)
  else if gedeckt zs < pflichtteilCent then .ergaenzung else .keine

/-- § 761 Abs 2: Zuwendungsart, die bei einer Setzung auf den Pflichtteil vermutet wird. -/
inductive Zuwendungsart where
  /-- Ein Geldanspruch. -/
  | geldanspruch
  /-- Ein Vermächtnis. -/
  | vermaechtnis
  deriving DecidableEq, Repr

/-- § 761 Abs 2: Hat der Verstorbene jemanden auf den Pflichtteil gesetzt, wird vermutet, dass er ihm einen Geldanspruch und nicht ein Vermächtnis zuwenden wollte; sonst trifft § 761 Abs 2 keine Aussage (`none`). -/
def vermuteteArt761 (aufPflichtteilGesetzt : Bool) : Option Zuwendungsart :=
  if aufPflichtteilGesetzt then some .geldanspruch else none

/-- **Befund (§ 762):** Bedingungen oder Belastungen schließen die Eignung nicht aus; ohne sie keine Aussage. -/
theorem eignung762_gdw (b : Bool) : eignung762 b = some true ↔ b = true := by
  cases b <;> decide

/-- **Befund (§ 762):** Der bewertete Wert übersteigt den Wert nie; eine Minderung des Nutzens senkt ihn genau um die Minderung (soweit der Wert reicht). -/
theorem belastung_mindert (a n : Nat) :
    (Zuwendung.bewertet ⟨.vermaechtnis, a, n⟩ ≤ a) ∧ (n ≤ a → Zuwendung.bewertet ⟨.vermaechtnis, a, n⟩ = a - n) := by
  simp only [Zuwendung.bewertet]
  constructor <;> omega

/-- **Befund (§ 762):** Eine völlig nutzlose Zuwendung (Minderung gleich Wert) ist geeignet und deckt doch nichts; mit einem Cent Nutzen deckt sie einen Cent. -/
theorem nutzlose_zuwendung :
    eignung762 true = some true ∧ gedeckt [⟨.vermaechtnis, 1000, 1000⟩] = 0 ∧
    gedeckt [⟨.vermaechtnis, 1000, 999⟩] = 1 ∧ gedeckt [⟨.vermaechtnis, 1000, 5000⟩] = 0 := by
  decide

/-- **Befund (§§ 763, 780, Grenze beidseitig):** Deckt die Zuwendung einen Cent weniger als den Pflichtteil, ist ein Cent zu fordern; deckt sie genau oder mehr, nichts. -/
theorem geldpflichtteil_grenze :
    geldpflichtteil763 1000 [⟨.erbteil, 999, 0⟩] = 1 ∧ geldpflichtteil763 1000 [⟨.erbteil, 1000, 0⟩] = 0 ∧
    geldpflichtteil763 1000 [⟨.erbteil, 1001, 0⟩] = 0 ∧ geldpflichtteil763 1000 [] = 1000 := by
  decide

/-- **Befund (§ 763):** Das Gedeckte (höchstens der Pflichtteil) und der Geldpflichtteil ergeben zusammen den Pflichtteil. -/
theorem deckung_plus_forderung (p : Nat) (zs : List Zuwendung) :
    min p (gedeckt zs) + geldpflichtteil763 p zs = p := by
  unfold geldpflichtteil763
  omega

/-- **Befund (§ 763):** Zuwendungen mehrerer Arten decken zusammen: Erbteil, Vermächtnis, Stiftungsbegünstigung und Schenkung zählen je gleich. -/
theorem jede_art_zaehlt :
    geldpflichtteil763 1000 [⟨.erbteil, 100, 0⟩] = 900 ∧ geldpflichtteil763 1000 [⟨.vermaechtnis, 100, 0⟩] = 900 ∧
    geldpflichtteil763 1000 [⟨.stiftungsbeguenstigung, 100, 0⟩] = 900 ∧ geldpflichtteil763 1000 [⟨.schenkung, 100, 0⟩] = 900 ∧
    geldpflichtteil763 1000 [⟨.erbteil, 100, 0⟩, ⟨.schenkung, 200, 0⟩] = 700 := by
  decide

/-- **Befund (§ 763):** Ungedeckt: den Pflichtteil selbst; teilweise: die Ergänzung; voll: nichts. -/
theorem forderungsart763_tabelle :
    forderungsart763 1000 [] = .pflichtteilSelbst ∧ forderungsart763 1000 [⟨.erbteil, 1, 0⟩] = .ergaenzung ∧
    forderungsart763 1000 [⟨.erbteil, 999, 0⟩] = .ergaenzung ∧ forderungsart763 1000 [⟨.erbteil, 1000, 0⟩] = .keine ∧
    forderungsart763 1000 [⟨.erbteil, 1000, 1000⟩] = .pflichtteilSelbst ∧ forderungsart763 0 [] = .keine ∧
    forderungsart763 0 [⟨.erbteil, 5, 0⟩] = .keine := by
  decide

/-- **Befund (§ 780 Abs 2):** Zuwendungen auf den Todesfall werden auf den Todeszeitpunkt bewertet; für Schenkungen sagt § 780 Abs 2 nichts (§ 788). -/
theorem bewertetAufTod780_tabelle :
    bewertetAufTod780 .erbteil = some true ∧ bewertetAufTod780 .vermaechtnis = some true ∧
    bewertetAufTod780 .stiftungsbeguenstigung = some true ∧ bewertetAufTod780 .schenkung = none := by
  decide

/-- **Befund (§ 761 Abs 2):** Bei Setzung auf den Pflichtteil wird ein Geldanspruch vermutet, nie ein Vermächtnis; sonst keine Aussage. -/
theorem vermutete_art761 :
    vermuteteArt761 true = some .geldanspruch ∧ vermuteteArt761 false = none := by
  decide

/-- **Beispiele (§§ 761 bis 763, 780, jeder Ausgang):** Pflichtteil 1000 Cent: ungedeckt 1000; Erbteil 400 gedeckt: 600; Vermächtnis mit Nutzenminderung 500 aus Wert 800: 300 gedeckt, 700 zu fordern; voll gedeckt: 0; Setzung auf den Pflichtteil: Geldanspruch. -/
theorem beispiele_761_763 :
    geldpflichtteil763 1000 [] = 1000 ∧ geldpflichtteil763 1000 [⟨.erbteil, 400, 0⟩] = 600 ∧
    geldpflichtteil763 1000 [⟨.vermaechtnis, 800, 500⟩] = 700 ∧ geldpflichtteil763 1000 [⟨.erbteil, 1000, 0⟩] = 0 ∧
    vermuteteArt761 true = some .geldanspruch := by
  decide

/-- **Beispiele (§ 762, jeder Ausgang):** Belastung: geeignet; keine Belastung: keine Aussage; Nutzen vermindert den bewerteten Wert. -/
theorem beispiele_762 :
    eignung762 true = some true ∧ eignung762 false = none ∧ Zuwendung.bewertet ⟨.erbteil, 800, 500⟩ = 300 ∧
    Zuwendung.bewertet ⟨.erbteil, 800, 0⟩ = 800 := by
  decide

/-- **Beispiele (§ 780, jeder Ausgang):** Alle vier Arten decken; die Bewertung auf den Todestag gilt für die Zuwendungen auf den Todesfall, nicht für die Schenkung. -/
theorem beispiele_780 :
    gedeckt [⟨.erbteil, 10, 0⟩, ⟨.vermaechtnis, 20, 0⟩, ⟨.stiftungsbeguenstigung, 30, 0⟩, ⟨.schenkung, 40, 0⟩] = 100 ∧
    bewertetAufTod780 .vermaechtnis = some true ∧ bewertetAufTod780 .schenkung = none := by
  decide

/-! ## § 764: Pflichtteilsschuldner -/

/-- Schuldner des Pflichtteilsanspruchs (§ 764 Abs 1). -/
inductive Schuldner where
  /-- Die Verlassenschaft (vor der Einantwortung). -/
  | verlassenschaft
  /-- Die Erben (nach der Einantwortung). -/
  | erben
  deriving DecidableEq, Repr

/-- § 764 Abs 1: Der Pflichtteilsanspruch ist von der Verlassenschaft und nach der Einantwortung von den Erben zu erfüllen. -/
def schuldner764 (eingeantwortet : Bool) : Schuldner :=
  if eingeantwortet then .erben else .verlassenschaft

/-- **Befund (§ 764 Abs 1):** Vor der Einantwortung schuldet die Verlassenschaft, danach die Erben. -/
theorem schuldner764_phasen : schuldner764 false = .verlassenschaft ∧ schuldner764 true = .erben := by
  decide

/-- Art der Beteiligung, nach der sich die Beitragspflicht richtet (§ 764 Abs 2). -/
inductive Beitragsart where
  /-- Erbe. -/
  | erbe
  /-- Vermächtnisnehmer (andere als die drei Ausgenommenen). -/
  | vermaechtnisnehmer
  /-- Ehegatte oder eingetragener Partner mit dem gesetzlichen Vorausvermächtnis (ausgenommen). -/
  | gesetzlichesVorausvermaechtnis
  /-- Lebensgefährte mit einem gesetzlichen Vermächtnis (ausgenommen). -/
  | gesetzlichesVermaechtnisLebensgefaehrte
  /-- Begünstigter aus einem Pflegevermächtnis (ausgenommen). -/
  | pflegevermaechtnis
  deriving DecidableEq, Repr

/-- § 764 Abs 2: Zum Beitrag verpflichtet sind die Erben und die Vermächtnisnehmer, nicht die drei Ausgenommenen. -/
def beitragspflichtig : Beitragsart → Bool
  | .erbe => true
  | .vermaechtnisnehmer => true
  | _ => false

/-- Ein Beteiligter mit dem Gewicht, nach dem „verhältnismäßig“ beigetragen wird. -/
structure Beteiligter where
  /-- Art der Beteiligung. -/
  art : Beitragsart
  /-- Verhältniswert (etwa der Wert der Zuwendung). -/
  gewicht : Nat
  deriving Repr

/-- Das Gewicht eines Beteiligten für die Beitragsberechnung: sein Gewicht, wenn er beitragspflichtig ist, sonst null. -/
def Beteiligter.beitragsgewicht (b : Beteiligter) : Nat := if beitragspflichtig b.art then b.gewicht else 0

/-- § 764 Abs 2: Beiträge in Cent zur Bedeckung des ungedeckten Pflichtteils (`fehlbetragCent`), verhältnismäßig nach den Gewichten, höchstens bis zum Wert der Verlassenschaft (`verlassenschaftCent`). -/
def beitraege (fehlbetragCent verlassenschaftCent : Nat) (bs : List Beteiligter) : List Nat :=
  verhaeltnismaessig (min fehlbetragCent verlassenschaftCent) (bs.map Beteiligter.beitragsgewicht)

/-- **Befund (§ 764 Abs 2 „höchstens bis zum Wert der Verlassenschaft“):** Die Beiträge ergeben zusammen höchstens den Fehlbetrag und höchstens den Wert der Verlassenschaft. -/
theorem beitraege_summe_hoechstens (f v : Nat) (bs : List Beteiligter) :
    (beitraege f v bs).sum ≤ f ∧ (beitraege f v bs).sum ≤ v := by
  have h := verhaeltnismaessig_summe_hoechstens (min f v) (bs.map Beteiligter.beitragsgewicht)
  unfold beitraege
  constructor <;> omega

/-- **Befund (§ 764 Abs 2):** Die drei ausgenommenen Gruppen tragen nichts bei, die Erben und die anderen Vermächtnisnehmer teilen verhältnismäßig. -/
theorem ausgenommene_tragen_nichts :
    beitraege 1000 100000 [⟨.erbe, 1⟩, ⟨.gesetzlichesVorausvermaechtnis, 1⟩] = [1000, 0] ∧
    beitraege 1000 100000 [⟨.erbe, 1⟩, ⟨.gesetzlichesVermaechtnisLebensgefaehrte, 1⟩] = [1000, 0] ∧
    beitraege 1000 100000 [⟨.erbe, 1⟩, ⟨.pflegevermaechtnis, 1⟩] = [1000, 0] ∧
    beitraege 1000 100000 [⟨.erbe, 1⟩, ⟨.vermaechtnisnehmer, 1⟩] = [500, 500] := by
  decide

/-- **Befund (§ 764 Abs 2, Grenze beidseitig):** Ist die Verlassenschaft um einen Cent kleiner als der Fehlbetrag, tragen alle zusammen nur ihren Wert bei; genau gleich und größer: den Fehlbetrag. -/
theorem beitraege_grenze_verlassenschaft :
    (beitraege 1000 999 [⟨.erbe, 1⟩]).sum = 999 ∧ (beitraege 1000 1000 [⟨.erbe, 1⟩]).sum = 1000 ∧
    (beitraege 1000 1001 [⟨.erbe, 1⟩]).sum = 1000 := by
  decide

/-- **Beispiele (§ 764, jeder Ausgang):** Phasen des Schuldners; Fehlbetrag 900 Cent, Verlassenschaft 100 000 Cent: Erbe (Gewicht 600) und Vermächtnisnehmer (Gewicht 300) tragen 600 und 300, die Pflegevermächtnisnehmerin nichts. -/
theorem beispiele_764 :
    schuldner764 false = .verlassenschaft ∧ schuldner764 true = .erben ∧
    beitraege 900 100000 [⟨.erbe, 600⟩, ⟨.vermaechtnisnehmer, 300⟩, ⟨.pflegevermaechtnis, 500⟩] = [600, 300, 0] := by
  decide

end AustrianLawLean.ABGB.PflichtteilErfuellungDeckung
