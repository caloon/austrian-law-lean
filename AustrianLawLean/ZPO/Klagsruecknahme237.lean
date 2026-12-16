import AustrianLawLean.ZPO.Klagsaenderung235

/-!
# Zurücknahme der Klage (§§ 237, 238 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 237 (`NOR40030216`), § 238 (`NOR12020373`).

Zitate:
* **§ 237 ZPO:**
  * § 237 Abs 1 Satz 1: „Die Klage kann ohne Zustimmung des Beklagten nur bis zum Einlangen der Klagebeantwortung oder des Einspruchs gegen den Zahlungsbefehl zurückgenommen werden.“
  * § 237 Abs 1 Satz 2: „Wenn gleichzeitig auf den Anspruch verzichtet wird, kann die Klage ohne Zustimmung des Beklagten bis zum Schlusse der mündlichen Streitverhandlung zurückgenommen werden.“
  * § 237 Abs 2 Satz 1: „Die Zurücknahme der Klage geschieht durch einen dem Beklagten zuzustellenden Schriftsatz oder durch eine bei der mündlichen Verhandlung abgegebene Erklärung.“
  * § 237 Abs 2 Satz 2: „Die Zustellung des Schriftsatzes erfolgt auf Grund einer Verfügung des Vorsitzenden ohne vorgängige Beschlussfassung des Senates.“
  * § 237 Abs 3 Satz 1: „Die Zurücknahme der Klage hat zur Folge, daß die Klage als nicht angebracht anzusehen ist und, wenn die Parteien nichts anderes vereinbaren, der Kläger dem Beklagten alle diesem nicht bereits rechtskräftig auferlegten Prozeßkosten zu ersetzen hat.“
  * § 237 Abs 3 Satz 2: „Der Antrag auf Kostenersatz ist bei sonstigem Ausschluß, wenn die Klage bei der mündlichen Verhandlung zurückgenommen wird und der Beklagte anwesend ist, in dieser, sonst binnen einer Notfrist von vier Wochen nach der Verständigung des Beklagten von der Zurücknahme der Klage durch das Gericht zu stellen.“
  * § 237 Abs 3 Satz 3: „Über den Antrag auf Zuerkennung des Kostenersatzes entscheidet der Vorsitzende durch Beschluß.“
  * § 237 Abs 4: „Die zurückgenommene Klage kann neuerlich angebracht werden, wenn nicht bei deren Zurücknahme auf den geltend gemachten Anspruch verzichtet wurde.“
* **§ 238 ZPO:**
  * § 238 Satz 1: „Die in §.“
  * § 238 Satz 2: „237 bezeichneten Rechtsfolgen treten auch dann ein, wenn eine Klage in Gemäßheit der Bestimmungen dieses Gesetzes als zurückgenommen zu gelten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 237 (132 Treffer), § 238 (2). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 237, OGH **RS0039805** (`ECLI:AT:OGH0002:1985:RS0039805`, 1Ob534/84; 9ObA273/90; 1Ob99/06z; 6Ob148/24v; 2024-09-20): »Mit der in § 237 Abs 1 Satz 2 ZPO normierten Einschränkung des Zurücknahmerechtes soll sichergestellt werden, daß der Beklagte nicht gegen seinen Willen mehrmals nacheinander in Rechtsstreitigkeiten wegen desselben materiellrechtlichen Anspruches belangt wird, ohne seine endgültige Klärung des Streitfalles in seinem Sinne herbeiführen zu können.« Einordnung: Zweck der Beschränkung des Zurücknahmerechts: Der Beklagte soll nicht gegen seinen Willen mehrmals wegen desselben Anspruchs belangt werden; berücksichtigt in `ruecknahmeZulaessig` und `neuerlicheKlage`.
* § 237, OGH **RS0135223** (`ECLI:AT:OGH0002:2024:RS0135223`, 6Ob148/24v; 2024-09-20): »Wenn eine erste Prozesshandlung der beklagten Partei im Verfahren erster Instanz noch ausstand, liegt in der Berufung der beklagten Partei keine Streiteinlassung iSd § 237 Abs 1 ZPO, sodass eine Zurücknahme der Klage ohne Anspruchsverzicht ohne Zustimmung der beklagten Partei möglich ist.« Einordnung: Die Berufung des Beklagten ist keine Streiteinlassung im Sinn des § 237 Abs 1, wenn eine erste Prozesshandlung noch ausstand; modelliert in `ruecknahmeZulaessig` (`berufung_unerheblich`).
* § 237, OGH **RS0039744** (`ECLI:AT:OGH0002:1962:RS0039744`, 6Ob187/62; 5Ob99/69; 5Ob552/79; 6Ob661/79; 2025-04-29): »Der Verzicht auf den Anspruch als eine Verfügung über den mit der Klage verfolgten Anspruch muss - unabhängig von den Beweggründen, die für den Willensentschluss das Klägers maßgeblich sind - eindeutig erklärt werden, wenn er die Grundlage für eine endgültige formale Anspruchserledigung abgeben soll.« Einordnung: Der Verzicht muss eindeutig erklärt werden, die Zustimmung zur Zurücknahme kann auch konkludent erteilt werden; modelliert in `verzichtVorliegt` und `zustimmungBeklagter`.
* § 237, OGH **RS0117423** (`ECLI:AT:OGH0002:2003:RS0117423`, 10ObS50/03f; 10ObS52/26h; 2026-08-25): »Die Klagsrücknahme durch den Versicherten in Sozialrechtsverfahren bedarf in keinem Fall der Zustimmung des Versicherungsträgers (§ 72 Z 2 lit a ASGG).« Einordnung: Im Sozialrechtsverfahren bedarf die Zurücknahme durch den Versicherten in keinem Fall der Zustimmung des Versicherungsträgers; modelliert in `ruecknahmeZulaessig`.
* § 237, OGH **RS0106421** (`ECLI:AT:OGH0002:1996:RS0106421`, 3Ob2149/96t; 3Ob116/00f; 7Ob86/01z; 4Ob143/05s; 2025-07-29): »Bei Klagsrücknahme während des Rechtsmittelverfahrens werden auch die Kostenentscheidungen der Vorinstanzen wirkungslos (Ablehnung von Oberlandesgericht Wien in EvBl 1991/183). Da bei Rücknahme der Klage für die Kostenersatzpflicht in erster Linie die Parteienvereinbarung maßgebend ist, ist ein (außerhalb der Verhandlung gestellter) Kostenbestimmungsantrag dem Kläger zu Äußerung zuzustellen.« Einordnung: Bei Zurücknahme im Rechtsmittelverfahren werden die Kostenentscheidungen der Vorinstanzen wirkungslos, für die Kostenersatzpflicht ist in erster Linie die Parteienvereinbarung maßgebend; modelliert in `kostenentscheidungenWirkungslos` und `kostenersatzPflicht`.
* § 237, OGH **RS0039644** (`ECLI:AT:OGH0002:1992:RS0039644`, 6Ob518/92; 7Ob279/01g; 1Ob38/02y; 9ObA41/03z; 2025-05-22): »Im Rechtsmittelverfahren ist eine Klagseinschränkung, solange eine gänzliche Klagsrücknahme zulässig ist, unter denselben Voraussetzungen wie im Verfahren erster Instanz möglich. Die Einschränkung des Klagebegehrens ist nicht an die Voraussetzungen der Klagsrücknahme gebunden.« Einordnung: Die Klagseinschränkung im Rechtsmittelverfahren ist an die Voraussetzungen der Rücknahme nicht gebunden, möglich, solange die gänzliche Rücknahme zulässig ist; modelliert in `einschraenkungZulaessig`.
* § 237, OGH **RS0039796** (`ECLI:AT:OGH0002:1955:RS0039796`, 4Ob133/55; 1Ob546/56; 1Ob185/61; 1Ob254/61; 2024-09-20): »Anfechtbarkeit von Beschlüssen, mit denen Klagsrücknahmen vom Gerichte zur Kenntnis genommen und damit jede Fortsetzung des Verfahrens abgelehnt wird (vgl 16.03.1949, 3 Ob 78/49; SZ 22/37; 21.09.1937, ZBl 1938/82, 01.03.1934; JBl 1934,171; 04.01.1910, Slg 4878; 28.04.1909, Slg 4598).« Einordnung: Beschlüsse, mit denen eine Klagsrücknahme zur Kenntnis genommen und die Fortsetzung des Verfahrens abgelehnt wird, sind anfechtbar; modelliert in `rekursGegenKenntnisnahme`.
* § 237, OGH **RS0037404** (`ECLI:AT:OGH0002:1986:RS0037404`, 6Ob641/86 (6Ob642/86-6Ob644/86); 9ObA85/88; 9ObA273/90; 9ObA236/93; 2024-09-20): »Bei Verneinung des Fortbestehens eines ehemals unzweifelhaft rechtmäßig begründeten Prozessverhältnisses (wegen wirksamer Klagsrücknahme oder streitbeendender Wirkung eines gerichtlichen Vergleiches, aber auch wegen Gesamtrechtsnachfolge einer Prozesspartei in die Rechtsstellung des Prozessgegners und ähnlichen) ist in Analogie zu § 519 Abs 1 Z 2 ZPO die Rekurszulässigkeit und Zweiseitigkeit des Rechtsmittelverfahrens anzunehmen.« Einordnung: Bei Verneinung des Fortbestehens des Prozessverhältnisses wegen wirksamer Klagsrücknahme ist Rekurs zulässig und das Rechtsmittelverfahren zweiseitig; modelliert in `rekursGegenKenntnisnahme`.
* § 230, OGH **RS0039761** (`ECLI:AT:OGH0002:1959:RS0039761`, 2Ob130/59; 3Ob574/76; 8Ob590/84; 7Ob640/87; 2023-01-17): »Die Zurücknahme der Klage unter Verzicht auf den Anspruch schafft eine prozesshindernde Einrede, die nach der sinngemäß anzuwendenden Bestimmung des § 240 Abs 3 ZPO zur formellen Zurückweisung der Klage führt.« Einordnung: Die Zurücknahme der Klage unter Verzicht auf den Anspruch schafft eine prozesshindernde Einrede, die zur formellen Zurückweisung der Klage führt; modelliert in `neuerlicheKlage`.
* § 237, gelesen, nicht verwertet: RS0034771 (Verjährungsunterbrechung durch die Feststellungsklage trotz Zurückziehung eines Leistungsteils) und RS0115950 (Beschwer des Nebenintervenienten durch die Zurückziehung unter Anspruchsverzicht) betreffen das Verjährungsrecht und die Beschwer im Rechtsmittelverfahren; nicht modelliert.
* § 238, gelesen, nicht verwertet: RGZ0000006 (Klagseinschränkung auf Kosten bei Wegfall des Hauptbegehrens, nicht in ein Feststellungsbegehren umzudeuten) und RS0011426 (Haftung des Erstehers nach dem Wohnungsgemeinnützigkeitsgesetz) betreffen die Klagseinschränkung oder ein anderes Gesetz; nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **„Streiteinlassung“ in der Rechtsprechung, „Einlangen der Klagebeantwortung“ im Text (§ 237 Abs 1 Satz 1):** Der Text knüpft an das Einlangen der Klagebeantwortung oder des Einspruchs an; der Rechtssatz RS0135223 spricht von der Streiteinlassung im Sinn des § 237 Abs 1 und verneint sie bei der Berufung des Beklagten, wenn eine erste Prozesshandlung noch ausstand. Das Modell folgt dem Text und lässt die Berufung ohne Einfluss (`berufung_unerheblich`); ob der Rechtssatz einen weiteren Fall regelt, ist nicht entschieden.
* **Form der Zustimmung (Abs 1):** Der Text nennt keine Form; nach OGH RS0039744 kann die Zustimmung auch konkludent erteilt werden, der Verzicht muss dagegen eindeutig erklärt werden. Beides sind Wertungen (`zustimmungBeklagter`, `verzichtVorliegt`).
* **Der RIS-Text von § 238:** Der Text ist hinter der Abkürzung „§.“ in zwei Sätze zerlegt; das Modell liest sie als einen Satz und ordnet beiden Stellen dieselbe Funktion zu (`rechtsfolgenWieRuecknahme`).
* **Kostenersatz, der „nicht bereits rechtskräftig auferlegt“ ist (Abs 3 Satz 1):** Wie die Kosten zu behandeln sind, über die bereits rechtskräftig abgesprochen ist, sagt der Text nur negativ; das Modell schließt sie vom Ersatz nach Abs 3 aus (`kostenersatzPflicht`).
* **„Verständigung … durch das Gericht“ (Abs 3 Satz 2):** Der Tag der Verständigung ist die Eingabe; wie sie zu erfolgen hat, regelt der Text nicht.

## Befunde

* **Zulässigkeit der Rücknahme (`ruecknahme_beispiele`, `ruecknahme_monoton_zustimmung`, `ruecknahme_monoton_verzicht`, `berufung_unerheblich`, `zustimmung_beispiele`, `verzicht_beispiele`, `einschraenkung_beispiele`):** Ohne Zustimmung nur bis zum Einlangen der Klagebeantwortung oder des Einspruchs; mit gleichzeitigem Verzicht bis zum Schluss der Verhandlung; der Versicherte im Sozialrechtsverfahren immer; die Einschränkung ist freier als die Rücknahme.
* **Form und Folgen (`form_beispiele`, `zustellung_beispiele`, `senatsbeschluss_unerheblich`, `kostenersatz_beispiele`, `wirkungslos_beispiele`, `kostenantrag_frist_beispiele`, `kostenantrag_beispiele`, `vorsitzender_beispiele`):** Zurücknahme durch zugestellten Schriftsatz oder mündliche Erklärung; die Zustellung verfügt der Vorsitzende; die Klage gilt als nicht angebracht; der Kläger ersetzt die Kosten, außer es wurde etwas vereinbart oder sie sind schon rechtskräftig auferlegt; der Antrag ist in der Verhandlung oder binnen vier Wochen nach der Verständigung zu stellen.
* **Neue Klage und Rechtsmittel (`neuerliche_klage_beispiele`, `rekurs_beispiele`, `rechtsfolgen_beispiele`):** Die zurückgenommene Klage kann neu angebracht werden, außer bei Verzicht; gegen die Kenntnisnahme ist Rekurs zulässig; § 238 wendet die Rechtsfolgen auch auf die als zurückgenommen geltende Klage an.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; „kann nur“ ist eine notwendige Bedingung (`befugnis`).
* Fristen nach § 126 ZPO (`gerichtlicheFristEnde`): vier Wochen sind 28 Tage.

## Mutationstest

`tools/mutiere.py`: 43 Mutanten, 42 gültig, 38 getötet, 4 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (7 von 20): `ruecknahme_monoton_zustimmung`, `ruecknahme_monoton_verzicht`, `neuerliche_klage_monoton` (allgemeine Monotoniesätze; ein Handmutant bricht `neuerliche_klage_monoton`), `berufung_unerheblich`, `einschraenkung_unabhaengig`, `senatsbeschluss_unerheblich` (Aussagesätze über ignorierte Parameter, `rfl`) und `neuerliche_klage_beispiele` (Handmutanten brechen ihn). Drei Überlebende vertauschen die Argumente von `Wertung.oder` oder `Wertung.und` (in `zustimmungBeklagter`, `verzichtVorliegt`, `ruecknahmeZulaessig`); beide Verknüpfungen sind symmetrisch, die Mutanten gleichwertig. Der vierte vertauscht in `kostenantragFristende` die Argumente `verstaendigung` und `tage` von `gerichtlicheFristEnde`; die Addition ist kommutativ, der Mutant gleichwertig. Der Mutant `<` zu `≤` in `kostenantragRechtzeitig` überlebte zunächst; `kostenantrag_beispiele` enthält jetzt den Antrag am Tag der Verständigung. Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert und von Sätzen des Moduls gebrochen: `neuerlicheKlage` (`neuerliche_klage_beispiele`, `neuerliche_klage_monoton`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 237, 238 ZPO, OGH RS0039744, RS0039805, RS0135223, RS0039796 | `ruecknahme_beispiele`, `kostenersatz_beispiele`, `neuerliche_klage_beispiele`

namespace AustrianLawLean.ZPO.Klagsruecknahme237

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Prozessfaehigkeitsmangel (gerichtlicheFristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Zulässigkeit der Zurücknahme (§ 237 Abs 1) -/

/-- Hat der Beklagte zugestimmt? Ausdrücklich oder, nach der Rechtsprechung, auch konkludent (Wertung `konkludent`; OGH RS0039744).
    * @key p237/abs1/satz1 -/
def zustimmungBeklagter (ausdruecklich : Bool) (konkludent : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool ausdruecklich) konkludent

/-- Wird gleichzeitig auf den Anspruch verzichtet? Nur wenn der Verzicht erklärt wurde und eindeutig (Wertung `eindeutig`; OGH RS0039744).
    * @key p237/abs1/satz2 -/
def verzichtVorliegt (erklaert : Bool) (eindeutig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool erklaert) eindeutig

/-- Kann die Klage zurückgenommen werden? Der Versicherte im Sozialrechtsverfahren kann es in jedem Fall (OGH RS0117423: `besteht`). Sonst nur, wenn der Beklagte zugestimmt hat (Wertung `zustimmung`), die Klagebeantwortung oder der Einspruch noch nicht eingelangt ist
    oder gleichzeitig auf den Anspruch verzichtet wird und die mündliche Streitverhandlung nicht geschlossen ist (Wertung `verzicht`). `besteht`, wenn eine dieser Möglichkeiten feststeht; `ausgeschlossen`, wenn keine mehr in Frage kommt; sonst `offen`.
    Die Berufung des Beklagten ist keine Einlassung im Sinn des Einlangens der Klagebeantwortung (OGH RS0135223; `berufung_unerheblich`).
    * @key p237/abs1/satz1
    * @key p237/abs1/satz2 -/
def ruecknahmeZulaessig (beantwortungOderEinspruchEingelangt sozialrechtVersicherter verhandlungGeschlossen : Bool)
    (zustimmung verzicht : Wertung) (_berufungDesBeklagten : Bool) : Ausgang :=
  if sozialrechtVersicherter then .besteht
  else befugnis (Wertung.oder (Wertung.ofBool !beantwortungOderEinspruchEingelangt)
    (Wertung.oder zustimmung (Wertung.und verzicht (Wertung.ofBool !verhandlungGeschlossen))))

/-- Ist die Einschränkung des Klagebegehrens im Rechtsmittelverfahren möglich? Solange eine gänzliche Klagsrücknahme noch zulässig ist, unter denselben Voraussetzungen wie in erster Instanz (`besteht`), danach nicht (`ausgeschlossen`); in erster Instanz stets (`besteht`).
    Eine Zustimmung des Beklagten und die Angabe von Gründen sind nicht erforderlich (`einschraenkung_unabhaengig`; OGH RS0039644).
    * @key p237/abs1/satz1 -/
def einschraenkungZulaessig (imRechtsmittelverfahren gaenzlicheRuecknahmeNochZulaessig : Bool) (_zustimmungBeklagter _gruendeAngegeben : Bool) : Ausgang :=
  if imRechtsmittelverfahren && !gaenzlicheRuecknahmeNochZulaessig then .ausgeschlossen else .besteht

/-! ## Form und Folgen (§ 237 Abs 2 und 3) -/

/-- Geschieht die Zurücknahme in der vorgeschriebenen Form? Durch einen dem Beklagten zugestellten Schriftsatz oder durch eine bei der mündlichen Verhandlung abgegebene Erklärung (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p237/abs2/satz1 -/
def zuruecknahmeForm (schriftsatz schriftsatzZugestellt erklaerungInMuendlicherVerhandlung : Bool) : Ausgang :=
  if (schriftsatz && schriftsatzZugestellt) || erklaerungInMuendlicherVerhandlung then .besteht else .ausgeschlossen

/-- Wird der Schriftsatz zugestellt? Ja (`besteht`) auf Grund einer Verfügung des Vorsitzenden, ohne vorgängige Beschlussfassung des Senates; ob ein Beschluss des Senates vorliegt, ist ohne Bedeutung (`senatsbeschluss_unerheblich`); ohne Verfügung regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p237/abs2/satz2 -/
def zustellungDesSchriftsatzes (verfuegungDesVorsitzenden _senatsbeschlussVorliegt : Bool) : Ausgang :=
  if verfuegungDesVorsitzenden then .besteht else .nichtGeregelt

/-- Hat der Kläger dem Beklagten die Prozesskosten zu ersetzen? Ja (`besteht`) für alle nicht bereits rechtskräftig auferlegten Kosten; für die bereits rechtskräftig auferlegten nicht (`ausgeschlossen`); haben die Parteien etwas anderes vereinbart, regelt Satz 1 nichts (`nichtGeregelt`; OGH RS0106421: in erster Linie maßgebend).
    * @key p237/abs3/satz1 -/
def kostenersatzPflicht (parteienVereinbarungAnders kostenBereitsRechtskraeftigAuferlegt : Bool) : Ausgang :=
  if parteienVereinbarungAnders then .nichtGeregelt
  else if kostenBereitsRechtskraeftigAuferlegt then .ausgeschlossen
  else .besteht

/-- Werden die Kostenentscheidungen der Vorinstanzen wirkungslos? Bei Zurücknahme der Klage im Rechtsmittelverfahren ja (`besteht`; OGH RS0106421), sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p237/abs3/satz1 -/
def kostenentscheidungenWirkungslos (imRechtsmittelverfahren : Bool) : Ausgang :=
  if imRechtsmittelverfahren then .besteht else .nichtGeregelt

/-- Das Ende der Notfrist für den Antrag auf Kostenersatz: vier Wochen (28 Tage) nach der Verständigung des Beklagten durch das Gericht (der Tag der Verständigung zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten Tag; `gerichtlicheFristEnde`).
    * @key p237/abs3/satz2 -/
def kostenantragFristende (k : Fristkalender) (verstaendigung : Tag) : Tag := gerichtlicheFristEnde k verstaendigung 28

/-- Ist der Antrag auf Kostenersatz rechtzeitig? Wird die Klage bei der mündlichen Verhandlung zurückgenommen und ist der Beklagte anwesend, muss er in dieser gestellt werden (`besteht`, sonst `ausgeschlossen`); sonst binnen der Notfrist nach der Verständigung (`besteht` bis einschließlich Fristende, danach `ausgeschlossen`; vor der Verständigung `nichtGeregelt`).
    * @key p237/abs3/satz2 -/
def kostenantragRechtzeitig (k : Fristkalender) (muendlichZurueckgenommenBeklagterAnwesend antragInDerVerhandlung : Bool) (verstaendigung antrag : Tag) : Ausgang :=
  if muendlichZurueckgenommenBeklagterAnwesend then (if antragInDerVerhandlung then .besteht else .ausgeschlossen)
  else if antrag < verstaendigung then .nichtGeregelt
  else if antrag ≤ kostenantragFristende k verstaendigung then .besteht
  else .ausgeschlossen

/-- Entscheidet der Vorsitzende über den Antrag auf Kostenersatz? Ja (`besteht`) durch Beschluss; ohne Antrag regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p237/abs3/satz3 -/
def vorsitzenderEntscheidet (antragAufKostenersatz : Bool) : Ausgang :=
  if antragAufKostenersatz then .besteht else .nichtGeregelt

/-! ## Neue Klage und Rechtsmittel (§ 237 Abs 4) -/

/-- Kann die zurückgenommene Klage neuerlich angebracht werden? Ja (`besteht`), wenn bei der Zurücknahme nicht auf den Anspruch verzichtet wurde; sonst nicht (`ausgeschlossen`): Der Verzicht begründet eine prozesshindernde Einrede, die Klage ist zurückzuweisen (OGH RS0039761). Der Beklagte soll nicht mehrmals wegen desselben Anspruchs belangt werden (OGH RS0039805).
    Ob verzichtet wurde, ist eine Wertung (`verzicht`; ja `ausgeschlossen`, nein `besteht`, offen `offen`).
    * @key p237/abs4 -/
def neuerlicheKlage (verzicht : Wertung) : Ausgang := befugnis (Wertung.nicht verzicht)

/-- Ist gegen den Beschluss, mit dem die Klagsrücknahme zur Kenntnis genommen und die Fortsetzung abgelehnt wird, Rekurs zulässig? Ja (`besteht`), und das Rechtsmittelverfahren ist zweiseitig (OGH RS0039796, RS0037404); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p237/abs2/satz1 -/
def rekursGegenKenntnisnahme (ruecknahmeZurKenntnisGenommenUndFortsetzungAbgelehnt : Bool) : Ausgang :=
  if ruecknahmeZurKenntnisGenommenUndFortsetzungAbgelehnt then .besteht else .nichtGeregelt

/-! ## Als zurückgenommen geltende Klage (§ 238) -/

/-- Treten die Rechtsfolgen des § 237 ein? Ja (`besteht`), auch wenn die Klage nach den Bestimmungen der ZPO als zurückgenommen zu gelten hat; sonst regelt § 238 nichts (`nichtGeregelt`).
    * @key p238/t1/satz1
    * @key p238/t1/satz2 -/
def rechtsfolgenWieRuecknahme (giltAlsZurueckgenommen : Bool) : Ausgang :=
  if giltAlsZurueckgenommen then .besteht else .nichtGeregelt

/-! ## Sätze -/

theorem zustimmung_beispiele :
    zustimmungBeklagter true .nein = .ja ∧ zustimmungBeklagter false .ja = .ja ∧ zustimmungBeklagter false .nein = .nein ∧
    zustimmungBeklagter false .offen = .offen ∧ zustimmungBeklagter true .offen = .ja := by
  decide

theorem verzicht_beispiele :
    verzichtVorliegt true .ja = .ja ∧ verzichtVorliegt true .nein = .nein ∧ verzichtVorliegt false .ja = .nein ∧ verzichtVorliegt true .offen = .offen := by
  decide

theorem ruecknahme_beispiele :
    ruecknahmeZulaessig false false false .nein .nein false = .besteht ∧
    ruecknahmeZulaessig true false false .nein .nein false = .ausgeschlossen ∧
    ruecknahmeZulaessig true false false .ja .nein false = .besteht ∧
    ruecknahmeZulaessig true false false .nein .ja false = .besteht ∧
    ruecknahmeZulaessig true false true .nein .ja false = .ausgeschlossen ∧
    ruecknahmeZulaessig true true true .nein .nein false = .besteht ∧
    ruecknahmeZulaessig true false false .offen .nein false = .offen ∧
    ruecknahmeZulaessig true false false .nein .offen false = .offen := by
  decide

theorem ruecknahme_monoton_zustimmung (a b c : Bool) (v : Wertung) (d : Bool) : Monoton (fun z => ruecknahmeZulaessig a b c z v d) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> cases c <;> cases v <;> (try cases y) <;>
    simp [ruecknahmeZulaessig, befugnis, Wertung.oder, Wertung.und, Wertung.ofBool]

theorem ruecknahme_monoton_verzicht (a b c : Bool) (z : Wertung) (d : Bool) : Monoton (fun v => ruecknahmeZulaessig a b c z v d) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> cases b <;> cases c <;> cases z <;> (try cases y) <;>
    simp [ruecknahmeZulaessig, befugnis, Wertung.oder, Wertung.und, Wertung.ofBool]

/-- Die Berufung des Beklagten ändert nichts an der Zulässigkeit der Zurücknahme (OGH RS0135223). -/
theorem berufung_unerheblich (a b c : Bool) (z v : Wertung) (d d' : Bool) :
    ruecknahmeZulaessig a b c z v d = ruecknahmeZulaessig a b c z v d' := rfl

theorem einschraenkung_beispiele :
    einschraenkungZulaessig false false false false = .besteht ∧ einschraenkungZulaessig true true false false = .besteht ∧
    einschraenkungZulaessig true false false false = .ausgeschlossen := by
  decide

/-- Zustimmung des Beklagten und Angabe von Gründen sind für die Einschränkung nicht erforderlich (OGH RS0039644, RS0039651). -/
theorem einschraenkung_unabhaengig (r g z z' b b' : Bool) :
    einschraenkungZulaessig r g z b = einschraenkungZulaessig r g z' b' := rfl

theorem form_beispiele :
    zuruecknahmeForm true true false = .besteht ∧ zuruecknahmeForm true false false = .ausgeschlossen ∧
    zuruecknahmeForm false false true = .besteht ∧ zuruecknahmeForm true false true = .besteht ∧ zuruecknahmeForm false false false = .ausgeschlossen := by
  decide

theorem zustellung_beispiele :
    zustellungDesSchriftsatzes true false = .besteht ∧ zustellungDesSchriftsatzes false false = .nichtGeregelt := by
  decide

/-- Ein Beschluss des Senates ist für die Zustellung nicht erforderlich. -/
theorem senatsbeschluss_unerheblich (v b b' : Bool) : zustellungDesSchriftsatzes v b = zustellungDesSchriftsatzes v b' := rfl

theorem kostenersatz_beispiele :
    kostenersatzPflicht false false = .besteht ∧ kostenersatzPflicht false true = .ausgeschlossen ∧
    kostenersatzPflicht true false = .nichtGeregelt ∧ kostenersatzPflicht true true = .nichtGeregelt := by
  decide

theorem wirkungslos_beispiele :
    kostenentscheidungenWirkungslos true = .besteht ∧ kostenentscheidungenWirkungslos false = .nichtGeregelt := by
  decide

/-- Vier Wochen ab Montag, 14. 12. 2026, enden am Montag, 11. 1. 2027; ab Samstag, 12. 12. 2026, ergäbe Samstag, 9. 1. 2027, die Frist endet am Montag, 11. 1. 2027. -/
theorem kostenantrag_frist_beispiele :
    kostenantragFristende (argKalender .offen) (tagNr 2026 12 14) = tagNr 2027 1 11 ∧
    kostenantragFristende (argKalender .offen) (tagNr 2026 12 12) = tagNr 2027 1 11 := by
  decide +kernel

theorem kostenantrag_beispiele :
    kostenantragRechtzeitig (argKalender .offen) false false (tagNr 2026 12 14) (tagNr 2027 1 11) = .besteht ∧
    kostenantragRechtzeitig (argKalender .offen) false false (tagNr 2026 12 14) (tagNr 2027 1 12) = .ausgeschlossen ∧
    kostenantragRechtzeitig (argKalender .offen) false false (tagNr 2026 12 14) (tagNr 2026 12 14) = .besteht ∧
    kostenantragRechtzeitig (argKalender .offen) false false (tagNr 2026 12 14) (tagNr 2026 12 13) = .nichtGeregelt ∧
    kostenantragRechtzeitig (argKalender .offen) true true (tagNr 2026 12 14) (tagNr 2027 3 1) = .besteht ∧
    kostenantragRechtzeitig (argKalender .offen) true false (tagNr 2026 12 14) (tagNr 2026 12 15) = .ausgeschlossen := by
  decide +kernel

theorem vorsitzender_beispiele :
    vorsitzenderEntscheidet true = .besteht ∧ vorsitzenderEntscheidet false = .nichtGeregelt := by
  decide

theorem neuerliche_klage_beispiele :
    neuerlicheKlage .nein = .besteht ∧ neuerlicheKlage .ja = .ausgeschlossen ∧ neuerlicheKlage .offen = .offen := by
  decide

theorem neuerliche_klage_monoton : Monoton neuerlicheKlage := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> (try cases y) <;> simp [neuerlicheKlage, befugnis, Wertung.nicht]

theorem rekurs_beispiele :
    rekursGegenKenntnisnahme true = .besteht ∧ rekursGegenKenntnisnahme false = .nichtGeregelt := by
  decide

theorem rechtsfolgen_beispiele :
    rechtsfolgenWieRuecknahme true = .besteht ∧ rechtsfolgenWieRuecknahme false = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.Klagsruecknahme237
