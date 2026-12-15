import AustrianLawLean.Grundlagen.Wertung

/-!
# Erbeserben (Transmission) und Zeitpunkt der Erbfähigkeit (§§ 537, 543 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 537 (`NOR40172821`, „Vererblichkeit des Erbrechts“), § 543 (`NOR40173034`, „Beurteilung der Erbfähigkeit“). Die Begriffe des Erbrechts (§§ 531 bis 535) stehen in `ABGB.ErbrechtBegriffeTitel`, Erbunwürdigkeit (§§ 539 bis 542) in `ABGB.Erbunwuerdigkeit`, der Todeszeitpunkt (§§ 536, 538) in `TEG.Todeszeitpunkt`, die Erbantrittserklärung in `ABGB.Erbantritt`. Die Anwachsung (§ 560) steht in `ABGB.ErbeinsetzungAnwachsung`.

Zitate:
* **§ 537 ABGB:** „(1) Wenn der Erbe den Verstorbenen überlebt hat, geht das Erbrecht auch vor Einantwortung der Erbschaft auf seine Erben (Erbeserben) über, es sei denn, dass der Verstorbene dies ausgeschlossen hat, die Erbschaft ausgeschlagen wurde oder das Erbrecht auf eine andere Art erloschen ist. (2) Die Erbeserben gehen Anwachsungsberechtigten (§ 560) jedenfalls und Ersatzerben (§ 604) dann vor, wenn der Erbe nach Abgabe seiner Erbantrittserklärung verstirbt.“
* **§ 543 ABGB:** „(1) Die Erbfähigkeit muss im Zeitpunkt des Erbanfalls vorliegen. Eine später erlangte Erbfähigkeit ist unbeachtlich und berechtigt daher nicht, anderen das zu entziehen, was ihnen bereits rechtmäßig zugekommen ist. (2) Wer nach dem Erbanfall eine gerichtlich strafbare Handlung gegen die Verlassenschaft im Sinn des § 539 begeht oder die Verwirklichung des wahren letzten Willens des Verstorbenen vereitelt oder zu vereiteln versucht (§ 540), verliert nachträglich seine Erbfähigkeit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 537 (11 Treffer, die ersten zehn gelesen, der letzte nicht abgefragt) und § 543 (19 Treffer, die ersten zehn gelesen, die übrigen neun nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Die gelesenen Rechtssätze zu § 543 betreffen den Erbunfähigkeitsgrund des Ehebruchs (RS0012274 bis RS0012277, RS0012279 bis RS0012281, RS0014973), das Verfahren der Unwürdigkeit nach § 540 (RS0012266) und die Sittenwidrigkeit eines Vertrags (RS0012278); der Ehebruch steht im geltenden § 543 nicht, die Rechtssätze sind daher für die geltende Fassung nicht verwertet. Die Rechtssätze zu § 537 sind teils vor dem ErbRÄG 2015 ergangen und sprechen von „Erbserklärung“ (heute Erbantrittserklärung) und von „Transmission“.
* **§ 537, OGH RS0014958** (`ECLI:AT:OGH0002:1968:RS0014958`, 5 Ob 280/68, 16. 10. 1968): »Die Transmission im engeren Sinn setzt voraus, daß der Erbe stirbt bevor er die angefallene Erbschaft angetreten oder ausgeschlagen hat. Hat der Erbe eine Erbserklärung bereits abgegeben, dann ist der Erbeserbe daran gebunden.« **RS0014960** (`ECLI:AT:OGH0002:1969:RS0014960`, 6 Ob 115/69, 18. 6. 1969): »Stirbt der Erbe vor Abgabe der Erbserklärungen, so ist, wenn ein Ersatzerbe bestimmt wurde, dieser und nicht der Erbeserbe zum Nachlaß berufen.« **RS0014961** (`ECLI:AT:OGH0002:1946:RS0014961`): »Nicht nur der fideikommissarische, sondern auch der Vulgarsubstitut gehen dem Transmissär vor.« Siehe Spannungen.
* **§ 537, OGH RS0012252** (`ECLI:AT:OGH0002:1979:RS0012252`, zuletzt 2 Ob 47/24m, 15. 10. 2024): Das Erbrecht werde schon vor Einantwortung ein vermögenswertes Recht, über das der Erbe unbeschränkt, auch durch Schenkung, verfügen könne. **RS0012251:** Erbschaftsschenkung ausschließlich bis zur Einantwortung. **RS0012253:** Gibt der Erbeserbe seine Erbserklärung vor der Einantwortung des Nachlasses des Transmittenten ab, so könne er nur als Vertreter des ruhenden Nachlasses angesehen werden. **RS0008109, RS0012254, RS0121350, RS0104119** (je gelesen): Transmission bei erblosem Nachlass, Anerbenrecht, Rückstellungsansprüche. Nicht modelliert.

## Spannungen

### § 537: Der Vorrang des Erbeserben vor dem Ersatzerben ohne Erbantrittserklärung
**Art:** Ergänzung

**Wortlaut:** § 537 Abs 2 „Die Erbeserben gehen Anwachsungsberechtigten (§ 560) jedenfalls und Ersatzerben (§ 604) dann vor, wenn der Erbe nach Abgabe seiner Erbantrittserklärung verstirbt.“ (`NOR40172821`)

**Rechtsprechung:** OGH RS0014960 (6 Ob 115/69, 18. 6. 1969): »Stirbt der Erbe vor Abgabe der Erbserklärungen, so ist, wenn ein Ersatzerbe bestimmt wurde, dieser und nicht der Erbeserbe zum Nachlaß berufen.«

**Modell:** Der Wortlaut nennt den Vorrang des Erbeserben vor dem Ersatzerben nur für den Tod nach Abgabe der Erbantrittserklärung; was bei Tod davor gilt, sagt er nicht (`Lesart537.wortlaut` gibt `offen`). Der Rechtssatz, vor der Neufassung ergangen, ordnet den Vorrang dem Ersatzerben zu (`Lesart537.rechtsprechung` gibt `nein`). Beide gehen genau beim Tod vor Abgabe der Erbantrittserklärung auseinander (`lesarten_537_weichen_ab`). Ob der Rechtssatz auf die geltende Fassung übertragbar ist, ist nicht geprüft.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 537 Abs 1 sagt „auf eine andere Art erloschen“; welche Arten das sind, regelt der Wortlaut nicht. Das Modell nimmt es als Eingabe.
* § 537 Abs 2 sagt „jedenfalls“ gegenüber den Anwachsungsberechtigten; das Modell folgt dem Wortlaut: Der Vorrang besteht unabhängig von der Erbantrittserklärung, aber nur, wenn das Erbrecht nach Abs 1 überhaupt übergeht.
* § 543 Abs 1 sagt „im Zeitpunkt des Erbanfalls“; ob der Zeitpunkt des Erbanfalls selbst noch zählt, sagt der Wortlaut nicht ausdrücklich. Das Modell nimmt an, dass eine Erbfähigkeit, die am Tag des Erbanfalls vorliegt, genügt.
* § 543 Abs 2 sagt „nach dem Erbanfall“; das Modell nimmt Taten am Tag des Erbanfalls selbst nicht als „danach“.
* § 543 Abs 2 verweist auf §§ 539 und 540; ob die Tatbestandsmerkmale vorliegen, ist dort geregelt (siehe `ABGB.Erbunwuerdigkeit`). Das Modell führt es als Wertung.

## Befunde

* **§ 537 Abs 1: Das Erbrecht geht vor Einantwortung auf die Erbeserben über genau dann, wenn der Erbe den Verstorbenen überlebt hat und weder ein Ausschluss noch eine Ausschlagung noch ein anderes Erlöschen vorliegt (`uebergang_gdw`).**
* **§ 537 Abs 2: Der Erbeserbe geht dem Anwachsungsberechtigten immer vor, dem Ersatzerben nur nach Abgabe der Erbantrittserklärung; davor weichen Wortlaut und Rechtsprechung ab (`vorrang_vor_anwachsung_immer`, `vorrang_vor_ersatzerbe_nach_antritt`, `lesarten_537_weichen_ab`).**
* **§ 543 Abs 1: Eine später als zum Erbanfall erlangte Erbfähigkeit ist unbeachtlich, eine am Tag des Erbanfalls vorliegende genügt (`beachtlich_gdw`, `spaetere_erbfaehigkeit_entzieht_nichts`).**
* **§ 543 Abs 2: Nach dem Erbanfall verliert die Erbfähigkeit nur, wer danach die Tat begeht (`verlust_nur_nach_erbanfall`, `verlust_folgt_tatbestand`).**
* **Nicht-Leerheit:** `beispiele_537` und `beispiele_543` erreichen jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (2) Zeitpunkte sind Tage als natürliche Zahlen. (3) Für den Tod vor der Erbantrittserklärung wird die Lesart der älteren Rechtsprechung als Rechtsprechungslesart geführt, nicht als geltendes Recht.

## Nicht modelliert

* § 537: der Ersatzerbe (§ 604) und die Anwachsung (§ 560) selbst, die Vertretung des ruhenden Nachlasses durch den Erbeserben (RS0012253), Transmission im Anerbenrecht (RS0121350) und bei erblosem Nachlass (RS0008109, RS0012254), die Erbschaftsschenkung (RS0012251, RS0012252).
* § 543: die Erbfähigkeit im Einzelnen (Rechts- und Handlungsfähigkeit, Lebendsein bei Erbanfall nach § 536), die Verjährung und das Verfahren der Feststellung (RS0012266, RS0012281), das Geständnis nach altem Recht (RS0012277).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.ErbeserbenErbfaehigkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 537: Erbeserben -/

/-- Die Lage nach § 537 Abs 1. Keine Voreinstellungen. -/
structure Uebergang where
  /-- Der Erbe hat den Verstorbenen überlebt. -/
  erbeUeberlebteVerstorbenen : Bool
  /-- Der Verstorbene hat den Übergang ausgeschlossen. -/
  ausgeschlossen : Bool
  /-- Die Erbschaft wurde ausgeschlagen. -/
  ausgeschlagen : Bool
  /-- Das Erbrecht ist auf eine andere Art erloschen. -/
  andersErloschen : Bool
  deriving DecidableEq, Repr

/-- § 537 Abs 1: Geht das Erbrecht vor Einantwortung auf die Erbeserben über? -/
def erbrechtGehtUeber (x : Uebergang) : Bool :=
  x.erbeUeberlebteVerstorbenen && !x.ausgeschlossen && !x.ausgeschlagen && !x.andersErloschen

/-- **Befund (§ 537 Abs 1):** Der Übergang erfolgt genau dann, wenn der Erbe überlebt hat und keiner der drei Ausschlussgründe vorliegt. -/
theorem uebergang_gdw (x : Uebergang) :
    erbrechtGehtUeber x = true ↔
      (x.erbeUeberlebteVerstorbenen = true ∧ x.ausgeschlossen = false ∧ x.ausgeschlagen = false ∧ x.andersErloschen = false) := by
  obtain ⟨a, b, c, d⟩ := x
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Gegen wen der Erbeserbe den Vorrang beansprucht (§ 537 Abs 2). -/
inductive Gegner where
  /-- Ein Anwachsungsberechtigter (§ 560). -/
  | anwachsungsberechtigter
  /-- Ein Ersatzerbe (§ 604). -/
  | ersatzerbe
  deriving DecidableEq, Repr

/-- Lesarten zum Tod vor der Erbantrittserklärung (siehe Spannungen). -/
inductive Lesart537 where
  /-- Wortlaut: § 537 Abs 2 nennt nur den Tod nach Abgabe der Erbantrittserklärung. -/
  | wortlaut
  /-- OGH RS0014960 (älteres Recht): Der Ersatzerbe geht vor. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 537 Abs 2: Geht der Erbeserbe dem Gegner vor? Dem Anwachsungsberechtigten „jedenfalls“; dem Ersatzerben nach Abgabe der Erbantrittserklärung; davor Wortlaut `offen`, Rechtsprechung `nein`. Voraussetzung ist, dass das Erbrecht nach Abs 1 übergeht; sonst gibt es keinen Erbeserben (`nein`). -/
def erbeserbeGehtVor (l : Lesart537) (uebergang : Bool) (erbantrittserklaerungAbgegeben : Bool) : Gegner → Wertung
  | .anwachsungsberechtigter => if uebergang then ja else nein
  | .ersatzerbe =>
      if !uebergang then nein
      else if erbantrittserklaerungAbgegeben then ja
      else match l with
        | .wortlaut => offen
        | .rechtsprechung => nein

/-- **Befund (§ 537 Abs 2 „jedenfalls“):** Geht das Erbrecht über, geht der Erbeserbe dem Anwachsungsberechtigten in beiden Lesarten und unabhängig von der Erbantrittserklärung vor. -/
theorem vorrang_vor_anwachsung_immer (l : Lesart537) (a : Bool) :
    erbeserbeGehtVor l true a .anwachsungsberechtigter = ja := by
  cases l <;> rfl

/-- **Befund (§ 537 Abs 2):** Nach Abgabe der Erbantrittserklärung geht der Erbeserbe dem Ersatzerben in beiden Lesarten vor. -/
theorem vorrang_vor_ersatzerbe_nach_antritt (l : Lesart537) :
    erbeserbeGehtVor l true true .ersatzerbe = ja := by
  cases l <;> rfl

/-- **Befund (§ 537 Abs 1):** Geht das Erbrecht nicht über, geht kein Erbeserbe vor, gleich gegen wen. -/
theorem ohne_uebergang_kein_vorrang (l : Lesart537) (a : Bool) (g : Gegner) :
    erbeserbeGehtVor l false a g = nein := by
  cases l <;> cases g <;> rfl

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau beim Vorrang vor dem Ersatzerben ohne Erbantrittserklärung auseinander. -/
theorem lesarten_537_weichen_ab (u a : Bool) (g : Gegner) :
    erbeserbeGehtVor .wortlaut u a g ≠ erbeserbeGehtVor .rechtsprechung u a g ↔
      (u = true ∧ a = false ∧ g = .ersatzerbe) := by
  cases u <;> cases a <;> cases g <;> decide

/-- **Beispiele (§ 537, jeder Ausgang):** Übergang nach Überleben; kein Übergang bei Ausschlagung; Vorrang gegenüber dem Anwachsungsberechtigten; Vorrang gegenüber dem Ersatzerben mit und ohne Erbantrittserklärung. -/
theorem beispiele_537 :
    erbrechtGehtUeber ⟨true, false, false, false⟩ = true ∧ erbrechtGehtUeber ⟨true, false, true, false⟩ = false ∧
    erbrechtGehtUeber ⟨false, false, false, false⟩ = false ∧
    erbeserbeGehtVor .wortlaut true false .anwachsungsberechtigter = ja ∧
    erbeserbeGehtVor .wortlaut true true .ersatzerbe = ja ∧ erbeserbeGehtVor .wortlaut true false .ersatzerbe = offen ∧
    erbeserbeGehtVor .rechtsprechung true false .ersatzerbe = nein := by
  decide

/-! ## § 543: Erbfähigkeit -/

/-- § 543 Abs 1: Ist die Erbfähigkeit beachtlich, die ein Erbe an einem Tag erlangt hat? Beachtlich ist sie, wenn sie spätestens am Tag des Erbanfalls vorliegt (Tage als natürliche Zahlen). -/
def erbfaehigkeitBeachtlich (erlangtAm erbanfall : Nat) : Bool := decide (erlangtAm ≤ erbanfall)

/-- **Befund (§ 543 Abs 1, Grenze beidseitig):** Die Erbfähigkeit ist beachtlich genau dann, wenn sie nicht nach dem Erbanfall erlangt wurde. -/
theorem beachtlich_gdw (e a : Nat) : erbfaehigkeitBeachtlich e a = true ↔ e ≤ a := by
  unfold erbfaehigkeitBeachtlich
  exact decide_eq_true_iff

/-- **Befund (§ 543 Abs 1 Satz 2):** Eine später erlangte Erbfähigkeit ist unbeachtlich: Sie entzieht anderen nichts. -/
theorem spaetere_erbfaehigkeit_entzieht_nichts (e a : Nat) (h : a < e) : erbfaehigkeitBeachtlich e a = false := by
  unfold erbfaehigkeitBeachtlich
  simp; omega

/-- § 543 Abs 2: Verliert der Erbe nachträglich die Erbfähigkeit? `nein`, wenn die Tat nicht nach dem Erbanfall liegt (davor gelten §§ 539, 540 unmittelbar); sonst so, wie die Wertung der Tatbestände der §§ 539 oder 540 ausfällt. -/
def verliertErbfaehigkeit (tatAm erbanfall : Nat) (tatbestand539Oder540 : Wertung) : Wertung :=
  if erbanfall < tatAm then tatbestand539Oder540 else nein

/-- **Befund (§ 543 Abs 2 „nach dem Erbanfall“):** Eine Tat am Tag des Erbanfalls oder davor führt nicht zum nachträglichen Verlust nach Abs 2. -/
theorem verlust_nur_nach_erbanfall (t a : Nat) (w : Wertung) (h : t ≤ a) : verliertErbfaehigkeit t a w = nein := by
  unfold verliertErbfaehigkeit
  simp; omega

/-- **Befund (§ 543 Abs 2):** Liegt die Tat nach dem Erbanfall, entscheidet allein der Tatbestand. -/
theorem verlust_folgt_tatbestand (t a : Nat) (w : Wertung) (h : a < t) : verliertErbfaehigkeit t a w = w := by
  unfold verliertErbfaehigkeit
  simp; omega

/-- **Beispiele (§ 543, jeder Ausgang, Grenzen beidseitig):** Erbfähigkeit am Tag des Erbanfalls beachtlich, einen Tag später nicht; Tat am Tag des Erbanfalls kein Verlust, einen Tag später Verlust, offener Tatbestand `offen`. -/
theorem beispiele_543 :
    erbfaehigkeitBeachtlich 10 10 = true ∧ erbfaehigkeitBeachtlich 11 10 = false ∧
    verliertErbfaehigkeit 10 10 ja = nein ∧ verliertErbfaehigkeit 11 10 ja = ja ∧
    verliertErbfaehigkeit 11 10 offen = offen ∧ verliertErbfaehigkeit 11 10 nein = nein := by
  decide

end AustrianLawLean.ABGB.ErbeserbenErbfaehigkeit
