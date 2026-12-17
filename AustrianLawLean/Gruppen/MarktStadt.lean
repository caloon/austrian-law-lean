import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Markt- und Stadterhebungen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Gruppe `markt-stadterhebung` (Seite „Kleine Vorschriften“) besteht aus den Rechtsakten der Länder,
mit denen eine Gemeinde die Bezeichnung ‚Marktgemeinde‘ oder ‚Stadtgemeinde‘ (in Salzburg: ‚Markt‘ oder ‚Stadt‘) erhält: im Burgenland, in Salzburg, in Tirol und in
Vorarlberg die Verordnungen der Landesregierung und die Gesetze der Landtage, die das RIS als eigene Vorschrift führt (Kurztitel ‚Verleihung des Rechtes zur Führung der Bezeichnung …‘,
‚Stadterhebung …‘, ‚Erklärung … zum Markt‘, ‚Erhebung … zur Stadtgemeinde‘). Das Schema ist starr: je Rechtsakt das Land, die Art (Verordnung, Kundmachung, Gesetz, Beschluss),
die Fundstelle im Landesgesetzblatt, der Tag der Erlassung nach dem Titel, der Tag der Kundmachung (der Ausgabetag des Landesgesetzblatts, nicht das Inkrafttreten im RIS), das Inkrafttreten
nach dem RIS und nach dem Wortlaut, die Rechtsgrundlage laut Eingang, die Gemeinde und ihre Bezeichnung (je Rechtsakt eine oder, bei den Weiterverleihungen im Burgenland, viele).
Die Instanzen stehen in `AustrianLawLean/Gruppen/MarktStadtDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in
`AustrianLawLean/Gruppen/MarktStadtPruefung.lean`. Diese Datei hat nur Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Die Rechtsakte stehen nicht einzeln unter `stand/`; dort stehen nur die Normen, die sie ermächtigen und kundmachen (`stand/Bgld-GemO-2003-20000221.json`, `stand/Sbg-GdO-2019-20001240.json`, `stand/TGO-2001-20000101.json`,
`stand/Vbg-GG-20000047.json` und die Verlautbarungsnormen: `stand/Bgld-L-VG-10000141.json` (Art 35), `stand/Sbg-L-VerlautG-20000379.json`, `stand/T-L-VerlautG-2021-20000888.json`, `stand/Vbg-KundmG-20000033.json`).

Fassung: RIS (Landesrecht konsolidiert), im RIS abgerufen für den Stichtag 16. Dezember 2026; es gibt zu jeder Norm nur die hier genannte Fassung im RIS.
Zitate (Rechtsgrundlage):

* **§ 3 Bgld. Gemeindeordnung 2003 (`LBG40004107`, in Kraft seit 13. 8. 2003):** „(1) Gemeinden, denen für die nähere Umgebung größere wirtschaftliche Bedeutung zukommt, kann die Landesregierung über Antrag des Gemeinderats durch Verordnung das Recht zur Führung der Bezeichnung „Marktgemeinde” verleihen. (2) Gemeinden, die durch ihre Wirtschaftsstruktur, durch ihre kulturellen Einrichtungen, durch ihre Einwohnerzahl oder verkehrsmäßige Lage für die weitere Umgebung besondere Bedeutung erlangt haben, kann die Landesregierung über Antrag des Gemeinderats durch Verordnung das Recht zur Führung der Bezeichnung “Stadtgemeinde” verleihen.“
* **§ 2 Abs 2 Salzburger Gemeindeordnung 2019 (`LSB40023417`, in Kraft seit 1. 1. 2020):** „(2) Gemeinden, denen besondere Bedeutung zukommt, können nach ihrer Anhörung durch Verordnung der Landesregierung zum Markt erklärt werden. Gemeinden, denen eine überragende Bedeutung zukommt, können nach ihrer Anhörung durch Landesgesetz zur Stadt erhoben werden.“
* **§ 10 Abs 2 Tiroler Gemeindeordnung 2001 (`LTI40046668`, Fassung ab 1. 1. 2022):** „(2) Die Landesregierung kann einer Gemeinde von besonderer regionaler Bedeutung mit Verordnung die Bezeichnung „Marktgemeinde“ verleihen. Die Bezeichnung „Stadtgemeinde“ wird durch Landesgesetz verliehen.“
* **§ 13 Vorarlberger Gemeindegesetz (`LVB40000617`, Fassung seit 31. 12. 1965, zuletzt kundgemacht LGBl. Nr. 40/1985):** „(1) Gemeinden, die wegen ihrer Einwohnerzahl oder sonst für einen größeren über das Gemeindegebiet hinausgehenden Bereich eine hervorragende Bedeutung besitzen, kann die Landesregierung durch Verordnung das Recht zur Führung der Bezeichnung „Stadt“ verleihen. (2) Gemeinden, die wegen ihrer Einwohnerzahl oder sonst für einen über das Gemeindegebiet hinausgehenden Bereich eine besondere Bedeutung besitzen, kann die Landesregierung durch Verordnung das Recht zur Führung der Bezeichnung „Marktgemeinde“ verleihen.“
* **Art 35 Abs 2 Burgenländisches Landes-Verfassungsgesetz (`LBG40015243`, ab 18. 12. 2013):** „(2) Die verbindliche Kraft von Landesgesetzen, Staatsverträgen und Vereinbarungen gemäß Art. 80 sowie Verordnungen der Landesregierung und der Landeshauptfrau oder des Landeshauptmannes beginnt, wenn nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt und erstreckt sich, wenn nicht ausdrücklich anderes bestimmt wird, auf das gesamte Landesgebiet.“
* **§ 9 Salzburger Landes-Verlautbarungsgesetz (`LSB40006566`, ab 1. 4. 2005):** „Alle im Landesgesetzblatt enthaltenen Rechtsvorschriften treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist und ausgenommen Verlautbarungen nach den §§ 2 Abs. 1 lit. b und c, Abs. 2 lit. b und c sowie 6 Abs. 2, nach Ablauf des Tages in Kraft, an dem sie zur Abfrage freigegeben werden.“
* **§ 17 Abs 1 Tiroler Landes-Verlautbarungsgesetz 2021 (`LTI40046653`, ab 1. 1. 2022):** „(1) Die rechtsverbindliche Wirkung von Verlautbarungen im Landesgesetzblatt, im Verordnungsblatt für Tirol und im Verordnungsblatt für den Bezirk beginnt, wenn in der Verlautbarung oder durch Gesetz nicht ausdrücklich anderes bestimmt ist, mit dem Ablauf des Tages der Kundmachung.“
* **§ 9 Vorarlberger Kundmachungsgesetz (`LVB40000476`, ab 1. 1. 2015):** „Alle Rechtsvorschriften treten, wenn nicht ausdrücklich etwas anderes bestimmt ist, mit Ablauf des Tages ihrer Kundmachung in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Was die Normen nicht sagen.** Keine der vier Gemeindeordnungen nennt eine Mindestzahl an Einwohnern oder eine Frist; die Voraussetzungen sind unbestimmte Rechtsbegriffe (‚größere wirtschaftliche Bedeutung‘,
‚besondere Bedeutung‘) und nicht Gegenstand eines Satzes. Die Gemeindeordnung von 1965 (LGBl. Nr. 37/1965), nach der im Burgenland die meisten Verordnungen ergingen, steht nicht im RIS, ebenso nicht die Salzburger
Gemeindeordnungen 1976 und 1994 und die Tiroler Fassungen vor 2022. **Wo die Norm, nach der ein Rechtsakt erging, nicht im RIS steht, sind die Rechtssätze `offen`, nicht `nein`.** Alle Verlautbarungsgesetze lassen
‚ausdrücklich anderes‘ zu: Ein Inkrafttreten vor der Kundmachung ist deshalb kein Verstoß gegen sie (`inkraftNachKundmachung` ist ein Hinweis).

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist:

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Landesgesetzblatt zu prüfen): die Form des Rechtsakts je Stufe (`formPasst`: Verordnung der Landesregierung oder Landesgesetz), die verliehene Bezeichnung
  (`bezeichnungPasst`) und das Inkrafttreten ohne eigenen Tag am Folgetag der Kundmachung (`inkraftRegel`). Anwendbar nur, soweit die Norm im RIS steht (`Land.grundlageBeginn`, `Land.verlautbarungBeginn`), sonst `offen`.
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß): der Eingang nennt einen anderen Absatz als den für die Stufe (`grundlageAbsatzPasst`), die Fundstelle der Gemeindeordnung im Eingang weicht von der Mehrheit ab
  (`ordnungFundstelle`), das Inkrafttreten liegt nicht nach der Kundmachung (`inkraftNachKundmachung`) oder nicht nach der Erlassung (`inkraftNachErlass`), die Gemeinde im Titel heißt anders als im Wortlaut
  (`gemeindeImTitel`), die Gemeinde hat dieselbe Stufe mehrmals erhalten (`einzigeVerleihung`) oder eine Stadt ist keine Marktgemeinde im Bestand (`stadtNachMarkt`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS): das Inkrafttreten im RIS ist der Tag, den der Wortlaut nennt (`inkraftWieWortlaut`), die Erlassung liegt nicht nach der Kundmachung (`erlassenVorKundmachung`), die Stufe im Titel ist die Stufe im Wortlaut (`stufeWieTitel`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen oder das RIS hat sie nicht) und ‚nicht anwendbar‘ (die Norm steht nicht im RIS, die Stufe passt nicht zum Satz).

## Befunde

Siehe `AustrianLawLean/Gruppen/MarktStadtPruefung.lean`.

## Nicht modelliert

* Ob die Voraussetzungen der Gemeindeordnung (Bedeutung der Gemeinde) vorlagen und ob der Gemeinderat die Verleihung beantragt hat (§ 3 Bgld. GemO 2003: ‚über Antrag des Gemeinderats‘): steht in keinem Rechtsakt.
* Die Gemeindestrukturverbesserung im Burgenland (1971) und andere Vereinigungen: Die Weiterverleihungen vom 24. 1. 1973 sind als eigene Rechtsakte mit mehreren Gemeinden erfasst, die Rechtsfolge der Vereinigung nicht.
* Bezeichnungen, die vor dem ältesten Rechtsakt der Gruppe erworben wurden, und Bezeichnungen, die auf andere Weise als durch einen Rechtsakt dieser Gruppe entstanden (Gesetze über Gemeindevereinigungen, Namensänderungen: Gruppe
  nicht enthalten, siehe Bericht).
* Rechtsakte der übrigen Länder (Kärnten, Niederösterreich, Oberösterreich, Steiermark, Wien): im RIS-Bestand der Gruppe kein Titel dieser Art, siehe Bericht.
* Der Wortlaut der Gemeindeordnung 1965 und anderer nicht im RIS stehender Fassungen: Sätze darüber sind `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Markt- und Stadterhebungen der Länder (Gemeindeordnungen BGLD, SBG, T, VBG) | `formPasst`, `bezeichnungPasst`, `inkraftRegel`, `stadtNachMarkt`, `einzigeVerleihung`

namespace AustrianLawLean.Gruppen.MarktStadt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Land, dessen Landesgesetzblatt den Rechtsakt kundmacht. -/
inductive Land where
  | burgenland
  | salzburg
  | tirol
  | vorarlberg
  deriving DecidableEq, Repr

/-- Die Stufe: Markt (Marktgemeinde, in Salzburg ‚Markt‘) oder Stadt (Stadtgemeinde, in Salzburg und Vorarlberg ‚Stadt‘). -/
inductive Stufe where
  | markt
  | stadt
  deriving DecidableEq, Repr

/-- Die Art des Rechtsakts, wie der Titel im RIS sie nennt: Verordnung (der Landesregierung), Kundmachung (der Landesregierung über einen Beschluss, Salzburg 1987 und 2000), Gesetz (des Landtags)
oder Beschluss (des Landtags, Burgenland 1964). -/
inductive AktArt where
  | verordnung
  | kundmachung
  | gesetz
  | beschluss
  deriving DecidableEq, Repr

/-- Eine Fundstelle im Landesgesetzblatt: Nummer und, wo der Wortlaut sie nennt, das Jahr (‚LGBl. Nr. 55‘ ohne Jahr bei der Gemeindeordnung 2003). -/
structure LgblRef where
  nr : Nat
  jahr : Option Nat
  deriving DecidableEq, Repr

/-- Die Gemeindeordnung (oder das Gemeindegesetz), auf die der Eingang sich beruft, so wie sie im Wortlaut heißt. Im RIS stehen nur `bgld2003`, `sbg2019`, `tgo2001` und `vbg1985`;
die übrigen (`bgld1965`, `sbg1976`, `sbg1994`) nicht (siehe `Ordnung.belegt`). -/
inductive Ordnung where
  | bgld1965
  | bgld2003
  | sbg1976
  | sbg1994
  | sbg2019
  | tgo2001
  | vbg1985
  deriving DecidableEq, Repr

/-- Was der Wortlaut über das Inkrafttreten sagt: einen Tag (`am`, auch ‚mit Wirksamkeit vom‘), einen rückwirkenden Tag, ‚mit dem der Kundmachung folgenden Tag‘ oder ‚mit Ablauf des Tages der Kundmachung‘
(`folgetag`), oder nichts (`keine`: kein Satz im Wortlaut; es gilt die Regel des Verlautbarungsgesetzes). -/
inductive InkraftText where
  | am (tag : Datum)
  | rueckwirkend (tag : Datum)
  | folgetag
  | keine
  deriving DecidableEq, Repr

/-- Die Rechtsgrundlage laut Eingang (‚Auf Grund des § 3 Abs. 1 der Burgenländischen Gemeindeordnung, LGBl. Nr. 37/1965‘): die Gemeindeordnung, Paragraph, Absatz (`none`: der Eingang nennt keinen Absatz)
und die Fundstelle, wie der Eingang sie schreibt (auch mit Schreibfehler, etwa ‚37/2965‘). -/
structure Grundlage where
  ordnung : Ordnung
  paragraph : Nat
  absatz : Option Nat
  fundstelle : Option LgblRef
  deriving DecidableEq, Repr

/-- Eine Verleihung: die Gemeinde, wie der Wortlaut sie schreibt, die Stufe, die verliehene Bezeichnung wörtlich (‚Marktgemeinde‘, ‚Stadtgemeinde‘, ‚Markt‘, ‚Stadt‘), die Stufe, die die Gemeinde
nach dem Wortlaut schon hat (`vorher`: ‚Die Marktgemeinde X wird …‘, ‚Marktgemeinde X … zur Stadt erhoben‘), ob der Wortlaut ‚weiterverleiht‘ (Burgenland 1973) und der Bezirk (wo der Wortlaut ihn nennt). -/
structure Verleihung where
  gemeinde : String
  stufe : Stufe
  bezeichnung : String
  vorher : Option Stufe
  weiter : Bool
  bezirk : Option String
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: ein Rechtsakt. `titel` ist der Kurztitel des RIS; `lgbl` die Fundstelle; `erlassen` der Tag, den der Titel nennt (‚vom 25. Jänner 2000‘; `none`, wo er keinen nennt);
`kundmachung` der Tag der Ausgabe des Landesgesetzblatts (`none`, wo das RIS ihn nicht liefert); `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` das, was der Wortlaut sagt (`none`: nicht gelesen);
`titelStufe` und `titelGemeinde` die Stufe und die Gemeinde im Titel (`none`: der Titel nennt sie nicht, etwa bei den Weiterverleihungen an mehrere Gemeinden); `grundlage` die Rechtsgrundlage laut Eingang
(`none`: kein Eingang oder nicht gelesen); `verleihungen` die Verleihungen laut Wortlaut (leer: nicht gelesen). -/
structure Rechtsakt where
  titel : String
  land : Land
  art : AktArt
  lgbl : Option LgblRef
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  erlassen : Option Datum
  kundmachung : Option Datum
  inkraft : Option Datum
  inkraftText : Option InkraftText
  titelStufe : Option Stufe
  titelGemeinde : Option String
  grundlage : Option Grundlage
  verleihungen : List Verleihung
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Rechtsakt) (p : Rechtsakt → Wertung) (w : Wertung) : Nat :=
  (l.filter fun a => p a == w).length

/-- Anzahl der Ergebnisse `w` in einer Ergebnisliste. -/
def anzahl (l : List Wertung) (w : Wertung) : Nat := (l.filter (· == w)).length

/-! ## Die Normen, soweit sie im RIS stehen -/

/-- Der erste Tag der Fassung der Gemeindeordnung, die das RIS führt und die diese Datei zitiert: Burgenland 13. 8. 2003 (`LBG40004107`), Salzburg 1. 1. 2020 (`LSB40023417`), Tirol 1. 1. 2022
(`LTI40046668`), Vorarlberg 31. 12. 1965 (`LVB40000617`). Ein Rechtsakt, der vor diesem Tag erlassen wurde, ist nach einer Fassung ergangen, die hier nicht gelesen ist: Die Rechtssätze darüber sind dort `offen`. -/
def Land.grundlageBeginn : Land → Datum
  | .burgenland => ⟨2003, 8, 13⟩
  | .salzburg => ⟨2020, 1, 1⟩
  | .tirol => ⟨2022, 1, 1⟩
  | .vorarlberg => ⟨1965, 12, 31⟩

/-- Der erste Tag der Fassung der Verlautbarungsnorm, die das RIS führt: Burgenland 18. 12. 2013 (Art 35 Abs 2 L-VG, `LBG40015243`), Salzburg 1. 4. 2005 (§ 9 Landes-Verlautbarungsgesetz, `LSB40006566`),
Tirol 1. 1. 2022 (§ 17 Abs 1 Landes-Verlautbarungsgesetz 2021, `LTI40046653`), Vorarlberg 1. 1. 2015 (§ 9 Kundmachungsgesetz, `LVB40000476`). -/
def Land.verlautbarungBeginn : Land → Datum
  | .burgenland => ⟨2013, 12, 18⟩
  | .salzburg => ⟨2005, 4, 1⟩
  | .tirol => ⟨2022, 1, 1⟩
  | .vorarlberg => ⟨2015, 1, 1⟩

/-- Die Form, die die Gemeindeordnung für die Stufe verlangt: im Burgenland und in Vorarlberg für beide Stufen die Verordnung der Landesregierung, in Salzburg und Tirol für den Markt die Verordnung der Landesregierung,
für die Stadt das Landesgesetz (§ 2 Abs 2 Sbg GdO 2019, § 10 Abs 2 TGO 2001). -/
def Land.form : Land → Stufe → AktArt
  | .burgenland, _ => .verordnung
  | .salzburg, .markt => .verordnung
  | .salzburg, .stadt => .gesetz
  | .tirol, .markt => .verordnung
  | .tirol, .stadt => .gesetz
  | .vorarlberg, _ => .verordnung

/-- Die Bezeichnung, die die Gemeindeordnung für die Stufe nennt: ‚Marktgemeinde‘ und ‚Stadtgemeinde‘ (Burgenland, Tirol), ‚Marktgemeinde‘ und ‚Stadt‘ (Vorarlberg, § 13 Abs 1 und 2), in Salzburg ‚zum Markt erklärt‘ und
‚zur Stadt erhoben‘ (§ 2 Abs 2): ‚Markt‘ und ‚Stadt‘. -/
def Land.bezeichnung : Land → Stufe → String
  | .burgenland, .markt => "Marktgemeinde"
  | .burgenland, .stadt => "Stadtgemeinde"
  | .salzburg, .markt => "Markt"
  | .salzburg, .stadt => "Stadt"
  | .tirol, .markt => "Marktgemeinde"
  | .tirol, .stadt => "Stadtgemeinde"
  | .vorarlberg, .markt => "Marktgemeinde"
  | .vorarlberg, .stadt => "Stadt"

/-- Paragraph und Absatz der Ermächtigung nach der Gemeindeordnung, die im RIS steht, für die Stufe: Burgenland § 3 Abs 1 (Markt) und Abs 2 (Stadt), Salzburg § 2 Abs 2, Tirol § 10 Abs 2,
Vorarlberg § 13 Abs 2 (Markt) und Abs 1 (Stadt). -/
def Land.ermaechtigung : Land → Stufe → Nat × Nat
  | .burgenland, .markt => (3, 1)
  | .burgenland, .stadt => (3, 2)
  | .salzburg, _ => (2, 2)
  | .tirol, _ => (10, 2)
  | .vorarlberg, .markt => (13, 2)
  | .vorarlberg, .stadt => (13, 1)

/-- Die Gemeindeordnung steht im RIS (die vier, die diese Datei zitiert). -/
def Ordnung.belegt : Ordnung → Bool
  | .bgld2003 | .sbg2019 | .tgo2001 | .vbg1985 => true
  | _ => false

/-- Das Land der Gemeindeordnung. -/
def Ordnung.land : Ordnung → Land
  | .bgld1965 | .bgld2003 => .burgenland
  | .sbg1976 | .sbg1994 | .sbg2019 => .salzburg
  | .tgo2001 => .tirol
  | .vbg1985 => .vorarlberg

/-! ## Form, Bezeichnung und Eingang -/

/-- Der Rechtsakt ist nach der Fassung der Gemeindeordnung ergangen, die das RIS führt (erlassen nicht vor dem Beginn dieser Fassung); sonst nicht anwendbar. -/
def Rechtsakt.nachRisFassung (a : Rechtsakt) : Bool :=
  match a.erlassen with
  | some e => !Datum.lt e a.land.grundlageBeginn
  | none => false

/-- **Rechtssatz (Form, § 3 Bgld. GemO 2003, § 2 Abs 2 Sbg GdO 2019, § 10 Abs 2 TGO 2001, § 13 Vorarlberger Gemeindegesetz):** Der Rechtsakt hat die Form, die die Gemeindeordnung für die Stufe verlangt
(Verordnung der Landesregierung, für die Stadt in Salzburg und Tirol Landesgesetz): `ja`; sonst `nein` (Verstoß, ein Kandidat). `offen`, wo der Rechtsakt vor der Fassung ergangen ist, die das RIS führt, und wo keine Verleihung gelesen ist. -/
def formPasst (a : Rechtsakt) : Wertung :=
  if !a.nachRisFassung || a.verleihungen.isEmpty then offen
  else ofBool (a.verleihungen.all fun v => a.art == a.land.form v.stufe)

/-- **Rechtssatz (Bezeichnung):** Die verliehene Bezeichnung ist die, die die Gemeindeordnung für die Stufe nennt (`Land.bezeichnung`): `ja`; sonst `nein` (Verstoß). `offen` wie bei `formPasst`. -/
def bezeichnungPasst (a : Rechtsakt) : Wertung :=
  if !a.nachRisFassung || a.verleihungen.isEmpty then offen
  else ofBool (a.verleihungen.all fun v => v.bezeichnung == a.land.bezeichnung v.stufe)

/-- **Hinweis (Absatz im Eingang, `nein` ist kein Verstoß):** Der Eingang nennt für die Stufe den Paragraphen und den Absatz der Gemeindeordnung, die dafür gelten (`Land.ermaechtigung`): `ja`; einen anderen: `nein`
(auffällig: die Ermächtigung ist am Landesgesetzblatt zu prüfen). `offen`, wo der Eingang fehlt oder sich auf eine Gemeindeordnung beruft, die nicht im RIS steht (`Ordnung.belegt`), oder auf die eines anderen Landes. -/
def grundlageAbsatzPasst (a : Rechtsakt) : Wertung :=
  match a.grundlage with
  | some g =>
    if !g.ordnung.belegt || g.ordnung.land != a.land || a.verleihungen.isEmpty then offen
    else ofBool (a.verleihungen.all fun v => g.paragraph == (a.land.ermaechtigung v.stufe).1 && g.absatz == some (a.land.ermaechtigung v.stufe).2)
  | none => offen

/-- Die Fundstellen mit Jahr, die die Eingänge der Rechtsakte des Landes für dieselbe Gemeindeordnung nennen. -/
def fundstellenDerOrdnung (l : List Rechtsakt) (o : Ordnung) : List LgblRef :=
  l.filterMap fun a => match a.grundlage with
    | some g => if g.ordnung == o && g.fundstelle.any (·.jahr.isSome) then g.fundstelle else none
    | none => none

/-- **Hinweis (Fundstelle der Gemeindeordnung im Eingang, `nein` ist kein Verstoß):** Die Fundstelle (Nummer und Jahr), die der Eingang nennt, ist unter den Fundstellen, die die Eingänge für dieselbe Gemeindeordnung nennen, die
häufigste oder gleich häufig (`ja`); sonst `nein` (auffällig: Schreibfehler, etwa ‚37/2965‘ statt ‚37/1965‘). `offen`, wo der Eingang keine Fundstelle mit Jahr nennt. -/
def ordnungFundstelle (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  match a.grundlage with
  | some ⟨o, _, _, some f⟩ =>
    if f.jahr.isNone then offen
    else
      let fs := fundstellenDerOrdnung l o
      ofBool (fs.all fun g => fs.count g ≤ fs.count f)
  | _ => offen

/-! ## Kundmachung und Inkrafttreten -/

/-- Die Regel des Verlautbarungsgesetzes (Folgetag der Kundmachung, wo der Wortlaut nichts anderes sagt) ist im RIS gelesen: Die Kundmachung liegt nicht vor dem Beginn der Fassung (`Land.verlautbarungBeginn`). -/
def Rechtsakt.nachVerlautbarung (a : Rechtsakt) : Bool :=
  match a.kundmachung with
  | some k => !Datum.lt k a.land.verlautbarungBeginn
  | none => false

/-- **Rechtssatz (Inkrafttreten ohne eigenen Tag, Art 35 Abs 2 Bgld. L-VG, § 9 Sbg. Landes-Verlautbarungsgesetz, § 17 Abs 1 Tiroler Landes-Verlautbarungsgesetz 2021, § 9 Vorarlberger Kundmachungsgesetz):**
Sagt der Wortlaut nichts über das Inkrafttreten oder ‚mit dem der Kundmachung folgenden Tag‘, tritt der Rechtsakt mit Ablauf des Tages der Kundmachung, also am Folgetag, in Kraft: `ja`, wenn das Inkrafttreten im RIS der Folgetag der Kundmachung ist;
sonst `nein` (Verstoß, ein Kandidat). `offen`, wo der Wortlaut einen eigenen Tag nennt oder nicht gelesen ist, wo die Kundmachung oder das Inkrafttreten fehlt und wo die Kundmachung vor der Fassung liegt, die das RIS führt. -/
def inkraftRegel (a : Rechtsakt) : Wertung :=
  match a.inkraftText, a.kundmachung, a.inkraft with
  | some .keine, some k, some i => if a.nachVerlautbarung then ofBool (i == Datum.folgetag k) else offen
  | some .folgetag, some k, some i => if a.nachVerlautbarung then ofBool (i == Datum.folgetag k) else offen
  | _, _, _ => offen

/-- **Konsistenz des Bestands (Inkrafttreten wie im Wortlaut):** Nennt der Wortlaut einen Tag (`am`, `rueckwirkend`), ist das Inkrafttreten im RIS dieser Tag: `ja`; sonst `nein` (Datenfehler oder Lücke im RIS).
`offen`, wo der Wortlaut keinen Tag nennt oder nicht gelesen ist. -/
def inkraftWieWortlaut (a : Rechtsakt) : Wertung :=
  match a.inkraftText, a.inkraft with
  | some (.am d), some i => ofBool (i == d)
  | some (.rueckwirkend d), some i => ofBool (i == d)
  | _, _ => offen

/-- **Konsistenz des Bestands (Erlassung vor Kundmachung):** Der Tag der Erlassung liegt nicht nach dem Tag der Kundmachung: `ja`; sonst `nein` (Datenfehler: Schreibfehler im Titel des RIS oder im Ausgabetag). `offen`, wo einer der beiden Tage fehlt. -/
def erlassenVorKundmachung (a : Rechtsakt) : Wertung :=
  match a.erlassen, a.kundmachung with
  | some e, some k => ofBool (!Datum.lt k e)
  | _, _ => offen

/-- **Hinweis (Inkrafttreten nach der Kundmachung, `nein` ist kein Verstoß):** Das Inkrafttreten liegt nach dem Tag der Kundmachung: `ja`; sonst `nein` (auffällig: die Verlautbarungsgesetze lassen ‚ausdrücklich anderes‘ zu, ob ein Inkrafttreten
vor der Kundmachung rechtmäßig ist, ist nicht Gegenstand). `offen`, wo die Kundmachung oder das Inkrafttreten fehlt. -/
def inkraftNachKundmachung (a : Rechtsakt) : Wertung :=
  match a.kundmachung, a.inkraft with
  | some k, some i => ofBool (Datum.lt k i)
  | _, _ => offen

/-- **Hinweis (Inkrafttreten nach der Erlassung, `nein` ist kein Verstoß):** Das Inkrafttreten liegt nicht vor dem Tag, den der Titel als Tag der Erlassung nennt: `ja`; davor `nein` (auffällig: rückwirkendes Inkrafttreten, etwa die
Weiterverleihungen vom 24. 1. 1973 ‚rückwirkend mit 1.1.1971‘). `offen`, wo der Titel keinen Tag nennt. -/
def inkraftNachErlass (a : Rechtsakt) : Wertung :=
  match a.erlassen, a.inkraft with
  | some e, some i => ofBool (!Datum.lt i e)
  | _, _ => offen

/-! ## Titel und Wortlaut -/

/-- **Konsistenz des Bestands (Stufe im Titel):** Die Stufe, die der Titel nennt, ist die Stufe aller Verleihungen im Wortlaut: `ja`; sonst `nein` (Datenfehler). `offen`, wo der Titel keine Stufe nennt oder keine Verleihung gelesen ist. -/
def stufeWieTitel (a : Rechtsakt) : Wertung :=
  match a.titelStufe with
  | some t => if a.verleihungen.isEmpty then offen else ofBool (a.verleihungen.all (·.stufe == t))
  | none => offen

/-- **Hinweis (Gemeinde im Titel):** Die Gemeinde im Titel ist die Gemeinde im Wortlaut (bei genau einer Verleihung): `ja`; sonst `nein` (auffällig: Schreibfehler im RIS-Titel oder im Wortlaut, etwa ‚Jennerdorf‘). `offen`, wo der Titel keine Gemeinde nennt
oder der Rechtsakt nicht genau eine Gemeinde verleiht. -/
def gemeindeImTitel (a : Rechtsakt) : Wertung :=
  match a.titelGemeinde, a.verleihungen with
  | some t, [v] => ofBool (v.gemeinde == t)
  | _, _ => offen

/-! ## Der Bestand als Ganzes -/

/-- Alle Verleihungen der Liste mit dem Land. -/
def verleihungenAlle (l : List Rechtsakt) : List (Land × Verleihung) :=
  l.flatMap fun a => a.verleihungen.map fun v => (a.land, v)

/-- **Hinweis (höchstens eine Verleihung je Gemeinde und Stufe):** Die Gemeinde (im selben Land, gleicher Name) hat die Stufe nur durch diesen Rechtsakt erhalten: `ja`; sonst `nein` (auffällig: derselben Gemeinde ist dieselbe Stufe
zweimal verliehen, etwa nach der Gemeindestrukturverbesserung im Burgenland 1971; die Rechtsfolge ist nicht Gegenstand). `offen`, wo keine Verleihung gelesen ist. -/
def einzigeVerleihung (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  if a.verleihungen.isEmpty then offen
  else ofBool (a.verleihungen.all fun v =>
    ((verleihungenAlle l).filter fun x => x.1 == a.land && x.2.gemeinde == v.gemeinde && x.2.stufe == v.stufe).length == 1)

/-- Das Land hat der Gemeinde die Marktstufe vor oder am Tag `bis` verliehen (Rechtsakt in der Liste, Tag der Erlassung nicht nach `bis`). -/
def marktBis (l : List Rechtsakt) (land : Land) (gemeinde : String) (bis : Datum) : Bool :=
  l.any fun b => b.land == land && b.verleihungen.any (fun v => v.gemeinde == gemeinde && v.stufe == .markt) &&
    (match b.erlassen with | some e => !Datum.lt bis e | none => false)

/-- **Hinweis (Stadt nach Markt, kein Verstoß):** Wo der Wortlaut eine Marktgemeinde zur Stadt macht (`vorher = some .markt`), steht ihre Markterhebung (gleiches Land, gleicher Name, nicht später erlassen) im Bestand: `ja`; sonst `nein`
(auffällig: die Markterhebung ist nicht im Bestand, etwa weil sie vor dem ältesten Rechtsakt der Gruppe liegt). `offen`, wo der Rechtsakt keine Stadt verleiht, die schon Marktgemeinde ist, und wo der Tag der Erlassung fehlt. -/
def stadtNachMarkt (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  match a.erlassen with
  | none => offen
  | some e =>
    let st := a.verleihungen.filter fun v => v.stufe == .stadt && v.vorher == some .markt
    if st.isEmpty then offen
    else ofBool (st.all fun v => marktBis l a.land v.gemeinde e)

end AustrianLawLean.Gruppen.MarktStadt
