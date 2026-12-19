# Nachreview ZPO Paket 18, Fix-Commit 92c2f172 (Branch zpo-18, Worktree austrian-law-lean-z18)

Nichts im Repo geändert, kein Gate, kein Vollbau, keine Mutation. Geprüft mit `lake env lean` (nur Testdateien unter /tmp/claude-1000/zz/, 2 s je Lauf) und mit den RIS-PDFs der drei Änderungsgesetze (BGBl. 135/1983, 71/1986, 628/1991; Spaltenweise mit pdftotext gelesen) sowie den Rechtssätzen im Zwischenspeicher `.ris-cache/judikatur/dok` (kein neuer RIS-Abruf).

## Ergebnis in Kürze

Die Zuordnung der Ziffern zu ZPO-Paragraphen stimmt vollständig (Klasse 1: nichts gefunden). Die Rechtssatz-Zitate sind wörtlich, Gericht/Aktenzeichen/Datum/ECLI stimmen. Befunde 1 bis 7 des ersten Reviews sind im Kern behoben. Neu gefunden: ein Modellfehler beim Vorrang von Art. 17 § 2 Abs 6 (Klasse 2) und einige Klasse-3/4-Punkte.

## Befunde

1. **Klasse 2**, `Uebergang1973Bis1991.lean:487` (`art17p2Abs6Anwendung`) und `:389ff` (Bereichsliste von `art17p2Abs6`): Die §§ 448 bis 453a ZPO (Art. IV Z 75) kommen in keiner Regel vor, die für eine Klage ab dem 1. 1. 1986 etwas sagt. Abs 3 gilt nur für Klagen vor dem 1. 1. 1986 (`.vor ⟨1986,1,1⟩`), und die Bereichsliste von Abs 6 enthält 448 bis 453a nicht. Nach dem Wortlaut („im übrigen ist dieses Bundesgesetz auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 1983 eingelangt ist“) gilt für solche Klagen die neue Fassung über Abs 6. Gemessen: `art17p2Abs6Anwendung (zpo 449) .klageEingelangt (kt 1990 1 1) .nein = nichtGeregelt` (richtig wäre `besteht`). Auch für Klagen 1983 bis 1985 mit Antrag auf bedingten Zahlungsbefehl (Abs 3 sagt dann nur „folgt allein nichts“) liefert Abs 6 `nichtGeregelt`. Der Satz `art17p2Abs6_nachrangig` (`:749`, `zpoAbs 450 1 … = .nichtGeregelt`) hält den Fehler fest, und sein Doc-Kommentar behauptet, Abs 6 erfasse §§ 448ff „gar nicht erst“, ohne zu sagen, dass das für Klagen ab 1986 falsch ist. Dazu inkonsistent: Doc von `art17p2Abs6Anwendung` spricht von Abs 1 bis 4, der von `art17p2Abs6_nachrangig` von Abs 1 bis 3. Richtig: 448 bis 453a (`Bereich.von "ZPO" 448 "" 453 "a"`) in `art17p2Abs6.bereiche` aufnehmen und Abs 3 (und Abs 4) aus `art17p2VorrangRegeln` nehmen oder die Vorrangprüfung auf das Fenster der Vorrangregel einschränken; Beispielsatz für Klage 1990 ergänzen.
2. **Klasse 3**, `Uebergang1973Bis1991.lean:487`: Der Vorrang prüft nur `Regel.nennt` (Zeichenkette bei `Bereich.stelle`). Eine Anfrage wie `.stelle "BGBl. Nr. 135/1983" "Art. II Z 9"` (statt der Regel-Angabe „Art. II Z 8 bis 10“) fällt am Vorrang vorbei und bekommt aus `Bereich.ganz` von Abs 6 `besteht`. Das ist die Grenze der Stellen-als-Wortlaut-Modellierung, im Doc nicht erwähnt. Für ZPO-Paragraphen kein Problem (die Aufstellung stimmt, siehe unten).
3. **Klasse 3**, `Uebergang2002Bis2006.lean:311` (`art16Abs3Satz2`) und `:319` (`Satz3`): Satz 2 nennt den ganzen § 64 (Ausnahme „Abs. 1 Z 5“ nur im Kommentar), Satz 3 nennt `§ 64 Abs. 1`. Eine Anfrage `zpoAbs 64 1` bekommt von beiden Regeln `besteht` (`neueFassungAnzuwenden` und `ergaenzenderAntragNoetig`); für Z 5 ist die erste Antwort falsch, für die übrigen Ziffern von Abs 1 die zweite. Obermenge ist im Doc und im Baustein ausgewiesen (`UebergangRegel.lean:20`), der Widerspruch bleibt für Abs 1 aber sichtbar. Klasse 3, weil dokumentiert; ein eigener Satz zu `zpoAbs 64 1` (beide Regeln besteht, Hinweis) fehlt.
4. **Klasse 3**, `Uebergang1973Bis1991.lean:348` (`art17p2Abs4Satz2`): `Bereich.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)"` ist für keine ZPO-Anfrage (`zpo 449`) erreichbar. Gleiches in `Uebergang2002Bis2006.lean:347, 355` (Schiedsverfahren/Schiedsvereinbarung, „bisher geltende Bestimmungen“, kein Paragraph genannt). Textgetreu, aber derselbe Befund wie im ersten Review (1), nur in diesen drei Regeln noch nicht aufgelöst; im Baustein-Abschnitt „Annahmen“ nicht eigens genannt.
5. **Klasse 3**, `Uebergang1973Bis1991.lean:190` (`art17p2Abs1Z4`): `Bereich.p "ZPO" 78` für „Art. IV Z 18: An die Stelle des Abs. 2 des § 78“; die übrigen Regeln lösen den Absatz auf (z. B. `⟨73⟩ Abs 2`). Obermenge (Abs 1 wird mit erfasst), uneinheitlich. Richtig: `Bereich.pa "ZPO" 78 "" 2`.
6. **Klasse 3**, `Uebergang1973Bis1991.lean:62` (Rechtsprechung, RS0042434 bei Art. 8 § 2 Z 1): Der Rechtssatz betrifft § 56 Abs 2 JN (Art. I Z 2 der Zivilverfahrens-Novelle 1986, JN, nicht ZPO) und steht bei einer `@nicht-modelliert`-Regel. Die „Einordnung“ behauptet, er bestätige „Ereignis `klageAngebracht`, der 28. Februar zählt nicht“; es gibt dafür keine Regel im Modul, und der Gesetzestext (Art. VIII § 2 Z 1: „Klagen, die nach dem 28. Feber 1986 eingebracht werden“, im PDF gelesen) sagt „eingebracht“, nur der Rechtssatz sagt „angebracht“. Das widerspricht der Trennung angebracht/eingebracht, die der Baustein selbst führt. Richtig: Einordnung auf „Rechtssatz zur JN, nicht modelliert; er sagt ‚angebracht‘, der Wortlaut ‚eingebracht‘“ kürzen, oder streichen.
7. **Klasse 3**, Sätze nach Inhalt der Bereichslisten (`…_grenzen`, z. B. `Uebergang1973Bis1991.lean:505`): Die Richtung „Eintrag fehlt“ oder „Eintrag vertauscht“ fällt auf (`bereiche.contains` je Eintrag, plus Anfragen mit dem Nachbarn außerhalb). Ein *zusätzlicher* Eintrag, der keinen Nachbarn eines vorhandenen Eintrags betrifft (z. B. `Bereich.p "ZPO" 12` in `art17p2Abs1Z5`), fällt nicht auf; es gibt keine Gleichheit der Liste als Menge (bewusst wegen der Zählsatz-Kritik). Umsortieren fällt zu Recht nicht auf (ohne Bedeutung, `any`). Zählsätze, `length`, `getD`, Tautologien (`rfl`) und doppelte Zeilen in Sätzen: nicht mehr vorhanden (programmatisch geprüft: keine doppelte Zeile in irgendeinem Satz der sechs Module). Die Angaben „(n verschiedene)“ in den `…_stichtage_gueltig`-Kommentaren stimmen (5, 8, 11, 7, 14), und jeder Stichtag in den Regeln steht in der Liste und umgekehrt (geprüft); die Liste ist aber eine von Hand kopierte zweite Ablage der Daten (Klasse 4).
8. **Klasse 4**, `Uebergang1973Bis1991.lean:749` Doc von `art17p2Abs6_nachrangig`: „Abs 1 bis 3“ gegenüber „Abs 1 bis 4“ in `art17p2VorrangRegeln` (`:479`) und im Doc von `art17p2Abs6Anwendung`; siehe 1.
9. **Klasse 4**, `UebergangsbestimmungenZPO.lean:94–145`: das ältere Sammelmodul nimmt weiter `Datum` statt `KalenderTag` (z. B. `inKraft118Nr2013 (t : Datum)`). Nicht Teil des Fixes (der benennt nur die Module Uebergang*), daher nur Hinweis.

## Prüfung nach den sechs Punkten

### 1. Ziffern von Art. IV ZVN 1983, Art. II 1986, Art. XXXI 1991

Jede der 132 Ziffern von Art. IV (BGBl. 135/1983) wurde aus dem PDF (spaltenweise Textlesung) in „§ und Absatz“ aufgelöst und mit den Bereichslisten der Regeln verglichen, programmatisch je Paragraph (Absätze von Hand an den Zweifelsfällen). Verglichen wurden alle Ziffernlisten von Art. 17 § 2 Abs 1 Z 2 bis Z 10 und Abs 2 Satz 1 (zusammen etwa 100 Ziffern) und die Restmenge für Abs 6 (Ziffern, die in keiner Liste stehen: 1, 2, 4 bis 11, 21 bis 23, 26 bis 31, 36, 37, 40 bis 51, 65 bis 69, 71, 73, 74, 76, 82, 89, 104, 105, 119, 121 bis 125, 127, dazu die lit. b/c-Teile von Z 64, 70, 72, 83). Ergebnis: **keine Abweichung** bei Paragraph und Absatz. Stichproben der Absatz-Ebene: Z 13 lit. a/b = § 64 Abs 1/3, Z 64 lit. a = § 377 Abs 1 (Z 2) und lit. b = Abs 2 (Abs 6), Z 70 lit. a = § 423 Abs 2 (Z 5) und lit. b = Abs 3 (Abs 6), Z 72 lit. a = § 440 Abs 2/3 (Abs 6) und lit. b = Abs 6 (Z 6), Z 83 lit. a/b/c = § 477 Abs 1/2/3 (Z 7 und Abs 6), Z 100 = § 507 Abs 1/2, Z 114 = § 526 Abs 2/3, Z 94 = § 500 Abs 2 bis 4, Z 96 = § 502 Abs 2 bis 5, Z 39 lit. b = § 235 Abs 5, Z 18 = § 78 Abs 2, Z 75 = §§ 448 bis 453a. Art. II Z 5, 6, 7 (1986) = § 517, § 518 Abs 3, § 521 Abs 2 richtig. Art. XXXI Z 1 = § 27 Abs 2, Z 2 = § 50 (Abs 1 und 2) richtig. Der Abgleich der Abs-6-Liste gegen die Restmenge ergab nur Abweichungen, die von meinem Parser stammen (Buchstaben „a)“ als Paragraphenzusatz, § 260/§ 377 usw. von den lit.-Teilen) und die ich einzeln nachgelesen habe; keine echte Abweichung. Lücke: Z 75 (§§ 448 bis 453a) in Abs 6, siehe Befund 1 (das ist eine Modellfrage, keine Zuordnungsfrage).

### 2. Rechtssätze (alle Zitate gegen `.ris-cache/judikatur/dok` geprüft)

Wortlaut in »…« ist in allen neun Fällen ein wörtlicher Ausschnitt des Rechtssatztextes (nach Zusammenziehen der Leerzeichen); Gericht OGH, Aktenzeichen (erste zwei), Datum und ECLI stimmen mit den Metadaten überein:
* RS0041612 (Z 8): passt (Fällungstag = Tag der Beschlussfassung im Senat).
* RS0041546 (Z 8): passt (vorbehaltenes Urteil, Tag der tatsächlichen Fällung).
* RS0041775 (Z 8): passt (Art. IV Z 98 = § 505 Abs 1, in Z 8 enthalten; § 416 Abs 2 Klammerzitat).
* RS0008691 (Z 8): passt.
* RS0039411 (Z 3): passt (Z 39 lit. b = § 235 Abs 5; „gestellten Anträgen“).
* RS0036529 (Abs 6): passt (§ 575 Abs 2 = Z 125, in Abs 6; „Klage bzw Kündigung nach dem 30. 4. 1983 eingelangt“ deckt das Ereignis; die Annahme „Kündigung wie Klage“ steht im Doc).
* RS0036541 (Abs 2 Satz 1): passt (Art. II Z 51, JN, Grenze der Wirkung).
* RS0042434 (Art. 8 § 2 Z 1): Wortlaut richtig, aber Zuordnung und „Einordnung“ schwach, siehe Befund 6.
* RS0116835 (Art. 96 Z 6): passt (§ 508 Abs 1 steht in Z 6; Klage vor dem 1. 1. 2002 / Entscheidung zweiter Instanz nach dem 31. 12. 2001).
Der Satz im Modul „Normabfragen … ergaben 0 Treffer“ ist jetzt mit Abfragedatum belegt (die Aussage aus Befund 7b des ersten Reviews ist behoben).

### 3. `art17p2Abs6Anwendung`

Nachrangigkeit funktioniert für die Ziffern der Absätze 1 und 2: `zpo 11` und `zpoAbs 27 2` bei Klage 1990 = `besteht`, `zpoAbs 223 1`, `zpoAbs 521 2`, `zpoAbs 28 1` = `nichtGeregelt`, Stellen wie „Art. II Z 8 bis 10“ = `nichtGeregelt` (nur mit genau der Regel-Zeichenkette, Befund 2). Falsche Antworten: Befund 1 (§§ 448 bis 453a), sonst keine gefunden. Das Ereignis der Vorrangregel spielt bewusst keine Rolle (Doc sagt es); für Abs 1 bis 2 ist das vertretbar (diese Regeln regeln ihre Ziffern abschließend), für Abs 3 und 4 nicht (Abs 3 regelt nur Klagen vor 1986; Abs 4 betrifft nur Bagatellverfahren, seine Paragraphen 464/2, 501, 521/2 stehen aber ohnehin in Abs 1 Z 7).

### 4. Ereignisse und KalenderTag

* `klageEingebracht` kommt nur in `art18p3` (`Uebergang2009Bis2018.lean:256`, Text: „… bei Gericht eingebracht wird“, Kopf nennt es `:82`) vor; alle übrigen Regeln verwenden das Wort des Textes (angebracht → `klageAngebracht`, eingelangt → `klageEingelangt`, `antragEingebracht` bei Art. 32 § 4 Abs 1 2003 für „verfahrenseinleitende Antrag … eingebracht“, `antragAngebracht` bei Art. 8 Abs 1 Satz 2 1995, `antragEingelangt` bei Art. 14 Abs 2 2009). Gegen die Zitate der Modulköpfe geprüft: keine Regel nimmt ein anderes Wort als der Text. Der Baustein erklärt „Klage“ = „verfahrenseinleitender Antrag“ ausdrücklich (`UebergangRegel.lean:12`, `:152`). Konsistent. Einzige Unstimmigkeit: Befund 6 (Prosa zu RS0042434).
* KalenderTag: alle Regel-Parameter der Module Uebergang1973Bis1991 (`:437, 445, 453, 463, 470, 476`), 1989 (`:376, 384, 389, 394, 408`), 1994Bis2001 (`:420, 432`), 2002Bis2006 (`:113, 230`), 2009Bis2018 (`:266`) sind `KalenderTag`; kein `Datum`-Parameter mehr (nur im älteren `UebergangsbestimmungenZPO`, Befund 9). `kt` mit `decide` als Beweis.

### 5. Sätze

Siehe Befund 7. Keine Zählsätze, keine Tautologien, keine Duplikate (maschinell über alle Sätze geprüft). Bereiche werden über `bereiche.contains` und über Anfragen angesprochen, nicht über Positionen.

### 6. Absatz als `Par`

Getestet mit Lean (alles wie erwartet):
* `zpoAbs 500 2` → `besteht` (art96Z6, Entscheidung zweiter Instanz 2002-01-01), `zpoAbs 500 1` → `nichtGeregelt`, `zpo 500` → `nichtGeregelt` (Anfrage ohne Absatz erfasst Absatz-Regel nicht; so im Doc des Bausteins), `zpoAbs 528 2` → `besteht`.
* `zpoAbsZ 54 1 "a"` (art39Abs2, 2011-01-01) → `besteht`, `zpoAbs 54 1` → `nichtGeregelt`, `zpo 54` → `nichtGeregelt`. Abs. 1 und Abs. 1a werden unterschieden (zusätzlich bewiesen in `bereich_absatz_beispiele`, `UebergangRegel.lean`).
* `zpo 460` und `zpoAbs 460 1` (art11Abs2, § 460 Z 2/Z 4, ganzer Paragraph) → `besteht`; `zpoAbs 252 2` → `besteht`, `zpoAbs 252 1` → `nichtGeregelt`; `zpoAbs 501 1` (art16Abs8Satz1, Abs 1 erster Satz) → `besteht`, `zpoAbs 501 2` → `nichtGeregelt`.
* `Par.le` ordnet Absätze mit Zusatz (1 < 1a < 2) wie Paragraphen. Der Baustein-Doc nennt die Grenze (Obermenge) ausdrücklich.
Damit ist Befund 1 des ersten Reviews behoben; Restpunkte siehe Befund 3 bis 5.

## Nicht geprüft

Gate, Vollbau, Mutation, Stellen-/Hinweis-Werkzeug; BGBl-Texte von 1989, 1997, 2001, 2002, 2004, 2009, 2010 (nur Zitate der Modulköpfe als Quelle, keine PDF-Zuordnung nötig, da dort die Paragraphen im Text der Übergangsbestimmung selbst stehen); Art. 8 § 1/§ 3 der Novelle 1986 (nicht im Modul; ob das RIS sie unter ZPO Art. 8 führt, nicht nachgesehen).
