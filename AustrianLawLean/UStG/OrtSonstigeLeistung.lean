import AustrianLawLean.UStG.Lieferung

/-!
# Sonstige Leistung: Gleichstellung und Leistungsort (§ 3a UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 3a (`NOR40263525`).

Zitate:
* **§ 3a UStG 1994:**
  * § 3a Abs 1 Satz 1: „Sonstige Leistungen sind Leistungen, die nicht in einer Lieferung bestehen.“
  * § 3a Abs 1 Satz 2: „Eine sonstige Leistung kann auch in einem Unterlassen oder im Dulden einer Handlung oder eines Zustandes bestehen.“
  * § 3a Abs 1a Satz 1: „Einer sonstigen Leistung gegen Entgelt werden gleichgestellt:“
  * § 3a Abs 1a Z 1 Satz 1: „Die Verwendung eines dem Unternehmen zugeordneten Gegenstandes, der zum vollen oder teilweisen Vorsteuerabzug berechtigt hat, durch den Unternehmer“
  * § 3a Abs 1a Z 1 Strich 1: „für Zwecke, die außerhalb des Unternehmens liegen,“
  * § 3a Abs 1a Z 1 Strich 2: „für den Bedarf seines Personals, sofern keine Aufmerksamkeiten vorliegen;“
  * § 3a Abs 1a Z 2 Satz 1: „die unentgeltliche Erbringung von anderen sonstigen Leistungen durch den Unternehmer“
  * § 3a Abs 1a Z 2 Strich 1: „für Zwecke, die außerhalb des Unternehmens liegen,“
  * § 3a Abs 1a Z 2 Strich 2: „für den Bedarf seines Personals, sofern keine Aufmerksamkeiten vorliegen. Z 1 gilt nicht für die Verwendung eines dem Unternehmen zugeordneten Grundstückes.“
  * § 3a Abs 2: „Ein tauschähnlicher Umsatz liegt vor, wenn das Entgelt für eine sonstige Leistung in einer Lieferung oder in einer sonstigen Leistung besteht.“
  * § 3a Abs 3: „Überläßt ein Unternehmer einem Auftraggeber, der ihm einen Stoff zur Herstellung eines Gegenstandes übergeben hat, an Stelle des herzustellenden Gegenstandes einen gleichartigen Gegenstand, wie er ihn in seinem Unternehmen aus solchem Stoff herzustellen pflegt, so gilt die Leistung des Unternehmers als sonstige Leistung (Werkleistung), wenn das Entgelt für die Leistung nach Art eines Werklohnes unabhängig vom Unterschied zwischen dem Marktpreis des empfangenen Stoffes und dem des überlassenen Gegenstandes berechnet wird.“
  * § 3a Abs 4 Satz 1: „Besorgt ein Unternehmer eine sonstige Leistung, so sind die für die besorgte Leistung geltenden Rechtsvorschriften auf die Besorgungsleistung entsprechend anzuwenden.“
  * § 3a Abs 4 Satz 2: „Ort der sonstigen Leistung“
  * § 3a Abs 5 Satz 1: „Für Zwecke der Anwendung der Abs. 6 bis 16 und Art. 3a gilt“
  * § 3a Abs 5 Z 1: „als Unternehmer ein Unternehmer gemäß § 2, wobei ein Unternehmer, der auch nicht steuerbare Umsätze bewirkt, in Bezug auf alle an ihn erbrachten sonstigen Leistungen als Unternehmer gilt;“
  * § 3a Abs 5 Z 2: „eine nicht unternehmerisch tätige juristische Person mit Umsatzsteuer-Identifikationsnummer als Unternehmer;“
  * § 3a Abs 5 Z 3: „eine Person oder Personengemeinschaft, die nicht in den Anwendungsbereich der Z 1 und 2 fällt, als Nichtunternehmer.“
  * § 3a Abs 6 Satz 1: „Eine sonstige Leistung, die an einen Unternehmer im Sinne des Abs. 5 Z 1 und 2 ausgeführt wird, wird vorbehaltlich der Abs. 8 bis 16 und Art. 3a an dem Ort ausgeführt, von dem aus der Empfänger sein Unternehmen betreibt.“
  * § 3a Abs 6 Satz 2: „Wird die sonstige Leistung an die Betriebsstätte eines Unternehmers ausgeführt, ist stattdessen der Ort der Betriebsstätte maßgebend.“
  * § 3a Abs 7 Satz 1: „Eine sonstige Leistung, die an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 ausgeführt wird, wird vorbehaltlich der Abs. 8 bis 16 und Art. 3a an dem Ort ausgeführt, von dem aus der Unternehmer sein Unternehmen betreibt.“
  * § 3a Abs 7 Satz 2: „Wird die sonstige Leistung von einer Betriebsstätte ausgeführt, gilt die Betriebsstätte als der Ort der sonstigen Leistung.“
  * § 3a Abs 8: „Eine Vermittlungsleistung an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 wird an dem Ort erbracht, an dem der vermittelte Umsatz ausgeführt wird.“
  * § 3a Abs 9 Satz 1: „Eine sonstige Leistung im Zusammenhang mit einem Grundstück wird dort ausgeführt, wo das Grundstück gelegen ist.“
  * § 3a Abs 9 Satz 2: „Sonstige Leistungen im Zusammenhang mit einem Grundstück sind auch:“
  * § 3a Abs 9 lit a: „die sonstigen Leistungen der Grundstücksmakler und Grundstückssachverständigen;“
  * § 3a Abs 9 lit b: „die Beherbergung in der Hotelbranche oder in Branchen mit ähnlicher Funktion (zB in Ferienlagern oder auf Campingplätzen);“
  * § 3a Abs 9 lit c: „die Einräumung von Rechten zur Nutzung von Grundstücken;“
  * § 3a Abs 9 lit d: „die sonstigen Leistungen zur Vorbereitung oder zur Koordinierung von Bauleistungen (zB die Leistungen von Architekten und Bauaufsichtsbüros).“
  * § 3a Abs 10 Satz 1: „Eine Personenbeförderungsleistung wird dort ausgeführt, wo die Beförderung bewirkt wird.“
  * § 3a Abs 10 Satz 2: „Erstreckt sich eine Beförderungsleistung sowohl auf das Inland als auch auf das Ausland, so fällt der inländische Teil der Leistung unter dieses Bundesgesetz.“
  * § 3a Abs 10 Satz 3: „Als inländischer Teil der Leistung gilt auch die Beförderung auf den von inländischen Eisenbahnverwaltungen betriebenen, auf ausländischem Gebiet gelegenen Anschlussstrecken, sowie die Beförderung auf ausländischen Durchgangsstrecken, soweit eine durchgehende Abfertigung nach Inlandstarifen erfolgt.“
  * § 3a Abs 10 Satz 4: „Gleiches gilt für eine Güterbeförderungsleistung, wenn der Leistungsempfänger ein Nichtunternehmer im Sinne des Abs. 5 Z 3 ist.“
  * § 3a Abs 11 Satz 1: „Die folgenden sonstigen Leistungen werden dort ausgeführt, wo der Unternehmer ausschließlich oder zum wesentlichen Teil tätig wird:“
  * § 3a Abs 11 lit a: „kulturelle, künstlerische, wissenschaftliche, unterrichtende, sportliche, unterhaltende oder ähnliche Leistungen, wie Leistungen im Zusammenhang mit Messen und Ausstellungen einschließlich der Leistungen der jeweiligen Veranstalter, soweit diese Leistungen an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 erbracht werden;“
  * § 3a Abs 11 lit b: „Umschlag, Lagerung oder ähnliche Leistungen, die mit Beförderungsleistungen üblicherweise verbunden sind, soweit diese Leistungen an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 erbracht werden;“
  * § 3a Abs 11 lit c: „Arbeiten an beweglichen körperlichen Gegenständen und die Begutachtung dieser Gegenstände, soweit diese Leistungen an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 erbracht werden;“
  * § 3a Abs 11 lit d: „Restaurant- und Verpflegungsdienstleistungen.“
  * § 3a Abs 11a: „Sonstige Leistungen betreffend die Eintrittsberechtigung sowie die damit zusammenhängenden sonstigen Leistungen für kulturelle, künstlerische, wissenschaftliche, unterrichtende, sportliche, unterhaltende oder ähnliche Veranstaltungen, wie Messen und Ausstellungen, werden dort ausgeführt, wo diese Veranstaltungen tatsächlich stattfinden, soweit diese Leistungen an einen Unternehmer im Sinne des Abs. 5 Z 1 und 2 erbracht werden.“
  * § 3a Abs 12 Z 1 Satz 1: „Die kurzfristige Vermietung eines Beförderungsmittels wird an dem Ort ausgeführt, an dem dieses Beförderungsmittel dem Leistungsempfänger tatsächlich zur Verfügung gestellt wird.“
  * § 3a Abs 12 Z 1 Satz 2: „Als kurzfristig gilt eine Vermietung während eines ununterbrochenen Zeitraumes“
  * § 3a Abs 12 Z 1 lit a: „von nicht mehr als 90 Tagen bei Wasserfahrzeugen,“
  * § 3a Abs 12 Z 1 lit b: „von nicht mehr als 30 Tagen bei allen anderen Beförderungsmitteln.“
  * § 3a Abs 12 Z 2 Satz 1: „Die Vermietung eines Beförderungsmittels, ausgenommen die kurzfristige Vermietung im Sinne der Z 1, wird an dem Ort ausgeführt, an dem der Leistungsempfänger seinen Wohnsitz, Sitz oder gewöhnlichen Aufenthalt hat, soweit diese Leistung an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 erbracht wird.“
  * § 3a Abs 12 Z 2 Satz 2: „Die Vermietung eines Sportbootes wird bei Vorliegen der Voraussetzungen des ersten Satzes jedoch an dem Ort ausgeführt, an dem das Sportboot dem Leistungsempfänger tatsächlich zur Verfügung gestellt wird, wenn dieser Ort mit dem Ort, von dem aus der Unternehmer sein Unternehmen betreibt, oder mit dem Ort der Betriebsstätte, wenn die Leistung von der Betriebsstätte ausgeführt wird, übereinstimmt.“
  * § 3a Abs 13 Satz 1: „Die folgenden sonstigen Leistungen werden an dem Ort ausgeführt, an dem der Leistungsempfänger seinen Wohnsitz, Sitz oder gewöhnlichen Aufenthalt hat, soweit diese Leistungen an einen Nichtunternehmer im Sinne des Abs. 5 Z 3 erbracht werden:“
  * § 3a Abs 13 lit a: „elektronisch erbrachte sonstige Leistungen sowie Telekommunikations-, Rundfunk- und Fernsehdienstleistungen;“
  * § 3a Abs 13 lit b: „die in Abs. 11 lit. a genannten sonstigen Leistungen, wenn sie per Streaming übertragen oder auf andere Weise virtuell verfügbar gemacht werden.“
  * § 3a Abs 14 Satz 1: „Ist der Empfänger ein Nichtunternehmer im Sinne des Abs. 5 Z 3 und hat er keinen Wohnsitz, Sitz oder gewöhnlichen Aufenthalt im Gemeinschaftsgebiet, werden die folgenden sonstigen Leistungen an seinem Wohnsitz, Sitz oder gewöhnlichen Aufenthalt im Drittlandsgebiet ausgeführt:“
  * § 3a Abs 14 Z 1: „Die Einräumung, Übertragung und Wahrnehmung von Rechten, die sich aus urheberrechtlichen Vorschriften ergeben;“
  * § 3a Abs 14 Z 2: „die Leistungen, die der Werbung oder der Öffentlichkeitsarbeit dienen;“
  * § 3a Abs 14 Z 3: „die sonstigen Leistungen aus der Tätigkeit als Rechtsanwalt, Patentanwalt, Steuerberater, Wirtschaftsprüfer, Sachverständiger, Ingenieur, Aufsichtsratsmitglied, Dolmetscher und Übersetzer sowie ähnliche Leistungen anderer Unternehmer;“
  * § 3a Abs 14 Z 4: „die rechtliche, technische und wirtschaftliche Beratung;“
  * § 3a Abs 14 Z 5: „die Datenverarbeitung;“
  * § 3a Abs 14 Z 6: „die Überlassung von Informationen einschließlich gewerblicher Verfahren und Erfahrungen;“
  * § 3a Abs 14 Z 7: „die sonstigen Leistungen der in § 6 Abs. 1 Z 8 lit. a bis i und Z 9 lit. c bezeichneten Art;“
  * § 3a Abs 14 Z 8: „die Gestellung von Personal;“
  * § 3a Abs 14 Z 9: „der Verzicht, ein in diesem Absatz bezeichnetes Recht wahrzunehmen;“
  * § 3a Abs 14 Z 10: „der Verzicht, ganz oder teilweise eine gewerbliche oder berufliche Tätigkeit auszuüben;“
  * § 3a Abs 14 Z 11: „die Vermietung beweglicher körperlicher Gegenstände, ausgenommen Beförderungsmittel;“
  * § 3a Abs 14 Z 12: „die Gewährung des Zugangs zu einem Erdgasnetz im Gebiet der Gemeinschaft oder zu einem an ein solches Netz angeschlossenes Netz, zum Elektrizitätsnetz oder zu Wärme- oder Kältenetzen sowie die Fernleitung, Übertragung oder Verteilung über diese Netze und die Erbringung anderer unmittelbar damit verbundener Dienstleistungen.“
  * § 3a Abs 15: „Bei einer in Abs. 14 bezeichneten sonstigen Leistung an eine juristische Person des öffentlichen Rechts, die Nichtunternehmer im Sinne des Abs. 5 Z 3 ist, verlagert sich der Ort der sonstigen Leistung vom Drittlandsgebiet ins Inland, wenn sie im Inland genutzt oder ausgewertet wird.“
  * § 3a Abs 16 Satz 1: „Der Bundesminister für Finanzen kann, um Doppelbesteuerungen, Nichtbesteuerungen oder Wettbewerbsverzerrungen zu vermeiden, durch Verordnung festlegen, dass sich bei sonstigen Leistungen, deren Leistungsort sich nach Abs. 6, 7, 12, 13 oder 14 bestimmt, der Ort der sonstigen Leistung danach richtet, wo die sonstige Leistung genutzt oder ausgewertet wird.“
  * § 3a Abs 16 Satz 2: „Der Ort der sonstigen Leistung kann danach“
  * § 3a Abs 16 Z 1: „statt im Inland als im Drittlandsgebiet gelegen und“
  * § 3a Abs 16 Z 2: „statt im Drittlandsgebiet als im Inland gelegen“
  * § 3a Abs 16 Schlussteil: „behandelt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §3a“ (1 Treffer, gelesen); VwGH und VfGH nicht abgefragt.
* OGH **RS0114955** (`ECLI:AT:OGH0002:2001:RS0114955`, 7Ob165/00s bis 4Ob155/25k; 2026-07-06): »Leistungen eines österreichischen Rechtsanwaltes für einen ausländischen Unternehmer unterliegen nicht der österreichischen Umsatzsteuer.« **Anwendung:** Das Modell leitet das aus Abs 6 ab (Leistung an einen Unternehmer: Ort des Unternehmens des Empfängers; `anwalt_fuer_auslaender_nicht_im_inland`). Der übrige Rechtssatz (Umsatzsteuer im Prozess zusprechen, § 54 Abs 1 ZPO, ausländischer Steuersatz) ist Prozessrecht und nicht modelliert.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* Ob die Verwendung eines dem Unternehmen zugeordneten Grundstückes, die Abs 1a Z 1 ausnimmt, unter Abs 1a Z 2 („anderen sonstigen Leistungen“) fällt, sagt der Text nicht; das Modell liefert dafür `offen` (`grundstueck_verwendung_offen`).
* Abs 11a regelt die Eintrittsberechtigung nur für Unternehmer als Empfänger. Für Nichtunternehmer folgt das Modell Abs 11 lit a (kulturelle, unterhaltende und ähnliche Leistungen samt Veranstaltern: Ort der Tätigkeit); ausdrücklich nennt der Text die Eintrittsberechtigung dort nicht, die Zuordnung ist eine Auslegung des Modells.
* Abs 12 Z 2 Satz 2 (Sportboot) gilt für die Vermietung nach Satz 1, also an Nichtunternehmer und nicht kurzfristig; das Modell bildet das als eigene Leistungsart ab (`mieteSportboot`).
* Welche Regel bei mehreren Sonderregeln vorgeht (etwa Abs 11 lit a für Nichtunternehmer und Abs 13 lit b beim Streaming), ordnet nur Abs 13 lit b ausdrücklich (Streaming/virtuell: Wohnsitz des Empfängers); das Modell folgt dem.

## Befunde

* **Leistungen an Unternehmer folgen dem Unternehmensort des Empfängers, an Nichtunternehmer dem des Leistenden, soweit keine Sonderregel greift (`allgemein_unternehmer`, `allgemein_nichtunternehmer`).**
* **Grundstücksleistungen und Personenbeförderungen haben ihren Ort unabhängig vom Empfänger (`grundstueck_unabhaengig_vom_empfaenger`, `personenbefoerderung_unabhaengig_vom_empfaenger`);** die vier Beispiele des Satzes 2 sind für das Ergebnis unerheblich (`grundstuecksbezug_unerheblich`).
* **Kurzfristige Vermietung: höchstens 90 Tage bei Wasserfahrzeugen, höchstens 30 Tage bei anderen Beförderungsmitteln (`kurzfristig_grenzen`),** die Grenzen gelten einschließlich.
* **Beförderung über die Grenze: nur der inländische Teil unterliegt dem Gesetz (`inlandsanteil_summe`),** zu dem auch Anschlussstrecken und Durchgangsstrecken bei Inlandstarif zählen.
* **Gleichgestellte Leistungen: Aufmerksamkeiten sind ausgenommen (`aufmerksamkeit_nicht_gleichgestellt`); ohne Vorsteuerabzugsberechtigung gibt es keine gleichgestellte Verwendung (`verwendung_ohne_vorsteuerabzug`).**

**Annahmen:** Das Modell kennt keine Orte, sondern die Anknüpfung, nach der der Ort zu bestimmen ist (`Anknuepfung`); `ortAus` verbindet sie mit gegebenen Orten. Wertungen (Aufmerksamkeit, Unternehmer nach § 2) sind `Wertung` mit Voreinstellung `.offen`; Tatsachen sind Pflichtfelder. Die Tätigkeitsorte nach Abs 11 („ausschließlich oder zum wesentlichen Teil“) sind Eingabe des Orts.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 82 Mutanten, 74 gültig, 73 getötet, 1 überlebt, 8 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: `grundstuecksbezug_unerheblich` (Unerheblichkeitssatz).
* Definitionen ohne gültigen Mutanten: `ortAus`, `anwaltsorte` (generische Eingabe `Ort`, kein gültiger Mutant erzeugbar).
* Überlebender: `anknuepfungAbs15` mit `anknuepfungBesorgung` statt `anknuepfung`: gleichwertig, denn `anknuepfungBesorgung` ist per Definition `anknuepfung` (Abs 4 Satz 1: die Besorgung folgt der besorgten Leistung).

## Nicht modelliert

* @nicht-modelliert p3a/abs1: Die Begriffsbestimmung der sonstigen Leistung (negative Abgrenzung zur Lieferung, auch Unterlassen und Dulden) hat keinen Rechenschritt; das Modell nimmt die Einordnung als gegeben.
* @nicht-modelliert p3a/abs4/satz2: Überschrift „Ort der sonstigen Leistung“ im Text, keine eigene Regel.
* @nicht-modelliert p3a/abs16: Verordnungsermächtigung des Bundesministers für Finanzen (Nutzungs- oder Auswertungsort statt Ort nach Abs 6, 7, 12, 13, 14), im Modell keine Verordnung vorhanden; die Verlagerung wäre eine weitere Eingabe von `Anknuepfung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3a UStG 1994, OGH RS0114955 | `verwendung_ohne_vorsteuerabzug`, `grundstueck_verwendung_offen`, `aufmerksamkeit_nicht_gleichgestellt`, `besorgung_wie_besorgte`, `kurzfristig_grenzen`

namespace AustrianLawLean.UStG.OrtSonstigeLeistung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UStG.Lieferung (Entgeltart)

/-! ## Tauschähnlicher Umsatz und Werkleistung (Abs 2 und 3) -/

/-- Abs 2: Ein tauschähnlicher Umsatz liegt vor, wenn das Entgelt für eine sonstige Leistung in einer Lieferung oder in einer sonstigen
    Leistung besteht.
    @key p3a/abs2 -/
def istTauschaehnlich (e : Entgeltart) : Bool := e == .lieferung || e == .sonstigeLeistung

/-- Abs 3: Überlässt der Unternehmer dem Auftraggeber, der ihm einen Stoff zur Herstellung übergeben hat, an Stelle des herzustellenden
    Gegenstandes einen gleichartigen, so gilt seine Leistung als sonstige Leistung (Werkleistung), wenn das Entgelt nach Art eines
    Werklohnes unabhängig vom Unterschied zwischen dem Marktpreis des empfangenen Stoffes und dem des überlassenen Gegenstandes
    berechnet wird. `false` heißt nur, dass Abs 3 nicht greift.
    @key p3a/abs3 -/
def werkleistungNachAbs3 (gleichartigerGegenstandUeberlassen entgeltNachArtWerklohn : Bool) : Bool :=
  gleichartigerGegenstandUeberlassen && entgeltNachArtWerklohn

/-- Nicht-Leerheit: Tausch mit Lieferung oder Leistung, Geld nicht; Werkleistung nur mit beiden Merkmalen. -/
theorem tausch_werk_beispiele :
    istTauschaehnlich .lieferung = true ∧ istTauschaehnlich .sonstigeLeistung = true ∧ istTauschaehnlich .geld = false ∧
    werkleistungNachAbs3 true true = true ∧ werkleistungNachAbs3 true false = false ∧ werkleistungNachAbs3 false true = false := by decide

/-! ## Gleichgestellte Leistungen (Abs 1a) -/

/-- Zweck der Verwendung oder Leistung nach Abs 1a. -/
inductive Zweck where
  /-- für Zwecke, die außerhalb des Unternehmens liegen -/
  | ausserhalb
  /-- für den Bedarf des Personals -/
  | personal
  deriving DecidableEq, Repr

/-- Gegenstand der Gleichstellung. -/
inductive Fall where
  /-- Z 1: Verwendung eines dem Unternehmen zugeordneten Gegenstandes (`grundstueck`: es handelt sich um ein Grundstück;
      `vorsteuerabzugBerechtigt`: der Gegenstand hat zum vollen oder teilweisen Vorsteuerabzug berechtigt) -/
  | verwendungGegenstand (grundstueck vorsteuerabzugBerechtigt : Bool)
  /-- Z 2: unentgeltliche Erbringung anderer sonstiger Leistungen -/
  | andereLeistung
  deriving DecidableEq, Repr

/-- Abs 1a: Einer sonstigen Leistung gegen Entgelt gleichgestellt wird die Verwendung eines Gegenstandes (Z 1, nicht eines Grundstückes) und
    die unentgeltliche Erbringung anderer sonstiger Leistungen (Z 2), jeweils für Zwecke außerhalb des Unternehmens oder für den
    Bedarf des Personals, sofern keine Aufmerksamkeiten vorliegen. Für ein Grundstück bleibt offen, ob Z 2 greift.
    @key p3a/abs1a -/
def gleichgestellt (f : Fall) (zweck : Zweck) (aufmerksamkeit : Wertung) : Wertung :=
  let zw := match zweck with
    | .ausserhalb => ja
    | .personal => nicht aufmerksamkeit
  match f with
  | .verwendungGegenstand grundstueck vorsteuer => und zw (if grundstueck then offen else ofBool vorsteuer)
  | .andereLeistung => zw

/-- **Satz:** Ohne Berechtigung zum Vorsteuerabzug gibt es keine gleichgestellte Verwendung eines Gegenstandes (kein Grundstück). -/
theorem verwendung_ohne_vorsteuerabzug (z : Zweck) (a : Wertung) :
    gleichgestellt (.verwendungGegenstand false false) z a = nein := by
  cases z <;> cases a <;> rfl

/-- **Satz (Wortlautfrage):** Für ein Grundstück lässt der Text offen, ob Z 2 greift. -/
theorem grundstueck_verwendung_offen : gleichgestellt (.verwendungGegenstand true true) .ausserhalb nein = offen := by decide

/-- **Satz:** Aufmerksamkeiten für das Personal sind nicht gleichgestellt. -/
theorem aufmerksamkeit_nicht_gleichgestellt (f : Fall) : gleichgestellt f .personal ja = nein := by
  cases f <;> simp [gleichgestellt, nicht, und_nein_links]
where
  und_nein_links (a : Wertung) : und nein a = nein := by cases a <;> rfl

/-- Nicht-Leerheit: Verwendung und Leistung, beide Zwecke. -/
theorem gleichstellung_beispiele :
    gleichgestellt (.verwendungGegenstand false true) .ausserhalb .offen = ja ∧
    gleichgestellt .andereLeistung .ausserhalb .offen = ja ∧
    gleichgestellt .andereLeistung .personal nein = ja ∧
    gleichgestellt .andereLeistung .personal .offen = offen ∧
    gleichgestellt (.verwendungGegenstand false true) .personal nein = ja := by decide

/-! ## Empfänger (Abs 5) -/

/-- Art des Leistungsempfängers nach Abs 5. -/
inductive Empfaenger where
  /-- Unternehmer im Sinne des Abs 5 Z 1 und 2 -/
  | unternehmer
  /-- Nichtunternehmer im Sinne des Abs 5 Z 3 -/
  | nichtunternehmer
  deriving DecidableEq, Repr

/-- Abs 5: Unternehmer sind Unternehmer nach § 2 (Z 1; ein Unternehmer, der auch nicht steuerbare Umsätze bewirkt, gilt für alle an ihn
    erbrachten sonstigen Leistungen als Unternehmer) und nicht unternehmerisch tätige juristische Personen mit UID (Z 2); alle anderen
    sind Nichtunternehmer (Z 3). `none`: Ob der Empfänger Unternehmer nach § 2 ist, ist offen.
    @key p3a/abs5 -/
def empfaengerart (unternehmerNachParagraph2 : Wertung) (juristischePersonMitUid : Bool) : Option Empfaenger :=
  if juristischePersonMitUid then some .unternehmer
  else match unternehmerNachParagraph2 with
    | .ja => some .unternehmer
    | .nein => some .nichtunternehmer
    | .offen => none

/-- Nicht-Leerheit: alle Ausgänge. -/
theorem empfaengerart_beispiele :
    empfaengerart ja false = some .unternehmer ∧ empfaengerart nein false = some .nichtunternehmer ∧
    empfaengerart .offen false = none ∧ empfaengerart nein true = some .unternehmer ∧
    empfaengerart .offen true = some .unternehmer := by decide

/-! ## Ort der sonstigen Leistung (Abs 6 bis 15) -/

/-- Die Anknüpfung, nach der der Ort der sonstigen Leistung bestimmt wird. -/
inductive Anknuepfung where
  /-- Abs 6: der Ort, von dem aus der Empfänger sein Unternehmen betreibt (bzw. seine Betriebsstätte) -/
  | empfaengerUnternehmen
  /-- Abs 7: der Ort, von dem aus der leistende Unternehmer sein Unternehmen betreibt (bzw. seine Betriebsstätte) -/
  | leistenderUnternehmen
  /-- Abs 8: der Ort, an dem der vermittelte Umsatz ausgeführt wird -/
  | ortDesVermitteltenUmsatzes
  /-- Abs 9: der Ort, an dem das Grundstück gelegen ist -/
  | lageDesGrundstuecks
  /-- Abs 10: der Ort, an dem die Beförderung bewirkt wird -/
  | ortDerBefoerderung
  /-- Abs 11: der Ort, an dem der Unternehmer ausschließlich oder zum wesentlichen Teil tätig wird -/
  | ortDerTaetigkeit
  /-- Abs 11a: der Ort, an dem die Veranstaltung tatsächlich stattfindet -/
  | ortDerVeranstaltung
  /-- Abs 12 Z 1: der Ort, an dem das Beförderungsmittel dem Empfänger tatsächlich zur Verfügung gestellt wird -/
  | ortDerBereitstellung
  /-- Abs 12 Z 2 und Abs 13: Wohnsitz, Sitz oder gewöhnlicher Aufenthalt des Empfängers -/
  | wohnsitzEmpfaenger
  /-- Abs 14: Wohnsitz, Sitz oder gewöhnlicher Aufenthalt des Empfängers im Drittlandsgebiet -/
  | wohnsitzImDrittland
  /-- Abs 15: das Inland, weil die Leistung dort genutzt oder ausgewertet wird -/
  | inland
  deriving DecidableEq, Repr

/-- Die vier Beispiele sonstiger Leistungen im Zusammenhang mit einem Grundstück (Abs 9 Satz 2 lit a bis d) und der Grundfall. -/
inductive Grundstuecksbezug where
  /-- Satz 1: unmittelbar im Zusammenhang mit dem Grundstück -/
  | unmittelbar
  /-- lit a: Grundstücksmakler und Grundstückssachverständige -/
  | maklerSachverstaendiger
  /-- lit b: Beherbergung in der Hotelbranche oder in Branchen mit ähnlicher Funktion -/
  | beherbergung
  /-- lit c: Einräumung von Rechten zur Nutzung von Grundstücken -/
  | nutzungsrechte
  /-- lit d: Vorbereitung oder Koordinierung von Bauleistungen -/
  | bauVorbereitung
  deriving DecidableEq, Repr

/-- Die Leistungen des Abs 14 Z 1 bis 12. -/
inductive Katalog14 where
  /-- Z 1: Rechte aus urheberrechtlichen Vorschriften -/
  | urheberrechte
  /-- Z 2: Werbung und Öffentlichkeitsarbeit -/
  | werbung
  /-- Z 3: Leistungen der freien Berufe (Rechtsanwalt, Steuerberater, Ingenieur, …) -/
  | freieBerufe
  /-- Z 4: rechtliche, technische und wirtschaftliche Beratung -/
  | beratung
  /-- Z 5: Datenverarbeitung -/
  | datenverarbeitung
  /-- Z 6: Überlassung von Informationen -/
  | informationen
  /-- Z 7: Leistungen der in § 6 Abs 1 Z 8 lit a bis i und Z 9 lit c bezeichneten Art -/
  | finanzleistungen
  /-- Z 8: Gestellung von Personal -/
  | personalgestellung
  /-- Z 9: Verzicht, ein in Abs 14 bezeichnetes Recht wahrzunehmen -/
  | verzichtRecht
  /-- Z 10: Verzicht, eine gewerbliche oder berufliche Tätigkeit auszuüben -/
  | verzichtTaetigkeit
  /-- Z 11: Vermietung beweglicher körperlicher Gegenstände, ausgenommen Beförderungsmittel -/
  | vermietungBeweglicher
  /-- Z 12: Zugang zu Erdgas-, Elektrizitäts-, Wärme- oder Kältenetzen und damit verbundene Leistungen -/
  | netzzugang
  deriving DecidableEq, Repr

/-- Abs 12 Z 2 Satz 2: Die Vermietung eines Sportbootes wird am Ort der tatsächlichen Zurverfügungstellung ausgeführt, wenn dieser
    Ort mit dem Ort des Unternehmens (bzw. der Betriebsstätte) des Vermieters übereinstimmt, sonst nach Satz 1 am Wohnsitz des Empfängers.
    @key p3a/abs12/z2/satz2 -/
def sportbootAnknuepfung (bereitstellungAmUnternehmensort : Bool) : Anknuepfung :=
  if bereitstellungAmUnternehmensort then .ortDerBereitstellung else .wohnsitzEmpfaenger

/-- Art der sonstigen Leistung für die Ortsbestimmung. -/
inductive Leistungsart where
  /-- keine Sonderregel -/
  | allgemein
  /-- Abs 8: Vermittlungsleistung -/
  | vermittlung
  /-- Abs 9: Leistung im Zusammenhang mit einem Grundstück -/
  | grundstueck (bezug : Grundstuecksbezug)
  /-- Abs 10 Satz 1: Personenbeförderung -/
  | personenbefoerderung
  /-- Abs 10 Satz 4: Güterbeförderung -/
  | gueterbefoerderung
  /-- Abs 11 lit a und Abs 13 lit b: kulturelle, künstlerische, wissenschaftliche, unterrichtende, sportliche, unterhaltende Leistungen;
      `streaming`: per Streaming übertragen oder auf andere Weise virtuell verfügbar gemacht -/
  | kulturellUnterricht (streaming : Bool)
  /-- Abs 11 lit b: Umschlag, Lagerung oder ähnliche mit Beförderungsleistungen üblicherweise verbundene Leistungen -/
  | umschlagLagerung
  /-- Abs 11 lit c: Arbeiten an beweglichen körperlichen Gegenständen und deren Begutachtung -/
  | arbeitenBeweglich
  /-- Abs 11 lit d: Restaurant- und Verpflegungsdienstleistungen -/
  | restaurant
  /-- Abs 11a (nur für Unternehmer als Empfänger, Ort der Veranstaltung): Eintrittsberechtigung und damit zusammenhängende Leistungen; an Nichtunternehmer fällt sie unter Abs 11 lit a (Ort der Tätigkeit) -/
  | eintrittsberechtigung
  /-- Abs 12 Z 1: kurzfristige Vermietung eines Beförderungsmittels -/
  | mieteKurzfristig
  /-- Abs 12 Z 2: andere Vermietung eines Beförderungsmittels -/
  | mieteLangfristig
  /-- Abs 12 Z 2 Satz 2: Vermietung eines Sportbootes (nicht kurzfristig); `bereitstellungAmUnternehmensort`: Der Ort der tatsächlichen Zurverfügungstellung stimmt mit dem Ort des Unternehmens oder der Betriebsstätte des Vermieters überein -/
  | mieteSportboot (bereitstellungAmUnternehmensort : Bool)
  /-- Abs 13 lit a: elektronisch erbrachte sowie Telekommunikations-, Rundfunk- und Fernsehdienstleistungen -/
  | elektronischTelekom
  /-- Abs 14 Z 1 bis 12 -/
  | katalog14 (z : Katalog14)
  deriving DecidableEq, Repr

/-- Abs 6 und 7: Die allgemeinen Regeln (Empfänger Unternehmer: Unternehmensort des Empfängers; Nichtunternehmer: Unternehmensort des Leistenden). -/
def allgemein : Empfaenger → Anknuepfung
  | .unternehmer => .empfaengerUnternehmen
  | .nichtunternehmer => .leistenderUnternehmen

/-- Abs 8 bis 14: die Sonderregeln, soweit sie für die Leistungsart und den Empfänger gelten (`wohnsitzImGemeinschaftsgebiet` nur für
    Abs 14: Der Nichtunternehmer hat Wohnsitz, Sitz oder gewöhnlichen Aufenthalt im Gemeinschaftsgebiet); `none`: keine Sonderregel. -/
def sonderregel : Leistungsart → Empfaenger → Bool → Option Anknuepfung
  | .vermittlung, .nichtunternehmer, _ => some .ortDesVermitteltenUmsatzes
  | .grundstueck _, _, _ => some .lageDesGrundstuecks
  | .personenbefoerderung, _, _ => some .ortDerBefoerderung
  | .gueterbefoerderung, .nichtunternehmer, _ => some .ortDerBefoerderung
  | .kulturellUnterricht true, .nichtunternehmer, _ => some .wohnsitzEmpfaenger
  | .kulturellUnterricht false, .nichtunternehmer, _ => some .ortDerTaetigkeit
  | .umschlagLagerung, .nichtunternehmer, _ => some .ortDerTaetigkeit
  | .arbeitenBeweglich, .nichtunternehmer, _ => some .ortDerTaetigkeit
  | .restaurant, _, _ => some .ortDerTaetigkeit
  | .eintrittsberechtigung, .unternehmer, _ => some .ortDerVeranstaltung
  | .eintrittsberechtigung, .nichtunternehmer, _ => some .ortDerTaetigkeit
  | .mieteKurzfristig, _, _ => some .ortDerBereitstellung
  | .mieteLangfristig, .nichtunternehmer, _ => some .wohnsitzEmpfaenger
  | .mieteSportboot b, .nichtunternehmer, _ => some (sportbootAnknuepfung b)
  | .elektronischTelekom, .nichtunternehmer, _ => some .wohnsitzEmpfaenger
  | .katalog14 _, .nichtunternehmer, false => some .wohnsitzImDrittland
  | _, _, _ => none

/-- Abs 6 bis 14: Anknüpfung des Ortes der sonstigen Leistung; die Abs 6 und 7 gelten „vorbehaltlich der Abs 8 bis 16“, die Sonderregel
    geht also vor.
    @key p3a/abs6, p3a/abs7, p3a/abs8, p3a/abs9, p3a/abs10/satz1, p3a/abs10/satz4, p3a/abs11, p3a/abs11a, p3a/abs12/z1/satz1, p3a/abs12/z2/satz1, p3a/abs13, p3a/abs14 -/
def anknuepfung (a : Leistungsart) (e : Empfaenger) (wohnsitzImGemeinschaftsgebiet : Bool) : Anknuepfung :=
  (sonderregel a e wohnsitzImGemeinschaftsgebiet).getD (allgemein e)

/-- Abs 4 Satz 1: Besorgt ein Unternehmer eine sonstige Leistung, gelten die Rechtsvorschriften der besorgten Leistung für die
    Besorgungsleistung entsprechend; ihr Ort richtet sich daher nach der besorgten Leistung (`besorgte`).
    @key p3a/abs4/satz1 -/
def anknuepfungBesorgung (besorgte : Leistungsart) (e : Empfaenger) (wohnsitzImGemeinschaftsgebiet : Bool) : Anknuepfung :=
  anknuepfung besorgte e wohnsitzImGemeinschaftsgebiet

/-- **Satz:** Die Besorgung richtet sich nach der besorgten Leistung und hängt vom Wohnsitz des Empfängers ab (Werbung an einen Nichtunternehmer). -/
theorem besorgung_haengt_vom_wohnsitz_ab :
    anknuepfungBesorgung (.katalog14 .werbung) .nichtunternehmer true = .leistenderUnternehmen ∧
    anknuepfungBesorgung (.katalog14 .werbung) .nichtunternehmer false = .wohnsitzImDrittland := by decide

/-- **Satz:** Die Besorgung einer Grundstücksleistung hat den Ort der Lage des Grundstücks. -/
theorem besorgung_wie_besorgte (b : Grundstuecksbezug) (e : Empfaenger) (w : Bool) :
    anknuepfungBesorgung (.grundstueck b) e w = .lageDesGrundstuecks := rfl

/-- Abs 15: Bei einer in Abs 14 bezeichneten sonstigen Leistung an eine juristische Person des öffentlichen Rechts, die Nichtunternehmer
    ist, verlagert sich der Ort vom Drittlandsgebiet ins Inland, wenn sie im Inland genutzt oder ausgewertet wird.
    @key p3a/abs15 -/
def anknuepfungAbs15 (a : Leistungsart) (e : Empfaenger) (wohnsitzImGemeinschaftsgebiet : Bool)
    (juristischePersonOeffentlichenRechts genutztImInland : Bool) : Anknuepfung :=
  match anknuepfung a e wohnsitzImGemeinschaftsgebiet with
  | .wohnsitzImDrittland =>
    if juristischePersonOeffentlichenRechts && genutztImInland then .inland else .wohnsitzImDrittland
  | k => k

/-- Abs 12 Z 1 Satz 2: Kurzfristig ist eine Vermietung von nicht mehr als 90 Tagen bei Wasserfahrzeugen und nicht mehr als 30 Tagen
    bei allen anderen Beförderungsmitteln.
    @key p3a/abs12/z1/satz2, p3a/abs12/z1/lita, p3a/abs12/z1/litb -/
def kurzfristig (wasserfahrzeug : Bool) (tage : Nat) : Bool := decide (tage ≤ if wasserfahrzeug then 90 else 30)

/-- **Satz (Grenzen):** 90 Tage bei Wasserfahrzeugen sind noch kurzfristig, 91 nicht; 30 Tage bei anderen Beförderungsmitteln sind noch
    kurzfristig, 31 nicht. -/
theorem kurzfristig_grenzen :
    kurzfristig true 90 = true ∧ kurzfristig true 91 = false ∧ kurzfristig false 30 = true ∧ kurzfristig false 31 = false := by decide

/-- **Satz:** Leistungen an Unternehmer folgen mangels Sonderregel dem Unternehmensort des Empfängers. -/
theorem allgemein_unternehmer (w : Bool) : anknuepfung .allgemein .unternehmer w = .empfaengerUnternehmen := rfl

/-- **Satz:** Leistungen an Nichtunternehmer folgen mangels Sonderregel dem Unternehmensort des Leistenden. -/
theorem allgemein_nichtunternehmer (w : Bool) : anknuepfung .allgemein .nichtunternehmer w = .leistenderUnternehmen := rfl

/-- **Satz:** Der Ort einer Grundstücksleistung hängt weder vom Empfänger noch vom Beispiel des Satzes 2 ab. -/
theorem grundstueck_unabhaengig_vom_empfaenger (b : Grundstuecksbezug) (e : Empfaenger) (w : Bool) :
    anknuepfung (.grundstueck b) e w = .lageDesGrundstuecks := rfl

/-- **Satz:** Die Beispiele des Abs 9 Satz 2 ändern am Ort nichts („auch“): jeder Bezug führt zur Lage des Grundstücks. -/
theorem grundstuecksbezug_unerheblich (b b' : Grundstuecksbezug) (e : Empfaenger) (w : Bool) :
    anknuepfung (.grundstueck b) e w = anknuepfung (.grundstueck b') e w := rfl

/-- **Satz:** Der Ort einer Personenbeförderung hängt nicht vom Empfänger ab. -/
theorem personenbefoerderung_unabhaengig_vom_empfaenger (e : Empfaenger) (w : Bool) :
    anknuepfung .personenbefoerderung e w = .ortDerBefoerderung := rfl

/-- Nicht-Leerheit: Sonderregeln in beiden Empfängerrichtungen und die Rückfälle auf Abs 6 und 7. -/
theorem anknuepfung_beispiele :
    anknuepfung .vermittlung .nichtunternehmer true = .ortDesVermitteltenUmsatzes ∧
    anknuepfung .vermittlung .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung .gueterbefoerderung .nichtunternehmer true = .ortDerBefoerderung ∧
    anknuepfung .gueterbefoerderung .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung (.kulturellUnterricht true) .nichtunternehmer true = .wohnsitzEmpfaenger ∧
    anknuepfung (.kulturellUnterricht false) .nichtunternehmer true = .ortDerTaetigkeit ∧
    anknuepfung (.kulturellUnterricht false) .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung .umschlagLagerung .nichtunternehmer true = .ortDerTaetigkeit ∧
    anknuepfung .arbeitenBeweglich .nichtunternehmer true = .ortDerTaetigkeit ∧
    anknuepfung .arbeitenBeweglich .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung .restaurant .unternehmer true = .ortDerTaetigkeit ∧
    anknuepfung .eintrittsberechtigung .unternehmer true = .ortDerVeranstaltung ∧
    anknuepfung .eintrittsberechtigung .nichtunternehmer true = .ortDerTaetigkeit ∧
    anknuepfung .mieteKurzfristig .nichtunternehmer true = .ortDerBereitstellung ∧
    anknuepfung .mieteLangfristig .nichtunternehmer true = .wohnsitzEmpfaenger ∧
    anknuepfung .mieteLangfristig .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung .elektronischTelekom .nichtunternehmer true = .wohnsitzEmpfaenger ∧
    anknuepfung .elektronischTelekom .unternehmer true = .empfaengerUnternehmen ∧
    anknuepfung (.katalog14 .beratung) .nichtunternehmer false = .wohnsitzImDrittland ∧
    anknuepfung (.katalog14 .beratung) .nichtunternehmer true = .leistenderUnternehmen ∧
    anknuepfung (.katalog14 .netzzugang) .unternehmer false = .empfaengerUnternehmen ∧
    anknuepfungAbs15 (.katalog14 .werbung) .nichtunternehmer false true true = .inland ∧
    anknuepfungAbs15 (.katalog14 .werbung) .nichtunternehmer false true false = .wohnsitzImDrittland ∧
    anknuepfungAbs15 (.katalog14 .werbung) .nichtunternehmer false false true = .wohnsitzImDrittland ∧
    anknuepfungAbs15 .allgemein .nichtunternehmer false true true = .leistenderUnternehmen ∧
    sportbootAnknuepfung true = .ortDerBereitstellung ∧ sportbootAnknuepfung false = .wohnsitzEmpfaenger ∧
    anknuepfung (.mieteSportboot true) .nichtunternehmer true = .ortDerBereitstellung ∧ anknuepfung (.mieteSportboot false) .nichtunternehmer true = .wohnsitzEmpfaenger ∧
    anknuepfung (.mieteSportboot true) .unternehmer true = .empfaengerUnternehmen := by decide

/-- Orte, auf die sich die Anknüpfungen beziehen können. -/
structure Orte (Ort : Type) where
  /-- Unternehmensort des Leistenden -/
  leistender : Ort
  /-- Unternehmensort des Empfängers -/
  empfaenger : Ort
  /-- Ort des vermittelten Umsatzes -/
  vermittelterUmsatz : Ort
  /-- Lage des Grundstücks -/
  grundstueck : Ort
  /-- Ort der Beförderung -/
  befoerderung : Ort
  /-- Ort der Tätigkeit -/
  taetigkeit : Ort
  /-- Ort der Veranstaltung -/
  veranstaltung : Ort
  /-- Ort der Bereitstellung -/
  bereitstellung : Ort
  /-- Wohnsitz des Empfängers -/
  wohnsitz : Ort
  /-- Wohnsitz des Empfängers im Drittland -/
  wohnsitzDrittland : Ort
  /-- Inland -/
  inland : Ort

/-- Übersetzt eine Anknüpfung in den Ort. -/
def ortAus {Ort : Type} (o : Orte Ort) : Anknuepfung → Ort
  | .empfaengerUnternehmen => o.empfaenger
  | .leistenderUnternehmen => o.leistender
  | .ortDesVermitteltenUmsatzes => o.vermittelterUmsatz
  | .lageDesGrundstuecks => o.grundstueck
  | .ortDerBefoerderung => o.befoerderung
  | .ortDerTaetigkeit => o.taetigkeit
  | .ortDerVeranstaltung => o.veranstaltung
  | .ortDerBereitstellung => o.bereitstellung
  | .wohnsitzEmpfaenger => o.wohnsitz
  | .wohnsitzImDrittland => o.wohnsitzDrittland
  | .inland => o.inland

/-- Beispielorte: österreichischer Rechtsanwalt, polnischer Unternehmer als Empfänger. -/
def anwaltsorte : Orte String where
  leistender := "Österreich"
  empfaenger := "Polen"
  vermittelterUmsatz := "Österreich"
  grundstueck := "Österreich"
  befoerderung := "Österreich"
  taetigkeit := "Österreich"
  veranstaltung := "Österreich"
  bereitstellung := "Österreich"
  wohnsitz := "Polen"
  wohnsitzDrittland := "Polen"
  inland := "Österreich"

/-- **Satz (OGH RS0114955):** Leistungen eines österreichischen Rechtsanwaltes für einen ausländischen Unternehmer werden nicht im Inland
    ausgeführt: Der Ort ist der Unternehmensort des Empfängers, nicht Österreich. -/
theorem anwalt_fuer_auslaender_nicht_im_inland :
    ortAus anwaltsorte (anknuepfung (.katalog14 .freieBerufe) .unternehmer true) = "Polen" ∧
    ortAus anwaltsorte (anknuepfung (.katalog14 .freieBerufe) .unternehmer true) ≠ "Österreich" := by decide

/-! ## Beförderung über die Grenze (Abs 10 Satz 2 und 3) -/

/-- Eine Teilstrecke einer Beförderung. -/
structure Strecke where
  /-- Länge in Kilometern -/
  km : Nat
  /-- Die Strecke liegt im Inland. -/
  imInland : Bool
  /-- Abs 10 Satz 3: Anschlussstrecke auf ausländischem Gebiet, die von einer inländischen Eisenbahnverwaltung betrieben wird. -/
  anschlussstreckeInlaendischeBahn : Bool
  /-- Abs 10 Satz 3: ausländische Durchgangsstrecke mit durchgehender Abfertigung nach Inlandstarifen. -/
  durchgangsstreckeInlandstarif : Bool
  deriving DecidableEq, Repr

/-- Abs 10 Satz 2 und 3: Der inländische Teil der Leistung fällt unter dieses Bundesgesetz; als inländischer Teil gelten auch die
    Anschlussstrecken inländischer Eisenbahnverwaltungen und die Durchgangsstrecken mit Inlandstarif.
    @key p3a/abs10/satz2, p3a/abs10/satz3 -/
def inlandsanteil (strecken : List Strecke) : Nat :=
  (strecken.filter (fun s => s.imInland || s.anschlussstreckeInlaendischeBahn || s.durchgangsstreckeInlandstarif)).foldl (fun a s => a + s.km) 0

/-- **Satz:** Der inländische Teil ist die Summe der Kilometer von Inlandsstrecken, Anschluss- und Durchgangsstrecken mit Inlandstarif. -/
theorem inlandsanteil_summe :
    inlandsanteil [⟨100, true, false, false⟩, ⟨50, false, false, false⟩, ⟨30, false, true, false⟩, ⟨20, false, false, true⟩] = 150 ∧
    inlandsanteil [⟨50, false, false, false⟩] = 0 ∧ inlandsanteil [] = 0 := by decide

end AustrianLawLean.UStG.OrtSonstigeLeistung
