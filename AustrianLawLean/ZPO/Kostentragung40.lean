import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Prozesskosten: Tragung, Ersatz bei Vertretern, Verspätung, Ehesachen, Streitgenossen, Vergleich (§§ 40, 42, 44, 45a, 46, 47 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 40 (`NOR12020171`), § 42 (`NOR12020173`), § 44 (`NOR12020175`), § 45a (`NOR12020177`), § 46 (`NOR12020178`), § 47 (`NOR12020179`).

Das Modul erfasst, wer die Kosten zunächst trägt (§ 40), die Sonderregeln für persönliche Bemühungen der Partei und für Vertreter ohne Anwalts- oder Notariatsstand (§ 42), die Kostenfolge verspäteten Vorbringens (§ 44), die Kosten in Ehesachen (§ 45a), die Verteilung unter mehreren Ersatzpflichtigen (§ 46) und die Kosten eines Vergleichs (§ 47). § 41, § 43 und § 45 stehen in `AustrianLawLean.ZPO.Kosten` und werden nicht doppelt modelliert. Das Ermessen („kann“) des Gerichts, die unbestimmten Begriffe (erhebliche Verschiedenheit der Beteiligung, Überzeugung zur früheren Geltendmachung) und alles, was der Text offen lässt, sind Wertungen mit dem Ausgang `offen` oder eigene Ausgänge „nicht geregelt“.

Zitate:
* **§ 40 ZPO:**
  * § 40 Abs 1 Satz 1: „Jede Partei hat die durch ihre Processhandlungen verursachten Kosten zunächst selbst zu bestreiten.“
  * § 40 Abs 1 Satz 2: „Die Kosten solcher gerichtlicher Handlungen, welche von beiden Parteien gemeinschaftlich veranlasst oder vom Gerichte im Interesse beider Parteien auf Antrag oder von amtswegen vorgenommen werden, sind von beiden Parteien gemeinschaftlich zu bestreiten.“
  * § 40 Abs 2: „Inwieferne den Parteien ein Anspruch auf Ersatz der von ihnen bestrittenen Kosten zusteht, ist, soweit dieses Gesetz nicht besondere Anordnungen enthält, nach den Bestimmungen dieses Titels zu beurtheilen.“
* **§ 42 ZPO:**
  * § 42 Abs 1 Satz 1: „Für ihre persönlichen Bemühungen kann die Partei wie der Nebenintervenient bei Feststellung der Processkosten eine Vergütung nicht ansprechen.“
  * § 42 Abs 1 Satz 2: „Wenn deren persönliches Erscheinen vor Gericht nothwendig war, und insbesondere wenn die Partei in dem Verfahren vor Bezirksgerichten ohne einen Bevollmächtigten erscheint, ist für den durch Zeitversäumnis etwa entstandenen Schaden, sowie für die Reiseauslagen Ersatz zu leisten.“
  * § 42 Abs 2 Satz 1: „Wird eine Partei durch Bevollmächtigte vertreten, welche nicht dem Rechtsanwalts- oder Notariatsstande angehören, so ist der unterliegende Gegner nur zum Ersatze der Stempel- und anderen Staatsgebüren und der durch die Processführung verursachten nothwendigen Barauslagen zu verhalten.“
  * § 42 Abs 2 Satz 2: „Diese Bestimmung gilt jedoch nicht für die Kostenersatzansprüche der durch die Finanzprocuratur vertretenen Parteien; hiebei macht es keinen Unterschied, ob die Finanzprokuratur selbst einschreitet oder durch Verwaltungsbehörden oder Ämter vertreten wird.“
* **§ 44 ZPO:**
  * § 44 Abs 1: „Werden thatsächliche Behauptungen oder Beweismittel unter Umständen angebracht, aus welchen das Gericht die Überzeugung gewinnt, dass die Partei imstande war, dieselben früher geltend zu machen, und wird durch die Zulassung eines solchen Vorbringens die Erledigung des Rechtsstreites verzögert, so kann das Gericht auf Antrag oder von amtswegen der Partei, welche ein solches Vorbringen gemacht hat, auch wenn sie obsiegt, den Ersatz der Processkosten ganz oder theilweise auferlegen.“
  * § 44 Abs 2: „Dies gilt insbesondere auch von Anführungen und Beweisanbietungen, die bereits in einem von der obsiegenden Partei überreichten vorbereitenden Schriftsatze hätten angebracht werden sollen und deren späteres Vorbringen eine Verzögerung der Verhandlung oder der Erledigung des Rechtsstreites bewirkt hat.“
* **§ 45a ZPO:**
  * § 45a Abs 1 Satz 1: „Wird auf Scheidung oder Aufhebung der Ehe erkannt oder die Ehe für nichtig erklärt, ohne daß der unterlegene Teil hieran schuldig ist, so sind die Kosten gegeneinander aufzuheben.“
  * § 45a Abs 1 Satz 2: „Hat eine Partei von den im § 43 Abs. 1 letzter Satz angeführten Barauslagen mehr als die Hälfte bestritten, so hat ihr der andere Ehegatte den Mehrbetrag zu ersetzen.“
  * § 45a Abs 2: „Wird die Ehe nach § 55 Ehegesetz geschieden und enthält das Scheidungsurteil einen Ausspruch über das Verschulden an der Zerrüttung, so hat der schuldige Ehegatte dem anderen die Kosten zu ersetzen.“
* **§ 46 ZPO:**
  * § 46 Abs 1 Satz 1: „Besteht der zum Kostenersatz verpflichtete Theil aus mehreren, in der Hauptsache nicht solidarisch haftenden Personen, so ist denselben der Kostenersatz nach Kopftheilen aufzuerlegen.“
  * § 46 Abs 1 Satz 2: „Bei einer erheblichen Verschiedenheit der Betheiligung am Rechtsstreite hat jedoch das Gericht die Ersatzantheile nach dem Verhältnisse dieser Betheiligung zu bestimmen.“
  * § 46 Abs 2 Satz 1: „Sofern die zum Kostenersatze verpflichteten Personen nach den Vorschriften des bürgerlichen Rechtes in der Hauptsache solidarisch zu haften haben, erstreckt sich diese Haftung auch auf die dem Gegner zugesprochenen Processkosten.“
  * § 46 Abs 2 Satz 2: „Für die Kosten, welche durch die von einzelnen Betheiligten vorgenommenen besonderen Processhandlungen erwachsen sind, haben die übrigen Betheiligten nicht zu haften.“
* **§ 47 ZPO:**
  * § 47 Abs 1 Satz 1: „Die Kosten eines abgeschlossenen Vergleiches sind, wenn nicht etwas anderes vereinbart wird, als gegenseitig aufgehoben anzusehen.“
  * § 47 Abs 1 Satz 2: „Dasselbe gilt von den Kosten des durch Vergleich erledigten Rechtsstreites, soweit deren Ersatz nicht bereits einer der Parteien rechtskräftig auferlegt ist.“
  * § 47 Abs 2: „Bleiben Vergleichsverhandlungen erfolglos, so ist die Verpflichtung zum Ersatze der mit denselben verbundenen Kosten von der Entscheidung der Hauptsache abhängig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 40 (38 Treffer), § 42 (14 Treffer), § 44 (6 Treffer), § 45a (5 Treffer), § 46 (25 Treffer), § 47 (6 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 40, OGH **RS0132792** (`ECLI:AT:OGH0002:2019:RS0132792`, 6Ob45/19i; 2019-07-24): »Ein Anspruch auf Kostenersatz besteht im Zivilprozess grundsätzlich nur zwischen den Parteien; eine Kostenersatzpflicht oder ein Kostenersatzanspruch Dritter wird nur ausnahmsweise angeordnet. Für die Akteneinsicht besteht keine solche Sonderregelung. Ein Kostenersatzanspruch des Akteneinsicht begehrenden Dritten besteht daher nicht.« Einordnung: Kostenersatzansprüche bestehen im Zivilprozess grundsätzlich nur zwischen den Parteien (zu § 40 Abs 2); nicht modelliert.
* § 42, OGH **RS0035796** (`ECLI:AT:OGH0002:1977:RS0035796`, 2Ob197/77; 2Ob104/25w; 2025-07-29): »Der Klage auf Geltendmachung der durch außergerichtliche Sachadensliquidierung aufgelaufenen Kosten eines Versicherungsberaters steht die Bestimmung des § 42 Abs 2 ZPO entgegen.« Einordnung: § 42 Abs 2 steht dem Ersatz der Kosten eines Versicherungsberaters entgegen; nicht modelliert.
* § 45a, OGH **RS0135301** (`ECLI:AT:OGH0002:2024:RS0135301`, 1Ob142/24z; 2024-11-19): »Bei einer Scheidung aus beiderseitigem Verschulden oder nach § 55 EheG, wenn kein Ausspruch des alleinigen oder überwiegenden Verschuldens nach § 61 Abs 3 EheG erfolgt, sind die Kosten gemäß § 45a ZPO zwar grundsätzlich gegeneinander aufzuheben. Ist Gegenstand des Rechtsmittelverfahrens aber nur die Verschuldensfrage, weil der Scheidungsausspruch mangels Anfechtung in Rechtskraft erwuchs, kommt eine kostenmäßige Privilegierung der beklagten Partei nicht in Betracht. Der Verfahrenserfolg ist dann an der Entscheidung über die Verschuldensfrage im Verhältnis zum dazu gestellten Begehren zu bemessen.« Einordnung: zu § 45a Abs 1: bei Scheidung aus beiderseitigem Verschulden oder nach § 55 EheG ohne Verschuldensausspruch sind die Kosten grundsätzlich aufzuheben (`nachAbs1`); im Rechtsmittelverfahren nur über die Verschuldensfrage nicht (nicht modelliert).
* § 45a, OGH **RS0035895** (`ECLI:AT:OGH0002:1979:RS0035895`, 1Ob641/79; 5Ob535/79 (5Ob536/79); 1Ob527/81; 1Ob610/81; 6Ob659/86; 1986-10-23): »Der unter Ausspruch des Verschuldens des Klägers nach § 55 Abs 3 EheG geschiedene beklagte Ehegatte ist im erfolglosen Rechtsmittelverfahren kostenersatzpflichtig.« Einordnung: Kostenpflicht im erfolglosen Rechtsmittelverfahren des geschiedenen Beklagten (ältere Fassung des EheG); nicht modelliert.
* § 45a, OGH **RS0035834** (`ECLI:AT:OGH0002:1964:RS0035834`, 6Ob118/64; 1Ob27/75; 3Ob524/76; 1Ob622/78; 1978-06-14): »In dem Falle als eine Ehe nach § 55 EheG unter Ausspruch des Verschuldens des Klägers (§ 61 Abs 2 EheG) geschieden wird, ist zwar eine Kostenentscheidung nach § 45 a ZPO, wie sich aus den Worten "... ohne daß der unterlegene Teil schuldig ist ..." ergibt, nicht ausgeschlossen, doch ist es grundsätzlich möglich, daneben § 43 ZPO anzuwenden, wenn der Kläger mit seinem auf Verschulden gestützten Begehren auf Scheidung der Ehe keinen Erfolg hatte und nur mit seinem Eventualbegehren nach § 55 EheG durchgedrungen ist.« Einordnung: zum Verhältnis von § 45a und § 43 bei Scheidung nach § 55 EheG (Fassung des § 55 Abs 3 EheG, siehe Spannungen); nicht modelliert.
* § 46, OGH **RS0125635** (`ECLI:AT:OGH0002:2009:RS0125635`, 2Ob195/09d; 2Ob186/10g; 2Ob110/12h; 9ObA97/17f; 6Ob153/18w; 3Ob176/18f; 5Ob166/19a; 1Ob36/23k; 2Ob12/25s; 4Ob24/24v; 4Ob76/25t; 2026-03-26): »Sind die Kläger nur formelle Streitgenossen, haften sie im Revisionsverfahren analog § 46 Abs 1 ZPO jeweils nur entsprechend ihrem Anteil am Revisionsinteresse.« Einordnung: § 46 Abs 1 analog für formelle Streitgenossen im Revisionsverfahren (Anteil am Revisionsinteresse); nicht modelliert.
* § 47, OGH **RS0035866** (`ECLI:AT:OGH0002:1992:RS0035866`, 4Ob1034/92; 1992-05-12): »Der OGH brachte bereits in der Entscheidung GlUNF 178 eindeutig zum Ausdruck, daß die Parteien bei einem Vergleich in der Hauptsache die Kostenentscheidung durch das Gericht vorzubehalten berechtigt sind (1 Ob 14/92).« Einordnung: Die Parteien können bei einem Vergleich die Kostenentscheidung dem Gericht vorbehalten (`Vereinbarung47.vorbehaltGerichtlicheEntscheidung`).
* § 47, OGH **RS0035864** (`ECLI:AT:OGH0002:1992:RS0035864`, 1Ob14/92; 1992-04-24): »Den Parteien bleibt es anheimgestellt, den Kostenersatz trotz Vergleichs in der Hauptsache der Entscheidung durch das Prozeßgericht vorzubehalten.« Einordnung: wie RS0035866: Vorbehalt der gerichtlichen Kostenentscheidung trotz Vergleichs.
* § 47, OGH **RS0035865** (`ECLI:AT:OGH0002:1992:RS0035865`, 1Ob14/92; 1992-04-24): »Im Fall eines Vergleiches in der Hauptsache unter Vorbehalt der Entscheidung der Frage des Kostenersatzes durch das Gericht ist das Verfahren auf Kostenersatz einzuschränken und vom Gericht über dieses mittels (Kostenurteils) Urteils zu entscheiden.« Einordnung: Folge des Vorbehalts: das Verfahren wird auf den Kostenersatz eingeschränkt und durch Kostenurteil entschieden; nicht modelliert.

## Spannungen

### Das Verhältnis von § 45a Abs 1 und Abs 2 bei Scheidung nach § 55 EheG mit Verschuldensausspruch
**Art:** Höchstgericht

**Wortlaut:** § 45a Abs 1 Satz 1: „Wird auf Scheidung oder Aufhebung der Ehe erkannt oder die Ehe für nichtig erklärt, ohne daß der unterlegene Teil hieran schuldig ist, so sind die Kosten gegeneinander aufzuheben.“ Abs 2: „Wird die Ehe nach § 55 Ehegesetz geschieden und enthält das Scheidungsurteil einen Ausspruch über das Verschulden an der Zerrüttung, so hat der schuldige Ehegatte dem anderen die Kosten zu ersetzen.“ (`NOR12020177`)

**Rechtsprechung:** OGH RS0035834: »In dem Falle als eine Ehe nach § 55 EheG unter Ausspruch des Verschuldens des Klägers (§ 61 Abs 2 EheG) geschieden wird, ist zwar eine Kostenentscheidung nach § 45 a ZPO, wie sich aus den Worten "... ohne daß der unterlegene Teil schuldig ist ..." ergibt, nicht ausgeschlossen, doch ist es grundsätzlich möglich, daneben § 43 ZPO anzuwenden, wenn der Kläger mit seinem auf Verschulden gestützten Begehren auf Scheidung der Ehe keinen Erfolg hatte und nur mit seinem Eventualbegehren nach § 55 EheG durchgedrungen ist.« Der Rechtssatz nennt § 55 EheG und § 61 Abs 2 EheG in einer älteren Zählung; ob er auf die heutige Fassung des Abs 2 passt, wurde nicht geprüft.

**Modell:** `kostenfolge45a` liest Abs 1 und Abs 2 getrennt (`nachAbs1`, `nachAbs2`); treffen beide zu und gehen sie verschieden aus (nicht schuldiger Unterlegener, aber Verschuldensausspruch gegen den anderen), ist das Ergebnis `offenAbs1GegenAbs2` (`kostenfolge45a_beispiele`). Der Text sagt nicht, ob Abs 2 dem Abs 1 als Sondervorschrift vorgeht.

**Wortlautfragen:**

* **§ 44 Abs 1 („den Ersatz der Processkosten ganz oder theilweise auferlegen“):** Der Text sagt nicht, ob „ganz“ die gesamten Kosten des Gegners meint oder nur die durch das verspätete Vorbringen verursachten, und ob die eigenen Kosten der obsiegenden Partei bei ihr bleiben. `kostenfolgeNach44` liest „ganzer Ersatz“ als volle Kostenlast (`Kostenfolge.klaegerErsetztAlles` bzw. `Kostenfolge.beklagterErsetztAlles`); „teilweise“ hat in `ZPO.Kosten.Kostenfolge` kein Gegenstück und bleibt `none`. Das ist eine Lesart, nicht entschieden.
* **Satz 2 des § 40 Abs 1 („gemeinschaftlich zu bestreiten“):** Der Text nennt keinen Maßstab für die Aufteilung; das Modell gibt nur den Kostenträger `Kostentraeger.beideGemeinschaftlich` an (`zunaechstZuBestreiten`).
* **„Dasselbe“ in § 47 Abs 1 Satz 2:** Ob der Vorbehalt anderer Vereinbarung aus Satz 1 auch für die Kosten des durch Vergleich erledigten Rechtsstreits gilt, sagt der Text nicht; bei einer Vereinbarung ist das Ergebnis `offen` (`rechtsstreitkostenAufgehoben`).
* **„abhängig“ in § 47 Abs 2:** Der Text sagt nicht, wie die Verpflichtung zum Ersatz der Kosten erfolgloser Vergleichsverhandlungen von der Entscheidung der Hauptsache abhängt; das Modell hält nur die Abhängigkeit fest (`Verhandlungskosten.abhaengigVon`) und rechnet keine Folge.
* **Wer in § 42 Abs 2 „dem Rechtsanwalts- oder Notariatsstande angehören“:** Rechtsanwalt und Notar sind aufgezählt; für andere qualifizierte Vertreter (etwa nach dem ASGG) trifft der Text keine Sonderregel; das Modell kennt nur die drei Vertreterarten.

## Befunde

* **Gerichtlich veranlasste Kosten im Interesse beider tragen die Parteien gemeinschaftlich (`zunaechstZuBestreiten`):** jede Partei die ihrer eigenen Handlungen, die gemeinschaftlich veranlassten und die im Interesse beider vorgenommenen beide gemeinsam (`zunaechst_zu_bestreiten_beispiele`).
* **Persönliche Bemühungen sind nie ersatzfähig, der Schaden durch notwendiges Erscheinen schon (`abs1_beispiele`):** `verguetungPersoenlicheBemuehungen` ist 0; Zeitversäumnisschaden und Reiseauslagen kommen hinzu, wenn das persönliche Erscheinen notwendig war.
* **Vertreter ohne Anwalts- oder Notariatsstand beschränken den Ersatz auf Gebühren und Barauslagen, außer bei der Finanzprokuratur (`abs2_beispiele`, `abs2_summe`).**
* **Verspätung kostet auch den Obsiegenden (`kostenfolge44_beispiele`):** Die Ermächtigung nach § 44 hängt von der Möglichkeit früherer Geltendmachung und der Verzögerung ab, beides Wertungen (`ermaechtigung_beispiele`); bei ausgeübter Ermächtigung überlagert sie die Kostenfolge der Hauptsache auch zulasten der obsiegenden Partei.
* **Ehesachen: Aufheben, wenn der Unterlegene nicht schuldig ist; der Schuldige ersetzt bei § 55 EheG mit Verschuldensausspruch (`kostenfolge45a_beispiele`):** Der Mehrbetrag der Barauslagen über die Hälfte hinaus steht nur im Fall der Aufhebung zu (`mehrbetrag_grenzen`, `mehrbetrag_hoechstens_eigene`).
* **Mehrere Ersatzpflichtige: Kopfteile, außer bei erheblich verschiedener Beteiligung; Solidarhaftung in der Hauptsache gilt auch für die Kosten (`verteilung46_beispiele`, `kopfteile_summe`).** Die übrigen haften nicht für die besonderen Handlungen einzelner (`besondere_handlung_beispiele`).
* **Vergleichskosten sind ohne andere Vereinbarung aufgehoben (`vergleichskosten_beispiele`):** Auch der Vorbehalt der Kostenentscheidung zugunsten des Gerichts ist eine „andere Vereinbarung“ (RS0035864, RS0035866).

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Beträge in ganzen Cent; Teilungen sind abgerundet (`kopfteil`, `anteilNachBeteiligung`, `mehrbetragBarauslagen`), der Rest bleibt unverteilt, weil der Text ihn nicht regelt.
* § 45a Abs 2 setzt Scheidung nach § 55 EheG und einen Verschuldensausspruch voraus; „schuldig“ in Abs 1 ist eine Tatsachenfeststellung des Urteils (Pflichtfeld).
* § 42 kennt als Vertreter Rechtsanwälte, Notare und „sonstige“ Bevollmächtigte (Annahme, der Wortlaut nennt nur „nicht dem Rechtsanwalts- oder Notariatsstande angehören“).
* Die Notwendigkeit der Kosten und ihre Höhe (§ 41) sind in `ZPO.Kosten` behandelt und hier nicht berührt.

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 82 Mutanten, 53 gültig, 51 getötet, 2 überlebt, 29 ungültig. Beide Überlebenden vertauschen die Argumente eines Kleene-`und` oder `oder` (kommutativ) in `ersatzPersoenlichesErscheinen` und `ermaechtigtZurAuferlegung` und sind gleichwertig. Ohne brechenden Mutanten sind `verhandlungskosten_beispiele` und `bei_anderer_vereinbarung_rechtsstreit_offen`, weil `verhandlungskosten` und `rechtsstreitkostenAufgehoben` keinen gültigen Mutanten haben; Handmutant `| some _ => .nochOffen` getötet. § 44 bezieht sich mit `kostenfolgeNach44` auf die Kostenfolge der Hauptsache (`kostenfolge44_beispiele`, bei fehlender Ermächtigung `none`); `vergleichskostenAufgehoben` liefert `Ausgang`.

## Nicht modelliert

* @nicht-modelliert p40/abs2: Verweisvorschrift: Ob und inwieweit ein Ersatzanspruch besteht, bestimmen die Vorschriften dieses Titels (§§ 41 bis 55, siehe `ZPO.Kosten` und die Module dieses Pakets); der Absatz enthält selbst keine Rechenregel und keine Voraussetzung.
* Rechtsprechung zu Umsatzsteuer, Streitgenossenzuschlag, Nebenintervenienten, Vertreterwechsel und Ordnungsstrafen: nur zitiert oder gestrichen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 42, 44, 45a, 46, 47 ZPO, OGH RS0035834 (Kostentragung bei Streitgenossen, Kostenauferlegung, Vergleichskosten) | `kostenfolge44_beispiele`, `mehrbetrag_grenzen`

namespace AustrianLawLean.ZPO.Kostentragung40

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Kosten (Kostenfolge)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 40: Wer die Kosten zunächst bestreitet -/

/-- Wer eine Handlung veranlasst, die Kosten verursacht. -/
inductive Veranlasser where
  /-- Der Kläger durch eine eigene Prozesshandlung. -/
  | klaeger
  /-- Der Beklagte durch eine eigene Prozesshandlung. -/
  | beklagter
  /-- Beide Parteien gemeinschaftlich. -/
  | beideGemeinschaftlich
  /-- Das Gericht im Interesse beider Parteien, auf Antrag oder von Amts wegen. -/
  | gerichtImInteresseBeider
  deriving DecidableEq, Repr

/-- Wer die Kosten zunächst zu bestreiten hat. -/
inductive Kostentraeger where
  | klaeger
  | beklagter
  /-- Beide Parteien gemeinschaftlich (die Aufteilung nennt der Text nicht). -/
  | beideGemeinschaftlich
  deriving DecidableEq, Repr

/-- **§ 40 Abs 1:** Jede Partei bestreitet die durch ihre Prozesshandlungen verursachten Kosten zunächst selbst (Satz 1); die Kosten
gemeinschaftlich veranlasster oder vom Gericht im Interesse beider Parteien vorgenommener Handlungen bestreiten beide gemeinschaftlich
(Satz 2). Wie die gemeinschaftliche Tragung aufzuteilen ist, sagt der Text nicht.
@key p40/abs1/satz1
@key p40/abs1/satz2 -/
def zunaechstZuBestreiten : Veranlasser → Kostentraeger
  | .klaeger => .klaeger
  | .beklagter => .beklagter
  | .beideGemeinschaftlich => .beideGemeinschaftlich
  | .gerichtImInteresseBeider => .beideGemeinschaftlich

/-! ## § 42: Persönliche Bemühungen, Vertreter ohne Anwaltsstand -/

/-- **§ 42 Abs 1 Satz 1:** Für persönliche Bemühungen kann die Partei bei Feststellung der Prozesskosten keine Vergütung ansprechen
(Cent).
@key p42/abs1/satz1 -/
def verguetungPersoenlicheBemuehungen : Nat := 0

/-- Ergebnis des § 42 Abs 1 Satz 2. -/
inductive Ersatz42 where
  /-- Ersatz in Cent ist zu leisten. -/
  | ersatz (cent : Nat)
  /-- Der Satz sagt zu diesem Fall nichts (kein Umkehrschluss). -/
  | nichtGeregelt
  /-- Die Wertung „nothwendig“ ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 42 Abs 1 Satz 2:** War das persönliche Erscheinen vor Gericht notwendig (Wertung), und insbesondere wenn die Partei im Verfahren vor
Bezirksgerichten ohne Bevollmächtigten erscheint, ist für den durch Zeitversäumnis entstandenen Schaden und die Reiseauslagen Ersatz zu leisten
(Cent). Der zweite Fall ist ein Beispiel des ersten („insbesondere“) und löst den Ersatz ebenfalls aus; sonst sagt der Satz nichts
(`nichtGeregelt`).
@key p42/abs1/satz2 -/
def ersatzPersoenlichesErscheinen (notwendig : Wertung) (bezirksgerichtOhneBevollmaechtigten : Bool)
    (zeitversaeumnisSchaden reiseauslagen : Nat) : Ersatz42 :=
  match Wertung.oder notwendig (Wertung.ofBool bezirksgerichtOhneBevollmaechtigten) with
  | .ja => .ersatz (zeitversaeumnisSchaden + reiseauslagen)
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Wer die Partei vertritt. -/
inductive Vertreter where
  | rechtsanwalt
  | notar
  /-- Ein Bevollmächtigter, der weder dem Rechtsanwalts- noch dem Notariatsstand angehört. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 42 Abs 2:** Wird die Partei durch einen Bevollmächtigten außerhalb des Rechtsanwalts- und Notariatsstandes vertreten, hat der
unterliegende Gegner nur die Stempel- und anderen Staatsgebühren und die notwendigen Barauslagen zu ersetzen (Satz 1), es sei denn,
die Partei ist durch die Finanzprokuratur vertreten (Satz 2; auch durch Behörden oder Ämter). Ergebnis in Cent; `none`: Abs 2 beschränkt
den Ersatz nicht, es gelten die allgemeinen Regeln des Titels (`ZPO.Kosten`).
@key p42/abs2/satz1
@key p42/abs2/satz2 -/
def ersatzNachAbs2 (v : Vertreter) (finanzprokuratur : Bool) (gebuehren barauslagen : Nat) : Option Nat :=
  match v with
  | .rechtsanwalt => none
  | .notar => none
  | .sonstiger => if finanzprokuratur then none else some (gebuehren + barauslagen)

/-! ## § 44: Kosten wegen verspäteten Vorbringens -/

/-- **§ 44 Abs 1 und 2:** Das Gericht kann der Partei, die verspätetes Vorbringen macht, auch wenn sie obsiegt, den Ersatz der Prozesskosten ganz
oder teilweise auferlegen, wenn die Überzeugung besteht, dass sie das Vorbringen früher geltend machen konnte (Abs 2: früher hätte anbringen
sollen, so im vorbereitenden Schriftsatz der obsiegenden Partei) und die Zulassung die Erledigung verzögert. Beides sind Wertungen des Gerichts.
Das Ergebnis ist die Ermächtigung (`ja`), nicht die Pflicht (Ermessen, „kann“). Wie sie auf die Kostenfolge der Hauptsache wirkt, steht in
`kostenfolgeNach44`.
@key p44/abs1
@key p44/abs2 -/
def ermaechtigtZurAuferlegung (frueherGeltendMachbar verzoegerung : Wertung) : Wertung :=
  Wertung.und frueherGeltendMachbar verzoegerung

/-- Welche Partei das verspätete Vorbringen macht. -/
inductive Partei44 where
  | klaeger
  | beklagter
  deriving DecidableEq, Repr

/-- **§ 44, Wirkung auf die Kostenfolge der Hauptsache:** Die Ermächtigung überlagert die Kostenfolge der Hauptsache (`ZPO.Kosten.Kostenfolge`),
„auch wenn sie obsiegt“. Übt das Gericht die Ermächtigung aus und legt der verspätet vorbringenden Partei den ganzen Ersatz auf, trägt sie ihn,
auch wenn sie nach der Hauptsache obsiegt hätte. Dass „ganzer Ersatz“ als volle Kostenlast gegenüber dem Gegner gelesen wird, ist eine Lesart
(siehe Wortlautfragen). Fehlt die Ermächtigung (`nein`), schweigt § 44 (`none`); die Kostenfolge der Hauptsache gilt dann nach §§ 41 ff.,
nicht nach § 44. In den übrigen Fällen (Ermächtigung offen; Ermächtigung ohne Auferlegung des ganzen Ersatzes, also Teil oder nichts, Ermessen)
sagt das Modell nichts (`none`). -/
def kostenfolgeNach44 (_hauptsache : Kostenfolge) (verspaetet : Partei44) (ermaechtigt : Wertung) (ganzenErsatzAuferlegt : Bool) :
    Option Kostenfolge :=
  match ermaechtigt with
  | .nein => none
  | .ja =>
    if ganzenErsatzAuferlegt then
      some (match verspaetet with | .klaeger => .klaegerErsetztAlles | .beklagter => .beklagterErsetztAlles)
    else none
  | .offen => none

/-! ## § 45a: Kosten in Ehesachen -/

/-- Die Kostenfolge in Ehesachen. -/
inductive Kostenfolge45a where
  /-- Die Kosten sind gegeneinander aufzuheben (Abs 1 Satz 1). -/
  | gegeneinanderAufgehoben
  /-- Der schuldige Ehegatte hat dem anderen die Kosten zu ersetzen (Abs 2). -/
  | schuldigerErsetzt
  /-- Weder Abs 1 noch Abs 2 trifft zu. -/
  | nichtGeregelt
  /-- Abs 1 und Abs 2 treffen zu und gehen verschieden aus. -/
  | offenAbs1GegenAbs2
  deriving DecidableEq, Repr

/-- Die Ehesache und ihr Ausgang (alle Felder Pflichtfelder). -/
structure Ehesache where
  /-- Es wurde auf Scheidung oder Aufhebung erkannt oder die Ehe für nichtig erklärt. -/
  ehegeloest : Bool
  /-- Der unterlegene Teil ist hieran schuldig. -/
  unterlegenerTeilSchuldig : Bool
  /-- Die Ehe wurde nach § 55 Ehegesetz geschieden. -/
  scheidungNachParagraph55 : Bool
  /-- Das Scheidungsurteil enthält einen Ausspruch über das Verschulden an der Zerrüttung. -/
  verschuldensausspruch : Bool
  deriving DecidableEq, Repr

/-- **§ 45a Abs 1 Satz 1** allein gelesen: Wird auf Scheidung oder Aufhebung erkannt oder die Ehe für nichtig erklärt, ohne dass der
unterlegene Teil hieran schuldig ist, sind die Kosten gegeneinander aufzuheben.
@key p45a/abs1/satz1 -/
def nachAbs1 (e : Ehesache) : Option Kostenfolge45a :=
  if e.ehegeloest && !e.unterlegenerTeilSchuldig then some .gegeneinanderAufgehoben else none

/-- **§ 45a Abs 2** allein gelesen: Wird die Ehe nach § 55 Ehegesetz geschieden und enthält das Urteil einen Ausspruch über das
Verschulden an der Zerrüttung, hat der schuldige Ehegatte dem anderen die Kosten zu ersetzen.
@key p45a/abs2 -/
def nachAbs2 (e : Ehesache) : Option Kostenfolge45a :=
  if e.ehegeloest && e.scheidungNachParagraph55 && e.verschuldensausspruch then some .schuldigerErsetzt else none

/-- Gesamtfolge: trifft nur eine der beiden Regeln zu, gilt sie; treffen beide zu und gehen sie verschieden aus, ist es offen (der Text
sagt nicht, ob Abs 2 dem Abs 1 vorgeht). -/
def kostenfolge45a (e : Ehesache) : Kostenfolge45a :=
  match nachAbs1 e, nachAbs2 e with
  | some a, some b => if a = b then a else .offenAbs1GegenAbs2
  | some a, none => a
  | none, some b => b
  | none, none => .nichtGeregelt

/-- **§ 45a Abs 1 Satz 2:** Hat eine Partei von den Barauslagen des § 43 Abs 1 letzter Satz mehr als die Hälfte bestritten, hat ihr der
andere Ehegatte den Mehrbetrag zu ersetzen: das Mehr über die Hälfte der Gesamtsumme (abgerundet auf ganze Cent). Der Satz steht im
Absatz über die Aufhebung der Kosten; er gilt hier nur für diese Folge, sonst `none`. Beträge in Cent.
@key p45a/abs1/satz2 -/
def mehrbetragBarauslagen (f : Kostenfolge45a) (gesamt eigene : Nat) : Option Nat :=
  match f with
  | .gegeneinanderAufgehoben => some ((2 * eigene - gesamt) / 2)
  | _ => none

/-- Die Kostenfolge des § 45a als Kostenfolge der Hauptsache (`ZPO.Kosten.Kostenfolge`), soweit sie sich ohne Angabe der Partei abbilden lässt:
gegeneinander aufgehoben ist `aufgehoben`; wer der schuldige Teil ist, steht nicht in `Kostenfolge45a`, deshalb `none`. -/
def alsKostenfolge : Kostenfolge45a → Option Kostenfolge
  | .gegeneinanderAufgehoben => some .aufgehoben
  | _ => none

/-! ## § 46: Mehrere Ersatzpflichtige -/

/-- Wie die Ersatzpflichtigen in der Hauptsache haften. -/
inductive Haftung where
  | nichtSolidarisch
  | solidarisch
  deriving DecidableEq, Repr

/-- Die Verteilung der Ersatzpflicht. -/
inductive Verteilung where
  /-- Nach Kopfteilen (Abs 1 Satz 1). -/
  | nachKopftheilen
  /-- Nach dem Verhältnis der Beteiligung am Rechtsstreit (Abs 1 Satz 2). -/
  | nachBeteiligung
  /-- Solidarisch für alle zugesprochenen Kosten (Abs 2 Satz 1). -/
  | solidarisch
  /-- Ob die Beteiligung erheblich verschieden ist, steht nicht fest. -/
  | offenKopfOderBeteiligung
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 und Abs 2 Satz 1:** Nicht solidarisch haftende Personen ersetzen nach Kopfteilen, bei erheblicher Verschiedenheit der
Beteiligung nach dem Verhältnis dieser Beteiligung (Wertung); solidarisch Haftende haften auch für die zugesprochenen Prozesskosten
solidarisch. Eine Beteiligung, über deren Verschiedenheit nichts feststeht, lässt die Verteilung offen.
@key p46/abs1/satz1
@key p46/abs1/satz2
@key p46/abs2/satz1 -/
def verteilung46 (h : Haftung) (erheblichVerschieden : Wertung) : Verteilung :=
  match h, erheblichVerschieden with
  | .solidarisch, _ => .solidarisch
  | .nichtSolidarisch, .nein => .nachKopftheilen
  | .nichtSolidarisch, .ja => .nachBeteiligung
  | .nichtSolidarisch, .offen => .offenKopfOderBeteiligung

/-- Der Kopfteil der Kosten bei `n` Personen (abgerundet auf ganze Cent; der Rest ist nicht verteilt, der Text sagt nichts zu ihm). -/
def kopfteil (kosten n : Nat) : Nat := kosten / n

/-- Der Anteil einer Person nach dem Verhältnis ihrer Beteiligung `b` zur Summe `summe` aller Beteiligungen (abgerundet). -/
def anteilNachBeteiligung (kosten b summe : Nat) : Nat := kosten * b / summe

/-- **§ 46 Abs 2 Satz 2:** Für die Kosten besonderer Prozesshandlungen einzelner Beteiligter haben die übrigen nicht zu haften
(`some false`); für den Beteiligten, der sie vorgenommen hat, sagt der Satz nichts (`none`).
@key p46/abs2/satz2 -/
def uebrigeHaftenFuerBesondereHandlung (eigeneHandlung : Bool) : Option Bool :=
  if eigeneHandlung then none else some false

/-! ## § 47: Kosten des Vergleichs -/

/-- Was die Parteien zu den Kosten des Vergleichs vereinbart haben. -/
inductive Vereinbarung47 where
  /-- Nichts über die Kosten. -/
  | keine
  /-- Eine eigene Regelung der Kosten (etwa eine Quote). -/
  | andereRegelung
  /-- Die Kostenentscheidung wurde dem Gericht vorbehalten (nach RS0035864 zulässig). -/
  | vorbehaltGerichtlicheEntscheidung
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1 Satz 1:** Die Kosten eines abgeschlossenen Vergleichs sind, wenn nicht etwas anderes vereinbart wird, gegenseitig
aufgehoben (`besteht`); wurde etwas anderes vereinbart (auch der Vorbehalt der gerichtlichen Kostenentscheidung), trifft die Regel keine
Aussage (`nichtGeregelt`).
@key p47/abs1/satz1 -/
def vergleichskostenAufgehoben : Vereinbarung47 → Ausgang
  | .keine => .besteht
  | .andereRegelung => .nichtGeregelt
  | .vorbehaltGerichtlicheEntscheidung => .nichtGeregelt

/-- **§ 47 Abs 1 Satz 2:** Dasselbe gilt für die Kosten des durch Vergleich erledigten Rechtsstreits, soweit ihr Ersatz nicht bereits
einer Partei rechtskräftig auferlegt ist. Ob der Vorbehalt „wenn nicht etwas anderes vereinbart wird“ aus Satz 1 auch für Satz 2 gilt
(„Dasselbe“), sagt der Text nicht; bei einer Vereinbarung lässt das Modell es offen.
@key p47/abs1/satz2 -/
def rechtsstreitkostenAufgehoben : Vereinbarung47 → Ausgang
  | .keine => .besteht
  | .andereRegelung => .offen
  | .vorbehaltGerichtlicheEntscheidung => .offen

/-- Der Teil der Kosten des Rechtsstreits, der nach Satz 2 aufgehoben wird: alle Kosten abzüglich des schon rechtskräftig Auferlegten. -/
def aufgehobenerTeil (gesamt rechtskraeftigAuferlegt : Nat) : Nat := gesamt - rechtskraeftigAuferlegt

/-- Die Folge für die Kosten erfolgloser Vergleichsverhandlungen. -/
inductive Verhandlungskosten where
  /-- Die Pflicht zum Ersatz hängt von der Entscheidung der Hauptsache ab, die so ausgefallen ist (Kostenfolge der Hauptsache). -/
  | abhaengigVon (hauptsache : Kostenfolge)
  /-- Die Hauptsache ist noch nicht entschieden. -/
  | nochOffen
  deriving DecidableEq, Repr

/-- **§ 47 Abs 2:** Bleiben Vergleichsverhandlungen erfolglos, ist die Verpflichtung zum Ersatz der damit verbundenen Kosten von der
Entscheidung der Hauptsache abhängig. Wie, sagt der Text nicht; das Modell hält nur die Abhängigkeit fest.
@key p47/abs2 -/
def verhandlungskosten (hauptsache : Option Kostenfolge) : Verhandlungskosten :=
  match hauptsache with
  | some k => .abhaengigVon k
  | none => .nochOffen

/-! ## Sätze -/

/-- § 40 Abs 1: Alle vier Veranlasser, jeder Ausgang. -/
theorem zunaechst_zu_bestreiten_beispiele :
    zunaechstZuBestreiten .klaeger = .klaeger ∧ zunaechstZuBestreiten .beklagter = .beklagter ∧
    zunaechstZuBestreiten .beideGemeinschaftlich = .beideGemeinschaftlich ∧
    zunaechstZuBestreiten .gerichtImInteresseBeider = .beideGemeinschaftlich := by decide

/-- § 40 Abs 1: Handelt eine Partei allein, bestreitet nur sie die Kosten. -/
theorem eigene_handlung_eigene_kosten (v : Veranlasser) (h1 : v ≠ .beideGemeinschaftlich) (h2 : v ≠ .gerichtImInteresseBeider) :
    zunaechstZuBestreiten v ≠ .beideGemeinschaftlich := by
  cases v <;> simp_all [zunaechstZuBestreiten]

/-- § 42 Abs 1: Persönliche Bemühungen werden nie vergütet; notwendiges Erscheinen: Schaden und Reise (Beispiel 80 Euro Verdienstentgang,
25 Euro Reise), sonst keine Aussage. -/
theorem abs1_beispiele :
    verguetungPersoenlicheBemuehungen = 0 ∧
    ersatzPersoenlichesErscheinen .ja false 8000 2500 = .ersatz 10500 ∧
    ersatzPersoenlichesErscheinen .nein false 8000 2500 = .nichtGeregelt ∧
    ersatzPersoenlichesErscheinen .offen false 8000 2500 = .offen ∧
    ersatzPersoenlichesErscheinen .nein true 8000 2500 = .ersatz 10500 ∧
    ersatzPersoenlichesErscheinen .offen true 8000 2500 = .ersatz 10500 := by decide

/-- § 42 Abs 2: Nur ein Bevollmächtigter außerhalb von Anwalts- und Notariatsstand beschränkt den Ersatz (auf Gebühren und Barauslagen);
bei der Finanzprokuratur gilt die Beschränkung nicht; Rechtsanwalt und Notar: keine Aussage. -/
theorem abs2_beispiele :
    ersatzNachAbs2 .sonstiger false 12000 3000 = some 15000 ∧
    ersatzNachAbs2 .sonstiger true 12000 3000 = none ∧
    ersatzNachAbs2 .rechtsanwalt false 12000 3000 = none ∧
    ersatzNachAbs2 .notar true 12000 3000 = none := by decide

/-- § 42 Abs 2: Die Beschränkung hängt weder von den Gebühren noch von den Barauslagen allein ab: Beide zählen mit. -/
theorem abs2_summe (g b : Nat) : ersatzNachAbs2 .sonstiger false g b = some (g + b) := rfl

/-- § 44: Alle Ausgänge der Ermächtigung (Kleene-`und` der beiden Wertungen): beides `ja` gibt `ja`; ein `nein` genügt für `nein`, auch bei
offener anderer Wertung; sonst `offen`. -/
theorem ermaechtigung_beispiele :
    ermaechtigtZurAuferlegung .ja .ja = .ja ∧ ermaechtigtZurAuferlegung .ja .nein = .nein ∧
    ermaechtigtZurAuferlegung .nein .ja = .nein ∧ ermaechtigtZurAuferlegung .offen .ja = .offen ∧
    ermaechtigtZurAuferlegung .offen .nein = .nein ∧ ermaechtigtZurAuferlegung .offen .offen = .offen := by decide

/-- § 44, „auch wenn sie obsiegt“: Der obsiegende Kläger, der verspätet vorbringt, trägt bei ausgeübter Ermächtigung die Kosten; ebenso der
obsiegende Beklagte; ohne Ermächtigung schweigt § 44 (`none`); offen oder Teilauferlegung: keine Aussage. -/
theorem kostenfolge44_beispiele :
    kostenfolgeNach44 .beklagterErsetztAlles .klaeger .ja true = some .klaegerErsetztAlles ∧
    kostenfolgeNach44 .klaegerErsetztAlles .beklagter .ja true = some .beklagterErsetztAlles ∧
    kostenfolgeNach44 .beklagterErsetztAlles .klaeger .nein true = none ∧
    kostenfolgeNach44 .aufgehoben .klaeger .ja false = none ∧
    kostenfolgeNach44 .aufgehoben .klaeger .offen true = none := by decide

/-- § 45a: Die vier Ausgänge. Scheidung ohne Schuld des Unterlegenen: aufgehoben; Scheidung nach § 55 EheG mit Verschuldensausspruch und
schuldigem Unterlegenen: der Schuldige ersetzt; Verschuldensausspruch bei nicht schuldigem Unterlegenen: offen; Abweisung der Klage: nicht geregelt. -/
theorem kostenfolge45a_beispiele :
    kostenfolge45a ⟨true, false, false, false⟩ = .gegeneinanderAufgehoben ∧
    kostenfolge45a ⟨true, true, true, true⟩ = .schuldigerErsetzt ∧
    kostenfolge45a ⟨true, false, true, true⟩ = .offenAbs1GegenAbs2 ∧
    kostenfolge45a ⟨false, false, false, false⟩ = .nichtGeregelt ∧
    kostenfolge45a ⟨true, true, false, false⟩ = .nichtGeregelt ∧
    kostenfolge45a ⟨false, false, false, true⟩ = .nichtGeregelt := by decide

/-- § 45a: Nur die Aufhebung lässt sich als Kostenfolge der Hauptsache abbilden. -/
theorem als_kostenfolge_beispiele :
    alsKostenfolge .gegeneinanderAufgehoben = some .aufgehoben ∧ alsKostenfolge .schuldigerErsetzt = none ∧
    alsKostenfolge .nichtGeregelt = none ∧ alsKostenfolge .offenAbs1GegenAbs2 = none := by decide

/-- § 45a Abs 1 Satz 2, beidseitig: Bei einer Summe von 1 000 Cent bringt genau die Hälfte keinen Mehrbetrag, ein Cent mehr einen von
1 Cent, 300 Cent mehr einen von 300 Cent; bei ungerader Summe (1 001 Cent, eigene 501) beträgt der Mehrbetrag einen halben Cent, abgerundet 0. -/
theorem mehrbetrag_grenzen :
    mehrbetragBarauslagen .gegeneinanderAufgehoben 1000 500 = some 0 ∧
    mehrbetragBarauslagen .gegeneinanderAufgehoben 1000 501 = some 1 ∧
    mehrbetragBarauslagen .gegeneinanderAufgehoben 1000 800 = some 300 ∧
    mehrbetragBarauslagen .gegeneinanderAufgehoben 1001 501 = some 0 ∧
    mehrbetragBarauslagen .schuldigerErsetzt 1000 800 = none := by decide

/-- § 45a Abs 1 Satz 2: Der Mehrbetrag übersteigt nie die eigenen Auslagen. -/
theorem mehrbetrag_hoechstens_eigene (g e : Nat) :
    (mehrbetragBarauslagen .gegeneinanderAufgehoben g e).getD 0 ≤ e := by
  simp only [mehrbetragBarauslagen, Option.getD_some]
  omega

/-- § 46: Nicht solidarisch haftende Personen: Kopfteile, bei erheblicher Verschiedenheit nach Beteiligung, sonst offen; Solidarhaftung
gilt unabhängig davon. -/
theorem verteilung46_beispiele :
    verteilung46 .nichtSolidarisch .nein = .nachKopftheilen ∧
    verteilung46 .nichtSolidarisch .ja = .nachBeteiligung ∧
    verteilung46 .nichtSolidarisch .offen = .offenKopfOderBeteiligung ∧
    verteilung46 .solidarisch .nein = .solidarisch ∧
    verteilung46 .solidarisch .offen = .solidarisch := by decide

/-- § 46 Abs 1: Die Kopfteile übersteigen zusammen nie die Kosten, und der Rest ist kleiner als die Zahl der Personen. -/
theorem kopfteile_summe (kosten n : Nat) (hn : 0 < n) :
    n * kopfteil kosten n ≤ kosten ∧ kosten < n * kopfteil kosten n + n := by
  unfold kopfteil
  constructor
  · exact Nat.mul_div_le kosten n
  · have := Nat.lt_mul_div_succ kosten hn
    rw [Nat.mul_succ] at this
    exact this

/-- § 46 Abs 1 Satz 2: Wer die Hälfte der Beteiligung hat, trägt höchstens die Hälfte der Kosten; Beispiel: 1 000 Euro, Beteiligung 3 zu 1. -/
theorem beteiligung_beispiele :
    anteilNachBeteiligung 100000 3 4 = 75000 ∧ anteilNachBeteiligung 100000 1 4 = 25000 ∧ kopfteil 100000 4 = 25000 := by decide

/-- § 46 Abs 2 Satz 2: Die übrigen Beteiligten haften nicht für die besonderen Handlungen einzelner. -/
theorem besondere_handlung_beispiele :
    uebrigeHaftenFuerBesondereHandlung false = some false ∧ uebrigeHaftenFuerBesondereHandlung true = none := by decide

/-- § 47 Abs 1: Alle Ausgänge: Vergleichskosten aufgehoben oder anders vereinbart; Rechtsstreitkosten aufgehoben oder offen. -/
theorem vergleichskosten_beispiele :
    vergleichskostenAufgehoben .keine = .besteht ∧ vergleichskostenAufgehoben .andereRegelung = .nichtGeregelt ∧
    vergleichskostenAufgehoben .vorbehaltGerichtlicheEntscheidung = .nichtGeregelt ∧
    rechtsstreitkostenAufgehoben .keine = .besteht ∧ rechtsstreitkostenAufgehoben .andereRegelung = .offen ∧
    rechtsstreitkostenAufgehoben .vorbehaltGerichtlicheEntscheidung = .offen := by decide

/-- § 47 Abs 1: Gilt für den Vergleich nach Satz 1 die Aufhebung nicht, bleibt sie für die Kosten des Rechtsstreits nach Satz 2 offen (nicht `ausgeschlossen`, nicht `besteht`). -/
theorem bei_anderer_vereinbarung_rechtsstreit_offen (v : Vereinbarung47) :
    vergleichskostenAufgehoben v = .nichtGeregelt → rechtsstreitkostenAufgehoben v = .offen := by
  cases v <;> simp [vergleichskostenAufgehoben, rechtsstreitkostenAufgehoben]

/-- § 47 Abs 1 Satz 2, beidseitig: Das rechtskräftig Auferlegte bleibt, der Rest wird aufgehoben; ist alles auferlegt, ist nichts aufzuheben. -/
theorem aufgehobener_teil_grenzen :
    aufgehobenerTeil 100000 0 = 100000 ∧ aufgehobenerTeil 100000 40000 = 60000 ∧ aufgehobenerTeil 100000 100000 = 0 := by decide

/-- § 47 Abs 2: Entschieden oder nicht. -/
theorem verhandlungskosten_beispiele :
    verhandlungskosten (some .aufgehoben) = .abhaengigVon .aufgehoben ∧ verhandlungskosten none = .nochOffen := by decide

end AustrianLawLean.ZPO.Kostentragung40
