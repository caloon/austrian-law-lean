import AustrianLawLean.Gruppen.GemeindewappenDaten

/-!
# Gruppe ‚Gemeindewappen und Gemeindefarben in Niederösterreich‘: Sätze über die 326 Kundmachungen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/Gemeindewappen.lean` gegen die 326 Kundmachungen in `GemeindewappenDaten.lean` (Niederösterreich: der Bestand des konsolidierten Landesrechts im RIS,
keine vollständige Liste der Wappenverleihungen im Land, siehe Kopf von `Gemeindewappen.lean`). Die Belege (die beiden Fassungen von § 4 der NÖ Gemeindeordnung 1973 mit Dokumentnummern des RIS) stehen im Kopf von `Gemeindewappen.lean`;
jede Kundmachung wird gegen die Fassung geprüft, die am Tag ihres Bescheids galt.

Die Gegenproben (`muster`, eine erfundene Kundmachung, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert und dass sie an jeder Grenze einer Fassung umspringt. Bei jedem Satz steht, ob er ein
**Rechtssatz** (`nein` ist ein Verstoß gegen eine Norm, ein Kandidat), ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**).

## Befunde

* **Das RIS führt § 4 der Gemeindeordnung erst ab 1. 1. 2015.** Nur zwei der 326 Kundmachungen haben einen Bescheid ab diesem Tag (Raasdorf 2017 und Weiden an der March 2019); nur bei ihnen sind die Rechtssätze (`wappenOrgan`, `farbenGenehmigt`) und der Hinweis `eingangPasst` `ja`
  (Wappen und Farben in dem Absatz, den die Fassung am Tag des Bescheids hat). Bei den übrigen 324 sind sie `offen`, **nicht `nein`**: für den Tag steht im RIS keine Fassung, das Schweigen ist kein Verstoß.
* **Je Gemeinde ein Wappen und ein Farbenbeschluss:** Keine Gemeinde hat im Bestand zwei Kundmachungen (326 verschiedene Gemeinden); also ersetzt keine Kundmachung eine frühere (`wappenGeltend`, `farbenGeltend` sind nie `nein`). Bei Drasenhofen nennt der Wortlaut keinen Tag des Bescheids,
  dort ist die Reihenfolge nicht zu entscheiden (`offen`).
* **Gemeindeliste:** Von den 326 Gemeinden gibt es 301 unter diesem Namen heute; zwei stehen nur in einem früheren Stand (Neudorf bei Staatz, Weißenkirchen an der Perschling: zusammengelegt oder umbenannt, `gemeindeBesteht` `nein` als Hinweis); 23 sind nicht eindeutig zuzuordnen (`offen`, nie geraten).
* **Tag der Kundmachung:** Nur zwei Kundmachungen haben einen (Ausgabetag laut RIS, ‚LgblAuth‘): Raasdorf 17. 8. 2017 und Weiden an der March 9. 7. 2019, beide nach dem Bescheid. Bei den 324 in der Loseblattfassung des Landesgesetzblatts führt das RIS keinen Ausgabetag;
  das Inkrafttreten im RIS ist dort **nicht** der Tag der Kundmachung und wird nie an dessen Stelle gesetzt.
* **Auffälligkeiten (Hinweise, keine Verstöße):** Bei 18 Kundmachungen schreibt der Wortlaut den Namen der Gemeinde anders als der Kurztitel des RIS (Abkürzung, Bindestrich, ‚ß‘ und ‚ss‘, ‚/‘ statt ‚an der‘; im Fall ‚Priglitz‘ steht im Wortlaut ‚Prigglitz‘); ob am Landesgesetzblatt, ist nicht geprüft.
  Bei zwei (Hennersdorf, Rabenstein an der Pielach) nennt der Langtitel ‚Bildung‘ beziehungsweise ‚Änderung‘ des Wappens, der Wortlaut ‚verliehen‘. Bei Mitterndorf an der Fischa liegt der Tag im Langtitel (3. 11. 1981) vor dem Tag des Bescheids (9. 11. 1981).

## Nicht modelliert

* Der Inhalt des Wappens und die Voraussetzungen der Verleihung: siehe `Gemeindewappen.lean`.
* Das Recht vor dem 1. 1. 2015: nicht im RIS, die Rechtssätze sind dort `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 326 Kundmachungen der Gemeindewappen und Gemeindefarben in Niederösterreich, Organ, Farben, Eingang, geltendes Wappen und Gemeindeliste als Sätze über die ganze Liste, nach Fassungen von § 4 NÖ Gemeindeordnung 1973 | `wappen_organ_daten`, `farben_genehmigt_daten`, `eingang_passt_daten`, `wappen_geltend_erste_haelfte`, `gemeinde_besteht_daten`

namespace AustrianLawLean.Gruppen.Gemeindewappen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gemeinden (nach dem Kurztitel) der Kundmachungen, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def orte (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : List String :=
  (l.filter fun a => p a == w).map (·.ort)

/- Der Vergleich jedes Paars von Zeichenketten (List.eraseDups) ist im Kernel bei 326 Kundmachungen zu teuer; Zahlen (`zahl`) vergleichen sich dort billig. -/

/-- In eine aufsteigend geordnete Liste von Zahlen einfügen. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: einfuegen x ys

/-- Zahlen aufsteigend ordnen (Einfügen). -/
def ordne : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegen x (ordne xs)

/-- Die Prüfung `p` über die ganze Liste in einem Durchgang: wie oft `ja`, `nein`, `offen`, und die Gemeinden mit `offen` (in der Reihenfolge der Daten). Gleich `zaehle` und `orte` zusammen,
aber die Prüfung läuft nur einmal je Kundmachung (im Kernel, wo `wappenGeltend` die ganze Liste durchsucht, ist das der Unterschied zwischen 1 und 2 GB). -/
def befund (l : List Kundmachung) (p : Kundmachung → Wertung) : Nat × Nat × Nat × List String :=
  l.foldl (fun r a =>
    match p a with
    | ja => (r.1 + 1, r.2.1, r.2.2.1, r.2.2.2)
    | nein => (r.1, r.2.1 + 1, r.2.2.1, r.2.2.2)
    | offen => (r.1, r.2.1, r.2.2.1 + 1, r.2.2.2 ++ [a.ort])) (0, 0, 0, [])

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
  { titel := "Wappen Gemeindefarben Musterdorf", ort := "Musterdorf", ortNr := zahl "Musterdorf", gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1"], fundstelle := some (.nummer 1 2017), titelTag := none, bescheid := some ⟨2017, 7, 31⟩, organ := true,
    kundmachung := some ⟨2017, 8, 17⟩, kundmachungBeleg := some "Muster", inkraft := some ⟨2017, 8, 18⟩, gemeinde := "Musterdorf", gemeindeTitel := some "Musterdorf", bezeichnung := some .gemeinde, bezirk := none,
    gemeindeStatus := .heute, wappenAkt := some .verliehen, titelAkt := some .verliehen, wappenEingang := some ⟨some .noe1973, some 1, false⟩, beschreibung := some "Muster.", farbenAkt := some .genehmigt,
    farbenEingang := some ⟨some .noe1973, some 2, false⟩, farben := some "Blau-Gelb", farbenGemeinderat := true, kundEingang := some ⟨some .noe1973, some 1, false⟩, zusatz := none }

/-- Die Kundmachung der Gemeinde `n` (nach dem Kurztitel) in den Daten (`muster`, wo es keine gibt). -/
def von (n : String) : Kundmachung := (daten.find? (·.ort == n)).getD muster

/-- Das Muster mit einem anderen Tag des Bescheids. -/
def amTag (y m t : Nat) : Kundmachung := { muster with bescheid := some ⟨y, m, t⟩ }

/-- Das Muster als weitere Kundmachung einer anderen Gesetzesnummer (für Listen). -/
def zweite (a : Kundmachung) : Kundmachung := { a with gesetzesnummer := "2" }

/-! ## Die Norm in ihren Fassungen -/

/-- **Konsistenz (Fassungen, kein Rechtssatz):** Die beiden Fassungen von § 4 der NÖ Gemeindeordnung 1973, die das RIS führt, schließen lückenlos aneinander an; die letzte ist noch in Kraft. Die Absätze der Aussagen:
Bis 19. 8. 2015 Wappen in Abs 1, Kundmachung in Abs 2, Farben in Abs 4; ab 20. 8. 2015 Wappen und Kundmachung in Abs 1, Farben in Abs 2 (im Kopf von `Gemeindewappen.lean` zitiert). -/
theorem fassungen_lueckenlos :
    lueckenlos fassungen = true ∧ fassungen.length = 2 ∧
    (fassungen.map fun f => (f.absatzWappen, f.absatzKundmachung, f.absatzFarben)) = [(1, 2, 4), (1, 1, 2)] := by decide +kernel

/-- Gegenprobe (Grenzen der Fassungen): Am 31. 12. 2014 steht keine Fassung im RIS (`none`), am 1. 1. 2015 beginnt die erste, am 19. 8. 2015 gilt sie noch, am 20. 8. 2015 beginnt die zweite, sie gilt auch am letzten Tag des Bestands und nach ihm. -/
theorem fassung_grenzen :
    fdok 1900 1 1 = none ∧ fdok 2014 12 31 = none ∧ fdok 2015 1 1 = some "LNO40001669" ∧ fdok 2015 8 19 = some "LNO40001669" ∧
    fdok 2015 8 20 = some "LNO40015490" ∧ fdok 2026 12 18 = some "LNO40015490" ∧ fdok 2100 1 1 = some "LNO40015490" := by decide +kernel

/-! ## Der Bestand (Konsistenz, keine Rechtssätze) -/

/-- **Konsistenz (Bestand, kein Rechtssatz):** Gesetzesnummer und Dokumentnummer des Kopfs kommen nicht doppelt vor, die Dokumentnummern der Bestimmungen nicht doppelt je Kundmachung.
Regressionsschutz des Erzeugers, keine Aussage über das Recht. -/
theorem nummern_eindeutig :
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ daten.all (fun a => ohneDoppelte a.bestimmungen) = true := by decide +kernel

/-- **Konsistenz (Bestand, kein Rechtssatz):** Keine Gemeinde (nach dem Kurztitel) kommt zweimal vor: Der Bestand hat für jede Gemeinde genau eine Kundmachung (326). Regressionsschutz des Erzeugers. -/
theorem gemeinden_eindeutig :
    ohneDoppelte (daten.map (·.ort)) = true ∧ daten.length = 326 := by decide +kernel

/-- **Konsistenz (Bestand, kein Rechtssatz):** Jede Kundmachung nennt eine Gemeinde, eine Beschreibung und Farben (der Parser hat sie gelesen); `ort` und `ortNr` sind aus dem Kurztitel abgeleitet (`ortNr = zahl ort`). Regressionsschutz des Erzeugers. -/
theorem bestand_vollstaendig :
    daten.all (fun a => a.gemeinde != "" && a.beschreibung.isSome && a.farben.isSome && a.organ) = true ∧
    daten.all (fun a => a.ortNr == zahl a.ort && a.titel.toList == "Wappen Gemeindefarben ".toList ++ a.ort.toList) = true := by decide +kernel

/-- Gegenprobe (Doppelte): Die Prüfung auf Doppelte erkennt eine wiederholte Zeichenkette an jeder Stelle der Liste und lässt Listen ohne Doppelte, die leere und die mit einem Element zu. -/
theorem ohne_doppelte_gegenproben :
    ohneDoppelte [] = true ∧ ohneDoppelte ["a"] = true ∧ ohneDoppelte ["a", "b", "c"] = true ∧ ohneDoppelte ["a", "a"] = false ∧ ohneDoppelte ["a", "b", "a"] = false ∧
    ohneDoppelte ["b", "a", "c", "c"] = false ∧ ohneDoppelte ["ab", "ba"] = true ∧ ohneDoppelte ["Groß", "Gross"] = true := by decide +kernel

/-- **Konsistenz (Tag der Kundmachung, kein Rechtssatz):** Nur zwei Kundmachungen haben einen Tag der Kundmachung (der Ausgabetag laut RIS, ‚LgblAuth‘), und bei beiden einen Beleg dafür: Raasdorf am 17. 8. 2017 und Weiden an der March am 9. 7. 2019;
alle anderen (die Loseblattfassung des Landesgesetzblatts) haben keinen, kein Beleg und nicht das Inkrafttreten an dessen Stelle. -/
theorem kundmachung_daten :
    (daten.filter fun a => a.kundmachung.isSome != a.kundmachungBeleg.isSome).length = 0 ∧ (daten.filter (·.kundmachung.isSome)).map (·.ort) = ["Raasdorf", "Weiden an der March"] ∧
    (von "Raasdorf").kundmachung = some ⟨2017, 8, 17⟩ ∧ (von "Weiden an der March").kundmachung = some ⟨2019, 7, 9⟩ ∧
    (daten.filter fun a => a.kundmachung.isNone && (match a.fundstelle with | some (.lose _ _ _) => true | _ => false)).length = 324 := by decide +kernel

/-! ## Rechtssätze: Organ und Gemeindefarben -/

/-- **Rechtssatz (Organ der Verleihung, § 4 Abs 1 beider Fassungen):** Wo am Tag des Bescheids eine Fassung im RIS steht (Raasdorf 2017, Weiden an der March 2019), ist die Landesregierung das Organ der Verleihung: `ja`, keiner verletzt den Satz.
Bei den übrigen 324 liegt der Bescheid vor dem 1. 1. 2015 oder fehlt (Drasenhofen): `offen`, nicht `nein`. Dass die Fassung genau bei diesen zwei fehlt, folgt aus dem Tag des Bescheids. -/
theorem wappen_organ_daten :
    zaehle daten wappenOrgan ja = 2 ∧ zaehle daten wappenOrgan nein = 0 ∧ zaehle daten wappenOrgan offen = 324 ∧
    orte daten wappenOrgan ja = ["Raasdorf", "Weiden an der March"] ∧
    (daten.filter fun a => a.fassung.isSome).map (·.ort) = orte daten wappenOrgan ja ∧
    (daten.filter fun a => a.bescheid.all fun b => Datum.lt b ⟨2015, 1, 1⟩).length = 324 := by decide +kernel

/-- **Rechtssatz (Gemeindefarben, § 4 Abs 2 der Fassung ab 20. 8. 2015):** Bei den zwei Kundmachungen mit Fassung nennt der Wortlaut die vom Gemeinderat festgesetzten Gemeindefarben als von der Landesregierung genehmigt: `ja`, keiner verletzt den Satz;
bei den übrigen 324 ist er `offen` (keine Fassung am Tag des Bescheids im RIS). Die Wortlaute von 323 Kundmachungen sagen, dass die Farben genehmigt sind (drei leiten sie aus dem Wappen ab, Neumarkt an der Ybbs, Wullersdorf und Pöchlarn: dort sagt die Norm nichts über die Genehmigung, `offen`). -/
theorem farben_genehmigt_daten :
    zaehle daten farbenGenehmigt ja = 2 ∧ zaehle daten farbenGenehmigt nein = 0 ∧ zaehle daten farbenGenehmigt offen = 324 ∧
    orte daten farbenGenehmigt ja = ["Raasdorf", "Weiden an der March"] ∧
    (daten.filter fun a => a.farbenAkt == some .abgeleitet).map (·.ort) = ["Neumarkt an der Ybbs", "Wullersdorf", "Pöchlarn"] ∧
    (daten.filter fun a => a.farbenAkt == some .genehmigt).length = 323 := by decide +kernel

/-! ## Hinweise: Eingang, geltendes Wappen, Gemeindeliste, Titel -/

/-- **Hinweis (Absatz im Eingang):** Bei den zwei Kundmachungen mit Fassung nennt der Eingang für Wappen (Abs 1) und Farben (Abs 2) den Absatz, den die Fassung am Tag des Bescheids hat: `ja`; kein Eingang nennt einen anderen (`nein` keiner).
Bei den übrigen 324 ist der Satz `offen` (keine Fassung im RIS). Die Absatzzahlen der Eingänge ändern sich mit der Fassung (Farben bis 19. 8. 2015 Abs 4, danach Abs 2); das zeigt die Gegenprobe `eingang_gegenproben`. -/
theorem eingang_passt_daten :
    zaehle daten eingangPasst ja = 2 ∧ zaehle daten eingangPasst nein = 0 ∧ zaehle daten eingangPasst offen = 324 ∧
    orte daten eingangPasst ja = ["Raasdorf", "Weiden an der March"] := by decide +kernel

/-- Die erste Hälfte der Daten (163 Kundmachungen) und die zweite (163): `wappenGeltend` und `farbenGeltend` durchsuchen für jede Kundmachung die ganze Liste; der Kernel braucht dafür so viel Speicher, dass der Satz in zwei Hälften
(je eine Prüfung gegen die ganze Liste) unter 2 GB bleibt. -/
def haelfte (i : Nat) : List Kundmachung := (daten.drop (163 * i)).take 163

/-- **Hinweis (höchstens ein Wappen je Gemeinde):** Bei keiner Gemeinde ersetzt eine spätere Kundmachung das Wappen einer früheren (`nein` keiner): 325 Kundmachungen sind `ja`; bei Drasenhofen (der ersten) nennt der Wortlaut keinen Tag des Bescheids,
die Reihenfolge ist nicht zu entscheiden (`offen`). Gezählt wird mit `befund`: die Zahl der `ja`, `nein`, `offen` und die Gemeinden mit `offen`. Erste Hälfte der Daten: 162 `ja`, 1 `offen`. Eine spätere Verleihung ersetzt die frühere, ohne dass es ein Verstoß ist. -/
theorem wappen_geltend_erste_haelfte :
    befund (haelfte 0) (wappenGeltend daten) = (162, 0, 1, ["Drasenhofen"]) := by decide +kernel

/-- **Hinweis (höchstens ein Wappen je Gemeinde), zweite Hälfte der Daten:** 163 `ja`, kein `nein`, kein `offen`. -/
theorem wappen_geltend_zweite_haelfte :
    befund (haelfte 1) (wappenGeltend daten) = (163, 0, 0, []) := by decide +kernel

/-- **Hinweis (höchstens ein Farbenbeschluss je Gemeinde):** wie `wappen_geltend_erste_haelfte` für die Gemeindefarben, erste Hälfte der Daten: 162 `ja`, kein `nein` (keine spätere Kundmachung derselben Gemeinde ersetzt die Farben), bei Drasenhofen `offen`. -/
theorem farben_geltend_erste_haelfte :
    befund (haelfte 0) (farbenGeltend daten) = (162, 0, 1, ["Drasenhofen"]) := by decide +kernel

/-- **Hinweis (höchstens ein Farbenbeschluss je Gemeinde), zweite Hälfte der Daten:** 163 `ja`, kein `nein`, kein `offen`. -/
theorem farben_geltend_zweite_haelfte :
    befund (haelfte 1) (farbenGeltend daten) = (163, 0, 0, []) := by decide +kernel

/-- **Hinweis (Gemeinde in der Gemeindeliste):** 301 Gemeinden gibt es heute unter diesem Namen (Statistik Austria, Stand 1. 1. 2026); zwei nicht, sie stehen nur in einem früheren Stand: Neudorf bei Staatz und Weißenkirchen an der Perschling
(zusammengelegt oder umbenannt; das Wappen kann von der heutigen Gemeinde weitergeführt werden, nicht Gegenstand). 23 sind nicht eindeutig zugeordnet (`offen`, nie geraten). -/
theorem gemeinde_besteht_daten :
    zaehle daten gemeindeBesteht ja = 301 ∧ zaehle daten gemeindeBesteht nein = 2 ∧ zaehle daten gemeindeBesteht offen = 23 ∧
    orte daten gemeindeBesteht nein = ["Weißenkirchen an der Perschling", "Neudorf bei Staatz"] := by decide +kernel

/-- **Hinweis (Gemeinde im Titel):** Bei 18 Kundmachungen schreibt der Wortlaut den Namen der Gemeinde anders als der Kurztitel oder der Langtitel des RIS (`nein`, auffällig, kein Verstoß); bei 308 stimmen sie überein. Ein Teil davon sind Schreibweisen
(‚Groß-Schweinbarth‘ und ‚Großschweinbarth‘, ‚ß‘ und ‚ss‘, ‚/‘ und ‚an der‘), ein Teil Schreibfehler im RIS; geprüft am Landesgesetzblatt ist keiner (Bericht). -/
theorem gemeinde_im_titel_daten :
    zaehle daten gemeindeImTitel ja = 308 ∧ zaehle daten gemeindeImTitel nein = 18 ∧ zaehle daten gemeindeImTitel offen = 0 ∧
    orte daten gemeindeImTitel nein = ["Groß-Schweinbarth", "Furth an der Triesting", "Pertenschlag-Melon Altmelon", "St. Margarethen an der Sierning", "Trautmannsdorf an der Leitha",
      "Schwadorf an der Fischa", "Weissenbach an der Triesting", "Pfaffenschlag bei Waidhofen an der Thaya", "Weißenkirchen an der Perschling", "St. Martin-Karlsbach", "Groß-Gerungs",
      "Altenmarkt an der Triesting", "Gerasdorf", "Schwarzenbach/Pielach", "Kirchschlag/Bucklige Welt", "Priglitz", "Mitterbach/Erlaufsee", "Ellend"] := by decide +kernel

/-- **Hinweis (Art des Wappenakts):** Bei 323 Kundmachungen nennen Langtitel und Wortlaut dieselbe Art des Wappenakts (`ja`); bei zwei nicht: Hennersdorf (Langtitel ‚Bildung‘ des Wappens, Wortlaut ‚verliehen‘) und Rabenstein an der Pielach
(Langtitel ‚Änderung‘, Wortlaut ‚verliehen‘, mit einem Absatz, dass das Wappen von 1982 verbessert wird); eine (Drasenhofen) hat keinen Langtitel mit Art, `offen`. Kein Verstoß. -/
theorem akt_wie_titel_daten :
    zaehle daten aktWieTitel ja = 323 ∧ zaehle daten aktWieTitel nein = 2 ∧ zaehle daten aktWieTitel offen = 1 ∧
    orte daten aktWieTitel nein = ["Hennersdorf", "Rabenstein an der Pielach"] := by decide +kernel

/-! ## Konsistenz des Bestands: Tage (keine Rechtssätze) -/

/-- **Konsistenz (Tag im Langtitel; kein Rechtssatz):** Der Tag im Langtitel liegt bei 148 Kundmachungen nicht vor dem Tag des Bescheids (`ja`); bei einer davor: Mitterndorf an der Fischa (Langtitel 3. 11. 1981, Bescheid 9. 11. 1981; Datenfehler oder Schreibfehler im RIS, am Landesgesetzblatt nicht geprüft).
177 haben keinen Tag im Langtitel oder keinen im Wortlaut (`offen`). -/
theorem bescheid_vor_titel_tag_daten :
    zaehle daten bescheidVorTitelTag ja = 148 ∧ zaehle daten bescheidVorTitelTag nein = 1 ∧ zaehle daten bescheidVorTitelTag offen = 177 ∧
    orte daten bescheidVorTitelTag nein = ["Mitterndorf an der Fischa"] ∧
    (von "Mitterndorf an der Fischa").titelTag = some ⟨1981, 11, 3⟩ ∧ (von "Mitterndorf an der Fischa").bescheid = some ⟨1981, 11, 9⟩ := by decide +kernel

/-- **Konsistenz (Inkrafttreten; kein Rechtssatz):** Bei 325 Kundmachungen liegt das Inkrafttreten im RIS nicht vor dem Tag des Bescheids (`ja`), bei keiner davor; bei Drasenhofen fehlt der Tag des Bescheids (`offen`).
Das Inkrafttreten im RIS ist bei der Loseblattfassung des Landesgesetzblatts kein Rechtsdatum, sondern der Tag der Eintragung (mehrere Kundmachungen haben denselben). -/
theorem inkraft_nach_bescheid_daten :
    zaehle daten inkraftNachBescheid ja = 325 ∧ zaehle daten inkraftNachBescheid nein = 0 ∧ zaehle daten inkraftNachBescheid offen = 1 := by decide +kernel

/-- **Konsistenz (Kundmachung nach Bescheid; kein Rechtssatz):** Bei den zwei Kundmachungen mit Tag der Kundmachung liegt dieser nicht vor dem Tag des Bescheids (`ja`); bei den übrigen 324 fehlt der Tag (`offen`). -/
theorem bescheid_vor_kundmachung_daten :
    zaehle daten bescheidVorKundmachung ja = 2 ∧ zaehle daten bescheidVorKundmachung nein = 0 ∧ zaehle daten bescheidVorKundmachung offen = 324 := by decide +kernel

/-! ## Gegenproben -/

/-- Gegenprobe (Organ): Das Muster ist `ja`. Nennt der Wortlaut die Landesregierung nicht: `nein`. Am 31. 12. 2014 (keine Fassung) und ohne Tag des Bescheids `offen`, am 1. 1. 2015 `ja`; ein bestätigtes, gebessertes oder fehlendes Wappen ist `offen`
(die Norm nennt nur die Verleihung). -/
theorem wappen_organ_gegenproben :
    wappenOrgan muster = ja ∧ wappenOrgan { muster with organ := false } = nein ∧
    wappenOrgan (amTag 2014 12 31) = offen ∧ wappenOrgan (amTag 2015 1 1) = ja ∧ wappenOrgan (amTag 2015 8 19) = ja ∧ wappenOrgan (amTag 2015 8 20) = ja ∧
    wappenOrgan { muster with bescheid := none } = offen ∧ wappenOrgan { muster with wappenAkt := some .bestaetigt } = offen ∧
    wappenOrgan { muster with wappenAkt := some .bestaetigtGebessert } = offen ∧ wappenOrgan { muster with wappenAkt := none } = offen ∧
    wappenOrgan { (amTag 2014 12 31) with organ := false } = offen := by decide +kernel

/-- Gegenprobe (Gemeindefarben): Das Muster ist `ja`. Ohne Landesregierung als Organ `nein`; wo der Wortlaut den Gemeinderat nicht nennt, `offen` (Schweigen ist kein Verstoß). Abgeleitete oder fehlende Farben, kein Tag des Bescheids und der 31. 12. 2014 sind `offen`. -/
theorem farben_genehmigt_gegenproben :
    farbenGenehmigt muster = ja ∧ farbenGenehmigt { muster with organ := false } = nein ∧ farbenGenehmigt { muster with farbenGemeinderat := false } = offen ∧
    farbenGenehmigt { muster with organ := false, farbenGemeinderat := false } = nein ∧
    farbenGenehmigt { muster with farbenAkt := some .abgeleitet } = offen ∧ farbenGenehmigt { muster with farbenAkt := none } = offen ∧
    farbenGenehmigt { muster with bescheid := none } = offen ∧ farbenGenehmigt (amTag 2014 12 31) = offen ∧ farbenGenehmigt (amTag 2015 1 1) = ja ∧
    farbenGenehmigt { (amTag 2014 12 31) with organ := false } = offen := by decide +kernel

/-- Gegenprobe (Eingang): Das Muster (Wappen Abs 1, Farben Abs 2, Fassung ab 20. 8. 2015) ist `ja`. Ein anderer Absatz für das Wappen oder die Farben ist `nein`; bis 19. 8. 2015 gilt für die Farben Abs 4 (Abs 2 dann `nein`, Abs 4 `ja`) und ab 20. 8. 2015 Abs 2 (Abs 4 dann `nein`);
ein `nein` genügt, sonst ein `ja`. Der Eingang auf die Gemeindeordnung 1965, ohne Absatz oder fehlend ist `offen`; ohne Ordnung im Farbensatz gilt die des Wappensatzes. Am 31. 12. 2014 und ohne Tag des Bescheids `offen`. Bei einem bestätigten Wappen zählt nur die Farbe. -/
theorem eingang_gegenproben :
    eingangPasst muster = ja ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨some .noe1973, some 1, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 19 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst { amTag 2015 8 19 with farbenEingang := some ⟨some .noe1973, some 2, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 20 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = nein ∧
    eingangPasst { amTag 2015 8 20 with farbenEingang := some ⟨some .noe1973, some 2, false⟩ } = ja ∧
    eingangPasst { amTag 2015 1 1 with farbenEingang := some ⟨some .noe1973, some 4, false⟩ } = ja ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1965, some 1, false⟩ } = ja ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1965, some 1, false⟩, farbenEingang := some ⟨some .noe1965, some 2, false⟩ } = offen ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, none, false⟩, farbenEingang := some ⟨some .noe1973, none, false⟩ } = offen ∧
    eingangPasst { muster with wappenEingang := none, farbenEingang := none } = offen ∧
    eingangPasst { muster with wappenEingang := some ⟨some .noe1973, some 2, false⟩, farbenEingang := none } = nein ∧
    eingangPasst { muster with wappenAkt := some .bestaetigt, wappenEingang := some ⟨some .noe1973, some 2, true⟩ } = ja ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 2, false⟩ } = ja ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 4, false⟩ } = nein ∧
    eingangPasst { muster with farbenEingang := some ⟨none, some 2, false⟩, wappenEingang := some ⟨some .noe1965, some 1, false⟩ } = offen ∧
    eingangPasst (amTag 2014 12 31) = offen ∧ eingangPasst { muster with bescheid := none } = offen := by decide +kernel

/-- Gegenprobe (geltendes Wappen): Allein in der Liste ist das Muster `ja`. Eine spätere Kundmachung derselben Gemeinde mit Wappen macht es `nein` (und die spätere ist `ja`); eine frühere lässt es `ja` (die frühere ist `nein`); am selben Tag oder ohne Tag des Bescheids ist es `offen`;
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

/-- Gegenprobe (geltende Farben): wie das Wappen, aber nach den Farben: Eine spätere Kundmachung derselben Gemeinde mit Farben macht das Muster `nein`, eine spätere ohne Farben (aber mit Wappen) lässt es `ja`. Ohne Farben oder ohne Tag des Bescheids `offen`. -/
theorem farben_geltend_gegenproben :
    let spaet := { zweite muster with bescheid := some ⟨2018, 1, 1⟩ }
    farbenGeltend [muster] muster = ja ∧ farbenGeltend [muster, spaet] muster = nein ∧ farbenGeltend [muster, spaet] spaet = ja ∧
    farbenGeltend [muster, { spaet with farben := none }] muster = ja ∧ farbenGeltend [muster, { spaet with wappenAkt := none }] muster = nein ∧
    farbenGeltend [muster, zweite muster] muster = offen ∧ farbenGeltend [muster, { spaet with bescheid := none }] muster = offen ∧
    farbenGeltend [{ muster with farben := none }] { muster with farben := none } = offen ∧ farbenGeltend [{ muster with bescheid := none }] { muster with bescheid := none } = offen := by decide +kernel

/-- Gegenprobe (Gemeindeliste und Titel): `heute` ist `ja`, `frueher` `nein`, `unbekannt` `offen`. Gemeinde im Titel: Das Muster ist `ja`; ein anderer Name im Wortlaut oder im Langtitel `nein`; kein Name im Langtitel `ja`, kein Name im Wortlaut `offen`.
Art des Wappenakts: gleich `ja`, verschieden `nein`, eine Angabe fehlt `offen`. -/
theorem titel_gegenproben :
    gemeindeBesteht muster = ja ∧ gemeindeBesteht { muster with gemeindeStatus := .frueher } = nein ∧ gemeindeBesteht { muster with gemeindeStatus := .unbekannt } = offen ∧
    gemeindeImTitel muster = ja ∧ gemeindeImTitel { muster with gemeinde := "Musterdorf-Neu" } = nein ∧ gemeindeImTitel { muster with gemeindeTitel := some "Anders" } = nein ∧
    gemeindeImTitel { muster with gemeindeTitel := none } = ja ∧ gemeindeImTitel { muster with gemeinde := "" } = offen ∧ gemeindeImTitel { muster with ort := "Muster" } = nein ∧
    aktWieTitel muster = ja ∧ aktWieTitel { muster with titelAkt := some .geaendert } = nein ∧ aktWieTitel { muster with titelAkt := none } = offen ∧
    aktWieTitel { muster with wappenAkt := none } = offen ∧ aktWieTitel { muster with wappenAkt := some .bestaetigt, titelAkt := some .bestaetigt } = ja := by decide +kernel

/-- Gegenprobe (Tage): Tag im Langtitel gleich dem Tag des Bescheids oder später `ja`, einen Tag davor `nein`, einer der beiden fehlt `offen`. Inkrafttreten am Tag des Bescheids oder später `ja`, einen Tag davor `nein`, fehlt `offen`.
Kundmachung am Tag des Bescheids oder später `ja`, einen Tag davor `nein`, fehlt `offen`. -/
theorem tage_gegenproben :
    bescheidVorTitelTag { muster with titelTag := some ⟨2017, 7, 31⟩ } = ja ∧ bescheidVorTitelTag { muster with titelTag := some ⟨2017, 8, 1⟩ } = ja ∧
    bescheidVorTitelTag { muster with titelTag := some ⟨2017, 7, 30⟩ } = nein ∧ bescheidVorTitelTag muster = offen ∧ bescheidVorTitelTag { muster with titelTag := some ⟨2017, 8, 1⟩, bescheid := none } = offen ∧
    inkraftNachBescheid { muster with inkraft := some ⟨2017, 7, 31⟩ } = ja ∧ inkraftNachBescheid muster = ja ∧ inkraftNachBescheid { muster with inkraft := some ⟨2017, 7, 30⟩ } = nein ∧
    inkraftNachBescheid { muster with inkraft := none } = offen ∧ inkraftNachBescheid { muster with bescheid := none } = offen ∧
    bescheidVorKundmachung { muster with kundmachung := some ⟨2017, 7, 31⟩ } = ja ∧ bescheidVorKundmachung muster = ja ∧ bescheidVorKundmachung { muster with kundmachung := some ⟨2017, 7, 30⟩ } = nein ∧
    bescheidVorKundmachung { muster with kundmachung := none } = offen ∧ bescheidVorKundmachung { muster with bescheid := none } = offen := by decide +kernel

end AustrianLawLean.Gruppen.Gemeindewappen
