import AustrianLawLean.StPO.AusschliessungBefangenheit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsschutzbeauftragter (§ 47a StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 47a (`NOR40270826`).

Das Modul rechnet, **wann ein Rechtsschutzbeauftragter bestellt werden kann** (gemeinsamer Vorschlag mit mindestens doppelt so vielen Namen, Zustimmung; Abs 1), **wer bestellbar ist** (Abs 2: Kenntnisse, fünf Berufsjahre, Ausschlussgründe), **wann die Bestellung erlischt** (Abs 3 Satz 1) und **wann er sich zu enthalten hat** (Abs 3 Satz 2: die Gründe des § 43 Abs 1, über `StPO.AusschliessungBefangenheit`). Dazu kommen die Unabhängigkeit (Abs 4, 4a), der Zustellweg (Abs 5), die Entschädigung nach Stunden (Abs 6) und der Berichtstermin (Abs 7).

Zitate:
* **§ 47a StPO:**
  * § 47a Abs 1 Satz 1: „Der Bundesminister für Justiz hat zur Wahrnehmung besonderen Rechtsschutzes nach diesem Bundesgesetz nach Einholung eines gemeinsamen Vorschlages des Präsidenten des Verfassungsgerichtshofes, des Vorsitzenden der Volksanwaltschaft und des Präsidenten des Österreichischen Rechtsanwaltskammertages einen Rechtsschutzbeauftragten sowie die erforderliche Anzahl von Stellvertretern mit deren Zustimmung für die Dauer von drei Jahren zu bestellen; Wiederbestellungen sind zulässig.“
  * § 47a Abs 1 Satz 2: „Der Vorschlag hat zumindest doppelt so viele Namen zu enthalten wie Personen zu bestellen sind.“
  * § 47a Abs 2 Satz 1: „Der Rechtsschutzbeauftragte und seine Stellvertreter müssen besondere Kenntnisse und Erfahrungen auf dem Gebiet der Grund- und Freiheitsrechte aufweisen und mindestens fünf Jahre in einem Beruf tätig gewesen sein, in dem der Abschluss des Studiums der Rechtswissenschaften Berufsvoraussetzung ist und dessen Ausübung Erfahrungen im Straf- und Strafverfahrensrecht mit sich brachte.“
  * § 47a Abs 2 Satz 2: „Richter und Staatsanwälte des Dienststandes, Rechtsanwälte, die in die Liste der Rechtsanwälte eingetragen sind, und andere Personen, die vom Amt eines Geschworenen oder Schöffen ausgeschlossen oder zu diesem nicht zu berufen sind (§§ 2 und 3 des Geschworenen- und Schöffengesetzes 1990), dürfen nicht bestellt werden.“
  * § 47a Abs 3 Satz 1: „Die Bestellung des Rechtsschutzbeauftragten und seiner Stellvertreter erlischt bei Verzicht, im Fall des Todes, mit Ende der Bestellungsdauer oder wegen nachträglicher Unvereinbarkeit gemäß Abs. 2; im Fall des Endes der Bestellungsdauer jedoch nicht vor der neuerlichen Bestellung eines Rechtsschutzbeauftragten.“
  * § 47a Abs 3 Satz 2: „In den Fällen des § 43 Abs. 1 hat sich der Rechtsschutzbeauftragte von dem Zeitpunkt, zu dem ihm der Grund bekannt geworden ist, des Einschreitens in der Sache zu enthalten.“
  * § 47a Abs 4 Satz 1: „Der Rechtsschutzbeauftragte ist in Ausübung seines Amtes unabhängig und an keine Weisungen gebunden.“
  * § 47a Abs 4 Satz 2: „Er ist verpflichtet, die ihm ausschließlich aus seiner amtlichen Tätigkeit bekanntgewordenen Tatsachen geheim zu halten, soweit und solange dies aus den in § 6 Abs. 1 Informationsfreiheitsgesetz – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“
  * § 47a Abs 4 Satz 3: „Seine Stellvertreter haben gleiche Rechte und Pflichten.“
  * § 47a Abs 4a Satz 1: „Die Bundesministerin für Justiz hat dem Rechtsschutzbeauftragten und seinen Stellvertretern vorbehaltlich des Abs. 5 die notwendigen und adäquaten Personal- und Sachressourcen zur Erfüllung seiner Aufgaben (§ 23 Abs. 1a, § 115l, § 147, § 195 Abs. 2a, § 209a Abs. 6) zur Verfügung zu stellen.“
  * § 47a Abs 4a Satz 2: „Zur Gewährung seiner Unabhängigkeit dürfen jene Personen, die Aufgaben nach § 115l oder § 147 besorgen, nicht gleichzeitig auch bei einem Gericht oder bei einer Staatsanwaltschaft tätig sein.“
  * § 47a Abs 5: „Zustellungen an den Rechtsschutzbeauftragten sind im Wege der Geschäftsstelle des Obersten Gerichtshofes vorzunehmen; diese hat auch die Kanzleigeschäfte des Rechtsschutzbeauftragten wahrzunehmen.“
  * § 47a Abs 6 Satz 1: „Dem Rechtsschutzbeauftragten gebührt als Entschädigung für die Erfüllung seiner Aufgaben nach diesem Bundesgesetz für jede, wenn auch nur begonnene Stunde ein Zehntel der Entschädigung eines Ersatzmitgliedes des Verfassungsgerichtshofes für einen Sitzungstag (§ 4 Abs. 3 des Verfassungsgerichtshofgesetzes).“
  * § 47a Abs 6 Satz 2: „Für die Vergütung seiner Reisekosten gelten die Bestimmungen der Reisegebührenvorschrift für Bundesbedienstete sinngemäß mit der Maßgabe, dass sein Wohnsitz als Dienstort gilt und dass ihm die Reisezulage in der Gebührenstufe 3 gebührt.“
  * § 47a Abs 6 Satz 3: „Für die Bemessung der dem Rechtsschutzbeauftragten zustehenden Gebühren ist der Bundesminister für Justiz zuständig.“
  * § 47a Abs 7: „Bis zum 31. März eines jeden Jahres hat der Rechtschutzbeauftragte dem Bundesminister für Justiz einen Bericht über seine Tätigkeit und seine Wahrnehmungen im Rahmen seiner Aufgabenerfüllung (§ 23 Abs. 1a, § 115l, § 147, § 195 Abs. 2a, § 209a Abs. 6) im vorangegangenen Jahr zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text (§ 47a: 1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0096028 (15Os10/91 zu einem früheren § 47a, der eine Fürsorgepflicht gegenüber dem Verletzten regelte; der heutige § 47a regelt den Rechtsschutzbeauftragten).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Besondere Kenntnisse und Erfahrungen‘ (Abs 2 Satz 1):** Ob sie vorliegen, ist eine Wertung (`Wertung`, Eingabe); gerechnet wird nur die Rechtsfolge.
* **‚Beruf mit Erfahrungen im Straf- und Strafverfahrensrecht‘ (Abs 2 Satz 1):** Ob der Beruf diese Erfahrungen mit sich brachte, ist Eingabe (`berufMitStrafrechtserfahrung`); die Jahre werden gezählt.
* **‚Soweit und solange‘ (Abs 4 Satz 2):** Die Geheimhaltungspflicht besteht nur, soweit und solange sie erforderlich und verhältnismäßig ist; beides sind Wertungen.
* **‚Notwendige und adäquate Ressourcen‘ (Abs 4a Satz 1):** Wertung ohne Maßstab im Text; nicht modelliert.
* **Berichtstermin und Fristverschiebung (Abs 7):** Der 31. März ist ein Termin im Gesetz. Ob das Ende, wenn es auf einen Samstag, Sonntag, Feiertag oder Karfreitag fällt, nach § 84 Abs 1 Z 5 auf den nächsten Werktag rückt, sagt der Text des § 47a nicht; das Modell rechnet beide Enden (`berichtFristgerecht`: `ja` bis zum 31. März, `nein` nach dem verschobenen Ende, dazwischen `offen`).

## Befunde

* **Bestellung (`bestellung_beispiele`):** Ohne gemeinsamen Vorschlag der drei Stellen, mit weniger als doppelt so vielen Namen oder ohne Zustimmung ist die Bestellung nicht möglich.
* **Bestellbarkeit (`bestellbarkeit_beispiele`):** Richter und Staatsanwälte des Dienststandes, eingetragene Rechtsanwälte und vom Schöffenamt Ausgeschlossene dürfen nicht bestellt werden; sonst müssen Kenntnisse und fünf Berufsjahre vorliegen.
* **Erlöschen (`erloeschen_beispiele`):** Bei Ablauf der Bestellungsdauer erlischt die Bestellung nicht vor der neuerlichen Bestellung; bei Verzicht, Tod und nachträglicher Unvereinbarkeit sofort.
* **Bericht (`bericht_beispiele`):** Der Bericht für das Berichtsjahr ist bis zum 31. März des Folgejahres zu übermitteln; fällt der 31. März auf einen freien Tag, ist offen, ob das Ende rückt (§ 84 Abs 1 Z 5; Lesart, siehe Spannungen). Unmögliche Tage lassen sich nicht eingeben.
* **Entschädigung (`entschaedigung_beispiele`):** Auch eine begonnene Stunde zählt voll; ein Zehntel des Sitzungstagssatzes je Stunde.

**Annahmen:** Der Sitzungstagssatz eines Ersatzmitglieds des Verfassungsgerichtshofs (§ 4 Abs 3 VfGG) wird nicht abgefragt und ist Eingabe (in Cent).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

* @nicht-modelliert p47a/abs4/satz3: Stellvertreter haben gleiche Rechte und Pflichten; das Modell kennt keine Unterscheidung von Rechtsschutzbeauftragtem und Stellvertreter, die Rechenregeln gelten für beide.
* @nicht-modelliert p47a/abs4a/satz1: Pflicht der Bundesministerin für Justiz zu ‚notwendigen und adäquaten‘ Personal- und Sachressourcen; der Text gibt keinen Maßstab.

Gerechnet sind die Maßgaben des § 47a Abs 6 Satz 2 (Wohnsitz als Dienstort, Gebührenstufe 3: `reisegebuehrMassgabe`) und die Zuständigkeit des Bundesministers für Justiz in Satz 3 (`bemessungZustaendig`). Nicht gerechnet ist der Inhalt der Reisegebührenvorschrift für Bundesbedienstete selbst (Verweis auf eine andere Vorschrift, nicht abgefragt): die Höhe der Reisezulage in der Gebührenstufe 3 und die Berechnung der Reisekosten sind keine Eingabe dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 47a StPO | `bestellung_beispiele`, `bestellbarkeit_beispiele`, `erloeschen_beispiele`, `entschaedigung_beispiele`, `enthaltung_beispiele`

namespace AustrianLawLean.StPO.Rechtsschutzbeauftragter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AusschliessungBefangenheit (Person Anlass ausschlussZ1 ausschlussZ2 ausschlussZ3 richterAusgeschlossen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 47a Abs 1 Satz 1: Der Bundesminister für Justiz bestellt den Rechtsschutzbeauftragten nach Einholung eines gemeinsamen Vorschlages des Präsidenten des Verfassungsgerichtshofes, des Vorsitzenden der
    Volksanwaltschaft und des Präsidenten des Österreichischen Rechtsanwaltskammertages, mit Zustimmung der zu Bestellenden. Der Vorschlag hat zumindest doppelt so viele Namen zu enthalten wie Personen zu bestellen
    sind (Satz 2). Alle Bedingungen sind notwendig.
    * @key p47a/abs1/satz1
    * @key p47a/abs1/satz2 -/
def bestellungMoeglich (gemeinsamerVorschlagAllerDrei : Bool) (namenImVorschlag zuBestellen : Nat) (zustimmung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (gemeinsamerVorschlagAllerDrei && decide (2 * zuBestellen ≤ namenImVorschlag) && zustimmung))

/-- Die Dauer der Bestellung in Jahren (§ 47a Abs 1 Satz 1: drei Jahre; Wiederbestellung zulässig). -/
def bestellungsdauerJahre : Nat := 3

/-- Das Ende der Bestellungsdauer: Beginn und Dauer (in Jahren) ergeben das Ende. -/
def bestellungsende (beginnJahr : Nat) : Nat := beginnJahr + bestellungsdauerJahre

/-- § 47a Abs 2 Satz 1: Der Rechtsschutzbeauftragte und seine Stellvertreter müssen besondere Kenntnisse und Erfahrungen auf dem Gebiet der Grund- und Freiheitsrechte aufweisen und mindestens fünf Jahre in einem
    Beruf tätig gewesen sein, in dem der Abschluss der Rechtswissenschaften Berufsvoraussetzung ist und dessen Ausübung Erfahrungen im Straf- und Strafverfahrensrecht mit sich brachte. Notwendige Bedingungen.
    * @key p47a/abs2/satz1 -/
def erfordernisse (kenntnisse : Wertung) (jahreImBeruf : Nat) (berufMitStrafrechtserfahrung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.und kenntnisse (Wertung.ofBool (decide (5 ≤ jahreImBeruf) && berufMitStrafrechtserfahrung)))

/-- § 47a Abs 2 Satz 2: Richter und Staatsanwälte des Dienststandes, in die Liste eingetragene Rechtsanwälte und Personen, die vom Amt eines Geschworenen oder Schöffen ausgeschlossen oder zu diesem nicht zu
    berufen sind (§§ 2 und 3 GSchG 1990), dürfen nicht bestellt werden.
    * @key p47a/abs2/satz2 -/
def bestellungsverbot (richterOderStaatsanwaltImDienststand rechtsanwaltEingetragen vomSchoeffenamtAusgeschlossenOderNichtZuBerufen : Bool) : Ausgang :=
  if richterOderStaatsanwaltImDienststand || rechtsanwaltEingetragen || vomSchoeffenamtAusgeschlossenOderNichtZuBerufen then .ausgeschlossen else .nichtGeregelt

/-- Ob die Person bestellbar ist: Das Verbot geht vor; sonst entscheiden die Erfordernisse. -/
def bestellbar (verbot erfordernis : Ausgang) : Ausgang :=
  if verbot = .ausgeschlossen then .ausgeschlossen else erfordernis

/-- Beispiele zu den Absätzen 1 und 2. -/
theorem bestellung_beispiele :
    bestellungMoeglich true 6 3 true = .nichtGeregelt ∧ bestellungMoeglich true 5 3 true = .ausgeschlossen ∧
    bestellungMoeglich false 6 3 true = .ausgeschlossen ∧ bestellungMoeglich true 6 3 false = .ausgeschlossen ∧
    bestellungsende 2026 = 2029 := by
  decide

/-- Beispiele zur Bestellbarkeit. -/
theorem bestellbarkeit_beispiele :
    bestellbar (bestellungsverbot false false false) (erfordernisse .ja 5 true) = .nichtGeregelt ∧
    bestellbar (bestellungsverbot false false false) (erfordernisse .ja 4 true) = .ausgeschlossen ∧
    bestellbar (bestellungsverbot false false false) (erfordernisse .nein 9 true) = .ausgeschlossen ∧
    bestellbar (bestellungsverbot false false false) (erfordernisse .ja 9 false) = .ausgeschlossen ∧
    bestellbar (bestellungsverbot true false false) (erfordernisse .ja 9 true) = .ausgeschlossen ∧
    bestellbar (bestellungsverbot false true false) (erfordernisse .ja 9 true) = .ausgeschlossen ∧
    bestellbar (bestellungsverbot false false true) (erfordernisse .ja 9 true) = .ausgeschlossen := by
  decide

/-- Ein Grund, aus dem die Bestellung endet. -/
inductive Endegrund where
  | verzicht
  | tod
  | endeDerBestellungsdauer
  | nachtraeglicheUnvereinbarkeit
  deriving DecidableEq, Repr

/-- § 47a Abs 3 Satz 1: Die Bestellung erlischt bei Verzicht, Tod, Ende der Bestellungsdauer oder nachträglicher Unvereinbarkeit nach Abs 2; im Fall des Endes der Bestellungsdauer jedoch nicht vor der neuerlichen
    Bestellung eines Rechtsschutzbeauftragten (bis dahin erlischt sie nicht).
    * @key p47a/abs3/satz1 -/
def bestellungErlischt (g : Endegrund) (neuerlicheBestellungErfolgt : Bool) : Ausgang :=
  match g with
  | .endeDerBestellungsdauer => vonWertungAusloesend (Wertung.ofBool neuerlicheBestellungErfolgt)
  | _ => .besteht

/-- Beispiele zum Erlöschen. -/
theorem erloeschen_beispiele :
    bestellungErlischt .verzicht false = .besteht ∧ bestellungErlischt .tod false = .besteht ∧
    bestellungErlischt .nachtraeglicheUnvereinbarkeit false = .besteht ∧
    bestellungErlischt .endeDerBestellungsdauer false = .ausgeschlossen ∧ bestellungErlischt .endeDerBestellungsdauer true = .besteht := by
  decide

/-- § 47a Abs 3 Satz 2: In den Fällen des § 43 Abs 1 hat sich der Rechtsschutzbeauftragte von dem Zeitpunkt, zu dem ihm der Grund bekannt geworden ist, des Einschreitens in der Sache zu enthalten. Die Gründe der Z 1 bis 3
    stammen aus `StPO.AusschliessungBefangenheit` (nur Abs 1, nicht die Abs 2 bis 4 des § 43).
    * @key p47a/abs3/satz2 -/
def mussSichEnthalten (p : Person) (istOderWarBeteiligt : Bool) (geschaedigtWordenSeinKoennte : Wertung) (zeugeAusserDienst vernommenOderZuVernehmen : Bool) (a : Anlass) : Ausgang :=
  richterAusgeschlossen [ausschlussZ1 p istOderWarBeteiligt geschaedigtWordenSeinKoennte, ausschlussZ2 zeugeAusserDienst vernommenOderZuVernehmen, ausschlussZ3 a]

/-- Beispiele zur Enthaltung: Ein beteiligter Angehöriger schließt aus; kein Grund heißt nichts geregelt; ein offener Grund bleibt offen. -/
theorem enthaltung_beispiele :
    mussSichEnthalten (.angehoeriger .ehegatte) true .nein false false .pauschalvorwurf = .besteht ∧
    mussSichEnthalten .selbst false .nein false false .pauschalvorwurf = .nichtGeregelt ∧
    mussSichEnthalten .selbst false .nein true false .pauschalvorwurf = .besteht ∧
    mussSichEnthalten .selbst false .offen false false .pauschalvorwurf = .offen := by
  decide

/-- § 47a Abs 4 Satz 1: Der Rechtsschutzbeauftragte ist in Ausübung seines Amtes unabhängig und an keine Weisungen gebunden: Eine Weisung bindet ihn nicht.
    * @key p47a/abs4/satz1 -/
def weisungBindet : Ausgang := .ausgeschlossen

/-- § 47a Abs 4 Satz 2: Der Rechtsschutzbeauftragte ist verpflichtet, die ihm ausschließlich aus seiner amtlichen Tätigkeit bekanntgewordenen Tatsachen geheim zu halten, soweit und solange dies aus den in § 6 Abs 1 IFG
    genannten Gründen erforderlich und verhältnismäßig ist.
    * @key p47a/abs4/satz2 -/
def geheimhaltungspflicht (ausschliesslichAusAmtlicherTaetigkeit : Bool) (erforderlich verhaeltnismaessig : Wertung) : Ausgang :=
  if ausschliesslichAusAmtlicherTaetigkeit then vonWertungAusloesend (Wertung.und erforderlich verhaeltnismaessig) else .nichtGeregelt

/-- § 47a Abs 4a Satz 2: Zur Gewährung der Unabhängigkeit dürfen Personen, die Aufgaben nach § 115l oder § 147 besorgen, nicht gleichzeitig bei einem Gericht oder einer Staatsanwaltschaft tätig sein.
    * @key p47a/abs4a/satz2 -/
def gleichzeitigeTaetigkeit (besorgtAufgabeNach115lOder147 gleichzeitigBeiGerichtOderStaatsanwaltschaft : Bool) : Ausgang :=
  if besorgtAufgabeNach115lOder147 && gleichzeitigBeiGerichtOderStaatsanwaltschaft then .ausgeschlossen else .nichtGeregelt

/-- Der Weg, auf dem an den Rechtsschutzbeauftragten zugestellt wird. -/
inductive Zustellweg where
  | geschaeftsstelleObersterGerichtshof
  | unmittelbar
  deriving DecidableEq, Repr

/-- § 47a Abs 5: Zustellungen an den Rechtsschutzbeauftragten sind im Wege der Geschäftsstelle des Obersten Gerichtshofes vorzunehmen (notwendig); diese nimmt auch seine Kanzleigeschäfte wahr.
    * @key p47a/abs5 -/
def zustellungZulaessig (w : Zustellweg) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (decide (w = .geschaeftsstelleObersterGerichtshof)))

/-- § 47a Abs 6 Satz 1: Dem Rechtsschutzbeauftragten gebührt für jede, wenn auch nur begonnene Stunde ein Zehntel der Entschädigung eines Ersatzmitgliedes des Verfassungsgerichtshofes für einen Sitzungstag (§ 4 Abs 3
    VfGG). Der Sitzungstagssatz (in Cent) ist Eingabe, ebenso die Dauer in Minuten; das Ergebnis in Cent wird abgerundet.
    * @key p47a/abs6/satz1 -/
def entschaedigungCent (sitzungstagssatzCent minuten : Nat) : Nat :=
  ((minuten + 59) / 60) * sitzungstagssatzCent / 10

/-- Beispiele zur Entschädigung: Begonnene Stunden zählen voll. -/
theorem entschaedigung_beispiele :
    entschaedigungCent 10000 60 = 1000 ∧ entschaedigungCent 10000 61 = 2000 ∧ entschaedigungCent 10000 1 = 1000 ∧ entschaedigungCent 10000 0 = 0 ∧
    entschaedigungCent 10005 60 = 1000 := by
  decide

/-- § 47a Abs 7: Bis zum 31. März eines jeden Jahres hat der Rechtsschutzbeauftragte dem Bundesminister für Justiz einen Bericht über seine Tätigkeit im vorangegangenen Jahr zu übermitteln. Gerechnet wird, ob der Eingang
    (ein Kalendertag, `Datum.gueltig`: ein unmöglicher Tag wie der 31. Februar lässt sich nicht eingeben) spätestens am 31. März des Folgejahres des Berichtsjahres liegt. Fällt der 31. März auf einen Samstag, Sonntag,
    Feiertag oder Karfreitag, ist offen, ob das Ende auf den nächsten Werktag rückt (§ 84 Abs 1 Z 5; Lesart): `ja` bis zum 31. März, `nein` nach dem verschobenen Ende, dazwischen `offen`
    (`Fristende.rechtzeitigMitOderOhneVerschiebung`). Der Kalender rechnet ab dem Jahr 2000; davor ist das Ergebnis `offen`.
    * @key p47a/abs7 -/
def berichtFristgerecht (berichtsjahr : Nat) (eingang : { d : Datum // d.gueltig = true }) : Wertung :=
  if 2000 ≤ berichtsjahr + 1 ∧ 2000 ≤ eingang.val.jahr then
    AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 3, 31⟩ eingang.val
  else .offen

/-- Beispiele zur Berichtsfrist: Eingang am 31. März 2027 (Mittwoch) für das Berichtsjahr 2026 ist rechtzeitig, am 1. April 2027 nicht; der 31. März 2029 ist ein Samstag (Karfreitag 30. März, Ostermontag 2. April
    2029): bis dahin `ja`, am 4. April 2029 `nein`, vom 1. bis 3. April 2029 `offen` (Lesart der Verschiebung auf den 3. April, den ersten Werktag nach Ostermontag); vor dem Jahr 2000 offen. -/
theorem bericht_beispiele :
    berichtFristgerecht 2026 ⟨⟨2027, 3, 31⟩, by decide⟩ = .ja ∧ berichtFristgerecht 2026 ⟨⟨2027, 4, 1⟩, by decide⟩ = .nein ∧
    berichtFristgerecht 2026 ⟨⟨2027, 1, 15⟩, by decide⟩ = .ja ∧
    berichtFristgerecht 2028 ⟨⟨2029, 3, 31⟩, by decide⟩ = .ja ∧ berichtFristgerecht 2028 ⟨⟨2029, 4, 2⟩, by decide⟩ = .offen ∧
    berichtFristgerecht 2028 ⟨⟨2029, 4, 3⟩, by decide⟩ = .offen ∧ berichtFristgerecht 2028 ⟨⟨2029, 4, 4⟩, by decide⟩ = .nein ∧
    berichtFristgerecht 1990 ⟨⟨1991, 3, 31⟩, by decide⟩ = .offen := by
  decide

/-- Ein unmöglicher Berichtstag lässt sich nicht eingeben: Der 31. Februar und der 31. April sind keine Kalendertage (`Datum.gueltig`), und der 29. Februar nur im Schaltjahr. -/
theorem berichtstag_nur_kalendertage :
    (Datum.mk 2027 2 31).gueltig = false ∧ (Datum.mk 2027 4 31).gueltig = false ∧ (Datum.mk 2027 2 29).gueltig = false ∧ (Datum.mk 2028 2 29).gueltig = true ∧
    (Datum.mk 2027 0 1).gueltig = false ∧ (Datum.mk 2027 13 1).gueltig = false ∧ (Datum.mk 2027 1 0).gueltig = false := by
  decide

/-- Der Maßstab der Reisekosten des Rechtsschutzbeauftragten nach § 47a Abs 6 Satz 2: Dienstort und Gebührenstufe, mit denen die Reisegebührenvorschrift für Bundesbedienstete sinngemäß angewandt wird. -/
structure ReisegebuehrMassgabe (Ort : Type) where
  /-- Der als Dienstort geltende Ort. -/
  dienstort : Ort
  /-- Die Gebührenstufe der Reisezulage. -/
  gebuehrenstufe : Nat

/-- § 47a Abs 6 Satz 2: Für die Vergütung seiner Reisekosten gelten die Bestimmungen der Reisegebührenvorschrift für Bundesbedienstete sinngemäß, mit der Maßgabe, dass sein Wohnsitz als Dienstort gilt und dass ihm
    die Reisezulage in der Gebührenstufe 3 gebührt. Gerechnet werden nur diese Maßgaben (Dienstort und Stufe); die Vorschrift selbst (Höhe der Zulage) steht nicht im Modell.
    * @key p47a/abs6/satz2 -/
def reisegebuehrMassgabe {Ort : Type} (wohnsitz : Ort) : ReisegebuehrMassgabe Ort := ⟨wohnsitz, 3⟩

/-- § 47a Abs 6 Satz 3: Für die Bemessung der dem Rechtsschutzbeauftragten zustehenden Gebühren ist der Bundesminister für Justiz zuständig (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p47a/abs6/satz3 -/
def bemessungZustaendig (istBundesministerFuerJustiz : Bool) : Ausgang := hinreichend istBundesministerFuerJustiz

/-- Die Maßgaben des Abs 6 Satz 2 gelten für jeden Wohnsitz: Der Wohnsitz ist der Dienstort und die Gebührenstufe ist 3 (Satz entfaltet die Definition der Maßgabe; der Inhalt ist der Gesetzestext), und die Bemessung
    liegt beim Bundesminister für Justiz (Beispiel). -/
theorem reisegebuehr_massgabe_beispiele (Ort : Type) (wohnsitz : Ort) :
    (reisegebuehrMassgabe wohnsitz).dienstort = wohnsitz ∧ (reisegebuehrMassgabe wohnsitz).gebuehrenstufe = 3 ∧
    bemessungZustaendig true = .besteht ∧ bemessungZustaendig false = .nichtGeregelt :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Proben zur Enthaltung wegen eines sonstigen Anlasses, zur Geheimhaltung, zur Tätigkeit bei Gericht, zum Zustellweg und zur Berichtsfrist (Grenzen der Monate und Tage). -/
theorem rsb_proben :
    mussSichEnthalten .selbst false .nein false false (.anhaltspunkte .ja) = .besteht ∧ mussSichEnthalten .selbst false .nein false false (.anhaltspunkte .offen) = .offen ∧
    geheimhaltungspflicht true .ja .ja = .besteht ∧ geheimhaltungspflicht true .ja .nein = .ausgeschlossen ∧ geheimhaltungspflicht true .nein .ja = .ausgeschlossen ∧
    geheimhaltungspflicht false .ja .ja = .nichtGeregelt ∧ geheimhaltungspflicht true .offen .ja = .offen ∧
    gleichzeitigeTaetigkeit true true = .ausgeschlossen ∧ gleichzeitigeTaetigkeit true false = .nichtGeregelt ∧ gleichzeitigeTaetigkeit false true = .nichtGeregelt ∧
    gleichzeitigeTaetigkeit false false = .nichtGeregelt ∧
    zustellungZulaessig .geschaeftsstelleObersterGerichtshof = .nichtGeregelt ∧ zustellungZulaessig .unmittelbar = .ausgeschlossen ∧
    berichtFristgerecht 2026 ⟨⟨2027, 1, 1⟩, by decide⟩ = .ja ∧ berichtFristgerecht 2026 ⟨⟨2027, 2, 28⟩, by decide⟩ = .ja ∧ berichtFristgerecht 2026 ⟨⟨2027, 3, 1⟩, by decide⟩ = .ja ∧
    berichtFristgerecht 2026 ⟨⟨2027, 3, 31⟩, by decide⟩ = .ja ∧ berichtFristgerecht 2026 ⟨⟨2027, 4, 1⟩, by decide⟩ = .nein ∧ berichtFristgerecht 2026 ⟨⟨2027, 12, 31⟩, by decide⟩ = .nein ∧
    berichtFristgerecht 1999 ⟨⟨2000, 3, 31⟩, by decide⟩ = .ja ∧ berichtFristgerecht 1998 ⟨⟨1999, 3, 31⟩, by decide⟩ = .offen ∧ berichtFristgerecht 1998 ⟨⟨2000, 1, 1⟩, by decide⟩ = .offen ∧ berichtFristgerecht 2026 ⟨⟨1999, 3, 31⟩, by decide⟩ = .offen ∧
    weisungBindet = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.Rechtsschutzbeauftragter
