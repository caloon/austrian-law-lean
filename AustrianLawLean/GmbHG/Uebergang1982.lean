import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GmbHG.Aufsichtsrat30h
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Uebergang1980

/-!
# Übergangsbestimmungen aus BGBl. Nr. 371/1982 (Art. 5, Art. 6 GmbHG)

Das Modul rechnet die Übergangsbestimmungen des Gesellschaftsrechtsänderungsgesetzes 1982: das Inkrafttreten am 1. Jänner 1983 (Art 5 Abs 1), das gleichzeitige Außerkrafttreten widersprechender Bestimmungen in Satzung und Gesellschaftsvertrag (Abs 2), die Zustimmungspflicht des Aufsichtsrats für alle Geschäfte der Z 1, 2 und 4 bis 6 des § 30j Abs 5, wenn bis 31. Dezember 1983 keine Betragsgrenzen festgesetzt sind (Abs 3), und den Inhalt von Verweisen in anderen Bundesgesetzen und Verordnungen (Art 6). Der Termin wird wie in `GmbHG.Uebergang1980` mit dem um 400 Jahre verschobenen Kalender gerechnet (`Uebergang1980.tag1980`). Abgeglichen werden `GmbHG.Gesellschaftsvertrag4` und `GmbHG.Aufsichtsrat30h`; die älteren Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 5 (`NOR12160173`), Art. 6 (`NOR12160174`).

Zitate:
* **Art. 5 GmbHG (BGBl. Nr. 371/1982):**
  * Art 5 Abs 1: „Dieses Bundesgesetz tritt mit dem 1. Jänner 1983 in Kraft.“
  * Art 5 Abs 2: „Diesen Vorschriften widersprechende Bestimmungen der Satzung einer Aktiengesellschaft oder des Gesellschaftsvertrages einer Gesellschaft mit beschränkter Haftung treten gleichzeitig außer Kraft.“
  * Art 5 Abs 3: „Sind bis 31. Dezember 1983 in den Fällen des § 95 Abs. 5 Z 1, 2 und 4 bis 6 des Aktiengesetzes 1965 und § 30j Abs. 5 Z 1, 2 und 4 bis 6 des Gesetzes über Gesellschaften mit beschränkter Haftung keine Betragsgrenzen festgesetzt worden, so sind ab diesem Zeitpunkt alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrats zu unterwerfen.“
* **Art. 6 GmbHG (BGBl. Nr. 371/1982):**
  * Art 6: „Soweit in anderen Bundesgesetzen oder in Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz. Die Volltextsuche „BGBl 1982/371“ und „GesRÄG 1982“ und die Normabfrage „GesRÄG ArtV“ ergaben je 0 Treffer; das heißt nur, dass unter diesen Abfragen nichts verzeichnet ist. Zu Art V Abs 3 GesRÄG äußern sich zwei Rechtssätze, die das RIS unter § 30j Abs 5 GmbHG führt (Abfrage „GmbHG §30j“, gelesen; schon in `GmbHG.Aufsichtsrat30h` zitiert). Zu Art 6: nichts gefunden. VwGH/VfGH: nicht abgefragt.
* Art. 5 Abs 3, OGH **RS0059893** (`ECLI:AT:OGH0002:1991:RS0059893`, 8Ob595/90 (8Ob596/90); 1991-12-19): »Der OGH teilt zur Frage der Gesetzmäßigkeit der mangelnden Angabe von Betragsgrenzen im Gesellschaftsvertrag für die der Zustimmung des Aufsichtsrats bedürftigen Geschäfte der Gesellschaft in den Fällen des § 30 j Abs 5 Z 4-6 GmbHG die in Beziehung auf die Übergangsbestimmung des Art V Abs 3 GesRÄG vertretene Ansicht, daß nach dem eindeutig erkennbaren wahren Sinn der unzweifelhaft mißglückten Formulierung des maßgeblichen Gesetzeswortlautes ab 31.12.1983 alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrates zu unterwerfen sind, soweit in der Satzung keine Betragsgrenzen festgesetzt wurden, und daß auch nach dem 31.12.1983 neugefaßte Gesellschaftsverträge, keine die Gültigkeit dieser Beschlußfassung berührenden Betragsgrenzen für die Gültigkeit dieser Beschlußfassung berührenden Betragsgrenzen für die gemäß § 30 j Abs 5 Z 4-6 GmbHG aufsichtsratszustimmungspflichtigen Geschäfte angeben müssen.« Einordnung: Über den Wortlaut hinaus; die Pflicht gilt schon am 31. Dezember 1983 und, soweit keine Grenzen festgesetzt ‚wurden‘, nicht mehr nach einer Festsetzung (siehe Spannungen); `zustimmungNachA5` mit `SichtA5.rechtsprechung`.
* Art. 5 Abs 3, OGH **RS0059918** (`ECLI:AT:OGH0002:1991:RS0059918`, 8Ob595/90 (8Ob596/90); 1991-12-19): »die wahre Sanktion auf diesen Mangel des Gesellschaftsvertrages ist in der Übergangsbestimmung des Art V Abs 3 GesRÄG zu sehen, wonach als Folge dieses Satzungsmangels jene Geschäfte ohne Rücksicht auf Betragsbegrenzungen ausnahmslos der Zustimmungspflicht unterstellt sind.« Einordnung: Bestätigt die Rechtsfolge des Abs 3 (alle Geschäfte zustimmungspflichtig, `zustimmungA5_grenze`); die lex imperfecta selbst rechnet `GmbHG.Aufsichtsrat30h`. Quelle, kein eigener Rechtssatz.

## Spannungen

### Zustimmungspflicht schon am 31. Dezember 1983 und bis zur Festsetzung von Grenzen
**Art:** Ergänzung

**Wortlaut:** Art 5 Abs 3 GmbHG: „Sind bis 31. Dezember 1983 in den Fällen des § 95 Abs. 5 Z 1, 2 und 4 bis 6 des Aktiengesetzes 1965 und § 30j Abs. 5 Z 1, 2 und 4 bis 6 des Gesetzes über Gesellschaften mit beschränkter Haftung keine Betragsgrenzen festgesetzt worden, so sind ab diesem Zeitpunkt alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrats zu unterwerfen.“ (`NOR12160173`)

**Rechtsprechung:** OGH RS0059893, 8Ob595/90 vom 19. 12. 1991: »ab 31.12.1983 alle in den vorerwähnten Bestimmungen genannten Geschäfte der Zustimmung des Aufsichtsrates zu unterwerfen sind, soweit in der Satzung keine Betragsgrenzen festgesetzt wurden«

**Modell:** Nach dem Wortlaut ist offen, ob ‚ab diesem Zeitpunkt‘ den 31. Dezember 1983 selbst umfasst (Grenzen können an diesem Tag noch festgesetzt werden), und Abs 3 sagt nicht, ob die Pflicht nach einer späteren Festsetzung endet (beides `offen`). Nach RS0059893 gilt die Pflicht ab dem 31. Dezember 1983 (`besteht`) und nur, ‚soweit‘ keine Grenzen festgesetzt wurden; dass sie mit einer späteren Festsetzung endet, ist eine Folgerung des Modells (‚nicht geregelt‘). `zustimmungNachA5` rechnet beide Sichten, `zustimmungA5_sichten` zeigt die Unterschiede.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Termin ‚bis 31. Dezember 1983‘:** Der Tag war ein Samstag. Das Modell rechnet ihn wie in `GmbHG.Uebergang1980` mit offenem Rahmen der Verschiebung (bis Montag, 2. Jänner 1984; `zustimmungA5_samstag`); eine Festsetzung im Rahmen gibt für die Tage davor `offen`.
* **Art 6, ‚entsprechende Bestimmungen‘:** Ob es eine entsprechende Bestimmung gibt, ist Wertung (`verweisA6`); für Verweise in anderen Vorschriften als Bundesgesetzen und Verordnungen sagt Art 6 nichts.

## Befunde

Das Modul `Uebergang1982` bildet Art 5 und 6 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Grenzen (`inKraftA5_grenze`, `zustimmungA5_grenze`):** Am 31. Dezember 1982 ist das Gesetz nicht in Kraft, am 1. Jänner 1983 schon; ohne Betragsgrenzen sind die Geschäfte der Z 1, 2 und 4 bis 6 am 30. Dezember 1983 nicht erfasst, am 31. Dezember `offen` (Sichten verschieden), ab dem 1. Jänner 1984 zustimmungspflichtig; Z 3 und Z 7 nennt Abs 3 nicht.
* **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (`vertragsbestimmungA5_wie_4`):** Ab dem Inkrafttreten rechnet Art 5 Abs 2 für jede Wertung dasselbe wie `Gesellschaftsvertrag4.bestimmungWiderDasGesetz4`.
* **Abweichung von `GmbHG.Aufsichtsrat30h` (`zustimmungA5_und_30j`):** Ohne Grenzen gibt `Aufsichtsrat30h.zweiGrenzen30j` nach dem Wortlaut des § 30j `offen`; Art 5 Abs 3 gibt nach dem 31. Dezember 1983 in beiden Sichten `besteht`. Die Übergangsbestimmung schließt damit für Altverträge die Lücke, die das ältere Modul offen lässt.
* **Sichten (`zustimmungA5_sichten`, `zustimmungA5_samstag`):** siehe Spannungen.

**Annahmen:**

* Kodierung: Pflicht oder Folge = `besteht`; Außerkrafttreten und ‚tritt … in Kraft‘ vor dem Tag = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘. ‚tritt mit dem 1. Jänner 1983 in Kraft‘ gilt ab Beginn dieses Tages.
* Die Ziffern des § 30j Abs 5 liest das Modell in der Zählung von `Aufsichtsrat30h.Ziffer30j`, also der geltenden Fassung; die Fassung von 1982 ist nicht gelesen (eine Abfrage des RIS zum Stand 1. Juni 1983 ergab nichts). Satzung (AG) und Gesellschaftsvertrag (GmbH) folgen derselben Regel; das Aktiengesetz ist nicht eigens modelliert.
* Der Tag der Festsetzung ist der Tag, an dem die Grenzen wirksam festgesetzt sind (Eingabe); ob dafür die Eintragung nötig ist, rechnet das Modul nicht.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 20. Dezember 2026, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1982`): 40 Mutanten, 33 gültig, 31 getötet, 2 überlebt, 7 ungültig (Fehler in einer Definition). Von den zwei Überlebenden tötet jetzt `zustimmungA5_samstag` den einen (vertauschte Argumente von `Datum.lt` bei einer Festsetzung im Rahmen des Termins).

* **Überlebender (1), gleichwertig:** In `zustimmungA5` rechnet `b` mit der Sicht `wortlaut` statt `rechtsprechung`. Wo die Sichten auseinandergehen (31. Dezember 1983 ohne Grenzen, nach einer verspäteten Festsetzung), gibt schon der Wortlaut `offen`; sonst geben beide dasselbe. `zustimmungA5` gibt deshalb stets das Ergebnis des Wortlauts; die Rechtsprechung zeigt nur `zustimmungNachA5` (`zustimmungA5_sichten`).
* **Sätze ohne brechenden Mutanten:** `stichtage1982_gueltig` (die Mutanten der Stichtage bleiben gültige Tage; die Tage selbst prüfen `inKraftA5_grenze` und `zustimmungA5_grenze`).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** keine. **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind der Inhalt des § 95 Abs 5 AktG 1965 (gerechnet ist nur, dass für die Satzung einer AG dieselbe Regel gilt) und welche Bestimmungen anderer Vorschriften durch das Gesetz geändert oder aufgehoben wurden (Art 6; Eingabe). Alle vier Stellen sind mit `@key` zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 5, Art. 6 GmbHG (BGBl. Nr. 371/1982), OGH RS0059893, RS0059918 | `zustimmungA5_grenze`, `zustimmungA5_samstag`, `zustimmungA5_sichten`, `zustimmungA5_und_30j`, `vertragsbestimmungA5_wie_4`

namespace AustrianLawLean.GmbHG.Uebergang1982

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Uebergang1980 (tag1980 endeA3 rechtzeitigA3)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Ziffer30j)

/-! ## Inkrafttreten (Art 5 Abs 1 und 2) -/

/-- **Art 5 Abs 1:** der 1. Jänner 1983, mit dem das Bundesgesetz BGBl. Nr. 371/1982 in Kraft tritt. -/
def inKraft1983A5 : Datum := ⟨1983, 1, 1⟩

/-- **Art 5 Abs 3:** der 31. Dezember 1983. -/
def termin1983A5 : Datum := ⟨1983, 12, 31⟩

/-- **Art 5 Abs 1:** Ist das Bundesgesetz BGBl. Nr. 371/1982 am Tag `tag` in Kraft? Ab dem 1. Jänner 1983 `besteht`, davor `ausgeschlossen` (‚tritt mit … in Kraft‘ gilt ab Beginn dieses Tages, Kodierung wie im Kopf).
    * @key 10001720/art5/abs1 -/
def inKraftA5 (tag : KalenderTag) : Ausgang :=
  if Datum.lt tag.val inKraft1983A5 then .ausgeschlossen else .besteht

/-- **Art 5 Abs 2:** Ist eine Bestimmung der Satzung einer Aktiengesellschaft oder des Gesellschaftsvertrags einer GmbH am Tag `tag` noch in Kraft? Widerspricht sie den Vorschriften des Gesetzes (`widerspricht`, Wertung), tritt sie ‚gleichzeitig‘ mit ihm außer Kraft (`inKraftA5`): ab dem 1. Jänner 1983 `ausgeschlossen`; widerspricht sie nicht, oder vor diesem Tag, sagt Abs 2 nichts (‚nicht geregelt‘). Für Satzung und Gesellschaftsvertrag gilt dieselbe Regel; die Rechtsform ist deshalb keine Eingabe.
    * @key 10001720/art5/abs2 -/
def vertragsbestimmungA5 (widerspricht : Wertung) (tag : KalenderTag) : Ausgang :=
  if inKraftA5 tag = .besteht then ausschlussWenn widerspricht else .nichtGeregelt

/-! ## Betragsgrenzen bei zustimmungspflichtigen Geschäften (Art 5 Abs 3) -/

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive SichtA5 where
  /-- Der Wortlaut des Art 5 Abs 3. -/
  | wortlaut
  /-- OGH RS0059893 und RS0059918. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **Art 5 Abs 3:** Die Fälle, die Art 5 Abs 3 nennt: § 30j Abs 5 Z 1, 2 und 4 bis 6 GmbHG (ebenso § 95 Abs 5 AktG). Die Ziffern liest das Modell in der Zählung von `Aufsichtsrat30h.Ziffer30j` (Annahme, siehe Kopf).
    * @key 10001720/art5/abs3 -/
def erfasstA5 : Ziffer30j → Bool
  | .z1 | .z2 | .z4 | .z5 | .z6 => true
  | _ => false

/-- **Art 5 Abs 3 (eine Sicht):** Sind am Tag `tag` alle Geschäfte der Ziffer `z` der Zustimmung des Aufsichtsrats zu unterwerfen? Für Satzung (AG) und Gesellschaftsvertrag (GmbH) dieselbe Regel.
    * Ziffern außerhalb von Z 1, 2 und 4 bis 6: ‚nicht geregelt‘.
    * Keine Betragsgrenzen festgesetzt (`festsetzung` = `none`): vor dem 31. Dezember 1983 ‚nicht geregelt‘, danach `besteht`. Am 31. Dezember 1983 selbst: nach dem Wortlaut (‚bis 31. Dezember 1983 … ab diesem Zeitpunkt‘) `offen`, nach der Rechtsprechung schon an diesem Tag `besteht` (OGH RS0059893, siehe Kopf).
    * Grenzen festgesetzt am Tag `d`: rechtzeitig (Termin 31. Dezember 1983, ein Samstag; offener Rahmen `Uebergang1980.rechtzeitigA3`) ‚nicht geregelt‘. Später festgesetzt: bis zur Festsetzung wie ohne Grenzen; ab der Festsetzung sagt der Wortlaut nicht, ob die Pflicht endet (`offen`); nach RS0059893 (‚soweit in der Satzung keine Betragsgrenzen festgesetzt wurden‘) endet sie (‚nicht geregelt‘; Folgerung). Im Rahmen des Termins: `offen`, außer beide Fälle geben dasselbe.
    * @key 10001720/art5/abs3 -/
def zustimmungNachA5 (s : SichtA5) (z : Ziffer30j) (festsetzung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  if !erfasstA5 z then .nichtGeregelt
  else
    let ohne : Ausgang :=
      if Datum.lt tag.val termin1983A5 then .nichtGeregelt
      else if Datum.le tag.val termin1983A5 then
        (match s with
         | .wortlaut => .offen
         | .rechtsprechung => .besteht)
      else .besteht
    match festsetzung with
    | none => ohne
    | some d =>
      let spaeter : Ausgang := match s with
        | .wortlaut => .offen
        | .rechtsprechung => .nichtGeregelt
      match rechtzeitigA3 termin1983A5 d with
      | .ja => .nichtGeregelt
      | .nein => if Datum.lt tag.val d.val then ohne else spaeter
      | .offen =>
        if Datum.lt tag.val d.val then (if ohne = .nichtGeregelt then .nichtGeregelt else .offen)
        else spaeter

/-- **Art 5 Abs 3 (beide Sichten):** gleich, dann dieses Ergebnis; sonst `offen`.
    * @key 10001720/art5/abs3 -/
def zustimmungA5 (z : Ziffer30j) (festsetzung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  let a := zustimmungNachA5 .wortlaut z festsetzung tag
  let b := zustimmungNachA5 .rechtsprechung z festsetzung tag
  if a = b then a else .offen

/-! ## Verweise in anderen Vorschriften (Art 6) -/

/-- Wo der Verweis steht. -/
inductive QuelleA6 where
  | bundesgesetz
  | verordnung
  /-- Eine andere Vorschrift (etwa ein Landesgesetz oder ein Vertrag). -/
  | andere
  deriving DecidableEq, Repr

/-- **Art 6:** Erhält ein Verweis seinen Inhalt aus den entsprechenden Bestimmungen des Bundesgesetzes BGBl. Nr. 371/1982? Wenn er in einem anderen Bundesgesetz oder einer Verordnung steht und auf eine Bestimmung verweist, die das Gesetz geändert oder aufgehoben hat (`betroffen`), und es eine entsprechende Bestimmung gibt (`entsprechend`, Wertung): `besteht`. Sonst sagt Art 6 nichts (‚nicht geregelt‘).
    * @key 10001720/art6/t1 -/
def verweisA6 (q : QuelleA6) (betroffen : Bool) (entsprechend : Wertung) : Ausgang :=
  match q with
  | .andere => .nichtGeregelt
  | _ => if betroffen then folgeWenn entsprechend else .nichtGeregelt

/-! ## Sätze -/

/-- Die Stichtage sind gültige Kalendertage. -/
theorem stichtage1982_gueltig : inKraft1983A5.gueltig = true ∧ termin1983A5.gueltig = true := by decide

/-- **Art 5 Abs 1 und 2, Grenzen:** Am 31. Dezember 1982 nicht in Kraft, am 1. Jänner 1983 schon. Eine widersprechende Bestimmung tritt am 1. Jänner 1983 außer Kraft, am 31. Dezember 1982 regelt Abs 2 nichts; widerspricht sie nicht, auch nicht; offen: `offen`. -/
theorem inKraftA5_grenze :
    inKraftA5 (kt 1982 12 31) = .ausgeschlossen ∧ inKraftA5 (kt 1983 1 1) = .besteht ∧
    vertragsbestimmungA5 .ja (kt 1983 1 1) = .ausgeschlossen ∧ vertragsbestimmungA5 .ja (kt 1982 12 31) = .nichtGeregelt ∧
    vertragsbestimmungA5 .nein (kt 1983 1 1) = .nichtGeregelt ∧ vertragsbestimmungA5 .offen (kt 1983 1 1) = .offen := by
  decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 4 Abs 2):** Ab dem Inkrafttreten rechnet Art 5 Abs 2 für jede Wertung des Widerspruchs dasselbe wie `Gesellschaftsvertrag4.bestimmungWiderDasGesetz4`. -/
theorem vertragsbestimmungA5_wie_4 (w : Wertung) :
    vertragsbestimmungA5 w (kt 1983 1 1) = Gesellschaftsvertrag4.bestimmungWiderDasGesetz4 w := by
  cases w <;> decide

/-- **Art 5 Abs 3, Grenzen ohne Betragsgrenzen:** Z 4 am 30. Dezember 1983 ‚nicht geregelt‘, am 31. Dezember `offen` (Sichten verschieden), am 1. Jänner 1984 `besteht`. Z 3 und Z 7 erfasst Abs 3 nicht. -/
theorem zustimmungA5_grenze :
    zustimmungA5 .z4 none (kt 1983 12 30) = .nichtGeregelt ∧ zustimmungA5 .z4 none (kt 1983 12 31) = .offen ∧
    zustimmungA5 .z4 none (kt 1984 1 1) = .besteht ∧ zustimmungA5 .z1 none (kt 1984 1 1) = .besteht ∧
    zustimmungA5 .z2 none (kt 1984 1 1) = .besteht ∧ zustimmungA5 .z5 none (kt 1984 1 1) = .besteht ∧
    zustimmungA5 .z6 none (kt 1984 1 1) = .besteht ∧
    zustimmungA5 .z3 none (kt 1984 1 1) = .nichtGeregelt ∧ zustimmungA5 .z7 none (kt 1984 1 1) = .nichtGeregelt := by
  decide +kernel

/-- **Art 5 Abs 3, Termin am Samstag:** Der 31. Dezember 1983 war ein Samstag, der 1. Jänner 1984 ein Sonntag und Feiertag; der Rahmen reicht bis Montag, 2. Jänner 1984. Festsetzung am 31. Dezember: rechtzeitig (‚nicht geregelt‘). Am 2. Jänner: im Rahmen; am 1. Jänner `offen`, ab dem 2. Jänner (auch am 5. Jänner) nach der Rechtsprechung ‚nicht geregelt‘, nach dem Wortlaut `offen`. Am 3. Jänner: verspätet; am 2. Jänner `besteht`, ab dem 3. wie zuvor. -/
theorem zustimmungA5_samstag :
    endeA3 termin1983A5 = .offen (tag1980 ⟨1983, 12, 31⟩) (tag1980 ⟨1984, 1, 2⟩) ∧
    zustimmungA5 .z4 (some (kt 1983 12 31)) (kt 1984 3 1) = .nichtGeregelt ∧
    zustimmungA5 .z4 (some (kt 1984 1 2)) (kt 1984 1 1) = .offen ∧
    zustimmungNachA5 .rechtsprechung .z4 (some (kt 1984 1 2)) (kt 1984 1 2) = .nichtGeregelt ∧
    zustimmungNachA5 .wortlaut .z4 (some (kt 1984 1 2)) (kt 1984 1 2) = .offen ∧
    zustimmungNachA5 .rechtsprechung .z4 (some (kt 1984 1 2)) (kt 1984 1 5) = .nichtGeregelt ∧
    zustimmungA5 .z4 (some (kt 1984 1 3)) (kt 1984 1 2) = .besteht ∧
    zustimmungNachA5 .rechtsprechung .z4 (some (kt 1984 1 3)) (kt 1984 1 3) = .nichtGeregelt ∧
    zustimmungNachA5 .wortlaut .z4 (some (kt 1984 1 3)) (kt 1984 1 3) = .offen ∧
    zustimmungA5 .z4 (some (kt 1983 6 1)) (kt 1983 12 30) = .nichtGeregelt ∧
    zustimmungA5 .z4 (some (kt 1984 2 1)) (kt 1983 12 30) = .nichtGeregelt := by
  decide +kernel

/-- **Sichten zu Art 5 Abs 3 (OGH RS0059893):** Am 31. Dezember 1983 ohne Grenzen: nach dem Wortlaut `offen`, nach der Rechtsprechung `besteht`. Nach einer späteren Festsetzung: nach dem Wortlaut `offen`, nach der Rechtsprechung ‚nicht geregelt‘. -/
theorem zustimmungA5_sichten :
    zustimmungNachA5 .wortlaut .z4 none (kt 1983 12 31) = .offen ∧
    zustimmungNachA5 .rechtsprechung .z4 none (kt 1983 12 31) = .besteht ∧
    zustimmungNachA5 .wortlaut .z5 (some (kt 1985 1 1)) (kt 1985 6 1) = .offen ∧
    zustimmungNachA5 .rechtsprechung .z5 (some (kt 1985 1 1)) (kt 1985 6 1) = .nichtGeregelt ∧
    zustimmungNachA5 .wortlaut .z5 (some (kt 1985 1 1)) (kt 1984 6 1) = .besteht := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Aufsichtsrat30h` (§ 30j Abs 5 Z 4 und 5 ohne Grenzen):** Nach dem Wortlaut des § 30j gibt `Aufsichtsrat30h.zweiGrenzen30j` ohne Grenzen `offen`, nach RS0059893 `besteht`; Art 5 Abs 3 gibt nach dem 31. Dezember 1983 in beiden Sichten `besteht`. Für Z 1 ohne Grenze gibt schon `Aufsichtsrat30h.ueberGrenze30j` `besteht`. -/
theorem zustimmungA5_und_30j :
    Aufsichtsrat30h.zweiGrenzen30j false none none 1 1 = .offen ∧
    Aufsichtsrat30h.zweiGrenzen30j true none none 1 1 = .besteht ∧
    Aufsichtsrat30h.ueberGrenze30j none 1 = .besteht ∧
    zustimmungA5 .z4 none (kt 1984 1 1) = .besteht ∧ zustimmungA5 .z1 none (kt 1984 1 1) = .besteht := by
  decide +kernel

/-- **Art 6:** Ein Verweis in einem Bundesgesetz oder einer Verordnung auf eine geänderte Bestimmung, für die es eine entsprechende gibt: `besteht`; offen: `offen`; ohne entsprechende Bestimmung, ohne Änderung oder in einer anderen Vorschrift: ‚nicht geregelt‘. -/
theorem verweisA6_beispiele :
    verweisA6 .bundesgesetz true .ja = .besteht ∧ verweisA6 .verordnung true .ja = .besteht ∧
    verweisA6 .verordnung true .offen = .offen ∧ verweisA6 .bundesgesetz true .nein = .nichtGeregelt ∧
    verweisA6 .bundesgesetz false .ja = .nichtGeregelt ∧ verweisA6 .andere true .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.GmbHG.Uebergang1982
