import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Arbeitslosenversicherung für arbeitende Strafgefangene (§ 66a AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 5 § 66a (`NOR40210717`).

Zitate:
* **Art. 5 § 66a AlVG:**
  * Art 5 § 66a Abs 1: „Personen, die sich auf Grund eines gerichtlichen Urteils in Strafhaft oder in einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme nach den §§ 21 Abs. 2, 22 und 23 des Strafgesetzbuches befinden und ihrer Arbeitspflicht gemäß § 44 des Strafvollzugsgesetzes, BGBl. Nr. 144/1969, in der jeweils geltenden Fassung nachkommen, sind nach Maßgabe der folgenden Bestimmungen für den Fall der Arbeitslosigkeit versichert.“
  * Art 5 § 66a Abs 2 Satz 1: „Die Versicherungspflicht beginnt mit dem Tag, an dem der Strafgefangene oder Untergebrachte seiner Arbeitspflicht nachkommt, und endet mit dem Tag, an dem er seiner Arbeitspflicht letztmalig nachkommt.“
  * Art 5 § 66a Abs 2 Satz 2: „Die Arbeitspflicht gilt insbesondere auch dann als erfüllt, wenn der Strafgefangene oder Untergebrachte wegen des Besuches eines Lehrganges zur Berufsausbildung oder -fortbildung oder wegen Krankheit nicht gearbeitet hat.“
  * Art 5 § 66a Abs 3 Satz 1: „Als Bemessungsgrundlage gemäß § 21 gilt die nach Abs. 5 versicherte Arbeitsvergütung.“
  * Art 5 § 66a Abs 3 Satz 2: „Wenn jedoch die Anwartschaft auf Arbeitslosengeld ohne Heranziehung der Versicherungszeit nach Abs. 1 und 2 erfüllt wird, ist die Arbeitsvergütung bei der Bemessung des Arbeitslosengeldes außer Betracht zu lassen.“
  * Art 5 § 66a Abs 4 Satz 1: „Die Bestätigung gemäß § 46 Abs. 4 ist von der Justizanstalt auszustellen und hat die Dauer der Freiheitsstrafe, die Dauer der Arbeitslosenversicherungspflicht und die Höhe der Beitragsgrundlage zu enthalten.“
  * Art 5 § 66a Abs 4 Satz 2: „Die Justizanstalt ist zur Ausstellung dieser Bestätigung verpflichtet.“
  * Art 5 § 66a Abs 4 Satz 3: „Die näheren Bestimmungen hierüber erläßt die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit und Konsumentenschutz im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Verfassung, Reformen, Deregulierung und Justiz durch Verordnung.“
  * Art 5 § 66a Abs 5 Satz 1: „Als Beitragsgrundlage gemäß § 2 des Arbeitsmarktpolitikfinanzierungsgesetzes, BGBl. Nr. 315/1994 gilt die gemäß § 52 des Strafvollzugsgesetzes festgesetzte, um 25 vH erhöhte Arbeitsvergütung, die bei einer wöchentlichen Normalarbeitszeit nach dem Kollektivvertrag für die eisen- und metallerzeugende und -verarbeitende Industrie erzielt wird.“
  * Art 5 § 66a Abs 5 Satz 2: „Für versicherungspflichtige Zeiträume, in denen keine Arbeitsvergütung erzielt werden kann, ist als Beitragsgrundlage die letzte Beitragsgrundlage oder, wenn eine solche nicht vorliegt, die niedrigste mögliche Beitragsgrundlage heranzuziehen; für solche Zeiträume entrichtet der Bund (Bundesministerium für Verfassung, Reformen, Deregulierung und Justiz) den gesamten Beitrag.“
  * Art 5 § 66a Abs 6 Satz 1: „Für Strafgefangene sind die Beiträge zur Arbeitslosenversicherung an die Österreichische Gesundheitskasse zu entrichten.“
  * Art 5 § 66a Abs 6 Satz 2: „Hiebei ist der Bund (Bundesministerium für Verfassung, Reformen, Deregulierung und Justiz) einem Dienstgeber gleichzuhalten.“
  * Art 5 § 66a Abs 6 Satz 3: „Die Meldung zur Arbeitslosenversicherung und die Beitragsabfuhr wird durch Verordnung des Bundesministers für Arbeit und Soziales im Einvernehmen mit dem Bundesminister für Justiz geregelt.“
  * Art 5 § 66a Abs 7: „Bei Anwendung des § 69 (Rechtshilfe- und Auskunftspflicht) stehen die nach Abs. 1 und 2 der Arbeitslosenversicherungspflicht unterliegenden Personen den Arbeitnehmern und die Justizanstalten den Betriebsinhabern gleich.“
  * Art 5 § 66a Abs 8 Satz 1: „Die Versicherungspflicht gemäß Abs. 2 besteht nicht, soweit die Strafgefangenen oder Untergebrachten als Dienstnehmer gemäß § 1 Abs. 2 lit. e von der Versicherungspflicht gemäß § 1 Abs. 1 ausgenommen wären.“
  * Art 5 § 66a Abs 8 Satz 2: „In diesem Fall ist § 14 Abs. 4 lit. f mit der Maßgabe, dass an die Stelle der Zeiten einer krankenversicherungspflichtigen Erwerbstätigkeit die Zeiten der Erfüllung der Arbeitspflicht treten, anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §66a“, mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: 1 Treffer, gelesen:
* OGH RS0121168 (ECLI:AT:OGH0002:2006:RS0121168, 10Ob53/06a; 2010-03-02): »Kommt ein in Österreich inhaftierter Strafgefangener seiner Arbeitspflicht (§ 44 StVG) nach, ist er gemäß § 66a AlVG im System der sozialen Sicherheit gegen Arbeitslosigkeit versichert« (das Modell bildet das ab: `pflichtversichert`; die Folgerung für den Unterhaltsvorschuss und die Verordnung 1408/71 ist nicht Gegenstand).
VwGH, Abfrage „AlVG 1977 §66a“ (5 Treffer), alle gelesen:
* VwGH 2009/08/0129 (ECLI:AT:VWGH:2010:2009080129.X01): »auch ausländische Strafgefangene, die nicht Staatsangehörige eines EWR-Staates sind« seien »während ihrer Arbeitsleistung in der Strafhaft arbeitslosenversichert und daher beitragspflichtig«. Das Modell hat deshalb keine Eingabe für die Staatsangehörigkeit (`pflichtversichert`).
* VwGH 2007/08/0032 (ECLI:AT:VWGH:2009:2007080032.X01): Der Gesetzgeber sei »keineswegs verhalten«, eine Ausnahmeregelung von der Arbeitslosenversicherungspflicht für Bezieher einer Invaliditätspension vorzusehen; § 66a in Verbindung mit § 44 Abs 1 StVG stelle darauf ab, dass nur arbeitsfähige Strafgefangene durch ihre Arbeit versicherungspflichtig sind (das Modell hat deshalb keine Eingabe für den Pensionsbezug).
* VwGH 2001/08/0099 (ECLI:AT:VWGH:2004:2001080099.X01): § 66a treffe für die Behörde erster Rechtsstufe eine Sonderregelung, nicht aber für den Instanzenzug; Zuständigkeitsfragen sind nicht Gegenstand des Modells.
* VwGH Ro 2016/08/0002 (ECLI:AT:VWGH:2016:RO2016080002.J02): Die Tätigkeit von Strafgefangenen sei sozialversicherungsrechtlich vielfach den Dienstverhältnissen gleichgestellt (»vgl. z.B. die Arbeitslosenversicherungspflicht für Strafgefangene nach § 66a AlVG«); eine Auslegungsregel zu § 66a selbst enthält der Rechtssatz nicht (nicht übernommen).
* VwGH 2004/08/0271 (ECLI:AT:VWGH:2006:2004080271.X01): Beschäftigung als Strafgefangener nach § 44 StVG sei keine ordnungsgemäße Beschäftigung im Sinn des Assoziationsratsbeschlusses 1/80 (Aufenthaltsrecht türkischer Staatsangehöriger; nicht einschlägig, nicht übernommen).
Der VfGH wurde nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„Insbesondere“ in Abs 2 Satz 2:** Die Arbeitspflicht gilt „insbesondere“ bei Lehrgang und Krankheit als erfüllt; ob sie auch aus anderen Gründen als erfüllt gilt, sagt der Satz nicht. Das Modell lässt andere Gründe offen (`arbeitspflichtErfuellt`).
* **Rundung der Erhöhung (Abs 5 Satz 1):** „Um 25 vH erhöht“ nennt keine Rundung; das Modell gibt die erhöhte Grundlage als Bruch (`beitragsgrundlageErhoeht`).
* **Beitrag mit Arbeitsvergütung:** § 66a sagt nur, dass der Bund einem Dienstgeber gleichzuhalten ist (Abs 6 Satz 2); wer welchen Teil trägt, folgt aus anderen Vorschriften. Das Modell führt nur den Fall ohne Vergütung, in dem der Bund den gesamten Beitrag zahlt (Abs 5 Satz 2).

## Befunde

* **Versicherung (`pflichtversichert_beispiele`):** Versichert ist, wer in Strafhaft oder in einer Maßnahme ist, der Arbeitspflicht nachkommt (auch bei Lehrgang oder Krankheit) und nicht nach § 1 Abs 2 lit e ausgenommen wäre; Staatsangehörigkeit und Invaliditätspension ändern daran nichts.
* **Dauer (`versichert_am_grenzen`):** Die Pflicht beginnt am Tag, an dem die Arbeitspflicht erstmals erfüllt wird, und endet am Tag der letztmaligen Erfüllung; beide Tage zählen.
* **Bemessung (`bemessung_beispiele`):** Erfüllt der Gefangene die Anwartschaft ohne die Haftzeiten, bleibt die Arbeitsvergütung bei der Bemessung außer Betracht.
* **Beitragsgrundlage (`erhoehung_25_vh`, `beitragsgrundlage_ohne_verguetung_beispiele`, `bund_traegt_beispiele`):** 25 vH Zuschlag auf die Vergütung (Bruch 5/4); ohne Vergütung die letzte, sonst die niedrigste mögliche Beitragsgrundlage; der Bund zahlt dann den gesamten Beitrag.
* **Bestätigung (`bestaetigung_beispiele`):** Die Bestätigung der Justizanstalt braucht alle drei Angaben.

**Annahmen:** (1) Haft, Maßnahme und tatsächliche Arbeit sind Tatsachen des Aufrufers. (2) Die Wertungen zur Arbeitspflicht aus sonstigem Grund und zur Ausnahme nach § 1 Abs 2 lit e sind Eingaben ohne Voreinstellung; § 1 ist nicht Teil dieses Moduls. (3) Beträge in Cent. (4) „Beitragsgrundlage“ meint hier die Grundlage nach § 2 Arbeitsmarktpolitik-Finanzierungsgesetz.

## Mutationstest

`tools/mutiere.py`, 37 Mutanten, 35 gültig, 35 getötet, 0 überlebt, 2 ungültig (die neuen Abschnitte `beitragsEmpfaenger` und `zeitFuerAnwartschaft`, nach der Zweitlesung ohne `some false`, sind mit gemessen). Gemeldet wurden zwei Sätze ohne brechenden Mutanten (`arbeitspflicht_monoton`, `beitragsgrundlage_ohne_verguetung_beispiele`) und eine Definition ohne gültigen Mutanten (`beitragsgrundlageOhneVerguetung`). Handmutanten (mit `lake env lean` geprüft, alle getötet):
* `beitragsgrundlageOhneVerguetung`: `letzte.getD niedrigste` durch `niedrigste` und durch `letzte.getD 0` ersetzt: bricht `beitragsgrundlage_ohne_verguetung_beispiele`.
* `arbeitspflichtErfuellt`: Zweig `sonstigerGrund` mit `offen` auf `ja` abgebildet (nicht monoton): bricht `arbeitspflicht_monoton` und `arbeitspflicht_beispiele`.

## Nicht modelliert

* @nicht-modelliert art5p66a/abs4/satz3: Verordnungsermächtigung (die näheren Bestimmungen erlässt der zuständige Bundesminister im Einvernehmen mit dem Justizminister durch Verordnung); keine Rechenregel.
* @nicht-modelliert art5p66a/abs6/satz3: Verordnungsermächtigung für Meldung und Beitragsabfuhr; keine Rechenregel.
* @nicht-modelliert art5p66a/abs7: Gleichstellung der Strafgefangenen mit Arbeitnehmern und der Justizanstalten mit Betriebsinhabern bei der Anwendung von § 69 (Rechtshilfe- und Auskunftspflicht); wirkt nur in § 69, dort ist die Pflicht beschrieben (siehe `AustrianLawLean.AlVG.Sonderregeln67bis70`).
* Zu Abs 6 Satz 1 (Adressat der Beitragszahlung) und Abs 8 Satz 2 (Maßgabe zu § 14 Abs 4 lit f) siehe `beitragsEmpfaenger` und `zeitFuerAnwartschaft`; die Zuständigkeit nach der Rechtsprechung (VwGH 2001/08/0099) ist nicht abgefragt.
* Die Höhe der Arbeitsvergütung nach § 52 StVG und des Kollektivvertrags für die eisen- und metallerzeugende Industrie (Parameter), die Zuständigkeit für Meldung und Beitragseinhebung, der Inhalt von § 1 Abs 2 lit e, § 21 und § 46 Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66a AlVG (Strafgefangene), OGH RS0121168, VwGH 2009/08/0129, Ro 2016/08/0002 | `arbeitspflicht_beispiele`, `arbeitspflicht_monoton`, `pflichtversichert_beispiele`, `pflichtversichert_mono`, `versichert_am_grenzen`, `bemessung_beispiele`

namespace AustrianLawLean.AlVG.Strafgefangene66a

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Abs 1, 2 und 8: Versicherungspflicht -/

/-- Wie der Strafgefangene seiner Arbeitspflicht an einem Tag nachkommt. -/
inductive Arbeitslage where
  /-- Er arbeitet. -/
  | arbeitet
  /-- Er hat nicht gearbeitet, weil er einen Lehrgang zur Berufsausbildung oder -fortbildung besucht hat. -/
  | lehrgang
  /-- Er hat wegen Krankheit nicht gearbeitet. -/
  | krankheit
  /-- Er hat aus einem anderen Grund nicht gearbeitet; ob die Arbeitspflicht als erfüllt gilt, ist eine Wertung. -/
  | sonstigerGrund
  deriving DecidableEq, Repr

/-- § 66a Abs 2 Satz 2 AlVG: Die Arbeitspflicht gilt insbesondere auch dann als erfüllt, wenn der Strafgefangene oder Untergebrachte wegen des Besuches eines
    Lehrganges zur Berufsausbildung oder -fortbildung oder wegen Krankheit nicht gearbeitet hat. Bei Arbeit, Lehrgang und Krankheit `ja`; bei einem
    sonstigen Grund die Wertung `sonstigerGrundErfuellt` (der Satz sagt „insbesondere“).
    @key art5p66a/abs2/satz2 -/
def arbeitspflichtErfuellt (l : Arbeitslage) (sonstigerGrundErfuellt : Wertung) : Wertung :=
  match l with
  | .arbeitet => .ja
  | .lehrgang => .ja
  | .krankheit => .ja
  | .sonstigerGrund => sonstigerGrundErfuellt

/-- **Satz (Beispiele, alle Ausgänge):** Arbeit, Lehrgang und Krankheit erfüllen die Arbeitspflicht; ein sonstiger Grund folgt der Wertung. -/
theorem arbeitspflicht_beispiele :
    arbeitspflichtErfuellt .arbeitet .nein = .ja ∧ arbeitspflichtErfuellt .lehrgang .nein = .ja ∧
    arbeitspflichtErfuellt .krankheit .nein = .ja ∧ arbeitspflichtErfuellt .sonstigerGrund .ja = .ja ∧
    arbeitspflichtErfuellt .sonstigerGrund .nein = .nein ∧ arbeitspflichtErfuellt .sonstigerGrund .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man die Wertung zum sonstigen Grund, verfeinert sich das Ergebnis. -/
theorem arbeitspflicht_monoton (l : Arbeitslage) : Monoton (fun w : Wertung => arbeitspflichtErfuellt l w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show arbeitspflichtErfuellt l a = .offen ∨ arbeitspflichtErfuellt l a = arbeitspflichtErfuellt l a'
  rcases h' with rfl | rfl
  · cases l <;> simp [arbeitspflichtErfuellt]
  · exact Or.inr rfl

/-- § 66a Abs 1 und Abs 8 Satz 1 AlVG: Personen, die sich auf Grund eines gerichtlichen Urteils in Strafhaft oder in einer mit Freiheitsentziehung verbundenen
    vorbeugenden Maßnahme nach den §§ 21 Abs 2, 22 und 23 StGB befinden (`inHaft`) und ihrer Arbeitspflicht nachkommen (`arbeitspflicht`), sind für den Fall der
    Arbeitslosigkeit versichert, nicht aber, soweit sie als Dienstnehmer nach § 1 Abs 2 lit e von der Versicherungspflicht ausgenommen wären
    (`ausgenommenLitE`, Wertung). Staatsangehörigkeit und Bezug einer Invaliditätspension sind unerheblich (VwGH 2009/08/0129, 2007/08/0032) und deshalb keine
    Eingaben. `ja`: versichert; `nein`: nicht versichert; `offen`: von den Wertungen abhängig.
    @key art5p66a/abs1
    @key art5p66a/abs8/satz1 -/
def pflichtversichert (inHaft : Bool) (arbeitspflicht ausgenommenLitE : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool inHaft) (Wertung.und arbeitspflicht (Wertung.nicht ausgenommenLitE))

/-- **Satz (Beispiele, alle Ausgänge):** Haft, erfüllte Arbeitspflicht und keine Ausnahme: versichert; ohne Haft nicht; ohne erfüllte Arbeitspflicht nicht;
    bei einer Ausnahme nach lit e nicht; ist die Wertung offen und nichts anderes fehlt, bleibt es offen; ein feststehender Mangel schlägt offene Wertungen. -/
theorem pflichtversichert_beispiele :
    pflichtversichert true .ja .nein = .ja ∧ pflichtversichert false .ja .nein = .nein ∧
    pflichtversichert true .nein .nein = .nein ∧ pflichtversichert true .ja .ja = .nein ∧
    pflichtversichert true .offen .nein = .offen ∧ pflichtversichert true .ja .offen = .offen ∧
    pflichtversichert false .offen .offen = .nein := by
  decide

/-- **Satz (Monotonie):** Entscheidet man eine der beiden Wertungen, verfeinert sich das Ergebnis. -/
theorem pflichtversichert_mono {a a' e e' : Wertung} (h : Bool) (ha : Wertung.Verfeinert a a') (he : Wertung.Verfeinert e e') :
    Wertung.Verfeinert (pflichtversichert h a e) (pflichtversichert h a' e') :=
  Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono ha (Wertung.nicht_mono he))

/-- § 66a Abs 2 Satz 1 AlVG: Die Versicherungspflicht beginnt mit dem Tag, an dem der Strafgefangene oder Untergebrachte seiner Arbeitspflicht nachkommt, und
    endet mit dem Tag, an dem er seiner Arbeitspflicht letztmalig nachkommt; beide Tage gehören dazu.
    @key art5p66a/abs2/satz1 -/
def versichertAm (erstmals letztmals tag : Datum) : Bool := Datum.le erstmals tag && Datum.le tag letztmals

/-- **Satz (Grenzfälle beidseitig):** Der erste und der letzte Tag gehören zur Versicherungspflicht, der Tag davor und der Tag danach nicht. -/
theorem versichert_am_grenzen :
    versichertAm ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 2, 28⟩ = false ∧ versichertAm ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ = true ∧
    versichertAm ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = true ∧ versichertAm ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ = false := by
  decide

/-! ## Abs 3 bis 5: Bemessung und Beitragsgrundlage -/

/-- Die Arbeitsvergütung bei der Bemessung des Arbeitslosengeldes. -/
inductive Bemessung where
  /-- Die Arbeitsvergütung bleibt außer Betracht. -/
  | ausserBetracht
  /-- Die Arbeitsvergütung (in Cent, die versicherte Beitragsgrundlage) ist Bemessungsgrundlage nach § 21. -/
  | grundlage (cent : Nat)
  deriving DecidableEq, Repr

/-- § 66a Abs 3 AlVG: Als Bemessungsgrundlage nach § 21 gilt die nach Abs 5 versicherte Arbeitsvergütung (Satz 1); wird die Anwartschaft ohne Heranziehung der
    Versicherungszeit nach Abs 1 und 2 erfüllt, ist die Arbeitsvergütung bei der Bemessung außer Betracht zu lassen (Satz 2).
    @key art5p66a/abs3/satz1
    @key art5p66a/abs3/satz2 -/
def bemessung (anwartschaftOhneHaftzeiten : Bool) (versicherteVerguetung : Nat) : Bemessung :=
  if anwartschaftOhneHaftzeiten then .ausserBetracht else .grundlage versicherteVerguetung

/-- **Satz (Beispiele, beidseitig):** Ohne die Haftzeiten erfüllte Anwartschaft: außer Betracht; sonst die versicherte Vergütung. -/
theorem bemessung_beispiele :
    bemessung true 120000 = .ausserBetracht ∧ bemessung false 120000 = .grundlage 120000 := by
  decide

/-- § 66a Abs 5 Satz 1 AlVG: Als Beitragsgrundlage gilt die nach § 52 StVG festgesetzte, um 25 vH erhöhte Arbeitsvergütung. Ergebnis als Bruch
    (Zähler, Nenner): fünf Viertel der Vergütung; eine Rundung nennt der Satz nicht.
    @key art5p66a/abs5/satz1 -/
def beitragsgrundlageErhoeht (verguetung : Nat) : Nat × Nat := (5 * verguetung, 4)

/-- **Satz (25 vH Zuschlag):** Der Bruch ist die Vergütung plus ein Viertel; 800 Cent ergeben 1000 Cent, 100 Cent ergeben 125 Cent. -/
theorem erhoehung_25_vh :
    beitragsgrundlageErhoeht 800 = (4000, 4) ∧ (beitragsgrundlageErhoeht 800).1 / (beitragsgrundlageErhoeht 800).2 = 1000 ∧
    (beitragsgrundlageErhoeht 100).1 / (beitragsgrundlageErhoeht 100).2 = 125 := by
  decide

/-- § 66a Abs 5 Satz 2 AlVG: Für versicherungspflichtige Zeiträume ohne Arbeitsvergütung ist die letzte Beitragsgrundlage heranzuziehen oder, wenn eine solche
    nicht vorliegt, die niedrigste mögliche.
    @key art5p66a/abs5/satz2 -/
def beitragsgrundlageOhneVerguetung (letzte : Option Nat) (niedrigste : Nat) : Nat := letzte.getD niedrigste

/-- **Satz (Beispiele, beidseitig):** Mit letzter Grundlage diese, ohne die niedrigste mögliche. -/
theorem beitragsgrundlage_ohne_verguetung_beispiele :
    beitragsgrundlageOhneVerguetung (some 90000) 53700 = 90000 ∧ beitragsgrundlageOhneVerguetung none 53700 = 53700 := by
  decide

/-- Was der Bund an Beiträgen trägt. -/
inductive BundTraegt where
  /-- Den gesamten Beitrag (Abs 5 Satz 2: Zeiträume ohne Arbeitsvergütung). -/
  | gesamtenBeitrag
  /-- Wie ein Dienstgeber (Abs 6 Satz 2); die Aufteilung folgt anderen Vorschriften. -/
  | wieEinDienstgeber
  deriving DecidableEq, Repr

/-- § 66a Abs 5 Satz 2 zweiter Halbsatz und Abs 6 Satz 2 AlVG: Für Zeiträume ohne Arbeitsvergütung entrichtet der Bund den gesamten Beitrag; sonst ist der Bund
    einem Dienstgeber gleichzuhalten.
    @key art5p66a/abs6/satz2 -/
def bundTraegt (verguetungErzielt : Bool) : BundTraegt := if verguetungErzielt then .wieEinDienstgeber else .gesamtenBeitrag

/-- **Satz (Beispiele, beidseitig):** Ohne Vergütung zahlt der Bund alles; mit Vergütung gilt er als Dienstgeber. -/
theorem bund_traegt_beispiele :
    bundTraegt false = .gesamtenBeitrag ∧ bundTraegt true = .wieEinDienstgeber := by
  decide

/-! ## Abs 4: Bestätigung der Justizanstalt -/

/-- Eine Bestätigung der Justizanstalt nach § 46 Abs 4 und ihre Angaben. -/
structure Bestaetigung where
  /-- Die Dauer der Freiheitsstrafe ist angegeben. -/
  dauerFreiheitsstrafe : Bool
  /-- Die Dauer der Arbeitslosenversicherungspflicht ist angegeben. -/
  dauerVersicherungspflicht : Bool
  /-- Die Höhe der Beitragsgrundlage ist angegeben. -/
  hoeheBeitragsgrundlage : Bool
  deriving DecidableEq, Repr

/-- § 66a Abs 4 Satz 1 AlVG: Die Bestätigung hat die Dauer der Freiheitsstrafe, die Dauer der Arbeitslosenversicherungspflicht und die Höhe der
    Beitragsgrundlage zu enthalten. Vollständig ist sie nur mit allen drei Angaben. Die Pflicht der Justizanstalt zur Ausstellung (Satz 2) ist
    die Pflicht, eine vollständige Bestätigung auszustellen.
    @key art5p66a/abs4/satz1
    @key art5p66a/abs4/satz2 -/
def vollstaendig (b : Bestaetigung) : Bool := b.dauerFreiheitsstrafe && b.dauerVersicherungspflicht && b.hoeheBeitragsgrundlage

/-- **Satz (Beispiele, beidseitig):** Mit allen drei Angaben vollständig; fehlt eine, nicht. -/
theorem bestaetigung_beispiele :
    vollstaendig ⟨true, true, true⟩ = true ∧ vollstaendig ⟨false, true, true⟩ = false ∧
    vollstaendig ⟨true, false, true⟩ = false ∧ vollstaendig ⟨true, true, false⟩ = false := by
  decide

/-! ## Abs 6 Satz 1 und Abs 8 Satz 2 -/

/-- Wer in Abs 6 Satz 1 betroffen ist. -/
inductive Person where
  /-- Strafgefangene. -/
  | strafgefangener
  /-- In einer Maßnahme Untergebrachte (Abs 6 Satz 1 nennt nur Strafgefangene). -/
  | untergebrachter
  /-- Andere Personen. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Empfänger der Beiträge. -/
inductive Beitragsempfaenger where
  /-- Die Österreichische Gesundheitskasse. -/
  | gesundheitskasse
  deriving DecidableEq, Repr

/-- § 66a Abs 6 Satz 1 AlVG: Für Strafgefangene sind die Beiträge zur Arbeitslosenversicherung an die Österreichische Gesundheitskasse zu entrichten; für Untergebrachte und andere Personen sagt der Satz nichts (`none`).
    @key art5p66a/abs6/satz1 -/
def beitragsEmpfaenger : Person → Option Beitragsempfaenger
  | .strafgefangener => some .gesundheitskasse
  | _ => none

/-- **Satz (Beispiele, alle Fälle):** Nur für Strafgefangene ist die Gesundheitskasse bestimmt. -/
theorem empfaenger_beispiele :
    beitragsEmpfaenger .strafgefangener = some .gesundheitskasse ∧ beitragsEmpfaenger .untergebrachter = none ∧ beitragsEmpfaenger .andere = none := by
  decide

/-- Die Arten von Zeiten, auf die § 14 Abs 4 lit f abstellt. -/
inductive Zeitart where
  /-- Zeiten einer krankenversicherungspflichtigen Erwerbstätigkeit. -/
  | krankenversicherungspflichtigeErwerbstaetigkeit
  /-- Zeiten der Erfüllung der Arbeitspflicht nach Abs 1. -/
  | erfuellungArbeitspflicht
  /-- Andere Zeiten. -/
  | andere
  deriving DecidableEq, Repr

/-- § 66a Abs 8 Satz 2 AlVG: Besteht die Versicherungspflicht nach Abs 2 nicht, weil die Strafgefangenen oder Untergebrachten als Dienstnehmer nach § 1 Abs 2 lit e ausgenommen wären (`satz1Fall`, Satz 1), ist § 14 Abs 4
    lit f mit der Maßgabe anzuwenden, dass an die Stelle der Zeiten einer krankenversicherungspflichtigen Erwerbstätigkeit die Zeiten der Erfüllung der Arbeitspflicht treten. `some true`: die Zeit der Arbeitspflicht zählt
    für lit f; `none`: die Maßgabe sagt nichts (Zeiten krankenversicherungspflichtiger Erwerbstätigkeit sind nur in lit f durch die Arbeitspflichtzeiten ersetzt; ob sie anderswo noch zählen, regelt der Satz nicht;
    ebenso andere Zeiten oder nicht der Fall des Satzes 1).
    @key art5p66a/abs8/satz2 -/
def zeitFuerAnwartschaft (satz1Fall : Bool) (z : Zeitart) : Option Bool :=
  if satz1Fall then
    match z with
    | .erfuellungArbeitspflicht => some true
    | .krankenversicherungspflichtigeErwerbstaetigkeit => none
    | .andere => none
  else none

/-- **Satz (Beispiele, alle Fälle):** Im Fall des Satzes 1 zählen die Zeiten der Arbeitspflicht für lit f; zu den Zeiten krankenversicherungspflichtiger Erwerbstätigkeit, anderen Zeiten und anderen Fällen sagt der Satz nichts. -/
theorem zeit_anwartschaft_beispiele :
    zeitFuerAnwartschaft true .erfuellungArbeitspflicht = some true ∧ zeitFuerAnwartschaft true .krankenversicherungspflichtigeErwerbstaetigkeit = none ∧
    zeitFuerAnwartschaft true .andere = none ∧ zeitFuerAnwartschaft false .erfuellungArbeitspflicht = none ∧
    zeitFuerAnwartschaft false .krankenversicherungspflichtigeErwerbstaetigkeit = none := by
  decide

end AustrianLawLean.AlVG.Strafgefangene66a
