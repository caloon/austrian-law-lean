import AustrianLawLean.ABGB.BuergschaftVertrag

/-!
# Inanspruchnahme des Bürgen: Einmahnung, Ausfallsbürge und Bürge und Zahler (§§ 1355, 1356, 1357 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Abschnitt „Wirkung“ der Bürgschaft: § 1355 (`NOR12019100`), § 1356 (`NOR40120166`), § 1357 (`NOR12019102`). Begriff, Form und Umfang der Bürgschaft stehen in `ABGB.BuergschaftVertrag`, der Rückgriff in `ABGB.BuergschaftRueckgriff`, die Gesamtschuld in `ABGB.Solidarschuld`.

Zitate:
* **§ 1355 ABGB (Wirkung):** „Der Bürge kann in der Regel erst dann belanget werden, wenn der Hauptschuldner auf des Gläubigers gerichtliche oder außergerichtliche Einmahnung seine Verbindlichkeit nicht erfüllet hat.“
* **§ 1356 ABGB:** „Der Bürge kann aber, selbst wenn er sich ausdrücklich nur für den Fall verbürget hat, daß der Hauptschuldner zu zahlen unvermögend sey, zuerst belanget werden, wenn über das Vermögen des Hauptschuldners das Insolvenzverfahren eröffnet wurde oder wenn der Hauptschuldner zu der Zeit, als die Zahlung geleistet werden sollte, unbekannten Aufenthaltes, und der Gläubiger keiner Nachlässigkeit zu beschuldigen ist.“
* **§ 1357 ABGB:** „Wer sich als Bürge und Zahler verpflichtet hat, haftet als ungetheilter Mitschuldner für die ganze Schuld; es hängt von der Willkühr des Gläubigers ab, ob er zuerst den Hauptschuldner, oder den Bürgen oder beyde zugleich belangen wolle (§. 891).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1355"` (9 Treffer, alle gelesen), `"ABGB §1356"` (15 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1357"` (39 Treffer, die ersten zehn mit Text gelesen). Nicht abgefragt: die übrigen 5 Treffer zu § 1356 und 29 zu § 1357, VwGH und VfGH.
* **§ 1355, OGH RS0032106** (`ECLI:AT:OGH0002:1990:RS0032106`, 7 Ob 664/90; 11. 10. 1990): »Ergibt sich aus den Vereinbarungen der Parteien über die Wirkung der Bürgschaft oder aus besonderen Vorschriften nichts anderes, ist der Bürge Nachschuldner: Seine Inanspruchnahme setzt die Einmahnung der Hauptschuld durch den Gläubiger voraus.« **RS0032175** (`ECLI:AT:OGH0002:1990:RS0032175`, 7 Ob 664/90 u. a.; zuletzt 7 Ob 211/23i, 24. 1. 2024): »Im Verfahren gegen den Bürgen hat der Gläubiger die Einmahnung des Hauptschuldners zu behaupten und zu beweisen. Da in der Klage gegen den Hauptschuldner liegende Einmahnung der Hauptschuld vermag bei gleichzeitiger Belangung des Bürgen das Erfordernis der vorausgegangenen Einmahnung im Sinne des § 1355 ABGB nicht zu ersetzen.« (so im RIS)
* **§ 1355, OGH RS0032631** (`ECLI:AT:OGH0002:1963:RS0032631`, 5 Ob 158/63): »Die Durchführung einer von vornherein aussichtslosen Zwangsvollstreckung gegen den Hauptschuldner kann vom Bürgen nicht begehrt werden.« **RS0032108** (`ECLI:AT:OGH0002:1933:RS0032108`, zuletzt 13. 9. 2017): »Der Bürge kann auch Einwendungen gegen den Bestand der Hauptschuld erheben, die geltend zu machen der Hauptschuldner unterlassen hat.«
* **§ 1355, OGH RS0123816, RS0026734, RS0032224, RS0032279, RS0032152** (je gelesen): Verwirkung des Anspruchs gegen den Bürgen, wenn der Gläubiger den Zusammenbruch des Hauptschuldners schuldhaft verursacht (RS0123816), Aufkündigung des Kreditvertrages als Recht der Bank (RS0026734), Hinterlegung durch den Beschäftiger als Bürgen nach dem AÜG (RS0032224), Terminsverlust nach der Ausgleichsordnung (RS0032279), Irrtumsanfechtung des Bürgschaftsvertrags (RS0032152). Nicht modelliert.
* **§ 1356, OGH RS0120351** (`ECLI:AT:OGH0002:2005:RS0120351`, 3 Ob 58/05h u. a.; zuletzt 12. 8. 2020): »Ausfallsbürgschaft liegt bei der Einschränkung der Bürgschaft auf den Fall der Uneinbringlichkeit der Hauptschuld vor. Der Gläubiger kann - von den Ausnahmen in § 1356 ABGB abgesehen - erst dann auf den Bürgen greifen, wenn er gegen den Hauptschuldner geklagt und vergeblich Exekution geführt hat oder eine Exekutionsführung von vornherein aussichtslos ist.« **RS0081756** (`ECLI:AT:OGH0002:1995:RS0081756`, zuletzt 12. 8. 2020): Der Begriff des Ausfallsbürgen sei im Gesetz nicht definiert; die näheren Voraussetzungen für die Inanspruchnahme hingen von der Vereinbarung ab, mit der die Parteien den Uneinbringlichkeitsfall enger oder weiter festlegen können.
* **§ 1356, OGH RS0127851** (`ECLI:AT:OGH0002:2012:RS0127851`, 2 Ob 78/11a, 8 Ob 41/17p; 30. 5. 2017): »Dem Fall der Konkurseröffnung steht gleich, wenn der Konkurs mangels kostendeckenden Vermögens nicht eröffnet wurde.« **RS0131578** (`ECLI:AT:OGH0002:2017:RS0131578`, 8 Ob 41/17p; 30. 5. 2017): Bei der Ausfallsbürgschaft seien drei Prüfschritte zu unterscheiden: »der Wegfall der Subsidiarität«, »die Verwirklichung eines Ausnahmetatbestands des § 1356 ABGB« und »die Nachlässigkeit des Gläubigers bei der bisherigen Verfolgung des Anspruchs gegen den Hauptschuldner« (sinngemäß gekürzt). **RS0131579** (`ECLI:AT:OGH0002:2017:RS0131579`, 8 Ob 41/17p): »Die eigene Nachlässigkeit schadet dem Gläubiger bei beiden Ausnahmetatbeständen des § 1356 ABGB.« **RS0131929** (`ECLI:AT:OGH0002:2017:RS0131929`, 8 Ob 127/17k): Uneinbringlichkeit beziehe sich »konkret auf die durch die Ausfallsbürgschaft besicherte Forderung gegen den Hauptschuldner«. **RS0057729** (`ECLI:AT:OGH0002:1993:RS0057729`, zuletzt 30. 5. 2017): Der Ausfallsbürge könne vor dem Hauptschuldner belangt werden, wenn dieser im Konkurs oder im Zahlungszeitpunkt unbekannten Aufenthaltes ist und der Gläubiger nicht »nachlässig« war.
* **§ 1356, OGH RS0132592, RS0032229, RS0032130** (je gelesen): Sanierungsmodell nach dem Finanzmarktstabilitätsgesetz (RS0132592), Wiederaufleben der Hauptschuld bei Anfechtung (RS0032229), Sorgfaltspflichten gegenüber dem Solidarschuldner einer materiell fremden Schuld (RS0032130). Nicht modelliert.
* **§ 1357, OGH RS0032169** (`ECLI:AT:OGH0002:1973:RS0032169`, zuletzt 27. 4. 2026): »Jede Bürgschaft (auch die Verpflichtung des Bürgen und Zahlers) ist gegenüber der Hauptschuld akzessorisch.« **RS0032150** (`ECLI:AT:OGH0002:1992:RS0032150`, zuletzt 20. 10. 2011): »Dem Bürgen - dies gilt auch für den Bürgen und Zahler - stehen alle Einwendungen aus dem Bestand und dem Erlöschen der Hauptschuld offen, wie sich auch dem Hauptschuldner zustehen.« **RS0032168** (`ECLI:AT:OGH0002:1974:RS0032168`, zuletzt 4. 8. 2010): Höchstbetragsbürgschaft (siehe `ABGB.BuergschaftVertrag`). Siehe Spannungen.
* **§ 1357, OGH RS0016460, RS0032234, RS0016475, RS0121043, RS0032273, RS0121906, RS0127416** (je gelesen): Zum Kreditkartengeschäft (RS0016460, RS0032234, RS0016475, RS0121043, RS0032273, RS0121906; die Entscheidungen nennen § 1357 neben § 1400 und betreffen die Anweisung) und zu Gutschriften bei Haftung des Bürgen und Zahlers für einen Kreditsaldo (RS0127416). Nicht modelliert (siehe `ABGB.BuergschaftVertrag` zu RS0127416).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1355 sagt „in der Regel“; die Ausnahmen nennt § 1356 (Insolvenz, unbekannter Aufenthalt) und § 1357 (Bürge und Zahler). Ob es weitere Ausnahmen gibt, sagt der Wortlaut nicht; die gelesene Rechtsprechung (RS0032106) nennt die Vereinbarung der Parteien und „besondere Vorschriften“.
* § 1355 sagt, der Hauptschuldner habe auf die Einmahnung „seine Verbindlichkeit nicht erfüllet“; ob die Hauptschuld fällig sein muss, sagt der Wortlaut nicht. Das Modell nimmt die Fälligkeit als gegeben an (Annahme 1).
* § 1356 nennt als Anlass „Insolvenzverfahren eröffnet“ und „unbekannten Aufenthaltes“; „Zeit, als die Zahlung geleistet werden sollte“ ist die Fälligkeit; das Modell führt den unbekannten Aufenthalt als Tatsache (Eingabe).

### § 1356: Nachlässigkeit des Gläubigers bei beiden Ausnahmen
**Art:** Ergänzung

**Wortlaut:** § 1356 „… zuerst belanget werden, wenn über das Vermögen des Hauptschuldners das Insolvenzverfahren eröffnet wurde oder wenn der Hauptschuldner zu der Zeit, als die Zahlung geleistet werden sollte, unbekannten Aufenthaltes, und der Gläubiger keiner Nachlässigkeit zu beschuldigen ist.“ (`NOR40120166`)

**Rechtsprechung:** OGH RS0131579: »Die eigene Nachlässigkeit schadet dem Gläubiger bei beiden Ausnahmetatbeständen des § 1356 ABGB.«

**Modell:** Dem Satzbau nach hängt „und der Gläubiger keiner Nachlässigkeit zu beschuldigen ist“ am zweiten Fall (unbekannter Aufenthalt); die Rechtsprechung wendet es auf beide an. Beide Lesarten sind als `LesartNachlaessigkeit` geführt (`lesarten_nachlaessigkeit_weichen_nur_bei_insolvenz_ab`, `lesarten_nachlaessigkeit_beispiel`).

### § 1356: Eröffnung des Insolvenzverfahrens und gleichgestellter Fall
**Art:** Ergänzung

**Wortlaut:** § 1356 „… wenn über das Vermögen des Hauptschuldners das Insolvenzverfahren eröffnet wurde …“ (`NOR40120166`)

**Rechtsprechung:** OGH RS0127851: »Dem Fall der Konkurseröffnung steht gleich, wenn der Konkurs mangels kostendeckenden Vermögens nicht eröffnet wurde.«

**Modell:** Der Wortlaut nennt nur die Eröffnung; die Rechtsprechung (zum Konkurs, dem Vorgänger des Begriffs Insolvenzverfahren im Gesetzestext) stellt die Abweisung mangels Vermögens gleich. Beide Lesarten sind als `LesartInsolvenz` geführt (`lesarten_insolvenz_weichen_nur_bei_abweisung_ab`).

### § 1357: Bürge und Zahler haftet als Mitschuldner und bleibt doch akzessorisch
**Art:** Einschränkung

**Wortlaut:** § 1357 „Wer sich als Bürge und Zahler verpflichtet hat, haftet als ungetheilter Mitschuldner für die ganze Schuld …“ (`NOR12019102`)

**Rechtsprechung:** OGH RS0032169: »Jede Bürgschaft (auch die Verpflichtung des Bürgen und Zahlers) ist gegenüber der Hauptschuld akzessorisch.« RS0032150: Dem Bürgen »- dies gilt auch für den Bürgen und Zahler -« stünden »alle Einwendungen aus dem Bestand und dem Erlöschen der Hauptschuld offen«.

**Modell:** Wer „als ungetheilter Mitschuldner“ haftet, ist nach der Rechtsprechung zum Mitschuldner im Fortbestand selbständig (RS0032137, siehe `ABGB.Befestigung`); die Rechtsprechung zum Bürgen und Zahler lässt die Akzessorietät bestehen. Beide Lesarten sind als `LesartZahler` geführt (`lesarten_zahler_weichen_immer_ab`); die erste ist eine Folgerung aus dem Wortlaut und der Rechtsprechung zum Mitschuldner, nicht ein Satz der Rechtsprechung.

## Befunde

* **§ 1357: Der Bürge und Zahler ist immer belangbar, gleich ob eingemahnt (`zahler_immer_belangbar`); der Gläubiger wählt frei, wen er zuerst belangt (`zahler_wahlfrei`).**
* **§ 1355: Der einfache Bürge ist ohne Ausnahme nur nach vorausgegangener Einmahnung belangbar, wenn der Hauptschuldner nicht erfüllt hat (`buerge_braucht_vorausgegangene_einmahnung`); die Klage gegen den Hauptschuldner ersetzt die Einmahnung bei gleichzeitiger Belangung nicht (`gleichzeitige_klage_ersetzt_nicht`).**
* **§ 1356: Der Ausfallsbürge ist ohne Ausnahme erst nach vergeblicher oder aussichtsloser Vollstreckung belangbar (`ausfallsbuerge_subsidiaer`); Insolvenz und unbekannter Aufenthalt machen ihn ohne Nachlässigkeit des Gläubigers belangbar (`ausnahme_insolvenz_ohne_nachlaessigkeit`, `ausnahme_unbekannter_aufenthalt`); Nachlässigkeit schadet beim unbekannten Aufenthalt nach beiden Lesarten (`nachlaessigkeit_schadet_bei_aufenthalt`), bei der Insolvenz nur nach der Rechtsprechung (`lesarten_nachlaessigkeit_weichen_nur_bei_insolvenz_ab`, `lesarten_nachlaessigkeit_beispiel`); Lesarten zur Insolvenz und zum Zahler, siehe Spannungen (`lesarten_insolvenz_weichen_nur_bei_abweisung_ab`, `lesarten_zahler_weichen_immer_ab`).**
* **Nicht-Leerheit:** `inanspruchnahme_beispiele` erreicht jeden Ausgang von `belangbar` für jede Art.

**Annahmen:** (1) Die Hauptschuld ist fällig; Fälligkeit, Einmahnung, Nichterfüllung, Insolvenz, unbekannter Aufenthalt und vergebliche Vollstreckung sind Tatsachen als Eingaben. (2) Ob eine Exekutionsführung »von vornherein aussichtslos« ist (RS0120351) und ob der Gläubiger „nachlässig“ war, sind Wertungen (`ja`, `nein`, `offen`). (3) Eine Vereinbarung der Parteien, die die Inanspruchnahme anders regelt (RS0032106, RS0081756), ist nicht modelliert. (4) Der Ausfallsbürge ist nach dem Modell auch ohne Einmahnung belangbar, wenn die Bedingung (vergeblich vollstreckt, aussichtslos oder Ausnahme) erfüllt ist; die Einmahnung des einfachen Bürgen wird beim Ausfallsbürgen nicht zusätzlich verlangt (RS0120351 nennt nur die Klage und Exekution). (5) Was den Bürgen beim Ausfallsbürgen im Übrigen von der Inanspruchnahme schützt, steht in `ABGB.BuergschaftSchutz`.

## Nicht modelliert

* § 1355: Vereinbarungen über die Wirkung der Bürgschaft (RS0032106), Verwirkung (RS0123816), Aufkündigung (RS0026734), Hinterlegung (RS0032224), Terminsverlust (RS0032279), Irrtumsanfechtung (RS0032152), Einwendungen des Bürgen (RS0032108, siehe `ABGB.BuergschaftVertrag`), Beweislast im Verfahren (RS0032175).
* § 1356: Ausfallsbürgschaft nach § 98 EheG (RS0131578, RS0127851, RS0057729; der Wortlaut des EheG wurde nicht gelesen), Vereinbarung des Uneinbringlichkeitsfalls (RS0081756), Konkretisierung der Uneinbringlichkeit (RS0131929), Wiederaufleben der Hauptschuld (RS0032229), Sanierungsmodell (RS0132592), Sorgfaltspflichten (RS0032130).
* § 1357: Kreditkartengeschäft und Anweisung (RS0016460, RS0032234, RS0016475, RS0121043, RS0032273, RS0121906), Gutschriften (RS0127416), Höchstbetragsbürgschaft (siehe `ABGB.BuergschaftVertrag`), Rückgriff unter Mitschuldnern (§ 896, siehe `ABGB.Solidarschuld`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1355–1357 ABGB, OGH RS0127851, RS0120351 | `zahler_immer_belangbar`, `buerge_braucht_vorausgegangene_einmahnung`, `ausnahme_insolvenz_ohne_nachlaessigkeit`, `lesarten_zahler_weichen_immer_ab`

namespace AustrianLawLean.ABGB.BuergschaftInanspruchnahme

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art der Bürgschaft, soweit sie die Inanspruchnahme bestimmt. -/
inductive Art where
  /-- Einfache Bürgschaft: Der Bürge ist Nachschuldner (§ 1355). -/
  | buerge
  /-- Ausfallsbürgschaft: Der Bürge haftet nur für den Fall, dass der Hauptschuldner nicht zahlen kann (§ 1356). -/
  | ausfallsbuerge
  /-- Bürge und Zahler: Der Bürge haftet als ungeteilter Mitschuldner (§ 1357). -/
  | buergeUndZahler
  deriving DecidableEq, Repr

/-- Ob und wie der Hauptschuldner vor der Belangung des Bürgen eingemahnt wurde. -/
inductive Einmahnung where
  /-- Der Hauptschuldner wurde nicht eingemahnt. -/
  | keine
  /-- Der Gläubiger hat den Hauptschuldner gerichtlich oder außergerichtlich eingemahnt, bevor er den Bürgen belangt (§ 1355). -/
  | vorausgegangen
  /-- Die Klage gegen den Hauptschuldner liegt nur gleichzeitig mit der Belangung des Bürgen vor (RS0032175). -/
  | nurGleichzeitigMitKlage
  deriving DecidableEq, Repr

/-- Wie die Insolvenz des Hauptschuldners gelesen wird. -/
inductive LesartInsolvenz where
  /-- Nur die Eröffnung des Insolvenzverfahrens (Wortlaut des § 1356). -/
  | nurEroeffnung
  /-- Auch die Abweisung mangels kostendeckenden Vermögens (RS0127851). -/
  | auchAbweisungMangelsVermoegen
  deriving DecidableEq, Repr

/-- Wie die Nachlässigkeit des Gläubigers im § 1356 gelesen wird. -/
inductive LesartNachlaessigkeit where
  /-- Nur beim unbekannten Aufenthalt (Satzbau des § 1356). -/
  | nurBeiUnbekanntemAufenthalt
  /-- Bei beiden Ausnahmen (RS0131579). -/
  | beiBeidenAusnahmen
  deriving DecidableEq, Repr

/-- Wie die Haftung des Bürgen und Zahlers gelesen wird. -/
inductive LesartZahler where
  /-- Wie ein Mitschuldner: im Fortbestand selbständig (Folgerung aus § 1357 und RS0032137). -/
  | wieMitschuldner
  /-- Akzessorisch zur Hauptschuld (RS0032169). -/
  | akzessorisch
  deriving DecidableEq, Repr

/-- Die Lage des Falles. Keine Voreinstellungen: Tatsachen sind Pflichtfelder, die Wertungen tragen `ja`, `nein` oder `offen`. -/
structure Lage where
  /-- Einmahnung des Hauptschuldners (§ 1355). -/
  einmahnung : Einmahnung
  /-- Der Hauptschuldner hat nach der Einmahnung nicht erfüllt (§ 1355). -/
  hauptschuldnerNichtErfuellt : Bool
  /-- Das Insolvenzverfahren über sein Vermögen wurde eröffnet (§ 1356). -/
  insolvenzEroeffnet : Bool
  /-- Das Insolvenzverfahren wurde mangels kostendeckenden Vermögens nicht eröffnet (RS0127851). -/
  mangelsVermoegenNichtEroeffnet : Bool
  /-- Der Hauptschuldner ist zur Zahlungszeit unbekannten Aufenthaltes (§ 1356). -/
  unbekannterAufenthalt : Bool
  /-- Der Gläubiger hat gegen den Hauptschuldner geklagt und vergeblich Exekution geführt (RS0120351). -/
  vergeblichVollstreckt : Bool
  /-- Eine Exekutionsführung ist von vornherein aussichtslos (RS0120351). -/
  exekutionAussichtslos : Wertung
  /-- Der Gläubiger ist einer Nachlässigkeit zu beschuldigen (§ 1356). -/
  glaeubigerNachlaessig : Wertung
  deriving DecidableEq, Repr

/-- § 1356 mit RS0127851: Fällt der Hauptschuldner in die Insolvenz? Je nach Lesart zählt die Abweisung mangels Vermögens mit. -/
def insolvenzGleich (l : LesartInsolvenz) (lage : Lage) : Bool :=
  lage.insolvenzEroeffnet || (l == .auchAbweisungMangelsVermoegen && lage.mangelsVermoegenNichtEroeffnet)

/-- § 1356: Ausnahme, in der der Bürge „zuerst belanget werden“ kann: Insolvenz oder unbekannter Aufenthalt, jeweils je nach Lesart mit „der Gläubiger keiner Nachlässigkeit zu beschuldigen ist“. -/
def ausnahme (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) (lage : Lage) : Wertung :=
  let insolvenz := ofBool (insolvenzGleich li lage)
  let aufenthalt := ofBool lage.unbekannterAufenthalt
  let ohneNachlaessigkeit := nicht lage.glaeubigerNachlaessig
  match ln with
  | .nurBeiUnbekanntemAufenthalt => oder insolvenz (und aufenthalt ohneNachlaessigkeit)
  | .beiBeidenAusnahmen => und (oder insolvenz aufenthalt) ohneNachlaessigkeit

/-- §§ 1355 bis 1357 mit RS0120351: Kann der Gläubiger den Bürgen belangen, bevor der Hauptschuldner oder gleichzeitig mit ihm? Der Bürge und Zahler: immer (§ 1357). Der einfache Bürge: nach vorausgegangener Einmahnung und Nichterfüllung (§ 1355) oder in einer Ausnahme des § 1356. Der Ausfallsbürge: nach vergeblicher oder aussichtsloser Vollstreckung oder in einer Ausnahme des § 1356 (RS0120351). Kleene-Verknüpfung: Ein feststehender Grund schlägt eine offene Wertung. -/
def belangbar (a : Art) (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) (lage : Lage) : Wertung :=
  match a with
  | .buergeUndZahler => .ja
  | .buerge =>
    oder (ofBool (lage.einmahnung == .vorausgegangen && lage.hauptschuldnerNichtErfuellt)) (ausnahme li ln lage)
  | .ausfallsbuerge =>
    oder (ofBool lage.vergeblichVollstreckt) (oder lage.exekutionAussichtslos (ausnahme li ln lage))

/-- Eine Lage ohne jeden Anlass: nicht eingemahnt, nichts eingetreten, nichts offen. Beispielwert für die Sätze (keine Voreinstellung). -/
def Lage.ohneAnlass : Lage :=
  { einmahnung := .keine, hauptschuldnerNichtErfuellt := false, insolvenzEroeffnet := false, mangelsVermoegenNichtEroeffnet := false,
    unbekannterAufenthalt := false, vergeblichVollstreckt := false, exekutionAussichtslos := .nein, glaeubigerNachlaessig := .nein }

/-! ## Der Bürge und Zahler (§ 1357 ABGB) -/

/-- **Befund (§ 1357):** Der Bürge und Zahler ist immer belangbar, auch ohne Einmahnung und ohne Ausnahme, nach jeder Lesart. -/
theorem zahler_immer_belangbar (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) (lage : Lage) :
    belangbar .buergeUndZahler li ln lage = .ja := rfl

/-- Wen der Gläubiger zuerst belangt. -/
inductive Wahl where
  /-- Zuerst den Hauptschuldner. -/
  | hauptschuldnerZuerst
  /-- Zuerst den Bürgen. -/
  | buergeZuerst
  /-- Beide zugleich. -/
  | beideZugleich
  deriving DecidableEq, Repr

/-- § 1357: „es hängt von der Willkühr des Gläubigers ab, ob er zuerst den Hauptschuldner, oder den Bürgen oder beyde zugleich belangen wolle“: beim Bürgen und Zahler ist jede Wahl zulässig (`some true`); bei den anderen Arten regelt es § 1355 oder § 1356 (`none`). -/
def wahlZulaessig (a : Art) (_w : Wahl) : Option Bool :=
  match a with
  | .buergeUndZahler => some true
  | _ => none

/-- **Befund (§ 1357):** Der Gläubiger wählt frei: jede der drei Möglichkeiten ist zulässig; bei den anderen Arten trifft § 1357 keine Aussage. -/
theorem zahler_wahlfrei (w : Wahl) :
    wahlZulaessig .buergeUndZahler w = some true ∧ wahlZulaessig .buerge w = none ∧ wahlZulaessig .ausfallsbuerge w = none := by
  simp [wahlZulaessig]

/-- Ob der Bürge und Zahler Einwendungen aus der Hauptschuld erheben kann, nach der Lesart. -/
def zahlerEinwendungenAusHauptschuld : LesartZahler → Bool
  | .wieMitschuldner => false
  | .akzessorisch => true

/-- **Befund (Lesarten zu § 1357):** Die Lesarten weichen immer ab; die zweite folgt RS0032150. -/
theorem lesarten_zahler_weichen_immer_ab :
    zahlerEinwendungenAusHauptschuld .wieMitschuldner ≠ zahlerEinwendungenAusHauptschuld .akzessorisch ∧
    zahlerEinwendungenAusHauptschuld .akzessorisch = true := by decide

/-! ## Der einfache Bürge (§ 1355 ABGB) -/

/-- **Befund (§ 1355):** Der einfache Bürge ist ohne Ausnahme genau dann belangbar, wenn der Hauptschuldner vorausgegangen eingemahnt wurde und nicht erfüllt hat. -/
theorem buerge_braucht_vorausgegangene_einmahnung (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) (e : Einmahnung) (n : Bool) :
    belangbar .buerge li ln { Lage.ohneAnlass with einmahnung := e, hauptschuldnerNichtErfuellt := n } = .ja ↔
      e = .vorausgegangen ∧ n = true := by
  cases e <;> cases n <;> cases li <;> cases ln <;> decide

/-- **Befund (§ 1355, RS0032175, Grenze beidseitig):** Die Klage gegen den Hauptschuldner bei gleichzeitiger Belangung des Bürgen ersetzt die vorausgegangene Einmahnung nicht; ist sie vorausgegangen und der Hauptschuldner hat nicht erfüllt, ist der Bürge belangbar; hat er erfüllt, nicht. -/
theorem gleichzeitige_klage_ersetzt_nicht (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) :
    belangbar .buerge li ln { Lage.ohneAnlass with einmahnung := .nurGleichzeitigMitKlage, hauptschuldnerNichtErfuellt := true } = .nein ∧
    belangbar .buerge li ln { Lage.ohneAnlass with einmahnung := .vorausgegangen, hauptschuldnerNichtErfuellt := true } = .ja ∧
    belangbar .buerge li ln { Lage.ohneAnlass with einmahnung := .vorausgegangen, hauptschuldnerNichtErfuellt := false } = .nein := by
  cases li <;> cases ln <;> decide

/-! ## Der Ausfallsbürge und die Ausnahmen (§ 1356 ABGB) -/

/-- **Befund (§ 1356, RS0120351):** Der Ausfallsbürge ist ohne Ausnahme erst nach vergeblicher oder aussichtsloser Vollstreckung belangbar; auch eine vorausgegangene Einmahnung und die Nichterfüllung des Hauptschuldners genügen nicht. -/
theorem ausfallsbuerge_subsidiaer (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) :
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with einmahnung := .vorausgegangen, hauptschuldnerNichtErfuellt := true } = .nein ∧
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with vergeblichVollstreckt := true } = .ja ∧
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with exekutionAussichtslos := .ja } = .ja ∧
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with exekutionAussichtslos := .offen } = .offen := by
  cases li <;> cases ln <;> decide

/-- **Befund (§ 1356):** Ist das Insolvenzverfahren eröffnet und der Gläubiger nicht nachlässig, ist der Ausfallsbürge belangbar, nach jeder Lesart. -/
theorem ausnahme_insolvenz_ohne_nachlaessigkeit (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) :
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with insolvenzEroeffnet := true } = .ja := by
  cases li <;> cases ln <;> decide

/-- **Befund (§ 1356):** Bei unbekanntem Aufenthalt und ohne Nachlässigkeit ist der Ausfallsbürge belangbar, nach jeder Lesart. -/
theorem ausnahme_unbekannter_aufenthalt (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) :
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with unbekannterAufenthalt := true } = .ja := by
  cases li <;> cases ln <;> decide

/-- **Befund (§ 1356):** Ist der Gläubiger beim unbekannten Aufenthalt nachlässig, greift die Ausnahme nach beiden Lesarten nicht; ist die Nachlässigkeit offen, bleibt es offen. -/
theorem nachlaessigkeit_schadet_bei_aufenthalt (li : LesartInsolvenz) (ln : LesartNachlaessigkeit) :
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with unbekannterAufenthalt := true, glaeubigerNachlaessig := .ja } = .nein ∧
    belangbar .ausfallsbuerge li ln { Lage.ohneAnlass with unbekannterAufenthalt := true, glaeubigerNachlaessig := .offen } = .offen := by
  cases li <;> cases ln <;> decide

/-- **Befund (Lesarten zu § 1356, Nachlässigkeit):** Die Lesarten weichen nur ab, wenn das Insolvenzverfahren die Ausnahme trägt und die Nachlässigkeit nicht ausgeschlossen ist. -/
theorem lesarten_nachlaessigkeit_weichen_nur_bei_insolvenz_ab (li : LesartInsolvenz) (lage : Lage)
    (h : ausnahme li .nurBeiUnbekanntemAufenthalt lage ≠ ausnahme li .beiBeidenAusnahmen lage) :
    insolvenzGleich li lage = true ∧ lage.glaeubigerNachlaessig ≠ .nein := by
  refine Classical.byContradiction fun hc => h ?_
  have hx : ∀ (i a : Bool) (n : Wertung), ¬(i = true ∧ n ≠ .nein) →
      oder (ofBool i) (und (ofBool a) (nicht n)) = und (oder (ofBool i) (ofBool a)) (nicht n) := by
    intro i a n hc
    cases i <;> cases a <;> cases n <;> simp_all [Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]
  simp only [ausnahme]
  exact hx _ _ _ hc

/-- **Befund (Lesarten zu § 1356, Nachlässigkeit), Nicht-Leerheit:** Eröffnetes Insolvenzverfahren und nachlässiger Gläubiger: Ausfallsbürge belangbar nach der ersten, nicht nach der zweiten Lesart. -/
theorem lesarten_nachlaessigkeit_beispiel :
    belangbar .ausfallsbuerge .nurEroeffnung .nurBeiUnbekanntemAufenthalt { Lage.ohneAnlass with insolvenzEroeffnet := true, glaeubigerNachlaessig := .ja } = .ja ∧
    belangbar .ausfallsbuerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with insolvenzEroeffnet := true, glaeubigerNachlaessig := .ja } = .nein := by
  decide

/-- **Befund (Lesarten zu § 1356, Insolvenz):** Die Lesarten weichen nur ab, wenn das Verfahren mangels Vermögens nicht eröffnet wurde und es nicht eröffnet ist. -/
theorem lesarten_insolvenz_weichen_nur_bei_abweisung_ab (lage : Lage)
    (h : insolvenzGleich .nurEroeffnung lage ≠ insolvenzGleich .auchAbweisungMangelsVermoegen lage) :
    lage.insolvenzEroeffnet = false ∧ lage.mangelsVermoegenNichtEroeffnet = true := by
  simp only [insolvenzGleich] at h
  cases h1 : lage.insolvenzEroeffnet <;> cases h2 : lage.mangelsVermoegenNichtEroeffnet <;> simp_all

/-- **Befund (Lesarten zu § 1356, Insolvenz), Nicht-Leerheit:** Konkurs mangels Vermögens nicht eröffnet: Ausfallsbürge belangbar nach der zweiten, nicht nach der ersten Lesart. -/
theorem lesarten_insolvenz_beispiel :
    belangbar .ausfallsbuerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with mangelsVermoegenNichtEroeffnet := true } = .nein ∧
    belangbar .ausfallsbuerge .auchAbweisungMangelsVermoegen .beiBeidenAusnahmen { Lage.ohneAnlass with mangelsVermoegenNichtEroeffnet := true } = .ja := by
  decide

/-- **Befund (Nicht-Leerheit):** Jede Art kommt mit jedem Ausgang vor, soweit er möglich ist: Bürge und Zahler nur „ja“; der einfache Bürge „ja“ und „nein“ (und „offen“ über die offene Nachlässigkeit bei unbekanntem Aufenthalt); der Ausfallsbürge „ja“, „nein“ und „offen“. -/
theorem inanspruchnahme_beispiele :
    belangbar .buergeUndZahler .nurEroeffnung .beiBeidenAusnahmen Lage.ohneAnlass = .ja ∧
    belangbar .buerge .nurEroeffnung .beiBeidenAusnahmen Lage.ohneAnlass = .nein ∧
    belangbar .buerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with einmahnung := .vorausgegangen, hauptschuldnerNichtErfuellt := true } = .ja ∧
    belangbar .buerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with unbekannterAufenthalt := true, glaeubigerNachlaessig := .offen } = .offen ∧
    belangbar .ausfallsbuerge .nurEroeffnung .beiBeidenAusnahmen Lage.ohneAnlass = .nein ∧
    belangbar .ausfallsbuerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with vergeblichVollstreckt := true } = .ja ∧
    belangbar .ausfallsbuerge .nurEroeffnung .beiBeidenAusnahmen { Lage.ohneAnlass with exekutionAussichtslos := .offen } = .offen := by
  decide

end AustrianLawLean.ABGB.BuergschaftInanspruchnahme
