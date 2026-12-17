import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Frachtgeschaeft

/-!
# Haftung für Gehilfen und mehrere aufeinanderfolgende Frachtführer (§§ 431, 432 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 431 (`NOR40070055`), § 432 (`NOR40070056`).

Viertes Buch, Sechster Abschnitt „Frachtgeschäft“, zweiter Teil. Modelliert ist, dass der Frachtführer ein Verschulden seiner Leute und anderer Personen, deren er sich bei der Ausführung der Beförderung bedient, wie eigenes vertritt (§ 431), und die Kette mehrerer Frachtführer: Der erste haftet bis zur Ablieferung, der nachfolgende, der das Gut mit dem ursprünglichen Frachtbrief annimmt, tritt in den Frachtvertrag ein, und der Rückgriff geht gegen den Verschulder, sonst tragen die Beteiligten den Schaden nach dem Verhältnis ihrer Anteile an der Fracht, soweit nicht feststeht, dass der Schaden nicht auf ihrer Strecke entstand (§ 432). Die Haftung des Frachtführers selbst (§ 429) und die Verschuldenslesarten stehen in `Frachtgeschaeft` und `Lagergeschaeft`; Verfügungsrecht und Empfänger (§§ 433 bis 436) im Modul `VerfuegungsrechtEmpfaenger`. Beträge sind ganze Cent. Wo der Text einen unbestimmten Begriff nennt („Verschulden“), ist es eine `Wertung`-Eingabe mit Kleene-Logik; wo er zu einem Fall schweigt, ist das Ergebnis `offen`, nie `nein`, es sei denn, der Tatbestand der Vorschrift ist feststehend nicht erfüllt.

Zitate:
* **§ 431 UGB:**
  * § 431: „Der Frachtführer hat ein Verschulden seiner Leute und ein Verschulden anderer Personen, deren er sich bei der Ausführung der Beförderung bedient, in gleichem Umfange zu vertreten wie eigenes Verschulden.“
* **§ 432 UGB:**
  * § 432 Abs 1: „Übergibt der Frachtführer zur Ausführung der von ihm übernommenen Beförderung das Gut einem anderen Frachtführer, so haftet er für die Ausführung der Beförderung bis zur Ablieferung des Gutes an den Empfänger.“
  * § 432 Abs 2: „Der nachfolgende Frachtführer tritt dadurch, daß er das Gut mit dem ursprünglichen Frachtbrief annimmt, diesem gemäß in den Frachtvertrag ein und übernimmt die selbständige Verpflichtung, die Beförderung nach dem Inhalte des Frachtbriefs auszuführen.“
  * § 432 Abs 3 Satz 1: „Hat auf Grund dieser Vorschriften einer der beteiligten Frachtführer Schadensersatz geleistet, so steht ihm der Rückgriff gegen denjenigen zu, welcher den Schaden verschuldet hat.“
  * § 432 Abs 3 Satz 2: „Kann dieser nicht ermittelt werden, so haben die beteiligten Frachtführer den Schaden nach dem Verhältnis ihrer Anteile an der Fracht gemeinsam zu tragen, soweit nicht festgestellt wird, daß der Schaden nicht auf ihrer Beförderungsstrecke entstanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 431 (1 Treffer, gelesen), § 432 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu § 432 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §432“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft).
* § 431, OGH **RS0131137** (`ECLI:AT:OGH0002:2016:RS0131137`, 7Ob181/16t; 2016-11-30): »Die Anordnung der Geltung des Frachtrechts bezieht sich auf die Leistungen des Fixkostenspediteurs, die er wie ein Frachtführer erbringt, nicht jedoch auf für den Spediteur typische Leistungen (vgl auch 7 Ob 188/12s).« Einordnung: Das RIS führt den Rechtssatz unter § 431 UGB. Er betrifft nach seinem Wortlaut die Anordnung, dass für den Spediteur zu festen Spesen das Frachtrecht gilt (§ 413 Abs 1; Modul `SpeditionFesteSpesenVerjaehrung`), und sagt zur Zurechnung von Gehilfenverschulden nichts; er ist hier nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Der Rechtssatz zu § 431 sagt zur Zurechnung des Gehilfenverschuldens nichts.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 431 sagt, der Frachtführer habe das Verschulden seiner Leute und anderer Personen „in gleichem Umfange zu vertreten wie eigenes Verschulden“. Das Modell rechnet das als Zurechnung: Das Verschulden der Gehilfen zählt wie das eigene. Die Beschränkung „bei der Ausführung der Beförderung“ steht im Text bei den „anderen Personen“; für „seine Leute“ nennt der Satz sie nicht, das Modell wendet sie nur bei den anderen Personen an; handelt eine andere Person nicht bei der Ausführung der Beförderung, sagt § 431 nichts (`offen`).
* § 432 Abs 1 sagt, der erste Frachtführer „haftet er für die Ausführung der Beförderung bis zur Ablieferung des Gutes“: Für die Zeit nach der Ablieferung und für den Fall, dass er das Gut nicht übergibt, sagt Abs 1 nichts (`offen`); die Haftung nach § 429 bleibt davon unberührt.
* § 432 Abs 2 verlangt, dass der nachfolgende Frachtführer das Gut „mit dem ursprünglichen Frachtbrief annimmt“; nimmt er es ohne ihn an, sagt Abs 2 nichts (`offen`).
* § 432 Abs 3 Satz 2: „nach dem Verhältnis ihrer Anteile an der Fracht“ lässt offen, wie ein Rundungsrest verteilt wird; das Modell rechnet jeden Anteil in ganzen Cent abgerundet und lässt einen Rest unverteilt. Wer „festgestellt“ nicht auf seiner Strecke verursacht hat, trägt nichts und fällt aus dem Nenner (Lesart: der Schaden wird auf die übrigen nach deren Anteilen verteilt; der Text sagt es nicht ausdrücklich).
* § 432 Abs 3 Satz 1 und 2: Satz 2 gilt, wenn der Verschulder „nicht ermittelt werden“ kann; ist er ermittelt, geht der Rückgriff nach Satz 1 gegen ihn allein.

## Befunde

* **Gehilfen (`gehilfen_beispiele`, `leute_unabhaengig_von_bedienung`, `gehilfe_wie_eigenes`, `gehilfe_grad_wie_eigener`):** Das Verschulden der Leute zählt immer, das anderer Personen nur, wenn er sich ihrer bei der Ausführung der Beförderung bedient; steht ein Verschulden eines Gehilfen fest, ist es wie eigenes zu vertreten. Annahme: „in gleichem Umfange“ bezieht das Modell auch auf den Grad des Verschuldens (Vorsatz oder grobe Fahrlässigkeit des § 430 Abs 3); der Wortlaut des § 431 sagt nur „Verschulden“, die Übertragung auf den Grad ist eine Auslegung (`gehilfe_grad_wie_eigener`: für jede Wertung dasselbe Ergebnis, ob der Gehilfe oder der Frachtführer selbst so handelte).
* **Kette (`kette_beispiele`, `nachfolger_beispiele`, `rueckgriff_beispiele`):** Der erste Frachtführer haftet nach Übergabe bis zur Ablieferung; der Nachfolger tritt nur bei Annahme mit dem ursprünglichen Frachtbrief ein; der Rückgriff geht gegen den Verschulder, ohne Ersatzleistung gibt es ihn nicht.
* **Gemeinsame Tragung (`tragung_beispiele`, `tragung_rest`, `ausgeschiedener_traegt_nichts`, `einziger_traegt_alles`):** Ist der Verschulder nicht zu ermitteln, trägt jeder Beteiligte seinen Anteil nach dem Verhältnis der Frachtanteile; wer feststeht nicht verursacht zu haben, trägt nichts, und der Schaden verteilt sich auf die übrigen; ein Rundungsrest bleibt unverteilt.

**Annahmen:**
* Beträge in ganzen Cent; die Frachtanteile sind Eingaben; „festgestellt“ ist eine Tatsache der Eingabe.
* Ein Verschulden ist eine Wertung der Eingabe; die Schadenshöhe ist Eingabe.

## Nicht modelliert

* Die Haftung des Frachtführers nach § 429 und der Umfang des Ersatzes nach § 430 stehen in `Frachtgeschaeft`; hier nur die Zurechnung.
* Der Inhalt der Pflichten des nachfolgenden Frachtführers „nach dem Inhalte des Frachtbriefs“ (Abs 2); die Verjährung der Rückgriffsansprüche (§ 439 Satz 2: `Ablieferungshindernisse`).
* Die Verteilung eines Rundungsrests.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 431, 432 UGB (Zurechnung von Gehilfenverschulden, Haftung der Kette, Rückgriff und gemeinsame Tragung nach Frachtanteilen) | `gehilfen_beispiele`, `gehilfe_wie_eigenes`, `kette_beispiele`, `nachfolger_beispiele`, `rueckgriff_beispiele`, `tragung_beispiele`, `ausgeschiedener_traegt_nichts`

namespace AustrianLawLean.UGB.HaftungGehilfenFolgefrachtfuehrer

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 431: Haftung für Gehilfen -/

/-- Wessen Verschulden dem Frachtführer zugerechnet wird. -/
inductive Person where
  /-- Seine Leute. -/
  | leute
  /-- Andere Personen, deren er sich bei der Ausführung der Beförderung bedient. -/
  | andere
  deriving DecidableEq, Repr

/-- § 431: Der Frachtführer hat ein Verschulden seiner Leute und ein Verschulden anderer Personen, deren er sich bei der Ausführung der Beförderung bedient, in gleichem Umfange zu vertreten wie eigenes Verschulden: das zugerechnete Verschulden einer Person; bei anderen Personen nur, wenn er sich ihrer bei der Ausführung der Beförderung bedient, sonst sagt § 431 nichts (`offen`).
    @key p431/t1 -/
def zugerechnet (p : Person) (bedientBeiAusfuehrungDerBefoerderung : Bool) (verschulden : Wertung) : Wertung :=
  match p with
  | .leute => verschulden
  | .andere => if bedientBeiAusfuehrungDerBefoerderung then verschulden else .offen

/-- § 431: Das zu vertretende Verschulden: das eigene und das zugerechnete der Gehilfen, mit „oder“ (Kleene): Steht eines fest, ist es zu vertreten; steht keines fest und ist eines offen, ist es offen.
    @key p431/t1 -/
def vertretenesVerschulden (eigenes : Wertung) (zugerechneteGehilfen : List Wertung) : Wertung :=
  zugerechneteGehilfen.foldl Wertung.oder eigenes

theorem gehilfen_beispiele :
    zugerechnet .leute false .ja = .ja ∧ zugerechnet .andere true .ja = .ja ∧ zugerechnet .andere false .ja = .offen ∧
    zugerechnet .andere true .nein = .nein ∧ zugerechnet .andere true .offen = .offen ∧
    vertretenesVerschulden .nein [] = .nein ∧ vertretenesVerschulden .nein [.ja] = .ja ∧ vertretenesVerschulden .ja [.nein] = .ja ∧
    vertretenesVerschulden .nein [.nein, .offen] = .offen ∧ vertretenesVerschulden .nein [.offen, .ja] = .ja ∧
    vertretenesVerschulden .nein [.nein, .nein] = .nein := by decide

/-- Bei seinen Leuten ist es gleich, ob er sich ihrer bei der Ausführung der Beförderung bedient. -/
theorem leute_unabhaengig_von_bedienung (v : Wertung) : zugerechnet .leute true v = zugerechnet .leute false v := rfl

/-- Das Verschulden eines Gehilfen steht dem eigenen gleich: Hat der Frachtführer kein eigenes Verschulden, aber ein Gehilfe verschuldet (`ja`), ist es zu vertreten, gleich wie wenn er selbst verschuldet hätte. -/
theorem gehilfe_wie_eigenes :
    vertretenesVerschulden .nein [zugerechnet .leute true .ja] = vertretenesVerschulden .ja [] := by decide

/-- Annahme (Auslegung von „in gleichem Umfange“, nicht Wortlaut): Auch der Grad des Verschuldens eines Gehilfen wird zugerechnet. Setzt man als Wertung ‚Vorsatz oder grobe Fahrlässigkeit‘ ein, ist der Ersatzbetrag nach § 430 Abs 3 (`Frachtgeschaeft.ersatzbetrag`) derselbe, ob der Leute-Gehilfe so gehandelt hat (zugerechnet) oder der Frachtführer selbst, für jede Wertung `w`. Der Satz zeigt die Verknüpfung, die das Modell annimmt; er sagt nicht, dass das Recht sie anordnet. -/
theorem gehilfe_grad_wie_eigener (begrenzt voll : Nat) (w : Wertung) :
    Frachtgeschaeft.ersatzbetrag begrenzt voll (vertretenesVerschulden .nein [zugerechnet .leute true w]) =
      Frachtgeschaeft.ersatzbetrag begrenzt voll (vertretenesVerschulden w []) := by
  cases w <;> rfl

/-! ## § 432: Mehrere aufeinanderfolgende Frachtführer -/

/-- § 432 Abs 1: Übergibt der Frachtführer zur Ausführung der von ihm übernommenen Beförderung das Gut einem anderen Frachtführer, haftet er für die Ausführung der Beförderung bis zur Ablieferung des Gutes an den Empfänger: nach der Übergabe und vor der Ablieferung `ja`; ohne Übergabe oder nach der Ablieferung sagt Abs 1 nichts (`offen`).
    @key p432/abs1 -/
def ersterFrachtfuehrerHaftet (uebergibtGutAnAnderenFrachtfuehrer abgeliefertAnEmpfaenger : Bool) : Wertung :=
  if uebergibtGutAnAnderenFrachtfuehrer && !abgeliefertAnEmpfaenger then .ja else .offen

/-- § 432 Abs 2: Der nachfolgende Frachtführer tritt dadurch, dass er das Gut mit dem ursprünglichen Frachtbrief annimmt, diesem gemäß in den Frachtvertrag ein und übernimmt die selbständige Verpflichtung, die Beförderung nach dem Inhalt des Frachtbriefs auszuführen: bei Annahme des Gutes mit dem ursprünglichen Frachtbrief `ja`; sonst sagt Abs 2 nichts (`offen`).
    @key p432/abs2 -/
def nachfolgerVerpflichtet (nimmtGutAn mitUrspruenglichemFrachtbrief : Bool) : Wertung :=
  if nimmtGutAn && mitUrspruenglichemFrachtbrief then .ja else .offen

theorem kette_beispiele :
    ersterFrachtfuehrerHaftet true false = .ja ∧ ersterFrachtfuehrerHaftet true true = .offen ∧
    ersterFrachtfuehrerHaftet false false = .offen := by decide

theorem nachfolger_beispiele :
    nachfolgerVerpflichtet true true = .ja ∧ nachfolgerVerpflichtet true false = .offen ∧
    nachfolgerVerpflichtet false true = .offen ∧ nachfolgerVerpflichtet false false = .offen := by decide

/-- § 432 Abs 3 Satz 1: Hat einer der beteiligten Frachtführer Schadensersatz geleistet, steht ihm der Rückgriff gegen den zu, der den Schaden verschuldet hat: ohne Ersatzleistung gibt es ihn nach Abs 3 nicht (`nein`); sonst gegen den Verschulder, so weit dessen Verschulden feststeht (`ja`), nicht feststeht (`nein`) oder offen ist (`offen`).
    @key p432/abs3/satz1 -/
def rueckgriffGegen (hatSchadensersatzGeleistet : Bool) (hatDenSchadenVerschuldet : Wertung) : Wertung :=
  if hatSchadensersatzGeleistet then hatDenSchadenVerschuldet else .nein

theorem rueckgriff_beispiele :
    rueckgriffGegen true .ja = .ja ∧ rueckgriffGegen true .nein = .nein ∧ rueckgriffGegen true .offen = .offen ∧
    rueckgriffGegen false .ja = .nein := by decide

/-- Ein beteiligter Frachtführer: sein Anteil an der Fracht in Cent und ob festgestellt wird, dass der Schaden nicht auf seiner Beförderungsstrecke entstanden ist. -/
structure Frachtfuehrer where
  /-- Der Anteil an der Fracht in Cent. -/
  frachtanteil : Nat
  /-- Es wird festgestellt, dass der Schaden nicht auf seiner Beförderungsstrecke entstanden ist. -/
  schadenNichtAufSeinerStrecke : Bool
  deriving DecidableEq, Repr

/-- Die Summe der Frachtanteile der Frachtführer, die nicht festgestellt ausgeschieden sind. -/
def tragendeFracht (kette : List Frachtfuehrer) : Nat :=
  (kette.filter fun f => !f.schadenNichtAufSeinerStrecke).foldl (fun s f => s + f.frachtanteil) 0

/-- § 432 Abs 3 Satz 2: Kann der Verschulder nicht ermittelt werden, tragen die beteiligten Frachtführer den Schaden nach dem Verhältnis ihrer Anteile an der Fracht gemeinsam, soweit nicht festgestellt wird, dass der Schaden nicht auf ihrer Strecke entstanden ist: der Anteil eines Frachtführers am Schaden in Cent (abgerundet; ein Rundungsrest bleibt unverteilt); wer festgestellt nicht verursacht hat, trägt nichts; ist der Verschulder ermittelbar, gilt Satz 2 nicht (`none`).
    @key p432/abs3/satz2 -/
def schadensanteil (verschulderErmittelbar : Bool) (schaden : Nat) (kette : List Frachtfuehrer) (f : Frachtfuehrer) : Option Nat :=
  if verschulderErmittelbar then none
  else some (if f.schadenNichtAufSeinerStrecke then 0 else schaden * f.frachtanteil / tragendeFracht kette)

/-- Beispiel: drei Frachtführer mit Anteilen 100, 200 und 300 Cent, Schaden 600 Cent: 100, 200 und 300; ist der zweite festgestellt nicht der Verursacher, tragen der erste und der dritte 150 und 450 (600 · 100 / 400 und 600 · 300 / 400), der zweite nichts. -/
theorem tragung_beispiele :
    schadensanteil false 600 [⟨100, false⟩, ⟨200, false⟩, ⟨300, false⟩] ⟨100, false⟩ = some 100 ∧
    schadensanteil false 600 [⟨100, false⟩, ⟨200, false⟩, ⟨300, false⟩] ⟨200, false⟩ = some 200 ∧
    schadensanteil false 600 [⟨100, false⟩, ⟨200, false⟩, ⟨300, false⟩] ⟨300, false⟩ = some 300 ∧
    schadensanteil false 600 [⟨100, false⟩, ⟨200, true⟩, ⟨300, false⟩] ⟨100, false⟩ = some 150 ∧
    schadensanteil false 600 [⟨100, false⟩, ⟨200, true⟩, ⟨300, false⟩] ⟨200, true⟩ = some 0 ∧
    schadensanteil false 600 [⟨100, false⟩, ⟨200, true⟩, ⟨300, false⟩] ⟨300, false⟩ = some 450 ∧
    schadensanteil true 600 [⟨100, false⟩, ⟨200, false⟩, ⟨300, false⟩] ⟨100, false⟩ = none := by decide

/-- Rundung: Schaden 100 Cent, drei gleiche Anteile: je 33 Cent, ein Cent bleibt unverteilt. -/
theorem tragung_rest :
    schadensanteil false 100 [⟨50, false⟩, ⟨50, false⟩, ⟨50, false⟩] ⟨50, false⟩ = some 33 := by decide

/-- Wer festgestellt nicht auf seiner Strecke verursacht hat, trägt nichts. -/
theorem ausgeschiedener_traegt_nichts (s : Nat) (kette : List Frachtfuehrer) (a : Nat) :
    schadensanteil false s kette ⟨a, true⟩ = some 0 := by
  simp [schadensanteil]

/-- Ein einziger Beteiligter mit einem Frachtanteil trägt den ganzen Schaden. -/
theorem einziger_traegt_alles (s a : Nat) (h : 0 < a) :
    schadensanteil false s [⟨a, false⟩] ⟨a, false⟩ = some s := by
  simp [schadensanteil, tragendeFracht, Nat.mul_div_cancel _ h]

end AustrianLawLean.UGB.HaftungGehilfenFolgefrachtfuehrer
