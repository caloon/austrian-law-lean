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
