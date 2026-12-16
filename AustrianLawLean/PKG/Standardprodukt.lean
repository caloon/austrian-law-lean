import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.PKG.Abfindung
import AustrianLawLean.PKG.Ertrag

/-!
# Pensionskasse: Standardprodukt zur Übertragung von Vorsorgeansprüchen, ab 1. 1. 2028 (§§ 12b, 19c PKG, § 17 Abs 4 BMSVG)

Fassung: RIS, Fassung vom 9. Dezember 2026, CC BY 4.0. **Nur in der bereits kundgemachten Fassung ab 1. Jänner 2028** (BGBl. I Nr. 88/2026;
Inkrafttreten § 51 Abs 47 PKG, `NOR40280844`): Pensionskassengesetz (PKG, Gesetzesnummer 10007055, unmittelbar anwendbares Bundesgesetz) § 12b
(`NOR40280845`) und § 19c (`NOR40280846`) und Betriebliches Mitarbeiter- und Selbständigenvorsorgegesetz (BMSVG) § 17 Abs 4 in der Fassung ab
1. Jänner 2028 (`NOR40280896`; die geltende Fassung `NOR40168637` gilt bis 31. Dezember 2027 und kennt diesen Absatz nicht, mit `--datum` 31. 12. 2027
und 1. 1. 2028 geprüft); der Inkrafttretenssatz steht in § 73 Abs 43 BMSVG (`NOR40280923`, ab 17. Oktober 2026). Vor dem 1. 1. 2028 gibt es § 12b und § 19c nicht; das Modell sagt für frühere Stichtage `nochNichtInKraft`.

Zitate:
* **§ 12b Abs 1 PKG (ab 1. 1. 2028):** „Eine überbetriebliche Pensionskasse hat, sofern nicht Abs. 4 angewendet wird, ein Standardprodukt zu führen, das zur Übertragung von Vorsorgeansprüchen geeignet ist (SpÜV); es sind folgende Bedingungen zu erfüllen: 1. es wird keine Invaliditätsversorgung gewährt (Alters- und Hinterbliebenenversorgung) und 2. die Hinterbliebenenversorgung erfolgt anhand eines kollektiven Ansatzes (pauschalierter Satz in Höhe von 40 vH für Ehegatten und eingetragene Partner sowie von diesem Anteil ausgehend 40 vH für Halbwaisen und 60 vH für Vollwaisen; insgesamt maximal 100 vH der Pensionsleistung oder fiktiven Pensionsleistung) und 3. als Rechnungsgrundlagen sind jeweils die gültigen höchstzulässigen Rechnungsparameter der Pensionskassen-Rechnungsparameterverordnung zu wählen und 4. etwaig auftretende Selektionseffekte sind in Abstimmung mit dem Aktuar sowie dem Prüfaktuar durch etwaige Abschläge zu mindern und 5. die Sterbetafel ist möglichst repräsentativ zu wählen (Unisex, Mischbestand Arbeiter und Angestellte) und 6. die Schwankungsrückstellung ist individuell zu führen und bei Übertragung mit 5 vH zu dotieren, der Sollwert liegt bei 10 vH und 7. die Verwaltungskosten für die Pensionskasse betragen höchstens die von der FMA gemäß Abs. 3 festgelegten Werte und 8. die Mindestertragsgarantie (§ 2) sowie Eigenbeiträge sind ausgeschlossen.“
* **§ 12b Abs 4 PKG (ab 1. 1. 2028):** „Sofern eine Pensionskasse kein SpÜV anbietet, hat sie mit einer überbetrieblichen Pensionskasse einen Kooperationsvertrag abzuschließen, damit für jene, die eine Übertragung von Vorsorgeansprüchen vornehmen möchten, der Übertragungsbetrag gemäß § 17 Abs. 4 BMSVG oder gemäß § 95 Abs. 5 des Landarbeitsgesetz 2021 – LAG, BGBl. I Nr. 78/2021, in ein SpÜV der überbetrieblichen Pensionskasse übertragen werden kann.“
* **§ 19c Abs 1 PKG (ab 1. 1. 2028):** „Die Pensionskasse hat vor einer Übertragung von Vorsorgeansprüchen umfassend und allgemein verständlich über die Funktionsweise des Pensionskassengeschäfts im Allgemeinen und die Eigenschaften des Standardprodukts im Besonderen zu informieren (dabei ist auch auf die Unterschiede zum betrieblichen Vorsorgekassengeschäft einzugehen sowie auf den Umstand, dass nach Übertragung kein Anspruch auf Abfertigung mehr besteht, die Kapitalgarantie entfällt und für Anwartschaften über der Abfindungsgrenze eine verpflichtende Verrentung zum Pensionsantritt vorgesehen ist) und dem Interessenten Informationen auf einem standardisierten Informationsblatt zukommen zu lassen. Im Rahmen der allgemeinen vorvertraglichen Informationspflicht hat die Pensionskasse weiters geeignete individualisierte Informationen (§ 19) zur Verfügung zu stellen; insbesondere jene nach § 19 Abs. 3 Z 8 (Prognose über die voraussichtliche Höhe der Versorgungsleistungen).“
* **§ 17 Abs 4 BMSVG (ab 1. 1. 2028):** „Der Anwartschaftsberechtigte hat bei Beendigung des Arbeitsverhältnisses, ausgenommen in den in § 14 Abs. 2 genannten Fällen, einen Rechtsanspruch auf die kostenfreie Übertragung seiner Abfertigungsanwartschaft zur Gänze oder teilweise in ein Standardprodukt zur Übertragung von Vorsorgeansprüchen (§ 12b PKG) einer Pensionskasse; vor der Übertragung sind alle Pflichten gemäß § 19c PKG zu erfüllen. Eine Übertragung durch den Anwartschaftsberechtigten ist freiwillig.“

* **§ 73 Abs 43 BMSVG (`NOR40280923`):** „§ 17 Abs. 1 Z 4 lit. a und Abs. 4 […] in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 treten mit 1. Jänner 2028 in Kraft“. Eine Übergangsbestimmung zu § 17 Abs 4 BMSVG steht dort nicht (auch in § 47 BMSVG nicht gefunden; § 47 Abs 7 betrifft die Zulassung der BV-Kassen).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "PKG §12b" --gericht Justiz`: 0 Treffer (die Bestimmung ist noch nicht in Kraft); VwGH nicht abgefragt. Das Modell setzt nur den Wortlaut um.

Abgefragt (Issue #323, Stand 10. 12. 2026): `ris.py judikatur "BMSVG §17" --gericht Justiz`: zwei Rechtssätze (RS0132120, RS0128484), beide zu § 17 Abs 1 Z 1 BMSVG und nicht zur Frage; `--gericht Vwgh`: 0 Treffer. Websuche zu FMA-Rundschreiben und Verordnungen zum Standardprodukt: nichts gefunden.

Materialien (Issue #323, teilweise): Die Erläuterungen zur Regierungsvorlage 592 der Beilagen XXVIII. GP (parlament.gv.at, Dokument fname_1771075.pdf) sagen zu Z 48 (§ 73 Abs 43 BMSVG): „Inkrafttretensbestimmung. Mit Ausnahme des § 26 Abs. 1 und Abs. 3 Z 2 (die Absenkung der Verwaltungskosten soll mit 1.1.2027 in Kraft treten) sollen die vorgeschlagenen Regelungen mit 1. Jänner 2028 in Kraft treten.“ Eine Übergangsregel nennen sie nur für § 27b BMSVG (Zusammenführung beitragsfreier Konten); zu § 17 Abs 4 BMSVG sagen sie nur, es solle „ein Rechtsanspruch zur Übertragung der Abfertigungsanwartschaft (zur Gänze oder teilweise) in ein – gemäß § 12b PKG neu geschaffenes – Standardprodukt zur Übertragung von Vorsorgeansprüchen (SpÜV) etabliert werden“. Zur Beendigung vor 2028 mit Verfügungsfrist nach 2028 äußern sich die Materialien nicht. Der Gesetzgeber hat Übergangsfragen in derselben Bestimmung (§ 73 Abs 43 BMSVG, § 27b) ausdrücklich geregelt, für § 17 Abs 4 nicht; das ist ein Hinweis, aber keine Entscheidung (Materialien binden nicht, Lesart bleibt).

## Befunde

* **Erst ab 2028 (`vor_2028_nicht_in_kraft`, `pflicht_ab_2028`):** Vor dem 1. Jänner 2028 gibt es das Standardprodukt nicht. Ab da muss jede Pensionskasse entweder ein Standardprodukt führen oder mit einer überbetrieblichen Pensionskasse einen Kooperationsvertrag schließen.
* **Rechtsanspruch auf die Übertragung nach dem BMSVG (`anspruchUebertragungW`, `anspruch_uebertragung_stichtag`, `beendigung_2027_verfuegung_2028`):** Der Anspruch auf kostenfreie Übertragung der Abfertigungsanwartschaft nach § 17 Abs 4 BMSVG besteht außerhalb der Fälle des § 14 Abs 2 BMSVG, wenn die Beendigung des Arbeitsverhältnisses und die Verfügung (das Verlangen der Übertragung, innerhalb der Frist des § 17 Abs 2 BMSVG von sechs Monaten) beide ab dem 1. Jänner 2028 liegen; die Übertragung ist freiwillig. § 73 Abs 43 BMSVG nennt nur den 1. Jänner 2028 als Inkrafttreten und keine Übergangsregel, „bei Beendigung des Arbeitsverhältnisses“ kann den Tag der Beendigung oder den der Verfügung meinen. Bei einer Beendigung vor 2028 mit Verfügung ab 2028 ist die Anknüpfung **offen** (Issue #323 und #179, teilweise: Weder Wortlaut noch Materialien regeln den Fall, siehe `## Rechtsprechung`); `anspruchUebertragungW` nimmt die Anknüpfung als `Wertung`-Parameter (`ja`: Verfügung, `nein`: Beendigung, `offen`: nicht entschieden) und gibt dort `offen` aus, nie „kein Anspruch“ (`anspruchUebertragungW_offen_gdw`). Die Rechtsfrage selbst bleibt bis 2028 abwartend (Issue #323 offen); das Landarbeitsgesetz hat dieselbe Frage zu § 95 Abs 5 LAG (`LAG.Abfertigung.fassungAm`, dort nimmt der Aufrufer den Stichtag). **Sicht (Paket I):** `anspruchUebertragungW` bei offener Anknüpfung ist genau die Sicht des gemeinsamen Musters `Grundlagen.Lesarten.sichtBool`
  auf die beiden Anknüpfungen (`anspruchUebertragungW_offen_eq_sichtBool`, daneben `anspruchUebertragungLesarten`); eine zweite Sicht ist nicht nötig. Zahlen (Gitter in Lean, nachgerechnet): neun Tage im
  Abstand von 20 Tagen ab 1. 10. 2027 als Beendigung und Verfügung (Verfügung nicht vor der Beendigung, 45 Paare), mit und ohne Fall des § 14 Abs 2 BMSVG: 90 Eingaben, 10 Mal `ja`, 60 Mal `nein`, 20 Mal `offen`.
* **Bedingungen des Standardprodukts (`standard_vollstaendig`, `abweichungen_beispiele`):** Das Modell prüft die Bedingungen mit Zahlen oder Ja-Nein-Antworten (Z 1, 2, 6, 8) und nennt jede verletzte Bedingung; Z 3 bis 5 und 7 sind nicht modelliert. Der Sollwert von 10 vH liegt an der unteren Grenze des Rahmens von § 24 Abs 4 (`sollwert_spuev_zulaessig`).
* **Verrentung über der Abfindungsgrenze (`verrentung_ueber_grenze`):** Eine Anwartschaft über der Abfindungsgrenze (ab 2028 20 000 Euro, ohne Eigenbeiträge; `PKG.Abfindung`) darf nicht abgefunden werden, sie wird verrentet.
* **Informationspflicht (`information_vollstaendig`):** Vor der Übertragung muss die Pensionskasse vier Umstände nennen, ein standardisiertes Informationsblatt und die individualisierte Prognose zur Verfügung stellen; fehlt eines, nennt das Modell es.

**Annahmen und Lesarten:** Der Anspruch nach § 17 Abs 4 BMSVG hängt an der Anknüpfung (Beendigung oder Verfügung), die das Gesetz nicht entscheidet; das Modell entscheidet sie nicht (Pflichtparameter `anknuepfungVerfuegung`, keine Voreinstellung). Vor Paket E2 (12. 12. 2026) rechnete die Bool-Funktion „anspruchUebertragung“ still mit dem Tag der Beendigung und gab für eine Beendigung am 15. 12. 2027 „kein Anspruch“ aus. § 12b Abs 1 verpflichtet dem Wortlaut nach die **überbetriebliche** Pensionskasse (§ 4) zum Standardprodukt, sofern nicht Abs 4 angewendet wird; Abs 4 verlangt von jeder Pensionskasse ohne Standardprodukt einen Kooperationsvertrag. `pflicht` unterscheidet nicht zwischen betrieblichen und überbetrieblichen Pensionskassen (Lesart: Wer kein Standardprodukt anbietet, braucht den Kooperationsvertrag). Der Wortlaut „von diesem Anteil ausgehend 40 vH für Halbwaisen und 60 vH für Vollwaisen“ (Z 2) lässt offen, welche Bezugsgröße die Waisenanteile haben; das Modell prüft nur den Satz von 40 vH für Ehegatten und eingetragene Partner und die Obergrenze von 100 vH (Issue #326, keine Rechtsprechung, noch nicht in Kraft). Dass der Stichtag der Pflicht der 1. 1. 2028 ist, folgt aus § 51 Abs 47. Ob die Pflicht schon am 1. 1. 2028 erfüllt sein muss (Übergangsfrist für den Aufbau), sagt der Wortlaut nicht (Lesart: Der Wortlaut nennt keine Frist).

**Issue #326, Frage zu den Waisenanteilen in § 12b Abs 1 Z 2, teilweise (Stand 10. 12. 2026):** Die Materialien (RV 592 BlgNR XXVIII. GP, Art 9 „Zu Z 5 (§ 12b PKG)“, www.parlament.gv.at/dokument/XXVIII/I/592/fname_1771075.pdf) sagen zu den Waisen nichts Eigenes, nur: „Die Versorgung von Hinterbliebenen soll in Anlehnung an die §§ 264 bis 266 ASVG geregelt sein und darf höchstens 100 vH der Leistung oder fiktiven Leistung betragen.“ Die Parallelnorm § 266 ASVG (NOR12093783) lautet: „Die Waisenpension beträgt für jedes einfach verwaiste Kind 40 vH, für jedes doppelt verwaiste Kind 60 vH einer nach dem verstorbenen Elternteil mit dem Hundertsatz 60 ermittelten Witwen(Witwer)pension nach § 264 Abs. 1.“ Bezugsgröße ist dort die Witwen(Witwer)pension, nicht die Pension des Verstorbenen selbst. Das spricht (als **Analogie**, die Materialien nennen nur die „Anlehnung“, und § 12b hat einen eigenen Satz von 40 vH für Ehegatten) für die Lesart, dass „von diesem Anteil ausgehend“ den Ehegattenanteil als Bezugsgröße meint: 40 vH von 40 vH sind 16 vH je Halbwaise und 60 vH von 40 vH sind 24 vH je Vollwaise der (fiktiven) Pensionsleistung; nach der Lesart, die auf die Pensionsleistung selbst abstellt, wären es 40 vH und 60 vH. Eine bindende Entscheidung gibt es nicht; das Modell prüft die Waisenanteile weiter nicht (nur die Obergrenze von 100 vH insgesamt, `hinterbliebene_grenze`), die Frage bleibt offen. Abgefragt (Issue #326, Stand 10. 12. 2026): ris.py ASVG § 260, § 264, § 265, § 266; ErläutRV 592 d.B. gelesen; keine Rechtsprechung (das Standardprodukt gilt erst ab 2028).

## Nicht modelliert

* Z 3 bis 5 und 7 von § 12b Abs 1 (Rechnungsparameter der Pensionskassen-Rechnungsparameterverordnung, Abschläge bei Selektionseffekten, Sterbetafel, höchstzulässige Verwaltungskosten nach der Verordnung der FMA nach Abs 3), die Verordnung der FMA zu § 19c Abs 2 (Mindestinhalt des Informationsblatts) und die Höhe der Übertragung.
* Die Anwartschaft nach dem Landarbeitsgesetz 2021 (§ 95 Abs 5 LAG, siehe § 12b Abs 4), die Weiterverwendung der Waisenanteile und die Pflichten der BV-Kasse beim Übertragen (BMSVG), die bis 2027 schon geltende Überweisung der Abfertigung an eine Pensionskasse, bei der der Anwartschaftsberechtigte bereits Berechtigter ist (§ 17 Abs 1 Z 4 lit b BMSVG, bleibt unberührt), die Kostenfreiheit im Einzelnen und die Voraussetzung der Beendigung des Arbeitsverhältnisses (§ 14 BMSVG, siehe `BMSVG.Abfertigung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12b, 19c PKG und § 17 Abs 4 BMSVG, nur Fassung ab 1. 1. 2028 (Standardprodukt zur Übertragung von Vorsorgeansprüchen) | `vor_2028_nicht_in_kraft`, `pflicht_ab_2028`, `anspruch_uebertragung_stichtag`, `beendigung_2027_verfuegung_2028`, `anspruchUebertragungW_offen_gdw`, `anspruchUebertragungW_monoton_exakt`, `standard_vollstaendig`, `abweichungen_beispiele`, `hinterbliebene_grenze`, `sollwert_spuev_zulaessig`, `verrentung_ueber_grenze`, `information_vollstaendig`, `anspruchUebertragungW_offen_eq_sichtBool`

namespace AustrianLawLean.PKG.Standardprodukt

open Grundlagen

/-- Der Tag, ab dem § 12b und § 19c PKG und § 17 Abs 4 BMSVG in der Fassung BGBl. I Nr. 88/2026 gelten
    (§ 51 Abs 47 PKG): 1. Jänner 2028. -/
def inKraftAb : Datum := ⟨2028, 1, 1⟩

/-- Was § 12b für eine Pensionskasse an einem Stichtag verlangt. -/
inductive Pflicht where
  /-- Vor dem 1. Jänner 2028: § 12b gibt es nicht. -/
  | nochNichtInKraft
  /-- Die Pensionskasse bietet ein Standardprodukt an (Abs 1). -/
  | fuehrtStandardprodukt
  /-- Die Pensionskasse bietet keines an und braucht einen Kooperationsvertrag mit einer überbetrieblichen
      Pensionskasse (Abs 4). -/
  | kooperationsvertragNoetig
  deriving DecidableEq, Repr

/-- § 12b Abs 1 und 4: Ab 1. 1. 2028 führt die Pensionskasse ein Standardprodukt oder braucht einen
    Kooperationsvertrag. -/
def pflicht (stichtag : Datum) (bietetStandardprodukt : Bool) : Pflicht :=
  if Datum.lt stichtag inKraftAb then .nochNichtInKraft
  else if bietetStandardprodukt then .fuehrtStandardprodukt
  else .kooperationsvertragNoetig

/-- Grenze beidseitig: Am 31. Dezember 2027 noch nicht in Kraft, am 1. Jänner 2028 schon. -/
theorem vor_2028_nicht_in_kraft :
    pflicht ⟨2027, 12, 31⟩ false = .nochNichtInKraft ∧ pflicht ⟨2028, 1, 1⟩ false = .kooperationsvertragNoetig := by decide

/-- Alle Ausgänge: nicht in Kraft, Standardprodukt, Kooperationsvertrag. -/
theorem pflicht_ab_2028 :
    pflicht ⟨2027, 12, 31⟩ true = .nochNichtInKraft ∧ pflicht ⟨2028, 1, 1⟩ true = .fuehrtStandardprodukt ∧
    pflicht ⟨2030, 6, 1⟩ false = .kooperationsvertragNoetig := by decide

/-- Woran § 17 Abs 4 BMSVG für die Fassung anknüpft: der Tag der Beendigung des Arbeitsverhältnisses oder der Tag der Verfügung
    (des Verlangens der Übertragung). Das Gesetz entscheidet das nicht (`## Rechtsprechung`). -/
inductive Anknuepfung where
  /-- „bei Beendigung des Arbeitsverhältnisses“ als der Tag der Beendigung. -/
  | beendigung
  /-- Maßgebend ist der Tag, an dem der Anwartschaftsberechtigte die Übertragung verlangt. -/
  | verfuegung
  deriving DecidableEq, Repr

/-- § 17 Abs 4 BMSVG (ab 1. 1. 2028) nach einer Anknüpfung: Hat der Anwartschaftsberechtigte einen Rechtsanspruch auf die
    kostenfreie Übertragung seiner Abfertigungsanwartschaft in ein Standardprodukt? Maßgebend ist der Tag der Beendigung
    oder der Verfügung, Ausnahmen: die Fälle des § 14 Abs 2 BMSVG (Parameter). -/
def anspruchNach (a : Anknuepfung) (beendigung verfuegung : Datum) (ausnahmeNachParagraph14Abs2 : Bool) : Bool :=
  Datum.le inKraftAb (match a with | .beendigung => beendigung | .verfuegung => verfuegung) && !ausnahmeNachParagraph14Abs2

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-- § 17 Abs 4 BMSVG (ab 1. 1. 2028): Hat der Anwartschaftsberechtigte einen Rechtsanspruch auf kostenfreie Übertragung seiner
    Abfertigungsanwartschaft in ein Standardprodukt? `anknuepfungVerfuegung`: Rechtsfrage, woran die Fassung anknüpft (`ja`: der
    Tag der Verfügung, `nein`: der Tag der Beendigung, `offen`: nicht entschieden; kein Standardwert). Feststehend schlägt offen:
    In den Fällen des § 14 Abs 2 BMSVG besteht der Anspruch nach jeder Anknüpfung nicht (`nein`); sonst ist das Ergebnis offen
    genau dann, wenn die Anknüpfung offen ist und die beiden Tage verschieden ausgehen (Beendigung vor, Verfügung ab 2028).
    Vorausgesetzt ist, dass die Verfügung nicht vor der Beendigung liegt (§ 17 Abs 1 BMSVG: „Nach Beendigung des Arbeitsverhältnisses“);
    bei einer solchen Eingabe wäre auch der Fall Beendigung ab 2028 und Verfügung davor offen. -/
def anspruchUebertragungW (anknuepfungVerfuegung : Wertung) (beendigung verfuegung : Datum)
    (ausnahmeNachParagraph14Abs2 : Bool) : Wertung :=
  if ausnahmeNachParagraph14Abs2 then .nein
  else match anknuepfungVerfuegung with
    | .ja => Wertung.ofBool (Datum.le inKraftAb verfuegung)
    | .nein => Wertung.ofBool (Datum.le inKraftAb beendigung)
    | .offen =>
      if Datum.le inKraftAb beendigung = Datum.le inKraftAb verfuegung then Wertung.ofBool (Datum.le inKraftAb beendigung)
      else .offen

/-- Ausgewiesen (entfaltet die Definition, kein Befund über das Gesetz). **Satz (wie bisher, wenn die Anknüpfung an die
    Beendigung entschieden ist):** Mit `nein` (Beendigung) ist das Ergebnis der Wertung genau das frühere „Anspruch ja oder
    nein“ (`anspruchNach .beendigung`); mit `ja` (Verfügung) genau `anspruchNach .verfuegung`. -/
theorem anspruchUebertragungW_entschieden (beendigung verfuegung : Datum) (ausnahme : Bool) :
    anspruchUebertragungW .nein beendigung verfuegung ausnahme = Wertung.ofBool (anspruchNach .beendigung beendigung verfuegung ausnahme) ∧
    anspruchUebertragungW .ja beendigung verfuegung ausnahme = Wertung.ofBool (anspruchNach .verfuegung beendigung verfuegung ausnahme) := by
  cases ausnahme <;> simp [anspruchUebertragungW, anspruchNach, Wertung.ofBool]

/-- **Satz (offen genau dann, wenn zwei Anknüpfungen verschieden ausgehen):** Das Ergebnis ist bei offener Anknüpfung genau
    dann offen, wenn kein Fall des § 14 Abs 2 BMSVG vorliegt und der Anspruch nach den beiden Anknüpfungen verschieden
    ausgeht. -/
theorem anspruchUebertragungW_offen_gdw (beendigung verfuegung : Datum) (ausnahme : Bool) :
    anspruchUebertragungW .offen beendigung verfuegung ausnahme = .offen ↔
      (ausnahme = false ∧ anspruchNach .beendigung beendigung verfuegung ausnahme ≠
        anspruchNach .verfuegung beendigung verfuegung ausnahme) := by
  cases ausnahme
  · cases hb : Datum.le inKraftAb beendigung <;> cases hv : Datum.le inKraftAb verfuegung <;>
      simp [anspruchUebertragungW, anspruchNach, hb, hv, Wertung.ofBool]
  · simp [anspruchUebertragungW]

/-- **Satz (Monotonie und Exaktheit in der Rechtsfrage):** Entscheidet man die Anknüpfung, ändert sich ein bereits
    entschiedenes Ergebnis nicht (`Monoton`), und ein offenes Ergebnis hängt wirklich an der Anknüpfung: Es gibt zwei
    Entscheidungen mit entschiedenen, verschiedenen Ergebnissen (`Exakt`). -/
theorem anspruchUebertragungW_monoton_exakt (beendigung verfuegung : Datum) (ausnahme : Bool) :
    Monoton (fun a : Wertung => anspruchUebertragungW a beendigung verfuegung ausnahme) ∧
    Exakt (fun a : Wertung => anspruchUebertragungW a beendigung verfuegung ausnahme) := by
  refine ⟨?_, ?_⟩
  · intro a a' h
    have h' : Wertung.Verfeinert a a' := h
    show Wertung.Verfeinert _ _
    cases ausnahme
    · cases hb : Datum.le inKraftAb beendigung <;> cases hv : Datum.le inKraftAb verfuegung <;>
        cases a <;> cases a' <;>
        simp_all [anspruchUebertragungW, Wertung.Verfeinert, Wertung.ofBool]
    · cases a <;> cases a' <;> simp_all [anspruchUebertragungW, Wertung.Verfeinert]
  · intro a ho
    have ho' : anspruchUebertragungW a beendigung verfuegung ausnahme = .offen := Classical.byContradiction ho
    have key : ausnahme = false ∧ a = .offen ∧ Datum.le inKraftAb beendigung ≠ Datum.le inKraftAb verfuegung := by
      cases ausnahme <;> cases a <;> cases hb : Datum.le inKraftAb beendigung <;>
        cases hv : Datum.le inKraftAb verfuegung <;> simp_all [anspruchUebertragungW, Wertung.ofBool]
    obtain ⟨h1, h2, h3⟩ := key
    subst h1
    subst h2
    refine ⟨.ja, .nein, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, ?_, ?_, ?_⟩ <;>
      cases hb : Datum.le inKraftAb beendigung <;> cases hv : Datum.le inKraftAb verfuegung <;>
      simp_all [anspruchUebertragungW, Wertung.ofBool, Verfeinerbar.Entschieden, Verfeinerbar.Verfeinert,
        Wertung.Verfeinert]

/-- Der Anspruch nach beiden Anknüpfungen (Paket I): erste die Beendigung, zweite die Verfügung (`anspruchNach`). Dieselbe Frage
    wie `anspruchUebertragungW`, als Ergebnis `Lesartergebnis` (`Grundlagen.Lesarten`). -/
def anspruchUebertragungLesarten (beendigung verfuegung : Datum) (ausnahme : Bool) : Lesarten.Lesartergebnis Bool :=
  Lesarten.vergleich (anspruchNach .beendigung beendigung verfuegung ausnahme) (anspruchNach .verfuegung beendigung verfuegung ausnahme)

/-- **Satz (die vorhandene Sicht ist das Muster):** `anspruchUebertragungW` bei offener Anknüpfung ist genau die Sicht `Lesarten.sichtBool`
    auf die beiden Anknüpfungen. Eine eigene Sicht in `PKG` ist damit nicht nötig; der Wertungs-Parameter von `anspruchUebertragungW` bleibt
    die Eingabe für Aufrufer, die eine Anknüpfung wählen. -/
theorem anspruchUebertragungW_offen_eq_sichtBool (beendigung verfuegung : Datum) (ausnahme : Bool) :
    anspruchUebertragungW .offen beendigung verfuegung ausnahme =
      Lesarten.sichtBool (anspruchNach .beendigung beendigung verfuegung ausnahme)
        (anspruchNach .verfuegung beendigung verfuegung ausnahme) := by
  cases ausnahme
  · cases hb : Datum.le inKraftAb beendigung <;> cases hv : Datum.le inKraftAb verfuegung <;>
      simp [anspruchUebertragungW, anspruchNach, Lesarten.sichtBool, Lesarten.zusammen, hb, hv, Wertung.ofBool]
  · simp [anspruchUebertragungW, anspruchNach, Lesarten.sichtBool, Lesarten.zusammen, Wertung.ofBool]


/-- Beispiele zu `anspruchUebertragungLesarten`, jeder Ausgang: Beendigung 15. 12. 2027 und Verfügung 10. 2. 2028 hängen von der Anknüpfung ab
    (kein Anspruch nach der Beendigung, Anspruch nach der Verfügung); beide 2028 sind einig `true`, beide 2027 einig `false`, und im Fall des § 14 Abs 2 BMSVG
    ist es nach beiden Anknüpfungen `false`. -/
theorem anspruchUebertragungLesarten_beispiele :
    anspruchUebertragungLesarten ⟨2027, 12, 15⟩ ⟨2028, 2, 10⟩ false = .abhaengig false true ∧
    anspruchUebertragungLesarten ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ false = .einig true ∧
    anspruchUebertragungLesarten ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ false = .einig false ∧
    anspruchUebertragungLesarten ⟨2028, 1, 1⟩ ⟨2028, 3, 1⟩ true = .einig false := by
  decide

/-- Grenze beidseitig: Beendigung und Verfügung am 31. Dezember 2027: nach jeder Anknüpfung kein Anspruch nach dem neuen
    Absatz; Beendigung und Verfügung am 1. Jänner 2028: Anspruch, außer in den Fällen des § 14 Abs 2 BMSVG. -/
theorem anspruch_uebertragung_stichtag :
    anspruchUebertragungW .offen ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ false = .nein ∧
    anspruchUebertragungW .offen ⟨2028, 1, 1⟩ ⟨2028, 1, 1⟩ false = .ja ∧
    anspruchUebertragungW .offen ⟨2028, 1, 1⟩ ⟨2028, 1, 1⟩ true = .nein := by decide

/-- Issue #323 und #179, Beispiel (alle Ausgänge): Beendigung am 15. Dezember 2027, die Verfügungsfrist (§ 17 Abs 2 BMSVG,
    sechs Monate) liefe bis 15. Juni 2028, Verlangen der Übertragung am 10. Februar 2028. Nach der Anknüpfung an die
    Beendigung besteht kein Anspruch nach Abs 4, nach der an die Verfügung besteht er; das Ergebnis ist **offen**. Bei
    Beendigung am 15. Jänner 2028 besteht er nach jeder Anknüpfung; verlangt der Anwartschaftsberechtigte die Übertragung
    schon am 20. Dezember 2027, besteht er nach keiner. In den Fällen des § 14 Abs 2 BMSVG besteht er auch bei offener
    Anknüpfung nicht (feststehend schlägt offen). -/
theorem beendigung_2027_verfuegung_2028 :
    anspruchUebertragungW .offen ⟨2027, 12, 15⟩ ⟨2028, 2, 10⟩ false = .offen ∧
    anspruchUebertragungW .nein ⟨2027, 12, 15⟩ ⟨2028, 2, 10⟩ false = .nein ∧
    anspruchUebertragungW .ja ⟨2027, 12, 15⟩ ⟨2028, 2, 10⟩ false = .ja ∧
    anspruchUebertragungW .offen ⟨2028, 1, 15⟩ ⟨2028, 2, 10⟩ false = .ja ∧
    anspruchUebertragungW .offen ⟨2027, 12, 15⟩ ⟨2027, 12, 20⟩ false = .nein ∧
    anspruchUebertragungW .offen ⟨2027, 12, 15⟩ ⟨2028, 2, 10⟩ true = .nein := by decide

/-! ## Bedingungen des Standardprodukts (§ 12b Abs 1) -/

/-- Die Eigenschaften eines Produkts, soweit § 12b Abs 1 Zahlen oder Ja-Nein-Antworten verlangt. -/
structure Produkt where
  /-- Gewährt das Produkt Invaliditätsversorgung? -/
  invaliditaetsversorgung : Bool
  /-- Pauschalierter Satz für Ehegatten und eingetragene Partner in vH der (fiktiven) Pensionsleistung. -/
  ehegattenSatzVH : Nat
  /-- Summe aller Hinterbliebenenleistungen in vH der (fiktiven) Pensionsleistung. -/
  hinterbliebeneGesamtVH : Nat
  /-- Wird die Schwankungsrückstellung individuell geführt? -/
  schwankungIndividuell : Bool
  /-- Dotierung der Schwankungsrückstellung bei Übertragung in vH. -/
  dotierungVH : Nat
  /-- Sollwert der Schwankungsrückstellung in vH. -/
  sollwertVH : Nat
  /-- Gibt es die Mindestertragsgarantie? -/
  mindestertragsgarantie : Bool
  /-- Gibt es Eigenbeiträge? -/
  eigenbeitraege : Bool
  deriving DecidableEq, Repr

/-- Eine Bedingung von § 12b Abs 1, die das Modell prüft. -/
inductive Bedingung where
  /-- Z 1: keine Invaliditätsversorgung. -/
  | keineInvaliditaetsversorgung
  /-- Z 2: Satz von 40 vH für Ehegatten und eingetragene Partner. -/
  | ehegattenSatz40
  /-- Z 2: insgesamt höchstens 100 vH. -/
  | hinterbliebeneHoechstens100
  /-- Z 6: Schwankungsrückstellung individuell. -/
  | schwankungIndividuell
  /-- Z 6: Dotierung bei Übertragung 5 vH. -/
  | dotierung5
  /-- Z 6: Sollwert 10 vH. -/
  | sollwert10
  /-- Z 8: keine Mindestertragsgarantie. -/
  | keineMindestertragsgarantie
  /-- Z 8: keine Eigenbeiträge. -/
  | keineEigenbeitraege
  deriving DecidableEq, Repr

/-- § 12b Abs 1 Z 1, 2, 6, 8: Welche der geprüften Bedingungen das Produkt verletzt. -/
def abweichungen (p : Produkt) : List Bedingung :=
  (if p.invaliditaetsversorgung then [Bedingung.keineInvaliditaetsversorgung] else []) ++
  (if p.ehegattenSatzVH ≠ 40 then [Bedingung.ehegattenSatz40] else []) ++
  (if 100 < p.hinterbliebeneGesamtVH then [Bedingung.hinterbliebeneHoechstens100] else []) ++
  (if !p.schwankungIndividuell then [Bedingung.schwankungIndividuell] else []) ++
  (if p.dotierungVH ≠ 5 then [Bedingung.dotierung5] else []) ++
  (if p.sollwertVH ≠ 10 then [Bedingung.sollwert10] else []) ++
  (if p.mindestertragsgarantie then [Bedingung.keineMindestertragsgarantie] else []) ++
  (if p.eigenbeitraege then [Bedingung.keineEigenbeitraege] else [])

/-- Erfüllt das Produkt die geprüften Bedingungen? (Z 3 bis 5 und 7 sind nicht modelliert.) -/
def erfuelltGeprueftes (p : Produkt) : Bool := (abweichungen p).isEmpty

/-- Ein Produkt, das alle geprüften Bedingungen erfüllt. -/
def standard : Produkt := ⟨false, 40, 100, true, 5, 10, false, false⟩

/-- Nicht leer: Das Standardprodukt erfüllt die geprüften Bedingungen. -/
theorem standard_vollstaendig : erfuelltGeprueftes standard = true := by decide

/-- Jede einzelne Abweichung wird genannt (Z 1, 2, 6, 8). -/
theorem abweichungen_beispiele :
    abweichungen { standard with invaliditaetsversorgung := true } = [Bedingung.keineInvaliditaetsversorgung] ∧
    abweichungen { standard with ehegattenSatzVH := 41 } = [Bedingung.ehegattenSatz40] ∧
    abweichungen { standard with hinterbliebeneGesamtVH := 101 } = [Bedingung.hinterbliebeneHoechstens100] ∧
    abweichungen { standard with schwankungIndividuell := false } = [Bedingung.schwankungIndividuell] ∧
    abweichungen { standard with dotierungVH := 6 } = [Bedingung.dotierung5] ∧
    abweichungen { standard with sollwertVH := 11 } = [Bedingung.sollwert10] ∧
    abweichungen { standard with mindestertragsgarantie := true } = [Bedingung.keineMindestertragsgarantie] ∧
    abweichungen { standard with eigenbeitraege := true } = [Bedingung.keineEigenbeitraege] := by decide

/-- Grenze beidseitig: Insgesamt 100 vH Hinterbliebenenleistungen sind zulässig, 101 nicht (der Satz für Ehegatten
    steht daneben auf genau 40 vH). -/
theorem hinterbliebene_grenze :
    erfuelltGeprueftes { standard with hinterbliebeneGesamtVH := 100 } = true ∧
    erfuelltGeprueftes { standard with hinterbliebeneGesamtVH := 101 } = false := by decide

/-- Der Sollwert von 10 vH (Z 6) ist für jedes Vermögen, das durch zehn teilbar ist, ein zulässiger Sollwert nach § 24
    Abs 4 (untere Grenze: 10 vH). Das Vermögen in Cent ist `10 · k`, der Sollwert `k`. -/
theorem sollwert_spuev_zulaessig (k : Nat) : Ertrag.sollwertZulaessig k (10 * k) = true := by
  unfold Ertrag.sollwertZulaessig
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel zum Satz: Bei einem Vermögen von 1 000 000,00 Euro (100 000 000 Cent) ist der Sollwert 10 vH
    (10 000 000 Cent) zulässig; ein Cent weniger nicht. -/
theorem sollwert_spuev_beispiel :
    Ertrag.sollwertZulaessig 10000000 100000000 = true ∧ Ertrag.sollwertZulaessig 9999999 100000000 = false := by decide

/-! ## Verrentung über der Abfindungsgrenze -/

/-- § 19c Abs 1: Für Anwartschaften über der Abfindungsgrenze ist eine verpflichtende Verrentung zum Pensionsantritt
    vorgesehen: Die Abfindung ist unzulässig, wenn der Barwert die Grenze übersteigt (Fassung ab 2028, Eigenbeiträge
    sind im Standardprodukt ausgeschlossen, also nur Arbeitgeberbeiträge). -/
theorem verrentung_ueber_grenze :
    Abfindung.abfindung2028 Abfindung.grenze2028 false ⟨2000001, 0⟩ false false = .unzulaessig ∧
    Abfindung.abfindung2028 Abfindung.grenze2028 false ⟨2000000, 0⟩ false false = .zulaessigBarwertGrenze := by decide

/-! ## Information vor der Übertragung (§ 19c Abs 1) -/

/-- Was die Pensionskasse vor einer Übertragung zur Verfügung stellen muss (§ 19c Abs 1). -/
inductive Information where
  /-- Unterschiede zum betrieblichen Vorsorgekassengeschäft. -/
  | unterschiedVorsorgekasse
  /-- Nach Übertragung kein Anspruch auf Abfertigung mehr. -/
  | keinAbfertigungsanspruch
  /-- Die Kapitalgarantie entfällt. -/
  | kapitalgarantieEntfaellt
  /-- Für Anwartschaften über der Abfindungsgrenze ist die Verrentung verpflichtend. -/
  | verrentungUeberAbfindungsgrenze
  /-- Das standardisierte Informationsblatt. -/
  | informationsblatt
  /-- Die individualisierte Prognose nach § 19 Abs 3 Z 8. -/
  | prognose
  deriving DecidableEq, Repr

/-- § 19c Abs 1: Die sechs Bestandteile der Information vor der Übertragung. -/
def pflichtinformationen : List Information :=
  [.unterschiedVorsorgekasse, .keinAbfertigungsanspruch, .kapitalgarantieEntfaellt, .verrentungUeberAbfindungsgrenze,
   .informationsblatt, .prognose]

/-- Welche Bestandteile fehlen noch. -/
def fehlend (gegeben : List Information) : List Information :=
  pflichtinformationen.filter fun i => !(gegeben.contains i)

/-- Nichts fehlt, wenn alle sechs gegeben sind; ohne Prognose und Informationsblatt fehlen genau diese. -/
theorem information_vollstaendig :
    fehlend pflichtinformationen = [] ∧
    fehlend [.unterschiedVorsorgekasse, .keinAbfertigungsanspruch, .kapitalgarantieEntfaellt, .verrentungUeberAbfindungsgrenze] =
      [.informationsblatt, .prognose] ∧ (fehlend []).length = 6 := by decide

end AustrianLawLean.PKG.Standardprodukt
