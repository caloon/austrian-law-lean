import AustrianLawLean.ZPO.Sachverstaendige351
import AustrianLawLean.ZPO.Parteienvortraege176

/-!
# Ablehnung des Sachverständigen (§§ 355 und 356 ZPO)

Das Modul erfasst die Ablehnung eines gerichtlich bestellten Sachverständigen: die Gründe (§ 355 Abs 1), die Erklärung samt Form, Adressat und Zeitpunkt, die nachträgliche Ablehnung und ihren Adressaten (§ 355 Abs 2 und 3) sowie das Verfahren über die Ablehnung, nämlich Angabe der Gründe, Entscheider, Entscheidung ohne mündliche Verhandlung, Glaubhaftmachung und Ersatz des Abgelehnten (§ 356). Wo der Text einen unbestimmten Begriff nennt („aus denselben Gründen“ wie beim Richter, glaubhaft machen), steht eine **Wertung** mit offenem Ausgang; wo er zu einem Fall schweigt, antwortet das Modell `nichtGeregelt`. Pflicht erfüllt heißt `besteht`, verfehlt `ausgeschlossen` (die Folge einer Pflichtverletzung nennt der Text nicht); die Voraussetzung einer verspäteten Ablehnung ist eine notwendige Bedingung (`nurWenn`), nie schon die Zulässigkeit. Der Zeitpunkt rechnet mit Ereignissen (Beweisaufnahme begonnen, Gutachten eingereicht), nicht mit Fristen: § 355 setzt keine Frist, sondern einen Zeitpunkt.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 355 (`NOR12020491`), § 356 (`NOR12020492`).

Zitate:
* **§ 355 ZPO:**
  * § 355 Abs 1: „Sachverständige können aus denselben Gründen abgelehnt werden, welche zur Ablehnung eines Richters berechtigen; jedoch kann die Ablehnung nicht darauf gegründet werden, dass der Sachverständige früher in derselben Rechtssache als Zeuge vernommen wurde.“
  * § 355 Abs 2 Satz 1: „Die Ablehnungserklärung ist bei dem Processgerichte, wenn aber die Auswahl der Sachverständigen dem beauftragten oder ersuchten Richter überlassen wurde, bei diesem vor dem Beginne der Beweisaufnahme, und bei schriftlicher Begutachtung vor erfolgter Einreichung des Gutachtens mittels Schriftsatz oder mündlich anzubringen.“
  * § 355 Abs 2 Satz 2: „Später kann eine Ablehnung nur dann erfolgen, wenn die Partei glaubhaft macht, dass sie den Ablehnungsgrund vorher nicht erfahren oder wegen eines für sie unübersteiglichen Hindernisses nicht rechtzeitig geltend machen konnte.“
  * § 355 Abs 3: „Ist im Falle einer solchen nachträglichen Ablehnung die durch einen beauftragten oder ersuchten Richter vorzunehmende Beweisaufnahme schon beendet, so kann die Ablehnung nur bei dem Processgerichte vorgebracht werden.“
* **§ 356 ZPO:**
  * § 356 Abs 1 Satz 1: „Gleichzeitig mit der Ablehnung sind die Gründe der Ablehnung anzugeben.“
  * § 356 Abs 1 Satz 2: „Die Entscheidung über die Ablehnung steht dem erkennenden Gerichte oder dem beauftragten oder ersuchten Richter zu, je nachdem die Ablehnung zufolge §.“
  * § 356 Abs 1 Satz 3: „355 bei ersterem oder letzterem angebracht wurde.“
  * § 356 Abs 2 Satz 1: „Die Entscheidung erfolgt, wenn die Ablehnung nicht bei einer Tagsatzung vorgebracht wird, ohne vorhergehende mündliche Verhandlung.“
  * § 356 Abs 2 Satz 2: „Die ablehnende Partei hat die von ihr angegebenen Gründe der Ablehnung auf Verlangen des Gerichtes vor der Entscheidung glaubhaft zu machen.“
  * § 356 Abs 2 Satz 3: „Wird der Ablehnung stattgegeben, so ist ohne Aufschub die Bestellung eines anderen Sachverständigen zu veranlassen.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 355 (15 Treffer), § 356 (5 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 355, OGH **RS0040667** (`ECLI:AT:OGH0002:1973:RS0040667`, 5Ob176/73 (5Ob214/73); 5Ob146/73 (5Ob155/73); 5Ob179/73 (5Ob215/73); 5Ob180/73 (5Ob216/73); 1Ob566/77; 2Ob149/78; 10ObS286/88; 10ObS253/89; 3Ob284/01p; 10ObS316/02x; 6Ob241/04s; 9Ob47/05k; 7Ob252/09y; 3Ob80/10a; 7Ob81/10b (7Ob97/10f); 2Ob184/11i; 7Ob53/12p; 6Ob238/12m; 1Ob20/13t; 4Ob87/21d; 9Ob86/24y; 9Ob29/25t; 2025-09-23): »Der Oberste Gerichtshof ist mit Fasching III 489 der Ansicht, dass ein Sachverständiger unter den Voraussetzungen des zweiten Satzes des § 355 Abs 2 ZPO auch noch im Verfahren zweiter Instanz abgelehnt werden kann. Wie in allen Fällen einer nachträglichen Ablehnung darf dann das bereits erstattete Gutachten des mit Erfolg abgelehnten Sachverständigen nicht mehr als Prozessstoff berücksichtigt werden (Fasching III 486 § 355 Anmerkung 1); das Gericht hat vielmehr im Sinne des § 362 Abs 2 Satz 2 ZPO eine neuerliche Begutachtung durch einen anderen, unbefangenen Sachverständigen anzuordnen. Das gleiche Recht zur Wiederholung eines in erster Instanz durchgeführten Sachverständigenbeweises steht gemäß § 488 Abs 3 ZPO auch dem Berufungsgericht zu.« Einordnung: Ein Sachverständiger kann unter den Voraussetzungen des § 355 Abs 2 Satz 2 auch noch im Verfahren zweiter Instanz abgelehnt werden; das Gutachten des nachträglich mit Erfolg Abgelehnten darf nicht mehr als Prozessstoff berücksichtigt werden, und es ist eine neuerliche Begutachtung durch einen anderen Sachverständigen anzuordnen; die Instanz ist daher kein Parameter von `verspaeteteAblehnungZulaessig`; modelliert in `gutachtenDesAbgelehntenVerwertbar` (die neuerliche Begutachtung nach § 362 Abs 2 Satz 2 steht in `Gutachtenserstattung357.neuerlicheBegutachtungAnordenbar`).
* § 355, OLG Innsbruck **RI0100156** (`ECLI:AT:OLG0819:2023:RI0100156`, 3R66/23i (3R67/23m); 2023-07-17): »Das Angebot eines Sachverständigen an das erkennende Gericht, es sei zur Vermeidung von weiteren Verfahrensverzögerungen unter medizinischen Gesichtspunkten auch ein Aktengutachten ohne Anamnese mit der Partei möglich, stellt – mangels konkreter anderer Anhaltspunkte – noch keinen Grund dar, an seiner Unparteilichkeit zu zweifeln.« Einordnung: Einzelfallwertung: Das Angebot eines Aktengutachtens ohne Anamnese zur Verfahrensbeschleunigung ist ohne konkrete weitere Anhaltspunkte kein Grund, an der Unparteilichkeit zu zweifeln; die Wertung ‚gleicher Grund wie beim Richter‘ bleibt Eingabe von `ablehnungsgrundSachverstaendiger`, der Fall ist nicht eigens modelliert.
* § 355, OGH **RS0040662** (`ECLI:AT:OGH0002:1976:RS0040662`, 7Ob28/76; 5Ob552/94; 10ObS23/03k; 8Ob169/18p; 2019-01-25): »Die nachträgliche Besorgnis einer Befangenheit des Sachverständigen im Sinne des § 19 Z2 JN bildet für sich allein keinen Wiederaufnahmsgrund.« Einordnung: Die nachträgliche Besorgnis einer Befangenheit des Sachverständigen bildet für sich allein keinen Wiederaufnahmsgrund; Wiederaufnahme (§ 530 ZPO) nicht modelliert.
* § 355, OGH **RS0127414** (`ECLI:AT:OGH0002:2011:RS0127414`, 2Ob184/11i; 2011-10-20): »Der Fall einer „Selbstablehnung“ durch den Sachverständigen ist jenem seiner Ablehnung durch eine Partei gleichzuhalten.« Einordnung: Die Selbstablehnung des Sachverständigen ist der Ablehnung durch eine Partei gleichzuhalten; modelliert in `selbstablehnungGleichgestellt`.
* § 355, OLG Wien **RW0000067** (`ECLI:AT:OLGW009:2002:RW0000067`, 12R2/02f; 2002-01-30): »Das Gutachten eines ausgeschlossenen oder auch eines erfolgreich abgelehnten Sachverständigen darf als Prozessstoff nicht berücksichtigt werden. der Sachverständige hat keinen Gebührenanspruch, weil seine Tätigkeit aus seinem Verschulden unvollendet geblieben und sein Gutachten völlig unbrauchbar ist, sodass eine Erfüllung des gerichtlichen Auftrags nicht zu erkennen ist. das Verschulden des Sachverständigen liegt darin, dass er nicht sofort selbst den Ausschließungs- oder Befangenheitsgrund gemeldet hat. aufgrund des Eides ist der Sachverständige verpflichtet, das Gericht und die Parteien über Ausschließungs- und mögliche Ablehnungsgründe unverzüglich und umfassend zu informieren (Warnpflicht).« Einordnung: Das Gutachten eines ausgeschlossenen oder erfolgreich abgelehnten Sachverständigen darf nicht Prozessstoff sein; er hat keinen Gebührenanspruch, weil er den Ausschließungs- oder Befangenheitsgrund nicht selbst gemeldet hat (Warnpflicht aufgrund des Eides). Für die nachträgliche Ablehnung deckt das der OGH-Rechtssatz RS0040667 (modelliert in `gutachtenDesAbgelehntenVerwertbar`); die Ausdehnung auf ausgeschlossene Sachverständige, den Gebührenverlust (GebAG) und die Warnpflicht sind nicht modelliert.
* § 355, OGH **RS0040659** (`ECLI:AT:OGH0002:1988:RS0040659`, 9ObS40/87; 10ObS210/92; 10ObS279/98x; 10ObS379/01k; 2001-12-11): »Wird entgegen § 87 Abs 5 ASGG eine Person zum Sachverständigen bestellt, begründet dies keine Nichtigkeit, sondern einen Verfahrensmangel, der um wahrgenommen werden zu können, gemäß § 355 Abs 2 ZPO als Ablehnungsgrund vor Beginn der Beweisaufnahmen geltend gemacht werden muß.« Einordnung: Die Bestellung entgegen § 87 Abs 5 ASGG begründet keine Nichtigkeit, sondern einen Verfahrensmangel, der als Ablehnungsgrund vor Beginn der Beweisaufnahme nach § 355 Abs 2 geltend zu machen ist; ASGG nicht modelliert, der Zeitpunkt steht in `ablehnungFristgerecht`.
* § 355, LG **RLI0000010** (`ECLI:AT:LG00458:1998:RLI0000010`, 15R68/98w; 1998-04-16): »Im Beweissicherungsverfahren ist gegen die Verwerfung der Ablehnung eines Sachverständigen ein selbständiger bzw. abgesonderter Rekurs zulässig.« Einordnung: Im Beweissicherungsverfahren ist gegen die Verwerfung der Ablehnung eines Sachverständigen ein abgesonderter Rekurs zulässig; steht in Spannung zu § 366 Abs 1 (siehe Spannungen in `SachverstaendigenVerfahren364`); modelliert in `SachverstaendigenVerfahren364.ablehnungVerworfenAbgesondertAnfechtbar`.
* § 356, OLG Wien **RW0001000** (`ECLI:AT:OLG0009:2021:RW0001000`, 9Rs58/21x; 2021-07-26): »Für die Entscheidung über einen in der Berufung enthaltenen Ablehnungsantrag gegen einen in erster Instanz tätigen Sachverständigen ist nicht das Berufungsgericht, sondern das Erstgericht zuständig. Das Berufungsverfahren ist bis zur rechtskräftigen Erledigung zu unterbrechen.« Einordnung: Über einen in der Berufung enthaltenen Ablehnungsantrag gegen einen in erster Instanz tätigen Sachverständigen entscheidet nicht das Berufungsgericht, sondern das Erstgericht; das Berufungsverfahren ist bis zur rechtskräftigen Erledigung zu unterbrechen. Rechtssatz eines Gerichts zweiter Instanz; der Wortlaut („erkennendes Gericht“) sagt es nicht, daher bleibt die Zuständigkeit im Berufungsverfahren `offen` (`zustaendigBeiAblehnungInBerufung`); die Unterbrechung ist nicht modelliert.
* § 356, OGH **RS0040653** (`ECLI:AT:OGH0002:1991:RS0040653`, 1Ob613/91 (1Ob614/91); 1991-12-18): »Bloß auf Grund der Tatsache, daß ein Sachverständiger in einem wegen eines Verfahrensfehlers nichtigen Verfahren ein Gutachten erstattet hat, kann er nicht für das nach Beseitigung des Verfahrensfehlers neu durchzuführende Verfahren als befangen angesehen werden.« Einordnung: Allein die Erstattung eines Gutachtens in einem wegen eines Verfahrensfehlers nichtigen Verfahren macht den Sachverständigen im neu durchzuführenden Verfahren nicht befangen; modelliert in `alsAlleinigerAblehnungsgrund`.
* § 356, OGH **RS0006338** (`ECLI:AT:OGH0002:1983:RS0006338`, 8Ob541/83 (8Ob542/83); 1983-11-24): »Die Bestimmungen der ZPO über die Ablehnung von Sachverständigen finden auch im Außerstreitverfahren, insbesonders im Verfahren nach der EntmO Anwendung.« Einordnung: Die Bestimmungen der ZPO über die Ablehnung von Sachverständigen gelten auch im Außerstreitverfahren; Außerstreitverfahren nicht modelliert.
* § 356, OGH **RS0040387** (`ECLI:AT:OGH0002:1968:RS0040387`, 5Ob152/68; 1968-06-12): »Zur Entscheidung über die Ablehnung eines im Rechtshilfewege vernommenen Sachverständigen ist der ersuchte Richter zuständig. Die Beschwerde gegen den die Ablehnung zurückweisenden Beschluß des Rechtshilferichters kann mit dem gegen die nachfolgende, anfechtbare Entscheidung des Rechtshilferichters (Gebührenbemessungsbeschluß) eingebrachten Rechtsmittel zur Geltung gebracht werden. Die Zurückhaltung der Beschwerde bis zur Endentscheidung hat nicht den Verlust des Anfechtungsrechtes zur Folge.« Einordnung: Über die Ablehnung eines im Rechtshilfeweg vernommenen Sachverständigen entscheidet der ersuchte Richter (modelliert in `entscheiderUeberAblehnung` mit dem Auswahlbefugten ‚ersuchter Richter‘); die Beschwerde gegen die Zurückweisung kann mit dem Rechtsmittel gegen die nachfolgende anfechtbare Entscheidung geltend gemacht werden, die Zurückhaltung bis dahin kostet das Anfechtungsrecht nicht (modelliert in `SachverstaendigenVerfahren364.ablehnungVerworfenAbgesondertAnfechtbar`).
* § 356, OGH **RS0040675** (`ECLI:AT:OGH0002:1967:RS0040675`, 2Ob353/66 (2Ob354/66); 1967-02-02): »Es stellt für sich noch keinen Ablehnungsgrund dar, wenn der Sachverständige außerhalb des Prozesses Anfragen einer Partei zur Auslegung seines Gutachtens beantwortet.« Einordnung: Die Beantwortung von Anfragen einer Partei zur Auslegung des Gutachtens außerhalb des Prozesses ist für sich noch kein Ablehnungsgrund; modelliert in `alsAlleinigerAblehnungsgrund`.

Gelesen und als nicht einschlägig gestrichen (Richterablehnung nicht einschlägig, AVG bzw. Übersetzung durch Parteienvertreter): RS0046011, RS0040656, RS0129390.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung in diesem Abschnitt; die Spannung zur Anfechtbarkeit der Verwerfung der Ablehnung (§ 366 Abs 1) steht in `SachverstaendigenVerfahren364`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zeitpunkt bei schriftlicher Begutachtung (§ 355 Abs 2 Satz 1):** „vor dem Beginne der Beweisaufnahme, und bei schriftlicher Begutachtung vor erfolgter Einreichung des Gutachtens“: Ob die Einreichung an die Stelle des Beginns tritt oder zu ihm hinzukommt, sagt der Text nicht; das Modell lässt es zwischen Beginn der Beweisaufnahme und Einreichung des Gutachtens `offen` (`ablehnungFristgerecht`, Satz `schriftlich_offen_nur_zwischen_beginn_und_einreichung`).
* **Zuständigkeit im Berufungsverfahren (§ 356 Abs 1):** „erkennendes Gericht“ nennt das Gericht, bei dem die Ablehnung nach § 355 angebracht wurde; für eine in der Berufung enthaltene Ablehnung sagt der Wortlaut nichts, ein Rechtssatz eines Gerichts zweiter Instanz (OLG Wien RW0001000) nimmt das Erstgericht an; das Modell lässt es `offen` (`zustaendigBeiAblehnungInBerufung`).
* **„Dieselben Gründe“ (§ 355 Abs 1):** Der Verweis auf die Ablehnung eines Richters übernimmt die Gründe der Jurisdiktionsnorm, die dieses Modul nicht enthält; das Modell führt sie als Wertung `gleicherGrundWieBeimRichter` mit offenem Ausgang.
* **Folge fehlender Angabe der Gründe (§ 356 Abs 1 Satz 1):** Der Text ordnet für die Verletzung der Pflicht, die Gründe gleichzeitig anzugeben, keine Folge an; das Modell sagt nur, dass die Pflicht verfehlt ist (`gruendeGleichzeitigAngegeben`).

## Befunde

* **Gründe (`ablehnungsgrund_355_beispiele`, `fruehere_zeugenvernehmung_schliesst_aus`):** Gründe der Richterablehnung tragen die Ablehnung; ein ausschließlich auf die frühere Zeugenvernehmung gestützter Grund ist ausgeschlossen, auch wenn die Richtergründe offen sind.
* **Zeitpunkt (`erklaerung_355_beispiele`, `schriftlich_offen_nur_zwischen_beginn_und_einreichung`):** Mündlich vor Beginn der Beweisaufnahme; schriftlich vor Einreichung des Gutachtens, dazwischen offen.
* **Verspätete Ablehnung (`verspaetet_355_beispiele`, `verspaetet_nie_besteht`):** Die Glaubhaftmachung ist nur notwendige Bedingung.
* **Entscheider (`nachtraeglich_355_beispiele`, `verfahren_356_beispiele`, `entscheider_ist_adressat`, `prozessgericht_entscheidet_selbst`):** Das Organ, bei dem die Ablehnung anzubringen ist; nach beendeter Beweisaufnahme des Richters das Prozessgericht.

**Annahmen:**

* Die Zerlegung des RIS-Textes ist nicht künstlich; jeder Absatz und Satz ist einer eigenen Stelle zugeordnet. § 356 Abs 1 Satz 2 und 3 sind im RIS-Text ein einziger Satz, der an der Abkürzung „§.“ geteilt ist; beide Teile sind derselben Definition zugeordnet.
* Kodierung wie in `Sachverstaendige351`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* „Zeitpunkt“ rechnet mit den Ereignissen ‚Beweisaufnahme hat begonnen‘ und ‚Gutachten ist eingereicht‘ als Tatsachen; Fristberechnung gibt es hier nicht.
* Der Auswahlbefugte (Prozessgericht, beauftragter oder ersuchter Richter) ist eine Tatsache des Verfahrens (§ 352 Abs 2 Satz 1, `Sachverstaendige351.auswahlDemRichterUeberlassbar`).

## Nicht modelliert

Nicht abgebildet sind die Gründe der Richterablehnung selbst (Jurisdiktionsnorm, Wertung `gleicherGrundWieBeimRichter`), die Gebühren des abgelehnten Sachverständigen (GebAG), die Unterbrechung des Berufungsverfahrens (OLG Wien RW0001000) und die Wiederaufnahme (RS0040662).

## Mutationstest

Prüfung mit `tools/mutiere.py` (17. Dezember 2026, `-j 2`): 35 Mutanten, 31 gültig, 31 getötet, 0 überlebt, 4 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 11):** `verspaetet_355_beispiele`, `verspaetet_nie_besteht`, `prozessgericht_entscheidet_selbst`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (3):** `ablehnungsformVorgesehen`, `verspaeteteAblehnungZulaessig`, `alsAlleinigerAblehnungsgrund`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen und Bool-Literale tauschen; `befugnis`, `nurWenn` und `Ausgang.ausWertung` gegeneinander tauschen): 8 gebildet, 8 gültig, 8 getötet, 0 überlebt; Definitionen ohne Literal und ohne Tausch (Delegation, Gleichsetzung) durch den gezielten Mutanten unten.
* **Überlebende:** keine.
* **Gezielte Handmutanten (je einer, alle getötet):**
  * `entscheiderUeberAblehnung`: `ablehnungAnzubringenBeiNachtraeglicher a nachtraeglich beweisaufnahmeDurchRichterBeendet` → `.beauftragterRichter` bricht `entscheider_ist_adressat`, `prozessgericht_entscheidet_selbst`, `verfahren_356_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 355, 356 ZPO, OGH RS0040667, RS0127414, RS0040653, RS0040675 | `ablehnungsgrund_355_beispiele`, `erklaerung_355_beispiele`, `verspaetet_nie_besteht`, `verfahren_356_beispiele`

namespace AustrianLawLean.ZPO.SachverstaendigenAblehnung355

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Organ)
open AustrianLawLean.ZPO.Parteienvortraege176 (nurWenn)

/-! ## Gründe der Ablehnung (§ 355 Abs 1) -/

/-- Kann die Ablehnung auf diesen Grund gestützt werden? Ja (`besteht`), wenn es sich um einen Grund handelt, der zur Ablehnung eines Richters berechtigt (Wertung: `ja` besteht, `nein` nicht geregelt, denn der Satz nennt „dieselben Gründe“, schließt andere nicht aus; `offen` offen). Steht fest, dass der einzige Grund die frühere Vernehmung des Sachverständigen als Zeuge in derselben Rechtssache ist, ist die Ablehnung ausgeschlossen (`ausgeschlossen`), auch wenn die Wertung der Richtergründe offen ist (feststehend schlägt offen).
    * @key p355/abs1 -/
def ablehnungsgrundSachverstaendiger (gleicherGrundWieBeimRichter : Wertung) (nurFruehereZeugenvernehmungAlsGrund : Bool) : Ausgang :=
  if nurFruehereZeugenvernehmungAlsGrund then .ausgeschlossen else Ausgang.ausWertung gleicherGrundWieBeimRichter

/-! ## Erklärung, Adressat und Zeitpunkt (§ 355 Abs 2 und 3) -/

/-- Die Art, wie die Ablehnung erklärt wird. -/
inductive Ablehnungsform where
  /-- Mittels Schriftsatz. -/
  | schriftsatz
  /-- Mündlich. -/
  | muendlich
  /-- Auf andere Weise (der Text nennt sie nicht). -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Form der Ablehnungserklärung vorgesehen? Ja (`besteht`) für Schriftsatz und mündliche Erklärung; für andere Formen regelt Satz 1 nichts (`nichtGeregelt`; nicht „unzulässig“).
    * @key p355/abs2/satz1 -/
def ablehnungsformVorgesehen (f : Ablehnungsform) : Ausgang :=
  match f with
  | .schriftsatz | .muendlich => .besteht
  | .andere => .nichtGeregelt

/-- Wer die Auswahl der Sachverständigen trifft: das Prozessgericht oder (überlassen) der beauftragte oder der ersuchte Richter. -/
inductive Auswahlbefugter where
  /-- Das Prozessgericht selbst. -/
  | prozessgericht
  /-- Der beauftragte Richter, dem die Auswahl überlassen wurde. -/
  | beauftragterRichter
  /-- Der ersuchte Richter, dem die Auswahl überlassen wurde. -/
  | ersuchterRichter
  deriving DecidableEq, Repr

/-- Bei wem ist die Ablehnungserklärung anzubringen? Beim Prozessgericht, wenn aber die Auswahl dem beauftragten oder ersuchten Richter überlassen wurde, bei diesem.
    * @key p355/abs2/satz1 -/
def ablehnungAnzubringenBei (a : Auswahlbefugter) : Organ :=
  match a with
  | .prozessgericht => .erkennendesGericht
  | .beauftragterRichter => .beauftragterRichter
  | .ersuchterRichter => .ersuchterRichter

/-- Die Art der Begutachtung. -/
inductive Begutachtungsart where
  /-- Mündliche Begutachtung. -/
  | muendlich
  /-- Schriftliche Begutachtung. -/
  | schriftlich
  deriving DecidableEq, Repr

/-- Ist die Ablehnung rechtzeitig nach Satz 1 erklärt? Mündliche Begutachtung: vor dem Beginn der Beweisaufnahme. Schriftliche Begutachtung: nach Einreichung des Gutachtens nein; vor dem Beginn der Beweisaufnahme ja; nach dem Beginn, aber vor der Einreichung des Gutachtens ist es offen, denn der Wortlaut („vor dem Beginne der Beweisaufnahme, und bei schriftlicher Begutachtung vor erfolgter Einreichung des Gutachtens“) lässt zwei Lesarten zu (der Einreichungszeitpunkt tritt an die Stelle des Beginns oder kommt zu ihm hinzu).
    * @key p355/abs2/satz1 -/
def ablehnungFristgerecht (art : Begutachtungsart) (beweisaufnahmeBegonnen gutachtenEingereicht : Bool) : Wertung :=
  match art with
  | .muendlich => Wertung.ofBool (!beweisaufnahmeBegonnen)
  | .schriftlich =>
    if gutachtenEingereicht then .nein
    else if beweisaufnahmeBegonnen then .offen else .ja

/-- Kann eine spätere Ablehnung erfolgen? Nur dann, wenn die Partei glaubhaft macht, dass sie den Ablehnungsgrund vorher nicht erfahren oder wegen eines für sie unübersteiglichen Hindernisses nicht rechtzeitig geltend machen konnte: eine notwendige Bedingung (`nurWenn`), daher nie schon `besteht`. War die Ablehnung rechtzeitig, regelt Satz 2 nichts (`nichtGeregelt`); fehlt bei verspäteter Ablehnung die Glaubhaftmachung, ist sie ausgeschlossen (`ausgeschlossen`). Ist offen, ob sie rechtzeitig war, hängt der Ausgang davon ab, ob das Ergebnis in beiden Lesarten gleich ist (Glaubhaftmachung `ja`: `nichtGeregelt`, sonst `offen`).
    * @key p355/abs2/satz2 -/
def verspaeteteAblehnungZulaessig (fristgerecht glaubhaftGemacht : Wertung) : Ausgang :=
  match fristgerecht with
  | .ja => .nichtGeregelt
  | .nein => nurWenn glaubhaftGemacht
  | .offen => match glaubhaftGemacht with
    | .ja => .nichtGeregelt
    | _ => .offen

/-- Bei wem ist die Ablehnung anzubringen, wenn die Beweisaufnahme durch den beauftragten oder ersuchten Richter schon beendet ist? Bei einer nachträglichen Ablehnung nur beim Prozessgericht; sonst gilt Abs 2 Satz 1.
    * @key p355/abs3 -/
def ablehnungAnzubringenBeiNachtraeglicher (a : Auswahlbefugter) (nachtraeglich beweisaufnahmeDurchRichterBeendet : Bool) : Organ :=
  if nachtraeglich && beweisaufnahmeDurchRichterBeendet then .erkennendesGericht else ablehnungAnzubringenBei a

/-! ## Folgen und Rechtsprechung zu § 355 -/

/-- Darf das erstattete Gutachten des nachträglich mit Erfolg abgelehnten Sachverständigen als Prozessstoff berücksichtigt werden? Nein (`ausgeschlossen`; OGH RS0040667); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 355 Abs 2 Satz 2. -/
def gutachtenDesAbgelehntenVerwertbar (erfolgreichNachtraeglichAbgelehnt : Bool) : Ausgang :=
  if erfolgreichNachtraeglichAbgelehnt then .ausgeschlossen else .nichtGeregelt

/-- Ist die Selbstablehnung des Sachverständigen der Ablehnung durch eine Partei gleichzuhalten? Ja (`besteht`; OGH RS0127414), wenn die Ablehnung vom Sachverständigen selbst ausgeht; sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def selbstablehnungGleichgestellt (vomSachverstaendigenSelbst : Bool) : Ausgang :=
  if vomSachverstaendigenSelbst then .besteht else .nichtGeregelt

/-- Ein Umstand, der für sich allein den Sachverständigen nicht befangen macht. -/
inductive Befangenheitsanlass where
  /-- Gutachten in einem wegen eines Verfahrensfehlers nichtigen Verfahren (OGH RS0040653). -/
  | gutachtenImNichtigenVerfahren
  /-- Beantwortung von Anfragen einer Partei zur Auslegung des Gutachtens außerhalb des Prozesses (OGH RS0040675). -/
  | auskunftAnParteiZurAuslegung
  /-- Ein anderer Umstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Genügt der Umstand für sich allein als Ablehnungsgrund? Nein (`ausgeschlossen`) für die beiden Anlässe der Rechtssätze (OGH RS0040653, RS0040675: „für sich noch keinen Ablehnungsgrund“); mit weiteren Umständen kann ein Grund bestehen, das sagen die Rechtssätze nicht. Für andere Anlässe regeln sie nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu §§ 355 und 356. -/
def alsAlleinigerAblehnungsgrund (a : Befangenheitsanlass) : Ausgang :=
  match a with
  | .gutachtenImNichtigenVerfahren | .auskunftAnParteiZurAuslegung => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-! ## Verfahren über die Ablehnung (§ 356) -/

/-- Sind die Gründe gleichzeitig mit der Ablehnung angegeben? Pflicht erfüllt (`besteht`), wenn gleichzeitig; sonst verfehlt (`ausgeschlossen`), die Folge nennt der Text nicht; ohne Ablehnung regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p356/abs1/satz1 -/
def gruendeGleichzeitigAngegeben (abgelehnt gleichzeitigAngegeben : Bool) : Ausgang :=
  if !abgelehnt then .nichtGeregelt else if gleichzeitigAngegeben then .besteht else .ausgeschlossen

/-- Wer entscheidet über die Ablehnung? Das erkennende Gericht oder der beauftragte oder ersuchte Richter, je nachdem die Ablehnung zufolge § 355 bei ersterem oder letzterem angebracht wurde, also bei dem Organ, bei dem sie nach § 355 Abs 2 und 3 anzubringen ist (Satz `entscheider_ist_adressat`).
    * @key p356/abs1/satz2
    * @key p356/abs1/satz3 -/
def entscheiderUeberAblehnung (a : Auswahlbefugter) (nachtraeglich beweisaufnahmeDurchRichterBeendet : Bool) : Organ :=
  ablehnungAnzubringenBeiNachtraeglicher a nachtraeglich beweisaufnahmeDurchRichterBeendet

/-- Ist das Erstgericht zuständig, wenn der Ablehnungsantrag in der Berufung enthalten ist? Offen (`offen`): Der Wortlaut („erkennendes Gericht“) nennt nur das Gericht, bei dem die Ablehnung anzubringen ist; ein Rechtssatz eines Gerichts zweiter Instanz (OLG Wien RW0001000) nimmt das Erstgericht an, ein OGH-Rechtssatz zur Zuständigkeit ist nicht gelesen. Ohne Ablehnung in der Berufung regelt der Satz nichts (`nichtGeregelt`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 356. -/
def zustaendigBeiAblehnungInBerufung (ablehnungInBerufung : Bool) : Ausgang :=
  if ablehnungInBerufung then .offen else .nichtGeregelt

/-- Erfolgt die Entscheidung ohne vorhergehende mündliche Verhandlung? Ja (`besteht`), wenn die Ablehnung nicht bei einer Tagsatzung vorgebracht wird; wird sie dort vorgebracht, regelt Satz 1 nichts (`nichtGeregelt`; nicht „mit Verhandlung“).
    * @key p356/abs2/satz1 -/
def entscheidungOhneMuendlicheVerhandlung (beiTagsatzungVorgebracht : Bool) : Ausgang :=
  if beiTagsatzungVorgebracht then .nichtGeregelt else .besteht

/-- Hat die ablehnende Partei die Gründe glaubhaft zu machen? Ja (`besteht`) auf Verlangen des Gerichts vor der Entscheidung; ohne Verlangen regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p356/abs2/satz2 -/
def glaubhaftmachungDerGruende (gerichtVerlangtVorDerEntscheidung : Bool) : Ausgang :=
  if gerichtVerlangtVorDerEntscheidung then .besteht else .nichtGeregelt

/-- Ist ohne Aufschub die Bestellung eines anderen Sachverständigen zu veranlassen? Ja (`besteht`), wenn der Ablehnung stattgegeben wird; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p356/abs2/satz3 -/
def ersatzSachverstaendigerOhneAufschub (ablehnungStattgegeben : Bool) : Ausgang :=
  if ablehnungStattgegeben then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- § 355 Abs 1: Gründe wie beim Richter; die frühere Vernehmung als Zeuge allein trägt die Ablehnung nicht. -/
theorem ablehnungsgrund_355_beispiele :
    ablehnungsgrundSachverstaendiger .ja false = .besteht ∧ ablehnungsgrundSachverstaendiger .nein false = .nichtGeregelt ∧
    ablehnungsgrundSachverstaendiger .offen false = .offen ∧ ablehnungsgrundSachverstaendiger .ja true = .ausgeschlossen ∧
    ablehnungsgrundSachverstaendiger .offen true = .ausgeschlossen := by decide

/-- Feststehend schlägt offen: Ist die frühere Zeugenvernehmung der einzige Grund, ist die Ablehnung ausgeschlossen, welche Wertung die Richtergründe auch haben. -/
theorem fruehere_zeugenvernehmung_schliesst_aus (w : Wertung) :
    ablehnungsgrundSachverstaendiger w true = .ausgeschlossen := rfl

/-- § 355 Abs 2: Form, Adressat und Zeitpunkt (Grenzfälle beidseitig: Beginn der Beweisaufnahme, Einreichung des Gutachtens). -/
theorem erklaerung_355_beispiele :
    ablehnungsformVorgesehen .schriftsatz = .besteht ∧ ablehnungsformVorgesehen .muendlich = .besteht ∧
    ablehnungsformVorgesehen .andere = .nichtGeregelt ∧
    ablehnungAnzubringenBei .prozessgericht = .erkennendesGericht ∧ ablehnungAnzubringenBei .beauftragterRichter = .beauftragterRichter ∧
    ablehnungAnzubringenBei .ersuchterRichter = .ersuchterRichter ∧
    ablehnungFristgerecht .muendlich false false = .ja ∧ ablehnungFristgerecht .muendlich true false = .nein ∧
    ablehnungFristgerecht .muendlich true true = .nein ∧
    ablehnungFristgerecht .schriftlich false false = .ja ∧ ablehnungFristgerecht .schriftlich true false = .offen ∧
    ablehnungFristgerecht .schriftlich true true = .nein ∧ ablehnungFristgerecht .schriftlich false true = .nein := by decide

/-- Die zwei Lesarten des Zeitpunkts bei schriftlicher Begutachtung gehen genau zwischen Beginn der Beweisaufnahme und Einreichung des Gutachtens auseinander; dort bleibt die Frage offen, nirgends sonst. -/
theorem schriftlich_offen_nur_zwischen_beginn_und_einreichung (b e : Bool) :
    ablehnungFristgerecht .schriftlich b e = .offen ↔ (b = true ∧ e = false) := by
  cases b <;> cases e <;> decide

/-- § 355 Abs 2 Satz 2: Die verspätete Ablehnung braucht die Glaubhaftmachung und ist auch mit ihr nicht schon zulässig; ist offen, ob die Ablehnung verspätet war, entscheidet die Glaubhaftmachung nur, wenn beide Lesarten gleich ausgehen. -/
theorem verspaetet_355_beispiele :
    verspaeteteAblehnungZulaessig .nein .ja = .nichtGeregelt ∧ verspaeteteAblehnungZulaessig .nein .nein = .ausgeschlossen ∧
    verspaeteteAblehnungZulaessig .nein .offen = .offen ∧ verspaeteteAblehnungZulaessig .ja .nein = .nichtGeregelt ∧
    verspaeteteAblehnungZulaessig .ja .ja = .nichtGeregelt ∧ verspaeteteAblehnungZulaessig .offen .ja = .nichtGeregelt ∧
    verspaeteteAblehnungZulaessig .offen .nein = .offen ∧ verspaeteteAblehnungZulaessig .offen .offen = .offen := by decide

/-- Die Glaubhaftmachung ist nur notwendige Bedingung: Die verspätete Ablehnung ist nie schon aus diesem Satz allein zulässig. -/
theorem verspaetet_nie_besteht (a b : Wertung) : verspaeteteAblehnungZulaessig a b ≠ .besteht := by
  cases a <;> cases b <;> decide

/-- § 355 Abs 3: Ist bei einer nachträglichen Ablehnung die Beweisaufnahme durch den Richter beendet, ist sie nur beim Prozessgericht anzubringen; sonst bleibt es bei Abs 2. -/
theorem nachtraeglich_355_beispiele :
    ablehnungAnzubringenBeiNachtraeglicher .beauftragterRichter true true = .erkennendesGericht ∧
    ablehnungAnzubringenBeiNachtraeglicher .ersuchterRichter true true = .erkennendesGericht ∧
    ablehnungAnzubringenBeiNachtraeglicher .beauftragterRichter true false = .beauftragterRichter ∧
    ablehnungAnzubringenBeiNachtraeglicher .ersuchterRichter false true = .ersuchterRichter ∧
    ablehnungAnzubringenBeiNachtraeglicher .prozessgericht true true = .erkennendesGericht := by decide

/-- Rechtsprechung zu § 355 und § 356: Folgen und Anlässe. -/
theorem rechtsprechung_355_beispiele :
    gutachtenDesAbgelehntenVerwertbar true = .ausgeschlossen ∧ gutachtenDesAbgelehntenVerwertbar false = .nichtGeregelt ∧
    selbstablehnungGleichgestellt true = .besteht ∧ selbstablehnungGleichgestellt false = .nichtGeregelt ∧
    alsAlleinigerAblehnungsgrund .gutachtenImNichtigenVerfahren = .ausgeschlossen ∧
    alsAlleinigerAblehnungsgrund .auskunftAnParteiZurAuslegung = .ausgeschlossen ∧
    alsAlleinigerAblehnungsgrund .sonstiger = .nichtGeregelt := by decide

/-- § 356: Angabe der Gründe, Entscheider, Entscheidung ohne mündliche Verhandlung, Glaubhaftmachung, Ersatz. -/
theorem verfahren_356_beispiele :
    gruendeGleichzeitigAngegeben true true = .besteht ∧ gruendeGleichzeitigAngegeben true false = .ausgeschlossen ∧
    gruendeGleichzeitigAngegeben false true = .nichtGeregelt ∧ gruendeGleichzeitigAngegeben false false = .nichtGeregelt ∧
    entscheiderUeberAblehnung .prozessgericht false false = .erkennendesGericht ∧
    entscheiderUeberAblehnung .beauftragterRichter false false = .beauftragterRichter ∧
    entscheiderUeberAblehnung .ersuchterRichter false false = .ersuchterRichter ∧
    entscheiderUeberAblehnung .beauftragterRichter true true = .erkennendesGericht ∧
    zustaendigBeiAblehnungInBerufung true = .offen ∧ zustaendigBeiAblehnungInBerufung false = .nichtGeregelt ∧
    entscheidungOhneMuendlicheVerhandlung false = .besteht ∧ entscheidungOhneMuendlicheVerhandlung true = .nichtGeregelt ∧
    glaubhaftmachungDerGruende true = .besteht ∧ glaubhaftmachungDerGruende false = .nichtGeregelt ∧
    ersatzSachverstaendigerOhneAufschub true = .besteht ∧ ersatzSachverstaendigerOhneAufschub false = .nichtGeregelt := by decide

/-- Der Entscheider ist das Organ, bei dem die Ablehnung anzubringen ist (Definition ausgesprochen, Beweis `rfl`). -/
theorem entscheider_ist_adressat (a : Auswahlbefugter) (n b : Bool) :
    entscheiderUeberAblehnung a n b = ablehnungAnzubringenBeiNachtraeglicher a n b := rfl

/-- Hat das Prozessgericht die Auswahl selbst getroffen (`Auswahlbefugter.prozessgericht`), entscheidet über die Ablehnung stets das erkennende Gericht, gleich ob die Ablehnung nachträglich erfolgt (Parameter `n`) und ob die Beweisaufnahme eines Richters beendet ist (Parameter `b`). -/
theorem prozessgericht_entscheidet_selbst (n b : Bool) :
    entscheiderUeberAblehnung .prozessgericht n b = .erkennendesGericht := by
  cases n <;> cases b <;> rfl

end AustrianLawLean.ZPO.SachverstaendigenAblehnung355
