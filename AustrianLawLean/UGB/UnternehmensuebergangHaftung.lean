import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Unternehmensübergang: Übernahme der Rechtsverhältnisse, Haftung von Veräußerer, Erwerber und Erben (§§ 38 bis 40 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 38 (`NOR40165275`), § 39 (`NOR40165276`), § 40 (`NOR40069809`).

Zitate:
* **§ 38 UGB:**
  * § 38 Abs 1 Satz 1: „Wer ein unter Lebenden erworbenes Unternehmen fortführt, übernimmt, sofern nichts anderes vereinbart ist, zum Zeitpunkt des Unternehmensübergangs die unternehmensbezogenen, nicht höchstpersönlichen Rechtsverhältnisse des Veräußerers mit den bis dahin begründeten Rechten und Verbindlichkeiten.“
  * § 38 Abs 1 Satz 2: „Für unternehmensbezogene Verbindlichkeiten des Veräußerers bestellte Sicherheiten bleiben für diese Verbindlichkeiten aufrecht.“
  * § 38 Abs 1 Satz 3: „Der Veräußerer haftet nach Maßgabe des § 39 für die unternehmensbezogenen Verbindlichkeiten fort.“
  * § 38 Abs 2 Satz 1: „Der Dritte kann der Übernahme seines Vertragsverhältnisses binnen dreier Monate nach Mitteilung davon sowohl gegenüber dem Veräußerer als auch gegenüber dem Erwerber widersprechen; in der Mitteilung ist er auf das Widerspruchsrecht hinzuweisen.“
  * § 38 Abs 2 Satz 2: „Dies gilt auch für den Besteller einer für unternehmensbezogene Verbindlichkeiten des Veräußerers gewährten Sicherheit.“
  * § 38 Abs 2 Satz 3: „Im Falle eines wirksamen Widerspruchs besteht das Vertragsverhältnis mit dem Veräußerer fort.“
  * § 38 Abs 3 Satz 1: „Wurde dem Dritten nicht nachweislich mitgeteilt, ob das Vertragsverhältnis vom Erwerber übernommen wurde, oder kann dieser Übernahme noch widersprochen werden, so kann er sowohl gegenüber dem Veräußerer als auch gegenüber dem Erwerber auf das Vertragsverhältnis bezogene Erklärungen abgeben und seine Verbindlichkeiten erfüllen.“
  * § 38 Abs 3 Satz 2: „Dies gilt auch für den Besteller einer für unternehmensbezogene Verbindlichkeiten des Veräußerers gewährten Sicherheit.“
  * § 38 Abs 4 Satz 1: „Werden unternehmensbezogene Rechtsverhältnisse des Veräußerers vom Erwerber nicht übernommen, so haftet er dennoch für die damit verbundenen Verbindlichkeiten.“
  * § 38 Abs 4 Satz 2: „Dies gilt auch, wenn der Erwerber nur einzelne Verbindlichkeiten des Veräußerers nicht übernimmt.“
  * § 38 Abs 4 Satz 3: „Eine davon abweichende Vereinbarung über die Haftung ist einem Dritten gegenüber nur wirksam, wenn sie beim Unternehmensübergang in das Firmenbuch eingetragen, auf verkehrsübliche Weise bekannt gemacht oder dem Dritten vom Veräußerer oder vom Erwerber mitgeteilt wurde.“
  * § 38 Abs 5: „Wird ein Unternehmen im Weg eines Zwangsvollstreckungsverfahrens, eines Insolvenzverfahrens oder einer Überwachung des Schuldners durch einen Treuhänder der Gläubiger erworben, so finden diese Bestimmungen keine Anwendung.“
  * § 38 Abs 5a Satz 1: „Nicht als Erwerb eines Unternehmens im Sinn des Abs. 1 gilt die Fortführung im Weg der Pacht, der Leihe, der Fruchtnießung, des Rechtes des Gebrauchs und der Beendigung dieser Verträge.“
  * § 38 Abs 5a Satz 2: „Auch in diesen Fällen kann jedoch ein Dritter oder ein Sicherheitenbesteller gegenüber dem neuen Unternehmer Erklärungen in Bezug auf ein zum früheren Unternehmer bestehendes, unternehmensbezogenes und nicht höchstpersönliches Vertragsverhältnis abgeben und seine Verbindlichkeiten erfüllen, solange ihm die Fortführung des Unternehmens im Weg der Pacht, der Leihe, der Fruchtnießung, des Rechtes des Gebrauchs oder der Beendigung dieser Verträge nicht bekannt ist.“
  * § 38 Abs 6: „Eine durch andere Bestimmungen begründete Haftung oder Übernahme von Rechtsverhältnissen durch den Erwerber bleibt unberührt.“
* **§ 39 UGB:**
  * § 39 Satz 1: „Übernimmt der Erwerber des Unternehmens unternehmensbezogene Rechtsverhältnisse des Veräußerers mit den bis zum Unternehmensübergang begründeten Rechten und Verbindlichkeiten, so haftet der Veräußerer für diese Verbindlichkeiten nur, soweit sie vor Ablauf von fünf Jahren nach dem Unternehmensübergang fällig werden.“
  * § 39 Satz 2: „Ansprüche daraus verjähren innerhalb der für die jeweilige Verbindlichkeit geltenden Verjährungsfrist, längstens jedoch in drei Jahren.“
* **§ 40 UGB:**
  * § 40 Abs 1: „Wird ein zu einem Nachlass gehörendes Unternehmen von dem Erben fortgeführt, so haftet er für die unternehmensbezogenen Verbindlichkeiten unbeschadet seiner Haftung als Erbe unbeschränkt.“
  * § 40 Abs 2 Satz 1: „Die unbeschränkte Haftung tritt nicht ein, wenn die Fortführung des Unternehmens spätestens drei Monate nach Einantwortung eingestellt oder die Haftung in sinngemäßer Anwendung des § 38 Abs. 4 ausgeschlossen wird.“
  * § 40 Abs 2 Satz 2: „Ist der Erbe nicht geschäftsfähig und ist für ihn kein gesetzlicher Vertreter bestellt, so endet diese Frist nicht vor dem Ablauf von drei Monaten seit der Bestellung eines gesetzlichen Vertreters oder seit dem Eintritt der Geschäftsfähigkeit des Erben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 38 (15 Treffer, davon die ersten 10 gelesen), § 39 (1 Treffer), § 40 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 38, OGH **RS0127524** (`ECLI:AT:OGH0002:2011:RS0127524`, 6Ob242/11y; 8Ob2/15z; 6Ob80/18k; 6Ob79/19i (6Ob80/19m); 2019-12-31): »Nach herrschender Auffassung reicht dabei zwar ein enger zeitlicher Zusammenhang aus.« und »Ein derartiger enger zeitlicher Zusammenhang wird in der Literatur bereits bei Ablauf eines Monats seit dem Unternehmensübergang verneint.« Siehe Spannungen (`beimUebergangEingetragen`).
* § 38, OGH **RS0132820** (`ECLI:AT:OGH0002:2019:RS0132820`, 6Ob79/19i (6Ob80/19m); 2019-08-29): »Ein derartiger enger zeitlicher Zusammenhang kann aber auch dann verneint werden, wenn sich die Verspätung aus einem – aufgrund eines Verbesserungsauftrags – längeren Firmenbuchverfahren zur Bewilligung der Eintragung des Haftungsausschlusses ergibt.« Eingabe `verspaetungDurchVerbesserungsauftrag`.
* § 38, OLG **RW0001118** (`ECLI:AT:OLG0009:2024:RW0001118`, 6R200/24m; 2024-08-20): »Ein enger zeitlicher Zusammenhang reicht aus.« Dieselbe Aussage in **RW0001115**, **RW0001116** und **RW0001117** (alle 2024-08-20; gleichlautend, nicht einzeln zitiert).
* § 38, OGH **RS0127526** (`ECLI:AT:OGH0002:2011:RS0127526`, 6Ob242/11y; 8Ob2/15z; 2015-02-26): »Ein Haftungsausschluss muss zwischen Veräußerer und Erwerber tatsächlich vereinbart worden sein, und zwar spätestens beim Unternehmensübergang, wie sich zwingend aus § 38 Abs 4 letzter Satz UGB ergibt.« Das Modell verlangt diese Vereinbarung (`vereinbartSpaetestensBeiUebergang`); der Satz Eine aus dem Titelgeschäft hervorgehende Nichtübernahme genügt dabei (sinngemäß) ist nicht modelliert.
* § 38, OGH **RS0131687** (`ECLI:AT:OGH0002:2017:RS0131687`, 5Ob133/17w; 2017-09-26): »Mangels abweichender Vereinbarung sind die Verwalterpflichten nicht als höchstpersönlich im Sinn des § 38 Abs 1 UGB anzusehen.« Einordnung der Höchstpersönlichkeit im Einzelfall (Wertung `Rechtsverhaeltnis.hoechstpersoenlich`); sonst nicht modelliert.
* § 38 und § 39, OGH **RS0118144** (`ECLI:AT:OGH0002:2003:RS0118144`, 5Ob182/03f; 6Ob136/16t; 2016-08-30): »Die den §§26, 159 HGB entnehmbare Wertung, dass die Haftung spätestens nach fünf Jahren ihr Ende finden soll, lässt sich auch auf die Haftung für weiterlaufende Dauerschuldverhältnisse übertragen« Der Rechtssatz betrifft das Ausscheiden eines Gesellschafters (Eintragung des Ausscheidens); eine Übertragung auf § 39 UGB (Veräußerer) belegt er nicht und das Modell nimmt sie nicht vor.
* Gestrichen: § 38, OLG **RW0000932** (Zuständigkeit der Handelsgerichte nach § 51 JN für Klagen aus dem gesetzlichen Schuldbeitritt nach § 38 UGB): Zuständigkeitsrecht, nicht modelliert.

## Spannungen

### Der Haftungsausschluss muss „beim Unternehmensübergang“ eingetragen werden: ein enger zeitlicher Zusammenhang genügt, bei einem Monat wird er in der Literatur verneint
**Art:** Höchstgericht

**Wortlaut:** § 38 Abs 4 Satz 3 UGB (NOR40165275): „Eine davon abweichende Vereinbarung über die Haftung ist einem Dritten gegenüber nur wirksam, wenn sie beim Unternehmensübergang in das Firmenbuch eingetragen, auf verkehrsübliche Weise bekannt gemacht oder dem Dritten vom Veräußerer oder vom Erwerber mitgeteilt wurde.“

**Rechtsprechung:** OGH RS0127524 (6Ob242/11y u. a., 2019-12-31): »Nach herrschender Auffassung reicht dabei zwar ein enger zeitlicher Zusammenhang aus.« und »Ein derartiger enger zeitlicher Zusammenhang wird in der Literatur bereits bei Ablauf eines Monats seit dem Unternehmensübergang verneint.« OGH RS0132820 (6Ob79/19i, 2019-08-29): »Ein derartiger enger zeitlicher Zusammenhang kann aber auch dann verneint werden, wenn sich die Verspätung aus einem – aufgrund eines Verbesserungsauftrags – längeren Firmenbuchverfahren zur Bewilligung der Eintragung des Haftungsausschlusses ergibt.«

**Modell:** `beimUebergangEingetragen` rechnet den Wortlaut (am Tag des Übergangs: `ja`), die Rechtsprechung (innerhalb des Monats nach einer Wertung des Zusammenhangs, bei Verbesserungsauftrag nicht über `offen` hinaus; ab dem Tag, der dem Übergang nach einem Monat entspricht, `offen`: Lehrmeinung, kein Holding); `eintragung_beim_uebergang_beispiele` zeigt die Grenzen. Der Monat ist eine Höchstgrenze und wird nicht auf einen Werktag verschoben (kein Beginn einer Handlungsfrist). Der Zeitbezug „beim Unternehmensübergang“ steht im Wortlaut vor allen drei Alternativen (Eintragung, Bekanntmachung, Mitteilung); die Rechtsprechung behandelt nur die Eintragung. Das Modell liest ihn für alle drei: `verkehrsueblichBekanntGemacht` und `demDrittenMitgeteilt` bedeuten „beim Übergang“, den Zeitbezug wendet der Aufrufer an. Der Monat nach dem Übergang ist eine berichtete Lehrmeinung, deshalb dort `offen` statt `nein`.

**Wortlautfragen (ohne Rechtsprechung):**
* § 38 Abs 2 Satz 1 verlangt den Hinweis auf das Widerspruchsrecht in der Mitteilung, sagt aber nicht, ob die Frist von drei Monaten ohne den Hinweis läuft. Das Modell gibt dann nach dem rechnerischen Ende `offen` statt `nein` (`widerspruchMoeglich`).
* § 38 Abs 2 Satz 1 nennt keine Regel für ein Fristende an einem freien Tag; der Widerspruch ist eine Erklärung, vor deren Ablauf sie zugehen muss, ein Ende an einem freien Tag rückt daher auf den nächsten Werktag (`Fristfunktion.zivilrecht`: § 903 Satz 3 ABGB, Art 5 EuFrÜb; OGH 1 Ob 55/13i, RS0017550, `Grundlagen.Fristende`); `offen` ist es nur bei einem Ende am Karfreitag (`widerspruch_fristgrenzen`).
* § 39 Satz 1 („vor Ablauf von fünf Jahren nach dem Unternehmensübergang fällig“) und § 10 Abs 1b (zumindest einen Monat lang) nennen den Endtag nicht; das Modell rechnet einheitlich nach § 902 Abs 2 ABGB: Die Frist endet mit Ablauf des Tages, der dem Ereignistag nach Jahren oder Monaten entspricht, dieser Tag zählt noch dazu (`veraeussererHaftetFuerFaelligkeit`, `veraeusserer_haftung_grenzen`). Ob der Übergang innerhalb des Tages einen früheren Schluss rechtfertigt, sagt der Text nicht; das Modell zieht diesen Schluss nicht. Die Fünfjahresgrenze ist eine Höchstgrenze und wird nicht auf einen Werktag verschoben. Übernimmt der Erwerber nicht, begrenzt § 39 die Veräußererhaftung nicht (Ergebnis `offen`).
* § 39 Satz 2 („längstens jedoch in drei Jahren“) nennt den Beginn der Dreijahresgrenze nicht; das Modell rechnet nur ihre Länge (`hoechstverjaehrungMonate`).
* § 40 Abs 2 Satz 1 („spätestens drei Monate nach Einantwortung“) nennt keine Regel für ein Ende an einem freien Tag; wie beim Widerspruch rückt ein Ende an einem freien Tag auf den nächsten Werktag (`erbeEinstellungRechtzeitig`).
* § 40 Abs 2 Satz 2 („oder“ zwischen Bestellung eines gesetzlichen Vertreters und Eintritt der Geschäftsfähigkeit): Das Modell nimmt das Ereignis, das tatsächlich eintritt (Feld `ereignis` von `Vertretung.ohneVertreter`), nicht beide.

## Befunde

* **Übernahme der Rechtsverhältnisse (§ 38 Abs 1; `uebernahme_beispiele`):** Der Fortführer eines unter Lebenden erworbenen Unternehmens übernimmt unternehmensbezogene, nicht höchstpersönliche Rechtsverhältnisse, sofern nichts anderes vereinbart ist; bei Erwerb im Zwangs- oder Insolvenzverfahren, bei Überwachung durch einen Treuhänder und bei Pacht, Leihe, Fruchtnießung, Gebrauchsrecht gilt § 38 Abs 1 nicht (Abs 5, 5a).
* **Widerspruch (§ 38 Abs 2; `widerspruch_fristgrenzen`, `widerspruch_ohne_hinweis`, `nach_widerspruch_veraeusserer`):** Drei Monate ab der Mitteilung; ohne Mitteilung läuft keine Frist; bei wirksamem Widerspruch besteht das Vertragsverhältnis mit dem Veräußerer fort. Auch der Besteller einer Sicherheit kann widersprechen.
* **Erklärungen an beide (§ 38 Abs 3; `erklaerungen_beispiele`):** Solange nichts nachweislich mitgeteilt wurde oder noch widersprochen werden kann, darf der Dritte gegenüber Veräußerer und Erwerber erklären und erfüllen.
* **Haftung des Erwerbers (§ 38 Abs 4; `erwerberhaftung_beispiele`):** Wer Rechtsverhältnisse nicht übernimmt, haftet dennoch für die Verbindlichkeiten; eine abweichende Vereinbarung wirkt gegen Dritte nur bei Eintragung beim Übergang, verkehrsüblicher Bekanntmachung oder Mitteilung (und nur, wenn sie spätestens beim Übergang vereinbart wurde).
* **Veräußerer (§ 39; `veraeusserer_haftung_grenzen`, `verjaehrung_beispiele`):** Er haftet nur für Verbindlichkeiten, die vor Ablauf von fünf Jahren fällig werden; die Ansprüche verjähren längstens in drei Jahren (36 Monaten).
* **Erbe (§ 40; `erbe_haftung_beispiele`, `erbe_frist_grenzen`):** Der Erbe, der das Unternehmen fortführt, haftet unbeschränkt, außer er stellt die Fortführung binnen drei Monaten nach der Einantwortung ein oder schließt die Haftung nach § 38 Abs 4 aus; ohne Vertreter beginnt die Frist erst drei Monate nach dem Ereignis.

**Annahmen:**
* Daten nach `Grundlagen.Datum`, Kalender des Aufrufers. Die Regel für ein Fristende an einem freien Tag ist `Fristende.Regel.zivilrecht`; die Norm nennt keine.
* Ob ein Rechtsverhältnis höchstpersönlich oder unternehmensbezogen ist, ist eine Eingabe des Aufrufers (Wertung im Einzelfall).
* „Unter Lebenden erworben“ und „fortführt“ sind Tatsachen im Sachverhalt.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 118 Mutanten, 112 gültig, 111 getötet, 1 überlebt, 6 ungültig (Fehler in einer Definition).
* Überlebender: `erbeHaftetUnbeschraenkt`, Argumente von `Wertung.oder` vertauscht: Vertauschen der Argumente eines kommutativen Operators ergibt dieselbe Funktion: gleichwertiger Mutant.
* Definitionen ohne gültigen Mutanten: `sicherheitBleibtAufrecht` und `veraeussererHaftetFortNachParagraph39` (delegieren an `satz2Und3Gelten`). Handmutanten (Ergebnis immer `none` bzw. immer `some true`; `satz2Und3Gelten .ausgenommen = some true`): alle GETÖTET durch `sicherheit_und_fortbestand`.
* Das Vertauschen der Zeilen „nicht unternehmensbezogen“ und „abbedungen“ in `uebernahme` (Eigenmutant der Überprüfung) ist durch das neue Beispiel mit `anderesVereinbart = true` und nicht unternehmensbezogenem Rechtsverhältnis getötet.

## Nicht modelliert

* @nicht-modelliert p38/abs6: Klarstellung ohne eigene Rechtsfolge („eine durch andere Bestimmungen begründete Haftung … bleibt unberührt“); sie ändert die Rechenregeln dieses Moduls nicht, weil sie weitere Haftungsgründe außerhalb des UGB offen lässt.
* Die Rechtsfolgen des Widerspruchs im Einzelnen (Auswirkungen auf Sicherheiten und Mithaftung) und die Beweislast für die Mitteilung („nachweislich“).
* Die Haftung des Veräußerers für Verbindlichkeiten, die erst nach dem Übergang begründet werden (nach § 39 Satz 1 nur „bis zum Unternehmensübergang begründete“ Rechte und Verbindlichkeiten betroffen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 40 UGB (Unternehmensübergang, Erwerber- und Veräußererhaftung, Widerspruch, Erben), OGH RS0127524, RS0132820, RS0127526, RS0131687 | `uebernahme_beispiele`, `sicherheit_und_fortbestand`, `widerspruchsberechtigt_beispiele`, `widerspruch_fristgrenzen`, `widerspruch_ohne_hinweis`, `nach_widerspruch_veraeusserer`

namespace AustrianLawLean.UGB.UnternehmensuebergangHaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-! ## § 38 Abs 1, 5, 5a: Anwendungsbereich und Übernahme -/

/-- Wie das Unternehmen erworben oder fortgeführt wird (§ 38 Abs 1, 5, 5a). -/
inductive Erwerbsart where
  /-- Erwerb unter Lebenden durch Rechtsgeschäft. -/
  | rechtsgeschaeft
  /-- Erwerb im Weg eines Zwangsvollstreckungsverfahrens (Abs 5). -/
  | zwangsvollstreckung
  /-- Erwerb im Weg eines Insolvenzverfahrens (Abs 5). -/
  | insolvenzverfahren
  /-- Erwerb im Weg einer Überwachung des Schuldners durch einen Treuhänder der Gläubiger (Abs 5). -/
  | treuhaenderUeberwachung
  /-- Fortführung im Weg der Pacht (Abs 5a Satz 1). -/
  | pacht
  /-- Fortführung im Weg der Leihe (Abs 5a Satz 1). -/
  | leihe
  /-- Fortführung im Weg der Fruchtnießung (Abs 5a Satz 1). -/
  | fruchtniessung
  /-- Fortführung im Weg des Rechtes des Gebrauchs (Abs 5a Satz 1). -/
  | gebrauchsrecht
  /-- Fortführung im Weg der Beendigung dieser Verträge (Abs 5a Satz 1). -/
  | beendigungDieserVertraege
  deriving DecidableEq, Repr

/-- § 38 Abs 5a Satz 1: Die Fortführung im Weg der Pacht, Leihe, Fruchtnießung, des Gebrauchsrechts und der Beendigung dieser Verträge gilt nicht als Erwerb im Sinn des Abs 1. -/
def istNutzungsuebergang : Erwerbsart → Bool
  | .pacht => true
  | .leihe => true
  | .fruchtniessung => true
  | .gebrauchsrecht => true
  | .beendigungDieserVertraege => true
  | _ => false

/-- § 38 Abs 5: Bei Erwerb im Zwangsvollstreckungsverfahren, im Insolvenzverfahren oder bei Überwachung des Schuldners durch einen Treuhänder der Gläubiger finden „diese Bestimmungen“ (§ 38) keine
    Anwendung. -/
def istVerfahrenserwerb : Erwerbsart → Bool
  | .zwangsvollstreckung => true
  | .insolvenzverfahren => true
  | .treuhaenderUeberwachung => true
  | _ => false

/-- Ein Rechtsverhältnis des Veräußerers. -/
structure Rechtsverhaeltnis where
  /-- Es ist unternehmensbezogen. -/
  unternehmensbezogen : Bool
  /-- Es ist höchstpersönlich (Wertung im Einzelfall, `RS0131687`). -/
  hoechstpersoenlich : Wertung := .offen

/-- Ergebnis zur Übernahme eines Rechtsverhältnisses. -/
inductive Uebernahme where
  /-- Der Fortführer übernimmt das Rechtsverhältnis kraft Gesetzes (Abs 1 Satz 1). -/
  | uebernommen
  /-- Es ist etwas anderes vereinbart (Abs 1 Satz 1: „sofern nichts anderes vereinbart ist“). -/
  | abbedungen
  /-- Abs 1 Satz 1 erfasst es nicht (nicht unternehmensbezogen oder höchstpersönlich). -/
  | ausgenommen
  /-- § 38 Abs 1 ist nicht anwendbar (kein Erwerb unter Lebenden, keine Fortführung, Abs 5 oder 5a). -/
  | nichtAnwendbar
  /-- Die Höchstpersönlichkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Satz 1 mit Abs 5 und 5a: Wer ein unter Lebenden erworbenes Unternehmen fortführt, übernimmt die unternehmensbezogenen, nicht höchstpersönlichen Rechtsverhältnisse des Veräußerers zum Zeitpunkt
    des Übergangs, sofern nichts anderes vereinbart ist. Feststehende Ausschlüsse (nicht anwendbar, nicht unternehmensbezogen, abbedungen) gehen der offenen Höchstpersönlichkeit vor.
    @key p38/abs1/satz1
    @key p38/abs5
    @key p38/abs5a/satz1 -/
def uebernahme (art : Erwerbsart) (erworbenUnterLebenden fortgefuehrt anderesVereinbart : Bool) (r : Rechtsverhaeltnis) : Uebernahme :=
  if !erworbenUnterLebenden || !fortgefuehrt || istVerfahrenserwerb art || istNutzungsuebergang art then .nichtAnwendbar
  else if !r.unternehmensbezogen then .ausgenommen
  else if anderesVereinbart then .abbedungen
  else match r.hoechstpersoenlich with
    | .nein => .uebernommen
    | .ja => .ausgenommen
    | .offen => .offen

/-- Ob Satz 2 und 3 des § 38 Abs 1 gelten: Sie betreffen nur unternehmensbezogene Verbindlichkeiten, wenn Abs 1 anwendbar ist. Das steht bei `uebernommen` und `abbedungen` fest; bei `ausgenommen` (nicht
    unternehmensbezogen oder höchstpersönlich), `offen` und `nichtAnwendbar` sagt die Vorschrift hier nichts (`none`; bei `ausgenommen` kann die Verbindlichkeit unternehmensbezogen sein, das Modell entscheidet es nicht). -/
def satz2Und3Gelten : Uebernahme → Option Bool
  | .uebernommen => some true
  | .abbedungen => some true
  | .ausgenommen => none
  | .offen => none
  | .nichtAnwendbar => none

/-- § 38 Abs 1 Satz 2: Für unternehmensbezogene Verbindlichkeiten des Veräußerers bestellte Sicherheiten bleiben aufrecht (`some true`), wenn Abs 1 anwendbar ist und die Verbindlichkeit unternehmensbezogen ist
    (`satz2Und3Gelten`); sonst sagt die Vorschrift nichts (`none`).
    @key p38/abs1/satz2 -/
def sicherheitBleibtAufrecht (u : Uebernahme) : Option Bool := satz2Und3Gelten u

/-- § 38 Abs 1 Satz 3: Der Veräußerer haftet nach Maßgabe des § 39 fort (`some true`), wenn Abs 1 anwendbar ist und die Verbindlichkeit unternehmensbezogen ist (`satz2Und3Gelten`); sonst sagt die Vorschrift
    nichts (`none`).
    @key p38/abs1/satz3 -/
def veraeussererHaftetFortNachParagraph39 (u : Uebernahme) : Option Bool := satz2Und3Gelten u

/-! ## § 38 Abs 2, 3, 5a: Widerspruch und Erklärungen -/

/-- Wer dem Widerspruchsrecht unterliegt (§ 38 Abs 2 Satz 1 und 2). -/
inductive Dritter where
  /-- Der Vertragspartner des Veräußerers (Satz 1). -/
  | vertragspartner
  /-- Der Besteller einer für unternehmensbezogene Verbindlichkeiten gewährten Sicherheit (Satz 2). -/
  | sicherheitenbesteller
  /-- Jeder andere. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Satz 1 und 2: Der Dritte (auch der Besteller einer Sicherheit) kann der Übernahme seines Vertragsverhältnisses widersprechen (`some true`); für andere sagt die Vorschrift nichts (`none`).
    @key p38/abs2/satz2 -/
def widerspruchsberechtigt : Dritter → Option Bool
  | .vertragspartner => some true
  | .sicherheitenbesteller => some true
  | .sonstiger => none

/-- § 38 Abs 2 Satz 1: Der Widerspruch ist binnen dreier Monate nach der Mitteilung möglich (`ja` bis zum Ende, das auf den nächsten Werktag rückt, `nein` danach; `offen` nur bei einem Ende am Karfreitag). Ohne Mitteilung
    läuft keine Frist (`ja`). Fehlt in der Mitteilung der Hinweis auf das Widerspruchsrecht, sagt der Text nicht, ob die Frist läuft: Nach dem Ende gilt `offen` statt `nein`.
    @key p38/abs2/satz1 -/
def widerspruchMoeglich (k : Fristkalender) (mitteilung : Option Datum) (hinweisImmitteilung : Bool) (widerspruch : Datum) : Wertung :=
  match mitteilung with
  | none => .ja
  | some m =>
    match (Regel.zivilrecht.ende k (Datum.plusMonate m 3).toTag).rechtzeitig widerspruch.toTag with
    | .nein => if hinweisImmitteilung then .nein else .offen
    | w => w

/-- Mit wem das Vertragsverhältnis besteht. -/
inductive Vertragspartner where
  | veraeusserer
  | erwerber
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Satz 3: Im Falle eines wirksamen Widerspruchs besteht das Vertragsverhältnis mit dem Veräußerer fort; sonst mit dem Erwerber (bei Übernahme nach Abs 1).
    @key p38/abs2/satz3 -/
def vertragspartnerNachWiderspruch (widerspruchWirksam : Bool) : Vertragspartner :=
  if widerspruchWirksam then .veraeusserer else .erwerber

/-- § 38 Abs 3 Satz 1 und 2: Wurde dem Dritten (oder dem Besteller einer Sicherheit) nicht nachweislich mitgeteilt, ob das Vertragsverhältnis vom Erwerber übernommen wurde, oder kann der Übernahme noch widersprochen werden, kann er auf
    das Vertragsverhältnis bezogene Erklärungen gegenüber dem Veräußerer und dem Erwerber abgeben und seine Verbindlichkeiten erfüllen (`some true`); sonst sagt die Vorschrift nichts (`none`).
    @key p38/abs3/satz1
    @key p38/abs3/satz2 -/
def erklaerungenAnBeide (nachweislichMitgeteilt widerspruchNochMoeglich : Bool) : Option Bool :=
  if !nachweislichMitgeteilt || widerspruchNochMoeglich then some true else none

/-- § 38 Abs 5a Satz 2: Auch bei Pacht, Leihe, Fruchtnießung, Gebrauchsrecht oder deren Beendigung kann ein Dritter oder Sicherheitenbesteller gegenüber dem neuen Unternehmer Erklärungen abgeben und seine Verbindlichkeiten erfüllen,
    solange ihm die Fortführung nicht bekannt ist (`some true`); sonst sagt die Vorschrift nichts (`none`).
    @key p38/abs5a/satz2 -/
def erklaerungenAnNeuenUnternehmer (art : Erwerbsart) (fortfuehrungBekannt : Bool) : Option Bool :=
  if istNutzungsuebergang art && !fortfuehrungBekannt then some true else none

/-! ## § 38 Abs 4: Haftung des Erwerbers -/

/-- Wie eine Haftungsvereinbarung gegenüber Dritten kundgemacht wurde (§ 38 Abs 4 Satz 3). -/
structure Publizitaet where
  /-- Die Vereinbarung wurde beim Unternehmensübergang in das Firmenbuch eingetragen (Wertung nach `beimUebergangEingetragen`). -/
  eingetragenBeimUebergang : Wertung := .offen
  /-- Sie wurde beim Unternehmensübergang auf verkehrsübliche Weise bekannt gemacht (der Zeitbezug des Satzes gilt nach dem Wortlaut für alle drei Alternativen; der Aufrufer wendet ihn an). -/
  verkehrsueblichBekanntGemacht : Bool
  /-- Sie wurde beim Unternehmensübergang dem Dritten vom Veräußerer oder vom Erwerber mitgeteilt (Zeitbezug wie oben). -/
  demDrittenMitgeteilt : Bool

/-- § 38 Abs 4 Satz 3 mit `RS0127524` und `RS0132820`: Ob eine Eintragung „beim Unternehmensübergang“ erfolgt ist. Am Tag des Übergangs `ja`; innerhalb des Monats nach dem Übergang nach der Wertung des engen zeitlichen
    Zusammenhangs (bei Verspätung durch einen Verbesserungsauftrag höchstens `offen`); ab dem Tag, der dem Übergang nach einem Monat entspricht, `offen`: Der Rechtssatz berichtet nur, der enge Zusammenhang werde „in der Literatur“ bei Ablauf eines Monats verneint (Lehrmeinung,
    kein Holding). Vor dem Übergang sagen die Rechtssätze nichts (`offen`). Der Monat ist eine Höchstgrenze (keine Verschiebung). -/
def beimUebergangEingetragen (uebergang eintragung : Datum) (engerZusammenhang : Wertung) (verspaetungDurchVerbesserungsauftrag : Bool) : Wertung :=
  if Datum.lt eintragung uebergang then .offen
  else if eintragung = uebergang then .ja
  else if Datum.lt eintragung (Datum.plusMonate uebergang 1) then
    (if verspaetungDurchVerbesserungsauftrag then Wertung.und engerZusammenhang .offen else engerZusammenhang)
  else .offen

/-- § 38 Abs 4 Satz 3: Die abweichende Vereinbarung wirkt einem Dritten gegenüber nur, wenn sie beim Übergang eingetragen, verkehrsüblich bekannt gemacht oder dem Dritten mitgeteilt wurde (Kleene-Oder: ein feststehendes `ja`
    genügt, sonst `offen`, wenn die Eintragung offen ist). Dazu muss sie spätestens beim Übergang vereinbart worden sein (`RS0127526`).
    @key p38/abs4/satz3 -/
def vereinbarungWirktGegenDritten (vereinbartSpaetestensBeiUebergang : Bool) (p : Publizitaet) : Wertung :=
  if !vereinbartSpaetestensBeiUebergang then .nein
  else Wertung.oder p.eingetragenBeimUebergang (Wertung.ofBool (p.verkehrsueblichBekanntGemacht || p.demDrittenMitgeteilt))

/-- Ergebnis zur Haftung des Erwerbers für Verbindlichkeiten. -/
inductive Erwerberhaftung where
  /-- § 38 Abs 1 ist nicht anwendbar. -/
  | nichtAnwendbar
  /-- Der Erwerber ist Vertragspartner (Rechtsverhältnis übernommen). -/
  | alsVertragspartner
  /-- Der Erwerber haftet dennoch für die Verbindlichkeiten (Abs 4 Satz 1 und 2). -/
  | haftetDennoch
  /-- Die abweichende Vereinbarung wirkt gegen den Dritten: keine Haftung nach Abs 4 Satz 1 und 2. -/
  | haftetNichtGegenDritten
  /-- Ob die Vereinbarung gegen den Dritten wirkt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 4 Satz 1 und 2: Werden Rechtsverhältnisse (oder nur einzelne Verbindlichkeiten) vom Erwerber nicht übernommen, haftet er dennoch für die damit verbundenen Verbindlichkeiten, es sei denn, die abweichende
    Vereinbarung wirkt dem Dritten gegenüber (Satz 3). `uebernahmeAbbedungenOderUnterblieben`: Das Rechtsverhältnis oder eine einzelne Verbindlichkeit wurde nicht übernommen.
    @key p38/abs4/satz1
    @key p38/abs4/satz2 -/
def erwerberhaftung (anwendbar uebernahmeUnterblieben : Bool) (wirkt : Wertung) : Erwerberhaftung :=
  if !anwendbar then .nichtAnwendbar
  else if !uebernahmeUnterblieben then .alsVertragspartner
  else match wirkt with
    | .ja => .haftetNichtGegenDritten
    | .nein => .haftetDennoch
    | .offen => .offen

/-! ## § 39: Haftung des Veräußerers -/

/-- § 39 Satz 1: Übernimmt der Erwerber die unternehmensbezogenen Rechtsverhältnisse mit den bis zum Übergang begründeten Rechten und Verbindlichkeiten, haftet der Veräußerer nur, soweit die Verbindlichkeiten vor Ablauf
    von fünf Jahren nach dem Unternehmensübergang fällig werden. Die Frist wird nach § 902 Abs 2 ABGB wie die übrigen Fristen dieses Pakets gerechnet: Sie endet mit Ablauf des Tages, der dem Übergangstag nach fünf Jahren
    entspricht (`Datum.plusJahre`); fällig an diesem Tag ist noch „vor Ablauf“ (`ja`), danach `nein`. Höchstgrenze: keine Verschiebung auf einen Werktag. Übernimmt der Erwerber nicht (`erwerberUebernimmt = false`), regelt
    § 39 die Haftung des Veräußerers nicht (Erwerberhaftung nach § 38 Abs 4): `offen`.
    @key p39/t1/satz1 -/
def veraeussererHaftetFuerFaelligkeit (erwerberUebernimmt : Bool) (uebergang faelligkeit : Datum) : Wertung :=
  if !erwerberUebernimmt then .offen
  else if Datum.le faelligkeit (Datum.plusJahre uebergang 5) then .ja
  else .nein

/-- § 39 Satz 2: Ansprüche verjähren innerhalb der für die jeweilige Verbindlichkeit geltenden Verjährungsfrist, längstens in drei Jahren (36 Monaten). Der Beginn der Dreijahresgrenze ist nicht modelliert.
    @key p39/t1/satz2 -/
def hoechstverjaehrungMonate (geltendeFristMonate : Nat) : Nat := min geltendeFristMonate 36

/-! ## § 40: Erbe -/

/-- Wie der Erbe vertreten wird (§ 40 Abs 2 Satz 2). -/
inductive Vertretung where
  /-- Geschäftsfähig oder mit gesetzlichem Vertreter (Satz 2 gilt nicht). -/
  | normal
  /-- Nicht geschäftsfähig und ohne gesetzlichen Vertreter; `ereignis` ist der Tag, an dem ein Vertreter bestellt wird oder die Geschäftsfähigkeit eintritt (`none`: noch nicht eingetreten). -/
  | ohneVertreter (ereignis : Option Datum)

/-- § 40 Abs 2: Stellt der Erbe die Fortführung spätestens drei Monate nach der Einantwortung ein, entfällt die unbeschränkte Haftung. Ist der Erbe nicht geschäftsfähig und ohne gesetzlichen Vertreter, endet die Frist
    nicht vor Ablauf von drei Monaten seit dem Ereignis (Bestellung eines Vertreters, Eintritt der Geschäftsfähigkeit); solange keines eintritt, läuft keine Frist (`ja`). `ja` bis zum Ende, das auf den nächsten Werktag rückt, `nein` danach
    (`offen` nur bei einem Ende am Karfreitag).
    @key p40/abs2/satz1
    @key p40/abs2/satz2 -/
def erbeEinstellungRechtzeitig (k : Fristkalender) (einantwortung : Datum) (v : Vertretung) (einstellung : Datum) : Wertung :=
  match v with
  | .ohneVertreter none => .ja
  | .normal => (Regel.zivilrecht.ende k (Datum.plusMonate einantwortung 3).toTag).rechtzeitig einstellung.toTag
  | .ohneVertreter (some e) =>
    (Regel.zivilrecht.ende k (max (Datum.plusMonate einantwortung 3).toTag (Datum.plusMonate e 3).toTag)).rechtzeitig einstellung.toTag

/-- § 40 Abs 1 und Abs 2: Führt der Erbe das zum Nachlass gehörende Unternehmen fort, haftet er für die unternehmensbezogenen Verbindlichkeiten unbeschränkt, unbeschadet seiner Haftung als Erbe; die Haftung tritt nicht ein, wenn die
    Fortführung rechtzeitig eingestellt (`eingestelltRechtzeitig`; ohne Einstellung `nein`) oder die Haftung in sinngemäßer Anwendung des § 38 Abs 4 ausgeschlossen wird (`ausschlussWirkt`; Kleene-Oder).
    @key p40/abs1 -/
def erbeHaftetUnbeschraenkt (fuehrtFort : Bool) (eingestelltRechtzeitig ausschlussWirkt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool fuehrtFort) (Wertung.nicht (Wertung.oder eingestelltRechtzeitig ausschlussWirkt))

/-! ## Sätze -/

/-- Übernahme: unternehmensbezogene, nicht höchstpersönliche Rechtsverhältnisse; Abweichendes Vereinbartes; höchstpersönliche und nicht unternehmensbezogene ausgenommen; offene Höchstpersönlichkeit bleibt offen;
    bei Verfahrenserwerb und Nutzungsübergang oder fehlender Fortführung ist Abs 1 nicht anwendbar; feststehende Ausschlüsse schlagen die offene Höchstpersönlichkeit. -/
theorem uebernahme_beispiele :
    uebernahme .rechtsgeschaeft true true false ⟨true, .nein⟩ = .uebernommen ∧
    uebernahme .rechtsgeschaeft true true true ⟨true, .nein⟩ = .abbedungen ∧
    uebernahme .rechtsgeschaeft true true false ⟨true, .ja⟩ = .ausgenommen ∧
    uebernahme .rechtsgeschaeft true true false ⟨false, .nein⟩ = .ausgenommen ∧
    uebernahme .rechtsgeschaeft true true true ⟨false, .nein⟩ = .ausgenommen ∧
    uebernahme .rechtsgeschaeft true true false ⟨true, .offen⟩ = .offen ∧
    uebernahme .rechtsgeschaeft true true false ⟨false, .offen⟩ = .ausgenommen ∧
    uebernahme .rechtsgeschaeft true true true ⟨true, .offen⟩ = .abbedungen ∧
    uebernahme .zwangsvollstreckung true true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .insolvenzverfahren true true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .treuhaenderUeberwachung true true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .pacht true true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .beendigungDieserVertraege true true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .rechtsgeschaeft false true false ⟨true, .nein⟩ = .nichtAnwendbar ∧
    uebernahme .rechtsgeschaeft true false false ⟨true, .nein⟩ = .nichtAnwendbar := by decide

/-- Sicherheiten und Forthaftung folgen der Anwendbarkeit des Abs 1. -/
theorem sicherheit_und_fortbestand :
    sicherheitBleibtAufrecht .uebernommen = some true ∧ sicherheitBleibtAufrecht .nichtAnwendbar = none ∧
    veraeussererHaftetFortNachParagraph39 .abbedungen = some true ∧ veraeussererHaftetFortNachParagraph39 .nichtAnwendbar = none ∧
    sicherheitBleibtAufrecht .ausgenommen = none ∧ sicherheitBleibtAufrecht .offen = none ∧ sicherheitBleibtAufrecht .abbedungen = some true ∧
    veraeussererHaftetFortNachParagraph39 .ausgenommen = none ∧ veraeussererHaftetFortNachParagraph39 .offen = none ∧ veraeussererHaftetFortNachParagraph39 .uebernommen = some true := by decide

/-- Widerspruchsberechtigt sind der Vertragspartner und der Sicherheitenbesteller. -/
theorem widerspruchsberechtigt_beispiele :
    widerspruchsberechtigt .vertragspartner = some true ∧ widerspruchsberechtigt .sicherheitenbesteller = some true ∧
    widerspruchsberechtigt .sonstiger = none := by decide

/-- Fristgrenzen des Widerspruchs, beidseitig: Mitteilung am 5. 10. 2026, rechnerisches Ende Dienstag, 5. 1. 2027 (kein freier Tag); bis dahin `ja`, am 6. 1. 2027 `nein`. Mitteilung 5. 9. 2026
    (Samstag): Ende Samstag, 5. 12. 2026, rückt auf Montag, 7. 12. 2026: bis 7. 12. `ja`, am 8. 12. `nein`. Ohne Mitteilung läuft keine Frist. -/
theorem widerspruch_fristgrenzen :
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 10, 5⟩) true ⟨2027, 1, 5⟩ = .ja ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 10, 5⟩) true ⟨2027, 1, 6⟩ = .nein ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 9, 5⟩) true ⟨2026, 12, 5⟩ = .ja ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 9, 5⟩) true ⟨2026, 12, 6⟩ = .ja ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 9, 5⟩) true ⟨2026, 12, 7⟩ = .ja ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 9, 5⟩) true ⟨2026, 12, 8⟩ = .nein ∧
    widerspruchMoeglich (Fristende.argKalender) none true ⟨2030, 1, 1⟩ = .ja := by decide +kernel

/-- Ohne Hinweis auf das Widerspruchsrecht in der Mitteilung ist das Ergebnis nach dem Ende `offen` statt `nein`; vor dem Ende ändert der Hinweis nichts. -/
theorem widerspruch_ohne_hinweis :
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 10, 5⟩) false ⟨2027, 1, 6⟩ = .offen ∧
    widerspruchMoeglich (Fristende.argKalender) (some ⟨2026, 10, 5⟩) false ⟨2027, 1, 5⟩ = .ja := by decide +kernel

/-- Nach einem wirksamen Widerspruch besteht das Vertragsverhältnis mit dem Veräußerer, sonst mit dem Erwerber. -/
theorem nach_widerspruch_veraeusserer :
    vertragspartnerNachWiderspruch true = .veraeusserer ∧ vertragspartnerNachWiderspruch false = .erwerber := by decide

/-- Erklärungen an beide: wenn nichts nachweislich mitgeteilt wurde oder noch widersprochen werden kann; sonst sagt Abs 3 nichts. Bei Nutzungsübergang nur solange die Fortführung unbekannt ist. -/
theorem erklaerungen_beispiele :
    erklaerungenAnBeide false false = some true ∧ erklaerungenAnBeide true true = some true ∧
    erklaerungenAnBeide true false = none ∧
    erklaerungenAnNeuenUnternehmer .pacht false = some true ∧ erklaerungenAnNeuenUnternehmer .pacht true = none ∧
    erklaerungenAnNeuenUnternehmer .rechtsgeschaeft false = none := by decide

/-- Eintragung „beim Unternehmensübergang“, beidseitig (Übergang 10. 1. 2027): am Tag des Übergangs `ja`; am Vortag `offen`; innerhalb des Monats nach der Wertung (bei Verbesserungsauftrag höchstens `offen`); am 10. 2. 2027
    `offen`; ab dem 11. 2. 2027 `nein`. -/
theorem eintragung_beim_uebergang_beispiele :
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ .nein false = .ja ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ .ja false = .offen ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ .ja false = .ja ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ .nein false = .nein ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ .ja true = .offen ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ .nein true = .nein ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ .ja false = .ja ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ .ja false = .offen ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ .ja false = .offen ∧
    beimUebergangEingetragen ⟨2027, 1, 10⟩ ⟨2027, 6, 11⟩ .nein false = .offen := by decide +kernel

/-- Wirkung der Vereinbarung gegen Dritte: Eine der drei Kundmachungen genügt; ohne Vereinbarung spätestens beim Übergang wirkt sie nach § 38 Abs 4 letzter Satz (RS0127526) nicht; offene Eintragung bleibt offen, solange keine andere Kundmachung feststeht. -/
theorem vereinbarung_wirkt_beispiele :
    vereinbarungWirktGegenDritten true ⟨.ja, false, false⟩ = .ja ∧ vereinbarungWirktGegenDritten true ⟨.nein, true, false⟩ = .ja ∧
    vereinbarungWirktGegenDritten true ⟨.nein, false, true⟩ = .ja ∧ vereinbarungWirktGegenDritten true ⟨.nein, false, false⟩ = .nein ∧
    vereinbarungWirktGegenDritten true ⟨.offen, false, false⟩ = .offen ∧ vereinbarungWirktGegenDritten true ⟨.offen, true, false⟩ = .ja ∧
    vereinbarungWirktGegenDritten false ⟨.ja, true, true⟩ = .nein := by decide

/-- Erwerberhaftung: bei Übernahme Vertragspartner; ohne Übernahme haftet er dennoch, außer die Vereinbarung wirkt gegen den Dritten; offen bleibt offen; bei Nichtanwendbarkeit nichts. -/
theorem erwerberhaftung_beispiele :
    erwerberhaftung true false .nein = .alsVertragspartner ∧ erwerberhaftung true true .nein = .haftetDennoch ∧
    erwerberhaftung true true .ja = .haftetNichtGegenDritten ∧ erwerberhaftung true true .offen = .offen ∧
    erwerberhaftung false true .nein = .nichtAnwendbar := by decide

/-- Haftung des Veräußerers, beidseitig (Übergang 10. 1. 2027): Fälligkeit am 9. 1. 2032 `ja`; am 10. 1. 2032 `offen`; am 11. 1. 2032 `nein`. Mit Schaltjahr: Übergang 29. 2. 2028: Ende 28. 2. 2033. -/
theorem veraeusserer_haftung_grenzen :
    veraeussererHaftetFuerFaelligkeit true ⟨2027, 1, 10⟩ ⟨2032, 1, 9⟩ = .ja ∧
    veraeussererHaftetFuerFaelligkeit true ⟨2027, 1, 10⟩ ⟨2032, 1, 10⟩ = .ja ∧
    veraeussererHaftetFuerFaelligkeit true ⟨2027, 1, 10⟩ ⟨2032, 1, 11⟩ = .nein ∧
    veraeussererHaftetFuerFaelligkeit true ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .ja ∧
    veraeussererHaftetFuerFaelligkeit true ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = .nein ∧
    veraeussererHaftetFuerFaelligkeit false ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ = .offen ∧
    veraeussererHaftetFuerFaelligkeit false ⟨2027, 1, 10⟩ ⟨2033, 6, 1⟩ = .offen := by decide +kernel

/-- Verjährung: kürzere geltende Fristen bleiben (6 Monate), längere werden auf 36 Monate begrenzt (30 Jahre = 360 Monate), genau 36 bleibt 36. -/
theorem verjaehrung_beispiele :
    hoechstverjaehrungMonate 6 = 6 ∧ hoechstverjaehrungMonate 360 = 36 ∧ hoechstverjaehrungMonate 36 = 36 ∧ hoechstverjaehrungMonate 37 = 36 := by decide

/-- Pacht, Leihe, Fruchtnießung, Gebrauchsrecht und die Beendigung dieser Verträge sind Nutzungsübergänge (§ 38 Abs 5a); Kauf, Schenkung und Verfahrenserwerb nicht. -/
theorem nutzungsuebergang_beispiele :
    istNutzungsuebergang .pacht = true ∧ istNutzungsuebergang .leihe = true ∧ istNutzungsuebergang .fruchtniessung = true ∧
    istNutzungsuebergang .gebrauchsrecht = true ∧ istNutzungsuebergang .beendigungDieserVertraege = true ∧
    istNutzungsuebergang .rechtsgeschaeft = false ∧ istNutzungsuebergang .zwangsvollstreckung = false := by decide

/-- Erbe: unbeschränkte Haftung bei Fortführung ohne Entlastung; Einstellung oder Ausschluss entlasten; ein feststehendes `ja` zu einer Entlastung schlägt Offenes; ohne Fortführung keine. -/
theorem erbe_haftung_beispiele :
    erbeHaftetUnbeschraenkt true .nein .nein = .ja ∧ erbeHaftetUnbeschraenkt true .ja .nein = .nein ∧
    erbeHaftetUnbeschraenkt true .nein .ja = .nein ∧ erbeHaftetUnbeschraenkt true .ja .offen = .nein ∧
    erbeHaftetUnbeschraenkt true .offen .nein = .offen ∧ erbeHaftetUnbeschraenkt false .offen .offen = .nein := by decide

/-- Erbe, Frist beidseitig (Einantwortung 5. 9. 2026, Samstag; rechnerisches Ende Samstag, 5. 12. 2026, rückt auf Montag, 7. 12. 2026): bis 7. 12. `ja`; 8. 12. `nein`.
    Ohne Vertreter und ohne Ereignis läuft keine Frist; mit Ereignis am 20. 12. 2026 endet sie nicht vor dem 20. 3. 2027 (Samstag, rückt auf Montag, 22. 3. 2027). -/
theorem erbe_frist_grenzen :
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ .normal ⟨2026, 12, 5⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ .normal ⟨2026, 12, 6⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ .normal ⟨2026, 12, 8⟩ = .nein ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter none) ⟨2035, 1, 1⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 12, 20⟩)) ⟨2027, 3, 20⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 12, 20⟩)) ⟨2027, 3, 21⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 12, 20⟩)) ⟨2027, 3, 23⟩ = .nein ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 5, 1⟩)) ⟨2026, 12, 5⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 5, 1⟩)) ⟨2026, 12, 6⟩ = .ja ∧
    erbeEinstellungRechtzeitig (Fristende.argKalender) ⟨2026, 9, 5⟩ (.ohneVertreter (some ⟨2026, 5, 1⟩)) ⟨2026, 12, 8⟩ = .nein := by decide +kernel

end AustrianLawLean.UGB.UnternehmensuebergangHaftung
