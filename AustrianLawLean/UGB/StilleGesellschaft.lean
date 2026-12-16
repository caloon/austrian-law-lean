import AustrianLawLean.Grundlagen.Wertung

/-!
# Stille Gesellschaft: Begriff und Wesen (§ 179 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 179 (`NOR40165294`).

Zitate:
* **§ 179 UGB:**
  * § 179 Abs 1: „Wer sich als stiller Gesellschafter am Unternehmen oder Vermögen eines anderen mit einer Vermögenseinlage beteiligt, hat die Einlage so zu leisten, dass sie in das Vermögen des anderen übergeht.“
  * § 179 Abs 2: „Aus den Geschäften, die im Betrieb des Unternehmens geschlossen werden oder das Vermögen betreffen, an dem die Beteiligung besteht, wird allein der Inhaber berechtigt und verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 179 (3 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 179, OGH **RS0075202** (`ECLI:AT:OGH0002:1995:RS0075202`, 8Ob4/95 (8Ob5/95); 8ObS2107/96b; 8Ob107/97m; 8Ob112/97x; 6Ob264/97k; 8Ob193/00s; 8Ob296/01i; 8Ob114/02a; 10Ob73/04i; 6Ob14/14y; 6Ob204/16t; 2017-09-26): »Wird dem stillen Gesellschafter aufgrund des Gesellschaftsvertrages auch eine Beteiligung an den stillen Reserven und am Firmenwert eingeräumt (atypische oder unechte stille Gesellschaft), so liegt eine Mitunternehmerschaft vor, wodurch ein Gläubigerrecht, aufgrund dessen ein Konkursteilnahmeanspruch als Konkursgläubiger gewährt würde, ausgeschlossen wird.« Das Modell setzt es um (`atypischNachRechtssatz`, `konkursteilnahmeAlsGlaeubiger`).
* § 179, OGH **RS0131723** (`ECLI:AT:OGH0002:2017:RS0131723`, 6Ob204/16t; 2017-09-26): »Einlagen eines atypisch stillen Gesellschafters sind nicht jedenfalls Eigenkapital.« und »Außerhalb der von § 10 EKEG erfassten Konstellationen kann die Einlage des stillen Gesellschafters nur dann (materiell) Eigenkapital sein, wenn dies zwischen den Parteien entsprechend vereinbart wurde.« Das Modell setzt es um (`einlageEigenkapital`).
* § 179, OGH **RS0062141** (`ECLI:AT:OGH0002:1976:RS0062141`, 5Ob179/75 (5Ob180/75); 3Ob507/79; 3Ob630/81; 8Ob12/93; 8Ob4/95 (8Ob5/95); 8Ob39/95; 8Ob7/95; 8Ob107/97m; 8Ob112/97x; 8Ob286/98m; 8Ob114/02a; 6Ob204/16t; 2017-09-26): »Formen der "atypischen stillen Gesellschaft" als in der Praxis häufig vorkommender Mischtyp.« Der Rechtssatz nennt nur das Thema (Stichwort); er zeigt, dass es weitere Formen der atypischen stillen Gesellschaft gibt, die das Modell nicht abgrenzt (daher `offen` in `atypischNachRechtssatz`).

## Spannungen

**Wortlautfragen (ohne Rechtsprechung):**
* § 179 Abs 1 verlangt, die Einlage „so zu leisten, dass sie in das Vermögen des anderen übergeht“; wie der Übergang zu bewirken ist (Form, Zeitpunkt), sagt die Vorschrift nicht. Das Modell nimmt den Übergang als Tatsache (`einlageErfuelltAbs1`).
* § 179 Abs 2 sagt, aus den Geschäften, die im Betrieb geschlossen werden oder das Vermögen betreffen, an dem die Beteiligung besteht, werde „allein der Inhaber“ berechtigt und verpflichtet; für andere Geschäfte und für den Vertragspartner des Inhabers sagt der Absatz nichts (`offen`). Der stille Gesellschafter ist aus diesen Geschäften nicht berechtigt und verpflichtet (`nein`, „allein“).
* Die beiden Rechtssätze RS0075202 (atypisch stille Gesellschaft: Mitunternehmerschaft, kein Konkursgläubigerrecht) und RS0131723 (Einlage nicht jedenfalls Eigenkapital) beziehen sich beide auf die atypisch stille Gesellschaft; ob sie für jede atypische Gestaltung gemeinsam gelten, sagen sie nicht. Das Modell führt beide getrennt.

## Befunde

* **Einlage (`einlageErfuelltAbs1`):** Die Einlage ist nur erbracht, wenn sie in das Vermögen des Inhabers übergeht.
* **Geschäfte (`berechtigtUndVerpflichtet`, `geschaefte_beispiele`):** Aus Geschäften im Betrieb oder über das Vermögen der Beteiligung wird allein der Inhaber berechtigt und verpflichtet, der stille Gesellschafter nicht.
* **Atypisch (`atypischNachRechtssatz`, `konkursteilnahmeAlsGlaeubiger`):** Mit Beteiligung an den stillen Reserven und am Firmenwert liegt eine Mitunternehmerschaft vor und ein Konkursgläubigerrecht ist ausgeschlossen (RS0075202).
* **Eigenkapital (`einlageEigenkapital`):** Außerhalb des EKEG ist die Einlage des atypisch stillen Gesellschafters nur bei entsprechender Vereinbarung Eigenkapital; ohne Vereinbarung nicht, mit Vereinbarung sagt der Rechtssatz nicht, dass sie es ist (`offen`).

**Annahmen:**
* Der Übergang der Einlage in das Vermögen des Inhabers, die Betriebsbezogenheit des Geschäfts und die Beteiligung an stillen Reserven und Firmenwert sind Tatsachen im Sachverhalt.
* Die Anwendbarkeit des § 10 EKEG wird als Tatsache übergeben; das EKEG ist nicht Teil dieses Pakets.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 25 Mutanten, 25 gültig, 25 getötet, 0 überlebt, 0 ungültig. Alle Sätze haben einen brechenden Mutanten.

## Nicht modelliert

* Die steuerrechtliche Einordnung der Mitunternehmerschaft, die Beendigung und Abwicklung der stillen Gesellschaft (nicht Teil dieses Pakets) und die Rückzahlungsbeschränkungen der Einlage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 179 UGB (stille Gesellschaft), OGH RS0062141, RS0075202, RS0131723 | `einlage_beispiele`, `geschaefte_beispiele`, `stiller_gesellschafter_nie`, `atypisch_beispiele`, `eigenkapital_beispiele`

namespace AustrianLawLean.UGB.StilleGesellschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 179 Abs 1: Wer sich als stiller Gesellschafter am Unternehmen oder Vermögen eines anderen mit einer Vermögenseinlage beteiligt, hat die Einlage so zu leisten, dass sie in das Vermögen des anderen übergeht:
    `ja`, wenn sie übergeht; `nein`, wenn nicht (die Einlage ist nicht in der vorgeschriebenen Weise geleistet).
    @key p179/abs1 -/
def einlageErfuelltAbs1 (uebergangInVermoegenDesInhabers : Bool) : Wertung := if uebergangInVermoegenDesInhabers then .ja else .nein

/-- Person, die aus einem Geschäft berechtigt oder verpflichtet sein könnte. -/
inductive Person where
  /-- Der Inhaber des Unternehmens oder Vermögens. -/
  | inhaber
  /-- Der stille Gesellschafter. -/
  | stillerGesellschafter
  /-- Der Vertragspartner des Inhabers. -/
  | dritter
  deriving DecidableEq, Repr

/-- Ein Geschäft des Inhabers. -/
structure Geschaeft where
  /-- Es wird im Betrieb des Unternehmens geschlossen. -/
  imBetriebGeschlossen : Bool
  /-- Es betrifft das Vermögen, an dem die Beteiligung besteht. -/
  betrifftBeteiligungsvermoegen : Bool
  deriving DecidableEq, Repr

/-- § 179 Abs 2: Aus den Geschäften, die im Betrieb des Unternehmens geschlossen werden oder das Vermögen betreffen, an dem die Beteiligung besteht, wird allein der Inhaber berechtigt und verpflichtet:
    Inhaber `ja`, stiller Gesellschafter `nein`; der Vertragspartner und andere Geschäfte `offen`.
    @key p179/abs2 -/
def berechtigtUndVerpflichtet (p : Person) (g : Geschaeft) : Wertung :=
  if g.imBetriebGeschlossen || g.betrifftBeteiligungsvermoegen then
    match p with
    | .inhaber => .ja
    | .stillerGesellschafter => .nein
    | .dritter => .offen
  else .offen

/-- Rechtsprechung RS0075202: Wird dem stillen Gesellschafter auch eine Beteiligung an den stillen Reserven und am Firmenwert eingeräumt, liegt eine atypische stille Gesellschaft (Mitunternehmerschaft) vor (`ja`); bei anderer Ausgestaltung (RS0062141: weitere Mischformen) `offen`. -/
def atypischNachRechtssatz (beteiligungStilleReserven beteiligungFirmenwert : Bool) : Wertung :=
  if beteiligungStilleReserven && beteiligungFirmenwert then .ja else .offen

/-- Rechtsprechung RS0075202: Bei der atypischen stillen Gesellschaft ist ein Gläubigerrecht, aufgrund dessen ein Konkursteilnahmeanspruch als Konkursgläubiger gewährt würde, ausgeschlossen (`nein`); sonst sagt der Rechtssatz nichts (`offen`). -/
def konkursteilnahmeAlsGlaeubiger (atypisch : Wertung) : Wertung :=
  match atypisch with
  | .ja => .nein
  | _ => .offen

/-- Rechtsprechung RS0131723: Einlagen eines atypisch stillen Gesellschafters sind nicht jedenfalls Eigenkapital; außerhalb des § 10 EKEG kann sie nur dann (materiell) Eigenkapital sein, wenn dies vereinbart wurde:
    Atypisch, außerhalb des EKEG und nicht vereinbart `nein`; sonst `offen` (auch bei Vereinbarung, denn der Rechtssatz nennt sie nur als notwendige Bedingung). -/
def einlageEigenkapital (atypisch : Wertung) (ausserhalbParagraph10EKEG : Bool) (eigenkapitalVereinbart : Wertung) : Wertung :=
  if atypisch = .ja && ausserhalbParagraph10EKEG && eigenkapitalVereinbart = .nein then .nein else .offen

/-! ## Sätze -/

/-- § 179 Abs 1: Übergang `ja`, sonst `nein`. -/
theorem einlage_beispiele : einlageErfuelltAbs1 true = .ja ∧ einlageErfuelltAbs1 false = .nein := by decide

/-- § 179 Abs 2: Im Betrieb oder über das Beteiligungsvermögen: der Inhaber `ja`, der stille Gesellschafter `nein`; der Vertragspartner `offen`; andere Geschäfte alle `offen` (Grenzfälle an beiden Alternativen). -/
theorem geschaefte_beispiele :
    berechtigtUndVerpflichtet .inhaber ⟨true, false⟩ = .ja ∧ berechtigtUndVerpflichtet .inhaber ⟨false, true⟩ = .ja ∧ berechtigtUndVerpflichtet .inhaber ⟨true, true⟩ = .ja ∧
    berechtigtUndVerpflichtet .stillerGesellschafter ⟨true, false⟩ = .nein ∧ berechtigtUndVerpflichtet .stillerGesellschafter ⟨false, true⟩ = .nein ∧
    berechtigtUndVerpflichtet .dritter ⟨true, true⟩ = .offen ∧
    berechtigtUndVerpflichtet .inhaber ⟨false, false⟩ = .offen ∧ berechtigtUndVerpflichtet .stillerGesellschafter ⟨false, false⟩ = .offen := by decide

/-- § 179 Abs 2: Bei einem Geschäft im Betrieb ist der stille Gesellschafter nie berechtigt und verpflichtet (`nein`, „allein der Inhaber“). -/
theorem stiller_gesellschafter_nie (b : Bool) : berechtigtUndVerpflichtet .stillerGesellschafter ⟨true, b⟩ = .nein := rfl

/-- RS0075202: Atypisch nur mit beiden Beteiligungen `ja`, sonst offen; dann kein Konkursgläubigerrecht. -/
theorem atypisch_beispiele :
    atypischNachRechtssatz true true = .ja ∧ atypischNachRechtssatz true false = .offen ∧ atypischNachRechtssatz false true = .offen ∧ atypischNachRechtssatz false false = .offen ∧
    konkursteilnahmeAlsGlaeubiger .ja = .nein ∧ konkursteilnahmeAlsGlaeubiger .offen = .offen ∧ konkursteilnahmeAlsGlaeubiger .nein = .offen := by decide

/-- RS0131723: Nicht vereinbart `nein`; vereinbart `offen`; im Anwendungsbereich des § 10 EKEG nichts gesagt; nicht atypisch nichts gesagt. -/
theorem eigenkapital_beispiele :
    einlageEigenkapital .ja true .nein = .nein ∧ einlageEigenkapital .ja true .ja = .offen ∧ einlageEigenkapital .ja true .offen = .offen ∧
    einlageEigenkapital .ja false .nein = .offen ∧ einlageEigenkapital .nein true .nein = .offen ∧ einlageEigenkapital .offen true .nein = .offen := by decide

end AustrianLawLean.UGB.StilleGesellschaft
