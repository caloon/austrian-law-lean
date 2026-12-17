import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚VfGH-Kundmachungen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Gruppe `vfgh-kundmachungen` (Seite „Kleine Vorschriften“) besteht aus den
Kundmachungen im Bundesgesetzblatt (und, bei einigen Ländern, im Landesgesetzblatt), mit denen der Verfassungsgerichtshof (VfGH) eine Aufhebung, einen
Ausspruch der Verfassungs- oder Gesetzwidrigkeit oder eine Kompetenzfeststellung verlautbart. Das Schema ist starr: je Kundmachung die Fundstelle, der Tag der
Kundmachung, die Absenderin oder der Absender, der Artikel des B-VG im Eingang, die Aussprüche, die Erkenntnisse (Tag und Geschäftszahlen), der Tag der
Zustellung, die Frist für das Außerkrafttreten und die Angaben zum Wiederinkrafttreten und zur Anwendung auf frühere Tatbestände. Die Instanzen stehen in
`AustrianLawLean/Gruppen/VfghKundmachungenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in
`AustrianLawLean/Gruppen/VfghKundmachungenPruefung.lean`. Diese Datei hat nur Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, Bundes-Verfassungsgesetz (B-VG) Art. 139 (`NOR40152547`), Art. 140 (`NOR40152548`), Art. 138 (`NOR40139700`) und Verfassungsgerichtshofgesetz 1953
(VfGG) §§ 56, 59, 64 (`NOR40147842`, `NOR40147847`, `NOR40147891`; § 56 auch in den Fassungen `NOR12004610` und `NOR40095760`) und Bundesgesetzblattgesetz 2004 § 11 (`NOR40045914`), jeweils die geltende Fassung (im RIS abgerufen für den Stichtag 16. Dezember 2026). Die Fristobergrenzen
ändern sich im Lauf der Zeit; die damals geltenden Fassungen des B-VG sind im RIS ab 19. 12. 1945 abrufbar und stehen in `stand/B-VG-10000138.json` (Einträge Art. 139 und Art. 140, `historisch`), alle gelesen:
Art. 140 `NOR12002819` (19. 12. 1945 bis 30. 6. 1976), `NOR12008238` (1. 7. 1976 bis 30. 6. 1988), `NOR12012617` (1. 7. 1988 bis 31. 12. 1990), `NOR12012646` (1. 1. 1991 bis 5. 6. 1992),
`NOR12013669` (6. 6. 1992 bis 31. 12. 2003), `NOR40045849` (1. 1. 2004 bis 30. 6. 2008), `NOR40094646` (1. 7. 2008 bis 31. 12. 2013); Art. 139 `NOR12002818` (19. 12. 1945 bis 20. 7. 1962),
`NOR12006233` (21. 7. 1962 bis 30. 6. 1976), `NOR12008237` (1. 7. 1976 bis 31. 12. 1990), `NOR12012645` (1. 1. 1991 bis 29. 11. 1996), `NOR12016022` (30. 11. 1996 bis 31. 12. 2003),
`NOR40045848` (1. 1. 2004 bis 31. 12. 2013), jeweils nach Art. 139 und 140 im Eingang der Kundmachungen als maßgebliche Fassung am Tag der Kundmachung. Die Obergrenzen ändern sich nur zu den Stichtagen in `gesetzGrenze` und `verordnungGrenzen` (Gesetz: ein Jahr, ab 6. 6. 1992 18 Monate; Verordnung: sechs Monate, ab 1. 7. 1976 sechs Monate beziehungsweise
ein Jahr, ab 30. 11. 1996 sechs beziehungsweise 18 Monate); die Sätze `fristgrenzen_stichtage` und `fristgrenzen_an_den_raendern` in der Prüfung binden diese Zahlen und Stichtage. Für das Jahr 2014 (zwischen den Fassungen bis 31. 12. 2013 und ab 1. 1. 2015)
steht keine Fassung im Kopf; die Obergrenzen sind dort als unverändert angenommen (keine Kundmachung mit Frist in 2014 im Bestand). Art. 140a B-VG (Staatsverträge) erwähnt keine Kundmachung eines Erkenntnisses mit Frist für Gesetze oder Verordnungen im Sinn dieser Gruppe;
der Bestand enthält keine Kundmachung, die im Eingang Art. 140a nennt (nur Art. 138, 139, 140).

Zitate (Rechtsgrundlage):
* **Art. 140 Abs. 5 B-VG (geltende Fassung, Gesetze):** „Das Erkenntnis des Verfassungsgerichtshofes, mit dem ein Gesetz als verfassungswidrig aufgehoben wird, verpflichtet den Bundeskanzler oder den zuständigen Landeshauptmann zur unverzüglichen Kundmachung der Aufhebung.“ Weiter: „Die Aufhebung tritt mit Ablauf des Tages der Kundmachung in Kraft, wenn nicht der Verfassungsgerichtshof für das Außerkrafttreten eine Frist bestimmt. Diese Frist darf 18 Monate nicht überschreiten.“
* **Art. 140 Abs. 5 B-VG (bis 5. 6. 1992, `NOR12012646`):** „Die Aufhebung tritt am Tage der Kundmachung in Kraft, wenn nicht der Verfassungsgerichtshof für das Außerkrafttreten eine Frist bestimmt. Diese Frist darf ein Jahr nicht überschreiten.“ Seit 6. 6. 1992 (`NOR12013669`): „Diese Frist darf 18 Monate nicht überschreiten.“ Bis 31. 12. 2003 hieß es ‚am Tage der Kundmachung‘, seither ‚mit Ablauf des Tages der Kundmachung‘ (Wortlaut der geltenden Fassung, siehe oben).
* **Art. 140 Abs. 6 B-VG:** „In der Kundmachung über die Aufhebung des Gesetzes ist auch zu verlautbaren, ob und welche gesetzlichen Bestimmungen wieder in Kraft treten.“
* **Art. 140 Abs. 7 B-VG:** „Hat der Verfassungsgerichtshof in seinem aufhebenden Erkenntnis eine Frist gemäß Abs. 5 gesetzt, so ist das Gesetz auf alle bis zum Ablauf dieser Frist verwirklichten Tatbestände mit Ausnahme des Anlassfalles anzuwenden.“
* **Art. 139 Abs. 5 B-VG (geltende Fassung, Verordnungen):** „Das Erkenntnis des Verfassungsgerichtshofes, mit dem eine Verordnung als gesetzwidrig aufgehoben wird, verpflichtet die zuständige oberste Behörde des Bundes oder des Landes zur unverzüglichen Kundmachung der Aufhebung.“ Weiter: „Die Aufhebung tritt mit Ablauf des Tages der Kundmachung in Kraft, wenn nicht der Verfassungsgerichtshof für das Außerkrafttreten eine Frist bestimmt, die sechs Monate, wenn aber gesetzliche Vorkehrungen erforderlich sind, 18 Monate nicht überschreiten darf.“
* **Art. 139 Abs. 5 B-VG (1. 1. 1991 bis 29. 11. 1996, `NOR12012645`):** „Die Aufhebung tritt am Tage der Kundmachung in Kraft, wenn nicht der Verfassungsgerichtshof für das Außerkrafttreten eine Frist bestimmt, die sechs Monate, wenn aber gesetzliche Vorkehrungen erforderlich sind, ein Jahr nicht überschreiten darf.“ Von 21. 7. 1962 bis 30. 6. 1976 (`NOR12006233`) war es Abs. 2: „… eine Frist bestimmt, die sechs Monate nicht überschreiten darf.“
* **Art. 138 Abs. 2 B-VG:** „Der Verfassungsgerichtshof stellt weiters auf Antrag der Bundesregierung oder einer Landesregierung fest, ob ein Akt der Gesetzgebung oder Vollziehung in die Zuständigkeit des Bundes oder der Länder fällt.“
* **§ 56 Abs. 4 VfGG (Kompetenzfeststellung):** „Der Rechtssatz ist vom Bundeskanzler unverzüglich im Bundesgesetzblatt kundzumachen.“ Von 5. 7. 1953 bis 30. 6. 2008 (`NOR12004610`) und von 1. 7. 2008 bis 28. 2. 2013 (`NOR40095760`) lautete der Satz: „Der Rechtssatz ist vom Bundeskanzler unverzüglich im Bundesgesetzblatte kundzumachen.“ Vor dem 5. 7. 1953 (VfGG 1925) führt das RIS keine Fassung.
* **§ 59 Abs. 2 VfGG (Verordnungen):** „Lautet es auf Aufhebung, so muss in der gemäß Art. 139 Abs. 5 B-VG zu erlassenden Kundmachung zum Ausdruck gebracht werden, dass die Verordnung oder bestimmte Stellen derselben durch das genau zu bezeichnende Erkenntnis des Verfassungsgerichtshofes aufgehoben worden ist bzw. sind.“
* **§ 64 Abs. 2 VfGG (Gesetze):** „Das Erkenntnis ist auch dem Bundeskanzler oder dem zuständigen Landeshauptmann zuzustellen.“

* **Art. 140a B-VG (Staatsverträge):** Der VfGH erkennt auch über die Rechtswidrigkeit von Staatsverträgen (sinngemäß Art. 139 und 140, mit eigenen Fristen von einem und zwei Jahren). Keine Instanz im Bestand (siehe oben); die Rechtsgrundlage ist nur erwähnt, nicht angewendet.
* **§ 11 Abs. 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft.“ Das RIS führt als Inkrafttreten der Kundmachungen den Folgetag der Ausgabe, bei einer Kundmachung mit Frist den Tag, an dem die Aufhebung wirkt (siehe unten).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten und Annahmen

* **Beginn der Frist:** Der Wortlaut sagt nicht, ab wann die Frist läuft (Erkenntnis oder Kundmachung). Die Prüfung rechnet beide Lesarten (`fristPruefung`): `ja`, wenn die Frist schon ab dem Tag des
  Erkenntnisses (der früheren Lesart) die Obergrenze einhält; `nein`, nur wenn sie selbst ab dem Tag der Kundmachung (der späteren Lesart, mit einem Tag Spielraum für das Monatsende) überschritten ist; dazwischen `offen`.
* **Obergrenze für Verordnungen:** Ob ‚gesetzliche Vorkehrungen erforderlich sind‘ (Art. 139 Abs. 5 B-VG), steht in keiner Kundmachung. Die kleinere Grenze (sechs Monate) ergibt `ja`, die größere (ein Jahr, ab 30. 11. 1996 18 Monate) bestimmt das `nein`.
* **Fassung des B-VG:** Die Grenze richtet sich nach der Fassung am Tag der Kundmachung; liegt das Erkenntnis in einer anderen Fassung, gilt für `ja` die kleinere, für `nein` die größere Grenze beider Fassungen. Vor dem 19. 12. 1945 führt das RIS keine Fassung des B-VG: dort ist das Ergebnis `offen`.
* **Eingang:** `ingress := some []` heißt: der Wortlaut hat keinen Eingang (ältere Kundmachungen) oder ist eine Kompetenzfeststellung (ein Rechtssatz); `none`: ein Eingang ist da, das Muster findet keinen Artikel 138 bis 140.
* **Tag der Kundmachung:** Der Tag der Kundmachung ist der Tag der Ausgabe des Stücks (`Kundmachung.ausgabe`), gelesen aus ‚BGBl authentisch‘ (BGBl. I und II ab 2004) oder dem Kopf des PDF des Stücks (‚Ausgegeben am …‘, alle übrigen BGBl). Das Inkrafttretensdatum des RIS
  ist **nicht** der Tag der Kundmachung: Es ist der Folgetag der Ausgabe (§ 11 Abs. 1 BGBlG 2004), bei einer Kundmachung mit Frist aber der Tag, an dem die Aufhebung wirkt (21 Kundmachungen: BGBl 1986 bis 1991 und LGBl 2005 bis 2007). Wo das RIS kein PDF des Stücks führt (BGBl vor 1932)
  oder das Landesgesetzblatt nicht im RIS steht, ist der Tag der Kundmachung **nur** bei Kundmachungen ohne Frist als Annahme der Vortag des RIS-Inkrafttretens gesetzt (`Kundmachung.tag`); bei Kundmachungen mit Frist ist er dann unbekannt (`none`) und jede Prüfung, die ihn braucht, ist `offen`.
  Die Annahme prüft `annahme_tag_stimmt` an allen Kundmachungen ohne Frist, deren Ausgabe belegt ist. Dass der Tag der Kundmachung der Tag der Ausgabe ist (nicht ein früherer Tag der Unterzeichnung, den `datiert` hält), ist wie in der Gruppe der Notarstellen-Verordnungen eine Annahme.
* **Art des Ausspruchs:** Die Aussprüche stammen aus dem Wortlaut („als gesetzwidrig aufgehoben“, „… verfassungswidrig war“); eine Kompetenzfeststellung erkennt nur der Kurztitel des RIS, weil ihr Wortlaut ein Rechtssatz ohne Verb ist. Was ein Muster nicht sicher trifft, ist `none` und steht nie als `false` da.

## Befunde

Siehe `AustrianLawLean/Gruppen/VfghKundmachungenPruefung.lean`.

## Nicht modelliert

* Die Aufhebung selbst: Welche Stelle welcher Norm aufgehoben wird (Wortfolge, Paragraph, Absatz), steht nur im Wortlaut der Kundmachungen und ist nicht erfasst (der Wortlaut ist in der Form frei; ein Muster würde raten); das Feld `genannt` hält nur das eine Bundesgesetz, das der Spruch mit seinem Kurztitel nennt
  (Suche im Wortlaut, **ein Suchtreffer, nicht die Norm selbst**). Kein Satz verwendet es als Rechtsaussage; ob die aufgehobene Stelle im Rechtsstand des Projekts steht, wird nicht geprüft.
* Die Rechtssätze der Kompetenzfeststellungen (Bund oder Länder zuständig): nicht erfasst.
* Ob die Kundmachung unverzüglich war (‚unverzüglich‘ ist ein unbestimmter Rechtsbegriff); nur der Abstand zwischen Erkenntnis und Kundmachung steht in den Daten.
* Ob ‚gesetzliche Vorkehrungen erforderlich‘ waren (Art. 139 Abs. 5 B-VG), ob eine Frist ‚ab dem Erkenntnis‘ oder ‚ab der Kundmachung‘ läuft, und ob der Bundeskanzler, das Bundeskanzleramt oder die Landesregierung als Absender der Kundmachung eines Landesgesetzes dem Wortlaut genügt: Beides führt zu `offen`.
* Landesrecht außer den im RIS als Landesrecht geführten Kundmachungen im Landesgesetzblatt (29 Kundmachungen, Burgenland und Niederösterreich): Die Landesverfassungen und deren Fristen sind nicht modelliert.
* Berichtigungen von Kundmachungen und die Geschäftsordnung des VfGH (`VfGH-elektronischer Verkehr-Geschäftsordnung`, keine Entscheidungskundmachung; Ausspruch `none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der VfGH-Kundmachungen (Art. 138 bis 140 B-VG, §§ 56, 59, 64 VfGG) | `Kundmachung`, `Kundmachung.tag`, `fristPruefung`, `fristHalt`, `reihenfolgeStimmt`, `ausserKraftNachKundmachung`, `absenderPasst`, `wiederGenannt`, `gzGruppen`

namespace AustrianLawLean.Gruppen.VfghKundmachungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wo die Kundmachung steht: im BGBl oder (einige Länder) im Landesgesetzblatt (`lgbl nr jahr`, das Land steht in `Kundmachung.land`). -/
inductive Organ where
  | bgbl (b : Bgbl)
  | lgbl (nr jahr : Nat)
  deriving DecidableEq, Repr

/-- Eine Geschäftszahl des VfGH: Register (‚G‘ Gesetzesprüfung, ‚V‘ Verordnungsprüfung, ‚KR‘ Kompetenzstreit u. a.), Nummer und Jahr (vierstellig). -/
structure Gz where
  reg : String
  nr : Nat
  jahr : Nat
  deriving DecidableEq, Repr

/-- Ein Erkenntnis der Kundmachung: der Tag und, soweit gelesen, die Geschäftszahlen (`none`: der Wortlaut folgt keinem bekannten Muster). -/
structure Erkenntnis where
  datum : Datum
  gz : Option (List Gz)
  deriving DecidableEq, Repr

/-- Wer die Kundmachung erlässt (Kopf, § 0 im RIS). -/
inductive Absender where
  | bundeskanzler
  | bundeskanzleramt
  | bundesregierung
  | bundesminister
  | bundesministerium
  | vizekanzler
  | landesregierung
  | landeshauptmann
  deriving DecidableEq, Repr

/-- Die Art, die der Kurztitel des RIS nennt (‚VfGH-Aufhebung …‘, ‚VfGH-Ausspruch …‘, ‚VfGH-Feststellung …‘, ‚Kompetenzfeststellung durch den VfGH‘); der Kurztitel ist eine
Zutat des RIS, nicht der Wortlaut. -/
inductive Titelart where
  | aufhebung
  | ausspruch
  | feststellung
  | kompetenz
  | andere
  deriving DecidableEq, Repr

/-- Der Ausspruch des Erkenntnisses nach dem Wortlaut: Aufhebung (Art. 139 Abs. 5, 140 Abs. 5 B-VG), Feststellung, dass eine Norm rechtswidrig war (Art. 139 Abs. 4, 140 Abs. 4 B-VG), oder
Kompetenzfeststellung (Art. 138 Abs. 2 B-VG). -/
inductive Ausspruch where
  | aufhebung
  | feststellung
  | kompetenz
  deriving DecidableEq, Repr

/-- Die Widrigkeit nach dem Wortlaut: ‚verfassungswidrig‘ (Gesetz, Art. 140 B-VG), ‚gesetzwidrig‘ (Verordnung, Art. 139 B-VG), ‚rechtswidrig‘. -/
inductive Widrigkeit where
  | verfassung
  | gesetz
  | recht
  deriving DecidableEq, Repr

/-- Wann die Aufhebung in Kraft tritt, wenn der VfGH das bestimmt: ‚mit Ablauf des d‘ (`ablauf d`, der Folgetag ist der erste Tag der Wirkung), ‚am d‘ oder ‚mit d‘ (`ab d`),
oder ohne eigenen Tag nach dem B-VG: ‚mit Ablauf des Tages der Kundmachung‘ (`kundmachungAblauf`, seit 1. 1. 2004) oder ‚am Tage der Kundmachung‘ (`kundmachungAm`, davor). -/
inductive Wirkung where
  | ablauf (d : Datum)
  | ab (d : Datum)
  | kundmachungAblauf
  | kundmachungAm
  deriving DecidableEq, Repr

/-- Was die Kundmachung zum Wiederinkrafttreten früherer Bestimmungen sagt (Art. 140 Abs. 6 B-VG): ‚treten wieder in Kraft‘, ‚treten nicht wieder in Kraft‘, oder nichts. -/
inductive Wieder where
  | inKraft
  | nichtInKraft
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Was die Kundmachung zur Anwendung auf frühere Tatbestände sagt (Art. 139 Abs. 6, 140 Abs. 7 B-VG): ‚nicht mehr anzuwenden‘, ‚weiterhin anzuwenden‘, oder nichts. -/
inductive Anwendung where
  | nichtMehr
  | weiterhin
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Der erste Tag, an dem die Aufhebung gilt: bei `ablauf d` der Folgetag von `d`, bei `ab d` der Tag `d`, bei `kundmachungAblauf` der Folgetag der Kundmachung `k`, bei `kundmachungAm`
`k` selbst. (Kalender, kein Rechnen von Hand.) -/
def Wirkung.tag (w : Wirkung) (k : Datum) : Datum :=
  match w with
  | .ablauf d => Datum.folgetag d
  | .ab d => d
  | .kundmachungAblauf => Datum.folgetag k
  | .kundmachungAm => k

/-- Der letzte Tag, an dem die aufgehobene Norm noch gilt (der Vortag des ersten Tags der Aufhebung). -/
def Wirkung.letzterTag (w : Wirkung) (k : Datum) : Datum := Datum.vortag (w.tag k)

/-- Die Wirkung nennt einen Tag, den der VfGH selbst bestimmt hat (also eine Frist), im Unterschied zu den beiden Kundmachungstagen des B-VG. -/
def Wirkung.istFrist : Wirkung → Bool
  | .ablauf _ => true
  | .ab _ => true
  | _ => false

/-- Eine Instanz der Gruppe: eine Kundmachung. `titel` ist der Kurztitel des RIS; `inkraft` das Inkrafttretensdatum der Kundmachung im RIS (der Folgetag der Ausgabe des Stücks, § 11 Abs. 1 BGBlG 2004; bei einer Kundmachung mit Frist der Tag, an dem die Aufhebung wirkt);
`ausgabe` der Tag der Ausgabe des Stücks (BGBl authentisch oder Kopf des PDF; `none` im Landesgesetzblatt und wo das RIS kein Stück führt); `datiert` der Tag, mit dem die Kundmachung selbst datiert ist; `ingress` die Artikel des B-VG
im Eingang (138, 139, 140; `some []`: kein Eingang im Wortlaut, `none`: nicht gelesen); `aussprueche`, `widrigkeiten`, `erkenntnisse`, `zugestellt`, `ausserKraft`, `wieder` und `anwendung` aus dem Wortlaut (`none`: der Wortlaut folgt keinem
bekannten Muster, nicht gelesen; `ausserKraft = some []`: kein Satz über eine Frist); `genannt` die Gesetzesnummer des Bundesgesetzes, das der Spruch mit seinem Kurztitel nennt;
`geaendertDurch` die Änderung, die das RIS im Kopf nennt. -/
structure Kundmachung where
  titel : String
  organ : Organ
  land : Option String
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  inkraft : Datum
  ausgabe : Option Datum
  datiert : Option Datum
  absender : Option Absender
  titelArt : Titelart
  ingress : Option (List Nat)
  aussprueche : Option (List Ausspruch)
  widrigkeiten : Option (List Widrigkeit)
  erkenntnisse : Option (List Erkenntnis)
  zugestellt : Option Datum
  ausserKraft : Option (List Wirkung)
  wieder : Option Wieder
  anwendung : Option Anwendung
  genannt : Option String
  geaendertDurch : Option String
  deriving Repr

/-- Gesetz (Art. 140 B-VG) oder Verordnung (Art. 139 B-VG). -/
inductive Normart where
  | gesetz
  | verordnung
  deriving DecidableEq, Repr

/-- Die Art der geprüften Norm: nach dem Artikel im Eingang (140: Gesetz, 139: Verordnung); ohne Eingang nach der Widrigkeit: ‚gesetzwidrig‘ ist nur bei einer Verordnung möglich; ‚verfassungswidrig‘ kann ein Gesetz
oder (Satzungen) eine Verordnung treffen und ist dann `none`. -/
def Kundmachung.normart (v : Kundmachung) : Option Normart :=
  match v.ingress with
  | some [140] => some .gesetz
  | some [139] => some .verordnung
  | _ =>
    match v.widrigkeiten with
    | some [.gesetz] => some .verordnung
    | _ => none

/-- Die Kundmachung nennt mindestens eine Frist (`ablauf d` oder `ab d`). -/
def hatFrist (v : Kundmachung) : Bool :=
  (v.ausserKraft.getD []).any (·.istFrist)

/-- Das RIS-Inkrafttreten der Kundmachung ist der erste Tag der Wirkung einer ihrer Fristen (nicht der Folgetag der Ausgabe): Bei Kundmachungen mit Frist führt das RIS den Tag, an dem die Aufhebung wirkt. -/
def inkraftIstWirkungstag (v : Kundmachung) : Bool :=
  (v.ausserKraft.getD []).any fun w => w.istFrist && w.tag v.inkraft == v.inkraft

/-- Der Tag der Kundmachung (Art. 139 Abs. 5, 140 Abs. 5 B-VG): der Tag der Ausgabe des Stücks (`ausgabe`, belegt durch BGBl authentisch oder den Kopf des PDF). Ohne belegte Ausgabe: bei Kundmachungen **ohne** Frist als Annahme
der Vortag des RIS-Inkrafttretens (die Kundmachung tritt mit Ablauf des Tages der Freigabe zur Abfrage in Kraft, § 11 Abs. 1 BGBlG 2004; `annahmeTagStimmt` prüft das an allen belegten Fällen: sie gilt nicht ausnahmslos), bei Kundmachungen **mit** Frist `none`
(dort führt das RIS den Tag der Wirkung der Aufhebung, siehe `inkraftIstWirkungstag`, nicht den Folgetag der Ausgabe). -/
def Kundmachung.tag (v : Kundmachung) : Option Datum :=
  match v.ausgabe with
  | some a => some a
  | none => if hatFrist v then none else some (Datum.vortag v.inkraft)

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

/-- Alle Wertungen der Liste verknüpft (Kleene-`und`): `ja`, wenn alle `ja` sind; die leere Liste ist `ja`. -/
def alle {α : Type} (l : List α) (p : α → Wertung) : Wertung :=
  l.foldl (fun r x => und r (p x)) ja

/-! ## Fristen (Art. 139 Abs. 5, 140 Abs. 5 B-VG) -/

/-- Das erste Erkenntnis (frühester Tag) einer Kundmachung. -/
def fruehestes : List Erkenntnis → Option Datum
  | [] => none
  | e :: es => some (es.foldl (fun m x => if Datum.lt x.datum m then x.datum else m) e.datum)

/-- Die Obergrenze der Frist für das Außerkrafttreten eines Gesetzes in Monaten (Art. 140 Abs. 5 B-VG) nach der Fassung am Tag `d`: bis 5. 6. 1992 ein Jahr, ab 6. 6. 1992 18 Monate.
`none` vor dem 19. 12. 1945 (das RIS führt keine frühere Fassung). -/
def gesetzGrenze (d : Datum) : Option Nat :=
  if Datum.lt d ⟨1945, 12, 19⟩ then none
  else if Datum.lt d ⟨1992, 6, 6⟩ then some 12
  else some 18

/-- Die Obergrenzen für eine Verordnung (Art. 139 Abs. 5 B-VG) nach der Fassung am Tag `d`, in Monaten: (ohne, mit gesetzlichen Vorkehrungen): bis 30. 6. 1976 sechs Monate (beide), bis 29. 11. 1996
sechs Monate beziehungsweise ein Jahr, ab 30. 11. 1996 sechs Monate beziehungsweise 18 Monate. `none` vor dem 19. 12. 1945. -/
def verordnungGrenzen (d : Datum) : Option (Nat × Nat) :=
  if Datum.lt d ⟨1945, 12, 19⟩ then none
  else if Datum.lt d ⟨1976, 7, 1⟩ then some (6, 6)
  else if Datum.lt d ⟨1996, 11, 30⟩ then some (6, 12)
  else some (6, 18)

/-- Die Grenzen (kleine, große) in Monaten, die am Tag `d` für die Art der Norm (`Kundmachung.normart`) gelten; ist sie nicht bestimmt, `none`. -/
def grenzenBei (v : Kundmachung) (d : Datum) : Option (Nat × Nat) :=
  match v.normart with
  | some .gesetz => (gesetzGrenze d).map fun n => (n, n)
  | some .verordnung => verordnungGrenzen d
  | none => none

/-- Die Grenzen für diese Kundmachung am Tag der Kundmachung `t`: die Fassung an diesem Tag; liegt das erste Erkenntnis in einer anderen Fassung, gilt für die kleine Grenze das Kleinere, für die große das Größere. -/
def grenzen (v : Kundmachung) (t : Datum) : Option (Nat × Nat) :=
  match grenzenBei v t with
  | none => none
  | some (s, g) =>
    match (v.erkenntnisse.bind fruehestes).bind (grenzenBei v) with
    | some (s', g') => some (min s s', max g g')
    | none => some (s, g)

/-- Die Frist einer Aufhebung hält die Obergrenze des B-VG ein. `ja`: schon ab dem ersten Erkenntnis gerechnet (kleine Grenze); `nein`: selbst ab der Kundmachung gerechnet (große Grenze, ein Tag Spielraum für das
Monatsende) überschritten; sonst, und wo Art der Norm, Erkenntnis, Tag der Kundmachung oder Fassung des B-VG fehlen, `offen`. Eine Wirkung ohne eigenen Tag (`kundmachungAblauf`, `kundmachungAm`) ist keine Frist: nichts zu prüfen, `offen`. -/
def fristPruefung (v : Kundmachung) (w : Wirkung) : Wertung :=
  if !w.istFrist then offen
  else
    match v.tag with
    | none => offen
    | some t =>
      match grenzen v t with
      | none => offen
      | some (s, g) =>
        let letzter := w.letzterTag t
        if Datum.lt (Datum.folgetag (Datum.plusMonate t g)) letzter then nein
        else
          match v.erkenntnisse.bind fruehestes with
          | some e => if Datum.le letzter (Datum.plusMonate e s) then ja else offen
          | none => offen

/-- Alle Fristen der Kundmachung halten die Obergrenze ein (`fristPruefung`); ohne Frist oder ohne gelesenen Satz `offen`. -/
def fristHalt (v : Kundmachung) : Wertung :=
  match v.ausserKraft with
  | none => offen
  | some ws => if ws.any (·.istFrist) then alle (ws.filter (·.istFrist)) (fristPruefung v) else offen

/-- Die Aufhebung tritt nicht vor der Kundmachung in Kraft: der erste Tag der Wirkung jeder **Frist** liegt nicht vor dem Tag der Kundmachung. Nur Fristen zählen (‚am Tage der Kundmachung‘ und ‚mit Ablauf des Tages der Kundmachung‘
sind nach dem Wortlaut nie vor ihr, ein Vergleich wäre leer); `offen` ohne Frist, ohne gelesenen Satz und wo der Tag der Kundmachung unbekannt ist. -/
def ausserKraftNachKundmachung (v : Kundmachung) : Wertung :=
  match v.tag, v.ausserKraft with
  | some t, some ws =>
    let fristen := ws.filter (·.istFrist)
    if fristen.isEmpty then offen else alle fristen fun w => ofBool (Datum.le t (w.tag t))
  | _, _ => offen

/-! ## Reihenfolge der Tage -/

/-- Jedes Erkenntnis liegt vor dem Tag der Kundmachung (`ja`); `offen`, wo kein Erkenntnis gelesen oder der Tag der Kundmachung unbekannt ist. -/
def erkenntnisVorKundmachung (v : Kundmachung) : Wertung :=
  match v.tag, v.erkenntnisse with
  | some t, some (e :: es) => alle (e :: es) fun x => ofBool (Datum.lt x.datum t)
  | _, _ => offen

/-- Die Tage der Kundmachung stehen in der zeitlichen Reihenfolge: Erkenntnis, Zustellung, Datum der Kundmachung selbst, Tag der Kundmachung (je zwei benachbarte, soweit bekannt, nicht rückwärts). -/
def reihenfolgeStimmt (v : Kundmachung) : Wertung :=
  match v.erkenntnisse.bind fruehestes with
  | none => offen
  | some e =>
    let tage : List Datum := [e] ++ v.zugestellt.toList ++ v.datiert.toList ++ v.tag.toList
    let paare := tage.zip tage.tail
    alle paare fun p => ofBool (Datum.le p.1 p.2)

/-- Die Aufhebung tritt nach dem Wortlaut ‚am Tage der Kundmachung‘ in Kraft (so die B-VG-Fassungen bis 31. 12. 2003). -/
def hatKundmachungAm (v : Kundmachung) : Bool := (v.ausserKraft.getD []).contains .kundmachungAm

/-- **RIS-Hinweis, kein Rechtssatz:** Das Inkrafttreten der Kundmachung im RIS ist der Folgetag der Ausgabe des Stücks (§ 11 Abs. 1 BGBlG 2004), bei einer Kundmachung mit Frist der Tag, an dem die Aufhebung wirkt (`inkraftIstWirkungstag`),
bei ‚am Tage der Kundmachung‘ der Tag der Ausgabe; `nein`: das RIS führt ein anderes Datum (einige Stücke von 1991 und 1992 führen den Tag der Ausgabe selbst); `offen`, wo es keine Ausgabe gibt. Das RIS führt bei einigen
Kundmachungen eine geänderte Fassung (`geaendertDurch`); dort steht das Datum der Fassung statt dem der Kundmachung, das Ergebnis ist `offen`. -/
def inkraftStimmt (v : Kundmachung) : Wertung :=
  match v.geaendertDurch, v.ausgabe with
  | some _, _ => offen
  | none, none => offen
  | none, some a => ofBool (Datum.folgetag a == v.inkraft || inkraftIstWirkungstag v || (hatKundmachungAm v && a == v.inkraft))

/-- Die Annahme hinter `Kundmachung.tag` ohne belegte Ausgabe: bei einer Kundmachung **ohne** Frist ist das RIS-Inkrafttreten der Folgetag der Ausgabe, der Tag der Ausgabe also der Vortag (`ja`); `nein`, wo das RIS den Tag der Ausgabe selbst führt;
`offen` ohne Ausgabe, bei Kundmachungen mit Frist und bei ‚am Tage der Kundmachung‘. -/
def annahmeTagStimmt (v : Kundmachung) : Wertung :=
  match v.ausgabe with
  | none => offen
  | some a => if hatFrist v || hatKundmachungAm v || v.geaendertDurch.isSome then offen else ofBool (Datum.vortag v.inkraft == a)

/-- Das Land passt zur Fundstelle: Eine Kundmachung im Landesgesetzblatt hat ein Land, eine im BGBl nicht. -/
def landPasst (v : Kundmachung) : Wertung :=
  match v.organ, v.land with
  | .bgbl _, none => ja
  | .lgbl _ _, some _ => ja
  | _, _ => nein

/-! ## Art und Absender -/

/-- **RIS-Hinweis, kein Rechtssatz:** Das Kurztitelwort des RIS (‚VfGH-Aufhebung …‘, ‚VfGH-Ausspruch …‘, ‚Kompetenzfeststellung durch den VfGH‘) passt zum Ausspruch im Wortlaut: ‚Aufhebung‘ nennt eine Aufhebung, ‚Ausspruch‘ oder ‚Feststellung‘ eine Feststellung der
Rechtswidrigkeit, ‚Kompetenzfeststellung‘ eine Kompetenzfeststellung. `nein` heißt nur: das RIS hat den Kurztitel anders gewählt als der Wortlaut sagt (Eigenheit des RIS, keine Verletzung durch die Kundmachung). `offen` für andere Titel und wo der Wortlaut keinen Ausspruch liefert. -/
def risTitelPasst (v : Kundmachung) : Wertung :=
  match v.aussprueche with
  | none => offen
  | some as =>
    match v.titelArt with
    | .aufhebung => ofBool (as.contains .aufhebung)
    | .ausspruch | .feststellung => ofBool (as.contains .feststellung)
    | .kompetenz => ofBool (as.contains .kompetenz)
    | .andere => offen

/-- Die Widrigkeit im Wortlaut passt zum Artikel im Eingang. `nein` nur dort, wo das B-VG es ausschließt: Art. 140 (Gesetz) mit ‚gesetzwidrig‘. Art. 139 (Verordnung) mit ‚gesetzwidrig‘ und Art. 140 mit ‚verfassungswidrig‘ sind `ja`;
Art. 139 mit ‚verfassungswidrig‘ oder ‚rechtswidrig‘ ist `offen`, denn das B-VG nennt für Verordnungen ‚gesetzwidrig‘, der VfGH spricht bei Satzungen und anderen Verordnungen aber auch von ‚verfassungswidrig‘ (BGBl. II Nr. 346/2013, 104/2017, 214/2017).
`offen` auch, wo einer von beiden nicht gelesen ist oder der Eingang andere oder keine Artikel nennt. -/
def widrigkeitPasstZumArtikel (v : Kundmachung) : Wertung :=
  match v.ingress, v.widrigkeiten with
  | some [139], some ws => if ws.isEmpty then offen else if ws.all (· == .gesetz) then ja else offen
  | some [140], some ws => if ws.isEmpty then offen else if ws.all (· == .verfassung) then ja else if ws.contains .gesetz then nein else offen
  | _, _ => offen

/-- Die Kundmachung betrifft nach ihrem Eingang ein Gesetz (Art. 140 B-VG: Bundes- oder Landesgesetz) oder ist eine Kompetenzfeststellung (§ 56 Abs. 4 VfGG): Dann muss der Bundeskanzler beziehungsweise der Landeshauptmann kundmachen.
Ohne Eingang bleibt es offen (‚verfassungswidrig aufgehoben‘ trifft auch Satzungen, die Verordnungen sind). -/
def verlangtBundeskanzler (v : Kundmachung) : Bool :=
  v.ingress == some [140] || v.aussprueche == some [.kompetenz]

/-- Das Inkrafttreten des VfGG 1953: Ab diesem Tag stehen Fassungen von § 56 Abs. 4 VfGG im RIS (`NOR12004610`, `NOR40095760`, `NOR40147842`, alle mit demselben Satz zum Bundeskanzler); für die Kompetenzfeststellungen davor (VfGG 1925) führt das RIS keine Fassung. -/
def vfgg1953 : Datum := ⟨1953, 7, 5⟩

/-- Der Absender passt zu Art. 140 Abs. 5 B-VG (Gesetz: Bundeskanzler oder zuständiger Landeshauptmann) und § 56 Abs. 4 VfGG (Kompetenzfeststellung: Bundeskanzler, in allen Fassungen seit 5. 7. 1953; für eine Kompetenzfeststellung vor diesem Tag ist das Ergebnis `offen`). `ja` beim Bundeskanzler und
beim Landeshauptmann (bei einer Kompetenzfeststellung nur der Bundeskanzler); `offen` beim Bundeskanzleramt und beim Vizekanzler (das Amt, die Vertretung) und bei der Landesregierung (das Organ, nicht die genannte Person),
`nein` bei jedem anderen Absender. Bei Verordnungen (Art. 139 Abs. 5 B-VG: ‚die zuständige oberste Behörde des Bundes oder des Landes‘) und wo der Absender, der Eingang oder der Ausspruch nicht gelesen ist `offen`. -/
def absenderPasst (v : Kundmachung) : Wertung :=
  if !verlangtBundeskanzler v then offen
  else if v.aussprueche == some [.kompetenz] && Datum.lt v.inkraft vfgg1953 then offen
  else
    match v.absender with
    | none => offen
    | some .bundeskanzler => ja
    | some .landeshauptmann => if v.aussprueche == some [.kompetenz] then nein else ja
    | some .bundeskanzleramt => offen
    | some .vizekanzler => offen
    | some .landesregierung => offen
    | some _ => nein

/-! ## Wiederinkrafttreten (Art. 140 Abs. 6 B-VG) -/

/-- Die Kundmachung hebt nach ihrem Eingang (Art. 140) ein Gesetz als verfassungswidrig auf: Art. 140 Abs. 6 B-VG verlangt die Verlautbarung, ob und welche Bestimmungen wieder in Kraft treten. -/
def hebtGesetzAuf (v : Kundmachung) : Bool :=
  (v.aussprueche.getD []).contains .aufhebung && v.ingress == some [140] && v.widrigkeiten == some [.verfassung]

/-- Art. 140 Abs. 6 B-VG: ‚In der Kundmachung über die Aufhebung des Gesetzes ist auch zu verlautbaren, ob und welche gesetzlichen Bestimmungen wieder in Kraft treten.‘ `ja`, wenn die Kundmachung das sagt
(‚treten wieder in Kraft‘ oder ‚treten nicht wieder in Kraft‘); `nein`, wenn sie dazu schweigt; `offen` bei Kundmachungen, die kein Gesetz aufheben, und wo der Wortlaut nicht gelesen ist. -/
def wiederGenannt (v : Kundmachung) : Wertung :=
  if !hebtGesetzAuf v then offen
  else
    match v.wieder with
    | none => offen
    | some .nichtGenannt => nein
    | some _ => ja

/-! ## Geschäftszahlen: keine Doppelten -/

/-- Alle Geschäftszahlen der gelesenen Erkenntnisse einer Kundmachung. -/
def gzListe (v : Kundmachung) : List Gz :=
  (v.erkenntnisse.getD []).flatMap fun e => e.gz.getD []

/-- Die Geschäftszahl als Zahl (das Register als Zahl der Zeichen zur Basis 128, dahinter Nummer und Jahr zu je vier Stellen): eindeutig, wenn Nummer und Jahr unter 10000 liegen und die Zeichen des Registers ASCII sind
(`gz_nummer_eindeutig` prüft das an den Daten, `mutant_gz_nr` an Gegenproben). -/
def gzNr (g : Gz) : Nat := (g.reg.toList.foldl (fun a c => a * 128 + c.toNat) 0) * 100000000 + g.nr * 10000 + g.jahr

/-- Die Zahl der Fächer, auf die `gzGruppen` die Geschäftszahlen verteilt. -/
def gzFaecher : Nat := 64

/-- Die Kundmachungen, die eine Geschäftszahl nennen, nach Geschäftszahl gruppiert (in jeder Gruppe dieselbe Geschäftszahl, eine Kundmachung mit mehreren Geschäftszahlen steht in mehreren Gruppen). Zuerst
werden die Paare aus Zahl und Kundmachung auf `gzFaecher` Fächer nach der Zahl verteilt, damit der Kernel nur die Zahlen innerhalb eines Fachs vergleicht; kein Paar geht dabei verloren (`gz_faecher_vollstaendig`). -/
def gzGruppen (l : List Kundmachung) : List (List Kundmachung) :=
  let paare := l.flatMap fun v => (gzListe v).map fun g => (gzNr g, v)
  (List.range gzFaecher).flatMap fun f =>
    let fach := paare.filter fun p => p.1 % gzFaecher == f
    (fach.map (·.1)).eraseDups.map fun k => (fach.filter (·.1 == k)).map (·.2)

/-- Die Zahl der verschiedenen Kundmachungen (nach Dokumentnummer) in einer Gruppe. -/
def verschiedene (g : List Kundmachung) : Nat := (g.map (·.nor)).eraseDups.length

/-- Die Kundmachungen einer Gruppe, jede nur einmal (nach Dokumentnummer). -/
def eindeutige (g : List Kundmachung) : List Kundmachung :=
  g.foldl (fun acc x => if acc.any (·.nor == x.nor) then acc else acc ++ [x]) []

/-- Die Gruppen, in denen eine Geschäftszahl in mehr als einer Kundmachung vorkommt (Doppelte), jede Kundmachung einmal. Eine Gruppe von Kundmachungen steht einmal da, auch wenn sie mehrere Geschäftszahlen teilt
(ein Erkenntnis mit vielen Geschäftszahlen, aus dem eine Kundmachung für ein Gesetz und eine für eine Verordnung folgt, steht nur einmal). -/
def doppelte (l : List Kundmachung) : List (List Kundmachung) :=
  ((gzGruppen l).map eindeutige).filter (fun g => 1 < g.length) |>.foldl
    (fun (acc : List (List Kundmachung)) g => if acc.any (fun h => h.map (·.nor) == g.map (·.nor)) then acc else acc ++ [g]) []

/-- Zwei Kundmachungen betreffen dieselbe Art der Norm (gleiche Widrigkeit): dieselbe Geschäftszahl in beiden wäre dann eine Doppelung oder eine Teilentscheidung; bei verschiedener Art (Gesetz und Verordnung)
ist es ein Erkenntnis, das zwei Kundmachungen auslöst. -/
def gleicheArt (a b : Kundmachung) : Bool := a.widrigkeiten == b.widrigkeiten

/-- Die Doppelten, in denen mindestens zwei Kundmachungen dieselbe Widrigkeit nennen (Verdacht auf Doppelung oder auf getrennte Kundmachung derselben Art). -/
def doppelteGleicheArt (l : List Kundmachung) : List (List Kundmachung) :=
  (doppelte l).filter fun g => g.any fun a => g.any fun b => a.nor != b.nor && gleicheArt a b

/-- Das Jahr jeder gelesenen Geschäftszahl liegt nicht nach dem Jahr des Erkenntnisses (eine Geschäftszahl entsteht vor dem Erkenntnis). `offen`, wo keine Geschäftszahl gelesen ist. Das zweistellige Jahr
im Wortlaut ergänzt der Erzeuger unabhängig vom Erkenntnis (27 bis 99: 19xx, 00 bis 25: 20xx; nur ‚26‘ nach dem Erkenntnis), sonst wäre der Satz zirkulär. -/
def gzJahrPasst (v : Kundmachung) : Wertung :=
  match v.erkenntnisse with
  | none => offen
  | some es =>
    let gzs := es.flatMap fun e => (e.gz.getD []).map fun g => (e.datum.jahr, g.jahr)
    if gzs.isEmpty then offen else alle gzs fun p => ofBool (p.2 ≤ p.1)

/-- Die Kundmachungen dieser Liste, die die Prüfung nicht mit `ja` oder `offen` bestehen (also `nein`), als Gesetzesnummern des RIS (nicht die Dokumentnummern: die stünden als `NOR…` im Lean-Code und müssten dann in `stand/` stehen). -/
def verletzt (l : List Kundmachung) (p : Kundmachung → Wertung) : List String :=
  (l.filter fun v => p v == nein).map (·.gesetzesnummer)

end AustrianLawLean.Gruppen.VfghKundmachungen
