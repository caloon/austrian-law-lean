import AustrianLawLean.Grundlagen.Wertung

/-!
# Vergleich: bloße Änderung, Begriff und Erlass als Schenkung (§§ 1379 bis 1381 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1379 (`NOR12019124`), § 1380 (`NOR12019125`, Überschrift „Vergleich“), § 1381 (`NOR12019126`). Die Gültigkeit und Anfechtung des Vergleichs (§§ 1382 bis 1388) steht im Modul ABGB.VergleichGueltigkeit, sein Umfang und die Nebenverbindlichkeiten (§§ 1389 bis 1391) im Modul ABGB.VergleichWirkung. Den Neuerungsvertrag selbst (§§ 1376 bis 1378) behandelt dieses Paket nicht.

Zitate:
* **§ 1379 ABGB:** „Die näheren Bestimmungen, wo, wann und wie eine schon vorhandene Verbindlichkeit erfüllet werden soll, und andere Nebenbestimmungen, wodurch in Rücksicht auf den Hauptgegenstand oder Rechtsgrund keine Umänderungen geschieht, sind eben so wenig als ein Neuerungsvertrag anzusehen, als die bloße Ausstellung eines neuen Schuldscheines, oder einer andern dahin gehörigen Urkunde. Auch kann eine solche Abänderung in den Nebenbestimmungen einem Dritten, welcher derselben nicht beygezogen worden ist, keine neue Last auflegen. Im Zweifel wird die alte Verbindlichkeit nicht für aufgelöst gehalten, so lange sie mit der neuen noch wohl bestehen kann.“
* **§ 1380 ABGB:** „Ein Neuerungsvertrag, durch welchen streitige, oder zweifelhafte Rechte dergestalt bestimmt werden, daß jede Partey sich wechselseitig etwas zu geben, zu thun, oder zu unterlassen verbindet, heißt Vergleich. Der Vergleich gehört zu den zweyseitig verbindlichen Verträgen, und wird nach eben denselben Grundsätzen beurtheilet.“
* **§ 1381 ABGB:** „Wer dem Verpflichteten mit dessen Einwilligung ein unstreitiges oder zweifelhaftes Recht unentgeldlich erläßt, macht eine Schenkung“ (der Klammerverweis auf § 939 steht im RIS-Text).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1379" --text --anzahl 10`: 19 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1380: 126 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1381: kein Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032417** (`ECLI:AT:OGH0002:1971:RS0032417`, 1 Ob 318/71 und weitere, zuletzt 6 Ob 138/25z): »Zur Novation gehört die Absicht der Parteien, durch die Konstituierung einer neuen Verbindlichkeit die alte zu tilgen (der animus novandi). Sonst bestehen beide nebeneinander.« Die Absicht werde im Zweifel nicht vermutet, sondern »die alte Verbindlichkeit nicht für aufgelöst gehalten, so lange sie mit der neuen noch wohl bestehen kann«. **RS0032502** (`ECLI:AT:OGH0002:1975:RS0032502`, zuletzt 6 Ob 138/25z): Ein Neuerungsvertrag komme zustande, wenn nach dem Willen der Parteien das ursprüngliche Schuldverhältnis »durch Änderung des Rechtsgrundes oder des Hauptgegenstandes durch ein neues ersetzt wird, in dem sie mit der Begründung des neuen die Aufhebung des alten verknüpfen«.
* **OGH RS0032303** (`ECLI:AT:OGH0002:1971:RS0032303`, zuletzt 4 Ob 17/20h): »Bestehen Zweifel, ob durch einen neuen Vertrag der Hauptgegenstand oder nur Nebenbestimmungen geändert wurden, spricht die Vermutung für den Fortbestand des alten Vertrages, der neue Vertrag wird zum Zusatzvertrag, so lange er mit dem alten noch wohl bestehen kann.«
* **OGH RS0032385** (`ECLI:AT:OGH0002:1977:RS0032385`, 4 Ob 557/77, 7 Ob 19/89, 2 Ob 210/13s): »Die bloße Abänderung des in einem früher geschlossenen Kaufvertrag vereinbarten Kaufpreises stellt keine Änderung des Hauptgegenstandes im Sinne des § 1376 ABGB dar.« **RS0032457** (`ECLI:AT:OGH0002:1974:RS0032457`, zuletzt 6 Ob 19/14h): »Die nachträgliche Gewährung einer Ratenzahlung bedeutet eine Abänderung eines bestehenden Schuldverhältnisses im Sinne des § 1379 ABGB.« Siehe Spannungen.
* **OGH RS0032454** (`ECLI:AT:OGH0002:1993:RS0032454`, zuletzt 4 Ob 17/14z): Die Umwandlung eines revolvierenden Kontokorrentkredits in einen Abstattungskredit sei »kein Neuerungsvertrag, sondern eine Änderung des bestehenden Schuldverhältnisses im Sinne des § 1379 ABGB; der Bestand der Bürgschaft wird hiedurch nicht beeinflusst«.
* **OGH RS0014696** (`ECLI:AT:OGH0002:1974:RS0014696`, 7 Ob 191/74 und weitere, zuletzt 5 Ob 30/26m): »Vergleiche sind als Verkehrsgeschäfte nach der Vertrauenstheorie auszulegen.« **RS0032464** (`ECLI:AT:OGH0002:1976:RS0032464`, zuletzt 3 Ob 54/26a): Ob ein Vergleich einen Prozess beendet, sei ausschließlich nach Prozessrecht zu beurteilen, ob ein verpflichtender Vertrag zustande gekommen ist, ausschließlich nach materiellem Recht. **RS0032587** (`ECLI:AT:OGH0002:1967:RS0032587`, zuletzt 5 Ob 10/25v): Der gerichtliche Vergleich habe zugleich den Charakter eines zivilrechtlichen Vertrages und einer Prozesshandlung. Nicht modelliert.

## Spannungen

### Ratenzahlung und Preisänderung sind nach der Rechtsprechung bloße Nebenbestimmungen
**Art:** Ergänzung

**Wortlaut:** § 1379 Satz 1 „Die näheren Bestimmungen, wo, wann und wie eine schon vorhandene Verbindlichkeit erfüllet werden soll, und andere Nebenbestimmungen, wodurch in Rücksicht auf den Hauptgegenstand oder Rechtsgrund keine Umänderungen geschieht“ (`NOR12019124`): Der Wortlaut nennt Ort, Zeit und Art der Erfüllung und „andere Nebenbestimmungen“; ob eine Ratenzahlung oder ein geänderter Kaufpreis dazugehört, sagt er nicht.

**Rechtsprechung:** OGH RS0032457 (`ECLI:AT:OGH0002:1974:RS0032457`): »Die nachträgliche Gewährung einer Ratenzahlung bedeutet eine Abänderung eines bestehenden Schuldverhältnisses im Sinne des § 1379 ABGB.« OGH RS0032385 (`ECLI:AT:OGH0002:1977:RS0032385`): Die Preisänderung sei keine Änderung des Hauptgegenstandes.

**Modell:** `LesartNebenbestimmung` führt beide: Nach dem Wortlaut bleibt die Frage für Ratenzahlung und Kaufpreis offen, nach der Rechtsprechung sind beide Nebenbestimmungen. Die Lesarten weichen genau bei diesen beiden Gegenständen ab (`lesarten_nebenbestimmung_weichen_nur_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1379 Satz 3 sagt „Im Zweifel“; was als Zweifel gilt, regelt der Wortlaut nicht. Das Modell nimmt die Absicht, mit dem Neuen das Alte aufzuheben, als Wertung (Eingabe), `offen` bedeutet Zweifel (RS0032417, RS0032303).
* § 1379 Satz 3 knüpft an „mit der neuen noch wohl bestehen kann“; das Modell nimmt das Nebeneinanderbestehen als Tatsache (Eingabe).
* § 1380 nennt „streitige, oder zweifelhafte Rechte“ ohne Maßstab; das Modell nimmt das als Wertung (Eingabe).
* § 1381 nennt „unstreitiges oder zweifelhaftes“, nicht aber „streitiges“ Recht; für den unentgeltlichen Erlass eines streitigen Rechts gibt das Modell `none` zurück und entscheidet nicht (eine Rechtsprechung dazu wurde nicht gelesen).

## Befunde

* **§ 1379: Eine Nebenbestimmung löst die alte Verbindlichkeit nie auf (`nebenbestimmung_loest_nie_auf`); aufgelöst ist sie nur bei Änderung von Hauptgegenstand oder Rechtsgrund mit verknüpfter Aufhebungsabsicht (`aufgeloest_gdw`); im Zweifel und bei möglichem Nebeneinander bleibt sie bestehen (`zweifel_besteht_bei_nebeneinander`), sonst bleibt der Ausgang offen (`zweifel_ohne_nebeneinander_offen`); einem nicht beigezogenen Dritten wird keine neue Last aufgelegt (`drittbelastung_unwirksam_gdw`).**
* **§ 1380: Ein Vergleich liegt genau vor, wenn Neuerung, streitiges oder zweifelhaftes Recht und Wechselseitigkeit feststehen (`vergleich_gdw`); fehlt eines davon feststehend, ist das Ergebnis „nein“, auch wenn die anderen Voraussetzungen offen sind (`vergleich_nein_bei_feststehendem_mangel`).**
* **§ 1381: Der unentgeltliche Erlass mit Einwilligung des Verpflichteten ist bei unstreitigem oder zweifelhaftem Recht eine Schenkung; sonst gibt das Gesetz keine Antwort (`erlass_schenkung_gdw`).**

**Annahmen:** (1) Die Absicht, mit dem Neuen das Alte aufzuheben, ist eine Wertung als Eingabe. (2) Der Neuerungsvertrag nach § 1376 wird nicht gesondert modelliert; „Hauptgegenstand“ und „Rechtsgrund“ stehen für die Änderung, die ihn kennzeichnet (RS0032502). (3) Ob die Rechte „streitig oder zweifelhaft“ sind, ist Eingabe.

## Nicht modelliert

* § 1379: der Beweis des Neuerungswillens und seine Ermittlung nach § 863 (RS0032417), der Zusatzvertrag (RS0032303), die Bürgschaft bei Umwandlung eines Kredits (RS0032454), die Zusage der Vollzahlung nach rechtskräftigem Zwangsausgleich als bloße Änderung (RS0108881).
* § 1380: die Auslegung nach der Vertrauenstheorie (RS0014696), der Prozessvergleich und seine doppelte Natur (RS0032587, RS0032464), die Zweiseitigkeit des Vergleichs als Vertragsart (Wortlaut „zweyseitig verbindlichen Verträgen“).
* § 1381: der Schenkungsbegriff selbst (§ 938 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1379–1381 ABGB, OGH RS0032417, RS0108881 | `lesarten_nebenbestimmung_weichen_nur_ab`, `aufgeloest_gdw`, `vergleich_gdw`, `erlass_schenkung_gdw`

namespace AustrianLawLean.ABGB.Vergleich

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Bloße Änderung oder Neuerung (§ 1379 ABGB) -/

/-- Gegenstand einer Abänderung eines Schuldverhältnisses: Ort, Zeit und Art der Erfüllung, ein neuer Schuldschein (§ 1379 Satz 1), Ratenzahlung und Kaufpreis (nur in der Rechtsprechung genannt)
    sowie Hauptgegenstand und Rechtsgrund. -/
inductive Aenderungsgegenstand where
  | ort
  | zeit
  | art
  | schuldschein
  | ratenzahlung
  | kaufpreis
  | hauptgegenstand
  | rechtsgrund
  deriving DecidableEq, Repr

/-- Zwei Lesarten: Nach dem Wortlaut sind Ort, Zeit, Art und Schuldschein Nebenbestimmungen; nach der Rechtsprechung (RS0032457, RS0032385) auch Ratenzahlung und Kaufpreis. -/
inductive LesartNebenbestimmung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist die Abänderung eine bloße Nebenbestimmung (§ 1379 Satz 1: „keine Umänderungen“ in Rücksicht auf Hauptgegenstand oder Rechtsgrund)? Hauptgegenstand und Rechtsgrund sind es nie; Ratenzahlung
    und Kaufpreis nach dem Wortlaut offen, nach der Rechtsprechung ja. -/
def istNebenbestimmung (l : LesartNebenbestimmung) : Aenderungsgegenstand → Wertung
  | .ort => ja
  | .zeit => ja
  | .art => ja
  | .schuldschein => ja
  | .hauptgegenstand => nein
  | .rechtsgrund => nein
  | .ratenzahlung => match l with
    | .wortlaut => offen
    | .rechtsprechung => ja
  | .kaufpreis => match l with
    | .wortlaut => offen
    | .rechtsprechung => ja

/-- **Befund (§ 1379 Satz 1):** Nach dem Wortlaut sind genau Ort, Zeit, Art und Schuldschein bejahte Nebenbestimmungen. -/
theorem nebenbestimmung_wortlaut_gdw (g : Aenderungsgegenstand) :
    istNebenbestimmung .wortlaut g = ja ↔ (g = .ort ∨ g = .zeit ∨ g = .art ∨ g = .schuldschein) := by
  cases g <;> simp [istNebenbestimmung]

/-- **Befund (Spannung zu § 1379 Satz 1):** Die Lesarten weichen genau bei Ratenzahlung und Kaufpreis ab. -/
theorem lesarten_nebenbestimmung_weichen_nur_ab (g : Aenderungsgegenstand) :
    istNebenbestimmung .wortlaut g ≠ istNebenbestimmung .rechtsprechung g ↔ (g = .ratenzahlung ∨ g = .kaufpreis) := by
  cases g <;> simp [istNebenbestimmung]

/-- Schicksal der alten Verbindlichkeit nach einer Abänderung. -/
inductive AlteVerbindlichkeit where
  | besteht
  | aufgeloest
  | offen
  deriving DecidableEq, Repr

/-- Bleibt die alte Verbindlichkeit bestehen? Eine Nebenbestimmung löst sie nie auf (§ 1379 Satz 1). Sonst entscheidet die Absicht, mit dem Neuen das Alte aufzuheben (`aufhebungVerknuepft`, RS0032417, RS0032502):
    fehlt sie feststehend, bleibt die alte Verbindlichkeit; ist sie gegeben und ändert sich Hauptgegenstand oder Rechtsgrund, ist sie aufgelöst; im Zweifel (`offen`) bleibt sie bestehen, solange sie mit der neuen
    noch wohl bestehen kann (§ 1379 Satz 3), sonst bleibt der Ausgang offen. -/
def alteVerbindlichkeit (l : LesartNebenbestimmung) (g : Aenderungsgegenstand) (aufhebungVerknuepft : Wertung)
    (nebeneinanderMoeglich : Bool) : AlteVerbindlichkeit :=
  if istNebenbestimmung l g = ja then .besteht
  else match aufhebungVerknuepft with
    | nein => .besteht
    | ja => if g = .hauptgegenstand ∨ g = .rechtsgrund then .aufgeloest else .offen
    | offen => if nebeneinanderMoeglich then .besteht else .offen

/-- **Befund (§ 1379 Satz 1):** Eine Nebenbestimmung löst die alte Verbindlichkeit nie auf, gleich wie die Absicht oder das Nebeneinander ausfallen. -/
theorem nebenbestimmung_loest_nie_auf (l : LesartNebenbestimmung) (g : Aenderungsgegenstand) (w : Wertung) (b : Bool)
    (h : istNebenbestimmung l g = ja) : alteVerbindlichkeit l g w b = .besteht := by
  simp [alteVerbindlichkeit, h]

/-- **Befund (§ 1379, RS0032502):** Aufgelöst ist die alte Verbindlichkeit genau, wenn sich Hauptgegenstand oder Rechtsgrund ändert und die Aufhebungsabsicht feststeht. -/
theorem aufgeloest_gdw (l : LesartNebenbestimmung) (g : Aenderungsgegenstand) (w : Wertung) (b : Bool) :
    alteVerbindlichkeit l g w b = .aufgeloest ↔ ((g = .hauptgegenstand ∨ g = .rechtsgrund) ∧ w = ja) := by
  cases l <;> cases g <;> cases w <;> cases b <;> simp [alteVerbindlichkeit, istNebenbestimmung]

/-- **Befund (§ 1379 Satz 3):** Im Zweifel bleibt die alte Verbindlichkeit bestehen, solange sie mit der neuen noch wohl bestehen kann. -/
theorem zweifel_besteht_bei_nebeneinander (l : LesartNebenbestimmung) (g : Aenderungsgegenstand) :
    alteVerbindlichkeit l g offen true = .besteht := by
  cases l <;> cases g <;> simp [alteVerbindlichkeit, istNebenbestimmung]

/-- **Befund (§ 1379 Satz 3):** Im Zweifel ohne mögliches Nebeneinander entscheidet das Gesetz nicht, außer bei einer Nebenbestimmung: Der Ausgang bleibt offen. -/
theorem zweifel_ohne_nebeneinander_offen (l : LesartNebenbestimmung) (g : Aenderungsgegenstand)
    (h : istNebenbestimmung l g ≠ ja) : alteVerbindlichkeit l g offen false = .offen := by
  simp [alteVerbindlichkeit, h]

/-- § 1379 Satz 2: Eine Abänderung in den Nebenbestimmungen ist einem nicht beigezogenen Dritten gegenüber unwirksam, soweit sie ihm eine neue Last auflegt. -/
def drittbelastungUnwirksam (beigezogen belastend : Bool) : Bool := !beigezogen && belastend

/-- **Befund (§ 1379 Satz 2):** Unwirksam ist die Abänderung genau gegenüber dem nicht beigezogenen Dritten, den sie belastet. -/
theorem drittbelastung_unwirksam_gdw (b l : Bool) : drittbelastungUnwirksam b l = true ↔ (b = false ∧ l = true) := by
  cases b <;> cases l <;> simp [drittbelastungUnwirksam]

/-! ## Begriff des Vergleichs (§ 1380 ABGB) -/

/-- Ist ein Neuerungsvertrag ein Vergleich? Er braucht die Neuerung (`neuerung`), streitige oder zweifelhafte Rechte (`zweifelhaft`, beides Wertungen) und die Wechselseitigkeit: Jede Partei verbindet
    sich zu einem Geben, Tun oder Unterlassen (`wechselseitig`, Tatsache). -/
def istVergleich (neuerung zweifelhaft : Wertung) (wechselseitig : Bool) : Wertung :=
  und neuerung (und zweifelhaft (ofBool wechselseitig))

/-- **Befund (§ 1380):** Ein Vergleich liegt genau vor, wenn alle drei Voraussetzungen feststehen. -/
theorem vergleich_gdw (n z : Wertung) (w : Bool) :
    istVergleich n z w = ja ↔ (n = ja ∧ z = ja ∧ w = true) := by
  cases n <;> cases z <;> cases w <;> simp [istVergleich, und, ofBool]

/-- **Befund (§ 1380):** Steht ein Mangel fest (keine Neuerung, kein streitiges oder zweifelhaftes Recht, keine Wechselseitigkeit), ist das Ergebnis „nein“, auch wenn die übrigen Voraussetzungen offen sind. -/
theorem vergleich_nein_bei_feststehendem_mangel (n z : Wertung) (w : Bool) :
    (n = nein → istVergleich n z w = nein) ∧ (z = nein → istVergleich n z w = nein) ∧
      (w = false → istVergleich n z w = nein) := by
  cases n <;> cases z <;> cases w <;> simp [istVergleich, und, ofBool]

/-! ## Erlass als Schenkung (§ 1381 ABGB) -/

/-- Rechtslage des erlassenen Rechts: unstreitig, zweifelhaft oder streitig. -/
inductive RechtslageErlass where
  | unstreitig
  | zweifelhaft
  | streitig
  deriving DecidableEq, Repr

/-- § 1381: Wer dem Verpflichteten mit dessen Einwilligung ein unstreitiges oder zweifelhaftes Recht unentgeltlich erlässt, macht eine Schenkung (`some true`); für andere Erlässe, auch für den
    Erlass eines streitigen Rechts, sagt der Wortlaut nichts (`none`). -/
def erlassSchenkung (unentgeltlich einwilligung : Bool) (lage : RechtslageErlass) : Option Bool :=
  if unentgeltlich && einwilligung then
    match lage with
    | .unstreitig => some true
    | .zweifelhaft => some true
    | .streitig => none
  else none

/-- **Befund (§ 1381):** Eine Schenkung liegt nach dem Wortlaut genau bei unentgeltlichem Erlass mit Einwilligung eines nicht streitigen Rechts vor; sonst gibt es keine Antwort. -/
theorem erlass_schenkung_gdw (u e : Bool) (l : RechtslageErlass) :
    erlassSchenkung u e l = some true ↔ (u = true ∧ e = true ∧ l ≠ .streitig) := by
  cases u <;> cases e <;> cases l <;> simp [erlassSchenkung]

/-- **Befund (§ 1381):** Gegen Entgelt oder ohne Einwilligung macht der Wortlaut keine Aussage. -/
theorem erlass_ohne_voraussetzung_keine_aussage (e : Bool) (l : RechtslageErlass) :
    erlassSchenkung false e l = none ∧ erlassSchenkung true false l = none := by
  cases l <;> cases e <;> simp [erlassSchenkung]

/-- Beispiele: Ratenzahlung ist nach dem Wortlaut offen, nach der Rechtsprechung Nebenbestimmung; eine Änderung des Hauptgegenstandes mit Aufhebungsabsicht löst die alte Verbindlichkeit auf, ohne
    Absicht bleibt sie; ein beigezogener Dritter wird nicht geschützt; Vergleich mit gegenseitigem Nachgeben über ein zweifelhaftes Recht; unentgeltlicher Erlass eines zweifelhaften Rechts. -/
theorem vergleich_beispiele :
    istNebenbestimmung .wortlaut .ratenzahlung = offen ∧ istNebenbestimmung .rechtsprechung .ratenzahlung = ja ∧
    alteVerbindlichkeit .wortlaut .hauptgegenstand ja false = .aufgeloest ∧
    alteVerbindlichkeit .wortlaut .hauptgegenstand nein true = .besteht ∧
    alteVerbindlichkeit .rechtsprechung .kaufpreis offen false = .besteht ∧
    drittbelastungUnwirksam false true = true ∧ drittbelastungUnwirksam true true = false ∧
    istVergleich ja ja true = ja ∧ istVergleich ja offen true = offen ∧ istVergleich ja ja false = nein ∧
    erlassSchenkung true true .zweifelhaft = some true ∧ erlassSchenkung true true .streitig = none := by
  decide

end AustrianLawLean.ABGB.Vergleich
