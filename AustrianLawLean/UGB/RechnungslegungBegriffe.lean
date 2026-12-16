import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Rechnungslegung

/-!
# Begriffsbestimmungen für das Dritte Buch (§ 189a UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 189a (`NOR40275555`).

Zitate:
* **§ 189a UGB:**
  * § 189a Satz 1: „Für das Dritte Buch gelten folgende Begriffsbestimmungen:“
  * § 189a Z 1 Satz 1: „Unternehmen von öffentlichem Interesse:“
  * § 189a Z 1 lit a: „Unternehmen, deren übertragbare Wertpapiere zum Handel an einem geregelten Markt eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum im Sinn des Art. 4 Abs. 1 Nr. 21 der Richtlinie 2014/65/EU über Märkte für Finanzinstrumente sowie zur Änderung der Richtlinien 2002/92/EG und 2011/61/EU, ABl. Nr. L 173 vom 12. 6. 2014 S. 349, zugelassen sind;“
  * § 189a Z 1 lit b: „Kapitalgesellschaften, die Kreditinstitute im Sinn des Art. 4 Abs. 1 Nr. 1 der Verordnung (EU) Nr. 575/2013 über Aufsichtsanforderungen an Kreditinstitute und Wertpapierfirmen und zur Änderung der Verordnung (EU) Nr. 646/2012, ABl. Nr. L 176 vom 27. 6. 2013 S. 1 – mit Ausnahme der in Artikel 2 Abs. 5 der Richtlinie 2013/36/EU über den Zugang zur Tätigkeit von Kreditinstituten und die Beaufsichtigung von Kreditinstituten und Wertpapierfirmen, zur Änderung der Richtlinie 2002/87/EG und zur Aufhebung der Richtlinien 2006/48/EG und 2006/49/EG, ABl. Nr. L 176 vom 27. 6. 2013 S. 338, genannten Kreditinstitute – sind;“
  * § 189a Z 1 lit c: „Kapitalgesellschaften, die Versicherungsunternehmen im Sinn des Art. 2 Abs. 1 der Richtlinie 91/674/EWG über den Jahresabschluss und den konsolidierten Abschluss von Versicherungsunternehmen, ABl. Nr. L 374 vom 31. 12. 1991 S. 7, sind oder“
  * § 189a Z 1 lit d: „Unternehmen, die ungeachtet ihrer Rechtsform in einem Bundesgesetz unter Verweis auf diese Bestimmung als solche bezeichnet werden;“
  * § 189a Z 2: „Beteiligung: Anteile an einem anderen Unternehmen, die dazu bestimmt sind, dem eigenen Geschäftsbetrieb durch Herstellung einer dauernden Verbindung zu diesem Unternehmen zu dienen; dabei ist es gleichgültig, ob die Anteile in Wertpapieren verbrieft sind oder nicht; es wird eine Beteiligung an einem anderen Unternehmen vermutet, wenn der Anteil am Kapital 20% beträgt oder darüber liegt; § 244 Abs. 4 und 5 über die Berechnung der Anteile ist anzuwenden; die Beteiligung als unbeschränkt haftender Gesellschafter an einer Personengesellschaft gilt stets als Beteiligung;“
  * § 189a Z 3: „beizulegender Wert: der Betrag, den ein Erwerber des gesamten Unternehmens im Rahmen des Gesamtkaufpreises für den betreffenden Vermögensgegenstand oder die betreffende Schuld ansetzen würde; dabei ist davon auszugehen, dass der Erwerber das Unternehmen fortführt;“
  * § 189a Z 4: „beizulegender Zeitwert: der Börsenkurs oder Marktpreis; im Fall von Finanzinstrumenten, deren Marktpreis sich als Ganzes nicht ohne weiteres ermitteln lässt, der aus den Marktpreisen der einzelnen Bestandteile des Finanzinstruments oder dem Marktpreis für ein gleichartiges Finanzinstrument abgeleitete Wert; falls sich bei Finanzinstrumenten ein verlässlicher Markt nicht ohne weiteres ermitteln lässt, der mit Hilfe allgemein anerkannter Bewertungsmodelle und -methoden bestimmte Wert, sofern diese Modelle und Methoden eine angemessene Annäherung an den Marktpreis gewährleisten;“
  * § 189a Z 5: „Umsatzerlöse: die Beträge, die sich aus dem Verkauf von Produkten und der Erbringung von Dienstleistungen nach Abzug von Erlösschmälerungen und der Umsatzsteuer sowie von sonstigen direkt mit dem Umsatz verbundenen Steuern ergeben; für Versicherungsunternehmen nach Z 1 lit. c gilt als Umsatzerlöse die Summe der Posten 1. a) aa) gemäß § 146 Abs. 2 bis 4 VAG 2016, für Kreditinstitute nach Z 1 lit. b gilt als Umsatzerlöse das Gesamtergebnis der in den Z 1, 3, 4, 6 und 7 der Anlage 2 zu § 43 BWG angeführten Posten;“
  * § 189a Z 6: „Mutterunternehmen: ein Unternehmen, das ein oder mehrere Tochterunternehmen im Sinn des § 244 beherrscht;“
  * § 189a Z 7: „Tochterunternehmen: ein Unternehmen, das von einem Mutterunternehmen im Sinn des § 244 unmittelbar oder mittelbar beherrscht wird;“
  * § 189a Z 8: „verbundene Unternehmen: zwei oder mehrere Unternehmen innerhalb einer Gruppe, wobei eine Gruppe das Mutterunternehmen und alle Tochterunternehmen bilden;“
  * § 189a Z 8a: „große Gruppe: eine Gruppe, auf die die Merkmale des § 246 Abs. 1 unter Bedachtnahme auf Abs. 2 nicht zutreffen;“
  * § 189a Z 9: „assoziiertes Unternehmen: ein Unternehmen, an dem ein anderes Unternehmen eine Beteiligung hält und dessen Geschäfts- und Finanzpolitik durch das andere Unternehmen maßgeblich beeinflusst wird; es wird vermutet, dass ein Unternehmen einen maßgeblichen Einfluss auf ein anderes Unternehmen ausübt, sofern jenes Unternehmen 20% oder mehr der Stimmrechte der Aktionäre oder Gesellschafter dieses Unternehmens besitzt;“
  * § 189a Z 10 Satz 1: „wesentlich: der Status von Informationen, wenn vernünftigerweise zu erwarten ist, dass ihre Auslassung oder fehlerhafte Angabe Entscheidungen beeinflusst, die Nutzer auf der Grundlage des Jahres- oder Konzernabschlusses treffen.“
  * § 189a Z 10 Satz 2: „Die Wesentlichkeit ist von der Größe oder der spezifischen Eigenschaft des Postens oder der Fehlerhaftigkeit der Angabe abhängig.“
  * § 189a Z 10 Satz 3: „Selbst wenn ein einzelner Posten für sich genommen als unwesentlich angesehen werden kann, können mehrere unwesentliche gleichartige Posten zusammen als wesentlich gelten;“
  * § 189a Z 11 Satz 1: „Investmentunternehmen:“
  * § 189a Z 11 lit a: „Unternehmen, deren einziger Zweck darin besteht, ihre Mittel in Wertpapieren oder Immobilien verschiedener Art oder in anderen Werten anzulegen mit dem einzigen Ziel, das Risiko der Investitionen zu verteilen und ihre Aktionäre oder Gesellschafter an dem Gewinn aus der Verwaltung ihres Vermögens zu beteiligen;“
  * § 189a Z 11 lit b: „Unternehmen, die mit Unternehmen nach lit. a mit festem Kapital verbunden sind, sofern der einzige Zweck dieser verbundenen Unternehmen darin besteht, voll eingezahlte Anteile, die von den Unternehmen nach lit. a ausgegeben worden sind, zu erwerben, unbeschadet des Artikels 22 Absatz 1 Buchstabe h der Richtlinie 2012/30/EU zur Koordinierung der Schutzbestimmungen, die in den Mitgliedstaaten den Gesellschaften im Sinne des Artikels 54 Absatz 2 des Vertrages über die Arbeitsweise der Europäischen Union im Interesse der Gesellschafter sowie Dritter für die Gründung der Aktiengesellschaft sowie für die Erhaltung und Änderung ihres Kapitals vorgeschrieben sind, um diese Bestimmungen gleichwertig zu gestalten, ABl. Nr. L 315 vom 14. 11. 2012 S. 74;“
  * § 189a Z 12: „Beteiligungsgesellschaft: Unternehmen, deren einziger Zweck darin besteht, Beteiligungen an anderen Unternehmen zu erwerben sowie die Verwaltung und Verwertung dieser Beteiligungen wahrzunehmen, ohne dass sie unmittelbar oder mittelbar in die Verwaltung dieser Unternehmen eingreifen, unbeschadet der Rechte, die ihnen in ihrer Eigenschaft als Anteilsinhaber zustehen;“
  * § 189a Z 13: „Nachhaltigkeitsaspekte: Umwelt-, Sozial- und Menschenrechtsfaktoren sowie Governance-Faktoren, einschließlich Nachhaltigkeitsfaktoren im Sinne von Artikel 2 Nummer 24 der Verordnung (EU) 2019/2088 über nachhaltigkeitsbezogene Offenlegungspflichten im Finanzdienstleistungssektor, ABl. Nr. L 317 vom 9.12.2019 S. 1;“
  * § 189a Z 14: „unabhängiger Erbringer von Prüfungsleistungen: eine Konformitätsbewertungsstelle, die gemäß der Verordnung (EG) Nr. 765/2008 über die Vorschriften für die Akkreditierung und zur Aufhebung der Verordnung (EWG) Nr. 339/93 des Rates, ABl. Nr. L 218 vom 13.08.2008 S. 30, für die in § 268 Abs. 1 Z 2 genannte Konformitätsbewertung akkreditiert ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 189a (1 Treffer). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0134442** (`ECLI:AT:OGH0002:2023:RS0134442`, 6 Ob 178/22b, 28. 6. 2023), zu § 189a Z 7: »Ein Unternehmen, demgegenüber eine Aktiengesellschaft, die Aktien ausgibt, (allein) keinen der Tatbestände nach § 244 Abs 1 oder 2 UGB erfüllt, unterliegt nicht dem Zeichnungsverbot des § 51 Abs 2 AktG.«
  Der Rechtssatz stützt, dass ein Tochterunternehmen nur bei Beherrschung im Sinn des § 244 vorliegt, nicht schon bei jeder Beteiligung: Das Modell führt die Tochter nur über die Beherrschung (`tochterunternehmen`), nie über die Beteiligungsquote.

## Spannungen

* **Wortlautfrage zu Z 1 lit d:** „in einem Bundesgesetz unter Verweis auf diese Bestimmung als solche bezeichnet“: Welche Bundesgesetze das tun, sagt § 189a nicht; das Modell nimmt es als Tatsache (Feld „gesetzlich bezeichnet“ des Eingabetyps).
* **Wortlautfrage zu Z 2 und Z 9:** Die Vermutung bei 20 % ist widerlegbar („wird vermutet“); das Modell lässt sie durch die Entscheidung der Wertung (`nein`) fallen. Wie die Quote nach § 244 Abs 4 und 5 berechnet wird, ist nicht modelliert; der Aufrufer liefert sie in Promille.
* **Wortlautfrage zu Z 8:** „zwei oder mehrere Unternehmen innerhalb einer Gruppe“: Das Modell verlangt, dass beide zur Gruppe gehören (Mutter oder Tochter desselben Mutterunternehmens) und verschieden sind.

## Befunde

* **Unternehmen von öffentlichem Interesse (`oeffentliches_interesse_lit_b_ausnahme`, `oeffentliches_interesse_lit_a`):** Z 1 lit a bis d; lit b nimmt die Kreditinstitute nach Art 2 Abs 5 der Richtlinie 2013/36/EU aus.
* **Große Kapitalgesellschaft über Z 1 (`oeffentliches_interesse_gross`):** § 221 Abs 3 Satz 2 (in `Rechnungslegung`) behandelt ein Unternehmen von öffentlichem Interesse stets als große Kapitalgesellschaft; die Prüfung folgt aus `klasse`.
* **Die 20-%-Schwelle beidseitig (`beteiligung_schwelle_20_prozent`, `assoziiert_schwelle`):** 199 Promille vermuten nichts, 200 vermuten; die Vermutung ist widerlegbar.
* **Tochter nur durch Beherrschung (`tochter_nur_durch_beherrschung`):** aus dem Wortlaut „beherrscht“; RS0134442 betrifft das Zeichnungsverbot des § 51 Abs 2 AktG und wird nur als Analogie herangezogen.
* **Wesentlichkeit (`wesentlich_summe_gleichartiger`, `wesentlich_einzeln`):** Mehrere unwesentliche gleichartige Posten können zusammen wesentlich sein (Z 10 Satz 3).
* **Umsatzerlöse (`umsatzerloese_allgemein`, `umsatzerloese_versicherung_kreditinstitut`):** Abzug von Erlösschmälerungen und Steuern; für Versicherungsunternehmen und Kreditinstitute die dort genannten Posten.
* **Zeitwert in Stufen (`zeitwert_stufen`):** Börsenkurs oder Marktpreis, abgeleiteter Wert, Bewertungsmodell; kein Marktpreis und kein Finanzinstrument: nicht geregelt.

**Annahmen:** Beträge in ganzen Cent, Quoten in Promille. Die Beherrschung nach § 244 (Mutter- und Tochterunternehmen) ist eine Wertung des Aufrufers; § 244 ist nicht Teil dieses Moduls. Die Tatsachen zu Z 1 lit a bis d (geregelter Markt, Kreditinstitut, Versicherung) liefert der Aufrufer.

## Nicht modelliert

* Einleitungssatz (Satz 1): Geltungsbereich der Begriffe für das Dritte Buch, keine Rechenregel.
* Z 3 (beizulegender Wert): Der Betrag, den ein Erwerber des gesamten Unternehmens ansetzen würde, ist eine Schätzung; er ist Eingabe der Bewertungsmodule, hier gibt es keine Rechenregel.
* Z 13 (Nachhaltigkeitsaspekte): Definition durch Aufzählung von Faktoren und Verweis auf die Verordnung (EU) 2019/2088; keine Rechenregel.
* Die Berechnung der Anteile nach § 244 Abs 4 und 5 (Z 2, Verweis).
* Die Posten nach § 146 Abs 2 bis 4 VAG 2016 und der Anlage 2 zu § 43 BWG (Z 5): Die Summe liefert der Aufrufer.

@nicht-modelliert 10001702/p189a/t1/satz1: Einleitungssatz („Für das Dritte Buch gelten folgende Begriffsbestimmungen“): Geltungsbereich, keine Rechenregel.
@nicht-modelliert 10001702/p189a/z3: Schätzwert (Betrag, den ein Erwerber ansetzen würde): keine Rechenregel, Eingabe der Bewertungsmodule.
@nicht-modelliert 10001702/p189a/z13: Definition durch Aufzählung von Faktoren und Verweis auf die Verordnung (EU) 2019/2088; keine Rechenregel.

## Mutationstest

`oeffentliches_interesse_gross` ist ein Satz für alle Eingaben (Brücke zu `Rechnungslegung.klasse`) und bricht keinen Mutanten; er hängt an der Definition `oeffentlichesInteresse`, die durch `oeffentliches_interesse_lit_a` getestet ist. `umsatzerloese_versicherung_kreditinstitut` ist ein Beispielsatz zu den Rechenfällen der Definition, die Mutanten der Zahlen werden von den Sätzen zu Z 5 getötet. `grosseGruppe` ist die Negation einer Wertung: Ein gültiger Mutant (Weglassen der Negation) ist nur die Identität, die von `verbunden_und_grosse_gruppe` getötet wird. Die Monotoniesätze (`…_monoton`, Schnittstelle `Verfeinerbar`) sind Aussagen für alle Eingaben und brechen keinen Mutanten; sie hängen an den getesteten Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 189a UGB (Begriffsbestimmungen des Dritten Buchs), OGH RS0134442 | `oeffentliches_interesse_lit_a`, `oeffentliches_interesse_lit_b_ausnahme`, `oeffentliches_interesse_gross`, `beteiligung_schwelle_20_prozent`, `assoziiert_schwelle`, `zeitwert_stufen`

namespace AustrianLawLean.UGB.RechnungslegungBegriffe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Z 1: Unternehmen von öffentlichem Interesse -/

/-- Die Tatsachen zu Z 1 lit a bis d. -/
structure OeffentlichesInteresse where
  /-- lit a: übertragbare Wertpapiere sind zum Handel an einem geregelten Markt eines EU- oder EWR-Staats zugelassen. -/
  geregelterMarkt : Bool
  /-- lit b: Kapitalgesellschaft, die Kreditinstitut im Sinn des Art 4 Abs 1 Nr 1 der Verordnung (EU) Nr. 575/2013 ist. -/
  kreditinstitutKapitalgesellschaft : Bool
  /-- lit b: ... mit Ausnahme der in Art 2 Abs 5 der Richtlinie 2013/36/EU genannten Kreditinstitute. -/
  ausnahmeArt2Abs5 : Bool
  /-- lit c: Kapitalgesellschaft, die Versicherungsunternehmen im Sinn des Art 2 Abs 1 der Richtlinie 91/674/EWG ist. -/
  versicherungKapitalgesellschaft : Bool
  /-- lit d: ungeachtet der Rechtsform in einem Bundesgesetz unter Verweis auf diese Bestimmung als solches bezeichnet. -/
  gesetzlichBezeichnet : Bool
  deriving DecidableEq, Repr

/-- Z 1: Unternehmen von öffentlichem Interesse sind die der lit a bis d; die Kreditinstitute nach Art 2 Abs 5 der Richtlinie 2013/36/EU sind aus lit b ausgenommen.
    @key 10001702/p189a/z1/satz1, 10001702/p189a/z1/lita, 10001702/p189a/z1/litb, 10001702/p189a/z1/litc, 10001702/p189a/z1/litd -/
def oeffentlichesInteresse (u : OeffentlichesInteresse) : Bool :=
  u.geregelterMarkt || (u.kreditinstitutKapitalgesellschaft && !u.ausnahmeArt2Abs5) || u.versicherungKapitalgesellschaft ||
    u.gesetzlichBezeichnet

/-! ## Z 2, Z 9: Beteiligung und assoziiertes Unternehmen -/

/-- Eine Vermutung ab 20 % (200 Promille), die der Gegenbeweis (`nein`) widerlegt: ab der Schwelle gilt `ja`, außer der Gegenbeweis ist erbracht; darunter entscheidet die Wertung allein. -/
def vermutungAb20 (promille : Nat) (gegenbeweisOderMerkmal : Wertung) : Wertung :=
  if 200 ≤ promille then (if gegenbeweisOderMerkmal = .nein then .nein else .ja) else gegenbeweisOderMerkmal

/-- Die Tatsachen zur Beteiligung. -/
structure Anteile where
  /-- Der Anteil am Kapital in Promille (Berechnung nach § 244 Abs 4 und 5 durch den Aufrufer). -/
  kapitalPromille : Nat
  /-- Die Anteile sind dazu bestimmt, dem eigenen Geschäftsbetrieb durch Herstellung einer dauernden Verbindung zu dienen (Wertung). -/
  dauerndeVerbindung : Wertung
  /-- Beteiligung als unbeschränkt haftender Gesellschafter an einer Personengesellschaft. -/
  unbeschraenktHaftenderGesellschafter : Bool
  deriving DecidableEq, Repr

/-- Z 2: Beteiligung. Als unbeschränkt haftender Gesellschafter stets; sonst bestimmt die dauernde Verbindung, mit der Vermutung bei 20 % und mehr des Kapitals.
    @key 10001702/p189a/z2 -/
def beteiligung (a : Anteile) : Wertung :=
  if a.unbeschraenktHaftenderGesellschafter then .ja else vermutungAb20 a.kapitalPromille a.dauerndeVerbindung

/-- Z 9: Assoziiertes Unternehmen: eine Beteiligung und maßgeblicher Einfluss auf die Geschäfts- und Finanzpolitik; der Einfluss wird bei 20 % oder mehr der Stimmrechte vermutet.
    @key 10001702/p189a/z9 -/
def assoziiert (a : Anteile) (stimmrechtePromille : Nat) (massgeblicherEinfluss : Wertung) : Wertung :=
  Wertung.und (beteiligung a) (vermutungAb20 stimmrechtePromille massgeblicherEinfluss)

/-! ## Z 4 und Z 5: Zeitwert, Umsatzerlöse -/

/-- Woraus sich der beizulegende Zeitwert ergibt. -/
inductive Zeitwert where
  /-- Börsenkurs oder Marktpreis. -/
  | boersenkursOderMarktpreis
  /-- Bei Finanzinstrumenten: aus den Marktpreisen der Bestandteile oder dem Marktpreis eines gleichartigen Finanzinstruments abgeleitet. -/
  | abgeleitet
  /-- Bei Finanzinstrumenten ohne verlässlichen Markt: nach allgemein anerkannten Bewertungsmodellen. -/
  | bewertungsmodell
  /-- Der Text bestimmt hier keinen Zeitwert. -/
  | nichtGeregelt
  /-- Ob das Bewertungsmodell eine angemessene Annäherung an den Marktpreis gewährleistet, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Z 4: der beizulegende Zeitwert in Stufen.
    @key 10001702/p189a/z4 -/
def zeitwert (marktpreisVorhanden finanzinstrument ableitbar verlaesslicherMarkt : Bool) (modellAngemessen : Wertung) : Zeitwert :=
  if marktpreisVorhanden then .boersenkursOderMarktpreis
  else if !finanzinstrument then .nichtGeregelt
  else if ableitbar then .abgeleitet
  else if verlaesslicherMarkt then .nichtGeregelt
  else
    match modellAngemessen with
    | .ja => .bewertungsmodell
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Die Art des Unternehmens für die Umsatzerlöse. -/
inductive UmsatzArt where
  /-- Verkauf und Dienstleistungen nach Abzug von Erlösschmälerungen und Steuern. -/
  | allgemein (verkauf dienstleistungen erloesschmaelerungen umsatzsteuer sonstigeSteuern : Int)
  /-- Versicherungsunternehmen nach Z 1 lit c: die Summe der Posten 1. a) aa) gemäß § 146 Abs 2 bis 4 VAG 2016. -/
  | versicherung (summe : Int)
  /-- Kreditinstitute nach Z 1 lit b: das Gesamtergebnis der Posten in den Z 1, 3, 4, 6 und 7 der Anlage 2 zu § 43 BWG. -/
  | kreditinstitut (gesamtergebnis : Int)
  deriving DecidableEq, Repr

/-- Z 5: Umsatzerlöse in Cent.
    @key 10001702/p189a/z5 -/
def umsatzerloese : UmsatzArt → Int
  | .allgemein v d e u s => v + d - e - u - s
  | .versicherung s => s
  | .kreditinstitut g => g

/-! ## Z 6 bis 8a: Gruppe -/

/-- Z 6: Mutterunternehmen: beherrscht ein oder mehrere Tochterunternehmen im Sinn des § 244 (jede Beherrschung ist eine Wertung).
    @key 10001702/p189a/z6 -/
def mutterunternehmen (beherrschungen : List Wertung) : Wertung :=
  beherrschungen.foldl Wertung.oder .nein

/-- Z 7: Tochterunternehmen: wird von einem Mutterunternehmen unmittelbar oder mittelbar beherrscht; eine bloße Beteiligung genügt nicht (Wortlaut „beherrscht“; Analogie zu RS0134442, das das Zeichnungsverbot des § 51 Abs 2 AktG betrifft).
    @key 10001702/p189a/z7 -/
def tochterunternehmen (unmittelbarBeherrscht mittelbarBeherrscht : Wertung) : Wertung :=
  Wertung.oder unmittelbarBeherrscht mittelbarBeherrscht

/-- Z 8: Verbundene Unternehmen: zwei oder mehrere Unternehmen innerhalb einer Gruppe, die aus dem Mutterunternehmen und allen Tochterunternehmen besteht.
    `a` und `b` sind die Wertungen: gehört zur Gruppe (Mutter oder Tochter); die beiden müssen verschiedene Unternehmen sein.
    @key 10001702/p189a/z8 -/
def verbunden (a b : Wertung) (verschieden : Bool) : Wertung :=
  if verschieden then Wertung.und a b else .nein

/-- Z 8a: Große Gruppe: eine Gruppe, auf die die Merkmale des § 246 Abs 1 unter Bedachtnahme auf Abs 2 nicht zutreffen.
    @key 10001702/p189a/z8a -/
def grosseGruppe (merkmaleParagraph246Zutreffend : Wertung) : Wertung := Wertung.nicht merkmaleParagraph246Zutreffend

/-! ## Z 10 bis 12, Z 14 -/

/-- Z 10: wesentlich: Eine Information ist wesentlich, wenn ihre Auslassung oder fehlerhafte Angabe Nutzerentscheidungen beeinflusst (Satz 1; abhängig von Größe oder Eigenschaft, Satz 2); auch
    mehrere unwesentliche gleichartige Posten können zusammen wesentlich sein (Satz 3). `einzeln` sind die Wertungen der einzelnen Posten, `zusammen` die der gleichartigen Posten gemeinsam.
    @key 10001702/p189a/z10/satz1, 10001702/p189a/z10/satz2, 10001702/p189a/z10/satz3 -/
def wesentlich (einzeln : List Wertung) (zusammen : Wertung) : Wertung :=
  Wertung.oder (einzeln.foldl Wertung.oder .nein) zusammen

/-- Z 11: Investmentunternehmen: lit a (einziger Zweck: Mittel anzulegen mit dem einzigen Ziel der Risikoverteilung und Gewinnbeteiligung) oder lit b (mit festem Kapital verbundene
    Unternehmen mit dem einzigen Zweck, voll eingezahlte Anteile der Unternehmen nach lit a zu erwerben).
    @key 10001702/p189a/z11/satz1, 10001702/p189a/z11/lita, 10001702/p189a/z11/litb -/
def investmentunternehmen (einzigerZweckAnlageRisikoverteilung verbundenFestesKapitalEinzigerZweckErwerb : Bool) : Bool :=
  einzigerZweckAnlageRisikoverteilung || verbundenFestesKapitalEinzigerZweckErwerb

/-- Z 12: Beteiligungsgesellschaft: der einzige Zweck ist, Beteiligungen zu erwerben, zu verwalten und zu verwerten, ohne unmittelbar oder mittelbar in die Verwaltung dieser Unternehmen einzugreifen
    (unbeschadet der Rechte als Anteilsinhaber).
    @key 10001702/p189a/z12 -/
def beteiligungsgesellschaft (einzigerZweck : Bool) (greiftEin : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einzigerZweck) (Wertung.nicht greiftEin)

/-- Z 14: unabhängiger Erbringer von Prüfungsleistungen: eine Konformitätsbewertungsstelle, die nach der Verordnung (EG) Nr. 765/2008 für die in § 268 Abs 1 Z 2 genannte Konformitätsbewertung akkreditiert ist.
    @key 10001702/p189a/z14 -/
def unabhaengigerErbringer (konformitaetsbewertungsstelle akkreditiert : Bool) : Bool :=
  konformitaetsbewertungsstelle && akkreditiert

/-! ## Sätze -/

/-- Z 1 lit a: Ein Unternehmen mit zugelassenen Wertpapieren ist von öffentlichem Interesse; ohne irgendeine lit nicht. -/
theorem oeffentliches_interesse_lit_a :
    oeffentlichesInteresse ⟨true, false, false, false, false⟩ = true ∧
    oeffentlichesInteresse ⟨false, false, false, false, false⟩ = false ∧
    oeffentlichesInteresse ⟨false, false, false, true, false⟩ = true ∧
    oeffentlichesInteresse ⟨false, false, false, false, true⟩ = true := by decide

/-- Z 1 lit b: Ein Kreditinstitut ist es, außer es fällt unter die Ausnahme des Art 2 Abs 5 der Richtlinie 2013/36/EU. -/
theorem oeffentliches_interesse_lit_b_ausnahme :
    oeffentlichesInteresse ⟨false, true, false, false, false⟩ = true ∧
    oeffentlichesInteresse ⟨false, true, true, false, false⟩ = false := by decide

/-- Z 1 mit § 221 Abs 3 Satz 2 (`Rechnungslegung`): Ein Unternehmen von öffentlichem Interesse ist stets eine große Kapitalgesellschaft, auch bei kleinen Merkmalen. -/
theorem oeffentliches_interesse_gross (u : OeffentlichesInteresse) (h : oeffentlichesInteresse u = true) :
    AustrianLawLean.UGB.Rechnungslegung.klasse
      { bilanzsumme := 0, umsatz := 0, arbeitnehmer := 0, oeffentlichesInteresse := oeffentlichesInteresse u } = .gross := by
  simp [AustrianLawLean.UGB.Rechnungslegung.klasse, AustrianLawLean.UGB.Rechnungslegung.klasseAus, h]

/-- Z 2: Die Vermutung bei 20 % beidseitig: 199 Promille vermuten nichts (ohne dauernde Verbindung `offen`), 200 Promille vermuten eine Beteiligung; der Gegenbeweis widerlegt; die dauernde
    Verbindung genügt auch bei kleiner Quote; der unbeschränkt haftende Gesellschafter hat stets eine Beteiligung. -/
theorem beteiligung_schwelle_20_prozent :
    beteiligung ⟨199, .offen, false⟩ = .offen ∧ beteiligung ⟨200, .offen, false⟩ = .ja ∧
    beteiligung ⟨200, .nein, false⟩ = .nein ∧ beteiligung ⟨199, .ja, false⟩ = .ja ∧ beteiligung ⟨0, .nein, true⟩ = .ja := by decide

/-- Z 9: Die Schwelle der Stimmrechte beidseitig: 199 Promille vermuten keinen maßgeblichen Einfluss (offen), 200 Promille schon; ohne Beteiligung nie. -/
theorem assoziiert_schwelle :
    assoziiert ⟨300, .ja, false⟩ 199 .offen = .offen ∧ assoziiert ⟨300, .ja, false⟩ 200 .offen = .ja ∧
    assoziiert ⟨300, .ja, false⟩ 200 .nein = .nein ∧ assoziiert ⟨10, .nein, false⟩ 500 .ja = .nein := by decide

/-- Z 4: Die Stufen beidseitig: Marktpreis geht vor; ohne Marktpreis und Finanzinstrument ist nichts bestimmt; abgeleitet vor Modell; das Modell nur ohne verlässlichen Markt und bei angemessener
    Annäherung, `offen` bei offener Angemessenheit. -/
theorem zeitwert_stufen :
    zeitwert true false false false .ja = .boersenkursOderMarktpreis ∧ zeitwert false false true true .ja = .nichtGeregelt ∧
    zeitwert false true true true .ja = .abgeleitet ∧ zeitwert false true false false .ja = .bewertungsmodell ∧
    zeitwert false true false false .offen = .offen ∧ zeitwert false true false false .nein = .nichtGeregelt ∧
    zeitwert false true false true .ja = .nichtGeregelt := by decide

/-- Z 5: Umsatzerlöse allgemein: Verkauf plus Dienstleistungen minus Erlösschmälerungen, Umsatzsteuer und sonstige Steuern. -/
theorem umsatzerloese_allgemein :
    umsatzerloese (.allgemein 1000 500 100 200 50) = 1150 ∧ umsatzerloese (.allgemein 0 0 0 0 0) = 0 ∧
    umsatzerloese (.allgemein 100 0 0 0 0) = 100 ∧ umsatzerloese (.allgemein 0 100 0 0 0) = 100 ∧
    umsatzerloese (.allgemein 0 0 100 0 0) = -100 ∧ umsatzerloese (.allgemein 0 0 0 100 0) = -100 ∧
    umsatzerloese (.allgemein 0 0 0 0 100) = -100 := by decide

/-- Z 5: Für Versicherungsunternehmen und Kreditinstitute gelten die dort genannten Posten. -/
theorem umsatzerloese_versicherung_kreditinstitut :
    umsatzerloese (.versicherung 777) = 777 ∧ umsatzerloese (.kreditinstitut 555) = 555 := by decide

/-- Z 6: Mutterunternehmen ist, wer mindestens ein Tochterunternehmen beherrscht; ohne Beherrschung nicht, mit offener nur offen. -/
theorem mutter_mindestens_eine :
    mutterunternehmen [.nein, .ja] = .ja ∧ mutterunternehmen [] = .nein ∧ mutterunternehmen [.nein, .offen] = .offen ∧
    mutterunternehmen [.offen, .ja] = .ja := by decide

/-- Z 7 (Wortlaut „beherrscht“, Analogie zu RS0134442): Eine Tochter ist nur, wer beherrscht wird, unmittelbar oder mittelbar. -/
theorem tochter_nur_durch_beherrschung :
    tochterunternehmen .nein .nein = .nein ∧ tochterunternehmen .nein .ja = .ja ∧ tochterunternehmen .ja .nein = .ja ∧
    tochterunternehmen .offen .nein = .offen := by decide

/-- Z 8 und Z 8a: Verbundene Unternehmen sind zwei verschiedene der Gruppe; die große Gruppe ist die, auf die die Merkmale des § 246 nicht zutreffen. -/
theorem verbunden_und_grosse_gruppe :
    verbunden .ja .ja true = .ja ∧ verbunden .ja .ja false = .nein ∧ verbunden .ja .nein true = .nein ∧
    verbunden .ja .offen true = .offen ∧
    grosseGruppe .ja = .nein ∧ grosseGruppe .nein = .ja ∧ grosseGruppe .offen = .offen := by decide

/-- Z 10 Satz 3: Mehrere einzeln unwesentliche gleichartige Posten können zusammen wesentlich sein. -/
theorem wesentlich_summe_gleichartiger :
    wesentlich [.nein, .nein, .nein] .ja = .ja ∧ wesentlich [.nein, .nein] .nein = .nein ∧
    wesentlich [.nein, .nein] .offen = .offen := by decide

/-- Z 10 Satz 1: Ein einzeln wesentlicher Posten macht die Information wesentlich, auch wenn die gleichartigen Posten zusammen unwesentlich wären. -/
theorem wesentlich_einzeln (w : Wertung) : wesentlich [.nein, .ja] w = .ja := by
  cases w <;> decide

/-- Z 11 und Z 12: Investmentunternehmen und Beteiligungsgesellschaft, beidseitig. -/
theorem investment_und_beteiligungsgesellschaft :
    investmentunternehmen true false = true ∧ investmentunternehmen false true = true ∧ investmentunternehmen false false = false ∧
    beteiligungsgesellschaft true .nein = .ja ∧ beteiligungsgesellschaft true .ja = .nein ∧ beteiligungsgesellschaft false .nein = .nein ∧
    beteiligungsgesellschaft true .offen = .offen := by decide

/-- Z 14: Nur eine akkreditierte Konformitätsbewertungsstelle ist ein unabhängiger Erbringer. -/
theorem unabhaengiger_erbringer :
    unabhaengigerErbringer true true = true ∧ unabhaengigerErbringer true false = false ∧
    unabhaengigerErbringer false true = false := by decide

/-- `Zeitwert` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Zeitwert.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Zeitwert := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Zeitwert.offen

/-- **Monotonie (Z 4):** Entscheidet man die Angemessenheit des Bewertungsmodells, verfeinert sich der Zeitwert. -/
theorem zeitwert_modell_monoton : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w => zeitwert false true false false w) := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, zeitwert] <;> (repeat' split) <;> simp_all

end AustrianLawLean.UGB.RechnungslegungBegriffe
