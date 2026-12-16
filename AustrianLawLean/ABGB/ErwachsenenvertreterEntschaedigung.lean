import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ObsorgeEntschaedigung
import AustrianLawLean.ABGB.ErwachsenenvertreterPflichten

/-!
# Entschädigung, Entgelt und Aufwandsersatz des gerichtlichen Erwachsenenvertreters (§ 276 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Sechstes Hauptstück, § 276 (`NOR40193031`), „Entschädigung, Entgelt und Aufwandersatz“. Die entsprechenden Regeln für die mit der Obsorge betraute Person (§ 229, `NOR40193021`, zum Vergleich zitiert) stehen in `ABGB.ObsorgeEntschaedigung` (§§ 229, 230), deren Rechnung dieses Modul wiederverwendet; der Aufwandsersatz des gewählten und des gesetzlichen Erwachsenenvertreters (§ 249 Abs 2) in `ABGB.ErwachsenenvertreterPflichten`, mit dessen Rechnung Abs 4 übereinstimmt.

Zitate:
* **§ 276 Abs 1 ABGB:** „Dem gerichtlichen Erwachsenenvertreter gebührt eine jährliche Entschädigung zuzüglich der allenfalls zu entrichtenden Umsatzsteuer. Die Entschädigung beträgt fünf Prozent sämtlicher Einkünfte der vertretenen Person nach Abzug der davon zu entrichtenden Steuern und Abgaben, wobei Bezüge, die kraft besonderer gesetzlicher Anordnung zur Deckung bestimmter Aufwendungen dienen, nicht als Einkünfte zu berücksichtigen sind. Übersteigt der Wert des Vermögens der vertretenen Person 15 000 Euro, so sind darüber hinaus pro Jahr zwei Prozent des Mehrbetrags an Entschädigung zu gewähren. Ist der gerichtliche Erwachsenenvertreter kürzer als ein volles Jahr tätig, so vermindert sich der Anspruch auf Entschädigung entsprechend.“
* **§ 276 Abs 2 ABGB:** „Das Gericht hat die so berechnete Entschädigung zu mindern, wenn es dies aus besonderen Gründen, insbesondere wenn die Tätigkeit nach Art oder Umfang mit einem bloß geringen Aufwand an Zeit und Mühe verbunden ist oder die vertretene Person ein besonders hohes Vermögen hat, für angemessen hält. Bei besonders umfangreichen und erfolgreichen Bemühungen des gerichtlichen Erwachsenenvertreters, insbesondere im ersten Jahr seiner Tätigkeit oder im Bereich der Personensorge, kann das Gericht die Entschädigung auch mit bis zu zehn Prozent der Einkünfte und bis zu fünf Prozent des Mehrbetrags vom Vermögen bemessen. Dies gilt auch, wenn der gerichtliche Erwachsenenvertreter ausschließlich aufgrund der Art der ihm übertragenen Angelegenheit für eine besonders kurze Zeit tätig war und deshalb die nach Abs. 1 berechnete Entschädigung unangemessen niedrig ist. Bei der Ermittlung des Wertes des Vermögens nach Abs. 1 sind Verbindlichkeiten ausnahmsweise außer Acht zu lassen, wenn die Tätigkeit des gerichtlichen Erwachsenenvertreters wegen der bestehenden Verbindlichkeiten mit einem besonderen Aufwand verbunden war.“
* **§ 276 Abs 3 ABGB:** „Nützt der gerichtliche Erwachsenenvertreter für Angelegenheiten, deren Besorgung sonst einem Dritten entgeltlich übertragen werden müsste, seine besonderen beruflichen Kenntnisse und Fähigkeiten, so hat er hiefür einen Anspruch auf angemessenes Entgelt. Dieser Anspruch besteht für die Kosten einer rechtsfreundlichen Vertretung jedoch nicht, soweit bei der vertretenen Person die Voraussetzungen für die Bewilligung der Verfahrenshilfe gegeben sind oder diese Kosten nach gesetzlichen Vorschriften vom Gegner ersetzt werden.“
* **§ 276 Abs 4 ABGB:** „Die zur zweckentsprechenden Ausübung der gerichtlichen Erwachsenenvertretung notwendigen Barauslagen, die tatsächlichen Aufwendungen und die angemessenen Kosten einer zur Deckung der Haftung nach § 249 Abs. 1 abgeschlossenen Haftpflichtversicherung sind dem gerichtlichen Erwachsenenvertreter zu erstatten, soweit sie nach gesetzlichen Vorschriften nicht unmittelbar von Dritten getragen werden. Ist der einzelne Nachweis dem gerichtlichen Erwachsenenvertreter nicht zumutbar, so ist ein angemessener Pauschalbetrag zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §276" --text --anzahl 10`: 144 Treffer, gelesen die ersten zehn. Nicht abgefragt: VwGH und VfGH.
* **§ 276 Abs 1 Satz 3, OGH RS0153226** (`ECLI:AT:OGH0002:2026:RS0153226`, 4Ob51/26t): »Die Bewertung einer Liegenschaft im Rahmen der Bestätigung der Pflegschaftsrechnung dient ausschließlich als Basis für die vermögensabhängige Entschädigung des gerichtlichen Erwachsenenvertreters. Ein darüber hinausgehendes rechtliches Interesse an einer bestimmten Bewertung unstrittig vorhandener Vermögenswerte in der Pflegschaftsrechnung besteht nicht.« Das Modell nimmt den Wert des Vermögens als Eingabe.
* **§ 276 Abs 3, LG für Zivilrechtssachen Wien RWZ0000251** (`ECLI:AT:LG00003:2026:RWZ0000251`, 43R677/26s, Gericht zweiter Instanz, kein Höchstgericht): »Ein Entgeltanspruch des gerichtlichen Erwachsenenvertreters nach § 276 Abs 3 ABGB besteht nicht, wenn die Voraussetzungen für die Bewilligung der Verfahrenshilfe vorlagen oder die Kosten der Vertretung vom Gegner ersetzt werden. Wenn der gerichtliche Erwachsenenvertreter es unterlässt, einen entsprechenden Antrag zu stellen, so fällt ihm dies zur Last, sofern die Voraussetzungen für die Gewährung von Verfahrenshilfe vorgelegen wären. Der Entgeltanspruch besteht aber doch, wenn die betroffene Person gemäß § 71 Abs 1 ZPO letztlich zur Kostentragung verpflichtet worden wäre.« (siehe Spannungen).
* **Nicht verwertet:** Die übrigen gelesenen Treffer (**RS0108946**, **RS0106973**, **RS0049179**, **RS0049217**, **RS0049141**, **RS0049230**, **RS0049150**, **RS0049228**) betreffen den Abwesenheitskurator und das Verfahren der Zählung vor 2013 und 2018 (die Normenketten nennen „§ 276 Ie“, „IIa“ und ähnliche Gliederungen der alten Fassung). Welche der weiteren 134 Treffer die Entschädigung betreffen, ist nicht gelesen.

## Spannungen

### § 276 Abs 3: Landesgericht nimmt eine Ausnahme vom Ausschluss des Entgelts an
**Art:** Gerichte

**Wortlaut:** § 276 Abs 3 „Dieser Anspruch besteht für die Kosten einer rechtsfreundlichen Vertretung jedoch nicht, soweit bei der vertretenen Person die Voraussetzungen für die Bewilligung der Verfahrenshilfe gegeben sind oder diese Kosten nach gesetzlichen Vorschriften vom Gegner ersetzt werden.“ (`NOR40193031`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000251: »Der Entgeltanspruch besteht aber doch, wenn die betroffene Person gemäß § 71 Abs 1 ZPO letztlich zur Kostentragung verpflichtet worden wäre.«

**Modell:** `entgelt276` hat zwei Lesarten (`LesartEntgelt`): Nach dem Wortlaut entfällt der Anspruch bei gegebenen Voraussetzungen der Verfahrenshilfe, nach dem Landesgericht nicht, wenn die Person letztlich zur Kostentragung verpflichtet worden wäre. Sie gehen in diesem Fall auseinander (`lesarten_entgelt_weichen_ab`) und sind sonst gleich (`lesarten_entgelt_gleich_ohne_kostentragung`). Das Landesgericht ist kein Höchstgericht; der Rechtssatz ist hier als eine veröffentlichte Auffassung geführt, nicht als gefestigte Rechtsprechung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Anders als bei der mit der Obsorge betrauten Person (§ 229 Abs 1: „soweit dadurch die Befriedigung der Lebensbedürfnisse des Kindes nicht gefährdet wird“, § 230 Abs 3) nennt § 276 keine Begrenzung durch die Lebensbedürfnisse der vertretenen Person; das Modell führt keine, die Mäßigung geschieht nur nach Abs 2 Satz 1 (`ABGB.ObsorgeEntschaedigung`).
* § 276 Abs 1 Satz 3 sagt, der Zuschlag von zwei Prozent des Mehrbetrags sei „zu gewähren“, während § 229 Abs 2 Satz 3 („kann das Gericht überdies … bis zu zwei vom Hundert“) verlangt, dass sich die Person besonders verdient gemacht hat; das Modell gibt den Zuschlag ohne Verdienst (`regelentschaedigung276`), Abs 2 erlaubt Minderung.
* Abs 2 Satz 2 „kann das Gericht … bis zu zehn Prozent“ ist Ermessen; das Modell führt die Erhöhung als Wertung der Voraussetzungen (`erhoehungMoeglich`), nicht als Pflicht.
* Abs 1 Satz 2 „sämtlicher Einkünfte … nach Abzug der davon zu entrichtenden Steuern und Abgaben“: Das Modell zieht die zweckgebundenen Bezüge vor den Steuern ab (`nettoEinkuenfte`); die Reihenfolge ist für den Wortlaut unerheblich, weil zweckgebundene Bezüge ohnehin nicht Einkünfte sind.
* „Jährlich“ und „kürzer als ein volles Jahr“: Das Modell rechnet in ganzen Monaten, abgerundet (wie § 229).

## Befunde

* **§ 276 Abs 1: Fünf Prozent der Einkünfte nach Abzug der Steuern und Abgaben und ohne zweckgebundene Bezüge, dazu zwei Prozent des Mehrbetrags über 15 000 Euro, im vollen Jahr (`nettoEinkuenfte`, `regelentschaedigung276`, `regel_volles_jahr`, `kein_zuschlag_bis_grenze276`), bei kürzerer Tätigkeit entsprechend weniger (`kuerzer_weniger`).**
* **§ 276 Abs 2: Minderung aus besonderen Gründen, Erhöhung bis zehn Prozent der Einkünfte und fünf Prozent des Mehrbetrags bei besonders umfangreichen und erfolgreichen Bemühungen oder besonders kurzer Tätigkeit; kein höherer Satz (`prozentZulaessig`, `einkunftsSatzZulaessig`, `mehrbetragsSatzZulaessig`, `erhoehungMoeglich`, `prozent_grenzen`, `prozent_hoechstens`, `erhoehung_gdw`, `einkunftsteil_hoechstens_zehntel`); Verbindlichkeiten sind vom Vermögen abzuziehen, außer bei besonderem Aufwand (`vermoegenswert`, `verbindlichkeiten_nur_ohne_besonderen_aufwand`).**
* **§ 276 Abs 3: Entgelt bei Nutzung besonderer Kenntnisse für sonst entgeltlich zu vergebende Angelegenheiten, für Rechtsvertretung nicht bei Verfahrenshilfe oder Kostenersatz durch den Gegner; zwei Lesarten (`entgelt276`, `lesarten_entgelt_weichen_ab`).**
* **§ 276 Abs 4: Erstattung des Aufwands abzüglich des von Dritten Getragenen, bei Unzumutbarkeit des Nachweises Pauschalbetrag, wie in § 249 Abs 2 (`erstattung276`, `erstattung276_wie_249`).**

**Annahmen:** (1) Wertungen (besondere Gründe für die Minderung, besonders umfangreiche und erfolgreiche Bemühungen, besonders kurze Tätigkeit, unangemessen niedrig, Verfahrenshilfe-Voraussetzungen, Kostenersatz durch den Gegner, besonderer Aufwand wegen Verbindlichkeiten) sind `Wertung`, nie vorbelegt. (2) Beträge sind ganze Cent, die Dauer in ganzen Monaten bis zwölf, abgerundet. (3) Die Umsatzsteuer ist nicht modelliert. (4) Einkünfte und Vermögen sind Eingaben (RS0153226 für die Bewertung).

## Nicht modelliert

* Die Umsatzsteuer, die „allenfalls zu entrichten“ ist (Abs 1 Satz 1), die Bemessung der Entschädigung durch das Gericht im Verfahren (AußStrG, §§ 136, 137), die Höhe des angemessenen Entgelts nach Abs 3, die Höhe des angemessenen Pauschalbetrags nach Abs 4.
* Die Entschädigung des Erwachsenenschutzvereins (ErwSchVG) und anderer Vertreter außerhalb der gerichtlichen Erwachsenenvertretung; die Haftpflichtversicherung nach § 249 Abs 1 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 276 ABGB, OGH RS0153226 | `prozent_grenzen`, `regel_volles_jahr`, `kuerzer_weniger`, `erhoehung_gdw`, `lesarten_entgelt_weichen_ab`

namespace AustrianLawLean.ABGB.ErwachsenenvertreterEntschaedigung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Abs 1: Einkünfte und Vermögen -/

/-- § 276 Abs 1 Satz 2: Die Einkünfte nach Abzug der davon zu entrichtenden Steuern und Abgaben; Bezüge, die kraft besonderer gesetzlicher Anordnung zur Deckung bestimmter Aufwendungen
    dienen, sind nicht als Einkünfte zu berücksichtigen (Beträge in Cent). -/
def nettoEinkuenfte (bezuege zweckgebundeneBezuege steuernUndAbgaben : Nat) : Nat := bezuege - zweckgebundeneBezuege - steuernUndAbgaben

/-- **Befund (§ 276 Abs 1 Satz 2):** Die Einkünfte nach Abzug übersteigen nie die Bezüge; sind alle Bezüge zweckgebunden, bleiben keine Einkünfte. -/
theorem netto_hoechstens_bezuege (b z s : Nat) : nettoEinkuenfte b z s ≤ b ∧ nettoEinkuenfte b b s = 0 := by
  unfold nettoEinkuenfte; omega

/-- **Befund (§ 276 Abs 1 Satz 2):** Mehr zweckgebundene Bezüge und mehr Steuern vermindern die Einkünfte nicht weniger. -/
theorem abzuege_mindern (b z z' s s' : Nat) (hz : z ≤ z') (hs : s ≤ s') : nettoEinkuenfte b z' s' ≤ nettoEinkuenfte b z s := by
  unfold nettoEinkuenfte; omega

/-- § 276 Abs 2 Satz 4: Der Wert des Vermögens nach Abs 1; Verbindlichkeiten werden abgezogen und sind nur ausnahmsweise außer Acht zu lassen, wenn die Tätigkeit wegen der Verbindlichkeiten
    mit besonderem Aufwand verbunden war. `none`: Das hängt von der offenen Wertung ab. -/
def vermoegenswert (aktiva verbindlichkeiten : Nat) (besondererAufwand : Wertung) : Option Nat :=
  match besondererAufwand with
  | .ja => some aktiva
  | .nein => some (aktiva - verbindlichkeiten)
  | .offen => none

/-- **Befund (§ 276 Abs 2 Satz 4):** Ohne besonderen Aufwand werden die Verbindlichkeiten abgezogen, mit besonderem Aufwand nicht; der abgezogene Wert ist nie höher; bei offener Wertung steht der Wert nicht fest. -/
theorem verbindlichkeiten_nur_ohne_besonderen_aufwand (a v : Nat) :
    vermoegenswert a v ja = some a ∧ vermoegenswert a v nein = some (a - v) ∧ vermoegenswert a v offen = none ∧ a - v ≤ a := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  omega

/-! ## Abs 1 und 2: Höhe der Entschädigung -/

/-- Ist ein vom Gericht bemessener Prozentsatz zulässig? Der Regelsatz immer; ein niedrigerer nur bei Minderung aus besonderen Gründen; ein höherer bis zum Höchstsatz nur bei den Voraussetzungen der
    Erhöhung; ein höherer als der Höchstsatz nie. -/
def prozentZulaessig (regel hoechst p : Nat) (minderungAngemessen erhoehungMoeglich : Wertung) : Wertung :=
  if p = regel then ja
  else if p < regel then minderungAngemessen
  else if p ≤ hoechst then erhoehungMoeglich
  else nein

/-- Der Prozentsatz der Einkünfte (Regelsatz fünf, Höchstsatz zehn). -/
def einkunftsSatzZulaessig (p : Nat) (minderung erhoehung : Wertung) : Wertung := prozentZulaessig 5 10 p minderung erhoehung

/-- Der Prozentsatz des Mehrbetrags (Regelsatz zwei, Höchstsatz fünf). -/
def mehrbetragsSatzZulaessig (p : Nat) (minderung erhoehung : Wertung) : Wertung := prozentZulaessig 2 5 p minderung erhoehung

/-- **Befund (§ 276 Abs 1 und 2, Grenzfälle beidseitig):** Fünf und zwei immer; vier und eins nur mit Minderung; sechs, zehn und drei, fünf nur mit Erhöhung; elf und sechs nie, auch wenn beides
    zutrifft. -/
theorem prozent_grenzen :
    einkunftsSatzZulaessig 5 nein nein = ja ∧ einkunftsSatzZulaessig 4 nein nein = nein ∧ einkunftsSatzZulaessig 4 ja nein = ja ∧
    einkunftsSatzZulaessig 6 ja nein = nein ∧ einkunftsSatzZulaessig 6 nein ja = ja ∧ einkunftsSatzZulaessig 10 nein ja = ja ∧
    einkunftsSatzZulaessig 11 ja ja = nein ∧ einkunftsSatzZulaessig 6 nein offen = offen ∧
    mehrbetragsSatzZulaessig 2 nein nein = ja ∧ mehrbetragsSatzZulaessig 1 ja nein = ja ∧ mehrbetragsSatzZulaessig 1 nein ja = nein ∧
    mehrbetragsSatzZulaessig 3 nein ja = ja ∧ mehrbetragsSatzZulaessig 5 nein ja = ja ∧ mehrbetragsSatzZulaessig 6 ja ja = nein := by
  decide

/-- **Befund (§ 276 Abs 2):** Ein zulässiger Satz ist nie höher als der Höchstsatz. -/
theorem prozent_hoechstens (r o p : Nat) (m e : Wertung) (hr : r ≤ o) (h : prozentZulaessig r o p m e = ja) : p ≤ o := by
  unfold prozentZulaessig at h
  by_cases h1 : p = r
  · omega
  · by_cases h2 : p < r
    · omega
    · by_cases h3 : p ≤ o
      · exact h3
      · simp [h1, h2, h3] at h

/-- § 276 Abs 2 Satz 2 und 3: Die Erhöhung ist möglich bei besonders umfangreichen und erfolgreichen Bemühungen, und auch dann, wenn der Vertreter ausschließlich aufgrund der Art der Angelegenheit
    für eine besonders kurze Zeit tätig war und die Entschädigung nach Abs 1 deshalb unangemessen niedrig ist. -/
def erhoehungMoeglich (umfangreichErfolgreich besondersKurzWegenArt unangemessenNiedrig : Wertung) : Wertung :=
  oder umfangreichErfolgreich (und besondersKurzWegenArt unangemessenNiedrig)

/-- **Befund (§ 276 Abs 2 Satz 2 und 3):** Die Erhöhung steht fest genau dann, wenn die Bemühungen besonders umfangreich und erfolgreich waren oder besonders kurze Tätigkeit und unangemessen niedrige
    Entschädigung feststehen. -/
theorem erhoehung_gdw (u k n : Wertung) : erhoehungMoeglich u k n = ja ↔ (u = ja ∨ (k = ja ∧ n = ja)) := by
  cases u <;> cases k <;> cases n <;> simp [erhoehungMoeglich, Wertung.oder, Wertung.und]

/-- Die Entschädigung in Cent für `monate` Monate Tätigkeit: Prozentsatz der Einkünfte und Prozentsatz des Mehrbetrags über 15 000 Euro (Rechnung wie in § 229). -/
def entschaedigung276 (netto vermoegen satz zuschlagProzent monate : Nat) : Nat :=
  ObsorgeEntschaedigung.betrag netto vermoegen satz zuschlagProzent monate

/-- § 276 Abs 1: Die Regelentschaedigung: fünf Prozent der Einkünfte und zwei Prozent des Mehrbetrags. -/
def regelentschaedigung276 (netto vermoegen monate : Nat) : Nat := entschaedigung276 netto vermoegen 5 2 monate

/-- **Befund (§ 276 Abs 1):** Im vollen Jahr sind es fünf vom Hundert der Einkünfte und zwei vom Hundert des Mehrbetrags über 15 000 Euro (1 500 000 Cent). -/
theorem regel_volles_jahr (n v : Nat) : regelentschaedigung276 n v 12 = n * 5 / 100 + (v - 1500000) * 2 / 100 := by
  unfold regelentschaedigung276 entschaedigung276 ObsorgeEntschaedigung.betrag ObsorgeEntschaedigung.einkunftsTeil ObsorgeEntschaedigung.zuschlag
    ObsorgeEntschaedigung.mehrbetrag ObsorgeEntschaedigung.vermoegensGrenzeCent
  omega

/-- **Befund (§ 276 Abs 1 Satz 3 „übersteigt“):** Bis zu 15 000 Euro gibt es keinen Zuschlag; einen Cent darüber den Zuschlag aus dem Mehrbetrag (hier für ein volles Jahr nach unten abgerundet null). -/
theorem kein_zuschlag_bis_grenze276 (n v m : Nat) (h : v ≤ 1500000) : regelentschaedigung276 n v m = n * 5 * m / 1200 := by
  have h0 : ObsorgeEntschaedigung.mehrbetrag v = 0 := ObsorgeEntschaedigung.kein_zuschlag_bis_grenze v h
  unfold regelentschaedigung276 entschaedigung276 ObsorgeEntschaedigung.betrag ObsorgeEntschaedigung.einkunftsTeil ObsorgeEntschaedigung.zuschlag
  rw [h0]
  simp

/-- **Befund (§ 276 Abs 1 Satz 4):** Bei kürzerer Tätigkeit ist die Entschädigung nicht höher. -/
theorem kuerzer_weniger (n v s z m m' : Nat) (h : m ≤ m') : entschaedigung276 n v s z m ≤ entschaedigung276 n v s z m' := by
  unfold entschaedigung276 ObsorgeEntschaedigung.betrag ObsorgeEntschaedigung.zuschlag
  have h1 := ObsorgeEntschaedigung.weniger_monate_weniger_betrag n s m m' h
  have h2 : ObsorgeEntschaedigung.mehrbetrag v * z * m / 1200 ≤ ObsorgeEntschaedigung.mehrbetrag v * z * m' / 1200 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  omega

/-- **Befund (§ 276 Abs 2):** Der Teil nach den Einkünften ist bei einem zulässigen Satz und höchstens zwölf Monaten nie höher als ein Zehntel der Einkünfte. -/
theorem einkunftsteil_hoechstens_zehntel (e s m : Nat) (w1 w2 : Wertung) (hz : einkunftsSatzZulaessig s w1 w2 = ja) (hm : m ≤ 12) :
    ObsorgeEntschaedigung.einkunftsTeil e s m ≤ e / 10 := by
  have hs : s ≤ 10 := prozent_hoechstens 5 10 s w1 w2 (by omega) hz
  unfold ObsorgeEntschaedigung.einkunftsTeil
  calc e * s * m / 1200 ≤ e * 10 * 12 / 1200 := Nat.div_le_div_right (Nat.mul_le_mul (Nat.mul_le_mul_left _ hs) hm)
    _ = e / 10 := by omega

/-- Beispiele (Rechenbeispiele, keine Rechtsauskunft): Einkünfte 20 000 Euro, Vermögen 25 000 Euro, ein Jahr: 1 000 Euro und 200 Euro; ein halbes Jahr die Hälfte; Vermögen genau an der Grenze keinen
    Zuschlag, einen Cent darüber bei einem Jahr noch keinen ganzen Cent. -/
theorem entschaedigung276_beispiele :
    regelentschaedigung276 2000000 2500000 12 = 120000 ∧ regelentschaedigung276 2000000 2500000 6 = 60000 ∧
    regelentschaedigung276 2000000 1500000 12 = 100000 ∧ regelentschaedigung276 2000000 1500001 12 = 100000 ∧
    entschaedigung276 2000000 2500000 10 5 12 = 250000 ∧ nettoEinkuenfte 3000000 500000 400000 = 2100000 := by
  decide

/-! ## Abs 3: Entgelt für die Nutzung besonderer beruflicher Kenntnisse -/

/-- Die beiden Lesarten des Ausschlusses in § 276 Abs 3 Satz 2. -/
inductive LesartEntgelt where
  /-- Wortlaut: Kein Anspruch für die Kosten der Rechtsvertretung, soweit die Voraussetzungen der Verfahrenshilfe gegeben sind oder der Gegner die Kosten ersetzt. -/
  | wortlaut
  /-- Landesgericht für Zivilrechtssachen Wien (RWZ0000251): Der Anspruch besteht doch, wenn die Person nach § 71 Abs 1 ZPO letztlich zur Kostentragung verpflichtet worden wäre. -/
  | landesgericht
  deriving DecidableEq, Repr

/-- § 276 Abs 3: Anspruch auf angemessenes Entgelt, wenn der Vertreter besondere berufliche Kenntnisse nutzt (`nuetztKenntnisse`) für Angelegenheiten, die sonst einem Dritten entgeltlich übertragen
    werden müssten (`sonstDritter`); für die Kosten einer rechtsfreundlichen Vertretung (`rechtsvertretung`) nicht, soweit die Voraussetzungen der Verfahrenshilfe gegeben sind (`verfahrenshilfe`)
    oder der Gegner ersetzt (`gegnerErsetzt`). `letztlichKostenpflichtig`: die Person wäre nach § 71 Abs 1 ZPO letztlich zur Kostentragung verpflichtet worden. -/
def entgelt276 (l : LesartEntgelt) (nuetztKenntnisse sonstDritter rechtsvertretung : Bool) (verfahrenshilfe gegnerErsetzt letztlichKostenpflichtig : Wertung) : Wertung :=
  let vh := match l with
    | .wortlaut => verfahrenshilfe
    | .landesgericht => und verfahrenshilfe (nicht letztlichKostenpflichtig)
  und (ofBool (nuetztKenntnisse && sonstDritter)) (nicht (und (ofBool rechtsvertretung) (oder vh gegnerErsetzt)))

/-- **Befund (§ 276 Abs 3):** Ohne Nutzung besonderer Kenntnisse oder wenn die Angelegenheit auch sonst nicht einem Dritten übertragen werden müsste, besteht in beiden Lesarten kein Anspruch. -/
theorem entgelt_braucht_kenntnisse (l : LesartEntgelt) (s r : Bool) (v g k : Wertung) :
    entgelt276 l false s r v g k = nein ∧ entgelt276 l true false r v g k = nein := by
  cases l <;> cases s <;> cases r <;> cases v <;> cases g <;> cases k <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 276 Abs 3 Satz 2):** Für andere Angelegenheiten als eine rechtsfreundliche Vertretung greift der Ausschluss nicht, der Anspruch besteht in beiden Lesarten. -/
theorem keine_rechtsvertretung_anspruch (l : LesartEntgelt) (v g k : Wertung) : entgelt276 l true true false v g k = ja := by
  cases l <;> cases v <;> cases g <;> cases k <;> rfl

/-- **Befund (§ 276 Abs 3 Satz 2, Spannung Gerichte):** Bei Rechtsvertretung, gegebenen Voraussetzungen der Verfahrenshilfe, ohne Kostenersatz durch den Gegner und mit letztlicher Kostentragung gehen
    die Lesarten auseinander: Der Wortlaut sagt kein Entgelt, das Landesgericht Entgelt. -/
theorem lesarten_entgelt_weichen_ab :
    entgelt276 .wortlaut true true true ja nein ja = nein ∧ entgelt276 .landesgericht true true true ja nein ja = ja := by
  decide

/-- **Befund (§ 276 Abs 3 Satz 2):** Steht fest, dass die Person nicht letztlich zur Kostentragung verpflichtet wäre, sind die Lesarten gleich. -/
theorem lesarten_entgelt_gleich_ohne_kostentragung (n s r : Bool) (v g : Wertung) :
    entgelt276 .wortlaut n s r v g nein = entgelt276 .landesgericht n s r v g nein := by
  cases v <;> cases g <;> rfl

/-- **Befund (§ 276 Abs 3 Satz 2, Beispiele):** Voraussetzungen der Verfahrenshilfe oder Kostenersatz durch den Gegner schließen das Entgelt für die Rechtsvertretung nach dem Wortlaut aus; ohne beides
    besteht es; offene Wertungen bleiben offen. -/
theorem entgelt_beispiele :
    entgelt276 .wortlaut true true true ja nein nein = nein ∧ entgelt276 .wortlaut true true true nein ja nein = nein ∧
    entgelt276 .wortlaut true true true nein nein nein = ja ∧ entgelt276 .wortlaut true true true offen nein nein = offen ∧
    entgelt276 .landesgericht true true true ja ja ja = nein := by
  decide

/-! ## Abs 4: Aufwandsersatz -/

/-- § 276 Abs 4: Zu erstatten sind die notwendigen Barauslagen, Aufwendungen und Versicherungskosten, soweit sie nicht unmittelbar von Dritten getragen werden; ist der Nachweis nicht zumutbar, ein
    angemessener Pauschalbetrag (dieselbe Rechnung wie § 249 Abs 2). -/
def erstattung276 (nachweisZumutbar : Bool) (aufwand vonDrittenGetragen pauschalbetrag : Nat) : Nat :=
  ErwachsenenvertreterPflichten.erstattung249 nachweisZumutbar aufwand vonDrittenGetragen pauschalbetrag

/-- **Befund (§ 276 Abs 4):** Bei zumutbarem Nachweis ist der Aufwand abzüglich des von Dritten Getragenen zu erstatten, sonst der Pauschalbetrag; beides wie bei § 249 Abs 2. -/
theorem erstattung276_wie_249 (a d p : Nat) :
    erstattung276 true a d p = a - d ∧ erstattung276 false a d p = p ∧
    (∀ z, erstattung276 z a d p = ErwachsenenvertreterPflichten.erstattung249 z a d p) :=
  ⟨rfl, rfl, fun _ => rfl⟩

end AustrianLawLean.ABGB.ErwachsenenvertreterEntschaedigung
