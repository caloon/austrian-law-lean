import AustrianLawLean.Grundlagen.Wertung

/-!
# Wartetastenverluste und Veräußerungsgewinn (§§ 23a, 24 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 23a (`NOR40205185`), § 24 (`NOR40263360`).

Dieses Modul rechnet zwei Vorschriften des Einkommensteuergesetzes durch: Wie viel vom Verlust eines kapitalistischen Mitunternehmers ausgleichsfähig ist und wie ein Wartetastenverlust später verbraucht wird (§ 23a), und wann ein Veräußerungsgewinn entsteht und in welchem Ausmaß der Freibetrag von 7 300 Euro ihn verschont (§ 24). Die Paragraphen davor (§ 0 bis § 23) bearbeitet ein anderes Paket; hier wird nichts davon importiert. Der Progressionsvorteil für Veräußerungsgewinne (§ 37) steht im Modul `EStG.Progressionsermaessigung`.

Zitate:
* **§ 23a EStG 1988:**
  * § 23a Abs 1 Satz 1: „Bei natürlichen Personen sind Verluste eines kapitalistischen Mitunternehmers (Abs. 2) insoweit nicht ausgleichsfähig oder nach § 18 Abs. 6 vortragsfähig (Wartetastenverluste), als dadurch ein negatives steuerliches Kapitalkonto entsteht oder sich erhöht.“
  * § 23a Abs 1 Satz 2: „Dies gilt nicht, soweit die Verluste aus einem Überhang von Sonderbetriebsausgaben entstehen.“
  * § 23a Abs 2: „Ein Gesellschafter ist als kapitalistischer Mitunternehmer anzusehen, wenn er Dritten gegenüber nicht oder eingeschränkt haftet und keine ausgeprägte Mitunternehmerinitiative entfaltet.“
  * § 23a Abs 3 Satz 1: „Für das steuerliche Kapitalkonto nicht zu berücksichtigen sind“
  * § 23a Abs 3 Z 1: „Wirtschaftsgüter, die einem Mitunternehmer oder mehreren Mitunternehmern anteilig zuzurechnen sind und der Mitunternehmerschaft zur Einkünfteerzielung überlassen werden (Sonderbetriebsvermögen) sowie damit in Zusammenhang stehende Aufwendungen und Erträge,“
  * § 23a Abs 3 Z 2: „sonstige Vergütungen iSd § 23 Z 2 (Sonderbetriebseinnahmen) und Sonderbetriebsausgaben,“
  * § 23a Abs 3 Schlussteil: „jeweils einschließlich deren Entnahme oder Einlage.“
  * § 23a Abs 4 Satz 1: „Wartetastenverluste“
  * § 23a Abs 4 Z 1: „sind zu verrechnen mit Gewinnen späterer Wirtschaftsjahre (einschließlich Übergangs- und Veräußerungsgewinnen) oder“
  * § 23a Abs 4 Z 2 Satz 1: „werden zu ausgleichs- und abzugsfähigen Verlusten in Höhe der in einem späteren Wirtschaftsjahr geleisteten Einlagen, soweit sie die Entnahmen übersteigen.“
  * § 23a Abs 4 Z 2 Satz 2: „Dabei sind Entnahmen und Einlagen im Sinne des Abs. 3 nicht zu berücksichtigen.“
  * § 23a Abs 4 Z 2 Satz 3: „Wird der kapitalistische Mitunternehmer zur Haftung herangezogen, gilt dies steuerlich als Einlage.“
  * § 23a Abs 4 Schlussteil: „Wird der kapitalistische Mitunternehmer zu einem unbeschränkten haftenden Gesellschafter gemäß § 128 des Unternehmensgesetzbuches, werden sämtliche Wartetastenverluste ab diesem Veranlagungsjahr zu ausgleichs- und vortragsfähigen Verlusten.“
  * § 23a Abs 5: „Die Abs. 1 bis 4 gelten bei der Gewinnermittlung nach § 4 Abs. 3 entsprechend.“
  * § 23a Abs 6 Satz 1: „In der Einkünftefeststellungserklärung (§ 188 BAO) ist für jeden kapitalistischen Mitunternehmer die Entwicklung des steuerlichen Kapitalkontos und der Wartetastenverluste für das betreffende Wirtschaftsjahr darzustellen.“
  * § 23a Abs 6 Satz 2: „Bei Einkünften aus ausländischen Mitunternehmerschaften hat eine entsprechende Darstellung in einer Beilage zur Einkommensteuererklärung des Beteiligten zu erfolgen.“
* **§ 24 EStG 1988:**
  * § 24 Abs 1 Satz 1: „Veräußerungsgewinne sind Gewinne, die erzielt werden bei“
  * § 24 Abs 1 Z 1 Satz 1: „der Veräußerung“
  * § 24 Abs 1 Z 1 Strich 1: „des ganzen Betriebes“
  * § 24 Abs 1 Z 1 Strich 2: „eines Teilbetriebes“
  * § 24 Abs 1 Z 1 Strich 3: „eines Anteiles eines Gesellschafters, der als Unternehmer (Mitunternehmer) des Betriebes anzusehen ist“
  * § 24 Abs 1 Z 2: „der Aufgabe des Betriebes (Teilbetriebes).“
  * § 24 Abs 2 Satz 1: „Veräußerungsgewinn im Sinne des Abs. 1 ist der Betrag, um den der Veräußerungserlös nach Abzug der Veräußerungskosten den Wert des Betriebsvermögens oder den Wert des Anteils am Betriebsvermögen übersteigt.“
  * § 24 Abs 2 Satz 2: „Dieser Gewinn ist für den Zeitpunkt der Veräußerung oder der Aufgabe nach § 4 Abs. 1 oder § 5 zu ermitteln.“
  * § 24 Abs 2 Satz 3: „Im Falle des Ausscheidens eines Gesellschafters, der als Unternehmer (Mitunternehmer) des Betriebes anzusehen ist, ist als Veräußerungsgewinn jedenfalls der Betrag seines negativen Kapitalkontos zu erfassen, den er nicht auffüllen muß.“
  * § 24 Abs 3 Satz 1: „Werden die einzelnen dem Betrieb gewidmeten Wirtschaftsgüter im Rahmen der Aufgabe des Betriebes veräußert, so sind die Veräußerungserlöse anzusetzen.“
  * § 24 Abs 3 Satz 2: „Werden die Wirtschaftsgüter nicht veräußert, so ist der gemeine Wert im Zeitpunkt ihrer Überführung ins Privatvermögen anzusetzen.“
  * § 24 Abs 3 Satz 3: „Für Grundstücke im Sinne des § 30 Abs. 1 ist § 6 Z 4 anzuwenden.“
  * § 24 Abs 3 Satz 4: „Bei Aufgabe eines Betriebes, an dem mehrere Personen beteiligt waren, ist für jeden einzelnen Beteiligten der gemeine Wert jener Wirtschaftsgüter anzusetzen, die er bei der Auseinandersetzung erhalten hat.“
  * § 24 Abs 4 Satz 1: „Der Veräußerungsgewinn ist nur insoweit steuerpflichtig, als er bei der Veräußerung (Aufgabe) des ganzen Betriebes den Betrag von 7 300 Euro und bei der Veräußerung (Aufgabe) eines Teilbetriebes oder eines Anteiles am Betriebsvermögen den entsprechenden Teil von 7 300 Euro übersteigt.“
  * § 24 Abs 4 Satz 2: „Der Freibetrag steht nicht zu,“
  * § 24 Abs 4 Strich 1: „wenn von der Progressionsermäßigung nach § 37 Abs. 2 oder Abs. 3 Gebrauch gemacht wird,“
  * § 24 Abs 4 Strich 2: „wenn die Veräußerung unter § 37 Abs. 5 fällt oder“
  * § 24 Abs 4 Strich 3: „wenn die Progressionsermäßigung nach § 37 Abs. 7 ausgeschlossen ist.“
  * § 24 Abs 5: „Die Einkommensteuer vom Veräußerungsgewinn wird im Ausmaß der sonst entstehenden Doppelbelastung der stillen Reserven auf Antrag ermäßigt oder erlassen, wenn der Steuerpflichtige den Betrieb oder Teilbetrieb oder den Anteil am Betriebsvermögen innerhalb der letzten drei Jahre vor der Veräußerung (Aufgabe) erworben und infolge des Erwerbes Erbschafts- oder Schenkungssteuer, Grunderwerbsteuer oder Stiftungseingangssteuer entrichtet hat.“
  * § 24 Abs 6: „Wird der Betrieb aufgegeben und werden aus diesem Anlass Gebäudeteile (Gebäude) ins Privatvermögen übernommen, können diese – abweichend von § 6 Z 4 – auf Antrag mit dem gemeinen Wert gemäß Abs. 3 angesetzt werden, wenn einer der in § 37 Abs. 5 Z 1 bis 3 genannten Fälle vorliegt.“
  * § 24 Abs 7 Satz 1: „Ein Veräußerungsgewinn ist nicht zu ermitteln, soweit das Umgründungssteuergesetz eine Buchwertfortführung vorsieht.“
  * § 24 Abs 7 Satz 2: „Fällt die gesellschaftsvertragliche Übertragung von (Teil)Betrieben oder Mitunternehmeranteilen nicht unter Art. IV oder Art. V des Umgründungssteuergesetzes, ist der Veräußerungsgewinn auf den nach dem Umgründungssteuergesetz maßgeblichen Stichtag zu beziehen; dabei ist § 32 Abs. 3 sinngemäß anzuwenden, wobei die bisherigen Buchwerte fortzuführen sind, soweit das Vermögen dem Übertragenden weiterhin zuzurechnen ist (Art. IV des Umgründungssteuergesetzes) oder dem Übernehmenden bereits bisher zuzurechnen war (Art. V des Umgründungssteuergesetzes).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 23a (0 Treffer), § 24 (2 Treffer). Nicht abgefragt: VwGH und VfGH.

* § 24, OGH **RS0114748** (`ECLI:AT:OGH0002:2001:RS0114748`, 13Os57/00; 8Ob92/02s; 2002-11-28): »Ertragssteuerrechtlich kommt es bei atypisch stillen Gesellschaftern (wie bei Kommanditisten) insoweit zu einer Verlustzuweisung, als diese zu einem negativen Kapitalkonto führt und die Gesellschafter dafür nicht einzustehen haben. Da § 24 Abs 2 EStG 1988 für alle Mitunternehmer Geltung hat (also auch für beschränkt haftende Kommanditisten und atypische stille Gesellschafter), muss bei allen ein negatives Kapitalkonto möglich sein; dies setzt aber wiederum voraus, dass dem beschränkt Haftenden - den Negativstand des Kapitalkontos bewirkende - Verluste zugerechnet werden, auch wenn er handelsrechtlich nur beschränkt haftet.« Einordnung: bestätigt, dass auch beschränkt Haftende ein negatives Kapitalkonto haben können; das ist die Voraussetzung, unter der § 23a Abs 1 überhaupt ansetzt. Der Rechtssatz sagt nichts zu den Wartetastenverlusten selbst; das Modell übernimmt aus ihm nur, dass das Kapitalkonto negativ sein kann (`Int`). Wann § 23a in Kraft trat, ist hier nicht geprüft.
* § 24, OGH **RS0117186** (`ECLI:AT:OGH0002:2002:RS0117186`, 8Ob92/02s; 2002-11-28): »Weder der Bestand eines negativen Kapitalkontos an sich noch die Konkurseröffnung über die KG sind für das Entstehen eines zu versteuernden Veräußerungsgewinnes relevant, da in diesen Zeitpunkten noch eine Fortführung - zB Auffüllung des negativen Kapitalkontos durch spätere Gewinnzuweisung oder Sanierung durch Zwangsausgleich - theoretisch möglich wäre. Erst wenn beim endgültigen Ausscheiden eines Gesellschafters bzw der Vollbeendigung der Gesellschaft ein negatives Kapitalkonto besteht, das nicht aufgefüllt werden muss, ist der die Abgabenpflicht auslösende Sachverhalt verwirklicht. Die Einkommensteuerforderung für einen erst während des Konkurses des Gemeinschuldners durch Liquidation einer KG mit negativem Kapitalkonto des Gemeinschuldners (als Kommanditist ohne Auffüllungsverpflichtung) entstandenen Veräußerungsgewinn ist weder Masse- noch Konkursforderung, sondern eine Forderung gegen das konkursfreie Vermögen des Gemeinschuldners.« Einordnung: trägt Abs 2 Satz 3: Das negative Kapitalkonto löst erst beim endgültigen Ausscheiden oder bei der Vollbeendigung einen Veräußerungsgewinn aus, nicht schon durch den Bestand oder die Konkurseröffnung (`gewinnAusNegativemKapitalkonto`, `rs0117186_vor_ausscheiden_kein_gewinn`).

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung in den modellierten Teilen.

## Befunde

* Der Wartetastenverlust nach § 23a Abs 1 wird nur durch das positive Kapitalkonto begrenzt: Genau in Höhe des Kapitalkontos ist der Verlust ausgleichsfähig, ein Cent mehr ist Wartetastenverlust (`grenzfall_kapitalkonto`). Bei einem Kapitalkonto von null oder darunter ist der ganze Verlust (ohne Sonderbetriebsausgaben-Überhang) Wartetastenverlust (`negatives_kapitalkonto_wartetaste`).
* Der Freibetrag des § 24 Abs 4 ist ein Freibetrag, keine Freigrenze: 7 300 Euro Gewinn sind steuerfrei, ein Cent mehr ist mit einem Cent steuerpflichtig (`freibetrag_grenzfall`). Er entfällt vollständig, sobald einer der drei Gründe des Satzes 2 zutrifft (`jeder_ausschluss_genuegt`).
* Für Teilbetriebe und Anteile nennt Abs 4 „den entsprechenden Teil von 7 300 Euro“, aber keinen Maßstab; das Modell nimmt einen Bruch als Eingabe und gibt bei fehlendem Maßstab `none` zurück (`freibetrag_teilbetrieb`).

**Annahmen:** Das steuerliche Kapitalkonto ist als Eingabe schon nach § 23a Abs 3 bereinigt (Abs 3 selbst ist nicht nachgerechnet). Beträge sind ganze Cent; Verlust, Gewinn und Kapitalkonto sind Eingaben ohne Voreinstellung. Ob ein Gesellschafter kapitalistischer Mitunternehmer ist, beantwortet `kapitalistischerMitunternehmer` nur aus zwei Wertungen; `verlustAufteilenFuer` unterscheidet nur zwischen natürlichen Personen und allen anderen. Die Verrechnungsreihenfolge mehrerer Wartetastenverluste aus verschiedenen Jahren und der Zusammenhang mit dem Verlustvortrag nach § 18 Abs 6 sind nicht modelliert. Beim Veräußerungsgewinn ist `wert` der Buchwert (Wert des Betriebsvermögens oder des Anteils) zum Veräußerungszeitpunkt.

## Nicht modelliert

* @nicht-modelliert p23a/abs3: Abs 3 bestimmt, was für das steuerliche Kapitalkonto nicht zu berücksichtigen ist (Sonderbetriebsvermögen, Sonderbetriebseinnahmen und -ausgaben samt Entnahme und Einlage); das Modell erhält das Kapitalkonto bereits bereinigt als Eingabe, die Abgrenzung selbst ist eine Buchführungsfrage ohne Rechenregel.
* @nicht-modelliert p23a/abs5: Verweis: Abs 1 bis 4 gelten bei der Einnahmen-Ausgaben-Rechnung (§ 4 Abs 3) entsprechend; die Rechnung ist dieselbe, nur die Eingaben stammen aus der Einnahmen-Ausgaben-Rechnung.
* @nicht-modelliert p23a/abs6: Erklärungspflicht (Darstellung der Entwicklung des Kapitalkontos und der Wartetastenverluste in der Einkünftefeststellungserklärung bzw. einer Beilage): Verfahrensvorschrift ohne Rechenregel.
* @nicht-modelliert p24/abs3/satz3: Verweis: Für Grundstücke im Sinn des § 30 Abs 1 ist § 6 Z 4 anzuwenden (Bewertung bei Entnahme); die Bewertung selbst steht nicht in diesem Modul.
* @nicht-modelliert p24/abs3/satz4: Aufteilung des gemeinen Werts bei der Aufgabe eines Betriebes mehrerer Beteiligter nach dem Gesellschaftsanteil: Zuordnung eines Vermögens auf Personen, die das Modell als Eingabe `wert` je Beteiligtem voraussetzt.
* @nicht-modelliert p24/abs5: Ermäßigung oder Erlass „im Ausmaß der sonst entstehenden Doppelbelastung“ auf Antrag: Das Ausmaß hängt von den entrichteten Erwerbsteuern ab und lässt sich nicht aus dem Text berechnen; Antragsvorschrift mit Ermessenscharakter.
* @nicht-modelliert p24/abs6: Wahlrecht (Antrag), Gebäudeteile bei Betriebsaufgabe mit dem gemeinen Wert statt nach § 6 Z 4 anzusetzen; Verweis auf § 37 Abs 5 Z 1 bis 3, die in `EStG.Progressionsermaessigung` stehen. Die Bewertung selbst ist keine eigene Rechenregel.
* @nicht-modelliert p24/abs7: Verweis auf das Umgründungssteuergesetz (Buchwertfortführung) und Abgrenzung der gesellschaftsvertraglichen Übertragung von Betrieben oder Mitunternehmeranteilen; Umgründungsrecht ist nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23a, 24 EStG 1988, RS0114748, RS0117186 | `grenzfall_kapitalkonto`, `wartetaste_nur_ueber_kapitalkonto`, `haftungswechsel_loest_alles`, `freibetrag_grenzfall`

namespace AustrianLawLean.EStG.Mitunternehmerverluste

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 23a: kapitalistischer Mitunternehmer und Wartetastenverlust -/

/-- Wer ist kapitalistischer Mitunternehmer? Abs 2:
    Ein Gesellschafter ist es, „wenn er Dritten gegenüber nicht oder eingeschränkt haftet und keine ausgeprägte Mitunternehmerinitiative entfaltet“ (beide Merkmale zusammen). Beide Merkmale sind unbestimmt und daher `Wertung`; fehlt eines feststehend, ist das
    Ergebnis `nein`, auch wenn das andere offen ist (feststehend schlägt offen).
    @key p23a/abs2 -/
def kapitalistischerMitunternehmer (haftetBeschraenkt initiativeAusgepraegt : Wertung) : Wertung :=
  Wertung.und haftetBeschraenkt (Wertung.nicht initiativeAusgepraegt)

/-- Der Ausgang der Verlustaufteilung eines Wirtschaftsjahres: der ausgleichsfähige Teil und der
    Wartetastenverlust (alles in Cent). -/
structure Aufteilung where
  ausgleichsfaehig : Nat
  wartetaste : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 und 2: Der Verlust eines kapitalistischen Mitunternehmers (natürliche Person) ist
    „insoweit nicht ausgleichsfähig oder nach § 18 Abs. 6 vortragsfähig (Wartetastenverluste), als
    dadurch ein negatives steuerliches Kapitalkonto entsteht oder sich erhöht“. Mit dem
    steuerlichen Kapitalkonto `kapitalkonto` zu Beginn des Jahres (nach Abs 3 bereinigt, in Cent)
    ist daher höchstens der Betrag des positiven Kapitalkontos ausgleichsfähig. Verluste aus einem
    Überhang von Sonderbetriebsausgaben (`sonderbetriebsausgabenUeberhang`) sind davon
    ausgenommen (Satz 2) und bleiben ausgleichsfähig. `verlust` ist der Verlust ohne diesen
    Überhang (der Überhang wird zusätzlich übergeben und nicht doppelt gezählt; ein Aufrufer mit
    dem Gesamtverlust muss ihn vorher abziehen).
    @key p23a/abs1 -/
def verlustAufteilen (kapitalkonto : Int) (verlust sonderbetriebsausgabenUeberhang : Nat) :
    Aufteilung :=
  let frei : Nat := if kapitalkonto ≤ 0 then 0 else min verlust kapitalkonto.toNat
  { ausgleichsfaehig := frei + sonderbetriebsausgabenUeberhang
    wartetaste := verlust - frei }

/-- Abs 1 gilt nur für natürliche Personen; für andere Gesellschafter ist der Verlust voll
    ausgleichsfähig, soweit § 23a überhaupt einschlägig wäre (das Modell sagt zu anderen
    Rechtsträgern nichts über andere Beschränkungen). -/
def verlustAufteilenFuer (natuerlichePerson : Bool) (kapitalkonto : Int)
    (verlust sonderbetriebsausgabenUeberhang : Nat) : Aufteilung :=
  if natuerlichePerson then verlustAufteilen kapitalkonto verlust sonderbetriebsausgabenUeberhang
  else { ausgleichsfaehig := verlust + sonderbetriebsausgabenUeberhang, wartetaste := 0 }

/-- Grenzfall beidseitig: Genau in Höhe des positiven Kapitalkontos ist der Verlust ausgleichsfähig,
    ein Cent mehr ist Wartetastenverlust. -/
theorem grenzfall_kapitalkonto :
    verlustAufteilen 100000 100000 0 = { ausgleichsfaehig := 100000, wartetaste := 0 } ∧
    verlustAufteilen 100000 100001 0 = { ausgleichsfaehig := 100000, wartetaste := 1 } := by
  decide

/-- Bei einem Kapitalkonto von null oder darunter ist der ganze Verlust ein Wartetastenverlust
    (das negative Kapitalkonto würde entstehen bzw. sich erhöhen); der Sonderbetriebsausgaben-
    Überhang bleibt ausgleichsfähig. -/
theorem negatives_kapitalkonto_wartetaste (kapitalkonto : Int) (h : kapitalkonto ≤ 0)
    (verlust ueberhang : Nat) :
    verlustAufteilen kapitalkonto verlust ueberhang =
      { ausgleichsfaehig := ueberhang, wartetaste := verlust } := by
  simp [verlustAufteilen, h]

/-- Der Verlust geht ohne Rest auf: ausgleichsfähiger Teil (ohne den Überhang) plus
    Wartetastenverlust ergeben den Verlust. -/
theorem aufteilung_summe (kapitalkonto : Int) (verlust ueberhang : Nat) :
    (verlustAufteilen kapitalkonto verlust ueberhang).ausgleichsfaehig - ueberhang +
      (verlustAufteilen kapitalkonto verlust ueberhang).wartetaste = verlust := by
  unfold verlustAufteilen
  dsimp only
  split <;> omega

/-- Ein Wartetastenverlust entsteht nur, wenn der Verlust das positive Kapitalkonto übersteigt. -/
theorem wartetaste_nur_ueber_kapitalkonto (kapitalkonto : Int) (verlust ueberhang : Nat)
    (h : 0 < kapitalkonto) (hv : (verlust : Int) ≤ kapitalkonto) :
    (verlustAufteilen kapitalkonto verlust ueberhang).wartetaste = 0 := by
  unfold verlustAufteilen
  dsimp only
  have : ¬ kapitalkonto ≤ 0 := by omega
  simp only [this, ↓reduceIte]
  omega

/-- Der Überhang an Sonderbetriebsausgaben ändert nur den ausgleichsfähigen Teil, nie den
    Wartetastenverlust (Satz 2). -/
theorem ueberhang_aendert_wartetaste_nicht (kapitalkonto : Int) (verlust u1 u2 : Nat) :
    (verlustAufteilen kapitalkonto verlust u1).wartetaste =
      (verlustAufteilen kapitalkonto verlust u2).wartetaste := by
  simp [verlustAufteilen]

/-- Nur natürliche Personen: Eine andere Person hat keinen Wartetastenverlust nach Abs 1. -/
theorem juristische_person_keine_wartetaste (kapitalkonto : Int) (verlust u : Nat) :
    (verlustAufteilenFuer false kapitalkonto verlust u).wartetaste = 0 := by
  simp [verlustAufteilenFuer]

/-! ## Abs 4: Schicksal der Wartetastenverluste -/

/-- Abs 4 Z 1: Verrechnung mit Gewinnen späterer Wirtschaftsjahre (einschließlich Übergangs- und
    Veräußerungsgewinnen). Ergebnis: (verrechneter Betrag, verbleibender Bestand), in Cent.
    @key p23a/abs4/satz1, p23a/abs4/z1 -/
def mitGewinnVerrechnen (bestand gewinn : Nat) : Nat × Nat :=
  (min bestand gewinn, bestand - min bestand gewinn)

/-- Abs 4 Z 2 Satz 1 und 2: Der Wartetastenverlust wird zu einem ausgleichs- und abzugsfähigen
    Verlust „in Höhe der in einem späteren Wirtschaftsjahr geleisteten Einlagen, soweit sie die
    Entnahmen übersteigen“. Entnahmen und Einlagen nach Abs 3 (Sonderbetriebsvermögen,
    Sonderbetriebseinnahmen und -ausgaben) bleiben außer Ansatz; die Eingaben sind schon bereinigt.
    Satz 3: Eine Haftungsinanspruchnahme gilt steuerlich als Einlage (`haftungsinanspruchnahme`).
    @key p23a/abs4/z2/satz1, p23a/abs4/z2/satz2, p23a/abs4/z2/satz3 -/
def durchEinlageAusgleichsfaehig (bestand einlagen entnahmen haftungsinanspruchnahme : Nat) : Nat :=
  min bestand ((einlagen + haftungsinanspruchnahme) - entnahmen)

/-- Abs 4 Schlussteil: Wird der kapitalistische Mitunternehmer unbeschränkt haftender Gesellschafter
    (§ 128 UGB), werden sämtliche Wartetastenverluste ab diesem Veranlagungsjahr ausgleichs- und
    vortragsfähig. Ergebnis: (ausgleichs- und vortragsfähig, verbleibender Wartetastenbestand).
    @key p23a/abs4/s1 -/
def nachHaftungswechsel (unbeschraenktHaftend : Bool) (bestand : Nat) : Nat × Nat :=
  if unbeschraenktHaftend then (bestand, 0) else (0, bestand)

theorem verrechnung_summe (bestand gewinn : Nat) :
    (mitGewinnVerrechnen bestand gewinn).1 + (mitGewinnVerrechnen bestand gewinn).2 = bestand := by
  unfold mitGewinnVerrechnen; dsimp only; omega

/-- Grenzfall beidseitig: Ein Gewinn in Höhe des Bestandes verbraucht ihn, ein Cent weniger lässt
    einen Cent übrig. -/
theorem verrechnung_grenzfall :
    mitGewinnVerrechnen 5000 5000 = (5000, 0) ∧ mitGewinnVerrechnen 5000 4999 = (4999, 1) := by
  decide

/-- Einlagen, die nicht über die Entnahmen hinausgehen, machen nichts ausgleichsfähig; ein Cent
    mehr macht genau einen Cent ausgleichsfähig. -/
theorem einlage_ueber_entnahmen :
    durchEinlageAusgleichsfaehig 5000 300 300 0 = 0 ∧
    durchEinlageAusgleichsfaehig 5000 301 300 0 = 1 ∧
    durchEinlageAusgleichsfaehig 50 9000 0 0 = 50 := by
  decide

/-- Die Haftungsinanspruchnahme wirkt wie eine Einlage (Satz 3). -/
theorem haftung_wie_einlage (bestand einlagen entnahmen haftung : Nat) :
    durchEinlageAusgleichsfaehig bestand einlagen entnahmen haftung =
      durchEinlageAusgleichsfaehig bestand (einlagen + haftung) entnahmen 0 := by
  simp [durchEinlageAusgleichsfaehig]

/-- Der Wechsel zum unbeschränkt haftenden Gesellschafter löst den ganzen Bestand auf. -/
theorem haftungswechsel_loest_alles :
    nachHaftungswechsel true 7000 = (7000, 0) ∧ nachHaftungswechsel false 7000 = (0, 7000) := by
  decide

/-! ## § 24: Veräußerungsgewinn -/

/-- Die Vorgänge des Abs 1: Veräußerung oder Aufgabe eines Betriebes, Teilbetriebes oder
    (bei der Veräußerung) eines Mitunternehmeranteils.
    @key p24/abs1 -/
inductive Vorgang where
  | veraeusserungBetrieb
  | veraeusserungTeilbetrieb
  | veraeusserungMitunternehmeranteil
  | aufgabeBetrieb
  | aufgabeTeilbetrieb
  deriving DecidableEq, Repr

/-- Ob der ganze Betrieb betroffen ist (dann der volle Freibetrag, Abs 4 Satz 1). -/
def Vorgang.ganzerBetrieb : Vorgang → Bool
  | .veraeusserungBetrieb => true
  | .aufgabeBetrieb => true
  | _ => false

/-- Abs 2 Satz 1: Veräußerungsgewinn ist der Betrag, um den der Veräußerungserlös nach Abzug der
    Veräußerungskosten den Wert des Betriebsvermögens (oder des Anteils daran) übersteigt. Übersteigt
    der Wert den Erlös nach Kosten, ergibt sich (rechnerisch) ein Veräußerungsverlust, den der Text
    nicht ausdrücklich nennt (Cent, vorzeichenbehaftet). Der Zeitpunkt (Satz 2: Veräußerung oder
    Aufgabe, Wert nach § 4 Abs 1 oder § 5) steckt in der Eingabe `wert`.
    @key p24/abs2/satz1, p24/abs2/satz2 -/
def veraeusserungsgewinn (erloes kosten wert : Int) : Int := erloes - kosten - wert

/-- Abs 2 Satz 3: Beim Ausscheiden eines Mitunternehmers ist
    „jedenfalls der Betrag seines negativen Kapitalkontos zu erfassen, den er nicht auffüllen muß“. Das Modell nimmt als Mindestgewinn den
    nicht aufzufüllenden Teil, höchstens aber den Betrag des negativen Kapitalkontos.
    @key p24/abs2/satz3 -/
def mindestgewinnAusscheiden (kapitalkonto : Int) (nichtAuffuellen : Nat) : Nat :=
  if kapitalkonto < 0 then min nichtAuffuellen (-kapitalkonto).toNat else 0

/-- Abs 2 Satz 1 und 3 zusammen: Der Gewinn beim Ausscheiden ist der Veräußerungsgewinn (mit dem
    Kapitalkonto als Wert des Anteils), „jedenfalls“ aber mindestens der Mindestgewinn nach Satz 3.
    @key p24/abs2/satz3 -/
def gewinnBeimAusscheiden (erloes kosten kapitalkonto : Int) (nichtAuffuellen : Nat) : Int :=
  max (veraeusserungsgewinn erloes kosten kapitalkonto) (mindestgewinnAusscheiden kapitalkonto nichtAuffuellen)

theorem ausscheiden_jedenfalls_mindestens (erloes kosten kapitalkonto : Int) (n : Nat) :
    (mindestgewinnAusscheiden kapitalkonto n : Int) ≤ gewinnBeimAusscheiden erloes kosten kapitalkonto n ∧
    veraeusserungsgewinn erloes kosten kapitalkonto ≤ gewinnBeimAusscheiden erloes kosten kapitalkonto n := by
  unfold gewinnBeimAusscheiden
  exact ⟨Int.le_max_right _ _, Int.le_max_left _ _⟩

/-- Beispiele: Hohe Veräußerungskosten drücken den Gewinn unter das nicht aufzufüllende negative
    Kapitalkonto (80 000 Cent, davon 90 000 nicht aufzufüllen): dann gilt der Mindestgewinn; sonst der
    Veräußerungsgewinn. -/
theorem ausscheiden_beispiele :
    gewinnBeimAusscheiden 0 1000 (-80000) 90000 = 80000 ∧
    gewinnBeimAusscheiden 0 0 (-80000) 50000 = 80000 ∧
    gewinnBeimAusscheiden 10000 0 5000 0 = 5000 := by
  decide

/-- Ohne Erlös und Kosten, mit dem Kapitalkonto als Wert des Anteils, ist der Gewinn der Betrag des
    negativen Kapitalkontos und damit nie kleiner als der Mindestgewinn nach Satz 3. -/
theorem ausscheiden_mindestens_negatives_kapitalkonto (kapitalkonto : Int) (nichtAuffuellen : Nat)
    (h : kapitalkonto ≤ 0) :
    (mindestgewinnAusscheiden kapitalkonto nichtAuffuellen : Int) ≤
      veraeusserungsgewinn 0 0 kapitalkonto := by
  unfold mindestgewinnAusscheiden veraeusserungsgewinn
  split <;> omega

/-- Nach der Rechtsprechung (OGH RS0117186) ist weder der Bestand eines negativen Kapitalkontos noch
    die Konkurseröffnung für das Entstehen des Veräußerungsgewinns relevant; erst das endgültige
    Ausscheiden oder die Vollbeendigung löst ihn aus. Modell: bis dahin kein Gewinn aus dem
    negativen Kapitalkonto.
    @key p24/abs2/satz3 -/
def gewinnAusNegativemKapitalkonto (endgueltigAusgeschieden : Bool) (kapitalkonto : Int)
    (nichtAuffuellen : Nat) : Nat :=
  if endgueltigAusgeschieden then mindestgewinnAusscheiden kapitalkonto nichtAuffuellen else 0

theorem rs0117186_vor_ausscheiden_kein_gewinn (kapitalkonto : Int) (n : Nat) :
    gewinnAusNegativemKapitalkonto false kapitalkonto n = 0 := by
  simp [gewinnAusNegativemKapitalkonto]

theorem rs0117186_nach_ausscheiden :
    gewinnAusNegativemKapitalkonto true (-80000) 50000 = 50000 ∧
    gewinnAusNegativemKapitalkonto true (-80000) 90000 = 80000 ∧
    gewinnAusNegativemKapitalkonto true 10000 50000 = 0 := by
  decide

/-- Abs 3 Satz 1 und 2: Bei der Aufgabe des Betriebes sind für veräußerte Wirtschaftsgüter die
    Veräußerungserlöse, für nicht veräußerte der gemeine Wert im Zeitpunkt der Überführung ins
    Privatvermögen anzusetzen (Cent).
    @key p24/abs3/satz1, p24/abs3/satz2 -/
def aufgabeAnsatz (veraeussert : Bool) (erloes gemeinerWert : Nat) : Nat :=
  if veraeussert then erloes else gemeinerWert

/-- Die drei Gründe, aus denen der Freibetrag nach Abs 4 Satz 2 nicht zusteht. -/
structure FreibetragAusschluss where
  /-- Strich 1: Progressionsermäßigung nach § 37 Abs 2 oder 3 wird beansprucht. -/
  progressionsermaessigungAbs2oder3 : Bool
  /-- Strich 2: Die Veräußerung fällt unter § 37 Abs 5. -/
  faelltUnterAbs5 : Bool
  /-- Strich 3: Die Progressionsermäßigung nach § 37 Abs 7 ist ausgeschlossen. -/
  abs7Ausgeschlossen : Bool
  deriving DecidableEq, Repr

/-- Steht der Freibetrag zu? Er steht nicht zu, wenn einer der drei Striche zutrifft.
    @key p24/abs4/satz2, p24/abs4/strich1, p24/abs4/strich2, p24/abs4/strich3 -/
def freibetragSteht (a : FreibetragAusschluss) : Bool :=
  !(a.progressionsermaessigungAbs2oder3 || a.faelltUnterAbs5 || a.abs7Ausgeschlossen)

/-- Der Freibetrag in Cent: 7 300 Euro beim ganzen Betrieb, bei einem Teilbetrieb oder Anteil „den
    entsprechenden Teil“; das Modell nimmt den Teil als Bruch `zaehler / nenner` (Annahme: im Verhältnis
    des Teils zum Ganzen, der Text nennt keinen Maßstab). Bei `nenner = 0` ist der Teil nicht
    bestimmt (`none`).
    @key p24/abs4/satz1 -/
def freibetragCent (v : Vorgang) (zaehler nenner : Nat) : Option Nat :=
  if v.ganzerBetrieb then some 730000
  else if nenner = 0 then none
  else some (730000 * min zaehler nenner / nenner)

/-- Der steuerpflichtige Veräußerungsgewinn (Cent): nur der Teil über dem Freibetrag, falls dieser
    zusteht. Ein Verlust bleibt unverändert; nicht bestimmbarer Freibetrag: `none`. -/
def steuerpflichtigerGewinn (v : Vorgang) (zaehler nenner : Nat) (a : FreibetragAusschluss)
    (gewinn : Int) : Option Int :=
  if !freibetragSteht a then some gewinn
  else
    match freibetragCent v zaehler nenner with
    | none => none
    | some fb => some (if gewinn ≤ 0 then gewinn else max 0 (gewinn - fb))

/-- Kein Ausschlussgrund. -/
def keinAusschluss : FreibetragAusschluss :=
  { progressionsermaessigungAbs2oder3 := false, faelltUnterAbs5 := false, abs7Ausgeschlossen := false }

/-- Grenzfälle beidseitig beim ganzen Betrieb: 7 300 Euro Gewinn sind steuerfrei, ein Cent mehr ist
    steuerpflichtig; mit Ausschlussgrund steht der Freibetrag nicht zu. -/
theorem freibetrag_grenzfall :
    steuerpflichtigerGewinn .veraeusserungBetrieb 1 1 keinAusschluss 730000 = some 0 ∧
    steuerpflichtigerGewinn .veraeusserungBetrieb 1 1 keinAusschluss 730001 = some 1 ∧
    steuerpflichtigerGewinn .aufgabeBetrieb 1 1
      { keinAusschluss with faelltUnterAbs5 := true } 730000 = some 730000 := by
  decide

/-- Teilbetrieb mit der Hälfte: Freibetrag 3 650 Euro; fehlender Maßstab: nicht bestimmt. -/
theorem freibetrag_teilbetrieb :
    freibetragCent .veraeusserungTeilbetrieb 1 2 = some 365000 ∧
    freibetragCent .veraeusserungMitunternehmeranteil 1 0 = none ∧
    steuerpflichtigerGewinn .veraeusserungTeilbetrieb 1 0 keinAusschluss 100 = none := by
  decide

/-- Jeder der drei Striche nimmt den Freibetrag allein. -/
theorem jeder_ausschluss_genuegt :
    freibetragSteht { keinAusschluss with progressionsermaessigungAbs2oder3 := true } = false ∧
    freibetragSteht { keinAusschluss with faelltUnterAbs5 := true } = false ∧
    freibetragSteht { keinAusschluss with abs7Ausgeschlossen := true } = false ∧
    freibetragSteht keinAusschluss = true := by
  decide

/-- Der Freibetrag steigt nie über den steuerfreien Betrag: Der steuerpflichtige Teil ist nie größer
    als der Gewinn, wenn dieser positiv ist. -/
theorem steuerpflichtig_hoechstens_gewinn (v : Vorgang) (z n : Nat) (a : FreibetragAusschluss)
    (gewinn r : Int) (h : steuerpflichtigerGewinn v z n a gewinn = some r) : r ≤ max gewinn 0 := by
  unfold steuerpflichtigerGewinn at h
  split at h
  · cases h; omega
  · split at h
    · cases h
    · cases h; split <;> omega

/-! ## Weitere Grenzfälle -/

/-- Abs 2: Kapitalistisch ist nur, wer beschränkt haftet und keine ausgeprägte Initiative entfaltet. -/
theorem kapitalistisch_beispiele :
    kapitalistischerMitunternehmer .ja .nein = .ja ∧ kapitalistischerMitunternehmer .ja .ja = .nein ∧
    kapitalistischerMitunternehmer .nein .nein = .nein ∧ kapitalistischerMitunternehmer .ja .offen = .offen := by
  decide

/-- Natürliche Personen: Das Kapitalkonto begrenzt den ausgleichsfähigen Teil, der Überhang an
    Sonderbetriebsausgaben kommt hinzu; bei anderen Rechtsträgern ist alles ausgleichsfähig. -/
theorem aufteilen_fuer_beispiele :
    verlustAufteilenFuer true 300 500 200 = { ausgleichsfaehig := 500, wartetaste := 200 } ∧
    verlustAufteilenFuer false (-100) 500 200 = { ausgleichsfaehig := 700, wartetaste := 0 } := by
  decide

/-- Ganzer Betrieb: Veräußerung und Aufgabe des Betriebes ja, Teilbetrieb und Anteil nein. -/
theorem vorgang_ganzer_betrieb :
    Vorgang.ganzerBetrieb .veraeusserungBetrieb = true ∧ Vorgang.ganzerBetrieb .aufgabeBetrieb = true ∧
    Vorgang.ganzerBetrieb .veraeusserungTeilbetrieb = false ∧
    Vorgang.ganzerBetrieb .veraeusserungMitunternehmeranteil = false ∧
    Vorgang.ganzerBetrieb .aufgabeTeilbetrieb = false := by
  decide

/-- Der Gewinn ist Erlös abzüglich Kosten und Wert; bei der Aufgabe zählt der Erlös der veräußerten und der
    gemeine Wert der übrigen Wirtschaftsgüter. -/
theorem gewinn_und_ansatz_beispiele :
    veraeusserungsgewinn 1000 100 500 = 400 ∧ veraeusserungsgewinn 500 100 1000 = -600 ∧
    aufgabeAnsatz true 100 200 = 100 ∧ aufgabeAnsatz false 100 200 = 200 := by
  decide

/-- Der Teil des Freibetrags ist der Bruchteil von 7 300 Euro (zwei Drittel: 4 866,66 Euro, abgerundet). -/
theorem freibetrag_bruchteil :
    freibetragCent .veraeusserungTeilbetrieb 2 3 = some 486666 ∧
    freibetragCent .veraeusserungTeilbetrieb 3 4 = some 547500 := by
  decide

/-- Ein Gewinn von einem Cent liegt unter dem Freibetrag und ist nicht steuerpflichtig. -/
theorem steuerpflichtig_kleiner_gewinn :
    steuerpflichtigerGewinn .veraeusserungBetrieb 1 1 keinAusschluss 1 = some 0 ∧
    steuerpflichtigerGewinn .veraeusserungBetrieb 1 1 keinAusschluss 0 = some 0 ∧
    steuerpflichtigerGewinn .veraeusserungBetrieb 1 1 keinAusschluss (-5) = some (-5) := by
  decide

end AustrianLawLean.EStG.Mitunternehmerverluste
