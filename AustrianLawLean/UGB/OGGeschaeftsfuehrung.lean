import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Offene Gesellschaft: Geschäftsführung (§§ 114 bis 118 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 114 (`NOR40069830`), § 115 (`NOR40069831`), § 116 (`NOR40165280`), § 117 (`NOR40165281`), § 118 (`NOR40165282`).

Die §§ 114 bis 118 regeln die Geschäftsführung im Innenverhältnis: wer sie führt (alle Gesellschafter, oder die im Gesellschaftsvertrag Bestimmten) und welche Pflichten das mit sich bringt (§ 114), wie mehrere Geschäftsführer zusammenwirken (§ 115), den Umfang der Befugnis und die Prokura (§ 116), Entzug und Kündigung (§ 117) und das Kontrollrecht aller Gesellschafter (§ 118). Beschlüsse nach § 116 Abs 2 rechnet `OGBeschlussfassung.beschlussGefasst`; der Vorrang des Gesellschaftsvertrags (§ 108) ist `OGAnmeldungBeteiligung.massgeblich`. Die Vertretungsmacht nach außen (§ 126) steht im Modul `OGGewinnVertretung`.

Zitate:
* **§ 114 UGB:**
  * § 114 Abs 1: „Zur Führung der Geschäfte der Gesellschaft sind alle Gesellschafter berechtigt und verpflichtet.“
  * § 114 Abs 2: „Ist im Gesellschaftsvertrage die Geschäftsführung einem Gesellschafter oder mehreren Gesellschaftern übertragen, so sind die übrigen Gesellschafter von der Geschäftsführung ausgeschlossen.“
  * § 114 Abs 3: „Ein geschäftsführender Gesellschafter ist verpflichtet, der Gesellschaft die erforderlichen Nachrichten zu geben, auf Verlangen über den Stand der Geschäfte Auskunft zu erteilen und Rechenschaft abzulegen.“
  * § 114 Abs 4 Satz 1: „Ein Gesellschafter darf im Zweifel die Führung der Geschäfte nicht einem Dritten übertragen.“
  * § 114 Abs 4 Satz 2: „Ist die Übertragung gestattet, so hat er nur ein ihm bei der Übertragung zur Last fallendes Verschulden zu vertreten.“
  * § 114 Abs 4 Satz 3: „Das Verschulden eines Gehilfen hat er in gleichem Umfang zu vertreten wie eigenes Verschulden.“
* **§ 115 UGB:**
  * § 115 Abs 1: „Steht die Geschäftsführung allen oder mehreren Gesellschaftern zu, so ist jeder von ihnen allein zu handeln berechtigt; widerspricht jedoch ein anderer geschäftsführender Gesellschafter der Vornahme einer Handlung, so muß diese unterbleiben.“
  * § 115 Abs 2: „Ist im Gesellschaftsvertrage bestimmt, daß die Gesellschafter, denen die Geschäftsführung zusteht, nur zusammen handeln können, so bedarf es für jedes Geschäft der Zustimmung aller geschäftsführenden Gesellschafter, es sei denn, daß Gefahr im Verzug ist.“
  * § 115 Abs 3 Satz 1: „Ist ein Gesellschafter an die Weisungen der übrigen Gesellschafter gebunden, so kann er von den ihm erteilten Weisungen abweichen, wenn er den Umständen nach annehmen darf, dass die übrigen Gesellschafter bei Kenntnis der Sachlage die Abweichung billigen würden.“
  * § 115 Abs 3 Satz 2: „Er hat die Abweichung den übrigen Gesellschaftern anzuzeigen und ihre Entscheidung abzuwarten, wenn nicht Gefahr im Verzug ist.“
* **§ 116 UGB:**
  * § 116 Abs 1: „Die Befugnis zur Geschäftsführung erstreckt sich auf alle Handlungen, die der gewöhnliche Geschäftsbetrieb der Gesellschaft mit sich bringt.“
  * § 116 Abs 2: „Zur Vornahme von Handlungen, die darüber hinausgehen, ist ein einstimmiger Beschluss aller Gesellschafter erforderlich.“
  * § 116 Abs 3 Satz 1: „Zur Bestellung eines Prokuristen bedarf es der Zustimmung aller geschäftsführenden Gesellschafter, es sei denn, daß Gefahr im Verzug ist.“
  * § 116 Abs 3 Satz 2: „Der Widerruf der Prokura kann von jedem der zur Erteilung oder zur Mitwirkung bei der Erteilung befugten Gesellschafter erfolgen.“
* **§ 117 UGB:**
  * § 117 Abs 1: „Die Befugnis zur Geschäftsführung kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein wichtiger Grund vorliegt; ein solcher Grund ist insbesondere grobe Pflichtverletzung oder Unfähigkeit zur ordnungsmäßigen Geschäftsführung.“
  * § 117 Abs 2 Satz 1: „Ein Gesellschafter kann die Geschäftsführung kündigen, wenn ein wichtiger Grund vorliegt.“
  * § 117 Abs 2 Satz 2: „Auf dieses Recht kann nicht verzichtet werden.“
  * § 117 Abs 3 Satz 1: „Die Geschäftsführung darf nur in der Art gekündigt werden, dass die Gesellschafter für die Führung der Geschäfte anderweitig Vorsorge treffen können, es sei denn, dass ein wichtiger Grund für die unzeitige Kündigung vorliegt.“
  * § 117 Abs 3 Satz 2: „Kündigt der Gesellschafter ohne solchen Grund zur Unzeit, so hat er der Gesellschaft den daraus entstehenden Schaden zu ersetzen.“
* **§ 118 UGB:**
  * § 118 Abs 1: „Ein Gesellschafter kann sich, auch wenn er von der Geschäftsführung ausgeschlossen ist, von den Angelegenheiten der Gesellschaft persönlich unterrichten, die Bücher und Schriften der Gesellschaft einsehen und sich aus ihnen einen Jahresabschluss oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, eine sonstige Abrechnung anfertigen oder die Vorlage eines solchen Abschlusses oder einer solchen Abrechnung fordern.“
  * § 118 Abs 2: „Eine Vereinbarung, durch die dieses Recht ausgeschlossen oder beschränkt wird, ist unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 114 (1 Treffer), § 115 (1), § 116 (1), § 117 (1), § 118 (1). Nicht abgefragt: VwGH und VfGH.
* **RS0061757** (`ECLI:AT:OGH0002:1966:RS0061757`, 8Ob221/66; 8Ob354/66; 6Ob89/16f; 6Ob165/21i; 2021-10-20), zu § 118 Abs 1: »Das Recht des Gesellschafters, in die Geschäftsbücher Einsicht zu nehmen, kann grundsätzlich vom Gesellschafter nur persönlich ausgeübt werden (EvBl 1962/378 S 466).« Und weiter: »Die Mitwirkung eines Buchsachverständigen bei der persönlich vorzunehmenden Bucheinsicht kann dem Gesellschafter aber grundsätzlich nicht verwehrt werden, es sei denn, daß die Mitwirkung völlig überflüssig wäre oder Belangen der Gesellschaft widerspräche.« Der Wortlaut des § 118 Abs 1 („persönlich unterrichten“, „einsehen“) verlangt ebenfalls persönliches Handeln; der zweite Satz geht über den Text hinaus (Rechtsprechungssatz) und ist als `OGGeschaeftsfuehrung.verwehrungSachverstaendigerZulaessig` modelliert.
* **RS0016746** (`ECLI:AT:OGH0002:1979:RS0016746`, 1Ob633/79 u. a.; 2009-03-26), zu den §§ 115 und 116: »Beschlüsse, deren Zustandekommen oder Inhalt gegen das Gesetz oder gegen den Gesellschaftsvertrag verstößt, sind grundsätzlich nichtig.« Siehe Modul `OGBeschlussfassung`; die Nichtigkeit ist nicht modelliert (die Ausnahmen von „grundsätzlich“ sind nicht belegt).
* **RS0130665** (`ECLI:AT:OGH0002:2016:RS0130665`, 6Ob171/15p; 6Ob198/15h; 2016-08-30), zu § 114: »Auf Ersatzansprüche einer GmbH & Co KG gegen den Geschäftsführer der Komplementärgesellschaft kommt analog die fünfjährige Verjährungsfrist des § 25 Abs 6 GmbHG zur Anwendung.« Eine Analogie zum GmbH-Recht, die nicht zum offenen Gesellschafter gehört; nicht modelliert.
* **RW0001034** (`ECLI:AT:OLG0009:2023:RW0001034`, 33R69/23v; 2023-07-17), zu den §§ 117 und 127: »Im Rechtsstreit über die Abberufung eines Gesellschafter-Geschäftsführers einer GmbH bilden alle Gesellschafter eine einheitliche Streitpartei im Sinne des § 14 ZPO.« Betrifft die GmbH und das Verfahrensrecht; nicht übertragen und nicht modelliert (die Klage aller übrigen Gesellschafter ist hier eine Voraussetzung des Entzugs, `OGGeschaeftsfuehrung.alleUebrigenKlagen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 114 Abs 1 und 2: „berechtigt und verpflichtet“ gibt jedem Gesellschafter Recht und Pflicht; wird die Geschäftsführung im Vertrag einem oder mehreren übertragen, sind die übrigen ausgeschlossen. Das Modell führt die Gruppe der Geschäftsführer und die ausgeschlossene Gruppe getrennt.
* § 114 Abs 3: Die Pflicht zu Nachrichten hängt an der Erforderlichkeit (Wertung); Auskunft und Rechenschaft schuldet der Geschäftsführer „auf Verlangen“. Ohne Verlangen gibt Abs 3 die Pflicht nicht (`Wertung.nein` heißt hier: nach Abs 3 nicht geschuldet; andere Rechtsgrundlagen bleiben unentschieden).
* § 114 Abs 4: „im Zweifel“ gibt die Regel, dass die Übertragung an Dritte nicht erlaubt ist; steht die Gestattung nicht fest (`Wertung.nein` oder `Wertung.offen`), gilt die Regel. Satz 2 gilt nur für den gestatteten Fall; für die nicht gestattete Übertragung sagt der Text nichts über das Verschulden (`Haftung.nichtGeregelt`). Satz 3 spricht vom „Gehilfen“, der nicht der Dritte des Satzes 1 ist; das Modell trennt beide (`Dritter`).
* § 115 Abs 1: „widerspricht … ein anderer geschäftsführender Gesellschafter“: Der Widerspruch steht der Handlung entgegen, auch bei Gefahr im Verzug; Abs 1 nennt keine Ausnahme (anders Abs 2).
* § 115 Abs 3 Satz 2: Ob die Anzeigepflicht bei Gefahr im Verzug entfällt, sagt der Text nicht eindeutig („hat … anzuzeigen und … abzuwarten, wenn nicht Gefahr im Verzug ist“). Lesart 1: Die Bedingung gilt für beides. Lesart 2: Nur das Abwarten entfällt. Das Modell verneint das Abwarten bei Gefahr im Verzug und lässt die Anzeige `offen`.
* § 116 Abs 1 und 2: „gewöhnlich“ ist eine Wertung. Fehlt der einstimmige Beschluss aller Gesellschafter, hängt die Befugnis an dieser Wertung; der einstimmige Beschluss ist nach dem Text („erforderlich“) eine notwendige Bedingung und sagt nicht, dass er genügt; liegt er vor, gibt das Modell `Wertung.offen`, fehlt er bei einer nicht gewöhnlichen Handlung, `Wertung.nein`.
* § 116 Abs 3: Für die Bestellung (Erteilung der Prokura) braucht es die Zustimmung aller geschäftsführenden Gesellschafter, für den Widerruf „kann“ jeder zur Erteilung befugte Gesellschafter handeln; das Modell gibt für diese `some true` und für andere `none` (kein Umkehrschluss aus „kann“, zum Beispiel Beschluss der Gesellschaft). Die Zustimmung aller ist notwendige Bedingung, das Modell gibt bei erfüllter Bedingung `Wertung.offen`. Die Voraussetzungen des § 48 Abs 1 (`ProkuraErteilungUmfang.prokuraErteilung`) prüft dieses Modul nicht.
* § 117 Abs 1: „wichtiger Grund“ ist eine Wertung; die genannten Beispiele (grobe Pflichtverletzung, Unfähigkeit) sind wichtige Gründe. Die Entscheidung trifft das Gericht („kann … entzogen werden“); das Modell prüft die Voraussetzungen, nicht ihr Ergebnis.
* § 117 Abs 2 Satz 1: „kann … kündigen, wenn ein wichtiger Grund vorliegt“ nennt eine hinreichende Bedingung für das Recht, nicht eine notwendige: Das Modell gibt bei wichtigem Grund `Wertung.ja`, sonst `Wertung.offen` (Abs 3 Satz 2 setzt selbst eine Kündigung „ohne solchen Grund“ voraus).
* § 117 Abs 3 Satz 1: „in der Art gekündigt werden, dass die Gesellschafter für die Führung der Geschäfte anderweitig Vorsorge treffen können“: Ob eine Vorsorge möglich ist, ist Tatsache; ein wichtiger Grund für die unzeitige Kündigung ist Wertung.
* § 117 Abs 3 Satz 2: Die Schadensersatzpflicht trifft den, der „ohne solchen Grund zur Unzeit“ kündigt; wer nicht zur Unzeit kündigt, wird von Satz 2 nicht erfasst (`nein`: keine Pflicht aus Satz 2).
* § 118 Abs 1: Das Recht steht dem Gesellschafter zu, „auch wenn er von der Geschäftsführung ausgeschlossen ist“; das Modell zeigt, dass der Ausschluss unerheblich ist.
* § 118 Abs 2: Eine Vereinbarung, die das Recht erweitert, nennt der Text nicht (`offen`).

## Befunde

* **Geschäftsführer und ausgeschlossene Gesellschafter, Pflichten und Haftung für Dritte und Gehilfen (`OGGeschaeftsfuehrung.og_fuehrung_geschaeftsfuehrer_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_pflichten_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_uebertragung_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_haftung_beispiele`).**
* **Einzel- und Gesamtgeschäftsführung, Weisung und Abweichung (`OGGeschaeftsfuehrung.og_fuehrung_handlung_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_weisung_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_abweichung_beispiele`).**
* **Befugnis im gewöhnlichen Geschäftsbetrieb und darüber hinaus, Prokura: alle zur Erteilung, einer zum Widerruf (`OGGeschaeftsfuehrung.befugnis_beispiele`, `OGGeschaeftsfuehrung.prokura_beispiele`).**
* **Entzug auf Klage aller übrigen, Kündigung und Schadensersatz bei Unzeit (`OGGeschaeftsfuehrung.og_fuehrung_entzug_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_kuendigung_beispiele`).**
* **Kontrollrecht unabhängig von der Geschäftsführung, Vereinbarungen unwirksam, Sachverständiger (`OGGeschaeftsfuehrung.kontrollrechte_beispiele`, `OGGeschaeftsfuehrung.og_fuehrung_abrede_beispiele`, `OGGeschaeftsfuehrung.sachverstaendiger_beispiele`).**

**Annahmen:** (1) Gesellschafter werden durch Zahlen bezeichnet. (2) „Gefahr im Verzug“, „Klage aller übrigen“ und „Verlangen“ sind feststehende Eingaben; „wichtiger Grund“, „gewöhnlich“, „erforderlich“ und „annehmen darf“ sind Wertungen. (3) Ein einstimmiger Beschluss ist für Handlungen über den gewöhnlichen Betrieb hinaus notwendig, aber nicht hinreichend (`Wertung.offen`).

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 73 Mutanten, 70 gültig, 66 getötet, 4 überlebt, 3 ungültig. Die vier Überlebenden vertauschen die Argumente von `Wertung.und` oder `Wertung.oder` und sind gleichwertig (kommutativ). Für `geschaeftsfuehrer` gab es keinen gültigen Werkzeug-Mutanten; Handmutant (Filter umgekehrt) wird getötet. Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 114 bis 118 sind einer Definition zugeordnet. Die Entscheidung des Gerichts, die Höhe des Schadens und die Nichtigkeit von Beschlüssen stehen außerhalb des Textes dieser Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114 bis 118 UGB (Geschäftsführung: Pflichten, Einzel- und Gesamtführung, Befugnis, Prokura, Entzug, Kündigung, Kontrollrecht), OGH RS0061757 | `og_fuehrung_geschaeftsfuehrer_beispiele`, `og_fuehrung_handlung_beispiele`, `befugnis_beispiele`, `prokura_beispiele`, `og_fuehrung_entzug_beispiele`, `og_fuehrung_kuendigung_beispiele`, `sachverstaendiger_beispiele`

namespace AustrianLawLean.UGB.OGGeschaeftsfuehrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 114: Geschäftsführung -/

/-- § 114 Abs 1 und 2: Zur Führung der Geschäfte sind alle Gesellschafter berechtigt und verpflichtet; ist die Geschäftsführung im Gesellschaftsvertrag einem oder mehreren Gesellschaftern
    übertragen (`uebertragen`), führen nur diese. Die Liste der Geschäftsführer ohne Wiederholung der Gesellschafter außerhalb der Gruppe.
    @key p114/abs1, p114/abs2 -/
def geschaeftsfuehrer (gesellschafter : List Nat) (uebertragen : Option (List Nat)) : List Nat :=
  match uebertragen with
  | none => gesellschafter
  | some l => gesellschafter.filter l.contains

/-- § 114 Abs 2: Die übrigen Gesellschafter sind von der Geschäftsführung ausgeschlossen, wenn sie im Vertrag übertragen ist.
    @key p114/abs2 -/
def ausgeschlossenVonGeschaeftsfuehrung (gesellschafter : List Nat) (uebertragen : Option (List Nat)) : List Nat :=
  match uebertragen with
  | none => []
  | some l => gesellschafter.filter (fun g => !l.contains g)

theorem og_fuehrung_geschaeftsfuehrer_beispiele :
    geschaeftsfuehrer [1, 2, 3] none = [1, 2, 3] ∧ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] none = [] ∧
    geschaeftsfuehrer [1, 2, 3] (some [2]) = [2] ∧ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] (some [2]) = [1, 3] ∧
    geschaeftsfuehrer [1, 2, 3] (some [2, 3]) = [2, 3] ∧ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] (some [2, 3]) = [1] ∧
    -- wer nicht Gesellschafter ist, führt nicht
    geschaeftsfuehrer [1, 2] (some [7]) = [] := by
  decide

/-- Die Pflichten eines geschäftsführenden Gesellschafters (Abs 3). -/
inductive Pflicht where
  /-- Die erforderlichen Nachrichten geben. -/
  | nachricht
  /-- Auf Verlangen über den Stand der Geschäfte Auskunft erteilen. -/
  | auskunft
  /-- Auf Verlangen Rechenschaft ablegen. -/
  | rechenschaft
  deriving DecidableEq, Repr

/-- § 114 Abs 3: Ein geschäftsführender Gesellschafter ist verpflichtet, der Gesellschaft die erforderlichen Nachrichten (`erforderlich`: Wertung) zu geben, auf Verlangen
    (`verlangt`) über den Stand der Geschäfte Auskunft zu erteilen und Rechenschaft abzulegen. Das Ergebnis sagt, ob die Pflicht nach Abs 3 besteht.
    @key p114/abs3 -/
def pflichtBesteht (p : Pflicht) (verlangt : Bool) (erforderlich : Wertung) : Wertung :=
  match p with
  | .nachricht => erforderlich
  | .auskunft | .rechenschaft => Wertung.ofBool verlangt

theorem og_fuehrung_pflichten_beispiele :
    pflichtBesteht .nachricht false .ja = .ja ∧ pflichtBesteht .nachricht true .nein = .nein ∧
    pflichtBesteht .nachricht false .offen = .offen ∧
    pflichtBesteht .auskunft true .nein = .ja ∧ pflichtBesteht .auskunft false .ja = .nein ∧
    pflichtBesteht .rechenschaft true .nein = .ja ∧ pflichtBesteht .rechenschaft false .ja = .nein := by
  decide

/-- § 114 Abs 4 Satz 1: Ein Gesellschafter darf im Zweifel die Führung der Geschäfte nicht einem Dritten übertragen: `ja` nur, wenn die Gestattung feststeht, sonst `nein`.
    @key p114/abs4/satz1 -/
def uebertragungAnDrittenErlaubt (gestattet : Wertung) : Wertung :=
  match gestattet with
  | .ja => .ja
  | _ => .nein

theorem og_fuehrung_uebertragung_beispiele :
    uebertragungAnDrittenErlaubt .ja = .ja ∧ uebertragungAnDrittenErlaubt .nein = .nein ∧ uebertragungAnDrittenErlaubt .offen = .nein := by
  decide

/-- Wer für das Verschulden einzustehen ist: der Dritte, dem die Führung übertragen ist (Satz 2), oder ein Gehilfe (Satz 3). -/
inductive Dritter where
  /-- Der Dritte, dem die Geschäftsführung übertragen ist. -/
  | uebernehmer
  /-- Ein Gehilfe des Gesellschafters. -/
  | gehilfe
  deriving DecidableEq, Repr

/-- Ob der Gesellschafter für ein Verschulden einzustehen hat. -/
inductive Haftung where
  /-- Er hat dafür einzustehen. -/
  | haftet
  /-- Er hat dafür nicht einzustehen. -/
  | haftetNicht
  /-- Der Text sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 114 Abs 4 Satz 2 und 3: Ist die Übertragung an einen Dritten gestattet (`gestattet`), hat der Gesellschafter nur ein ihm bei der Übertragung zur Last fallendes Verschulden zu
    vertreten (Satz 2); das Verschulden eines Gehilfen hat er in gleichem Umfang zu vertreten wie eigenes (Satz 3: `verschuldenGehilfe`). Ohne Gestattung sagt Satz 2 nichts.
    @key p114/abs4/satz2, p114/abs4/satz3 -/
def haftungFuerDritten (art : Dritter) (gestattet verschuldenBeiUebertragung verschuldenGehilfe : Bool) : Haftung :=
  match art with
  | .uebernehmer =>
    if gestattet then (if verschuldenBeiUebertragung then .haftet else .haftetNicht) else .nichtGeregelt
  | .gehilfe => if verschuldenGehilfe then .haftet else .nichtGeregelt

theorem og_fuehrung_haftung_beispiele :
    haftungFuerDritten .uebernehmer true true false = .haftet ∧ haftungFuerDritten .uebernehmer true false true = .haftetNicht ∧
    haftungFuerDritten .uebernehmer false true true = .nichtGeregelt ∧
    haftungFuerDritten .gehilfe false false true = .haftet ∧ haftungFuerDritten .gehilfe true true false = .nichtGeregelt := by
  decide

/-! ## § 115: Mehrere Geschäftsführer, Weisungen -/

/-- Wie mehrere Geschäftsführer zusammenwirken. -/
inductive Fuehrungsart where
  /-- Jeder ist allein zu handeln berechtigt (Abs 1). -/
  | einzel
  /-- Sie können nur zusammen handeln (Vertrag, Abs 2). -/
  | gesamt
  deriving DecidableEq, Repr

/-- § 115 Abs 1 und 2: Bei Einzelgeschäftsführung ist jeder allein zu handeln berechtigt; widerspricht ein anderer geschäftsführender Gesellschafter, muss die Handlung unterbleiben.
    Bei Gesamtgeschäftsführung bedarf es für jedes Geschäft der Zustimmung aller geschäftsführenden Gesellschafter, es sei denn, dass Gefahr im Verzug ist.
    @key p115/abs1, p115/abs2 -/
def handlungZulaessig (art : Fuehrungsart) (widerspruchEinesAnderen zustimmungAller gefahrImVerzug : Bool) : Bool :=
  match art with
  | .einzel => !widerspruchEinesAnderen
  | .gesamt => zustimmungAller || gefahrImVerzug

theorem og_fuehrung_handlung_beispiele :
    handlungZulaessig .einzel false false false = true ∧ handlungZulaessig .einzel true false false = false ∧
    -- bei Einzelgeschäftsführung hilft weder Zustimmung noch Gefahr im Verzug gegen den Widerspruch
    handlungZulaessig .einzel true true true = false ∧
    handlungZulaessig .gesamt false true false = true ∧ handlungZulaessig .gesamt false false false = false ∧
    handlungZulaessig .gesamt false false true = true := by
  decide

/-- § 115 Abs 3 Satz 1: Ist ein Gesellschafter an Weisungen der übrigen gebunden (`gebunden`), darf er abweichen, wenn er den Umständen nach annehmen darf, dass die übrigen bei Kenntnis
    der Sachlage die Abweichung billigen würden (`billigungAnnehmenDarf`: Wertung). Ohne Bindung sagt Abs 3 nichts (`none`).
    @key p115/abs3/satz1 -/
def abweichungVonWeisung (gebunden : Bool) (billigungAnnehmenDarf : Wertung) : Option Wertung :=
  if gebunden then some billigungAnnehmenDarf else none

theorem og_fuehrung_weisung_beispiele :
    abweichungVonWeisung true .ja = some .ja ∧ abweichungVonWeisung true .nein = some .nein ∧
    abweichungVonWeisung true .offen = some .offen ∧ abweichungVonWeisung false .ja = none := by
  decide

/-- Die Pflichten des Abweichenden nach Satz 2: die Abweichung anzuzeigen (Wertung: Lesart des Gefahr-im-Verzug-Vorbehalts) und die Entscheidung abzuwarten. -/
structure Abweichungspflichten where
  /-- Die Abweichung ist anzuzeigen. -/
  anzeigen : Wertung
  /-- Die Entscheidung der übrigen Gesellschafter ist abzuwarten. -/
  abwarten : Bool
  deriving DecidableEq, Repr

/-- § 115 Abs 3 Satz 2: Der Abweichende hat die Abweichung den übrigen anzuzeigen und ihre Entscheidung abzuwarten, wenn nicht Gefahr im Verzug ist. Das Abwarten entfällt bei Gefahr
    im Verzug; ob dann auch die Anzeige entfällt, sagt der Text nicht eindeutig (`offen`).
    @key p115/abs3/satz2 -/
def pflichtenBeiAbweichung (gefahrImVerzug : Bool) : Abweichungspflichten :=
  { anzeigen := if gefahrImVerzug then .offen else .ja, abwarten := !gefahrImVerzug }

theorem og_fuehrung_abweichung_beispiele :
    pflichtenBeiAbweichung false = ⟨.ja, true⟩ ∧ pflichtenBeiAbweichung true = ⟨.offen, false⟩ := by
  decide

/-! ## § 116: Umfang der Befugnis, Prokura -/

/-- § 116 Abs 1 und 2: Die Befugnis zur Geschäftsführung erstreckt sich auf alle Handlungen, die der gewöhnliche Geschäftsbetrieb mit sich bringt (`gewoehnlich`: Wertung);
    zu Handlungen darüber hinaus ist ein einstimmiger Beschluss aller Gesellschafter erforderlich (notwendige Bedingung): fehlt er, `nein`; liegt er vor,
    `offen`.
    @key p116/abs1, p116/abs2 -/
def befugt (gewoehnlich : Wertung) (einstimmigerBeschlussAllerGesellschafter : Bool) : Wertung :=
  match gewoehnlich with
  | .ja => .ja
  | .nein => if einstimmigerBeschlussAllerGesellschafter then .offen else .nein
  | .offen => .offen

theorem befugnis_beispiele :
    befugt .ja false = .ja ∧ befugt .nein false = .nein ∧ befugt .offen false = .offen ∧
    befugt .nein true = .offen ∧ befugt .offen true = .offen ∧ befugt .ja true = .ja := by
  decide

/-- § 116 Abs 3 Satz 1: Zur Bestellung eines Prokuristen bedarf es der Zustimmung aller geschäftsführenden Gesellschafter, es sei denn, dass Gefahr im Verzug ist.
    Die Zustimmung (oder die Gefahr im Verzug) ist eine notwendige Bedingung: fehlen beide, `nein`; sonst `offen` (weitere Voraussetzungen nach § 48 Abs 1 prüft das
    Modul nicht).
    @key p116/abs3/satz1 -/
def prokuraBestellungVoraussetzung (geschaeftsfuehrende zugestimmt : List Nat) (gefahrImVerzug : Bool) : Wertung :=
  if geschaeftsfuehrende.all zugestimmt.contains || gefahrImVerzug then .offen else .nein

/-- § 116 Abs 3 Satz 2: Der Widerruf der Prokura kann von jedem der zur Erteilung oder zur Mitwirkung bei der Erteilung befugten Gesellschafter erfolgen: für diese
    `some true`; für andere sagt der Text nichts (`none`).
    @key p116/abs3/satz2 -/
def prokuraWiderrufMoeglich (befugte : List Nat) (wer : Nat) : Option Bool := if befugte.contains wer then some true else none

theorem prokura_beispiele :
    prokuraBestellungVoraussetzung [1, 2, 3] [1, 2, 3] false = .offen ∧ prokuraBestellungVoraussetzung [1, 2, 3] [1, 2] false = .nein ∧
    prokuraBestellungVoraussetzung [1, 2, 3] [1, 2] true = .offen ∧
    -- der Widerruf braucht nur einen der Befugten
    prokuraWiderrufMoeglich [1, 2, 3] 2 = some true ∧ prokuraWiderrufMoeglich [1, 2, 3] 9 = none := by
  decide

/-! ## § 117: Entzug und Kündigung -/

/-- Alle übrigen Gesellschafter (außer dem Betroffenen) klagen. -/
def alleUebrigenKlagen (gesellschafter klaeger : List Nat) (betroffener : Nat) : Bool :=
  (gesellschafter.filter (fun g => g != betroffener)).all klaeger.contains

/-- Der wichtige Grund des § 117 Abs 1 (und des § 127): grobe Pflichtverletzung und Unfähigkeit sind wichtige Gründe; sonst entscheidet die Wertung `sonstigerGrund`. -/
def wichtigerGrundEntzug (grobePflichtverletzung unfaehigkeit : Bool) (sonstigerGrund : Wertung) : Wertung :=
  if grobePflichtverletzung || unfaehigkeit then .ja else sonstigerGrund

/-- § 117 Abs 1: Die Befugnis zur Geschäftsführung kann einem Gesellschafter aufgrund einer Klage aller übrigen Gesellschafter durch gerichtliche Entscheidung entzogen werden, wenn ein
    wichtiger Grund vorliegt. Das Ergebnis sagt, ob die Voraussetzungen vorliegen.
    @key p117/abs1 -/
def entzugVoraussetzungen (alleUebrigenKlagen : Bool) (wichtigerGrund : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool alleUebrigenKlagen) wichtigerGrund

theorem og_fuehrung_entzug_beispiele :
    alleUebrigenKlagen [1, 2, 3] [2, 3] 1 = true ∧ alleUebrigenKlagen [1, 2, 3] [2] 1 = false ∧
    alleUebrigenKlagen [1, 2, 3] [1, 2, 3] 1 = true ∧ alleUebrigenKlagen [1] [] 1 = true ∧
    wichtigerGrundEntzug true false .nein = .ja ∧ wichtigerGrundEntzug false true .nein = .ja ∧
    wichtigerGrundEntzug false false .nein = .nein ∧ wichtigerGrundEntzug false false .offen = .offen ∧
    entzugVoraussetzungen true .ja = .ja ∧ entzugVoraussetzungen false .ja = .nein ∧
    entzugVoraussetzungen true .offen = .offen ∧ entzugVoraussetzungen false .offen = .nein := by
  decide

/-- § 117 Abs 2 Satz 1: Ein Gesellschafter kann die Geschäftsführung kündigen, wenn ein wichtiger Grund vorliegt: bei wichtigem Grund `ja`; sonst sagt der Text nichts
    (`offen`), denn Abs 3 Satz 2 setzt selbst eine Kündigung ohne wichtigen Grund voraus.
    @key p117/abs2/satz1 -/
def kuendigungMoeglich (wichtigerGrund : Wertung) : Wertung :=
  match wichtigerGrund with
  | .ja => .ja
  | _ => .offen

/-- § 117 Abs 2 Satz 2: Auf dieses Recht kann nicht verzichtet werden: Ein Verzicht ist nicht wirksam.
    @key p117/abs2/satz2 -/
def verzichtAufKuendigungsrechtWirksam : Bool := false

/-- § 117 Abs 3 Satz 1: Die Geschäftsführung darf nur in der Art gekündigt werden, dass die Gesellschafter anderweitig Vorsorge treffen können (`vorsorgeMoeglich`), es sei denn, dass ein
    wichtiger Grund für die unzeitige Kündigung vorliegt (`wichtigerGrundFuerUnzeit`: Wertung). Das ist eine notwendige Bedingung für die Art der Kündigung: fehlen beide,
    `nein`; sonst `offen`.
    @key p117/abs3/satz1 -/
def artDerKuendigungZulaessig (vorsorgeMoeglich : Bool) (wichtigerGrundFuerUnzeit : Wertung) : Wertung :=
  match Wertung.oder (Wertung.ofBool vorsorgeMoeglich) wichtigerGrundFuerUnzeit with
  | .nein => .nein
  | _ => .offen

/-- § 117 Abs 3 Satz 2: Kündigt der Gesellschafter ohne solchen Grund zur Unzeit, hat er der Gesellschaft den daraus entstehenden Schaden zu ersetzen: Die Pflicht besteht bei Kündigung zur
    Unzeit (`zurUnzeit`) ohne wichtigen Grund.
    @key p117/abs3/satz2 -/
def schadensersatzBeiUnzeit (zurUnzeit : Bool) (wichtigerGrundFuerUnzeit : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zurUnzeit) (Wertung.nicht wichtigerGrundFuerUnzeit)

theorem og_fuehrung_kuendigung_beispiele :
    kuendigungMoeglich .ja = .ja ∧ kuendigungMoeglich .nein = .offen ∧ kuendigungMoeglich .offen = .offen ∧
    verzichtAufKuendigungsrechtWirksam = false ∧
    artDerKuendigungZulaessig true .nein = .offen ∧ artDerKuendigungZulaessig false .ja = .offen ∧
    artDerKuendigungZulaessig false .nein = .nein ∧ artDerKuendigungZulaessig false .offen = .offen ∧
    schadensersatzBeiUnzeit true .nein = .ja ∧ schadensersatzBeiUnzeit true .ja = .nein ∧
    schadensersatzBeiUnzeit false .nein = .nein ∧ schadensersatzBeiUnzeit true .offen = .offen := by
  decide

/-! ## § 118: Kontrollrecht -/

/-- Die Rechte des Abs 1. -/
inductive Kontrollrecht where
  /-- Sich von den Angelegenheiten der Gesellschaft persönlich unterrichten. -/
  | unterrichtung
  /-- Die Bücher und Schriften der Gesellschaft einsehen. -/
  | einsicht
  /-- Aus den Büchern einen Jahresabschluss (oder eine sonstige Abrechnung) anfertigen oder die Vorlage eines solchen fordern. -/
  | abschlussAnfertigenOderFordern
  deriving DecidableEq, Repr

/-- § 118 Abs 1: Ein Gesellschafter hat diese Rechte, auch wenn er von der Geschäftsführung ausgeschlossen ist (`_ausgeschlossen`; der Ausschluss ist unerheblich).
    @key p118/abs1 -/
def kontrollrechte (_ausgeschlossen : Bool) : List Kontrollrecht :=
  [.unterrichtung, .einsicht, .abschlussAnfertigenOderFordern]

theorem kontrollrechte_beispiele :
    kontrollrechte true = [.unterrichtung, .einsicht, .abschlussAnfertigenOderFordern] ∧
    kontrollrechte false = [.unterrichtung, .einsicht, .abschlussAnfertigenOderFordern] := by
  decide

/-- Eine Vereinbarung über das Kontrollrecht. -/
inductive Abrede where
  /-- Sie schließt das Recht aus. -/
  | ausschluss
  /-- Sie beschränkt das Recht. -/
  | beschraenkung
  /-- Sie erweitert das Recht. -/
  | erweiterung
  deriving DecidableEq, Repr

/-- § 118 Abs 2: Eine Vereinbarung, durch die das Recht ausgeschlossen oder beschränkt wird, ist unwirksam. Eine Erweiterung nennt der Text nicht (`offen`).
    @key p118/abs2 -/
def abredeWirksam : Abrede → Wertung
  | .ausschluss => .nein
  | .beschraenkung => .nein
  | .erweiterung => .offen

theorem og_fuehrung_abrede_beispiele :
    abredeWirksam .ausschluss = .nein ∧ abredeWirksam .beschraenkung = .nein ∧ abredeWirksam .erweiterung = .offen := by
  decide

/-- **Rechtsprechungssatz (RS0061757):** Die Mitwirkung eines Buchsachverständigen bei der Bucheinsicht kann dem Gesellschafter grundsätzlich nicht verwehrt werden, es sei denn,
    sie wäre völlig überflüssig oder widerspräche Belangen der Gesellschaft: Die Verwehrung ist zulässig, wenn eines von beidem zutrifft. -/
def verwehrungSachverstaendigerZulaessig (ueberfluessig widersprichtBelangen : Wertung) : Wertung :=
  Wertung.oder ueberfluessig widersprichtBelangen

theorem sachverstaendiger_beispiele :
    verwehrungSachverstaendigerZulaessig .nein .nein = .nein ∧ verwehrungSachverstaendigerZulaessig .ja .nein = .ja ∧
    verwehrungSachverstaendigerZulaessig .nein .ja = .ja ∧ verwehrungSachverstaendigerZulaessig .offen .nein = .offen ∧
    verwehrungSachverstaendigerZulaessig .offen .ja = .ja := by
  decide

end AustrianLawLean.UGB.OGGeschaeftsfuehrung
