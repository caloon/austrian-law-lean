import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Kommissionsgeschaeft
import AustrianLawLean.UGB.KommissionProvisionPfandrecht

/-!
# Speditionsgeschäft: Spediteur, Pflichten, Provision, Pfandrecht, Zwischenspediteur, Selbsteintritt (§§ 407 bis 412 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 407 (`NOR40070032`), § 408 (`NOR40070033`), § 409 (`NOR40070034`), § 410 (`NOR40070035`), § 411 (`NOR40070036`), § 412 (`NOR40070037`).

Viertes Buch, Vierter Abschnitt „Speditionsgeschäft“. Modelliert ist, wer Spediteur ist und dass für ihn, soweit der Abschnitt nichts regelt, das Kommissionsrecht gilt (§ 407), seine Pflichten bei der Versendung und die Obergrenze der berechneten Fracht (§ 408), wann er die Provision fordern kann (§ 409), sein gesetzliches Pfandrecht (§ 410), der Übergang von Forderung und Pfandrecht beim Zwischenspediteur (§ 411) und der Selbsteintritt mit den Ansprüchen eines Frachtführers (§ 412). Die Spedition zu festen Spesen und die Sammelladung (§ 413) und die Verjährung (§ 414) stehen in `SpeditionFesteSpesenVerjaehrung`. Beträge sind ganze Cent. Die Pflichten des Spediteurs bei Ausführung rechnet wie § 384 Abs 1 das Modul `Kommissionsgeschaeft` (`ausfuehrungspflichtenErfuellt`), das Pfandrecht verwendet die Besitzformel von `KommissionProvisionPfandrecht`. Das Frachtgeschäft (§§ 425 ff) ist nicht Teil des Pakets.

Zitate:
* **§ 407 UGB:**
  * § 407 Abs 1: „Spediteur ist, wer es übernimmt, Güterversendungen durch Frachtführer oder durch Verfrachter von Seeschiffen für Rechnung eines anderen (des Versenders) in eigenem Namen zu besorgen.“
  * § 407 Abs 2: „Auf die Rechte und Pflichten des Spediteurs finden, soweit dieser Abschnitt keine Vorschriften enthält, die für den Kommissionär geltenden Vorschriften, insbesondere die Vorschriften der §§ 388 bis 390 über die Empfangnahme, die Aufbewahrung und die Versicherung des Gutes, Anwendung.“
* **§ 408 UGB:**
  * § 408 Abs 1: „Der Spediteur hat die Versendung, insbesondere die Wahl der Frachtführer, Verfrachter und Zwischenspediteure, mit der Sorgfalt eines ordentlichen Unternehmers auszuführen; er hat hierbei das Interesse des Versenders wahrzunehmen und dessen Weisungen zu befolgen.“
  * § 408 Abs 2: „Der Spediteur ist nicht berechtigt, dem Versender eine höhere als die mit dem Frachtführer oder dem Verfrachter bedungene Fracht zu berechnen.“
* **§ 409 UGB:**
  * § 409: „Der Spediteur hat die Provision zu fordern, wenn das Gut dem Frachtführer oder dem Verfrachter zur Beförderung übergeben ist.“
* **§ 410 UGB:**
  * § 410: „Der Spediteur hat wegen der Fracht, der Provision, der Auslagen und Verwendungen sowie wegen der auf das Gut gegebenen Vorschüsse ein Pfandrecht an dem Gute, sofern er es noch im Besitze hat, insbesondere mittelst Konnossements, Ladescheins oder Lagerscheins darüber verfügen kann.“
* **§ 411 UGB:**
  * § 411 Abs 1: „Bedient sich der Spediteur eines Zwischenspediteurs, so hat dieser zugleich die seinem Vormanne zustehenden Rechte, insbesondere dessen Pfandrecht, auszuüben.“
  * § 411 Abs 2 Satz 1: „Soweit der Vormann wegen seiner Forderung von dem Nachmanne befriedigt wird, geht die Forderung und das Pfandrecht des Vormanns auf den Nachmann über.“
  * § 411 Abs 2 Satz 2: „Dasselbe gilt von der Forderung und dem Pfandrecht des Frachtführers, soweit der Zwischenspediteur ihn befriedigt.“
* **§ 412 UGB:**
  * § 412 Abs 1: „Der Spediteur ist, wenn nicht ein anderes bestimmt ist, befugt, die Beförderung des Gutes selbst auszuführen.“
  * § 412 Abs 2: „Macht er von dieser Befugnis Gebrauch, so hat er zugleich die Rechte und Pflichten eines Frachtführers oder Verfrachters; er kann die Provision, die bei Speditionsgeschäften sonst regelmäßig vorkommenden Kosten sowie die gewöhnliche Fracht verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 407 bis § 412 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. **Keine Rechtssätze gefunden** (0 Treffer heißt nur: unter „UGB §407“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze gefunden).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 407 Abs 2 sagt, auf die Rechte und Pflichten des Spediteurs fänden die Kommissionsvorschriften Anwendung, „soweit dieser Abschnitt keine Vorschriften enthält“, „insbesondere“ die §§ 388 bis 390. Welche Frage der Abschnitt „enthält“, ist eine Auslegungsfrage; das Modell nimmt sie als Eingabe (`anzuwendendesRecht`), nicht als Wertung.
* § 408 Abs 1 verlangt bei der Wahl der Frachtführer, Verfrachter und Zwischenspediteure die Sorgfalt eines ordentlichen Unternehmers; ob die Wahl auch bei der übrigen Ausführung zählt, ist ein Fall der Sorgfalt von § 384 Abs 1; das Modell führt die Wahl getrennt (`wahlDerBeteiligtenSorgfaeltig`).
* § 408 Abs 2 verbietet eine höhere als die bedungene Fracht; die Rechnung einer niedrigeren Fracht regelt der Text nicht (`berechtigtZurBerechnungAbs2`: bei niedrigerer oder gleicher Fracht `offen`; § 408 Abs 2 sagt weder, dass die Berechnung zulässig ist, noch, dass der Spediteur die Differenz behalten darf). Bei der Spedition zu festen Spesen gilt § 413 statt § 408 Abs 2 (`SpeditionFesteSpesenVerjaehrung`).
* § 409 sagt, der Spediteur habe die Provision „zu fordern“, wenn das Gut übergeben ist; ob er sie früher fordern kann (zum Beispiel bei vereinbarter Vorauszahlung), sagt der Text nicht (`offen`).
* § 411 Abs 2 sagt, Forderung und Pfandrecht gingen „soweit“ über, als der Vormann befriedigt wird; ob der Übergang anteilig oder zugleich mit der Zahlung eintritt, sagt der Text nicht; das Modell rechnet nach dem Betrag.

## Befunde

* **Spediteur und Recht (`spediteur_beispiele`, `recht_beispiele`):** Spediteur ist, wer Güterversendungen durch Frachtführer oder Verfrachter für Rechnung eines anderen in eigenem Namen besorgt; für Fragen, die der Abschnitt nicht regelt, gilt das Kommissionsrecht, ausdrücklich die §§ 388 bis 390.
* **Pflichten und Fracht (`pflichten_beispiele`, `fracht_beispiele`):** Die Wahl der Beteiligten und die Ausführung brauchen die Sorgfalt eines ordentlichen Unternehmers; der Spediteur darf nicht mehr als die bedungene Fracht berechnen (gleich genügt).
* **Provision und Pfandrecht (`provision_beispiele`, `pfandrecht_beispiele`, `pfandrecht_ohne_besitz`):** Die Provision ist zu fordern, wenn das Gut dem Frachtführer übergeben ist; das Pfandrecht entsteht nur bei Besitz oder Verfügungsmacht mittels Papier und sichert die genannten Forderungen.
* **Zwischenspediteur (`uebergang_beispiele`, `uebergang_frachtfuehrer_gleich`, `uebergang_summe`):** Der Nachmann übt die Rechte des Vormanns aus; Forderung und Pfandrecht gehen über, soweit der Vormann befriedigt wird, derselbe Übergang gilt für den Frachtführer; der Übergang ist nie größer als die Forderung oder die Befriedigung.
* **Selbsteintritt (`selbsteintritt_beispiele`, `verlangbar_beispiele`):** Der Spediteur darf selbst befördern, wenn nichts anderes bestimmt ist; er hat dann die Rechte und Pflichten eines Frachtführers und kann Provision, regelmäßige Kosten und die gewöhnliche Fracht verlangen.

**Annahmen:**
* Beträge sind ganze Cent; „Sorgfalt“, die Wahl der Beteiligten und die Übereinstimmung mit Weisungen sind Wertungen der Eingabe.
* Die Forderung des Vormanns und die Befriedigung sind Beträge; der Übergang des Pfandrechts folgt dem der Forderung (Nebenrecht, nicht eigens gerechnet).

## Nicht modelliert

* Die Rechte und Pflichten eines Frachtführers selbst (§§ 425 ff, außerhalb des Pakets) und die Rechtsfolgen des Selbsteintritts im Einzelnen; die Haftung des Spediteurs für Verlust (§ 414, siehe `SpeditionFesteSpesenVerjaehrung`).
* Der gutgläubige Pfandrechtserwerb nach § 367 (siehe `WertpapierePfandrecht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 407 bis 412 UGB | `spediteur_beispiele`, `recht_beispiele`, `fracht_beispiele`, `pfandrecht_ohne_besitz`, `uebergang_beispiele`, `uebergang_summe`, `selbsteintritt_beispiele`

namespace AustrianLawLean.UGB.Speditionsgeschaeft

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Übernahme einer Güterversendung. -/
structure Uebernahme where
  /-- Es geht um Güterversendungen durch Frachtführer oder durch Verfrachter von Seeschiffen. -/
  versendungDurchFrachtfuehrerOderVerfrachter : Bool
  /-- Die Besorgung geschieht für Rechnung eines anderen (des Versenders). -/
  fuerRechnungEinesAnderen : Bool
  /-- Sie geschieht im eigenen Namen. -/
  inEigenemNamen : Bool
  deriving DecidableEq, Repr

/-- § 407 Abs 1: Spediteur ist, wer es übernimmt, Güterversendungen durch Frachtführer oder durch Verfrachter von Seeschiffen für Rechnung eines anderen in eigenem Namen zu besorgen.
    @key 10001702/p407/abs1 -/
def istSpediteur (u : Uebernahme) : Bool :=
  u.versendungDurchFrachtfuehrerOderVerfrachter && u.fuerRechnungEinesAnderen && u.inEigenemNamen

/-- Das Regelwerk, das für eine Frage des Spediteurs gilt. -/
inductive Regelwerk where
  /-- Die Vorschriften des Vierten Abschnitts (Speditionsgeschäft). -/
  | speditionsabschnitt
  /-- Die für den Kommissionär geltenden Vorschriften. -/
  | kommissionsrecht
  deriving DecidableEq, Repr

/-- § 407 Abs 2: Auf die Rechte und Pflichten des Spediteurs finden, soweit dieser Abschnitt keine Vorschriften enthält, die für den Kommissionär geltenden Vorschriften Anwendung.
    @key 10001702/p407/abs2 -/
def anzuwendendesRecht (abschnittEnthaeltVorschrift : Bool) : Regelwerk :=
  if abschnittEnthaeltVorschrift then .speditionsabschnitt else .kommissionsrecht

/-- § 407 Abs 2: „insbesondere“ die §§ 388 bis 390 über die Empfangnahme, Aufbewahrung und Versicherung des Gutes.
    @key 10001702/p407/abs2 -/
def insbesondereGenannt (paragraph : Nat) : Bool := decide (388 ≤ paragraph ∧ paragraph ≤ 390)

theorem spediteur_beispiele :
    istSpediteur ⟨true, true, true⟩ = true ∧ istSpediteur ⟨false, true, true⟩ = false ∧
    istSpediteur ⟨true, false, true⟩ = false ∧ istSpediteur ⟨true, true, false⟩ = false := by decide

theorem recht_beispiele :
    anzuwendendesRecht false = .kommissionsrecht ∧ anzuwendendesRecht true = .speditionsabschnitt ∧
    insbesondereGenannt 387 = false ∧ insbesondereGenannt 388 = true ∧ insbesondereGenannt 389 = true ∧
    insbesondereGenannt 390 = true ∧ insbesondereGenannt 391 = false := by decide

/-- § 408 Abs 1: Die Versendung, insbesondere die Wahl der Frachtführer, Verfrachter und Zwischenspediteure, geschieht mit der Sorgfalt eines ordentlichen Unternehmers; der Spediteur nimmt das Interesse des Versenders wahr und befolgt dessen Weisungen (wie § 384 Abs 1, `Kommissionsgeschaeft.ausfuehrungspflichtenErfuellt`).
    @key 10001702/p408/abs1 -/
def versendungPflichtenErfuellt (wahlDerBeteiligtenSorgfaeltig sonstigeAusfuehrungSorgfaeltig interesseWahrgenommen weisungenBefolgt : Wertung) : Wertung :=
  Kommissionsgeschaeft.ausfuehrungspflichtenErfuellt (Wertung.und wahlDerBeteiligtenSorgfaeltig sonstigeAusfuehrungSorgfaeltig) interesseWahrgenommen weisungenBefolgt

/-- § 408 Abs 2: Der Spediteur ist nicht berechtigt, dem Versender eine höhere als die mit dem Frachtführer oder Verfrachter bedungene Fracht zu berechnen: Übersteigt die berechnete Fracht die bedungene, ist er dazu nicht berechtigt (`nein`); sonst (niedriger oder gleich) sagt Abs 2 nichts (`offen`), insbesondere nicht, dass die Berechnung zulässig ist.
    @key 10001702/p408/abs2 -/
def berechtigtZurBerechnungAbs2 (berechneteFracht bedungeneFracht : Nat) : Wertung :=
  if bedungeneFracht < berechneteFracht then .nein else .offen

theorem pflichten_beispiele :
    versendungPflichtenErfuellt .ja .ja .ja .ja = .ja ∧ versendungPflichtenErfuellt .nein .ja .ja .ja = .nein ∧
    versendungPflichtenErfuellt .ja .nein .ja .ja = .nein ∧ versendungPflichtenErfuellt .ja .ja .offen .ja = .offen ∧
    versendungPflichtenErfuellt .offen .ja .ja .nein = .nein := by decide

theorem fracht_beispiele :
    berechtigtZurBerechnungAbs2 100 100 = .offen ∧ berechtigtZurBerechnungAbs2 99 100 = .offen ∧ berechtigtZurBerechnungAbs2 101 100 = .nein := by decide

/-- § 409: Der Spediteur hat die Provision zu fordern, wenn das Gut dem Frachtführer oder Verfrachter zur Beförderung übergeben ist (`ja`); vorher sagt der Text nichts (`offen`).
    @key 10001702/p409/t1 -/
def provisionFaellig (gutUebergeben : Bool) : Wertung := if gutUebergeben then .ja else .offen

theorem provision_beispiele : provisionFaellig true = .ja ∧ provisionFaellig false = .offen := by decide

/-- Die Forderungen, die das Pfandrecht des Spediteurs nach § 410 sichert. -/
inductive Forderungsart where
  /-- Die Fracht. -/
  | fracht
  /-- Die Provision. -/
  | provision
  /-- Die Auslagen und Verwendungen. -/
  | auslagenUndVerwendungen
  /-- Die auf das Gut gegebenen Vorschüsse. -/
  | vorschuss
  /-- Eine nicht genannte Forderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 410: Die genannten Forderungen sind gesichert (`ja`); eine nicht genannte ist nicht geregelt (`offen`).
    @key 10001702/p410/t1 -/
def gesichertDurchPfandrecht : Forderungsart → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- § 410: Der Spediteur hat das Pfandrecht an dem Gut, sofern er es noch im Besitz hat, insbesondere mittels Konnossement, Ladeschein oder Lagerschein darüber verfügen kann; ohne Besitz und Verfügungsmacht besteht es nicht (`nein`, „sofern“). Die Besitzformel ist die von § 397 (`KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht`).
    @key 10001702/p410/t1 -/
def pfandrecht (imBesitz verfuegtMittelsPapier : Bool) (f : Forderungsart) : Wertung :=
  if KommissionProvisionPfandrecht.besitzOderVerfuegungsmacht imBesitz verfuegtMittelsPapier then gesichertDurchPfandrecht f else .nein

theorem pfandrecht_beispiele :
    pfandrecht true false .fracht = .ja ∧ pfandrecht false true .provision = .ja ∧ pfandrecht true false .auslagenUndVerwendungen = .ja ∧
    pfandrecht true false .vorschuss = .ja ∧ pfandrecht true false .sonstige = .offen ∧ pfandrecht false false .fracht = .nein := by decide

/-- Ohne Besitz und ohne Verfügungsmacht entsteht kein Pfandrecht, für keine Forderung. -/
theorem pfandrecht_ohne_besitz (f : Forderungsart) : pfandrecht false false f = .nein := by
  cases f <;> rfl

/-- § 411 Abs 1: Bedient sich der Spediteur eines Zwischenspediteurs, hat dieser zugleich die seinem Vormann zustehenden Rechte, insbesondere dessen Pfandrecht, auszuüben (`some true`); ohne Zwischenspediteur sagt Abs 1 nichts (`none`).
    @key 10001702/p411/abs1 -/
def uebtRechteDesVormannsAus (bedientSichZwischenspediteurs : Bool) : Option Bool :=
  if bedientSichZwischenspediteurs then some true else none

/-- § 411 Abs 2 Satz 1: Soweit der Vormann wegen seiner Forderung von dem Nachmann befriedigt wird, geht die Forderung (und das Pfandrecht) auf den Nachmann über: der übergehende Betrag.
    @key 10001702/p411/abs2/satz1 -/
def uebergang (forderungDesVormanns befriedigtDurchNachmann : Nat) : Nat := min forderungDesVormanns befriedigtDurchNachmann

/-- Der Teil der Forderung, der beim Vormann bleibt. -/
def verbleibtBeimVormann (forderungDesVormanns befriedigtDurchNachmann : Nat) : Nat :=
  forderungDesVormanns - uebergang forderungDesVormanns befriedigtDurchNachmann

/-- § 411 Abs 2 Satz 2: Dasselbe gilt von der Forderung und dem Pfandrecht des Frachtführers, soweit der Zwischenspediteur ihn befriedigt.
    @key 10001702/p411/abs2/satz2 -/
def uebergangFrachtfuehrer (forderungDesFrachtfuehrers befriedigtDurchZwischenspediteur : Nat) : Nat :=
  uebergang forderungDesFrachtfuehrers befriedigtDurchZwischenspediteur

theorem uebergang_beispiele :
    uebergang 100 100 = 100 ∧ uebergang 100 60 = 60 ∧ uebergang 60 100 = 60 ∧ uebergang 100 0 = 0 ∧
    verbleibtBeimVormann 100 60 = 40 ∧ verbleibtBeimVormann 100 100 = 0 ∧ verbleibtBeimVormann 60 100 = 0 ∧
    uebtRechteDesVormannsAus true = some true ∧ uebtRechteDesVormannsAus false = none := by decide

/-- Für den Frachtführer gilt derselbe Übergang wie für den Vormann. -/
theorem uebergang_frachtfuehrer_gleich (a b : Nat) : uebergangFrachtfuehrer a b = uebergang a b := rfl

/-- Der Übergang ist nie größer als die Forderung oder die Befriedigung, und er und der Rest ergeben die Forderung. -/
theorem uebergang_summe (a b : Nat) :
    uebergang a b ≤ a ∧ uebergang a b ≤ b ∧ uebergang a b + verbleibtBeimVormann a b = a := by
  simp only [uebergang, verbleibtBeimVormann]; omega

/-- § 412 Abs 1: Der Spediteur ist, wenn nicht ein anderes bestimmt ist, befugt, die Beförderung des Gutes selbst auszuführen (`ja`); ist anderes bestimmt, nicht (`nein`).
    @key 10001702/p412/abs1 -/
def selbsteintrittBefugt (anderesBestimmt : Bool) : Wertung := if anderesBestimmt then .nein else .ja

/-- § 412 Abs 2: Macht der Spediteur von der Befugnis Gebrauch, hat er zugleich die Rechte und Pflichten eines Frachtführers (`some true`); sonst sagt der Absatz nichts (`none`).
    @key 10001702/p412/abs2 -/
def hatFrachtfuehrerRechteUndPflichten (gebrauchVonBefugnis : Bool) : Option Bool :=
  if gebrauchVonBefugnis then some true else none

/-- § 412 Abs 2: Er kann die Provision, die bei Speditionsgeschäften sonst regelmäßig vorkommenden Kosten sowie die gewöhnliche Fracht verlangen (Summe in Cent); ohne Gebrauch der Befugnis sagt der Absatz nichts (`none`).
    @key 10001702/p412/abs2 -/
def verlangbar (gebrauchVonBefugnis : Bool) (provision regelmaessigeKosten gewoehnlicheFracht : Nat) : Option Nat :=
  if gebrauchVonBefugnis then some (provision + regelmaessigeKosten + gewoehnlicheFracht) else none

theorem selbsteintritt_beispiele :
    selbsteintrittBefugt false = .ja ∧ selbsteintrittBefugt true = .nein ∧
    hatFrachtfuehrerRechteUndPflichten true = some true ∧ hatFrachtfuehrerRechteUndPflichten false = none := by decide

theorem verlangbar_beispiele :
    verlangbar true 50 7 300 = some 357 ∧ verlangbar false 50 7 300 = none ∧ verlangbar true 0 0 0 = some 0 := by decide

end AustrianLawLean.UGB.Speditionsgeschaeft
