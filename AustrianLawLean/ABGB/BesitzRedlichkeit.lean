import AustrianLawLean.Grundlagen.Wertung

/-!
# Besitz: Redlichkeit und Unredlichkeit (§§ 326, 327, 328, 337 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Besitze“: § 326 (`NOR12018052`), § 327 (`NOR12018053`), § 328 (`NOR12018054`), § 337 (`NOR12018063`). Der Wortlaut ist seit dem Inkrafttreten am 1. Jänner 1812 unverändert. Titel und Vermutung des Titels (§§ 317 bis 325) stehen im Modul `BesitzTitel`, die Rechte und Pflichten des redlichen und des unredlichen Besitzers (§§ 329 bis 336, 338) in `BesitzerRechte`; beide gehören zum selben Paket und werden nur im Text erwähnt (kein `import`).

Zitate:
* **§ 326 ABGB:** „Wer aus wahrscheinlichen Gründen die Sache, die er besitzt, für die seinige hält, ist ein redlicher Besitzer. Ein unredlicher Besitzer, ist derjenige, welcher weiß oder aus den Umständen vermuthen muß, daß die in seinem Besitze befindliche Sache einem Andern zugehöre. Aus Irrthum in Thatsachen oder aus Unwissenheit der gesetzlichen Vorschriften kann man ein unrechtmäßiger (§. 316) und doch ein redlicher Besitzer seyn.“
* **§ 327 ABGB:** „Besitzt eine Person die Sache selbst, eine andere aber das Recht auf alle oder auf einige Nutzungen dieser Sache; so kann eine und dieselbe Person, wenn sie die Gränzen ihres Rechtes überschreitet, in verschiedenen Rücksichten ein redlicher und unredlicher, ein rechtmäßiger und unrechtmäßiger Besitzer seyn.“
* **§ 328 ABGB:** „Die Redlichkeit oder Unredlichkeit des Besitzes muß im Falle eines Rechtsstreites durch richterlichen Ausspruch entschieden werden. Im Zweifel ist die Vermuthung für die Redlichkeit des Besitzes.“
* **§ 337 ABGB:** „Der Besitz einer Gemeinde wird nach der Redlichkeit oder Unredlichkeit der im Nahmen der Mitglieder handelnden Machthaber beurtheilet. Immer müssen jedoch die unredlichen sowohl den redlichen Mitgliedern, als dem Eigenthümer den Schaden ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 326 (56 Treffer, die ersten zehn gelesen, **die übrigen 46 nicht gelesen**), § 327 (0 Treffer), § 328 (11 Treffer, die ersten zehn gelesen, **einer nicht gelesen**), § 337 (4 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Viele Rechtssätze zu § 326 sprechen vom guten Glauben bei der Ersitzung (§§ 1460 ff, Module `Ersitzung…`); sie sind hier nur mit diesem Anwendungsbereich zitiert. Was nur die Beweislast oder die Rückabwicklung (§§ 329 ff) betrifft, steht in den Modulen dazu. Rechtssätze im Wortlaut:
* **§ 326, OGH RS0010137** (zuletzt 9Ob41/26h; `ECLI:AT:OGH0002:1975:RS0010137`): »Ein Rechtsbesitzer ist redlich, wenn er glauben kann, dass ihm die Ausübung des Rechtes zusteht.« **RS0010172** (zuletzt 9Ob41/26h): »Redlichkeit verlangt nicht den Glauben, Eigentümer zu sein, sondern nur den Glauben an einen gültigen Titel, also an die rechtmäßige Zugehörigkeit des Sache im weiteren Sinn, im Gegensatz zum unredlichen Besitzer, der vermuten muss, dass die Sache einem anderen gehört.«
* **§ 326, OGH RS0010189** (zuletzt 9Ob41/26h; `ECLI:AT:OGH0002:1957:RS0010189`): »Auch leichte Fahrlässigkeit in der Beurteilung der Frage, ob der Besitzerwerb in fremde Rechte eingreife, schließt den guten Glauben aus; aber auch Zweifel an der Rechtmäßigkeit des Besitzwerbers zerstören ihn und nur entschuldbarer Irrtum vermag ihn zu sichern.« **RS0010184** (zuletzt 9Ob41/26h; `ECLI:AT:OGH0002:1974:RS0010184`): »Der für die Ersitzung erforderliche gute Glauben fällt weg, wenn der Besitzer entweder positiv Kenntnis erlangt, dass sein Besitz nicht rechtmäßig ist, oder wenn er zumindest solche Umstände erfährt, die zu Zweifeln an der Rechtmäßigkeit eines Besitzes Anlass geben.« **RS0010175**: »Die Ersitzung erfordert, dass der gute Glaube des Besitzers nicht nur beim Besitzerwerb, sondern während der ganzen Ersitzungszeit vorhanden ist.« **RS0034103**: »Die Ersitzung wird nicht nur durch Klage sondern ua auch durch nachträgliche Schlechtgläubigkeit unterbrochen […].«
* **§ 326, OGH RS0102112** (`ECLI:AT:OGH0002:1996:RS0102112`, zu § 326 B, § 865, § 1437): »Bei einem Geschäftsunfähigen kommt eine Unredlichkeit des Geschäftsunfähigen mangels einer Fähigkeit zur vernünftigen Motivation seiner Handlungen nicht in Frage, wohl aber eine solche seines Sachwalters.« **RS0010174**: »Das Erfordernis der Redlichkeit desjenigen, zu dessen Gunsten ersessen wird, gilt sowohl für den Fall der Stellvertretung oder des Gehilfen als auch für den Erwerb durch Besitzmittler.« (nicht modelliert). **RS0010168**: »Das Gericht muss in jedem Einzelfall nach freiem, pflichtgemäßen Ermessen prüfen, welche Anforderungen an die Sorgfalt des Erwerbers einer beweglichen Sache zu stellen sind, um das Vorliegen einer groben Fahrlässigkeit beurteilen zu können.« **RS0010229** (vorläufig gezahlter Betrag nach § 61 ASGG): nicht verwertet.
* **§ 328, OGH RS0010185** (zuletzt 9Ob41/26h; `ECLI:AT:OGH0002:1964:RS0010185`): »Die Redlichkeit des Besitzes, die auch bei langer Ersitzung erforderlich ist, hat nicht der Besitzer zu beweisen, sondern der Gegner muss die Unredlichkeit nachweisen.« **RS0010186** (`ECLI:AT:OGH0002:1953:RS0010186`): »Gemäß § 328 ABGB streitet die Vermutung für die Redlichkeit des Besitzes; die Unredlichkeit hat der Kläger zu beweisen.« **RS0010187**: »Die Beweislast für die Unredlichkeit und Unechtheit des Besitzes an einer Dienstbarkeit trifft den Grundeigentümer.« **RS0002942**: »Da aber im Zweifel die Vermutung für die Redlichkeit des Besitzes streitet, enthebt dies den Erwerber des Nachweises seines guten Glaubens und bürdet die Beweislast diesbezüglich demjenigen auf, der aus der Unredlichkeit Rechte für sich ableiten will.« **RS0010173**: »Beruft sich der Eigentümer einer Liegenschaft dem Rechtsbesitzer einer Dienstbarkeit gegenüber auf die Lastenfreiheit seines Grundstückes, kommt mit dieser Mitteilung die Redlichkeit des sich auf keinen Titel stützenden Ersitzungsbesitzer in Wegfall […].« **RS0010182** (Rückforderung eines zu Unrecht ausgezahlten Dienstbezugs): »Der einen zu Unrecht ausgezahlten Dienstbezug rückfordernde Dienstgeber hat die Unredlichkeit des Dienstnehmers zu beweisen.« **RS0041395** (Inhaberpapier) und **RS0110970** (Orderscheck) sowie **RS0010183** (§ 1237): nicht verwertet.
* **§ 337, OGH RS0010298** (`ECLI:AT:OGH0002:1977:RS0010298`, zu §§ 337, 479, 1460, 1463, 1477): »Zur Ersitzung der Dienstbarkeit der Skiabfahrt zu Gunsten einer Gemeinde ist der gute Glaube der Machthaber der Gemeinde (§ 337 ABGB) während der gesamten Ersitzungszeit erforderlich.« **RS0133525**: eine Weggemeinschaft nach dem Tiroler Straßengesetz besitzt Rechtsfähigkeit zum Erwerb einer Dienstbarkeit durch Ersitzung (nicht modelliert). **RS0010174** (siehe oben).
* **§ 327:** keine Rechtssätze zur Norm gefunden.

## Spannungen

### Zweifel und leichte Fahrlässigkeit zerstören den guten Glauben, auch wenn der Wortlaut nur Wissen und „vermuthen muß“ nennt
**Art:** Einschränkung

**Wortlaut:** § 326 Satz 2 „Ein unredlicher Besitzer, ist derjenige, welcher weiß oder aus den Umständen vermuthen muß, daß die in seinem Besitze befindliche Sache einem Andern zugehöre.“ (`NOR12018052`)

**Rechtsprechung:** OGH RS0010189: »Auch leichte Fahrlässigkeit in der Beurteilung der Frage, ob der Besitzerwerb in fremde Rechte eingreife, schließt den guten Glauben aus; aber auch Zweifel an der Rechtmäßigkeit des Besitzwerbers zerstören ihn […].« RS0010184: Der gute Glaube für die Ersitzung fällt weg, wenn der Besitzer »solche Umstände erfährt, die zu Zweifeln an der Rechtmäßigkeit eines Besitzes Anlass geben«.

**Modell:** `unredlich326` hat zwei Lesarten (`Lesart`): `wortlaut` (Wissen oder Muss-Vermuten) und `rechtsprechung` (zusätzlich Zweifel erregende Umstände oder leichte Fahrlässigkeit). Sie gehen genau dann auseinander, wenn der Besitzer nichts weiß, nicht feststeht, dass er vermuten muss, und Zweifel oder leichte Fahrlässigkeit vorliegen (`lesarten_weichen_ab_gdw`, `beispiel_zweifel`). Die zitierten Rechtssätze sprechen vom guten Glauben bei der Ersitzung (§ 326 A); dass dasselbe für die Rechte und Pflichten des redlichen Besitzers (§§ 329 ff) gilt, sagen sie nicht und das Modell entscheidet es nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 326 Satz 1 verlangt, dass jemand die Sache „für die seinige“ hält; RS0010172 verlangt »nicht den Glauben, Eigentümer zu sein, sondern nur den Glauben an einen gültigen Titel«. Das Modell nimmt haeltFuerSeine als Wertung des Falles und entscheidet nicht, wie weit „seinige“ reicht.
* § 326 Satz 1 („redlich“) und Satz 2 („unredlich“) sind nicht lückenlos: Wer weder aus wahrscheinlichen Gründen die Sache für seine hält noch weiß oder vermuten muss, ist nach dem Wortlaut keines von beiden (`weder_noch`). § 328 Satz 2 schließt die Lücke nur durch die Vermutung im Zweifel.
* § 328 Satz 2 „Im Zweifel“ meint nach RS0010186 und RS0002942 die Beweislage (der Gegner beweist die Unredlichkeit). Der Zweifel des Besitzers an der Rechtmäßigkeit (RS0010184) ist etwas anderes; das Modell trennt beide (`redlichkeit328` gegen `unredlich326`).
* § 337 Satz 1 sagt nicht, wie die Redlichkeit mehrerer Machthaber zusammenwirkt (alle oder einer genügt); das Modell hat zwei Lesarten (`LesartMachthaber`, `lesarten_machthaber_weichen_ab`). RS0010298 verlangt den guten Glauben „der Machthaber“ während der gesamten Ersitzungszeit, entscheidet die Frage aber nicht.
* § 337 Satz 2 „die unredlichen“ nennt kein Hauptwort: Es können die unredlichen Machthaber oder die unredlichen Mitglieder gemeint sein; das Modell führt beide Kreise (`Schuldnerkreis`, `schuldner_kreise_weichen_ab`).
* RS0102112 setzt bei einem Geschäftsunfähigen die Unredlichkeit des Sachwalters an die Stelle seiner eigenen; im Wortlaut des § 326 steht davon nichts (Ergänzung durch die Rechtsprechung; `massgeblichePerson`). Der Rechtssatz nennt den „Sachwalter“; dem heutigen Wortlaut des ABGB entspricht die gerichtliche Erwachsenenvertretung. Ob das dasselbe trägt, ist nicht nachgelesen.

## Befunde

* **§ 326 (`unredlich326`, `redlich326`, `kenntnis_macht_unredlich`, `nie_beides`, `weder_noch`, `lesarten_weichen_ab_gdw`, `rechtsprechung_enger`):** Wer weiß, ist in jeder Lesart unredlich; kein Besitzer ist zugleich redlich und unredlich; es gibt Besitzer, die keines von beiden sind; die Rechtsprechung (Zweifel, leichte Fahrlässigkeit) ist enger als der Wortlaut.
* **§ 327 (`rechtmaessig327`, `redlich327`, `gespalten_bei_ueberschreitung`, `nicht_gespalten_ohne_ueberschreitung`):** Wer die Grenzen seines Rechts überschreitet, kann innerhalb des Rechts rechtmäßig und redlich, in der Überschreitung unrechtmäßig und unredlich sein; ohne Überschreitung gibt es keine Aufspaltung.
* **§ 328 (`redlichkeit328`, `ausspruch_geht_vor`, `zweifel_vermutet_redlich`, `ohne_ausspruch_ohne_zweifel_offen`):** Der richterliche Ausspruch entscheidet; ohne Ausspruch gilt im Zweifel die Redlichkeit.
* **§ 337 (`redlichGemeinde`, `schuldner337`, `lesarten_machthaber_weichen_ab`, `unredlicher_machthaber_schuldner_in_beiden`, `redlicher_nicht_schuldner`, `schuldner_kreise_weichen_ab`):** Die Redlichkeit der Gemeinde richtet sich nach der der Machthaber (zwei Lesarten bei mehreren); der Schaden wird von den Unredlichen ersetzt, je nach Lesart sind das die unredlichen Machthaber oder alle unredlichen Mitglieder.

**Annahmen:** Tatsachen (Wissen, Zweifel erregende Umstände, leichte Fahrlässigkeit, Überschreitung der Grenzen, Machthaber- oder Mitgliedschaft) sind Pflichtfelder ohne Voreinstellung; Wertungen sind `Wertung` (`haeltFuerSeine`, `muessteVermuten`, Redlichkeit der einzelnen Machthaber). Das Modell rechnet nach Kleene (`Wertung.und`, `Wertung.oder`): Steht ein Grund der Unredlichkeit fest, ist das Ergebnis `ja`, auch wenn andere Wertungen offen sind. Der Zeitpunkt der Redlichkeit (bei Erwerb oder während der ganzen Besitzzeit, RS0010175) ist nicht modelliert.

## Nicht modelliert

* Die Folgen der Redlichkeit (Verbrauch, Früchte, Aufwand, Klage) in `BesitzerRechte`; die Ersitzung und die Redlichkeit während der ganzen Ersitzungszeit (Module `Ersitzung…`); der Erwerb im guten Glauben vom Nichteigentümer (§§ 367, 368 in `Eigentum`).
* § 316 (unrechtmäßiger Besitz) und die Begriffe „wahrscheinliche Gründe“ und „Umstände“ selbst; die Beweisführung und der richterliche Ausspruch als Verfahren (§ 328).
* Die Redlichkeit bei Stellvertretung und Besitzmittlung (RS0010174), die Sorgfaltsanforderungen beim Erwerb beweglicher Sachen (RS0010168), Sonderfälle zu Wertpapieren (RS0041395, RS0110970) und Dienstverhältnissen (RS0010182).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 326, 327, 328, 337 ABGB, OGH RS0010189, RS0010184, RS0010185, RS0010298 | `kenntnis_macht_unredlich`, `nie_beides`, `weder_noch`, `lesarten_weichen_ab_gdw`, `gespalten_bei_ueberschreitung`, `lesarten_machthaber_weichen_ab`

namespace AustrianLawLean.ABGB.BesitzRedlichkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 326: Redlicher und unredlicher Besitzer -/

/-- Die Lesarten zum Maßstab der Unredlichkeit (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut des § 326 Satz 2: Wer weiß oder aus den Umständen vermuten muss, dass die Sache einem Anderen gehört. -/
  | wortlaut
  /-- RS0010189, RS0010184: Auch Umstände, die zu Zweifeln an der Rechtmäßigkeit Anlass geben, und leichte Fahrlässigkeit zerstören den guten Glauben. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 326 Satz 2: Unredlicher Besitzer ist, wer weiß (`weiss`) oder aus den Umständen vermuten muss (`muessteVermuten`, Wertung), dass die Sache einem Anderen gehört. Nach der Lesart `rechtsprechung` machen auch Zweifel erregende Umstände (`zweifel`) und leichte Fahrlässigkeit (`leichteFahrlaessigkeit`) unredlich. -/
def unredlich326 (l : Lesart) (weiss : Bool) (muessteVermuten : Wertung) (zweifel leichteFahrlaessigkeit : Bool) : Wertung :=
  oder (ofBool weiss)
    (oder muessteVermuten
      (match l with
       | .wortlaut => nein
       | .rechtsprechung => ofBool (zweifel || leichteFahrlaessigkeit)))

/-- § 326 Satz 1: Redlicher Besitzer ist, wer aus wahrscheinlichen Gründen die Sache für die seinige hält (`haeltFuerSeine`, Wertung), solange nicht feststeht, dass er unredlich ist. -/
def redlich326 (l : Lesart) (haeltFuerSeine : Wertung) (weiss : Bool) (muessteVermuten : Wertung) (zweifel leichteFahrlaessigkeit : Bool) : Wertung :=
  und haeltFuerSeine (nicht (unredlich326 l weiss muessteVermuten zweifel leichteFahrlaessigkeit))

/-- **Befund (§ 326 Satz 2):** Wer weiß, dass die Sache einem Anderen gehört, ist in jeder Lesart unredlich, was immer sonst offen ist. -/
theorem kenntnis_macht_unredlich (l : Lesart) (m : Wertung) (z f : Bool) : unredlich326 l true m z f = ja := by
  cases l <;> cases m <;> cases z <;> cases f <;> rfl

/-- **Befund (§ 326 Sätze 1 und 2):** Kein Besitzer ist zugleich redlich und unredlich (in keiner Lesart und bei keiner Belegung der Wertungen). -/
theorem nie_beides (l : Lesart) (h : Wertung) (w : Bool) (m : Wertung) (z f : Bool) :
    ¬ (redlich326 l h w m z f = ja ∧ unredlich326 l w m z f = ja) := by
  cases l <;> cases h <;> cases w <;> cases m <;> cases z <;> cases f <;> decide

/-- **Befund (Lücke zwischen den Sätzen 1 und 2):** Wer die Sache nicht aus wahrscheinlichen Gründen für die seinige hält, aber auch nichts weiß und nicht vermuten muss, ist weder redlich noch unredlich. -/
theorem weder_noch :
    redlich326 .wortlaut nein false nein false false = nein ∧ unredlich326 .wortlaut false nein false false = nein := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 326 Satz 2):** Die Lesarten gehen genau dann auseinander, wenn der Besitzer nichts weiß, nicht feststeht, dass er vermuten muss, und Zweifel erregende Umstände oder leichte Fahrlässigkeit vorliegen. -/
theorem lesarten_weichen_ab_gdw (w : Bool) (m : Wertung) (z f : Bool) :
    unredlich326 .wortlaut w m z f ≠ unredlich326 .rechtsprechung w m z f ↔ (w = false ∧ m ≠ ja ∧ (z = true ∨ f = true)) := by
  cases w <;> cases m <;> cases z <;> cases f <;> decide

/-- **Befund (Spannung zu § 326 Satz 2):** Ein Besitzer, der nichts weiß und dem ein Verdacht erregender Umstand bekannt wird (`m = nein`: es steht fest, dass er nicht vermuten muss), ist nach dem Wortlaut nicht unredlich, nach der Rechtsprechung unredlich. -/
theorem beispiel_zweifel :
    unredlich326 .wortlaut false nein true false = nein ∧ unredlich326 .rechtsprechung false nein true false = ja := ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 326 Satz 2):** Die Rechtsprechung ist enger als der Wortlaut: Wer nach dem Wortlaut unredlich ist, ist es auch nach der Rechtsprechung. -/
theorem rechtsprechung_enger (w : Bool) (m : Wertung) (z f : Bool)
    (h : unredlich326 .wortlaut w m z f = ja) : unredlich326 .rechtsprechung w m z f = ja := by
  cases w <;> cases m <;> cases z <;> cases f <;> simp_all [unredlich326, oder, ofBool]

/-- Wessen Redlichkeit maßgeblich ist (RS0102112 zu § 326 B, Ergänzung): bei einem Geschäftsunfähigen die seines gesetzlichen Vertreters, sonst die des Besitzers. -/
inductive Massgeblich where
  /-- Die Redlichkeit des Besitzers selbst. -/
  | besitzer
  /-- Die Redlichkeit des Sachwalters (heute: des gerichtlichen Erwachsenenvertreters, nicht nachgelesen). -/
  | vertreter
  deriving DecidableEq, Repr

/-- RS0102112: Bei einem Geschäftsunfähigen kommt dessen eigene Unredlichkeit nicht in Frage, wohl aber die seines Vertreters. -/
def massgeblichePerson (geschaeftsunfaehig : Bool) : Massgeblich :=
  if geschaeftsunfaehig then .vertreter else .besitzer

/-- **Befund (RS0102112):** Bei Geschäftsunfähigkeit entscheidet die Redlichkeit des Vertreters, sonst die des Besitzers. -/
theorem massgeblich_beispiele : massgeblichePerson true = .vertreter ∧ massgeblichePerson false = .besitzer := ⟨rfl, rfl⟩

/-! ## § 327: Rechtmäßig und redlich in verschiedenen Rücksichten -/

/-- Die Rücksicht, in der der Besitz der Sache beurteilt wird (§ 327): innerhalb des Nutzungsrechts oder in der Überschreitung. -/
inductive Ruecksicht where
  /-- Innerhalb der Grenzen des Rechts. -/
  | innerhalbDesRechts
  /-- In der Überschreitung der Grenzen des Rechts. -/
  | ueberschreitung
  deriving DecidableEq, Repr

/-- § 327: Ist der Besitz in der Rücksicht rechtmäßig? Innerhalb der Grenzen immer; in der Überschreitung genau dann, wenn nichts überschritten wird. -/
def rechtmaessig327 (r : Ruecksicht) (ueberschreitetGrenzen : Bool) : Bool :=
  match r with
  | .innerhalbDesRechts => true
  | .ueberschreitung => !ueberschreitetGrenzen

/-- § 327: Ist der Besitz in der Rücksicht redlich? Innerhalb der Grenzen immer; in der Überschreitung nur, wenn nichts überschritten wird oder der Besitzer sich (aus wahrscheinlichen Gründen) für befugt hält (`haeltFuerBefugt`). -/
def redlich327 (r : Ruecksicht) (ueberschreitetGrenzen : Bool) (haeltFuerBefugt : Wertung) : Wertung :=
  match r with
  | .innerhalbDesRechts => ja
  | .ueberschreitung => if ueberschreitetGrenzen then haeltFuerBefugt else ja

/-- **Befund (§ 327):** Überschreitet der Besitzer die Grenzen seines Rechts und hält er sich nicht für befugt, ist er innerhalb des Rechts redlich und rechtmäßig, in der Überschreitung aber unredlich und unrechtmäßig. -/
theorem gespalten_bei_ueberschreitung :
    rechtmaessig327 .innerhalbDesRechts true = true ∧ rechtmaessig327 .ueberschreitung true = false ∧
    redlich327 .innerhalbDesRechts true nein = ja ∧ redlich327 .ueberschreitung true nein = nein := ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (§ 327, Gegenprobe):** Wird nichts überschritten, fällt der Besitz in beiden Rücksichten gleich aus (rechtmäßig und redlich). -/
theorem nicht_gespalten_ohne_ueberschreitung (h : Wertung) :
    rechtmaessig327 .innerhalbDesRechts false = rechtmaessig327 .ueberschreitung false ∧
    redlich327 .innerhalbDesRechts false h = redlich327 .ueberschreitung false h := ⟨rfl, rfl⟩

/-! ## § 328: Entscheidung und Vermutung -/

/-- § 328: Die Redlichkeit im Rechtsstreit. `ausspruch`: der richterliche Ausspruch (`some true`: redlich, `some false`: unredlich). Ohne Ausspruch gilt „im Zweifel“ (`zweifel`) die Vermutung der Redlichkeit; ohne Ausspruch und ohne Zweifel regelt § 328 nichts (`offen`). -/
def redlichkeit328 (ausspruch : Option Bool) (zweifel : Bool) : Wertung :=
  match ausspruch with
  | some b => ofBool b
  | none => if zweifel then ja else offen

/-- **Befund (§ 328 Satz 1):** Der richterliche Ausspruch entscheidet, auch gegen die Vermutung. -/
theorem ausspruch_geht_vor (b z : Bool) : redlichkeit328 (some b) z = ofBool b := rfl

/-- **Befund (§ 328 Satz 2):** Ohne Ausspruch spricht im Zweifel die Vermutung für die Redlichkeit. -/
theorem zweifel_vermutet_redlich : redlichkeit328 none true = ja := rfl

/-- **Befund (§ 328, Lücke):** Ohne Ausspruch und ohne Zweifel sagt § 328 nichts. -/
theorem ohne_ausspruch_ohne_zweifel_offen : redlichkeit328 none false = offen := rfl

/-! ## § 337: Besitz einer Gemeinde -/

/-- Die Lesarten zur Redlichkeit der Gemeinde bei mehreren Machthabern (siehe Wortlautfragen im Dateikopf). -/
inductive LesartMachthaber where
  /-- Die Gemeinde ist redlich, wenn alle Machthaber redlich sind. -/
  | alle
  /-- Die Gemeinde ist redlich, wenn mindestens ein Machthaber redlich ist. -/
  | einer
  deriving DecidableEq, Repr

/-- § 337 Satz 1: Die Redlichkeit des Besitzes der Gemeinde nach der Redlichkeit der im Namen der Mitglieder handelnden Machthaber (`m` und `ms`: mindestens ein Machthaber). -/
def redlichGemeinde (l : LesartMachthaber) (m : Wertung) (ms : List Wertung) : Wertung :=
  match l with
  | .alle => ms.foldl und m
  | .einer => ms.foldl oder m

/-- **Befund (§ 337 Satz 1):** Bei einem redlichen und einem unredlichen Machthaber gehen die Lesarten auseinander: `alle` gibt `nein`, `einer` gibt `ja`. -/
theorem lesarten_machthaber_weichen_ab :
    redlichGemeinde .alle ja [nein] = nein ∧ redlichGemeinde .einer ja [nein] = ja := ⟨rfl, rfl⟩

/-- **Befund (§ 337 Satz 1):** Bei nur einem Machthaber fallen beide Lesarten zusammen. -/
theorem ein_machthaber_gleich (m : Wertung) : redlichGemeinde .alle m [] = redlichGemeinde .einer m [] := rfl

/-- Die Lesarten zum Kreis der Ersatzpflichtigen in § 337 Satz 2 („die unredlichen“). -/
inductive Schuldnerkreis where
  /-- Die unredlichen Machthaber. -/
  | machthaber
  /-- Die unredlichen Mitglieder (auch ohne Machthaber zu sein). -/
  | mitglieder
  deriving DecidableEq, Repr

/-- § 337 Satz 2: Ist die Person (Machthaber oder Mitglied) zum Schadenersatz an die redlichen Mitglieder und den Eigentümer verpflichtet? Sie muss unredlich sein und zum Kreis der Lesart gehören. -/
def schuldner337 (k : Schuldnerkreis) (istMachthaber istMitglied : Bool) (unredlich : Wertung) : Wertung :=
  und (ofBool (match k with | .machthaber => istMachthaber | .mitglieder => istMitglied)) unredlich

/-- **Befund (§ 337 Satz 2):** Ein unredlicher Machthaber, der zugleich Mitglied ist, ist in beiden Lesarten ersatzpflichtig. -/
theorem unredlicher_machthaber_schuldner_in_beiden (k : Schuldnerkreis) :
    schuldner337 k true true ja = ja := by
  cases k <;> rfl

/-- **Befund (§ 337 Satz 2):** Ein redlicher Machthaber oder ein redliches Mitglied ist in keiner Lesart ersatzpflichtig. -/
theorem redlicher_nicht_schuldner (k : Schuldnerkreis) (m g : Bool) :
    schuldner337 k m g nein = nein := by
  cases k <;> cases m <;> cases g <;> rfl

/-- **Befund (§ 337 Satz 2):** Ein unredliches Mitglied, das nicht Machthaber ist, haftet nur nach der Lesart `mitglieder`. -/
theorem schuldner_kreise_weichen_ab :
    schuldner337 .machthaber false true ja = nein ∧ schuldner337 .mitglieder false true ja = ja := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.BesitzRedlichkeit
