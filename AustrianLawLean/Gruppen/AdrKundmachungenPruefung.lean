import AustrianLawLean.Gruppen.AdrKundmachungenDaten

/-!
# Gruppe ‚Kundmachungen zum ADR‘: Sätze über die 98 Kundmachungen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/AdrKundmachungen.lean` gegen die 98 Kundmachungen in `AdrKundmachungenDaten.lean`: 81 Widerrufe von Sondervereinbarungen (26 mit Schreiben und
Bestätigung, 55 ‚obsolet‘ durch Änderungen der Anlagen A und B des ADR; 69 im ungeteilten Bundesgesetzblatt 1990 bis 1996, 12 im Teil III 1997 bis 1999) und 17 Sondervereinbarungen (10 im ungeteilten Bundesgesetzblatt 1995 und 1996, 7 im Teil III 1998 bis 2025). Das ist der Bestand des
konsolidierten Rechts im RIS am Stichtag, **nicht** die vollständige Liste aller je kundgemachten Sondervereinbarungen (siehe unten ‚Lücke‘). Die Belege (die Fassungen von § 2 und § 4 beziehungsweise § 5 und § 11 der drei Bundesgesetzblattgesetze) stehen im Kopf von `AdrKundmachungen.lean` und,
mit Beginn und Ende, als Daten in `AdrKundmachungenDaten.lean` (`rechtsgrundlagen`); die Randnummern 2010 und 10 602 und der Abschnitt 1.5.1 der Anlagen A und B des ADR stehen **nicht** im RIS und gehen nur als Zitat im Text der Kundmachung ein. Jede Kundmachung ist mit Fundstelle benannt, nie mit
Nummern des RIS (die Dokumentnummern stehen in den Daten).

Die Gegenproben (`muster`, eine erfundene Kundmachung, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert und an jeder Grenze einer Fassung umspringt; die Handmutanten verändern je eine Angabe der echten Daten und zeigen, dass der Satz darüber fällt. Jeder Satz sagt, ob er ein **Rechtssatz**,
ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**). Zählsätze über die Bestandsgröße stehen als **Ratsche** und sind so gekennzeichnet.

## Befunde

* **Inkrafttreten der Widerrufe:** Alle 81 Widerrufe treten laut RIS am Folgetag des Ausgabetags in Kraft (§ 4 Abs 1 BGBlG 1985 beziehungsweise des Bundesgesetzblattes 1996: nach Ablauf des Tages der Kundmachung); ein `nein` kommt nicht vor. Die 17 Sondervereinbarungen sind `offen` (nicht anwendbar: ob und wann sie innerstaatlich verbindlich werden, ist nicht modelliert; bei sechs von ihnen, BGBl. III Nr. 143, 144 und 159/1998, 14/1999, 20/2003 und 41/2025, liegt das Inkrafttreten im RIS am Folgetag des Ausgabetags, eine Beobachtung, keine Prüfung). Elf der 98
  Kundmachungen liegen **nach** dem Inkrafttreten im RIS (`inkraftNachAusgabe` `nein`): die zehn Sondervereinbarungen von 1995 und 1996 (BGBl. Nr. 564/1995 bis 407/1996: der Text nennt das Inkrafttreten vor dem Erscheinen des Stücks, zum Beispiel im RIS-Kopf ‚Die Vereinbarung ist mit 25. Juli 1995 in Kraft getreten‘; die längste Verspätung bei BGBl. Nr. 407/1996: in Kraft am 30. 10. 1995, ausgegeben am 14. 8. 1996) und BGBl. III Nr. 162/2025
  (M 368, in Kraft am 21. 9. 2025, ausgegeben am 16. 10. 2025). Das ist die Mitteilung eines völkerrechtlichen Inkrafttretens, **kein Satz über die innerstaatliche Verbindlichkeit** (nicht modelliert, siehe `AdrKundmachungen.lean`, ‚Nicht modelliert‘).
* **Teil des Bundesgesetzblatts:** 79 Kundmachungen vor 1997 im ungeteilten, 19 danach im Teil III: alle 98 passen (§ 2 Abs 5 des Bundesgesetzblattes 1996, § 5 Abs 1 BGBlG 2004). Auch die Jahrgänge stimmen mit dem Jahr des Ausgabetags überein.
* **Tag der Kundmachung:** 96 Ausgabetage stammen aus dem Kopf des gedruckten Stücks (RIS ‚BgblAlt‘ oder ‚BgblPdf‘), 2 aus ‚BGBl. authentisch‘ (BGBl. III Nr. 41/2025 und 162/2025). Wo die Textebene des Stücks die Nummern verstümmelt (Stücke 1996), steht die Kundmachung über den Anfang ihres Titels im Inhaltsverzeichnis.
* **Eingang:** 80 der 81 Widerrufe nennen die Vorschrift der Zeit (68 vor 1997 ‚§ 2 Abs. 2 … Bundesgesetzblatt 1985‘, 12 ab 1997 ‚§ 2 Abs. 5 Z 5 … Bundesgesetzblatt 1996‘); **BGBl. Nr. 585/1990 nennt im RIS-Text ‚Bundesgesetzblatt 1983‘** (ein Gesetz dieses Namens gibt es nicht; das gedruckte Stück sagt ‚1985‘: Kandidat für einen Fehler im RIS, am Stück bestätigt, nicht gemeldet).
* **Reihenfolge der Tage:** Bei allen 81 Widerrufen liegt das Außerkrafttreten der Vereinbarung nicht nach dem Ausgabetag; wo ein Schreiben genannt ist (24), liegt es nicht nach dem Außerkrafttreten; wo die Kundmachung des Ministers datiert ist (7), nicht nach dem Ausgabetag.
* **Widerrufene Vereinbarungen:** 156 Fundstellen in den 81 Widerrufen (BGBl. Nr. 601/1978 bis 958/1994 und andere), alle verschieden und alle älter als die Kundmachung; 21 Widerrufe fassen mehrere Vereinbarungen zusammen (bis 14), die Zahl im Titel stimmt mit der Zahl der Fundstellen überein. Keine widerrufene Vereinbarung steht noch im Bestand der Gruppe.
* **Sondervereinbarungen:** 7 tragen eine Nummer (M 69, M 76, M 77, M 80, M 129, M 361, M 368); 16 haben eine Staatenliste mit Kundmachungen des Geltungsbereichs, die mit den Kundmachungen im Kopf des RIS bei den 8 mit Kopf übereinstimmen (`geltungsbereichStimmt`). Zwei führen ein Ende der Geltung (M 361: bis 31. 12. 2026; M 368: bis 20. 9. 2030 nach dem Wortlaut). **Am Original bestätigter Kandidat für einen
  Fehler im RIS (nicht gemeldet, keine Seite):** Bei BGBl. III Nr. 162/2025 (M 368) steht in den authentischen Anlagen des Stücks (deutsche Übersetzung, Nr. 8 ‚Geltung‘: ‚… jedoch frühestens ab 21. September 2025 bis zum 20. September 2030‘; englisch ‚from 21 September 2025 until 20 September 2030‘) der 20. 9. 2030, das RIS führt das Außerkrafttreten mit 19. 9. 2030 (`endeWieRis` `nein`; bei M 361 stimmt das RIS). Die Geltungsdauer von fünf Jahren wird dabei eingehalten (`laufzeitHoechstens` mit Grenze 5 `ja`; mit Grenze 1 `nein`); die Regel steht in 1.5.1 des ADR und ist im RIS nicht belegt.
* **Grundlage im ADR:** 56 Kundmachungen nennen Rn. 2010, 14 nur Rn. 10 602, 25 beide, 3 den Abschnitt 1.5.1 (BGBl. III Nr. 20/2003, 41/2025, 162/2025). Ob der Wechsel von der Randnummer zum Abschnitt am 1. 7. 2001 oder am 1. 1. 2003 liegt, ist gleichgültig: Keine Kundmachung liegt dazwischen, beide Eingaben geben dasselbe (`grundlageZurZeit`).
* **Felder des Wortlauts (Konsistenz, keine Rechtssätze):** Die Seite des Widerrufs passt zum Schreiben (`seitePasst`; BGBl. Nr. 232/1996 ist ‚für obsolet erklärt‘ **mit** Schreiben der anderen Seite, also Seite ‚andere‘), die Staatenlisten nennen Österreich und stimmen bei den neun älteren Sondervereinbarungen mit den eigenen Beitritten im Kopf des RIS überein (`staatenPasst`), die Ressortbezeichnung wechselt nur in der Reihenfolge der Zeit (`stelleFolgt`: ‚öffentliche Wirtschaft und Verkehr‘ bis 1995, ‚Wissenschaft, Verkehr und Kunst‘ 1996, ‚Wissenschaft und Verkehr‘ ab 1997). Die Verteilung der Seiten, Ressorts, Grundlagen und Staaten steht als Ratsche (`adr_felder_zaehlt`), weil kein zweites Feld sie bei den Widerrufen belegt.
* **Lücke:** Das RIS führt von den Sondervereinbarungen nur diese 17 im konsolidierten Bestand (und die Widerrufe bis 1999). Die Titelsuche in ‚BGBl. authentisch‘ (Teil III) findet für 2004 bis 2026 mindestens 216 weitere Kundmachungen zu Sondervereinbarungen (76 verschiedene Nummern von M 100 bis M 368, auch Kundmachungen des Geltungsbereichs; nicht auf Vollständigkeit geprüft), die nicht im konsolidierten Bestand stehen und nicht in der Gruppe; Einzelheiten im Bericht.
  15 der 17 Sondervereinbarungen haben im RIS kein Ende der Geltung, obwohl die Randnummern der Anlagen A und B, auf die sich die Sondervereinbarungen stützen, seit der Umstellung nicht mehr bestehen (Anl. 1 zum ADR, Anmerkung): auffällig, kein Befund über die Wirksamkeit.

## Nicht modelliert

* Der Inhalt der Sondervereinbarungen und die Wirksamkeit eines Widerrufs gegenüber dem anderen Staat.
* Die Regel 1.5.1.3 des ADR über die Geltungsdauer (nicht im RIS); die Grenze von `laufzeitHoechstens` ist Eingabe.
* Die Einordnung der Sondervereinbarungen (Verwaltungsübereinkommen der zuständigen Behörden) und ihre innerstaatliche Verbindlichkeit (Kopf von `AdrKundmachungen.lean`).
* Der Tag, an dem die Vereinbarung nach dem Wortlaut obsolet wurde, ist ein Tag der Änderung des ADR, nicht der Kundmachung; ob der Tag stimmt, steht in den Änderungen des ADR (nicht im RIS).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 98 Kundmachungen zum ADR (Widerrufe und Sondervereinbarungen), Inkrafttreten (§ 4 BGBlG 1985, 1996, § 11 BGBlG 2004), Teil des Bundesgesetzblatts (§ 2 Abs 5 BGBlG 1996, § 5 BGBlG 2004), Eingang, Reihenfolge der Tage, Ende der Geltung und Grundlage im ADR als Sätze über die ganze Liste, dazu Fassungen der Rechtsgrundlagen und Konsistenz des Bestands | `adr_inkraft_stimmt_daten`, `teil_passt_daten`, `adr_eingang_passt_daten`, `reihenfolge_daten`, `widerruf_einmal_daten`, `ende_und_laufzeit_daten`, `grundlage_zur_zeit_daten`, `fassungen_belege`

namespace AustrianLawLean.Gruppen.AdrKundmachungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Fundstellen der Kundmachungen, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def stellen (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : List Bgbl :=
  (l.filter fun k => p k == w).map (·.fundstelle)

/-- Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0): verschiedene Zeichenketten haben verschiedene Zahlen. -/
def zahl (s : String) : Nat := s.toList.foldl (fun h c => h * 1114112 + c.toNat + 1) 0

/-- In eine aufsteigend geordnete Liste von Zahlen einfügen. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: r => if x ≤ y then x :: y :: r else y :: einfuegen x r

/-- Aufsteigend ordnen. -/
def ordne : List Nat → List Nat
  | [] => []
  | x :: r => einfuegen x (ordne r)

/-- Keine Zahl kommt zweimal vor (in der geordneten Liste stehen gleiche Zahlen nebeneinander). -/
def ohneDoppelteZahlen (l : List Nat) : Bool :=
  let o := ordne l
  (o.zip (o.drop 1)).all fun (a, b) => a != b

/-- Keine Zeichenkette kommt zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := ohneDoppelteZahlen (l.map zahl)

/-- Die Fundstelle als Zahl: Nummer und Jahr, dazu der Teil; verschiedene Fundstellen haben verschiedene Zahlen. -/
def fundZahl (b : Bgbl) : Nat := (b.nr + 100000 * b.jahr) * 10 + (match b.teil with | .alt => 0 | .i => 1 | .ii => 2 | .iii => 3)

/-- Eine Fundstelle im Bundesgesetzblatt vor 1997 (‚BGBl. Nr. 120/1990‘). -/
def alt (nr jahr : Nat) : Bgbl := ⟨BglTeil.alt, nr, jahr⟩

/-- Eine Fundstelle im Bundesgesetzblatt III (‚BGBl. III Nr. 14/1999‘). -/
def drei (nr jahr : Nat) : Bgbl := ⟨BglTeil.iii, nr, jahr⟩

/-- Eine Kundmachung mit `f` verändern, wo die Fundstelle `s` stimmt. -/
def aendere (s : Bgbl) (f : Kundmachung → Kundmachung) (l : List Kundmachung) : List Kundmachung :=
  l.map fun k => if k.fundstelle == s then f k else k

/-- Eine erfundene Kundmachung für Gegenproben (nicht aus dem RIS): ein Widerruf, BGBl. Nr. 100/1992, ausgegeben am 6. 8. 1992, in Kraft am 7. 8. 1992, Eingang ‚§ 2 Abs. 2 … Bundesgesetzblatt 1985‘, Schreiben am 9. 4. 1992, außer Kraft am 21. 6. 1992, eine widerrufene Vereinbarung (BGBl. Nr. 489/1977). -/
def muster : Kundmachung :=
  { titel := "Muster", fundstelle := alt 100 1992, gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1"], art := some .widerruf,
    ausgabe := some ⟨1992, 8, 6⟩, ausgabeBeleg := some .bgblPdf, inkraft := ⟨1992, 8, 7⟩, ausserRis := none, stelle := some "öffentliche Wirtschaft und Verkehr",
    datiert := some ⟨1992, 7, 20⟩, eingang := some ⟨2, 2, none, 1985⟩, nummer := none, grundlage := ["Rn. 2010"], staaten := some ["Deutschland", "Österreich"],
    zahlImTitel := none, widerrufene := [alt 489 1977], fussnote := some (alt 489 1977), seite := some .oesterreich, schreiben := some ⟨1992, 4, 9⟩,
    ausserKraft := some ⟨1992, 6, 21⟩, unterzeichnet := none, unterzeichner := [], geltungAb := none, geltungBis := none, beitritte := [], geltungsbereich := [],
    geaendertDurch := none }

/-- Eine erfundene Sondervereinbarung für Gegenproben (nicht aus dem RIS): BGBl. III Nr. 14/1999, ausgegeben am 19. 1. 1999, in Kraft am 20. 1. 1999, von Österreich am 16. 12. 1998, von Finnland am 7. 12. 1998 unterzeichnet,
Beitritte mit den Kundmachungen BGBl. III Nr. 14/1999 (die Vereinbarung selbst) und 25/1999, Geltung bis 19. 1. 2004 (RIS: gleich). -/
def musterV : Kundmachung :=
  { muster with
    fundstelle := drei 14 1999, art := some .vereinbarung, ausgabe := some ⟨1999, 1, 19⟩, inkraft := ⟨1999, 1, 20⟩, stelle := none, datiert := none,
    eingang := none, nummer := some "M80", grundlage := ["Rn. 2010"], staaten := some ["Finnland", "Österreich"], widerrufene := [], fussnote := none, seite := none, schreiben := none, ausserKraft := none,
    unterzeichnet := some ⟨1998, 12, 16⟩, unterzeichner := [("Finnland", ⟨1998, 12, 7⟩)], geltungAb := some ⟨1999, 1, 20⟩, geltungBis := some ⟨2004, 1, 19⟩,
    ausserRis := some ⟨2004, 1, 19⟩, beitritte := [("Finnland", drei 14 1999), ("Belgien", drei 25 1999)], geltungsbereich := [drei 25 1999] }

/-- Die Staaten, die in den Staatenlisten der Daten vorkommen können (die Namen, die der Erzeuger erkennt; Österreich zuletzt). -/
def staatenNamen : List String :=
  ["Deutsche Demokratische Republik", "Deutschland", "Vereinigtes Königreich", "Schweiz", "Dänemark", "Schweden", "Norwegen", "Niederlande", "Belgien", "Frankreich", "Italien", "Polen", "Ungarn", "Luxemburg",
   "Spanien", "Portugal", "Finnland", "Tschechische Republik", "Slowakei", "Liechtenstein", "Slowenien", "Tschechoslowakei", "Jugoslawien", "Griechenland", "Österreich"]

/-- Die Verteilung der Felder des Wortlauts (Ratsche): je Seite des Widerrufs, je Ressortbezeichnung, je Grundlage im ADR und je Staat die Zahl der Kundmachungen, am Ende die Zahl aller Namen in den Staatenlisten. -/
def haeufig (l : List Kundmachung) : List Nat :=
  [Seite.oesterreich, .andere, .obsolet].map (fun s => (l.filter (·.seite == some s)).length) ++
  ["öffentliche Wirtschaft und Verkehr", "Wissenschaft, Verkehr und Kunst", "Wissenschaft und Verkehr"].map (fun s => (l.filter (·.stelle == some s)).length) ++
  [["Rn. 2010"], ["Rn. 10602"], ["Rn. 2010", "Rn. 10602"], ["Abschnitt 1.5.1"]].map (fun g => (l.filter (·.grundlage == g)).length) ++
  staatenNamen.map (fun s => (l.filter fun k => k.staaten.any (·.contains s)).length) ++ [(l.filterMap (·.staaten)).flatten.length]

/-- Die Kundmachung mit dieser Fundstelle (die erste der Daten; `muster`, wo keine). -/
def vo (s : Bgbl) : Kundmachung := (daten.find? (·.fundstelle == s)).getD muster

/-! ## Bestand und Fassungen -/

/-- **Bestand (Zählsatz, ohne eigenen Rechtswert; als Ratsche):** 98 Kundmachungen: 26 Widerrufe mit Schreiben, 55 ‚obsolet‘, 17 Sondervereinbarungen; 79 im ungeteilten Bundesgesetzblatt (69 Widerrufe, 10 Vereinbarungen) und 19 im Teil III (12 Widerrufe, 7 Vereinbarungen);
Gesetzesnummer, Dokumentnummer des Kopfs, die Dokumentnummern der Bestimmungen und die Fundstelle kommen nicht doppelt vor; alle haben einen Ausgabetag (2 aus ‚BGBl. authentisch‘, 96 aus dem Kopf des gedruckten Stücks); 7 Sondervereinbarungen tragen eine Nummer ‚M …‘. Die Zahl ändert sich mit jedem Datenstand des RIS. -/
theorem adr_bestand_zaehlt :
    daten.length = 98 ∧
    [Art.widerruf, .obsolet, .vereinbarung].map (fun a => (daten.filter (·.art == some a)).length) = [26, 55, 17] ∧
    (daten.filter fun k => k.fundstelle.teil == BglTeil.alt).length = 79 ∧ (daten.filter fun k => k.fundstelle.teil == BglTeil.iii).length = 19 ∧
    (daten.filter fun k => k.art != some .vereinbarung && k.fundstelle.teil == BglTeil.alt).length = 69 ∧
    (daten.filter fun k => k.art != some .vereinbarung && k.fundstelle.teil == BglTeil.iii).length = 12 ∧
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ ohneDoppelte (daten.flatMap (·.bestimmungen)) = true ∧
    ohneDoppelteZahlen (daten.map (fundZahl ·.fundstelle)) = true ∧
    (daten.filter fun k => k.ausgabe.isSome).length = 98 ∧ (daten.filter fun k => k.ausgabeBeleg == some .bgblAuth).length = 2 ∧
    (daten.filter fun k => k.ausgabeBeleg == some .bgblPdf).length = 96 ∧ (daten.filter fun k => k.nummer.isSome).length = 7 := by decide +kernel

/-- **Fassungen der Rechtsgrundlagen (Belege):** Die zehn Fassungen von § 2 (BGBlG 1985, Bundesgesetzblatt 1996, BGBlG 2004 beziehungsweise § 5) und die drei von § 4 Abs 1 und § 11 Abs 1 schließen lückenlos aneinander; die Ketten beginnen am 24. 5. 1985 (Bundesgesetzblattgesetz 1985) und die letzte
Fassung hat kein Ende (geltend). Die Teilung des Bundesgesetzblatts beginnt mit der zweiten Fassung von `kundmachung` am 1. 1. 1997 (`teileSeit`), das Bundesgesetzblattgesetz 2004 mit der fünften am 1. 1. 2004 (`bgblg2004Seit`); die Fassung von § 4 und § 11 wechselt an denselben Tagen. -/
theorem fassungen_belege :
    rechtsgrundlagen.kundmachung.length = 10 ∧ rechtsgrundlagen.beginn.length = 3 ∧ lueckenlos rechtsgrundlagen.kundmachung = true ∧ lueckenlos rechtsgrundlagen.beginn = true ∧
    (rechtsgrundlagen.kundmachung.head?.map (·.von)) = some ⟨1985, 5, 24⟩ ∧ (rechtsgrundlagen.beginn.head?.map (·.von)) = some ⟨1985, 5, 24⟩ ∧
    (rechtsgrundlagen.kundmachung.map (·.von)).getD 1 ⟨0, 0, 0⟩ = teileSeit ∧ (rechtsgrundlagen.kundmachung.map (·.von)).getD 4 ⟨0, 0, 0⟩ = bgblg2004Seit ∧
    (rechtsgrundlagen.beginn.map (·.von)).getD 1 ⟨0, 0, 0⟩ = teileSeit ∧ (rechtsgrundlagen.beginn.map (·.von)).getD 2 ⟨0, 0, 0⟩ = bgblg2004Seit := by decide +kernel

/-! ## Rechtssätze -/

/-- **Rechtssatz (Inkrafttreten nach § 4 Abs 1 BGBlG 1985 und des Bundesgesetzblattes 1996):** Alle 81 Widerrufe treten laut RIS am Folgetag des Ausgabetags in Kraft (`ja`); ein `nein` kommt nicht vor. Die 17 Sondervereinbarungen sind `offen` (Staatsvertrag: eigener Inhalt, nicht anwendbar).
Der Satz gilt für Ausgabetage ab 24. 5. 1985 (die Fassung von § 4 muss im RIS stehen); der erste Widerruf ist von 1990. **Annahme:** Die Kundmachung eines Widerrufs hat rechtsverbindlichen Inhalt, wie ihr Eingang sagt (§ 4 Abs 1 gilt nur, ‚soweit … rechtsverbindende Kraft zukommt‘). -/
theorem adr_inkraft_stimmt_daten :
    zaehle daten (inkraftStimmt rechtsgrundlagen) ja = 81 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) nein = 0 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) offen = 17 ∧
    (daten.filter fun k => inkraftStimmt rechtsgrundlagen k == offen && k.art == some .vereinbarung).length = 17 := by decide +kernel

/-- **Rechtssatz (Teil des Bundesgesetzblatts):** Alle 98 Kundmachungen stehen im richtigen Teil: bis 31. 12. 1996 im ungeteilten Bundesgesetzblatt (79), ab 1. 1. 1997 im Teil III (19); ein `nein` oder `offen` kommt nicht vor. -/
theorem teil_passt_daten :
    zaehle daten (teilPasst rechtsgrundlagen) ja = 98 ∧ zaehle daten (teilPasst rechtsgrundlagen) nein = 0 ∧ zaehle daten (teilPasst rechtsgrundlagen) offen = 0 := by decide +kernel

/-! ## Hinweise -/

/-- **Hinweis (Eingang):** 80 der 81 Widerrufe nennen die Vorschrift, die am Tag der Kundmachung galt (`ja`); **BGBl. Nr. 585/1990** nennt im RIS ‚Bundesgesetzblatt 1983‘ (`nein`; das gedruckte Stück sagt ‚1985‘: Kandidat für einen Schreibfehler im RIS, nicht gemeldet; ein Hinweis, kein Verstoß). Die 17 Sondervereinbarungen sind `offen` (haben keinen Eingang, nicht anwendbar). -/
theorem adr_eingang_passt_daten :
    zaehle daten (eingangPasst rechtsgrundlagen) ja = 80 ∧ zaehle daten (eingangPasst rechtsgrundlagen) nein = 1 ∧ zaehle daten (eingangPasst rechtsgrundlagen) offen = 17 ∧
    stellen daten (eingangPasst rechtsgrundlagen) nein = [alt 585 1990] ∧ (vo (alt 585 1990)).eingang = some ⟨2, 2, none, 1983⟩ ∧
    (daten.filter fun k => k.eingang == some ⟨2, 2, none, 1985⟩).length = 68 ∧ (daten.filter fun k => k.eingang == some ⟨2, 5, some 5, 1996⟩).length = 12 := by decide +kernel

/-- **Hinweis (Reihenfolge der Tage):** Bei allen 81 Widerrufen liegen das Schreiben nicht nach dem Außerkrafttreten, das Außerkrafttreten nicht nach dem Ausgabetag und die Kundmachung des Ministers nicht nach dem Ausgabetag (`ja`); die 17 Sondervereinbarungen sind `offen` (nicht anwendbar). Ein `nein` kommt nicht vor. Von den 81 nennen
24 ein Schreiben, 81 ein Außerkrafttreten (alle) und 7 eine Datierung der Kundmachung des Ministers. -/
theorem reihenfolge_daten :
    zaehle daten reihenfolgeStimmt ja = 81 ∧ zaehle daten reihenfolgeStimmt nein = 0 ∧ zaehle daten reihenfolgeStimmt offen = 17 ∧
    (daten.filter fun k => k.schreiben.isSome).length = 24 ∧ (daten.filter fun k => k.ausserKraft.isSome).length = 81 ∧ (daten.filter fun k => k.datiert.isSome).length = 7 := by decide +kernel

/-- **Hinweis (Kundmachung nach dem Inkrafttreten):** Bei 87 Kundmachungen liegt das Inkrafttreten nach dem Ausgabetag (`ja`); bei 11 davor oder am Ausgabetag (`nein`): zehn Sondervereinbarungen von 1995 und 1996 (BGBl. Nr. 564/1995, 565/1995, 649/1995, 652/1995, 723/1995, 724/1995, 795/1995, 46/1996, 47/1996, 407/1996)
und BGBl. III Nr. 162/2025 (M 368). Der Text der Kundmachung nennt das Inkrafttreten selbst (RIS-Kopf zum Beispiel: ‚Die Vereinbarung ist mit 25. Juli 1995 in Kraft getreten‘; M 368: ‚ab ihrer Unterzeichnung, jedoch frühestens ab 21. September 2025‘); das ist die Mitteilung eines völkerrechtlichen Inkrafttretens, **kein Satz über die innerstaatliche Verbindlichkeit**
(ob und wann die Sondervereinbarungen, Vereinbarungen der zuständigen Behörden, innerstaatlich verbindlich werden, ist nicht modelliert). Der Satz ist ein Hinweis, kein Rechtssatz; `nein` ist kein Verstoß, er zeigt nur die Verspätung. -/
theorem inkraft_nach_ausgabe_daten :
    zaehle daten inkraftNachAusgabe ja = 87 ∧ zaehle daten inkraftNachAusgabe nein = 11 ∧ zaehle daten inkraftNachAusgabe offen = 0 ∧
    stellen daten inkraftNachAusgabe nein = [alt 564 1995, alt 565 1995, alt 649 1995, alt 652 1995, alt 723 1995, alt 724 1995, alt 795 1995, alt 46 1996, alt 47 1996, alt 407 1996, drei 162 2025] := by decide +kernel

/-- **Hinweis (Ende der Geltung):** Von den zwei Kundmachungen mit einem Ende der Geltung im RIS und im Wortlaut stimmt BGBl. III Nr. 41/2025 (M 361: bis 31. 12. 2026) überein (`ja`); bei BGBl. III Nr. 162/2025 (M 368) steht in den authentischen Anlagen des Stücks ‚bis zum 20. September 2030‘ (am Original bestätigt), das RIS führt den 19. 9. 2030 (`nein`, Fehler im RIS, nicht gemeldet). Die übrigen 96 sind `offen`.
Die Geltungsdauer von M 361 (26. 3. 2025 bis 31. 12. 2026, 21 Monate) und M 368 (21. 9. 2025 bis 20. 9. 2030) liegt für die Grenze von fünf Jahren innerhalb (`ja`); für eine Grenze von einem Jahr nicht (`nein`). Die Grenze ist Eingabe, die Regel steht nicht im RIS. -/
theorem ende_und_laufzeit_daten :
    zaehle daten endeWieRis ja = 1 ∧ zaehle daten endeWieRis nein = 1 ∧ zaehle daten endeWieRis offen = 96 ∧ stellen daten endeWieRis nein = [drei 162 2025] ∧
    zaehle daten (laufzeitHoechstens 5) ja = 2 ∧ zaehle daten (laufzeitHoechstens 5) nein = 0 ∧ zaehle daten (laufzeitHoechstens 5) offen = 96 ∧
    zaehle daten (laufzeitHoechstens 1) ja = 0 ∧ zaehle daten (laufzeitHoechstens 1) nein = 2 := by decide +kernel

/-- **Hinweis (Grundlage zur Zeit):** Mit dem Tag der Umstellung der Anlagen A und B am 1. 7. 2001 (Wirkung der Änderung nach BGBl. III Nr. 96/2001) und ebenso am 1. 1. 2003 (BGBl. III Nr. 265/2002) passen alle 98 Kundmachungen (`ja`): 95 nennen eine Randnummer vor 2001, drei einen Abschnitt (BGBl. III Nr. 20/2003, 41/2025, 162/2025) danach;
keine liegt zwischen den beiden Tagen. Der Tag ist Eingabe, nicht im RIS belegt. -/
theorem grundlage_zur_zeit_daten :
    zaehle daten (grundlageZurZeit ⟨2001, 7, 1⟩) ja = 98 ∧ zaehle daten (grundlageZurZeit ⟨2003, 1, 1⟩) ja = 98 ∧
    zaehle daten (grundlageZurZeit ⟨2001, 7, 1⟩) nein = 0 ∧ zaehle daten (grundlageZurZeit ⟨2003, 1, 1⟩) nein = 0 ∧
    (daten.filter fun k => k.grundlage.any istAbschnitt).length = 3 ∧ (daten.filter fun k => k.grundlage.all (!istAbschnitt ·)).length = 95 ∧
    (daten.filter fun k => k.ausgabe.any fun a => Datum.le ⟨2001, 7, 1⟩ a && Datum.lt a ⟨2003, 1, 1⟩).length = 0 := by decide +kernel

/-- **Hinweis (Zahl der Vereinbarungen):** Bei allen 81 Widerrufen ist die Zahl der Fundstellen im Wortlaut die Zahl im Titel (21 nennen eine Zahl, bis ‚vierzehn‘; die übrigen widerrufen eine Vereinbarung); ein `nein` kommt nicht vor, die 17 Sondervereinbarungen sind `offen` (nicht anwendbar). -/
theorem zahl_stimmt_daten :
    zaehle daten zahlStimmt ja = 81 ∧ zaehle daten zahlStimmt nein = 0 ∧ zaehle daten zahlStimmt offen = 17 ∧
    (daten.filter fun k => k.zahlImTitel.isSome).length = 21 ∧ (daten.filter fun k => k.widerrufene.length > 1).length = 21 ∧
    (daten.map (·.widerrufene.length)).foldl (· + ·) 0 = 156 := by decide +kernel

/-- **Hinweis (kein doppelter Widerruf):** Keine der 156 widerrufenen Vereinbarungen wird von einer zweiten Kundmachung der Liste widerrufen (`ja` bei allen 81 Widerrufen; die Sondervereinbarungen `offen`). -/
theorem widerruf_einmal_daten :
    zaehle daten (widerrufEinmal daten) ja = 81 ∧ zaehle daten (widerrufEinmal daten) nein = 0 ∧ zaehle daten (widerrufEinmal daten) offen = 17 := by decide +kernel

/-- **Hinweis (Unterzeichnung):** Die sieben Sondervereinbarungen mit Unterzeichnungstagen (M 76, M 77, M 69, M 80, M 129, M 361, M 368) sind vor dem Ausgabetag unterzeichnet (`ja`); die übrigen 91 sind `offen` (keine Unterzeichnung gelesen oder nicht anwendbar). -/
theorem unterzeichnet_daten :
    zaehle daten unterzeichnetVorAusgabe ja = 7 ∧ zaehle daten unterzeichnetVorAusgabe nein = 0 ∧ zaehle daten unterzeichnetVorAusgabe offen = 91 ∧
    (daten.filter fun k => k.unterzeichnet.isSome).map (·.nummer) = [some "M76", some "M77", some "M69", some "M80", some "M129", some "M361", some "M368"] := by decide +kernel

/-! ## Konsistenz des Bestands -/

/-- **Konsistenz des Bestands (Jahrgang):** Der Jahrgang der Fundstelle ist das Jahr des Ausgabetags (alle 98). -/
theorem jahrgang_passt_daten :
    zaehle daten jahrgangPasst ja = 98 ∧ zaehle daten jahrgangPasst nein = 0 ∧ zaehle daten jahrgangPasst offen = 0 := by decide +kernel

/-- **Konsistenz des Bestands (ältere Vereinbarungen):** Jede widerrufene Vereinbarung ist älter als die Kundmachung des Widerrufs (`ja` bei allen 81, `offen` bei den 17 Sondervereinbarungen); die Fußnote ist bei den 67 Widerrufen mit Fußnote älter (`ja`), bei 31 `offen` (keine Fußnote, nicht anwendbar). -/
theorem aelter_daten :
    zaehle daten widerrufAelter ja = 81 ∧ zaehle daten widerrufAelter nein = 0 ∧ zaehle daten widerrufAelter offen = 17 ∧
    zaehle daten fussnoteAelter ja = 67 ∧ zaehle daten fussnoteAelter nein = 0 ∧ zaehle daten fussnoteAelter offen = 31 := by decide +kernel

/-- **Konsistenz des Bestands (Geltungsbereich):** Bei den 16 Sondervereinbarungen mit Staatenliste im Kopf des RIS ist kein Beitritt vor der Vereinbarung (`ja`), und bei den 8 davon, die auch Kundmachungen des Geltungsbereichs im Kopf führen (‚K – Geltungsbereich‘), sind das genau die Fundstellen der Staatenliste (`ja`); bei den anderen 8 steht die Vereinbarung selbst allein (`ja`, kein Geltungsbereich). Die 82
übrigen Kundmachungen sind `offen` (kein Beitritt gelesen). -/
theorem beitritt_daten :
    zaehle daten beitrittNichtAelter ja = 16 ∧ zaehle daten beitrittNichtAelter nein = 0 ∧ zaehle daten beitrittNichtAelter offen = 82 ∧
    zaehle daten geltungsbereichStimmt ja = 16 ∧ zaehle daten geltungsbereichStimmt nein = 0 ∧ zaehle daten geltungsbereichStimmt offen = 82 ∧
    (daten.filter fun k => !k.geltungsbereich.isEmpty).length = 8 := by decide +kernel

/-- **Konsistenz des Bestands (Seite des Widerrufs, keine Rechtsaussage):** Bei allen 81 Widerrufen passt die Seite zum Schreiben und zur Art (`ja`): 14 von Österreich, 13 von einem anderen Staat (darunter BGBl. Nr. 232/1996, ‚für obsolet erklärt‘ mit Schreiben), 54 ‚obsolet‘ ohne Schreiben; die 17 Sondervereinbarungen sind `offen`. -/
theorem adr_seite_passt_daten :
    zaehle daten seitePasst ja = 81 ∧ zaehle daten seitePasst nein = 0 ∧ zaehle daten seitePasst offen = 17 ∧
    (daten.filter fun k => k.seite == some .obsolet && k.schreiben.isSome).length = 0 := by decide +kernel

/-- **Konsistenz des Bestands (Staaten, keine Rechtsaussage):** Bei allen 89 Kundmachungen mit Staatenliste nennt sie Österreich und mindestens einen weiteren Staat, ohne Wiederholung (`ja`); bei den neun Sondervereinbarungen von 1995 und 1996 mit Staatenliste und Beitritten im Kopf des RIS sind die Staaten, deren
Beitritt in der Kundmachung selbst steht, genau die Staaten der Liste ohne Österreich (der Titel und der Kopf des RIS sind zwei Quellen). Neun Kundmachungen ohne Staatenliste sind `offen`. -/
theorem adr_staaten_passen_daten :
    zaehle daten staatenPasst ja = 89 ∧ zaehle daten staatenPasst nein = 0 ∧ zaehle daten staatenPasst offen = 9 ∧
    (daten.filter fun k => k.art == some .vereinbarung && k.staaten.isSome && !k.beitritte.isEmpty).length = 9 := by decide +kernel

/-- **Konsistenz des Bestands (Ressort, keine Rechtsaussage):** Bei allen 81 Widerrufen hat die kundmachende Stelle eine der drei Bezeichnungen des Bestands, und die Bezeichnung wechselt nur in der Reihenfolge der Zeit (`ja`): 64 ‚öffentliche Wirtschaft und Verkehr‘ (6. 3. 1990 bis 24. 11. 1995), 5 ‚Wissenschaft, Verkehr und Kunst‘ (21. 5. bis 21. 11. 1996),
12 ‚Wissenschaft und Verkehr‘ (22. 4. 1997 bis 9. 9. 1999); die 17 Sondervereinbarungen haben keine Stelle (`offen`). Die Zuständigkeit nach dem Bundesministeriengesetz ist nicht modelliert. -/
theorem adr_stelle_folgt_daten :
    zaehle daten (stelleFolgt daten) ja = 81 ∧ zaehle daten (stelleFolgt daten) nein = 0 ∧ zaehle daten (stelleFolgt daten) offen = 17 ∧
    (daten.filter fun k => k.art == some .vereinbarung && k.stelle.isNone).length = 17 := by decide +kernel

/-- **Ratsche (Felder des Wortlauts; kein Rechtssatz):** Die Verteilung der Seiten (14 Österreich, 13 andere, 54 obsolet), der Ressortbezeichnungen (64, 5, 12), der Grundlagen im ADR (56 nur Rn. 2010, 14 nur Rn. 10 602, 25 beide, 3 Abschnitt 1.5.1) und der Staaten (je Staat die Zahl der Kundmachungen, insgesamt 209 Namen in 89 Listen)
fällt mit jeder Änderung dieser Felder. Bei den Widerrufen belegt kein zweites Feld die Staaten und die Grundlage; die Ratsche hält sie fest. -/
theorem adr_felder_zaehlt :
    haeufig daten = [14, 13, 54, 64, 5, 12, 56, 14, 25, 3, 2, 30, 7, 13, 3, 11, 9, 4, 7, 5, 6, 6, 3, 5, 1, 2, 0, 2, 4, 0, 0, 0, 0, 0, 89, 209] := by decide +kernel

/-! ## Gegenproben (erfundene Kundmachungen) -/

/-- Inkrafttreten: Der Widerruf tritt am Folgetag der Ausgabe in Kraft (`ja`), am Ausgabetag oder später als der Folgetag nicht (`nein`); die Grenzen der Fassungen von § 4 (24. 5. 1985, 1. 1. 1997, 1. 1. 2004) schalten um, vor dem 24. 5. 1985 ist der Satz `offen`; eine Sondervereinbarung und ein Widerruf ohne Art oder ohne Ausgabetag sind `offen`. -/
theorem adr_inkraft_gegenproben :
    let ab := fun (a : Datum) (i : Datum) => inkraftStimmt rechtsgrundlagen { muster with ausgabe := some a, inkraft := i }
    inkraftStimmt rechtsgrundlagen muster = ja ∧
    ab ⟨1992, 8, 6⟩ ⟨1992, 8, 6⟩ = nein ∧ ab ⟨1992, 8, 6⟩ ⟨1992, 8, 8⟩ = nein ∧ ab ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ = ja ∧ ab ⟨2004, 2, 29⟩ ⟨2004, 3, 1⟩ = ja ∧
    ab ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ = ja ∧ ab ⟨2003, 12, 31⟩ ⟨2004, 1, 2⟩ = nein ∧ ab ⟨1996, 12, 31⟩ ⟨1997, 1, 1⟩ = ja ∧ ab ⟨1996, 12, 31⟩ ⟨1996, 12, 31⟩ = nein ∧
    ab ⟨1985, 5, 24⟩ ⟨1985, 5, 25⟩ = ja ∧ ab ⟨1985, 5, 23⟩ ⟨1985, 5, 24⟩ = offen ∧
    inkraftStimmt rechtsgrundlagen { muster with art := some .obsolet } = ja ∧ inkraftStimmt rechtsgrundlagen { muster with art := none } = offen ∧
    inkraftStimmt rechtsgrundlagen { muster with ausgabe := none } = offen ∧ inkraftStimmt rechtsgrundlagen musterV = offen ∧
    inkraftNachAusgabe muster = ja ∧ inkraftNachAusgabe { muster with inkraft := ⟨1992, 8, 6⟩ } = nein ∧ inkraftNachAusgabe { muster with inkraft := ⟨1992, 8, 5⟩ } = nein ∧
    inkraftNachAusgabe musterV = ja ∧ inkraftNachAusgabe { musterV with inkraft := ⟨1998, 12, 1⟩ } = nein ∧ inkraftNachAusgabe { muster with ausgabe := none } = offen := by decide +kernel

/-- Teil: vor dem 1. 1. 1997 ungeteilt, ab 1. 1. 1997 Teil III; Teil I und II `nein`; ohne Ausgabetag oder vor dem 24. 5. 1985 (keine Fassung) `offen`; auch der Teil des Bundesgesetzblatts II passt nicht. Der Jahrgang muss das Jahr des Ausgabetags sein. -/
theorem teil_gegenproben :
    let am := fun (t : BglTeil) (a : Datum) => teilPasst rechtsgrundlagen { muster with fundstelle := ⟨t, 1, a.jahr⟩, ausgabe := some a }
    teilPasst rechtsgrundlagen muster = ja ∧ teilPasst rechtsgrundlagen musterV = ja ∧
    am .alt ⟨1996, 12, 31⟩ = ja ∧ am .iii ⟨1996, 12, 31⟩ = nein ∧ am .alt ⟨1997, 1, 1⟩ = nein ∧ am .iii ⟨1997, 1, 1⟩ = ja ∧
    am .i ⟨1998, 1, 1⟩ = nein ∧ am .ii ⟨1998, 1, 1⟩ = nein ∧ am .iii ⟨2003, 12, 31⟩ = ja ∧ am .iii ⟨2004, 1, 1⟩ = ja ∧ am .alt ⟨2004, 1, 1⟩ = nein ∧
    am .alt ⟨1985, 5, 24⟩ = ja ∧ am .alt ⟨1985, 5, 23⟩ = offen ∧ teilPasst rechtsgrundlagen { muster with ausgabe := none } = offen ∧
    jahrgangPasst muster = ja ∧ jahrgangPasst { muster with fundstelle := alt 100 1991 } = nein ∧ jahrgangPasst { muster with ausgabe := none } = offen := by decide +kernel

/-- Eingang: § 2 Abs 2 BGBlG 1985 bis 31. 12. 1996 (`ja`), § 2 Abs 5 Z 5 des Bundesgesetzblattes 1996 von 1997 bis 2003; die jeweils andere Vorschrift oder ein anderes Jahr (1983) ist `nein`; ohne Eingang, ohne Ausgabetag, für eine Sondervereinbarung und nach 2003 (nicht erfasst) `offen`. -/
theorem adr_eingang_gegenproben :
    let am := fun (a : Datum) (e : Eingang) => eingangPasst rechtsgrundlagen { muster with ausgabe := some a, eingang := some e }
    eingangPasst rechtsgrundlagen muster = ja ∧
    am ⟨1996, 12, 31⟩ ⟨2, 2, none, 1985⟩ = ja ∧ am ⟨1997, 1, 1⟩ ⟨2, 2, none, 1985⟩ = nein ∧ am ⟨1997, 1, 1⟩ ⟨2, 5, some 5, 1996⟩ = ja ∧ am ⟨1996, 12, 31⟩ ⟨2, 5, some 5, 1996⟩ = nein ∧
    am ⟨2003, 12, 31⟩ ⟨2, 5, some 5, 1996⟩ = ja ∧ am ⟨2004, 1, 1⟩ ⟨2, 5, some 5, 1996⟩ = offen ∧ am ⟨1992, 8, 6⟩ ⟨2, 2, none, 1983⟩ = nein ∧
    am ⟨1992, 8, 6⟩ ⟨2, 3, none, 1985⟩ = nein ∧ am ⟨1992, 8, 6⟩ ⟨2, 2, some 5, 1985⟩ = nein ∧ am ⟨1985, 5, 23⟩ ⟨2, 2, none, 1985⟩ = offen ∧
    eingangPasst rechtsgrundlagen { muster with eingang := none } = offen ∧ eingangPasst rechtsgrundlagen { muster with ausgabe := none } = offen ∧
    eingangPasst rechtsgrundlagen { musterV with eingang := some ⟨2, 2, none, 1985⟩ } = offen := by decide +kernel

/-- Reihenfolge der Tage: Schreiben, Außerkrafttreten, Kundmachung des Ministers und Ausgabetag liegen in dieser Reihenfolge (`ja`); jede Umkehr `nein` (auch am selben Tag `ja`); ohne Paar `offen`. -/
theorem reihenfolge_gegenproben :
    reihenfolgeStimmt muster = ja ∧
    reihenfolgeStimmt { muster with schreiben := some ⟨1992, 6, 22⟩ } = nein ∧ reihenfolgeStimmt { muster with schreiben := some ⟨1992, 6, 21⟩ } = ja ∧
    reihenfolgeStimmt { muster with ausserKraft := some ⟨1992, 8, 7⟩ } = nein ∧ reihenfolgeStimmt { muster with ausserKraft := some ⟨1992, 8, 6⟩, schreiben := none } = ja ∧
    reihenfolgeStimmt { muster with datiert := some ⟨1992, 8, 7⟩ } = nein ∧ reihenfolgeStimmt { muster with datiert := some ⟨1992, 8, 6⟩ } = ja ∧
    reihenfolgeStimmt { muster with schreiben := none, ausserKraft := none, datiert := none } = offen ∧ reihenfolgeStimmt { muster with ausgabe := none } = ja ∧
    reihenfolgeStimmt { muster with ausgabe := none, schreiben := none } = offen ∧ reihenfolgeStimmt musterV = offen := by decide +kernel

/-- Widerrufene Vereinbarungen: Jede ist älter (`ja`); dieselbe oder eine spätere Fundstelle, auch im selben Jahrgang mit größerer Nummer, ist `nein`; im selben Jahrgang in einem anderen Teil `offen`; keine `offen`. Die Fußnote ebenso. Die Zahl im Titel: ohne Zahl eine Fundstelle (`ja`), zwei Fundstellen ohne Zahl `nein`, zwei mit der Zahl zwei `ja`. -/
theorem aelter_gegenproben :
    widerrufAelter muster = ja ∧ widerrufAelter { muster with widerrufene := [alt 100 1992] } = nein ∧ widerrufAelter { muster with widerrufene := [alt 101 1992] } = nein ∧
    widerrufAelter { muster with widerrufene := [alt 99 1992] } = ja ∧ widerrufAelter { muster with widerrufene := [alt 489 1977, alt 1 1993] } = nein ∧
    widerrufAelter { muster with widerrufene := [drei 1 1992] } = offen ∧ widerrufAelter { muster with widerrufene := [] } = offen ∧
    widerrufAelter { muster with widerrufene := [alt 489 1977, drei 1 1992] } = offen ∧
    fussnoteAelter muster = ja ∧ fussnoteAelter { muster with fussnote := some (alt 101 1992) } = nein ∧ fussnoteAelter { muster with fussnote := none } = offen ∧
    fussnoteAelter { muster with fussnote := some (drei 1 1992) } = offen ∧
    zahlStimmt muster = ja ∧ zahlStimmt { muster with widerrufene := [alt 1 1970, alt 2 1970] } = nein ∧
    zahlStimmt { muster with widerrufene := [alt 1 1970, alt 2 1970], zahlImTitel := some 2 } = ja ∧ zahlStimmt { muster with zahlImTitel := some 2 } = nein ∧
    zahlStimmt { muster with widerrufene := [] } = offen ∧ zahlStimmt musterV = offen := by decide +kernel

/-- Doppelter Widerruf: Ein Widerruf, dessen Vereinbarung ein anderer Widerruf der Liste auch nennt, ist `nein` (beide); derselbe Eintrag in derselben Kundmachung zählt nicht; ohne widerrufene Vereinbarung `offen`. -/
theorem widerruf_einmal_gegenproben :
    let a := muster
    let b := { muster with fundstelle := alt 101 1992 }
    let c := { muster with fundstelle := alt 102 1992, widerrufene := [alt 7 1970] }
    widerrufEinmal [a, c] a = ja ∧ widerrufEinmal [a, b] a = nein ∧ widerrufEinmal [a, b] b = nein ∧ widerrufEinmal [a, b, c] c = ja ∧
    widerrufEinmal [a, a] a = ja ∧ widerrufEinmal [a, { b with widerrufene := [alt 1 1970, alt 489 1977] }] a = nein ∧
    widerrufEinmal [a, { b with widerrufene := [] }] { a with widerrufene := [] } = offen := by decide +kernel

/-- Sondervereinbarung: Unterzeichnung (Österreich und andere Staaten) nicht nach dem Ausgabetag (`ja`, auch am selben Tag), danach `nein`; ohne Unterzeichnung `offen`. Ende der Geltung: gleich dem RIS `ja`, anders `nein`, fehlt eines `offen`. Laufzeit: vom Beginn der Geltung bis zum Ende höchstens `jahre` (genau fünf Jahre bis zum selben Kalendertag `ja`, einen Tag mehr `nein`; ohne Ende `offen`; ohne Beginn wird das Inkrafttreten genommen; ohne Ende im Wortlaut das Ende im RIS). -/
theorem vereinbarung_gegenproben :
    unterzeichnetVorAusgabe musterV = ja ∧ unterzeichnetVorAusgabe { musterV with unterzeichnet := some ⟨1999, 1, 19⟩ } = ja ∧
    unterzeichnetVorAusgabe { musterV with unterzeichnet := some ⟨1999, 1, 20⟩ } = nein ∧ unterzeichnetVorAusgabe { musterV with unterzeichner := [("Finnland", ⟨1999, 1, 20⟩)] } = nein ∧
    unterzeichnetVorAusgabe { musterV with unterzeichnet := none, unterzeichner := [] } = offen ∧ unterzeichnetVorAusgabe { musterV with ausgabe := none } = offen ∧
    endeWieRis musterV = ja ∧ endeWieRis { musterV with ausserRis := some ⟨2004, 1, 20⟩ } = nein ∧ endeWieRis { musterV with ausserRis := none } = offen ∧
    endeWieRis { musterV with geltungBis := none } = offen ∧
    laufzeitHoechstens 5 musterV = ja ∧ laufzeitHoechstens 4 musterV = nein ∧ laufzeitHoechstens 5 { musterV with geltungBis := some ⟨2004, 1, 20⟩ } = ja ∧ laufzeitHoechstens 5 { musterV with geltungBis := some ⟨2004, 1, 21⟩ } = nein ∧
    laufzeitHoechstens 5 { musterV with geltungBis := none } = ja ∧ laufzeitHoechstens 5 { musterV with geltungBis := none, ausserRis := none } = offen ∧
    laufzeitHoechstens 5 { musterV with geltungAb := none } = ja ∧ laufzeitHoechstens 4 { musterV with geltungAb := none } = nein ∧
    laufzeitHoechstens 5 { musterV with geltungAb := some ⟨1999, 1, 19⟩ } = ja ∧ laufzeitHoechstens 5 { musterV with geltungAb := some ⟨1998, 1, 19⟩ } = nein := by decide +kernel

/-- Grundlage im ADR: Eine Randnummer vor dem Tag der Umstellung und ein Abschnitt am Umstellungstag oder danach (`ja`), umgekehrt `nein`; mit beiden Randnummern `ja`, wenn beide vor der Umstellung stehen; ein gemischtes Paar `nein`; ohne Grundlage oder Ausgabetag `offen`. Die Wahl des Tags der Umstellung schlägt durch (die Kundmachung vom 19. 1. 1999 passt mit 1. 7. 2001 und 1. 1. 2003, mit 1. 1. 1999 nicht). -/
theorem grundlage_gegenproben :
    let u := (⟨2001, 7, 1⟩ : Datum)
    grundlageZurZeit u muster = ja ∧ grundlageZurZeit u musterV = ja ∧ grundlageZurZeit ⟨2003, 1, 1⟩ musterV = ja ∧ grundlageZurZeit ⟨1999, 1, 1⟩ musterV = nein ∧
    grundlageZurZeit u { muster with grundlage := ["Abschnitt 1.5.1"] } = nein ∧ grundlageZurZeit u { muster with grundlage := ["Rn. 2010", "Rn. 10602"] } = ja ∧
    grundlageZurZeit u { muster with grundlage := ["Rn. 2010", "Abschnitt 1.5.1"] } = nein ∧
    grundlageZurZeit u { muster with ausgabe := some ⟨2003, 2, 28⟩, fundstelle := drei 20 2003, grundlage := ["Abschnitt 1.5.1"] } = ja ∧
    grundlageZurZeit u { muster with ausgabe := some ⟨2003, 2, 28⟩, fundstelle := drei 20 2003 } = nein ∧
    grundlageZurZeit u { muster with ausgabe := some ⟨2001, 6, 30⟩, grundlage := ["Abschnitt 1.5.1"] } = nein ∧
    grundlageZurZeit u { muster with ausgabe := some ⟨2001, 7, 1⟩, grundlage := ["Abschnitt 1.5.1"] } = ja ∧
    grundlageZurZeit u { muster with grundlage := [] } = offen ∧ grundlageZurZeit u { muster with ausgabe := none } = offen := by decide +kernel

/-- Beitritte und Geltungsbereich: Kein Beitritt vor der Vereinbarung (die Vereinbarung selbst und spätere Kundmachungen `ja`, eine ältere `nein`, im selben Jahrgang in einem anderen Teil nicht entscheidbar, `ja`); die Kundmachungen des Geltungsbereichs sind genau die fremden der Staatenliste (`ja`), fehlt eine oder steht eine zu viel im Kopf, `nein`; ohne Staatenliste `offen`. -/
theorem beitritt_gegenproben :
    beitrittNichtAelter musterV = ja ∧ beitrittNichtAelter { musterV with beitritte := [("Belgien", drei 13 1999)] } = nein ∧
    beitrittNichtAelter { musterV with beitritte := [("Belgien", drei 14 1999)] } = ja ∧ beitrittNichtAelter { musterV with beitritte := [("Belgien", alt 1 1999)] } = ja ∧
    beitrittNichtAelter { musterV with beitritte := [("Belgien", drei 1 1998)] } = nein ∧ beitrittNichtAelter { musterV with beitritte := [] } = offen ∧
    geltungsbereichStimmt musterV = ja ∧ geltungsbereichStimmt { musterV with geltungsbereich := [] } = nein ∧
    geltungsbereichStimmt { musterV with geltungsbereich := [drei 25 1999, drei 30 1999] } = nein ∧
    geltungsbereichStimmt { musterV with geltungsbereich := [drei 30 1999] } = nein ∧
    geltungsbereichStimmt { musterV with beitritte := [("Finnland", drei 14 1999)], geltungsbereich := [] } = ja ∧ geltungsbereichStimmt { musterV with beitritte := [] } = offen := by decide +kernel

/-- Seite: ‚obsolet‘ genau bei der Art ‚obsolet‘ ohne Schreiben (`ja`); ein Widerruf mit der Seite ‚obsolet‘ oder eine ‚obsolet‘-Kundmachung ohne Schreiben mit der Seite eines Staates ist `nein`; eine ‚obsolet‘-Kundmachung mit Schreiben hat die Seite eines Staates (`ja`, BGBl. Nr. 232/1996), ein Widerruf ohne Schreiben darf die Seite
‚andere‘ haben; ohne Seite, ohne Art und bei einer Sondervereinbarung `offen`. -/
theorem adr_seite_gegenproben :
    let o := { muster with art := some .obsolet, schreiben := none }
    seitePasst muster = ja ∧ seitePasst { muster with seite := some .obsolet } = nein ∧ seitePasst { muster with seite := some .andere } = ja ∧
    seitePasst { o with seite := some .obsolet } = ja ∧ seitePasst o = nein ∧ seitePasst { o with seite := some .andere } = nein ∧
    seitePasst { muster with art := some .obsolet, seite := some .obsolet } = nein ∧ seitePasst { muster with art := some .obsolet, seite := some .andere } = ja ∧
    seitePasst { muster with schreiben := none, seite := some .andere } = ja ∧ seitePasst { muster with schreiben := none, seite := some .obsolet } = nein ∧
    seitePasst { muster with seite := none } = offen ∧ seitePasst { muster with art := none } = offen ∧ seitePasst musterV = offen ∧ seitePasst { musterV with seite := some .obsolet } = offen := by decide +kernel

/-- Staaten: Österreich, mindestens ein weiterer Staat, keine Wiederholung (`ja`); ohne Österreich, mit einem Staat allein oder mit einer Wiederholung `nein`; ohne Liste `offen`. Bei einer Sondervereinbarung müssen die Beitritte, die in der Kundmachung selbst stehen, die Staaten ohne Österreich sein (mehr, weniger oder andere sind `nein`); ohne
Beitritte, bei einem Beitritt in einer anderen Kundmachung und bei einem Widerruf gilt diese Bedingung nicht. -/
theorem adr_staaten_gegenproben :
    let eigen := fun (l : List (String × Bgbl)) (st : List String) => staatenPasst { musterV with beitritte := l, staaten := some st }
    staatenPasst muster = ja ∧ staatenPasst { muster with staaten := none } = offen ∧ staatenPasst { muster with staaten := some ["Deutschland"] } = nein ∧
    staatenPasst { muster with staaten := some ["Deutschland", "Frankreich"] } = nein ∧ staatenPasst { muster with staaten := some ["Österreich"] } = nein ∧
    staatenPasst { muster with staaten := some ["Österreich", "Deutschland", "Österreich"] } = nein ∧ staatenPasst { muster with staaten := some ["Österreich", "Deutschland", "Deutschland"] } = nein ∧
    staatenPasst { muster with staaten := some [] } = nein ∧ staatenPasst { muster with staaten := some ["Österreich", "Deutschland", "Frankreich"] } = ja ∧
    staatenPasst musterV = ja ∧ eigen [("Finnland", drei 14 1999), ("Belgien", drei 25 1999)] ["Finnland", "Österreich"] = ja ∧
    eigen [("Finnland", drei 14 1999)] ["Deutschland", "Österreich"] = nein ∧ eigen [("Finnland", drei 14 1999)] ["Finnland", "Belgien", "Österreich"] = nein ∧
    eigen [("Finnland", drei 14 1999), ("Belgien", drei 14 1999)] ["Finnland", "Belgien", "Österreich"] = ja ∧ eigen [("Finnland", drei 14 1999), ("Belgien", drei 14 1999)] ["Finnland", "Österreich"] = nein ∧
    eigen [] ["Deutschland", "Österreich"] = ja ∧ eigen [("Belgien", drei 25 1999)] ["Deutschland", "Österreich"] = ja ∧
    staatenPasst { muster with beitritte := [("Italien", drei 100 1992)] } = ja ∧ staatenPasst { musterV with art := some .widerruf, beitritte := [("Italien", drei 14 1999)], staaten := some ["Deutschland", "Österreich"] } = ja ∧
    staatenPasst { musterV with art := none, beitritte := [("Italien", drei 14 1999)], staaten := some ["Deutschland", "Österreich"] } = ja := by decide +kernel

/-- Ressort: Die Bezeichnungen des Bestands in der Reihenfolge der Zeit (`ja`); eine unbekannte Bezeichnung `nein`; eine spätere Kundmachung mit einem früheren Rang oder umgekehrt `nein` (beide beteiligten Kundmachungen); am selben Tag in beliebiger Reihenfolge `ja` (kein Wechsel feststellbar); ohne Stelle oder ohne Ausgabetag `offen`
(auch bei einer Sondervereinbarung). -/
theorem adr_stelle_gegenproben :
    let a := muster
    let b := { muster with fundstelle := alt 200 1996, ausgabe := some ⟨1996, 5, 21⟩, stelle := some "Wissenschaft, Verkehr und Kunst" }
    let c := { muster with fundstelle := alt 3 1997, ausgabe := some ⟨1997, 4, 22⟩, stelle := some "Wissenschaft und Verkehr" }
    let b1 := { b with ausgabe := some ⟨1997, 5, 1⟩ }
    let a1 := { a with ausgabe := some ⟨1998, 1, 1⟩ }
    let a2 := { a with ausgabe := some ⟨1996, 5, 21⟩ }
    let a3 := { a with ausgabe := some ⟨1996, 5, 22⟩ }
    let b2 := { b with ausgabe := some ⟨1992, 8, 5⟩ }
    let b3 := { b with stelle := some "Landwirtschaft" }
    stelleFolgt [a, b, c] a = ja ∧ stelleFolgt [a, b, c] b = ja ∧ stelleFolgt [a, b, c] c = ja ∧ stelleFolgt [c, b, a] a = ja ∧
    stelleFolgt [a, b1, c] b1 = nein ∧ stelleFolgt [a, b1, c] c = nein ∧ stelleFolgt [a, b1, c] a = ja ∧
    stelleFolgt [a1, b, c] a1 = nein ∧ stelleFolgt [a1, b, c] b = nein ∧ stelleFolgt [a2, b, c] a2 = ja ∧ stelleFolgt [a2, b, c] b = ja ∧
    stelleFolgt [a3, b, c] a3 = nein ∧ stelleFolgt [a3, b, c] b = nein ∧ stelleFolgt [a3, b, c] c = ja ∧ stelleFolgt [a, b2, c] b2 = nein ∧ stelleFolgt [a, b2, c] a = nein ∧
    stelleFolgt [a, b3, c] b3 = nein ∧ stelleFolgt [a, b3, c] a = ja ∧
    stelleFolgt [a, { b with stelle := none }, c] { b with stelle := none } = offen ∧ stelleFolgt [a, { b with ausgabe := none }, c] { b with ausgabe := none } = offen ∧
    stelleFolgt [a, { b with ausgabe := none }, c] a = ja ∧ stelleFolgt [a, musterV, c] musterV = offen ∧
    stelleFolgt [a, { c with stelle := some "öffentliche Wirtschaft und Verkehr" }] a = ja := by decide +kernel

/-- Fassungen: `lueckenlos` verlangt, dass jede Fassung am Tag vor dem Beginn der nächsten endet und nur die letzte kein Ende hat; eine Lücke (ein Tag fehlt), eine Überschneidung oder ein Ende der letzten Fassung bricht den Satz; `fassungAm` findet die Fassung am Grenztag und am Tag davor die vorige. -/
theorem adr_fassungen_gegenproben :
    let f1 : Fassung := ⟨"A", ⟨1985, 5, 24⟩, some ⟨1996, 12, 31⟩⟩
    let f2 : Fassung := ⟨"B", ⟨1997, 1, 1⟩, none⟩
    lueckenlos [f1, f2] = true ∧ lueckenlos [f1, { f2 with von := ⟨1997, 1, 2⟩ }] = false ∧ lueckenlos [f1, { f2 with von := ⟨1996, 12, 31⟩ }] = false ∧
    lueckenlos [f1] = false ∧ lueckenlos [f2] = true ∧ lueckenlos [] = true ∧ lueckenlos [f1, { f2 with bis := some ⟨2000, 1, 1⟩ }] = false ∧
    lueckenlos [{ f1 with bis := none }, f2] = false ∧
    (fassungAm [f1, f2] ⟨1996, 12, 31⟩).map (·.nor) = some "A" ∧ (fassungAm [f1, f2] ⟨1997, 1, 1⟩).map (·.nor) = some "B" ∧
    (fassungAm [f1, f2] ⟨1985, 5, 23⟩).map (·.nor) = none ∧ (fassungAm [f1, f2] ⟨1985, 5, 24⟩).map (·.nor) = some "A" := by decide +kernel

/-- `aelterAls` und `vorhandene`: derselbe Jahrgang und Teil vergleicht die Nummern, verschiedene Teile im selben Jahrgang sind nicht entscheidbar; `vorhandene` ist `offen` ohne Einzelergebnis, `nein` mit einem `false`, sonst `ja`. -/
theorem hilfen_gegenproben :
    aelterAls (alt 1 1990) (alt 2 1990) = some true ∧ aelterAls (alt 2 1990) (alt 1 1990) = some false ∧ aelterAls (alt 1 1990) (alt 1 1990) = some false ∧
    aelterAls (alt 9 1989) (alt 1 1990) = some true ∧ aelterAls (alt 1 1991) (alt 9 1990) = some false ∧ aelterAls (alt 1 1990) (drei 2 1990) = none ∧
    vorhandene [] = offen ∧ vorhandene [none, none] = offen ∧ vorhandene [some true] = ja ∧ vorhandene [some true, none, some true] = ja ∧
    vorhandene [some true, some false] = nein ∧ vorhandene [none, some false] = nein := by decide +kernel

/-! ## Handmutanten (je eine Angabe der echten Daten verändert) -/

/-- Handmutanten Inkrafttreten und Teil: Setzt man das Inkrafttreten des ersten Widerrufs (BGBl. Nr. 120/1990) einen Tag später, fällt `inkraftStimmt` (ein `nein`, 80 `ja`); setzt man den Ausgabetag von BGBl. III Nr. 41/2025 vor den 1. 1. 1997, fällt `teilPasst` (ein `nein`), und
`jahrgangPasst` fällt (die Ausgabe liegt nicht im Jahrgang); ein ungültiger Teil bei einer Kundmachung aus 1990 (Teil III) lässt `teilPasst` ein `nein` zählen. -/
theorem handmutanten_inkraft_teil :
    let d1 := aendere (alt 120 1990) (fun k => { k with inkraft := Datum.folgetag k.inkraft }) daten
    zaehle d1 (inkraftStimmt rechtsgrundlagen) nein = 1 ∧ zaehle d1 (inkraftStimmt rechtsgrundlagen) ja = 80 ∧ zaehle d1 inkraftNachAusgabe nein = 11 ∧
    let d2 := aendere (drei 41 2025) (fun k => { k with ausgabe := some ⟨1996, 12, 31⟩ }) daten
    zaehle d2 (teilPasst rechtsgrundlagen) nein = 1 ∧ zaehle d2 jahrgangPasst nein = 1 ∧
    let d3 := aendere (alt 120 1990) (fun k => { k with fundstelle := drei 120 1990 }) daten
    zaehle d3 (teilPasst rechtsgrundlagen) nein = 1 ∧ zaehle d3 (teilPasst rechtsgrundlagen) ja = 97 := by decide +kernel

/-- Handmutanten Eingang und Reihenfolge: Das Jahr im Eingang von BGBl. Nr. 585/1990 auf 1985 gesetzt macht `eingangPasst` überall `ja` (81, kein `nein`); ein falsches Jahr bei BGBl. Nr. 120/1990 (1984) zählt zwei `nein`; ein Schreiben nach dem Außerkrafttreten bei BGBl. Nr. 120/1990 lässt
`reihenfolgeStimmt` ein `nein` zählen, ein Außerkrafttreten nach dem Ausgabetag bei BGBl. Nr. 481/1992 ebenso. -/
theorem handmutanten_eingang_reihenfolge :
    let d4 := aendere (alt 585 1990) (fun k => { k with eingang := some ⟨2, 2, none, 1985⟩ }) daten
    zaehle d4 (eingangPasst rechtsgrundlagen) ja = 81 ∧ zaehle d4 (eingangPasst rechtsgrundlagen) nein = 0 ∧
    let d5 := aendere (alt 120 1990) (fun k => { k with eingang := some ⟨2, 2, none, 1984⟩ }) daten
    zaehle d5 (eingangPasst rechtsgrundlagen) nein = 2 ∧
    let d6 := aendere (alt 120 1990) (fun k => { k with schreiben := some ⟨1990, 1, 1⟩, ausserKraft := some ⟨1989, 12, 31⟩ }) daten
    zaehle d6 reihenfolgeStimmt nein = 1 ∧
    let d7 := aendere (alt 481 1992) (fun k => { k with ausserKraft := some ⟨1992, 8, 7⟩ }) daten
    zaehle d7 reihenfolgeStimmt nein = 1 ∧ zaehle d7 reihenfolgeStimmt ja = 80 := by decide +kernel

/-- Handmutanten widerrufene Vereinbarungen: Nimmt ein zweiter Widerruf (BGBl. Nr. 583/1990) die Vereinbarung des ersten (BGBl. Nr. 489/1977 von BGBl. Nr. 120/1990) in seine Liste, zählt `widerrufEinmal` zwei `nein` und `zahlStimmt` bei dem zweiten ein `nein` (die Zahl im Titel ist nicht
mehr die der Fundstellen); stünde eine widerrufene Vereinbarung nach dem Widerruf (BGBl. Nr. 1/2000), fällt `widerrufAelter`; eine Fußnote aus 2000 fällt bei `fussnoteAelter`. -/
theorem handmutanten_widerruf :
    let d8 := aendere (alt 583 1990) (fun k => { k with widerrufene := k.widerrufene ++ [alt 489 1977] }) daten
    zaehle d8 (widerrufEinmal d8) nein = 2 ∧ zaehle d8 zahlStimmt nein = 1 ∧
    let d9 := aendere (alt 120 1990) (fun k => { k with widerrufene := [alt 1 2000] }) daten
    zaehle d9 widerrufAelter nein = 1 ∧
    let d10 := aendere (alt 120 1990) (fun k => { k with fussnote := some (alt 1 2000) }) daten
    zaehle d10 fussnoteAelter nein = 1 := by decide +kernel

/-- Handmutanten Sondervereinbarungen: Streicht man eine Kundmachung des Geltungsbereichs bei BGBl. III Nr. 143/1998 (M 76), fällt `geltungsbereichStimmt` (ein `nein`); setzt man bei BGBl. III Nr. 14/1999 (M 80) einen Beitritt aus 1998, fällt `beitrittNichtAelter`;
das Ende der Geltung von M 361 einen Tag später macht `endeWieRis` zu zwei `nein`; die Unterzeichnung von M 76 nach der Kundmachung zählt bei `unterzeichnetVorAusgabe` ein `nein`; ein Abschnitt in einer Kundmachung aus 1990 zählt bei `grundlageZurZeit` ein `nein`. -/
theorem handmutanten_vereinbarung :
    let d11 := aendere (drei 143 1998) (fun k => { k with geltungsbereich := k.geltungsbereich.drop 1 }) daten
    zaehle d11 geltungsbereichStimmt nein = 1 ∧ zaehle d11 geltungsbereichStimmt ja = 15 ∧
    let d12 := aendere (drei 14 1999) (fun k => { k with beitritte := ("Belgien", drei 1 1998) :: k.beitritte }) daten
    zaehle d12 beitrittNichtAelter nein = 1 ∧
    let d13 := aendere (drei 41 2025) (fun k => { k with geltungBis := some ⟨2027, 1, 1⟩ }) daten
    zaehle d13 endeWieRis nein = 2 ∧ zaehle d13 (laufzeitHoechstens 2) nein = 1 ∧
    let d14 := aendere (drei 143 1998) (fun k => { k with unterzeichnet := some ⟨1998, 10, 1⟩ }) daten
    zaehle d14 unterzeichnetVorAusgabe nein = 1 ∧
    let d15 := aendere (alt 120 1990) (fun k => { k with grundlage := ["Abschnitt 1.5.1"] }) daten
    zaehle d15 (grundlageZurZeit ⟨2003, 1, 1⟩) nein = 1 := by decide +kernel

/-- Handmutanten Bestand: Eine doppelte Fundstelle bricht die Ratsche (`ohneDoppelteZahlen` `false`, 99 Kundmachungen); ohne den Ausgabetag eines Widerrufs sind die Sätze darüber `offen` (`inkraftStimmt` 80 `ja`, ein `offen` mehr); eine geänderte Art (Sondervereinbarung als Widerruf)
ändert die Zählung der Arten. -/
theorem handmutanten_bestand :
    let d16 := daten ++ [{ muster with fundstelle := alt 120 1990 }]
    d16.length = 99 ∧ ohneDoppelteZahlen (d16.map (fundZahl ·.fundstelle)) = false ∧
    let d17 := aendere (alt 120 1990) (fun k => { k with ausgabe := none }) daten
    zaehle d17 (inkraftStimmt rechtsgrundlagen) ja = 80 ∧ zaehle d17 (inkraftStimmt rechtsgrundlagen) offen = 18 ∧ zaehle d17 jahrgangPasst offen = 1 ∧
    let d18 := aendere (alt 564 1995) (fun k => { k with art := some .widerruf }) daten
    [Art.widerruf, .obsolet, .vereinbarung].map (fun a => (d18.filter (·.art == some a)).length) = [27, 55, 16] := by decide +kernel

/-- Handmutanten Felder des Wortlauts: BGBl. Nr. 232/1996 mit der Seite ‚obsolet‘ (der Fehler vor der Korrektur des Erzeugers) fällt bei `seitePasst`; BGBl. Nr. 564/1995 mit Frankreich statt dem Vereinigten Königreich fällt bei `staatenPasst` (der Kopf des RIS nennt das Vereinigte Königreich), ebenso BGBl. Nr. 120/1990 ohne Österreich; bei BGBl. Nr. 120/1990
fällt die Ressortbezeichnung ‚Landwirtschaft‘ (unbekannt) und ‚Wissenschaft und Verkehr‘ (zur falschen Zeit) bei `stelleFolgt`. Was kein zweites Feld belegt (Frankreich statt des Vereinigten Königreichs bei einem Widerruf, eine verkürzte Grundlage), fällt bei der Ratsche `adr_felder_zaehlt`. -/
theorem adr_handmutanten_felder :
    let d19 := aendere (alt 232 1996) (fun k => { k with seite := some .obsolet }) daten
    zaehle d19 seitePasst nein = 1 ∧ zaehle d19 seitePasst ja = 80 ∧
    let d20 := aendere (alt 564 1995) (fun k => { k with staaten := some ["Frankreich", "Österreich"] }) daten
    zaehle d20 staatenPasst nein = 1 ∧ zaehle d20 staatenPasst ja = 88 ∧
    let d21 := aendere (alt 120 1990) (fun k => { k with staaten := some ["Vereinigtes Königreich"] }) daten
    zaehle d21 staatenPasst nein = 1 ∧
    let d22 := aendere (alt 120 1990) (fun k => { k with stelle := some "Landwirtschaft" }) daten
    zaehle d22 (stelleFolgt d22) nein = 1 ∧ zaehle d22 (stelleFolgt d22) ja = 80 ∧
    let d23 := aendere (alt 120 1990) (fun k => { k with stelle := some "Wissenschaft und Verkehr" }) daten
    zaehle d23 (stelleFolgt d23) nein = 69 ∧ zaehle d23 (stelleFolgt d23) ja = 12 ∧
    let d24 := aendere (alt 120 1990) (fun k => { k with staaten := some ["Frankreich", "Österreich"] }) daten
    zaehle d24 staatenPasst nein = 0 ∧ (haeufig d24 == haeufig daten) = false ∧
    let d25 := aendere (alt 564 1995) (fun k => { k with grundlage := ["Rn. 2010"] }) daten
    (haeufig d25 == haeufig daten) = false := by decide +kernel

end AustrianLawLean.Gruppen.AdrKundmachungen
