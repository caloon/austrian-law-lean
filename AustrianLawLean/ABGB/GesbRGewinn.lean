import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.GesbRBeteiligung

/-!
# Gesellschaft bürgerlichen Rechts: Gewinn, Verlust, Auszahlung und Entnahmen (§§ 1195, 1196 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1195 (`NOR40165242`, „Gewinn und Verlust“), § 1196 (`NOR40165263`, „Gewinnausschüttung und Entnahmen“). Zum Kapitalanteil und zur Verzinsung unbefugter
Entnahmen siehe `ABGB.GesbRBeteiligung`, zur Verteilung bei der Liquidation `ABGB.GesbRLiquidation`.

Zitate:
* **§ 1195 ABGB:** „(1) Am Schluss jedes Geschäftsjahres wird auf Grund einer Jahresabrechnung der Gewinn oder Verlust ermittelt und der Anteil jedes Gesellschafters daran berechnet. (2) Sofern alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind, wird der Gewinn und Verlust eines Geschäftsjahres den Gesellschaftern im Verhältnis ihrer Kapitalanteile zugewiesen (§ 1182 Abs. 2). Enthält der Gesellschaftsvertrag eine abweichende Bestimmung nur über den Anteil am Gewinn oder über den Anteil am Verlust, so gilt sie im Zweifel für Gewinn und Verlust. (3) Sind die Gesellschafter nicht in gleichem Ausmaß zur Mitwirkung verpflichtet, so ist dies bei der Zuweisung des Gewinns angemessen zu berücksichtigen. (4) Einem Arbeitsgesellschafter, dem für seine Dienste keine Beteiligung an der Gesellschaft gewährt wird, ist ein den Umständen nach angemessener Betrag des Jahresgewinns zuzuweisen. Der diesen Betrag übersteigende Teil des Jahresgewinns wird sodann den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen. (5) Die Gesellschafterstellung steht der Vereinbarung eines Entgelts für der Gesellschaft geleistete Dienste nicht entgegen.“
* **§ 1196 ABGB:** „(1) Jeder Gesellschafter hat Anspruch auf Auszahlung seines Gewinnanteils. Der Anspruch kann nicht geltend gemacht werden, soweit die Auszahlung zum offenbaren Schaden der Gesellschaft gereicht, die Gesellschafter etwas anderes beschließen oder der Gesellschafter vereinbarungswidrig seine Einlage nicht geleistet hat. (2) Im Übrigen ist ein Gesellschafter nicht befugt, ohne Einwilligung der anderen Gesellschafter Entnahmen zu tätigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1195 (1 Treffer, gelesen), § 1196 (0 Treffer).
* **§ 1195, OGH RS0023941** (`ECLI:AT:OGH0002:1985:RS0023941`): betrifft die Schutzpflichten eines Veranstalters (Normen: § 1295, § 1313a) und hat mit der Gewinnverteilung nichts zu tun; sie steht nur
  wegen eines Fundstellenvermerks unter § 1195.
* **Zur früheren Fassung:** Die Rechtssätze zur Gewinnverteilung stehen im RIS unter den Zählungen der früheren Fassung (§§ 1192, 1193, 1197 alt; siehe `ABGB.GesbRBeschluss`), etwa **OGH RS0026136**
  (`ECLI:AT:OGH0002:1963:RS0026136`: es könne »keineswegs angenommen werden, daß einem arbeitleistenden Gesellschafter unter allen Umständen mindestens der entsprechende kollektivvertragliche Lohn
  zukommen müsse«) und **RS0026142** (`ECLI:AT:OGH0002:1966:RS0026142`: wurde trotz Mitarbeit Teilung von Gewinn und Verlust im Verhältnis 1 : 1 vereinbart, könne der Mitarbeitende nicht nachträglich gerichtliche Bestimmung
  des Wertes seiner Arbeit verlangen). Ihr Gegenstand berührt den heutigen § 1195 Abs 3 und 4; das ist eine **Analogie** zum alten Text, die das Modell nicht übernimmt.
* **§ 1196:** Kein Rechtssatz im RIS unter dieser Norm gefunden.

## Befunde

* **§ 1195 Abs 2: Zuweisung nach Kapitalanteilen, wenn alle gleich mitwirken und der Vertrag nichts anderes sagt; eine abweichende Bestimmung nur über Gewinn oder nur über Verlust gilt im Zweifel für beide
  (`ohne_abrede_kapitalanteile`, `abrede_gewinn_gilt_im_zweifel_fuer_verlust`, `ohne_zweifel_bleibt_verlust_kapitalanteile`, `abrede_beide_je_fuer_sich`).**
* **§ 1195 Abs 3: Bei ungleicher Mitwirkung ist sie beim Gewinn angemessen zu berücksichtigen; für den Verlust gibt der Wortlaut dann keine Regel (`ungleiche_mitwirkung_verlust_ungeregelt`,
  `gewinn_vertraglich_geht_vor`, `schluessel_beispiele`).**
* **§ 1195 Abs 4 und § 1182 Abs 3: Ein Arbeitsgesellschafter ohne Beteiligung bekommt vorab einen angemessenen Betrag, höchstens den Jahresgewinn; der Rest geht an die Beteiligten; mit zuerkannter Quote gibt es kein
  Vorab (`vorab_plus_rest`, `vorab_hoechstens_betrag`, `kleiner_gewinn_nur_vorab`, `quote_kein_vorab`, `vorab_und_anteile_hoechstens_gewinn`, `arbeit_beispiele`).**
* **§ 1196 Abs 1: Der Gewinnanspruch ist nicht geltend zu machen, soweit die Auszahlung offenbar schadet, die Gesellschafter anderes beschließen oder die Einlage vereinbarungswidrig fehlt
  (`auszahlung_schaden_nein`, `auszahlung_beschluss_nein`, `auszahlung_einlage_nein`, `auszahlung_beispiele`).**
* **§ 1196 Abs 2 mit § 1183: Eine Entnahme ohne Einwilligung ist unbefugt und wird ab dem Entnahmetag verzinst (`ohne_einwilligung_verzinst`, `mit_einwilligung_keine_folge`).**

**Annahmen:** (1) Beträge in ganzen Cent, Anteile abgerundet (siehe `ABGB.GesbRBeteiligung`). (2) Die Zweifelsregel des § 1195 Abs 2 Satz 2 greift, wenn die Auslegung des Vertrages nichts Gegenteiliges ergibt
(`zweifel`); das ist Eingabe. (3) „Angemessener Betrag“, „offenbarer Schaden“ sind Eingaben bzw. Wertungen (`ja`, `nein`, `offen`). (4) „Soweit“ in § 1196 Abs 1 Satz 2 wird als ganz oder gar nicht gerechnet.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz:**
  * § 1195 Abs 2 Satz 1 gilt „sofern alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind“, Abs 3 regelt nur den Gewinn. Was bei ungleicher Mitwirkung für den Verlust gilt, sagt der Wortlaut
    nicht; das Modell weist dann den Schlüssel `ungeregelt` aus, statt eine Lesart zu wählen.
  * § 1195 Abs 4 Satz 1 spricht von einem „ein den Umständen nach angemessener Betrag des Jahresgewinns“. Ob der Betrag auch bei einem Verlustjahr zusteht, sagt der Wortlaut nicht; das Modell rechnet mit dem
    Jahresgewinn null und vergibt dann nichts.
  * § 1196 Abs 1 Satz 2: Ob jede der drei Ausnahmen eine eigene Voraussetzung ist oder ob sie sich ergänzen, ergibt der Wortlaut („oder“) als Alternativen; das Modell rechnet sie so.
* Die Jahresabrechnung (§ 1195 Abs 1), die Höhe des angemessenen Betrags und die Bewertung der Mitwirkung (Abs 3), Entgelt für Dienste (Abs 5), die Verteilung bei der Liquidation (§ 1216e Abs 2 Satz 3 nimmt § 1196 Abs 1 aus).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1195, 1196 ABGB | `abrede_gewinn_gilt_im_zweifel_fuer_verlust`, `vorab_plus_rest`, `vorab_und_anteile_hoechstens_gewinn`, `auszahlung_beschluss_nein`, `ohne_einwilligung_verzinst`

namespace AustrianLawLean.ABGB.GesbRGewinn

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.GesbRBeteiligung (anteilsbetrag teile_zusammen_hoechstens_ganzes Zahlungsfehler zinsbeginn)

/-! ## Gewinn- und Verlustschlüssel (§ 1195 Abs 2 und 3) -/

/-- Nach welchem Schlüssel Gewinn oder Verlust zugewiesen wird. -/
inductive Schluessel where
  /-- Im Verhältnis der Kapitalanteile (§ 1195 Abs 2 Satz 1, § 1182 Abs 2). -/
  | kapitalanteile
  /-- Nach der Bestimmung des Gesellschaftsvertrages. -/
  | vertraglich
  /-- Im Verhältnis der Kapitalanteile, bei ungleicher Mitwirkung angemessen berücksichtigt (§ 1195 Abs 3, nur beim Gewinn). -/
  | kapitalanteileMitMitwirkung
  /-- Der Wortlaut gibt keine Regel (Verlust bei ungleicher Mitwirkung ohne Vertragsbestimmung). -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- Was der Gesellschaftsvertrag zu Gewinn und Verlust bestimmt (§ 1195 Abs 2 Satz 2). Alle Felder sind Pflichtangaben. -/
structure Abrede where
  /-- Der Vertrag enthält eine abweichende Bestimmung über den Anteil am Gewinn. -/
  gewinn : Bool
  /-- Der Vertrag enthält eine abweichende Bestimmung über den Anteil am Verlust. -/
  verlust : Bool
  /-- Die Zweifelsregel greift: Die Auslegung ergibt nichts Gegenteiliges (§ 1195 Abs 2 Satz 2 „im Zweifel“). -/
  zweifel : Bool
  deriving DecidableEq, Repr

/-- § 1195 Abs 2 und 3: Schlüssel für den Gewinn. Eine Bestimmung nur über den Verlust gilt im Zweifel auch für den Gewinn; sonst Kapitalanteile, bei ungleicher Mitwirkung angemessen berücksichtigt. -/
def gewinnSchluessel (gleicheMitwirkung : Bool) (a : Abrede) : Schluessel :=
  if a.gewinn || (a.verlust && a.zweifel) then .vertraglich
  else if gleicheMitwirkung then .kapitalanteile
  else .kapitalanteileMitMitwirkung

/-- § 1195 Abs 2: Schlüssel für den Verlust. Eine Bestimmung nur über den Gewinn gilt im Zweifel auch für den Verlust; sonst Kapitalanteile, bei ungleicher Mitwirkung gibt der Wortlaut keine Regel. -/
def verlustSchluessel (gleicheMitwirkung : Bool) (a : Abrede) : Schluessel :=
  if a.verlust || (a.gewinn && a.zweifel) then .vertraglich
  else if gleicheMitwirkung then .kapitalanteile
  else .ungeregelt

/-- **Befund (§ 1195 Abs 2 Satz 1):** Ohne Bestimmung im Vertrag und bei gleicher Mitwirkung gilt für Gewinn und Verlust der Kapitalanteil. -/
theorem ohne_abrede_kapitalanteile (z : Bool) :
    gewinnSchluessel true ⟨false, false, z⟩ = .kapitalanteile ∧ verlustSchluessel true ⟨false, false, z⟩ = .kapitalanteile := by
  cases z <;> decide

/-- **Befund (§ 1195 Abs 2 Satz 2):** Enthält der Vertrag nur eine abweichende Gewinnbestimmung, gilt sie im Zweifel auch für den Verlust. -/
theorem abrede_gewinn_gilt_im_zweifel_fuer_verlust (g : Bool) :
    verlustSchluessel g ⟨true, false, true⟩ = .vertraglich := by
  cases g <;> decide

/-- **Befund (§ 1195 Abs 2 Satz 2):** Ohne Zweifelsregel (Auslegung ergibt etwas Gegenteiliges) bleibt der Verlust bei den Kapitalanteilen, obwohl der Vertrag den Gewinn abweichend regelt. -/
theorem ohne_zweifel_bleibt_verlust_kapitalanteile :
    verlustSchluessel true ⟨true, false, false⟩ = .kapitalanteile := by decide

/-- **Befund (§ 1195 Abs 2 Satz 2):** Bestimmt der Vertrag beides, gilt jede Bestimmung für sich, gleich ob die Zweifelsregel greift. -/
theorem abrede_beide_je_fuer_sich (g z : Bool) :
    gewinnSchluessel g ⟨true, true, z⟩ = .vertraglich ∧ verlustSchluessel g ⟨true, true, z⟩ = .vertraglich := by
  cases g <;> cases z <;> decide

/-- **Befund (§ 1195 Abs 3):** Bei ungleicher Mitwirkung und ohne Vertragsbestimmung gibt der Wortlaut für den Verlust keine Regel. -/
theorem ungleiche_mitwirkung_verlust_ungeregelt :
    verlustSchluessel false ⟨false, false, true⟩ = .ungeregelt ∧
    gewinnSchluessel false ⟨false, false, true⟩ = .kapitalanteileMitMitwirkung := by decide

/-- **Befund (§ 1195 Abs 2 und 3):** Eine abweichende Vertragsbestimmung zum Gewinn geht der Mitwirkungsregel vor. -/
theorem gewinn_vertraglich_geht_vor (g : Bool) (z : Bool) : gewinnSchluessel g ⟨true, false, z⟩ = .vertraglich := by
  cases g <;> cases z <;> decide

/-- Beispiele (Grenzen): Eine Bestimmung nur über den Verlust und Zweifelsregel: der Gewinn folgt ihr; ohne Zweifelsregel nicht. -/
theorem schluessel_beispiele :
    gewinnSchluessel true ⟨false, true, true⟩ = .vertraglich ∧ gewinnSchluessel true ⟨false, true, false⟩ = .kapitalanteile := by
  decide

/-! ## Arbeitsgesellschafter ohne Beteiligung (§ 1195 Abs 4, § 1182 Abs 3) -/

/-- § 1195 Abs 4 Satz 1 mit § 1182 Abs 3 Satz 3: Ein Arbeitsgesellschafter, dem für seine Dienste keine Beteiligung gewährt wird, bekommt einen angemessenen Betrag des Jahresgewinns vorab, höchstens den
Jahresgewinn. Hat ihm der Vertrag eine Beteiligungsquote zuerkannt (§ 1182 Abs 3 Satz 2), gibt es kein Vorab. -/
def arbeitsvorab (quoteZuerkannt : Bool) (jahresgewinn angemessenerBetrag : Nat) : Nat :=
  if quoteZuerkannt then 0 else min angemessenerBetrag jahresgewinn

/-- § 1195 Abs 4 Satz 2: Der den Betrag übersteigende Teil des Jahresgewinns wird den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen. -/
def restgewinn (quoteZuerkannt : Bool) (jahresgewinn angemessenerBetrag : Nat) : Nat :=
  jahresgewinn - arbeitsvorab quoteZuerkannt jahresgewinn angemessenerBetrag

/-- **Befund (§ 1195 Abs 4):** Vorab und Rest ergeben zusammen genau den Jahresgewinn. -/
theorem vorab_plus_rest (q : Bool) (g b : Nat) : arbeitsvorab q g b + restgewinn q g b = g := by
  unfold restgewinn arbeitsvorab
  split <;> simp [Nat.min_def] <;> split <;> omega

/-- **Befund (§ 1195 Abs 4):** Das Vorab übersteigt nie den angemessenen Betrag. -/
theorem vorab_hoechstens_betrag (q : Bool) (g b : Nat) : arbeitsvorab q g b ≤ b := by
  unfold arbeitsvorab
  split <;> simp [Nat.min_def] <;> split <;> omega

/-- **Befund (§ 1195 Abs 4):** Ist der Jahresgewinn nicht größer als der angemessene Betrag, bekommt der Arbeitsgesellschafter den ganzen Jahresgewinn und für die anderen bleibt nichts. -/
theorem kleiner_gewinn_nur_vorab (g b : Nat) (h : g ≤ b) :
    arbeitsvorab false g b = g ∧ restgewinn false g b = 0 := by
  have h1 : min b g = g := by simp [Nat.min_def]; omega
  simp [arbeitsvorab, restgewinn, h1]

/-- **Befund (§ 1182 Abs 3 Satz 2, § 1195 Abs 4):** Mit zuerkannter Beteiligungsquote gibt es kein Vorab. -/
theorem quote_kein_vorab (g b : Nat) : arbeitsvorab true g b = 0 ∧ restgewinn true g b = g := by
  simp [arbeitsvorab, restgewinn]

/-- **Befund (§ 1195 Abs 4):** Vorab und die Anteile zweier Beteiligter am Rest ergeben zusammen höchstens den Jahresgewinn. -/
theorem vorab_und_anteile_hoechstens_gewinn (g b e1 e2 : Nat) :
    arbeitsvorab false g b + anteilsbetrag (restgewinn false g b) e1 (e1 + e2) + anteilsbetrag (restgewinn false g b) e2 (e1 + e2) ≤ g := by
  have h1 := teile_zusammen_hoechstens_ganzes (restgewinn false g b) e1 e2
  have h2 := vorab_plus_rest false g b
  omega

/-- Beispiele (Grenzen): Jahresgewinn 10 000 Cent, angemessener Betrag 3 000: Vorab 3 000, Rest 7 000, davon zwei Beteiligte mit 1 : 1 je 3 500; Betrag über dem Gewinn (12 000): Vorab 10 000, Rest 0;
Betrag genau gleich (10 000): ebenso; mit Quote kein Vorab. -/
theorem arbeit_beispiele :
    arbeitsvorab false 10000 3000 = 3000 ∧ restgewinn false 10000 3000 = 7000 ∧
    anteilsbetrag 7000 1 2 = 3500 ∧
    arbeitsvorab false 10000 12000 = 10000 ∧ restgewinn false 10000 12000 = 0 ∧
    arbeitsvorab false 10000 10000 = 10000 ∧ restgewinn false 10000 10000 = 0 ∧
    arbeitsvorab true 10000 3000 = 0 := by
  decide

/-! ## Auszahlung und Entnahmen (§ 1196) -/

/-- § 1196 Abs 1: Der Anspruch auf Auszahlung des Gewinnanteils kann nicht geltend gemacht werden, soweit die Auszahlung zum offenbaren Schaden der Gesellschaft gereicht, die Gesellschafter etwas anderes beschließen oder
der Gesellschafter vereinbarungswidrig seine Einlage nicht geleistet hat. Ergebnis: Kann der Anspruch geltend gemacht werden? (`ja`: nach diesen Ausnahmen steht nichts entgegen.) -/
def auszahlungGeltendmachbar (offenbarerSchaden : Wertung) (andersBeschlossen einlageNichtGeleistet : Bool) : Wertung :=
  offenbarerSchaden.nicht.und (ofBool (!andersBeschlossen && !einlageNichtGeleistet))

/-- § 1196 Abs 2: Im Übrigen ist ein Gesellschafter nicht befugt, ohne Einwilligung der anderen Gesellschafter Entnahmen zu tätigen. -/
def entnahmeBefugt (einwilligungDerAnderen : Bool) : Bool := einwilligungDerAnderen

/-- Folge einer Entnahme: Ohne Einwilligung ist sie unbefugt und löst die Verzinsung nach § 1183 Abs 1 aus; mit Einwilligung gibt es keine Folge nach diesen Vorschriften. -/
def folgeEntnahme (einwilligungDerAnderen : Bool) (entnommenAm : Datum) : Option Zahlungsfehler :=
  if entnahmeBefugt einwilligungDerAnderen then none else some (.unbefugteEntnahme entnommenAm)

/-- **Befund (§ 1196 Abs 1 Satz 2):** Steht fest, dass die Auszahlung offenbar schadet, kann der Anspruch nicht geltend gemacht werden. -/
theorem auszahlung_schaden_nein (b e : Bool) : auszahlungGeltendmachbar .ja b e = .nein := by
  cases b <;> cases e <;> rfl

/-- **Befund (§ 1196 Abs 1 Satz 2):** Haben die Gesellschafter anderes beschlossen, kann der Anspruch nicht geltend gemacht werden. -/
theorem auszahlung_beschluss_nein (s : Wertung) (e : Bool) : auszahlungGeltendmachbar s true e = .nein := by
  cases s <;> cases e <;> rfl

/-- **Befund (§ 1196 Abs 1 Satz 2):** Fehlt die Einlage vereinbarungswidrig, kann der Anspruch nicht geltend gemacht werden. -/
theorem auszahlung_einlage_nein (s : Wertung) (b : Bool) : auszahlungGeltendmachbar s b true = .nein := by
  cases s <;> cases b <;> rfl

/-- Beispiele (Grenzen): Kein Schaden, kein Beschluss, Einlage geleistet: der Anspruch kann geltend gemacht werden; Schaden offen: offen. -/
theorem auszahlung_beispiele :
    auszahlungGeltendmachbar .nein false false = .ja ∧ auszahlungGeltendmachbar .offen false false = .offen := by
  decide

/-- **Befund (§ 1196 Abs 2, § 1183):** Eine Entnahme ohne Einwilligung wird ab dem Entnahmetag verzinst. -/
theorem ohne_einwilligung_verzinst (d : Datum) :
    folgeEntnahme false d = some (.unbefugteEntnahme d) ∧ (folgeEntnahme false d).map zinsbeginn = some d := by
  simp [folgeEntnahme, entnahmeBefugt, zinsbeginn]

/-- **Befund (§ 1196 Abs 2):** Mit Einwilligung der anderen gibt es keine Folge nach diesen Vorschriften. -/
theorem mit_einwilligung_keine_folge (d : Datum) : folgeEntnahme true d = none := by
  simp [folgeEntnahme, entnahmeBefugt]

end AustrianLawLean.ABGB.GesbRGewinn
