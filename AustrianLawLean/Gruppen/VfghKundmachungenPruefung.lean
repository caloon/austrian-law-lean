import AustrianLawLean.Gruppen.VfghKundmachungenDaten

/-!
# Gruppe ‚VfGH-Kundmachungen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`VfghKundmachungen.daten`, erzeugt von `tools/gruppen_formal.py` aus dem RIS,
Fassung vom 16. 12. 2026) und die Prüffunktionen (`AustrianLawLean/Gruppen/VfghKundmachungen.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlagen (Art. 138 bis 140 B-VG, §§ 56, 59, 64 VfGG,
§ 11 Abs. 1 BGBlG 2004) stehen im Kopf von `AustrianLawLean/Gruppen/VfghKundmachungen.lean`. Jeder Satz hat drei Ausgänge (`ja`, `nein`, `offen`); was der Wortlaut nicht sagt, ist `offen`, nicht ‚erfüllt‘.
Die Reihenfolge der Liste ist das Inkrafttreten im RIS, bei gleichem Tag das Land und die Gesetzesnummer.

## Befunde

* **Bestand (`bestand_zaehlt`):** 501 Kundmachungen: 472 im BGBl (213 vor der Teilung des BGBl 1997, 82 im BGBl. I, 177 im BGBl. II) und 29 im Landesgesetzblatt (28 Burgenland, 1 Niederösterreich). Nach dem Wortlaut: 164 heben nur auf,
  242 stellen nur fest, dass eine Norm rechtswidrig war, 23 tun beides, 71 sind Kompetenzfeststellungen (1926 bis 1999; ihr Wortlaut ist ein Rechtssatz ohne Verb, erkannt nur am Kurztitel), eine (die Geschäftsordnung des VfGH über den elektronischen
  Verkehr, `20008523`) ist keine Entscheidungskundmachung (Ausspruch `none`). Von den 429 Entscheidungen mit Widrigkeit im Wortlaut (ohne Kompetenzfeststellungen und Geschäftsordnung) nennen 139 ‚verfassungswidrig‘ (ein Gesetz, nach Art. 140 B-VG, oder
  eine Satzung) und 290 ‚gesetzwidrig‘ (eine Verordnung, Art. 139 B-VG). 432 Kundmachungen nennen mindestens ein Erkenntnis mit Tag (alle bis auf 67 Kompetenzfeststellungen, die Geschäftsordnung und eine Aufhebung ohne ‚Erkenntnis vom‘ im Wortlaut);
  bei 423 sind alle Geschäftszahlen gelesen, bei 9 nicht (`none`, keine geratene Zahl).
* **Frist (`frist_halt`):** 63 Kundmachungen nennen eine Frist für das Außerkrafttreten (62 ‚mit Ablauf des …‘, eine ‚mit …‘), 3 sagen ‚am Tage der Kundmachung‘. Keine überschreitet die Obergrenze selbst in der späteren Lesart (ab der Kundmachung): kein `nein`. 33 halten sie
  auch in der strengeren Lesart (ab dem ersten Erkenntnis) ein (`ja`), 30 sind `offen` (Art der Norm oder Erkenntnis fehlt, oder die Frist liegt zwischen den Lesarten). Bei den anderen 438 Kundmachungen gibt es keine Frist (`offen`).
* **Außerkrafttreten nach der Kundmachung (`ausser_kraft_nach_kundmachung`):** Eine Kundmachung verletzt es: **BGBl. Nr. 676/1989** (Tiroler Ladenschlußverordnung, Gesetzesnummer 10001003): Der VfGH hat mit Erkenntnis vom 14. März 1988 aufgehoben und
  bestimmt, ‚die Aufhebung tritt mit Ablauf des 30. November 1988 in Kraft‘; die Kundmachung ist mit dem 14. Dezember 1989 datiert und tritt laut RIS am 30. Dezember 1989 in Kraft, 13 Monate nach dem Tag des Außerkrafttretens. Die Aufhebung wäre rückwirkend (Kandidat für `site/fehler/`,
  zu prüfen gegen das PDF des BGBl; im Text des RIS steht der Tag so).
* **Reihenfolge der Tage (`reihenfolge_stimmt`, `erkenntnis_vor_kundmachung`):** Bei allen 432 Kundmachungen mit Erkenntnis liegt es vor dem Tag der Kundmachung (kein `nein`). Zwei Kundmachungen haben die Zustellung vor dem Erkenntnis: **BGBl. II Nr. 256/2010** (Universität Salzburg,
  Erkenntnis vom 17. 6. 2010, ‚zugestellt am 15. Juli 2008‘) und **BGBl. II Nr. 364/2010** (Universität Innsbruck, Erkenntnis vom 23. 9. 2010, ‚zugestellt am 9. November 2008‘): offenbar ein Schreibfehler im Jahr (2008 statt 2010), im RIS-Text so enthalten; Kandidaten für `site/fehler/`
  (zu prüfen gegen das PDF des BGBl).
* **Inkrafttreten (`inkraft_stimmt`):** Bei allen 175 Kundmachungen im BGBl. I und II ab 2004 mit Ausgabedatum in ‚BGBl authentisch‘ ist das Inkrafttreten im RIS der Folgetag der Ausgabe (§ 11 Abs. 1 BGBlG 2004). Für die übrigen 326 (BGBl vor 2004, Landesgesetzblatt und die geänderte
  Fassung der Geschäftsordnung, `20008523`, sowie `10001159`) ist das nicht prüfbar (`offen`); dort gilt die Annahme, dass der Tag der Kundmachung der Vortag des Inkrafttretens im RIS ist.
* **Kurztitel gegen Wortlaut (`titel_art_stimmt`):** 477 stimmen, 20 nicht (`nein`), 4 `offen` (Titel ohne Art). Die 20 sind Eigenheiten des RIS-Kurztitels, nicht der Kundmachungen: 11 heißen ‚VfGH-Aufhebung …‘, aber der Wortlaut stellt nur fest (‚… war gesetzwidrig‘), 9 heißen ‚VfGH-Ausspruch …‘, der Wortlaut hebt auf (‚… als gesetzwidrig aufgehoben‘). Kein Fehler einer Kundmachung.
* **Artikel im Eingang (`widrigkeit_passt`):** Bei 342 passt die Widrigkeit zum Artikel (139: gesetzwidrig, 140: verfassungswidrig); 157 haben keinen lesbaren Eingang (`offen`: ältere Kundmachungen und Kompetenzfeststellungen). Zwei Kundmachungen nennen Art. 139 und ‚verfassungswidrig‘ (`nein`):
  BGBl. II Nr. 346/2013 (Satzungsbestimmungen von Universitäten) und BGBl. II Nr. 104/2017 (Unkostenbeitrag, Universität Salzburg): ein Satzungsbeschluss wird als verfassungswidrig aufgehoben, obwohl Art. 139 ‚gesetzwidrig‘ sagt. Das ist so gemeint (die Widrigkeit der Verordnung gegen
  die Verfassung), aber ein Beleg dafür, dass ‚verfassungswidrig‘ allein kein Gesetz anzeigt (`Kundmachung.normart`).
* **Absender (`absender_passt`):** Bei 126 Kundmachungen mit Art. 140 und bei 71 Kompetenzfeststellungen muss der Bundeskanzler (Art. 140 Abs. 5 B-VG, § 56 Abs. 4 VfGG) beziehungsweise der Landeshauptmann (nur Gesetze) kundmachen. 150 tun das (`ja`), keine falsche (kein `nein`),
  351 `offen`: das Bundeskanzleramt (46 Kompetenzfeststellungen von 1926 bis 1969: Das Organ, nicht die Person, die § 56 Abs. 4 VfGG nennt), die Landesregierung (17), der Vizekanzler (eine, BGBl. I Nr. 81/2025: die Vertretung) und alle Kundmachungen ohne lesbaren Eingang oder von Verordnungen (Art. 139 Abs. 5 B-VG: ‚die zuständige oberste Behörde‘; 6 davon
  kommen von der Bundesregierung, 266 insgesamt von einem Bundesminister).
* **Wiederinkrafttreten (`wieder_genannt`):** Von den 22 Aufhebungen eines Gesetzes (Art. 140, ‚verfassungswidrig aufgehoben‘) sagen 20, ob Bestimmungen wieder in Kraft treten (alle: ‚treten nicht wieder in Kraft‘); zwei schweigen (`nein`): die zwei Kundmachungen des Landes Burgenland **LGBl. Nr. 24/2009**
  (Naturschutzgesetz) und **LGBl. Nr. 82/2018** (Mindestsicherungsgesetz). Art. 140 Abs. 6 B-VG verlangt die Verlautbarung ‚ob und welche gesetzlichen Bestimmungen wieder in Kraft treten‘. Kandidaten für `site/fehler/` (zu prüfen gegen das Landesgesetzblatt).
* **Geschäftszahlen (`gz_jahr_passt`, `doppelte_gz`):** Das Jahr einer Geschäftszahl liegt bei 423 Kundmachungen nicht nach dem Erkenntnis (kein `nein`). 17 Gruppen von Kundmachungen teilen eine Geschäftszahl; 15 davon haben verschiedene Widrigkeit (meist Kundmachungen zu demselben Erkenntnis für ein Gesetz, vom Bundeskanzler, und für eine
  Verordnung, vom zuständigen Ministerium), und 2 haben dieselbe Widrigkeit: die **Wiener Ladenschlußverordnung** (BGBl. Nr. 555/1988 und Nr. 550/1989: beide nennen die Geschäftszahl ‚V 82/87‘ mit verschiedenem Zusatz (zweites mit ‚-33‘, das Erkenntnis vom 28. 9. 1989; das erste vom 14. 6. 1988): zwei Erkenntnisse in derselben Rechtssache, die Daten erfassen den Zusatz nicht) und die Kanalbenützungsgebühr
  Trausdorf (LGBl. Nr. 48/2020 und LGBl. Nr. 7/2021, die zweite ist die ‚Berichtigung‘ der ersten, also eine beabsichtigte Doppelung).
* **Norm im Rechtsstand (`norm_im_rechtsstand`):** Bei 73 Bundeskundmachungen mit Aufhebung oder Feststellung der Verfassungswidrigkeit nennt der Spruch genau ein Bundesgesetz mit seinem Kurztitel (auch gebeugt, zum Beispiel ‚des Allgemeinen Sozialversicherungsgesetzes‘; Abkürzungen wie ‚ASVG‘ erkennt die Suche nicht); bei 66 davon hat das Projekt einen Rechtsstand (`ja`), bei 7 nicht (`offen`). Für die anderen 435 ist keine Norm erkannt (`offen`: Verordnungen, Landesrecht, Kompetenzfeststellungen und Aussprüche, die kein oder mehrere Bundesgesetze nennen).
  Das Feld `genannt` ist ein Suchtreffer im Wortlaut (das Gesetz, das der Spruch vor ‚in der Fassung‘ nennt), nicht die geprüfte Norm selbst; bei zwei Aussprüchen (‚Feststellung einer Verfassungswidrigkeit‘ im Kurztitel) ist das Gesetz nur so erkannt.
* **Anwendung auf frühere Tatbestände:** 80 Kundmachungen sagen, dass die Norm ‚nicht mehr anzuwenden‘ ist; ‚weiterhin anzuwenden‘ steht in keiner. Kein Satz prüft das (nur im Bestand gezählt).

## Nicht modelliert

Siehe `AustrianLawLean/Gruppen/VfghKundmachungen.lean`. Zusätzlich: die 23 Kundmachungen mit Aufhebung und Feststellung zugleich haben beide Aussprüche, aber nur eine Frist; ob die Frist der Aufhebung gilt, ist nicht unterschieden.
-/

-- Modultabelle: 501 VfGH-Kundmachungen: Fristen, Reihenfolge der Tage, Absender, Wiederinkrafttreten, Rechtsstand und Doppelte als Sätze über die ganze Liste, mit Hand- und Datenmutanten | `bestand_zaehlt`, `frist_halt`, `ausser_kraft_nach_kundmachung`, `reihenfolge_stimmt`, `wieder_genannt`, `doppelte_gz`, `mutanten_der_daten`

namespace AustrianLawLean.Gruppen.VfghKundmachungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Ergebnis einer Prüfung über eine Liste: (Zahl `ja`, Zahl `nein`, Zahl `offen`). -/
def ergebnis (l : List Kundmachung) (p : Kundmachung → Wertung) : Nat × Nat × Nat :=
  (zaehle l p ja, zaehle l p nein, zaehle l p offen)

/-! ## Bestand -/

/-- **Satz (Bestand):** 501 Kundmachungen, davon 472 im BGBl und 29 im Landesgesetzblatt (28 Burgenland, 1 Niederösterreich). -/
theorem bestand_zaehlt :
    daten.length = 501 ∧ (daten.filter fun v => v.land.isNone).length = 472 ∧ (daten.filter fun v => v.land.isSome).length = 29 ∧
    (daten.filter fun v => v.land == some "Burgenland").length = 28 ∧ (daten.filter fun v => v.land == some "Niederösterreich").length = 1 := by
  decide +kernel

/-- **Satz (Aussprüche):** 164 Kundmachungen heben nur auf, 242 stellen nur fest, 23 tun beides, 71 sind Kompetenzfeststellungen, bei einer ist der Ausspruch nicht gelesen. -/
theorem aussprueche_zaehlen :
    (daten.filter fun v => v.aussprueche == some [.aufhebung]).length = 164 ∧ (daten.filter fun v => v.aussprueche == some [.feststellung]).length = 242 ∧
    (daten.filter fun v => v.aussprueche == some [.aufhebung, .feststellung]).length = 23 ∧ (daten.filter fun v => v.aussprueche == some [.kompetenz]).length = 71 ∧
    (daten.filter fun v => v.aussprueche.isNone).length = 1 := by
  decide +kernel

/-- **Satz (Widrigkeit):** 139 Kundmachungen nennen ‚verfassungswidrig‘, 290 ‚gesetzwidrig‘, 71 (die Kompetenzfeststellungen) keine, bei einer ist der Wortlaut nicht gelesen; keine nennt beides. -/
theorem widrigkeiten_zaehlen :
    (daten.filter fun v => v.widrigkeiten == some [.verfassung]).length = 139 ∧ (daten.filter fun v => v.widrigkeiten == some [.gesetz]).length = 290 ∧
    (daten.filter fun v => v.widrigkeiten == some []).length = 71 ∧ (daten.filter fun v => v.widrigkeiten.isNone).length = 1 := by
  decide +kernel

/-- **Satz (Lesbarkeit):** 432 Kundmachungen nennen mindestens ein Erkenntnis mit Tag (eine mehrere), bei 423 sind alle Geschäftszahlen gelesen, bei 9 mindestens eine nicht. -/
theorem lesbarkeit_zaehlt :
    (daten.filter fun v => v.erkenntnisse.isSome).length = 432 ∧ (daten.filter fun v => (v.erkenntnisse.getD []).length > 1).length = 1 ∧
    (daten.filter fun v => v.erkenntnisse.isSome && (v.erkenntnisse.getD []).all (·.gz.isSome)).length = 423 ∧
    (daten.filter fun v => (v.erkenntnisse.getD []).any (·.gz.isNone)).length = 9 := by
  decide +kernel

/-- **Satz (Fristen und Anwendung):** 62 Kundmachungen setzen eine Frist ‚mit Ablauf des …‘, eine ‚mit …‘ (`ab`), 3 sagen ‚am Tage der Kundmachung‘ (`kundmachungAm`), keine ‚mit Ablauf des Tages der Kundmachung‘ (`kundmachungAblauf`). 80 sagen ‚nicht mehr anzuwenden‘, keine ‚weiterhin anzuwenden‘. -/
theorem fristen_zaehlen :
    (daten.filter fun v => (v.ausserKraft.getD []).any fun w => match w with | .ablauf _ => true | _ => false).length = 62 ∧
    (daten.filter fun v => (v.ausserKraft.getD []).any fun w => match w with | .ab _ => true | _ => false).length = 1 ∧
    (daten.filter fun v => (v.ausserKraft.getD []).contains .kundmachungAm).length = 3 ∧
    (daten.filter fun v => (v.ausserKraft.getD []).contains .kundmachungAblauf).length = 0 ∧
    (daten.filter fun v => v.anwendung == some .nichtMehr).length = 80 ∧ (daten.filter fun v => v.anwendung == some .weiterhin).length = 0 := by
  decide +kernel

/-- **Satz (Absender):** 150 Kundmachungen kommen vom Bundeskanzler, 46 vom Bundeskanzleramt, 6 von der Bundesregierung, 266 von einem Bundesminister, eine vom Bundesministerium, eine vom Vizekanzler, 17 von der Landesregierung
und 11 vom Landeshauptmann; bei 3 ist der Absender nicht gelesen. -/
theorem absender_zaehlt :
    (daten.filter fun v => v.absender == some .bundeskanzler).length = 150 ∧ (daten.filter fun v => v.absender == some .bundeskanzleramt).length = 46 ∧
    (daten.filter fun v => v.absender == some .bundesregierung).length = 6 ∧ (daten.filter fun v => v.absender == some .bundesminister).length = 266 ∧
    (daten.filter fun v => v.absender == some .bundesministerium).length = 1 ∧ (daten.filter fun v => v.absender == some .vizekanzler).length = 1 ∧
    (daten.filter fun v => v.absender == some .landesregierung).length = 17 ∧ (daten.filter fun v => v.absender == some .landeshauptmann).length = 11 ∧
    (daten.filter fun v => v.absender.isNone).length = 3 := by
  decide +kernel

/-! ## Fristen -/

/-- **Satz (Frist hält die Obergrenze ein):** Von 63 Kundmachungen mit Frist halten 33 sie schon ab dem Erkenntnis ein (`ja`), keine überschreitet sie selbst ab der Kundmachung (`nein`), 30 sind `offen` (die Lesart ist nicht entschieden); die übrigen 438 haben keine Frist (`offen`). -/
theorem frist_halt : ergebnis daten fristHalt = (33, 0, 468) ∧ (daten.filter hatFrist).length = 63 := by
  decide +kernel

/-- **Satz (Frist nach dem Wortlaut):** Der Kundmachungstag des B-VG (‚am Tage der Kundmachung‘) ist keine Frist. -/
theorem kundmachungstag_ist_keine_frist : Wirkung.kundmachungAm.istFrist = false ∧ Wirkung.kundmachungAblauf.istFrist = false := by
  decide +kernel

/-- **Satz (Außerkrafttreten nicht vor der Kundmachung):** Bei 65 Kundmachungen liegt es nicht vor dem Tag der Kundmachung (`ja`), bei einer davor (`nein`): BGBl. Nr. 676/1989, Tiroler Ladenschlußverordnung. `offen`, wo kein Satz über die Frist gelesen ist. -/
theorem ausser_kraft_nach_kundmachung :
    ergebnis daten ausserKraftNachKundmachung = (65, 1, 435) ∧ verletzt daten ausserKraftNachKundmachung = ["NOR11001006"] := by
  decide +kernel

/-! ## Reihenfolge der Tage -/

/-- **Satz (Erkenntnis vor Kundmachung):** Bei allen 432 Kundmachungen mit Erkenntnis liegt es vor dem Tag der Kundmachung, bei den übrigen 69 ist es nicht gelesen (`offen`). -/
theorem erkenntnis_vor_kundmachung : ergebnis daten erkenntnisVorKundmachung = (432, 0, 69) := by
  decide +kernel

/-- **Satz (Reihenfolge):** 430 Kundmachungen haben Erkenntnis, Zustellung, Datum und Kundmachung in der richtigen Reihenfolge, zwei nicht: BGBl. II Nr. 256/2010 und BGBl. II Nr. 364/2010 (Zustellung ‚2008‘ vor dem Erkenntnis ‚2010‘). -/
theorem reihenfolge_stimmt : ergebnis daten reihenfolgeStimmt = (430, 2, 69) ∧ verletzt daten reihenfolgeStimmt = ["NOR40121816", "NOR40122817"] := by
  decide +kernel

/-- **Satz (Inkrafttreten):** Bei den 175 Kundmachungen mit Ausgabedatum in BGBl authentisch ist das Inkrafttreten im RIS der Folgetag der Ausgabe, bei keiner anders. -/
theorem inkraft_stimmt : ergebnis daten inkraftStimmt = (175, 0, 326) := by
  decide +kernel

/-- **Satz (Land):** Jede Kundmachung im Landesgesetzblatt hat ein Land, keine im BGBl. -/
theorem land_passt : ergebnis daten landPasst = (501, 0, 0) := by
  decide +kernel

/-! ## Art, Eingang, Absender -/

/-- **Satz (Kurztitel gegen Wortlaut):** Bei 477 Kundmachungen stimmt die Art im Kurztitel mit dem Wortlaut, bei 20 nicht (`nein`; Eigenheit des RIS-Kurztitels), 4 sind `offen`. -/
theorem titel_art_stimmt :
    ergebnis daten titelArtStimmt = (477, 20, 4) ∧
    verletzt daten titelArtStimmt = ["NOR11000927", "NOR11000987", "NOR11001097", "NOR11001098", "NOR11001197", "NOR11001250", "NOR11001553", "NOR30000770", "NOR30001928",
      "NOR30003466", "LBG30000398", "NOR30005273", "NOR40132640", "NOR40196264", "NOR40201837", "NOR40225768", "LBG40023486", "NOR40247467", "NOR40251180", "NOR40265749"] := by
  decide +kernel

/-- **Satz (Artikel im Eingang):** Bei 342 Kundmachungen passt die Widrigkeit zum Artikel im Eingang, bei zwei nicht: BGBl. II Nr. 346/2013 und BGBl. II Nr. 104/2017 (Art. 139, ‚verfassungswidrig‘). 157 haben keinen lesbaren Eingang (`offen`). -/
theorem widrigkeit_passt :
    ergebnis daten widrigkeitPasstZumArtikel = (342, 2, 157) ∧ verletzt daten widrigkeitPasstZumArtikel = ["NOR40158385", "NOR40192409"] := by
  decide +kernel

/-- **Satz (Absender):** Bei 197 Kundmachungen (126 mit Art. 140, 71 Kompetenzfeststellungen) muss der Bundeskanzler beziehungsweise Landeshauptmann kundmachen; 150 tun das, bei keiner ist der Absender ein anderer (`nein`); die anderen 351 sind `offen`. -/
theorem absender_passt_ergebnis :
    ergebnis daten absenderPasst = (150, 0, 351) ∧ (daten.filter verlangtBundeskanzler).length = 197 := by
  decide +kernel

/-! ## Wiederinkrafttreten und Rechtsstand -/

/-- **Satz (Wiederinkrafttreten, Art. 140 Abs. 6 B-VG):** 22 Kundmachungen heben ein Gesetz auf; 20 sagen, dass keine früheren Bestimmungen wieder in Kraft treten (`ja`), zwei schweigen: LGBl. Burgenland Nr. 24/2009 und Nr. 82/2018 (`nein`). -/
theorem wieder_genannt :
    ergebnis daten wiederGenannt = (20, 2, 479) ∧ verletzt daten wiederGenannt = ["LBG30000750", "LBG40020526"] ∧ (daten.filter hebtGesetzAuf).length = 22 := by
  decide +kernel

/-- **Satz (Norm im Rechtsstand):** Bei 66 Kundmachungen nennt der Spruch ein Bundesgesetz, das im Projekt einen Rechtsstand hat (`ja`); bei den anderen 435 `offen` (das Projekt kennt es nicht, oder der Spruch nennt keines). Nie `nein`. -/
theorem norm_im_rechtsstand :
    ergebnis daten (normImRechtsstand rechtsstand) = (66, 0, 435) ∧ (daten.filter fun v => v.genannt.isSome).length = 73 := by
  decide +kernel

/-! ## Geschäftszahlen -/

/-- **Satz (Jahr der Geschäftszahl):** Bei 423 Kundmachungen liegt das Jahr jeder Geschäftszahl nicht nach dem Erkenntnis, bei keiner danach. -/
theorem gz_jahr_passt : ergebnis daten gzJahrPasst = (423, 0, 78) := by
  decide +kernel

/-- **Satz (Doppelte sichtbar):** 17 Gruppen von Kundmachungen teilen eine Geschäftszahl; in 15 haben die Kundmachungen verschiedene Widrigkeit (meist Gesetz und Verordnung desselben Erkenntnisses), in 2 dieselbe: die Wiener Ladenschlußverordnung (BGBl. Nr. 555/1988 und Nr. 550/1989) und die Kanalbenützungsgebühr
Trausdorf (LGBl. Burgenland Nr. 48/2020 und Nr. 7/2021, Berichtigung). -/
theorem doppelte_gz :
    (doppelte daten).length = 17 ∧ (doppelteGleicheArt daten).map (fun g => g.map (·.nor)) = [["NOR11000989", "NOR11001002"], ["LBG40022651", "LBG40023486"]] := by
  decide +kernel

/-! ## Gegenproben und Handmutanten -/

/-- Ein Muster (erfunden, kein Datensatz des RIS): Der Bundeskanzler macht die Aufhebung eines Bundesgesetzes kund. Erkenntnis vom 10. 12. 2009, zugestellt am 15. 1. 2010, Kundmachung vom 26. 2. 2010, ausgegeben am 1. 3. 2010
(BGBl. I), die Aufhebung tritt mit Ablauf des 31. 12. 2010 in Kraft. -/
def basisGesetz : Kundmachung :=
  { titel := "Muster: VfGH-Aufhebung eines Bundesgesetzes", organ := .bgbl ⟨BglTeil.i, 1, 2010⟩, land := none,
    gesetzesnummer := "00000001", nor := "NORMUSTER1", bestimmungen := ["NORMUSTER2"],
    inkraft := ⟨2010, 3, 2⟩, ausgabe := some ⟨2010, 3, 1⟩, datiert := some ⟨2010, 2, 26⟩,
    absender := some .bundeskanzler, titelArt := .aufhebung, ingress := some [140],
    aussprueche := some [.aufhebung], widrigkeiten := some [.verfassung],
    erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 100, 2009⟩]⟩], zugestellt := some ⟨2010, 1, 15⟩,
    ausserKraft := some [.ablauf ⟨2010, 12, 31⟩], wieder := some .nichtInKraft, anwendung := some .nichtMehr,
    genannt := some "10008147", geaendertDurch := none }

/-- Dieselbe Kundmachung für eine Verordnung (Art. 139): das zuständige Ministerium, Frist bis 31. 5. 2010. -/
def basisVerordnung : Kundmachung :=
  { basisGesetz with
    titel := "Muster: VfGH-Aufhebung einer Verordnung", nor := "NORMUSTER3", ingress := some [139], widrigkeiten := some [.gesetz],
    absender := some .bundesminister, ausserKraft := some [.ablauf ⟨2010, 5, 31⟩], genannt := none }

/-- **Gegenprobe:** Das Muster besteht jede Prüfung. -/
theorem basis_besteht :
    fristHalt basisGesetz = ja ∧ ausserKraftNachKundmachung basisGesetz = ja ∧ erkenntnisVorKundmachung basisGesetz = ja ∧ reihenfolgeStimmt basisGesetz = ja ∧
    inkraftStimmt basisGesetz = ja ∧ landPasst basisGesetz = ja ∧ titelArtStimmt basisGesetz = ja ∧ widrigkeitPasstZumArtikel basisGesetz = ja ∧
    absenderPasst basisGesetz = ja ∧ wiederGenannt basisGesetz = ja ∧ normImRechtsstand ["10008147"] basisGesetz = ja ∧ gzJahrPasst basisGesetz = ja ∧
    fristHalt basisVerordnung = ja ∧ widrigkeitPasstZumArtikel basisVerordnung = ja := by
  decide +kernel

/-- **Mutanten der Frist (Gesetz):** Frist bis 31. 8. 2011 (zwischen den Lesarten: mehr als 18 Monate ab dem Erkenntnis, weniger als 18 ab der Kundmachung): `offen`; bis 31. 12. 2012: `nein`. Ohne Erkenntnis: nie `ja`.
Eine Kundmachung ohne Frist ist `offen`. -/
theorem mutant_frist_gesetz :
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 8, 31⟩] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2012, 12, 31⟩] } = nein ∧
    fristHalt { basisGesetz with erkenntnisse := none } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 12, 31⟩, .ablauf ⟨2012, 12, 31⟩] } = nein := by
  decide +kernel

/-- **Mutanten der Frist (Verordnung):** sechs Monate ab dem Erkenntnis (bis 10. 6. 2010) `ja`; bis 31. 12. 2010 (mehr als sechs, aber unter 18 Monaten) `offen`; bis 31. 12. 2012 `nein`. Mit unklarer Art der Norm (kein Eingang, ‚verfassungswidrig‘): `offen`. -/
theorem mutant_frist_verordnung :
    fristHalt { basisVerordnung with ausserKraft := some [.ablauf ⟨2010, 6, 10⟩] } = ja ∧
    fristHalt { basisVerordnung with ausserKraft := some [.ablauf ⟨2010, 12, 31⟩] } = offen ∧
    fristHalt { basisVerordnung with ausserKraft := some [.ablauf ⟨2012, 12, 31⟩] } = nein ∧
    fristHalt { basisVerordnung with ingress := none, widrigkeiten := some [.verfassung], ausserKraft := some [.ablauf ⟨2012, 12, 31⟩] } = offen := by
  decide +kernel

/-- **Mutanten der Fassung des B-VG:** Dieselben Abstände (Erkenntnis, Kundmachung, Frist 15 Monate nach dem Kundmachungstag) ergeben vor dem 6. 6. 1992 (Grenze ein Jahr) `nein`, danach (Grenze 18 Monate) `ja`.
Vor dem 19. 12. 1945 führt das RIS keine Fassung: `offen`. -/
theorem mutant_frist_fassung :
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1991, 5, 10⟩, none⟩], inkraft := ⟨1991, 6, 2⟩, ausgabe := none, ausserKraft := some [.ablauf ⟨1992, 9, 30⟩] } = nein ∧
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1992, 6, 10⟩, none⟩], inkraft := ⟨1992, 7, 2⟩, ausgabe := none, ausserKraft := some [.ablauf ⟨1993, 9, 30⟩] } = ja ∧
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1930, 6, 10⟩, none⟩], inkraft := ⟨1930, 7, 2⟩, ausgabe := none, ausserKraft := some [.ablauf ⟨1935, 9, 30⟩] } = offen := by
  decide +kernel

/-- **Mutanten der Reihenfolge:** Erkenntnis am Tag der Kundmachung oder danach (`nein`), Zustellung vor dem Erkenntnis (`nein`), Zustellung nach der Kundmachung (`nein`), Datum der Kundmachung nach dem Tag der Kundmachung (`nein`).
Ohne Erkenntnis `offen`. -/
theorem mutant_reihenfolge :
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := some [⟨⟨2010, 3, 1⟩, none⟩] } = nein ∧
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := some [⟨⟨2010, 4, 1⟩, none⟩] } = nein ∧
    reihenfolgeStimmt { basisGesetz with zugestellt := some ⟨2009, 12, 9⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with zugestellt := some ⟨2010, 3, 5⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with datiert := some ⟨2010, 3, 5⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with erkenntnisse := none } = offen := by
  decide +kernel

/-- **Mutanten des Außerkrafttretens:** ‚mit Ablauf des 27. 2. 2010‘ (die Aufhebung gilt ab 28. 2., vor der Kundmachung am 1. 3., `nein`); ‚mit Ablauf des 28. 2. 2010‘ (ab dem Tag der Kundmachung selbst, wie nach altem B-VG, `ja`);
‚mit Ablauf des 1. 3. 2010‘ (`ja`); ‚am 1. 3. 2010‘ (`ja`); ‚am Tage der Kundmachung‘ (`ja`); ‚am 28. 2. 2010‘ (`nein`). -/
theorem mutant_ausser_kraft :
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 2, 27⟩] } = nein ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 2, 28⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 3, 1⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ab ⟨2010, 3, 1⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.kundmachungAm] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ab ⟨2010, 2, 28⟩] } = nein ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := none } = offen := by
  decide +kernel

/-- **Mutanten des Inkrafttretens:** zwei Tage nach der Ausgabe (`nein`), am Tag der Ausgabe (`nein`); eine Änderung im Kopf (`geaendertDurch`) oder keine Ausgabe: `offen`. -/
theorem mutant_inkraft :
    inkraftStimmt { basisGesetz with inkraft := ⟨2010, 3, 3⟩ } = nein ∧
    inkraftStimmt { basisGesetz with inkraft := ⟨2010, 3, 1⟩ } = nein ∧
    inkraftStimmt { basisGesetz with geaendertDurch := some "BGBl. I Nr. 2/2010" } = offen ∧
    inkraftStimmt { basisGesetz with ausgabe := none } = offen := by
  decide +kernel

/-- **Mutanten von Art, Eingang und Land:** Art ‚Kompetenzfeststellung‘ bei einer Aufhebung (`nein`), ‚Ausspruch‘ bei einer Aufhebung (`nein`); Art. 139 mit ‚verfassungswidrig‘ (`nein`), Art. 140 mit ‚gesetzwidrig‘ (`nein`);
LGBl ohne Land (`nein`), BGBl mit Land (`nein`). -/
theorem mutant_art_eingang_land :
    titelArtStimmt { basisGesetz with titelArt := .kompetenz } = nein ∧ titelArtStimmt { basisGesetz with titelArt := .ausspruch } = nein ∧
    titelArtStimmt { basisGesetz with titelArt := .andere } = offen ∧
    widrigkeitPasstZumArtikel { basisGesetz with ingress := some [139] } = nein ∧
    widrigkeitPasstZumArtikel { basisVerordnung with ingress := some [140] } = nein ∧
    widrigkeitPasstZumArtikel { basisGesetz with ingress := none } = offen ∧
    landPasst { basisGesetz with organ := .lgbl 1 2010 } = nein ∧ landPasst { basisGesetz with land := some "Burgenland" } = nein := by
  decide +kernel

/-- **Mutanten des Absenders:** Ein Bundesminister macht ein Gesetz kund (`nein`), der Landeshauptmann (`ja`), die Landesregierung oder das Bundeskanzleramt (`offen`); eine Kompetenzfeststellung durch den Landeshauptmann (`nein`).
Eine Verordnung vom Bundesminister ist `offen` (Art. 139 Abs. 5: ‚die zuständige oberste Behörde‘). -/
theorem mutant_absender :
    absenderPasst { basisGesetz with absender := some .bundesminister } = nein ∧
    absenderPasst { basisGesetz with absender := some .landeshauptmann } = ja ∧
    absenderPasst { basisGesetz with absender := some .landesregierung } = offen ∧
    absenderPasst { basisGesetz with absender := some .bundeskanzleramt } = offen ∧
    absenderPasst { basisGesetz with aussprueche := some [.kompetenz], widrigkeiten := some [], absender := some .landeshauptmann } = nein ∧
    absenderPasst { basisGesetz with aussprueche := some [.kompetenz], widrigkeiten := some [], absender := some .bundesregierung } = nein ∧
    absenderPasst basisVerordnung = offen := by
  decide +kernel

/-- **Mutanten des Wiederinkrafttretens:** Schweigt die Aufhebung eines Gesetzes (`nichtGenannt`), ist es `nein`; ‚treten wieder in Kraft‘ ist `ja`; ohne Eingang oder bei einer Verordnung `offen`; ohne gelesene Angabe `offen`. -/
theorem mutant_wieder :
    wiederGenannt { basisGesetz with wieder := some .nichtGenannt } = nein ∧
    wiederGenannt { basisGesetz with wieder := some .inKraft } = ja ∧
    wiederGenannt { basisGesetz with ingress := none, wieder := some .nichtGenannt } = offen ∧
    wiederGenannt { basisVerordnung with wieder := some .nichtGenannt } = offen ∧
    wiederGenannt { basisGesetz with wieder := none } = offen ∧
    wiederGenannt { basisGesetz with aussprueche := some [.feststellung], wieder := some .nichtGenannt } = offen := by
  decide +kernel

/-- **Mutanten des Rechtsstands:** Ein Gesetz ohne Rechtsstand im Projekt (`offen`, nie `nein`); ohne genanntes Gesetz `offen`. -/
theorem mutant_rechtsstand :
    normImRechtsstand ["10008147"] { basisGesetz with genannt := some "99999999" } = offen ∧
    normImRechtsstand [] basisGesetz = offen ∧ normImRechtsstand ["10008147"] { basisGesetz with genannt := none } = offen := by
  decide +kernel

/-- **Mutanten der Geschäftszahl:** Jahr nach dem Erkenntnis (`nein`); ohne Geschäftszahl `offen`. -/
theorem mutant_gz :
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 100, 2010⟩]⟩] } = nein ∧
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, none⟩] } = offen ∧
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 100, 2009⟩, ⟨"G", 7, 2012⟩]⟩] } = nein := by
  decide +kernel

/-- Eine zweite Kundmachung zum selben Erkenntnis, für eine Verordnung. -/
def zweiteKundmachung : Kundmachung := { basisVerordnung with nor := "NORMUSTER4", gesetzesnummer := "00000002" }

/-- **Mutanten der Doppelten:** Dieselbe Geschäftszahl in einer Kundmachung für ein Gesetz und einer für eine Verordnung ist ein Doppel, aber keines derselben Art; mit derselben Widrigkeit ist es eines derselben Art; andere
Geschäftszahl, dieselbe Kundmachung zweimal oder keine Geschäftszahl sind keine Doppelten. -/
theorem mutant_doppelte :
    (doppelte [basisGesetz, zweiteKundmachung]).length = 1 ∧ (doppelteGleicheArt [basisGesetz, zweiteKundmachung]).length = 0 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with widrigkeiten := some [.verfassung] }]).length = 1 ∧
    (doppelteGleicheArt [basisGesetz, { zweiteKundmachung with widrigkeiten := some [.verfassung] }]).length = 1 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 101, 2009⟩]⟩] }]).length = 0 ∧
    (doppelte [basisGesetz, basisGesetz]).length = 0 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with erkenntnisse := some [⟨⟨2009, 12, 10⟩, none⟩] }]).length = 0 := by
  decide +kernel

/-! ## Mutanten der Daten

Jeder Satz über die ganze Liste wird an einer Mutation der echten Daten geprüft: Ändert man die Daten so, dass die Aussage falsch sein müsste, muss der Satz anschlagen (die Zahl der `nein` steigt).
-/

/-- Mutation: alle Fristen um drei Jahre verlängert. -/
def fristPlusDreiJahre (v : Kundmachung) : Kundmachung :=
  { v with ausserKraft := v.ausserKraft.map (·.map fun w => match w with
      | .ablauf d => .ablauf (Datum.plusMonate d 36) | .ab d => .ab (Datum.plusMonate d 36) | w => w) }

/-- Mutation: jedes Erkenntnis auf den Tag des Inkrafttretens der Kundmachung gelegt. -/
def erkenntnisSpaet (v : Kundmachung) : Kundmachung :=
  { v with erkenntnisse := v.erkenntnisse.map (·.map fun e => { e with datum := v.inkraft }) }

/-- Mutation: jede Zustellung auf den 1. 1. 1900 gelegt. -/
def zustellungFrueh (v : Kundmachung) : Kundmachung := { v with zugestellt := v.zugestellt.map fun _ => ⟨1900, 1, 1⟩ }

/-- Mutation: jedes Außerkrafttreten auf den 1. 1. 1900 gelegt. -/
def ausserKraftFrueh (v : Kundmachung) : Kundmachung :=
  { v with ausserKraft := v.ausserKraft.map (·.map fun w => match w with | .ablauf _ => .ablauf ⟨1900, 1, 1⟩ | .ab _ => .ab ⟨1900, 1, 1⟩ | w => w) }

/-- Mutation: jedes Inkrafttreten um einen Tag verschoben. -/
def inkraftPlusEinTag (v : Kundmachung) : Kundmachung := { v with inkraft := Datum.folgetag v.inkraft }

/-- Mutation: jede Art im Kurztitel zur Kompetenzfeststellung gemacht. -/
def titelKompetenz (v : Kundmachung) : Kundmachung := { v with titelArt := .kompetenz }

/-- Mutation: Art. 139 und 140 im Eingang vertauscht. -/
def eingangVertauscht (v : Kundmachung) : Kundmachung :=
  { v with ingress := v.ingress.map (·.map fun a => if a == 139 then 140 else 139) }

/-- Mutation: jeder Absender ein Bundesminister. -/
def absenderMinister (v : Kundmachung) : Kundmachung := { v with absender := some .bundesminister }

/-- Mutation: jede Kundmachung schweigt zum Wiederinkrafttreten. -/
def wiederStumm (v : Kundmachung) : Kundmachung := { v with wieder := v.wieder.map fun _ => .nichtGenannt }

/-- Mutation: das genannte Gesetz ist keines mit Rechtsstand. -/
def genanntUnbekannt (v : Kundmachung) : Kundmachung := { v with genannt := v.genannt.map fun _ => "00000000" }

/-- Mutation: jedes Jahr einer Geschäftszahl um 1000 erhöht. -/
def gzJahrSpaet (v : Kundmachung) : Kundmachung :=
  { v with erkenntnisse := v.erkenntnisse.map (·.map fun e => { e with gz := e.gz.map (·.map fun g => { g with jahr := g.jahr + 1000 }) }) }

/-- Mutation: jedes Land entfernt. -/
def landEntfernt (v : Kundmachung) : Kundmachung := { v with land := none }

/-- **Mutanten der Daten:** Jede Mutation lässt die Sätze anschlagen: Fristen +3 Jahre: 61 Kundmachungen `nein` (statt 0), kein `ja`; Erkenntnis am Tag der Kundmachung: alle 432 `nein`; Zustellung 1900: 342 mit Zustellung und Erkenntnis `nein`;
Außerkrafttreten 1900: 63 `nein`; Inkrafttreten +1 Tag: alle 175 `nein`; Kurztitel ‚Kompetenzfeststellung‘: 429 `nein`; Eingang vertauscht: 342 `nein`, nur noch die 2 früheren `nein` sind `ja`; Absender Bundesminister: 197 `nein`; Schweigen: 22 `nein`;
unbekanntes Gesetz: kein `ja`; Jahr +1000: 422 `nein`; Land entfernt: 29 `nein`. -/
theorem mutanten_der_daten :
    ergebnis (daten.map fristPlusDreiJahre) fristHalt = (0, 61, 440) ∧
    ergebnis (daten.map erkenntnisSpaet) erkenntnisVorKundmachung = (0, 432, 69) ∧
    ergebnis (daten.map zustellungFrueh) reihenfolgeStimmt = (90, 342, 69) ∧
    ergebnis (daten.map ausserKraftFrueh) ausserKraftNachKundmachung = (3, 63, 435) ∧
    ergebnis (daten.map inkraftPlusEinTag) inkraftStimmt = (0, 175, 326) ∧
    ergebnis (daten.map titelKompetenz) titelArtStimmt = (71, 429, 1) ∧
    ergebnis (daten.map eingangVertauscht) widrigkeitPasstZumArtikel = (2, 342, 157) ∧
    ergebnis (daten.map absenderMinister) absenderPasst = (0, 197, 304) ∧
    ergebnis (daten.map wiederStumm) wiederGenannt = (0, 22, 479) ∧
    ergebnis (daten.map genanntUnbekannt) (normImRechtsstand rechtsstand) = (0, 0, 501) ∧
    ergebnis (daten.map gzJahrSpaet) gzJahrPasst = (1, 422, 78) ∧
    ergebnis (daten.map landEntfernt) landPasst = (472, 29, 0) := by
  decide +kernel

/-- Die zwei echten Kundmachungen der Wiener Ladenschlußverordnung (BGBl. Nr. 555/1988 und Nr. 550/1989), die dieselbe Geschäftszahl nennen. -/
def echtesPaar : List Kundmachung := daten.filter fun v => v.nor == "NOR11000989" || v.nor == "NOR11001002"

/-- Mutation: jede Geschäftszahl um das Jahr der Kundmachung verschoben (die Nummer wird verschieden). -/
def gzVerschoben (v : Kundmachung) : Kundmachung :=
  { v with erkenntnisse := v.erkenntnisse.map (·.map fun e => { e with gz := e.gz.map (·.map fun g => { g with nr := g.nr + v.inkraft.jahr }) }) }

/-- **Mutation der Doppelten:** Die zwei echten Kundmachungen mit derselben Geschäftszahl sind eine Gruppe von Doppelten derselben Art; verschiebt man die Geschäftszahlen, gibt es keine Doppelten mehr. -/
theorem mutant_doppelte_daten :
    (doppelte echtesPaar).length = 1 ∧ (doppelteGleicheArt echtesPaar).length = 1 ∧ (doppelte (echtesPaar.map gzVerschoben)).length = 0 := by
  decide +kernel

end AustrianLawLean.Gruppen.VfghKundmachungen
