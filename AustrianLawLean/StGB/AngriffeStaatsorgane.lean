import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Angriffe auf oberste Staatsorgane: Bundespräsident, Vertretungskörper und Regierungen, Mitglieder (§§ 249 bis 251 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, (Gesetzesnummer `10002296`): § 249 (`NOR12029798`), § 250 (`NOR12029799`), § 251 (`NOR40093658`).

Das Modul prüft die drei Nötigungstatbestände gegen oberste Staatsorgane: Gewalt und gefährliche Drohung gegen den Bundespräsidenten (§ 249), Nötigung eines verfassungsmäßigen
Vertretungskörpers, einer Regierung oder eines Höchstgerichts (§ 250) und Nötigung ihrer Mitglieder (§ 251). §§ 249 und 250 erfassen schon das „Unternehmen“ (§ 242 Abs 2:
Versuch genügt), § 251 die Tat nach den allgemeinen Regeln (Versuch nach § 15). „Tatbestand nicht erfüllt“ ist nie „straflos“; fehlende Eingaben (Vorsatz, schwere Nötigung)
geben `offen`. Der Hochverrat (§ 242) steht in `StGB.Hochverrat`.

Zitate:
* **§ 249 StGB:** „Wer es unternimmt (§ 242 Abs. 2), mit Gewalt oder durch gefährliche Drohung den Bundespräsidenten abzusetzen oder durch eines dieser Mittel zu nötigen oder zu hindern, seine Befugnisse überhaupt oder in einem bestimmten Sinn auszuüben, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 250 StGB:** „Wer es unternimmt (§ 242 Abs. 2), den Nationalrat, den Bundesrat, die Bundesversammlung, die Bundesregierung, einen Landtag, eine Landesregierung, den Verfassungsgerichtshof, den Verwaltungsgerichtshof oder den Obersten Gerichtshof mit Gewalt oder durch Drohung mit Gewalt zu nötigen oder zu hindern, ihre Befugnisse überhaupt oder in einem bestimmten Sinn auszuüben, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 251 StGB:** „Wer ein Mitglied des Nationalrats, des Bundesrats, der Bundesversammlung, der Bundesregierung, eines Landtags, einer Landesregierung, des Verfassungsgerichtshofs, des Verwaltungsgerichtshofs oder des Obersten Gerichtshofs oder den Präsidenten des Rechnungshofs, den Leiter eines Landesrechnungshofs oder deren Stellvertreter mit Gewalt oder durch gefährliche Drohung nötigt oder hindert, seine Befugnisse überhaupt oder in einem bestimmten Sinn auszuüben, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren und im Fall einer schweren Nötigung (§ 106) mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 249 (2 Treffer), § 250 (4), § 251 (4); alle gelesen. Nicht abgefragt: VwGH und VfGH. Im Wortlaut (ein Rechtssatz zu mehreren Paragraphen steht einmal):
* § 249, OGH **RS0093362** (`ECLI:AT:OGH0002:1977:RS0093362`, 12Os78/77; 13Os22/16h; 2016-04-13): »Charakteristisch für den im StGB stets gleich verwendeten Rechtsbegriff der Nötigung ist die Beugung des entgegenstehenden Willens des Genötigten als (vom Täter einkalkulierte) Folge der gebrauchten Drohung oder angewendeten Gewalt.« Einordnung: Kennzeichen jeder Nötigung im StGB ist die Beugung des entgegenstehenden Willens als einkalkulierte Folge. Bei §§ 249 und 250 (Unternehmen) braucht der Erfolg nicht einzutreten; das Modell verlangt ihn nicht, sondern Gewalt oder Drohung, Ziel und Vorsatz.
* § 249, § 250, § 251, OGH **RS0121897** (`ECLI:AT:OGH0002:2007:RS0121897`, 15Os106/06m; 2007-03-29): »Verfahrensergebnisse zum Kreis der Befugnisse des Bundespräsidenten, eines verfassungsmäßigen Vertretungskörpers, einer Regierung, der Höchstgerichte und des Präsidenten sowie des Vizepräsidenten des Rechnungshofes betreffen Rechtsfragen, nichts Tatsächliches.« Einordnung: Verfahrensergebnisse zu den Befugnissen der Organe betreffen Rechtsfragen, keine Tatsachen. Die Befugnis ist deshalb eine Eingabe des Aufrufers (Feld befugnisKommtZu), nicht eine Tatsache des Modells.
* § 250, OGH **RS0092860** (`ECLI:AT:OGH0002:1976:RS0092860`, 12Os40/76; 10Os133/80; 13Os103/25h; 2025-10-15): »"Drohung mit Gewalt" - Spezieller Fall gefährlicher Drohung im Sinne des § 74 Z 5 StGB.« Einordnung: „Drohung mit Gewalt“ ist ein spezieller Fall der gefährlichen Drohung (§ 74 Z 5). Das Modell führt Drohung mit Gewalt als eigenen Fall des Mittels (Mittel.drohungMitGewalt, `drohung_mit_gewalt_ist_gefaehrliche_drohung`); § 249 und § 251 erfassen die gefährliche Drohung insgesamt, § 250 und § 242 nur die Drohung mit Gewalt.
* § 250, § 251, OGH **RS0133005** (`ECLI:AT:OGH0002:2020:RS0133005`, 14Os98/19x; 2020-01-14): »Tatbildlich ist (von einer Gebietsabtrennung abgesehen) eine gewaltsame - zumindest faktische - Änderung grundlegender Bestimmungen der Verfassung des Bundes oder eines Bundeslandes. Die bloße (wenn auch gewaltsame) Hinderung der Bundesregierung oder von Landesregierungen oder einzelner ihrer Mitglieder, ihre Befugnisse auszuüben, ist - wenn sie ohne Intention einer Verfassungsänderung erfolgt - von §§ 250 f StGB erfasst.« Einordnung: Die bloße Hinderung der Regierung oder einzelner Mitglieder, ihre Befugnisse auszuüben, ist ohne Verfassungsänderungsabsicht von den §§ 250 f erfasst; mit dieser Absicht ist es Hochverrat (`StGB.Hochverrat`). Das Modell prüft hier nur §§ 249 bis 251.
* § 250, OGH **RS0124165** (`ECLI:AT:OGH0002:2008:RS0124165`, 13Os83/08t; 2008-08-27): »§ 250 StGB verdrängt nicht die nach § 106 Abs 1 Z 1 erster und achter Fall StGB qualifizierte, tateinheitlich begangene (hier: versuchte) Nötigung infolge Spezialität.« Einordnung: § 250 verdrängt nicht die tateinheitlich begangene qualifizierte Nötigung nach § 106 Abs 1 Z 1; Konkurrenz ist nicht modelliert.
* § 251, OGH **RS0127645** (`ECLI:AT:OGH0002:2012:RS0127645`, 14Os126/11b (14Os139/11i); 2012-03-06): »Für den Umfang der […]« Einordnung: Es kommt auf den abstrakten Aufgabenbereich an; eine gar nicht zukommende Befugnis kann nicht in einem bestimmten Sinn ausgeübt werden. Das Modell gibt dann keinen Tatbestand aus (Feld befugnisKommtZu, `ohne_befugnis_kein_tatbestand`). Der Rechtssatz ist nur an § 251 verknüpft; die Anwendung auf §§ 249 und 250 beim Nötigen oder Hindern ist eine Analogie des Modells (Annahme). Beim Absetzen (§ 249) wird keine Befugnis ausgeübt, dort wird die Befugnis nicht geprüft (`absetzen_ohne_befugnisfrage`).
* § 251, OGH **RS0121898** (`ECLI:AT:OGH0002:2007:RS0121898`, 15Os106/06m; 2007-03-29): »Der Versuch, durch schriftliche Drohungen mit Körperverletzung gegenüber dem Präsidenten und Vizepräsidenten des Verwaltungsgerichtshofes zur Veranlassung der Einleitung eines Verwaltungsverfahrens betreffend Wiedereinstellung in den Bundesdienst als Assistenzprofessor sowie Definitivstellung zu nötigen, ist nicht absolut untauglich.« Einordnung: Der Versuch, den Präsidenten des Verwaltungsgerichtshofes durch schriftliche Drohungen mit Körperverletzung zu nötigen, ist nicht absolut untauglich. Versuch (§ 15) ist nicht modelliert; das Modell kennt das Stadium Versuch und prüft die Untauglichkeit nicht.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* **„gefährliche Drohung“ gegen „Drohung mit Gewalt“:** § 249 und § 251 nennen die gefährliche Drohung, § 250 und § 242 die Drohung mit Gewalt. RS0092860 nennt die Drohung mit Gewalt einen speziellen Fall der gefährlichen Drohung. Das Modell folgt dem Wortlaut je Norm (`drohung_unterschied`); ob der Unterschied beabsichtigt ist, sagt der Wortlaut nicht, Rechtsprechung dazu wurde nicht gelesen.
* **Stellvertreter in § 251:** Der Wortlaut lässt offen, worauf sich „oder deren Stellvertreter“ bezieht: nur auf den Präsidenten des Rechnungshofs und den Leiter eines Landesrechnungshofs oder auch auf die Mitglieder der Organe. Das Modell führt den Adressaten als Tatsache des Aufrufers (Adressat.mitglied) und entscheidet das nicht.
* **Stadium bei § 251:** § 251 spricht von der Tat („nötigt oder hindert“), nicht vom Unternehmen. Das Modell prüft Versuch und Vollendung gleich (Versuch nach § 15), nicht die Vorbereitung.

## Befunde

* **Drei Verbrechen (`verbrechen_vergehen`):** § 249 und § 250 einem bis zu zehn Jahren, § 251 sechs Monate bis fünf Jahre (fünf Jahre sind mehr als drei), bei schwerer Nötigung (§ 106) einem bis zu zehn Jahren.
* **Welche Drohung genügt, hängt von der Norm ab (`drohung_unterschied`):** Eine gefährliche Drohung ohne Gewaltdrohung erfüllt § 249 und § 251, nicht § 250.
* **§ 249: Absetzen oder Nötigen (`p249_beispiele`):** Das Absetzen des Bundespräsidenten und das Nötigen oder Hindern an der Ausübung seiner Befugnisse haben denselben Rahmen; bei § 250 gibt es das Absetzen nicht (`absetzen_nur_praesident`).
* **Vorbereitung ist kein Unternehmen (`vorbereitung_kein_tatbestand`):** Wie bei § 242 gibt das Modell im Stadium der Vorbereitung für diese Normen keinen Tatbestand aus (das heißt nicht straflos).
* **Qualifikation durch schwere Nötigung (`p251_beispiele`):** Ist die Tat eine schwere Nötigung (§ 106), gilt der höhere Rahmen von einem bis zu zehn Jahren; ist das offen, ist das Ergebnis offen.
* **Ohne Befugnis kein Tatbestand beim Nötigen oder Hindern (`ohne_befugnis_kein_tatbestand`):** Kommt dem Organ die Befugnis gar nicht zu, kann niemand genötigt werden, sie in einem bestimmten Sinn auszuüben (RS0127645, für § 251; auf §§ 249 und 250 als Analogie übertragen). Beim Absetzen entfällt die Prüfung (`absetzen_ohne_befugnisfrage`). Die Befugnis ist eine Wertung des Aufrufers (Rechtsfrage, RS0121897); eine feststehend fehlende Befugnis schlägt einen offenen Vorsatz.

**Annahmen:**
* Strafrahmen in ganzen Monaten; „bis zu“ ohne Untergrenze heißt Untergrenze 0 (§ 18 Abs 2 nicht modelliert).
* Vorsatz (§ 7 Abs 1) als Wertung; die Schwere der Nötigung (§ 106) ist eine Wertung des Aufrufers.
* Ob ein Organ unter die Aufzählung der §§ 250 und 251 fällt, ist eine Tatsache des Aufrufers (Adressat).

## Nicht modelliert

* Die Tatbestände der Nötigung (§ 105) und schweren Nötigung (§ 106) selbst; die Konkurrenz (RS0124165), der Versuch (RS0121898), Beteiligung, Verjährung, Strafbemessung.
* Die einzelnen Befugnisse der Organe (RS0127645) und die Aufzählung der Organe im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 249 bis 251 StGB (Angriffe auf Staatsorgane), OGH RS0121897 u. a. | `beurteile`

namespace AustrianLawLean.StGB.AngriffeStaatsorgane

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung. „Kein Tatbestand“ heißt nie „straflos“. -/
inductive Ergebnis where
  /-- Keine der geprüften Normen ist erfüllt. -/
  | keinTatbestand
  /-- Tatbestand erfüllt: Freiheitsstrafe von … bis … Monaten. -/
  | strafbar (vonMonate bisMonate : Nat)
  /-- Mindestens eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Strafdrohung nach `AllgemeinerTeil.Strafdrohung` (nur bei erfülltem Tatbestand). -/
def Ergebnis.strafdrohung : Ergebnis → Option AllgemeinerTeil.Strafdrohung
  | .strafbar v b => some (.freiheitsstrafeMonate v b)
  | _ => none

/-- Verbrechen oder Vergehen nach § 17 (vorsätzliche Tat vorausgesetzt), nur bei erfülltem Tatbestand. -/
def Ergebnis.deliktsart (e : Ergebnis) : Option AllgemeinerTeil.Deliktsart :=
  e.strafdrohung.map (AllgemeinerTeil.deliktsart true)

/-- Wer wird angegriffen? -/
inductive Adressat where
  /-- Der Bundespräsident (§ 249). -/
  | bundespraesident
  /-- Der Nationalrat, der Bundesrat, die Bundesversammlung, die Bundesregierung, ein Landtag, eine Landesregierung, der Verfassungsgerichtshof, der Verwaltungsgerichtshof oder der Oberste Gerichtshof als
      Organ (§ 250). -/
  | organ
  /-- Ein Mitglied eines dieser Organe, der Präsident des Rechnungshofs, der Leiter eines Landesrechnungshofs oder deren Stellvertreter (§ 251). -/
  | mitglied
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Das Mittel. -/
inductive Mittel where
  /-- Gewalt. -/
  | gewalt
  /-- Drohung mit Gewalt (spezieller Fall der gefährlichen Drohung, RS0092860). -/
  | drohungMitGewalt
  /-- Eine sonstige gefährliche Drohung (§ 74 Z 5), keine Drohung mit Gewalt. -/
  | sonstigeGefaehrlicheDrohung
  /-- Kein Zwangsmittel. -/
  | keines
  deriving DecidableEq, Repr

/-- Ist das Mittel eine gefährliche Drohung im weiten Sinn (§ 74 Z 5), also auch die Drohung mit Gewalt (RS0092860)? -/
def Mittel.istGefaehrlicheDrohung : Mittel → Bool
  | .drohungMitGewalt => true
  | .sonstigeGefaehrlicheDrohung => true
  | _ => false

/-- Gewalt oder Drohung mit Gewalt (§ 250). -/
def Mittel.gewaltOderDrohungMitGewalt : Mittel → Bool
  | .gewalt => true
  | .drohungMitGewalt => true
  | _ => false

/-- Gewalt oder gefährliche Drohung (§§ 249, 251). -/
def Mittel.gewaltOderGefaehrlicheDrohung : Mittel → Bool
  | .gewalt => true
  | m => m.istGefaehrlicheDrohung

/-- Was soll erreicht werden? -/
inductive Ziel where
  /-- Den Bundespräsidenten absetzen (§ 249). -/
  | absetzen
  /-- Nötigen oder hindern, die Befugnisse überhaupt oder in einem bestimmten Sinn auszuüben. -/
  | noetigenOderHindern
  deriving DecidableEq, Repr

/-- Das Stadium der Tat. -/
inductive Stadium where
  /-- Bloße Vorbereitung. -/
  | vorbereitung
  /-- Versuch (bei §§ 249, 250 schon ein Unternehmen nach § 242 Abs 2). -/
  | versuch
  /-- Vollendet. -/
  | vollendet
  deriving DecidableEq, Repr

/-- Der Sachverhalt. Wertungen haben die Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Der Adressat. -/
  adressat : Adressat
  /-- Das Mittel. -/
  mittel : Mittel
  /-- Das Ziel. -/
  ziel : Ziel
  /-- Das Stadium. -/
  stadium : Stadium
  /-- Die Befugnis, die ausgeübt werden soll, kommt dem Adressaten zu (abstrakter Aufgabenbereich, RS0127645; Rechtsfrage, RS0121897; Wertung des Aufrufers). Nur beim Ziel `noetigenOderHindern` gefragt; beim Absetzen gibt es keine auszuübende Befugnis. -/
  befugnisKommtZu : Wertung := .offen
  /-- Der Vorsatz liegt vor (Wertung). -/
  vorsatz : Wertung := .offen
  /-- Nur bei § 251: Die Tat ist eine schwere Nötigung (§ 106; Wertung). Sonst ohne Wirkung. -/
  schwereNoetigung : Wertung := .offen
  deriving Repr

/-- Die Prüfung der §§ 249 bis 251.

    @key p249/t1
    @key p250/t1
    @key p251/t1

    Zuerst die feststehenden Ausschlüsse (Adressat, Mittel, Ziel, Vorbereitung), dann Vorsatz und (nur beim Nötigen oder Hindern) Befugnis nach Kleene, damit eine feststehend fehlende Befugnis eine offene Wertung schlägt; bei § 251 die schwere Nötigung als Qualifikation. -/
def beurteile (s : Sachverhalt) : Ergebnis :=
  let mittelOk : Bool :=
    match s.adressat with
    | .bundespraesident => s.mittel.gewaltOderGefaehrlicheDrohung
    | .organ => s.mittel.gewaltOderDrohungMitGewalt
    | .mitglied => s.mittel.gewaltOderGefaehrlicheDrohung
    | .andere => false
  let zielOk : Bool :=
    match s.adressat with
    | .bundespraesident => true
    | _ => decide (s.ziel = .noetigenOderHindern)
  let befugnis : Wertung :=
    match s.ziel with
    | .absetzen => ja
    | .noetigenOderHindern => s.befugnisKommtZu
  if !mittelOk || !zielOk || s.stadium = .vorbereitung then .keinTatbestand
  else
    match und s.vorsatz befugnis with
    | nein => .keinTatbestand
    | offen => .offen
    | ja =>
      match s.adressat with
      | .mitglied =>
          match s.schwereNoetigung with
          | ja => .strafbar 12 120
          | nein => .strafbar 6 60
          | offen => .offen
      | _ => .strafbar 12 120

/-- Ein Sachverhalt, in dem alles feststeht (Beispiel): gewaltsame Nötigung des Bundespräsidenten (Versuch). -/
def vollerSachverhalt : Sachverhalt :=
  { adressat := .bundespraesident, mittel := .gewalt, ziel := .noetigenOderHindern, stadium := .versuch, befugnisKommtZu := .ja, vorsatz := .ja, schwereNoetigung := .nein }

/-- Befund (§ 249): Absetzen und Nötigen mit Gewalt oder Drohung (auch gefährlicher Drohung) haben den Rahmen von einem bis zu zehn Jahren; Versuch und Vollendung sind gleich. -/
theorem p249_beispiele :
    beurteile vollerSachverhalt = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with ziel := .absetzen } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with mittel := .drohungMitGewalt } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with mittel := .sonstigeGefaehrlicheDrohung } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with stadium := .vollendet } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with mittel := .keines } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with vorsatz := .offen } = .offen ∧
    beurteile { vollerSachverhalt with adressat := .andere } = .keinTatbestand := by
  decide

/-- Befund (§ 250): Nötigung eines Organs mit Gewalt oder Drohung mit Gewalt, einem bis zu zehn Jahren. -/
theorem p250_beispiele :
    beurteile { vollerSachverhalt with adressat := .organ } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with adressat := .organ, mittel := .drohungMitGewalt } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with adressat := .organ, mittel := .keines } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with adressat := .organ, vorsatz := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with adressat := .organ, vorsatz := .offen } = .offen := by
  decide

/-- Befund (§ 251): Nötigung eines Mitglieds mit Gewalt oder gefährlicher Drohung: sechs Monate bis fünf Jahre, bei schwerer Nötigung einem bis zu zehn Jahren; offene Schwere: offen. -/
theorem p251_beispiele :
    beurteile { vollerSachverhalt with adressat := .mitglied } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, schwereNoetigung := .ja } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, schwereNoetigung := .offen } = .offen ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, mittel := .sonstigeGefaehrlicheDrohung } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, stadium := .vollendet } = .strafbar 6 60 ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, vorsatz := .nein, schwereNoetigung := .ja } = .keinTatbestand := by
  decide

/-- **Satz (Wortlaut):** Eine gefährliche Drohung ohne Drohung mit Gewalt erfüllt § 249 und § 251, nicht § 250. -/
theorem drohung_unterschied :
    beurteile { vollerSachverhalt with adressat := .bundespraesident, mittel := .sonstigeGefaehrlicheDrohung } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with adressat := .organ, mittel := .sonstigeGefaehrlicheDrohung } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, mittel := .sonstigeGefaehrlicheDrohung } = .strafbar 6 60 := by
  decide

/-- **Satz (RS0092860):** Die Drohung mit Gewalt ist eine gefährliche Drohung; was § 250 erfasst, erfassen auch §§ 249 und 251 hinsichtlich des Mittels. -/
theorem drohung_mit_gewalt_ist_gefaehrliche_drohung (m : Mittel) (h : m.gewaltOderDrohungMitGewalt = true) : m.gewaltOderGefaehrlicheDrohung = true := by
  cases m <;> simp_all [Mittel.gewaltOderDrohungMitGewalt, Mittel.gewaltOderGefaehrlicheDrohung, Mittel.istGefaehrlicheDrohung]

/-- **Satz (§ 249):** Das Absetzen gibt es nur beim Bundespräsidenten; bei einem Organ oder einem Mitglied ist es kein Ziel dieser Normen. -/
theorem absetzen_nur_praesident :
    beurteile { vollerSachverhalt with adressat := .organ, ziel := .absetzen } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with adressat := .mitglied, ziel := .absetzen } = .keinTatbestand := by
  decide

/-- **Satz (§ 242 Abs 2):** Die bloße Vorbereitung ergibt keinen Tatbestand dieser Normen, was auch sonst feststeht oder offen ist. -/
theorem vorbereitung_kein_tatbestand (s : Sachverhalt) : beurteile { s with stadium := .vorbereitung } = .keinTatbestand := by
  simp [beurteile]

/-- **Satz (RS0127645, für § 251; Übertragung auf §§ 249, 250 als Analogie):** Kommt dem Adressaten die Befugnis, die er nötigen oder hindern will, gar nicht zu, gibt es keinen Tatbestand,
    auch wenn der Vorsatz offen ist. Beim Absetzen gibt es keine auszuübende Befugnis, das Feld ist dort ohne Wirkung. -/
theorem ohne_befugnis_kein_tatbestand (s : Sachverhalt) (h : s.ziel = .noetigenOderHindern) :
    beurteile { s with befugnisKommtZu := .nein } = .keinTatbestand := by
  unfold beurteile
  cases s.vorsatz <;> simp [h, und]

/-- **Satz (§ 249):** Beim Absetzen des Bundespräsidenten ist die Befugnis ohne Wirkung; auch eine verneinte oder offene Befugnis ändert das Ergebnis nicht. -/
theorem absetzen_ohne_befugnisfrage :
    beurteile { vollerSachverhalt with ziel := .absetzen, befugnisKommtZu := .nein } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with ziel := .absetzen, befugnisKommtZu := .offen } = .strafbar 12 120 ∧
    beurteile { vollerSachverhalt with befugnisKommtZu := .nein } = .keinTatbestand ∧
    beurteile { vollerSachverhalt with befugnisKommtZu := .offen } = .offen ∧
    beurteile { vollerSachverhalt with befugnisKommtZu := .offen, vorsatz := .nein } = .keinTatbestand := by
  decide

/-- **Satz (§ 251):** Die schwere Nötigung wirkt nur bei Mitgliedern; bei Bundespräsident und Organen ist das Feld ohne Wirkung. -/
theorem schwere_noetigung_nur_bei_mitglied (s : Sachverhalt) (w : Wertung) (h : s.adressat ≠ .mitglied) :
    beurteile { s with schwereNoetigung := w } = beurteile s := by
  unfold beurteile
  cases ha : s.adressat <;> simp_all

/-- Befund (§ 17): Alle drei Tatbestände sind Verbrechen (einem bis zehn Jahre; § 251 Grundrahmen sechs Monate bis fünf Jahre, fünf Jahre sind mehr als drei). -/
theorem verbrechen_vergehen :
    (beurteile vollerSachverhalt).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with adressat := .organ }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with adressat := .mitglied }).deliktsart = some .verbrechen ∧
    (beurteile { vollerSachverhalt with vorsatz := .nein }).deliktsart = none := by
  decide

end AustrianLawLean.StGB.AngriffeStaatsorgane
