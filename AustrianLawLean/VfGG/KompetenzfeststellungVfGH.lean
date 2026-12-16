import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.VfGG.GrundbausteineVfGH

/-!
# Kompetenzerkenntnis und Feststellung der Zuständigkeit (§§ 51 bis 56 VfGG, Art 138 B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 51 (`NOR12004605`), § 52 (`NOR40147838`), § 53 (`NOR40147839`), § 54 (`NOR40147840`), § 55 (`NOR12004609`), § 56 (`NOR40147842`).

Das Modul erfasst die Verfahrensvorschriften des Abschnitts über Kompetenzkonflikte und Zuständigkeitsfeststellungen im
Verfassungsgerichtshofgesetz 1953 (VfGG): den Inhalt des Kompetenzerkenntnisses (§ 51), die Auferlegung der Prozesskosten
(§ 52), den Inhalt eines Antrags nach Art 138 Abs 2 B-VG (§§ 53 bis 55) und das Verfahren darüber (§ 56): öffentliche mündliche
Verhandlung, Ladung aller Regierungen, schriftliche Äußerung spätestens eine Woche vor der Verhandlung, Zusammenfassung in einem
Rechtssatz und Kundmachung. Die Zuständigkeit selbst (wer was beantragen darf) steht in `BVG.VfGHZustaendigkeit`; die übrigen
Verfahren zu Kompetenzkonflikten (§§ 43 bis 50 VfGG) sind Sache anderer Module und hier nur im Text genannt. Gemeinsame Bausteine
(Pflichtinhalt, Rückwärtsfrist) stehen in `VfGG.GrundbausteineVfGH`.

Zitate:
* **§ 51 VfGG:**
  * § 51: „Das Erkenntnis des Verfassungsgerichtshofes über die Kompetenz hat auch die Aufhebung der diesem Erkenntnis entgegenstehenden behördlichen Akte auszusprechen.“
* **§ 52 VfGG:**
  * § 52 Satz 1: „Im Fall eines im Sinne der §§ 46, 48 und 50 durch die Partei anhängig gemachten Kompetenzkonfliktes kann der Verfassungsgerichtshof der Gebietskörperschaft, deren Behörde die Kompetenz mit Unrecht abgelehnt oder mit Unrecht in Anspruch genommen hat, den Ersatz der der Partei erwachsenen Prozesskosten auferlegen.“
  * § 52 Satz 2: „Der Ersatz von Kosten kann der Partei auch dann auferlegt werden, wenn sie ihren Antrag vor Beginn der mündlichen öffentlichen Verhandlung zurückzieht und anderen Beteiligten bereits Kosten erwachsen sind.“
* **§ 53 VfGG:**
  * § 53: „Der Antrag im Sinne des Art. 138 Abs. 2 B-VG hat die Feststellung zu begehren, ob eine Angelegenheit nach Gesetzgebung oder Vollziehung in die Zuständigkeit des Bundes oder der Länder fällt.“
* **§ 54 VfGG:**
  * § 54: „Handelt es sich um die Zuständigkeit der Gesetzgebung, dann hat der Antrag einen Gesetzentwurf zu enthalten, der den Gegenstand der Beschlussfassung in einer gesetzgebenden Körperschaft bilden soll.“
* **§ 55 VfGG:**
  * § 55 Satz 1: „Handelt es sich um die Zuständigkeit der Vollziehung, dann hat der Antrag zu enthalten:“
  * § 55 lit a: „bei Verordnungen: den Entwurf der in Aussicht genommenen Verordnung und die Bezeichnung der Behörde, von der die Verordnung erlassen werden soll;“
  * § 55 lit b: „bei sonstigen Akten der Vollziehung: den gegebenen Tatbestand, der einer Regelung unterzogen werden soll, und die Angabe der Behörde, von der der Bescheid ergehen soll.“
* **§ 56 VfGG:**
  * § 56 Abs 1: „Das Erkenntnis des Verfassungsgerichtshofes über einen Antrag nach § 53 wird nach öffentlicher mündlicher Verhandlung gefällt.“
  * § 56 Abs 2: „Zur Verhandlung sind außer der antragstellenden Regierung die Bundesregierung und sämtliche Landesregierungen mit dem Beifügen zu laden, dass es ihnen freisteht, an der Verhandlung teilzunehmen.“
  * § 56 Abs 3: „Zugleich mit der Anberaumung der Verhandlung werden die nichtantragstellenden Regierungen aufgefordert, eine schriftliche Äußerung über den Gegenstand dem Verfassungsgerichtshof so rechtzeitig vorzulegen, dass diese Äußerung spätestens eine Woche vor der Verhandlung dem Gerichtshof vorliegt.“
  * § 56 Abs 4 Satz 1: „Der Verfassungsgerichtshof fasst seine Feststellung in einem Rechtssatz zusammen.“
  * § 56 Abs 4 Satz 2: „Der Rechtssatz ist vom Bundeskanzler unverzüglich im Bundesgesetzblatt kundzumachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 51 bis § 56 je 0 Treffer. Gelesen:
nichts, denn es gibt nichts. „0 Treffer“ heißt nur, dass unter der Norm „VfGG §51“ bis „VfGG §56“ im RIS (Justiz) nichts verzeichnet ist;
ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen, die das Modell offen lässt oder als Lesart führt:**
* **§ 56 Abs 2, „außer der antragstellenden Regierung“:** Der Satz lässt sich lesen, als sei die antragstellende Regierung von dieser
  Ladung ausgenommen (sie ist Antragstellerin und wird ohnehin geladen), oder als werde sie zusätzlich geladen. Beide Lesarten
  geben dieselbe Liste für die Regierungen, denen „freisteht“, teilzunehmen (`mitFreistellungGeladen`); sie unterscheiden sich nur darin,
  ob die Antragstellerin in derselben Ladung steht. Das Modell führt nur die Regierungen mit dem Beifügen.
* **§ 52 Satz 1, „kann“:** Die Auferlegung der Kosten steht im Ermessen des Gerichtshofes. Das Modell sagt nur, ob sie zulässig ist
  (`kostenersatzGebietskoerperschaft`), nicht, ob der Gerichtshof sie ausspricht.
* **§ 51, entgegenstehende Akte:** Ob ein behördlicher Akt dem Erkenntnis „entgegensteht“, ist eine Rechtsfrage (Wertung); fehlt ein solcher
  Akt oder ist die Frage offen, folgt aus dem Text keine Pflicht (`aufhebungAuszusprechen` ergibt `offen`, nicht `nein`).

## Befunde

* **Die Äußerungsfrist läuft rückwärts** (`aeusserung_grenzen`): Die Äußerung muss „spätestens eine Woche vor der Verhandlung“
  vorliegen: am siebten Tag vor der Verhandlung ja, am sechsten nein.
* **Neun Landesregierungen und die Bundesregierung** (`geladen_ohne_antragsteller_laenge`): Ist die Antragstellerin die Bundesregierung, sind
  neun Landesregierungen zu laden, ist es eine Landesregierung, die Bundesregierung und acht weitere; jedes Mal neun Regierungen.
* **Kompetenzfeststellung nach Gegenstand** (`verlangt_beispiele`): Der Antrag zur Gesetzgebung braucht den Gesetzentwurf, der zur
  Vollziehung bei Verordnungen den Verordnungsentwurf mit der Bezeichnung der Behörde, sonst den gegebenen Tatbestand mit der Angabe
  der Behörde, von der der Bescheid ergehen soll.

**Annahmen:**
* Als Tag der Äußerung gilt der Tag, an dem sie dem Gerichtshof vorliegt (Einlangen).
* Die Rechtsfolge eines fehlenden Bestandteils des Antrags (Verbesserung, Zurückweisung) steht nicht in den §§ 53 bis 55 und ist nicht
  Teil des Modells; `fehlend` meldet nur, was fehlt.

## Mutationstest

`tools/mutiere.py`: 34 Mutanten, 34 gültig, 34 getötet, 0 überlebt. Ohne gültigen Mutanten sind `aufhebungAuszusprechen` (Aufruf von `anEntscheidungGeknuepft`) und `alleRegierungen` (feste Liste); Handmutanten (Ergebnis immer `.ja` bzw. `.land .wien` aus der Liste gestrichen) brechen `aufhebungAuszusprechen_beispiele` bzw. die Sätze zu `alleRegierungen` (Lean-Fehler beim Übersetzen). Der Satz `aufhebungAuszusprechen_beispiele` bricht keinen Mutanten des Werkzeugs, aber den Handmutanten.

## Nicht modelliert

* Die Einzelheiten der Kompetenzkonflikte nach Art 138 Abs 1 B-VG (§§ 46 bis 50 VfGG) und das Verfahren dazu: andere Pakete.
* Der Inhalt des Rechtssatzes und die Form der Kundmachung im Bundesgesetzblatt über „unverzüglich“ hinaus (kein Maß im Text).
* Die Frage, welche Behörde im Einzelnen „von der der Bescheid ergehen soll“: § 55 lit b verlangt die Angabe, nicht ihre Richtigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 56 VfGG (Kompetenzerkenntnis, Kosten, Antrag nach Art 138 Abs 2 B-VG mit Pflichtinhalt je Gegenstand, Verhandlung, Ladung der Regierungen, Äußerung eine Woche vor der Verhandlung, Rechtssatz und Kundmachung) | `verlangt_je_gegenstand`, `geladen_ohne_antragsteller_laenge`, `aeusserungRechtzeitig_grenzen`, `kundmachungGenuegt_beispiele`, `kostenersatzGebietskoerperschaft_beispiele`, `erkenntnis_maengel`

namespace AustrianLawLean.VfGG.KompetenzfeststellungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.GrundbausteineVfGH

/-! ## § 51: Aufhebung entgegenstehender Akte -/

/-- § 51: Das Erkenntnis über die Kompetenz hat auch die Aufhebung der ihm entgegenstehenden behördlichen Akte auszusprechen. Steht
    ein Akt dem Erkenntnis entgegen (`ja`), ist die Aufhebung auszusprechen (`ja`); steht keiner entgegen oder ist es offen, folgt
    aus dem Text keine Pflicht (`offen`, nicht `nein`).
    @key p51/t1 -/
def aufhebungAuszusprechen (aktStehtEntgegen : Wertung) : Wertung :=
  anEntscheidungGeknuepft aktStehtEntgegen

/-- Alle drei Eingaben. -/
theorem aufhebungAuszusprechen_beispiele :
    aufhebungAuszusprechen .ja = .ja ∧ aufhebungAuszusprechen .nein = .offen ∧ aufhebungAuszusprechen .offen = .offen := by
  decide

/-! ## § 52: Kosten -/

/-- § 52 Satz 1: Im Fall eines durch die Partei anhängig gemachten Kompetenzkonfliktes (§§ 46, 48, 50) kann der Gerichtshof der
    Gebietskörperschaft, deren Behörde die Kompetenz mit Unrecht abgelehnt oder in Anspruch genommen hat, den Ersatz der Prozesskosten
    auferlegen. `ja` heißt: Die Auferlegung ist zulässig (der Gerichtshof „kann“; die Entscheidung bleibt sein Ermessen). Ist der
    Konflikt nicht von der Partei anhängig gemacht, regelt § 52 Satz 1 den Fall nicht (`offen`).
    @key p52/t1/satz1 -/
def kostenersatzGebietskoerperschaft (parteiAnhaengig : Bool) (mitUnrecht : Wertung) : Wertung :=
  if parteiAnhaengig then mitUnrecht else .offen

/-- Beide Seiten: von der Partei anhängig gemacht mit Unrecht ja, nein, offen; nicht von der Partei anhängig gemacht. -/
theorem kostenersatzGebietskoerperschaft_beispiele :
    kostenersatzGebietskoerperschaft true .ja = .ja ∧ kostenersatzGebietskoerperschaft true .nein = .nein ∧
    kostenersatzGebietskoerperschaft true .offen = .offen ∧ kostenersatzGebietskoerperschaft false .ja = .offen := by
  decide

/-- § 52 Satz 2: Der Ersatz kann der Partei auch auferlegt werden, wenn sie ihren Antrag vor Beginn der mündlichen öffentlichen
    Verhandlung zurückzieht und anderen Beteiligten bereits Kosten erwachsen sind. Beide Voraussetzungen zusammen: `ja`
    (zulässig); fehlt eine, regelt der Satz den Fall nicht (`offen`).
    @key p52/t1/satz2 -/
def kostenersatzPartei (zurueckgezogenVorVerhandlung anderenKostenErwachsen : Bool) : Wertung :=
  if zurueckgezogenVorVerhandlung && anderenKostenErwachsen then .ja else .offen

/-- Alle vier Kombinationen. -/
theorem kostenersatzPartei_beispiele :
    kostenersatzPartei true true = .ja ∧ kostenersatzPartei true false = .offen ∧
    kostenersatzPartei false true = .offen ∧ kostenersatzPartei false false = .offen := by
  decide

/-! ## §§ 53 bis 55: Inhalt des Antrags nach Art 138 Abs 2 B-VG -/

/-- Gegenstand der Feststellung: eine Angelegenheit der Gesetzgebung, der Vollziehung durch Verordnung oder der Vollziehung durch
    sonstige Akte (Bescheid). -/
inductive Gegenstand where
  /-- Zuständigkeit der Gesetzgebung (§ 54). -/
  | gesetzgebung
  /-- Zuständigkeit der Vollziehung durch Verordnung (§ 55 lit a). -/
  | verordnung
  /-- Zuständigkeit der Vollziehung durch sonstige Akte (§ 55 lit b). -/
  | sonstigerAkt
  deriving DecidableEq, Repr

/-- Ein Bestandteil des Antrags. -/
inductive Antragsteil where
  /-- Das Begehren der Feststellung, ob die Angelegenheit in die Zuständigkeit des Bundes oder der Länder fällt (§ 53). -/
  | begehrenBundOderLaender
  /-- Der Gesetzentwurf, der Gegenstand der Beschlussfassung einer gesetzgebenden Körperschaft sein soll (§ 54). -/
  | gesetzentwurf
  /-- Der Entwurf der in Aussicht genommenen Verordnung (§ 55 lit a). -/
  | verordnungsentwurf
  /-- Die Bezeichnung der Behörde, von der die Verordnung erlassen werden soll (§ 55 lit a). -/
  | bezeichnungVerordnungsbehoerde
  /-- Der gegebene Tatbestand, der einer Regelung unterzogen werden soll (§ 55 lit b). -/
  | gegebenerTatbestand
  /-- Die Angabe der Behörde, von der der Bescheid ergehen soll (§ 55 lit b). -/
  | angabeBescheidbehoerde
  deriving DecidableEq, Repr

/-- Was der Antrag nach Art 138 Abs 2 B-VG enthalten muss: stets das Begehren (§ 53), bei der Gesetzgebung dazu den Gesetzentwurf
    (§ 54), bei der Vollziehung durch Verordnung den Verordnungsentwurf und die Bezeichnung der Behörde (§ 55 lit a), bei sonstigen Akten
    den Tatbestand und die Angabe der Behörde (§ 55 lit b).
    @key p53/t1, p54/t1, p55/t1/satz1, p55/lita, p55/litb -/
def verlangt : Gegenstand → List Antragsteil
  | .gesetzgebung => [.begehrenBundOderLaender, .gesetzentwurf]
  | .verordnung => [.begehrenBundOderLaender, .verordnungsentwurf, .bezeichnungVerordnungsbehoerde]
  | .sonstigerAkt => [.begehrenBundOderLaender, .gegebenerTatbestand, .angabeBescheidbehoerde]

/-- Alle drei Fälle mit Länge der Verlangensliste: Nur das Begehren ist allen gemeinsam. -/
theorem verlangt_beispiele :
    verlangt .gesetzgebung = [.begehrenBundOderLaender, .gesetzentwurf] ∧
    verlangt .verordnung = [.begehrenBundOderLaender, .verordnungsentwurf, .bezeichnungVerordnungsbehoerde] ∧
    verlangt .sonstigerAkt = [.begehrenBundOderLaender, .gegebenerTatbestand, .angabeBescheidbehoerde] := by
  decide

/-- Der Gesetzentwurf wird nur bei der Gesetzgebung verlangt; der Verordnungsentwurf nur bei der Verordnung; der Tatbestand nur bei
    sonstigen Akten (jede Seite). -/
theorem verlangt_je_gegenstand :
    (Antragsteil.gesetzentwurf ∈ verlangt .gesetzgebung ∧ Antragsteil.gesetzentwurf ∉ verlangt .verordnung ∧
      Antragsteil.gesetzentwurf ∉ verlangt .sonstigerAkt) ∧
    (Antragsteil.verordnungsentwurf ∈ verlangt .verordnung ∧ Antragsteil.verordnungsentwurf ∉ verlangt .gesetzgebung ∧
      Antragsteil.verordnungsentwurf ∉ verlangt .sonstigerAkt) ∧
    (Antragsteil.gegebenerTatbestand ∈ verlangt .sonstigerAkt ∧ Antragsteil.gegebenerTatbestand ∉ verlangt .gesetzgebung ∧
      Antragsteil.gegebenerTatbestand ∉ verlangt .verordnung) := by
  decide

/-- Das Begehren ist in jedem Antrag verlangt (§ 53). -/
theorem begehren_immer_verlangt (g : Gegenstand) : Antragsteil.begehrenBundOderLaender ∈ verlangt g := by
  cases g <;> simp [verlangt]

/-- Was dem Antrag fehlt: Verlangtes ohne Enthaltenes. Ein Antrag zur Verordnung ohne Behördenbezeichnung: es fehlt genau sie. -/
theorem fehlt_beispiel :
    fehlend (verlangt .verordnung) [.begehrenBundOderLaender, .verordnungsentwurf] = [Antragsteil.bezeichnungVerordnungsbehoerde] ∧
    fehlend (verlangt .gesetzgebung) [.begehrenBundOderLaender, .gesetzentwurf] = [] ∧
    fehlend (verlangt .gesetzgebung) [.begehrenBundOderLaender, .verordnungsentwurf] = [Antragsteil.gesetzentwurf] := by
  decide

/-! ## § 56: Verfahren -/

/-- Ein Bestandteil des Erkenntnisses nach § 56. -/
inductive Erkenntnisteil where
  /-- Das Erkenntnis wird nach öffentlicher mündlicher Verhandlung gefällt (Abs 1). -/
  | oeffentlicheMuendlicheVerhandlung
  /-- Der Gerichtshof fasst seine Feststellung in einem Rechtssatz zusammen (Abs 4 Satz 1). -/
  | rechtssatz
  deriving DecidableEq, Repr

/-- Was das Erkenntnis über einen Antrag nach § 53 haben muss.
    @key p56/abs1, p56/abs4/satz1 -/
def erkenntnisVerlangt : List Erkenntnisteil := [.oeffentlicheMuendlicheVerhandlung, .rechtssatz]

/-- Ein Erkenntnis ohne Verhandlung hat einen Mangel, eines ohne Rechtssatz auch, eines mit beidem keinen. -/
theorem erkenntnis_maengel :
    fehlend erkenntnisVerlangt [.rechtssatz] = [Erkenntnisteil.oeffentlicheMuendlicheVerhandlung] ∧
    fehlend erkenntnisVerlangt [.oeffentlicheMuendlicheVerhandlung] = [Erkenntnisteil.rechtssatz] ∧
    fehlend erkenntnisVerlangt [.oeffentlicheMuendlicheVerhandlung, .rechtssatz] = [] := by
  decide

/-- Eine Regierung: die Bundesregierung oder die Regierung eines Landes. -/
inductive Regierung where
  /-- Die Bundesregierung. -/
  | bund
  /-- Die Landesregierung eines Landes. -/
  | land (l : Bundesland)
  deriving DecidableEq, Repr

/-- Alle Regierungen: die Bundesregierung und die neun Landesregierungen. -/
def alleRegierungen : List Regierung :=
  [.bund, .land .burgenland, .land .kaernten, .land .niederoesterreich, .land .oberoesterreich, .land .salzburg,
    .land .steiermark, .land .tirol, .land .vorarlberg, .land .wien]

/-- Die Regierungen, die „mit dem Beifügen“ zu laden sind, dass es ihnen freisteht, an der Verhandlung teilzunehmen: die Bundesregierung
    und sämtliche Landesregierungen außer der antragstellenden Regierung. Dieselben sind nach Abs 3 aufzufordern, eine schriftliche
    Äußerung vorzulegen (die nichtantragstellenden Regierungen).
    @key p56/abs2, p56/abs3 -/
def mitFreistellungGeladen (antragsteller : Regierung) : List Regierung :=
  alleRegierungen.filter (fun r => r != antragsteller)

/-- Ist die Bundesregierung Antragstellerin, sind es neun Landesregierungen; ist es Wien, die Bundesregierung und acht Landesregierungen;
    jedes Mal neun. -/
theorem geladen_ohne_antragsteller_laenge :
    (mitFreistellungGeladen .bund).length = 9 ∧ (mitFreistellungGeladen (.land .wien)).length = 9 ∧
    (mitFreistellungGeladen (.land .tirol)).length = 9 := by
  decide

/-- Die Antragstellerin ist nicht dabei, jede andere Regierung schon. -/
theorem antragsteller_nicht_geladen :
    Regierung.bund ∉ mitFreistellungGeladen .bund ∧ Regierung.land .wien ∈ mitFreistellungGeladen .bund ∧
    Regierung.bund ∈ mitFreistellungGeladen (.land .wien) ∧ Regierung.land .wien ∉ mitFreistellungGeladen (.land .wien) ∧
    Regierung.land .tirol ∈ mitFreistellungGeladen (.land .wien) := by
  decide

/-- Liegt die Äußerung einer aufgeforderten Regierung dem Gerichtshof rechtzeitig vor (§ 56 Abs 3)? Spätestens eine Woche vor der
    Verhandlung; die Rechnung steht in `GrundbausteineVfGH.aeusserungVorgelegt`.
    @key p56/abs3 -/
def aeusserungRechtzeitig (verhandlung vorgelegt : Tag) : Bool := aeusserungVorgelegt verhandlung vorgelegt

/-- Grenzfälle der Äußerungsfrist beidseitig: genau eine Woche vorher ja, einen Tag später nein. -/
theorem aeusserungRechtzeitig_grenzen :
    aeusserungRechtzeitig 200 193 = true ∧ aeusserungRechtzeitig 200 194 = false := by
  decide

/-- Wer macht den Rechtssatz kund? -/
inductive Kundmachender where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Ein anderes Organ. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 56 Abs 4 Satz 2: Der Rechtssatz ist vom Bundeskanzler unverzüglich im Bundesgesetzblatt kundzumachen. Der Bundeskanzler ist
    der Verpflichtete, das Bundesgesetzblatt das Medium; „unverzüglich“ ist eine Wertung (der Text nennt kein Maß). Ein anderes Organ
    oder ein anderes Medium erfüllt die Pflicht nicht (`nein`, feststehend vor der offenen Unverzüglichkeit).
    @key p56/abs4/satz2 -/
def kundmachungGenuegt (organ : Kundmachender) (imBundesgesetzblatt : Bool) (unverzueglich : Wertung) : Wertung :=
  if organ = .bundeskanzler && imBundesgesetzblatt then unverzueglich else .nein

/-- Beide Seiten: Bundeskanzler im Bundesgesetzblatt, unverzüglich ja, nein, offen; anderes Organ oder anderes Medium. -/
theorem kundmachungGenuegt_beispiele :
    kundmachungGenuegt .bundeskanzler true .ja = .ja ∧ kundmachungGenuegt .bundeskanzler true .nein = .nein ∧
    kundmachungGenuegt .bundeskanzler true .offen = .offen ∧ kundmachungGenuegt .anderes true .ja = .nein ∧
    kundmachungGenuegt .bundeskanzler false .ja = .nein ∧ kundmachungGenuegt .anderes false .offen = .nein := by
  decide

end AustrianLawLean.VfGG.KompetenzfeststellungVfGH
