import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Akte des Bundespräsidenten, Ernennung der Bundesregierung, Fortführung der Verwaltung, Angelobung (Art 67, 67a, 70, 71, 72 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 67 (`NOR12002741`), Art. 67a (`NOR40260255`), Art. 70 (`NOR40180896`), Art. 71 (`NOR40045791`), Art. 72 (`NOR40045792`).

Das Modul erfasst die Formvoraussetzungen der Akte des Bundespräsidenten (Vorschlag der Bundesregierung oder des Bundeskanzlers und Gegenzeichnung, Art 67), die Ernennung der Mitglieder der Bundesregierung (Art 70), die Fortführung der Verwaltung nach dem Ausscheiden (Art 71), die Angelobung und die Verantwortlichkeit (Art 72) sowie die Vorstellung des Bundeskanzlers und der Bundesminister vor dem Nationalrat (Art 70 Abs 3, Frist von sieben Tagen). Die Bundesregierung als Kollegialorgan steht in `BVG.Bundesregierung`.

Zitate:
* **Art. 67 B-VG:**
  * Art 67 Abs 1 Satz 1: „Alle Akte des Bundespräsidenten erfolgen, soweit nicht verfassungsmäßig anderes bestimmt ist, auf Vorschlag der Bundesregierung oder des von ihr ermächtigten Bundesministers.“
  * Art 67 Abs 1 Satz 2: „Inwieweit die Bundesregierung oder der zuständige Bundesminister hiebei selbst an Vorschläge anderer Stellen gebunden ist, bestimmt das Gesetz.“
  * Art 67 Abs 2: „Alle Akte des Bundespräsidenten bedürfen, soweit nicht verfassungsgesetzlich anderes bestimmt ist, zu ihrer Gültigkeit der Gegenzeichnung des Bundeskanzlers oder der zuständigen Bundesminister.“
* **Art. 67a B-VG:**
  * Art 67a Abs 1 Satz 1: „Zur Unterstützung des Bundespräsidenten bei der Besorgung seiner Amtsgeschäfte ist die Präsidentschaftskanzlei berufen, die dem Bundespräsidenten untersteht.“
  * Art 67a Abs 1 Satz 2: „Das Nähere über den Geschäftsgang in der Präsidentschaftskanzlei kann durch eine vom Bundespräsidenten zu erlassende Geschäftsordnung geregelt werden.“
  * Art 67a Abs 2: „Art. 67 gilt nicht für die Erlassung der Geschäftsordnung der Präsidentschaftskanzlei, für die Ernennung von Bediensteten der Präsidentschaftskanzlei und die Verleihung von Amtstiteln an diese sowie für Akte des Bundespräsidenten in Ausübung der Diensthoheit diesen gegenüber.“
  * Art 67a Abs 3: „In den Angelegenheiten gemäß Art. 22a Abs. 1 und 2 betreffend Informationen aus dem Wirkungsbereich des Bundespräsidenten ist die Präsidentschaftskanzlei zuständig.“
* **Art. 70 B-VG:**
  * Art 70 Abs 1 Satz 1: „Der Bundeskanzler und auf seinen Vorschlag die übrigen Mitglieder der Bundesregierung werden vom Bundespräsidenten ernannt.“
  * Art 70 Abs 1 Satz 2: „Zur Entlassung des Bundeskanzlers oder der gesamten Bundesregierung ist ein Vorschlag nicht erforderlich; die Entlassung einzelner Mitglieder der Bundesregierung erfolgt auf Vorschlag des Bundeskanzlers.“
  * Art 70 Abs 1 Satz 3: „Die Gegenzeichnung erfolgt, wenn es sich um die Ernennung des Bundeskanzlers oder der gesamten Bundesregierung handelt, durch den neubestellten Bundeskanzler; die Entlassung bedarf keiner Gegenzeichnung.“
  * Art 70 Abs 2: „Die Mitglieder der Bundesregierung müssen nicht dem Nationalrat angehören, aber zum Nationalrat wählbar sein.“
  * Art 70 Abs 3: „Wird vom Bundespräsidenten eine neue Bundesregierung zu einer Zeit bestellt, in welcher der Nationalrat nicht tagt, so hat er den Nationalrat zum Zweck der Vorstellung der neuen Bundesregierung zu einer außerordentlichen Tagung (Art. 28 Abs. 2) einzuberufen, und zwar so, dass der Nationalrat binnen einer Woche zusammentritt.“
* **Art. 71 B-VG:**
  * Art 71 Satz 1: „Ist die Bundesregierung aus dem Amt geschieden, hat der Bundespräsident bis zur Bildung der neuen Bundesregierung Mitglieder der scheidenden Bundesregierung mit der Fortführung der Verwaltung und einen von ihnen mit dem Vorsitz in der einstweiligen Bundesregierung zu betrauen.“
  * Art 71 Satz 2: „Mit der Fortführung der Verwaltung kann auch ein dem ausgeschiedenen Bundesminister beigegebener Staatssekretär oder ein leitender Beamter des betreffenden Bundesministeriums betraut werden.“
  * Art 71 Satz 3: „Diese Bestimmung gilt sinngemäß, wenn einzelne Mitglieder aus der Bundesregierung ausgeschieden sind.“
  * Art 71 Satz 4: „Der mit der Fortführung der Verwaltung Beauftragte trägt die gleiche Verantwortung wie ein Bundesminister (Art. 76).“
* **Art. 72 B-VG:**
  * Art 72 Abs 1 Satz 1: „Die Mitglieder der Bundesregierung werden vor Antritt ihres Amtes vom Bundespräsidenten angelobt.“
  * Art 72 Abs 1 Satz 2: „Die Beifügung einer religiösen Beteuerung ist zulässig.“
  * Art 72 Abs 2: „Die Bestallungsurkunden des Bundeskanzlers, des Vizekanzlers und der übrigen Bundesminister werden vom Bundespräsidenten mit dem Tag der Angelobung ausgefertigt und vom neubestellten Bundeskanzler gegengezeichnet.“
  * Art 72 Abs 3: „Diese Bestimmungen sind auch auf die Fälle des Art. 71 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: Art. 67, 67a, 70, 71 und 72 je 0 Treffer (heißt nur: unter dieser Norm ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine als Spannung geführt. Wortlautfragen:
* Art 70 Abs 3 „binnen einer Woche“: Wann die Woche beginnt, sagt der Text nicht; das Modell nimmt die Einberufung als Beginn, zählt sie nicht mit und lässt den siebten Tag danach noch gelten (`Regierungsbildung.zusammentrittFristgerecht`, `Regierungsbildung.zusammentritt_grenze`).
* Art 70 Abs 1 Satz 1: Für die Ernennung des Bundeskanzlers und der gesamten Bundesregierung nennt der Text keinen Vorschlag, Art 67 Abs 1 Satz 1 verlangt aber den der Bundesregierung, die es dabei nicht gibt; das Modell sagt `offen` (`Regierungsbildung.Vorschlag.keinVorschlagGenannt`).
* Art 72 Abs 1: Ob die Angelobung am Tag des Antritts noch vor dem Antritt liegt, sagt der Text nicht; das Modell lässt es zu (`Regierungsbildung.angelobungVorAntritt`).
* Art 71: Der Text nennt für die einstweilige Bundesregierung keine Dauer; das Modell prüft nur die Betrauung (`Regierungsbildung.betrauungMoeglich`).

## Befunde

* **Form der Akte (`Regierungsbildung.vorschlagFuer`, `Regierungsbildung.gegenzeichnungFuer`, `Regierungsbildung.formvoraussetzungen`, `Regierungsbildung.formvoraussetzungen_faelle`, `Regierungsbildung.entlassung_ohne_gegenzeichnung`, `Regierungsbildung.ernennung_neubestellter`):** Alle Akte brauchen den Vorschlag der Bundesregierung oder des ermächtigten Bundesministers und die Gegenzeichnung, soweit nicht anderes bestimmt ist; die Ernennung eines Mitglieds geschieht auf Vorschlag des Bundeskanzlers, die Entlassung des Bundeskanzlers oder der Regierung ohne Vorschlag, die Entlassung ohne Gegenzeichnung; für drei Akte der Präsidentschaftskanzlei gilt Art 67 nicht; fehlt eine verlangte Form, ist das Ergebnis `nein`, fehlt nur der im Text nicht genannte Vorschlag, `offen`.
* **Wählbarkeit und Vorstellung (`Regierungsbildung.ernennbar`, `Regierungsbildung.ernennbar_zugehoerigkeit_unerheblich`, `Regierungsbildung.vorstellungFristTage`, `Regierungsbildung.vorstellungEinzuberufen`, `Regierungsbildung.zusammentrittFristgerecht`, `Regierungsbildung.zusammentritt_grenze`, `Regierungsbildung.vorstellung_faelle`, `Regierungsbildung.zuordnung_faelle`):** Ernennbar ist, wer zum Nationalrat wählbar ist, gleich ob er ihm angehört; tagt der Nationalrat nicht, ist er zur Vorstellung einzuberufen; er hat binnen sieben Tagen zusammenzutreten.
* **Fortführung der Verwaltung (`Regierungsbildung.betrauungMoeglich`, `Regierungsbildung.vorsitzMoeglich`, `Regierungsbildung.betrauung_faelle`, `Regierungsbildung.ministerVerantwortung`, `Regierungsbildung.beauftragter_wie_bundesminister`):** Mitglieder der scheidenden Regierung können betraut werden, beigegebene Staatssekretäre und leitende Beamte des Ministeriums gleichfalls; über andere sagt der Text nichts; der Vorsitz in der einstweiligen Bundesregierung bei Ausscheiden der gesamten Regierung; der Beauftragte trägt die Verantwortung eines Bundesministers.
* **Angelobung (`Regierungsbildung.angelobungVorAntritt`, `Regierungsbildung.angelobung_faelle`, `Regierungsbildung.beteuerung_unerheblich`, `Regierungsbildung.bestallungsurkundeRichtig`, `Regierungsbildung.bestallungsurkunde_faelle`):** Die Angelobung geht dem Amtsantritt voraus; eine religiöse Beteuerung ändert nichts; die Bestallungsurkunde trägt den Tag der Angelobung und die Gegenzeichnung des neubestellten Bundeskanzlers.

**Annahmen:** (1) Die Frist des Art 70 Abs 3 beginnt mit der Einberufung. (2) Angelobung am Tag des Antritts liegt vor dem Antritt. (3) Wertungen sind `Wertung`; wo der Text schweigt, `offen`.

**Mutationstest:** 62 Mutanten, 61 gültig, 61 getötet. Die Sätze `Regierungsbildung.ernennbar_zugehoerigkeit_unerheblich` und `Regierungsbildung.beteuerung_unerheblich` halten fest, dass ein Parameter nicht gelesen wird (Dokumentation des Textes, Beweis `rfl`); die Wirkung auf das Ergebnis prüfen `Regierungsbildung.zuordnung_faelle` und `Regierungsbildung.angelobung_faelle`, ein Mutant, der den Parameter liest, bricht beide Sätze.

## Nicht modelliert

* @nicht-modelliert art67/abs1/satz2: Verweis an das einfache Gesetz, inwieweit die Bundesregierung an Vorschläge anderer Stellen gebunden ist; der Gehalt liegt im Gesetz, nicht im B-VG.
* @nicht-modelliert art67a/abs1: Einrichtung der Präsidentschaftskanzlei und Ermächtigung zur Geschäftsordnung: Organisationsnorm ohne Voraussetzung, Frist oder Ausnahme.
* @nicht-modelliert art67a/abs3: Zuständigkeitszuweisung an die Präsidentschaftskanzlei für Informationen nach Art 22a Abs 1 und 2 ohne eigene Voraussetzung; Art 22a steht in einem anderen Paket.
* Das Verfahren der Vorstellung im Nationalrat im Einzelnen (Geschäftsordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 67, 67a, 70 bis 72 B-VG: Vorschlag und Gegenzeichnung, Ernennung, Vorstellung binnen sieben Tagen, Fortführung der Verwaltung, Angelobung | `formvoraussetzungen_faelle`, `zusammentritt_grenze`, `betrauung_faelle`, `angelobung_faelle`

namespace AustrianLawLean.BVG.Regierungsbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ### Art 67 und 67a: Akte des Bundespräsidenten -/

/-- Die Akte des Bundespräsidenten, die dieses Modul unterscheidet. -/
inductive Akt where
  /-- Ein Akt ohne besondere Regel (Art 67 Abs 1 und 2 gelten). -/
  | allgemein
  /-- Die Erlassung der Geschäftsordnung der Präsidentschaftskanzlei (Art 67a Abs 2). -/
  | geschaeftsordnungPraesidentschaftskanzlei
  /-- Die Ernennung von Bediensteten der Präsidentschaftskanzlei und die Verleihung von Amtstiteln an diese (Art 67a Abs 2). -/
  | ernennungBedienstetePraesidentschaftskanzlei
  /-- Ein Akt in Ausübung der Diensthoheit gegenüber den Bediensteten der Präsidentschaftskanzlei (Art 67a Abs 2). -/
  | diensthoheitPraesidentschaftskanzlei
  /-- Die Ernennung des Bundeskanzlers (Art 70 Abs 1 Satz 1). -/
  | ernennungBundeskanzler
  /-- Die Ernennung der gesamten Bundesregierung (Art 70 Abs 1 Satz 3). -/
  | ernennungGesamtregierung
  /-- Die Ernennung eines übrigen Mitglieds der Bundesregierung (Art 70 Abs 1 Satz 1). -/
  | ernennungMitglied
  /-- Die Entlassung des Bundeskanzlers (Art 70 Abs 1 Satz 2). -/
  | entlassungBundeskanzler
  /-- Die Entlassung der gesamten Bundesregierung (Art 70 Abs 1 Satz 2). -/
  | entlassungGesamtregierung
  /-- Die Entlassung eines einzelnen Mitglieds der Bundesregierung (Art 70 Abs 1 Satz 2). -/
  | entlassungMitglied
  deriving DecidableEq, Repr

/-- Von wem der Vorschlag kommt. -/
inductive Vorschlag where
  /-- Die Bundesregierung oder der von ihr ermächtigte Bundesminister (Art 67 Abs 1 Satz 1). -/
  | bundesregierungOderMinister
  /-- Der Bundeskanzler (Art 70 Abs 1). -/
  | bundeskanzler
  /-- Ein Vorschlag ist nicht erforderlich (Art 70 Abs 1 Satz 2). -/
  | nichtErforderlich
  /-- Art 67 gilt nicht (Art 67a Abs 2). -/
  | entfaellt
  /-- Der Text nennt keinen Vorschlag: Art 70 Abs 1 Satz 1 nennt für die Ernennung des Bundeskanzlers und der gesamten Bundesregierung keinen, Art 67 Abs 1 Satz 1 verlangt den
      Vorschlag der Bundesregierung, die es dabei nicht gibt. -/
  | keinVorschlagGenannt
  deriving DecidableEq, Repr

/-- Wer gegenzeichnet. -/
inductive Gegenzeichnung where
  /-- Der Bundeskanzler oder die zuständigen Bundesminister (Art 67 Abs 2). -/
  | bundeskanzlerOderMinister
  /-- Der neubestellte Bundeskanzler (Art 70 Abs 1 Satz 3). -/
  | neubestellterBundeskanzler
  /-- Keine Gegenzeichnung (Art 70 Abs 1 Satz 3: die Entlassung). -/
  | nichtErforderlich
  /-- Art 67 gilt nicht (Art 67a Abs 2). -/
  | entfaellt
  deriving DecidableEq, Repr

/-- Art 67 Abs 1 Satz 1, Art 67a Abs 2 und Art 70 Abs 1: Der Vorschlag zum Akt. Alle Akte erfolgen auf Vorschlag der Bundesregierung oder des ermächtigten Bundesministers, soweit nicht
    verfassungsmäßig anderes bestimmt ist. Die Ernennung eines Mitglieds erfolgt auf Vorschlag des Bundeskanzlers, ebenso die Entlassung eines einzelnen Mitglieds; die Entlassung des Bundeskanzlers oder der
    gesamten Bundesregierung braucht keinen Vorschlag; Art 67 gilt nicht für die drei Akte der Präsidentschaftskanzlei (Art 67a Abs 2).
    @key art67/abs1/satz1
    @key art67a/abs2
    @key art70/abs1/satz1
    @key art70/abs1/satz2 -/
def vorschlagFuer : Akt → Vorschlag
  | .allgemein => .bundesregierungOderMinister
  | .geschaeftsordnungPraesidentschaftskanzlei | .ernennungBedienstetePraesidentschaftskanzlei | .diensthoheitPraesidentschaftskanzlei => .entfaellt
  | .ernennungBundeskanzler | .ernennungGesamtregierung => .keinVorschlagGenannt
  | .ernennungMitglied | .entlassungMitglied => .bundeskanzler
  | .entlassungBundeskanzler | .entlassungGesamtregierung => .nichtErforderlich

/-- Art 67 Abs 2, Art 67a Abs 2 und Art 70 Abs 1 Satz 3: Die Gegenzeichnung zum Akt. Alle Akte bedürfen zur Gültigkeit der Gegenzeichnung des Bundeskanzlers oder der zuständigen Bundesminister, soweit nicht
    verfassungsgesetzlich anderes bestimmt ist. Die Ernennung des Bundeskanzlers oder der gesamten Bundesregierung zeichnet der neubestellte Bundeskanzler gegen; die Entlassung bedarf keiner Gegenzeichnung;
    Art 67 gilt nicht für die drei Akte der Präsidentschaftskanzlei.
    @key art67/abs2
    @key art67a/abs2
    @key art70/abs1/satz3 -/
def gegenzeichnungFuer : Akt → Gegenzeichnung
  | .allgemein | .ernennungMitglied => .bundeskanzlerOderMinister
  | .geschaeftsordnungPraesidentschaftskanzlei | .ernennungBedienstetePraesidentschaftskanzlei | .diensthoheitPraesidentschaftskanzlei => .entfaellt
  | .ernennungBundeskanzler | .ernennungGesamtregierung => .neubestellterBundeskanzler
  | .entlassungBundeskanzler | .entlassungGesamtregierung | .entlassungMitglied => .nichtErforderlich

/-- Sind die Formvoraussetzungen des Aktes erfüllt? `nein`: ein verlangter Vorschlag oder eine verlangte Gegenzeichnung fehlt (Gültigkeit der Gegenzeichnung: Art 67 Abs 2); `offen`: Der Text
    nennt für die Ernennung des Bundeskanzlers oder der gesamten Bundesregierung keinen Vorschlag, die Gegenzeichnung liegt aber vor; `ja`: alles Verlangte liegt vor. Ob der Akt sonst gültig ist, sagt das
    Ergebnis nicht. Feststehend schlägt offen: Fehlt die Gegenzeichnung, ist das Ergebnis `nein`, auch wenn der Vorschlag offen wäre.
    @key art67/abs1/satz1
    @key art67/abs2 -/
def formvoraussetzungen (a : Akt) (vorschlagLiegtVor gegenzeichnungLiegtVor : Bool) : Wertung :=
  let vorschlagFehlt := (vorschlagFuer a == .bundesregierungOderMinister || vorschlagFuer a == .bundeskanzler) && !vorschlagLiegtVor
  let gegenzeichnungFehlt := (gegenzeichnungFuer a == .bundeskanzlerOderMinister || gegenzeichnungFuer a == .neubestellterBundeskanzler) && !gegenzeichnungLiegtVor
  if vorschlagFehlt || gegenzeichnungFehlt then nein
  else if vorschlagFuer a == .keinVorschlagGenannt then offen
  else ja

/-- Grenzfälle: Der allgemeine Akt braucht beides; die Ernennung der Gesamtregierung braucht die Gegenzeichnung des neubestellten Bundeskanzlers, nennt aber keinen Vorschlag (`offen`); die Entlassung
    des Bundeskanzlers braucht weder Vorschlag noch Gegenzeichnung; die Entlassung eines einzelnen Mitglieds braucht den Vorschlag des Bundeskanzlers, aber keine Gegenzeichnung; die Akte der
    Präsidentschaftskanzlei brauchen nichts. -/
theorem formvoraussetzungen_faelle :
    formvoraussetzungen .allgemein true true = ja ∧ formvoraussetzungen .allgemein false true = nein ∧ formvoraussetzungen .allgemein true false = nein ∧
    formvoraussetzungen .ernennungGesamtregierung false true = offen ∧ formvoraussetzungen .ernennungGesamtregierung false false = nein ∧
    formvoraussetzungen .ernennungBundeskanzler true true = offen ∧
    formvoraussetzungen .entlassungBundeskanzler false false = ja ∧ formvoraussetzungen .entlassungGesamtregierung false false = ja ∧
    formvoraussetzungen .entlassungMitglied false false = nein ∧ formvoraussetzungen .entlassungMitglied true false = ja ∧
    formvoraussetzungen .ernennungMitglied true false = nein ∧ formvoraussetzungen .ernennungMitglied true true = ja ∧
    formvoraussetzungen .geschaeftsordnungPraesidentschaftskanzlei false false = ja ∧
    formvoraussetzungen .ernennungBedienstetePraesidentschaftskanzlei false false = ja ∧
    formvoraussetzungen .diensthoheitPraesidentschaftskanzlei false false = ja := by decide

/-- Die Entlassung bedarf nie einer Gegenzeichnung (Art 70 Abs 1 Satz 3), gleich wen sie trifft. -/
theorem entlassung_ohne_gegenzeichnung :
    gegenzeichnungFuer .entlassungBundeskanzler = .nichtErforderlich ∧ gegenzeichnungFuer .entlassungGesamtregierung = .nichtErforderlich ∧
    gegenzeichnungFuer .entlassungMitglied = .nichtErforderlich ∧ gegenzeichnungFuer .ernennungMitglied = .bundeskanzlerOderMinister := by decide

/-- Die Ernennung der Gesamtregierung und des Bundeskanzlers zeichnet nicht der Bundeskanzler gegen, der das Amt schon hat, sondern der neubestellte. -/
theorem ernennung_neubestellter :
    gegenzeichnungFuer .ernennungBundeskanzler = .neubestellterBundeskanzler ∧ gegenzeichnungFuer .ernennungGesamtregierung = .neubestellterBundeskanzler := by decide

/-! ### Art 70 Abs 2 und 3: Wählbarkeit, Vorstellung -/

/-- Art 70 Abs 2: Die Mitglieder der Bundesregierung müssen nicht dem Nationalrat angehören, aber zum Nationalrat wählbar sein. Die Zugehörigkeit ist unerheblich.
    @key art70/abs2 -/
def ernennbar (_gehoertDemNationalratAn waehlbarZumNationalrat : Bool) : Bool := waehlbarZumNationalrat

/-- Die Zugehörigkeit zum Nationalrat ändert nichts; die Wählbarkeit entscheidet. Dokumentation des Textes (Beweis `rfl`, der Parameter wird nicht gelesen); die Wirkung prüft `Regierungsbildung.zuordnung_faelle`. -/
theorem ernennbar_zugehoerigkeit_unerheblich (w : Bool) : ernennbar true w = ernennbar false w := rfl

/-- Die Frist von einer Woche (sieben Tage). -/
def vorstellungFristTage : Nat := 7

/-- Art 70 Abs 3: Wird eine neue Bundesregierung zu einer Zeit bestellt, in der der Nationalrat nicht tagt, hat der Bundespräsident ihn zu einer außerordentlichen Tagung zur Vorstellung
    der neuen Bundesregierung einzuberufen (`some true`); tagt er, gilt die Pflicht nicht (`none`).
    @key art70/abs3 -/
def vorstellungEinzuberufen (nationalratTagt : Bool) : Option Bool :=
  if nationalratTagt then none else some true

/-- Art 70 Abs 3: Der Nationalrat tritt binnen einer Woche zusammen: spätestens am siebten Tag nach der Einberufung (der Tag der Einberufung zählt nicht mit; das Beginn der Frist nennt der Text nicht, das Modell
    nimmt die Einberufung, `Annahmen`).
    @key art70/abs3 -/
def zusammentrittFristgerecht (einberufung zusammentritt : Datum) : Bool :=
  Datum.le einberufung zusammentritt && Datum.le zusammentritt (Datum.plusTage einberufung vorstellungFristTage)

/-- Einberufung am 25. November 2027: Zusammentritt am selben Tag, am 2. Dezember (siebter Tag) noch rechtzeitig, am 3. Dezember nicht mehr; vor der Einberufung ist ein Zusammentritt kein Zusammentritt auf diese
    Einberufung. -/
theorem zusammentritt_grenze :
    zusammentrittFristgerecht ⟨2027, 11, 25⟩ ⟨2027, 11, 25⟩ = true ∧ zusammentrittFristgerecht ⟨2027, 11, 25⟩ ⟨2027, 12, 2⟩ = true ∧
    zusammentrittFristgerecht ⟨2027, 11, 25⟩ ⟨2027, 12, 3⟩ = false ∧ zusammentrittFristgerecht ⟨2027, 11, 25⟩ ⟨2027, 11, 24⟩ = false ∧
    zusammentrittFristgerecht ⟨2027, 12, 28⟩ ⟨2028, 1, 4⟩ = true ∧ zusammentrittFristgerecht ⟨2027, 12, 28⟩ ⟨2028, 1, 5⟩ = false := by decide +kernel

/-- Die Pflicht zur Einberufung besteht nur, wenn der Nationalrat nicht tagt. -/
theorem vorstellung_faelle : vorstellungEinzuberufen false = some true ∧ vorstellungEinzuberufen true = none := by decide

/-! ### Art 71 und 72: Fortführung der Verwaltung, Angelobung -/

/-- Wer mit der Fortführung der Verwaltung in Betracht kommt (Art 71). -/
inductive Kandidat where
  /-- Ein Mitglied der scheidenden Bundesregierung (Satz 1). -/
  | mitgliedDerScheidendenRegierung
  /-- Ein dem ausgeschiedenen Bundesminister beigegebener Staatssekretär (Satz 2). -/
  | beigegebenerStaatssekretaer
  /-- Ein leitender Beamter des betreffenden Bundesministeriums (Satz 2). -/
  | leitenderBeamter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist die Betrauung mit der Fortführung der Verwaltung nach Art 71 möglich? Mitglieder der scheidenden Bundesregierung: `ja` (Satz 1); ein beigegebener Staatssekretär oder ein leitender Beamter:
    `ja`, wenn er zum ausgeschiedenen Bundesminister oder zum betreffenden Ministerium gehört (Satz 2), sonst `offen`; jemand anderer: `offen`. Satz 3 gilt dasselbe sinngemäß, wenn einzelne
    Mitglieder ausgeschieden sind.
    @key art71/t1/satz1
    @key art71/t1/satz2
    @key art71/t1/satz3 -/
def betrauungMoeglich (k : Kandidat) (gehoertZumAusgeschiedenenMinisterOderMinisterium : Bool) : Wertung :=
  match k with
  | .mitgliedDerScheidendenRegierung => ja
  | .beigegebenerStaatssekretaer | .leitenderBeamter => if gehoertZumAusgeschiedenenMinisterOderMinisterium then ja else offen
  | .sonstiger => offen

/-- Das Ausscheiden der Regierung. -/
inductive Ausscheiden where
  /-- Die gesamte Bundesregierung ist aus dem Amt geschieden. -/
  | gesamteRegierung
  /-- Einzelne Mitglieder sind ausgeschieden. -/
  | einzelneMitglieder
  deriving DecidableEq, Repr

/-- Art 71 Satz 1: Einen der Mitglieder der scheidenden Bundesregierung betraut der Bundespräsident mit dem Vorsitz in der einstweiligen Bundesregierung (`ja`); für andere Kandidaten und beim Ausscheiden
    nur einzelner Mitglieder (keine einstweilige Bundesregierung) sagt der Text nichts (`offen`).
    @key art71/t1/satz1
    @key art71/t1/satz3 -/
def vorsitzMoeglich (a : Ausscheiden) (k : Kandidat) : Wertung :=
  match a, k with
  | .gesamteRegierung, .mitgliedDerScheidendenRegierung => ja
  | _, _ => offen

/-- Grenzfälle der Betrauung und des Vorsitzes. -/
theorem betrauung_faelle :
    betrauungMoeglich .mitgliedDerScheidendenRegierung false = ja ∧ betrauungMoeglich .beigegebenerStaatssekretaer true = ja ∧
    betrauungMoeglich .beigegebenerStaatssekretaer false = offen ∧ betrauungMoeglich .leitenderBeamter true = ja ∧
    betrauungMoeglich .sonstiger true = offen ∧
    vorsitzMoeglich .gesamteRegierung .mitgliedDerScheidendenRegierung = ja ∧ vorsitzMoeglich .gesamteRegierung .leitenderBeamter = offen ∧
    vorsitzMoeglich .einzelneMitglieder .mitgliedDerScheidendenRegierung = offen := by decide

/-- Die Rolle des Handelnden für Verantwortung und Angelobung. -/
inductive Rolle where
  /-- Ein Mitglied der Bundesregierung. -/
  | bundesminister
  /-- Wer mit der Fortführung der Verwaltung betraut ist (Art 71). -/
  | fortfuehrungBeauftragter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 71 Satz 4: Der mit der Fortführung der Verwaltung Beauftragte trägt die gleiche Verantwortung wie ein Bundesminister (Art 76); für andere sagt der Satz nichts (`offen`).
    @key art71/t1/satz4 -/
def ministerVerantwortung : Rolle → Wertung
  | .bundesminister | .fortfuehrungBeauftragter => ja
  | .sonstiger => offen

/-- Der Beauftragte steht dem Bundesminister gleich. -/
theorem beauftragter_wie_bundesminister :
    ministerVerantwortung .fortfuehrungBeauftragter = ministerVerantwortung .bundesminister ∧ ministerVerantwortung .sonstiger = offen := ⟨rfl, rfl⟩

/-- Art 72 Abs 1 und 3: Die Mitglieder der Bundesregierung (und die nach Art 71 Betrauten) werden vor Antritt ihres Amtes vom Bundespräsidenten angelobt; die Beifügung einer religiösen Beteuerung
    ist zulässig und ändert nichts. `ja`: angelobt vor oder am Tag des Antritts (Annahme: Das Modell kennt keine Tageszeit, am selben Tag gilt die Angelobung als vor dem Antritt); `nein`: erst danach;
    für andere `offen`.
    @key art72/abs1/satz1
    @key art72/abs1/satz2
    @key art72/abs3 -/
def angelobungVorAntritt (r : Rolle) (angelobung antritt : Datum) (_religioeseBeteuerung : Bool) : Wertung :=
  match r with
  | .bundesminister | .fortfuehrungBeauftragter => if Datum.le angelobung antritt then ja else nein
  | .sonstiger => offen

/-- Grenzfälle: Angelobung am Tag vor dem Antritt und am Tag selbst genügen, am Tag danach nicht; dasselbe für die Fortführung; die Beteuerung ändert nichts. -/
theorem angelobung_faelle (b : Bool) :
    angelobungVorAntritt .bundesminister ⟨2027, 12, 1⟩ ⟨2027, 12, 2⟩ b = ja ∧ angelobungVorAntritt .bundesminister ⟨2027, 12, 2⟩ ⟨2027, 12, 2⟩ b = ja ∧
    angelobungVorAntritt .bundesminister ⟨2027, 12, 3⟩ ⟨2027, 12, 2⟩ b = nein ∧ angelobungVorAntritt .fortfuehrungBeauftragter ⟨2027, 12, 3⟩ ⟨2027, 12, 2⟩ b = nein ∧
    angelobungVorAntritt .sonstiger ⟨2027, 12, 1⟩ ⟨2027, 12, 2⟩ b = offen := by
  cases b <;> decide

/-- Die Beifügung einer religiösen Beteuerung ist unerheblich. Dokumentation des Textes (Beweis `rfl`, der Parameter wird nicht gelesen); die Wirkung auf das Ergebnis prüft `Regierungsbildung.angelobung_faelle`. -/
theorem beteuerung_unerheblich (r : Rolle) (a b : Datum) :
    angelobungVorAntritt r a b true = angelobungVorAntritt r a b false := rfl

/-- Art 72 Abs 2: Die Bestallungsurkunde wird mit dem Tag der Angelobung ausgefertigt und vom neubestellten Bundeskanzler gegengezeichnet.
    @key art72/abs2 -/
def bestallungsurkundeRichtig (ausgefertigtAm angelobungAm : Datum) (vomNeubestelltenBundeskanzlerGegengezeichnet : Bool) : Bool :=
  ausgefertigtAm == angelobungAm && vomNeubestelltenBundeskanzlerGegengezeichnet

/-- Beide Voraussetzungen sind nötig. -/
theorem bestallungsurkunde_faelle :
    bestallungsurkundeRichtig ⟨2027, 12, 2⟩ ⟨2027, 12, 2⟩ true = true ∧ bestallungsurkundeRichtig ⟨2027, 12, 1⟩ ⟨2027, 12, 2⟩ true = false ∧
    bestallungsurkundeRichtig ⟨2027, 12, 2⟩ ⟨2027, 12, 2⟩ false = false := by decide

/-- Die Zuordnung im Einzelnen: Der allgemeine Akt erfolgt auf Vorschlag der Bundesregierung oder des ermächtigten Bundesministers; die Entlassung des Bundeskanzlers und der gesamten Bundesregierung braucht keinen
    Vorschlag; die Wählbarkeit entscheidet über die Ernennbarkeit; der Beauftragte ist verantwortlich wie ein Bundesminister. -/
theorem zuordnung_faelle :
    vorschlagFuer .allgemein = .bundesregierungOderMinister ∧ vorschlagFuer .entlassungBundeskanzler = .nichtErforderlich ∧
    vorschlagFuer .entlassungGesamtregierung = .nichtErforderlich ∧ vorschlagFuer .ernennungMitglied = .bundeskanzler ∧
    ernennbar true true = true ∧ ernennbar false true = true ∧ ernennbar true false = false ∧ ernennbar false false = false ∧
    ministerVerantwortung .bundesminister = ja ∧ ministerVerantwortung .fortfuehrungBeauftragter = ja := by decide

end AustrianLawLean.BVG.Regierungsbildung
