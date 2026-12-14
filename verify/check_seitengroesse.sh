#!/bin/bash
# Prüft die Größe jeder Seite der Webseite (AGENTS.md 3b, #918): neue Seiten höchstens 100 KB, die bekannten großen Seiten
# (verify/seitengroesse.json) dürfen nur schrumpfen. Baut dazu die Seiten wie verify/check_links.sh (mit API-Index und den
# Schnappschüssen der Prüfungsseiten, ohne API-Dokumentation und Deklarationskarte), damit lokal und in docs.yml dieselben Größen
# herauskommen, und ruft verify/check_seitengroesse.py auf. Voraussetzung: `lake build AustrianLawLean` ist durch.
#
#   verify/check_seitengroesse.sh                  # prüfen
#   verify/check_seitengroesse.sh --aktualisieren  # Liste neu schreiben (nur Senken; die Datei gehört in denselben Commit)
#   verify/check_seitengroesse.sh VERZEICHNIS      # schon gebautes Verzeichnis messen (ohne Bau)
set -euo pipefail
cd "$(dirname "$0")/.."
PY=python3
if ! python3 -c "import markdown, pygments" 2>/dev/null; then
  PY="uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python"
fi
ziel=""
args=()
for a in "$@"; do
  if [[ "$a" == --* ]]; then args+=("$a"); else ziel="$a"; fi
done
if [[ -z "$ziel" ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  lake env lean --run verify/ApiIndex.lean > "$tmp/api-index.tsv"
  $PY site/build.py "$tmp/site" --api-index "$tmp/api-index.tsv" --ausprobieren verify/snapshots/pruefungen > /dev/null
  ziel="$tmp/site"
fi
python3 verify/check_seitengroesse.py "$ziel" "${args[@]+"${args[@]}"}"
