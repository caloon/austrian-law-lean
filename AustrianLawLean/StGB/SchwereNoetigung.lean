import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Schwere Nötigung und Zwangsheirat (§§ 106, 106a StGB)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 106 (`NOR40173628`), § 106a (`NOR40173739`).

§ 106 hebt die einfache Nötigung (§ 105, siehe `StGB.Delikte.strafrahmenNoetigung`) auf sechs Monate bis fünf Jahre, wenn eines von drei Merkmalen hinzukommt (Drohung mit einem Katalog schwerer Übel,
qualvoller Zustand, besonders wichtige Interessen), und auf ein bis zehn Jahre bei Selbstmord(versuch) und bei den Erschwerungen des Abs 3. § 106a stellt die Nötigung zur Eheschließung oder zur
eingetragenen Partnerschaft eigens unter Strafe und verweist für die Folge auf § 106 Abs 2. Das Modell trennt den **Tatbestand** (Wertungen mit der Voreinstellung `offen`, Kleene-Verknüpfung, der Katalog
des Abs 1 Z 1 als Liste von Einträgen mit je einer Wertung) vom **Strafrahmen** (Daten mit beidseitigen Grenzen). Rechtswidrigkeit und Schuld, Konkurrenz und Strafzumessung sind nicht modelliert; „strafbar“ heißt nur: Tatbestand erfüllt,
dieser Rahmen ist anzuwenden.

Zitate:
* **§ 106 Abs 1 StGB:** „Wer eine Nötigung begeht, indem er 1. mit dem Tod, mit einer erheblichen Verstümmelung oder einer auffallenden Verunstaltung, mit einer Entführung, mit einer Brandstiftung, mit einer Gefährdung durch Kernenergie, ionisierende Strahlen oder Sprengmittel oder mit der Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung droht, 2. die genötigte oder eine andere Person, gegen die sich die Gewalt oder gefährliche Drohung richtet, durch diese Mittel längere Zeit hindurch in einen qualvollen Zustand versetzt oder 3. die genötigte Person zur Prostitution oder zur Mitwirkung an einer pornographischen Darbietung (§ 215a Abs. 3) oder sonst zu einer Handlung, Duldung oder Unterlassung veranlasst, die besonders wichtige Interessen der genötigten oder einer dritten Person verletzt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 106 Abs 2 StGB:** „Hat die Tat den Selbstmord oder einen Selbstmordversuch der genötigten oder einer anderen Person, gegen die sich die Gewalt oder gefährliche Drohung richtet, zur Folge, so ist der Täter mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 106 Abs 3 StGB:** „Ebenso ist zu bestrafen, wer eine Nötigung zur Prostitution oder zur Mitwirkung an einer pornographischen Darbietung gegen eine unmündige Person, im Rahmen einer kriminellen Vereinigung, unter Anwendung schwerer Gewalt oder so begeht, dass durch die Tat das Leben der Person vorsätzlich oder grob fahrlässig (§ 6 Abs. 3) gefährdet wird oder die Tat einen besonders schweren Nachteil für die Person zur Folge hat.“
* **§ 106a Abs 1 StGB:** „Wer eine Person mit Gewalt oder durch gefährliche Drohung oder Drohung mit dem Abbruch oder Entzug der familiären Kontakte zur Eheschließung oder zur Begründung einer eingetragenen Partnerschaft nötigt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 106a Abs 2 StGB:** „Ebenso ist zu bestrafen, wer eine Person in der Absicht, dass sie in einem anderen Staat als in dem, dessen Staatsangehörigkeit sie besitzt oder in dem sie ihren gewöhnlichen Aufenthalt hat, zur Eheschließung oder zur Begründung einer eingetragenen Partnerschaft gezwungen werde (Abs. 1), durch Täuschung über dieses Vorhaben verleitet oder mit Gewalt oder durch gefährliche Drohung oder Drohung mit dem Abbruch oder Entzug der familiären Kontakte nötigt, sich in einen anderen Staat zu begeben, oder sie mit Gewalt oder unter Ausnützung ihres Irrtums über dieses Vorhaben in einen anderen Staat befördert.“
* **§ 106a Abs 3 StGB:** „§ 106 Abs. 2 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 106 (60 Treffer, 10 gelesen), § 106a (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* **§ 106, OGH RS0092959** (`ECLI:AT:OGH0002:1992:RS0092959`, 14Os138/91; 15Os40/07g; 14Os63/11p; …; 2026-06-11): »Die Androhung einer (begründeten oder unbegründeten) Strafanzeige erfüllt diese Qualifikation nicht schlechthin. Dazu bedarf es vielmehr einer mit Rücksicht auf die Verhältnisse (§ 74 Z 5 StGB) vorgenommenen individuellen Prüfung.« Das trägt, dass die Drohung mit der Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung eine Wertung des Aufrufers ist (Feld `vernichtungExistenzOderStellung`), nie ein Katalogfall.
* **§ 106, OGH RS0092878** (`ECLI:AT:OGH0002:1980:RS0092878`, 12Os58/80; 9Os152/80; 12Os31/81; …; 2023-11-08): »Eine Drohung mit dem Tode ist eine solche, bei welcher der Täter im Bedrohten Furcht vor einem Anschlag auf sein Leben hervorrufen wollte und der Bedrohte den Umständen nach objektiv den Eindruck gewinnen konnte, der Täter sei in der Lage und willens, die Drohung auch wahrzumachen.« Auslegung des Katalogpunkts „mit dem Tod“; ob eine Drohung darunter fällt, entscheidet der Aufrufer mit der Wertung beim Eintrag `tod` in der Liste `drohungKatalog`.
* **§ 106, OGH RS0092957** (`ECLI:AT:OGH0002:1992:RS0092957`, 14Os124/92; 12Os121/95; 1995-10-12): »Bei den in § 106 Abs 1 Z 1 StGB enthaltenen Fällen handelt es sich um gleichwertige Begehungsformen ein und derselben Deliktsqualifikation.« Das trägt, dass jeder Eintrag des Katalogs für sich genügt (Kleene-„oder“ über die Einträge, `katalog_eintrag_genuegt`) und kein Eintrag einem anderen vorgeht.
* **§ 106, OGH RS0092088** (`ECLI:AT:OGH0002:1987:RS0092088`, 10Os189/86; 14Os140/03; 13Os14/11z; …; 2023-06-28): »Für die Beurteilung einer Äußerung als gefährliche Drohung ist nicht ihr Wortlaut maßgebend, sondern die ihr in der konkreten Situation zukommende Bedeutung« Die Einordnung einer Äußerung als Drohung gehört zur Nötigung (Feld `noetigung`), nicht zu den Qualifikationen.
* **§ 106, OGH RS0093043** (`ECLI:AT:OGH0002:1979:RS0093043`, 12Os64/79; 12Os187/93 (12Os188/93; 12Os189/93); …; 2026-02-18): »als qualifizierte Nötigungsziele im Sinne des § 106 Abs 1 Z 3 StGB nur besonders schwerwiegende Handlungen, Duldungen oder Unterlassungen in Betracht, die - den nach § 106 Abs 1 Z 1 und 2 StGB die Nötigung qualifizierenden schweren Nachteilen vergleichbar - gegen besonders wichtige Interessen (des Genötigten oder eines Dritten) gerichtet sind.« Das trägt die Wertung `besondersWichtigeInteressen`: Sie ist mehr als eine bloße Nötigung; das Modell entscheidet sie nicht.
* **§ 106, OGH RS0134880** (`ECLI:AT:OGH0002:2024:RS0134880`, 12Os16/24f; 12Os142/25m; 2026-02-18): »§ 106 Abs 1 Z 3 letzter Fall StGB erfasst auch Erniedrigungen und Demütigungen, die das mit einer Nötigung (§ 105 Abs 1 StGB) üblicherweise verbundene Maß erheblich überschreiten.« Auch das ist eine Auslegung des Feldes `besondersWichtigeInteressen` („sonst zu einer Handlung, Duldung oder Unterlassung veranlasst“): Erniedrigungen und Demütigungen zählen, wenn sie das übliche Maß erheblich überschreiten.
* **§ 106, OGH RS0093747** (`ECLI:AT:OGH0002:1984:RS0093747`, 10Os150/83; 10Os111/85; 14Os70/06k; …; 2023-12-14): »Auch in bezug auf das tatbestandsmäßige Erzwingen eines bestimmen Opfer-Verhaltens ist nicht Absicht erforderlich, sondern Vorsatz jeder Art ausreichend.« Das trägt, dass das Modell nur `vorsatz` (jeder Art, § 7 Abs 1) verlangt, keine Absicht.
* **§ 106, OGH RS0090842** (`ECLI:AT:OGH0002:1980:RS0090842`, 13Os72/80; 12Os5/01; 12Os74/11s; …; 2023-12-20): »Eine nur auf Freiheitsentziehung abzielende Drohung oder Gewalttätigkeit, die nicht zugleich der strengeren Bestimmung des § 106 StGB unterfällt, ist nur nach § 99 StGB zu beurteilen« Abgrenzung zu § 99, nicht modelliert.
* **§ 106a, OGH RS0132259** (`ECLI:AT:OGH0002:2018:RS0132259`, 11Os78/18g; 2018-10-16): »Auch bei Begehung des Verbrechens der Zwangsheirat nach § 106a Abs 1 StGB (bloß) durch Drohung mit dem Abbruch oder Entzug der familiären Kontakte kommt bei Eintritt der entsprechenden Folgen der Tat gemäß § 106a Abs 3 StGB die Qualifikation nach § 106 Abs 2 StGB zur Anwendung.« Das trägt `zwangsheirat_kontaktdrohung_selbstmord`.

Gestrichen: RS0091146 (Spezialität von Blutschande und Nötigung zum Beischlaf), RS0119552 (prozessuale Zusammenfassung gleichartiger Taten) und RS0031128 (zum Begriff der Verunstaltung im früheren Strafgesetz und im Haftpflichtrecht) tragen nichts zu den Merkmalen dieser Paragraphen bei.

## Spannungen

* **„Ebenso“ in Abs 3:** Abs 3 sagt „Ebenso ist zu bestrafen“ und nennt keinen Rahmen. Der Wortlaut lässt zwei Bezüge zu: auf die Strafdrohung des unmittelbar vorangehenden Abs 2 (ein bis zehn Jahre) oder auf die des Abs 1 (sechs Monate bis fünf Jahre). Das Modell liest „ebenso“ als Bezug auf Abs 2 (`rahmen106Abs2`); eine Entscheidung der Rechtsprechung dazu wurde nicht gelesen. Die andere Lesart gäbe `rahmen106Abs1`.
* **Katalog und Generalklausel in Z 1:** Z 1 nennt neben acht Drohungsinhalten die „Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung“; RS0092959 behandelt diese als weit gefasste Generalklausel mit individueller Prüfung. Das Modell führt sie deshalb als Wertung und nicht in der Katalogliste.

## Befunde

* **Verbrechen (`rahmen_verbrechen`):** Beide Rahmen (§ 106 Abs 1 bis fünf Jahre, Abs 2 und 3 bis zehn Jahre) sind bei Vorsatz Verbrechen (§ 17 Abs 1).
* **Ohne Nötigung keine Qualifikation (`ohne_noetigung_kein_tatbestand106`):** Jedes Merkmal des Abs 1 setzt eine Nötigung voraus; fehlt sie, ist § 106 nicht erfüllt, auch wenn ein Katalogübel gedroht wurde (in Betracht kommt dann etwa die gefährliche Drohung, `StGB.Delikte.strafrahmenDrohung`).
* **Jedes der drei Merkmale genügt (`beurteile106_ausgaenge`):** Z 1, Z 2 oder Z 3 allein; das Modell verknüpft sie mit Kleene-„oder“ (RS0092957: gleichwertige Begehungsformen innerhalb der Z 1; RS0093043 zu Z 3).
* **Selbstmord hebt den Rahmen, aber nur zu einem Tatbestand (`selbstmord_rahmen`, `ohne_abs1_kein_abs2`):** Hat die Tat den Selbstmord oder einen Selbstmordversuch zur Folge und ist die Folge zuzurechnen, gilt ein bis zehn Jahre; ist die Folge nicht zuzurechnen, bleibt es bei Abs 1. Ohne Tatbestand des Abs 1 oder 3 ergibt auch ein Selbstmord keinen Rahmen, weil Abs 2 an „die Tat“ anknüpft.
* **Zwangsheirat (`beurteile106a_ausgaenge`):** Abs 1 und Abs 2 haben je sechs Monate bis fünf Jahre; mit Selbstmord(versuch) als Folge ein bis zehn Jahre (Abs 3 in Verbindung mit § 106 Abs 2), auch bei Drohung nur mit dem Abbruch der familiären Kontakte (RS0132259).
* **Annahmen:** Alle Begriffe, die der Wortlaut offen lässt (Nötigung, Verstümmelung, Verunstaltung, qualvoller Zustand, „besonders wichtige Interessen“, schwere Gewalt, besonders schwerer Nachteil, Lebensgefährdung, Vorsatz, Zurechnung der Folge), sind Wertungen des Aufrufers. „Unmündig“ ist nach § 74 Abs 1 Z 1 StGB berechnet (wer das vierzehnte Lebensjahr noch nicht vollendet hat).
  Jeder Eintrag des Katalogs der Z 1 hat eine eigene Wertung; die leere Liste heißt: kein Katalogübel festgestellt; ein Eintrag `offen` macht Z 1 `offen`, nicht `nein`. Ob die Folge des Selbstmords eine fahrlässige Verursachung verlangt (§ 7 Abs 2), ist als Wertung `folgeZuzurechnen` offen gelassen. Die Mitgliedschaft in einer kriminellen Vereinigung ist eine Tatsache des Aufrufers.

## Nicht modelliert

* Die einfache Nötigung selbst (§ 105, `StGB.Delikte.strafrahmenNoetigung`): Hier ist sie die Wertung `noetigung`, die der Aufrufer nach § 105 beantwortet. Abgrenzung zu § 99 (RS0090842), Konkurrenz, Rechtswidrigkeit und Schuld, Strafzumessung, Versuch (§ 15), Beteiligung (§ 12), Verjährung.
* Die Begriffe des Abs 1 Z 1 im Einzelnen (Kernenergie, Sprengmittel, Brandstiftung), § 215a Abs 3 (pornographische Darbietung) und die Rechtsprechung zu § 106, soweit sie nicht in den zehn gelesenen Rechtssätzen steht (50 weitere Treffer, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106, 106a StGB, OGH RS0092959, RS0092878, RS0092957, RS0092088, RS0093043, RS0134880, RS0093747, RS0090842, RS0132259 | `rahmen_grenzen`, `rahmen_verbrechen`, `beurteile106_ausgaenge`, `selbstmord_rahmen`, `ohne_abs1_kein_abs2`, `ohne_noetigung_kein_tatbestand106`

namespace AustrianLawLean.StGB.SchwereNoetigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung von § 106 oder § 106a. `strafbar` heißt nur: Tatbestand erfüllt, dieser Rahmen ist anzuwenden (Rechtswidrigkeit und Schuld sind nicht geprüft). -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). Das sagt nichts über andere Tatbestände (etwa § 105) und ist nie „straflos“. -/
  | keinTatbestand
  /-- Nicht entschieden: eine Wertung ist offen und keine ist `nein`. -/
  | offen
  /-- Tatbestand erfüllt, Freiheitsstrafe in diesem Rahmen. -/
  | strafbar (rahmen : Strafrahmen)
  /-- Tatbestand erfüllt, aber ob der höhere Rahmen gilt, ist offen. Nie wie „straflos“ zu lesen. -/
  | rahmenOffen
  deriving DecidableEq, Repr

/-- § 106 Abs 1 und § 106a Abs 1 und 2: sechs Monate bis fünf Jahre, keine Geldstrafe.
    @key p106/abs1/s1 @key p106a/abs1 @key p106a/abs2 -/
def rahmen106Abs1 : Strafrahmen := ⟨6, 60, none⟩

/-- § 106 Abs 2 und Abs 3 (Lesart: „ebenso“ wie Abs 2) und § 106a Abs 3: ein bis zehn Jahre.
    @key p106/abs2 @key p106/abs3 @key p106a/abs3 -/
def rahmen106Abs2 : Strafrahmen := ⟨12, 120, none⟩

/-- **Satz (Grenzen beidseitig):** Jeder Rahmen lässt seine Untergrenze und seine Obergrenze zu und weder einen Monat darunter noch einen darüber; Geldstrafe ist nicht vorgesehen. -/
theorem rahmen_grenzen :
    rahmen106Abs1.zulaessig 6 = true ∧ rahmen106Abs1.zulaessig 5 = false ∧ rahmen106Abs1.zulaessig 60 = true ∧ rahmen106Abs1.zulaessig 61 = false ∧
    rahmen106Abs2.zulaessig 12 = true ∧ rahmen106Abs2.zulaessig 11 = false ∧ rahmen106Abs2.zulaessig 120 = true ∧ rahmen106Abs2.zulaessig 121 = false ∧
    rahmen106Abs1.geldstrafeZulaessig 1 = false ∧ rahmen106Abs2.geldstrafeZulaessig 1 = false := by
  decide

/-- Der Rahmen als Strafdrohung im Sinn des § 17 StGB. -/
def alsDrohung (r : Strafrahmen) : AllgemeinerTeil.Strafdrohung :=
  .freiheitsstrafeMonate r.vonMonaten r.bisMonaten

/-- **Satz (§ 17 Abs 1):** Bei Vorsatz sind beide Rahmen Verbrechen (Höchststrafe über drei Jahre). -/
theorem rahmen_verbrechen :
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen106Abs1) = .verbrechen ∧
    AllgemeinerTeil.deliktsart true (alsDrohung rahmen106Abs2) = .verbrechen := by
  decide

/-! ## § 106: Schwere Nötigung -/

/-- Die Katalogübel des § 106 Abs 1 Z 1, mit denen gedroht wird (ohne die Generalklausel der Vernichtung der Existenz oder Stellung). -/
inductive Katalogueubel where
  /-- Der Tod. -/
  | tod
  /-- Eine erhebliche Verstümmelung. -/
  | erheblicheVerstuemmelung
  /-- Eine auffallende Verunstaltung. -/
  | auffallendeVerunstaltung
  /-- Eine Entführung. -/
  | entfuehrung
  /-- Eine Brandstiftung. -/
  | brandstiftung
  /-- Eine Gefährdung durch Kernenergie, ionisierende Strahlen oder Sprengmittel. -/
  | gefaehrdungKernenergieStrahlenSprengmittel
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 106. Wertungen haben die Voreinstellung `offen`, Tatsachen sind Pflichtfelder. -/
structure Sachverhalt106 where
  /-- Eine Nötigung (§ 105 Abs 1) liegt vor (Wertung). -/
  noetigung : Wertung := .offen
  /-- Z 1: Die Katalogübel, jedes mit der Wertung, ob damit gedroht wird (`ja`, `nein`, `offen`). Die leere Liste heißt: Der Aufrufer hat kein Katalogübel festgestellt. -/
  drohungKatalog : List (Katalogueubel × Wertung)
  /-- Z 1: Drohung mit der Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung (Wertung nach individueller Prüfung, RS0092959). -/
  vernichtungExistenzOderStellung : Wertung := .offen
  /-- Z 2: Die genötigte oder eine andere Person, gegen die sich die Gewalt oder gefährliche Drohung richtet, wird durch diese Mittel längere Zeit in einen qualvollen Zustand versetzt (Wertung). -/
  qualvollerZustand : Wertung := .offen
  /-- Z 3: Die genötigte Person wird zur Prostitution oder zur Mitwirkung an einer pornographischen Darbietung (§ 215a Abs 3) veranlasst (Wertung). -/
  prostitutionOderDarbietung : Wertung := .offen
  /-- Z 3: Die genötigte Person wird sonst zu einer Handlung, Duldung oder Unterlassung veranlasst, die besonders wichtige Interessen der genötigten oder einer dritten Person verletzt (Wertung; RS0093043, RS0134880). -/
  besondersWichtigeInteressen : Wertung := .offen
  /-- Vorsatz jeder Art (§ 7 Abs 1; RS0093747; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 2: Die Tat hat den Selbstmord oder einen Selbstmordversuch der genötigten oder einer anderen Person, gegen die sich die Gewalt oder gefährliche Drohung richtet, zur Folge (Wertung). -/
  selbstmordOderVersuch : Wertung := .offen
  /-- Abs 2: Die Folge ist dem Täter zuzurechnen (Wertung; ob dazu Fahrlässigkeit nötig ist, ist nicht abgefragt, § 7 Abs 2). -/
  folgeZuzurechnen : Wertung := .offen
  /-- Abs 3: Alter der genötigten Person in vollendeten Jahren (Tatsache); unmündig ist, wer unter 14 ist (§ 74 Abs 1 Z 1 StGB). -/
  alterOpfer : Nat
  /-- Abs 3: im Rahmen einer kriminellen Vereinigung (Tatsache). -/
  krimVereinigung : Bool
  /-- Abs 3: unter Anwendung schwerer Gewalt (Wertung). -/
  schwereGewalt : Wertung := .offen
  /-- Abs 3: so, dass das Leben der Person vorsätzlich oder grob fahrlässig (§ 6 Abs 3) gefährdet wird (Wertung). -/
  lebensgefaehrdung : Wertung := .offen
  /-- Abs 3: Die Tat hat einen besonders schweren Nachteil für die Person zur Folge (Wertung). -/
  besondersSchwererNachteil : Wertung := .offen
  deriving Repr

/-- Kleene-„oder“ über die Wertungen der Katalogeinträge: `ja`, wenn ein Eintrag `ja` ist, sonst `offen`, wenn einer `offen` ist, sonst `nein` (auch bei leerer Liste). -/
def irgendeins {α : Type} (l : List (α × Wertung)) : Wertung :=
  l.foldr (fun p acc => oder p.2 acc) .nein

/-- Die Person ist unmündig: Sie hat das vierzehnte Lebensjahr noch nicht vollendet (§ 74 Abs 1 Z 1 StGB). -/
def unmuendig (alter : Nat) : Bool := alter < 14

/-- Z 1: Ein Katalogübel (Wertung über die Einträge) oder die Vernichtung der Existenz oder Stellung (Kleene-„oder“).
    @key p106/abs1/z1 -/
def z1 (s : Sachverhalt106) : Wertung := oder (irgendeins s.drohungKatalog) s.vernichtungExistenzOderStellung

/-- Z 3: Prostitution oder Darbietung, oder besonders wichtige Interessen (Kleene-„oder“).
    @key p106/abs1/z3 -/
def z3 (s : Sachverhalt106) : Wertung := oder s.prostitutionOderDarbietung s.besondersWichtigeInteressen

/-- § 106 Abs 1: eine Nötigung, die Z 1, Z 2 oder Z 3 erfüllt, vorsätzlich (Kleene-„und“ der Nötigung und des Vorsatzes mit dem „oder“ der drei Ziffern).
    @key p106/abs1/satz1 @key p106/abs1/z2 -/
def tatbestandAbs1 (s : Sachverhalt106) : Wertung :=
  und (und s.noetigung (oder (oder (z1 s) s.qualvollerZustand) (z3 s))) s.vorsatz

/-- Abs 3: Nötigung zur Prostitution oder zur Mitwirkung an einer pornographischen Darbietung, gegen eine unmündige Person, im Rahmen einer kriminellen Vereinigung, unter Anwendung schwerer Gewalt,
    mit Lebensgefährdung oder mit besonders schwerem Nachteil.
    @key p106/abs3 -/
def tatbestandAbs3 (s : Sachverhalt106) : Wertung :=
  und (und (und s.noetigung s.prostitutionOderDarbietung) s.vorsatz)
    (oder (oder (ofBool (unmuendig s.alterOpfer)) (ofBool s.krimVereinigung))
      (oder s.schwereGewalt (oder s.lebensgefaehrdung s.besondersSchwererNachteil)))

/-- Abs 2: Folge des Selbstmords oder Selbstmordversuchs, die der Tat zuzurechnen ist (Kleene-„und“).
    @key p106/abs2 -/
def folgeAbs2 (s : Sachverhalt106) : Wertung := und s.selbstmordOderVersuch s.folgeZuzurechnen

/-- § 106: Der Tatbestand (Abs 1 oder Abs 3), dann der Rahmen: bei Folge nach Abs 2 oder bei erfülltem Abs 3 ein bis zehn Jahre, sonst sechs Monate bis fünf Jahre. Ist Abs 2 oder Abs 3 offen und keiner `ja`, ist der Rahmen offen.
    @key p106/abs1/s1 @key p106/abs2 @key p106/abs3 -/
def beurteile106 (s : Sachverhalt106) : Ergebnis :=
  match oder (tatbestandAbs1 s) (tatbestandAbs3 s) with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match oder (folgeAbs2 s) (tatbestandAbs3 s) with
    | .ja => .strafbar rahmen106Abs2
    | .nein => .strafbar rahmen106Abs1
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 106 Abs 1 Z 1 voll erfüllt ist: Nötigung mit Todesdrohung, vorsätzlich, ohne Folge und ohne Erschwerung (Beispiel). -/
def voll106 : Sachverhalt106 :=
  { noetigung := .ja, drohungKatalog := [(.tod, .ja)], vernichtungExistenzOderStellung := .nein, qualvollerZustand := .nein,
    prostitutionOderDarbietung := .nein, besondersWichtigeInteressen := .nein, vorsatz := .ja, selbstmordOderVersuch := .nein,
    folgeZuzurechnen := .nein, alterOpfer := 30, krimVereinigung := false, schwereGewalt := .nein, lebensgefaehrdung := .nein,
    besondersSchwererNachteil := .nein }

/-- Das Beispiel `voll106` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll106_entschieden :
    voll106.noetigung ≠ .offen ∧ voll106.vernichtungExistenzOderStellung ≠ .offen ∧ voll106.qualvollerZustand ≠ .offen ∧ voll106.prostitutionOderDarbietung ≠ .offen ∧ voll106.besondersWichtigeInteressen ≠ .offen ∧ voll106.vorsatz ≠ .offen ∧ voll106.selbstmordOderVersuch ≠ .offen ∧ voll106.folgeZuzurechnen ≠ .offen ∧ voll106.schwereGewalt ≠ .offen ∧ voll106.lebensgefaehrdung ≠ .offen ∧ voll106.besondersSchwererNachteil ≠ .offen := by
  decide

/-- Die Beispieldaten von `voll106` (Zahlen, Listen, Daten) sind festgelegt; die Sätze über das Beispiel stützen sich darauf. -/
theorem voll106_beispieldaten :
    voll106.drohungKatalog = [(.tod, .ja)] ∧ voll106.alterOpfer = 30 :=
  ⟨rfl, rfl⟩

/-- Befund (§ 106 Abs 1, alle Ausgänge): Jede der drei Ziffern genügt (Z 1 durch Katalog oder durch die Generalklausel); ohne Nötigung, ohne Merkmal oder ohne Vorsatz kein Tatbestand; offene Wertung: `offen`. -/
theorem beurteile106_ausgaenge :
    beurteile106 voll106 = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [], vernichtungExistenzOderStellung := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [], qualvollerZustand := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [], besondersWichtigeInteressen := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [] } = .keinTatbestand ∧
    beurteile106 { voll106 with noetigung := .nein } = .keinTatbestand ∧
    beurteile106 { voll106 with vorsatz := .nein } = .keinTatbestand ∧
    beurteile106 { voll106 with noetigung := .offen } = .offen ∧
    beurteile106 { voll106 with vorsatz := .offen } = .offen ∧
    beurteile106 { voll106 with drohungKatalog := [], vernichtungExistenzOderStellung := .offen } = .offen ∧
    beurteile106 { voll106 with noetigung := .offen, vorsatz := .nein } = .keinTatbestand ∧
    beurteile106 { voll106 with drohungKatalog := [(.tod, .offen)] } = .offen ∧
    beurteile106 { voll106 with drohungKatalog := [(.tod, .nein), (.brandstiftung, .offen)] } = .offen ∧
    beurteile106 { voll106 with drohungKatalog := [(.tod, .offen), (.entfuehrung, .ja)] } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [(.tod, .nein)] } = .keinTatbestand := by
  decide

/-- **Satz (RS0092957):** Die Katalogeinträge der Z 1 sind gleichwertig: Ein Eintrag mit `ja` genügt für Z 1, gleich welcher es ist und was die anderen sind. -/
theorem katalog_eintrag_genuegt (a b : Katalogueubel) (w : Wertung) (s : Sachverhalt106) :
    z1 { s with drohungKatalog := [(a, .ja), (b, w)] } = .ja ∧ z1 { s with drohungKatalog := [(a, w), (b, .ja)] } = .ja := by
  cases w <;> simp [z1, irgendeins, oder]

/-- **Satz (Katalogeintrag offen):** Ein offener Eintrag ohne `ja` macht Z 1 offen, wenn die Generalklausel `nein` ist, nicht `nein`. -/
theorem katalog_offen_z1 (s : Sachverhalt106) (h : s.vernichtungExistenzOderStellung = .nein) :
    z1 { s with drohungKatalog := [(.tod, .offen)] } = .offen := by
  simp [z1, irgendeins, oder, h]

/-- Befund (§ 106 Abs 2): Folge des Selbstmords oder Versuchs (zugerechnet) ergibt ein bis zehn Jahre; eine nicht zugerechnete Folge bleibt beim Rahmen des Abs 1; eine offene Folge ergibt `rahmenOffen`. -/
theorem selbstmord_rahmen :
    beurteile106 { voll106 with selbstmordOderVersuch := .ja, folgeZuzurechnen := .ja } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with selbstmordOderVersuch := .ja, folgeZuzurechnen := .nein } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with selbstmordOderVersuch := .nein, folgeZuzurechnen := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with selbstmordOderVersuch := .ja, folgeZuzurechnen := .offen } = .rahmenOffen ∧
    beurteile106 { voll106 with selbstmordOderVersuch := .offen, folgeZuzurechnen := .ja } = .rahmenOffen := by
  decide

/-- **Satz (Abs 2 setzt den Tatbestand voraus):** Ohne Tatbestand des Abs 1 oder 3 ergibt auch ein Selbstmord keinen Rahmen: `keinTatbestand`, wenn der Tatbestand feststeht fehlt. -/
theorem ohne_abs1_kein_abs2 :
    beurteile106 { voll106 with drohungKatalog := [], selbstmordOderVersuch := .ja, folgeZuzurechnen := .ja } = .keinTatbestand := by
  decide

/-- **Satz (ohne Nötigung kein Tatbestand):** Fehlt die Nötigung, ist § 106 nicht erfüllt, was Katalog, Folge und Erschwerung auch sind. -/
theorem ohne_noetigung_kein_tatbestand106 (s : Sachverhalt106) (h : s.noetigung = .nein) : beurteile106 s = .keinTatbestand := by
  unfold beurteile106 tatbestandAbs1 tatbestandAbs3
  simp [h, und, oder]

/-- Befund (Abs 3): Nötigung zur Prostitution, begangen gegen eine 13-Jährige, ergibt ein bis zehn Jahre; gegen eine 14-Jährige ohne andere Erschwerung gilt Abs 1 Z 3. Jede der übrigen Erschwerungen genügt. -/
theorem abs3_ausgaenge :
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, alterOpfer := 13 } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, alterOpfer := 14 } = .strafbar rahmen106Abs1 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, krimVereinigung := true } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, schwereGewalt := .ja } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, lebensgefaehrdung := .ja } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, besondersSchwererNachteil := .ja } = .strafbar rahmen106Abs2 ∧
    beurteile106 { voll106 with drohungKatalog := [], prostitutionOderDarbietung := .ja, schwereGewalt := .offen } = .rahmenOffen ∧
    beurteile106 { voll106 with prostitutionOderDarbietung := .ja, schwereGewalt := .ja } = .strafbar rahmen106Abs2 := by
  decide

/-- **Satz (offen bleibt offen):** Ist der Tatbestand offen, ist das Ergebnis `offen`, nie ein Rahmen und nie `keinTatbestand`. -/
theorem offen_bleibt_offen106 (s : Sachverhalt106) (h : oder (tatbestandAbs1 s) (tatbestandAbs3 s) = .offen) : beurteile106 s = .offen := by
  unfold beurteile106
  rw [h]

/-! ## § 106a: Zwangsheirat -/

/-- Der Sachverhalt für § 106a. -/
structure Sachverhalt106a where
  /-- Abs 1: mit Gewalt oder durch gefährliche Drohung (Wertung). -/
  gewaltOderGefaehrlicheDrohung : Wertung := .offen
  /-- Abs 1: durch Drohung mit dem Abbruch oder Entzug der familiären Kontakte (Wertung). -/
  drohungKontaktabbruch : Wertung := .offen
  /-- Abs 1: Die Person wird zur Eheschließung oder zur Begründung einer eingetragenen Partnerschaft genötigt (Wertung). -/
  noetigtZurEheOderPartnerschaft : Wertung := .offen
  /-- Abs 2: in der Absicht, dass die Person in einem anderen Staat als dem ihrer Staatsangehörigkeit oder ihres gewöhnlichen Aufenthalts zur Ehe oder Partnerschaft gezwungen werde (Wertung). -/
  absichtZwangImAusland : Wertung := .offen
  /-- Abs 2: Die Person wird durch Täuschung über dieses Vorhaben verleitet, sich in einen anderen Staat zu begeben (Wertung). -/
  taeuschungUeberVorhaben : Wertung := .offen
  /-- Abs 2: Die Person wird mit Gewalt, durch gefährliche Drohung oder Drohung mit dem Abbruch oder Entzug der Kontakte genötigt, sich in einen anderen Staat zu begeben (Wertung). -/
  noetigtSichInAnderenStaatZuBegeben : Wertung := .offen
  /-- Abs 2: Die Person wird mit Gewalt oder unter Ausnützung ihres Irrtums in einen anderen Staat befördert (Wertung). -/
  befoerdertGewaltOderIrrtum : Wertung := .offen
  /-- Vorsatz (§ 7 Abs 1; Wertung). -/
  vorsatz : Wertung := .offen
  /-- Abs 3 mit § 106 Abs 2: Die Tat hat den Selbstmord oder einen Selbstmordversuch der genötigten oder einer anderen Person, gegen die sich die Gewalt oder gefährliche Drohung richtet, zur Folge (Wertung). -/
  selbstmordFolge : Wertung := .offen
  /-- Abs 3 mit § 106 Abs 2: Die Folge ist dem Täter zuzurechnen (Wertung; wie `Sachverhalt106.folgeZuzurechnen`, ob dazu Fahrlässigkeit nötig ist, ist nicht abgefragt). -/
  folgeZuzurechnen : Wertung := .offen
  deriving Repr

/-- Abs 1: Nötigung zur Eheschließung oder Partnerschaft mit Gewalt, gefährlicher Drohung oder der Drohung mit dem Abbruch der Kontakte (Kleene-„und“ mit „oder“ der Mittel).
    @key p106a/abs1 -/
def abs1_106a (s : Sachverhalt106a) : Wertung :=
  und (oder s.gewaltOderGefaehrlicheDrohung s.drohungKontaktabbruch) s.noetigtZurEheOderPartnerschaft

/-- Abs 2: in der Absicht der Zwangsheirat im Ausland durch Täuschung, Nötigung zur Reise oder Beförderung (Kleene-„und“ mit „oder“ der drei Handlungen).
    @key p106a/abs2 -/
def abs2_106a (s : Sachverhalt106a) : Wertung :=
  und s.absichtZwangImAusland (oder (oder s.taeuschungUeberVorhaben s.noetigtSichInAnderenStaatZuBegeben) s.befoerdertGewaltOderIrrtum)

/-- § 106a: Abs 1 oder Abs 2, vorsätzlich; bei Folge nach Abs 3 (§ 106 Abs 2 sinngemäß) ein bis zehn Jahre, sonst sechs Monate bis fünf Jahre; eine offene Folge ergibt `rahmenOffen`.
    @key p106a/abs1 @key p106a/abs2 @key p106a/abs3 -/
def beurteile106a (s : Sachverhalt106a) : Ergebnis :=
  match und (oder (abs1_106a s) (abs2_106a s)) s.vorsatz with
  | .nein => .keinTatbestand
  | .offen => .offen
  | .ja =>
    match und s.selbstmordFolge s.folgeZuzurechnen with
    | .ja => .strafbar rahmen106Abs2
    | .nein => .strafbar rahmen106Abs1
    | .offen => .rahmenOffen

/-- Ein Sachverhalt, in dem § 106a Abs 1 voll erfüllt ist: Nötigung zur Ehe durch gefährliche Drohung, ohne Folge (Beispiel). -/
def voll106a : Sachverhalt106a :=
  { gewaltOderGefaehrlicheDrohung := .ja, drohungKontaktabbruch := .nein, noetigtZurEheOderPartnerschaft := .ja,
    absichtZwangImAusland := .nein, taeuschungUeberVorhaben := .nein, noetigtSichInAnderenStaatZuBegeben := .nein,
    befoerdertGewaltOderIrrtum := .nein, vorsatz := .ja, selbstmordFolge := .nein, folgeZuzurechnen := .nein }

/-- Das Beispiel `voll106a` ist vollständig entschieden: Keine Wertung ist `offen`. -/
theorem voll106a_entschieden :
    voll106a.gewaltOderGefaehrlicheDrohung ≠ .offen ∧ voll106a.drohungKontaktabbruch ≠ .offen ∧ voll106a.noetigtZurEheOderPartnerschaft ≠ .offen ∧ voll106a.absichtZwangImAusland ≠ .offen ∧ voll106a.taeuschungUeberVorhaben ≠ .offen ∧ voll106a.noetigtSichInAnderenStaatZuBegeben ≠ .offen ∧ voll106a.befoerdertGewaltOderIrrtum ≠ .offen ∧ voll106a.vorsatz ≠ .offen ∧ voll106a.selbstmordFolge ≠ .offen ∧ voll106a.folgeZuzurechnen ≠ .offen := by
  decide

/-- Befund (§ 106a, alle Ausgänge): Abs 1 mit Gewalt oder mit Drohung des Kontaktabbruchs; Abs 2 in jeder der drei Handlungsformen; Folge des Selbstmords: ein bis zehn Jahre; offene Folge: `rahmenOffen`;
    ohne Nötigung zur Ehe, ohne Absicht im Fall des Abs 2 oder ohne Vorsatz: kein Tatbestand; offene Wertung: `offen`. -/
theorem beurteile106a_ausgaenge :
    beurteile106a voll106a = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with gewaltOderGefaehrlicheDrohung := .nein, drohungKontaktabbruch := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with gewaltOderGefaehrlicheDrohung := .nein } = .keinTatbestand ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .nein } = .keinTatbestand ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .nein, absichtZwangImAusland := .ja, taeuschungUeberVorhaben := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .nein, absichtZwangImAusland := .ja, noetigtSichInAnderenStaatZuBegeben := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .nein, absichtZwangImAusland := .ja, befoerdertGewaltOderIrrtum := .ja } = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .nein, absichtZwangImAusland := .nein, taeuschungUeberVorhaben := .ja } = .keinTatbestand ∧
    beurteile106a { voll106a with selbstmordFolge := .ja, folgeZuzurechnen := .ja } = .strafbar rahmen106Abs2 ∧
    beurteile106a { voll106a with selbstmordFolge := .ja, folgeZuzurechnen := .nein } = .strafbar rahmen106Abs1 ∧
    beurteile106a { voll106a with selbstmordFolge := .ja, folgeZuzurechnen := .offen } = .rahmenOffen ∧
    beurteile106a { voll106a with selbstmordFolge := .offen, folgeZuzurechnen := .ja } = .rahmenOffen ∧
    beurteile106a { voll106a with vorsatz := .nein } = .keinTatbestand ∧
    beurteile106a { voll106a with vorsatz := .offen } = .offen ∧
    beurteile106a { voll106a with noetigtZurEheOderPartnerschaft := .offen } = .offen := by
  decide

/-- **Satz (RS0132259):** Bei einer Zwangsheirat allein durch Drohung mit dem Abbruch der familiären Kontakte gilt bei Selbstmord als Folge der Rahmen des § 106 Abs 2. -/
theorem zwangsheirat_kontaktdrohung_selbstmord :
    beurteile106a { voll106a with gewaltOderGefaehrlicheDrohung := .nein, drohungKontaktabbruch := .ja, selbstmordFolge := .ja, folgeZuzurechnen := .ja } = .strafbar rahmen106Abs2 := by
  decide

/-- **Satz (nie ohne Vorsatz):** Ohne Vorsatz ist § 106a nicht erfüllt, gleich wie die übrigen Wertungen ausfallen. -/
theorem ohne_vorsatz_kein_tatbestand106a (s : Sachverhalt106a) (h : s.vorsatz = .nein) : beurteile106a s = .keinTatbestand := by
  unfold beurteile106a
  cases abs1_106a s <;> cases abs2_106a s <;> simp [h, und, oder]

end AustrianLawLean.StGB.SchwereNoetigung
