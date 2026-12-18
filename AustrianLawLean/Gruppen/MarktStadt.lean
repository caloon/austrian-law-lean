import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Markt- und Stadterhebungen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026, Review und Fassungen 18. 12. 2026). Die Gruppe `markt-stadterhebung` (Seite „Kleine Vorschriften“) besteht aus den Rechtsakten der Länder,
mit denen eine Gemeinde die Bezeichnung ‚Marktgemeinde‘ oder ‚Stadtgemeinde‘ (in Salzburg: ‚Markt‘ oder ‚Stadt‘) erhält: im Burgenland, in Salzburg, in Tirol und in
Vorarlberg die Verordnungen der Landesregierung und die Gesetze der Landtage, die das RIS als eigene Vorschrift führt (Kurztitel ‚Verleihung des Rechtes zur Führung der Bezeichnung …‘,
‚Stadterhebung …‘, ‚Erklärung … zum Markt‘, ‚Erhebung … zur Stadtgemeinde‘).

**Bestand.** Die Gruppe ist der Bestand des **konsolidierten Landesrechts** im RIS (‚LrKons‘, Grundlage von `site/umfang.json`) mit diesen Titeln: 66 Rechtsakte. Sie ist **keine vollständige Liste** der Markt- und
Stadterhebungen Österreichs: Die übrigen Länder führen ihre Erhebungen im RIS nur als Kundmachung im Landesgesetzblatt (‚Lgbl‘, ‚LgblAuth‘), die nicht zum konsolidierten Bestand gehört (Steiermark 63, Oberösterreich 63, Kärnten 2, Tirol 1 und Vorarlberg 4
nach einer Stichwortsuche; Liste im Anhang des Berichts `reviews/2026-12-17-gruppe-markt-stadt.md`; ob sie aufgenommen werden, ist offen). Im Burgenland, in Salzburg und in Vorarlberg (Egg) fehlt nach dieser Suche kein Rechtsakt.

Das Schema ist starr: je Rechtsakt das Land, die Art (Verordnung, Kundmachung, Gesetz, Beschluss), die Fundstelle im Landesgesetzblatt, der Tag der Erlassung nach dem Titel, der Tag der Kundmachung (der Ausgabetag des Landesgesetzblatts, nicht das Inkrafttreten im RIS;
im Burgenland vor 2000 aus dem Kopf des gedruckten Stücks, mit Beleg), das Inkrafttreten nach dem RIS und nach dem Wortlaut, die Rechtsgrundlage laut Eingang, die Gemeinde und ihre Bezeichnung (je Rechtsakt eine oder, bei den Weiterverleihungen im Burgenland, viele),
und, wo das RIS einen Namen anders schreibt als das gedruckte Landesgesetzblatt, die Lesart. Die Instanzen stehen in `AustrianLawLean/Gruppen/MarktStadtDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in
`AustrianLawLean/Gruppen/MarktStadtPruefung.lean`. Diese Datei hat nur Schema, Fassungen der Normen und Prüffunktionen, damit die Daten sie importieren können.

Die Rechtsakte stehen nicht einzeln unter `stand/`; dort stehen nur die Normen, die sie ermächtigen und kundmachen, mit ihren älteren Fassungen: die Gemeindeordnungen (`stand/Bgld-GemO-1965-10000055.json`, `stand/Bgld-GemO-2003-20000221.json`, `stand/Sbg-GdO-1976-10000261.json`, `stand/Sbg-GdO-1994-10000813.json`,
`stand/Sbg-GdO-2019-20001240.json`, `stand/TGO-2001-20000101.json`, `stand/Vbg-GG-20000047.json`) und die Verlautbarungsnormen (`stand/Bgld-L-VG-10000141.json` mit Art 35, `stand/Sbg-LGBlG-10000766.json`, `stand/Sbg-L-VerlautG-20000379.json`, `stand/T-L-VerlautG-2021-20000888.json`, `stand/Vbg-KundmG-20000033.json`).

**Fassung.** Das RIS führt die Normen in ihren Fassungen (Abfrage mit ‚Gesetzesnummer‘ und ‚Abschnitt.Von‘/‚Abschnitt.Bis‘, im RIS abgerufen am 18. 12. 2026). Für jeden Rechtsakt gilt die Fassung der Ermächtigung am Tag seiner Erlassung (`Land.fassungAm`),
für die Regel des Folgetags die Fassung der Verlautbarungsnorm am Tag der Kundmachung (`Land.verlautbarungAm`). Die Gemeindeordnung des Burgenlands (Wiederverlautbarung der Gemeindeordnung 1965) ist im RIS erst **ab 1. 1. 1992** geführt: Die 29 Rechtsakte davor (und Egg 2019 ohne Tag der Erlassung)
bleiben `offen`, nie `nein`.

Zitate (Rechtsgrundlage; je Fassung die RIS-Dokumentnummer und die Geltung):

* **§ 3 Burgenländische Gemeindeordnung, Wiederverlautbarung der Fassung 1965 (`LBG12000806`, 1. 1. 1992 bis 12. 8. 2003):** „(1) Gemeinden, denen für die nähere Umgebung größere wirtschaftliche Bedeutung zukommt, kann die Landesregierung über Antrag des Gemeinderates durch Verordnung das Recht zur Führung der Bezeichnung „Marktgemeinde'' verleihen. (2) Gemeinden, die durch ihre Wirtschaftsstruktur, durch ihre kulturellen Einrichtungen, durch ihre Einwohnerzahl oder verkehrsmäßige Lage für die weitere Umgebung besondere Bedeutung erlangt haben, kann die Landesregierung über Antrag des Gemeinderates durch Verordnung das Recht zur Führung der Bezeichnung „Stadtgemeinde'' verleihen.“
* **§ 3 Bgld. Gemeindeordnung 2003 (`LBG40004107`, in Kraft seit 13. 8. 2003):** „(1) Gemeinden, denen für die nähere Umgebung größere wirtschaftliche Bedeutung zukommt, kann die Landesregierung über Antrag des Gemeinderats durch Verordnung das Recht zur Führung der Bezeichnung „Marktgemeinde” verleihen. (2) Gemeinden, die durch ihre Wirtschaftsstruktur, durch ihre kulturellen Einrichtungen, durch ihre Einwohnerzahl oder verkehrsmäßige Lage für die weitere Umgebung besondere Bedeutung erlangt haben, kann die Landesregierung über Antrag des Gemeinderats durch Verordnung das Recht zur Führung der Bezeichnung “Stadtgemeinde” verleihen.“
* **§ 3 Salzburger Gemeindeordnung 1976 (`LSB12003121`, 3. 8. 1976 bis 30. 11. 1994):** „(1) Gemeinden, denen überragende Bedeutung (z. B. durch ihre Einwohnerzahl) zukommt, können nach ihrer Anhörung durch Landesgesetz zur Stadt erhoben werden. (2) Gemeinden, denen besondere Bedeutung zukommt, können nach ihrer Anhörung durch Beschluß der Landesregierung zum Markt erklärt werden. Dieser Beschluß der Landesregierung ist im Landesgesetzblatt kundzumachen.“
* **§ 3 Salzburger Gemeindeordnung 1994 (`LSB12009043`, 1. 12. 1994 bis 29. 2. 2000):** „(2) Gemeinden, denen besondere Bedeutung zukommt, können nach ihrer Anhörung durch Beschluß der Landesregierung zum Markt erklärt werden. Dieser Beschluß der Landesregierung ist im Landesgesetzblatt kundzumachen.“ (Abs 1 gleichlautend mit 1976.)
* **§ 3 Salzburger Gemeindeordnung 1994 (`LSB40000881`, 1. 3. 2000 bis 31. 12. 2019):** „(1) Gemeinden, denen überragende Bedeutung zukommt, können nach ihrer Anhörung durch Landesgesetz zur Stadt erhoben werden. (2) Gemeinden, denen besondere Bedeutung zukommt, können nach ihrer Anhörung durch Beschluss der Landesregierung zum Markt erklärt werden. Dieser Beschluss der Landesregierung ist im Landesgesetzblatt kundzumachen.“
* **§ 2 Abs 2 Salzburger Gemeindeordnung 2019 (`LSB40023417`, in Kraft seit 1. 1. 2020):** „(2) Gemeinden, denen besondere Bedeutung zukommt, können nach ihrer Anhörung durch Verordnung der Landesregierung zum Markt erklärt werden. Gemeinden, denen eine überragende Bedeutung zukommt, können nach ihrer Anhörung durch Landesgesetz zur Stadt erhoben werden.“
* **§ 10 Abs 2 Tiroler Gemeindeordnung 2001 (`LTI40016975`, 1. 7. 2001 bis 30. 3. 2017; gleichlautend `LTI40039697`, `LTI40043148`, `LTI40046600` bis 22. 11. 2021):** „(2) Die Landesregierung kann einer Gemeinde von besonderer regionaler Bedeutung die Bezeichnung „Marktgemeinde“ verleihen. Die Bezeichnung „Stadtgemeinde“ wird durch Landesgesetz verliehen.“
* **§ 10 Abs 2 Tiroler Gemeindeordnung 2001 (`LTI40046668`, Fassung ab 1. 1. 2022; `LTI40046663` 23. 11. bis 31. 12. 2021 gleichlautend):** „(2) Die Landesregierung kann einer Gemeinde von besonderer regionaler Bedeutung mit Verordnung die Bezeichnung „Marktgemeinde“ verleihen. Die Bezeichnung „Stadtgemeinde“ wird durch Landesgesetz verliehen.“
* **§ 13 Vorarlberger Gemeindegesetz (`LVB40000617`, Fassung seit 31. 12. 1965, zuletzt kundgemacht LGBl. Nr. 40/1985):** „(1) Gemeinden, die wegen ihrer Einwohnerzahl oder sonst für einen größeren über das Gemeindegebiet hinausgehenden Bereich eine hervorragende Bedeutung besitzen, kann die Landesregierung durch Verordnung das Recht zur Führung der Bezeichnung „Stadt“ verleihen. (2) Gemeinden, die wegen ihrer Einwohnerzahl oder sonst für einen über das Gemeindegebiet hinausgehenden Bereich eine besondere Bedeutung besitzen, kann die Landesregierung durch Verordnung das Recht zur Führung der Bezeichnung „Marktgemeinde“ verleihen.“

Zitate (Kundmachung und Inkrafttreten):

* **Art 35 Abs 2 Burgenländisches Landes-Verfassungsgesetz (`LBG12002423` und `LBG12002747`, 4. 10. 1982 bis 8. 6. 1990):** „(2) Die verbindende Kraft von Landesgesetzen, Vereinbarungen gemäß Artikel 82, Verordnungen und Kundmachungen beginnt, wenn in ihnen nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages, an dem das Stück des Landesgesetzblattes, das die Kundmachung enthält, herausgegeben und versendet wird, und erstreckt sich, wenn nicht ausdrücklich anderes bestimmt wird, auf das gesamte Landesgebiet.“
* **Art 35 Abs 2 Bgld. L-VG (`LBG12003730`, 9. 6. 1990 bis 6. 2. 2002; ebenso `LBG40002479` bis 25. 7. 2005 und `LBG40005501` bis 17. 12. 2013, dort Art. 80 und Landeshauptfrau):** „(2) Die verbindliche Kraft von Landesgesetzen, Staatsverträgen und Vereinbarungen gemäß Artikel 82 sowie Verordnungen der Landesregierung und des Landeshauptmannes beginnt, wenn nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages, an dem das Stück des Landesgesetzblattes, das die Kundmachung enthält, herausgegeben und versendet wird, und erstreckt sich, wenn nicht ausdrücklich anderes bestimmt wird, auf das gesamte Landesgebiet.“
* **Art 35 Abs 2 Burgenländisches Landes-Verfassungsgesetz (`LBG40015243`, ab 18. 12. 2013):** „(2) Die verbindliche Kraft von Landesgesetzen, Staatsverträgen und Vereinbarungen gemäß Art. 80 sowie Verordnungen der Landesregierung und der Landeshauptfrau oder des Landeshauptmannes beginnt, wenn nicht ausdrücklich anderes bestimmt ist, nach Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt und erstreckt sich, wenn nicht ausdrücklich anderes bestimmt wird, auf das gesamte Landesgebiet.“
* **§ 7 Salzburger Gesetz über das Landesgesetzblatt (`LSB12008157`, 4. 6. 1993 bis 31. 3. 2005):** „Die verbindliche Kraft von Verlautbarungen im Landesgesetzblatt beginnt, wenn darin oder verfassungsmäßig nicht anderes bestimmt ist und ausgenommen Verlautbarungen nach den §§ 2 Abs. 1 lit. b und c, Abs. 2 lit. b und c sowie 4 Abs. 2, nach Ablauf des Tages, an dem das Stück des Landesgesetzblattes, das die Verlautbarung enthält, herausgegeben und versendet wird.“
* **§ 9 Salzburger Landes-Verlautbarungsgesetz (`LSB40006566`, ab 1. 4. 2005):** „Alle im Landesgesetzblatt enthaltenen Rechtsvorschriften treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist und ausgenommen Verlautbarungen nach den §§ 2 Abs. 1 lit. b und c, Abs. 2 lit. b und c sowie 6 Abs. 2, nach Ablauf des Tages in Kraft, an dem sie zur Abfrage freigegeben werden.“
* **§ 17 Abs 1 Tiroler Landes-Verlautbarungsgesetz 2021 (`LTI40046653`, ab 1. 1. 2022):** „(1) Die rechtsverbindliche Wirkung von Verlautbarungen im Landesgesetzblatt, im Verordnungsblatt für Tirol und im Verordnungsblatt für den Bezirk beginnt, wenn in der Verlautbarung oder durch Gesetz nicht ausdrücklich anderes bestimmt ist, mit dem Ablauf des Tages der Kundmachung.“
* **§ 9 Vorarlberger Kundmachungsgesetz (`LVB40000476`, ab 1. 1. 2015):** „Alle Rechtsvorschriften treten, wenn nicht ausdrücklich etwas anderes bestimmt ist, mit Ablauf des Tages ihrer Kundmachung in Kraft.“

Dieselbe Regel enthalten für das Burgenland das Verlautbarungsgesetz 1990 (§ 9 Abs 1, 1. 2. 1992 bis 31. 12. 2014) und das Verlautbarungsgesetz 2015 (§ 12 Abs 1, ab 1. 1. 2015); sie sind neben Art 35 L-VG kein eigener Gegenstand der Sätze. Das Vorarlberger Kundmachungsgesetz § 9 hatte bis 31. 12. 2014 einen anderen Inhalt
(Amtsblatt); für Vorarlberg vor 2015 gibt es keine Fassung der Regel in `Land.verlautbarungen` (der Satz ist dort `offen`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Was die Normen nicht sagen.** Keine der Gemeindeordnungen nennt eine Mindestzahl an Einwohnern oder eine Frist; die Voraussetzungen sind unbestimmte Rechtsbegriffe (‚größere wirtschaftliche Bedeutung‘,
‚besondere Bedeutung‘) und nicht Gegenstand eines Satzes. Alle Verlautbarungsnormen lassen ‚ausdrücklich anderes‘ zu: Ein Inkrafttreten vor der Kundmachung ist deshalb nach den Verlautbarungsnormen selbst nicht verboten (`inkraftNachKundmachung` ist ein Hinweis, siehe den Rechtsbefund im Bericht).
Salzburg verlangt vor 2020 für die Markterhebung keine Verordnung, sondern einen ‚Beschluß der Landesregierung‘, der im Landesgesetzblatt kundzumachen ist: Die Form dort ist eine Kundmachung (`AktArt.kundmachung`).
**Wo für den Tag der Erlassung keine Fassung der Norm im RIS steht, sind die Rechtssätze `offen`, nicht `nein`.**

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist:

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Landesgesetzblatt zu prüfen): die Form des Rechtsakts je Stufe (`formPasst`: Verordnung der Landesregierung, Kundmachung eines Beschlusses der Landesregierung oder Landesgesetz, je nach Fassung), die verliehene Bezeichnung
  (`bezeichnungPasst`: die Stufe kommt aus dem Absatz des Eingangs, nicht aus dem Wort der Bezeichnung; fehlt der Eingang, muss die Bezeichnung eine der beiden Bezeichnungen der Norm sein) und das Inkrafttreten ohne eigenen Tag am Folgetag der Kundmachung (`inkraftRegel`). Anwendbar nur, soweit am Stichtag eine Fassung der Norm im RIS steht, sonst `offen`.
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß): der Eingang nennt eine andere Gemeindeordnung, einen anderen Paragraphen oder Absatz als die Fassung für die Stufe (`grundlageAbsatzPasst`), die Fundstelle der Gemeindeordnung im Eingang weicht von der Mehrheit ab
  (`ordnungFundstelle`), das Inkrafttreten liegt nicht nach der Kundmachung (`inkraftNachKundmachung`) oder nicht nach der Erlassung (`inkraftNachErlass`), die Gemeinde im Titel heißt anders als im Wortlaut
  (`gemeindeImTitel`), die Gemeinde hat dieselbe Stufe mehrmals erhalten (`einzigeVerleihung`) oder eine Weiterverleihung betrifft eine Gemeinde, die die Stufe sonst noch erhielt (`weiterverleihungSonst`), oder eine Stadt war eine Marktgemeinde, deren Markterhebung im Bestand steht (`stadtNachMarkt`: `ja` oder `offen`, nie `nein`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS; **keine Rechtssätze**, sondern Regressionsschutz des Erzeugers und Prüfung der RIS-Daten): das Inkrafttreten im RIS ist der Tag, den der Wortlaut nennt (`inkraftWieWortlaut`), die Erlassung liegt nicht nach der Kundmachung (`erlassenVorKundmachung`),
  die Stufe im Titel ist die Stufe im Wortlaut (`stufeWieTitel`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen oder das RIS hat sie nicht) und ‚nicht anwendbar‘ (für den Tag steht keine Fassung der Norm im RIS, die Stufe passt nicht zum Satz).

## Befunde

Siehe `AustrianLawLean/Gruppen/MarktStadtPruefung.lean`.

## Nicht modelliert

* Ob die Voraussetzungen der Gemeindeordnung (Bedeutung der Gemeinde) vorlagen und ob der Gemeinderat die Verleihung beantragt hat (§ 3 Bgld. GemO: ‚über Antrag des Gemeinderates‘): steht in keinem Rechtsakt. Ebenso nicht die Anhörung der Gemeinde in Salzburg.
* Die Gemeindestrukturverbesserung im Burgenland (1971) und andere Vereinigungen und Trennungen: Die Weiterverleihungen vom 24. 1. 1973 sind als eigene Rechtsakte mit mehreren Gemeinden erfasst, die Rechtsfolge der Vereinigung nicht. Gemeinden gelten als dieselben, wenn der Name (nach der Lesart) gleich ist.
* Bezeichnungen, die vor dem ältesten Rechtsakt der Gruppe erworben wurden, und Bezeichnungen, die auf andere Weise als durch einen Rechtsakt dieser Gruppe entstanden (Gesetze über Gemeindevereinigungen, Namensänderungen; in Tirol und Salzburg ‚behalten diese bei‘ nach § 10 Abs 1 TGO und § 3 Abs 3 GdO).
* Rechtsakte der übrigen Länder, die das RIS nur als Landesgesetzblatt führt (siehe oben und Bericht).
* Das Burgenland vor dem 1. 1. 1992 (Gemeindeordnung 1965 und Art 35 L-VG vor dem 4. 10. 1982): Sätze darüber sind `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Markt- und Stadterhebungen der Länder (Gemeindeordnungen BGLD, SBG, T, VBG nach Fassungen) | `formPasst`, `bezeichnungPasst`, `inkraftRegel`, `inkraftNachKundmachung`, `einzigeVerleihung`, `stadtNachMarkt`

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

/-- Die Art des Rechtsakts, wie der Titel im RIS sie nennt: Verordnung (der Landesregierung), Kundmachung (der Landesregierung über einen Beschluss, Salzburg vor 2020), Gesetz (des Landtags)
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

/-- Die Gemeindeordnung (oder das Gemeindegesetz), auf die der Eingang sich beruft, so wie sie im Wortlaut heißt (`bgld1965`: Burgenländische Gemeindeordnung, LGBl. Nr. 37/1965, auch in der Wiederverlautbarung 55/2003 bis 12. 8. 2003). -/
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
(`folgetag`), oder nichts (`keine`: kein Satz im Wortlaut; es gilt die Regel der Verlautbarungsnorm). -/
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
`kundmachung` der Tag der Ausgabe des Landesgesetzblatts (`none`, wo weder das RIS noch das gedruckte Stück ihn liefert) und `kundmachungBeleg` seine Quelle; `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` das, was der Wortlaut sagt (`none`: nicht gelesen);
`titelStufe` und `titelGemeinde` die Stufe und die Gemeinde im Titel (`none`: der Titel nennt sie nicht, etwa bei den Weiterverleihungen an mehrere Gemeinden); `grundlage` die Rechtsgrundlage laut Eingang
(`none`: kein Eingang oder nicht gelesen); `lesarten` Paare (Name im RIS, Name im gedruckten Landesgesetzblatt), wo das RIS einen Gemeindenamen anders schreibt als das Landesgesetzblatt
(Schreibfehler im RIS, Seiten unter `site/ris-abweichungen/`); `verleihungen` die Verleihungen laut Wortlaut (leer: nicht gelesen). -/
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
  kundmachungBeleg : Option String
  inkraft : Option Datum
  inkraftText : Option InkraftText
  titelStufe : Option Stufe
  titelGemeinde : Option String
  grundlage : Option Grundlage
  lesarten : List (String × String) := []
  verleihungen : List Verleihung
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Rechtsakt) (p : Rechtsakt → Wertung) (w : Wertung) : Nat :=
  (l.filter fun a => p a == w).length

/-! ## Die Normen in ihren Fassungen -/

/-- Eine Fassung der Ermächtigung (der Paragraph der Gemeindeordnung, der die Verleihung regelt), wie das RIS sie führt: `dok` die Dokumentnummer, `von` der erste und `bis` der letzte Geltungstag (`none`: noch in Kraft), die Absätze der beiden Stufen,
die Form, die die Norm für die Stufe verlangt (`none`: die Norm nennt keine), und das Wort, das die Norm für die Bezeichnung nennt. -/
structure ErmFassung where
  dok : String
  ordnung : Ordnung
  paragraph : Nat
  von : Datum
  bis : Option Datum
  absatzMarkt : Nat
  absatzStadt : Nat
  formMarkt : Option AktArt
  formStadt : Option AktArt
  wortMarkt : String
  wortStadt : String
  deriving DecidableEq, Repr

/-- Die Fassung gilt am Tag `d` (nicht vor `von`, nicht nach `bis`). -/
def ErmFassung.gilt (f : ErmFassung) (d : Datum) : Bool :=
  !Datum.lt d f.von && (match f.bis with | some b => !Datum.lt b d | none => true)

/-- Der Absatz der Ermächtigung für die Stufe. -/
def ErmFassung.absatz (f : ErmFassung) : Stufe → Nat
  | .markt => f.absatzMarkt
  | .stadt => f.absatzStadt

/-- Die Form, die die Norm für die Stufe verlangt. -/
def ErmFassung.form (f : ErmFassung) : Stufe → Option AktArt
  | .markt => f.formMarkt
  | .stadt => f.formStadt

/-- Das Wort der Bezeichnung, das die Norm für die Stufe nennt. -/
def ErmFassung.wort (f : ErmFassung) : Stufe → String
  | .markt => f.wortMarkt
  | .stadt => f.wortStadt

/-- Die Stufe, die die Norm dem Absatz zuweist (`none`, wo der Absatz beide Stufen oder keine regelt). -/
def ErmFassung.stufeVonAbsatz (f : ErmFassung) (a : Nat) : Option Stufe :=
  if a == f.absatzMarkt && a != f.absatzStadt then some .markt
  else if a == f.absatzStadt && a != f.absatzMarkt then some .stadt
  else none

/-- Die Fassungen der Ermächtigung, die das RIS führt (Dokumentnummern und Geltung im Kopf zitiert). Burgenland: Wiederverlautbarung der Gemeindeordnung 1965, § 3, ab 1. 1. 1992 (`LBG12000806`), Gemeindeordnung 2003 ab 13. 8. 2003 (`LBG40004107`);
Salzburg: Gemeindeordnung 1976 (`LSB12003121`), 1994 in zwei Fassungen bis 29. 2. 2000 und bis 31. 12. 2019 (`LSB12009043`, `LSB40000881`), 2019 ab 1. 1. 2020 (`LSB40023417`): Markt durch Beschluss der Landesregierung (Kundmachung) bis 31. 12. 2019, Stadt durch Landesgesetz;
Tirol: Gemeindeordnung 2001 § 10 in sechs Fassungen, die Verordnung für die Marktgemeinde erst ab 23. 11. 2021; Vorarlberg: Gemeindegesetz § 13 seit 31. 12. 1965. Vor dem ersten Tag der Fassungen eines Landes steht keine Fassung im RIS. -/
def Land.fassungen : Land → List ErmFassung
  | .burgenland =>
    [ ⟨"LBG12000806", .bgld1965, 3, ⟨1992, 1, 1⟩, some ⟨2003, 8, 12⟩, 1, 2, some .verordnung, some .verordnung, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LBG40004107", .bgld2003, 3, ⟨2003, 8, 13⟩, none, 1, 2, some .verordnung, some .verordnung, "Marktgemeinde", "Stadtgemeinde"⟩ ]
  | .salzburg =>
    [ ⟨"LSB12003121", .sbg1976, 3, ⟨1976, 8, 3⟩, some ⟨1994, 11, 30⟩, 2, 1, some .kundmachung, some .gesetz, "Markt", "Stadt"⟩,
      ⟨"LSB12009043", .sbg1994, 3, ⟨1994, 12, 1⟩, some ⟨2000, 2, 29⟩, 2, 1, some .kundmachung, some .gesetz, "Markt", "Stadt"⟩,
      ⟨"LSB40000881", .sbg1994, 3, ⟨2000, 3, 1⟩, some ⟨2019, 12, 31⟩, 2, 1, some .kundmachung, some .gesetz, "Markt", "Stadt"⟩,
      ⟨"LSB40023417", .sbg2019, 2, ⟨2020, 1, 1⟩, none, 2, 2, some .verordnung, some .gesetz, "Markt", "Stadt"⟩ ]
  | .tirol =>
    [ ⟨"LTI40016975", .tgo2001, 10, ⟨2001, 7, 1⟩, some ⟨2017, 3, 30⟩, 2, 2, none, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LTI40039697", .tgo2001, 10, ⟨2017, 3, 31⟩, some ⟨2019, 12, 31⟩, 2, 2, none, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LTI40043148", .tgo2001, 10, ⟨2020, 1, 1⟩, some ⟨2021, 11, 19⟩, 2, 2, none, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LTI40046600", .tgo2001, 10, ⟨2021, 11, 20⟩, some ⟨2021, 11, 22⟩, 2, 2, none, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LTI40046663", .tgo2001, 10, ⟨2021, 11, 23⟩, some ⟨2021, 12, 31⟩, 2, 2, some .verordnung, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩,
      ⟨"LTI40046668", .tgo2001, 10, ⟨2022, 1, 1⟩, none, 2, 2, some .verordnung, some .gesetz, "Marktgemeinde", "Stadtgemeinde"⟩ ]
  | .vorarlberg =>
    [ ⟨"LVB40000617", .vbg1985, 13, ⟨1965, 12, 31⟩, none, 2, 1, some .verordnung, some .verordnung, "Marktgemeinde", "Stadt"⟩ ]

/-- Die Fassung der Ermächtigung des Landes, die am Tag `d` galt (`none`: das RIS führt für den Tag keine). -/
def Land.fassungAm (l : Land) (d : Datum) : Option ErmFassung :=
  l.fassungen.find? (·.gilt d)

/-- Eine Fassung der Verlautbarungsnorm, die den Beginn der verbindlichen Kraft regelt: `dok` die Dokumentnummer, `von` und `bis` die Geltung. Alle hier geführten Fassungen sagen dasselbe: Soweit der Rechtsakt nicht ausdrücklich anderes bestimmt,
beginnt die verbindliche Kraft nach Ablauf des Tages der Kundmachung (des Ausgabetags des Landesgesetzblatts oder der Freigabe zur Abfrage), also am Folgetag. -/
structure VerlFassung where
  dok : String
  von : Datum
  bis : Option Datum
  deriving DecidableEq, Repr

/-- Die Fassung der Verlautbarungsnorm gilt am Tag `d`. -/
def VerlFassung.gilt (f : VerlFassung) (d : Datum) : Bool :=
  !Datum.lt d f.von && (match f.bis with | some b => !Datum.lt b d | none => true)

/-- Die Fassungen der Verlautbarungsnorm, die das RIS führt: Burgenland Art 35 Abs 2 L-VG in sechs Fassungen ab 4. 10. 1982 (bis 17. 12. 2013 ‚herausgegeben und versendet‘, danach ‚Kundmachung‘); Salzburg § 7 Gesetz über das Landesgesetzblatt vom 4. 6. 1993 bis 31. 3. 2005
und § 9 Landes-Verlautbarungsgesetz ab 1. 4. 2005; Tirol § 17 Abs 1 Landes-Verlautbarungsgesetz 2021 ab 1. 1. 2022; Vorarlberg § 9 Kundmachungsgesetz ab 1. 1. 2015 (die Fassung bis 31. 12. 2014 regelt das Amtsblatt). -/
def Land.verlautbarungen : Land → List VerlFassung
  | .burgenland =>
    [ ⟨"LBG12002423", ⟨1982, 10, 4⟩, some ⟨1983, 3, 15⟩⟩, ⟨"LBG12002747", ⟨1983, 3, 16⟩, some ⟨1990, 6, 8⟩⟩, ⟨"LBG12003730", ⟨1990, 6, 9⟩, some ⟨2002, 2, 6⟩⟩,
      ⟨"LBG40002479", ⟨2002, 2, 7⟩, some ⟨2005, 7, 25⟩⟩, ⟨"LBG40005501", ⟨2005, 7, 26⟩, some ⟨2013, 12, 17⟩⟩, ⟨"LBG40015243", ⟨2013, 12, 18⟩, none⟩ ]
  | .salzburg => [ ⟨"LSB12008157", ⟨1993, 6, 4⟩, some ⟨2005, 3, 31⟩⟩, ⟨"LSB40006566", ⟨2005, 4, 1⟩, none⟩ ]
  | .tirol => [ ⟨"LTI40046653", ⟨2022, 1, 1⟩, none⟩ ]
  | .vorarlberg => [ ⟨"LVB40000476", ⟨2015, 1, 1⟩, none⟩ ]

/-- Die Fassung der Verlautbarungsnorm des Landes, die am Tag `d` galt (`none`: das RIS führt für den Tag keine). -/
def Land.verlautbarungAm (l : Land) (d : Datum) : Option VerlFassung :=
  l.verlautbarungen.find? (·.gilt d)

/-- Das Land der Gemeindeordnung. -/
def Ordnung.land : Ordnung → Land
  | .bgld1965 | .bgld2003 => .burgenland
  | .sbg1976 | .sbg1994 | .sbg2019 => .salzburg
  | .tgo2001 => .tirol
  | .vbg1985 => .vorarlberg

/-! ## Form, Bezeichnung und Eingang -/

/-- Die Fassung der Ermächtigung, die am Tag der Erlassung galt; `none`, wo der Titel keinen Tag der Erlassung nennt oder das RIS für den Tag keine Fassung führt. -/
def Rechtsakt.fassung (a : Rechtsakt) : Option ErmFassung :=
  a.erlassen.bind a.land.fassungAm

/-- Der Name der Gemeinde nach dem gedruckten Landesgesetzblatt: die Lesart (Schreibfehler im RIS), sonst der Name wie im Wortlaut. -/
def Rechtsakt.name (a : Rechtsakt) (gemeinde : String) : String :=
  ((a.lesarten.find? (·.1 == gemeinde)).map (·.2)).getD gemeinde

/-- **Rechtssatz (Form, § 3 Bgld. GemO, § 3 Sbg. GdO 1976 und 1994, § 2 Abs 2 Sbg. GdO 2019, § 10 Abs 2 TGO 2001, § 13 Vorarlberger Gemeindegesetz):** Der Rechtsakt hat die Form, die die Fassung der Ermächtigung am Tag seiner Erlassung für die Stufe verlangt
(Verordnung der Landesregierung, in Salzburg vor 2020 für den Markt die Kundmachung des Beschlusses der Landesregierung, für die Stadt in Salzburg und Tirol das Landesgesetz): `ja`; sonst `nein` (Verstoß, ein Kandidat). `offen`, wo für den Tag der Erlassung keine Fassung im RIS steht,
wo die Norm keine Form nennt (Tirol bis 22. 11. 2021 für die Marktgemeinde) und wo keine Verleihung gelesen ist. Mehrere Verleihungen: ein `nein` genügt, sonst ein `offen`. -/
def formPasst (a : Rechtsakt) : Wertung :=
  match a.fassung with
  | none => offen
  | some f =>
    if a.verleihungen.isEmpty then offen
    else a.verleihungen.foldl (fun w v => und w (match f.form v.stufe with
      | some x => ofBool (a.art == x)
      | none => offen)) ja

/-- Die Stufe, die die Norm dem Absatz des Eingangs zuweist, wenn der Eingang dieselbe Gemeindeordnung und denselben Paragraphen nennt wie die Fassung (`none`: kein Eingang, ein anderer Paragraph, eine andere Ordnung, kein Absatz oder
ein Absatz, der beide Stufen regelt, so Salzburg ab 2020). Die Stufe hängt nicht am Wort der Bezeichnung. -/
def Rechtsakt.stufeLautEingang (a : Rechtsakt) (f : ErmFassung) : Option Stufe :=
  match a.grundlage with
  | some g => if g.ordnung == f.ordnung && g.paragraph == f.paragraph then g.absatz.bind f.stufeVonAbsatz else none
  | none => none

/-- **Rechtssatz (Bezeichnung):** Die verliehene Bezeichnung ist die, die die Fassung für die Stufe nennt; die Stufe kommt aus dem Absatz des Eingangs (`Rechtsakt.stufeLautEingang`), nicht aus dem Wort der Bezeichnung. Nennt der Eingang keine Stufe (kein Eingang,
Absatz für beide Stufen), muss die Bezeichnung eine der beiden Bezeichnungen der Norm sein (‚Marktgemeinde‘ oder ‚Stadtgemeinde‘, in Salzburg ‚Markt‘ oder ‚Stadt‘, in Vorarlberg ‚Marktgemeinde‘ oder ‚Stadt‘). `ja` oder `nein` (Verstoß); `offen` wie bei `formPasst`
(ohne Fassung am Tag der Erlassung, ohne Verleihung). -/
def bezeichnungPasst (a : Rechtsakt) : Wertung :=
  match a.fassung with
  | none => offen
  | some f =>
    if a.verleihungen.isEmpty then offen
    else ofBool (a.verleihungen.all fun v =>
      match a.stufeLautEingang f with
      | some s => v.bezeichnung == f.wort s
      | none => v.bezeichnung == f.wortMarkt || v.bezeichnung == f.wortStadt)

/-- **Hinweis (Eingang, `nein` ist kein Verstoß):** Der Eingang nennt dieselbe Gemeindeordnung, denselben Paragraphen und für die Stufe (nach dem Wort der Bezeichnung) den Absatz, die die Fassung der Ermächtigung am Tag der Erlassung hat: `ja`; eine andere Ordnung, einen anderen Paragraphen
oder Absatz: `nein` (auffällig: die Ermächtigung ist am Landesgesetzblatt zu prüfen). `offen`, wo der Eingang oder die Fassung fehlt. -/
def grundlageAbsatzPasst (a : Rechtsakt) : Wertung :=
  match a.grundlage, a.fassung with
  | some g, some f =>
    if a.verleihungen.isEmpty then offen
    else ofBool (g.ordnung == f.ordnung && a.verleihungen.all fun v => g.paragraph == f.paragraph && g.absatz == some (f.absatz v.stufe))
  | _, _ => offen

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

/-- Die Fassung der Verlautbarungsnorm, die am Tag der Kundmachung galt; `none`, wo der Tag der Kundmachung fehlt oder das RIS für den Tag keine Fassung führt. -/
def Rechtsakt.verlautbarung (a : Rechtsakt) : Option VerlFassung :=
  a.kundmachung.bind a.land.verlautbarungAm

/-- **Rechtssatz (Inkrafttreten ohne eigenen Tag, Art 35 Abs 2 Bgld. L-VG, § 7 Sbg. Gesetz über das Landesgesetzblatt, § 9 Sbg. Landes-Verlautbarungsgesetz, § 17 Abs 1 Tiroler Landes-Verlautbarungsgesetz 2021, § 9 Vorarlberger Kundmachungsgesetz):**
Sagt der Wortlaut nichts über das Inkrafttreten oder ‚mit dem der Kundmachung folgenden Tag‘, tritt der Rechtsakt mit Ablauf des Tages der Kundmachung, also am Folgetag, in Kraft: `ja`, wenn das Inkrafttreten im RIS der Folgetag der Kundmachung ist;
sonst `nein` (Verstoß, ein Kandidat). `offen`, wo der Wortlaut einen eigenen Tag nennt oder nicht gelesen ist, wo die Kundmachung oder das Inkrafttreten fehlt und wo für den Tag der Kundmachung keine Fassung der Verlautbarungsnorm im RIS steht. -/
def inkraftRegel (a : Rechtsakt) : Wertung :=
  match a.inkraftText, a.kundmachung, a.inkraft with
  | some .keine, some k, some i => if a.verlautbarung.isSome then ofBool (i == Datum.folgetag k) else offen
  | some .folgetag, some k, some i => if a.verlautbarung.isSome then ofBool (i == Datum.folgetag k) else offen
  | _, _, _ => offen

/-- **Konsistenz des Bestands (Inkrafttreten wie im Wortlaut; kein Rechtssatz):** Nennt der Wortlaut einen Tag (`am`, `rueckwirkend`), ist das Inkrafttreten im RIS dieser Tag: `ja`; sonst `nein` (Datenfehler oder Lücke im RIS).
`offen`, wo der Wortlaut keinen Tag nennt oder nicht gelesen ist. Regressionsschutz des Erzeugers. -/
def inkraftWieWortlaut (a : Rechtsakt) : Wertung :=
  match a.inkraftText, a.inkraft with
  | some (.am d), some i => ofBool (i == d)
  | some (.rueckwirkend d), some i => ofBool (i == d)
  | _, _ => offen

/-- **Konsistenz des Bestands (Erlassung vor Kundmachung; kein Rechtssatz):** Der Tag der Erlassung liegt nicht nach dem Tag der Kundmachung: `ja`; sonst `nein` (Datenfehler: Schreibfehler im Titel des RIS oder im Ausgabetag). `offen`, wo einer der beiden Tage fehlt. -/
def erlassenVorKundmachung (a : Rechtsakt) : Wertung :=
  match a.erlassen, a.kundmachung with
  | some e, some k => ofBool (!Datum.lt k e)
  | _, _ => offen

/-- **Hinweis (Inkrafttreten nach der Kundmachung, `nein` ist kein Verstoß gegen die Verlautbarungsnorm):** Das Inkrafttreten liegt nach dem Tag der Kundmachung: `ja`; sonst `nein` (auffällig: ein Inkrafttreten am Tag der Kundmachung oder davor, also eine Rückwirkung).
Die Verlautbarungsnormen lassen ‚ausdrücklich anderes‘ zu; ob eine Verordnung mit Inkrafttreten vor ihrer Kundmachung rechtmäßig ist, ist nicht Gegenstand (Frage an den Projektinhaber, siehe Bericht). `offen`, wo die Kundmachung oder das Inkrafttreten fehlt. -/
def inkraftNachKundmachung (a : Rechtsakt) : Wertung :=
  match a.kundmachung, a.inkraft with
  | some k, some i => ofBool (Datum.lt k i)
  | _, _ => offen

/-- **Hinweis (Inkrafttreten nach der Erlassung, `nein` ist kein Verstoß):** Das Inkrafttreten liegt nicht vor dem Tag, den der Titel als Tag der Erlassung nennt: `ja`; davor `nein` (auffällig: rückwirkendes Inkrafttreten, etwa die
Weiterverleihungen vom 24. 1. 1973 ‚rückwirkend mit 1.1.1971‘, oder ein Schreibfehler im Titel des RIS wie bei Frauenkirchen, siehe `erlassenVorKundmachung`). `offen`, wo der Titel keinen Tag nennt. -/
def inkraftNachErlass (a : Rechtsakt) : Wertung :=
  match a.erlassen, a.inkraft with
  | some e, some i => ofBool (!Datum.lt i e)
  | _, _ => offen

/-! ## Titel und Wortlaut -/

/-- **Konsistenz des Bestands (Stufe im Titel; kein Rechtssatz):** Die Stufe, die der Titel nennt, ist die Stufe aller Verleihungen im Wortlaut: `ja`; sonst `nein` (Datenfehler). `offen`, wo der Titel keine Stufe nennt oder keine Verleihung gelesen ist.
Regressionsschutz des Erzeugers (Titel und Wortlaut lesen dasselbe Wort). -/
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

/-- Alle Verleihungen der Liste mit Land, Name nach dem gedruckten Landesgesetzblatt (`Rechtsakt.name`) und Stufe; mit `echt` nur die, die keine Weiterverleihung sind. -/
def verleihungenAlle (l : List Rechtsakt) (echt : Bool) : List (Land × String × Stufe) :=
  l.flatMap fun a => (a.verleihungen.filter fun v => !echt || !v.weiter).map fun v => (a.land, a.name v.gemeinde, v.stufe)

/-- **Hinweis (höchstens eine echte Verleihung je Gemeinde und Stufe):** Die Gemeinde (im selben Land, gleicher Name nach der Lesart) hat die Stufe nur durch diesen Rechtsakt erhalten: `ja`; sonst `nein` (auffällig: derselben Gemeinde ist dieselbe Stufe
zweimal verliehen). Weiterverleihungen nach dem Gemeindestrukturverbesserungsgesetz (Burgenland 1973) stellen ein untergegangenes Recht wieder her und zählen hier nicht (`weiterverleihungSonst`). `offen`, wo keine Verleihung gelesen ist oder der Rechtsakt nur weiterverleiht.
Die Rechtsfolge einer doppelten Verleihung ist nicht Gegenstand; eine Gemeinde, die sich geteilt oder mit anderen vereinigt hat, kann denselben Namen mit neuem Recht führen (Kohfidisch: Trennung zum 1. 1. 1993, LGBl. Nr. 49/1992). -/
def einzigeVerleihung (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  let echt := a.verleihungen.filter fun v => !v.weiter
  if echt.isEmpty then offen
  else ofBool (echt.all fun v => ((verleihungenAlle l true).filter fun x => x == (a.land, a.name v.gemeinde, v.stufe)).length == 1)

/-- **Hinweis (Weiterverleihung und andere Verleihung, `nein` ist kein Verstoß):** Jede Gemeinde, der der Rechtsakt weiterverleiht, hat die Stufe sonst nirgends in der Gruppe erhalten (zählt alle Verleihungen mit Ausnahme dieses Rechtsakts): `ja`; sonst `nein`
(auffällig: die Gemeinde hatte die Stufe schon oder erhielt sie später nochmals; denkbar: Vereinigung 1971 und neue Gemeinde gleichen Namens). `offen`, wo der Rechtsakt nicht weiterverleiht. -/
def weiterverleihungSonst (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  let weiter := a.verleihungen.filter (·.weiter)
  if weiter.isEmpty then offen
  else ofBool (weiter.all fun v =>
    (((l.filter fun b => b.gesetzesnummer != a.gesetzesnummer).flatMap fun b => (b.verleihungen.map fun w => (b.land, b.name w.gemeinde, w.stufe))).filter
      fun x => x == (a.land, a.name v.gemeinde, v.stufe)).isEmpty)

/-- Das Land hat der Gemeinde (Name nach der Lesart) die Marktstufe vor oder am Tag `bis` verliehen (Rechtsakt in der Liste, Tag der Erlassung nicht nach `bis`). -/
def marktBis (l : List Rechtsakt) (land : Land) (gemeinde : String) (bis : Datum) : Bool :=
  l.any fun b => b.land == land && b.verleihungen.any (fun v => b.name v.gemeinde == gemeinde && v.stufe == .markt) &&
    (match b.erlassen with | some e => !Datum.lt bis e | none => false)

/-- **Hinweis (Stadt nach Markt, kein Verstoß):** Wo der Wortlaut eine Marktgemeinde zur Stadt macht (`vorher = some .markt`), steht ihre Markterhebung (gleiches Land, gleicher Name nach der Lesart, nicht später erlassen) im Bestand: `ja`; sonst `offen`
(die Markterhebung kann vor dem ältesten Rechtsakt der Gruppe liegen, auf Gewohnheit beruhen oder in einem anderen Bestand stehen: eine Grenze des Bestands, keine Auffälligkeit des Rechtsakts, daher nie `nein`). `offen` auch, wo der Rechtsakt keine Stadt verleiht,
die schon Marktgemeinde ist, und wo der Tag der Erlassung fehlt. -/
def stadtNachMarkt (l : List Rechtsakt) (a : Rechtsakt) : Wertung :=
  match a.erlassen with
  | none => offen
  | some e =>
    let st := a.verleihungen.filter fun v => v.stufe == .stadt && v.vorher == some .markt
    if st.isEmpty then offen
    else if st.all (fun v => marktBis l a.land (a.name v.gemeinde) e) then ja else offen

end AustrianLawLean.Gruppen.MarktStadt
