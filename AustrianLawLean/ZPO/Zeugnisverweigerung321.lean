import AustrianLawLean.ZPO.ZeugnisVerweigerung320
import AustrianLawLean.RAO.Verschwiegenheit

/-!
# Gründe der Aussageverweigerung des Zeugen (§ 321 ZPO)

Das Modul prüft die Gründe, aus denen ein Zeuge die Aussage verweigern darf: Schande oder Gefahr strafgerichtlicher Verfolgung für den Zeugen oder bestimmte Angehörige (Z 1, mit dem Kreis der Personen), unmittelbarer vermögensrechtlicher Nachteil (Z 2, mit der Ausnahme des § 322), staatlich anerkannte Verschwiegenheitspflicht (Z 3) und das dem Rechtsanwalt Anvertraute (Z 4) über die Bausteine von `RAO.Verschwiegenheit`, Anvertrautes in Arbeits- und Sozialrechtssachen (Z 4a), Kunst- und Geschäftsgeheimnis (Z 5) und die geheime Wahlausübung (Z 6) sowie das Fortbestehen des Rechts nach dem Ende des Naheverhältnisses (Abs 2). Ob die Verweigerung rechtmäßig ist und wie sie vorzubringen ist, steht in `ZeugnisVerweigerung320` (§§ 322 bis 326).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 321 (`NOR40192652`).

Zitate:
* **§ 321 ZPO:**
  * § 321 Abs 1 Satz 1: „Die Aussage darf von einem Zeugen verweigert werden:“
  * § 321 Abs 1 Z 1: „über Fragen, deren Beantwortung dem Zeugen, seinem Ehegatten oder einer Person, mit welcher der Zeuge in gerader Linie oder in der Seitenlinie bis zum zweiten Grade verwandt oder verschwägert, oder mit welcher er durch Adoption verbunden ist, ferner seinen Pflegeeltern und Pflegekindern, sowie der mit der Obsorge für ihn betrauten Person, seinem Erwachsenenvertreter, seinem Vorsorgebevollmächtigten nach Wirksamwerden der Vorsorgevollmacht oder der von ihm in dieser Eigenschaft vertretenen Person und seinem Lebensgefährten sowie dessen Verwandten in gerader Linie oder bis zum zweiten Grad der Seitenlinie zur Schande gereichen oder die Gefahr strafgerichtlicher Verfolgung zuziehen würde;“
  * § 321 Abs 1 Z 2: „über Fragen, deren Beantwortung dem Zeugen oder einer der in Z 1 bezeichneten Personen einen unmittelbaren vermögensrechtlichen Nachtheil zuziehen würde;“
  * § 321 Abs 1 Z 3: „in Bezug auf Thatsachen, über welche der Zeuge nicht würde aussagen können, ohne eine ihm obliegende staatlich anerkannte Pflicht zur Verschwiegenheit zu verletzen, insoferne er hievon nicht giltig entbunden wurde;“
  * § 321 Abs 1 Z 4: „in Ansehung desjenigen, was dem Zeugen in seiner Eigenschaft als Rechtsanwalt von seiner Partei anvertraut wurde;“
  * § 321 Abs 1 Z 4a: „in Ansehung dessen, was dem Zeugen in seiner Eigenschaft als Funktionär oder Arbeitnehmer einer gesetzlichen Interessenvertretung oder freiwilligen kollektivvertragsfähigen Berufsvereinigung von seiner Partei in einer Arbeits- oder Sozialrechtssache anvertraut wurde;“
  * § 321 Abs 1 Z 5: „über Fragen, welche der Zeuge nicht würde beantworten können, ohne ein Kunst- oder Geschäftsgeheimnis zu offenbaren;“
  * § 321 Abs 1 Z 6: „über die Frage, wie der Zeuge sein Wahlrecht oder Stimmrecht ausgeübt hat, wenn dessen Ausübung gesetzlich für geheim erklärt ist.“
  * § 321 Abs 2: „Die Aussage kann in den unter Abs. 1 Z 1 und 2 angegebenen Fällen mit Rücksicht auf die dort bezeichneten Personen auch dann verweigert werden, wenn das Naheverhältnis zum Zeugen nicht mehr besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ZPO §321"` (Justiz, 19. Dezember 2026: 37 Treffer, die ersten zehn gespeichert und gelesen; VwGH und VfGH nicht abgefragt).

* **OGH RS0040512** (`ECLI:AT:OGH0002:1970:RS0040512`): »Die Zeugnisverweigerungsgründe sind in § 321 ZPO abschließend aufgezählt.« Der Wortlaut sagt „darf … verweigert werden“ und nennt kein „nur“; das Modell führt beide Lesarten (`weigerungsrecht321`, Parameter `lesart`).
* **OGH RS0130443** (`ECLI:AT:OGH0002:2015:RS0130443`): »Der Aussageverweigerungsgrund des § 321 Abs 1 Z 1 ZPO bezieht sich nicht auf eine verwaltungs-, finanz- oder disziplinarbehördliche Verfolgung.« Eine solche Verfolgung ist keine ‚Gefahr strafgerichtlicher Verfolgung‘; die Eingabe `gefahrStrafgerichtlicheVerfolgung` ist dafür `nein`.
* **OGH RS0122810** (`ECLI:AT:OGH0002:2004:RS0122810`): »Zweck der Z 3, Z 4 und Z 4a von § 321 Abs 1 ZPO ist die Ermöglichung der Ausübung bestimmter, zumeist freier Berufe, die ein Vertrauen des Mandanten in die gesicherte Vertraulichkeit von preisgegebenen Informationen voraussetzen.« Das Modell bildet den Zweck nicht ab.
* **OGH RS0040559** (`ECLI:AT:OGH0002:1960:RS0040559`): »Ein Anwalt, der im Auftrag von Vertragsparteien einen Vertrag verfaßt, kann sich nicht darauf berufen, er sei von einem der Vertragspartner seiner Anwaltsverschwiegenheitspflicht nicht entbunden worden, wenn es gilt, über Vereinbarungen anläßlich der Abfassung des Vertrages auszusagen. Was in seiner Gegenwart zwischen den Parteien vereinbart wird, ist nicht als von einem der Vertragspartner ihm anvertraut anzusehen.« Das gilt für die Eingabe ‚anvertraut‘ (`Wissen.anvertraut`): Was zwischen den Parteien in Gegenwart des Anwalts vereinbart wird, ist es nicht.
* **OGH RS0122813** (`ECLI:AT:OGH0002:2004:RS0122813`): »Wo die Verschwiegenheitspflicht höchstpersönliche Umstände (Rechte), wie etwa die Privatsphäre des Geschützten betrifft, ist auch die Entbindungserklärung höchstpersönlich und kann daher weder vom Gericht gemäß § 367 EO substituiert, noch durch Vertreter, Erben oder einen Nachlasskurator des Verstorbenen erteilt werden. Bei vermögensrechtlichen Interessen hingegen ist die Entbindung durch einen gewillkürten Vertreter, durch ein Organ der juristischen Person (etwa Masseverwalter oder Liquidator) und auch die gerichtliche Durchsetzung eines privatrechtlichen Anspruchs auf Entbindung möglich.« Wer entbinden kann, ist nicht modelliert; die Entbindung ist Eingabe.
* **OGH RS0037160** (`ECLI:AT:OGH0002:1957:RS0037160`): »Eine Partei kann sich auf eine Verletzung der Vorschriften der §§ 321, 323 und 324 ZPO nur berufen, wenn sie den Vorgang im Sinne des § 196 ZPO gerügt hat.« Gehört zur Rüge, nicht zum Weigerungsrecht.

## Spannungen

### Abschließende Aufzählung
**Art:** Einschränkung

**Wortlaut:** § 321 Abs 1 Satz 1 ZPO (`NOR40192652`): „Die Aussage darf von einem Zeugen verweigert werden:“

**Rechtsprechung:** OGH RS0040512: »Die Zeugnisverweigerungsgründe sind in § 321 ZPO abschließend aufgezählt.«

**Modell:** `weigerungsrecht321` kennt zwei Lesarten: Nach dem Wortlaut regelt die Norm den Fall ohne Grund nicht (‚nicht geregelt‘, kein Umkehrschluss); nach dem Rechtssatz ist die Verweigerung ohne einen Grund der Z 1 bis 6 ausgeschlossen. Der Satz `abschliessend_wortlaut_und_rechtssatz` zeigt den Unterschied an einem Zeugen ohne Grund.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Insoferne‘ in Z 3:** Z 3 knüpft an die gültige Entbindung an; Z 4 nennt keine. Nach OGH 4 Ob 228/04i überlagert die Entbindung auch Z 4 (siehe `RAO.Verschwiegenheit`); das Modell übernimmt das über `aussagerecht`.
* **‚Naheverhältnis nicht mehr besteht‘ (Abs 2):** Der Text nimmt nur Z 1 und Z 2 aus; für die übrigen Ziffern regelt Abs 2 nichts (‚nicht geregelt‘).
* **Reichweite der Personenliste in Z 1:** Die Aufzählung ist abschließend gefasst; ob andere Nahestehende erfasst sind, sagt der Text nicht (‚nicht geregelt‘, Konstruktor `andere`).

## Befunde

* **Personenkreis (`seitenlinie_nur_bis_zweiten_grad`, `person321_beispiele`):** Verwandte und Verschwägerte in gerader Linie sind erfasst, in der Seitenlinie nur bis zum zweiten Grad; ebenso Verwandte des Lebensgefährten; der Vorsorgebevollmächtigte erst nach Wirksamwerden.
* **Z 1 und Z 2 (`z1_beispiele`, `z2_ausnahme_322`):** Schande oder Gefahr strafgerichtlicher Verfolgung für den Zeugen oder eine erfasste Person begründen das Recht; fehlt es an beiden, ist es nicht geregelt; steht eine Wertung offen, ist der Ausgang offen. Bei Z 2 schließt § 322 das Recht für bestimmte Gegenstände aus.
* **Z 3 bis 6 (`z3_z4_wie_rao`, `z4a_beispiele`, `z5_z6_beispiele`):** Z 3 und Z 4 folgen `RAO.Verschwiegenheit.aussagerecht`; Z 4a verlangt die Eigenschaft, die Arbeits- oder Sozialrechtssache und das Anvertraute; Z 5 hängt an einer Wertung, Z 6 an der gesetzlichen Geheimhaltung der Ausübung.
* **Nach dem Ende des Naheverhältnisses (`abs2_naheverhaeltnis_beendet`, `abs2_nur_z1_und_z2`, `abs2_naheverhaeltnis_im_gesamtergebnis`):** Das Recht nach Z 1 und Z 2 besteht für die bezeichneten Personen auch fort, wenn das Naheverhältnis nicht mehr besteht: `fortbestandNoetig` ist nur für Z 1 und Z 2 `ausgeschlossen` (für die übrigen Ziffern ‚nicht geregelt‘, `abs2_nur_z1_und_z2`), und `naheverhaeltnisGenuegt` wertet das aus; für eine Ziffer, bei der Abs 2 den Fortbestand nicht ausschließt, genügt ein beendetes Naheverhältnis nicht.
* **Gesamtergebnis (`weigerungsrecht_besteht_bei_jedem_grund`):** Besteht ein Grund, besteht das Recht, gleich wie die übrigen Gründe stehen.

**Annahmen:** Die Tatsachen und Wertungen der Gründe sind Eingaben; ob Schande, Gefahr oder Nachteil vorliegen, entscheidet das Modell nicht. Als Rechtsfolge gilt: Besteht ein Grund, `besteht` das Recht; fehlen alle Gründe, ist es nach dem Wortlaut ‚nicht geregelt‘; steht kein Grund fest und ist ein Grund offen, `offen`.

## Mutationstest

`tools/mutiere.py`: 49 Mutanten, 44 gültig, 42 getötet, 2 überlebt, 5 ungültig (nach Ergänzung der Sätze `person321_beispiele` für alle Personen, `ohneGrund_felder` und `jeder_grund_fuer_sich`, die im ersten Lauf 23 Überlebende töten). Die beiden Überlebenden vertauschen in `gruende` die Argumente von `grundZ4a` und `grundZ6`; beide verknüpfen mit `&&`, das kommutativ ist; die Mutanten sind gleichwertig (daher `gruende` ohne Killer). Sätze ohne brechenden Mutanten (3 von 14): `z3_z4_wie_rao`, `abs2_naheverhaeltnis_beendet`, `abs2_naheverhaeltnis_im_gesamtergebnis` (zu ihnen siehe den Nachlauf nach dem Fix: Sie hängen seitdem an `fortbestandNoetig`). Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `grundZ3Z4` (`z3_z4_wie_rao`), `grundZ5`, `weigerungsrecht321` (Zweige `offen` und `besteht`).

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def fortbestandNoetig --def naheverhaeltnisGenuegt --def grundZ1 --def grundZ2`, `-j 2`):** 11 Mutanten, 11 gültig, 8 getötet, 3 überlebt, 0 ungültig. Die drei Überlebenden sind gleichwertig und folgen aus dem Inhalt von Abs 2: Sie negieren in `grundZ1` und `grundZ2` die Eingabe `naheverhaeltnisBesteht` oder ersetzen `.z1` durch `.z2`; für Z 1 und Z 2 ist der Fortbestand nach Abs 2 ausgeschlossen, das Ergebnis hängt von der Eingabe nicht ab (Satz `abs2_naheverhaeltnis_beendet`). Abs 2 selbst bindet `fortbestandNoetig`: Von Hand mutiert (alle gültig und getötet): `z1` und `z2` auf ‚nicht geregelt‘ (gebrochen von `jeder_grund_fuer_sich`, `abs2_nur_z1_und_z2`), `z3` auf `ausgeschlossen` (gebrochen von `abs2_nur_z1_und_z2`) und `||` durch `&&` in `naheverhaeltnisGenuegt` (gebrochen von `jeder_grund_fuer_sich`). Die Sätze `abs2_naheverhaeltnis_beendet` und `abs2_naheverhaeltnis_im_gesamtergebnis` sind damit keine Sätze über ungenutzte Parameter mehr: Sie hängen an `fortbestandNoetig`.

## Nicht modelliert

* Die Rechtmäßigkeit der Weigerung im Einzelfall, ihre Angabe und die Entscheidung darüber (§§ 323 bis 326): siehe `ZeugnisVerweigerung320`.
* Wer die Entbindung erklären kann (RS0122813) und der Zweck der Z 3, 4 und 4a (RS0122810): nur zitiert.
* Die Rüge einer Verletzung (RS0037160, § 196 ZPO): nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 321 ZPO, OGH RS0040512, RS0130443 | `abschliessend_wortlaut_und_rechtssatz`, `abs2_naheverhaeltnis_beendet`, `weigerungsrecht_besteht_bei_jedem_grund`

namespace AustrianLawLean.ZPO.Zeugnisverweigerung321

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.RAO.Verschwiegenheit (Beruf Verfahren Wissen Aussagerecht aussagerecht)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Gegenstand Weigerungsgrund weigerungWegenNachteil)

/-- Die Linie der Verwandtschaft oder Schwägerschaft. -/
inductive Linie where
  | gerade
  /-- Seitenlinie im angegebenen Grad. -/
  | seitenlinie (grad : Nat)
  deriving DecidableEq, Repr

/-- Ist die Linie erfasst? Gerade Linie jeden Grades, Seitenlinie bis zum zweiten Grad.
    * @key p321/abs1/z1 -/
def linieErfasst : Linie → Bool
  | .gerade => true
  | .seitenlinie g => decide (g ≤ 2)

/-- Die Person, auf die sich eine Frage bezieht (Z 1). -/
inductive Person321 where
  | zeuge
  | ehegatte
  /-- Verwandter oder Verschwägerter in der Linie (Z 1). -/
  | verwandterOderVerschwaegerter (linie : Linie)
  | durchAdoptionVerbunden
  | pflegeeltern
  | pflegekind
  | obsorgePerson
  | erwachsenenvertreter
  /-- Vorsorgebevollmächtigter; erfasst erst „nach Wirksamwerden der Vorsorgevollmacht“. -/
  | vorsorgebevollmaechtigter (vollmachtWirksam : Bool)
  /-- Die vom Zeugen in dieser Eigenschaft (als Obsorgeberechtigter, Erwachsenenvertreter, Vorsorgebevollmächtigter) vertretene Person. -/
  | vertretenePerson
  | lebensgefaehrte
  /-- Verwandter des Lebensgefährten in gerader Linie oder bis zum zweiten Grad der Seitenlinie. -/
  | verwandterDesLebensgefaehrten (linie : Linie)
  /-- Jede andere Person: Z 1 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Gehört die Person zu dem in Z 1 bezeichneten Kreis (der Zeuge selbst eingeschlossen)?
    * @key p321/abs1/z1 -/
def personErfasst : Person321 → Bool
  | .zeuge => true
  | .ehegatte => true
  | .verwandterOderVerschwaegerter l => linieErfasst l
  | .durchAdoptionVerbunden => true
  | .pflegeeltern => true
  | .pflegekind => true
  | .obsorgePerson => true
  | .erwachsenenvertreter => true
  | .vorsorgebevollmaechtigter w => w
  | .vertretenePerson => true
  | .lebensgefaehrte => true
  | .verwandterDesLebensgefaehrten l => linieErfasst l
  | .andere => false

/-- Die Seitenlinie ist nur bis zum zweiten Grad erfasst (Verwandte und Verwandte des Lebensgefährten). -/
theorem seitenlinie_nur_bis_zweiten_grad (g : Nat) :
    personErfasst (.verwandterOderVerschwaegerter (.seitenlinie g)) = decide (g ≤ 2) ∧
    personErfasst (.verwandterDesLebensgefaehrten (.seitenlinie g)) = decide (g ≤ 2) := by
  simp [personErfasst, linieErfasst]

theorem person321_beispiele :
    personErfasst .zeuge = true ∧ personErfasst .ehegatte = true ∧ personErfasst (.verwandterOderVerschwaegerter .gerade) = true ∧
    personErfasst (.verwandterOderVerschwaegerter (.seitenlinie 2)) = true ∧
    personErfasst (.verwandterOderVerschwaegerter (.seitenlinie 3)) = false ∧
    personErfasst .durchAdoptionVerbunden = true ∧ personErfasst .pflegeeltern = true ∧ personErfasst .pflegekind = true ∧
    personErfasst .obsorgePerson = true ∧ personErfasst .erwachsenenvertreter = true ∧
    personErfasst (.vorsorgebevollmaechtigter true) = true ∧ personErfasst (.vorsorgebevollmaechtigter false) = false ∧
    personErfasst .vertretenePerson = true ∧ personErfasst .lebensgefaehrte = true ∧
    personErfasst (.verwandterDesLebensgefaehrten .gerade) = true ∧ personErfasst (.verwandterDesLebensgefaehrten (.seitenlinie 2)) = true ∧
    personErfasst (.verwandterDesLebensgefaehrten (.seitenlinie 3)) = false ∧ personErfasst .andere = false := by
  decide

/-- Die Ziffern des Abs 1, auf die sich Abs 2 beziehen kann. -/
inductive Ziffer321 where
  | z1
  | z2
  | z3
  | z4
  | z4a
  | z5
  | z6
  deriving DecidableEq, Repr

/-- § 321 Abs 2: Muss das Naheverhältnis zum Zeugen fortbestehen? Für die Fälle der Z 1 und Z 2 `ausgeschlossen` (die Aussage kann „auch dann“ verweigert
    werden, wenn das Naheverhältnis nicht mehr besteht); für die übrigen Ziffern regelt Abs 2 nichts (‚nicht geregelt‘: sie knüpfen nicht an ein Naheverhältnis).
    * @key p321/abs2 -/
def fortbestandNoetig : Ziffer321 → Ausgang
  | .z1 => .ausgeschlossen
  | .z2 => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Gilt die Voraussetzung ‚Naheverhältnis zum Zeugen‘ für die Ziffer als erfüllt? Wenn es besteht, oder wenn Abs 2 seinen Fortbestand für die Ziffer
    ausschließt. Sonst sagt der Text nichts. -/
def naheverhaeltnisGenuegt (z : Ziffer321) (naheverhaeltnisBesteht : Bool) : Bool :=
  naheverhaeltnisBesteht || decide (fortbestandNoetig z = .ausgeschlossen)

/-- Z 1: Das Recht besteht, wenn die Beantwortung der Frage der betroffenen Person (dem Zeugen oder einer erfassten Person) zur Schande gereicht
    oder die Gefahr strafgerichtlicher Verfolgung zuzieht (eine verwaltungs-, finanz- oder disziplinarbehördliche Verfolgung ist keine, RS0130443:
    Eingabe `nein`). Ist die Person nicht erfasst, regelt Z 1 nichts (‚nicht geregelt‘). Ein feststehendes `ja` einer der beiden Wertungen
    schlägt ein offenes `nein`; sind beide `nein`, ist der Grund nicht gegeben. Ob das Naheverhältnis zum Zeugen noch besteht, ändert nichts, weil Abs 2
    seinen Fortbestand für Z 1 ausschließt (`naheverhaeltnisGenuegt`, Satz `abs2_naheverhaeltnis_beendet`).
    * @key p321/abs1/z1
    * @key p321/abs2 -/
def grundZ1 (p : Person321) (schande gefahrStrafgerichtlicheVerfolgung : Wertung) (naheverhaeltnisBesteht : Bool) : Ausgang :=
  if personErfasst p && naheverhaeltnisGenuegt .z1 naheverhaeltnisBesteht then Ausgang.ausWertung (Wertung.oder schande gefahrStrafgerichtlicheVerfolgung) else .nichtGeregelt

/-- Z 2: Das Recht besteht, wenn die Beantwortung dem Zeugen oder einer in Z 1 bezeichneten Person einen unmittelbaren vermögensrechtlichen Nachteil
    zuzieht, außer über die Gegenstände des § 322 (dort `ausgeschlossen`, siehe `ZeugnisVerweigerung320.weigerungWegenNachteil`); ist die Person
    nicht erfasst, regelt Z 2 nichts. Ob das Naheverhältnis zum Zeugen noch besteht, ändert nichts, weil Abs 2 seinen Fortbestand für Z 2 ausschließt
    (`naheverhaeltnisGenuegt`).
    * @key p321/abs1/z2
    * @key p321/abs2 -/
def grundZ2 (p : Person321) (g : Gegenstand) (unmittelbarerNachteil : Wertung) (naheverhaeltnisBesteht : Bool) : Ausgang :=
  if !(personErfasst p && naheverhaeltnisGenuegt .z2 naheverhaeltnisBesteht) then .nichtGeregelt
  else match weigerungWegenNachteil g .vermoegensrechtlicherNachteil with
    | .ausgeschlossen => .ausgeschlossen
    | _ => Ausgang.ausWertung unmittelbarerNachteil

/-- Z 3 und Z 4: Das Recht des Berufsträgers im Zivilprozess nach `RAO.Verschwiegenheit.aussagerecht` (Z 3: staatlich anerkannte Pflicht, nicht
    gültig entbunden; Z 4: dem Rechtsanwalt von seiner Partei Anvertrautes; nach OGH 4 Ob 228/04i überlagert die Entbindung beide): `besteht`, wenn
    das Recht besteht, sonst ‚nicht geregelt‘.
    * @key p321/abs1/z3
    * @key p321/abs1/z4 -/
def grundZ3Z4 (b : Beruf) (w : Wissen) : Ausgang :=
  match aussagerecht b .zivilprozess w with
  | .darfVerweigern => .besteht
  | _ => .nichtGeregelt

/-- Z 4a: Das Recht besteht, wenn der Zeuge in seiner Eigenschaft als Funktionär oder Arbeitnehmer einer gesetzlichen Interessenvertretung oder
    freiwilligen kollektivvertragsfähigen Berufsvereinigung von seiner Partei in einer Arbeits- oder Sozialrechtssache etwas anvertraut bekam
    (alle drei Voraussetzungen; fehlt eine, ist der Grund nicht gegeben: ‚nicht geregelt‘).
    * @key p321/abs1/z4a -/
def grundZ4a (inEigenschaftAlsFunktionaerOderArbeitnehmer arbeitsOderSozialrechtssache anvertraut : Bool) : Ausgang :=
  if inEigenschaftAlsFunktionaerOderArbeitnehmer && arbeitsOderSozialrechtssache && anvertraut then .besteht else .nichtGeregelt

/-- Z 5: Das Recht besteht, wenn der Zeuge die Fragen nicht beantworten könnte, ohne ein Kunst- oder Geschäftsgeheimnis zu offenbaren (Wertung).
    * @key p321/abs1/z5 -/
def grundZ5 (muesstGeheimnisOffenbaren : Wertung) : Ausgang := Ausgang.ausWertung muesstGeheimnisOffenbaren

/-- Z 6: Das Recht besteht über die Frage, wie der Zeuge sein Wahlrecht oder Stimmrecht ausgeübt hat, wenn die Ausübung gesetzlich für geheim
    erklärt ist; sonst ist der Grund nicht gegeben (‚nicht geregelt‘).
    * @key p321/abs1/z6 -/
def grundZ6 (frageNachAusuebung ausuebungGesetzlichGeheim : Bool) : Ausgang :=
  if frageNachAusuebung && ausuebungGesetzlichGeheim then .besteht else .nichtGeregelt

/-- Die Gründe, die das Recht bestimmen, mit den Eingaben des Falles. -/
structure Sachlage321 where
  person : Person321
  gegenstand : Gegenstand
  schande : Wertung
  gefahrStrafgerichtlicheVerfolgung : Wertung
  unmittelbarerNachteil : Wertung
  beruf : Beruf
  wissen : Wissen
  inEigenschaftAlsFunktionaerOderArbeitnehmer : Bool
  arbeitsOderSozialrechtssache : Bool
  anvertrautInArbeitsOderSozialrechtssache : Bool
  muesstGeheimnisOffenbaren : Wertung
  frageNachAusuebung : Bool
  ausuebungGesetzlichGeheim : Bool
  /-- Besteht das Naheverhältnis zum Zeugen noch (Abs 2)? -/
  naheverhaeltnisBesteht : Bool

/-- Die Ausgänge aller Gründe. -/
def gruende (s : Sachlage321) : List Ausgang :=
  [grundZ1 s.person s.schande s.gefahrStrafgerichtlicheVerfolgung s.naheverhaeltnisBesteht,
   grundZ2 s.person s.gegenstand s.unmittelbarerNachteil s.naheverhaeltnisBesteht,
   grundZ3Z4 s.beruf s.wissen,
   grundZ4a s.inEigenschaftAlsFunktionaerOderArbeitnehmer s.arbeitsOderSozialrechtssache s.anvertrautInArbeitsOderSozialrechtssache,
   grundZ5 s.muesstGeheimnisOffenbaren,
   grundZ6 s.frageNachAusuebung s.ausuebungGesetzlichGeheim]

/-- Die Lesart zur Frage, ob die Aufzählung abschließend ist. -/
inductive Lesart321 where
  /-- Wortlaut: „darf … verweigert werden“; ohne Grund regelt die Norm nichts. -/
  | wortlaut
  /-- RS0040512: Die Zeugnisverweigerungsgründe sind abschließend aufgezählt. -/
  | abschliessend
  deriving DecidableEq, Repr

/-- Abs 1 und 2: Darf der Zeuge die Aussage verweigern? `besteht`, wenn ein Grund der Z 1 bis 6 besteht (für Z 1 und Z 2 auch bei beendetem
    Naheverhältnis, Abs 2: `naheverhaeltnisBesteht` ändert dann nichts); sonst `offen`, wenn ein Grund offen ist; sonst nach dem Wortlaut ‚nicht
    geregelt‘ und nach der Lesart des Rechtssatzes `ausgeschlossen`.
    * @key p321/abs1/satz1 -/
def weigerungsrecht321 (lesart : Lesart321) (s : Sachlage321) : Ausgang :=
  if (gruende s).any (· = .besteht) then .besteht
  else if (gruende s).any (· = .offen) then .offen
  else match lesart with
    | .wortlaut => .nichtGeregelt
    | .abschliessend => .ausgeschlossen

/-- Muster ohne Grund (Beispiel). -/
def ohneGrund : Sachlage321 :=
  { person := .andere, gegenstand := .sonstiger, schande := .nein, gefahrStrafgerichtlicheVerfolgung := .nein, unmittelbarerNachteil := .nein,
    beruf := .rechtsanwalt, wissen := { inBerufsEigenschaft := false, unterPflicht := false, anvertraut := false, entbunden := false },
    inEigenschaftAlsFunktionaerOderArbeitnehmer := false, arbeitsOderSozialrechtssache := false, anvertrautInArbeitsOderSozialrechtssache := false,
    muesstGeheimnisOffenbaren := .nein, frageNachAusuebung := false, ausuebungGesetzlichGeheim := false, naheverhaeltnisBesteht := false }

theorem ohneGrund_felder :
    ohneGrund.person = .andere ∧ ohneGrund.gegenstand = .sonstiger ∧ ohneGrund.schande = .nein ∧ ohneGrund.gefahrStrafgerichtlicheVerfolgung = .nein ∧
    ohneGrund.unmittelbarerNachteil = .nein ∧ ohneGrund.beruf = .rechtsanwalt ∧ ohneGrund.wissen.inBerufsEigenschaft = false ∧
    ohneGrund.wissen.unterPflicht = false ∧ ohneGrund.wissen.anvertraut = false ∧ ohneGrund.wissen.entbunden = false ∧
    ohneGrund.inEigenschaftAlsFunktionaerOderArbeitnehmer = false ∧ ohneGrund.arbeitsOderSozialrechtssache = false ∧
    ohneGrund.anvertrautInArbeitsOderSozialrechtssache = false ∧ ohneGrund.muesstGeheimnisOffenbaren = .nein ∧
    ohneGrund.frageNachAusuebung = false ∧ ohneGrund.ausuebungGesetzlichGeheim = false ∧ ohneGrund.naheverhaeltnisBesteht = false := by
  decide

/-- Jeder Grund löst das Recht für sich allein aus (alle anderen Felder wie bei `ohneGrund`). -/
theorem jeder_grund_fuer_sich :
    weigerungsrecht321 .wortlaut { ohneGrund with person := .ehegatte, gefahrStrafgerichtlicheVerfolgung := .ja } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with person := .zeuge, unmittelbarerNachteil := .ja } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with person := .zeuge, unmittelbarerNachteil := .ja, gegenstand := .rechtsgeschaeftAlsUrkundsperson } =
      .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with muesstGeheimnisOffenbaren := .ja } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with muesstGeheimnisOffenbaren := .offen } = .offen ∧
    weigerungsrecht321 .wortlaut { ohneGrund with inEigenschaftAlsFunktionaerOderArbeitnehmer := true, arbeitsOderSozialrechtssache := true, anvertrautInArbeitsOderSozialrechtssache := true } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with inEigenschaftAlsFunktionaerOderArbeitnehmer := true, arbeitsOderSozialrechtssache := true } =
      .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with inEigenschaftAlsFunktionaerOderArbeitnehmer := true, anvertrautInArbeitsOderSozialrechtssache := true } =
      .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with arbeitsOderSozialrechtssache := true, anvertrautInArbeitsOderSozialrechtssache := true } =
      .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with frageNachAusuebung := true, ausuebungGesetzlichGeheim := true } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with frageNachAusuebung := true } = .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with ausuebungGesetzlichGeheim := true } = .nichtGeregelt ∧
    weigerungsrecht321 .wortlaut { ohneGrund with person := .ehegatte, schande := .offen } = .offen ∧
    weigerungsrecht321 .wortlaut { ohneGrund with person := .ehegatte, gefahrStrafgerichtlicheVerfolgung := .offen } = .offen := by
  decide

theorem z1_beispiele :
    grundZ1 .ehegatte .ja .nein true = .besteht ∧ grundZ1 .ehegatte .nein .ja true = .besteht ∧ grundZ1 .ehegatte .nein .nein true = .nichtGeregelt ∧
    grundZ1 .ehegatte .offen .nein true = .offen ∧ grundZ1 .ehegatte .offen .ja true = .besteht ∧ grundZ1 .andere .ja .ja true = .nichtGeregelt ∧
    grundZ1 (.verwandterOderVerschwaegerter (.seitenlinie 3)) .ja .ja true = .nichtGeregelt ∧
    grundZ1 .zeuge .ja .nein true = .besteht ∧ grundZ1 .lebensgefaehrte .nein .offen true = .offen := by
  decide

theorem z2_ausnahme_322 :
    grundZ2 .zeuge .sonstiger .ja true = .besteht ∧ grundZ2 .zeuge .rechtsgeschaeftAlsUrkundsperson .ja true = .ausgeschlossen ∧
    grundZ2 .zeuge .handlungAlsRechtsvorgaengerOderVertreter .offen true = .ausgeschlossen ∧
    grundZ2 .andere .sonstiger .ja true = .nichtGeregelt ∧ grundZ2 .ehegatte .sonstiger .offen true = .offen ∧
    grundZ2 .ehegatte .sonstiger .nein true = .nichtGeregelt := by
  decide

theorem z3_z4_wie_rao (b : Beruf) (w : Wissen) :
    grundZ3Z4 b w = .besteht ↔ aussagerecht b .zivilprozess w = .darfVerweigern := by
  unfold grundZ3Z4
  cases h : aussagerecht b .zivilprozess w <;> simp

theorem z4a_beispiele :
    grundZ4a true true true = .besteht ∧ grundZ4a false true true = .nichtGeregelt ∧ grundZ4a true false true = .nichtGeregelt ∧
    grundZ4a true true false = .nichtGeregelt := by
  decide

theorem z5_z6_beispiele :
    grundZ5 .ja = .besteht ∧ grundZ5 .nein = .nichtGeregelt ∧ grundZ5 .offen = .offen ∧
    grundZ6 true true = .besteht ∧ grundZ6 true false = .nichtGeregelt ∧ grundZ6 false true = .nichtGeregelt := by
  decide

/-- Nach Abs 2 spielt das Fortbestehen des Naheverhältnisses für Z 1 und Z 2 keine Rolle: Das Ergebnis ist dasselbe, ob es besteht oder nicht. Der Satz hängt
    an `fortbestandNoetig`: Ein Fortbestand, den Abs 2 nicht ausschließt, würde die Gründe bei beendetem Naheverhältnis ausfallen lassen. -/
theorem abs2_naheverhaeltnis_beendet (p : Person321) (a b : Wertung) (g : Gegenstand) (n n' : Bool) :
    grundZ1 p a b n = grundZ1 p a b n' ∧ grundZ2 p g a n = grundZ2 p g a n' := by
  constructor <;> simp [grundZ1, grundZ2, naheverhaeltnisGenuegt, fortbestandNoetig]

theorem abs2_naheverhaeltnis_im_gesamtergebnis (l : Lesart321) (s : Sachlage321) (b : Bool) :
    weigerungsrecht321 l { s with naheverhaeltnisBesteht := b } = weigerungsrecht321 l s := by
  unfold weigerungsrecht321 gruende
  simp [grundZ1, grundZ2, naheverhaeltnisGenuegt, fortbestandNoetig]

/-- Abs 2 betrifft nur Z 1 und Z 2: Für die übrigen Ziffern sagt er nichts. -/
theorem abs2_nur_z1_und_z2 :
    fortbestandNoetig .z1 = .ausgeschlossen ∧ fortbestandNoetig .z2 = .ausgeschlossen ∧ fortbestandNoetig .z3 = .nichtGeregelt ∧
    fortbestandNoetig .z4 = .nichtGeregelt ∧ fortbestandNoetig .z4a = .nichtGeregelt ∧ fortbestandNoetig .z5 = .nichtGeregelt ∧
    fortbestandNoetig .z6 = .nichtGeregelt ∧
    naheverhaeltnisGenuegt .z1 false = true ∧ naheverhaeltnisGenuegt .z2 false = true ∧ naheverhaeltnisGenuegt .z3 false = false ∧
    naheverhaeltnisGenuegt .z3 true = true := by
  decide

theorem abs2_beispiel :
    weigerungsrecht321 .wortlaut { ohneGrund with person := .ehegatte, schande := .ja, naheverhaeltnisBesteht := false } = .besteht ∧
    weigerungsrecht321 .wortlaut { ohneGrund with person := .ehegatte, schande := .ja, naheverhaeltnisBesteht := true } = .besteht := by
  decide

/-- Besteht ein Grund, besteht das Recht, gleich wie die übrigen Gründe stehen und welche Lesart gilt. -/
theorem weigerungsrecht_besteht_bei_jedem_grund (l : Lesart321) :
    weigerungsrecht321 l { ohneGrund with person := .ehegatte, schande := .ja, unmittelbarerNachteil := .offen } = .besteht ∧
    weigerungsrecht321 l { ohneGrund with muesstGeheimnisOffenbaren := .ja, schande := .offen } = .besteht ∧
    weigerungsrecht321 l { ohneGrund with frageNachAusuebung := true, ausuebungGesetzlichGeheim := true } = .besteht := by
  cases l <;> decide

theorem abschliessend_wortlaut_und_rechtssatz :
    weigerungsrecht321 .wortlaut ohneGrund = .nichtGeregelt ∧ weigerungsrecht321 .abschliessend ohneGrund = .ausgeschlossen ∧
    weigerungsrecht321 .abschliessend { ohneGrund with muesstGeheimnisOffenbaren := .offen } = .offen := by
  decide

end AustrianLawLean.ZPO.Zeugnisverweigerung321
