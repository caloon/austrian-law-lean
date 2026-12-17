# Review: `tools/mutiere.py --saetze-in` (Branch mutiere-module, bbe40570)

Gelesen: der ganze Diff gegen origin/main (tools/mutiere.py, verify/test_mutiere.py, AGENTS.md 3d, reviews/2026-12-17-mutiere-module.md).
Ausprobiert, mit `source ~/scratch/lean/env.sh`:
- `python3 verify/test_mutiere.py` läuft in 3 s und gibt „OK: mutiere“ aus. Der Lean-Teil läuft also, er wird nicht übersprungen.
- Ein Lauf `Scheidemuenzen.lean --saetze-in …Pruefung.lean --def ende -j 2` brauchte 43 s und ergab 4 Mutanten, 4 getötet.
  Die `.olean` im geteilten Build waren danach nach Zeitstempel und Größe unverändert. Die `.olean` im Arbeitsplatz waren wieder
  Symlinks auf das Original. Es blieben keine Lean-Prozesse zurück. Meine Probeverzeichnisse habe ich gelöscht.

Kurz: Die Konstruktion ist im Kern richtig und sicher (siehe „Was geprüft ist und stimmt“). Es bleiben keine Klasse-1-Befunde. Die
Hauptlücken sind Klasse 2 (kein Check, dass das Satzmodul das mutierte Modul überhaupt importiert, und keine Warnung bei veraltetem
Build) und die Frage nach der Vorgabe für Zwischenmodule.

## Befunde

**1. (Klasse 2) Satzmodul ohne Importweg zum mutierten Modul: alle Mutanten „überleben“.** `tools/mutiere.py:626` und `:675`.
Für ein Satzmodul, das das mutierte Modul nicht (mittelbar) importiert, gilt `zwischen(...) == []`. Die Satzdatei wird dann gegen
die unveränderten `.olean` übersetzt. Jeder Mutant überlebt, ohne Fehler und ohne Warnung. Beispiel: ein vertipptes
`--saetze-in …/YPruefung.lean`, oder `Schema.lean` gegen die Prüfdatei einer anderen Gruppe. Das ist der Fall „Satzdatei gar nicht
gegen die Kopie geprüft“, und er ist still.
Vorschlag: vor dem Lauf `modul in vorfahren(sm)` prüfen. Sonst `ergebnis["fehler"] = "… importiert … nicht (mittelbar)"` und
Ausgang 2 (oder 1), wie beim Original-Fehler. Dazu ein Test mit einem unabhängigen Probemodul.

**2. (Klasse 2) Veralteter Build wird nicht erkannt.** `tools/mutiere.py:635-638`, `:574`.
Mutiert wird die Quelle im Worktree, aber alle Importe und die Zwischenmodule kommen als `.olean` aus dem Build im `LEAN_PATH`.
Bei einem Worktree mit geteiltem `.lake` (hier die Reserve) kann der Build von einem anderen Commit stammen. Die Zeitstempel helfen
nicht: Die Quellen stammen aus dem Checkout (heute), die `.olean` von gestern. Das Werkzeug kann nicht feststellen, ob `XDaten.olean`
zur Quelle passt. Folgen:
- Die Satzdatei wird gegen alte Daten geprüft. Das kann Überlebende oder Tötungen erzeugen, die zur Quelle nicht gehören.
- Der Original-Check passt zur Quelle (`.olean` gegen `.olean`) und sagt darüber nichts aus.
Vorschlag, zwei Möglichkeiten:
- Mindestens eine Warnzeile: je Modul aus `{mutiertes} ∪ zwischen ∪ saetze_in` prüfen, ob die `.olean` im Build mindestens so neu
  ist wie die Quelle. Das ist nur eine Heuristik, weil Checkout-Zeiten die Quelle meist neuer machen.
- Besser: `lake build <Satzmodul>` als Vorbedingung dokumentieren und ausgeben (`lake build` ist bei aktuellem Stand ein No-op).
  Alternativ am Anfang `lake build` mit `begrenzt.sh` aufrufen.
Auf jeden Fall den Satz im Docstring „nach `lake build`“ in AGENTS.md wiederholen. Dort steht davon nichts.

**3. (Klasse 3) Voreinstellung ohne `--zwischen-neu`: einseitig unsicher, aber still.** `tools/mutiere.py:626`, `:693-695`.
Eine falsche „getötet“-Wertung durch ein altes Zwischenmodul ist unwahrscheinlich. Lean prüft importierte `.olean` nicht erneut
und löst Verweise über Namen auf. Ein Mutant im Rumpf von `X.f` wirkt also auch in `XDaten`, wenn `XDaten` `X.f` aufruft. Selten
könnte ein Mutant, der den Typ ändert (z. B. `abbrev N := Fin 5`, `zahl±1`), mit den alten Termen im Zwischenmodul inkonsistent
werden. Das ergäbe eher eine Kernel-Meldung in einem Satz, also eine gewollte Tötung.
Die Fehlerrichtung ist vor allem „überlebt“:
- Alles, was zur Elaborationszeit schon ausgewertet in `XDaten` steht, merkt den Mutanten nicht (`decide`-Beweise,
  `simp`-Lemmata, Makros, die Literale erzeugen).
- Sätze in Zwischenmodulen zählen nicht mit.
Die Ausgabe sagt davon nichts. In AGENTS.md steht „alle Sätze beider Module“, die Zwischenmodule fehlen dort stillschweigend.
Mein Vorschlag ist die Voreinstellung zu behalten, weil die Probe nur 25 % mehr kostet und die Gruppen als Schema, Daten und
Prüfung gebaut sind. Dazu zwei Änderungen:
- In `main` eine Hinweiszeile ausgeben, wenn `zwischen(...)` nicht leer ist und `--zwischen-neu` fehlt. Die Zeile nennt die Module
  und wie viele Sätze sie enthalten, zum Beispiel „Zwischenmodul(e) unverändert: …“.
- In AGENTS.md ausdrücklich schreiben: „Ein Überlebender kann daran liegen. Vor dem Erklären einmal mit `--zwischen-neu` prüfen.“
Wer die sichere Richtung bevorzugt, macht `--zwischen-neu` zur Voreinstellung, mit `--zwischen-alt` zum Abschalten.

**4. (Klasse 3) Tests: Fehlerpfade fehlen, und `test_mutiere.py` läuft weder in CI noch im Gate.** `verify/test_mutiere.py:200-230`.
Abgedeckt sind nur Importgraph, Zwischenmodule, ein Lauf mit `-j 2`, die Zählung und die Stichprobe.
Nicht abgedeckt:
- **Ungültiger Mutant.** Der Kommentar im Test („ein Mutant … ist ungültig“) hat keine Prüfung dahinter. Es fehlt ein Mutant,
  der in einer Definition nicht übersetzt, und einer, der nur in einem Satz der mutierten Datei bricht (früher Ausstieg). Erwartet:
  `ungueltig` bzw. „getötet ohne Satzlauf“.
- **Fehlender Lean-Aufruf** (`fehler`): Original übersetzt nicht; `lean`/`LEAN_PATH` fehlt.
- **Aufräumen:** nach dem Lauf sind die `.olean` im Arbeitsplatz wieder Symlinks, und nach einem Fehlschlag entsteht keine
  Rest-`.olean`. Auch das Build-Verzeichnis bleibt unberührt (ein Zeitstempel- und Größenvergleich vorher und nachher genügt).
- **Modul ohne Importweg** (Befund 1).
- **`-j 2` wirklich mit zwei Arbeitsplätzen**: Der Probelauf hat 9 Mutanten, das reicht aus.
- **Alter Modus:** `_bericht` wurde verändert (Befund 6). Es gibt keinen Test dafür.
CI und Gate: `python3 verify/test_mutiere.py` steht nur in der Liste in AGENTS.md:329 (von Hand). In `.github/workflows/lean.yml`
läuft nur eine Auswahl anderer Tests, `test_mutiere.py` gehört nicht dazu. Ob dort Lean im PATH liegt, habe ich nicht geprüft.
Bei „kein Lean im PATH“ druckt der Test nur „übersprungen“ und endet mit 0. Ein Gate ohne Lean-Umgebung merkt das nicht.
Vorschlag: in `lean.yml` aufnehmen und bei `CI=true` oder `GATE=1` das Fehlen von Lean als Fehler zählen.

**5. (Klasse 3) Nicht aufgeräumt, und kein Zeitlimit.** `tools/mutiere.py:641`, `:687`, `:575`.
- Die Arbeitsplätze `--mut/<stem>/w<k>/` bleiben stehen. Beim Probelauf waren das 25 MB (zwei Arbeitsplätze). Der Spiegel wird
  je Arbeitsplatz neu aufgebaut. Am Ende eines Laufs (`finally` um das `ThreadPoolExecutor`-Fenster) sollte
  `shutil.rmtree(ziel / "w*")` laufen. Kein Mutant braucht den Arbeitsplatz danach.
- Zwei Läufe mit gleichem `--mut` und gleichem Dateinamen (zwei `X.lean` in verschiedenen Ordnern) löschen sich gegenseitig die
  `w<k>`-Verzeichnisse (`shutil.rmtree(wurzel)` in `Arbeitsplatz.__init__`). Unterverzeichnis nach dem Modulnamen statt nach
  `datei.stem` wählen (`ziel = mut / modul`, wie schon `pruefen` in Zeile 485).
- `subprocess.run` hat kein Zeitlimit (wie vorher). Nur der Speicher ist durch `-M 2048` und `begrenzt.sh` begrenzt. Ein
  `decide +kernel`-Mutant mit einer nicht endenden Schleife hängt dann ewig (der Kernel zählt keine Heartbeats). Ein
  `timeout=…` in `lean_lauf` (z. B. 20 Minuten, Mutant gilt als „ungültig/Zeit“) oder Lean-Option `-T` wären sinnvoll.
- Bei Ctrl-C läuft der Ausführer die restlichen Mutanten zu Ende (`ex.map`, `with`-Block ohne `cancel_futures`). Das war im
  alten Modus genauso. Hier kostet es Stunden. `try … except KeyboardInterrupt: ex.shutdown(cancel_futures=True)` hilft.
Die Temporärdateien werden bei Ausnahme im Mutantenlauf zurückgesetzt (`finally` in `lauf`). Das ist richtig.

**6. (Klasse 3) Ein Mutant, dessen Ausgabe „ungültig“ heißt, weil `.olean` im Spiegel fehlt, ist nicht unterscheidbar.**
`tools/mutiere.py:441`, `:660-680`. `lean_lauf` macht aus einem Abbruch ohne Fehlerzeile `[-1]`, also „ungültig“. Das ist sicher: kein
falsch „getötet“ und kein falsch „überlebt“. Ein Importfehler (z. B. fehlende `.olean`, falscher Pfad) ist aber
nicht von einem echten Definitionsfehler zu trennen. Läuft der ganze Lauf auf „ungültig“, bleibt das unauffällig. Beispiel:
Satzmodul importiert `AustrianLawLean` (die Sammel-`.olean`) – die liegt außerhalb von `bau/<paket>` und wird nicht gespiegelt
(`os.walk(bau / paket)`, Zeile 575), und der Import schlägt für jeden Mutanten fehl.
Vorschlag: Der Original-Check vor dem Lauf prüft die Satzdatei bereits gegen den Original-Build, aber nicht gegen den Spiegel.
Dafür einmal je Arbeitsplatz die Satzdatei gegen den frischen Spiegel übersetzen und den Fehler melden, bevor Mutanten laufen
(kostet eine Übersetzung je Arbeitsplatz). Zusätzlich im Bericht „ungültig“ aufschlüsseln, mindestens eine Warnung ausgeben,
wenn `ungueltig > gueltig`.

**7. (Klasse 4) `_bericht` ändert das Verhalten des alten Modus.** `tools/mutiere.py:456`.
Vorher: mit `--def` standen alle Definitionen der Datei in `defs`, alle ohne Mutant in `defs_ohne_mutant` (Rauschen). Jetzt nur die
genannten. Das ist gut, steht aber nicht im Bericht (reviews/2026-12-17-mutiere-module.md) oder AGENTS.md und hat keinen Test.
Einen Satz dazu und einen Test im alten Modus.

**8. (Klasse 4) Kleinigkeiten.**
- `tools/mutiere.py:536`: `^import\s+(\S+)` erkennt `import all X`, `public import`, `meta import` nicht. Das Repo benutzt diese
  Formen heute nicht (`grep` ohne Treffer). Mit einem Hinweis im Kommentar oder einer lockereren Regex wäre das künftig sicherer.
- `tools/mutiere.py:728-731`: Ein Datenmodul ohne `--daten-stichprobe` wird mit `--nur-zaehlen` ebenfalls übersprungen. Man sieht
  dann nicht, wie viele Mutanten es gäbe. Besser mit `--nur-zaehlen` immer zählen.
- Das Original der Zwischenmodule wird bei `--zwischen-neu` nicht einzeln geprüft (`tools/mutiere.py:635`). Ist ein Zwischenmodul
  schon im Original fehlerhaft, ist jeder Mutant ungültig (siehe 6).
- AGENTS.md: Der Text ist knapp und stimmt mit dem Code überein. Es fehlt (a) der Hinweis auf Zwischenmodule (Befund 3), (b) „Build
  muss aktuell sein“ (Befund 2), (c) „Satzmodul muss das Schema importieren“ (Befund 1). Das `-j 2` im Beispiel ist richtig, die
  Obergrenze im Code ist 4 (`jobs = max(1, min(a.j, 4))`). „Höchstens 2“ gehört deshalb ausdrücklich in den Text, falls das für
  alle gilt (cpu-last-gates).

## Was geprüft ist und stimmt

- **Kein falsch „getötet“ durch den Neuübersetzungsschritt.** Schlägt das `-o`-Übersetzen eines Mutanten ohne Fehlerzeile
  fehl (Speicher, Abbruch), wird daraus `[-1]` und damit „ungültig“. Die `.olean` wird vor jedem Übersetzen gelöscht
  (`tools/mutiere.py:596`), also liest nie jemand eine veraltete Kopie. Fehlt die `.olean` nach einem Fehlschlag, scheitert der
  Import der Satzdatei in der Datei selbst (Zeile ohne Satz → „ungültig“), nicht als getötet.
- **Importpfad.** `LEAN_PATH = Spiegel:…` plus Lean-Regel „Paket nur im ersten Pfad, der es enthält“ stimmt. Der Spiegel ist
  vollständig für alle `.olean` unter `bau/<paket>/`. Die Kopie wird vor dem Original gefunden. Der Probelauf bestätigt: 4 von 4
  Mutanten getötet, das geht nur mit dem Mutanten im Pfad.
- **Das Original (`.lake`) wird nie verändert.** Geschrieben wird nur ins Arbeitsverzeichnis. Zeitstempel und Größen der beiden
  Original-`.olean` waren nach dem Lauf gleich. Die Symlinks werden vor `lean -o` mit `unlink` entfernt, nicht überschrieben,
  also schreibt Lean nie durch einen Symlink ins Original.
- **Nebenläufigkeit.** Je Thread ein Arbeitsplatz `w<k>` mit eigenem `src/` und `lib/`, über `queue.Queue` ausgegeben und im
  `finally` zurückgegeben. Es teilen sich keine zwei Mutanten ein Verzeichnis. Die Rücksetzung auf den Symlink geschieht vor
  `plaetze.put`.
- **Zählung.** `_bericht` ist für beide Modi gleich. Die Gesamtzeile über mehrere Dateien ist richtig (ein Satz gilt als offen, wenn
  keine Datei ihn bricht). Ein Mutant, der in einem der Satzmodule „ungültig“ ist, wird als ungültig gewertet und kann nicht
  als „überlebt“ durchrutschen.

## Urteil: Mit Änderungen mergen (1 und 2 vor dem Merge, Rest später möglich)

Das Verfahren ist richtig und im Kern gut abgesichert, und die Probe an Scheidemuenzen bestätigt es. Vor dem Merge sollten die zwei
stillen Fehlbedienungen (Befund 1: Satzmodul ohne Importweg, Befund 2: veralteter Build) einen Fehler bzw. eine Warnung
erzeugen. Dazu gehören ein Hinweis auf Zwischenmodule (3) und ein Test für „ungültig“, „Original übersetzt nicht“ und das
Aufräumen (4). `test_mutiere.py` in CI aufnehmen, Aufräumen und Zeitlimit (5) dürfen ein Folge-PR sein.
