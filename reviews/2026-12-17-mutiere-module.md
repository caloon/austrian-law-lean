# `tools/mutiere.py --saetze-in`: Mutationstest über Modulgrenzen (Gruppen)

Stand 17./18. 12. 2026. Anlass: Bei den Gruppen liegen Schema (`Gruppen/X.lean`), Daten (`XDaten.lean`) und Sätze
(`XPruefung.lean`) in getrennten Modulen; `mutiere.py` fand dort keine Sätze, die Reviews bauten zusammengefügte Kopien oder
Handmutanten (VfGH, Section Control).

## Verfahren

```
python3 tools/mutiere.py AustrianLawLean/Gruppen/X.lean --saetze-in AustrianLawLean/Gruppen/XPruefung.lean \
    --mut ~/scratch/mut/x -j 2 [--def NAME] [--zwischen-neu] [--json bericht.json]
python3 tools/mutiere.py … X.lean XDaten.lean --daten-stichprobe 40 --saetze-in …   # Datenmodul nur als Stichprobe
```

* Je Arbeitsplatz (ein Thread) legt das Werkzeug unter `--mut/<Modul>/w<k>/` einen Spiegel der `.olean` des Baus als Symlinks an
  (nötig, weil Lean ein Paket nur im ersten Suchpfad sucht, der es enthält) und `src/` für die mutierten Quellen.
* Je Mutant wird nur das mutierte Modul mit `lean --root=src -o …olean` übersetzt (Schema: 0,5 s). Ein Fehler in einer Definition
  macht den Mutanten ungültig; ein Fehler nur in Sätzen der mutierten Datei tötet ihn ohne weiteren Lauf. Sonst wird die Satzdatei
  (`--saetze-in`, mehrfach möglich) mit `LEAN_PATH=Spiegel:…` übersetzt: Fehler in einem Satz = Mutant tötet diesen Satz, Fehler in
  einer Definition = ungültig.
* Module zwischen Schema und Satzdatei (das Datenmodul) bleiben unverändert (Vorgabe, schnell; sie enthalten bei den Gruppen nur
  Literale und keine Sätze). Mit `--zwischen-neu` werden sie je Mutant mit übersetzt und ihre Sätze zählen mit. Probe an
  Scheidemuenzen (`--def ende --def werkstoff`): gleiches Ergebnis (7/9 getötet, 2 ungültig), 80 s statt 64 s.
* Datenmodule (Name endet auf `Daten`) werden nur mit `--daten-stichprobe N` mutiert (N zufällige Mutanten, `--seed`).
  Probe: 10 von 5268 Mutanten in `ScheidemuenzenDaten.lean`: 7 gültig, 6 getötet, 1 überlebt (Datum +1 Tag einer Verordnung), 3 ungültig.
* Bericht und JSON wie bisher, dazu `saetze_in` und bei Stichprobe `mutanten_gesamt`; bei mehreren mutierten Dateien eine Gesamtzeile
  „Sätze ohne brechenden Mutanten“ über alle Dateien. Die Sätze der Satzdatei und der mutierten Datei zählen zusammen.

## Probe (Hauptstand, `-j 2`, ohne `--ohne`/`--alle`)

| Gruppe | Mutanten | gültig | getötet | überlebt | ungültig | Sätze ohne brechenden Mutanten | Defs ohne Killer | Dauer |
|---|---|---|---|---|---|---|---|---|
| Scheidemuenzen | 655 | 631 | 304 | 327 | 24 | 2/36: `bestand`, `jede_hat_abbildung` | 0 | 78 min |
| Notarstellen | 193 | 153 | 126 | 27 | 40 | 3/36: `inkraft_text_nur_276_1963`, `grenze_juni_1999`, `wirkung_mutanten` | 1: `notarTagNr` | 51 min |

**Scheidemuenzen:** 323 der 327 Überlebenden liegen in der Literalliste `rechtsstaende` (Nennwertreihen, Annahmegrenzen,
Fundstellen je Fassung; 511 Mutanten, davon 188 getötet). Das ist ein Befund über die Sätze, nicht über das Werkzeug: Die Reihen
sind nur so weit gebunden, wie die 95 Münzen und `rechtsstaende_aus_belegen` sie berühren; Nennwerte einer Fassung, die keine
Münze nutzt, sind frei. Die übrigen vier: `wertung` in `feingewichtStimmt` (2) und `zahl±1` in `annahmeErwartet` (2).
**Notarstellen:** Überlebende in `datumNr` (7: Hilfsschlüssel zur Sortierung, vermutlich nur zum Teil gleichwertig), `schritt` (5),
`notarTagNr` (4), `sprengelDelta` (3), `lauf` (2), `sprengelSchritt` (2) und je einer in `wirktZurueck`, `ortImTitel`,
`sprengelGeprueft`, `verbinde`. Jeder einzeln zu erklären oder durch einen Satz zu binden, das ist hier nicht geschehen.

Die Läufe liegen als JSON unter `~/scratch/mut/scheide.json` und `~/scratch/mut/notar.json`.

## Grenzen

* Ein Lauf kostet je Mutant eine Übersetzung der Satzdatei (Scheidemuenzen ~11 s, Notarstellen ~25 s): bei großen Gruppen Stunden.
  `--def` und `--nur-zaehlen` helfen, `-j` höchstens 2 (CPU).
* Ein Mutant im Schema, den nur ein Satz im *Datenmodul* oder in einem Zwischenmodul bricht, wird ohne `--zwischen-neu` nicht gefunden.
* Das Lean aus `lake env` muss im PATH sein (`source ~/scratch/lean/env.sh`); `verify/test_mutiere.py` enthält einen Lauf mit zwei
  künstlichen Modulen und überspringt ihn, wenn `lake env` nicht geht.

## Review und Fix (18. 12. 2026)

Das Review liegt unter [2026-12-17-mutiere-module-review.md](2026-12-17-mutiere-module-review.md) (Urteil: mit Änderungen mergen,
keine Klasse-1-Befunde). Behoben, mit Tests in `verify/test_mutiere.py` (jetzt 7 s):

* **Klasse 2.** (1) Importiert ein Satzmodul das mutierte Modul nicht (mittelbar), bricht der Lauf vorab mit Ausgang 2 und klarer
  Meldung ab (kein stilles „alles überlebt“). (2) Veralteter Build: Vor dem Lauf prüft `lake build --no-build <Satzmodule>` die
  Spuren (Hashes von Quellen und Importen), baut nichts und liefert bei veraltetem Stand eine Warnung mit den Modulen; Abschalten
  mit `--keine-buildpruefung`. `lake build <Satzmodul>` steht als Voraussetzung im Docstring, in der Hilfe und in AGENTS.md. Hinweis:
  Bei veraltetem Stand legt Lake eine leere `….trace.nobuild` neben die Spur im Build; sonst schreibt die Prüfung nichts.
* **Klasse 3.** Ohne `--zwischen-neu` steht eine Warnung mit den unveränderten Zwischenmodulen und der Zahl ihrer Sätze in der
  Ausgabe und als `warnungen`/`zwischen_unveraendert` im JSON; AGENTS.md: „Ein Überlebender kann daran liegen, vorher mit
  `--zwischen-neu` prüfen“. Arbeitsverzeichnisse heißen `--mut/<Modulname>/lauf-<zufällig>/w<k>` (zwei Läufe kollidieren nicht)
  und werden am Ende, bei Fehler und bei Ctrl-C entfernt. Zeitlimit `--zeit` (Vorgabe 1200 s) je Lean-Aufruf, der Aufruf läuft in
  eigener Prozessgruppe und wird samt Kindern beendet; Überschreitung = ungültig, gezählt als `ungueltig_zeit` („davon n Zeitlimit“).
  Ctrl-C beendet die laufenden Lean-Aufrufe und verwirft den Rest (Ausgang 130). Warnung, wenn alle oder mehr Mutanten ungültig
  als gültig sind. Zusätzlich (zu Befund 6): vor den Mutanten läuft eine Probe mit der *unveränderten* Quelle gegen den Spiegel; ein
  Importfehler im Aufbau (fehlende `.olean`, falscher Pfad) ergibt dann einen Fehler statt lauter „ungültiger“ Mutanten
  (kostet eine zusätzliche Satzübersetzung).
* **Tests** (neu): ungültiger Mutant (`+`→`-` ohne `Sub`-Instanz), von der Datei selbst getöteter Mutant (der Satz der Satzdatei
  läuft dann nicht), Original der Satzdatei übersetzt nicht, Satzmodul ohne Importweg, Zwischenmodul-Hinweis, Build-Warnung,
  Zeitlimit, Ctrl-C (`parallel`), Aufräumen (kein `w<k>`, Original-`.olean` nach Zeitstempel und Größe unverändert, kein
  Lean-Prozess), zwei Läufe zugleich mit gleichem `--mut`, `_bericht` im alten Modus (`--def` beschränkt die Listen) und Zeitzählung,
  Import-Regex. Ohne Lean im PATH überspringt der Test den Lean-Teil; mit `GATE=1` oder `CI=true` ist das ein Fehler.
* **Klasse 4.** Die Änderung von `_bericht` im alten Modus (mit `--def` nur die genannten Definitionen in „ohne Killer/ohne
  Mutanten“, früher alle der Datei mit Rauschen) steht in AGENTS.md und ist getestet. Die Import-Regex erkennt `public import`,
  `meta import`, `import all/runtime`. `--nur-zaehlen` zählt jetzt auch Datenmodule (ganz, ohne Stichprobe).

Nicht übernommen: `--zwischen-neu` als Voreinstellung (Voreinstellung bleibt, mit Warnung); das Original der Zwischenmodule wird
bei `--zwischen-neu` nicht einzeln geprüft (die Probe mit der unveränderten Quelle fängt es ab).

**Gate und CI:** `verify/test_mutiere.py` läuft weder in `verify/check_sources.sh` noch in `.github/workflows/lean.yml` (nur in der
Liste von Hand in AGENTS.md). Vorschlag (Workflows nicht geändert): in `verify/check_sources.sh` neben `test_gruppen_formal.py` eine
Zeile `python3 verify/test_mutiere.py || fail=1` und in `lean.yml` einen Schritt wie bei `test_ris.py`, dort mit `CI=true` und
Lean im PATH (der Lean-Teil braucht `lake env`); der Test dauert 7 s.

Probe nach dem Fix: `python3 verify/test_mutiere.py` OK; `--def ende` an `Scheidemuenzen.lean` mit `--saetze-in …Pruefung.lean -j 2`:
4 Mutanten, 4 getötet, 54 s, Warnung zum Zwischenmodul `ScheidemuenzenDaten` (0 Sätze), keine Build-Warnung (Build aktuell); Ctrl-C
nach 22 s: Ausgang 130, kein Lean-Prozess, Arbeitsverzeichnis entfernt.

## Gate (18. 12. 2026)

Nach Fix und Merge von `origin/main` grün: alle 19 Prüfungen 0 (Negativkontrollen gelaufen, weil `tools/` geändert).
