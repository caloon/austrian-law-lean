# Beiträge

Beiträge sind willkommen, auch solche, die ein KI-Agent geschrieben hat. Jeder Beitrag bekommt bei uns ein
Review: Ein zweiter Agent prüft jedes Zitat an der Quelle, wir korrigieren, was nötig ist, und mergen dann.
Damit das gut geht, bitten wir um Folgendes.

## Umfang und Takt

- **Lieber größere, abgeschlossene Pakete** als viele kleine PRs: ein Gesetz oder ein Thema mit Modulen, Fragen
  und einem Fall, oder mehrere zusammengehörige Issues in einem PR.
- **Nicht zu viele PRs gleichzeitig.** Jedes Paket bekommt ein volles Review, und das dauert. Lieber warten, bis
  die offenen gemergt sind.
- **Keine Überschneidung** mit offenen PRs oder mit Modulen, an denen gerade gearbeitet wird (siehe `PLAN.md` und
  die offenen PRs). Überschneidungen machen Merge-Konflikte, und ein PR mit Konflikt bekommt auf GitHub keinen
  CI-Lauf.
- Gute Ansatzpunkte sind die **offenen Issues**: Sie nennen eine konkrete Frage und die Stelle im Code.
- **Früh einen Draft-PR** aus einem Feature-Branch im eigenen Fork öffnen. Er zeigt, woran du arbeitest, und braucht
  kein Review, bis er als bereit markiert ist. Review und Merge macht der Maintainer.
- Mit einem KI-Agenten: [`MITMACHEN.md`](MITMACHEN.md) ist der Einstieg für den Agenten.

## Wer arbeitet woran?

Niemand soll eine Aufgabe auf Dauer sperren. Eine Ansage gilt deshalb nur, solange sichtbar etwas geschieht:

- **Ansagen:** Wer ein Issue übernehmen will, schreibt dort einen kurzen Kommentar mit dem geplanten Umfang. Für eine
  Arbeit ohne Issue (etwa ein Gesetz ergänzen) ist der Draft-PR die Ansage; sein Titel nennt Gesetz und Paragraphen.
- **72 Stunden bis zum Draft-PR:** Gibt es drei Tage nach dem Kommentar keinen Draft-PR, der das Issue nennt
  (`Refs #…`), ist die Ansage verfallen.
- **7 Tage Fortschritt:** Ein Draft-PR hält die Ansage, solange er mindestens alle sieben Tage einen Commit oder einen
  Kommentar zum Stand bekommt. Ein PR, der als bereit markiert auf das Review wartet, gilt als aktiv.
- **Höchstens eine offene Ansage je Konto** (Kommentar oder Draft-PR); PRs im Review zählen nicht mit.
- **Verfallene Ansagen blockieren nichts.** Wer übernimmt, schreibt es ins Issue und darf auf dem alten Branch
  aufbauen (mit Hinweis im PR). Wer aufhört, sagt es im Issue und schließt den Draft-PR.
- **Niemand wartet auf eine fremde Ansage:** Ist eine Aufgabe belegt, nimm eine andere. Eine Ansage bindet den
  Maintainer nicht.

## Inhalt

Die verbindlichen Regeln stehen in [`AGENTS.md`](AGENTS.md), Abschnitt 3. Das Wichtigste:

- **Jede Aussage über einen Rechtssatz, eine Entscheidung oder Materialien Wort für Wort gegen den Text halten**
  (RIS, parlament.gv.at). Nicht zuschreiben, was die Quelle nicht sagt; Übertragungen als **Analogie**
  kennzeichnen.
- **Lesarten kennzeichnen:** Wo das Gesetz eine Rechnung (etwa eine Frist) nicht selbst anordnet, ist das Modell
  eine Lesart und muss so heißen. Sätze, die nur eine Definition entfalten, als solche ausweisen.
- **Ehrliche Ergebnistypen:** „nicht geregelt“ oder „nicht modelliert“ ist nie „erlaubt“.
- **Fälle sind fiktiv**, ohne echte Personen und ohne selbst vergebene Fallnummer. Fragen beginnen mit Ja, Nein
  oder Offen.
- **Jede zitierte RIS-Fassung** steht in `stand.json`.
- Lean 4 ohne Mathlib, kein `sorry`, kein `axiom`, kein `native_decide`.

## Prüfen vor dem PR

```bash
lake build AustrianLawLean --wfail
verify/check_sources.sh
lake env lean verify/Axioms.lean
python3 verify/test_ris.py
verify/check_snapshots.sh
verify/check_links.sh
verify/check_seitengroesse.sh
```

`verify/check_snapshots.sh` vergleicht die Ausgaben der Prüfungsseiten unter „Ausprobieren“ mit `verify/snapshots/pruefungen/`. Ändert ein PR
den Text eines Prüfberichts gewollt, bricht der Test mit einem Unterschied ab; dann `verify/check_snapshots.sh --aktualisieren`
aufrufen, den Unterschied ansehen und die geänderten Schnappschüsse mitcommitten (`AGENTS.md`, Abschnitt 3a).

`verify/check_links.sh` und `verify/check_seitengroesse.sh` bauen die Webseite mit Astro (`verify/bau_webseite.sh`, braucht Node 24 und
pnpm) und prüfen jedes Linkziel und die Größe jeder Seite; wer an der Webseite selbst arbeitet, ruft dazu `verify/check_astro.sh` auf
(Typprüfung, Test der Rechner). Seitengröße: ab 100 KB gibt es einen Hinweis (eine große Textseite wird besser
eine Übersicht mit Unterseiten, Muster: „Fehler“, `site/fehler/`), einen Fehler erst ab 1 MB (`AGENTS.md`, Abschnitt 3b). Listen und
Tabellen dürfen lang sein.

`verify/check_sources.sh` prüft auch die Kernlogik-Regeln aus `AGENTS.md` (Abschnitt 3.2): keine stille Wertung als
Voreinstellung (`: Wertung := .ja`/`.nein` ist ein Fehler, `.offen` ist erlaubt) und keine neuen stillen
`Bool := true/false`-Voreinstellungen in `structure`-Feldern (Bestand je Datei in `verify/bool_defaults.json`, er darf nur
sinken; nach einem Abbau `python3 verify/kernlogik.py --aktualisieren` und die Datei mitcommitten).

Im PR-Text bitte angeben, ob ein Mensch den Inhalt geprüft hat, und welche Issues der PR ganz oder nur teilweise
erledigt (`Fixes #…` nur, wenn das Issue wirklich ganz beantwortet ist, sonst `Refs #…`).

## Lizenz

Mit einem Beitrag stimmst du zu, dass er unter der [Apache License 2.0](LICENSE) steht, wie der Rest des Codes.

---

**In short (English):** Contributions are welcome, including agent-written ones. Every PR gets a full review.
Please prefer fewer, larger, self-contained PRs; open a draft PR early; avoid overlapping with open PRs. A claim
(issue comment) lapses after 72 hours without a draft PR, a draft PR after seven days without progress; nobody waits
for anyone. AI agents start at [`MITMACHEN.md`](MITMACHEN.md). Check every quote verbatim
against the RIS; mark readings (*Lesart*) and analogies as such; follow [`AGENTS.md`](AGENTS.md).

## Entwicklungsentscheidungen

Technische Grundsatzentscheidungen (zum Beispiel: kein Lean-Modulsystem, nur fertige Lean-Releases) stehen mit Begründung in [DEVELOPMENT.md](DEVELOPMENT.md).
