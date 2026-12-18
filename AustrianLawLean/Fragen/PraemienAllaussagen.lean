import AustrianLawLean.EStG.PraemienZukunftsvorsorgeAllaussagen

/-!
# Fragen: Prämien nach §§ 108d bis 108g EStG 1988

Beispielfragen an das Modul `EStG.PraemienZukunftsvorsorgeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von
`EStG.PraemienZukunftsvorsorge`; Fassung vom 15. Dezember 2026); das Abrunden auf ganze Cent ist dort eine Lesart. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PraemienAllaussagen

open EStG.PraemienZukunftsvorsorge

/-- **Frage:** Ich habe nach dem Hochwasser 2005 Anlagegüter ersatzbeschafft und die Sonderprämie nach § 108d EStG in zwei Verzeichnissen geltend gemacht. Bekomme ich
insgesamt mehr, als wenn ich alles in einem Verzeichnis geltend gemacht hätte?
**Antwort:** Nein. Im Modell (Abrunden auf ganze Cent je Verzeichnis, Lesart; das Gesetz sagt zur Rundung nichts) ist die Summe der beiden Prämien nie höher als die
Prämie auf die Summe der Aufwendungen und um höchstens einen Cent niedriger. Beispiel Gebäude, Einkommensteuer (5 %): 2 × 1,50 Euro Aufwendungen ergeben 7 + 7 Cent, die
3,00 Euro in einem Verzeichnis 15 Cent. -/
theorem frage_sonderpraemie_aufteilen :
    (∀ (art : Steuerpflichtiger) (gut : Gut) (a b : Nat),
      sonderpraemieCent art gut a + sonderpraemieCent art gut b ≤ sonderpraemieCent art gut (a + b) ∧
      sonderpraemieCent art gut (a + b) ≤ sonderpraemieCent art gut a + sonderpraemieCent art gut b + 1) ∧
    sonderpraemieCent .einkommensteuer .gebaeude 150 + sonderpraemieCent .einkommensteuer .gebaeude 150 = 14 ∧
    sonderpraemieCent .einkommensteuer .gebaeude 300 = 15 :=
  ⟨fun art gut a b => sonderpraemie_teilung art gut a b, by decide, by decide⟩

/-- **Frage:** Bei der Lehrlingsausbildungsprämie nach § 108f EStG hat das Ministerium die Prämie für Lehrlinge in Mangelberufen durch Verordnung auf einen sehr hohen Betrag
festgesetzt. Kann die Prämie dann über 2 000 Euro liegen?
**Antwort:** Im Modell nein, der Wortlaut sagt es nicht. § 108f Abs 2 Satz 4 ermächtigt nur zur Erhöhung „auf bis zu 2 000 Euro“; was eine Verordnung über 2 000 Euro bewirkt, regelt der Text nicht.
Das Modell kappt sie auf 2 000 Euro (Lesart; `praemienhoehe_zwischen`, ausgewiesen als Entfaltung von `praemienhoeheCent`), im Beispiel 5 000 Euro auf 2 000 Euro. Was der Text trägt: Eine Verordnung im Rahmen
von 1 000 bis 2 000 Euro gilt für Mangelberufe unverändert (`praemienhoehe_verordnung`), und ohne Mangelberuf bleibt es bei 1 000 Euro, gleich wie die Verordnung lautet (Annahme: die übrigen Voraussetzungen des § 108f liegen vor). -/
theorem frage_lehrlingspraemie_hoechstens_2000 :
    (∀ v, 100000 ≤ v → v ≤ 200000 → praemienhoeheCent true (some v) = v) ∧
    (∀ v : Option Nat, praemienhoeheCent false v = 100000) ∧
    (∀ (m : Bool) (v : Option Nat), praemienhoeheCent m v ≤ 200000) ∧
    praemienhoeheCent true (some 500000) = 200000 :=
  ⟨fun v h1 h2 => (praemienhoehe_verordnung v).1 h1 h2, fun v => praemienhoehe_ohne_mangelberuf v,
   fun m v => (praemienhoehe_zwischen m v).2, by decide⟩

/-- **Frage:** Ich beziehe eine gesetzliche Alterspension (keine private Rente) und zahle weiter in eine Zukunftsvorsorge ein. Erstattet mir der Staat nach § 108g EStG etwas?
**Antwort:** Nein (§ 108g Abs 1 Z 1). Wer eine gesetzliche Alterspension bezieht, bekommt im Modell nie eine Erstattung, gleich wie hoch die Prämie ist und welche Beitragsgrundlage und welchen Satz man
ansetzt. Unabhängig davon gilt im Modell für jeden Fall: Ab der Höchstleistung des Abs 2 ändert eine höhere Prämie die Erstattung nicht mehr. -/
theorem frage_zukunftsvorsorge_alterspension (z : Zukunftsvorsorge) (h : z.beziehtAlterspension = true) :
    (∀ p hb s : Nat, erstattungCent z p hb s = none) ∧
    (∀ (z' : Zukunftsvorsorge) (p q hb s : Nat), hoechstleistungCent hb ≤ p → p ≤ q → erstattungCent z' p hb s = erstattungCent z' q hb s) :=
  ⟨fun p hb s => erstattung_nicht_bei_alterspension z h p hb s,
   fun z' p q hb s hp hpq => erstattung_saettigung z' p q hb s hp hpq⟩

end AustrianLawLean.Fragen.PraemienAllaussagen
