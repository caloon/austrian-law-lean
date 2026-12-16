import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Anwendungsbereich und zuständige Stelle

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
13. Dezember 2026, CC BY 4.0. § 1 gilt in dieser Form seit 14. August 2015 (`NOR40173782`), § 4 seit 14. August 2015
(`NOR40173785`; die Fassung des § 8 von 2018 betrifft dieses Modul nicht).

**§ 1 AStG** (`NOR40173782`): Abs 1: „Dieses Bundesgesetz regelt das von den Stellen zur alternativen Streitbeilegung gemäß § 4
Abs. 1 durchzuführende Verfahren zur alternativen Beilegung von Streitigkeiten über Verpflichtungen aus einem entgeltlichen
Vertrag zwischen einem in Österreich niedergelassenen Unternehmer und einem in Österreich oder in einem sonstigen
Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum wohnhaften Verbraucher (§ 1 des Konsumentenschutzgesetzes,
BGBl. Nr. 140/1979).“ Abs 2: „Dieses Bundesgesetz gilt nicht für 1. Streitigkeiten über Gesundheitsdienstleistungen, die von
Angehörigen der Gesundheitsberufe gegenüber Patienten erbracht werden, um deren Gesundheitszustand zu beurteilen, zu erhalten
oder wiederherzustellen, einschließlich der Verschreibung, Abgabe und Bereitstellung von Arzneimitteln und Medizinprodukten,
2. Streitigkeiten mit öffentlichen Anbietern von Weiter- oder Hochschulbildung, 3. nichtwirtschaftliche Dienstleistungen von
allgemeinem Interesse und 4. Kaufverträge über unbewegliche Sachen.“

**§ 4 AStG** (`NOR40173785`): Abs 1: „AS-Stellen im Sinne dieses Bundesgesetzes sind im Rahmen ihrer Zuständigkeit 1. die
Schlichtungsstelle der Energie-Control Austria, 2. die Telekom-Schlichtungsstelle der Rundfunk und Telekom Regulierungs-GmbH,
3. die Post-Schlichtungsstelle der Rundfunk und Telekom Regulierungs-GmbH, 4. die Agentur für Passagier- und Fahrgastrechte,
5. die Gemeinsame Schlichtungsstelle der Österreichischen Kreditwirtschaft, 6. der Internet Ombudsmann, 7. die Ombudsstelle
Fertighaus und 8. die Schlichtung für Verbrauchergeschäfte.“ Abs 2: „Für die Behandlung von Beschwerden, die nicht in die
Zuständigkeit einer der in Abs. 1 Z 1 bis 7 genannten AS-Stellen fallen, ist die Schlichtung für Verbrauchergeschäfte gemäß
Abs. 1 Z 8 als Auffangschlichtungsstelle zusätzlich zuständig.“

## Was das Modul rechnet (Lesarten)

* **Alle Merkmale des Abs 1 sind Voraussetzungen (Lesart, Wortlaut „regelt … Streitigkeiten über Verpflichtungen aus einem
  entgeltlichen Vertrag zwischen …“):** Fehlt eines (Verbraucher, niedergelassener Unternehmer, Wohnsitz in Österreich oder
  im EWR, Entgeltlichkeit), ist das Gesetz nicht anwendbar (`Ergebnis.voraussetzungFehlt`); das heißt nicht, dass es keine
  Streitbeilegung gäbe, sondern nur, dass dieses Gesetz sie nicht regelt. Ob jemand „Verbraucher“ ist, regelt § 1 KSchG
  (`KSchG/Geltungsbereich.lean`).
* **Verbraucher und Ausnahmen sind Wertungen (Issue #992):** „Verbraucher“, „Gesundheitsdienstleistungen“, „öffentlichen Anbietern
  von Weiter- oder Hochschulbildung“, „nichtwirtschaftliche Dienstleistungen von allgemeinem Interesse“ und „Kaufverträge über unbewegliche Sachen“
  haben in Grenzfällen Spielraum (gemischte Verträge, Gründungsgeschäfte, private Bildungsträger mit öffentlichem Auftrag). Alle
  fünf haben deshalb den Typ `Wertung` mit der Voreinstellung `offen`; Niederlassung, Wohnsitz und Entgeltlichkeit bleiben Tatsachen.
  Zum Verbraucher sagen die Materialien (ErläutRV 697 BlgNR XXV. GP, zu § 1, Punkt 7): ‚Die Begriffe des Unternehmers und des
  Verbrauchers knüpfen an die Definition des § 1 KSchG an.‘
* **Feststehend schlägt offen:** Fehlt eine Voraussetzung oder greift eine Ausnahme, gilt das Gesetz nicht, gleich was sonst offen ist.
  Steht dabei nicht fest, welcher Grund zu nennen ist, sagt das der eigene Ausgang `Ergebnis.nichtAnwendbarGrundOffen`; die
  Antwort `anwendbarW` ist auch dann `nein`. Offen ist das Ergebnis nur, wenn nichts ausschließt und ein Merkmal offen ist.
* **Auffangstelle (§ 4 Abs 2, Lesart):** Der Wortlaut weist die Auffangstelle den Beschwerden zu, „die nicht in die
  Zuständigkeit einer der in Abs. 1 Z 1 bis 7 genannten AS-Stellen fallen“. Fällt eine Beschwerde in die Zuständigkeit einer
  Fachstelle, ist die Schlichtung für Verbrauchergeschäfte nach diesem Wortlaut dafür nicht zuständig (`zustaendige`); „zusätzlich“
  bezieht das Modell auf die Zuständigkeit neben den Z 1 bis 7 für den Rest. Welche Fachstelle für welche Streitigkeit
  zuständig ist, regeln andere Gesetze (zum Beispiel das E-Control-Gesetz, das Telekommunikationsgesetz); das Modell nimmt die
  Fachstelle als Eingabe.

## Rechtsprechung

Nicht gefunden. Abfragen am 13. 12. 2026: „Alternative-Streitbeilegung-Gesetz“ (Justiz): 0 Treffer; „AStG“ (Justiz): zwei
Rechtssätze, die ein anderes Gesetz meinen (RS0081460 betrifft „AStG 1998“ im Sinn von Allgemeinen Versicherungsbedingungen,
RW0000537 des OLG Wien einen älteren „AStG § 2“ zur Verfahrenshilfe im Arbeits- und Sozialgerichtsverfahren); „AStG“ (VwGH): zwei
Rechtssätze zu „AStG 1999“ (Ausländerbeschäftigung/Studienrecht, nicht dieses Gesetz). Keiner betrifft das AStG 2015.

## Befunde

* **Feststehender Ausschluss schlägt offen (`feststehend_schlaegt_offen`):** Die Antwort ist genau dann `nein`, wenn eine Voraussetzung des
  Abs 1 feststehend fehlt oder eine der vier Ausnahmen feststeht, gleich welche anderen Merkmale offen sind.
* **Offen bleibt offen (`offen_bleibt_offen`):** Das Ergebnis ist genau dann offen, wenn nichts ausschließt und mindestens eines der fünf
  Merkmale offen ist; anwendbar ist das Gesetz genau dann, wenn alle entschieden sind und keines ausschließt (`anwendbarW_ja_gdw`).
* **Monoton und exakt (`pruefen_monoton`, `pruefen_exakt`):** Wer offene Merkmale entscheidet, verfeinert das Ergebnis nur; offen (auch nur
  der Grund) ist es nie, wenn alle Entscheidungen gleich ausgehen.
* **Angegebene Fälle unverändert (`pruefen_wie_bisher`):** Sind Verbraucher und Ausnahmen Z 1, 2 und 4 ausdrücklich angegeben, ist das
  Ergebnis samt Grund dasselbe wie in der früheren Fassung mit `Bool` (`pruefenEntschieden`).
* **Auffangstelle ist exklusiv (`zustaendige_auffang_gdw`):** Die Schlichtung für Verbrauchergeschäfte ist genau dann zuständig,
  wenn keine der Fachstellen Z 1 bis 7 zuständig ist; `zustaendige_faelle` entfaltet die Definition (eine Fachstelle der Z 1 bis 7, sonst die Auffangstelle; je Beschwerde höchstens eine Fachstelle ist Annahme).

## Nicht modelliert

* Welche Fachstelle für welche Streitigkeit zuständig ist (andere Gesetze; für die Agentur für Passagier- und Fahrgastrechte, Z 4,
  samt PFAG und den Fristen der §§ 6, 14 und 18 AStG im Bahnverkehr siehe `EisbBFG/Schlichtung.lean`, das dieselbe Lesart zur
  Auffangstelle verwendet); der Begriff „Verbraucher“ und „Unternehmer“ (KSchG);
  die Auslegung von „Gesundheitsdienstleistung“, „öffentlicher Anbieter“ und „unbewegliche Sache“ im Einzelfall (Eingabe als Wertung).
* § 2 (Vorrang vor sektorspezifischen Regeln), § 3 (Begriffsbestimmungen), § 5 (AS-Stellen-Zeichen), § 24 (zuständige Behörden).
* Das Online-Streitbeilegungsverfahren der Verordnung (EU) Nr. 524/2013 (§ 1 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4 AStG (keine Rechtsprechung im RIS) | `feststehend_schlaegt_offen`, `offen_bleibt_offen`, `pruefen_wie_bisher`, `pruefen_exakt`, `zustaendige_faelle`

namespace AustrianLawLean.AStG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Wohnsitz des Verbrauchers (§ 1 Abs 1: „in Österreich oder in einem sonstigen Vertragsstaat des Abkommens über den
    Europäischen Wirtschaftsraum wohnhaften Verbraucher“). -/
inductive Wohnsitz where
  /-- Wohnsitz in Österreich. -/
  | oesterreich
  /-- Wohnsitz in einem sonstigen Vertragsstaat des EWR-Abkommens. -/
  | sonstigerEwr
  /-- Wohnsitz anderswo. -/
  | anderswo
  deriving DecidableEq, Repr

/-- Eine Streitigkeit, soweit § 1 AStG an ihr anknüpft. Tatsachen (Niederlassung, Wohnsitz, Entgeltlichkeit) sind Pflichtfelder; die
    Rechtsbegriffe (Verbraucher, Ausnahmen Z 1 bis 4) sind Wertungen mit der Voreinstellung `offen`. -/
structure Streit where
  /-- Der Vertragspartner ist Verbraucher im Sinn des § 1 KSchG (§ 1 Abs 1, Wertung). -/
  verbraucher : Wertung := .offen
  /-- Der Unternehmer ist in Österreich niedergelassen (§ 1 Abs 1). -/
  unternehmerInOesterreich : Bool
  /-- Wohnsitz des Verbrauchers (§ 1 Abs 1). -/
  wohnsitz : Wohnsitz
  /-- Der Vertrag ist entgeltlich (§ 1 Abs 1). -/
  entgeltlich : Bool
  /-- Gesundheitsdienstleistung von Angehörigen der Gesundheitsberufe gegenüber Patienten (§ 1 Abs 2 Z 1, Wertung). -/
  gesundheitsdienstleistung : Wertung := .offen
  /-- Streit mit einem öffentlichen Anbieter von Weiter- oder Hochschulbildung (§ 1 Abs 2 Z 2, Wertung). -/
  oeffentlicheBildung : Wertung := .offen
  /-- Nichtwirtschaftliche Dienstleistung von allgemeinem Interesse (§ 1 Abs 2 Z 3, Wertung). -/
  nichtwirtschaftlichAllgemeinesInteresse : Wertung := .offen
  /-- Kaufvertrag über eine unbewegliche Sache (§ 1 Abs 2 Z 4, Wertung). -/
  kaufUnbeweglicheSache : Wertung := .offen

/-- Ausnahmegrund des § 1 Abs 2. -/
inductive Ausnahme where
  /-- Z 1. -/
  | gesundheit
  /-- Z 2. -/
  | bildung
  /-- Z 3. -/
  | nichtwirtschaftlich
  /-- Z 4. -/
  | immobilienkauf
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Anwendungsbereichs. `voraussetzungFehlt`, `ausgenommen` und `nichtAnwendbarGrundOffen` heißen nur: dieses
    Gesetz regelt die Streitigkeit nicht, nicht „erlaubt“ oder „unzulässig“. -/
inductive Ergebnis where
  /-- Das Gesetz regelt die Streitigkeit. -/
  | anwendbar
  /-- Mindestens ein Merkmal des Abs 1 fehlt. -/
  | voraussetzungFehlt
  /-- Eine Ausnahme des Abs 2 greift. -/
  | ausgenommen (grund : Ausnahme)
  /-- Das Gesetz regelt die Streitigkeit feststehend nicht; offen ist nur, welcher Grund zu nennen ist (etwa: Immobilienkauf, aber offen, ob
      überhaupt ein Verbraucher beteiligt ist). -/
  | nichtAnwendbarGrundOffen
  /-- Ein Merkmal ist offen, und nichts schließt die Anwendung aus. -/
  | offen
  deriving DecidableEq, Repr

/-- `b` entscheidet, was `a` offen lässt: `offen` wird durch jedes Ergebnis verfeinert, `nichtAnwendbarGrundOffen` nur durch ein
    Ergebnis, nach dem das Gesetz nicht gilt. -/
def Ergebnis.verfeinertB (a b : Ergebnis) : Bool :=
  a == .offen || a == b || (a == .nichtAnwendbarGrundOffen && b != .offen && b != .anwendbar)

/-- Nichts ist mehr offen, auch nicht der Grund. -/
def Ergebnis.entschiedenB (a : Ergebnis) : Bool := a != .offen && a != .nichtAnwendbarGrundOffen

instance : Verfeinerbar Ergebnis := ⟨fun a b => a.verfeinertB b = true, fun a => a.entschiedenB = true⟩

/-- Die Voraussetzungen des § 1 Abs 1 AStG, die Tatsachen sind: Niederlassung, Entgeltlichkeit, Wohnsitz. -/
def tatsachenVoraussetzungen (s : Streit) : Bool :=
  s.unternehmerInOesterreich && s.entgeltlich && s.wohnsitz != .anderswo

/-- Die Voraussetzungen des § 1 Abs 1 AStG liegen alle vor (Lesart: jedes genannte Merkmal ist Voraussetzung); offen nur, wenn die
    Tatsachen vorliegen und offen ist, ob ein Verbraucher beteiligt ist. -/
def voraussetzungen (s : Streit) : Wertung :=
  Wertung.und (Wertung.ofBool (tatsachenVoraussetzungen s)) s.verbraucher

/-- Eine Ausnahme des § 1 Abs 2 Z 1 bis 4 greift. -/
def ausnahme (s : Streit) : Wertung :=
  Wertung.oder s.gesundheitsdienstleistung (Wertung.oder s.oeffentlicheBildung
    (Wertung.oder s.kaufUnbeweglicheSache s.nichtwirtschaftlichAllgemeinesInteresse))

/-- Die Ausnahme, die das Modell als Grund nennt: die erste in der Reihenfolge Z 1, 2, 4, 3 (Lesart; das Gesetz reiht sie nicht). `none`,
    wenn keine greift oder davor eine offene steht, die der Grund sein könnte. -/
def ersterGrund (s : Streit) : Option Ausnahme :=
  match s.gesundheitsdienstleistung, s.oeffentlicheBildung, s.kaufUnbeweglicheSache, s.nichtwirtschaftlichAllgemeinesInteresse with
  | .ja, _, _, _ => some .gesundheit
  | .nein, .ja, _, _ => some .bildung
  | .nein, .nein, .ja, _ => some .immobilienkauf
  | .nein, .nein, .nein, .ja => some .nichtwirtschaftlich
  | _, _, _, _ => none

/-- **§ 1 Abs 1 und 2 AStG:** Feststehende Ausschlüsse (fehlende Voraussetzung, greifende Ausnahme) vor offenen Merkmalen. Steht fest, dass
    das Gesetz nicht gilt, aber nicht, aus welchem Grund, ist das Ergebnis `nichtAnwendbarGrundOffen`; `offen` ist es nur, wenn
    nichts ausschließt und ein Merkmal offen ist. -/
def pruefen (s : Streit) : Ergebnis :=
  match voraussetzungen s, ausnahme s with
  | .nein, _ => .voraussetzungFehlt
  | .ja, .ja => match ersterGrund s with
    | some g => .ausgenommen g
    | none => .nichtAnwendbarGrundOffen
  | .offen, .ja => .nichtAnwendbarGrundOffen
  | .ja, .nein => .anwendbar
  | _, _ => .offen

/-- Das Ergebnis als Antwort ohne Grund: `ja` = anwendbar, `offen` = offen, sonst `nein`. -/
def Ergebnis.antwort : Ergebnis → Wertung
  | .anwendbar => .ja
  | .offen => .offen
  | .voraussetzungFehlt => .nein
  | .ausgenommen _ => .nein
  | .nichtAnwendbarGrundOffen => .nein

/-- Praktische Antwort auf die Frage, ob das AStG die Streitigkeit regelt: `ja` = anwendbar, `nein` = eine Voraussetzung fehlt oder eine
    Ausnahme greift, `offen` = ein Merkmal ist offen und nichts schließt aus. -/
def anwendbarW (s : Streit) : Wertung := (pruefen s).antwort

/-- **Satz (Formel):** Die praktische Antwort ist die Verknüpfung aus Voraussetzungen und fehlender Ausnahme, dreiwertig gerechnet; jede Wertung kommt darin
    genau einmal vor. -/
theorem anwendbarW_formel (s : Streit) :
    anwendbarW s = Wertung.und (voraussetzungen s) (Wertung.nicht (ausnahme s)) := by
  unfold anwendbarW pruefen
  cases voraussetzungen s <;> cases ausnahme s <;> first | rfl | (cases ersterGrund s <;> rfl)

/-- **Satz (feststehender Ausschluss schlägt offen):** Steht eine der Voraussetzungen des Abs 1 als fehlend oder eine der Ausnahmen des Abs 2
    als gegeben fest, gilt das Gesetz nicht, gleich was sonst offen ist. Umgekehrt ist die Antwort nur dann `nein`. -/
theorem feststehend_schlaegt_offen (s : Streit) :
    anwendbarW s = .nein ↔
      (s.unternehmerInOesterreich = false ∨ s.entgeltlich = false ∨ s.wohnsitz = .anderswo ∨ s.verbraucher = .nein) ∨
      (s.gesundheitsdienstleistung = .ja ∨ s.oeffentlicheBildung = .ja ∨ s.nichtwirtschaftlichAllgemeinesInteresse = .ja ∨
        s.kaufUnbeweglicheSache = .ja) := by
  rw [anwendbarW_formel]
  obtain ⟨v, u, w, e, g, b, n, k⟩ := s
  simp only [voraussetzungen, ausnahme, tatsachenVoraussetzungen]
  cases u <;> cases e <;> cases w <;> cases v <;> cases g <;> cases b <;> cases n <;> cases k <;> decide

/-- **Satz (offen bleibt offen):** Das Ergebnis ist genau dann offen, wenn nichts die Anwendung ausschließt (alle Tatsachen des Abs 1 liegen
    vor, der Verbraucher ist nicht verneint, keine Ausnahme steht fest) und mindestens eines der fünf Merkmale offen ist. -/
theorem offen_bleibt_offen (s : Streit) :
    pruefen s = .offen ↔
      (tatsachenVoraussetzungen s = true ∧ s.verbraucher ≠ .nein ∧ s.gesundheitsdienstleistung ≠ .ja ∧ s.oeffentlicheBildung ≠ .ja ∧
        s.nichtwirtschaftlichAllgemeinesInteresse ≠ .ja ∧ s.kaufUnbeweglicheSache ≠ .ja) ∧
      (s.verbraucher = .offen ∨ s.gesundheitsdienstleistung = .offen ∨ s.oeffentlicheBildung = .offen ∨
        s.nichtwirtschaftlichAllgemeinesInteresse = .offen ∨ s.kaufUnbeweglicheSache = .offen) := by
  obtain ⟨v, u, w, e, g, b, n, k⟩ := s
  simp only [pruefen, voraussetzungen, ausnahme, ersterGrund]
  generalize tatsachenVoraussetzungen _ = t
  cases t <;> cases v <;> cases g <;> cases b <;> cases n <;> cases k <;> decide

/-- **Satz (anwendbar genau dann, wenn …):** Das Gesetz gilt genau dann feststehend, wenn die Tatsachen des Abs 1 vorliegen, ein Verbraucher
    beteiligt ist und jede der vier Ausnahmen verneint ist. -/
theorem anwendbarW_ja_gdw (s : Streit) :
    anwendbarW s = .ja ↔
      tatsachenVoraussetzungen s = true ∧ s.verbraucher = .ja ∧ s.gesundheitsdienstleistung = .nein ∧ s.oeffentlicheBildung = .nein ∧
        s.nichtwirtschaftlichAllgemeinesInteresse = .nein ∧ s.kaufUnbeweglicheSache = .nein := by
  rw [anwendbarW_formel]
  obtain ⟨v, u, w, e, g, b, n, k⟩ := s
  simp only [voraussetzungen, ausnahme]
  generalize tatsachenVoraussetzungen _ = t
  cases t <;> cases v <;> cases g <;> cases b <;> cases n <;> cases k <;> decide

/-- Die Prüfung, wie sie bis Dezember 2026 hier stand: Verbraucher und Ausnahmen Z 1, 2 und 4 nur als `true` oder `false`, offen nur Z 3. -/
def pruefenEntschieden (tatsachen verbraucher gesundheit bildung kauf : Bool) (z3 : Wertung) : Ergebnis :=
  if (verbraucher && tatsachen) = false then .voraussetzungFehlt
  else if gesundheit then .ausgenommen .gesundheit
  else if bildung then .ausgenommen .bildung
  else if kauf then .ausgenommen .immobilienkauf
  else match z3 with
    | .ja => .ausgenommen .nichtwirtschaftlich
    | .nein => .anwendbar
    | .offen => .offen

/-- **Satz (wie bisher):** Sind Verbraucher und Ausnahmen Z 1, 2 und 4 ausdrücklich angegeben (`ja` oder `nein`), ist das Ergebnis für jede
    Streitigkeit dasselbe wie in der früheren Fassung mit `Bool`, samt Grund. -/
theorem pruefen_wie_bisher (s : Streit) (v g b k : Bool) :
    pruefen { s with verbraucher := Wertung.ofBool v, gesundheitsdienstleistung := Wertung.ofBool g,
                     oeffentlicheBildung := Wertung.ofBool b, kaufUnbeweglicheSache := Wertung.ofBool k } =
      pruefenEntschieden (tatsachenVoraussetzungen s) v g b k s.nichtwirtschaftlichAllgemeinesInteresse := by
  obtain ⟨_, u, w, e, _, _, n, _⟩ := s
  simp only [pruefen, voraussetzungen, ausnahme, ersterGrund, tatsachenVoraussetzungen]
  generalize (u && e && w != .anderswo) = t
  cases t <;> cases v <;> cases g <;> cases b <;> cases n <;> cases k <;> rfl

/-- Die fünf Wertungen des § 1: Verbraucher, Z 1, Z 2, Z 3, Z 4. -/
abbrev Wertungen := Wertung × Wertung × Wertung × Wertung × Wertung

/-- Die Streitigkeit mit anderen Wertungen und denselben Tatsachen. -/
def mitWertungen (s : Streit) (p : Wertungen) : Streit :=
  { s with verbraucher := p.1, gesundheitsdienstleistung := p.2.1, oeffentlicheBildung := p.2.2.1,
           nichtwirtschaftlichAllgemeinesInteresse := p.2.2.2.1, kaufUnbeweglicheSache := p.2.2.2.2 }

/-- Was als entschieden gilt: alle Ausgänge außer `offen` und `nichtAnwendbarGrundOffen`. -/
theorem entschieden_faelle :
    Ergebnis.offen.entschiedenB = false ∧ Ergebnis.nichtAnwendbarGrundOffen.entschiedenB = false ∧
    Ergebnis.anwendbar.entschiedenB = true ∧ Ergebnis.voraussetzungFehlt.entschiedenB = true ∧
    ∀ g, (Ergebnis.ausgenommen g).entschiedenB = true := by
  refine ⟨rfl, rfl, rfl, rfl, fun g => ?_⟩
  cases g <;> rfl

/-- Hilfsfunktion der Beweise: `pruefen` als Funktion des Wahrheitswerts der Tatsachen und der fünf Wertungen. -/
def pruefenAus (t : Bool) (v g b n k : Wertung) : Ergebnis :=
  pruefen { verbraucher := v, unternehmerInOesterreich := t, wohnsitz := .oesterreich, entgeltlich := true, gesundheitsdienstleistung := g,
            oeffentlicheBildung := b, nichtwirtschaftlichAllgemeinesInteresse := n, kaufUnbeweglicheSache := k }

/-- Hilfssatz: Das Ergebnis hängt von den Tatsachen nur über `tatsachenVoraussetzungen` ab. -/
theorem pruefen_eq_aus (s : Streit) (p : Wertungen) :
    pruefen (mitWertungen s p) = pruefenAus (tatsachenVoraussetzungen s) p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2 := by
  obtain ⟨_, u, w, e, _, _, _, _⟩ := s
  cases u <;> cases e <;> cases w <;> rfl

theorem verfeinertB_refl (a : Ergebnis) : a.verfeinertB a = true := by
  simp [Ergebnis.verfeinertB]

theorem verfeinertB_trans (a b c : Ergebnis) (h1 : a.verfeinertB b = true) (h2 : b.verfeinertB c = true) : a.verfeinertB c = true := by
  simp only [Ergebnis.verfeinertB, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at *
  rcases h1 with (rfl | rfl) | ⟨⟨rfl, ha⟩, hb⟩
  · exact Or.inl (Or.inl rfl)
  · exact h2
  · rcases h2 with (rfl | rfl) | ⟨⟨rfl, hc⟩, hd⟩
    · exact absurd rfl ha
    · exact Or.inr ⟨⟨rfl, ha⟩, hb⟩
    · exact Or.inr ⟨⟨rfl, hc⟩, hd⟩

/-- **Satz (Monotonie):** Entscheidet man eine oder mehrere der fünf offenen Wertungen, verfeinert sich das Ergebnis: Was feststand, bleibt,
    und aus `nichtAnwendbarGrundOffen` wird nie `anwendbar`. -/
theorem pruefen_monoton (s : Streit) : Monoton (fun p : Wertungen => pruefen (mitWertungen s p)) := by
  rintro ⟨v, g, b, n, k⟩ ⟨v', g', b', n', k'⟩ ⟨hv, hg, hb, hn, hk⟩
  show (pruefen _).verfeinertB (pruefen _) = true
  rw [pruefen_eq_aus, pruefen_eq_aus]
  generalize tatsachenVoraussetzungen s = t
  dsimp only at hv hg hb hn hk ⊢
  have s1 : (pruefenAus t v g b n k).verfeinertB (pruefenAus t v' g b n k) = true := by
    rcases hv with rfl | rfl
    · cases t <;> cases v' <;> cases g <;> cases b <;> cases n <;> cases k <;> rfl
    · exact verfeinertB_refl _
  have s2 : (pruefenAus t v' g b n k).verfeinertB (pruefenAus t v' g' b n k) = true := by
    rcases hg with rfl | rfl
    · cases t <;> cases v' <;> cases g' <;> cases b <;> cases n <;> cases k <;> rfl
    · exact verfeinertB_refl _
  have s3 : (pruefenAus t v' g' b n k).verfeinertB (pruefenAus t v' g' b' n k) = true := by
    rcases hb with rfl | rfl
    · cases t <;> cases v' <;> cases g' <;> cases b' <;> cases n <;> cases k <;> rfl
    · exact verfeinertB_refl _
  have s4 : (pruefenAus t v' g' b' n k).verfeinertB (pruefenAus t v' g' b' n' k) = true := by
    rcases hn with rfl | rfl
    · cases t <;> cases v' <;> cases g' <;> cases b' <;> cases n' <;> cases k <;> rfl
    · exact verfeinertB_refl _
  have s5 : (pruefenAus t v' g' b' n' k).verfeinertB (pruefenAus t v' g' b' n' k') = true := by
    rcases hk with rfl | rfl
    · cases t <;> cases v' <;> cases g' <;> cases b' <;> cases n' <;> cases k' <;> rfl
    · exact verfeinertB_refl _
  exact verfeinertB_trans _ _ _ s1 (verfeinertB_trans _ _ _ s2 (verfeinertB_trans _ _ _ s3 (verfeinertB_trans _ _ _ s4 s5)))

/-- Hilfssatz: Jede Entscheidung offener Wertungen mit `entscheideWertung` verfeinert. -/
theorem entscheide_verfeinert (a b c d e v w x y z : Wertung) :
    Verfeinerbar.Verfeinert ((a, b, c, d, e) : Wertungen)
      (entscheideWertung a v, entscheideWertung b w, entscheideWertung c x, entscheideWertung d y, entscheideWertung e z) :=
  ⟨entscheideWertung_verfeinert a v, entscheideWertung_verfeinert b w, entscheideWertung_verfeinert c x,
    entscheideWertung_verfeinert d y, entscheideWertung_verfeinert e z⟩

/-- **Satz (Exaktheit):** Ist das Ergebnis (oder nur der Grund) offen, gibt es zwei Entscheidungen der offenen Wertungen mit verschiedenen
    feststehenden Ergebnissen; das Modell sagt also nie „offen“, wo alle Entscheidungen gleich ausgehen. -/
theorem pruefen_exakt (s : Streit) : Exakt (fun p : Wertungen => pruefen (mitWertungen s p)) := by
  rintro ⟨v, g, b, n, k⟩ h
  -- erste Entscheidung: Verbraucher ja, keine Ausnahme; zweite: ist der Verbraucher offen, nein, sonst jede offene Ausnahme ja
  let z : Wertung := if v = .offen then .nein else .ja
  refine ⟨_, _, entscheide_verfeinert v g b n k .ja .nein .nein .nein .nein, entscheide_verfeinert v g b n k .nein z z z z, ?_⟩
  revert h
  show ¬ (pruefen _).entschiedenB = true → (pruefen _).entschiedenB = true ∧ (pruefen _).entschiedenB = true ∧
    ¬ (pruefen _).verfeinertB (pruefen _) = true
  rw [pruefen_eq_aus, pruefen_eq_aus, pruefen_eq_aus]
  generalize tatsachenVoraussetzungen s = t
  cases t <;> cases v <;> cases g <;> cases b <;> cases n <;> cases k <;> decide

/-! ## § 4 AStG: zuständige Stelle -/

/-- Die AS-Stellen des § 4 Abs 1 Z 1 bis 8. -/
inductive Stelle where
  /-- Z 1: Schlichtungsstelle der Energie-Control Austria. -/
  | energieControl
  /-- Z 2: Telekom-Schlichtungsstelle der RTR-GmbH. -/
  | telekom
  /-- Z 3: Post-Schlichtungsstelle der RTR-GmbH. -/
  | post
  /-- Z 4: Agentur für Passagier- und Fahrgastrechte. -/
  | passagiere
  /-- Z 5: Gemeinsame Schlichtungsstelle der Österreichischen Kreditwirtschaft. -/
  | kreditwirtschaft
  /-- Z 6: Internet Ombudsmann. -/
  | internetOmbudsmann
  /-- Z 7: Ombudsstelle Fertighaus. -/
  | fertighaus
  /-- Z 8: Schlichtung für Verbrauchergeschäfte (Auffangstelle nach Abs 2). -/
  | verbrauchergeschaefte
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1 Z 1 bis 8 und Abs 2:** Die zuständige Stelle, wenn `fachstelle` die Stelle der Z 1 bis 7 ist, in deren Zuständigkeit
    die Beschwerde fällt (`none`: keine). Eingabe ist die Fachstelle, weil sich ihre Zuständigkeit aus anderen Gesetzen
    ergibt. Lesart: `fachstelle = some .verbrauchergeschaefte` ist keine Fachstelle der Z 1 bis 7 und gilt wie `none`. -/
def zustaendige (fachstelle : Option Stelle) : Stelle :=
  match fachstelle with
  | some .verbrauchergeschaefte => .verbrauchergeschaefte
  | some s => s
  | none => .verbrauchergeschaefte

/-- **Satz (Auffangstelle genau dann, wenn keine Fachstelle; ausgewiesen: Entfaltung der Definition):** Die Schlichtung für Verbrauchergeschäfte ist zuständig genau
    dann, wenn keine der Stellen Z 1 bis 7 zuständig ist (§ 4 Abs 2). -/
theorem zustaendige_auffang_gdw (f : Option Stelle) :
    zustaendige f = .verbrauchergeschaefte ↔ ∀ s, f = some s → s = .verbrauchergeschaefte := by
  cases f with
  | none => simp [zustaendige]
  | some s => cases s <;> simp [zustaendige]

/-- **Satz (Fälle der Definition, ausgewiesen):** Fällt die Beschwerde in die Zuständigkeit einer Fachstelle der Z 1 bis 7,
    ist es diese; sonst die Auffangstelle. Das ist die Entfaltung von `zustaendige`; dass es je Beschwerde nur eine Stelle
    gibt, steckt im Typ der Funktion und setzt voraus, dass höchstens eine Fachstelle zuständig ist (Annahme, nicht bewiesen). -/
theorem zustaendige_faelle (f : Option Stelle) :
    (∀ s, f = some s → s ≠ .verbrauchergeschaefte → zustaendige f = s) ∧
      (f = none → zustaendige f = .verbrauchergeschaefte) := by
  refine ⟨fun s hs hne => ?_, fun h => by simp [zustaendige, h]⟩
  subst hs
  cases s <;> simp [zustaendige] at hne ⊢

/-! ## Beispiele -/

/-- Ein Fernabsatzkauf: Verbraucher in Österreich, Unternehmer in Österreich, entgeltlich, keine Ausnahme. -/
def beispielOnlineKauf : Streit :=
  { verbraucher := .ja, unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := true,
    gesundheitsdienstleistung := .nein, oeffentlicheBildung := .nein, kaufUnbeweglicheSache := .nein,
    nichtwirtschaftlichAllgemeinesInteresse := .nein }

/-- Alle Ausgänge von `pruefen`: anwendbar (Online-Kauf), Voraussetzung fehlt (kein Verbraucher; Wohnsitz anderswo), jede
    Ausnahme (Arztbehandlung, öffentliche Hochschule, Immobilienkauf, Z 3 entschieden), und offen. -/
theorem pruefen_beispiele :
    pruefen beispielOnlineKauf = .anwendbar ∧
    pruefen { beispielOnlineKauf with verbraucher := .nein } = .voraussetzungFehlt ∧
    pruefen { beispielOnlineKauf with wohnsitz := .anderswo } = .voraussetzungFehlt ∧
    pruefen { beispielOnlineKauf with wohnsitz := .sonstigerEwr } = .anwendbar ∧
    pruefen { beispielOnlineKauf with gesundheitsdienstleistung := .ja } = .ausgenommen .gesundheit ∧
    pruefen { beispielOnlineKauf with oeffentlicheBildung := .ja } = .ausgenommen .bildung ∧
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := .ja } = .ausgenommen .immobilienkauf ∧
    pruefen { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .ja } = .ausgenommen .nichtwirtschaftlich ∧
    pruefen { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .offen } = .offen := by decide

/-- Jedes Merkmal des Abs 1 ist Voraussetzung, einzeln: Fehlt der Verbraucher, die Niederlassung des Unternehmers in Österreich, die
    Entgeltlichkeit oder der Wohnsitz in Österreich oder im EWR, fehlt die Voraussetzung (Gegenprobe: `pruefen_beispiele`). Dazu die
    praktische Antwort `anwendbarW` an allen Ausgängen (`ja`, `nein` bei fehlender Voraussetzung und bei Ausnahme, `offen`). -/
theorem voraussetzungen_einzeln :
    pruefen { beispielOnlineKauf with unternehmerInOesterreich := false } = .voraussetzungFehlt ∧
    pruefen { beispielOnlineKauf with entgeltlich := false } = .voraussetzungFehlt ∧
    anwendbarW beispielOnlineKauf = .ja ∧
    anwendbarW { beispielOnlineKauf with verbraucher := .nein } = .nein ∧
    anwendbarW { beispielOnlineKauf with kaufUnbeweglicheSache := .ja } = .nein ∧
    anwendbarW { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .ja } = .nein ∧
    anwendbarW { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .offen } = .offen := by decide

/-- Feststehend schlägt offen, an Beispielen: Der Kauf einer Wohnung ist ausgenommen, auch wenn Z 3 offen ist; ist offen, ob die Käuferin
    Verbraucherin ist, oder eine frühere Ausnahme offen, steht trotzdem fest, dass das Gesetz nicht gilt (nur der Grund ist offen); ohne
    Verbraucher oder ohne Entgelt fehlt die Voraussetzung, auch wenn alle Ausnahmen offen sind. -/
theorem feststehend_beispiele :
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := .ja, nichtwirtschaftlichAllgemeinesInteresse := .offen } =
      .ausgenommen .immobilienkauf ∧
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := .ja, verbraucher := .offen } = .nichtAnwendbarGrundOffen ∧
    anwendbarW { beispielOnlineKauf with kaufUnbeweglicheSache := .ja, verbraucher := .offen } = .nein ∧
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := .ja, gesundheitsdienstleistung := .offen } = .nichtAnwendbarGrundOffen ∧
    pruefen { unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := true, verbraucher := .nein } = .voraussetzungFehlt ∧
    pruefen { unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := false } = .voraussetzungFehlt := by decide

/-- Offen bleibt offen, jedes Merkmal einzeln: Ist beim Online-Kauf nur der Verbraucher oder nur eine der vier Ausnahmen offen, ist das
    Ergebnis offen; ebenso, wenn nur die Tatsachen angegeben sind. -/
theorem offen_beispiele :
    pruefen { beispielOnlineKauf with verbraucher := .offen } = .offen ∧
    pruefen { beispielOnlineKauf with gesundheitsdienstleistung := .offen } = .offen ∧
    pruefen { beispielOnlineKauf with oeffentlicheBildung := .offen } = .offen ∧
    pruefen { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .offen } = .offen ∧
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := .offen } = .offen ∧
    pruefen { unternehmerInOesterreich := true, wohnsitz := .sonstigerEwr, entgeltlich := true } = .offen := by decide

/-- Zuständigkeit: Strom → E-Control; ohne Fachstelle → Schlichtung für Verbrauchergeschäfte. -/
theorem zustaendige_beispiele :
    zustaendige (some .energieControl) = .energieControl ∧ zustaendige none = .verbrauchergeschaefte ∧
    zustaendige (some .passagiere) ≠ .verbrauchergeschaefte := by decide

end AustrianLawLean.AStG.Anwendungsbereich
