import AustrianLawLean.Grundlagen.Wertung

/-!
# Ehegatten: Vertretung bei Rechtsgeschäften des täglichen Lebens (Schlüsselgewalt) und Schutz der Wohnung (§§ 96, 97 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 96 (`NOR12017785`), § 97 (`NOR12017786`). Die persönlichen Rechtswirkungen der Ehe (§§ 89 bis 95) stehen in `EheLebensgemeinschaft`, die Abgeltung der Mitwirkung im Erwerb (§§ 98 bis 100) in `EhegattenMitwirkung`; die Aufteilung der Ehewohnung bei Scheidung im EheG.

Zitate:
* **§ 96 ABGB:** „Der Ehegatte, der den gemeinsamen Haushalt führt und keine Einkünfte hat, vertritt den anderen bei den Rechtsgeschäften des täglichen Lebens, die er für den gemeinsamen Haushalt schließt und die ein den Lebensverhältnissen der Ehegatten entsprechendes Maß nicht übersteigen. Dies gilt nicht, wenn der andere Ehegatte dem Dritten zu erkennen gegeben hat, daß er von seinem Ehegatten nicht vertreten sein wolle. Kann der Dritte aus den Umständen nicht erkennen, daß der handelnde Ehegatte als Vertreter auftritt, dann haften beide Ehegatten zur ungeteilten Hand.“
* **§ 97 ABGB:** „Ist ein Ehegatte über die Wohnung, die der Befriedigung des dringenden Wohnbedürfnisses des anderen Ehegatten dient, verfügungsberechtigt, so hat dieser einen Anspruch darauf, daß der verfügungsberechtigte Ehegatte alles unterlasse und vorkehre, damit der auf die Wohnung angewiesene Ehegatte diese nicht verliere. Dies gilt nicht, wenn das Handeln oder Unterlassen des verfügungsberechtigten Ehegatten durch die Umstände erzwungen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 96 (11 Treffer, die ersten zehn gelesen), § 97 (113 Treffer, die ersten zehn gelesen). Nicht abgefragt: der elfte Treffer zu § 96 und die übrigen Treffer zu § 97, VwGH und VfGH.
* **§ 96, OGH RS0009520** (`ECLI:AT:OGH0002:1981:RS0009520`): »Es ist nicht erforderlich, daß der den Haushalt führende Ehegatte überhaupt keine Einkünfte hat, sie dürfen bloß nicht nennenswert sein.« Siehe Spannungen.
* **§ 96, OGH RS0025112** (`ECLI:AT:OGH0002:1994:RS0025112`): »Die Schlüsselgewalt steht nur dem Gatten zu, der den gemeinsamen Haushalt führt, der keine Einkünfte bezieht und soweit es sich objektiv um ein Rechtsgeschäft des täglichen Lebens für den gemeinsamen Haushalt handelt und darüber hinaus dem Dritten ein Handeln in diesem Rahmen erkennbar ist.« **RS0009517**: »Die Schlüsselgewalt deckt nur jene Geschäfte, deren Besorgung eine ordentliche und standesgemäße Führung des Haushalts gewöhnlich mit sich bringt.« **RS0009515**: Satz 1 bis 3 gälten nur für den Fall des gemeinsamen Haushalts.
* **§ 96, OGH RS0009514** (`ECLI:AT:OGH0002:1981:RS0009514`): »Kann der Dritte aus den Umständen erkennen, daß der handelnde Ehegatte als Vertreter auftritt, haftet nur der andere Ehegatte.« **RS0009518**: Handeln beide Ehegatten gemeinsam gegenüber dem Dritten, greife § 96 nicht Platz, vielmehr würden beide Vertragspartner und hafteten solidarisch. **RS0009510**: Die allgemeinen Regeln der Stellvertretung bleiben daneben anwendbar; Vertretungsmacht könne auch ausdrücklich oder konkludent erteilt werden.
* **§ 96, OGH RS0082314, RS0082315, RS0019353:** Anmeldung eines Kindes zu einem einjährigen Internatsbesuch in 300 Kilometer Entfernung sei kein Rechtsgeschäft des täglichen Lebens; Einrichtungsgegenstände, Kleidung und Spielzeug für Kinder, die nur einen Bruchteil des Monatseinkommens ausmachen, seien von der Schlüsselgewalt umfasst, nicht aber Anschaffungen über einem Monatsgehalt; die vermutete Vertretungsmacht umfasse nicht die Übernahme von Verpflichtungen zur Benützung von Liegenschaften durch Dritte. Nicht modelliert.
* **§ 97, OGH RS0015115** (`ECLI:AT:OGH0002:1994:RS0015115`): »Das Gesetz verlangt demnach (arg: "erzwungen") zwar eine gewisse Zwangslage des verfügungsberechtigten Ehegatten, die ihn zur Aufgabe der Wohnung nötigt; eine echte "Zwangslage" im Sinne fehlender Alternativen ist aber nicht gefordert.« Auch wirtschaftliche Gründe könnten ihn zur Wohnungsaufgabe nötigen; ob ihm die Erhaltung der Wohnung dennoch zumutbar gewesen wäre, sei aufgrund einer Interessenabwägung zu beurteilen.
* **§ 97, OGH RS0113119** (`ECLI:AT:OGH0002:2000:RS0113119`): Der Benützungsanspruch setze »eine Verfügungsberechtigung des anderen Ehegatten an der Wohnung voraus«; sie könne auf Eigentum, Wohnungseigentum, persönlicher Dienstbarkeit, Baurecht, Bestandrecht, Leihe, Genossenschaftsrecht, Dienstrecht oder Bittleihe beruhen. **RS0009660**: § 97 schaffe in erster Linie einen Unterlassungs- und allenfalls Leistungsanspruch gegen den anderen Ehegatten; ausnahmsweise könne doloses Zusammenwirken mit einem Dritten zu dessen Schadenersatzpflicht führen. **RS0015114**, **RS0009553**: Schlechtgläubigkeit des Dritten.
* **§ 97, weitere gelesene Rechtssätze:** RS0006055 (einstweilige Verfügung), RS0009664 (Benützungsvereinbarung), RS0119434 (Anrechnung der Wohnkosten auf den Unterhalt), RS0009551 (Leistungen für die Ehewohnung), RS0009566 (Fortleben im Aufteilungsanspruch): nicht modelliert.

## Spannungen

### Der haushaltsführende Ehegatte darf nach der Rechtsprechung nicht nennenswerte Einkünfte haben
**Art:** Höchstgericht

**Wortlaut:** § 96 „Der Ehegatte, der den gemeinsamen Haushalt führt und keine Einkünfte hat, vertritt den anderen bei den Rechtsgeschäften des täglichen Lebens“ (`NOR12017785`): Der Wortlaut verlangt, dass der handelnde Ehegatte keine Einkünfte hat.

**Rechtsprechung:** OGH RS0009520 (`ECLI:AT:OGH0002:1981:RS0009520`): »Es ist nicht erforderlich, daß der den Haushalt führende Ehegatte überhaupt keine Einkünfte hat, sie dürfen bloß nicht nennenswert sein.«

**Modell:** `LesartEinkuenfte` führt beide: Nach dem Wortlaut darf der Ehegatte keinerlei Einkünfte haben, nach der Rechtsprechung genügt, dass sie nicht nennenswert sind. Sie weichen nur ab, wenn Einkünfte bestehen und nicht feststeht, dass sie nennenswert sind (`lesarten_einkuenfte_weichen_nur_ab`, `einkuenfte_beispiele`).

**Wortlautfragen und Nachbarfragen, die das Modell offenlässt:**
* § 96 sagt „ein den Lebensverhältnissen der Ehegatten entsprechendes Maß“; was das Maß ist, sagt der Wortlaut nicht; RS0082315 nennt Bruchteil und Monatsgehalt als Anhaltspunkte, RS0009517 die ordentliche und standesgemäße Führung des Haushalts. Das Modell führt das Überschreiten des Maßes als Wertung (`Geschaeft96`).
* § 96 Satz 3 knüpft die Haftung beider Ehegatten an die fehlende Erkennbarkeit der Vertretung; RS0025112 nennt die Erkennbarkeit des Handelns im Rahmen der Schlüsselgewalt schon als Voraussetzung der Schlüsselgewalt, RS0009514 lässt bei erkennbarer Vertretung nur den Vertretenen haften. Das Modell folgt dem Wortlaut des Satzes 3 (`Geschaeft96.beideHaften`) und bildet die Erkennbarkeit nur dort ab.
* § 97 sagt „erzwungen“; RS0015115 versteht darunter eine gewisse Zwangslage, auch aus wirtschaftlichen Gründen, ohne dass Alternativlosigkeit verlangt wird, und prüft die Zumutbarkeit der Erhaltung der Wohnung durch Interessenabwägung. Das Modell führt die Zwangslage als Tatsache und die Zumutbarkeit als Wertung (`erzwungen97`).

## Befunde

* **§ 96: Der Ehegatte, der den gemeinsamen Haushalt führt und keine Einkünfte hat, vertritt den anderen bei Rechtsgeschäften des täglichen Lebens für den Haushalt im üblichen Maß, außer der andere hat dem Dritten zu erkennen gegeben, dass er nicht vertreten sein wolle (`vertretung96_gdw`, `vertretung96_verweigert_nein`, `vertretung96_mass_ueberschritten_nein`); die Lesarten zu den Einkünften weichen nur ab, wenn Einkünfte bestehen (`lesarten_einkuenfte_weichen_nur_ab`).**
* **§ 96 Satz 3: Beide haften zur ungeteilten Hand, wenn die Vertretung besteht und der Dritte nicht erkennen kann, dass der Handelnde als Vertreter auftritt (`beideHaften_gdw`, `beideHaften_erkennbar_nein`).**
* **§ 97: Der auf die Wohnung angewiesene Ehegatte hat den Anspruch, wenn der andere verfügungsberechtigt ist, das Wohnbedürfnis dringend ist und das Handeln nicht erzwungen wird (`wohnungsschutz97_gdw`, `wohnungsschutz97_erzwungen_nein`, `wohnungsschutz97_nicht_verfuegungsberechtigt_nein`); erzwungen ist es nach der Rechtsprechung bei einer gewissen Zwangslage und unzumutbarer Erhaltung (`erzwungen97_gdw`).**

**Annahmen:** (1) Haushaltsführung, Einkünfte, Rechtsgeschäft des täglichen Lebens, Erkennbarkeit, Verfügungsberechtigung und Zwangslage sind Tatsachen der Eingabe ohne Voreinstellung. (2) „Nennenswert“, „übersteigt das Maß“, „dringendes Wohnbedürfnis“ und „zumutbar“ sind Wertungen (`ja`, `nein`, `offen`); ein feststehendes Ergebnis bleibt feststehend. (3) Einkünfte sind ganze Cent; „keine Einkünfte“ heißt Null. (4) Haftung heißt hier nur ‚haften beide, wenn die Voraussetzungen vorliegen‘; Rückgriff und Verteilung im Innenverhältnis sind nicht modelliert.

## Nicht modelliert

* § 96: Maß der Rechtsgeschäfte im Einzelfall (RS0082314, RS0082315, RS0009517), Verhältnis zu den allgemeinen Vertretungsregeln (RS0009510, § 1029), gemeinsames Handeln beider (RS0009518), Liegenschaftsverpflichtungen (RS0019353), Außenverhältnis nach Auflösung des gemeinsamen Haushalts (RS0009515).
* § 97: Inhalt des Anspruchs im Einzelnen, Rechtsgrund der Verfügungsberechtigung (RS0113119), Dritte (RS0009660, RS0015114, RS0009553), einstweilige Verfügung (RS0006055) und Aufteilung (RS0009566).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96, 97 ABGB, OGH RS0009520, RS0025112, RS0015115, RS0113119 | `vertretung96_gdw`, `lesarten_einkuenfte_weichen_nur_ab`, `beideHaften_gdw`, `wohnungsschutz97_gdw`

namespace AustrianLawLean.ABGB.EhegattenVertretung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vertretung bei Rechtsgeschäften des täglichen Lebens (§ 96 ABGB) -/

/-- Wie „keine Einkünfte“ in § 96 gelesen wird (siehe Spannungen). -/
inductive LesartEinkuenfte where
  /-- Wortlaut: Der handelnde Ehegatte hat keine Einkünfte. -/
  | wortlaut
  /-- Rechtsprechung (RS0009520): Die Einkünfte sind nicht nennenswert. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Das Rechtsgeschäft eines Ehegatten für den gemeinsamen Haushalt (§ 96). Keine Voreinstellungen. -/
structure Geschaeft96 where
  /-- Der Handelnde führt den gemeinsamen Haushalt. -/
  fuehrtHaushalt : Bool
  /-- Die Einkünfte des Handelnden in Cent. -/
  einkuenfteCent : Nat
  /-- Die Einkünfte sind nennenswert (Wertung). -/
  einkuenfteNennenswert : Wertung
  /-- Es ist ein Rechtsgeschäft des täglichen Lebens für den gemeinsamen Haushalt. -/
  taeglichesLebenFuerHaushalt : Bool
  /-- Das Geschäft übersteigt das den Lebensverhältnissen der Ehegatten entsprechende Maß (Wertung). -/
  uebersteigtMass : Wertung
  /-- Der andere Ehegatte hat dem Dritten zu erkennen gegeben, dass er nicht vertreten sein wolle. -/
  vertretungVerweigert : Bool
  /-- Der Dritte kann aus den Umständen erkennen, dass der Handelnde als Vertreter auftritt. -/
  vertreterErkennbar : Bool
  deriving DecidableEq, Repr

/-- § 96 Satz 1: „keine Einkünfte“: nach dem Wortlaut keinerlei, nach der Rechtsprechung (RS0009520) keine nennenswerten. -/
def Geschaeft96.keineEinkuenfte (l : LesartEinkuenfte) (g : Geschaeft96) : Wertung :=
  match l with
  | .wortlaut => ofBool (decide (g.einkuenfteCent = 0))
  | .rechtsprechung => if g.einkuenfteCent = 0 then ja else nicht g.einkuenfteNennenswert

/-- § 96 Satz 1 und 2: Der haushaltsführende Ehegatte ohne Einkünfte vertritt den anderen bei Rechtsgeschäften des täglichen Lebens für den Haushalt im üblichen Maß,
    nicht aber, wenn der andere dem Dritten zu erkennen gegeben hat, dass er nicht vertreten sein wolle. -/
def Geschaeft96.vertretung (l : LesartEinkuenfte) (g : Geschaeft96) : Wertung :=
  und (ofBool (g.fuehrtHaushalt && g.taeglichesLebenFuerHaushalt && !g.vertretungVerweigert))
    (und (g.keineEinkuenfte l) (nicht g.uebersteigtMass))

/-- § 96 Satz 3: Kann der Dritte aus den Umständen nicht erkennen, dass der handelnde Ehegatte als Vertreter auftritt, haften beide Ehegatten zur ungeteilten Hand. -/
def Geschaeft96.beideHaften (l : LesartEinkuenfte) (g : Geschaeft96) : Wertung :=
  und (g.vertretung l) (ofBool (!g.vertreterErkennbar))

/-- **Befund (§ 96):** Die Vertretung besteht genau dann, wenn der Handelnde den Haushalt führt, ohne Einkünfte (in der Lesart) handelt, das Geschäft im üblichen Maß
    ein Geschäft des täglichen Lebens für den Haushalt ist und der andere nicht verweigert hat. -/
theorem vertretung96_gdw (l : LesartEinkuenfte) (g : Geschaeft96) :
    g.vertretung l = ja ↔ g.fuehrtHaushalt = true ∧ g.taeglichesLebenFuerHaushalt = true ∧ g.vertretungVerweigert = false ∧
      g.keineEinkuenfte l = ja ∧ g.uebersteigtMass = nein := by
  unfold Geschaeft96.vertretung
  generalize g.keineEinkuenfte l = k
  obtain ⟨a, _, _, c, e, f, _⟩ := g
  cases a <;> cases c <;> cases e <;> cases f <;> cases k <;> simp [und, nicht, ofBool]

/-- **Befund (§ 96 Satz 2):** Hat der andere Ehegatte dem Dritten zu erkennen gegeben, dass er nicht vertreten sein wolle, besteht keine Vertretung, auch wenn alles
    andere offen ist. -/
theorem vertretung96_verweigert_nein (l : LesartEinkuenfte) (a : Bool) (b : Nat) (n : Wertung) (t : Bool) (m : Wertung) (e : Bool) :
    (Geschaeft96.mk a b n t m true e).vertretung l = nein := by
  cases l <;> cases a <;> cases t <;> rfl

/-- **Befund (§ 96 Satz 1):** Übersteigt das Geschäft das entsprechende Maß, besteht keine Vertretung. -/
theorem vertretung96_mass_ueberschritten_nein (l : LesartEinkuenfte) (a : Bool) (b : Nat) (n : Wertung) (t v e : Bool) :
    (Geschaeft96.mk a b n t ja v e).vertretung l = nein := by
  unfold Geschaeft96.vertretung
  generalize (Geschaeft96.mk a b n t ja v e).keineEinkuenfte l = k
  cases a <;> cases t <;> cases v <;> cases k <;> rfl

/-- **Befund (Lesarten zu § 96):** Die Lesarten weichen nur ab, wenn der Handelnde Einkünfte hat und nicht feststeht, dass sie nennenswert sind. -/
theorem lesarten_einkuenfte_weichen_nur_ab (g : Geschaeft96)
    (h : g.keineEinkuenfte .wortlaut ≠ g.keineEinkuenfte .rechtsprechung) :
    g.einkuenfteCent ≠ 0 ∧ g.einkuenfteNennenswert ≠ ja := by
  obtain ⟨_, b, c, _, _, _, _⟩ := g
  by_cases hb : b = 0 <;> cases c <;> simp_all [Geschaeft96.keineEinkuenfte, nicht, ofBool]

/-- **Befund (§ 96 Satz 3):** Beide Ehegatten haften genau dann, wenn die Vertretung besteht und der Dritte die Vertretung nicht erkennen kann. -/
theorem beideHaften_gdw (l : LesartEinkuenfte) (g : Geschaeft96) :
    g.beideHaften l = ja ↔ g.vertretung l = ja ∧ g.vertreterErkennbar = false := by
  unfold Geschaeft96.beideHaften
  cases h : g.vertretung l <;> cases hv : g.vertreterErkennbar <;> simp [und, ofBool]

/-- **Befund (§ 96 Satz 3):** Kann der Dritte die Vertretung erkennen, haften nicht beide nach Satz 3. -/
theorem beideHaften_erkennbar_nein (l : LesartEinkuenfte) (g : Geschaeft96) (h : g.vertreterErkennbar = true) :
    g.beideHaften l = nein := by
  unfold Geschaeft96.beideHaften
  cases hv : g.vertretung l <;> simp [und, ofBool, h]

/-- Ein Beispielgeschäft: haushaltsführender Ehegatte ohne Einkünfte, übliches Maß, Vertreter nicht erkennbar. -/
def beispielGeschaeft : Geschaeft96 :=
  { fuehrtHaushalt := true, einkuenfteCent := 0, einkuenfteNennenswert := nein, taeglichesLebenFuerHaushalt := true,
    uebersteigtMass := nein, vertretungVerweigert := false, vertreterErkennbar := false }

/-- Beispiele (alle Ausgänge): Vertretung, Haftung beider, Verweigerung, geringe Einkünfte in beiden Lesarten, Maß überschritten. -/
theorem einkuenfte_beispiele :
    beispielGeschaeft.vertretung .wortlaut = ja ∧ beispielGeschaeft.beideHaften .wortlaut = ja ∧
    { beispielGeschaeft with vertreterErkennbar := true }.beideHaften .wortlaut = nein ∧
    { beispielGeschaeft with vertretungVerweigert := true }.vertretung .wortlaut = nein ∧
    { beispielGeschaeft with einkuenfteCent := 5000 }.vertretung .wortlaut = nein ∧
    { beispielGeschaeft with einkuenfteCent := 5000 }.vertretung .rechtsprechung = ja ∧
    { beispielGeschaeft with einkuenfteCent := 5000, einkuenfteNennenswert := ja }.vertretung .rechtsprechung = nein ∧
    { beispielGeschaeft with einkuenfteCent := 5000, einkuenfteNennenswert := offen }.vertretung .rechtsprechung = offen ∧
    { beispielGeschaeft with uebersteigtMass := ja }.vertretung .rechtsprechung = nein := by
  decide

/-! ## Schutz der Ehewohnung (§ 97 ABGB) -/

/-- § 97 Satz 2 und RS0015115: „Erzwungen“ ist das Handeln oder Unterlassen bei einer gewissen Zwangslage (auch aus wirtschaftlichen Gründen), wenn dem
    verfügungsberechtigten Ehegatten die Erhaltung der Wohnung nicht zumutbar war (Interessenabwägung). -/
def erzwungen97 (gewisseZwangslage : Bool) (erhaltungZumutbar : Wertung) : Wertung :=
  und (ofBool gewisseZwangslage) (nicht erhaltungZumutbar)

/-- § 97: Ist ein Ehegatte über die Wohnung, die der Befriedigung des dringenden Wohnbedürfnisses des anderen dient, verfügungsberechtigt, hat dieser den Anspruch, dass
    der verfügungsberechtigte alles unterlasse und vorkehre, damit er die Wohnung nicht verliere; das gilt nicht, wenn das Handeln oder Unterlassen erzwungen wird. -/
def wohnungsschutz97 (verfuegungsberechtigt : Bool) (dringendesWohnbeduerfnis erzwungen : Wertung) : Wertung :=
  und (ofBool verfuegungsberechtigt) (und dringendesWohnbeduerfnis (nicht erzwungen))

/-- **Befund (RS0015115):** Erzwungen genau dann, wenn eine gewisse Zwangslage besteht und die Erhaltung der Wohnung nicht zumutbar war. -/
theorem erzwungen97_gdw (z : Bool) (w : Wertung) : erzwungen97 z w = ja ↔ z = true ∧ w = nein := by
  cases z <;> cases w <;> decide

/-- **Befund (§ 97):** Der Anspruch besteht genau dann, wenn der andere Ehegatte verfügungsberechtigt ist, das Wohnbedürfnis dringend ist und das Handeln nicht erzwungen wird. -/
theorem wohnungsschutz97_gdw (v : Bool) (d e : Wertung) :
    wohnungsschutz97 v d e = ja ↔ v = true ∧ d = ja ∧ e = nein := by
  cases v <;> cases d <;> cases e <;> decide

/-- **Befund (§ 97 Satz 2):** Wird das Handeln erzwungen, besteht der Anspruch nicht, auch wenn das Wohnbedürfnis offen ist. -/
theorem wohnungsschutz97_erzwungen_nein (v : Bool) (d : Wertung) : wohnungsschutz97 v d ja = nein := by
  cases v <;> cases d <;> rfl

/-- **Befund (RS0113119):** Ohne Verfügungsberechtigung des anderen Ehegatten besteht der Anspruch nicht. -/
theorem wohnungsschutz97_nicht_verfuegungsberechtigt_nein (d e : Wertung) : wohnungsschutz97 false d e = nein := by
  cases d <;> cases e <;> rfl

/-- Beispiele (alle Ausgänge). -/
theorem wohnungsschutz97_beispiele :
    wohnungsschutz97 true ja nein = ja ∧ wohnungsschutz97 true ja ja = nein ∧ wohnungsschutz97 true offen nein = offen ∧
    wohnungsschutz97 false ja nein = nein ∧ erzwungen97 true nein = ja ∧ erzwungen97 false nein = nein := by
  decide

end AustrianLawLean.ABGB.EhegattenVertretung
