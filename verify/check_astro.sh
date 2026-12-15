#!/bin/bash
# Bau mit Astro während des Umstiegs (konzepte/astro-umstieg.md): baut die Webseite mit site/build.py wie verify/check_links.sh
# (API-Index, Schnappschüsse der Prüfungsseiten) und schreibt dabei die Daten für Astro nach web/.daten; dann Typprüfung und Bau
# mit Astro (web/dist) und die Gleichstand-Prüfung (verify/gleichstand.py): gleiche Dateien, gleicher Text, gleiche Linkziele.
# Dazu der Test der Rechner der Startseite gegen Lean (verify/RechnerWerte.lean, web/test/rechner.test.ts).
# Voraussetzung: `lake build AustrianLawLean` ist durch, Node 24 und pnpm (Corepack) sind da.
#
#   verify/check_astro.sh
set -euo pipefail
cd "$(dirname "$0")/.."
PY=python3
if ! python3 -c "import markdown, pygments" 2>/dev/null; then
  PY="uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python"
fi
export ASTRO_TELEMETRY_DISABLED=1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lake env lean --run verify/ApiIndex.lean > "$tmp/api-index.tsv"
lake env lean --run verify/RechnerWerte.lean > "$tmp/rechner-werte.json"
rm -rf web/.daten
$PY site/build.py "$tmp/alt" --api-index "$tmp/api-index.tsv" --ausprobieren verify/snapshots/pruefungen --daten web/.daten > /dev/null
(cd web && pnpm install --frozen-lockfile --silent && pnpm --silent pruefen \
  && RECHNER_WERTE="$tmp/rechner-werte.json" pnpm --silent test > "$tmp/test.log" && pnpm --silent bau > "$tmp/astro.log") \
  || { tail -40 "$tmp/test.log" "$tmp/astro.log" 2>/dev/null; exit 1; }
python3 verify/gleichstand.py "$tmp/alt" web/dist
