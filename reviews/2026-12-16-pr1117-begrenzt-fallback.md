# Review PR #1117 (tools/begrenzt.sh: Fallback ohne systemd-run, Issue #902, 16. 12. 2026)

Befunde aus dem Review und Haralds Entscheidung (Untergrenze 32G virtueller Speicher bleibt) umgesetzt.

## Änderungen
* **Untergrenze 32G bleibt** (`ulimit -v`, nur ohne `systemd-run --user`); Grund: Lean reserviert viel Adressraum, kleinere Grenzen verhindern das Anlegen von Threads. Entscheidung und Grund stehen im Kopf des Skripts und in AGENTS.md (Abschnitt Speicher).
* **`CI=true`** hat keinen eigenen unbegrenzten Zweig mehr; es gilt dieselbe Grenze wie sonst.
* **Workflows:** `lean.yml` und `docs.yml` stehen wieder wie auf `main` (`BEGRENZT_MAX: 64G` an den fünf Schritten). Ob 32G auf dem Runner genügen, ließ sich ohne Lean-Bau nicht prüfen; 64G ergibt 256G virtuell und entspricht dem bisherigen, erprobten Stand.
* **`ulimit -v` schlägt fehl:** Abbruch mit Exit 3 und Meldung, der Befehl wird nicht gestartet. Die Erfolgsmeldung kommt erst nach gelungenem `ulimit`, behauptet also keine Grenze, die nicht gilt.
* **Ungültiger `BEGRENZT_MAX`** (z. B. `abc`): Abbruch mit Exit 2 und Meldung.
* **AGENTS.md** beschreibt den Fallback und die Entscheidung.

## Simulation ohne systemd-run (PATH ohne `systemd-run`, `env -i`)
| Fall | Ergebnis |
| --- | --- |
| Standard (8G) | `ulimit -v` 33554432 KB (32G), Exit 0 |
| `BEGRENZT_MAX=5G` | 32G (Untergrenze), Exit 0 |
| `BEGRENZT_MAX=64G` | 256G, Exit 0 |
| `CI=true` | 32G, Exit 0 |
| `BEGRENZT_MAX=abc` | Meldung, Exit 2 |
| Hardlimit vorher auf 20000000 KB | Meldung, Exit 3, Befehl nicht gestartet |
| mit systemd-run (diese VM) | läuft im Scope, Exit 0 |

`bash -n tools/begrenzt.sh` OK.

## Nicht geprüft
* Verhalten von Lean unter 32G auf dem Runner (kein Bau); deshalb bleibt `BEGRENZT_MAX: 64G` in den Workflows.
* Kein automatischer Test für das Skript (nur die Simulation oben).
