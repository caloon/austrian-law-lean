import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Warenkauf

/-!
# Kommissionsgeschäft: Begriff, Pflichten, Weisungen, Preisgrenzen, vorteilhafter Abschluss, Gut bei Ablieferung (§§ 383 bis 388 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 383 (`NOR40070001`), § 384 (`NOR40070002`), § 385 (`NOR40070003`), § 386 (`NOR40070004`), § 387 (`NOR40070005`), § 388 (`NOR40070006`).

Viertes Buch, Dritter Abschnitt „Kommissionsgeschäft“. Modelliert ist, wer Kommissionär und Kommissionsagent ist und wo der Abschnitt gilt (§ 383), die Pflichten des Kommissionärs (Sorgfalt, Interesse, Weisungen, Nachrichten, Ausführungsanzeige, Rechenschaft, Herausgabe, Haftung für die Erfüllung bei nicht namhaft gemachtem Dritten, § 384), die Folgen weisungswidrigen Handelns und die Abweichung bei mutmaßlicher Billigung (§ 385), die Preisgrenzen mit Zurückweisung, Genehmigung durch Schweigen und Deckung des Preisunterschieds (§ 386), der vorteilhaftere Abschluss zugunsten des Kommittenten (§ 387) und die Pflichten bei äußerlich erkennbar beschädigtem oder mangelhaftem Gut samt Notverkauf nach § 373 (§ 388). Preisgrenzen werden in ganzen Cent gerechnet, mit beidseitigen Grenzfällen (gleicher Preis ist weder Abweichung noch Vorteil). Wo der Text einen unbestimmten Begriff nennt („Sorgfalt“, „unverzüglich“, „ständig“, „annehmen darf“, „befürchten lassen“), ist es eine `Wertung`-Eingabe mit Kleene-Logik; wo er zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`. Die Stop-Loss-Order (Rechtssatz zu § 383) ist ein Bankgeschäft und hier nur als Auslöser der Order modelliert. Die Selbsteintrittsregeln (§§ 400 ff) und die Pfandrechts- und Provisionsregeln (§§ 396 ff) stehen in eigenen Modulen. Der Verkauf nach § 373 verwendet die Bausteine von `Warenkauf`. Das Handelsvertretergesetz (zu § 383 Abs 2 Satz 3) ist nicht modelliert.

Zitate:
* **§ 383 UGB:**
  * § 383 Abs 1 Satz 1: „Kommissionär ist, wer es übernimmt, Waren oder Wertpapiere für Rechnung eines anderen (des Kommittenten) in eigenem Namen zu kaufen oder zu verkaufen.“
  * § 383 Abs 1 Satz 2: „Die Vorschriften dieses Abschnitts gelten auch für andere Geschäfte, insbesondere Werklieferungen, die ein Unternehmer für Rechnung eines anderen im eigenen Namen zu schließen übernimmt.“
  * § 383 Abs 2 Satz 1: „Kommissionsagent ist, wer von einem Kommittenten ständig mit Kommissionsgeschäften betraut ist.“
  * § 383 Abs 2 Satz 2: „Die Vorschriften über das Kommissionsgeschäft finden auf das Verhältnis des Kommissionsagenten zu den Kunden Anwendung.“
  * § 383 Abs 2 Satz 3: „Auf das Verhältnis zwischen Kommissionsagenten und Kommittenten sind die Vorschriften des Handelsvertretergesetzes anzuwenden.“
* **§ 384 UGB:**
  * § 384 Abs 1: „Der Kommissionär ist verpflichtet, das übernommene Geschäft mit der Sorgfalt eines ordentlichen Unternehmers auszuführen; er hat hierbei das Interesse des Kommittenten wahrzunehmen und dessen Weisungen zu befolgen.“
  * § 384 Abs 2: „Er hat dem Kommittenten die erforderlichen Nachrichten zu geben, insbesondere von der Ausführung der Kommission unverzüglich Anzeige zu machen; er ist verpflichtet, dem Kommittenten über das Geschäft Rechenschaft abzulegen und ihm dasjenige herauszugeben, was er aus der Geschäftsbesorgung erlangt hat.“
  * § 384 Abs 3: „Der Kommissionär haftet dem Kommittenten für die Erfüllung des Geschäfts, wenn er ihm nicht zugleich mit der Anzeige von der Ausführung der Kommission den Dritten namhaft macht, mit dem er das Geschäft abgeschlossen hat.“
* **§ 385 UGB:**
  * § 385 Abs 1: „Handelt der Kommissionär nicht gemäß den Weisungen des Kommittenten, so ist er diesem zum Ersatze des Schadens verpflichtet; der Kommittent braucht das Geschäft nicht für seine Rechnung gelten zu lassen.“
  * § 385 Abs 2 Satz 1: „Der Kommissionär ist berechtigt, von den Weisungen des Kommittenten abzuweichen, wenn er den Umständen nach annehmen darf, daß dieser bei Kenntnis der Sachlage die Abweichung billigen würde.“
  * § 385 Abs 2 Satz 2: „Der Kommissionär hat vor der Abweichung dem Kommittenten Anzeige zu machen und seine Entschließung abzuwarten, wenn nicht mit dem Aufschub Gefahr verbunden ist.“
* **§ 386 UGB:**
  * § 386 Abs 1: „Hat der Kommissionär unter dem ihm gesetzten Preise verkauft oder hat er den ihm für den Einkauf gesetzten Preis überschritten, so muß der Kommittent, falls er das Geschäft als nicht für seine Rechnung abgeschlossen zurückweisen will, dies unverzüglich auf die Anzeige von der Ausführung des Geschäfts erklären; anderenfalls gilt die Abweichung von der Preisbestimmung als genehmigt.“
  * § 386 Abs 2 Satz 1: „Erbietet sich der Kommissionär zugleich mit der Anzeige von der Ausführung des Geschäfts zur Deckung des Preisunterschieds, so ist der Kommittent zur Zurückweisung nicht berechtigt.“
  * § 386 Abs 2 Satz 2: „Der Anspruch des Kommittenten auf den Ersatz eines den Preisunterschied übersteigenden Schadens bleibt unberührt.“
* **§ 387 UGB:**
  * § 387 Abs 1: „Schließt der Kommissionär zu vorteilhafteren Bedingungen ab, als sie ihm von dem Kommittenten gesetzt worden sind, so kommt dies dem Kommittenten zustatten.“
  * § 387 Abs 2: „Dies gilt insbesondere, wenn der Preis, für welchen der Kommissionär verkauft, den von dem Kommittenten bestimmten niedrigsten Preis übersteigt oder wenn der Preis, für welchen er einkauft, den von dem Kommittenten bestimmten höchsten Preis nicht erreicht.“
* **§ 388 UGB:**
  * § 388 Abs 1: „Befindet sich das Gut, welches dem Kommissionär zugesendet ist, bei der Ablieferung in einem beschädigten oder mangelhaften Zustande, der äußerlich erkennbar ist, so hat der Kommissionär die Rechte gegen den Frachtführer oder Schiffer zu wahren, für den Beweis des Zustandes zu sorgen und dem Kommittenten unverzüglich Nachricht zu geben; im Falle der Unterlassung ist er zum Schadensersatze verpflichtet.“
  * § 388 Abs 2: „Ist das Gut dem Verderb ausgesetzt oder treten später Veränderungen an dem Gute ein, die dessen Entwertung befürchten lassen, und ist keine Zeit vorhanden, die Verfügung des Kommittenten einzuholen, oder ist der Kommittent in der Erteilung der Verfügung säumig, so kann der Kommissionär den Verkauf des Gutes nach Maßgabe der Vorschriften des § 373 bewirken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 383 (5 Treffer, alle gelesen), § 384 bis § 388 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu §§ 384 bis 388 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §384“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 383, OGH **RS0115862** (`ECLI:AT:OGH0002:2001:RS0115862`, 6Ob205/01t; 6Ob209/03h; 6Ob43/05z; 6Ob78/09b; 6Ob252/09s; 6Ob251/09v; 3Ob82/20k; 2020-09-02): »Über den Antrag, auszusprechen, dass die im Erzwingungsverfahren verhängte Strafe nicht vollstreckt werden dürfe, hat das Firmenbuchgericht zu entscheiden.« Gelesen, nicht modelliert: Der Rechtssatz betrifft nach seinem Wortlaut das Firmenbuchverfahren und das Erzwingungsverfahren, nicht das Kommissionsgeschäft.
* § 383, OGH **RS0128900** (`ECLI:AT:OGH0002:2013:RS0128900`, 2Ob74/12i; 6Ob241/17k; 4Ob225/17t; 7Ob17/19d; 4Ob48/20t; 2020-04-07): »Eine Stop-Loss-Order hat den Zweck, das Risiko des Bankkunden zu begrenzen, ihn also gegen drohende Verluste zu schützen und bereits erzielte Gewinne zu sichern.« Gelesen, nicht modelliert (Zweckbeschreibung; sie begründet im Rechtssatz RS0128904 die Rechtsfolge, die `KommissionSelbsteintritt` führt).
* § 383, OGH **RS0128899** (`ECLI:AT:OGH0002:2013:RS0128899`, 2Ob74/12i; 7Ob28/17v; 6Ob241/17k; 4Ob225/17t; 5Ob47/18z; 7Ob17/19d; 4Ob48/20t; 2020-04-07): »Bei der Stop-Loss-Order handelt es sich um einen (bedingten) Verkaufsauftrag für börsegängige Wertpapiere, der nach Erreichen oder Unterschreiten eines Preislimits (Kurses) als unlimitierter Auftrag ins Auftragsbuch gestellt wird.« Im Modell `stopLossAusgeloest`: bei Erreichen (gleich) und Unterschreiten.
* § 383, OGH **RS0123390** (`ECLI:AT:OGH0002:2008:RS0123390`, 2Ob31/07h; 4Ob65/10b; 8Ob25/10z; 2Ob74/12i; 2013-04-25): »Das Kommissionsgeschäft wird durch den Selbsteintritt des Kommissionärs (Bank) zwar nicht zu einem reinen Kaufvertrag, es tritt aber eine kaufvertragliche Rechtsbeziehung zur Kommission hinzu. Deren Regeln werden insofern verdrängt, als sie mit der Position der Parteien als Käufer bzw Verkäufer unvereinbar sind, also vor allem bezüglich der Hauptleistungspflichten.« Modelliert in `KommissionSelbsteintritt` (`kommissionsregelBleibt`).
* § 383, OGH **RS0128904** (`ECLI:AT:OGH0002:2013:RS0128904`, 2Ob74/12i; 2013-04-25): »Hat die Bank durch die Nichtvornahme des Ausführungsgeschäfts trotz der vorhandenen Möglichkeit eines solchen die von ihr aufgrund der Stop-Loss-Order des Bankkunden geschuldete Hauptleistungspflicht verletzt, dann liegt nach der Natur des Geschäfts und dem der Bank bekannten Leistungszweck die verspätete Ausführung einer solchen Order typischerweise nicht mehr im Interesse des Bankkunden (§ 919 Satz 2 ABGB), sodass die Rechtsfolgen eines relativen Fixgeschäfts anzuwenden sind und mit Verstreichen des Erfüllungstags der Vertrag von selbst dahinfiel.« Gelesen; nicht modelliert (relatives Fixgeschäft nach § 919 ABGB, Stop-Loss-Orders von Banken).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (die Rechtssätze zu § 383 betreffen Stop-Loss-Orders und Selbsteintritt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 385 Abs 1 und Abs 2 Satz 1: Der Text sagt, wer nicht nach den Weisungen handelt, ist ersatzpflichtig und der Kommittent braucht das Geschäft nicht gelten zu lassen; Abs 2 Satz 1 sagt, der Kommissionär sei zur Abweichung „berechtigt“, wenn er Billigung annehmen darf. Dass die berechtigte Abweichung die Folgen des Abs 1 ausschließt, ist die Lesart des Modells (`folgenWeisungswidrig`): Abs 2 als Ausnahme von Abs 1. Der Text sagt es nicht ausdrücklich.
* § 385 Abs 2 Satz 2 ordnet die Anzeige vor der Abweichung und das Abwarten an; ob eine unterlassene Anzeige die Berechtigung nach Satz 1 beseitigt, sagt der Text nicht. Das Modell führt die Pflichtverletzung (`anzeigepflichtVerletzt`) getrennt von der Berechtigung.
* § 386 Abs 1 verlangt die Erklärung „unverzüglich auf die Anzeige“; ohne Frist, als `Wertung` geführt. Der Text sagt nichts dazu, wie sich eine Preisabweichung zu einer Weisung (§ 385) verhält; das Modell rechnet § 386 für die Preisgrenze eigenständig.
* § 384 Abs 3: Wer Haftung für die Erfüllung aus anderen Gründen trägt (Delkredere, § 394), steht in `KommissionHaftungForderungen`; § 384 Abs 3 sagt für den Fall der rechtzeitigen Namhaftmachung nichts (`none`).
* § 388 Abs 2 sagt, der Kommissionär „kann“ verkaufen „nach Maßgabe der Vorschriften des § 373“. Das Modell übernimmt Verkaufsart, befugten Unternehmer und Androhung, nicht die Hinterlegung und nicht das Wort „säumiger Käufer“; die Rechnung des Verkaufs (für wen) sagt § 388 nicht.

## Befunde

* **Begriff (`kommissionaer_beispiele`, `agent_beispiele`, `agent_regelwerke`):** Kommissionär ist, wer Waren oder Wertpapiere für Rechnung eines anderen in eigenem Namen kauft oder verkauft; der Abschnitt gilt auch für andere Geschäfte eines Unternehmers für fremde Rechnung im eigenen Namen. Dem Kommissionsagenten gegenüber den Kunden gilt das Kommissionsrecht, gegenüber dem Kommittenten das Handelsvertretergesetz.
* **Preisgrenzen (`preisabweichung_beispiele`, `abweichung_oder_vorteil_nie_beides`, `preisabweichung_vorteil_gleich`):** Bei gleichem Preis gibt es weder eine Abweichung (§ 386) noch einen Vorteil (§ 387); Abweichung und Vorteil schließen einander aus. Ein Verkauf unter dem gesetzten Preis oder ein Einkauf darüber ist die Abweichung, der umgekehrte Fall kommt dem Kommittenten zustatten.
* **Zurückweisung und Genehmigung (`zurueckweisung_beispiele`, `geschaeft_gilt_beispiele`):** Bei Preisabweichung muss der Kommittent unverzüglich zurückweisen, sonst gilt sie als genehmigt; erbietet sich der Kommissionär zugleich mit der Anzeige zur Deckung, kann er nicht zurückweisen. Ein den Preisunterschied übersteigender Schaden bleibt ersatzfähig (`uebersteigender_schaden_beispiele`).
* **Weisungen (`weisungen_beispiele`, `anzeigepflicht_beispiele`):** Weisungswidriges Handeln ohne anzunehmende Billigung führt zu Schadenersatz und Zurückweisungsrecht; die Anzeigepflicht vor einer Abweichung entfällt bei Gefahr im Aufschub.
* **Gut bei Ablieferung (`gut_beispiele`, `notverkauf_beispiele`):** Bei äußerlich erkennbarem Schaden ist der Kommissionär ersatzpflichtig, wenn er die Rechte nicht wahrt, den Beweis nicht sichert oder nicht unverzüglich Nachricht gibt; den Notverkauf darf er nur bei Verderbsgefahr und fehlender Zeit oder Säumnis des Kommittenten in einer nach § 373 zulässigen Art bewirken.

**Annahmen:**
* Preise sind ganze Cent; Preisgrenzen: bei der Verkaufskommission der niedrigste Preis, bei der Einkaufskommission der höchste (§ 387 Abs 2).
* Ob sich ein Kommissionär auf die Billigung berufen darf, ob eine Nachricht unverzüglich war und ob Verderb droht, sind Wertungen der Eingabe.
* Der Unterschied der Preise (`preisunterschied`) ist der Betrag zugunsten des Kommittenten, den der Kommissionär bei Deckung zahlen muss (der Text sagt „Deckung des Preisunterschieds“).

## Nicht modelliert

* Das Handelsvertretergesetz (§ 383 Abs 2 Satz 3) und die Rechtsfolgen der Kommission im Einzelnen (Provision, Pfandrecht: siehe `KommissionProvisionPfandrecht`; Selbsteintritt: `KommissionSelbsteintritt`).
* Wie der Kommissionär die „Rechte gegen den Frachtführer oder Schiffer“ wahrt und wie der Beweis des Zustandes zu sichern ist (§ 388 Abs 1): als Tatsachen der Eingabe.
* Die Höhe des Schadenersatzes nach § 385 Abs 1 und § 388 Abs 1 (Schaden, Kausalität): nur dem Grunde nach.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 383 bis 388 UGB, OGH RS0128899, RS0115862, RS0128900 | `kommissionaer_beispiele`, `preisabweichung_beispiele`, `abweichung_oder_vorteil_nie_beides`, `zurueckweisung_beispiele`, `uebersteigender_schaden_beispiele`, `notverkauf_beispiele`, `stop_loss_grenzfaelle`

namespace AustrianLawLean.UGB.Kommissionsgeschaeft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Warenkauf (Verkaufsart)

/-- Die Art der Kommission. -/
inductive Art where
  /-- Verkaufskommission: Der Kommissionär verkauft; der gesetzte Preis ist der niedrigste (§ 387 Abs 2). -/
  | verkauf
  /-- Einkaufskommission: Der Kommissionär kauft ein; der gesetzte Preis ist der höchste (§ 387 Abs 2). -/
  | einkauf
  deriving DecidableEq, Repr

/-- Die Übernahme eines Geschäfts durch einen Unternehmer für fremde Rechnung. -/
structure Uebernahme where
  /-- Gegenstand sind Waren oder Wertpapiere. -/
  gegenstandWarenOderWertpapiere : Bool
  /-- Das Geschäft ist ein Kauf oder Verkauf. -/
  kaufOderVerkauf : Bool
  /-- Es geschieht für Rechnung eines anderen (des Kommittenten). -/
  fuerRechnungEinesAnderen : Bool
  /-- Es geschieht im eigenen Namen. -/
  inEigenemNamen : Bool
  /-- Der Übernehmende ist ein Unternehmer. -/
  uebernehmerIstUnternehmer : Bool
  deriving DecidableEq, Repr

/-- § 383 Abs 1 Satz 1: Kommissionär ist, wer es übernimmt, Waren oder Wertpapiere für Rechnung eines anderen in eigenem Namen zu kaufen oder zu verkaufen.
    @key 10001702/p383/abs1/satz1 -/
def istKommissionaer (u : Uebernahme) : Bool :=
  u.gegenstandWarenOderWertpapiere && u.kaufOderVerkauf && u.fuerRechnungEinesAnderen && u.inEigenemNamen

/-- § 383 Abs 1 Satz 2: Die Vorschriften des Abschnitts gelten auch für andere Geschäfte, insbesondere Werklieferungen, die ein Unternehmer für Rechnung eines anderen im eigenen Namen zu schließen übernimmt. Gilt der Abschnitt weder nach Satz 1 noch nach Satz 2, sagt § 383 nichts (`offen`, kein `nein`).
    @key 10001702/p383/abs1/satz2 -/
def abschnittGilt (u : Uebernahme) : Wertung :=
  if istKommissionaer u then .ja
  else if u.uebernehmerIstUnternehmer && u.fuerRechnungEinesAnderen && u.inEigenemNamen then .ja
  else .offen

/-- § 383 Abs 2 Satz 1: Kommissionsagent ist, wer von einem Kommittenten ständig mit Kommissionsgeschäften betraut ist („ständig“ ist eine Wertung).
    @key 10001702/p383/abs2/satz1 -/
def istKommissionsagent (vonKommittentenBetraut : Bool) (staendig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool vonKommittentenBetraut) staendig

/-- Das Verhältnis, in dem der Kommissionsagent steht. -/
inductive Verhaeltnis where
  /-- Zu den Kunden. -/
  | zuKunden
  /-- Zum Kommittenten. -/
  | zumKommittenten
  deriving DecidableEq, Repr

/-- Das Regelwerk, das im Verhältnis gilt. -/
inductive Regelwerk where
  /-- Die Vorschriften über das Kommissionsgeschäft. -/
  | kommissionsrecht
  /-- Das Handelsvertretergesetz. -/
  | handelsvertretergesetz
  deriving DecidableEq, Repr

/-- § 383 Abs 2 Satz 2 und 3: Auf das Verhältnis des Kommissionsagenten zu den Kunden finden die Vorschriften über das Kommissionsgeschäft Anwendung, auf das zum Kommittenten das Handelsvertretergesetz.
    @key 10001702/p383/abs2/satz2, 10001702/p383/abs2/satz3 -/
def anzuwendendesRecht : Verhaeltnis → Regelwerk
  | .zuKunden => .kommissionsrecht
  | .zumKommittenten => .handelsvertretergesetz

theorem kommissionaer_beispiele :
    istKommissionaer ⟨true, true, true, true, false⟩ = true ∧ istKommissionaer ⟨false, true, true, true, false⟩ = false ∧
    istKommissionaer ⟨true, false, true, true, false⟩ = false ∧ istKommissionaer ⟨true, true, false, true, false⟩ = false ∧
    istKommissionaer ⟨true, true, true, false, false⟩ = false ∧
    abschnittGilt ⟨true, true, true, true, false⟩ = .ja ∧ abschnittGilt ⟨false, false, true, true, true⟩ = .ja ∧
    abschnittGilt ⟨false, false, true, true, false⟩ = .offen ∧ abschnittGilt ⟨false, false, false, true, true⟩ = .offen ∧
    abschnittGilt ⟨false, false, true, false, true⟩ = .offen := by decide

theorem agent_beispiele :
    istKommissionsagent true .ja = .ja ∧ istKommissionsagent true .nein = .nein ∧ istKommissionsagent false .ja = .nein ∧
    istKommissionsagent true .offen = .offen ∧ istKommissionsagent false .offen = .nein := by decide

/-- Dem Kommissionsagenten gegenüber den Kunden gilt das Kommissionsrecht, gegenüber dem Kommittenten das Handelsvertretergesetz. -/
theorem agent_regelwerke :
    anzuwendendesRecht .zuKunden = .kommissionsrecht ∧ anzuwendendesRecht .zumKommittenten = .handelsvertretergesetz ∧
    anzuwendendesRecht .zuKunden ≠ anzuwendendesRecht .zumKommittenten := by decide

/-- § 384 Abs 1: Der Kommissionär erfüllt seine Ausführungspflichten, wenn er mit der Sorgfalt eines ordentlichen Unternehmers handelt, das Interesse des Kommittenten wahrnimmt und die Weisungen befolgt.
    @key 10001702/p384/abs1 -/
def ausfuehrungspflichtenErfuellt (sorgfaltOrdentlicherUnternehmer interesseWahrgenommen weisungenBefolgt : Wertung) : Wertung :=
  Wertung.und sorgfaltOrdentlicherUnternehmer (Wertung.und interesseWahrgenommen weisungenBefolgt)

/-- § 384 Abs 2: Der Kommissionär gibt die erforderlichen Nachrichten, macht von der Ausführung unverzüglich Anzeige, legt Rechenschaft ab und gibt heraus, was er aus der Geschäftsbesorgung erlangt hat.
    @key 10001702/p384/abs2 -/
def nachrichtenPflichtenErfuellt (erforderlicheNachrichten ausfuehrungsanzeigeUnverzueglich : Wertung) (rechenschaftAbgelegt herausgabeErfolgt : Bool) : Wertung :=
  Wertung.und erforderlicheNachrichten (Wertung.und ausfuehrungsanzeigeUnverzueglich (Wertung.ofBool (rechenschaftAbgelegt && herausgabeErfolgt)))

/-- § 384 Abs 3: Der Kommissionär haftet dem Kommittenten für die Erfüllung des Geschäfts, wenn er den Dritten nicht zugleich mit der Anzeige von der Ausführung namhaft macht; bei rechtzeitiger Namhaftmachung sagt Abs 3 nichts (`none`).
    @key 10001702/p384/abs3 -/
def haftetFuerErfuellung (dritterZugleichMitAnzeigeNamhaftGemacht : Bool) : Option Bool :=
  if dritterZugleichMitAnzeigeNamhaftGemacht then none else some true

theorem pflichten_beispiele :
    ausfuehrungspflichtenErfuellt .ja .ja .ja = .ja ∧ ausfuehrungspflichtenErfuellt .nein .ja .ja = .nein ∧
    ausfuehrungspflichtenErfuellt .ja .nein .offen = .nein ∧ ausfuehrungspflichtenErfuellt .ja .ja .offen = .offen ∧
    nachrichtenPflichtenErfuellt .ja .ja true true = .ja ∧ nachrichtenPflichtenErfuellt .ja .ja false true = .nein ∧
    nachrichtenPflichtenErfuellt .ja .ja true false = .nein ∧ nachrichtenPflichtenErfuellt .ja .offen true true = .offen ∧
    nachrichtenPflichtenErfuellt .nein .offen true true = .nein ∧
    haftetFuerErfuellung false = some true ∧ haftetFuerErfuellung true = none := by decide

/-- § 385 Abs 1 mit Abs 2 Satz 1: Folgen weisungswidrigen Handelns (Schadenersatz dem Grunde nach; der Kommittent braucht das Geschäft nicht für seine Rechnung gelten zu lassen): `ja`, wenn der Kommissionär nicht nach den Weisungen handelt und keine Billigung anzunehmen war; `nein`, wenn die Abweichung berechtigt war (Lesart: Abs 2 Satz 1 als Ausnahme von Abs 1); ohne Abweichung sagt § 385 nichts (`offen`).
    @key 10001702/p385/abs1, 10001702/p385/abs2/satz1 -/
def folgenWeisungswidrig (weisungBefolgt : Bool) (billigungAnzunehmen : Wertung) : Wertung :=
  if weisungBefolgt then .offen else Wertung.nicht billigungAnzunehmen

/-- § 385 Abs 2 Satz 2: Der Kommissionär hat vor der Abweichung Anzeige zu machen und die Entschließung abzuwarten, wenn nicht mit dem Aufschub Gefahr verbunden ist.
    @key 10001702/p385/abs2/satz2 -/
def anzeigepflicht (gefahrMitAufschub : Bool) : Bool := !gefahrMitAufschub

/-- Verletzt der Kommissionär die Anzeige- und Wartepflicht des § 385 Abs 2 Satz 2? Die Pflicht besteht „vor der Abweichung“: weicht er nicht ab, gibt es keine Pflicht und keine Verletzung (`false`); weicht er ab, ist sie verletzt, wenn Aufschub ohne Gefahr möglich war und er nicht angezeigt und abgewartet hat.
    @key 10001702/p385/abs2/satz2 -/
def anzeigepflichtVerletzt (weichtAb gefahrMitAufschub angezeigtUndAbgewartet : Bool) : Bool :=
  weichtAb && anzeigepflicht gefahrMitAufschub && !angezeigtUndAbgewartet

theorem weisungen_beispiele :
    folgenWeisungswidrig false .nein = .ja ∧ folgenWeisungswidrig false .ja = .nein ∧ folgenWeisungswidrig false .offen = .offen ∧
    folgenWeisungswidrig true .nein = .offen ∧ folgenWeisungswidrig true .ja = .offen := by decide

theorem anzeigepflicht_beispiele :
    anzeigepflicht false = true ∧ anzeigepflicht true = false ∧
    anzeigepflichtVerletzt true false false = true ∧ anzeigepflichtVerletzt true false true = false ∧
    anzeigepflichtVerletzt true true false = false ∧ anzeigepflichtVerletzt true true true = false ∧
    anzeigepflichtVerletzt false false false = false ∧ anzeigepflichtVerletzt false false true = false ∧
    anzeigepflichtVerletzt false true false = false ∧ anzeigepflichtVerletzt false true true = false := by decide

/-- § 386 Abs 1 und § 387 Abs 2: Hat der Kommissionär unter dem gesetzten Preis verkauft oder den gesetzten Preis beim Einkauf überschritten? Bei gleichem Preis nicht.
    @key 10001702/p386/abs1 -/
def preisabweichung (art : Art) (gesetzterPreis tatsaechlicherPreis : Nat) : Bool :=
  match art with
  | .verkauf => decide (tatsaechlicherPreis < gesetzterPreis)
  | .einkauf => decide (gesetzterPreis < tatsaechlicherPreis)

/-- § 386 Abs 2: Der Preisunterschied (Deckung des Preisunterschieds): der Betrag, um den der tatsächliche Preis zulasten des Kommittenten vom gesetzten abweicht (0, wenn es keine Abweichung gibt).
    @key 10001702/p386/abs2/satz1 -/
def preisunterschied (art : Art) (gesetzterPreis tatsaechlicherPreis : Nat) : Nat :=
  match art with
  | .verkauf => gesetzterPreis - tatsaechlicherPreis
  | .einkauf => tatsaechlicherPreis - gesetzterPreis

/-- § 386 Abs 2 Satz 1: Erbietet sich der Kommissionär zugleich mit der Anzeige zur Deckung des Preisunterschieds, ist der Kommittent zur Zurückweisung nicht berechtigt (`some false`); sonst ist er bei Abweichung zurückweisungsberechtigt (`some true`, unverzüglich). Ohne Preisabweichung sagt § 386 nichts (`none`).
    @key 10001702/p386/abs2/satz1 -/
def zurueckweisungBerechtigt (abweichung deckungZugleichMitAnzeigeErboten : Bool) : Option Bool :=
  if abweichung then some (!deckungZugleichMitAnzeigeErboten) else none

/-- § 386 Abs 1: Gilt das Geschäft für Rechnung des Kommittenten? Bei Preisabweichung `ja`, wenn der Kommissionär die Deckung zugleich mit der Anzeige erbietet (keine Zurückweisung möglich) oder der Kommittent nicht unverzüglich zurückweist („gilt als genehmigt“); `nein`, wenn er unverzüglich zurückweist; ohne Abweichung sagt § 386 nichts (`offen`).
    @key 10001702/p386/abs1 -/
def geschaeftGiltFuerKommittenten (abweichung deckungZugleichMitAnzeigeErboten : Bool) (unverzueglichZurueckgewiesen : Wertung) : Wertung :=
  if !abweichung then .offen
  else if deckungZugleichMitAnzeigeErboten then .ja
  else Wertung.nicht unverzueglichZurueckgewiesen

/-- § 386 Abs 2 Satz 2: Der Anspruch auf Ersatz eines den Preisunterschied übersteigenden Schadens bleibt unberührt: der übersteigende Teil des Schadens (0, wenn der Schaden den Unterschied nicht übersteigt).
    @key 10001702/p386/abs2/satz2 -/
def uebersteigenderSchaden (schaden preisunterschied : Nat) : Nat := schaden - preisunterschied

theorem preisabweichung_beispiele :
    preisabweichung .verkauf 100 99 = true ∧ preisabweichung .verkauf 100 100 = false ∧ preisabweichung .verkauf 100 101 = false ∧
    preisabweichung .einkauf 100 101 = true ∧ preisabweichung .einkauf 100 100 = false ∧ preisabweichung .einkauf 100 99 = false ∧
    preisunterschied .verkauf 100 99 = 1 ∧ preisunterschied .verkauf 100 100 = 0 ∧ preisunterschied .einkauf 100 101 = 1 ∧
    preisunterschied .einkauf 100 100 = 0 := by decide

theorem zurueckweisung_beispiele :
    zurueckweisungBerechtigt true false = some true ∧ zurueckweisungBerechtigt true true = some false ∧
    zurueckweisungBerechtigt false false = none ∧ zurueckweisungBerechtigt false true = none := by decide

theorem geschaeft_gilt_beispiele :
    geschaeftGiltFuerKommittenten true false .nein = .ja ∧ geschaeftGiltFuerKommittenten true false .ja = .nein ∧
    geschaeftGiltFuerKommittenten true false .offen = .offen ∧ geschaeftGiltFuerKommittenten true true .ja = .ja ∧
    geschaeftGiltFuerKommittenten false false .ja = .offen := by decide

theorem uebersteigender_schaden_beispiele :
    uebersteigenderSchaden 150 100 = 50 ∧ uebersteigenderSchaden 100 100 = 0 ∧ uebersteigenderSchaden 99 100 = 0 := by decide

/-- § 387 Abs 1 und 2: Schließt der Kommissionär zu vorteilhafteren Bedingungen ab, kommt dies dem Kommittenten zustatten. Beim Preis: verkauft er über dem niedrigsten Preis oder kauft er unter dem höchsten Preis ein; bei gleichem Preis nicht.
    @key 10001702/p387/abs2 -/
def preisVorteil (art : Art) (gesetzterPreis tatsaechlicherPreis : Nat) : Bool :=
  preisabweichung art tatsaechlicherPreis gesetzterPreis

/-- § 387 Abs 1: Vorteilhaftere Bedingungen kommen dem Kommittenten zustatten; der Preisvorteil (Abs 2) steht fest, sonstige Bedingungen sind eine Wertung.
    @key 10001702/p387/abs1 -/
def kommtKommittentenZustatten (preisvorteil : Bool) (sonstigeBedingungenVorteilhafter : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool preisvorteil) sonstigeBedingungenVorteilhafter

/-- Der Preisvorteil nach § 387 Abs 2 ist genau die vertauschte Preisabweichung nach § 386. -/
theorem preisabweichung_vorteil_gleich (art : Art) (g t : Nat) :
    preisVorteil art g t = preisabweichung art t g := rfl

/-- Abweichung zulasten und Vorteil zugunsten des Kommittenten schließen einander aus; bei gleichem Preis gibt es keines von beiden. -/
theorem abweichung_oder_vorteil_nie_beides (art : Art) (g t : Nat) :
    ¬ (preisabweichung art g t = true ∧ preisVorteil art g t = true) ∧
    (g = t → preisabweichung art g t = false ∧ preisVorteil art g t = false) := by
  cases art <;> simp [preisVorteil, preisabweichung] <;> omega

theorem vorteil_beispiele :
    preisVorteil .verkauf 100 101 = true ∧ preisVorteil .verkauf 100 100 = false ∧ preisVorteil .verkauf 100 99 = false ∧
    preisVorteil .einkauf 100 99 = true ∧ preisVorteil .einkauf 100 100 = false ∧ preisVorteil .einkauf 100 101 = false ∧
    kommtKommittentenZustatten true .nein = .ja ∧ kommtKommittentenZustatten false .ja = .ja ∧
    kommtKommittentenZustatten false .nein = .nein ∧ kommtKommittentenZustatten false .offen = .offen ∧
    kommtKommittentenZustatten true .offen = .ja := by decide

/-- § 388 Abs 1: Ist das Gut bei der Ablieferung äußerlich erkennbar beschädigt oder mangelhaft, hat der Kommissionär die Rechte gegen den Frachtführer zu wahren, den Beweis zu sichern und dem Kommittenten unverzüglich Nachricht zu geben; im Falle der Unterlassung ist er zum Schadenersatz verpflichtet (dem Grunde nach). Ist der Schaden nicht äußerlich erkennbar, sagt Abs 1 nichts (`offen`).
    @key 10001702/p388/abs1 -/
def ersatzpflichtAbs1 (beschaedigtOderMangelhaft ausserlichErkennbar rechteGewahrt beweisGesichert : Bool) (nachrichtUnverzueglich : Wertung) : Wertung :=
  if beschaedigtOderMangelhaft && ausserlichErkennbar then
    Wertung.nicht (Wertung.und (Wertung.ofBool (rechteGewahrt && beweisGesichert)) nachrichtUnverzueglich)
  else .offen

/-- § 388 Abs 2: Voraussetzungen des Verkaufs: Das Gut ist dem Verderb ausgesetzt oder es treten Veränderungen ein, die die Entwertung befürchten lassen (Wertung), und keine Zeit ist vorhanden, die Verfügung des Kommittenten einzuholen, oder der Kommittent ist säumig.
    @key 10001702/p388/abs2 -/
def notverkaufVoraussetzungen (verderbOderEntwertungBefuerchtet : Wertung) (keineZeitFuerVerfuegung kommittentSaeumig : Bool) : Wertung :=
  Wertung.und verderbOderEntwertungBefuerchtet (Wertung.ofBool (keineZeitFuerVerfuegung || kommittentSaeumig))

/-- § 388 Abs 2: Der Kommissionär kann den Verkauf des Gutes nach Maßgabe des § 373 bewirken: bei den Voraussetzungen, in zulässiger Verkaufsart (`Warenkauf.verkaufsartZulaessig`), durch einen befugten Unternehmer und mit genügender Androhung (`Warenkauf.androhungGenuegt`).
    @key 10001702/p388/abs2 -/
def notverkaufBefugt (voraussetzungen : Wertung) (art : Verkaufsart) (hatBoersenOderMarktpreis zumLaufendenPreis : Bool)
    (befugterUnternehmer androhungGenuegt : Wertung) : Wertung :=
  Wertung.und voraussetzungen
    (Wertung.und (Wertung.ofBool (Warenkauf.verkaufsartZulaessig hatBoersenOderMarktpreis zumLaufendenPreis art))
      (Wertung.und befugterUnternehmer androhungGenuegt))

theorem gut_beispiele :
    ersatzpflichtAbs1 true true true true .ja = .nein ∧ ersatzpflichtAbs1 true true false true .ja = .ja ∧
    ersatzpflichtAbs1 true true true false .ja = .ja ∧ ersatzpflichtAbs1 true true true true .nein = .ja ∧
    ersatzpflichtAbs1 true true true true .offen = .offen ∧ ersatzpflichtAbs1 true true false true .offen = .ja ∧
    ersatzpflichtAbs1 true false false false .nein = .offen ∧ ersatzpflichtAbs1 false true false false .nein = .offen := by decide

theorem notverkauf_beispiele :
    notverkaufVoraussetzungen .ja true false = .ja ∧ notverkaufVoraussetzungen .ja false true = .ja ∧
    notverkaufVoraussetzungen .ja false false = .nein ∧ notverkaufVoraussetzungen .nein true true = .nein ∧
    notverkaufVoraussetzungen .offen true false = .offen ∧
    notverkaufBefugt .ja .oeffentlicheVersteigerung false false .ja .ja = .ja ∧
    notverkaufBefugt .ja .freihaendig true true .ja .ja = .ja ∧ notverkaufBefugt .ja .freihaendig false true .ja .ja = .nein ∧
    notverkaufBefugt .ja .freihaendig true false .ja .ja = .nein ∧ notverkaufBefugt .nein .oeffentlicheVersteigerung false false .ja .ja = .nein ∧
    notverkaufBefugt .ja .oeffentlicheVersteigerung false false .nein .ja = .nein ∧ notverkaufBefugt .ja .oeffentlicheVersteigerung false false .ja .nein = .nein ∧
    notverkaufBefugt .ja .oeffentlicheVersteigerung false false .offen .ja = .offen := by decide

/-- § 383, RS0128899: Die Stop-Loss-Order wird als unlimitierter Auftrag ins Auftragsbuch gestellt, sobald das Preislimit erreicht oder unterschritten ist. -/
def stopLossAusgeloest (preislimit kurs : Nat) : Bool := decide (kurs ≤ preislimit)

/-- Grenzfälle (RS0128899, beidseitig): Unterschreiten und Erreichen lösen aus, Überschreiten nicht. -/
theorem stop_loss_grenzfaelle :
    stopLossAusgeloest 100 99 = true ∧ stopLossAusgeloest 100 100 = true ∧ stopLossAusgeloest 100 101 = false := by decide

end AustrianLawLean.UGB.Kommissionsgeschaeft
