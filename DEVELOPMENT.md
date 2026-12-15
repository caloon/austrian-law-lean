# Entwicklung: vorläufige Designentscheidungen

Kurze Liste technischer Entscheidungen mit Begründung und Stand. „Vorläufig“ heißt: Sie gelten, bis es einen Grund gibt, sie zu überprüfen (neue Lean-Version, neues Problem). Wer eine ändert, trägt Datum und Grund hier ein.

## Lean-Modulsystem (`module`-Header): nicht verwendet

**Entscheidung (15. 12. 2026, Harald):** Alle Dateien bleiben klassische Lean-Dateien ohne `module`-Header. Keine Migration.

**Stand:** Keine der Dateien unter `AustrianLawLean/` hat einen `module`-Header. Toolchain: siehe `lean-toolchain` (Lean 4, kein Mathlib).

**Gründe:**
* Der Gewinn des Modulsystems (Kapselung, Funktionskörper und Beweise für Importeure verborgen, weniger neu zu bauen, `@[no_expose]` gegen Heartbeat-Verbrauch bei Entfaltungen) kommt vor allem großen Bibliotheken wie Mathlib zugute. Wir haben kein Mathlib und keine Heartbeat-Probleme.
* Das Projekt beweist über Definitionen anderer Module (`by decide`, `rfl`, `example` in Fällen, Fragen und Prüfungen). Im Modulsystem sind `def`-Körper für Importeure standardmäßig verborgen; fast alles müsste mit `@[expose]` freigegeben werden. Das hebt den Vorteil auf und wäre ein großer Umbau.
* Die Prüfwerkzeuge (`tools/ris.py`, `tools/zitate.py`, `verify/check_sources.sh`, die Links-Prüfung) und die API-Dokumentation (doc-gen4) lesen die Quelltexte; sie müssten für die neuen Header und Importe angepasst werden.
* Das Projekt geht in die Breite (mehr Gesetze), nicht in die Tiefe (große Beweisbibliothek). Der mögliche Gewinn bei der Bauzeit steht in keinem Verhältnis zum Aufwand.

**Wann überprüfen:** Wenn die Bauzeit der Gates zum Engpass wird, oder wenn doc-gen4 und die Prüfwerkzeuge das Modulsystem ohne Anpassung unterstützen. Ein Versuch mit einem einzelnen Blatt-Modul in einer Wegwerf-Kopie (was geht kaputt, wie ändert sich die Bauzeit) ist vorher die billigste Antwort.

## Lean-Toolchain: fertige Releases, keine Release-Kandidaten

**Entscheidung (15. 12. 2026, Harald):** Wir wechseln nur auf fertige Lean-Releases (zum Beispiel `v4.37.0`), nicht auf `-rc`-Versionen. Aktuell steht `lean-toolchain` noch auf `v4.37.0-rc1`.

**Folgen beim Wechsel:** `docbuild/lean-toolchain` und den doc-gen4-Tag in `docbuild/lakefile.toml` nachziehen und dort `lake update` laufen lassen; das holt auch die neuere `UnicodeBasic` (Abhängigkeit von doc-gen4, enthält die Korrektur zum Archiv der C-Tabellen, `fgdorais/lean4-unicode-basic#234`).

## Seiten: Listen und Tabellen nicht nach Länge zerlegen

**Entscheidung (15. 12. 2026, Harald):** Listen und Tabellen (zum Beispiel die Modultabellen unter `inhalt/`, `gesetze/alle.html`, `spannungen.html`) werden nicht nach Länge in Teile zerlegt. Getrennt wird nur nach einer logischen Einteilung mit Regel (Gesetz, Thema). Sie haben keine Größengrenze (`OHNE_GRENZE` in `verify/check_seitengroesse.py`, AGENTS.md 3b).

**Offen:** Eine bessere Einteilung der Liste aller Gesetze (kleine, gleichartige Gesetze zu Gruppenseiten bündeln, bei räumlichem Bezug mit Österreich-Karte). Noch nicht umgesetzt.
