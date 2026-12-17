import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Investitionsersatz im vertikalen Vertriebsbindungssystem (§ 454 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 454 (`NOR40165295`).

Viertes Buch, Siebenter Abschnitt „Investitionsersatz“. Modelliert ist, wer bei Beendigung des Vertragsverhältnisses Anspruch auf Ersatz der Investitionen hat, die er nach dem Vertriebsbindungsvertrag für einen einheitlichen Vertrieb zu tätigen verpflichtet war, und für welchen Teil (Abs 1: der Teil, der weder amortisiert noch angemessen verwertbar ist), die drei Ausschlussgründe (Abs 2: Kündigung oder vorzeitige Auflösung durch den gebundenen Unternehmer, Kündigung oder Auflösung des bindenden Unternehmers aus einem dem gebundenen Unternehmer zurechenbaren wichtigen Grund, Überbindung an einen Dritten), der Verlust des Anspruchs bei fehlender Mitteilung binnen eines Jahres (Abs 3, Frist über `Grundlagen.Fristende`) und die Unabdingbarkeit zum Nachteil des gebundenen Unternehmers (Abs 4). Der Ausgleichsanspruch nach § 24 HVertrG (Abs 5) ist ein anderes Gesetz und nicht modelliert. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen`, nie `nein`, es sei denn, eine notwendige Bedingung fehlt feststehend oder ein feststehender Ausschluss liegt vor („feststehend schlägt offen“).

**Zählweise der Jahresfrist (Annahme):** Das Jahr nach der Beendigung endet an dem Tag, der durch seine Zahl dem Tag der Beendigung entspricht (Tag der Beendigung nicht mitgerechnet; fehlt der Tag im Zielmonat, der letzte Tag dieses Monats, `Datum.plusJahre`); fällt dieses Ende auf einen freien Tag, entscheidet die als Eingabe gewählte Regel von `Grundlagen.Fristende` (Art 5 EuFrÜb, § 903 ABGB und andere), nicht das Modul.

Zitate:
* **§ 454 UGB:**
  * § 454 Abs 1: „Ein Unternehmer, der an einem vertikalen Vertriebsbindungssystem als gebundener Unternehmer oder als selbständiger Handelsvertreter (§ 1 HVertrG) teilnimmt, hat bei Beendigung des Vertragsverhältnisses mit dem bindenden Unternehmer Anspruch auf Ersatz von Investitionen, die er nach dem Vertriebsbindungsvertrag für einen einheitlichen Vertrieb zu tätigen verpflichtet war, soweit sie bei der Vertragsbeendigung weder amortisiert noch angemessen verwertbar sind.“
  * § 454 Abs 2 Satz 1: „Der Anspruch besteht nicht, wenn“
  * § 454 Abs 2 lit a: „der gebundene Unternehmer das Vertragsverhältnis gekündigt oder vorzeitig aufgelöst hat, es sei denn, dass dafür ein dem bindenden Unternehmer zurechenbarer wichtiger Grund vorlag,“
  * § 454 Abs 2 lit b: „der bindende Unternehmer das Vertragsverhältnis aus einem dem gebundenen Unternehmer zurechenbaren wichtigen Grund gekündigt oder vorzeitig aufgelöst hat oder“
  * § 454 Abs 2 lit c: „der gebundene Unternehmer gemäß einer Vereinbarung mit dem bindenden Unternehmer die Rechte und Pflichten, die er nach dem Vertrag hat, einem Dritten überbindet.“
  * § 454 Abs 3: „Der gebundene Unternehmer verliert den Anspruch, wenn er dem bindenden Unternehmer nicht innerhalb eines Jahres nach Beendigung des Vertragsverhältnisses mitgeteilt hat, dass er seine Rechte geltend macht.“
  * § 454 Abs 4: „Ansprüche nach Abs. 1 können zum Nachteil des gebundenen Unternehmers im Voraus durch Vereinbarung weder aufgehoben noch beschränkt werden.“
  * § 454 Abs 5: „Der Ausgleichsanspruch nach § 24 HVertrG bleibt von dieser Bestimmung unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 454 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu § 454 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §454“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* Abs 1 gibt den Anspruch „bei Beendigung des Vertragsverhältnisses“ dem gebundenen Unternehmer und dem selbständigen Handelsvertreter; die Ausschlussgründe in Abs 2 (lit a bis c), der Verlust in Abs 3 und die Unabdingbarkeit in Abs 4 sprechen nur vom „gebundenen Unternehmer“. Ob diese Regeln auch für den selbständigen Handelsvertreter gelten, sagt der Text nicht: Das Modell führt die Frage als Eingabe (Wertung, Voreinstellung `offen`); beim gebundenen Unternehmer gelten die Regeln, beim Handelsvertreter folgt das Ergebnis der Eingabe.
* Abs 1 sagt „soweit sie bei der Vertragsbeendigung weder amortisiert noch angemessen verwertbar sind“. „Soweit“ nennt einen Teil der Investition; das Modell rechnet ihn als Betrag (Investition abzüglich amortisierten Teils abzüglich angemessen verwertbaren Teils, nicht unter null). Wie der angemessen verwertbare Teil zu bestimmen ist, sagt der Text nicht (Eingabe in Cent); ob er vom nicht amortisierten Rest oder vom ursprünglichen Betrag gerechnet wird, ebenso nicht: Das Modell rechnet ihn vom nicht amortisierten Rest.
* Abs 1 nennt Investitionen, die der Unternehmer „nach dem Vertriebsbindungsvertrag … zu tätigen verpflichtet war“. Für Investitionen ohne diese Verpflichtung sagt Abs 1 nichts: Sie gehen mit null in den Betrag ein, ohne dass der Text sagt, sie seien nicht ersatzfähig (andere Anspruchsgründe bleiben unberührt).
* Abs 2 sagt „Der Anspruch besteht nicht, wenn“ und nennt drei Fälle: eine hinreichende Bedingung für den Ausschluss. Liegt keiner vor, folgt aus Abs 2 nicht schon, dass der Anspruch besteht (`offen`, soweit Abs 1 und Abs 3 nicht mehr sagen). In lit a nimmt „es sei denn, dass dafür ein dem bindenden Unternehmer zurechenbarer wichtiger Grund vorlag“ die Kündigung des gebundenen Unternehmers vom Ausschluss aus.
* Abs 3 sagt „mitgeteilt hat“. Ob der Zeitpunkt der Absendung oder des Zugangs der Mitteilung maßgebend ist, sagt der Text nicht; ebenso nicht, ob die Mitteilung einer Form bedarf. Das Modell rechnet beide Zeitpunkte: Stimmen sie überein, steht das Ergebnis fest, sonst ist es `offen`.
* Abs 3 knüpft an die „Beendigung des Vertragsverhältnisses“; die Beendigung ist hier ein Tag (Eingabe). Die Mitteilung muss „innerhalb eines Jahres nach“ der Beendigung erfolgen; ob eine Mitteilung vor der Beendigung oder am Beendigungstag selbst genügt, sagt der Text nicht (`offen`). Wann bei Kündigungen mit Kündigungsfrist „Beendigung“ eintritt, sagt der Text nicht.
* Abs 4 verbietet die Aufhebung oder Beschränkung „im Voraus“; wovor, sagt der Text nicht (vor der Beendigung, vor dem Entstehen des Anspruchs, vor der Mitteilung): Das Modell nimmt „im Voraus“ als Wertung (Eingabe). Ob eine Vereinbarung nach der Beendigung zulässig ist, sagt Abs 4 nicht (`offen`).
* Abs 5 lässt den Ausgleichsanspruch nach § 24 HVertrG „unberührt“; ob beide Ansprüche nebeneinander in voller Höhe gebühren, sagt der Text nicht ausdrücklich.

## Befunde

* **Teilnahme und Beendigung (`abs1_voraussetzungen_gdw`, `abs1_beispiele`):** Die Voraussetzungen des Abs 1 (vertikales Vertriebsbindungssystem, Teilnahme als gebundener Unternehmer oder selbständiger Handelsvertreter, Beendigung) stehen fest, wenn alle drei gegeben sind; fehlt das System, steht fest, dass Abs 1 keinen Anspruch gibt; vor der Beendigung bleibt es offen.
* **Betrag (`erfasster_teil_beispiele`, `erfasster_teil_nie_ueber_investition`, `erfasster_teil_ohne_verpflichtung_null`):** Der erfasste Teil einer Investition ist ihr Betrag abzüglich des amortisierten und des angemessen verwertbaren Teils, nie mehr als der Betrag, und null ohne vertragliche Verpflichtung.
* **Ausschluss (`ausschluss_lit_a_beispiele`, `ausschluss_beispiele`):** Kündigt der gebundene Unternehmer ohne einen dem bindenden Unternehmer zurechenbaren wichtigen Grund, ist der Anspruch ausgeschlossen; mit einem solchen Grund greift lit a nicht. Kündigt der bindende Unternehmer aus einem dem gebundenen zurechenbaren wichtigen Grund oder überbindet der gebundene Unternehmer vereinbarungsgemäß die Rechte und Pflichten, ist der Anspruch ausgeschlossen.
* **Mitteilungsfrist (`mitteilungsfrist_beispiele`, `mitteilung_beispiele`, `mitteilung_vor_beendigung_offen`, `verlust_beispiele`):** Die Mitteilung ist rechtzeitig bis zum Ende des Jahres nach der Beendigung (Jahrestag, bei einem freien Tag je nach Regel verschoben: am Samstag, 6. 3. 2027, rechnet Art 5 EuFrÜb bis Montag, 8. 3. 2027, § 903 ABGB nur bis Samstag; am Staatsfeiertag Samstag, 1. 5. 2027, rechnen beide bis Montag, 3. 5. 2027); ohne Mitteilung steht der Verlust erst nach dem Fristende fest; eine Mitteilung vor der Beendigung oder am Tag der Beendigung sagt der Text nicht (`offen`).
* **Gesamtergebnis (`anspruch_feststehend_schlaegt_offen`, `ersatz_beispiele`):** Ein feststehender Ausschluss oder Verlust macht den Anspruch zu `nein`, auch wenn die Voraussetzungen des Abs 1 noch offen sind (der Ersatz nach § 454 ist dann null, andere Ansprüche bleiben unberührt); sonst ist der Anspruch `ja` nur, wenn Abs 1 erfüllt ist und weder Ausschluss noch Verlust vorliegt.
* **Unabdingbarkeit (`vereinbarung_beispiele`):** Eine im Voraus getroffene Vereinbarung, die den Anspruch zum Nachteil des gebundenen Unternehmers aufhebt oder beschränkt, ist wirkungslos; für andere Vereinbarungen sagt Abs 4 nichts (`offen`).

**Annahmen:**
* Beträge in ganzen Cent. Das ‚vertikales Vertriebsbindungssystem‘, der „wichtige Grund“, „zurechenbar“ und „im Voraus“ sind Wertungen oder Tatsachen als Eingabe; § 454 definiert sie nicht.
* Die Mitteilung zählt nur, wenn sie den Inhalt hat, „dass er seine Rechte geltend macht“ (Tatsache als Eingabe).
* Zeitpunkte sind Tage (`Datum`); die Regel der Fristverschiebung ist Eingabe (kein Rechenweg ist fest verdrahtet), der Kalender die Feiertage des ARG mit entschiedener oder offener Wertung zum Karfreitag (in den Beispielen entschieden: Karfreitag nicht notifiziert).

## Nicht modelliert

* Abs 5 (`@nicht-modelliert`): siehe Eintrag unten.
* Der Ausgleichsanspruch nach § 24 HVertrG und das Verhältnis beider Ansprüche, der Begriff ‚vertikales Vertriebsbindungssystem‘, Form und Inhalt der Mitteilung im Einzelnen, die Beendigung bei Kündigung mit Frist und die Bewertung der Amortisation und Verwertbarkeit einer Investition.

* @nicht-modelliert p454/abs5: Der Ausgleichsanspruch nach § 24 HVertrG ist ein anderer Anspruch eines anderen Gesetzes, den dieses Paket nicht abfragt und nicht rechnet; Abs 5 sagt nur, dass er „unberührt“ bleibt (kein Ausschluss, keine Anrechnung), nennt aber keine Zahl, Frist oder Ausnahme, die das Modell abbilden könnte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 454 UGB (Investitionsersatz: Voraussetzungen, nicht amortisierter und nicht verwertbarer Teil, Ausschlussgründe, Mitteilung binnen eines Jahres, Unabdingbarkeit) | `abs1_voraussetzungen_gdw`, `erfasster_teil_nie_ueber_investition`, `anspruch_feststehend_schlaegt_offen`, `mitteilungsfrist_beispiele`, `verlust_beispiele`, `vereinbarung_beispiele`

namespace AustrianLawLean.UGB.Investitionsersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender Ende argKalender)

/-! ## Abs 1: Wer hat den Anspruch, und für welchen Teil? -/

/-- Wer an einem vertikalen Vertriebsbindungssystem teilnimmt (§ 454 Abs 1): als gebundener Unternehmer, als selbständiger Handelsvertreter (§ 1 HVertrG) oder in anderer Weise (dann sagt Abs 1 nichts). -/
inductive Teilnahme where
  | gebundenerUnternehmer
  | selbstaendigerHandelsvertreter
  | andere
  deriving DecidableEq, Repr

/-- § 454 Abs 1 (Voraussetzungen): Der Anspruch besteht dem Grunde nach bei einem vertikalen Vertriebsbindungssystem (Wertung), bei Teilnahme als gebundener Unternehmer oder selbständiger Handelsvertreter und bei Beendigung des Vertragsverhältnisses. Fehlt das System feststehend, gibt Abs 1 keinen Anspruch (`nein`); ist das Vertragsverhältnis noch nicht beendet oder die Teilnahme anders, sagt Abs 1 nichts (`offen`).
    @key p454/abs1 -/
def abs1Voraussetzungen (system : Wertung) (teilnahme : Teilnahme) (vertragsverhaeltnisBeendet : Bool) : Wertung :=
  Wertung.und system
    (Wertung.und (match teilnahme with | .andere => .offen | _ => .ja) (if vertragsverhaeltnisBeendet then .ja else .offen))

/-- Eine Investition des Unternehmers (Beträge in Cent). `vertraglichVerpflichtet`: Der Vertriebsbindungsvertrag verpflichtete ihn, sie für einen einheitlichen Vertrieb zu tätigen. `amortisiertCent`: der bei der Vertragsbeendigung amortisierte Teil. `angemessenVerwertbarCent`: der angemessen verwertbare Teil des nicht amortisierten Rests. -/
structure Investition where
  betragCent : Nat
  vertraglichVerpflichtet : Bool
  amortisiertCent : Nat
  angemessenVerwertbarCent : Nat
  deriving DecidableEq, Repr

/-- § 454 Abs 1 („soweit sie bei der Vertragsbeendigung weder amortisiert noch angemessen verwertbar sind“): Der Teil einer Investition, auf den sich der Anspruch erstreckt: Betrag abzüglich des amortisierten und des angemessen verwertbaren Teils (nie unter null); null für eine Investition ohne vertragliche Verpflichtung (Abs 1 erfasst sie nicht).
    @key p454/abs1 -/
def erfasstenTeilCent (i : Investition) : Nat :=
  if i.vertraglichVerpflichtet then i.betragCent - i.amortisiertCent - i.angemessenVerwertbarCent else 0

/-- Der erfasste Teil aller Investitionen in Cent. -/
def erfasstenGesamtteilCent (is : List Investition) : Nat := (is.map erfasstenTeilCent).foldl (· + ·) 0

/-- **Befund (Abs 1):** Der erfasste Teil übersteigt nie den Betrag der Investition. -/
theorem erfasster_teil_nie_ueber_investition (i : Investition) : erfasstenTeilCent i ≤ i.betragCent := by
  unfold erfasstenTeilCent
  split <;> omega

/-- **Befund (Abs 1):** Ohne vertragliche Verpflichtung erfasst Abs 1 nichts. -/
theorem erfasster_teil_ohne_verpflichtung_null (i : Investition) (h : i.vertraglichVerpflichtet = false) : erfasstenTeilCent i = 0 := by
  simp [erfasstenTeilCent, h]

/-- **Befund (Abs 1):** Genau die vertraglich verpflichtete Investition, die nicht vollständig amortisiert oder verwertbar ist, hat einen erfassten Teil größer null. -/
theorem erfasster_teil_pos_gdw (i : Investition) :
    0 < erfasstenTeilCent i ↔ i.vertraglichVerpflichtet = true ∧ i.amortisiertCent + i.angemessenVerwertbarCent < i.betragCent := by
  unfold erfasstenTeilCent
  cases h : i.vertraglichVerpflichtet <;> simp <;> omega

/-- Beispiele (beidseitig an der Grenze): 100 000 Cent, davon 60 000 amortisiert und 40 000 verwertbar: nichts mehr erfasst; ein Cent weniger verwertbar: ein Cent erfasst; ohne Verpflichtung null. -/
theorem erfasster_teil_beispiele :
    erfasstenTeilCent ⟨100000, true, 60000, 40000⟩ = 0 ∧ erfasstenTeilCent ⟨100000, true, 60000, 39999⟩ = 1 ∧
    erfasstenTeilCent ⟨100000, true, 0, 0⟩ = 100000 ∧ erfasstenTeilCent ⟨100000, false, 0, 0⟩ = 0 ∧
    erfasstenTeilCent ⟨100000, true, 70000, 40000⟩ = 0 ∧
    erfasstenGesamtteilCent [⟨100000, true, 60000, 39000⟩, ⟨50000, true, 0, 0⟩, ⟨9999, false, 0, 0⟩] = 51000 := by decide

/-- **Befund (Abs 1):** Die Voraussetzungen stehen genau dann fest (`ja`), wenn das System feststeht, die Teilnahme als gebundener Unternehmer oder Handelsvertreter erfolgt und das Vertragsverhältnis beendet ist. -/
theorem abs1_voraussetzungen_gdw (s : Wertung) (t : Teilnahme) (b : Bool) :
    abs1Voraussetzungen s t b = .ja ↔ s = .ja ∧ t ≠ .andere ∧ b = true := by
  cases s <;> cases t <;> cases b <;> simp [abs1Voraussetzungen, Wertung.und]

/-- Beispiele: ohne System feststehend `nein`, beendet und beteiligt `ja`, vor der Beendigung `offen`. -/
theorem abs1_beispiele :
    abs1Voraussetzungen .ja .gebundenerUnternehmer true = .ja ∧ abs1Voraussetzungen .ja .selbstaendigerHandelsvertreter true = .ja ∧
    abs1Voraussetzungen .nein .gebundenerUnternehmer true = .nein ∧ abs1Voraussetzungen .ja .gebundenerUnternehmer false = .offen ∧
    abs1Voraussetzungen .ja .andere true = .offen ∧ abs1Voraussetzungen .offen .gebundenerUnternehmer true = .offen ∧
    abs1Voraussetzungen .nein .andere false = .nein := by decide

/-! ## Abs 2 bis 4: Ausschluss, Verlust, Unabdingbarkeit -/

/-- Gelten die Regeln der Abs 2 bis 4, die vom „gebundenen Unternehmer“ sprechen, für den Teilnehmer? Für den gebundenen Unternehmer `ja`, für den selbständigen Handelsvertreter die Eingabe `handelsvertreterMitErfasst` (offene Lesart, Voreinstellung `offen`), für andere Teilnehmer `offen` (Abs 1 gibt ihnen nichts). -/
def regelnGeltenFuer (t : Teilnahme) (handelsvertreterMitErfasst : Wertung := .offen) : Wertung :=
  match t with
  | .gebundenerUnternehmer => .ja
  | .selbstaendigerHandelsvertreter => handelsvertreterMitErfasst
  | .andere => .offen

/-- § 454 Abs 2 lit a: Der gebundene Unternehmer hat das Vertragsverhältnis gekündigt oder vorzeitig aufgelöst, es sei denn, dass dafür ein dem bindenden Unternehmer zurechenbarer wichtiger Grund vorlag: der Ausschlussgrund liegt vor (`ja`), wenn er gekündigt oder aufgelöst hat und der wichtige Grund nicht vorlag.
    @key p454/abs2/lita -/
def ausschlussLitA (gebundenerKuendigtOderLoestVorzeitigAuf : Bool) (wichtigerGrundZurechenbarBindendem : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gebundenerKuendigtOderLoestVorzeitigAuf) (Wertung.nicht wichtigerGrundZurechenbarBindendem)

/-- § 454 Abs 2 lit b: Der bindende Unternehmer hat das Vertragsverhältnis aus einem dem gebundenen Unternehmer zurechenbaren wichtigen Grund gekündigt oder vorzeitig aufgelöst.
    @key p454/abs2/litb -/
def ausschlussLitB (bindenderKuendigtOderLoestVorzeitigAuf : Bool) (wichtigerGrundZurechenbarGebundenem : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool bindenderKuendigtOderLoestVorzeitigAuf) wichtigerGrundZurechenbarGebundenem

/-- § 454 Abs 2 lit c: Der gebundene Unternehmer überbindet gemäß einer Vereinbarung mit dem bindenden Unternehmer seine Rechte und Pflichten einem Dritten.
    @key p454/abs2/litc -/
def ausschlussLitC (ueberbindungAnDritteVereinbart : Bool) : Wertung := Wertung.ofBool ueberbindungAnDritteVereinbart

/-- § 454 Abs 2 Satz 1 („Der Anspruch besteht nicht, wenn“) mit lit a bis c: Ein Ausschlussgrund liegt vor, wenn einer der drei Fälle vorliegt und die Regel für den Teilnehmer gilt. Ohne Ausschlussgrund steht nicht fest, dass der Anspruch besteht; es heißt nur, Abs 2 schließt ihn nicht aus (`nein`).
    @key p454/abs2/satz1 -/
def ausschluss (gelten : Wertung) (a b c : Wertung) : Wertung :=
  Wertung.und gelten (Wertung.oder a (Wertung.oder b c))

/-- **Befund (Abs 2 lit a):** Mit einem dem bindenden Unternehmer zurechenbaren wichtigen Grund greift lit a nicht; ohne ihn greift sie bei Kündigung durch den gebundenen Unternehmer; ohne Kündigung nie. -/
theorem ausschluss_lit_a_beispiele :
    ausschlussLitA true .ja = .nein ∧ ausschlussLitA true .nein = .ja ∧ ausschlussLitA true .offen = .offen ∧
    ausschlussLitA false .nein = .nein ∧ ausschlussLitA false .offen = .nein := by decide

/-- Beispiele zu lit b und c und zur Gesamtregel: Der bindende Unternehmer kündigt aus einem dem gebundenen zurechenbaren Grund; Überbindung vereinbart; beim Handelsvertreter folgt der Ausschluss der Lesart (`offen`, solange sie offen ist). -/
theorem ausschluss_beispiele :
    ausschlussLitB true .ja = .ja ∧ ausschlussLitB true .nein = .nein ∧ ausschlussLitB false .ja = .nein ∧
    ausschlussLitC true = .ja ∧ ausschlussLitC false = .nein ∧
    ausschluss (regelnGeltenFuer .gebundenerUnternehmer) (ausschlussLitA true .nein) .nein .nein = .ja ∧
    ausschluss (regelnGeltenFuer .gebundenerUnternehmer) .nein (ausschlussLitB true .ja) .nein = .ja ∧
    ausschluss (regelnGeltenFuer .gebundenerUnternehmer) .nein .nein (ausschlussLitC true) = .ja ∧
    ausschluss (regelnGeltenFuer .gebundenerUnternehmer) .nein .nein .nein = .nein ∧
    ausschluss (regelnGeltenFuer .selbstaendigerHandelsvertreter) (ausschlussLitA true .nein) .nein .nein = .offen ∧
    ausschluss (regelnGeltenFuer .selbstaendigerHandelsvertreter .ja) (ausschlussLitA true .nein) .nein .nein = .ja ∧
    ausschluss (regelnGeltenFuer .selbstaendigerHandelsvertreter .nein) (ausschlussLitA true .nein) .nein .nein = .nein := by decide

/-- Eine Mitteilung des gebundenen Unternehmers an den bindenden Unternehmer: Tag der Absendung, Tag des Zugangs und ob sie den Inhalt hat, „dass er seine Rechte geltend macht“. -/
structure Mitteilung where
  abgesendetAm : Datum
  zugegangenAm : Datum
  inhaltGeltendmachung : Bool
  deriving DecidableEq, Repr

/-- § 454 Abs 3 („innerhalb eines Jahres nach Beendigung des Vertragsverhältnisses“): Das Ende der Mitteilungsfrist: der Jahrestag der Beendigung, nach der gewählten Regel verschoben, wenn er auf einen freien Tag fällt (Zählweise im Kopf, Annahme). Bei offener Notifikation des Karfreitags (Art 5 EuFrÜb) ein `Ende` zwischen zwei Tagen.
    @key p454/abs3 -/
def mitteilungsfrist (regel : Regel) (kalender : Fristkalender) (beendigung : Datum) : Ende :=
  regel.ende kalender (beendigung.plusJahre 1).toTag

/-- Zwei Lesarten (Absendung oder Zugang): stimmen sie überein, steht das Ergebnis fest, sonst ist es `offen`. -/
def lesartenGleich (a z : Wertung) : Wertung := if a = z then a else .offen

/-- § 454 Abs 3: Ist die Mitteilung des gebundenen Unternehmers, „dass er seine Rechte geltend macht“, binnen der Frist erfolgt? Zählt der Zeitpunkt der Absendung oder des Zugangs (offen), werden beide gerechnet: Stimmen sie überein, steht das Ergebnis fest, sonst ist es `offen`. Eine Mitteilung ohne diesen Inhalt zählt nicht (`nein`). Der Text spricht von einem Jahr „nach“ der Beendigung; eine Mitteilung vor der Beendigung oder am Tag der Beendigung selbst (der Tag der Beendigung ist nicht mitgerechnet, siehe Kopf) sagt der Text nicht (Lesart, ob sie genügt: `offen`; Satz `mitteilung_vor_beendigung_offen`).
    @key p454/abs3 -/
def mitteilungRechtzeitig (regel : Regel) (kalender : Fristkalender) (beendigung : Datum) (m : Mitteilung) : Wertung :=
  let e := mitteilungsfrist regel kalender beendigung
  let tagWertung (d : Datum) : Wertung := if Datum.le d beendigung then .offen else e.rechtzeitig d.toTag
  if m.inhaltGeltendmachung then lesartenGleich (tagWertung m.abgesendetAm) (tagWertung m.zugegangenAm) else .nein

/-- § 454 Abs 3: Der gebundene Unternehmer verliert den Anspruch, wenn er dem bindenden Unternehmer nicht innerhalb eines Jahres nach Beendigung mitgeteilt hat, dass er seine Rechte geltend macht: Der Verlust nach Abs 3 steht fest (`ja`), wenn es keine Mitteilung dieses Inhalts gab und die Frist am Stichtag abgelaufen ist oder die Mitteilung verspätet war; er steht nicht fest (`nein`), solange die Frist noch läuft oder eine rechtzeitige Mitteilung vorliegt; dazwischen (offene Lesart oder offenes Fristende) ist er `offen`. Die Regel gilt für den Teilnehmer nur, wenn die erste Eingabe es sagt.
    @key p454/abs3 -/
def verlustNachAbs3 (gelten : Wertung) (regel : Regel) (kalender : Fristkalender) (beendigung : Datum) (m : Option Mitteilung)
    (stichtag : Datum) : Wertung :=
  let nochMoeglich := (mitteilungsfrist regel kalender beendigung).rechtzeitig stichtag.toTag
  let rechtzeitig :=
    match m with
    | some x => if x.inhaltGeltendmachung then mitteilungRechtzeitig regel kalender beendigung x else nochMoeglich
    | none => nochMoeglich
  Wertung.und gelten (Wertung.nicht rechtzeitig)

/-- **Befund (Abs 3):** Die Mitteilungsfrist läuft bis zum Jahrestag der Beendigung, am Samstag, 6. 3. 2027 (Beendigung 6. 3. 2026) nach Art 5 EuFrÜb bis Montag, 8. 3., nach § 903 ABGB bis Samstag, 6. 3.; am Samstag, 1. 5. 2027 (Staatsfeiertag; Beendigung 1. 5. 2026) bei beiden Regeln bis Montag, 3. 5. 2027; fällt der Jahrestag auf einen Werktag, endet sie an ihm (Beendigung 10. 3. 2026: Mittwoch, 10. 3. 2027). -/
theorem mitteilungsfrist_beispiele :
    mitteilungsfrist .art5 (argKalender .nein) ⟨2026, 3, 6⟩ = .am (Datum.toTag ⟨2027, 3, 8⟩) ∧
    mitteilungsfrist .abgb903 (argKalender .nein) ⟨2026, 3, 6⟩ = .am (Datum.toTag ⟨2027, 3, 6⟩) ∧
    mitteilungsfrist .art5 (argKalender .nein) ⟨2026, 5, 1⟩ = .am (Datum.toTag ⟨2027, 5, 3⟩) ∧
    mitteilungsfrist .abgb903 (argKalender .nein) ⟨2026, 5, 1⟩ = .am (Datum.toTag ⟨2027, 5, 3⟩) ∧
    mitteilungsfrist .art5 (argKalender .nein) ⟨2026, 3, 10⟩ = .am (Datum.toTag ⟨2027, 3, 10⟩) := by decide +kernel

/-- Beispiele (beidseitig am Fristende, Beendigung 6. 3. 2026, Regel Art 5 EuFrÜb): Absendung und Zugang am Montag, 8. 3. 2027, noch rechtzeitig, am Dienstag danach nicht; liegen Absendung (Montag, 8. 3.) und Zugang (Dienstag, 9. 3.) auf verschiedenen Seiten des Fristendes, ist es `offen`; ohne den Inhalt zählt die Mitteilung nicht. -/
theorem mitteilung_beispiele :
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 8⟩, ⟨2027, 3, 8⟩, true⟩ = .ja ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 9⟩, ⟨2027, 3, 9⟩, true⟩ = .nein ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 8⟩, ⟨2027, 3, 9⟩, true⟩ = .offen ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 8⟩, ⟨2027, 3, 8⟩, false⟩ = .nein ∧
    mitteilungRechtzeitig .abgb903 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 6⟩, ⟨2027, 3, 6⟩, true⟩ = .ja ∧
    mitteilungRechtzeitig .abgb903 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2027, 3, 7⟩, ⟨2027, 3, 7⟩, true⟩ = .nein := by decide +kernel

/-- **Befund (Abs 3, Lesart):** Eine Mitteilung mit dem Inhalt vor der Beendigung (Absendung und Zugang am 1. 1. 2025, Beendigung 6. 3. 2026) oder am Tag der Beendigung selbst ist nicht `ja`, sondern `offen`; am Tag danach (7. 3. 2026) ist sie rechtzeitig. Der Verlust bleibt dann `offen`. -/
theorem mitteilung_vor_beendigung_offen :
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2025, 1, 1⟩, ⟨2025, 1, 1⟩, true⟩ = .offen ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2026, 3, 6⟩, ⟨2026, 3, 6⟩, true⟩ = .offen ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2026, 3, 7⟩, ⟨2026, 3, 7⟩, true⟩ = .ja ∧
    mitteilungRechtzeitig .art5 (argKalender .nein) ⟨2026, 3, 6⟩ ⟨⟨2025, 1, 1⟩, ⟨2025, 1, 1⟩, false⟩ = .nein ∧
    verlustNachAbs3 .ja .art5 (argKalender .nein) ⟨2026, 3, 6⟩ (some ⟨⟨2025, 1, 1⟩, ⟨2025, 1, 1⟩, true⟩) ⟨2027, 3, 20⟩ = .offen := by decide +kernel

/-- Beispiele zum Verlust (Beendigung 6. 3. 2026, gebundener Unternehmer, Regel Art 5 EuFrÜb): ohne Mitteilung ist der Anspruch am letzten Tag der Frist (Montag, 8. 3. 2027) noch nicht verloren, am Dienstag danach verloren; mit rechtzeitiger Mitteilung nie; beim selbständigen Handelsvertreter folgt der Verlust der offenen Lesart. -/
theorem verlust_beispiele :
    verlustNachAbs3 .ja .art5 (argKalender .nein) ⟨2026, 3, 6⟩ none ⟨2027, 3, 8⟩ = .nein ∧
    verlustNachAbs3 .ja .art5 (argKalender .nein) ⟨2026, 3, 6⟩ none ⟨2027, 3, 9⟩ = .ja ∧
    verlustNachAbs3 .ja .art5 (argKalender .nein) ⟨2026, 3, 6⟩ (some ⟨⟨2027, 3, 8⟩, ⟨2027, 3, 8⟩, true⟩) ⟨2027, 3, 20⟩ = .nein ∧
    verlustNachAbs3 .ja .art5 (argKalender .nein) ⟨2026, 3, 6⟩ (some ⟨⟨2027, 3, 9⟩, ⟨2027, 3, 9⟩, true⟩) ⟨2027, 3, 20⟩ = .ja ∧
    verlustNachAbs3 .ja .abgb903 (argKalender .nein) ⟨2026, 3, 6⟩ none ⟨2027, 3, 8⟩ = .ja ∧
    verlustNachAbs3 .offen .art5 (argKalender .nein) ⟨2026, 3, 6⟩ none ⟨2027, 3, 9⟩ = .offen ∧
    verlustNachAbs3 .nein .art5 (argKalender .nein) ⟨2026, 3, 6⟩ none ⟨2027, 3, 9⟩ = .nein := by decide +kernel

/-- § 454 Abs 4: Ansprüche nach Abs 1 können zum Nachteil des gebundenen Unternehmers im Voraus durch Vereinbarung weder aufgehoben noch beschränkt werden: Eine solche Vereinbarung ist wirkungslos (`ja`), wenn sie im Voraus getroffen ist, den Anspruch zum Nachteil aufhebt oder beschränkt und die Regel für den Teilnehmer gilt; sonst sagt Abs 4 nichts (`offen`, nicht „wirksam“).
    @key p454/abs4 -/
def vereinbarungWirkungslos (gelten imVoraus zumNachteilAufhebendOderBeschraenkend : Wertung) : Wertung :=
  match Wertung.und gelten (Wertung.und imVoraus zumNachteilAufhebendOderBeschraenkend) with
  | .ja => .ja
  | _ => .offen

/-- **Befund (Abs 4):** Genau bei erfüllten Voraussetzungen ist die Vereinbarung wirkungslos; fehlt eine, sagt Abs 4 nichts (`offen`). -/
theorem vereinbarung_gdw (g i n : Wertung) :
    vereinbarungWirkungslos g i n = .ja ↔ g = .ja ∧ i = .ja ∧ n = .ja := by
  cases g <;> cases i <;> cases n <;> simp [vereinbarungWirkungslos, Wertung.und]

theorem vereinbarung_beispiele :
    vereinbarungWirkungslos .ja .ja .ja = .ja ∧ vereinbarungWirkungslos .ja .nein .ja = .offen ∧
    vereinbarungWirkungslos .ja .ja .nein = .offen ∧ vereinbarungWirkungslos .offen .ja .ja = .offen ∧
    vereinbarungWirkungslos .ja .offen .ja = .offen := by decide

/-! ## Gesamtergebnis -/

/-- § 454 Abs 1 bis 3: Besteht der Anspruch? `ja` bei erfüllten Voraussetzungen des Abs 1 ohne Ausschluss (Abs 2) und ohne Verlust (Abs 3); `nein`, wenn ein Ausschluss oder Verlust feststeht oder eine notwendige Voraussetzung des Abs 1 feststehend fehlt (feststehend schlägt offen); sonst `offen`.
    @key p454/abs1, p454/abs2/satz1, p454/abs3 -/
def anspruchBesteht (voraussetzungen ausschlussGrund verlust : Wertung) : Wertung :=
  Wertung.und voraussetzungen (Wertung.nicht (Wertung.oder ausschlussGrund verlust))

/-- **Befund (Abs 2 und 3):** Ein feststehender Ausschluss oder Verlust macht den Anspruch zu `nein`, auch wenn die Voraussetzungen des Abs 1 noch offen sind. -/
theorem anspruch_feststehend_schlaegt_offen (v u l : Wertung) (h : u = .ja ∨ l = .ja) : anspruchBesteht v u l = .nein := by
  cases v <;> cases u <;> cases l <;> simp_all [anspruchBesteht, Wertung.und, Wertung.oder, Wertung.nicht]

/-- Der Anspruch besteht (`ja`) genau, wenn die Voraussetzungen erfüllt sind und weder Ausschluss noch Verlust vorliegt (beide `nein`). -/
theorem anspruch_gdw (v u l : Wertung) : anspruchBesteht v u l = .ja ↔ v = .ja ∧ u = .nein ∧ l = .nein := by
  cases v <;> cases u <;> cases l <;> simp [anspruchBesteht, Wertung.und, Wertung.oder, Wertung.nicht]

/-- Der nach § 454 ersatzfähige Betrag in Cent: der erfasste Teil bei bestehendem Anspruch; `some 0` heißt nur, dass § 454 nichts gibt (der Anspruch besteht feststehend nicht, sei es wegen Abs 1, eines Ausschlusses oder des Verlusts); andere Ansprüche, etwa nach § 24 HVertrG, sind damit nicht verneint (Abs 5); `none`, solange offen ist, ob der Anspruch besteht. -/
def ersatzNach454Cent (anspruch : Wertung) (erfasstCent : Nat) : Option Nat :=
  match anspruch with
  | .ja => some erfasstCent
  | .nein => some 0
  | .offen => none

theorem ersatz_beispiele :
    ersatzNach454Cent (anspruchBesteht .ja .nein .nein) 51000 = some 51000 ∧ ersatzNach454Cent (anspruchBesteht .ja .ja .nein) 51000 = some 0 ∧
    ersatzNach454Cent (anspruchBesteht .ja .nein .ja) 51000 = some 0 ∧ ersatzNach454Cent (anspruchBesteht .offen .ja .nein) 51000 = some 0 ∧
    ersatzNach454Cent (anspruchBesteht .offen .nein .nein) 51000 = none ∧ ersatzNach454Cent (anspruchBesteht .ja .offen .nein) 51000 = none ∧
    ersatzNach454Cent (anspruchBesteht .nein .nein .nein) 51000 = some 0 := by decide

/-- Wer unter die Regeln der Abs 2 bis 4 fällt, mit und ohne Lesart zum Handelsvertreter (Gegenprobe zur Mutationsprüfung). -/
theorem regeln_gelten_beispiele :
    regelnGeltenFuer .gebundenerUnternehmer = .ja ∧ regelnGeltenFuer .selbstaendigerHandelsvertreter = .offen ∧
    regelnGeltenFuer .selbstaendigerHandelsvertreter .ja = .ja ∧ regelnGeltenFuer .andere = .offen ∧
    regelnGeltenFuer .andere .ja = .offen := by decide

end AustrianLawLean.UGB.Investitionsersatz
