import AustrianLawLean.Gruppen.VfghKundmachungenDaten

/-!
# Gruppe ‚VfGH-Kundmachungen‘: Sätze über die ganze Liste

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Instanzen (`VfghKundmachungen.daten`, erzeugt von `tools/gruppen_formal.py` aus dem RIS,
Fassung vom 16. 12. 2026, und den PDF-Köpfen der Stücke des BGBl) und die Prüffunktionen (`AustrianLawLean/Gruppen/VfghKundmachungen.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlagen (Art. 138 bis 140 B-VG, §§ 56, 59, 64 VfGG,
§ 11 Abs. 1 BGBlG 2004) und die Fassungsgeschichte der Fristobergrenzen stehen im Kopf von `AustrianLawLean/Gruppen/VfghKundmachungen.lean`. Jeder Satz hat drei Ausgänge (`ja`, `nein`, `offen`); was der Wortlaut nicht sagt, ist `offen`, nicht ‚erfüllt‘.
Die Reihenfolge der Liste ist das Inkrafttreten im RIS, bei gleichem Tag das Land und die Gesetzesnummer. Sätze, die nur Zahlen oder RIS-Eigenheiten festhalten (kein Rechtssatz), stehen gesondert in den Abschnitten ‚Bestand‘ und ‚RIS-Hinweise‘.

## Befunde

* **Tag der Kundmachung:** 466 von 501 Kundmachungen haben einen belegten Ausgabetag (176 aus ‚BGBl authentisch‘, 290 aus dem Kopf des PDF des Stücks, ‚Ausgegeben am …‘); 29 im Landesgesetzblatt und 6 im BGBl vor 1934
  (das RIS führt kein PDF) haben keinen. Bei 21 Kundmachungen mit Frist (alle BGBl 1986 bis 1991 und LGBl 2005 bis 2007) ist das RIS-Inkrafttreten nicht der Folgetag der Ausgabe, sondern der Tag, an dem die Aufhebung wirkt
  (`inkraftIstWirkungstag`; BGBl. Nr. 68/1986: ausgegeben am 11. Feber 1986, RIS-Inkrafttreten 1. 10. 1986): Bei den 18 mit belegter Ausgabe ist der Tag der Kundmachung der Ausgabetag, bei den 3 im LGBl unbekannt (`none`, alle Prüfungen `offen`).
  Eine früher getroffene Annahme (‚Tag der Kundmachung = Vortag des RIS-Inkrafttretens‘) galt für diese 21 nicht und hätte `ausser_kraft_nach_kundmachung` für sie leer erfüllt; sie gilt jetzt nur noch für Kundmachungen **ohne** Frist (`Kundmachung.tag`).
  Die Annahme bestätigt `annahme_tag_stimmt` an 399 Kundmachungen ohne Frist mit belegter Ausgabe und widerlegt sie bei 3 Stücken von 1991 und 1992, bei denen das RIS den Tag der Ausgabe selbst führt (BGBl. Nr. 600/1991, 72/1992, 60/1992).
* **Frist (`frist_halt`):** 63 Kundmachungen nennen eine Frist für das Außerkrafttreten (62 ‚mit Ablauf des …‘, eine ‚mit …‘), 3 sagen ‚am Tage der Kundmachung‘ (das ist keine Frist). Keine überschreitet die Obergrenze selbst in der späteren Lesart (ab der Kundmachung): kein `nein`.
  33 halten sie auch in der strengeren Lesart (ab dem ersten Erkenntnis) ein (`ja`), 30 sind `offen` (Art der Norm oder Erkenntnis fehlt, die Frist liegt zwischen den Lesarten, oder der Tag der Kundmachung ist unbekannt: 4 im LGBl). Bei den anderen 438 Kundmachungen gibt es keine Frist (`offen`).
  Die Obergrenzen und ihre Stichtage binden `fristgrenzen_stichtage` und `fristgrenzen_an_den_raendern` (je Stichtag ein Tag davor und danach, Fristen genau an den Grenzen).
* **Außerkrafttreten nach der Kundmachung (`ausser_kraft_nach_kundmachung`):** Von den 63 mit Frist haben 59 einen belegten Tag der Kundmachung und werden wirklich verglichen (58 `ja`, eine `nein`), 4 sind `offen`. Die eine Verletzung: **BGBl. Nr. 676/1989** (Tiroler Ladenschlußverordnung, Gesetzesnummer 10001003):
  Der VfGH hat mit Erkenntnis vom 14. März 1988 aufgehoben und bestimmt, die Aufhebung trete mit Ablauf des 30. November 1988 in Kraft; die Kundmachung ist mit dem 14. Dezember 1989 datiert und am 29. Dezember 1989 ausgegeben (laut BGBl-PDF; RIS-Inkrafttreten 30. 12. 1989),
  13 Monate nach dem Tag des Außerkrafttretens. Ein Mangel im authentischen BGBl, kein Lesefehler (Wortlaut im Bericht `reviews/2026-12-17-gruppe-vfgh.md`).
* **Reihenfolge der Tage (`reihenfolge_stimmt`, `erkenntnis_vor_kundmachung`):** Bei allen 428 Kundmachungen mit Erkenntnis und bekanntem Tag der Kundmachung liegt das Erkenntnis davor (kein `nein`), bei 73 ist es `offen` (kein Erkenntnis gelesen oder Tag unbekannt). Zwei Kundmachungen haben die Zustellung vor dem Erkenntnis:
  **BGBl. II Nr. 256/2010** (Universität Salzburg, Erkenntnis vom 17. 6. 2010, ‚zugestellt am 15. Juli 2008‘) und **BGBl. II Nr. 364/2010** (Universität Innsbruck, Erkenntnis vom 23. 9. 2010, ‚zugestellt am 9. November 2008‘): Schreibfehler im Jahr im authentischen BGBl (2008 statt 2010).
* **Artikel im Eingang (`widrigkeit_passt`):** 77 Kundmachungen haben keinen Eingang im Wortlaut (71 Kompetenzfeststellungen, 6 ältere), 289 nennen Art. 139 und 135 Art. 140; bei keiner versagt das Muster mehr (`none` kommt nicht vor; vorher 86 ohne Eingang, davon 75 lesbar).
  Bei 421 passt die Widrigkeit zum Artikel (139: gesetzwidrig, 140: verfassungswidrig), keine widerspricht (Art. 140 mit ‚gesetzwidrig‘); 80 sind `offen` (kein Eingang, Art. 139 mit ‚verfassungswidrig‘ oder ‚rechtswidrig‘ bei Satzungen und anderen Verordnungen). Das Muster liest ‚Art. 139 Abs. 5 erster Satz B-VG‘, ‚Art. 140 Abs. 4, 5 und 6 sowie …‘, ‚… Art. 140 Abs. 5 wird kundgemacht‘,
  ‚verlautbart gemäß Art. 140 Abs. 5 B-VG:‘ und ‚§ 139 Abs. 5 des Bundes-Verfassungsgesetzes‘ (BGBl. Nr. 591/1988, 194/1989, 207/1989).
* **Absender (`absender_passt`):** Bei 135 Kundmachungen mit Art. 140 und 71 Kompetenzfeststellungen (206) muss der Bundeskanzler beziehungsweise der Landeshauptmann (nur Gesetze) kundmachen. 156 tun das (`ja`), keine falsche (kein `nein`), 345 `offen`: das Bundeskanzleramt (46 Kompetenzfeststellungen von 1926 bis 1969:
  das Organ, nicht die Person), die Landesregierung (17), der Vizekanzler (eine: die Vertretung) und alle Kundmachungen von Verordnungen (Art. 139 Abs. 5 B-VG: ‚die zuständige oberste Behörde‘). § 56 Abs. 4 VfGG hat seit 5. 7. 1953 in allen Fassungen im RIS denselben Satz zum Bundeskanzler (`NOR12004610`, `NOR40095760`, `NOR40147842`); für die Kompetenzfeststellungen vor diesem Tag (VfGG 1925) führt das RIS keine Fassung, dort ist das Ergebnis `offen`
  (2 Kundmachungen mit dem Bundeskanzler waren vorher `ja`).
* **Wiederinkrafttreten (`wieder_genannt`):** Von den 25 Aufhebungen eines Gesetzes (Art. 140, ‚verfassungswidrig aufgehoben‘) sagen 23, ob Bestimmungen wieder in Kraft treten (alle: ‚treten nicht wieder in Kraft‘); zwei schweigen (`nein`): die zwei Kundmachungen des Landes Burgenland
  **LGBl. Nr. 24/2009** (Naturschutzgesetz) und **LGBl. Nr. 82/2018** (Mindestsicherungsgesetz). Art. 140 Abs. 6 B-VG verlangt die Verlautbarung ‚ob und welche gesetzlichen Bestimmungen wieder in Kraft treten‘. Kandidaten für `site/fehler/` (zu prüfen gegen das Landesgesetzblatt).
* **Geschäftszahlen (`gz_jahr_passt`, `doppelte_gz`):** Das Jahr einer Geschäftszahl liegt bei 425 Kundmachungen nicht nach dem Erkenntnis (kein `nein`); das zweistellige Jahr ergänzt der Erzeuger unabhängig vom Erkenntnis. 18 Gruppen von Kundmachungen teilen eine Geschäftszahl; 15 davon haben verschiedene
  Widrigkeit (meist Kundmachungen zu demselben Erkenntnis für ein Gesetz, vom Bundeskanzler, und für eine Verordnung, vom zuständigen Ministerium), und 3 haben dieselbe Widrigkeit: die **Wiener Ladenschlußverordnung** (BGBl. Nr. 555/1988 und Nr. 550/1989: beide nennen ‚V 82/87‘, zwei Erkenntnisse in derselben Rechtssache),
  die Kanalbenützungsgebühr Trausdorf (LGBl. Nr. 48/2020 und Nr. 7/2021, die zweite ist die ‚Berichtigung‘) und die **Tarifpost 7 RATG** (BGBl. I Nr. 85/2004, ‚G 198 200/01 10‘ ohne Bindestriche, und die berichtigte Neukundmachung BGBl. I Nr. 53/2005, ‚G 198-200/01-10‘: dasselbe Erkenntnis vom 21. 6. 2004, dieselbe Frist).
* **Kurztitel gegen Wortlaut, Inkrafttreten im RIS:** RIS-Hinweise, keine Rechtssätze (siehe Abschnitt ‚RIS-Hinweise‘).
* **Anwendung auf frühere Tatbestände:** 80 Kundmachungen sagen, dass die Norm ‚nicht mehr anzuwenden‘ ist; ‚weiterhin anzuwenden‘ steht in keiner. Kein Satz prüft das.

## Nicht modelliert

Siehe `AustrianLawLean/Gruppen/VfghKundmachungen.lean`. Zusätzlich: die 23 Kundmachungen mit Aufhebung und Feststellung zugleich haben beide Aussprüche, aber nur eine Frist; ob die Frist der Aufhebung gilt, ist nicht unterschieden.
-/

-- Modultabelle: 501 VfGH-Kundmachungen: Fristen (mit Fassungsgeschichte der Obergrenzen), Reihenfolge der Tage, Absender, Wiederinkrafttreten und Doppelte als Sätze über die ganze Liste, mit Hand- und Datenmutanten | `ausser_kraft_nach_kundmachung`, `frist_halt`, `fristgrenzen_stichtage`, `reihenfolge_stimmt`, `wieder_genannt`, `doppelte_gz`, `mutanten_der_daten`

namespace AustrianLawLean.Gruppen.VfghKundmachungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Ergebnis einer Prüfung über eine Liste: (Zahl `ja`, Zahl `nein`, Zahl `offen`). -/
def ergebnis (l : List Kundmachung) (p : Kundmachung → Wertung) : Nat × Nat × Nat :=
  (zaehle l p ja, zaehle l p nein, zaehle l p offen)

/-! ## Muster für die Gegenproben -/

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

/-! ## Bestand -/

/-- **Ratsche (kein Rechtssatz):** 501 Kundmachungen, davon 472 im BGBl und 29 im Landesgesetzblatt (28 Burgenland, 1 Niederösterreich). Der Satz hält fest, dass die erzeugte Liste nicht still wächst oder schrumpft;
die Verteilung der Aussprüche, Widrigkeiten, Absender und Fristen steht im Kopf und im Bericht (Erzeuger-Statistik), nicht in Sätzen. -/
theorem bestand_ratsche :
    daten.length = 501 ∧ (daten.filter fun v => v.land.isNone).length = 472 ∧ (daten.filter fun v => v.land.isSome).length = 29 ∧
    (daten.filter fun v => v.land == some "Burgenland").length = 28 ∧ (daten.filter fun v => v.land == some "Niederösterreich").length = 1 := by
  decide +kernel

/-! ## Tag der Kundmachung -/

/-- **Satz (Tag der Kundmachung):** Bei 466 Kundmachungen ist der Tag der Ausgabe belegt und damit der Tag der Kundmachung; bei 31 ohne Ausgabe (Landesgesetzblatt, BGBl vor 1934), aber ohne Frist, ist er als Annahme der Vortag des RIS-Inkrafttretens;
bei den 4 ohne Ausgabe, aber mit Frist (alle im Landesgesetzblatt) ist er unbekannt. Kein Tag der Kundmachung wird bei einer Kundmachung mit Frist angenommen. -/
theorem tag_der_kundmachung :
    (daten.filter fun v => v.ausgabe.isSome).length = 466 ∧ (daten.filter fun v => v.ausgabe.isNone && v.tag.isSome).length = 31 ∧
    (daten.filter fun v => v.tag.isNone).length = 4 ∧ (daten.filter fun v => hatFrist v && v.ausgabe.isNone && v.tag.isSome).length = 0 := by
  decide +kernel

/-- **Satz (Annahme zum Tag der Kundmachung):** Bei 399 Kundmachungen ohne Frist mit belegter Ausgabe ist der Tag der Ausgabe der Vortag des RIS-Inkrafttretens (`ja`), bei 3 nicht (`nein`: BGBl. Nr. 600/1991, 72/1992, 60/1992;
dort führt das RIS den Tag der Ausgabe selbst). Die Annahme gilt also nicht ausnahmslos; sie wird nur ohne belegte Ausgabe und ohne Frist verwendet. -/
theorem annahme_tag_stimmt :
    ergebnis daten annahmeTagStimmt = (399, 3, 99) ∧ verletzt daten annahmeTagStimmt = ["NOR11001142", "NOR11001148", "NOR11001145"] := by
  decide +kernel

/-- **Satz (Wirkungstag):** 21 Kundmachungen haben als RIS-Inkrafttreten den ersten Tag der Wirkung ihrer Frist, 18 davon mit belegter Ausgabe (BGBl 1986 bis 1991), 3 im Landesgesetzblatt. -/
theorem inkraft_wirkungstag :
    (daten.filter inkraftIstWirkungstag).length = 21 ∧ (daten.filter fun v => inkraftIstWirkungstag v && v.ausgabe.isSome).length = 18 := by
  decide +kernel

/-! ## Fristen -/

/-- **Satz (Frist hält die Obergrenze ein):** Von 63 Kundmachungen mit Frist halten 33 sie schon ab dem Erkenntnis ein (`ja`), keine überschreitet sie selbst ab der Kundmachung (`nein`), 30 sind `offen` (die Lesart ist nicht entschieden, oder der Tag der Kundmachung
ist unbekannt); die übrigen 438 haben keine Frist (`offen`). -/
theorem frist_halt : ergebnis daten fristHalt = (33, 0, 468) ∧ (daten.filter hatFrist).length = 63 := by
  decide +kernel

/-- **Satz (Obergrenzen und Stichtage, Art. 139 und 140 B-VG):** Die Obergrenze für Gesetze ist vor dem 19. 12. 1945 unbekannt, bis 5. 6. 1992 zwölf Monate, ab 6. 6. 1992 18 Monate (`NOR12013669`, `NOR12012646`); die für Verordnungen vor dem 19. 12. 1945 unbekannt, bis 30. 6. 1976 sechs
Monate (beide), bis 29. 11. 1996 (sechs, zwölf), ab 30. 11. 1996 (sechs, 18) (`NOR12006233`, `NOR12008237`, `NOR12012645`, `NOR12016022`). Jeder Stichtag mit dem Tag davor und dem Tag selbst; heute (16. 12. 2026) gilt die letzte Zeile. -/
theorem fristgrenzen_stichtage :
    gesetzGrenze ⟨1945, 12, 18⟩ = none ∧ gesetzGrenze ⟨1945, 12, 19⟩ = some 12 ∧ gesetzGrenze ⟨1992, 6, 5⟩ = some 12 ∧ gesetzGrenze ⟨1992, 6, 6⟩ = some 18 ∧
    gesetzGrenze ⟨2026, 12, 16⟩ = some 18 ∧
    verordnungGrenzen ⟨1945, 12, 18⟩ = none ∧ verordnungGrenzen ⟨1945, 12, 19⟩ = some (6, 6) ∧ verordnungGrenzen ⟨1976, 6, 30⟩ = some (6, 6) ∧
    verordnungGrenzen ⟨1976, 7, 1⟩ = some (6, 12) ∧ verordnungGrenzen ⟨1996, 11, 29⟩ = some (6, 12) ∧ verordnungGrenzen ⟨1996, 11, 30⟩ = some (6, 18) ∧
    verordnungGrenzen ⟨2026, 12, 16⟩ = some (6, 18) := by
  decide +kernel

/-- Eine Aufhebung eines Gesetzes (Art. 140): Erkenntnis am 1. 5. 1992 (alte Fassung), ausgegeben am `ausgabe` (am 5. 6. 1992 noch die alte, ab 6. 6. 1992 die neue Fassung), Frist wie angegeben. -/
def gesetzFrist (ausgabe : Datum) (w : Wirkung) : Kundmachung :=
  { basisGesetz with erkenntnisse := some [⟨⟨1992, 5, 1⟩, none⟩], ausgabe := some ausgabe, inkraft := Datum.folgetag ausgabe, ausserKraft := some [w] }

/-- **Satz (Fristen genau an den Grenzen):** Erkenntnis 1. 5. 1992. Bei Kundmachung am 5. 6. 1992 (zwölf Monate): Frist bis 1. 5. 1993 `ja`, bis 2. 5. 1993 `offen`, bis 6. 6. 1993 `offen`, bis 7. 6. 1993 `nein`. Bei Kundmachung am 6. 6. 1992 gilt für die
Kundmachung die neue Fassung (18 Monate), für das Erkenntnis die alte (zwölf): kleine Grenze zwölf, große 18: Frist bis 1. 5. 1993 `ja`, bis 2. 5. 1993 `offen`, bis 7. 6. 1993 `offen` (nicht `nein`, wie bei zwölf), bis 7. 12. 1993 `offen`, bis 8. 12. 1993 `nein`.
Verordnung (sechs, 18 Monate, 2010): Frist bis zum Tag sechs Monate nach dem Erkenntnis `ja`, einen Tag später `offen`; 18 Monate nach der Kundmachung `offen`, einen Tag später `nein`. Eine Frist ‚mit …‘ (`ab`) endet am Vortag. -/
theorem fristgrenzen_an_den_raendern :
    fristPruefung (gesetzFrist ⟨1992, 6, 5⟩ (.ablauf ⟨1993, 5, 1⟩)) (.ablauf ⟨1993, 5, 1⟩) = ja ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 5⟩ (.ablauf ⟨1993, 5, 2⟩)) (.ablauf ⟨1993, 5, 2⟩) = offen ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 5⟩ (.ablauf ⟨1993, 6, 6⟩)) (.ablauf ⟨1993, 6, 6⟩) = offen ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 5⟩ (.ablauf ⟨1993, 6, 7⟩)) (.ablauf ⟨1993, 6, 7⟩) = nein ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ablauf ⟨1993, 5, 1⟩)) (.ablauf ⟨1993, 5, 1⟩) = ja ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ablauf ⟨1993, 5, 2⟩)) (.ablauf ⟨1993, 5, 2⟩) = offen ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ablauf ⟨1993, 6, 7⟩)) (.ablauf ⟨1993, 6, 7⟩) = offen ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ablauf ⟨1993, 12, 7⟩)) (.ablauf ⟨1993, 12, 7⟩) = offen ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ablauf ⟨1993, 12, 8⟩)) (.ablauf ⟨1993, 12, 8⟩) = nein ∧
    fristPruefung (gesetzFrist ⟨1992, 6, 6⟩ (.ab ⟨1993, 5, 2⟩)) (.ab ⟨1993, 5, 2⟩) = ja ∧
    fristPruefung { basisVerordnung with ausserKraft := some [.ablauf ⟨2010, 6, 10⟩] } (.ablauf ⟨2010, 6, 10⟩) = ja ∧
    fristPruefung { basisVerordnung with ausserKraft := some [.ablauf ⟨2010, 6, 11⟩] } (.ablauf ⟨2010, 6, 11⟩) = offen ∧
    fristPruefung { basisVerordnung with ausserKraft := some [.ablauf ⟨2011, 9, 2⟩] } (.ablauf ⟨2011, 9, 2⟩) = offen ∧
    fristPruefung { basisVerordnung with ausserKraft := some [.ablauf ⟨2011, 9, 3⟩] } (.ablauf ⟨2011, 9, 3⟩) = nein ∧
    fristPruefung basisGesetz .kundmachungAm = offen ∧ fristPruefung basisGesetz .kundmachungAblauf = offen := by
  decide +kernel

/-- **Satz (Außerkrafttreten nicht vor der Kundmachung):** Von den 63 Kundmachungen mit Frist haben 59 einen belegten Tag der Kundmachung und werden wirklich verglichen: bei 58 liegt der erste Tag der Wirkung nicht vor dem Tag der Kundmachung (`ja`),
bei einer davor (`nein`): BGBl. Nr. 676/1989, Tiroler Ladenschlußverordnung. Die übrigen 4 (Landesgesetzblatt, Tag der Kundmachung unbekannt) und alle ohne Frist sind `offen`; es gibt keinen leer erfüllten Vergleich. -/
theorem ausser_kraft_nach_kundmachung :
    ergebnis daten ausserKraftNachKundmachung = (58, 1, 442) ∧ verletzt daten ausserKraftNachKundmachung = ["NOR11001006"] ∧
    (daten.filter fun v => hatFrist v && v.ausgabe.isSome).length = 59 := by
  decide +kernel

/-! ## Reihenfolge der Tage -/

/-- **Satz (Erkenntnis vor Kundmachung):** Bei allen 428 Kundmachungen mit Erkenntnis und bekanntem Tag der Kundmachung liegt das Erkenntnis davor, bei den übrigen 73 ist es nicht gelesen oder der Tag unbekannt (`offen`). -/
theorem erkenntnis_vor_kundmachung : ergebnis daten erkenntnisVorKundmachung = (428, 0, 73) := by
  decide +kernel

/-- **Satz (Reihenfolge):** 430 Kundmachungen haben Erkenntnis, Zustellung, Datum und Kundmachung in der richtigen Reihenfolge, zwei nicht: BGBl. II Nr. 256/2010 und BGBl. II Nr. 364/2010 (Zustellung ‚2008‘ vor dem Erkenntnis ‚2010‘). -/
theorem reihenfolge_stimmt : ergebnis daten reihenfolgeStimmt = (430, 2, 69) ∧ verletzt daten reihenfolgeStimmt = ["NOR40121816", "NOR40122817"] := by
  decide +kernel

/-! ## Art, Eingang, Absender -/

/-- **Satz (Artikel im Eingang):** Bei 421 Kundmachungen passt die Widrigkeit zum Artikel im Eingang (139: ‚gesetzwidrig‘, 140: ‚verfassungswidrig‘), bei keiner widerspricht sie (140 mit ‚gesetzwidrig‘); 80 sind `offen` (kein Eingang, oder Art. 139 mit
‚verfassungswidrig‘/‚rechtswidrig‘: Satzungen und andere Verordnungen). -/
theorem widrigkeit_passt : ergebnis daten widrigkeitPasstZumArtikel = (421, 0, 80) := by
  decide +kernel

/-- **Satz (Absender):** Bei 206 Kundmachungen (135 mit Art. 140, 71 Kompetenzfeststellungen) muss der Bundeskanzler beziehungsweise Landeshauptmann kundmachen; 156 tun das, bei keiner ist der Absender ein anderer (`nein`); die anderen 345 sind `offen` (darunter Kompetenzfeststellungen vor dem 5. 7. 1953, für die das RIS keine Fassung von § 56 Abs. 4 VfGG führt). -/
theorem absender_passt_ergebnis :
    ergebnis daten absenderPasst = (156, 0, 345) ∧ (daten.filter verlangtBundeskanzler).length = 206 := by
  decide +kernel

/-! ## Wiederinkrafttreten -/

/-- **Satz (Wiederinkrafttreten, Art. 140 Abs. 6 B-VG):** 25 Kundmachungen heben ein Gesetz auf; 23 sagen, dass keine früheren Bestimmungen wieder in Kraft treten (`ja`), zwei schweigen: LGBl. Burgenland Nr. 24/2009 und Nr. 82/2018 (`nein`). -/
theorem wieder_genannt :
    ergebnis daten wiederGenannt = (23, 2, 476) ∧ verletzt daten wiederGenannt = ["LBG30000750", "LBG40020526"] ∧ (daten.filter hebtGesetzAuf).length = 25 := by
  decide +kernel

/-! ## Geschäftszahlen -/

/-- **Satz (Jahr der Geschäftszahl):** Bei 425 Kundmachungen liegt das Jahr jeder Geschäftszahl nicht nach dem Erkenntnis, bei keiner danach. Das Jahr ist nicht aus dem Erkenntnis ergänzt (siehe `gzJahrPasst`). -/
theorem gz_jahr_passt : ergebnis daten gzJahrPasst = (425, 0, 76) := by
  decide +kernel

/-- **Satz (Doppelte sichtbar):** 18 Gruppen von Kundmachungen teilen eine Geschäftszahl; in 15 haben die Kundmachungen verschiedene Widrigkeit (meist Gesetz und Verordnung desselben Erkenntnisses), in 3 dieselbe: die Tarifpost 7 RATG (BGBl. I Nr. 85/2004 und
Nr. 53/2005, berichtigte Neukundmachung), die Wiener Ladenschlußverordnung (BGBl. Nr. 555/1988 und Nr. 550/1989) und die Kanalbenützungsgebühr Trausdorf (LGBl. Burgenland Nr. 48/2020 und Nr. 7/2021, Berichtigung). -/
theorem doppelte_gz :
    (doppelte daten).length = 18 ∧
    (doppelteGleicheArt daten).map (fun g => g.map (·.nor)) = [["NOR30003776", "NOR30004559"], ["NOR11000989", "NOR11001002"], ["LBG40022651", "LBG40023486"]] := by
  decide +kernel

/-- **Satz (Nummer der Geschäftszahl eindeutig):** `gzNr` ist eindeutig, wenn Nummer und Jahr jeder gelesenen Geschäftszahl unter 10000 liegen und die Zeichen des Registers ASCII sind; das gilt für alle 1506 gelesenen Geschäftszahlen. -/
theorem gz_nummer_eindeutig :
    (daten.flatMap gzListe).length = 1506 ∧ (daten.flatMap gzListe).all (fun g => g.nr < 10000 && g.jahr < 10000 && g.reg.toList.all (·.toNat < 128)) = true := by
  decide +kernel

/-- **Satz (Fächer vollständig):** `gzGruppen` verliert keine Geschäftszahl: Die Gruppen enthalten zusammen genau so viele Paare (Geschäftszahl, Kundmachung) wie die Kundmachungen gelesene Geschäftszahlen nennen (1506). -/
theorem gz_faecher_vollstaendig :
    ((gzGruppen daten).map List.length).sum = (daten.flatMap gzListe).length ∧ gzFaecher = 64 := by
  decide +kernel

/-! ## RIS-Hinweise (kein Rechtswert) -/

/-- **RIS-Hinweis (Kurztitel gegen Wortlaut):** Bei 477 Kundmachungen passt das Kurztitelwort des RIS zum Ausspruch im Wortlaut, bei 20 nicht (Eigenheit des RIS-Kurztitels: 11 heißen ‚VfGH-Aufhebung …‘, der Wortlaut stellt nur fest, 9 heißen ‚VfGH-Ausspruch …‘,
der Wortlaut hebt auf), 4 sind `offen`. Das ist keine Verletzung durch die Kundmachung. -/
theorem ris_titel_passt :
    ergebnis daten risTitelPasst = (477, 20, 4) ∧
    verletzt daten risTitelPasst = ["NOR11000927", "NOR11000987", "NOR11001097", "NOR11001098", "NOR11001197", "NOR11001250", "NOR11001553", "NOR30000770", "NOR30001928",
      "NOR30003466", "LBG30000398", "NOR30005273", "NOR40132640", "NOR40196264", "NOR40201837", "NOR40225768", "LBG40023486", "NOR40247467", "NOR40251180", "NOR40265749"] := by
  decide +kernel

/-- **RIS-Hinweis (Inkrafttreten im RIS):** Bei 461 Kundmachungen mit belegter Ausgabe ist das RIS-Inkrafttreten der Folgetag der Ausgabe, der Tag, an dem die Frist wirkt (18), oder bei ‚am Tage der Kundmachung‘ der Tag der Ausgabe (3); bei 3 führt das RIS den Tag der Ausgabe
selbst (BGBl. Nr. 600/1991, 72/1992, 60/1992), `nein`; die übrigen 37 sind `offen` (keine Ausgabe oder geänderte Fassung im RIS). -/
theorem ris_inkraft :
    ergebnis daten inkraftStimmt = (461, 3, 37) ∧ verletzt daten inkraftStimmt = ["NOR11001142", "NOR11001148", "NOR11001145"] ∧ (daten.filter hatKundmachungAm).length = 3 := by
  decide +kernel

/-- **RIS-Hinweis (Land):** Jede Kundmachung im Landesgesetzblatt hat im RIS ein Land, keine im BGBl. Beide Felder kommen aus dem RIS-Kopf; das ist eine Konsistenzprobe der Daten, kein Rechtssatz. -/
theorem land_passt : ergebnis daten landPasst = (501, 0, 0) := by
  decide +kernel

/-! ## Gegenproben und Handmutanten -/

/-- **Gegenprobe:** Das Muster besteht jede Prüfung. -/
theorem basis_besteht :
    fristHalt basisGesetz = ja ∧ ausserKraftNachKundmachung basisGesetz = ja ∧ erkenntnisVorKundmachung basisGesetz = ja ∧ reihenfolgeStimmt basisGesetz = ja ∧
    inkraftStimmt basisGesetz = ja ∧ annahmeTagStimmt { basisGesetz with ausserKraft := some [] } = ja ∧ landPasst basisGesetz = ja ∧ risTitelPasst basisGesetz = ja ∧
    widrigkeitPasstZumArtikel basisGesetz = ja ∧ absenderPasst basisGesetz = ja ∧ wiederGenannt basisGesetz = ja ∧ gzJahrPasst basisGesetz = ja ∧
    fristHalt basisVerordnung = ja ∧ widrigkeitPasstZumArtikel basisVerordnung = ja := by
  decide +kernel

/-- **Gegenprobe:** Die Frist des Musters endet am 31. 12. 2010, weniger als 18 Monate nach dem Erkenntnis (`ja`). -/
theorem basis_frist_ja : fristPruefung basisGesetz (.ablauf ⟨2010, 12, 31⟩) = ja := by
  decide +kernel

/-- **Mutanten der Frist (Gesetz):** Frist bis 31. 8. 2011 (zwischen den Lesarten: mehr als 18 Monate ab dem Erkenntnis, weniger als 18 ab der Kundmachung): `offen`; bis 31. 12. 2012: `nein`. Ohne Erkenntnis: nie `ja`.
Eine Kundmachung ohne Frist ist `offen`. Genau an den Rändern: bis 10. 6. 2011 (18 Monate nach dem Erkenntnis) `ja`, bis 11. 6. 2011 `offen`, bis 2. 9. 2011 `offen`, bis 3. 9. 2011 (mehr als 18 Monate nach der Kundmachung) `nein`. Ist der Tag der Kundmachung unbekannt, `offen`. -/
theorem mutant_frist_gesetz :
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 8, 31⟩] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2012, 12, 31⟩] } = nein ∧
    fristHalt { basisGesetz with erkenntnisse := none } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 12, 31⟩, .ablauf ⟨2012, 12, 31⟩] } = nein ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 6, 10⟩] } = ja ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 6, 11⟩] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 9, 2⟩] } = offen ∧
    fristHalt { basisGesetz with ausserKraft := some [.ablauf ⟨2011, 9, 3⟩] } = nein ∧
    fristHalt { basisGesetz with ausgabe := none } = offen := by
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
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1991, 5, 10⟩, none⟩], inkraft := ⟨1991, 6, 2⟩, ausgabe := some ⟨1991, 6, 1⟩, ausserKraft := some [.ablauf ⟨1992, 9, 30⟩] } = nein ∧
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1992, 6, 10⟩, none⟩], inkraft := ⟨1992, 7, 2⟩, ausgabe := some ⟨1992, 7, 1⟩, ausserKraft := some [.ablauf ⟨1993, 9, 30⟩] } = ja ∧
    fristHalt { basisGesetz with erkenntnisse := some [⟨⟨1930, 6, 10⟩, none⟩], inkraft := ⟨1930, 7, 2⟩, ausgabe := some ⟨1930, 7, 1⟩, ausserKraft := some [.ablauf ⟨1935, 9, 30⟩] } = offen := by
  decide +kernel

/-- **Mutanten des Tags der Kundmachung:** Mit belegter Ausgabe ist es der Tag der Ausgabe; ohne Ausgabe und ohne Frist der Vortag des RIS-Inkrafttretens (Annahme); ohne Ausgabe mit ‚am Tage der Kundmachung‘ ebenso; ohne Ausgabe mit Frist unbekannt.
Bindet die Annahme: Wer sie abschafft (Tag = Inkrafttreten) oder auf Kundmachungen mit Frist ausdehnt, bricht diesen Satz. -/
theorem mutant_tag :
    basisGesetz.tag = some ⟨2010, 3, 1⟩ ∧
    ({ basisGesetz with ausgabe := none, ausserKraft := some [] }).tag = some ⟨2010, 3, 1⟩ ∧
    ({ basisGesetz with ausgabe := none, ausserKraft := some [.kundmachungAm] }).tag = some ⟨2010, 3, 1⟩ ∧
    ({ basisGesetz with ausgabe := none }).tag = none ∧
    ({ basisGesetz with ausgabe := some ⟨2010, 2, 20⟩ }).tag = some ⟨2010, 2, 20⟩ ∧
    ({ basisGesetz with ausgabe := none, ausserKraft := some [.ablauf ⟨2010, 3, 1⟩], inkraft := ⟨2010, 3, 2⟩ }).tag = none ∧
    inkraftIstWirkungstag { basisGesetz with inkraft := ⟨2011, 1, 1⟩ } = true ∧ inkraftIstWirkungstag basisGesetz = false ∧
    inkraftIstWirkungstag { basisGesetz with ausserKraft := some [.ab ⟨2011, 1, 1⟩], inkraft := ⟨2011, 1, 1⟩ } = true := by
  decide +kernel

/-- **Mutanten der Reihenfolge:** Erkenntnis am Tag der Kundmachung oder danach (`nein`), Zustellung vor dem Erkenntnis (`nein`), Zustellung nach der Kundmachung (`nein`), Datum der Kundmachung nach dem Tag der Kundmachung (`nein`).
Ohne Erkenntnis `offen`; ohne gelesenes Erkenntnis (leere Liste) `offen`; mit unbekanntem Tag der Kundmachung `offen`. -/
theorem mutant_reihenfolge :
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := some [⟨⟨2010, 3, 1⟩, none⟩] } = nein ∧
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := some [⟨⟨2010, 4, 1⟩, none⟩] } = nein ∧
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := some [] } = offen ∧
    erkenntnisVorKundmachung { basisGesetz with erkenntnisse := none } = offen ∧
    erkenntnisVorKundmachung { basisGesetz with ausgabe := none } = offen ∧
    reihenfolgeStimmt { basisGesetz with zugestellt := some ⟨2009, 12, 9⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with zugestellt := some ⟨2010, 3, 5⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with datiert := some ⟨2010, 3, 5⟩ } = nein ∧
    reihenfolgeStimmt { basisGesetz with erkenntnisse := none } = offen := by
  decide +kernel

/-- **Mutanten des Außerkrafttretens:** ‚mit Ablauf des 27. 2. 2010‘ (die Aufhebung gilt ab 28. 2., vor der Kundmachung am 1. 3., `nein`); ‚mit Ablauf des 28. 2. 2010‘ (ab dem Tag der Kundmachung selbst, wie nach altem B-VG, `ja`);
‚mit Ablauf des 1. 3. 2010‘ (`ja`); ‚mit 1. 3. 2010‘ (`ja`); ‚mit 28. 2. 2010‘ (`nein`); ‚am Tage der Kundmachung‘ und ‚mit Ablauf des Tages der Kundmachung‘ sind keine Frist, nichts zu vergleichen (`offen`); ohne gelesenen Satz `offen`; ohne Tag der Kundmachung `offen`. -/
theorem mutant_ausser_kraft :
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 2, 27⟩] } = nein ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 2, 28⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ablauf ⟨2010, 3, 1⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ab ⟨2010, 3, 1⟩] } = ja ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.ab ⟨2010, 2, 28⟩] } = nein ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.kundmachungAm] } = offen ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [.kundmachungAblauf] } = offen ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := some [] } = offen ∧
    ausserKraftNachKundmachung { basisGesetz with ausserKraft := none } = offen ∧
    ausserKraftNachKundmachung { basisGesetz with ausgabe := none } = offen := by
  decide +kernel

/-- **Mutanten des Inkrafttretens:** zwei Tage nach der Ausgabe (`nein`), am Tag der Ausgabe (`nein`); mit Frist: der Tag der Wirkung (1. 1. 2011) `ja`, ein anderer Tag `nein`; ‚am Tage der Kundmachung‘: der Tag der Ausgabe `ja`, der Folgetag `ja`, zwei Tage danach `nein`;
eine Änderung im Kopf (`geaendertDurch`) oder keine Ausgabe: `offen`. Die Annahme zum Tag der Kundmachung (`annahmeTagStimmt`): ohne Frist ist der Vortag das Inkrafttreten (`ja`), sonst `nein`; mit Frist `offen`. -/
theorem mutant_inkraft :
    inkraftStimmt { basisGesetz with inkraft := ⟨2010, 3, 3⟩ } = nein ∧
    inkraftStimmt { basisGesetz with inkraft := ⟨2010, 3, 1⟩ } = nein ∧
    inkraftStimmt { basisGesetz with inkraft := ⟨2011, 1, 1⟩ } = ja ∧
    inkraftStimmt { basisGesetz with inkraft := ⟨2011, 1, 2⟩ } = nein ∧
    inkraftStimmt { basisGesetz with ausserKraft := some [.kundmachungAm], inkraft := ⟨2010, 3, 1⟩ } = ja ∧
    inkraftStimmt { basisGesetz with ausserKraft := some [.kundmachungAm], inkraft := ⟨2010, 3, 2⟩ } = ja ∧
    inkraftStimmt { basisGesetz with ausserKraft := some [.kundmachungAm], inkraft := ⟨2010, 3, 3⟩ } = nein ∧
    inkraftStimmt { basisGesetz with geaendertDurch := some "BGBl. I Nr. 2/2010" } = offen ∧
    inkraftStimmt { basisGesetz with ausgabe := none } = offen ∧
    annahmeTagStimmt { basisGesetz with ausserKraft := some [] } = ja ∧
    annahmeTagStimmt { basisGesetz with ausserKraft := some [], inkraft := ⟨2010, 3, 1⟩ } = nein ∧
    annahmeTagStimmt basisGesetz = offen ∧ annahmeTagStimmt { basisGesetz with ausgabe := none, ausserKraft := some [] } = offen := by
  decide +kernel

/-- **Mutanten von Art, Eingang und Land:** Art ‚Kompetenzfeststellung‘ bei einer Aufhebung (`nein`), ‚Ausspruch‘ bei einer Aufhebung (`nein`), andere Titel `offen`; Art. 140 mit ‚gesetzwidrig‘ (`nein`), Art. 139 mit ‚verfassungswidrig‘ oder ‚rechtswidrig‘ (`offen`:
Satzungen), Art. 139 mit ‚gesetzwidrig‘ (`ja`), Art. 140 mit ‚verfassungswidrig‘ (`ja`); ohne Eingang, mit Eingang ohne Artikel, bei leerer Widrigkeit oder nicht gelesener `offen`; LGBl ohne Land (`nein`), BGBl mit Land (`nein`). -/
theorem mutant_art_eingang_land :
    risTitelPasst { basisGesetz with titelArt := .kompetenz } = nein ∧ risTitelPasst { basisGesetz with titelArt := .ausspruch } = nein ∧
    risTitelPasst { basisGesetz with titelArt := .andere } = offen ∧ risTitelPasst { basisGesetz with aussprueche := none } = offen ∧
    widrigkeitPasstZumArtikel { basisGesetz with ingress := some [139] } = offen ∧
    widrigkeitPasstZumArtikel { basisGesetz with ingress := some [139], widrigkeiten := some [.recht] } = offen ∧
    widrigkeitPasstZumArtikel { basisVerordnung with ingress := some [140] } = nein ∧
    widrigkeitPasstZumArtikel basisGesetz = ja ∧ widrigkeitPasstZumArtikel basisVerordnung = ja ∧
    widrigkeitPasstZumArtikel { basisGesetz with ingress := none } = offen ∧ widrigkeitPasstZumArtikel { basisGesetz with ingress := some [] } = offen ∧
    widrigkeitPasstZumArtikel { basisGesetz with widrigkeiten := some [] } = offen ∧ widrigkeitPasstZumArtikel { basisVerordnung with widrigkeiten := some [] } = offen ∧
    widrigkeitPasstZumArtikel { basisGesetz with widrigkeiten := none } = offen ∧
    landPasst { basisGesetz with organ := .lgbl 1 2010 } = nein ∧ landPasst { basisGesetz with land := some "Burgenland" } = nein := by
  decide +kernel

/-- **Mutanten des Absenders:** Ein Bundesminister macht ein Gesetz kund (`nein`), der Landeshauptmann (`ja`), die Landesregierung oder das Bundeskanzleramt (`offen`); eine Kompetenzfeststellung durch den Landeshauptmann (`nein`).
Eine Verordnung vom Bundesminister ist `offen` (Art. 139 Abs. 5: ‚die zuständige oberste Behörde‘); ohne gelesenen Absender `offen`; eine Kompetenzfeststellung vor dem 5. 7. 1953 (VfGG 1925, im RIS ohne Fassung) `offen`, ab diesem Tag nach § 56 Abs. 4 VfGG. -/
theorem mutant_absender :
    absenderPasst { basisGesetz with absender := some .bundesminister } = nein ∧
    absenderPasst { basisGesetz with absender := some .landeshauptmann } = ja ∧
    absenderPasst { basisGesetz with absender := some .landesregierung } = offen ∧
    absenderPasst { basisGesetz with absender := some .bundeskanzleramt } = offen ∧
    absenderPasst { basisGesetz with absender := none } = offen ∧
    absenderPasst { basisGesetz with aussprueche := some [.kompetenz], widrigkeiten := some [], inkraft := ⟨1953, 7, 4⟩ } = offen ∧
    absenderPasst { basisGesetz with aussprueche := some [.kompetenz], widrigkeiten := some [], inkraft := ⟨1953, 7, 5⟩ } = ja ∧
    absenderPasst { basisGesetz with aussprueche := some [.kompetenz], widrigkeiten := some [], inkraft := ⟨1953, 7, 4⟩, absender := some .bundesminister } = offen ∧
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

/-- **Mutanten der Geschäftszahl:** Jahr nach dem Erkenntnis (`nein`); ohne Geschäftszahl `offen`. -/
theorem mutant_gz :
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 100, 2010⟩]⟩] } = nein ∧
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, none⟩] } = offen ∧
    gzJahrPasst { basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 100, 2009⟩, ⟨"G", 7, 2012⟩]⟩] } = nein := by
  decide +kernel

/-- **Mutanten der Zahl der Geschäftszahl (`gzNr`):** verschiedene Geschäftszahlen haben verschiedene Zahlen: andere Nummer, anderes Jahr, anderes Register (auch ‚K‘ gegen ‚KR‘), Nummer und Jahr nicht vertauschbar
(Nummer 1, Jahr 1999 gegen Nummer 2, Jahr 999) und die Grenzen der Stellen (Nummer 9999, Jahr 9999 gegen das nächste Register). -/
theorem mutant_gz_nr :
    gzNr ⟨"G", 1, 2000⟩ ≠ gzNr ⟨"G", 2, 2000⟩ ∧ gzNr ⟨"G", 1, 2000⟩ ≠ gzNr ⟨"G", 1, 2001⟩ ∧ gzNr ⟨"G", 1, 2000⟩ ≠ gzNr ⟨"V", 1, 2000⟩ ∧
    gzNr ⟨"K", 1, 2000⟩ ≠ gzNr ⟨"KR", 1, 2000⟩ ∧ gzNr ⟨"G", 1, 1999⟩ ≠ gzNr ⟨"G", 2, 999⟩ ∧ gzNr ⟨"G", 9999, 9999⟩ ≠ gzNr ⟨"H", 0, 0⟩ ∧
    gzNr ⟨"G", 1000, 0⟩ ≠ gzNr ⟨"H", 0, 0⟩ ∧ gzNr ⟨"G", 7, 1999⟩ = gzNr ⟨"G", 7, 1999⟩ := by
  decide +kernel

/-- Eine zweite Kundmachung zum selben Erkenntnis, für eine Verordnung. -/
def zweiteKundmachung : Kundmachung := { basisVerordnung with nor := "NORMUSTER4", gesetzesnummer := "00000002" }

/-- **Mutanten der Doppelten:** Dieselbe Geschäftszahl in einer Kundmachung für ein Gesetz und einer für eine Verordnung ist ein Doppel, aber keines derselben Art; mit derselben Widrigkeit ist es eines derselben Art; andere
Geschäftszahl, dieselbe Kundmachung zweimal oder keine Geschäftszahl sind keine Doppelten. Eine Geschäftszahl im zweiten Fach (Nummern, die modulo 64 verschieden sind) wird ebenfalls gefunden. -/
theorem mutant_doppelte :
    (doppelte [basisGesetz, zweiteKundmachung]).length = 1 ∧ (doppelteGleicheArt [basisGesetz, zweiteKundmachung]).length = 0 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with widrigkeiten := some [.verfassung] }]).length = 1 ∧
    (doppelteGleicheArt [basisGesetz, { zweiteKundmachung with widrigkeiten := some [.verfassung] }]).length = 1 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 101, 2009⟩]⟩] }]).length = 0 ∧
    (doppelte [basisGesetz, basisGesetz]).length = 0 ∧
    (doppelte [basisGesetz, { zweiteKundmachung with erkenntnisse := some [⟨⟨2009, 12, 10⟩, none⟩] }]).length = 0 ∧
    (doppelte [{ basisGesetz with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 2, 2009⟩]⟩] },
               { zweiteKundmachung with erkenntnisse := some [⟨⟨2009, 12, 10⟩, some [⟨"G", 2, 2009⟩]⟩] }]).length = 1 := by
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

/-- Mutation: jeder belegte Tag der Ausgabe auf den 1. 1. 2100 gelegt (dann liegt jede Frist vor der Kundmachung). -/
def ausgabeSpaet (v : Kundmachung) : Kundmachung := { v with ausgabe := v.ausgabe.map fun _ => ⟨2100, 1, 1⟩ }

/-- Mutation: jeder belegte Tag der Ausgabe auf den 1. 1. 1900 gelegt (dann liegt jede Frist nach der Kundmachung). -/
def ausgabeFrueh (v : Kundmachung) : Kundmachung := { v with ausgabe := v.ausgabe.map fun _ => ⟨1900, 1, 1⟩ }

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

/-- Mutation: jedes Jahr einer Geschäftszahl um 1000 erhöht. -/
def gzJahrSpaet (v : Kundmachung) : Kundmachung :=
  { v with erkenntnisse := v.erkenntnisse.map (·.map fun e => { e with gz := e.gz.map (·.map fun g => { g with jahr := g.jahr + 1000 }) }) }

/-- Mutation: jedes Land entfernt. -/
def landEntfernt (v : Kundmachung) : Kundmachung := { v with land := none }

/-- **Mutanten der Daten:** Jede Mutation lässt die Sätze anschlagen: Fristen +3 Jahre: alle 59 Kundmachungen mit Frist und bekanntem Tag `nein`, kein `ja`; Erkenntnis am Tag der Kundmachung: alle 428 `nein`; Zustellung 1900: 342 mit Zustellung und Erkenntnis `nein`;
Außerkrafttreten 1900 oder Ausgabe am 1. 1. 2100: alle 59 `nein` (nichts bleibt leer erfüllt); Ausgabe am 1. 1. 1900: alle 59 `ja`; Inkrafttreten +1 Tag: nur die 6 mit Tag der Ausgabe als RIS-Inkrafttreten bleiben `ja`; Kurztitel ‚Kompetenzfeststellung‘: 429 `nein`;
Eingang vertauscht: 286 `nein` (Art. 139 mit ‚gesetzwidrig‘ wird Art. 140), kein `ja` bleibt außer den 3; Absender Bundesminister: 191 `nein`; Schweigen: 25 `nein`; Jahr +1000: 424 `nein`; Land entfernt: 29 `nein`. -/
theorem mutanten_der_daten :
    ergebnis (daten.map fristPlusDreiJahre) fristHalt = (0, 59, 442) ∧
    ergebnis (daten.map erkenntnisSpaet) erkenntnisVorKundmachung = (0, 428, 73) ∧
    ergebnis (daten.map zustellungFrueh) reihenfolgeStimmt = (90, 342, 69) ∧
    ergebnis (daten.map ausserKraftFrueh) ausserKraftNachKundmachung = (0, 59, 442) ∧
    ergebnis (daten.map ausgabeSpaet) ausserKraftNachKundmachung = (0, 59, 442) ∧
    ergebnis (daten.map ausgabeFrueh) ausserKraftNachKundmachung = (59, 0, 442) ∧
    ergebnis (daten.map inkraftPlusEinTag) inkraftStimmt = (6, 458, 37) ∧
    ergebnis (daten.map titelKompetenz) risTitelPasst = (71, 429, 1) ∧
    ergebnis (daten.map eingangVertauscht) widrigkeitPasstZumArtikel = (3, 286, 212) ∧
    ergebnis (daten.map absenderMinister) absenderPasst = (0, 191, 310) ∧
    ergebnis (daten.map wiederStumm) wiederGenannt = (0, 25, 476) ∧
    ergebnis (daten.map gzJahrSpaet) gzJahrPasst = (1, 424, 76) ∧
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
