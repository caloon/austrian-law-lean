import AustrianLawLean.Grundlagen.Wertung

/-!
# Das gesetzliche Pflegevermächtnis (§§ 677, 678 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 677 (`NOR40172908`), § 678 (`NOR40172909`). Das Vermächtnis im Allgemeinen steht in `ABGB.TestamentVermaechtnis`, der Pflichtteil in `ABGB.Erbrecht`. Die Fälligkeit nach § 685 Satz 2 steht im Modul `VermaechtnisAnfallFaelligkeit` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 677 ABGB** (Überschrift „8. Pflegevermächtnis“): „(1) Einer dem Verstorbenen nahe stehenden Person, die diesen in den letzten drei Jahren vor seinem Tod mindestens sechs Monate in nicht bloß geringfügigem Ausmaß gepflegt hat, gebührt dafür ein gesetzliches Vermächtnis, soweit nicht eine Zuwendung gewährt oder ein Entgelt vereinbart wurde. (2) Pflege ist jede Tätigkeit, die dazu dient, einer pflegebedürftigen Person soweit wie möglich die notwendige Betreuung und Hilfe zu sichern sowie die Möglichkeit zu verbessern, ein selbstbestimmtes, bedürfnisorientiertes Leben zu führen. (3) Nahe stehend sind Personen aus dem Kreis der gesetzlichen Erben des Verstorbenen, deren Ehegatte, eingetragener Partner oder Lebensgefährte und deren Kinder sowie der Lebensgefährte des Verstorbenen und dessen Kinder.“
* **§ 678 ABGB:** „(1) Die Höhe des Vermächtnisses richtet sich nach Art, Dauer und Umfang der Leistungen. (2) Das Vermächtnis gebührt jedenfalls neben dem Pflichtteil, neben anderen Leistungen aus der Verlassenschaft nur dann nicht, wenn der Verstorbene das verfügt hat. Das Vermächtnis kann nur bei Vorliegen eines Enterbungsgrundes entzogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 677 (9 Treffer, alle gelesen), § 678 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 677, OGH RS0133721** (`ECLI:AT:OGH0002:2021:RS0133721`, 2 Ob 54/21m u. a.; zuletzt 21. 10. 2025): »Der Begriff „Pflege“ iSd § 677 Abs 2 ABGB ist weit gefasst und erfasst alle (nicht medizinischen) Unterstützungsleistungen zugunsten des Erblassers, sofern dessen Pflegebedürftigkeit die alleinige Ausübung dieser Tätigkeiten verhindert.« **RS0135398** (`ECLI:AT:OGH0002:2025:RS0135398`, 2 Ob 33/25d; 29. 4. 2025): »Bloße Besuche und Telefongespräche sind in der Regel nicht als Pflege iSv § 677 ABGB anzusehen. Organisatorische Tätigkeiten können demgegenüber unter den Pflegebegriff fallen, wenn der Erblasser dazu nicht mehr in der Lage war, sie aber seine Möglichkeiten verbesserten, ein selbstbestimmtes, bedürfnisorientiertes Leben zu führen. Der Anspruch auf das Pflegevermächtnis setzt allerdings voraus, dass die Leistungen des Pflegenden die Geringfügigkeitsgrenze des § 677 ABGB überschreiten.«
* **§ 677, OGH RS0133720** (`ECLI:AT:OGH0002:2021:RS0133720`, 2 Ob 54/21m, 2 Ob 65/24h; 28. 5. 2024): »Eine „Zuwendung“ iSd § 677 Abs 1 ABGB liegt nur dann vor, wenn ein Kausalzusammenhang zwischen der gewährten Zuwendung und der Erbringung von Pflegeleistungen besteht.« **RS0133722** (`ECLI:AT:OGH0002:2021:RS0133722`, 2 Ob 54/21m; 24. 6. 2021): »Die Höhe des Pflegevermächtnisses ist einerseits durch das Ausmaß der objektiv erforderlichen Pflege (konkrete Pflegebedürftigkeit des Erblassers) und andererseits durch das Ausmaß der tatsächlich von der nahe stehenden Person erbrachten Pflegeleistungen begrenzt.«
* **§ 677 und § 678, OGH RS0133714** (`ECLI:AT:OGH0002:2021:RS0133714`, 2 Ob 63/21k; 24. 6. 2021): »Wenn eine Gegenleistung für die erbrachte oder zu erbringende Pflege vereinbart bzw gewährt wurde, diese aber nicht die nach § 678 Abs 1 ABGB auszumittelnde Höhe des Pflegevermächtnisses erreicht, steht das Pflegevermächtnis in Höhe des Differenzbetrages zu.« Weiter: Entscheidend sei in Anlehnung an § 1152 ABGB, wie hoch der angemessene Lohn des Pflegenden gewesen wäre; »Die Ausmittlung hat letztlich nach richterlichem Ermessen gemäß § 273 ZPO zu erfolgen.«
* **§ 677 und § 678, OGH RS0133432** (`ECLI:AT:OGH0002:2020:RS0133432`, 2 Ob 198/20m u. a.; zuletzt 20. 1. 2026): Das Pflegevermächtnis sei ein Vermächtnis im Sinn des § 779 Abs 2 ABGB und bei der Berechnung des Pflichtteils nicht zu berücksichtigen. **RS0143709** (`ECLI:AT:OGH0002:2026:RS0143709`, 2 Ob 182/25s; 20. 1. 2026): Der Berechtigte könne bei unzureichender Verlassenschaft nicht den Geschenknehmer analog § 789 ABGB in Anspruch nehmen. **RS0134221** (`ECLI:AT:OGH0002:2022:RS0134221`, 2 Ob 223/22s; 13. 12. 2022): »Das Pflegevermächtnis nach § 677 ABGB ist ein Geldvermächtnis, auf das § 685 Satz 2 ABGB anzuwenden ist.« **RS0015312** (6 Ob 180/61; 10. 5. 1961) stammt von 1961 und handelt von einem Vermächtnis der Wohnung samt Inventar, nicht vom Pflegevermächtnis; nicht modelliert.
Im Modell: Zuwendung und Höhe als Lesarten (siehe Spannungen); der Vorrang vor dem Pflichtteil (RS0133432) und die Fälligkeit (RS0134221) nur im Text.

## Spannungen

### § 677 Abs 1: Eine „Zuwendung“ mindert das Pflegevermächtnis nach dem Wortlaut jedenfalls, nach der Rechtsprechung nur bei Kausalzusammenhang mit der Pflege
**Art:** Einschränkung

**Wortlaut:** § 677 Abs 1 „gebührt dafür ein gesetzliches Vermächtnis, soweit nicht eine Zuwendung gewährt oder ein Entgelt vereinbart wurde.“ (`NOR40172908`)

**Rechtsprechung:** OGH RS0133720 (zuletzt 28. 5. 2024): »Eine „Zuwendung“ iSd § 677 Abs 1 ABGB liegt nur dann vor, wenn ein Kausalzusammenhang zwischen der gewährten Zuwendung und der Erbringung von Pflegeleistungen besteht.«

**Modell:** `anzurechnen` hat zwei Lesarten (`LesartZuwendung`): `wortlaut` (jede gewährte Zuwendung) und `rechtsprechung` (nur eine Zuwendung im Kausalzusammenhang mit der Pflege). Sie gehen genau dann auseinander, wenn die Zuwendung nicht kausal ist und höher als null (`lesarten_zuwendung_weichen_ab_gdw`); in der Höhe wirkt sich das aus, solange das vereinbarte Entgelt den Wert nicht erreicht (`lesarten_hoehe_weichen_ab_gdw`, `beispiel_zuwendung`). Welche Lesart gilt, entscheidet das Modell nicht.

### § 678 Abs 1: Die Höhe richtet sich nach Art, Dauer und Umfang der Leistungen, nach der Rechtsprechung zusätzlich begrenzt durch die objektiv erforderliche Pflege
**Art:** Ergänzung

**Wortlaut:** § 678 Abs 1 „Die Höhe des Vermächtnisses richtet sich nach Art, Dauer und Umfang der Leistungen.“ (`NOR40172909`)

**Rechtsprechung:** OGH RS0133722 (24. 6. 2021): »Die Höhe des Pflegevermächtnisses ist einerseits durch das Ausmaß der objektiv erforderlichen Pflege (konkrete Pflegebedürftigkeit des Erblassers) und andererseits durch das Ausmaß der tatsächlich von der nahe stehenden Person erbrachten Pflegeleistungen begrenzt.«

**Modell:** `massgeblicherWert` hat zwei Lesarten (`LesartHoehe`): `wortlaut` (der Wert der erbrachten Leistungen nach Art, Dauer und Umfang) und `rechtsprechung` (das Kleinere aus diesem Wert und dem Wert der objektiv erforderlichen Pflege). Sie gehen genau dann auseinander, wenn die erbrachte Pflege mehr wert ist als die erforderliche (`lesarten_wert_weichen_ab_gdw`, `beispiel_hoehe`). Dass „Ausmaß“ hier in einen Geldwert übersetzt ist, ist eine Annahme des Modells.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 677 Abs 1 verlangt „mindestens sechs Monate“ in den letzten drei Jahren; ob die Monate zusammenhängen müssen, sagt der Wortlaut nicht. Das Modell nimmt die Zahl der Monate mit Pflege in diesem Zeitraum als Eingabe und zählt nicht zusammenhängende Monate zusammen.
* § 677 Abs 1 „nicht bloß geringfügigem Ausmaß“ ist eine Wertung (RS0135398 nennt eine „Geringfügigkeitsgrenze“, ohne sie zu beziffern); das Modell führt sie als Wertung.
* § 677 Abs 2 „jede Tätigkeit, die dazu dient“: RS0135398 sagt, bloße Besuche und Telefongespräche seien »in der Regel« keine Pflege; das Modell führt „Pflege“ als Wertung und entscheidet nicht, ob Besuche darunter fallen.
* § 677 Abs 3 „Nahe stehend sind Personen aus dem Kreis der gesetzlichen Erben des Verstorbenen“: ob es auf die Zugehörigkeit zum abstrakten Kreis oder auf das tatsächliche Erben ankommt, sagt der Wortlaut nicht; das Modell erfasst die Eigenschaft „gesetzlicher Erbe“ als Beziehung der Person und entscheidet nicht, ob der Kreis auch einen Nachrangigen einschließt, der wegen Vorrangiger nicht erbt. Ebenso offen ist, ob sich „deren Kinder“ auf die gesetzlichen Erben oder auch auf deren Ehegatten bezieht.
* § 677 Abs 3 zählt „nahe stehend“ auf; ob die Aufzählung abschließend ist, sagt der Wortlaut nicht ausdrücklich. Das Modell gibt für andere Personen keine Aussage aus (none) und macht die Anspruchsprüfung dann offen.
* § 678 Abs 2 Satz 1 „neben anderen Leistungen aus der Verlassenschaft nur dann nicht, wenn der Verstorbene das verfügt hat“: Wie die Verfügung beschaffen sein muss (Form, Ausdrücklichkeit), sagt der Wortlaut nicht; das Modell nimmt sie als Tatsache. „nur dann nicht, wenn“ nennt die Verfügung als notwendige Voraussetzung des Ausschlusses; hat der Verstorbene sie getroffen, folgt der Ausschluss daraus nicht ausdrücklich (keine Aussage, none).
* § 678 Abs 2 Satz 2 „nur bei Vorliegen eines Enterbungsgrundes entzogen werden“ nennt eine notwendige, keine hinreichende Voraussetzung; das Modell sagt nur, dass die Entziehung ohne Enterbungsgrund ausgeschlossen ist, und trifft keine Aussage, wenn ein Grund vorliegt.

## Befunde

* **Anspruch dem Grunde nach (`unter_sechs_monate_nein`, `geringfuegig_nein`, `grenze_sechs_monate`, `andere_person_offen`, `nahestehend_aufzaehlung`, `beispiel_677`):** Die Person muss nahe stehend sein, die Tätigkeit Pflege, mindestens sechs Monate in den letzten drei Jahren und nicht bloß geringfügig; unter sechs Monaten oder bei feststehend geringfügigem Ausmaß besteht der Anspruch nicht; bei einer Person außerhalb der Aufzählung bleibt er offen.
* **Höhe (`hoehe_nie_ueber_wert`, `hoehe_null_wenn_gegenleistung_reicht`, `hoehe_ohne_gegenleistung`, `lesarten_zuwendung_weichen_ab_gdw`, `lesarten_hoehe_weichen_ab_gdw`, `lesarten_wert_weichen_ab_gdw`, `beispiel_zuwendung`, `beispiel_hoehe`):** Der Anspruch ist der Wert der Pflege abzüglich Zuwendung und vereinbartem Entgelt, nie negativ; nach der Rechtsprechung zählt nur die Zuwendung im Kausalzusammenhang und der Wert ist durch die objektiv erforderliche Pflege begrenzt.
* **Neben anderen Leistungen (`neben_pflichtteil_jedenfalls`, `neben_anderen_verfuegung_keine_aussage`, `entziehung_ohne_grund_ausgeschlossen`, `entziehung_mit_grund_keine_aussage`, `beispiel_678`):** Das Vermächtnis gebührt neben dem Pflichtteil immer, neben anderen Leistungen aus der Verlassenschaft gebührt es, wenn der Verstorbene den Ausschluss nicht verfügt hat (hat er ihn verfügt, keine Aussage); ohne Enterbungsgrund kann es nicht entzogen werden.

**Annahmen:** Pflege, nicht bloß geringfügiges Ausmaß und Enterbungsgrund sind Wertungen (`Wertung`), das Ergebnis lässt `offen` zu. Die Beziehung der Person, die Monate, die Verfügung des Verstorbenen und der Kausalzusammenhang der Zuwendung mit der Pflege (`anzurechnen`) sind Tatsachen (Eingaben, ohne Voreinstellung); der Kausalzusammenhang ist dabei eine Annahme, weil er im Einzelfall eine Wertung sein kann und das Modell ihn nicht als offen führt. Der Wert der Leistungen nach Art, Dauer und Umfang, der Wert der objektiv erforderlichen Pflege, die Zuwendung und das Entgelt sind Beträge in Cent, die der Aufrufer ermittelt; die Ausmittlung selbst (richterliches Ermessen nach § 273 ZPO, Lohn in Anlehnung an § 1152 ABGB, RS0133714) ist nicht modelliert.

## Nicht modelliert

* § 677 Abs 1: „dafür“ (die Pflege muss dem Verstorbenen gegolten haben; das Modell prüft nicht, wem sie galt), der Zeitraum selbst (die letzten drei Jahre vor dem Tod, Berechnung der Monate im Einzelnen), die Abgrenzung von Pflege und Betreuung im Einzelfall, die Pflegebedürftigkeit des Verstorbenen (Abs 2 „einer pflegebedürftigen Person“; sie geht nur über `istPflege` und den Wert der objektiv erforderlichen Pflege ein, RS0133721, RS0133722), die Ausmittlung der Höhe (RS0133714).
* § 677 Abs 3: der Kreis der gesetzlichen Erben im Einzelnen (Parentelensystem, siehe `ABGB.Erbrecht`), die Frage, ob die Aufzählung abschließend ist, und der Begriff des Lebensgefährten.
* § 678 Abs 2: Form und Inhalt der Verfügung, der Enterbungsgrund im Einzelnen (Enterbung, §§ 770 ff, nicht Teil dieses Pakets), die Berücksichtigung beim Pflichtteil (RS0133432), die Inanspruchnahme des Geschenknehmers (RS0143709) und die Fälligkeit (RS0134221, Modul `VermaechtnisAnfallFaelligkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 677, 678 ABGB, OGH RS0133721, RS0135398, RS0133720, RS0133722 | `unter_sechs_monate_nein`, `grenze_sechs_monate`, `hoehe_nie_ueber_wert`, `lesarten_zuwendung_weichen_ab_gdw`, `lesarten_hoehe_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.PflegevermaechtnisGesetzlich

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 677: Anspruch dem Grunde nach -/

/-- Die Beziehung der pflegenden Person zum Verstorbenen (§ 677 Abs 3). -/
inductive Beziehung where
  /-- Person aus dem Kreis der gesetzlichen Erben des Verstorbenen. -/
  | gesetzlicherErbe
  /-- Ehegatte, eingetragener Partner oder Lebensgefährte eines gesetzlichen Erben. -/
  | partnerEinesGesetzlichenErben
  /-- Kind eines gesetzlichen Erben. -/
  | kindEinesGesetzlichenErben
  /-- Lebensgefährte des Verstorbenen. -/
  | lebensgefaehrteDesVerstorbenen
  /-- Kind des Lebensgefährten des Verstorbenen. -/
  | kindDesLebensgefaehrten
  /-- Jede andere Person: § 677 Abs 3 sagt dazu nichts ausdrücklich. -/
  | andere
  deriving DecidableEq, Repr

/-- § 677 Abs 3 ABGB: Ist die Person nahe stehend? Ja für die aufgezählten Gruppen; für andere Personen trifft Abs 3 keine ausdrückliche Aussage (none). -/
def nahestehend (b : Beziehung) : Option Bool :=
  match b with
  | .andere => none
  | _ => some true

/-- Die Tatsachen und Wertungen zum Pflegevermächtnis. -/
structure Pflege where
  /-- Die Beziehung der Person zum Verstorbenen. -/
  beziehung : Beziehung
  /-- Abs 2: Die Tätigkeit ist Pflege (Wertung). -/
  istPflege : Wertung
  /-- Zahl der Monate mit Pflege in den letzten drei Jahren vor dem Tod. -/
  pflegemonate : Nat
  /-- Abs 1: Die Pflege war nicht bloß in geringfügigem Ausmaß (Wertung). -/
  nichtGeringfuegig : Wertung

/-- § 677 Abs 1 bis 3: Gebührt das gesetzliche Vermächtnis dem Grunde nach? Alle Voraussetzungen müssen vorliegen: Die Person ist nahe stehend (bei anderen Personen offen), die Tätigkeit ist Pflege, mindestens sechs Monate in den letzten drei Jahren, nicht bloß geringfügig. -/
def anspruchDemGrunde (p : Pflege) : Wertung :=
  und (match nahestehend p.beziehung with | some _ => ja | none => offen)
    (und p.istPflege (und (ofBool (decide (6 ≤ p.pflegemonate))) p.nichtGeringfuegig))

/-- **Befund (§ 677 Abs 1):** Unter sechs Monaten besteht der Anspruch nicht, welche Wertungen auch vorliegen. -/
theorem unter_sechs_monate_nein (b : Beziehung) (w1 w2 : Wertung) (m : Nat) (h : m < 6) :
    anspruchDemGrunde ⟨b, w1, m, w2⟩ = nein := by
  have : ¬ (6 ≤ m) := by omega
  cases b <;> cases w1 <;> cases w2 <;> simp [anspruchDemGrunde, nahestehend, this, und, ofBool]

/-- **Befund (§ 677 Abs 1):** Bei feststehend geringfügigem Ausmaß besteht der Anspruch nicht, welche Wertungen auch vorliegen. -/
theorem geringfuegig_nein (b : Beziehung) (w : Wertung) (m : Nat) :
    anspruchDemGrunde ⟨b, w, m, nein⟩ = nein := by
  cases b <;> cases w <;> by_cases h : 6 ≤ m <;> simp [anspruchDemGrunde, nahestehend, h, und, ofBool]

/-- **Befund (§ 677 Abs 1):** Fünf Monate genügen nicht, sechs genügen (bei erfüllten übrigen Voraussetzungen). -/
theorem grenze_sechs_monate :
    anspruchDemGrunde ⟨.gesetzlicherErbe, ja, 5, ja⟩ = nein ∧ anspruchDemGrunde ⟨.gesetzlicherErbe, ja, 6, ja⟩ = ja := by
  decide

/-- **Befund (§ 677 Abs 3):** Bei einer Person, die nicht zu den aufgezählten Gruppen gehört, bleibt der Anspruch offen, auch wenn alles andere vorliegt; die Aufzählung wird nicht als abschließend gewertet. -/
theorem andere_person_offen : anspruchDemGrunde ⟨.andere, ja, 6, ja⟩ = offen := by decide

/-- **Befund (§ 677 Abs 3):** Jede der fünf aufgezählten Gruppen ist nahe stehend; für andere Personen gibt es keine Aussage. -/
theorem nahestehend_aufzaehlung (b : Beziehung) :
    (b ≠ .andere → nahestehend b = some true) ∧ (b = .andere → nahestehend b = none) := by
  cases b <;> simp [nahestehend]

/-- Nicht-Leerheit: Die Tochter eines gesetzlichen Erben pflegt acht Monate nicht geringfügig: Anspruch. Der Lebensgefährte pflegt vier Monate: kein Anspruch. Eine Nachbarin pflegt zwölf Monate: offen. Der Sohn leistet nur Besuche (Pflege nein): kein Anspruch. -/
theorem beispiel_677 :
    anspruchDemGrunde ⟨.kindEinesGesetzlichenErben, ja, 8, ja⟩ = ja ∧
    anspruchDemGrunde ⟨.lebensgefaehrteDesVerstorbenen, ja, 4, ja⟩ = nein ∧
    anspruchDemGrunde ⟨.andere, ja, 12, ja⟩ = offen ∧
    anspruchDemGrunde ⟨.gesetzlicherErbe, nein, 12, ja⟩ = nein ∧
    anspruchDemGrunde ⟨.gesetzlicherErbe, offen, 12, ja⟩ = offen := by
  decide

/-! ## § 678 Abs 1: Höhe des Vermächtnisses -/

/-- Die Lesarten zur Zuwendung (siehe Spannung im Dateikopf). -/
inductive LesartZuwendung where
  /-- Wortlaut: Jede gewährte Zuwendung wird angerechnet. -/
  | wortlaut
  /-- RS0133720: Nur eine Zuwendung im Kausalzusammenhang mit der Pflege. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Lesarten zur Höhe (siehe Spannung im Dateikopf). -/
inductive LesartHoehe where
  /-- Wortlaut: der Wert der erbrachten Leistungen nach Art, Dauer und Umfang. -/
  | wortlaut
  /-- RS0133722: zusätzlich begrenzt durch die objektiv erforderliche Pflege. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 677 Abs 1 („soweit nicht eine Zuwendung gewährt“): der anzurechnende Betrag der Zuwendung in Cent. -/
def anzurechnen (l : LesartZuwendung) (zuwendung : Nat) (kausalZurPflege : Bool) : Nat :=
  match l with
  | .wortlaut => zuwendung
  | .rechtsprechung => if kausalZurPflege then zuwendung else 0

/-- § 678 Abs 1 (Wortlaut) und RS0133722: der für die Höhe maßgebliche Wert in Cent. Wortlaut: der Wert der erbrachten Leistungen; Rechtsprechung: das Kleinere aus diesem Wert und dem Wert der objektiv erforderlichen Pflege. -/
def massgeblicherWert (l : LesartHoehe) (wertErbrachterLeistungen wertErforderlicherPflege : Nat) : Nat :=
  match l with
  | .wortlaut => wertErbrachterLeistungen
  | .rechtsprechung => min wertErbrachterLeistungen wertErforderlicherPflege

/-- § 677 Abs 1 und § 678 Abs 1: Die Höhe des gesetzlichen Vermächtnisses in Cent: der maßgebliche Wert, soweit nicht durch Zuwendung und vereinbartes Entgelt gedeckt (der Differenzbetrag, RS0133714), nie unter null. -/
def anspruchshoehe (lz : LesartZuwendung) (lh : LesartHoehe) (wertErbrachterLeistungen wertErforderlicherPflege zuwendung : Nat)
    (kausalZurPflege : Bool) (vereinbartesEntgelt : Nat) : Nat :=
  massgeblicherWert lh wertErbrachterLeistungen wertErforderlicherPflege - (anzurechnen lz zuwendung kausalZurPflege + vereinbartesEntgelt)

/-- **Befund (§ 677 Abs 1):** Die Höhe übersteigt nie den maßgeblichen Wert. -/
theorem hoehe_nie_ueber_wert (lz : LesartZuwendung) (lh : LesartHoehe) (a e z : Nat) (k : Bool) (d : Nat) :
    anspruchshoehe lz lh a e z k d ≤ massgeblicherWert lh a e := by
  simp only [anspruchshoehe]
  omega

/-- **Befund (§ 677 Abs 1, RS0133714):** Reichen Zuwendung und vereinbartes Entgelt an den maßgeblichen Wert heran, ist die Höhe null (kein negativer Anspruch). -/
theorem hoehe_null_wenn_gegenleistung_reicht (lz : LesartZuwendung) (lh : LesartHoehe) (a e z : Nat) (k : Bool) (d : Nat)
    (h : massgeblicherWert lh a e ≤ anzurechnen lz z k + d) : anspruchshoehe lz lh a e z k d = 0 := by
  simp only [anspruchshoehe]
  omega

/-- **Befund (§ 678 Abs 1):** Ohne Zuwendung und Entgelt ist die Höhe der maßgebliche Wert. -/
theorem hoehe_ohne_gegenleistung (lz : LesartZuwendung) (lh : LesartHoehe) (a e : Nat) (k : Bool) :
    anspruchshoehe lz lh a e 0 k 0 = massgeblicherWert lh a e := by
  cases lz <;> cases k <;> simp [anspruchshoehe, anzurechnen]

/-- **Befund (Spannung zu § 677 Abs 1, RS0133720):** Die Lesarten zur Zuwendung gehen genau dann auseinander, wenn die Zuwendung nicht kausal zur Pflege war und höher als null ist. -/
theorem lesarten_zuwendung_weichen_ab_gdw (z : Nat) (k : Bool) :
    anzurechnen .wortlaut z k ≠ anzurechnen .rechtsprechung z k ↔ (k = false ∧ 0 < z) := by
  cases k <;> simp [anzurechnen] <;> omega

/-- **Befund (Spannung zu § 677 Abs 1, RS0133720):** Die Höhe geht in den Lesarten genau dann auseinander, wenn die Zuwendung nicht kausal und höher als null ist und das vereinbarte Entgelt den maßgeblichen Wert nicht erreicht. -/
theorem lesarten_hoehe_weichen_ab_gdw (lh : LesartHoehe) (a e z d : Nat) (k : Bool) :
    anspruchshoehe .wortlaut lh a e z k d ≠ anspruchshoehe .rechtsprechung lh a e z k d ↔
      (k = false ∧ 0 < z ∧ d < massgeblicherWert lh a e) := by
  cases k <;> simp [anspruchshoehe, anzurechnen] <;> omega

/-- **Befund (Spannung zu § 678 Abs 1, RS0133722):** Die Lesarten zum Wert gehen genau dann auseinander, wenn die objektiv erforderliche Pflege weniger wert ist als die erbrachte. -/
theorem lesarten_wert_weichen_ab_gdw (a e : Nat) :
    massgeblicherWert .wortlaut a e ≠ massgeblicherWert .rechtsprechung a e ↔ e < a := by
  simp only [massgeblicherWert]
  omega

/-- Nicht-Leerheit: Wert der erbrachten Pflege 30 000 Euro, erforderlich 20 000 Euro (in Cent), keine Zuwendung, kein Entgelt: Wortlaut 30 000, Rechtsprechung 20 000. Zuwendung 5 000 Euro ohne Kausalzusammenhang: Wortlaut zieht sie ab (25 000), Rechtsprechung nicht (30 000). -/
theorem beispiel_zuwendung :
    anspruchshoehe .wortlaut .wortlaut 3000000 2000000 500000 false 0 = 2500000 ∧
    anspruchshoehe .rechtsprechung .wortlaut 3000000 2000000 500000 false 0 = 3000000 ∧
    anspruchshoehe .rechtsprechung .wortlaut 3000000 2000000 500000 true 0 = 2500000 ∧
    anspruchshoehe .wortlaut .wortlaut 3000000 2000000 500000 true 4000000 = 0 := by
  decide

/-- Nicht-Leerheit zur Höhe: Wert der erbrachten Pflege 30 000 Euro, objektiv erforderlich 20 000 Euro: Wortlaut 30 000, Rechtsprechung 20 000 (in Cent). -/
theorem beispiel_hoehe :
    anspruchshoehe .wortlaut .wortlaut 3000000 2000000 0 true 0 = 3000000 ∧
    anspruchshoehe .wortlaut .rechtsprechung 3000000 2000000 0 true 0 = 2000000 ∧
    anspruchshoehe .wortlaut .rechtsprechung 1500000 2000000 0 true 0 = 1500000 := by
  decide

/-! ## § 678 Abs 2: Zusammentreffen mit anderen Leistungen, Entziehung -/

/-- Eine andere Leistung aus dem Nachlass, neben der das Pflegevermächtnis gebühren kann. -/
inductive Leistung where
  /-- Der Pflichtteil. -/
  | pflichtteil
  /-- Eine andere Leistung aus der Verlassenschaft (Erbteil, ein anderes Vermächtnis). -/
  | andereAusVerlassenschaft
  deriving DecidableEq, Repr

/-- § 678 Abs 2 Satz 1 ABGB: Gebührt das Vermächtnis neben der Leistung? Neben dem Pflichtteil „jedenfalls“ (some true); neben anderen Leistungen aus der Verlassenschaft gebührt es, wenn der Verstorbene den Ausschluss nicht verfügt hat (some true). Hat er ihn verfügt, trifft das Gesetz keine Aussage (none): „nur dann nicht, wenn“ nennt die Verfügung als notwendige, nicht als hinreichende Voraussetzung des Ausschlusses. -/
def gebuehrtNeben (l : Leistung) (verstorbenerHatAusschlussVerfuegt : Bool) : Option Bool :=
  match l with
  | .pflichtteil => some true
  | .andereAusVerlassenschaft => if verstorbenerHatAusschlussVerfuegt then none else some true

/-- § 678 Abs 2 Satz 2 ABGB: Die Entziehung des Vermächtnisses ist ausgeschlossen (some true), wenn kein Enterbungsgrund vorliegt. Liegt einer vor, trifft Satz 2 keine Aussage (none); ist die Wertung offen, ebenso keine. Nie some false. -/
def entziehungAusgeschlossen (enterbungsgrund : Wertung) : Option Bool :=
  match enterbungsgrund with
  | .nein => some true
  | _ => none

/-- **Befund (§ 678 Abs 2 Satz 1):** Neben dem Pflichtteil gebührt das Vermächtnis immer, auch wenn der Verstorbene etwas verfügt hat. -/
theorem neben_pflichtteil_jedenfalls (b : Bool) : gebuehrtNeben .pflichtteil b = some true := rfl

/-- **Befund (§ 678 Abs 2 Satz 1):** Neben anderen Leistungen aus der Verlassenschaft gebührt es, wenn der Verstorbene den Ausschluss nicht verfügt hat; hat er ihn verfügt, trifft § 678 keine Aussage (es gilt weder als ausgeschlossen noch als erhalten). -/
theorem neben_anderen_verfuegung_keine_aussage :
    gebuehrtNeben .andereAusVerlassenschaft false = some true ∧ gebuehrtNeben .andereAusVerlassenschaft true = none := ⟨rfl, rfl⟩

/-- **Befund (§ 678 Abs 2 Satz 2):** Ohne Enterbungsgrund ist die Entziehung ausgeschlossen. -/
theorem entziehung_ohne_grund_ausgeschlossen : entziehungAusgeschlossen nein = some true := rfl

/-- **Befund (§ 678 Abs 2 Satz 2):** Liegt ein Enterbungsgrund vor oder ist das offen, trifft Satz 2 keine Aussage; die Entziehung gilt weder als zulässig noch als ausgeschlossen. -/
theorem entziehung_mit_grund_keine_aussage : entziehungAusgeschlossen ja = none ∧ entziehungAusgeschlossen offen = none :=
  ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Das Pflegevermächtnis und der Pflichtteil des Sohnes: beides. Neben einem Erbteil gebührt es, wenn der Verstorbene es nicht ausgeschlossen hat; hat er es ausgeschlossen: keine Aussage. Ohne Enterbungsgrund: Entziehung ausgeschlossen; mit Grund: keine Aussage. -/
theorem beispiel_678 :
    gebuehrtNeben .pflichtteil true = some true ∧ gebuehrtNeben .andereAusVerlassenschaft false = some true ∧
    gebuehrtNeben .andereAusVerlassenschaft true = none ∧
    entziehungAusgeschlossen nein = some true ∧ entziehungAusgeschlossen ja = none := by
  decide

end AustrianLawLean.ABGB.PflegevermaechtnisGesetzlich
