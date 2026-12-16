import AustrianLawLean.StGB.Ehre

/-!
# Falsches Vermögensverzeichnis und unzulässige Bieterabsprachen in exekutiven Versteigerungsverfahren (§§ 292a, 292b, 292c StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 292a (`NOR40066110`), § 292b (`NOR12030039`), § 292c (`NOR40173747`).
Strafrahmen und Ergebnistyp sind bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die betrügerische Krida und der Begriff der Behörde (§ 151 Abs 3) stehen in anderen Paketen und werden nur im Text genannt.

Zitate:
* **§ 292a StGB:** „Wer im Zuge eines Exekutions- oder Insolvenzverfahrens vor Gericht oder vor einem Vollstreckungsorgan ein falsches oder unvollständiges Vermögensverzeichnis abgibt und dadurch die Befriedigung eines Gläubigers gefährdet, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 292b StGB:** „Wegen falschen Vermögensverzeichnisses (§ 292a) ist nicht zu bestrafen, wer freiwillig und bevor die Behörde (§ 151 Abs. 3) von seinem Verschulden erfahren hat, die falschen Angaben richtigstellt oder die unvollständigen ergänzt, sofern nicht bereits die Befriedigung eines Gläubigers vereitelt oder geschmälert wurde.“
* **§ 292c StGB:** „Wer für sich oder einen Dritten für die Zusage, im Zuge einer Versteigerung in einem Exekutionsverfahren als Mitbieter nicht zu erscheinen oder nur bis zu einem bestimmten Preis oder sonst nur nach einem gegebenen Maßstab oder gar nicht mitzubieten, einen Vorteil fordert, annimmt oder sich versprechen lässt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer einem Mitbieter ohne dessen Andringen für eine Zusage im Sinne des Abs. 1 für ihn oder einen Dritten einen Vorteil anbietet, verspricht oder gewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 292a (6 Treffer), § 292b (0), § 292c (0). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0124412 (kein Betrug bei unrichtigem Vermögensbekenntnis zur Verfahrenshilfe), RS0124413 (keine Fälschung eines Beweismittels nach § 293 Abs 2 bei diesem Vermögensbekenntnis).
* **§ 292a, OGH RS0124411** (`ECLI:AT:OGH0002:2008:RS0124411`, 2008-08-22): »Nach dem klaren Wortlaut des § 292a StGB werden von dieser Strafbestimmung nur solche Vermögensverzeichnisse erfasst, die im Zuge eines Exekutions- oder Insolvenzverfahrens oder vor einem Vollstreckungsorgan abgegeben werden.« Das unrichtige Ausfüllen eines Vermögensbekenntnisses ausschließlich zur Erlangung der Verfahrenshilfe ist nach demselben Rechtssatz nicht tatbildlich. Im Modell die Wertung `imVerfahren`.
* **§ 292a, OGH RS0094707** (`ECLI:AT:OGH0002:1994:RS0094707`, 2021-06-07): »Gegenüber dem Verbrechen der betrügerischen Krida ist das Vergehen des falschen Vermögensverzeichnisses nach § 292 a StGB (materiell) subsidiär.« Im Modell als Ausgang `verdraengt`.
* **§ 292a, OGH RS0112118** (`ECLI:AT:OGH0002:1999:RS0112118`, 1999-05-20): »Die Benennung eines Dienstgebers und die Behauptung eines tatsächlich nicht gegebenen Bezuges aus einem mit diesem nicht bestehenden Dienstverhältnis können für sich allein mangels Vorliegens eines Vermögenswertes beziehungsweise Bezugsrechtes aus diesem Dienstverhältnis nicht zu einer Gefährdung von Gläubigern führen, fallbezogen kann letztere jedoch durch ein dadurch bewirktes Verdecken anderer Zugriffsmöglichkeiten eintreten.« Im Modell Teil der Wertung `gefaehrdung`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 292a nennt „falsches oder unvollständiges“ Vermögensverzeichnis; wann ein Verzeichnis unvollständig ist, sagt der Text nicht (Wertung).
* § 292b: Dass die Richtigstellung oder Ergänzung „freiwillig“ sein muss, steht im Wortlaut; ob die Freiwilligkeit auch die Zeit vor der Kenntnis der Behörde betrifft, sagt er nicht; das Modell führt beide Voraussetzungen getrennt.
* § 292c Abs 1: „sonst nur nach einem gegebenen Maßstab“ ist offen formuliert; das Modell führt die Zusage als Wertung.
* § 292c Abs 2 verlangt die Hingabe „ohne dessen Andringen“; ob schon ein Anstoß des Mitbieters genügt, sagt der Text nicht.

## Befunde

* **Falsches Vermögensverzeichnis (`vermoegensverzeichnis_rahmen_grenzen`, `vermoegensverzeichnis_merkmale`):** Rahmen bis sechs Monate oder 360 Tagessätze; Gefährdung der Befriedigung eines Gläubigers ist Tatbestandsmerkmal; ohne Verfahren (Nein) kein Tatbestand (RS0124411).
* **Verdrängung (`vermoegensverzeichnis_verdraengt`):** Gegenüber der betrügerischen Krida ist § 292a (materiell) subsidiär (RS0094707); ein nicht erfüllter Tatbestand bleibt es.
* **Tätige Reue (`reue_292b`):** Nur wenn alle vier Voraussetzungen vorliegen (freiwillig, vor Kenntnis der Behörde, Richtigstellung oder Ergänzung, und noch keine Vereitelung oder Schmälerung der Befriedigung), ist der Täter nicht zu bestrafen; ist die Befriedigung schon vereitelt oder geschmälert, bleibt er strafbar.
* **Bieterabsprachen (`bieterabsprache_seiten`, `bieterabsprache_rahmen_grenzen`):** Abs 1 (Nehmen) und Abs 2 (Geben, ohne Andringen des Mitbieters) haben denselben Rahmen von bis zu zwei Jahren.

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* Ein feststehender Grund, nicht zu bestrafen, schlägt einen offenen Tatbestand.

## Nicht modelliert

* Die betrügerische Krida (§ 156) und der Begriff der Behörde (§ 151 Abs 3); beide sind Wertungen.
* Die Verfahrensvorschriften über das Vermögensverzeichnis im Exekutions- und Insolvenzverfahren, Vorsatz im Einzelnen, Versuch, Beteiligung, Konkurrenzen, Strafzumessung und Tagessatzhöhe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 292a bis 292c StGB (falsches Vermögensverzeichnis, tätige Reue, unzulässige Bieterabsprachen); Verdrängung durch betrügerische Krida, beide Seiten der Bieterabsprache | `vermoegensverzeichnis_merkmale`, `reue_292b`, `vermoegensverzeichnis_verdraengt`, `bieterabsprache_seiten`

namespace AustrianLawLean.StGB.Exekutionsdelikte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Täter ist nach dem Gesetz nicht zu bestrafen (tätige Reue). -/
  | nichtZuBestrafen
  /-- Eine strengere Bestimmung geht vor (materielle Subsidiarität). -/
  | verdraengt
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Auswertung: Tatbestand `tb`, Rahmen und ein Grund, nicht zu bestrafen. Kein Tatbestand ist feststehend; ein feststehender Grund schlägt einen offenen Tatbestand. -/
def auswerten (tb : Wertung) (r : Strafrahmen) (ausschluss : Wertung) : Ergebnis :=
  match tb, ausschluss with
  | .nein, _ => .keinTatbestand
  | _, .ja => .nichtZuBestrafen
  | .ja, .nein => .tatbestandErfuellt r
  | _, _ => .offen

/-! ### §§ 292a, 292b: Falsches Vermögensverzeichnis -/

/-- § 292a: bis zu sechs Monaten oder 360 Tagessätzen. -/
def rahmen292a : Strafrahmen := ⟨0, 6, some 360⟩

/-- § 292b: Die Voraussetzungen der tätigen Reue.
    @key p292b/t1 -/
structure Reue where
  /-- Freiwillig? -/
  freiwillig : Wertung := .offen
  /-- Bevor die Behörde (§ 151 Abs 3) von seinem Verschulden erfahren hat? -/
  vorKenntnisDerBehoerde : Wertung := .offen
  /-- Richtigstellung der falschen oder Ergänzung der unvollständigen Angaben? -/
  richtiggestelltOderErgaenzt : Wertung := .offen
  /-- Ist bereits die Befriedigung eines Gläubigers vereitelt oder geschmälert worden? Dann gibt es keine Reue. -/
  befriedigungVereitelt : Wertung := .offen

/-- Liegt die tätige Reue vor? Die drei ersten Voraussetzungen und nicht die vierte.
    @key p292b/t1 -/
def Reue.vorliegt (r : Reue) : Wertung :=
  und r.freiwillig (und r.vorKenntnisDerBehoerde (und r.richtiggestelltOderErgaenzt (nicht r.befriedigungVereitelt)))

/-- Das falsche oder unvollständige Vermögensverzeichnis.
    @key p292a/t1, p292b/t1 -/
structure Vermoegensverzeichnis where
  /-- Wird es im Zuge eines Exekutions- oder Insolvenzverfahrens vor Gericht oder vor einem Vollstreckungsorgan abgegeben (nicht etwa ein Vermögensbekenntnis zur Verfahrenshilfe, RS0124411)? -/
  imVerfahren : Wertung := .offen
  /-- Ist das Verzeichnis falsch oder unvollständig? -/
  falschOderUnvollstaendig : Wertung := .offen
  /-- Wird dadurch die Befriedigung eines Gläubigers gefährdet (auch durch Verdecken anderer Zugriffsmöglichkeiten, RS0112118)? -/
  gefaehrdung : Wertung := .offen
  /-- § 292b: die tätige Reue. -/
  reue : Reue := {}
  /-- RS0094707: Liegt (auch) eine betrügerische Krida vor? Gegenüber dieser ist § 292a (materiell) subsidiär. -/
  betruegerischeKrida : Wertung := .offen

/-- Prüfung des § 292a samt § 292b und der Verdrängung durch die betrügerische Krida: Ein nicht erfüllter Tatbestand bleibt es; ein feststehender Grund schlägt die offene Frage.
    @key p292a/t1, p292b/t1 -/
def Vermoegensverzeichnis.beurteile (v : Vermoegensverzeichnis) : Ergebnis :=
  match auswerten (und v.imVerfahren (und v.falschOderUnvollstaendig v.gefaehrdung)) rahmen292a v.reue.vorliegt,
        v.betruegerischeKrida with
  | .keinTatbestand, _ => .keinTatbestand
  | .nichtZuBestrafen, _ => .nichtZuBestrafen
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-- Beispiel: alle Merkmale bejaht, keine Reue, keine Krida. -/
def musterVerzeichnis : Vermoegensverzeichnis :=
  { imVerfahren := .ja, falschOderUnvollstaendig := .ja, gefaehrdung := .ja, reue := { freiwillig := .nein },
    betruegerischeKrida := .nein }

/-- **Satz (Rahmen beidseitig):** Sechs Monate und 360 Tagessätze liegen im Rahmen, ein Monat und ein Tagessatz mehr nicht. -/
theorem vermoegensverzeichnis_rahmen_grenzen :
    rahmen292a.zulaessig 6 = true ∧ rahmen292a.zulaessig 7 = false ∧
    rahmen292a.geldstrafeZulaessig 360 = true ∧ rahmen292a.geldstrafeZulaessig 361 = false := by
  decide

/-- **Satz (Merkmale):** Alle drei Merkmale sind nötig; ohne Verfahren (Nein, etwa ein Vermögensbekenntnis zur Verfahrenshilfe), ohne Falschheit oder ohne Gefährdung ist § 292a nicht erfüllt; ohne Angaben offen. -/
theorem vermoegensverzeichnis_merkmale :
    musterVerzeichnis.beurteile = .tatbestandErfuellt rahmen292a ∧
    { musterVerzeichnis with imVerfahren := .nein }.beurteile = .keinTatbestand ∧
    { musterVerzeichnis with falschOderUnvollstaendig := .nein }.beurteile = .keinTatbestand ∧
    { musterVerzeichnis with gefaehrdung := .nein }.beurteile = .keinTatbestand ∧
    ({} : Vermoegensverzeichnis).beurteile = .offen := by
  decide

/-- **Satz (tätige Reue, § 292b):** Mit allen vier Voraussetzungen ist der Täter nicht zu bestrafen; fehlt eine (Nein), bleibt er es; ist die Befriedigung schon vereitelt oder geschmälert, gibt es keine Reue. -/
theorem reue_292b :
    { musterVerzeichnis with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, richtiggestelltOderErgaenzt := .ja,
                                       befriedigungVereitelt := .nein } }.beurteile = .nichtZuBestrafen ∧
    { musterVerzeichnis with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, richtiggestelltOderErgaenzt := .ja,
                                       befriedigungVereitelt := .ja } }.beurteile = .tatbestandErfuellt rahmen292a ∧
    { musterVerzeichnis with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .nein, richtiggestelltOderErgaenzt := .ja,
                                       befriedigungVereitelt := .nein } }.beurteile = .tatbestandErfuellt rahmen292a ∧
    { musterVerzeichnis with reue := { freiwillig := .ja, vorKenntnisDerBehoerde := .ja, richtiggestelltOderErgaenzt := .nein,
                                       befriedigungVereitelt := .nein } }.beurteile = .tatbestandErfuellt rahmen292a := by
  decide

/-- **Satz (Verdrängung, RS0094707):** Bei betrügerischer Krida wird § 292a verdrängt; ein nicht erfüllter Tatbestand bleibt nicht erfüllt; ist die Krida offen, bleibt das Ergebnis offen. -/
theorem vermoegensverzeichnis_verdraengt :
    { musterVerzeichnis with betruegerischeKrida := .ja }.beurteile = .verdraengt ∧
    { musterVerzeichnis with betruegerischeKrida := .ja, gefaehrdung := .nein }.beurteile = .keinTatbestand ∧
    { musterVerzeichnis with betruegerischeKrida := .offen }.beurteile = .offen := by
  decide

/-! ### § 292c: Unzulässige Bieterabsprachen -/

/-- § 292c Abs 1 und 2: bis zu zwei Jahren. -/
def rahmen292c : Strafrahmen := ⟨0, 24, none⟩

/-- Abs 1 (der Mitbieter fordert, nimmt an oder lässt sich versprechen) oder Abs 2 (jemand bietet dem Mitbieter an, verspricht oder gewährt). -/
inductive Seite where
  /-- Abs 1: Vorteil fordern, annehmen oder sich versprechen lassen. -/
  | nehmend
  /-- Abs 2: Vorteil anbieten, versprechen oder gewähren (ohne Andringen des Mitbieters). -/
  | gebend
  deriving DecidableEq, Repr

/-- Die unzulässige Bieterabsprache.
    @key p292c/abs1, p292c/abs2 -/
structure Bieterabsprache where
  /-- Abs 1 (nehmend) oder Abs 2 (gebend). -/
  seite : Seite
  /-- Geht es um eine Versteigerung in einem Exekutionsverfahren? -/
  versteigerungImExekutionsverfahren : Wertung := .offen
  /-- Betrifft die Zusage, als Mitbieter nicht zu erscheinen, nur bis zu einem bestimmten Preis oder nur nach einem gegebenen Maßstab oder gar nicht mitzubieten? -/
  zusageMitbieten : Wertung := .offen
  /-- Wird dafür ein Vorteil für sich oder einen Dritten gefordert, angenommen, versprochen lassen, angeboten, versprochen oder gewährt? -/
  vorteil : Wertung := .offen
  /-- Nur Abs 2: Geschieht es ohne Andringen des Mitbieters? -/
  ohneAndringen : Wertung := .offen

/-- Prüfung des § 292c: Bei Abs 2 braucht es zusätzlich, dass der Mitbieter nicht gedrängt hat.
    @key p292c/abs1, p292c/abs2 -/
def Bieterabsprache.beurteile (b : Bieterabsprache) : Ergebnis :=
  auswerten
    (und b.versteigerungImExekutionsverfahren
      (und b.zusageMitbieten
        (und b.vorteil (match b.seite with | .nehmend => .ja | .gebend => b.ohneAndringen))))
    rahmen292c .nein

/-- Beispiel: alle Merkmale bejaht. -/
def musterBieter (s : Seite) : Bieterabsprache :=
  { seite := s, versteigerungImExekutionsverfahren := .ja, zusageMitbieten := .ja, vorteil := .ja, ohneAndringen := .ja }

/-- **Satz (Rahmen beidseitig):** Zwei Jahre liegen im Rahmen, ein Monat mehr nicht; keine Geldstrafe. -/
theorem bieterabsprache_rahmen_grenzen :
    rahmen292c.zulaessig 24 = true ∧ rahmen292c.zulaessig 25 = false ∧ rahmen292c.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (beide Seiten):** Wer den Vorteil nimmt, erfüllt Abs 1 ohne Rücksicht auf ein Andringen; wer ihn gibt, nur ohne Andringen des Mitbieters (Nein: gedrängt, kein Tatbestand); ohne Versteigerung im Exekutionsverfahren nie. -/
theorem bieterabsprache_seiten :
    (musterBieter .nehmend).beurteile = .tatbestandErfuellt rahmen292c ∧
    { musterBieter .nehmend with ohneAndringen := .nein }.beurteile = .tatbestandErfuellt rahmen292c ∧
    (musterBieter .gebend).beurteile = .tatbestandErfuellt rahmen292c ∧
    { musterBieter .gebend with ohneAndringen := .nein }.beurteile = .keinTatbestand ∧
    { musterBieter .gebend with ohneAndringen := .offen }.beurteile = .offen ∧
    { musterBieter .nehmend with versteigerungImExekutionsverfahren := .nein }.beurteile = .keinTatbestand ∧
    ({ seite := .nehmend } : Bieterabsprache).beurteile = .offen := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem exekutionsdelikte_untergrenzen :
    rahmen292a.zulaessig 0 = true ∧
    rahmen292c.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.Exekutionsdelikte
