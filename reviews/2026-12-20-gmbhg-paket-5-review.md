## Review GmbHG Paket 5

Danke! Gate: alles grün (`stellen` war nur rot, weil der Text von § 24 FBG im Zwischenspeicher fehlte; nachgeladen, jetzt 104/104, 174/174, 0/0). Das unabhängige Review hat 15 Befunde; bitte als Fix-Commit:

1. **Klasse 1/2, `fusion84`** (`Aufloesung84.lean:254`): 0 Ja / 0 Nein ergibt `.besteht`, weil `UmgrStG.Gesellschaftsrecht.beschlussGmbH` 0:0 als `zustande` rechnet (dort `(0+0)*3 > 0*4` ist falsch). Bitte nicht über diese Funktion rechnen oder die Nullfälle abfangen (wie in `mehrheit98`), Beispiel 0:0 ergänzen; die Abweichung zu `beschlussGmbH` als Satz festhalten (das UmgrStG-Modul nicht ändern).
2. **Klasse 2, Umkehrschlüsse ohne Textgrundlage → `nichtGeregelt`**: `ersteZwangsstrafe125` (`Schlussbestimmungen121.lean:264`, § 24 Abs 3/4 FBG: Ordnungsvorschrift bzw. „kann … wenn“); `fassungAnzuwenden125` `.vorBBG2011` (Z. 441); `disqualifiziert127` vor 2024 (Z. 570, Abs 28 ohne „nur“; Abweichungssatz dann als Lesart kennzeichnen); `amtswegig88` (`Aufloesung84.lean:420`).
3. **Klasse 2, `solcheGesellschaft127`** (Z. 575): `none` vor 1. 3. 2014, die Gründungsprivilegierung gab es seit 1. 7. 2013 (Abs 12, 14).
4. **Klasse 2, `fehlendeAngaben107`** (`AuslaendischeGesellschaften107.lean:309`): Angaben nach §§ 3 und 5 FBG fehlen ohne Ausweis – rechnen oder als Teilstelle/`@nicht-modelliert` begründen.
5. **Klasse 2, `sicherheit96`** (`Verschmelzung96.lean:338`): Ausnahmen § 226 Abs 2 und 3 AktG (Deckungsmasse, Schuldverschreibungen) fehlen.
6. **Klasse 3**: `ernennung89` (`Liquidation89.lean:343`, RS0132583) und `sonstigerGrund84` (`Aufloesung84.lean:310`, RS0114677) machen aus „ist nicht Maßstab“ ein `ausgeschlossen`; Schuldenberichtigung in `verteilung91` als notwendige Bedingung ohne Textgrundlage (Lesart ausweisen oder lösen); `verbot89` (`Liquidation89.lean:440`) „keine Anwendung“ ist `ausgeschlossen`/eigener Fall, nicht `nichtGeregelt`; reine Entfaltungssätze (`verweisung96_umfang`, `inKraftAb127_tage`, `sperrfrist91_wie_74`, `anteil91_wie_82`) streichen oder mit Inhalt füllen (auch aus der Modultabelle).
7. **Klasse 4**: Überschrift `Liquidation89.lean:143` („statt Entlastung“), Docstring `wahlNichtig127_und_30`, `Verfahren102.lean:123` „KWG außer Kraft“ als Lesart kennzeichnen.

Nach dem Fix-Commit hole ich den Stand, prüfe die Stellen, lasse das Gate laufen und merge.

<details><summary>Vollständiger Review-Bericht</summary>

# Review GmbHG Paket 5 (PR #1184, Head 4ac103fc), 20. 12. 2026

## Befunde

1. **Klasse 1/2, § 84 Abs 1 Z 3 (`p84/abs1/z3`), `Aufloesung84.lean:254` (`fusion84`).** `fusion84 0 0 true = .besteht`, denn `UmgrStG.Gesellschaftsrecht.beschlussGmbH 0 0 true` gibt `.zustande` (Bedingung `(0+0)*3 > 0*4` ist falsch). Das Modul weicht in `Verschmelzung96.mehrheit98` selbst davon ab (0 Stimmen = `ausgeschlossen`), nutzt hier aber die fehlerhafte Funktion. Richtig: `mehrheit98`/`beschluss98` verwenden oder Eingaben ohne Ja-Stimme abfangen (`none`/nicht `besteht`); Beispiel `fusion84_beispiele` (Z. 512) deckt 0:0 nicht ab.
2. **Klasse 2, § 24 Abs 3 und 4 FBG über § 125 Satz 2 (`p24/abs3/satz1`, `p24/abs4`), `Schlussbestimmungen121.lean:264` (`ersteZwangsstrafe125`).** Ohne Androhung/Zwangsstrafverfügung und bei „nicht naheliegend“ gibt die Funktion `.ausgeschlossen`. Abs 3 („ist … aufzufordern“) ist eine Ordnungsvorschrift ohne genannte Rechtsfolge, Abs 4 („kann … wenn … naheliegt“) nennt keine notwendige Bedingung. Das ist ein Umkehrschluss. Richtig: `nichtGeregelt` (oder `offen` als Lesart); `ausgeschlossen` nur mit Textgrundlage.
3. **Klasse 2, § 127 Abs 10 (`p127/abs10`), `Schlussbestimmungen121.lean:441` (`fassungAnzuwenden125`, Zweig `.vorBBG2011`).** Die frühere Fassung gilt für Verstöße vor 2011 `ja`; der Text sagt das nicht (Umkehrschluss aus Abs 10, im Docstring als „Annahme“, aber als feste `ja`/`nein`-Antwort). Richtig: `offen` (Lesart) oder `nichtGeregelt`.
4. **Klasse 2, § 127 Abs 28 (`p127/abs28`), `Schlussbestimmungen121.lean:570` (`disqualifiziert127`).** Vor dem 1. 1. 2024 rechtskräftige Verurteilungen geben `.nein`. Abs 28 sagt „sind auf Verurteilungen anzuwenden, deren Rechtskraft nach … eingetreten ist“, kein „nur“. Der Satz `disqualifiziert127_abweichung` trägt die Abweichung zu `disqualifiziert15` also nur unter dieser Lesart. Richtig: Lesart als Eingabe/`offen` oder Ergebnis „Tatbestand nicht anzuwenden“ als eigener Ausgang. Gleiches gilt schwächer für `wahlNichtig127` (Wahl vor 2018: `nichtGeregelt`, hier in Ordnung).
5. **Klasse 2, § 127 Abs 30 Satz 1 (`p127/abs30/satz1`), `Schlussbestimmungen121.lean:575` (`solcheGesellschaft127`).** Eintragung vor dem 1. 3. 2014 gibt `none` („unmögliche Eingabe“). Gründungsprivilegierte Gesellschaften gab es seit 1. 7. 2013 (Abs 12, Abs 14 regeln Altfälle ausdrücklich), die Eingabe ist also möglich. Richtig: `some .offen` oder `nichtGeregelt`, nicht `none`.
6. **Klasse 2, § 107 Abs 5 Satz 1 (`p107/abs5/satz1`), `AuslaendischeGesellschaften107.lean:309` (`fehlendeAngaben107`).** Die Angaben „gemäß §§ 3 und 5 FBG“ sind nicht gelesen und nicht modelliert (Docstring), aber die Stelle ist weder `@nicht-modelliert` noch teilweise gekennzeichnet; der Satz `fehlendeAngaben107_beispiele` meldet „nichts fehlt“. Richtig: Teil-Stelle als `@nicht-modelliert` führen oder die FBG-Angaben als Eingabe/Liste aufnehmen.
7. **Klasse 2, § 96 Abs 2 mit § 226 Abs 2 und 3 AktG, `Verschmelzung96.lean:338` (`sicherheit96`).** Ausnahme des Abs 2 (Gläubiger mit Deckungsmasse) und Abs 3 (Schuldverschreibungen) sind weder Eingabe noch Annahme noch `@nicht-modelliert`; `sicherheit96` kann für solche Gläubiger `besteht` geben. Richtig: Eingabe `deckungsmasse` mit Ausschluss oder ausdrücklicher Hinweis im Kopf.
8. **Klasse 2, § 88 Abs 3 Satz 1 (`p88/abs3/satz1`), `Aufloesung84.lean:420` (`amtswegig88`).** Ohne Wiederholung mit Frist und Beisatz sowie vor Fristablauf gibt die Funktion `ausgeschlossen`. Der Text ordnet nur an, die Aufforderung zu wiederholen und danach (Ankündigung) einzutragen; „erst nach Ablauf“ und „nur nach Wiederholung“ stehen nicht im Wortlaut (Umkehrschluss). Richtig: `nichtGeregelt` vor Ablauf und ohne Wiederholung, oder als Lesart kennzeichnen.
9. **Klasse 3, § 89 Abs 2 Satz 2 (`p89/abs2/satz2`), `Liquidation89.lean:343` (`ernennung89`, `.rechtsprechung`).** RS0132583 sagt nur, die wichtigen Gründe des § 89 seien nicht der Maßstab des § 15a, sonst werde „die Beschränkung der Antragslegitimation“ unterlaufen; „ausgeschlossen“ für andere Antragsteller ist eine Folgerung. Der Rechtssatz sagt, was etwas nicht ist. Richtig: Hinweis „Folgerung aus dem Wortlaut des Abs 2“ oder `nichtGeregelt` nach Rechtsprechung. Dasselbe, schwächer, `Aufloesung84.lean:310` (`sonstigerGrund84`, RS0114677: „keine Möglichkeit“ einer Analogie zu § 133 HGB, nicht ausdrücklich „keine Auflösung aus wichtigem Grund“).
10. **Klasse 3, § 91 Abs 3 Satz 1 (`p91/abs3/satz1`), `Liquidation89.lean` (`verteilung91`).** Berichtigung und Sicherstellung der Schulden ist als notwendige Bedingung gerechnet; im Satz bestimmt sie das Objekt der Verteilung („das nach Berichtigung … verbleibende Vermögen“), ist also nicht ausdrücklich Bedingung. Kleine Lesartfrage, im Kopf nicht als Lesart ausgewiesen.
11. **Klasse 3, `Liquidation89.lean:440` (`verbot89`) und Satz `verbot89_nie`.** § 89 Abs 5 sagt ausdrücklich „keine Anwendung“; das Ergebnis über `anwenden73` ist `nichtGeregelt`, nicht `ausgeschlossen`. Der Satzname „nie“ passt (∀-Aussage), der Ergebnisausgang ist aber der unehrlichere. Richtig: `ausgeschlossen` oder Hinweis.
12. **Klasse 3, Sätze, die nur eine Definition entfalten und in der Modultabelle stehen oder `rfl` sind:** `Verschmelzung96.lean:804` (`verweisung96_umfang`, in der Modultabelle), `Schlussbestimmungen121.lean:710` (`inKraftAb127_tage`, `simp only [inKraftAb127]`), `Liquidation89.lean:1075`, `:1092` (`sperrfrist91_wie_74`, `anteil91_wie_82`, `rfl`, im Docstring als Abgleich, nicht als „entfaltet“ gekennzeichnet). Richtig: im Docstring als Entfaltung kennzeichnen, `verweisung96_umfang` aus der Modultabelle nehmen.
13. **Klasse 4, `Liquidation89.lean:143` (Abschnittsüberschrift „… statt Entlastung“) gegen Modell (`:721`, `ansuchen93`).** Das Modell verlangt nach OLG Wien die Erklärung der Liquidatoren zusätzlich zur Entlastung; der Rechtssatz sagt nur, die Entlastungserklärung genüge nicht. Überschrift „statt“ widerspricht dem Modell „zusätzlich“; ebenso im Bericht (Spannungsliste). Richtig: „zusätzlich zur Entlastung (Lesart)“.
14. **Klasse 4, `Schlussbestimmungen121.lean`, Docstring `wahlNichtig127_und_30`:** „für eine Wahl am 31. 12. 2017 weicht `wahlNichtig30` ab (am 1. 1. 2018 nicht mehr) (nichtig statt ‚nicht geregelt‘)“ ist verwirrend formuliert (gemeint: ohne § 127 Abs 24 wäre die Wahl nichtig, mit ihm ‚nicht geregelt‘).
15. **Klasse 4, `Verfahren102.lean:123`:** „nach ihm ist heute kein Aufsichtsrecht auszuüben“ (KWG außer Kraft) ist nur aus dem BWG-Text erschlossen (so auch im Bericht), im Kommentar als Tatsache formuliert.

## Werkzeuge

* **stellen** (`--streng`, alle sieben Module): 99/99 Absätze, 165/165 Sätze zugeordnet; 13 Fehler, alle derselbe: `kein Text für § 24 (NOR40124515) im Zwischenspeicher` (Zeilen 143–145, 224–226, 237, 242, 256, 262, 263, 275 und Modulzeile in `Schlussbestimmungen121.lean`). Ursache: dieses Worktree hat kein `.ris-cache`; der Text liegt unter `~/scratch/gmbhg/ris-cache/NOR40124515.txt` (von mir gelesen, deckt § 24 Abs 2 bis 5 FBG). Kein inhaltlicher Fehler, im Gate mit vollem Zwischenspeicher zu prüfen. Alle anderen Module 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Begründungen tragen: § 86 Abs 4 Satz 1 (Verweisziel KWG/BWG, nicht geprüft), Satz 2 (RIS-Anmerkung), § 93 Abs 2 und § 121 (aufgehoben), § 127 Abs 15 Satz 2 und Abs 22 Satz 3 (RIS-Anmerkungen), § 107 Abs 7 Satz 2 (Verweis auf § 12 Abs 4 UGB, dort auch nicht modelliert), § 24 Abs 1 FBG (nicht im Verweis, `verweis125_umfang`), Abs 3 Satz 2 (Zustellform) und Abs 5 Satz 2 (Beweisgrundlage, Eingabe). Keine ist eine „nur zitierte“ Rechenregel; Abs 3 Satz 2 FBG ist grenzwertig (Zustellung wie Klage), aber ohne Rechtsfolge im Text.
* **hinweise:** 0 Fehler, 0 Hinweise, 107 Rechtssatz-Zitate geprüft (Lauf mit denselben 13 Zwischenspeicherlücken nur für FBG). Einstufung: nichts zu prüfen.
* **mutiere:** nicht gelaufen (kein MUTBERICHT, Worktree ungebaut). Endstände in den Modulköpfen gelesen: Aufloesung84 91/65/59/6 (+13/9/9/0), Liquidation89 193/166/154/12 (+24/18/16/2), Verschmelzung96 290/237/194/43 (+130/106/101/5), Verfahren102 10/10/7/3, Konzern115 24/19/17/2, AuslaendischeGesellschaften107 65/63/56/7, Schlussbestimmungen121 400/373/328/45 (+204/199/197/2). Jeder Kopf behandelt die Überlebenden (gleichwertig begründet) und nennt Handmutanten. Unbehandelte Zeilen: keine gefunden; ob die Begründung „gleichwertig“ je Mutant stimmt, nicht nachgeprüft (Stichprobe: Tausch von `beide49`, `Wertung.und`, `anwenden73` mit Ziel nie `ausgeschlossen` plausibel).

## Satz für Satz

Gelesen wurden Text (`saetze.py`) und Code zu:

* § 84 Abs 1 Z 1 bis 6, Abs 2: Gründe vollständig (`Grund84`, Z 3 Befund 1), sonst in Ordnung.
* § 86: in Ordnung (Z 1 gegen § 1 Abs 2 stimmt, `errichtung1`).
* § 88: Befund 8 (Abs 3 Satz 1); Abs 1 und 2 in Ordnung; `eintragungsweg88` (rechtskräftiges Erkenntnis ohne Eingabe `Stand84`, kleiner Mangel, kein Befund).
* § 89 bis 95: Befunde 9, 10, 11, 13; § 91 Abs 3 ist eine Sperrfrist von drei Monaten (kein Sperrjahr), Anfang „Tag der Veröffentlichung“, Rechnung und offener Rahmen in Ordnung; Gläubigeraufruf (Abs 1 Satz 3 und 4) in Ordnung; § 95 Abs 1 Erklärung in beiden Alternativen (Annahme des Berichts, vertretbar).
* § 96 bis 101: Befund 7, 12; § 96 Abs 2 rechnet nur einen Ausschnitt der §§ 220 bis 233 AktG (§ 220 Abs 3, § 221 Abs 1, § 222, § 225a Abs 3, § 226 Abs 1; Rest `besteht` ohne Rechnung), das ist im Kopf offen gelegt (`verweisung96`, `uebrige`); § 97 (14 Tage, beide Lesarten), § 98, § 99 Abs 1 bis 6 (Abs 5 geprüft: für jede Gesellschaft zählen die anderen Gesellschaften, in Ordnung), § 100, § 101 in Ordnung.
* § 102, § 104: in Ordnung (Lesart `Lesart104`).
* § 115: in Ordnung; `konzern115_und_29` trägt die Abweichung zu `erfasst29` (Schwelle 50 Prozent, Wertung).
* § 107, 112 bis 114: Befund 6; sonst in Ordnung (`anmeldebefugt107` Ausnahme Abs 1 trägt der Text).
* § 121 (aufgehoben), § 125 (mit § 24 Abs 2 bis 5 FBG): Befund 2; Höchstbeträge ab dritter Strafe, Veröffentlichung ab dritter Strafe und Frist von zwei Monaten stimmen mit dem Text.
* § 127: Befunde 3, 4, 5, 12, 14; `inKraftAb127` stimmt mit den Tagen des Textes (Abs 2 bis 31), `fassungKapitalNach127` und `mindestStammkapital127` (35 000 / 10 000) plausibel.

## Eigene Mutanten

Nicht gemacht (Worktree ungebaut, `lake env lean` gegen die Imports nicht möglich). Befund 1 ist durch Lesen belegt (`beschlussGmbH`, `Gesellschaftsrecht.lean:154`, Bedingung `(dafuer + dagegen) * 3 > dafuer * 4` bei 0 und 0).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Gate, Vollbau, Mutation, Lean-Kompilierung (nur gelesen); `stellen.py` FBG-Zeilen (siehe oben).
* Rechtssatz-Texte nur dort gelesen, wo ein Befund daran hängt (RS0132583, RS0114677, RS0049011, RS0118726, RW0001068, RS0114787, RS0114788, RS0112094, RS0060240); die übrigen Zitate vertraut dem Werkzeug `hinweise.py`.
* § 91 Abs 1 Satz 3 (`veroeffentlicht91`, RS0114311) und die Spannungen RS0112744/45/86 (Downstream) nur am Code, nicht am Rechtssatz-Wortlaut.
* Parameternamen in Code-Schrift in Spannungstexten und die Modultabellen-Auswahl nur stichprobenhaft. Eindeutigkeit der in den `-- Modultabelle`-Zeilen genannten Namen: per grep über `AustrianLawLean` geprüft, alle 36 Namen kommen genau einmal vor.
* Abgleich mit UGB §§ 146 bis 157, § 283 und UmgrStG: gelesen anhand der Sätze (`liquidatoren89_und_146`, `abberufung89_und_147`, `anmeldung89_und_148`, `befugt90_wie_149`, `weisung90_und_152`, `verwahrer93_wie_157`, `einsicht93_und_157`, `zwangsstrafe125_und_283`, `frist97_wie_umgrstg`, `mehrheit98_und_umgrstg`, `schlussbilanz96_feiertag`); keine Doppelung und kein Widerspruch außer Befund 1 gefunden. Pakete 1 bis 4 nur über die Verweise (Errichtung1, Vertragsaenderung49, Nachschuesse72, Aufsichtsrat29, Geschaeftsfuehrer15, Anmeldung9) geprüft.
* `stand/`: FBG-10002997.json (Format in Ordnung, ein Eintrag § 24, `norm-text-v1`), AktG (11 Verweisziele, 9 neu + § 220 und § 221 mit zusätzlicher Datei, Format in Ordnung), BWG § 76 (in Ordnung), GmbHG § 121 mit `ohne_normtext` und `notiz` (entspricht der Regel in `verify/hash_gate.py`, Z. 74). Hash-Werte selbst nicht nachgerechnet.
* Schlusssatz „Keine Rechtsauskunft. Siehe README.“ in allen sieben Modulen vorhanden.

</details>

🤖 Generated with [Claude Code](https://claude.com/claude-code)

