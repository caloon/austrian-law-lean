import AustrianLawLean.StPO.Akteneinsicht

/-!
# Übersetzungshilfe (§ 56 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 56 (`NOR40208398`).

Das Modul rechnet, **wer Dolmetschleistungen erhält** (Abs 1 und 2), **welche Aktenstücke schriftlich zu übersetzen sind und wer das veranlasst** (Abs 3, 4), **wann mündliche Übersetzung oder Zusammenfassung die schriftliche ersetzt** (Abs 5), **wann auf die schriftliche Übersetzung verzichtet werden kann** (Abs 6) und **wie mit Gehörlosen und Stummen zu verkehren ist** (Abs 7). Das Verfahren zur Geltendmachung folgt § 53 Abs 1 Satz 1 sinngemäß (`StPO.Akteneinsicht.stellenFuerEinsicht`). Der Verweis aus § 49 Abs 1 Z 12 (`StPO.Rechte`) ist als Brücke geprüft (`bruecke_rechte_verweis`).

Zitate:
* **§ 56 StPO:**
  * § 56 Abs 1 Satz 1: „Ein Beschuldigter, der die Verfahrenssprache nicht spricht oder versteht, hat das Recht auf Dolmetschleistungen (Abs. 2).“
  * § 56 Abs 1 Satz 2: „Soweit dies zur Wahrung der Verteidigungsrechte und eines fairen Verfahrens erforderlich ist, hat der Beschuldigte darüber hinaus das Recht auf schriftliche Übersetzung der wesentlichen Aktenstücke (Abs. 3), die innerhalb einer angemessen festzusetzenden Frist vorzunehmen ist.“
  * § 56 Abs 1 Satz 3: „Für das Verfahren zur Geltendmachung dieses Rechts gilt § 53 Abs. 1 erster Satz sinngemäß.“
  * § 56 Abs 2 Satz 1: „Dolmetschleistungen sind mündlich zu erbringen und insbesondere für Beweisaufnahmen, an denen der Beschuldigte teilnimmt, für Verhandlungen und auf Verlangen auch für den Kontakt des Beschuldigten mit seinem Verteidiger, sofern dieser Kontakt in einem unmittelbaren Zusammenhang mit einer Beweisaufnahme, einer Verhandlung, der Erhebung eines Rechtsmittels oder einem sonstigen Antrag steht, zu gewährleisten.“
  * § 56 Abs 2 Satz 2: „Wenn Dolmetschleistungen für die Sprache, die der Beschuldigte spricht oder versteht, am Ort der Vernehmung nicht binnen angemessener Zeit zur Verfügung gestellt werden können, so kann die Dolmetschleistung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung erbracht werden, es sei denn, die persönliche Anwesenheit des Dolmetschers ist für die Gewährleistung eines fairen Verfahrens erforderlich.“
  * § 56 Abs 3 Satz 1: „Wesentliche Aktenstücke sind die Anordnung und gerichtliche Bewilligung der Festnahme, im Falle des § 171 Abs. 2 die schriftliche Begründung der Kriminalpolizei, der Beschluss auf Verhängung oder Fortsetzung der Untersuchungshaft, die Anklage sowie die Ausfertigung des noch nicht rechtskräftigen Urteils und der noch nicht rechtskräftigen Strafverfügung (§ 491).“
  * § 56 Abs 3 Satz 2: „Diese Aktenstücke sind, soweit nicht nach Abs. 5 oder 6 vorgegangen wird, im Fall des § 171 Abs. 2 durch die Kriminalpolizei, im Übrigen jedoch durch die Staatsanwaltschaft oder im Fall der Verhängung oder Fortsetzung der Untersuchungshaft und im Hauptverfahren (§ 210 Abs. 2) durch das Gericht schriftlich übersetzen zu lassen.“
  * § 56 Abs 4 Satz 1: „Auf Verlangen des Beschuldigten sind ihm weitere konkret zu bezeichnende Aktenstücke schriftlich zu übersetzen, soweit die Erforderlichkeit einer Übersetzung im Sinne des Abs. 1 begründet wird oder offenkundig ist.“
  * § 56 Abs 4 Satz 2: „Die Übersetzung der wesentlichen Aktenstücke (Abs. 3 und 4) kann auf jenen Teil des zu übersetzenden Aktenstückes beschränkt werden, der dafür maßgeblich ist, dass der Beschuldigte weiß, was ihm zur Last gelegt wird.“
  * § 56 Abs 5: „Die schriftliche Übersetzung darf durch mündliche Übersetzung oder, wenn der Beschuldigte durch einen Verteidiger vertreten ist, durch mündliche Zusammenfassung ersetzt werden, soweit eine solche mündliche Übersetzung oder mündliche Zusammenfassung einem fairen Verfahren nicht entgegensteht.“
  * § 56 Abs 6 Satz 1: „Ein Verzicht des Beschuldigten auf schriftliche Übersetzung ist nur zulässig, wenn er zuvor über sein Recht und die Folgen des Verzichts belehrt wurde.“
  * § 56 Abs 6 Satz 2: „Belehrung und Verzicht sind schriftlich festzuhalten (§§ 95 und 96).“
  * § 56 Abs 6 Satz 3: „Für den Verzicht eines festgenommenen Beschuldigten gilt § 57 Abs. 2 letzter Satz.“
  * § 56 Abs 7 Satz 1: „Ist der Beschuldigte gehörlos oder stumm, so ist ein Dolmetscher für die Gebärdensprache beizuziehen, sofern sich der Beschuldigte in dieser verständigen kann.“
  * § 56 Abs 7 Satz 2: „Andernfalls ist zu versuchen, mit dem Beschuldigten schriftlich oder auf andere geeignete Art, in der sich der Beschuldigte verständlich machen kann, zu verkehren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text (§ 56: 84 Treffer, die ersten zehn gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0113612, RS0096876, RS0091039, RS0096552, RS0119259 (zur früheren Zählung: § 56 alt regelte die gemeinsame Führung mehrerer Verfahren, nicht die Übersetzungshilfe).

* **OGH RS0132694** (`ECLI:AT:OGH0002:2019:RS0132694`): »Ein Angeklagter, der die Verfahrenssprache nicht versteht, hat das Recht auf schriftliche Übersetzung des noch nicht rechtskräftigen Urteils und Zustellung derselben gemeinsam mit dem Urteil.«
* **OGH RS0135335** (`ECLI:AT:OGH0002:2025:RS0135335`): »Die Wortfolge "auf Verlangen" in § 56 Abs 2 erster Satz StPO stellt auf das Erfordernis eines vorherigen Herantretens des Beschuldigten an das Gericht (die Staatsanwaltschaft) als Voraussetzung für die Gewährung von kostenloser Übersetzungshilfe für den Kontakt mit dem Verteidiger ab.«
* **OGH RS0132695** (`ECLI:AT:OGH0002:2019:RS0132695`): »Die Belehrung über die dem Angeklagten zustehenden Rechtsmittel gegen ein erstinstanzliches Urteil hat gemäß § 268 letzter Satz StPO grundsätzlich mündlich - im Fall des § 56 Abs 1 StPO samt Übersetzung - im Anschluss an die Urteilsverkündung zu erfolgen. Davon umfasst sind nicht nur die in Bezug auf die Anmeldung, sondern auch auf die Ausführung der in Frage kommenden Rechtsmittel zustehenden Rechte einschließlich der Belehrung über die Fristen, die Formerfordernisse für die Geltendmachung von Nichtigkeitsgründen und über die Beigebung eines Verteidigers nach § 61 Abs 2 StPO.«
* **OLG Linz RL0000250** (`ECLI:AT:OLG0459:2024:RL0000250`, Oberlandesgericht Linz, 7Bs84/24p; Gericht zweiter Instanz, nicht der Oberste Gerichtshof): »Da auch § 56 StPO dem Angeklagten Rechte einräumt, ist die Abweisung der von diesem vor Beginn der Hauptverhandlung beauftragten Übersetzung weiterer Aktenteile eine beschlussmäßige Erledigung, gegen die Beschwerde nach § 87 Abs 1 StPO zusteht.«
* **OLG Linz RL0000173** (`ECLI:AT:OLG0459:2016:RL0000173`, Oberlandesgericht Linz, 8Bs65/16i; Gericht zweiter Instanz, nicht der Oberste Gerichtshof): »Eine vom Vorsitzenden des Schöffensenates zwischen Anklageeinbringung und Beginn der Hauptverhandlung getroffene Entscheidung, entgegen dem darauf abzielenden Antrag des Angeklagten eine Übersetzung von (weiteren) Aktenteilen (derzeit) nicht zu veranlassen, ist eine (bloße) prozessleitende Verfügung (iSd § 35 Abs 2 letzter Halbsatz StPO), gegen die eine Beschwerde nicht zulässig ist.«

## Spannungen

**Rechtsprechung gegeneinander:**

* **Beschwerde gegen die Ablehnung der Übersetzung weiterer Aktenteile vor der Hauptverhandlung (RL0000250 gegen RL0000173):** Das Oberlandesgericht Linz (Geschäftszahlen 7Bs84/24p und 8Bs65/16i) hält die Abweisung der vor Beginn der Hauptverhandlung beauftragten Übersetzung weiterer Aktenteile einmal für eine beschlussmäßige Erledigung, gegen die die Beschwerde nach § 87 Abs 1 zusteht (RL0000250), einmal für eine bloße prozessleitende Verfügung, gegen die keine Beschwerde zulässig ist (RL0000173, Vorsitzender des Schöffensenats zwischen Anklageeinbringung und Beginn der Hauptverhandlung). Beide stammen vom Oberlandesgericht Linz (Zwischeninstanz, nicht vom Obersten Gerichtshof); das Modell rechnet die Frage nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die Verfahrenssprache nicht spricht oder versteht‘ (Abs 1 Satz 1):** Der Satz kann ‚nicht (spricht oder versteht)‘ (weder noch) oder ‚nicht spricht oder nicht versteht‘ bedeuten; das Modell nimmt die weitere Lesart (`dolmetschRecht`: ein Mangel genügt).
* **‚Soweit dies erforderlich ist‘ (Abs 1 Satz 2):** Wertung (Eingabe); gerechnet wird die Rechtsfolge.
* **‚Auf Verlangen‘ (Abs 2 Satz 1):** Nach RS0135335 braucht es vorheriges Herantreten an das Gericht oder die Staatsanwaltschaft, damit die kostenlose Übersetzung für den Kontakt mit dem Verteidiger beansprucht werden kann; das Modell nimmt das als notwendige Bedingung (`dolmetschAnlass`).

## Befunde

* **Anlässe (`dolmetsch_beispiele`):** Beweisaufnahmen mit Teilnahme und Verhandlungen immer; der Kontakt mit dem Verteidiger nur auf Verlangen und bei unmittelbarem Zusammenhang.
* **Aktenstücke (`aktenstuecke_beispiele`):** Festnahmeanordnung und ihre Bewilligung, die Begründung der Kriminalpolizei nach § 171 Abs 2, der Haftbeschluss, die Anklage, das nicht rechtskräftige Urteil und die nicht rechtskräftige Strafverfügung sind wesentlich; im Hauptverfahren übersetzt das Gericht, bei Haftbeschlüssen das Gericht, bei § 171 Abs 2 die Kriminalpolizei, sonst die Staatsanwaltschaft.
* **Urteil (`urteil_beispiele`):** Das Urteil ist samt Zustellung gemeinsam mit dem Urteil zu übersetzen (RS0132694); die Rechtsmittelbelehrung mündlich mit Übersetzung (RS0132695).
* **Verzicht (`verzicht_beispiele`):** Nur nach Belehrung über das Recht und die Folgen; schriftlich festzuhalten.

**Annahmen:** Die Frist ‚angemessen festzusetzen‘ (Abs 1 Satz 2) ist nicht berechenbar und nur als Wertung enthalten.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

* @nicht-modelliert p56/abs6/satz3: Verweis auf § 57 Abs 2 letzter Satz für den Verzicht eines festgenommenen Beschuldigten; § 57 gehört nicht zu diesem Paket.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 56 StPO, OGH RS0132694, RS0135335, RS0132695 | `dolmetsch_beispiele`, `aktenstuecke_beispiele`, `urteil_beispiele`, `verzicht_beispiele`, `bruecke_rechte_verweis`

namespace AustrianLawLean.StPO.Uebersetzungshilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1, 2: Dolmetschleistungen -/

/-- § 56 Abs 1 Satz 1: Ein Beschuldigter, der die Verfahrenssprache nicht spricht oder versteht, hat das Recht auf Dolmetschleistungen (Lesart: ein Mangel genügt, siehe Spannungen).
    * @key p56/abs1/satz1 -/
def dolmetschRecht (sprichtVerfahrenssprache verstehtVerfahrenssprache : Bool) : Ausgang := hinreichend (!sprichtVerfahrenssprache || !verstehtVerfahrenssprache)

/-- § 56 Abs 1 Satz 2: Soweit dies zur Wahrung der Verteidigungsrechte und eines fairen Verfahrens erforderlich ist, hat der Beschuldigte darüber hinaus das Recht auf schriftliche Übersetzung der wesentlichen
    Aktenstücke, die innerhalb einer angemessen festzusetzenden Frist vorzunehmen ist.
    * @key p56/abs1/satz2 -/
def schriftlicheUebersetzungsRecht (dolmetschRechtBesteht : Ausgang) (zurWahrungDerVerteidigungsrechteErforderlich : Wertung) : Ausgang :=
  if dolmetschRechtBesteht = .besteht then vonWertungHinreichend zurWahrungDerVerteidigungsrechteErforderlich else .nichtGeregelt

/-- § 56 Abs 1 Satz 3: Für das Verfahren zur Geltendmachung dieses Rechts gilt § 53 Abs 1 erster Satz sinngemäß: Die Stellen, bei denen das Recht geltend gemacht werden kann, sind jene der Akteneinsicht (`none` im Rechtsmittelverfahren: der Satz nennt dort keine Stelle).
    * @key p56/abs1/satz3 -/
def stellenFuerGeltendmachung (abschnitt : Verfahrensabschnitt) (abschlussberichtErstattet verfahrenZurAusforschung opferVerlangt : Bool) : Option (List Stelle) :=
  Akteneinsicht.stellenFuerEinsicht abschnitt abschlussberichtErstattet verfahrenZurAusforschung opferVerlangt

/-- Ein Anlass für Dolmetschleistungen nach § 56 Abs 2 Satz 1. -/
inductive Dolmetschanlass where
  /-- Beweisaufnahme, an der der Beschuldigte teilnimmt. -/
  | beweisaufnahmeMitTeilnahme
  /-- Verhandlung. -/
  | verhandlung
  /-- Kontakt mit dem Verteidiger: nur auf Verlangen und bei unmittelbarem Zusammenhang mit Beweisaufnahme, Verhandlung, Rechtsmittel oder sonstigem Antrag. -/
  | kontaktMitVerteidiger (verlangt unmittelbarerZusammenhang : Bool)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 56 Abs 2 Satz 1: Dolmetschleistungen sind mündlich zu erbringen und insbesondere für Beweisaufnahmen, an denen der Beschuldigte teilnimmt, für Verhandlungen und auf Verlangen auch für den Kontakt des
    Beschuldigten mit seinem Verteidiger, sofern dieser Kontakt in unmittelbarem Zusammenhang mit einer Beweisaufnahme, einer Verhandlung, der Erhebung eines Rechtsmittels oder einem sonstigen Antrag steht,
    zu gewährleisten (Verlangen und Zusammenhang notwendig, RS0135335).
    * @key p56/abs2/satz1 -/
def dolmetschAnlass : Dolmetschanlass → Ausgang
  | .beweisaufnahmeMitTeilnahme => .besteht
  | .verhandlung => .besteht
  | .kontaktMitVerteidiger verlangt zusammenhang => vonWertungAusloesend (Wertung.ofBool (verlangt && zusammenhang))
  | .sonstiges => .nichtGeregelt

/-- § 56 Abs 2 Satz 2: Wenn Dolmetschleistungen für die Sprache des Beschuldigten am Ort der Vernehmung nicht binnen angemessener Zeit zur Verfügung gestellt werden können, so kann die Dolmetschleistung unter
    Verwendung technischer Einrichtungen zur Wort- und Bildübertragung erbracht werden, es sei denn, die persönliche Anwesenheit des Dolmetschers ist für die Gewährleistung eines fairen Verfahrens erforderlich.
    * @key p56/abs2/satz2 -/
def dolmetschPerVideo (amOrtNichtBinnenAngemessenerZeit persoenlicheAnwesenheitFuerFaireVerfahrenErforderlich : Bool) : Ausgang :=
  if !amOrtNichtBinnenAngemessenerZeit then .nichtGeregelt else if persoenlicheAnwesenheitFuerFaireVerfahrenErforderlich then .ausgeschlossen else .besteht

/-- Beispiele zu Dolmetschleistungen. -/
theorem dolmetsch_beispiele :
    dolmetschRecht false true = .besteht ∧ dolmetschRecht true false = .besteht ∧ dolmetschRecht true true = .nichtGeregelt ∧
    schriftlicheUebersetzungsRecht .besteht .ja = .besteht ∧ schriftlicheUebersetzungsRecht .besteht .nein = .nichtGeregelt ∧
    schriftlicheUebersetzungsRecht .nichtGeregelt .ja = .nichtGeregelt ∧ schriftlicheUebersetzungsRecht .besteht .offen = .offen ∧
    stellenFuerGeltendmachung .ermittlungsverfahren false false false = some [Stelle.staatsanwaltschaft, Stelle.kriminalpolizei] ∧
    dolmetschAnlass .beweisaufnahmeMitTeilnahme = .besteht ∧ dolmetschAnlass .verhandlung = .besteht ∧
    dolmetschAnlass (.kontaktMitVerteidiger true true) = .besteht ∧ dolmetschAnlass (.kontaktMitVerteidiger false true) = .ausgeschlossen ∧
    dolmetschAnlass (.kontaktMitVerteidiger true false) = .ausgeschlossen ∧ dolmetschAnlass .sonstiges = .nichtGeregelt ∧
    dolmetschPerVideo true false = .besteht ∧ dolmetschPerVideo true true = .ausgeschlossen ∧ dolmetschPerVideo false false = .nichtGeregelt := by
  decide

/-! ## Abs 3, 4: Aktenstücke -/

/-- Ein Aktenstück, das nach § 56 Abs 3 wesentlich sein kann. -/
inductive Aktenstueck where
  | anordnungDerFestnahme
  | gerichtlicheBewilligungDerFestnahme
  /-- Im Fall des § 171 Abs 2 die schriftliche Begründung der Kriminalpolizei. -/
  | begruendungKriminalpolizeiParagraph171Abs2
  | beschlussUntersuchungshaft
  | anklage
  | urteilNichtRechtskraeftig
  | strafverfuegungNichtRechtskraeftig
  | sonstiges
  deriving DecidableEq, Repr

/-- § 56 Abs 3 Satz 1: Wesentliche Aktenstücke sind die Anordnung und gerichtliche Bewilligung der Festnahme, im Fall des § 171 Abs 2 die schriftliche Begründung der Kriminalpolizei, der Beschluss auf Verhängung oder
    Fortsetzung der Untersuchungshaft, die Anklage sowie die Ausfertigung des noch nicht rechtskräftigen Urteils und der noch nicht rechtskräftigen Strafverfügung (§ 491).
    * @key p56/abs3/satz1 -/
def istWesentlich : Aktenstueck → Bool
  | .sonstiges => false
  | _ => true

/-- § 56 Abs 3 Satz 2: Diese Aktenstücke sind im Fall des § 171 Abs 2 durch die Kriminalpolizei, im Übrigen jedoch durch die Staatsanwaltschaft oder im Fall der Verhängung oder Fortsetzung der Untersuchungshaft
    und im Hauptverfahren (§ 210 Abs 2) durch das Gericht schriftlich übersetzen zu lassen (soweit nicht nach Abs 5 oder 6 vorgegangen wird); für das Rechtsmittelverfahren sagt der Text nichts.
    * @key p56/abs3/satz2 -/
def uebersetzendeStelle (a : Aktenstueck) (abschnitt : Verfahrensabschnitt) : Option Stelle :=
  if !istWesentlich a then none
  else match abschnitt with
    | .rechtsmittelverfahren => none
    | .hauptverfahren => some Stelle.gericht
    | .ermittlungsverfahren =>
      match a with
      | .begruendungKriminalpolizeiParagraph171Abs2 => some Stelle.kriminalpolizei
      | .beschlussUntersuchungshaft => some Stelle.gericht
      | _ => some Stelle.staatsanwaltschaft

/-- § 56 Abs 4 Satz 1: Auf Verlangen des Beschuldigten sind ihm weitere konkret zu bezeichnende Aktenstücke schriftlich zu übersetzen, soweit die Erforderlichkeit einer Übersetzung im Sinn des Abs 1 begründet wird
    oder offenkundig ist.
    * @key p56/abs4/satz1 -/
def weitereUebersetzung (verlangt konkretBezeichnet erforderlichkeitBegruendetOderOffenkundig : Bool) : Ausgang :=
  hinreichend (verlangt && konkretBezeichnet && erforderlichkeitBegruendetOderOffenkundig)

/-- § 56 Abs 4 Satz 2: Die Übersetzung der wesentlichen Aktenstücke (Abs 3 und 4) kann auf jenen Teil des Aktenstückes beschränkt werden, der dafür maßgeblich ist, dass der Beschuldigte weiß, was ihm zur Last gelegt wird.
    * @key p56/abs4/satz2 -/
def beschraenkungAufMassgeblichenTeil (teilMassgeblichDafuerWasZurLastGelegt : Bool) : Ausgang := hinreichend teilMassgeblichDafuerWasZurLastGelegt

/-- Das Urteil: Der Angeklagte, der die Verfahrenssprache nicht versteht, hat das Recht auf schriftliche Übersetzung des noch nicht rechtskräftigen Urteils und Zustellung derselben gemeinsam mit dem Urteil (RS0132694).
    * Rechtsprechung zu § 56 Abs 3. -/
def urteilsuebersetzungGemeinsam (verstehtVerfahrenssprache : Bool) : Ausgang := hinreichend (!verstehtVerfahrenssprache)

/-- Die Rechtsmittelbelehrung hat grundsätzlich mündlich, im Fall des § 56 Abs 1 samt Übersetzung, im Anschluss an die Urteilsverkündung zu erfolgen (§ 268 letzter Satz, RS0132695); besteht das Recht auf
    Dolmetschleistungen, ist sie zu übersetzen.
    * Rechtsprechung zu § 56 Abs 1. -/
def belehrungUebersetzt (dolmetschRechtBesteht : Ausgang) : Ausgang :=
  match dolmetschRechtBesteht with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Beispiele zu den Aktenstücken. -/
theorem aktenstuecke_beispiele :
    istWesentlich .anklage = true ∧ istWesentlich .sonstiges = false ∧
    uebersetzendeStelle .begruendungKriminalpolizeiParagraph171Abs2 .ermittlungsverfahren = some Stelle.kriminalpolizei ∧
    uebersetzendeStelle .beschlussUntersuchungshaft .ermittlungsverfahren = some Stelle.gericht ∧
    uebersetzendeStelle .anklage .ermittlungsverfahren = some Stelle.staatsanwaltschaft ∧
    uebersetzendeStelle .anklage .hauptverfahren = some Stelle.gericht ∧
    uebersetzendeStelle .urteilNichtRechtskraeftig .hauptverfahren = some Stelle.gericht ∧
    uebersetzendeStelle .anklage .rechtsmittelverfahren = none ∧ uebersetzendeStelle .sonstiges .hauptverfahren = none ∧
    weitereUebersetzung true true true = .besteht ∧ weitereUebersetzung true false true = .nichtGeregelt ∧ weitereUebersetzung false true true = .nichtGeregelt ∧
    weitereUebersetzung true true false = .nichtGeregelt ∧
    beschraenkungAufMassgeblichenTeil true = .besteht ∧ beschraenkungAufMassgeblichenTeil false = .nichtGeregelt := by
  decide

/-- Beispiele zum Urteil und zur Belehrung. -/
theorem urteil_beispiele :
    urteilsuebersetzungGemeinsam false = .besteht ∧ urteilsuebersetzungGemeinsam true = .nichtGeregelt ∧
    belehrungUebersetzt .besteht = .besteht ∧ belehrungUebersetzt .nichtGeregelt = .nichtGeregelt ∧ belehrungUebersetzt .offen = .offen := by
  decide

/-! ## Abs 5 bis 7: Ersatz, Verzicht, Gehörlose -/

/-- Wodurch die schriftliche Übersetzung ersetzt werden soll. -/
inductive Ersatz where
  | muendlicheUebersetzung
  /-- Nur, wenn der Beschuldigte durch einen Verteidiger vertreten ist. -/
  | muendlicheZusammenfassung
  deriving DecidableEq, Repr

/-- § 56 Abs 5: Die schriftliche Übersetzung darf durch mündliche Übersetzung oder, wenn der Beschuldigte durch einen Verteidiger vertreten ist, durch mündliche Zusammenfassung ersetzt werden, soweit eine solche
    mündliche Übersetzung oder Zusammenfassung einem fairen Verfahren nicht entgegensteht.
    * @key p56/abs5 -/
def ersetzungZulaessig (e : Ersatz) (durchVerteidigerVertreten : Bool) (stehtFairemVerfahrenEntgegen : Wertung) : Ausgang :=
  match e with
  | .muendlicheUebersetzung => vonWertungAusloesend (Wertung.nicht stehtFairemVerfahrenEntgegen)
  | .muendlicheZusammenfassung => if durchVerteidigerVertreten then vonWertungAusloesend (Wertung.nicht stehtFairemVerfahrenEntgegen) else .ausgeschlossen

/-- § 56 Abs 6 Satz 1: Ein Verzicht des Beschuldigten auf schriftliche Übersetzung ist nur zulässig, wenn er zuvor über sein Recht und die Folgen des Verzichts belehrt wurde (notwendige Bedingung).
    * @key p56/abs6/satz1 -/
def verzichtZulaessig (zuvorBelehrtUeberRechtUndFolgen : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool zuvorBelehrtUeberRechtUndFolgen)

/-- § 56 Abs 6 Satz 2: Belehrung und Verzicht sind schriftlich festzuhalten (§§ 95 und 96).
    * @key p56/abs6/satz2 -/
def schriftlichFestzuhalten (belehrungErteilt verzichtErklaert : Bool) : Ausgang := hinreichend (belehrungErteilt || verzichtErklaert)

/-- Wie mit dem Beschuldigten zu verkehren ist (§ 56 Abs 7). -/
inductive Verstaendigung where
  | gebaerdensprachdolmetscher
  | schriftlichOderAndereGeeigneteArt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 56 Abs 7: Ist der Beschuldigte gehörlos oder stumm, so ist ein Dolmetscher für die Gebärdensprache beizuziehen, sofern sich der Beschuldigte in dieser verständigen kann (Satz 1); andernfalls ist zu versuchen,
    mit ihm schriftlich oder auf andere geeignete Art zu verkehren, in der er sich verständlich machen kann (Satz 2).
    * @key p56/abs7/satz1
    * @key p56/abs7/satz2 -/
def verstaendigungMitGehoerlosenOderStummen (gehoerlosOderStumm kannSichInGebaerdenspracheVerstaendigen : Bool) : Verstaendigung :=
  if !gehoerlosOderStumm then .nichtGeregelt else if kannSichInGebaerdenspracheVerstaendigen then .gebaerdensprachdolmetscher else .schriftlichOderAndereGeeigneteArt

/-- Beispiele zu Ersatz, Verzicht und Verständigung. -/
theorem verzicht_beispiele :
    ersetzungZulaessig .muendlicheUebersetzung false .nein = .besteht ∧ ersetzungZulaessig .muendlicheUebersetzung false .ja = .ausgeschlossen ∧
    ersetzungZulaessig .muendlicheZusammenfassung true .nein = .besteht ∧ ersetzungZulaessig .muendlicheZusammenfassung false .nein = .ausgeschlossen ∧
    ersetzungZulaessig .muendlicheZusammenfassung true .offen = .offen ∧
    verzichtZulaessig true = .nichtGeregelt ∧ verzichtZulaessig false = .ausgeschlossen ∧
    schriftlichFestzuhalten true false = .besteht ∧ schriftlichFestzuhalten false true = .besteht ∧ schriftlichFestzuhalten false false = .nichtGeregelt ∧
    verstaendigungMitGehoerlosenOderStummen true true = .gebaerdensprachdolmetscher ∧ verstaendigungMitGehoerlosenOderStummen true false = .schriftlichOderAndereGeeigneteArt ∧
    verstaendigungMitGehoerlosenOderStummen false true = .nichtGeregelt := by
  decide

/-- Die Paragraphen, die dieses Modul für die Übersetzungshilfe rechnet. -/
def uebersetzungshilfeParagraphen : List Nat := [56]

/-- Brücke: Der Verweis aus § 49 Abs 1 Z 12 (`StPO.Rechte.Beschuldigtenrecht.verweis`) deckt genau den Paragraphen dieses Moduls ab. -/
theorem bruecke_rechte_verweis : Rechte.Beschuldigtenrecht.verweis .uebersetzungshilfe = uebersetzungshilfeParagraphen := by
  decide

/-- Proben zu den Stellen der Geltendmachung: wie bei der Akteneinsicht, das Gericht nur bei Ausforschungsverfahren auf Verlangen des Opfers. -/
theorem geltendmachung_proben :
    stellenFuerGeltendmachung .ermittlungsverfahren true true true = some [Stelle.staatsanwaltschaft, Stelle.gericht] ∧
    stellenFuerGeltendmachung .ermittlungsverfahren true true false = some [Stelle.staatsanwaltschaft] ∧
    stellenFuerGeltendmachung .ermittlungsverfahren true false true = some [Stelle.staatsanwaltschaft] ∧
    stellenFuerGeltendmachung .hauptverfahren false false false = some [Stelle.gericht] ∧
    stellenFuerGeltendmachung .rechtsmittelverfahren false false false = none := by
  decide

end AustrianLawLean.StPO.Uebersetzungshilfe
