import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Rechtsmittelgerichte und Form der Entscheidungen (§§ 33, 34, 35 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 33 (`NOR40263194`), § 34 (`NOR40050493`), § 35 (`NOR40189432`).

Das Modul rechnet, **welches Gericht** über ein Rechtsmittel entscheidet (Landesgericht, Oberlandesgericht oder Oberster Gerichtshof, mit Einzelrichter oder Senat von drei Richtern, soweit der Text es sagt: `Rechtsmittelsache`, `berufungsgericht`, `rechtsmittelgericht`), **wer einen Kompetenzkonflikt entscheidet** (das gemeinsam übergeordnete Gericht nach dem Sitz der Gerichte: `Gerichtssitz`, `gemeinsamUebergeordnet`), **ob eine Beschwerde zulässig ist** (`beschwerdeZulaessig`) und **in welcher Form** ein Gericht entscheidet (Urteil, Beschluss, Verfügung: § 35). Die Aufgaben des Landesgerichts nach § 31 Abs 5 und 6 stehen in `StPO.SachlicheZustaendigkeit` (`Landesgerichtsaufgabe`).

Zitate:
* **§ 33 StPO:**
  * § 33 Abs 1 Satz 1: „Dem Oberlandesgericht obliegt die Entscheidung“
  * § 33 Abs 1 Z 1: „über Rechtsmittel und Rechtsbehelfe gegen Entscheidungen des Landesgerichts als Einzelrichter (§ 31 Abs. 1 und 4),“
  * § 33 Abs 1 Z 2: „über Berufungen gegen Urteile des Landesgerichts als Geschworenen- oder Schöffengericht,“
  * § 33 Abs 1 Z 4: „über den Einspruch gegen die Anklageschrift (§ 212),“
  * § 33 Abs 1 Z 5: „über Kompetenzkonflikte und Delegierungen (§§ 38 und 39) und“
  * § 33 Abs 1 Z 6: „in Fällen, in denen es auf Grund besonderer Vorschriften zuständig ist.“
  * § 33 Abs 2 Satz 1: „Der Einzelrichter des Oberlandesgerichts entscheidet über Beschwerden gegen Entscheidungen über den Pauschalkostenbeitrag gemäß § 196 Abs. 2, über den Betrag zu den Kosten der Verteidigung im Ermittlungsverfahren gemäß § 196a, über die Kosten des Strafverfahrens nach dem 18. Hauptstück und über die Bestimmung der Gebühren der Sachverständigen und Dolmetscher nach dem GebAG.“
  * § 33 Abs 2 Satz 2: „In den übrigen Fällen entscheidet das Oberlandesgericht durch einen Senat von drei Richtern.“
* **§ 34 StPO:**
  * § 34 Abs 1 Satz 1: „Dem Obersten Gerichtshof obliegt die Entscheidung“
  * § 34 Abs 1 Z 1: „über Nichtigkeitsbeschwerden und nach Maßgabe der §§ 296, 344, 427 Abs. 3 letzter Satz mit ihnen verbundene Berufungen und über Einsprüche gegen Urteile des Landesgerichts als Geschworenen- oder Schöffengericht,“
  * § 34 Abs 1 Z 2: „über Nichtigkeitsbeschwerden zur Wahrung des Gesetzes (§§ 23, 292), außerordentliche Wiederaufnahmen (§ 362) und Anträge auf Erneuerung des Verfahrens (§ 363a),“
  * § 34 Abs 1 Z 3: „über Beschwerden nach § 285b Abs. 2 und über Beschwerden wegen Verletzung des Grundrechtes auf persönliche Freiheit nach dem Grundrechtsbeschwerde-Gesetz, BGBl. Nr. 864/1992,“
  * § 34 Abs 1 Z 4: „über Verweisungen (§ 334 Abs. 2),“
  * § 34 Abs 1 Z 5: „über Kompetenzkonflikte und Delegierungen (§§ 38 und 39) und“
  * § 34 Abs 1 Z 6: „in Fällen, in denen er auf Grund besonderer Vorschriften zuständig ist.“
  * § 34 Abs 2: „Im Übrigen bleiben die Bestimmungen des Bundesgesetzes über den Obersten Gerichtshof, BGBl. Nr. 328/1968, unberührt.“
* **§ 35 StPO:**
  * § 35 Abs 1 Satz 1: „Mit Urteil entscheiden die Gerichte im Haupt- und Rechtsmittelverfahren über Schuld, Strafe und privatrechtliche Ansprüche, über ein Verfahrenshindernis oder eine fehlende Prozessvoraussetzung, über die Anordnung freiheitsentziehender Maßnahmen, über selbstständige Anträge nach § 441, über die im § 445 genannten vermögensrechtlichen Anordnungen und über ihre Unzuständigkeit nach den §§ 261 und 488 Abs. 3.“
  * § 35 Abs 1 Satz 2: „Soweit im Einzelnen nichts anderes bestimmt wird, sind Urteile nach öffentlicher mündlicher Verhandlung zu verkünden und auszufertigen.“
  * § 35 Abs 2: „Im Übrigen entscheiden die Gerichte mit Beschluss (§ 86), soweit sie nicht bloß eine auf den Fortgang des Verfahrens oder die Bekanntmachung einer gerichtlichen Entscheidung gerichtete Verfügung erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 33: 100 Treffer, § 34: 24, § 35: 30; die ersten zehn je Paragraph gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: § 33 RS0092039, RS0117731, RS0096534, RS0120232, RS0096136, RS0117846, RS0096224, RS0096557, RS0120220 (alle betreffen die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes und die Beschwerde nach der Zählung vor dem Strafprozessreformgesetz, nicht den heutigen § 33); § 34 RS0120128, RS0120233, RS0119781, RS0090571, RS0097010 (Begriff der Tat und Verfolgungsverzicht nach der früheren Fassung des § 34), RS0129433 (Ordnungsstrafe des Oberlandesgerichts: Beispiel zu RS0124936, hier nicht eigens gerechnet), RS0124915 (Übersicht ohne eigenen Satz); § 34 RS0127579 (zu § 37 Abs 1, siehe `StPO.OertlicheZustaendigkeit`); § 35 RS0126648 (Rechtsfehler von Entscheidungen, Nichtigkeitsgründe), RS0097055, RS0097061 (Äußerung zur Stellungnahme der Generalprokuratur, Rechtsmittelverfahren), RS0095298, RS0119850 (Begründung von Beschlüssen im Diversionsverfahren), RS0125616 (Anmeldung von Rechtsmitteln).

* **OGH RS0124936** (`ECLI:AT:OGH0002:2009:RS0124936`): »Den dazu Legitimierten steht Beschwerde gegen jeden Beschluss des Bezirksgerichts an das Landesgericht und jeden nicht als Rechtsmittelgericht gefassten Beschluss des Landesgerichts an das Oberlandesgericht zu. Beschwerden an den Obersten Gerichtshof sind nur nach Maßgabe ausdrücklicher ges Anordnung zulässig« und »Soweit kein Rechtsmittelgericht - maW kein gesetzlicher Richter - besteht, ist daher auch keine Beschwerde zulässig.« Der Rechtssatz zählt die Rechtsmittelgerichte nach der Zählung des § 31 Abs 5 Z 1 auf; im geltenden Wortlaut steht das Landesgericht als Rechtsmittelgericht in § 31 Abs 6 Z 1 (siehe Spannungen).
* **OGH RS0124938** (`ECLI:AT:OGH0002:2009:RS0124938`): »§ 34 Abs 1 Z 5 StPO nennt auch Kompetenzkonflikte und Delegierungen; durch den Klammerverweis auf §§ 38 und 39 StPO wird aber unmissverständlich klargestellt, dass darunter nur Entscheidungen als gemeinsam übergeordnetes Gericht im Fall eines negativen Kompetenzkonflikts (§ 38 letzter Satz StPO) und über Delegierungen an ein anderes Oberlandesgericht oder an ein Gericht im Sprengel eines anderen Oberlandesgerichts (§ 39 Abs 1 letzter Satz StPO) gemeint sind.«
* **OGH RS0130527** (`ECLI:AT:OGH0002:2016:RS0130527`): »Verbindungen und Ausscheidungen im Hauptverfahren erfolgen mittels prozessleitender Verfügung iSd § 35 Abs 2 zweiter Fall StPO.«
* **OGH RS0125707** (`ECLI:AT:OGH0002:2010:RS0125707`): »Die in § 238 Abs 1 StPO angesprochene Verfügung ist prozessleitender Natur und demnach kein Beschluss im Sinn des § 35 Abs 2 erster Fall StPO.«
* **OGH RS0130014** (`ECLI:AT:OGH0002:2015:RS0130014`): »Die Abbrechung eines Disziplinarverfahrens in sinngemäßer Anwendung des § 427 Abs 2 zweiter Satz (§ 197 Abs 1) StPO ist - ebenso wie die gerichtliche Abbrechung eines Strafverfahrens - prozessleitender Natur (§ 35 Abs 2 zweiter Fall StPO) und daher nicht mit Beschwerde bekämpfbar.«
* **OLG Linz RL0000173** (`ECLI:AT:OLG0459:2016:RL0000173`, Oberlandesgericht Linz, 8Bs65/16i; Gericht zweiter Instanz, nicht der Oberste Gerichtshof): »Eine vom Vorsitzenden des Schöffensenates zwischen Anklageeinbringung und Beginn der Hauptverhandlung getroffene Entscheidung, entgegen dem darauf abzielenden Antrag des Angeklagten eine Übersetzung von (weiteren) Aktenteilen (derzeit) nicht zu veranlassen, ist eine (bloße) prozessleitende Verfügung (iSd § 35 Abs 2 letzter Halbsatz StPO), gegen die eine Beschwerde nicht zulässig ist.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zählung des Landesgerichts als Rechtsmittelgericht:** RS0124936 nennt ‚das Landesgericht nach § 31 Abs 5 Z 1 StPO‘ als Rechtsmittelgericht für Beschwerden gegen Beschlüsse; im geltenden Wortlaut regelt § 31 Abs 5 die Beschwerden über Kosten und Gebühren (Einzelrichter) und Abs 6 Z 1 die Rechtsmittel gegen Entscheidungen des Bezirksgerichts (Senat von drei Richtern). Das Modell folgt dem Wortlaut (`Landesgerichtsaufgabe`); die Aussage des Rechtssatzes über die Instanzenfolge (Bezirksgericht → Landesgericht → Oberlandesgericht) bleibt unberührt.
* **‚Im Übrigen‘ (§ 35 Abs 2):** Die Beschlussform gilt für alles, was nicht Urteil und nicht bloße Verfügung ist; das Modell legt die Form je Gegenstand fest und lässt die Frage, ob ein bestimmter Akt Urteil, Beschluss oder Verfügung ist, durch den Gegenstand (`Gegenstand`) entscheiden. Die Einordnung eines einzelnen Aktes als prozessleitende Verfügung folgt den Rechtssätzen (`Gegenstand.verbindungOderAusscheidung`, `Gegenstand.fortgang`).
* **Besetzung des Obersten Gerichtshofs (§ 34 Abs 2):** Die Besetzung regelt das OGHG (nicht abgefragt); der Text des § 34 nennt sie nicht, daher gibt das Modell für den Obersten Gerichtshof keine Besetzung an.
* **‚Soweit … Einzelrichter des Oberlandesgerichts‘ (§ 33 Abs 2):** Satz 1 nennt die vier Beschwerdearten, Satz 2 den Senat für die übrigen Fälle; die Fälle des Satzes 1 sind abschließend gemeint (‚in den übrigen Fällen‘).

## Befunde

* **Instanzenzug (`rechtsmittelgericht_beispiele`):** Das Bezirksgericht entscheidet mit dem Landesgericht (Senat von drei Richtern) als Rechtsmittelgericht, der Einzelrichter des Landesgerichts mit dem Oberlandesgericht, bei Schöffen- und Geschworenengericht geht die Berufung an das Oberlandesgericht, die Nichtigkeitsbeschwerde an den Obersten Gerichtshof.
* **Kompetenzkonflikt (`kompetenzkonflikt_beispiele`, `bruecke_konfliktentscheider`):** Das gemeinsam übergeordnete Gericht ist das Landesgericht für Bezirksgerichte desselben Landesgerichtssprengels, sonst das Oberlandesgericht, bei verschiedenen Oberlandesgerichtssprengeln der Oberste Gerichtshof; das stimmt mit `ZustaendigkeitStaatsanwaltschaft.konfliktEntscheider` überein (RS0123445).
* **Beschwerde (`beschwerde_beispiele`):** Beschwerden an den Obersten Gerichtshof gibt es nur auf ausdrückliche gesetzliche Anordnung (RS0124936).
* **Form (`form_beispiele`):** Urteil nur im Haupt- und Rechtsmittelverfahren, Verfügung für bloße Verfahrensleitung, sonst Beschluss.

**Annahmen:** Das Landesgericht und das Bezirksgericht werden durch ihren Sprengel (Nummer des Landesgerichts, Oberlandesgericht) bestimmt; welche Nummer welchem Gericht zukommt, ist Eingabe. Die vier Oberlandesgerichte sind Wien, Graz, Linz und Innsbruck (nicht abgefragt).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

* @nicht-modelliert p34/abs2: Verweis auf das OGHG (anderes Gesetz); der Text sagt nur, dass es unberührt bleibt, ohne Voraussetzung oder Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 35 StPO, OGH RS0124936, RS0124938, RS0130527 | `rechtsmittelgericht_beispiele`, `kompetenzkonflikt_beispiele`, `bruecke_konfliktentscheider`, `beschwerde_beispiele`, `form_beispiele`

namespace AustrianLawLean.StPO.Rechtsmittelgerichte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 33 und § 34: Rechtsmittelgerichte -/

/-- Die vier Oberlandesgerichte (Sprengel). -/
inductive Oberlandesgericht where
  | wien
  | graz
  | linz
  | innsbruck
  deriving DecidableEq, Repr

/-- Wo ein Gericht liegt: Stufe (Bezirks- oder Landesgericht), Nummer des Landesgerichts, in dessen Sprengel es liegt (beim Landesgericht dessen eigene Nummer), und das Oberlandesgericht. -/
structure Gerichtssitz where
  stufe : Gerichtsstufe
  landesgericht : Nat
  oberlandesgericht : Oberlandesgericht
  deriving DecidableEq, Repr

/-- Die Ordnung eines Gerichts (Bezirksgericht 0, Landesgericht 1). Eine andere Stufe kommt als Partei eines Kompetenzkonflikts nicht vor. -/
def Gerichtssitz.ordnung (g : Gerichtssitz) : Nat :=
  match g.stufe with
  | .bezirksgericht => 0
  | _ => 1

/-- Das gemeinsam übergeordnete Gericht zweier Gerichte (§ 38 Satz 3, § 39 Abs 1, § 31 Abs 6 Z 1, § 33 Abs 1 Z 5, § 34 Abs 1 Z 5): das Landesgericht, wenn beide Bezirksgerichte im Sprengel desselben
    Landesgerichts liegen; sonst das Oberlandesgericht, wenn beide in dessen Sprengel liegen; sonst der Oberste Gerichtshof. Das gemeinsam übergeordnete Gericht steht über beiden (ein
    Landesgericht ist nicht gemeinsam übergeordnet, wenn es selbst Partei ist).
    * @key p31/abs6/z1 -/
def gemeinsamUebergeordnet (a b : Gerichtssitz) : Gerichtsstufe :=
  if a.oberlandesgericht ≠ b.oberlandesgericht then .obersterGerichtshof
  else if a.ordnung = 0 ∧ b.ordnung = 0 ∧ a.landesgericht = b.landesgericht then .landesgericht
  else .oberlandesgericht

/-- Beispiele zum gemeinsam übergeordneten Gericht: zwei Bezirksgerichte im selben Landesgerichtssprengel → Landesgericht; Bezirksgerichte in verschiedenen Landesgerichtssprengeln desselben
    Oberlandesgerichts → Oberlandesgericht; Landesgerichte desselben Oberlandesgerichts → Oberlandesgericht; verschiedene Oberlandesgerichte → Oberster Gerichtshof. -/
theorem kompetenzkonflikt_beispiele :
    gemeinsamUebergeordnet ⟨.bezirksgericht, 1, .wien⟩ ⟨.bezirksgericht, 1, .wien⟩ = .landesgericht ∧
    gemeinsamUebergeordnet ⟨.bezirksgericht, 1, .wien⟩ ⟨.bezirksgericht, 2, .wien⟩ = .oberlandesgericht ∧
    gemeinsamUebergeordnet ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .oberlandesgericht ∧
    gemeinsamUebergeordnet ⟨.bezirksgericht, 1, .wien⟩ ⟨.landesgericht, 1, .wien⟩ = .oberlandesgericht ∧
    gemeinsamUebergeordnet ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 5, .graz⟩ = .obersterGerichtshof := by
  decide

/-- **Brücke zu `ZustaendigkeitStaatsanwaltschaft.konfliktEntscheider` (RS0123445):** Im Hauptverfahren entscheidet der Oberste Gerichtshof genau dann, wenn die Gerichte in
    verschiedenen Oberlandesgerichtssprengeln liegen; sonst das gemeinsam übergeordnete Gericht (Landesgericht oder Oberlandesgericht). -/
theorem bruecke_konfliktentscheider (a b : Gerichtssitz) (v w : Bool) :
    ZustaendigkeitStaatsanwaltschaft.konfliktEntscheider .hauptverfahren v w (decide (a.oberlandesgericht ≠ b.oberlandesgericht)) =
      (if gemeinsamUebergeordnet a b = .obersterGerichtshof then some (.gericht .obersterGerichtshof) else some .gemeinsamUebergeordnetesGericht) := by
  unfold ZustaendigkeitStaatsanwaltschaft.konfliktEntscheider gemeinsamUebergeordnet
  by_cases h1 : a.ordnung = 0 ∧ b.ordnung = 0 ∧ a.landesgericht = b.landesgericht <;> by_cases h2 : a.oberlandesgericht = b.oberlandesgericht <;> simp [h1, h2]

/-- **RS0124938:** Der Oberste Gerichtshof entscheidet nach § 34 Abs 1 Z 5 nur, wenn die Gerichte in verschiedenen Oberlandesgerichtssprengeln liegen; innerhalb eines Sprengels entscheidet nach
    § 33 Abs 1 Z 5 das Oberlandesgericht und nach § 31 Abs 6 Z 1 das Landesgericht.
    * @key p33/abs1/z5
    * @key p34/abs1/z5
    * Rechtsprechung zu § 34 Abs 1 Z 5. -/
theorem kompetenzkonflikt_ogh_nur_ueber_sprengel (a b : Gerichtssitz) :
    gemeinsamUebergeordnet a b = .obersterGerichtshof ↔ a.oberlandesgericht ≠ b.oberlandesgericht := by
  unfold gemeinsamUebergeordnet
  by_cases h1 : a.ordnung = 0 ∧ b.ordnung = 0 ∧ a.landesgericht = b.landesgericht <;> by_cases h2 : a.oberlandesgericht = b.oberlandesgericht <;> simp [h1, h2]

/-- Die Sachen, für die § 31 Abs 6, § 33 und § 34 ein bestimmtes Gericht nennen (ohne Kompetenzkonflikte und Delegierungen, die vom Sitz der Gerichte abhängen). -/
inductive Rechtsmittelsache where
  /-- § 31 Abs 5 Z 1, 2: Beschwerden über Kosten und Gebühren gegen Entscheidungen des Bezirksgerichts. -/
  | beschwerdeKostenBezirksgericht
  /-- § 31 Abs 6 Z 1: Rechtsmittel und Rechtsbehelfe gegen Urteile und andere Beschlüsse des Bezirksgerichts. -/
  | rechtsmittelBezirksgericht
  /-- § 33 Abs 1 Z 1, Abs 2 Satz 2: Rechtsmittel gegen Entscheidungen des Landesgerichts als Einzelrichter. -/
  | rechtsmittelEinzelrichterLandesgericht
  /-- § 33 Abs 2 Satz 1: Beschwerden gegen Entscheidungen über den Pauschalkostenbeitrag (§ 196 Abs 2), den Betrag zu den Kosten der Verteidigung (§ 196a), die Kosten des Strafverfahrens und die Gebühren
      der Sachverständigen und Dolmetscher. -/
  | beschwerdeKostenLandesgericht
  /-- § 33 Abs 1 Z 2: Berufungen gegen Urteile des Landesgerichts als Geschworenen- oder Schöffengericht. -/
  | berufungKollegialgericht
  /-- § 33 Abs 1 Z 4: Einspruch gegen die Anklageschrift (§ 212). -/
  | einspruchGegenAnklageschrift
  /-- § 33 Abs 1 Z 6: Fälle, in denen das Oberlandesgericht auf Grund besonderer Vorschriften zuständig ist. -/
  | besondereVorschriftOberlandesgericht
  /-- § 34 Abs 1 Z 1: Nichtigkeitsbeschwerden gegen Urteile des Geschworenen- oder Schöffengerichts (und nach Maßgabe der §§ 296, 344, 427 Abs 3 letzter Satz mit ihnen verbundene Berufungen, Einsprüche gegen Urteile). -/
  | nichtigkeitsbeschwerde
  /-- § 34 Abs 1 Z 2: Nichtigkeitsbeschwerden zur Wahrung des Gesetzes, außerordentliche Wiederaufnahmen, Anträge auf Erneuerung des Verfahrens. -/
  | wahrungDesGesetzes
  /-- § 34 Abs 1 Z 3: Beschwerden nach § 285b Abs 2 und Grundrechtsbeschwerden. -/
  | grundrechtsbeschwerde
  /-- § 34 Abs 1 Z 4: Verweisungen (§ 334 Abs 2). -/
  | verweisung
  /-- § 34 Abs 1 Z 6: Fälle, in denen der Oberste Gerichtshof auf Grund besonderer Vorschriften zuständig ist. -/
  | besondereVorschriftOberster
  deriving DecidableEq, Repr

/-- § 31 Abs 5, 6, § 33 Abs 1, § 34 Abs 1: Welche Stufe entscheidet über die Sache?
    * @key p33/abs1/satz1
    * @key p33/abs1/z1
    * @key p33/abs1/z2
    * @key p33/abs1/z4
    * @key p33/abs1/z6
    * @key p34/abs1/satz1
    * @key p34/abs1/z1
    * @key p34/abs1/z2
    * @key p34/abs1/z3
    * @key p34/abs1/z4
    * @key p34/abs1/z6 -/
def Rechtsmittelsache.gericht : Rechtsmittelsache → Gerichtsstufe
  | .beschwerdeKostenBezirksgericht | .rechtsmittelBezirksgericht => .landesgericht
  | .rechtsmittelEinzelrichterLandesgericht | .beschwerdeKostenLandesgericht | .berufungKollegialgericht | .einspruchGegenAnklageschrift
  | .besondereVorschriftOberlandesgericht => .oberlandesgericht
  | .nichtigkeitsbeschwerde | .wahrungDesGesetzes | .grundrechtsbeschwerde | .verweisung | .besondereVorschriftOberster => .obersterGerichtshof

/-- § 33 Abs 2 und § 31 Abs 5, 6: Wie ist das Gericht besetzt, soweit der Text es sagt? Beim Landesgericht der Einzelrichter (Abs 5: Kosten) oder der Senat von drei Richtern (Abs 6), beim
    Oberlandesgericht der Einzelrichter für die vier Beschwerdearten des Abs 2 Satz 1, sonst der Senat von drei Richtern (Satz 2); für den Obersten Gerichtshof nennt § 34 keine Besetzung.
    * @key p33/abs2/satz1
    * @key p33/abs2/satz2 -/
def Rechtsmittelsache.besetzung : Rechtsmittelsache → Option Aufgabenbesetzung
  | .beschwerdeKostenBezirksgericht => some .einzelrichter
  | .beschwerdeKostenLandesgericht => some .einzelrichter
  | .rechtsmittelBezirksgericht => some .senatDreiRichter
  | .rechtsmittelEinzelrichterLandesgericht | .berufungKollegialgericht | .einspruchGegenAnklageschrift | .besondereVorschriftOberlandesgericht => some .senatDreiRichter
  | .nichtigkeitsbeschwerde | .wahrungDesGesetzes | .grundrechtsbeschwerde | .verweisung | .besondereVorschriftOberster => none

/-- Die Rechtsmittelgerichte der Sachen: Bezirksgericht → Landesgericht (Senat), Einzelrichter des Landesgerichts → Oberlandesgericht (Senat), Berufung gegen das Schöffen- und Geschworenengericht
    → Oberlandesgericht, Nichtigkeitsbeschwerde → Oberster Gerichtshof; die vier Beschwerdearten des Abs 2 Satz 1 entscheidet der Einzelrichter des Oberlandesgerichts. -/
theorem rechtsmittelgericht_beispiele :
    Rechtsmittelsache.gericht .rechtsmittelBezirksgericht = .landesgericht ∧ Rechtsmittelsache.besetzung .rechtsmittelBezirksgericht = some .senatDreiRichter ∧
    Rechtsmittelsache.gericht .rechtsmittelEinzelrichterLandesgericht = .oberlandesgericht ∧ Rechtsmittelsache.besetzung .rechtsmittelEinzelrichterLandesgericht = some .senatDreiRichter ∧
    Rechtsmittelsache.gericht .beschwerdeKostenLandesgericht = .oberlandesgericht ∧ Rechtsmittelsache.besetzung .beschwerdeKostenLandesgericht = some .einzelrichter ∧
    Rechtsmittelsache.gericht .berufungKollegialgericht = .oberlandesgericht ∧ Rechtsmittelsache.gericht .nichtigkeitsbeschwerde = .obersterGerichtshof ∧
    Rechtsmittelsache.besetzung .nichtigkeitsbeschwerde = none := by
  decide

/-- Der Rechtsbehelf, den die Parteien gegen das Urteil des Hauptverfahrensgerichts ergreifen. -/
inductive Rechtsmittelart where
  | berufung
  | nichtigkeitsbeschwerde
  deriving DecidableEq, Repr

/-- Welche Stufe entscheidet über das Rechtsmittel gegen das Urteil dieses Spruchkörpers? Beim Bezirksgericht das Landesgericht (§ 31 Abs 6 Z 1), beim Einzelrichter des Landesgerichts das
    Oberlandesgericht (§ 33 Abs 1 Z 1); bei Schöffen- und Geschworenengericht die Berufung das Oberlandesgericht (§ 33 Abs 1 Z 2) und die Nichtigkeitsbeschwerde der Oberste Gerichtshof (§ 34 Abs 1 Z 1).
    * @key p33/abs1/z1 -/
def rechtsmittelgericht (s : Hauptverfahrensgericht) (r : Rechtsmittelart) : Gerichtsstufe :=
  match s, r with
  | .bezirksgericht, _ => Rechtsmittelsache.gericht .rechtsmittelBezirksgericht
  | .landesgerichtEinzelrichter, _ => Rechtsmittelsache.gericht .rechtsmittelEinzelrichterLandesgericht
  | .schoeffengericht, .berufung | .geschworenengericht, .berufung => Rechtsmittelsache.gericht .berufungKollegialgericht
  | .schoeffengericht, .nichtigkeitsbeschwerde | .geschworenengericht, .nichtigkeitsbeschwerde => Rechtsmittelsache.gericht .nichtigkeitsbeschwerde

/-- Beispiele zum Instanzenzug der Urteile. -/
theorem instanzenzug_beispiele :
    rechtsmittelgericht .bezirksgericht .berufung = .landesgericht ∧ rechtsmittelgericht .landesgerichtEinzelrichter .nichtigkeitsbeschwerde = .oberlandesgericht ∧
    rechtsmittelgericht .schoeffengericht .berufung = .oberlandesgericht ∧ rechtsmittelgericht .geschworenengericht .nichtigkeitsbeschwerde = .obersterGerichtshof := by
  decide

/-- **Brücke zu § 31 Abs 5, 6 (Modul `SachlicheZustaendigkeit`):** Die Besetzung des Landesgerichts als Rechtsmittelgericht stimmt mit der Aufgabe dort überein. -/
theorem bruecke_landesgerichtsaufgaben :
    Rechtsmittelsache.besetzung .rechtsmittelBezirksgericht = some Landesgerichtsaufgabe.rechtsmittelGegenBezirksgericht.besetzung ∧
    Rechtsmittelsache.besetzung .beschwerdeKostenBezirksgericht = some Landesgerichtsaufgabe.beschwerdeKosten.besetzung := by
  decide

/-! ## RS0124936: Beschwerde -/

/-- RS0124936: Beschwerde gegen den Beschluss eines Gerichts dieser Stufe an das genannte Gericht? Gegen jeden Beschluss des Bezirksgerichts an das Landesgericht, gegen jeden nicht als
    Rechtsmittelgericht gefassten Beschluss des Landesgerichts an das Oberlandesgericht; an den Obersten Gerichtshof nur nach ausdrücklicher gesetzlicher Anordnung; sonst besteht kein Rechtsmittelgericht
    und keine Beschwerde.
    * Rechtsprechung zu § 34 Abs 1. -/
def beschwerdeZulaessig (beschlussVon : Gerichtsstufe) (alsRechtsmittelgericht : Bool) (an : Gerichtsstufe) (ausdruecklicheAnordnung : Bool) : Ausgang :=
  match beschlussVon, an with
  | _, .obersterGerichtshof => vonWertungNotwendig (Wertung.ofBool ausdruecklicheAnordnung)
  | .bezirksgericht, .landesgericht => .besteht
  | .landesgericht, .oberlandesgericht => if alsRechtsmittelgericht then .ausgeschlossen else .besteht
  | _, _ => .ausgeschlossen

/-- Beispiele zur Beschwerde. -/
theorem beschwerde_beispiele :
    beschwerdeZulaessig .bezirksgericht false .landesgericht false = .besteht ∧ beschwerdeZulaessig .landesgericht false .oberlandesgericht false = .besteht ∧
    beschwerdeZulaessig .landesgericht true .oberlandesgericht false = .ausgeschlossen ∧ beschwerdeZulaessig .oberlandesgericht false .obersterGerichtshof false = .ausgeschlossen ∧
    beschwerdeZulaessig .oberlandesgericht false .obersterGerichtshof true = .nichtGeregelt ∧ beschwerdeZulaessig .bezirksgericht false .oberlandesgericht false = .ausgeschlossen := by
  decide

/-! ## § 35: Form der Entscheidung -/

/-- Worüber das Gericht entscheidet. -/
inductive Gegenstand where
  /-- Schuld, Strafe und privatrechtliche Ansprüche. -/
  | schuldStrafePrivatrecht
  /-- Ein Verfahrenshindernis oder eine fehlende Prozessvoraussetzung. -/
  | verfahrenshindernis
  /-- Die Anordnung freiheitsentziehender Maßnahmen. -/
  | freiheitsentziehendeMassnahme
  /-- Selbstständige Anträge nach § 441. -/
  | selbststaendigerAntrag
  /-- Vermögensrechtliche Anordnungen nach § 445. -/
  | vermoegensrechtlicheAnordnung
  /-- Die Unzuständigkeit nach §§ 261 und 488 Abs 3. -/
  | unzustaendigkeit
  /-- Eine auf den Fortgang des Verfahrens gerichtete Verfügung (auch prozessleitende Entscheidung, RS0125707, RS0130014). -/
  | fortgang
  /-- Eine auf die Bekanntmachung einer gerichtlichen Entscheidung gerichtete Verfügung. -/
  | bekanntmachung
  /-- Verbindung und Ausscheidung von Verfahren (im Hauptverfahren eine prozessleitende Verfügung, RS0130527). -/
  | verbindungOderAusscheidung
  /-- Jeder andere Gegenstand. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wie ein Gericht entscheidet. -/
inductive Entscheidungsform where
  | urteil
  | beschluss
  | verfuegung
  deriving DecidableEq, Repr

/-- Die Gegenstände des § 35 Abs 1 Satz 1: Sie werden im Haupt- und Rechtsmittelverfahren mit Urteil entschieden. -/
def Gegenstand.urteilsgegenstand : Gegenstand → Bool
  | .schuldStrafePrivatrecht | .verfahrenshindernis | .freiheitsentziehendeMassnahme | .selbststaendigerAntrag | .vermoegensrechtlicheAnordnung | .unzustaendigkeit => true
  | _ => false

/-- § 35 Abs 1 Satz 1, Abs 2: Die vorgesehene Form der Entscheidung. Urteil für die Gegenstände des Abs 1 im Haupt- und Rechtsmittelverfahren (im Ermittlungsverfahren sagt der Text nichts); Verfügung für
    bloße Fortgangs- und Bekanntmachungsverfügungen und, im Hauptverfahren, für Verbindungen und Ausscheidungen (RS0130527); sonst Beschluss. `none`: der Text sagt nichts.
    * @key p35/abs1/satz1
    * @key p35/abs2 -/
def vorgeseheneForm (ab : Verfahrensabschnitt) (g : Gegenstand) : Option Entscheidungsform :=
  if g.urteilsgegenstand then
    (match ab with
     | .ermittlungsverfahren => none
     | _ => some .urteil)
  else
    match g with
    | .fortgang | .bekanntmachung => some .verfuegung
    | .verbindungOderAusscheidung => (match ab with | .hauptverfahren => some .verfuegung | _ => none)
    | _ => some .beschluss

/-- Entscheidet das Gericht in dieser Form? Die vorgesehene Form besteht, jede andere ist ausgeschlossen; sagt der Text nichts, ist es nicht geregelt. -/
def entscheidetMit (f : Entscheidungsform) (ab : Verfahrensabschnitt) (g : Gegenstand) : Ausgang :=
  match vorgeseheneForm ab g with
  | none => .nichtGeregelt
  | some f' => if f = f' then .besteht else .ausgeschlossen

/-- Beispiele zur Form: Schuld und Strafe im Hauptverfahren mit Urteil, im Ermittlungsverfahren nicht geregelt; Verbindung im Hauptverfahren Verfügung, nicht Beschluss; sonst Beschluss. -/
theorem form_beispiele :
    entscheidetMit .urteil .hauptverfahren .schuldStrafePrivatrecht = .besteht ∧ entscheidetMit .beschluss .hauptverfahren .schuldStrafePrivatrecht = .ausgeschlossen ∧
    entscheidetMit .urteil .rechtsmittelverfahren .verfahrenshindernis = .besteht ∧ entscheidetMit .urteil .ermittlungsverfahren .verfahrenshindernis = .nichtGeregelt ∧
    entscheidetMit .verfuegung .hauptverfahren .verbindungOderAusscheidung = .besteht ∧ entscheidetMit .beschluss .hauptverfahren .verbindungOderAusscheidung = .ausgeschlossen ∧
    entscheidetMit .verfuegung .ermittlungsverfahren .verbindungOderAusscheidung = .nichtGeregelt ∧
    entscheidetMit .beschluss .ermittlungsverfahren .sonstiges = .besteht ∧ entscheidetMit .verfuegung .hauptverfahren .fortgang = .besteht := by
  decide

/-- § 35 Abs 1 Satz 2: Soweit im Einzelnen nichts anderes bestimmt wird, sind Urteile nach öffentlicher mündlicher Verhandlung zu verkünden und auszufertigen. Gilt eine abweichende Bestimmung, sagt Satz 2 nichts.
    * @key p35/abs1/satz2 -/
def urteilNachVerhandlungZuVerkuenden (andereBestimmung : Bool) : Ausgang := hinreichend (!andereBestimmung)

/-- Ohne abweichende Bestimmung ist das Urteil nach der Verhandlung zu verkünden. -/
theorem urteil_verkuendung_beispiele :
    urteilNachVerhandlungZuVerkuenden false = .besteht ∧ urteilNachVerhandlungZuVerkuenden true = .nichtGeregelt := by
  decide

/-- Proben zur Ordnung der Gerichte und zum Instanzenzug: Das Bezirksgericht hat Ordnung 0, das Landesgericht 1; jede Paarung von Spruchkörper und Rechtsmittel. -/
theorem ordnung_und_instanzen_proben :
    Gerichtssitz.ordnung ⟨.bezirksgericht, 1, .wien⟩ = 0 ∧ Gerichtssitz.ordnung ⟨.landesgericht, 1, .wien⟩ = 1 ∧
    rechtsmittelgericht .bezirksgericht .nichtigkeitsbeschwerde = .landesgericht ∧ rechtsmittelgericht .landesgerichtEinzelrichter .berufung = .oberlandesgericht ∧
    rechtsmittelgericht .schoeffengericht .nichtigkeitsbeschwerde = .obersterGerichtshof ∧ rechtsmittelgericht .geschworenengericht .berufung = .oberlandesgericht := by
  decide

end AustrianLawLean.StPO.Rechtsmittelgerichte
