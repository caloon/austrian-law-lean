import AustrianLawLean.Grundlagen.Wertung

/-!
# Verlustabzug, Verschiebung und stille Reserven (§§ 117a, 118 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 117a (`NOR12055738`), § 118 (`NOR12050049`).

Die beiden Übergangsvorschriften regeln den Ausschluss des Verlustabzugs bei Sanierungsgewinnen (§ 117a Abs 1), die Ausdehnung der Verschiebung der steuerlichen Erfassung auf Gewinne aus der Aufdeckung stiller Reserven (§ 117a Abs 2) sowie zwei Anwendungsbeschränkungen für vorzeitig abgeschriebene Gebäude (§ 118). Die Verweise auf § 117 Abs 7, § 12 Abs 2 und § 24 Abs 6 sind Verweise, deren Inhalt in anderen Paragraphen steht; modelliert ist, was die beiden Paragraphen selbst festlegen. Wo der Text nichts sagt, ist das Ergebnis `none`.

Zitate:
* **§ 117a EStG 1988:**
  * § 117a Abs 1 Satz 1: „Für den ab der Veranlagung 1998 vorzunehmenden Verlustabzug gilt folgendes: Der Verlustabzug für in den Kalenderjahren 1989 bis 1996 entstandene Verluste ist insoweit nicht zulässig,“
  * § 117a Abs 1 Strich 1: „als bei der Veranlagung für das Jahr 1996 bzw 1997 ein steuerfreier Sanierungsgewinn angefallen ist und“
  * § 117a Abs 1 Strich 2: „unter Außerachtlassung der Bestimmungen des § 117 Abs. 7 Z 1 ein Verlustabzug anzusetzen wäre.“
  * § 117a Abs 2 Satz 1: „§ 117 Abs. 7 Z 2 ist auch auf Gewinne aus der Aufdeckung stiller Reserven bei Anteilen an einer Körperschaft von mehr als 10% sowie bei Grundstücken und Gebäuden anzuwenden, wenn in all diesen Fällen die Voraussetzungen des § 12 Abs. 2 vorliegen.“
  * § 117a Abs 2 Satz 2: „Eine Verschiebung der steuerlichen Erfassung schließt die Anwendung des § 12 aus.“
* **§ 118 EStG 1988:**
  * § 118 Abs 1: „§ 24 Abs. 6 ist nur auf Gebäude (Gebäudeteile) anzuwenden, die nicht gemäß § 8 Abs. 2 Z 1 lit. a EStG 1972 vorzeitig abgeschrieben wurden.“
  * § 118 Abs 2: „Die in § 12 Abs. 2 genannte Frist von fünfzehn Jahren gilt auch für Gebäude (Gebäudeteile), die nach den §§ 8 und 122 Abs. 3 EStG 1972, § 38 Abs. 1 des Stadterneuerungsgesetzes, Art. IV des Bundesgesetzes über die Änderung mietrechtlicher Vorschriften und über Mietzinsbeihilfen, BGBl. Nr. 409/1974, oder § 19 Abs. 1 des Denkmalschutzgesetzes vorzeitig abgeschrieben worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 117a (0 Treffer), § 118 (0 Treffer). 0 Treffer heißt nur, dass das RIS (Justiz) unter diesen Normen nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Entscheidung abgefragt). Offene Wortlautfragen, vom Modell nicht entschieden:**

* § 117a verweist auf „§ 117 Abs. 7 Z 1“ und „§ 117 Abs. 7 Z 2“. Der geltende Text des § 117 hat nur Abs 1 bis 6 (RIS NOR40096439); die Regel über den ausgeschlossenen Verlustabzug 1996 und 1997 steht dort in Abs 6 Satz 3 (beginnend mit „1.“) und die Verschiebung in Abs 6 Z 2. Das Modell folgt dem Sinn der Verweise und nennt die Stelle im Wortlaut. Ob der Verweis ins Leere geht oder ein redaktioneller Verweis auf die frühere Nummerierung ist, entscheidet das Modell nicht.
* § 117a Abs 1 sagt, der Abzug sei „insoweit“ nicht zulässig; ob „insoweit“ das Kleinere von Sanierungsgewinn und fiktivem Verlustabzug meint, sagt der Text nicht (`p117a_beispiele`).
* § 118 Abs 1 beschränkt § 24 Abs 6 auf nicht vorzeitig abgeschriebene Gebäude; daraus folgt nicht, dass § 24 Abs 6 für sie anzuwenden ist (`p118_beispiele`).

## Befunde

* Anteile an einer Körperschaft von genau 10 % sind von der Ausdehnung der Verschiebung nicht erfasst, 11 % schon; Grundstücke und Gebäude immer, sofern die Voraussetzungen des § 12 Abs 2 vorliegen (`p117a_beispiele`).
* Eine Verschiebung schließt die Anwendung des § 12 aus (`paragraph12Anwendbar`); fehlt die Verschiebung, schweigt § 117a Abs 2 Satz 2 (`none`).
* Die 15-Jahres-Frist des § 12 Abs 2 gilt für alle fünf genannten Arten der vorzeitigen Abschreibung (`p118_beispiele`).

**Annahmen:** Beträge in Cent; „insoweit“ ist als Minimum gelesen. Die Voraussetzungen des § 12 Abs 2 und die Anwendung des § 24 Abs 6 stehen nicht im Modell, sie sind Eingaben bzw. bleiben `none`. Der Stand von § 117 Abs 7 im Text ist nicht abgefragt; die Aussage über Abs 1 bis 6 beruht auf dem hier im RIS-Text gelesenen § 117.

## Nicht modelliert

* Der Inhalt der Verweisziele (§ 117 Abs 7, § 12 Abs 2, § 24 Abs 6) steht in anderen Paragraphen und ist hier nicht modelliert; jede Stelle der §§ 117a und 118 ist einer Definition zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.VeraeusserungsgewinneStilleReserven

/-! ## § 117a: Verlustabzug und Verschiebung der steuerlichen Erfassung -/

/-- § 117a Abs 1: Für den ab der Veranlagung 1998 vorzunehmenden Verlustabzug ist der Abzug für in den
    Kalenderjahren 1989 bis 1996 entstandene Verluste „insoweit“ nicht zulässig, als bei der Veranlagung für
    das Jahr 1996 bzw. 1997 ein steuerfreier Sanierungsgewinn angefallen ist und unter Außerachtlassung der
    Bestimmungen des § 117 Abs 7 Z 1 ein Verlustabzug anzusetzen wäre. Lesart von „insoweit“: der
    ausgeschlossene Betrag ist das Kleinere von Sanierungsgewinn und fiktivem Verlustabzug. Für andere
    Verlustjahre oder Veranlagungsjahre vor 1998 sagt Abs 1 nichts (`none`).
    @key p117a/abs1/satz1, p117a/abs1/strich1, p117a/abs1/strich2 -/
def ausgeschlossenerVerlustabzugCent (verlustjahr veranlagungsjahr : Nat) (sanierungsgewinnCent fiktiverAbzugCent : Nat) :
    Option Nat :=
  if 1989 ≤ verlustjahr && verlustjahr ≤ 1996 && 1998 ≤ veranlagungsjahr then
    some (min sanierungsgewinnCent fiktiverAbzugCent)
  else none

/-- Art des Gewinnes aus der Aufdeckung stiller Reserven (§ 117a Abs 2 Satz 1). -/
inductive Aufdeckung where
  /-- Anteile an einer Körperschaft; sie müssen mehr als 10 % betragen. -/
  | anteilAnKoerperschaft (anteilProzent : Nat)
  /-- Grundstücke und Gebäude. -/
  | grundstueckOderGebaeude

/-- § 117a Abs 2 Satz 1: § 117 Abs 7 Z 2 (Verschiebung der steuerlichen Erfassung auf das Veranlagungsjahr
    1998) ist auch auf Gewinne aus der Aufdeckung stiller Reserven bei Anteilen an einer Körperschaft von mehr
    als 10 % (genau 10 % nicht) sowie bei Grundstücken und Gebäuden anzuwenden, wenn in all diesen Fällen die
    Voraussetzungen des § 12 Abs 2 vorliegen (`some true`). Sonst sagt Satz 1 nichts (`none`).
    @key p117a/abs2/satz1 -/
def verschiebungAuchFuerStilleReserven (a : Aufdeckung) (voraussetzungenParagraph12Abs2 : Bool) : Option Bool :=
  let betroffen : Bool :=
    match a with
    | .anteilAnKoerperschaft p => 10 < p
    | .grundstueckOderGebaeude => true
  if betroffen && voraussetzungenParagraph12Abs2 then some true else none

/-- § 117a Abs 2 Satz 2: Eine Verschiebung der steuerlichen Erfassung schließt die Anwendung des § 12 aus
    (`some false`); ohne Verschiebung sagt Satz 2 nichts über § 12 (`none`).
    @key p117a/abs2/satz2 -/
def paragraph12Anwendbar (verschoben : Bool) : Option Bool := if verschoben then some false else none

theorem p117a_beispiele :
    ausgeschlossenerVerlustabzugCent 1989 1998 500 800 = some 500 ∧
    ausgeschlossenerVerlustabzugCent 1996 1998 900 800 = some 800 ∧
    ausgeschlossenerVerlustabzugCent 1993 1999 800 800 = some 800 ∧
    ausgeschlossenerVerlustabzugCent 1993 1998 0 800 = some 0 ∧
    ausgeschlossenerVerlustabzugCent 1988 1998 500 800 = none ∧
    ausgeschlossenerVerlustabzugCent 1997 1998 500 800 = none ∧
    ausgeschlossenerVerlustabzugCent 1990 1997 500 800 = none ∧
    verschiebungAuchFuerStilleReserven (.anteilAnKoerperschaft 11) true = some true ∧
    verschiebungAuchFuerStilleReserven (.anteilAnKoerperschaft 10) true = none ∧
    verschiebungAuchFuerStilleReserven (.anteilAnKoerperschaft 11) false = none ∧
    verschiebungAuchFuerStilleReserven .grundstueckOderGebaeude true = some true ∧
    verschiebungAuchFuerStilleReserven .grundstueckOderGebaeude false = none ∧
    paragraph12Anwendbar true = some false ∧ paragraph12Anwendbar false = none := by
  decide

/-! ## § 118: Veräußerungsgewinne und stille Reserven -/

/-- Rechtsgrundlagen einer vorzeitigen Abschreibung, die § 118 Abs 2 nennt. -/
inductive VorzeitigeAbschreibung where
  /-- § 8 EStG 1972. -/
  | paragraph8EStG1972
  /-- § 122 Abs 3 EStG 1972. -/
  | paragraph122Abs3EStG1972
  /-- § 38 Abs 1 des Stadterneuerungsgesetzes. -/
  | stadterneuerungsgesetz
  /-- Art. IV des Bundesgesetzes über die Änderung mietrechtlicher Vorschriften und über Mietzinsbeihilfen,
      BGBl. Nr. 409/1974. -/
  | mietrechtsaenderung1974
  /-- § 19 Abs 1 des Denkmalschutzgesetzes. -/
  | denkmalschutzgesetz
  deriving DecidableEq, Repr

/-- § 118 Abs 1: § 24 Abs 6 ist nur auf Gebäude (Gebäudeteile) anzuwenden, die nicht gemäß § 8 Abs 2 Z 1
    lit a EStG 1972 vorzeitig abgeschrieben wurden. Ein vorzeitig abgeschriebenes Gebäude ist ausgenommen
    (`some false`); für ein nicht vorzeitig abgeschriebenes Gebäude nennt Abs 1 nur die Bedingung, nicht die
    Anwendung (`none`: ob § 24 Abs 6 sonst zutrifft, entscheidet § 24).
    @key p118/abs1 -/
def paragraph24Abs6Anwendbar (nachParagraph8Abs2Z1LitAVorzeitigAbgeschrieben : Bool) : Option Bool :=
  if nachParagraph8Abs2Z1LitAVorzeitigAbgeschrieben then some false else none

/-- § 118 Abs 2: Die in § 12 Abs 2 genannte Frist von fünfzehn Jahren gilt auch für Gebäude (Gebäudeteile),
    die nach den genannten Bestimmungen vorzeitig abgeschrieben worden sind: die Frist in Jahren (`some 15`);
    sonst sagt Abs 2 nichts (`none`).
    @key p118/abs2 -/
def fristJahre (vorzeitigAbgeschriebenNach : Option VorzeitigeAbschreibung) : Option Nat :=
  match vorzeitigAbgeschriebenNach with
  | some _ => some 15
  | none => none

theorem p118_beispiele :
    paragraph24Abs6Anwendbar true = some false ∧ paragraph24Abs6Anwendbar false = none ∧
    fristJahre (some .paragraph8EStG1972) = some 15 ∧ fristJahre (some .paragraph122Abs3EStG1972) = some 15 ∧
    fristJahre (some .stadterneuerungsgesetz) = some 15 ∧ fristJahre (some .mietrechtsaenderung1974) = some 15 ∧
    fristJahre (some .denkmalschutzgesetz) = some 15 ∧ fristJahre none = none := by
  decide

end AustrianLawLean.EStG.VeraeusserungsgewinneStilleReserven
