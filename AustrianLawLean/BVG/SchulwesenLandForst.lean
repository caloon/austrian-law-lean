import AustrianLawLean.BVG.Kompetenz

/-!
# Land- und forstwirtschaftliches Schulwesen: Kompetenzverteilung (Art 14a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 14a (`NOR40197292`).

Das Modul ordnet die Angelegenheiten des land- und forstwirtschaftlichen Schul- und Erziehungswesens den vier Stufen des Art 14a zu: Landessache
in Gesetzgebung und Vollziehung (Abs 1), Bundessache in beidem (Abs 2), Gesetzgebung Bund und Vollziehung Land (Abs 3) und Grundsatzgesetzgebung
des Bundes mit Ausführung und Vollziehung durch das Land (Abs 4). Dazu kommen die Zustimmung der Landesregierung zur Errichtung (Abs 5), die
Befugnis des Bundes zur Wahrnehmung der Einhaltung seiner Vorschriften (Abs 6) und die Durchführungsverordnungen (Abs 3 Schlussteil).
Die allgemeine Generalklausel (Art 15 Abs 1) liegt in `BVG.Kompetenz`.

Zitate:
* **Art. 14a B-VG:**
  * Art 14a Abs 1: „Auf dem Gebiet des land- und forstwirtschaftlichen Schulwesens sowie auf dem Gebiet des land- und forstwirtschaftlichen Erziehungswesens in den Angelegenheiten der Schülerheime, ferner in den Angelegenheiten des Dienstrechtes und des Personalvertretungsrechtes der Lehrer und Erzieher an den unter diesen Artikel fallenden Schulen und Schülerheimen sind Gesetzgebung und Vollziehung Landessache, soweit in den folgenden Absätzen nicht anderes bestimmt ist.“
  * Art 14a Abs 2 Satz 1: „Bundessache ist die Gesetzgebung und Vollziehung in folgenden Angelegenheiten:“
  * Art 14a Abs 2 lit a: „höhere land- und forstwirtschaftliche Lehranstalten sowie Anstalten für die Ausbildung und Fortbildung der Lehrer an land- und forstwirtschaftlichen Schulen;“
  * Art 14a Abs 2 lit b: „Fachschulen für die Ausbildung von Forstpersonal;“
  * Art 14a Abs 2 lit c: „öffentliche land- und forstwirtschaftliche Fachschulen, die zur Gewährleistung von lehrplanmäßig vorgesehenen Übungen mit einer der unter den lit. a und b genannten öffentlichen Schulen oder mit einer land- und forstwirtschaftlichen Versuchsanstalt des Bundes organisatorisch verbunden sind;“
  * Art 14a Abs 2 lit d: „Schülerheime, die ausschließlich oder vorwiegend für Schüler der unter den lit. a bis c genannten Schulen bestimmt sind;“
  * Art 14a Abs 2 lit e: „Dienstrecht und Personalvertretungsrecht der Lehrer und Erzieher für die unter den lit. a bis d genannten Einrichtungen;“
  * Art 14a Abs 2 lit f: „Subventionen zum Personalaufwand der konfessionellen land- und forstwirtschaftlichen Schulen;“
  * Art 14a Abs 2 lit g: „land- und forstwirtschaftliche Versuchsanstalten des Bundes, die mit einer vom Bund erhaltenen land- und forstwirtschaftlichen Schule zur Gewährleistung von lehrplanmäßig vorgesehenen Übungen an dieser Schule organisatorisch verbunden sind.“
  * Art 14a Abs 3 Satz 1: „Soweit es sich nicht um die im Abs. 2 genannten Angelegenheiten handelt, ist Bundessache die Gesetzgebung, Landessache die Vollziehung in den Angelegenheiten“
  * Art 14a Abs 3 lit a: „des Religionsunterrichtes;“
  * Art 14a Abs 3 lit b: „des Dienstrechtes und des Personalvertretungsrechtes der Lehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen und der Erzieher für öffentliche Schülerheime, die ausschließlich oder vorwiegend für Schüler dieser Schulen bestimmt sind, ausgenommen jedoch die Angelegenheiten der Behördenzuständigkeit zur Ausübung der Diensthoheit über diese Lehrer und Erzieher.“
  * Art 14a Abs 3 Schlussteil Satz 1: „In den auf Grund der Bestimmungen unter lit. b ergehenden Bundesgesetzen kann die Landesgesetzgebung ermächtigt werden, zu genau zu bezeichnenden einzelnen Bestimmungen Ausführungsbestimmungen zu erlassen; hiebei finden die Bestimmungen des Art. 15 Abs. 6 sinngemäß Anwendung.“
  * Art 14a Abs 3 Schlussteil Satz 2: „Durchführungsverordnungen zu diesen Bundesgesetzen sind, soweit darin nicht anderes bestimmt ist, vom Bund zu erlassen.“
  * Art 14a Abs 4 Satz 1: „Bundessache ist die Gesetzgebung über die Grundsätze, Landessache die Erlassung von Ausführungsgesetzen und die Vollziehung“
  * Art 14a Abs 4 lit a: „hinsichtlich der land- und forstwirtschaftlichen Berufsschulen: in den Angelegenheiten der Festlegung sowohl des Bildungszieles als auch von Pflichtgegenständen und der Unentgeltlichkeit des Unterrichtes sowie in den Angelegenheiten der Schulpflicht und des Übertrittes von der Schule eines Landes in die Schule eines anderen Landes;“
  * Art 14a Abs 4 lit b: „hinsichtlich der land- und forstwirtschaftlichen Fachschulen: in den Angelegenheiten der Festlegung der Aufnahmevoraussetzungen, des Bildungszieles, der Organisationsformen, des Unterrichtsausmaßes und der Pflichtgegenstände, der Unentgeltlichkeit des Unterrichtes und des Übertrittes von der Schule eines Landes in die Schule eines anderen Landes;“
  * Art 14a Abs 4 lit c: „in den Angelegenheiten des Öffentlichkeitsrechtes der privaten land- und forstwirtschaftlichen Berufs- und Fachschulen mit Ausnahme der unter Abs. 2 lit. b fallenden Schulen;“
  * Art 14a Abs 4 lit d: „hinsichtlich der Organisation und des Wirkungskreises von Beiräten, die in den Angelegenheiten des Abs. 1 an der Vollziehung der Länder mitwirken.“
  * Art 14a Abs 5 Satz 1: „Die Errichtung der im Abs. 2 unter den lit. c und g bezeichneten land- und forstwirtschaftlichen Fachschulen und Versuchsanstalten ist nur zulässig, wenn die Landesregierung des Landes, in dem die Fachschule beziehungsweise Versuchsanstalt ihren Sitz haben soll, der Errichtung zugestimmt hat.“
  * Art 14a Abs 5 Satz 2: „Diese Zustimmung ist nicht erforderlich, wenn es sich um die Errichtung einer land- und forstwirtschaftlichen Fachschule handelt, die mit einer Anstalt für die Ausbildung und Fortbildung der Lehrer an land- und forstwirtschaftlichen Schulen zur Gewährleistung von lehrplanmäßig vorgesehenen Übungen organisatorisch verbunden werden soll.“
  * Art 14a Abs 6: „Dem Bund steht die Befugnis zu, in den Angelegenheiten, die nach Abs. 3 und 4 in die Vollziehung der Länder fallen, die Einhaltung der von ihm erlassenen Vorschriften wahrzunehmen.“
  * Art 14a Abs 7: „Die Bestimmungen des Art. 14 Abs. 5a, 6, 6a, 7, 7a und 9 gelten sinngemäß auch für die im ersten Satz des Abs. 1 bezeichneten Gebiete.“
  * Art 14a Abs 8: „Art. 14 Abs. 10 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 14a (0 Treffer unter „B-VG Art14a“; das heißt nur: unter dieser Norm ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 3 Satz 1 beginnt mit „Soweit es sich nicht um die im Abs. 2 genannten Angelegenheiten handelt“. Ob der Religionsunterricht an den Einrichtungen des Abs 2 darunter fällt, sagt der Text nicht ausdrücklich; das Modell lässt dort den Vorrang des Abs 2 gelten (`SchulwesenLandForst.religionsunterricht_an_bundesschule`).
* Abs 3 Schlussteil Satz 2 spricht von „diesen Bundesgesetzen“; Satz 1 meint damit die Gesetze auf Grund der lit b. Das Modell liest Satz 2 ebenso eng (nur Dienstrecht der Landesschulen, `none` für den Religionsunterricht nach lit a); die weite Lesart, nach der Satz 2 alle Bundesgesetze des Abs 3 erfasst, ist nicht übernommen und bleibt offen.
* Abs 4 lit a und b nennen die Angelegenheiten abschließend („in den Angelegenheiten der Festlegung …“); alles Übrige der Berufs- und Fachschulen ist nach Abs 1 Landessache. Das Modell folgt dem.
* Abs 3 lit b nimmt „die Angelegenheiten der Behördenzuständigkeit zur Ausübung der Diensthoheit“ aus; für sie gilt nach dem Wortlaut Abs 1. Die Verteilung der Diensthoheit selbst regelt Art 21 Abs 3 (Modul `BVG.Vollziehung`).

## Befunde

* **Vier Stufen (`verteilung`, `abs2_bundessache`, `abs3_bund_land`, `abs4_grundsatz`, `abs1_landessache`):** Jede Angelegenheit hat genau eine Verteilung; der Vorrang geht von Abs 2 über Abs 3 und Abs 4 zu Abs 1.
* **Vorrang des Abs 2 (`religionsunterricht_an_bundesschule`):** Religionsunterricht ist an den Einrichtungen des Abs 2 Bundessache, sonst Gesetzgebung Bund und Vollziehung Land.
* **Ausführungsermächtigung und Durchführungsverordnung (`ausfuehrungsermaechtigungMoeglich`, `ermaechtigung_nur_lit_b`, `verordnungsgeber`, `verordnungsgeber_faelle`):** Nur auf Grund der lit b kann die Landesgesetzgebung zu Ausführungsbestimmungen ermächtigt werden; Durchführungsverordnungen erlässt der Bund, soweit das Gesetz nicht anderes bestimmt.
* **Errichtung (`zustimmungErforderlich`, `zustimmung_faelle`, `versuchsanstalt_ohne_zustimmung_unzulaessig`, `mit_zustimmung_zulaessig`, `verbundene_fachschule_ohne_zustimmung`):** Fachschulen und Versuchsanstalten brauchen die Zustimmung der Landesregierung; die Fachschule, die mit einer Lehrerbildungsanstalt verbunden wird, nicht, die Versuchsanstalt auch dann.
* **Aufsicht des Bundes (`bundWahrtEinhaltung`, `aufsicht_nur_bei_landesvollziehung`, `aufsicht_beispiele`):** Nur in den Angelegenheiten, die nach Abs 3 und 4 die Länder vollziehen.

**Annahmen:** (1) Die Einordnung eines Sachverhalts in einen der Gegenstände (Schulart, Verbindung mit anderen Einrichtungen, Schülerheim für Schüler welcher Schulen) ist Eingabe; die Merkmale „ausschließlich oder vorwiegend“ und „organisatorisch verbunden“ sind nicht modelliert. (2) Die Zustimmung der Landesregierung zählt als erteilt oder nicht erteilt; wessen Landesregierung (Sitzland) und die Form sind nicht modelliert.

## Nicht modelliert

* @nicht-modelliert art14a/abs7: Verweisnorm auf Art 14 Abs 5a, 6, 6a, 7, 7a und 9; Art 14 steht nicht in diesem Paket.
* @nicht-modelliert art14a/abs8: Verweisnorm auf Art 14 Abs 10; Art 14 steht nicht in diesem Paket.
* Die Kompetenz für Kindergärten, Ausbildung der Lehrer an Pflichtschulen und der übrige Art 14, Art 15 Abs 6 (Ausführungsgesetze) und die Gegenstände im Einzelnen (was eine „höhere Lehranstalt“ ist).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 14a B-VG: Schulwesen in der Land- und Forstwirtschaft, Verteilung der Gesetzgebung und Vollziehung nach Gegenständen, Zustimmung des Bundes bei Einrichtungen | `verteilung`, `ausfuehrungsermaechtigungMoeglich`, `errichtungZulaessig`, `bundWahrtEinhaltung`

namespace AustrianLawLean.BVG.SchulwesenLandForst

open AustrianLawLean.BVG.Kompetenz (Gebietskoerperschaft)

/-- Wer die Gesetzgebung hat. -/
inductive Gesetzgeber where
  /-- Der Bund (Bundessache in der Gesetzgebung). -/
  | bund
  /-- Die Länder (Landessache in der Gesetzgebung). -/
  | land
  /-- Der Bund die Grundsätze, das Land die Ausführungsgesetze (Art 14a Abs 4). -/
  | grundsatzBundAusfuehrungLand
  deriving DecidableEq, Repr

/-- Die Verteilung einer Angelegenheit: Gesetzgebung und Vollziehung. -/
structure Verteilung where
  /-- Wer die Gesetzgebung hat. -/
  gesetzgebung : Gesetzgeber
  /-- Wer vollzieht. -/
  vollziehung : Gebietskoerperschaft
  deriving DecidableEq, Repr

/-- Die Angelegenheiten des land- und forstwirtschaftlichen Schulwesens, die Art 14a unterscheidet. -/
inductive Gegenstand where
  /-- Höhere land- und forstwirtschaftliche Lehranstalten (Abs 2 lit a). -/
  | hoehereLehranstalt
  /-- Anstalten für die Ausbildung und Fortbildung der Lehrer an land- und forstwirtschaftlichen Schulen (Abs 2 lit a). -/
  | lehrerbildungsanstalt
  /-- Fachschulen für die Ausbildung von Forstpersonal (Abs 2 lit b). -/
  | forstpersonalFachschule
  /-- Öffentliche Fachschulen, die mit einer Schule nach lit a und b oder einer Versuchsanstalt des Bundes organisatorisch verbunden sind
      (Abs 2 lit c). -/
  | verbundeneFachschule
  /-- Schülerheime, die ausschließlich oder vorwiegend für Schüler der Schulen nach lit a bis c bestimmt sind (Abs 2 lit d). -/
  | schuelerheimBundesschulen
  /-- Dienstrecht und Personalvertretungsrecht der Lehrer und Erzieher der Einrichtungen nach lit a bis d (Abs 2 lit e). -/
  | dienstrechtBundeseinrichtungen
  /-- Subventionen zum Personalaufwand der konfessionellen land- und forstwirtschaftlichen Schulen (Abs 2 lit f). -/
  | subventionKonfessionelleSchulen
  /-- Land- und forstwirtschaftliche Versuchsanstalten des Bundes, die mit einer vom Bund erhaltenen Schule verbunden sind (Abs 2 lit g). -/
  | verbundeneVersuchsanstalt
  /-- Religionsunterricht; `anEinrichtungNachAbs2`: ob an einer Einrichtung nach Abs 2 (Abs 3 lit a). -/
  | religionsunterricht (anEinrichtungNachAbs2 : Bool)
  /-- Dienstrecht und Personalvertretungsrecht der Lehrer an öffentlichen Berufs- und Fachschulen und der Erzieher an den dazugehörigen
      Schülerheimen, ohne die Behördenzuständigkeit zur Diensthoheit (Abs 3 lit b). -/
  | dienstrechtLandesschulen
  /-- Berufsschulen: Bildungsziel, Pflichtgegenstände, Unentgeltlichkeit, Schulpflicht, Übertritt in ein anderes Land (Abs 4 lit a). -/
  | berufsschuleKernangelegenheit
  /-- Fachschulen: Aufnahmevoraussetzungen, Bildungsziel, Organisationsformen, Unterrichtsausmaß, Pflichtgegenstände, Unentgeltlichkeit,
      Übertritt in ein anderes Land (Abs 4 lit b). -/
  | fachschuleKernangelegenheit
  /-- Öffentlichkeitsrecht der privaten Berufs- und Fachschulen, ohne die Schulen nach Abs 2 lit b (Abs 4 lit c). -/
  | oeffentlichkeitsrechtPrivatschulen
  /-- Organisation und Wirkungskreis der Beiräte in den Angelegenheiten des Abs 1 (Abs 4 lit d). -/
  | beiraete
  /-- Die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Lehrer und Erzieher nach Abs 3 lit b (Ausnahme dort). -/
  | diensthoheitBehoerdenzustaendigkeit
  /-- Jede andere Angelegenheit des land- und forstwirtschaftlichen Schul- und Erziehungswesens (Abs 1). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Gehört der Gegenstand zu Abs 2 (Bundessache in Gesetzgebung und Vollziehung)? -/
def Gegenstand.istAbs2 : Gegenstand → Bool
  | .hoehereLehranstalt | .lehrerbildungsanstalt | .forstpersonalFachschule | .verbundeneFachschule | .schuelerheimBundesschulen
  | .dienstrechtBundeseinrichtungen | .subventionKonfessionelleSchulen | .verbundeneVersuchsanstalt => true
  | .religionsunterricht a => a
  | _ => false

/-- Gehört der Gegenstand zu Abs 3 (Gesetzgebung Bund, Vollziehung Land)? -/
def Gegenstand.istAbs3 : Gegenstand → Bool
  | .religionsunterricht a => !a
  | .dienstrechtLandesschulen => true
  | _ => false

/-- Gehört der Gegenstand zu Abs 4 (Grundsatzgesetzgebung des Bundes, Ausführung und Vollziehung der Länder)? -/
def Gegenstand.istAbs4 : Gegenstand → Bool
  | .berufsschuleKernangelegenheit | .fachschuleKernangelegenheit | .oeffentlichkeitsrechtPrivatschulen | .beiraete => true
  | _ => false

/-- Art 14a Abs 1 bis 4: Die Verteilung der Zuständigkeit. Landessache in Gesetzgebung und Vollziehung ist alles, was nicht in Abs 2 bis 4
    steht (Abs 1); Bundessache in beidem sind die Einrichtungen des Abs 2; Gesetzgebung Bund und Vollziehung Land haben der
    Religionsunterricht (außer an Einrichtungen nach Abs 2) und das Dienstrecht nach Abs 3 lit b; die Grundsätze beim Bund und die Ausführung
    beim Land die Angelegenheiten des Abs 4.
    @key art14a/abs1, art14a/abs2, art14a/abs3/satz1, art14a/abs3/lita, art14a/abs3/litb, art14a/abs4 -/
def verteilung (g : Gegenstand) : Verteilung :=
  if g.istAbs2 then ⟨.bund, .bund⟩
  else if g.istAbs3 then ⟨.bund, .land⟩
  else if g.istAbs4 then ⟨.grundsatzBundAusfuehrungLand, .land⟩
  else ⟨.land, .land⟩

/-- Alle Gegenstände, mit Religionsunterricht in beiden Ausprägungen. -/
def alle : List Gegenstand :=
  [.hoehereLehranstalt, .lehrerbildungsanstalt, .forstpersonalFachschule, .verbundeneFachschule, .schuelerheimBundesschulen,
   .dienstrechtBundeseinrichtungen, .subventionKonfessionelleSchulen, .verbundeneVersuchsanstalt, .religionsunterricht true,
   .religionsunterricht false, .dienstrechtLandesschulen, .berufsschuleKernangelegenheit, .fachschuleKernangelegenheit,
   .oeffentlichkeitsrechtPrivatschulen, .beiraete, .diensthoheitBehoerdenzustaendigkeit, .sonstiges]

/-- Jeder Gegenstand ist in der Liste. -/
theorem alle_vollstaendig (g : Gegenstand) : g ∈ alle := by
  cases g with
  | religionsunterricht a => cases a <;> decide
  | _ => decide

/-- Abs 2: Die Einrichtungen sind Bundessache in Gesetzgebung und Vollziehung. -/
theorem abs2_bundessache :
    ∀ g ∈ [Gegenstand.hoehereLehranstalt, .lehrerbildungsanstalt, .forstpersonalFachschule, .verbundeneFachschule,
      .schuelerheimBundesschulen, .dienstrechtBundeseinrichtungen, .subventionKonfessionelleSchulen, .verbundeneVersuchsanstalt],
      verteilung g = ⟨.bund, .bund⟩ := by decide

/-- Abs 3: Religionsunterricht (außer an den Einrichtungen des Abs 2) und Dienstrecht der Landesschulen: Gesetzgebung Bund, Vollziehung Land. -/
theorem abs3_bund_land :
    verteilung (.religionsunterricht false) = ⟨.bund, .land⟩ ∧ verteilung .dienstrechtLandesschulen = ⟨.bund, .land⟩ := by decide

/-- Abs 3 Satz 1 („Soweit es sich nicht um die im Abs. 2 genannten Angelegenheiten handelt“): An den Einrichtungen des Abs 2 ist der
    Religionsunterricht Bundessache auch in der Vollziehung. -/
theorem religionsunterricht_an_bundesschule :
    verteilung (.religionsunterricht true) = ⟨.bund, .bund⟩ := by decide

/-- Abs 4: Grundsätze beim Bund, Ausführung und Vollziehung beim Land. -/
theorem abs4_grundsatz :
    ∀ g ∈ [Gegenstand.berufsschuleKernangelegenheit, .fachschuleKernangelegenheit, .oeffentlichkeitsrechtPrivatschulen, .beiraete],
      verteilung g = ⟨.grundsatzBundAusfuehrungLand, .land⟩ := by decide

/-- Abs 1: Die Behördenzuständigkeit zur Diensthoheit und alles Übrige sind Landessache in Gesetzgebung und Vollziehung. -/
theorem abs1_landessache :
    verteilung .diensthoheitBehoerdenzustaendigkeit = ⟨.land, .land⟩ ∧ verteilung .sonstiges = ⟨.land, .land⟩ := by decide

/-- Art 14a Abs 3 Schlussteil Satz 1: Nur in den Bundesgesetzen auf Grund der lit b (Dienstrecht der Landesschulen) kann die
    Landesgesetzgebung ermächtigt werden, zu genau bezeichneten einzelnen Bestimmungen Ausführungsbestimmungen zu erlassen.
    @key art14a/abs3/s1/satz1 -/
def ausfuehrungsermaechtigungMoeglich (g : Gegenstand) : Bool :=
  decide (g = .dienstrechtLandesschulen)

/-- Art 14a Abs 3 Schlussteil Satz 2: Durchführungsverordnungen zu „diesen Bundesgesetzen“ erlässt der Bund, soweit darin nicht anderes bestimmt
    ist (`anders`: die Bundesgesetze bestimmen es anders). Wie Satz 1 gelesen, sind „diese Bundesgesetze“ die auf Grund der lit b (Dienstrecht der
    Landesschulen); für alle anderen Gegenstände, auch den Religionsunterricht (lit a), sagt der Satz nach dieser Lesart nichts (`none`). Die weite
    Lesart (alle Bundesgesetze des Abs 3) ist nicht übernommen; siehe die Wortlautfragen im Modulkopf.
    @key art14a/abs3/s1/satz2 -/
def verordnungsgeber (g : Gegenstand) (anders : Option Gebietskoerperschaft) : Option Gebietskoerperschaft :=
  if g = .dienstrechtLandesschulen then some (anders.getD .bund) else none

/-- Nur das Dienstrecht der Landesschulen kann die Ausführungsermächtigung tragen. -/
theorem ermaechtigung_nur_lit_b :
    ausfuehrungsermaechtigungMoeglich .dienstrechtLandesschulen = true ∧
    ausfuehrungsermaechtigungMoeglich (.religionsunterricht false) = false ∧
    ausfuehrungsermaechtigungMoeglich .beiraete = false := by decide

/-- Durchführungsverordnungen: der Bund, außer das Bundesgesetz bestimmt anderes; für den Religionsunterricht (lit a), Abs 4 und Abs 1 keine Aussage. -/
theorem verordnungsgeber_faelle :
    verordnungsgeber .dienstrechtLandesschulen none = some .bund ∧
    verordnungsgeber .dienstrechtLandesschulen (some .land) = some .land ∧
    verordnungsgeber (.religionsunterricht false) none = none ∧
    verordnungsgeber .beiraete none = none ∧
    verordnungsgeber .sonstiges none = none := by decide

/-- Die Art der Einrichtung, deren Errichtung Abs 5 regelt. -/
inductive Einrichtung where
  /-- Öffentliche Fachschule nach Abs 2 lit c; `mitLehrerbildungVerbunden`: sie soll mit einer Anstalt für die Ausbildung und Fortbildung
      der Lehrer organisatorisch verbunden werden (Abs 5 Satz 2). -/
  | fachschule (mitLehrerbildungVerbunden : Bool)
  /-- Versuchsanstalt nach Abs 2 lit g. -/
  | versuchsanstalt
  /-- Jede andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 14a Abs 5: Ob die Zustimmung der Landesregierung des Sitzlandes zur Errichtung erforderlich ist. Sie ist es bei den Fachschulen
    und Versuchsanstalten des Abs 2 lit c und g (Satz 1), nicht bei einer Fachschule, die mit einer Lehrerbildungsanstalt verbunden werden soll
    (Satz 2); für andere Einrichtungen verlangt Abs 5 nichts.
    @key art14a/abs5 -/
def zustimmungErforderlich : Einrichtung → Bool
  | .fachschule verbunden => !verbunden
  | .versuchsanstalt => true
  | .andere => false

/-- Die Errichtung ist im Sinn des Abs 5 zulässig: Entweder braucht sie keine Zustimmung oder die Landesregierung hat zugestimmt. -/
def errichtungZulaessig (e : Einrichtung) (zugestimmt : Bool) : Bool := !zustimmungErforderlich e || zugestimmt

/-- Zustimmung erforderlich: Fachschule ohne Verbindung und Versuchsanstalt; nicht erforderlich: Fachschule mit Verbindung und andere
    Einrichtungen. -/
theorem zustimmung_faelle :
    zustimmungErforderlich (.fachschule false) = true ∧ zustimmungErforderlich (.fachschule true) = false ∧
    zustimmungErforderlich .versuchsanstalt = true ∧ zustimmungErforderlich .andere = false := by decide

/-- Die Versuchsanstalt braucht die Zustimmung immer; die Ausnahme des Satzes 2 gilt nur für Fachschulen. -/
theorem versuchsanstalt_ohne_zustimmung_unzulaessig : errichtungZulaessig .versuchsanstalt false = false := rfl

/-- Mit Zustimmung ist jede Errichtung zulässig. -/
theorem mit_zustimmung_zulaessig (e : Einrichtung) : errichtungZulaessig e true = true := by
  simp [errichtungZulaessig]

/-- Fachschule mit Lehrerbildungsanstalt: auch ohne Zustimmung zulässig. -/
theorem verbundene_fachschule_ohne_zustimmung : errichtungZulaessig (.fachschule true) false = true := rfl

/-- Art 14a Abs 6: Der Bund kann in den Angelegenheiten, die nach Abs 3 und 4 in die Vollziehung der Länder fallen, die Einhaltung der von ihm
    erlassenen Vorschriften wahrnehmen.
    @key art14a/abs6 -/
def bundWahrtEinhaltung (g : Gegenstand) : Bool := g.istAbs3 || g.istAbs4

/-- Die Befugnis besteht nur dort, wo die Länder vollziehen (Abs 3 und 4), nie in der Vollziehung des Bundes (Abs 2) und nicht in Abs 1. -/
theorem aufsicht_nur_bei_landesvollziehung (g : Gegenstand) (h : bundWahrtEinhaltung g = true) :
    (verteilung g).vollziehung = .land ∧ g.istAbs2 = false := by
  cases g <;> simp_all [bundWahrtEinhaltung, Gegenstand.istAbs3, Gegenstand.istAbs4, Gegenstand.istAbs2, verteilung]

/-- Beide Seiten: Religionsunterricht an einer Landesschule und die Beiräte unterliegen der Aufsicht, die Bundesanstalt und die Landesangelegenheit nach
    Abs 1 nicht. -/
theorem aufsicht_beispiele :
    bundWahrtEinhaltung (.religionsunterricht false) = true ∧ bundWahrtEinhaltung .beiraete = true ∧
    bundWahrtEinhaltung .hoehereLehranstalt = false ∧ bundWahrtEinhaltung .sonstiges = false ∧
    bundWahrtEinhaltung (.religionsunterricht true) = false := by decide

end AustrianLawLean.BVG.SchulwesenLandForst
