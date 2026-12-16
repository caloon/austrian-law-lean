#!/bin/sh
# Git-Einrichtung für Mitwirkende, einmal je Klon: Merge-Treiber für den Rechtsstand stand/*.json (tools/merge_stand.py)
# und für die erzeugten Dateien AustrianLawLean.lean und site/module.md (tools/module_erzeugen.py --treiber).
# Die Einstellungen stehen in der gemeinsamen Konfiguration des Klons und gelten damit für alle Worktrees.
#
#   tools/git_einrichten.sh            # einrichten (wiederholbar; nach Änderungen an den Treibern erneut aufrufen)
#   tools/git_einrichten.sh --pruefen  # Exit 0, wenn eingerichtet, sonst 1
#   tools/git_einrichten.sh --erzwingen  # andere, schon vorhandene merge.stand/merge.erzeugt-Einstellungen ersetzen
#
# Was eingerichtet wird:
#   * merge.stand.driver: ruft tools/merge_stand.py des Arbeitsverzeichnisses auf; fehlt es dort (ein Branch von vor
#     dem Treiber), die Kopie <git-common-dir>/merge_stand.py, die dieses Skript ablegt.
#   * merge.erzeugt.driver: ebenso tools/module_erzeugen.py --treiber (Kopie <git-common-dir>/module_erzeugen.py):
#     Importe als Menge, Tabellenzeilen je Datei; danach erzeugt python3 tools/module_erzeugen.py beide Dateien neu.
#   * <git-common-dir>/info/attributes: „stand/*.json merge=stand“, „AustrianLawLean.lean merge=erzeugt“ und
#     „site/module.md merge=erzeugt“, damit die Treiber auch in Branches greifen, deren .gitattributes sie noch nicht nennen.
# Ohne Einrichtung nimmt git für stand/*.json den Textmerge (Konflikte oder, schlimmer, still vertauschte Felder).
# Der Merge-Knopf auf GitHub kennt keine eigenen Treiber: Konflikte dort lokal lösen (origin/main in den Branch mergen).
set -eu
cd "$(git rev-parse --show-toplevel)"
gemeinsam=$(cd "$(git rev-parse --git-common-dir)" && pwd)
ATTR="stand/*.json merge=stand"
ATTR_ERZEUGT="AustrianLawLean.lean merge=erzeugt
site/module.md merge=erzeugt"
# shellcheck disable=SC2016  # $f und $@ wertet erst die Shell von git aus
TREIBER='sh -c '\''f=tools/merge_stand.py; [ -f "$f" ] || f="$(git rev-parse --git-common-dir)/merge_stand.py"; exec python3 "$f" "$@"'\'' merge_stand %O %A %B %P'
# shellcheck disable=SC2016
TREIBER_ERZEUGT='sh -c '\''f=tools/module_erzeugen.py; [ -f "$f" ] || f="$(git rev-parse --git-common-dir)/module_erzeugen.py"; exec python3 "$f" --treiber "$@"'\'' module_erzeugen %O %A %B %P'

if [ "${1:-}" = "--pruefen" ]; then
  ok=0
  [ -n "$(git config --get merge.stand.driver || true)" ] || { echo "fehlt: git config merge.stand.driver"; ok=1; }
  [ "$(git check-attr merge -- stand/kopf.json | sed 's/.*: //')" = "stand" ] || { echo "fehlt: Attribut merge=stand für stand/*.json"; ok=1; }
  [ -f "$gemeinsam/merge_stand.py" ] || { echo "fehlt: $gemeinsam/merge_stand.py"; ok=1; }
  [ -n "$(git config --get merge.erzeugt.driver || true)" ] || { echo "fehlt: git config merge.erzeugt.driver"; ok=1; }
  for d in AustrianLawLean.lean site/module.md; do
    [ "$(git check-attr merge -- "$d" | sed 's/.*: //')" = "erzeugt" ] || { echo "fehlt: Attribut merge=erzeugt für $d"; ok=1; }
  done
  [ -f "$gemeinsam/module_erzeugen.py" ] || { echo "fehlt: $gemeinsam/module_erzeugen.py"; ok=1; }
  v=$(git config --get merge.stand.driver || true)
  [ -z "$v" ] || [ "$v" = "$TREIBER" ] || echo "Hinweis: merge.stand.driver weicht von der Einstellung dieses Skripts ab: $v"
  if [ -f "$gemeinsam/merge_stand.py" ] && [ -f tools/merge_stand.py ] && ! cmp -s tools/merge_stand.py "$gemeinsam/merge_stand.py"; then
    echo "Hinweis: $gemeinsam/merge_stand.py ist älter als tools/merge_stand.py (tools/git_einrichten.sh erneut aufrufen)"
  fi
  if [ -f "$gemeinsam/module_erzeugen.py" ] && [ -f tools/module_erzeugen.py ] && ! cmp -s tools/module_erzeugen.py "$gemeinsam/module_erzeugen.py"; then
    echo "Hinweis: $gemeinsam/module_erzeugen.py ist älter als tools/module_erzeugen.py (tools/git_einrichten.sh erneut aufrufen)"
  fi
  [ $ok = 0 ] && echo "Merge-Treiber für stand/*.json und die erzeugten Dateien eingerichtet"
  exit $ok
fi

vorher=$(git config --get merge.stand.driver || true)
vorher_e=$(git config --get merge.erzeugt.driver || true)
if { { [ -n "$vorher" ] && [ "$vorher" != "$TREIBER" ]; } || { [ -n "$vorher_e" ] && [ "$vorher_e" != "$TREIBER_ERZEUGT" ]; }; } \
    && [ "${1:-}" != "--erzwingen" ]; then
  echo "merge.stand.driver oder merge.erzeugt.driver ist schon anders eingerichtet:" >&2
  echo "  $vorher" >&2
  echo "  $vorher_e" >&2
  echo "Nichts geändert. Ersetzen mit: tools/git_einrichten.sh --erzwingen" >&2
  exit 1
fi
git config merge.stand.name "Dreiwegemerge von stand/*.json je Eintrag (tools/merge_stand.py)"
git config merge.stand.driver "$TREIBER"
cp tools/merge_stand.py "$gemeinsam/merge_stand.py"
git config merge.erzeugt.name "AustrianLawLean.lean und site/module.md zusammenführen (tools/module_erzeugen.py)"
git config merge.erzeugt.driver "$TREIBER_ERZEUGT"
cp tools/module_erzeugen.py "$gemeinsam/module_erzeugen.py"
mkdir -p "$gemeinsam/info"
attr="$gemeinsam/info/attributes"
printf '%s\n%s\n' "$ATTR" "$ATTR_ERZEUGT" | while IFS= read -r zeile; do
  if ! grep -qxF "$zeile" "$attr" 2>/dev/null; then
    # endet die Datei ohne Zeilenumbruch, erst einen anhängen (sonst klebt die Zeile an der letzten und greift nicht)
    if [ -s "$attr" ] && [ -n "$(tail -c1 "$attr")" ]; then echo >> "$attr"; fi
    echo "$zeile" >> "$attr"
  fi
done
echo "Merge-Treiber eingerichtet: stand/*.json (merge.stand.driver) und AustrianLawLean.lean, site/module.md" \
  "(merge.erzeugt.driver); $gemeinsam/info/attributes, Kopien $gemeinsam/merge_stand.py und module_erzeugen.py"
