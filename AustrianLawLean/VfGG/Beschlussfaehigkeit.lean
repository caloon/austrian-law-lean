import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Beschlussfähigkeit und Umlaufverfahren des Verfassungsgerichtshofes (§ 7 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 7 (`NOR40221570`).

Das Modul erfasst die Quoren: Beschlussfähig ist der Gerichtshof, wenn der Vorsitzende und wenigstens acht Stimmführer anwesend sind (Abs 1); in zwei Fallgruppen
genügen vier Stimmführer (Abs 2 Z 1 und 2), außer ein Mitglied verlangt die Beratung in der Besetzung des Abs 1 (Schlussteil); im Umlaufweg oder mit Mitteln der
Telekommunikation verlangt das Verfahren die Zustimmung von neun, in den Fällen des Abs 2 von vier Stimmführern (Abs 3 Satz 2) und die Mitteilung spätestens eine Woche
vor Beginn (Satz 3). Die Zahl der Stimmführer zählt den Vorsitzenden nicht mit (siehe Spannungen). Die Voraussetzungen Rechtsfrage genügend klargestellt und
außergewöhnliche Verhältnisse sind Wertungen. Die Vertretung des Vorsitzenden steht in `AustrianLawLean.VfGG.Leitung`.

Zitate:
* **§ 7 VfGG:**
  * § 7 Abs 1: „Der Verfassungsgerichtshof ist beschlussfähig, wenn der Vorsitzende und wenigstens acht Stimmführer anwesend sind.“
  * § 7 Abs 2 Satz 1: „Zur Beschlussfähigkeit genügt die Anwesenheit des Vorsitzenden und von vier Stimmführern:“
  * § 7 Abs 2 Z 1: „bei der Beratung von Rechtssachen, in denen die Rechtsfrage durch die bisherige Rechtsprechung des Verfassungsgerichtshofes bereits genügend klargestellt ist;“
  * § 7 Abs 2 Z 2: „bei der Beratung von Anträgen gemäß Abschnitt E des 2. Teiles betreffend die Einsetzung und die Tätigkeit von Untersuchungsausschüssen des Nationalrates und bei Anfechtung von Entscheidungen des Präsidenten des Nationalrates und des Vorsitzenden des Bundesrates betreffend die Klassifizierung von Informationen, die dem Nationalrat bzw. dem Bundesrat zur Verfügung stehen.“
  * § 7 Abs 2 Schlussteil: „Auf Verlangen jedes Mitgliedes hat die (weitere) Beratung nur in Anwesenheit wenigstens der in Abs. 1 genannten Anzahl von Stimmführern stattzufinden.“
  * § 7 Abs 3 Satz 1: „Sofern der Verfassungsgerichtshof im Fall außergewöhnlicher Verhältnisse nicht in angemessener Frist zusammentreten kann, kann der Vorsitzende die Beratung und Beschlussfassung im Umlaufweg oder mit Mitteln der Telekommunikation durchführen.“
  * § 7 Abs 3 Satz 2: „Die Durchführung der Beratung und Beschlussfassung im Umlaufweg oder mit Mitteln der Telekommunikation bedarf der Zustimmung von neun Stimmführern, in den Fällen des Abs. 2 der Zustimmung von vier Stimmführern.“
  * § 7 Abs 3 Satz 3: „Der Vorsitzende hat die Durchführung des Verfahrens der Beratung und Beschlussfassung im Umlaufweg spätestens eine Woche vor ihrem Beginn unter Angabe der zu beratenden Rechtssachen allen Mitgliedern mitzuteilen.“
  * § 7 Abs 3 Satz 4: „Die näheren Bestimmungen sind in der Geschäftsordnung (§ 14) zu treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer): § 7 VfGG ohne Treffer. Das heißt nur, dass unter der Norm „VfGG §7“ im RIS
(Justiz) nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Das RIS Justiz hat keinen Treffer; die Rechtsprechung des VfGH und des VwGH wurde **nicht abgefragt**. Aus dem Wortlaut selbst:

**Wortlautfragen:**

* **Zählt der Vorsitzende als Stimmführer?** Abs 1 nennt „der Vorsitzende und wenigstens acht Stimmführer“ nebeneinander, und § 3 Abs 5 Satz 2 spricht dem Vizepräsidenten die
  Teilnahme „als Stimmführer“ nur zu, wenn er nicht den Vorsitz führt. Das Modell zählt den Vorsitzenden daher **nicht** zu den Stimmführern; die Beschlussfähigkeit verlangt
  also neun Anwesende. Zählte er mit, genügten acht.
* **Gilt das Verlangen des Schlussteils auch im Umlaufweg?** Der Schlussteil spricht von der „(weiteren) Beratung“; für den Umlaufweg nennt Abs 3 Satz 2 die Zustimmungszahlen
  und kein Verlangen (das Modell kennt es dort nicht).
* **Außergewöhnliche Verhältnisse und „in angemessener Frist“ (Abs 3 Satz 1)** sind unbestimmte Rechtsbegriffe; die Wertungen sind Eingaben mit offenem Ausgang.
* **Zwei Lesarten der Wochenfrist (Abs 3 Satz 3):** „spätestens eine Woche vor ihrem Beginn“ kann heißen, dass die Mitteilung am siebenten Tag vor dem Beginn noch rechtzeitig ist (Tag gleicher Benennung), oder dass sieben volle Tage dazwischen liegen müssen (spätestens am achten Tag vor dem Beginn); das Modell führt beide (`mitteilungRechtzeitig`: `offen`, wo sie auseinandergehen).
* **Die Wochenfrist des Abs 3 Satz 3 ist eine Rückwärtsfrist:** „spätestens eine Woche vor ihrem Beginn“. Sie wird vom Beginn zurückgerechnet; eine Verschiebung auf einen
  Werktag kennt das Modell nicht (Art 1 EuFrÜb nimmt zurückberechnete Fristen aus).

## Befunde

* **Die Grenzen der Beschlussfähigkeit (`beschlussfaehig`):** mit acht Stimmführern immer (mit Vorsitzendem), mit sieben nur in den Fällen des Abs 2 und ohne Verlangen;
  unter vier nie; ohne Vorsitzenden nie (`beschlussfaehig_grenzen`).
* **Das Verlangen schlägt die Erleichterung (`verlangen_erzwingt_acht`):** Mit Verlangen eines Mitgliedes genügen vier Stimmführer nicht; es braucht wieder acht.
* **Feststehend schlägt offen:** Sind vier bis sieben Stimmführer da und steht fest, dass kein Fall des Abs 2 vorliegt (Z 1 „nein“, Z 2 nicht), ist der Gerichtshof nicht
  beschlussfähig, auch wenn nichts sonst offen ist; ist die Klarstellung der Rechtsfrage offen, ist die Beschlussfähigkeit offen (`beschlussfaehig_offen`).
* **Der Umlaufweg braucht mehr (`umlaufZustimmung`):** neun Stimmführer, in den Fällen des Abs 2 vier; das sind dieselben Zahlen wie bei der Beschlussfähigkeit plus eins
  beim Regelfall. Die Zählung ist nicht dieselbe: Abs 1 verlangt den Vorsitzenden und acht weitere Stimmführer, also neun Anwesende; Abs 3 verlangt neun Zustimmende, ohne den Vorsitzenden mitzuzählen (§ 3 Abs 5 Satz 2). Der Vergleich in `umlauf_schaerfer_im_regelfall` stellt deshalb acht Stimmführer bei der Beschlussfähigkeit neun Zustimmenden gegenüber, jeweils ohne den Vorsitzenden gezählt.
* **Die Mitteilung des Umlaufverfahrens (`mitteilungFristgerecht`):** spätestens sieben Tage vor Beginn; am siebenten Tag vor dem Beginn noch rechtzeitig, am sechsten nicht
  (`mitteilung_grenzen`); die zweite Lesart (achter Tag) steht in `mitteilung_lesarten`.

**Annahmen:**

* „Stimmführer“ sind die anwesenden stimmberechtigten Mitglieder (und Ersatzmitglieder) ohne den Vorsitzenden.
* „Mitteilung“ und „Beginn“ sind Kalendertage (der Beginn zählt nicht mit).

## Mutationstest

`tools/mutiere.py`: 51 Mutanten, 49 gültig, 46 getötet, 3 überlebt, 2 ungültig. Alle drei Überlebenden vertauschen Operanden von `Wertung.oder`/`Wertung.und` oder der Bool-Verknüpfung `&&` in `mitteilungRechtzeitig` (gleichwertig, die Verknüpfungen sind kommutativ).

## Nicht modelliert

* @nicht-modelliert p7/abs3/satz4: Verweisung auf die Geschäftsordnung (§ 14) für die näheren Bestimmungen des Umlaufverfahrens; der Inhalt der Geschäftsordnung ist nicht Teil des Gesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 VfGG (Beschlussfähigkeit, Umlaufverfahren, Rückwärtsfrist von sieben Tagen) | `beschlussfaehig_grenzen`, `beschlussfaehig_mono_ja`, `mitteilung_grenzen`

namespace AustrianLawLean.VfGG.Beschlussfaehigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **§ 7 Abs 2:** Genügen vier Stimmführer? Bei der Beratung von Rechtssachen, in denen die Rechtsfrage durch die bisherige Rechtsprechung bereits genügend klargestellt ist
(Z 1, Wertung), und bei Anträgen auf Untersuchungsausschüsse und Anfechtungen der Klassifizierung von Informationen (Z 2, Tatsache).
@key p7/abs2/z1
@key p7/abs2/z2 -/
def vierGenuegen (rechtsfrageKlargestellt : Wertung) (untersuchungsausschussOderKlassifizierung : Bool) : Wertung :=
  Wertung.oder rechtsfrageKlargestellt (Wertung.ofBool untersuchungsausschussOderKlassifizierung)

/-- **§ 7 Abs 1 und 2:** Der Gerichtshof ist beschlussfähig, wenn der Vorsitzende und wenigstens acht Stimmführer anwesend sind; in den Fällen des Abs 2 genügen vier. Auf
Verlangen jedes Mitgliedes hat die (weitere) Beratung nur in Anwesenheit wenigstens der in Abs 1 genannten Zahl stattzufinden (Schlussteil).
@key p7/abs1
@key p7/abs2/satz1
@key p7/abs2/s1 -/
def beschlussfaehig (vorsitzendeAnwesend : Bool) (stimmfuehrer : Nat) (rechtsfrageKlargestellt : Wertung)
    (untersuchungsausschussOderKlassifizierung verlangenAbs1 : Bool) : Wertung :=
  if !vorsitzendeAnwesend then .nein
  else if 8 ≤ stimmfuehrer then .ja
  else if stimmfuehrer < 4 then .nein
  else if verlangenAbs1 then .nein
  else vierGenuegen rechtsfrageKlargestellt untersuchungsausschussOderKlassifizierung

/-- **§ 7 Abs 3 Satz 1:** Kann der Gerichtshof im Fall außergewöhnlicher Verhältnisse nicht in angemessener Frist zusammentreten, kann der Vorsitzende die Beratung und
Beschlussfassung im Umlaufweg oder mit Mitteln der Telekommunikation durchführen: beide Voraussetzungen sind Wertungen.
@key p7/abs3/satz1 -/
def umlaufMoeglich (aussergewoehnlicheVerhaeltnisse nichtInAngemessenerFristZusammentreten : Wertung) : Wertung :=
  Wertung.und aussergewoehnlicheVerhaeltnisse nichtInAngemessenerFristZusammentreten

/-- **§ 7 Abs 3 Satz 2:** Die Durchführung bedarf der Zustimmung von neun Stimmführern, in den Fällen des Abs 2 von vier Stimmführern.
@key p7/abs3/satz2 -/
def umlaufZustimmung (zustimmende : Nat) (rechtsfrageKlargestellt : Wertung) (untersuchungsausschussOderKlassifizierung : Bool) : Wertung :=
  if 9 ≤ zustimmende then .ja
  else if zustimmende < 4 then .nein
  else vierGenuegen rechtsfrageKlargestellt untersuchungsausschussOderKlassifizierung

/-- **§ 7 Abs 3 Satz 3:** Der Vorsitzende hat die Durchführung spätestens eine Woche vor ihrem Beginn unter Angabe der zu beratenden Rechtssachen allen Mitgliedern mitzuteilen:
Die Mitteilung ist rechtzeitig, wenn sie spätestens am siebenten Tag vor dem Beginn erfolgt (Rückwärtsfrist ohne Verschiebung); `alleMitglieder` und `rechtssachenAngegeben`
sind weitere Voraussetzungen der Mitteilung.
@key p7/abs3/satz3 -/
def mitteilungFristgerecht (beginn mitteilung : Datum) (alleMitglieder rechtssachenAngegeben : Bool) : Bool :=
  Datum.le mitteilung (Datum.ofTag (Datum.toTag beginn - 7)) && alleMitglieder && rechtssachenAngegeben

/-- Zweite Lesart von § 7 Abs 3 Satz 3: „spätestens eine Woche vor ihrem Beginn“ verlangt sieben volle Tage dazwischen, die Mitteilung also spätestens am achten Tag vor dem Beginn.
Ob die Lesart gilt, ist offen: Das Ergebnis ist `ja`, wenn beide Lesarten rechtzeitig sagen, `nein`, wenn keine, sonst `offen`; die weiteren Voraussetzungen gelten in beiden.
@key p7/abs3/satz3 -/
def mitteilungRechtzeitig (beginn mitteilung : Datum) (alleMitglieder rechtssachenAngegeben : Bool) : Wertung :=
  let sieben := mitteilungFristgerecht beginn mitteilung alleMitglieder rechtssachenAngegeben
  let acht := Datum.le mitteilung (Datum.ofTag (Datum.toTag beginn - 8)) && alleMitglieder && rechtssachenAngegeben
  if acht then .ja else if sieben then .offen else .nein

/-! ## Sätze und Beispiele -/

/-- Grenzen der Beschlussfähigkeit (alle Fälle): acht Stimmführer mit Vorsitzendem ja, sieben ohne Ausnahmefall nein, sieben im Ausnahmefall ja, vier im Ausnahmefall ja, drei nein; ohne
Vorsitzenden nie; mit Verlangen sieben nein, acht ja. -/
theorem beschlussfaehig_grenzen :
    beschlussfaehig true 8 .nein false false = .ja ∧ beschlussfaehig true 7 .nein false false = .nein ∧
    beschlussfaehig true 7 .ja false false = .ja ∧ beschlussfaehig true 7 .nein true false = .ja ∧
    beschlussfaehig true 4 .ja false false = .ja ∧ beschlussfaehig true 4 .nein true false = .ja ∧
    beschlussfaehig true 3 .ja true false = .nein ∧ beschlussfaehig true 0 .ja true false = .nein ∧
    beschlussfaehig false 8 .ja true false = .nein ∧ beschlussfaehig false 13 .ja true false = .nein ∧
    beschlussfaehig true 7 .ja false true = .nein ∧ beschlussfaehig true 8 .ja false true = .ja ∧
    beschlussfaehig true 13 .nein false true = .ja := by decide

/-- Mit Verlangen eines Mitgliedes genügen vier bis sieben Stimmführer nie, auch im Ausnahmefall. -/
theorem verlangen_erzwingt_acht (n : Nat) (hn : n < 8) (z1 : Wertung) (z2 : Bool) :
    beschlussfaehig true n z1 z2 true = .nein := by
  have h8 : ¬ (8 ≤ n) := by omega
  by_cases h4 : n < 4 <;> simp [beschlussfaehig, h8, h4]

/-- Offene Klarstellung der Rechtsfrage macht die Beschlussfähigkeit bei vier bis sieben Stimmführern offen; feststehend kein Ausnahmefall: nein; feststehender Ausnahmefall
(Z 2) schlägt eine offene Z 1. -/
theorem beschlussfaehig_offen :
    beschlussfaehig true 6 .offen false false = .offen ∧ beschlussfaehig true 6 .nein false false = .nein ∧
    beschlussfaehig true 6 .offen true false = .ja ∧ beschlussfaehig true 3 .offen false false = .nein ∧
    beschlussfaehig true 8 .offen false false = .ja := by decide

/-- Die Beschlussfähigkeit wächst mit der Zahl der Stimmführer (geprüft für 0 bis 13 Stimmführer und alle Eingaben): Wer mit n Stimmführern beschlussfähig ist, ist es mit
einem mehr auch. -/
theorem beschlussfaehig_mono_ja :
    (List.range 13).all (fun n => [Wertung.ja, .nein, .offen].all (fun z => [true, false].all (fun a => [true, false].all (fun v =>
      !(beschlussfaehig true n z a v == .ja) || (beschlussfaehig true (n + 1) z a v == .ja))))) = true := by
  decide

/-- Fälle des Abs 2: Z 1 und Z 2 einzeln und beide nicht. -/
theorem vierGenuegen_beispiele :
    vierGenuegen .ja false = .ja ∧ vierGenuegen .nein true = .ja ∧ vierGenuegen .nein false = .nein ∧ vierGenuegen .offen false = .offen ∧
    vierGenuegen .offen true = .ja := by decide

/-- Umlauf: neun Zustimmende genügen immer, acht nur im Ausnahmefall; vier im Ausnahmefall, drei nie. -/
theorem umlauf_beispiele :
    umlaufZustimmung 9 .nein false = .ja ∧ umlaufZustimmung 8 .nein false = .nein ∧ umlaufZustimmung 8 .ja false = .ja ∧
    umlaufZustimmung 4 .ja false = .ja ∧ umlaufZustimmung 4 .nein true = .ja ∧ umlaufZustimmung 3 .ja true = .nein ∧
    umlaufZustimmung 8 .offen false = .offen ∧ umlaufZustimmung 13 .nein false = .ja := by decide

/-- Der Umlaufweg verlangt im Regelfall mehr Zustimmende (neun) als die Beschlussfähigkeit Stimmführer ohne den Vorsitzenden (acht); die Zählungen sind nicht dieselbe (siehe Befunde). -/
theorem umlauf_schaerfer_im_regelfall :
    beschlussfaehig true 8 .nein false false = .ja ∧ umlaufZustimmung 8 .nein false = .nein := by decide

/-- Voraussetzungen des Umlaufweges: beide „ja“ ja, ein „nein“ nein (feststehend schlägt offen). -/
theorem umlaufMoeglich_beispiele :
    umlaufMoeglich .ja .ja = .ja ∧ umlaufMoeglich .ja .nein = .nein ∧ umlaufMoeglich .offen .nein = .nein ∧
    umlaufMoeglich .offen .ja = .offen ∧ umlaufMoeglich .nein .offen = .nein := by decide

/-- Wochenfrist: Beginn am 20. 1. 2027; Mitteilung am 13. 1. (sieben Tage davor) rechtzeitig, am 14. 1. nicht; am 31. 12. 2026 (Jahreswechsel) rechtzeitig; ohne alle Mitglieder oder
ohne Angabe der Rechtssachen nie. -/
theorem mitteilung_grenzen :
    mitteilungFristgerecht ⟨2027, 1, 20⟩ ⟨2027, 1, 13⟩ true true = true ∧ mitteilungFristgerecht ⟨2027, 1, 20⟩ ⟨2027, 1, 14⟩ true true = false ∧
    mitteilungFristgerecht ⟨2027, 1, 20⟩ ⟨2026, 12, 31⟩ true true = true ∧ mitteilungFristgerecht ⟨2027, 1, 20⟩ ⟨2027, 1, 13⟩ false true = false ∧
    mitteilungFristgerecht ⟨2027, 1, 20⟩ ⟨2027, 1, 13⟩ true false = false ∧ mitteilungFristgerecht ⟨2027, 1, 7⟩ ⟨2026, 12, 31⟩ true true = true ∧
    mitteilungFristgerecht ⟨2027, 1, 7⟩ ⟨2027, 1, 1⟩ true true = false := by decide +kernel

/-- Zwei Lesarten der Wochenfrist: Beginn am 20. 1. 2027; Mitteilung am 12. 1. (achter Tag davor) in beiden rechtzeitig, am 13. 1. (siebenter Tag) nur nach der ersten (offen), am 14. 1. in keiner;
über den Jahreswechsel und mit fehlenden Voraussetzungen. -/
theorem mitteilung_lesarten :
    mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 12⟩ true true = .ja ∧ mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 13⟩ true true = .offen ∧
    mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 14⟩ true true = .nein ∧ mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2026, 12, 31⟩ true true = .ja ∧
    mitteilungRechtzeitig ⟨2027, 1, 7⟩ ⟨2026, 12, 30⟩ true true = .ja ∧ mitteilungRechtzeitig ⟨2027, 1, 7⟩ ⟨2026, 12, 31⟩ true true = .offen ∧
    mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 12⟩ false true = .nein ∧ mitteilungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 12⟩ true false = .nein := by decide +kernel

end AustrianLawLean.VfGG.Beschlussfaehigkeit
