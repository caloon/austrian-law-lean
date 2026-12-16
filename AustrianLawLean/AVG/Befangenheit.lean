import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Befangenheit von Verwaltungsorganen (§ 7 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 7 (`NOR40205601`).

Zitate:
* **§ 7 AVG:**
  * § 7 Abs 1 Satz 1: „Verwaltungsorgane haben sich der Ausübung ihres Amtes zu enthalten und ihre Vertretung zu veranlassen:“
  * § 7 Abs 1 Z 1: „in Sachen, an denen sie selbst, einer ihrer Angehörigen (§ 36a) oder eine von ihnen vertretene schutzberechtigte Person beteiligt sind;“
  * § 7 Abs 1 Z 2: „in Sachen, in denen sie als Bevollmächtigte einer Partei bestellt waren oder noch bestellt sind;“
  * § 7 Abs 1 Z 3: „wenn sonstige wichtige Gründe vorliegen, die geeignet sind, ihre volle Unbefangenheit in Zweifel zu ziehen;“
  * § 7 Abs 1 Z 4: „im Berufungsverfahren, wenn sie an der Erlassung des angefochtenen Bescheides oder der Berufungsvorentscheidung (§ 64a) mitgewirkt haben.“
  * § 7 Abs 2: „Bei Gefahr im Verzug hat, wenn die Vertretung durch ein anderes Verwaltungsorgan nicht sogleich bewirkt werden kann, auch das befangene Organ die unaufschiebbaren Amtshandlungen selbst vorzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 7 (4 Treffer). VwGH: `ris.py judikatur "AVG §7" --gericht Vwgh --text` (die ersten zehn gelesen; die Gesamtzahl der Treffer
habe ich nicht festgehalten). VfGH: nicht abgefragt.
* **VwGH Ra 2026/08/0089** (13. November 2026, ECLI:AT:VWGH:2026:RA2026080089.L01, Stammrechtssatz): »Das Wesen der Befangenheit liegt darin, dass die unparteiische Entscheidung durch unsachliche psychologische Motive gehemmt wird.« Das ist die Auslegung von Z 3 (wichtige Gründe, die die volle Unbefangenheit in Zweifel ziehen); im Modell die Wertung `wichtigeGruende`, die der Aufrufer entscheidet.
* **VwGH Ra 2024/07/0034** (28. Mai 2026, ECLI:AT:VWGH:2026:RA2024070034.L04, Stammrechtssatz): »Für eine Befangenheit reicht es aus, wenn der Anschein einer Voreingenommenheit entstehen kann.« Auch das gehört zur Wertung der Z 3; das Modell entscheidet sie nicht.
* **VwGH Ra 2026/09/0096** (19. Oktober 2026, ECLI:AT:VWGH:2026:RA2026090096.L02, Stammrechtssatz): »Jeder Vorwurf einer Befangenheit hat konkrete Umstände aufzuzeigen, welche die Objektivität des Entscheidungsträgers (hier: des Amtssachverständigen) in Frage stellen oder zumindest den Anschein erwecken können, dass eine parteiische Entscheidung möglich ist.« Die Beweislast für die Umstände ist im Modell nicht abgebildet; ohne Angabe bleibt die Wertung `offen`.
* **VwGH Ra 2025/12/0105** (22. Juli 2026, ECLI:AT:VWGH:2026:RA2025120105.L01, Stammrechtssatz): »Der Umstand, dass eine Entscheidung eines Verwaltungsorgans im Rechtsmittelweg oder auch von einem Gerichtshof des öffentlichen Rechts aufgehoben wird, stellt für sich allein (nämlich ohne Hinzutreten weiterer Gründe) keinen Grund dar, dieses Organ als befangen anzusehen« Das ist eine Schranke der Z 3: Die Aufhebung allein ist kein wichtiger Grund (nicht eigens modelliert; der Aufrufer wertet).
* **VwGH Ra 2026/01/0124** (5. November 2026, ECLI:AT:VWGH:2026:RA2026010124.L11, Stammrechtssatz): »Die Befangenheit von Mitgliedern der VwG ist nach § 7 AVG zu beurteilen, der infolge § 17 VwGVG 2014 im verwaltungsgerichtlichen Verfahren sinngemäß anzuwenden ist.« Das Modell bildet nur § 7 selbst ab; die sinngemäße Anwendung auf Verwaltungsgerichte (und die Anzeige an den Präsidenten nach § 6 VwGVG) ist nicht modelliert.
* § 7, OGH **RS0049511** (`ECLI:AT:OGH0002:1985:RS0049511`, 13Os119/84; 15Os3/90; 15Os142/90; 11Os76/93; 13Os75/02; 2003-01-29): »Verwaltungsorgane haben sich in Sachen, an denen sie selbst oder nahe Angehörige beteiligt sind, der Ausübung ihres Amtes zu enthalten und ihre Vertretung zu veranlassen (§ 7 AVG). Hat der Beamte dies nicht getan, so kann er sich nicht auf entschuldigenden Notstand wegen seines Interessenkonflikts berufen.« Einordnung: Anwendung der Z 1 im Strafrecht (Befugnismissbrauch); sagt zu den Voraussetzungen nichts über den Wortlaut Hinausgehendes. Nicht modelliert.
* § 7, OGH **RS0128504** (`ECLI:AT:OGH0002:2013:RS0128504`, 17Os22/12g; 17Os15/14f; 2014-05-12): »§ 7 AVG regelt Fälle der Befangenheit von Verwaltungsorganen und deren Konsequenzen mit Bezug auf Verwaltungsverfahren und (iVm § 24 VStG) Verwaltungsstrafverfahren. Indem die in § 5 Z 2 Steiermärkisches Landessicherheitsgesetz (StLSG) beschriebenen Mitwirkungsbefugnisse von Organen der Bundespolizei die Einleitung von Verwaltungsstrafverfahren vorbereiten (und deren Durchführung sichern), dieser also logisch vorangehen, stellt ein auf diese Befugnisse gestütztes Verwaltungshandeln keine Amtsausübung im Sinn des § 7 AVG dar. Solche ‑ nicht im Rahmen des Verwaltungs‑(straf‑)verfahrens gesetzte ‑ Tätigkeiten erfasst die Auffangvorschrift des § 47 BDG. Auch diese sieht (ähnlich wie § 7 AVG) vor, dass ein Beamter ‑ außer bei (hier nicht gegebener) Gefahr im Verzug ‑ sich der Ausübung seines Amtes zu enthalten und seine Vertretung zu veranlassen hat, wenn wichtige Gründe seine volle Unbefangenheit zweifelhaft erscheinen lassen. Die Vornahme eines Amtsgeschäfts trotz Vorliegens solcher Umstände, kann einen Befugnismissbrauch im Sinn des § 302 Abs 1 StGB darstellen. Der Tatbestand setzt aber den Vorsatz des Täters voraus, gerade durch seinen (wissentlichen) Befugnismissbrauch einen anderen an seinen Rechten zu schädigen.« Einordnung: § 7 betrifft nur Amtsausübung im Verwaltungs(straf)verfahren; Tätigkeiten davor fallen unter § 47 BDG. Das Modell fragt nicht, ob eine Amtsausübung im Sinn des § 7 vorliegt (Voraussetzung des Aufrufers).
Gelesen und gestrichen: RS0130021 (Strafrecht, Schädigungsvorsatz) und RS0049513 (Satzfragment ohne erkennbaren Bezug zum Wortlaut).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Eine Wortlautfrage ohne Rechtsprechungsbeleg:

**Wortlautfragen, die das Modell offen lässt:**
* Z 4 nennt das „Berufungsverfahren“ und die „Berufungsvorentscheidung (§ 64a)“; ob die Z 4 im Beschwerdeverfahren vor dem Verwaltungsgericht anzuwenden ist, regelt § 6 VwGVG (nicht modelliert; VwGH Ra 2026/01/0124 L11 nennt nur § 7 Abs 1 insgesamt).

## Befunde

* **Jede Ziffer genügt für sich (`z1_genuegt`, `z2_genuegt`, `z4_genuegt`):** Z 1, Z 2 und Z 4 sind Tatsachenfragen; trifft eine zu, ist das Organ befangen, gleichgültig, wie die Wertung der Z 3 ausgeht (feststehend schlägt offen, `befangen_feststehend_schlaegt_offen`).
* **Ohne Ziffer entscheidet die Wertung (`keine_ziffer_wertung_entscheidet`):** Trifft keine der Ziffern 1, 2 und 4 zu, ist das Organ so befangen, wie die Wertung der Z 3 es sagt; bleibt sie offen, bleibt auch das Ergebnis offen. Das Modell nimmt „nicht befangen“ nie aus dem Schweigen der Ziffern an.
* **Z 4 braucht beide Merkmale (`z4_braucht_beides`):** Mitwirkung am angefochtenen Bescheid ohne Berufungsverfahren (oder umgekehrt) begründet die Befangenheit nicht.
* **Gefahr im Verzug (`gefahr_unaufschiebbar_selbst`, `ohne_gefahr_enthalten`):** Das befangene Organ nimmt nur dann selbst vor, wenn die Vertretung nicht sogleich möglich ist und die Handlung unaufschiebbar ist; ist die Gefahr offen, ist das Ergebnis offen (`amtsausuebung_monoton`).

**Annahmen:** Ob jemand Angehöriger (§ 36a) oder Bevollmächtigter ist, ob ein Berufungsverfahren vorliegt und ob die Vertretung sogleich möglich ist, sind Tatsachen ohne Voreinstellung. Wichtige Gründe (Z 3), Gefahr im Verzug und die Unaufschiebbarkeit sind Wertungen, die der Aufrufer entscheidet; die Voreinstellung wäre `offen`, das Modell verlangt sie ausdrücklich.

## Nicht modelliert

* Die Anzeige der Befangenheit, die Entscheidung über Ablehnungsanträge der Parteien (das AVG enthält dafür nichts außer § 7; die Entscheidung der Dienstbehörde) und die Folgen eines Verstoßes (Rechtswidrigkeit des Bescheids).
* Der Begriff des Angehörigen (§ 36a, anderes Paket): Die Tatsache `angehoerigerBeteiligt` setzt der Aufrufer.
* Befangenheit von Mitgliedern von Kollegialorganen und von Sachverständigen (§ 53 AVG, anderes Paket) sowie der Verwaltungsgerichte (§ 6 VwGVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 AVG (Befangenheit von Verwaltungsorganen, Gefahr im Verzug) | `z1_genuegt`, `z4_braucht_beides`, `befangen_feststehend_schlaegt_offen`, `gefahr_unaufschiebbar_selbst`

namespace AustrianLawLean.AVG.Befangenheit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Die Tatsachen und Wertungen für die Befangenheit nach § 7 Abs 1. Keine Voreinstellung: Alle Felder sind vom Aufrufer zu setzen. -/
structure Lage where
  /-- Z 1: Die Sache betrifft das Organ selbst. -/
  selbstBeteiligt : Bool
  /-- Z 1: Ein Angehöriger (§ 36a) ist beteiligt. -/
  angehoerigerBeteiligt : Bool
  /-- Z 1: Eine vom Organ vertretene schutzberechtigte Person ist beteiligt. -/
  vertretenePersonBeteiligt : Bool
  /-- Z 2: Das Organ war oder ist Bevollmächtigter einer Partei in dieser Sache. -/
  alsBevollmaechtigterBestellt : Bool
  /-- Z 3: Sonstige wichtige Gründe, die die volle Unbefangenheit in Zweifel ziehen (unbestimmter Rechtsbegriff). -/
  wichtigeGruende : Wertung
  /-- Z 4: Es handelt sich um ein Berufungsverfahren. -/
  imBerufungsverfahren : Bool
  /-- Z 4: Das Organ hat an der Erlassung des angefochtenen Bescheids oder der Berufungsvorentscheidung (§ 64a) mitgewirkt. -/
  mitgewirkt : Bool

/-- § 7 Abs 1 Z 1: Sachen, an denen das Organ selbst, ein Angehöriger oder eine vertretene schutzberechtigte Person beteiligt ist.
    @key p7/abs1/z1 -/
def z1 (l : Lage) : Bool := l.selbstBeteiligt || l.angehoerigerBeteiligt || l.vertretenePersonBeteiligt

/-- § 7 Abs 1 Z 2: Sachen, in denen das Organ als Bevollmächtigter einer Partei bestellt war oder noch bestellt ist.
    @key p7/abs1/z2 -/
def z2 (l : Lage) : Bool := l.alsBevollmaechtigterBestellt

/-- § 7 Abs 1 Z 4: im Berufungsverfahren, wenn das Organ an der Erlassung des angefochtenen Bescheids oder der Berufungsvorentscheidung mitgewirkt hat.
    @key p7/abs1/z4 -/
def z4 (l : Lage) : Bool := l.imBerufungsverfahren && l.mitgewirkt

/-- § 7 Abs 1 Z 3: wichtige Gründe, die die volle Unbefangenheit in Zweifel ziehen; die Wertung des Aufrufers.
    @key p7/abs1/z3 -/
def z3 (l : Lage) : Wertung := l.wichtigeGruende

/-- § 7 Abs 1 Z 1, 2 und 4 zusammen (ohne die Wertung der Z 3): Eine der Tatsachenziffern trifft zu. Dafür gedacht, dass andere Vorschriften, die auf die Befangenheitsgründe verweisen, hierauf zurückgreifen können.
    @key p7/abs1/satz1 -/
def ausgeschlossen (l : Lage) : Bool := z1 l || z2 l || z4 l

/-- § 7 Abs 1: Das Organ ist befangen, wenn eine der Ziffern 1, 2 oder 4 zutrifft (Tatsachen) oder die Wertung der Z 3 es sagt. Eine feststehende Ziffer schlägt die offene Wertung.
    @key p7/abs1/satz1 -/
def befangen (l : Lage) : Wertung :=
  Wertung.oder (Wertung.ofBool (ausgeschlossen l)) (z3 l)

/-- Hilfssatz: Trifft eine Tatsachenziffer zu, ist das Ergebnis `ja`. -/
theorem befangen_ja_von_ziffer (l : Lage) (h : ausgeschlossen l = true) : befangen l = .ja := by
  unfold befangen
  rw [h]
  rfl

/-- **Satz (Z 1):** Beteiligung des Organs selbst macht es befangen, gleich wie die Wertung der Z 3 ausgeht. -/
theorem z1_genuegt (l : Lage) (h : l.selbstBeteiligt = true) : befangen l = .ja := by
  apply befangen_ja_von_ziffer
  simp [ausgeschlossen, z1, h]

/-- **Satz (Z 1, Angehöriger und vertretene Person):** Auch die Beteiligung eines Angehörigen oder einer vertretenen schutzberechtigten Person macht befangen, je für sich. -/
theorem z1_angehoeriger_vertretener_genuegt (l : Lage) (h : l.angehoerigerBeteiligt = true ∨ l.vertretenePersonBeteiligt = true) :
    befangen l = .ja := by
  apply befangen_ja_von_ziffer
  rcases h with h | h <;> simp [ausgeschlossen, z1, h]

/-- **Satz (Z 2):** Wer Bevollmächtigter der Partei war oder ist, ist befangen. -/
theorem z2_genuegt (l : Lage) (h : l.alsBevollmaechtigterBestellt = true) : befangen l = .ja := by
  apply befangen_ja_von_ziffer
  simp [ausgeschlossen, z2, h]

/-- **Satz (Z 4):** Wer im Berufungsverfahren an der Erlassung des angefochtenen Bescheids mitgewirkt hat, ist befangen. -/
theorem z4_genuegt (l : Lage) (h1 : l.imBerufungsverfahren = true) (h2 : l.mitgewirkt = true) : befangen l = .ja := by
  apply befangen_ja_von_ziffer
  simp [ausgeschlossen, z4, h1, h2]

/-- **Satz (Z 4 braucht beide Merkmale):** Ohne Berufungsverfahren oder ohne Mitwirkung trifft die Z 4 nicht zu. -/
theorem z4_braucht_beides (l : Lage) (h : l.imBerufungsverfahren = false ∨ l.mitgewirkt = false) : z4 l = false := by
  rcases h with h | h <;> simp [z4, h]

/-- **Satz (feststehend schlägt offen):** Steht eine Ziffer fest, ändert die Wertung der Z 3 nichts. -/
theorem befangen_feststehend_schlaegt_offen (l : Lage) (w w' : Wertung) (h : ausgeschlossen l = true) :
    befangen { l with wichtigeGruende := w } = befangen { l with wichtigeGruende := w' } := by
  rw [befangen_ja_von_ziffer { l with wichtigeGruende := w } h, befangen_ja_von_ziffer { l with wichtigeGruende := w' } h]

/-- **Satz (ohne Ziffer entscheidet die Wertung):** Trifft keine der Ziffern 1, 2, 4 zu, ist das Ergebnis die Wertung der Z 3 (auch `offen`). -/
theorem keine_ziffer_wertung_entscheidet (l : Lage) (h : ausgeschlossen l = false) : befangen l = l.wichtigeGruende := by
  unfold befangen
  rw [h]
  cases hw : z3 l <;> simp_all [z3, Wertung.oder, Wertung.ofBool]

/-- **Satz (Monotonie):** Wer die Wertung der Z 3 entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem befangen_monoton (l : Lage) : Monoton (fun w => befangen { l with wichtigeGruende := w }) := by
  intro a b h
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) h

/-- Was das Organ zu tun hat. -/
inductive Pflicht where
  /-- Das Organ ist nicht befangen und übt sein Amt aus. -/
  | amtAusueben
  /-- § 7 Abs 1: Das Organ enthält sich der Ausübung des Amtes und veranlasst seine Vertretung. -/
  | enthaltenVertretungVeranlassen
  /-- § 7 Abs 2: Das befangene Organ nimmt die unaufschiebbaren Amtshandlungen selbst vor. -/
  | unaufschiebbaresSelbst
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2: Das Organ übt sein Amt aus, wenn es nicht befangen ist; ist es befangen, enthält es sich und veranlasst seine Vertretung, es sei denn, bei Gefahr im Verzug kann die
    Vertretung nicht sogleich bewirkt werden und die Handlung ist unaufschiebbar: Dann nimmt es sie selbst vor. `gefahr` ist die Wertung „Gefahr im Verzug“.
    @key p7/abs2 -/
def amtsausuebung (bef gefahr : Wertung) (vertretungSogleich unaufschiebbar : Bool) : Pflicht :=
  let notfall : Wertung := Wertung.und gefahr (Wertung.ofBool (!vertretungSogleich && unaufschiebbar))
  match bef with
  | .nein => .amtAusueben
  | .offen => .offen
  | .ja =>
    match notfall with
    | .ja => .unaufschiebbaresSelbst
    | .nein => .enthaltenVertretungVeranlassen
    | .offen => .offen

instance : Verfeinerbar Pflicht := Verfeinerbar.flach Pflicht.offen

/-- **Satz (§ 7 Abs 2):** Ist die Gefahr gegeben, die Vertretung nicht sogleich möglich und die Handlung unaufschiebbar, nimmt das befangene Organ sie selbst vor. -/
theorem gefahr_unaufschiebbar_selbst : amtsausuebung .ja .ja false true = .unaufschiebbaresSelbst := by
  decide

/-- **Satz (§ 7 Abs 1):** Ohne Gefahr im Verzug enthält sich das befangene Organ; dasselbe, wenn die Vertretung sogleich möglich ist oder die Handlung nicht unaufschiebbar ist. -/
theorem ohne_gefahr_enthalten :
    amtsausuebung .ja .nein false true = .enthaltenVertretungVeranlassen ∧
    amtsausuebung .ja .ja true true = .enthaltenVertretungVeranlassen ∧
    amtsausuebung .ja .ja false false = .enthaltenVertretungVeranlassen := by
  decide

/-- **Satz (nicht befangen):** Wer nicht befangen ist, übt das Amt aus; offene Befangenheit bleibt offen. -/
theorem nicht_befangen_amt (g : Wertung) (v u : Bool) :
    amtsausuebung .nein g v u = .amtAusueben ∧ amtsausuebung .offen g v u = .offen := by
  exact ⟨rfl, rfl⟩

/-- **Satz (Monotonie):** Wer die Befangenheit oder die Gefahr entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem amtsausuebung_monoton (v u : Bool) : Monoton (fun p : Wertung × Wertung => amtsausuebung p.1 p.2 v u) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ h
  obtain ⟨ha, hb⟩ := h
  show amtsausuebung a b v u = .offen ∨ amtsausuebung a b v u = amtsausuebung a' b' v u
  have ha' : a = .offen ∨ a = a' := ha
  have hb' : b = .offen ∨ b = b' := hb
  clear ha hb
  cases a <;> cases a' <;> cases b <;> cases b' <;> cases v <;> cases u <;>
    simp_all [amtsausuebung, Wertung.und, Wertung.ofBool]

/-- **Beispiel (Nicht-Leerheit):** Das Organ ist selbst Beteiligter und ein Berufungsverfahren liegt nicht vor: befangen nach Z 1. -/
def beispielSelbstBeteiligt : Lage :=
  { selbstBeteiligt := true, angehoerigerBeteiligt := false, vertretenePersonBeteiligt := false, alsBevollmaechtigterBestellt := false,
    wichtigeGruende := .offen, imBerufungsverfahren := false, mitgewirkt := false }

/-- **Beispiel:** Jede der Ziffern 1, 2, 3 und 4 allein erreicht das Ergebnis `ja`; ohne jede Ziffer und mit offener Wertung bleibt es `offen`, mit verneinter `nein`. -/
theorem befangen_beispiele :
    befangen beispielSelbstBeteiligt = .ja ∧
    befangen { beispielSelbstBeteiligt with selbstBeteiligt := false, alsBevollmaechtigterBestellt := true } = .ja ∧
    befangen { beispielSelbstBeteiligt with selbstBeteiligt := false, wichtigeGruende := .ja } = .ja ∧
    befangen { beispielSelbstBeteiligt with selbstBeteiligt := false, imBerufungsverfahren := true, mitgewirkt := true } = .ja ∧
    befangen { beispielSelbstBeteiligt with selbstBeteiligt := false } = .offen ∧
    befangen { beispielSelbstBeteiligt with selbstBeteiligt := false, wichtigeGruende := .nein } = .nein := by
  decide

end AustrianLawLean.AVG.Befangenheit

