import AustrianLawLean.ABGB.Fund

/-!
# Schatzfund durch Arbeitsleute, Beute, Rettung einer fremden beweglichen Sache (§§ 401, 402, 403 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 401 (`NOR12018129`), § 402 (`NOR12018130`) und § 403 (`NOR12018131`), alle unverändert seit 1. Jänner 1812. Fund und Schatz (§§ 388 bis 400) stehen in `ABGB.Fund` (dort § 399: Finder und Grundeigentümer je die Hälfte), die Zueignung in `ABGB.Zueignung`, die Geschäftsführung ohne Auftrag (§§ 1035 ff) in `ABGB.GeschaeftsfuehrungOhneAuftrag`.

Zitate:
* **§ 401 ABGB:** „Finden Arbeitsleute zufälliger Weise einen Schatz, so gebührt ihnen als Findern ein Drittheil davon. Sind sie aber von dem Eigenthümer ausdrücklich zur Aufsuchung eines Schatzes gedungen worden, so müssen sie sich mit ihrem ordentlichen Lohne begnügen.“
* **§ 402 ABGB:** „Ueber das Recht der Beute und der von dem Feinde zurück erbeuteten Sachen, sind die Vorschriften in den Kriegsgesetzen enthalten.“
* **§ 403 ABGB:** „Wer eine fremde bewegliche Sache von dem unvermeidlichen Verluste oder Untergange rettet, ist berechtigt, von dem rückfordernden Eigenthümer den Ersatz seines Aufwandes, und eine verhältnismäßige Belohnung von höchstens Zehen von Hundert zu fordern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 401 (1 Treffer, gelesen), § 402 (5 Treffer, alle gelesen), § 403 (7 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 401:** Der einzige Rechtssatz, **RS0015031** (`ECLI:AT:OGH0002:1949:RS0015031`, 3 Os 160/49), lautet: »Das seit Jahren im früheren Kampfgelände liegende verlassene Wehrmachtgerät ist regelmäßig zwar gewahrsamlos, aber nicht herrenlos.« Er betrifft nicht den Wortlaut der Bestimmung; nicht verwertet. Zum Drittel und zum ordentlichen Lohn der Arbeitsleute gibt es im RIS keinen Rechtssatz.
* **§ 402:** Die fünf Rechtssätze (**RS0038043, RS0037802, RS0012738, RS0038255, RS0012737**) betreffen Beute, Beschlagnahme und Veräußerung durch die Besatzungsmächte der Nachkriegszeit (etwa »Durch Übergabe eines Beutestückes von Seiten eines Angehörigen einer Besatzungsmacht wird Eigentum nicht erworben.«, RS0012737). Sie sind gelesen und nicht modelliert; § 402 verweist auf die Kriegsgesetze.
* **§ 403, OGH RS0012008** (`ECLI:AT:OGH0002:1954:RS0012008`, 1 Ob 835/54): »§ 403 ABGB erkennt neben dem Aufwandersatz einen Belohnungsanspruch ausdrücklich nur für die Rettung fremder beweglicher Sachen zu, während sowohl nach den §§ 1036 ff ABGB wie nach § 1043 ABGB ein Aufwandersatz allein vorgesehen ist. Eine Ausdehnung des § 403 ABGB bzw eine analoge Anwendung dieser Vorschrift auf die Rettung unbeweglicher Sachen entgegen dem ausdrücklichen, bewußt einschränkenden, gesetzlichen Wortlaut ist nicht möglich.« Das trägt `anspruchGrund403` (nur bewegliche Sachen).
* **§ 403, OGH RS0012004** (`ECLI:AT:OGH0002:1951:RS0012004`, 4 Ob 89/51): »Wer auf Grund einer durch Gesetz oder Vertrag begründeten Pflicht zur Erhaltung fremden Vermögens Rettungshandlungen vorgenommen hat, kann nicht als Geschäftsführer ohne Auftrag angesehen werden und hat daher auch keinen Anspruch auf Bergelohn.« Das trägt `belohnungMoeglich403` (Parameter `rettungAufGrundPflicht`).
* **§ 403, OGH RS0012009** (`ECLI:AT:OGH0002:1954:RS0012009`, 2 Ob 239/54): Berechnung des Bergelohns für einen aus der Salzach gezogenen Stahlträger: »Es ist auch der Zeitverlust und Verdienstentgang zu vergüten, den der Retter durch die Bergearbeit erlitten hat.« Ob als Aufwand oder als Belohnung, sagt der Rechtssatz nicht; das Modell nimmt den Aufwand als Parameter. **RS0011037:** Für die Einforderung der Bergekosten einer Feuerwehr nach einem Verkehrsunfall sei der ordentliche Rechtsweg zulässig. **RS0012739, RS0014149, RS0012102:** gelesen (Devisenrecht, Juwelierpflicht, »Finderlohn oder Bergelohn?«), nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 401 „ein Drittheil davon“: Der Wortlaut sagt nicht, wer den Rest des Schatzes erhält (der Grundeigentümer oder nach § 399 geteilt) und wie ein Cent-Rest aufzuteilen ist. Das Modell führt nur das Drittel der Arbeitsleute (abgerundet auf ganze Cent) und stellt es zur Finderhälfte nach § 399 ins Verhältnis (`drittel_weniger_als_finderhaelfte`); die Verteilung des Rests ist nicht modelliert.
* § 401 „ausdrücklich zur Aufsuchung eines Schatzes gedungen“: Ob „ausdrücklich“ auch eine bloße Auftragslage („Suchen nach Altmetall“) erfasst, sagt der Wortlaut nicht; das Modell nimmt die Tatsache `ausdruecklichGedungen` als gegeben.
* § 403 „von höchstens Zehen von Hundert“: Die Bezugsgröße der zehn Hundertteile nennt der Wortlaut nicht (Wert der geretteten Sache oder Aufwand). Das Modell führt beide Lesarten (`Bezug`, `lesarten_bezug_weichen_ab`); eine Entscheidung dazu ist in den gelesenen Rechtssätzen nicht erkennbar.
* § 403 „unvermeidlichen Verluste oder Untergange“: Wann der Verlust oder Untergang unvermeidlich ist, ist eine Wertung (`unvermeidlich`).

## Befunde

* **§ 401: Arbeitsleute, die einen Schatz zufällig finden, erhalten ein Drittel davon, weniger als die Finderhälfte nach § 399; wer ausdrücklich zur Aufsuchung gedungen ist, nur den ordentlichen Lohn (`anspruch401`, `betrag401`, `zufaellig_drittel`, `gedungen_nur_lohn`, `drittel_hoechstens`, `drittel_weniger_als_finderhaelfte`, `kein_schatz_nicht_geregelt`).**
* **§ 403: Aufwandsersatz und Belohnung von höchstens zehn Hundertteilen für die Rettung einer fremden beweglichen Sache vom rückfordernden Eigentümer; nicht bei unbeweglichen Sachen, nicht bei Rettung aufgrund einer Pflicht (`anspruchGrund403`, `unbeweglich_kein_anspruch`, `ohne_rueckforderung_kein_anspruch`, `belohnungMoeglich403`, `pflicht_keine_belohnung`, `hoechstbelohnung`, `grenze_zehn_hundertteile`, `lesarten_bezug_weichen_ab`).**

**Annahmen:** (1) Der Schatz ist durch `Fund.istSchatz` (§ 398) bestimmt; Zufälligkeit und ausdrückliche Dingung sind Tatsachen der Eingabe, die Unvermeidlichkeit des Verlusts ist eine Wertung (`Wertung`, ohne Voreinstellung). (2) Beträge in Cent, Abrundung auf ganze Cent (das Gesetz sagt nichts zur Rundung). (3) Der Aufwand ist Parameter; Zeitverlust und Verdienstentgang (RS0012009) sind darin nicht gesondert geführt.

## Nicht modelliert

* Die Verteilung des übrigen Schatzes bei Fund durch Arbeitsleute (§ 399 mit § 401), die Anzeige und Verwahrung des Schatzes (§ 398), die Verwirkung nach § 400 (siehe `ABGB.Fund`), das Beuterecht und die Kriegsgesetze (§ 402), die Höhe des Aufwands und der verhältnismäßigen Belohnung im Einzelfall, die Rettung unbeweglicher Sachen (§§ 1036 ff) und der Rechtsweg für Bergekosten (RS0011037).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 401 bis 403 ABGB (Schatz, Dritteil für zufälliges Finden, Belohnung bei Rettung), OGH RS0012008, RS0012004 | `zufaellig_drittel`, `gedungen_nur_lohn`, `drittel_hoechstens`, `drittel_weniger_als_finderhaelfte`, `grenze_zehn_hundertteile`, `lesarten_bezug_weichen_ab`

namespace AustrianLawLean.ABGB.SchatzArbeitsleuteRettung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 401: Arbeitsleute und der Schatz -/

/-- Der Anspruch der Arbeitsleute nach § 401. -/
inductive Anspruch401 where
  /-- Ein Drittel des Schatzes (zufälliger Fund). -/
  | drittel
  /-- Nur der ordentliche Lohn (ausdrücklich zur Aufsuchung gedungen). -/
  | nurLohn
  /-- § 401 regelt den Fall nicht (etwa kein Schatz, kein zufälliger Fund und nicht gedungen). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 401: Der Anspruch der Arbeitsleute. `schatz`: Die gefundene Sache ist ein Schatz (`Fund.istSchatz`, § 398); `zufaellig`: Sie haben ihn zufällig gefunden; `ausdruecklichGedungen`: Sie sind vom Eigentümer ausdrücklich zur
    Aufsuchung eines Schatzes gedungen worden. Ist ausdrücklich gedungen, bleibt es beim ordentlichen Lohn, auch wenn der Fund zufällig war. -/
def anspruch401 (schatz zufaellig ausdruecklichGedungen : Bool) : Anspruch401 :=
  if !schatz then .nichtGeregelt
  else if ausdruecklichGedungen then .nurLohn
  else if zufaellig then .drittel
  else .nichtGeregelt

/-- § 401: Der Betrag in Cent. `schatzwert`: Wert des Schatzes; `lohn`: der ordentliche Lohn der Arbeitsleute. Das Drittel wird auf ganze Cent abgerundet. -/
def betrag401 (a : Anspruch401) (schatzwert lohn : Nat) : Nat :=
  match a with
  | .drittel => schatzwert / 3
  | .nurLohn => lohn
  | .nichtGeregelt => 0

/-- **Befund (§ 401 Satz 1):** Wer als Arbeitsmann zufällig einen Schatz findet und nicht ausdrücklich zur Aufsuchung gedungen ist, hat Anspruch auf ein Drittel. -/
theorem zufaellig_drittel : anspruch401 true true false = .drittel := rfl

/-- **Befund (§ 401 Satz 2):** Wer ausdrücklich zur Aufsuchung gedungen ist, bekommt nur den ordentlichen Lohn, nicht den Schatzanteil, auch bei zufälligem Fund. -/
theorem gedungen_nur_lohn (z : Bool) (w l : Nat) :
    anspruch401 true z true = .nurLohn ∧ betrag401 (anspruch401 true z true) w l = l := by
  cases z <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 401 „einen Schatz“):** Ist die gefundene Sache kein Schatz im Sinn des § 398, regelt § 401 nichts. -/
theorem kein_schatz_nicht_geregelt (z g : Bool) : anspruch401 false z g = .nichtGeregelt := by
  cases z <;> cases g <;> rfl

/-- **Befund (§ 401 „ein Drittheil“):** Das Drittel beträgt genau ein Drittel (abgerundet): Es ist höchstens ein Drittel des Wertes und weniger als einen Cent darunter, bei durch drei teilbarem Wert genau ein Drittel. -/
theorem drittel_hoechstens (w : Nat) :
    3 * betrag401 .drittel w 0 ≤ w ∧ w < 3 * betrag401 .drittel w 0 + 3 := by
  simp only [betrag401]
  omega

/-- **Befund (§ 401 mit § 399):** Das Drittel der Arbeitsleute ist nie mehr als die Hälfte, die der Finder nach § 399 erhielte (`Fund.schatzteilung`). -/
theorem drittel_weniger_als_finderhaelfte (w : Nat) :
    betrag401 .drittel w 0 ≤ (Fund.schatzteilung { wert := w }).finder := by
  simp [betrag401, Fund.schatzteilung]
  omega

/-- **Befund (§ 401 mit § 398):** Ein Schatz im Sinn des § 398 ist Voraussetzung: Kostbare Sachen, deren Eigentümer noch erfahrbar ist, sind kein Schatz, und die Arbeitsleute haben nach § 401 keinen Anspruch. -/
theorem erfahrbarer_eigentuemer_kein_drittel (z g : Bool) :
    anspruch401 (Fund.istSchatz true false) z g = .nichtGeregelt := by
  cases z <;> cases g <;> rfl

/-- **Beispiele (§ 401):** Bei einem Schatz von 10 000 Euro (1 000 000 Cent) erhalten zufällig findende Arbeitsleute 333 333 Cent; die Finderhälfte nach § 399 wären 500 000. Ausdrücklich gedungen: nur der Lohn, hier 15 000 Cent. -/
theorem beispiele_401 :
    betrag401 (anspruch401 true true false) 1000000 15000 = 333333 ∧
    betrag401 (anspruch401 true false true) 1000000 15000 = 15000 ∧
    betrag401 (anspruch401 true false false) 1000000 15000 = 0 ∧
    (Fund.schatzteilung { wert := 1000000 }).finder = 500000 := by
  decide

/-! ## § 403: Rettung einer fremden beweglichen Sache -/

/-- § 403: Besteht der Anspruch auf Aufwandsersatz gegen den rückfordernden Eigentümer? Die Sache ist beweglich (`beweglich`, RS0012008) und fremd (`fremd`), der Eigentümer fordert sie zurück (`eigentuemerFordertZurueck`),
    und der Retter hat sie von unvermeidlichem Verlust oder Untergang gerettet (`unvermeidlich`, Wertung). -/
def anspruchGrund403 (beweglich fremd eigentuemerFordertZurueck : Bool) (unvermeidlich : Wertung) : Wertung :=
  und (ofBool (beweglich && fremd && eigentuemerFordertZurueck)) unvermeidlich

/-- **Befund (§ 403 „bewegliche Sache“, RS0012008):** Für die Rettung unbeweglicher Sachen gibt § 403 keinen Anspruch, auch bei feststehender Unvermeidlichkeit. -/
theorem unbeweglich_kein_anspruch (f e : Bool) (u : Wertung) : anspruchGrund403 false f e u = nein := by
  cases f <;> cases e <;> cases u <;> rfl

/-- **Befund (§ 403 „von dem rückfordernden Eigenthümer“):** Fordert der Eigentümer die Sache nicht zurück, besteht der Anspruch nicht. -/
theorem ohne_rueckforderung_kein_anspruch (b f : Bool) (u : Wertung) : anspruchGrund403 b f false u = nein := by
  cases b <;> cases f <;> cases u <;> rfl

/-- § 403 mit RS0012004: Kann der Retter außer dem Aufwand die Belohnung fordern? Nicht, wenn er aufgrund einer gesetzlichen oder vertraglichen Pflicht zur Erhaltung fremden Vermögens gerettet hat
    (`rettungAufGrundPflicht`). -/
def belohnungMoeglich403 (grund : Wertung) (rettungAufGrundPflicht : Bool) : Wertung :=
  und grund (ofBool (!rettungAufGrundPflicht))

/-- **Befund (RS0012004):** Wer aufgrund einer Pflicht rettet, hat keinen Anspruch auf Belohnung, auch wenn der Grund des Anspruchs feststeht. -/
theorem pflicht_keine_belohnung (g : Wertung) : belohnungMoeglich403 g true = nein := by
  cases g <;> rfl

/-- Die Bezugsgröße der zehn Hundertteile (siehe Wortlautfragen im Dateikopf). -/
inductive Bezug where
  /-- Wert der geretteten Sache. -/
  | wertDerSache
  /-- Aufwand des Retters. -/
  | aufwand
  deriving DecidableEq, Repr

/-- § 403 „höchstens Zehen von Hundert“: Die höchste Belohnung in Cent, je nach Bezugsgröße (`wertSache`, `aufwand` in Cent), auf ganze Cent abgerundet. -/
def hoechstbelohnung (b : Bezug) (wertSache aufwand : Nat) : Nat :=
  (match b with
   | .wertDerSache => wertSache
   | .aufwand => aufwand) / 10

/-- **Befund (§ 403 „Zehen von Hundert“, Grenze beidseitig):** Die Höchstbelohnung ist ein Zehntel der Bezugsgröße, abgerundet: zehnmal sie ist höchstens die Bezugsgröße, und die Bezugsgröße liegt unter zehnmal sie plus zehn. -/
theorem grenze_zehn_hundertteile (b : Bezug) (w a : Nat) :
    10 * hoechstbelohnung b w a ≤ (match b with | .wertDerSache => w | .aufwand => a) ∧
      (match b with | .wertDerSache => w | .aufwand => a) < 10 * hoechstbelohnung b w a + 10 := by
  cases b <;> simp only [hoechstbelohnung] <;> omega

/-- **Befund (Wortlautfrage „Zehen von Hundert“):** Die Lesarten gehen auseinander: Bei einer Sache von 1 000 Euro (100 000 Cent), gerettet mit einem Aufwand von 100 Euro (10 000 Cent), sind es nach dem Wert der Sache höchstens
    100 Euro, nach dem Aufwand höchstens 10 Euro. -/
theorem lesarten_bezug_weichen_ab :
    hoechstbelohnung .wertDerSache 100000 10000 = 10000 ∧ hoechstbelohnung .aufwand 100000 10000 = 1000 := by
  decide

/-- **Beispiele (§ 403):** Eine bewegliche fremde Sache wird gerettet und zurückgefordert: Anspruch bei feststehender Unvermeidlichkeit, nicht bei feststehender Vermeidbarkeit, offen bei offener Wertung; bei 999 Cent Bezugsgröße
    höchstens 99 Cent, bei 10 Cent einer. -/
theorem beispiele_403 :
    anspruchGrund403 true true true ja = ja ∧ anspruchGrund403 true true true nein = nein ∧ anspruchGrund403 true true true offen = offen ∧
    belohnungMoeglich403 ja false = ja ∧ hoechstbelohnung .wertDerSache 999 0 = 99 ∧ hoechstbelohnung .wertDerSache 10 0 = 1 ∧
    hoechstbelohnung .wertDerSache 9 0 = 0 := by
  decide

end AustrianLawLean.ABGB.SchatzArbeitsleuteRettung
