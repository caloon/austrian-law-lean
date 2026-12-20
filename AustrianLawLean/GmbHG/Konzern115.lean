import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.GmbHG.Aufsichtsrat29

/-!
# Konzern (§ 115 GmbHG)

Das Modul erfasst den Konzernbegriff des GmbHG: rechtlich selbständige Unternehmen, die zu wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefasst sind (§ 115 Abs 1), und die Fiktion für das herrschende und das abhängige Unternehmen bei beherrschendem Einfluss, unmittelbar oder mittelbar (Abs 2). Der Abgleich mit der Beherrschung in § 29 Abs 1 Z 3 rechnet über `Aufsichtsrat29.erfasst29`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 115 (`NOR12023113`).

Zitate:
* **§ 115 GmbHG:**
  * § 115 Abs 1: „Sind rechtlich selbständige Unternehmen zu wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefaßt, so bilden sie einen Konzern; die einzelnen Unternehmen sind Konzernunternehmen.“
  * § 115 Abs 2: „Steht ein rechtlich selbständiges Unternehmen auf Grund von Beteiligungen oder sonst unmittelbar oder mittelbar unter dem beherrschenden Einfluß eines anderen Unternehmens,so gelten das herrschende und das abhängige Unternehmen zusammen als Konzern und einzeln als Konzernunternehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 115 (6 Treffer, alle gelesen). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 115, OGH **RS0059544** (`ECLI:AT:OGH0002:1988:RS0059544`, 7Ob700/88; 6Ob209/20h; 6Ob112/25a; 2026-06-30): »Überwacht der Geschäftsführer einer Dachgesellschaft Tochtergesellschaften schlecht, verletzt er seine Pflicht zur ordnungsgemäßen Geschäftsführung der Dachgesellschaft. Nichts anderes kann gelten, wenn der Geschäftsführer der Dachgesellschaft auch Geschäftsführer der übrigen Konzerngesellschaft ist.« Einordnung: Pflicht des Geschäftsführers der Dachgesellschaft, die Tochtergesellschaften zu überwachen; siehe Spannungen (`ueberwachungNach115`).
* § 115, OGH **RS0049307** (`ECLI:AT:OGH0002:1991:RS0049307`, 4Ob1/91; 4Ob111/92; 4Ob107/08a; 4Ob106/08d; 4Ob34/20h; 4Ob79/22d; 4Ob76/25t; 2026-03-26): »Aus dem bloßen Bestehen eines Konzerns kann noch nicht die Haftung von Geschäftsführern der beherrschenden Unternehmen für wettbewerbswidrige Handlungen irgendeines dem Konzern angehörenden, rechtlich selbständigen Unternehmens abgeleitet werden.« Einordnung: Lauterkeitsrecht: Aus dem bloßen Bestehen eines Konzerns folgt keine Haftung der Geschäftsführer des herrschenden Unternehmens; nicht modelliert (die Haftung ist nicht Gegenstand des § 115).
* § 115, OGH **RS0049325** (`ECLI:AT:OGH0002:1992:RS0049325`, 4Ob111/92; 4Ob1022/94; 4Ob51/95; 16Ok20/02; 4Ob76/25t; 2026-03-26): »Wie weit Möglichkeit, wettbewerbswidrigen Handlungen Dritter abzustellen zwischen miteinander verflochtenen Gesellschaft besteht, hängt von den Beteiligungsverhältnissen ab; aus ihnen ergibt sich, ob und welche beteiligte Gesellschaft die andere beherrscht und dadurch auch auf das Abstellen von Wettbewerbsverstößen Einfluß nehmen kann.« Einordnung: Lauterkeitsrecht: Einflussmöglichkeit nach den Beteiligungsverhältnissen; nicht modelliert. Dass Beherrschung aus Beteiligungen folgen kann, nennt Abs 2 selbst (`konzernAbs2_115`, Wertung).
* § 115, OGH **RS0049295** (`ECLI:AT:OGH0002:1983:RS0049295`, 6Ob579/83; 1Ob186/98d; 6Ob139/11a; 8Ob104/11v; 9ObA22/12v; 13Os131/12g; 12Os117/12s (12Os118/12p); 11Os53/15a (11Os141/15t); 6Ob209/20h; 2020-11-25): »Der Konzern ist - gleichviel ob er auf vertraglicher Grundlage oder auf faktischen Zusammenschluss beruht - keine Gesellschaft, sondern zeigt bloß ein bestimmtes "Verbundenheitsverhältnis" zwischen Unternehmen an, die zu einer wirtschaftlichen Einheit zusammengefasst sind. Der Ansicht, dem gesellschaftsrechtlichen Konzernbegriff müssen über eine bloße Legaldefinition hinaus in dem Sinne Bedeutung beigemessen werden, dass das Gesetz damit dem Konzern selbst Rechtsfähigkeit zubillige, kann nicht beigepflichtet werden. Ferner mangelt dem Konzern die körperschaftliche Organisation, sodass ihm auch aus diesem Grunde die Rechtsfähigkeit nicht zugebilligt werden könnte.« Einordnung: Der Konzern ist keine Gesellschaft und nicht rechtsfähig; siehe Spannungen (`rechtsfaehigNach115`).
* § 115, OGH **RS0049299** (`ECLI:AT:OGH0002:1988:RS0049299`, 6Ob508/86 (6Ob509/86); 2Ob2336/96k; 8Ob237/97d; 1999-10-21): »Ist die Hausbank Inhaber der gesamten Geschäftsanteile der dadurch wirtschaftlich abhängig handelnden Akzeptantin, kann sie sich vor Abschluß des Wechseldiskontvertrages gegenüber dem Wechselinhaber nicht auf das bestehende Bankgeheimnis berufen, sondern ist verpflichtet, diesen auf die Überschuldung des abhängigen Unternehmens und darauf hinzuweisen, daß die Insolvenz nur durch die eigene Kreditgewährung verhindert wird.« Einordnung: Aufklärungspflicht einer Bank gegenüber dem Wechselinhaber bei einem abhängigen Unternehmen; Bankvertragsrecht, nicht modelliert.
* § 115, OGH **RS0060448** (`ECLI:AT:OGH0002:1980:RS0060448`, 5Ob649/80; 1980-12-16): »Wird das gesetzliche Bezugsrecht für alle Gesellschafter zur Gänze oder nach dem Verhältnis ihrer bisherigen Beteiligung am Stammkapital ausgeschlossen und im Umfange des Ausschlusses des Bezugsrecht einem Dritten gewährt, so kann der Gleichbehandlungsgrundsatz nicht verletzt sein, weil sich der damit verbundene Nachteil (Einbußen an der Mitgliedschaft) auf alle Gesellschafter verhältnismäßig verteilt und der sonst die Ungleichheit bewirkende korrespondierende Nutzen dem Dritten zufließt. Der Gleichbehandlungsgrundsatz kann betroffen sein, wenn der bezugsberechtigte Dritte als mit dem Gesellschafter identisch angesehen werden kann. Maßgeblich wird vor allem eine über die finanzielle Beteiligung des Gesellschafters an den Dritten hinausgehende Bindung sein, wie etwa die Bekleidung einer organschaftlichen Unternehmerfunktion oder das Vorliegen besonderer Umstände, die ihn ohne Innehabung einer rechtlichen Organstellung zum Unternehmergesellschafter stempeln, oder das Bestehen konzernmäßiger Bindungen (§§ 15 AktG, 115 GmbHG). Im Falle einer Identitätsannahme muß wie bei der Bevorzugung einzelner Gesellschafter verlangt werden, daß die Benachteiligung der betroffenen Gesellschafter aus dem recht verstandenen Interesse der Gesellschaft sachlich gerechtfertigt ist und ihnen für den damit verbundenen Vermögensnachteil ein angemessener Ausgleich gewährt wird.« Einordnung: Gleichbehandlung beim Bezugsrecht; konzernmäßige Bindungen (§ 15 AktG, § 115) können den Dritten dem Gesellschafter gleichstellen. Kapitalerhöhung und Gleichbehandlung sind hier nicht modelliert; der Konzernbegriff ist `konzern115`.

## Spannungen

### Der Konzern ist nicht rechtsfähig
**Art:** Ergänzung

**Wortlaut:** § 115 Abs 1 GmbHG: „Sind rechtlich selbständige Unternehmen zu wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefaßt, so bilden sie einen Konzern; die einzelnen Unternehmen sind Konzernunternehmen.“ (`NOR12023113`)

**Rechtsprechung:** OGH RS0049295, Entscheidungen von 1983 bis 2020: »Der Ansicht, dem gesellschaftsrechtlichen Konzernbegriff müssen über eine bloße Legaldefinition hinaus in dem Sinne Bedeutung beigemessen werden, dass das Gesetz damit dem Konzern selbst Rechtsfähigkeit zubillige, kann nicht beigepflichtet werden.«

**Modell:** `rechtsfaehigNach115` rechnet beide Sichten: Der Wortlaut sagt zur Rechtsfähigkeit des Konzerns nichts (‚nicht geregelt‘), nach der Rechtsprechung ist sie ausgeschlossen. `rechtsfaehig115_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Überwachung der Tochtergesellschaften durch den Geschäftsführer der Dachgesellschaft
**Art:** Ergänzung

**Wortlaut:** § 115 Abs 2 GmbHG: „Steht ein rechtlich selbständiges Unternehmen auf Grund von Beteiligungen oder sonst unmittelbar oder mittelbar unter dem beherrschenden Einfluß eines anderen Unternehmens,so gelten das herrschende und das abhängige Unternehmen zusammen als Konzern und einzeln als Konzernunternehmen.“ (`NOR12023113`)

**Rechtsprechung:** OGH RS0059544, Entscheidungen von 1988 bis 2026: »Überwacht der Geschäftsführer einer Dachgesellschaft Tochtergesellschaften schlecht, verletzt er seine Pflicht zur ordnungsgemäßen Geschäftsführung der Dachgesellschaft.«

**Modell:** `ueberwachungNach115` rechnet beide Sichten: Nach dem Wortlaut knüpft § 115 an den Konzern keine Pflicht (‚nicht geregelt‘); nach der Rechtsprechung hat der Geschäftsführer des herrschenden Unternehmens die Konzernunternehmen zu überwachen (`besteht`, wenn der Konzern besteht). `ueberwachung115_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Mittelbarer Einfluss (Abs 2):** ‚unmittelbar oder mittelbar‘ nennt keine Rechenregel. Das Modell nimmt eine Kette, in der jedes Glied das nächste beherrscht, als hinreichend für den mittelbaren Einfluss (`einflussUeberKette115`); fehlt ein Glied, folgt daraus nicht, dass kein Einfluss besteht (`offen`).
* **Zahl der Unternehmen (Abs 1):** ‚Unternehmen … zusammengefaßt‘ setzt wenigstens zwei voraus; weniger sind eine unmögliche Eingabe (`none`, `konzernAbs1_115`).

## Befunde

Das Modul `Konzern115` bildet § 115 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `GmbHG.Aufsichtsrat29` (`konzern115_und_29`):** § 29 Abs 1 Z 3 rechnet die Beherrschung hart über eine unmittelbare Beteiligung von mehr als 50 Prozent (`Aufsichtsrat29.beherrscht29`), daneben die einheitliche Leitung als Wertung. § 115 Abs 2 kennt keine Schwelle: Bei genau 50 Prozent und beherrschendem Einfluss aus anderen Gründen (oder mittelbar) ist nach § 115 ein Konzern gegeben, nach § 29 die Gesellschaft nicht erfasst.
* **§ 15 AktG:** Der Text ist gleich (bis auf das fehlende Leerzeichen nach ‚Unternehmens,‘ in § 115 Abs 2); RS0060448 zitiert beide zusammen. Kein eigener Satz (das AktG ist hier nicht modelliert).
* **Konzern (`konzern115_beispiele`, `kette115_beispiele`):** Einheitliche Leitung zu wirtschaftlichen Zwecken oder beherrschender Einfluss genügen je für sich (Kleene-‚oder‘); fehlt die rechtliche Selbständigkeit, ‚nicht geregelt‘. Eine Kette beherrschender Einflüsse ergibt mittelbaren Einfluss.

**Annahmen:**

* Kodierung: Konzern (Abs 1) oder Fiktion des Konzerns (Abs 2) = `besteht`, sonst ‚nicht geregelt‘ (§ 115 ist eine Begriffsbestimmung; dass kein Konzern vorliegt, sagt sie nicht).
* Wirtschaftliche Zwecke, einheitliche Leitung und beherrschender Einfluss sind Wertungen; die rechtliche Selbständigkeit aller Unternehmen ist Eingabe.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf): 24 Mutanten, 19 gültig, 17 getötet, 2 überlebt, 5 ungültig.

Gleichwertig und deshalb überlebend:
* `konzern115` mit vertauschten Argumenten des Kleene-‚oder‘ (kommutativ).
* `ueberwachung115` mit verneinter Eingabe ‚Geschäftsführer des herrschenden Unternehmens‘ in der Sicht des Wortlauts, die sie nicht liest.

Handmutant für `rechtsfaehigNach115` (ohne gültigen Werkzeug-Mutanten; Kopie unter `~/scratch/gmbhg/tmp-Konzern115/`): ‚nicht geregelt‘ statt `ausgeschlossen` nach der Rechtsprechung, getötet (`rechtsfaehig115_wortlaut_und_rechtsprechung`).

## Nicht modelliert

Nicht abgebildet sind die Haftung im Konzern und das Lauterkeitsrecht (RS0049307, RS0049325), die Aufklärungspflicht der Bank (RS0049299) und die Gleichbehandlung beim Bezugsrecht (RS0060448).

Alle Stellen des § 115 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 115 GmbHG, OGH RS0049295, RS0059544 | `rechtsfaehig115_wortlaut_und_rechtsprechung`, `ueberwachung115_wortlaut_und_rechtsprechung`, `konzern115_und_29`

namespace AustrianLawLean.GmbHG.Konzern115

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht115 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 115 Abs 1:** Bilden die Unternehmen einen Konzern (und ist jedes von ihnen Konzernunternehmen)? Rechtlich selbständige Unternehmen, ‚zu wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefaßt‘ (Kleene-‚und‘ der beiden Wertungen, `folgeWenn`). Nicht alle rechtlich selbständig: ‚nicht geregelt‘. Weniger als zwei Unternehmen: `none`.
    * @key p115/abs1 -/
def konzernAbs1_115 (unternehmen : Nat) (rechtlichSelbstaendig : Bool) (wirtschaftlicheZwecke einheitlicheLeitung : Wertung) :
    Option Ausgang :=
  if unternehmen < 2 then none
  else some (if rechtlichSelbstaendig then folgeWenn (Wertung.und wirtschaftlicheZwecke einheitlicheLeitung) else .nichtGeregelt)

/-- **§ 115 Abs 2:** Gelten das herrschende und das abhängige Unternehmen als Konzern und als Konzernunternehmen? Wenn das rechtlich selbständige Unternehmen ‚auf Grund von Beteiligungen oder sonst unmittelbar oder mittelbar‘ unter dem beherrschenden Einfluss des anderen steht (Wertung; jeder Grund und jeder Weg genügt). Nicht rechtlich selbständig: ‚nicht geregelt‘.
    * @key p115/abs2 -/
def konzernAbs2_115 (rechtlichSelbstaendig : Bool) (beherrschenderEinfluss : Wertung) : Ausgang :=
  if rechtlichSelbstaendig then folgeWenn beherrschenderEinfluss else .nichtGeregelt

/-- **§ 115 Abs 2 (mittelbar):** Beherrschender Einfluss über eine Kette: jedes Glied beherrscht das nächste (je eine Wertung). Beherrscht jedes Glied, `ja`; sonst `offen` (der Einfluss kann auch anders bestehen). Keine Glieder: `none`.
    * @key p115/abs2 -/
def einflussUeberKette115 (glieder : List Wertung) : Option Wertung :=
  if glieder = [] then none
  else some (if glieder.all (· = .ja) then .ja else .offen)

/-- **§ 115 Abs 1 und 2:** Konzern nach Abs 1 oder Abs 2 (Kleene-‚oder‘) für zwei rechtlich selbständige Unternehmen; sonst ‚nicht geregelt‘.
    * @key p115/abs1
    * @key p115/abs2 -/
def konzern115 (rechtlichSelbstaendig : Bool) (wirtschaftlicheZwecke einheitlicheLeitung beherrschenderEinfluss : Wertung) : Ausgang :=
  if rechtlichSelbstaendig then folgeWenn (Wertung.oder (Wertung.und wirtschaftlicheZwecke einheitlicheLeitung) beherrschenderEinfluss)
  else .nichtGeregelt

/-- **§ 115 Abs 1 (Rechtsfähigkeit des Konzerns, eine Sicht):** Der Wortlaut sagt dazu nichts (‚nicht geregelt‘); nach der Rechtsprechung ist der Konzern keine Gesellschaft und nicht rechtsfähig (OGH RS0049295, `ausgeschlossen`). Siehe Spannungen.
    * @key p115/abs1 -/
def rechtsfaehigNach115 : Sicht115 → Ausgang
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => .ausgeschlossen

/-- **§ 115 Abs 2 (Überwachung, eine Sicht):** Hat der Geschäftsführer des herrschenden Unternehmens (der Dachgesellschaft) die Konzernunternehmen zu überwachen? Nach dem Wortlaut ‚nicht geregelt‘. Nach der Rechtsprechung (OGH RS0059544) Pflicht, wenn der Konzern besteht (`konzern115`); ein offener Konzern bleibt `offen`. Siehe Spannungen.
    * @key p115/abs2 -/
def ueberwachungNach115 (s : Sicht115) (konzern : Ausgang) (geschaeftsfuehrerDesHerrschenden : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    if !geschaeftsfuehrerDesHerrschenden then .nichtGeregelt
    else match konzern with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .nichtGeregelt

/-- **§ 115 Abs 2 (Überwachung, beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p115/abs2 -/
def ueberwachung115 (konzern : Ausgang) (geschaeftsfuehrerDesHerrschenden : Bool) : Ausgang :=
  Vertragsaenderung49.beide49 (ueberwachungNach115 .wortlaut konzern geschaeftsfuehrerDesHerrschenden)
    (ueberwachungNach115 .rechtsprechung konzern geschaeftsfuehrerDesHerrschenden)

/-! ## Sätze -/

/-- **§ 115 Abs 1 und 2:** Einheitliche Leitung zu wirtschaftlichen Zwecken: Konzern; beherrschender Einfluss allein: Konzern; keines: ‚nicht geregelt‘; offen: `offen`; nicht selbständig: ‚nicht geregelt‘; ein einziges Unternehmen `none`. -/
theorem konzern115_beispiele :
    konzernAbs1_115 2 true .ja .ja = some .besteht ∧ konzernAbs1_115 2 true .ja .nein = some .nichtGeregelt ∧
    konzernAbs1_115 3 true .offen .ja = some .offen ∧ konzernAbs1_115 2 false .ja .ja = some .nichtGeregelt ∧
    konzernAbs1_115 1 true .ja .ja = none ∧
    konzernAbs2_115 true .ja = .besteht ∧ konzernAbs2_115 true .nein = .nichtGeregelt ∧ konzernAbs2_115 false .ja = .nichtGeregelt ∧
    konzern115 true .ja .ja .nein = .besteht ∧ konzern115 true .nein .nein .ja = .besteht ∧
    konzern115 true .ja .nein .nein = .nichtGeregelt ∧ konzern115 true .ja .offen .nein = .offen ∧
    konzern115 false .ja .ja .ja = .nichtGeregelt := by decide

/-- **§ 115 Abs 1 und 2 (für alle Wertungen):** Der Konzern rechnet als Kleene-‚oder‘ aus Abs 1 (zwei Unternehmen) und Abs 2. -/
theorem konzern115_aus_abs1_abs2 (b : Bool) (z l e : Wertung) :
    konzern115 b z l e = (if (konzernAbs1_115 2 b z l = some .besteht) ∨ konzernAbs2_115 b e = .besteht then .besteht
      else if (konzernAbs1_115 2 b z l = some .offen) ∨ konzernAbs2_115 b e = .offen then .offen else .nichtGeregelt) := by
  cases b <;> cases z <;> cases l <;> cases e <;> decide

/-- **§ 115 Abs 2 (mittelbar):** Mutter beherrscht Tochter, Tochter beherrscht Enkelin: mittelbarer Einfluss; ein offenes oder verneintes Glied: `offen`; keine Glieder `none`. -/
theorem kette115_beispiele :
    einflussUeberKette115 [.ja, .ja] = some .ja ∧ einflussUeberKette115 [.ja, .offen] = some .offen ∧
    einflussUeberKette115 [.ja, .nein] = some .offen ∧ einflussUeberKette115 [] = none ∧
    (einflussUeberKette115 [.ja, .ja]).map (konzernAbs2_115 true) = some .besteht := by decide

/-- **Spannung (RS0049295):** Nach dem Wortlaut ist die Rechtsfähigkeit des Konzerns ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen. -/
theorem rechtsfaehig115_wortlaut_und_rechtsprechung :
    rechtsfaehigNach115 .wortlaut = .nichtGeregelt ∧ rechtsfaehigNach115 .rechtsprechung = .ausgeschlossen := by decide

/-- **Spannung (RS0059544):** Konzern nach Abs 2: Nach dem Wortlaut keine Überwachungspflicht (‚nicht geregelt‘), nach der Rechtsprechung Pflicht des Geschäftsführers des herrschenden Unternehmens, zusammen `offen`; ohne Konzern oder für andere Personen in beiden ‚nicht geregelt‘; offener Konzern `offen`. -/
theorem ueberwachung115_wortlaut_und_rechtsprechung :
    ueberwachungNach115 .wortlaut (konzernAbs2_115 true .ja) true = .nichtGeregelt ∧
    ueberwachungNach115 .rechtsprechung (konzernAbs2_115 true .ja) true = .besteht ∧
    ueberwachung115 (konzernAbs2_115 true .ja) true = .offen ∧
    ueberwachung115 (konzernAbs2_115 true .nein) true = .nichtGeregelt ∧
    ueberwachung115 (konzernAbs2_115 true .ja) false = .nichtGeregelt ∧
    ueberwachungNach115 .rechtsprechung (konzernAbs2_115 true .offen) true = .offen := by decide

/-- **Abgleich mit `GmbHG.Aufsichtsrat29` (§ 115 Abs 2 und § 29 Abs 1 Z 3):** Eine Gesellschaft mit genau 50 Prozent an einer Aktiengesellschaft, ohne einheitliche Leitung, aber mit beherrschendem Einfluss aus anderen Gründen: nach § 115 Abs 2 Konzern, nach § 29 nicht erfasst. Mit 50 Prozent und einem Cent erfasst § 29 sie; § 115 hängt nur an der Wertung. -/
theorem konzern115_und_29 :
    konzernAbs2_115 true .ja = .besteht ∧
    Aufsichtsrat29.erfasst29 ⟨.aktiengesellschaft, .nein, 500000, 1000000, []⟩ = some .nein ∧
    Aufsichtsrat29.erfasst29 ⟨.aktiengesellschaft, .nein, 500001, 1000000, []⟩ = some .ja ∧
    konzernAbs2_115 true .nein = .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.Konzern115
