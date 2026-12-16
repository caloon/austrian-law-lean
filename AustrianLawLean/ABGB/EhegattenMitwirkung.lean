import AustrianLawLean.Grundlagen.Wertung

/-!
# Ehegatten: Abgeltung der Mitwirkung im Erwerb des anderen (§§ 98 bis 100 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 98 (`NOR12017787`), § 99 (`NOR12017788`), § 100 (`NOR12017789`). Die Vertretung bei Rechtsgeschäften des täglichen Lebens und der Schutz der Wohnung (§§ 96, 97) stehen in `EhegattenVertretung`.

Zitate:
* **§ 98 ABGB:** „Wirkt ein Ehegatte im Erwerb des anderen mit, so hat er Anspruch auf angemessene Abgeltung seiner Mitwirkung. Die Höhe des Anspruchs richtet sich nach der Art und Dauer der Leistungen; die gesamten Lebensverhältnisse der Ehegatten, besonders auch die gewährten Unterhaltsleistungen, sind angemessen zu berücksichtigen.“
* **§ 99 ABGB:** „Ansprüche auf Abgeltung der Mitwirkung eines Ehegatten im Erwerb des anderen (§ 98) sind vererblich, unter Lebenden oder von Todes wegen übertragbar und verpfändbar, soweit sie durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden sind.“
* **§ 100 ABGB:** „Der § 98 berührt nicht vertragliche Ansprüche eines Ehegatten an den anderen aus einem Mit- oder Zusammenwirken im Erwerb. Solche Ansprüche schließen einen Anspruch nach § 98 aus; bei einem Dienstverhältnis bleibt dem Ehegatten jedoch der Anspruch nach § 98 gewahrt, soweit er seine Ansprüche aus dem Dienstverhältnis übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 98 (31 Treffer, die ersten zehn gelesen), § 99 (4 Treffer, alle gelesen), § 100 (7 Treffer, alle gelesen). Nicht abgefragt: die übrigen 21 Treffer zu § 98, VwGH und VfGH.
* **§ 98, OGH RS0009590** (`ECLI:AT:OGH0002:1983:RS0009590`): Die Mitwirkung begründe »nicht einen Vergütungsanspruch wie bei einem Arbeitsverhältnis, sondern einen Gewinnbeteiligungsanspruch ähnlich dem Anspruch aus einem Gesellschaftsverhältnis«; dem Mitwirkenden stehe »nur ein angemessener Anteil an einem gemeinsam erzielten Gewinn« zu. Siehe Spannungen.
* **§ 98, OGH RS0009585** (`ECLI:AT:OGH0002:1983:RS0009585`): »Haben die Bemühungen beider Ehegatten zu keinem Gewinn geführt, kommt auch ein Anspruch auf Abgeltung der Mitwirkung nicht in Betracht.« **RS0120262** (`ECLI:AT:OGH0002:2005:RS0120262`): Der Abgeltungsanspruch sei, anders als der Entgeltanspruch, vom wirtschaftlichen Erfolg abhängig, etwa der Ertragslage des Familienbetriebes.
* **§ 98, OGH RS0009595** (`ECLI:AT:OGH0002:1983:RS0009595`): Die Höhe richte sich nach der Art und Dauer der Leistungen unter angemessener Berücksichtigung der gesamten Lebensverhältnisse, besonders gewährter Unterhaltsleistungen; betont werde der familienrechtliche Charakter. **RS0009624**: Bei der Abgeltung sei der Kapitaleinsatz zu berücksichtigen; in einem arbeitsintensiven Betrieb dürfe der Arbeitseinsatz höher bewertet werden, ohne den Gewinn gleichteilig aufzuteilen. **RS0120148**: Auch die Zurverfügungstellung von Kapital oder anderen Sachgütern könne zu einem Abgeltungsanspruch führen.
* **§ 98, OGH RS0009631, RS0131859, RS0009597:** Ein Arbeitsverhältnis zwischen Ehegatten müsse deutlich zum Ausdruck kommen, im Zweifel gälten Familiendienste der Erfüllung familiärer Beistandspflichten (RS0009631); die Mitwirkung im Erwerb des anderen sei, soweit nicht anders abgegolten, bei der Festlegung des Aufteilungsschlüssels nach § 83 EheG zu berücksichtigen (RS0131859); die Ansprüche nach § 98 und nach den §§ 81 ff EheG ließen sich nicht zu einem Wertausgleichsanspruch verquicken (RS0009597). Nicht modelliert.
* **§ 99, OGH RS0003841** (`ECLI:AT:OGH0002:1988:RS0003841`): Wurde der Anspruch weder durch Vertrag oder Vergleich anerkannt noch gerichtlich geltend gemacht, sei er nach § 291 EO nicht pfändbar und gehöre nicht zur Konkursmasse. **RS0003844**: Zweck sei, dass nicht in die wirtschaftlichen Verhältnisse der Ehegatten eingegriffen werden kann, wenn der allenfalls Berechtigte die Geltendmachung nicht wünscht. **RS0003847**, **RS0009608**: Verhältnis zu § 10 Abs 2 LPfG und zum Schuldbekenntnis im Notariatsakt als vertragliche Anerkennung. Nicht modelliert.
* **§ 100, OGH RS0009621** (`ECLI:AT:OGH0002:1983:RS0009621`): »Haben die Ehegatten die Mitwirkung des einen von ihnen im Erwerb des anderen vertraglich geregelt, ist für die Ansprüche des Mitwirkenden ausschließlich der Vertrag maßgebend.« **RS0009602**: Die Verträge seien vor allem Dienst- und Gesellschaftsverhältnisse, ausdrücklich oder stillschweigend. **RS0009610**: »Allein schon das Bestehen eines vertraglichen Anspruchs läßt in dessen Umfang den Abgeltungsanspruch nach § 98 ABGB nicht zu.« **RS0009606**: Bei Beteiligung an einer im Handelsregister eingetragenen Gesellschaft beurteilten sich die Ansprüche nach Gesellschaftsrecht, was einen Anspruch nach § 98 ausschließe.
* **§ 100, weitere gelesene Rechtssätze:** RS0009611 (Arbeitsverträge zwischen Ehegatten zulässig, im Zweifel familienhafte Mitarbeit), RS0009605 (verjährter Entlohnungsanspruch wird zum Anspruch nach § 98), RS0009598 (Mitarbeit spricht nicht eindeutig für Mitgesellschafter): nicht modelliert.

## Spannungen

### Der Abgeltungsanspruch setzt nach der Rechtsprechung einen Gewinn voraus
**Art:** Höchstgericht

**Wortlaut:** § 98 „Wirkt ein Ehegatte im Erwerb des anderen mit, so hat er Anspruch auf angemessene Abgeltung seiner Mitwirkung.“ (`NOR12017787`): Der Wortlaut knüpft den Anspruch nur an die Mitwirkung im Erwerb des anderen, nicht an einen Erfolg.

**Rechtsprechung:** OGH RS0009585 (`ECLI:AT:OGH0002:1983:RS0009585`): »Haben die Bemühungen beider Ehegatten zu keinem Gewinn geführt, kommt auch ein Anspruch auf Abgeltung der Mitwirkung nicht in Betracht.« RS0009590: Gewinnbeteiligungsanspruch, kein Vergütungsanspruch.

**Modell:** `Lesart98` führt beide: Nach dem Wortlaut besteht der Anspruch dem Grunde nach bei jeder Mitwirkung, nach der Rechtsprechung nur, wenn ein Gewinn erzielt wurde. Sie weichen nur ab, wenn mitgewirkt wurde und nicht feststeht, dass ein Gewinn erzielt wurde (`lesarten98_weichen_nur_ab`, `anspruch98_beispiele`).

**Wortlautfragen und Nachbarfragen, die das Modell offenlässt:**
* § 98 sagt „angemessene Abgeltung“ und „sind angemessen zu berücksichtigen“; was angemessen ist, sagt der Wortlaut nicht, das Modell rechnet die Höhe nicht aus. Es führt die Höhe des Anspruchs als gegebene Zahl und rechnet nur die Wirkung des § 100 darauf (`abgeltung100`).
* § 99 sagt „soweit“; das Modell liest das als Teil des Anspruchs in Cent, der anerkannt oder gerichtlich geltend gemacht worden ist (`verwertbar99`). Ob ein Teilanspruch gerichtlich geltend gemacht wurde, wenn nur ein Teilbetrag eingeklagt ist, sagt der Wortlaut nicht.
* § 100 sagt, bei einem Dienstverhältnis bleibe der Anspruch nach § 98 gewahrt, „soweit er seine Ansprüche aus dem Dienstverhältnis übersteigt“; „er“ bezieht sich sprachlich auf den Anspruch nach § 98 (oder auf den Ehegatten). Das Modell liest es als den Anspruch nach § 98: Es bleibt der Unterschied zwischen dem Anspruch nach § 98 und dem Anspruch aus dem Dienstverhältnis (`abgeltung100_dienstverhaeltnis`).

## Befunde

* **§ 98: Der Anspruch auf Abgeltung besteht dem Grunde nach bei Mitwirkung im Erwerb des anderen; nach der Rechtsprechung nur bei Gewinn (`anspruch98_wortlaut_gdw`, `anspruch98_ohne_mitwirkung_nein`, `anspruch98_ohne_gewinn_nein`); die Lesarten weichen nur ab, wenn nicht feststeht, dass ein Gewinn erzielt wurde (`lesarten98_weichen_nur_ab`).**
* **§ 99: Vererblich, übertragbar und verpfändbar ist der Teil des Anspruchs, der anerkannt oder gerichtlich geltend gemacht wurde, höchstens also der Anspruch selbst (`verwertbar99_hoechstens_anspruch`, `verwertbar99_ohne_geltendmachung_null`, `verwertbar99_vollstaendig`).**
* **§ 100: Ein vertraglicher Anspruch aus dem Mit- oder Zusammenwirken schließt den Anspruch nach § 98 aus; bei einem Dienstverhältnis bleibt nur der Teil, der die Ansprüche aus dem Dienstverhältnis übersteigt (`abgeltung100_ohne_vertrag`, `abgeltung100_vertrag_schliesst_aus`, `abgeltung100_dienstverhaeltnis`, `abgeltung100_hoechstens`, `abgeltung100_dienst_deckt`).**

**Annahmen:** (1) Mitwirkung, Vertrag, Dienstverhältnis und gerichtliche Geltendmachung sind Tatsachen der Eingabe ohne Voreinstellung; ob ein Gewinn erzielt wurde, ist eine Wertung (`ja`, `nein`, `offen`). (2) Beträge sind ganze Cent; die Höhe des Anspruchs nach § 98 ist gegeben. (3) ‚vererblich, übertragbar und verpfändbar‘ ist in einer Größe zusammengefasst, weil § 99 sie in einem Satz gleich behandelt. (4) Ein Dienstverhältnis ist eine Art des vertraglichen Anspruchs (`Grundlage100`); die Ansprüche aus anderen Verträgen (etwa Gesellschaft) schließen den Anspruch nach § 98 ganz aus. (5) Der Unterschiedsbetrag nach § 100 wird in den natürlichen Zahlen gerechnet, deckt der Dienstanspruch den Abgeltungsanspruch, bleibt null.

## Nicht modelliert

* § 98: Höhe der angemessenen Abgeltung im Einzelfall, Art und Dauer der Leistungen, Berücksichtigung der Lebensverhältnisse und der Unterhaltsleistungen (RS0009595, RS0009624, RS0120148), Abgrenzung zum Arbeitsverhältnis (RS0009631), Verhältnis zum Aufteilungsverfahren nach dem EheG (RS0131859, RS0009597).
* § 99: Pfändbarkeit nach § 291 EO und Konkursmasse (RS0003841, RS0003844, RS0003847), Schuldbekenntnis im Notariatsakt als Anerkennung (RS0009608).
* § 100: Auslegung, ob ein Vertrag, Arbeitsverhältnis oder Gesellschaftsverhältnis vorliegt (RS0009602, RS0009611, RS0009598, RS0009606), verjährter Entlohnungsanspruch (RS0009605).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98–100 ABGB, OGH RS0009590, RS0009585, RS0120262, RS0009621 | `anspruch98_ohne_gewinn_nein`, `lesarten98_weichen_nur_ab`, `verwertbar99_hoechstens_anspruch`, `abgeltung100_dienstverhaeltnis`

namespace AustrianLawLean.ABGB.EhegattenMitwirkung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anspruch auf Abgeltung der Mitwirkung (§ 98 ABGB) -/

/-- Wie der Anspruch nach § 98 dem Grunde nach gelesen wird (siehe Spannungen). -/
inductive Lesart98 where
  /-- Wortlaut: Der Anspruch besteht bei jeder Mitwirkung im Erwerb des anderen. -/
  | wortlaut
  /-- Rechtsprechung (RS0009585, RS0009590): Der Anspruch besteht nur bei einem erzielten Gewinn. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 98 Satz 1: Wirkt ein Ehegatte im Erwerb des anderen mit, hat er Anspruch auf angemessene Abgeltung; nach der Rechtsprechung nur, wenn ein Gewinn erzielt wurde. -/
def anspruch98 (l : Lesart98) (mitwirkung : Bool) (gewinn : Wertung) : Wertung :=
  match l with
  | .wortlaut => ofBool mitwirkung
  | .rechtsprechung => und (ofBool mitwirkung) gewinn

/-- **Befund (§ 98 Satz 1, Wortlaut):** Der Anspruch besteht genau dann, wenn der Ehegatte im Erwerb des anderen mitwirkt, unabhängig vom Gewinn. -/
theorem anspruch98_wortlaut_gdw (m : Bool) (g : Wertung) : anspruch98 .wortlaut m g = ja ↔ m = true := by
  cases m <;> cases g <;> decide

/-- **Befund (§ 98 Satz 1):** Wirkt der Ehegatte nicht mit, besteht in beiden Lesarten kein Anspruch, auch nicht bei Gewinn. -/
theorem anspruch98_ohne_mitwirkung_nein (l : Lesart98) (g : Wertung) : anspruch98 l false g = nein := by
  cases l <;> cases g <;> rfl

/-- **Befund (RS0009585):** Steht fest, dass kein Gewinn erzielt wurde, besteht nach der Rechtsprechung kein Anspruch. -/
theorem anspruch98_ohne_gewinn_nein (m : Bool) : anspruch98 .rechtsprechung m nein = nein := by
  cases m <;> rfl

/-- **Befund (Lesarten zu § 98):** Die Lesarten weichen nur ab, wenn mitgewirkt wurde und nicht feststeht, dass ein Gewinn erzielt wurde. -/
theorem lesarten98_weichen_nur_ab (m : Bool) (g : Wertung)
    (h : anspruch98 .wortlaut m g ≠ anspruch98 .rechtsprechung m g) : m = true ∧ g ≠ ja := by
  cases m <;> cases g <;> simp_all [anspruch98, und, ofBool]

/-- Beispiele (alle Ausgänge): Mitwirkung mit und ohne Gewinn, ungeklärter Gewinn, keine Mitwirkung. -/
theorem anspruch98_beispiele :
    anspruch98 .wortlaut true nein = ja ∧ anspruch98 .rechtsprechung true nein = nein ∧
    anspruch98 .rechtsprechung true ja = ja ∧ anspruch98 .rechtsprechung true offen = offen ∧
    anspruch98 .wortlaut true offen = ja ∧ anspruch98 .wortlaut false ja = nein := by
  decide

/-! ## Vererblichkeit, Übertragbarkeit und Verpfändbarkeit (§ 99 ABGB) -/

/-- § 99: Der Anspruch ist vererblich, übertragbar und verpfändbar, soweit er durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht worden ist.
    Gegeben sind der Anspruch und der anerkannte oder geltend gemachte Teil, beide in Cent. -/
def verwertbar99 (anspruchCent anerkanntOderGeltendCent : Nat) : Nat :=
  min anspruchCent anerkanntOderGeltendCent

/-- **Befund (§ 99):** Verwertbar ist höchstens der Anspruch selbst. -/
theorem verwertbar99_hoechstens_anspruch (a g : Nat) : verwertbar99 a g ≤ a := by
  unfold verwertbar99
  omega

/-- **Befund (§ 99):** Wurde nichts anerkannt oder gerichtlich geltend gemacht, ist nichts verwertbar. -/
theorem verwertbar99_ohne_geltendmachung_null (a : Nat) : verwertbar99 a 0 = 0 := by
  unfold verwertbar99
  omega

/-- **Befund (§ 99):** Ist der ganze Anspruch anerkannt oder geltend gemacht, ist er ganz verwertbar. -/
theorem verwertbar99_vollstaendig (a g : Nat) (h : a ≤ g) : verwertbar99 a g = a := by
  unfold verwertbar99
  omega

/-- Beispiele: nichts, ein Teil, der ganze Anspruch, mehr als der Anspruch. -/
theorem verwertbar99_beispiele :
    verwertbar99 10000 0 = 0 ∧ verwertbar99 10000 4000 = 4000 ∧ verwertbar99 10000 10000 = 10000 ∧
    verwertbar99 10000 15000 = 10000 := by
  decide

/-! ## Vertragliche Ansprüche (§ 100 ABGB) -/

/-- Die vertragliche Grundlage des Mit- oder Zusammenwirkens im Erwerb (§ 100). -/
inductive Grundlage100 where
  /-- Es besteht kein vertraglicher Anspruch aus dem Mit- oder Zusammenwirken. -/
  | keinVertrag
  /-- Es besteht ein vertraglicher Anspruch, aber kein Dienstverhältnis (etwa ein Gesellschaftsverhältnis). -/
  | vertrag
  /-- Es besteht ein Dienstverhältnis. -/
  | dienstverhaeltnis
  deriving DecidableEq, Repr

/-- § 100 Satz 2: Vertragliche Ansprüche schließen den Anspruch nach § 98 aus; bei einem Dienstverhältnis bleibt der Anspruch nach § 98, soweit er die Ansprüche aus dem
    Dienstverhältnis übersteigt. Gegeben sind der Anspruch nach § 98 und der Anspruch aus dem Dienstverhältnis, beide in Cent; der Rest ist der Anspruch nach § 98, der bleibt. -/
def abgeltung100 (g : Grundlage100) (abgeltungCent dienstCent : Nat) : Nat :=
  match g with
  | .keinVertrag => abgeltungCent
  | .vertrag => 0
  | .dienstverhaeltnis => abgeltungCent - dienstCent

/-- **Befund (§ 100):** Ohne vertraglichen Anspruch bleibt der Anspruch nach § 98 unberührt. -/
theorem abgeltung100_ohne_vertrag (a d : Nat) : abgeltung100 .keinVertrag a d = a := rfl

/-- **Befund (§ 100 Satz 2):** Ein vertraglicher Anspruch, der kein Dienstverhältnis ist, schließt den Anspruch nach § 98 ganz aus. -/
theorem abgeltung100_vertrag_schliesst_aus (a d : Nat) : abgeltung100 .vertrag a d = 0 := rfl

/-- **Befund (§ 100 Satz 2):** Bei einem Dienstverhältnis bleibt der Anspruch nach § 98 genau dann (und nur in Höhe des Unterschieds), wenn er die Ansprüche aus dem Dienstverhältnis übersteigt. -/
theorem abgeltung100_dienstverhaeltnis (a d : Nat) :
    (0 < abgeltung100 .dienstverhaeltnis a d ↔ d < a) ∧ (d < a → abgeltung100 .dienstverhaeltnis a d + d = a) := by
  simp only [abgeltung100]
  omega

/-- **Befund (§ 100 Satz 2):** Decken die Ansprüche aus dem Dienstverhältnis den Anspruch nach § 98, bleibt nichts. -/
theorem abgeltung100_dienst_deckt (a d : Nat) (h : a ≤ d) : abgeltung100 .dienstverhaeltnis a d = 0 := by
  simp only [abgeltung100]
  omega

/-- **Befund (§ 100):** Der Anspruch nach § 98 wird durch § 100 nie größer. -/
theorem abgeltung100_hoechstens (g : Grundlage100) (a d : Nat) : abgeltung100 g a d ≤ a := by
  cases g <;> simp only [abgeltung100] <;> omega

/-- Beispiele (alle Ausgänge): kein Vertrag, sonstiger Vertrag, Dienstverhältnis mit Rest, Dienstverhältnis gleich, Dienstverhältnis höher. -/
theorem abgeltung100_beispiele :
    abgeltung100 .keinVertrag 10000 4000 = 10000 ∧ abgeltung100 .vertrag 10000 4000 = 0 ∧
    abgeltung100 .dienstverhaeltnis 10000 4000 = 6000 ∧ abgeltung100 .dienstverhaeltnis 10000 10000 = 0 ∧
    abgeltung100 .dienstverhaeltnis 10000 12000 = 0 := by
  decide

end AustrianLawLean.ABGB.EhegattenMitwirkung
