import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.GesbRBeteiligung

/-!
# Gesellschaft bürgerlichen Rechts: Aufwendungsersatz, Treuepflichten, Durchsetzung (§§ 1185 bis 1188 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1185 (`NOR40165232`, „Ersatz für Aufwendungen und Verluste, Herausgabepflicht“), § 1186 (`NOR40165233`, „Mitwirkung, Interessenwahrung und Gleichbehandlung“),
§ 1187 (`NOR40165234`, „Verbot schädlicher Nebengeschäfte“), § 1188 (`NOR40165235`, „Durchsetzung von Gesellschaftsansprüchen“). Zum Anteil siehe
`ABGB.GesbRBeteiligung`, zu Geschäftsführung und Haftung `ABGB.Gesellschaft`.

Zitate:
* **§ 1185 ABGB:** „(1) Macht der Gesellschafter in den Gesellschaftsangelegenheiten Aufwendungen, die er den Umständen nach für erforderlich halten darf, oder erleidet er unmittelbar durch seine Geschäftsführung oder aus Gefahren, die mit ihr untrennbar verbunden sind, Verluste in seinem sonstigen Vermögen, so sind ihm, wenn er nicht sogleich Ersatz aus dem Gesellschaftsvermögen erhält, die übrigen Gesellschafter entsprechend ihrem Anteil zum Ersatz verpflichtet. Aufgewendetes Geld ist von der Zeit der Aufwendungen an zu verzinsen. (2) Für die Aufwendungen, die zur Erledigung der Gesellschaftsangelegenheiten nötig sind und nicht aus dem Gesellschaftsvermögen getragen werden können, kann ein Gesellschafter von den übrigen Gesellschaftern entsprechend ihrem Anteil verhältnismäßig einen Vorschuss verlangen. (3) Ein Gesellschafter hat alles, was er zur Führung der Geschäfte erhält und was er aus der Geschäftsführung erlangt, an das Gesellschaftsvermögen abzuführen.“
* **§ 1186 ABGB:** „(1) Die Gesellschafter haben an der gesellschaftlichen Willensbildung und den zu treffenden Maßnahmen nach Kräften und mit gebotener Sorgfalt mitzuwirken, den Gesellschaftszweck redlich zu fördern und alles zu unterlassen, was den Gesellschaftsinteressen schadet. (2) Die Gesellschafter sind unter gleichen Voraussetzungen gleich zu behandeln.“
* **§ 1187 ABGB:** „Die Gesellschafter dürfen kein der Gesellschaft schädliches Nebengeschäft unternehmen. Für unternehmerisch tätige Gesellschaften gelten überdies die unternehmensrechtlichen Vorschriften über Wettbewerbsverbote und deren Rechtsfolgen.“
* **§ 1188 ABGB:** „Die Erfüllung gesellschaftsbezogener Verpflichtungen eines Gesellschafters kann von jedem Gesellschafter zugunsten aller Gesellschafter gemeinsam eingefordert werden. Davon abweichende Vereinbarungen sind unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1185 (3 Treffer, alle gelesen), § 1186 (7 Treffer, alle gelesen), § 1187 (1 Treffer, gelesen),
§ 1188 (23 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen 13 Treffer zu § 1188, VwGH und VfGH.
* **§ 1188, OGH RS0131121** (`ECLI:AT:OGH0002:2016:RS0131121`): »Seit dem 1.1.2015 ordnet § 1188 ABGB nF an, dass die Erfüllung gesellschaftsbezogener Verpflichtungen eines Gesellschafters von jedem
  Gesellschafter zugunsten aller Gesellschafter gemeinsam eingefordert werden kann. Davon abweichende Vereinbarungen sind unwirksam. Mit § 1188 ABGB nF sollte das im Personengesellschaftsrecht
  anerkannte Rechtsinstitut der actio pro socio ausdrücklich für die Gesellschaft bürgerlichen Rechts kodifiziert werden.« Das gibt den Wortlaut wieder. **RS0113443**
  (`ECLI:AT:OGH0002:2000:RS0113443`): Ein Gesellschafter der Gesellschaft bürgerlichen Rechts könne Ansprüche der Gesellschaft gegen einen einzelnen Gesellschafter mit actio pro socio im eigenen
  Namen geltend machen und, mangels eigener Rechtspersönlichkeit, »Leistung an alle Gesellschafter verlangen«; der Rechtssatz ist zum alten Text ergangen, sein Ergebnis deckt sich mit dem heutigen Wortlaut.
* **§ 1188, OGH RS0061578** (`ECLI:AT:OGH0002:1983:RS0061578`, abgefragt unter § 1188, Normen auch HGB §§ 109, 124, 161): »Die Leistung an sich selbst kann von einem Gesellschafter ausnahmsweise gefordert
  werden, wenn und soweit dies bei der aufgelösten Gesellschaft die Auseinandersetzung vorwegnimmt […]«. Er betrifft nach den genannten Normen Personenhandelsgesellschaften und ist zum alten Text ergangen;
  das Modell führt die Ausnahme nicht (siehe Wortlautfragen).
* **§ 1187:** **OGH RS0022128** (`ECLI:AT:OGH0002:1987:RS0022128`, abgefragt unter § 1186): »Die Verletzung des Verbotes, ein schädliches Nebengeschäft zu unternehmen, begründet einen Anspruch der
  Gesellschaft bzw der Mitgesellschafter auf Unterlassung und bei Verschulden auf Schadenersatz. Jedenfalls verboten sind solche Geschäfte, durch die der Zweck der Gesellschaft beeinträchtigt wird.« Der Rechtssatz
  nennt als Norm § 1186 in der alten Zählung; sein Gegenstand ist der heutige § 1187 Satz 1 (**Analogie**, nicht modelliert). **RS0106066** (`ECLI:AT:OGH0002:1996:RS0106066`): Aus dem Verbot folge kein
  Konkurrenzverbot nach Auflösung ohne Vereinbarung.
* **Gelesen, nicht modelliert:** **RS0131122** (`ECLI:AT:OGH0002:2016:RS0131122`, auch § 838a, § 1190): Ein vertraglicher Anspruch eines Gesellschafters gegen einen anderen Gesellschafter einer GesbR neu gehört nicht ins Außerstreitverfahren; eine analoge Anwendung des § 838a scheidet mangels Lücke aus (Verfahrensrecht).
* **Keine Übernahme:** RS0022357 (Dienst- oder Werkvertrag mit der Gesellschaft), RS0038614 (Schischule, Lehrbewilligung), RS0015534 (Erbengemeinschaft), RS0022304 (Abtretung von
  Ansprüchen), RS0015633 (Veräußerung des Unternehmens), RS0025970 (ideelle Zwecke) und die übrigen Rechtssätze zu § 1188 (Gütergemeinschaft, Miteigentum, Rücktritt, Ausschließung) betreffen andere
  Gegenstände oder die frühere Fassung.

## Befunde

* **§ 1185 Abs 1: Wie die übrigen Gesellschafter den Aufwand tragen, hängt an einer Wortlautfrage; die beiden Lesarten weichen genau dann ab, wenn der Aufwendende selbst beteiligt ist
  (`lesarten_gleich_ohne_eigenen_anteil`, `eigener_anteil_hoechstens_alles_auf_uebrige`, `uebrige_tragen_hoechstens_aufwand`, `ersatz_beispiele`).**
* **§ 1185 Abs 1: Nur der noch nicht aus dem Gesellschaftsvermögen ersetzte Aufwand ist von den übrigen zu ersetzen (`restaufwand_voll_ersetzt`, `restaufwand_hoechstens_aufwand`).**
* **§ 1185 Abs 3: Abzuführen ist alles Erhaltene und alles Erlangte, mindestens das Erlangte (`abfuehrung_mindestens_erlangtes`).**
* **§ 1186 Abs 2: Wer unter gleichen Voraussetzungen gleich behandelt wurde, ist nicht benachteiligt (`gleichbehandlung_gewahrt_nie_verletzt`, `gleichbehandlung_beispiele`).**
* **§ 1187: Ein schädliches Nebengeschäft ist verboten; bei unternehmerisch tätigen Gesellschaften kommt das unternehmensrechtliche Wettbewerbsverbot hinzu (`ohne_unternehmen_nur_schaedlich`,
  `schaedlich_immer_verboten`, `nebengeschaeft_beispiele`).**
* **§ 1188: Der Empfänger der Leistung ist die Gesamtheit der Gesellschafter, gleich was vereinbart wird (`leistungsempfaenger_unabdingbar`).**

**Annahmen:** (1) Beträge in ganzen Cent. (2) Der Anteil eines Gesellschafters am Aufwand folgt der Beteiligung (§ 1185 Abs 1 Satz 1 „entsprechend ihrem Anteil“), abgerundet (siehe `ABGB.GesbRBeteiligung`). (3) Ob der
Aufwand „den Umständen nach für erforderlich“ gehalten werden durfte, ob ein Nebengeschäft schädlich ist und ob gleiche Voraussetzungen vorliegen, sind Wertungen (`ja`, `nein`, `offen`).

## Nicht modelliert

* **Wortlautfragen ohne gesicherten Rechtssatz zum heutigen Text:**
  * § 1185 Abs 1 Satz 1 sagt, die „übrigen Gesellschafter“ seien „entsprechend ihrem Anteil“ zum Ersatz verpflichtet. Ob der Aufwendende seinen eigenen Anteil selbst trägt (jeder Übrige zahlt seinen Anteil am Ganzen) oder
    der ganze Aufwand auf die Übrigen im Verhältnis ihrer Anteile verteilt wird, sagt der Wortlaut nicht; beide Lesarten sind geführt (`Lesart1185`).
  * § 1188 Satz 1 verlangt Leistung „zugunsten aller Gesellschafter gemeinsam“; ob in der aufgelösten Gesellschaft ausnahmsweise Leistung an den klagenden Gesellschafter selbst möglich ist, ist im gelesenen
    Rechtssatz (RS0061578) für Personenhandelsgesellschaften angesprochen und im Modell nicht abgebildet.
  * § 1187 Satz 2 verweist auf „unternehmensrechtlichen Vorschriften über Wettbewerbsverbote und deren Rechtsfolgen“; das Modell nimmt ihr Ergebnis als Eingabe.
* Die Verzinsung des Aufwands „von der Zeit der Aufwendungen an“ (§ 1185 Abs 1 Satz 2; wie § 1183 in `ABGB.GesbRBeteiligung`), der Vorschuss nach § 1185 Abs 2 (rechnet wie Abs 1), Verluste durch die Geschäftsführung (§ 1185 Abs 1 Satz 1), die Mitwirkungs- und Sorgfaltspflichten nach § 1186 Abs 1 als Maßstab, die Rechtsfolgen der Verletzung des § 1187 (Unterlassung, Schadenersatz; siehe oben), Prozessführung nach § 1188.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1185 bis 1188 ABGB, OGH RS0131121 | `uebrige_tragen_hoechstens_aufwand`, `restaufwand_hoechstens_aufwand`, `lesarten_gleich_ohne_eigenen_anteil`, `schaedlich_immer_verboten`, `leistungsempfaenger_unabdingbar`

namespace AustrianLawLean.ABGB.GesbRPflichten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.GesbRBeteiligung (anteilsbetrag teile_zusammen_hoechstens_ganzes)

/-! ## Aufwendungsersatz und Herausgabe (§ 1185) -/

/-- Lesarten zu § 1185 Abs 1 Satz 1 („die übrigen Gesellschafter entsprechend ihrem Anteil zum Ersatz verpflichtet“). -/
inductive Lesart1185 where
  /-- Jeder Übrige trägt seinen Anteil am Ganzen; den Anteil des Aufwendenden trägt dieser selbst. -/
  | eigenerAnteilBleibt
  /-- Der ganze Aufwand wird auf die Übrigen im Verhältnis ihrer Anteile verteilt. -/
  | gesamtAufDieUebrigen
  deriving DecidableEq, Repr

/-- § 1185 Abs 1 Satz 1 und Abs 2: Betrag, den ein übriger Gesellschafter (Anteil `anteilJ`) von einem Aufwand (`aufwand`) des Gesellschafters mit dem Anteil `anteilAufwender` zu ersetzen hat; `gesamt`: Summe aller Anteile. -/
def ersatzpflicht (l : Lesart1185) (aufwand anteilAufwender anteilJ gesamt : Nat) : Nat :=
  match l with
  | .eigenerAnteilBleibt => anteilsbetrag aufwand anteilJ gesamt
  | .gesamtAufDieUebrigen => anteilsbetrag aufwand anteilJ (gesamt - anteilAufwender)

/-- § 1185 Abs 1 Satz 1: Nur was der Gesellschafter „nicht sogleich“ aus dem Gesellschaftsvermögen ersetzt erhält, ist von den übrigen zu ersetzen. -/
def restaufwand (aufwand ersatzAusGesellschaftsvermoegen : Nat) : Nat := aufwand - ersatzAusGesellschaftsvermoegen

/-- § 1185 Abs 1: Ein Anspruch auf Ersatz besteht nur für einen Aufwand, den der Gesellschafter den Umständen nach für erforderlich halten durfte, und nur für den Rest. -/
def ersatzAnspruch (erforderlich : Wertung) (rest : Nat) : Wertung :=
  if rest = 0 then .nein else erforderlich

/-- § 1185 Abs 3: Der Gesellschafter hat alles, was er zur Führung der Geschäfte erhält und was er aus der Geschäftsführung erlangt, an das Gesellschaftsvermögen abzuführen. -/
def abzufuehren (erhalten erlangt : Nat) : Nat := erhalten + erlangt

/-- **Befund (§ 1185 Abs 1):** Hat der Aufwendende keinen Anteil, rechnen beide Lesarten gleich. -/
theorem lesarten_gleich_ohne_eigenen_anteil (aufwand j gesamt : Nat) :
    ersatzpflicht .eigenerAnteilBleibt aufwand 0 j gesamt = ersatzpflicht .gesamtAufDieUebrigen aufwand 0 j gesamt := by
  simp [ersatzpflicht]

/-- **Befund (§ 1185 Abs 1):** Trägt der Aufwendende seinen Anteil selbst, zahlt jeder Übrige höchstens so viel wie bei Verteilung des ganzen Aufwands auf die Übrigen. -/
theorem eigener_anteil_hoechstens_alles_auf_uebrige (aufwand aw j gesamt : Nat) (h : j + aw ≤ gesamt) :
    ersatzpflicht .eigenerAnteilBleibt aufwand aw j gesamt ≤ ersatzpflicht .gesamtAufDieUebrigen aufwand aw j gesamt := by
  simp only [ersatzpflicht, anteilsbetrag]
  rcases Nat.eq_zero_or_pos (gesamt - aw) with h0 | h0
  · have : j = 0 := by omega
    simp [this]
  · exact Nat.div_le_div_left (by omega) h0

/-- **Befund (§ 1185 Abs 1):** Bei Verteilung auf die Übrigen (zwei Übrige, die zusammen alle übrigen Anteile halten) zahlen sie zusammen höchstens den Aufwand. -/
theorem uebrige_tragen_hoechstens_aufwand (aufwand aw j k : Nat) :
    ersatzpflicht .gesamtAufDieUebrigen aufwand aw j (aw + j + k) + ersatzpflicht .gesamtAufDieUebrigen aufwand aw k (aw + j + k) ≤ aufwand := by
  simp only [ersatzpflicht]
  have h : aw + j + k - aw = j + k := by omega
  rw [h]
  exact teile_zusammen_hoechstens_ganzes aufwand j k

/-- Beispiele (Grenzen, beide Lesarten): Aufwand 100 Euro (10 000 Cent), Anteile: Aufwendender 50, ein Übriger 50 (gesamt 100): nach der ersten Lesart zahlt der Übrige 5 000 Cent, nach der zweiten
10 000 Cent; ohne Anteil des Aufwendenden (0, Übriger 100, gesamt 100) in beiden 10 000 Cent. -/
theorem ersatz_beispiele :
    ersatzpflicht .eigenerAnteilBleibt 10000 50 50 100 = 5000 ∧ ersatzpflicht .gesamtAufDieUebrigen 10000 50 50 100 = 10000 ∧
    ersatzpflicht .eigenerAnteilBleibt 10000 0 100 100 = 10000 ∧ ersatzpflicht .gesamtAufDieUebrigen 10000 0 100 100 = 10000 := by
  decide

/-- **Befund (§ 1185 Abs 1 Satz 1):** Wurde der Aufwand voll aus dem Gesellschaftsvermögen ersetzt, bleibt nichts zu ersetzen und es besteht kein Ersatzanspruch gegen die übrigen Gesellschafter. -/
theorem restaufwand_voll_ersetzt (aufwand ersatz : Nat) (h : aufwand ≤ ersatz) (w : Wertung) :
    restaufwand aufwand ersatz = 0 ∧ ersatzAnspruch w (restaufwand aufwand ersatz) = .nein := by
  have h0 : aufwand - ersatz = 0 := by omega
  simp [restaufwand, ersatzAnspruch, h0]

/-- **Befund (§ 1185 Abs 1 Satz 1):** Der Rest ist nie mehr als der Aufwand, und bei teilweisem Ersatz ist er genau die Differenz. -/
theorem restaufwand_hoechstens_aufwand (aufwand ersatz : Nat) : restaufwand aufwand ersatz ≤ aufwand := by
  unfold restaufwand
  omega

/-- **Befund (§ 1185 Abs 3):** Abzuführen ist mindestens das Erlangte. -/
theorem abfuehrung_mindestens_erlangtes (erhalten erlangt : Nat) : erlangt ≤ abzufuehren erhalten erlangt := by
  unfold abzufuehren
  omega

/-- Beispiele: Ersatzanspruch bei bleibendem Rest und erforderlichem Aufwand; offene Erforderlichkeit bleibt offen; Aufwand 500, aus dem Vermögen ersetzt 200: Rest 300; abzuführen 70 + 30. -/
theorem anspruch_beispiele :
    ersatzAnspruch .ja 300 = .ja ∧ ersatzAnspruch .offen 300 = .offen ∧ ersatzAnspruch .nein 300 = .nein ∧
    restaufwand 500 200 = 300 ∧ abzufuehren 70 30 = 100 := by
  decide

/-! ## Gleichbehandlung (§ 1186 Abs 2) und Nebengeschäfte (§ 1187) -/

/-- § 1186 Abs 2: Die Gesellschafter sind unter gleichen Voraussetzungen gleich zu behandeln. Ergebnis: Ist die Gleichbehandlung verletzt? `gleicheVoraussetzungen`: liegen gleiche Voraussetzungen vor?
`gleichBehandelt`: wurden beide gleich behandelt? -/
def gleichbehandlungVerletzt (gleicheVoraussetzungen : Wertung) (gleichBehandelt : Bool) : Wertung :=
  gleicheVoraussetzungen.und (ofBool (!gleichBehandelt))

/-- **Befund (§ 1186 Abs 2):** Wer gleich behandelt wurde, wurde nicht benachteiligt, gleich wie die Voraussetzungen zu werten sind. -/
theorem gleichbehandlung_gewahrt_nie_verletzt (w : Wertung) : gleichbehandlungVerletzt w true = .nein := by
  cases w <;> rfl

/-- Beispiele (Grenzen): gleiche Voraussetzungen, ungleich behandelt: verletzt; ungleiche Voraussetzungen: nicht; Voraussetzungen offen: offen. -/
theorem gleichbehandlung_beispiele :
    gleichbehandlungVerletzt .ja false = .ja ∧ gleichbehandlungVerletzt .nein false = .nein ∧
    gleichbehandlungVerletzt .offen false = .offen := by
  decide

/-- § 1187: Die Gesellschafter dürfen kein der Gesellschaft schädliches Nebengeschäft unternehmen (Satz 1); für unternehmerisch tätige Gesellschaften gelten überdies die unternehmensrechtlichen
Vorschriften über Wettbewerbsverbote (Satz 2). `wettbewerbsverbot`: Greift das unternehmensrechtliche Wettbewerbsverbot (Eingabe)? Ergebnis: Ist das Nebengeschäft verboten? -/
def nebengeschaeftVerboten (schaedlich : Wertung) (unternehmerischTaetig : Bool) (wettbewerbsverbot : Wertung) : Wertung :=
  schaedlich.oder ((ofBool unternehmerischTaetig).und wettbewerbsverbot)

/-- **Befund (§ 1187 Satz 1):** Ein schädliches Nebengeschäft ist immer verboten, gleich ob die Gesellschaft unternehmerisch tätig ist. -/
theorem schaedlich_immer_verboten (u : Bool) (w : Wertung) : nebengeschaeftVerboten .ja u w = .ja := by
  cases u <;> cases w <;> rfl

/-- **Befund (§ 1187):** Bei einer nicht unternehmerisch tätigen Gesellschaft entscheidet allein, ob das Nebengeschäft schädlich ist; das Wettbewerbsverbot bleibt außer Betracht. -/
theorem ohne_unternehmen_nur_schaedlich (s w : Wertung) : nebengeschaeftVerboten s false w = s := by
  cases s <;> cases w <;> rfl

/-- Beispiele (beide Richtungen): nicht schädlich, aber Wettbewerbsverbot bei unternehmerischer Tätigkeit: verboten; dasselbe ohne unternehmerische Tätigkeit: nicht verboten. -/
theorem nebengeschaeft_beispiele :
    nebengeschaeftVerboten .nein true .ja = .ja ∧ nebengeschaeftVerboten .nein false .ja = .nein ∧
    nebengeschaeftVerboten .nein true .offen = .offen := by
  decide

/-! ## Durchsetzung (§ 1188) -/

/-- Wer die Leistung aus einer gesellschaftsbezogenen Verpflichtung erhält. -/
inductive Leistungsempfaenger where
  /-- Alle Gesellschafter gemeinsam (§ 1188 Satz 1). -/
  | alleGemeinsam
  /-- Der einfordernde Gesellschafter allein. -/
  | einforderndeAllein
  deriving DecidableEq, Repr

/-- § 1188: Jeder Gesellschafter kann die Erfüllung gesellschaftsbezogener Verpflichtungen eines Gesellschafters zugunsten aller Gesellschafter gemeinsam einfordern; abweichende Vereinbarungen sind
unwirksam. Ergebnis: an wen ist zu leisten? -/
def leistungsempfaenger (_abweichendVereinbart : Bool) : Leistungsempfaenger := .alleGemeinsam

/-- **Befund (§ 1188 Satz 2):** Der Empfänger ist unabhängig von einer abweichenden Vereinbarung die Gesamtheit der Gesellschafter. -/
theorem leistungsempfaenger_unabdingbar (v : Bool) : leistungsempfaenger v = .alleGemeinsam := rfl

end AustrianLawLean.ABGB.GesbRPflichten
