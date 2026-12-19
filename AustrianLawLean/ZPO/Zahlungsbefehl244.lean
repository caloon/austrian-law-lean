import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Mahnverfahren245

/-!
# Zahlungsbefehl im Mahnverfahren und Einspruch (§ 244 und § 248 Abs 1 ZPO)

Das Modul prüft die Voraussetzungen und Hindernisse des Zahlungsbefehls (§ 244 Abs 1: ausschließlich Zahlung eines Geldbetrags bis 75 000 Euro, Erlassung ohne vorhergehende mündliche Verhandlung und ohne Vernehmung des Beklagten, durch die Unterlassung des Einspruchs bedingt, Vorrang des Zahlungsauftrags; Abs 2 Z 1 bis 4: die vier Fälle, in denen er nicht erlassen werden darf) und den Einspruch (§ 248 Abs 1: Berechtigung des Beklagten, Inhalt einer Klagebeantwortung). Die älteren Definitionen in `Verfahrensgang` (`mahnverfahren`) bleiben bestehen; dieses Modul unterscheidet die vier Gründe der Z 2 einzeln und trennt Tatsachen von Wertungen; der Satz `mahnausgang244_wie_mahnverfahren` beweist, dass beide für jede `Verfahrensgang.Mahnklage` denselben Ausgang liefern. Der Einspruch und seine Wirkung folgen `Mahnverfahren245` (§ 249): `bedingung244_wie_paragraph_249` und `lesart_leerer_einspruch_wie_paragraph_249` verbinden die Sätze. Die Frist des Einspruchs steht in `Notfristen464` und `Mahnverfahren245`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 244 (`NOR40106062`), § 248 (`NOR40030230`).

Zitate:
* **§ 244 ZPO:**
  * § 244 Abs 1: „In Rechtsstreitigkeiten über Klagen, mit denen ausschließlich die Zahlung eines 75 000 Euro nicht übersteigenden Geldbetrags begehrt wird, hat das Gericht ohne vorhergehende mündliche Verhandlung und ohne Vernehmung des Beklagten einen durch die Unterlassung des Einspruchs bedingten Zahlungsbefehl zu erlassen, sofern nicht ein Zahlungsauftrag zu erlassen ist (§§ 555 bis 559).“
  * § 244 Abs 2 Satz 1: „Ein Zahlungsbefehl darf nicht erlassen werden, wenn“
  * § 244 Abs 2 Z 1: „die Klage zurückzuweisen ist;“
  * § 244 Abs 2 Z 2: „die Forderung nach den Angaben in der Klage oder offenkundig (§ 269) nicht klagbar, noch nicht fällig, von einer Gegenleistung abhängig oder der Beklagte unbekannten Aufenthalts ist;“
  * § 244 Abs 2 Z 3: „der Beklagte seinen Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland hat;“
  * § 244 Abs 2 Z 4: „die Klage unschlüssig ist.“
* **§ 248 ZPO:**
  * § 248 Abs 1 Satz 1: „Gegen den Zahlungsbefehl steht dem Beklagten der Einspruch zu.“
  * § 248 Abs 1 Satz 2: „Dieser hat den Inhalt einer Klagebeantwortung zu haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "ZPO §244"` (10 Rechtssätze, gelesen) und `"ZPO §248"` (6 Rechtssätze, gelesen; VwGH und VfGH nicht abgefragt).

* **OGH RS0118193** (`ECLI:AT:OGH0002:2003:RS0118193`): »Ist die Klage nach ihrem Streitgegenstand rechtlich als Schuldklage und Pfandrechtsklage und nicht als reine Pfandrechtsklage (Hypothekarklage) zu qualifizieren und wird damit von der klagenden Partei ausschließlich die Zahlung eines 30.000 EUR nicht übersteigenden Geldbetrags begehrt, so ist dafür nach der ZVN 2002 das obligatorische Mahnverfahren vorgesehen.« Der Rechtssatz nennt noch die frühere Grenze von 30 000 Euro; heute gilt Abs 1 mit 75 000 Euro.
* **OGH RS0118320** (`ECLI:AT:OGH0002:2003:RS0118320`): »Die Hypothekarklage ist keine ausschließlich auf Geldzahlung lautende Klage.« Das Modell nimmt die Eigenschaft ‚ausschließlich Zahlung‘ als Eingabe (`nurGeldzahlung`); die Einordnung der Klage ist Sache des Aufrufers.
* **LG für ZRS Wien RWN0000029** (`ECLI:AT:LG00239:2017:RWN0000029`, zweite Instanz): »Sobald die Voraussetzungen für das obligatorische Mahnverfahren nach § 244 ZPO nur für eine beklagte Partei nicht vorliegen, ist dieses nicht anzuwenden. Der Beschluss ist daher aufzuheben und hinsichtlich aller Beklagter im ordentlichen Verfahren fortzufahren.« Das Modell führt das als eigene Lesart einer Instanz (`ausgangMehrereBeklagte`), nicht als Wortlaut.
* **LG Feldkirch RFE0000150** (`ECLI:AT:LG00929:2006:RFE0000150`, zweite Instanz): »Wird ein Zahlungsbefehl gegen einen laut Klage im Inland befindlichen Beklagten bewilligt, stellt sich jedoch bei Zustellung des Zahlungsbefehls heraus, dass dieser im Ausland wohnhaft ist, so ist der Zahlungsbefehl nicht aufzuheben, sondern zuzustellen.« Das betrifft die Lage nach der Erlassung; Z 3 knüpft an den Wohnsitz bei der Erlassung (`auslandsbezug`).
* **OGH RS0041463** (`ECLI:AT:OGH0002:1981:RS0041463`): »Der Zahlungsbefehl im Mahnverfahren wird der materiellen Rechtskraft teilhaftig.«
* **OLG Wien RW0000502** (`ECLI:AT:OLG0009:2011:RW0000502`, zweite Instanz): »Auch ein Einspruch, der nur die Information enthält, dass Einspruch erhoben werde („leerer Einspruch“), setzt den bedingten Zahlungsbefehl außer Kraft.«
* **OGH RS0120149** (`ECLI:AT:OGH0002:2005:RS0120149`): »Die Regelungen der ZPO über das Mahnverfahren (in der hier anzuwendenden Fassung durch die ZVN 2002) schließen die Nebenintervention in diesem Verfahren nicht aus. Daher kann an der Anwendbarkeit der §§ 17 - 20 ZPO und damit an der Legitimation des Nebenintervenienten zum Einspruch gegen den Zahlungsbefehl kein Zweifel bestehen (die Frage, ab wann ein Beitritt im Prozess und speziell im Mahnverfahren möglich ist, wurde offengelassen).«
* **OLG Wien RW0000374** (`ECLI:AT:OLG0009:2007:RW0000374`, zweite Instanz): »Nach Zustellung eines Zahlungsbefehles per Konkurseröffnung ist nach Fällung des Fortsetzungsbeschlusses die Erhebung eines Einspruches bzw der Ablauf der Einspruchsfrist abzuwarten. Der Einspruch ist der einzige im Gesetz vorgesehene Rechtsbehelf gegen einen Zahlungsbefehl, wird ein solcher nicht erhoben, erwächst der Zahlungsbefehl ipso iure in Rechtskraft.«

## Spannungen

### Inhalt des Einspruchs und leerer Einspruch
**Art:** Einschränkung

**Wortlaut:** § 248 Abs 1 Satz 2 ZPO (`NOR40030230`): „Dieser hat den Inhalt einer Klagebeantwortung zu haben.“

**Rechtsprechung:** OLG Wien RW0000502: »Auch ein Einspruch, der nur die Information enthält, dass Einspruch erhoben werde („leerer Einspruch“), setzt den bedingten Zahlungsbefehl außer Kraft.«

**Modell:** `wirkungEinspruch` gibt nach dem Wortlaut für einen Einspruch ohne den Inhalt einer Klagebeantwortung keine Rechtsfolge an (‚nicht geregelt‘: Satz 2 sagt nicht, was geschieht), nach dem Rechtssatz einer Instanz tritt die Wirkung auch beim leeren Einspruch ein (`besteht`). Der Satz `leerer_einspruch_wortlaut_und_rechtssatz` zeigt den Unterschied; eine Wertung über die höchstgerichtliche Linie ist nicht gelesen. `Mahnverfahren245.betragAusserKraft` folgt dem Rechtssatz (der leere Einspruch setzt den ganzen Zahlungsbefehl außer Kraft); dieses Modul führt beide Lesarten, damit der Unterschied sichtbar bleibt, und der Satz `lesart_leerer_einspruch_wie_paragraph_249` zeigt, dass die Lesart `rechtssatzLeererEinspruch` die von § 249 ist.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Ausschließlich‘ in Abs 1:** Das Wort nennt eine notwendige Bedingung des Zahlungsbefehls (nur Geldzahlung bis 75 000 Euro); fehlt sie, ist der Zahlungsbefehl nicht zu erlassen. Dass er bei erfüllten Voraussetzungen und ohne Hindernis zu erlassen ist, sagt die Pflicht „hat … zu erlassen“.
* **‚Offenkundig (§ 269)‘ in Z 2:** Die Gründe der Z 2 gelten nach den Angaben der Klage oder wenn die Tatsache bei Gericht offenkundig ist; das Modell führt jeden Grund als Eingabe, ohne zwischen den beiden Quellen zu unterscheiden.
* **Reihenfolge der Hindernisse:** Abs 2 nennt keine Reihenfolge; das Modell prüft sie in der Reihenfolge des Gesetzes, das gemeldete Hindernis ist nur der erste feststehende Grund (das Ergebnis ‚kein Zahlungsbefehl‘ hängt nicht davon ab, `kein_zahlungsbefehl_bei_jedem_hindernis`).
* **Nebenintervenient:** Die Einspruchsbefugnis folgt aus RS0120149 und den §§ 17 bis 20, nicht aus dem Wortlaut von § 248 Abs 1 Satz 1.

## Befunde

* **Grenze (`mahnverfahren244_grenze`):** Bei 75 000,00 Euro ist der Zahlungsbefehl zu erlassen, bei 75 000,01 Euro nicht.
* **Hindernisse (`kein_zahlungsbefehl_bei_jedem_hindernis`, `hindernis_schlaegt_offen`):** Jedes feststehende Hindernis der Z 1 bis 4 schließt den Zahlungsbefehl aus, auch wenn eine andere Wertung offen ist; sind alle Wertungen entschieden und keine ein Hindernis, ergeht er.
* **Zahlungsauftrag (`zahlungsauftrag_vor_zahlungsbefehl`):** Ist ein Zahlungsauftrag zu erlassen, ergeht dieser statt des Zahlungsbefehls (Abs 1 „sofern nicht“), aber nur wenn die Klage die Voraussetzungen des Abs 1 erfüllt.
* **Ohne Verhandlung (`verhandlung_vor_zahlungsbefehl`):** Eine mündliche Verhandlung oder Vernehmung des Beklagten vor der Erlassung ist ausgeschlossen, wenn der Zahlungsbefehl ergeht; sonst regelt Abs 1 dazu nichts.
* **Bedingt durch Unterlassung des Einspruchs (`bedingung244_beispiele`, `bedingung244_wie_paragraph_249`):** Wird rechtzeitig Einspruch erhoben, verliert der Zahlungsbefehl seine Wirkung; nach Ablauf der Frist ohne Einspruch bleibt er bestehen; ein verspäteter Einspruch ist zurückzuweisen (§ 249 Abs 1 Satz 2) und lässt nichts außer Kraft treten, der Zahlungsbefehl bleibt also bestehen (nicht mehr `offen`).
* **Brücken zu anderen Modulen (`mahnausgang244_wie_mahnverfahren`, `grenze_wie_verfahrensgang`, `lesart_leerer_einspruch_wie_paragraph_249`):** Mit entschiedenen Wertungen stimmt `mahnausgang244` mit `Verfahrensgang.mahnverfahren` überein (die Gründe der Z 2 sind dort ein Hindernis); die Grenze ist dieselbe; die Lesart `rechtssatzLeererEinspruch` ist die Regel von `Mahnverfahren245.betragAusserKraft` (RW0000502), die Lesart `wortlaut` ist die Gegenlesart dieses Moduls.
* **Einspruch (`einspruchsberechtigt_beispiele`, `leerer_einspruch_wortlaut_und_rechtssatz`):** Der Beklagte hat den Einspruch, ebenso der Nebenintervenient (RS0120149); der Inhalt einer Klagebeantwortung ist nach dem Wortlaut verlangt, die Folge eines leeren Einspruchs offen.

**Annahmen:** Beträge in Cent. Die vier Gründe der Z 2 sind Eingaben der Tatsachen oder Wertungen nach den Angaben in der Klage; ihre Feststellung ist nicht Sache des Modells. Die Frage, ob ein Zahlungsauftrag zu erlassen ist (§§ 555 bis 559), ist eine Tatsache der Eingabe, ihre Voraussetzungen sind nicht modelliert.

## Mutationstest

`tools/mutiere.py`: 59 Mutanten, 53 gültig, 53 getötet, 0 überlebt, 6 ungültig (nach Ergänzung der Sätze `ersteHindernis_beispiele` und `hindernisOffen_beispiele`, die im ersten Lauf 17 Überlebende töten, und nach Entfernung der doppelten Prüfung des Abs 1 aus `ersteHindernis`). Sätze ohne brechenden Mutanten (2 von 11): `bedingung244_beispiele`, `einspruchsberechtigt_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert) und von einem Satz des Moduls gebrochen: `verhandlungVorErlass`, `zahlungsbefehlBleibt`, `einspruchsberechtigt`.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def zahlungsbefehlBleibt`, `-j 2`):** Die Definition hatte keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (alle gültig und getötet): `.verspaetetErhoben` auf `.offen` (gebrochen von `bedingung244_beispiele`), `.fristLaeuft` auf `.besteht`, `.unterlassen` auf `.ausgeschlossen`. Die Brücken `ausMahnklage`, `Hindernis244.grob` und `Mahnausgang244.grob` (neu) von Hand mutiert (alle gültig und von `mahnausgang244_wie_mahnverfahren` getötet): `nichtKlagbar` immer `nein`, Betrag plus 1, `nichtKlagbar` auf `.ausland`, `zahlungsauftrag` auf `zahlungsbefehl`.

## Nicht modelliert

* Die Voraussetzungen des Zahlungsauftrags (§§ 555 bis 559) und der Mutwillensstrafe bei Erschleichen des Zahlungsbefehls (§ 245): siehe `Mahnverfahren245`, `Wechselmandat555`.
* Die Rechtskraft des Zahlungsbefehls (RS0041463) und die Prüfung von Nebenforderungen (RES0000078): nur zitiert.
* Der Einspruch bei Konkurseröffnung (RW0000374, RW0000682): nur zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244, 248 ZPO, OGH RS0118320, RS0120149 | `mahnverfahren244_grenze`, `kein_zahlungsbefehl_bei_jedem_hindernis`, `zahlungsauftrag_vor_zahlungsbefehl`

namespace AustrianLawLean.ZPO.Zahlungsbefehl244

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrensgang (Mahnklage)

/-- Die Grenze des Mahnverfahrens: 75 000 Euro in Cent (§ 244 Abs 1). -/
def grenzeZahlungsbefehl : Nat := 7500000

/-- Die Klage mit den Angaben, die § 244 prüft (alle Felder Pflichtfelder). -/
structure Klageangaben244 where
  /-- Es wird ausschließlich die Zahlung eines Geldbetrags begehrt (Abs 1; die Hypothekarklage ist es nicht, RS0118320). -/
  nurGeldzahlung : Bool
  /-- Der begehrte Geldbetrag in Cent. -/
  betrag : Nat
  /-- Ein Zahlungsauftrag ist zu erlassen (§§ 555 bis 559). -/
  zahlungsauftragZuErlassen : Bool
  /-- Die Klage ist zurückzuweisen (Z 1). -/
  zurueckzuweisen : Wertung
  /-- Die Forderung ist nach den Angaben in der Klage oder offenkundig nicht klagbar (Z 2). -/
  nichtKlagbar : Wertung
  /-- Die Forderung ist nach den Angaben in der Klage oder offenkundig noch nicht fällig (Z 2). -/
  nochNichtFaellig : Wertung
  /-- Die Forderung ist nach den Angaben in der Klage oder offenkundig von einer Gegenleistung abhängig (Z 2). -/
  vonGegenleistungAbhaengig : Wertung
  /-- Der Beklagte ist nach den Angaben in der Klage oder offenkundig unbekannten Aufenthalts (Z 2). -/
  aufenthaltUnbekannt : Bool
  /-- Der Beklagte hat Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland (Z 3). -/
  auslandsbezug : Bool
  /-- Die Klage ist unschlüssig (Z 4). -/
  unschluessig : Wertung

/-- Die Hindernisse, die Abs 1 und Abs 2 nennen. -/
inductive Hindernis244 where
  | nichtNurZahlung
  | ueberGrenze
  | klageZurueckzuweisen
  | nichtKlagbar
  | nochNichtFaellig
  | vonGegenleistungAbhaengig
  | aufenthaltUnbekannt
  | ausland
  | unschluessig
  deriving DecidableEq, Repr

/-- Der Ausgang der Prüfung. -/
inductive Mahnausgang244 where
  /-- Der Zahlungsbefehl ist zu erlassen. -/
  | zahlungsbefehl
  /-- Statt dessen ist ein Zahlungsauftrag zu erlassen. -/
  | zahlungsauftrag
  /-- Der Zahlungsbefehl darf nicht erlassen werden (Grund: das erste feststehende Hindernis). -/
  | keinZahlungsbefehl (grund : Hindernis244)
  /-- Ob ein Hindernis vorliegt, hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Das erste Hindernis der Z 1 bis 4 in der Reihenfolge des Gesetzes, das feststeht: `ja` einer Wertung oder die Tatsache selbst (die
    Voraussetzungen des Abs 1 prüft `mahnausgang244` vorher). -/
def ersteHindernis (k : Klageangaben244) : Option Hindernis244 :=
  if k.zurueckzuweisen = .ja then some .klageZurueckzuweisen
  else if k.nichtKlagbar = .ja then some .nichtKlagbar
  else if k.nochNichtFaellig = .ja then some .nochNichtFaellig
  else if k.vonGegenleistungAbhaengig = .ja then some .vonGegenleistungAbhaengig
  else if k.aufenthaltUnbekannt then some .aufenthaltUnbekannt
  else if k.auslandsbezug then some .ausland
  else if k.unschluessig = .ja then some .unschluessig
  else none

/-- Ist noch eine Wertung offen, die ein Hindernis sein könnte? -/
def hindernisOffen (k : Klageangaben244) : Bool :=
  k.zurueckzuweisen = .offen || k.nichtKlagbar = .offen || k.nochNichtFaellig = .offen ||
    k.vonGegenleistungAbhaengig = .offen || k.unschluessig = .offen

/-- Der Ausgang nach Abs 1 und Abs 2: Ist die Klage keine reine Zahlungsklage bis 75 000 Euro, gibt es keinen Zahlungsbefehl (notwendige
    Bedingung „ausschließlich … nicht übersteigenden“); bei einem Zahlungsauftrag ergeht dieser („sofern nicht“); ein feststehendes Hindernis der
    Z 1 bis 4 verbietet den Zahlungsbefehl; ist keines feststehend, aber eine Wertung offen, ist der Ausgang `offen`; sonst ist er zu erlassen.
    * @key p244/abs1
    * @key p244/abs2/satz1
    * @key p244/abs2/z1
    * @key p244/abs2/z2
    * @key p244/abs2/z3
    * @key p244/abs2/z4 -/
def mahnausgang244 (k : Klageangaben244) : Mahnausgang244 :=
  if !k.nurGeldzahlung then .keinZahlungsbefehl .nichtNurZahlung
  else if grenzeZahlungsbefehl < k.betrag then .keinZahlungsbefehl .ueberGrenze
  else if k.zahlungsauftragZuErlassen then .zahlungsauftrag
  else match ersteHindernis k with
    | some h => .keinZahlungsbefehl h
    | none => if hindernisOffen k then .offen else .zahlungsbefehl

/-- Muster einer Klage ohne Hindernis (Beispiel, keine Voreinstellung). -/
def klageOhneHindernis (betrag : Nat) : Klageangaben244 :=
  { nurGeldzahlung := true, betrag := betrag, zahlungsauftragZuErlassen := false, zurueckzuweisen := .nein, nichtKlagbar := .nein,
    nochNichtFaellig := .nein, vonGegenleistungAbhaengig := .nein, aufenthaltUnbekannt := false, auslandsbezug := false, unschluessig := .nein }

theorem ersteHindernis_beispiele :
    ersteHindernis (klageOhneHindernis 100) = none ∧
    ersteHindernis { klageOhneHindernis 100 with zurueckzuweisen := .ja } = some .klageZurueckzuweisen ∧
    ersteHindernis { klageOhneHindernis 100 with nichtKlagbar := .ja } = some .nichtKlagbar ∧
    ersteHindernis { klageOhneHindernis 100 with nochNichtFaellig := .ja } = some .nochNichtFaellig ∧
    ersteHindernis { klageOhneHindernis 100 with vonGegenleistungAbhaengig := .ja } = some .vonGegenleistungAbhaengig ∧
    ersteHindernis { klageOhneHindernis 100 with aufenthaltUnbekannt := true } = some .aufenthaltUnbekannt ∧
    ersteHindernis { klageOhneHindernis 100 with auslandsbezug := true } = some .ausland ∧
    ersteHindernis { klageOhneHindernis 100 with unschluessig := .ja } = some .unschluessig ∧
    ersteHindernis { klageOhneHindernis 100 with zurueckzuweisen := .ja, unschluessig := .ja, auslandsbezug := true } =
      some .klageZurueckzuweisen ∧
    ersteHindernis { klageOhneHindernis 100 with nichtKlagbar := .ja, nochNichtFaellig := .ja } = some .nichtKlagbar ∧
    ersteHindernis { klageOhneHindernis 100 with auslandsbezug := true, unschluessig := .ja } = some .ausland := by
  decide

theorem hindernisOffen_beispiele :
    hindernisOffen (klageOhneHindernis 100) = false ∧
    hindernisOffen { klageOhneHindernis 100 with zurueckzuweisen := .offen } = true ∧
    hindernisOffen { klageOhneHindernis 100 with nichtKlagbar := .offen } = true ∧
    hindernisOffen { klageOhneHindernis 100 with nochNichtFaellig := .offen } = true ∧
    hindernisOffen { klageOhneHindernis 100 with vonGegenleistungAbhaengig := .offen } = true ∧
    hindernisOffen { klageOhneHindernis 100 with unschluessig := .offen } = true ∧
    hindernisOffen { klageOhneHindernis 100 with zurueckzuweisen := .ja, nichtKlagbar := .ja, nochNichtFaellig := .ja, vonGegenleistungAbhaengig := .ja, unschluessig := .ja } = false := by
  decide

theorem mahnverfahren244_grenze :
    mahnausgang244 (klageOhneHindernis 7500000) = .zahlungsbefehl ∧
    mahnausgang244 (klageOhneHindernis 7500001) = .keinZahlungsbefehl .ueberGrenze ∧
    mahnausgang244 { klageOhneHindernis 100 with nurGeldzahlung := false } = .keinZahlungsbefehl .nichtNurZahlung := by
  decide

/-- Jedes feststehende Hindernis der Z 1 bis 4 verbietet den Zahlungsbefehl, gleich wie die übrigen Wertungen stehen (feststehend schlägt offen). -/
theorem kein_zahlungsbefehl_bei_jedem_hindernis (b : Nat) (hb : b ≤ grenzeZahlungsbefehl) (w1 w2 w3 w4 : Wertung) :
    mahnausgang244 { klageOhneHindernis b with zurueckzuweisen := .ja, nichtKlagbar := w1, nochNichtFaellig := w2,
                                                vonGegenleistungAbhaengig := w3, unschluessig := w4 } ≠ .zahlungsbefehl ∧
    mahnausgang244 { klageOhneHindernis b with auslandsbezug := true, zurueckzuweisen := w1 } ≠ .zahlungsbefehl ∧
    mahnausgang244 { klageOhneHindernis b with aufenthaltUnbekannt := true, nichtKlagbar := w2 } ≠ .zahlungsbefehl ∧
    mahnausgang244 { klageOhneHindernis b with unschluessig := .ja, nochNichtFaellig := w3 } ≠ .zahlungsbefehl := by
  have h : ¬ grenzeZahlungsbefehl < b := Nat.not_lt.mpr hb
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [mahnausgang244, ersteHindernis, hindernisOffen, klageOhneHindernis, h] <;>
    cases w1 <;> cases w2 <;> cases w3 <;> cases w4 <;> simp

/-- Ist keine Wertung als Hindernis entschieden und eine offen, ist der Ausgang `offen`; sind alle `nein`, ergeht der Zahlungsbefehl. -/
theorem hindernis_schlaegt_offen :
    mahnausgang244 { klageOhneHindernis 100 with unschluessig := .offen } = .offen ∧
    mahnausgang244 { klageOhneHindernis 100 with unschluessig := .offen, auslandsbezug := true } = .keinZahlungsbefehl .ausland ∧
    mahnausgang244 { klageOhneHindernis 100 with nichtKlagbar := .offen, nochNichtFaellig := .ja } = .keinZahlungsbefehl .nochNichtFaellig ∧
    mahnausgang244 (klageOhneHindernis 100) = .zahlungsbefehl := by
  decide

/-- Ein Zahlungsauftrag verdrängt den Zahlungsbefehl, wenn die Voraussetzungen des Abs 1 (nur Zahlung, höchstens 75 000 Euro) erfüllt sind. -/
theorem zahlungsauftrag_vor_zahlungsbefehl :
    mahnausgang244 { klageOhneHindernis 100 with zahlungsauftragZuErlassen := true } = .zahlungsauftrag ∧
    mahnausgang244 { klageOhneHindernis 7500001 with zahlungsauftragZuErlassen := true } = .keinZahlungsbefehl .ueberGrenze := by
  decide

/-- Mehrere Beklagte nach der Lesart des LG für ZRS Wien (RWN0000029, zweite Instanz): Fehlen die Voraussetzungen des Mahnverfahrens nur für einen
    Beklagten, ist es für alle nicht anzuwenden; der Zahlungsbefehl ergeht nur, wenn er für jeden Beklagten zu erlassen ist.
    * Rechtsprechungs-Lesart, keine eigene Stelle des Gesetzes. -/
def ausgangMehrereBeklagte (ausgaenge : List Mahnausgang244) : Mahnausgang244 :=
  if ausgaenge.all (· = .zahlungsbefehl) then .zahlungsbefehl
  else match ausgaenge.find? (fun a => match a with | .keinZahlungsbefehl _ => true | _ => false) with
    | some a => a
    | none => if ausgaenge.any (· = .offen) then .offen else .zahlungsauftrag

theorem mehrere_beklagte_beispiele :
    ausgangMehrereBeklagte [.zahlungsbefehl, .zahlungsbefehl] = .zahlungsbefehl ∧
    ausgangMehrereBeklagte [.zahlungsbefehl, .keinZahlungsbefehl .ausland] = .keinZahlungsbefehl .ausland ∧
    ausgangMehrereBeklagte [.zahlungsbefehl, .offen] = .offen ∧
    ausgangMehrereBeklagte [.zahlungsauftrag, .zahlungsbefehl] = .zahlungsauftrag ∧
    ausgangMehrereBeklagte [.zahlungsauftrag, .offen] = .offen := by
  decide

/-- Vor der Erlassung des Zahlungsbefehls ist eine mündliche Verhandlung ausgeschlossen, und der Beklagte wird nicht vernommen; ergeht er nicht,
    sagt Abs 1 dazu nichts.
    * @key p244/abs1 -/
def verhandlungVorErlass (a : Mahnausgang244) : Ausgang :=
  match a with
  | .zahlungsbefehl => .ausgeschlossen
  | _ => .nichtGeregelt

theorem verhandlung_vor_zahlungsbefehl :
    verhandlungVorErlass (mahnausgang244 (klageOhneHindernis 100)) = .ausgeschlossen ∧
    verhandlungVorErlass .zahlungsauftrag = .nichtGeregelt ∧
    verhandlungVorErlass (.keinZahlungsbefehl .ausland) = .nichtGeregelt := by
  decide

/-- Der Stand des Einspruchs gegen den bedingten Zahlungsbefehl. -/
inductive Einspruchsstand where
  /-- Die Einspruchsfrist läuft noch, kein Einspruch erhoben. -/
  | fristLaeuft
  /-- Ein Einspruch wurde rechtzeitig erhoben. -/
  | rechtzeitigErhoben
  /-- Die Frist ist abgelaufen, ohne dass Einspruch erhoben wurde. -/
  | unterlassen
  /-- Ein Einspruch wurde erst nach Ablauf der Frist erhoben. -/
  | verspaetetErhoben
  deriving DecidableEq, Repr

/-- Der Zahlungsbefehl ist durch die Unterlassung des Einspruchs bedingt: Er bleibt bestehen (`besteht`), wenn die Frist ohne Einspruch abgelaufen
    ist; ein rechtzeitiger Einspruch lässt die Bedingung nicht eintreten (`ausgeschlossen`); läuft die Frist noch, ist er nicht entschieden (‚nicht
    geregelt‘). Ein verspäteter Einspruch ist zurückzuweisen (§ 249 Abs 1 Satz 2, siehe `Mahnverfahren245.einspruchZurueckzuweisen`) und lässt nichts
    außer Kraft treten (`Mahnverfahren245.betragAusserKraft`); der Zahlungsbefehl bleibt also bestehen (`besteht`). Das ist keine Auslegung des Wortes
    ‚Unterlassung‘ in Abs 1, sondern folgt aus der Zurückweisung nach § 249 Abs 1 Satz 2.
    * @key p244/abs1 -/
def zahlungsbefehlBleibt (e : Einspruchsstand) : Ausgang :=
  match e with
  | .unterlassen => .besteht
  | .rechtzeitigErhoben => .ausgeschlossen
  | .fristLaeuft => .nichtGeregelt
  | .verspaetetErhoben => .besteht

theorem bedingung244_beispiele :
    zahlungsbefehlBleibt .unterlassen = .besteht ∧ zahlungsbefehlBleibt .rechtzeitigErhoben = .ausgeschlossen ∧
    zahlungsbefehlBleibt .fristLaeuft = .nichtGeregelt ∧ zahlungsbefehlBleibt .verspaetetErhoben = .besteht := by
  decide

/-- Brücke zu `Mahnverfahren245`: Beim verspäteten Einspruch bleibt der Zahlungsbefehl bestehen, der Einspruch ist zurückzuweisen, und es tritt kein
    Betrag außer Kraft; beim rechtzeitigen Einspruch wird er nicht zurückgewiesen und der ganze Betrag tritt außer Kraft (ohne ausdrückliche
    Beschränkung auf einen Teil). -/
theorem bedingung244_wie_paragraph_249 (klagebegehren teil : Nat) :
    zahlungsbefehlBleibt .verspaetetErhoben = .besteht ∧
    Mahnverfahren245.einspruchZurueckzuweisen false = .besteht ∧
    Mahnverfahren245.betragAusserKraft false false klagebegehren teil = 0 ∧
    zahlungsbefehlBleibt .rechtzeitigErhoben = .ausgeschlossen ∧
    Mahnverfahren245.einspruchZurueckzuweisen true = .nichtGeregelt ∧
    Mahnverfahren245.betragAusserKraft true false klagebegehren teil = klagebegehren := by
  simp [zahlungsbefehlBleibt, Mahnverfahren245.einspruchZurueckzuweisen, Mahnverfahren245.betragAusserKraft]

/-- Wer erhebt den Einspruch? -/
inductive Einspruchswerber where
  | beklagter
  | nebenintervenient
  | andere
  deriving DecidableEq, Repr

/-- Gegen den Zahlungsbefehl steht dem Beklagten der Einspruch zu: `besteht`; dem Nebenintervenienten nach RS0120149 und den §§ 17 bis 20
    (Rechtssatz, nicht Wortlaut); für andere Personen sagt Satz 1 nichts (‚nicht geregelt‘).
    * @key p248/abs1/satz1 -/
def einspruchsberechtigt (w : Einspruchswerber) : Ausgang :=
  match w with
  | .beklagter => .besteht
  | .nebenintervenient => .besteht
  | .andere => .nichtGeregelt

theorem einspruchsberechtigt_beispiele :
    einspruchsberechtigt .beklagter = .besteht ∧ einspruchsberechtigt .nebenintervenient = .besteht ∧
    einspruchsberechtigt .andere = .nichtGeregelt := by
  decide

/-- Die Lesart zum Inhalt des Einspruchs. -/
inductive Lesart248 where
  /-- Wortlaut: Der Einspruch hat den Inhalt einer Klagebeantwortung zu haben; eine Rechtsfolge des Fehlens nennt Satz 2 nicht. -/
  | wortlaut
  /-- OLG Wien RW0000502: auch der leere Einspruch setzt den Zahlungsbefehl außer Kraft. -/
  | rechtssatzLeererEinspruch
  deriving DecidableEq, Repr

/-- Setzt der rechtzeitige Einspruch den Zahlungsbefehl außer Kraft? Hat der Einspruch den Inhalt einer Klagebeantwortung, `besteht` die
    Wirkung nach beiden Lesarten; fehlt der Inhalt (nur die Information, dass Einspruch erhoben wird), sagt der Wortlaut nichts über die Folge
    (‚nicht geregelt‘: kein Umkehrschluss), der Rechtssatz einer Instanz bejaht die Wirkung.
    * @key p248/abs1/satz2 -/
def wirkungEinspruch (l : Lesart248) (inhaltKlagebeantwortung : Bool) : Ausgang :=
  if inhaltKlagebeantwortung then .besteht
  else match l with
    | .wortlaut => .nichtGeregelt
    | .rechtssatzLeererEinspruch => .besteht

/-- Brücke zu `Mahnverfahren245`: Die Lesart `rechtssatzLeererEinspruch` ist die, die `Mahnverfahren245.betragAusserKraft` anwendet (der leere Einspruch
    ohne Beschränkung setzt den ganzen Zahlungsbefehl außer Kraft, RW0000502); `wortlaut` ist die Gegenlesart, die dieses Modul zusätzlich führt, um den
    Unterschied sichtbar zu machen. -/
theorem lesart_leerer_einspruch_wie_paragraph_249 (klagebegehren teil : Nat) :
    wirkungEinspruch .rechtssatzLeererEinspruch false = .besteht ∧
    Mahnverfahren245.betragAusserKraft true false klagebegehren teil = klagebegehren ∧
    wirkungEinspruch .wortlaut false = .nichtGeregelt := by
  simp [wirkungEinspruch, Mahnverfahren245.betragAusserKraft]

theorem leerer_einspruch_wortlaut_und_rechtssatz :
    wirkungEinspruch .wortlaut false = .nichtGeregelt ∧ wirkungEinspruch .rechtssatzLeererEinspruch false = .besteht ∧
    wirkungEinspruch .wortlaut true = .besteht ∧ wirkungEinspruch .rechtssatzLeererEinspruch true = .besteht := by
  decide

/-- Die Grenze ist dieselbe wie in `Verfahrensgang` (75 000 Euro in Cent). -/
theorem grenze_wie_verfahrensgang : grenzeZahlungsbefehl = Verfahrensgang.grenzeMahnverfahren := rfl

/-- Die Eingabe dieses Moduls aus der gröberen `Verfahrensgang.Mahnklage`: Wahrheitswerte werden zu entschiedenen Wertungen (`ja`/`nein`); die
    Z 2 der Mahnklage (`nichtZahlbar`) steht für den Grund ‚nicht klagbar‘, die anderen Gründe der Z 2 sind dort nicht abgebildet (hier `nein`/`false`). -/
def Klageangaben244.ausMahnklage (m : Mahnklage) : Klageangaben244 where
  nurGeldzahlung := m.nurZahlung
  betrag := m.betrag
  zahlungsauftragZuErlassen := m.zahlungsauftragVorrang
  zurueckzuweisen := Wertung.ofBool m.zurueckzuweisen
  nichtKlagbar := Wertung.ofBool m.nichtZahlbar
  nochNichtFaellig := .nein
  vonGegenleistungAbhaengig := .nein
  aufenthaltUnbekannt := false
  auslandsbezug := m.ausland
  unschluessig := Wertung.ofBool m.unschluessig

/-- Die gröbere Hindernisliste von `Verfahrensgang`: die drei Gründe der Z 2 mit Wertung und der unbekannte Aufenthalt sind dort ein Hindernis. -/
def Hindernis244.grob : Hindernis244 → Verfahrensgang.Hindernis
  | .nichtNurZahlung => .nichtNurZahlung
  | .ueberGrenze => .ueberGrenze
  | .klageZurueckzuweisen => .klageZurueckzuweisen
  | .nichtKlagbar => .forderungNichtZahlbar
  | .nochNichtFaellig => .forderungNichtZahlbar
  | .vonGegenleistungAbhaengig => .forderungNichtZahlbar
  | .aufenthaltUnbekannt => .forderungNichtZahlbar
  | .ausland => .ausland
  | .unschluessig => .unschluessig

/-- Der Ausgang in der gröberen Form von `Verfahrensgang`; `offen` hat dort keine Entsprechung (`none`). -/
def Mahnausgang244.grob : Mahnausgang244 → Option Verfahrensgang.Mahnausgang
  | .zahlungsbefehl => some .zahlungsbefehl
  | .zahlungsauftrag => some .zahlungsauftrag
  | .keinZahlungsbefehl h => some (.keinZahlungsbefehl h.grob)
  | .offen => none

/-- Brücke zu `Verfahrensgang.mahnverfahren`: Für jede Mahnklage liefert dieses Modul, mit entschiedenen Wertungen, denselben Ausgang wie die gröbere
    ältere Definition (`mahnausgang244` ist nie `offen`, wenn alle Wertungen entschieden sind). -/
theorem mahnausgang244_wie_mahnverfahren (m : Mahnklage) :
    (mahnausgang244 (Klageangaben244.ausMahnklage m)).grob = some (Verfahrensgang.mahnverfahren m) := by
  obtain ⟨b, nz, zw, nzb, au, un, za⟩ := m
  unfold mahnausgang244 Verfahrensgang.mahnverfahren grenzeZahlungsbefehl Verfahrensgang.grenzeMahnverfahren
  cases nz <;> cases za <;> cases zw <;> cases nzb <;> cases au <;> cases un <;> by_cases h : 7500000 < b <;>
    simp [Klageangaben244.ausMahnklage, ersteHindernis, hindernisOffen, Mahnausgang244.grob, Hindernis244.grob, Wertung.ofBool, h]

end AustrianLawLean.ZPO.Zahlungsbefehl244
