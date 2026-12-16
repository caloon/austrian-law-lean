import AustrianLawLean.Grundlagen.Wertung

/-!
# Entschädigung, Entgelt und Aufwandsersatz der mit der Obsorge betrauten Person (§§ 229, 230 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 229 (`NOR40193021`, Überschrift „Entschädigung“), § 230 (`NOR40193022`, „Entgelt und Aufwandsersatz“). Dieselbe Rechenregel für den gerichtlichen Erwachsenenvertreter (§ 276, mit anderen Sätzen) steht in `ABGB.ErwachsenenvertreterEntschaedigung`; die Haftung der Person (§§ 227, 228) in `ABGB.ObsorgeHaftung`.

Zitate:
* **§ 229 Abs 1 ABGB:** „Der nach § 204 mit der Obsorge betrauten Person gebührt unter Bedachtnahme auf Art und Umfang ihrer Tätigkeit und des damit gewöhnlich verbundenen Aufwands an Zeit und Mühe eine jährliche Entschädigung, soweit dadurch die Befriedigung der Lebensbedürfnisse des Kindes nicht gefährdet wird.“
* **§ 229 Abs 2 ABGB:** „Sofern das Gericht nicht aus besonderen Gründen eine geringere Entschädigung für angemessen findet, beträgt sie fünf vom Hundert sämtlicher Einkünfte nach Abzug der hievon zu entrichtenden gesetzlichen Steuern und Abgaben. Bezüge, die kraft besonderer gesetzlicher Anordnung zur Deckung bestimmter Aufwendungen dienen, sind nicht als Einkünfte zu berücksichtigen. Übersteigt der Wert des Vermögens des Kindes 15 000 Euro, so kann das Gericht überdies pro Jahr bis zu zwei vom Hundert des Mehrbetrags als Entschädigung gewähren, soweit sich die mit der Obsorge betraute Person um die Erhaltung des Vermögens oder dessen Verwendung zur Deckung von Bedürfnissen des Kindes besonders verdient gemacht hat. Betrifft die Obsorge nur einen Teilbereich der Obsorge oder dauert die Tätigkeit der mit der Obsorge betrauten Person nicht ein volles Jahr, so vermindert sich der Anspruch auf Entschädigung entsprechend.“
* **§ 229 Abs 3 ABGB:** „Bei besonders umfangreichen und erfolgreichen Bemühungen der mit der Obsorge betrauten Person kann das Gericht die Entschädigung auch höher als nach Abs. 2 erster Satz bemessen, jedoch nicht höher als zehn vom Hundert der Einkünfte.“
* **§ 230 Abs 1 ABGB:** „Nützt die mit der Obsorge betraute Person für Angelegenheiten, deren Besorgung sonst einem Dritten übertragen werden müsste, ihre besonderen beruflichen Kenntnisse und Fähigkeiten, so hat sie hiefür einen Anspruch auf angemessenes Entgelt. Dieser Anspruch besteht für die Kosten einer rechtsfreundlichen Vertretung jedoch nicht, soweit beim Kind die Voraussetzungen für die Bewilligung der Verfahrenshilfe gegeben sind oder diese Kosten nach gesetzlichen Vorschriften vom Gegner ersetzt werden.“
* **§ 230 Abs 2 ABGB:** „Zur zweckentsprechenden Ausübung der Obsorge notwendige Barauslagen, tatsächliche Aufwendungen und die Kosten der Versicherung der Haftpflicht nach § 227 sind der mit der Obsorge betrauten Person vom Kind jedenfalls zu erstatten, soweit sie nach gesetzlichen Vorschriften nicht unmittelbar von Dritten getragen werden.“
* **§ 230 Abs 3 ABGB:** „Ansprüche nach den Abs. 1 und 2 bestehen insoweit nicht, als durch sie die Befriedigung der Lebensbedürfnisse des Kindes gefährdet wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 229 (6 Treffer, alle gelesen), § 230 (14 Treffer, die ersten zehn gelesen). Nicht abgefragt: VwGH und VfGH.
* **Alle gelesenen Treffer betreffen die Fassung vor dem Kindschafts- und Namensrechts-Änderungsgesetz 2013**, in der die §§ 229 und 230 (Vormund: Schuldbriefe, Anlegung) anderes regelten, zum Beispiel **RS0049213**: »Wertpapiere sind Schuldbriefe im Sinn des § 229 ABGB.« (alt) oder **RS0128160** (`ECLI:AT:OGH0002:2012:RS0128160`): »Die Entgegennahme eines Geldbetrags und Quittierung darüber ist keine Anlegung.« (zu § 230 alt, jetzt Anlegung nach § 215). Sie sagen nichts zur Entschädigung nach geltendem Recht und sind nicht verwertet (**RS0126670**, **RS0044091**, **RS0087183**, **RS0049208**, **RS0008251**, **RS0117512**, **RS0117513**, **RS0007598**, **RS0047532**, **RS0049219**, **RS0086096**, **RS0042891**, **RS0047714**).
* **Zur Entschädigung der mit der Obsorge betrauten Person nach § 229 und zu § 230 geltender Fassung fand sich keine Entscheidung** (nur diese Abfragen).

## Spannungen

Keine mit Beleg (Wortlaut gegen Rechtsprechung): Es fand sich keine Entscheidung zum geltenden Text.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 229 Abs 3 sagt „nicht höher als zehn vom Hundert der Einkünfte“; ob die bis zu zwei vom Hundert des Mehrbetrags nach Abs 2 Satz 3 darauf angerechnet werden oder hinzutreten, sagt der Wortlaut nicht. Das Modell begrenzt nur den Anteil nach den Einkünften auf zehn vom Hundert (`satz_hoechstens_zehn_prozent`) und rechnet den Zuschlag getrennt (`zuschlag`).
* § 229 Abs 2 Satz 4 sagt „vermindert sich der Anspruch … entsprechend“ bei einem Teilbereich; um wie viel, sagt der Wortlaut nicht. Das Modell kennt nur die Minderung nach der Dauer (Monate) und lässt die Minderung nach dem Teilbereich offen (nicht modelliert).
* § 230 Abs 3 sagt „insoweit nicht, als durch sie die Befriedigung der Lebensbedürfnisse des Kindes gefährdet wäre“ für beide Absätze; ob Entgelt und Aufwandsersatz gemeinsam oder jeder für sich gedeckelt werden, sagt der Wortlaut nicht. Das Modell deckelt beide gemeinsam (`anspruch230`).

## Befunde

* **§ 229: Der Regelsatz ist fünf vom Hundert der Einkünfte, mit besonderen Gründen weniger, bei besonders umfangreichen und erfolgreichen Bemühungen bis zehn vom Hundert (`satzZulaessig`, `satz_grenzen`, `satz_hoechstens_zehn_prozent`); der Zuschlag bis zwei vom Hundert gibt es nur für den Mehrbetrag über 15 000 Euro und bei besonderem Verdienst (`zuschlagZulaessig`, `zuschlag_grenze`, `kein_zuschlag_bis_grenze`).**
* **§ 229 Abs 2 Satz 4: Bei weniger als einem Jahr vermindert sich der Betrag nach der Dauer (`weniger_monate_weniger_betrag`, `ganzes_jahr_regel`).**
* **§ 229 Abs 1 und § 230 Abs 3: Die Entschädigung und die Ansprüche nach § 230 bestehen nur, soweit die Lebensbedürfnisse des Kindes nicht gefährdet werden (`entschaedigung_hoechstens_frei`, `anspruch230_hoechstens_frei`).**
* **§ 230 Abs 1: Der Entgeltanspruch für berufliche Kenntnisse entfällt für Kosten der rechtsfreundlichen Vertretung bei Verfahrenshilfe oder Ersatz durch den Gegner (`entgeltAnspruch`, `entgelt_rechtsvertretung_verfahrenshilfe`); § 230 Abs 2: Barauslagen sind zu erstatten, soweit sie nicht von Dritten getragen werden (`erstattung`, `erstattung_gdw`).**

**Annahmen:** (1) Beträge sind ganze Cent, Einkünfte und Vermögen die des Kindes; ‚Einkünfte nach Abzug der Steuern und Abgaben‘ ohne zweckgebundene Bezüge sind als Eingabe `einkuenfte` gerechnet. (2) Die Dauer wird in ganzen Monaten gezählt (ein volles Jahr sind zwölf); der Betrag wird mit ganzzahliger Division gerundet (abgerundet). Das Gesetz sagt nichts zur Rundung. (3) Den Prozentsatz und den Zuschlag bemisst das Gericht; „besondere Gründe“, ‚besonders umfangreich und erfolgreich‘ und „besonders verdient“ sind Tatsachen der Eingabe, die das Gericht festgestellt hat. (4) Der für die Lebensbedürfnisse nicht benötigte Betrag (`frei`) ist Eingabe.

## Nicht modelliert

* Die Bemessung „unter Bedachtnahme auf Art und Umfang ihrer Tätigkeit“ im Einzelnen, die Minderung bei einem Teilbereich der Obsorge, die Frage, welche Bezüge zweckgebunden sind, die Umsatzsteuer, die Fälligkeit und das Verfahren der Festsetzung.
* Der Begriff der besonderen beruflichen Kenntnisse, die Höhe des angemessenen Entgelts, die Voraussetzungen der Verfahrenshilfe.
* Die Entschädigung des gerichtlichen Erwachsenenvertreters (§ 276) steht in einem eigenen Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 229, 230 ABGB | `satz_grenzen`, `zuschlag_grenze`, `teil_hoechstens_zehntel`, `entschaedigung_hoechstens_frei`, `entgelt_rechtsvertretung_verfahrenshilfe`, `anspruch230_hoechstens_frei`

namespace AustrianLawLean.ABGB.ObsorgeEntschaedigung

/-! ## § 229: Jährliche Entschädigung -/

/-- Die Grenze des Vermögens, über die ein Zuschlag möglich ist (§ 229 Abs 2 Satz 3: 15 000 Euro), in Cent. -/
def vermoegensGrenzeCent : Nat := 1500000

/-- § 229 Abs 2 und 3: Ist der vom Gericht bemessene Prozentsatz der Einkünfte zulässig? Regelsatz fünf; weniger nur „aus besonderen Gründen“; mehr als fünf bis
    zehn nur bei besonders umfangreichen und erfolgreichen Bemühungen. -/
def satzZulaessig (satz : Nat) (besondereGruende umfangreichErfolgreich : Bool) : Bool :=
  decide (satz = 5) || (decide (satz < 5) && besondereGruende) || (decide (5 < satz ∧ satz ≤ 10) && umfangreichErfolgreich)

/-- **Befund (§ 229 Abs 2 und 3):** Grenzfälle des Prozentsatzes: fünf immer, vier nur mit besonderen Gründen, sechs und zehn nur bei umfangreichen und
    erfolgreichen Bemühungen, elf nie. -/
theorem satz_grenzen :
    satzZulaessig 5 false false = true ∧ satzZulaessig 4 false false = false ∧ satzZulaessig 4 true false = true ∧
    satzZulaessig 6 false false = false ∧ satzZulaessig 6 false true = true ∧ satzZulaessig 10 false true = true ∧
    satzZulaessig 11 true true = false := by
  decide

/-- **Befund (§ 229 Abs 3):** Ein zulässiger Satz ist nie höher als zehn vom Hundert. -/
theorem satz_hoechstens_zehn_prozent (s : Nat) (b u : Bool) (h : satzZulaessig s b u = true) : s ≤ 10 := by
  unfold satzZulaessig at h
  by_cases h1 : s ≤ 10 <;> simp_all <;> omega

/-- § 229 Abs 2 Satz 3: Ist der Zuschlag (Prozent des Mehrbetrags, bis zwei vom Hundert) zulässig? Nur bei einem Vermögen über 15 000 Euro und besonderem Verdienst. -/
def zuschlagZulaessig (zuschlag vermoegen : Nat) (verdient : Bool) : Bool :=
  decide (zuschlag = 0) || (decide (zuschlag ≤ 2) && decide (vermoegensGrenzeCent < vermoegen) && verdient)

/-- **Befund (§ 229 Abs 2 Satz 3 „übersteigt“):** Beim Vermögen genau an der Grenze (15 000 Euro) gibt es keinen Zuschlag, einen Cent darüber schon; mehr als zwei vom Hundert nie. -/
theorem zuschlag_grenze :
    zuschlagZulaessig 2 1500000 true = false ∧ zuschlagZulaessig 2 1500001 true = true ∧ zuschlagZulaessig 3 2000000 true = false ∧
    zuschlagZulaessig 2 2000000 false = false ∧ zuschlagZulaessig 0 0 false = true := by
  decide

/-- Der Mehrbetrag über der Vermögensgrenze in Cent (null, wenn das Vermögen die Grenze nicht übersteigt). -/
def mehrbetrag (vermoegen : Nat) : Nat := vermoegen - vermoegensGrenzeCent

/-- **Befund (§ 229 Abs 2 Satz 3):** Bis zur Grenze gibt es keinen Mehrbetrag. -/
theorem kein_zuschlag_bis_grenze (v : Nat) (h : v ≤ vermoegensGrenzeCent) : mehrbetrag v = 0 := by
  unfold mehrbetrag; omega

/-- Der Teil nach den Einkünften in Cent: `satz` vom Hundert der Einkünfte, bei weniger als einem Jahr nach der Dauer in Monaten (abgerundet). -/
def einkunftsTeil (einkuenfte satz monate : Nat) : Nat := einkuenfte * satz * monate / 1200

/-- Der Zuschlag in Cent: `zuschlag` vom Hundert des Mehrbetrags, nach der Dauer in Monaten (abgerundet). -/
def zuschlag (vermoegen zuschlagProzent monate : Nat) : Nat := mehrbetrag vermoegen * zuschlagProzent * monate / 1200

/-- Der Betrag der Entschädigung vor der Begrenzung durch die Lebensbedürfnisse des Kindes. -/
def betrag (einkuenfte vermoegen satz zuschlagProzent monate : Nat) : Nat :=
  einkunftsTeil einkuenfte satz monate + zuschlag vermoegen zuschlagProzent monate

/-- **Befund (§ 229 Abs 2 Satz 4):** Bei einem vollen Jahr (zwölf Monate) und dem Regelsatz sind es fünf vom Hundert der Einkünfte. -/
theorem ganzes_jahr_regel (e : Nat) : einkunftsTeil e 5 12 = e * 5 / 100 := by
  unfold einkunftsTeil; omega

/-- **Befund (§ 229 Abs 2 Satz 4):** Dauert die Tätigkeit weniger Monate, ist der Teil nach den Einkünften nicht höher. -/
theorem weniger_monate_weniger_betrag (e s m m' : Nat) (h : m ≤ m') : einkunftsTeil e s m ≤ einkunftsTeil e s m' := by
  unfold einkunftsTeil
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Befund (§ 229 Abs 3):** Der Teil nach den Einkünften ist bei einem zulässigen Satz und höchstens zwölf Monaten nie höher als ein Zehntel der Einkünfte. -/
theorem teil_hoechstens_zehntel (e s m : Nat) (b u : Bool) (hz : satzZulaessig s b u = true) (hm : m ≤ 12) : einkunftsTeil e s m ≤ e / 10 := by
  have hs := satz_hoechstens_zehn_prozent s b u hz
  unfold einkunftsTeil
  calc e * s * m / 1200 ≤ e * 10 * 12 / 1200 := Nat.div_le_div_right (Nat.mul_le_mul (Nat.mul_le_mul_left _ hs) hm)
    _ = e / 10 := by omega

/-- § 229 Abs 1: Die Entschädigung gebührt, soweit dadurch die Befriedigung der Lebensbedürfnisse des Kindes nicht gefährdet wird. `frei` ist der Betrag in Cent, der
    dafür nicht gebraucht wird. -/
def entschaedigung (einkuenfte vermoegen satz zuschlagProzent monate frei : Nat) : Nat :=
  min (betrag einkuenfte vermoegen satz zuschlagProzent monate) frei

/-- **Befund (§ 229 Abs 1):** Die Entschädigung übersteigt nie den Betrag, der die Lebensbedürfnisse des Kindes nicht gefährdet. -/
theorem entschaedigung_hoechstens_frei (e v s z m f : Nat) : entschaedigung e v s z m f ≤ f := by
  unfold entschaedigung; omega

/-- **Befund (§ 229 Abs 1):** Ist genug frei, gebührt der volle Betrag. -/
theorem genug_frei_voller_betrag (e v s z m f : Nat) (h : betrag e v s z m ≤ f) : entschaedigung e v s z m f = betrag e v s z m := by
  unfold entschaedigung; omega

/-- Beispiele (Rechenbeispiele, keine Rechtsauskunft): Einkünfte 20 000 Euro, Vermögen 25 000 Euro, ein Jahr, fünf vom Hundert und zwei vom Hundert des Mehrbetrags
    von 10 000 Euro: 1 000 Euro plus 200 Euro; ein halbes Jahr; begrenzt durch die Lebensbedürfnisse. -/
theorem entschaedigung_beispiele :
    betrag 2000000 2500000 5 2 12 = 120000 ∧ betrag 2000000 2500000 5 2 6 = 60000 ∧
    entschaedigung 2000000 2500000 5 2 12 50000 = 50000 ∧ entschaedigung 2000000 1500000 5 2 12 500000 = 100000 ∧
    einkunftsTeil 2000000 10 12 = 200000 := by
  decide

/-! ## § 230: Entgelt und Aufwandsersatz -/

/-- § 230 Abs 1: Anspruch auf angemessenes Entgelt, wenn die Person besondere berufliche Kenntnisse für eine Angelegenheit nützt, die sonst einem Dritten übertragen werden
    müsste; für Kosten einer rechtsfreundlichen Vertretung nicht, soweit Verfahrenshilfe möglich wäre oder der Gegner die Kosten ersetzt. -/
def entgeltAnspruch (nuetztKenntnisse sonstDritter rechtsvertretung verfahrenshilfe gegnerErsetzt : Bool) : Bool :=
  nuetztKenntnisse && sonstDritter && !(rechtsvertretung && (verfahrenshilfe || gegnerErsetzt))

/-- **Befund (§ 230 Abs 1 Satz 2):** Für die Kosten einer rechtsfreundlichen Vertretung besteht der Anspruch nicht, wenn die Voraussetzungen der Verfahrenshilfe gegeben sind
    oder der Gegner ersetzt; sonst besteht er. -/
theorem entgelt_rechtsvertretung_verfahrenshilfe (vh ge : Bool) :
    entgeltAnspruch true true true vh ge = !(vh || ge) := by
  cases vh <;> cases ge <;> rfl

/-- **Befund (§ 230 Abs 1 Satz 1):** Ohne Nutzung besonderer Kenntnisse oder wenn die Angelegenheit auch sonst nicht einem Dritten übertragen werden müsste, besteht kein Anspruch. -/
theorem entgelt_braucht_kenntnisse (d r v g : Bool) :
    entgeltAnspruch false d r v g = false ∧ entgeltAnspruch true false r v g = false := by
  cases d <;> cases r <;> cases v <;> cases g <;> exact ⟨rfl, rfl⟩

/-- § 230 Abs 2: Zu erstatten sind die notwendigen Barauslagen, tatsächlichen Aufwendungen und Haftpflichtkosten, soweit sie nicht unmittelbar von Dritten getragen werden. -/
def erstattung (aufwand vonDrittenGetragen : Nat) : Nat := aufwand - vonDrittenGetragen

/-- **Befund (§ 230 Abs 2):** Der zu erstattende Betrag und der von Dritten getragene ergeben zusammen den Aufwand, soweit dieser nicht überschritten wird. -/
theorem erstattung_gdw (a d : Nat) (h : d ≤ a) : erstattung a d + d = a := by
  unfold erstattung; omega

/-- § 230 Abs 3: Die Ansprüche nach Abs 1 und 2 bestehen nur, soweit die Lebensbedürfnisse des Kindes nicht gefährdet werden (hier gemeinsam begrenzt). -/
def anspruch230 (entgelt aufwandsersatz frei : Nat) : Nat := min (entgelt + aufwandsersatz) frei

/-- **Befund (§ 230 Abs 3):** Die Ansprüche übersteigen nie den freien Betrag und nie die Summe der Einzelansprüche. -/
theorem anspruch230_hoechstens_frei (e a f : Nat) : anspruch230 e a f ≤ f ∧ anspruch230 e a f ≤ e + a := by
  unfold anspruch230; omega

/-- Beispiele (Grenzfälle beidseitig): Aufwand 500 Euro, davon 200 Euro von Dritten getragen; Deckelung durch den freien Betrag. -/
theorem anspruch230_beispiele :
    erstattung 50000 20000 = 30000 ∧ erstattung 50000 50000 = 0 ∧ anspruch230 10000 30000 40000 = 40000 ∧
    anspruch230 10000 30000 39999 = 39999 ∧ entgeltAnspruch true true true false true = false ∧
    entgeltAnspruch true true false true true = true := by
  decide

end AustrianLawLean.ABGB.ObsorgeEntschaedigung
