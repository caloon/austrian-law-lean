# Review: dauerhafte Negativkontrollen (Issue #915)

Stand: 13. Dezember 2026. Geprüft: `NegativeControls/NC01…NC15_*.lean`, `verify/check_negative.sh`, `.github/workflows/lean.yml`,
`AGENTS.md` 3.3, `site/was-lean-beweist.md`. Keine Rechtsauskunft.

## Urteil

Brauchbar und robust; nach zwei kleinen Korrekturen (siehe Klasse 4) ohne offene Funde. Alle 15 Lean-Kontrollen sind wirklich
falsch und widersprechen dem Modell, nicht erfundenem Recht; die „richtigen“ Werte in den Kommentaren stimmen mit dem RIS-Text
überein. Das Skript schlägt bei jeder Art von Fehlverhalten an (siehe Gegenproben). Gesamtlauf 62 s, 22 Kontrollen.

## Funde nach Klassen

**Klasse 1 (falsche Rechtsaussage):** keine. Geprüft gegen RIS (`tools/ris.py`, Fassung 13. 12. 2026):
* NC01: § 902 Abs 2 ABGB und § 32 Abs 2 AVG: „fehlt dieser Tag im letzten Monat, … letzter Tag dieses Monats“; 31. 1. 2027 + 1 Monat
  ist der 28. 2. 2027 (kein Schaltjahr), nicht der 3. 3. (Der Auftrag nannte „§ 903“; der Kommentar zitiert zu Recht § 902 Abs 2.)
* NC03/NC04: § 32 Abs 1 AVG (Ereignistag zählt nicht): 4. 12. 2026 ist ein Freitag, + 10 Tage = Montag, 14. 12. (nicht Dienstag, 15. 12.).
  Vier Wochen enden Freitag, 1. 1. 2027 (Neujahr); § 33 Abs 2 AVG verschiebt auf den nächsten Tag, der nicht Samstag, Sonntag,
  Feiertag, Karfreitag oder 24. 12. ist: Montag, 4. 1. 2027.
* NC05: § 22 KStG: 23 % ab 2024, 24 % nur 2023 (`satz_ab_2024`).
* NC06: § 24 Abs 4 Z 1 KStG: 5 % eines Viertels der gesetzlichen Mindesthöhe (§ 6 GmbHG: 10 000 Euro): 2 500 Euro mal 5 % = 125 Euro
  = 12 500 Cent je Vierteljahr, 500 Euro im Jahr (Modell: `example … mindeststeuerViertel = 12500`).
* NC07: Z 4: die Mindeststeuer wird „in dem Umfang, in dem sie die tatsächliche Körperschaftsteuerschuld übersteigt“ angerechnet;
  im Verlustjahr bleibt die Zahlung bei der Mindeststeuer, also ist `zahlung ≤ ist` falsch.
* NC08/NC09: § 10 Abs 1 UStG 20 % (1 000 Euro: 200 Euro, nicht 210); § 10 Abs 2 Z 3 lit a: Vermietung für Wohnzwecke 10 %.
* NC10–NC15: Eigenschaften des Modells (Kleene-Logik, Informationsordnung, Exaktheit, Fristende-Offenheit, IFG § 6 Abs 1 Z 7 lit b
  Geschäfts-/Betriebsgeheimnis mit offener Abwägung); der Docstring bzw. die Sätze im Modell (`nicht_mono`, `tertium_nicht_exakt`,
  `Ende.rechtzeitig`) sagen dasselbe.

**Klasse 2 (Lücke in der Prüfung):** keine. Beobachtung ohne Handlungsbedarf: Die erwartete Meldung für `decide` ist allgemein
(`Tactic \`decide\` proved that the proposition` und `is false`); eine Kontrolle, die aus einem anderen Grund an „proved … false“
scheitert, würde nicht auffallen. Das ist hier ausgeschlossen, weil jede Datei eine einzige Aussage enthält.

**Klasse 3 (Darstellung/Vorbehalt):** Die Seite sagte „so ist belegt, dass `decide` und die Prüfungen nicht leer laufen“, ohne zu sagen,
was das nicht belegt. Siehe Klasse 4.

**Klasse 4 (direkt behoben):**
1. `site/was-lean-beweist.md`: Aufzählungspunkt auf die Zeilenbreite der Nachbarn umbrochen; Vorbehalt ergänzt: Die Kontrollen belegen
   nur, dass die Prüfungen anschlagen können, nicht, dass das Modell das Recht richtig abbildet. `verify/check_seitengroesse.sh` und
   `verify/check_links.sh` sind grün.
2. `verify/check_negative.sh`: `PYTHONDONTWRITEBYTECODE=1` gesetzt, damit der Lauf kein `tools/__pycache__` im Projekt anlegt
   (war ohnehin ignoriert, aber „ändert keine Projektdatei“ gilt jetzt auch dafür).
3. `AGENTS.md` 3.3: „wenige Minuten“ zu „etwa eine Minute“ (gemessen 62 s).

## Prüfung von `verify/check_negative.sh`

* Temp-Verzeichnis per `mktemp -d` mit `trap … EXIT`; Projektkopie für die Prüfungen außerhalb von Lean liegt dort, `.git`, `.lake`,
  `paket`, `.ris-cache`, `.claude` und `NegativeControls` sind ausgeschlossen. `git status` ist nach dem Lauf unverändert.
* Speichergrenze über `tools/begrenzt.sh` (`BEGRENZT_MAX`), dazu `-M 2048` und `timeout 300` je Datei; Exit 124 wird als Fehler gewertet.
* Anführungszeichen und `set -uo pipefail` in Ordnung (kein `-e`, weil Fehlschläge erwartet werden; `fehler` und der Endexit regeln das).
  `shellcheck` ist auf werk nicht installiert; `bash -n` ist sauber; `$PY` ist absichtlich ungequotet (Wortzerlegung des `uv`-Aufrufs).
* Bewertung: Exit 0 = Fehler; Exit 124 = Fehler; Muster für kaputte Kontrollen (unbekannter Bezeichner, fehlende `.olean`,
  Syntaxfehler, Speicher, Zeit, Traceback) = Fehler; fehlende `ERWARTET`-Zeile = Fehler; jede `ERWARTET`-Zeile muss als fester Text vorkommen.
  Auch die Grundproben (richtiges Zitat wird angenommen; `check_sources.sh` auf der unveränderten Kopie ist grün) schlagen an, wenn die Fixture kaputt ist.

## Gegenproben (Kopien unter `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/negativ2`)

Alle mit Exit 1 und der erwarteten Fehlermeldung des Skripts:
1. NC05 wahr gemacht (`= some 23`): „wurde fälschlich angenommen (Exit 0)“.
2. NC05 mit nicht vorhandenem Import: „Kontrolle selbst kaputt“ (`object file … does not exist`).
3. NC05 ohne `-- ERWARTET:`-Zeile: „Zeile `-- ERWARTET: …` fehlt“.
4. NC05 mit Typfehler statt falscher Aussage (`some "x"`): „Exit 1, aber andere Meldung“ (Typfehler statt „proved … is false“).
5. `NEGATIV_WURZEL` auf eine Projektkopie mit aufgeweichter Prüfung (`native_decide` aus dem Muster in `check_sources.sh` entfernt,
   `zitate.pruefen` gibt immer 0 zurück): beide Kontrollen („zitate.py: erfundenes Zitat“, „check_sources.sh: native_decide“) schlagen an,
   die fünf übrigen bleiben abgelehnt.

## CI (`.github/workflows/lean.yml`)

* YAML mit `yaml.safe_load` geladen: der Schritt ist der letzte der Liste, `env.BEGRENZT_MAX: 64G`, `run: verify/check_negative.sh`.
* Position: nach dem Links-Schritt. Dort sind `lake` (lean-action), die gebauten `.olean` (Bau `AustrianLawLean --wfail`) und
  `markdown`/`pygments` (der Links-Schritt installiert sie mit `pip`, im selben Job) vorhanden. `uv` ist auf dem Runner nicht nötig, der
  `uv`-Zweig des Skripts ist nur der Rückfall. `lake env lean NegativeControls/…` setzt `LEAN_PATH` auf `.lake/build/lib`, der Import von
  `AustrianLawLean.*` funktioniert wie beim Befehl `lake env lean verify/Axioms.lean`.
* Ohne systemd (Runner) fällt `tools/begrenzt.sh` auf `ulimit -v` zurück; `64G` wie bei den Schritten davor.
* Nicht auf einem echten Runner ausgeführt (kein Push erlaubt): Der Lauf dort ist die endgültige Probe.

## Gate (alle Exit 0)

`lake build AustrianLawLean --wfail` (3063 Jobs); `verify/check_sources.sh`; `lake env lean verify/Axioms.lean` (208 236 Deklarationen);
`verify/test_ris.py` (19 Tests); `verify/check_snapshots.sh`; `verify/check_links.sh`; `verify/kernlogik.py`;
`verify/check_seitengroesse.sh`; `tools/dot_export.sh --pruefen`; `verify/check_negative.sh` (22 Kontrollen, 62 s).

## Issue-Kandidaten

* Keine neuen Fehler im Modell. Optional (klein): `shellcheck` in die CI aufnehmen und `verify/*.sh` mitprüfen; wäre kein Teil von #915.
* Folgearbeit aus #915 selbst: überlebende Mutanten der Reviews laufend als `NCnn` ergänzen (steht in `AGENTS.md` 3.3).

## CORRECTIONS.md-Kandidat

Keiner (keine fehlerhafte veröffentlichte Aussage gefunden; die Seite `was-lean-beweist.md` wurde nur um einen Vorbehalt ergänzt).
