import AustrianLawLean.Gruppen.GemeindewappenDaten

/-!
# Gruppe ‚Gemeindewappen und Gemeindefarben in Niederösterreich‘: Sätze über die 333 Kundmachungen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/Gemeindewappen.lean` gegen die 333 Kundmachungen in `GemeindewappenDaten.lean` (Niederösterreich: der Bestand des konsolidierten Landesrechts im RIS,
keine vollständige Liste der Wappenverleihungen im Land, siehe Kopf von `Gemeindewappen.lean`). Die Belege (die drei Fassungen von § 4 der NÖ Gemeindeordnung 1973 mit Dokumentnummern des RIS) stehen im Kopf von `Gemeindewappen.lean`;
jede Kundmachung wird gegen die Fassung geprüft, die am Tag ihres Bescheids galt (der Eingang der Kundmachung gegen die am Tag der Kundmachung).

Die Gegenproben (`muster`, eine erfundene Kundmachung, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert (außer den zwei Rechtssätzen, die kein `nein` kennen) und dass sie an jeder Grenze einer Fassung umspringt. Bei jedem Satz steht, ob er ein
**Rechtssatz** (Prüfung der Gestalt der Kundmachung an der Norm; `nein` wäre ein Verstoß, ein Kandidat), ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**).

## Befunde

* **Das RIS führt § 4 der Gemeindeordnung in Fassungen erst ab 25. 10. 2007.** Davor liegen 316 der 333 Kundmachungen (Bescheid vor diesem Tag oder, bei Drasenhofen, ohne Tag des Bescheids): für sie sind die Rechtssätze (`wappenOrgan`, `farbenGenehmigt`) und der Hinweis `eingangPasst` `offen`, **nicht `nein`**:
  für den Tag steht im RIS keine Fassung, das Schweigen ist kein Verstoß. Bei den übrigen 17 (zwölf mit Bescheid 2008 bis 2014, Raasdorf 2017, Weiden an der March 2019 und die drei Verleihungen 2021, 2023 und 2025) sind alle drei `ja`: Der Wortlaut nennt die Landesregierung (und den Gemeinderat), und der Eingang nennt für
  Wappen, Farben und Kundmachung den Absatz, den die Fassung am jeweiligen Tag hat.
* **Die Rechtssätze sagen wenig.** Sie prüfen, ob der Wortlaut die Landesregierung nennt; alle 333 sind Kundmachungen **der** Landesregierung, und ein `nein` kommt nicht vor (kein Verstoß durch Schweigen). Ob der Gemeinderat die Verleihung beantragt hat, steht in keiner Kundmachung.
* **Je Gemeinde eine Kundmachung:** Keine Gemeinde hat im Bestand zwei Kundmachungen (333 verschiedene Gemeinden), keine zwei Kundmachungen betreffen dieselbe heutige Gemeinde. Die Hinweise `wappenGeltend` und `farbenGeltend` sind im Bestand deshalb **leer erfüllt** und stehen nur als Gegenproben (die Prüfung wird bei mehreren
  Kundmachungen einer Gemeinde gezeigt). Dafür der Hinweis `fruehereVorhanden`: Rabenstein an der Pielach nennt ein Wappen vom 14. 4. 1982, dessen Kundmachung nicht im Bestand steht (Lücke).
* **Gemeindeliste:** Von den 333 Gemeinden gibt es 323 heute (unter diesem Namen oder in einer belegten anderen Schreibweise), zwei wurden umbenannt und die Umbenennung ist im RIS kundgemacht (Weißenkirchen an der Perschling, LGBl. Nr. 108/2015; Neudorf bei Staatz, LGBl. Nr. 33/2019; beide nach dem Bescheid des Wappens, `ja`);
  acht sind nicht eindeutig zuzuordnen (`offen`, nie geraten).
* **Tag der Kundmachung:** 332 von 333 haben einen (Ausgabetag laut RIS: 327 aus der Abschrift des Landesgesetzblatts ‚LgblNO‘ mit Stücknummer, 5 aus ‚LgblAuth‘); nur Gablitz (LGBl. 1210/45-0) nicht (im RIS nicht geführt). Bei 330 liegt der Ausgabetag nicht vor dem Bescheid, bei einer
  (Schwarzenbach) davor; bei 330 ist das Inkrafttreten im RIS der Tag nach dem Ausgabetag, bei zweien nicht (Schwarzenbach, Prellenkirchen). Das sind Auffälligkeiten des RIS oder des Landesgesetzblatts (Kandidaten, am gedruckten Stück nicht geprüft), keine Rechtssätze.
* **Auffälligkeiten (Hinweise, keine Verstöße):** Bei 19 Kundmachungen schreibt der Wortlaut den Namen der Gemeinde anders als der Kurztitel des RIS (Abkürzung, Bindestrich, ‚ß‘ und ‚ss‘, ‚/‘ statt ‚an der‘; im Fall ‚Priglitz‘ steht im Wortlaut ‚Prigglitz‘).
  Bei zwei (Hennersdorf, Rabenstein an der Pielach) nennt der Langtitel ‚Bildung‘ beziehungsweise ‚Änderung‘ des Wappens, der Wortlaut ‚verliehen‘. Bei Mitterndorf an der Fischa liegt der Tag im Langtitel (3. 11. 1981) vor dem Tag des Bescheids (9. 11. 1981).

## Nicht modelliert

* Der Inhalt des Wappens und die Voraussetzungen der Verleihung: siehe `Gemeindewappen.lean`.
* Das Recht vor dem 25. 10. 2007: nicht im RIS, die Rechtssätze sind dort `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 333 Kundmachungen der Gemeindewappen und Gemeindefarben in Niederösterreich, Organ, Farben, Eingang (Wappen, Farben, Kundmachung), früheres Wappen und Gemeindeliste als Sätze über die ganze Liste, nach Fassungen von § 4 NÖ Gemeindeordnung 1973 | `wappen_organ_daten`, `farben_genehmigt_daten`, `eingang_passt_daten`, `fruehere_vorhanden_daten`, `gemeinde_besteht_daten`

namespace AustrianLawLean.Gruppen.Gemeindewappen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gemeinden (nach dem Kurztitel) der Kundmachungen, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def orte (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : List String :=
  (l.filter fun a => p a == w).map (·.ort)

/- Der Vergleich jedes Paars von Zeichenketten (List.eraseDups) ist im Kernel bei 333 Kundmachungen zu teuer; Zahlen (`zahl`) vergleichen sich dort billig. -/

/-- In eine aufsteigend geordnete Liste von Zahlen einfügen. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: einfuegen x ys

/-- Zahlen aufsteigend ordnen (Einfügen). -/
def ordne : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegen x (ordne xs)

/-- Keine Zeichenkette kommt in der Liste zweimal vor (geordnet nach `zahl`, dann benachbarte Zahlen verschieden). -/
def ohneDoppelte (l : List String) : Bool :=
  let s := ordne (l.map zahl)
  (s.zip s.tail).all fun p => p.1 != p.2

/-- Die Fassungen schließen lückenlos aneinander an (jede beginnt am Folgetag der vorigen) und die letzte ist noch in Kraft. -/
def lueckenlos (fs : List Fassung) : Bool :=
  (fs.zip fs.tail).all (fun p => p.1.bis.map Datum.folgetag == some p.2.von) && fs.getLast?.all (·.bis.isNone)

/-- Die Dokumentnummer der Fassung von § 4, die am Tag `y`-`m`-`t` galt. -/
def fdok (y m t : Nat) : Option String := (fassungAm ⟨y, m, t⟩).map (·.dok)

/-- Die Kundmachung des Musters (erfunden, nicht aus dem RIS): Bescheid der Landesregierung vom 31. 7. 2017 (Wappen verliehen nach § 4 Abs 1, Farben genehmigt nach § 4 Abs 2 der Gemeindeordnung 1973), kundgemacht am 17. 8. 2017 im Landesgesetzblatt, in Kraft am 18. 8. 2017. -/
def muster : Kundmachung :=
  { titel := "Wappen Gemeindefarben Musterdorf", titelVor := "Wappen Gemeindefarben ", ort := "Musterdorf", ortNr := zahl "Musterdorf", gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1"], fundstelle := some (.nummer 1 2017), titelTag := none, bescheid := some ⟨2017, 7, 31⟩, organ := true,
    kundmachung := some ⟨2017, 8, 17⟩, kundmachungBeleg := some "Muster", stueck := none, inkraft := some ⟨2017, 8, 18⟩, gemeinde := "Musterdorf", gemeindeTitel := some "Musterdorf", bezeichnung := some .gemeinde, bezirk := none,
    gemeindeStatus := .heute, umbenennung := none, wappenAkt := some .verliehen, titelAkt := some .verliehen, wappenEingang := some ⟨some .noe1973, some 1, false⟩, beschreibung := some "Muster.", farbenAkt := some .genehmigt,
    farbenEingang := some ⟨some .noe1973, some 2, false⟩, farben := some "Blau-Gelb", farbenGemeinderat := true, kundEingang := some ⟨some .noe1973, some 1, false⟩, zusatz := none, fruehererBescheid := none }

/-- Die Kundmachung der Gemeinde `n` (nach dem Kurztitel) in den Daten (`muster`, wo es keine gibt). -/
def von (n : String) : Kundmachung := (daten.find? (·.ort == n)).getD muster

/-- Das Muster mit einem anderen Tag des Bescheids. -/
def amTag (y m t : Nat) : Kundmachung := { muster with bescheid := some ⟨y, m, t⟩ }

/-- Das Muster als weitere Kundmachung einer anderen Gesetzesnummer (für Listen). -/
def zweite (a : Kundmachung) : Kundmachung := { a with gesetzesnummer := "2" }

/-! ## Die Norm in ihren Fassungen -/

/-- **Konsistenz (Fassungen, kein Rechtssatz):** Die drei Fassungen von § 4 der NÖ Gemeindeordnung 1973, die das RIS führt (die Stufen 1000-13 bis 1000-23 des Landesgesetzblatts, `LNO40001669` und `LNO40015490`), schließen lückenlos aneinander an; die letzte ist noch in Kraft. Die Absätze der Aussagen:
Bis 19. 8. 2015 Wappen in Abs 1, Kundmachung in Abs 2, Farben in Abs 4; ab 20. 8. 2015 Wappen und Kundmachung in Abs 1, Farben in Abs 2 (im Kopf von `Gemeindewappen.lean` zitiert). -/
theorem fassungen_lueckenlos :
    lueckenlos fassungen = true ∧ fassungen.length = 3 ∧
    (fassungen.map fun f => (f.absatzWappen, f.absatzKundmachung, f.absatzFarben)) = [(1, 2, 4), (1, 2, 4), (1, 1, 2)] := by decide +kernel

/-- Gegenprobe (Grenzen der Fassungen): Am 24. 10. 2007 steht keine Fassung im RIS (`none`), am 25. 10. 2007 beginnt die erste (Stufe 1000-13), sie gilt am 31. 12. 2014; am 1. 1. 2015 beginnt die zweite, am 19. 8. 2015 gilt sie noch, am 20. 8. 2015 beginnt die dritte, sie gilt auch am letzten Tag des Bestands und nach ihm. -/
theorem fassung_grenzen :
    fdok 1900 1 1 = none ∧ fdok 2007 10 24 = none ∧ fdok 2007 10 25 = some "LRNI_2007084" ∧ fdok 2014 12 31 = some "LRNI_2007084" ∧ fdok 2015 1 1 = some "LNO40001669" ∧ fdok 2015 8 19 = some "LNO40001669" ∧
    fdok 2015 8 20 = some "LNO40015490" ∧ fdok 2026 12 18 = some "LNO40015490" ∧ fdok 2100 1 1 = some "LNO40015490" := by decide +kernel

/-! ## Der Bestand (Konsistenz, keine Rechtssätze) -/

/-- **Konsistenz (Bestand, kein Rechtssatz):** Gesetzesnummer und Dokumentnummer des Kopfs kommen nicht doppelt vor, die Dokumentnummern der Bestimmungen nicht doppelt je Kundmachung.
Regressionsschutz des Erzeugers, keine Aussage über das Recht. -/
theorem nummern_eindeutig :
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ daten.all (fun a => ohneDoppelte a.bestimmungen) = true := by decide +kernel

/-- **Konsistenz (Bestand, kein Rechtssatz):** Keine Gemeinde (nach dem Kurztitel) kommt zweimal vor: Der Bestand hat für jede Gemeinde genau eine Kundmachung (333). Daraus folgt, dass die Hinweise `wappenGeltend` und `farbenGeltend` im Bestand leer erfüllt sind.
Regressionsschutz des Erzeugers. -/
theorem gemeinden_eindeutig :
    ohneDoppelte (daten.map (·.ort)) = true ∧ daten.length = 333 := by decide +kernel

/-- **Konsistenz (Bestand, kein Rechtssatz):** Jede Kundmachung nennt eine Gemeinde, das Wort ‚Landesregierung‘ im Wortlaut und Beschreibung oder Farben (der Parser hat sie gelesen); die Beschreibung fehlt nur bei Aspang-Markt (nur Gemeindefarben genehmigt), die Farben nur bei Mistelbach und
Reichenau an der Rax (nur das Wappen verliehen); `ort`, `ortNr` und `titelVor` sind aus dem Kurztitel abgeleitet (`ortNr = zahl ort`, `titel = titelVor ++ ort`). Regressionsschutz des Erzeugers. -/
theorem bestand_vollstaendig :
    daten.all (fun a => a.gemeinde != "" && (a.beschreibung.isSome || a.farben.isSome) && a.organ) = true ∧
    daten.all (fun a => a.ortNr == zahl a.ort && a.titel.toList == a.titelVor.toList ++ a.ort.toList) = true ∧
    (daten.filter fun a => a.beschreibung.isNone).map (·.ort) = ["Aspang-Markt"] ∧
    (daten.filter fun a => a.farben.isNone).map (·.ort) = ["Mistelbach", "Reichenau an der Rax"] := by decide +kernel

/-- Gegenprobe (Doppelte): Die Prüfung auf Doppelte erkennt eine wiederholte Zeichenkette an jeder Stelle der Liste und lässt Listen ohne Doppelte, die leere und die mit einem Element zu. -/
theorem ohne_doppelte_gegenproben :
    ohneDoppelte [] = true ∧ ohneDoppelte ["a"] = true ∧ ohneDoppelte ["a", "b", "c"] = true ∧ ohneDoppelte ["a", "a"] = false ∧ ohneDoppelte ["a", "b", "a"] = false ∧
    ohneDoppelte ["b", "a", "c", "c"] = false ∧ ohneDoppelte ["ab", "ba"] = true ∧ ohneDoppelte ["Groß", "Gross"] = true := by decide +kernel

/-- **Konsistenz (Tag der Kundmachung, kein Rechtssatz):** 332 von 333 Kundmachungen haben einen Tag der Kundmachung (der Ausgabetag laut RIS) mit Beleg: 327 die Loseblatt-Kundmachungen aus der Abschrift des Landesgesetzblatts (‚RIS (LgblNO)‘, mit Stücknummer), fünf die Nummern ab 2017
(Raasdorf, Weiden an der March, Hohenruppersdorf, Groß-Enzersdorf, Glinzendorf; ‚RIS (LgblAuth)‘, ohne Stücknummer); nur Gablitz hat keinen (das RIS führt LGBl. 1210/45-0 im Altbestand nicht), und nie das Inkrafttreten im RIS an dessen Stelle. Eichgraben: Ausgabetag 15. 9. 1972, Stück 63. -/
theorem kundmachung_daten :
    (daten.filter fun a => a.kundmachung.isSome != a.kundmachungBeleg.isSome).length = 0 ∧ (daten.filter (·.kundmachung.isNone)).map (·.ort) = ["Gablitz"] ∧
    (daten.filter fun a => a.kundmachungBeleg == some "RIS (LgblNO)").length = 327 ∧ (daten.filter fun a => a.stueck.isSome).length = 327 ∧
    (daten.filter fun a => a.kundmachungBeleg == some "RIS (LgblAuth)").map (·.ort) = ["Raasdorf", "Weiden an der March", "Hohenruppersdorf", "Groß-Enzersdorf", "Glinzendorf"] ∧
    (von "Raasdorf").kundmachung = some ⟨2017, 8, 17⟩ ∧ (von "Weiden an der March").kundmachung = some ⟨2019, 7, 9⟩ ∧
    (von "Eichgraben").kundmachung = some ⟨1972, 9, 15⟩ ∧ (von "Eichgraben").stueck = some "63" ∧
    (daten.filter fun a => a.kundmachung.isNone && (match a.fundstelle with | some (.lose _ _ _) => true | _ => false)).length = 1 := by decide +kernel

/-- **Konsistenz (Umbenennungen, kein Rechtssatz):** Zwei Gemeinden hat das Land umbenannt und die Umbenennung kundgemacht: Weißenkirchen an der Perschling (jetzt Perschling, LGBl. Nr. 108/2015, in Kraft 1. 12. 2015) und Neudorf bei Staatz (jetzt Neudorf im Weinviertel, LGBl. Nr. 33/2019,
in Kraft 30. 4. 2019); nur bei diesen zwei Instanzen steht eine Umbenennung, und nur sie haben den Status `umbenannt`. -/
theorem umbenennungen_daten :
    (daten.filter fun a => a.gemeindeStatus == .umbenannt).map (·.ort) = ["Weißenkirchen an der Perschling", "Neudorf bei Staatz"] ∧
    (daten.filter fun a => a.umbenennung.isSome != (a.gemeindeStatus == .umbenannt)).length = 0 ∧
    (von "Weißenkirchen an der Perschling").umbenennung = some ⟨"Perschling", 108, 2015, ⟨2015, 12, 1⟩⟩ ∧
    (von "Neudorf bei Staatz").umbenennung = some ⟨"Neudorf im Weinviertel", 33, 2019, ⟨2019, 4, 30⟩⟩ ∧
    (daten.filter fun a => a.gemeindeStatus == .frueher).length = 0 := by decide +kernel

/-! ## Rechtssätze: Organ und Gemeindefarben -/

/-- **Rechtssatz (Organ der Verleihung, § 4 Abs 1 aller Fassungen):** Wo am Tag des Bescheids eine Fassung im RIS steht (17 Kundmachungen: zwölf mit Bescheid 2008 bis 2014, Raasdorf, Weiden an der March, Hohenruppersdorf, Groß-Enzersdorf, Glinzendorf), nennt der Wortlaut die Landesregierung als Organ der Verleihung: `ja`, keiner verletzt den Satz.
Bei den übrigen 316 liegt der Bescheid vor dem 25. 10. 2007 oder fehlt (Drasenhofen): `offen`, nicht `nein`. Dass die Fassung genau bei diesen 17 steht, folgt aus dem Tag des Bescheids. Der Satz prüft die Gestalt der Kundmachung, nicht die Voraussetzungen der Verleihung, und kennt kein `nein`. -/
theorem wappen_organ_daten :
    zaehle daten wappenOrgan ja = 17 ∧ zaehle daten wappenOrgan nein = 0 ∧ zaehle daten wappenOrgan offen = 316 ∧
    orte daten wappenOrgan ja = ["Ottenthal", "Aderklaa", "Unterstinkenbrunn", "Haugschlag", "Kirnberg an der Mank", "Wildendürnbach", "Reinsberg", "Ladendorf", "Mannsdorf an der Donau", "Untersiebenbrunn", "Parbasdorf",
      "Münichreith-Laimbach", "Raasdorf", "Weiden an der March", "Hohenruppersdorf", "Groß-Enzersdorf", "Glinzendorf"] ∧
    (daten.filter fun a => a.fassung.isSome).map (·.ort) = orte daten wappenOrgan ja ∧
    (daten.filter fun a => a.bescheid.all fun b => Datum.lt b ⟨2007, 10, 25⟩).length = 316 := by decide +kernel

/-- **Rechtssatz (Gemeindefarben, § 4 Abs 4 der Fassungen bis 19. 8. 2015, Abs 2 danach):** Bei den 17 Kundmachungen mit Fassung nennt der Wortlaut die vom Gemeinderat festgesetzten Gemeindefarben als von der Landesregierung genehmigt: `ja`, keiner verletzt den Satz;
bei den übrigen 316 ist er `offen` (keine Fassung am Tag des Bescheids im RIS). Die Wortlaute von 328 Kundmachungen sagen, dass die Farben genehmigt sind (drei leiten sie aus dem Wappen ab, Neumarkt an der Ybbs, Wullersdorf und Pöchlarn: dort sagt die Norm nichts über die Genehmigung, `offen`;
zwei nennen keine Farben, Mistelbach und Reichenau an der Rax). Der Satz prüft die Gestalt der Kundmachung und kennt kein `nein`. -/
theorem farben_genehmigt_daten :
    zaehle daten farbenGenehmigt ja = 17 ∧ zaehle daten farbenGenehmigt nein = 0 ∧ zaehle daten farbenGenehmigt offen = 316 ∧
    orte daten farbenGenehmigt ja = orte daten wappenOrgan ja ∧
    (daten.filter fun a => a.farbenAkt == some .abgeleitet).map (·.ort) = ["Neumarkt an der Ybbs", "Wullersdorf", "Pöchlarn"] ∧
    (daten.filter fun a => a.farbenAkt.isNone).map (·.ort) = ["Mistelbach", "Reichenau an der Rax"] ∧
    (daten.filter fun a => a.farbenAkt == some .genehmigt).length = 328 := by decide +kernel

/-! ## Hinweise: Eingang, früheres Wappen, Gemeindeliste, Titel -/

/-- **Hinweis (Absatz im Eingang):** Bei den 17 Kundmachungen mit Fassung nennt der Eingang für Wappen, Farben und (soweit genannt) Kundmachung jeweils den Absatz, den die Fassung am Tag des Bescheids beziehungsweise der Kundmachung hat: `ja`; kein Eingang nennt einen anderen (`nein` keiner).
Bei den übrigen 316 ist der Satz `offen` (keine Fassung im RIS). Die Absatzzahlen der Eingänge ändern sich mit der Fassung (Farben bis 19. 8. 2015 Abs 4, danach Abs 2; Kundmachung bis 19. 8. 2015 Abs 2, danach Abs 1); das zeigt die Gegenprobe `eingang_gegenproben`. -/
theorem eingang_passt_daten :
    zaehle daten eingangPasst ja = 17 ∧ zaehle daten eingangPasst nein = 0 ∧ zaehle daten eingangPasst offen = 316 ∧
    orte daten eingangPasst ja = orte daten wappenOrgan ja := by decide +kernel

/-- **Hinweis (früheres Wappen im Bestand):** Eine Kundmachung nennt ein früheres Wappen der Gemeinde: Rabenstein an der Pielach (‚das mit Bescheid vom 14. April 1982 verliehene Gemeindewappen‘, das verbessert wird); diese Kundmachung des Wappens von 1982 steht nicht im Bestand (`nein`, eine Lücke).
Bei den übrigen 332 ist kein früheres Wappen genannt (`offen`). -/
theorem fruehere_vorhanden_daten :
    zaehle daten (fruehereVorhanden daten) ja = 0 ∧ zaehle daten (fruehereVorhanden daten) nein = 1 ∧ zaehle daten (fruehereVorhanden daten) offen = 332 ∧
    orte daten (fruehereVorhanden daten) nein = ["Rabenstein an der Pielach"] ∧
    (von "Rabenstein an der Pielach").fruehererBescheid = some ⟨1982, 4, 14⟩ := by decide +kernel

/-- **Hinweis (Gemeinde in der Gemeindeliste):** 325 Gemeinden gibt es heute (Statistik Austria, Stand 1. 1. 2026, unter diesem Namen oder in einer belegten anderen Schreibweise) oder unter einem neuen Namen, den das Land kundgemacht hat und der nach dem Bescheid gilt (Perschling, Neudorf im Weinviertel):
`ja`; keine steht nur in einem früheren Stand (`nein` keine). Acht sind nicht eindeutig zugeordnet (`offen`, nie geraten): Irnfritz, Grünau, Rossatz und Zeiselmauer (nur eine Ortschaft dieses Namens im Bezirk des Wortlauts), Erlach (vermutlich Bad Erlach), Gartenbrunn, Stratzing-Droß und Etsdorf-Haitzendorf. -/
theorem gemeinde_besteht_daten :
    zaehle daten gemeindeBesteht ja = 325 ∧ zaehle daten gemeindeBesteht nein = 0 ∧ zaehle daten gemeindeBesteht offen = 8 ∧
    orte daten gemeindeBesteht offen = ["Irnfritz", "Grünau", "Gartenbrunn", "Stratzing-Droß", "Rossatz", "Zeiselmauer", "Erlach", "Etsdorf-Haitzendorf"] := by decide +kernel

/-- **Hinweis (Gemeinde im Titel):** Bei 19 Kundmachungen schreibt der Wortlaut den Namen der Gemeinde anders als der Kurztitel oder der Langtitel des RIS (`nein`, auffällig, kein Verstoß); bei 314 stimmen sie überein. Ein Teil davon sind Schreibweisen
(‚Groß-Schweinbarth‘ und ‚Großschweinbarth‘, ‚ß‘ und ‚ss‘, ‚/‘ und ‚an der‘, ‚a. d.‘), ein Teil Schreibfehler im RIS (Bericht); am gedruckten Landesgesetzblatt geprüft ist keiner. -/
theorem gemeinde_im_titel_daten :
    zaehle daten gemeindeImTitel ja = 314 ∧ zaehle daten gemeindeImTitel nein = 19 ∧ zaehle daten gemeindeImTitel offen = 0 ∧
    orte daten gemeindeImTitel nein = ["Groß-Schweinbarth", "Neustadtl an der Donau", "Furth an der Triesting", "Pertenschlag-Melon Altmelon", "St. Margarethen an der Sierning", "Trautmannsdorf an der Leitha",
      "Schwadorf an der Fischa", "Weissenbach an der Triesting", "Pfaffenschlag bei Waidhofen an der Thaya", "Weißenkirchen an der Perschling", "St. Martin-Karlsbach", "Groß-Gerungs",
      "Altenmarkt an der Triesting", "Gerasdorf", "Schwarzenbach/Pielach", "Kirchschlag/Bucklige Welt", "Priglitz", "Mitterbach/Erlaufsee", "Ellend"] := by decide +kernel

/-- **Hinweis (Art des Wappenakts):** Bei 329 Kundmachungen nennen Langtitel und Wortlaut dieselbe Art des Wappenakts (`ja`); bei zwei nicht: Hennersdorf (Langtitel ‚Bildung‘ des Wappens, Wortlaut ‚verliehen‘) und Rabenstein an der Pielach
(Langtitel ‚Änderung‘, Wortlaut ‚verliehen‘, mit einem Absatz, dass das Wappen von 1982 verbessert wird); bei zweien fehlt eine der beiden Angaben (Aspang-Markt: nur Farben, und Aspangberg-St. Peter: der Langtitel nennt keine Art), `offen`. Kein Verstoß. -/
theorem akt_wie_titel_daten :
    zaehle daten aktWieTitel ja = 329 ∧ zaehle daten aktWieTitel nein = 2 ∧ zaehle daten aktWieTitel offen = 2 ∧
    orte daten aktWieTitel nein = ["Hennersdorf", "Rabenstein an der Pielach"] ∧ orte daten aktWieTitel offen = ["Aspang-Markt", "Aspangberg-St. Peter"] := by decide +kernel

/-! ## Konsistenz des Bestands: Tage (keine Rechtssätze) -/

/-- **Konsistenz (Tag im Langtitel; kein Rechtssatz):** Der Tag im Langtitel liegt bei 151 Kundmachungen nicht vor dem Tag des Bescheids (`ja`); bei einer davor: Mitterndorf an der Fischa (Langtitel 3. 11. 1981, Bescheid 9. 11. 1981; derselbe Widerspruch steht in der Abschrift des Landesgesetzblatts im RIS, also im Landesgesetzblatt).
181 haben keinen Tag im Langtitel oder keinen im Wortlaut (`offen`). -/
theorem bescheid_vor_titel_tag_daten :
    zaehle daten bescheidVorTitelTag ja = 151 ∧ zaehle daten bescheidVorTitelTag nein = 1 ∧ zaehle daten bescheidVorTitelTag offen = 181 ∧
    orte daten bescheidVorTitelTag nein = ["Mitterndorf an der Fischa"] ∧
    (von "Mitterndorf an der Fischa").titelTag = some ⟨1981, 11, 3⟩ ∧ (von "Mitterndorf an der Fischa").bescheid = some ⟨1981, 11, 9⟩ := by decide +kernel

/-- **Konsistenz (Inkrafttreten; kein Rechtssatz):** Bei 332 Kundmachungen liegt das Inkrafttreten im RIS nicht vor dem Tag des Bescheids (`ja`), bei keiner davor; bei Drasenhofen fehlt der Tag des Bescheids (`offen`). -/
theorem inkraft_nach_bescheid_daten :
    zaehle daten inkraftNachBescheid ja = 332 ∧ zaehle daten inkraftNachBescheid nein = 0 ∧ zaehle daten inkraftNachBescheid offen = 1 := by decide +kernel

/-- **Konsistenz (Kundmachung nach Bescheid; kein Rechtssatz):** Bei 330 Kundmachungen liegt der Ausgabetag nicht vor dem Tag des Bescheids (`ja`); bei einer davor: Schwarzenbach (Ausgabe 31. 3. 1988, Bescheid 11. 4. 1988; ein Kandidat für einen Fehler im RIS oder im Landesgesetzblatt, am Original nicht geprüft);
bei zweien fehlt ein Tag (Drasenhofen: kein Bescheid im Wortlaut, Gablitz: kein Ausgabetag im RIS), `offen`. -/
theorem bescheid_vor_kundmachung_daten :
    zaehle daten bescheidVorKundmachung ja = 330 ∧ zaehle daten bescheidVorKundmachung nein = 1 ∧ zaehle daten bescheidVorKundmachung offen = 2 ∧
    orte daten bescheidVorKundmachung nein = ["Schwarzenbach"] ∧ orte daten bescheidVorKundmachung offen = ["Drasenhofen", "Gablitz"] ∧
    (von "Schwarzenbach").bescheid = some ⟨1988, 4, 11⟩ ∧ (von "Schwarzenbach").kundmachung = some ⟨1988, 3, 31⟩ := by decide +kernel

/-- **Konsistenz (Inkrafttreten nach der Kundmachung; kein Rechtssatz):** Bei 330 Kundmachungen ist das Inkrafttreten im RIS der Tag nach dem Ausgabetag (`ja`); bei zweien nicht: Schwarzenbach (Ausgabe 31. 3. 1988, Inkrafttreten im RIS 26. 5. 1988; siehe `bescheid_vor_kundmachung_daten`) und
Prellenkirchen (Ausgabe 8. 10. 1981, Inkrafttreten im RIS 11. 8. 1981, also vor der Ausgabe; ein Kandidat für einen Fehler im RIS), `nein`; bei Gablitz fehlt der Ausgabetag (`offen`). Der Satz beschreibt, wie das RIS die Kundmachungen führt, nicht eine Norm. -/
theorem inkraft_folgetag_daten :
    zaehle daten inkraftFolgetag ja = 330 ∧ zaehle daten inkraftFolgetag nein = 2 ∧ zaehle daten inkraftFolgetag offen = 1 ∧
    orte daten inkraftFolgetag nein = ["Prellenkirchen", "Schwarzenbach"] ∧ orte daten inkraftFolgetag offen = ["Gablitz"] ∧
    (von "Prellenkirchen").kundmachung = some ⟨1981, 10, 8⟩ ∧ (von "Prellenkirchen").inkraft = some ⟨1981, 8, 11⟩ := by decide +kernel

/-! ## Gegenproben -/

/-- Gegenprobe (Organ): Das Muster ist `ja`. Nennt der Wortlaut die Landesregierung nicht: `offen` (Schweigen ist kein Verstoß, kein `nein`). Am 24. 10. 2007 (keine Fassung) und ohne Tag des Bescheids `offen`, am 25. 10. 2007, am 31. 12. 2014, am 1. 1. 2015 und am 19. und 20. 8. 2015 `ja`;
ein bestätigtes, gebessertes oder fehlendes Wappen ist `offen` (die Norm nennt nur die Verleihung). -/
theorem wappen_organ_gegenproben :
    wappenOrgan muster = ja ∧ wappenOrgan { muster with organ := false } = offen ∧
    wappenOrgan (amTag 2007 10 24) = offen ∧ wappenOrgan (amTag 2007 10 25) = ja ∧ wappenOrgan (amTag 2014 12 31) = ja ∧ wappenOrgan (amTag 2015 1 1) = ja ∧ wappenOrgan (amTag 2015 8 19) = ja ∧ wappenOrgan (amTag 2015 8 20) = ja ∧
    wappenOrgan { muster with bescheid := none } = offen ∧ wappenOrgan { muster with wappenAkt := some .bestaetigt } = offen ∧
    wappenOrgan { muster with wappenAkt := some .bestaetigtGebessert } = offen ∧ wappenOrgan { muster with wappenAkt := none } = offen ∧
    wappenOrgan { (amTag 2007 10 24) with organ := false } = offen := by decide +kernel

/-- Gegenprobe (Gemeindefarben): Das Muster ist `ja`. Nennt der Wortlaut die Landesregierung oder den Gemeinderat nicht, ist er still: `offen` (Schweigen ist kein Verstoß, kein `nein`). Abgeleitete oder fehlende Farben, kein Tag des Bescheids und der 24. 10. 2007 sind `offen`;
am 25. 10. 2007, am 31. 12. 2014 und am 1. 1. 2015 ist es `ja`. -/
theorem farben_genehmigt_gegenproben :
    farbenGenehmigt muster = ja ∧ farbenGenehmigt { muster with organ := false } = offen ∧ farbenGenehmigt { muster with farbenGemeinderat := false } = offen ∧
    farbenGenehmigt { muster with organ := false, farbenGemeinderat := false } = offen ∧
    farbenGenehmigt { muster with farbenAkt := some .abgeleitet } = offen ∧ farbenGenehmigt { muster with farbenAkt := none } = offen ∧
    farbenGenehmigt { muster with bescheid := none } = offen ∧ farbenGenehmigt (amTag 2007 10 24) = offen ∧ farbenGenehmigt (amTag 2007 10 25) = ja ∧
    farbenGenehmigt (amTag 2014 12 31) = ja ∧ farbenGenehmigt (amTag 2015 1 1) = ja ∧
    farbenGenehmigt { (amTag 2007 10 24) with organ := false } = offen := by decide +kernel

/-- Gegenprobe (Eingang): Das Muster (Wappen Abs 1, Farben Abs 2, Kundmachung Abs 1; Fassung ab 20. 8. 2015) ist `ja`. Ein anderer Absatz für das Wappen, die Farben oder die Kundmachung ist `nein`; bis 19. 8. 2015 gilt für die Farben Abs 4 (Abs 2 dann `nein`, Abs 4 `ja`) und für die Kundmachung Abs 2
(am Tag der Kundmachung, nicht des Bescheids), ab 20. 8. 2015 für die Farben Abs 2 und die Kundmachung Abs 1; ein `nein` genügt für `nein`. `ja` ist es nur, wenn **jeder genannte** Absatz stimmt: Der Eingang auf die Gemeindeordnung 1965, ohne Ordnung (ohne die des ersten Satzes) oder ohne Fassung am Tag
der Kundmachung macht ihn `offen`, auch wenn ein anderer Absatz stimmt. Was der Wortlaut nicht nennt, zählt nicht. Am 24. 10. 2007 und ohne Tag des Bescheids `offen`. Bei einem bestätigten Wappen zählt nur die Farbe und die Kundmachung. -/
theorem eingang_gegenproben :
    eingangPasst muster = ja ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨some .noe1973, some 1, false⟩ } = nein ∧
    eingangPasst { muster with kundEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 19 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst { amTag 2015 8 19 with farbenEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 20 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 20 with farbenEingang := some ⟨some .noe1973, some 2, false⟩ } = ja ∧
    eingangPasst { amTag 2015 1 1 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst { amTag 2007 10 25 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst { amTag 2014 12 31 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst (amTag 2014 12 31) = nein ∧
    eingangPasst { amTag 2015 8 19 with kundmachung := some ⟨2015, 8, 19⟩, farbenEingang := some ⟨some .noe1973, some 4, false⟩, kundEingang := some ⟨some .noe1973, some 2, false⟩ } = ja ∧
    eingangPasst { amTag 2015 8 19 with kundmachung := some ⟨2015, 8, 19⟩, farbenEingang := some ⟨some .noe1973, some 4, false⟩, kundEingang := some ⟨some .noe1973, some 1, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 20 with kundmachung := some ⟨2015, 8, 20⟩, kundEingang := some ⟨some .noe1973, some 1, false⟩ } = ja ∧
    eingangPasst { amTag 2015 8 20 with kundmachung := some ⟨2015, 8, 20⟩, kundEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { muster with kundmachung := none } = offen ∧ eingangPasst { muster with kundmachung := some ⟨2007, 10, 24⟩ } = offen ∧ eingangPasst { muster with kundEingang := none } = ja ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1965, some 1, false⟩ } = offen ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1965, some 1, false⟩, farbenEingang := some ⟨some .noe1965, some 2, false⟩, kundEingang := none } = offen ∧
    eingangPasst { muster with farbenEingang := some ⟨some .noe1965, some 2, false⟩ } = offen ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, none, false⟩, farbenEingang := some ⟨some .noe1973, none, false⟩, kundEingang := none } = offen ∧
    eingangPasst { muster with wappenEingang := none, farbenEingang := none, kundEingang := none } = offen ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 2, false⟩, farbenEingang := none, kundEingang := none } = nein ∧
    eingangPasst { muster with wappenAkt := some .bestaetigt, wappenEingang := some ⟨some .noe1973, some 2, true⟩ } = ja ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 2, false⟩ } = ja ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 2, false⟩, wappenEingang := some ⟨some .noe1965, some 1, false⟩ } = offen ∧
    eingangPasst { muster with kundEingang := some ⟨none, some 1, false⟩ } = ja ∧
    eingangPasst (amTag 2007 10 24) = offen ∧ eingangPasst { muster with bescheid := none } = offen := by decide +kernel

/-- Gegenprobe (früheres Wappen): Ohne Zusatz ist die Prüfung `offen`. Nennt die Kundmachung ein früheres Wappen vom 1. 1. 2016 und steht eine andere Kundmachung derselben Gemeinde mit diesem Tag des Bescheids in der Liste: `ja`; fehlt sie, trägt sie einen anderen Tag, keinen Tag oder gehört sie einer anderen Gemeinde,
oder ist es dieselbe Kundmachung: `nein`. -/
theorem fruehere_vorhanden_gegenproben :
    let frueh := { zweite muster with bescheid := some ⟨2016, 1, 1⟩ }
    let a := { muster with fruehererBescheid := some ⟨2016, 1, 1⟩ }
    fruehereVorhanden [muster] muster = offen ∧ fruehereVorhanden [a] a = nein ∧ fruehereVorhanden [a, frueh] a = ja ∧ fruehereVorhanden [frueh, a] a = ja ∧
    fruehereVorhanden [a, { frueh with bescheid := some ⟨2016, 1, 2⟩ }] a = nein ∧ fruehereVorhanden [a, { frueh with bescheid := none }] a = nein ∧
    fruehereVorhanden [a, { frueh with ort := "Anderswo", ortNr := zahl "Anderswo" }] a = nein ∧
    fruehereVorhanden [{ a with bescheid := some ⟨2016, 1, 1⟩ }] a = nein := by decide +kernel

/-- Gegenprobe (geltendes Wappen; im Bestand leer erfüllt): Allein in der Liste ist das Muster `ja`. Eine spätere Kundmachung derselben Gemeinde mit Wappen macht es `nein` (und die spätere ist `ja`); eine frühere lässt es `ja` (die frühere ist `nein`); am selben Tag oder ohne Tag des Bescheids ist es `offen`;
eine andere Gemeinde, eine spätere ohne Wappen und dieselbe Gesetzesnummer ändern nichts. Ohne eigenes Wappen oder ohne eigenen Tag `offen`. -/
theorem wappen_geltend_gegenproben :
    let spaet := { zweite muster with bescheid := some ⟨2018, 1, 1⟩ }
    let frueh := { zweite muster with bescheid := some ⟨2016, 1, 1⟩ }
    wappenGeltend [muster] muster = ja ∧ wappenGeltend [muster, spaet] muster = nein ∧ wappenGeltend [muster, spaet] spaet = ja ∧
    wappenGeltend [muster, frueh] muster = ja ∧ wappenGeltend [muster, frueh] frueh = nein ∧
    wappenGeltend [muster, zweite muster] muster = offen ∧ wappenGeltend [muster, { spaet with bescheid := none }] muster = offen ∧
    wappenGeltend [muster, { spaet with ort := "Anderswo", ortNr := zahl "Anderswo" }] muster = ja ∧
    wappenGeltend [muster, { spaet with wappenAkt := none }] muster = ja ∧ wappenGeltend [muster, muster] muster = ja ∧
    wappenGeltend [{ muster with wappenAkt := none }] { muster with wappenAkt := none } = offen ∧ wappenGeltend [{ muster with bescheid := none }] { muster with bescheid := none } = offen ∧
    wappenGeltend [muster, { spaet with farben := none }] muster = nein := by decide +kernel

/-- Gegenprobe (geltende Farben; im Bestand leer erfüllt): wie das Wappen, aber nach den Farben: Eine spätere Kundmachung derselben Gemeinde mit Farben macht das Muster `nein`, eine spätere ohne Farben (aber mit Wappen) lässt es `ja`. Ohne Farben oder ohne Tag des Bescheids `offen`. -/
theorem farben_geltend_gegenproben :
    let spaet := { zweite muster with bescheid := some ⟨2018, 1, 1⟩ }
    farbenGeltend [muster] muster = ja ∧ farbenGeltend [muster, spaet] muster = nein ∧ farbenGeltend [muster, spaet] spaet = ja ∧
    farbenGeltend [muster, { spaet with farben := none }] muster = ja ∧ farbenGeltend [muster, { spaet with wappenAkt := none }] muster = nein ∧
    farbenGeltend [muster, zweite muster] muster = offen ∧ farbenGeltend [muster, { spaet with bescheid := none }] muster = offen ∧
    farbenGeltend [{ muster with farben := none }] { muster with farben := none } = offen ∧ farbenGeltend [{ muster with bescheid := none }] { muster with bescheid := none } = offen := by decide +kernel

/-- Gegenprobe (Gemeindeliste und Titel): `heute` ist `ja`, `frueher` `nein`, `unbekannt` `offen`. Umbenannt: Tritt die Umbenennung nach dem Bescheid in Kraft, ist es `ja`; am Tag des Bescheids oder davor, ohne Umbenennung oder ohne Tag des Bescheids `offen`.
Gemeinde im Titel: Das Muster ist `ja`; ein anderer Name im Wortlaut oder im Langtitel `nein`; kein Name im Langtitel `ja`, kein Name im Wortlaut `offen`. Art des Wappenakts: gleich `ja`, verschieden `nein`, eine Angabe fehlt `offen`. -/
theorem titel_gegenproben :
    gemeindeBesteht muster = ja ∧ gemeindeBesteht { muster with gemeindeStatus := .frueher } = nein ∧ gemeindeBesteht { muster with gemeindeStatus := .unbekannt } = offen ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := some ⟨"Neu", 1, 2018, ⟨2018, 1, 1⟩⟩ } = ja ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := some ⟨"Neu", 1, 2017, ⟨2017, 7, 31⟩⟩ } = offen ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := some ⟨"Neu", 1, 2017, ⟨2017, 8, 1⟩⟩ } = ja ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := some ⟨"Neu", 1, 2017, ⟨2017, 7, 1⟩⟩ } = offen ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := none } = offen ∧
    gemeindeBesteht { muster with gemeindeStatus := .umbenannt, umbenennung := some ⟨"Neu", 1, 2018, ⟨2018, 1, 1⟩⟩, bescheid := none } = offen ∧
    gemeindeImTitel muster = ja ∧ gemeindeImTitel { muster with gemeinde := "Musterdorf-Neu" } = nein ∧ gemeindeImTitel { muster with gemeindeTitel := some "Anders" } = nein ∧
    gemeindeImTitel { muster with gemeindeTitel := none } = ja ∧ gemeindeImTitel { muster with gemeinde := "" } = offen ∧ gemeindeImTitel { muster with ort := "Muster" } = nein ∧
    aktWieTitel muster = ja ∧ aktWieTitel { muster with titelAkt := some .geaendert } = nein ∧ aktWieTitel { muster with titelAkt := none } = offen ∧
    aktWieTitel { muster with wappenAkt := none } = offen ∧ aktWieTitel { muster with wappenAkt := some .bestaetigt, titelAkt := some .bestaetigt } = ja := by decide +kernel

/-- Gegenprobe (Tage): Tag im Langtitel gleich dem Tag des Bescheids oder später `ja`, einen Tag davor `nein`, einer der beiden fehlt `offen`. Inkrafttreten am Tag des Bescheids oder später `ja`, einen Tag davor `nein`, fehlt `offen`.
Kundmachung am Tag des Bescheids oder später `ja`, einen Tag davor `nein`, fehlt `offen`. Inkrafttreten am Tag nach der Kundmachung `ja` (auch über das Ende des Monats und des Jahres), am Tag der Kundmachung, davor oder danach `nein`, einer der beiden fehlt `offen`. -/
theorem tage_gegenproben :
    bescheidVorTitelTag { muster with titelTag := some ⟨2017, 7, 31⟩ } = ja ∧ bescheidVorTitelTag { muster with titelTag := some ⟨2017, 8, 1⟩ } = ja ∧
    bescheidVorTitelTag { muster with titelTag := some ⟨2017, 7, 30⟩ } = nein ∧ bescheidVorTitelTag muster = offen ∧ bescheidVorTitelTag { muster with titelTag := some ⟨2017, 8, 1⟩, bescheid := none } = offen ∧
    inkraftNachBescheid { muster with inkraft := some ⟨2017, 7, 31⟩ } = ja ∧ inkraftNachBescheid muster = ja ∧ inkraftNachBescheid { muster with inkraft := some ⟨2017, 7, 30⟩ } = nein ∧
    inkraftNachBescheid { muster with inkraft := none } = offen ∧ inkraftNachBescheid { muster with bescheid := none } = offen ∧
    bescheidVorKundmachung { muster with kundmachung := some ⟨2017, 7, 31⟩ } = ja ∧ bescheidVorKundmachung muster = ja ∧ bescheidVorKundmachung { muster with kundmachung := some ⟨2017, 7, 30⟩ } = nein ∧
    bescheidVorKundmachung { muster with kundmachung := none } = offen ∧ bescheidVorKundmachung { muster with bescheid := none } = offen ∧
    inkraftFolgetag muster = ja ∧ inkraftFolgetag { muster with inkraft := some ⟨2017, 8, 17⟩ } = nein ∧ inkraftFolgetag { muster with inkraft := some ⟨2017, 8, 19⟩ } = nein ∧
    inkraftFolgetag { muster with inkraft := some ⟨2017, 8, 16⟩ } = nein ∧
    inkraftFolgetag { muster with kundmachung := some ⟨2017, 8, 31⟩, inkraft := some ⟨2017, 9, 1⟩ } = ja ∧ inkraftFolgetag { muster with kundmachung := some ⟨2017, 12, 31⟩, inkraft := some ⟨2018, 1, 1⟩ } = ja ∧
    inkraftFolgetag { muster with kundmachung := none } = offen ∧ inkraftFolgetag { muster with inkraft := none } = offen := by decide +kernel

end AustrianLawLean.Gruppen.Gemeindewappen
