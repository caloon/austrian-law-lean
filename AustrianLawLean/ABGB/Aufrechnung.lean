/-!
# Aufrechnung: Voraussetzungen und Wirkung (§§ 1438 und 1439 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1438 (`NOR12019184`), § 1439 (`NOR40120168`). Die Grenzen der Aufrechnung (§§ 1440 bis 1443) stehen in `ABGB.AufrechnungGrenzen`; die Tilgungsreihenfolge (§§ 1415, 1416) ist nicht Teil dieses Pakets.

Zitate:
* **§ 1438 ABGB (Compensation):** „Wenn Forderungen gegenseitig zusammentreffen, die richtig, gleichartig, und so beschaffen sind, daß eine Sache, die dem Einen als Gläubiger gebührt, von diesem auch als Schuldner dem Andern entrichtet werden kann; so entsteht, in so weit die Forderungen sich gegen einander ausgleichen, eine gegenseitige Aufhebung der Verbindlichkeiten (Compensation), welche schon für sich die gegenseitige Zahlung bewirket.“
* **§ 1439 ABGB:** „Zwischen einer richtigen und nicht richtigen, so wie zwischen einer fälligen und noch nicht fälligen Forderung findet die Compensation nicht Statt. In wie fern gegen eine Insolvenzmasse die Compensation Statt finde, wird in der Insolvenzordnung bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1438"` (279 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1439"` (16 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen 269 Treffer zu § 1438 und 6 zu § 1439, VwGH und VfGH.
* **§ 1438, OGH RS0021065** (`ECLI:AT:OGH0002:1988:RS0021065`, 8 Entscheidungen, zuletzt 2026): »Ein am Stichtag bestehender Zinsrückstand ist mangels einer bis dahin erfolgten Aufrechnungserklärung ungeachtet des Bestandes aufrechenbarer Gegenforderungen nicht getilgt. Eine nach der Auflösungserklärung erklärte Aufrechnung des Mietzinsschuldners wirkt zwar zurück, beseitigt aber nicht rückwirkend die Wirksamkeit der auf den Zinsrückstand gestützten rechtsgestaltenden Aufhebungserklärung.« Siehe Spannungen.
* **§ 1438, OGH RS0033973** (`ECLI:AT:OGH0002:1972:RS0033973`, 23 Entscheidungen, zuletzt 2026): »Die später erklärte Aufrechnung ist auf den Zeitpunkt der Aufrechenbarkeit zurückzubeziehen.« Das Modell führt es (`wirkungsTag`).
* **§ 1438, OGH RS0034059** (`ECLI:AT:OGH0002:1972:RS0034059`, 22 Entscheidungen, zuletzt 2026): »Eine zur Aufrechnung herangezogene Gegenforderung muss ziffernmäßig bestimmt angegeben werden.« **RS0033824** (`ECLI:AT:OGH0002:1977:RS0033824`, 6 Entscheidungen, zuletzt 2026): Bei außerprozessualer Aufrechnungserklärung sei zu berücksichtigen, ob und inwieweit die Klagsforderung bei Schluss der mündlichen Verhandlung durch Aufrechnung getilgt ist. Das Modell führt die ziffernmäßige Bestimmtheit als Eingabe (`ziffernmaessigBestimmt`); der Prozess ist nicht modelliert.
* **§ 1438, OGH RS0032790** (`ECLI:AT:OGH0002:1980:RS0032790`, 15 Entscheidungen, zuletzt 2026): Der Zessus könne gegenüber dem Zessionar auch mit Gegenforderungen aufrechnen, bei denen im Zeitpunkt der Abtretung noch nicht alle Erfordernisse der Aufrechenbarkeit vorlagen. Die Aufrechnung gegen den Zessionar steht in `ABGB.AufrechnungGrenzen`.
* **§ 1438, OGH RS0127717, RS0143778, RS0019454, RS0119629, RS0033300** (je gelesen): Aufrechnung durch das Kreditinstitut gegen Sparbuchforderungen (RS0127717, RS0143778), der Vorschuss, der »abgerechnet und nicht gegen sie aufgerechnet« wird (RS0019454), Tilgungsreihenfolge nach den §§ 1415, 1416 (RS0119629, RS0033300). Nicht modelliert.
* **§ 1439, OGH RS0110833, RS0110834** (`ECLI:AT:OGH0002:1998:RS0110833`, `ECLI:AT:OGH0002:1998:RS0110834`, zuletzt 2019 und 2015): »Die in § 1439 ABGB normierte Voraussetzung, dass nur richtige Forderungen Gegenstand der Aufrechnung sein könnten, ist einschränkend dahin zu verstehen, dass nur die Gegenforderung richtig sein muss; soweit eine unrichtige Hauptforderung zahlbar ist, kann gegen sie auch aufgerechnet werden. Das Verbot des § 1439 ABGB besteht somit nur zugunsten des Besitzers der richtigen Forderung«. Siehe Spannungen.
* **§ 1439, OGH RS0033731** (`ECLI:AT:OGH0002:1985:RS0033731`, 7 Entscheidungen, zuletzt 2017): »Nur für die Forderung des Aufrechnungsgegners, gegen die aufgerechnet werden soll, ist die Fälligkeit dann nicht zu fordern, wenn der Aufrechnende berechtigt ist, vorzeitig zu zahlen.« **RS0033753** (`ECLI:AT:OGH0002:1958:RS0033753`, 4 Entscheidungen, zuletzt 2014): »Aufrechnung einer fälligen Gegenforderung mit einer nicht fälligen Hauptforderung ist ohne Zustimmung des Gläubigers unzulässig.« **RS0033762** (`ECLI:AT:OGH0002:1985:RS0033762`, 8 Entscheidungen, zuletzt 2018): Bei vorzeitig zahlbarer Schuld des Aufrechnenden wirke die spätere Aufrechnungserklärung auf den Zeitpunkt zurück, in dem die Forderung des Aufrechnenden fällig und die Forderung des Aufrechnungsgegners vorzeitig erfüllbar waren und sich so gegenüberstanden.
* **§ 1439, OGH RS0033772, RS0033974** (`ECLI:AT:OGH0002:1981:RS0033772`, `ECLI:AT:OGH0002:1981:RS0033974`): Mit einer Masseforderung kann ohne Einschränkung gegen eine Forderung der Masse aufgerechnet werden; es gelten nicht die Vorschriften der §§ 19, 20 KO, sondern nur die allgemeinen Bestimmungen des ABGB. **RS0033937, RS0033722, RS0033863** (je gelesen): Vorzeitige Tilgung von Teilverpflichtungen (RS0033937), rechtlicher Zusammenhang (RS0033722), Teilurteil (RS0033863). Nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1438 sagt ‚richtig, gleichartig, und so beschaffen, daß eine Sache […] entrichtet werden kann‘; was „richtig“ heißt, regelt der Wortlaut nicht. Das Modell führt die Richtigkeit als Tatsache je Forderung.
* § 1438 sagt „in so weit die Forderungen sich gegen einander ausgleichen“; das Modell rechnet in ganzen Cent: Es hebt sich in Höhe des Kleineren beider Beträge auf (`aufheben`).
* § 1439 Satz 2 verweist für die Insolvenzmasse auf die Insolvenzordnung; das Modell trifft dazu keine Aussage.

### § 1438: Aufrechnung nur durch Erklärung
**Art:** Ergänzung

**Wortlaut:** § 1438 „[…] so entsteht, in so weit die Forderungen sich gegen einander ausgleichen, eine gegenseitige Aufhebung der Verbindlichkeiten (Compensation), welche schon für sich die gegenseitige Zahlung bewirket.“ (`NOR12019184`)

**Rechtsprechung:** OGH RS0021065 (zuletzt 2026): »Ein am Stichtag bestehender Zinsrückstand ist mangels einer bis dahin erfolgten Aufrechnungserklärung ungeachtet des Bestandes aufrechenbarer Gegenforderungen nicht getilgt.« Und RS0033973: »Die später erklärte Aufrechnung ist auf den Zeitpunkt der Aufrechenbarkeit zurückzubeziehen.«

**Modell:** Der Wortlaut lässt die Aufhebung „schon für sich“ eintreten; die Rechtsprechung verlangt die Erklärung (mit Rückwirkung auf die Aufrechenbarkeit). Beide Lesarten sind als `LesartAufrechnung` geführt (`lesarten_weichen_ohne_erklaerung_ab`, `beispiel_ohne_erklaerung`).

### § 1439: Richtigkeit und Fälligkeit nur der Gegenforderung
**Art:** Einschränkung

**Wortlaut:** § 1439 „Zwischen einer richtigen und nicht richtigen, so wie zwischen einer fälligen und noch nicht fälligen Forderung findet die Compensation nicht Statt.“ (`NOR40120168`)

**Rechtsprechung:** OGH RS0110834 (zuletzt 2015): »[…] dass nur die Gegenforderung richtig sein muss; soweit eine unrichtige Hauptforderung zahlbar ist, kann gegen sie auch aufgerechnet werden.« Und RS0033731 (zuletzt 2017): »Nur für die Forderung des Aufrechnungsgegners, gegen die aufgerechnet werden soll, ist die Fälligkeit dann nicht zu fordern, wenn der Aufrechnende berechtigt ist, vorzeitig zu zahlen.«

**Modell:** Der Wortlaut schließt die Aufrechnung zwischen richtiger und nicht richtiger sowie zwischen fälliger und noch nicht fälliger Forderung aus; die Rechtsprechung lässt sie zu, wenn die Forderung des Aufrechnungsgegners (Hauptforderung) unrichtig ist oder wenn sie nicht fällig ist und der Aufrechnende vorzeitig zahlen darf. Beide Lesarten sind als `LesartAufrechnung` geführt (`hauptforderung_unrichtig_beispiel`, `vorzeitig_beispiel`, `gegenforderung_nicht_faellig_nie`).

## Befunde

* **§ 1438: Gegenseitig zusammentreffende, richtige, gleichartige und entrichtbare Forderungen heben sich in Höhe der kleineren auf; es bleibt nur die Differenz, und nur auf einer Seite (`aufheben_hoechstens_eine_seite`, `aufheben_differenz`, `aufheben_symmetrisch`, `aufheben_bis_auf_cent`).**
* **§ 1439: Richtigkeit und Fälligkeit beider Forderungen sind nach dem Wortlaut Voraussetzung (`wortlaut_braucht_alles`); die Rechtsprechung verlangt sie nur für die Gegenforderung, nicht für die Hauptforderung, wenn der Aufrechnende vorzeitig zahlen darf (`hauptforderung_unrichtig_beispiel`, `vorzeitig_beispiel`).**
* **Wirkung nach der Rechtsprechung: Aufrechnung nur nach Erklärung; sie wirkt zurück auf den Tag, an dem beide Forderungen aufrechenbar waren, nie auf einen früheren (`wirkungstag_ist_max`, `erklaerung_vor_aufrechenbarkeit_wirkungslos`).**
* **Nicht-Leerheit:** `aufrechnung_beispiele` erreicht jeden Ausgang.

**Annahmen:** (1) Gegenseitigkeit, Gleichartigkeit, Entrichtbarkeit, Richtigkeit, Fälligkeit, vorzeitige Zahlbarkeit und die Erklärung sind Tatsachen und Eingaben. (2) Gegenforderung ist die Forderung des Aufrechnenden, Hauptforderung die des Aufrechnungsgegners (Wortgebrauch der Rechtsprechung). (3) Beträge sind ganze Cent; die Tage der Fälligkeit sind Zahlen, an denen eine Forderung ab diesem Tag fällig ist; die vorzeitige Zahlbarkeit der Hauptforderung wird durch den Fälligkeitstag ersetzt, an dem sie dem Aufrechnenden erstmals zahlbar ist. (4) Die Prozessregeln (§ 391 ZPO) sind nicht modelliert.

## Nicht modelliert

* § 1438: Der Prozess (RS0033824), Sparbuch (RS0127717, RS0143778), Vorschuss (RS0019454), Tilgungsreihenfolge (RS0119629, RS0033300), Aufrechnung nach Abtretung (RS0032790), Aufrechnung im Mietrecht (RS0021065), die übrigen 269 nicht abgefragten Treffer.
* § 1439: Die Insolvenzmasse (Satz 2, RS0033772, RS0033974), vorzeitige Tilgung von Teilverpflichtungen (RS0033937), rechtlicher Zusammenhang (RS0033722), Teilurteil (RS0033863), die übrigen 6 nicht abgefragten Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1438–1439 ABGB, OGH RS0021065, RS0033973, RS0034059, RS0033824 | `aufheben_hoechstens_eine_seite`, `aufheben_differenz`, `aufheben_symmetrisch`, `aufheben_bis_auf_cent`

namespace AustrianLawLean.ABGB.Aufrechnung

/-! ## Wirkung der Aufrechnung (§ 1438 ABGB) -/

/-- Was von beiden Forderungen übrig bleibt. -/
structure Rest where
  /-- Rest der Hauptforderung (des Aufrechnungsgegners). -/
  haupt : Nat
  /-- Rest der Gegenforderung (des Aufrechnenden). -/
  gegen : Nat
  deriving DecidableEq, Repr

/-- § 1438: „in so weit die Forderungen sich gegen einander ausgleichen, eine gegenseitige Aufhebung der Verbindlichkeiten“: Beide Beträge mindern sich um den kleineren. -/
def aufheben (haupt gegen : Nat) : Rest := ⟨haupt - min haupt gegen, gegen - min haupt gegen⟩

/-- **Befund (§ 1438):** Nach der Aufhebung bleibt höchstens auf einer Seite etwas übrig. -/
theorem aufheben_hoechstens_eine_seite (h g : Nat) : (aufheben h g).haupt = 0 ∨ (aufheben h g).gegen = 0 := by
  unfold aufheben
  simp only
  omega

/-- **Befund (§ 1438):** Der Rest ist die Differenz: Ist die Gegenforderung höchstens so hoch wie die Hauptforderung, bleibt der Unterschied bei der Hauptforderung und nichts bei der Gegenforderung. -/
theorem aufheben_differenz (h g : Nat) (hg : g ≤ h) : aufheben h g = ⟨h - g, 0⟩ := by
  unfold aufheben
  simp only [Rest.mk.injEq]
  omega

/-- **Befund (§ 1438):** Die Aufhebung ist symmetrisch in den beiden Forderungen. -/
theorem aufheben_symmetrisch (h g : Nat) : aufheben h g = ⟨(aufheben g h).gegen, (aufheben g h).haupt⟩ := by
  unfold aufheben
  simp only [Nat.min_comm]

/-- **Befund (§ 1438, Grenzen):** Gleich hohe Forderungen heben sich ganz auf; ist die Hauptforderung um einen Cent höher, bleibt ein Cent. -/
theorem aufheben_bis_auf_cent (n : Nat) : aufheben n n = ⟨0, 0⟩ ∧ aufheben (n + 1) n = ⟨1, 0⟩ ∧ aufheben n (n + 1) = ⟨0, 1⟩ := by
  unfold aufheben
  simp only [Rest.mk.injEq]
  omega

/-! ## Voraussetzungen (§§ 1438 und 1439 ABGB) -/

/-- Die Lage zweier Forderungen. Keine Voreinstellungen. -/
structure Aufrechnungslage where
  /-- Die Forderungen treffen gegenseitig zusammen. -/
  gegenseitig : Bool
  /-- Die Forderungen sind gleichartig. -/
  gleichartig : Bool
  /-- Eine Sache, die dem einen als Gläubiger gebührt, kann von diesem auch als Schuldner dem anderen entrichtet werden. -/
  entrichtbar : Bool
  /-- Die Gegenforderung (des Aufrechnenden) ist richtig. -/
  gegenforderungRichtig : Bool
  /-- Die Hauptforderung (des Aufrechnungsgegners) ist richtig. -/
  hauptforderungRichtig : Bool
  /-- Die Gegenforderung ist fällig. -/
  gegenforderungFaellig : Bool
  /-- Die Hauptforderung ist fällig. -/
  hauptforderungFaellig : Bool
  /-- Der Aufrechnende darf die Hauptforderung vorzeitig bezahlen (RS0033731). -/
  darfVorzeitigZahlen : Bool
  /-- Die Aufrechnung wurde erklärt (RS0021065). -/
  erklaert : Bool
  /-- Die Gegenforderung wurde ziffernmäßig bestimmt angegeben (RS0034059). -/
  ziffernmaessigBestimmt : Bool
  deriving DecidableEq, Repr

/-- Wie die §§ 1438 und 1439 gelesen werden. -/
inductive LesartAufrechnung where
  /-- Nur der Wortlaut: Beide Forderungen richtig und fällig, die Aufhebung tritt von selbst ein. -/
  | wortlaut
  /-- Mit der Rechtsprechung: nur die Gegenforderung muss richtig und fällig sein (RS0110834, RS0033731), die Erklärung ist nötig (RS0021065) und die Gegenforderung muss ziffernmäßig bestimmt sein (RS0034059). -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Tritt die Aufhebung der Verbindlichkeiten ein? -/
def Aufrechnungslage.tritt_ein (l : LesartAufrechnung) (a : Aufrechnungslage) : Bool :=
  a.gegenseitig && a.gleichartig && a.entrichtbar && a.gegenforderungRichtig && a.gegenforderungFaellig &&
    (match l with
     | .wortlaut => a.hauptforderungRichtig && a.hauptforderungFaellig
     | .mitRechtsprechung => (a.hauptforderungFaellig || a.darfVorzeitigZahlen) && a.erklaert && a.ziffernmaessigBestimmt)

/-- Wirkung auf die Beträge: Tritt die Aufhebung ein, mindern sich beide um den kleineren; sonst bleiben sie. -/
def Aufrechnungslage.wirkung (l : LesartAufrechnung) (a : Aufrechnungslage) (haupt gegen : Nat) : Rest :=
  if a.tritt_ein l then aufheben haupt gegen else ⟨haupt, gegen⟩

/-- Ein Fall, in dem alles erfüllt ist. -/
def beispiel : Aufrechnungslage :=
  { gegenseitig := true, gleichartig := true, entrichtbar := true, gegenforderungRichtig := true, hauptforderungRichtig := true,
    gegenforderungFaellig := true, hauptforderungFaellig := true, darfVorzeitigZahlen := false, erklaert := true, ziffernmaessigBestimmt := true }

/-- **Befund (§§ 1438, 1439, Wortlaut):** Nach dem Wortlaut sind alle Voraussetzungen erforderlich: Fehlt eine, tritt die Aufhebung nicht ein. -/
theorem wortlaut_braucht_alles :
    beispiel.tritt_ein .wortlaut = true ∧
    { beispiel with gegenseitig := false }.tritt_ein .wortlaut = false ∧ { beispiel with gleichartig := false }.tritt_ein .wortlaut = false ∧
    { beispiel with entrichtbar := false }.tritt_ein .wortlaut = false ∧ { beispiel with gegenforderungRichtig := false }.tritt_ein .wortlaut = false ∧
    { beispiel with hauptforderungRichtig := false }.tritt_ein .wortlaut = false ∧ { beispiel with gegenforderungFaellig := false }.tritt_ein .wortlaut = false ∧
    { beispiel with hauptforderungFaellig := false }.tritt_ein .wortlaut = false := by
  decide

/-- **Befund (Lesarten zu § 1438):** Ohne Erklärung tritt die Aufhebung nach dem Wortlaut ein, nach der Rechtsprechung nicht. -/
theorem lesarten_weichen_ohne_erklaerung_ab :
    { beispiel with erklaert := false }.tritt_ein .wortlaut = true ∧ { beispiel with erklaert := false }.tritt_ein .mitRechtsprechung = false := by
  decide

/-- **Befund (Lesarten zu § 1438), Beispiel:** Nicht erklärt: Nach dem Wortlaut bleiben von 10 000 gegen 4 000 Cent noch 6 000, nach der Rechtsprechung bleibt alles. -/
theorem beispiel_ohne_erklaerung :
    ({ beispiel with erklaert := false }.wirkung .wortlaut 10000 4000) = ⟨6000, 0⟩ ∧
    ({ beispiel with erklaert := false }.wirkung .mitRechtsprechung 10000 4000) = ⟨10000, 4000⟩ := by
  decide

/-- **Befund (RS0110834), Beispiel:** Ist nur die Hauptforderung unrichtig, tritt die Aufhebung nach dem Wortlaut nicht ein, nach der Rechtsprechung schon. -/
theorem hauptforderung_unrichtig_beispiel :
    { beispiel with hauptforderungRichtig := false }.tritt_ein .wortlaut = false ∧
    { beispiel with hauptforderungRichtig := false }.tritt_ein .mitRechtsprechung = true := by
  decide

/-- **Befund (RS0033731, RS0033753), Beispiel:** Ist die Hauptforderung noch nicht fällig, so tritt die Aufhebung nur ein, wenn der Aufrechnende vorzeitig zahlen darf (nach der Rechtsprechung). -/
theorem vorzeitig_beispiel :
    { beispiel with hauptforderungFaellig := false, darfVorzeitigZahlen := true }.tritt_ein .mitRechtsprechung = true ∧
    { beispiel with hauptforderungFaellig := false, darfVorzeitigZahlen := false }.tritt_ein .mitRechtsprechung = false := by
  decide

/-- **Befund (§ 1439, RS0033753):** Eine nicht fällige Gegenforderung (des Aufrechnenden) ist nach keiner Lesart aufrechenbar. -/
theorem gegenforderung_nicht_faellig_nie (l : LesartAufrechnung) :
    { beispiel with gegenforderungFaellig := false, darfVorzeitigZahlen := true }.tritt_ein l = false := by
  cases l <;> decide

/-! ## Zeitpunkt der Wirkung (RS0033973, RS0033762) -/

/-- Auf welchen Tag wirkt die erklärte Aufrechnung zurück? Auf den Tag, an dem beide Forderungen sich aufrechenbar gegenüberstanden (der spätere der beiden Fälligkeitstage, bei vorzeitig zahlbarer Hauptforderung der Tag, ab dem sie zahlbar ist); eine Erklärung vor diesem Tag wirkt nicht (`none`). -/
def wirkungsTag (erklaerungstag faelligGegen zahlbarHaupt : Nat) : Option Nat :=
  if max faelligGegen zahlbarHaupt ≤ erklaerungstag then some (max faelligGegen zahlbarHaupt) else none

/-- **Befund (RS0033973):** Die später erklärte Aufrechnung wirkt auf den späteren der beiden Tage zurück, unabhängig vom Erklärungstag. -/
theorem wirkungstag_ist_max (e g h : Nat) (he : max g h ≤ e) : wirkungsTag e g h = some (max g h) := by
  simp [wirkungsTag, he]

/-- **Befund (RS0033973, Grenze):** Am Tag der Aufrechenbarkeit wirkt die Erklärung noch, einen Tag davor nicht. -/
theorem erklaerung_vor_aufrechenbarkeit_wirkungslos (g h : Nat) :
    wirkungsTag (max g h) g h = some (max g h) ∧ wirkungsTag (max g h + 1) g h = some (max g h) ∧
    (∀ e, e < max g h → wirkungsTag e g h = none) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [wirkungsTag]
  · simp [wirkungsTag]
  · intro e he
    simp [wirkungsTag]
    omega

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang kommt vor. -/
theorem aufrechnung_beispiele :
    beispiel.wirkung .wortlaut 10000 4000 = ⟨6000, 0⟩ ∧ beispiel.wirkung .mitRechtsprechung 4000 10000 = ⟨0, 6000⟩ ∧
    { beispiel with gleichartig := false }.wirkung .wortlaut 10000 4000 = ⟨10000, 4000⟩ ∧
    wirkungsTag 20 10 15 = some 15 ∧ wirkungsTag 14 10 15 = none := by
  decide

end AustrianLawLean.ABGB.Aufrechnung
