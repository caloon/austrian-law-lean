#!/bin/sh
# Git-Einrichtung für Mitwirkende: Merge-Treiber für den Rechtsstand stand/*.json (tools/merge_stand.py), einmal je Klon.
# Die Einstellungen stehen in der gemeinsamen Konfiguration des Klons und gelten damit für alle Worktrees.
#
#   tools/git_einrichten.sh            # einrichten (wiederholbar; nach Änderungen an tools/merge_stand.py erneut aufrufen)
#   tools/git_einrichten.sh --pruefen  # Exit 0, wenn eingerichtet, sonst 1
#   tools/git_einrichten.sh --erzwingen  # eine andere, schon vorhandene merge.stand.driver-Einstellung ersetzen
#
# Was eingerichtet wird:
#   * merge.stand.driver: ruft tools/merge_stand.py des Arbeitsverzeichnisses auf; fehlt es dort (ein Branch von vor
#     dem Treiber), die Kopie <git-common-dir>/merge_stand.py, die dieses Skript ablegt.
#   * <git-common-dir>/info/attributes: „stand/*.json merge=stand“, damit der Treiber auch in Branches greift, deren
#     .gitattributes ihn noch nicht nennen.
# Ohne Einrichtung nimmt git für stand/*.json den Textmerge (Konflikte oder, schlimmer, still vertauschte Felder).
# Der Merge-Knopf auf GitHub kennt keine eigenen Treiber: Konflikte dort lokal lösen (origin/main in den Branch mergen).
set -eu
cd "$(git rev-parse --show-toplevel)"
gemeinsam=$(cd "$(git rev-parse --git-common-dir)" && pwd)
ATTR="stand/*.json merge=stand"
# shellcheck disable=SC2016  # $f und $@ wertet erst die Shell von git aus
TREIBER='sh -c '\''f=tools/merge_stand.py; [ -f "$f" ] || f="$(git rev-parse --git-common-dir)/merge_stand.py"; exec python3 "$f" "$@"'\'' merge_stand %O %A %B %P'

if [ "${1:-}" = "--pruefen" ]; then
  ok=0
  [ -n "$(git config --get merge.stand.driver || true)" ] || { echo "fehlt: git config merge.stand.driver"; ok=1; }
  [ "$(git check-attr merge -- stand/kopf.json | sed 's/.*: //')" = "stand" ] || { echo "fehlt: Attribut merge=stand für stand/*.json"; ok=1; }
  [ -f "$gemeinsam/merge_stand.py" ] || { echo "fehlt: $gemeinsam/merge_stand.py"; ok=1; }
  v=$(git config --get merge.stand.driver || true)
  [ -z "$v" ] || [ "$v" = "$TREIBER" ] || echo "Hinweis: merge.stand.driver weicht von der Einstellung dieses Skripts ab: $v"
  if [ -f "$gemeinsam/merge_stand.py" ] && [ -f tools/merge_stand.py ] && ! cmp -s tools/merge_stand.py "$gemeinsam/merge_stand.py"; then
    echo "Hinweis: $gemeinsam/merge_stand.py ist älter als tools/merge_stand.py (tools/git_einrichten.sh erneut aufrufen)"
  fi
  [ $ok = 0 ] && echo "Merge-Treiber für stand/*.json eingerichtet"
  exit $ok
fi

vorher=$(git config --get merge.stand.driver || true)
if [ -n "$vorher" ] && [ "$vorher" != "$TREIBER" ] && [ "${1:-}" != "--erzwingen" ]; then
  echo "merge.stand.driver ist schon anders eingerichtet:" >&2
  echo "  $vorher" >&2
  echo "Nichts geändert. Ersetzen mit: tools/git_einrichten.sh --erzwingen" >&2
  exit 1
fi
git config merge.stand.name "Dreiwegemerge von stand/*.json je Eintrag (tools/merge_stand.py)"
git config merge.stand.driver "$TREIBER"
cp tools/merge_stand.py "$gemeinsam/merge_stand.py"
mkdir -p "$gemeinsam/info"
attr="$gemeinsam/info/attributes"
if ! grep -qxF "$ATTR" "$attr" 2>/dev/null; then
  # endet die Datei ohne Zeilenumbruch, erst einen anhängen (sonst klebt die Zeile an der letzten und greift nicht)
  if [ -s "$attr" ] && [ -n "$(tail -c1 "$attr")" ]; then echo >> "$attr"; fi
  echo "$ATTR" >> "$attr"
fi
echo "Merge-Treiber für stand/*.json eingerichtet (merge.stand.driver, $gemeinsam/info/attributes, $gemeinsam/merge_stand.py)"
