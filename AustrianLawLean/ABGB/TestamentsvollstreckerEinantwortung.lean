import AustrianLawLean.Grundlagen.Wertung

/-!
# Testamentsvollstrecker, Nachweis der Testamentserfüllung, Einantwortung (§§ 816, 817, 819 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Fünfzehntes Hauptstück „Von der Erbfolge“: § 816 (`NOR40173027`, ‚5. Nachweis über die Erfüllung des letzten Willens, Testamentsvollstrecker‘), § 817 (`NOR40173028`, „Nachweis der Testamentserfüllung“), § 819 (`NOR40173029`, ‚III. Einantwortung und ihre Folgen, Einantwortung‘). § 818 ist nicht Gegenstand dieses Moduls. Die Erbantrittserklärung (§§ 797 bis 805) enthält `ABGB.Erbantritt`, die Vorkehrungen vor der Einantwortung (§§ 810 bis 815) `ABGB.VerlassenschaftVorkehrungenGlaeubiger`.

Zitate:
* **§ 816 ABGB:** „Der Verstorbene kann letztwillig einen Vollstrecker seines letzten Willens ernennen. Übernimmt der Testamentsvollstrecker diese Aufgabe, so hat er entweder als Machthaber die Anordnungen des Verstorbenen selbst zu vollziehen oder deren Einhaltung zu überwachen und den säumigen Erben zur Vollziehung derselben zu veranlassen.“
* **§ 817 ABGB:** „Ist kein Testamentsvollstrecker ernannt oder nimmt dieser seine Ernennung nicht an, so hat der Erbe dem Gericht nachzuweisen, dass er den Willen des Verstorbenen möglichst erfüllt oder Sicherheit geleistet hat.“
* **§ 819 ABGB:** „Sobald die Erbantrittserklärungen abgegeben wurden, die Erben und ihre Quoten feststehen und die übrigen Voraussetzungen erfüllt sind, wird den Erben die Erbschaft eingeantwortet und die Abhandlung beendet. Die Erben haben ihr durch die Einantwortung begründetes Eigentum an unbeweglichen Sachen in die öffentlichen Bücher eintragen zu lassen (§ 436).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 816 (23 Treffer, die ersten zehn gelesen, 13 nicht abgefragt), § 817 (6 Treffer, alle gelesen), § 819 (33 Treffer, die ersten zehn gelesen, 23 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. **Übertragung alter Rechtssätze:** RS0013001 (1987) und RS0011263 (1951) sind vor dem ErbRÄG 2015 ergangen; der Wortlaut des damaligen § 819 wurde nicht mit dem heutigen verglichen. Die Lesart `Lesart.rechtsprechung` zur Rechtskraft ist daher eine Übertragung, die das RIS selbst durch die Zuordnung des Rechtssatzes zu § 819 stützt, nicht eine belegte Entscheidung zum heutigen Wortlaut.
* **§ 819, OGH RS0013001** (`ECLI:AT:OGH0002:1987:RS0013001`, 5Ob65/87): »Universalsukzession tritt erst mit (formeller) Rechtskraft der Einantwortungsurkunde ein.« Das Modell führt es (`Lesart.rechtsprechung`, `eigentumErworben819`), siehe Spannungen.
* **§ 819, OGH RS0011263** (`ECLI:AT:OGH0002:1951:RS0011263`, 3Ob210/51): »Der Erbe erwirbt das Eigentum an den Nachlassgrundstücken schon durch die Einantwortung (früher ggt erst durch Verbücherung 1 Ob 174/30 SZ 12/75).« Das Modell führt es: Das Eigentum an unbeweglichen Sachen hängt nicht von der Eintragung ab (`eintragungspflicht819_gdw`).
* **§ 819, OGH RS0008365** (`ECLI:AT:OGH0002:1970:RS0008365`, 5Ob216/69): »Durch die rechtswirksame Einantwortung eines Nachlasses wird das Abhandlungsverfahren beendet.« **RS0013117** (`ECLI:AT:OGH0002:1975:RS0013117`, 6Ob161/75): »Erst mit der Einantwortung hört der ruhende Nachlass auf.« Nicht modelliert (Beendigung des Verfahrens und des ruhenden Nachlasses).
* **§ 819, OGH RS0130873** (`ECLI:AT:OGH0002:2016:RS0130873`, 2Ob218/15w): »Mögliche Ansprüche der Verlassenschaft, die allenfalls in einem Streitverfahren durchgesetzt werden müssen, stehen der Einantwortung nicht entgegen.« Nicht modelliert (die „übrigen Voraussetzungen“ sind Eingabe). **RS0008383** (je gelesen): Die Einantwortung werde in der Frage des materiellen Eigentumsrechts niemals rechtskräftig. Nicht modelliert; zur Rechtskraft siehe die Spannung.
* **§ 819, übrige gelesene Rechtssätze** (RS0011313, RS0013002, RS0034880, RS0008324): grundbücherliche Eintragung gegen die Erben, Übergang der Rechte des Erblassers, § 1500, Aufgriffsrecht. Nicht modelliert.
* **§ 816, OGH RS0013114** (`ECLI:AT:OGH0002:1989:RS0013114`, 8Ob682/88): »Der vom Erblasser bestimmte Testamentsvollstrecker hat gemäß § 816 ABGB als Machthaber für die Vollziehung der Anordnung des Erblassers zu sorgen.« Das Modell führt die beiden Wege nach § 816 (`aufgabeErfuellt816`); den Entgeltanspruch nicht. **RS0106750** (`ECLI:AT:OGH0002:1996:RS0106750`, 1Ob2138/96k): »Aufgabe des Testamentsvollstreckers ist unter anderem, die Erfüllung von Auflagen des Erblassers - auch noch nach Rechtskraft der Einantwortung - zu überwachen und dabei das Abhandlungsgericht zu unterstützen.« Nicht modelliert (Dauer der Überwachung).
* **§ 816, übrige gelesene Rechtssätze** (RS0013115 Abberufung aus wichtigen Gründen, RS0123356 und RS0123357 Entzug von Verwaltungsfunktionen durch die Erben, RS0118094 Wirksamkeit der Bestellung, RS0006748, RS0123358 Einsetzung als Auflage, RS0038166, RS0116786): Nicht modelliert.
* **§ 817, OGH RS0008237** (`ECLI:AT:OGH0002:1987:RS0008237`, 2Ob539/87): »Vor ausgewiesener Leistung oder Sicherstellung des privilegierten Legats darf die Einantwortung bei sonstiger Nichtigkeit nicht erfolgen.« Nicht modelliert (Verhältnis zur Einantwortung). Die übrigen gelesenen Rechtssätze (RS0008218, RS0122604, RS0008236, RS0013542, RS0006455) betreffen die Sicherstellung von Vermächtnissen, Minderjährige und Auflagen; nicht modelliert.

## Spannungen

### § 819: Wann geht das Eigentum durch die Einantwortung über?
**Art:** Ergänzung

**Wortlaut:** § 819 Satz 2 „Die Erben haben ihr durch die Einantwortung begründetes Eigentum an unbeweglichen Sachen in die öffentlichen Bücher eintragen zu lassen (§ 436).“ (`NOR40173029`)

**Rechtsprechung:** OGH RS0013001 (5Ob65/87): »Universalsukzession tritt erst mit (formeller) Rechtskraft der Einantwortungsurkunde ein.«

**Modell:** Der Wortlaut nennt als Grund des Eigentums „die Einantwortung“ und lässt offen, ob schon der Beschluss genügt (`Lesart.wortlaut`: ja ab dem Beschluss). Die Rechtsprechung stellt auf die formelle Rechtskraft ab (`Lesart.rechtsprechung`: ja ab Rechtskraft, vorher nein). Die Lesarten gehen genau bei einem noch nicht rechtskräftigen Beschluss auseinander (`lesarten_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 816 Satz 2 sagt „entweder … oder“; ob beide Wege nebeneinander gewählt werden dürfen, sagt er nicht. Das Modell verlangt mindestens einen der beiden.
* § 816 sagt „Übernimmt der Testamentsvollstrecker diese Aufgabe“; die Annahme der Ernennung ist Eingabe. Ohne Annahme sagt § 816 Satz 2 nichts.
* § 817 sagt „möglichst erfüllt“; ob der Erbe den Willen „möglichst“ erfüllt hat, ist eine Wertung und Eingabe. Welche Folge ein fehlender Nachweis hat, sagt § 817 nicht; das Modell sagt nur, ob der Inhalt gegeben ist.
* § 819 Satz 1 sagt „sobald … und die übrigen Voraussetzungen erfüllt sind“; die übrigen Voraussetzungen nennt er nicht (RS0130873, RS0008237). Das Modell nimmt sie als Wertung und Eingabe; fehlt eine Voraussetzung, sagt der Satz nichts (`offen`).
* § 819 Satz 2 sagt „unbeweglichen Sachen“; für bewegliche Sachen und für Rechte sagt der Satz nichts (RS0013002). Das Modell gibt dort keine Aussage.

## Befunde

* **§ 816: Die Ernennung ist letztwillig möglich; der übernehmende Vollstrecker muss entweder selbst vollziehen oder überwachen und den säumigen Erben veranlassen (`aufgabeErfuellt816_tabelle`).**
* **§ 817: Ist kein Vollstrecker ernannt oder nimmt er nicht an, hat der Erbe nachzuweisen (`nachweispflicht817_tabelle`); der Nachweis gelingt durch möglichst vollständige Erfüllung oder Sicherheit (`nachweisInhalt817_tabelle`).**
* **§ 819: Die Einantwortung erfolgt, sobald Erklärungen, Erben, Quoten und übrige Voraussetzungen feststehen (`einantwortung819_tabelle`); die Erben haben ihr Eigentum an unbeweglichen Sachen eintragen zu lassen, unabhängig vom Eintragungsstand ist das Eigentum erworben (`eintragungspflicht819_gdw`); nach der Rechtsprechung erst ab Rechtskraft (`lesarten_weichen_ab`).**
* **Nicht-Leerheit:** `beispiele_816`, `beispiele_817`, `beispiele_819` erreichen jeden Ausgang.

**Annahmen:** (1) Der Stand der Einantwortung ist ein Beschluss, der noch nicht rechtskräftig ist, oder ein rechtskräftiger. (2) Ob eine Sache unbeweglich ist, ob eine Eintragung schon erfolgt ist und ob die übrigen Voraussetzungen der Einantwortung erfüllt sind, sind Eingaben.

## Nicht modelliert

* § 816 Satz 2: `ueberwachtUndVeranlasst` fasst „überwachen“ und „den säumigen Erben zur Vollziehung derselben zu veranlassen“ zusammen; beide Handlungen einzeln werden nicht unterschieden.
* § 816: die Rechte und Pflichten des Testamentsvollstreckers im Einzelnen (Entgelt, Abberufung, Verwaltungsbefugnisse), die Wirksamkeit der Ernennung, die Rechtsstellung als Machthaber.
* § 817: das Verfahren des Nachweises (Testamentserfüllungsausweis), die Art der Sicherheit, die Folgen eines fehlenden Nachweises.
* § 819 Satz 1: die Beendigung des Abhandlungsverfahrens und die Wirkung auf den ruhenden Nachlass (RS0008365, RS0013117); Satz 2: die Verweisung auf § 436, die Form der Eintragung, der Eigentumserwerb an anderen Gegenständen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 816, 817, 819 ABGB (Testamentsvollstrecker, Nachweis der Testamentserfüllung, Einantwortung), OGH RS0013001, RS0011263 | `aufgabeErfuellt816_tabelle`, `nachweispflicht817_tabelle`, `nachweisInhalt817_tabelle`, `lesarten_weichen_ab`, `eintragungspflicht819_gdw`

namespace AustrianLawLean.ABGB.TestamentsvollstreckerEinantwortung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 816: Testamentsvollstrecker -/

/-- § 816 Satz 1: Kann der Verstorbene einen Vollstrecker seines letzten Willens ernennen? Letztwillig ja (`some true`); ohne letztwillige Ernennung sagt der Satz nichts (`none`). -/
def ernennungMoeglich816 (letztwillig : Bool) : Option Bool :=
  if letztwillig then some true else none

/-- § 816 Satz 2: Hat der Testamentsvollstrecker, der die Aufgabe übernommen hat, seine Pflicht erfüllt? Er hat entweder die Anordnungen selbst zu vollziehen oder deren Einhaltung zu überwachen und den säumigen Erben zur Vollziehung zu veranlassen: tut er eines von beiden, ist die Pflicht erfüllt (`some true`), tut er keines, nicht (`some false`). Hat er die Aufgabe nicht übernommen, sagt Satz 2 nichts (`none`). -/
def aufgabeErfuellt816 (uebernommen selbstVollzogen ueberwachtUndVeranlasst : Bool) : Option Bool :=
  if uebernommen then some (selbstVollzogen || ueberwachtUndVeranlasst) else none

/-- **Befund (§ 816):** Die Ernennung ist letztwillig möglich, sonst keine Aussage; eine der beiden Weisen genügt, keine genügt nicht, ohne Übernahme keine Aussage. -/
theorem aufgabeErfuellt816_tabelle :
    ernennungMoeglich816 true = some true ∧ ernennungMoeglich816 false = none ∧
    aufgabeErfuellt816 true true false = some true ∧ aufgabeErfuellt816 true false true = some true ∧
    aufgabeErfuellt816 true true true = some true ∧ aufgabeErfuellt816 true false false = some false ∧
    aufgabeErfuellt816 false true true = none := by
  decide

/-- **Beispiele (§ 816, jeder Ausgang):** Ernennung, Erfüllung, Nichterfüllung, keine Aussage. -/
theorem beispiele_816 :
    ernennungMoeglich816 true = some true ∧ aufgabeErfuellt816 true true false = some true ∧
    aufgabeErfuellt816 true false false = some false ∧ aufgabeErfuellt816 false false false = none := by
  decide

/-! ## § 817: Nachweis der Testamentserfüllung -/

/-- Stand der Ernennung eines Testamentsvollstreckers (§ 817). -/
inductive Vollstrecker where
  /-- Es ist keiner ernannt. -/
  | keiner
  /-- Es ist einer ernannt, er nimmt die Ernennung nicht an. -/
  | ernanntNimmtNichtAn
  /-- Es ist einer ernannt, er nimmt an. -/
  | nimmtAn
  deriving DecidableEq, Repr

/-- § 817: Hat der Erbe dem Gericht nachzuweisen? Ja (`some true`), wenn kein Testamentsvollstrecker ernannt ist oder dieser die Ernennung nicht annimmt; sonst sagt § 817 nichts (`none`). -/
def nachweispflicht817 : Vollstrecker → Option Bool
  | .keiner => some true
  | .ernanntNimmtNichtAn => some true
  | .nimmtAn => none

/-- § 817: Ist der Inhalt dessen gegeben, was der Erbe dem Gericht nachzuweisen hat? Er hat den Willen des Verstorbenen möglichst erfüllt (Wertung) oder Sicherheit geleistet: ist eines von beiden gegeben, ja; steht fest, dass weder das eine noch das andere gegeben ist, nein; sonst offen. Der Nachweis selbst gegenüber dem Gericht (Form, Verfahren) ist nicht modelliert. -/
def nachweisInhalt817 (willeMoeglichstErfuellt : Wertung) (sicherheitGeleistet : Bool) : Wertung :=
  oder willeMoeglichstErfuellt (if sicherheitGeleistet then ja else nein)

/-- **Befund (§ 817):** Ohne Vollstrecker oder bei Nichtannahme besteht die Nachweispflicht des Erben; sonst keine Aussage. -/
theorem nachweispflicht817_tabelle :
    nachweispflicht817 .keiner = some true ∧ nachweispflicht817 .ernanntNimmtNichtAn = some true ∧
    nachweispflicht817 .nimmtAn = none := by
  decide

/-- **Befund (§ 817):** Erfüllung oder Sicherheit genügt je für sich; fehlen beide feststehend, nein; ist die Erfüllung offen und fehlt die Sicherheit, offen. -/
theorem nachweisInhalt817_tabelle :
    nachweisInhalt817 ja false = ja ∧ nachweisInhalt817 offen true = ja ∧ nachweisInhalt817 nein true = ja ∧ nachweisInhalt817 ja true = ja ∧
    nachweisInhalt817 offen false = offen ∧ nachweisInhalt817 nein false = nein := by
  decide

/-- **Beispiele (§ 817, jeder Ausgang):** Pflicht, keine Aussage, Inhalt gegeben, nicht gegeben und offen. -/
theorem beispiele_817 :
    nachweispflicht817 .keiner = some true ∧ nachweispflicht817 .nimmtAn = none ∧
    nachweisInhalt817 ja false = ja ∧ nachweisInhalt817 nein false = nein ∧ nachweisInhalt817 offen false = offen := by
  decide

/-! ## § 819: Einantwortung -/

/-- Lesart von § 819: Wortlaut oder Rechtsprechung (RS0013001). -/
inductive Lesart where
  /-- Der Wortlaut „die Einantwortung“. -/
  | wortlaut
  /-- Die Rechtsprechung RS0013001: formelle Rechtskraft. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Stand der Einantwortung. -/
inductive Stand where
  /-- Noch nicht beschlossen. -/
  | keine
  /-- Beschlossen, noch nicht rechtskräftig. -/
  | beschlossen
  /-- Rechtskräftig. -/
  | rechtskraeftig
  deriving DecidableEq, Repr

/-- § 819 Satz 1: Wird den Erben die Erbschaft eingeantwortet? Ja, sobald die Erbantrittserklärungen abgegeben wurden, die Erben und ihre Quoten feststehen und die übrigen Voraussetzungen erfüllt sind; fehlt eine Voraussetzung, sagt der Satz nichts: offen. -/
def einantwortung819 (erklaerungenAbgegeben erbenUndQuotenStehenFest : Bool) (uebrigeVoraussetzungen : Wertung) : Wertung :=
  if erklaerungenAbgegeben && erbenUndQuotenStehenFest then
    (match uebrigeVoraussetzungen with
     | ja => ja
     | _ => offen)
  else offen

/-- § 819 Satz 2: Hat der Erbe durch die Einantwortung Eigentum an einer unbeweglichen Sache erworben? Wortlaut: ja ab dem Beschluss; Rechtsprechung (RS0013001): ja ab Rechtskraft, vorher nein. Für bewegliche Sachen sagt der Satz nichts (`none`). Die Eintragung ist nicht Voraussetzung (RS0011263). -/
def eigentumErworben819 (l : Lesart) (s : Stand) (unbeweglich : Bool) : Option Bool :=
  if unbeweglich then
    (match l, s with
     | .wortlaut, .keine => none
     | .wortlaut, _ => some true
     | .rechtsprechung, .rechtskraeftig => some true
     | .rechtsprechung, _ => some false)
  else none

/-- § 819 Satz 2: Haben die Erben ihr Eigentum eintragen zu lassen? Ja (`some true`), wenn sie Eigentum an einer unbeweglichen Sache durch die Einantwortung erworben haben und es noch nicht eingetragen ist; sonst sagt der Satz nichts (`none`). -/
def eintragungspflicht819 (l : Lesart) (s : Stand) (unbeweglich eingetragen : Bool) : Option Bool :=
  if eigentumErworben819 l s unbeweglich = some true && !eingetragen then some true else none

/-- **Befund (§ 819 Satz 1):** Nur wenn alle drei Voraussetzungen vorliegen, ja; fehlt eine, offen. -/
theorem einantwortung819_tabelle :
    einantwortung819 true true ja = ja ∧ einantwortung819 false true ja = offen ∧ einantwortung819 true false ja = offen ∧
    einantwortung819 true true nein = offen ∧ einantwortung819 true true offen = offen := by
  decide

/-- **Befund (Spannung, RS0013001):** Beim beschlossenen, noch nicht rechtskräftigen Stand gibt der Wortlaut ja, die Rechtsprechung nein; beim rechtskräftigen stimmen sie überein; beim Stand keine geht der Wortlaut ohne Aussage, die Rechtsprechung nein; bewegliche Sachen: beide ohne Aussage. -/
theorem lesarten_weichen_ab :
    eigentumErworben819 .wortlaut .beschlossen true = some true ∧ eigentumErworben819 .rechtsprechung .beschlossen true = some false ∧
    eigentumErworben819 .wortlaut .rechtskraeftig true = some true ∧ eigentumErworben819 .rechtsprechung .rechtskraeftig true = some true ∧
    eigentumErworben819 .wortlaut .keine true = none ∧ eigentumErworben819 .rechtsprechung .keine true = some false ∧
    eigentumErworben819 .wortlaut .rechtskraeftig false = none ∧ eigentumErworben819 .rechtsprechung .rechtskraeftig false = none := by
  decide

/-- **Befund (§ 819 Satz 2):** Die Eintragungspflicht besteht genau dann, wenn das Eigentum an der unbeweglichen Sache durch die Einantwortung erworben und noch nicht eingetragen ist. -/
theorem eintragungspflicht819_gdw (l : Lesart) (s : Stand) (u e : Bool) :
    eintragungspflicht819 l s u e = some true ↔ (eigentumErworben819 l s u = some true ∧ e = false) := by
  unfold eintragungspflicht819
  cases e <;> simp

/-- **Beispiele (§ 819, jeder Ausgang):** ja, offen, Eigentum, Pflicht und keine Aussage. -/
theorem beispiele_819 :
    einantwortung819 true true ja = ja ∧ einantwortung819 false true ja = offen ∧
    eigentumErworben819 .rechtsprechung .rechtskraeftig true = some true ∧
    eigentumErworben819 .rechtsprechung .beschlossen true = some false ∧ eigentumErworben819 .wortlaut .keine true = none ∧
    eintragungspflicht819 .rechtsprechung .rechtskraeftig true false = some true ∧
    eintragungspflicht819 .rechtsprechung .rechtskraeftig true true = none ∧
    eintragungspflicht819 .rechtsprechung .beschlossen true false = none := by
  decide

end AustrianLawLean.ABGB.TestamentsvollstreckerEinantwortung
