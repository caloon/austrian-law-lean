import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Mitsprache und Einwilligung des Kindes: Ausbildung, medizinische Behandlung, Ehe, Deliktsfähigkeit (§§ 172, 173, 174, 176 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 172 (`NOR40192987`), § 173 (`NOR40192988`), § 174 (`NOR40146787`), § 176 (`NOR40192989`). Die Pflege und Erziehung als Inhalt der Obsorge (§ 160) steht in `ObsorgeInhalt`, die Geschäftsfähigkeit Minderjähriger (§ 170, § 171) in `Geschaeftsfaehigkeit`, der Schaden durch Deliktsunfähige (§§ 1308 bis 1310) in `Deliktsunfaehigkeit`.

Zitate:
* **§ 172 ABGB:** „Hat das entscheidungsfähige Kind seine Meinung über seine Ausbildung den Eltern erfolglos vorgetragen, so kann es das Gericht anrufen. Dieses hat nach sorgfältiger Abwägung der von den Eltern und dem Kind angeführten Gründe die zum Wohl des Kindes angemessenen Verfügungen zu treffen.“
* **§ 173 Abs 1 ABGB:** „Einwilligungen in medizinische Behandlungen kann das entscheidungsfähige Kind nur selbst erteilen; im Zweifel wird das Vorliegen dieser Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet. Mangelt es an der notwendigen Entscheidungsfähigkeit, so ist die Zustimmung der Person erforderlich, die mit der gesetzlichen Vertretung bei Pflege und Erziehung betraut ist.“
* **§ 173 Abs 2 ABGB:** „Willigt ein entscheidungsfähiges minderjähriges Kind in eine Behandlung ein, die gewöhnlich mit einer schweren oder nachhaltigen Beeinträchtigung der körperlichen Unversehrtheit oder der Persönlichkeit verbunden ist, so darf die Behandlung nur vorgenommen werden, wenn auch die Person zustimmt, die mit der gesetzlichen Vertretung bei Pflege und Erziehung betraut ist.“
* **§ 173 Abs 3 ABGB:** „Die Einwilligung des entscheidungsfähigen Kindes sowie die Zustimmung der Person, die mit Pflege und Erziehung betraut ist, sind nicht erforderlich, wenn die Behandlung so dringend notwendig ist, dass der mit der Einholung der Einwilligung oder der Zustimmung verbundene Aufschub das Leben des Kindes gefährden würde oder mit der Gefahr einer schweren Schädigung der Gesundheit verbunden wäre.“
* **§ 174 ABGB:** „Ein verheiratetes minderjähriges Kind steht hinsichtlich seiner persönlichen Verhältnisse einem Volljährigen gleich, solange die Ehe dauert.“
* **§ 176 ABGB:** „Soweit einem minderjährigen Kind nicht bereits früher ein Verschulden zugerechnet werden kann (§ 1310), wird es mit der Erreichung der Mündigkeit nach den schadensersatzrechtlichen Bestimmungen deliktsfähig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026 (Justiz, mit Text): `ris.py judikatur "ABGB §172"` (9 Treffer), `§173` (2), `§174` (9), `§176` (152); je die ersten zehn gelesen. VwGH und VfGH nicht abgefragt.
* **OGH RS0086105** (1Ob155/17a, 27. 9. 2017, `ECLI:AT:OGH0002:1963:RS0086105`, Normenkette nennt ABGB idF KindNamRÄG 2013 §172): »Keine offenbare Gesetzwidrigkeit, wenn die Untergerichte die Frage des Eintrittes eines neunzehnjährigen Mädchens in ein Kloster als "Berufswahl" behandelt haben.« Der Rechtssatz sagt nichts über die Voraussetzungen des Anrufungsrechts; das Modell verwertet ihn nicht.
* Die übrigen Treffer zu § 172 und alle zu §§ 173, 174 betreffen die gleichnumerierten Paragraphen der Fassung vor dem Kindschafts- und Namensrechts-Änderungsgesetz 2013 (väterliche Gewalt, Verlängerung der Minderjährigkeit, Entlassung aus der väterlichen Gewalt) und werden nicht verwertet. Die gelesenen Treffer zu § 176 betreffen den alten § 176 (Maßnahmen bei Gefährdung des Kindeswohls, heute §§ 181, 185) und nicht die Deliktsfähigkeit; auch sie werden nicht verwertet. Zur Einwilligung in die medizinische Behandlung und zur Deliktsfähigkeit liegt unter den gelesenen Treffern keine Rechtsprechung zur geltenden Fassung vor.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder als Wertung führt:**
* § 173 Abs 1 Satz 1: „im Zweifel wird das Vorliegen dieser Entscheidungsfähigkeit bei mündigen Minderjährigen vermutet“. Das Modell liest den Zweifel als offene Wertung der Entscheidungsfähigkeit und macht daraus bei einem mündigen Minderjährigen „ja“ (`vermutung_muendig`); bei einem Unmündigen bleibt die offene Wertung offen (`vermutung_unmuendig_offen`). Die Vermutung ist widerleglich: Steht die Entscheidungsfähigkeit fest, so ändert sie nichts (`vermutung_aendert_festes_nicht`). Das macht die Abbildung der offenen Wertung auf das Ergebnis nicht monoton (aus „offen“ wird „ja“, aus „nein“ bleibt „nein“); das ist die Wirkung einer Vermutung und kein Modellfehler.
* § 173 Abs 1 Satz 1 spricht vom entscheidungsfähigen Kind, Abs 2 vom entscheidungsfähigen minderjährigen Kind. Ob Abs 1 auch für volljährige „Kinder“ gilt, sagt der Wortlaut nicht; das Modell trifft für Volljährige keine Aussage (`erfordernis_volljaehrig_keine_aussage`).
* § 173 Abs 2: Ob eine Behandlung „gewöhnlich mit einer schweren oder nachhaltigen Beeinträchtigung der körperlichen Unversehrtheit oder der Persönlichkeit verbunden ist“, ist eine Wertung; das Modell führt sie als Eingabe und lässt das Ergebnis offen, solange sie offen ist (`schwere_offen_offen`).
* § 173 Abs 3: Ob der Aufschub „das Leben des Kindes gefährden würde oder mit der Gefahr einer schweren Schädigung der Gesundheit verbunden wäre“, ist ebenfalls eine Wertung. Ist sie offen, so hängt es davon ab, ob die Dringlichkeit besteht, ob eine Einwilligung oder Zustimmung erforderlich ist; das Modell antwortet dann nicht (`dringlichkeit_offen_offen`).
* § 173 Abs 1 Satz 2 verlangt „die Zustimmung“ der Person mit der gesetzlichen Vertretung bei Pflege und Erziehung; ob mehrere Obsorgeberechtigte gemeinsam zustimmen müssen, sagt § 173 nicht. Das Modell kennt nur die Zustimmung des Vertreters; die Aufteilung bei gemeinsamer Obsorge (§ 167, `KindVertretung`) bleibt dort.
* § 174: Der Wortlaut nennt „persönliche Verhältnisse“ nicht näher. Das Modell führt die Gleichstellung nur als Tatsache der Gleichstellung mit einem Volljährigen und leitet keine einzelne Folge daraus ab.
* § 176: „nach den schadensersatzrechtlichen Bestimmungen deliktsfähig“. Ob die Verantwortlichkeit eines Mündigen dem eines Volljährigen gleich ist oder nur dem Grunde nach besteht, sagt der Wortlaut nicht. Das Modell führt nur, ob die Deliktsfähigkeit besteht, und nicht, in welchem Umfang gehaftet wird.

## Befunde

* **§ 172: Das entscheidungsfähige Kind kann das Gericht anrufen, wenn es seine Meinung über seine Ausbildung den Eltern erfolglos vorgetragen hat (`gericht_anrufbar_gdw`, `gericht_ohne_vortrag_nicht`).**
* **§ 173 Abs 1: Bei Entscheidungsfähigkeit kann das Kind nur selbst einwilligen, sonst ist die Zustimmung des Vertreters erforderlich; bei einem Mündigen wird die Entscheidungsfähigkeit im Zweifel vermutet (`erfordernis_entscheidungsfaehig_leicht`, `erfordernis_nicht_entscheidungsfaehig`, `vermutung_muendig`).**
* **§ 173 Abs 2: Bei einer gewöhnlich schwer oder nachhaltig beeinträchtigenden Behandlung muss zur Einwilligung des entscheidungsfähigen Minderjährigen die Zustimmung des Vertreters treten (`erfordernis_entscheidungsfaehig_schwer`).**
* **§ 173 Abs 3: Bei dringender Behandlung sind weder Einwilligung noch Zustimmung erforderlich (`dringend_nichts_erforderlich`).**
* **§ 174: Ein verheiratetes minderjähriges Kind steht in persönlichen Verhältnissen einem Volljährigen gleich, solange die Ehe dauert (`verheiratet_gleichgestellt`, `unverheiratet_nicht_gleichgestellt`, `volljaehrig_stets_gleich`).**
* **§ 176: Ein Minderjähriger ist deliktsfähig, wenn ihm früher Verschulden zugerechnet werden kann oder er mündig ist (`deliktsfaehig_ab_14`, `deliktsfaehig_frueher`, `deliktsunfaehig_unter_14`).**

**Annahmen:** (1) Das Alter ist das in vollendeten Lebensjahren; „mündig“ heißt 14 oder älter, „minderjährig“ unter 18 (§ 21 Abs 2, siehe `Geschaeftsfaehigkeit`). (2) Die Entscheidungsfähigkeit, die Schwere der Behandlung, die Dringlichkeit und die frühere Zurechenbarkeit sind Wertungen, die als Eingabe kommen. (3) Das Ergebnis `none` bei der Einwilligung heißt: Das Modell weiß es nicht (offene Wertung, Volljähriger). (4) Der Eintritt der Mündigkeit liegt nach der Annahme (1) mit dem 14. Geburtstag, die Rechtsgrundlage dafür ist § 21 Abs 2 und nicht § 176.

## Nicht modelliert

* § 172: Inhalt der „angemessenen Verfügungen“ des Gerichts, die „sorgfältige Abwägung“ und das Verfahren; was zur „Ausbildung“ zählt (die Rechtsprechung des Treffers RS0086105 behandelt den Klostereintritt als Berufswahl, sagt aber nichts über die Voraussetzungen der Anrufung).
* § 173: der Begriff der „medizinischen Behandlung“, die Bestimmung der Entscheidungsfähigkeit im Einzelfall, die Folgen einer Behandlung ohne die erforderliche Einwilligung (Haftung, Strafrecht), die Regeln über die Einwilligung des Volljährigen und die Entscheidung bei Widerspruch zwischen Kind und Vertreter.
* § 174: die Voraussetzungen der Eheschließung eines Minderjährigen (nicht in dem Dokument geregelt) und die einzelnen persönlichen Verhältnisse, auf die sich die Gleichstellung bezieht.
* § 176: die schadensersatzrechtlichen Bestimmungen selbst (Verschulden, Haftung, Billigkeitsersatz); § 1310 siehe `Deliktsunfaehigkeit`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 172, 173, 174, 176 ABGB, OGH RS0086105 | `gericht_anrufbar_gdw`, `vermutung_muendig`, `erfordernis_entscheidungsfaehig_schwer`, `dringend_nichts_erforderlich`, `deliktsfaehig_ab_14`

namespace AustrianLawLean.ABGB.KindEinwilligung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Geschaeftsfaehigkeit (minderjaehrig unmuendig)

/-! ## Ausbildung (§ 172 ABGB) -/

/-- § 172: Das Kind kann das Gericht anrufen, wenn es entscheidungsfähig ist und seine
Meinung den Eltern erfolglos vorgetragen hat. Die Entscheidungsfähigkeit ist eine Wertung. -/
def gerichtAnrufbar (entscheidungsfaehig : Wertung) (erfolglosVorgetragen : Bool) : Wertung :=
  und entscheidungsfaehig (ofBool erfolglosVorgetragen)

theorem gericht_anrufbar_gdw (e : Wertung) (v : Bool) :
    gerichtAnrufbar e v = ja ↔ e = ja ∧ v = true := by
  cases e <;> cases v <;> simp [gerichtAnrufbar, und, ofBool]

/-- Ohne erfolglosen Vortrag ist das Anrufungsrecht ausgeschlossen, auch wenn die
Entscheidungsfähigkeit offen ist. -/
theorem gericht_ohne_vortrag_nicht (e : Wertung) :
    gerichtAnrufbar e false = nein := by
  cases e <;> simp [gerichtAnrufbar, und, ofBool]

/-! ## Medizinische Behandlung (§ 173 ABGB) -/

/-- § 173 Abs 1 Satz 1: Die Entscheidungsfähigkeit eines Minderjährigen. Ist sie offen und
ist der Minderjährige mündig, so wird sie vermutet; sonst bleibt die Wertung, wie sie ist. -/
def entscheidungsfaehigkeit (alter : Nat) (w : Wertung) : Wertung :=
  match w with
  | offen => if minderjaehrig alter && !unmuendig alter then ja else offen
  | w => w

/-- Wen die Behandlung braucht. -/
inductive Zustimmung where
  /-- Nur die Einwilligung des Kindes. -/
  | nurKind
  /-- Nur die Zustimmung des gesetzlichen Vertreters bei Pflege und Erziehung. -/
  | nurVertreter
  /-- Einwilligung des Kindes und Zustimmung des Vertreters. -/
  | kindUndVertreter
  /-- Weder Einwilligung noch Zustimmung (Abs 3). -/
  | keine
  deriving DecidableEq, Repr

/-- § 173: Was für die Behandlung eines Minderjährigen erforderlich ist. `none` heißt:
das Modell weiß es nicht (offene Wertung) oder trifft keine Aussage (Volljähriger). -/
def erfordernis (alter : Nat) (ef schwer dringend : Wertung) : Option Zustimmung :=
  if !minderjaehrig alter then none
  else match dringend with
    | ja => some .keine
    | offen => none
    | nein =>
      match entscheidungsfaehigkeit alter ef with
      | nein => some .nurVertreter
      | offen => none
      | ja =>
        match schwer with
        | ja => some .kindUndVertreter
        | nein => some .nurKind
        | offen => none

theorem vermutung_muendig (alter : Nat) (h1 : 14 ≤ alter) (h2 : alter < 18) :
    entscheidungsfaehigkeit alter offen = ja := by
  simp [entscheidungsfaehigkeit, minderjaehrig, unmuendig]
  omega

theorem vermutung_unmuendig_offen (alter : Nat) (h : alter < 14) :
    entscheidungsfaehigkeit alter offen = offen := by
  simp [entscheidungsfaehigkeit, minderjaehrig, unmuendig]
  omega

theorem vermutung_aendert_festes_nicht (alter : Nat) (w : Wertung) (h : w ≠ offen) :
    entscheidungsfaehigkeit alter w = w := by
  cases w <;> simp_all [entscheidungsfaehigkeit]

/-- Abs 3: Bei dringender Behandlung ist nichts erforderlich, gleich wie die übrigen
Wertungen ausfallen. -/
theorem dringend_nichts_erforderlich (alter : Nat) (h : alter < 18) (ef schwer : Wertung) :
    erfordernis alter ef schwer ja = some .keine := by
  simp [erfordernis, minderjaehrig, h]

/-- Abs 1 Satz 2: Fehlt die Entscheidungsfähigkeit, so genügt die Zustimmung des
Vertreters; die Schwere der Behandlung ändert daran nichts. -/
theorem erfordernis_nicht_entscheidungsfaehig (alter : Nat) (h : alter < 18) (schwer : Wertung) :
    erfordernis alter nein schwer nein = some .nurVertreter := by
  simp [erfordernis, minderjaehrig, h, entscheidungsfaehigkeit]

/-- Abs 1 Satz 1: Das entscheidungsfähige Kind willigt allein ein, wenn die Behandlung
nicht gewöhnlich schwer oder nachhaltig beeinträchtigt. -/
theorem erfordernis_entscheidungsfaehig_leicht (alter : Nat) (h : alter < 18) :
    erfordernis alter ja nein nein = some .nurKind := by
  simp [erfordernis, minderjaehrig, h, entscheidungsfaehigkeit]

/-- Abs 2: Bei gewöhnlich schwerer oder nachhaltiger Beeinträchtigung braucht es auch die
Zustimmung des Vertreters. -/
theorem erfordernis_entscheidungsfaehig_schwer (alter : Nat) (h : alter < 18) :
    erfordernis alter ja ja nein = some .kindUndVertreter := by
  simp [erfordernis, minderjaehrig, h, entscheidungsfaehigkeit]

/-- Ist die Schwere offen, so antwortet das Modell nicht. -/
theorem schwere_offen_offen (alter : Nat) (h : alter < 18) :
    erfordernis alter ja offen nein = none := by
  simp [erfordernis, minderjaehrig, h, entscheidungsfaehigkeit]

/-- Ist die Dringlichkeit offen, so antwortet das Modell nicht. -/
theorem dringlichkeit_offen_offen (alter : Nat) (ef schwer : Wertung) :
    erfordernis alter ef schwer offen = none := by
  simp [erfordernis]

/-- Für Volljährige trifft § 173 im Modell keine Aussage. -/
theorem erfordernis_volljaehrig_keine_aussage (alter : Nat) (h : 18 ≤ alter)
    (ef schwer dringend : Wertung) :
    erfordernis alter ef schwer dringend = none := by
  have h' : ¬ alter < 18 := by omega
  simp [erfordernis, minderjaehrig, h']

/-- Ein Mündiger mit offener Entscheidungsfähigkeit gilt als entscheidungsfähig; bei einer
nicht schweren Behandlung willigt er also allein ein. -/
theorem muendig_im_zweifel_allein (alter : Nat) (h1 : 14 ≤ alter) (h2 : alter < 18) :
    erfordernis alter offen nein nein = some .nurKind := by
  have h3 : ¬ alter < 14 := by omega
  simp [erfordernis, minderjaehrig, unmuendig, entscheidungsfaehigkeit, h2, h3]

/-- Ein Unmündiger mit offener Entscheidungsfähigkeit: Das Modell weiß es nicht. -/
theorem unmuendig_im_zweifel_offen (alter : Nat) (h : alter < 14) :
    erfordernis alter offen nein nein = none := by
  have h2 : alter < 18 := by omega
  simp [erfordernis, minderjaehrig, unmuendig, entscheidungsfaehigkeit, h2, h]

/-! ## Ehe (§ 174 ABGB) -/

/-- § 174: Einem Volljährigen gleichgestellt in persönlichen Verhältnissen ist, wer
volljährig ist oder als Minderjähriger verheiratet ist, solange die Ehe dauert. -/
def gleichVolljaehrig (alter : Nat) (eheBesteht : Bool) : Bool :=
  !minderjaehrig alter || eheBesteht

theorem verheiratet_gleichgestellt (alter : Nat) :
    gleichVolljaehrig alter true = true := by
  simp [gleichVolljaehrig]

theorem unverheiratet_nicht_gleichgestellt (alter : Nat) (h : alter < 18) :
    gleichVolljaehrig alter false = false := by
  simp [gleichVolljaehrig, minderjaehrig, h]

theorem volljaehrig_stets_gleich (alter : Nat) (h : 18 ≤ alter) (ehe : Bool) :
    gleichVolljaehrig alter ehe = true := by
  have h' : ¬ alter < 18 := by omega
  simp [gleichVolljaehrig, minderjaehrig, h']

/-! ## Deliktsfähigkeit (§ 176 ABGB) -/

/-- § 176: Deliktsfähig ist, wem früher Verschulden zugerechnet werden kann (§ 1310) oder
wer mündig ist. -/
def deliktsfaehig (alter : Nat) (frueherZurechenbar : Wertung) : Wertung :=
  oder frueherZurechenbar (ofBool (14 ≤ alter))

theorem deliktsfaehig_ab_14 (alter : Nat) (h : 14 ≤ alter) (w : Wertung) :
    deliktsfaehig alter w = ja := by
  cases w <;> simp [deliktsfaehig, oder, ofBool, h]

theorem deliktsfaehig_frueher (alter : Nat) :
    deliktsfaehig alter ja = ja := by
  simp [deliktsfaehig, oder]

theorem deliktsunfaehig_unter_14 (alter : Nat) (h : alter < 14) :
    deliktsfaehig alter nein = nein := by
  have h' : ¬ 14 ≤ alter := by omega
  simp [deliktsfaehig, oder, ofBool, h']

/-- Unter 14 bleibt die Deliktsfähigkeit offen, wenn die frühere Zurechenbarkeit offen ist. -/
theorem deliktsfaehig_unter_14_offen (alter : Nat) (h : alter < 14) :
    deliktsfaehig alter offen = offen := by
  have h' : ¬ 14 ≤ alter := by omega
  simp [deliktsfaehig, oder, ofBool, h']

/-! ## Beispiele -/

example : erfordernis 13 offen nein nein = none := by decide
example : erfordernis 14 offen nein nein = some .nurKind := by decide
example : erfordernis 17 ja ja nein = some .kindUndVertreter := by decide
example : erfordernis 12 nein ja nein = some .nurVertreter := by decide
example : erfordernis 12 nein ja ja = some .keine := by decide
example : erfordernis 18 ja ja nein = none := by decide
example : gleichVolljaehrig 17 true = true := by decide
example : gleichVolljaehrig 17 false = false := by decide
example : deliktsfaehig 13 nein = nein := by decide
example : deliktsfaehig 14 nein = ja := by decide

end AustrianLawLean.ABGB.KindEinwilligung
