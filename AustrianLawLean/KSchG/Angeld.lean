import AustrianLawLean.Grundlagen.Wertung

/-!
# Mäßigung von Angeld und Reugeld im Verbrauchergeschäft (§ 7 KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 7 (`NOR12039270`). Verweise: §§ 908, 909, 1336 Abs 2 ABGB (`NOR12018632`, `NOR12018633`, `NOR40070132`).

Zitate:
* **§ 7 KSchG:** „Ist der Unternehmer zur Einbehaltung oder Rückforderung eines Angeldes (§ 908 ABGB) berechtigt oder der Verbraucher zur Zahlung
  eines Reugeldes (§ 909 ABGB) verpflichtet, so kann der Richter das Angeld beziehungsweise das Reugeld in sinngemäßer Anwendung des § 1336
  Abs. 2 ABGB mäßigen.“
* **§ 908 ABGB (Auszug):** „Wird der Vertrag durch Schuld einer Partey nicht erfüllet; so kann die schuldlose Partey das von ihr empfangene Angeld
  behalten, oder den doppelten Betrag des von ihr gegebenen Angeldes zurückfordern.“
* **§ 909 ABGB (Auszug):** „In diesem Falle muß entweder der Vertrag erfüllt, oder das Reugeld bezahlet werden.“
* **§ 1336 Abs 2 ABGB:** „In allen Fällen ist der Vergütungsbetrag, wenn er vom Schuldner als übermäßig erwiesen wird, von dem Richter, allenfalls nach
  Einvernehmung von Sachverständigen, zu mäßigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "KSchG §7"` (Justiz, 4 Treffer, alle mit Text gelesen).
* **OGH RS0120185** (`ECLI:AT:OGH0002:2005:RS0120185`, 2 Ob 85/05x; 3 Ob 231/11h): »Diese Bestimmung ist sinngemäß anzuwenden, wenn der Verbraucher zur Zahlung eines
  Reugeldes verpflichtet ist. Die Übermäßigkeit des Reugeldes hat der Verbraucher darzutun. Beachtlich ist dabei insbesondere die Relation zwischen zugesagter Summe
  einerseits und dem durch die Nichterfüllung des Vertrages dem Gläubiger wahrscheinlich drohenden oder entstandenen Schaden andererseits.« Das Modell führt die
  Übermäßigkeit als Wertung `uebermaessigErwiesen`; ist sie nicht erwiesen, bleibt das Reugeld unverändert.
* **OGH RS0125848** (`ECLI:AT:OGH0002:2010:RS0125848`, 7 Ob 78/10m, 5. 5. 2010): »Eine von Teilen der Lehre befürwortete analoge Anwendung des § 7 KSchG auf
  Nicht‑Verbrauchergeschäfte ist jedenfalls bei vorsätzlicher Nichterfüllung oder ‑ wie hier ‑ Ausübung des Reurechts durch einen Unternehmer abzulehnen.« Das Modell
  bildet das in `mildernAnwendbar` ab; die übrigen Fälle des Nicht-Verbrauchergeschäfts bleiben `offen`.
* **OGH RS0127531** (`ECLI:AT:OGH0002:2011:RS0127531`, 2 Ob 198/10x, 22. 6. 2011): Eine AGB-Klausel ‚Stornierung: Vor Vertragsbeginn durch jeden Antragsteller gegen Schadenersatz
  mindestens aber 15 % vom Basispreis möglich.‘ »erweckt den der tatsächlichen Rechtslage widersprechenden Eindruck, es müsste jedenfalls ein Schadenersatz von mindestens
  15 % vom Basispreis bezahlt werden, und ist daher unzulässig« (zu § 6 Abs 3, § 7 und § 1336 Abs 2; Klauselkontrolle, nicht modelliert).
* **OGH RS0118732** (`ECLI:AT:OGH0002:2004:RS0118732`, 1 Ob 268/03y, 10. 2. 2004): »Die richterliche Mäßigung des Reugelds als pauschalierter Entgeltanspruch nach §1168 Abs1
  erster Satz ABGB ist nicht in sinngemäßer Anwendung des §1336 Abs2 ABGB, sondern auf dem Boden der ersteren Norm zu prüfen.« Siehe Spannungen.

## Spannungen

### Mäßigung des Reugelds beim Werkvertrag: sinngemäß § 1336 Abs 2 ABGB oder nach § 1168 Abs 1 ABGB?
**Art:** Höchstgericht

**Wortlaut:** § 7 „[...] das Reugeld in sinngemäßer Anwendung des § 1336 Abs. 2 ABGB mäßigen.“ (`NOR12039270`)

**Rechtsprechung:** OGH 1 Ob 268/03y, 10. 2. 2004, RS0118732: »Die richterliche Mäßigung des Reugelds als pauschalierter Entgeltanspruch nach §1168 Abs1 erster Satz ABGB ist nicht in sinngemäßer
Anwendung des §1336 Abs2 ABGB, sondern auf dem Boden der ersteren Norm zu prüfen.«

**Modell:** Das Modell unterscheidet den Prüfungsmaßstab (`Massstab`): Für ein Reugeld, das den Entgeltanspruch nach § 1168 Abs 1 Satz 1 ABGB pauschaliert, nennt es § 1168
(`massstab_reugeld_werkvertrag`); sonst § 1336 Abs 2. Der Wortlaut des § 7 kennt die Unterscheidung nicht. Wie der Maßstab nach § 1168 im Einzelnen aussieht, steht in der Entscheidung
nicht im Rechtssatz; das Modell rechnet in beiden Fällen dieselbe Obergrenze (Betrag nie über dem vereinbarten) und entscheidet nur die Zuordnung. Zur Mitteilungspflicht bei dieser Konstellation siehe
`KSchG.Werkleistungen` (§ 27a).

## Befunde

* **Gemäßigt wird nur, was als übermäßig erwiesen ist, und nie über den vereinbarten Betrag hinaus (`nicht_erwiesen_unveraendert`, `nie_ueber_vereinbart`, `erwiesen_nie_ueber_vereinbart`).** Ist die
  Übermäßigkeit offen, ist es auch der zu zahlende Betrag (`offen_gdw`); eine später getroffene Entscheidung verändert einen schon bestimmten Betrag nicht
  (`betrag_bestimmt_bleibt`).
* **Je niedriger der Richter ansetzt, desto weniger ist zu zahlen (`niedrigerer_betrag_weniger`), bei Erwiesenheit bis auf null (`ganz_erlassen_moeglich`).**
* **Angeld: Behalten ist der empfangene, Zurückfordern der doppelte gegebene Betrag (`angeld_betrag`, § 908 ABGB); die Mäßigung gilt für beide.**
* **Anwendung auf Nicht-Verbrauchergeschäfte: bei vorsätzlicher Nichterfüllung oder Reurecht eines Unternehmers abgelehnt, sonst offen
  (`vorsatz_keine_analogie`, `reurecht_unternehmer_keine_analogie`, `verbrauchergeschaeft_immer`).**
* **Nicht-Leerheit:** `maessigung_beispiele` erreicht alle Ausgänge (nicht erwiesen, erwiesen und gemäßigt, erwiesen und voller Betrag, offen); `anwendbar_beispiele` alle drei Ausgänge der Anwendbarkeit.

**Annahmen:** (1) Der vom Richter bestimmte gemäßigte Betrag ist Eingabe (Ermessen, Parameter); das Modell berechnet ihn nicht. (2) ‚Der Verbraucher hat die Übermäßigkeit darzutun‘
(RS0120185) wird als Wertung `uebermaessigErwiesen` geführt: `nein` heißt hier „nicht erwiesen“, nicht „der Betrag ist angemessen“. (3) Der Betrag nach der Mäßigung kann null sein
(„mäßigen“; der Wortlaut des § 1336 Abs 2 ABGB sagt „zu mäßigen“, nicht „bis zu“).

## Nicht modelliert

* § 7: Wie der Richter die Übermäßigkeit bemisst (Verhältnis von Reugeld zum drohenden oder entstandenen Schaden, RS0120185), ist Ermessen und steht nur im Rechtssatz, nicht als Rechenregel.
  Ob das Angeld zu Recht einbehalten wird (§ 908 ABGB: Schuld einer Partei) ist Eingabe (`berechtigt`), ebenso, ob es sich um Angeld oder Reugeld handelt.
* Die Klauselkontrolle von Stornoklauseln (RS0127531) und die Mäßigung nach § 1336 Abs 2 ABGB außerhalb des KSchG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 KSchG, §§ 908, 909, 1336 ABGB, OGH RS0118732, RS0120185, RS0125848, RS0127531 | `erwiesen_nie_ueber_vereinbart`, `ganz_erlassen_moeglich`, `massstab_reugeld_werkvertrag`, `reurecht_unternehmer_keine_analogie`

namespace AustrianLawLean.KSchG.Angeld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Angeld (§ 908 ABGB) -/

/-- Wie das Angeld geltend gemacht wird (§ 908 ABGB). -/
inductive Geltendmachung where
  /-- Die schuldlose Partei behält das von ihr empfangene Angeld. -/
  | behalten
  /-- Die schuldlose Partei fordert den doppelten Betrag des von ihr gegebenen Angeldes zurück. -/
  | doppeltZurueckfordern
  deriving DecidableEq, Repr

/-- § 908 ABGB: Der Betrag, der aus dem Angeld geltend gemacht wird: beim Behalten das empfangene, beim Zurückfordern das Doppelte des gegebenen. -/
def angeldBetrag (g : Geltendmachung) (empfangenCent gegebenCent : Nat) : Nat :=
  match g with
  | .behalten => empfangenCent
  | .doppeltZurueckfordern => 2 * gegebenCent

/-- Befund (§ 908 ABGB): Das Zurückfordern ergibt das Doppelte des Gegebenen, das Behalten genau das Empfangene. -/
theorem angeld_betrag (e g : Nat) :
    angeldBetrag .behalten e g = e ∧ angeldBetrag .doppeltZurueckfordern e g = 2 * g := by
  simp [angeldBetrag]

/-! ## Mäßigung (§ 7 KSchG) -/

/-- Sachverhalt der Mäßigung eines Angeldes oder Reugeldes (§ 7). Alle Felder sind Pflichtfelder. -/
structure Maessigung where
  /-- Der vereinbarte oder aus dem Angeld geltend gemachte Betrag in Cent. -/
  vereinbartCent : Nat
  /-- Der Verbraucher hat die Übermäßigkeit erwiesen (RS0120185; § 1336 Abs 2 ABGB: „vom Schuldner als übermäßig erwiesen“). -/
  uebermaessigErwiesen : Wertung
  /-- Der vom Richter, wenn er mäßigt, festgesetzte Betrag in Cent (Ermessen, Annahme 1). -/
  richterBetragCent : Nat

/-- § 7 mit § 1336 Abs 2 ABGB: Der zu zahlende Betrag. `none`, solange offen ist, ob die Übermäßigkeit erwiesen ist. -/
def zuZahlen (m : Maessigung) : Option Nat :=
  match m.uebermaessigErwiesen with
  | .ja => some (min m.vereinbartCent m.richterBetragCent)
  | .nein => some m.vereinbartCent
  | .offen => none

/-- Befund (§ 7): Ist die Übermäßigkeit nicht erwiesen, bleibt der vereinbarte Betrag unverändert. -/
theorem nicht_erwiesen_unveraendert (m : Maessigung) (h : m.uebermaessigErwiesen = .nein) :
    zuZahlen m = some m.vereinbartCent := by
  simp [zuZahlen, h]

/-- Befund (§ 7): Ist sie erwiesen, wird höchstens bis zum vom Richter festgesetzten Betrag gezahlt und nie mehr als vereinbart. -/
theorem erwiesen_nie_ueber_vereinbart (m : Maessigung) (h : m.uebermaessigErwiesen = .ja) :
    zuZahlen m = some (min m.vereinbartCent m.richterBetragCent) := by
  simp [zuZahlen, h]

/-- Befund (§ 7): Der zu zahlende Betrag liegt nie über dem vereinbarten. -/
theorem nie_ueber_vereinbart (m : Maessigung) (z : Nat) (h : zuZahlen m = some z) : z ≤ m.vereinbartCent := by
  unfold zuZahlen at h
  cases hw : m.uebermaessigErwiesen <;> simp [hw] at h
  · omega
  · omega

/-- Befund (§ 7): Der Betrag ist genau dann offen, wenn die Übermäßigkeit offen ist. -/
theorem offen_gdw (m : Maessigung) : zuZahlen m = none ↔ m.uebermaessigErwiesen = .offen := by
  unfold zuZahlen
  cases hw : m.uebermaessigErwiesen <;> simp

/-- Befund (§ 7): Setzt der Richter weniger an, ist weniger zu zahlen (nie mehr), sofern die Übermäßigkeit erwiesen ist. -/
theorem niedrigerer_betrag_weniger (v r r' : Nat) (h : r ≤ r') :
    zuZahlen ⟨v, .ja, r⟩ ≤ zuZahlen ⟨v, .ja, r'⟩ := by
  simp only [zuZahlen]
  show some (min v r) ≤ some (min v r')
  exact Option.some_le_some.mpr (by omega)

/-- Befund (§ 7): Das Reugeld kann auch ganz erlassen werden (Annahme 3: der richterlich festgesetzte Betrag null). -/
theorem ganz_erlassen_moeglich (v : Nat) : zuZahlen ⟨v, .ja, 0⟩ = some 0 := by
  simp [zuZahlen]

/-- Satz (Monotonie): Ein schon bestimmter Betrag bleibt, wenn man die Wertung entscheidet. -/
theorem betrag_bestimmt_bleibt (v r z : Nat) (w w' : Wertung) (hw : w ⊑ w') (h : zuZahlen ⟨v, w, r⟩ = some z) :
    zuZahlen ⟨v, w', r⟩ = some z := by
  cases w <;> cases w' <;> simp_all [zuZahlen, Verfeinert]

/-- Beispiele (alle Ausgänge): Vereinbart sind 1 000 Euro (100 000 Cent), der Richter setzt 400 Euro an: Nicht erwiesen: 1 000 Euro. Erwiesen: 400 Euro. Setzt
    der Richter 1 500 Euro an: 1 000 Euro (nie mehr als vereinbart). Offen: offen. -/
theorem maessigung_beispiele :
    zuZahlen ⟨100000, .nein, 40000⟩ = some 100000 ∧ zuZahlen ⟨100000, .ja, 40000⟩ = some 40000 ∧
    zuZahlen ⟨100000, .ja, 150000⟩ = some 100000 ∧ zuZahlen ⟨100000, .offen, 40000⟩ = none := by
  decide

/-! ## Prüfungsmaßstab beim Reugeld im Werkvertrag (OGH RS0118732) -/

/-- Nach welcher Norm das Reugeld auf Übermäßigkeit zu prüfen ist. -/
inductive Massstab where
  /-- Sinngemäß § 1336 Abs 2 ABGB (Wortlaut des § 7). -/
  | paragraph1336
  /-- § 1168 Abs 1 Satz 1 ABGB (Rechtsprechung, wenn das Reugeld den Entgeltanspruch pauschaliert). -/
  | paragraph1168
  deriving DecidableEq, Repr

/-- Der Maßstab nach RS0118732: ein Reugeld als Pauschalierung des Entgeltanspruchs nach § 1168 Abs 1 Satz 1 ABGB wird auf dem Boden dieser Norm geprüft. -/
def massstab (reugeldPauschaliertEntgeltAnspruch1168 : Bool) : Massstab :=
  if reugeldPauschaliertEntgeltAnspruch1168 then .paragraph1168 else .paragraph1336

/-- Rechtsprechungssatz (RS0118732): Beim pauschalierten Entgeltanspruch nach § 1168 gilt § 1168, nicht § 1336 Abs 2; sonst bleibt es beim Wortlaut des § 7. Der
    Wortlaut allein ergäbe in beiden Fällen § 1336 Abs 2. -/
theorem massstab_reugeld_werkvertrag :
    massstab true = .paragraph1168 ∧ massstab false = .paragraph1336 ∧ massstab true ≠ Massstab.paragraph1336 := by
  decide

/-! ## Nicht-Verbrauchergeschäfte (OGH RS0125848) -/

/-- Findet § 7 Anwendung? `ja` im Verbrauchergeschäft; im Geschäft zwischen Unternehmern nach RS0125848 `nein` bei vorsätzlicher Nichterfüllung oder bei Ausübung des
    Reurechts durch einen Unternehmer, sonst `offen` (die Entscheidung nennt Teile der Lehre, die die Analogie befürworten, und lehnt sie nur „jedenfalls“ in
    diesen Fällen ab). -/
def mildernAnwendbar (verbrauchergeschaeft vorsaetzlicheNichterfuellung reurechtDurchUnternehmer : Bool) : Wertung :=
  if verbrauchergeschaeft then .ja
  else if vorsaetzlicheNichterfuellung || reurechtDurchUnternehmer then .nein
  else .offen

/-- Rechtsprechungssatz (RS0125848): Bei vorsätzlicher Nichterfüllung wird die Analogie abgelehnt. -/
theorem vorsatz_keine_analogie (r : Bool) : mildernAnwendbar false true r = .nein := by
  simp [mildernAnwendbar]

/-- Rechtsprechungssatz (RS0125848): Bei Ausübung des Reurechts durch einen Unternehmer wird die Analogie abgelehnt. -/
theorem reurecht_unternehmer_keine_analogie (v : Bool) : mildernAnwendbar false v true = .nein := by
  simp [mildernAnwendbar]

/-- Befund (§ 7): Im Verbrauchergeschäft ist § 7 anwendbar, was auch immer sonst vorliegt. -/
theorem verbrauchergeschaeft_immer (v r : Bool) : mildernAnwendbar true v r = .ja := by
  simp [mildernAnwendbar]

/-- Beispiele (alle Ausgänge): Verbrauchergeschäft: ja. Unternehmer mit Vorsatz oder Reurecht: nein. Unternehmer ohne beides: offen. -/
theorem anwendbar_beispiele :
    mildernAnwendbar true false false = .ja ∧ mildernAnwendbar false true false = .nein ∧
    mildernAnwendbar false false true = .nein ∧ mildernAnwendbar false false false = .offen := by
  decide

end AustrianLawLean.KSchG.Angeld
