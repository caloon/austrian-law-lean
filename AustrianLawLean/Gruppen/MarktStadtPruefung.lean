import AustrianLawLean.Gruppen.MarktStadtDaten

/-!
# Gruppe ‚Markt- und Stadterhebungen‘: Sätze über die 66 Rechtsakte

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026, Review und Fassungen 18. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/MarktStadt.lean` (Form, Bezeichnung, Eingang, Inkrafttreten, Kundmachung, Verleihungen, Stadt nach Markt)
gegen die 66 Rechtsakte in `MarktStadtDaten.lean` (Burgenland 54, Salzburg 10, Tirol 1, Vorarlberg 1: der Bestand des konsolidierten Landesrechts im RIS, keine vollständige Liste, siehe Kopf von `MarktStadt.lean`). Die Belege (Fassungen der Gemeindeordnungen und der
Verlautbarungsnormen mit Dokumentnummern des RIS) stehen im Kopf von `MarktStadt.lean`; jeder Rechtsakt wird gegen die Fassung geprüft, die an seinem Tag galt.

Die Sätze der Daten stehen unter `-- Befunde`; die Gegenproben (`muster`, ein erfundener Rechtsakt, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert und dass sie an jeder Grenze einer Fassung umspringt. Bei jedem Satz steht, ob er ein
**Rechtssatz** (`nein` ist ein Verstoß gegen eine Norm, ein Kandidat), ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**).

## Befunde

* **Wo am Tag der Erlassung eine Fassung der Norm im RIS steht, folgen alle Rechtsakte ihr** (Form, Bezeichnung): 36 Rechtsakte (Burgenland ab 1. 1. 1992, Salzburg 1987 bis 2023, Tirol 2024) sind nach einer Fassung ergangen, die das RIS führt; bei allen 36 passen Form
  und Bezeichnung. Die übrigen 30 sind `offen`, nicht `nein`: 29 Burgenländische Rechtsakte aus der Zeit vor dem 1. 1. 1992 (die Wiederverlautbarung der Gemeindeordnung 1965 steht im RIS erst ab diesem Tag) und Egg (Vorarlberg 2019, im Titel kein Tag der Erlassung).
* **Salzburg vor 2020:** Die Markterhebung ist dort keine Verordnung, sondern die Kundmachung eines Beschlusses der Landesregierung (zwei Rechtsakte, 1987 und 2000); die Städte sind Landesgesetze; ab 2020 die Markterhebung durch Verordnung (Mariapfarr 2023).
* **Inkrafttreten ohne eigenen Tag:** Zehn Rechtsakte haben ihr Inkrafttreten nach der Regel des Folgetags und zugleich eine Kundmachung, für die das RIS eine Fassung der Verlautbarungsnorm führt (Burgenland 2002 bis 2025, Tirol 2024): alle zehn stimmen.
* **Kundmachung (Ausgabetag):** 59 Rechtsakte haben einen Tag der Kundmachung: 16 aus dem RIS (Kopf des Landesgesetzblatts, ‚Lgbl‘), 43 aus dem Kopf des gedruckten Landesgesetzblatts des Burgenlands (31 Stücke, Quelle je Stück im Bericht). Sieben (Salzburg 1987, 2000) haben keinen, `offen`.
* **Hinweis, Rechtsbefund (offen für die Entscheidung des Projektinhabers):** 14 Rechtsakte treten am Tag der Kundmachung oder davor in Kraft (`inkraftNachKundmachung` `nein`): 13 im Burgenland (1971 bis 1994) und Oberndorf bei Salzburg (2001). Die Verlautbarungsnormen lassen ‚ausdrücklich anderes‘ zu; ob
  ein rückwirkendes oder gleichzeitiges Inkrafttreten bei Verordnungen der Landesregierung rechtmäßig ist, ist nicht Gegenstand dieser Sätze, siehe Bericht.
* **Fehler im RIS (am gedruckten Landesgesetzblatt bestätigt, nicht gemeldet):** Frauenkirchen (Titel ‚1982‘ statt 23. Dezember 1981; zeigt sich als `nein` bei `erlassenVorKundmachung` und `inkraftNachErlass`), Heiligenkreuz (‚Heiligekreuz‘), Jennersdorf (‚Jennerdorf‘),
  die Fundstelle ‚37/2965‘ statt 37/1965 (Neufeld an der Leitha, Purbach) und Sankt Michael im Burgenland (‚Sankt Martin‘, LGBl. Nr. 63/1993): Seiten unter `site/ris-abweichungen/`. Das Modell führt dafür Lesarten (`Rechtsakt.name`).
* **Verleihungen:** 60 Rechtsakte verleihen eine Stufe, die die Gemeinde (nach der Lesart) sonst nicht erhielt; vier verleihen sie nochmals (Sankt Michael 1977 und 1993, Kohfidisch 1982 und 1993; Kohfidisch wurde zum 1. 1. 1993 getrennt, LGBl. Nr. 49/1992); die beiden Weiterverleihungen von 1973 zählen dort nicht.
  Bei den Weiterverleihungen (`weiterverleihungSonst`) hat nur eine Gemeinde die Stufe sonst nirgends in der Gruppe erhalten.
* **Stadt nach Markt:** Von 15 Rechtsakten, die eine Marktgemeinde zur Stadt machen, haben drei ihre Markterhebung im Bestand (Güssing, Jennersdorf, Stadtschlaining); bei den übrigen ist der Satz `offen` (die Markterhebung liegt vor dem Bestand), nie `nein`.

## Nicht modelliert

* Welche Gemeinde dem Namen nach dieselbe ist, wenn der Name verschieden geschrieben wird: Der Name gilt wörtlich, außer die Lesart sagt anderes (Schreibfehler des RIS, am Landesgesetzblatt belegt); andere Schreibweisen sind der Hinweis `gemeindeImTitel`.
* Die Prüfung der Voraussetzungen für die Verleihung (Bedeutung der Gemeinde, Antrag des Gemeinderats): siehe `MarktStadt.lean`.
* Rechtsakte der übrigen Länder, die das RIS nur als Kundmachung im Landesgesetzblatt führt: nicht Teil der Gruppe (Bericht).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 66 Markt- und Stadterhebungen der Länder, Form, Bezeichnung, Inkrafttreten, Verleihungen und Stadt nach Markt als Sätze über die ganze Liste, nach Fassungen der Normen | `form_passt_daten`, `bezeichnung_passt_daten`, `inkraft_regel_daten`, `einzige_verleihung_daten`, `stadt_nach_markt_daten`

namespace AustrianLawLean.Gruppen.MarktStadt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gesetzesnummern der Rechtsakte, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def nummern (l : List Rechtsakt) (p : Rechtsakt → Wertung) (w : Wertung) : List String :=
  (l.filter fun a => p a == w).map (·.gesetzesnummer)

/-- Keine Zeichenkette kommt in der Liste zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := l.eraseDups.length == l.length

/-- Die Verleihung des Musters: die Gemeinde ‚Musterdorf‘, Markt, ‚Marktgemeinde‘. -/
def musterVerleihung : Verleihung := ⟨"Musterdorf", .markt, "Marktgemeinde", none, false, none⟩

/-- Ein erfundener Rechtsakt für Gegenproben (nicht aus dem RIS): eine Verordnung der Landesregierung des Burgenlands vom 10. 1. 2020, kundgemacht am 20. 1. 2020, in Kraft am 21. 1. 2020 (Folgetag, ohne eigenen Tag im Wortlaut), die der Gemeinde
Musterdorf die Bezeichnung ‚Marktgemeinde‘ verleiht, auf Grund des § 3 Abs 1 der Gemeindeordnung 2003 (LGBl. Nr. 55/2003). -/
def muster : Rechtsakt :=
  { titel := "Muster", land := .burgenland, art := .verordnung, lgbl := some ⟨1, some 2020⟩, gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1", "N2"],
    erlassen := some ⟨2020, 1, 10⟩, kundmachung := some ⟨2020, 1, 20⟩, kundmachungBeleg := some "Muster", inkraft := some ⟨2020, 1, 21⟩, inkraftText := some .keine,
    titelStufe := some .markt, titelGemeinde := some "Musterdorf",
    grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, some 2003⟩⟩, verleihungen := [musterVerleihung] }

/-- Eine Verleihung der Stufe Stadt mit der Bezeichnung `b`. -/
def stadtVerleihung (b : String) : Verleihung := { musterVerleihung with stufe := .stadt, bezeichnung := b }

/-- Eine Verleihung der Stufe Markt mit der Bezeichnung `b`. -/
def marktVerleihung (b : String) : Verleihung := { musterVerleihung with bezeichnung := b }

/-- Das Muster mit einer anderen Gesetzesnummer (für Listen). -/
def mitNummer (n : String) (a : Rechtsakt) : Rechtsakt := { a with gesetzesnummer := n }

/-- Das Muster in einem anderen Land, erlassen am Tag `d`. -/
def erlassenAm (l : Land) (d : Datum) : Rechtsakt := { muster with land := l, erlassen := some d }

/-- Die Rechtsakte der Daten mit dieser Gesetzesnummer (`muster`, wo es keinen gibt). -/
def ra (n : String) : Rechtsakt := (daten.find? (·.gesetzesnummer == n)).getD muster

/-- Die Dokumentnummer der Fassung der Ermächtigung, die am Tag `y`-`m`-`t` im Land galt. -/
def fdok (l : Land) (y m t : Nat) : Option String := (l.fassungAm ⟨y, m, t⟩).map (·.dok)

/-- Die Dokumentnummer der Fassung der Verlautbarungsnorm, die am Tag `y`-`m`-`t` im Land galt. -/
def vdok (l : Land) (y m t : Nat) : Option String := (l.verlautbarungAm ⟨y, m, t⟩).map (·.dok)

/-- Die Fassungen schließen lückenlos aneinander an (jede beginnt am Folgetag der vorigen) und die letzte ist noch in Kraft. -/
def lueckenlosE (fs : List ErmFassung) : Bool :=
  (fs.zip fs.tail).all (fun p => p.1.bis.map Datum.folgetag == some p.2.von) && fs.getLast?.all (·.bis.isNone)

/-- Die Fassungen der Verlautbarungsnorm schließen lückenlos aneinander an und die letzte ist noch in Kraft. -/
def lueckenlosV (fs : List VerlFassung) : Bool :=
  (fs.zip fs.tail).all (fun p => p.1.bis.map Datum.folgetag == some p.2.von) && fs.getLast?.all (·.bis.isNone)

/-! ## Die Fassungen der Normen -/

/-- **Konsistenz (Fassungen, keine Rechtssätze):** Die Fassungen der Ermächtigung (Gemeindeordnungen) und der Verlautbarungsnormen schließen in jedem Land lückenlos aneinander an; ihre Gesamtzahl ist 13 und 10 (Burgenland 2 und 6, Salzburg 4 und 2, Tirol 6 und 1, Vorarlberg 1 und 1). -/
theorem fassungen_lueckenlos :
    lueckenlosE Land.burgenland.fassungen = true ∧ lueckenlosE Land.salzburg.fassungen = true ∧ lueckenlosE Land.tirol.fassungen = true ∧ lueckenlosE Land.vorarlberg.fassungen = true ∧
    lueckenlosV Land.burgenland.verlautbarungen = true ∧ lueckenlosV Land.salzburg.verlautbarungen = true ∧ lueckenlosV Land.tirol.verlautbarungen = true ∧ lueckenlosV Land.vorarlberg.verlautbarungen = true ∧
    Land.burgenland.fassungen.length + Land.salzburg.fassungen.length + Land.tirol.fassungen.length + Land.vorarlberg.fassungen.length = 13 ∧
    Land.burgenland.verlautbarungen.length + Land.salzburg.verlautbarungen.length + Land.tirol.verlautbarungen.length + Land.vorarlberg.verlautbarungen.length = 10 := by decide +kernel

/-- Gegenprobe (Grenzen der Fassungen der Ermächtigung): An jeder Grenze springt die Fassung um (Burgenland 1. 1. 1992 und 13. 8. 2003, Salzburg 3. 8. 1976, 1. 12. 1994, 1. 3. 2000 und 1. 1. 2020, Tirol 1. 7. 2001, 31. 3. 2017, 1. 1. 2020, 20. 11. 2021, 23. 11. 2021 und 1. 1. 2022,
Vorarlberg 31. 12. 1965); davor steht keine Fassung im RIS (`none`). -/
theorem fassung_grenzen :
    fdok .burgenland 1991 12 31 = none ∧ fdok .burgenland 1992 1 1 = some "LBG12000806" ∧ fdok .burgenland 2003 8 12 = some "LBG12000806" ∧ fdok .burgenland 2003 8 13 = some "LBG40004107" ∧
    fdok .salzburg 1976 8 2 = none ∧ fdok .salzburg 1976 8 3 = some "LSB12003121" ∧ fdok .salzburg 1994 11 30 = some "LSB12003121" ∧ fdok .salzburg 1994 12 1 = some "LSB12009043" ∧
    fdok .salzburg 2000 2 29 = some "LSB12009043" ∧ fdok .salzburg 2000 3 1 = some "LSB40000881" ∧ fdok .salzburg 2019 12 31 = some "LSB40000881" ∧ fdok .salzburg 2020 1 1 = some "LSB40023417" ∧
    fdok .tirol 2001 6 30 = none ∧ fdok .tirol 2001 7 1 = some "LTI40016975" ∧ fdok .tirol 2017 3 30 = some "LTI40016975" ∧ fdok .tirol 2017 3 31 = some "LTI40039697" ∧
    fdok .tirol 2019 12 31 = some "LTI40039697" ∧ fdok .tirol 2020 1 1 = some "LTI40043148" ∧ fdok .tirol 2021 11 19 = some "LTI40043148" ∧ fdok .tirol 2021 11 20 = some "LTI40046600" ∧
    fdok .tirol 2021 11 22 = some "LTI40046600" ∧ fdok .tirol 2021 11 23 = some "LTI40046663" ∧ fdok .tirol 2021 12 31 = some "LTI40046663" ∧ fdok .tirol 2022 1 1 = some "LTI40046668" ∧
    fdok .vorarlberg 1965 12 30 = none ∧ fdok .vorarlberg 1965 12 31 = some "LVB40000617" := by decide +kernel

/-- Gegenprobe (Grenzen der Fassungen der Verlautbarungsnorm): Burgenland Art 35 Abs 2 L-VG am 4. 10. 1982, 16. 3. 1983, 9. 6. 1990, 7. 2. 2002, 26. 7. 2005 und 18. 12. 2013, Salzburg am 4. 6. 1993 und 1. 4. 2005, Tirol am 1. 1. 2022, Vorarlberg am 1. 1. 2015;
am Tag davor `none` (Salzburg, Tirol, Vorarlberg, Burgenland vor 1982) beziehungsweise die vorige Fassung. -/
theorem verlautbarung_grenzen :
    vdok .burgenland 1982 10 3 = none ∧ vdok .burgenland 1982 10 4 = some "LBG12002423" ∧ vdok .burgenland 1983 3 15 = some "LBG12002423" ∧ vdok .burgenland 1983 3 16 = some "LBG12002747" ∧
    vdok .burgenland 1990 6 8 = some "LBG12002747" ∧ vdok .burgenland 1990 6 9 = some "LBG12003730" ∧ vdok .burgenland 2002 2 6 = some "LBG12003730" ∧ vdok .burgenland 2002 2 7 = some "LBG40002479" ∧
    vdok .burgenland 2005 7 25 = some "LBG40002479" ∧ vdok .burgenland 2005 7 26 = some "LBG40005501" ∧ vdok .burgenland 2013 12 17 = some "LBG40005501" ∧ vdok .burgenland 2013 12 18 = some "LBG40015243" ∧
    vdok .salzburg 1993 6 3 = none ∧ vdok .salzburg 1993 6 4 = some "LSB12008157" ∧ vdok .salzburg 2005 3 31 = some "LSB12008157" ∧ vdok .salzburg 2005 4 1 = some "LSB40006566" ∧
    vdok .tirol 2021 12 31 = none ∧ vdok .tirol 2022 1 1 = some "LTI40046653" ∧ vdok .vorarlberg 2014 12 31 = none ∧ vdok .vorarlberg 2015 1 1 = some "LVB40000476" := by decide +kernel

/-- Die Fassungen der Ermächtigung nennen die Form je Stufe wie im Kopf von `MarktStadt.lean` zitiert: Burgenland und Vorarlberg Verordnung für beide Stufen; Salzburg bis 2019 für den Markt die Kundmachung und für die Stadt das Gesetz, ab 2020 für den Markt die Verordnung;
Tirol für die Marktgemeinde keine Form bis 22. 11. 2021 (danach Verordnung), für die Stadtgemeinde das Gesetz. -/
theorem fassung_formen :
    (Land.burgenland.fassungen.map fun f => (f.formMarkt, f.formStadt)) = [(some .verordnung, some .verordnung), (some .verordnung, some .verordnung)] ∧
    (Land.salzburg.fassungen.map fun f => (f.formMarkt, f.formStadt)) = [(some .kundmachung, some .gesetz), (some .kundmachung, some .gesetz), (some .kundmachung, some .gesetz), (some .verordnung, some .gesetz)] ∧
    (Land.tirol.fassungen.map fun f => (f.formMarkt, f.formStadt)) = [(none, some .gesetz), (none, some .gesetz), (none, some .gesetz), (none, some .gesetz), (some .verordnung, some .gesetz), (some .verordnung, some .gesetz)] ∧
    (Land.vorarlberg.fassungen.map fun f => (f.formMarkt, f.formStadt)) = [(some .verordnung, some .verordnung)] := by decide +kernel

/-- Die Fassungen der Ermächtigung nennen Gemeindeordnung, Paragraph und die Absätze der beiden Stufen wie im Kopf von `MarktStadt.lean` zitiert: Burgenland § 3 (Abs 1 Markt, Abs 2 Stadt), Salzburg bis 2019 § 3 (Abs 2 Markt, Abs 1 Stadt), ab 2020 § 2 (Abs 2 für beide),
Tirol § 10 Abs 2 für beide, Vorarlberg § 13 (Abs 2 Markt, Abs 1 Stadt). -/
theorem fassung_absaetze :
    (Land.burgenland.fassungen.map fun f => (f.ordnung, f.paragraph, f.absatzMarkt, f.absatzStadt)) = [(.bgld1965, 3, 1, 2), (.bgld2003, 3, 1, 2)] ∧
    (Land.salzburg.fassungen.map fun f => (f.ordnung, f.paragraph, f.absatzMarkt, f.absatzStadt)) = [(.sbg1976, 3, 2, 1), (.sbg1994, 3, 2, 1), (.sbg1994, 3, 2, 1), (.sbg2019, 2, 2, 2)] ∧
    (Land.tirol.fassungen.map fun f => (f.ordnung, f.paragraph, f.absatzMarkt, f.absatzStadt)) = [(.tgo2001, 10, 2, 2), (.tgo2001, 10, 2, 2), (.tgo2001, 10, 2, 2), (.tgo2001, 10, 2, 2), (.tgo2001, 10, 2, 2), (.tgo2001, 10, 2, 2)] ∧
    (Land.vorarlberg.fassungen.map fun f => (f.ordnung, f.paragraph, f.absatzMarkt, f.absatzStadt)) = [(.vbg1985, 13, 2, 1)] ∧
    (Land.burgenland.fassungen.map fun f => (f.wort .markt, f.wort .stadt)) = [("Marktgemeinde", "Stadtgemeinde"), ("Marktgemeinde", "Stadtgemeinde")] ∧
    (Land.salzburg.fassungen.map fun f => (f.form .markt, f.absatz .stadt)) = [(some .kundmachung, 1), (some .kundmachung, 1), (some .kundmachung, 1), (some .verordnung, 2)] := by decide +kernel

/-- Gegenprobe (Gemeindeordnung und Land): Jede Gemeindeordnung gehört zu ihrem Land (Burgenland 1965 und 2003, Salzburg 1976, 1994 und 2019, Tirol 2001, Vorarlberg 1985), und die Gemeindeordnung jeder Fassung gehört zum Land der Fassung. -/
theorem ordnung_land :
    Ordnung.land .bgld1965 = .burgenland ∧ Ordnung.land .bgld2003 = .burgenland ∧ Ordnung.land .sbg1976 = .salzburg ∧ Ordnung.land .sbg1994 = .salzburg ∧
    Ordnung.land .sbg2019 = .salzburg ∧ Ordnung.land .tgo2001 = .tirol ∧ Ordnung.land .vbg1985 = .vorarlberg ∧
    [Land.burgenland, .salzburg, .tirol, .vorarlberg].all (fun l => l.fassungen.all fun f => f.ordnung.land == l) = true := by decide +kernel

/-! ## Der Bestand (Konsistenz, keine Rechtssätze) -/

/-- **Konsistenz (Bestand, kein Rechtssatz):** Gesetzesnummer und Dokumentnummer des Kopfs kommen nicht doppelt vor, die Dokumentnummern der Bestimmungen nicht doppelt je Rechtsakt, ebenso die Fundstelle (Land und LGBl.); jeder Rechtsakt verleiht mindestens eine Gemeinde (der Parser hat jede Verleihung gelesen);
es sind 66. Regressionsschutz des Erzeugers, keine Aussage über das Recht. -/
theorem bestand_eindeutig :
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ daten.all (fun a => ohneDoppelte a.bestimmungen) = true ∧
    (daten.map fun a => (a.land, a.lgbl)).eraseDups.length = daten.length ∧ daten.all (fun a => !a.verleihungen.isEmpty) = true ∧
    daten.length = 66 := by decide +kernel

/-- **Konsistenz (Kundmachung und Beleg, kein Rechtssatz):** Jeder Rechtsakt mit einem Tag der Kundmachung hat auch einen Beleg dafür, und umgekehrt (59). 16 stammen aus dem RIS (`RIS (Lgbl)`), 43 aus dem Kopf des gedruckten Burgenländischen Landesgesetzblatts
(31 Stücke); im Burgenland hat jeder der 54 Rechtsakte einen Tag. -/
theorem kundmachung_beleg_daten :
    (daten.filter fun a => a.kundmachung.isSome != a.kundmachungBeleg.isSome).length = 0 ∧ (daten.filter (·.kundmachung.isSome)).length = 59 ∧
    (daten.filter fun a => a.kundmachungBeleg == some "RIS (Lgbl)").length = 16 ∧
    (daten.filter fun a => a.kundmachungBeleg.any fun s => s.startsWith "LGBl. Burgenland").length = 43 ∧
    (daten.filter fun a => a.land == .burgenland && a.kundmachung.isNone).length = 0 ∧
    (daten.filter fun a => a.land == .salzburg && a.kundmachung.isNone).length = 7 := by decide +kernel

/-! ## Rechtssätze: Form, Bezeichnung, Inkrafttreten -/

/-- **Rechtssatz (Form):** 36 Rechtsakte sind nach einer Fassung der Ermächtigung ergangen, die das RIS für den Tag der Erlassung führt, und haben alle die Form, die diese für die Stufe verlangt (Burgenland 1992 bis 2025 Verordnungen der Landesregierung, Salzburg 1987 und 2000 die
Kundmachung des Beschlusses der Landesregierung, die Salzburger Städte ab 2000 Gesetze, die Verordnung Mariapfarr 2023, das Gesetz Reutte, Tirol 2024). Keiner verletzt sie; 30 sind `offen` (kein Tag der Erlassung im Titel, oder die Erlassung liegt vor dem 1. 1. 1992 im Burgenland). -/
theorem form_passt_daten :
    zaehle daten formPasst ja = 36 ∧ zaehle daten formPasst nein = 0 ∧ zaehle daten formPasst offen = 30 ∧
    nummern daten formPasst ja = ["20000397", "20000398", "20000399", "20000400", "20000401", "20000402", "20000403", "20000404", "20000405", "20000406", "20000305", "20000306", "20000407", "20000302", "20000036",
      "20000158", "20000207", "20000270", "20000273", "20000487", "20000614", "20000638", "20000735", "20000909", "20001521", "10000562", "20000043", "20000070", "20000071", "20000078", "20000079", "20000080",
      "20000120", "20000571", "20001435", "20000982"] ∧
    nummern daten formPasst offen = (daten.filter fun a => a.fassung.isNone).map (·.gesetzesnummer) := by decide +kernel

/-- Die 30 `offen`-Fälle sind genau die Rechtsakte ohne Fassung am Tag der Erlassung: 29 im Burgenland mit Erlassung vor dem 1. 1. 1992 und Egg (Vorarlberg, kein Tag der Erlassung im Titel). -/
theorem offen_ohne_fassung :
    (daten.filter fun a => a.fassung.isNone).length = 30 ∧ (daten.filter fun a => a.erlassen.isNone).map (·.gesetzesnummer) = ["20001513"] ∧
    (daten.filter fun a => a.land == .burgenland && (match a.erlassen with | some e => Datum.lt e ⟨1992, 1, 1⟩ | none => false)).length = 29 := by decide +kernel

/-- **Rechtssatz (Form in Salzburg):** Alle zehn Salzburger Rechtsakte haben die Form, die die Fassung der Gemeindeordnung am Tag der Erlassung verlangt; zwei sind Kundmachungen eines Beschlusses der Landesregierung (Markterhebung 1987 und 2000), sieben Landesgesetze (Städte), eine Verordnung
(Markt 2023). -/
theorem salzburg_form_daten :
    (daten.filter (·.land == .salzburg)).all (fun a => formPasst a == ja) = true ∧
    (daten.filter fun a => a.land == .salzburg && a.art == .kundmachung).map (·.gesetzesnummer) = ["10000562", "20000043"] ∧
    (daten.filter fun a => a.land == .salzburg && a.art == .gesetz).length = 7 ∧ (daten.filter fun a => a.land == .salzburg && a.art == .verordnung).map (·.gesetzesnummer) = ["20001435"] := by decide +kernel

/-- **Rechtssatz (Bezeichnung):** Bei denselben 36 Rechtsakten stimmt die verliehene Bezeichnung mit der Norm überein (Burgenland und Tirol: Marktgemeinde und Stadtgemeinde; Salzburg: Markt und Stadt). Die Stufe kommt aus dem Absatz des Eingangs, nicht aus dem Wort der Bezeichnung.
Keiner verletzt sie; 30 sind `offen`. -/
theorem bezeichnung_passt_daten :
    zaehle daten bezeichnungPasst ja = 36 ∧ zaehle daten bezeichnungPasst nein = 0 ∧ zaehle daten bezeichnungPasst offen = 30 ∧
    nummern daten bezeichnungPasst ja = nummern daten formPasst ja := by decide +kernel

/-- **Rechtssatz (Inkrafttreten ohne eigenen Tag):** Zehn Rechtsakte haben ihr Inkrafttreten nach der Regel des Folgetags (kein Satz im Wortlaut oder ‚mit dem der Kundmachung folgenden Tag‘) und eine Kundmachung, für die das RIS eine Fassung der Verlautbarungsnorm führt
(Art 35 Abs 2 L-VG im Burgenland ab 4. 10. 1982, Tirol ab 1. 1. 2022): alle treten am Folgetag der Kundmachung in Kraft. Keiner verletzt sie; 56 sind `offen` (eigener Tag im Wortlaut, Kundmachung fehlt, keine Fassung der Verlautbarungsnorm). -/
theorem inkraft_regel_daten :
    zaehle daten inkraftRegel ja = 10 ∧ zaehle daten inkraftRegel nein = 0 ∧ zaehle daten inkraftRegel offen = 56 ∧
    nummern daten inkraftRegel ja = ["20000158", "20000207", "20000270", "20000273", "20000614", "20000638", "20000735", "20000909", "20001521", "20000982"] := by decide +kernel

/-! ## Hinweise: Eingang -/

/-- **Hinweis (Absatz im Eingang):** 27 Eingänge nennen für die Stufe die Gemeindeordnung, den Paragraphen und den Absatz, die die Fassung der Ermächtigung am Tag der Erlassung hat (Burgenland, Salzburg, Vorarlberg); keiner nennt einen anderen; 39 sind `offen` (keine Fassung
am Tag der Erlassung oder kein Eingang). -/
theorem absatz_passt_daten :
    zaehle daten grundlageAbsatzPasst ja = 27 ∧ zaehle daten grundlageAbsatzPasst nein = 0 ∧ zaehle daten grundlageAbsatzPasst offen = 39 ∧
    nummern daten grundlageAbsatzPasst ja = ["20000397", "20000398", "20000399", "20000400", "20000401", "20000402", "20000403", "20000404", "20000405", "20000406", "20000305", "20000306", "20000407", "20000302", "20000036",
      "20000158", "20000207", "20000270", "20000273", "20000614", "20000638", "20000735", "20000909", "20001521", "10000562", "20000043", "20001435"] := by decide +kernel

/-- **Hinweis (Fundstelle der Gemeindeordnung):** Zwei Eingänge nennen ‚LGBl. Nr. 37/2965‘ statt ‚37/1965‘ (Neufeld an der Leitha und Purbach am Neusiedler See, beide Burgenland 1997): ein Schreibfehler im RIS. Das gedruckte Landesgesetzblatt
(LGBl. Nr. 22 und 23/1997) schreibt 37/1965 (Seite unter `site/ris-abweichungen/`). 46 Eingänge stimmen mit der häufigsten Fundstelle überein; 18 nennen keine Fundstelle mit Jahr oder haben keinen Eingang. -/
theorem fundstelle_schreibfehler :
    zaehle daten (ordnungFundstelle daten) ja = 46 ∧ zaehle daten (ordnungFundstelle daten) nein = 2 ∧ zaehle daten (ordnungFundstelle daten) offen = 18 ∧
    nummern daten (ordnungFundstelle daten) nein = ["20000305", "20000306"] ∧
    (ra "20000305").grundlage = some ⟨.bgld1965, 3, some 2, some ⟨37, some 2965⟩⟩ := by decide +kernel

/-! ## Hinweise: Kundmachung und Inkrafttreten -/

/-- **Hinweis (Inkrafttreten nach der Kundmachung):** 45 der 59 Rechtsakte mit bekanntem Tag der Kundmachung treten nach diesem in Kraft. 14 treten am Tag der Kundmachung oder davor in Kraft: 13 im Burgenland (20/1971 am 1. 6. 1971 vor der Ausgabe am 25. 6.; die Weiterverleihungen
4 und 5/1973 rückwirkend mit 1. 1. 1971; 26/1988; 74, 85 und 86/1991; 47, 48, 74, 75 und 76/1992; 16/1994) und Oberndorf bei Salzburg (Gesetz LGBl. Nr. 44/2001, kundgemacht am 22. 5. 2001, wirkt vom 30. April 2001). Auffällig, **kein Verstoß** gegen die Verlautbarungsnormen, die ‚ausdrücklich anderes‘ zulassen;
ob die Rückwirkung rechtmäßig ist, ist nicht Gegenstand (Rechtsbefund im Bericht). Sieben Rechtsakte haben keinen Tag der Kundmachung (`offen`). -/
theorem inkraft_nach_kundmachung_daten :
    zaehle daten inkraftNachKundmachung ja = 45 ∧ zaehle daten inkraftNachKundmachung nein = 14 ∧ zaehle daten inkraftNachKundmachung offen = 7 ∧
    nummern daten inkraftNachKundmachung nein = ["20000410", "20000420", "20000421", "20000416", "20000391", "20000394", "20000395", "20000397", "20000398", "20000399", "20000400", "20000401", "20000405", "20000120"] ∧
    (ra "20000120").kundmachung = some ⟨2001, 5, 22⟩ ∧ (ra "20000120").inkraft = some ⟨2001, 4, 30⟩ ∧
    (nummern daten inkraftNachKundmachung offen).all (fun n => (ra n).land == .salzburg) = true := by decide +kernel

/-- **Hinweis (Inkrafttreten nach der Erlassung):** Sechs Rechtsakte treten vor dem Tag in Kraft, den der Titel als Erlassung nennt: die beiden Weiterverleihungen vom 24. 1. 1973 (‚rückwirkend mit 1.1.1971‘), Mariasdorf und zwei weitere im Burgenland, außerdem Frauenkirchen.
Bei Frauenkirchen liegt der Fehler im RIS (Titel ‚1982‘ statt 23. Dezember 1981, am Landesgesetzblatt bestätigt); die übrigen fünf sind so im Landesgesetzblatt. 59 treten nach der Erlassung in Kraft, bei einem (Vorarlberg 2019) fehlt der Tag der Erlassung. -/
theorem inkraft_nach_erlass_daten :
    zaehle daten inkraftNachErlass ja = 59 ∧ zaehle daten inkraftNachErlass nein = 6 ∧ zaehle daten inkraftNachErlass offen = 1 ∧
    nummern daten inkraftNachErlass nein = ["20000420", "20000421", "20000425", "20000416", "20000399", "20000400"] ∧
    (ra "20000425").erlassen = some ⟨1982, 12, 23⟩ ∧ (ra "20000425").inkraft = some ⟨1982, 2, 1⟩ := by decide +kernel

/-! ## Konsistenz des Bestands: Titel und Wortlaut (keine Rechtssätze) -/

/-- **Konsistenz (Inkrafttreten wie im Wortlaut; kein Rechtssatz):** Wo der Wortlaut einen Tag nennt (53 Rechtsakte), ist das Inkrafttreten im RIS dieser Tag; bei den 13 ohne Tag im Wortlaut (11 ohne Satz, 2 mit Folgetag, außerdem Mogersdorf 1964) ist der Satz `offen`.
Regressionsschutz des Erzeugers. -/
theorem inkraft_wie_wortlaut_daten :
    zaehle daten inkraftWieWortlaut ja = 53 ∧ zaehle daten inkraftWieWortlaut nein = 0 ∧ zaehle daten inkraftWieWortlaut offen = 13 := by decide +kernel

/-- **Konsistenz (Erlassung vor Kundmachung; kein Rechtssatz):** Bei 58 Rechtsakten, bei denen Tag der Erlassung und Tag der Kundmachung bekannt sind, liegt die Erlassung nicht nach der Kundmachung; einer nicht: Frauenkirchen (20000425), dessen Titel im RIS ‚1982‘ statt
23. Dezember 1981 schreibt, ein Fehler im RIS (Datenfehler, kein Rechtsverstoß). Acht sind `offen` (Salzburg 1987 und 2000 ohne Kundmachung, Egg ohne Tag der Erlassung). -/
theorem erlassen_vor_kundmachung_daten :
    zaehle daten erlassenVorKundmachung ja = 57 ∧ zaehle daten erlassenVorKundmachung nein = 1 ∧ zaehle daten erlassenVorKundmachung offen = 8 ∧
    nummern daten erlassenVorKundmachung nein = ["20000425"] := by decide +kernel

/-- **Konsistenz (Stufe im Titel; kein Rechtssatz):** Bei allen 66 Rechtsakten ist die Stufe im Titel die Stufe im Wortlaut (Titel und Wortlaut lesen dasselbe Wort; Regressionsschutz des Erzeugers). -/
theorem stufe_wie_titel_daten :
    zaehle daten stufeWieTitel ja = 66 ∧ zaehle daten stufeWieTitel nein = 0 ∧ zaehle daten stufeWieTitel offen = 0 := by decide +kernel

/-- **Hinweis (Gemeinde im Titel):** Bei 61 Rechtsakten ist die Gemeinde im Titel die im Wortlaut; bei drei ist sie es nicht: Heiligenkreuz im Lafnitztal (‚Heiligekreuz‘ im Wortlaut des RIS), Jennersdorf (‚Jennerdorf‘ im Titel des RIS), Sankt Michael im Burgenland
(‚St. Michael‘ im Wortlaut, 1977). Zwei (die Weiterverleihungen) nennen keine Gemeinde im Titel (`offen`). Die Schreibfehler stehen nur im RIS (Seiten unter `site/ris-abweichungen/`). -/
theorem gemeinde_im_titel_daten :
    zaehle daten gemeindeImTitel ja = 61 ∧ zaehle daten gemeindeImTitel nein = 3 ∧ zaehle daten gemeindeImTitel offen = 2 ∧
    nummern daten gemeindeImTitel nein = ["20000410", "20000424", "20000412"] ∧ nummern daten gemeindeImTitel offen = ["20000420", "20000421"] := by decide +kernel

/-- **Konsistenz (Lesarten):** Drei Rechtsakte haben eine Lesart, weil das RIS einen Gemeindenamen anders schreibt als das gedruckte Landesgesetzblatt: Heiligenkreuz im Lafnitztal (‚Heiligekreuz‘), Sankt Michael im Burgenland 1977 (‚St. Michael‘, gedruckt ‚Sankt Michael‘)
und 1993 (‚Sankt Martin im Burgenland‘, gedruckt ‚Sankt Michael im Burgenland‘). Mit der Lesart sind es dieselbe Gemeinde (zwei Verleihungen der Marktstufe 1977 und 1993, `einzigeVerleihung`). -/
theorem lesarten_daten :
    (daten.filter fun a => !a.lesarten.isEmpty).map (fun a => (a.gesetzesnummer, a.lesarten)) =
      [("20000410", [("Heiligekreuz im Lafnitztal", "Heiligenkreuz im Lafnitztal")]), ("20000412", [("St. Michael im Burgenland", "Sankt Michael im Burgenland")]),
       ("20000402", [("Sankt Martin im Burgenland", "Sankt Michael im Burgenland")])] := by decide +kernel

/-! ## Hinweise: der Bestand als Ganzes -/

/-- **Hinweis (höchstens eine echte Verleihung je Gemeinde und Stufe):** 60 Rechtsakte verleihen eine Stufe, die die Gemeinde (im selben Land, nach der Lesart) sonst nicht erhielt; vier verleihen eine Stufe, die dieselbe Gemeinde auch durch einen anderen Rechtsakt
der Gruppe erhielt: Sankt Michael im Burgenland (1977 und 1993; das RIS schreibt 1993 ‚Sankt Martin‘, das Landesgesetzblatt ‚Sankt Michael‘) und Kohfidisch (1982 und 1993: die Gemeinde wurde zum 1. 1. 1993 getrennt, LGBl. Nr. 49/1992, ihr Markt-Recht danach neu verliehen).
Die beiden Weiterverleihungen vom 24. 1. 1973 zählen nicht (`offen`), sie stellen untergegangene Rechte wieder her (`weiterverleihungSonst`). Die Rechtsfolge einer doppelten Verleihung ist nicht Gegenstand. -/
theorem einzige_verleihung_daten :
    zaehle daten (einzigeVerleihung daten) ja = 60 ∧ zaehle daten (einzigeVerleihung daten) nein = 4 ∧ zaehle daten (einzigeVerleihung daten) offen = 2 ∧
    nummern daten (einzigeVerleihung daten) nein = ["20000412", "20000387", "20000402", "20000403"] ∧ nummern daten (einzigeVerleihung daten) offen = ["20000420", "20000421"] := by decide +kernel

/-- **Hinweis (Weiterverleihung und andere Verleihung):** Der Rechtsakt vom 24. 1. 1973 für die Stadtgemeinden (Mattersburg, Oberwart, Pinkafeld, 20000421) betrifft nur Gemeinden, die die Stufe sonst nirgends in der Gruppe erhielten: `ja`. Bei dem für die Marktgemeinden (20000420) hat
mindestens eine Gemeinde die Marktstufe auch durch einen anderen Rechtsakt der Gruppe (Mogersdorf 1964, Neuhaus am Klausenbach 1992, Eberau 1993, Großpetersdorf 2000, Kittsee 2009, nach Vereinigung oder Teilung der Gemeinden denkbar): `nein` (auffällig, kein Verstoß). Alle anderen Rechtsakte sind `offen`. -/
theorem weiterverleihung_sonst_daten :
    zaehle daten (weiterverleihungSonst daten) ja = 1 ∧ zaehle daten (weiterverleihungSonst daten) nein = 1 ∧ zaehle daten (weiterverleihungSonst daten) offen = 64 ∧
    nummern daten (weiterverleihungSonst daten) ja = ["20000421"] ∧ nummern daten (weiterverleihungSonst daten) nein = ["20000420"] := by decide +kernel

/-- **Hinweis (Stadt nach Markt):** Von 15 Rechtsakten, deren Wortlaut eine Marktgemeinde zur Stadt macht, haben drei ihre Markterhebung im Bestand (Güssing, Jennersdorf, Stadtschlaining; über die Weiterverleihung vom 24. 1. 1973 oder die Verordnung der Landesregierung);
bei den übrigen 12 steht sie nicht im Bestand (vor 1964 oder durch Gesetz oder Gewohnheit; die Salzburger Städte, Reutte, Neufeld an der Leitha, Purbach, Oberpullendorf, Frauenkirchen): `offen`, nie `nein`, denn die Markterhebung kann vor dem ältesten Rechtsakt der Gruppe
liegen. 51 Rechtsakte machen keine Marktgemeinde zur Stadt (`offen`). -/
theorem stadt_nach_markt_daten :
    zaehle daten (stadtNachMarkt daten) ja = 3 ∧ zaehle daten (stadtNachMarkt daten) nein = 0 ∧ zaehle daten (stadtNachMarkt daten) offen = 63 ∧
    nummern daten (stadtNachMarkt daten) ja = ["20000422", "20000424", "20000426"] ∧
    (daten.filter fun a => a.verleihungen.any fun v => v.stufe == .stadt && v.vorher == some .markt).length = 15 := by decide +kernel

/-! ## Gegenproben: Form und Bezeichnung -/

/-- Gegenprobe (Form): Das Muster ist `ja`. Burgenland: als Gesetz `nein`; am 31. 12. 1991 (keine Fassung) `offen`, am 1. 1. 1992 `ja`. Salzburg bis 2019: Markt als Kundmachung `ja`, als Verordnung `nein`; Stadt als Gesetz `ja`, als Verordnung oder Kundmachung `nein`; ab 1. 1. 2020:
Markt als Verordnung `ja`, als Kundmachung `nein`; vor dem 3. 8. 1976 `offen`. Tirol: Marktgemeinde bis 22. 11. 2021 `offen` (die Norm nennt keine Form), ab 23. 11. 2021 als Verordnung `ja`, als Gesetz `nein`; Stadtgemeinde als Gesetz `ja`, als Verordnung `nein`.
Ohne Verleihung oder ohne Tag der Erlassung `offen`. Mehrere Verleihungen: ein `nein` genügt, sonst ein `offen`. -/
theorem form_gegenproben :
    formPasst muster = ja ∧ formPasst { muster with art := .gesetz } = nein ∧
    formPasst (erlassenAm .burgenland ⟨1991, 12, 31⟩) = offen ∧ formPasst (erlassenAm .burgenland ⟨1992, 1, 1⟩) = ja ∧
    formPasst (erlassenAm .burgenland ⟨2003, 8, 12⟩) = ja ∧ formPasst (erlassenAm .burgenland ⟨2003, 8, 13⟩) = ja ∧
    formPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with art := .kundmachung } = ja ∧ formPasst (erlassenAm .salzburg ⟨2019, 12, 31⟩) = nein ∧
    formPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with art := .gesetz, verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    formPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    formPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with art := .kundmachung, verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    formPasst (erlassenAm .salzburg ⟨2020, 1, 1⟩) = ja ∧ formPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with art := .kundmachung } = nein ∧
    formPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with art := .gesetz, verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    formPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    formPasst (erlassenAm .salzburg ⟨1976, 8, 2⟩) = offen ∧ formPasst { erlassenAm .salzburg ⟨1976, 8, 3⟩ with art := .kundmachung } = ja ∧
    formPasst (erlassenAm .tirol ⟨2021, 11, 22⟩) = offen ∧ formPasst { erlassenAm .tirol ⟨2021, 11, 22⟩ with art := .gesetz } = offen ∧
    formPasst (erlassenAm .tirol ⟨2021, 11, 23⟩) = ja ∧ formPasst { erlassenAm .tirol ⟨2021, 11, 23⟩ with art := .gesetz } = nein ∧
    formPasst (erlassenAm .tirol ⟨2001, 6, 30⟩) = offen ∧ formPasst (erlassenAm .tirol ⟨2001, 7, 1⟩) = offen ∧
    formPasst { erlassenAm .tirol ⟨2021, 11, 22⟩ with art := .gesetz, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    formPasst { erlassenAm .tirol ⟨2021, 11, 22⟩ with verleihungen := [stadtVerleihung "Stadtgemeinde"] } = nein ∧
    formPasst { erlassenAm .tirol ⟨2001, 7, 1⟩ with art := .gesetz, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    formPasst (erlassenAm .vorarlberg ⟨1965, 12, 31⟩) = ja ∧ formPasst (erlassenAm .vorarlberg ⟨1965, 12, 30⟩) = offen ∧
    formPasst { muster with verleihungen := [] } = offen ∧ formPasst { muster with erlassen := none } = offen ∧
    formPasst { muster with land := .salzburg, art := .gesetz, verleihungen := [marktVerleihung "Markt", stadtVerleihung "Stadt"] } = nein ∧
    formPasst { muster with land := .salzburg, art := .gesetz, verleihungen := [stadtVerleihung "Stadt", marktVerleihung "Markt"] } = nein ∧
    formPasst { erlassenAm .tirol ⟨2021, 11, 22⟩ with art := .gesetz, verleihungen := [marktVerleihung "Marktgemeinde", stadtVerleihung "Stadtgemeinde"] } = offen := by decide +kernel

/-- Gegenprobe (Bezeichnung, nicht zirkulär): Die Stufe kommt aus dem Absatz des Eingangs, nicht aus dem Wort der Bezeichnung. Burgenland: Eingang § 3 Abs 1 und ‚Marktgemeinde‘ `ja`, aber Abs 1 mit ‚Stadtgemeinde‘ `nein` und Abs 2 mit ‚Marktgemeinde‘ `nein`
(die Bezeichnung widerspricht dem Absatz), Abs 2 mit ‚Stadtgemeinde‘ `ja`; ohne Eingang, mit einem anderen Paragraphen oder ohne Absatz genügt eine der beiden Bezeichnungen der Norm (‚Marktgemeinde‘ und ‚Stadtgemeinde‘ `ja`, ‚Markt‘ `nein`). Die ältere Fassung (1995) und ihre
Gemeindeordnung 1965 verlangen dasselbe; ein Eingang auf eine andere Ordnung wird wie ein fehlender behandelt. Salzburg (Absatz 2 für den Markt, Absatz 1 für die Stadt bis 2019): ‚Markt‘ in Abs 2 `ja`, ‚Stadt‘ in Abs 2 `nein`; ab 2020 (Abs 2 für beide) genügt ‚Markt‘ oder ‚Stadt‘, ‚Marktgemeinde‘ `nein`.
Vorarlberg: ‚Marktgemeinde‘ (Abs 2) und ‚Stadt‘ (Abs 1). Tirol: beide Stufen in Abs 2, es genügt eine der Bezeichnungen. Vor dem ersten Tag der Fassungen und ohne Verleihung `offen`. -/
theorem bezeichnung_gegenproben :
    let eing := fun (o : Ordnung) (p : Nat) (a : Option Nat) => some (⟨o, p, a, none⟩ : Grundlage)
    bezeichnungPasst muster = ja ∧
    bezeichnungPasst { muster with verleihungen := [stadtVerleihung "Stadtgemeinde"] } = nein ∧
    bezeichnungPasst { muster with grundlage := eing .bgld2003 3 (some 2) } = nein ∧
    bezeichnungPasst { muster with grundlage := eing .bgld2003 3 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { muster with grundlage := eing .bgld2003 3 (some 2), verleihungen := [stadtVerleihung "Marktgemeinde"] } = nein ∧
    bezeichnungPasst { muster with grundlage := none } = ja ∧ bezeichnungPasst { muster with grundlage := none, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { muster with grundlage := none, verleihungen := [marktVerleihung "Markt"] } = nein ∧
    bezeichnungPasst { muster with grundlage := eing .bgld2003 4 (some 1), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { muster with grundlage := eing .bgld2003 3 none, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { muster with grundlage := eing .sbg2019 2 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { erlassenAm .burgenland ⟨1995, 6, 1⟩ with grundlage := eing .bgld1965 3 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { erlassenAm .burgenland ⟨1995, 6, 1⟩ with grundlage := eing .bgld1965 3 (some 2) } = nein ∧
    bezeichnungPasst { erlassenAm .burgenland ⟨1995, 6, 1⟩ with grundlage := eing .bgld1965 3 (some 1) } = ja ∧
    bezeichnungPasst { muster with verleihungen := [marktVerleihung "Marktgemeinde", marktVerleihung "Markt"] } = nein ∧
    bezeichnungPasst { muster with verleihungen := [marktVerleihung "Markt", marktVerleihung "Marktgemeinde"] } = nein ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 2), verleihungen := [marktVerleihung "Markt"] } = ja ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 2), verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 1), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 1), verleihungen := [marktVerleihung "Markt"] } = nein ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 2), verleihungen := [marktVerleihung "Markt"] } = ja ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 2), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    bezeichnungPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 2) } = nein ∧
    bezeichnungPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 2) } = ja ∧
    bezeichnungPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 2), verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    bezeichnungPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 1), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    bezeichnungPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := none, verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    bezeichnungPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := none, verleihungen := [stadtVerleihung "Stadtgemeinde"] } = nein ∧
    bezeichnungPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 2) } = ja ∧
    bezeichnungPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    bezeichnungPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 2), verleihungen := [marktVerleihung "Markt"] } = nein ∧
    bezeichnungPasst (erlassenAm .burgenland ⟨1991, 12, 31⟩) = offen ∧ bezeichnungPasst (erlassenAm .burgenland ⟨1992, 1, 1⟩) = ja ∧
    bezeichnungPasst (erlassenAm .burgenland ⟨2003, 8, 12⟩) = ja ∧ bezeichnungPasst (erlassenAm .tirol ⟨2001, 6, 30⟩) = offen ∧
    bezeichnungPasst (erlassenAm .vorarlberg ⟨1965, 12, 30⟩) = offen ∧ bezeichnungPasst (erlassenAm .salzburg ⟨1976, 8, 2⟩) = offen ∧
    bezeichnungPasst { muster with verleihungen := [] } = offen ∧ bezeichnungPasst { muster with erlassen := none } = offen := by decide +kernel

/-- Gegenprobe (Absatz im Eingang): Burgenland § 3 Abs 1 für den Markt `ja`; Abs 2 für den Markt, kein Absatz oder anderer Paragraph `nein`; für die Stadt Abs 2 `ja`. Die Gemeindeordnung 1965 (Wiederverlautbarung) gilt 1995, nicht 2020: 1995 Eingang 1965 `ja`, 2020 `nein`.
Salzburg 2019 (Gemeindeordnung 1994): Abs 2 für den Markt, Abs 1 für die Stadt; 2020 (Gemeindeordnung 2019 § 2): Abs 2 für beide, Abs 1 `nein`. Tirol ab 2022: Abs 2 für beide, Abs 1 oder 3 `nein`. Vorarlberg § 13: Abs 2 Markt, Abs 1 Stadt. Ohne Eingang, ohne Tag der
Erlassung oder vor den Fassungen `offen`. -/
theorem absatz_gegenproben :
    let eing := fun (o : Ordnung) (p : Nat) (a : Option Nat) => some (⟨o, p, a, none⟩ : Grundlage)
    grundlageAbsatzPasst muster = ja ∧
    grundlageAbsatzPasst { muster with grundlage := eing .bgld2003 3 (some 2) } = nein ∧ grundlageAbsatzPasst { muster with grundlage := eing .bgld2003 3 none } = nein ∧
    grundlageAbsatzPasst { muster with grundlage := eing .bgld2003 4 (some 1) } = nein ∧
    grundlageAbsatzPasst { muster with grundlage := eing .bgld2003 3 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    grundlageAbsatzPasst { muster with grundlage := eing .bgld2003 3 (some 1), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = nein ∧
    grundlageAbsatzPasst { erlassenAm .burgenland ⟨1995, 6, 1⟩ with grundlage := eing .bgld1965 3 (some 1) } = ja ∧
    grundlageAbsatzPasst { muster with grundlage := eing .bgld1965 3 (some 1) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .burgenland ⟨1995, 6, 1⟩ with grundlage := eing .bgld2003 3 (some 1) } = nein ∧
    grundlageAbsatzPasst { muster with grundlage := eing .tgo2001 10 (some 2) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 2) } = ja ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 1) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg1994 3 (some 1), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2019, 12, 31⟩ with grundlage := eing .sbg2019 2 (some 2) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 2) } = ja ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 2), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    grundlageAbsatzPasst { erlassenAm .salzburg ⟨2020, 1, 1⟩ with grundlage := eing .sbg2019 2 (some 1) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 2) } = ja ∧
    grundlageAbsatzPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 2), verleihungen := [stadtVerleihung "Stadtgemeinde"] } = ja ∧
    grundlageAbsatzPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 1) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .tirol ⟨2022, 1, 1⟩ with grundlage := eing .tgo2001 10 (some 3) } = nein ∧
    grundlageAbsatzPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 2) } = ja ∧
    grundlageAbsatzPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 2), verleihungen := [stadtVerleihung "Stadt"] } = nein ∧
    grundlageAbsatzPasst { erlassenAm .vorarlberg ⟨2020, 1, 1⟩ with grundlage := eing .vbg1985 13 (some 1), verleihungen := [stadtVerleihung "Stadt"] } = ja ∧
    grundlageAbsatzPasst { muster with grundlage := none } = offen ∧ grundlageAbsatzPasst { muster with erlassen := none } = offen ∧
    grundlageAbsatzPasst (erlassenAm .burgenland ⟨1991, 12, 31⟩) = offen ∧ grundlageAbsatzPasst { muster with verleihungen := [] } = offen := by decide +kernel

/-- Gegenprobe (Fundstelle der Gemeindeordnung): Drei Rechtsakte mit ‚55/2003‘ und einer mit ‚55/2903‘: der vierte `nein`, die anderen `ja`; ohne Jahr oder ohne Eingang `offen`. -/
theorem fundstelle_gegenproben :
    let abw := { mitNummer "4" muster with grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, some 2903⟩⟩ }
    let l := [muster, mitNummer "2" muster, mitNummer "3" muster, abw]
    ordnungFundstelle l muster = ja ∧ ordnungFundstelle l abw = nein ∧
    ordnungFundstelle l { muster with grundlage := some ⟨.bgld2003, 3, some 1, some ⟨55, none⟩⟩ } = offen ∧
    ordnungFundstelle l { muster with grundlage := none } = offen := by decide +kernel

/-! ## Gegenproben: Kundmachung, Inkrafttreten, Titel -/

/-- Gegenprobe (Inkrafttreten ohne eigenen Tag): Kundmachung 20. 1. 2020, Inkrafttreten 21. 1. `ja`; 22. 1. oder 20. 1. `nein`; mit eigenem Tag im Wortlaut `offen`; ‚mit dem der Kundmachung folgenden Tag‘ wie ohne Satz. Je Land am Tag vor der ersten Fassung der
Verlautbarungsnorm `offen`, am ersten Tag `ja` (Burgenland 3./4. 10. 1982, Salzburg 3./4. 6. 1993, Tirol 31. 12. 2021/1. 1. 2022, Vorarlberg 31. 12. 2014/1. 1. 2015); dort, wo eine Fassung gilt, `nein` bei einem anderen Tag als dem Folgetag (auch Burgenland 17. 12. 2013 und 18. 12. 2013,
Salzburg 31. 3. und 1. 4. 2005). Ohne Kundmachung oder ohne Inkrafttreten `offen`. -/
theorem inkraft_regel_gegenproben :
    let r := fun (l : Land) (y m t : Nat) => inkraftRegel { muster with land := l, kundmachung := some ⟨y, m, t⟩, inkraft := some (Datum.folgetag ⟨y, m, t⟩) }
    let s := fun (l : Land) (y m t : Nat) => inkraftRegel { muster with land := l, kundmachung := some ⟨y, m, t⟩, inkraft := some (Datum.folgetag (Datum.folgetag ⟨y, m, t⟩)) }
    inkraftRegel muster = ja ∧ inkraftRegel { muster with inkraft := some ⟨2020, 1, 22⟩ } = nein ∧ inkraftRegel { muster with inkraft := some ⟨2020, 1, 20⟩ } = nein ∧
    inkraftRegel { muster with inkraftText := some (.am ⟨2020, 1, 21⟩) } = offen ∧ inkraftRegel { muster with inkraftText := none } = offen ∧
    inkraftRegel { muster with inkraftText := some .folgetag } = ja ∧ inkraftRegel { muster with inkraftText := some .folgetag, inkraft := some ⟨2020, 1, 25⟩ } = nein ∧
    r .burgenland 1982 10 3 = offen ∧ r .burgenland 1982 10 4 = ja ∧ r .burgenland 2013 12 17 = ja ∧ r .burgenland 2013 12 18 = ja ∧
    s .burgenland 1982 10 3 = offen ∧ s .burgenland 1982 10 4 = nein ∧ s .burgenland 2013 12 17 = nein ∧
    r .salzburg 1993 6 3 = offen ∧ r .salzburg 1993 6 4 = ja ∧ r .salzburg 2005 3 31 = ja ∧ r .salzburg 2005 4 1 = ja ∧ s .salzburg 2005 3 31 = nein ∧ s .salzburg 1993 6 3 = offen ∧
    r .tirol 2021 12 31 = offen ∧ r .tirol 2022 1 1 = ja ∧ s .tirol 2022 1 1 = nein ∧ s .tirol 2021 12 31 = offen ∧
    r .vorarlberg 2014 12 31 = offen ∧ r .vorarlberg 2015 1 1 = ja ∧ s .vorarlberg 2015 1 1 = nein ∧ s .vorarlberg 2014 12 31 = offen ∧
    inkraftRegel { muster with kundmachung := none } = offen ∧ inkraftRegel { muster with inkraft := none } = offen ∧
    -- ‚mit dem der Kundmachung folgenden Tag‘ ohne Fassung der Verlautbarungsnorm: `offen`, nicht `ja` oder `nein`
    inkraftRegel { muster with land := .salzburg, kundmachung := some ⟨1993, 6, 3⟩, inkraft := some ⟨1993, 6, 4⟩, inkraftText := some .folgetag } = offen ∧
    inkraftRegel { muster with land := .salzburg, kundmachung := some ⟨1993, 6, 3⟩, inkraft := some ⟨1993, 6, 9⟩, inkraftText := some .folgetag } = offen ∧
    inkraftRegel { muster with land := .salzburg, kundmachung := some ⟨1993, 6, 4⟩, inkraft := some ⟨1993, 6, 5⟩, inkraftText := some .folgetag } = ja ∧
    inkraftRegel { muster with land := .salzburg, kundmachung := some ⟨1993, 6, 4⟩, inkraft := some ⟨1993, 6, 9⟩, inkraftText := some .folgetag } = nein := by decide +kernel

/-- Gegenprobe (Inkrafttreten wie im Wortlaut): Der Tag im Wortlaut ist der Tag im RIS `ja`, ein anderer `nein` (auch rückwirkend); ohne Tag im Wortlaut `offen`. -/
theorem inkraft_wort_gegenproben :
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 21⟩) } = ja ∧
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 22⟩) } = nein ∧
    inkraftWieWortlaut { muster with inkraftText := some (.rueckwirkend ⟨2020, 1, 21⟩) } = ja ∧
    inkraftWieWortlaut { muster with inkraftText := some (.rueckwirkend ⟨2019, 1, 1⟩) } = nein ∧
    inkraftWieWortlaut muster = offen ∧ inkraftWieWortlaut { muster with inkraftText := some .folgetag } = offen ∧
    inkraftWieWortlaut { muster with inkraftText := some (.am ⟨2020, 1, 21⟩), inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Erlassung vor Kundmachung): Erlassung am 10. 1., Kundmachung am 20. 1. `ja`; am selben Tag `ja`; die Erlassung nach der Kundmachung `nein`; ohne einen der Tage `offen`. -/
theorem erlassen_gegenproben :
    erlassenVorKundmachung muster = ja ∧ erlassenVorKundmachung { muster with erlassen := some ⟨2020, 1, 20⟩ } = ja ∧
    erlassenVorKundmachung { muster with erlassen := some ⟨2020, 1, 21⟩ } = nein ∧
    erlassenVorKundmachung { muster with erlassen := none } = offen ∧ erlassenVorKundmachung { muster with kundmachung := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten nach der Kundmachung): am Tag nach der Kundmachung `ja`; am Tag der Kundmachung und davor `nein`; ohne Kundmachung `offen`. -/
theorem nach_kundmachung_gegenproben :
    inkraftNachKundmachung muster = ja ∧ inkraftNachKundmachung { muster with inkraft := some ⟨2020, 1, 20⟩ } = nein ∧
    inkraftNachKundmachung { muster with inkraft := some ⟨2020, 1, 19⟩ } = nein ∧
    inkraftNachKundmachung { muster with kundmachung := none } = offen ∧ inkraftNachKundmachung { muster with inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Inkrafttreten nach der Erlassung): am Tag der Erlassung und später `ja`; davor `nein`; ohne Tag der Erlassung `offen`. -/
theorem nach_erlass_gegenproben :
    inkraftNachErlass muster = ja ∧ inkraftNachErlass { muster with inkraft := some ⟨2020, 1, 10⟩ } = ja ∧
    inkraftNachErlass { muster with inkraft := some ⟨2020, 1, 9⟩ } = nein ∧
    inkraftNachErlass { muster with erlassen := none } = offen ∧ inkraftNachErlass { muster with inkraft := none } = offen := by decide +kernel

/-- Gegenprobe (Stufe im Titel): gleiche Stufe `ja`, andere Stufe `nein`; ohne Stufe im Titel oder ohne Verleihung `offen`. Eine Verleihung mit anderer Stufe unter mehreren macht den Satz `nein`. -/
theorem stufe_titel_gegenproben :
    stufeWieTitel muster = ja ∧ stufeWieTitel { muster with titelStufe := some .stadt } = nein ∧
    stufeWieTitel { muster with titelStufe := none } = offen ∧ stufeWieTitel { muster with verleihungen := [] } = offen ∧
    stufeWieTitel { muster with verleihungen := [musterVerleihung, { musterVerleihung with stufe := .stadt }] } = nein := by decide +kernel

/-- Gegenprobe (Gemeinde im Titel): gleicher Name `ja`, anderer `nein` (auch nur anders geschrieben); ohne Gemeinde im Titel oder mit mehr als einer Verleihung `offen`. -/
theorem gemeinde_titel_gegenproben :
    gemeindeImTitel muster = ja ∧ gemeindeImTitel { muster with titelGemeinde := some "Musterdorf am See" } = nein ∧
    gemeindeImTitel { muster with titelGemeinde := some "Musterdorf " } = nein ∧
    gemeindeImTitel { muster with titelGemeinde := none } = offen ∧
    gemeindeImTitel { muster with verleihungen := [musterVerleihung, { musterVerleihung with gemeinde := "Anderswo" }] } = offen ∧
    gemeindeImTitel { muster with verleihungen := [] } = offen := by decide +kernel

/-! ## Gegenproben: Verleihungen im Bestand -/

/-- Gegenprobe (eine echte Verleihung je Gemeinde und Stufe): Das Muster allein `ja`; ein zweiter Rechtsakt desselben Landes mit derselben Gemeinde und Stufe: beide `nein`; mit der anderen Stufe, einem anderen Namen oder einem anderen Land: `ja`; ohne Verleihung `offen`.
Eine Weiterverleihung (`weiter`) zählt nicht als zweite Verleihung (das Muster bleibt `ja`), und ein Rechtsakt, der nur weiterverleiht, ist `offen`. Die Lesart macht zwei verschieden geschriebene Namen zu einem: dann `nein`, ohne Lesart `ja`. -/
theorem einzige_gegenproben :
    let z := mitNummer "2" muster
    let w := { z with verleihungen := [{ musterVerleihung with weiter := true }] }
    let les := { z with lesarten := [("Musterdorf-RIS", "Musterdorf")], verleihungen := [{ musterVerleihung with gemeinde := "Musterdorf-RIS" }] }
    einzigeVerleihung [muster] muster = ja ∧ einzigeVerleihung [muster, z] muster = nein ∧ einzigeVerleihung [muster, z] z = nein ∧
    einzigeVerleihung [muster, { z with verleihungen := [{ musterVerleihung with stufe := .stadt }] }] muster = ja ∧
    einzigeVerleihung [muster, { z with verleihungen := [{ musterVerleihung with gemeinde := "Anderswo" }] }] muster = ja ∧
    einzigeVerleihung [muster, { z with land := .tirol }] muster = ja ∧
    einzigeVerleihung [muster] { muster with verleihungen := [] } = offen ∧
    einzigeVerleihung [muster, w] muster = ja ∧ einzigeVerleihung [muster, w] w = offen ∧ einzigeVerleihung [w, mitNummer "3" w] w = offen ∧
    einzigeVerleihung [muster, les] muster = nein ∧ einzigeVerleihung [muster, les] les = nein ∧
    einzigeVerleihung [muster, { les with lesarten := [] }] muster = ja ∧ einzigeVerleihung [muster, { les with lesarten := [] }] { les with lesarten := [] } = ja := by decide +kernel

/-- Gegenprobe (Weiterverleihung und andere Verleihung): Eine Weiterverleihung allein `ja`; mit einer anderen Verleihung derselben Gemeinde und Stufe im selben Land (vorher oder nachher, auch einer zweiten Weiterverleihung) `nein`; mit einer anderen Stufe, einem anderen Namen oder
einem anderen Land `ja`; ein Rechtsakt ohne Weiterverleihung `offen`. Die Lesart gilt auch hier. -/
theorem weiterverleihung_sonst_gegenproben :
    let w := { mitNummer "2" muster with verleihungen := [{ musterVerleihung with weiter := true }] }
    weiterverleihungSonst [w] w = ja ∧ weiterverleihungSonst [muster, w] w = nein ∧ weiterverleihungSonst [w, mitNummer "3" w] w = nein ∧
    weiterverleihungSonst [w, { mitNummer "3" muster with verleihungen := [stadtVerleihung "Stadtgemeinde"] }] w = ja ∧
    weiterverleihungSonst [w, { mitNummer "3" muster with verleihungen := [{ musterVerleihung with gemeinde := "Anderswo" }] }] w = ja ∧
    weiterverleihungSonst [w, { mitNummer "3" muster with land := .tirol }] w = ja ∧
    weiterverleihungSonst [muster] muster = offen ∧
    weiterverleihungSonst [{ mitNummer "3" muster with lesarten := [("Musterdorf-RIS", "Musterdorf")], verleihungen := [{ musterVerleihung with gemeinde := "Musterdorf-RIS" }] }, w] w = nein ∧
    weiterverleihungSonst [w, { mitNummer "3" muster with lesarten := [("Musterdorf-RIS", "Musterdorf")], verleihungen := [{ musterVerleihung with gemeinde := "Musterdorf-RIS" }] }] w = nein := by decide +kernel

/-- Gegenprobe (Stadt nach Markt): Eine Stadt, die schon Marktgemeinde ist (`vorher = some .markt`) und deren Markterhebung (gleiches Land, gleicher Name nach der Lesart, nicht später erlassen) im Bestand ist: `ja`; ohne diese `offen` (nie `nein`: die Markterhebung kann vor dem Bestand
liegen); die Markterhebung am selben Tag `ja`, einen Tag später, in einem anderen Land oder unter einem anderen Namen `offen`; eine Stadt ohne ‚vorher‘ oder ohne Tag der Erlassung `offen`. Mit der Lesart (gedruckter Name) findet die Prüfung die Markterhebung unter dem anderen Namen des RIS. -/
theorem stadt_nach_markt_gegenproben :
    let stadt := { mitNummer "2" muster with erlassen := some ⟨2021, 1, 10⟩, verleihungen := [{ musterVerleihung with stufe := .stadt, bezeichnung := "Stadtgemeinde", vorher := some .markt }] }
    stadtNachMarkt [muster, stadt] stadt = ja ∧ stadtNachMarkt [stadt] stadt = offen ∧
    stadtNachMarkt [{ muster with erlassen := some ⟨2021, 1, 10⟩ }, stadt] stadt = ja ∧
    stadtNachMarkt [{ muster with erlassen := some ⟨2021, 1, 11⟩ }, stadt] stadt = offen ∧
    stadtNachMarkt [{ muster with land := .tirol }, stadt] stadt = offen ∧
    stadtNachMarkt [{ muster with verleihungen := [{ musterVerleihung with gemeinde := "Anderswo" }] }, stadt] stadt = offen ∧
    stadtNachMarkt [muster, { stadt with verleihungen := [stadtVerleihung "Stadtgemeinde"] }] { stadt with verleihungen := [stadtVerleihung "Stadtgemeinde"] } = offen ∧
    stadtNachMarkt [muster, { stadt with erlassen := none }] { stadt with erlassen := none } = offen ∧
    stadtNachMarkt [muster] muster = offen ∧
    stadtNachMarkt [{ muster with erlassen := none }, stadt] stadt = offen ∧
    -- Lesart: der Markt heißt im RIS anders als im gedruckten Landesgesetzblatt
    (let m := { muster with lesarten := [("Musterdorf-RIS", "Musterdorf")], verleihungen := [{ musterVerleihung with gemeinde := "Musterdorf-RIS" }] }
     stadtNachMarkt [m, stadt] stadt = ja ∧ stadtNachMarkt [{ m with lesarten := [] }, stadt] stadt = offen) ∧
    -- zwei Städte in einem Rechtsakt: nur die erste (zweite) hat ihre Markterhebung im Bestand: `offen`
    (let zwei := fun (v w : Verleihung) => { stadt with verleihungen := [v, w] }
     let a : Verleihung := { musterVerleihung with stufe := .stadt, bezeichnung := "Stadtgemeinde", vorher := some .markt }
     let b : Verleihung := { a with gemeinde := "Anderdorf" }
     stadtNachMarkt [muster, zwei a b] (zwei a b) = offen ∧ stadtNachMarkt [muster, zwei b a] (zwei b a) = offen ∧
     stadtNachMarkt [muster, { muster with verleihungen := [{ musterVerleihung with gemeinde := "Anderdorf" }] }, zwei a b] (zwei a b) = ja) ∧
    -- nie `nein` (Daten)
    (daten.all fun x => stadtNachMarkt daten x != nein) = true := by decide +kernel

end AustrianLawLean.Gruppen.MarktStadt
