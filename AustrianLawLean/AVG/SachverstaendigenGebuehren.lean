import AustrianLawLean.Grundlagen.Wertung

/-!
# Gebühren der nichtamtlichen Sachverständigen und Dolmetscher (§§ 53a, 53b AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 53a (`NOR40154650`), § 53b (`NOR40154652`).
Die Beiziehung und Ablehnung der Sachverständigen steht in `AVG.Sachverstaendige`; der Dolmetscher im Ermittlungsverfahren (§ 39a) in `AVG.ZweckGangErmittlungsverfahrens`.

Zitate:
* **§ 53a AVG:**
  * § 53a Abs 1 Satz 1: „Nichtamtliche Sachverständige haben für ihre Tätigkeit im Verfahren Anspruch auf Gebühren, die durch Verordnung der Bundesregierung in Pauschalbeträgen (nach Tarifen) festzusetzen sind.“
  * § 53a Abs 1 Satz 2: „Soweit keine solchen Pauschalbeträge (Tarife) festgesetzt sind, sind auf den Umfang der Gebühr die §§ 24 bis 37, 43 bis 49 und 51 des Gebührenanspruchsgesetzes – GebAG, BGBl. Nr. 136/1975, sinngemäß anzuwenden.“
  * § 53a Abs 1 Satz 3: „Die Gebühr ist gemäß § 38 des Gebührenanspruchsgesetzes 1975 bei der Behörde geltend zu machen, die den Sachverständigen herangezogen hat.“
  * § 53a Abs 2 Satz 1: „Die Gebühr ist von der Behörde, die den Sachverständigen herangezogen hat, mit Bescheid zu bestimmen.“
  * § 53a Abs 2 Satz 2: „Vor der Gebührenbestimmung kann der Sachverständige aufgefordert werden, sich über Umstände, die für die Gebührenberechnung bedeutsam sind, zu äußern und, unter Setzung einer bestimmten Frist, noch fehlende Bestätigungen vorzulegen.“
  * § 53a Abs 2 Satz 3: „Die Gebührenbeträge sind auf volle 10 Cent aufzurunden.“
  * § 53a Abs 3 Satz 1: „Die Gebühr ist dem nichtamtlichen Sachverständigen kostenfrei zu zahlen.“
  * § 53a Abs 3 Satz 2: „Bestimmt die Behörde eine höhere Gebühr, als dem nichtamtlichen Sachverständigen gezahlt wurde, so ist der Mehrbetrag dem nichtamtlichen Sachverständigen kostenfrei nachzuzahlen.“
  * § 53a Abs 3 Satz 3: „Bestimmt die Behörde eine niedrigere Gebühr oder übersteigt der dem nichtamtlichen Sachverständigen gezahlte Vorschuss die von ihr bestimmte Gebühr, so ist der nichtamtliche Sachverständige zur Rückzahlung des zu viel gezahlten Betrages zu verpflichten.“
* **§ 53b AVG:**
  * § 53b Satz 1: „Nichtamtliche Dolmetscher haben für ihre Tätigkeit im Verfahren Anspruch auf Gebühren, die durch Verordnung der Bundesregierung in Pauschalbeträgen (nach Tarifen) festzusetzen sind.“
  * § 53b Satz 2: „Soweit keine solchen Pauschalbeträge (Tarife) festgesetzt sind, sind auf den Umfang der Gebühr die §§ 24 bis 34, 36 und 37 Abs. 2 des Gebührenanspruchsgesetzes – GebAG, BGBl. Nr. 136/1975, mit den in § 53 Abs. 1 GebAG genannten Besonderheiten und § 54 GebAG sinngemäß anzuwenden.“
  * § 53b Satz 3: „Unter nichtamtlichen Dolmetschern im Sinne dieses Bundesgesetzes sind auch die nichtamtlichen Übersetzer zu verstehen.“
  * § 53b Satz 4: „§ 53a Abs. 1 letzter Satz und Abs. 2 und 3 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 53a (1 Treffer), § 53b (0 Treffer; das heißt nur, dass unter „AVG §53b“ im RIS (Justiz) nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.
* **§ 53a, nicht umgesetzt:** RS0049483 (OGH 16Os19/91, 4. 2. 1992): »Diesfalls sind die Gebühren der Dolmetscher gemäß Art V EGVG in Verbindung mit § 24 VStG und § 53 a AVG in sinngemäßer Anwendung des GebAG durch die zuständigen Organe der Gemeinde zu bestimmen und auszuzahlen sowie vom Gericht auf deren Verlangen zu refundieren.« Der Rechtssatz betrifft Dolmetscher einer Gemeindepolizei im Dienst der Strafjustiz (Aufwandsverteilung zwischen Bund und Gemeinde); GebAG, EGVG und VStG sind nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Aufrunden (`aufrunden_grenzen`, `aufrunden_vielfaches`, `aufrunden_nie_kleiner`, `aufrunden_hoechstens_neun`):** Die Gebühr ist auf volle 10 Cent aufzurunden: ein Vielfaches von 10, nie niedriger, höchstens neun Cent höher.
* **Ausgleich (`ausgleich_nachzahlung`, `ausgleich_rueckzahlung`, `ausgleich_summe`):** Eine höhere bestimmte Gebühr führt zur Nachzahlung des Mehrbetrags, eine niedrigere oder ein übersteigender Vorschuss zur Rückzahlung des Zuviel; bei Gleichheit nichts.
* **Anspruch (`anspruch_nichtamtliche`):** Nichtamtliche Sachverständige, Dolmetscher und Übersetzer haben Anspruch; für amtliche Personen sagen die beiden Paragraphen nichts.
* **Dolmetscher (`dolmetscher_wie_sachverstaendiger`):** Aufrunden und Ausgleich gelten für Dolmetscher und Übersetzer sinngemäß.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob „volle 10 Cent“ aufrunden heißt, dass ein Betrag, der schon ein Vielfaches von 10 Cent ist, unverändert bleibt, sagt der Text nicht ausdrücklich; das Modell lässt ihn unverändert (`aufrunden_grenzen`).
* Ob der Ausgleich nach Abs 3 für Beträge auf ganze Cent gerundete Gebühren oder vor der Rundung gilt, ist nicht geregelt; das Modell vergleicht die nach Abs 2 Satz 3 aufgerundete Gebühr mit dem Gezahlten.

**Annahmen:**
* Beträge sind ganze Cent. Die Höhe der Gebühr nach Tarif oder GebAG ist eine Eingabe des Aufrufers (nicht modelliert).

## Nicht modelliert

* @nicht-modelliert p53a/abs1/satz2: Verweis auf §§ 24 bis 37, 43 bis 49 und 51 des Gebührenanspruchsgesetzes (GebAG); das GebAG ist nicht modelliert, die Höhe der Gebühr ist daher eine Eingabe.
* @nicht-modelliert p53a/abs1/satz3: Verweis auf § 38 GebAG (Geltendmachung bei der Behörde); das GebAG ist nicht modelliert, eine Frist wird hier nicht aus dem Gedächtnis angegeben.
* @nicht-modelliert p53a/abs2/satz1: Die Gebühr wird mit Bescheid bestimmt, eine Formvorschrift ohne Rechenregel.
* @nicht-modelliert p53a/abs2/satz2: Befugnis der Behörde, vor der Bestimmung zur Äußerung aufzufordern, im Ermessen.
* @nicht-modelliert p53a/abs3/satz1: Die Gebühr ist kostenfrei zu zahlen (Ausschluss von Abzügen), ein Merkmal ohne Betrag.
* @nicht-modelliert p53a/abs3/satz4: Anmerkung zur Aufhebung des früheren Abs 4 durch BGBl. I Nr. 33/2013, kein Normtext mit Rechtsfolge.
* @nicht-modelliert p53b/t1/satz2: Verweis auf §§ 24 bis 34, 36 und 37 Abs 2 sowie § 54 GebAG; das GebAG ist nicht modelliert.
* Die Verordnung der Bundesregierung über die Pauschalbeträge (Tarife), die Gebührenarten im Einzelnen und die Vorschüsse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53a, 53b AVG (Gebühren der nichtamtlichen Sachverständigen und Dolmetscher: Aufrunden auf 10 Cent, Nach- und Rückzahlung) | `aufrunden_grenzen`, `aufrunden_vielfaches`, `ausgleich_summe`, `dolmetscher_wie_sachverstaendiger`

namespace AustrianLawLean.AVG.SachverstaendigenGebuehren

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wer eine Gebühr nach §§ 53a, 53b beanspruchen kann. -/
inductive Person where
  /-- Nichtamtlicher Sachverständiger (§ 53a). -/
  | nichtamtlicherSachverstaendiger
  /-- Nichtamtlicher Dolmetscher (§ 53b Satz 1). -/
  | nichtamtlicherDolmetscher
  /-- Nichtamtlicher Übersetzer (§ 53b Satz 3: gilt als Dolmetscher). -/
  | nichtamtlicherUebersetzer
  /-- Amtliche Person: von diesen Paragraphen nicht erfasst. -/
  | amtlich
  deriving DecidableEq, Repr

/-- §§ 53a Abs 1 Satz 1 und 53b Satz 1 und 3: Nichtamtliche Sachverständige, Dolmetscher und Übersetzer haben Anspruch auf
    Gebühren. Für amtliche Personen sagen die Paragraphen nichts: offen.
    @key p53a/abs1/satz1, p53b/t1/satz1, p53b/t1/satz3 -/
def Person.anspruch : Person → Wertung
  | .amtlich => offen
  | _ => ja

/-- § 53a Abs 2 Satz 3: Gebührenbeträge sind auf volle 10 Cent aufzurunden. Beträge in ganzen Cent. -/
def aufrunden10 (cent : Nat) : Nat := (cent + 9) / 10 * 10

/-- Die Gebühr wird aufgerundet bestimmt (§ 53a Abs 2 Satz 3, für Dolmetscher und Übersetzer sinngemäß nach § 53b Satz 4).
    @key p53a/abs2/satz3, p53b/t1/satz4 -/
def bestimmteGebuehr (berechnetCent : Nat) : Nat := aufrunden10 berechnetCent

/-- Der Ausgleich zwischen bestimmter und gezahlter Gebühr. -/
inductive Ausgleich where
  /-- Bestimmte und gezahlte Gebühr sind gleich. -/
  | keiner
  /-- Der Mehrbetrag ist kostenfrei nachzuzahlen. -/
  | nachzahlung (cent : Nat)
  /-- Der zu viel gezahlte Betrag ist zurückzuzahlen. -/
  | rueckzahlung (cent : Nat)
  deriving DecidableEq, Repr

/-- § 53a Abs 3 Satz 2 und 3 (für Dolmetscher und Übersetzer sinngemäß nach § 53b Satz 4): Eine höhere Gebühr, als gezahlt wurde,
    führt zur Nachzahlung des Mehrbetrags; eine niedrigere Gebühr oder ein Vorschuss, der sie übersteigt, zur Rückzahlung.
    @key p53a/abs3/satz2, p53a/abs3/satz3, p53b/t1/satz4 -/
def ausgleich (bestimmtCent gezahltCent : Nat) : Ausgleich :=
  if gezahltCent < bestimmtCent then .nachzahlung (bestimmtCent - gezahltCent)
  else if bestimmtCent < gezahltCent then .rueckzahlung (gezahltCent - bestimmtCent)
  else .keiner

/-- Aufrunden an den Grenzen: 0 bleibt 0, 1 bis 10 wird 10, 11 wird 20, ein Vielfaches von 10 bleibt unverändert. -/
theorem aufrunden_grenzen :
    aufrunden10 0 = 0 ∧ aufrunden10 1 = 10 ∧ aufrunden10 9 = 10 ∧ aufrunden10 10 = 10 ∧ aufrunden10 11 = 20 ∧
    aufrunden10 12345 = 12350 := by decide

/-- Das Ergebnis ist ein Vielfaches von 10 Cent. -/
theorem aufrunden_vielfaches (c : Nat) : aufrunden10 c % 10 = 0 := by
  unfold aufrunden10; omega

/-- Aufrunden macht nie niedriger. -/
theorem aufrunden_nie_kleiner (c : Nat) : c ≤ aufrunden10 c := by
  unfold aufrunden10; omega

/-- Aufrunden erhöht höchstens um neun Cent. -/
theorem aufrunden_hoechstens_neun (c : Nat) : aufrunden10 c ≤ c + 9 := by
  unfold aufrunden10; omega

theorem ausgleich_nachzahlung : ausgleich 1000 400 = .nachzahlung 600 ∧ ausgleich 1000 999 = .nachzahlung 1 := by decide

theorem ausgleich_rueckzahlung : ausgleich 400 1000 = .rueckzahlung 600 ∧ ausgleich 999 1000 = .rueckzahlung 1 := by decide

/-- Bei gleichen Beträgen kein Ausgleich. -/
theorem ausgleich_gleich : ausgleich 1000 1000 = .keiner ∧ ausgleich 0 0 = .keiner := by decide

/-- Der Ausgleich führt immer zur bestimmten Gebühr: Gezahlt plus Nachzahlung oder minus Rückzahlung ist die bestimmte Gebühr. -/
theorem ausgleich_summe (b g : Nat) :
    (∀ n, ausgleich b g = .nachzahlung n → g + n = b) ∧ (∀ n, ausgleich b g = .rueckzahlung n → g = b + n) ∧
    (ausgleich b g = .keiner → g = b) := by
  rcases Nat.lt_trichotomy g b with h | h | h
  · have e : ausgleich b g = .nachzahlung (b - g) := by simp [ausgleich, h]
    rw [e]
    refine ⟨fun n hn => ?_, fun n hn => ?_, fun hn => ?_⟩
    · injection hn with hn; omega
    · cases hn
    · cases hn
  · have e : ausgleich b g = .keiner := by simp [ausgleich, h]
    rw [e]
    refine ⟨fun n hn => ?_, fun n hn => ?_, fun _ => ?_⟩
    · cases hn
    · cases hn
    · omega
  · have e : ausgleich b g = .rueckzahlung (g - b) := by simp [ausgleich, h, Nat.not_lt_of_gt h]
    rw [e]
    refine ⟨fun n hn => ?_, fun n hn => ?_, fun hn => ?_⟩
    · cases hn
    · injection hn with hn; omega
    · cases hn

theorem anspruch_nichtamtliche :
    Person.nichtamtlicherSachverstaendiger.anspruch = ja ∧ Person.nichtamtlicherDolmetscher.anspruch = ja ∧
    Person.nichtamtlicherUebersetzer.anspruch = ja ∧ Person.amtlich.anspruch = offen := by decide

/-- Für Dolmetscher und Übersetzer gelten Aufrunden und Ausgleich wie für Sachverständige (§ 53b Satz 4): Es ist dieselbe Rechnung. -/
theorem dolmetscher_wie_sachverstaendiger :
    bestimmteGebuehr 12341 = 12350 ∧ ausgleich (bestimmteGebuehr 12341) 12000 = .nachzahlung 350 ∧
    ausgleich (bestimmteGebuehr 12341) 13000 = .rueckzahlung 650 := by decide

end AustrianLawLean.AVG.SachverstaendigenGebuehren
