#!/bin/bash
# Prüft die Größe jeder Seite der Webseite (AGENTS.md 3b): Hinweis ab 100 KB, Fehler erst ab 1 MB (Ausreißer). Gemessen wird
# der Bau mit Astro (web/dist, das wird veröffentlicht): ohne Verzeichnis baut das Skript die Seite wie verify/check_links.sh
# (verify/bau_webseite.sh: API-Index, Schnappschüsse der Prüfungsseiten, ohne API-Dokumentation und Deklarationskarte), damit
# lokal und in CI dieselben Größen herauskommen, und ruft verify/check_seitengroesse.py auf.
# Voraussetzung: `lake build AustrianLawLean` ist durch, Node 24 und pnpm.
#
#   verify/check_seitengroesse.sh                  # bauen und prüfen
#   verify/check_seitengroesse.sh VERZEICHNIS      # schon gebautes Verzeichnis messen (ohne Bau; in CI web/dist)
set -euo pipefail
cd "$(dirname "$0")/.."
ziel=""
args=()
for a in "$@"; do
  if [[ "$a" == --* ]]; then args+=("$a"); else ziel="$a"; fi
done
if [[ -z "$ziel" ]]; then
  verify/bau_webseite.sh
  ziel=web/dist
fi
python3 verify/check_seitengroesse.py "$ziel" "${args[@]+"${args[@]}"}"
