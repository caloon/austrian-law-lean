import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Steuersatz

/-!
# Differenzbesteuerung (§ 24 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 24 (`NOR40263531`).

Die Bestimmung ist die Sonderregelung für Händler gebrauchter Gegenstände, Kunstgegenstände, Sammlungsstücke und Antiquitäten. Die Anlage 2 (Kunstgegenstände Z 10, Sammlungsstücke Z 11 bis 13) steht im Modul `UStG.Anlagen`; die Sätze des § 10 im Modul `UStG.Steuersatz`. § 11 (Rechnung), § 18 (Aufzeichnungen), § 21 (Voranmeldung) und § 3 Abs 8a liegen im anderen Paket dieses Gesetzes (nur im Text genannt).

Zitate:
* **§ 24 UStG:**
  * § 24 Satz 1: „Differenzbesteuerung“
  * § 24 Abs 1 Satz 1: „Für die Lieferungen im Sinne des § 1 Abs. 1 Z 1 von Kunstgegenständen, Sammlungsstücken oder Antiquitäten oder anderen beweglichen körperlichen Gegenständen, ausgenommen Edelsteine (aus Positionen 7102 und 7103 der Kombinierten Nomenklatur) oder Edelmetalle (aus Positionen 7106, 7108, 7110 und 7112 der Kombinierten Nomenklatur), gilt eine Besteuerung nach Maßgabe der nachfolgenden Vorschriften (Differenzbesteuerung), wenn folgende Voraussetzungen erfüllt sind:“
  * § 24 Abs 1 Z 1: „Der Unternehmer ist ein Händler, der gewerbsmäßig mit diesen Gegenständen handelt oder solche Gegenstände im eigenen Namen öffentlich versteigert (Wiederverkäufer).“
  * § 24 Abs 1 Z 2 Satz 1: „Die Lieferung der Gegenstände an den Unternehmer wurde im Gemeinschaftsgebiet ausgeführt.“
  * § 24 Abs 1 Z 2 Satz 2: „Für diese Lieferung wurde“
  * § 24 Abs 1 Z 2 lit a: „Umsatzsteuer nicht geschuldet oder“
  * § 24 Abs 1 Z 2 lit b Satz 1: „die Differenzbesteuerung vorgenommen.“
  * § 24 Abs 1 Z 2 lit b Satz 2: „Differenzbesteuerung in besonderen Fällen“
  * § 24 Abs 2 Satz 1: „Der Wiederverkäufer (Abs. 1 Z 1) kann erklären, dass er die Differenzbesteuerung auch bei der Lieferung von Kunstgegenständen anwendet, sofern bei der Lieferung an ihn oder bei der Einfuhr durch ihn kein ermäßigter Steuersatz angewandt wurde und die Gegenstände entweder“
  * § 24 Abs 2 lit a: „von ihm selbst eingeführt wurden,“
  * § 24 Abs 2 lit b: „vom Urheber oder von dessen Rechtsnachfolger geliefert wurden, oder“
  * § 24 Abs 2 lit c: „nicht von einem Wiederverkäufer an ihn geliefert wurden.“
  * § 24 Abs 3 Satz 1: „Die Erklärung gemäß Abs. 2 hat der Unternehmer innerhalb der Frist zur Abgabe der Voranmeldung für den Voranmeldungszeitraum eines Kalenderjahres, in dem erstmals eine Lieferung gemäß Abs. 2 getätigt worden ist, gegenüber dem Finanzamt schriftlich abzugeben.“
  * § 24 Abs 3 Satz 2: „Diese Erklärung bindet den Unternehmer, unbeschadet der Bestimmung des Abs. 12, für mindestens zwei Kalenderjahre.“
  * § 24 Abs 3 Satz 3: „Die Erklärung kann nur mit Wirkung vom Beginn eines Kalenderjahres an widerrufen werden.“
  * § 24 Abs 3 Satz 4: „Der Widerruf ist innerhalb der Frist zur Abgabe der Voranmeldung für den Voranmeldungszeitraum des Kalenderjahres, in dem erstmals eine Lieferung im Sinne des Abs. 2 getätigt worden ist, gegenüber dem Finanzamt schriftlich zu erklären.“
  * § 24 Abs 3 Satz 5: „Bemessungsgrundlage“
  * § 24 Abs 4 Satz 1: „Der Umsatz wird bemessen:“
  * § 24 Abs 4 Z 1: „bei Lieferungen nach dem Betrag, um den der Verkaufspreis den Einkaufspreis für den Gegenstand übersteigt;“
  * § 24 Abs 4 Z 2: „bei den Umsätzen gemäß § 3 Abs. 2 nach dem Betrag, um den der Wert nach § 4 Abs. 8 lit. a den Einkaufspreis für den Gegenstand übersteigt;“
  * § 24 Abs 4 Z 3: „bei der Lieferung von Kunstgegenständen, die der steuerpflichtige Wiederverkäufer selbst eingeführt hat (Abs. 2), entspricht der für die Berechnung der Differenz zugrunde zu legende Einkaufspreis der gemäß § 5 ermittelten Bemessungsgrundlage bei der Einfuhr zuzüglich der dafür geschuldeten oder entrichteten Einfuhrumsatzsteuer.“
  * § 24 Abs 4 Schlussteil: „Die Umsatzsteuer gehört nicht zur Bemessungsgrundlage.“
  * § 24 Abs 5 Satz 1: „Der Unternehmer kann die gesamten innerhalb eines Veranlagungszeitraumes (Voranmeldungszeitraumes) ausgeführten Umsätze nach dem Gesamtbetrag bemessen, um den die Summe der Verkaufspreise und der Werte nach § 4 Abs. 8 lit. a die Summe der Einkaufspreise dieses Zeitraums übersteigt (Gesamtdifferenz).“
  * § 24 Abs 5 Satz 2: „Die Besteuerung nach der Gesamtdifferenz ist nur bei solchen Gegenständen zulässig, deren Einkaufspreis 220 Euro nicht übersteigt.“
  * § 24 Abs 5 Satz 3: „Im übrigen gilt Abs. 4 entsprechend.“
  * § 24 Abs 5 Satz 4: „Steuerbefreiung und Steuersatz“
  * § 24 Abs 6 Satz 1: „Die Lieferungen unterliegen dem Steuersatz nach § 10 Abs. 1 bzw. 4. Die Steuerbefreiung gemäß § 7 ist anzuwenden.“
  * § 24 Abs 6 Satz 2: „Rechnung“
  * § 24 Abs 7 Satz 1: „Der Unternehmer hat in der Rechnung darauf hinzuweisen, dass die Differenzbesteuerung angewendet wurde, beispielsweise durch die Angabe“
  * § 24 Abs 7 Strich 1: „Kunstgegenstände/Sonderregelung … ,“
  * § 24 Abs 7 Strich 2: „Sammlungsstücke und Antiquitäten/Sonderregelung … , oder“
  * § 24 Abs 7 Strich 3: „Gebrauchtgegenstände/Sonderregelung … bei anderen beweglichen körperlichen Gegenständen im Sinne des Abs. 1.“
  * § 24 Abs 7 Schlussteil Satz 1: „Die Vorschrift über den gesonderten Steuerausweis in einer Rechnung (§ 11 Abs. 1) findet keine Anwendung.“
  * § 24 Abs 7 Schlussteil Satz 2: „§ 11 Abs. 12 ist sinngemäß anzuwenden.“
  * § 24 Abs 7 Schlussteil Satz 3: „Vorsteuerabzug“
  * § 24 Abs 8: „Ein Unternehmer ist nicht berechtigt, die ihm für Gegenstände, die von einem Wiederverkäufer geliefert werden, gesondert in Rechnung gestellte Umsatzsteuer als Vorsteuer abzuziehen, wenn diese Lieferung der Differenzbesteuerung unterliegt.“
  * § 24 Abs 9: „Sofern die Gegenstände für Lieferungen verwendet werden, die der Differenzbesteuerung gemäß Abs. 2 unterliegen, ist der Wiederverkäufer nicht berechtigt, die entrichtete Einfuhrumsatzsteuer oder die gesondert ausgewiesene Steuer für die an ihn ausgeführte Lieferung als Vorsteuer abzuziehen.“
  * § 24 Abs 10 Satz 1: „Optiert der Wiederverkäufer gemäß Abs. 12 zur Besteuerung nach den allgemeinen Vorschriften, kann die für den an den Unternehmer gelieferten Gegenstand in Rechnung gestellte oder die für den eingeführten Gegenstand entrichtete Einfuhrumsatzsteuer erst in jenem Voranmeldungszeitraum geltend gemacht werden, in dem dieser Gegenstand, für den der Wiederverkäufer die Anwendung der allgemeinen Vorschriften gewählt hat, geliefert oder entnommen wird.“
  * § 24 Abs 10 Satz 2: „Aufzeichnungspflichten“
  * § 24 Abs 11 Satz 1: „§ 18 gilt mit der Maßgabe, daß aus den Aufzeichnungen des Unternehmers zu ersehen sein müssen“
  * § 24 Abs 11 Z 1: „die Verkaufspreise oder die Werte nach § 4 Abs. 8 lit. a,“
  * § 24 Abs 11 Z 2: „die Einkaufspreise und“
  * § 24 Abs 11 Z 3: „die Bemessungsgrundlagen nach Abs. 4 oder 5.“
  * § 24 Abs 11 Schlussteil Satz 1: „Wendet der Unternehmer neben der Differenzbesteuerung die Besteuerung nach den allgemeinen Vorschriften an, hat er getrennte Aufzeichnungen zu führen.“
  * § 24 Abs 11 Schlussteil Satz 2: „Option“
  * § 24 Abs 12: „Der Unternehmer kann bei jeder Lieferung auf die Differenzbesteuerung verzichten, soweit er die Vereinfachungsregelung nach Abs. 5 nicht anwendet.“
  * § 24 Abs 13: „Die Anwendung des § 3 Abs. 8a ist bei der Differenzbesteuerung ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 24 (3 Treffer) (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH. Die drei Rechtssätze (RS0107215, RS0107211, RS0076369) wurden gelesen und gestrichen: Sie betreffen die Einfuhrumsatzsteuer (Vormerkverkehr, Zahlungen des Spediteurs, Eingangsabgaben im Finanzstrafverfahren), RS0076369 nennt ausdrücklich § 24 Abs 2 und 3 UStG 1972. Die Differenzbesteuerung des § 24 UStG 1994 betreffen sie nicht. Rechtsprechung des OGH zur Differenzbesteuerung selbst: nicht gefunden (nicht abgefragt: andere Suchbegriffe).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 24 Abs 3 Satz 2 und 3: „mindestens zwei Kalenderjahre“. Ob das Kalenderjahr der ersten Lieferung mitzählt, sagt der Text nicht; das Modell führt beide Lesarten (`Differenzbesteuerung.lesarten_gehen_auseinander`).
* § 24 Abs 3 Satz 1 und 4: Maßgebend ist das Kalenderjahr der ersten Lieferung nach Abs 2; die Erklärung darf bis zum Ende der Voranmeldungsfrist für diesen Zeitraum abgegeben werden. Jahr der Lieferung und Jahr der Abgabe können auseinanderfallen (bei einer Lieferung im Dezember wird die Erklärung erst im Folgejahr fällig). Das Modell rechnet die Bindung vom Jahr der ersten Lieferung und nimmt das Fristende als Eingabe (`Differenzbesteuerung.erklaerungRechtzeitig`). Satz 4 knüpft die Frist des Widerrufs wörtlich ebenfalls an das Jahr der ersten Lieferung, nicht an das Jahr, mit dessen Beginn der Widerruf wirken soll; das Modell nimmt das Fristende des Widerrufs als Eingabe und prüft nur den Vergleich (`Differenzbesteuerung.widerrufRechtzeitig`).
* § 24 Abs 4: Übersteigt der Verkaufspreis den Einkaufspreis nicht, nennt der Text keinen Betrag; das Modell gibt `none` (weder null noch einen negativen Betrag).
* § 24 Abs 4 Schlussteil: Dass die Differenz ein Bruttobetrag ist, folgt nur mittelbar aus dem Satz „Die Umsatzsteuer gehört nicht zur Bemessungsgrundlage“; das Modell rechnet so und rundet nach unten.
* § 24 Abs 5 Satz 2 und 3: Wie Gegenstände mit einem Einkaufspreis über 220 Euro im selben Zeitraum zu bemessen sind, sagt Satz 2 nicht; das Modell bemisst sie einzeln nach Abs 4 (Satz 3).
* § 24 Abs 7 Schlussteil: „findet keine Anwendung“ nimmt dem Unternehmer die Pflicht zum gesonderten Steuerausweis; ob ein trotzdem ausgewiesener Betrag geschuldet wird, regelt Satz 2 durch Verweis auf § 11 Abs 12 (anderes Paket).

## Befunde

* **Kunstgegenstände kommen auch ohne Abs 1 in die Differenzbesteuerung (`Differenzbesteuerung.kunst_regelbesteuert_nur_ueber_abs2`):** Ein Kunstgegenstand mit regelbesteuertem Vorumsatz erfüllt Abs 1 nicht, Abs 2 aber, wenn er vom Urheber geliefert wurde und kein ermäßigter Satz angewandt wurde.
* **Edelsteine und Edelmetalle sind ausgenommen (`Differenzbesteuerung.edelmetall_ausgenommen`):** Weder Abs 1 noch Abs 2 eröffnen die Differenzbesteuerung für sie.
* **Ein Kunstgegenstand, der von einem Wiederverkäufer stammt, bleibt draußen (`Differenzbesteuerung.abs2_nicht_vom_wiederverkaeufer`),** wenn er weder selbst eingeführt noch vom Urheber geliefert wurde.
* **Nur ein Überschuss ist eine Bemessungsgrundlage (`Differenzbesteuerung.differenz_beidseitig`, `Differenzbesteuerung.differenz_nur_bei_ueberschuss`):** Gleiche Preise geben keinen Betrag.
* **220 Euro beidseitig (`Differenzbesteuerung.grenze_beidseitig`, `Differenzbesteuerung.gesamtdifferenz_verrechnet`):** Ein Einkaufspreis von 220,00 Euro bleibt in der Gesamtdifferenz, 220,01 Euro nicht; in der Gesamtdifferenz verrechnen sich Gewinn und Verlust der Posten.
* **Die Steuer steckt in der Differenz (`Differenzbesteuerung.bemessung_plus_steuer`, `Differenzbesteuerung.beispiel_zwanzig_prozent`):** Bei 20 % und einer Differenz von 120,00 Euro sind 100,00 Euro Bemessungsgrundlage und 20,00 Euro Steuer.
* **Der Satz ist 20 % oder 19 % (`Differenzbesteuerung.nur_normalsatz_oder_jungholz`), die Ausfuhrbefreiung (§ 7) lässt die Steuer entfallen (`Differenzbesteuerung.befreiung_keine_steuer`).**
* **Die Rechnung braucht den Hinweis, nicht den Steuerausweis (`Differenzbesteuerung.ausweis_unerheblich`).**
* **Vorsteuer des Abnehmers (`Differenzbesteuerung.abnehmer_kein_abzug`, `Differenzbesteuerung.abnehmer_sonst_nicht_geregelt`, `Differenzbesteuerung.abs10_beidseitig`):** Bei Differenzbesteuerung kein Abzug; sonst regelt Abs 8 nichts.
* **Erklärung und Widerruf am letzten Fristtag noch rechtzeitig (`Differenzbesteuerung.erklaerung_beidseitig`),** das Fristende ist Eingabe.
* **Verzicht (`Differenzbesteuerung.verzicht_beidseitig`):** Wer die Gesamtdifferenz anwendet, kann nicht verzichten.

**Annahmen:** Beträge in ganzen Cent. Die Differenz ist ein Bruttobetrag (Steuer enthalten), die Rundung der Bemessungsgrundlage nach unten (§ 24 regelt keine Rundung). Der Posten mit einem Einkaufspreis über 220 Euro bleibt außerhalb der Gesamtdifferenz und wird einzeln bemessen. Für die Bindung der Erklärung sind beide Lesarten im Modell (`Differenzbesteuerung.Lesart`). Zeiträume (Abs 10) als fortlaufende Monatsnummer. Die Fassung gilt für Umsätze nach dem 31. Dezember 2001 (Art. 3 Z 3 BGBl. I Nr. 59/2001 für Abs 5, siehe `UStG.Uebergang2001`).

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 93 Mutanten, 81 gültig, 81 getötet, 0 überlebt, 12 ungültig (Fehler in der Definition). Satz ohne brechenden Mutanten: `Differenzbesteuerung.ausweis_unerheblich`. Er sagt ausdrücklich, dass der Parameter des Steuerausweises in `Differenzbesteuerung.rechnungGenuegt` wirkungslos ist (§ 24 Abs 7 Schlussteil: § 11 Abs 1 findet keine Anwendung); ein Mutant, der den Parameter benutzt, würde den Satz brechen, aber `mutiere.py` mutiert keine Parameter in dieser Richtung. Nicht mutiert (`--ohne`): die Beispielwerte `Differenzbesteuerung.beispielKunst` und `Differenzbesteuerung.beispielLieferung`.

## Nicht modelliert

* @nicht-modelliert p24/t1/satz1: Zwischenüberschrift des Gesetzes („Differenzbesteuerung“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs1/z2/litb/satz2: Zwischenüberschrift des Gesetzes („Differenzbesteuerung in besonderen Fällen“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs3/satz5: Zwischenüberschrift des Gesetzes („Bemessungsgrundlage“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs5/satz4: Zwischenüberschrift des Gesetzes („Steuerbefreiung und Steuersatz“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs6/satz2: Zwischenüberschrift des Gesetzes („Rechnung“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs7/strich1: Beispiele für den Hinweistext („beispielsweise“); der Wortlaut ist nicht Voraussetzung, die Pflicht steht in `Differenzbesteuerung.rechnungGenuegt`.
* @nicht-modelliert p24/abs7/strich2: Beispiele für den Hinweistext („beispielsweise“); der Wortlaut ist nicht Voraussetzung, die Pflicht steht in `Differenzbesteuerung.rechnungGenuegt`.
* @nicht-modelliert p24/abs7/strich3: Beispiele für den Hinweistext („beispielsweise“); der Wortlaut ist nicht Voraussetzung, die Pflicht steht in `Differenzbesteuerung.rechnungGenuegt`.
* @nicht-modelliert p24/abs7/s1/satz2: Verweisung auf § 11 Abs 12 (Steuerschuld wegen unrichtigen Steuerausweises, anderes Paket).
* @nicht-modelliert p24/abs7/s1/satz3: Zwischenüberschrift des Gesetzes („Vorsteuerabzug“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs10/satz2: Zwischenüberschrift des Gesetzes („Aufzeichnungspflichten“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs11/s1/satz2: Zwischenüberschrift des Gesetzes („Option“), ohne Regelungsgehalt
* @nicht-modelliert p24/abs13: Ausschluss des § 3 Abs 8a (Einfuhr-Versandhandel, anderes Paket); keine eigene Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 UStG 1994 | `kunst_regelbesteuert_nur_ueber_abs2`, `edelmetall_ausgenommen`, `grenze_beidseitig`, `bemessung_plus_steuer`, `lesarten_gehen_auseinander`

namespace AustrianLawLean.UStG.Differenzbesteuerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Steuersatz

/-! ## Anwendungsbereich (Abs 1 und 2) -/

/-- Die Art des gelieferten Gegenstands, soweit § 24 Abs 1 danach unterscheidet. -/
inductive Gegenstandsart where
  /-- Kunstgegenstand (Anlage 2 Z 10). -/
  | kunstgegenstand
  /-- Sammlungsstück oder Antiquität. -/
  | sammlungsstueckAntiquitaet
  /-- Anderer beweglicher körperlicher Gegenstand (Gebrauchtgegenstand). -/
  | andererBeweglicher
  /-- Edelstein (aus Positionen 7102 und 7103 der Kombinierten Nomenklatur): ausgenommen. -/
  | edelstein
  /-- Edelmetall (aus Positionen 7106, 7108, 7110 und 7112 der Kombinierten Nomenklatur): ausgenommen. -/
  | edelmetall
  deriving DecidableEq, Repr

/-- Wie die Lieferung an den Wiederverkäufer besteuert wurde (§ 24 Abs 1 Z 2 Satz 2). -/
inductive Vorumsatz where
  /-- Umsatzsteuer wurde nicht geschuldet (lit a). -/
  | nichtGeschuldet
  /-- Die Differenzbesteuerung wurde vorgenommen (lit b). -/
  | differenzbesteuert
  /-- Der Vorlieferant hat nach den allgemeinen Vorschriften besteuert (weder lit a noch lit b). -/
  | regelbesteuert
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 24 Abs 1. -/
structure Lieferung where
  /-- Art des Gegenstands. -/
  art : Gegenstandsart
  /-- Der Unternehmer handelt gewerbsmäßig mit diesen Gegenständen (Z 1). -/
  handelt : Bool
  /-- Der Unternehmer versteigert solche Gegenstände im eigenen Namen öffentlich (Z 1). -/
  versteigert : Bool
  /-- Die Lieferung an den Unternehmer wurde im Gemeinschaftsgebiet ausgeführt (Z 2 Satz 1). -/
  vorlieferungImGemeinschaftsgebiet : Bool
  /-- Besteuerung der Vorlieferung (Z 2 Satz 2). -/
  vorumsatz : Vorumsatz
  deriving Repr

/-- § 24 Abs 1 Z 1: Wiederverkäufer ist, wer gewerbsmäßig handelt oder im eigenen Namen öffentlich versteigert.
    @key p24/abs1/z1 -/
def Lieferung.wiederverkaeufer (l : Lieferung) : Bool := l.handelt || l.versteigert

/-- § 24 Abs 1: Die Voraussetzungen des Absatzes 1 sind erfüllt (Gegenstand nicht Edelstein oder Edelmetall,
    Wiederverkäufer, Vorlieferung im Gemeinschaftsgebiet ohne Umsatzsteuer oder mit Differenzbesteuerung).
    `false` heißt nur, dass Abs 1 nicht erfüllt ist; ob Abs 2 (Kunstgegenstände) die Differenzbesteuerung dennoch
    eröffnet, sagt Differenzbesteuerung.abs2Moeglich.
    @key p24/abs1/satz1, p24/abs1/z2/satz1, p24/abs1/z2/satz2, p24/abs1/z2/lita, p24/abs1/z2/litb/satz1 -/
def abs1Erfuellt (l : Lieferung) : Bool :=
  l.art != .edelstein && l.art != .edelmetall && l.wiederverkaeufer && l.vorlieferungImGemeinschaftsgebiet &&
    (l.vorumsatz == .nichtGeschuldet || l.vorumsatz == .differenzbesteuert)

/-- Die Herkunft eines Kunstgegenstands für Abs 2. -/
structure Herkunft where
  /-- lit a: vom Wiederverkäufer selbst eingeführt. -/
  selbstEingefuehrt : Bool
  /-- lit b: vom Urheber oder dessen Rechtsnachfolger geliefert. -/
  vomUrheber : Bool
  /-- Von einem Wiederverkäufer an ihn geliefert (Gegenteil von lit c). -/
  vonWiederverkaeufer : Bool
  deriving Repr

/-- § 24 Abs 2: Der Wiederverkäufer kann für Kunstgegenstände erklären, die Differenzbesteuerung anzuwenden,
    wenn weder bei der Lieferung an ihn noch bei der Einfuhr ein ermäßigter Satz angewandt wurde und lit a, b oder
    c zutrifft (lit c: nicht von einem Wiederverkäufer an ihn geliefert).
    @key p24/abs2/satz1, p24/abs2/lita, p24/abs2/litb, p24/abs2/litc -/
def abs2Moeglich (l : Lieferung) (ermaessigterSatzAngewandt : Bool) (h : Herkunft) : Bool :=
  l.art == .kunstgegenstand && l.wiederverkaeufer && !ermaessigterSatzAngewandt &&
    (h.selbstEingefuehrt || h.vomUrheber || !h.vonWiederverkaeufer)

/-- Beispiel: Kunstgegenstand, Händler, Vorumsatz regelbesteuert, vom Urheber geliefert: Abs 1 nicht, Abs 2 schon. -/
def beispielKunst : Lieferung :=
  { art := .kunstgegenstand, handelt := true, versteigert := false, vorlieferungImGemeinschaftsgebiet := true,
    vorumsatz := .regelbesteuert }

theorem kunst_regelbesteuert_nur_ueber_abs2 :
    abs1Erfuellt beispielKunst = false ∧
      abs2Moeglich beispielKunst false { selbstEingefuehrt := false, vomUrheber := true, vonWiederverkaeufer := false } = true := by
  decide

/-- Edelmetall ist nach Abs 1 ausgenommen, auch wenn alles andere erfüllt ist; Abs 2 betrifft nur Kunstgegenstände. -/
theorem edelmetall_ausgenommen (l : Lieferung) (h : l.art = .edelmetall) (e : Bool) (hk : Herkunft) :
    abs1Erfuellt l = false ∧ abs2Moeglich l e hk = false := by
  simp [abs1Erfuellt, abs2Moeglich, h]

/-- Ein Kunstgegenstand, der von einem Wiederverkäufer geliefert wurde, nicht selbst eingeführt und nicht vom
    Urheber stammt, kommt über Abs 2 nicht in die Differenzbesteuerung (lit c fehlt). -/
theorem abs2_nicht_vom_wiederverkaeufer (l : Lieferung) (e : Bool) :
    abs2Moeglich l e { selbstEingefuehrt := false, vomUrheber := false, vonWiederverkaeufer := true } = false := by
  simp [abs2Moeglich]

/-! ## Bindung an die Erklärung (Abs 3 Satz 2 und 3) -/

/-- Abs 3 Satz 1: Die Erklärung ist rechtzeitig, wenn sie spätestens am letzten Tag der Frist zur Abgabe der Voranmeldung für den
    Voranmeldungszeitraum eines Kalenderjahres, in dem erstmals eine Lieferung nach Abs 2 getätigt wurde, beim Finanzamt eingeht. Die Frist selbst
    steht in § 21 UStG (anderes Paket) und ist eine Eingabe. Die Schriftform ist nicht Teil der Rechnung.
    @key p24/abs3/satz1 -/
def erklaerungRechtzeitig (eingang fristende : Datum) : Bool := Datum.le eingang fristende

/-- Abs 3 Satz 4: Der Widerruf ist innerhalb der Frist zur Abgabe der Voranmeldung für den Voranmeldungszeitraum des Kalenderjahres, in dem
    erstmals eine Lieferung nach Abs 2 getätigt wurde, zu erklären; das Fristende ist Eingabe (siehe Spannungen zum Bezugsjahr).
    @key p24/abs3/satz4 -/
def widerrufRechtzeitig (eingang fristende : Datum) : Bool := Datum.le eingang fristende

theorem erklaerung_beidseitig :
    erklaerungRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ = true ∧ erklaerungRechtzeitig ⟨2027, 2, 16⟩ ⟨2027, 2, 15⟩ = false ∧
      widerrufRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ = true ∧ widerrufRechtzeitig ⟨2027, 2, 16⟩ ⟨2027, 2, 15⟩ = false := by
  decide

/-- Lesart der Bindungsfrist „mindestens zwei Kalenderjahre“: Zählt das Kalenderjahr der ersten Lieferung nach Abs 2 mit? -/
inductive Lesart where
  /-- Das Kalenderjahr der ersten Lieferung nach Abs 2 ist das erste der zwei Kalenderjahre. -/
  | erklaerungsjahrZaehltMit
  /-- Die zwei Kalenderjahre beginnen mit dem Folgejahr. -/
  | erklaerungsjahrZaehltNicht
  deriving DecidableEq, Repr

/-- Das erste Kalenderjahr, mit dessen Beginn ein Widerruf wirken kann, gerechnet vom Kalenderjahr der ersten Lieferung nach Abs 2 (Abs 3 Satz 1 bis 3: die Erklärung bindet für
    mindestens zwei Kalenderjahre, der Widerruf wirkt nur vom Beginn eines Kalenderjahres an). Der Text sagt nicht, ob
    das Jahr der ersten Lieferung mitzählt; beide Lesarten stehen nebeneinander.
    @key p24/abs3/satz2, p24/abs3/satz3 -/
def fruehesterWiderrufsbeginn (l : Lesart) (jahrDerErstenLieferung : Nat) : Nat :=
  match l with
  | .erklaerungsjahrZaehltMit => jahrDerErstenLieferung + 2
  | .erklaerungsjahrZaehltNicht => jahrDerErstenLieferung + 3

/-- Ein Widerruf mit Wirkung vom 1. Jänner `wirkungsjahr` ist frühestens zulässig, wenn die Bindung abgelaufen ist. -/
def widerrufMoeglich (l : Lesart) (jahrDerErstenLieferung wirkungsjahr : Nat) : Bool :=
  decide (fruehesterWiderrufsbeginn l jahrDerErstenLieferung ≤ wirkungsjahr)

theorem widerruf_beidseitig_zaehltMit :
    widerrufMoeglich .erklaerungsjahrZaehltMit 2026 2027 = false ∧
      widerrufMoeglich .erklaerungsjahrZaehltMit 2026 2028 = true := by
  decide

theorem lesarten_gehen_auseinander :
    widerrufMoeglich .erklaerungsjahrZaehltMit 2026 2028 = true ∧
      widerrufMoeglich .erklaerungsjahrZaehltNicht 2026 2028 = false := by
  decide

/-! ## Bemessungsgrundlage (Abs 4 und 5) -/

/-- Betrag, um den der Verkaufspreis (bei der Entnahme der Wert nach § 4 Abs 8 lit a) den Einkaufspreis übersteigt
    (Cent). Übersteigt er ihn nicht, nennt der Wortlaut keinen Betrag: `none` (nicht 0 und nicht negativ).
    @key p24/abs4/satz1, p24/abs4/z1, p24/abs4/z2 -/
def differenz (verkauf einkauf : Nat) : Option Nat :=
  if einkauf < verkauf then some (verkauf - einkauf) else none

/-- Einkaufspreis eines selbst eingeführten Kunstgegenstands: Bemessungsgrundlage der Einfuhr (§ 5) zuzüglich der
    geschuldeten oder entrichteten Einfuhrumsatzsteuer (Cent).
    @key p24/abs4/z3 -/
def einkaufspreisEingefuehrt (bemessungEinfuhr einfuhrumsatzsteuer : Nat) : Nat := bemessungEinfuhr + einfuhrumsatzsteuer

theorem differenz_beidseitig :
    differenz 10000 10000 = none ∧ differenz 10001 10000 = some 1 ∧ differenz 9999 10000 = none := by
  decide

theorem differenz_nur_bei_ueberschuss (v e : Nat) : (differenz v e).isSome = true ↔ e < v := by
  unfold differenz; split <;> simp_all

/-- Ein Posten der Gesamtdifferenz: Verkaufspreis (oder Wert nach § 4 Abs 8 lit a) und Einkaufspreis, in Cent. -/
structure Posten where
  /-- Verkaufspreis bzw. Wert. -/
  verkauf : Nat
  /-- Einkaufspreis. -/
  einkauf : Nat
  deriving Repr

/-- 220 Euro in Cent: die Höchstgrenze des Einkaufspreises für die Gesamtdifferenz (Abs 5 Satz 2). -/
def grenzeGesamtdifferenz : Nat := 22000

/-- Ein Posten kann in die Gesamtdifferenz: Einkaufspreis höchstens 220 Euro („nicht übersteigt“).
    @key p24/abs5/satz2 -/
def Posten.gesamtdifferenzfaehig (p : Posten) : Bool := decide (p.einkauf ≤ grenzeGesamtdifferenz)

/-- Die Gesamtdifferenz eines Zeitraums: Summe der Verkaufspreise (Werte) der zulässigen Posten abzüglich Summe ihrer
    Einkaufspreise, wenn sie diese übersteigt. Die übrigen Posten (Einkaufspreis über 220 Euro) bemessen sich nach
    Abs 4 (Annahme: Abs 5 Satz 2 schließt sie aus der Gesamtdifferenz aus, Satz 3 verweist für den Rest auf Abs 4).
    @key p24/abs5/satz1, p24/abs5/satz3 -/
def gesamtdifferenz (ps : List Posten) : Option Nat :=
  let pool := ps.filter Posten.gesamtdifferenzfaehig
  differenz (pool.foldl (fun s p => s + p.verkauf) 0) (pool.foldl (fun s p => s + p.einkauf) 0)

/-- Die einzeln nach Abs 4 zu bemessenden Posten (Einkaufspreis über 220 Euro). -/
def einzelposten (ps : List Posten) : List Posten := ps.filter (fun p => !p.gesamtdifferenzfaehig)

theorem grenze_beidseitig :
    ({ verkauf := 30000, einkauf := 22000 } : Posten).gesamtdifferenzfaehig = true ∧
      ({ verkauf := 30000, einkauf := 22001 } : Posten).gesamtdifferenzfaehig = false := by
  decide

/-- Beispiel: zwei kleine Posten, Gewinn und Verlust verrechnen sich in der Gesamtdifferenz; der teure Posten
    (230 Euro) bleibt außerhalb. -/
theorem gesamtdifferenz_verrechnet :
    gesamtdifferenz [{ verkauf := 5000, einkauf := 3000 }, { verkauf := 1000, einkauf := 2500 }, { verkauf := 40000, einkauf := 23000 }]
        = some 500 ∧
      (einzelposten [{ verkauf := 5000, einkauf := 3000 }, { verkauf := 1000, einkauf := 2500 }, { verkauf := 40000, einkauf := 23000 }]).length = 1 := by
  decide

/-- Bemessungsgrundlage ohne Umsatzsteuer, wenn die Differenz die Umsatzsteuer enthält: Der Schlussteil des Abs 4 nimmt die
    Umsatzsteuer aus der Bemessungsgrundlage. Annahme: Die Differenz (Verkaufs- minus Einkaufspreis) ist ein Bruttobetrag; die
    Rundung regelt § 24 nicht, das Modell rundet die Bemessungsgrundlage nach unten.
    @key p24/abs4/s1 -/
def bemessungsgrundlage (differenzBrutto : Nat) (s : Satz) : Nat := differenzBrutto * 1000 / (1000 + s.promille)

/-- Der in der Differenz enthaltene Steuerbetrag (Rest nach Abzug der Bemessungsgrundlage). -/
def steuerInDifferenz (differenzBrutto : Nat) (s : Satz) : Nat := differenzBrutto - bemessungsgrundlage differenzBrutto s

theorem bemessung_plus_steuer (d : Nat) (s : Satz) : bemessungsgrundlage d s + steuerInDifferenz d s = d := by
  have : bemessungsgrundlage d s ≤ d := by
    unfold bemessungsgrundlage
    have h : 1000 * d ≤ (1000 + s.promille) * d := Nat.mul_le_mul_right d (by omega)
    exact Nat.div_le_of_le_mul (by omega)
  unfold steuerInDifferenz
  omega

theorem beispiel_zwanzig_prozent : bemessungsgrundlage 12000 .normal = 10000 ∧ steuerInDifferenz 12000 .normal = 2000 := by
  decide

/-! ## Steuersatz und Steuerbefreiung (Abs 6) -/

/-- § 24 Abs 6 Satz 1: Die Lieferungen unterliegen dem Satz nach § 10 Abs 1 (20 %) bzw. Abs 4 (19 % in Jungholz und
    Mittelberg).
    @key p24/abs6/satz1 -/
def satzAbs6 (jungholzMittelberg : Bool) : Satz := if jungholzMittelberg then .jungholzMittelberg else .normal

/-- Die Steuer auf eine differenzbesteuerte Lieferung: null, wenn die Steuerbefreiung des § 7 anzuwenden ist, sonst der in der
    Differenz enthaltene Steuerbetrag. -/
def steuerLieferung (differenzBrutto : Nat) (jungholzMittelberg befreitNachParagraph7 : Bool) : Nat :=
  if befreitNachParagraph7 then 0 else steuerInDifferenz differenzBrutto (satzAbs6 jungholzMittelberg)

theorem befreiung_keine_steuer (d : Nat) (j : Bool) : steuerLieferung d j true = 0 := by
  simp [steuerLieferung]

theorem satz_nach_gebiet : satzAbs6 true = .jungholzMittelberg ∧ satzAbs6 false = .normal := by decide

theorem steuer_lieferung_beispiele :
    steuerLieferung 12000 false false = 2000 ∧ steuerLieferung 12000 true false = 1916 ∧ steuerLieferung 12000 false true = 0 := by
  decide

/-! ## Rechnung (Abs 7) -/

/-- Abs 7: Die Rechnung muss auf die Differenzbesteuerung hinweisen; ein gesonderter Steuerausweis nach § 11 Abs 1 ist
    nicht verlangt (die Vorschrift „findet keine Anwendung“). Die Rechnung genügt, wenn der Hinweis steht.
    @key p24/abs7/satz1, p24/abs7/s1/satz1 -/
def rechnungGenuegt (hinweisAufDifferenzbesteuerung : Bool) (_steuerAusgewiesen : Bool) : Bool :=
  hinweisAufDifferenzbesteuerung

theorem ausweis_unerheblich (h : Bool) : rechnungGenuegt h true = rechnungGenuegt h false := by
  rfl

theorem hinweis_noetig (s : Bool) : rechnungGenuegt true s = true ∧ rechnungGenuegt false s = false := by
  cases s <;> decide

/-! ## Vorsteuerabzug (Abs 8 bis 10) -/

/-- Abs 8: Der Abnehmer darf die gesondert in Rechnung gestellte Steuer nicht abziehen, wenn die Lieferung der
    Differenzbesteuerung unterliegt. Sonst regelt Abs 8 nichts (`none`; es gelten die allgemeinen Vorschriften des § 12).
    @key p24/abs8 -/
def abnehmerAbzug (lieferungDifferenzbesteuert : Bool) : Option Nat :=
  if lieferungDifferenzbesteuert then some 0 else none

theorem abnehmer_kein_abzug : abnehmerAbzug true = some 0 := by simp [abnehmerAbzug]

theorem abnehmer_sonst_nicht_geregelt : abnehmerAbzug false = none := by simp [abnehmerAbzug]

/-- Abs 9: Für Gegenstände, die für Lieferungen nach Abs 2 verwendet werden, darf der Wiederverkäufer die Einfuhrumsatzsteuer und
    die gesondert ausgewiesene Steuer der Vorlieferung nicht abziehen.
    @key p24/abs9 -/
def wiederverkaeuferAbzug (fuerAbs2Lieferung : Bool) : Option Nat := if fuerAbs2Lieferung then some 0 else none

/-- Abs 10: Wer nach Abs 12 zur Regelbesteuerung optiert, kann die Vorsteuer erst im Voranmeldungszeitraum geltend machen,
    in dem der Gegenstand geliefert oder entnommen wird (Zeiträume als fortlaufende Monatsnummer).
    @key p24/abs10/satz1 -/
def abs10Zulaessig (abzugsZeitraum lieferungsZeitraum : Nat) : Bool := decide (lieferungsZeitraum ≤ abzugsZeitraum)

theorem abs10_beidseitig :
    abs10Zulaessig 24310 24311 = false ∧ abs10Zulaessig 24311 24311 = true := by
  decide

/-! ## Aufzeichnungen und Option (Abs 11 und 12) -/

/-- Abs 11: Aus den Aufzeichnungen müssen Verkaufspreise (Werte), Einkaufspreise und Bemessungsgrundlagen zu ersehen sein; wer
    daneben nach den allgemeinen Vorschriften besteuert, führt getrennte Aufzeichnungen.
    @key p24/abs11/satz1, p24/abs11/z1, p24/abs11/z2, p24/abs11/z3, p24/abs11/s1/satz1 -/
def aufzeichnungGenuegt (verkaeufe einkaeufe bemessungen : Bool) (auchRegelbesteuert getrennt : Bool) : Bool :=
  verkaeufe && einkaeufe && bemessungen && (!auchRegelbesteuert || getrennt)

/-- Abs 12: Der Unternehmer kann bei jeder Lieferung verzichten, soweit er die Vereinfachung nach Abs 5 nicht anwendet.
    @key p24/abs12 -/
def verzichtMoeglich (gesamtdifferenzAngewendet : Bool) : Bool := !gesamtdifferenzAngewendet

theorem verzicht_beidseitig : verzichtMoeglich true = false ∧ verzichtMoeglich false = true := by decide

/-- Hilfsbau für die Beispiele: Lieferung aus den fünf Angaben. -/
def beispielLieferung (a : Gegenstandsart) (h v g : Bool) (u : Vorumsatz) : Lieferung :=
  { art := a, handelt := h, versteigert := v, vorlieferungImGemeinschaftsgebiet := g, vorumsatz := u }

theorem abs1_beispiele :
    abs1Erfuellt (beispielLieferung .andererBeweglicher true false true .nichtGeschuldet) = true ∧
    abs1Erfuellt (beispielLieferung .sammlungsstueckAntiquitaet false true true .differenzbesteuert) = true ∧
    abs1Erfuellt (beispielLieferung .andererBeweglicher true false true .regelbesteuert) = false ∧
    abs1Erfuellt (beispielLieferung .andererBeweglicher true false false .nichtGeschuldet) = false ∧
    abs1Erfuellt (beispielLieferung .andererBeweglicher false false true .nichtGeschuldet) = false ∧
    abs1Erfuellt (beispielLieferung .edelstein true false true .nichtGeschuldet) = false ∧
    abs1Erfuellt (beispielLieferung .edelmetall true false true .nichtGeschuldet) = false := by
  decide

theorem abs2_alternativen :
    abs2Moeglich beispielKunst false { selbstEingefuehrt := true, vomUrheber := false, vonWiederverkaeufer := true } = true ∧
    abs2Moeglich beispielKunst false { selbstEingefuehrt := false, vomUrheber := true, vonWiederverkaeufer := true } = true ∧
    abs2Moeglich beispielKunst false { selbstEingefuehrt := false, vomUrheber := false, vonWiederverkaeufer := false } = true ∧
    abs2Moeglich beispielKunst true { selbstEingefuehrt := true, vomUrheber := true, vonWiederverkaeufer := false } = false ∧
    abs2Moeglich { beispielKunst with art := .andererBeweglicher } false
      { selbstEingefuehrt := true, vomUrheber := true, vonWiederverkaeufer := false } = false := by
  decide

theorem bindung_zweite_lesart :
    fruehesterWiderrufsbeginn .erklaerungsjahrZaehltMit 2026 = 2028 ∧ fruehesterWiderrufsbeginn .erklaerungsjahrZaehltNicht 2026 = 2029 := by
  decide

theorem einkaufspreis_eingefuehrt_summe : einkaufspreisEingefuehrt 12000 2400 = 14400 := by decide

theorem jungholz_steuersatz_19 : bemessungsgrundlage 11900 .jungholzMittelberg = 10000 := by decide

theorem wiederverkaeufer_abzug_faelle : wiederverkaeuferAbzug true = some 0 ∧ wiederverkaeuferAbzug false = none := by decide

theorem aufzeichnung_faelle :
    aufzeichnungGenuegt true true true false false = true ∧ aufzeichnungGenuegt true true true true true = true ∧
    aufzeichnungGenuegt true true true true false = false ∧ aufzeichnungGenuegt false true true false false = false ∧
    aufzeichnungGenuegt true false true false false = false ∧ aufzeichnungGenuegt true true false false false = false := by
  decide

end AustrianLawLean.UStG.Differenzbesteuerung