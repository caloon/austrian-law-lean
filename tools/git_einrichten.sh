#!/bin/sh
# Git-Einrichtung für Mitwirkende: Merge-Treiber für stand.json (tools/merge_stand.py), einmal je Klon.
# Die Einstellungen stehen in der gemeinsamen Konfiguration des Klons und gelten damit für alle Worktrees.
#
#   tools/git_einrichten.sh            # einrichten (wiederholbar; nach Änderungen an tools/merge_stand.py erneut aufrufen)
#   tools/git_einrichten.sh --pruefen  # Exit 0, wenn eingerichtet, sonst 1
#
# Was eingerichtet wird:
#   * merge.stand.driver: ruft tools/merge_stand.py des Arbeitsverzeichnisses auf; fehlt es dort (ein Branch von vor
#     dem Treiber), die Kopie <git-common-dir>/merge_stand.py, die dieses Skript ablegt.
#   * <git-common-dir>/info/attributes: „stand.json merge=stand“, damit der Treiber auch in Branches greift, deren
#     .gitattributes ihn noch nicht nennen.
# Ohne Einrichtung nimmt git für stand.json den Textmerge (Konflikte oder, schlimmer, still vertauschte Felder).
# Der Merge-Knopf auf GitHub kennt keine eigenen Treiber: Konflikte dort lokal lösen (origin/main in den Branch mergen).
set -eu
cd "$(git rev-parse --show-toplevel)"
gemeinsam=$(cd "$(git rev-parse --git-common-dir)" && pwd)
ATTR="stand.json merge=stand"

if [ "${1:-}" = "--pruefen" ]; then
  ok=0
  [ -n "$(git config --get merge.stand.driver || true)" ] || { echo "fehlt: git config merge.stand.driver"; ok=1; }
  [ "$(git check-attr merge -- stand.json | sed 's/.*: //')" = "stand" ] || { echo "fehlt: Attribut merge=stand für stand.json"; ok=1; }
  [ -f "$gemeinsam/merge_stand.py" ] || { echo "fehlt: $gemeinsam/merge_stand.py"; ok=1; }
  if [ -f "$gemeinsam/merge_stand.py" ] && [ -f tools/merge_stand.py ] && ! cmp -s tools/merge_stand.py "$gemeinsam/merge_stand.py"; then
    echo "Hinweis: $gemeinsam/merge_stand.py ist älter als tools/merge_stand.py (tools/git_einrichten.sh erneut aufrufen)"
  fi
  [ $ok = 0 ] && echo "Merge-Treiber für stand.json eingerichtet"
  exit $ok
fi

git config merge.stand.name "Dreiwegemerge von stand.json je Eintrag (tools/merge_stand.py)"
# shellcheck disable=SC2016  # $f und $@ wertet erst die Shell von git aus
git config merge.stand.driver \
  'sh -c '\''f=tools/merge_stand.py; [ -f "$f" ] || f="$(git rev-parse --git-common-dir)/merge_stand.py"; exec python3 "$f" "$@"'\'' merge_stand %O %A %B %P'
cp tools/merge_stand.py "$gemeinsam/merge_stand.py"
mkdir -p "$gemeinsam/info"
grep -qxF "$ATTR" "$gemeinsam/info/attributes" 2>/dev/null || echo "$ATTR" >> "$gemeinsam/info/attributes"
echo "Merge-Treiber für stand.json eingerichtet (merge.stand.driver, $gemeinsam/info/attributes, $gemeinsam/merge_stand.py)"
