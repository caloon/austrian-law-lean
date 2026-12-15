#!/bin/bash
# Prüft die Links der Webseite am Bau mit Astro (web/dist):
#   1. Jeder Name einer Lean-Deklaration im Text (site/*.md, Kommentare der Lean-Dateien) existiert in der API: Der Bau der
#      Daten (site/build.py mit `--api-index` aus verify/ApiIndex.lean) bricht ab, wenn ein Name nicht (mehr) aufgelöst wird
#      oder mehrdeutig ist. Ausnahmen (Namen, die keine Deklarationen sind): site/code-ohne-api.txt.
#   2. Jedes Linkziel der gebauten Seiten existiert (verify/check_links.py): Seiten, Dateien und Anker der eigenen Seite,
#      Module und Deklarationen in der API-Dokumentation (gegen den Index, wenn docs/ nicht mitgebaut ist).
# Die Seiten unter „Ausprobieren“ werden mit den Schnappschüssen als Ausgabe gebaut (ohne Lean-Lauf; dass die Schnappschüsse
# stimmen, prüft verify/check_snapshots.sh). Voraussetzung: `lake build AustrianLawLean` ist durch, Node 24 und pnpm.
#
#   verify/check_links.sh                # baut die Seite (verify/bau_webseite.sh) und prüft beides
#   verify/check_links.sh VERZEICHNIS    # prüft die Links einer schon gebauten Seite (in CI web/dist; Schritt 1 ist dann
#                                        # schon beim Bau gelaufen, wenn er mit --api-index lief)
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $# -gt 1 ]]; then
  echo "Aufruf: $0 [VERZEICHNIS]" >&2
  exit 2
fi
if [[ $# -eq 0 ]]; then
  verify/bau_webseite.sh
  ziel=web/dist
  index=web/.daten/api-index.tsv
  echo "OK: alle Verweise auf die API im Text sind auflösbar ($(grep -c . "$index") Einträge im Index)"
else
  ziel=$1
  index=""
  if [[ ! -d "$ziel/docs" ]]; then  # ohne API-Dokumentation: Ziele in die API gegen den Index prüfen
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    index="$tmp/api-index.tsv"
    lake env lean --run verify/ApiIndex.lean > "$index"
  fi
fi
python3 verify/check_links.py "$ziel" ${index:+--api-index "$index"}
