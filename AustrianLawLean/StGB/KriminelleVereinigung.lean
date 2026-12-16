import AustrianLawLean.StGB.Ehre

/-!
# Verbrecherisches Komplott, kriminelle Vereinigung und kriminelle Organisation (§§ 277, 278, 278a StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 277 (`NOR40093659`), § 278 (`NOR40281266`), § 278a (`NOR40153563`).
Die terroristische Vereinigung (§ 278b) steht in `StGB.Terrorismus`. Strafrahmen und Ergebnistyp sind bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die allgemeinen Bausteine anderer Pakete werden nur im Text genannt.

Zitate:
* **§ 277 StGB:** „Wer mit einem anderen die gemeinsame Ausführung eines Mordes (§ 75), einer erpresserischen Entführung (§ 102), einer Überlieferung an eine ausländische Macht (§ 103), eines Sklavenhandels (§ 104), eines Raubes (§ 142), einer gemeingefährlichen strafbaren Handlung nach den §§ 169, 171, 173, 176, 185 oder 186, eines grenzüberschreitenden Prostitutionshandels (§ 217) oder einer nach den §§ 28a oder 31a des Suchtmittelgesetzes strafbaren Handlung verabredet, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ […] „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig durch eine Mitteilung an die Behörde (§ 151 Abs. 3) oder an den Bedrohten oder auf andere Art die beabsichtigte strafbare Handlung verhindert. Unterbleibt die strafbare Handlung ohne Zutun des Täters, so ist er nicht zu bestrafen, wenn er sich in Unkenntnis dessen freiwillig und ernstlich bemüht, die strafbare Handlung zu verhindern.“
* **§ 278 StGB:** „Wer eine kriminelle Vereinigung gründet oder sich an einer solchen als Mitglied beteiligt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“ […] „Eine kriminelle Vereinigung ist ein auf längere Zeit angelegter Zusammenschluss von mehr als zwei Personen, der darauf ausgerichtet ist, dass von einem oder mehreren Mitgliedern der Vereinigung ein oder mehrere Verbrechen, andere erhebliche Gewalttaten gegen Leib und Leben, nicht nur geringfügige Sachbeschädigungen, Diebstähle oder Betrügereien, Vergehen nach den §§ 110b, 110c, 177b, 190 Abs. 1a, 233 bis 239, 241a bis 241c, 241e, 241f, 283, 304 oder 307, in § 278d Abs. 1 genannte andere Vergehen oder Vergehen nach den §§ 114 Abs. 1 oder 116 des Fremdenpolizeigesetzes ausgeführt werden.“ […] „Als Mitglied beteiligt sich an einer kriminellen Vereinigung, wer im Rahmen ihrer kriminellen Ausrichtung eine strafbare Handlung begeht oder sich an ihren Aktivitäten durch die Bereitstellung von Informationen oder Vermögenswerten oder auf andere Weise in dem Wissen beteiligt, dass er dadurch die Vereinigung oder deren strafbare Handlungen fördert.“ […] „Hat die Vereinigung zu keiner strafbaren Handlung der geplanten Art geführt, so ist kein Mitglied zu bestrafen, wenn sich die Vereinigung freiwillig auflöst oder sich sonst aus ihrem Verhalten ergibt, dass sie ihr Vorhaben freiwillig aufgegeben hat. Ferner ist wegen krimineller Vereinigung nicht zu bestrafen, wer freiwillig von der Vereinigung zurücktritt, bevor eine Tat der geplanten Art ausgeführt oder versucht worden ist; wer an der Vereinigung führend teilgenommen hat, jedoch nur dann, wenn er freiwillig durch Mitteilung an die Behörde (§ 151 Abs. 3) oder auf andere Art bewirkt, dass die aus der Vereinigung entstandene Gefahr beseitigt wird.“
* **§ 278a StGB:** „Wer eine auf längere Zeit angelegte unternehmensähnliche Verbindung einer größeren Zahl von Personen gründet oder sich an einer solchen Verbindung als Mitglied beteiligt (§ 278 Abs. 3),“ […] „die, wenn auch nicht ausschließlich, auf die wiederkehrende und geplante Begehung schwerwiegender strafbarer Handlungen, die das Leben, die körperliche Unversehrtheit, die Freiheit oder das Vermögen bedrohen, oder schwerwiegender strafbarer Handlungen im Bereich der sexuellen Ausbeutung von Menschen, der Schlepperei oder des unerlaubten Verkehrs mit Kampfmitteln, Kernmaterial und radioaktiven Stoffen, gefährlichen Abfällen, Falschgeld oder Suchtmitteln ausgerichtet ist,“ […] „die dadurch eine Bereicherung in großem Umfang anstrebt und“ […] „die andere zu korrumpieren oder einzuschüchtern oder sich auf besondere Weise gegen Strafverfolgungsmaßnahmen abzuschirmen sucht, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. § 278 Abs. 4 gilt entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 277 (40 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 278 (43, nur zehn), § 278a (23, nur zehn). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0089673 und RS0089802 zum Verhältnis zur Bestimmungstäterschaft (RS0089802 nur zur Mittäterschaft übernommen), RS0112522 (Verfahrensrüge nach der StPO, betrifft § 277 Abs 2 nur beiläufig), RS0087910 und RS0088067 und RS0086779 (Bandenbegriff, nicht § 278), RS0125249 (Qualifikation des FPG), RS0114841 (Großbande nach dem SMG), RS0124166 (tatbestandliche Handlungseinheit, Konkurrenzfrage), RS0119763 (Idealkonkurrenz, Konkurrenzfrage), RS0130391, RS0129800 und RS0132439 nur in Auswahl.
* **§ 277, OGH RS0092818** (`ECLI:AT:OGH0002:1979:RS0092818`, 2026-04-28): »"Verabredung" (§ 84 Abs 2 Z 2, § 277 StGB) bedeutet gemeinsamer Tatentschluß; somit wie bei einer "Vereinbarung" Willenseinigung über die Tatausführung.« Im Modell die Wertung `verabredung`.
* **§ 277, OGH RS0092795** (`ECLI:AT:OGH0002:1979:RS0092795`, 2020-06-26): »Die Verabredung kann auch durch Zeichen oder durch schlüssiges Verhalten erfolgen.«
* **§ 277, OGH RS0095730** (`ECLI:AT:OGH0002:1983:RS0095730`, 2015-11-20): »Zum Komplott genügt es, daß die Komplottanten in voller Tatbereitschaft entschlossen zusammentreten, um die Einzelheiten ihres verbrecherischen Beginnens fördernd zu erörtern (so schon EvBl 1951/302 ua).«
* **§ 277, OGH RS0095707** (`ECLI:AT:OGH0002:1976:RS0095707`, 2003-09-09): »Für § 277 Abs 1 StGB reicht die Konkretisierung der wesentlichen Momente und die Einigkeit über die geplante Tatausführung in ihren wesentlichen Umrissen zwischen den zur Tatverübung ernstlich entschlossenen Komplottanten aus.«
* **§ 277, OGH RS0089802** (`ECLI:AT:OGH0002:1976:RS0089802`, 2012-01-19): »Täter des Komplotts ist nur, wer an der Ausführung einer im § 277 StGB aufgezählten Tat selbst mitwirken soll.« Im Modell die Wertung `selbstMitwirken`.
* **§ 277, OGH RS0090100** (`ECLI:AT:OGH0002:1978:RS0090100`, 2010-09-28): »Wird eine schon als Vorbereitungshandlung pönalisierte Tat (hier: Komplott) in der Folge bis zum Versuch oder gar bis zur Vollendung des vereinbarten Delikts realisiert, dann geht die Strafbarkeit der Verabredung in jener des versuchten oder vollendeten verabredeten Verbrechens auf (13 Os 17/74).« Im Modell als Ausgang `verdraengt`.
* **§ 277, OGH RS0090116** (`ECLI:AT:OGH0002:1977:RS0090116`, 2003-10-21): »In der bloßen Verschiebung eines vorgesehenen Ausführungstermins liegt keine strafaufhebende endgültige Verhinderung nach § 277 Abs 2 StGB.« Im Modell die Wertung `verhindert` (endgültige Verhinderung).
* **§ 278, OGH RS0125232** (`ECLI:AT:OGH0002:2009:RS0125232`, 2026-01-20): »Gemäß § 278 Abs 2 StGB setzt eine kriminelle Vereinigung voraus, dass der Zusammenschluss von mehr als zwei Personen (mit der in jener Bestimmung bezeichneten Ausrichtung) auf längere Zeit angelegt ist, demnach nicht bloß auf einige Stunden oder Tage (WK-StGB - 2 § 278 Rz 8).« Im Modell die Wertung `laengereZeit`; eine feste Dauer nennt der Rechtssatz nicht.
* **§ 278, OGH RS0130776** (`ECLI:AT:OGH0002:2016:RS0130776`, 2025-12-09): »Für das Vorliegen einer kriminellen Vereinigung kommt es nicht darauf an, ob von ihren Mitgliedern bereits Straftaten iSd § 278 Abs 2 StGB begangen wurden, sondern nur auf die Ausrichtung der Vereinigung, solche durchzuführen.« Im Modell ist die Ausrichtung ein Merkmal, begangene Taten sind es nicht.
* **§ 278, OGH RS0124903** (`ECLI:AT:OGH0002:2009:RS0124903`, 2026-07-28): »Für die Strafbarkeit des zweiten und dritten Falls des § 278 Abs 3 StGB fordert das Gesetz in subjektiver Hinsicht Wissentlichkeit hinsichtlich der organisationsbezogenen oder deliktsbezogenen Förderung (§ 278 Abs 3 zweiter und dritter Fall StGB).« Im Modell die Wertung `wissen`.
* **§ 278, OGH RS0153184** (`ECLI:AT:OGH0002:2026:RS0153184`, 2026-07-02): »Beteiligung an einer kriminellen Vereinigung durch Begehung einer strafbaren Handlung im Rahmen ihrer kriminellen Ausrichtung setzt voraus, dass die kriminelle Vereinigung (auch) auf Ausführung einer derartigen strafbaren Handlung ausgerichtet war.« Im Modell die Wertung `handlungImRahmenDerAusrichtung`.
* **§ 278, OGH RS0119848** (`ECLI:AT:OGH0002:2005:RS0119848`, 2024-10-22): »Der Zusammenschluss muss jedenfalls auf mehrere Wochen ausgerichtet sein.« Eine genaue Zahl nennt der Rechtssatz nicht; das Modell setzt keine.
* **§ 278a, OGH RS0122049** (`ECLI:AT:OGH0002:2007:RS0122049`, 2025-08-05): »Eine auf längere Zeit angelegte unternehmensähnliche Verbindung einer größeren Zahl von Personen wird erst dann zu einer kriminellen Organisation im Sinn des § 278a StGB, wenn sie auf Verwirklichung der in den Z 1 bis 3 angeführten Ziele ausgerichtet ist, die kumulativ zumindest in einer der in diesen Ziffern jeweils alternativ geforderten Varianten gegeben sein müssen.« Im Modell sind Z 1 bis Z 3 kumulativ.
* **§ 278a, OGH RS0095824** (`ECLI:AT:OGH0002:1994:RS0095824`, 2025-04-02): »Damit stellt das Gesetz auf tatsächliche Merkmale ab, während der Umstand, ob der Organisation eine rechtliche Struktur zugrunde liegt oder sie sich inländischer oder ausländischer juristischer Gestaltungsmöglichkeiten für ihre Verbindung bedient, keine Bedeutung zukommt.«
* **§ 278a, OGH RS0116479** (`ECLI:AT:OGH0002:2002:RS0116479`, 2025-06-12): »An einer kriminellen Organisation beteiligt sich als Mitglied, wer entsprechend seinem ausdrücklich erklärten oder konkludent zum Ausdruck gebrachten Willen sich in eine bestehende Organisation (gekennzeichnet durch unternehmensähnlichen, arbeitsteilig strukturierten Zusammenschluss einer größeren Zahl von Personen für längere Zeit) mit kriminellen Zielsetzungen auf längere Zeit oder überhaupt auf Dauer eingliedert und in dieser organisations- oder deliktsbezogen tätig wird, wobei eine bloß fallweise Beteiligung an einzelnen Straftaten oder Handlungsweisen, denen das mit dem Begriff der "Mitgliedschaft" verbundene Moment einer gewissen Dauer fehlt, nicht ausreicht.« Im Modell die Wertung `mitgliedschaft`.
* **§ 278a, OGH RS0132439** (`ECLI:AT:OGH0002:2019:RS0132439`, 2026-07-02): »Ob die Vereinigung die sonstige Förderungsaktivität erfolgreich nutzt, ist für die Subsumtion ohne Bedeutung (schlichtes Tätigkeitsdelikt; vgl 14 Os 160/09z).« Das Modell verlangt keinen Erfolg der Förderung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 278a Satz 2 sagt „§ 278 Abs. 4 gilt entsprechend“; das Modell nimmt dieselbe Rücktrittsregel (`Ruecktritt`) und wendet sie auf die Organisation an. Dass Abs 4 Satz 1 von „Vereinigung“ spricht, bei der Organisation also von der „Verbindung“, lässt der Text offen.
* § 278 Abs 3 „oder auf andere Weise“: Eine abschließende Aufzählung der Förderungsweisen gibt der Text nicht; das Modell führt sie in einer Wertung.
* § 277 Abs 1 nennt für die Katalogtat „gemeingefährlichen strafbaren Handlung nach den §§ 169, 171, 173, 176, 185 oder 186“; das Modell prüft die Paragraphennummer gegen diese Liste.
* § 277 Abs 2: Dass die Verhinderung „freiwillig“ sein muss, bezieht sich nach dem Wortlaut auf alle drei Arten (Mitteilung an die Behörde, an den Bedrohten, auf andere Art); RS0112522 ist dazu nur als Verfahrensrüge ergangen und wird nicht als Rechtssatz zur Auslegung übernommen.

## Befunde

* **Komplott (`komplott_rahmen_grenzen`, `komplott_katalog_beidseitig`, `komplott_aufhebung`):** Rahmen sechs Monate bis fünf Jahre; der Katalog der gemeingefährlichen Taten ist geschlossen (169, 171, 173, 176, 185, 186; Nachbarn wie 170 oder 172 nicht). Satz 1 und Satz 2 des Abs 2 heben die Strafbarkeit auf, aber nur mit allen ihren Voraussetzungen; die bloße Verschiebung des Termins genügt nicht (RS0090116).
* **Verdrängung (`komplott_verdraengt_durch_versuch`):** Wird die verabredete Tat bis zum Versuch oder zur Vollendung verwirklicht, geht das Komplott darin auf (RS0090100).
* **Kriminelle Vereinigung (`vereinigung_mehr_als_zwei`, `vereinigung_rahmen_grenzen`):** „Mehr als zwei Personen“: drei genügen, zwei nicht. Die Dauer ist eine Wertung.
* **Rücktritt (`ruecktritt_fuehrend_strenger`, `vereinigung_ruecktritt`):** Der Rücktritt nach Abs 4 Satz 2 genügt für ein einfaches Mitglied; wer führend teilgenommen hat, muss zusätzlich die Gefahr beseitigen.
* **Kriminelle Organisation (`organisation_kumulativ`, `organisation_rahmen_grenzen`):** Z 1 bis Z 3 müssen kumulativ vorliegen (RS0122049); fehlt eine (Nein), ist der Tatbestand nicht erfüllt.
* **Offen ist nie straflos (`vereinigung_offen_nie_straflos`):** Ohne Angaben bleibt das Ergebnis offen.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* Die Zahl der Personen ist eine Tatsache; die Dauer („längere Zeit“, „mehrere Wochen“) und die „größere Zahl“ der Organisation sind Wertungen ohne Schwelle.
* Ein feststehender Grund, nicht zu bestrafen, schlägt einen offenen Tatbestand.

## Nicht modelliert

* Die Tatbestände der in § 277 Abs 1 und § 278 Abs 2 genannten Straftaten sowie die Begriffe „Verbrechen“, „erhebliche Gewalttaten“ und „schwerwiegender strafbarer Handlungen“ im Einzelnen (Wertungen).
* Konkurrenzen (RS0119763, RS0124166), Beteiligung (§ 12), Versuch, Strafzumessung und Tagessatzhöhe.
* Die Qualifikationen anderer Gesetze, die an die Mitgliedschaft in einer kriminellen Vereinigung anknüpfen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 277, 278, 278a StGB (kriminelle Vereinigung und Organisation, Komplott); Katalog beidseitig, Vereinigung ab drei Personen, kumulative Merkmale der Organisation | `komplott_katalog_beidseitig`, `vereinigung_mehr_als_zwei`, `ruecktritt_fuehrend_strenger`, `organisation_kumulativ`

namespace AustrianLawLean.StGB.KriminelleVereinigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Täter ist nach dem Gesetz nicht zu bestrafen (Strafaufhebung durch Rücktritt oder Verhinderung). -/
  | nichtZuBestrafen
  /-- Die Strafbarkeit geht in einer anderen auf (RS0090100). -/
  | verdraengt
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Auswertung: Tatbestand `tb`, Rahmen und ein Grund, nicht zu bestrafen (`aufhebung`).
    Kein Tatbestand ist feststehend; eine feststehende Aufhebung schlägt einen offenen Tatbestand. -/
def auswerten (tb : Wertung) (r : Strafrahmen) (aufhebung : Wertung) : Ergebnis :=
  match tb, aufhebung with
  | .nein, _ => .keinTatbestand
  | _, .ja => .nichtZuBestrafen
  | .ja, .nein => .tatbestandErfuellt r
  | _, _ => .offen

/-! ### § 277: Verbrecherisches Komplott -/

/-- § 277 Abs 1: sechs Monate bis zu fünf Jahren. -/
def rahmen277 : Strafrahmen := ⟨6, 60, none⟩

/-- Die Katalogtaten des Abs 1. Die gemeingefährlichen Taten sind durch ihre Paragraphennummer bestimmt. -/
inductive Katalogtat where
  /-- Mord (§ 75). -/
  | mord
  /-- Erpresserische Entführung (§ 102). -/
  | erpresserischeEntfuehrung
  /-- Überlieferung an eine ausländische Macht (§ 103). -/
  | ueberlieferung
  /-- Sklavenhandel (§ 104). -/
  | sklavenhandel
  /-- Raub (§ 142). -/
  | raub
  /-- Gemeingefährliche strafbare Handlung mit dieser Paragraphennummer. -/
  | gemeingefaehrlich (paragraph : Nat)
  /-- Grenzüberschreitender Prostitutionshandel (§ 217). -/
  | prostitutionshandel
  /-- Strafbare Handlung nach §§ 28a oder 31a des Suchtmittelgesetzes. -/
  | suchtmittel
  /-- Jede andere Tat: im Katalog nicht genannt. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Tat im geschlossenen Katalog des Abs 1 genannt?
    @key p277/abs1 -/
def Katalogtat.imKatalog : Katalogtat → Bool
  | .andere => false
  | .gemeingefaehrlich p => decide (p = 169 ∨ p = 171 ∨ p = 173 ∨ p = 176 ∨ p = 185 ∨ p = 186)
  | _ => true

/-- Das Komplott.
    @key p277/abs1, p277/abs2 -/
structure Komplott where
  /-- Die verabredete Tat (Tatsache). -/
  tat : Katalogtat
  /-- Verabredung gemeinsamer Ausführung: Willenseinigung, auch durch schlüssiges Verhalten, in voller Tatbereitschaft (RS0092818, RS0092795, RS0095707)? -/
  verabredung : Wertung := .offen
  /-- Soll der Täter an der Ausführung selbst mitwirken (RS0089802)? -/
  selbstMitwirken : Wertung := .offen
  /-- Satz 1: Verhindert der Täter freiwillig die beabsichtigte Tat (Mitteilung an die Behörde oder den Bedrohten oder auf andere Art), und zwar endgültig (nicht bloß durch Verschiebung, RS0090116)? -/
  verhindert : Wertung := .offen
  /-- Satz 2: Unterbleibt die Tat ohne Zutun des Täters? -/
  unterbleibtOhneZutun : Wertung := .offen
  /-- Satz 2: Wusste er das nicht (in Unkenntnis)? -/
  inUnkenntnis : Wertung := .offen
  /-- Satz 2: Bemüht er sich freiwillig und ernstlich, die Tat zu verhindern? -/
  bemuehtErnstlich : Wertung := .offen
  /-- RS0090100: Ist die verabredete Tat bis zum Versuch oder zur Vollendung verwirklicht worden? -/
  verabredeteTatVersuchtOderVollendet : Wertung := .offen

/-- Der Tatbestand des Abs 1.
    @key p277/abs1 -/
def Komplott.tatbestand (k : Komplott) : Wertung :=
  und (ofBool k.tat.imKatalog) (und k.verabredung k.selbstMitwirken)

/-- Die Strafaufhebung des Abs 2: Satz 1 oder Satz 2.
    @key p277/abs2 -/
def Komplott.aufhebung (k : Komplott) : Wertung :=
  oder k.verhindert (und k.unterbleibtOhneZutun (und k.inUnkenntnis k.bemuehtErnstlich))

/-- Prüfung des § 277: Wird die verabredete Tat versucht oder vollendet, geht das Komplott darin auf.
    @key p277/abs1, p277/abs2 -/
def Komplott.beurteile (k : Komplott) : Ergebnis :=
  match auswerten k.tatbestand rahmen277 k.aufhebung, k.verabredeteTatVersuchtOderVollendet with
  | .keinTatbestand, _ => .keinTatbestand
  | .nichtZuBestrafen, _ => .nichtZuBestrafen
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-- Beispiel: Raub verabredet, selbst mitwirkend, ohne Verhinderung, Tat nicht versucht. -/
def musterKomplott : Komplott :=
  { tat := .raub, verabredung := .ja, selbstMitwirken := .ja, verhindert := .nein, unterbleibtOhneZutun := .nein,
    verabredeteTatVersuchtOderVollendet := .nein }

/-- **Satz (Rahmen beidseitig):** Mindeststrafe sechs Monate (fünf liegen darunter), Höchststrafe fünf Jahre (61 Monate darüber); keine Geldstrafe. -/
theorem komplott_rahmen_grenzen :
    rahmen277.zulaessig 6 = true ∧ rahmen277.zulaessig 5 = false ∧
    rahmen277.zulaessig 60 = true ∧ rahmen277.zulaessig 61 = false ∧ rahmen277.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Katalog, beidseitig):** Genannte Taten sind erfasst, die Nachbarn der gemeingefährlichen Paragraphen und jede andere Tat nicht. -/
theorem komplott_katalog_beidseitig :
    Katalogtat.mord.imKatalog = true ∧ Katalogtat.raub.imKatalog = true ∧ Katalogtat.suchtmittel.imKatalog = true ∧
    (Katalogtat.gemeingefaehrlich 169).imKatalog = true ∧ (Katalogtat.gemeingefaehrlich 171).imKatalog = true ∧
    (Katalogtat.gemeingefaehrlich 173).imKatalog = true ∧ (Katalogtat.gemeingefaehrlich 176).imKatalog = true ∧
    (Katalogtat.gemeingefaehrlich 185).imKatalog = true ∧ (Katalogtat.gemeingefaehrlich 186).imKatalog = true ∧
    (Katalogtat.gemeingefaehrlich 170).imKatalog = false ∧ (Katalogtat.gemeingefaehrlich 172).imKatalog = false ∧
    (Katalogtat.gemeingefaehrlich 187).imKatalog = false ∧ Katalogtat.andere.imKatalog = false := by
  decide

/-- **Satz (Tatbestand):** Mit Katalogtat, Verabredung und eigener Mitwirkung ist das Komplott erfüllt; ohne Katalogtat nicht, auch wenn alles andere bejaht ist; bei Mitwirkung (Nein) nicht. -/
theorem komplott_tatbestand :
    musterKomplott.beurteile = .tatbestandErfuellt rahmen277 ∧
    { musterKomplott with tat := .andere }.beurteile = .keinTatbestand ∧
    { musterKomplott with selbstMitwirken := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Strafaufhebung, Abs 2):** Endgültige Verhinderung (Satz 1) hebt auf; bloße Verschiebung (Nein) nicht; Satz 2 hebt nur mit allen drei Voraussetzungen auf. -/
theorem komplott_aufhebung :
    { musterKomplott with verhindert := .ja }.beurteile = .nichtZuBestrafen ∧
    { musterKomplott with verhindert := .nein }.beurteile = .tatbestandErfuellt rahmen277 ∧
    { musterKomplott with unterbleibtOhneZutun := .ja, inUnkenntnis := .ja, bemuehtErnstlich := .ja }.beurteile = .nichtZuBestrafen ∧
    { musterKomplott with unterbleibtOhneZutun := .ja, inUnkenntnis := .ja, bemuehtErnstlich := .nein }.beurteile
      = .tatbestandErfuellt rahmen277 := by
  decide

/-- **Satz (Verdrängung, RS0090100):** Ist die verabredete Tat versucht oder vollendet, wird das Komplott verdrängt; ist das offen, bleibt das Ergebnis offen; ein nicht erfüllter Tatbestand bleibt es. -/
theorem komplott_verdraengt_durch_versuch :
    { musterKomplott with verabredeteTatVersuchtOderVollendet := .ja }.beurteile = .verdraengt ∧
    { musterKomplott with verabredeteTatVersuchtOderVollendet := .offen }.beurteile = .offen ∧
    { musterKomplott with verabredeteTatVersuchtOderVollendet := .ja, verabredung := .nein }.beurteile = .keinTatbestand := by
  decide

/-! ### § 278: Kriminelle Vereinigung -/

/-- § 278 Abs 1: bis zu drei Jahren. -/
def rahmen278 : Strafrahmen := ⟨0, 36, none⟩

/-- § 278a: sechs Monate bis zu fünf Jahren. -/
def rahmen278a : Strafrahmen := ⟨6, 60, none⟩

/-- Der Rücktritt nach § 278 Abs 4 (auch für § 278a, Satz 2 dort): Satz 1 betrifft alle Mitglieder, wenn die Vereinigung zu keiner Tat geführt hat und sich auflöst oder ihr Vorhaben aufgibt; Satz 2 den einzelnen, der freiwillig zurücktritt, bevor eine Tat der geplanten Art ausgeführt oder versucht worden ist; wer führend teilgenommen hat, muss zusätzlich die Gefahr beseitigen.
    @key p278/abs4 -/
structure Ruecktritt where
  /-- Satz 1: Hat die Vereinigung zu keiner strafbaren Handlung der geplanten Art geführt? -/
  ohneTat : Wertung := .offen
  /-- Satz 1: Löst sie sich freiwillig auf oder ergibt sich sonst aus ihrem Verhalten, dass sie ihr Vorhaben freiwillig aufgegeben hat? -/
  aufgeloestOderAufgegeben : Wertung := .offen
  /-- Satz 2: Tritt der Täter freiwillig zurück? -/
  freiwilligZurueckgetreten : Wertung := .offen
  /-- Satz 2: Bevor eine Tat der geplanten Art ausgeführt oder versucht worden ist? -/
  vorAusfuehrungOderVersuch : Wertung := .offen
  /-- Satz 2: Hat der Täter an der Vereinigung führend teilgenommen? -/
  fuehrendTeilgenommen : Wertung := .offen
  /-- Satz 2: Bewirkt er freiwillig durch Mitteilung an die Behörde oder auf andere Art, dass die aus der Vereinigung entstandene Gefahr beseitigt wird? -/
  gefahrBeseitigt : Wertung := .offen

/-- Der Rücktritt des Satzes 2: nur freiwillig vor der Tat; wer führend teilgenommen hat, nur mit Beseitigung der Gefahr.
    @key p278/abs4 -/
def Ruecktritt.einzelnerRuecktritt (r : Ruecktritt) : Wertung :=
  und (und r.freiwilligZurueckgetreten r.vorAusfuehrungOderVersuch) (oder (nicht r.fuehrendTeilgenommen) r.gefahrBeseitigt)

/-- Greift der Abs 4 (Satz 1 oder Satz 2)?
    @key p278/abs4 -/
def Ruecktritt.greift (r : Ruecktritt) : Wertung :=
  oder (und r.ohneTat r.aufgeloestOderAufgegeben) r.einzelnerRuecktritt

/-- Die Vereinigung nach Abs 2.
    @key p278/abs2 -/
structure Vereinigung where
  /-- Zahl der Personen des Zusammenschlusses (Tatsache). -/
  personen : Nat
  /-- Auf längere Zeit angelegt (nicht bloß Stunden oder Tage, RS0125232; jedenfalls mehrere Wochen, RS0119848)? -/
  laengereZeit : Wertung := .offen
  /-- Ausgerichtet darauf, dass Verbrechen, erhebliche Gewalttaten, nicht nur geringfügige Sachbeschädigungen, Diebstähle oder Betrügereien oder die genannten Vergehen ausgeführt werden (auf die Ausrichtung kommt es an, nicht auf begangene Taten, RS0130776)? -/
  ausgerichtetAufStraftaten : Wertung := .offen

/-- Liegt eine kriminelle Vereinigung vor? Mehr als zwei Personen, auf längere Zeit, mit der Ausrichtung.
    @key p278/abs2 -/
def Vereinigung.vorliegt (v : Vereinigung) : Wertung :=
  und (ofBool (decide (2 < v.personen))) (und v.laengereZeit v.ausgerichtetAufStraftaten)

/-- Die Beteiligung als Mitglied nach Abs 3.
    @key p278/abs3 -/
structure Mitgliedschaft where
  /-- Erste Alternative: Begeht er im Rahmen der kriminellen Ausrichtung eine strafbare Handlung (die Vereinigung war auch darauf ausgerichtet, RS0153184)? -/
  handlungImRahmenDerAusrichtung : Wertung := .offen
  /-- Zweite und dritte Alternative: Beteiligt er sich an den Aktivitäten durch Bereitstellung von Informationen oder Vermögenswerten oder auf andere Weise? -/
  foerderndeAktivitaet : Wertung := .offen
  /-- Im Wissen (Wissentlichkeit, RS0124903), dass er dadurch die Vereinigung oder deren strafbare Handlungen fördert? -/
  wissen : Wertung := .offen

/-- Beteiligt sich der Täter als Mitglied?
    @key p278/abs3 -/
def Mitgliedschaft.beteiligt (m : Mitgliedschaft) : Wertung :=
  oder m.handlungImRahmenDerAusrichtung (und m.foerderndeAktivitaet m.wissen)

/-- Die Tat nach Abs 1: gründen oder als Mitglied beteiligen; Rücktritt nach Abs 4.
    @key p278/abs1 -/
structure Taeter278 where
  /-- Die Vereinigung. -/
  vereinigung : Vereinigung
  /-- Gründet der Täter die Vereinigung? -/
  gruendet : Wertung := .offen
  /-- Die Mitgliedschaft. -/
  mitglied : Mitgliedschaft := {}
  /-- Der Rücktritt. -/
  ruecktritt : Ruecktritt := {}

/-- Der Tatbestand des Abs 1.
    @key p278/abs1 -/
def Taeter278.tatbestand (t : Taeter278) : Wertung :=
  und t.vereinigung.vorliegt (oder t.gruendet t.mitglied.beteiligt)

/-- Prüfung des § 278.
    @key p278/abs1, p278/abs4 -/
def Taeter278.beurteile (t : Taeter278) : Ergebnis :=
  auswerten t.tatbestand rahmen278 t.ruecktritt.greift

/-- Beispiel: Vereinigung mit `n` Personen, Mitglied durch fördernde Aktivität im Wissen, Rücktritt verneint. -/
def musterTaeter (n : Nat) : Taeter278 :=
  { vereinigung := { personen := n, laengereZeit := .ja, ausgerichtetAufStraftaten := .ja }, gruendet := .nein,
    mitglied := { handlungImRahmenDerAusrichtung := .nein, foerderndeAktivitaet := .ja, wissen := .ja },
    ruecktritt := { ohneTat := .nein, freiwilligZurueckgetreten := .nein } }

/-- **Satz (Rahmen beidseitig):** § 278: 36 Monate, ein Monat mehr nicht; § 278a: sechs bis 60 Monate. -/
theorem vereinigung_rahmen_grenzen :
    rahmen278.zulaessig 36 = true ∧ rahmen278.zulaessig 37 = false ∧ rahmen278.geldstrafeZulaessig 1 = false ∧
    rahmen278a.zulaessig 6 = true ∧ rahmen278a.zulaessig 5 = false ∧
    rahmen278a.zulaessig 60 = true ∧ rahmen278a.zulaessig 61 = false := by
  decide

/-- **Satz (mehr als zwei Personen):** Drei Personen genügen, zwei nicht (Nein auf das Merkmal, auch bei sonst erfüllten). -/
theorem vereinigung_mehr_als_zwei :
    (musterTaeter 3).beurteile = .tatbestandErfuellt rahmen278 ∧ (musterTaeter 2).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Mitgliedschaft, Abs 3):** Die Begehung im Rahmen der Ausrichtung genügt allein; Förderung nur mit Wissen; ohne beides (Nein) keine Beteiligung. -/
theorem vereinigung_mitgliedschaft :
    { musterTaeter 3 with mitglied := { handlungImRahmenDerAusrichtung := .ja } }.beurteile = .tatbestandErfuellt rahmen278 ∧
    { musterTaeter 3 with mitglied := { handlungImRahmenDerAusrichtung := .nein, foerderndeAktivitaet := .ja, wissen := .nein } }.beurteile = .keinTatbestand ∧
    { musterTaeter 3 with mitglied := { handlungImRahmenDerAusrichtung := .nein, foerderndeAktivitaet := .nein } }.beurteile = .keinTatbestand ∧
    { musterTaeter 3 with gruendet := .ja, mitglied := { handlungImRahmenDerAusrichtung := .nein, foerderndeAktivitaet := .nein } }.beurteile
      = .tatbestandErfuellt rahmen278 := by
  decide

/-- **Satz (Rücktritt, Abs 4):** Satz 1: Die Vereinigung hat zu keiner Tat geführt und löst sich auf; Satz 2: freiwilliger Rücktritt vor der Tat; wer führend teilgenommen hat, muss die Gefahr beseitigen. -/
theorem vereinigung_ruecktritt :
    { musterTaeter 3 with ruecktritt := { ohneTat := .ja, aufgeloestOderAufgegeben := .ja } }.beurteile = .nichtZuBestrafen ∧
    { musterTaeter 3 with ruecktritt := { ohneTat := .nein, aufgeloestOderAufgegeben := .ja, freiwilligZurueckgetreten := .nein } }.beurteile
      = .tatbestandErfuellt rahmen278 ∧
    { musterTaeter 3 with ruecktritt := { freiwilligZurueckgetreten := .ja, vorAusfuehrungOderVersuch := .ja, fuehrendTeilgenommen := .nein, ohneTat := .nein } }.beurteile
      = .nichtZuBestrafen ∧
    { musterTaeter 3 with ruecktritt := { freiwilligZurueckgetreten := .ja, vorAusfuehrungOderVersuch := .nein, ohneTat := .nein } }.beurteile
      = .tatbestandErfuellt rahmen278 := by
  decide

/-- **Satz (Rücktritt der Führenden ist strenger):** Wer führend teilgenommen hat, wird durch den Rücktritt allein nicht frei, mit Beseitigung der Gefahr schon. -/
theorem ruecktritt_fuehrend_strenger :
    ({ freiwilligZurueckgetreten := .ja, vorAusfuehrungOderVersuch := .ja, fuehrendTeilgenommen := .ja, gefahrBeseitigt := .nein } : Ruecktritt).einzelnerRuecktritt = .nein ∧
    ({ freiwilligZurueckgetreten := .ja, vorAusfuehrungOderVersuch := .ja, fuehrendTeilgenommen := .ja, gefahrBeseitigt := .ja } : Ruecktritt).einzelnerRuecktritt = .ja := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem vereinigung_offen_nie_straflos :
    ({ vereinigung := { personen := 3 } } : Taeter278).beurteile = .offen := by
  decide

/-! ### § 278a: Kriminelle Organisation -/

/-- Die kriminelle Organisation.
    @key p278a/t1, p278a/z1, p278a/z2, p278a/z3, p278a/s1 -/
structure Organisation where
  /-- Eine auf längere Zeit angelegte unternehmensähnliche Verbindung (arbeitsteilig, hierarchisch, mit Infrastruktur; auf tatsächliche Merkmale kommt es an, RS0095824)? -/
  verbindungLaengereZeit : Wertung := .offen
  /-- Einer größeren Zahl von Personen? -/
  groessereZahl : Wertung := .offen
  /-- Z 1: Ausgerichtet auf die wiederkehrende und geplante Begehung schwerwiegender strafbarer Handlungen der genannten Art? -/
  z1 : Wertung := .offen
  /-- Z 2: Strebt sie dadurch eine Bereicherung in großem Umfang an? -/
  z2 : Wertung := .offen
  /-- Z 3: Sucht sie andere zu korrumpieren oder einzuschüchtern oder sich auf besondere Weise gegen Strafverfolgungsmaßnahmen abzuschirmen? -/
  z3 : Wertung := .offen
  /-- Gründet der Täter sie? -/
  gruendet : Wertung := .offen
  /-- Beteiligt er sich als Mitglied (§ 278 Abs 3; eingegliedert auf längere Zeit, RS0116479)? -/
  mitgliedschaft : Wertung := .offen
  /-- Satz 2: Der Rücktritt nach § 278 Abs 4 gilt entsprechend. -/
  ruecktritt : Ruecktritt := {}

/-- Liegt eine kriminelle Organisation vor? Z 1 bis Z 3 kumulativ (RS0122049).
    @key p278a/t1, p278a/z1, p278a/z2, p278a/z3 -/
def Organisation.vorliegt (o : Organisation) : Wertung :=
  und (und o.verbindungLaengereZeit o.groessereZahl) (und o.z1 (und o.z2 o.z3))

/-- Prüfung des § 278a samt Rücktritt (Satz 2 des Schlussteils).
    @key p278a/t1, p278a/z1, p278a/z2, p278a/z3, p278a/s1 -/
def Organisation.beurteile (o : Organisation) : Ergebnis :=
  auswerten (und o.vorliegt (oder o.gruendet o.mitgliedschaft)) rahmen278a o.ruecktritt.greift

/-- Beispiel: alle Merkmale bejaht, Rücktritt verneint. -/
def musterOrganisation : Organisation :=
  { verbindungLaengereZeit := .ja, groessereZahl := .ja, z1 := .ja, z2 := .ja, z3 := .ja, gruendet := .ja,
    mitgliedschaft := .nein, ruecktritt := { ohneTat := .nein, freiwilligZurueckgetreten := .nein } }

/-- **Satz (kumulativ, RS0122049):** Fehlt eine der Ziffern Z 1 bis Z 3 (Nein), ist der Tatbestand nicht erfüllt, auch wenn alle anderen Merkmale bejaht sind. -/
theorem organisation_kumulativ :
    musterOrganisation.beurteile = .tatbestandErfuellt rahmen278a ∧
    { musterOrganisation with z1 := .nein }.beurteile = .keinTatbestand ∧
    { musterOrganisation with z2 := .nein }.beurteile = .keinTatbestand ∧
    { musterOrganisation with z3 := .nein }.beurteile = .keinTatbestand ∧
    { musterOrganisation with z2 := .offen }.beurteile = .offen := by
  decide

/-- **Satz (Grenzen und Rücktritt):** Der Rücktritt des § 278 Abs 4 gilt entsprechend; ohne Gründung und Mitgliedschaft (Nein) kein Tatbestand. -/
theorem organisation_rahmen_grenzen :
    { musterOrganisation with ruecktritt := { ohneTat := .ja, aufgeloestOderAufgegeben := .ja } }.beurteile = .nichtZuBestrafen ∧
    { musterOrganisation with gruendet := .nein }.beurteile = .keinTatbestand ∧
    { musterOrganisation with gruendet := .nein, mitgliedschaft := .ja }.beurteile = .tatbestandErfuellt rahmen278a ∧
    ({} : Organisation).beurteile = .offen := by
  decide

/-- **Satz (weitere Fälle):** Ohne längere Zeit (Nein) liegt weder eine Vereinigung noch eine Organisation vor, auch wenn alle übrigen Merkmale bejaht sind. -/
theorem kriminelleVereinigung_weitere_faelle :
    { musterTaeter 3 with vereinigung := { personen := 3, laengereZeit := .nein, ausgerichtetAufStraftaten := .ja } }.beurteile
      = .keinTatbestand ∧
    { musterOrganisation with verbindungLaengereZeit := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem kriminelleVereinigung_untergrenzen :
    rahmen277.zulaessig 6 = true ∧
    rahmen277.zulaessig 5 = false ∧
    rahmen278.zulaessig 0 = true ∧
    rahmen278a.zulaessig 6 = true ∧
    rahmen278a.zulaessig 5 = false := by
  decide

end AustrianLawLean.StGB.KriminelleVereinigung
