import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen
import AustrianLawLean.StPO.Akteneinsicht
import AustrianLawLean.StPO.Sicherstellung
import AustrianLawLean.StPO.Beweisantraege

/-!
# Aufbereitung und Auswertung von Daten, Verwendung der Ergebnisse als Beweismittel (§§ 115h, 115i, 115j StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 115h (`NOR40267213`), § 115i (`NOR40267214`), § 115j (`NOR40267215`).

Das Modul rechnet, **was bei der Aufbereitung beschlagnahmter Daten zu geschehen hat und wann das Ergebnis gelöscht wird** (§ 115h), **wie die Auswertung dokumentiert wird, wer Einsicht und Vernichtung verlangen kann** (§ 115i) und **wann Ergebnisse als Beweismittel verwendet werden dürfen** (§ 115j). Die Beschlagnahme der Datenträger und Daten selbst steht in `StPO.Sicherstellung` (§§ 115f, 115g), die Begriffe (§ 109 Z 2b bis 2e) in `StPO.ErmittlungsmassnahmenDefinitionen`.

Zitate:
* **§ 115h StPO:**
  * § 115h Abs 1 Satz 1: „Eine Originalsicherung (§ 109 Z 2c) ist herzustellen, eine Arbeitskopie (§ 109 Z 2d) zu erstellen und anhand dieser die Daten im Umfang der gerichtlichen Bewilligung aufzubereiten (§ 109 Z 2b).“
  * § 115h Abs 1 Satz 2: „Das Ergebnis der Datenaufbereitung (§ 109 Z 2e) ist in einem allgemein gebräuchlichen Dateiformat in strukturierter Form herzustellen, sodass die Daten elektronisch weiterverarbeitet werden können.“
  * § 115h Abs 1 Satz 3: „Es ist ein Aufbereitungsbericht zu erstellen, der jedenfalls den Ablauf der Aufbereitung von Daten zu dokumentieren sowie den Umstand einer Wiederherstellung von Daten und die Kriterien für die erfolgte Einschränkung von Daten festzuhalten hat.“
  * § 115h Abs 1 Satz 4: „Gleiches gilt, wenn Anlass besteht, nach § 101 Abs. 2 zweiter Satz oder § 103 Abs. 2 vorzugehen.“
  * § 115h Abs 2 Satz 1: „Die Staatsanwaltschaft hat das Ergebnis der Datenaufbereitung (§ 109 Z 2e) dem Gericht bei Einbringung der Anklage zu übermitteln.“
  * § 115h Abs 2 Satz 2: „Das Gericht hat diese nach rechtskräftigem Abschluss des Verfahrens zu löschen und die Löschung der Originalsicherung sowie der Arbeitskopie anzuordnen, soweit sie nicht in einem anderen, bereits anhängigen Strafverfahren als Beweismittel Verwendung finden.“
  * § 115h Abs 2 Satz 3: „Gleiches gilt für die Staatsanwaltschaft im Fall der Einstellung des Verfahrens.“
* **§ 115i StPO:**
  * § 115i Abs 1 Satz 1: „Das Ergebnis der Datenaufbereitung (§ 109 Z 2e) ist inhaltlich auszuwerten; zu diesem Zweck können Suchparameter festgelegt werden.“
  * § 115i Abs 1 Satz 2: „Die Suchparameter und die Anzahl der durch diese erzielten Suchtreffer sind im Akt zu dokumentieren.“
  * § 115i Abs 1 Satz 3: „Die Staatsanwaltschaft hat diejenigen Ergebnisse der Auswertung zu den Akten zu nehmen, die für das Verfahren von Bedeutung sind und als Beweismittel verwendet werden dürfen (§ 115j Abs. 1, § 144, § 157 Abs. 2).“
  * § 115i Abs 2 Satz 1: „Der Beschuldigte und das Opfer haben das Recht, die Auswertung von Daten anhand weiterer Suchparameter zu beantragen (§ 55).“
  * § 115i Abs 2 Satz 2: „Wurden ihre Datenträger und Daten beschlagnahmt, ist ihnen zu ermöglichen, das Ergebnis der Datenaufbereitung (§ 109 Z 2e) einzusehen; anderen Personen steht eine solche Einsichtnahme nicht zu.“
  * § 115i Abs 2 Satz 3: „§ 51 Abs. 2 gilt sinngemäß.“
  * § 115i Abs 3: „Auf Antrag des Beschuldigten sind weitere Ergebnisse der Auswertung zu den Akten zu nehmen, wenn diese für das weitere Verfahren von Bedeutung sind und als Beweismittel verwendet werden dürfen (§ 115j Abs. 1, § 144, § 157 Abs. 2).“
  * § 115i Abs 4 Satz 1: „Bei der Auswertung von Daten sind die Persönlichkeitsrechte soweit wie möglich zu wahren; die Auswertung ist auf das unvermeidbare Maß zu beschränken.“
  * § 115i Abs 4 Satz 2: „Die von der Auswertung der Daten betroffenen Personen haben das Recht, das Ergebnis der Auswertung von Daten insoweit einzusehen, als ihre Daten betroffen sind.“
  * § 115i Abs 4 Satz 3: „Über dieses und das ihnen nach Abs. 5 zustehende Recht hat die Staatsanwaltschaft diese Personen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, zu informieren.“
  * § 115i Abs 5 Satz 1: „Auf Antrag des Beschuldigten oder von Amts wegen sind Daten aus dem Ergebnis der Datenaufbereitung zu vernichten, wenn sie für ein Strafverfahren nicht von Bedeutung sein können oder als Beweismittel nicht verwendet werden dürfen.“
  * § 115i Abs 5 Satz 2: „Dieses Antragsrecht steht auch den in Abs. 4 genannten betroffenen Personen zu.“
* **§ 115j StPO:**
  * § 115j Abs 1: „Als Beweismittel dürfen Ergebnisse einer Auswertung bei sonstiger Nichtigkeit nur verwendet werden, wenn die Ermittlungsmaßnahme rechtmäßig angeordnet und bewilligt (§ 115f Abs. 2 und 4 sowie § 115g Abs. 3) wurde.“
  * § 115j Abs 2: „Ergeben sich bei der Auswertung von Daten Hinweise auf die Begehung einer anderen strafbaren Handlung als derjenigen, die Anlass zur Beschlagnahme von Datenträgern und Daten gegeben hat, so ist mit diesen ein gesonderter Akt anzulegen, soweit die Verwendung als Beweismittel zulässig ist (Abs. 1, § 144, § 157 Abs. 2).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 115h (0 Treffer), § 115i (0 Treffer), § 115j (0 Treffer). Nicht abgefragt: VwGH und VfGH.


## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Gleiches gilt‘ (§ 115h Abs 1 Satz 4, Abs 2 Satz 3):** Das Modell liest Satz 4 so, dass die Pflichten der Sätze 1 bis 3 auch gelten, wenn Anlass besteht, nach § 101 Abs 2 zweiter Satz oder § 103 Abs 2 vorzugehen; die Eingabe sagt nur, ob dieser Anlass besteht (`aufbereitungspflichtig`). Bei Abs 2 Satz 3 gilt dieselbe Löschpflicht für die Staatsanwaltschaft bei Einstellung (loeschung).
* **‚Soweit nicht … Verwendung finden‘ (§ 115h Abs 2 Satz 2):** ‚Soweit‘ ohne ‚nur‘ ist hinreichend: Das Modell rechnet die Löschpflicht (`besteht`), wenn das Ergebnis nicht in einem anderen bereits anhängigen Strafverfahren als Beweismittel Verwendung findet; findet es dort Verwendung, sagt der Satz nichts (`nichtGeregelt`, nicht `ausgeschlossen`). Ob die Löschung teilweise zu unterbleiben hat (‚soweit‘ als Teilung nach Daten), sagt der Text nicht: Das Modell rechnet nicht nach Teilen des Ergebnisses (siehe `ErgebnisseEinsichtVerwendung.teileAuszunehmen` für die Ergebnisse der Auswertung).
* **‚Soweit‘, ‚sofern‘ und ‚wenn‘ ohne ‚nur‘ (§ 115i, § 115j Abs 2):** einheitlich hinreichende Bedingung, bei Fehlen `nichtGeregelt`; ausgeschlossen ist nur, was der Text mit ‚nur‘ oder ‚nicht zusteht‘ ausdrückt (§ 115i Abs 2 Satz 2, § 115j Abs 1).
* **‚Zu dokumentieren‘, ‚herzustellen‘, ‚zu erstellen‘ (§ 115h Abs 1, § 115i Abs 1 Satz 2):** Ordnungsvorschriften ohne genannte Rechtsfolge: Das Modell zählt die Mängel auf (`aufbereitungsmaengel`, `dokumentationMaengel`) und sagt nichts über Nichtigkeit; die einzige Nichtigkeitsfolge steht in § 115j Abs 1.
* **‚Antrag … (§ 55)‘ (§ 115i Abs 2 Satz 1):** Der Verweis auf § 55 rechnet das Recht, Beweise zu beantragen (`Beweisantraege.antragsrecht`) und die Form des Antrags (`Beweisantraege.antragFormgerecht`: Beweisthema, Beweismittel, Informationen, Eignung). § 55 nennt nur den Beschuldigten; ob das Opfer nach ‚§ 55‘ sinngemäß dasselbe Antragsrecht hat, sagt § 115i Abs 2 Satz 1 selbst (‚der Beschuldigte und das Opfer haben das Recht‘): Das Modell rechnet es für beide.
* **‚Anderen Personen steht eine solche Einsichtnahme nicht zu‘ (§ 115i Abs 2 Satz 2):** Das Modell rechnet es für Personen, die weder Beschuldigter noch Opfer sind, als ausgeschlossen. Beschuldigter und Opfer, deren Datenträger und Daten nicht beschlagnahmt wurden, sind nicht gesondert genannt (nicht geregelt).
* **‚Sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist‘ (§ 115i Abs 4 Satz 3):** Das Modell rechnet eine Pflicht (besteht), wenn eines von beiden erfüllt ist; ist keines erfüllt, sagt der Satz nichts (nicht geregelt), er verbietet die Information nicht.
* **‚Soweit‘ (§ 115j Abs 2):** Das Modell rechnet die Pflicht, einen gesonderten Akt anzulegen, nur bei zulässiger Verwendung (besteht); ob bei unzulässiger Verwendung ein Akt zu unterbleiben hat, sagt der Text nicht (nicht geregelt, kein Verbot).

## Befunde

* **Aufbereitung (`aufbereitung_beispiele`):** Jede Anforderung des Abs 1 Satz 1 bis 3 ist ein eigener Mangel; der Umfang der Aufbereitung rechnet über `ErmittlungsmassnahmenDefinitionen.imUmfangDerEntscheidung`. Eine Rechtsfolge eines Mangels nennt § 115h nicht (keine Nichtigkeit aus § 115h).
* **Löschung (`datenauswertung_loeschung_beispiele`):** Das Gericht löscht nach Rechtskraft, die Staatsanwaltschaft bei Einstellung; die Pflicht entfällt, wenn das Ergebnis in einem anderen anhängigen Verfahren als Beweismittel verwendet wird.
* **Auswertung und Einsicht (`auswertung_beispiele`, `datenauswertung_einsicht_beispiele`, `datenauswertung_vernichtung_beispiele`):** Einsichtsrechte nach Abs 2 Satz 2 (Aufbereitung) und Abs 4 Satz 2 (Auswertung) sind verschiedene Rechte mit verschiedenen Berechtigten; die Beschränkung der Einsicht folgt § 51 Abs 2 (`Akteneinsicht.beschraenkungZulaessig`).
* **Beweisverwendung (`datenauswertung_beweismittel_beispiele`, `beweismittel_nur_bei_rechtmaessiger_anordnung`):** Eine nicht rechtmäßig angeordnete und bewilligte Maßnahme schließt die Verwendung der Ergebnisse als Beweismittel aus („nur“, bei sonstiger Nichtigkeit); eine rechtmäßige Anordnung allein erlaubt sie nicht (§ 144, § 157 Abs 2 bleiben).

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Rechtmäßigkeit der Anordnung und Bewilligung ist das Ergebnis der Prüfung in `Sicherstellung.pruefeDaten` (§ 115f Abs 2 und 4, § 115g Abs 3); sie wird hier nicht neu gerechnet. Die Datenumfänge sind Kategorien und ein Tagesbereich (`ErmittlungsmassnahmenDefinitionen.Datenumfang`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 49 Mutanten, 46 gültig, 42 getötet, 4 überlebt, 3 ungültig. Die 4 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Satz ohne brechenden Mutanten: `beweismittel_nur_bei_rechtmaessiger_anordnung` (die Definition `beweismittelVerwendbar` lässt keinen gültigen Mutanten zu; die Beispiele und der Allsatz tragen die Werte).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Inhalt der Suchparameter und der Auswertung selbst; die Bedeutung eines Ergebnisses für das Verfahren (‚von Bedeutung‘) ist eine Eingabe.
* Die Einzelheiten von § 101 Abs 2 zweiter Satz und § 103 Abs 2 (auf die § 115h Abs 1 Satz 4 verweist) und von § 144 und § 157 Abs 2 (auf die § 115i Abs 1 Satz 3, Abs 3 und § 115j verweisen): Diese Paragraphen gehören zu späteren Paketen und sind noch nicht modelliert; die Verwendbarkeit als Beweismittel ist deshalb die Eingabe `alsBeweismittelVerwendbar`. Die Brücken zu § 144 und § 157 Abs 2 sind Folgearbeit, sobald deren Module vorliegen. § 55 ist modelliert (`Beweisantraege`) und wird über `antragAufWeitereSuchparameter` und `antragAufWeitereSuchparameterFormgerecht` gerechnet.
* Die Form der Löschung der Originalsicherung und der Arbeitskopie im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115h, 115i, 115j StPO | `aufbereitung_beispiele`, `datenauswertung_loeschung_beispiele`, `auswertung_beispiele`, `datenauswertung_einsicht_beispiele`, `datenauswertung_vernichtung_beispiele`, `datenauswertung_beweismittel_beispiele`, `beweismittel_nur_bei_rechtmaessiger_anordnung`, `aufbereitung_mangelfrei_gdw`, `suchparameterantrag_wie_55`, `fehltWenn_eq_nil`

namespace AustrianLawLean.StPO.AufbereitungAuswertungDaten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen (Datenumfang imUmfangDerEntscheidung)
open AustrianLawLean.StPO.Sicherstellung (Ergebnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 115h: Aufbereitung von Daten -/

/-- Was bei der Aufbereitung geschehen ist (Abs 1 Satz 1 bis 3): jede Angabe eine Tatsache der Eingabe. `bewilligung` ist der Umfang der gerichtlichen Bewilligung (Datenkategorien und Zeitraum), `aufbereitet` der Umfang des aufbereiteten Datensatzes. -/
structure Aufbereitung where
  originalsicherungHergestellt : Bool
  arbeitskopieErstellt : Bool
  anhandDerArbeitskopieAufbereitet : Bool
  bewilligung : Datenumfang
  aufbereitet : Datenumfang
  ergebnisInAllgemeinGebraeuchlichemDateiformat : Bool
  ergebnisStrukturiert : Bool
  ergebnisElektronischWeiterverarbeitbar : Bool
  berichtErstellt : Bool
  berichtDokumentiertAblauf : Bool
  berichtHaeltWiederherstellungFest : Bool
  berichtHaeltEinschraenkungskriterienFest : Bool
  deriving DecidableEq, Repr

/-- Woran die Aufbereitung scheitert. -/
inductive Aufbereitungsmangel where
  | keineOriginalsicherung
  | keineArbeitskopie
  | nichtAnhandDerArbeitskopie
  | ueberUmfangDerBewilligung
  | dateiformatNichtAllgemeinGebraeuchlich
  | nichtStrukturiert
  | nichtWeiterverarbeitbar
  | keinBericht
  | berichtOhneAblauf
  | berichtOhneWiederherstellung
  | berichtOhneEinschraenkungskriterien
  deriving DecidableEq, Repr

/-- Eine Liste mit einem Eintrag, wenn die Bedingung nicht erfüllt ist. -/
def fehltWenn (erfuellt : Bool) (m : Aufbereitungsmangel) : List Aufbereitungsmangel := if erfuellt then [] else [m]

/-- § 115h Abs 1 Satz 1 bis 3: Eine Originalsicherung ist herzustellen, eine Arbeitskopie zu erstellen und anhand dieser sind die Daten im Umfang der gerichtlichen Bewilligung aufzubereiten (Satz 1); das Ergebnis ist in einem allgemein gebräuchlichen Dateiformat in strukturierter Form so herzustellen, dass
    die Daten elektronisch weiterverarbeitet werden können (Satz 2); ein Aufbereitungsbericht ist zu erstellen, der den Ablauf, den Umstand einer Wiederherstellung von Daten und die Kriterien der Einschränkung festhält (Satz 3). Jede nicht erfüllte Anforderung ist ein Mangel; der Text nennt keine Rechtsfolge eines Mangels (eine Ordnungsvorschrift: kein Verwertungsverbot aus § 115h).
    Der Umfang rechnet `ErmittlungsmassnahmenDefinitionen.imUmfangDerEntscheidung` (Z 2b, Z 2e).
    * @key p115h/abs1/satz1
    * @key p115h/abs1/satz2
    * @key p115h/abs1/satz3 -/
def aufbereitungsmaengel (a : Aufbereitung) : List Aufbereitungsmangel :=
  fehltWenn a.originalsicherungHergestellt .keineOriginalsicherung ++ fehltWenn a.arbeitskopieErstellt .keineArbeitskopie ++
  fehltWenn a.anhandDerArbeitskopieAufbereitet .nichtAnhandDerArbeitskopie ++ fehltWenn (imUmfangDerEntscheidung a.bewilligung a.aufbereitet) .ueberUmfangDerBewilligung ++
  fehltWenn a.ergebnisInAllgemeinGebraeuchlichemDateiformat .dateiformatNichtAllgemeinGebraeuchlich ++ fehltWenn a.ergebnisStrukturiert .nichtStrukturiert ++
  fehltWenn a.ergebnisElektronischWeiterverarbeitbar .nichtWeiterverarbeitbar ++ fehltWenn a.berichtErstellt .keinBericht ++
  fehltWenn a.berichtDokumentiertAblauf .berichtOhneAblauf ++ fehltWenn a.berichtHaeltWiederherstellungFest .berichtOhneWiederherstellung ++
  fehltWenn a.berichtHaeltEinschraenkungskriterienFest .berichtOhneEinschraenkungskriterien

/-- Eine Liste mit einem Eintrag fehlt genau dann, wenn die Bedingung erfüllt ist. -/
theorem fehltWenn_eq_nil (b : Bool) (m : Aufbereitungsmangel) : fehltWenn b m = [] ↔ b = true := by
  cases b <;> simp [fehltWenn]

/-- Satz: Die Aufbereitung ist mangelfrei genau dann, wenn alle Anforderungen des Abs 1 Satz 1 bis 3 erfüllt sind, darunter der Umfang der Aufbereitung nach `ErmittlungsmassnahmenDefinitionen.imUmfangDerEntscheidung` (Z 2b). § 115h nennt keine Rechtsfolge eines Mangels; der Satz verbindet die Mängelliste mit den Anforderungen des Textes. -/
theorem aufbereitung_mangelfrei_gdw (a : Aufbereitung) :
    aufbereitungsmaengel a = [] ↔
      (a.originalsicherungHergestellt = true ∧ a.arbeitskopieErstellt = true ∧ a.anhandDerArbeitskopieAufbereitet = true ∧ imUmfangDerEntscheidung a.bewilligung a.aufbereitet = true ∧
       a.ergebnisInAllgemeinGebraeuchlichemDateiformat = true ∧ a.ergebnisStrukturiert = true ∧ a.ergebnisElektronischWeiterverarbeitbar = true ∧
       a.berichtErstellt = true ∧ a.berichtDokumentiertAblauf = true ∧ a.berichtHaeltWiederherstellungFest = true ∧ a.berichtHaeltEinschraenkungskriterienFest = true) := by
  simp [aufbereitungsmaengel, List.append_eq_nil_iff, fehltWenn_eq_nil]

/-- Eine vollständige Aufbereitung als Beispiel: Bewilligung für die Datenkategorien 1 und 2 vom Tag 100 bis 200, aufbereitet die Kategorie 1 vom Tag 120 bis 180. -/
def beispielAufbereitung : Aufbereitung :=
  ⟨true, true, true, ⟨[1, 2], 100, 200⟩, ⟨[1], 120, 180⟩, true, true, true, true, true, true, true⟩

/-- § 115h Abs 1 Satz 4: „Gleiches gilt“ (Satz 1 bis 3), wenn Anlass besteht, nach § 101 Abs 2 zweiter Satz oder § 103 Abs 2 vorzugehen: Die Pflichten gelten bei einer bewilligten Beschlagnahme von Datenträgern und Daten (§ 115f) und bei einem Anlass nach diesen Bestimmungen (`besteht`); in keinem der Fälle sagt der Absatz nichts (`nichtGeregelt`).
    * @key p115h/abs1/satz4 -/
def aufbereitungspflichtig (beschlagnahmeDerDatenBewilligt anlassNachParagraph101Abs2Satz2OderParagraph103Abs2 : Bool) : Ausgang :=
  if beschlagnahmeDerDatenBewilligt || anlassNachParagraph101Abs2Satz2OderParagraph103Abs2 then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 1: Das vollständige Beispiel hat keinen Mangel; jede fehlende Anforderung ist ein eigener Mangel; ein aufbereiteter Datensatz mit einer Kategorie außerhalb der Bewilligung oder einem Zeitraum darüber hinaus überschreitet den Umfang; die Pflichten gelten bei Bewilligung oder dem Anlass nach Satz 4. -/
theorem aufbereitung_beispiele :
    aufbereitungsmaengel beispielAufbereitung = [] ∧
    aufbereitungsmaengel { beispielAufbereitung with originalsicherungHergestellt := false } = [.keineOriginalsicherung] ∧
    aufbereitungsmaengel { beispielAufbereitung with arbeitskopieErstellt := false } = [.keineArbeitskopie] ∧
    aufbereitungsmaengel { beispielAufbereitung with anhandDerArbeitskopieAufbereitet := false } = [.nichtAnhandDerArbeitskopie] ∧
    aufbereitungsmaengel { beispielAufbereitung with aufbereitet := ⟨[1, 3], 120, 180⟩ } = [.ueberUmfangDerBewilligung] ∧
    aufbereitungsmaengel { beispielAufbereitung with aufbereitet := ⟨[1], 120, 201⟩ } = [.ueberUmfangDerBewilligung] ∧
    aufbereitungsmaengel { beispielAufbereitung with ergebnisInAllgemeinGebraeuchlichemDateiformat := false } = [.dateiformatNichtAllgemeinGebraeuchlich] ∧
    aufbereitungsmaengel { beispielAufbereitung with ergebnisStrukturiert := false } = [.nichtStrukturiert] ∧
    aufbereitungsmaengel { beispielAufbereitung with ergebnisElektronischWeiterverarbeitbar := false } = [.nichtWeiterverarbeitbar] ∧
    aufbereitungsmaengel { beispielAufbereitung with berichtErstellt := false } = [.keinBericht] ∧
    aufbereitungsmaengel { beispielAufbereitung with berichtDokumentiertAblauf := false } = [.berichtOhneAblauf] ∧
    aufbereitungsmaengel { beispielAufbereitung with berichtHaeltWiederherstellungFest := false } = [.berichtOhneWiederherstellung] ∧
    aufbereitungsmaengel { beispielAufbereitung with berichtHaeltEinschraenkungskriterienFest := false } = [.berichtOhneEinschraenkungskriterien] ∧
    aufbereitungspflichtig true false = .besteht ∧ aufbereitungspflichtig false true = .besteht ∧ aufbereitungspflichtig false false = .nichtGeregelt := by
  decide

/-- Wie das Verfahren endet (Abs 2 Satz 2 und 3). -/
inductive Verfahrensende where
  | rechtskraeftigerAbschluss
  | einstellung
  | anderes
  deriving DecidableEq, Repr

/-- § 115h Abs 2 Satz 1: Die Staatsanwaltschaft hat das Ergebnis der Datenaufbereitung dem Gericht bei Einbringung der Anklage zu übermitteln (`besteht`); ohne Anklage sagt der Satz nichts (`nichtGeregelt`).
    * @key p115h/abs2/satz1 -/
def ergebnisAnGerichtUebermitteln (anklageEingebracht : Bool) : Ausgang := if anklageEingebracht then .besteht else .nichtGeregelt

/-- Wer die Löschung vornimmt oder anordnet (Abs 2 Satz 2 und 3): das Gericht nach rechtskräftigem Abschluss, die Staatsanwaltschaft im Fall der Einstellung. -/
def loeschungDurch : Verfahrensende → Option Stelle
  | .rechtskraeftigerAbschluss => some .gericht
  | .einstellung => some .staatsanwaltschaft
  | .anderes => none

/-- § 115h Abs 2 Satz 2 und 3: Das Gericht hat nach rechtskräftigem Abschluss des Verfahrens das Ergebnis zu löschen und die Löschung der Originalsicherung sowie der Arbeitskopie anzuordnen, soweit sie nicht in einem anderen, bereits anhängigen Strafverfahren als Beweismittel Verwendung finden; Gleiches gilt für die Staatsanwaltschaft im Fall der Einstellung. Findet das Ergebnis dort Verwendung, besteht die Pflicht nicht
    sagt der Satz nichts (`nichtGeregelt`, ‚soweit‘ ohne ‚nur‘: nicht `ausgeschlossen`); sonst besteht sie (`besteht`); bei anderem Ende sagt der Absatz nichts (`nichtGeregelt`); ist die Verwendung offen, ist es auch das Ergebnis.
    * @key p115h/abs2/satz2
    * @key p115h/abs2/satz3 -/
def loeschung (e : Verfahrensende) (inAnderemAnhaengigemVerfahrenAlsBeweismittel : Wertung) : Ausgang :=
  match e with
  | .anderes => .nichtGeregelt
  | _ => vonWertungHinreichend (Wertung.nicht inAnderemAnhaengigemVerfahrenAlsBeweismittel)

/-- Beispiele zu Abs 2: Übermittlung bei Anklage; Löschung nach Rechtskraft durch das Gericht, bei Einstellung durch die Staatsanwaltschaft; bei Verwendung in einem anderen anhängigen Verfahren sagt der Satz nichts. -/
theorem datenauswertung_loeschung_beispiele :
    ergebnisAnGerichtUebermitteln true = .besteht ∧ ergebnisAnGerichtUebermitteln false = .nichtGeregelt ∧
    loeschungDurch .rechtskraeftigerAbschluss = some .gericht ∧ loeschungDurch .einstellung = some .staatsanwaltschaft ∧ loeschungDurch .anderes = none ∧
    loeschung .rechtskraeftigerAbschluss .nein = .besteht ∧ loeschung .einstellung .nein = .besteht ∧ loeschung .rechtskraeftigerAbschluss .ja = .nichtGeregelt ∧
    loeschung .einstellung .offen = .offen ∧ loeschung .anderes .nein = .nichtGeregelt := by
  decide

/-! ## § 115i: Auswertung von Daten -/

/-- Woran die Dokumentation der Auswertung scheitert. -/
inductive Dokumentationsmangel where
  | suchparameterFehlen
  | trefferzahlFehlt
  deriving DecidableEq, Repr

/-- § 115i Abs 1 Satz 2: Die Suchparameter und die Anzahl der durch sie erzielten Suchtreffer sind im Akt zu dokumentieren: Fehlt eines davon, ist das ein Mangel (Ordnungsvorschrift ohne genannte Rechtsfolge).
    * @key p115i/abs1/satz2 -/
def dokumentationMaengel (suchparameterImAkt trefferzahlImAkt : Bool) : List Dokumentationsmangel :=
  (if suchparameterImAkt then [] else [.suchparameterFehlen]) ++ (if trefferzahlImAkt then [] else [.trefferzahlFehlt])

/-- § 115i Abs 1 Satz 1: Das Ergebnis der Datenaufbereitung ist inhaltlich auszuwerten; zu diesem Zweck „können“ Suchparameter festgelegt werden: Befugnis, wenn das Ergebnis der Datenaufbereitung vorliegt (`besteht`); sonst nichts geregelt.
    * @key p115i/abs1/satz1 -/
def suchparameterFestlegbar (ergebnisDerDatenaufbereitungLiegtVor : Bool) : Ausgang := if ergebnisDerDatenaufbereitungLiegtVor then .besteht else .nichtGeregelt

/-- § 115i Abs 1 Satz 3: Die Staatsanwaltschaft hat diejenigen Ergebnisse der Auswertung zu den Akten zu nehmen, die für das Verfahren von Bedeutung sind und als Beweismittel verwendet werden dürfen (§ 115j Abs 1, § 144, § 157 Abs 2): Pflicht bei beidem (`besteht`); fehlt eines feststehend, sagt der Satz nichts (`nichtGeregelt`; was nicht verwendet werden darf,
    ist nach Abs 5 zu vernichten); feststehend schlägt offen.
    * @key p115i/abs1/satz3 -/
def zuAktenZuNehmen (vonBedeutung alsBeweismittelVerwendbar : Wertung) : Ausgang := vonWertungHinreichend (Wertung.und vonBedeutung alsBeweismittelVerwendbar)

/-- Wer ein Recht oder eine Pflicht hat: Beschuldigter, Opfer, von der Auswertung betroffene Person oder andere Person. -/
inductive Betroffener where
  | beschuldigter
  | opfer
  | vonDerAuswertungBetroffene
  | andere
  deriving DecidableEq, Repr

/-- § 115i Abs 2 Satz 1: Der Beschuldigte und das Opfer haben das Recht, die Auswertung von Daten anhand weiterer Suchparameter zu beantragen (§ 55): `besteht` für beide (für den Beschuldigten als das Recht nach § 55 Abs 1 Satz 1, `Beweisantraege.antragsrecht`); für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p115i/abs2/satz1 -/
def antragAufWeitereSuchparameter : Betroffener → Ausgang
  | .beschuldigter => AustrianLawLean.StPO.Beweisantraege.antragsrecht true
  | .opfer => .besteht
  | _ => .nichtGeregelt

/-- § 115i Abs 2 Satz 1 mit § 55 Abs 1 Satz 2 und 3: Die Form des Antrags auf weitere Suchparameter richtet sich nach § 55 (`Beweisantraege.antragFormgerecht`): Beweisthema, Beweismittel (hier: die Suchparameter), die erforderlichen Informationen und, soweit die Eignung nicht offensichtlich ist, deren Begründung sind notwendig (`ausgeschlossen`, wenn eines fehlt; sonst `nichtGeregelt`).
    * @key p115i/abs2/satz1 -/
def antragAufWeitereSuchparameterFormgerecht (a : AustrianLawLean.StPO.Beweisantraege.Beweisantrag) : Ausgang :=
  AustrianLawLean.StPO.Beweisantraege.antragFormgerecht a

/-- Brücke zu § 55: Das Antragsrecht des Beschuldigten auf weitere Suchparameter ist das des § 55 Abs 1 Satz 1 und die Form richtet sich nach § 55 Abs 1 Satz 2 und 3. -/
theorem suchparameterantrag_wie_55 (a : AustrianLawLean.StPO.Beweisantraege.Beweisantrag) :
    antragAufWeitereSuchparameter .beschuldigter = AustrianLawLean.StPO.Beweisantraege.antragsrecht true ∧
    antragAufWeitereSuchparameterFormgerecht a = AustrianLawLean.StPO.Beweisantraege.antragFormgerecht a ∧
    antragAufWeitereSuchparameterFormgerecht ⟨true, true, true, true, false⟩ = .nichtGeregelt ∧
    antragAufWeitereSuchparameterFormgerecht ⟨true, true, true, false, false⟩ = .ausgeschlossen ∧
    antragAufWeitereSuchparameterFormgerecht ⟨true, true, true, false, true⟩ = .nichtGeregelt ∧
    antragAufWeitereSuchparameterFormgerecht ⟨false, true, true, true, true⟩ = .ausgeschlossen := by
  refine ⟨rfl, rfl, ?_, ?_, ?_, ?_⟩ <;> decide

/-- § 115i Abs 2 Satz 2: Wurden die Datenträger und Daten des Beschuldigten oder Opfers beschlagnahmt, ist ihnen zu ermöglichen, das Ergebnis der Datenaufbereitung einzusehen (`besteht`); „anderen Personen steht eine solche Einsichtnahme nicht zu“ (`ausgeschlossen`). Ob ein Beschuldigter oder ein Opfer, dessen Daten nicht beschlagnahmt wurden, eine „andere Person“ ist, sagt der Text nicht (`nichtGeregelt`). Das Einsichtsrecht der von der Auswertung betroffenen Personen nach Abs 4 Satz 2 betrifft das Ergebnis der
    Auswertung, nicht das der Aufbereitung.
    * @key p115i/abs2/satz2 -/
def einsichtInErgebnisDerAufbereitung (p : Betroffener) (datenBeschlagnahmt : Bool) : Ausgang :=
  match p with
  | .beschuldigter | .opfer => if datenBeschlagnahmt then .besteht else .nichtGeregelt
  | .vonDerAuswertungBetroffene | .andere => .ausgeschlossen

/-- § 115i Abs 2 Satz 3: § 51 Abs 2 gilt sinngemäß: Die Einsicht darf beschränkt werden, soweit § 51 Abs 2 es zulässt (`Akteneinsicht.beschraenkungZulaessig`, Satz 2 des § 51 Abs 2: vor Beendigung des Ermittlungsverfahrens und nur soweit besondere Umstände befürchten lassen, dass durch sofortige Kenntnisnahme der Zweck der Ermittlungen gefährdet wäre).
    * @key p115i/abs2/satz3 -/
def einsichtBeschraenkbar (ermittlungsverfahrenBeendet : Bool) (zweckGefaehrdet : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Akteneinsicht.beschraenkungZulaessig ermittlungsverfahrenBeendet zweckGefaehrdet

/-- § 115i Abs 3: Auf Antrag des Beschuldigten sind weitere Ergebnisse der Auswertung zu den Akten zu nehmen, wenn diese für das weitere Verfahren von Bedeutung sind und als Beweismittel verwendet werden dürfen (`besteht`); ohne Antrag oder wenn eines fehlt, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p115i/abs3 -/
def weitereErgebnisseAufAntrag (antragDesBeschuldigten : Bool) (vonBedeutung alsBeweismittelVerwendbar : Wertung) : Ausgang :=
  if antragDesBeschuldigten then vonWertungHinreichend (Wertung.und vonBedeutung alsBeweismittelVerwendbar) else .nichtGeregelt

/-- § 115i Abs 4 Satz 1: Bei der Auswertung sind die Persönlichkeitsrechte soweit wie möglich zu wahren und die Auswertung ist auf das unvermeidbare Maß zu beschränken: Die Auswertung entspricht, wenn beides erfüllt ist (`ja`); steht ein Mangel fest, entspricht sie nicht (`nein`); feststehend schlägt offen. Eine Rechtsfolge nennt der Satz nicht.
    * @key p115i/abs4/satz1 -/
def auswertungEntspricht (persoenlichkeitsrechteSoWeitWieMoeglichGewahrt aufUnvermeidbaresMassBeschraenkt : Wertung) : Wertung :=
  Wertung.und persoenlichkeitsrechteSoWeitWieMoeglichGewahrt aufUnvermeidbaresMassBeschraenkt

/-- § 115i Abs 4 Satz 2: Die von der Auswertung betroffenen Personen haben das Recht, das Ergebnis der Auswertung insoweit einzusehen, als ihre Daten betroffen sind (`besteht` für die betroffene Person; der Umfang ist auf ihre Daten beschränkt). Für andere sagt der Satz nichts.
    * @key p115i/abs4/satz2 -/
def einsichtInErgebnisDerAuswertung (p : Betroffener) : Ausgang :=
  match p with
  | .vonDerAuswertungBetroffene => .besteht
  | _ => .nichtGeregelt

/-- § 115i Abs 4 Satz 3: Über das Einsichtsrecht und das Antragsrecht nach Abs 5 hat die Staatsanwaltschaft diese Personen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, zu informieren (`besteht`); ist beides nicht der Fall, sagt der Satz nichts (`nichtGeregelt`; ‚sofern‘ ohne ‚nur‘ ist hinreichend, die Information ist nicht verboten; siehe die Wortlautfragen).
    * @key p115i/abs4/satz3 -/
def informationspflicht (identitaetBekannt : Bool) (ohneBesonderenAufwandFeststellbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.ofBool identitaetBekannt) ohneBesonderenAufwandFeststellbar)

/-- § 115i Abs 5 Satz 1: Auf Antrag des Beschuldigten oder von Amts wegen sind Daten aus dem Ergebnis der Datenaufbereitung zu vernichten, wenn sie für ein Strafverfahren nicht von Bedeutung sein können oder als Beweismittel nicht verwendet werden dürfen: Pflicht bei einem der beiden Gründe (`besteht`; feststehend schlägt offen), sonst nichts geregelt.
    * @key p115i/abs5/satz1 -/
def vernichtungspflicht (nichtVonBedeutungSeinKoennen alsBeweismittelNichtVerwendbar : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder nichtVonBedeutungSeinKoennen alsBeweismittelNichtVerwendbar)

/-- § 115i Abs 5 Satz 2: Das Antragsrecht auf Vernichtung steht auch den in Abs 4 genannten betroffenen Personen zu: `besteht` für Beschuldigte und von der Auswertung betroffene Personen, für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p115i/abs5/satz2 -/
def antragAufVernichtung : Betroffener → Ausgang
  | .beschuldigter | .vonDerAuswertungBetroffene => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zu § 115i Abs 1 bis 3: Dokumentation; Suchparameter; Ergebnisse zu den Akten; Antrags- und Einsichtsrechte; Beschränkung nach § 51 Abs 2 (nach Beendigung des Ermittlungsverfahrens ausgeschlossen, vorher bei Gefährdung des Zwecks). -/
theorem auswertung_beispiele :
    dokumentationMaengel true true = [] ∧ dokumentationMaengel false true = [.suchparameterFehlen] ∧ dokumentationMaengel true false = [.trefferzahlFehlt] ∧
    dokumentationMaengel false false = [.suchparameterFehlen, .trefferzahlFehlt] ∧
    suchparameterFestlegbar true = .besteht ∧ suchparameterFestlegbar false = .nichtGeregelt ∧
    zuAktenZuNehmen .ja .ja = .besteht ∧ zuAktenZuNehmen .ja .nein = .nichtGeregelt ∧ zuAktenZuNehmen .nein .offen = .nichtGeregelt ∧ zuAktenZuNehmen .ja .offen = .offen ∧
    antragAufWeitereSuchparameter .beschuldigter = .besteht ∧ antragAufWeitereSuchparameter .opfer = .besteht ∧ antragAufWeitereSuchparameter .andere = .nichtGeregelt ∧
    antragAufWeitereSuchparameter .vonDerAuswertungBetroffene = .nichtGeregelt := by
  decide

/-- Beispiele zu den Einsichtsrechten: Beschuldigter und Opfer mit beschlagnahmten Daten besteht, ohne beschlagnahmte Daten nicht geregelt, andere Personen ausgeschlossen; die Einsicht in das Ergebnis der Auswertung steht der betroffenen Person zu; die Beschränkung der Einsicht richtet sich nach § 51 Abs 2. -/
theorem datenauswertung_einsicht_beispiele :
    einsichtInErgebnisDerAufbereitung .beschuldigter true = .besteht ∧ einsichtInErgebnisDerAufbereitung .opfer true = .besteht ∧
    einsichtInErgebnisDerAufbereitung .beschuldigter false = .nichtGeregelt ∧ einsichtInErgebnisDerAufbereitung .andere true = .ausgeschlossen ∧
    einsichtInErgebnisDerAufbereitung .vonDerAuswertungBetroffene true = .ausgeschlossen ∧
    einsichtInErgebnisDerAuswertung .vonDerAuswertungBetroffene = .besteht ∧ einsichtInErgebnisDerAuswertung .andere = .nichtGeregelt ∧
    einsichtBeschraenkbar false .ja = .nichtGeregelt ∧ einsichtBeschraenkbar true .ja = .ausgeschlossen ∧ einsichtBeschraenkbar false .nein = .ausgeschlossen ∧
    weitereErgebnisseAufAntrag true .ja .ja = .besteht ∧ weitereErgebnisseAufAntrag false .ja .ja = .nichtGeregelt ∧ weitereErgebnisseAufAntrag true .ja .nein = .nichtGeregelt ∧
    informationspflicht true .nein = .besteht ∧ informationspflicht false .ja = .besteht ∧ informationspflicht false .nein = .nichtGeregelt ∧ informationspflicht false .offen = .offen ∧
    auswertungEntspricht .ja .ja = .ja ∧ auswertungEntspricht .ja .nein = .nein ∧ auswertungEntspricht .offen .nein = .nein ∧ auswertungEntspricht .ja .offen = .offen := by
  decide

/-- Beispiele zu Abs 5: Vernichtungspflicht bei einem der beiden Gründe; Antragsrecht für den Beschuldigten und die betroffenen Personen. -/
theorem datenauswertung_vernichtung_beispiele :
    vernichtungspflicht .ja .nein = .besteht ∧ vernichtungspflicht .nein .ja = .besteht ∧ vernichtungspflicht .nein .nein = .nichtGeregelt ∧
    vernichtungspflicht .nein .offen = .offen ∧ vernichtungspflicht .ja .offen = .besteht ∧
    antragAufVernichtung .beschuldigter = .besteht ∧ antragAufVernichtung .vonDerAuswertungBetroffene = .besteht ∧ antragAufVernichtung .opfer = .nichtGeregelt ∧
    antragAufVernichtung .andere = .nichtGeregelt := by
  decide

/-! ## § 115j: Verwendung der Ergebnisse als Beweismittel -/

/-- Ob die Ermittlungsmaßnahme rechtmäßig angeordnet und bewilligt wurde (§ 115f Abs 2 und 4 sowie § 115g Abs 3): Das Ergebnis der Prüfung nach `Sicherstellung.pruefeDaten` als Wertung: zulässig `ja`, unzulässig `nein`, offen `offen` (`Sicherstellung.Ergebnis.alsWertung`). -/
def rechtmaessigAngeordnetUndBewilligt (e : Ergebnis) : Wertung := e.alsWertung

/-- § 115j Abs 1: Als Beweismittel dürfen Ergebnisse einer Auswertung bei sonstiger Nichtigkeit „nur“ verwendet werden, wenn die Ermittlungsmaßnahme rechtmäßig angeordnet und bewilligt wurde: notwendige Bedingung: Ist sie nicht erfüllt, ist die Verwendung `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts (`nichtGeregelt`; § 144 und § 157 Abs 2 bleiben).
    * @key p115j/abs1 -/
def beweismittelVerwendbar (e : Ergebnis) : Ausgang := vonWertungNotwendig (rechtmaessigAngeordnetUndBewilligt e)

/-- Befund: Nur eine rechtmäßig angeordnete und bewilligte Maßnahme lässt die Verwendung der Ergebnisse überhaupt zu; eine unzulässige schließt sie aus, eine offene lässt es offen. -/
theorem beweismittel_nur_bei_rechtmaessiger_anordnung (e : Ergebnis) :
    beweismittelVerwendbar e = .ausgeschlossen ↔ ∃ m, e = .unzulaessig m := by
  cases e <;> simp [beweismittelVerwendbar, rechtmaessigAngeordnetUndBewilligt, AustrianLawLean.StPO.Sicherstellung.Ergebnis.alsWertung, vonWertungNotwendig]

/-- § 115j Abs 2: Ergeben sich bei der Auswertung Hinweise auf die Begehung einer anderen strafbaren Handlung als derjenigen, die Anlass zur Beschlagnahme gegeben hat, ist mit diesen ein gesonderter Akt anzulegen, soweit die Verwendung als Beweismittel zulässig ist (Abs 1, § 144, § 157 Abs 2): Pflicht, wenn sie zulässig ist (`besteht`); ist sie es nicht, sagt der Absatz nichts (`nichtGeregelt`; eine Wortlautfrage zu ‚soweit‘); ohne anderen Hinweis nichts geregelt.
    * @key p115j/abs2 -/
def gesondertenAktAnlegen (hinweisAufAndereStraftat : Bool) (verwendungAlsBeweismittelZulaessig : Wertung) : Ausgang :=
  if hinweisAufAndereStraftat then vonWertungHinreichend verwendungAlsBeweismittelZulaessig else .nichtGeregelt

/-- Beispiele zu § 115j: Die Verwendung als Beweismittel ist bei unzulässiger Maßnahme ausgeschlossen, bei zulässiger nichts geregelt, bei offener offen; der gesonderte Akt. -/
theorem datenauswertung_beweismittel_beispiele :
    beweismittelVerwendbar (.unzulaessig .keineBewilligungKeineGefahr) = .ausgeschlossen ∧ beweismittelVerwendbar (.unzulaessig .voraussetzungFehlt) = .ausgeschlossen ∧
    beweismittelVerwendbar (.zulaessig .angeordnet) = .nichtGeregelt ∧ beweismittelVerwendbar (.zulaessig .vonSichAus) = .nichtGeregelt ∧
    beweismittelVerwendbar .offen = .offen ∧
    gesondertenAktAnlegen true .ja = .besteht ∧ gesondertenAktAnlegen true .nein = .nichtGeregelt ∧ gesondertenAktAnlegen true .offen = .offen ∧ gesondertenAktAnlegen false .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AufbereitungAuswertungDaten
